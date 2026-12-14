// SPDX-License-Identifier: MIT
#pragma once
#include "dsp58/bfp16_codec.hpp"
#include "dsp58/precision.hpp"
#include <ap_int.h>
#include <hls_stream.h>

#ifndef DSP58_PRECISION_W1A16_BINARY_G256
#error "dsp58/w1a16_binary_g256.hpp requires DSP58_PRECISION_W1A16_BINARY_G256"
#endif

namespace dsp58 {
namespace w1a16_binary_g256 {

constexpr unsigned kRows = 16U;
constexpr unsigned kStripes = 32U;
constexpr unsigned kSteps = 8U;
constexpr unsigned kGroupElems = kStripes * kSteps; // 256

// Dual 512-bit input streams (32 int16 activations; 32x16 1-bit binary weights per beat).
using act_word_t = ap_uint<512>;
using weight_word_t = ap_uint<512>;
// Output: 16 signed 24-bit exact group partials packed in 384 bits.
using result_word_t = ap_uint<384>;

// Decode 1-bit binary sign code: 0 -> +1, 1 -> -1 (w = 1 - 2 * code).
inline int decode_binary_code(unsigned code) {
#pragma HLS INLINE
    return (code & 1U) ? -1 : 1;
}

// Convert offset-binary uint1 q in {0, 1} (w = 2*q - 1) to 1-bit wire code (0 -> +1, 1 -> -1).
inline unsigned pack_uint1_offset(unsigned q_val) {
#pragma HLS INLINE
    return (q_val & 1U) ^ 1U;
}

// Convert binary weight w in {-1, +1} to 1-bit wire code {1, 0}.
inline unsigned pack_binary_weight(int w) {
#pragma HLS INLINE
    return (w < 0) ? 1U : 0U;
}

inline ap_int<24> unpack_partial(result_word_t word, unsigned row) {
#pragma HLS INLINE
    return ap_int<24>(word.range(24U * row + 23U, 24U * row));
}

} // namespace w1a16_binary_g256
} // namespace dsp58

// Consumes 8 activation + 8 weight packets (256 elements x 16 rows) and writes 1 packed result.
// RTL blackbox: packet II=1, group II=8, latency 9 cycles.
void w1a16_binary_g256_rtl(hls::stream<dsp58::w1a16_binary_g256::act_word_t> &act,
                           hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &weight,
                           hls::stream<dsp58::w1a16_binary_g256::result_word_t> &output);
void w1a16_binary_g256_hls(hls::stream<dsp58::w1a16_binary_g256::act_word_t> &act,
                           hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &weight,
                           hls::stream<dsp58::w1a16_binary_g256::result_word_t> &output);
