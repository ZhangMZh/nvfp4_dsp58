# SPDX-License-Identifier: MIT
"""Cross-layer consistency check across CMake, C++14 precision.hpp, Python, and directory layout."""

from pathlib import Path
import re
import unittest

from precision_registry import PRECISIONS


ROOT = Path(__file__).resolve().parents[1]


def parse_cmake_registry(path: Path) -> dict:
    text = path.read_text()
    entries = {}
    blocks = re.split(r"(?:else)?if\(PRECISION_NAME STREQUAL \"([A-Z0-9_]+)\"\)", text)
    for idx in range(1, len(blocks), 2):
        name = blocks[idx]
        section = blocks[idx + 1].split("else()")[0]
        vals = {}
        for key in (
            "PRECISION_ID",
            "WEIGHT_BITS",
            "ACT_BITS",
            "WEIGHT_SCALE_GROUP_SIZE",
            "ACT_SCALE_GROUP_SIZE",
            "COMPUTE_GROUP_SIZE",
            "INLINE_BLOCK_SCALING",
            "WEIGHT_SCALE_PER_TENSOR",
        ):
            m = re.search(rf"set\({key}\s+(\d+)\)", section)
            if not m:
                raise AssertionError(f"Missing {key} for {name} in {path}")
            vals[key] = int(m.group(1))
        m = re.search(r'set\(PRECISION_SLUG\s+"([^"]+)"\)', section)
        if not m:
            raise AssertionError(f"Missing PRECISION_SLUG for {name} in {path}")
        vals["PRECISION_SLUG"] = m.group(1)
        entries[name] = vals
    return entries


def parse_cpp_header(path: Path) -> dict:
    text = path.read_text()
    enum_ids = {}
    for m in re.finditer(r"^\s*([a-z0-9_]+)\s*=\s*(\d+)U", text, re.M):
        enum_ids[m.group(1)] = int(m.group(2))

    entries = {}
    pattern = re.compile(
        r"template\s*<>\s*struct\s+precision_traits<precision_t::([a-z0-9_]+)>\s*\{(.*?)\};",
        re.S,
    )
    for m in pattern.finditer(text):
        slug, body = m.group(1), m.group(2)
        name_m = re.search(r'kName\s*=\s*"([A-Z0-9_]+)"', body)
        if not name_m:
            raise AssertionError(f"Missing kName in C++ traits for {slug}")
        name = name_m.group(1)

        def get_uint(field: str) -> int:
            fm = re.search(rf"{field}\s*=\s*(kScalePerTensor|(\d+)U?)", body)
            if not fm:
                raise AssertionError(f"Missing {field} in C++ traits for {name}")
            return 0 if fm.group(1) == "kScalePerTensor" else int(fm.group(2))

        def get_bool(field: str) -> bool:
            fm = re.search(rf"{field}\s*=\s*(true|false)", body)
            if not fm:
                raise AssertionError(f"Missing {field} in C++ traits for {name}")
            return fm.group(1) == "true"

        entries[name] = {
            "PRECISION_SLUG": slug,
            "PRECISION_ID": enum_ids[slug],
            "WEIGHT_BITS": get_uint("kWeightBits"),
            "ACT_BITS": get_uint("kActBits"),
            "WEIGHT_SCALE_GROUP_SIZE": get_uint("kWeightScaleGroupSize"),
            "ACT_SCALE_GROUP_SIZE": get_uint("kActScaleGroupSize"),
            "COMPUTE_GROUP_SIZE": get_uint("kComputeGroupSize"),
            "INLINE_BLOCK_SCALING": int(get_bool("kInlineBlockScaling")),
            "WEIGHT_SCALE_PER_TENSOR": int(get_bool("kWeightScalePerTensor")),
        }
    return entries


class TaxonomyTests(unittest.TestCase):
    def test_cmake_and_python_match(self):
        cmake_entries = parse_cmake_registry(ROOT / "cmake/PrecisionRegistry.cmake")
        self.assertEqual(set(cmake_entries), set(PRECISIONS))
        for name, spec in PRECISIONS.items():
            c = cmake_entries[name]
            self.assertEqual(c["PRECISION_SLUG"], spec.slug, name)
            self.assertEqual(c["PRECISION_ID"], spec.precision_id, name)
            self.assertEqual(c["WEIGHT_BITS"], spec.weight_bits, name)
            self.assertEqual(c["ACT_BITS"], spec.act_bits, name)
            self.assertEqual(c["WEIGHT_SCALE_GROUP_SIZE"], spec.weight_scale_group_size, name)
            self.assertEqual(c["ACT_SCALE_GROUP_SIZE"], spec.act_scale_group_size, name)
            self.assertEqual(c["COMPUTE_GROUP_SIZE"], spec.compute_group_size, name)
            self.assertEqual(c["INLINE_BLOCK_SCALING"], int(spec.inline_block_scaling), name)
            self.assertEqual(c["WEIGHT_SCALE_PER_TENSOR"], int(spec.weight_scale_per_tensor), name)

    def test_cpp_header_and_python_match(self):
        cpp_entries = parse_cpp_header(ROOT / "hls/include/dsp58/precision.hpp")
        self.assertEqual(set(cpp_entries), set(PRECISIONS))
        for name, spec in PRECISIONS.items():
            h = cpp_entries[name]
            self.assertEqual(h["PRECISION_SLUG"], spec.slug, name)
            self.assertEqual(h["PRECISION_ID"], spec.precision_id, name)
            self.assertEqual(h["WEIGHT_BITS"], spec.weight_bits, name)
            self.assertEqual(h["ACT_BITS"], spec.act_bits, name)
            self.assertEqual(h["WEIGHT_SCALE_GROUP_SIZE"], spec.weight_scale_group_size, name)
            self.assertEqual(h["ACT_SCALE_GROUP_SIZE"], spec.act_scale_group_size, name)
            self.assertEqual(h["COMPUTE_GROUP_SIZE"], spec.compute_group_size, name)
            self.assertEqual(h["INLINE_BLOCK_SCALING"], int(spec.inline_block_scaling), name)
            self.assertEqual(h["WEIGHT_SCALE_PER_TENSOR"], int(spec.weight_scale_per_tensor), name)

    def test_per_precision_directory_symmetry(self):
        for name, spec in PRECISIONS.items():
            s = spec.slug
            for rel in (
                f"docs/{s}.md",
                f"rtl/spinal/src/{s}",
                f"rtl/generated/{s}/{s}_core.sv",
                f"rtl/generated/{s}/{s}_axis.sv",
                f"rtl/generated/{s}/{s}_rtl.sv",
                f"rtl/tb/{s}/fixture.sv",
                f"rtl/tb/{s}/tb_core.sv",
                f"rtl/tb/{s}/tb_stream.sv",
                f"hls/include/dsp58/{s}.hpp",
                f"hls/src/{s}/model.cpp",
                f"hls/src/{s}/top.cpp",
                f"hls/tb/{s}/test.cpp",
                f"hls/scripts/{s}.json.in",
                f"tests/{s}/reference.py",
                f"tests/{s}/test_reference.py",
            ):
                self.assertTrue((ROOT / rel).exists(), f"Missing {rel} for {name}")

    def test_unique_ids_and_slugs(self):
        ids = [spec.precision_id for spec in PRECISIONS.values()]
        slugs = [spec.slug for spec in PRECISIONS.values()]
        self.assertEqual(len(ids), len(set(ids)))
        self.assertEqual(len(slugs), len(set(slugs)))


if __name__ == "__main__":
    unittest.main()
