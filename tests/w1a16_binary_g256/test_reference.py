# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W1A16_BINARY_G256 oracle and S+/S- 2-stripe pairing."""

import math
from pathlib import Path
import random
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    LANE_MAX,
    LANE_MIN,
    STEP_BIAS,
    X_MAX,
    bf16_bits_to_float,
    bfp16_dequantize_group,
    bfp16_quantize_group,
    eval_lut62,
    float_to_bf16_bits,
    lane_wrap24,
)
from reference import (  # noqa: E402
    GROUP,
    ROWS,
    STEPS,
    STRIPES,
    decode_binary_code,
    directed_groups,
    group_partials,
    pack_binary_weight,
    pack_group_streams_512,
    pack_packet,
    pack_result,
    pack_uint1_offset,
    quantize_w1a16_binary_g256,
)


BINARY_LSB_PAIR_INIT_HEX = "33F00FCC55AA55AA"


def _sext17(val: int) -> int:
    v = val & 0x1FFFF
    return v - 0x20000 if (v & 0x10000) else v


class W1A16BinaryG256Tests(unittest.TestCase):
    def test_exact_window_all_65536_bf16_g256(self):
        finite = [b for b in range(1 << 16) if ((b >> 7) & 0xFF) != 0xFF]
        for e_group in (1, 2, 8, 100, 127, 200, 254):
            anchor = e_group << 7
            values = [b for b in finite if max((b >> 7) & 0xFF, 1) <= e_group]
            for start in range(0, len(values), GROUP - 1):
                chunk = values[start : start + GROUP - 1]
                chunk.extend([0] * (GROUP - 1 - len(chunk)))
                chunk.append(anchor)
                x, e, inv = bfp16_quantize_group(chunk, group_size=GROUP)
                self.assertEqual(e, e_group)
                self.assertFalse(inv)
                deq = bfp16_dequantize_group(x, e)
                step = math.ldexp(1.0, e_group - STEP_BIAS)
                for raw, xv, dv in zip(chunk, x, deq):
                    self.assertLessEqual(abs(xv), X_MAX)
                    orig = bf16_bits_to_float(raw)
                    e_eff = max((raw >> 7) & 0xFF, 1)
                    if (raw & 0x7FFF) != 0 and e_eff >= e_group - 7:
                        self.assertEqual(dv, orig)
                    else:
                        self.assertLessEqual(abs(dv - orig), step / 2.0)

    def test_binary_encoding_and_validation(self):
        self.assertEqual([decode_binary_code(c) for c in (0, 1)], [1, -1])
        self.assertEqual([decode_binary_code(pack_uint1_offset(q)) for q in (0, 1)], [-1, 1])
        self.assertEqual([pack_binary_weight(w) for w in (-1, 1)], [1, 0])
        with self.assertRaises(ValueError):
            decode_binary_code(2)
        with self.assertRaises(ValueError):
            pack_uint1_offset(2)
        with self.assertRaises(ValueError):
            pack_binary_weight(0)

    def test_shared_pair_17bit_mux_xor_identity(self):
        """Prove Y17 = (diff ? S- : S+) ^ {17{neg}} + neg == w0*X0 + w1*X1 and LSB LUT6_2 parity."""
        lsb_map = {
            (sp0, sp1, sm1, c0, c1): eval_lut62(BINARY_LSB_PAIR_INIT_HEX, sp0, sp1, sm1, c0, c1)
            for sp0 in (0, 1)
            for sp1 in (0, 1)
            for sm1 in (0, 1)
            for c0 in (0, 1)
            for c1 in (0, 1)
        }
        extremes = (-32767, -32640, -1, 0, 1, 32640, 32767)
        for x1 in extremes:
            for x0 in range(-32767, 32768):
                sp = (x0 + x1) & 0x1FFFF
                sm = (x0 - x1) & 0x1FFFF
                self.assertEqual(sp & 1, sm & 1)
                for c0 in (0, 1):
                    w0 = decode_binary_code(c0)
                    for c1 in (0, 1):
                        w1 = decode_binary_code(c1)
                        diff = c0 ^ c1
                        neg = c0
                        base = sm if diff else sp
                        y17 = base ^ (0x1FFFF if neg else 0)
                        o5, o6 = lsb_map[(sp & 1, (sp >> 1) & 1, (sm >> 1) & 1, c0, c1)]
                        self.assertEqual((o6 << 1) | o5, y17 & 3)
                        self.assertEqual(_sext17(y17) + neg, w0 * x0 + w1 * x1)

    def test_lane_range_modular_wrap_and_packing(self):
        for xv in (X_MAX, -X_MAX, 32767, -32767):
            for code in (0, 1):
                p = group_partials([[code] * GROUP for _ in range(ROWS)], [xv] * GROUP)[0]
                self.assertTrue(LANE_MIN <= p <= LANE_MAX)
        self.assertEqual(
            group_partials([[1] * GROUP for _ in range(ROWS)], [-32767] * GROUP)[0],
            8388352,
        )

        rng = random.Random(11625)
        for _ in range(256):
            x = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            codes = [rng.randrange(2) for _ in range(GROUP)]
            exact = group_partials([codes] * ROWS, x)[0]
            acc = 0
            order = list(range(GROUP))
            rng.shuffle(order)
            for k in order:
                acc = lane_wrap24(acc + decode_binary_code(codes[k]) * x[k])
            self.assertEqual(acc, exact)

        x32 = [rng.randint(-32767, 32767) for _ in range(STRIPES)]
        c32 = [[rng.randrange(2) for _ in range(STRIPES)] for _ in range(ROWS)]
        pkt = pack_packet(x32, c32)
        self.assertEqual(ROWS, 8)
        self.assertLess(pkt, 1 << 768)
        for k in range(STRIPES):
            raw = (pkt >> (16 * k)) & 0xFFFF
            self.assertEqual(raw - 0x10000 if raw >= 0x8000 else raw, x32[k])
            for r in range(ROWS):
                self.assertEqual((pkt >> (512 + ROWS * k + r)) & 1, c32[r][k])

        x256 = [rng.randint(-32767, 32767) for _ in range(GROUP)]
        c256 = [[rng.randrange(2) for _ in range(GROUP)] for _ in range(ROWS)]
        act_words, wt_words = pack_group_streams_512(x256, c256)
        self.assertEqual((len(act_words), len(wt_words)), (8, 4))
        for step in range(STEPS):
            wt_half = (wt_words[step // 2] >> (256 * (step & 1))) & ((1 << 256) - 1)
            exp_pkt = pack_packet(
                x256[step * STRIPES : (step + 1) * STRIPES],
                [row[step * STRIPES : (step + 1) * STRIPES] for row in c256],
            )
            self.assertEqual(act_words[step] | (wt_half << 512), exp_pkt)

        partials = [rng.randint(LANE_MIN, LANE_MAX) for _ in range(ROWS)]
        res = pack_result(partials)
        self.assertLess(res, 1 << 192)
        for r in range(ROWS):
            raw = (res >> (24 * r)) & 0xFFFFFF
            self.assertEqual(raw - (1 << 24) if raw >= (1 << 23) else raw, partials[r])

    def test_quantize_g256_and_directed_coverage(self):
        rng = random.Random(116256)
        w_bf16 = [[float_to_bf16_bits(rng.gauss(0.0, 0.25)) for _ in range(2 * GROUP)] for _ in range(ROWS)]
        codes, scales = quantize_w1a16_binary_g256(w_bf16)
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
                    decode_binary_code(codes[r][g * GROUP + k])
                    * s
                    * bf16_bits_to_float(x_bf16[g * GROUP + k])
                    for k in range(GROUP)
                )
                self.assertAlmostEqual(hw, ref, places=10)
        seen = {c for _, _, mat in directed_groups() for row in mat for c in row}
        self.assertEqual(seen, {0, 1})


if __name__ == "__main__":
    unittest.main()
