// SPDX-License-Identifier: MIT
#include "dsp58/w1a16_binary_g256.hpp"

namespace {
void ingress_act(hls::stream<dsp58::w1a16_binary_g256::act_word_t> &in,
                 hls::stream<dsp58::w1a16_binary_g256::act_word_t> &packets) {
#pragma HLS INLINE off
#pragma HLS PIPELINE II = 8
    for (unsigned step = 0; step < dsp58::w1a16_binary_g256::kSteps; ++step) {
#pragma HLS UNROLL
        packets.write(in.read());
    }
}

void ingress_weight(hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &in,
                    hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &packets) {
#pragma HLS INLINE off
#pragma HLS PIPELINE II = 8
    for (unsigned step = 0; step < dsp58::w1a16_binary_g256::kSteps; ++step) {
#pragma HLS UNROLL
        packets.write(in.read());
    }
}

void egress(hls::stream<dsp58::w1a16_binary_g256::result_word_t> &results,
            hls::stream<dsp58::w1a16_binary_g256::result_word_t> &output) {
#pragma HLS INLINE off
#pragma HLS PIPELINE II = 1
    output.write(results.read());
}
} // namespace

void w1a16_binary_g256_hls(hls::stream<dsp58::w1a16_binary_g256::act_word_t> &act,
                           hls::stream<dsp58::w1a16_binary_g256::weight_word_t> &weight,
                           hls::stream<dsp58::w1a16_binary_g256::result_word_t> &output) {
#pragma HLS INTERFACE axis port = act
#pragma HLS INTERFACE axis port = weight
#pragma HLS INTERFACE axis port = output
#pragma HLS INTERFACE ap_ctrl_none port = return
#pragma HLS DATAFLOW disable_start_propagation
    hls::stream<dsp58::w1a16_binary_g256::act_word_t> act_packets("act_packets");
    hls::stream<dsp58::w1a16_binary_g256::weight_word_t> weight_packets("weight_packets");
    hls::stream<dsp58::w1a16_binary_g256::result_word_t> results("results");
#pragma HLS STREAM variable = act_packets depth = 2
#pragma HLS STREAM variable = weight_packets depth = 2
#pragma HLS STREAM variable = results depth = 2
    ingress_act(act, act_packets);
    ingress_weight(weight, weight_packets);
    w1a16_binary_g256_rtl(act_packets, weight_packets, results);
    egress(results, output);
}
