// SPDX-License-Identifier: MIT
package dsp58.w2a16_gptq_g128

import dsp58.common.{Dsp58Simd, Lut62}
import spinal.core._

/** W2A16_GPTQ_G128 dedicated 48-DSP58 multiplier-free INT24 ONE58 3-row (19+19+20) engine.
  *
  * Consumes 32 signed 16-bit BFP-16 activations (`in_act[511:0]`, `X_k` at `16*k +: 16`)
  * and 8 rows x 32 stripes of 2-bit symmetric INT2 weights (`in_weight[511:0]`, row `r`
  * of stripe `k` at `2*(8*k + r) +: 2`, `w = -2*b1 + b0 in {-2,-1,0,+1}`) per accepted cycle
  * (256 MAC/cycle). Every 4 accepted packets form one 128-element (`G128`) group, emitting
  * 8 exact signed 24-bit partials `sum(w * X)` with 9-cycle enabled latency.
  *
  * Multiplier-free 3-row `19 + 19 + 20 = 58b` zero-borrow packing on 48 static-OPMODE
  * `DSP58 INT24 ONE58` (`USE_MULT="NONE"`) slices (`3` row-groups x `8` sub-chains x `chainLen = 2`,
  * `0` frontend fabric carry chains, `0` SRL LUTs):
  *  - Row-groups `(0, 1, 2)`, `(3, 4, 5)`, and `(6, 7, 0)` pack two `+2^16`-pre-biased 17-bit
  *    unsigned operands (`U in [+1, +131070]`, `Int2DualBiasedSignPairInitHex`) into 19-bit low
  *    slots `[18:0]` and `[37:19]` plus one signed 20-bit top slot `[57:38]` (`sext20(Y)` for
  *    rows `2, 5`; `0` for group 2) on both `A:B` (even stripe `kAB`) and `C` (odd stripe `kC`).
  *  - Across `chainLen = 2` (`4` terms per sub-chain), low slots stay strictly in `[+4, +524280]`
  *    (`> 0` and `< 2^19 = 524288`) with zero borrow or carry into bit 19 / bit 38.
  *  - A 3-stage fabric reduction (`8 -> 4 -> 2 -> 1`) + group accumulator injects the 32-stripe
  *    `doneB1` popcount (`0..128`) and cancels the `128 * 2^16 = 2^23` group bias on biased rows
  *    (`0, 1, 3, 4, 6, 7`) via `^ 24'h800000`.
  */
class W2A16GptqG128Core(fabricC: Boolean = true) extends Component {
    setDefinitionName("w2a16_gptq_g128_core")
    noIoPrefix()
    private val rows = 8
    private val rowGroups = 3
    private val stripes = 32
    private val chainLen = 2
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

        val ctrlDepth = 6
        val validD = (0 until ctrlDepth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until ctrlDepth).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until ctrlDepth).scanLeft(preLast)((v, _) => flag(v))

        def code(k: Int, row: Int): Bits = preW(2 * (8 * k + row), 2 bits)

        val xDelayed = (0 until stripes).map { k =>
            val j = k / 16
            val slice = preAct(k * xBits, xBits bits)
            if (j == 0) slice else delayFF(slice, j)
        }

        def encodeLow16(xk: Bits, sel: Bits): Bits = {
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

        // Per-stripe single-LUT-level 17-bit encodings: U_r (+2^16 biased) for rows 0,1,3,4,6,7
        // and signed Y_r (unbiased) for top-slot rows 2,5 (`2,176` LUT6_2 sites total, 0 carry chains).
        val encoded17 = (0 until stripes).map { k =>
            val j = k / 16
            val xk = xDelayed(k)
            val sels = (0 until rows).map(r => wdelay(code(k, r), j))
            val lows = (0 until rows).map(r => encodeLow16(xk, sels(r)))

            def dualBiasedSign(r0: Int, r1: Int): (Bool, Bool) = {
                val lut = new Lut62(Lut62.Int2DualBiasedSignPairInitHex)
                lut.io.I0 := xk(15)
                lut.io.I1 := sels(r0)(0)
                lut.io.I2 := sels(r0)(1)
                lut.io.I3 := sels(r1)(0)
                lut.io.I4 := sels(r1)(1)
                lut.io.I5 := True
                (lut.io.O5, lut.io.O6)
            }

            val (s0, s1) = dualBiasedSign(0, 1)
            val (s3, s4) = dualBiasedSign(3, 4)
            val (s6, s7) = dualBiasedSign(6, 7)

            val topSignLut = new Lut62(Lut62.Int2SignPairInitHex)
            topSignLut.io.I0 := xk(15)
            topSignLut.io.I1 := sels(2)(0)
            topSignLut.io.I2 := sels(2)(1)
            topSignLut.io.I3 := sels(5)(0)
            topSignLut.io.I4 := sels(5)(1)
            topSignLut.io.I5 := True

            Seq(
                s0 ## lows(0),
                s1 ## lows(1),
                topSignLut.io.O5 ## lows(2),
                s3 ## lows(3),
                s4 ## lows(4),
                topSignLut.io.O6 ## lows(5),
                s6 ## lows(6),
                s7 ## lows(7)
            )
        }

        def packGroup58(uLo17: Bits, uMid17: Bits, yTop17Opt: Option[Bits]): Bits = {
            val slot0 = B"00" ## uLo17
            val slot1 = B"00" ## uMid17
            val slot2 = yTop17Opt.map(_.asSInt.resize(20).asBits).getOrElse(B(0, 20 bits))
            slot2 ## slot1 ## slot0
        }

        def popcount(bits: Seq[Bool]): UInt = {
            if (bits.size == 1) bits.head.asUInt.resize(1)
            else {
                val mid = bits.size / 2
                val a = popcount(bits.take(mid))
                val b = popcount(bits.drop(mid))
                val w = log2Up(bits.size + 1)
                val sum = a.resize(w) + b.resize(w)
                sum.addAttribute("use_dsp", "no")
                sum
            }
        }

        val doneB1 = (0 until rows).map { row =>
            val rawCnt = popcount((0 until stripes).map(k => code(k, row)(1)))
            val popReg = ffStep(rawCnt)
            val acc = Reg(UInt(7 bits)) init(0)
            acc.addAttribute("shreg_extract", "no")
            val doneAcc = Reg(UInt(8 bits)) init(0)
            doneAcc.addAttribute("shreg_extract", "no")
            val sumAcc = acc.resize(8) + popReg.resize(8)
            sumAcc.addAttribute("use_dsp", "no")
            val nextAcc = Mux(firstD(1), popReg.resize(8), sumAcc)
            when(io.ce && validD(1)) {
                when(!lastD(1)) { acc := nextAcc.resize(7) }
                when(lastD(1)) { doneAcc := nextAcc }
            }
            doneAcc
        }

        val groupRows = Seq((0, 1, Some(2)), (3, 4, Some(5)), (6, 7, None))

        val dsps = (0 until rowGroups).map { g =>
            val (r0, r1, r2Opt) = groupRows(g)
            (0 until subChains).map { c =>
                val chain = (0 until chainLen).map(_ =>
                    new Dsp58Simd(creg = if (fabricC) 0 else 1, opmodereg = 0, useSimd = "ONE58")
                )
                for ((dsp, j) <- chain.zipWithIndex) {
                    val kAB = 16 * j + 2 * c
                    val kC = kAB + 1
                    val wordAB = packGroup58(
                        encoded17(kAB)(r0),
                        encoded17(kAB)(r1),
                        r2Opt.map(encoded17(kAB)(_))
                    )
                    dsp.connect(io.clk, io.rst, io.ce, subtract = false)
                    dsp.io.B := wordAB(23 downto 0)
                    dsp.io.A := wordAB(57 downto 24)

                    val cLo17 = encoded17(kC)(r0)
                    val cMid17 = encoded17(kC)(r1)
                    val cTop17Opt = r2Opt.map(encoded17(kC)(_))
                    val wordC = if (fabricC) {
                        cTop17Opt match {
                            case Some(cTop17) =>
                                val cReg = Reg(Bits(51 bits)) init(0)
                                cReg.addAttribute("dont_touch", "yes")
                                cReg.addAttribute("shreg_extract", "no")
                                when(io.ce) { cReg := cTop17 ## cMid17 ## cLo17 }
                                packGroup58(cReg(16 downto 0), cReg(33 downto 17), Some(cReg(50 downto 34)))
                            case None =>
                                val cReg = Reg(Bits(34 bits)) init(0)
                                cReg.addAttribute("dont_touch", "yes")
                                cReg.addAttribute("shreg_extract", "no")
                                when(io.ce) { cReg := cMid17 ## cLo17 }
                                packGroup58(cReg(16 downto 0), cReg(33 downto 17), None)
                        }
                    } else {
                        packGroup58(cLo17, cMid17, cTop17Opt)
                    }
                    dsp.io.C := wordC
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := (if (j == 0) Dsp58Simd.headOpmode else Dsp58Simd.chainOpmode)
                }
                chain.last
            }
        }

        val emitOut = flag(validD(6) && lastD(6))
        val outValidReg = flag(emitOut)
        val outData = (0 until rows).map { row =>
            val g = row / 3
            val slot = row % 3
            val isBiased = slot != 2
            val b1Term = Mux(lastD(4), doneB1(row), U(0, 8 bits))

            val pktReg = Reg(UInt(laneBits bits)) init(0)
            pktReg.addAttribute("shreg_extract", "no")
            val grpAcc = Reg(UInt(laneBits bits)) init(0)
            grpAcc.addAttribute("shreg_extract", "no")
            val outReg = Reg(UInt(laneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")

            if (isBiased) {
                val lo = if (slot == 0) 0 else 19
                val lanes = (0 until subChains).map(c => dsps(g)(c).io.P(lo + 18 downto lo).asUInt.resize(20))
                val q = (0 until 4).map { i =>
                    val r = Reg(UInt(20 bits)) init(0)
                    r.addAttribute("shreg_extract", "no")
                    val sumQ = lanes(2 * i) + lanes(2 * i + 1)
                    sumQ.addAttribute("use_dsp", "no")
                    when(io.ce && validD(3)) { r := sumQ }
                    r
                }
                val s01 = Reg(UInt(22 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(UInt(22 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                val sum01 = q(0).resize(22) + q(1).resize(22)
                sum01.addAttribute("use_dsp", "no")
                val sum23a = q(2).resize(22) + q(3).resize(22)
                sum23a.addAttribute("use_dsp", "no")
                val sum23 = sum23a + b1Term.resize(22)
                sum23.addAttribute("use_dsp", "no")
                when(io.ce && validD(4)) {
                    s01 := sum01
                    s23 := sum23
                }
                val pktSum = s01.resize(laneBits) + s23.resize(laneBits)
                pktSum.addAttribute("use_dsp", "no")
                when(io.ce && validD(5)) {
                    pktReg := pktSum
                }
            } else {
                val lanes = (0 until subChains).map(c => dsps(g)(c).io.P(57 downto 38).asSInt)
                val q = (0 until 4).map { i =>
                    val r = Reg(SInt(20 bits)) init(0)
                    r.addAttribute("shreg_extract", "no")
                    val sumQ = lanes(2 * i) + lanes(2 * i + 1)
                    sumQ.addAttribute("use_dsp", "no")
                    when(io.ce && validD(3)) { r := sumQ }
                    r
                }
                val s01 = Reg(SInt(22 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(SInt(22 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                val sum01 = q(0).resize(22) + q(1).resize(22)
                sum01.addAttribute("use_dsp", "no")
                val sum23a = q(2).resize(22) + q(3).resize(22)
                sum23a.addAttribute("use_dsp", "no")
                val sum23 = sum23a + b1Term.resize(22).asSInt
                sum23.addAttribute("use_dsp", "no")
                when(io.ce && validD(4)) {
                    s01 := sum01
                    s23 := sum23
                }
                val pktSum = s01.resize(laneBits) + s23.resize(laneBits)
                pktSum.addAttribute("use_dsp", "no")
                when(io.ce && validD(5)) {
                    pktReg := pktSum.asUInt
                }
            }

            val accSum = grpAcc + pktReg
            accSum.addAttribute("use_dsp", "no")
            val sum24 = Mux(firstD(6), pktReg, accSum)
            when(io.ce && validD(6)) {
                grpAcc := sum24
            }
            when(io.ce && emitOut) {
                outReg := (if (isBiased) (grpAcc ^ U(0x800000, laneBits bits)) else grpAcc)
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
