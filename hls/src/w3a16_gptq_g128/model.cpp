// SPDX-License-Identifier: MIT
#include "dsp58/w3a16_gptq_g128.hpp"

void w3a16_gptq_g128_rtl(hls::stream<dsp58::w3a16_gptq_g128::act_word_t> &act,
                         hls::stream<dsp58::w3a16_gptq_g128::weight_word_t> &weight,
                         hls::stream<dsp58::w3a16_gptq_g128::result_word_t> &output) {
    using namespace dsp58::w3a16_gptq_g128;
    int acc[kRows] = {0, 0, 0, 0, 0, 0, 0, 0};
    ap_uint<256> act_hi = 0;
    ap_uint<384> wt_rem = 0;
    for (unsigned step = 0; step < kSteps; ++step) {
        ap_uint<256> act_slice = 0;
        if ((step & 1U) == 0U) {
            const act_word_t act_word = act.read();
            act_slice = act_word.range(255, 0);
            act_hi = act_word.range(511, 256);
        } else {
            act_slice = act_hi;
        }

        const unsigned phase = step & 3U;
        ap_uint<384> wt_slice = 0;
        if (phase == 0U) {
            const weight_word_t w = weight.read();
            wt_slice = w.range(383, 0);
            wt_rem.range(127, 0) = w.range(511, 384);
        } else if (phase == 1U) {
            const weight_word_t w = weight.read();
            wt_slice.range(127, 0) = wt_rem.range(127, 0);
            wt_slice.range(383, 128) = w.range(255, 0);
            wt_rem.range(255, 0) = w.range(511, 256);
        } else if (phase == 2U) {
            const weight_word_t w = weight.read();
            wt_slice.range(255, 0) = wt_rem.range(255, 0);
            wt_slice.range(383, 256) = w.range(127, 0);
            wt_rem = w.range(511, 128);
        } else {
            wt_slice = wt_rem;
        }

        for (unsigned k = 0; k < kStripes; ++k) {
            const int x = ap_int<16>(act_slice.range(16U * k + 15U, 16U * k)).to_int();
            for (unsigned row = 0; row < kRows; ++row) {
                const unsigned idx = 3U * (kRows * k + row);
                const unsigned code = wt_slice.range(idx + 2U, idx).to_uint();
                acc[row] += decode_int3_code(code) * x;
            }
        }
    }
    result_word_t res = 0;
    for (unsigned row = 0; row < kRows; ++row) {
        res.range(25U * row + 24U, 25U * row) = ap_int<25>(acc[row]);
    }
    output.write(res);
}
