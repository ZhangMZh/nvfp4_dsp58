# SPDX-License-Identifier: MIT
"""Shared pure-Python BFP-16 activation codec and packet helpers for A16 oracles.

No AMD tools or third-party Python packages required.
"""

import math
import struct


ROWS = 8
STRIPES = 32
STEPS = 4
GROUP = STRIPES * STEPS  # 128 elements per BFP-16 group
X_BITS = 16
STEP_BIAS = 127 + (X_BITS - 2)  # 141: value = X * 2**(E_g - 141)
X_MAX = 255 << 7  # 32640
LANE_BITS = 24
LANE_MIN = -(1 << (LANE_BITS - 1))
LANE_MAX = (1 << (LANE_BITS - 1)) - 1


def float_to_bf16_bits(val: float) -> int:
    """Round a Python float via FP32 to BF16 (RNE with NaN quietening)."""
    u = struct.unpack("<I", struct.pack("<f", float(val)))[0]
    if (u & 0x7FFFFFFF) > 0x7F800000:
        return ((u >> 16) | 0x40) & 0xFFFF
    return ((u + 0x7FFF + ((u >> 16) & 1)) >> 16) & 0xFFFF


def bf16_bits_to_float(bits: int) -> float:
    return struct.unpack("<f", struct.pack("<I", (bits & 0xFFFF) << 16))[0]


def _rne_shift(magnitude: int, shift: int) -> int:
    if magnitude == 0:
        return 0
    if shift >= 0:
        return magnitude << shift
    s = min(-shift, 40)
    q = magnitude >> s
    rem = magnitude & ((1 << s) - 1)
    half = 1 << (s - 1)
    if rem > half or (rem == half and (q & 1)):
        return q + 1
    return q


def rne_signed_double(value: float) -> int:
    neg = value < 0.0
    a = -value if neg else value
    fl = math.floor(a)
    diff = a - fl
    q = int(fl)
    if diff > 0.5 or (diff == 0.5 and (q & 1)):
        q += 1
    return -q if neg else q


def bfp16_quantize_group(bf16_bits, group_size: int = GROUP):
    """Convert one BFP-16 group (default 128 elements) to (X[group_size], E_g, invalid)."""
    if len(bf16_bits) != group_size:
        raise ValueError(f"Expected {group_size} BF16 elements, got {len(bf16_bits)}")
    e_group = 0
    invalid = False
    for raw in bf16_bits:
        exp = (raw >> 7) & 0xFF
        frac = raw & 0x7F
        if exp == 0xFF:
            invalid = True
        elif exp != 0 or frac != 0:
            e_eff = exp if exp > 0 else 1
            if e_eff > e_group:
                e_group = e_eff
    if invalid:
        return [0] * group_size, 0, True
    if e_group == 0:
        return [0] * group_size, 0, False
    out = []
    for raw in bf16_bits:
        sign = (raw >> 15) & 1
        exp = (raw >> 7) & 0xFF
        frac = raw & 0x7F
        if exp == 0 and frac == 0:
            out.append(0)
            continue
        mag = (frac | 0x80) if exp > 0 else frac
        e_eff = exp if exp > 0 else 1
        shift = e_eff - e_group + (X_BITS - 9)
        abs_x = _rne_shift(mag, shift)
        out.append(-abs_x if sign else abs_x)
    return out, e_group, False


def bfp16_dequantize_group(x_vals, e_group: int):
    if e_group == 0:
        return [0.0] * len(x_vals)
    exp = e_group - STEP_BIAS
    return [math.ldexp(float(v), exp) for v in x_vals]


def pack_packet(x_32, codes_8x32) -> int:
    """Pack 32 signed int16 activations in [511:0] and 8x32 2-bit codes in [1023:512]."""
    value = 0
    for k in range(STRIPES):
        value |= (x_32[k] & 0xFFFF) << (16 * k)
    for k in range(STRIPES):
        for row in range(ROWS):
            value |= (codes_8x32[row][k] & 3) << (512 + 2 * (8 * k + row))
    return value


def pack_result(partials_8) -> int:
    value = 0
    for row in range(ROWS):
        assert LANE_MIN <= partials_8[row] <= LANE_MAX
        value |= (partials_8[row] & 0xFFFFFF) << (24 * row)
    return value


def lane_wrap24(value: int) -> int:
    value &= (1 << 24) - 1
    return value - (1 << 24) if (value >> 23) else value


def eval_lut62(init_hex: str, i0: int, i1: int, i2: int, i3: int, i4: int) -> tuple:
    """Evaluate a Versal LUT6_2 (I5 = 1) directly from its 64-bit INIT hex."""
    init_val = int(init_hex, 16)
    idx = (i4 << 4) | (i3 << 3) | (i2 << 2) | (i1 << 1) | i0
    o5 = (init_val >> idx) & 1
    o6 = (init_val >> (32 + idx)) & 1
    return o5, o6
