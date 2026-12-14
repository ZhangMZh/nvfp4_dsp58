// SPDX-License-Identifier: MIT
// Directed UNISIM smoke test for Versal DSP58 TWO24 SIMD cascade and lane isolation.
`timescale 1ns/1ps
module tb_dsp58_simd_smoke;
    reg clk = 0, rst = 1, ce = 1;
    always #2 clk = ~clk;

    reg [33:0] a0, a1;
    reg [23:0] b0, b1;
    reg [57:0] c0, c1;
    reg [8:0] op1;
    wire [57:0] p0, p1, pc0, pc1;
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

    function automatic [23:0] wrap(input integer v);
        wrap = v[23:0];
    endfunction

    integer acc_l0, acc_l1;
    integer x0 [0:63], y0 [0:63], x1 [0:63], y1 [0:63];
    integer u0 [0:63], v0 [0:63], u1 [0:63], v1 [0:63];
    reg first [0:63];
    integer seed = 55824;

    task automatic check(input integer t, input integer exp0, input integer exp1);
        if (p1[23:0] !== wrap(exp0) || p1[47:24] !== wrap(exp1)) begin
            errors = errors + 1;
            $display("MISMATCH t=%0d lane0 %h exp %h lane1 %h exp %h", t, p1[23:0], wrap(exp0),
                     p1[47:24], wrap(exp1));
        end
    endtask

    integer t, n;
    integer ref_l0, ref_l1;
    initial begin
        for (n = 0; n < 64; n = n + 1) begin
            x0[n] = (n % 5 == 0) ? 8388607 : $random(seed) % 4000000;
            y0[n] = (n % 7 == 0) ? -8388608 : $random(seed) % 4000000;
            x1[n] = (n % 3 == 0) ? -8388608 : $random(seed) % 4000000;
            y1[n] = (n % 4 == 0) ? 8388607 : $random(seed) % 4000000;
            u0[n] = $random(seed) % 4000000; v0[n] = $random(seed) % 4000000;
            u1[n] = (n % 6 == 0) ? 8388607 : $random(seed) % 4000000;
            v1[n] = (n % 9 == 0) ? 8388607 : $random(seed) % 4000000;
            first[n] = (n % 4 == 0);
        end
        a0 = 0; b0 = 0; c0 = 0; a1 = 0; b1 = 0; c1 = 0; op1 = 9'h01F;
        repeat (40) @(posedge clk);
        rst <= 0;
        acc_l0 = 0; acc_l1 = 0;
        for (t = 0; t < 68; t = t + 1) begin
            @(negedge clk);
            if (t < 64) begin
                b0 = wrap(x0[t]); a0 = {10'd0, wrap(x1[t])};
                c0 = {10'd0, wrap(y1[t]), wrap(y0[t])};
            end else begin
                a0 = 0; b0 = 0; c0 = 0;
            end
            if (t >= 1 && t <= 64) begin
                n = t - 1;
                b1 = wrap(u0[n]); a1 = {10'd0, wrap(u1[n])};
                c1 = {10'd0, wrap(v1[n]), wrap(v0[n])};
                op1 = first[n] ? 9'h01F : 9'h09F;
            end else begin
                a1 = 0; b1 = 0; c1 = 0; op1 = 9'h09F;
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
                check(slot, acc_l0, acc_l1);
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
