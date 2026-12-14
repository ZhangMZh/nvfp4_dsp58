// SPDX-License-Identifier: MIT
package dsp58.w1a16_binary_g256

import dsp58.common.{Dsp58Simd, Lut62}
import spinal.core._

/** W1A16_BINARY_G256 dedicated paired DSP58 TWO24 SIMD engine.
  *
  * Consumes 32 signed 16-bit BFP-16 activations (`in_act[511:0]`, `X_k` at `16*k +: 16`)
  * and 16 rows x 32 stripes of 1-bit symmetric binary weights (`in_weight[511:0]`, row `r`
  * of stripe `k` at `bit[16*k + r]`, `code = 0 -> +1`, `code = 1 -> -1`, `w = 1 - 2*code`)
  * per accepted cycle (512 MAC/cycle, 8 MAC/DSP). Every 8 accepted packets form one exact
  * 256-element (`G256`) group, emitting 16 signed 24-bit partials `sum(w * X)` in 384 bits
  * with 9-cycle enabled latency (`256 * 1 * 32767 = 8,388,352 <= 2^23 - 1`).
  *
  * Shared `S+ / S-` 2-stripe pairing doubles DSP58 TWO24 density from 4 to 8 MAC/DSP:
  *  - 16 stripe-pairs precompute `S+ = X0 + X1` and `S- = X0 - X1` (17-bit signed) once and
  *    share them across all 16 rows.
  *  - Each (row, pair) recodes `(c0, c1)` to `(diff = c0 ^ c1, neg = c0)` and selects
  *    `Y17 = (diff ? S- : S+) ^ {17{neg}}` in a single 4-input LUT level (zero carry chain on
  *    DSP inputs), satisfying `w0*X0 + w1*X1 = sign_ext24(Y17) + neg` directly from `Y17[16]`.
  *  - 64 multiplier-free `DSP58 TWO24` slices (8 row-pairs x 2 sub-chains x length-4 cascades),
  *    per-row 8-step `neg` popcount accumulators, and explicit `FDRE` delay lines (`0` SRL LUTs).
  */
class W1A16BinaryG256Core(fabricC: Boolean = true) extends Component {
    setDefinitionName("w1a16_binary_g256_core")
    noIoPrefix()
    private val rows = 16
    private val stripes = 32
    private val pairs = stripes / 2
    private val chainLen = 4
    private val subChains = (pairs / 2) / chainLen
    private val xBits = 16
    private val pairBits = 17
    private val laneBits = 24
    private val activationBits = stripes * xBits
    private val weightBits = stripes * rows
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

        // Gate BOTH activations and weights to 0 on bubbles because binary weights have no zero code.
        val preAct = Reg(Bits(activationBits bits)) init(0)
        preAct.addAttribute("shreg_extract", "no")
        val preW = Reg(Bits(weightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        when(io.ce) {
            preAct := (io.in_valid ? io.in_act | B(0, activationBits bits))
            preW := (io.in_valid ? io.in_weight | B(0, weightBits bits))
        }

        // Control pipeline: validD(0)=in_valid (t=0); validD(2) aligns with popcount acc (t=2);
        // validD(5)/firstD(5) drive OPMODEREG at j=3 (t=5->6); validD(7)/lastD(7) capture PREG(3) (t=7).
        val depth = chainLen + 3
        val validD = (0 until depth).scanLeft(io.in_valid)((v, _) => flag(v))
        val firstD = (0 until chainLen + 1).scanLeft(step === 0)((v, _) => flag(v))
        val lastD = (0 until depth).scanLeft(step === 7)((v, _) => flag(v))

        // Stage 1 -> 2: shared S+ = X0 + X1 (17-bit) and S-[16:1] = (X0 - X1)[16:1] (S-[0] === S+[0]).
        val sPlusStage2 = (0 until pairs).map { p =>
            val x0 = preAct(2 * p * xBits, xBits bits).asSInt.resize(pairBits)
            val x1 = preAct((2 * p + 1) * xBits, xBits bits).asSInt.resize(pairBits)
            val sumP = x0 + x1
            sumP.addAttribute("use_dsp", "no")
            delayZero(sumP.asBits, 1)
        }
        val sMinusHiStage2 = (0 until pairs).map { p =>
            val x0 = preAct(2 * p * xBits, xBits bits).asSInt.resize(pairBits)
            val x1 = preAct((2 * p + 1) * xBits, xBits bits).asSInt.resize(pairBits)
            val diffP = x0 - x1
            diffP.addAttribute("use_dsp", "no")
            delayZero(diffP.asBits(pairBits - 1 downto 1), 1)
        }

        // Stage 1 -> 2: register raw (c1, c0) per (pair, row) with zero LUTs.
        def rawC0(p: Int, row: Int): Bool = preW(rows * (2 * p) + row)
        def rawC1(p: Int, row: Int): Bool = preW(rows * (2 * p + 1) + row)

        val pairCodeStage2 = (0 until pairs).map { p =>
            (0 until rows).map { row =>
                val c0 = rawC0(p, row)
                val c1 = rawC1(p, row)
                delayZero(c1.asBits ## c0.asBits, 1)
            }
        }

        val sPlusDelayed = (0 until pairs).map { p =>
            val j = p / 4
            if (j == 0) sPlusStage2(p) else delayZero(sPlusStage2(p), j)
        }
        val sMinusHiDelayed = (0 until pairs).map { p =>
            val j = p / 4
            if (j == 0) sMinusHiStage2(p) else delayZero(sMinusHiStage2(p), j)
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

        val negDone = (0 until rows).map { row =>
            val rawCnt = popcount((0 until pairs).map(p => rawC0(p, row)))
            val popReg = ffStep(rawCnt)
            val acc = Reg(UInt(7 bits)) init(0)
            acc.addAttribute("shreg_extract", "no")
            val doneAcc = Reg(UInt(8 bits)) init(0)
            doneAcc.addAttribute("shreg_extract", "no")
            val nextAcc = Mux(firstD(2), popReg.resize(8), acc.resize(8) + popReg.resize(8))
            when(io.ce && validD(2)) {
                when(!lastD(2)) { acc := nextAcc.resize(7) }
                when(lastD(2)) { doneAcc := nextAcc }
            }
            doneAcc
        }

        /** Build signed 17-bit pair operands (row 2*m, row 2*m+1) for stripe-pair p (single LUT level). */
        def operandPair17(m: Int, p: Int): (Bits, Bits) = {
            val j = p / 4
            val selEven = if (j == 0) pairCodeStage2(p)(2 * m) else delayZero(pairCodeStage2(p)(2 * m), j)
            val selOdd = if (j == 0) pairCodeStage2(p)(2 * m + 1) else delayZero(pairCodeStage2(p)(2 * m + 1), j)
            val sp = sPlusDelayed(p)
            val smHi = sMinusHiDelayed(p)

            def encode17(sel: Bits): Bits = {
                val c0 = sel(0)
                val c1 = sel(1)
                val diff = c0 ^ c1
                val out = Bits(pairBits bits)
                val lsbLut = new Lut62(Lut62.BinaryLsbPairInitHex)
                lsbLut.io.I0 := sp(0)
                lsbLut.io.I1 := sp(1)
                lsbLut.io.I2 := smHi(0)
                lsbLut.io.I3 := c0
                lsbLut.io.I4 := c1
                lsbLut.io.I5 := True
                out(0) := lsbLut.io.O5
                out(1) := lsbLut.io.O6
                for (b <- 2 until pairBits) {
                    out(b) := Mux(diff, smHi(b - 1), sp(b)) ^ c0
                }
                out
            }

            (encode17(selEven), encode17(selOdd))
        }

        def sext24(v17: Bits): Bits = v17.asSInt.resize(laneBits).asBits

        val dsps = (0 until rows / 2).map { m =>
            (0 until subChains).map { c =>
                val chain = (0 until chainLen).map(_ => new Dsp58Simd(creg = if (fabricC) 0 else 1))
                for ((dsp, j) <- chain.zipWithIndex) {
                    val pA = 4 * j + 2 * c
                    val pC = pA + 1
                    val (evenA17, oddA17) = operandPair17(m, pA)
                    val (evenC17, oddC17) = operandPair17(m, pC)
                    dsp.connect(io.clk, io.rst, io.ce, subtract = false)
                    dsp.io.B := sext24(evenA17)
                    dsp.io.A := B(0, 10 bits) ## sext24(oddA17)
                    val (evenC24, oddC24) = if (fabricC) {
                        val cReg = Reg(Bits(2 * pairBits bits)) init(0)
                        cReg.addAttribute("dont_touch", "yes")
                        cReg.addAttribute("shreg_extract", "no")
                        when(io.ce) { cReg := oddC17 ## evenC17 }
                        (sext24(cReg(pairBits - 1 downto 0)), sext24(cReg(2 * pairBits - 1 downto pairBits)))
                    } else {
                        (sext24(evenC17), sext24(oddC17))
                    }
                    dsp.io.C := B(0, 10 bits) ## oddC24 ## evenC24
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := {
                        if (j == 0) Dsp58Simd.headOpmode
                        else if (j < chainLen - 1) Dsp58Simd.chainOpmode
                        else {
                            val start = firstD(chainLen + 1) && validD(chainLen + 1)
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
                val lane = if (row % 2 == 0) p(0, 23 bits) else p(laneBits, 23 bits)
                val cap = Reg(SInt(23 bits)) init(0)
                cap.addAttribute("shreg_extract", "no")
                when(io.ce && captureEnable) { cap := lane.asSInt }
                cap
            }
        }

        val capValid = flag(captureEnable)
        val outValidReg = flag(capValid)

        val outData = (0 until rows).map { row =>
            val parts = captured(row)
            val outReg = Reg(SInt(laneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")
            when(io.ce && capValid) {
                outReg := parts(0).resize(laneBits) + parts(1).resize(laneBits) +
                    negDone(row).resize(laneBits).asSInt
            }
            outReg
        }

        io.out_valid := outValidReg
        io.out_data := outData.reverse.map(_.asBits).reduce(_ ## _)
    }
}

class W1A16BinaryG256Axis(fabricC: Boolean = true) extends Component {
    setDefinitionName("w1a16_binary_g256_axis")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst = in Bool()
        val s_axis_act_tdata = in Bits(512 bits)
        val s_axis_act_tvalid = in Bool()
        val s_axis_act_tready = out Bool()
        val s_axis_weight_tdata = in Bits(512 bits)
        val s_axis_weight_tvalid = in Bool()
        val s_axis_weight_tready = out Bool()
        val m_axis_tdata = out Bits(384 bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new W1A16BinaryG256Core(fabricC)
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

class W1A16BinaryG256Fifo(fabricC: Boolean = true) extends Component {
    setDefinitionName("w1a16_binary_g256_rtl")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst, ap_ce = in Bool()
        val act_dout = in Bits(512 bits)
        val act_empty_n = in Bool()
        val act_read = out Bool()
        val weight_dout = in Bits(512 bits)
        val weight_empty_n = in Bool()
        val weight_read = out Bool()
        val output_din = out Bits(384 bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new W1A16BinaryG256Core(fabricC)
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
