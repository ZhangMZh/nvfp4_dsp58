# SPDX-License-Identifier: MIT
"""Canonical precision taxonomy shared across tests and tools."""

from dataclasses import dataclass


SCALE_PER_TENSOR = 0


@dataclass(frozen=True)
class PrecisionSpec:
    name: str
    slug: str
    precision_id: int
    weight_bits: int
    act_bits: int
    weight_scale_group_size: int
    act_scale_group_size: int
    compute_group_size: int
    inline_block_scaling: bool
    weight_scale_per_tensor: bool


PRECISIONS = {
    "NVFP4_BLOCK16": PrecisionSpec(
        name="NVFP4_BLOCK16",
        slug="nvfp4_block16",
        precision_id=10416,
        weight_bits=4,
        act_bits=4,
        weight_scale_group_size=16,
        act_scale_group_size=16,
        compute_group_size=16,
        inline_block_scaling=True,
        weight_scale_per_tensor=False,
    ),
    "W2A16_GPTQ_G128": PrecisionSpec(
        name="W2A16_GPTQ_G128",
        slug="w2a16_gptq_g128",
        precision_id=216128,
        weight_bits=2,
        act_bits=16,
        weight_scale_group_size=128,
        act_scale_group_size=128,
        compute_group_size=128,
        inline_block_scaling=False,
        weight_scale_per_tensor=False,
    ),
    "W1P58A16_BITNET": PrecisionSpec(
        name="W1P58A16_BITNET",
        slug="w1p58a16_bitnet",
        precision_id=15816,
        weight_bits=2,
        act_bits=16,
        weight_scale_group_size=SCALE_PER_TENSOR,
        act_scale_group_size=128,
        compute_group_size=128,
        inline_block_scaling=False,
        weight_scale_per_tensor=True,
    ),
    "W3A16_GPTQ_G128": PrecisionSpec(
        name="W3A16_GPTQ_G128",
        slug="w3a16_gptq_g128",
        precision_id=316128,
        weight_bits=3,
        act_bits=16,
        weight_scale_group_size=128,
        act_scale_group_size=128,
        compute_group_size=128,
        inline_block_scaling=False,
        weight_scale_per_tensor=False,
    ),
    "W1A16_BINARY_G256": PrecisionSpec(
        name="W1A16_BINARY_G256",
        slug="w1a16_binary_g256",
        precision_id=116256,
        weight_bits=1,
        act_bits=16,
        weight_scale_group_size=256,
        act_scale_group_size=256,
        compute_group_size=256,
        inline_block_scaling=False,
        weight_scale_per_tensor=False,
    ),
}
