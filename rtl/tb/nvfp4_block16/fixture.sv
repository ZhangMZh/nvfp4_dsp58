// SPDX-License-Identifier: MIT
`timescale 1ns/1ps

// Synthesizable integration fixture: FIFO -> nvfp4_block16_axis -> FIFO.
module nvfp4_block16_fixture #(
    parameter integer INPUT_WIDTH = 144,
    parameter integer OUTPUT_WIDTH = 64
) (
    input wire ap_clk,
    input wire ap_rst,
    input wire [INPUT_WIDTH-1:0] s_axis_tdata,
    input wire s_axis_tvalid,
    output wire s_axis_tready,
    output wire [OUTPUT_WIDTH-1:0] m_axis_tdata,
    output wire m_axis_tvalid,
    input wire m_axis_tready
);
    wire [INPUT_WIDTH-1:0] core_input;
    wire input_valid, input_ready;
    wire [OUTPUT_WIDTH-1:0] core_output;
    wire output_valid, output_ready;

    (* keep_hierarchy = "yes" *) axis_fifo2 #(.WIDTH(INPUT_WIDTH)) upstream (
        .clk(ap_clk), .rst(ap_rst),
        .s_data(s_axis_tdata), .s_valid(s_axis_tvalid), .s_ready(s_axis_tready),
        .m_data(core_input), .m_valid(input_valid), .m_ready(input_ready)
    );
    (* keep_hierarchy = "yes" *) nvfp4_block16_axis dut (
        .ap_clk(ap_clk), .ap_rst(ap_rst),
        .s_axis_tdata(core_input), .s_axis_tvalid(input_valid), .s_axis_tready(input_ready),
        .m_axis_tdata(core_output), .m_axis_tvalid(output_valid), .m_axis_tready(output_ready)
    );
    (* keep_hierarchy = "yes" *) axis_fifo2 #(.WIDTH(OUTPUT_WIDTH)) downstream (
        .clk(ap_clk), .rst(ap_rst),
        .s_data(core_output), .s_valid(output_valid), .s_ready(output_ready),
        .m_data(m_axis_tdata), .m_valid(m_axis_tvalid), .m_ready(m_axis_tready)
    );
endmodule
