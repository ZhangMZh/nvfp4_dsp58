// SPDX-License-Identifier: MIT
`timescale 1ns/1ps

// Synthesizable integration fixture: dual upstream FIFOs -> w1a16_binary_g256_axis -> downstream FIFO.
module w1a16_binary_g256_fixture #(
    parameter integer ACT_WIDTH = 512,
    parameter integer WEIGHT_WIDTH = 512,
    parameter integer OUTPUT_WIDTH = 384
) (
    input wire ap_clk,
    input wire ap_rst,
    input wire [ACT_WIDTH-1:0] s_axis_act_tdata,
    input wire s_axis_act_tvalid,
    output wire s_axis_act_tready,
    input wire [WEIGHT_WIDTH-1:0] s_axis_weight_tdata,
    input wire s_axis_weight_tvalid,
    output wire s_axis_weight_tready,
    output wire [OUTPUT_WIDTH-1:0] m_axis_tdata,
    output wire m_axis_tvalid,
    input wire m_axis_tready
);
    wire [ACT_WIDTH-1:0] core_act;
    wire act_valid, act_ready;
    wire [WEIGHT_WIDTH-1:0] core_weight;
    wire weight_valid, weight_ready;
    wire [OUTPUT_WIDTH-1:0] core_output;
    wire output_valid, output_ready;

    (* keep_hierarchy = "yes" *) axis_fifo2 #(.WIDTH(ACT_WIDTH)) upstream_act (
        .clk(ap_clk), .rst(ap_rst),
        .s_data(s_axis_act_tdata), .s_valid(s_axis_act_tvalid), .s_ready(s_axis_act_tready),
        .m_data(core_act), .m_valid(act_valid), .m_ready(act_ready)
    );
    (* keep_hierarchy = "yes" *) axis_fifo2 #(.WIDTH(WEIGHT_WIDTH)) upstream_weight (
        .clk(ap_clk), .rst(ap_rst),
        .s_data(s_axis_weight_tdata), .s_valid(s_axis_weight_tvalid), .s_ready(s_axis_weight_tready),
        .m_data(core_weight), .m_valid(weight_valid), .m_ready(weight_ready)
    );
    (* keep_hierarchy = "yes" *) w1a16_binary_g256_axis dut (
        .ap_clk(ap_clk), .ap_rst(ap_rst),
        .s_axis_act_tdata(core_act), .s_axis_act_tvalid(act_valid), .s_axis_act_tready(act_ready),
        .s_axis_weight_tdata(core_weight), .s_axis_weight_tvalid(weight_valid), .s_axis_weight_tready(weight_ready),
        .m_axis_tdata(core_output), .m_axis_tvalid(output_valid), .m_axis_tready(output_ready)
    );
    (* keep_hierarchy = "yes" *) axis_fifo2 #(.WIDTH(OUTPUT_WIDTH)) downstream (
        .clk(ap_clk), .rst(ap_rst),
        .s_data(core_output), .s_valid(output_valid), .s_ready(output_ready),
        .m_data(m_axis_tdata), .m_valid(m_axis_tvalid), .m_ready(m_axis_tready)
    );
endmodule
