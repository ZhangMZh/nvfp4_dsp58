// SPDX-License-Identifier: MIT
package dsp58.w1a16_binary_g256

import dsp58.common.{Dsp58Simd, Lut62}
import spinal.core._

/** W1A16_BINARY_G256 dedicated 8-row paired 32-DSP58 TWO24 SIMD engine with built-in 512b unpack.
  *
  * Consumes 32 signed 16-bit BFP-16 activations per step (`in_act[511:0]`, 8 words per G256 group
  * at `II=1`) and multi-rate 512-bit binary weight words (4 words per 8-step G256 group read on
  * even steps `step[0] == 0`, sliced into `{odd_step_256b, even_step_256b}` of 8 rows x 32 stripes,
  * row `r` of stripe `k` at `bit[8*k + r]`, `0 -> +1`, `1 -> -1`, `w = 1 - 2*code`) at 256 MAC/cycle
  * (`8 MAC/DSP`). Every 8 steps emit 8 exact signed 24-bit partials `sum(w * X)` in 192 bits with
  * 9-cycle enabled latency (`256 * 1 * 32767 = 8,388,352 <= 2^23 - 1`).
  *
  * Shared `S+ / S-` 2-stripe pairing on 32 static-OPMODE `DSP58 TWO24` slices (`4` row-pairs x
  * `4` sub-chains x `chainLen = 2`, `OPMODEREG = 0`, `0` SRL LUTs):
  *  - 16 stripe-pairs precompute `S+ = X0 + X1` and `S-[16:1] = (X0 - X1)[16:1]` once across 8 rows.
  *  - Each `(row, pair)` selects `Y17 = ((c0 ^ c1) ? S- : S+) ^ {17{c0}}` in a single LUT level,
  *    satisfying `w0*X0 + w1*X1 = sign_ext24(Y17) + c0` with per-row 8-step `c0` popcount correction.
  */
class W1A16BinaryG256Core(fabricC: Boolean = true) extends Component {
    setDefinitionName("w1a16_binary_g256_core")
    noIoPrefix()
    private val rows = 8
    private val stripes = 32
    private val pairs = stripes / 2
    private val chainLen = 2
    private val subChains = (pairs / 2) / chainLen
    private val xBits = 16
    private val pairBits = 17
    private val laneBits = 24
    private val busBits = 512
    private val stepWeightBits = stripes * rows
    private val outputBits = rows * laneBits

    val io = new Bundle {
        val clk, rst, ce = in Bool()
        val in_act_valid = in Bool()
        val in_act_ready = out Bool()
        val in_act = in Bits(busBits bits)
        val in_weight_valid = in Bool()
        val in_weight_ready = out Bool()
        val in_weight = in Bits(busBits bits)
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

        val step = Reg(UInt(3 bits)) init(0)
        step.addAttribute("shreg_extract", "no")
        val needWeight = !step(0)
        val stepReady = io.in_act_valid && (!needWeight || io.in_weight_valid)
        val take = io.ce && stepReady

        io.in_act_ready := io.ce && (!needWeight || io.in_weight_valid)
        io.in_weight_ready := io.ce && needWeight && io.in_act_valid

        // Static packet-mode OPMODE holds zero intra-DSP state across cycles, so no bubble-zero mux is needed.
        val preAct = Reg(Bits(busBits bits)) init(0)
        preAct.addAttribute("shreg_extract", "no")
        val preW = Reg(Bits(stepWeightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        val wHi = Reg(Bits(stepWeightBits bits)) init(0)
        wHi.addAttribute("shreg_extract", "no")

        when(take) {
            step := step + 1
            preAct := io.in_act
            preW := Mux(needWeight, io.in_weight(255 downto 0), wHi)
            when(needWeight) {
                wHi := io.in_weight(511 downto 256)
            }
        }

        val preValid = flag(stepReady)
        val preFirst = flag(step === 0)
        val preLast = flag(step === 7)

        val ctrlDepth = 6
        val validD = (0 until ctrlDepth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until ctrlDepth).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until ctrlDepth).scanLeft(preLast)((v, _) => flag(v))

        // Stage 1 -> 2: shared S+ = X0 + X1 (17-bit) and S-[16:1] = (X0 - X1)[16:1] (S-[0] === S+[0]).
        val sPlusStage2 = (0 until pairs).map { p =>
            val x0 = preAct(2 * p * xBits, xBits bits).asSInt.resize(pairBits)
            val x1 = preAct((2 * p + 1) * xBits, xBits bits).asSInt.resize(pairBits)
            val sumP = x0 + x1
            sumP.addAttribute("use_dsp", "no")
            ffStep(sumP.asBits)
        }
        val sMinusHiStage2 = (0 until pairs).map { p =>
            val x0 = preAct(2 * p * xBits, xBits bits).asSInt.resize(pairBits)
            val x1 = preAct((2 * p + 1) * xBits, xBits bits).asSInt.resize(pairBits)
            val diffP = x0 - x1
            diffP.addAttribute("use_dsp", "no")
            ffStep(diffP.asBits(pairBits - 1 downto 1))
        }

        // Stage 1 -> 2: register raw (c1, c0) per (pair, row) with zero LUTs.
        def rawC0(p: Int, row: Int): Bool = preW(rows * (2 * p) + row)
        def rawC1(p: Int, row: Int): Bool = preW(rows * (2 * p + 1) + row)

        val pairCodeStage2 = (0 until pairs).map { p =>
            (0 until rows).map { row =>
                ffStep(rawC1(p, row).asBits ## rawC0(p, row).asBits)
            }
        }

        val sPlusDelayed = (0 until pairs).map { p =>
            val j = p / 8
            if (j == 0) sPlusStage2(p) else delayFF(sPlusStage2(p), j)
        }
        val sMinusHiDelayed = (0 until pairs).map { p =>
            val j = p / 8
            if (j == 0) sMinusHiStage2(p) else delayFF(sMinusHiStage2(p), j)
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
            val nextAcc = Mux(firstD(1), popReg.resize(8), acc.resize(8) + popReg.resize(8))
            when(io.ce && validD(1)) {
                when(!lastD(1)) { acc := nextAcc.resize(7) }
                when(lastD(1)) { doneAcc := nextAcc }
            }
            doneAcc
        }

        /** Build signed 17-bit pair operands (row 2*m, row 2*m+1) for stripe-pair p (single LUT level). */
        def operandPair17(m: Int, p: Int): (Bits, Bits) = {
            val j = p / 8
            val selEven = if (j == 0) pairCodeStage2(p)(2 * m) else delayFF(pairCodeStage2(p)(2 * m), j)
            val selOdd = if (j == 0) pairCodeStage2(p)(2 * m + 1) else delayFF(pairCodeStage2(p)(2 * m + 1), j)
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
                val chain = (0 until chainLen).map(_ =>
                    new Dsp58Simd(creg = if (fabricC) 0 else 1, opmodereg = 0)
                )
                for ((dsp, j) <- chain.zipWithIndex) {
                    val pA = 8 * j + 2 * c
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
                    dsp.io.OPMODE := (if (j == 0) Dsp58Simd.headOpmode else Dsp58Simd.chainOpmode)
                }
                chain.last
            }
        }

        val emitOut = flag(validD(6) && lastD(6))
        val outValidReg = flag(emitOut)
        val outData = (0 until rows).map { row =>
            val m = row / 2
            val isOdd = (row % 2) == 1
            val negTerm = Mux(lastD(4), negDone(row), U(0, 8 bits))
            val lanes = (0 until subChains).map { c =>
                val p = dsps(m)(c).io.P
                val slice = if (isOdd) p(laneBits + 19 downto laneBits) else p(19 downto 0)
                slice.asSInt.resize(21)
            }
            val s01 = Reg(SInt(21 bits)) init(0)
            s01.addAttribute("shreg_extract", "no")
            val s23 = Reg(SInt(21 bits)) init(0)
            s23.addAttribute("shreg_extract", "no")
            val pktReg = Reg(SInt(laneBits bits)) init(0)
            pktReg.addAttribute("shreg_extract", "no")
            val grpAcc = Reg(SInt(laneBits bits)) init(0)
            grpAcc.addAttribute("shreg_extract", "no")
            val outReg = Reg(SInt(laneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")

            when(io.ce && validD(4)) {
                s01 := lanes(0) + lanes(1)
                s23 := lanes(2) + lanes(3) + negTerm.resize(21).asSInt
            }
            when(io.ce && validD(5)) {
                pktReg := s01.resize(laneBits) + s23.resize(laneBits)
            }
            val sum24 = Mux(firstD(6), pktReg, grpAcc + pktReg)
            when(io.ce && validD(6)) {
                grpAcc := sum24
            }
            when(io.ce && emitOut) {
                outReg := grpAcc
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
        val m_axis_tdata = out Bits(192 bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new W1A16BinaryG256Core(fabricC)
    val advance = !io.ap_rst && (!core.io.out_valid || io.m_axis_tready)
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_act_valid := io.s_axis_act_tvalid
    core.io.in_act := io.s_axis_act_tdata
    core.io.in_weight_valid := io.s_axis_weight_tvalid
    core.io.in_weight := io.s_axis_weight_tdata
    io.s_axis_act_tready := !io.ap_rst && core.io.in_act_ready
    io.s_axis_weight_tready := !io.ap_rst && core.io.in_weight_ready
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
        val output_din = out Bits(192 bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new W1A16BinaryG256Core(fabricC)
    val advance = !io.ap_rst && io.ap_ce && (!core.io.out_valid || io.output_full_n)
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_act_valid := io.act_empty_n
    core.io.in_act := io.act_dout
    core.io.in_weight_valid := io.weight_empty_n
    core.io.in_weight := io.weight_dout
    io.act_read := !io.ap_rst && core.io.in_act_ready
    io.weight_read := !io.ap_rst && core.io.in_weight_ready
    io.output_write := !io.ap_rst && io.ap_ce && core.io.out_valid && io.output_full_n
    io.output_din := core.io.out_data
}
