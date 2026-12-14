// SPDX-License-Identifier: MIT
#include "dsp58/nvfp4_block16.hpp"
#include <fstream>
#include <iostream>
#include <string>

int main() {
    constexpr unsigned input_width = dsp58::nvfp4_block16::block_pair::width;
    constexpr unsigned output_width = dsp58::nvfp4_block16::dot_result::width;
    static_assert(dsp58::active_precision::kWeightScaleGroupSize == 16U, "Expected G16 weight scale");
    static_assert(dsp58::active_precision::kActScaleGroupSize == 16U, "Expected G16 activation scale");
    static_assert(dsp58::active_precision::kComputeGroupSize == 16U, "Expected 16-element compute block");
    static_assert(dsp58::active_precision::kInlineBlockScaling, "NVFP4_BLOCK16 uses inline scaling");

    const dsp58::nvfp4_block16::dot_result probe = (ap_uint<64>(1) << 49) - 1;
    if (dsp58::nvfp4_block16::result_value(probe) != -1 || !dsp58::nvfp4_block16::result_invalid(probe)) {
        std::cerr << "Scaled result helper check failed\n";
        return 5;
    }
    const auto packed = dsp58::nvfp4_block16::pack(0x1234, 0x5678, 0x3c, 0xc0);
    if (packed.range(63, 0) != 0x1234 || packed.range(127, 64) != 0x5678 ||
        packed.range(143, 128) != 0xc03c) {
        std::cerr << "Scaled pack check failed\n";
        return 6;
    }

    std::ifstream file("vectors.mem");
    if (!file) {
        std::cerr << "Missing vectors.mem\n";
        return 1;
    }
    hls::stream<dsp58::nvfp4_block16::block_pair> input;
    hls::stream<dsp58::nvfp4_block16::dot_result> output;
    unsigned count = 0;
    std::string line;
    while (file >> line) {
        if (line.size() != (input_width + output_width) / 4) {
            std::cerr << "Malformed vector at line " << count << '\n';
            return 2;
        }
        const ap_uint<input_width + output_width> value(("0x" + line).c_str(), 16);
        dsp58::nvfp4_block16::block_pair packet = value.range(input_width - 1, 0);
        dsp58::nvfp4_block16::dot_result expected = value.range(input_width + output_width - 1, input_width);
        input.write(packet);
        nvfp4_block16_hls(input, output);
        if (output.read() != expected || !input.empty() || !output.empty()) {
            std::cerr << "Mismatch at vector " << count << '\n';
            return 3;
        }
        ++count;
    }
    if (count == 0) {
        std::cerr << "Empty vectors.mem\n";
        return 4;
    }
    std::cout << "PASS HLS (NVFP4_BLOCK16) vectors=" << count << '\n';
    return 0;
}
