// SPDX-License-Identifier: MIT
package dsp58.w2a16_gptq_g128

import dsp58.common.{Dsp58Simd, Lut62}
import spinal.core._

/** W2A16_GPTQ_G128 dedicated DSP58 TWO24 SIMD engine.
  *
  * Consumes 32 signed 16-bit BFP-16 activations (`in_act[511:0]`, `X_k` at `16*k +: 16`)
  * and 8 rows x 32 stripes of 2-bit symmetric INT2 weights (`in_weight[511:0]`, row `r`
  * of stripe `k` at `2*(8*k + r) +: 2`, `w = -2*b1 + b0 in {-2,-1,0,+1}`) per accepted cycle
  * (256 MAC/cycle). Every 4 accepted packets form one 128-element (`G128`) group, emitting
  * 8 exact signed 24-bit partials `sum(w * X)` with 9-cycle enabled latency.
  *
  * Uses 2,176 `LUT6_2` sites (`Int2PairInitHex` + `Int2SignPairInitHex`) for single-pass
  * 17-bit two's-complement encoding `w * X = sign_ext24(Y[16:0]) + code[1]`, per-row 4-step
  * `code[1]` popcount accumulators, 64 multiplier-free `DSP58 TWO24` cascade slices, and
  * explicit `FDRE` delay lines (`shreg_extract = "no"`, 0 SRLs).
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
        when(take) { step := step + 1 }

        val preW = Reg(Bits(weightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        when(io.ce) {
            preW := (io.in_valid ? io.in_weight | B(0, weightBits bits))
        }
        val preValid = flag(io.in_valid)
        val preFirst = flag(step === 0)
        val preLast = flag(step === 3)

        val depth = chainLen + 1
        val validD = (0 until depth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until depth).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until depth).scanLeft(preLast)((v, _) => flag(v))

        def code(k: Int, row: Int): Bits = preW(2 * (8 * k + row), 2 bits)

        val xDelayed = (0 until stripes).map(k =>
            delayFF(io.in_act(k * xBits, xBits bits), (k / 8) + 1)
        )

        /** Build signed 24-bit INT2 operand pair (row 2*m, row 2*m+1) for stripe k (17 LUT6_2s). */
        def operandPair(m: Int, k: Int): (Bits, Bits) = {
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
            val signLut = new Lut62(Lut62.Int2SignPairInitHex)
            signLut.io.I0 := xk(15)
            signLut.io.I1 := selEven(0)
            signLut.io.I2 := selEven(1)
            signLut.io.I3 := selOdd(0)
            signLut.io.I4 := selOdd(1)
            signLut.io.I5 := True

            val even24 = (signLut.io.O5 ## even16).asSInt.resize(laneBits).asBits
            val odd24 = (signLut.io.O6 ## odd16).asSInt.resize(laneBits).asBits
            (even24, odd24)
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
        val b1Done = (0 until rows).map { row =>
            val rawCnt = popcount((0 until stripes).map(k => code(k, row)(1)))
            val popReg = ffStep(rawCnt)
            val acc = Reg(UInt(8 bits)) init(0)
            acc.addAttribute("shreg_extract", "no")
            when(io.ce && validD(1)) {
                acc := Mux(firstD(1), popReg.resize(8), acc + popReg.resize(8))
            }
            delayFF(acc, 3)
        }

        val dsps = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val chain = (0 until chainLen).map(_ => new Dsp58Simd(creg = if (fabricC) 0 else 1))
                for ((dsp, j) <- chain.zipWithIndex) {
                    val kA = 8 * j + 2 * c
                    val kC = kA + 1
                    val (evenA, oddA) = operandPair(m, kA)
                    val (evenC, oddC) = operandPair(m, kC)
                    dsp.connect(io.clk, io.rst, io.ce, subtract = false)
                    dsp.io.B := evenA
                    dsp.io.A := B(0, 10 bits) ## oddA
                    val cPacked = oddC ## evenC
                    dsp.io.C := B(0, 10 bits) ## (if (fabricC) {
                        val cReg = Reg(Bits(2 * laneBits bits)) init(0)
                        cReg.addAttribute("dont_touch", "yes")
                        cReg.addAttribute("shreg_extract", "no")
                        when(io.ce) { cReg := cPacked }
                        cReg
                    } else cPacked)
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := {
                        if (j == 0) Dsp58Simd.headOpmode
                        else if (j < chainLen - 1) Dsp58Simd.chainOpmode
                        else {
                            val start = firstD(j) && validD(j)
                            Mux(start, Dsp58Simd.chainOpmode, Dsp58Simd.accumOpmode)
                        }
                    }
                }
                chain.last
            }
        }

        val captureEnable = lastD(depth) && validD(depth)
        val captured = (0 until rows).map { row =>
            (0 until subChains).map { c =>
                val p = dsps(row / 2)(c).io.P
                val lane = if (row % 2 == 0) p(0, laneBits bits) else p(laneBits, laneBits bits)
                val cap = Reg(UInt(laneBits bits)) init(0)
                cap.addAttribute("shreg_extract", "no")
                when(io.ce && captureEnable) { cap := lane.asUInt }
                cap
            }
        }
        val capB1 = (0 until rows).map { row =>
            val cap = Reg(UInt(8 bits)) init(0)
            cap.addAttribute("shreg_extract", "no")
            when(io.ce && captureEnable) { cap := b1Done(row) }
            cap
        }
        val capValid = flag(captureEnable)
        val sumValid = flag(capValid)
        val outValidReg = flag(sumValid)
        val outData = (0 until rows).map { row =>
            val parts = captured(row)
            val s01 = Reg(UInt(laneBits bits)) init(0)
            s01.addAttribute("shreg_extract", "no")
            when(io.ce && capValid) { s01 := parts(0) + parts(1) }
            val s23 = Reg(UInt(laneBits bits)) init(0)
            s23.addAttribute("shreg_extract", "no")
            when(io.ce && capValid) { s23 := parts(2) + parts(3) + capB1(row).resize(laneBits) }
            val outReg = Reg(UInt(laneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")
            when(io.ce && sumValid) { outReg := s01 + s23 }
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
