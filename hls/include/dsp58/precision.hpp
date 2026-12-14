// SPDX-License-Identifier: MIT
#pragma once
#include <cstdint>

// Unified precision taxonomy and scale-sharing metadata.
//
// Select exactly one active precision macro:
//   DSP58_PRECISION_NVFP4_BLOCK16   : W4A4 E2M1 x E2M1, inline E4M3 block-16 scaling
//   DSP58_PRECISION_W2A16_GPTQ_G128 : W2 INT2 GPTQ (G128 BF16 scale) x A16 BFP-16 (G128)
//   DSP58_PRECISION_W1P58A16_BITNET   : W1.58 ternary BitNet (per-tensor BF16 scale) x A16 BFP-16 (G128)
//   DSP58_PRECISION_W3A16_GPTQ_G128   : W3 INT3 GPTQ (G128 BF16 scale) x A16 BFP-16 (G128)
//   DSP58_PRECISION_W1A16_BINARY_G256 : W1 binary {-1,+1} (G256 BF16 scale) x A16 BFP-16 (G256)

namespace dsp58 {

// Scale group size 0 denotes per-tensor / per-channel (full-K) scaling rather than sub-K grouping.
constexpr unsigned kScalePerTensor = 0U;

enum class precision_t : std::uint32_t {
    nvfp4_block16 = 10416U,
    w2a16_gptq_g128 = 216128U,
    w1p58a16_bitnet = 15816U,
    w3a16_gptq_g128 = 316128U,
    w1a16_binary_g256 = 116256U,
};

enum class scale_format_t : std::uint8_t {
    none = 0U,
    e4m3 = 1U,
    bf16 = 2U,
    bfp16_exp8 = 3U,
};

template <precision_t Precision> struct precision_traits;

template <> struct precision_traits<precision_t::nvfp4_block16> {
    static constexpr const char *kName = "NVFP4_BLOCK16";
    static constexpr unsigned kWeightBits = 4U;
    static constexpr unsigned kActBits = 4U;
    static constexpr unsigned kWeightScaleGroupSize = 16U;
    static constexpr unsigned kActScaleGroupSize = 16U;
    static constexpr unsigned kComputeGroupSize = 16U;
    static constexpr bool kInlineBlockScaling = true;
    static constexpr bool kWeightScalePerTensor = false;
    static constexpr scale_format_t kWeightScaleFormat = scale_format_t::e4m3;
    static constexpr scale_format_t kActScaleFormat = scale_format_t::e4m3;
};

template <> struct precision_traits<precision_t::w2a16_gptq_g128> {
    static constexpr const char *kName = "W2A16_GPTQ_G128";
    static constexpr unsigned kWeightBits = 2U;
    static constexpr unsigned kActBits = 16U;
    static constexpr unsigned kWeightScaleGroupSize = 128U;
    static constexpr unsigned kActScaleGroupSize = 128U;
    static constexpr unsigned kComputeGroupSize = 128U;
    static constexpr bool kInlineBlockScaling = false;
    static constexpr bool kWeightScalePerTensor = false;
    static constexpr scale_format_t kWeightScaleFormat = scale_format_t::bf16;
    static constexpr scale_format_t kActScaleFormat = scale_format_t::bfp16_exp8;
};

template <> struct precision_traits<precision_t::w1p58a16_bitnet> {
    static constexpr const char *kName = "W1P58A16_BITNET";
    static constexpr unsigned kWeightBits = 2U;
    static constexpr unsigned kActBits = 16U;
    static constexpr unsigned kWeightScaleGroupSize = kScalePerTensor;
    static constexpr unsigned kActScaleGroupSize = 128U;
    static constexpr unsigned kComputeGroupSize = 128U;
    static constexpr bool kInlineBlockScaling = false;
    static constexpr bool kWeightScalePerTensor = true;
    static constexpr scale_format_t kWeightScaleFormat = scale_format_t::bf16;
    static constexpr scale_format_t kActScaleFormat = scale_format_t::bfp16_exp8;
};

template <> struct precision_traits<precision_t::w3a16_gptq_g128> {
    static constexpr const char *kName = "W3A16_GPTQ_G128";
    static constexpr unsigned kWeightBits = 3U;
    static constexpr unsigned kActBits = 16U;
    static constexpr unsigned kWeightScaleGroupSize = 128U;
    static constexpr unsigned kActScaleGroupSize = 128U;
    static constexpr unsigned kComputeGroupSize = 128U;
    static constexpr bool kInlineBlockScaling = false;
    static constexpr bool kWeightScalePerTensor = false;
    static constexpr scale_format_t kWeightScaleFormat = scale_format_t::bf16;
    static constexpr scale_format_t kActScaleFormat = scale_format_t::bfp16_exp8;
};

template <> struct precision_traits<precision_t::w1a16_binary_g256> {
    static constexpr const char *kName = "W1A16_BINARY_G256";
    static constexpr unsigned kWeightBits = 1U;
    static constexpr unsigned kActBits = 16U;
    static constexpr unsigned kWeightScaleGroupSize = 256U;
    static constexpr unsigned kActScaleGroupSize = 256U;
    static constexpr unsigned kComputeGroupSize = 256U;
    static constexpr bool kInlineBlockScaling = false;
    static constexpr bool kWeightScalePerTensor = false;
    static constexpr scale_format_t kWeightScaleFormat = scale_format_t::bf16;
    static constexpr scale_format_t kActScaleFormat = scale_format_t::bfp16_exp8;
};

#if defined(DSP58_PRECISION_NVFP4_BLOCK16)
constexpr precision_t kActivePrecision = precision_t::nvfp4_block16;
#elif defined(DSP58_PRECISION_W2A16_GPTQ_G128)
constexpr precision_t kActivePrecision = precision_t::w2a16_gptq_g128;
#elif defined(DSP58_PRECISION_W1P58A16_BITNET)
constexpr precision_t kActivePrecision = precision_t::w1p58a16_bitnet;
#elif defined(DSP58_PRECISION_W3A16_GPTQ_G128)
constexpr precision_t kActivePrecision = precision_t::w3a16_gptq_g128;
#elif defined(DSP58_PRECISION_W1A16_BINARY_G256)
constexpr precision_t kActivePrecision = precision_t::w1a16_binary_g256;
#else
#error "Define one DSP58_PRECISION_* macro (NVFP4_BLOCK16, W2A16_GPTQ_G128, W1P58A16_BITNET, " \
       "W3A16_GPTQ_G128, or W1A16_BINARY_G256)"
#endif

using active_precision = precision_traits<kActivePrecision>;

#ifdef DSP58_WEIGHT_SCALE_GROUP_SIZE
static_assert(DSP58_WEIGHT_SCALE_GROUP_SIZE == active_precision::kWeightScaleGroupSize,
              "DSP58_WEIGHT_SCALE_GROUP_SIZE macro mismatch with active precision traits");
#endif
#ifdef DSP58_ACT_SCALE_GROUP_SIZE
static_assert(DSP58_ACT_SCALE_GROUP_SIZE == active_precision::kActScaleGroupSize,
              "DSP58_ACT_SCALE_GROUP_SIZE macro mismatch with active precision traits");
#endif
#ifdef DSP58_COMPUTE_GROUP_SIZE
static_assert(DSP58_COMPUTE_GROUP_SIZE == active_precision::kComputeGroupSize,
              "DSP58_COMPUTE_GROUP_SIZE macro mismatch with active precision traits");
#endif
#ifdef DSP58_INLINE_BLOCK_SCALING
static_assert((DSP58_INLINE_BLOCK_SCALING != 0) == active_precision::kInlineBlockScaling,
              "DSP58_INLINE_BLOCK_SCALING macro mismatch with active precision traits");
#endif
#ifdef DSP58_WEIGHT_SCALE_PER_TENSOR
static_assert((DSP58_WEIGHT_SCALE_PER_TENSOR != 0) == active_precision::kWeightScalePerTensor,
              "DSP58_WEIGHT_SCALE_PER_TENSOR macro mismatch with active precision traits");
#endif

} // namespace dsp58
