# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W3A16_GPTQ_G128 oracle and dual-row DSP58 packing."""

import math
from pathlib import Path
import random
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    STEP_BIAS,
    X_MAX,
    bf16_bits_to_float,
    bfp16_quantize_group,
    float_to_bf16_bits,
)
from reference import (  # noqa: E402
    GROUP,
    OUT_LANE_BITS,
    OUT_LANE_MAX,
    OUT_LANE_MIN,
    ROWS,
    STRIPES,
    decode_int3_code,
    directed_groups,
    group_partials,
    pack_packet,
    pack_result,
    pack_signed_weight,
    pack_uint3_offset,
    quantize_w3a16_gptq_g128,
)


def _sext(val: int, bits: int) -> int:
    mask = (1 << bits) - 1
    v = val & mask
    return v - (1 << bits) if (v >> (bits - 1)) else v


def _pack_dual_row_a27(c0: int, c1: int) -> int:
    """Bit-exact model of the RTL's 27-bit A = w1 * 2^23 + w0 packing."""
    w0_sign = (c0 >> 2) & 1
    w1_s4 = _sext(c1, 3)
    top4 = (w1_s4 - w0_sign) & 0xF
    mid20 = 0xFFFFF if w0_sign else 0
    a27_bits = (top4 << 23) | (mid20 << 3) | (c0 & 7)
    return _sext(a27_bits, 27)


class W3A16GptqG128Tests(unittest.TestCase):
    def test_int3_offset_and_signed_encoding(self):
        self.assertEqual([decode_int3_code(c) for c in range(8)], [0, 1, 2, 3, -4, -3, -2, -1])
        for q in range(8):
            self.assertEqual(decode_int3_code(pack_uint3_offset(q)), q - 4)
        for w in range(-4, 4):
            self.assertEqual(decode_int3_code(pack_signed_weight(w)), w)
        with self.assertRaises(ValueError):
            pack_uint3_offset(8)
        with self.assertRaises(ValueError):
            decode_int3_code(8)
        with self.assertRaises(ValueError):
            pack_signed_weight(4)

    def test_dual_row_a27_pack_multiply_and_borrow_unpack(self):
        """Exhaustively verify all 64 (c0, c1) pairs and 32-element sub-chain borrow unpack."""
        for c0 in range(8):
            w0 = decode_int3_code(c0)
            for c1 in range(8):
                w1 = decode_int3_code(c1)
                a27 = _pack_dual_row_a27(c0, c1)
                self.assertEqual(a27, (w1 << 23) + w0)
                self.assertTrue(-(1 << 26) <= a27 <= (1 << 26) - 1)
                # Worst-case 32-element sub-chain accumulation stays within signed 23b per lane.
                for x in (0, 1, -1, 32640, -32640, 32767, -32767):
                    p58 = 32 * a27 * x
                    self.assertTrue(-(1 << 57) <= p58 <= (1 << 57) - 1)
                    p_bits = p58 & ((1 << 58) - 1)
                    lo = _sext(p_bits & ((1 << 23) - 1), 23)
                    borrow = (p_bits >> 22) & 1
                    hi = _sext((p_bits >> 23) & ((1 << 24) - 1), 24) + borrow
                    self.assertEqual(lo, 32 * w0 * x)
                    self.assertEqual(hi, 32 * w1 * x)

        rng = random.Random(0x316)
        for _ in range(512):
            xs = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            c0s = [rng.randrange(8) for _ in range(GROUP)]
            c1s = [rng.randrange(8) for _ in range(GROUP)]
            lo_parts, hi_parts, borrows = [], [], []
            for sub in range(4):
                p58 = 0
                for t in range(sub, GROUP, 4):
                    p58 += _pack_dual_row_a27(c0s[t], c1s[t]) * xs[t]
                self.assertTrue(-(1 << 57) <= p58 <= (1 << 57) - 1)
                p_bits = p58 & ((1 << 58) - 1)
                lo_parts.append(_sext(p_bits & ((1 << 23) - 1), 23))
                hi_parts.append(_sext((p_bits >> 23) & ((1 << 24) - 1), 24))
                borrows.append((p_bits >> 22) & 1)
            self.assertEqual(sum(lo_parts), sum(decode_int3_code(c) * x for c, x in zip(c0s, xs)))
            self.assertEqual(
                sum(hi_parts) + sum(borrows),
                sum(decode_int3_code(c) * x for c, x in zip(c1s, xs)),
            )

    def test_25bit_range_and_bit_packing(self):
        for xv in (X_MAX, -X_MAX, 32767, -32767):
            for code in range(8):
                p = group_partials([[code] * GROUP for _ in range(ROWS)], [xv] * GROUP)[0]
                self.assertTrue(OUT_LANE_MIN <= p <= OUT_LANE_MAX)
        # Confirm worst-case G128 magnitude genuinely requires signed 25 bits (> 2^23 - 1).
        peak = group_partials([[4] * GROUP for _ in range(ROWS)], [-32767] * GROUP)[0]
        self.assertEqual(peak, 16776704)
        self.assertGreater(peak, (1 << 23) - 1)

        rng = random.Random(3161)
        x16 = [rng.randint(-32767, 32767) for _ in range(STRIPES)]
        c16 = [[rng.randrange(8) for _ in range(STRIPES)] for _ in range(ROWS)]
        pkt = pack_packet(x16, c16)
        self.assertLess(pkt, 1 << 640)
        for k in range(STRIPES):
            raw = (pkt >> (16 * k)) & 0xFFFF
            self.assertEqual(_sext(raw, 16), x16[k])
            for r in range(ROWS):
                self.assertEqual((pkt >> (256 + 3 * (ROWS * k + r))) & 7, c16[r][k])

        partials = [rng.randint(OUT_LANE_MIN, OUT_LANE_MAX) for _ in range(ROWS)]
        res = pack_result(partials)
        self.assertLess(res, 1 << 200)
        for r in range(ROWS):
            raw = (res >> (OUT_LANE_BITS * r)) & ((1 << OUT_LANE_BITS) - 1)
            self.assertEqual(_sext(raw, OUT_LANE_BITS), partials[r])

    def test_quantize_g128_and_directed_coverage(self):
        rng = random.Random(316128)
        w_bf16 = [[float_to_bf16_bits(rng.gauss(0.0, 0.25)) for _ in range(2 * GROUP)] for _ in range(ROWS)]
        codes, scales = quantize_w3a16_gptq_g128(w_bf16)
        self.assertEqual((len(scales), len(scales[0])), (ROWS, 2))
        x_bf16 = [float_to_bf16_bits(rng.uniform(0.5, 1.0) * rng.choice((-1, 1))) for _ in range(2 * GROUP)]
        for g in range(2):
            x_q, e_g, inv = bfp16_quantize_group(x_bf16[g * GROUP : (g + 1) * GROUP], group_size=GROUP)
            self.assertFalse(inv)
            partials = group_partials([row[g * GROUP : (g + 1) * GROUP] for row in codes], x_q)
            for r in range(ROWS):
                s = bf16_bits_to_float(scales[r][g])
                hw = math.ldexp(float(partials[r]), e_g - STEP_BIAS) * s
                ref = sum(
                    decode_int3_code(codes[r][g * GROUP + k])
                    * s
                    * bf16_bits_to_float(x_bf16[g * GROUP + k])
                    for k in range(GROUP)
                )
                self.assertAlmostEqual(hw, ref, places=10)
        seen = {c for _, _, mat in directed_groups() for row in mat for c in row}
        self.assertEqual(seen, set(range(8)))


if __name__ == "__main__":
    unittest.main()
