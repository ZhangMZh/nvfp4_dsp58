// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : nvfp4_scaled_dot16
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module nvfp4_scaled_dot16 (
  input  wire          clk,
  input  wire          rst,
  input  wire          ce,
  input  wire          in_valid,
  input  wire [143:0]  in_data,
  output wire          out_valid,
  output wire [47:0]   out_data,
  output wire          out_invalid
);

  wire       [33:0]   pipeline_groups_0_dsp_A;
  wire       [23:0]   pipeline_groups_0_dsp_B;
  wire       [57:0]   pipeline_groups_0_dsp_C;
  wire       [3:0]    pipeline_groups_0_dsp_ALUMODE;
  wire       [2:0]    pipeline_groups_0_dsp_NEGATE;
  wire                pipeline_groups_0_dsp_CARRYIN;
  wire       [33:0]   pipeline_groups_1_dsp_A;
  wire       [23:0]   pipeline_groups_1_dsp_B;
  wire       [57:0]   pipeline_groups_1_dsp_C;
  wire       [3:0]    pipeline_groups_1_dsp_ALUMODE;
  wire       [2:0]    pipeline_groups_1_dsp_NEGATE;
  wire                pipeline_groups_1_dsp_CARRYIN;
  wire       [33:0]   pipeline_groups_2_dsp_A;
  wire       [23:0]   pipeline_groups_2_dsp_B;
  wire       [57:0]   pipeline_groups_2_dsp_C;
  wire       [3:0]    pipeline_groups_2_dsp_ALUMODE;
  wire       [2:0]    pipeline_groups_2_dsp_NEGATE;
  wire                pipeline_groups_2_dsp_CARRYIN;
  wire       [33:0]   pipeline_groups_3_dsp_A;
  wire       [23:0]   pipeline_groups_3_dsp_B;
  wire       [57:0]   pipeline_groups_3_dsp_C;
  wire       [3:0]    pipeline_groups_3_dsp_ALUMODE;
  wire       [2:0]    pipeline_groups_3_dsp_NEGATE;
  wire                pipeline_groups_3_dsp_CARRYIN;
  wire       [33:0]   pipeline_scaling_scale_dsp_A;
  wire       [23:0]   pipeline_scaling_scale_dsp_B;
  wire       [2:0]    pipeline_scaling_scale_dsp_NEGATE;
  wire       [57:0]   pipeline_groups_0_dsp_P;
  wire       [57:0]   pipeline_groups_1_dsp_P;
  wire       [57:0]   pipeline_groups_2_dsp_P;
  wire       [57:0]   pipeline_groups_3_dsp_P;
  wire       [57:0]   pipeline_scaling_scale_dsp_P;
  wire       [8:0]    _zz_pipeline_groups_0_a_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_0_8;
  wire       [8:0]    _zz_pipeline_groups_0_a_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_1_8;
  wire       [8:0]    _zz_pipeline_groups_0_a_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_0_a_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_2_8;
  wire       [7:0]    _zz_pipeline_groups_0_b_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_0_8;
  wire       [7:0]    _zz_pipeline_groups_0_b_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_1_8;
  wire       [7:0]    _zz_pipeline_groups_0_b_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_0_b_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_2_8;
  wire       [7:0]    _zz_C;
  wire       [8:0]    _zz_pipeline_groups_1_a_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_0_8;
  wire       [8:0]    _zz_pipeline_groups_1_a_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_1_8;
  wire       [8:0]    _zz_pipeline_groups_1_a_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_1_a_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_2_8;
  wire       [7:0]    _zz_pipeline_groups_1_b_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_0_8;
  wire       [7:0]    _zz_pipeline_groups_1_b_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_1_8;
  wire       [7:0]    _zz_pipeline_groups_1_b_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_1_b_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_2_8;
  wire       [7:0]    _zz_C_1;
  wire       [8:0]    _zz_pipeline_groups_2_a_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_0_8;
  wire       [8:0]    _zz_pipeline_groups_2_a_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_1_8;
  wire       [8:0]    _zz_pipeline_groups_2_a_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_2_a_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_2_8;
  wire       [7:0]    _zz_pipeline_groups_2_b_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_0_8;
  wire       [7:0]    _zz_pipeline_groups_2_b_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_1_8;
  wire       [7:0]    _zz_pipeline_groups_2_b_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_2_b_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_2_8;
  wire       [7:0]    _zz_C_2;
  wire       [8:0]    _zz_pipeline_groups_3_a_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_0_8;
  wire       [8:0]    _zz_pipeline_groups_3_a_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_1_8;
  wire       [8:0]    _zz_pipeline_groups_3_a_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_3_a_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_2_8;
  wire       [7:0]    _zz_pipeline_groups_3_b_slots_0_3;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_0_4;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_0_5;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_0_6;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_0_7;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_0_8;
  wire       [7:0]    _zz_pipeline_groups_3_b_slots_1_3;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_1_4;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_1_5;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_1_6;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_1_7;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_1_8;
  wire       [7:0]    _zz_pipeline_groups_3_b_slots_2_3;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_2_4;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_2_5;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_2_6;
  wire       [3:0]    _zz_pipeline_groups_3_b_slots_2_7;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_2_8;
  wire       [7:0]    _zz_C_3;
  wire       [11:0]   _zz_pipeline_pair_left;
  wire       [11:0]   _zz_pipeline_pair_left_1;
  wire       [11:0]   _zz_pipeline_pair_right;
  wire       [11:0]   _zz_pipeline_pair_right_1;
  wire       [12:0]   _zz_pipeline_total;
  wire       [12:0]   _zz_pipeline_total_1;
  wire       [3:0]    _zz_pipeline_scaling_scales_0_magnitude;
  wire       [3:0]    _zz_pipeline_scaling_scales_0_magnitude_1;
  wire       [3:0]    _zz_pipeline_scaling_scales_0_shift;
  wire       [3:0]    _zz_pipeline_scaling_scales_1_magnitude;
  wire       [3:0]    _zz_pipeline_scaling_scales_1_magnitude_1;
  wire       [3:0]    _zz_pipeline_scaling_scales_1_shift;
  wire       [4:0]    _zz_pipeline_scaling_h2;
  wire       [4:0]    _zz_pipeline_scaling_h2_1;
  wire       [33:0]   _zz_A;
  wire       [22:0]   _zz_A_1;
  wire       [23:0]   _zz_B;
  (* shreg_extract = "no" *) reg        [1:0]    pipeline_valid_pipe;
  wire       [15:0]   pipeline_groups_0_a;
  wire       [15:0]   pipeline_groups_0_b;
  wire       [2:0]    _zz_pipeline_groups_0_a_slots_0;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_0_a_slots_0_2;
  wire       [8:0]    pipeline_groups_0_a_slots_0;
  wire       [2:0]    _zz_pipeline_groups_0_a_slots_1;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_0_a_slots_1_2;
  wire       [8:0]    pipeline_groups_0_a_slots_1;
  wire       [2:0]    _zz_pipeline_groups_0_a_slots_2;
  wire       [1:0]    _zz_pipeline_groups_0_a_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_0_a_slots_2_2;
  wire       [8:0]    pipeline_groups_0_a_slots_2;
  wire       [2:0]    _zz_pipeline_groups_0_b_slots_0;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_0_b_slots_0_2;
  wire       [7:0]    pipeline_groups_0_b_slots_0;
  wire       [2:0]    _zz_pipeline_groups_0_b_slots_1;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_0_b_slots_1_2;
  wire       [7:0]    pipeline_groups_0_b_slots_1;
  wire       [2:0]    _zz_pipeline_groups_0_b_slots_2;
  wire       [1:0]    _zz_pipeline_groups_0_b_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_0_b_slots_2_2;
  wire       [7:0]    pipeline_groups_0_b_slots_2;
  reg        [7:0]    pipeline_groups_0_magnitude;
  wire       [5:0]    switch_Dot16_l24;
  wire                pipeline_groups_0_sign;
  (* dont_touch = "yes" *) reg        [8:0]    pipeline_groups_0_fourth_pipe;
  wire       [10:0]   pipeline_groups_0_sum;
  wire       [15:0]   pipeline_groups_1_a;
  wire       [15:0]   pipeline_groups_1_b;
  wire       [2:0]    _zz_pipeline_groups_1_a_slots_0;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_1_a_slots_0_2;
  wire       [8:0]    pipeline_groups_1_a_slots_0;
  wire       [2:0]    _zz_pipeline_groups_1_a_slots_1;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_1_a_slots_1_2;
  wire       [8:0]    pipeline_groups_1_a_slots_1;
  wire       [2:0]    _zz_pipeline_groups_1_a_slots_2;
  wire       [1:0]    _zz_pipeline_groups_1_a_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_1_a_slots_2_2;
  wire       [8:0]    pipeline_groups_1_a_slots_2;
  wire       [2:0]    _zz_pipeline_groups_1_b_slots_0;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_1_b_slots_0_2;
  wire       [7:0]    pipeline_groups_1_b_slots_0;
  wire       [2:0]    _zz_pipeline_groups_1_b_slots_1;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_1_b_slots_1_2;
  wire       [7:0]    pipeline_groups_1_b_slots_1;
  wire       [2:0]    _zz_pipeline_groups_1_b_slots_2;
  wire       [1:0]    _zz_pipeline_groups_1_b_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_1_b_slots_2_2;
  wire       [7:0]    pipeline_groups_1_b_slots_2;
  reg        [7:0]    pipeline_groups_1_magnitude;
  wire       [5:0]    switch_Dot16_l24_1;
  wire                pipeline_groups_1_sign;
  (* dont_touch = "yes" *) reg        [8:0]    pipeline_groups_1_fourth_pipe;
  wire       [10:0]   pipeline_groups_1_sum;
  wire       [15:0]   pipeline_groups_2_a;
  wire       [15:0]   pipeline_groups_2_b;
  wire       [2:0]    _zz_pipeline_groups_2_a_slots_0;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_2_a_slots_0_2;
  wire       [8:0]    pipeline_groups_2_a_slots_0;
  wire       [2:0]    _zz_pipeline_groups_2_a_slots_1;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_2_a_slots_1_2;
  wire       [8:0]    pipeline_groups_2_a_slots_1;
  wire       [2:0]    _zz_pipeline_groups_2_a_slots_2;
  wire       [1:0]    _zz_pipeline_groups_2_a_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_2_a_slots_2_2;
  wire       [8:0]    pipeline_groups_2_a_slots_2;
  wire       [2:0]    _zz_pipeline_groups_2_b_slots_0;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_2_b_slots_0_2;
  wire       [7:0]    pipeline_groups_2_b_slots_0;
  wire       [2:0]    _zz_pipeline_groups_2_b_slots_1;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_2_b_slots_1_2;
  wire       [7:0]    pipeline_groups_2_b_slots_1;
  wire       [2:0]    _zz_pipeline_groups_2_b_slots_2;
  wire       [1:0]    _zz_pipeline_groups_2_b_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_2_b_slots_2_2;
  wire       [7:0]    pipeline_groups_2_b_slots_2;
  reg        [7:0]    pipeline_groups_2_magnitude;
  wire       [5:0]    switch_Dot16_l24_2;
  wire                pipeline_groups_2_sign;
  (* dont_touch = "yes" *) reg        [8:0]    pipeline_groups_2_fourth_pipe;
  wire       [10:0]   pipeline_groups_2_sum;
  wire       [15:0]   pipeline_groups_3_a;
  wire       [15:0]   pipeline_groups_3_b;
  wire       [2:0]    _zz_pipeline_groups_3_a_slots_0;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_3_a_slots_0_2;
  wire       [8:0]    pipeline_groups_3_a_slots_0;
  wire       [2:0]    _zz_pipeline_groups_3_a_slots_1;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_3_a_slots_1_2;
  wire       [8:0]    pipeline_groups_3_a_slots_1;
  wire       [2:0]    _zz_pipeline_groups_3_a_slots_2;
  wire       [1:0]    _zz_pipeline_groups_3_a_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_3_a_slots_2_2;
  wire       [8:0]    pipeline_groups_3_a_slots_2;
  wire       [2:0]    _zz_pipeline_groups_3_b_slots_0;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_0_1;
  wire       [0:0]    _zz_pipeline_groups_3_b_slots_0_2;
  wire       [7:0]    pipeline_groups_3_b_slots_0;
  wire       [2:0]    _zz_pipeline_groups_3_b_slots_1;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_1_1;
  wire       [0:0]    _zz_pipeline_groups_3_b_slots_1_2;
  wire       [7:0]    pipeline_groups_3_b_slots_1;
  wire       [2:0]    _zz_pipeline_groups_3_b_slots_2;
  wire       [1:0]    _zz_pipeline_groups_3_b_slots_2_1;
  wire       [0:0]    _zz_pipeline_groups_3_b_slots_2_2;
  wire       [7:0]    pipeline_groups_3_b_slots_2;
  reg        [7:0]    pipeline_groups_3_magnitude;
  wire       [5:0]    switch_Dot16_l24_3;
  wire                pipeline_groups_3_sign;
  (* dont_touch = "yes" *) reg        [8:0]    pipeline_groups_3_fourth_pipe;
  wire       [10:0]   pipeline_groups_3_sum;
  (* use_dsp = "no" *) wire       [11:0]   pipeline_pair_left;
  (* use_dsp = "no" *) wire       [11:0]   pipeline_pair_right;
  (* use_dsp = "no" *) wire       [12:0]   pipeline_total;
  wire       [7:0]    pipeline_scaling_scales_0_code;
  wire       [3:0]    pipeline_scaling_scales_0_exponent;
  wire       [2:0]    pipeline_scaling_scales_0_fraction;
  wire                pipeline_scaling_scales_0_invalid;
  wire       [3:0]    pipeline_scaling_scales_0_magnitude;
  wire       [3:0]    pipeline_scaling_scales_0_shift;
  (* shreg_extract = "no" *) reg        [3:0]    pipeline_scaling_scales_0_u1;
  (* shreg_extract = "no" *) reg        [3:0]    pipeline_scaling_scales_0_h1;
  wire       [7:0]    pipeline_scaling_scales_1_code;
  wire       [3:0]    pipeline_scaling_scales_1_exponent;
  wire       [2:0]    pipeline_scaling_scales_1_fraction;
  wire                pipeline_scaling_scales_1_invalid;
  wire       [3:0]    pipeline_scaling_scales_1_magnitude;
  wire       [3:0]    pipeline_scaling_scales_1_shift;
  (* shreg_extract = "no" *) reg        [3:0]    pipeline_scaling_scales_1_u1;
  (* shreg_extract = "no" *) reg        [3:0]    pipeline_scaling_scales_1_h1;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_sign1;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_invalid1;
  (* use_dsp = "no" *) wire       [7:0]    pipeline_scaling_mantissa_product;
  (* shreg_extract = "no" *) reg        [7:0]    pipeline_scaling_m2;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_sign2;
  (* shreg_extract = "no" *) reg        [4:0]    pipeline_scaling_h2;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_invalid2;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_coarse3;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_invalid3;
  wire       [47:0]   pipeline_scaling_p4;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_coarse4;
  (* shreg_extract = "no" *) reg                 pipeline_scaling_invalid4;
  (* shreg_extract = "no" *) reg        [47:0]   _zz_out_data;
  (* shreg_extract = "no" *) reg                 _zz_out_invalid;
  (* shreg_extract = "no" *) reg                 _zz_out_valid;
  (* shreg_extract = "no" *) reg                 _zz_out_valid_1;
  (* shreg_extract = "no" *) reg                 _zz_out_valid_2;

  assign _zz_pipeline_groups_0_a_slots_0_4 = ((_zz_pipeline_groups_0_a_slots_0_1 == 2'b00) ? _zz_pipeline_groups_0_a_slots_0_5 : _zz_pipeline_groups_0_a_slots_0_6);
  assign _zz_pipeline_groups_0_a_slots_0_3 = {5'd0, _zz_pipeline_groups_0_a_slots_0_4};
  assign _zz_pipeline_groups_0_a_slots_0_5 = {3'd0, _zz_pipeline_groups_0_a_slots_0_2};
  assign _zz_pipeline_groups_0_a_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_0_a_slots_0_7) <<< _zz_pipeline_groups_0_a_slots_0_8);
  assign _zz_pipeline_groups_0_a_slots_0_7 = {3'd0, _zz_pipeline_groups_0_a_slots_0_2};
  assign _zz_pipeline_groups_0_a_slots_0_8 = (_zz_pipeline_groups_0_a_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_0_a_slots_1_4 = ((_zz_pipeline_groups_0_a_slots_1_1 == 2'b00) ? _zz_pipeline_groups_0_a_slots_1_5 : _zz_pipeline_groups_0_a_slots_1_6);
  assign _zz_pipeline_groups_0_a_slots_1_3 = {5'd0, _zz_pipeline_groups_0_a_slots_1_4};
  assign _zz_pipeline_groups_0_a_slots_1_5 = {3'd0, _zz_pipeline_groups_0_a_slots_1_2};
  assign _zz_pipeline_groups_0_a_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_0_a_slots_1_7) <<< _zz_pipeline_groups_0_a_slots_1_8);
  assign _zz_pipeline_groups_0_a_slots_1_7 = {3'd0, _zz_pipeline_groups_0_a_slots_1_2};
  assign _zz_pipeline_groups_0_a_slots_1_8 = (_zz_pipeline_groups_0_a_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_0_a_slots_2_4 = ((_zz_pipeline_groups_0_a_slots_2_1 == 2'b00) ? _zz_pipeline_groups_0_a_slots_2_5 : _zz_pipeline_groups_0_a_slots_2_6);
  assign _zz_pipeline_groups_0_a_slots_2_3 = {5'd0, _zz_pipeline_groups_0_a_slots_2_4};
  assign _zz_pipeline_groups_0_a_slots_2_5 = {3'd0, _zz_pipeline_groups_0_a_slots_2_2};
  assign _zz_pipeline_groups_0_a_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_0_a_slots_2_7) <<< _zz_pipeline_groups_0_a_slots_2_8);
  assign _zz_pipeline_groups_0_a_slots_2_7 = {3'd0, _zz_pipeline_groups_0_a_slots_2_2};
  assign _zz_pipeline_groups_0_a_slots_2_8 = (_zz_pipeline_groups_0_a_slots_2_1 - 2'b01);
  assign _zz_pipeline_groups_0_b_slots_0_4 = ((_zz_pipeline_groups_0_b_slots_0_1 == 2'b00) ? _zz_pipeline_groups_0_b_slots_0_5 : _zz_pipeline_groups_0_b_slots_0_6);
  assign _zz_pipeline_groups_0_b_slots_0_3 = {4'd0, _zz_pipeline_groups_0_b_slots_0_4};
  assign _zz_pipeline_groups_0_b_slots_0_5 = {3'd0, _zz_pipeline_groups_0_b_slots_0_2};
  assign _zz_pipeline_groups_0_b_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_0_b_slots_0_7) <<< _zz_pipeline_groups_0_b_slots_0_8);
  assign _zz_pipeline_groups_0_b_slots_0_7 = {3'd0, _zz_pipeline_groups_0_b_slots_0_2};
  assign _zz_pipeline_groups_0_b_slots_0_8 = (_zz_pipeline_groups_0_b_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_0_b_slots_1_4 = ((_zz_pipeline_groups_0_b_slots_1_1 == 2'b00) ? _zz_pipeline_groups_0_b_slots_1_5 : _zz_pipeline_groups_0_b_slots_1_6);
  assign _zz_pipeline_groups_0_b_slots_1_3 = {4'd0, _zz_pipeline_groups_0_b_slots_1_4};
  assign _zz_pipeline_groups_0_b_slots_1_5 = {3'd0, _zz_pipeline_groups_0_b_slots_1_2};
  assign _zz_pipeline_groups_0_b_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_0_b_slots_1_7) <<< _zz_pipeline_groups_0_b_slots_1_8);
  assign _zz_pipeline_groups_0_b_slots_1_7 = {3'd0, _zz_pipeline_groups_0_b_slots_1_2};
  assign _zz_pipeline_groups_0_b_slots_1_8 = (_zz_pipeline_groups_0_b_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_0_b_slots_2_4 = ((_zz_pipeline_groups_0_b_slots_2_1 == 2'b00) ? _zz_pipeline_groups_0_b_slots_2_5 : _zz_pipeline_groups_0_b_slots_2_6);
  assign _zz_pipeline_groups_0_b_slots_2_3 = {4'd0, _zz_pipeline_groups_0_b_slots_2_4};
  assign _zz_pipeline_groups_0_b_slots_2_5 = {3'd0, _zz_pipeline_groups_0_b_slots_2_2};
  assign _zz_pipeline_groups_0_b_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_0_b_slots_2_7) <<< _zz_pipeline_groups_0_b_slots_2_8);
  assign _zz_pipeline_groups_0_b_slots_2_7 = {3'd0, _zz_pipeline_groups_0_b_slots_2_2};
  assign _zz_pipeline_groups_0_b_slots_2_8 = (_zz_pipeline_groups_0_b_slots_2_1 - 2'b01);
  assign _zz_C = pipeline_groups_0_fourth_pipe[7 : 0];
  assign _zz_pipeline_groups_1_a_slots_0_4 = ((_zz_pipeline_groups_1_a_slots_0_1 == 2'b00) ? _zz_pipeline_groups_1_a_slots_0_5 : _zz_pipeline_groups_1_a_slots_0_6);
  assign _zz_pipeline_groups_1_a_slots_0_3 = {5'd0, _zz_pipeline_groups_1_a_slots_0_4};
  assign _zz_pipeline_groups_1_a_slots_0_5 = {3'd0, _zz_pipeline_groups_1_a_slots_0_2};
  assign _zz_pipeline_groups_1_a_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_1_a_slots_0_7) <<< _zz_pipeline_groups_1_a_slots_0_8);
  assign _zz_pipeline_groups_1_a_slots_0_7 = {3'd0, _zz_pipeline_groups_1_a_slots_0_2};
  assign _zz_pipeline_groups_1_a_slots_0_8 = (_zz_pipeline_groups_1_a_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_1_a_slots_1_4 = ((_zz_pipeline_groups_1_a_slots_1_1 == 2'b00) ? _zz_pipeline_groups_1_a_slots_1_5 : _zz_pipeline_groups_1_a_slots_1_6);
  assign _zz_pipeline_groups_1_a_slots_1_3 = {5'd0, _zz_pipeline_groups_1_a_slots_1_4};
  assign _zz_pipeline_groups_1_a_slots_1_5 = {3'd0, _zz_pipeline_groups_1_a_slots_1_2};
  assign _zz_pipeline_groups_1_a_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_1_a_slots_1_7) <<< _zz_pipeline_groups_1_a_slots_1_8);
  assign _zz_pipeline_groups_1_a_slots_1_7 = {3'd0, _zz_pipeline_groups_1_a_slots_1_2};
  assign _zz_pipeline_groups_1_a_slots_1_8 = (_zz_pipeline_groups_1_a_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_1_a_slots_2_4 = ((_zz_pipeline_groups_1_a_slots_2_1 == 2'b00) ? _zz_pipeline_groups_1_a_slots_2_5 : _zz_pipeline_groups_1_a_slots_2_6);
  assign _zz_pipeline_groups_1_a_slots_2_3 = {5'd0, _zz_pipeline_groups_1_a_slots_2_4};
  assign _zz_pipeline_groups_1_a_slots_2_5 = {3'd0, _zz_pipeline_groups_1_a_slots_2_2};
  assign _zz_pipeline_groups_1_a_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_1_a_slots_2_7) <<< _zz_pipeline_groups_1_a_slots_2_8);
  assign _zz_pipeline_groups_1_a_slots_2_7 = {3'd0, _zz_pipeline_groups_1_a_slots_2_2};
  assign _zz_pipeline_groups_1_a_slots_2_8 = (_zz_pipeline_groups_1_a_slots_2_1 - 2'b01);
  assign _zz_pipeline_groups_1_b_slots_0_4 = ((_zz_pipeline_groups_1_b_slots_0_1 == 2'b00) ? _zz_pipeline_groups_1_b_slots_0_5 : _zz_pipeline_groups_1_b_slots_0_6);
  assign _zz_pipeline_groups_1_b_slots_0_3 = {4'd0, _zz_pipeline_groups_1_b_slots_0_4};
  assign _zz_pipeline_groups_1_b_slots_0_5 = {3'd0, _zz_pipeline_groups_1_b_slots_0_2};
  assign _zz_pipeline_groups_1_b_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_1_b_slots_0_7) <<< _zz_pipeline_groups_1_b_slots_0_8);
  assign _zz_pipeline_groups_1_b_slots_0_7 = {3'd0, _zz_pipeline_groups_1_b_slots_0_2};
  assign _zz_pipeline_groups_1_b_slots_0_8 = (_zz_pipeline_groups_1_b_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_1_b_slots_1_4 = ((_zz_pipeline_groups_1_b_slots_1_1 == 2'b00) ? _zz_pipeline_groups_1_b_slots_1_5 : _zz_pipeline_groups_1_b_slots_1_6);
  assign _zz_pipeline_groups_1_b_slots_1_3 = {4'd0, _zz_pipeline_groups_1_b_slots_1_4};
  assign _zz_pipeline_groups_1_b_slots_1_5 = {3'd0, _zz_pipeline_groups_1_b_slots_1_2};
  assign _zz_pipeline_groups_1_b_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_1_b_slots_1_7) <<< _zz_pipeline_groups_1_b_slots_1_8);
  assign _zz_pipeline_groups_1_b_slots_1_7 = {3'd0, _zz_pipeline_groups_1_b_slots_1_2};
  assign _zz_pipeline_groups_1_b_slots_1_8 = (_zz_pipeline_groups_1_b_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_1_b_slots_2_4 = ((_zz_pipeline_groups_1_b_slots_2_1 == 2'b00) ? _zz_pipeline_groups_1_b_slots_2_5 : _zz_pipeline_groups_1_b_slots_2_6);
  assign _zz_pipeline_groups_1_b_slots_2_3 = {4'd0, _zz_pipeline_groups_1_b_slots_2_4};
  assign _zz_pipeline_groups_1_b_slots_2_5 = {3'd0, _zz_pipeline_groups_1_b_slots_2_2};
  assign _zz_pipeline_groups_1_b_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_1_b_slots_2_7) <<< _zz_pipeline_groups_1_b_slots_2_8);
  assign _zz_pipeline_groups_1_b_slots_2_7 = {3'd0, _zz_pipeline_groups_1_b_slots_2_2};
  assign _zz_pipeline_groups_1_b_slots_2_8 = (_zz_pipeline_groups_1_b_slots_2_1 - 2'b01);
  assign _zz_C_1 = pipeline_groups_1_fourth_pipe[7 : 0];
  assign _zz_pipeline_groups_2_a_slots_0_4 = ((_zz_pipeline_groups_2_a_slots_0_1 == 2'b00) ? _zz_pipeline_groups_2_a_slots_0_5 : _zz_pipeline_groups_2_a_slots_0_6);
  assign _zz_pipeline_groups_2_a_slots_0_3 = {5'd0, _zz_pipeline_groups_2_a_slots_0_4};
  assign _zz_pipeline_groups_2_a_slots_0_5 = {3'd0, _zz_pipeline_groups_2_a_slots_0_2};
  assign _zz_pipeline_groups_2_a_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_2_a_slots_0_7) <<< _zz_pipeline_groups_2_a_slots_0_8);
  assign _zz_pipeline_groups_2_a_slots_0_7 = {3'd0, _zz_pipeline_groups_2_a_slots_0_2};
  assign _zz_pipeline_groups_2_a_slots_0_8 = (_zz_pipeline_groups_2_a_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_2_a_slots_1_4 = ((_zz_pipeline_groups_2_a_slots_1_1 == 2'b00) ? _zz_pipeline_groups_2_a_slots_1_5 : _zz_pipeline_groups_2_a_slots_1_6);
  assign _zz_pipeline_groups_2_a_slots_1_3 = {5'd0, _zz_pipeline_groups_2_a_slots_1_4};
  assign _zz_pipeline_groups_2_a_slots_1_5 = {3'd0, _zz_pipeline_groups_2_a_slots_1_2};
  assign _zz_pipeline_groups_2_a_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_2_a_slots_1_7) <<< _zz_pipeline_groups_2_a_slots_1_8);
  assign _zz_pipeline_groups_2_a_slots_1_7 = {3'd0, _zz_pipeline_groups_2_a_slots_1_2};
  assign _zz_pipeline_groups_2_a_slots_1_8 = (_zz_pipeline_groups_2_a_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_2_a_slots_2_4 = ((_zz_pipeline_groups_2_a_slots_2_1 == 2'b00) ? _zz_pipeline_groups_2_a_slots_2_5 : _zz_pipeline_groups_2_a_slots_2_6);
  assign _zz_pipeline_groups_2_a_slots_2_3 = {5'd0, _zz_pipeline_groups_2_a_slots_2_4};
  assign _zz_pipeline_groups_2_a_slots_2_5 = {3'd0, _zz_pipeline_groups_2_a_slots_2_2};
  assign _zz_pipeline_groups_2_a_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_2_a_slots_2_7) <<< _zz_pipeline_groups_2_a_slots_2_8);
  assign _zz_pipeline_groups_2_a_slots_2_7 = {3'd0, _zz_pipeline_groups_2_a_slots_2_2};
  assign _zz_pipeline_groups_2_a_slots_2_8 = (_zz_pipeline_groups_2_a_slots_2_1 - 2'b01);
  assign _zz_pipeline_groups_2_b_slots_0_4 = ((_zz_pipeline_groups_2_b_slots_0_1 == 2'b00) ? _zz_pipeline_groups_2_b_slots_0_5 : _zz_pipeline_groups_2_b_slots_0_6);
  assign _zz_pipeline_groups_2_b_slots_0_3 = {4'd0, _zz_pipeline_groups_2_b_slots_0_4};
  assign _zz_pipeline_groups_2_b_slots_0_5 = {3'd0, _zz_pipeline_groups_2_b_slots_0_2};
  assign _zz_pipeline_groups_2_b_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_2_b_slots_0_7) <<< _zz_pipeline_groups_2_b_slots_0_8);
  assign _zz_pipeline_groups_2_b_slots_0_7 = {3'd0, _zz_pipeline_groups_2_b_slots_0_2};
  assign _zz_pipeline_groups_2_b_slots_0_8 = (_zz_pipeline_groups_2_b_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_2_b_slots_1_4 = ((_zz_pipeline_groups_2_b_slots_1_1 == 2'b00) ? _zz_pipeline_groups_2_b_slots_1_5 : _zz_pipeline_groups_2_b_slots_1_6);
  assign _zz_pipeline_groups_2_b_slots_1_3 = {4'd0, _zz_pipeline_groups_2_b_slots_1_4};
  assign _zz_pipeline_groups_2_b_slots_1_5 = {3'd0, _zz_pipeline_groups_2_b_slots_1_2};
  assign _zz_pipeline_groups_2_b_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_2_b_slots_1_7) <<< _zz_pipeline_groups_2_b_slots_1_8);
  assign _zz_pipeline_groups_2_b_slots_1_7 = {3'd0, _zz_pipeline_groups_2_b_slots_1_2};
  assign _zz_pipeline_groups_2_b_slots_1_8 = (_zz_pipeline_groups_2_b_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_2_b_slots_2_4 = ((_zz_pipeline_groups_2_b_slots_2_1 == 2'b00) ? _zz_pipeline_groups_2_b_slots_2_5 : _zz_pipeline_groups_2_b_slots_2_6);
  assign _zz_pipeline_groups_2_b_slots_2_3 = {4'd0, _zz_pipeline_groups_2_b_slots_2_4};
  assign _zz_pipeline_groups_2_b_slots_2_5 = {3'd0, _zz_pipeline_groups_2_b_slots_2_2};
  assign _zz_pipeline_groups_2_b_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_2_b_slots_2_7) <<< _zz_pipeline_groups_2_b_slots_2_8);
  assign _zz_pipeline_groups_2_b_slots_2_7 = {3'd0, _zz_pipeline_groups_2_b_slots_2_2};
  assign _zz_pipeline_groups_2_b_slots_2_8 = (_zz_pipeline_groups_2_b_slots_2_1 - 2'b01);
  assign _zz_C_2 = pipeline_groups_2_fourth_pipe[7 : 0];
  assign _zz_pipeline_groups_3_a_slots_0_4 = ((_zz_pipeline_groups_3_a_slots_0_1 == 2'b00) ? _zz_pipeline_groups_3_a_slots_0_5 : _zz_pipeline_groups_3_a_slots_0_6);
  assign _zz_pipeline_groups_3_a_slots_0_3 = {5'd0, _zz_pipeline_groups_3_a_slots_0_4};
  assign _zz_pipeline_groups_3_a_slots_0_5 = {3'd0, _zz_pipeline_groups_3_a_slots_0_2};
  assign _zz_pipeline_groups_3_a_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_3_a_slots_0_7) <<< _zz_pipeline_groups_3_a_slots_0_8);
  assign _zz_pipeline_groups_3_a_slots_0_7 = {3'd0, _zz_pipeline_groups_3_a_slots_0_2};
  assign _zz_pipeline_groups_3_a_slots_0_8 = (_zz_pipeline_groups_3_a_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_3_a_slots_1_4 = ((_zz_pipeline_groups_3_a_slots_1_1 == 2'b00) ? _zz_pipeline_groups_3_a_slots_1_5 : _zz_pipeline_groups_3_a_slots_1_6);
  assign _zz_pipeline_groups_3_a_slots_1_3 = {5'd0, _zz_pipeline_groups_3_a_slots_1_4};
  assign _zz_pipeline_groups_3_a_slots_1_5 = {3'd0, _zz_pipeline_groups_3_a_slots_1_2};
  assign _zz_pipeline_groups_3_a_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_3_a_slots_1_7) <<< _zz_pipeline_groups_3_a_slots_1_8);
  assign _zz_pipeline_groups_3_a_slots_1_7 = {3'd0, _zz_pipeline_groups_3_a_slots_1_2};
  assign _zz_pipeline_groups_3_a_slots_1_8 = (_zz_pipeline_groups_3_a_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_3_a_slots_2_4 = ((_zz_pipeline_groups_3_a_slots_2_1 == 2'b00) ? _zz_pipeline_groups_3_a_slots_2_5 : _zz_pipeline_groups_3_a_slots_2_6);
  assign _zz_pipeline_groups_3_a_slots_2_3 = {5'd0, _zz_pipeline_groups_3_a_slots_2_4};
  assign _zz_pipeline_groups_3_a_slots_2_5 = {3'd0, _zz_pipeline_groups_3_a_slots_2_2};
  assign _zz_pipeline_groups_3_a_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_3_a_slots_2_7) <<< _zz_pipeline_groups_3_a_slots_2_8);
  assign _zz_pipeline_groups_3_a_slots_2_7 = {3'd0, _zz_pipeline_groups_3_a_slots_2_2};
  assign _zz_pipeline_groups_3_a_slots_2_8 = (_zz_pipeline_groups_3_a_slots_2_1 - 2'b01);
  assign _zz_pipeline_groups_3_b_slots_0_4 = ((_zz_pipeline_groups_3_b_slots_0_1 == 2'b00) ? _zz_pipeline_groups_3_b_slots_0_5 : _zz_pipeline_groups_3_b_slots_0_6);
  assign _zz_pipeline_groups_3_b_slots_0_3 = {4'd0, _zz_pipeline_groups_3_b_slots_0_4};
  assign _zz_pipeline_groups_3_b_slots_0_5 = {3'd0, _zz_pipeline_groups_3_b_slots_0_2};
  assign _zz_pipeline_groups_3_b_slots_0_6 = ((4'b0010 | _zz_pipeline_groups_3_b_slots_0_7) <<< _zz_pipeline_groups_3_b_slots_0_8);
  assign _zz_pipeline_groups_3_b_slots_0_7 = {3'd0, _zz_pipeline_groups_3_b_slots_0_2};
  assign _zz_pipeline_groups_3_b_slots_0_8 = (_zz_pipeline_groups_3_b_slots_0_1 - 2'b01);
  assign _zz_pipeline_groups_3_b_slots_1_4 = ((_zz_pipeline_groups_3_b_slots_1_1 == 2'b00) ? _zz_pipeline_groups_3_b_slots_1_5 : _zz_pipeline_groups_3_b_slots_1_6);
  assign _zz_pipeline_groups_3_b_slots_1_3 = {4'd0, _zz_pipeline_groups_3_b_slots_1_4};
  assign _zz_pipeline_groups_3_b_slots_1_5 = {3'd0, _zz_pipeline_groups_3_b_slots_1_2};
  assign _zz_pipeline_groups_3_b_slots_1_6 = ((4'b0010 | _zz_pipeline_groups_3_b_slots_1_7) <<< _zz_pipeline_groups_3_b_slots_1_8);
  assign _zz_pipeline_groups_3_b_slots_1_7 = {3'd0, _zz_pipeline_groups_3_b_slots_1_2};
  assign _zz_pipeline_groups_3_b_slots_1_8 = (_zz_pipeline_groups_3_b_slots_1_1 - 2'b01);
  assign _zz_pipeline_groups_3_b_slots_2_4 = ((_zz_pipeline_groups_3_b_slots_2_1 == 2'b00) ? _zz_pipeline_groups_3_b_slots_2_5 : _zz_pipeline_groups_3_b_slots_2_6);
  assign _zz_pipeline_groups_3_b_slots_2_3 = {4'd0, _zz_pipeline_groups_3_b_slots_2_4};
  assign _zz_pipeline_groups_3_b_slots_2_5 = {3'd0, _zz_pipeline_groups_3_b_slots_2_2};
  assign _zz_pipeline_groups_3_b_slots_2_6 = ((4'b0010 | _zz_pipeline_groups_3_b_slots_2_7) <<< _zz_pipeline_groups_3_b_slots_2_8);
  assign _zz_pipeline_groups_3_b_slots_2_7 = {3'd0, _zz_pipeline_groups_3_b_slots_2_2};
  assign _zz_pipeline_groups_3_b_slots_2_8 = (_zz_pipeline_groups_3_b_slots_2_1 - 2'b01);
  assign _zz_C_3 = pipeline_groups_3_fourth_pipe[7 : 0];
  assign _zz_pipeline_pair_left = {{1{pipeline_groups_0_sum[10]}}, pipeline_groups_0_sum};
  assign _zz_pipeline_pair_left_1 = {{1{pipeline_groups_1_sum[10]}}, pipeline_groups_1_sum};
  assign _zz_pipeline_pair_right = {{1{pipeline_groups_2_sum[10]}}, pipeline_groups_2_sum};
  assign _zz_pipeline_pair_right_1 = {{1{pipeline_groups_3_sum[10]}}, pipeline_groups_3_sum};
  assign _zz_pipeline_total = {{1{pipeline_pair_left[11]}}, pipeline_pair_left};
  assign _zz_pipeline_total_1 = {{1{pipeline_pair_right[11]}}, pipeline_pair_right};
  assign _zz_pipeline_scaling_scales_0_magnitude = {1'd0, pipeline_scaling_scales_0_fraction};
  assign _zz_pipeline_scaling_scales_0_magnitude_1 = {1'd0, pipeline_scaling_scales_0_fraction};
  assign _zz_pipeline_scaling_scales_0_shift = (pipeline_scaling_scales_0_exponent - 4'b0001);
  assign _zz_pipeline_scaling_scales_1_magnitude = {1'd0, pipeline_scaling_scales_1_fraction};
  assign _zz_pipeline_scaling_scales_1_magnitude_1 = {1'd0, pipeline_scaling_scales_1_fraction};
  assign _zz_pipeline_scaling_scales_1_shift = (pipeline_scaling_scales_1_exponent - 4'b0001);
  assign _zz_pipeline_scaling_h2 = {1'd0, pipeline_scaling_scales_0_h1};
  assign _zz_pipeline_scaling_h2_1 = {1'd0, pipeline_scaling_scales_1_h1};
  assign _zz_A_1 = ({15'd0,pipeline_scaling_m2} <<< pipeline_scaling_h2[3 : 0]);
  assign _zz_A = {11'd0, _zz_A_1};
  assign _zz_B = {{11{pipeline_total[12]}}, pipeline_total};
  DSP58 #(
    .DSP_MODE      ("INT8" ),
    .USE_SIMD      ("ONE58"),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .INMODEREG     (1      ),
    .PREG          (1      ),
    .CREG          (0      ),
    .CARRYINREG    (0      ),
    .MREG          (0      ),
    .OPMODEREG     (0      ),
    .CARRYINSELREG (0      ),
    .ALUMODEREG    (0      ),
    .ADREG         (0      ),
    .DREG          (0      )
  ) pipeline_groups_0_dsp (
    .CLK           (clk                               ), //i
    .A             (pipeline_groups_0_dsp_A[33:0]     ), //i
    .B             (pipeline_groups_0_dsp_B[23:0]     ), //i
    .C             (pipeline_groups_0_dsp_C[57:0]     ), //i
    .D             (27'h0                             ), //i
    .PCIN          (58'h0                             ), //i
    .P             (pipeline_groups_0_dsp_P[57:0]     ), //o
    .OPMODE        (9'h035                            ), //i
    .ALUMODE       (pipeline_groups_0_dsp_ALUMODE[3:0]), //i
    .INMODE        (5'h0                              ), //i
    .NEGATE        (pipeline_groups_0_dsp_NEGATE[2:0] ), //i
    .CARRYIN       (pipeline_groups_0_dsp_CARRYIN     ), //i
    .CARRYINSEL    (3'b000                            ), //i
    .CARRYCASCIN   (1'b0                              ), //i
    .ACIN          (34'h0                             ), //i
    .BCIN          (24'h0                             ), //i
    .MULTSIGNIN    (1'b0                              ), //i
    .CEA1          (ce                                ), //i
    .CEA2          (ce                                ), //i
    .CEB1          (ce                                ), //i
    .CEB2          (ce                                ), //i
    .CEAD          (ce                                ), //i
    .CEALUMODE     (ce                                ), //i
    .CEC           (ce                                ), //i
    .CECARRYIN     (ce                                ), //i
    .CECTRL        (ce                                ), //i
    .CED           (ce                                ), //i
    .CEINMODE      (ce                                ), //i
    .CEM           (ce                                ), //i
    .CEP           (ce                                ), //i
    .RSTA          (rst                               ), //i
    .RSTB          (rst                               ), //i
    .RSTC          (rst                               ), //i
    .RSTD          (rst                               ), //i
    .RSTM          (rst                               ), //i
    .RSTP          (rst                               ), //i
    .RSTCTRL       (rst                               ), //i
    .RSTALUMODE    (rst                               ), //i
    .RSTINMODE     (rst                               ), //i
    .RSTALLCARRYIN (rst                               ), //i
    .ASYNC_RST     (1'b0                              )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT8" ),
    .USE_SIMD      ("ONE58"),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .INMODEREG     (1      ),
    .PREG          (1      ),
    .CREG          (0      ),
    .CARRYINREG    (0      ),
    .MREG          (0      ),
    .OPMODEREG     (0      ),
    .CARRYINSELREG (0      ),
    .ALUMODEREG    (0      ),
    .ADREG         (0      ),
    .DREG          (0      )
  ) pipeline_groups_1_dsp (
    .CLK           (clk                               ), //i
    .A             (pipeline_groups_1_dsp_A[33:0]     ), //i
    .B             (pipeline_groups_1_dsp_B[23:0]     ), //i
    .C             (pipeline_groups_1_dsp_C[57:0]     ), //i
    .D             (27'h0                             ), //i
    .PCIN          (58'h0                             ), //i
    .P             (pipeline_groups_1_dsp_P[57:0]     ), //o
    .OPMODE        (9'h035                            ), //i
    .ALUMODE       (pipeline_groups_1_dsp_ALUMODE[3:0]), //i
    .INMODE        (5'h0                              ), //i
    .NEGATE        (pipeline_groups_1_dsp_NEGATE[2:0] ), //i
    .CARRYIN       (pipeline_groups_1_dsp_CARRYIN     ), //i
    .CARRYINSEL    (3'b000                            ), //i
    .CARRYCASCIN   (1'b0                              ), //i
    .ACIN          (34'h0                             ), //i
    .BCIN          (24'h0                             ), //i
    .MULTSIGNIN    (1'b0                              ), //i
    .CEA1          (ce                                ), //i
    .CEA2          (ce                                ), //i
    .CEB1          (ce                                ), //i
    .CEB2          (ce                                ), //i
    .CEAD          (ce                                ), //i
    .CEALUMODE     (ce                                ), //i
    .CEC           (ce                                ), //i
    .CECARRYIN     (ce                                ), //i
    .CECTRL        (ce                                ), //i
    .CED           (ce                                ), //i
    .CEINMODE      (ce                                ), //i
    .CEM           (ce                                ), //i
    .CEP           (ce                                ), //i
    .RSTA          (rst                               ), //i
    .RSTB          (rst                               ), //i
    .RSTC          (rst                               ), //i
    .RSTD          (rst                               ), //i
    .RSTM          (rst                               ), //i
    .RSTP          (rst                               ), //i
    .RSTCTRL       (rst                               ), //i
    .RSTALUMODE    (rst                               ), //i
    .RSTINMODE     (rst                               ), //i
    .RSTALLCARRYIN (rst                               ), //i
    .ASYNC_RST     (1'b0                              )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT8" ),
    .USE_SIMD      ("ONE58"),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .INMODEREG     (1      ),
    .PREG          (1      ),
    .CREG          (0      ),
    .CARRYINREG    (0      ),
    .MREG          (0      ),
    .OPMODEREG     (0      ),
    .CARRYINSELREG (0      ),
    .ALUMODEREG    (0      ),
    .ADREG         (0      ),
    .DREG          (0      )
  ) pipeline_groups_2_dsp (
    .CLK           (clk                               ), //i
    .A             (pipeline_groups_2_dsp_A[33:0]     ), //i
    .B             (pipeline_groups_2_dsp_B[23:0]     ), //i
    .C             (pipeline_groups_2_dsp_C[57:0]     ), //i
    .D             (27'h0                             ), //i
    .PCIN          (58'h0                             ), //i
    .P             (pipeline_groups_2_dsp_P[57:0]     ), //o
    .OPMODE        (9'h035                            ), //i
    .ALUMODE       (pipeline_groups_2_dsp_ALUMODE[3:0]), //i
    .INMODE        (5'h0                              ), //i
    .NEGATE        (pipeline_groups_2_dsp_NEGATE[2:0] ), //i
    .CARRYIN       (pipeline_groups_2_dsp_CARRYIN     ), //i
    .CARRYINSEL    (3'b000                            ), //i
    .CARRYCASCIN   (1'b0                              ), //i
    .ACIN          (34'h0                             ), //i
    .BCIN          (24'h0                             ), //i
    .MULTSIGNIN    (1'b0                              ), //i
    .CEA1          (ce                                ), //i
    .CEA2          (ce                                ), //i
    .CEB1          (ce                                ), //i
    .CEB2          (ce                                ), //i
    .CEAD          (ce                                ), //i
    .CEALUMODE     (ce                                ), //i
    .CEC           (ce                                ), //i
    .CECARRYIN     (ce                                ), //i
    .CECTRL        (ce                                ), //i
    .CED           (ce                                ), //i
    .CEINMODE      (ce                                ), //i
    .CEM           (ce                                ), //i
    .CEP           (ce                                ), //i
    .RSTA          (rst                               ), //i
    .RSTB          (rst                               ), //i
    .RSTC          (rst                               ), //i
    .RSTD          (rst                               ), //i
    .RSTM          (rst                               ), //i
    .RSTP          (rst                               ), //i
    .RSTCTRL       (rst                               ), //i
    .RSTALUMODE    (rst                               ), //i
    .RSTINMODE     (rst                               ), //i
    .RSTALLCARRYIN (rst                               ), //i
    .ASYNC_RST     (1'b0                              )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT8" ),
    .USE_SIMD      ("ONE58"),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .INMODEREG     (1      ),
    .PREG          (1      ),
    .CREG          (0      ),
    .CARRYINREG    (0      ),
    .MREG          (0      ),
    .OPMODEREG     (0      ),
    .CARRYINSELREG (0      ),
    .ALUMODEREG    (0      ),
    .ADREG         (0      ),
    .DREG          (0      )
  ) pipeline_groups_3_dsp (
    .CLK           (clk                               ), //i
    .A             (pipeline_groups_3_dsp_A[33:0]     ), //i
    .B             (pipeline_groups_3_dsp_B[23:0]     ), //i
    .C             (pipeline_groups_3_dsp_C[57:0]     ), //i
    .D             (27'h0                             ), //i
    .PCIN          (58'h0                             ), //i
    .P             (pipeline_groups_3_dsp_P[57:0]     ), //o
    .OPMODE        (9'h035                            ), //i
    .ALUMODE       (pipeline_groups_3_dsp_ALUMODE[3:0]), //i
    .INMODE        (5'h0                              ), //i
    .NEGATE        (pipeline_groups_3_dsp_NEGATE[2:0] ), //i
    .CARRYIN       (pipeline_groups_3_dsp_CARRYIN     ), //i
    .CARRYINSEL    (3'b000                            ), //i
    .CARRYCASCIN   (1'b0                              ), //i
    .ACIN          (34'h0                             ), //i
    .BCIN          (24'h0                             ), //i
    .MULTSIGNIN    (1'b0                              ), //i
    .CEA1          (ce                                ), //i
    .CEA2          (ce                                ), //i
    .CEB1          (ce                                ), //i
    .CEB2          (ce                                ), //i
    .CEAD          (ce                                ), //i
    .CEALUMODE     (ce                                ), //i
    .CEC           (ce                                ), //i
    .CECARRYIN     (ce                                ), //i
    .CECTRL        (ce                                ), //i
    .CED           (ce                                ), //i
    .CEINMODE      (ce                                ), //i
    .CEM           (ce                                ), //i
    .CEP           (ce                                ), //i
    .RSTA          (rst                               ), //i
    .RSTB          (rst                               ), //i
    .RSTC          (rst                               ), //i
    .RSTD          (rst                               ), //i
    .RSTM          (rst                               ), //i
    .RSTP          (rst                               ), //i
    .RSTCTRL       (rst                               ), //i
    .RSTALUMODE    (rst                               ), //i
    .RSTINMODE     (rst                               ), //i
    .RSTALLCARRYIN (rst                               ), //i
    .ASYNC_RST     (1'b0                              )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("ONE58"),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .INMODEREG     (1      ),
    .PREG          (1      ),
    .CREG          (0      ),
    .CARRYINREG    (0      ),
    .MREG          (0      ),
    .OPMODEREG     (0      ),
    .CARRYINSELREG (0      ),
    .ALUMODEREG    (0      ),
    .ADREG         (0      ),
    .DREG          (0      )
  ) pipeline_scaling_scale_dsp (
    .CLK           (clk                                   ), //i
    .A             (pipeline_scaling_scale_dsp_A[33:0]    ), //i
    .B             (pipeline_scaling_scale_dsp_B[23:0]    ), //i
    .C             (58'h0                                 ), //i
    .D             (27'h0                                 ), //i
    .PCIN          (58'h0                                 ), //i
    .P             (pipeline_scaling_scale_dsp_P[57:0]    ), //o
    .OPMODE        (9'h005                                ), //i
    .ALUMODE       (4'b0000                               ), //i
    .INMODE        (5'h0                                  ), //i
    .NEGATE        (pipeline_scaling_scale_dsp_NEGATE[2:0]), //i
    .CARRYIN       (1'b0                                  ), //i
    .CARRYINSEL    (3'b000                                ), //i
    .CARRYCASCIN   (1'b0                                  ), //i
    .ACIN          (34'h0                                 ), //i
    .BCIN          (24'h0                                 ), //i
    .MULTSIGNIN    (1'b0                                  ), //i
    .CEA1          (ce                                    ), //i
    .CEA2          (ce                                    ), //i
    .CEB1          (ce                                    ), //i
    .CEB2          (ce                                    ), //i
    .CEAD          (ce                                    ), //i
    .CEALUMODE     (ce                                    ), //i
    .CEC           (ce                                    ), //i
    .CECARRYIN     (ce                                    ), //i
    .CECTRL        (ce                                    ), //i
    .CED           (ce                                    ), //i
    .CEINMODE      (ce                                    ), //i
    .CEM           (ce                                    ), //i
    .CEP           (ce                                    ), //i
    .RSTA          (rst                                   ), //i
    .RSTB          (rst                                   ), //i
    .RSTC          (rst                                   ), //i
    .RSTD          (rst                                   ), //i
    .RSTM          (rst                                   ), //i
    .RSTP          (rst                                   ), //i
    .RSTCTRL       (rst                                   ), //i
    .RSTALUMODE    (rst                                   ), //i
    .RSTINMODE     (rst                                   ), //i
    .RSTALLCARRYIN (rst                                   ), //i
    .ASYNC_RST     (1'b0                                  )  //i
  );
  assign pipeline_groups_0_a = in_data[15 : 0];
  assign pipeline_groups_0_b = in_data[79 : 64];
  assign _zz_pipeline_groups_0_a_slots_0 = pipeline_groups_0_a[2 : 0];
  assign _zz_pipeline_groups_0_a_slots_0_1 = _zz_pipeline_groups_0_a_slots_0[2 : 1];
  assign _zz_pipeline_groups_0_a_slots_0_2 = _zz_pipeline_groups_0_a_slots_0[0];
  assign pipeline_groups_0_a_slots_0 = _zz_pipeline_groups_0_a_slots_0_3;
  assign _zz_pipeline_groups_0_a_slots_1 = pipeline_groups_0_a[6 : 4];
  assign _zz_pipeline_groups_0_a_slots_1_1 = _zz_pipeline_groups_0_a_slots_1[2 : 1];
  assign _zz_pipeline_groups_0_a_slots_1_2 = _zz_pipeline_groups_0_a_slots_1[0];
  assign pipeline_groups_0_a_slots_1 = _zz_pipeline_groups_0_a_slots_1_3;
  assign _zz_pipeline_groups_0_a_slots_2 = pipeline_groups_0_a[10 : 8];
  assign _zz_pipeline_groups_0_a_slots_2_1 = _zz_pipeline_groups_0_a_slots_2[2 : 1];
  assign _zz_pipeline_groups_0_a_slots_2_2 = _zz_pipeline_groups_0_a_slots_2[0];
  assign pipeline_groups_0_a_slots_2 = _zz_pipeline_groups_0_a_slots_2_3;
  assign _zz_pipeline_groups_0_b_slots_0 = pipeline_groups_0_b[2 : 0];
  assign _zz_pipeline_groups_0_b_slots_0_1 = _zz_pipeline_groups_0_b_slots_0[2 : 1];
  assign _zz_pipeline_groups_0_b_slots_0_2 = _zz_pipeline_groups_0_b_slots_0[0];
  assign pipeline_groups_0_b_slots_0 = _zz_pipeline_groups_0_b_slots_0_3;
  assign _zz_pipeline_groups_0_b_slots_1 = pipeline_groups_0_b[6 : 4];
  assign _zz_pipeline_groups_0_b_slots_1_1 = _zz_pipeline_groups_0_b_slots_1[2 : 1];
  assign _zz_pipeline_groups_0_b_slots_1_2 = _zz_pipeline_groups_0_b_slots_1[0];
  assign pipeline_groups_0_b_slots_1 = _zz_pipeline_groups_0_b_slots_1_3;
  assign _zz_pipeline_groups_0_b_slots_2 = pipeline_groups_0_b[10 : 8];
  assign _zz_pipeline_groups_0_b_slots_2_1 = _zz_pipeline_groups_0_b_slots_2[2 : 1];
  assign _zz_pipeline_groups_0_b_slots_2_2 = _zz_pipeline_groups_0_b_slots_2[0];
  assign pipeline_groups_0_b_slots_2 = _zz_pipeline_groups_0_b_slots_2_3;
  always @(*) begin
    pipeline_groups_0_magnitude = 8'h0;
    case(switch_Dot16_l24)
      6'h09 : begin
        pipeline_groups_0_magnitude = 8'h01;
      end
      6'h0a, 6'h11 : begin
        pipeline_groups_0_magnitude = 8'h02;
      end
      6'h0b, 6'h19 : begin
        pipeline_groups_0_magnitude = 8'h03;
      end
      6'h0c, 6'h12, 6'h21 : begin
        pipeline_groups_0_magnitude = 8'h04;
      end
      6'h0d, 6'h13, 6'h1a, 6'h29 : begin
        pipeline_groups_0_magnitude = 8'h06;
      end
      6'h0e, 6'h14, 6'h22, 6'h31 : begin
        pipeline_groups_0_magnitude = 8'h08;
      end
      6'h1b : begin
        pipeline_groups_0_magnitude = 8'h09;
      end
      6'h0f, 6'h15, 6'h1c, 6'h23, 6'h2a, 6'h39 : begin
        pipeline_groups_0_magnitude = 8'h0c;
      end
      6'h16, 6'h24, 6'h32 : begin
        pipeline_groups_0_magnitude = 8'h10;
      end
      6'h1d, 6'h2b : begin
        pipeline_groups_0_magnitude = 8'h12;
      end
      6'h17, 6'h1e, 6'h25, 6'h2c, 6'h33, 6'h3a : begin
        pipeline_groups_0_magnitude = 8'h18;
      end
      6'h26, 6'h34 : begin
        pipeline_groups_0_magnitude = 8'h20;
      end
      6'h1f, 6'h2d, 6'h3b : begin
        pipeline_groups_0_magnitude = 8'h24;
      end
      6'h27, 6'h2e, 6'h35, 6'h3c : begin
        pipeline_groups_0_magnitude = 8'h30;
      end
      6'h36 : begin
        pipeline_groups_0_magnitude = 8'h40;
      end
      6'h2f, 6'h3d : begin
        pipeline_groups_0_magnitude = 8'h48;
      end
      6'h37, 6'h3e : begin
        pipeline_groups_0_magnitude = 8'h60;
      end
      6'h3f : begin
        pipeline_groups_0_magnitude = 8'h90;
      end
      default : begin
      end
    endcase
  end

  assign switch_Dot16_l24 = {pipeline_groups_0_a[14 : 12],pipeline_groups_0_b[14 : 12]};
  assign pipeline_groups_0_sign = (pipeline_groups_0_a[15] ^ pipeline_groups_0_b[15]);
  assign pipeline_groups_0_dsp_A = {{{7'h0,pipeline_groups_0_a_slots_2},pipeline_groups_0_a_slots_1},pipeline_groups_0_a_slots_0};
  assign pipeline_groups_0_dsp_B = {{pipeline_groups_0_b_slots_2,pipeline_groups_0_b_slots_1},pipeline_groups_0_b_slots_0};
  assign pipeline_groups_0_dsp_NEGATE = {{(pipeline_groups_0_a[11] ^ pipeline_groups_0_b[11]),(pipeline_groups_0_a[7] ^ pipeline_groups_0_b[7])},(pipeline_groups_0_a[3] ^ pipeline_groups_0_b[3])};
  assign pipeline_groups_0_dsp_C = {50'd0, _zz_C};
  assign pipeline_groups_0_dsp_ALUMODE = {3'b000,pipeline_groups_0_fourth_pipe[8]};
  assign pipeline_groups_0_dsp_CARRYIN = pipeline_groups_0_fourth_pipe[8];
  assign pipeline_groups_0_sum = pipeline_groups_0_dsp_P[10 : 0];
  assign pipeline_groups_1_a = in_data[31 : 16];
  assign pipeline_groups_1_b = in_data[95 : 80];
  assign _zz_pipeline_groups_1_a_slots_0 = pipeline_groups_1_a[2 : 0];
  assign _zz_pipeline_groups_1_a_slots_0_1 = _zz_pipeline_groups_1_a_slots_0[2 : 1];
  assign _zz_pipeline_groups_1_a_slots_0_2 = _zz_pipeline_groups_1_a_slots_0[0];
  assign pipeline_groups_1_a_slots_0 = _zz_pipeline_groups_1_a_slots_0_3;
  assign _zz_pipeline_groups_1_a_slots_1 = pipeline_groups_1_a[6 : 4];
  assign _zz_pipeline_groups_1_a_slots_1_1 = _zz_pipeline_groups_1_a_slots_1[2 : 1];
  assign _zz_pipeline_groups_1_a_slots_1_2 = _zz_pipeline_groups_1_a_slots_1[0];
  assign pipeline_groups_1_a_slots_1 = _zz_pipeline_groups_1_a_slots_1_3;
  assign _zz_pipeline_groups_1_a_slots_2 = pipeline_groups_1_a[10 : 8];
  assign _zz_pipeline_groups_1_a_slots_2_1 = _zz_pipeline_groups_1_a_slots_2[2 : 1];
  assign _zz_pipeline_groups_1_a_slots_2_2 = _zz_pipeline_groups_1_a_slots_2[0];
  assign pipeline_groups_1_a_slots_2 = _zz_pipeline_groups_1_a_slots_2_3;
  assign _zz_pipeline_groups_1_b_slots_0 = pipeline_groups_1_b[2 : 0];
  assign _zz_pipeline_groups_1_b_slots_0_1 = _zz_pipeline_groups_1_b_slots_0[2 : 1];
  assign _zz_pipeline_groups_1_b_slots_0_2 = _zz_pipeline_groups_1_b_slots_0[0];
  assign pipeline_groups_1_b_slots_0 = _zz_pipeline_groups_1_b_slots_0_3;
  assign _zz_pipeline_groups_1_b_slots_1 = pipeline_groups_1_b[6 : 4];
  assign _zz_pipeline_groups_1_b_slots_1_1 = _zz_pipeline_groups_1_b_slots_1[2 : 1];
  assign _zz_pipeline_groups_1_b_slots_1_2 = _zz_pipeline_groups_1_b_slots_1[0];
  assign pipeline_groups_1_b_slots_1 = _zz_pipeline_groups_1_b_slots_1_3;
  assign _zz_pipeline_groups_1_b_slots_2 = pipeline_groups_1_b[10 : 8];
  assign _zz_pipeline_groups_1_b_slots_2_1 = _zz_pipeline_groups_1_b_slots_2[2 : 1];
  assign _zz_pipeline_groups_1_b_slots_2_2 = _zz_pipeline_groups_1_b_slots_2[0];
  assign pipeline_groups_1_b_slots_2 = _zz_pipeline_groups_1_b_slots_2_3;
  always @(*) begin
    pipeline_groups_1_magnitude = 8'h0;
    case(switch_Dot16_l24_1)
      6'h09 : begin
        pipeline_groups_1_magnitude = 8'h01;
      end
      6'h0a, 6'h11 : begin
        pipeline_groups_1_magnitude = 8'h02;
      end
      6'h0b, 6'h19 : begin
        pipeline_groups_1_magnitude = 8'h03;
      end
      6'h0c, 6'h12, 6'h21 : begin
        pipeline_groups_1_magnitude = 8'h04;
      end
      6'h0d, 6'h13, 6'h1a, 6'h29 : begin
        pipeline_groups_1_magnitude = 8'h06;
      end
      6'h0e, 6'h14, 6'h22, 6'h31 : begin
        pipeline_groups_1_magnitude = 8'h08;
      end
      6'h1b : begin
        pipeline_groups_1_magnitude = 8'h09;
      end
      6'h0f, 6'h15, 6'h1c, 6'h23, 6'h2a, 6'h39 : begin
        pipeline_groups_1_magnitude = 8'h0c;
      end
      6'h16, 6'h24, 6'h32 : begin
        pipeline_groups_1_magnitude = 8'h10;
      end
      6'h1d, 6'h2b : begin
        pipeline_groups_1_magnitude = 8'h12;
      end
      6'h17, 6'h1e, 6'h25, 6'h2c, 6'h33, 6'h3a : begin
        pipeline_groups_1_magnitude = 8'h18;
      end
      6'h26, 6'h34 : begin
        pipeline_groups_1_magnitude = 8'h20;
      end
      6'h1f, 6'h2d, 6'h3b : begin
        pipeline_groups_1_magnitude = 8'h24;
      end
      6'h27, 6'h2e, 6'h35, 6'h3c : begin
        pipeline_groups_1_magnitude = 8'h30;
      end
      6'h36 : begin
        pipeline_groups_1_magnitude = 8'h40;
      end
      6'h2f, 6'h3d : begin
        pipeline_groups_1_magnitude = 8'h48;
      end
      6'h37, 6'h3e : begin
        pipeline_groups_1_magnitude = 8'h60;
      end
      6'h3f : begin
        pipeline_groups_1_magnitude = 8'h90;
      end
      default : begin
      end
    endcase
  end

  assign switch_Dot16_l24_1 = {pipeline_groups_1_a[14 : 12],pipeline_groups_1_b[14 : 12]};
  assign pipeline_groups_1_sign = (pipeline_groups_1_a[15] ^ pipeline_groups_1_b[15]);
  assign pipeline_groups_1_dsp_A = {{{7'h0,pipeline_groups_1_a_slots_2},pipeline_groups_1_a_slots_1},pipeline_groups_1_a_slots_0};
  assign pipeline_groups_1_dsp_B = {{pipeline_groups_1_b_slots_2,pipeline_groups_1_b_slots_1},pipeline_groups_1_b_slots_0};
  assign pipeline_groups_1_dsp_NEGATE = {{(pipeline_groups_1_a[11] ^ pipeline_groups_1_b[11]),(pipeline_groups_1_a[7] ^ pipeline_groups_1_b[7])},(pipeline_groups_1_a[3] ^ pipeline_groups_1_b[3])};
  assign pipeline_groups_1_dsp_C = {50'd0, _zz_C_1};
  assign pipeline_groups_1_dsp_ALUMODE = {3'b000,pipeline_groups_1_fourth_pipe[8]};
  assign pipeline_groups_1_dsp_CARRYIN = pipeline_groups_1_fourth_pipe[8];
  assign pipeline_groups_1_sum = pipeline_groups_1_dsp_P[10 : 0];
  assign pipeline_groups_2_a = in_data[47 : 32];
  assign pipeline_groups_2_b = in_data[111 : 96];
  assign _zz_pipeline_groups_2_a_slots_0 = pipeline_groups_2_a[2 : 0];
  assign _zz_pipeline_groups_2_a_slots_0_1 = _zz_pipeline_groups_2_a_slots_0[2 : 1];
  assign _zz_pipeline_groups_2_a_slots_0_2 = _zz_pipeline_groups_2_a_slots_0[0];
  assign pipeline_groups_2_a_slots_0 = _zz_pipeline_groups_2_a_slots_0_3;
  assign _zz_pipeline_groups_2_a_slots_1 = pipeline_groups_2_a[6 : 4];
  assign _zz_pipeline_groups_2_a_slots_1_1 = _zz_pipeline_groups_2_a_slots_1[2 : 1];
  assign _zz_pipeline_groups_2_a_slots_1_2 = _zz_pipeline_groups_2_a_slots_1[0];
  assign pipeline_groups_2_a_slots_1 = _zz_pipeline_groups_2_a_slots_1_3;
  assign _zz_pipeline_groups_2_a_slots_2 = pipeline_groups_2_a[10 : 8];
  assign _zz_pipeline_groups_2_a_slots_2_1 = _zz_pipeline_groups_2_a_slots_2[2 : 1];
  assign _zz_pipeline_groups_2_a_slots_2_2 = _zz_pipeline_groups_2_a_slots_2[0];
  assign pipeline_groups_2_a_slots_2 = _zz_pipeline_groups_2_a_slots_2_3;
  assign _zz_pipeline_groups_2_b_slots_0 = pipeline_groups_2_b[2 : 0];
  assign _zz_pipeline_groups_2_b_slots_0_1 = _zz_pipeline_groups_2_b_slots_0[2 : 1];
  assign _zz_pipeline_groups_2_b_slots_0_2 = _zz_pipeline_groups_2_b_slots_0[0];
  assign pipeline_groups_2_b_slots_0 = _zz_pipeline_groups_2_b_slots_0_3;
  assign _zz_pipeline_groups_2_b_slots_1 = pipeline_groups_2_b[6 : 4];
  assign _zz_pipeline_groups_2_b_slots_1_1 = _zz_pipeline_groups_2_b_slots_1[2 : 1];
  assign _zz_pipeline_groups_2_b_slots_1_2 = _zz_pipeline_groups_2_b_slots_1[0];
  assign pipeline_groups_2_b_slots_1 = _zz_pipeline_groups_2_b_slots_1_3;
  assign _zz_pipeline_groups_2_b_slots_2 = pipeline_groups_2_b[10 : 8];
  assign _zz_pipeline_groups_2_b_slots_2_1 = _zz_pipeline_groups_2_b_slots_2[2 : 1];
  assign _zz_pipeline_groups_2_b_slots_2_2 = _zz_pipeline_groups_2_b_slots_2[0];
  assign pipeline_groups_2_b_slots_2 = _zz_pipeline_groups_2_b_slots_2_3;
  always @(*) begin
    pipeline_groups_2_magnitude = 8'h0;
    case(switch_Dot16_l24_2)
      6'h09 : begin
        pipeline_groups_2_magnitude = 8'h01;
      end
      6'h0a, 6'h11 : begin
        pipeline_groups_2_magnitude = 8'h02;
      end
      6'h0b, 6'h19 : begin
        pipeline_groups_2_magnitude = 8'h03;
      end
      6'h0c, 6'h12, 6'h21 : begin
        pipeline_groups_2_magnitude = 8'h04;
      end
      6'h0d, 6'h13, 6'h1a, 6'h29 : begin
        pipeline_groups_2_magnitude = 8'h06;
      end
      6'h0e, 6'h14, 6'h22, 6'h31 : begin
        pipeline_groups_2_magnitude = 8'h08;
      end
      6'h1b : begin
        pipeline_groups_2_magnitude = 8'h09;
      end
      6'h0f, 6'h15, 6'h1c, 6'h23, 6'h2a, 6'h39 : begin
        pipeline_groups_2_magnitude = 8'h0c;
      end
      6'h16, 6'h24, 6'h32 : begin
        pipeline_groups_2_magnitude = 8'h10;
      end
      6'h1d, 6'h2b : begin
        pipeline_groups_2_magnitude = 8'h12;
      end
      6'h17, 6'h1e, 6'h25, 6'h2c, 6'h33, 6'h3a : begin
        pipeline_groups_2_magnitude = 8'h18;
      end
      6'h26, 6'h34 : begin
        pipeline_groups_2_magnitude = 8'h20;
      end
      6'h1f, 6'h2d, 6'h3b : begin
        pipeline_groups_2_magnitude = 8'h24;
      end
      6'h27, 6'h2e, 6'h35, 6'h3c : begin
        pipeline_groups_2_magnitude = 8'h30;
      end
      6'h36 : begin
        pipeline_groups_2_magnitude = 8'h40;
      end
      6'h2f, 6'h3d : begin
        pipeline_groups_2_magnitude = 8'h48;
      end
      6'h37, 6'h3e : begin
        pipeline_groups_2_magnitude = 8'h60;
      end
      6'h3f : begin
        pipeline_groups_2_magnitude = 8'h90;
      end
      default : begin
      end
    endcase
  end

  assign switch_Dot16_l24_2 = {pipeline_groups_2_a[14 : 12],pipeline_groups_2_b[14 : 12]};
  assign pipeline_groups_2_sign = (pipeline_groups_2_a[15] ^ pipeline_groups_2_b[15]);
  assign pipeline_groups_2_dsp_A = {{{7'h0,pipeline_groups_2_a_slots_2},pipeline_groups_2_a_slots_1},pipeline_groups_2_a_slots_0};
  assign pipeline_groups_2_dsp_B = {{pipeline_groups_2_b_slots_2,pipeline_groups_2_b_slots_1},pipeline_groups_2_b_slots_0};
  assign pipeline_groups_2_dsp_NEGATE = {{(pipeline_groups_2_a[11] ^ pipeline_groups_2_b[11]),(pipeline_groups_2_a[7] ^ pipeline_groups_2_b[7])},(pipeline_groups_2_a[3] ^ pipeline_groups_2_b[3])};
  assign pipeline_groups_2_dsp_C = {50'd0, _zz_C_2};
  assign pipeline_groups_2_dsp_ALUMODE = {3'b000,pipeline_groups_2_fourth_pipe[8]};
  assign pipeline_groups_2_dsp_CARRYIN = pipeline_groups_2_fourth_pipe[8];
  assign pipeline_groups_2_sum = pipeline_groups_2_dsp_P[10 : 0];
  assign pipeline_groups_3_a = in_data[63 : 48];
  assign pipeline_groups_3_b = in_data[127 : 112];
  assign _zz_pipeline_groups_3_a_slots_0 = pipeline_groups_3_a[2 : 0];
  assign _zz_pipeline_groups_3_a_slots_0_1 = _zz_pipeline_groups_3_a_slots_0[2 : 1];
  assign _zz_pipeline_groups_3_a_slots_0_2 = _zz_pipeline_groups_3_a_slots_0[0];
  assign pipeline_groups_3_a_slots_0 = _zz_pipeline_groups_3_a_slots_0_3;
  assign _zz_pipeline_groups_3_a_slots_1 = pipeline_groups_3_a[6 : 4];
  assign _zz_pipeline_groups_3_a_slots_1_1 = _zz_pipeline_groups_3_a_slots_1[2 : 1];
  assign _zz_pipeline_groups_3_a_slots_1_2 = _zz_pipeline_groups_3_a_slots_1[0];
  assign pipeline_groups_3_a_slots_1 = _zz_pipeline_groups_3_a_slots_1_3;
  assign _zz_pipeline_groups_3_a_slots_2 = pipeline_groups_3_a[10 : 8];
  assign _zz_pipeline_groups_3_a_slots_2_1 = _zz_pipeline_groups_3_a_slots_2[2 : 1];
  assign _zz_pipeline_groups_3_a_slots_2_2 = _zz_pipeline_groups_3_a_slots_2[0];
  assign pipeline_groups_3_a_slots_2 = _zz_pipeline_groups_3_a_slots_2_3;
  assign _zz_pipeline_groups_3_b_slots_0 = pipeline_groups_3_b[2 : 0];
  assign _zz_pipeline_groups_3_b_slots_0_1 = _zz_pipeline_groups_3_b_slots_0[2 : 1];
  assign _zz_pipeline_groups_3_b_slots_0_2 = _zz_pipeline_groups_3_b_slots_0[0];
  assign pipeline_groups_3_b_slots_0 = _zz_pipeline_groups_3_b_slots_0_3;
  assign _zz_pipeline_groups_3_b_slots_1 = pipeline_groups_3_b[6 : 4];
  assign _zz_pipeline_groups_3_b_slots_1_1 = _zz_pipeline_groups_3_b_slots_1[2 : 1];
  assign _zz_pipeline_groups_3_b_slots_1_2 = _zz_pipeline_groups_3_b_slots_1[0];
  assign pipeline_groups_3_b_slots_1 = _zz_pipeline_groups_3_b_slots_1_3;
  assign _zz_pipeline_groups_3_b_slots_2 = pipeline_groups_3_b[10 : 8];
  assign _zz_pipeline_groups_3_b_slots_2_1 = _zz_pipeline_groups_3_b_slots_2[2 : 1];
  assign _zz_pipeline_groups_3_b_slots_2_2 = _zz_pipeline_groups_3_b_slots_2[0];
  assign pipeline_groups_3_b_slots_2 = _zz_pipeline_groups_3_b_slots_2_3;
  always @(*) begin
    pipeline_groups_3_magnitude = 8'h0;
    case(switch_Dot16_l24_3)
      6'h09 : begin
        pipeline_groups_3_magnitude = 8'h01;
      end
      6'h0a, 6'h11 : begin
        pipeline_groups_3_magnitude = 8'h02;
      end
      6'h0b, 6'h19 : begin
        pipeline_groups_3_magnitude = 8'h03;
      end
      6'h0c, 6'h12, 6'h21 : begin
        pipeline_groups_3_magnitude = 8'h04;
      end
      6'h0d, 6'h13, 6'h1a, 6'h29 : begin
        pipeline_groups_3_magnitude = 8'h06;
      end
      6'h0e, 6'h14, 6'h22, 6'h31 : begin
        pipeline_groups_3_magnitude = 8'h08;
      end
      6'h1b : begin
        pipeline_groups_3_magnitude = 8'h09;
      end
      6'h0f, 6'h15, 6'h1c, 6'h23, 6'h2a, 6'h39 : begin
        pipeline_groups_3_magnitude = 8'h0c;
      end
      6'h16, 6'h24, 6'h32 : begin
        pipeline_groups_3_magnitude = 8'h10;
      end
      6'h1d, 6'h2b : begin
        pipeline_groups_3_magnitude = 8'h12;
      end
      6'h17, 6'h1e, 6'h25, 6'h2c, 6'h33, 6'h3a : begin
        pipeline_groups_3_magnitude = 8'h18;
      end
      6'h26, 6'h34 : begin
        pipeline_groups_3_magnitude = 8'h20;
      end
      6'h1f, 6'h2d, 6'h3b : begin
        pipeline_groups_3_magnitude = 8'h24;
      end
      6'h27, 6'h2e, 6'h35, 6'h3c : begin
        pipeline_groups_3_magnitude = 8'h30;
      end
      6'h36 : begin
        pipeline_groups_3_magnitude = 8'h40;
      end
      6'h2f, 6'h3d : begin
        pipeline_groups_3_magnitude = 8'h48;
      end
      6'h37, 6'h3e : begin
        pipeline_groups_3_magnitude = 8'h60;
      end
      6'h3f : begin
        pipeline_groups_3_magnitude = 8'h90;
      end
      default : begin
      end
    endcase
  end

  assign switch_Dot16_l24_3 = {pipeline_groups_3_a[14 : 12],pipeline_groups_3_b[14 : 12]};
  assign pipeline_groups_3_sign = (pipeline_groups_3_a[15] ^ pipeline_groups_3_b[15]);
  assign pipeline_groups_3_dsp_A = {{{7'h0,pipeline_groups_3_a_slots_2},pipeline_groups_3_a_slots_1},pipeline_groups_3_a_slots_0};
  assign pipeline_groups_3_dsp_B = {{pipeline_groups_3_b_slots_2,pipeline_groups_3_b_slots_1},pipeline_groups_3_b_slots_0};
  assign pipeline_groups_3_dsp_NEGATE = {{(pipeline_groups_3_a[11] ^ pipeline_groups_3_b[11]),(pipeline_groups_3_a[7] ^ pipeline_groups_3_b[7])},(pipeline_groups_3_a[3] ^ pipeline_groups_3_b[3])};
  assign pipeline_groups_3_dsp_C = {50'd0, _zz_C_3};
  assign pipeline_groups_3_dsp_ALUMODE = {3'b000,pipeline_groups_3_fourth_pipe[8]};
  assign pipeline_groups_3_dsp_CARRYIN = pipeline_groups_3_fourth_pipe[8];
  assign pipeline_groups_3_sum = pipeline_groups_3_dsp_P[10 : 0];
  assign pipeline_pair_left = ($signed(_zz_pipeline_pair_left) + $signed(_zz_pipeline_pair_left_1));
  assign pipeline_pair_right = ($signed(_zz_pipeline_pair_right) + $signed(_zz_pipeline_pair_right_1));
  assign pipeline_total = ($signed(_zz_pipeline_total) + $signed(_zz_pipeline_total_1));
  assign pipeline_scaling_scales_0_code = in_data[135 : 128];
  assign pipeline_scaling_scales_0_exponent = pipeline_scaling_scales_0_code[6 : 3];
  assign pipeline_scaling_scales_0_fraction = pipeline_scaling_scales_0_code[2 : 0];
  assign pipeline_scaling_scales_0_invalid = (pipeline_scaling_scales_0_code[6 : 0] == 7'h7f);
  assign pipeline_scaling_scales_0_magnitude = (pipeline_scaling_scales_0_invalid ? 4'b0000 : ((pipeline_scaling_scales_0_exponent == 4'b0000) ? _zz_pipeline_scaling_scales_0_magnitude : (4'b1000 | _zz_pipeline_scaling_scales_0_magnitude_1)));
  assign pipeline_scaling_scales_0_shift = ((pipeline_scaling_scales_0_exponent == 4'b0000) ? 4'b0000 : _zz_pipeline_scaling_scales_0_shift);
  assign pipeline_scaling_scales_1_code = in_data[143 : 136];
  assign pipeline_scaling_scales_1_exponent = pipeline_scaling_scales_1_code[6 : 3];
  assign pipeline_scaling_scales_1_fraction = pipeline_scaling_scales_1_code[2 : 0];
  assign pipeline_scaling_scales_1_invalid = (pipeline_scaling_scales_1_code[6 : 0] == 7'h7f);
  assign pipeline_scaling_scales_1_magnitude = (pipeline_scaling_scales_1_invalid ? 4'b0000 : ((pipeline_scaling_scales_1_exponent == 4'b0000) ? _zz_pipeline_scaling_scales_1_magnitude : (4'b1000 | _zz_pipeline_scaling_scales_1_magnitude_1)));
  assign pipeline_scaling_scales_1_shift = ((pipeline_scaling_scales_1_exponent == 4'b0000) ? 4'b0000 : _zz_pipeline_scaling_scales_1_shift);
  assign pipeline_scaling_mantissa_product = (pipeline_scaling_scales_0_u1 * pipeline_scaling_scales_1_u1);
  assign pipeline_scaling_scale_dsp_A = _zz_A;
  assign pipeline_scaling_scale_dsp_B = _zz_B;
  assign pipeline_scaling_scale_dsp_NEGATE = {2'b00,pipeline_scaling_sign2};
  assign pipeline_scaling_p4 = pipeline_scaling_scale_dsp_P[47 : 0];
  assign out_data = _zz_out_data;
  assign out_invalid = _zz_out_invalid;
  assign out_valid = _zz_out_valid_2;
  always @(posedge clk) begin
    if(rst) begin
      pipeline_valid_pipe <= 2'b00;
      pipeline_groups_0_fourth_pipe <= 9'h0;
      pipeline_groups_1_fourth_pipe <= 9'h0;
      pipeline_groups_2_fourth_pipe <= 9'h0;
      pipeline_groups_3_fourth_pipe <= 9'h0;
      pipeline_scaling_scales_0_u1 <= 4'b0000;
      pipeline_scaling_scales_0_h1 <= 4'b0000;
      pipeline_scaling_scales_1_u1 <= 4'b0000;
      pipeline_scaling_scales_1_h1 <= 4'b0000;
      pipeline_scaling_sign1 <= 1'b0;
      pipeline_scaling_invalid1 <= 1'b0;
      pipeline_scaling_m2 <= 8'h0;
      pipeline_scaling_sign2 <= 1'b0;
      pipeline_scaling_h2 <= 5'h0;
      pipeline_scaling_invalid2 <= 1'b0;
      pipeline_scaling_coarse3 <= 1'b0;
      pipeline_scaling_invalid3 <= 1'b0;
      pipeline_scaling_coarse4 <= 1'b0;
      pipeline_scaling_invalid4 <= 1'b0;
      _zz_out_data <= 48'h0;
      _zz_out_invalid <= 1'b0;
      _zz_out_valid <= 1'b0;
      _zz_out_valid_1 <= 1'b0;
      _zz_out_valid_2 <= 1'b0;
    end else begin
      if(ce) begin
        pipeline_valid_pipe <= {pipeline_valid_pipe[0],in_valid};
      end
      if(ce) begin
        pipeline_groups_0_fourth_pipe <= {pipeline_groups_0_sign,pipeline_groups_0_magnitude};
      end
      if(ce) begin
        pipeline_groups_1_fourth_pipe <= {pipeline_groups_1_sign,pipeline_groups_1_magnitude};
      end
      if(ce) begin
        pipeline_groups_2_fourth_pipe <= {pipeline_groups_2_sign,pipeline_groups_2_magnitude};
      end
      if(ce) begin
        pipeline_groups_3_fourth_pipe <= {pipeline_groups_3_sign,pipeline_groups_3_magnitude};
      end
      if(ce) begin
        pipeline_scaling_scales_0_u1 <= pipeline_scaling_scales_0_magnitude;
      end
      if(ce) begin
        pipeline_scaling_scales_0_h1 <= pipeline_scaling_scales_0_shift;
      end
      if(ce) begin
        pipeline_scaling_scales_1_u1 <= pipeline_scaling_scales_1_magnitude;
      end
      if(ce) begin
        pipeline_scaling_scales_1_h1 <= pipeline_scaling_scales_1_shift;
      end
      if(ce) begin
        pipeline_scaling_sign1 <= (in_data[135] ^ in_data[143]);
      end
      if(ce) begin
        pipeline_scaling_invalid1 <= (pipeline_scaling_scales_0_invalid || pipeline_scaling_scales_1_invalid);
      end
      if(ce) begin
        pipeline_scaling_m2 <= pipeline_scaling_mantissa_product;
      end
      if(ce) begin
        pipeline_scaling_sign2 <= pipeline_scaling_sign1;
      end
      if(ce) begin
        pipeline_scaling_h2 <= (_zz_pipeline_scaling_h2 + _zz_pipeline_scaling_h2_1);
      end
      if(ce) begin
        pipeline_scaling_invalid2 <= pipeline_scaling_invalid1;
      end
      if(ce) begin
        pipeline_scaling_coarse3 <= pipeline_scaling_h2[4];
      end
      if(ce) begin
        pipeline_scaling_invalid3 <= pipeline_scaling_invalid2;
      end
      if(ce) begin
        pipeline_scaling_coarse4 <= pipeline_scaling_coarse3;
      end
      if(ce) begin
        pipeline_scaling_invalid4 <= pipeline_scaling_invalid3;
      end
      if(ce) begin
        _zz_out_data <= (pipeline_scaling_coarse4 ? {pipeline_scaling_p4[31 : 0],16'h0} : pipeline_scaling_p4);
      end
      if(ce) begin
        _zz_out_invalid <= pipeline_scaling_invalid4;
      end
      if(ce) begin
        _zz_out_valid <= pipeline_valid_pipe[1];
      end
      if(ce) begin
        _zz_out_valid_1 <= _zz_out_valid;
      end
      if(ce) begin
        _zz_out_valid_2 <= _zz_out_valid_1;
      end
    end
  end


endmodule
