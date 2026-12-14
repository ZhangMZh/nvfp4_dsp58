// SPDX-License-Identifier: MIT
#pragma once
#include <cstdint>

namespace dsp58 {
namespace bfp16 {

constexpr unsigned kGroupSize = 128U;
constexpr unsigned kStepBias = 141U;

inline bool is_nonfinite(std::uint16_t bits) {
#pragma HLS INLINE
    return ((bits >> 7) & 0xffU) == 0xffU;
}

inline unsigned eff_exp(std::uint16_t bits) {
#pragma HLS INLINE
    const unsigned exp = (bits >> 7) & 0xffU;
    const unsigned frac = bits & 0x7fU;
    if (exp == 0xffU || (exp == 0U && frac == 0U))
        return 0U;
    return exp ? exp : 1U;
}

inline std::int16_t encode_elem(std::uint16_t bits, unsigned e_group, bool invalid) {
#pragma HLS INLINE
    if (invalid || e_group == 0U)
        return 0;
    const unsigned sign = (bits >> 15) & 1U;
    const unsigned exp = (bits >> 7) & 0xffU;
    const unsigned frac = bits & 0x7fU;
    if (exp == 0xffU || (exp == 0U && frac == 0U))
        return 0;
    const unsigned mag = exp ? (frac | 0x80U) : frac;
    const unsigned e_eff = exp ? exp : 1U;
    const int raw_shift = int(e_eff) - int(e_group) + 7;
    const int shift = raw_shift > 7 ? 7 : raw_shift;
    unsigned abs_x = 0U;
    if (shift >= 0) {
        abs_x = mag << unsigned(shift);
    } else if (shift >= -8) {
        const unsigned s = unsigned(-shift);
        const unsigned q = mag >> s;
        const unsigned rem = mag & ((1U << s) - 1U);
        const unsigned half = 1U << (s - 1U);
        abs_x = q + ((rem > half || (rem == half && (q & 1U))) ? 1U : 0U);
    }
    return sign ? static_cast<std::int16_t>(-int(abs_x)) : static_cast<std::int16_t>(abs_x);
}

inline std::uint32_t group_scale_bits(unsigned e_group, bool invalid) {
#pragma HLS INLINE
    if (invalid)
        return 0x7fc00000U;
    if (e_group == 0U)
        return 0U;
    if (e_group >= 15U)
        return (e_group - 14U) << 23;
    return 1U << (e_group + 8U);
}

} // namespace bfp16
} // namespace dsp58
