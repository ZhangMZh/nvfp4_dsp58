// SPDX-License-Identifier: MIT
#include "dsp58/w2a16_gptq_g128.hpp"

void w2a16_gptq_g128_rtl(hls::stream<dsp58::w2a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w2a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w2a16_gptq_g128::result_word_t> &output) {
    using namespace dsp58::w2a16_gptq_g128;
    int acc[kRows] = {0, 0, 0, 0, 0, 0, 0, 0};
    for (unsigned step = 0; step < kSteps; ++step) {
        const act_word_t act_pkt = act.read();
        const weight_word_t wt_pkt = weight.read();
        for (unsigned k = 0; k < kStripes; ++k) {
            const int x = ap_int<16>(act_pkt.range(16U * k + 15U, 16U * k)).to_int();
            for (unsigned row = 0; row < kRows; ++row) {
                const unsigned idx = 2U * (kRows * k + row);
                const unsigned code = wt_pkt.range(idx + 1U, idx).to_uint();
                acc[row] += decode_int2_code(code) * x;
            }
        }
    }
    result_word_t res = 0;
    for (unsigned row = 0; row < kRows; ++row) {
        res.range(24U * row + 23U, 24U * row) = ap_int<24>(acc[row]);
    }
    output.write(res);
}
