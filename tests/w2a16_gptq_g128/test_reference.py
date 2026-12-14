# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W2A16_GPTQ_G128 oracle and INT2 LUT6_2 encoding."""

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
    STRIPES,
    X_MAX,
    bf16_bits_to_float,
    bfp16_dequantize_group,
    bfp16_quantize_group,
    eval_lut62,
    float_to_bf16_bits,
    lane_wrap24,
    pack_packet,
    pack_result,
)
from reference import (  # noqa: E402
    decode_int2_code,
    directed_groups,
    group_partials,
    pack_uint2_offset,
    quantize_w2a16_gptq_g128,
)


INT2_PAIR_INIT_HEX = "0F33F0003355CC00"
INT2_SIGN_PAIR_INIT_HEX = "5555AA0058585858"
INT2_BIASED_SIGN_PAIR_INIT_HEX = "5555AA00A7A7A7A7"


def _sext(val: int, bits: int) -> int:
    v = val & ((1 << bits) - 1)
    return v - (1 << bits) if (v >> (bits - 1)) else v


def _pack_dual_row_a27_int2(c0: int, c1: int) -> int:
    w0_sign = (c0 >> 1) & 1
    top3 = (_sext(c1, 2) - w0_sign) & 0x7
    mid22 = 0x3FFFFF if w0_sign else 0
    return _sext((top3 << 24) | (mid22 << 2) | (c0 & 3), 27)


class W2A16GptqG128Tests(unittest.TestCase):
    def test_exact_window_all_65536_bf16(self):
        finite = [b for b in range(1 << 16) if ((b >> 7) & 0xFF) != 0xFF]
        for e_group in (1, 2, 8, 100, 127, 200, 254):
            anchor = e_group << 7
            values = [b for b in finite if max((b >> 7) & 0xFF, 1) <= e_group]
            for start in range(0, len(values), GROUP - 1):
                chunk = values[start : start + GROUP - 1]
                chunk.extend([0] * (GROUP - 1 - len(chunk)))
                chunk.append(anchor)
                x, e, inv = bfp16_quantize_group(chunk)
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

    def test_bfp16_rne_ties_and_specials(self):
        vec = [0] * GROUP
        vec[0] = 0x3F80
        vec[1] = (119 << 7) | 0x01
        vec[2] = (119 << 7) | 0x03
        vec[3] = 0x8000 | (119 << 7) | 0x03
        x, e, inv = bfp16_quantize_group(vec)
        self.assertEqual((e, inv, x[:4]), (127, False, [16384, 64, 66, -66]))

        for special in (0x7F80, 0xFF80, 0x7FC0):
            nf = [0x3F80] * GROUP
            nf[13] = special
            x, e, inv = bfp16_quantize_group(nf)
            self.assertEqual((e, inv, x), (0, True, [0] * GROUP))

    def test_uint2_offset_and_int2_lut62_truth_table(self):
        self.assertEqual([decode_int2_code(c) for c in range(4)], [0, 1, -2, -1])
        for q in range(4):
            self.assertEqual(decode_int2_code(pack_uint2_offset(q)), q - 2)
        with self.assertRaises(ValueError):
            pack_uint2_offset(4)

        rng = random.Random(0x216)
        xs = [0, 1, -1, 2, -2, 32640, -32640, 32767, -32767] + [rng.randint(-32767, 32767) for _ in range(1024)]
        for x in xs:
            xb = x & 0xFFFF
            for code in range(4):
                s0, s1 = code & 1, (code >> 1) & 1
                y16 = 0
                for b in range(8):
                    i0 = 0 if b == 0 else ((xb >> (2 * b - 1)) & 1)
                    i1 = (xb >> (2 * b)) & 1
                    i2 = (xb >> (2 * b + 1)) & 1
                    o5, o6 = eval_lut62(INT2_PAIR_INIT_HEX, i0, i1, i2, s0, s1)
                    y16 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                sign_bit, _ = eval_lut62(INT2_SIGN_PAIR_INIT_HEX, (xb >> 15) & 1, s0, s1, 0, 0)
                y17 = (sign_bit << 16) | y16
                y_signed = y17 - (1 << 17) if sign_bit else y17
                self.assertEqual(y_signed + s1, decode_int2_code(code) * x)

    def test_lane_range_modular_wrap_and_packing(self):
        for xv in (X_MAX, -X_MAX, 32767, -32767):
            for code in range(4):
                p = group_partials([[code] * GROUP for _ in range(ROWS)], [xv] * GROUP)[0]
                self.assertTrue(LANE_MIN <= p <= LANE_MAX)
        rng = random.Random(17)
        for _ in range(256):
            x = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            codes = [rng.randrange(4) for _ in range(GROUP)]
            exact = group_partials([codes] * ROWS, x)[0]
            acc = 0
            order = list(range(GROUP))
            rng.shuffle(order)
            for k in order:
                acc = lane_wrap24(acc + decode_int2_code(codes[k]) * x[k])
            self.assertEqual(acc, exact)
        x32 = [rng.randint(-32767, 32767) for _ in range(STRIPES)]
        c32 = [[rng.randrange(4) for _ in range(STRIPES)] for _ in range(ROWS)]
        pkt = pack_packet(x32, c32)
        for k in range(STRIPES):
            raw = (pkt >> (16 * k)) & 0xFFFF
            self.assertEqual(raw - 0x10000 if raw >= 0x8000 else raw, x32[k])
            for r in range(ROWS):
                self.assertEqual((pkt >> (512 + 2 * (8 * k + r))) & 3, c32[r][k])
        partials = [rng.randint(LANE_MIN, LANE_MAX) for _ in range(ROWS)]
        res = pack_result(partials)
        for r in range(ROWS):
            raw = (res >> (24 * r)) & 0xFFFFFF
            self.assertEqual(raw - (1 << 24) if raw >= (1 << 23) else raw, partials[r])

    def test_quantize_g128_and_directed_coverage(self):
        rng = random.Random(216128)
        w_bf16 = [[float_to_bf16_bits(rng.gauss(0.0, 0.25)) for _ in range(2 * GROUP)] for _ in range(ROWS)]
        codes, scales = quantize_w2a16_gptq_g128(w_bf16)
        self.assertEqual((len(scales), len(scales[0])), (ROWS, 2))
        x_bf16 = [float_to_bf16_bits(rng.uniform(0.5, 1.0) * rng.choice((-1, 1))) for _ in range(2 * GROUP)]
        for g in range(2):
            x_q, e_g, inv = bfp16_quantize_group(x_bf16[g * GROUP : (g + 1) * GROUP])
            self.assertFalse(inv)
            partials = group_partials([row[g * GROUP : (g + 1) * GROUP] for row in codes], x_q)
            for r in range(ROWS):
                s = bf16_bits_to_float(scales[r][g])
                hw = math.ldexp(float(partials[r]), e_g - STEP_BIAS) * s
                ref = sum(
                    decode_int2_code(codes[r][g * GROUP + k])
                    * s
                    * bf16_bits_to_float(x_bf16[g * GROUP + k])
                    for k in range(GROUP)
                )
                self.assertAlmostEqual(hw, ref, places=10)
        seen = {c for _, _, mat in directed_groups() for row in mat for c in row}
        self.assertEqual(seen, {0, 1, 2, 3})

    def test_hybrid_one58_a27_biased_c_and_zero_borrow(self):
        """Verify Hybrid INT24 ONE58 A27=w1*2^24+w0, biased C, P[23:21]==0, and ^0x800000."""
        for c0 in range(4):
            for c1 in range(4):
                a27 = _pack_dual_row_a27_int2(c0, c1)
                self.assertEqual(a27, (decode_int2_code(c1) << 24) + decode_int2_code(c0))
                self.assertTrue(-(1 << 26) <= a27 <= (1 << 26) - 1)

        def encode_c58(x: int, ce: int, co: int, is_head: bool) -> int:
            xb = x & 0xFFFF
            ye, yo = 0, 0
            for b in range(8):
                i0 = 0 if b == 0 else ((xb >> (2 * b - 1)) & 1)
                i1, i2 = (xb >> (2 * b)) & 1, (xb >> (2 * b + 1)) & 1
                o5, o6 = eval_lut62(INT2_PAIR_INIT_HEX, i0, i1, i2, ce & 1, (ce >> 1) & 1)
                ye |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                o5, o6 = eval_lut62(INT2_PAIR_INIT_HEX, i0, i1, i2, co & 1, (co >> 1) & 1)
                yo |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
            u0_msb, y1_msb = eval_lut62(
                INT2_BIASED_SIGN_PAIR_INIT_HEX,
                (xb >> 15) & 1,
                ce & 1,
                (ce >> 1) & 1,
                co & 1,
                (co >> 1) & 1,
            )
            u0 = (u0_msb << 16) | ye
            self.assertTrue(1 <= u0 <= 131070)
            y1 = _sext((y1_msb << 16) | yo, 17)
            lo24 = u0 | ((1 << 18) if is_head else 0)
            return _sext(((y1 & ((1 << 34) - 1)) << 24) | lo24, 58)

        rng = random.Random(0x216128)
        trials = [
            ([xv] * GROUP, [ce] * GROUP, [co] * GROUP)
            for xv in (-32767, -32640, 0, 32640, 32767)
            for ce in range(4)
            for co in range(4)
        ]
        for _ in range(128):
            trials.append(
                (
                    [rng.randint(-32767, 32767) for _ in range(GROUP)],
                    [rng.randrange(4) for _ in range(GROUP)],
                    [rng.randrange(4) for _ in range(GROUP)],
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
                            + _pack_dual_row_a27_int2(ce_vec[ka], co_vec[ka]) * xs[ka]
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
                self.assertTrue(0 <= s01_e < (1 << 22) and 0 <= s23_e < (1 << 22))
                self.assertTrue(-(1 << 21) <= s01_o < (1 << 21) and -(1 << 21) <= s23_o < (1 << 21))
                acc_e = (acc_e + s01_e + s23_e) & 0xFFFFFF
                acc_o = (acc_o + s01_o + s23_o) & 0xFFFFFF
            self.assertEqual(
                _sext(acc_e ^ 0x800000, 24),
                sum(decode_int2_code(c) * x for c, x in zip(ce_vec, xs)),
            )
            self.assertEqual(
                _sext(acc_o, 24),
                sum(decode_int2_code(c) * x for c, x in zip(co_vec, xs)),
            )


if __name__ == "__main__":
    unittest.main()
