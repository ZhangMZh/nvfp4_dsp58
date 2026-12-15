// SPDX-License-Identifier: MIT
#pragma once
#include "dsp58/bfp16_codec.hpp"
#include "dsp58/precision.hpp"
#include <ap_int.h>
#include <hls_stream.h>

#ifndef DSP58_PRECISION_W3A16_GPTQ_G128
#error "dsp58/w3a16_gptq_g128.hpp requires DSP58_PRECISION_W3A16_GPTQ_G128"
#endif

namespace dsp58 {
namespace w3a16_gptq_g128 {

constexpr unsigned kRows = 8U;
constexpr unsigned kStripes = 16U;
constexpr unsigned kSteps = 8U;
constexpr unsigned kActBeats = 4U;
constexpr unsigned kWeightBeats = 6U;
constexpr unsigned kGroupElems = kStripes * kSteps; // 128

// Multi-rate 512-bit input streams per 8-step G128 group:
//   act:    4 x 512b words (32 signed int16 activations per word, read on steps 0, 2, 4, 6)
//   weight: 6 x 512b words (3,072b dense 8x128 INT3 block, read on steps 0, 1, 2, 4, 5, 6)
using act_word_t = ap_uint<512>;
using weight_word_t = ap_uint<512>;
// Output: 8 signed 25-bit exact group partials tightly packed in 200 bits.
using result_word_t = ap_uint<200>;

// Decode 3-bit two's-complement INT3 code: 000..011 -> 0..+3, 100..111 -> -4..-1.
inline int decode_int3_code(unsigned code) {
#pragma HLS INLINE
    const unsigned c = code & 7U;
    return (c & 4U) ? (int(c) - 8) : int(c);
}

// Convert offset-binary uint3 q in [0..7] (w = q - 4) to 3-bit two's-complement code.
inline unsigned pack_uint3_offset(unsigned q_val) {
#pragma HLS INLINE
    return (q_val & 7U) ^ 4U;
}

// Convert signed weight w in {-4..+3} to 3-bit two's-complement code.
inline unsigned pack_signed_weight(int w) {
#pragma HLS INLINE
    return static_cast<unsigned>(w) & 7U;
}

inline ap_int<25> unpack_partial(result_word_t word, unsigned row) {
#pragma HLS INLINE
    return ap_int<25>(word.range(25U * row + 24U, 25U * row));
}

} // namespace w3a16_gptq_g128
} // namespace dsp58

// Consumes 4 x 512b activation + 6 x 512b weight words (128 elements x 8 rows) and writes 1 packed result.
// RTL blackbox: group II=8, latency 9 cycles.
void w3a16_gptq_g128_rtl(hls::stream<dsp58::w3a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w3a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w3a16_gptq_g128::result_word_t> &output);
void w3a16_gptq_g128_hls(hls::stream<dsp58::w3a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w3a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w3a16_gptq_g128::result_word_t> &output);
