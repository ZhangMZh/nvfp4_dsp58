# SPDX-License-Identifier: MIT
"""Independent pure-Python oracle for W1A16_BINARY_G256 (Binary {-1,+1} G256 x BFP-16 A16).

Evaluates exact 256-element group partials `sum(w * X)` directly from decoded
1-bit binary weights (`0 -> +1`, `1 -> -1`) without using the RTL's S+/S- pairing.
"""

from pathlib import Path
import random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    LANE_BITS,
    LANE_MAX,
    LANE_MIN,
    X_MAX,
    bf16_bits_to_float,
    bfp16_quantize_group,
    float_to_bf16_bits,
)


ROWS = 8
STRIPES = 32
STEPS = 8
GROUP = STRIPES * STEPS  # 256 elements per G256 group


def decode_binary_code(code: int) -> int:
    """Decode 1-bit binary sign code: 0 -> +1, 1 -> -1 (w = 1 - 2 * code)."""
    if code not in (0, 1):
        raise ValueError(f"Binary weight code must be in {{0, 1}}, got {code}")
    return -1 if code else 1


def pack_uint1_offset(q_val: int) -> int:
    """Map offset-binary uint1 q in {0, 1} (w = 2*q - 1) to 1-bit sign code."""
    if q_val not in (0, 1):
        raise ValueError(f"uint1 must be in {{0, 1}}, got {q_val}")
    return q_val ^ 1


def pack_binary_weight(w_val: int) -> int:
    if w_val not in (-1, 1):
        raise ValueError(f"Binary weight must be in {{-1, +1}}, got {w_val}")
    return 1 if w_val < 0 else 0


def quantize_w1a16_binary_g256(w_bf16_rows):
    """W1A16_BINARY_G256 quantization: G256 absmean BF16 scales, w in {-1, +1}."""
    rows = len(w_bf16_rows)
    if rows == 0 or len(w_bf16_rows[0]) == 0 or len(w_bf16_rows[0]) % GROUP != 0:
        raise ValueError("Invalid W1A16_BINARY_G256 matrix shape")
    cols = len(w_bf16_rows[0])
    groups = cols // GROUP
    codes_out, scales_out = [], []
    for r in range(rows):
        row_codes, row_scales = [], []
        for g in range(groups):
            chunk = [bf16_bits_to_float(b) for b in w_bf16_rows[r][g * GROUP : (g + 1) * GROUP]]
            raw_scale = max(sum(abs(v) for v in chunk) / float(GROUP), 1e-5)
            s_bf16 = float_to_bf16_bits(raw_scale)
            row_scales.append(s_bf16)
            for v in chunk:
                w = -1 if v < 0.0 else 1
                row_codes.append(pack_binary_weight(w))
        codes_out.append(row_codes)
        scales_out.append(row_scales)
    return codes_out, scales_out


def pack_packet(x_32, codes_8x32) -> int:
    """Pack 32 signed int16 activations in [511:0] and 8x32 1-bit codes in [767:512]."""
    value = 0
    for k in range(STRIPES):
        value |= (x_32[k] & 0xFFFF) << (16 * k)
    for k in range(STRIPES):
        for row in range(ROWS):
            value |= (codes_8x32[row][k] & 1) << (512 + ROWS * k + row)
    return value


def pack_group_streams_512(x_256, codes_8x256):
    """Pack one 8-row G256 group into 8 x 512b act words + 4 x 512b {odd_256b, even_256b} weight words."""
    assert len(x_256) == GROUP and len(codes_8x256) == ROWS
    act_words, wt_halves = [], []
    for step in range(STEPS):
        lo, hi = step * STRIPES, (step + 1) * STRIPES
        pkt = pack_packet(x_256[lo:hi], [row[lo:hi] for row in codes_8x256])
        act_words.append(pkt & ((1 << 512) - 1))
        wt_halves.append((pkt >> 512) & ((1 << 256) - 1))
    wt_words = [wt_halves[2 * s] | (wt_halves[2 * s + 1] << 256) for s in range(STEPS // 2)]
    return act_words, wt_words


def pack_result(partials_8) -> int:
    """Pack 8 exact signed 24-bit partials into 192 bits."""
    value = 0
    mask = (1 << LANE_BITS) - 1
    for row in range(ROWS):
        assert LANE_MIN <= partials_8[row] <= LANE_MAX
        value |= (partials_8[row] & mask) << (LANE_BITS * row)
    return value


def group_partials(codes_16x256, x_256):
    assert len(codes_16x256) == ROWS and len(x_256) == GROUP
    partials = []
    for row in range(ROWS):
        row_codes = codes_16x256[row]
        assert len(row_codes) == GROUP
        acc = sum(decode_binary_code(c) * x for c, x in zip(row_codes, x_256))
        assert LANE_MIN <= acc <= LANE_MAX
        partials.append(acc)
    return partials


def directed_groups():
    pos, neg = 0, 1

    yield "zeros_pos", [0] * GROUP, [[pos] * GROUP for _ in range(ROWS)]
    yield "zeros_neg", [0] * GROUP, [[neg] * GROUP for _ in range(ROWS)]
    for xv in (32767, -32767, X_MAX, -X_MAX):
        # Exercises signed 24-bit extrema +-8,388,352 (within [-8,388,608, +8,388,607]).
        yield f"x{xv}_neg1", [xv] * GROUP, [[neg] * GROUP for _ in range(ROWS)]
        yield f"x{xv}_pos1", [xv] * GROUP, [[pos] * GROUP for _ in range(ROWS)]

    alt_x = [32767 if k % 2 == 0 else -32767 for k in range(GROUP)]
    alt_c = [neg if k % 2 == 0 else pos for k in range(GROUP)]
    yield "alternating_worst", alt_x, [list(alt_c) for _ in range(ROWS)]

    yield "lane_isolation", [32767] * GROUP, [
        [pos if r % 2 == 0 else neg] * GROUP for r in range(ROWS)
    ]
    yield "lane_isolation_swapped", [-32767] * GROUP, [
        [neg if r % 2 == 0 else pos] * GROUP for r in range(ROWS)
    ]

    # Exercise all 4 (c0, c1) pair states across rows and stripe-pairs.
    x_pat = [1000 + k if k % 2 == 0 else -3000 - k for k in range(GROUP)]
    c_pat = [
        [
            ((r + (k // 2)) & 1) if k % 2 == 0 else (((r * 3 + (k // 2) * 5 + 1) >> 1) & 1)
            for k in range(GROUP)
        ]
        for r in range(ROWS)
    ]
    yield "pair_patterns", x_pat, c_pat

    for pos_k in (0, 1, 31, 32, 63, 64, 127, 128, 254, 255):
        x_s = [0] * GROUP
        x_s[pos_k] = -32767
        yield f"single_outlier_k{pos_k}", x_s, [[neg] * GROUP for _ in range(ROWS)]

    for k_pos in range(GROUP):
        x_pos = [0] * GROUP
        x_pos[k_pos] = 17311 if (k_pos % 2 == 0) else -21947
        codes_pos = [[(k_pos + r) & 1 for _ in range(GROUP)] for r in range(ROWS)]
        yield f"pos_k{k_pos}", x_pos, codes_pos


def random_groups(rng: random.Random, count: int):
    for i in range(count):
        if i % 2 == 0:
            x = [rng.randint(-32767, 32767) for _ in range(GROUP)]
        else:
            bf16 = [
                float_to_bf16_bits(rng.gauss(0.0, 1.0) * (80.0 if rng.random() < 0.02 else 1.0))
                for _ in range(GROUP)
            ]
            x, _, _ = bfp16_quantize_group(bf16, group_size=GROUP)
        codes = [[rng.randrange(2) for _ in range(GROUP)] for _ in range(ROWS)]
        yield f"random_{i}", x, codes


def write_vectors(output_dir: Path, seed: int = 0x116256, random_count: int = 2000) -> tuple:
    output_dir.mkdir(parents=True, exist_ok=True)
    rng = random.Random(seed)
    packet_lines, expected_lines = [], []
    group_count = 0
    for _, x, codes in list(directed_groups()) + list(random_groups(rng, random_count)):
        partials = group_partials(codes, x)
        for step in range(STEPS):
            lo, hi = step * STRIPES, (step + 1) * STRIPES
            pkt = pack_packet(x[lo:hi], [row[lo:hi] for row in codes])
            packet_lines.append(f"{pkt:0192x}\n")
        expected_lines.append(f"{pack_result(partials):048x}\n")
        group_count += 1
    (output_dir / "packets.mem").write_text("".join(packet_lines))
    (output_dir / "expected.mem").write_text("".join(expected_lines))
    return len(packet_lines), group_count


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Write W1A16_BINARY_G256 golden vectors.")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    n_packets, n_groups = write_vectors(args.output_dir)
    print(f"Wrote {n_packets} packets / {n_groups} groups (W1A16_BINARY_G256) to {args.output_dir}")
