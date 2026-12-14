// SPDX-License-Identifier: MIT
#include "dsp58/nvfp4_block16.hpp"

namespace {
void ingress(hls::stream<dsp58::nvfp4_block16::block_pair> &input,
             hls::stream<dsp58::nvfp4_block16::block_pair> &packets) {
#pragma HLS INLINE off
#pragma HLS PIPELINE II = 1
    packets.write(input.read());
}

void egress(hls::stream<dsp58::nvfp4_block16::dot_result> &results,
            hls::stream<dsp58::nvfp4_block16::dot_result> &output) {
#pragma HLS INLINE off
#pragma HLS PIPELINE II = 1
    output.write(results.read());
}
} // namespace

void nvfp4_block16_hls(hls::stream<dsp58::nvfp4_block16::block_pair> &input,
                       hls::stream<dsp58::nvfp4_block16::dot_result> &output) {
#pragma HLS INTERFACE axis port = input
#pragma HLS INTERFACE axis port = output
#pragma HLS INTERFACE ap_ctrl_none port = return
#pragma HLS DATAFLOW disable_start_propagation
    hls::stream<dsp58::nvfp4_block16::block_pair> packets("packets");
    hls::stream<dsp58::nvfp4_block16::dot_result> results("results");
#pragma HLS STREAM variable = packets depth = 2
#pragma HLS STREAM variable = results depth = 2
    ingress(input, packets);
    nvfp4_block16_rtl(packets, results);
    egress(results, output);
}
