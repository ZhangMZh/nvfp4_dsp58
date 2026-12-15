# SPDX-License-Identifier: MIT
"""Unit tests for the pure-Python W3A16_GPTQ_G128 oracle, W3-32DSP Hybrid M+C, and 512b 3:4 gearbox."""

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
    eval_lut62,
    float_to_bf16_bits,
)
from reference import (  # noqa: E402
    GROUP,
    OUT_LANE_BITS,
    OUT_LANE_MAX,
    OUT_LANE_MIN,
    ROWS,
    STEPS,
    STRIPES,
    decode_int3_code,
    directed_groups,
    group_partials,
    pack_group_streams_512,
    pack_packet,
    pack_result,
    pack_signed_weight,
    pack_uint3_offset,
    quantize_w3a16_gptq_g128,
)


INT3_LSB_PAIR_INIT_HEX = "55FFAA0078787878"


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


def _encode_int3_c18(x16: int, code: int, biased_sign: bool) -> int:
    """Bit-exact model of the RTL's 18-bit odd-stripe INT3 C-port encoder."""
    xb = x16 & 0xFFFF
    tb = (3 * x16) & 0x3FFFF

    def x_ext(idx: int) -> int:
        if idx < 0:
            return 0
        if idx >= 16:
            return (xb >> 15) & 1
        return (xb >> idx) & 1

    b0 = code & 1
    b1 = (code >> 1) & 1
    b2 = (code >> 2) & 1
    sub = code & 3
    out = ((b0 & (xb & 1)) ^ b2) & 1
    for i in range(1, 18):
        if sub == 0:
            pos, neg = 0, 1 ^ x_ext(i - 2)
        elif sub == 1:
            pos, neg = x_ext(i), 1 ^ ((tb >> i) & 1)
        elif sub == 2:
            pos, neg = x_ext(i - 1), 1 ^ x_ext(i - 1)
        else:
            pos, neg = (tb >> i) & 1, 1 ^ x_ext(i)
        bit = neg if b2 else pos
        if biased_sign and i == 17:
            bit ^= 1
        out |= bit << i
    return out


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

    def test_exhaustive_int3_c18_encoder_and_lsb_lut62(self):
        """Exhaustively prove w*X == sext18(Y18) + b2 across all 65,535 X and all 8 INT3 codes."""
        for x0 in (0, 1):
            for ce in range(8):
                for co in range(8):
                    o5, o6 = eval_lut62(
                        INT3_LSB_PAIR_INIT_HEX, x0, ce & 1, (ce >> 2) & 1, co & 1, (co >> 2) & 1
                    )
                    self.assertEqual(o5, ((ce & 1) & x0) ^ ((ce >> 2) & 1))
                    self.assertEqual(o6, ((co & 1) & x0) ^ ((co >> 2) & 1))

        for code in range(8):
            w = decode_int3_code(code)
            b2 = (code >> 2) & 1
            for x in range(-32767, 32768):
                y18 = _encode_int3_c18(x, code, biased_sign=False)
                u18 = _encode_int3_c18(x, code, biased_sign=True)
                self.assertEqual(_sext(y18, 18) + b2, w * x)
                self.assertEqual(u18, _sext(y18, 18) + (1 << 17))
                self.assertTrue(3 <= u18 <= 262140)

    def test_hybrid_32dsp_chain2_lane_isolation_and_bias_cancel(self):
        """Verify 2-DSP sub-chain lane 0 stays strictly inside [+14, +1,048,560] with zero bit-23 borrow."""
        extremes = (-32767, -32640, -1, 0, 1, 32640, 32767)
        for c0a, c1a in ((4, 4), (4, 3), (3, 4), (3, 3), (0, 0), (5, 7)):
            for c0c, c1c in ((4, 4), (3, 4), (4, 3), (3, 3), (0, 0), (6, 2)):
                a27 = _pack_dual_row_a27(c0a, c1a)
                for xa in extremes:
                    for xc in extremes:
                        u0 = _encode_int3_c18(xc, c0c, biased_sign=True)
                        y1 = _sext(_encode_int3_c18(xc, c1c, biased_sign=False), 18)
                        c_head = (y1 << 23) + (1 << 18) + u0
                        c_tail = (y1 << 23) + u0
                        p0 = a27 * xa + c_head
                        p1 = p0 + a27 * xa + c_tail
                        p1_bits = p1 & ((1 << 58) - 1)
                        lo23 = p1_bits & ((1 << 23) - 1)
                        self.assertTrue(14 <= lo23 <= 1048560)
                        self.assertEqual((p1_bits >> 21) & 3, 0)
                        hi22 = _sext((p1_bits >> 23) & ((1 << 22) - 1), 22)
                        exp_lo = 2 * (decode_int3_code(c0a) * xa + decode_int3_code(c0c) * xc - ((c0c >> 2) & 1)) + (1 << 19)
                        exp_hi = 2 * (decode_int3_code(c1a) * xa + decode_int3_code(c1c) * xc - ((c1c >> 2) & 1))
                        self.assertEqual(lo23, exp_lo)
                        self.assertEqual(hi22, exp_hi)

        rng = random.Random(0x31632)
        mask25 = (1 << 25) - 1
        for _ in range(256):
            xs = [rng.randint(-32767, 32767) for _ in range(GROUP)]
            c0s = [rng.randrange(8) for _ in range(GROUP)]
            c1s = [rng.randrange(8) for _ in range(GROUP)]
            grp_even, grp_odd = 0, 0
            b2_even = sum((c0s[t] >> 2) & 1 for t in range(1, GROUP, 2))
            b2_odd = sum((c1s[t] >> 2) & 1 for t in range(1, GROUP, 2))
            for step in range(STEPS):
                base = step * STRIPES
                lanes_even, lanes_odd = [], []
                for c in range(4):
                    p = 0
                    for j in range(2):
                        ka = base + 8 * j + 2 * c
                        kc = ka + 1
                        a27 = _pack_dual_row_a27(c0s[ka], c1s[ka])
                        u0 = _encode_int3_c18(xs[kc], c0s[kc], biased_sign=True)
                        y1 = _sext(_encode_int3_c18(xs[kc], c1s[kc], biased_sign=False), 18)
                        c58 = (y1 << 23) + ((1 << 18) if j == 0 else 0) + u0
                        p += a27 * xs[ka] + c58
                    pb = p & ((1 << 58) - 1)
                    lanes_even.append(pb & ((1 << 21) - 1))
                    lanes_odd.append(_sext((pb >> 23) & ((1 << 22) - 1), 22))
                pkt_even = sum(lanes_even) + (b2_even if step == STEPS - 1 else 0)
                pkt_odd = sum(lanes_odd) + (b2_odd if step == STEPS - 1 else 0)
                grp_even = (grp_even + pkt_even) & mask25
                grp_odd = (grp_odd + pkt_odd) & mask25
            got_even = _sext(grp_even ^ (1 << 24), 25)
            got_odd = _sext(grp_odd, 25)
            self.assertEqual(got_even, sum(decode_int3_code(c) * x for c, x in zip(c0s, xs)))
            self.assertEqual(got_odd, sum(decode_int3_code(c) * x for c, x in zip(c1s, xs)))

    def test_512bit_gearbox_and_25bit_packing(self):
        for xv in (X_MAX, -X_MAX, 32767, -32767):
            for code in range(8):
                p = group_partials([[code] * GROUP for _ in range(ROWS)], [xv] * GROUP)[0]
                self.assertTrue(OUT_LANE_MIN <= p <= OUT_LANE_MAX)
        peak = group_partials([[4] * GROUP for _ in range(ROWS)], [-32767] * GROUP)[0]
        self.assertEqual(peak, 16776704)
        self.assertGreater(peak, (1 << 23) - 1)

        rng = random.Random(3161)
        x128 = [rng.randint(-32767, 32767) for _ in range(GROUP)]
        c128 = [[rng.randrange(8) for _ in range(GROUP)] for _ in range(ROWS)]
        act_words, wt_words = pack_group_streams_512(x128, c128)
        self.assertEqual((len(act_words), len(wt_words)), (4, 6))

        wt_idx, rem = 0, 0
        for step in range(STEPS):
            act_slice = (act_words[step // 2] >> (256 * (step & 1))) & ((1 << 256) - 1)
            phase = step & 3
            if phase == 0:
                w = wt_words[wt_idx]
                wt_idx += 1
                wt_slice = w & ((1 << 384) - 1)
                rem = (w >> 384) & ((1 << 128) - 1)
            elif phase == 1:
                w = wt_words[wt_idx]
                wt_idx += 1
                wt_slice = rem | ((w & ((1 << 256) - 1)) << 128)
                rem = (w >> 256) & ((1 << 256) - 1)
            elif phase == 2:
                w = wt_words[wt_idx]
                wt_idx += 1
                wt_slice = rem | ((w & ((1 << 128) - 1)) << 256)
                rem = (w >> 128) & ((1 << 384) - 1)
            else:
                wt_slice = rem
            exp_pkt = pack_packet(
                x128[step * STRIPES : (step + 1) * STRIPES],
                [row[step * STRIPES : (step + 1) * STRIPES] for row in c128],
            )
            self.assertEqual(act_slice | (wt_slice << 256), exp_pkt)
        self.assertEqual(wt_idx, 6)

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
