# SPDX-License-Identifier: MIT
"""Independent pure-Python oracle for W2A16_GPTQ_G128 (INT2 G128 x BFP-16 A16).

Evaluates exact 128-element group partials `sum(w * X)` directly from decoded
2-bit two's-complement weights without using the RTL's LUT6_2 decomposition.
"""

from pathlib import Path
import random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    GROUP,
    LANE_MAX,
    LANE_MIN,
    ROWS,
    STEPS,
    STRIPES,
    X_MAX,
    bf16_bits_to_float,
    bfp16_quantize_group,
    float_to_bf16_bits,
    pack_packet,
    pack_result,
    rne_signed_double,
)


def decode_int2_code(code: int) -> int:
    """Decode 2-bit two's-complement INT2 code: 00->0, 01->+1, 10->-2, 11->-1."""
    if not (0 <= code <= 3):
        raise ValueError(f"INT2 code must be in [0, 3], got {code}")
    return code - 4 * (code >> 1)


def pack_uint2_offset(q_val: int) -> int:
    """Map offset-binary uint2 q in [0..3] (w = q - 2) to 2-bit two's-complement code."""
    if not (0 <= q_val <= 3):
        raise ValueError(f"uint2 must be in [0, 3], got {q_val}")
    return q_val ^ 2


def quantize_w2a16_gptq_g128(w_bf16_rows):
    """W2A16_GPTQ_G128 quantization: G128 BF16 scales, w in {-2,-1,0,+1}."""
    rows = len(w_bf16_rows)
    if rows == 0 or len(w_bf16_rows[0]) == 0 or len(w_bf16_rows[0]) % GROUP != 0:
        raise ValueError("Invalid W2A16_GPTQ_G128 matrix shape")
    cols = len(w_bf16_rows[0])
    groups = cols // GROUP
    codes_out, scales_out = [], []
    for r in range(rows):
        row_codes, row_scales = [], []
        for g in range(groups):
            chunk = [bf16_bits_to_float(b) for b in w_bf16_rows[r][g * GROUP : (g + 1) * GROUP]]
            max_pos = max((v for v in chunk if v > 0.0), default=0.0)
            max_neg = max((-v for v in chunk if v < 0.0), default=0.0)
            raw_scale = max(max(max_pos, 0.5 * max_neg), 1e-5)
            s_bf16 = float_to_bf16_bits(raw_scale)
            s = bf16_bits_to_float(s_bf16)
            row_scales.append(s_bf16)
            for v in chunk:
                w = max(-2, min(1, rne_signed_double(v / s)))
                row_codes.append(pack_uint2_offset(w + 2))
        codes_out.append(row_codes)
        scales_out.append(row_scales)
    return codes_out, scales_out


def group_partials(codes_8x128, x_128):
    assert len(codes_8x128) == ROWS and len(x_128) == GROUP
    partials = []
    for row in range(ROWS):
        row_codes = codes_8x128[row]
        assert len(row_codes) == GROUP
        acc = sum(decode_int2_code(c) * x for c, x in zip(row_codes, x_128))
        assert LANE_MIN <= acc <= LANE_MAX
        partials.append(acc)
    return partials


def directed_groups():
    allowed = (0, 1, 2, 3)
    neg, pos = 2, 1

    yield "zeros", [0] * GROUP, [[0] * GROUP for _ in range(ROWS)]
    for xv in (32767, -32767, X_MAX, -X_MAX):
        yield f"x{xv}_neg2", [xv] * GROUP, [[neg] * GROUP for _ in range(ROWS)]
        yield f"x{xv}_pos1", [xv] * GROUP, [[pos] * GROUP for _ in range(ROWS)]

    alt_x = [32767 if k % 2 == 0 else -32767 for k in range(GROUP)]
    alt_c = [neg if k % 2 == 0 else pos for k in range(GROUP)]
    yield "alternating_worst", alt_x, [list(alt_c) for _ in range(ROWS)]

    yield "lane_isolation", [32767] * GROUP, [[pos if r % 2 == 0 else neg] * GROUP for r in range(ROWS)]
    yield "lane_isolation_swapped", [-32767] * GROUP, [[neg if r % 2 == 0 else pos] * GROUP for r in range(ROWS)]

    x_pat = [1000 + k if k % 2 == 0 else -3000 - k for k in range(GROUP)]
    c_pat = [
        [
            allowed[(r + (k // 2)) % len(allowed)]
            if k % 2 == 0
            else allowed[(r * 3 + (k // 2) * 5 + 1) % len(allowed)]
            for k in range(GROUP)
        ]
        for r in range(ROWS)
    ]
    yield "pair_patterns", x_pat, c_pat

    for pos_k in (0, 31, 32, 63, 64, 127):
        x_s = [0] * GROUP
        x_s[pos_k] = -32767
        yield f"single_outlier_k{pos_k}", x_s, [[neg] * GROUP for _ in range(ROWS)]

    x_oh = [k - 64 for k in range(GROUP)]
    c_oh = [[pos if r == (k // 16) else 0 for k in range(GROUP)] for r in range(ROWS)]
    yield "one_hot_rows", x_oh, c_oh

    nz_codes = (1, 2, 3)
    for k_pos in range(GROUP):
        x_pos = [0] * GROUP
        x_pos[k_pos] = 17311 if (k_pos % 2 == 0) else -21947
        codes_pos = [[0] * GROUP for _ in range(ROWS)]
        for r in range(ROWS):
            codes_pos[r][k_pos] = nz_codes[(k_pos + r) % len(nz_codes)]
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
            x, _, _ = bfp16_quantize_group(bf16)
        codes = [[rng.randrange(4) for _ in range(GROUP)] for _ in range(ROWS)]
        yield f"random_{i}", x, codes


def write_vectors(output_dir: Path, seed: int = 0x216128, random_count: int = 2000) -> tuple:
    output_dir.mkdir(parents=True, exist_ok=True)
    rng = random.Random(seed)
    packet_lines, expected_lines = [], []
    group_count = 0
    for _, x, codes in list(directed_groups()) + list(random_groups(rng, random_count)):
        partials = group_partials(codes, x)
        for step in range(STEPS):
            lo, hi = step * STRIPES, (step + 1) * STRIPES
            pkt = pack_packet(x[lo:hi], [row[lo:hi] for row in codes])
            packet_lines.append(f"{pkt:0256x}\n")
        expected_lines.append(f"{pack_result(partials):048x}\n")
        group_count += 1
    (output_dir / "packets.mem").write_text("".join(packet_lines))
    (output_dir / "expected.mem").write_text("".join(expected_lines))
    return len(packet_lines), group_count


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Write W2A16_GPTQ_G128 golden vectors.")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    n_packets, n_groups = write_vectors(args.output_dir)
    print(f"Wrote {n_packets} packets / {n_groups} groups (W2A16_GPTQ_G128) to {args.output_dir}")
