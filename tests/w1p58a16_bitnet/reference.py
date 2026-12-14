# SPDX-License-Identifier: MIT
"""Independent pure-Python oracle for W1P58A16_BITNET (1.58-bit ternary x BFP-16 A16).

Evaluates exact 128-element group partials `sum(w * X)` directly from ternary weights
`w in {-1, 0, +1}` encoded as `{3, 0, 1}` (strictly forbidding code `2`).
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


def decode_ternary_code(code: int) -> int:
    """Decode BitNet ternary code: 00->0, 01->+1, 11->-1 (forbids 10)."""
    if code == 0:
        return 0
    if code == 1:
        return 1
    if code == 3:
        return -1
    raise ValueError(f"Forbidden BitNet ternary weight code: {code}")


def pack_bitnet_ternary(w_val: int) -> int:
    if w_val not in (-1, 0, 1):
        raise ValueError(f"BitNet ternary weight must be in {{-1, 0, +1}}, got {w_val}")
    return w_val & 3


def quantize_w1p58a16_bitnet(w_bf16_rows):
    """W1P58A16_BITNET quantization: per-tensor absmean BF16 scale, w in {-1,0,+1}."""
    rows = len(w_bf16_rows)
    if rows == 0 or len(w_bf16_rows[0]) == 0 or len(w_bf16_rows[0]) % GROUP != 0:
        raise ValueError("Invalid W1P58A16_BITNET matrix shape")
    cols = len(w_bf16_rows[0])
    abs_sum = sum(abs(bf16_bits_to_float(b)) for row in w_bf16_rows for b in row)
    gamma = max(abs_sum / float(rows * cols), 1e-5)
    s_bf16 = float_to_bf16_bits(gamma)
    codes_out = []
    for row in w_bf16_rows:
        row_codes = []
        for b in row:
            v = bf16_bits_to_float(b)
            w = max(-1, min(1, rne_signed_double(v / gamma)))
            row_codes.append(pack_bitnet_ternary(w))
        codes_out.append(row_codes)
    return codes_out, [s_bf16] * rows


def group_partials(codes_8x128, x_128):
    assert len(codes_8x128) == ROWS and len(x_128) == GROUP
    partials = []
    for row in range(ROWS):
        row_codes = codes_8x128[row]
        assert len(row_codes) == GROUP
        acc = sum(decode_ternary_code(c) * x for c, x in zip(row_codes, x_128))
        assert LANE_MIN <= acc <= LANE_MAX
        partials.append(acc)
    return partials


def directed_groups():
    allowed = (0, 1, 3)
    neg, pos = 3, 1

    yield "zeros", [0] * GROUP, [[0] * GROUP for _ in range(ROWS)]
    for xv in (32767, -32767, X_MAX, -X_MAX):
        yield f"x{xv}_neg1", [xv] * GROUP, [[neg] * GROUP for _ in range(ROWS)]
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

    nz_codes = (1, 3)
    for k_pos in range(GROUP):
        x_pos = [0] * GROUP
        x_pos[k_pos] = 17311 if (k_pos % 2 == 0) else -21947
        codes_pos = [[0] * GROUP for _ in range(ROWS)]
        for r in range(ROWS):
            codes_pos[r][k_pos] = nz_codes[(k_pos + r) % len(nz_codes)]
        yield f"pos_k{k_pos}", x_pos, codes_pos


def random_groups(rng: random.Random, count: int):
    allowed = (0, 1, 3)
    for i in range(count):
        if i % 2 == 0:
            x = [rng.randint(-32767, 32767) for _ in range(GROUP)]
        else:
            bf16 = [
                float_to_bf16_bits(rng.gauss(0.0, 1.0) * (80.0 if rng.random() < 0.02 else 1.0))
                for _ in range(GROUP)
            ]
            x, _, _ = bfp16_quantize_group(bf16)
        codes = [[rng.choice(allowed) for _ in range(GROUP)] for _ in range(ROWS)]
        yield f"random_{i}", x, codes


def write_vectors(output_dir: Path, seed: int = 0x15816, random_count: int = 2000) -> tuple:
    output_dir.mkdir(parents=True, exist_ok=True)
    rng = random.Random(seed)
    packet_lines, expected_lines = [], []
    group_count = 0
    for _, x, codes in list(directed_groups()) + list(random_groups(rng, random_count)):
        for row in codes:
            assert 2 not in row, "W1P58A16_BITNET must never emit code 2"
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

    parser = argparse.ArgumentParser(description="Write W1P58A16_BITNET golden vectors.")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    n_packets, n_groups = write_vectors(args.output_dir)
    print(f"Wrote {n_packets} packets / {n_groups} groups (W1P58A16_BITNET) to {args.output_dir}")
