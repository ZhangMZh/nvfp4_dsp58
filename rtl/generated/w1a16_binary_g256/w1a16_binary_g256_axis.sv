// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : w1a16_binary_g256_axis
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module w1a16_binary_g256_axis (
  input  wire          ap_clk,
  input  wire          ap_rst,
  input  wire [511:0]  s_axis_act_tdata,
  input  wire          s_axis_act_tvalid,
  output wire          s_axis_act_tready,
  input  wire [511:0]  s_axis_weight_tdata,
  input  wire          s_axis_weight_tvalid,
  output wire          s_axis_weight_tready,
  output wire [191:0]  m_axis_tdata,
  output wire          m_axis_tvalid,
  input  wire          m_axis_tready
);

  wire                core_in_act_ready;
  wire                core_in_weight_ready;
  wire                core_out_valid;
  wire       [191:0]  core_out_data;
  wire                advance;

  w1a16_binary_g256_core core (
    .clk             (ap_clk                    ), //i
    .rst             (ap_rst                    ), //i
    .ce              (advance                   ), //i
    .in_act_valid    (s_axis_act_tvalid         ), //i
    .in_act_ready    (core_in_act_ready         ), //o
    .in_act          (s_axis_act_tdata[511:0]   ), //i
    .in_weight_valid (s_axis_weight_tvalid      ), //i
    .in_weight_ready (core_in_weight_ready      ), //o
    .in_weight       (s_axis_weight_tdata[511:0]), //i
    .out_valid       (core_out_valid            ), //o
    .out_data        (core_out_data[191:0]      )  //o
  );
  assign advance = ((! ap_rst) && ((! core_out_valid) || m_axis_tready));
  assign s_axis_act_tready = ((! ap_rst) && core_in_act_ready);
  assign s_axis_weight_tready = ((! ap_rst) && core_in_weight_ready);
  assign m_axis_tvalid = ((! ap_rst) && core_out_valid);
  assign m_axis_tdata = core_out_data;

endmodule
