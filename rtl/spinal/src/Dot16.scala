// SPDX-License-Identifier: MIT
package nvfp4

import spinal.core._

object E2m1 {
    private val magnitudes = Seq(0, 1, 2, 3, 4, 6, 8, 12)

    def magnitude(code: Bits): UInt = {
        val exponent = code(2 downto 1).asUInt
        val fraction = code(0).asUInt
        Mux(exponent === 0, fraction.resize(4),
            (U(2, 4 bits) | fraction.resize(4)) |<< (exponent - 1))
    }

    // Multiplication happens in Scala; identical nonzero products share switch arms.
    private val product_groups = (for (i <- 1 until 8; j <- 1 until 8)
        yield (i * 8 + j) -> (magnitudes(i) * magnitudes(j)))
        .groupMap(_._2)(_._1).toSeq.sortBy(_._1)

    def magnitude_product(a: Bits, b: Bits): Bits = {
        val value = Bits(8 bits)
        value := 0
        switch(a ## b) {
            for ((product, keys) <- product_groups) {
                val codes = keys.map(B(_, 6 bits))
                is(codes.head, codes.tail: _*) { value := B(product, 8 bits) }
            }
        }
        value
    }
}

/** Two or five enabled stages; backpressure freezes the whole datapath. */
class Dot16(block_scaling: Boolean) extends Component {
    setDefinitionName(if (block_scaling) "nvfp4_scaled_dot16" else "nvfp4_dot16")
    noIoPrefix()
    val io = new Bundle {
        val clk, rst, ce, in_valid = in Bool()
        val in_data = in Bits((if (block_scaling) 144 else 128) bits)
        val out_valid = out Bool()
        val out_data = out SInt((if (block_scaling) 48 else 13) bits)
        val out_invalid = if (block_scaling) out Bool() else null
    }

    def stream_word: Bits = if (block_scaling)
        B(0, 15 bits) ## io.out_invalid.asBits ## io.out_data.asBits
    else io.out_data.resize(16).asBits

    val pipeline = new ClockingArea(ClockDomain(
        clock = io.clk, reset = io.rst,
        config = ClockDomainConfig(resetKind = SYNC, resetActiveLevel = HIGH)
    )) {
        val valid_pipe = Reg(Bits(2 bits)) init(0)
        valid_pipe.addAttribute("shreg_extract", "no")
        when(io.ce) { valid_pipe := valid_pipe(0).asBits ## io.in_valid.asBits }

        val groups = (0 until 4).map(g => new Area {
            val a = io.in_data(g * 16 + 15 downto g * 16)
            val b = io.in_data(64 + g * 16 + 15 downto 64 + g * 16)
            val a_slots = (0 until 3).map(k => E2m1.magnitude(a(k * 4 + 2 downto k * 4)).resize(9).asBits)
            val b_slots = (0 until 3).map(k => E2m1.magnitude(b(k * 4 + 2 downto k * 4)).resize(8).asBits)

            val magnitude = E2m1.magnitude_product(a(14 downto 12), b(14 downto 12))
            val sign = a(15) ^ b(15)
            // Keep this register in fabric for hold repair, aligned with DSP AREG/BREG/INMODEREG.
            val fourth_pipe = Reg(Bits(9 bits)) init(0)
            fourth_pipe.addAttribute("dont_touch", "yes")
            when(io.ce) { fourth_pipe := sign.asBits ## magnitude }

            val dsp = new Dsp58(mode = "INT8", areg = 1)
            dsp.connect_control(io.clk, io.rst, io.ce, opmode = 0x035)
            dsp.io.A := B(0, 7 bits) ## a_slots(2) ## a_slots(1) ## a_slots(0)
            dsp.io.B := b_slots(2) ## b_slots(1) ## b_slots(0)
            dsp.io.NEGATE := (a(11) ^ b(11)) ## (a(7) ^ b(7)) ## (a(3) ^ b(3))
            dsp.io.C := fourth_pipe(7 downto 0).resize(58)
            dsp.io.ALUMODE := B(0, 3 bits) ## fourth_pipe(8).asBits
            dsp.io.CARRYIN := fourth_pipe(8)
            val sum = dsp.io.P(10 downto 0).asSInt
        })

        // Explicit widening at both fabric adder levels; no final output register.
        val pair_left = groups(0).sum.resize(12) + groups(1).sum.resize(12)
        val pair_right = groups(2).sum.resize(12) + groups(3).sum.resize(12)
        val total = pair_left.resize(13) + pair_right.resize(13)
        Seq(pair_left, pair_right, total).foreach(_.addAttribute("use_dsp", "no"))
        val scaling = if (block_scaling) new Area {
            // Every register, including metadata, uses the same CE and synchronous reset.
            def stage[T <: Data](value: T): T = {
                val delayed = Reg(cloneOf(value)) init(value.getZero)
                // SRL-to-FF dedicated routes cannot repair hold with 100 ps uncertainty.
                delayed.addAttribute("shreg_extract", "no")
                when(io.ce) { delayed := value }
                delayed
            }
            val scales = (0 until 2).map(i => new Area {
                val code = io.in_data(128 + 8 * i + 7 downto 128 + 8 * i)
                val exponent = code(6 downto 3).asUInt
                val fraction = code(2 downto 0).asUInt
                val invalid = code(6 downto 0) === B(127, 7 bits)
                val magnitude = Mux(invalid, U(0, 4 bits),
                    Mux(exponent === 0, fraction.resize(4), U(8, 4 bits) | fraction.resize(4)))
                val shift = Mux(exponent === 0, U(0, 4 bits), exponent - 1)
                val u1 = stage(magnitude)
                val h1 = stage(shift)
            })
            val sign1 = stage(io.in_data(135) ^ io.in_data(143))
            val invalid1 = stage(scales(0).invalid || scales(1).invalid)

            // Unsigned 4x4 mantissa product and combined shift h in [0, 28].
            val mantissa_product = scales(0).u1 * scales(1).u1
            mantissa_product.addAttribute("use_dsp", "no")
            val m2 = stage(mantissa_product)
            val sign2 = stage(sign1)
            val h2 = stage(scales(0).h1.resize(5) + scales(1).h1.resize(5))
            val invalid2 = stage(invalid1)

            // Fine shift h[3:0] is applied to the scale before A (AREG=1):
            // K = M << h[3:0] <= 225*2^15 < 2^23, inside the unsigned INT24 A range.
            // The critical-path total enters B (BREG=1).
            val scale_dsp = new Dsp58(mode = "INT24", areg = 1)
            scale_dsp.connect_control(io.clk, io.rst, io.ce, opmode = 0x005)
            scale_dsp.io.A := (m2 << h2(3 downto 0)).resize(34).asBits
            scale_dsp.io.B := total.resize(24).asBits
            scale_dsp.io.NEGATE := B(0, 2 bits) ## sign2.asBits
            scale_dsp.io.C := 0
            scale_dsp.io.ALUMODE := 0
            scale_dsp.io.CARRYIN := False

            // Only the coarse shift h[4] (0 or 16 bits) remains after the DSP.
            val coarse3 = stage(h2(4))
            val invalid3 = stage(invalid2)
            val p4 = scale_dsp.io.P(47 downto 0)
            val coarse4 = stage(coarse3)
            val invalid4 = stage(invalid3)
            // h[4]=0: |P| <= 2304*225*2^15 < 2^34, so sign-extended P[47:0] is exact.
            // h[4]=1: h[3:0] <= 12, |P| <= 2304*225*2^12 < 2^31, so P[31:0] is exact.
            io.out_data := stage(Mux(coarse4, p4(31 downto 0) ## B(0, 16 bits), p4).asSInt)
            io.out_invalid := stage(invalid4)
            io.out_valid := (0 until 3).foldLeft(valid_pipe(1))((valid, _) => stage(valid))
        } else {
            io.out_data := total
            io.out_valid := valid_pipe(1)
            null
        }
    }
}

class Dot16Axis(block_scaling: Boolean) extends Component {
    setDefinitionName(if (block_scaling) "nvfp4_scaled_dot16_axis" else "nvfp4_dot16_axis")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst = in Bool()
        val s_axis_tdata = in Bits((if (block_scaling) 144 else 128) bits)
        val s_axis_tvalid = in Bool()
        val s_axis_tready = out Bool()
        val m_axis_tdata = out Bits((if (block_scaling) 64 else 16) bits)
        val m_axis_tvalid = out Bool()
        val m_axis_tready = in Bool()
    }
    val core = new Dot16(block_scaling)
    val advance = !io.ap_rst && (!core.io.out_valid || io.m_axis_tready)
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_valid := io.s_axis_tvalid
    core.io.in_data := io.s_axis_tdata
    io.s_axis_tready := advance
    io.m_axis_tvalid := !io.ap_rst && core.io.out_valid
    io.m_axis_tdata := core.stream_word
}

class Dot16Fifo(block_scaling: Boolean) extends Component {
    setDefinitionName(if (block_scaling) "nvfp4_scaled_dot16_rtl" else "nvfp4_dot16_rtl")
    noIoPrefix()
    val io = new Bundle {
        val ap_clk, ap_rst, ap_ce = in Bool()
        val input_dout = in Bits((if (block_scaling) 144 else 128) bits)
        val input_empty_n = in Bool()
        val input_read = out Bool()
        val output_din = out Bits((if (block_scaling) 64 else 16) bits)
        val output_full_n = in Bool()
        val output_write = out Bool()
    }
    val core = new Dot16(block_scaling)
    val advance = !io.ap_rst && io.ap_ce && (!core.io.out_valid || io.output_full_n)
    core.io.clk := io.ap_clk
    core.io.rst := io.ap_rst
    core.io.ce := advance
    core.io.in_valid := io.input_empty_n
    core.io.in_data := io.input_dout
    io.input_read := advance && io.input_empty_n
    io.output_write := !io.ap_rst && io.ap_ce && core.io.out_valid && io.output_full_n
    io.output_din := core.stream_word
}
