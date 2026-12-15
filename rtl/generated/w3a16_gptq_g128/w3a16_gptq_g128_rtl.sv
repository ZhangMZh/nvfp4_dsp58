// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : w3a16_gptq_g128_rtl
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module w3a16_gptq_g128_rtl (
  input  wire          ap_clk,
  input  wire          ap_rst,
  input  wire          ap_ce,
  input  wire [511:0]  act_dout,
  input  wire          act_empty_n,
  output wire          act_read,
  input  wire [511:0]  weight_dout,
  input  wire          weight_empty_n,
  output wire          weight_read,
  output wire [199:0]  output_din,
  input  wire          output_full_n,
  output wire          output_write
);

  wire                core_in_act_ready;
  wire                core_in_weight_ready;
  wire                core_out_valid;
  wire       [199:0]  core_out_data;
  wire                advance;

  w3a16_gptq_g128_core core (
    .clk             (ap_clk              ), //i
    .rst             (ap_rst              ), //i
    .ce              (advance             ), //i
    .in_act_valid    (act_empty_n         ), //i
    .in_act_ready    (core_in_act_ready   ), //o
    .in_act          (act_dout[511:0]     ), //i
    .in_weight_valid (weight_empty_n      ), //i
    .in_weight_ready (core_in_weight_ready), //o
    .in_weight       (weight_dout[511:0]  ), //i
    .out_valid       (core_out_valid      ), //o
    .out_data        (core_out_data[199:0])  //o
  );
  assign advance = (((! ap_rst) && ap_ce) && ((! core_out_valid) || output_full_n));
  assign act_read = ((! ap_rst) && core_in_act_ready);
  assign weight_read = ((! ap_rst) && core_in_weight_ready);
  assign output_write = ((((! ap_rst) && ap_ce) && core_out_valid) && output_full_n);
  assign output_din = core_out_data;

endmodule
