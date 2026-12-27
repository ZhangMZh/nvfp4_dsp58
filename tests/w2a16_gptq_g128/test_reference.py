# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W2A16_GPTQ_G128 oracle and 48-DSP ONE58 3-row encoding."""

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
INT2_DUAL_BIASED_SIGN_PAIR_INIT_HEX = "AAAA55FFA7A7A7A7"


def _sext(val: int, bits: int) -> int:
    v = val & ((1 << bits) - 1)
    return v - (1 << bits) if (v >> (bits - 1)) else v


def _encode_low16_lut(x: int, code: int) -> int:
    xb = x & 0xFFFF
    s0, s1 = code & 1, (code >> 1) & 1
    y16 = 0
    for b in range(8):
        i0 = 0 if b == 0 else ((xb >> (2 * b - 1)) & 1)
        i1 = (xb >> (2 * b)) & 1
        i2 = (xb >> (2 * b + 1)) & 1
        o5, o6 = eval_lut62(INT2_PAIR_INIT_HEX, i0, i1, i2, s0, s1)
        y16 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
    return y16


def _encode_stripe_8rows(x: int, codes_8) -> list:
    """Encode one stripe across 8 rows using the exact RTL LUT6_2 primitives."""
    x_msb = (x >> 15) & 1
    lows = [_encode_low16_lut(x, codes_8[r]) for r in range(ROWS)]

    def dual_biased(r0: int, r1: int) -> tuple:
        c0, c1 = codes_8[r0], codes_8[r1]
        return eval_lut62(
            INT2_DUAL_BIASED_SIGN_PAIR_INIT_HEX,
            x_msb,
            c0 & 1,
            (c0 >> 1) & 1,
            c1 & 1,
            (c1 >> 1) & 1,
        )

    s0, s1 = dual_biased(0, 1)
    s3, s4 = dual_biased(3, 4)
    s6, s7 = dual_biased(6, 7)
    s2, s5 = eval_lut62(
        INT2_SIGN_PAIR_INIT_HEX,
        x_msb,
        codes_8[2] & 1,
        (codes_8[2] >> 1) & 1,
        codes_8[5] & 1,
        (codes_8[5] >> 1) & 1,
    )
    signs = (s0, s1, s2, s3, s4, s5, s6, s7)
    return [(signs[r] << 16) | lows[r] for r in range(ROWS)]


def _pack_group58(u_lo17: int, u_mid17: int, y_top17) -> int:
    slot0 = u_lo17 & 0x1FFFF
    slot1 = u_mid17 & 0x1FFFF
    slot2 = 0 if y_top17 is None else (_sext(y_top17, 17) & 0xFFFFF)
    return _sext((slot2 << 38) | (slot1 << 19) | slot0, 58)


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

    def test_uint2_offset_and_exhaustive_int2_lut62_truth_tables(self):
        self.assertEqual([decode_int2_code(c) for c in range(4)], [0, 1, -2, -1])
        for q in range(4):
            self.assertEqual(decode_int2_code(pack_uint2_offset(q)), q - 2)
        with self.assertRaises(ValueError):
            pack_uint2_offset(4)

        # Exhaustive 32-entry truth-table equivalence between unbiased and dual-biased sign LUTs.
        for x_msb in (0, 1):
            for c0 in range(4):
                for c1 in range(4):
                    s0, s1 = eval_lut62(
                        INT2_SIGN_PAIR_INIT_HEX,
                        x_msb,
                        c0 & 1,
                        (c0 >> 1) & 1,
                        c1 & 1,
                        (c1 >> 1) & 1,
                    )
                    b0, b1 = eval_lut62(
                        INT2_DUAL_BIASED_SIGN_PAIR_INIT_HEX,
                        x_msb,
                        c0 & 1,
                        (c0 >> 1) & 1,
                        c1 & 1,
                        (c1 >> 1) & 1,
                    )
                    self.assertEqual((b0, b1), (s0 ^ 1, s1 ^ 1))

        # Pre-tabulate LUT6_2 outputs over 5-bit index and exhaustively prove all 65,535 X x 4 codes.
        pair_lut = [
            eval_lut62(INT2_PAIR_INIT_HEX, i0, i1, i2, s0, s1)
            for s1 in (0, 1)
            for s0 in (0, 1)
            for i2 in (0, 1)
            for i1 in (0, 1)
            for i0 in (0, 1)
        ]
        for x in range(-32767, 32768):
            xb = x & 0xFFFF
            x_msb = (xb >> 15) & 1
            for code in range(4):
                s0, s1 = code & 1, (code >> 1) & 1
                code_base = (code << 3)
                y16 = 0
                for b in range(8):
                    i0 = 0 if b == 0 else ((xb >> (2 * b - 1)) & 1)
                    i1 = (xb >> (2 * b)) & 1
                    i2 = (xb >> (2 * b + 1)) & 1
                    o5, o6 = pair_lut[code_base | (i2 << 2) | (i1 << 1) | i0]
                    y16 |= (o5 << (2 * b)) | (o6 << (2 * b + 1))
                sign_bit, _ = eval_lut62(INT2_SIGN_PAIR_INIT_HEX, x_msb, s0, s1, 0, 0)
                biased_bit, _ = eval_lut62(INT2_DUAL_BIASED_SIGN_PAIR_INIT_HEX, x_msb, s0, s1, 0, 0)
                y_signed = _sext((sign_bit << 16) | y16, 17)
                u_biased = (biased_bit << 16) | y16
                self.assertEqual(y_signed + s1, decode_int2_code(code) * x)
                self.assertEqual(u_biased, y_signed + (1 << 16))
                self.assertTrue(1 <= u_biased <= 131070)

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

    def test_one58_three_row_19_19_20_zero_borrow_and_equivalence(self):
        """Verify 48-DSP INT24 ONE58 (USE_MULT=NONE) 19+19+20 3-row packing and ^0x800000."""
        group_rows = ((0, 1, 2), (3, 4, 5), (6, 7, None))

        def eval_hw_group(codes_8x128, x_128):
            done_b1 = [sum((c >> 1) & 1 for c in codes_8x128[r]) for r in range(ROWS)]
            for cnt in done_b1:
                self.assertTrue(0 <= cnt <= 128)

            grp_acc = [0] * ROWS
            for step in range(4):
                base = 32 * step
                enc = [
                    _encode_stripe_8rows(x_128[base + k], [codes_8x128[r][base + k] for r in range(ROWS)])
                    for k in range(STRIPES)
                ]
                sub_lanes = [[] for _ in range(ROWS)]
                for g, (r0, r1, r2) in enumerate(group_rows):
                    for c in range(8):
                        p58 = 0
                        exp0, exp1, exp2 = 0, 0, 0
                        for j in range(2):
                            kab = 16 * j + 2 * c
                            kc = kab + 1
                            wab = _pack_group58(
                                enc[kab][r0],
                                enc[kab][r1],
                                None if r2 is None else enc[kab][r2],
                            )
                            wc = _pack_group58(
                                enc[kc][r0],
                                enc[kc][r1],
                                None if r2 is None else enc[kc][r2],
                            )
                            p58 = _sext(p58 + wab + wc, 58)
                            exp0 += enc[kab][r0] + enc[kc][r0]
                            exp1 += enc[kab][r1] + enc[kc][r1]
                            if r2 is not None:
                                exp2 += _sext(enc[kab][r2], 17) + _sext(enc[kc][r2], 17)

                        p_bits = p58 & ((1 << 58) - 1)
                        slot0 = p_bits & 0x7FFFF
                        slot1 = (p_bits >> 19) & 0x7FFFF
                        slot2 = _sext((p_bits >> 38) & 0xFFFFF, 20)
                        # Strictly positive and < 2^19: zero borrow and zero carry across slots.
                        self.assertTrue(4 <= slot0 <= 524280)
                        self.assertTrue(4 <= slot1 <= 524280)
                        self.assertEqual(slot0, exp0)
                        self.assertEqual(slot1, exp1)
                        self.assertEqual(slot2, exp2)
                        if r2 is None:
                            self.assertEqual(slot2, 0)
                        else:
                            self.assertTrue(-262140 <= slot2 <= 262136)

                        sub_lanes[r0].append(slot0)
                        sub_lanes[r1].append(slot1)
                        if r2 is not None:
                            sub_lanes[r2].append(slot2)

                for r in range(ROWS):
                    is_biased = (r % 3) != 2
                    lanes = sub_lanes[r]
                    q = [lanes[2 * i] + lanes[2 * i + 1] for i in range(4)]
                    b1_term = done_b1[r] if step == 3 else 0
                    s01 = q[0] + q[1]
                    s23 = q[2] + q[3] + b1_term
                    if is_biased:
                        for qv in q:
                            self.assertTrue(8 <= qv < (1 << 20))
                        self.assertTrue(16 <= s01 < (1 << 22) and 16 <= s23 < (1 << 22))
                    else:
                        for qv in q:
                            self.assertTrue(-(1 << 19) <= qv < (1 << 19))
                        self.assertTrue(-(1 << 21) <= s01 < (1 << 21) and -(1 << 21) <= s23 < (1 << 21))
                    pkt = (s01 + s23) & 0xFFFFFF
                    grp_acc[r] = pkt if step == 0 else ((grp_acc[r] + pkt) & 0xFFFFFF)

            out = []
            for r in range(ROWS):
                raw24 = (grp_acc[r] ^ 0x800000) if ((r % 3) != 2) else grp_acc[r]
                out.append(_sext(raw24, 24))
            return out

        # 1. Worst-case slot crosstalk corners (slot0/slot1 at +4 or +524280 while slot2 at +-262140).
        for xv in (-32767, -32640, 0, 32640, 32767):
            for c_lo in range(4):
                for c_top in range(4):
                    codes = [
                        [c_lo if (r % 3) == 0 else ((c_lo ^ 3) if (r % 3) == 1 else c_top)] * GROUP
                        for r in range(ROWS)
                    ]
                    xs = [xv] * GROUP
                    self.assertEqual(eval_hw_group(codes, xs), group_partials(codes, xs))

        # 2. All directed oracle groups.
        for _, xs, codes in directed_groups():
            self.assertEqual(eval_hw_group(codes, xs), group_partials(codes, xs))

        # 3. Random 8x128 groups.
        rng = random.Random(0x480158)
        for _ in range(128):
            xs = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            codes = [[rng.randrange(4) for _ in range(GROUP)] for _ in range(ROWS)]
            self.assertEqual(eval_hw_group(codes, xs), group_partials(codes, xs))


if __name__ == "__main__":
    unittest.main()
