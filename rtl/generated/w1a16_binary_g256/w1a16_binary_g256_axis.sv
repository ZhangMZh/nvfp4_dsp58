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
  output wire [383:0]  m_axis_tdata,
  output wire          m_axis_tvalid,
  input  wire          m_axis_tready
);

  wire                core_out_valid;
  wire       [383:0]  core_out_data;
  wire                advance;
  wire                bothValid;

  w1a16_binary_g256_core core (
    .clk       (ap_clk                    ), //i
    .rst       (ap_rst                    ), //i
    .ce        (advance                   ), //i
    .in_valid  (bothValid                 ), //i
    .in_act    (s_axis_act_tdata[511:0]   ), //i
    .in_weight (s_axis_weight_tdata[511:0]), //i
    .out_valid (core_out_valid            ), //o
    .out_data  (core_out_data[383:0]      )  //o
  );
  assign advance = ((! ap_rst) && ((! core_out_valid) || m_axis_tready));
  assign bothValid = (s_axis_act_tvalid && s_axis_weight_tvalid);
  assign s_axis_act_tready = (advance && s_axis_weight_tvalid);
  assign s_axis_weight_tready = (advance && s_axis_act_tvalid);
  assign m_axis_tvalid = ((! ap_rst) && core_out_valid);
  assign m_axis_tdata = core_out_data;

endmodule
