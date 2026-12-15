// SPDX-License-Identifier: MIT
#include "dsp58/w3a16_gptq_g128.hpp"
#include <fstream>
#include <iostream>
#include <string>

int main() {
    using namespace dsp58::w3a16_gptq_g128;

    static_assert(dsp58::active_precision::kWeightScaleGroupSize == 128U, "Expected G128 weight scale");
    static_assert(dsp58::active_precision::kActScaleGroupSize == 128U, "Expected G128 activation scale");
    static_assert(dsp58::active_precision::kComputeGroupSize == 128U, "Expected 128-element compute group");
    static_assert(!dsp58::active_precision::kInlineBlockScaling, "W3A16 uses external scaling");
    static_assert(!dsp58::active_precision::kWeightScalePerTensor, "W3A16 uses G128 weight scales");

    const int expected_w[8] = {0, 1, 2, 3, -4, -3, -2, -1};
    for (unsigned c = 0; c < 8U; ++c) {
        if (decode_int3_code(c) != expected_w[c]) {
            std::cerr << "INT3 decode helper check failed\n";
            return 10;
        }
    }
    for (unsigned q = 0; q < 8U; ++q) {
        if (decode_int3_code(pack_uint3_offset(q)) != int(q) - 4) {
            std::cerr << "Offset uint3 packing helper check failed\n";
            return 11;
        }
    }
    for (int w = -4; w <= 3; ++w) {
        if (decode_int3_code(pack_signed_weight(w)) != w) {
            std::cerr << "Signed weight packing helper check failed\n";
            return 12;
        }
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
        probe.range(24, 0) = ap_int<25>(-16776704);
        probe.range(199, 175) = ap_int<25>(16776704);
        if (unpack_partial(probe, 0U) != -16776704 || unpack_partial(probe, 7U) != 16776704) {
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
        ap_uint<256> act_steps[kSteps];
        ap_uint<1536> wt_half[2] = {0, 0};
        for (unsigned step = 0; step < kSteps; ++step) {
            std::string pkt_line;
            if (!(pkt_file >> pkt_line) || pkt_line.size() != 160U) {
                std::cerr << "Missing or malformed packet at group " << groups << " step " << step << '\n';
                return 3;
            }
            const ap_uint<640> pkt(("0x" + pkt_line).c_str(), 16);
            act_steps[step] = pkt.range(255, 0);
            const unsigned half_idx = step / 4U;
            const unsigned sub = step & 3U;
            wt_half[half_idx].range(384U * sub + 383U, 384U * sub) = pkt.range(639, 256);
        }
        for (unsigned b = 0; b < kActBeats; ++b) {
            act_word_t aw = 0;
            aw.range(255, 0) = act_steps[2U * b];
            aw.range(511, 256) = act_steps[2U * b + 1U];
            act_in.write(aw);
        }
        for (unsigned h = 0; h < 2U; ++h) {
            for (unsigned w = 0; w < 3U; ++w) {
                wt_in.write(wt_half[h].range(512U * w + 511U, 512U * w));
            }
        }
        w3a16_gptq_g128_hls(act_in, wt_in, output);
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
    std::cout << "PASS HLS (W3A16_GPTQ_G128) groups=" << groups << '\n';
    return 0;
}
