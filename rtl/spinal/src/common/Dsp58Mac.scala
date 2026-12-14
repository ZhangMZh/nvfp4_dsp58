// SPDX-License-Identifier: MIT
package dsp58.common

import spinal.core._

/** Versal DSP58 configured as a pipelined INT24 (27x24) multiplier-accumulate cascade.
  *
  * Multiplies signed 27-bit A[26:0] by signed 24-bit B[23:0] with AREG/BREG/PREG = 1,
  * configurable CREG / OPMODEREG, and MREG = 0 (avoiding intra-site MREG->PREG 0.1 ns OOC
  * hold limits), accumulating into 58-bit P / PCOUT over dedicated PCIN cascades.
  * ALUMODE is static 0000 (Z + W + X + Y); port C defaults to 0 unless overridden (`W = C`).
  */
class Dsp58Mac(creg: Int = 0, opmodereg: Int = 1) extends BlackBox {
    setDefinitionName("DSP58")
    noIoPrefix()
    addGeneric("DSP_MODE", "INT24")
    addGeneric("USE_SIMD", "ONE58")
    addGeneric("USE_MULT", "MULTIPLY")
    Seq("AREG", "ACASCREG", "BREG", "BCASCREG", "PREG")
        .foreach(addGeneric(_, 1))
    addGeneric("OPMODEREG", opmodereg)
    addGeneric("MREG", 0)
    addGeneric("CREG", creg)
    Seq("ADREG", "DREG", "INMODEREG", "ALUMODEREG", "CARRYINREG", "CARRYINSELREG")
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
    def connect(clk: Bool, rst: Bool, ce: Bool, useC: Boolean = false): Unit = {
        io.CLK := clk
        io.ALUMODE := B"0000"
        if (!useC) io.C := 0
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

object Dsp58Mac {
    // OPMODE = W[8:7] Z[6:4] Y[3:2] X[1:0]; X = M (01), Y = M (01).
    def headOpmode: Bits = B(0x005, 9 bits)         // Z = 0, W = 0
    def chainOpmode: Bits = B(0x015, 9 bits)        // Z = PCIN, W = 0
    def accumOpmode: Bits = B(0x095, 9 bits)        // Z = PCIN, W = P
    def headWithCOpmode: Bits = B(0x185, 9 bits)    // Z = 0, W = C
    def chainWithCOpmode: Bits = B(0x195, 9 bits)   // Z = PCIN, W = C
}
