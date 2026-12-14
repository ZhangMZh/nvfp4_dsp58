# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W1P58A16_BITNET oracle and 4-input ternary LUT6_2 encoding."""

import math
from pathlib import Path
import random
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    GROUP,
    LANE_MAX,
    LANE_MIN,
    ROWS,
    STEP_BIAS,
    X_MAX,
    bf16_bits_to_float,
    bfp16_quantize_group,
    eval_lut62,
    float_to_bf16_bits,
    lane_wrap24,
)
from reference import (  # noqa: E402
    decode_ternary_code,
    directed_groups,
    group_partials,
    pack_bitnet_ternary,
    quantize_w1p58a16_bitnet,
)


TERNARY_PAIR_INIT_HEX = "33C033C055A055A0"
TERNARY_BIASED_MSB_PAIR_INIT_HEX = "CC3FCC3F55A055A0"


def _sext(val: int, bits: int) -> int:
    v = val & ((1 << bits) - 1)
    return v - (1 << bits) if (v >> (bits - 1)) else v


def _pack_dual_row_a27_ternary(c0: int, c1: int) -> int:
    w0_sign = (c0 >> 1) & 1
    top3 = (_sext(c1, 2) - w0_sign) & 0x7
    mid22 = 0x3FFFFF if w0_sign else 0
    return _sext((top3 << 24) | (mid22 << 2) | (c0 & 3), 27)


class W1P58A16BitnetTests(unittest.TestCase):
    def test_ternary_encoding_and_rejection(self):
        self.assertEqual([pack_bitnet_ternary(w) for w in (-1, 0, 1)], [3, 0, 1])
        for w in (-1, 0, 1):
            self.assertEqual(decode_ternary_code(pack_bitnet_ternary(w)), w)
        with self.assertRaises(ValueError):
            pack_bitnet_ternary(-2)
        with self.assertRaises(ValueError):
            decode_ternary_code(2)

    def test_exhaustive_65535_ternary_4input_lut62_identity(self):
        """Verify 4-input TernaryPairInitHex + direct 16-bit sign-ext for every X in [-32767, +32767]."""
        for code in (0, 1, 3):
            s0, s1 = code & 1, (code >> 1) & 1
            w = decode_ternary_code(code)
            # Evaluate the 4-bit nibble lookup for every 2-bit input pair once, then check all 65,535 X.
            pair_map = [
                eval_lut62(TERNARY_PAIR_INIT_HEX, p & 1, (p >> 1) & 1, s0, s1, 0) for p in range(4)
            ]
            for x in range(-32767, 32768):
                xb = x & 0xFFFF
                y16 = 0
                for b in range(8):
                    o5, o6 = pair_map[(xb >> (2 * b)) & 3]
                    y16 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                y_signed = y16 - 0x10000 if (y16 & 0x8000) else y16
                self.assertEqual(y_signed + s1, w * x)

    def test_lane_range_and_modular_wrap(self):
        for xv in (X_MAX, -X_MAX, 32767, -32767):
            for code in (0, 1, 3):
                p = group_partials([[code] * GROUP for _ in range(ROWS)], [xv] * GROUP)[0]
                self.assertTrue(LANE_MIN <= p <= LANE_MAX)
        rng = random.Random(158)
        for _ in range(256):
            x = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            codes = [rng.choice((0, 1, 3)) for _ in range(GROUP)]
            exact = group_partials([codes] * ROWS, x)[0]
            acc = 0
            order = list(range(GROUP))
            rng.shuffle(order)
            for k in order:
                acc = lane_wrap24(acc + decode_ternary_code(codes[k]) * x[k])
            self.assertEqual(acc, exact)

    def test_quantize_per_tensor_and_forbids_code2(self):
        rng = random.Random(15816)
        w_bf16 = [[float_to_bf16_bits(rng.gauss(0.0, 0.25)) for _ in range(2 * GROUP)] for _ in range(ROWS)]
        codes, scales = quantize_w1p58a16_bitnet(w_bf16)
        self.assertEqual(len(scales), ROWS)
        self.assertEqual(len(set(scales)), 1)
        for row in codes:
            self.assertNotIn(2, row)
        x_bf16 = [float_to_bf16_bits(rng.uniform(0.5, 1.0) * rng.choice((-1, 1))) for _ in range(2 * GROUP)]
        for g in range(2):
            x_q, e_g, inv = bfp16_quantize_group(x_bf16[g * GROUP : (g + 1) * GROUP])
            self.assertFalse(inv)
            partials = group_partials([row[g * GROUP : (g + 1) * GROUP] for row in codes], x_q)
            for r in range(ROWS):
                s = bf16_bits_to_float(scales[r])
                hw = math.ldexp(float(partials[r]), e_g - STEP_BIAS) * s
                ref = sum(
                    decode_ternary_code(codes[r][g * GROUP + k])
                    * s
                    * bf16_bits_to_float(x_bf16[g * GROUP + k])
                    for k in range(GROUP)
                )
                self.assertAlmostEqual(hw, ref, places=10)
        seen = {c for _, _, mat in directed_groups() for row in mat for c in row}
        self.assertEqual(seen, {0, 1, 3})

    def test_hybrid_one58_a27_biased_c_and_zero_borrow(self):
        """Exhaustively verify 65,535-value biased MSB LUT6_2, A27=w1*2^24+w0, and ^0x800000."""
        for c0 in (0, 1, 3):
            for c1 in (0, 1, 3):
                a27 = _pack_dual_row_a27_ternary(c0, c1)
                self.assertEqual(a27, (decode_ternary_code(c1) << 24) + decode_ternary_code(c0))
                self.assertTrue(-(1 << 26) <= a27 <= (1 << 26) - 1)

        for code in (0, 1, 3):
            s0, s1 = code & 1, (code >> 1) & 1
            w = decode_ternary_code(code)
            lo_map = [
                eval_lut62(TERNARY_PAIR_INIT_HEX, p & 1, (p >> 1) & 1, s0, s1, 0) for p in range(4)
            ]
            hi_map = [
                eval_lut62(TERNARY_BIASED_MSB_PAIR_INIT_HEX, p & 1, (p >> 1) & 1, s0, s1, 0)
                for p in range(4)
            ]
            for x in range(-32767, 32768):
                xb = x & 0xFFFF
                u0 = 0
                for b in range(7):
                    o5, o6 = lo_map[(xb >> (2 * b)) & 3]
                    u0 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                o5, o6 = hi_map[(xb >> 14) & 3]
                u0 |= (o5 << 14) | (o6 << 15)
                self.assertTrue(0 <= u0 <= 65535)
                self.assertEqual(u0 - 32768 + s1, w * x)

        def encode_c58(x: int, ce: int, co: int, is_head: bool) -> int:
            xb = x & 0xFFFF
            u0, yo = 0, 0
            for b in range(8):
                h = TERNARY_BIASED_MSB_PAIR_INIT_HEX if b == 7 else TERNARY_PAIR_INIT_HEX
                o5, o6 = eval_lut62(h, (xb >> (2 * b)) & 1, (xb >> (2 * b + 1)) & 1, ce & 1, (ce >> 1) & 1, 0)
                u0 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                o5, o6 = eval_lut62(
                    TERNARY_PAIR_INIT_HEX,
                    (xb >> (2 * b)) & 1,
                    (xb >> (2 * b + 1)) & 1,
                    co & 1,
                    (co >> 1) & 1,
                    0,
                )
                yo |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
            y1 = _sext(yo, 16)
            lo24 = u0 | ((3 << 17) if is_head else 0)
            return _sext(((y1 & ((1 << 34) - 1)) << 24) | lo24, 58)

        rng = random.Random(0x15816)
        trials = [
            ([xv] * GROUP, [ce] * GROUP, [co] * GROUP)
            for xv in (-32767, -32640, 0, 32640, 32767)
            for ce in (0, 1, 3)
            for co in (0, 1, 3)
        ]
        for _ in range(128):
            trials.append(
                (
                    [rng.randint(-32767, 32767) for _ in range(GROUP)],
                    [rng.choice((0, 1, 3)) for _ in range(GROUP)],
                    [rng.choice((0, 1, 3)) for _ in range(GROUP)],
                )
            )
        for xs, ce_vec, co_vec in trials:
            done_b1_e = sum((ce_vec[32 * s + 2 * q + 1] >> 1) & 1 for s in range(4) for q in range(16))
            done_b1_o = sum((co_vec[32 * s + 2 * q + 1] >> 1) & 1 for s in range(4) for q in range(16))
            acc_e, acc_o = 0, 0
            for step in range(4):
                base = 32 * step
                le, lo = [], []
                for c in range(4):
                    p58 = 0
                    for j in range(4):
                        ka = base + 8 * j + 2 * c
                        kc = ka + 1
                        p58 = _sext(
                            p58
                            + _pack_dual_row_a27_ternary(ce_vec[ka], co_vec[ka]) * xs[ka]
                            + encode_c58(xs[kc], ce_vec[kc], co_vec[kc], j == 0),
                            58,
                        )
                    p_bits = p58 & ((1 << 58) - 1)
                    self.assertEqual((p_bits >> 21) & 0x7, 0)
                    le.append(p_bits & ((1 << 21) - 1))
                    lo.append(_sext((p_bits >> 24) & ((1 << 21) - 1), 21))
                s01_e = le[0] + le[1]
                s23_e = le[2] + le[3] + (done_b1_e if step == 3 else 0)
                s01_o = lo[0] + lo[1]
                s23_o = lo[2] + lo[3] + (done_b1_o if step == 3 else 0)
                acc_e = (acc_e + s01_e + s23_e) & 0xFFFFFF
                acc_o = (acc_o + s01_o + s23_o) & 0xFFFFFF
            self.assertEqual(
                _sext(acc_e ^ 0x800000, 24),
                sum(decode_ternary_code(c) * x for c, x in zip(ce_vec, xs)),
            )
            self.assertEqual(
                _sext(acc_o, 24),
                sum(decode_ternary_code(c) * x for c, x in zip(co_vec, xs)),
            )


if __name__ == "__main__":
    unittest.main()
