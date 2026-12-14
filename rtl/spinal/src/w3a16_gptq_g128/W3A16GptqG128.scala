// SPDX-License-Identifier: MIT
package dsp58.w3a16_gptq_g128

import dsp58.common.Dsp58Mac
import spinal.core._

/** W3A16_GPTQ_G128 dedicated dual-row DSP58 INT24 ONE58 multiplier-cascade engine.
  *
  * Consumes 16 signed 16-bit BFP-16 activations (`in_act[255:0]`, `X_k` at `16*k +: 16`)
  * and 8 rows x 16 stripes of 3-bit symmetric INT3 weights (`in_weight[383:0]`, row `r`
  * of stripe `k` at `3*(8*k + r) +: 3`, `w = -4*b2 + 2*b1 + b0 in {-4..+3}`) per accepted
  * cycle (128 MAC/cycle). Every 8 accepted packets form one 128-element (`G128`) group,
  * emitting 8 exact signed 25-bit partials `sum(w * X)` tightly packed in 200 bits with
  * 9-cycle enabled latency.
  *
  * Packs two rows (w0, w1) into each DSP58 27-bit A port as `A27 = w1 * 2^23 + w0`
  * multiplied by signed 16-bit X on B (`64 DSP58 INT24 ONE58`, 4 row-pairs x 4 sub-chains
  * x length-4 PCOUT->PCIN cascades). Each sub-chain accumulates 32 elements
  * (`|L0|, |L1| <= 32 * 4 * 32767 = 4,194,176 < 2^22`), unpacking `L0 = P[22:0]` and
  * `L1 = P[46:23] + P[22]` before 25-bit exit summation (`0` SRL LUTs, `C` unused).
  */
class W3A16GptqG128Core extends Component {
    setDefinitionName("w3a16_gptq_g128_core")
    noIoPrefix()
    private val rows = 8
    private val stripes = 16
    private val chainLen = 4
    private val subChains = stripes / chainLen
    private val xBits = 16
    private val outLaneBits = 25
    private val activationBits = stripes * xBits
    private val weightBits = stripes * rows * 3
    private val outputBits = rows * outLaneBits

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
        def delayZero(value: Bits, totalStages: Int): Bits = {
            require(totalStages >= 1)
            (0 until totalStages).foldLeft(value) { (v, _) =>
                val r = RegNextWhen(v, io.ce) init(0)
                r.addAttribute("shreg_extract", "no")
                r
            }
        }
        def flag(value: Bool): Bool = {
            val r = RegNextWhen(value, io.ce) init(False)
            r.addAttribute("shreg_extract", "no")
            r
        }

        val take = io.ce && io.in_valid
        val step = Reg(UInt(3 bits)) init(0)
        when(take) { step := step + 1 }

        // Stage-0 input registers (clean FF boundary; zero weights on bubbles so M = 0).
        val preW = Reg(Bits(weightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        when(io.ce) {
            preW := (io.in_valid ? io.in_weight | B(0, weightBits bits))
        }
        val preAct = ffStep(io.in_act)
        val preValid = flag(io.in_valid)
        val preFirst = flag(step === 0)
        val preLast = flag(step === 7)

        // With MREG=0: preW (t=1) -> j delay (t=1+j) -> AREG/BREG (t=2+j) -> PREG(j) (t=3+j).
        // At j=3: OPMODEREG latches at t=4->5 (driven by firstD(3) && validD(3) at t=4);
        // PREG(3) outputs at t=6, aligned with lastD(5) && validD(5).
        val depth = chainLen + 1
        val validD = (0 until depth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until chainLen).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until depth).scanLeft(preLast)((v, _) => flag(v))

        def preStripeW(k: Int): Bits = preW(k * rows * 3, rows * 3 bits)
        def preActSlice(k: Int): Bits = preAct(k * xBits, xBits bits)

        val wDelayed = (0 until stripes).map { k =>
            val j = k / subChains
            if (j == 0) preStripeW(k) else delayZero(preStripeW(k), j)
        }
        val xDelayed = (0 until stripes).map { k =>
            val j = k / subChains
            if (j == 0) preActSlice(k) else delayFF(preActSlice(k), j)
        }

        /** Pack signed 3-bit pair (w0, w1) into signed 34-bit A with A[26:0] = w1 * 2^23 + w0. */
        def packDualRowA(w0: Bits, w1: Bits): Bits = {
            val w0Sign = w0(2)
            val top4 = (w1(2) ## w1).asSInt - (B"000" ## w0Sign.asBits).asSInt
            val mid20 = Mux(w0Sign, B(0xFFFFF, 20 bits), B(0, 20 bits))
            val a27 = top4.asBits ## mid20 ## w0
            val ext7 = Mux(a27(26), B(0x7F, 7 bits), B(0, 7 bits))
            ext7 ## a27
        }

        val dsps = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val chain = (0 until chainLen).map(_ => new Dsp58Mac)
                for ((dsp, j) <- chain.zipWithIndex) {
                    val k = subChains * j + c
                    val wStripe = wDelayed(k)
                    val w0 = wStripe(3 * (2 * m), 3 bits)
                    val w1 = wStripe(3 * (2 * m + 1), 3 bits)
                    val xk = xDelayed(k)
                    dsp.connect(io.clk, io.rst, io.ce)
                    dsp.io.A := packDualRowA(w0, w1)
                    dsp.io.B := Mux(xk(15), B(0xFF, 8 bits), B(0, 8 bits)) ## xk
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := {
                        if (j == 0) Dsp58Mac.headOpmode
                        else if (j < chainLen - 1) Dsp58Mac.chainOpmode
                        else {
                            val start = firstD(j) && validD(j)
                            Mux(start, Dsp58Mac.chainOpmode, Dsp58Mac.accumOpmode)
                        }
                    }
                }
                chain.last
            }
        }

        val captureEnable = lastD(depth) && validD(depth)
        val capLo = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val cap = Reg(SInt(23 bits)) init(0)
                cap.addAttribute("shreg_extract", "no")
                when(io.ce && captureEnable) { cap := dsps(m)(c).io.P(22 downto 0).asSInt }
                cap
            }
        }
        val capHi = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val cap = Reg(SInt(24 bits)) init(0)
                cap.addAttribute("shreg_extract", "no")
                when(io.ce && captureEnable) { cap := dsps(m)(c).io.P(46 downto 23).asSInt }
                cap
            }
        }
        val capBorrow = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val cap = Reg(Bool()) init(False)
                cap.addAttribute("shreg_extract", "no")
                when(io.ce && captureEnable) { cap := dsps(m)(c).io.P(22) }
                cap
            }
        }

        val capValid = flag(captureEnable)
        val sumValid = flag(capValid)
        val outValidReg = flag(sumValid)

        val outData = (0 until rows).map { row =>
            val m = row / 2
            val isOdd = (row % 2) == 1
            val s01 = Reg(SInt(outLaneBits bits)) init(0)
            s01.addAttribute("shreg_extract", "no")
            val s23 = Reg(SInt(outLaneBits bits)) init(0)
            s23.addAttribute("shreg_extract", "no")
            val outReg = Reg(SInt(outLaneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")

            if (!isOdd) {
                val p = capLo(m)
                when(io.ce && capValid) {
                    s01 := p(0).resize(outLaneBits) + p(1).resize(outLaneBits)
                    s23 := p(2).resize(outLaneBits) + p(3).resize(outLaneBits)
                }
            } else {
                val p = capHi(m)
                val b = capBorrow(m)
                val borrowSum = (b(0).asUInt.resize(3) + b(1).asUInt.resize(3) +
                    b(2).asUInt.resize(3) + b(3).asUInt.resize(3)).resize(outLaneBits).asSInt
                when(io.ce && capValid) {
                    s01 := p(0).resize(outLaneBits) + p(1).resize(outLaneBits)
                    s23 := p(2).resize(outLaneBits) + p(3).resize(outLaneBits) + borrowSum
                }
            }
            when(io.ce && sumValid) { outReg := s01 + s23 }
            outReg
        }

        io.out_valid := outValidReg
        io.out_data := outData.reverse.map(_.asBits).reduce(_ ## _)
    }
}

class W3A16GptqG128Axis extends Component {
    setDefinitionName("w3a16_gptq_g128_axis")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst = in Bool()
        val s_axis_act_tdata = in Bits(256 bits)
        val s_axis_act_tvalid = in Bool()
        val s_axis_act_tready = out Bool()
        val s_axis_weight_tdata = in Bits(384 bits)
        val s_axis_weight_tvalid = in Bool()
        val s_axis_weight_tready = out Bool()
        val m_axis_tdata = out Bits(200 bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new W3A16GptqG128Core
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

class W3A16GptqG128Fifo extends Component {
    setDefinitionName("w3a16_gptq_g128_rtl")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst, ap_ce = in Bool()
        val act_dout = in Bits(256 bits)
        val act_empty_n = in Bool()
        val act_read = out Bool()
        val weight_dout = in Bits(384 bits)
        val weight_empty_n = in Bool()
        val weight_read = out Bool()
        val output_din = out Bits(200 bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new W3A16GptqG128Core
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
