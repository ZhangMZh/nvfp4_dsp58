// SPDX-License-Identifier: MIT
#include "dsp58/w1p58a16_bitnet.hpp"
#include <cassert>

void w1p58a16_bitnet_rtl(hls::stream<dsp58::w1p58a16_bitnet::act_word_t> &act,
                         hls::stream<dsp58::w1p58a16_bitnet::weight_word_t> &weight,
                         hls::stream<dsp58::w1p58a16_bitnet::result_word_t> &output) {
    using namespace dsp58::w1p58a16_bitnet;
    int acc[kRows] = {0, 0, 0, 0, 0, 0, 0, 0};
    for (unsigned step = 0; step < kSteps; ++step) {
        const act_word_t act_pkt = act.read();
        const weight_word_t wt_pkt = weight.read();
        for (unsigned k = 0; k < kStripes; ++k) {
            const int x = ap_int<16>(act_pkt.range(16U * k + 15U, 16U * k)).to_int();
            for (unsigned row = 0; row < kRows; ++row) {
                const unsigned idx = 2U * (kRows * k + row);
                const unsigned code = wt_pkt.range(idx + 1U, idx).to_uint();
#ifndef __SYNTHESIS__
                assert(is_valid_ternary_code(code) && "W1P58A16_BITNET forbids weight code 2'b10");
#endif
                acc[row] += decode_ternary_code(code) * x;
            }
        }
    }
    result_word_t res = 0;
    for (unsigned row = 0; row < kRows; ++row) {
        res.range(24U * row + 23U, 24U * row) = ap_int<24>(acc[row]);
    }
    output.write(res);
}
