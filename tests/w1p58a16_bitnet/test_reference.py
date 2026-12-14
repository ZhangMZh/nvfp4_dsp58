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


if __name__ == "__main__":
    unittest.main()
