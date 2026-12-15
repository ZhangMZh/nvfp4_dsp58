// SPDX-License-Identifier: MIT
#include "dsp58/w1a16_binary_g256.hpp"

void w1a16_binary_g256_rtl(hls::stream<dsp58::w1a16_binary_g256::act_word_t> &act,
                           hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &weight,
                           hls::stream<dsp58::w1a16_binary_g256::result_word_t> &output) {
    using namespace dsp58::w1a16_binary_g256;
    int acc[kRows] = {0, 0, 0, 0, 0, 0, 0, 0};
    ap_uint<256> wt_hi = 0;
    for (unsigned step = 0; step < kSteps; ++step) {
        const act_word_t act_pkt = act.read();
        ap_uint<256> wt_slice = 0;
        if ((step & 1U) == 0U) {
            const weight_word_t wt_word = weight.read();
            wt_slice = wt_word.range(255, 0);
            wt_hi = wt_word.range(511, 256);
        } else {
            wt_slice = wt_hi;
        }
        for (unsigned k = 0; k < kStripes; ++k) {
            const int x = ap_int<16>(act_pkt.range(16U * k + 15U, 16U * k)).to_int();
            for (unsigned row = 0; row < kRows; ++row) {
                const unsigned idx = kRows * k + row;
                const unsigned code = wt_slice[idx] ? 1U : 0U;
                acc[row] += decode_binary_code(code) * x;
            }
        }
    }
    result_word_t res = 0;
    for (unsigned row = 0; row < kRows; ++row) {
        res.range(24U * row + 23U, 24U * row) = ap_int<24>(acc[row]);
    }
    output.write(res);
}
