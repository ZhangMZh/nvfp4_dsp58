// SPDX-License-Identifier: MIT
package dsp58.w3a16_gptq_g128

import dsp58.common.{Dsp58Mac, Lut62}
import spinal.core._

/** W3A16_GPTQ_G128 dedicated 32-DSP58 Hybrid INT24 ONE58 (M + C) engine with built-in 512b unpack.
  *
  * Consumes multi-rate 512-bit activation words (4 words per 8-step G128 group on even steps
  * `step[0] == 0`, sliced into 16 x int16 per step) and 512-bit dense INT3 weight words (6 words
  * per 8-step G128 group on `step[1:0] != 3`, unpacked via a 128-bit-aligned 3:4 gearbox into
  * 8 rows x 16 stripes x 3b = 384b per step, `w = -4*b2 + 2*b1 + b0 in {-4..+3}`) at 128 MAC/cycle.
  * Emits 8 exact signed 25-bit partials `sum(w * X)` packed in 200 bits every 8 steps (`GROUP_II=8`)
  * with 9-cycle enabled latency from the final accepted external beat (`step = 6`).
  *
  * Hybrid multiplier + post-adder co-execution on 32 `DSP58 INT24 ONE58` slices (`4` row-pairs x
  * `4` sub-chains x `chainLen = 2`, static `OPMODE = 0x185 / 0x195`, `0` SRL LUTs):
  *  - Even stripes `kA`: dual-row `27x24` multiplier packing `A[26:0] = w1 * 2^23 + w0` x `X_{kA}`.
  *  - Odd stripes `kC`: 8 shared 18-bit `3 * X_{kC}` adders + 18-bit two's-complement C-port
  *    encoders (`+2^17` MSB inversion on even row + `+2^18` head wire bias `C_0[18] = 1`), keeping
  *    sub-chain lane 0 strictly positive (`[+14, +1,048,560]`, zero borrow/carry into bit 23) and
  *    cancelling the `2^24` group bias via `^ 25'h1000000` at the exit.
  */
class W3A16GptqG128Core(fabricC: Boolean = true) extends Component {
    setDefinitionName("w3a16_gptq_g128_core")
    noIoPrefix()
    private val rows = 8
    private val stripes = 16
    private val chainLen = 2
    private val subChains = (stripes / 2) / chainLen
    private val xBits = 16
    private val cBits = 18
    private val outLaneBits = 25
    private val busBits = 512
    private val stepActBits = stripes * xBits
    private val stepWeightBits = stripes * rows * 3
    private val outputBits = rows * outLaneBits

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
        def wdelay(value: Bits, cycles: Int): Bits = {
            if (cycles == 0) value else delayFF(value, cycles)
        }

        val step = Reg(UInt(3 bits)) init(0)
        step.addAttribute("shreg_extract", "no")
        val phase = step(1 downto 0)
        val needAct = !step(0)
        val needWeight = phase =/= U(3, 2 bits)
        val stepReady = (!needAct || io.in_act_valid) && (!needWeight || io.in_weight_valid)
        val take = io.ce && stepReady

        io.in_act_ready := io.ce && needAct && (!needWeight || io.in_weight_valid)
        io.in_weight_ready := io.ce && needWeight && (!needAct || io.in_act_valid)

        // Stage-0 unpacked step registers + multi-rate 512b gearbox holding registers.
        val preAct = Reg(Bits(stepActBits bits)) init(0)
        preAct.addAttribute("shreg_extract", "no")
        val actHi = Reg(Bits(stepActBits bits)) init(0)
        actHi.addAttribute("shreg_extract", "no")
        val preW = Reg(Bits(stepWeightBits bits)) init(0)
        preW.addAttribute("shreg_extract", "no")
        val wRem = Reg(Bits(stepWeightBits bits)) init(0)
        wRem.addAttribute("shreg_extract", "no")

        when(take) {
            step := step + 1
            preAct := Mux(needAct, io.in_act(255 downto 0), actHi)
            when(needAct) {
                actHi := io.in_act(511 downto 256)
            }
            switch(phase) {
                is(U(0, 2 bits)) {
                    preW := io.in_weight(383 downto 0)
                    wRem(127 downto 0) := io.in_weight(511 downto 384)
                }
                is(U(1, 2 bits)) {
                    preW := io.in_weight(255 downto 0) ## wRem(127 downto 0)
                    wRem(255 downto 0) := io.in_weight(511 downto 256)
                }
                is(U(2, 2 bits)) {
                    preW := io.in_weight(127 downto 0) ## wRem(255 downto 0)
                    wRem := io.in_weight(511 downto 128)
                }
                default {
                    preW := wRem
                }
            }
        }

        val preValid = flag(stepReady)
        val preFirst = flag(step === 0)
        val preLast = flag(step === 7)

        val ctrlDepth = 5
        val validD = (0 until ctrlDepth).scanLeft(preValid)((v, _) => flag(v))
        val firstD = (0 until ctrlDepth).scanLeft(preFirst)((v, _) => flag(v))
        val lastD = (0 until ctrlDepth).scanLeft(preLast)((v, _) => flag(v))

        def code(k: Int, row: Int): Bits = preW(3 * (rows * k + row), 3 bits)

        val xDelayed = (0 until stripes).map { k =>
            val j = k / 8
            val slice = preAct(k * xBits, xBits bits)
            if (j == 0) slice else delayFF(slice, j)
        }

        // Shared 18-bit signed T = 3 * X across all 8 rows for each of the 8 odd stripes.
        val tOddDelayed = (0 until stripes / 2).map { q =>
            val xk = xDelayed(2 * q + 1).asSInt
            val t18 = (xk.resize(cBits) |<< 1) + xk.resize(cBits)
            t18.addAttribute("use_dsp", "no")
            t18.asBits
        }

        /** Pack signed 3-bit pair (w0, w1) into signed 34-bit A with A[26:0] = w1 * 2^23 + w0. */
        def packDualRowA23(w0: Bits, w1: Bits): Bits = {
            val w0Sign = w0(2)
            val top4 = (w1(2) ## w1).asSInt - (B"000" ## w0Sign.asBits).asSInt
            val mid20 = Mux(w0Sign, B(0xFFFFF, 20 bits), B(0, 20 bits))
            val a27 = top4.asBits ## mid20 ## w0
            val ext7 = Mux(a27(26), B(0x7F, 7 bits), B(0, 7 bits))
            ext7 ## a27
        }

        /** Build 18-bit odd-stripe INT3 C-port operands (unsigned +2^17 biased u0_18, signed y1_18). */
        def oddOperandPair18(m: Int, q: Int): (Bits, Bits) = {
            val k = 2 * q + 1
            val j = k / 8
            val selEven = wdelay(code(k, 2 * m), j)
            val selOdd = wdelay(code(k, 2 * m + 1), j)
            val xk = xDelayed(k)
            val tk = tOddDelayed(q)

            def xExt(idx: Int): Bool = {
                if (idx < 0) False
                else if (idx >= xBits) xk(xBits - 1)
                else xk(idx)
            }

            val evenOut = Bits(cBits bits)
            val oddOut = Bits(cBits bits)

            val lsbLut = new Lut62(Lut62.Int3LsbPairInitHex)
            lsbLut.io.I0 := xk(0)
            lsbLut.io.I1 := selEven(0)
            lsbLut.io.I2 := selEven(2)
            lsbLut.io.I3 := selOdd(0)
            lsbLut.io.I4 := selOdd(2)
            lsbLut.io.I5 := True
            evenOut(0) := lsbLut.io.O5
            oddOut(0) := lsbLut.io.O6

            def encodeUpper(sel: Bits, biasedSign: Boolean, dst: Bits): Unit = {
                val sub = sel(1 downto 0)
                for (i <- 1 until cBits) {
                    val pos = sub.mux(
                        B"00" -> False,
                        B"01" -> xExt(i),
                        B"10" -> xExt(i - 1),
                        B"11" -> tk(i)
                    )
                    val neg = sub.mux(
                        B"00" -> !xExt(i - 2),
                        B"01" -> !tk(i),
                        B"10" -> !xExt(i - 1),
                        B"11" -> !xExt(i)
                    )
                    val raw = Mux(sel(2), neg, pos)
                    dst(i) := (if (biasedSign && i == cBits - 1) !raw else raw)
                }
            }

            encodeUpper(selEven, biasedSign = true, evenOut)
            encodeUpper(selOdd, biasedSign = false, oddOut)
            (evenOut, oddOut)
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

        val doneB2 = (0 until rows).map { row =>
            val rawCnt = popcount((0 until stripes / 2).map(q => code(2 * q + 1, row)(2)))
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
                    val q = 4 * j + c
                    val kA = 2 * q
                    val w0A = wdelay(code(kA, 2 * m), j)
                    val w1A = wdelay(code(kA, 2 * m + 1), j)
                    val xA = xDelayed(kA)
                    val (u0C18, y1C18) = oddOperandPair18(m, q)
                    dsp.connect(io.clk, io.rst, io.ce, useC = true)
                    dsp.io.A := packDualRowA23(w0A, w1A)
                    dsp.io.B := Mux(xA(15), B(0xFF, 8 bits), B(0, 8 bits)) ## xA
                    val (u0Reg18, y1Reg18) = if (fabricC) {
                        val cReg = Reg(Bits(2 * cBits bits)) init(0)
                        cReg.addAttribute("dont_touch", "yes")
                        cReg.addAttribute("shreg_extract", "no")
                        when(io.ce) { cReg := y1C18 ## u0C18 }
                        (cReg(cBits - 1 downto 0), cReg(2 * cBits - 1 downto cBits))
                    } else {
                        (u0C18, y1C18)
                    }
                    val lo23 = (if (j == 0) B"00001" else B"00000") ## u0Reg18
                    val hi35 = y1Reg18.asSInt.resize(35).asBits
                    dsp.io.C := hi35 ## lo23
                    dsp.io.PCIN := (if (j == 0) B(0, 58 bits) else chain(j - 1).io.PCOUT)
                    dsp.io.OPMODE := (if (j == 0) Dsp58Mac.headWithCOpmode else Dsp58Mac.chainWithCOpmode)
                }
                chain.last
            }
        }

        val emitOut = flag(validD(5) && lastD(5))
        val outValidReg = flag(emitOut)
        val outData = (0 until rows).map { row =>
            val m = row / 2
            val isEven = (row % 2) == 0
            val b2Term = Mux(lastD(3), doneB2(row), U(0, 7 bits))
            val pktReg = Reg(UInt(outLaneBits bits)) init(0)
            pktReg.addAttribute("shreg_extract", "no")
            val grpAcc = Reg(UInt(outLaneBits bits)) init(0)
            grpAcc.addAttribute("shreg_extract", "no")
            val outReg = Reg(UInt(outLaneBits bits)) init(0)
            outReg.addAttribute("shreg_extract", "no")

            if (isEven) {
                val lanes = (0 until subChains).map(c => dsps(m)(c).io.P(20 downto 0).asUInt.resize(22))
                val s01 = Reg(UInt(22 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(UInt(22 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                when(io.ce && validD(3)) {
                    s01 := lanes(0) + lanes(1)
                    s23 := lanes(2) + lanes(3) + b2Term.resize(22)
                }
                when(io.ce && validD(4)) {
                    pktReg := s01.resize(outLaneBits) + s23.resize(outLaneBits)
                }
            } else {
                val lanes = (0 until subChains).map(c => dsps(m)(c).io.P(44 downto 23).asSInt.resize(23))
                val s01 = Reg(SInt(23 bits)) init(0)
                s01.addAttribute("shreg_extract", "no")
                val s23 = Reg(SInt(23 bits)) init(0)
                s23.addAttribute("shreg_extract", "no")
                when(io.ce && validD(3)) {
                    s01 := lanes(0) + lanes(1)
                    s23 := lanes(2) + lanes(3) + b2Term.resize(23).asSInt
                }
                when(io.ce && validD(4)) {
                    pktReg := (s01.resize(outLaneBits) + s23.resize(outLaneBits)).asUInt
                }
            }

            val sum25 = Mux(firstD(5), pktReg, grpAcc + pktReg)
            when(io.ce && validD(5)) {
                grpAcc := sum25
            }
            when(io.ce && emitOut) {
                outReg := (if (isEven) (grpAcc ^ U(0x1000000, outLaneBits bits)) else grpAcc)
            }
            outReg
        }
        io.out_valid := outValidReg
        io.out_data := outData.reverse.map(_.asBits).reduce(_ ## _)
    }
}

class W3A16GptqG128Axis(fabricC: Boolean = true) extends Component {
    setDefinitionName("w3a16_gptq_g128_axis")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst = in Bool()
        val s_axis_act_tdata = in Bits(512 bits)
        val s_axis_act_tvalid = in Bool()
        val s_axis_act_tready = out Bool()
        val s_axis_weight_tdata = in Bits(512 bits)
        val s_axis_weight_tvalid = in Bool()
        val s_axis_weight_tready = out Bool()
        val m_axis_tdata = out Bits(200 bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new W3A16GptqG128Core(fabricC)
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

class W3A16GptqG128Fifo(fabricC: Boolean = true) extends Component {
    setDefinitionName("w3a16_gptq_g128_rtl")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst, ap_ce = in Bool()
        val act_dout = in Bits(512 bits)
        val act_empty_n = in Bool()
        val act_read = out Bool()
        val weight_dout = in Bits(512 bits)
        val weight_empty_n = in Bool()
        val weight_read = out Bool()
        val output_din = out Bits(200 bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new W3A16GptqG128Core(fabricC)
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
