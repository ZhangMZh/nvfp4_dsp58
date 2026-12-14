// SPDX-License-Identifier: MIT
#pragma once
#include "dsp58/precision.hpp"
#include <ap_int.h>
#include <hls_stream.h>

#ifndef DSP58_PRECISION_NVFP4_BLOCK16
#error "dsp58/nvfp4_block16.hpp requires DSP58_PRECISION_NVFP4_BLOCK16"
#endif

namespace dsp58 {
namespace nvfp4_block16 {

using block_pair = ap_uint<144>;
using dot_result = ap_uint<64>;
constexpr unsigned fraction_bits = 20U;

// Low nibble is element zero. Bits 63:0 contain a, bits 127:64 contain b,
// bits 135:128 contain scale_a, bits 143:136 contain scale_b.
inline block_pair pack(ap_uint<64> a, ap_uint<64> b, ap_uint<8> scale_a, ap_uint<8> scale_b) {
    block_pair value = 0;
    value.range(63, 0) = a;
    value.range(127, 64) = b;
    value.range(135, 128) = scale_a;
    value.range(143, 136) = scale_b;
    return value;
}

// Status is outside the signed 48-bit Q27.20 result; bits 63:49 are zero.
inline ap_int<48> result_value(dot_result word) {
    return ap_int<48>(word.range(47, 0));
}

inline bool result_invalid(dot_result word) {
    return word[48];
}

} // namespace nvfp4_block16
} // namespace dsp58

// One input/output transaction per call. RTL blackbox: II=1, latency 5.
void nvfp4_block16_rtl(hls::stream<dsp58::nvfp4_block16::block_pair> &input,
                       hls::stream<dsp58::nvfp4_block16::dot_result> &output);
void nvfp4_block16_hls(hls::stream<dsp58::nvfp4_block16::block_pair> &input,
                       hls::stream<dsp58::nvfp4_block16::dot_result> &output);
