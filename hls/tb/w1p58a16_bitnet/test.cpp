// SPDX-License-Identifier: MIT
#include "dsp58/w1p58a16_bitnet.hpp"
#include <fstream>
#include <iostream>
#include <string>

int main() {
    using namespace dsp58::w1p58a16_bitnet;

    static_assert(dsp58::active_precision::kWeightScaleGroupSize == dsp58::kScalePerTensor,
                  "Expected per-tensor weight scale");
    static_assert(dsp58::active_precision::kActScaleGroupSize == 128U, "Expected G128 activation scale");
    static_assert(dsp58::active_precision::kComputeGroupSize == 128U, "Expected 128-element compute group");
    static_assert(!dsp58::active_precision::kInlineBlockScaling, "BitNet uses external scaling");
    static_assert(dsp58::active_precision::kWeightScalePerTensor, "BitNet uses per-tensor weight scale");

    if (!is_valid_ternary_code(0U) || !is_valid_ternary_code(1U) || is_valid_ternary_code(2U) ||
        !is_valid_ternary_code(3U)) {
        std::cerr << "BitNet ternary validity helper check failed\n";
        return 10;
    }
    if (decode_ternary_code(0U) != 0 || decode_ternary_code(1U) != 1 || decode_ternary_code(3U) != -1) {
        std::cerr << "BitNet ternary decode helper check failed\n";
        return 11;
    }
    if (pack_bitnet_ternary(-1) != 3U || pack_bitnet_ternary(0) != 0U || pack_bitnet_ternary(1) != 1U) {
        std::cerr << "BitNet ternary pack helper check failed\n";
        return 12;
    }
    if (dsp58::bfp16::encode_elem(0x3f80U, 127U, false) != 16384 ||
        dsp58::bfp16::encode_elem(0xbf80U, 127U, false) != -16384 ||
        dsp58::bfp16::group_scale_bits(127U, false) != (113U << 23) ||
        dsp58::bfp16::group_scale_bits(0U, true) != 0x7fc00000U ||
        !dsp58::bfp16::is_nonfinite(0x7fc0U) || dsp58::bfp16::eff_exp(0x0001U) != 1U) {
        std::cerr << "BFP-16 codec helper check failed\n";
        return 13;
    }
    {
        result_word_t probe = 0;
        probe.range(23, 0) = ap_int<24>(-654321);
        probe.range(191, 168) = ap_int<24>(1234567);
        if (unpack_partial(probe, 0U) != -654321 || unpack_partial(probe, 7U) != 1234567) {
            std::cerr << "Partial unpack helper check failed\n";
            return 14;
        }
    }

    std::ifstream pkt_file("packets.mem");
    std::ifstream exp_file("expected.mem");
    if (!pkt_file || !exp_file) {
        std::cerr << "Missing packets.mem or expected.mem\n";
        return 1;
    }

    hls::stream<act_word_t> act_in;
    hls::stream<weight_word_t> wt_in;
    hls::stream<result_word_t> output;
    unsigned groups = 0;
    std::string exp_line;
    while (exp_file >> exp_line) {
        if (exp_line.size() != result_word_t::width / 4U) {
            std::cerr << "Malformed expected line at group " << groups << '\n';
            return 2;
        }
        const result_word_t expected(("0x" + exp_line).c_str(), 16);
        for (unsigned step = 0; step < kSteps; ++step) {
            std::string pkt_line;
            if (!(pkt_file >> pkt_line) ||
                pkt_line.size() != (act_word_t::width + weight_word_t::width) / 4U) {
                std::cerr << "Missing or malformed packet at group " << groups << " step " << step << '\n';
                return 3;
            }
            const ap_uint<act_word_t::width + weight_word_t::width> pkt(("0x" + pkt_line).c_str(), 16);
            const act_word_t act_word = pkt.range(act_word_t::width - 1U, 0U);
            const weight_word_t wt_word =
                pkt.range(act_word_t::width + weight_word_t::width - 1U, act_word_t::width);
            for (unsigned lane = 0; lane < kStripes * kRows; ++lane) {
                const unsigned code = wt_word.range(2U * lane + 1U, 2U * lane).to_uint();
                if (!is_valid_ternary_code(code)) {
                    std::cerr << "Forbidden code 2'b10 in packets.mem at group " << groups << " step " << step
                              << " lane " << lane << '\n';
                    return 6;
                }
            }
            act_in.write(act_word);
            wt_in.write(wt_word);
        }
        w1p58a16_bitnet_hls(act_in, wt_in, output);
        const result_word_t got = output.read();
        if (got != expected || !act_in.empty() || !wt_in.empty() || !output.empty()) {
            std::cerr << "Mismatch at group " << groups << '\n';
            return 4;
        }
        ++groups;
    }
    std::string extra;
    if (groups == 0 || (pkt_file >> extra)) {
        std::cerr << "Empty or trailing packets.mem (groups=" << groups << ")\n";
        return 5;
    }
    std::cout << "PASS HLS (W1P58A16_BITNET) groups=" << groups << '\n';
    return 0;
}
