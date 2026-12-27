// SPDX-License-Identifier: MIT
package dsp58.common

import spinal.core._

/** Versal dual-output 6-LUT primitive (`I5 = 1` splits `INIT[31:0]` -> `O5`, `INIT[63:32]` -> `O6`). */
class Lut62(initHex: String) extends BlackBox {
    setDefinitionName("LUT6_2")
    noIoPrefix()
    addGeneric("INIT", B("64'h" + initHex))
    val io = new Bundle {
        val I0, I1, I2, I3, I4, I5 = in Bool()
        val O5, O6 = out Bool()
    }
}

object Lut62 {
    // W2A16_GPTQ_G128 (INT2 w in {-2,-1,0,+1}): pair of product bits (2*b, 2*b+1) of Y(sel, X)
    // where w*X = sign_ext24(Y[16:0]) + sel[1]:
    //   sel = 00 (w =  0): Y = 0
    //   sel = 01 (w = +1): Y[i] =  X[i]
    //   sel = 10 (w = -2): Y[i] = ~X[i-1]  (X[-1] = 0)
    //   sel = 11 (w = -1): Y[i] = ~X[i]
    // Inputs: I0 = X[2*b-1], I1 = X[2*b], I2 = X[2*b+1], I3 = sel[0], I4 = sel[1], I5 = 1.
    val Int2PairInitHex = "0F33F0003355CC00"

    // W2A16_GPTQ_G128 sign bit Y[16] for two rows (even -> O5, odd -> O6) sharing X[15]:
    //   sel = 00 -> 0; sel = 01 -> X[15]; sel = 10 or 11 -> ~X[15].
    // Inputs: I0 = X[15], I1 = even[0], I2 = even[1], I3 = odd[0], I4 = odd[1], I5 = 1.
    val Int2SignPairInitHex = "5555AA0058585858"
    // Dual-biased variant for 3-row ONE58 packing: O5 = ~Y_r0[16] (+2^16), O6 = ~Y_r1[16] (+2^16).
    val Int2DualBiasedSignPairInitHex = "AAAA55FFA7A7A7A7"

    // W1P58A16_BITNET (ternary w in {-1,0,+1}): 4-input dual-bit encoder with no X[2*b-1] shift
    // input and no 17th sign bit (for |X| <= 32767, w*X = sign_ext24(Y[15:0]) + sel[1] is exact):
    //   sel = 00 (w =  0): Y[i] =  0
    //   sel = 01 (w = +1): Y[i] =  X[i]
    //   sel = 11 (w = -1): Y[i] = ~X[i]   (forbidden sel = 10 maps defensively to ~X[i] matching sel[1]=1)
    //   O5 = (I2 | I3) & (I0 ^ I3), O6 = (I2 | I3) & (I1 ^ I3).
    // Inputs: I0 = X[2*b], I1 = X[2*b+1], I2 = sel[0], I3 = sel[1], I4 = 0, I5 = 1.
    val TernaryPairInitHex = "33C033C055A055A0"
    // Biased MSB pair (b = 7, bits 14..15) for Hybrid M+C even row: O5 = Y[14], O6 = ~Y[15] (+2^15 bias).
    val TernaryBiasedMsbPairInitHex = "CC3FCC3F55A055A0"

    // W1A16_BINARY_G256 LSB pair (bits 0..1) exploiting S+[0] === S-[0]:
    //   O5 = Y[0] = sp[0] ^ c0 = I0 ^ I3
    //   O6 = Y[1] = ((c0 ^ c1) ? sm[1] : sp[1]) ^ c0 = ((I3 ^ I4) ? I2 : I1) ^ I3
    // Inputs: I0 = sp[0], I1 = sp[1], I2 = sm[1], I3 = c0, I4 = c1, I5 = 1.
    val BinaryLsbPairInitHex = "33F00FCC55AA55AA"

    // W3A16_GPTQ_G128 (INT3 w = -4*b2 + 2*b1 + b0) dual-row LSB Y[0] sharing X[0]:
    //   O5 = Y_even[0] = (even_b0 & X[0]) ^ even_b2 = (I1 & I0) ^ I2
    //   O6 = Y_odd[0]  = (odd_b0  & X[0]) ^ odd_b2  = (I3 & I0) ^ I4
    // Inputs: I0 = X[0], I1 = even_b0, I2 = even_b2, I3 = odd_b0, I4 = odd_b2, I5 = 1.
    val Int3LsbPairInitHex = "55FFAA0078787878"
}
