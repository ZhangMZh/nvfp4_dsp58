// SPDX-License-Identifier: MIT
package dsp58.w2a16_gptq_g128

import dsp58.common.{Dsp58Mac, Lut62}
import spinal.core._

/** W2A16_GPTQ_G128 dedicated Hybrid DSP58 INT24 ONE58 (M + C) engine.
  *
  * Consumes 32 signed 16-bit BFP-16 activations (`in_act[511:0]`, `X_k` at `16*k +: 16`)
  * and 8 rows x 32 stripes of 2-bit symmetric INT2 weights (`in_weight[511:0]`, row `r`
  * of stripe `k` at `2*(8*k + r) +: 2`, `w = -2*b1 + b0 in {-2,-1,0,+1}`) per accepted cycle
  * (256 MAC/cycle). Every 4 accepted packets form one 128-element (`G128`) group, emitting
  * 8 exact signed 24-bit partials `sum(w * X)` with 9-cycle enabled latency.
  *
  * Hybrid multiplier + post-adder co-execution on 64 `DSP58 INT24 ONE58` slices:
  *  - Even stripes `kA`: dual-row `27x24` multiplier packing `A[26:0] = w1 * 2^24 + w0` x `X_{kA}`.
  *  - Odd stripes `kC`: `1,088` `LUT6_2` sites (`Int2PairInitHex` + `Int2BiasedSignPairInitHex`)
  *    feeding port `C` (`W = C`, static `OPMODE = 0x185 / 0x195`, 34-bit `fabricC`) with `+2^16`
  *    per-DSP bias plus `+2^18` head wire bias (`C_0[18] = 1`), keeping sub-chain lane 0 strictly
  *    positive (`[+12, +1,048,560]`, zero borrow into bit 24) and cancelling the `2^23` group bias
  *    via `^ 24'h800000` at the exit (`0` SRL LUTs).
  */
class W2A16GptqG128Core(fabricC: Boolean = true) extends Component {
    setDefinitionName("w2a16_gptq_g128_core")
    noIoPrefix()
    private val rows = 8
    private val stripes = 32
    private val chainLen = 4
    private val subChains = (stripes / 2) / chainLen
    private val xBits = 16
    private val laneBits = 24
    private val activationBits = stripes * xBits
    private val weightBits = stripes * rows * 2
    private val outputBits = rows * laneBits

    val io = new Bundle {
        val clk, rst, ce, in_valid = in Bool()
        val in_act = in Bits(activationBits bits)
        val in_weight = in Bits(weightBits bits)
        val out_valid = out Bool()
        val out_data = out Bits(outputBits bits)
    }

    val core = new ClockingArea(ClockDomain(
        clock = io.clk, reset = io.rst,
        config = ClockDomainConfig(resetKind = SYNC, resetActiveLevel = HIGH)
    )) {
        def ffStep[T <: Data](value: T): T = {
            val r = RegNextWhen(value, io.ce)
            r.addAttribute("shreg_extract", "no")
            r
        }
        def delayFF[T <: Data](value: T, totalStages: Int): T = {
            require(totalStages >= 1)
            (0 until totalStages).foldLeft(value)((v, _) => ffStep(v))
        }
        def flag(value: Bool): Bool = {
            val r = RegNextWhen(value, io.ce) init(False)
            r.addAttribute("shreg_extract", "no")
            r
        }
        def wdelay(value: Bits, cycles: Int): Bits = {
            if (cycles == 0) value else delayFF(value, cycles)
        }

        val take = io.ce && io.in_valid
        val step = Reg(UInt(2 bits)) init(0)
        step.addAttribute("shreg_extract", "no")
        when(take) { step := step + 1 }

        val preW = Reg(Bits(weightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        val preAct = Reg(Bits(activationBits bits)) init(0)
        preAct.addAttribute("shreg_extract", "no")
        when(take) {
            preW := io.in_weight
            preAct := io.in_act
        }

        val preValid = flag(io.in_valid)
        val preFirst = flag(step === 0)
        val preLast = flag(step === 3)

        val ctrlDepth = 7
        val validD = (0 until ctrlDepth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until ctrlDepth).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until ctrlDepth).scanLeft(preLast)((v, _) => flag(v))

        def code(k: Int, row: Int): Bits = preW(2 * (8 * k + row), 2 bits)

        val xDelayed = (0 until stripes).map { k =>
            val j = k / 8
            val slice = preAct(k * xBits, xBits bits)
            if (j == 0) slice else delayFF(slice, j)
        }

        /** Pack signed 2-bit pair (w0, w1) into signed 34-bit A with A[26:0] = w1 * 2^24 + w0. */
        def packDualRowA24(w0: Bits, w1: Bits): Bits = {
            val w0Sign = w0(1)
            val top3 = (w1(1) ## w1).asSInt - (B"00" ## w0Sign.asBits).asSInt
            val mid22 = Mux(w0Sign, B(0x3FFFFF, 22 bits), B(0, 22 bits))
            val a27 = top3.asBits ## mid22 ## w0
            val ext7 = Mux(a27(26), B(0x7F, 7 bits), B(0, 7 bits))
            ext7 ## a27
        }

        /** Build 17-bit odd-stripe C-port operands (unsigned biased u0_17, signed y1_17) (17 LUT6_2s). */
        def oddOperandPair17(m: Int, k: Int): (Bits, Bits) = {
            val j = k / 8
            val selEven = wdelay(code(k, 2 * m), j)
            val selOdd = wdelay(code(k, 2 * m + 1), j)
            val xk = xDelayed(k)

            def low16(sel: Bits): Bits = {
                val out = Bits(16 bits)
                for (b <- 0 until 8) {
                    val lut = new Lut62(Lut62.Int2PairInitHex)
                    lut.io.I0 := (if (b == 0) False else xk(2 * b - 1))
                    lut.io.I1 := xk(2 * b)
                    lut.io.I2 := xk(2 * b + 1)
                    lut.io.I3 := sel(0)
                    lut.io.I4 := sel(1)
                    lut.io.I5 := True
                    out(2 * b) := lut.io.O5
                    out(2 * b + 1) := lut.io.O6
                }
                out
            }

            val even16 = low16(selEven)
            val odd16 = low16(selOdd)
            val signLut = new Lut62(Lut62.Int2BiasedSignPairInitHex)
            signLut.io.I0 := xk(15)
            signLut.io.I1 := selEven(0)
            signLut.io.I2 := selEven(1)
            signLut.io.I3 := selOdd(0)
            signLut.io.I4 := selOdd(1)
            signLut.io.I5 := True

            (signLut.io.O5 ## even16, signLut.io.O6 ## odd16)
        }

        def popcount(bits: Seq[Bool]): UInt = {
            if (bits.size == 1) bits.head.asUInt.resize(1)
            else {
                val mid = bits.size / 2
                val a = popcount(bits.take(mid))
                val b = popcount(bits.drop(mid))
                val w = log2Up(bits.size + 1)
                a.resize(w) + b.resize(w)
            }
        }

        val doneB1 = (0 until rows).map { row =>
            val rawCnt = popcount((0 until stripes / 2).map(q => code(2 * q + 1, row)(1)))
            val popReg = ffStep(rawCnt)
            val acc = Reg(UInt(6 bits)) init(0)
            acc.addAttribute("shreg_extract", "no")
            val doneAcc = Reg(UInt(7 bits)) init(0)
            doneAcc.addAttribute("shreg_extract", "no")
            val nextAcc = Mux(firstD(1), popReg.resize(7), acc.resize(7) + popReg.resize(7))
            when(io.ce && validD(1)) {
                when(!lastD(1)) { acc := nextAcc.resize(6) }
                when(lastD(1)) { doneAcc := nextAcc }
            }
            doneAcc
        }

        val dsps = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val chain = (0 until chainLen).map(_ =>
                    new Dsp58Mac(creg = if (fabricC) 0 else 1, opmodereg = 0)
                )
                for ((dsp, j) <- chain.zipWithIndex) {
                    val kA = 8 * j + 2 * c
                    val kC = kA + 1
                    val w0A = wdelay(code(kA, 2 * m), j)
                    val w1A = wdelay(code(kA, 2 * m + 1), j)
                    val xA = xDelayed(kA)
                    val (u0C17, y1C17) = oddOperandPair17(m, kC)
                    dsp.connect(io.clk, io.rst, io.ce, useC = true)
                    dsp.io.A := packDualRowA24(w0A, w1A)
                    dsp.io.B := Mux(xA(15), B(0xFF, 8 bits), B(0, 8 bits)) ## xA
                    val (u0Reg17, y1Reg17) = if (fabricC) {
                        val cReg = Reg(Bits(34 bits)) init(0)
                        cReg.addAttribute("dont_touch", "yes")
                        cReg.addAttribute("shreg_extract", "no")
                        when(io.ce) { cReg := y1C17 ## u0C17 }
                        (cReg(16 downto 0), cReg(33 downto 17))
                    } else {
                        (u0C17, y1C17)
                    }
                    val lo24 = (if (j == 0) B"0000010" else B"0000000") ## u0Reg17
                    val hi34 = y1Reg17.asSInt.resize(34).asBits
                    dsp.io.C := hi34 ## lo24
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := (if (j == 0) Dsp58Mac.headWithCOpmode else Dsp58Mac.chainWithCOpmode)
                }
                chain.last
            }
        }

        val outValidReg = flag(validD(7) && lastD(7))
        val outData = (0 until rows).map { row =>
            val m = row / 2
            val isEven = (row % 2) == 0
            val b1Term = Mux(lastD(5), doneB1(row), U(0, 7 bits))
            val pktReg = Reg(UInt(laneBits bits)) init(0)
            pktReg.addAttribute("shreg_extract", "no")
            val grpAcc = Reg(UInt(laneBits bits)) init(0)
            grpAcc.addAttribute("shreg_extract", "no")
            val outReg = Reg(UInt(laneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")

            if (isEven) {
                val lanes = (0 until subChains).map(c => dsps(m)(c).io.P(20 downto 0).asUInt.resize(22))
                val s01 = Reg(UInt(22 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(UInt(22 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                when(io.ce && validD(5)) {
                    s01 := lanes(0) + lanes(1)
                    s23 := lanes(2) + lanes(3) + b1Term.resize(22)
                }
                when(io.ce && validD(6)) {
                    pktReg := s01.resize(laneBits) + s23.resize(laneBits)
                }
            } else {
                val lanes = (0 until subChains).map(c => dsps(m)(c).io.P(44 downto 24).asSInt.resize(22))
                val s01 = Reg(SInt(22 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(SInt(22 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                when(io.ce && validD(5)) {
                    s01 := lanes(0) + lanes(1)
                    s23 := lanes(2) + lanes(3) + b1Term.resize(22).asSInt
                }
                when(io.ce && validD(6)) {
                    pktReg := (s01.resize(laneBits) + s23.resize(laneBits)).asUInt
                }
            }

            val sum24 = Mux(firstD(7), pktReg, grpAcc + pktReg)
            when(io.ce && validD(7)) {
                when(!lastD(7)) { grpAcc := sum24 }
                when(lastD(7)) {
                    outReg := (if (isEven) (sum24 ^ U(0x800000, laneBits bits)) else sum24)
                }
            }
            outReg
        }
        io.out_valid := outValidReg
        io.out_data := outData.reverse.map(_.asBits).reduce(_ ## _)
    }
}

class W2A16GptqG128Axis(fabricC: Boolean = true) extends Component {
    setDefinitionName("w2a16_gptq_g128_axis")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst = in Bool()
        val s_axis_act_tdata = in Bits(512 bits)
        val s_axis_act_tvalid = in Bool()
        val s_axis_act_tready = out Bool()
        val s_axis_weight_tdata = in Bits(512 bits)
        val s_axis_weight_tvalid = in Bool()
        val s_axis_weight_tready = out Bool()
        val m_axis_tdata = out Bits(192 bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new W2A16GptqG128Core(fabricC)
    val advance = !io.ap_rst && (!core.io.out_valid || io.m_axis_tready)
    val bothValid = io.s_axis_act_tvalid && io.s_axis_weight_tvalid
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_valid := bothValid
    core.io.in_act := io.s_axis_act_tdata
    core.io.in_weight := io.s_axis_weight_tdata
    io.s_axis_act_tready := advance && io.s_axis_weight_tvalid
    io.s_axis_weight_tready := advance && io.s_axis_act_tvalid
    io.m_axis_tvalid := !io.ap_rst && core.io.out_valid
    io.m_axis_tdata := core.io.out_data
}

class W2A16GptqG128Fifo(fabricC: Boolean = true) extends Component {
    setDefinitionName("w2a16_gptq_g128_rtl")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst, ap_ce = in Bool()
        val act_dout = in Bits(512 bits)
        val act_empty_n = in Bool()
        val act_read = out Bool()
        val weight_dout = in Bits(512 bits)
        val weight_empty_n = in Bool()
        val weight_read = out Bool()
        val output_din = out Bits(192 bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new W2A16GptqG128Core(fabricC)
    val advance = !io.ap_rst && io.ap_ce && (!core.io.out_valid || io.output_full_n)
    val bothValid = io.act_empty_n && io.weight_empty_n
    val take = advance && bothValid
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_valid := bothValid
    core.io.in_act := io.act_dout
    core.io.in_weight := io.weight_dout
    io.act_read := take
    io.weight_read := take
    io.output_write := !io.ap_rst && io.ap_ce && core.io.out_valid && io.output_full_n
    io.output_din := core.io.out_data
}
