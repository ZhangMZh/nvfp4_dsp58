// SPDX-License-Identifier: MIT
// Directed UNISIM smoke test for Versal DSP58 TWO24 SIMD and INT24 ONE58 Hybrid M+C cascades.
`timescale 1ns/1ps
module tb_dsp58_simd_smoke;
    reg clk = 0, rst = 1, ce = 1;
    always #2 clk = ~clk;

    reg [33:0] a0, a1, ma0, ma1, w3a0, w3a1;
    reg [23:0] b0, b1, mb0, mb1, w3b0, w3b1;
    reg [57:0] c0, c1, mc0, mc1, w3c0, w3c1;
    reg [8:0] op1;
    wire [57:0] p0, p1, pc0, pc1, mp0, mp1, mpc0, mpc1, w3p0, w3p1, w3pc0, w3pc1;
    integer errors = 0;

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("TWO24"), .USE_MULT("NONE"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(1), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) head (
        .CLK(clk), .A(a0), .B(b0), .C(c0), .D(27'd0), .PCIN(58'd0), .ACIN(34'd0), .BCIN(24'd0),
        .P(p0), .PCOUT(pc0), .OPMODE(9'h00F), .ALUMODE(4'b0011), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYINSEL(3'd0), .CARRYCASCIN(1'b0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("TWO24"), .USE_MULT("NONE"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(1), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) tail (
        .CLK(clk), .A(a1), .B(b1), .C(c1), .D(27'd0), .PCIN(pc0), .ACIN(34'd0), .BCIN(24'd0),
        .P(p1), .PCOUT(pc1), .OPMODE(op1), .ALUMODE(4'b0000), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYINSEL(3'd0), .CARRYCASCIN(1'b0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("ONE58"), .USE_MULT("MULTIPLY"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(0), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) mac_head (
        .CLK(clk), .A(ma0), .B(mb0), .C(mc0), .D(27'd0), .PCIN(58'd0), .ACIN(34'd0), .BCIN(24'd0),
        .P(mp0), .PCOUT(mpc0), .OPMODE(9'h185), .ALUMODE(4'b0000), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYCASCIN(1'b0), .CARRYINSEL(3'd0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("ONE58"), .USE_MULT("MULTIPLY"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(0), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) mac_tail (
        .CLK(clk), .A(ma1), .B(mb1), .C(mc1), .D(27'd0), .PCIN(mpc0), .ACIN(34'd0), .BCIN(24'd0),
        .P(mp1), .PCOUT(mpc1), .OPMODE(9'h195), .ALUMODE(4'b0000), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYCASCIN(1'b0), .CARRYINSEL(3'd0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("ONE58"), .USE_MULT("MULTIPLY"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(0), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) w3_head (
        .CLK(clk), .A(w3a0), .B(w3b0), .C(w3c0), .D(27'd0), .PCIN(58'd0), .ACIN(34'd0), .BCIN(24'd0),
        .P(w3p0), .PCOUT(w3pc0), .OPMODE(9'h185), .ALUMODE(4'b0000), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYCASCIN(1'b0), .CARRYINSEL(3'd0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    DSP58 #(.DSP_MODE("INT24"), .USE_SIMD("ONE58"), .USE_MULT("MULTIPLY"),
            .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .CREG(1), .PREG(1),
            .OPMODEREG(0), .MREG(0), .ADREG(0), .DREG(0), .INMODEREG(0),
            .ALUMODEREG(0), .CARRYINREG(0), .CARRYINSELREG(0)) w3_tail (
        .CLK(clk), .A(w3a1), .B(w3b1), .C(w3c1), .D(27'd0), .PCIN(w3pc0), .ACIN(34'd0), .BCIN(24'd0),
        .P(w3p1), .PCOUT(w3pc1), .OPMODE(9'h195), .ALUMODE(4'b0000), .INMODE(5'd0), .NEGATE(3'd0),
        .CARRYIN(1'b0), .CARRYCASCIN(1'b0), .CARRYINSEL(3'd0), .MULTSIGNIN(1'b0),
        .CEA1(ce), .CEA2(ce), .CEB1(ce), .CEB2(ce), .CEAD(ce), .CEALUMODE(ce), .CEC(ce),
        .CECARRYIN(ce), .CECTRL(ce), .CED(ce), .CEINMODE(ce), .CEM(ce), .CEP(ce),
        .RSTA(rst), .RSTB(rst), .RSTC(rst), .RSTD(rst), .RSTM(rst), .RSTP(rst), .RSTCTRL(rst),
        .RSTALUMODE(rst), .RSTINMODE(rst), .RSTALLCARRYIN(rst), .ASYNC_RST(1'b0));

    function automatic [33:0] pack_a23(input integer w0, input integer w1);
        reg signed [26:0] a27;
        begin
            a27 = (w1 <<< 23) + w0;
            pack_a23 = {{7{a27[26]}}, a27};
        end
    endfunction

    function automatic [57:0] pack_c23(input integer y0, input integer y1, input reg head_bias);
        reg [22:0] lo23;
        reg signed [34:0] hi35;
        begin
            lo23 = (y0 + 131072) + (head_bias ? 262144 : 0);
            hi35 = y1;
            pack_c23 = {hi35, lo23};
        end
    endfunction

    function automatic [33:0] pack_a24(input integer w0, input integer w1);
        reg signed [26:0] a27;
        begin
            a27 = (w1 <<< 24) + w0;
            pack_a24 = {{7{a27[26]}}, a27};
        end
    endfunction

    function automatic [57:0] pack_c24(input integer y0, input integer y1, input reg head_bias);
        reg [23:0] lo24;
        reg signed [33:0] hi34;
        begin
            lo24 = (y0 + 65536) + (head_bias ? 262144 : 0);
            hi34 = y1;
            pack_c24 = {hi34, lo24};
        end
    endfunction

    function automatic [23:0] wrap(input integer v);
        wrap = v[23:0];
    endfunction

    integer acc_l0, acc_l1;
    integer x0 [0:63], y0 [0:63], x1 [0:63], y1 [0:63];
    integer u0 [0:63], v0 [0:63], u1 [0:63], v1 [0:63];
    integer w0a [0:63], w1a [0:63], xa [0:63], cy0a [0:63], cy1a [0:63];
    integer w0b [0:63], w1b [0:63], xb [0:63], cy0b [0:63], cy1b [0:63];
    integer w3_0a [0:63], w3_1a [0:63], w3_cy0a [0:63], w3_cy1a [0:63];
    integer w3_0b [0:63], w3_1b [0:63], w3_cy0b [0:63], w3_cy1b [0:63];
    reg first [0:63];
    integer seed = 55824;

    task automatic check(input integer t, input integer exp0, input integer exp1,
                         input integer mexp0, input integer mexp1,
                         input integer w3exp0, input integer w3exp1);
        reg signed [20:0] got_m1;
        reg signed [21:0] got_w3_1;
        begin
            if (p1[23:0] !== wrap(exp0) || p1[47:24] !== wrap(exp1)) begin
                errors = errors + 1;
                $display("MISMATCH TWO24 t=%0d lane0 %h exp %h lane1 %h exp %h", t, p1[23:0], wrap(exp0),
                         p1[47:24], wrap(exp1));
            end
            got_m1 = mp1[44:24];
            if (mp1[23:21] !== 3'b000 || mp1[20:0] !== mexp0[20:0] || got_m1 !== mexp1) begin
                errors = errors + 1;
                $display("MISMATCH ONE58_MC24 t=%0d top3=%b lo=%0d exp_lo=%0d hi=%0d exp_hi=%0d",
                         t, mp1[23:21], mp1[20:0], mexp0, got_m1, mexp1);
            end
            got_w3_1 = w3p1[44:23];
            if (w3p1[22:21] !== 2'b00 || w3p1[20:0] !== w3exp0[20:0] || got_w3_1 !== w3exp1) begin
                errors = errors + 1;
                $display("MISMATCH ONE58_MC23 t=%0d top2=%b lo=%0d exp_lo=%0d hi=%0d exp_hi=%0d",
                         t, w3p1[22:21], w3p1[20:0], w3exp0, got_w3_1, w3exp1);
            end
        end
    endtask

    integer t, n;
    integer ref_l0, ref_l1, mref_l0, mref_l1, w3ref_l0, w3ref_l1;
    initial begin
        for (n = 0; n < 64; n = n + 1) begin
            x0[n] = (n % 5 == 0) ? 8388607 : $random(seed) % 4000000;
            y0[n] = (n % 7 == 0) ? -8388608 : $random(seed) % 4000000;
            x1[n] = (n % 3 == 0) ? -8388608 : $random(seed) % 4000000;
            y1[n] = (n % 4 == 0) ? 8388607 : $random(seed) % 4000000;
            u0[n] = $random(seed) % 4000000; v0[n] = $random(seed) % 4000000;
            u1[n] = (n % 6 == 0) ? 8388607 : $random(seed) % 4000000;
            v1[n] = (n % 9 == 0) ? 8388607 : $random(seed) % 4000000;
            w0a[n] = (n % 4) - 2; w1a[n] = ((n / 4) % 4) - 2;
            w0b[n] = ((n + 1) % 4) - 2; w1b[n] = ((n + 3) % 4) - 2;
            xa[n] = (n % 2 == 0) ? 32767 : -32767;
            xb[n] = (n % 3 == 0) ? -32767 : ($random(seed) % 32768);
            cy0a[n] = (n % 5 == 0) ? -65535 : ($random(seed) % 65535);
            cy1a[n] = (n % 7 == 0) ? 65534 : ($random(seed) % 65535);
            cy0b[n] = (n % 4 == 0) ? 65534 : ($random(seed) % 65535);
            cy1b[n] = (n % 6 == 0) ? -65535 : ($random(seed) % 65535);
            w3_0a[n] = (n % 8) - 4; w3_1a[n] = ((n / 8) % 8) - 4;
            w3_0b[n] = ((n + 3) % 8) - 4; w3_1b[n] = ((n + 5) % 8) - 4;
            w3_cy0a[n] = (n % 5 == 0) ? -131069 : ($random(seed) % 131068);
            w3_cy1a[n] = (n % 7 == 0) ? 131068 : ($random(seed) % 131068);
            w3_cy0b[n] = (n % 4 == 0) ? -131069 : ($random(seed) % 131068);
            w3_cy1b[n] = (n % 6 == 0) ? -131069 : ($random(seed) % 131068);
            first[n] = (n % 4 == 0);
        end
        a0 = 0; b0 = 0; c0 = 0; a1 = 0; b1 = 0; c1 = 0; op1 = 9'h01F;
        ma0 = 0; mb0 = 0; mc0 = 0; ma1 = 0; mb1 = 0; mc1 = 0;
        w3a0 = 0; w3b0 = 0; w3c0 = 0; w3a1 = 0; w3b1 = 0; w3c1 = 0;
        repeat (40) @(posedge clk);
        rst <= 0;
        acc_l0 = 0; acc_l1 = 0;
        for (t = 0; t < 68; t = t + 1) begin
            @(negedge clk);
            if (t < 64) begin
                b0 = wrap(x0[t]); a0 = {10'd0, wrap(x1[t])};
                c0 = {10'd0, wrap(y1[t]), wrap(y0[t])};
                ma0 = pack_a24(w0a[t], w1a[t]);
                mb0 = wrap(xa[t]);
                mc0 = pack_c24(cy0a[t], cy1a[t], 1'b1);
                w3a0 = pack_a23(w3_0a[t], w3_1a[t]);
                w3b0 = wrap(xa[t]);
                w3c0 = pack_c23(w3_cy0a[t], w3_cy1a[t], 1'b1);
            end else begin
                a0 = 0; b0 = 0; c0 = 0;
                ma0 = 0; mb0 = 0; mc0 = 0;
                w3a0 = 0; w3b0 = 0; w3c0 = 0;
            end
            if (t >= 1 && t <= 64) begin
                n = t - 1;
                b1 = wrap(u0[n]); a1 = {10'd0, wrap(u1[n])};
                c1 = {10'd0, wrap(v1[n]), wrap(v0[n])};
                op1 = first[n] ? 9'h01F : 9'h09F;
                ma1 = pack_a24(w0b[n], w1b[n]);
                mb1 = wrap(xb[n]);
                mc1 = pack_c24(cy0b[n], cy1b[n], 1'b0);
                w3a1 = pack_a23(w3_0b[n], w3_1b[n]);
                w3b1 = wrap(xb[n]);
                w3c1 = pack_c23(w3_cy0b[n], w3_cy1b[n], 1'b0);
            end else begin
                a1 = 0; b1 = 0; c1 = 0; op1 = 9'h09F;
                ma1 = 0; mb1 = 0; mc1 = 0;
                w3a1 = 0; w3b1 = 0; w3c1 = 0;
            end
        end
    end

    integer slot = -2;
    always @(posedge clk) begin
        if (!rst) begin
            #0.1;
            if (slot >= 0 && slot < 64) begin
                ref_l0 = -(x0[slot] + y0[slot]) + u0[slot] + v0[slot];
                ref_l1 = -(x1[slot] + y1[slot]) + u1[slot] + v1[slot];
                if (first[slot]) begin acc_l0 = ref_l0; acc_l1 = ref_l1; end
                else begin acc_l0 = acc_l0 + ref_l0; acc_l1 = acc_l1 + ref_l1; end
                mref_l0 = w0a[slot] * xa[slot] + cy0a[slot] + w0b[slot] * xb[slot] + cy0b[slot] +
                          2 * 65536 + 262144;
                mref_l1 = w1a[slot] * xa[slot] + cy1a[slot] + w1b[slot] * xb[slot] + cy1b[slot];
                w3ref_l0 = w3_0a[slot] * xa[slot] + w3_cy0a[slot] + w3_0b[slot] * xb[slot] + w3_cy0b[slot] +
                           2 * 131072 + 262144;
                w3ref_l1 = w3_1a[slot] * xa[slot] + w3_cy1a[slot] + w3_1b[slot] * xb[slot] + w3_cy1b[slot];
                check(slot, acc_l0, acc_l1, mref_l0, mref_l1, w3ref_l0, w3ref_l1);
            end
            slot = slot + 1;
            if (slot == 66) begin
                if (errors == 0) $display("PASS dsp58_simd_smoke");
                else $fatal(1, "FAIL dsp58_simd_smoke errors=%0d", errors);
                $finish;
            end
        end
    end
endmodule
