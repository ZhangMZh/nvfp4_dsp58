// SPDX-License-Identifier: MIT
#pragma once
#include "dsp58/bfp16_codec.hpp"
#include "dsp58/precision.hpp"
#include <ap_int.h>
#include <hls_stream.h>

#ifndef DSP58_PRECISION_W1P58A16_BITNET
#error "dsp58/w1p58a16_bitnet.hpp requires DSP58_PRECISION_W1P58A16_BITNET"
#endif

namespace dsp58 {
namespace w1p58a16_bitnet {

constexpr unsigned kRows = 8U;
constexpr unsigned kStripes = 32U;
constexpr unsigned kSteps = 4U;
constexpr unsigned kGroupElems = kStripes * kSteps; // 128

// Dual 512-bit input streams (32 int16 activations; 32x8 2-bit BitNet ternary weights per beat).
using act_word_t = ap_uint<512>;
using weight_word_t = ap_uint<512>;
// Output: 8 signed 24-bit exact group partials packed in 192 bits.
using result_word_t = ap_uint<192>;

// BitNet ternary codes: 00->0, 01->+1, 11->-1 (code 10 / 2 is forbidden).
inline bool is_valid_ternary_code(unsigned code) {
#pragma HLS INLINE
    return (code & 3U) != 2U;
}

inline int decode_ternary_code(unsigned code) {
#pragma HLS INLINE
    const unsigned c = code & 3U;
    if (c == 1U)
        return 1;
    if (c == 3U)
        return -1;
    return 0;
}

// Convert ternary weight w in {-1, 0, +1} to 2-bit code {3, 0, 1}.
inline unsigned pack_bitnet_ternary(int w) {
#pragma HLS INLINE
    if (w > 0)
        return 1U;
    if (w < 0)
        return 3U;
    return 0U;
}

inline ap_int<24> unpack_partial(result_word_t word, unsigned row) {
#pragma HLS INLINE
    return ap_int<24>(word.range(24U * row + 23U, 24U * row));
}

} // namespace w1p58a16_bitnet
} // namespace dsp58

// Consumes 4 activation + 4 weight packets (128 elements x 8 rows) and writes 1 packed result.
// RTL blackbox: packet II=1, group II=4, latency 9 cycles.
void w1p58a16_bitnet_rtl(hls::stream<dsp58::w1p58a16_bitnet::act_word_t> &act,
                         hls::stream<dsp58::w1p58a16_bitnet::weight_word_t> &weight,
                         hls::stream<dsp58::w1p58a16_bitnet::result_word_t> &output);
void w1p58a16_bitnet_hls(hls::stream<dsp58::w1p58a16_bitnet::act_word_t> &act,
                         hls::stream<dsp58::w1p58a16_bitnet::weight_word_t> &weight,
                         hls::stream<dsp58::w1p58a16_bitnet::result_word_t> &output);
