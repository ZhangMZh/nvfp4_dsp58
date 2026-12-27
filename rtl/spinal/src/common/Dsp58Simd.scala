// SPDX-License-Identifier: MIT
package dsp58.common

import spinal.core._

/** Versal DSP58 configured as a multiplier-free SIMD / wide 3-input adder with PCIN cascade.
  *
  * With `useSimd = "TWO24"` (default), lane 0 = P[23:0] adds B[23:0] and C[23:0] while
  * lane 1 = P[47:24] adds A[23:0] and C[47:24] (hardware carry block at bit 23->24).
  * With `useSimd = "ONE58"`, full 58-bit `P = Z + {A[33:0], B[23:0]} + C[57:0]` is formed.
  * ALUMODE is static: 0000 for Z + W + X + Y, 0011 for Z - (W + X + Y).
  * CREG and OPMODEREG are configurable (static packet-mode cascades use OPMODEREG = 0).
  */
class Dsp58Simd(creg: Int = 1, opmodereg: Int = 1, useSimd: String = "TWO24") extends BlackBox {
    setDefinitionName("DSP58")
    noIoPrefix()
    addGeneric("DSP_MODE", "INT24")
    addGeneric("USE_SIMD", useSimd)
    addGeneric("USE_MULT", "NONE")
    addGeneric("CREG", creg)
    addGeneric("OPMODEREG", opmodereg)
    Seq("AREG", "ACASCREG", "BREG", "BCASCREG", "PREG").foreach(addGeneric(_, 1))
    Seq("MREG", "ADREG", "DREG", "INMODEREG", "ALUMODEREG", "CARRYINREG", "CARRYINSELREG")
        .foreach(addGeneric(_, 0))

    val io = new Bundle {
        val CLK = in Bool()
        val A = in Bits(34 bits)
        val B = in Bits(24 bits)
        val C = in Bits(58 bits)
        val D = in Bits(27 bits)
        val PCIN = in Bits(58 bits)
        val ACIN = in Bits(34 bits)
        val BCIN = in Bits(24 bits)
        val P = out Bits(58 bits)
        val PCOUT = out Bits(58 bits)
        val OPMODE = in Bits(9 bits)
        val ALUMODE = in Bits(4 bits)
        val INMODE = in Bits(5 bits)
        val NEGATE = in Bits(3 bits)
        val CARRYIN = in Bool()
        val CARRYINSEL = in Bits(3 bits)
        val CARRYCASCIN = in Bool()
        val MULTSIGNIN = in Bool()
        val CEA1, CEA2, CEB1, CEB2, CEAD, CEALUMODE, CEC, CECARRYIN,
            CECTRL, CED, CEINMODE, CEM, CEP = in Bool()
        val RSTA, RSTB, RSTC, RSTD, RSTM, RSTP, RSTCTRL, RSTALUMODE,
            RSTINMODE, RSTALLCARRYIN = in Bool()
        val ASYNC_RST = in Bool()
    }

    /** Tie unused inputs and drive clock, clock enables and synchronous resets. */
    def connect(clk: Bool, rst: Bool, ce: Bool, subtract: Boolean): Unit = {
        io.CLK := clk
        io.ALUMODE := (if (subtract) B"0011" else B"0000")
        io.D := 0
        io.ACIN := 0
        io.BCIN := 0
        io.INMODE := 0
        io.NEGATE := 0
        io.CARRYIN := False
        io.CARRYINSEL := 0
        io.CARRYCASCIN := False
        io.MULTSIGNIN := False
        io.ASYNC_RST := False
        Seq(io.CEA1, io.CEA2, io.CEB1, io.CEB2, io.CEAD, io.CEALUMODE, io.CEC, io.CECARRYIN,
            io.CECTRL, io.CED, io.CEINMODE, io.CEM, io.CEP).foreach(_ := ce)
        Seq(io.RSTA, io.RSTB, io.RSTC, io.RSTD, io.RSTM, io.RSTP, io.RSTCTRL, io.RSTALUMODE,
            io.RSTINMODE, io.RSTALLCARRYIN).foreach(_ := rst)
    }
}

object Dsp58Simd {
    // OPMODE = W[8:7] Z[6:4] Y[3:2] X[1:0]; X = A:B (11), Y = C (11).
    def headOpmode: Bits = B(0x00F, 9 bits)   // Z = 0
    def chainOpmode: Bits = B(0x01F, 9 bits)  // Z = PCIN
    def accumOpmode: Bits = B(0x09F, 9 bits)  // W = P, Z = PCIN
}
