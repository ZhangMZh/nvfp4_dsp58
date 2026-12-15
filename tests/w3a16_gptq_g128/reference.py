# SPDX-License-Identifier: MIT
"""Independent pure-Python oracle for W3A16_GPTQ_G128 (INT3 G128 x BFP-16 A16).

Evaluates exact 128-element group partials `sum(w * X)` directly from decoded
3-bit two's-complement weights without using the RTL's dual-row 27x24 packing.
"""

from pathlib import Path
import random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bfp16_common import (  # noqa: E402
    X_MAX,
    bf16_bits_to_float,
    bfp16_quantize_group,
    float_to_bf16_bits,
    rne_signed_double,
)


ROWS = 8
STRIPES = 16
STEPS = 8
GROUP = STRIPES * STEPS  # 128 elements per G128 group
OUT_LANE_BITS = 25
OUT_LANE_MIN = -(1 << (OUT_LANE_BITS - 1))
OUT_LANE_MAX = (1 << (OUT_LANE_BITS - 1)) - 1


def decode_int3_code(code: int) -> int:
    """Decode 3-bit two's-complement INT3 code: 0..3 -> 0..+3, 4..7 -> -4..-1."""
    if not (0 <= code <= 7):
        raise ValueError(f"INT3 code must be in [0, 7], got {code}")
    return code - 8 * (code >> 2)


def pack_uint3_offset(q_val: int) -> int:
    """Map offset-binary uint3 q in [0..7] (w = q - 4) to 3-bit two's-complement code."""
    if not (0 <= q_val <= 7):
        raise ValueError(f"uint3 must be in [0, 7], got {q_val}")
    return q_val ^ 4


def pack_signed_weight(w_val: int) -> int:
    if not (-4 <= w_val <= 3):
        raise ValueError(f"INT3 weight must be in [-4, 3], got {w_val}")
    return w_val & 7


def quantize_w3a16_gptq_g128(w_bf16_rows):
    """W3A16_GPTQ_G128 quantization: G128 BF16 scales, w in {-4..+3}."""
    rows = len(w_bf16_rows)
    if rows == 0 or len(w_bf16_rows[0]) == 0 or len(w_bf16_rows[0]) % GROUP != 0:
        raise ValueError("Invalid W3A16_GPTQ_G128 matrix shape")
    cols = len(w_bf16_rows[0])
    groups = cols // GROUP
    codes_out, scales_out = [], []
    for r in range(rows):
        row_codes, row_scales = [], []
        for g in range(groups):
            chunk = [bf16_bits_to_float(b) for b in w_bf16_rows[r][g * GROUP : (g + 1) * GROUP]]
            max_pos = max((v for v in chunk if v > 0.0), default=0.0)
            max_neg = max((-v for v in chunk if v < 0.0), default=0.0)
            raw_scale = max(max(max_pos / 3.0, max_neg / 4.0), 1e-5)
            s_bf16 = float_to_bf16_bits(raw_scale)
            s = bf16_bits_to_float(s_bf16)
            row_scales.append(s_bf16)
            for v in chunk:
                w = max(-4, min(3, rne_signed_double(v / s)))
                row_codes.append(pack_uint3_offset(w + 4))
        codes_out.append(row_codes)
        scales_out.append(row_scales)
    return codes_out, scales_out


def pack_packet(x_16, codes_8x16) -> int:
    """Pack 16 signed int16 activations in [255:0] and 8x16 3-bit codes in [639:256]."""
    value = 0
    for k in range(STRIPES):
        value |= (x_16[k] & 0xFFFF) << (16 * k)
    for k in range(STRIPES):
        for row in range(ROWS):
            value |= (codes_8x16[row][k] & 7) << (256 + 3 * (ROWS * k + row))
    return value


def pack_group_streams_512(x_128, codes_8x128):
    """Pack one G128 group into multi-rate 512b streams: 4 act words + 6 dense INT3 weight words."""
    assert len(x_128) == GROUP and len(codes_8x128) == ROWS
    step_act = []
    step_wt = []
    for step in range(STEPS):
        lo, hi = step * STRIPES, (step + 1) * STRIPES
        pkt = pack_packet(x_128[lo:hi], [row[lo:hi] for row in codes_8x128])
        step_act.append(pkt & ((1 << 256) - 1))
        step_wt.append((pkt >> 256) & ((1 << 384) - 1))
    act_words = [step_act[2 * b] | (step_act[2 * b + 1] << 256) for b in range(4)]
    wt_words = []
    for h in range(2):
        half1536 = (
            step_wt[4 * h]
            | (step_wt[4 * h + 1] << 384)
            | (step_wt[4 * h + 2] << 768)
            | (step_wt[4 * h + 3] << 1152)
        )
        for w in range(3):
            wt_words.append((half1536 >> (512 * w)) & ((1 << 512) - 1))
    return act_words, wt_words


def pack_result(partials_8) -> int:
    """Pack 8 exact signed 25-bit partials tightly into 200 bits."""
    value = 0
    mask = (1 << OUT_LANE_BITS) - 1
    for row in range(ROWS):
        assert OUT_LANE_MIN <= partials_8[row] <= OUT_LANE_MAX
        value |= (partials_8[row] & mask) << (OUT_LANE_BITS * row)
    return value


def group_partials(codes_8x128, x_128):
    assert len(codes_8x128) == ROWS and len(x_128) == GROUP
    partials = []
    for row in range(ROWS):
        row_codes = codes_8x128[row]
        assert len(row_codes) == GROUP
        acc = sum(decode_int3_code(c) * x for c, x in zip(row_codes, x_128))
        assert OUT_LANE_MIN <= acc <= OUT_LANE_MAX
        partials.append(acc)
    return partials


def directed_groups():
    allowed = tuple(range(8))
    neg4, pos3, neg3 = 4, 3, 5

    yield "zeros", [0] * GROUP, [[0] * GROUP for _ in range(ROWS)]
    for xv in (32767, -32767, X_MAX, -X_MAX):
        # Exercises signed 25-bit extrema +-16,776,704 (exceeding signed 24-bit).
        yield f"x{xv}_neg4", [xv] * GROUP, [[neg4] * GROUP for _ in range(ROWS)]
        yield f"x{xv}_pos3", [xv] * GROUP, [[pos3] * GROUP for _ in range(ROWS)]
        yield f"x{xv}_neg3", [xv] * GROUP, [[neg3] * GROUP for _ in range(ROWS)]

    alt_x = [32767 if k % 2 == 0 else -32767 for k in range(GROUP)]
    alt_c = [neg4 if k % 2 == 0 else pos3 for k in range(GROUP)]
    yield "alternating_worst", alt_x, [list(alt_c) for _ in range(ROWS)]

    # Opposite signs in paired even/odd rows stress the P[22] borrow-correction path.
    yield "lane_isolation_neg_even", [32767] * GROUP, [
        [neg4 if r % 2 == 0 else pos3] * GROUP for r in range(ROWS)
    ]
    yield "lane_isolation_pos_even", [32767] * GROUP, [
        [pos3 if r % 2 == 0 else neg4] * GROUP for r in range(ROWS)
    ]
    yield "lane_isolation_both_neg", [32767] * GROUP, [[neg4] * GROUP for _ in range(ROWS)]
    yield "lane_isolation_borrow_edge", [-32767] * GROUP, [
        [pos3 if r % 2 == 0 else neg4] * GROUP for r in range(ROWS)
    ]

    x_pat = [1000 + k if k % 2 == 0 else -3000 - k for k in range(GROUP)]
    c_pat = [
        [
            allowed[(r + k) % 8] if k % 2 == 0 else allowed[(r * 3 + k * 5 + 1) % 8]
            for k in range(GROUP)
        ]
        for r in range(ROWS)
    ]
    yield "all_code_patterns", x_pat, c_pat

    for pos_k in (0, 15, 16, 31, 32, 63, 64, 127):
        x_s = [0] * GROUP
        x_s[pos_k] = -32767
        yield f"single_outlier_k{pos_k}", x_s, [[neg4] * GROUP for _ in range(ROWS)]

    x_oh = [k - 64 for k in range(GROUP)]
    c_oh = [[pos3 if r == (k // 16) else 0 for k in range(GROUP)] for r in range(ROWS)]
    yield "one_hot_rows", x_oh, c_oh

    nz_codes = (1, 2, 3, 4, 5, 6, 7)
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
            x, _, _ = bfp16_quantize_group(bf16, group_size=GROUP)
        codes = [[rng.randrange(8) for _ in range(GROUP)] for _ in range(ROWS)]
        yield f"random_{i}", x, codes


def write_vectors(output_dir: Path, seed: int = 0x316128, random_count: int = 2000) -> tuple:
    output_dir.mkdir(parents=True, exist_ok=True)
    rng = random.Random(seed)
    packet_lines, expected_lines = [], []
    group_count = 0
    for _, x, codes in list(directed_groups()) + list(random_groups(rng, random_count)):
        partials = group_partials(codes, x)
        for step in range(STEPS):
            lo, hi = step * STRIPES, (step + 1) * STRIPES
            pkt = pack_packet(x[lo:hi], [row[lo:hi] for row in codes])
            packet_lines.append(f"{pkt:0160x}\n")
        expected_lines.append(f"{pack_result(partials):050x}\n")
        group_count += 1
    (output_dir / "packets.mem").write_text("".join(packet_lines))
    (output_dir / "expected.mem").write_text("".join(expected_lines))
    return len(packet_lines), group_count


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Write W3A16_GPTQ_G128 golden vectors.")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    n_packets, n_groups = write_vectors(args.output_dir)
    print(f"Wrote {n_packets} packets / {n_groups} groups (W3A16_GPTQ_G128) to {args.output_dir}")
