# SPDX-License-Identifier: MIT
"""Independent arithmetic oracle for NVFP4_BLOCK16 (E2M1 x E2M1 with inline E4M3 block-16 scaling).

No AMD tools or third-party Python packages required.
"""

from fractions import Fraction
from pathlib import Path
import random


def q(code):
    """Decode from E2M1 fields rather than the RTL's lookup tables."""
    sign, exponent, fraction = code >> 3, (code >> 1) & 3, code & 1
    magnitude = fraction if exponent == 0 else (2 + fraction) << (exponent - 1)
    return -magnitude if sign else magnitude


def dot(a, b):
    assert len(a) == len(b) == 16
    return sum(q(x) * q(y) for x, y in zip(a, b))


def packet(a, b):
    return sum(x << (4 * i) for i, x in enumerate(a + b))


def base_vectors():
    for x in range(16):
        for y in range(16):
            yield [x] * 16, [y] * 16
    for position in range(16):
        for x in range(16):
            for y in range(16):
                a, b = [0] * 16, [0] * 16
                a[position], b[position] = x, y
                yield a, b
    for x in range(16):
        yield [x] * 16, [7, 15] * 8
    rng = random.Random(0x16D558)
    for _ in range(8192):
        yield [rng.randrange(16) for _ in range(16)], [rng.randrange(16) for _ in range(16)]


def scale(code):
    exponent, fraction = (code >> 3) & 15, code & 7
    if exponent == 15 and fraction == 7:
        return None
    value = Fraction(fraction, 8) if exponent == 0 else 1 + Fraction(fraction, 8)
    value *= Fraction(2) ** (max(exponent, 1) - 7)
    return -value if code & 128 else value


SCALES = tuple(scale(code) for code in range(256))


def scaled_dot(a, b, scale_a, scale_b):
    sa, sb = SCALES[scale_a], SCALES[scale_b]
    if sa is None or sb is None:
        return 0, True
    result = Fraction(dot(a, b), 4) * sa * sb * (1 << 20)
    assert result.denominator == 1
    return int(result), False


def scaled_packet(a, b, scale_a, scale_b):
    return packet(a, b) | (scale_a << 128) | (scale_b << 136)


def vectors():
    # Exercise changing signs/exponents/invalid flags during the initial II/latency checks.
    for index in range(1024):
        yield [7] * 16, [15 if index & 1 else 7] * 16, index & 255, (index * 37) & 255
    # Preserve every position/code pair and all base E2M1 arithmetic cases.
    for a, b in base_vectors():
        yield a, b, 0x38, 0x38
    # Every scale-byte pair, at the minimum nonzero and negative maximum dot.
    for sa in range(256):
        for sb in range(256):
            yield [1] + [0] * 15, [1] + [0] * 15, sa, sb
            yield [7] * 16, [15] * 16, sa, sb
    edges = (0, 0x80, 1, 0x81, 7, 8, 0x38, 0x77, 0x78, 0x7E, 0xFE, 0x7F, 0xFF)
    for sa in edges:
        for sb in edges:
            yield [7] * 16, [7] * 16, sa, sb
            yield [7] * 16, [7, 15] * 8, sa, sb
            yield [0, 8] * 8, [7] * 16, sa, sb
    rng = random.Random(0x5CA1ED)
    for _ in range(8192):
        yield (
            [rng.randrange(16) for _ in range(16)],
            [rng.randrange(16) for _ in range(16)],
            rng.randrange(256),
            rng.randrange(256),
        )


def write_vectors(output_dir: Path) -> int:
    output_dir.mkdir(parents=True, exist_ok=True)
    path = output_dir / "vectors.mem"
    count = 0
    with path.open("w") as output:
        for a, b, sa, sb in vectors():
            result, invalid = scaled_dot(a, b, sa, sb)
            word = (result & ((1 << 48) - 1)) | (int(invalid) << 48)
            output.write(f"{word:016x}{scaled_packet(a, b, sa, sb):036x}\n")
            count += 1
    return count


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Write NVFP4_BLOCK16 golden vectors.")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    count = write_vectors(args.output_dir)
    print(f"Wrote {count} NVFP4_BLOCK16 vectors to {args.output_dir / 'vectors.mem'}")
