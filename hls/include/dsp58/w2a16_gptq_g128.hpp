// SPDX-License-Identifier: MIT
#pragma once
#include "dsp58/bfp16_codec.hpp"
#include "dsp58/precision.hpp"
#include <ap_int.h>
#include <hls_stream.h>

#ifndef DSP58_PRECISION_W2A16_GPTQ_G128
#error "dsp58/w2a16_gptq_g128.hpp requires DSP58_PRECISION_W2A16_GPTQ_G128"
#endif

namespace dsp58 {
namespace w2a16_gptq_g128 {

constexpr unsigned kRows = 8U;
constexpr unsigned kStripes = 32U;
constexpr unsigned kSteps = 4U;
constexpr unsigned kGroupElems = kStripes * kSteps; // 128

// Dual 512-bit input streams (32 int16 activations; 32x8 2-bit INT2 weights per beat).
using act_word_t = ap_uint<512>;
using weight_word_t = ap_uint<512>;
// Output: 8 signed 24-bit exact group partials packed in 192 bits.
using result_word_t = ap_uint<192>;

// Decode 2-bit two's-complement INT2 code: 00->0, 01->+1, 10->-2, 11->-1.
inline int decode_int2_code(unsigned code) {
#pragma HLS INLINE
    const unsigned c = code & 3U;
    return (c & 2U) ? (int(c) - 4) : int(c);
}

// Convert offset-binary uint2 q in [0..3] (w = q - 2) to 2-bit two's-complement code.
inline unsigned pack_uint2_offset(unsigned q_val) {
#pragma HLS INLINE
    return (q_val & 3U) ^ 2U;
}

// Convert signed weight w in {-2, -1, 0, +1} to 2-bit two's-complement code.
inline unsigned pack_signed_weight(int w) {
#pragma HLS INLINE
    return static_cast<unsigned>(w) & 3U;
}

inline ap_int<24> unpack_partial(result_word_t word, unsigned row) {
#pragma HLS INLINE
    return ap_int<24>(word.range(24U * row + 23U, 24U * row));
}

} // namespace w2a16_gptq_g128
} // namespace dsp58

// Consumes 4 activation + 4 weight packets (128 elements x 8 rows) and writes 1 packed result.
// RTL blackbox: packet II=1, group II=4, latency 9 cycles.
void w2a16_gptq_g128_rtl(hls::stream<dsp58::w2a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w2a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w2a16_gptq_g128::result_word_t> &output);
void w2a16_gptq_g128_hls(hls::stream<dsp58::w2a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w2a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w2a16_gptq_g128::result_word_t> &output);
