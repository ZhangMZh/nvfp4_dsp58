// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : w1a16_binary_g256_core
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module w1a16_binary_g256_core (
  input  wire          clk,
  input  wire          rst,
  input  wire          ce,
  input  wire          in_valid,
  input  wire [511:0]  in_act,
  input  wire [511:0]  in_weight,
  output wire          out_valid,
  output wire [383:0]  out_data
);

  wire       [33:0]   dsp58Simd_A;
  wire       [23:0]   dsp58Simd_B;
  wire       [57:0]   dsp58Simd_C;
  wire       [33:0]   dsp58Simd_1_A;
  wire       [23:0]   dsp58Simd_1_B;
  wire       [57:0]   dsp58Simd_1_C;
  wire       [33:0]   dsp58Simd_2_A;
  wire       [23:0]   dsp58Simd_2_B;
  wire       [57:0]   dsp58Simd_2_C;
  wire       [33:0]   core_dsps_0_0_A;
  wire       [23:0]   core_dsps_0_0_B;
  wire       [57:0]   core_dsps_0_0_C;
  wire       [8:0]    core_dsps_0_0_OPMODE;
  wire       [33:0]   dsp58Simd_3_A;
  wire       [23:0]   dsp58Simd_3_B;
  wire       [57:0]   dsp58Simd_3_C;
  wire       [33:0]   dsp58Simd_4_A;
  wire       [23:0]   dsp58Simd_4_B;
  wire       [57:0]   dsp58Simd_4_C;
  wire       [33:0]   dsp58Simd_5_A;
  wire       [23:0]   dsp58Simd_5_B;
  wire       [57:0]   dsp58Simd_5_C;
  wire       [33:0]   core_dsps_0_1_A;
  wire       [23:0]   core_dsps_0_1_B;
  wire       [57:0]   core_dsps_0_1_C;
  wire       [8:0]    core_dsps_0_1_OPMODE;
  wire       [33:0]   dsp58Simd_6_A;
  wire       [23:0]   dsp58Simd_6_B;
  wire       [57:0]   dsp58Simd_6_C;
  wire       [33:0]   dsp58Simd_7_A;
  wire       [23:0]   dsp58Simd_7_B;
  wire       [57:0]   dsp58Simd_7_C;
  wire       [33:0]   dsp58Simd_8_A;
  wire       [23:0]   dsp58Simd_8_B;
  wire       [57:0]   dsp58Simd_8_C;
  wire       [33:0]   core_dsps_1_0_A;
  wire       [23:0]   core_dsps_1_0_B;
  wire       [57:0]   core_dsps_1_0_C;
  wire       [8:0]    core_dsps_1_0_OPMODE;
  wire       [33:0]   dsp58Simd_9_A;
  wire       [23:0]   dsp58Simd_9_B;
  wire       [57:0]   dsp58Simd_9_C;
  wire       [33:0]   dsp58Simd_10_A;
  wire       [23:0]   dsp58Simd_10_B;
  wire       [57:0]   dsp58Simd_10_C;
  wire       [33:0]   dsp58Simd_11_A;
  wire       [23:0]   dsp58Simd_11_B;
  wire       [57:0]   dsp58Simd_11_C;
  wire       [33:0]   core_dsps_1_1_A;
  wire       [23:0]   core_dsps_1_1_B;
  wire       [57:0]   core_dsps_1_1_C;
  wire       [8:0]    core_dsps_1_1_OPMODE;
  wire       [33:0]   dsp58Simd_12_A;
  wire       [23:0]   dsp58Simd_12_B;
  wire       [57:0]   dsp58Simd_12_C;
  wire       [33:0]   dsp58Simd_13_A;
  wire       [23:0]   dsp58Simd_13_B;
  wire       [57:0]   dsp58Simd_13_C;
  wire       [33:0]   dsp58Simd_14_A;
  wire       [23:0]   dsp58Simd_14_B;
  wire       [57:0]   dsp58Simd_14_C;
  wire       [33:0]   core_dsps_2_0_A;
  wire       [23:0]   core_dsps_2_0_B;
  wire       [57:0]   core_dsps_2_0_C;
  wire       [8:0]    core_dsps_2_0_OPMODE;
  wire       [33:0]   dsp58Simd_15_A;
  wire       [23:0]   dsp58Simd_15_B;
  wire       [57:0]   dsp58Simd_15_C;
  wire       [33:0]   dsp58Simd_16_A;
  wire       [23:0]   dsp58Simd_16_B;
  wire       [57:0]   dsp58Simd_16_C;
  wire       [33:0]   dsp58Simd_17_A;
  wire       [23:0]   dsp58Simd_17_B;
  wire       [57:0]   dsp58Simd_17_C;
  wire       [33:0]   core_dsps_2_1_A;
  wire       [23:0]   core_dsps_2_1_B;
  wire       [57:0]   core_dsps_2_1_C;
  wire       [8:0]    core_dsps_2_1_OPMODE;
  wire       [33:0]   dsp58Simd_18_A;
  wire       [23:0]   dsp58Simd_18_B;
  wire       [57:0]   dsp58Simd_18_C;
  wire       [33:0]   dsp58Simd_19_A;
  wire       [23:0]   dsp58Simd_19_B;
  wire       [57:0]   dsp58Simd_19_C;
  wire       [33:0]   dsp58Simd_20_A;
  wire       [23:0]   dsp58Simd_20_B;
  wire       [57:0]   dsp58Simd_20_C;
  wire       [33:0]   core_dsps_3_0_A;
  wire       [23:0]   core_dsps_3_0_B;
  wire       [57:0]   core_dsps_3_0_C;
  wire       [8:0]    core_dsps_3_0_OPMODE;
  wire       [33:0]   dsp58Simd_21_A;
  wire       [23:0]   dsp58Simd_21_B;
  wire       [57:0]   dsp58Simd_21_C;
  wire       [33:0]   dsp58Simd_22_A;
  wire       [23:0]   dsp58Simd_22_B;
  wire       [57:0]   dsp58Simd_22_C;
  wire       [33:0]   dsp58Simd_23_A;
  wire       [23:0]   dsp58Simd_23_B;
  wire       [57:0]   dsp58Simd_23_C;
  wire       [33:0]   core_dsps_3_1_A;
  wire       [23:0]   core_dsps_3_1_B;
  wire       [57:0]   core_dsps_3_1_C;
  wire       [8:0]    core_dsps_3_1_OPMODE;
  wire       [33:0]   dsp58Simd_24_A;
  wire       [23:0]   dsp58Simd_24_B;
  wire       [57:0]   dsp58Simd_24_C;
  wire       [33:0]   dsp58Simd_25_A;
  wire       [23:0]   dsp58Simd_25_B;
  wire       [57:0]   dsp58Simd_25_C;
  wire       [33:0]   dsp58Simd_26_A;
  wire       [23:0]   dsp58Simd_26_B;
  wire       [57:0]   dsp58Simd_26_C;
  wire       [33:0]   core_dsps_4_0_A;
  wire       [23:0]   core_dsps_4_0_B;
  wire       [57:0]   core_dsps_4_0_C;
  wire       [8:0]    core_dsps_4_0_OPMODE;
  wire       [33:0]   dsp58Simd_27_A;
  wire       [23:0]   dsp58Simd_27_B;
  wire       [57:0]   dsp58Simd_27_C;
  wire       [33:0]   dsp58Simd_28_A;
  wire       [23:0]   dsp58Simd_28_B;
  wire       [57:0]   dsp58Simd_28_C;
  wire       [33:0]   dsp58Simd_29_A;
  wire       [23:0]   dsp58Simd_29_B;
  wire       [57:0]   dsp58Simd_29_C;
  wire       [33:0]   core_dsps_4_1_A;
  wire       [23:0]   core_dsps_4_1_B;
  wire       [57:0]   core_dsps_4_1_C;
  wire       [8:0]    core_dsps_4_1_OPMODE;
  wire       [33:0]   dsp58Simd_30_A;
  wire       [23:0]   dsp58Simd_30_B;
  wire       [57:0]   dsp58Simd_30_C;
  wire       [33:0]   dsp58Simd_31_A;
  wire       [23:0]   dsp58Simd_31_B;
  wire       [57:0]   dsp58Simd_31_C;
  wire       [33:0]   dsp58Simd_32_A;
  wire       [23:0]   dsp58Simd_32_B;
  wire       [57:0]   dsp58Simd_32_C;
  wire       [33:0]   core_dsps_5_0_A;
  wire       [23:0]   core_dsps_5_0_B;
  wire       [57:0]   core_dsps_5_0_C;
  wire       [8:0]    core_dsps_5_0_OPMODE;
  wire       [33:0]   dsp58Simd_33_A;
  wire       [23:0]   dsp58Simd_33_B;
  wire       [57:0]   dsp58Simd_33_C;
  wire       [33:0]   dsp58Simd_34_A;
  wire       [23:0]   dsp58Simd_34_B;
  wire       [57:0]   dsp58Simd_34_C;
  wire       [33:0]   dsp58Simd_35_A;
  wire       [23:0]   dsp58Simd_35_B;
  wire       [57:0]   dsp58Simd_35_C;
  wire       [33:0]   core_dsps_5_1_A;
  wire       [23:0]   core_dsps_5_1_B;
  wire       [57:0]   core_dsps_5_1_C;
  wire       [8:0]    core_dsps_5_1_OPMODE;
  wire       [33:0]   dsp58Simd_36_A;
  wire       [23:0]   dsp58Simd_36_B;
  wire       [57:0]   dsp58Simd_36_C;
  wire       [33:0]   dsp58Simd_37_A;
  wire       [23:0]   dsp58Simd_37_B;
  wire       [57:0]   dsp58Simd_37_C;
  wire       [33:0]   dsp58Simd_38_A;
  wire       [23:0]   dsp58Simd_38_B;
  wire       [57:0]   dsp58Simd_38_C;
  wire       [33:0]   core_dsps_6_0_A;
  wire       [23:0]   core_dsps_6_0_B;
  wire       [57:0]   core_dsps_6_0_C;
  wire       [8:0]    core_dsps_6_0_OPMODE;
  wire       [33:0]   dsp58Simd_39_A;
  wire       [23:0]   dsp58Simd_39_B;
  wire       [57:0]   dsp58Simd_39_C;
  wire       [33:0]   dsp58Simd_40_A;
  wire       [23:0]   dsp58Simd_40_B;
  wire       [57:0]   dsp58Simd_40_C;
  wire       [33:0]   dsp58Simd_41_A;
  wire       [23:0]   dsp58Simd_41_B;
  wire       [57:0]   dsp58Simd_41_C;
  wire       [33:0]   core_dsps_6_1_A;
  wire       [23:0]   core_dsps_6_1_B;
  wire       [57:0]   core_dsps_6_1_C;
  wire       [8:0]    core_dsps_6_1_OPMODE;
  wire       [33:0]   dsp58Simd_42_A;
  wire       [23:0]   dsp58Simd_42_B;
  wire       [57:0]   dsp58Simd_42_C;
  wire       [33:0]   dsp58Simd_43_A;
  wire       [23:0]   dsp58Simd_43_B;
  wire       [57:0]   dsp58Simd_43_C;
  wire       [33:0]   dsp58Simd_44_A;
  wire       [23:0]   dsp58Simd_44_B;
  wire       [57:0]   dsp58Simd_44_C;
  wire       [33:0]   core_dsps_7_0_A;
  wire       [23:0]   core_dsps_7_0_B;
  wire       [57:0]   core_dsps_7_0_C;
  wire       [8:0]    core_dsps_7_0_OPMODE;
  wire       [33:0]   dsp58Simd_45_A;
  wire       [23:0]   dsp58Simd_45_B;
  wire       [57:0]   dsp58Simd_45_C;
  wire       [33:0]   dsp58Simd_46_A;
  wire       [23:0]   dsp58Simd_46_B;
  wire       [57:0]   dsp58Simd_46_C;
  wire       [33:0]   dsp58Simd_47_A;
  wire       [23:0]   dsp58Simd_47_B;
  wire       [57:0]   dsp58Simd_47_C;
  wire       [33:0]   core_dsps_7_1_A;
  wire       [23:0]   core_dsps_7_1_B;
  wire       [57:0]   core_dsps_7_1_C;
  wire       [8:0]    core_dsps_7_1_OPMODE;
  wire       [57:0]   dsp58Simd_P;
  wire       [57:0]   dsp58Simd_PCOUT;
  wire       [57:0]   dsp58Simd_1_P;
  wire       [57:0]   dsp58Simd_1_PCOUT;
  wire       [57:0]   dsp58Simd_2_P;
  wire       [57:0]   dsp58Simd_2_PCOUT;
  wire       [57:0]   core_dsps_0_0_P;
  wire       [57:0]   core_dsps_0_0_PCOUT;
  wire       [57:0]   dsp58Simd_3_P;
  wire       [57:0]   dsp58Simd_3_PCOUT;
  wire       [57:0]   dsp58Simd_4_P;
  wire       [57:0]   dsp58Simd_4_PCOUT;
  wire       [57:0]   dsp58Simd_5_P;
  wire       [57:0]   dsp58Simd_5_PCOUT;
  wire       [57:0]   core_dsps_0_1_P;
  wire       [57:0]   core_dsps_0_1_PCOUT;
  wire       [57:0]   dsp58Simd_6_P;
  wire       [57:0]   dsp58Simd_6_PCOUT;
  wire       [57:0]   dsp58Simd_7_P;
  wire       [57:0]   dsp58Simd_7_PCOUT;
  wire       [57:0]   dsp58Simd_8_P;
  wire       [57:0]   dsp58Simd_8_PCOUT;
  wire       [57:0]   core_dsps_1_0_P;
  wire       [57:0]   core_dsps_1_0_PCOUT;
  wire       [57:0]   dsp58Simd_9_P;
  wire       [57:0]   dsp58Simd_9_PCOUT;
  wire       [57:0]   dsp58Simd_10_P;
  wire       [57:0]   dsp58Simd_10_PCOUT;
  wire       [57:0]   dsp58Simd_11_P;
  wire       [57:0]   dsp58Simd_11_PCOUT;
  wire       [57:0]   core_dsps_1_1_P;
  wire       [57:0]   core_dsps_1_1_PCOUT;
  wire       [57:0]   dsp58Simd_12_P;
  wire       [57:0]   dsp58Simd_12_PCOUT;
  wire       [57:0]   dsp58Simd_13_P;
  wire       [57:0]   dsp58Simd_13_PCOUT;
  wire       [57:0]   dsp58Simd_14_P;
  wire       [57:0]   dsp58Simd_14_PCOUT;
  wire       [57:0]   core_dsps_2_0_P;
  wire       [57:0]   core_dsps_2_0_PCOUT;
  wire       [57:0]   dsp58Simd_15_P;
  wire       [57:0]   dsp58Simd_15_PCOUT;
  wire       [57:0]   dsp58Simd_16_P;
  wire       [57:0]   dsp58Simd_16_PCOUT;
  wire       [57:0]   dsp58Simd_17_P;
  wire       [57:0]   dsp58Simd_17_PCOUT;
  wire       [57:0]   core_dsps_2_1_P;
  wire       [57:0]   core_dsps_2_1_PCOUT;
  wire       [57:0]   dsp58Simd_18_P;
  wire       [57:0]   dsp58Simd_18_PCOUT;
  wire       [57:0]   dsp58Simd_19_P;
  wire       [57:0]   dsp58Simd_19_PCOUT;
  wire       [57:0]   dsp58Simd_20_P;
  wire       [57:0]   dsp58Simd_20_PCOUT;
  wire       [57:0]   core_dsps_3_0_P;
  wire       [57:0]   core_dsps_3_0_PCOUT;
  wire       [57:0]   dsp58Simd_21_P;
  wire       [57:0]   dsp58Simd_21_PCOUT;
  wire       [57:0]   dsp58Simd_22_P;
  wire       [57:0]   dsp58Simd_22_PCOUT;
  wire       [57:0]   dsp58Simd_23_P;
  wire       [57:0]   dsp58Simd_23_PCOUT;
  wire       [57:0]   core_dsps_3_1_P;
  wire       [57:0]   core_dsps_3_1_PCOUT;
  wire       [57:0]   dsp58Simd_24_P;
  wire       [57:0]   dsp58Simd_24_PCOUT;
  wire       [57:0]   dsp58Simd_25_P;
  wire       [57:0]   dsp58Simd_25_PCOUT;
  wire       [57:0]   dsp58Simd_26_P;
  wire       [57:0]   dsp58Simd_26_PCOUT;
  wire       [57:0]   core_dsps_4_0_P;
  wire       [57:0]   core_dsps_4_0_PCOUT;
  wire       [57:0]   dsp58Simd_27_P;
  wire       [57:0]   dsp58Simd_27_PCOUT;
  wire       [57:0]   dsp58Simd_28_P;
  wire       [57:0]   dsp58Simd_28_PCOUT;
  wire       [57:0]   dsp58Simd_29_P;
  wire       [57:0]   dsp58Simd_29_PCOUT;
  wire       [57:0]   core_dsps_4_1_P;
  wire       [57:0]   core_dsps_4_1_PCOUT;
  wire       [57:0]   dsp58Simd_30_P;
  wire       [57:0]   dsp58Simd_30_PCOUT;
  wire       [57:0]   dsp58Simd_31_P;
  wire       [57:0]   dsp58Simd_31_PCOUT;
  wire       [57:0]   dsp58Simd_32_P;
  wire       [57:0]   dsp58Simd_32_PCOUT;
  wire       [57:0]   core_dsps_5_0_P;
  wire       [57:0]   core_dsps_5_0_PCOUT;
  wire       [57:0]   dsp58Simd_33_P;
  wire       [57:0]   dsp58Simd_33_PCOUT;
  wire       [57:0]   dsp58Simd_34_P;
  wire       [57:0]   dsp58Simd_34_PCOUT;
  wire       [57:0]   dsp58Simd_35_P;
  wire       [57:0]   dsp58Simd_35_PCOUT;
  wire       [57:0]   core_dsps_5_1_P;
  wire       [57:0]   core_dsps_5_1_PCOUT;
  wire       [57:0]   dsp58Simd_36_P;
  wire       [57:0]   dsp58Simd_36_PCOUT;
  wire       [57:0]   dsp58Simd_37_P;
  wire       [57:0]   dsp58Simd_37_PCOUT;
  wire       [57:0]   dsp58Simd_38_P;
  wire       [57:0]   dsp58Simd_38_PCOUT;
  wire       [57:0]   core_dsps_6_0_P;
  wire       [57:0]   core_dsps_6_0_PCOUT;
  wire       [57:0]   dsp58Simd_39_P;
  wire       [57:0]   dsp58Simd_39_PCOUT;
  wire       [57:0]   dsp58Simd_40_P;
  wire       [57:0]   dsp58Simd_40_PCOUT;
  wire       [57:0]   dsp58Simd_41_P;
  wire       [57:0]   dsp58Simd_41_PCOUT;
  wire       [57:0]   core_dsps_6_1_P;
  wire       [57:0]   core_dsps_6_1_PCOUT;
  wire       [57:0]   dsp58Simd_42_P;
  wire       [57:0]   dsp58Simd_42_PCOUT;
  wire       [57:0]   dsp58Simd_43_P;
  wire       [57:0]   dsp58Simd_43_PCOUT;
  wire       [57:0]   dsp58Simd_44_P;
  wire       [57:0]   dsp58Simd_44_PCOUT;
  wire       [57:0]   core_dsps_7_0_P;
  wire       [57:0]   core_dsps_7_0_PCOUT;
  wire       [57:0]   dsp58Simd_45_P;
  wire       [57:0]   dsp58Simd_45_PCOUT;
  wire       [57:0]   dsp58Simd_46_P;
  wire       [57:0]   dsp58Simd_46_PCOUT;
  wire       [57:0]   dsp58Simd_47_P;
  wire       [57:0]   dsp58Simd_47_PCOUT;
  wire       [57:0]   core_dsps_7_1_P;
  wire       [57:0]   core_dsps_7_1_PCOUT;
  wire       [16:0]   _zz__zz_core_sPlusStage2_0;
  wire       [15:0]   _zz__zz_core_sPlusStage2_0_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_0_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_0_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_1;
  wire       [15:0]   _zz__zz_core_sPlusStage2_1_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_1_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_1_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_2_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_2_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_2_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_3;
  wire       [15:0]   _zz__zz_core_sPlusStage2_3_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_3_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_3_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_4;
  wire       [15:0]   _zz__zz_core_sPlusStage2_4_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_4_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_4_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_5;
  wire       [15:0]   _zz__zz_core_sPlusStage2_5_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_5_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_5_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_6;
  wire       [15:0]   _zz__zz_core_sPlusStage2_6_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_6_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_6_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_7;
  wire       [15:0]   _zz__zz_core_sPlusStage2_7_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_7_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_7_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_8;
  wire       [15:0]   _zz__zz_core_sPlusStage2_8_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_8_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_8_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_9;
  wire       [15:0]   _zz__zz_core_sPlusStage2_9_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_9_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_9_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_10;
  wire       [15:0]   _zz__zz_core_sPlusStage2_10_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_10_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_10_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_11;
  wire       [15:0]   _zz__zz_core_sPlusStage2_11_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_11_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_11_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_12;
  wire       [15:0]   _zz__zz_core_sPlusStage2_12_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_12_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_12_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_13;
  wire       [15:0]   _zz__zz_core_sPlusStage2_13_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_13_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_13_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_14;
  wire       [15:0]   _zz__zz_core_sPlusStage2_14_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_14_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_14_3;
  wire       [16:0]   _zz__zz_core_sPlusStage2_15;
  wire       [15:0]   _zz__zz_core_sPlusStage2_15_1;
  wire       [16:0]   _zz__zz_core_sPlusStage2_15_2;
  wire       [15:0]   _zz__zz_core_sPlusStage2_15_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_0;
  wire       [15:0]   _zz__zz_core_sMinusStage2_0_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_0_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_0_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_1;
  wire       [15:0]   _zz__zz_core_sMinusStage2_1_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_1_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_1_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_2_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_2_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_2_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_3;
  wire       [15:0]   _zz__zz_core_sMinusStage2_3_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_3_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_3_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_4;
  wire       [15:0]   _zz__zz_core_sMinusStage2_4_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_4_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_4_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_5;
  wire       [15:0]   _zz__zz_core_sMinusStage2_5_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_5_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_5_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_6;
  wire       [15:0]   _zz__zz_core_sMinusStage2_6_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_6_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_6_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_7;
  wire       [15:0]   _zz__zz_core_sMinusStage2_7_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_7_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_7_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_8;
  wire       [15:0]   _zz__zz_core_sMinusStage2_8_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_8_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_8_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_9;
  wire       [15:0]   _zz__zz_core_sMinusStage2_9_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_9_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_9_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_10;
  wire       [15:0]   _zz__zz_core_sMinusStage2_10_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_10_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_10_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_11;
  wire       [15:0]   _zz__zz_core_sMinusStage2_11_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_11_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_11_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_12;
  wire       [15:0]   _zz__zz_core_sMinusStage2_12_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_12_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_12_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_13;
  wire       [15:0]   _zz__zz_core_sMinusStage2_13_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_13_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_13_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_14;
  wire       [15:0]   _zz__zz_core_sMinusStage2_14_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_14_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_14_3;
  wire       [16:0]   _zz__zz_core_sMinusStage2_15;
  wire       [15:0]   _zz__zz_core_sMinusStage2_15_1;
  wire       [16:0]   _zz__zz_core_sMinusStage2_15_2;
  wire       [15:0]   _zz__zz_core_sMinusStage2_15_3;
  wire       [4:0]    _zz__zz_core_negDone_0;
  wire       [3:0]    _zz__zz_core_negDone_0_1;
  wire       [3:0]    _zz__zz_core_negDone_0_2;
  wire       [2:0]    _zz__zz_core_negDone_0_3;
  wire       [2:0]    _zz__zz_core_negDone_0_4;
  wire       [1:0]    _zz__zz_core_negDone_0_5;
  wire       [1:0]    _zz__zz_core_negDone_0_6;
  wire       [0:0]    _zz__zz_core_negDone_0_7;
  wire       [1:0]    _zz__zz_core_negDone_0_8;
  wire       [0:0]    _zz__zz_core_negDone_0_9;
  wire       [2:0]    _zz__zz_core_negDone_0_10;
  wire       [1:0]    _zz__zz_core_negDone_0_11;
  wire       [1:0]    _zz__zz_core_negDone_0_12;
  wire       [0:0]    _zz__zz_core_negDone_0_13;
  wire       [1:0]    _zz__zz_core_negDone_0_14;
  wire       [0:0]    _zz__zz_core_negDone_0_15;
  wire       [3:0]    _zz__zz_core_negDone_0_16;
  wire       [2:0]    _zz__zz_core_negDone_0_17;
  wire       [2:0]    _zz__zz_core_negDone_0_18;
  wire       [1:0]    _zz__zz_core_negDone_0_19;
  wire       [1:0]    _zz__zz_core_negDone_0_20;
  wire       [0:0]    _zz__zz_core_negDone_0_21;
  wire       [1:0]    _zz__zz_core_negDone_0_22;
  wire       [0:0]    _zz__zz_core_negDone_0_23;
  wire       [2:0]    _zz__zz_core_negDone_0_24;
  wire       [1:0]    _zz__zz_core_negDone_0_25;
  wire       [1:0]    _zz__zz_core_negDone_0_26;
  wire       [0:0]    _zz__zz_core_negDone_0_27;
  wire       [1:0]    _zz__zz_core_negDone_0_28;
  wire       [0:0]    _zz__zz_core_negDone_0_29;
  wire       [4:0]    _zz__zz_core_negDone_0_30;
  wire       [3:0]    _zz__zz_core_negDone_0_31;
  wire       [3:0]    _zz__zz_core_negDone_0_32;
  wire       [2:0]    _zz__zz_core_negDone_0_33;
  wire       [2:0]    _zz__zz_core_negDone_0_34;
  wire       [1:0]    _zz__zz_core_negDone_0_35;
  wire       [1:0]    _zz__zz_core_negDone_0_36;
  wire       [0:0]    _zz__zz_core_negDone_0_37;
  wire       [1:0]    _zz__zz_core_negDone_0_38;
  wire       [0:0]    _zz__zz_core_negDone_0_39;
  wire       [2:0]    _zz__zz_core_negDone_0_40;
  wire       [1:0]    _zz__zz_core_negDone_0_41;
  wire       [1:0]    _zz__zz_core_negDone_0_42;
  wire       [0:0]    _zz__zz_core_negDone_0_43;
  wire       [1:0]    _zz__zz_core_negDone_0_44;
  wire       [0:0]    _zz__zz_core_negDone_0_45;
  wire       [3:0]    _zz__zz_core_negDone_0_46;
  wire       [2:0]    _zz__zz_core_negDone_0_47;
  wire       [2:0]    _zz__zz_core_negDone_0_48;
  wire       [1:0]    _zz__zz_core_negDone_0_49;
  wire       [1:0]    _zz__zz_core_negDone_0_50;
  wire       [0:0]    _zz__zz_core_negDone_0_51;
  wire       [1:0]    _zz__zz_core_negDone_0_52;
  wire       [0:0]    _zz__zz_core_negDone_0_53;
  wire       [2:0]    _zz__zz_core_negDone_0_54;
  wire       [1:0]    _zz__zz_core_negDone_0_55;
  wire       [1:0]    _zz__zz_core_negDone_0_56;
  wire       [0:0]    _zz__zz_core_negDone_0_57;
  wire       [1:0]    _zz__zz_core_negDone_0_58;
  wire       [0:0]    _zz__zz_core_negDone_0_59;
  wire       [7:0]    _zz__zz_core_negDone_0_1_1;
  wire       [7:0]    _zz__zz_core_negDone_0_1_2;
  wire       [7:0]    _zz__zz_core_negDone_0_1_3;
  wire       [4:0]    _zz__zz_core_negDone_1;
  wire       [3:0]    _zz__zz_core_negDone_1_1;
  wire       [3:0]    _zz__zz_core_negDone_1_2;
  wire       [2:0]    _zz__zz_core_negDone_1_3;
  wire       [2:0]    _zz__zz_core_negDone_1_4;
  wire       [1:0]    _zz__zz_core_negDone_1_5;
  wire       [1:0]    _zz__zz_core_negDone_1_6;
  wire       [0:0]    _zz__zz_core_negDone_1_7;
  wire       [1:0]    _zz__zz_core_negDone_1_8;
  wire       [0:0]    _zz__zz_core_negDone_1_9;
  wire       [2:0]    _zz__zz_core_negDone_1_10;
  wire       [1:0]    _zz__zz_core_negDone_1_11;
  wire       [1:0]    _zz__zz_core_negDone_1_12;
  wire       [0:0]    _zz__zz_core_negDone_1_13;
  wire       [1:0]    _zz__zz_core_negDone_1_14;
  wire       [0:0]    _zz__zz_core_negDone_1_15;
  wire       [3:0]    _zz__zz_core_negDone_1_16;
  wire       [2:0]    _zz__zz_core_negDone_1_17;
  wire       [2:0]    _zz__zz_core_negDone_1_18;
  wire       [1:0]    _zz__zz_core_negDone_1_19;
  wire       [1:0]    _zz__zz_core_negDone_1_20;
  wire       [0:0]    _zz__zz_core_negDone_1_21;
  wire       [1:0]    _zz__zz_core_negDone_1_22;
  wire       [0:0]    _zz__zz_core_negDone_1_23;
  wire       [2:0]    _zz__zz_core_negDone_1_24;
  wire       [1:0]    _zz__zz_core_negDone_1_25;
  wire       [1:0]    _zz__zz_core_negDone_1_26;
  wire       [0:0]    _zz__zz_core_negDone_1_27;
  wire       [1:0]    _zz__zz_core_negDone_1_28;
  wire       [0:0]    _zz__zz_core_negDone_1_29;
  wire       [4:0]    _zz__zz_core_negDone_1_30;
  wire       [3:0]    _zz__zz_core_negDone_1_31;
  wire       [3:0]    _zz__zz_core_negDone_1_32;
  wire       [2:0]    _zz__zz_core_negDone_1_33;
  wire       [2:0]    _zz__zz_core_negDone_1_34;
  wire       [1:0]    _zz__zz_core_negDone_1_35;
  wire       [1:0]    _zz__zz_core_negDone_1_36;
  wire       [0:0]    _zz__zz_core_negDone_1_37;
  wire       [1:0]    _zz__zz_core_negDone_1_38;
  wire       [0:0]    _zz__zz_core_negDone_1_39;
  wire       [2:0]    _zz__zz_core_negDone_1_40;
  wire       [1:0]    _zz__zz_core_negDone_1_41;
  wire       [1:0]    _zz__zz_core_negDone_1_42;
  wire       [0:0]    _zz__zz_core_negDone_1_43;
  wire       [1:0]    _zz__zz_core_negDone_1_44;
  wire       [0:0]    _zz__zz_core_negDone_1_45;
  wire       [3:0]    _zz__zz_core_negDone_1_46;
  wire       [2:0]    _zz__zz_core_negDone_1_47;
  wire       [2:0]    _zz__zz_core_negDone_1_48;
  wire       [1:0]    _zz__zz_core_negDone_1_49;
  wire       [1:0]    _zz__zz_core_negDone_1_50;
  wire       [0:0]    _zz__zz_core_negDone_1_51;
  wire       [1:0]    _zz__zz_core_negDone_1_52;
  wire       [0:0]    _zz__zz_core_negDone_1_53;
  wire       [2:0]    _zz__zz_core_negDone_1_54;
  wire       [1:0]    _zz__zz_core_negDone_1_55;
  wire       [1:0]    _zz__zz_core_negDone_1_56;
  wire       [0:0]    _zz__zz_core_negDone_1_57;
  wire       [1:0]    _zz__zz_core_negDone_1_58;
  wire       [0:0]    _zz__zz_core_negDone_1_59;
  wire       [7:0]    _zz__zz_core_negDone_1_1_1;
  wire       [7:0]    _zz__zz_core_negDone_1_1_2;
  wire       [7:0]    _zz__zz_core_negDone_1_1_3;
  wire       [4:0]    _zz__zz_core_negDone_2;
  wire       [3:0]    _zz__zz_core_negDone_2_1;
  wire       [3:0]    _zz__zz_core_negDone_2_2;
  wire       [2:0]    _zz__zz_core_negDone_2_3;
  wire       [2:0]    _zz__zz_core_negDone_2_4;
  wire       [1:0]    _zz__zz_core_negDone_2_5;
  wire       [1:0]    _zz__zz_core_negDone_2_6;
  wire       [0:0]    _zz__zz_core_negDone_2_7;
  wire       [1:0]    _zz__zz_core_negDone_2_8;
  wire       [0:0]    _zz__zz_core_negDone_2_9;
  wire       [2:0]    _zz__zz_core_negDone_2_10;
  wire       [1:0]    _zz__zz_core_negDone_2_11;
  wire       [1:0]    _zz__zz_core_negDone_2_12;
  wire       [0:0]    _zz__zz_core_negDone_2_13;
  wire       [1:0]    _zz__zz_core_negDone_2_14;
  wire       [0:0]    _zz__zz_core_negDone_2_15;
  wire       [3:0]    _zz__zz_core_negDone_2_16;
  wire       [2:0]    _zz__zz_core_negDone_2_17;
  wire       [2:0]    _zz__zz_core_negDone_2_18;
  wire       [1:0]    _zz__zz_core_negDone_2_19;
  wire       [1:0]    _zz__zz_core_negDone_2_20;
  wire       [0:0]    _zz__zz_core_negDone_2_21;
  wire       [1:0]    _zz__zz_core_negDone_2_22;
  wire       [0:0]    _zz__zz_core_negDone_2_23;
  wire       [2:0]    _zz__zz_core_negDone_2_24;
  wire       [1:0]    _zz__zz_core_negDone_2_25;
  wire       [1:0]    _zz__zz_core_negDone_2_26;
  wire       [0:0]    _zz__zz_core_negDone_2_27;
  wire       [1:0]    _zz__zz_core_negDone_2_28;
  wire       [0:0]    _zz__zz_core_negDone_2_29;
  wire       [4:0]    _zz__zz_core_negDone_2_30;
  wire       [3:0]    _zz__zz_core_negDone_2_31;
  wire       [3:0]    _zz__zz_core_negDone_2_32;
  wire       [2:0]    _zz__zz_core_negDone_2_33;
  wire       [2:0]    _zz__zz_core_negDone_2_34;
  wire       [1:0]    _zz__zz_core_negDone_2_35;
  wire       [1:0]    _zz__zz_core_negDone_2_36;
  wire       [0:0]    _zz__zz_core_negDone_2_37;
  wire       [1:0]    _zz__zz_core_negDone_2_38;
  wire       [0:0]    _zz__zz_core_negDone_2_39;
  wire       [2:0]    _zz__zz_core_negDone_2_40;
  wire       [1:0]    _zz__zz_core_negDone_2_41;
  wire       [1:0]    _zz__zz_core_negDone_2_42;
  wire       [0:0]    _zz__zz_core_negDone_2_43;
  wire       [1:0]    _zz__zz_core_negDone_2_44;
  wire       [0:0]    _zz__zz_core_negDone_2_45;
  wire       [3:0]    _zz__zz_core_negDone_2_46;
  wire       [2:0]    _zz__zz_core_negDone_2_47;
  wire       [2:0]    _zz__zz_core_negDone_2_48;
  wire       [1:0]    _zz__zz_core_negDone_2_49;
  wire       [1:0]    _zz__zz_core_negDone_2_50;
  wire       [0:0]    _zz__zz_core_negDone_2_51;
  wire       [1:0]    _zz__zz_core_negDone_2_52;
  wire       [0:0]    _zz__zz_core_negDone_2_53;
  wire       [2:0]    _zz__zz_core_negDone_2_54;
  wire       [1:0]    _zz__zz_core_negDone_2_55;
  wire       [1:0]    _zz__zz_core_negDone_2_56;
  wire       [0:0]    _zz__zz_core_negDone_2_57;
  wire       [1:0]    _zz__zz_core_negDone_2_58;
  wire       [0:0]    _zz__zz_core_negDone_2_59;
  wire       [7:0]    _zz__zz_core_negDone_2_1_1;
  wire       [7:0]    _zz__zz_core_negDone_2_1_2;
  wire       [7:0]    _zz__zz_core_negDone_2_1_3;
  wire       [4:0]    _zz__zz_core_negDone_3;
  wire       [3:0]    _zz__zz_core_negDone_3_1;
  wire       [3:0]    _zz__zz_core_negDone_3_2;
  wire       [2:0]    _zz__zz_core_negDone_3_3;
  wire       [2:0]    _zz__zz_core_negDone_3_4;
  wire       [1:0]    _zz__zz_core_negDone_3_5;
  wire       [1:0]    _zz__zz_core_negDone_3_6;
  wire       [0:0]    _zz__zz_core_negDone_3_7;
  wire       [1:0]    _zz__zz_core_negDone_3_8;
  wire       [0:0]    _zz__zz_core_negDone_3_9;
  wire       [2:0]    _zz__zz_core_negDone_3_10;
  wire       [1:0]    _zz__zz_core_negDone_3_11;
  wire       [1:0]    _zz__zz_core_negDone_3_12;
  wire       [0:0]    _zz__zz_core_negDone_3_13;
  wire       [1:0]    _zz__zz_core_negDone_3_14;
  wire       [0:0]    _zz__zz_core_negDone_3_15;
  wire       [3:0]    _zz__zz_core_negDone_3_16;
  wire       [2:0]    _zz__zz_core_negDone_3_17;
  wire       [2:0]    _zz__zz_core_negDone_3_18;
  wire       [1:0]    _zz__zz_core_negDone_3_19;
  wire       [1:0]    _zz__zz_core_negDone_3_20;
  wire       [0:0]    _zz__zz_core_negDone_3_21;
  wire       [1:0]    _zz__zz_core_negDone_3_22;
  wire       [0:0]    _zz__zz_core_negDone_3_23;
  wire       [2:0]    _zz__zz_core_negDone_3_24;
  wire       [1:0]    _zz__zz_core_negDone_3_25;
  wire       [1:0]    _zz__zz_core_negDone_3_26;
  wire       [0:0]    _zz__zz_core_negDone_3_27;
  wire       [1:0]    _zz__zz_core_negDone_3_28;
  wire       [0:0]    _zz__zz_core_negDone_3_29;
  wire       [4:0]    _zz__zz_core_negDone_3_30;
  wire       [3:0]    _zz__zz_core_negDone_3_31;
  wire       [3:0]    _zz__zz_core_negDone_3_32;
  wire       [2:0]    _zz__zz_core_negDone_3_33;
  wire       [2:0]    _zz__zz_core_negDone_3_34;
  wire       [1:0]    _zz__zz_core_negDone_3_35;
  wire       [1:0]    _zz__zz_core_negDone_3_36;
  wire       [0:0]    _zz__zz_core_negDone_3_37;
  wire       [1:0]    _zz__zz_core_negDone_3_38;
  wire       [0:0]    _zz__zz_core_negDone_3_39;
  wire       [2:0]    _zz__zz_core_negDone_3_40;
  wire       [1:0]    _zz__zz_core_negDone_3_41;
  wire       [1:0]    _zz__zz_core_negDone_3_42;
  wire       [0:0]    _zz__zz_core_negDone_3_43;
  wire       [1:0]    _zz__zz_core_negDone_3_44;
  wire       [0:0]    _zz__zz_core_negDone_3_45;
  wire       [3:0]    _zz__zz_core_negDone_3_46;
  wire       [2:0]    _zz__zz_core_negDone_3_47;
  wire       [2:0]    _zz__zz_core_negDone_3_48;
  wire       [1:0]    _zz__zz_core_negDone_3_49;
  wire       [1:0]    _zz__zz_core_negDone_3_50;
  wire       [0:0]    _zz__zz_core_negDone_3_51;
  wire       [1:0]    _zz__zz_core_negDone_3_52;
  wire       [0:0]    _zz__zz_core_negDone_3_53;
  wire       [2:0]    _zz__zz_core_negDone_3_54;
  wire       [1:0]    _zz__zz_core_negDone_3_55;
  wire       [1:0]    _zz__zz_core_negDone_3_56;
  wire       [0:0]    _zz__zz_core_negDone_3_57;
  wire       [1:0]    _zz__zz_core_negDone_3_58;
  wire       [0:0]    _zz__zz_core_negDone_3_59;
  wire       [7:0]    _zz__zz_core_negDone_3_1_1;
  wire       [7:0]    _zz__zz_core_negDone_3_1_2;
  wire       [7:0]    _zz__zz_core_negDone_3_1_3;
  wire       [4:0]    _zz__zz_core_negDone_4;
  wire       [3:0]    _zz__zz_core_negDone_4_1;
  wire       [3:0]    _zz__zz_core_negDone_4_2;
  wire       [2:0]    _zz__zz_core_negDone_4_3;
  wire       [2:0]    _zz__zz_core_negDone_4_4;
  wire       [1:0]    _zz__zz_core_negDone_4_5;
  wire       [1:0]    _zz__zz_core_negDone_4_6;
  wire       [0:0]    _zz__zz_core_negDone_4_7;
  wire       [1:0]    _zz__zz_core_negDone_4_8;
  wire       [0:0]    _zz__zz_core_negDone_4_9;
  wire       [2:0]    _zz__zz_core_negDone_4_10;
  wire       [1:0]    _zz__zz_core_negDone_4_11;
  wire       [1:0]    _zz__zz_core_negDone_4_12;
  wire       [0:0]    _zz__zz_core_negDone_4_13;
  wire       [1:0]    _zz__zz_core_negDone_4_14;
  wire       [0:0]    _zz__zz_core_negDone_4_15;
  wire       [3:0]    _zz__zz_core_negDone_4_16;
  wire       [2:0]    _zz__zz_core_negDone_4_17;
  wire       [2:0]    _zz__zz_core_negDone_4_18;
  wire       [1:0]    _zz__zz_core_negDone_4_19;
  wire       [1:0]    _zz__zz_core_negDone_4_20;
  wire       [0:0]    _zz__zz_core_negDone_4_21;
  wire       [1:0]    _zz__zz_core_negDone_4_22;
  wire       [0:0]    _zz__zz_core_negDone_4_23;
  wire       [2:0]    _zz__zz_core_negDone_4_24;
  wire       [1:0]    _zz__zz_core_negDone_4_25;
  wire       [1:0]    _zz__zz_core_negDone_4_26;
  wire       [0:0]    _zz__zz_core_negDone_4_27;
  wire       [1:0]    _zz__zz_core_negDone_4_28;
  wire       [0:0]    _zz__zz_core_negDone_4_29;
  wire       [4:0]    _zz__zz_core_negDone_4_30;
  wire       [3:0]    _zz__zz_core_negDone_4_31;
  wire       [3:0]    _zz__zz_core_negDone_4_32;
  wire       [2:0]    _zz__zz_core_negDone_4_33;
  wire       [2:0]    _zz__zz_core_negDone_4_34;
  wire       [1:0]    _zz__zz_core_negDone_4_35;
  wire       [1:0]    _zz__zz_core_negDone_4_36;
  wire       [0:0]    _zz__zz_core_negDone_4_37;
  wire       [1:0]    _zz__zz_core_negDone_4_38;
  wire       [0:0]    _zz__zz_core_negDone_4_39;
  wire       [2:0]    _zz__zz_core_negDone_4_40;
  wire       [1:0]    _zz__zz_core_negDone_4_41;
  wire       [1:0]    _zz__zz_core_negDone_4_42;
  wire       [0:0]    _zz__zz_core_negDone_4_43;
  wire       [1:0]    _zz__zz_core_negDone_4_44;
  wire       [0:0]    _zz__zz_core_negDone_4_45;
  wire       [3:0]    _zz__zz_core_negDone_4_46;
  wire       [2:0]    _zz__zz_core_negDone_4_47;
  wire       [2:0]    _zz__zz_core_negDone_4_48;
  wire       [1:0]    _zz__zz_core_negDone_4_49;
  wire       [1:0]    _zz__zz_core_negDone_4_50;
  wire       [0:0]    _zz__zz_core_negDone_4_51;
  wire       [1:0]    _zz__zz_core_negDone_4_52;
  wire       [0:0]    _zz__zz_core_negDone_4_53;
  wire       [2:0]    _zz__zz_core_negDone_4_54;
  wire       [1:0]    _zz__zz_core_negDone_4_55;
  wire       [1:0]    _zz__zz_core_negDone_4_56;
  wire       [0:0]    _zz__zz_core_negDone_4_57;
  wire       [1:0]    _zz__zz_core_negDone_4_58;
  wire       [0:0]    _zz__zz_core_negDone_4_59;
  wire       [7:0]    _zz__zz_core_negDone_4_1_1;
  wire       [7:0]    _zz__zz_core_negDone_4_1_2;
  wire       [7:0]    _zz__zz_core_negDone_4_1_3;
  wire       [4:0]    _zz__zz_core_negDone_5;
  wire       [3:0]    _zz__zz_core_negDone_5_1;
  wire       [3:0]    _zz__zz_core_negDone_5_2;
  wire       [2:0]    _zz__zz_core_negDone_5_3;
  wire       [2:0]    _zz__zz_core_negDone_5_4;
  wire       [1:0]    _zz__zz_core_negDone_5_5;
  wire       [1:0]    _zz__zz_core_negDone_5_6;
  wire       [0:0]    _zz__zz_core_negDone_5_7;
  wire       [1:0]    _zz__zz_core_negDone_5_8;
  wire       [0:0]    _zz__zz_core_negDone_5_9;
  wire       [2:0]    _zz__zz_core_negDone_5_10;
  wire       [1:0]    _zz__zz_core_negDone_5_11;
  wire       [1:0]    _zz__zz_core_negDone_5_12;
  wire       [0:0]    _zz__zz_core_negDone_5_13;
  wire       [1:0]    _zz__zz_core_negDone_5_14;
  wire       [0:0]    _zz__zz_core_negDone_5_15;
  wire       [3:0]    _zz__zz_core_negDone_5_16;
  wire       [2:0]    _zz__zz_core_negDone_5_17;
  wire       [2:0]    _zz__zz_core_negDone_5_18;
  wire       [1:0]    _zz__zz_core_negDone_5_19;
  wire       [1:0]    _zz__zz_core_negDone_5_20;
  wire       [0:0]    _zz__zz_core_negDone_5_21;
  wire       [1:0]    _zz__zz_core_negDone_5_22;
  wire       [0:0]    _zz__zz_core_negDone_5_23;
  wire       [2:0]    _zz__zz_core_negDone_5_24;
  wire       [1:0]    _zz__zz_core_negDone_5_25;
  wire       [1:0]    _zz__zz_core_negDone_5_26;
  wire       [0:0]    _zz__zz_core_negDone_5_27;
  wire       [1:0]    _zz__zz_core_negDone_5_28;
  wire       [0:0]    _zz__zz_core_negDone_5_29;
  wire       [4:0]    _zz__zz_core_negDone_5_30;
  wire       [3:0]    _zz__zz_core_negDone_5_31;
  wire       [3:0]    _zz__zz_core_negDone_5_32;
  wire       [2:0]    _zz__zz_core_negDone_5_33;
  wire       [2:0]    _zz__zz_core_negDone_5_34;
  wire       [1:0]    _zz__zz_core_negDone_5_35;
  wire       [1:0]    _zz__zz_core_negDone_5_36;
  wire       [0:0]    _zz__zz_core_negDone_5_37;
  wire       [1:0]    _zz__zz_core_negDone_5_38;
  wire       [0:0]    _zz__zz_core_negDone_5_39;
  wire       [2:0]    _zz__zz_core_negDone_5_40;
  wire       [1:0]    _zz__zz_core_negDone_5_41;
  wire       [1:0]    _zz__zz_core_negDone_5_42;
  wire       [0:0]    _zz__zz_core_negDone_5_43;
  wire       [1:0]    _zz__zz_core_negDone_5_44;
  wire       [0:0]    _zz__zz_core_negDone_5_45;
  wire       [3:0]    _zz__zz_core_negDone_5_46;
  wire       [2:0]    _zz__zz_core_negDone_5_47;
  wire       [2:0]    _zz__zz_core_negDone_5_48;
  wire       [1:0]    _zz__zz_core_negDone_5_49;
  wire       [1:0]    _zz__zz_core_negDone_5_50;
  wire       [0:0]    _zz__zz_core_negDone_5_51;
  wire       [1:0]    _zz__zz_core_negDone_5_52;
  wire       [0:0]    _zz__zz_core_negDone_5_53;
  wire       [2:0]    _zz__zz_core_negDone_5_54;
  wire       [1:0]    _zz__zz_core_negDone_5_55;
  wire       [1:0]    _zz__zz_core_negDone_5_56;
  wire       [0:0]    _zz__zz_core_negDone_5_57;
  wire       [1:0]    _zz__zz_core_negDone_5_58;
  wire       [0:0]    _zz__zz_core_negDone_5_59;
  wire       [7:0]    _zz__zz_core_negDone_5_1_1;
  wire       [7:0]    _zz__zz_core_negDone_5_1_2;
  wire       [7:0]    _zz__zz_core_negDone_5_1_3;
  wire       [4:0]    _zz__zz_core_negDone_6;
  wire       [3:0]    _zz__zz_core_negDone_6_1;
  wire       [3:0]    _zz__zz_core_negDone_6_2;
  wire       [2:0]    _zz__zz_core_negDone_6_3;
  wire       [2:0]    _zz__zz_core_negDone_6_4;
  wire       [1:0]    _zz__zz_core_negDone_6_5;
  wire       [1:0]    _zz__zz_core_negDone_6_6;
  wire       [0:0]    _zz__zz_core_negDone_6_7;
  wire       [1:0]    _zz__zz_core_negDone_6_8;
  wire       [0:0]    _zz__zz_core_negDone_6_9;
  wire       [2:0]    _zz__zz_core_negDone_6_10;
  wire       [1:0]    _zz__zz_core_negDone_6_11;
  wire       [1:0]    _zz__zz_core_negDone_6_12;
  wire       [0:0]    _zz__zz_core_negDone_6_13;
  wire       [1:0]    _zz__zz_core_negDone_6_14;
  wire       [0:0]    _zz__zz_core_negDone_6_15;
  wire       [3:0]    _zz__zz_core_negDone_6_16;
  wire       [2:0]    _zz__zz_core_negDone_6_17;
  wire       [2:0]    _zz__zz_core_negDone_6_18;
  wire       [1:0]    _zz__zz_core_negDone_6_19;
  wire       [1:0]    _zz__zz_core_negDone_6_20;
  wire       [0:0]    _zz__zz_core_negDone_6_21;
  wire       [1:0]    _zz__zz_core_negDone_6_22;
  wire       [0:0]    _zz__zz_core_negDone_6_23;
  wire       [2:0]    _zz__zz_core_negDone_6_24;
  wire       [1:0]    _zz__zz_core_negDone_6_25;
  wire       [1:0]    _zz__zz_core_negDone_6_26;
  wire       [0:0]    _zz__zz_core_negDone_6_27;
  wire       [1:0]    _zz__zz_core_negDone_6_28;
  wire       [0:0]    _zz__zz_core_negDone_6_29;
  wire       [4:0]    _zz__zz_core_negDone_6_30;
  wire       [3:0]    _zz__zz_core_negDone_6_31;
  wire       [3:0]    _zz__zz_core_negDone_6_32;
  wire       [2:0]    _zz__zz_core_negDone_6_33;
  wire       [2:0]    _zz__zz_core_negDone_6_34;
  wire       [1:0]    _zz__zz_core_negDone_6_35;
  wire       [1:0]    _zz__zz_core_negDone_6_36;
  wire       [0:0]    _zz__zz_core_negDone_6_37;
  wire       [1:0]    _zz__zz_core_negDone_6_38;
  wire       [0:0]    _zz__zz_core_negDone_6_39;
  wire       [2:0]    _zz__zz_core_negDone_6_40;
  wire       [1:0]    _zz__zz_core_negDone_6_41;
  wire       [1:0]    _zz__zz_core_negDone_6_42;
  wire       [0:0]    _zz__zz_core_negDone_6_43;
  wire       [1:0]    _zz__zz_core_negDone_6_44;
  wire       [0:0]    _zz__zz_core_negDone_6_45;
  wire       [3:0]    _zz__zz_core_negDone_6_46;
  wire       [2:0]    _zz__zz_core_negDone_6_47;
  wire       [2:0]    _zz__zz_core_negDone_6_48;
  wire       [1:0]    _zz__zz_core_negDone_6_49;
  wire       [1:0]    _zz__zz_core_negDone_6_50;
  wire       [0:0]    _zz__zz_core_negDone_6_51;
  wire       [1:0]    _zz__zz_core_negDone_6_52;
  wire       [0:0]    _zz__zz_core_negDone_6_53;
  wire       [2:0]    _zz__zz_core_negDone_6_54;
  wire       [1:0]    _zz__zz_core_negDone_6_55;
  wire       [1:0]    _zz__zz_core_negDone_6_56;
  wire       [0:0]    _zz__zz_core_negDone_6_57;
  wire       [1:0]    _zz__zz_core_negDone_6_58;
  wire       [0:0]    _zz__zz_core_negDone_6_59;
  wire       [7:0]    _zz__zz_core_negDone_6_1_1;
  wire       [7:0]    _zz__zz_core_negDone_6_1_2;
  wire       [7:0]    _zz__zz_core_negDone_6_1_3;
  wire       [4:0]    _zz__zz_core_negDone_7;
  wire       [3:0]    _zz__zz_core_negDone_7_1;
  wire       [3:0]    _zz__zz_core_negDone_7_2;
  wire       [2:0]    _zz__zz_core_negDone_7_3;
  wire       [2:0]    _zz__zz_core_negDone_7_4;
  wire       [1:0]    _zz__zz_core_negDone_7_5;
  wire       [1:0]    _zz__zz_core_negDone_7_6;
  wire       [0:0]    _zz__zz_core_negDone_7_7;
  wire       [1:0]    _zz__zz_core_negDone_7_8;
  wire       [0:0]    _zz__zz_core_negDone_7_9;
  wire       [2:0]    _zz__zz_core_negDone_7_10;
  wire       [1:0]    _zz__zz_core_negDone_7_11;
  wire       [1:0]    _zz__zz_core_negDone_7_12;
  wire       [0:0]    _zz__zz_core_negDone_7_13;
  wire       [1:0]    _zz__zz_core_negDone_7_14;
  wire       [0:0]    _zz__zz_core_negDone_7_15;
  wire       [3:0]    _zz__zz_core_negDone_7_16;
  wire       [2:0]    _zz__zz_core_negDone_7_17;
  wire       [2:0]    _zz__zz_core_negDone_7_18;
  wire       [1:0]    _zz__zz_core_negDone_7_19;
  wire       [1:0]    _zz__zz_core_negDone_7_20;
  wire       [0:0]    _zz__zz_core_negDone_7_21;
  wire       [1:0]    _zz__zz_core_negDone_7_22;
  wire       [0:0]    _zz__zz_core_negDone_7_23;
  wire       [2:0]    _zz__zz_core_negDone_7_24;
  wire       [1:0]    _zz__zz_core_negDone_7_25;
  wire       [1:0]    _zz__zz_core_negDone_7_26;
  wire       [0:0]    _zz__zz_core_negDone_7_27;
  wire       [1:0]    _zz__zz_core_negDone_7_28;
  wire       [0:0]    _zz__zz_core_negDone_7_29;
  wire       [4:0]    _zz__zz_core_negDone_7_30;
  wire       [3:0]    _zz__zz_core_negDone_7_31;
  wire       [3:0]    _zz__zz_core_negDone_7_32;
  wire       [2:0]    _zz__zz_core_negDone_7_33;
  wire       [2:0]    _zz__zz_core_negDone_7_34;
  wire       [1:0]    _zz__zz_core_negDone_7_35;
  wire       [1:0]    _zz__zz_core_negDone_7_36;
  wire       [0:0]    _zz__zz_core_negDone_7_37;
  wire       [1:0]    _zz__zz_core_negDone_7_38;
  wire       [0:0]    _zz__zz_core_negDone_7_39;
  wire       [2:0]    _zz__zz_core_negDone_7_40;
  wire       [1:0]    _zz__zz_core_negDone_7_41;
  wire       [1:0]    _zz__zz_core_negDone_7_42;
  wire       [0:0]    _zz__zz_core_negDone_7_43;
  wire       [1:0]    _zz__zz_core_negDone_7_44;
  wire       [0:0]    _zz__zz_core_negDone_7_45;
  wire       [3:0]    _zz__zz_core_negDone_7_46;
  wire       [2:0]    _zz__zz_core_negDone_7_47;
  wire       [2:0]    _zz__zz_core_negDone_7_48;
  wire       [1:0]    _zz__zz_core_negDone_7_49;
  wire       [1:0]    _zz__zz_core_negDone_7_50;
  wire       [0:0]    _zz__zz_core_negDone_7_51;
  wire       [1:0]    _zz__zz_core_negDone_7_52;
  wire       [0:0]    _zz__zz_core_negDone_7_53;
  wire       [2:0]    _zz__zz_core_negDone_7_54;
  wire       [1:0]    _zz__zz_core_negDone_7_55;
  wire       [1:0]    _zz__zz_core_negDone_7_56;
  wire       [0:0]    _zz__zz_core_negDone_7_57;
  wire       [1:0]    _zz__zz_core_negDone_7_58;
  wire       [0:0]    _zz__zz_core_negDone_7_59;
  wire       [7:0]    _zz__zz_core_negDone_7_1_1;
  wire       [7:0]    _zz__zz_core_negDone_7_1_2;
  wire       [7:0]    _zz__zz_core_negDone_7_1_3;
  wire       [4:0]    _zz__zz_core_negDone_8;
  wire       [3:0]    _zz__zz_core_negDone_8_1;
  wire       [3:0]    _zz__zz_core_negDone_8_2;
  wire       [2:0]    _zz__zz_core_negDone_8_3;
  wire       [2:0]    _zz__zz_core_negDone_8_4;
  wire       [1:0]    _zz__zz_core_negDone_8_5;
  wire       [1:0]    _zz__zz_core_negDone_8_6;
  wire       [0:0]    _zz__zz_core_negDone_8_7;
  wire       [1:0]    _zz__zz_core_negDone_8_8;
  wire       [0:0]    _zz__zz_core_negDone_8_9;
  wire       [2:0]    _zz__zz_core_negDone_8_10;
  wire       [1:0]    _zz__zz_core_negDone_8_11;
  wire       [1:0]    _zz__zz_core_negDone_8_12;
  wire       [0:0]    _zz__zz_core_negDone_8_13;
  wire       [1:0]    _zz__zz_core_negDone_8_14;
  wire       [0:0]    _zz__zz_core_negDone_8_15;
  wire       [3:0]    _zz__zz_core_negDone_8_16;
  wire       [2:0]    _zz__zz_core_negDone_8_17;
  wire       [2:0]    _zz__zz_core_negDone_8_18;
  wire       [1:0]    _zz__zz_core_negDone_8_19;
  wire       [1:0]    _zz__zz_core_negDone_8_20;
  wire       [0:0]    _zz__zz_core_negDone_8_21;
  wire       [1:0]    _zz__zz_core_negDone_8_22;
  wire       [0:0]    _zz__zz_core_negDone_8_23;
  wire       [2:0]    _zz__zz_core_negDone_8_24;
  wire       [1:0]    _zz__zz_core_negDone_8_25;
  wire       [1:0]    _zz__zz_core_negDone_8_26;
  wire       [0:0]    _zz__zz_core_negDone_8_27;
  wire       [1:0]    _zz__zz_core_negDone_8_28;
  wire       [0:0]    _zz__zz_core_negDone_8_29;
  wire       [4:0]    _zz__zz_core_negDone_8_30;
  wire       [3:0]    _zz__zz_core_negDone_8_31;
  wire       [3:0]    _zz__zz_core_negDone_8_32;
  wire       [2:0]    _zz__zz_core_negDone_8_33;
  wire       [2:0]    _zz__zz_core_negDone_8_34;
  wire       [1:0]    _zz__zz_core_negDone_8_35;
  wire       [1:0]    _zz__zz_core_negDone_8_36;
  wire       [0:0]    _zz__zz_core_negDone_8_37;
  wire       [1:0]    _zz__zz_core_negDone_8_38;
  wire       [0:0]    _zz__zz_core_negDone_8_39;
  wire       [2:0]    _zz__zz_core_negDone_8_40;
  wire       [1:0]    _zz__zz_core_negDone_8_41;
  wire       [1:0]    _zz__zz_core_negDone_8_42;
  wire       [0:0]    _zz__zz_core_negDone_8_43;
  wire       [1:0]    _zz__zz_core_negDone_8_44;
  wire       [0:0]    _zz__zz_core_negDone_8_45;
  wire       [3:0]    _zz__zz_core_negDone_8_46;
  wire       [2:0]    _zz__zz_core_negDone_8_47;
  wire       [2:0]    _zz__zz_core_negDone_8_48;
  wire       [1:0]    _zz__zz_core_negDone_8_49;
  wire       [1:0]    _zz__zz_core_negDone_8_50;
  wire       [0:0]    _zz__zz_core_negDone_8_51;
  wire       [1:0]    _zz__zz_core_negDone_8_52;
  wire       [0:0]    _zz__zz_core_negDone_8_53;
  wire       [2:0]    _zz__zz_core_negDone_8_54;
  wire       [1:0]    _zz__zz_core_negDone_8_55;
  wire       [1:0]    _zz__zz_core_negDone_8_56;
  wire       [0:0]    _zz__zz_core_negDone_8_57;
  wire       [1:0]    _zz__zz_core_negDone_8_58;
  wire       [0:0]    _zz__zz_core_negDone_8_59;
  wire       [7:0]    _zz__zz_core_negDone_8_1_1;
  wire       [7:0]    _zz__zz_core_negDone_8_1_2;
  wire       [7:0]    _zz__zz_core_negDone_8_1_3;
  wire       [4:0]    _zz__zz_core_negDone_9;
  wire       [3:0]    _zz__zz_core_negDone_9_1;
  wire       [3:0]    _zz__zz_core_negDone_9_2;
  wire       [2:0]    _zz__zz_core_negDone_9_3;
  wire       [2:0]    _zz__zz_core_negDone_9_4;
  wire       [1:0]    _zz__zz_core_negDone_9_5;
  wire       [1:0]    _zz__zz_core_negDone_9_6;
  wire       [0:0]    _zz__zz_core_negDone_9_7;
  wire       [1:0]    _zz__zz_core_negDone_9_8;
  wire       [0:0]    _zz__zz_core_negDone_9_9;
  wire       [2:0]    _zz__zz_core_negDone_9_10;
  wire       [1:0]    _zz__zz_core_negDone_9_11;
  wire       [1:0]    _zz__zz_core_negDone_9_12;
  wire       [0:0]    _zz__zz_core_negDone_9_13;
  wire       [1:0]    _zz__zz_core_negDone_9_14;
  wire       [0:0]    _zz__zz_core_negDone_9_15;
  wire       [3:0]    _zz__zz_core_negDone_9_16;
  wire       [2:0]    _zz__zz_core_negDone_9_17;
  wire       [2:0]    _zz__zz_core_negDone_9_18;
  wire       [1:0]    _zz__zz_core_negDone_9_19;
  wire       [1:0]    _zz__zz_core_negDone_9_20;
  wire       [0:0]    _zz__zz_core_negDone_9_21;
  wire       [1:0]    _zz__zz_core_negDone_9_22;
  wire       [0:0]    _zz__zz_core_negDone_9_23;
  wire       [2:0]    _zz__zz_core_negDone_9_24;
  wire       [1:0]    _zz__zz_core_negDone_9_25;
  wire       [1:0]    _zz__zz_core_negDone_9_26;
  wire       [0:0]    _zz__zz_core_negDone_9_27;
  wire       [1:0]    _zz__zz_core_negDone_9_28;
  wire       [0:0]    _zz__zz_core_negDone_9_29;
  wire       [4:0]    _zz__zz_core_negDone_9_30;
  wire       [3:0]    _zz__zz_core_negDone_9_31;
  wire       [3:0]    _zz__zz_core_negDone_9_32;
  wire       [2:0]    _zz__zz_core_negDone_9_33;
  wire       [2:0]    _zz__zz_core_negDone_9_34;
  wire       [1:0]    _zz__zz_core_negDone_9_35;
  wire       [1:0]    _zz__zz_core_negDone_9_36;
  wire       [0:0]    _zz__zz_core_negDone_9_37;
  wire       [1:0]    _zz__zz_core_negDone_9_38;
  wire       [0:0]    _zz__zz_core_negDone_9_39;
  wire       [2:0]    _zz__zz_core_negDone_9_40;
  wire       [1:0]    _zz__zz_core_negDone_9_41;
  wire       [1:0]    _zz__zz_core_negDone_9_42;
  wire       [0:0]    _zz__zz_core_negDone_9_43;
  wire       [1:0]    _zz__zz_core_negDone_9_44;
  wire       [0:0]    _zz__zz_core_negDone_9_45;
  wire       [3:0]    _zz__zz_core_negDone_9_46;
  wire       [2:0]    _zz__zz_core_negDone_9_47;
  wire       [2:0]    _zz__zz_core_negDone_9_48;
  wire       [1:0]    _zz__zz_core_negDone_9_49;
  wire       [1:0]    _zz__zz_core_negDone_9_50;
  wire       [0:0]    _zz__zz_core_negDone_9_51;
  wire       [1:0]    _zz__zz_core_negDone_9_52;
  wire       [0:0]    _zz__zz_core_negDone_9_53;
  wire       [2:0]    _zz__zz_core_negDone_9_54;
  wire       [1:0]    _zz__zz_core_negDone_9_55;
  wire       [1:0]    _zz__zz_core_negDone_9_56;
  wire       [0:0]    _zz__zz_core_negDone_9_57;
  wire       [1:0]    _zz__zz_core_negDone_9_58;
  wire       [0:0]    _zz__zz_core_negDone_9_59;
  wire       [7:0]    _zz__zz_core_negDone_9_1_1;
  wire       [7:0]    _zz__zz_core_negDone_9_1_2;
  wire       [7:0]    _zz__zz_core_negDone_9_1_3;
  wire       [4:0]    _zz__zz_core_negDone_10;
  wire       [3:0]    _zz__zz_core_negDone_10_1;
  wire       [3:0]    _zz__zz_core_negDone_10_2;
  wire       [2:0]    _zz__zz_core_negDone_10_3;
  wire       [2:0]    _zz__zz_core_negDone_10_4;
  wire       [1:0]    _zz__zz_core_negDone_10_5;
  wire       [1:0]    _zz__zz_core_negDone_10_6;
  wire       [0:0]    _zz__zz_core_negDone_10_7;
  wire       [1:0]    _zz__zz_core_negDone_10_8;
  wire       [0:0]    _zz__zz_core_negDone_10_9;
  wire       [2:0]    _zz__zz_core_negDone_10_10;
  wire       [1:0]    _zz__zz_core_negDone_10_11;
  wire       [1:0]    _zz__zz_core_negDone_10_12;
  wire       [0:0]    _zz__zz_core_negDone_10_13;
  wire       [1:0]    _zz__zz_core_negDone_10_14;
  wire       [0:0]    _zz__zz_core_negDone_10_15;
  wire       [3:0]    _zz__zz_core_negDone_10_16;
  wire       [2:0]    _zz__zz_core_negDone_10_17;
  wire       [2:0]    _zz__zz_core_negDone_10_18;
  wire       [1:0]    _zz__zz_core_negDone_10_19;
  wire       [1:0]    _zz__zz_core_negDone_10_20;
  wire       [0:0]    _zz__zz_core_negDone_10_21;
  wire       [1:0]    _zz__zz_core_negDone_10_22;
  wire       [0:0]    _zz__zz_core_negDone_10_23;
  wire       [2:0]    _zz__zz_core_negDone_10_24;
  wire       [1:0]    _zz__zz_core_negDone_10_25;
  wire       [1:0]    _zz__zz_core_negDone_10_26;
  wire       [0:0]    _zz__zz_core_negDone_10_27;
  wire       [1:0]    _zz__zz_core_negDone_10_28;
  wire       [0:0]    _zz__zz_core_negDone_10_29;
  wire       [4:0]    _zz__zz_core_negDone_10_30;
  wire       [3:0]    _zz__zz_core_negDone_10_31;
  wire       [3:0]    _zz__zz_core_negDone_10_32;
  wire       [2:0]    _zz__zz_core_negDone_10_33;
  wire       [2:0]    _zz__zz_core_negDone_10_34;
  wire       [1:0]    _zz__zz_core_negDone_10_35;
  wire       [1:0]    _zz__zz_core_negDone_10_36;
  wire       [0:0]    _zz__zz_core_negDone_10_37;
  wire       [1:0]    _zz__zz_core_negDone_10_38;
  wire       [0:0]    _zz__zz_core_negDone_10_39;
  wire       [2:0]    _zz__zz_core_negDone_10_40;
  wire       [1:0]    _zz__zz_core_negDone_10_41;
  wire       [1:0]    _zz__zz_core_negDone_10_42;
  wire       [0:0]    _zz__zz_core_negDone_10_43;
  wire       [1:0]    _zz__zz_core_negDone_10_44;
  wire       [0:0]    _zz__zz_core_negDone_10_45;
  wire       [3:0]    _zz__zz_core_negDone_10_46;
  wire       [2:0]    _zz__zz_core_negDone_10_47;
  wire       [2:0]    _zz__zz_core_negDone_10_48;
  wire       [1:0]    _zz__zz_core_negDone_10_49;
  wire       [1:0]    _zz__zz_core_negDone_10_50;
  wire       [0:0]    _zz__zz_core_negDone_10_51;
  wire       [1:0]    _zz__zz_core_negDone_10_52;
  wire       [0:0]    _zz__zz_core_negDone_10_53;
  wire       [2:0]    _zz__zz_core_negDone_10_54;
  wire       [1:0]    _zz__zz_core_negDone_10_55;
  wire       [1:0]    _zz__zz_core_negDone_10_56;
  wire       [0:0]    _zz__zz_core_negDone_10_57;
  wire       [1:0]    _zz__zz_core_negDone_10_58;
  wire       [0:0]    _zz__zz_core_negDone_10_59;
  wire       [7:0]    _zz__zz_core_negDone_10_1_1;
  wire       [7:0]    _zz__zz_core_negDone_10_1_2;
  wire       [7:0]    _zz__zz_core_negDone_10_1_3;
  wire       [4:0]    _zz__zz_core_negDone_11;
  wire       [3:0]    _zz__zz_core_negDone_11_1;
  wire       [3:0]    _zz__zz_core_negDone_11_2;
  wire       [2:0]    _zz__zz_core_negDone_11_3;
  wire       [2:0]    _zz__zz_core_negDone_11_4;
  wire       [1:0]    _zz__zz_core_negDone_11_5;
  wire       [1:0]    _zz__zz_core_negDone_11_6;
  wire       [0:0]    _zz__zz_core_negDone_11_7;
  wire       [1:0]    _zz__zz_core_negDone_11_8;
  wire       [0:0]    _zz__zz_core_negDone_11_9;
  wire       [2:0]    _zz__zz_core_negDone_11_10;
  wire       [1:0]    _zz__zz_core_negDone_11_11;
  wire       [1:0]    _zz__zz_core_negDone_11_12;
  wire       [0:0]    _zz__zz_core_negDone_11_13;
  wire       [1:0]    _zz__zz_core_negDone_11_14;
  wire       [0:0]    _zz__zz_core_negDone_11_15;
  wire       [3:0]    _zz__zz_core_negDone_11_16;
  wire       [2:0]    _zz__zz_core_negDone_11_17;
  wire       [2:0]    _zz__zz_core_negDone_11_18;
  wire       [1:0]    _zz__zz_core_negDone_11_19;
  wire       [1:0]    _zz__zz_core_negDone_11_20;
  wire       [0:0]    _zz__zz_core_negDone_11_21;
  wire       [1:0]    _zz__zz_core_negDone_11_22;
  wire       [0:0]    _zz__zz_core_negDone_11_23;
  wire       [2:0]    _zz__zz_core_negDone_11_24;
  wire       [1:0]    _zz__zz_core_negDone_11_25;
  wire       [1:0]    _zz__zz_core_negDone_11_26;
  wire       [0:0]    _zz__zz_core_negDone_11_27;
  wire       [1:0]    _zz__zz_core_negDone_11_28;
  wire       [0:0]    _zz__zz_core_negDone_11_29;
  wire       [4:0]    _zz__zz_core_negDone_11_30;
  wire       [3:0]    _zz__zz_core_negDone_11_31;
  wire       [3:0]    _zz__zz_core_negDone_11_32;
  wire       [2:0]    _zz__zz_core_negDone_11_33;
  wire       [2:0]    _zz__zz_core_negDone_11_34;
  wire       [1:0]    _zz__zz_core_negDone_11_35;
  wire       [1:0]    _zz__zz_core_negDone_11_36;
  wire       [0:0]    _zz__zz_core_negDone_11_37;
  wire       [1:0]    _zz__zz_core_negDone_11_38;
  wire       [0:0]    _zz__zz_core_negDone_11_39;
  wire       [2:0]    _zz__zz_core_negDone_11_40;
  wire       [1:0]    _zz__zz_core_negDone_11_41;
  wire       [1:0]    _zz__zz_core_negDone_11_42;
  wire       [0:0]    _zz__zz_core_negDone_11_43;
  wire       [1:0]    _zz__zz_core_negDone_11_44;
  wire       [0:0]    _zz__zz_core_negDone_11_45;
  wire       [3:0]    _zz__zz_core_negDone_11_46;
  wire       [2:0]    _zz__zz_core_negDone_11_47;
  wire       [2:0]    _zz__zz_core_negDone_11_48;
  wire       [1:0]    _zz__zz_core_negDone_11_49;
  wire       [1:0]    _zz__zz_core_negDone_11_50;
  wire       [0:0]    _zz__zz_core_negDone_11_51;
  wire       [1:0]    _zz__zz_core_negDone_11_52;
  wire       [0:0]    _zz__zz_core_negDone_11_53;
  wire       [2:0]    _zz__zz_core_negDone_11_54;
  wire       [1:0]    _zz__zz_core_negDone_11_55;
  wire       [1:0]    _zz__zz_core_negDone_11_56;
  wire       [0:0]    _zz__zz_core_negDone_11_57;
  wire       [1:0]    _zz__zz_core_negDone_11_58;
  wire       [0:0]    _zz__zz_core_negDone_11_59;
  wire       [7:0]    _zz__zz_core_negDone_11_1_1;
  wire       [7:0]    _zz__zz_core_negDone_11_1_2;
  wire       [7:0]    _zz__zz_core_negDone_11_1_3;
  wire       [4:0]    _zz__zz_core_negDone_12;
  wire       [3:0]    _zz__zz_core_negDone_12_1;
  wire       [3:0]    _zz__zz_core_negDone_12_2;
  wire       [2:0]    _zz__zz_core_negDone_12_3;
  wire       [2:0]    _zz__zz_core_negDone_12_4;
  wire       [1:0]    _zz__zz_core_negDone_12_5;
  wire       [1:0]    _zz__zz_core_negDone_12_6;
  wire       [0:0]    _zz__zz_core_negDone_12_7;
  wire       [1:0]    _zz__zz_core_negDone_12_8;
  wire       [0:0]    _zz__zz_core_negDone_12_9;
  wire       [2:0]    _zz__zz_core_negDone_12_10;
  wire       [1:0]    _zz__zz_core_negDone_12_11;
  wire       [1:0]    _zz__zz_core_negDone_12_12;
  wire       [0:0]    _zz__zz_core_negDone_12_13;
  wire       [1:0]    _zz__zz_core_negDone_12_14;
  wire       [0:0]    _zz__zz_core_negDone_12_15;
  wire       [3:0]    _zz__zz_core_negDone_12_16;
  wire       [2:0]    _zz__zz_core_negDone_12_17;
  wire       [2:0]    _zz__zz_core_negDone_12_18;
  wire       [1:0]    _zz__zz_core_negDone_12_19;
  wire       [1:0]    _zz__zz_core_negDone_12_20;
  wire       [0:0]    _zz__zz_core_negDone_12_21;
  wire       [1:0]    _zz__zz_core_negDone_12_22;
  wire       [0:0]    _zz__zz_core_negDone_12_23;
  wire       [2:0]    _zz__zz_core_negDone_12_24;
  wire       [1:0]    _zz__zz_core_negDone_12_25;
  wire       [1:0]    _zz__zz_core_negDone_12_26;
  wire       [0:0]    _zz__zz_core_negDone_12_27;
  wire       [1:0]    _zz__zz_core_negDone_12_28;
  wire       [0:0]    _zz__zz_core_negDone_12_29;
  wire       [4:0]    _zz__zz_core_negDone_12_30;
  wire       [3:0]    _zz__zz_core_negDone_12_31;
  wire       [3:0]    _zz__zz_core_negDone_12_32;
  wire       [2:0]    _zz__zz_core_negDone_12_33;
  wire       [2:0]    _zz__zz_core_negDone_12_34;
  wire       [1:0]    _zz__zz_core_negDone_12_35;
  wire       [1:0]    _zz__zz_core_negDone_12_36;
  wire       [0:0]    _zz__zz_core_negDone_12_37;
  wire       [1:0]    _zz__zz_core_negDone_12_38;
  wire       [0:0]    _zz__zz_core_negDone_12_39;
  wire       [2:0]    _zz__zz_core_negDone_12_40;
  wire       [1:0]    _zz__zz_core_negDone_12_41;
  wire       [1:0]    _zz__zz_core_negDone_12_42;
  wire       [0:0]    _zz__zz_core_negDone_12_43;
  wire       [1:0]    _zz__zz_core_negDone_12_44;
  wire       [0:0]    _zz__zz_core_negDone_12_45;
  wire       [3:0]    _zz__zz_core_negDone_12_46;
  wire       [2:0]    _zz__zz_core_negDone_12_47;
  wire       [2:0]    _zz__zz_core_negDone_12_48;
  wire       [1:0]    _zz__zz_core_negDone_12_49;
  wire       [1:0]    _zz__zz_core_negDone_12_50;
  wire       [0:0]    _zz__zz_core_negDone_12_51;
  wire       [1:0]    _zz__zz_core_negDone_12_52;
  wire       [0:0]    _zz__zz_core_negDone_12_53;
  wire       [2:0]    _zz__zz_core_negDone_12_54;
  wire       [1:0]    _zz__zz_core_negDone_12_55;
  wire       [1:0]    _zz__zz_core_negDone_12_56;
  wire       [0:0]    _zz__zz_core_negDone_12_57;
  wire       [1:0]    _zz__zz_core_negDone_12_58;
  wire       [0:0]    _zz__zz_core_negDone_12_59;
  wire       [7:0]    _zz__zz_core_negDone_12_1_1;
  wire       [7:0]    _zz__zz_core_negDone_12_1_2;
  wire       [7:0]    _zz__zz_core_negDone_12_1_3;
  wire       [4:0]    _zz__zz_core_negDone_13;
  wire       [3:0]    _zz__zz_core_negDone_13_1;
  wire       [3:0]    _zz__zz_core_negDone_13_2;
  wire       [2:0]    _zz__zz_core_negDone_13_3;
  wire       [2:0]    _zz__zz_core_negDone_13_4;
  wire       [1:0]    _zz__zz_core_negDone_13_5;
  wire       [1:0]    _zz__zz_core_negDone_13_6;
  wire       [0:0]    _zz__zz_core_negDone_13_7;
  wire       [1:0]    _zz__zz_core_negDone_13_8;
  wire       [0:0]    _zz__zz_core_negDone_13_9;
  wire       [2:0]    _zz__zz_core_negDone_13_10;
  wire       [1:0]    _zz__zz_core_negDone_13_11;
  wire       [1:0]    _zz__zz_core_negDone_13_12;
  wire       [0:0]    _zz__zz_core_negDone_13_13;
  wire       [1:0]    _zz__zz_core_negDone_13_14;
  wire       [0:0]    _zz__zz_core_negDone_13_15;
  wire       [3:0]    _zz__zz_core_negDone_13_16;
  wire       [2:0]    _zz__zz_core_negDone_13_17;
  wire       [2:0]    _zz__zz_core_negDone_13_18;
  wire       [1:0]    _zz__zz_core_negDone_13_19;
  wire       [1:0]    _zz__zz_core_negDone_13_20;
  wire       [0:0]    _zz__zz_core_negDone_13_21;
  wire       [1:0]    _zz__zz_core_negDone_13_22;
  wire       [0:0]    _zz__zz_core_negDone_13_23;
  wire       [2:0]    _zz__zz_core_negDone_13_24;
  wire       [1:0]    _zz__zz_core_negDone_13_25;
  wire       [1:0]    _zz__zz_core_negDone_13_26;
  wire       [0:0]    _zz__zz_core_negDone_13_27;
  wire       [1:0]    _zz__zz_core_negDone_13_28;
  wire       [0:0]    _zz__zz_core_negDone_13_29;
  wire       [4:0]    _zz__zz_core_negDone_13_30;
  wire       [3:0]    _zz__zz_core_negDone_13_31;
  wire       [3:0]    _zz__zz_core_negDone_13_32;
  wire       [2:0]    _zz__zz_core_negDone_13_33;
  wire       [2:0]    _zz__zz_core_negDone_13_34;
  wire       [1:0]    _zz__zz_core_negDone_13_35;
  wire       [1:0]    _zz__zz_core_negDone_13_36;
  wire       [0:0]    _zz__zz_core_negDone_13_37;
  wire       [1:0]    _zz__zz_core_negDone_13_38;
  wire       [0:0]    _zz__zz_core_negDone_13_39;
  wire       [2:0]    _zz__zz_core_negDone_13_40;
  wire       [1:0]    _zz__zz_core_negDone_13_41;
  wire       [1:0]    _zz__zz_core_negDone_13_42;
  wire       [0:0]    _zz__zz_core_negDone_13_43;
  wire       [1:0]    _zz__zz_core_negDone_13_44;
  wire       [0:0]    _zz__zz_core_negDone_13_45;
  wire       [3:0]    _zz__zz_core_negDone_13_46;
  wire       [2:0]    _zz__zz_core_negDone_13_47;
  wire       [2:0]    _zz__zz_core_negDone_13_48;
  wire       [1:0]    _zz__zz_core_negDone_13_49;
  wire       [1:0]    _zz__zz_core_negDone_13_50;
  wire       [0:0]    _zz__zz_core_negDone_13_51;
  wire       [1:0]    _zz__zz_core_negDone_13_52;
  wire       [0:0]    _zz__zz_core_negDone_13_53;
  wire       [2:0]    _zz__zz_core_negDone_13_54;
  wire       [1:0]    _zz__zz_core_negDone_13_55;
  wire       [1:0]    _zz__zz_core_negDone_13_56;
  wire       [0:0]    _zz__zz_core_negDone_13_57;
  wire       [1:0]    _zz__zz_core_negDone_13_58;
  wire       [0:0]    _zz__zz_core_negDone_13_59;
  wire       [7:0]    _zz__zz_core_negDone_13_1_1;
  wire       [7:0]    _zz__zz_core_negDone_13_1_2;
  wire       [7:0]    _zz__zz_core_negDone_13_1_3;
  wire       [4:0]    _zz__zz_core_negDone_14;
  wire       [3:0]    _zz__zz_core_negDone_14_1;
  wire       [3:0]    _zz__zz_core_negDone_14_2;
  wire       [2:0]    _zz__zz_core_negDone_14_3;
  wire       [2:0]    _zz__zz_core_negDone_14_4;
  wire       [1:0]    _zz__zz_core_negDone_14_5;
  wire       [1:0]    _zz__zz_core_negDone_14_6;
  wire       [0:0]    _zz__zz_core_negDone_14_7;
  wire       [1:0]    _zz__zz_core_negDone_14_8;
  wire       [0:0]    _zz__zz_core_negDone_14_9;
  wire       [2:0]    _zz__zz_core_negDone_14_10;
  wire       [1:0]    _zz__zz_core_negDone_14_11;
  wire       [1:0]    _zz__zz_core_negDone_14_12;
  wire       [0:0]    _zz__zz_core_negDone_14_13;
  wire       [1:0]    _zz__zz_core_negDone_14_14;
  wire       [0:0]    _zz__zz_core_negDone_14_15;
  wire       [3:0]    _zz__zz_core_negDone_14_16;
  wire       [2:0]    _zz__zz_core_negDone_14_17;
  wire       [2:0]    _zz__zz_core_negDone_14_18;
  wire       [1:0]    _zz__zz_core_negDone_14_19;
  wire       [1:0]    _zz__zz_core_negDone_14_20;
  wire       [0:0]    _zz__zz_core_negDone_14_21;
  wire       [1:0]    _zz__zz_core_negDone_14_22;
  wire       [0:0]    _zz__zz_core_negDone_14_23;
  wire       [2:0]    _zz__zz_core_negDone_14_24;
  wire       [1:0]    _zz__zz_core_negDone_14_25;
  wire       [1:0]    _zz__zz_core_negDone_14_26;
  wire       [0:0]    _zz__zz_core_negDone_14_27;
  wire       [1:0]    _zz__zz_core_negDone_14_28;
  wire       [0:0]    _zz__zz_core_negDone_14_29;
  wire       [4:0]    _zz__zz_core_negDone_14_30;
  wire       [3:0]    _zz__zz_core_negDone_14_31;
  wire       [3:0]    _zz__zz_core_negDone_14_32;
  wire       [2:0]    _zz__zz_core_negDone_14_33;
  wire       [2:0]    _zz__zz_core_negDone_14_34;
  wire       [1:0]    _zz__zz_core_negDone_14_35;
  wire       [1:0]    _zz__zz_core_negDone_14_36;
  wire       [0:0]    _zz__zz_core_negDone_14_37;
  wire       [1:0]    _zz__zz_core_negDone_14_38;
  wire       [0:0]    _zz__zz_core_negDone_14_39;
  wire       [2:0]    _zz__zz_core_negDone_14_40;
  wire       [1:0]    _zz__zz_core_negDone_14_41;
  wire       [1:0]    _zz__zz_core_negDone_14_42;
  wire       [0:0]    _zz__zz_core_negDone_14_43;
  wire       [1:0]    _zz__zz_core_negDone_14_44;
  wire       [0:0]    _zz__zz_core_negDone_14_45;
  wire       [3:0]    _zz__zz_core_negDone_14_46;
  wire       [2:0]    _zz__zz_core_negDone_14_47;
  wire       [2:0]    _zz__zz_core_negDone_14_48;
  wire       [1:0]    _zz__zz_core_negDone_14_49;
  wire       [1:0]    _zz__zz_core_negDone_14_50;
  wire       [0:0]    _zz__zz_core_negDone_14_51;
  wire       [1:0]    _zz__zz_core_negDone_14_52;
  wire       [0:0]    _zz__zz_core_negDone_14_53;
  wire       [2:0]    _zz__zz_core_negDone_14_54;
  wire       [1:0]    _zz__zz_core_negDone_14_55;
  wire       [1:0]    _zz__zz_core_negDone_14_56;
  wire       [0:0]    _zz__zz_core_negDone_14_57;
  wire       [1:0]    _zz__zz_core_negDone_14_58;
  wire       [0:0]    _zz__zz_core_negDone_14_59;
  wire       [7:0]    _zz__zz_core_negDone_14_1_1;
  wire       [7:0]    _zz__zz_core_negDone_14_1_2;
  wire       [7:0]    _zz__zz_core_negDone_14_1_3;
  wire       [4:0]    _zz__zz_core_negDone_15;
  wire       [3:0]    _zz__zz_core_negDone_15_1;
  wire       [3:0]    _zz__zz_core_negDone_15_2;
  wire       [2:0]    _zz__zz_core_negDone_15_3;
  wire       [2:0]    _zz__zz_core_negDone_15_4;
  wire       [1:0]    _zz__zz_core_negDone_15_5;
  wire       [1:0]    _zz__zz_core_negDone_15_6;
  wire       [0:0]    _zz__zz_core_negDone_15_7;
  wire       [1:0]    _zz__zz_core_negDone_15_8;
  wire       [0:0]    _zz__zz_core_negDone_15_9;
  wire       [2:0]    _zz__zz_core_negDone_15_10;
  wire       [1:0]    _zz__zz_core_negDone_15_11;
  wire       [1:0]    _zz__zz_core_negDone_15_12;
  wire       [0:0]    _zz__zz_core_negDone_15_13;
  wire       [1:0]    _zz__zz_core_negDone_15_14;
  wire       [0:0]    _zz__zz_core_negDone_15_15;
  wire       [3:0]    _zz__zz_core_negDone_15_16;
  wire       [2:0]    _zz__zz_core_negDone_15_17;
  wire       [2:0]    _zz__zz_core_negDone_15_18;
  wire       [1:0]    _zz__zz_core_negDone_15_19;
  wire       [1:0]    _zz__zz_core_negDone_15_20;
  wire       [0:0]    _zz__zz_core_negDone_15_21;
  wire       [1:0]    _zz__zz_core_negDone_15_22;
  wire       [0:0]    _zz__zz_core_negDone_15_23;
  wire       [2:0]    _zz__zz_core_negDone_15_24;
  wire       [1:0]    _zz__zz_core_negDone_15_25;
  wire       [1:0]    _zz__zz_core_negDone_15_26;
  wire       [0:0]    _zz__zz_core_negDone_15_27;
  wire       [1:0]    _zz__zz_core_negDone_15_28;
  wire       [0:0]    _zz__zz_core_negDone_15_29;
  wire       [4:0]    _zz__zz_core_negDone_15_30;
  wire       [3:0]    _zz__zz_core_negDone_15_31;
  wire       [3:0]    _zz__zz_core_negDone_15_32;
  wire       [2:0]    _zz__zz_core_negDone_15_33;
  wire       [2:0]    _zz__zz_core_negDone_15_34;
  wire       [1:0]    _zz__zz_core_negDone_15_35;
  wire       [1:0]    _zz__zz_core_negDone_15_36;
  wire       [0:0]    _zz__zz_core_negDone_15_37;
  wire       [1:0]    _zz__zz_core_negDone_15_38;
  wire       [0:0]    _zz__zz_core_negDone_15_39;
  wire       [2:0]    _zz__zz_core_negDone_15_40;
  wire       [1:0]    _zz__zz_core_negDone_15_41;
  wire       [1:0]    _zz__zz_core_negDone_15_42;
  wire       [0:0]    _zz__zz_core_negDone_15_43;
  wire       [1:0]    _zz__zz_core_negDone_15_44;
  wire       [0:0]    _zz__zz_core_negDone_15_45;
  wire       [3:0]    _zz__zz_core_negDone_15_46;
  wire       [2:0]    _zz__zz_core_negDone_15_47;
  wire       [2:0]    _zz__zz_core_negDone_15_48;
  wire       [1:0]    _zz__zz_core_negDone_15_49;
  wire       [1:0]    _zz__zz_core_negDone_15_50;
  wire       [0:0]    _zz__zz_core_negDone_15_51;
  wire       [1:0]    _zz__zz_core_negDone_15_52;
  wire       [0:0]    _zz__zz_core_negDone_15_53;
  wire       [2:0]    _zz__zz_core_negDone_15_54;
  wire       [1:0]    _zz__zz_core_negDone_15_55;
  wire       [1:0]    _zz__zz_core_negDone_15_56;
  wire       [0:0]    _zz__zz_core_negDone_15_57;
  wire       [1:0]    _zz__zz_core_negDone_15_58;
  wire       [0:0]    _zz__zz_core_negDone_15_59;
  wire       [7:0]    _zz__zz_core_negDone_15_1_1;
  wire       [7:0]    _zz__zz_core_negDone_15_1_2;
  wire       [7:0]    _zz__zz_core_negDone_15_1_3;
  wire       [23:0]   _zz_B;
  wire       [16:0]   _zz_B_1;
  wire       [23:0]   _zz_A;
  wire       [16:0]   _zz_A_1;
  wire       [23:0]   _zz_C_64;
  wire       [16:0]   _zz_C_65;
  wire       [23:0]   _zz_C_66;
  wire       [16:0]   _zz_C_67;
  wire       [23:0]   _zz_B_2;
  wire       [16:0]   _zz_B_3;
  wire       [23:0]   _zz_A_2;
  wire       [16:0]   _zz_A_3;
  wire       [23:0]   _zz_C_68;
  wire       [16:0]   _zz_C_69;
  wire       [23:0]   _zz_C_70;
  wire       [16:0]   _zz_C_71;
  wire       [23:0]   _zz_B_4;
  wire       [16:0]   _zz_B_5;
  wire       [23:0]   _zz_A_4;
  wire       [16:0]   _zz_A_5;
  wire       [23:0]   _zz_C_72;
  wire       [16:0]   _zz_C_73;
  wire       [23:0]   _zz_C_74;
  wire       [16:0]   _zz_C_75;
  wire       [23:0]   _zz_B_6;
  wire       [16:0]   _zz_B_7;
  wire       [23:0]   _zz_A_6;
  wire       [16:0]   _zz_A_7;
  wire       [23:0]   _zz_C_76;
  wire       [16:0]   _zz_C_77;
  wire       [23:0]   _zz_C_78;
  wire       [16:0]   _zz_C_79;
  wire       [23:0]   _zz_B_8;
  wire       [16:0]   _zz_B_9;
  wire       [23:0]   _zz_A_8;
  wire       [16:0]   _zz_A_9;
  wire       [23:0]   _zz_C_80;
  wire       [16:0]   _zz_C_81;
  wire       [23:0]   _zz_C_82;
  wire       [16:0]   _zz_C_83;
  wire       [23:0]   _zz_B_10;
  wire       [16:0]   _zz_B_11;
  wire       [23:0]   _zz_A_10;
  wire       [16:0]   _zz_A_11;
  wire       [23:0]   _zz_C_84;
  wire       [16:0]   _zz_C_85;
  wire       [23:0]   _zz_C_86;
  wire       [16:0]   _zz_C_87;
  wire       [23:0]   _zz_B_12;
  wire       [16:0]   _zz_B_13;
  wire       [23:0]   _zz_A_12;
  wire       [16:0]   _zz_A_13;
  wire       [23:0]   _zz_C_88;
  wire       [16:0]   _zz_C_89;
  wire       [23:0]   _zz_C_90;
  wire       [16:0]   _zz_C_91;
  wire       [23:0]   _zz_B_14;
  wire       [16:0]   _zz_B_15;
  wire       [23:0]   _zz_A_14;
  wire       [16:0]   _zz_A_15;
  wire       [23:0]   _zz_C_92;
  wire       [16:0]   _zz_C_93;
  wire       [23:0]   _zz_C_94;
  wire       [16:0]   _zz_C_95;
  wire       [23:0]   _zz_B_16;
  wire       [16:0]   _zz_B_17;
  wire       [23:0]   _zz_A_16;
  wire       [16:0]   _zz_A_17;
  wire       [23:0]   _zz_C_96;
  wire       [16:0]   _zz_C_97;
  wire       [23:0]   _zz_C_98;
  wire       [16:0]   _zz_C_99;
  wire       [23:0]   _zz_B_18;
  wire       [16:0]   _zz_B_19;
  wire       [23:0]   _zz_A_18;
  wire       [16:0]   _zz_A_19;
  wire       [23:0]   _zz_C_100;
  wire       [16:0]   _zz_C_101;
  wire       [23:0]   _zz_C_102;
  wire       [16:0]   _zz_C_103;
  wire       [23:0]   _zz_B_20;
  wire       [16:0]   _zz_B_21;
  wire       [23:0]   _zz_A_20;
  wire       [16:0]   _zz_A_21;
  wire       [23:0]   _zz_C_104;
  wire       [16:0]   _zz_C_105;
  wire       [23:0]   _zz_C_106;
  wire       [16:0]   _zz_C_107;
  wire       [23:0]   _zz_B_22;
  wire       [16:0]   _zz_B_23;
  wire       [23:0]   _zz_A_22;
  wire       [16:0]   _zz_A_23;
  wire       [23:0]   _zz_C_108;
  wire       [16:0]   _zz_C_109;
  wire       [23:0]   _zz_C_110;
  wire       [16:0]   _zz_C_111;
  wire       [23:0]   _zz_B_24;
  wire       [16:0]   _zz_B_25;
  wire       [23:0]   _zz_A_24;
  wire       [16:0]   _zz_A_25;
  wire       [23:0]   _zz_C_112;
  wire       [16:0]   _zz_C_113;
  wire       [23:0]   _zz_C_114;
  wire       [16:0]   _zz_C_115;
  wire       [23:0]   _zz_B_26;
  wire       [16:0]   _zz_B_27;
  wire       [23:0]   _zz_A_26;
  wire       [16:0]   _zz_A_27;
  wire       [23:0]   _zz_C_116;
  wire       [16:0]   _zz_C_117;
  wire       [23:0]   _zz_C_118;
  wire       [16:0]   _zz_C_119;
  wire       [23:0]   _zz_B_28;
  wire       [16:0]   _zz_B_29;
  wire       [23:0]   _zz_A_28;
  wire       [16:0]   _zz_A_29;
  wire       [23:0]   _zz_C_120;
  wire       [16:0]   _zz_C_121;
  wire       [23:0]   _zz_C_122;
  wire       [16:0]   _zz_C_123;
  wire       [23:0]   _zz_B_30;
  wire       [16:0]   _zz_B_31;
  wire       [23:0]   _zz_A_30;
  wire       [16:0]   _zz_A_31;
  wire       [23:0]   _zz_C_124;
  wire       [16:0]   _zz_C_125;
  wire       [23:0]   _zz_C_126;
  wire       [16:0]   _zz_C_127;
  wire       [23:0]   _zz_B_32;
  wire       [16:0]   _zz_B_33;
  wire       [23:0]   _zz_A_32;
  wire       [16:0]   _zz_A_33;
  wire       [23:0]   _zz_C_128;
  wire       [16:0]   _zz_C_129;
  wire       [23:0]   _zz_C_130;
  wire       [16:0]   _zz_C_131;
  wire       [23:0]   _zz_B_34;
  wire       [16:0]   _zz_B_35;
  wire       [23:0]   _zz_A_34;
  wire       [16:0]   _zz_A_35;
  wire       [23:0]   _zz_C_132;
  wire       [16:0]   _zz_C_133;
  wire       [23:0]   _zz_C_134;
  wire       [16:0]   _zz_C_135;
  wire       [23:0]   _zz_B_36;
  wire       [16:0]   _zz_B_37;
  wire       [23:0]   _zz_A_36;
  wire       [16:0]   _zz_A_37;
  wire       [23:0]   _zz_C_136;
  wire       [16:0]   _zz_C_137;
  wire       [23:0]   _zz_C_138;
  wire       [16:0]   _zz_C_139;
  wire       [23:0]   _zz_B_38;
  wire       [16:0]   _zz_B_39;
  wire       [23:0]   _zz_A_38;
  wire       [16:0]   _zz_A_39;
  wire       [23:0]   _zz_C_140;
  wire       [16:0]   _zz_C_141;
  wire       [23:0]   _zz_C_142;
  wire       [16:0]   _zz_C_143;
  wire       [23:0]   _zz_B_40;
  wire       [16:0]   _zz_B_41;
  wire       [23:0]   _zz_A_40;
  wire       [16:0]   _zz_A_41;
  wire       [23:0]   _zz_C_144;
  wire       [16:0]   _zz_C_145;
  wire       [23:0]   _zz_C_146;
  wire       [16:0]   _zz_C_147;
  wire       [23:0]   _zz_B_42;
  wire       [16:0]   _zz_B_43;
  wire       [23:0]   _zz_A_42;
  wire       [16:0]   _zz_A_43;
  wire       [23:0]   _zz_C_148;
  wire       [16:0]   _zz_C_149;
  wire       [23:0]   _zz_C_150;
  wire       [16:0]   _zz_C_151;
  wire       [23:0]   _zz_B_44;
  wire       [16:0]   _zz_B_45;
  wire       [23:0]   _zz_A_44;
  wire       [16:0]   _zz_A_45;
  wire       [23:0]   _zz_C_152;
  wire       [16:0]   _zz_C_153;
  wire       [23:0]   _zz_C_154;
  wire       [16:0]   _zz_C_155;
  wire       [23:0]   _zz_B_46;
  wire       [16:0]   _zz_B_47;
  wire       [23:0]   _zz_A_46;
  wire       [16:0]   _zz_A_47;
  wire       [23:0]   _zz_C_156;
  wire       [16:0]   _zz_C_157;
  wire       [23:0]   _zz_C_158;
  wire       [16:0]   _zz_C_159;
  wire       [23:0]   _zz_B_48;
  wire       [16:0]   _zz_B_49;
  wire       [23:0]   _zz_A_48;
  wire       [16:0]   _zz_A_49;
  wire       [23:0]   _zz_C_160;
  wire       [16:0]   _zz_C_161;
  wire       [23:0]   _zz_C_162;
  wire       [16:0]   _zz_C_163;
  wire       [23:0]   _zz_B_50;
  wire       [16:0]   _zz_B_51;
  wire       [23:0]   _zz_A_50;
  wire       [16:0]   _zz_A_51;
  wire       [23:0]   _zz_C_164;
  wire       [16:0]   _zz_C_165;
  wire       [23:0]   _zz_C_166;
  wire       [16:0]   _zz_C_167;
  wire       [23:0]   _zz_B_52;
  wire       [16:0]   _zz_B_53;
  wire       [23:0]   _zz_A_52;
  wire       [16:0]   _zz_A_53;
  wire       [23:0]   _zz_C_168;
  wire       [16:0]   _zz_C_169;
  wire       [23:0]   _zz_C_170;
  wire       [16:0]   _zz_C_171;
  wire       [23:0]   _zz_B_54;
  wire       [16:0]   _zz_B_55;
  wire       [23:0]   _zz_A_54;
  wire       [16:0]   _zz_A_55;
  wire       [23:0]   _zz_C_172;
  wire       [16:0]   _zz_C_173;
  wire       [23:0]   _zz_C_174;
  wire       [16:0]   _zz_C_175;
  wire       [23:0]   _zz_B_56;
  wire       [16:0]   _zz_B_57;
  wire       [23:0]   _zz_A_56;
  wire       [16:0]   _zz_A_57;
  wire       [23:0]   _zz_C_176;
  wire       [16:0]   _zz_C_177;
  wire       [23:0]   _zz_C_178;
  wire       [16:0]   _zz_C_179;
  wire       [23:0]   _zz_B_58;
  wire       [16:0]   _zz_B_59;
  wire       [23:0]   _zz_A_58;
  wire       [16:0]   _zz_A_59;
  wire       [23:0]   _zz_C_180;
  wire       [16:0]   _zz_C_181;
  wire       [23:0]   _zz_C_182;
  wire       [16:0]   _zz_C_183;
  wire       [23:0]   _zz_B_60;
  wire       [16:0]   _zz_B_61;
  wire       [23:0]   _zz_A_60;
  wire       [16:0]   _zz_A_61;
  wire       [23:0]   _zz_C_184;
  wire       [16:0]   _zz_C_185;
  wire       [23:0]   _zz_C_186;
  wire       [16:0]   _zz_C_187;
  wire       [23:0]   _zz_B_62;
  wire       [16:0]   _zz_B_63;
  wire       [23:0]   _zz_A_62;
  wire       [16:0]   _zz_A_63;
  wire       [23:0]   _zz_C_188;
  wire       [16:0]   _zz_C_189;
  wire       [23:0]   _zz_C_190;
  wire       [16:0]   _zz_C_191;
  wire       [23:0]   _zz_B_64;
  wire       [16:0]   _zz_B_65;
  wire       [23:0]   _zz_A_64;
  wire       [16:0]   _zz_A_65;
  wire       [23:0]   _zz_C_192;
  wire       [16:0]   _zz_C_193;
  wire       [23:0]   _zz_C_194;
  wire       [16:0]   _zz_C_195;
  wire       [23:0]   _zz_B_66;
  wire       [16:0]   _zz_B_67;
  wire       [23:0]   _zz_A_66;
  wire       [16:0]   _zz_A_67;
  wire       [23:0]   _zz_C_196;
  wire       [16:0]   _zz_C_197;
  wire       [23:0]   _zz_C_198;
  wire       [16:0]   _zz_C_199;
  wire       [23:0]   _zz_B_68;
  wire       [16:0]   _zz_B_69;
  wire       [23:0]   _zz_A_68;
  wire       [16:0]   _zz_A_69;
  wire       [23:0]   _zz_C_200;
  wire       [16:0]   _zz_C_201;
  wire       [23:0]   _zz_C_202;
  wire       [16:0]   _zz_C_203;
  wire       [23:0]   _zz_B_70;
  wire       [16:0]   _zz_B_71;
  wire       [23:0]   _zz_A_70;
  wire       [16:0]   _zz_A_71;
  wire       [23:0]   _zz_C_204;
  wire       [16:0]   _zz_C_205;
  wire       [23:0]   _zz_C_206;
  wire       [16:0]   _zz_C_207;
  wire       [23:0]   _zz_B_72;
  wire       [16:0]   _zz_B_73;
  wire       [23:0]   _zz_A_72;
  wire       [16:0]   _zz_A_73;
  wire       [23:0]   _zz_C_208;
  wire       [16:0]   _zz_C_209;
  wire       [23:0]   _zz_C_210;
  wire       [16:0]   _zz_C_211;
  wire       [23:0]   _zz_B_74;
  wire       [16:0]   _zz_B_75;
  wire       [23:0]   _zz_A_74;
  wire       [16:0]   _zz_A_75;
  wire       [23:0]   _zz_C_212;
  wire       [16:0]   _zz_C_213;
  wire       [23:0]   _zz_C_214;
  wire       [16:0]   _zz_C_215;
  wire       [23:0]   _zz_B_76;
  wire       [16:0]   _zz_B_77;
  wire       [23:0]   _zz_A_76;
  wire       [16:0]   _zz_A_77;
  wire       [23:0]   _zz_C_216;
  wire       [16:0]   _zz_C_217;
  wire       [23:0]   _zz_C_218;
  wire       [16:0]   _zz_C_219;
  wire       [23:0]   _zz_B_78;
  wire       [16:0]   _zz_B_79;
  wire       [23:0]   _zz_A_78;
  wire       [16:0]   _zz_A_79;
  wire       [23:0]   _zz_C_220;
  wire       [16:0]   _zz_C_221;
  wire       [23:0]   _zz_C_222;
  wire       [16:0]   _zz_C_223;
  wire       [23:0]   _zz_B_80;
  wire       [16:0]   _zz_B_81;
  wire       [23:0]   _zz_A_80;
  wire       [16:0]   _zz_A_81;
  wire       [23:0]   _zz_C_224;
  wire       [16:0]   _zz_C_225;
  wire       [23:0]   _zz_C_226;
  wire       [16:0]   _zz_C_227;
  wire       [23:0]   _zz_B_82;
  wire       [16:0]   _zz_B_83;
  wire       [23:0]   _zz_A_82;
  wire       [16:0]   _zz_A_83;
  wire       [23:0]   _zz_C_228;
  wire       [16:0]   _zz_C_229;
  wire       [23:0]   _zz_C_230;
  wire       [16:0]   _zz_C_231;
  wire       [23:0]   _zz_B_84;
  wire       [16:0]   _zz_B_85;
  wire       [23:0]   _zz_A_84;
  wire       [16:0]   _zz_A_85;
  wire       [23:0]   _zz_C_232;
  wire       [16:0]   _zz_C_233;
  wire       [23:0]   _zz_C_234;
  wire       [16:0]   _zz_C_235;
  wire       [23:0]   _zz_B_86;
  wire       [16:0]   _zz_B_87;
  wire       [23:0]   _zz_A_86;
  wire       [16:0]   _zz_A_87;
  wire       [23:0]   _zz_C_236;
  wire       [16:0]   _zz_C_237;
  wire       [23:0]   _zz_C_238;
  wire       [16:0]   _zz_C_239;
  wire       [23:0]   _zz_B_88;
  wire       [16:0]   _zz_B_89;
  wire       [23:0]   _zz_A_88;
  wire       [16:0]   _zz_A_89;
  wire       [23:0]   _zz_C_240;
  wire       [16:0]   _zz_C_241;
  wire       [23:0]   _zz_C_242;
  wire       [16:0]   _zz_C_243;
  wire       [23:0]   _zz_B_90;
  wire       [16:0]   _zz_B_91;
  wire       [23:0]   _zz_A_90;
  wire       [16:0]   _zz_A_91;
  wire       [23:0]   _zz_C_244;
  wire       [16:0]   _zz_C_245;
  wire       [23:0]   _zz_C_246;
  wire       [16:0]   _zz_C_247;
  wire       [23:0]   _zz_B_92;
  wire       [16:0]   _zz_B_93;
  wire       [23:0]   _zz_A_92;
  wire       [16:0]   _zz_A_93;
  wire       [23:0]   _zz_C_248;
  wire       [16:0]   _zz_C_249;
  wire       [23:0]   _zz_C_250;
  wire       [16:0]   _zz_C_251;
  wire       [23:0]   _zz_B_94;
  wire       [16:0]   _zz_B_95;
  wire       [23:0]   _zz_A_94;
  wire       [16:0]   _zz_A_95;
  wire       [23:0]   _zz_C_252;
  wire       [16:0]   _zz_C_253;
  wire       [23:0]   _zz_C_254;
  wire       [16:0]   _zz_C_255;
  wire       [23:0]   _zz_B_96;
  wire       [16:0]   _zz_B_97;
  wire       [23:0]   _zz_A_96;
  wire       [16:0]   _zz_A_97;
  wire       [23:0]   _zz_C_256;
  wire       [16:0]   _zz_C_257;
  wire       [23:0]   _zz_C_258;
  wire       [16:0]   _zz_C_259;
  wire       [23:0]   _zz_B_98;
  wire       [16:0]   _zz_B_99;
  wire       [23:0]   _zz_A_98;
  wire       [16:0]   _zz_A_99;
  wire       [23:0]   _zz_C_260;
  wire       [16:0]   _zz_C_261;
  wire       [23:0]   _zz_C_262;
  wire       [16:0]   _zz_C_263;
  wire       [23:0]   _zz_B_100;
  wire       [16:0]   _zz_B_101;
  wire       [23:0]   _zz_A_100;
  wire       [16:0]   _zz_A_101;
  wire       [23:0]   _zz_C_264;
  wire       [16:0]   _zz_C_265;
  wire       [23:0]   _zz_C_266;
  wire       [16:0]   _zz_C_267;
  wire       [23:0]   _zz_B_102;
  wire       [16:0]   _zz_B_103;
  wire       [23:0]   _zz_A_102;
  wire       [16:0]   _zz_A_103;
  wire       [23:0]   _zz_C_268;
  wire       [16:0]   _zz_C_269;
  wire       [23:0]   _zz_C_270;
  wire       [16:0]   _zz_C_271;
  wire       [23:0]   _zz_B_104;
  wire       [16:0]   _zz_B_105;
  wire       [23:0]   _zz_A_104;
  wire       [16:0]   _zz_A_105;
  wire       [23:0]   _zz_C_272;
  wire       [16:0]   _zz_C_273;
  wire       [23:0]   _zz_C_274;
  wire       [16:0]   _zz_C_275;
  wire       [23:0]   _zz_B_106;
  wire       [16:0]   _zz_B_107;
  wire       [23:0]   _zz_A_106;
  wire       [16:0]   _zz_A_107;
  wire       [23:0]   _zz_C_276;
  wire       [16:0]   _zz_C_277;
  wire       [23:0]   _zz_C_278;
  wire       [16:0]   _zz_C_279;
  wire       [23:0]   _zz_B_108;
  wire       [16:0]   _zz_B_109;
  wire       [23:0]   _zz_A_108;
  wire       [16:0]   _zz_A_109;
  wire       [23:0]   _zz_C_280;
  wire       [16:0]   _zz_C_281;
  wire       [23:0]   _zz_C_282;
  wire       [16:0]   _zz_C_283;
  wire       [23:0]   _zz_B_110;
  wire       [16:0]   _zz_B_111;
  wire       [23:0]   _zz_A_110;
  wire       [16:0]   _zz_A_111;
  wire       [23:0]   _zz_C_284;
  wire       [16:0]   _zz_C_285;
  wire       [23:0]   _zz_C_286;
  wire       [16:0]   _zz_C_287;
  wire       [23:0]   _zz_B_112;
  wire       [16:0]   _zz_B_113;
  wire       [23:0]   _zz_A_112;
  wire       [16:0]   _zz_A_113;
  wire       [23:0]   _zz_C_288;
  wire       [16:0]   _zz_C_289;
  wire       [23:0]   _zz_C_290;
  wire       [16:0]   _zz_C_291;
  wire       [23:0]   _zz_B_114;
  wire       [16:0]   _zz_B_115;
  wire       [23:0]   _zz_A_114;
  wire       [16:0]   _zz_A_115;
  wire       [23:0]   _zz_C_292;
  wire       [16:0]   _zz_C_293;
  wire       [23:0]   _zz_C_294;
  wire       [16:0]   _zz_C_295;
  wire       [23:0]   _zz_B_116;
  wire       [16:0]   _zz_B_117;
  wire       [23:0]   _zz_A_116;
  wire       [16:0]   _zz_A_117;
  wire       [23:0]   _zz_C_296;
  wire       [16:0]   _zz_C_297;
  wire       [23:0]   _zz_C_298;
  wire       [16:0]   _zz_C_299;
  wire       [23:0]   _zz_B_118;
  wire       [16:0]   _zz_B_119;
  wire       [23:0]   _zz_A_118;
  wire       [16:0]   _zz_A_119;
  wire       [23:0]   _zz_C_300;
  wire       [16:0]   _zz_C_301;
  wire       [23:0]   _zz_C_302;
  wire       [16:0]   _zz_C_303;
  wire       [23:0]   _zz_B_120;
  wire       [16:0]   _zz_B_121;
  wire       [23:0]   _zz_A_120;
  wire       [16:0]   _zz_A_121;
  wire       [23:0]   _zz_C_304;
  wire       [16:0]   _zz_C_305;
  wire       [23:0]   _zz_C_306;
  wire       [16:0]   _zz_C_307;
  wire       [23:0]   _zz_B_122;
  wire       [16:0]   _zz_B_123;
  wire       [23:0]   _zz_A_122;
  wire       [16:0]   _zz_A_123;
  wire       [23:0]   _zz_C_308;
  wire       [16:0]   _zz_C_309;
  wire       [23:0]   _zz_C_310;
  wire       [16:0]   _zz_C_311;
  wire       [23:0]   _zz_B_124;
  wire       [16:0]   _zz_B_125;
  wire       [23:0]   _zz_A_124;
  wire       [16:0]   _zz_A_125;
  wire       [23:0]   _zz_C_312;
  wire       [16:0]   _zz_C_313;
  wire       [23:0]   _zz_C_314;
  wire       [16:0]   _zz_C_315;
  wire       [23:0]   _zz_B_126;
  wire       [16:0]   _zz_B_127;
  wire       [23:0]   _zz_A_126;
  wire       [16:0]   _zz_A_127;
  wire       [23:0]   _zz_C_316;
  wire       [16:0]   _zz_C_317;
  wire       [23:0]   _zz_C_318;
  wire       [16:0]   _zz_C_319;
  wire       [23:0]   _zz_core_outData_0;
  wire       [23:0]   _zz_core_outData_0_1;
  wire       [23:0]   _zz_core_outData_1;
  wire       [23:0]   _zz_core_outData_1_1;
  wire       [23:0]   _zz_core_outData_2;
  wire       [23:0]   _zz_core_outData_2_1;
  wire       [23:0]   _zz_core_outData_3;
  wire       [23:0]   _zz_core_outData_3_1;
  wire       [23:0]   _zz_core_outData_4;
  wire       [23:0]   _zz_core_outData_4_1;
  wire       [23:0]   _zz_core_outData_5;
  wire       [23:0]   _zz_core_outData_5_1;
  wire       [23:0]   _zz_core_outData_6;
  wire       [23:0]   _zz_core_outData_6_1;
  wire       [23:0]   _zz_core_outData_7;
  wire       [23:0]   _zz_core_outData_7_1;
  wire       [23:0]   _zz_core_outData_8;
  wire       [23:0]   _zz_core_outData_8_1;
  wire       [23:0]   _zz_core_outData_9;
  wire       [23:0]   _zz_core_outData_9_1;
  wire       [23:0]   _zz_core_outData_10;
  wire       [23:0]   _zz_core_outData_10_1;
  wire       [23:0]   _zz_core_outData_11;
  wire       [23:0]   _zz_core_outData_11_1;
  wire       [23:0]   _zz_core_outData_12;
  wire       [23:0]   _zz_core_outData_12_1;
  wire       [23:0]   _zz_core_outData_13;
  wire       [23:0]   _zz_core_outData_13_1;
  wire       [23:0]   _zz_core_outData_14;
  wire       [23:0]   _zz_core_outData_14_1;
  wire       [23:0]   _zz_core_outData_15;
  wire       [23:0]   _zz_core_outData_15_1;
  wire       [119:0]  _zz_out_data;
  wire       [23:0]   _zz_out_data_1;
  wire                core_take;
  reg        [2:0]    core_step;
  (* shreg_extract = "no" *) reg        [511:0]  core_preAct;
  (* shreg_extract = "no" *) reg        [511:0]  core_preW;
  (* shreg_extract = "no" *) reg                 core_validD_1;
  (* shreg_extract = "no" *) reg                 core_validD_2;
  (* shreg_extract = "no" *) reg                 core_validD_3;
  (* shreg_extract = "no" *) reg                 core_validD_4;
  (* shreg_extract = "no" *) reg                 core_validD_5;
  (* shreg_extract = "no" *) reg                 core_validD_6;
  (* shreg_extract = "no" *) reg                 core_validD_7;
  wire                core_firstD_0;
  (* shreg_extract = "no" *) reg                 core_firstD_1;
  (* shreg_extract = "no" *) reg                 core_firstD_2;
  (* shreg_extract = "no" *) reg                 core_firstD_3;
  (* shreg_extract = "no" *) reg                 core_firstD_4;
  (* shreg_extract = "no" *) reg                 core_firstD_5;
  wire                core_lastD_0;
  (* shreg_extract = "no" *) reg                 core_lastD_1;
  (* shreg_extract = "no" *) reg                 core_lastD_2;
  (* shreg_extract = "no" *) reg                 core_lastD_3;
  (* shreg_extract = "no" *) reg                 core_lastD_4;
  (* shreg_extract = "no" *) reg                 core_lastD_5;
  (* shreg_extract = "no" *) reg                 core_lastD_6;
  (* shreg_extract = "no" *) reg                 core_lastD_7;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_0;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_0;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_1;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_1;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_2;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_2;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_3;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_3;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_4;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_4;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_5;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_5;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_6;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_6;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_7;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_7;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_8;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_8;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_9;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_9;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_10;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_10;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_11;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_11;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_12;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_12;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_13;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_13;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_14;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_14;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sPlusStage2_15;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_15;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_0;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_0;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_1;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_1;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_2;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_2;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_3;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_3;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_4;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_4;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_5;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_5;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_6;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_6;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_7;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_7;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_8;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_8;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_9;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_9;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_10;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_10;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_11;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_11;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_12;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_12;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_13;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_13;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_14;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_14;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusStage2_15;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_15;
  wire                _zz_core_pairCodeStage2_0_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_0;
  wire                _zz_core_pairCodeStage2_0_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_1;
  wire                _zz_core_pairCodeStage2_0_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_2;
  wire                _zz_core_pairCodeStage2_0_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_3;
  wire                _zz_core_pairCodeStage2_0_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_4;
  wire                _zz_core_pairCodeStage2_0_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_5;
  wire                _zz_core_pairCodeStage2_0_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_6;
  wire                _zz_core_pairCodeStage2_0_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_7;
  wire                _zz_core_pairCodeStage2_0_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_8;
  wire                _zz_core_pairCodeStage2_0_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_9;
  wire                _zz_core_pairCodeStage2_0_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_10;
  wire                _zz_core_pairCodeStage2_0_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_11;
  wire                _zz_core_pairCodeStage2_0_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_12;
  wire                _zz_core_pairCodeStage2_0_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_13;
  wire                _zz_core_pairCodeStage2_0_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_14;
  wire                _zz_core_pairCodeStage2_0_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_15;
  wire                _zz_core_pairCodeStage2_1_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_0;
  wire                _zz_core_pairCodeStage2_1_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_1;
  wire                _zz_core_pairCodeStage2_1_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_2;
  wire                _zz_core_pairCodeStage2_1_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_3;
  wire                _zz_core_pairCodeStage2_1_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_4;
  wire                _zz_core_pairCodeStage2_1_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_5;
  wire                _zz_core_pairCodeStage2_1_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_6;
  wire                _zz_core_pairCodeStage2_1_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_7;
  wire                _zz_core_pairCodeStage2_1_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_8;
  wire                _zz_core_pairCodeStage2_1_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_9;
  wire                _zz_core_pairCodeStage2_1_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_10;
  wire                _zz_core_pairCodeStage2_1_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_11;
  wire                _zz_core_pairCodeStage2_1_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_12;
  wire                _zz_core_pairCodeStage2_1_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_13;
  wire                _zz_core_pairCodeStage2_1_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_14;
  wire                _zz_core_pairCodeStage2_1_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_15;
  wire                _zz_core_pairCodeStage2_2_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_0;
  wire                _zz_core_pairCodeStage2_2_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_1;
  wire                _zz_core_pairCodeStage2_2_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_2;
  wire                _zz_core_pairCodeStage2_2_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_3;
  wire                _zz_core_pairCodeStage2_2_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_4;
  wire                _zz_core_pairCodeStage2_2_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_5;
  wire                _zz_core_pairCodeStage2_2_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_6;
  wire                _zz_core_pairCodeStage2_2_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_7;
  wire                _zz_core_pairCodeStage2_2_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_8;
  wire                _zz_core_pairCodeStage2_2_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_9;
  wire                _zz_core_pairCodeStage2_2_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_10;
  wire                _zz_core_pairCodeStage2_2_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_11;
  wire                _zz_core_pairCodeStage2_2_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_12;
  wire                _zz_core_pairCodeStage2_2_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_13;
  wire                _zz_core_pairCodeStage2_2_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_14;
  wire                _zz_core_pairCodeStage2_2_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_15;
  wire                _zz_core_pairCodeStage2_3_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_0;
  wire                _zz_core_pairCodeStage2_3_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_1;
  wire                _zz_core_pairCodeStage2_3_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_2;
  wire                _zz_core_pairCodeStage2_3_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_3;
  wire                _zz_core_pairCodeStage2_3_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_4;
  wire                _zz_core_pairCodeStage2_3_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_5;
  wire                _zz_core_pairCodeStage2_3_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_6;
  wire                _zz_core_pairCodeStage2_3_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_7;
  wire                _zz_core_pairCodeStage2_3_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_8;
  wire                _zz_core_pairCodeStage2_3_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_9;
  wire                _zz_core_pairCodeStage2_3_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_10;
  wire                _zz_core_pairCodeStage2_3_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_11;
  wire                _zz_core_pairCodeStage2_3_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_12;
  wire                _zz_core_pairCodeStage2_3_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_13;
  wire                _zz_core_pairCodeStage2_3_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_14;
  wire                _zz_core_pairCodeStage2_3_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_15;
  wire                _zz_core_pairCodeStage2_4_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_0;
  wire                _zz_core_pairCodeStage2_4_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_1;
  wire                _zz_core_pairCodeStage2_4_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_2;
  wire                _zz_core_pairCodeStage2_4_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_3;
  wire                _zz_core_pairCodeStage2_4_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_4;
  wire                _zz_core_pairCodeStage2_4_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_5;
  wire                _zz_core_pairCodeStage2_4_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_6;
  wire                _zz_core_pairCodeStage2_4_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_7;
  wire                _zz_core_pairCodeStage2_4_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_8;
  wire                _zz_core_pairCodeStage2_4_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_9;
  wire                _zz_core_pairCodeStage2_4_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_10;
  wire                _zz_core_pairCodeStage2_4_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_11;
  wire                _zz_core_pairCodeStage2_4_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_12;
  wire                _zz_core_pairCodeStage2_4_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_13;
  wire                _zz_core_pairCodeStage2_4_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_14;
  wire                _zz_core_pairCodeStage2_4_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_15;
  wire                _zz_core_pairCodeStage2_5_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_0;
  wire                _zz_core_pairCodeStage2_5_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_1;
  wire                _zz_core_pairCodeStage2_5_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_2;
  wire                _zz_core_pairCodeStage2_5_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_3;
  wire                _zz_core_pairCodeStage2_5_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_4;
  wire                _zz_core_pairCodeStage2_5_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_5;
  wire                _zz_core_pairCodeStage2_5_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_6;
  wire                _zz_core_pairCodeStage2_5_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_7;
  wire                _zz_core_pairCodeStage2_5_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_8;
  wire                _zz_core_pairCodeStage2_5_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_9;
  wire                _zz_core_pairCodeStage2_5_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_10;
  wire                _zz_core_pairCodeStage2_5_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_11;
  wire                _zz_core_pairCodeStage2_5_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_12;
  wire                _zz_core_pairCodeStage2_5_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_13;
  wire                _zz_core_pairCodeStage2_5_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_14;
  wire                _zz_core_pairCodeStage2_5_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_15;
  wire                _zz_core_pairCodeStage2_6_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_0;
  wire                _zz_core_pairCodeStage2_6_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_1;
  wire                _zz_core_pairCodeStage2_6_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_2;
  wire                _zz_core_pairCodeStage2_6_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_3;
  wire                _zz_core_pairCodeStage2_6_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_4;
  wire                _zz_core_pairCodeStage2_6_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_5;
  wire                _zz_core_pairCodeStage2_6_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_6;
  wire                _zz_core_pairCodeStage2_6_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_7;
  wire                _zz_core_pairCodeStage2_6_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_8;
  wire                _zz_core_pairCodeStage2_6_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_9;
  wire                _zz_core_pairCodeStage2_6_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_10;
  wire                _zz_core_pairCodeStage2_6_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_11;
  wire                _zz_core_pairCodeStage2_6_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_12;
  wire                _zz_core_pairCodeStage2_6_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_13;
  wire                _zz_core_pairCodeStage2_6_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_14;
  wire                _zz_core_pairCodeStage2_6_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_15;
  wire                _zz_core_pairCodeStage2_7_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_0;
  wire                _zz_core_pairCodeStage2_7_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_1;
  wire                _zz_core_pairCodeStage2_7_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_2;
  wire                _zz_core_pairCodeStage2_7_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_3;
  wire                _zz_core_pairCodeStage2_7_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_4;
  wire                _zz_core_pairCodeStage2_7_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_5;
  wire                _zz_core_pairCodeStage2_7_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_6;
  wire                _zz_core_pairCodeStage2_7_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_7;
  wire                _zz_core_pairCodeStage2_7_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_8;
  wire                _zz_core_pairCodeStage2_7_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_9;
  wire                _zz_core_pairCodeStage2_7_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_10;
  wire                _zz_core_pairCodeStage2_7_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_11;
  wire                _zz_core_pairCodeStage2_7_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_12;
  wire                _zz_core_pairCodeStage2_7_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_13;
  wire                _zz_core_pairCodeStage2_7_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_14;
  wire                _zz_core_pairCodeStage2_7_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_15;
  wire                _zz_core_pairCodeStage2_8_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_0;
  wire                _zz_core_pairCodeStage2_8_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_1;
  wire                _zz_core_pairCodeStage2_8_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_2;
  wire                _zz_core_pairCodeStage2_8_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_3;
  wire                _zz_core_pairCodeStage2_8_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_4;
  wire                _zz_core_pairCodeStage2_8_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_5;
  wire                _zz_core_pairCodeStage2_8_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_6;
  wire                _zz_core_pairCodeStage2_8_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_7;
  wire                _zz_core_pairCodeStage2_8_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_8;
  wire                _zz_core_pairCodeStage2_8_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_9;
  wire                _zz_core_pairCodeStage2_8_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_10;
  wire                _zz_core_pairCodeStage2_8_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_11;
  wire                _zz_core_pairCodeStage2_8_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_12;
  wire                _zz_core_pairCodeStage2_8_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_13;
  wire                _zz_core_pairCodeStage2_8_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_14;
  wire                _zz_core_pairCodeStage2_8_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_15;
  wire                _zz_core_pairCodeStage2_9_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_0;
  wire                _zz_core_pairCodeStage2_9_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_1;
  wire                _zz_core_pairCodeStage2_9_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_2;
  wire                _zz_core_pairCodeStage2_9_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_3;
  wire                _zz_core_pairCodeStage2_9_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_4;
  wire                _zz_core_pairCodeStage2_9_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_5;
  wire                _zz_core_pairCodeStage2_9_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_6;
  wire                _zz_core_pairCodeStage2_9_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_7;
  wire                _zz_core_pairCodeStage2_9_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_8;
  wire                _zz_core_pairCodeStage2_9_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_9;
  wire                _zz_core_pairCodeStage2_9_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_10;
  wire                _zz_core_pairCodeStage2_9_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_11;
  wire                _zz_core_pairCodeStage2_9_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_12;
  wire                _zz_core_pairCodeStage2_9_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_13;
  wire                _zz_core_pairCodeStage2_9_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_14;
  wire                _zz_core_pairCodeStage2_9_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_15;
  wire                _zz_core_pairCodeStage2_10_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_0;
  wire                _zz_core_pairCodeStage2_10_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_1;
  wire                _zz_core_pairCodeStage2_10_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_2;
  wire                _zz_core_pairCodeStage2_10_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_3;
  wire                _zz_core_pairCodeStage2_10_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_4;
  wire                _zz_core_pairCodeStage2_10_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_5;
  wire                _zz_core_pairCodeStage2_10_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_6;
  wire                _zz_core_pairCodeStage2_10_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_7;
  wire                _zz_core_pairCodeStage2_10_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_8;
  wire                _zz_core_pairCodeStage2_10_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_9;
  wire                _zz_core_pairCodeStage2_10_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_10;
  wire                _zz_core_pairCodeStage2_10_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_11;
  wire                _zz_core_pairCodeStage2_10_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_12;
  wire                _zz_core_pairCodeStage2_10_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_13;
  wire                _zz_core_pairCodeStage2_10_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_14;
  wire                _zz_core_pairCodeStage2_10_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_15;
  wire                _zz_core_pairCodeStage2_11_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_0;
  wire                _zz_core_pairCodeStage2_11_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_1;
  wire                _zz_core_pairCodeStage2_11_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_2;
  wire                _zz_core_pairCodeStage2_11_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_3;
  wire                _zz_core_pairCodeStage2_11_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_4;
  wire                _zz_core_pairCodeStage2_11_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_5;
  wire                _zz_core_pairCodeStage2_11_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_6;
  wire                _zz_core_pairCodeStage2_11_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_7;
  wire                _zz_core_pairCodeStage2_11_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_8;
  wire                _zz_core_pairCodeStage2_11_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_9;
  wire                _zz_core_pairCodeStage2_11_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_10;
  wire                _zz_core_pairCodeStage2_11_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_11;
  wire                _zz_core_pairCodeStage2_11_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_12;
  wire                _zz_core_pairCodeStage2_11_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_13;
  wire                _zz_core_pairCodeStage2_11_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_14;
  wire                _zz_core_pairCodeStage2_11_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_15;
  wire                _zz_core_pairCodeStage2_12_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0;
  wire                _zz_core_pairCodeStage2_12_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1;
  wire                _zz_core_pairCodeStage2_12_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2;
  wire                _zz_core_pairCodeStage2_12_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3;
  wire                _zz_core_pairCodeStage2_12_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4;
  wire                _zz_core_pairCodeStage2_12_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5;
  wire                _zz_core_pairCodeStage2_12_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6;
  wire                _zz_core_pairCodeStage2_12_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7;
  wire                _zz_core_pairCodeStage2_12_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_8;
  wire                _zz_core_pairCodeStage2_12_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_9;
  wire                _zz_core_pairCodeStage2_12_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_10;
  wire                _zz_core_pairCodeStage2_12_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_11;
  wire                _zz_core_pairCodeStage2_12_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_12;
  wire                _zz_core_pairCodeStage2_12_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_13;
  wire                _zz_core_pairCodeStage2_12_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_14;
  wire                _zz_core_pairCodeStage2_12_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_15;
  wire                _zz_core_pairCodeStage2_13_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0;
  wire                _zz_core_pairCodeStage2_13_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1;
  wire                _zz_core_pairCodeStage2_13_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2;
  wire                _zz_core_pairCodeStage2_13_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3;
  wire                _zz_core_pairCodeStage2_13_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4;
  wire                _zz_core_pairCodeStage2_13_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5;
  wire                _zz_core_pairCodeStage2_13_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6;
  wire                _zz_core_pairCodeStage2_13_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7;
  wire                _zz_core_pairCodeStage2_13_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_8;
  wire                _zz_core_pairCodeStage2_13_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_9;
  wire                _zz_core_pairCodeStage2_13_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_10;
  wire                _zz_core_pairCodeStage2_13_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_11;
  wire                _zz_core_pairCodeStage2_13_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_12;
  wire                _zz_core_pairCodeStage2_13_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_13;
  wire                _zz_core_pairCodeStage2_13_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_14;
  wire                _zz_core_pairCodeStage2_13_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_15;
  wire                _zz_core_pairCodeStage2_14_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0;
  wire                _zz_core_pairCodeStage2_14_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1;
  wire                _zz_core_pairCodeStage2_14_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2;
  wire                _zz_core_pairCodeStage2_14_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3;
  wire                _zz_core_pairCodeStage2_14_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4;
  wire                _zz_core_pairCodeStage2_14_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5;
  wire                _zz_core_pairCodeStage2_14_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6;
  wire                _zz_core_pairCodeStage2_14_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7;
  wire                _zz_core_pairCodeStage2_14_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_8;
  wire                _zz_core_pairCodeStage2_14_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_9;
  wire                _zz_core_pairCodeStage2_14_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_10;
  wire                _zz_core_pairCodeStage2_14_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_11;
  wire                _zz_core_pairCodeStage2_14_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_12;
  wire                _zz_core_pairCodeStage2_14_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_13;
  wire                _zz_core_pairCodeStage2_14_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_14;
  wire                _zz_core_pairCodeStage2_14_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_15;
  wire                _zz_core_pairCodeStage2_15_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0;
  wire                _zz_core_pairCodeStage2_15_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1;
  wire                _zz_core_pairCodeStage2_15_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2;
  wire                _zz_core_pairCodeStage2_15_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3;
  wire                _zz_core_pairCodeStage2_15_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4;
  wire                _zz_core_pairCodeStage2_15_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5;
  wire                _zz_core_pairCodeStage2_15_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6;
  wire                _zz_core_pairCodeStage2_15_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7;
  wire                _zz_core_pairCodeStage2_15_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_8;
  wire                _zz_core_pairCodeStage2_15_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_9;
  wire                _zz_core_pairCodeStage2_15_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_10;
  wire                _zz_core_pairCodeStage2_15_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_11;
  wire                _zz_core_pairCodeStage2_15_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_12;
  wire                _zz_core_pairCodeStage2_15_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_13;
  wire                _zz_core_pairCodeStage2_15_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_14;
  wire                _zz_core_pairCodeStage2_15_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_15;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_4;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_5;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_6;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_7;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_8;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_9;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_10;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_11;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_12;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_13;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_14;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusStage2_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_15;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_4;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_5;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_6;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_7;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_8;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_9;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_10;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_11;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_12;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_13;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_14;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusStage2_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [16:0]   core_sMinusDelayed_15;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_0;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_0_1;
  wire                when_W1A16BinaryG256_l149;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_0_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_0_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_0_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_0;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_1;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_1_1;
  wire                when_W1A16BinaryG256_l149_1;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_1_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_1_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_1_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_1;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_2_1;
  wire                when_W1A16BinaryG256_l149_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_2_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_2_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_2_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_2;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_3_1;
  wire                when_W1A16BinaryG256_l149_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_3_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_3_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_3_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_3;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_4;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_4_1;
  wire                when_W1A16BinaryG256_l149_4;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_4_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_4_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_4_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_4;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_5;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_5_1;
  wire                when_W1A16BinaryG256_l149_5;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_5_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_5_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_5_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_5;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_6;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_6_1;
  wire                when_W1A16BinaryG256_l149_6;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_6_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_6_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_6_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_6;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_7;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_7_1;
  wire                when_W1A16BinaryG256_l149_7;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_7_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_7_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_7_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_7;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_8;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_8_1;
  wire                when_W1A16BinaryG256_l149_8;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_8_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_8_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_8_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_8;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_9;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_9_1;
  wire                when_W1A16BinaryG256_l149_9;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_9_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_9_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_9_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_9;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_10;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_10_1;
  wire                when_W1A16BinaryG256_l149_10;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_10_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_10_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_10_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_10;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_11;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_11_1;
  wire                when_W1A16BinaryG256_l149_11;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_11_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_11_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_11_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_11;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_12;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_12_1;
  wire                when_W1A16BinaryG256_l149_12;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_12_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_12_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_12_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_12;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_13;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_13_1;
  wire                when_W1A16BinaryG256_l149_13;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_13_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_13_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_13_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_13;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_14;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_14_1;
  wire                when_W1A16BinaryG256_l149_14;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_14_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_14_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_14_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_14;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_15;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_15_1;
  wire                when_W1A16BinaryG256_l149_15;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_15_2;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_15_3;
  (* shreg_extract = "no" *) reg        [7:0]    _zz_core_negDone_15_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_15;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_1_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_1_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_3;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_1_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_1_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_7;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_8;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_3_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_9;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_3_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_10;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_11;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_12;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_3_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_13;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_3_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_15;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_16;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_5_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_17;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_5_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_18;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_19;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_20;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_5_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_21;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_5_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_22;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_23;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_24;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_7_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_25;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_7_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_26;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_27;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_28;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_7_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_29;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_7_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_30;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_31;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_32;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_9_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_33;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_9_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_34;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_8_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_9_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_8_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_9_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_35;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_36;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_9_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_37;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_9_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_38;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_8_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_9_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_8_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_8_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_8_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_9_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_9_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_9_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_39;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_40;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_11_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_41;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_11_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_42;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_10_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_11_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_10_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_11_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_43;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_44;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_11_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_45;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_11_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_46;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_10_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_11_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_10_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_10_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_10_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_11_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_11_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_11_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_47;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_48;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_13_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_49;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_13_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_50;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_12_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_13_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_12_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_13_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_51;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_52;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_13_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_53;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_13_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_54;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_12_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_13_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_12_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_12_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_12_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_13_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_13_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_13_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_55;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_56;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_15_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_57;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_15_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_58;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_14_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_15_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_14_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_15_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_59;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_60;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_15_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_61;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_15_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_62;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_14_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_15_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_14_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_14_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_14_regNextWhen_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_15_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_15_regNextWhen_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_15_regNextWhen_regNextWhen_regNextWhen;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_63;
  wire                core_captureEnable;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_0_0;
  wire                when_W1A16BinaryG256_l217;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_0_1;
  wire                when_W1A16BinaryG256_l217_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_1_0;
  wire                when_W1A16BinaryG256_l217_2;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_1_1;
  wire                when_W1A16BinaryG256_l217_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_2_0;
  wire                when_W1A16BinaryG256_l217_4;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_2_1;
  wire                when_W1A16BinaryG256_l217_5;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_3_0;
  wire                when_W1A16BinaryG256_l217_6;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_3_1;
  wire                when_W1A16BinaryG256_l217_7;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_4_0;
  wire                when_W1A16BinaryG256_l217_8;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_4_1;
  wire                when_W1A16BinaryG256_l217_9;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_5_0;
  wire                when_W1A16BinaryG256_l217_10;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_5_1;
  wire                when_W1A16BinaryG256_l217_11;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_6_0;
  wire                when_W1A16BinaryG256_l217_12;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_6_1;
  wire                when_W1A16BinaryG256_l217_13;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_7_0;
  wire                when_W1A16BinaryG256_l217_14;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_7_1;
  wire                when_W1A16BinaryG256_l217_15;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_8_0;
  wire                when_W1A16BinaryG256_l217_16;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_8_1;
  wire                when_W1A16BinaryG256_l217_17;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_9_0;
  wire                when_W1A16BinaryG256_l217_18;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_9_1;
  wire                when_W1A16BinaryG256_l217_19;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_10_0;
  wire                when_W1A16BinaryG256_l217_20;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_10_1;
  wire                when_W1A16BinaryG256_l217_21;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_11_0;
  wire                when_W1A16BinaryG256_l217_22;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_11_1;
  wire                when_W1A16BinaryG256_l217_23;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_12_0;
  wire                when_W1A16BinaryG256_l217_24;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_12_1;
  wire                when_W1A16BinaryG256_l217_25;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_13_0;
  wire                when_W1A16BinaryG256_l217_26;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_13_1;
  wire                when_W1A16BinaryG256_l217_27;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_14_0;
  wire                when_W1A16BinaryG256_l217_28;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_14_1;
  wire                when_W1A16BinaryG256_l217_29;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_15_0;
  wire                when_W1A16BinaryG256_l217_30;
  (* shreg_extract = "no" *) reg        [23:0]   core_captured_15_1;
  wire                when_W1A16BinaryG256_l217_31;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_0;
  wire                when_W1A16BinaryG256_l224;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_1;
  wire                when_W1A16BinaryG256_l224_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_2;
  wire                when_W1A16BinaryG256_l224_2;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_3;
  wire                when_W1A16BinaryG256_l224_3;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_4;
  wire                when_W1A16BinaryG256_l224_4;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_5;
  wire                when_W1A16BinaryG256_l224_5;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_6;
  wire                when_W1A16BinaryG256_l224_6;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_7;
  wire                when_W1A16BinaryG256_l224_7;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_8;
  wire                when_W1A16BinaryG256_l224_8;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_9;
  wire                when_W1A16BinaryG256_l224_9;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_10;
  wire                when_W1A16BinaryG256_l224_10;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_11;
  wire                when_W1A16BinaryG256_l224_11;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_12;
  wire                when_W1A16BinaryG256_l224_12;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_13;
  wire                when_W1A16BinaryG256_l224_13;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_14;
  wire                when_W1A16BinaryG256_l224_14;
  (* shreg_extract = "no" *) reg        [7:0]    core_capNeg_15;
  wire                when_W1A16BinaryG256_l224_15;
  (* shreg_extract = "no" *) reg                 core_capValid;
  (* shreg_extract = "no" *) reg                 core_outValidReg;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_0;
  wire                when_W1A16BinaryG256_l235;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_1;
  wire                when_W1A16BinaryG256_l235_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_2;
  wire                when_W1A16BinaryG256_l235_2;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_3;
  wire                when_W1A16BinaryG256_l235_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_4;
  wire                when_W1A16BinaryG256_l235_4;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_5;
  wire                when_W1A16BinaryG256_l235_5;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_6;
  wire                when_W1A16BinaryG256_l235_6;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_7;
  wire                when_W1A16BinaryG256_l235_7;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_8;
  wire                when_W1A16BinaryG256_l235_8;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_9;
  wire                when_W1A16BinaryG256_l235_9;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_10;
  wire                when_W1A16BinaryG256_l235_10;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_11;
  wire                when_W1A16BinaryG256_l235_11;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_12;
  wire                when_W1A16BinaryG256_l235_12;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_13;
  wire                when_W1A16BinaryG256_l235_13;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_14;
  wire                when_W1A16BinaryG256_l235_14;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_15;
  wire                when_W1A16BinaryG256_l235_15;

  assign _zz__zz_core_sPlusStage2_0_1 = core_preAct[15 : 0];
  assign _zz__zz_core_sPlusStage2_0 = {{1{_zz__zz_core_sPlusStage2_0_1[15]}}, _zz__zz_core_sPlusStage2_0_1};
  assign _zz__zz_core_sPlusStage2_0_3 = core_preAct[31 : 16];
  assign _zz__zz_core_sPlusStage2_0_2 = {{1{_zz__zz_core_sPlusStage2_0_3[15]}}, _zz__zz_core_sPlusStage2_0_3};
  assign _zz__zz_core_sPlusStage2_1_1 = core_preAct[47 : 32];
  assign _zz__zz_core_sPlusStage2_1 = {{1{_zz__zz_core_sPlusStage2_1_1[15]}}, _zz__zz_core_sPlusStage2_1_1};
  assign _zz__zz_core_sPlusStage2_1_3 = core_preAct[63 : 48];
  assign _zz__zz_core_sPlusStage2_1_2 = {{1{_zz__zz_core_sPlusStage2_1_3[15]}}, _zz__zz_core_sPlusStage2_1_3};
  assign _zz__zz_core_sPlusStage2_2_1 = core_preAct[79 : 64];
  assign _zz__zz_core_sPlusStage2_2 = {{1{_zz__zz_core_sPlusStage2_2_1[15]}}, _zz__zz_core_sPlusStage2_2_1};
  assign _zz__zz_core_sPlusStage2_2_3 = core_preAct[95 : 80];
  assign _zz__zz_core_sPlusStage2_2_2 = {{1{_zz__zz_core_sPlusStage2_2_3[15]}}, _zz__zz_core_sPlusStage2_2_3};
  assign _zz__zz_core_sPlusStage2_3_1 = core_preAct[111 : 96];
  assign _zz__zz_core_sPlusStage2_3 = {{1{_zz__zz_core_sPlusStage2_3_1[15]}}, _zz__zz_core_sPlusStage2_3_1};
  assign _zz__zz_core_sPlusStage2_3_3 = core_preAct[127 : 112];
  assign _zz__zz_core_sPlusStage2_3_2 = {{1{_zz__zz_core_sPlusStage2_3_3[15]}}, _zz__zz_core_sPlusStage2_3_3};
  assign _zz__zz_core_sPlusStage2_4_1 = core_preAct[143 : 128];
  assign _zz__zz_core_sPlusStage2_4 = {{1{_zz__zz_core_sPlusStage2_4_1[15]}}, _zz__zz_core_sPlusStage2_4_1};
  assign _zz__zz_core_sPlusStage2_4_3 = core_preAct[159 : 144];
  assign _zz__zz_core_sPlusStage2_4_2 = {{1{_zz__zz_core_sPlusStage2_4_3[15]}}, _zz__zz_core_sPlusStage2_4_3};
  assign _zz__zz_core_sPlusStage2_5_1 = core_preAct[175 : 160];
  assign _zz__zz_core_sPlusStage2_5 = {{1{_zz__zz_core_sPlusStage2_5_1[15]}}, _zz__zz_core_sPlusStage2_5_1};
  assign _zz__zz_core_sPlusStage2_5_3 = core_preAct[191 : 176];
  assign _zz__zz_core_sPlusStage2_5_2 = {{1{_zz__zz_core_sPlusStage2_5_3[15]}}, _zz__zz_core_sPlusStage2_5_3};
  assign _zz__zz_core_sPlusStage2_6_1 = core_preAct[207 : 192];
  assign _zz__zz_core_sPlusStage2_6 = {{1{_zz__zz_core_sPlusStage2_6_1[15]}}, _zz__zz_core_sPlusStage2_6_1};
  assign _zz__zz_core_sPlusStage2_6_3 = core_preAct[223 : 208];
  assign _zz__zz_core_sPlusStage2_6_2 = {{1{_zz__zz_core_sPlusStage2_6_3[15]}}, _zz__zz_core_sPlusStage2_6_3};
  assign _zz__zz_core_sPlusStage2_7_1 = core_preAct[239 : 224];
  assign _zz__zz_core_sPlusStage2_7 = {{1{_zz__zz_core_sPlusStage2_7_1[15]}}, _zz__zz_core_sPlusStage2_7_1};
  assign _zz__zz_core_sPlusStage2_7_3 = core_preAct[255 : 240];
  assign _zz__zz_core_sPlusStage2_7_2 = {{1{_zz__zz_core_sPlusStage2_7_3[15]}}, _zz__zz_core_sPlusStage2_7_3};
  assign _zz__zz_core_sPlusStage2_8_1 = core_preAct[271 : 256];
  assign _zz__zz_core_sPlusStage2_8 = {{1{_zz__zz_core_sPlusStage2_8_1[15]}}, _zz__zz_core_sPlusStage2_8_1};
  assign _zz__zz_core_sPlusStage2_8_3 = core_preAct[287 : 272];
  assign _zz__zz_core_sPlusStage2_8_2 = {{1{_zz__zz_core_sPlusStage2_8_3[15]}}, _zz__zz_core_sPlusStage2_8_3};
  assign _zz__zz_core_sPlusStage2_9_1 = core_preAct[303 : 288];
  assign _zz__zz_core_sPlusStage2_9 = {{1{_zz__zz_core_sPlusStage2_9_1[15]}}, _zz__zz_core_sPlusStage2_9_1};
  assign _zz__zz_core_sPlusStage2_9_3 = core_preAct[319 : 304];
  assign _zz__zz_core_sPlusStage2_9_2 = {{1{_zz__zz_core_sPlusStage2_9_3[15]}}, _zz__zz_core_sPlusStage2_9_3};
  assign _zz__zz_core_sPlusStage2_10_1 = core_preAct[335 : 320];
  assign _zz__zz_core_sPlusStage2_10 = {{1{_zz__zz_core_sPlusStage2_10_1[15]}}, _zz__zz_core_sPlusStage2_10_1};
  assign _zz__zz_core_sPlusStage2_10_3 = core_preAct[351 : 336];
  assign _zz__zz_core_sPlusStage2_10_2 = {{1{_zz__zz_core_sPlusStage2_10_3[15]}}, _zz__zz_core_sPlusStage2_10_3};
  assign _zz__zz_core_sPlusStage2_11_1 = core_preAct[367 : 352];
  assign _zz__zz_core_sPlusStage2_11 = {{1{_zz__zz_core_sPlusStage2_11_1[15]}}, _zz__zz_core_sPlusStage2_11_1};
  assign _zz__zz_core_sPlusStage2_11_3 = core_preAct[383 : 368];
  assign _zz__zz_core_sPlusStage2_11_2 = {{1{_zz__zz_core_sPlusStage2_11_3[15]}}, _zz__zz_core_sPlusStage2_11_3};
  assign _zz__zz_core_sPlusStage2_12_1 = core_preAct[399 : 384];
  assign _zz__zz_core_sPlusStage2_12 = {{1{_zz__zz_core_sPlusStage2_12_1[15]}}, _zz__zz_core_sPlusStage2_12_1};
  assign _zz__zz_core_sPlusStage2_12_3 = core_preAct[415 : 400];
  assign _zz__zz_core_sPlusStage2_12_2 = {{1{_zz__zz_core_sPlusStage2_12_3[15]}}, _zz__zz_core_sPlusStage2_12_3};
  assign _zz__zz_core_sPlusStage2_13_1 = core_preAct[431 : 416];
  assign _zz__zz_core_sPlusStage2_13 = {{1{_zz__zz_core_sPlusStage2_13_1[15]}}, _zz__zz_core_sPlusStage2_13_1};
  assign _zz__zz_core_sPlusStage2_13_3 = core_preAct[447 : 432];
  assign _zz__zz_core_sPlusStage2_13_2 = {{1{_zz__zz_core_sPlusStage2_13_3[15]}}, _zz__zz_core_sPlusStage2_13_3};
  assign _zz__zz_core_sPlusStage2_14_1 = core_preAct[463 : 448];
  assign _zz__zz_core_sPlusStage2_14 = {{1{_zz__zz_core_sPlusStage2_14_1[15]}}, _zz__zz_core_sPlusStage2_14_1};
  assign _zz__zz_core_sPlusStage2_14_3 = core_preAct[479 : 464];
  assign _zz__zz_core_sPlusStage2_14_2 = {{1{_zz__zz_core_sPlusStage2_14_3[15]}}, _zz__zz_core_sPlusStage2_14_3};
  assign _zz__zz_core_sPlusStage2_15_1 = core_preAct[495 : 480];
  assign _zz__zz_core_sPlusStage2_15 = {{1{_zz__zz_core_sPlusStage2_15_1[15]}}, _zz__zz_core_sPlusStage2_15_1};
  assign _zz__zz_core_sPlusStage2_15_3 = core_preAct[511 : 496];
  assign _zz__zz_core_sPlusStage2_15_2 = {{1{_zz__zz_core_sPlusStage2_15_3[15]}}, _zz__zz_core_sPlusStage2_15_3};
  assign _zz__zz_core_sMinusStage2_0_1 = core_preAct[15 : 0];
  assign _zz__zz_core_sMinusStage2_0 = {{1{_zz__zz_core_sMinusStage2_0_1[15]}}, _zz__zz_core_sMinusStage2_0_1};
  assign _zz__zz_core_sMinusStage2_0_3 = core_preAct[31 : 16];
  assign _zz__zz_core_sMinusStage2_0_2 = {{1{_zz__zz_core_sMinusStage2_0_3[15]}}, _zz__zz_core_sMinusStage2_0_3};
  assign _zz__zz_core_sMinusStage2_1_1 = core_preAct[47 : 32];
  assign _zz__zz_core_sMinusStage2_1 = {{1{_zz__zz_core_sMinusStage2_1_1[15]}}, _zz__zz_core_sMinusStage2_1_1};
  assign _zz__zz_core_sMinusStage2_1_3 = core_preAct[63 : 48];
  assign _zz__zz_core_sMinusStage2_1_2 = {{1{_zz__zz_core_sMinusStage2_1_3[15]}}, _zz__zz_core_sMinusStage2_1_3};
  assign _zz__zz_core_sMinusStage2_2_1 = core_preAct[79 : 64];
  assign _zz__zz_core_sMinusStage2_2 = {{1{_zz__zz_core_sMinusStage2_2_1[15]}}, _zz__zz_core_sMinusStage2_2_1};
  assign _zz__zz_core_sMinusStage2_2_3 = core_preAct[95 : 80];
  assign _zz__zz_core_sMinusStage2_2_2 = {{1{_zz__zz_core_sMinusStage2_2_3[15]}}, _zz__zz_core_sMinusStage2_2_3};
  assign _zz__zz_core_sMinusStage2_3_1 = core_preAct[111 : 96];
  assign _zz__zz_core_sMinusStage2_3 = {{1{_zz__zz_core_sMinusStage2_3_1[15]}}, _zz__zz_core_sMinusStage2_3_1};
  assign _zz__zz_core_sMinusStage2_3_3 = core_preAct[127 : 112];
  assign _zz__zz_core_sMinusStage2_3_2 = {{1{_zz__zz_core_sMinusStage2_3_3[15]}}, _zz__zz_core_sMinusStage2_3_3};
  assign _zz__zz_core_sMinusStage2_4_1 = core_preAct[143 : 128];
  assign _zz__zz_core_sMinusStage2_4 = {{1{_zz__zz_core_sMinusStage2_4_1[15]}}, _zz__zz_core_sMinusStage2_4_1};
  assign _zz__zz_core_sMinusStage2_4_3 = core_preAct[159 : 144];
  assign _zz__zz_core_sMinusStage2_4_2 = {{1{_zz__zz_core_sMinusStage2_4_3[15]}}, _zz__zz_core_sMinusStage2_4_3};
  assign _zz__zz_core_sMinusStage2_5_1 = core_preAct[175 : 160];
  assign _zz__zz_core_sMinusStage2_5 = {{1{_zz__zz_core_sMinusStage2_5_1[15]}}, _zz__zz_core_sMinusStage2_5_1};
  assign _zz__zz_core_sMinusStage2_5_3 = core_preAct[191 : 176];
  assign _zz__zz_core_sMinusStage2_5_2 = {{1{_zz__zz_core_sMinusStage2_5_3[15]}}, _zz__zz_core_sMinusStage2_5_3};
  assign _zz__zz_core_sMinusStage2_6_1 = core_preAct[207 : 192];
  assign _zz__zz_core_sMinusStage2_6 = {{1{_zz__zz_core_sMinusStage2_6_1[15]}}, _zz__zz_core_sMinusStage2_6_1};
  assign _zz__zz_core_sMinusStage2_6_3 = core_preAct[223 : 208];
  assign _zz__zz_core_sMinusStage2_6_2 = {{1{_zz__zz_core_sMinusStage2_6_3[15]}}, _zz__zz_core_sMinusStage2_6_3};
  assign _zz__zz_core_sMinusStage2_7_1 = core_preAct[239 : 224];
  assign _zz__zz_core_sMinusStage2_7 = {{1{_zz__zz_core_sMinusStage2_7_1[15]}}, _zz__zz_core_sMinusStage2_7_1};
  assign _zz__zz_core_sMinusStage2_7_3 = core_preAct[255 : 240];
  assign _zz__zz_core_sMinusStage2_7_2 = {{1{_zz__zz_core_sMinusStage2_7_3[15]}}, _zz__zz_core_sMinusStage2_7_3};
  assign _zz__zz_core_sMinusStage2_8_1 = core_preAct[271 : 256];
  assign _zz__zz_core_sMinusStage2_8 = {{1{_zz__zz_core_sMinusStage2_8_1[15]}}, _zz__zz_core_sMinusStage2_8_1};
  assign _zz__zz_core_sMinusStage2_8_3 = core_preAct[287 : 272];
  assign _zz__zz_core_sMinusStage2_8_2 = {{1{_zz__zz_core_sMinusStage2_8_3[15]}}, _zz__zz_core_sMinusStage2_8_3};
  assign _zz__zz_core_sMinusStage2_9_1 = core_preAct[303 : 288];
  assign _zz__zz_core_sMinusStage2_9 = {{1{_zz__zz_core_sMinusStage2_9_1[15]}}, _zz__zz_core_sMinusStage2_9_1};
  assign _zz__zz_core_sMinusStage2_9_3 = core_preAct[319 : 304];
  assign _zz__zz_core_sMinusStage2_9_2 = {{1{_zz__zz_core_sMinusStage2_9_3[15]}}, _zz__zz_core_sMinusStage2_9_3};
  assign _zz__zz_core_sMinusStage2_10_1 = core_preAct[335 : 320];
  assign _zz__zz_core_sMinusStage2_10 = {{1{_zz__zz_core_sMinusStage2_10_1[15]}}, _zz__zz_core_sMinusStage2_10_1};
  assign _zz__zz_core_sMinusStage2_10_3 = core_preAct[351 : 336];
  assign _zz__zz_core_sMinusStage2_10_2 = {{1{_zz__zz_core_sMinusStage2_10_3[15]}}, _zz__zz_core_sMinusStage2_10_3};
  assign _zz__zz_core_sMinusStage2_11_1 = core_preAct[367 : 352];
  assign _zz__zz_core_sMinusStage2_11 = {{1{_zz__zz_core_sMinusStage2_11_1[15]}}, _zz__zz_core_sMinusStage2_11_1};
  assign _zz__zz_core_sMinusStage2_11_3 = core_preAct[383 : 368];
  assign _zz__zz_core_sMinusStage2_11_2 = {{1{_zz__zz_core_sMinusStage2_11_3[15]}}, _zz__zz_core_sMinusStage2_11_3};
  assign _zz__zz_core_sMinusStage2_12_1 = core_preAct[399 : 384];
  assign _zz__zz_core_sMinusStage2_12 = {{1{_zz__zz_core_sMinusStage2_12_1[15]}}, _zz__zz_core_sMinusStage2_12_1};
  assign _zz__zz_core_sMinusStage2_12_3 = core_preAct[415 : 400];
  assign _zz__zz_core_sMinusStage2_12_2 = {{1{_zz__zz_core_sMinusStage2_12_3[15]}}, _zz__zz_core_sMinusStage2_12_3};
  assign _zz__zz_core_sMinusStage2_13_1 = core_preAct[431 : 416];
  assign _zz__zz_core_sMinusStage2_13 = {{1{_zz__zz_core_sMinusStage2_13_1[15]}}, _zz__zz_core_sMinusStage2_13_1};
  assign _zz__zz_core_sMinusStage2_13_3 = core_preAct[447 : 432];
  assign _zz__zz_core_sMinusStage2_13_2 = {{1{_zz__zz_core_sMinusStage2_13_3[15]}}, _zz__zz_core_sMinusStage2_13_3};
  assign _zz__zz_core_sMinusStage2_14_1 = core_preAct[463 : 448];
  assign _zz__zz_core_sMinusStage2_14 = {{1{_zz__zz_core_sMinusStage2_14_1[15]}}, _zz__zz_core_sMinusStage2_14_1};
  assign _zz__zz_core_sMinusStage2_14_3 = core_preAct[479 : 464];
  assign _zz__zz_core_sMinusStage2_14_2 = {{1{_zz__zz_core_sMinusStage2_14_3[15]}}, _zz__zz_core_sMinusStage2_14_3};
  assign _zz__zz_core_sMinusStage2_15_1 = core_preAct[495 : 480];
  assign _zz__zz_core_sMinusStage2_15 = {{1{_zz__zz_core_sMinusStage2_15_1[15]}}, _zz__zz_core_sMinusStage2_15_1};
  assign _zz__zz_core_sMinusStage2_15_3 = core_preAct[511 : 496];
  assign _zz__zz_core_sMinusStage2_15_2 = {{1{_zz__zz_core_sMinusStage2_15_3[15]}}, _zz__zz_core_sMinusStage2_15_3};
  assign _zz__zz_core_negDone_0_1 = (_zz__zz_core_negDone_0_2 + _zz__zz_core_negDone_0_16);
  assign _zz__zz_core_negDone_0 = {1'd0, _zz__zz_core_negDone_0_1};
  assign _zz__zz_core_negDone_0_3 = (_zz__zz_core_negDone_0_4 + _zz__zz_core_negDone_0_10);
  assign _zz__zz_core_negDone_0_2 = {1'd0, _zz__zz_core_negDone_0_3};
  assign _zz__zz_core_negDone_0_5 = (_zz__zz_core_negDone_0_6 + _zz__zz_core_negDone_0_8);
  assign _zz__zz_core_negDone_0_4 = {1'd0, _zz__zz_core_negDone_0_5};
  assign _zz__zz_core_negDone_0_7 = core_preW[0];
  assign _zz__zz_core_negDone_0_6 = {1'd0, _zz__zz_core_negDone_0_7};
  assign _zz__zz_core_negDone_0_9 = core_preW[32];
  assign _zz__zz_core_negDone_0_8 = {1'd0, _zz__zz_core_negDone_0_9};
  assign _zz__zz_core_negDone_0_11 = (_zz__zz_core_negDone_0_12 + _zz__zz_core_negDone_0_14);
  assign _zz__zz_core_negDone_0_10 = {1'd0, _zz__zz_core_negDone_0_11};
  assign _zz__zz_core_negDone_0_13 = core_preW[64];
  assign _zz__zz_core_negDone_0_12 = {1'd0, _zz__zz_core_negDone_0_13};
  assign _zz__zz_core_negDone_0_15 = core_preW[96];
  assign _zz__zz_core_negDone_0_14 = {1'd0, _zz__zz_core_negDone_0_15};
  assign _zz__zz_core_negDone_0_17 = (_zz__zz_core_negDone_0_18 + _zz__zz_core_negDone_0_24);
  assign _zz__zz_core_negDone_0_16 = {1'd0, _zz__zz_core_negDone_0_17};
  assign _zz__zz_core_negDone_0_19 = (_zz__zz_core_negDone_0_20 + _zz__zz_core_negDone_0_22);
  assign _zz__zz_core_negDone_0_18 = {1'd0, _zz__zz_core_negDone_0_19};
  assign _zz__zz_core_negDone_0_21 = core_preW[128];
  assign _zz__zz_core_negDone_0_20 = {1'd0, _zz__zz_core_negDone_0_21};
  assign _zz__zz_core_negDone_0_23 = core_preW[160];
  assign _zz__zz_core_negDone_0_22 = {1'd0, _zz__zz_core_negDone_0_23};
  assign _zz__zz_core_negDone_0_25 = (_zz__zz_core_negDone_0_26 + _zz__zz_core_negDone_0_28);
  assign _zz__zz_core_negDone_0_24 = {1'd0, _zz__zz_core_negDone_0_25};
  assign _zz__zz_core_negDone_0_27 = core_preW[192];
  assign _zz__zz_core_negDone_0_26 = {1'd0, _zz__zz_core_negDone_0_27};
  assign _zz__zz_core_negDone_0_29 = core_preW[224];
  assign _zz__zz_core_negDone_0_28 = {1'd0, _zz__zz_core_negDone_0_29};
  assign _zz__zz_core_negDone_0_31 = (_zz__zz_core_negDone_0_32 + _zz__zz_core_negDone_0_46);
  assign _zz__zz_core_negDone_0_30 = {1'd0, _zz__zz_core_negDone_0_31};
  assign _zz__zz_core_negDone_0_33 = (_zz__zz_core_negDone_0_34 + _zz__zz_core_negDone_0_40);
  assign _zz__zz_core_negDone_0_32 = {1'd0, _zz__zz_core_negDone_0_33};
  assign _zz__zz_core_negDone_0_35 = (_zz__zz_core_negDone_0_36 + _zz__zz_core_negDone_0_38);
  assign _zz__zz_core_negDone_0_34 = {1'd0, _zz__zz_core_negDone_0_35};
  assign _zz__zz_core_negDone_0_37 = core_preW[256];
  assign _zz__zz_core_negDone_0_36 = {1'd0, _zz__zz_core_negDone_0_37};
  assign _zz__zz_core_negDone_0_39 = core_preW[288];
  assign _zz__zz_core_negDone_0_38 = {1'd0, _zz__zz_core_negDone_0_39};
  assign _zz__zz_core_negDone_0_41 = (_zz__zz_core_negDone_0_42 + _zz__zz_core_negDone_0_44);
  assign _zz__zz_core_negDone_0_40 = {1'd0, _zz__zz_core_negDone_0_41};
  assign _zz__zz_core_negDone_0_43 = core_preW[320];
  assign _zz__zz_core_negDone_0_42 = {1'd0, _zz__zz_core_negDone_0_43};
  assign _zz__zz_core_negDone_0_45 = core_preW[352];
  assign _zz__zz_core_negDone_0_44 = {1'd0, _zz__zz_core_negDone_0_45};
  assign _zz__zz_core_negDone_0_47 = (_zz__zz_core_negDone_0_48 + _zz__zz_core_negDone_0_54);
  assign _zz__zz_core_negDone_0_46 = {1'd0, _zz__zz_core_negDone_0_47};
  assign _zz__zz_core_negDone_0_49 = (_zz__zz_core_negDone_0_50 + _zz__zz_core_negDone_0_52);
  assign _zz__zz_core_negDone_0_48 = {1'd0, _zz__zz_core_negDone_0_49};
  assign _zz__zz_core_negDone_0_51 = core_preW[384];
  assign _zz__zz_core_negDone_0_50 = {1'd0, _zz__zz_core_negDone_0_51};
  assign _zz__zz_core_negDone_0_53 = core_preW[416];
  assign _zz__zz_core_negDone_0_52 = {1'd0, _zz__zz_core_negDone_0_53};
  assign _zz__zz_core_negDone_0_55 = (_zz__zz_core_negDone_0_56 + _zz__zz_core_negDone_0_58);
  assign _zz__zz_core_negDone_0_54 = {1'd0, _zz__zz_core_negDone_0_55};
  assign _zz__zz_core_negDone_0_57 = core_preW[448];
  assign _zz__zz_core_negDone_0_56 = {1'd0, _zz__zz_core_negDone_0_57};
  assign _zz__zz_core_negDone_0_59 = core_preW[480];
  assign _zz__zz_core_negDone_0_58 = {1'd0, _zz__zz_core_negDone_0_59};
  assign _zz__zz_core_negDone_0_1_1 = {3'd0, _zz_core_negDone_0};
  assign _zz__zz_core_negDone_0_1_2 = (_zz_core_negDone_0_1 + _zz__zz_core_negDone_0_1_3);
  assign _zz__zz_core_negDone_0_1_3 = {3'd0, _zz_core_negDone_0};
  assign _zz__zz_core_negDone_1_1 = (_zz__zz_core_negDone_1_2 + _zz__zz_core_negDone_1_16);
  assign _zz__zz_core_negDone_1 = {1'd0, _zz__zz_core_negDone_1_1};
  assign _zz__zz_core_negDone_1_3 = (_zz__zz_core_negDone_1_4 + _zz__zz_core_negDone_1_10);
  assign _zz__zz_core_negDone_1_2 = {1'd0, _zz__zz_core_negDone_1_3};
  assign _zz__zz_core_negDone_1_5 = (_zz__zz_core_negDone_1_6 + _zz__zz_core_negDone_1_8);
  assign _zz__zz_core_negDone_1_4 = {1'd0, _zz__zz_core_negDone_1_5};
  assign _zz__zz_core_negDone_1_7 = core_preW[1];
  assign _zz__zz_core_negDone_1_6 = {1'd0, _zz__zz_core_negDone_1_7};
  assign _zz__zz_core_negDone_1_9 = core_preW[33];
  assign _zz__zz_core_negDone_1_8 = {1'd0, _zz__zz_core_negDone_1_9};
  assign _zz__zz_core_negDone_1_11 = (_zz__zz_core_negDone_1_12 + _zz__zz_core_negDone_1_14);
  assign _zz__zz_core_negDone_1_10 = {1'd0, _zz__zz_core_negDone_1_11};
  assign _zz__zz_core_negDone_1_13 = core_preW[65];
  assign _zz__zz_core_negDone_1_12 = {1'd0, _zz__zz_core_negDone_1_13};
  assign _zz__zz_core_negDone_1_15 = core_preW[97];
  assign _zz__zz_core_negDone_1_14 = {1'd0, _zz__zz_core_negDone_1_15};
  assign _zz__zz_core_negDone_1_17 = (_zz__zz_core_negDone_1_18 + _zz__zz_core_negDone_1_24);
  assign _zz__zz_core_negDone_1_16 = {1'd0, _zz__zz_core_negDone_1_17};
  assign _zz__zz_core_negDone_1_19 = (_zz__zz_core_negDone_1_20 + _zz__zz_core_negDone_1_22);
  assign _zz__zz_core_negDone_1_18 = {1'd0, _zz__zz_core_negDone_1_19};
  assign _zz__zz_core_negDone_1_21 = core_preW[129];
  assign _zz__zz_core_negDone_1_20 = {1'd0, _zz__zz_core_negDone_1_21};
  assign _zz__zz_core_negDone_1_23 = core_preW[161];
  assign _zz__zz_core_negDone_1_22 = {1'd0, _zz__zz_core_negDone_1_23};
  assign _zz__zz_core_negDone_1_25 = (_zz__zz_core_negDone_1_26 + _zz__zz_core_negDone_1_28);
  assign _zz__zz_core_negDone_1_24 = {1'd0, _zz__zz_core_negDone_1_25};
  assign _zz__zz_core_negDone_1_27 = core_preW[193];
  assign _zz__zz_core_negDone_1_26 = {1'd0, _zz__zz_core_negDone_1_27};
  assign _zz__zz_core_negDone_1_29 = core_preW[225];
  assign _zz__zz_core_negDone_1_28 = {1'd0, _zz__zz_core_negDone_1_29};
  assign _zz__zz_core_negDone_1_31 = (_zz__zz_core_negDone_1_32 + _zz__zz_core_negDone_1_46);
  assign _zz__zz_core_negDone_1_30 = {1'd0, _zz__zz_core_negDone_1_31};
  assign _zz__zz_core_negDone_1_33 = (_zz__zz_core_negDone_1_34 + _zz__zz_core_negDone_1_40);
  assign _zz__zz_core_negDone_1_32 = {1'd0, _zz__zz_core_negDone_1_33};
  assign _zz__zz_core_negDone_1_35 = (_zz__zz_core_negDone_1_36 + _zz__zz_core_negDone_1_38);
  assign _zz__zz_core_negDone_1_34 = {1'd0, _zz__zz_core_negDone_1_35};
  assign _zz__zz_core_negDone_1_37 = core_preW[257];
  assign _zz__zz_core_negDone_1_36 = {1'd0, _zz__zz_core_negDone_1_37};
  assign _zz__zz_core_negDone_1_39 = core_preW[289];
  assign _zz__zz_core_negDone_1_38 = {1'd0, _zz__zz_core_negDone_1_39};
  assign _zz__zz_core_negDone_1_41 = (_zz__zz_core_negDone_1_42 + _zz__zz_core_negDone_1_44);
  assign _zz__zz_core_negDone_1_40 = {1'd0, _zz__zz_core_negDone_1_41};
  assign _zz__zz_core_negDone_1_43 = core_preW[321];
  assign _zz__zz_core_negDone_1_42 = {1'd0, _zz__zz_core_negDone_1_43};
  assign _zz__zz_core_negDone_1_45 = core_preW[353];
  assign _zz__zz_core_negDone_1_44 = {1'd0, _zz__zz_core_negDone_1_45};
  assign _zz__zz_core_negDone_1_47 = (_zz__zz_core_negDone_1_48 + _zz__zz_core_negDone_1_54);
  assign _zz__zz_core_negDone_1_46 = {1'd0, _zz__zz_core_negDone_1_47};
  assign _zz__zz_core_negDone_1_49 = (_zz__zz_core_negDone_1_50 + _zz__zz_core_negDone_1_52);
  assign _zz__zz_core_negDone_1_48 = {1'd0, _zz__zz_core_negDone_1_49};
  assign _zz__zz_core_negDone_1_51 = core_preW[385];
  assign _zz__zz_core_negDone_1_50 = {1'd0, _zz__zz_core_negDone_1_51};
  assign _zz__zz_core_negDone_1_53 = core_preW[417];
  assign _zz__zz_core_negDone_1_52 = {1'd0, _zz__zz_core_negDone_1_53};
  assign _zz__zz_core_negDone_1_55 = (_zz__zz_core_negDone_1_56 + _zz__zz_core_negDone_1_58);
  assign _zz__zz_core_negDone_1_54 = {1'd0, _zz__zz_core_negDone_1_55};
  assign _zz__zz_core_negDone_1_57 = core_preW[449];
  assign _zz__zz_core_negDone_1_56 = {1'd0, _zz__zz_core_negDone_1_57};
  assign _zz__zz_core_negDone_1_59 = core_preW[481];
  assign _zz__zz_core_negDone_1_58 = {1'd0, _zz__zz_core_negDone_1_59};
  assign _zz__zz_core_negDone_1_1_1 = {3'd0, _zz_core_negDone_1};
  assign _zz__zz_core_negDone_1_1_2 = (_zz_core_negDone_1_1 + _zz__zz_core_negDone_1_1_3);
  assign _zz__zz_core_negDone_1_1_3 = {3'd0, _zz_core_negDone_1};
  assign _zz__zz_core_negDone_2_1 = (_zz__zz_core_negDone_2_2 + _zz__zz_core_negDone_2_16);
  assign _zz__zz_core_negDone_2 = {1'd0, _zz__zz_core_negDone_2_1};
  assign _zz__zz_core_negDone_2_3 = (_zz__zz_core_negDone_2_4 + _zz__zz_core_negDone_2_10);
  assign _zz__zz_core_negDone_2_2 = {1'd0, _zz__zz_core_negDone_2_3};
  assign _zz__zz_core_negDone_2_5 = (_zz__zz_core_negDone_2_6 + _zz__zz_core_negDone_2_8);
  assign _zz__zz_core_negDone_2_4 = {1'd0, _zz__zz_core_negDone_2_5};
  assign _zz__zz_core_negDone_2_7 = core_preW[2];
  assign _zz__zz_core_negDone_2_6 = {1'd0, _zz__zz_core_negDone_2_7};
  assign _zz__zz_core_negDone_2_9 = core_preW[34];
  assign _zz__zz_core_negDone_2_8 = {1'd0, _zz__zz_core_negDone_2_9};
  assign _zz__zz_core_negDone_2_11 = (_zz__zz_core_negDone_2_12 + _zz__zz_core_negDone_2_14);
  assign _zz__zz_core_negDone_2_10 = {1'd0, _zz__zz_core_negDone_2_11};
  assign _zz__zz_core_negDone_2_13 = core_preW[66];
  assign _zz__zz_core_negDone_2_12 = {1'd0, _zz__zz_core_negDone_2_13};
  assign _zz__zz_core_negDone_2_15 = core_preW[98];
  assign _zz__zz_core_negDone_2_14 = {1'd0, _zz__zz_core_negDone_2_15};
  assign _zz__zz_core_negDone_2_17 = (_zz__zz_core_negDone_2_18 + _zz__zz_core_negDone_2_24);
  assign _zz__zz_core_negDone_2_16 = {1'd0, _zz__zz_core_negDone_2_17};
  assign _zz__zz_core_negDone_2_19 = (_zz__zz_core_negDone_2_20 + _zz__zz_core_negDone_2_22);
  assign _zz__zz_core_negDone_2_18 = {1'd0, _zz__zz_core_negDone_2_19};
  assign _zz__zz_core_negDone_2_21 = core_preW[130];
  assign _zz__zz_core_negDone_2_20 = {1'd0, _zz__zz_core_negDone_2_21};
  assign _zz__zz_core_negDone_2_23 = core_preW[162];
  assign _zz__zz_core_negDone_2_22 = {1'd0, _zz__zz_core_negDone_2_23};
  assign _zz__zz_core_negDone_2_25 = (_zz__zz_core_negDone_2_26 + _zz__zz_core_negDone_2_28);
  assign _zz__zz_core_negDone_2_24 = {1'd0, _zz__zz_core_negDone_2_25};
  assign _zz__zz_core_negDone_2_27 = core_preW[194];
  assign _zz__zz_core_negDone_2_26 = {1'd0, _zz__zz_core_negDone_2_27};
  assign _zz__zz_core_negDone_2_29 = core_preW[226];
  assign _zz__zz_core_negDone_2_28 = {1'd0, _zz__zz_core_negDone_2_29};
  assign _zz__zz_core_negDone_2_31 = (_zz__zz_core_negDone_2_32 + _zz__zz_core_negDone_2_46);
  assign _zz__zz_core_negDone_2_30 = {1'd0, _zz__zz_core_negDone_2_31};
  assign _zz__zz_core_negDone_2_33 = (_zz__zz_core_negDone_2_34 + _zz__zz_core_negDone_2_40);
  assign _zz__zz_core_negDone_2_32 = {1'd0, _zz__zz_core_negDone_2_33};
  assign _zz__zz_core_negDone_2_35 = (_zz__zz_core_negDone_2_36 + _zz__zz_core_negDone_2_38);
  assign _zz__zz_core_negDone_2_34 = {1'd0, _zz__zz_core_negDone_2_35};
  assign _zz__zz_core_negDone_2_37 = core_preW[258];
  assign _zz__zz_core_negDone_2_36 = {1'd0, _zz__zz_core_negDone_2_37};
  assign _zz__zz_core_negDone_2_39 = core_preW[290];
  assign _zz__zz_core_negDone_2_38 = {1'd0, _zz__zz_core_negDone_2_39};
  assign _zz__zz_core_negDone_2_41 = (_zz__zz_core_negDone_2_42 + _zz__zz_core_negDone_2_44);
  assign _zz__zz_core_negDone_2_40 = {1'd0, _zz__zz_core_negDone_2_41};
  assign _zz__zz_core_negDone_2_43 = core_preW[322];
  assign _zz__zz_core_negDone_2_42 = {1'd0, _zz__zz_core_negDone_2_43};
  assign _zz__zz_core_negDone_2_45 = core_preW[354];
  assign _zz__zz_core_negDone_2_44 = {1'd0, _zz__zz_core_negDone_2_45};
  assign _zz__zz_core_negDone_2_47 = (_zz__zz_core_negDone_2_48 + _zz__zz_core_negDone_2_54);
  assign _zz__zz_core_negDone_2_46 = {1'd0, _zz__zz_core_negDone_2_47};
  assign _zz__zz_core_negDone_2_49 = (_zz__zz_core_negDone_2_50 + _zz__zz_core_negDone_2_52);
  assign _zz__zz_core_negDone_2_48 = {1'd0, _zz__zz_core_negDone_2_49};
  assign _zz__zz_core_negDone_2_51 = core_preW[386];
  assign _zz__zz_core_negDone_2_50 = {1'd0, _zz__zz_core_negDone_2_51};
  assign _zz__zz_core_negDone_2_53 = core_preW[418];
  assign _zz__zz_core_negDone_2_52 = {1'd0, _zz__zz_core_negDone_2_53};
  assign _zz__zz_core_negDone_2_55 = (_zz__zz_core_negDone_2_56 + _zz__zz_core_negDone_2_58);
  assign _zz__zz_core_negDone_2_54 = {1'd0, _zz__zz_core_negDone_2_55};
  assign _zz__zz_core_negDone_2_57 = core_preW[450];
  assign _zz__zz_core_negDone_2_56 = {1'd0, _zz__zz_core_negDone_2_57};
  assign _zz__zz_core_negDone_2_59 = core_preW[482];
  assign _zz__zz_core_negDone_2_58 = {1'd0, _zz__zz_core_negDone_2_59};
  assign _zz__zz_core_negDone_2_1_1 = {3'd0, _zz_core_negDone_2};
  assign _zz__zz_core_negDone_2_1_2 = (_zz_core_negDone_2_1 + _zz__zz_core_negDone_2_1_3);
  assign _zz__zz_core_negDone_2_1_3 = {3'd0, _zz_core_negDone_2};
  assign _zz__zz_core_negDone_3_1 = (_zz__zz_core_negDone_3_2 + _zz__zz_core_negDone_3_16);
  assign _zz__zz_core_negDone_3 = {1'd0, _zz__zz_core_negDone_3_1};
  assign _zz__zz_core_negDone_3_3 = (_zz__zz_core_negDone_3_4 + _zz__zz_core_negDone_3_10);
  assign _zz__zz_core_negDone_3_2 = {1'd0, _zz__zz_core_negDone_3_3};
  assign _zz__zz_core_negDone_3_5 = (_zz__zz_core_negDone_3_6 + _zz__zz_core_negDone_3_8);
  assign _zz__zz_core_negDone_3_4 = {1'd0, _zz__zz_core_negDone_3_5};
  assign _zz__zz_core_negDone_3_7 = core_preW[3];
  assign _zz__zz_core_negDone_3_6 = {1'd0, _zz__zz_core_negDone_3_7};
  assign _zz__zz_core_negDone_3_9 = core_preW[35];
  assign _zz__zz_core_negDone_3_8 = {1'd0, _zz__zz_core_negDone_3_9};
  assign _zz__zz_core_negDone_3_11 = (_zz__zz_core_negDone_3_12 + _zz__zz_core_negDone_3_14);
  assign _zz__zz_core_negDone_3_10 = {1'd0, _zz__zz_core_negDone_3_11};
  assign _zz__zz_core_negDone_3_13 = core_preW[67];
  assign _zz__zz_core_negDone_3_12 = {1'd0, _zz__zz_core_negDone_3_13};
  assign _zz__zz_core_negDone_3_15 = core_preW[99];
  assign _zz__zz_core_negDone_3_14 = {1'd0, _zz__zz_core_negDone_3_15};
  assign _zz__zz_core_negDone_3_17 = (_zz__zz_core_negDone_3_18 + _zz__zz_core_negDone_3_24);
  assign _zz__zz_core_negDone_3_16 = {1'd0, _zz__zz_core_negDone_3_17};
  assign _zz__zz_core_negDone_3_19 = (_zz__zz_core_negDone_3_20 + _zz__zz_core_negDone_3_22);
  assign _zz__zz_core_negDone_3_18 = {1'd0, _zz__zz_core_negDone_3_19};
  assign _zz__zz_core_negDone_3_21 = core_preW[131];
  assign _zz__zz_core_negDone_3_20 = {1'd0, _zz__zz_core_negDone_3_21};
  assign _zz__zz_core_negDone_3_23 = core_preW[163];
  assign _zz__zz_core_negDone_3_22 = {1'd0, _zz__zz_core_negDone_3_23};
  assign _zz__zz_core_negDone_3_25 = (_zz__zz_core_negDone_3_26 + _zz__zz_core_negDone_3_28);
  assign _zz__zz_core_negDone_3_24 = {1'd0, _zz__zz_core_negDone_3_25};
  assign _zz__zz_core_negDone_3_27 = core_preW[195];
  assign _zz__zz_core_negDone_3_26 = {1'd0, _zz__zz_core_negDone_3_27};
  assign _zz__zz_core_negDone_3_29 = core_preW[227];
  assign _zz__zz_core_negDone_3_28 = {1'd0, _zz__zz_core_negDone_3_29};
  assign _zz__zz_core_negDone_3_31 = (_zz__zz_core_negDone_3_32 + _zz__zz_core_negDone_3_46);
  assign _zz__zz_core_negDone_3_30 = {1'd0, _zz__zz_core_negDone_3_31};
  assign _zz__zz_core_negDone_3_33 = (_zz__zz_core_negDone_3_34 + _zz__zz_core_negDone_3_40);
  assign _zz__zz_core_negDone_3_32 = {1'd0, _zz__zz_core_negDone_3_33};
  assign _zz__zz_core_negDone_3_35 = (_zz__zz_core_negDone_3_36 + _zz__zz_core_negDone_3_38);
  assign _zz__zz_core_negDone_3_34 = {1'd0, _zz__zz_core_negDone_3_35};
  assign _zz__zz_core_negDone_3_37 = core_preW[259];
  assign _zz__zz_core_negDone_3_36 = {1'd0, _zz__zz_core_negDone_3_37};
  assign _zz__zz_core_negDone_3_39 = core_preW[291];
  assign _zz__zz_core_negDone_3_38 = {1'd0, _zz__zz_core_negDone_3_39};
  assign _zz__zz_core_negDone_3_41 = (_zz__zz_core_negDone_3_42 + _zz__zz_core_negDone_3_44);
  assign _zz__zz_core_negDone_3_40 = {1'd0, _zz__zz_core_negDone_3_41};
  assign _zz__zz_core_negDone_3_43 = core_preW[323];
  assign _zz__zz_core_negDone_3_42 = {1'd0, _zz__zz_core_negDone_3_43};
  assign _zz__zz_core_negDone_3_45 = core_preW[355];
  assign _zz__zz_core_negDone_3_44 = {1'd0, _zz__zz_core_negDone_3_45};
  assign _zz__zz_core_negDone_3_47 = (_zz__zz_core_negDone_3_48 + _zz__zz_core_negDone_3_54);
  assign _zz__zz_core_negDone_3_46 = {1'd0, _zz__zz_core_negDone_3_47};
  assign _zz__zz_core_negDone_3_49 = (_zz__zz_core_negDone_3_50 + _zz__zz_core_negDone_3_52);
  assign _zz__zz_core_negDone_3_48 = {1'd0, _zz__zz_core_negDone_3_49};
  assign _zz__zz_core_negDone_3_51 = core_preW[387];
  assign _zz__zz_core_negDone_3_50 = {1'd0, _zz__zz_core_negDone_3_51};
  assign _zz__zz_core_negDone_3_53 = core_preW[419];
  assign _zz__zz_core_negDone_3_52 = {1'd0, _zz__zz_core_negDone_3_53};
  assign _zz__zz_core_negDone_3_55 = (_zz__zz_core_negDone_3_56 + _zz__zz_core_negDone_3_58);
  assign _zz__zz_core_negDone_3_54 = {1'd0, _zz__zz_core_negDone_3_55};
  assign _zz__zz_core_negDone_3_57 = core_preW[451];
  assign _zz__zz_core_negDone_3_56 = {1'd0, _zz__zz_core_negDone_3_57};
  assign _zz__zz_core_negDone_3_59 = core_preW[483];
  assign _zz__zz_core_negDone_3_58 = {1'd0, _zz__zz_core_negDone_3_59};
  assign _zz__zz_core_negDone_3_1_1 = {3'd0, _zz_core_negDone_3};
  assign _zz__zz_core_negDone_3_1_2 = (_zz_core_negDone_3_1 + _zz__zz_core_negDone_3_1_3);
  assign _zz__zz_core_negDone_3_1_3 = {3'd0, _zz_core_negDone_3};
  assign _zz__zz_core_negDone_4_1 = (_zz__zz_core_negDone_4_2 + _zz__zz_core_negDone_4_16);
  assign _zz__zz_core_negDone_4 = {1'd0, _zz__zz_core_negDone_4_1};
  assign _zz__zz_core_negDone_4_3 = (_zz__zz_core_negDone_4_4 + _zz__zz_core_negDone_4_10);
  assign _zz__zz_core_negDone_4_2 = {1'd0, _zz__zz_core_negDone_4_3};
  assign _zz__zz_core_negDone_4_5 = (_zz__zz_core_negDone_4_6 + _zz__zz_core_negDone_4_8);
  assign _zz__zz_core_negDone_4_4 = {1'd0, _zz__zz_core_negDone_4_5};
  assign _zz__zz_core_negDone_4_7 = core_preW[4];
  assign _zz__zz_core_negDone_4_6 = {1'd0, _zz__zz_core_negDone_4_7};
  assign _zz__zz_core_negDone_4_9 = core_preW[36];
  assign _zz__zz_core_negDone_4_8 = {1'd0, _zz__zz_core_negDone_4_9};
  assign _zz__zz_core_negDone_4_11 = (_zz__zz_core_negDone_4_12 + _zz__zz_core_negDone_4_14);
  assign _zz__zz_core_negDone_4_10 = {1'd0, _zz__zz_core_negDone_4_11};
  assign _zz__zz_core_negDone_4_13 = core_preW[68];
  assign _zz__zz_core_negDone_4_12 = {1'd0, _zz__zz_core_negDone_4_13};
  assign _zz__zz_core_negDone_4_15 = core_preW[100];
  assign _zz__zz_core_negDone_4_14 = {1'd0, _zz__zz_core_negDone_4_15};
  assign _zz__zz_core_negDone_4_17 = (_zz__zz_core_negDone_4_18 + _zz__zz_core_negDone_4_24);
  assign _zz__zz_core_negDone_4_16 = {1'd0, _zz__zz_core_negDone_4_17};
  assign _zz__zz_core_negDone_4_19 = (_zz__zz_core_negDone_4_20 + _zz__zz_core_negDone_4_22);
  assign _zz__zz_core_negDone_4_18 = {1'd0, _zz__zz_core_negDone_4_19};
  assign _zz__zz_core_negDone_4_21 = core_preW[132];
  assign _zz__zz_core_negDone_4_20 = {1'd0, _zz__zz_core_negDone_4_21};
  assign _zz__zz_core_negDone_4_23 = core_preW[164];
  assign _zz__zz_core_negDone_4_22 = {1'd0, _zz__zz_core_negDone_4_23};
  assign _zz__zz_core_negDone_4_25 = (_zz__zz_core_negDone_4_26 + _zz__zz_core_negDone_4_28);
  assign _zz__zz_core_negDone_4_24 = {1'd0, _zz__zz_core_negDone_4_25};
  assign _zz__zz_core_negDone_4_27 = core_preW[196];
  assign _zz__zz_core_negDone_4_26 = {1'd0, _zz__zz_core_negDone_4_27};
  assign _zz__zz_core_negDone_4_29 = core_preW[228];
  assign _zz__zz_core_negDone_4_28 = {1'd0, _zz__zz_core_negDone_4_29};
  assign _zz__zz_core_negDone_4_31 = (_zz__zz_core_negDone_4_32 + _zz__zz_core_negDone_4_46);
  assign _zz__zz_core_negDone_4_30 = {1'd0, _zz__zz_core_negDone_4_31};
  assign _zz__zz_core_negDone_4_33 = (_zz__zz_core_negDone_4_34 + _zz__zz_core_negDone_4_40);
  assign _zz__zz_core_negDone_4_32 = {1'd0, _zz__zz_core_negDone_4_33};
  assign _zz__zz_core_negDone_4_35 = (_zz__zz_core_negDone_4_36 + _zz__zz_core_negDone_4_38);
  assign _zz__zz_core_negDone_4_34 = {1'd0, _zz__zz_core_negDone_4_35};
  assign _zz__zz_core_negDone_4_37 = core_preW[260];
  assign _zz__zz_core_negDone_4_36 = {1'd0, _zz__zz_core_negDone_4_37};
  assign _zz__zz_core_negDone_4_39 = core_preW[292];
  assign _zz__zz_core_negDone_4_38 = {1'd0, _zz__zz_core_negDone_4_39};
  assign _zz__zz_core_negDone_4_41 = (_zz__zz_core_negDone_4_42 + _zz__zz_core_negDone_4_44);
  assign _zz__zz_core_negDone_4_40 = {1'd0, _zz__zz_core_negDone_4_41};
  assign _zz__zz_core_negDone_4_43 = core_preW[324];
  assign _zz__zz_core_negDone_4_42 = {1'd0, _zz__zz_core_negDone_4_43};
  assign _zz__zz_core_negDone_4_45 = core_preW[356];
  assign _zz__zz_core_negDone_4_44 = {1'd0, _zz__zz_core_negDone_4_45};
  assign _zz__zz_core_negDone_4_47 = (_zz__zz_core_negDone_4_48 + _zz__zz_core_negDone_4_54);
  assign _zz__zz_core_negDone_4_46 = {1'd0, _zz__zz_core_negDone_4_47};
  assign _zz__zz_core_negDone_4_49 = (_zz__zz_core_negDone_4_50 + _zz__zz_core_negDone_4_52);
  assign _zz__zz_core_negDone_4_48 = {1'd0, _zz__zz_core_negDone_4_49};
  assign _zz__zz_core_negDone_4_51 = core_preW[388];
  assign _zz__zz_core_negDone_4_50 = {1'd0, _zz__zz_core_negDone_4_51};
  assign _zz__zz_core_negDone_4_53 = core_preW[420];
  assign _zz__zz_core_negDone_4_52 = {1'd0, _zz__zz_core_negDone_4_53};
  assign _zz__zz_core_negDone_4_55 = (_zz__zz_core_negDone_4_56 + _zz__zz_core_negDone_4_58);
  assign _zz__zz_core_negDone_4_54 = {1'd0, _zz__zz_core_negDone_4_55};
  assign _zz__zz_core_negDone_4_57 = core_preW[452];
  assign _zz__zz_core_negDone_4_56 = {1'd0, _zz__zz_core_negDone_4_57};
  assign _zz__zz_core_negDone_4_59 = core_preW[484];
  assign _zz__zz_core_negDone_4_58 = {1'd0, _zz__zz_core_negDone_4_59};
  assign _zz__zz_core_negDone_4_1_1 = {3'd0, _zz_core_negDone_4};
  assign _zz__zz_core_negDone_4_1_2 = (_zz_core_negDone_4_1 + _zz__zz_core_negDone_4_1_3);
  assign _zz__zz_core_negDone_4_1_3 = {3'd0, _zz_core_negDone_4};
  assign _zz__zz_core_negDone_5_1 = (_zz__zz_core_negDone_5_2 + _zz__zz_core_negDone_5_16);
  assign _zz__zz_core_negDone_5 = {1'd0, _zz__zz_core_negDone_5_1};
  assign _zz__zz_core_negDone_5_3 = (_zz__zz_core_negDone_5_4 + _zz__zz_core_negDone_5_10);
  assign _zz__zz_core_negDone_5_2 = {1'd0, _zz__zz_core_negDone_5_3};
  assign _zz__zz_core_negDone_5_5 = (_zz__zz_core_negDone_5_6 + _zz__zz_core_negDone_5_8);
  assign _zz__zz_core_negDone_5_4 = {1'd0, _zz__zz_core_negDone_5_5};
  assign _zz__zz_core_negDone_5_7 = core_preW[5];
  assign _zz__zz_core_negDone_5_6 = {1'd0, _zz__zz_core_negDone_5_7};
  assign _zz__zz_core_negDone_5_9 = core_preW[37];
  assign _zz__zz_core_negDone_5_8 = {1'd0, _zz__zz_core_negDone_5_9};
  assign _zz__zz_core_negDone_5_11 = (_zz__zz_core_negDone_5_12 + _zz__zz_core_negDone_5_14);
  assign _zz__zz_core_negDone_5_10 = {1'd0, _zz__zz_core_negDone_5_11};
  assign _zz__zz_core_negDone_5_13 = core_preW[69];
  assign _zz__zz_core_negDone_5_12 = {1'd0, _zz__zz_core_negDone_5_13};
  assign _zz__zz_core_negDone_5_15 = core_preW[101];
  assign _zz__zz_core_negDone_5_14 = {1'd0, _zz__zz_core_negDone_5_15};
  assign _zz__zz_core_negDone_5_17 = (_zz__zz_core_negDone_5_18 + _zz__zz_core_negDone_5_24);
  assign _zz__zz_core_negDone_5_16 = {1'd0, _zz__zz_core_negDone_5_17};
  assign _zz__zz_core_negDone_5_19 = (_zz__zz_core_negDone_5_20 + _zz__zz_core_negDone_5_22);
  assign _zz__zz_core_negDone_5_18 = {1'd0, _zz__zz_core_negDone_5_19};
  assign _zz__zz_core_negDone_5_21 = core_preW[133];
  assign _zz__zz_core_negDone_5_20 = {1'd0, _zz__zz_core_negDone_5_21};
  assign _zz__zz_core_negDone_5_23 = core_preW[165];
  assign _zz__zz_core_negDone_5_22 = {1'd0, _zz__zz_core_negDone_5_23};
  assign _zz__zz_core_negDone_5_25 = (_zz__zz_core_negDone_5_26 + _zz__zz_core_negDone_5_28);
  assign _zz__zz_core_negDone_5_24 = {1'd0, _zz__zz_core_negDone_5_25};
  assign _zz__zz_core_negDone_5_27 = core_preW[197];
  assign _zz__zz_core_negDone_5_26 = {1'd0, _zz__zz_core_negDone_5_27};
  assign _zz__zz_core_negDone_5_29 = core_preW[229];
  assign _zz__zz_core_negDone_5_28 = {1'd0, _zz__zz_core_negDone_5_29};
  assign _zz__zz_core_negDone_5_31 = (_zz__zz_core_negDone_5_32 + _zz__zz_core_negDone_5_46);
  assign _zz__zz_core_negDone_5_30 = {1'd0, _zz__zz_core_negDone_5_31};
  assign _zz__zz_core_negDone_5_33 = (_zz__zz_core_negDone_5_34 + _zz__zz_core_negDone_5_40);
  assign _zz__zz_core_negDone_5_32 = {1'd0, _zz__zz_core_negDone_5_33};
  assign _zz__zz_core_negDone_5_35 = (_zz__zz_core_negDone_5_36 + _zz__zz_core_negDone_5_38);
  assign _zz__zz_core_negDone_5_34 = {1'd0, _zz__zz_core_negDone_5_35};
  assign _zz__zz_core_negDone_5_37 = core_preW[261];
  assign _zz__zz_core_negDone_5_36 = {1'd0, _zz__zz_core_negDone_5_37};
  assign _zz__zz_core_negDone_5_39 = core_preW[293];
  assign _zz__zz_core_negDone_5_38 = {1'd0, _zz__zz_core_negDone_5_39};
  assign _zz__zz_core_negDone_5_41 = (_zz__zz_core_negDone_5_42 + _zz__zz_core_negDone_5_44);
  assign _zz__zz_core_negDone_5_40 = {1'd0, _zz__zz_core_negDone_5_41};
  assign _zz__zz_core_negDone_5_43 = core_preW[325];
  assign _zz__zz_core_negDone_5_42 = {1'd0, _zz__zz_core_negDone_5_43};
  assign _zz__zz_core_negDone_5_45 = core_preW[357];
  assign _zz__zz_core_negDone_5_44 = {1'd0, _zz__zz_core_negDone_5_45};
  assign _zz__zz_core_negDone_5_47 = (_zz__zz_core_negDone_5_48 + _zz__zz_core_negDone_5_54);
  assign _zz__zz_core_negDone_5_46 = {1'd0, _zz__zz_core_negDone_5_47};
  assign _zz__zz_core_negDone_5_49 = (_zz__zz_core_negDone_5_50 + _zz__zz_core_negDone_5_52);
  assign _zz__zz_core_negDone_5_48 = {1'd0, _zz__zz_core_negDone_5_49};
  assign _zz__zz_core_negDone_5_51 = core_preW[389];
  assign _zz__zz_core_negDone_5_50 = {1'd0, _zz__zz_core_negDone_5_51};
  assign _zz__zz_core_negDone_5_53 = core_preW[421];
  assign _zz__zz_core_negDone_5_52 = {1'd0, _zz__zz_core_negDone_5_53};
  assign _zz__zz_core_negDone_5_55 = (_zz__zz_core_negDone_5_56 + _zz__zz_core_negDone_5_58);
  assign _zz__zz_core_negDone_5_54 = {1'd0, _zz__zz_core_negDone_5_55};
  assign _zz__zz_core_negDone_5_57 = core_preW[453];
  assign _zz__zz_core_negDone_5_56 = {1'd0, _zz__zz_core_negDone_5_57};
  assign _zz__zz_core_negDone_5_59 = core_preW[485];
  assign _zz__zz_core_negDone_5_58 = {1'd0, _zz__zz_core_negDone_5_59};
  assign _zz__zz_core_negDone_5_1_1 = {3'd0, _zz_core_negDone_5};
  assign _zz__zz_core_negDone_5_1_2 = (_zz_core_negDone_5_1 + _zz__zz_core_negDone_5_1_3);
  assign _zz__zz_core_negDone_5_1_3 = {3'd0, _zz_core_negDone_5};
  assign _zz__zz_core_negDone_6_1 = (_zz__zz_core_negDone_6_2 + _zz__zz_core_negDone_6_16);
  assign _zz__zz_core_negDone_6 = {1'd0, _zz__zz_core_negDone_6_1};
  assign _zz__zz_core_negDone_6_3 = (_zz__zz_core_negDone_6_4 + _zz__zz_core_negDone_6_10);
  assign _zz__zz_core_negDone_6_2 = {1'd0, _zz__zz_core_negDone_6_3};
  assign _zz__zz_core_negDone_6_5 = (_zz__zz_core_negDone_6_6 + _zz__zz_core_negDone_6_8);
  assign _zz__zz_core_negDone_6_4 = {1'd0, _zz__zz_core_negDone_6_5};
  assign _zz__zz_core_negDone_6_7 = core_preW[6];
  assign _zz__zz_core_negDone_6_6 = {1'd0, _zz__zz_core_negDone_6_7};
  assign _zz__zz_core_negDone_6_9 = core_preW[38];
  assign _zz__zz_core_negDone_6_8 = {1'd0, _zz__zz_core_negDone_6_9};
  assign _zz__zz_core_negDone_6_11 = (_zz__zz_core_negDone_6_12 + _zz__zz_core_negDone_6_14);
  assign _zz__zz_core_negDone_6_10 = {1'd0, _zz__zz_core_negDone_6_11};
  assign _zz__zz_core_negDone_6_13 = core_preW[70];
  assign _zz__zz_core_negDone_6_12 = {1'd0, _zz__zz_core_negDone_6_13};
  assign _zz__zz_core_negDone_6_15 = core_preW[102];
  assign _zz__zz_core_negDone_6_14 = {1'd0, _zz__zz_core_negDone_6_15};
  assign _zz__zz_core_negDone_6_17 = (_zz__zz_core_negDone_6_18 + _zz__zz_core_negDone_6_24);
  assign _zz__zz_core_negDone_6_16 = {1'd0, _zz__zz_core_negDone_6_17};
  assign _zz__zz_core_negDone_6_19 = (_zz__zz_core_negDone_6_20 + _zz__zz_core_negDone_6_22);
  assign _zz__zz_core_negDone_6_18 = {1'd0, _zz__zz_core_negDone_6_19};
  assign _zz__zz_core_negDone_6_21 = core_preW[134];
  assign _zz__zz_core_negDone_6_20 = {1'd0, _zz__zz_core_negDone_6_21};
  assign _zz__zz_core_negDone_6_23 = core_preW[166];
  assign _zz__zz_core_negDone_6_22 = {1'd0, _zz__zz_core_negDone_6_23};
  assign _zz__zz_core_negDone_6_25 = (_zz__zz_core_negDone_6_26 + _zz__zz_core_negDone_6_28);
  assign _zz__zz_core_negDone_6_24 = {1'd0, _zz__zz_core_negDone_6_25};
  assign _zz__zz_core_negDone_6_27 = core_preW[198];
  assign _zz__zz_core_negDone_6_26 = {1'd0, _zz__zz_core_negDone_6_27};
  assign _zz__zz_core_negDone_6_29 = core_preW[230];
  assign _zz__zz_core_negDone_6_28 = {1'd0, _zz__zz_core_negDone_6_29};
  assign _zz__zz_core_negDone_6_31 = (_zz__zz_core_negDone_6_32 + _zz__zz_core_negDone_6_46);
  assign _zz__zz_core_negDone_6_30 = {1'd0, _zz__zz_core_negDone_6_31};
  assign _zz__zz_core_negDone_6_33 = (_zz__zz_core_negDone_6_34 + _zz__zz_core_negDone_6_40);
  assign _zz__zz_core_negDone_6_32 = {1'd0, _zz__zz_core_negDone_6_33};
  assign _zz__zz_core_negDone_6_35 = (_zz__zz_core_negDone_6_36 + _zz__zz_core_negDone_6_38);
  assign _zz__zz_core_negDone_6_34 = {1'd0, _zz__zz_core_negDone_6_35};
  assign _zz__zz_core_negDone_6_37 = core_preW[262];
  assign _zz__zz_core_negDone_6_36 = {1'd0, _zz__zz_core_negDone_6_37};
  assign _zz__zz_core_negDone_6_39 = core_preW[294];
  assign _zz__zz_core_negDone_6_38 = {1'd0, _zz__zz_core_negDone_6_39};
  assign _zz__zz_core_negDone_6_41 = (_zz__zz_core_negDone_6_42 + _zz__zz_core_negDone_6_44);
  assign _zz__zz_core_negDone_6_40 = {1'd0, _zz__zz_core_negDone_6_41};
  assign _zz__zz_core_negDone_6_43 = core_preW[326];
  assign _zz__zz_core_negDone_6_42 = {1'd0, _zz__zz_core_negDone_6_43};
  assign _zz__zz_core_negDone_6_45 = core_preW[358];
  assign _zz__zz_core_negDone_6_44 = {1'd0, _zz__zz_core_negDone_6_45};
  assign _zz__zz_core_negDone_6_47 = (_zz__zz_core_negDone_6_48 + _zz__zz_core_negDone_6_54);
  assign _zz__zz_core_negDone_6_46 = {1'd0, _zz__zz_core_negDone_6_47};
  assign _zz__zz_core_negDone_6_49 = (_zz__zz_core_negDone_6_50 + _zz__zz_core_negDone_6_52);
  assign _zz__zz_core_negDone_6_48 = {1'd0, _zz__zz_core_negDone_6_49};
  assign _zz__zz_core_negDone_6_51 = core_preW[390];
  assign _zz__zz_core_negDone_6_50 = {1'd0, _zz__zz_core_negDone_6_51};
  assign _zz__zz_core_negDone_6_53 = core_preW[422];
  assign _zz__zz_core_negDone_6_52 = {1'd0, _zz__zz_core_negDone_6_53};
  assign _zz__zz_core_negDone_6_55 = (_zz__zz_core_negDone_6_56 + _zz__zz_core_negDone_6_58);
  assign _zz__zz_core_negDone_6_54 = {1'd0, _zz__zz_core_negDone_6_55};
  assign _zz__zz_core_negDone_6_57 = core_preW[454];
  assign _zz__zz_core_negDone_6_56 = {1'd0, _zz__zz_core_negDone_6_57};
  assign _zz__zz_core_negDone_6_59 = core_preW[486];
  assign _zz__zz_core_negDone_6_58 = {1'd0, _zz__zz_core_negDone_6_59};
  assign _zz__zz_core_negDone_6_1_1 = {3'd0, _zz_core_negDone_6};
  assign _zz__zz_core_negDone_6_1_2 = (_zz_core_negDone_6_1 + _zz__zz_core_negDone_6_1_3);
  assign _zz__zz_core_negDone_6_1_3 = {3'd0, _zz_core_negDone_6};
  assign _zz__zz_core_negDone_7_1 = (_zz__zz_core_negDone_7_2 + _zz__zz_core_negDone_7_16);
  assign _zz__zz_core_negDone_7 = {1'd0, _zz__zz_core_negDone_7_1};
  assign _zz__zz_core_negDone_7_3 = (_zz__zz_core_negDone_7_4 + _zz__zz_core_negDone_7_10);
  assign _zz__zz_core_negDone_7_2 = {1'd0, _zz__zz_core_negDone_7_3};
  assign _zz__zz_core_negDone_7_5 = (_zz__zz_core_negDone_7_6 + _zz__zz_core_negDone_7_8);
  assign _zz__zz_core_negDone_7_4 = {1'd0, _zz__zz_core_negDone_7_5};
  assign _zz__zz_core_negDone_7_7 = core_preW[7];
  assign _zz__zz_core_negDone_7_6 = {1'd0, _zz__zz_core_negDone_7_7};
  assign _zz__zz_core_negDone_7_9 = core_preW[39];
  assign _zz__zz_core_negDone_7_8 = {1'd0, _zz__zz_core_negDone_7_9};
  assign _zz__zz_core_negDone_7_11 = (_zz__zz_core_negDone_7_12 + _zz__zz_core_negDone_7_14);
  assign _zz__zz_core_negDone_7_10 = {1'd0, _zz__zz_core_negDone_7_11};
  assign _zz__zz_core_negDone_7_13 = core_preW[71];
  assign _zz__zz_core_negDone_7_12 = {1'd0, _zz__zz_core_negDone_7_13};
  assign _zz__zz_core_negDone_7_15 = core_preW[103];
  assign _zz__zz_core_negDone_7_14 = {1'd0, _zz__zz_core_negDone_7_15};
  assign _zz__zz_core_negDone_7_17 = (_zz__zz_core_negDone_7_18 + _zz__zz_core_negDone_7_24);
  assign _zz__zz_core_negDone_7_16 = {1'd0, _zz__zz_core_negDone_7_17};
  assign _zz__zz_core_negDone_7_19 = (_zz__zz_core_negDone_7_20 + _zz__zz_core_negDone_7_22);
  assign _zz__zz_core_negDone_7_18 = {1'd0, _zz__zz_core_negDone_7_19};
  assign _zz__zz_core_negDone_7_21 = core_preW[135];
  assign _zz__zz_core_negDone_7_20 = {1'd0, _zz__zz_core_negDone_7_21};
  assign _zz__zz_core_negDone_7_23 = core_preW[167];
  assign _zz__zz_core_negDone_7_22 = {1'd0, _zz__zz_core_negDone_7_23};
  assign _zz__zz_core_negDone_7_25 = (_zz__zz_core_negDone_7_26 + _zz__zz_core_negDone_7_28);
  assign _zz__zz_core_negDone_7_24 = {1'd0, _zz__zz_core_negDone_7_25};
  assign _zz__zz_core_negDone_7_27 = core_preW[199];
  assign _zz__zz_core_negDone_7_26 = {1'd0, _zz__zz_core_negDone_7_27};
  assign _zz__zz_core_negDone_7_29 = core_preW[231];
  assign _zz__zz_core_negDone_7_28 = {1'd0, _zz__zz_core_negDone_7_29};
  assign _zz__zz_core_negDone_7_31 = (_zz__zz_core_negDone_7_32 + _zz__zz_core_negDone_7_46);
  assign _zz__zz_core_negDone_7_30 = {1'd0, _zz__zz_core_negDone_7_31};
  assign _zz__zz_core_negDone_7_33 = (_zz__zz_core_negDone_7_34 + _zz__zz_core_negDone_7_40);
  assign _zz__zz_core_negDone_7_32 = {1'd0, _zz__zz_core_negDone_7_33};
  assign _zz__zz_core_negDone_7_35 = (_zz__zz_core_negDone_7_36 + _zz__zz_core_negDone_7_38);
  assign _zz__zz_core_negDone_7_34 = {1'd0, _zz__zz_core_negDone_7_35};
  assign _zz__zz_core_negDone_7_37 = core_preW[263];
  assign _zz__zz_core_negDone_7_36 = {1'd0, _zz__zz_core_negDone_7_37};
  assign _zz__zz_core_negDone_7_39 = core_preW[295];
  assign _zz__zz_core_negDone_7_38 = {1'd0, _zz__zz_core_negDone_7_39};
  assign _zz__zz_core_negDone_7_41 = (_zz__zz_core_negDone_7_42 + _zz__zz_core_negDone_7_44);
  assign _zz__zz_core_negDone_7_40 = {1'd0, _zz__zz_core_negDone_7_41};
  assign _zz__zz_core_negDone_7_43 = core_preW[327];
  assign _zz__zz_core_negDone_7_42 = {1'd0, _zz__zz_core_negDone_7_43};
  assign _zz__zz_core_negDone_7_45 = core_preW[359];
  assign _zz__zz_core_negDone_7_44 = {1'd0, _zz__zz_core_negDone_7_45};
  assign _zz__zz_core_negDone_7_47 = (_zz__zz_core_negDone_7_48 + _zz__zz_core_negDone_7_54);
  assign _zz__zz_core_negDone_7_46 = {1'd0, _zz__zz_core_negDone_7_47};
  assign _zz__zz_core_negDone_7_49 = (_zz__zz_core_negDone_7_50 + _zz__zz_core_negDone_7_52);
  assign _zz__zz_core_negDone_7_48 = {1'd0, _zz__zz_core_negDone_7_49};
  assign _zz__zz_core_negDone_7_51 = core_preW[391];
  assign _zz__zz_core_negDone_7_50 = {1'd0, _zz__zz_core_negDone_7_51};
  assign _zz__zz_core_negDone_7_53 = core_preW[423];
  assign _zz__zz_core_negDone_7_52 = {1'd0, _zz__zz_core_negDone_7_53};
  assign _zz__zz_core_negDone_7_55 = (_zz__zz_core_negDone_7_56 + _zz__zz_core_negDone_7_58);
  assign _zz__zz_core_negDone_7_54 = {1'd0, _zz__zz_core_negDone_7_55};
  assign _zz__zz_core_negDone_7_57 = core_preW[455];
  assign _zz__zz_core_negDone_7_56 = {1'd0, _zz__zz_core_negDone_7_57};
  assign _zz__zz_core_negDone_7_59 = core_preW[487];
  assign _zz__zz_core_negDone_7_58 = {1'd0, _zz__zz_core_negDone_7_59};
  assign _zz__zz_core_negDone_7_1_1 = {3'd0, _zz_core_negDone_7};
  assign _zz__zz_core_negDone_7_1_2 = (_zz_core_negDone_7_1 + _zz__zz_core_negDone_7_1_3);
  assign _zz__zz_core_negDone_7_1_3 = {3'd0, _zz_core_negDone_7};
  assign _zz__zz_core_negDone_8_1 = (_zz__zz_core_negDone_8_2 + _zz__zz_core_negDone_8_16);
  assign _zz__zz_core_negDone_8 = {1'd0, _zz__zz_core_negDone_8_1};
  assign _zz__zz_core_negDone_8_3 = (_zz__zz_core_negDone_8_4 + _zz__zz_core_negDone_8_10);
  assign _zz__zz_core_negDone_8_2 = {1'd0, _zz__zz_core_negDone_8_3};
  assign _zz__zz_core_negDone_8_5 = (_zz__zz_core_negDone_8_6 + _zz__zz_core_negDone_8_8);
  assign _zz__zz_core_negDone_8_4 = {1'd0, _zz__zz_core_negDone_8_5};
  assign _zz__zz_core_negDone_8_7 = core_preW[8];
  assign _zz__zz_core_negDone_8_6 = {1'd0, _zz__zz_core_negDone_8_7};
  assign _zz__zz_core_negDone_8_9 = core_preW[40];
  assign _zz__zz_core_negDone_8_8 = {1'd0, _zz__zz_core_negDone_8_9};
  assign _zz__zz_core_negDone_8_11 = (_zz__zz_core_negDone_8_12 + _zz__zz_core_negDone_8_14);
  assign _zz__zz_core_negDone_8_10 = {1'd0, _zz__zz_core_negDone_8_11};
  assign _zz__zz_core_negDone_8_13 = core_preW[72];
  assign _zz__zz_core_negDone_8_12 = {1'd0, _zz__zz_core_negDone_8_13};
  assign _zz__zz_core_negDone_8_15 = core_preW[104];
  assign _zz__zz_core_negDone_8_14 = {1'd0, _zz__zz_core_negDone_8_15};
  assign _zz__zz_core_negDone_8_17 = (_zz__zz_core_negDone_8_18 + _zz__zz_core_negDone_8_24);
  assign _zz__zz_core_negDone_8_16 = {1'd0, _zz__zz_core_negDone_8_17};
  assign _zz__zz_core_negDone_8_19 = (_zz__zz_core_negDone_8_20 + _zz__zz_core_negDone_8_22);
  assign _zz__zz_core_negDone_8_18 = {1'd0, _zz__zz_core_negDone_8_19};
  assign _zz__zz_core_negDone_8_21 = core_preW[136];
  assign _zz__zz_core_negDone_8_20 = {1'd0, _zz__zz_core_negDone_8_21};
  assign _zz__zz_core_negDone_8_23 = core_preW[168];
  assign _zz__zz_core_negDone_8_22 = {1'd0, _zz__zz_core_negDone_8_23};
  assign _zz__zz_core_negDone_8_25 = (_zz__zz_core_negDone_8_26 + _zz__zz_core_negDone_8_28);
  assign _zz__zz_core_negDone_8_24 = {1'd0, _zz__zz_core_negDone_8_25};
  assign _zz__zz_core_negDone_8_27 = core_preW[200];
  assign _zz__zz_core_negDone_8_26 = {1'd0, _zz__zz_core_negDone_8_27};
  assign _zz__zz_core_negDone_8_29 = core_preW[232];
  assign _zz__zz_core_negDone_8_28 = {1'd0, _zz__zz_core_negDone_8_29};
  assign _zz__zz_core_negDone_8_31 = (_zz__zz_core_negDone_8_32 + _zz__zz_core_negDone_8_46);
  assign _zz__zz_core_negDone_8_30 = {1'd0, _zz__zz_core_negDone_8_31};
  assign _zz__zz_core_negDone_8_33 = (_zz__zz_core_negDone_8_34 + _zz__zz_core_negDone_8_40);
  assign _zz__zz_core_negDone_8_32 = {1'd0, _zz__zz_core_negDone_8_33};
  assign _zz__zz_core_negDone_8_35 = (_zz__zz_core_negDone_8_36 + _zz__zz_core_negDone_8_38);
  assign _zz__zz_core_negDone_8_34 = {1'd0, _zz__zz_core_negDone_8_35};
  assign _zz__zz_core_negDone_8_37 = core_preW[264];
  assign _zz__zz_core_negDone_8_36 = {1'd0, _zz__zz_core_negDone_8_37};
  assign _zz__zz_core_negDone_8_39 = core_preW[296];
  assign _zz__zz_core_negDone_8_38 = {1'd0, _zz__zz_core_negDone_8_39};
  assign _zz__zz_core_negDone_8_41 = (_zz__zz_core_negDone_8_42 + _zz__zz_core_negDone_8_44);
  assign _zz__zz_core_negDone_8_40 = {1'd0, _zz__zz_core_negDone_8_41};
  assign _zz__zz_core_negDone_8_43 = core_preW[328];
  assign _zz__zz_core_negDone_8_42 = {1'd0, _zz__zz_core_negDone_8_43};
  assign _zz__zz_core_negDone_8_45 = core_preW[360];
  assign _zz__zz_core_negDone_8_44 = {1'd0, _zz__zz_core_negDone_8_45};
  assign _zz__zz_core_negDone_8_47 = (_zz__zz_core_negDone_8_48 + _zz__zz_core_negDone_8_54);
  assign _zz__zz_core_negDone_8_46 = {1'd0, _zz__zz_core_negDone_8_47};
  assign _zz__zz_core_negDone_8_49 = (_zz__zz_core_negDone_8_50 + _zz__zz_core_negDone_8_52);
  assign _zz__zz_core_negDone_8_48 = {1'd0, _zz__zz_core_negDone_8_49};
  assign _zz__zz_core_negDone_8_51 = core_preW[392];
  assign _zz__zz_core_negDone_8_50 = {1'd0, _zz__zz_core_negDone_8_51};
  assign _zz__zz_core_negDone_8_53 = core_preW[424];
  assign _zz__zz_core_negDone_8_52 = {1'd0, _zz__zz_core_negDone_8_53};
  assign _zz__zz_core_negDone_8_55 = (_zz__zz_core_negDone_8_56 + _zz__zz_core_negDone_8_58);
  assign _zz__zz_core_negDone_8_54 = {1'd0, _zz__zz_core_negDone_8_55};
  assign _zz__zz_core_negDone_8_57 = core_preW[456];
  assign _zz__zz_core_negDone_8_56 = {1'd0, _zz__zz_core_negDone_8_57};
  assign _zz__zz_core_negDone_8_59 = core_preW[488];
  assign _zz__zz_core_negDone_8_58 = {1'd0, _zz__zz_core_negDone_8_59};
  assign _zz__zz_core_negDone_8_1_1 = {3'd0, _zz_core_negDone_8};
  assign _zz__zz_core_negDone_8_1_2 = (_zz_core_negDone_8_1 + _zz__zz_core_negDone_8_1_3);
  assign _zz__zz_core_negDone_8_1_3 = {3'd0, _zz_core_negDone_8};
  assign _zz__zz_core_negDone_9_1 = (_zz__zz_core_negDone_9_2 + _zz__zz_core_negDone_9_16);
  assign _zz__zz_core_negDone_9 = {1'd0, _zz__zz_core_negDone_9_1};
  assign _zz__zz_core_negDone_9_3 = (_zz__zz_core_negDone_9_4 + _zz__zz_core_negDone_9_10);
  assign _zz__zz_core_negDone_9_2 = {1'd0, _zz__zz_core_negDone_9_3};
  assign _zz__zz_core_negDone_9_5 = (_zz__zz_core_negDone_9_6 + _zz__zz_core_negDone_9_8);
  assign _zz__zz_core_negDone_9_4 = {1'd0, _zz__zz_core_negDone_9_5};
  assign _zz__zz_core_negDone_9_7 = core_preW[9];
  assign _zz__zz_core_negDone_9_6 = {1'd0, _zz__zz_core_negDone_9_7};
  assign _zz__zz_core_negDone_9_9 = core_preW[41];
  assign _zz__zz_core_negDone_9_8 = {1'd0, _zz__zz_core_negDone_9_9};
  assign _zz__zz_core_negDone_9_11 = (_zz__zz_core_negDone_9_12 + _zz__zz_core_negDone_9_14);
  assign _zz__zz_core_negDone_9_10 = {1'd0, _zz__zz_core_negDone_9_11};
  assign _zz__zz_core_negDone_9_13 = core_preW[73];
  assign _zz__zz_core_negDone_9_12 = {1'd0, _zz__zz_core_negDone_9_13};
  assign _zz__zz_core_negDone_9_15 = core_preW[105];
  assign _zz__zz_core_negDone_9_14 = {1'd0, _zz__zz_core_negDone_9_15};
  assign _zz__zz_core_negDone_9_17 = (_zz__zz_core_negDone_9_18 + _zz__zz_core_negDone_9_24);
  assign _zz__zz_core_negDone_9_16 = {1'd0, _zz__zz_core_negDone_9_17};
  assign _zz__zz_core_negDone_9_19 = (_zz__zz_core_negDone_9_20 + _zz__zz_core_negDone_9_22);
  assign _zz__zz_core_negDone_9_18 = {1'd0, _zz__zz_core_negDone_9_19};
  assign _zz__zz_core_negDone_9_21 = core_preW[137];
  assign _zz__zz_core_negDone_9_20 = {1'd0, _zz__zz_core_negDone_9_21};
  assign _zz__zz_core_negDone_9_23 = core_preW[169];
  assign _zz__zz_core_negDone_9_22 = {1'd0, _zz__zz_core_negDone_9_23};
  assign _zz__zz_core_negDone_9_25 = (_zz__zz_core_negDone_9_26 + _zz__zz_core_negDone_9_28);
  assign _zz__zz_core_negDone_9_24 = {1'd0, _zz__zz_core_negDone_9_25};
  assign _zz__zz_core_negDone_9_27 = core_preW[201];
  assign _zz__zz_core_negDone_9_26 = {1'd0, _zz__zz_core_negDone_9_27};
  assign _zz__zz_core_negDone_9_29 = core_preW[233];
  assign _zz__zz_core_negDone_9_28 = {1'd0, _zz__zz_core_negDone_9_29};
  assign _zz__zz_core_negDone_9_31 = (_zz__zz_core_negDone_9_32 + _zz__zz_core_negDone_9_46);
  assign _zz__zz_core_negDone_9_30 = {1'd0, _zz__zz_core_negDone_9_31};
  assign _zz__zz_core_negDone_9_33 = (_zz__zz_core_negDone_9_34 + _zz__zz_core_negDone_9_40);
  assign _zz__zz_core_negDone_9_32 = {1'd0, _zz__zz_core_negDone_9_33};
  assign _zz__zz_core_negDone_9_35 = (_zz__zz_core_negDone_9_36 + _zz__zz_core_negDone_9_38);
  assign _zz__zz_core_negDone_9_34 = {1'd0, _zz__zz_core_negDone_9_35};
  assign _zz__zz_core_negDone_9_37 = core_preW[265];
  assign _zz__zz_core_negDone_9_36 = {1'd0, _zz__zz_core_negDone_9_37};
  assign _zz__zz_core_negDone_9_39 = core_preW[297];
  assign _zz__zz_core_negDone_9_38 = {1'd0, _zz__zz_core_negDone_9_39};
  assign _zz__zz_core_negDone_9_41 = (_zz__zz_core_negDone_9_42 + _zz__zz_core_negDone_9_44);
  assign _zz__zz_core_negDone_9_40 = {1'd0, _zz__zz_core_negDone_9_41};
  assign _zz__zz_core_negDone_9_43 = core_preW[329];
  assign _zz__zz_core_negDone_9_42 = {1'd0, _zz__zz_core_negDone_9_43};
  assign _zz__zz_core_negDone_9_45 = core_preW[361];
  assign _zz__zz_core_negDone_9_44 = {1'd0, _zz__zz_core_negDone_9_45};
  assign _zz__zz_core_negDone_9_47 = (_zz__zz_core_negDone_9_48 + _zz__zz_core_negDone_9_54);
  assign _zz__zz_core_negDone_9_46 = {1'd0, _zz__zz_core_negDone_9_47};
  assign _zz__zz_core_negDone_9_49 = (_zz__zz_core_negDone_9_50 + _zz__zz_core_negDone_9_52);
  assign _zz__zz_core_negDone_9_48 = {1'd0, _zz__zz_core_negDone_9_49};
  assign _zz__zz_core_negDone_9_51 = core_preW[393];
  assign _zz__zz_core_negDone_9_50 = {1'd0, _zz__zz_core_negDone_9_51};
  assign _zz__zz_core_negDone_9_53 = core_preW[425];
  assign _zz__zz_core_negDone_9_52 = {1'd0, _zz__zz_core_negDone_9_53};
  assign _zz__zz_core_negDone_9_55 = (_zz__zz_core_negDone_9_56 + _zz__zz_core_negDone_9_58);
  assign _zz__zz_core_negDone_9_54 = {1'd0, _zz__zz_core_negDone_9_55};
  assign _zz__zz_core_negDone_9_57 = core_preW[457];
  assign _zz__zz_core_negDone_9_56 = {1'd0, _zz__zz_core_negDone_9_57};
  assign _zz__zz_core_negDone_9_59 = core_preW[489];
  assign _zz__zz_core_negDone_9_58 = {1'd0, _zz__zz_core_negDone_9_59};
  assign _zz__zz_core_negDone_9_1_1 = {3'd0, _zz_core_negDone_9};
  assign _zz__zz_core_negDone_9_1_2 = (_zz_core_negDone_9_1 + _zz__zz_core_negDone_9_1_3);
  assign _zz__zz_core_negDone_9_1_3 = {3'd0, _zz_core_negDone_9};
  assign _zz__zz_core_negDone_10_1 = (_zz__zz_core_negDone_10_2 + _zz__zz_core_negDone_10_16);
  assign _zz__zz_core_negDone_10 = {1'd0, _zz__zz_core_negDone_10_1};
  assign _zz__zz_core_negDone_10_3 = (_zz__zz_core_negDone_10_4 + _zz__zz_core_negDone_10_10);
  assign _zz__zz_core_negDone_10_2 = {1'd0, _zz__zz_core_negDone_10_3};
  assign _zz__zz_core_negDone_10_5 = (_zz__zz_core_negDone_10_6 + _zz__zz_core_negDone_10_8);
  assign _zz__zz_core_negDone_10_4 = {1'd0, _zz__zz_core_negDone_10_5};
  assign _zz__zz_core_negDone_10_7 = core_preW[10];
  assign _zz__zz_core_negDone_10_6 = {1'd0, _zz__zz_core_negDone_10_7};
  assign _zz__zz_core_negDone_10_9 = core_preW[42];
  assign _zz__zz_core_negDone_10_8 = {1'd0, _zz__zz_core_negDone_10_9};
  assign _zz__zz_core_negDone_10_11 = (_zz__zz_core_negDone_10_12 + _zz__zz_core_negDone_10_14);
  assign _zz__zz_core_negDone_10_10 = {1'd0, _zz__zz_core_negDone_10_11};
  assign _zz__zz_core_negDone_10_13 = core_preW[74];
  assign _zz__zz_core_negDone_10_12 = {1'd0, _zz__zz_core_negDone_10_13};
  assign _zz__zz_core_negDone_10_15 = core_preW[106];
  assign _zz__zz_core_negDone_10_14 = {1'd0, _zz__zz_core_negDone_10_15};
  assign _zz__zz_core_negDone_10_17 = (_zz__zz_core_negDone_10_18 + _zz__zz_core_negDone_10_24);
  assign _zz__zz_core_negDone_10_16 = {1'd0, _zz__zz_core_negDone_10_17};
  assign _zz__zz_core_negDone_10_19 = (_zz__zz_core_negDone_10_20 + _zz__zz_core_negDone_10_22);
  assign _zz__zz_core_negDone_10_18 = {1'd0, _zz__zz_core_negDone_10_19};
  assign _zz__zz_core_negDone_10_21 = core_preW[138];
  assign _zz__zz_core_negDone_10_20 = {1'd0, _zz__zz_core_negDone_10_21};
  assign _zz__zz_core_negDone_10_23 = core_preW[170];
  assign _zz__zz_core_negDone_10_22 = {1'd0, _zz__zz_core_negDone_10_23};
  assign _zz__zz_core_negDone_10_25 = (_zz__zz_core_negDone_10_26 + _zz__zz_core_negDone_10_28);
  assign _zz__zz_core_negDone_10_24 = {1'd0, _zz__zz_core_negDone_10_25};
  assign _zz__zz_core_negDone_10_27 = core_preW[202];
  assign _zz__zz_core_negDone_10_26 = {1'd0, _zz__zz_core_negDone_10_27};
  assign _zz__zz_core_negDone_10_29 = core_preW[234];
  assign _zz__zz_core_negDone_10_28 = {1'd0, _zz__zz_core_negDone_10_29};
  assign _zz__zz_core_negDone_10_31 = (_zz__zz_core_negDone_10_32 + _zz__zz_core_negDone_10_46);
  assign _zz__zz_core_negDone_10_30 = {1'd0, _zz__zz_core_negDone_10_31};
  assign _zz__zz_core_negDone_10_33 = (_zz__zz_core_negDone_10_34 + _zz__zz_core_negDone_10_40);
  assign _zz__zz_core_negDone_10_32 = {1'd0, _zz__zz_core_negDone_10_33};
  assign _zz__zz_core_negDone_10_35 = (_zz__zz_core_negDone_10_36 + _zz__zz_core_negDone_10_38);
  assign _zz__zz_core_negDone_10_34 = {1'd0, _zz__zz_core_negDone_10_35};
  assign _zz__zz_core_negDone_10_37 = core_preW[266];
  assign _zz__zz_core_negDone_10_36 = {1'd0, _zz__zz_core_negDone_10_37};
  assign _zz__zz_core_negDone_10_39 = core_preW[298];
  assign _zz__zz_core_negDone_10_38 = {1'd0, _zz__zz_core_negDone_10_39};
  assign _zz__zz_core_negDone_10_41 = (_zz__zz_core_negDone_10_42 + _zz__zz_core_negDone_10_44);
  assign _zz__zz_core_negDone_10_40 = {1'd0, _zz__zz_core_negDone_10_41};
  assign _zz__zz_core_negDone_10_43 = core_preW[330];
  assign _zz__zz_core_negDone_10_42 = {1'd0, _zz__zz_core_negDone_10_43};
  assign _zz__zz_core_negDone_10_45 = core_preW[362];
  assign _zz__zz_core_negDone_10_44 = {1'd0, _zz__zz_core_negDone_10_45};
  assign _zz__zz_core_negDone_10_47 = (_zz__zz_core_negDone_10_48 + _zz__zz_core_negDone_10_54);
  assign _zz__zz_core_negDone_10_46 = {1'd0, _zz__zz_core_negDone_10_47};
  assign _zz__zz_core_negDone_10_49 = (_zz__zz_core_negDone_10_50 + _zz__zz_core_negDone_10_52);
  assign _zz__zz_core_negDone_10_48 = {1'd0, _zz__zz_core_negDone_10_49};
  assign _zz__zz_core_negDone_10_51 = core_preW[394];
  assign _zz__zz_core_negDone_10_50 = {1'd0, _zz__zz_core_negDone_10_51};
  assign _zz__zz_core_negDone_10_53 = core_preW[426];
  assign _zz__zz_core_negDone_10_52 = {1'd0, _zz__zz_core_negDone_10_53};
  assign _zz__zz_core_negDone_10_55 = (_zz__zz_core_negDone_10_56 + _zz__zz_core_negDone_10_58);
  assign _zz__zz_core_negDone_10_54 = {1'd0, _zz__zz_core_negDone_10_55};
  assign _zz__zz_core_negDone_10_57 = core_preW[458];
  assign _zz__zz_core_negDone_10_56 = {1'd0, _zz__zz_core_negDone_10_57};
  assign _zz__zz_core_negDone_10_59 = core_preW[490];
  assign _zz__zz_core_negDone_10_58 = {1'd0, _zz__zz_core_negDone_10_59};
  assign _zz__zz_core_negDone_10_1_1 = {3'd0, _zz_core_negDone_10};
  assign _zz__zz_core_negDone_10_1_2 = (_zz_core_negDone_10_1 + _zz__zz_core_negDone_10_1_3);
  assign _zz__zz_core_negDone_10_1_3 = {3'd0, _zz_core_negDone_10};
  assign _zz__zz_core_negDone_11_1 = (_zz__zz_core_negDone_11_2 + _zz__zz_core_negDone_11_16);
  assign _zz__zz_core_negDone_11 = {1'd0, _zz__zz_core_negDone_11_1};
  assign _zz__zz_core_negDone_11_3 = (_zz__zz_core_negDone_11_4 + _zz__zz_core_negDone_11_10);
  assign _zz__zz_core_negDone_11_2 = {1'd0, _zz__zz_core_negDone_11_3};
  assign _zz__zz_core_negDone_11_5 = (_zz__zz_core_negDone_11_6 + _zz__zz_core_negDone_11_8);
  assign _zz__zz_core_negDone_11_4 = {1'd0, _zz__zz_core_negDone_11_5};
  assign _zz__zz_core_negDone_11_7 = core_preW[11];
  assign _zz__zz_core_negDone_11_6 = {1'd0, _zz__zz_core_negDone_11_7};
  assign _zz__zz_core_negDone_11_9 = core_preW[43];
  assign _zz__zz_core_negDone_11_8 = {1'd0, _zz__zz_core_negDone_11_9};
  assign _zz__zz_core_negDone_11_11 = (_zz__zz_core_negDone_11_12 + _zz__zz_core_negDone_11_14);
  assign _zz__zz_core_negDone_11_10 = {1'd0, _zz__zz_core_negDone_11_11};
  assign _zz__zz_core_negDone_11_13 = core_preW[75];
  assign _zz__zz_core_negDone_11_12 = {1'd0, _zz__zz_core_negDone_11_13};
  assign _zz__zz_core_negDone_11_15 = core_preW[107];
  assign _zz__zz_core_negDone_11_14 = {1'd0, _zz__zz_core_negDone_11_15};
  assign _zz__zz_core_negDone_11_17 = (_zz__zz_core_negDone_11_18 + _zz__zz_core_negDone_11_24);
  assign _zz__zz_core_negDone_11_16 = {1'd0, _zz__zz_core_negDone_11_17};
  assign _zz__zz_core_negDone_11_19 = (_zz__zz_core_negDone_11_20 + _zz__zz_core_negDone_11_22);
  assign _zz__zz_core_negDone_11_18 = {1'd0, _zz__zz_core_negDone_11_19};
  assign _zz__zz_core_negDone_11_21 = core_preW[139];
  assign _zz__zz_core_negDone_11_20 = {1'd0, _zz__zz_core_negDone_11_21};
  assign _zz__zz_core_negDone_11_23 = core_preW[171];
  assign _zz__zz_core_negDone_11_22 = {1'd0, _zz__zz_core_negDone_11_23};
  assign _zz__zz_core_negDone_11_25 = (_zz__zz_core_negDone_11_26 + _zz__zz_core_negDone_11_28);
  assign _zz__zz_core_negDone_11_24 = {1'd0, _zz__zz_core_negDone_11_25};
  assign _zz__zz_core_negDone_11_27 = core_preW[203];
  assign _zz__zz_core_negDone_11_26 = {1'd0, _zz__zz_core_negDone_11_27};
  assign _zz__zz_core_negDone_11_29 = core_preW[235];
  assign _zz__zz_core_negDone_11_28 = {1'd0, _zz__zz_core_negDone_11_29};
  assign _zz__zz_core_negDone_11_31 = (_zz__zz_core_negDone_11_32 + _zz__zz_core_negDone_11_46);
  assign _zz__zz_core_negDone_11_30 = {1'd0, _zz__zz_core_negDone_11_31};
  assign _zz__zz_core_negDone_11_33 = (_zz__zz_core_negDone_11_34 + _zz__zz_core_negDone_11_40);
  assign _zz__zz_core_negDone_11_32 = {1'd0, _zz__zz_core_negDone_11_33};
  assign _zz__zz_core_negDone_11_35 = (_zz__zz_core_negDone_11_36 + _zz__zz_core_negDone_11_38);
  assign _zz__zz_core_negDone_11_34 = {1'd0, _zz__zz_core_negDone_11_35};
  assign _zz__zz_core_negDone_11_37 = core_preW[267];
  assign _zz__zz_core_negDone_11_36 = {1'd0, _zz__zz_core_negDone_11_37};
  assign _zz__zz_core_negDone_11_39 = core_preW[299];
  assign _zz__zz_core_negDone_11_38 = {1'd0, _zz__zz_core_negDone_11_39};
  assign _zz__zz_core_negDone_11_41 = (_zz__zz_core_negDone_11_42 + _zz__zz_core_negDone_11_44);
  assign _zz__zz_core_negDone_11_40 = {1'd0, _zz__zz_core_negDone_11_41};
  assign _zz__zz_core_negDone_11_43 = core_preW[331];
  assign _zz__zz_core_negDone_11_42 = {1'd0, _zz__zz_core_negDone_11_43};
  assign _zz__zz_core_negDone_11_45 = core_preW[363];
  assign _zz__zz_core_negDone_11_44 = {1'd0, _zz__zz_core_negDone_11_45};
  assign _zz__zz_core_negDone_11_47 = (_zz__zz_core_negDone_11_48 + _zz__zz_core_negDone_11_54);
  assign _zz__zz_core_negDone_11_46 = {1'd0, _zz__zz_core_negDone_11_47};
  assign _zz__zz_core_negDone_11_49 = (_zz__zz_core_negDone_11_50 + _zz__zz_core_negDone_11_52);
  assign _zz__zz_core_negDone_11_48 = {1'd0, _zz__zz_core_negDone_11_49};
  assign _zz__zz_core_negDone_11_51 = core_preW[395];
  assign _zz__zz_core_negDone_11_50 = {1'd0, _zz__zz_core_negDone_11_51};
  assign _zz__zz_core_negDone_11_53 = core_preW[427];
  assign _zz__zz_core_negDone_11_52 = {1'd0, _zz__zz_core_negDone_11_53};
  assign _zz__zz_core_negDone_11_55 = (_zz__zz_core_negDone_11_56 + _zz__zz_core_negDone_11_58);
  assign _zz__zz_core_negDone_11_54 = {1'd0, _zz__zz_core_negDone_11_55};
  assign _zz__zz_core_negDone_11_57 = core_preW[459];
  assign _zz__zz_core_negDone_11_56 = {1'd0, _zz__zz_core_negDone_11_57};
  assign _zz__zz_core_negDone_11_59 = core_preW[491];
  assign _zz__zz_core_negDone_11_58 = {1'd0, _zz__zz_core_negDone_11_59};
  assign _zz__zz_core_negDone_11_1_1 = {3'd0, _zz_core_negDone_11};
  assign _zz__zz_core_negDone_11_1_2 = (_zz_core_negDone_11_1 + _zz__zz_core_negDone_11_1_3);
  assign _zz__zz_core_negDone_11_1_3 = {3'd0, _zz_core_negDone_11};
  assign _zz__zz_core_negDone_12_1 = (_zz__zz_core_negDone_12_2 + _zz__zz_core_negDone_12_16);
  assign _zz__zz_core_negDone_12 = {1'd0, _zz__zz_core_negDone_12_1};
  assign _zz__zz_core_negDone_12_3 = (_zz__zz_core_negDone_12_4 + _zz__zz_core_negDone_12_10);
  assign _zz__zz_core_negDone_12_2 = {1'd0, _zz__zz_core_negDone_12_3};
  assign _zz__zz_core_negDone_12_5 = (_zz__zz_core_negDone_12_6 + _zz__zz_core_negDone_12_8);
  assign _zz__zz_core_negDone_12_4 = {1'd0, _zz__zz_core_negDone_12_5};
  assign _zz__zz_core_negDone_12_7 = core_preW[12];
  assign _zz__zz_core_negDone_12_6 = {1'd0, _zz__zz_core_negDone_12_7};
  assign _zz__zz_core_negDone_12_9 = core_preW[44];
  assign _zz__zz_core_negDone_12_8 = {1'd0, _zz__zz_core_negDone_12_9};
  assign _zz__zz_core_negDone_12_11 = (_zz__zz_core_negDone_12_12 + _zz__zz_core_negDone_12_14);
  assign _zz__zz_core_negDone_12_10 = {1'd0, _zz__zz_core_negDone_12_11};
  assign _zz__zz_core_negDone_12_13 = core_preW[76];
  assign _zz__zz_core_negDone_12_12 = {1'd0, _zz__zz_core_negDone_12_13};
  assign _zz__zz_core_negDone_12_15 = core_preW[108];
  assign _zz__zz_core_negDone_12_14 = {1'd0, _zz__zz_core_negDone_12_15};
  assign _zz__zz_core_negDone_12_17 = (_zz__zz_core_negDone_12_18 + _zz__zz_core_negDone_12_24);
  assign _zz__zz_core_negDone_12_16 = {1'd0, _zz__zz_core_negDone_12_17};
  assign _zz__zz_core_negDone_12_19 = (_zz__zz_core_negDone_12_20 + _zz__zz_core_negDone_12_22);
  assign _zz__zz_core_negDone_12_18 = {1'd0, _zz__zz_core_negDone_12_19};
  assign _zz__zz_core_negDone_12_21 = core_preW[140];
  assign _zz__zz_core_negDone_12_20 = {1'd0, _zz__zz_core_negDone_12_21};
  assign _zz__zz_core_negDone_12_23 = core_preW[172];
  assign _zz__zz_core_negDone_12_22 = {1'd0, _zz__zz_core_negDone_12_23};
  assign _zz__zz_core_negDone_12_25 = (_zz__zz_core_negDone_12_26 + _zz__zz_core_negDone_12_28);
  assign _zz__zz_core_negDone_12_24 = {1'd0, _zz__zz_core_negDone_12_25};
  assign _zz__zz_core_negDone_12_27 = core_preW[204];
  assign _zz__zz_core_negDone_12_26 = {1'd0, _zz__zz_core_negDone_12_27};
  assign _zz__zz_core_negDone_12_29 = core_preW[236];
  assign _zz__zz_core_negDone_12_28 = {1'd0, _zz__zz_core_negDone_12_29};
  assign _zz__zz_core_negDone_12_31 = (_zz__zz_core_negDone_12_32 + _zz__zz_core_negDone_12_46);
  assign _zz__zz_core_negDone_12_30 = {1'd0, _zz__zz_core_negDone_12_31};
  assign _zz__zz_core_negDone_12_33 = (_zz__zz_core_negDone_12_34 + _zz__zz_core_negDone_12_40);
  assign _zz__zz_core_negDone_12_32 = {1'd0, _zz__zz_core_negDone_12_33};
  assign _zz__zz_core_negDone_12_35 = (_zz__zz_core_negDone_12_36 + _zz__zz_core_negDone_12_38);
  assign _zz__zz_core_negDone_12_34 = {1'd0, _zz__zz_core_negDone_12_35};
  assign _zz__zz_core_negDone_12_37 = core_preW[268];
  assign _zz__zz_core_negDone_12_36 = {1'd0, _zz__zz_core_negDone_12_37};
  assign _zz__zz_core_negDone_12_39 = core_preW[300];
  assign _zz__zz_core_negDone_12_38 = {1'd0, _zz__zz_core_negDone_12_39};
  assign _zz__zz_core_negDone_12_41 = (_zz__zz_core_negDone_12_42 + _zz__zz_core_negDone_12_44);
  assign _zz__zz_core_negDone_12_40 = {1'd0, _zz__zz_core_negDone_12_41};
  assign _zz__zz_core_negDone_12_43 = core_preW[332];
  assign _zz__zz_core_negDone_12_42 = {1'd0, _zz__zz_core_negDone_12_43};
  assign _zz__zz_core_negDone_12_45 = core_preW[364];
  assign _zz__zz_core_negDone_12_44 = {1'd0, _zz__zz_core_negDone_12_45};
  assign _zz__zz_core_negDone_12_47 = (_zz__zz_core_negDone_12_48 + _zz__zz_core_negDone_12_54);
  assign _zz__zz_core_negDone_12_46 = {1'd0, _zz__zz_core_negDone_12_47};
  assign _zz__zz_core_negDone_12_49 = (_zz__zz_core_negDone_12_50 + _zz__zz_core_negDone_12_52);
  assign _zz__zz_core_negDone_12_48 = {1'd0, _zz__zz_core_negDone_12_49};
  assign _zz__zz_core_negDone_12_51 = core_preW[396];
  assign _zz__zz_core_negDone_12_50 = {1'd0, _zz__zz_core_negDone_12_51};
  assign _zz__zz_core_negDone_12_53 = core_preW[428];
  assign _zz__zz_core_negDone_12_52 = {1'd0, _zz__zz_core_negDone_12_53};
  assign _zz__zz_core_negDone_12_55 = (_zz__zz_core_negDone_12_56 + _zz__zz_core_negDone_12_58);
  assign _zz__zz_core_negDone_12_54 = {1'd0, _zz__zz_core_negDone_12_55};
  assign _zz__zz_core_negDone_12_57 = core_preW[460];
  assign _zz__zz_core_negDone_12_56 = {1'd0, _zz__zz_core_negDone_12_57};
  assign _zz__zz_core_negDone_12_59 = core_preW[492];
  assign _zz__zz_core_negDone_12_58 = {1'd0, _zz__zz_core_negDone_12_59};
  assign _zz__zz_core_negDone_12_1_1 = {3'd0, _zz_core_negDone_12};
  assign _zz__zz_core_negDone_12_1_2 = (_zz_core_negDone_12_1 + _zz__zz_core_negDone_12_1_3);
  assign _zz__zz_core_negDone_12_1_3 = {3'd0, _zz_core_negDone_12};
  assign _zz__zz_core_negDone_13_1 = (_zz__zz_core_negDone_13_2 + _zz__zz_core_negDone_13_16);
  assign _zz__zz_core_negDone_13 = {1'd0, _zz__zz_core_negDone_13_1};
  assign _zz__zz_core_negDone_13_3 = (_zz__zz_core_negDone_13_4 + _zz__zz_core_negDone_13_10);
  assign _zz__zz_core_negDone_13_2 = {1'd0, _zz__zz_core_negDone_13_3};
  assign _zz__zz_core_negDone_13_5 = (_zz__zz_core_negDone_13_6 + _zz__zz_core_negDone_13_8);
  assign _zz__zz_core_negDone_13_4 = {1'd0, _zz__zz_core_negDone_13_5};
  assign _zz__zz_core_negDone_13_7 = core_preW[13];
  assign _zz__zz_core_negDone_13_6 = {1'd0, _zz__zz_core_negDone_13_7};
  assign _zz__zz_core_negDone_13_9 = core_preW[45];
  assign _zz__zz_core_negDone_13_8 = {1'd0, _zz__zz_core_negDone_13_9};
  assign _zz__zz_core_negDone_13_11 = (_zz__zz_core_negDone_13_12 + _zz__zz_core_negDone_13_14);
  assign _zz__zz_core_negDone_13_10 = {1'd0, _zz__zz_core_negDone_13_11};
  assign _zz__zz_core_negDone_13_13 = core_preW[77];
  assign _zz__zz_core_negDone_13_12 = {1'd0, _zz__zz_core_negDone_13_13};
  assign _zz__zz_core_negDone_13_15 = core_preW[109];
  assign _zz__zz_core_negDone_13_14 = {1'd0, _zz__zz_core_negDone_13_15};
  assign _zz__zz_core_negDone_13_17 = (_zz__zz_core_negDone_13_18 + _zz__zz_core_negDone_13_24);
  assign _zz__zz_core_negDone_13_16 = {1'd0, _zz__zz_core_negDone_13_17};
  assign _zz__zz_core_negDone_13_19 = (_zz__zz_core_negDone_13_20 + _zz__zz_core_negDone_13_22);
  assign _zz__zz_core_negDone_13_18 = {1'd0, _zz__zz_core_negDone_13_19};
  assign _zz__zz_core_negDone_13_21 = core_preW[141];
  assign _zz__zz_core_negDone_13_20 = {1'd0, _zz__zz_core_negDone_13_21};
  assign _zz__zz_core_negDone_13_23 = core_preW[173];
  assign _zz__zz_core_negDone_13_22 = {1'd0, _zz__zz_core_negDone_13_23};
  assign _zz__zz_core_negDone_13_25 = (_zz__zz_core_negDone_13_26 + _zz__zz_core_negDone_13_28);
  assign _zz__zz_core_negDone_13_24 = {1'd0, _zz__zz_core_negDone_13_25};
  assign _zz__zz_core_negDone_13_27 = core_preW[205];
  assign _zz__zz_core_negDone_13_26 = {1'd0, _zz__zz_core_negDone_13_27};
  assign _zz__zz_core_negDone_13_29 = core_preW[237];
  assign _zz__zz_core_negDone_13_28 = {1'd0, _zz__zz_core_negDone_13_29};
  assign _zz__zz_core_negDone_13_31 = (_zz__zz_core_negDone_13_32 + _zz__zz_core_negDone_13_46);
  assign _zz__zz_core_negDone_13_30 = {1'd0, _zz__zz_core_negDone_13_31};
  assign _zz__zz_core_negDone_13_33 = (_zz__zz_core_negDone_13_34 + _zz__zz_core_negDone_13_40);
  assign _zz__zz_core_negDone_13_32 = {1'd0, _zz__zz_core_negDone_13_33};
  assign _zz__zz_core_negDone_13_35 = (_zz__zz_core_negDone_13_36 + _zz__zz_core_negDone_13_38);
  assign _zz__zz_core_negDone_13_34 = {1'd0, _zz__zz_core_negDone_13_35};
  assign _zz__zz_core_negDone_13_37 = core_preW[269];
  assign _zz__zz_core_negDone_13_36 = {1'd0, _zz__zz_core_negDone_13_37};
  assign _zz__zz_core_negDone_13_39 = core_preW[301];
  assign _zz__zz_core_negDone_13_38 = {1'd0, _zz__zz_core_negDone_13_39};
  assign _zz__zz_core_negDone_13_41 = (_zz__zz_core_negDone_13_42 + _zz__zz_core_negDone_13_44);
  assign _zz__zz_core_negDone_13_40 = {1'd0, _zz__zz_core_negDone_13_41};
  assign _zz__zz_core_negDone_13_43 = core_preW[333];
  assign _zz__zz_core_negDone_13_42 = {1'd0, _zz__zz_core_negDone_13_43};
  assign _zz__zz_core_negDone_13_45 = core_preW[365];
  assign _zz__zz_core_negDone_13_44 = {1'd0, _zz__zz_core_negDone_13_45};
  assign _zz__zz_core_negDone_13_47 = (_zz__zz_core_negDone_13_48 + _zz__zz_core_negDone_13_54);
  assign _zz__zz_core_negDone_13_46 = {1'd0, _zz__zz_core_negDone_13_47};
  assign _zz__zz_core_negDone_13_49 = (_zz__zz_core_negDone_13_50 + _zz__zz_core_negDone_13_52);
  assign _zz__zz_core_negDone_13_48 = {1'd0, _zz__zz_core_negDone_13_49};
  assign _zz__zz_core_negDone_13_51 = core_preW[397];
  assign _zz__zz_core_negDone_13_50 = {1'd0, _zz__zz_core_negDone_13_51};
  assign _zz__zz_core_negDone_13_53 = core_preW[429];
  assign _zz__zz_core_negDone_13_52 = {1'd0, _zz__zz_core_negDone_13_53};
  assign _zz__zz_core_negDone_13_55 = (_zz__zz_core_negDone_13_56 + _zz__zz_core_negDone_13_58);
  assign _zz__zz_core_negDone_13_54 = {1'd0, _zz__zz_core_negDone_13_55};
  assign _zz__zz_core_negDone_13_57 = core_preW[461];
  assign _zz__zz_core_negDone_13_56 = {1'd0, _zz__zz_core_negDone_13_57};
  assign _zz__zz_core_negDone_13_59 = core_preW[493];
  assign _zz__zz_core_negDone_13_58 = {1'd0, _zz__zz_core_negDone_13_59};
  assign _zz__zz_core_negDone_13_1_1 = {3'd0, _zz_core_negDone_13};
  assign _zz__zz_core_negDone_13_1_2 = (_zz_core_negDone_13_1 + _zz__zz_core_negDone_13_1_3);
  assign _zz__zz_core_negDone_13_1_3 = {3'd0, _zz_core_negDone_13};
  assign _zz__zz_core_negDone_14_1 = (_zz__zz_core_negDone_14_2 + _zz__zz_core_negDone_14_16);
  assign _zz__zz_core_negDone_14 = {1'd0, _zz__zz_core_negDone_14_1};
  assign _zz__zz_core_negDone_14_3 = (_zz__zz_core_negDone_14_4 + _zz__zz_core_negDone_14_10);
  assign _zz__zz_core_negDone_14_2 = {1'd0, _zz__zz_core_negDone_14_3};
  assign _zz__zz_core_negDone_14_5 = (_zz__zz_core_negDone_14_6 + _zz__zz_core_negDone_14_8);
  assign _zz__zz_core_negDone_14_4 = {1'd0, _zz__zz_core_negDone_14_5};
  assign _zz__zz_core_negDone_14_7 = core_preW[14];
  assign _zz__zz_core_negDone_14_6 = {1'd0, _zz__zz_core_negDone_14_7};
  assign _zz__zz_core_negDone_14_9 = core_preW[46];
  assign _zz__zz_core_negDone_14_8 = {1'd0, _zz__zz_core_negDone_14_9};
  assign _zz__zz_core_negDone_14_11 = (_zz__zz_core_negDone_14_12 + _zz__zz_core_negDone_14_14);
  assign _zz__zz_core_negDone_14_10 = {1'd0, _zz__zz_core_negDone_14_11};
  assign _zz__zz_core_negDone_14_13 = core_preW[78];
  assign _zz__zz_core_negDone_14_12 = {1'd0, _zz__zz_core_negDone_14_13};
  assign _zz__zz_core_negDone_14_15 = core_preW[110];
  assign _zz__zz_core_negDone_14_14 = {1'd0, _zz__zz_core_negDone_14_15};
  assign _zz__zz_core_negDone_14_17 = (_zz__zz_core_negDone_14_18 + _zz__zz_core_negDone_14_24);
  assign _zz__zz_core_negDone_14_16 = {1'd0, _zz__zz_core_negDone_14_17};
  assign _zz__zz_core_negDone_14_19 = (_zz__zz_core_negDone_14_20 + _zz__zz_core_negDone_14_22);
  assign _zz__zz_core_negDone_14_18 = {1'd0, _zz__zz_core_negDone_14_19};
  assign _zz__zz_core_negDone_14_21 = core_preW[142];
  assign _zz__zz_core_negDone_14_20 = {1'd0, _zz__zz_core_negDone_14_21};
  assign _zz__zz_core_negDone_14_23 = core_preW[174];
  assign _zz__zz_core_negDone_14_22 = {1'd0, _zz__zz_core_negDone_14_23};
  assign _zz__zz_core_negDone_14_25 = (_zz__zz_core_negDone_14_26 + _zz__zz_core_negDone_14_28);
  assign _zz__zz_core_negDone_14_24 = {1'd0, _zz__zz_core_negDone_14_25};
  assign _zz__zz_core_negDone_14_27 = core_preW[206];
  assign _zz__zz_core_negDone_14_26 = {1'd0, _zz__zz_core_negDone_14_27};
  assign _zz__zz_core_negDone_14_29 = core_preW[238];
  assign _zz__zz_core_negDone_14_28 = {1'd0, _zz__zz_core_negDone_14_29};
  assign _zz__zz_core_negDone_14_31 = (_zz__zz_core_negDone_14_32 + _zz__zz_core_negDone_14_46);
  assign _zz__zz_core_negDone_14_30 = {1'd0, _zz__zz_core_negDone_14_31};
  assign _zz__zz_core_negDone_14_33 = (_zz__zz_core_negDone_14_34 + _zz__zz_core_negDone_14_40);
  assign _zz__zz_core_negDone_14_32 = {1'd0, _zz__zz_core_negDone_14_33};
  assign _zz__zz_core_negDone_14_35 = (_zz__zz_core_negDone_14_36 + _zz__zz_core_negDone_14_38);
  assign _zz__zz_core_negDone_14_34 = {1'd0, _zz__zz_core_negDone_14_35};
  assign _zz__zz_core_negDone_14_37 = core_preW[270];
  assign _zz__zz_core_negDone_14_36 = {1'd0, _zz__zz_core_negDone_14_37};
  assign _zz__zz_core_negDone_14_39 = core_preW[302];
  assign _zz__zz_core_negDone_14_38 = {1'd0, _zz__zz_core_negDone_14_39};
  assign _zz__zz_core_negDone_14_41 = (_zz__zz_core_negDone_14_42 + _zz__zz_core_negDone_14_44);
  assign _zz__zz_core_negDone_14_40 = {1'd0, _zz__zz_core_negDone_14_41};
  assign _zz__zz_core_negDone_14_43 = core_preW[334];
  assign _zz__zz_core_negDone_14_42 = {1'd0, _zz__zz_core_negDone_14_43};
  assign _zz__zz_core_negDone_14_45 = core_preW[366];
  assign _zz__zz_core_negDone_14_44 = {1'd0, _zz__zz_core_negDone_14_45};
  assign _zz__zz_core_negDone_14_47 = (_zz__zz_core_negDone_14_48 + _zz__zz_core_negDone_14_54);
  assign _zz__zz_core_negDone_14_46 = {1'd0, _zz__zz_core_negDone_14_47};
  assign _zz__zz_core_negDone_14_49 = (_zz__zz_core_negDone_14_50 + _zz__zz_core_negDone_14_52);
  assign _zz__zz_core_negDone_14_48 = {1'd0, _zz__zz_core_negDone_14_49};
  assign _zz__zz_core_negDone_14_51 = core_preW[398];
  assign _zz__zz_core_negDone_14_50 = {1'd0, _zz__zz_core_negDone_14_51};
  assign _zz__zz_core_negDone_14_53 = core_preW[430];
  assign _zz__zz_core_negDone_14_52 = {1'd0, _zz__zz_core_negDone_14_53};
  assign _zz__zz_core_negDone_14_55 = (_zz__zz_core_negDone_14_56 + _zz__zz_core_negDone_14_58);
  assign _zz__zz_core_negDone_14_54 = {1'd0, _zz__zz_core_negDone_14_55};
  assign _zz__zz_core_negDone_14_57 = core_preW[462];
  assign _zz__zz_core_negDone_14_56 = {1'd0, _zz__zz_core_negDone_14_57};
  assign _zz__zz_core_negDone_14_59 = core_preW[494];
  assign _zz__zz_core_negDone_14_58 = {1'd0, _zz__zz_core_negDone_14_59};
  assign _zz__zz_core_negDone_14_1_1 = {3'd0, _zz_core_negDone_14};
  assign _zz__zz_core_negDone_14_1_2 = (_zz_core_negDone_14_1 + _zz__zz_core_negDone_14_1_3);
  assign _zz__zz_core_negDone_14_1_3 = {3'd0, _zz_core_negDone_14};
  assign _zz__zz_core_negDone_15_1 = (_zz__zz_core_negDone_15_2 + _zz__zz_core_negDone_15_16);
  assign _zz__zz_core_negDone_15 = {1'd0, _zz__zz_core_negDone_15_1};
  assign _zz__zz_core_negDone_15_3 = (_zz__zz_core_negDone_15_4 + _zz__zz_core_negDone_15_10);
  assign _zz__zz_core_negDone_15_2 = {1'd0, _zz__zz_core_negDone_15_3};
  assign _zz__zz_core_negDone_15_5 = (_zz__zz_core_negDone_15_6 + _zz__zz_core_negDone_15_8);
  assign _zz__zz_core_negDone_15_4 = {1'd0, _zz__zz_core_negDone_15_5};
  assign _zz__zz_core_negDone_15_7 = core_preW[15];
  assign _zz__zz_core_negDone_15_6 = {1'd0, _zz__zz_core_negDone_15_7};
  assign _zz__zz_core_negDone_15_9 = core_preW[47];
  assign _zz__zz_core_negDone_15_8 = {1'd0, _zz__zz_core_negDone_15_9};
  assign _zz__zz_core_negDone_15_11 = (_zz__zz_core_negDone_15_12 + _zz__zz_core_negDone_15_14);
  assign _zz__zz_core_negDone_15_10 = {1'd0, _zz__zz_core_negDone_15_11};
  assign _zz__zz_core_negDone_15_13 = core_preW[79];
  assign _zz__zz_core_negDone_15_12 = {1'd0, _zz__zz_core_negDone_15_13};
  assign _zz__zz_core_negDone_15_15 = core_preW[111];
  assign _zz__zz_core_negDone_15_14 = {1'd0, _zz__zz_core_negDone_15_15};
  assign _zz__zz_core_negDone_15_17 = (_zz__zz_core_negDone_15_18 + _zz__zz_core_negDone_15_24);
  assign _zz__zz_core_negDone_15_16 = {1'd0, _zz__zz_core_negDone_15_17};
  assign _zz__zz_core_negDone_15_19 = (_zz__zz_core_negDone_15_20 + _zz__zz_core_negDone_15_22);
  assign _zz__zz_core_negDone_15_18 = {1'd0, _zz__zz_core_negDone_15_19};
  assign _zz__zz_core_negDone_15_21 = core_preW[143];
  assign _zz__zz_core_negDone_15_20 = {1'd0, _zz__zz_core_negDone_15_21};
  assign _zz__zz_core_negDone_15_23 = core_preW[175];
  assign _zz__zz_core_negDone_15_22 = {1'd0, _zz__zz_core_negDone_15_23};
  assign _zz__zz_core_negDone_15_25 = (_zz__zz_core_negDone_15_26 + _zz__zz_core_negDone_15_28);
  assign _zz__zz_core_negDone_15_24 = {1'd0, _zz__zz_core_negDone_15_25};
  assign _zz__zz_core_negDone_15_27 = core_preW[207];
  assign _zz__zz_core_negDone_15_26 = {1'd0, _zz__zz_core_negDone_15_27};
  assign _zz__zz_core_negDone_15_29 = core_preW[239];
  assign _zz__zz_core_negDone_15_28 = {1'd0, _zz__zz_core_negDone_15_29};
  assign _zz__zz_core_negDone_15_31 = (_zz__zz_core_negDone_15_32 + _zz__zz_core_negDone_15_46);
  assign _zz__zz_core_negDone_15_30 = {1'd0, _zz__zz_core_negDone_15_31};
  assign _zz__zz_core_negDone_15_33 = (_zz__zz_core_negDone_15_34 + _zz__zz_core_negDone_15_40);
  assign _zz__zz_core_negDone_15_32 = {1'd0, _zz__zz_core_negDone_15_33};
  assign _zz__zz_core_negDone_15_35 = (_zz__zz_core_negDone_15_36 + _zz__zz_core_negDone_15_38);
  assign _zz__zz_core_negDone_15_34 = {1'd0, _zz__zz_core_negDone_15_35};
  assign _zz__zz_core_negDone_15_37 = core_preW[271];
  assign _zz__zz_core_negDone_15_36 = {1'd0, _zz__zz_core_negDone_15_37};
  assign _zz__zz_core_negDone_15_39 = core_preW[303];
  assign _zz__zz_core_negDone_15_38 = {1'd0, _zz__zz_core_negDone_15_39};
  assign _zz__zz_core_negDone_15_41 = (_zz__zz_core_negDone_15_42 + _zz__zz_core_negDone_15_44);
  assign _zz__zz_core_negDone_15_40 = {1'd0, _zz__zz_core_negDone_15_41};
  assign _zz__zz_core_negDone_15_43 = core_preW[335];
  assign _zz__zz_core_negDone_15_42 = {1'd0, _zz__zz_core_negDone_15_43};
  assign _zz__zz_core_negDone_15_45 = core_preW[367];
  assign _zz__zz_core_negDone_15_44 = {1'd0, _zz__zz_core_negDone_15_45};
  assign _zz__zz_core_negDone_15_47 = (_zz__zz_core_negDone_15_48 + _zz__zz_core_negDone_15_54);
  assign _zz__zz_core_negDone_15_46 = {1'd0, _zz__zz_core_negDone_15_47};
  assign _zz__zz_core_negDone_15_49 = (_zz__zz_core_negDone_15_50 + _zz__zz_core_negDone_15_52);
  assign _zz__zz_core_negDone_15_48 = {1'd0, _zz__zz_core_negDone_15_49};
  assign _zz__zz_core_negDone_15_51 = core_preW[399];
  assign _zz__zz_core_negDone_15_50 = {1'd0, _zz__zz_core_negDone_15_51};
  assign _zz__zz_core_negDone_15_53 = core_preW[431];
  assign _zz__zz_core_negDone_15_52 = {1'd0, _zz__zz_core_negDone_15_53};
  assign _zz__zz_core_negDone_15_55 = (_zz__zz_core_negDone_15_56 + _zz__zz_core_negDone_15_58);
  assign _zz__zz_core_negDone_15_54 = {1'd0, _zz__zz_core_negDone_15_55};
  assign _zz__zz_core_negDone_15_57 = core_preW[463];
  assign _zz__zz_core_negDone_15_56 = {1'd0, _zz__zz_core_negDone_15_57};
  assign _zz__zz_core_negDone_15_59 = core_preW[495];
  assign _zz__zz_core_negDone_15_58 = {1'd0, _zz__zz_core_negDone_15_59};
  assign _zz__zz_core_negDone_15_1_1 = {3'd0, _zz_core_negDone_15};
  assign _zz__zz_core_negDone_15_1_2 = (_zz_core_negDone_15_1 + _zz__zz_core_negDone_15_1_3);
  assign _zz__zz_core_negDone_15_1_3 = {3'd0, _zz_core_negDone_15};
  assign _zz_B_1 = ((core_pairCodeStage2_0_0[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_0[1] ? 17'h1ffff : 17'h0));
  assign _zz_B = {{7{_zz_B_1[16]}}, _zz_B_1};
  assign _zz_A_1 = ((core_pairCodeStage2_0_1[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_1[1] ? 17'h1ffff : 17'h0));
  assign _zz_A = {{7{_zz_A_1[16]}}, _zz_A_1};
  assign _zz_C_65 = _zz_C[33 : 17];
  assign _zz_C_64 = {{7{_zz_C_65[16]}}, _zz_C_65};
  assign _zz_C_67 = _zz_C[16 : 0];
  assign _zz_C_66 = {{7{_zz_C_67[16]}}, _zz_C_67};
  assign _zz_B_3 = ((core_pairCodeStage2_4_0_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_0_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_2 = {{7{_zz_B_3[16]}}, _zz_B_3};
  assign _zz_A_3 = ((core_pairCodeStage2_4_1_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_1_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_2 = {{7{_zz_A_3[16]}}, _zz_A_3};
  assign _zz_C_69 = _zz_C_1[33 : 17];
  assign _zz_C_68 = {{7{_zz_C_69[16]}}, _zz_C_69};
  assign _zz_C_71 = _zz_C_1[16 : 0];
  assign _zz_C_70 = {{7{_zz_C_71[16]}}, _zz_C_71};
  assign _zz_B_5 = ((core_pairCodeStage2_8_0_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_0_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_4 = {{7{_zz_B_5[16]}}, _zz_B_5};
  assign _zz_A_5 = ((core_pairCodeStage2_8_1_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_1_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_4 = {{7{_zz_A_5[16]}}, _zz_A_5};
  assign _zz_C_73 = _zz_C_2[33 : 17];
  assign _zz_C_72 = {{7{_zz_C_73[16]}}, _zz_C_73};
  assign _zz_C_75 = _zz_C_2[16 : 0];
  assign _zz_C_74 = {{7{_zz_C_75[16]}}, _zz_C_75};
  assign _zz_B_7 = ((core_pairCodeStage2_12_0_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_0_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_6 = {{7{_zz_B_7[16]}}, _zz_B_7};
  assign _zz_A_7 = ((core_pairCodeStage2_12_1_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_1_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_6 = {{7{_zz_A_7[16]}}, _zz_A_7};
  assign _zz_C_77 = _zz_C_3[33 : 17];
  assign _zz_C_76 = {{7{_zz_C_77[16]}}, _zz_C_77};
  assign _zz_C_79 = _zz_C_3[16 : 0];
  assign _zz_C_78 = {{7{_zz_C_79[16]}}, _zz_C_79};
  assign _zz_B_9 = ((core_pairCodeStage2_2_0[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_0[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_8 = {{7{_zz_B_9[16]}}, _zz_B_9};
  assign _zz_A_9 = ((core_pairCodeStage2_2_1[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_1[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_8 = {{7{_zz_A_9[16]}}, _zz_A_9};
  assign _zz_C_81 = _zz_C_4[33 : 17];
  assign _zz_C_80 = {{7{_zz_C_81[16]}}, _zz_C_81};
  assign _zz_C_83 = _zz_C_4[16 : 0];
  assign _zz_C_82 = {{7{_zz_C_83[16]}}, _zz_C_83};
  assign _zz_B_11 = ((core_pairCodeStage2_6_0_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_0_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_10 = {{7{_zz_B_11[16]}}, _zz_B_11};
  assign _zz_A_11 = ((core_pairCodeStage2_6_1_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_1_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_10 = {{7{_zz_A_11[16]}}, _zz_A_11};
  assign _zz_C_85 = _zz_C_5[33 : 17];
  assign _zz_C_84 = {{7{_zz_C_85[16]}}, _zz_C_85};
  assign _zz_C_87 = _zz_C_5[16 : 0];
  assign _zz_C_86 = {{7{_zz_C_87[16]}}, _zz_C_87};
  assign _zz_B_13 = ((core_pairCodeStage2_10_0_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_0_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_12 = {{7{_zz_B_13[16]}}, _zz_B_13};
  assign _zz_A_13 = ((core_pairCodeStage2_10_1_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_1_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_12 = {{7{_zz_A_13[16]}}, _zz_A_13};
  assign _zz_C_89 = _zz_C_6[33 : 17];
  assign _zz_C_88 = {{7{_zz_C_89[16]}}, _zz_C_89};
  assign _zz_C_91 = _zz_C_6[16 : 0];
  assign _zz_C_90 = {{7{_zz_C_91[16]}}, _zz_C_91};
  assign _zz_B_15 = ((core_pairCodeStage2_14_0_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_0_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_14 = {{7{_zz_B_15[16]}}, _zz_B_15};
  assign _zz_A_15 = ((core_pairCodeStage2_14_1_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_1_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_14 = {{7{_zz_A_15[16]}}, _zz_A_15};
  assign _zz_C_93 = _zz_C_7[33 : 17];
  assign _zz_C_92 = {{7{_zz_C_93[16]}}, _zz_C_93};
  assign _zz_C_95 = _zz_C_7[16 : 0];
  assign _zz_C_94 = {{7{_zz_C_95[16]}}, _zz_C_95};
  assign _zz_B_17 = ((core_pairCodeStage2_0_2[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_2[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_16 = {{7{_zz_B_17[16]}}, _zz_B_17};
  assign _zz_A_17 = ((core_pairCodeStage2_0_3[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_3[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_16 = {{7{_zz_A_17[16]}}, _zz_A_17};
  assign _zz_C_97 = _zz_C_8[33 : 17];
  assign _zz_C_96 = {{7{_zz_C_97[16]}}, _zz_C_97};
  assign _zz_C_99 = _zz_C_8[16 : 0];
  assign _zz_C_98 = {{7{_zz_C_99[16]}}, _zz_C_99};
  assign _zz_B_19 = ((core_pairCodeStage2_4_2_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_2_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_18 = {{7{_zz_B_19[16]}}, _zz_B_19};
  assign _zz_A_19 = ((core_pairCodeStage2_4_3_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_3_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_18 = {{7{_zz_A_19[16]}}, _zz_A_19};
  assign _zz_C_101 = _zz_C_9[33 : 17];
  assign _zz_C_100 = {{7{_zz_C_101[16]}}, _zz_C_101};
  assign _zz_C_103 = _zz_C_9[16 : 0];
  assign _zz_C_102 = {{7{_zz_C_103[16]}}, _zz_C_103};
  assign _zz_B_21 = ((core_pairCodeStage2_8_2_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_2_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_20 = {{7{_zz_B_21[16]}}, _zz_B_21};
  assign _zz_A_21 = ((core_pairCodeStage2_8_3_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_3_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_20 = {{7{_zz_A_21[16]}}, _zz_A_21};
  assign _zz_C_105 = _zz_C_10[33 : 17];
  assign _zz_C_104 = {{7{_zz_C_105[16]}}, _zz_C_105};
  assign _zz_C_107 = _zz_C_10[16 : 0];
  assign _zz_C_106 = {{7{_zz_C_107[16]}}, _zz_C_107};
  assign _zz_B_23 = ((core_pairCodeStage2_12_2_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_2_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_22 = {{7{_zz_B_23[16]}}, _zz_B_23};
  assign _zz_A_23 = ((core_pairCodeStage2_12_3_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_3_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_22 = {{7{_zz_A_23[16]}}, _zz_A_23};
  assign _zz_C_109 = _zz_C_11[33 : 17];
  assign _zz_C_108 = {{7{_zz_C_109[16]}}, _zz_C_109};
  assign _zz_C_111 = _zz_C_11[16 : 0];
  assign _zz_C_110 = {{7{_zz_C_111[16]}}, _zz_C_111};
  assign _zz_B_25 = ((core_pairCodeStage2_2_2[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_2[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_24 = {{7{_zz_B_25[16]}}, _zz_B_25};
  assign _zz_A_25 = ((core_pairCodeStage2_2_3[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_3[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_24 = {{7{_zz_A_25[16]}}, _zz_A_25};
  assign _zz_C_113 = _zz_C_12[33 : 17];
  assign _zz_C_112 = {{7{_zz_C_113[16]}}, _zz_C_113};
  assign _zz_C_115 = _zz_C_12[16 : 0];
  assign _zz_C_114 = {{7{_zz_C_115[16]}}, _zz_C_115};
  assign _zz_B_27 = ((core_pairCodeStage2_6_2_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_2_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_26 = {{7{_zz_B_27[16]}}, _zz_B_27};
  assign _zz_A_27 = ((core_pairCodeStage2_6_3_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_3_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_26 = {{7{_zz_A_27[16]}}, _zz_A_27};
  assign _zz_C_117 = _zz_C_13[33 : 17];
  assign _zz_C_116 = {{7{_zz_C_117[16]}}, _zz_C_117};
  assign _zz_C_119 = _zz_C_13[16 : 0];
  assign _zz_C_118 = {{7{_zz_C_119[16]}}, _zz_C_119};
  assign _zz_B_29 = ((core_pairCodeStage2_10_2_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_2_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_28 = {{7{_zz_B_29[16]}}, _zz_B_29};
  assign _zz_A_29 = ((core_pairCodeStage2_10_3_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_3_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_28 = {{7{_zz_A_29[16]}}, _zz_A_29};
  assign _zz_C_121 = _zz_C_14[33 : 17];
  assign _zz_C_120 = {{7{_zz_C_121[16]}}, _zz_C_121};
  assign _zz_C_123 = _zz_C_14[16 : 0];
  assign _zz_C_122 = {{7{_zz_C_123[16]}}, _zz_C_123};
  assign _zz_B_31 = ((core_pairCodeStage2_14_2_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_2_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_30 = {{7{_zz_B_31[16]}}, _zz_B_31};
  assign _zz_A_31 = ((core_pairCodeStage2_14_3_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_3_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_30 = {{7{_zz_A_31[16]}}, _zz_A_31};
  assign _zz_C_125 = _zz_C_15[33 : 17];
  assign _zz_C_124 = {{7{_zz_C_125[16]}}, _zz_C_125};
  assign _zz_C_127 = _zz_C_15[16 : 0];
  assign _zz_C_126 = {{7{_zz_C_127[16]}}, _zz_C_127};
  assign _zz_B_33 = ((core_pairCodeStage2_0_4[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_4[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_32 = {{7{_zz_B_33[16]}}, _zz_B_33};
  assign _zz_A_33 = ((core_pairCodeStage2_0_5[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_5[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_32 = {{7{_zz_A_33[16]}}, _zz_A_33};
  assign _zz_C_129 = _zz_C_16[33 : 17];
  assign _zz_C_128 = {{7{_zz_C_129[16]}}, _zz_C_129};
  assign _zz_C_131 = _zz_C_16[16 : 0];
  assign _zz_C_130 = {{7{_zz_C_131[16]}}, _zz_C_131};
  assign _zz_B_35 = ((core_pairCodeStage2_4_4_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_4_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_34 = {{7{_zz_B_35[16]}}, _zz_B_35};
  assign _zz_A_35 = ((core_pairCodeStage2_4_5_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_5_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_34 = {{7{_zz_A_35[16]}}, _zz_A_35};
  assign _zz_C_133 = _zz_C_17[33 : 17];
  assign _zz_C_132 = {{7{_zz_C_133[16]}}, _zz_C_133};
  assign _zz_C_135 = _zz_C_17[16 : 0];
  assign _zz_C_134 = {{7{_zz_C_135[16]}}, _zz_C_135};
  assign _zz_B_37 = ((core_pairCodeStage2_8_4_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_4_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_36 = {{7{_zz_B_37[16]}}, _zz_B_37};
  assign _zz_A_37 = ((core_pairCodeStage2_8_5_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_5_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_36 = {{7{_zz_A_37[16]}}, _zz_A_37};
  assign _zz_C_137 = _zz_C_18[33 : 17];
  assign _zz_C_136 = {{7{_zz_C_137[16]}}, _zz_C_137};
  assign _zz_C_139 = _zz_C_18[16 : 0];
  assign _zz_C_138 = {{7{_zz_C_139[16]}}, _zz_C_139};
  assign _zz_B_39 = ((core_pairCodeStage2_12_4_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_4_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_38 = {{7{_zz_B_39[16]}}, _zz_B_39};
  assign _zz_A_39 = ((core_pairCodeStage2_12_5_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_5_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_38 = {{7{_zz_A_39[16]}}, _zz_A_39};
  assign _zz_C_141 = _zz_C_19[33 : 17];
  assign _zz_C_140 = {{7{_zz_C_141[16]}}, _zz_C_141};
  assign _zz_C_143 = _zz_C_19[16 : 0];
  assign _zz_C_142 = {{7{_zz_C_143[16]}}, _zz_C_143};
  assign _zz_B_41 = ((core_pairCodeStage2_2_4[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_4[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_40 = {{7{_zz_B_41[16]}}, _zz_B_41};
  assign _zz_A_41 = ((core_pairCodeStage2_2_5[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_5[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_40 = {{7{_zz_A_41[16]}}, _zz_A_41};
  assign _zz_C_145 = _zz_C_20[33 : 17];
  assign _zz_C_144 = {{7{_zz_C_145[16]}}, _zz_C_145};
  assign _zz_C_147 = _zz_C_20[16 : 0];
  assign _zz_C_146 = {{7{_zz_C_147[16]}}, _zz_C_147};
  assign _zz_B_43 = ((core_pairCodeStage2_6_4_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_4_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_42 = {{7{_zz_B_43[16]}}, _zz_B_43};
  assign _zz_A_43 = ((core_pairCodeStage2_6_5_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_5_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_42 = {{7{_zz_A_43[16]}}, _zz_A_43};
  assign _zz_C_149 = _zz_C_21[33 : 17];
  assign _zz_C_148 = {{7{_zz_C_149[16]}}, _zz_C_149};
  assign _zz_C_151 = _zz_C_21[16 : 0];
  assign _zz_C_150 = {{7{_zz_C_151[16]}}, _zz_C_151};
  assign _zz_B_45 = ((core_pairCodeStage2_10_4_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_4_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_44 = {{7{_zz_B_45[16]}}, _zz_B_45};
  assign _zz_A_45 = ((core_pairCodeStage2_10_5_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_5_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_44 = {{7{_zz_A_45[16]}}, _zz_A_45};
  assign _zz_C_153 = _zz_C_22[33 : 17];
  assign _zz_C_152 = {{7{_zz_C_153[16]}}, _zz_C_153};
  assign _zz_C_155 = _zz_C_22[16 : 0];
  assign _zz_C_154 = {{7{_zz_C_155[16]}}, _zz_C_155};
  assign _zz_B_47 = ((core_pairCodeStage2_14_4_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_4_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_46 = {{7{_zz_B_47[16]}}, _zz_B_47};
  assign _zz_A_47 = ((core_pairCodeStage2_14_5_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_5_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_46 = {{7{_zz_A_47[16]}}, _zz_A_47};
  assign _zz_C_157 = _zz_C_23[33 : 17];
  assign _zz_C_156 = {{7{_zz_C_157[16]}}, _zz_C_157};
  assign _zz_C_159 = _zz_C_23[16 : 0];
  assign _zz_C_158 = {{7{_zz_C_159[16]}}, _zz_C_159};
  assign _zz_B_49 = ((core_pairCodeStage2_0_6[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_6[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_48 = {{7{_zz_B_49[16]}}, _zz_B_49};
  assign _zz_A_49 = ((core_pairCodeStage2_0_7[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_7[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_48 = {{7{_zz_A_49[16]}}, _zz_A_49};
  assign _zz_C_161 = _zz_C_24[33 : 17];
  assign _zz_C_160 = {{7{_zz_C_161[16]}}, _zz_C_161};
  assign _zz_C_163 = _zz_C_24[16 : 0];
  assign _zz_C_162 = {{7{_zz_C_163[16]}}, _zz_C_163};
  assign _zz_B_51 = ((core_pairCodeStage2_4_6_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_6_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_50 = {{7{_zz_B_51[16]}}, _zz_B_51};
  assign _zz_A_51 = ((core_pairCodeStage2_4_7_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_7_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_50 = {{7{_zz_A_51[16]}}, _zz_A_51};
  assign _zz_C_165 = _zz_C_25[33 : 17];
  assign _zz_C_164 = {{7{_zz_C_165[16]}}, _zz_C_165};
  assign _zz_C_167 = _zz_C_25[16 : 0];
  assign _zz_C_166 = {{7{_zz_C_167[16]}}, _zz_C_167};
  assign _zz_B_53 = ((core_pairCodeStage2_8_6_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_6_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_52 = {{7{_zz_B_53[16]}}, _zz_B_53};
  assign _zz_A_53 = ((core_pairCodeStage2_8_7_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_7_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_52 = {{7{_zz_A_53[16]}}, _zz_A_53};
  assign _zz_C_169 = _zz_C_26[33 : 17];
  assign _zz_C_168 = {{7{_zz_C_169[16]}}, _zz_C_169};
  assign _zz_C_171 = _zz_C_26[16 : 0];
  assign _zz_C_170 = {{7{_zz_C_171[16]}}, _zz_C_171};
  assign _zz_B_55 = ((core_pairCodeStage2_12_6_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_6_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_54 = {{7{_zz_B_55[16]}}, _zz_B_55};
  assign _zz_A_55 = ((core_pairCodeStage2_12_7_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_7_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_54 = {{7{_zz_A_55[16]}}, _zz_A_55};
  assign _zz_C_173 = _zz_C_27[33 : 17];
  assign _zz_C_172 = {{7{_zz_C_173[16]}}, _zz_C_173};
  assign _zz_C_175 = _zz_C_27[16 : 0];
  assign _zz_C_174 = {{7{_zz_C_175[16]}}, _zz_C_175};
  assign _zz_B_57 = ((core_pairCodeStage2_2_6[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_6[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_56 = {{7{_zz_B_57[16]}}, _zz_B_57};
  assign _zz_A_57 = ((core_pairCodeStage2_2_7[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_7[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_56 = {{7{_zz_A_57[16]}}, _zz_A_57};
  assign _zz_C_177 = _zz_C_28[33 : 17];
  assign _zz_C_176 = {{7{_zz_C_177[16]}}, _zz_C_177};
  assign _zz_C_179 = _zz_C_28[16 : 0];
  assign _zz_C_178 = {{7{_zz_C_179[16]}}, _zz_C_179};
  assign _zz_B_59 = ((core_pairCodeStage2_6_6_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_6_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_58 = {{7{_zz_B_59[16]}}, _zz_B_59};
  assign _zz_A_59 = ((core_pairCodeStage2_6_7_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_7_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_58 = {{7{_zz_A_59[16]}}, _zz_A_59};
  assign _zz_C_181 = _zz_C_29[33 : 17];
  assign _zz_C_180 = {{7{_zz_C_181[16]}}, _zz_C_181};
  assign _zz_C_183 = _zz_C_29[16 : 0];
  assign _zz_C_182 = {{7{_zz_C_183[16]}}, _zz_C_183};
  assign _zz_B_61 = ((core_pairCodeStage2_10_6_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_6_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_60 = {{7{_zz_B_61[16]}}, _zz_B_61};
  assign _zz_A_61 = ((core_pairCodeStage2_10_7_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_7_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_60 = {{7{_zz_A_61[16]}}, _zz_A_61};
  assign _zz_C_185 = _zz_C_30[33 : 17];
  assign _zz_C_184 = {{7{_zz_C_185[16]}}, _zz_C_185};
  assign _zz_C_187 = _zz_C_30[16 : 0];
  assign _zz_C_186 = {{7{_zz_C_187[16]}}, _zz_C_187};
  assign _zz_B_63 = ((core_pairCodeStage2_14_6_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_6_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_62 = {{7{_zz_B_63[16]}}, _zz_B_63};
  assign _zz_A_63 = ((core_pairCodeStage2_14_7_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_7_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_62 = {{7{_zz_A_63[16]}}, _zz_A_63};
  assign _zz_C_189 = _zz_C_31[33 : 17];
  assign _zz_C_188 = {{7{_zz_C_189[16]}}, _zz_C_189};
  assign _zz_C_191 = _zz_C_31[16 : 0];
  assign _zz_C_190 = {{7{_zz_C_191[16]}}, _zz_C_191};
  assign _zz_B_65 = ((core_pairCodeStage2_0_8[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_8[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_64 = {{7{_zz_B_65[16]}}, _zz_B_65};
  assign _zz_A_65 = ((core_pairCodeStage2_0_9[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_9[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_64 = {{7{_zz_A_65[16]}}, _zz_A_65};
  assign _zz_C_193 = _zz_C_32[33 : 17];
  assign _zz_C_192 = {{7{_zz_C_193[16]}}, _zz_C_193};
  assign _zz_C_195 = _zz_C_32[16 : 0];
  assign _zz_C_194 = {{7{_zz_C_195[16]}}, _zz_C_195};
  assign _zz_B_67 = ((core_pairCodeStage2_4_8_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_8_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_66 = {{7{_zz_B_67[16]}}, _zz_B_67};
  assign _zz_A_67 = ((core_pairCodeStage2_4_9_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_9_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_66 = {{7{_zz_A_67[16]}}, _zz_A_67};
  assign _zz_C_197 = _zz_C_33[33 : 17];
  assign _zz_C_196 = {{7{_zz_C_197[16]}}, _zz_C_197};
  assign _zz_C_199 = _zz_C_33[16 : 0];
  assign _zz_C_198 = {{7{_zz_C_199[16]}}, _zz_C_199};
  assign _zz_B_69 = ((core_pairCodeStage2_8_8_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_8_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_68 = {{7{_zz_B_69[16]}}, _zz_B_69};
  assign _zz_A_69 = ((core_pairCodeStage2_8_9_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_9_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_68 = {{7{_zz_A_69[16]}}, _zz_A_69};
  assign _zz_C_201 = _zz_C_34[33 : 17];
  assign _zz_C_200 = {{7{_zz_C_201[16]}}, _zz_C_201};
  assign _zz_C_203 = _zz_C_34[16 : 0];
  assign _zz_C_202 = {{7{_zz_C_203[16]}}, _zz_C_203};
  assign _zz_B_71 = ((core_pairCodeStage2_12_8_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_8_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_70 = {{7{_zz_B_71[16]}}, _zz_B_71};
  assign _zz_A_71 = ((core_pairCodeStage2_12_9_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_9_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_70 = {{7{_zz_A_71[16]}}, _zz_A_71};
  assign _zz_C_205 = _zz_C_35[33 : 17];
  assign _zz_C_204 = {{7{_zz_C_205[16]}}, _zz_C_205};
  assign _zz_C_207 = _zz_C_35[16 : 0];
  assign _zz_C_206 = {{7{_zz_C_207[16]}}, _zz_C_207};
  assign _zz_B_73 = ((core_pairCodeStage2_2_8[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_8[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_72 = {{7{_zz_B_73[16]}}, _zz_B_73};
  assign _zz_A_73 = ((core_pairCodeStage2_2_9[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_9[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_72 = {{7{_zz_A_73[16]}}, _zz_A_73};
  assign _zz_C_209 = _zz_C_36[33 : 17];
  assign _zz_C_208 = {{7{_zz_C_209[16]}}, _zz_C_209};
  assign _zz_C_211 = _zz_C_36[16 : 0];
  assign _zz_C_210 = {{7{_zz_C_211[16]}}, _zz_C_211};
  assign _zz_B_75 = ((core_pairCodeStage2_6_8_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_8_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_74 = {{7{_zz_B_75[16]}}, _zz_B_75};
  assign _zz_A_75 = ((core_pairCodeStage2_6_9_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_9_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_74 = {{7{_zz_A_75[16]}}, _zz_A_75};
  assign _zz_C_213 = _zz_C_37[33 : 17];
  assign _zz_C_212 = {{7{_zz_C_213[16]}}, _zz_C_213};
  assign _zz_C_215 = _zz_C_37[16 : 0];
  assign _zz_C_214 = {{7{_zz_C_215[16]}}, _zz_C_215};
  assign _zz_B_77 = ((core_pairCodeStage2_10_8_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_8_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_76 = {{7{_zz_B_77[16]}}, _zz_B_77};
  assign _zz_A_77 = ((core_pairCodeStage2_10_9_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_9_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_76 = {{7{_zz_A_77[16]}}, _zz_A_77};
  assign _zz_C_217 = _zz_C_38[33 : 17];
  assign _zz_C_216 = {{7{_zz_C_217[16]}}, _zz_C_217};
  assign _zz_C_219 = _zz_C_38[16 : 0];
  assign _zz_C_218 = {{7{_zz_C_219[16]}}, _zz_C_219};
  assign _zz_B_79 = ((core_pairCodeStage2_14_8_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_8_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_78 = {{7{_zz_B_79[16]}}, _zz_B_79};
  assign _zz_A_79 = ((core_pairCodeStage2_14_9_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_9_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_78 = {{7{_zz_A_79[16]}}, _zz_A_79};
  assign _zz_C_221 = _zz_C_39[33 : 17];
  assign _zz_C_220 = {{7{_zz_C_221[16]}}, _zz_C_221};
  assign _zz_C_223 = _zz_C_39[16 : 0];
  assign _zz_C_222 = {{7{_zz_C_223[16]}}, _zz_C_223};
  assign _zz_B_81 = ((core_pairCodeStage2_0_10[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_10[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_80 = {{7{_zz_B_81[16]}}, _zz_B_81};
  assign _zz_A_81 = ((core_pairCodeStage2_0_11[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_11[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_80 = {{7{_zz_A_81[16]}}, _zz_A_81};
  assign _zz_C_225 = _zz_C_40[33 : 17];
  assign _zz_C_224 = {{7{_zz_C_225[16]}}, _zz_C_225};
  assign _zz_C_227 = _zz_C_40[16 : 0];
  assign _zz_C_226 = {{7{_zz_C_227[16]}}, _zz_C_227};
  assign _zz_B_83 = ((core_pairCodeStage2_4_10_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_10_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_82 = {{7{_zz_B_83[16]}}, _zz_B_83};
  assign _zz_A_83 = ((core_pairCodeStage2_4_11_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_11_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_82 = {{7{_zz_A_83[16]}}, _zz_A_83};
  assign _zz_C_229 = _zz_C_41[33 : 17];
  assign _zz_C_228 = {{7{_zz_C_229[16]}}, _zz_C_229};
  assign _zz_C_231 = _zz_C_41[16 : 0];
  assign _zz_C_230 = {{7{_zz_C_231[16]}}, _zz_C_231};
  assign _zz_B_85 = ((core_pairCodeStage2_8_10_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_10_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_84 = {{7{_zz_B_85[16]}}, _zz_B_85};
  assign _zz_A_85 = ((core_pairCodeStage2_8_11_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_11_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_84 = {{7{_zz_A_85[16]}}, _zz_A_85};
  assign _zz_C_233 = _zz_C_42[33 : 17];
  assign _zz_C_232 = {{7{_zz_C_233[16]}}, _zz_C_233};
  assign _zz_C_235 = _zz_C_42[16 : 0];
  assign _zz_C_234 = {{7{_zz_C_235[16]}}, _zz_C_235};
  assign _zz_B_87 = ((core_pairCodeStage2_12_10_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_10_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_86 = {{7{_zz_B_87[16]}}, _zz_B_87};
  assign _zz_A_87 = ((core_pairCodeStage2_12_11_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_11_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_86 = {{7{_zz_A_87[16]}}, _zz_A_87};
  assign _zz_C_237 = _zz_C_43[33 : 17];
  assign _zz_C_236 = {{7{_zz_C_237[16]}}, _zz_C_237};
  assign _zz_C_239 = _zz_C_43[16 : 0];
  assign _zz_C_238 = {{7{_zz_C_239[16]}}, _zz_C_239};
  assign _zz_B_89 = ((core_pairCodeStage2_2_10[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_10[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_88 = {{7{_zz_B_89[16]}}, _zz_B_89};
  assign _zz_A_89 = ((core_pairCodeStage2_2_11[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_11[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_88 = {{7{_zz_A_89[16]}}, _zz_A_89};
  assign _zz_C_241 = _zz_C_44[33 : 17];
  assign _zz_C_240 = {{7{_zz_C_241[16]}}, _zz_C_241};
  assign _zz_C_243 = _zz_C_44[16 : 0];
  assign _zz_C_242 = {{7{_zz_C_243[16]}}, _zz_C_243};
  assign _zz_B_91 = ((core_pairCodeStage2_6_10_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_10_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_90 = {{7{_zz_B_91[16]}}, _zz_B_91};
  assign _zz_A_91 = ((core_pairCodeStage2_6_11_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_11_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_90 = {{7{_zz_A_91[16]}}, _zz_A_91};
  assign _zz_C_245 = _zz_C_45[33 : 17];
  assign _zz_C_244 = {{7{_zz_C_245[16]}}, _zz_C_245};
  assign _zz_C_247 = _zz_C_45[16 : 0];
  assign _zz_C_246 = {{7{_zz_C_247[16]}}, _zz_C_247};
  assign _zz_B_93 = ((core_pairCodeStage2_10_10_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_10_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_92 = {{7{_zz_B_93[16]}}, _zz_B_93};
  assign _zz_A_93 = ((core_pairCodeStage2_10_11_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_11_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_92 = {{7{_zz_A_93[16]}}, _zz_A_93};
  assign _zz_C_249 = _zz_C_46[33 : 17];
  assign _zz_C_248 = {{7{_zz_C_249[16]}}, _zz_C_249};
  assign _zz_C_251 = _zz_C_46[16 : 0];
  assign _zz_C_250 = {{7{_zz_C_251[16]}}, _zz_C_251};
  assign _zz_B_95 = ((core_pairCodeStage2_14_10_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_10_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_94 = {{7{_zz_B_95[16]}}, _zz_B_95};
  assign _zz_A_95 = ((core_pairCodeStage2_14_11_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_11_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_94 = {{7{_zz_A_95[16]}}, _zz_A_95};
  assign _zz_C_253 = _zz_C_47[33 : 17];
  assign _zz_C_252 = {{7{_zz_C_253[16]}}, _zz_C_253};
  assign _zz_C_255 = _zz_C_47[16 : 0];
  assign _zz_C_254 = {{7{_zz_C_255[16]}}, _zz_C_255};
  assign _zz_B_97 = ((core_pairCodeStage2_0_12[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_12[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_96 = {{7{_zz_B_97[16]}}, _zz_B_97};
  assign _zz_A_97 = ((core_pairCodeStage2_0_13[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_13[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_96 = {{7{_zz_A_97[16]}}, _zz_A_97};
  assign _zz_C_257 = _zz_C_48[33 : 17];
  assign _zz_C_256 = {{7{_zz_C_257[16]}}, _zz_C_257};
  assign _zz_C_259 = _zz_C_48[16 : 0];
  assign _zz_C_258 = {{7{_zz_C_259[16]}}, _zz_C_259};
  assign _zz_B_99 = ((core_pairCodeStage2_4_12_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_12_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_98 = {{7{_zz_B_99[16]}}, _zz_B_99};
  assign _zz_A_99 = ((core_pairCodeStage2_4_13_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_13_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_98 = {{7{_zz_A_99[16]}}, _zz_A_99};
  assign _zz_C_261 = _zz_C_49[33 : 17];
  assign _zz_C_260 = {{7{_zz_C_261[16]}}, _zz_C_261};
  assign _zz_C_263 = _zz_C_49[16 : 0];
  assign _zz_C_262 = {{7{_zz_C_263[16]}}, _zz_C_263};
  assign _zz_B_101 = ((core_pairCodeStage2_8_12_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_12_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_100 = {{7{_zz_B_101[16]}}, _zz_B_101};
  assign _zz_A_101 = ((core_pairCodeStage2_8_13_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_13_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_100 = {{7{_zz_A_101[16]}}, _zz_A_101};
  assign _zz_C_265 = _zz_C_50[33 : 17];
  assign _zz_C_264 = {{7{_zz_C_265[16]}}, _zz_C_265};
  assign _zz_C_267 = _zz_C_50[16 : 0];
  assign _zz_C_266 = {{7{_zz_C_267[16]}}, _zz_C_267};
  assign _zz_B_103 = ((core_pairCodeStage2_12_12_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_12_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_102 = {{7{_zz_B_103[16]}}, _zz_B_103};
  assign _zz_A_103 = ((core_pairCodeStage2_12_13_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_13_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_102 = {{7{_zz_A_103[16]}}, _zz_A_103};
  assign _zz_C_269 = _zz_C_51[33 : 17];
  assign _zz_C_268 = {{7{_zz_C_269[16]}}, _zz_C_269};
  assign _zz_C_271 = _zz_C_51[16 : 0];
  assign _zz_C_270 = {{7{_zz_C_271[16]}}, _zz_C_271};
  assign _zz_B_105 = ((core_pairCodeStage2_2_12[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_12[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_104 = {{7{_zz_B_105[16]}}, _zz_B_105};
  assign _zz_A_105 = ((core_pairCodeStage2_2_13[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_13[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_104 = {{7{_zz_A_105[16]}}, _zz_A_105};
  assign _zz_C_273 = _zz_C_52[33 : 17];
  assign _zz_C_272 = {{7{_zz_C_273[16]}}, _zz_C_273};
  assign _zz_C_275 = _zz_C_52[16 : 0];
  assign _zz_C_274 = {{7{_zz_C_275[16]}}, _zz_C_275};
  assign _zz_B_107 = ((core_pairCodeStage2_6_12_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_12_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_106 = {{7{_zz_B_107[16]}}, _zz_B_107};
  assign _zz_A_107 = ((core_pairCodeStage2_6_13_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_13_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_106 = {{7{_zz_A_107[16]}}, _zz_A_107};
  assign _zz_C_277 = _zz_C_53[33 : 17];
  assign _zz_C_276 = {{7{_zz_C_277[16]}}, _zz_C_277};
  assign _zz_C_279 = _zz_C_53[16 : 0];
  assign _zz_C_278 = {{7{_zz_C_279[16]}}, _zz_C_279};
  assign _zz_B_109 = ((core_pairCodeStage2_10_12_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_12_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_108 = {{7{_zz_B_109[16]}}, _zz_B_109};
  assign _zz_A_109 = ((core_pairCodeStage2_10_13_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_13_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_108 = {{7{_zz_A_109[16]}}, _zz_A_109};
  assign _zz_C_281 = _zz_C_54[33 : 17];
  assign _zz_C_280 = {{7{_zz_C_281[16]}}, _zz_C_281};
  assign _zz_C_283 = _zz_C_54[16 : 0];
  assign _zz_C_282 = {{7{_zz_C_283[16]}}, _zz_C_283};
  assign _zz_B_111 = ((core_pairCodeStage2_14_12_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_12_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_110 = {{7{_zz_B_111[16]}}, _zz_B_111};
  assign _zz_A_111 = ((core_pairCodeStage2_14_13_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_13_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_110 = {{7{_zz_A_111[16]}}, _zz_A_111};
  assign _zz_C_285 = _zz_C_55[33 : 17];
  assign _zz_C_284 = {{7{_zz_C_285[16]}}, _zz_C_285};
  assign _zz_C_287 = _zz_C_55[16 : 0];
  assign _zz_C_286 = {{7{_zz_C_287[16]}}, _zz_C_287};
  assign _zz_B_113 = ((core_pairCodeStage2_0_14[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_14[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_112 = {{7{_zz_B_113[16]}}, _zz_B_113};
  assign _zz_A_113 = ((core_pairCodeStage2_0_15[0] ? core_sMinusStage2_0 : core_sPlusStage2_0) ^ (core_pairCodeStage2_0_15[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_112 = {{7{_zz_A_113[16]}}, _zz_A_113};
  assign _zz_C_289 = _zz_C_56[33 : 17];
  assign _zz_C_288 = {{7{_zz_C_289[16]}}, _zz_C_289};
  assign _zz_C_291 = _zz_C_56[16 : 0];
  assign _zz_C_290 = {{7{_zz_C_291[16]}}, _zz_C_291};
  assign _zz_B_115 = ((core_pairCodeStage2_4_14_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_14_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_114 = {{7{_zz_B_115[16]}}, _zz_B_115};
  assign _zz_A_115 = ((core_pairCodeStage2_4_15_regNextWhen[0] ? core_sMinusDelayed_4 : core_sPlusDelayed_4) ^ (core_pairCodeStage2_4_15_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_114 = {{7{_zz_A_115[16]}}, _zz_A_115};
  assign _zz_C_293 = _zz_C_57[33 : 17];
  assign _zz_C_292 = {{7{_zz_C_293[16]}}, _zz_C_293};
  assign _zz_C_295 = _zz_C_57[16 : 0];
  assign _zz_C_294 = {{7{_zz_C_295[16]}}, _zz_C_295};
  assign _zz_B_117 = ((core_pairCodeStage2_8_14_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_14_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_116 = {{7{_zz_B_117[16]}}, _zz_B_117};
  assign _zz_A_117 = ((core_pairCodeStage2_8_15_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_8 : core_sPlusDelayed_8) ^ (core_pairCodeStage2_8_15_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_116 = {{7{_zz_A_117[16]}}, _zz_A_117};
  assign _zz_C_297 = _zz_C_58[33 : 17];
  assign _zz_C_296 = {{7{_zz_C_297[16]}}, _zz_C_297};
  assign _zz_C_299 = _zz_C_58[16 : 0];
  assign _zz_C_298 = {{7{_zz_C_299[16]}}, _zz_C_299};
  assign _zz_B_119 = ((core_pairCodeStage2_12_14_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_14_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_118 = {{7{_zz_B_119[16]}}, _zz_B_119};
  assign _zz_A_119 = ((core_pairCodeStage2_12_15_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_12 : core_sPlusDelayed_12) ^ (core_pairCodeStage2_12_15_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_118 = {{7{_zz_A_119[16]}}, _zz_A_119};
  assign _zz_C_301 = _zz_C_59[33 : 17];
  assign _zz_C_300 = {{7{_zz_C_301[16]}}, _zz_C_301};
  assign _zz_C_303 = _zz_C_59[16 : 0];
  assign _zz_C_302 = {{7{_zz_C_303[16]}}, _zz_C_303};
  assign _zz_B_121 = ((core_pairCodeStage2_2_14[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_14[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_120 = {{7{_zz_B_121[16]}}, _zz_B_121};
  assign _zz_A_121 = ((core_pairCodeStage2_2_15[0] ? core_sMinusStage2_2 : core_sPlusStage2_2) ^ (core_pairCodeStage2_2_15[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_120 = {{7{_zz_A_121[16]}}, _zz_A_121};
  assign _zz_C_305 = _zz_C_60[33 : 17];
  assign _zz_C_304 = {{7{_zz_C_305[16]}}, _zz_C_305};
  assign _zz_C_307 = _zz_C_60[16 : 0];
  assign _zz_C_306 = {{7{_zz_C_307[16]}}, _zz_C_307};
  assign _zz_B_123 = ((core_pairCodeStage2_6_14_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_14_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_122 = {{7{_zz_B_123[16]}}, _zz_B_123};
  assign _zz_A_123 = ((core_pairCodeStage2_6_15_regNextWhen[0] ? core_sMinusDelayed_6 : core_sPlusDelayed_6) ^ (core_pairCodeStage2_6_15_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_122 = {{7{_zz_A_123[16]}}, _zz_A_123};
  assign _zz_C_309 = _zz_C_61[33 : 17];
  assign _zz_C_308 = {{7{_zz_C_309[16]}}, _zz_C_309};
  assign _zz_C_311 = _zz_C_61[16 : 0];
  assign _zz_C_310 = {{7{_zz_C_311[16]}}, _zz_C_311};
  assign _zz_B_125 = ((core_pairCodeStage2_10_14_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_14_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_124 = {{7{_zz_B_125[16]}}, _zz_B_125};
  assign _zz_A_125 = ((core_pairCodeStage2_10_15_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_10 : core_sPlusDelayed_10) ^ (core_pairCodeStage2_10_15_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_124 = {{7{_zz_A_125[16]}}, _zz_A_125};
  assign _zz_C_313 = _zz_C_62[33 : 17];
  assign _zz_C_312 = {{7{_zz_C_313[16]}}, _zz_C_313};
  assign _zz_C_315 = _zz_C_62[16 : 0];
  assign _zz_C_314 = {{7{_zz_C_315[16]}}, _zz_C_315};
  assign _zz_B_127 = ((core_pairCodeStage2_14_14_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_14_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_B_126 = {{7{_zz_B_127[16]}}, _zz_B_127};
  assign _zz_A_127 = ((core_pairCodeStage2_14_15_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_14 : core_sPlusDelayed_14) ^ (core_pairCodeStage2_14_15_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0));
  assign _zz_A_126 = {{7{_zz_A_127[16]}}, _zz_A_127};
  assign _zz_C_317 = _zz_C_63[33 : 17];
  assign _zz_C_316 = {{7{_zz_C_317[16]}}, _zz_C_317};
  assign _zz_C_319 = _zz_C_63[16 : 0];
  assign _zz_C_318 = {{7{_zz_C_319[16]}}, _zz_C_319};
  assign _zz_core_outData_0 = (core_captured_0_0 + core_captured_0_1);
  assign _zz_core_outData_0_1 = {16'd0, core_capNeg_0};
  assign _zz_core_outData_1 = (core_captured_1_0 + core_captured_1_1);
  assign _zz_core_outData_1_1 = {16'd0, core_capNeg_1};
  assign _zz_core_outData_2 = (core_captured_2_0 + core_captured_2_1);
  assign _zz_core_outData_2_1 = {16'd0, core_capNeg_2};
  assign _zz_core_outData_3 = (core_captured_3_0 + core_captured_3_1);
  assign _zz_core_outData_3_1 = {16'd0, core_capNeg_3};
  assign _zz_core_outData_4 = (core_captured_4_0 + core_captured_4_1);
  assign _zz_core_outData_4_1 = {16'd0, core_capNeg_4};
  assign _zz_core_outData_5 = (core_captured_5_0 + core_captured_5_1);
  assign _zz_core_outData_5_1 = {16'd0, core_capNeg_5};
  assign _zz_core_outData_6 = (core_captured_6_0 + core_captured_6_1);
  assign _zz_core_outData_6_1 = {16'd0, core_capNeg_6};
  assign _zz_core_outData_7 = (core_captured_7_0 + core_captured_7_1);
  assign _zz_core_outData_7_1 = {16'd0, core_capNeg_7};
  assign _zz_core_outData_8 = (core_captured_8_0 + core_captured_8_1);
  assign _zz_core_outData_8_1 = {16'd0, core_capNeg_8};
  assign _zz_core_outData_9 = (core_captured_9_0 + core_captured_9_1);
  assign _zz_core_outData_9_1 = {16'd0, core_capNeg_9};
  assign _zz_core_outData_10 = (core_captured_10_0 + core_captured_10_1);
  assign _zz_core_outData_10_1 = {16'd0, core_capNeg_10};
  assign _zz_core_outData_11 = (core_captured_11_0 + core_captured_11_1);
  assign _zz_core_outData_11_1 = {16'd0, core_capNeg_11};
  assign _zz_core_outData_12 = (core_captured_12_0 + core_captured_12_1);
  assign _zz_core_outData_12_1 = {16'd0, core_capNeg_12};
  assign _zz_core_outData_13 = (core_captured_13_0 + core_captured_13_1);
  assign _zz_core_outData_13_1 = {16'd0, core_capNeg_13};
  assign _zz_core_outData_14 = (core_captured_14_0 + core_captured_14_1);
  assign _zz_core_outData_14_1 = {16'd0, core_capNeg_14};
  assign _zz_core_outData_15 = (core_captured_15_0 + core_captured_15_1);
  assign _zz_core_outData_15_1 = {16'd0, core_capNeg_15};
  assign _zz_out_data = {{{{core_outData_15,core_outData_14},core_outData_13},core_outData_12},core_outData_11};
  assign _zz_out_data_1 = core_outData_10;
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd (
    .CLK           (clk                  ), //i
    .A             (dsp58Simd_A[33:0]    ), //i
    .B             (dsp58Simd_B[23:0]    ), //i
    .C             (dsp58Simd_C[57:0]    ), //i
    .D             (27'h0                ), //i
    .PCIN          (58'h0                ), //i
    .ACIN          (34'h0                ), //i
    .BCIN          (24'h0                ), //i
    .P             (dsp58Simd_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_PCOUT[57:0]), //o
    .OPMODE        (9'h00f               ), //i
    .ALUMODE       (4'b0000              ), //i
    .INMODE        (5'h0                 ), //i
    .NEGATE        (3'b000               ), //i
    .CARRYIN       (1'b0                 ), //i
    .CARRYINSEL    (3'b000               ), //i
    .CARRYCASCIN   (1'b0                 ), //i
    .MULTSIGNIN    (1'b0                 ), //i
    .CEA1          (ce                   ), //i
    .CEA2          (ce                   ), //i
    .CEB1          (ce                   ), //i
    .CEB2          (ce                   ), //i
    .CEAD          (ce                   ), //i
    .CEALUMODE     (ce                   ), //i
    .CEC           (ce                   ), //i
    .CECARRYIN     (ce                   ), //i
    .CECTRL        (ce                   ), //i
    .CED           (ce                   ), //i
    .CEINMODE      (ce                   ), //i
    .CEM           (ce                   ), //i
    .CEP           (ce                   ), //i
    .RSTA          (rst                  ), //i
    .RSTB          (rst                  ), //i
    .RSTC          (rst                  ), //i
    .RSTD          (rst                  ), //i
    .RSTM          (rst                  ), //i
    .RSTP          (rst                  ), //i
    .RSTCTRL       (rst                  ), //i
    .RSTALUMODE    (rst                  ), //i
    .RSTINMODE     (rst                  ), //i
    .RSTALLCARRYIN (rst                  ), //i
    .ASYNC_RST     (1'b0                 )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_1 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_1_A[33:0]    ), //i
    .B             (dsp58Simd_1_B[23:0]    ), //i
    .C             (dsp58Simd_1_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_1_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_1_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_2 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_2_A[33:0]    ), //i
    .B             (dsp58Simd_2_B[23:0]    ), //i
    .C             (dsp58Simd_2_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_1_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_2_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_2_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_0_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_0_A[33:0]    ), //i
    .B             (core_dsps_0_0_B[23:0]    ), //i
    .C             (core_dsps_0_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_2_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_0_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_3 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_3_A[33:0]    ), //i
    .B             (dsp58Simd_3_B[23:0]    ), //i
    .C             (dsp58Simd_3_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_3_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_3_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_4 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_4_A[33:0]    ), //i
    .B             (dsp58Simd_4_B[23:0]    ), //i
    .C             (dsp58Simd_4_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_3_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_4_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_4_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_5 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_5_A[33:0]    ), //i
    .B             (dsp58Simd_5_B[23:0]    ), //i
    .C             (dsp58Simd_5_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_4_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_5_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_5_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_0_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_1_A[33:0]    ), //i
    .B             (core_dsps_0_1_B[23:0]    ), //i
    .C             (core_dsps_0_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_5_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_0_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_6 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_6_A[33:0]    ), //i
    .B             (dsp58Simd_6_B[23:0]    ), //i
    .C             (dsp58Simd_6_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_6_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_6_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_7 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_7_A[33:0]    ), //i
    .B             (dsp58Simd_7_B[23:0]    ), //i
    .C             (dsp58Simd_7_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_6_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_7_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_7_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_8 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_8_A[33:0]    ), //i
    .B             (dsp58Simd_8_B[23:0]    ), //i
    .C             (dsp58Simd_8_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Simd_7_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_8_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_8_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_1_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_0_A[33:0]    ), //i
    .B             (core_dsps_1_0_B[23:0]    ), //i
    .C             (core_dsps_1_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_8_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_1_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_9 (
    .CLK           (clk                    ), //i
    .A             (dsp58Simd_9_A[33:0]    ), //i
    .B             (dsp58Simd_9_B[23:0]    ), //i
    .C             (dsp58Simd_9_C[57:0]    ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_9_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_9_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                 ), //i
    .ALUMODE       (4'b0000                ), //i
    .INMODE        (5'h0                   ), //i
    .NEGATE        (3'b000                 ), //i
    .CARRYIN       (1'b0                   ), //i
    .CARRYINSEL    (3'b000                 ), //i
    .CARRYCASCIN   (1'b0                   ), //i
    .MULTSIGNIN    (1'b0                   ), //i
    .CEA1          (ce                     ), //i
    .CEA2          (ce                     ), //i
    .CEB1          (ce                     ), //i
    .CEB2          (ce                     ), //i
    .CEAD          (ce                     ), //i
    .CEALUMODE     (ce                     ), //i
    .CEC           (ce                     ), //i
    .CECARRYIN     (ce                     ), //i
    .CECTRL        (ce                     ), //i
    .CED           (ce                     ), //i
    .CEINMODE      (ce                     ), //i
    .CEM           (ce                     ), //i
    .CEP           (ce                     ), //i
    .RSTA          (rst                    ), //i
    .RSTB          (rst                    ), //i
    .RSTC          (rst                    ), //i
    .RSTD          (rst                    ), //i
    .RSTM          (rst                    ), //i
    .RSTP          (rst                    ), //i
    .RSTCTRL       (rst                    ), //i
    .RSTALUMODE    (rst                    ), //i
    .RSTINMODE     (rst                    ), //i
    .RSTALLCARRYIN (rst                    ), //i
    .ASYNC_RST     (1'b0                   )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_10 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_10_A[33:0]    ), //i
    .B             (dsp58Simd_10_B[23:0]    ), //i
    .C             (dsp58Simd_10_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_9_PCOUT[57:0] ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_10_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_10_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_11 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_11_A[33:0]    ), //i
    .B             (dsp58Simd_11_B[23:0]    ), //i
    .C             (dsp58Simd_11_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_10_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_11_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_11_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_1_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_1_A[33:0]    ), //i
    .B             (core_dsps_1_1_B[23:0]    ), //i
    .C             (core_dsps_1_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_11_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_1_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_12 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_12_A[33:0]    ), //i
    .B             (dsp58Simd_12_B[23:0]    ), //i
    .C             (dsp58Simd_12_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_12_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_12_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_13 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_13_A[33:0]    ), //i
    .B             (dsp58Simd_13_B[23:0]    ), //i
    .C             (dsp58Simd_13_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_12_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_13_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_13_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_14 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_14_A[33:0]    ), //i
    .B             (dsp58Simd_14_B[23:0]    ), //i
    .C             (dsp58Simd_14_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_13_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_14_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_14_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_2_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_0_A[33:0]    ), //i
    .B             (core_dsps_2_0_B[23:0]    ), //i
    .C             (core_dsps_2_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_14_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_2_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_15 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_15_A[33:0]    ), //i
    .B             (dsp58Simd_15_B[23:0]    ), //i
    .C             (dsp58Simd_15_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_15_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_15_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_16 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_16_A[33:0]    ), //i
    .B             (dsp58Simd_16_B[23:0]    ), //i
    .C             (dsp58Simd_16_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_15_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_16_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_16_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_17 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_17_A[33:0]    ), //i
    .B             (dsp58Simd_17_B[23:0]    ), //i
    .C             (dsp58Simd_17_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_16_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_17_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_17_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_2_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_1_A[33:0]    ), //i
    .B             (core_dsps_2_1_B[23:0]    ), //i
    .C             (core_dsps_2_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_17_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_2_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_18 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_18_A[33:0]    ), //i
    .B             (dsp58Simd_18_B[23:0]    ), //i
    .C             (dsp58Simd_18_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_18_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_18_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_19 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_19_A[33:0]    ), //i
    .B             (dsp58Simd_19_B[23:0]    ), //i
    .C             (dsp58Simd_19_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_18_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_19_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_19_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_20 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_20_A[33:0]    ), //i
    .B             (dsp58Simd_20_B[23:0]    ), //i
    .C             (dsp58Simd_20_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_19_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_20_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_20_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_3_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_0_A[33:0]    ), //i
    .B             (core_dsps_3_0_B[23:0]    ), //i
    .C             (core_dsps_3_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_20_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_3_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_21 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_21_A[33:0]    ), //i
    .B             (dsp58Simd_21_B[23:0]    ), //i
    .C             (dsp58Simd_21_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_21_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_21_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_22 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_22_A[33:0]    ), //i
    .B             (dsp58Simd_22_B[23:0]    ), //i
    .C             (dsp58Simd_22_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_21_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_22_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_22_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_23 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_23_A[33:0]    ), //i
    .B             (dsp58Simd_23_B[23:0]    ), //i
    .C             (dsp58Simd_23_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_22_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_23_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_23_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_3_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_1_A[33:0]    ), //i
    .B             (core_dsps_3_1_B[23:0]    ), //i
    .C             (core_dsps_3_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_23_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_3_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_24 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_24_A[33:0]    ), //i
    .B             (dsp58Simd_24_B[23:0]    ), //i
    .C             (dsp58Simd_24_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_24_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_24_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_25 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_25_A[33:0]    ), //i
    .B             (dsp58Simd_25_B[23:0]    ), //i
    .C             (dsp58Simd_25_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_24_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_25_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_25_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_26 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_26_A[33:0]    ), //i
    .B             (dsp58Simd_26_B[23:0]    ), //i
    .C             (dsp58Simd_26_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_25_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_26_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_26_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_4_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_4_0_A[33:0]    ), //i
    .B             (core_dsps_4_0_B[23:0]    ), //i
    .C             (core_dsps_4_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_26_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_4_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_4_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_4_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_27 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_27_A[33:0]    ), //i
    .B             (dsp58Simd_27_B[23:0]    ), //i
    .C             (dsp58Simd_27_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_27_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_27_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_28 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_28_A[33:0]    ), //i
    .B             (dsp58Simd_28_B[23:0]    ), //i
    .C             (dsp58Simd_28_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_27_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_28_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_28_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_29 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_29_A[33:0]    ), //i
    .B             (dsp58Simd_29_B[23:0]    ), //i
    .C             (dsp58Simd_29_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_28_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_29_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_29_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_4_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_4_1_A[33:0]    ), //i
    .B             (core_dsps_4_1_B[23:0]    ), //i
    .C             (core_dsps_4_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_29_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_4_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_4_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_4_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_30 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_30_A[33:0]    ), //i
    .B             (dsp58Simd_30_B[23:0]    ), //i
    .C             (dsp58Simd_30_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_30_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_30_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_31 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_31_A[33:0]    ), //i
    .B             (dsp58Simd_31_B[23:0]    ), //i
    .C             (dsp58Simd_31_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_30_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_31_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_31_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_32 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_32_A[33:0]    ), //i
    .B             (dsp58Simd_32_B[23:0]    ), //i
    .C             (dsp58Simd_32_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_31_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_32_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_32_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_5_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_5_0_A[33:0]    ), //i
    .B             (core_dsps_5_0_B[23:0]    ), //i
    .C             (core_dsps_5_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_32_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_5_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_5_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_5_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_33 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_33_A[33:0]    ), //i
    .B             (dsp58Simd_33_B[23:0]    ), //i
    .C             (dsp58Simd_33_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_33_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_33_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_34 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_34_A[33:0]    ), //i
    .B             (dsp58Simd_34_B[23:0]    ), //i
    .C             (dsp58Simd_34_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_33_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_34_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_34_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_35 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_35_A[33:0]    ), //i
    .B             (dsp58Simd_35_B[23:0]    ), //i
    .C             (dsp58Simd_35_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_34_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_35_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_35_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_5_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_5_1_A[33:0]    ), //i
    .B             (core_dsps_5_1_B[23:0]    ), //i
    .C             (core_dsps_5_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_35_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_5_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_5_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_5_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_36 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_36_A[33:0]    ), //i
    .B             (dsp58Simd_36_B[23:0]    ), //i
    .C             (dsp58Simd_36_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_36_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_36_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_37 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_37_A[33:0]    ), //i
    .B             (dsp58Simd_37_B[23:0]    ), //i
    .C             (dsp58Simd_37_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_36_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_37_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_37_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_38 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_38_A[33:0]    ), //i
    .B             (dsp58Simd_38_B[23:0]    ), //i
    .C             (dsp58Simd_38_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_37_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_38_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_38_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_6_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_6_0_A[33:0]    ), //i
    .B             (core_dsps_6_0_B[23:0]    ), //i
    .C             (core_dsps_6_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_38_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_6_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_6_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_6_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_39 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_39_A[33:0]    ), //i
    .B             (dsp58Simd_39_B[23:0]    ), //i
    .C             (dsp58Simd_39_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_39_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_39_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_40 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_40_A[33:0]    ), //i
    .B             (dsp58Simd_40_B[23:0]    ), //i
    .C             (dsp58Simd_40_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_39_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_40_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_40_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_41 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_41_A[33:0]    ), //i
    .B             (dsp58Simd_41_B[23:0]    ), //i
    .C             (dsp58Simd_41_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_40_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_41_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_41_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_6_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_6_1_A[33:0]    ), //i
    .B             (core_dsps_6_1_B[23:0]    ), //i
    .C             (core_dsps_6_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_41_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_6_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_6_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_6_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_42 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_42_A[33:0]    ), //i
    .B             (dsp58Simd_42_B[23:0]    ), //i
    .C             (dsp58Simd_42_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_42_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_42_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_43 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_43_A[33:0]    ), //i
    .B             (dsp58Simd_43_B[23:0]    ), //i
    .C             (dsp58Simd_43_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_42_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_43_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_43_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_44 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_44_A[33:0]    ), //i
    .B             (dsp58Simd_44_B[23:0]    ), //i
    .C             (dsp58Simd_44_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_43_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_44_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_44_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_7_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_7_0_A[33:0]    ), //i
    .B             (core_dsps_7_0_B[23:0]    ), //i
    .C             (core_dsps_7_0_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_44_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_7_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_7_0_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_7_0_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_45 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_45_A[33:0]    ), //i
    .B             (dsp58Simd_45_B[23:0]    ), //i
    .C             (dsp58Simd_45_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_45_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_45_PCOUT[57:0]), //o
    .OPMODE        (9'h00f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_46 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_46_A[33:0]    ), //i
    .B             (dsp58Simd_46_B[23:0]    ), //i
    .C             (dsp58Simd_46_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_45_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_46_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_46_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) dsp58Simd_47 (
    .CLK           (clk                     ), //i
    .A             (dsp58Simd_47_A[33:0]    ), //i
    .B             (dsp58Simd_47_B[23:0]    ), //i
    .C             (dsp58Simd_47_C[57:0]    ), //i
    .D             (27'h0                   ), //i
    .PCIN          (dsp58Simd_46_PCOUT[57:0]), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_47_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_47_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                  ), //i
    .ALUMODE       (4'b0000                 ), //i
    .INMODE        (5'h0                    ), //i
    .NEGATE        (3'b000                  ), //i
    .CARRYIN       (1'b0                    ), //i
    .CARRYINSEL    (3'b000                  ), //i
    .CARRYCASCIN   (1'b0                    ), //i
    .MULTSIGNIN    (1'b0                    ), //i
    .CEA1          (ce                      ), //i
    .CEA2          (ce                      ), //i
    .CEB1          (ce                      ), //i
    .CEB2          (ce                      ), //i
    .CEAD          (ce                      ), //i
    .CEALUMODE     (ce                      ), //i
    .CEC           (ce                      ), //i
    .CECARRYIN     (ce                      ), //i
    .CECTRL        (ce                      ), //i
    .CED           (ce                      ), //i
    .CEINMODE      (ce                      ), //i
    .CEM           (ce                      ), //i
    .CEP           (ce                      ), //i
    .RSTA          (rst                     ), //i
    .RSTB          (rst                     ), //i
    .RSTC          (rst                     ), //i
    .RSTD          (rst                     ), //i
    .RSTM          (rst                     ), //i
    .RSTP          (rst                     ), //i
    .RSTCTRL       (rst                     ), //i
    .RSTALUMODE    (rst                     ), //i
    .RSTINMODE     (rst                     ), //i
    .RSTALLCARRYIN (rst                     ), //i
    .ASYNC_RST     (1'b0                    )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .OPMODEREG     (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_7_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_7_1_A[33:0]    ), //i
    .B             (core_dsps_7_1_B[23:0]    ), //i
    .C             (core_dsps_7_1_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_47_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_7_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_7_1_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_7_1_OPMODE[8:0]), //i
    .ALUMODE       (4'b0000                  ), //i
    .INMODE        (5'h0                     ), //i
    .NEGATE        (3'b000                   ), //i
    .CARRYIN       (1'b0                     ), //i
    .CARRYINSEL    (3'b000                   ), //i
    .CARRYCASCIN   (1'b0                     ), //i
    .MULTSIGNIN    (1'b0                     ), //i
    .CEA1          (ce                       ), //i
    .CEA2          (ce                       ), //i
    .CEB1          (ce                       ), //i
    .CEB2          (ce                       ), //i
    .CEAD          (ce                       ), //i
    .CEALUMODE     (ce                       ), //i
    .CEC           (ce                       ), //i
    .CECARRYIN     (ce                       ), //i
    .CECTRL        (ce                       ), //i
    .CED           (ce                       ), //i
    .CEINMODE      (ce                       ), //i
    .CEM           (ce                       ), //i
    .CEP           (ce                       ), //i
    .RSTA          (rst                      ), //i
    .RSTB          (rst                      ), //i
    .RSTC          (rst                      ), //i
    .RSTD          (rst                      ), //i
    .RSTM          (rst                      ), //i
    .RSTP          (rst                      ), //i
    .RSTCTRL       (rst                      ), //i
    .RSTALUMODE    (rst                      ), //i
    .RSTINMODE     (rst                      ), //i
    .RSTALLCARRYIN (rst                      ), //i
    .ASYNC_RST     (1'b0                     )  //i
  );
  assign core_take = (ce && in_valid);
  assign core_firstD_0 = (core_step == 3'b000);
  assign core_lastD_0 = (core_step == 3'b111);
  assign _zz_core_sPlusStage2_0 = ($signed(_zz__zz_core_sPlusStage2_0) + $signed(_zz__zz_core_sPlusStage2_0_2));
  assign _zz_core_sPlusStage2_1 = ($signed(_zz__zz_core_sPlusStage2_1) + $signed(_zz__zz_core_sPlusStage2_1_2));
  assign _zz_core_sPlusStage2_2 = ($signed(_zz__zz_core_sPlusStage2_2) + $signed(_zz__zz_core_sPlusStage2_2_2));
  assign _zz_core_sPlusStage2_3 = ($signed(_zz__zz_core_sPlusStage2_3) + $signed(_zz__zz_core_sPlusStage2_3_2));
  assign _zz_core_sPlusStage2_4 = ($signed(_zz__zz_core_sPlusStage2_4) + $signed(_zz__zz_core_sPlusStage2_4_2));
  assign _zz_core_sPlusStage2_5 = ($signed(_zz__zz_core_sPlusStage2_5) + $signed(_zz__zz_core_sPlusStage2_5_2));
  assign _zz_core_sPlusStage2_6 = ($signed(_zz__zz_core_sPlusStage2_6) + $signed(_zz__zz_core_sPlusStage2_6_2));
  assign _zz_core_sPlusStage2_7 = ($signed(_zz__zz_core_sPlusStage2_7) + $signed(_zz__zz_core_sPlusStage2_7_2));
  assign _zz_core_sPlusStage2_8 = ($signed(_zz__zz_core_sPlusStage2_8) + $signed(_zz__zz_core_sPlusStage2_8_2));
  assign _zz_core_sPlusStage2_9 = ($signed(_zz__zz_core_sPlusStage2_9) + $signed(_zz__zz_core_sPlusStage2_9_2));
  assign _zz_core_sPlusStage2_10 = ($signed(_zz__zz_core_sPlusStage2_10) + $signed(_zz__zz_core_sPlusStage2_10_2));
  assign _zz_core_sPlusStage2_11 = ($signed(_zz__zz_core_sPlusStage2_11) + $signed(_zz__zz_core_sPlusStage2_11_2));
  assign _zz_core_sPlusStage2_12 = ($signed(_zz__zz_core_sPlusStage2_12) + $signed(_zz__zz_core_sPlusStage2_12_2));
  assign _zz_core_sPlusStage2_13 = ($signed(_zz__zz_core_sPlusStage2_13) + $signed(_zz__zz_core_sPlusStage2_13_2));
  assign _zz_core_sPlusStage2_14 = ($signed(_zz__zz_core_sPlusStage2_14) + $signed(_zz__zz_core_sPlusStage2_14_2));
  assign _zz_core_sPlusStage2_15 = ($signed(_zz__zz_core_sPlusStage2_15) + $signed(_zz__zz_core_sPlusStage2_15_2));
  assign _zz_core_sMinusStage2_0 = ($signed(_zz__zz_core_sMinusStage2_0) - $signed(_zz__zz_core_sMinusStage2_0_2));
  assign _zz_core_sMinusStage2_1 = ($signed(_zz__zz_core_sMinusStage2_1) - $signed(_zz__zz_core_sMinusStage2_1_2));
  assign _zz_core_sMinusStage2_2 = ($signed(_zz__zz_core_sMinusStage2_2) - $signed(_zz__zz_core_sMinusStage2_2_2));
  assign _zz_core_sMinusStage2_3 = ($signed(_zz__zz_core_sMinusStage2_3) - $signed(_zz__zz_core_sMinusStage2_3_2));
  assign _zz_core_sMinusStage2_4 = ($signed(_zz__zz_core_sMinusStage2_4) - $signed(_zz__zz_core_sMinusStage2_4_2));
  assign _zz_core_sMinusStage2_5 = ($signed(_zz__zz_core_sMinusStage2_5) - $signed(_zz__zz_core_sMinusStage2_5_2));
  assign _zz_core_sMinusStage2_6 = ($signed(_zz__zz_core_sMinusStage2_6) - $signed(_zz__zz_core_sMinusStage2_6_2));
  assign _zz_core_sMinusStage2_7 = ($signed(_zz__zz_core_sMinusStage2_7) - $signed(_zz__zz_core_sMinusStage2_7_2));
  assign _zz_core_sMinusStage2_8 = ($signed(_zz__zz_core_sMinusStage2_8) - $signed(_zz__zz_core_sMinusStage2_8_2));
  assign _zz_core_sMinusStage2_9 = ($signed(_zz__zz_core_sMinusStage2_9) - $signed(_zz__zz_core_sMinusStage2_9_2));
  assign _zz_core_sMinusStage2_10 = ($signed(_zz__zz_core_sMinusStage2_10) - $signed(_zz__zz_core_sMinusStage2_10_2));
  assign _zz_core_sMinusStage2_11 = ($signed(_zz__zz_core_sMinusStage2_11) - $signed(_zz__zz_core_sMinusStage2_11_2));
  assign _zz_core_sMinusStage2_12 = ($signed(_zz__zz_core_sMinusStage2_12) - $signed(_zz__zz_core_sMinusStage2_12_2));
  assign _zz_core_sMinusStage2_13 = ($signed(_zz__zz_core_sMinusStage2_13) - $signed(_zz__zz_core_sMinusStage2_13_2));
  assign _zz_core_sMinusStage2_14 = ($signed(_zz__zz_core_sMinusStage2_14) - $signed(_zz__zz_core_sMinusStage2_14_2));
  assign _zz_core_sMinusStage2_15 = ($signed(_zz__zz_core_sMinusStage2_15) - $signed(_zz__zz_core_sMinusStage2_15_2));
  assign _zz_core_pairCodeStage2_0_0 = core_preW[0];
  assign _zz_core_pairCodeStage2_0_1 = core_preW[1];
  assign _zz_core_pairCodeStage2_0_2 = core_preW[2];
  assign _zz_core_pairCodeStage2_0_3 = core_preW[3];
  assign _zz_core_pairCodeStage2_0_4 = core_preW[4];
  assign _zz_core_pairCodeStage2_0_5 = core_preW[5];
  assign _zz_core_pairCodeStage2_0_6 = core_preW[6];
  assign _zz_core_pairCodeStage2_0_7 = core_preW[7];
  assign _zz_core_pairCodeStage2_0_8 = core_preW[8];
  assign _zz_core_pairCodeStage2_0_9 = core_preW[9];
  assign _zz_core_pairCodeStage2_0_10 = core_preW[10];
  assign _zz_core_pairCodeStage2_0_11 = core_preW[11];
  assign _zz_core_pairCodeStage2_0_12 = core_preW[12];
  assign _zz_core_pairCodeStage2_0_13 = core_preW[13];
  assign _zz_core_pairCodeStage2_0_14 = core_preW[14];
  assign _zz_core_pairCodeStage2_0_15 = core_preW[15];
  assign _zz_core_pairCodeStage2_1_0 = core_preW[32];
  assign _zz_core_pairCodeStage2_1_1 = core_preW[33];
  assign _zz_core_pairCodeStage2_1_2 = core_preW[34];
  assign _zz_core_pairCodeStage2_1_3 = core_preW[35];
  assign _zz_core_pairCodeStage2_1_4 = core_preW[36];
  assign _zz_core_pairCodeStage2_1_5 = core_preW[37];
  assign _zz_core_pairCodeStage2_1_6 = core_preW[38];
  assign _zz_core_pairCodeStage2_1_7 = core_preW[39];
  assign _zz_core_pairCodeStage2_1_8 = core_preW[40];
  assign _zz_core_pairCodeStage2_1_9 = core_preW[41];
  assign _zz_core_pairCodeStage2_1_10 = core_preW[42];
  assign _zz_core_pairCodeStage2_1_11 = core_preW[43];
  assign _zz_core_pairCodeStage2_1_12 = core_preW[44];
  assign _zz_core_pairCodeStage2_1_13 = core_preW[45];
  assign _zz_core_pairCodeStage2_1_14 = core_preW[46];
  assign _zz_core_pairCodeStage2_1_15 = core_preW[47];
  assign _zz_core_pairCodeStage2_2_0 = core_preW[64];
  assign _zz_core_pairCodeStage2_2_1 = core_preW[65];
  assign _zz_core_pairCodeStage2_2_2 = core_preW[66];
  assign _zz_core_pairCodeStage2_2_3 = core_preW[67];
  assign _zz_core_pairCodeStage2_2_4 = core_preW[68];
  assign _zz_core_pairCodeStage2_2_5 = core_preW[69];
  assign _zz_core_pairCodeStage2_2_6 = core_preW[70];
  assign _zz_core_pairCodeStage2_2_7 = core_preW[71];
  assign _zz_core_pairCodeStage2_2_8 = core_preW[72];
  assign _zz_core_pairCodeStage2_2_9 = core_preW[73];
  assign _zz_core_pairCodeStage2_2_10 = core_preW[74];
  assign _zz_core_pairCodeStage2_2_11 = core_preW[75];
  assign _zz_core_pairCodeStage2_2_12 = core_preW[76];
  assign _zz_core_pairCodeStage2_2_13 = core_preW[77];
  assign _zz_core_pairCodeStage2_2_14 = core_preW[78];
  assign _zz_core_pairCodeStage2_2_15 = core_preW[79];
  assign _zz_core_pairCodeStage2_3_0 = core_preW[96];
  assign _zz_core_pairCodeStage2_3_1 = core_preW[97];
  assign _zz_core_pairCodeStage2_3_2 = core_preW[98];
  assign _zz_core_pairCodeStage2_3_3 = core_preW[99];
  assign _zz_core_pairCodeStage2_3_4 = core_preW[100];
  assign _zz_core_pairCodeStage2_3_5 = core_preW[101];
  assign _zz_core_pairCodeStage2_3_6 = core_preW[102];
  assign _zz_core_pairCodeStage2_3_7 = core_preW[103];
  assign _zz_core_pairCodeStage2_3_8 = core_preW[104];
  assign _zz_core_pairCodeStage2_3_9 = core_preW[105];
  assign _zz_core_pairCodeStage2_3_10 = core_preW[106];
  assign _zz_core_pairCodeStage2_3_11 = core_preW[107];
  assign _zz_core_pairCodeStage2_3_12 = core_preW[108];
  assign _zz_core_pairCodeStage2_3_13 = core_preW[109];
  assign _zz_core_pairCodeStage2_3_14 = core_preW[110];
  assign _zz_core_pairCodeStage2_3_15 = core_preW[111];
  assign _zz_core_pairCodeStage2_4_0 = core_preW[128];
  assign _zz_core_pairCodeStage2_4_1 = core_preW[129];
  assign _zz_core_pairCodeStage2_4_2 = core_preW[130];
  assign _zz_core_pairCodeStage2_4_3 = core_preW[131];
  assign _zz_core_pairCodeStage2_4_4 = core_preW[132];
  assign _zz_core_pairCodeStage2_4_5 = core_preW[133];
  assign _zz_core_pairCodeStage2_4_6 = core_preW[134];
  assign _zz_core_pairCodeStage2_4_7 = core_preW[135];
  assign _zz_core_pairCodeStage2_4_8 = core_preW[136];
  assign _zz_core_pairCodeStage2_4_9 = core_preW[137];
  assign _zz_core_pairCodeStage2_4_10 = core_preW[138];
  assign _zz_core_pairCodeStage2_4_11 = core_preW[139];
  assign _zz_core_pairCodeStage2_4_12 = core_preW[140];
  assign _zz_core_pairCodeStage2_4_13 = core_preW[141];
  assign _zz_core_pairCodeStage2_4_14 = core_preW[142];
  assign _zz_core_pairCodeStage2_4_15 = core_preW[143];
  assign _zz_core_pairCodeStage2_5_0 = core_preW[160];
  assign _zz_core_pairCodeStage2_5_1 = core_preW[161];
  assign _zz_core_pairCodeStage2_5_2 = core_preW[162];
  assign _zz_core_pairCodeStage2_5_3 = core_preW[163];
  assign _zz_core_pairCodeStage2_5_4 = core_preW[164];
  assign _zz_core_pairCodeStage2_5_5 = core_preW[165];
  assign _zz_core_pairCodeStage2_5_6 = core_preW[166];
  assign _zz_core_pairCodeStage2_5_7 = core_preW[167];
  assign _zz_core_pairCodeStage2_5_8 = core_preW[168];
  assign _zz_core_pairCodeStage2_5_9 = core_preW[169];
  assign _zz_core_pairCodeStage2_5_10 = core_preW[170];
  assign _zz_core_pairCodeStage2_5_11 = core_preW[171];
  assign _zz_core_pairCodeStage2_5_12 = core_preW[172];
  assign _zz_core_pairCodeStage2_5_13 = core_preW[173];
  assign _zz_core_pairCodeStage2_5_14 = core_preW[174];
  assign _zz_core_pairCodeStage2_5_15 = core_preW[175];
  assign _zz_core_pairCodeStage2_6_0 = core_preW[192];
  assign _zz_core_pairCodeStage2_6_1 = core_preW[193];
  assign _zz_core_pairCodeStage2_6_2 = core_preW[194];
  assign _zz_core_pairCodeStage2_6_3 = core_preW[195];
  assign _zz_core_pairCodeStage2_6_4 = core_preW[196];
  assign _zz_core_pairCodeStage2_6_5 = core_preW[197];
  assign _zz_core_pairCodeStage2_6_6 = core_preW[198];
  assign _zz_core_pairCodeStage2_6_7 = core_preW[199];
  assign _zz_core_pairCodeStage2_6_8 = core_preW[200];
  assign _zz_core_pairCodeStage2_6_9 = core_preW[201];
  assign _zz_core_pairCodeStage2_6_10 = core_preW[202];
  assign _zz_core_pairCodeStage2_6_11 = core_preW[203];
  assign _zz_core_pairCodeStage2_6_12 = core_preW[204];
  assign _zz_core_pairCodeStage2_6_13 = core_preW[205];
  assign _zz_core_pairCodeStage2_6_14 = core_preW[206];
  assign _zz_core_pairCodeStage2_6_15 = core_preW[207];
  assign _zz_core_pairCodeStage2_7_0 = core_preW[224];
  assign _zz_core_pairCodeStage2_7_1 = core_preW[225];
  assign _zz_core_pairCodeStage2_7_2 = core_preW[226];
  assign _zz_core_pairCodeStage2_7_3 = core_preW[227];
  assign _zz_core_pairCodeStage2_7_4 = core_preW[228];
  assign _zz_core_pairCodeStage2_7_5 = core_preW[229];
  assign _zz_core_pairCodeStage2_7_6 = core_preW[230];
  assign _zz_core_pairCodeStage2_7_7 = core_preW[231];
  assign _zz_core_pairCodeStage2_7_8 = core_preW[232];
  assign _zz_core_pairCodeStage2_7_9 = core_preW[233];
  assign _zz_core_pairCodeStage2_7_10 = core_preW[234];
  assign _zz_core_pairCodeStage2_7_11 = core_preW[235];
  assign _zz_core_pairCodeStage2_7_12 = core_preW[236];
  assign _zz_core_pairCodeStage2_7_13 = core_preW[237];
  assign _zz_core_pairCodeStage2_7_14 = core_preW[238];
  assign _zz_core_pairCodeStage2_7_15 = core_preW[239];
  assign _zz_core_pairCodeStage2_8_0 = core_preW[256];
  assign _zz_core_pairCodeStage2_8_1 = core_preW[257];
  assign _zz_core_pairCodeStage2_8_2 = core_preW[258];
  assign _zz_core_pairCodeStage2_8_3 = core_preW[259];
  assign _zz_core_pairCodeStage2_8_4 = core_preW[260];
  assign _zz_core_pairCodeStage2_8_5 = core_preW[261];
  assign _zz_core_pairCodeStage2_8_6 = core_preW[262];
  assign _zz_core_pairCodeStage2_8_7 = core_preW[263];
  assign _zz_core_pairCodeStage2_8_8 = core_preW[264];
  assign _zz_core_pairCodeStage2_8_9 = core_preW[265];
  assign _zz_core_pairCodeStage2_8_10 = core_preW[266];
  assign _zz_core_pairCodeStage2_8_11 = core_preW[267];
  assign _zz_core_pairCodeStage2_8_12 = core_preW[268];
  assign _zz_core_pairCodeStage2_8_13 = core_preW[269];
  assign _zz_core_pairCodeStage2_8_14 = core_preW[270];
  assign _zz_core_pairCodeStage2_8_15 = core_preW[271];
  assign _zz_core_pairCodeStage2_9_0 = core_preW[288];
  assign _zz_core_pairCodeStage2_9_1 = core_preW[289];
  assign _zz_core_pairCodeStage2_9_2 = core_preW[290];
  assign _zz_core_pairCodeStage2_9_3 = core_preW[291];
  assign _zz_core_pairCodeStage2_9_4 = core_preW[292];
  assign _zz_core_pairCodeStage2_9_5 = core_preW[293];
  assign _zz_core_pairCodeStage2_9_6 = core_preW[294];
  assign _zz_core_pairCodeStage2_9_7 = core_preW[295];
  assign _zz_core_pairCodeStage2_9_8 = core_preW[296];
  assign _zz_core_pairCodeStage2_9_9 = core_preW[297];
  assign _zz_core_pairCodeStage2_9_10 = core_preW[298];
  assign _zz_core_pairCodeStage2_9_11 = core_preW[299];
  assign _zz_core_pairCodeStage2_9_12 = core_preW[300];
  assign _zz_core_pairCodeStage2_9_13 = core_preW[301];
  assign _zz_core_pairCodeStage2_9_14 = core_preW[302];
  assign _zz_core_pairCodeStage2_9_15 = core_preW[303];
  assign _zz_core_pairCodeStage2_10_0 = core_preW[320];
  assign _zz_core_pairCodeStage2_10_1 = core_preW[321];
  assign _zz_core_pairCodeStage2_10_2 = core_preW[322];
  assign _zz_core_pairCodeStage2_10_3 = core_preW[323];
  assign _zz_core_pairCodeStage2_10_4 = core_preW[324];
  assign _zz_core_pairCodeStage2_10_5 = core_preW[325];
  assign _zz_core_pairCodeStage2_10_6 = core_preW[326];
  assign _zz_core_pairCodeStage2_10_7 = core_preW[327];
  assign _zz_core_pairCodeStage2_10_8 = core_preW[328];
  assign _zz_core_pairCodeStage2_10_9 = core_preW[329];
  assign _zz_core_pairCodeStage2_10_10 = core_preW[330];
  assign _zz_core_pairCodeStage2_10_11 = core_preW[331];
  assign _zz_core_pairCodeStage2_10_12 = core_preW[332];
  assign _zz_core_pairCodeStage2_10_13 = core_preW[333];
  assign _zz_core_pairCodeStage2_10_14 = core_preW[334];
  assign _zz_core_pairCodeStage2_10_15 = core_preW[335];
  assign _zz_core_pairCodeStage2_11_0 = core_preW[352];
  assign _zz_core_pairCodeStage2_11_1 = core_preW[353];
  assign _zz_core_pairCodeStage2_11_2 = core_preW[354];
  assign _zz_core_pairCodeStage2_11_3 = core_preW[355];
  assign _zz_core_pairCodeStage2_11_4 = core_preW[356];
  assign _zz_core_pairCodeStage2_11_5 = core_preW[357];
  assign _zz_core_pairCodeStage2_11_6 = core_preW[358];
  assign _zz_core_pairCodeStage2_11_7 = core_preW[359];
  assign _zz_core_pairCodeStage2_11_8 = core_preW[360];
  assign _zz_core_pairCodeStage2_11_9 = core_preW[361];
  assign _zz_core_pairCodeStage2_11_10 = core_preW[362];
  assign _zz_core_pairCodeStage2_11_11 = core_preW[363];
  assign _zz_core_pairCodeStage2_11_12 = core_preW[364];
  assign _zz_core_pairCodeStage2_11_13 = core_preW[365];
  assign _zz_core_pairCodeStage2_11_14 = core_preW[366];
  assign _zz_core_pairCodeStage2_11_15 = core_preW[367];
  assign _zz_core_pairCodeStage2_12_0 = core_preW[384];
  assign _zz_core_pairCodeStage2_12_1 = core_preW[385];
  assign _zz_core_pairCodeStage2_12_2 = core_preW[386];
  assign _zz_core_pairCodeStage2_12_3 = core_preW[387];
  assign _zz_core_pairCodeStage2_12_4 = core_preW[388];
  assign _zz_core_pairCodeStage2_12_5 = core_preW[389];
  assign _zz_core_pairCodeStage2_12_6 = core_preW[390];
  assign _zz_core_pairCodeStage2_12_7 = core_preW[391];
  assign _zz_core_pairCodeStage2_12_8 = core_preW[392];
  assign _zz_core_pairCodeStage2_12_9 = core_preW[393];
  assign _zz_core_pairCodeStage2_12_10 = core_preW[394];
  assign _zz_core_pairCodeStage2_12_11 = core_preW[395];
  assign _zz_core_pairCodeStage2_12_12 = core_preW[396];
  assign _zz_core_pairCodeStage2_12_13 = core_preW[397];
  assign _zz_core_pairCodeStage2_12_14 = core_preW[398];
  assign _zz_core_pairCodeStage2_12_15 = core_preW[399];
  assign _zz_core_pairCodeStage2_13_0 = core_preW[416];
  assign _zz_core_pairCodeStage2_13_1 = core_preW[417];
  assign _zz_core_pairCodeStage2_13_2 = core_preW[418];
  assign _zz_core_pairCodeStage2_13_3 = core_preW[419];
  assign _zz_core_pairCodeStage2_13_4 = core_preW[420];
  assign _zz_core_pairCodeStage2_13_5 = core_preW[421];
  assign _zz_core_pairCodeStage2_13_6 = core_preW[422];
  assign _zz_core_pairCodeStage2_13_7 = core_preW[423];
  assign _zz_core_pairCodeStage2_13_8 = core_preW[424];
  assign _zz_core_pairCodeStage2_13_9 = core_preW[425];
  assign _zz_core_pairCodeStage2_13_10 = core_preW[426];
  assign _zz_core_pairCodeStage2_13_11 = core_preW[427];
  assign _zz_core_pairCodeStage2_13_12 = core_preW[428];
  assign _zz_core_pairCodeStage2_13_13 = core_preW[429];
  assign _zz_core_pairCodeStage2_13_14 = core_preW[430];
  assign _zz_core_pairCodeStage2_13_15 = core_preW[431];
  assign _zz_core_pairCodeStage2_14_0 = core_preW[448];
  assign _zz_core_pairCodeStage2_14_1 = core_preW[449];
  assign _zz_core_pairCodeStage2_14_2 = core_preW[450];
  assign _zz_core_pairCodeStage2_14_3 = core_preW[451];
  assign _zz_core_pairCodeStage2_14_4 = core_preW[452];
  assign _zz_core_pairCodeStage2_14_5 = core_preW[453];
  assign _zz_core_pairCodeStage2_14_6 = core_preW[454];
  assign _zz_core_pairCodeStage2_14_7 = core_preW[455];
  assign _zz_core_pairCodeStage2_14_8 = core_preW[456];
  assign _zz_core_pairCodeStage2_14_9 = core_preW[457];
  assign _zz_core_pairCodeStage2_14_10 = core_preW[458];
  assign _zz_core_pairCodeStage2_14_11 = core_preW[459];
  assign _zz_core_pairCodeStage2_14_12 = core_preW[460];
  assign _zz_core_pairCodeStage2_14_13 = core_preW[461];
  assign _zz_core_pairCodeStage2_14_14 = core_preW[462];
  assign _zz_core_pairCodeStage2_14_15 = core_preW[463];
  assign _zz_core_pairCodeStage2_15_0 = core_preW[480];
  assign _zz_core_pairCodeStage2_15_1 = core_preW[481];
  assign _zz_core_pairCodeStage2_15_2 = core_preW[482];
  assign _zz_core_pairCodeStage2_15_3 = core_preW[483];
  assign _zz_core_pairCodeStage2_15_4 = core_preW[484];
  assign _zz_core_pairCodeStage2_15_5 = core_preW[485];
  assign _zz_core_pairCodeStage2_15_6 = core_preW[486];
  assign _zz_core_pairCodeStage2_15_7 = core_preW[487];
  assign _zz_core_pairCodeStage2_15_8 = core_preW[488];
  assign _zz_core_pairCodeStage2_15_9 = core_preW[489];
  assign _zz_core_pairCodeStage2_15_10 = core_preW[490];
  assign _zz_core_pairCodeStage2_15_11 = core_preW[491];
  assign _zz_core_pairCodeStage2_15_12 = core_preW[492];
  assign _zz_core_pairCodeStage2_15_13 = core_preW[493];
  assign _zz_core_pairCodeStage2_15_14 = core_preW[494];
  assign _zz_core_pairCodeStage2_15_15 = core_preW[495];
  assign when_W1A16BinaryG256_l149 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_1 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_2 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_3 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_4 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_5 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_6 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_7 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_8 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_9 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_10 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_11 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_12 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_13 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_14 = (ce && core_validD_2);
  assign when_W1A16BinaryG256_l149_15 = (ce && core_validD_2);
  assign dsp58Simd_B = _zz_B;
  assign dsp58Simd_A = {10'h0,_zz_A};
  assign dsp58Simd_C = {{10'h0,_zz_C_64},_zz_C_66};
  assign dsp58Simd_1_B = _zz_B_2;
  assign dsp58Simd_1_A = {10'h0,_zz_A_2};
  assign dsp58Simd_1_C = {{10'h0,_zz_C_68},_zz_C_70};
  assign dsp58Simd_2_B = _zz_B_4;
  assign dsp58Simd_2_A = {10'h0,_zz_A_4};
  assign dsp58Simd_2_C = {{10'h0,_zz_C_72},_zz_C_74};
  assign core_dsps_0_0_B = _zz_B_6;
  assign core_dsps_0_0_A = {10'h0,_zz_A_6};
  assign core_dsps_0_0_C = {{10'h0,_zz_C_76},_zz_C_78};
  assign core_dsps_0_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_3_B = _zz_B_8;
  assign dsp58Simd_3_A = {10'h0,_zz_A_8};
  assign dsp58Simd_3_C = {{10'h0,_zz_C_80},_zz_C_82};
  assign dsp58Simd_4_B = _zz_B_10;
  assign dsp58Simd_4_A = {10'h0,_zz_A_10};
  assign dsp58Simd_4_C = {{10'h0,_zz_C_84},_zz_C_86};
  assign dsp58Simd_5_B = _zz_B_12;
  assign dsp58Simd_5_A = {10'h0,_zz_A_12};
  assign dsp58Simd_5_C = {{10'h0,_zz_C_88},_zz_C_90};
  assign core_dsps_0_1_B = _zz_B_14;
  assign core_dsps_0_1_A = {10'h0,_zz_A_14};
  assign core_dsps_0_1_C = {{10'h0,_zz_C_92},_zz_C_94};
  assign core_dsps_0_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_6_B = _zz_B_16;
  assign dsp58Simd_6_A = {10'h0,_zz_A_16};
  assign dsp58Simd_6_C = {{10'h0,_zz_C_96},_zz_C_98};
  assign dsp58Simd_7_B = _zz_B_18;
  assign dsp58Simd_7_A = {10'h0,_zz_A_18};
  assign dsp58Simd_7_C = {{10'h0,_zz_C_100},_zz_C_102};
  assign dsp58Simd_8_B = _zz_B_20;
  assign dsp58Simd_8_A = {10'h0,_zz_A_20};
  assign dsp58Simd_8_C = {{10'h0,_zz_C_104},_zz_C_106};
  assign core_dsps_1_0_B = _zz_B_22;
  assign core_dsps_1_0_A = {10'h0,_zz_A_22};
  assign core_dsps_1_0_C = {{10'h0,_zz_C_108},_zz_C_110};
  assign core_dsps_1_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_9_B = _zz_B_24;
  assign dsp58Simd_9_A = {10'h0,_zz_A_24};
  assign dsp58Simd_9_C = {{10'h0,_zz_C_112},_zz_C_114};
  assign dsp58Simd_10_B = _zz_B_26;
  assign dsp58Simd_10_A = {10'h0,_zz_A_26};
  assign dsp58Simd_10_C = {{10'h0,_zz_C_116},_zz_C_118};
  assign dsp58Simd_11_B = _zz_B_28;
  assign dsp58Simd_11_A = {10'h0,_zz_A_28};
  assign dsp58Simd_11_C = {{10'h0,_zz_C_120},_zz_C_122};
  assign core_dsps_1_1_B = _zz_B_30;
  assign core_dsps_1_1_A = {10'h0,_zz_A_30};
  assign core_dsps_1_1_C = {{10'h0,_zz_C_124},_zz_C_126};
  assign core_dsps_1_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_12_B = _zz_B_32;
  assign dsp58Simd_12_A = {10'h0,_zz_A_32};
  assign dsp58Simd_12_C = {{10'h0,_zz_C_128},_zz_C_130};
  assign dsp58Simd_13_B = _zz_B_34;
  assign dsp58Simd_13_A = {10'h0,_zz_A_34};
  assign dsp58Simd_13_C = {{10'h0,_zz_C_132},_zz_C_134};
  assign dsp58Simd_14_B = _zz_B_36;
  assign dsp58Simd_14_A = {10'h0,_zz_A_36};
  assign dsp58Simd_14_C = {{10'h0,_zz_C_136},_zz_C_138};
  assign core_dsps_2_0_B = _zz_B_38;
  assign core_dsps_2_0_A = {10'h0,_zz_A_38};
  assign core_dsps_2_0_C = {{10'h0,_zz_C_140},_zz_C_142};
  assign core_dsps_2_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_15_B = _zz_B_40;
  assign dsp58Simd_15_A = {10'h0,_zz_A_40};
  assign dsp58Simd_15_C = {{10'h0,_zz_C_144},_zz_C_146};
  assign dsp58Simd_16_B = _zz_B_42;
  assign dsp58Simd_16_A = {10'h0,_zz_A_42};
  assign dsp58Simd_16_C = {{10'h0,_zz_C_148},_zz_C_150};
  assign dsp58Simd_17_B = _zz_B_44;
  assign dsp58Simd_17_A = {10'h0,_zz_A_44};
  assign dsp58Simd_17_C = {{10'h0,_zz_C_152},_zz_C_154};
  assign core_dsps_2_1_B = _zz_B_46;
  assign core_dsps_2_1_A = {10'h0,_zz_A_46};
  assign core_dsps_2_1_C = {{10'h0,_zz_C_156},_zz_C_158};
  assign core_dsps_2_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_18_B = _zz_B_48;
  assign dsp58Simd_18_A = {10'h0,_zz_A_48};
  assign dsp58Simd_18_C = {{10'h0,_zz_C_160},_zz_C_162};
  assign dsp58Simd_19_B = _zz_B_50;
  assign dsp58Simd_19_A = {10'h0,_zz_A_50};
  assign dsp58Simd_19_C = {{10'h0,_zz_C_164},_zz_C_166};
  assign dsp58Simd_20_B = _zz_B_52;
  assign dsp58Simd_20_A = {10'h0,_zz_A_52};
  assign dsp58Simd_20_C = {{10'h0,_zz_C_168},_zz_C_170};
  assign core_dsps_3_0_B = _zz_B_54;
  assign core_dsps_3_0_A = {10'h0,_zz_A_54};
  assign core_dsps_3_0_C = {{10'h0,_zz_C_172},_zz_C_174};
  assign core_dsps_3_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_21_B = _zz_B_56;
  assign dsp58Simd_21_A = {10'h0,_zz_A_56};
  assign dsp58Simd_21_C = {{10'h0,_zz_C_176},_zz_C_178};
  assign dsp58Simd_22_B = _zz_B_58;
  assign dsp58Simd_22_A = {10'h0,_zz_A_58};
  assign dsp58Simd_22_C = {{10'h0,_zz_C_180},_zz_C_182};
  assign dsp58Simd_23_B = _zz_B_60;
  assign dsp58Simd_23_A = {10'h0,_zz_A_60};
  assign dsp58Simd_23_C = {{10'h0,_zz_C_184},_zz_C_186};
  assign core_dsps_3_1_B = _zz_B_62;
  assign core_dsps_3_1_A = {10'h0,_zz_A_62};
  assign core_dsps_3_1_C = {{10'h0,_zz_C_188},_zz_C_190};
  assign core_dsps_3_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_24_B = _zz_B_64;
  assign dsp58Simd_24_A = {10'h0,_zz_A_64};
  assign dsp58Simd_24_C = {{10'h0,_zz_C_192},_zz_C_194};
  assign dsp58Simd_25_B = _zz_B_66;
  assign dsp58Simd_25_A = {10'h0,_zz_A_66};
  assign dsp58Simd_25_C = {{10'h0,_zz_C_196},_zz_C_198};
  assign dsp58Simd_26_B = _zz_B_68;
  assign dsp58Simd_26_A = {10'h0,_zz_A_68};
  assign dsp58Simd_26_C = {{10'h0,_zz_C_200},_zz_C_202};
  assign core_dsps_4_0_B = _zz_B_70;
  assign core_dsps_4_0_A = {10'h0,_zz_A_70};
  assign core_dsps_4_0_C = {{10'h0,_zz_C_204},_zz_C_206};
  assign core_dsps_4_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_27_B = _zz_B_72;
  assign dsp58Simd_27_A = {10'h0,_zz_A_72};
  assign dsp58Simd_27_C = {{10'h0,_zz_C_208},_zz_C_210};
  assign dsp58Simd_28_B = _zz_B_74;
  assign dsp58Simd_28_A = {10'h0,_zz_A_74};
  assign dsp58Simd_28_C = {{10'h0,_zz_C_212},_zz_C_214};
  assign dsp58Simd_29_B = _zz_B_76;
  assign dsp58Simd_29_A = {10'h0,_zz_A_76};
  assign dsp58Simd_29_C = {{10'h0,_zz_C_216},_zz_C_218};
  assign core_dsps_4_1_B = _zz_B_78;
  assign core_dsps_4_1_A = {10'h0,_zz_A_78};
  assign core_dsps_4_1_C = {{10'h0,_zz_C_220},_zz_C_222};
  assign core_dsps_4_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_30_B = _zz_B_80;
  assign dsp58Simd_30_A = {10'h0,_zz_A_80};
  assign dsp58Simd_30_C = {{10'h0,_zz_C_224},_zz_C_226};
  assign dsp58Simd_31_B = _zz_B_82;
  assign dsp58Simd_31_A = {10'h0,_zz_A_82};
  assign dsp58Simd_31_C = {{10'h0,_zz_C_228},_zz_C_230};
  assign dsp58Simd_32_B = _zz_B_84;
  assign dsp58Simd_32_A = {10'h0,_zz_A_84};
  assign dsp58Simd_32_C = {{10'h0,_zz_C_232},_zz_C_234};
  assign core_dsps_5_0_B = _zz_B_86;
  assign core_dsps_5_0_A = {10'h0,_zz_A_86};
  assign core_dsps_5_0_C = {{10'h0,_zz_C_236},_zz_C_238};
  assign core_dsps_5_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_33_B = _zz_B_88;
  assign dsp58Simd_33_A = {10'h0,_zz_A_88};
  assign dsp58Simd_33_C = {{10'h0,_zz_C_240},_zz_C_242};
  assign dsp58Simd_34_B = _zz_B_90;
  assign dsp58Simd_34_A = {10'h0,_zz_A_90};
  assign dsp58Simd_34_C = {{10'h0,_zz_C_244},_zz_C_246};
  assign dsp58Simd_35_B = _zz_B_92;
  assign dsp58Simd_35_A = {10'h0,_zz_A_92};
  assign dsp58Simd_35_C = {{10'h0,_zz_C_248},_zz_C_250};
  assign core_dsps_5_1_B = _zz_B_94;
  assign core_dsps_5_1_A = {10'h0,_zz_A_94};
  assign core_dsps_5_1_C = {{10'h0,_zz_C_252},_zz_C_254};
  assign core_dsps_5_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_36_B = _zz_B_96;
  assign dsp58Simd_36_A = {10'h0,_zz_A_96};
  assign dsp58Simd_36_C = {{10'h0,_zz_C_256},_zz_C_258};
  assign dsp58Simd_37_B = _zz_B_98;
  assign dsp58Simd_37_A = {10'h0,_zz_A_98};
  assign dsp58Simd_37_C = {{10'h0,_zz_C_260},_zz_C_262};
  assign dsp58Simd_38_B = _zz_B_100;
  assign dsp58Simd_38_A = {10'h0,_zz_A_100};
  assign dsp58Simd_38_C = {{10'h0,_zz_C_264},_zz_C_266};
  assign core_dsps_6_0_B = _zz_B_102;
  assign core_dsps_6_0_A = {10'h0,_zz_A_102};
  assign core_dsps_6_0_C = {{10'h0,_zz_C_268},_zz_C_270};
  assign core_dsps_6_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_39_B = _zz_B_104;
  assign dsp58Simd_39_A = {10'h0,_zz_A_104};
  assign dsp58Simd_39_C = {{10'h0,_zz_C_272},_zz_C_274};
  assign dsp58Simd_40_B = _zz_B_106;
  assign dsp58Simd_40_A = {10'h0,_zz_A_106};
  assign dsp58Simd_40_C = {{10'h0,_zz_C_276},_zz_C_278};
  assign dsp58Simd_41_B = _zz_B_108;
  assign dsp58Simd_41_A = {10'h0,_zz_A_108};
  assign dsp58Simd_41_C = {{10'h0,_zz_C_280},_zz_C_282};
  assign core_dsps_6_1_B = _zz_B_110;
  assign core_dsps_6_1_A = {10'h0,_zz_A_110};
  assign core_dsps_6_1_C = {{10'h0,_zz_C_284},_zz_C_286};
  assign core_dsps_6_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_42_B = _zz_B_112;
  assign dsp58Simd_42_A = {10'h0,_zz_A_112};
  assign dsp58Simd_42_C = {{10'h0,_zz_C_288},_zz_C_290};
  assign dsp58Simd_43_B = _zz_B_114;
  assign dsp58Simd_43_A = {10'h0,_zz_A_114};
  assign dsp58Simd_43_C = {{10'h0,_zz_C_292},_zz_C_294};
  assign dsp58Simd_44_B = _zz_B_116;
  assign dsp58Simd_44_A = {10'h0,_zz_A_116};
  assign dsp58Simd_44_C = {{10'h0,_zz_C_296},_zz_C_298};
  assign core_dsps_7_0_B = _zz_B_118;
  assign core_dsps_7_0_A = {10'h0,_zz_A_118};
  assign core_dsps_7_0_C = {{10'h0,_zz_C_300},_zz_C_302};
  assign core_dsps_7_0_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign dsp58Simd_45_B = _zz_B_120;
  assign dsp58Simd_45_A = {10'h0,_zz_A_120};
  assign dsp58Simd_45_C = {{10'h0,_zz_C_304},_zz_C_306};
  assign dsp58Simd_46_B = _zz_B_122;
  assign dsp58Simd_46_A = {10'h0,_zz_A_122};
  assign dsp58Simd_46_C = {{10'h0,_zz_C_308},_zz_C_310};
  assign dsp58Simd_47_B = _zz_B_124;
  assign dsp58Simd_47_A = {10'h0,_zz_A_124};
  assign dsp58Simd_47_C = {{10'h0,_zz_C_312},_zz_C_314};
  assign core_dsps_7_1_B = _zz_B_126;
  assign core_dsps_7_1_A = {10'h0,_zz_A_126};
  assign core_dsps_7_1_C = {{10'h0,_zz_C_316},_zz_C_318};
  assign core_dsps_7_1_OPMODE = ((core_firstD_5 && core_validD_5) ? 9'h01f : 9'h09f);
  assign core_captureEnable = (core_lastD_7 && core_validD_7);
  assign when_W1A16BinaryG256_l217 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_1 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_2 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_3 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_4 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_5 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_6 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_7 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_8 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_9 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_10 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_11 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_12 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_13 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_14 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_15 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_16 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_17 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_18 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_19 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_20 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_21 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_22 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_23 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_24 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_25 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_26 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_27 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_28 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_29 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_30 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l217_31 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_1 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_2 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_3 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_4 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_5 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_6 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_7 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_8 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_9 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_10 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_11 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_12 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_13 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_14 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l224_15 = (ce && core_captureEnable);
  assign when_W1A16BinaryG256_l235 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_1 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_2 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_3 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_4 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_5 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_6 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_7 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_8 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_9 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_10 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_11 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_12 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_13 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_14 = (ce && core_capValid);
  assign when_W1A16BinaryG256_l235_15 = (ce && core_capValid);
  assign out_valid = core_outValidReg;
  assign out_data = {{{{{{{{{{{_zz_out_data,_zz_out_data_1},core_outData_9},core_outData_8},core_outData_7},core_outData_6},core_outData_5},core_outData_4},core_outData_3},core_outData_2},core_outData_1},core_outData_0};
  always @(posedge clk) begin
    if(rst) begin
      core_step <= 3'b000;
      core_preAct <= 512'h0;
      core_preW <= 512'h0;
      core_validD_1 <= 1'b0;
      core_validD_2 <= 1'b0;
      core_validD_3 <= 1'b0;
      core_validD_4 <= 1'b0;
      core_validD_5 <= 1'b0;
      core_validD_6 <= 1'b0;
      core_validD_7 <= 1'b0;
      core_firstD_1 <= 1'b0;
      core_firstD_2 <= 1'b0;
      core_firstD_3 <= 1'b0;
      core_firstD_4 <= 1'b0;
      core_firstD_5 <= 1'b0;
      core_lastD_1 <= 1'b0;
      core_lastD_2 <= 1'b0;
      core_lastD_3 <= 1'b0;
      core_lastD_4 <= 1'b0;
      core_lastD_5 <= 1'b0;
      core_lastD_6 <= 1'b0;
      core_lastD_7 <= 1'b0;
      core_sPlusStage2_0 <= 17'h0;
      core_sPlusStage2_1 <= 17'h0;
      core_sPlusStage2_2 <= 17'h0;
      core_sPlusStage2_3 <= 17'h0;
      core_sPlusStage2_4 <= 17'h0;
      core_sPlusStage2_5 <= 17'h0;
      core_sPlusStage2_6 <= 17'h0;
      core_sPlusStage2_7 <= 17'h0;
      core_sPlusStage2_8 <= 17'h0;
      core_sPlusStage2_9 <= 17'h0;
      core_sPlusStage2_10 <= 17'h0;
      core_sPlusStage2_11 <= 17'h0;
      core_sPlusStage2_12 <= 17'h0;
      core_sPlusStage2_13 <= 17'h0;
      core_sPlusStage2_14 <= 17'h0;
      core_sPlusStage2_15 <= 17'h0;
      core_sMinusStage2_0 <= 17'h0;
      core_sMinusStage2_1 <= 17'h0;
      core_sMinusStage2_2 <= 17'h0;
      core_sMinusStage2_3 <= 17'h0;
      core_sMinusStage2_4 <= 17'h0;
      core_sMinusStage2_5 <= 17'h0;
      core_sMinusStage2_6 <= 17'h0;
      core_sMinusStage2_7 <= 17'h0;
      core_sMinusStage2_8 <= 17'h0;
      core_sMinusStage2_9 <= 17'h0;
      core_sMinusStage2_10 <= 17'h0;
      core_sMinusStage2_11 <= 17'h0;
      core_sMinusStage2_12 <= 17'h0;
      core_sMinusStage2_13 <= 17'h0;
      core_sMinusStage2_14 <= 17'h0;
      core_sMinusStage2_15 <= 17'h0;
      core_pairCodeStage2_0_0 <= 2'b00;
      core_pairCodeStage2_0_1 <= 2'b00;
      core_pairCodeStage2_0_2 <= 2'b00;
      core_pairCodeStage2_0_3 <= 2'b00;
      core_pairCodeStage2_0_4 <= 2'b00;
      core_pairCodeStage2_0_5 <= 2'b00;
      core_pairCodeStage2_0_6 <= 2'b00;
      core_pairCodeStage2_0_7 <= 2'b00;
      core_pairCodeStage2_0_8 <= 2'b00;
      core_pairCodeStage2_0_9 <= 2'b00;
      core_pairCodeStage2_0_10 <= 2'b00;
      core_pairCodeStage2_0_11 <= 2'b00;
      core_pairCodeStage2_0_12 <= 2'b00;
      core_pairCodeStage2_0_13 <= 2'b00;
      core_pairCodeStage2_0_14 <= 2'b00;
      core_pairCodeStage2_0_15 <= 2'b00;
      core_pairCodeStage2_1_0 <= 2'b00;
      core_pairCodeStage2_1_1 <= 2'b00;
      core_pairCodeStage2_1_2 <= 2'b00;
      core_pairCodeStage2_1_3 <= 2'b00;
      core_pairCodeStage2_1_4 <= 2'b00;
      core_pairCodeStage2_1_5 <= 2'b00;
      core_pairCodeStage2_1_6 <= 2'b00;
      core_pairCodeStage2_1_7 <= 2'b00;
      core_pairCodeStage2_1_8 <= 2'b00;
      core_pairCodeStage2_1_9 <= 2'b00;
      core_pairCodeStage2_1_10 <= 2'b00;
      core_pairCodeStage2_1_11 <= 2'b00;
      core_pairCodeStage2_1_12 <= 2'b00;
      core_pairCodeStage2_1_13 <= 2'b00;
      core_pairCodeStage2_1_14 <= 2'b00;
      core_pairCodeStage2_1_15 <= 2'b00;
      core_pairCodeStage2_2_0 <= 2'b00;
      core_pairCodeStage2_2_1 <= 2'b00;
      core_pairCodeStage2_2_2 <= 2'b00;
      core_pairCodeStage2_2_3 <= 2'b00;
      core_pairCodeStage2_2_4 <= 2'b00;
      core_pairCodeStage2_2_5 <= 2'b00;
      core_pairCodeStage2_2_6 <= 2'b00;
      core_pairCodeStage2_2_7 <= 2'b00;
      core_pairCodeStage2_2_8 <= 2'b00;
      core_pairCodeStage2_2_9 <= 2'b00;
      core_pairCodeStage2_2_10 <= 2'b00;
      core_pairCodeStage2_2_11 <= 2'b00;
      core_pairCodeStage2_2_12 <= 2'b00;
      core_pairCodeStage2_2_13 <= 2'b00;
      core_pairCodeStage2_2_14 <= 2'b00;
      core_pairCodeStage2_2_15 <= 2'b00;
      core_pairCodeStage2_3_0 <= 2'b00;
      core_pairCodeStage2_3_1 <= 2'b00;
      core_pairCodeStage2_3_2 <= 2'b00;
      core_pairCodeStage2_3_3 <= 2'b00;
      core_pairCodeStage2_3_4 <= 2'b00;
      core_pairCodeStage2_3_5 <= 2'b00;
      core_pairCodeStage2_3_6 <= 2'b00;
      core_pairCodeStage2_3_7 <= 2'b00;
      core_pairCodeStage2_3_8 <= 2'b00;
      core_pairCodeStage2_3_9 <= 2'b00;
      core_pairCodeStage2_3_10 <= 2'b00;
      core_pairCodeStage2_3_11 <= 2'b00;
      core_pairCodeStage2_3_12 <= 2'b00;
      core_pairCodeStage2_3_13 <= 2'b00;
      core_pairCodeStage2_3_14 <= 2'b00;
      core_pairCodeStage2_3_15 <= 2'b00;
      core_pairCodeStage2_4_0 <= 2'b00;
      core_pairCodeStage2_4_1 <= 2'b00;
      core_pairCodeStage2_4_2 <= 2'b00;
      core_pairCodeStage2_4_3 <= 2'b00;
      core_pairCodeStage2_4_4 <= 2'b00;
      core_pairCodeStage2_4_5 <= 2'b00;
      core_pairCodeStage2_4_6 <= 2'b00;
      core_pairCodeStage2_4_7 <= 2'b00;
      core_pairCodeStage2_4_8 <= 2'b00;
      core_pairCodeStage2_4_9 <= 2'b00;
      core_pairCodeStage2_4_10 <= 2'b00;
      core_pairCodeStage2_4_11 <= 2'b00;
      core_pairCodeStage2_4_12 <= 2'b00;
      core_pairCodeStage2_4_13 <= 2'b00;
      core_pairCodeStage2_4_14 <= 2'b00;
      core_pairCodeStage2_4_15 <= 2'b00;
      core_pairCodeStage2_5_0 <= 2'b00;
      core_pairCodeStage2_5_1 <= 2'b00;
      core_pairCodeStage2_5_2 <= 2'b00;
      core_pairCodeStage2_5_3 <= 2'b00;
      core_pairCodeStage2_5_4 <= 2'b00;
      core_pairCodeStage2_5_5 <= 2'b00;
      core_pairCodeStage2_5_6 <= 2'b00;
      core_pairCodeStage2_5_7 <= 2'b00;
      core_pairCodeStage2_5_8 <= 2'b00;
      core_pairCodeStage2_5_9 <= 2'b00;
      core_pairCodeStage2_5_10 <= 2'b00;
      core_pairCodeStage2_5_11 <= 2'b00;
      core_pairCodeStage2_5_12 <= 2'b00;
      core_pairCodeStage2_5_13 <= 2'b00;
      core_pairCodeStage2_5_14 <= 2'b00;
      core_pairCodeStage2_5_15 <= 2'b00;
      core_pairCodeStage2_6_0 <= 2'b00;
      core_pairCodeStage2_6_1 <= 2'b00;
      core_pairCodeStage2_6_2 <= 2'b00;
      core_pairCodeStage2_6_3 <= 2'b00;
      core_pairCodeStage2_6_4 <= 2'b00;
      core_pairCodeStage2_6_5 <= 2'b00;
      core_pairCodeStage2_6_6 <= 2'b00;
      core_pairCodeStage2_6_7 <= 2'b00;
      core_pairCodeStage2_6_8 <= 2'b00;
      core_pairCodeStage2_6_9 <= 2'b00;
      core_pairCodeStage2_6_10 <= 2'b00;
      core_pairCodeStage2_6_11 <= 2'b00;
      core_pairCodeStage2_6_12 <= 2'b00;
      core_pairCodeStage2_6_13 <= 2'b00;
      core_pairCodeStage2_6_14 <= 2'b00;
      core_pairCodeStage2_6_15 <= 2'b00;
      core_pairCodeStage2_7_0 <= 2'b00;
      core_pairCodeStage2_7_1 <= 2'b00;
      core_pairCodeStage2_7_2 <= 2'b00;
      core_pairCodeStage2_7_3 <= 2'b00;
      core_pairCodeStage2_7_4 <= 2'b00;
      core_pairCodeStage2_7_5 <= 2'b00;
      core_pairCodeStage2_7_6 <= 2'b00;
      core_pairCodeStage2_7_7 <= 2'b00;
      core_pairCodeStage2_7_8 <= 2'b00;
      core_pairCodeStage2_7_9 <= 2'b00;
      core_pairCodeStage2_7_10 <= 2'b00;
      core_pairCodeStage2_7_11 <= 2'b00;
      core_pairCodeStage2_7_12 <= 2'b00;
      core_pairCodeStage2_7_13 <= 2'b00;
      core_pairCodeStage2_7_14 <= 2'b00;
      core_pairCodeStage2_7_15 <= 2'b00;
      core_pairCodeStage2_8_0 <= 2'b00;
      core_pairCodeStage2_8_1 <= 2'b00;
      core_pairCodeStage2_8_2 <= 2'b00;
      core_pairCodeStage2_8_3 <= 2'b00;
      core_pairCodeStage2_8_4 <= 2'b00;
      core_pairCodeStage2_8_5 <= 2'b00;
      core_pairCodeStage2_8_6 <= 2'b00;
      core_pairCodeStage2_8_7 <= 2'b00;
      core_pairCodeStage2_8_8 <= 2'b00;
      core_pairCodeStage2_8_9 <= 2'b00;
      core_pairCodeStage2_8_10 <= 2'b00;
      core_pairCodeStage2_8_11 <= 2'b00;
      core_pairCodeStage2_8_12 <= 2'b00;
      core_pairCodeStage2_8_13 <= 2'b00;
      core_pairCodeStage2_8_14 <= 2'b00;
      core_pairCodeStage2_8_15 <= 2'b00;
      core_pairCodeStage2_9_0 <= 2'b00;
      core_pairCodeStage2_9_1 <= 2'b00;
      core_pairCodeStage2_9_2 <= 2'b00;
      core_pairCodeStage2_9_3 <= 2'b00;
      core_pairCodeStage2_9_4 <= 2'b00;
      core_pairCodeStage2_9_5 <= 2'b00;
      core_pairCodeStage2_9_6 <= 2'b00;
      core_pairCodeStage2_9_7 <= 2'b00;
      core_pairCodeStage2_9_8 <= 2'b00;
      core_pairCodeStage2_9_9 <= 2'b00;
      core_pairCodeStage2_9_10 <= 2'b00;
      core_pairCodeStage2_9_11 <= 2'b00;
      core_pairCodeStage2_9_12 <= 2'b00;
      core_pairCodeStage2_9_13 <= 2'b00;
      core_pairCodeStage2_9_14 <= 2'b00;
      core_pairCodeStage2_9_15 <= 2'b00;
      core_pairCodeStage2_10_0 <= 2'b00;
      core_pairCodeStage2_10_1 <= 2'b00;
      core_pairCodeStage2_10_2 <= 2'b00;
      core_pairCodeStage2_10_3 <= 2'b00;
      core_pairCodeStage2_10_4 <= 2'b00;
      core_pairCodeStage2_10_5 <= 2'b00;
      core_pairCodeStage2_10_6 <= 2'b00;
      core_pairCodeStage2_10_7 <= 2'b00;
      core_pairCodeStage2_10_8 <= 2'b00;
      core_pairCodeStage2_10_9 <= 2'b00;
      core_pairCodeStage2_10_10 <= 2'b00;
      core_pairCodeStage2_10_11 <= 2'b00;
      core_pairCodeStage2_10_12 <= 2'b00;
      core_pairCodeStage2_10_13 <= 2'b00;
      core_pairCodeStage2_10_14 <= 2'b00;
      core_pairCodeStage2_10_15 <= 2'b00;
      core_pairCodeStage2_11_0 <= 2'b00;
      core_pairCodeStage2_11_1 <= 2'b00;
      core_pairCodeStage2_11_2 <= 2'b00;
      core_pairCodeStage2_11_3 <= 2'b00;
      core_pairCodeStage2_11_4 <= 2'b00;
      core_pairCodeStage2_11_5 <= 2'b00;
      core_pairCodeStage2_11_6 <= 2'b00;
      core_pairCodeStage2_11_7 <= 2'b00;
      core_pairCodeStage2_11_8 <= 2'b00;
      core_pairCodeStage2_11_9 <= 2'b00;
      core_pairCodeStage2_11_10 <= 2'b00;
      core_pairCodeStage2_11_11 <= 2'b00;
      core_pairCodeStage2_11_12 <= 2'b00;
      core_pairCodeStage2_11_13 <= 2'b00;
      core_pairCodeStage2_11_14 <= 2'b00;
      core_pairCodeStage2_11_15 <= 2'b00;
      core_pairCodeStage2_12_0 <= 2'b00;
      core_pairCodeStage2_12_1 <= 2'b00;
      core_pairCodeStage2_12_2 <= 2'b00;
      core_pairCodeStage2_12_3 <= 2'b00;
      core_pairCodeStage2_12_4 <= 2'b00;
      core_pairCodeStage2_12_5 <= 2'b00;
      core_pairCodeStage2_12_6 <= 2'b00;
      core_pairCodeStage2_12_7 <= 2'b00;
      core_pairCodeStage2_12_8 <= 2'b00;
      core_pairCodeStage2_12_9 <= 2'b00;
      core_pairCodeStage2_12_10 <= 2'b00;
      core_pairCodeStage2_12_11 <= 2'b00;
      core_pairCodeStage2_12_12 <= 2'b00;
      core_pairCodeStage2_12_13 <= 2'b00;
      core_pairCodeStage2_12_14 <= 2'b00;
      core_pairCodeStage2_12_15 <= 2'b00;
      core_pairCodeStage2_13_0 <= 2'b00;
      core_pairCodeStage2_13_1 <= 2'b00;
      core_pairCodeStage2_13_2 <= 2'b00;
      core_pairCodeStage2_13_3 <= 2'b00;
      core_pairCodeStage2_13_4 <= 2'b00;
      core_pairCodeStage2_13_5 <= 2'b00;
      core_pairCodeStage2_13_6 <= 2'b00;
      core_pairCodeStage2_13_7 <= 2'b00;
      core_pairCodeStage2_13_8 <= 2'b00;
      core_pairCodeStage2_13_9 <= 2'b00;
      core_pairCodeStage2_13_10 <= 2'b00;
      core_pairCodeStage2_13_11 <= 2'b00;
      core_pairCodeStage2_13_12 <= 2'b00;
      core_pairCodeStage2_13_13 <= 2'b00;
      core_pairCodeStage2_13_14 <= 2'b00;
      core_pairCodeStage2_13_15 <= 2'b00;
      core_pairCodeStage2_14_0 <= 2'b00;
      core_pairCodeStage2_14_1 <= 2'b00;
      core_pairCodeStage2_14_2 <= 2'b00;
      core_pairCodeStage2_14_3 <= 2'b00;
      core_pairCodeStage2_14_4 <= 2'b00;
      core_pairCodeStage2_14_5 <= 2'b00;
      core_pairCodeStage2_14_6 <= 2'b00;
      core_pairCodeStage2_14_7 <= 2'b00;
      core_pairCodeStage2_14_8 <= 2'b00;
      core_pairCodeStage2_14_9 <= 2'b00;
      core_pairCodeStage2_14_10 <= 2'b00;
      core_pairCodeStage2_14_11 <= 2'b00;
      core_pairCodeStage2_14_12 <= 2'b00;
      core_pairCodeStage2_14_13 <= 2'b00;
      core_pairCodeStage2_14_14 <= 2'b00;
      core_pairCodeStage2_14_15 <= 2'b00;
      core_pairCodeStage2_15_0 <= 2'b00;
      core_pairCodeStage2_15_1 <= 2'b00;
      core_pairCodeStage2_15_2 <= 2'b00;
      core_pairCodeStage2_15_3 <= 2'b00;
      core_pairCodeStage2_15_4 <= 2'b00;
      core_pairCodeStage2_15_5 <= 2'b00;
      core_pairCodeStage2_15_6 <= 2'b00;
      core_pairCodeStage2_15_7 <= 2'b00;
      core_pairCodeStage2_15_8 <= 2'b00;
      core_pairCodeStage2_15_9 <= 2'b00;
      core_pairCodeStage2_15_10 <= 2'b00;
      core_pairCodeStage2_15_11 <= 2'b00;
      core_pairCodeStage2_15_12 <= 2'b00;
      core_pairCodeStage2_15_13 <= 2'b00;
      core_pairCodeStage2_15_14 <= 2'b00;
      core_pairCodeStage2_15_15 <= 2'b00;
      core_sPlusDelayed_4 <= 17'h0;
      core_sPlusDelayed_5 <= 17'h0;
      core_sPlusDelayed_6 <= 17'h0;
      core_sPlusDelayed_7 <= 17'h0;
      core_sPlusStage2_8_regNextWhen <= 17'h0;
      core_sPlusDelayed_8 <= 17'h0;
      core_sPlusStage2_9_regNextWhen <= 17'h0;
      core_sPlusDelayed_9 <= 17'h0;
      core_sPlusStage2_10_regNextWhen <= 17'h0;
      core_sPlusDelayed_10 <= 17'h0;
      core_sPlusStage2_11_regNextWhen <= 17'h0;
      core_sPlusDelayed_11 <= 17'h0;
      core_sPlusStage2_12_regNextWhen <= 17'h0;
      core_sPlusStage2_12_regNextWhen_regNextWhen <= 17'h0;
      core_sPlusDelayed_12 <= 17'h0;
      core_sPlusStage2_13_regNextWhen <= 17'h0;
      core_sPlusStage2_13_regNextWhen_regNextWhen <= 17'h0;
      core_sPlusDelayed_13 <= 17'h0;
      core_sPlusStage2_14_regNextWhen <= 17'h0;
      core_sPlusStage2_14_regNextWhen_regNextWhen <= 17'h0;
      core_sPlusDelayed_14 <= 17'h0;
      core_sPlusStage2_15_regNextWhen <= 17'h0;
      core_sPlusStage2_15_regNextWhen_regNextWhen <= 17'h0;
      core_sPlusDelayed_15 <= 17'h0;
      core_sMinusDelayed_4 <= 17'h0;
      core_sMinusDelayed_5 <= 17'h0;
      core_sMinusDelayed_6 <= 17'h0;
      core_sMinusDelayed_7 <= 17'h0;
      core_sMinusStage2_8_regNextWhen <= 17'h0;
      core_sMinusDelayed_8 <= 17'h0;
      core_sMinusStage2_9_regNextWhen <= 17'h0;
      core_sMinusDelayed_9 <= 17'h0;
      core_sMinusStage2_10_regNextWhen <= 17'h0;
      core_sMinusDelayed_10 <= 17'h0;
      core_sMinusStage2_11_regNextWhen <= 17'h0;
      core_sMinusDelayed_11 <= 17'h0;
      core_sMinusStage2_12_regNextWhen <= 17'h0;
      core_sMinusStage2_12_regNextWhen_regNextWhen <= 17'h0;
      core_sMinusDelayed_12 <= 17'h0;
      core_sMinusStage2_13_regNextWhen <= 17'h0;
      core_sMinusStage2_13_regNextWhen_regNextWhen <= 17'h0;
      core_sMinusDelayed_13 <= 17'h0;
      core_sMinusStage2_14_regNextWhen <= 17'h0;
      core_sMinusStage2_14_regNextWhen_regNextWhen <= 17'h0;
      core_sMinusDelayed_14 <= 17'h0;
      core_sMinusStage2_15_regNextWhen <= 17'h0;
      core_sMinusStage2_15_regNextWhen_regNextWhen <= 17'h0;
      core_sMinusDelayed_15 <= 17'h0;
      _zz_core_negDone_0_1 <= 8'h0;
      _zz_core_negDone_1_1 <= 8'h0;
      _zz_core_negDone_2_1 <= 8'h0;
      _zz_core_negDone_3_1 <= 8'h0;
      _zz_core_negDone_4_1 <= 8'h0;
      _zz_core_negDone_5_1 <= 8'h0;
      _zz_core_negDone_6_1 <= 8'h0;
      _zz_core_negDone_7_1 <= 8'h0;
      _zz_core_negDone_8_1 <= 8'h0;
      _zz_core_negDone_9_1 <= 8'h0;
      _zz_core_negDone_10_1 <= 8'h0;
      _zz_core_negDone_11_1 <= 8'h0;
      _zz_core_negDone_12_1 <= 8'h0;
      _zz_core_negDone_13_1 <= 8'h0;
      _zz_core_negDone_14_1 <= 8'h0;
      _zz_core_negDone_15_1 <= 8'h0;
      _zz_C <= 34'h0;
      core_pairCodeStage2_4_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_1_regNextWhen <= 2'b00;
      _zz_C_1 <= 34'h0;
      core_pairCodeStage2_8_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_1_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_2 <= 34'h0;
      core_pairCodeStage2_12_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_0_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_1_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_0_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_1_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_3 <= 34'h0;
      _zz_C_4 <= 34'h0;
      core_pairCodeStage2_6_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_1_regNextWhen <= 2'b00;
      _zz_C_5 <= 34'h0;
      core_pairCodeStage2_10_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_1_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_6 <= 34'h0;
      core_pairCodeStage2_14_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_0_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_1_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_0_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_0_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_0_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_1_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_1_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_1_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_7 <= 34'h0;
      _zz_C_8 <= 34'h0;
      core_pairCodeStage2_4_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_3_regNextWhen <= 2'b00;
      _zz_C_9 <= 34'h0;
      core_pairCodeStage2_8_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_3_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_10 <= 34'h0;
      core_pairCodeStage2_12_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_2_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_3_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_2_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_3_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_11 <= 34'h0;
      _zz_C_12 <= 34'h0;
      core_pairCodeStage2_6_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_3_regNextWhen <= 2'b00;
      _zz_C_13 <= 34'h0;
      core_pairCodeStage2_10_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_3_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_14 <= 34'h0;
      core_pairCodeStage2_14_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_2_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_3_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_2_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_2_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_2_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_3_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_3_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_3_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_15 <= 34'h0;
      _zz_C_16 <= 34'h0;
      core_pairCodeStage2_4_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_5_regNextWhen <= 2'b00;
      _zz_C_17 <= 34'h0;
      core_pairCodeStage2_8_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_5_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_18 <= 34'h0;
      core_pairCodeStage2_12_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_4_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_5_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_4_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_5_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_19 <= 34'h0;
      _zz_C_20 <= 34'h0;
      core_pairCodeStage2_6_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_5_regNextWhen <= 2'b00;
      _zz_C_21 <= 34'h0;
      core_pairCodeStage2_10_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_5_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_22 <= 34'h0;
      core_pairCodeStage2_14_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_4_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_5_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_4_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_4_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_4_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_5_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_5_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_5_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_23 <= 34'h0;
      _zz_C_24 <= 34'h0;
      core_pairCodeStage2_4_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_7_regNextWhen <= 2'b00;
      _zz_C_25 <= 34'h0;
      core_pairCodeStage2_8_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_7_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_26 <= 34'h0;
      core_pairCodeStage2_12_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_6_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_7_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_6_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_7_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_27 <= 34'h0;
      _zz_C_28 <= 34'h0;
      core_pairCodeStage2_6_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_7_regNextWhen <= 2'b00;
      _zz_C_29 <= 34'h0;
      core_pairCodeStage2_10_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_7_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_30 <= 34'h0;
      core_pairCodeStage2_14_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_6_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_7_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_6_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_6_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_6_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_7_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_7_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_7_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_31 <= 34'h0;
      _zz_C_32 <= 34'h0;
      core_pairCodeStage2_4_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_9_regNextWhen <= 2'b00;
      _zz_C_33 <= 34'h0;
      core_pairCodeStage2_8_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_9_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_34 <= 34'h0;
      core_pairCodeStage2_12_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_8_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_9_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_8_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_9_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_35 <= 34'h0;
      _zz_C_36 <= 34'h0;
      core_pairCodeStage2_6_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_9_regNextWhen <= 2'b00;
      _zz_C_37 <= 34'h0;
      core_pairCodeStage2_10_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_9_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_38 <= 34'h0;
      core_pairCodeStage2_14_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_8_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_9_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_8_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_8_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_8_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_9_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_9_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_9_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_39 <= 34'h0;
      _zz_C_40 <= 34'h0;
      core_pairCodeStage2_4_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_11_regNextWhen <= 2'b00;
      _zz_C_41 <= 34'h0;
      core_pairCodeStage2_8_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_11_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_42 <= 34'h0;
      core_pairCodeStage2_12_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_10_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_11_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_10_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_11_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_43 <= 34'h0;
      _zz_C_44 <= 34'h0;
      core_pairCodeStage2_6_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_11_regNextWhen <= 2'b00;
      _zz_C_45 <= 34'h0;
      core_pairCodeStage2_10_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_11_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_46 <= 34'h0;
      core_pairCodeStage2_14_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_10_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_11_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_10_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_10_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_10_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_11_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_11_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_11_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_47 <= 34'h0;
      _zz_C_48 <= 34'h0;
      core_pairCodeStage2_4_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_13_regNextWhen <= 2'b00;
      _zz_C_49 <= 34'h0;
      core_pairCodeStage2_8_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_13_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_50 <= 34'h0;
      core_pairCodeStage2_12_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_12_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_13_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_12_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_13_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_51 <= 34'h0;
      _zz_C_52 <= 34'h0;
      core_pairCodeStage2_6_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_13_regNextWhen <= 2'b00;
      _zz_C_53 <= 34'h0;
      core_pairCodeStage2_10_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_13_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_54 <= 34'h0;
      core_pairCodeStage2_14_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_12_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_13_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_12_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_12_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_12_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_13_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_13_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_13_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_55 <= 34'h0;
      _zz_C_56 <= 34'h0;
      core_pairCodeStage2_4_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_4_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_5_15_regNextWhen <= 2'b00;
      _zz_C_57 <= 34'h0;
      core_pairCodeStage2_8_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_8_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_9_15_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_58 <= 34'h0;
      core_pairCodeStage2_12_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_14_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_12_15_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_14_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_13_15_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_59 <= 34'h0;
      _zz_C_60 <= 34'h0;
      core_pairCodeStage2_6_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_6_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_7_15_regNextWhen <= 2'b00;
      _zz_C_61 <= 34'h0;
      core_pairCodeStage2_10_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_10_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_11_15_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_62 <= 34'h0;
      core_pairCodeStage2_14_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_14_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_14_15_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_14_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_14_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_14_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_15_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_15_regNextWhen_regNextWhen <= 2'b00;
      core_pairCodeStage2_15_15_regNextWhen_regNextWhen_regNextWhen <= 2'b00;
      _zz_C_63 <= 34'h0;
      core_captured_0_0 <= 24'h0;
      core_captured_0_1 <= 24'h0;
      core_captured_1_0 <= 24'h0;
      core_captured_1_1 <= 24'h0;
      core_captured_2_0 <= 24'h0;
      core_captured_2_1 <= 24'h0;
      core_captured_3_0 <= 24'h0;
      core_captured_3_1 <= 24'h0;
      core_captured_4_0 <= 24'h0;
      core_captured_4_1 <= 24'h0;
      core_captured_5_0 <= 24'h0;
      core_captured_5_1 <= 24'h0;
      core_captured_6_0 <= 24'h0;
      core_captured_6_1 <= 24'h0;
      core_captured_7_0 <= 24'h0;
      core_captured_7_1 <= 24'h0;
      core_captured_8_0 <= 24'h0;
      core_captured_8_1 <= 24'h0;
      core_captured_9_0 <= 24'h0;
      core_captured_9_1 <= 24'h0;
      core_captured_10_0 <= 24'h0;
      core_captured_10_1 <= 24'h0;
      core_captured_11_0 <= 24'h0;
      core_captured_11_1 <= 24'h0;
      core_captured_12_0 <= 24'h0;
      core_captured_12_1 <= 24'h0;
      core_captured_13_0 <= 24'h0;
      core_captured_13_1 <= 24'h0;
      core_captured_14_0 <= 24'h0;
      core_captured_14_1 <= 24'h0;
      core_captured_15_0 <= 24'h0;
      core_captured_15_1 <= 24'h0;
      core_capNeg_0 <= 8'h0;
      core_capNeg_1 <= 8'h0;
      core_capNeg_2 <= 8'h0;
      core_capNeg_3 <= 8'h0;
      core_capNeg_4 <= 8'h0;
      core_capNeg_5 <= 8'h0;
      core_capNeg_6 <= 8'h0;
      core_capNeg_7 <= 8'h0;
      core_capNeg_8 <= 8'h0;
      core_capNeg_9 <= 8'h0;
      core_capNeg_10 <= 8'h0;
      core_capNeg_11 <= 8'h0;
      core_capNeg_12 <= 8'h0;
      core_capNeg_13 <= 8'h0;
      core_capNeg_14 <= 8'h0;
      core_capNeg_15 <= 8'h0;
      core_capValid <= 1'b0;
      core_outValidReg <= 1'b0;
      core_outData_0 <= 24'h0;
      core_outData_1 <= 24'h0;
      core_outData_2 <= 24'h0;
      core_outData_3 <= 24'h0;
      core_outData_4 <= 24'h0;
      core_outData_5 <= 24'h0;
      core_outData_6 <= 24'h0;
      core_outData_7 <= 24'h0;
      core_outData_8 <= 24'h0;
      core_outData_9 <= 24'h0;
      core_outData_10 <= 24'h0;
      core_outData_11 <= 24'h0;
      core_outData_12 <= 24'h0;
      core_outData_13 <= 24'h0;
      core_outData_14 <= 24'h0;
      core_outData_15 <= 24'h0;
    end else begin
      if(core_take) begin
        core_step <= (core_step + 3'b001);
      end
      if(ce) begin
        core_preAct <= (in_valid ? in_act : 512'h0);
        core_preW <= (in_valid ? in_weight : 512'h0);
      end
      if(ce) begin
        core_validD_1 <= in_valid;
      end
      if(ce) begin
        core_validD_2 <= core_validD_1;
      end
      if(ce) begin
        core_validD_3 <= core_validD_2;
      end
      if(ce) begin
        core_validD_4 <= core_validD_3;
      end
      if(ce) begin
        core_validD_5 <= core_validD_4;
      end
      if(ce) begin
        core_validD_6 <= core_validD_5;
      end
      if(ce) begin
        core_validD_7 <= core_validD_6;
      end
      if(ce) begin
        core_firstD_1 <= core_firstD_0;
      end
      if(ce) begin
        core_firstD_2 <= core_firstD_1;
      end
      if(ce) begin
        core_firstD_3 <= core_firstD_2;
      end
      if(ce) begin
        core_firstD_4 <= core_firstD_3;
      end
      if(ce) begin
        core_firstD_5 <= core_firstD_4;
      end
      if(ce) begin
        core_lastD_1 <= core_lastD_0;
      end
      if(ce) begin
        core_lastD_2 <= core_lastD_1;
      end
      if(ce) begin
        core_lastD_3 <= core_lastD_2;
      end
      if(ce) begin
        core_lastD_4 <= core_lastD_3;
      end
      if(ce) begin
        core_lastD_5 <= core_lastD_4;
      end
      if(ce) begin
        core_lastD_6 <= core_lastD_5;
      end
      if(ce) begin
        core_lastD_7 <= core_lastD_6;
      end
      if(ce) begin
        core_sPlusStage2_0 <= _zz_core_sPlusStage2_0;
      end
      if(ce) begin
        core_sPlusStage2_1 <= _zz_core_sPlusStage2_1;
      end
      if(ce) begin
        core_sPlusStage2_2 <= _zz_core_sPlusStage2_2;
      end
      if(ce) begin
        core_sPlusStage2_3 <= _zz_core_sPlusStage2_3;
      end
      if(ce) begin
        core_sPlusStage2_4 <= _zz_core_sPlusStage2_4;
      end
      if(ce) begin
        core_sPlusStage2_5 <= _zz_core_sPlusStage2_5;
      end
      if(ce) begin
        core_sPlusStage2_6 <= _zz_core_sPlusStage2_6;
      end
      if(ce) begin
        core_sPlusStage2_7 <= _zz_core_sPlusStage2_7;
      end
      if(ce) begin
        core_sPlusStage2_8 <= _zz_core_sPlusStage2_8;
      end
      if(ce) begin
        core_sPlusStage2_9 <= _zz_core_sPlusStage2_9;
      end
      if(ce) begin
        core_sPlusStage2_10 <= _zz_core_sPlusStage2_10;
      end
      if(ce) begin
        core_sPlusStage2_11 <= _zz_core_sPlusStage2_11;
      end
      if(ce) begin
        core_sPlusStage2_12 <= _zz_core_sPlusStage2_12;
      end
      if(ce) begin
        core_sPlusStage2_13 <= _zz_core_sPlusStage2_13;
      end
      if(ce) begin
        core_sPlusStage2_14 <= _zz_core_sPlusStage2_14;
      end
      if(ce) begin
        core_sPlusStage2_15 <= _zz_core_sPlusStage2_15;
      end
      if(ce) begin
        core_sMinusStage2_0 <= _zz_core_sMinusStage2_0;
      end
      if(ce) begin
        core_sMinusStage2_1 <= _zz_core_sMinusStage2_1;
      end
      if(ce) begin
        core_sMinusStage2_2 <= _zz_core_sMinusStage2_2;
      end
      if(ce) begin
        core_sMinusStage2_3 <= _zz_core_sMinusStage2_3;
      end
      if(ce) begin
        core_sMinusStage2_4 <= _zz_core_sMinusStage2_4;
      end
      if(ce) begin
        core_sMinusStage2_5 <= _zz_core_sMinusStage2_5;
      end
      if(ce) begin
        core_sMinusStage2_6 <= _zz_core_sMinusStage2_6;
      end
      if(ce) begin
        core_sMinusStage2_7 <= _zz_core_sMinusStage2_7;
      end
      if(ce) begin
        core_sMinusStage2_8 <= _zz_core_sMinusStage2_8;
      end
      if(ce) begin
        core_sMinusStage2_9 <= _zz_core_sMinusStage2_9;
      end
      if(ce) begin
        core_sMinusStage2_10 <= _zz_core_sMinusStage2_10;
      end
      if(ce) begin
        core_sMinusStage2_11 <= _zz_core_sMinusStage2_11;
      end
      if(ce) begin
        core_sMinusStage2_12 <= _zz_core_sMinusStage2_12;
      end
      if(ce) begin
        core_sMinusStage2_13 <= _zz_core_sMinusStage2_13;
      end
      if(ce) begin
        core_sMinusStage2_14 <= _zz_core_sMinusStage2_14;
      end
      if(ce) begin
        core_sMinusStage2_15 <= _zz_core_sMinusStage2_15;
      end
      if(ce) begin
        core_pairCodeStage2_0_0 <= {_zz_core_pairCodeStage2_0_0,(_zz_core_pairCodeStage2_0_0 ^ core_preW[16])};
      end
      if(ce) begin
        core_pairCodeStage2_0_1 <= {_zz_core_pairCodeStage2_0_1,(_zz_core_pairCodeStage2_0_1 ^ core_preW[17])};
      end
      if(ce) begin
        core_pairCodeStage2_0_2 <= {_zz_core_pairCodeStage2_0_2,(_zz_core_pairCodeStage2_0_2 ^ core_preW[18])};
      end
      if(ce) begin
        core_pairCodeStage2_0_3 <= {_zz_core_pairCodeStage2_0_3,(_zz_core_pairCodeStage2_0_3 ^ core_preW[19])};
      end
      if(ce) begin
        core_pairCodeStage2_0_4 <= {_zz_core_pairCodeStage2_0_4,(_zz_core_pairCodeStage2_0_4 ^ core_preW[20])};
      end
      if(ce) begin
        core_pairCodeStage2_0_5 <= {_zz_core_pairCodeStage2_0_5,(_zz_core_pairCodeStage2_0_5 ^ core_preW[21])};
      end
      if(ce) begin
        core_pairCodeStage2_0_6 <= {_zz_core_pairCodeStage2_0_6,(_zz_core_pairCodeStage2_0_6 ^ core_preW[22])};
      end
      if(ce) begin
        core_pairCodeStage2_0_7 <= {_zz_core_pairCodeStage2_0_7,(_zz_core_pairCodeStage2_0_7 ^ core_preW[23])};
      end
      if(ce) begin
        core_pairCodeStage2_0_8 <= {_zz_core_pairCodeStage2_0_8,(_zz_core_pairCodeStage2_0_8 ^ core_preW[24])};
      end
      if(ce) begin
        core_pairCodeStage2_0_9 <= {_zz_core_pairCodeStage2_0_9,(_zz_core_pairCodeStage2_0_9 ^ core_preW[25])};
      end
      if(ce) begin
        core_pairCodeStage2_0_10 <= {_zz_core_pairCodeStage2_0_10,(_zz_core_pairCodeStage2_0_10 ^ core_preW[26])};
      end
      if(ce) begin
        core_pairCodeStage2_0_11 <= {_zz_core_pairCodeStage2_0_11,(_zz_core_pairCodeStage2_0_11 ^ core_preW[27])};
      end
      if(ce) begin
        core_pairCodeStage2_0_12 <= {_zz_core_pairCodeStage2_0_12,(_zz_core_pairCodeStage2_0_12 ^ core_preW[28])};
      end
      if(ce) begin
        core_pairCodeStage2_0_13 <= {_zz_core_pairCodeStage2_0_13,(_zz_core_pairCodeStage2_0_13 ^ core_preW[29])};
      end
      if(ce) begin
        core_pairCodeStage2_0_14 <= {_zz_core_pairCodeStage2_0_14,(_zz_core_pairCodeStage2_0_14 ^ core_preW[30])};
      end
      if(ce) begin
        core_pairCodeStage2_0_15 <= {_zz_core_pairCodeStage2_0_15,(_zz_core_pairCodeStage2_0_15 ^ core_preW[31])};
      end
      if(ce) begin
        core_pairCodeStage2_1_0 <= {_zz_core_pairCodeStage2_1_0,(_zz_core_pairCodeStage2_1_0 ^ core_preW[48])};
      end
      if(ce) begin
        core_pairCodeStage2_1_1 <= {_zz_core_pairCodeStage2_1_1,(_zz_core_pairCodeStage2_1_1 ^ core_preW[49])};
      end
      if(ce) begin
        core_pairCodeStage2_1_2 <= {_zz_core_pairCodeStage2_1_2,(_zz_core_pairCodeStage2_1_2 ^ core_preW[50])};
      end
      if(ce) begin
        core_pairCodeStage2_1_3 <= {_zz_core_pairCodeStage2_1_3,(_zz_core_pairCodeStage2_1_3 ^ core_preW[51])};
      end
      if(ce) begin
        core_pairCodeStage2_1_4 <= {_zz_core_pairCodeStage2_1_4,(_zz_core_pairCodeStage2_1_4 ^ core_preW[52])};
      end
      if(ce) begin
        core_pairCodeStage2_1_5 <= {_zz_core_pairCodeStage2_1_5,(_zz_core_pairCodeStage2_1_5 ^ core_preW[53])};
      end
      if(ce) begin
        core_pairCodeStage2_1_6 <= {_zz_core_pairCodeStage2_1_6,(_zz_core_pairCodeStage2_1_6 ^ core_preW[54])};
      end
      if(ce) begin
        core_pairCodeStage2_1_7 <= {_zz_core_pairCodeStage2_1_7,(_zz_core_pairCodeStage2_1_7 ^ core_preW[55])};
      end
      if(ce) begin
        core_pairCodeStage2_1_8 <= {_zz_core_pairCodeStage2_1_8,(_zz_core_pairCodeStage2_1_8 ^ core_preW[56])};
      end
      if(ce) begin
        core_pairCodeStage2_1_9 <= {_zz_core_pairCodeStage2_1_9,(_zz_core_pairCodeStage2_1_9 ^ core_preW[57])};
      end
      if(ce) begin
        core_pairCodeStage2_1_10 <= {_zz_core_pairCodeStage2_1_10,(_zz_core_pairCodeStage2_1_10 ^ core_preW[58])};
      end
      if(ce) begin
        core_pairCodeStage2_1_11 <= {_zz_core_pairCodeStage2_1_11,(_zz_core_pairCodeStage2_1_11 ^ core_preW[59])};
      end
      if(ce) begin
        core_pairCodeStage2_1_12 <= {_zz_core_pairCodeStage2_1_12,(_zz_core_pairCodeStage2_1_12 ^ core_preW[60])};
      end
      if(ce) begin
        core_pairCodeStage2_1_13 <= {_zz_core_pairCodeStage2_1_13,(_zz_core_pairCodeStage2_1_13 ^ core_preW[61])};
      end
      if(ce) begin
        core_pairCodeStage2_1_14 <= {_zz_core_pairCodeStage2_1_14,(_zz_core_pairCodeStage2_1_14 ^ core_preW[62])};
      end
      if(ce) begin
        core_pairCodeStage2_1_15 <= {_zz_core_pairCodeStage2_1_15,(_zz_core_pairCodeStage2_1_15 ^ core_preW[63])};
      end
      if(ce) begin
        core_pairCodeStage2_2_0 <= {_zz_core_pairCodeStage2_2_0,(_zz_core_pairCodeStage2_2_0 ^ core_preW[80])};
      end
      if(ce) begin
        core_pairCodeStage2_2_1 <= {_zz_core_pairCodeStage2_2_1,(_zz_core_pairCodeStage2_2_1 ^ core_preW[81])};
      end
      if(ce) begin
        core_pairCodeStage2_2_2 <= {_zz_core_pairCodeStage2_2_2,(_zz_core_pairCodeStage2_2_2 ^ core_preW[82])};
      end
      if(ce) begin
        core_pairCodeStage2_2_3 <= {_zz_core_pairCodeStage2_2_3,(_zz_core_pairCodeStage2_2_3 ^ core_preW[83])};
      end
      if(ce) begin
        core_pairCodeStage2_2_4 <= {_zz_core_pairCodeStage2_2_4,(_zz_core_pairCodeStage2_2_4 ^ core_preW[84])};
      end
      if(ce) begin
        core_pairCodeStage2_2_5 <= {_zz_core_pairCodeStage2_2_5,(_zz_core_pairCodeStage2_2_5 ^ core_preW[85])};
      end
      if(ce) begin
        core_pairCodeStage2_2_6 <= {_zz_core_pairCodeStage2_2_6,(_zz_core_pairCodeStage2_2_6 ^ core_preW[86])};
      end
      if(ce) begin
        core_pairCodeStage2_2_7 <= {_zz_core_pairCodeStage2_2_7,(_zz_core_pairCodeStage2_2_7 ^ core_preW[87])};
      end
      if(ce) begin
        core_pairCodeStage2_2_8 <= {_zz_core_pairCodeStage2_2_8,(_zz_core_pairCodeStage2_2_8 ^ core_preW[88])};
      end
      if(ce) begin
        core_pairCodeStage2_2_9 <= {_zz_core_pairCodeStage2_2_9,(_zz_core_pairCodeStage2_2_9 ^ core_preW[89])};
      end
      if(ce) begin
        core_pairCodeStage2_2_10 <= {_zz_core_pairCodeStage2_2_10,(_zz_core_pairCodeStage2_2_10 ^ core_preW[90])};
      end
      if(ce) begin
        core_pairCodeStage2_2_11 <= {_zz_core_pairCodeStage2_2_11,(_zz_core_pairCodeStage2_2_11 ^ core_preW[91])};
      end
      if(ce) begin
        core_pairCodeStage2_2_12 <= {_zz_core_pairCodeStage2_2_12,(_zz_core_pairCodeStage2_2_12 ^ core_preW[92])};
      end
      if(ce) begin
        core_pairCodeStage2_2_13 <= {_zz_core_pairCodeStage2_2_13,(_zz_core_pairCodeStage2_2_13 ^ core_preW[93])};
      end
      if(ce) begin
        core_pairCodeStage2_2_14 <= {_zz_core_pairCodeStage2_2_14,(_zz_core_pairCodeStage2_2_14 ^ core_preW[94])};
      end
      if(ce) begin
        core_pairCodeStage2_2_15 <= {_zz_core_pairCodeStage2_2_15,(_zz_core_pairCodeStage2_2_15 ^ core_preW[95])};
      end
      if(ce) begin
        core_pairCodeStage2_3_0 <= {_zz_core_pairCodeStage2_3_0,(_zz_core_pairCodeStage2_3_0 ^ core_preW[112])};
      end
      if(ce) begin
        core_pairCodeStage2_3_1 <= {_zz_core_pairCodeStage2_3_1,(_zz_core_pairCodeStage2_3_1 ^ core_preW[113])};
      end
      if(ce) begin
        core_pairCodeStage2_3_2 <= {_zz_core_pairCodeStage2_3_2,(_zz_core_pairCodeStage2_3_2 ^ core_preW[114])};
      end
      if(ce) begin
        core_pairCodeStage2_3_3 <= {_zz_core_pairCodeStage2_3_3,(_zz_core_pairCodeStage2_3_3 ^ core_preW[115])};
      end
      if(ce) begin
        core_pairCodeStage2_3_4 <= {_zz_core_pairCodeStage2_3_4,(_zz_core_pairCodeStage2_3_4 ^ core_preW[116])};
      end
      if(ce) begin
        core_pairCodeStage2_3_5 <= {_zz_core_pairCodeStage2_3_5,(_zz_core_pairCodeStage2_3_5 ^ core_preW[117])};
      end
      if(ce) begin
        core_pairCodeStage2_3_6 <= {_zz_core_pairCodeStage2_3_6,(_zz_core_pairCodeStage2_3_6 ^ core_preW[118])};
      end
      if(ce) begin
        core_pairCodeStage2_3_7 <= {_zz_core_pairCodeStage2_3_7,(_zz_core_pairCodeStage2_3_7 ^ core_preW[119])};
      end
      if(ce) begin
        core_pairCodeStage2_3_8 <= {_zz_core_pairCodeStage2_3_8,(_zz_core_pairCodeStage2_3_8 ^ core_preW[120])};
      end
      if(ce) begin
        core_pairCodeStage2_3_9 <= {_zz_core_pairCodeStage2_3_9,(_zz_core_pairCodeStage2_3_9 ^ core_preW[121])};
      end
      if(ce) begin
        core_pairCodeStage2_3_10 <= {_zz_core_pairCodeStage2_3_10,(_zz_core_pairCodeStage2_3_10 ^ core_preW[122])};
      end
      if(ce) begin
        core_pairCodeStage2_3_11 <= {_zz_core_pairCodeStage2_3_11,(_zz_core_pairCodeStage2_3_11 ^ core_preW[123])};
      end
      if(ce) begin
        core_pairCodeStage2_3_12 <= {_zz_core_pairCodeStage2_3_12,(_zz_core_pairCodeStage2_3_12 ^ core_preW[124])};
      end
      if(ce) begin
        core_pairCodeStage2_3_13 <= {_zz_core_pairCodeStage2_3_13,(_zz_core_pairCodeStage2_3_13 ^ core_preW[125])};
      end
      if(ce) begin
        core_pairCodeStage2_3_14 <= {_zz_core_pairCodeStage2_3_14,(_zz_core_pairCodeStage2_3_14 ^ core_preW[126])};
      end
      if(ce) begin
        core_pairCodeStage2_3_15 <= {_zz_core_pairCodeStage2_3_15,(_zz_core_pairCodeStage2_3_15 ^ core_preW[127])};
      end
      if(ce) begin
        core_pairCodeStage2_4_0 <= {_zz_core_pairCodeStage2_4_0,(_zz_core_pairCodeStage2_4_0 ^ core_preW[144])};
      end
      if(ce) begin
        core_pairCodeStage2_4_1 <= {_zz_core_pairCodeStage2_4_1,(_zz_core_pairCodeStage2_4_1 ^ core_preW[145])};
      end
      if(ce) begin
        core_pairCodeStage2_4_2 <= {_zz_core_pairCodeStage2_4_2,(_zz_core_pairCodeStage2_4_2 ^ core_preW[146])};
      end
      if(ce) begin
        core_pairCodeStage2_4_3 <= {_zz_core_pairCodeStage2_4_3,(_zz_core_pairCodeStage2_4_3 ^ core_preW[147])};
      end
      if(ce) begin
        core_pairCodeStage2_4_4 <= {_zz_core_pairCodeStage2_4_4,(_zz_core_pairCodeStage2_4_4 ^ core_preW[148])};
      end
      if(ce) begin
        core_pairCodeStage2_4_5 <= {_zz_core_pairCodeStage2_4_5,(_zz_core_pairCodeStage2_4_5 ^ core_preW[149])};
      end
      if(ce) begin
        core_pairCodeStage2_4_6 <= {_zz_core_pairCodeStage2_4_6,(_zz_core_pairCodeStage2_4_6 ^ core_preW[150])};
      end
      if(ce) begin
        core_pairCodeStage2_4_7 <= {_zz_core_pairCodeStage2_4_7,(_zz_core_pairCodeStage2_4_7 ^ core_preW[151])};
      end
      if(ce) begin
        core_pairCodeStage2_4_8 <= {_zz_core_pairCodeStage2_4_8,(_zz_core_pairCodeStage2_4_8 ^ core_preW[152])};
      end
      if(ce) begin
        core_pairCodeStage2_4_9 <= {_zz_core_pairCodeStage2_4_9,(_zz_core_pairCodeStage2_4_9 ^ core_preW[153])};
      end
      if(ce) begin
        core_pairCodeStage2_4_10 <= {_zz_core_pairCodeStage2_4_10,(_zz_core_pairCodeStage2_4_10 ^ core_preW[154])};
      end
      if(ce) begin
        core_pairCodeStage2_4_11 <= {_zz_core_pairCodeStage2_4_11,(_zz_core_pairCodeStage2_4_11 ^ core_preW[155])};
      end
      if(ce) begin
        core_pairCodeStage2_4_12 <= {_zz_core_pairCodeStage2_4_12,(_zz_core_pairCodeStage2_4_12 ^ core_preW[156])};
      end
      if(ce) begin
        core_pairCodeStage2_4_13 <= {_zz_core_pairCodeStage2_4_13,(_zz_core_pairCodeStage2_4_13 ^ core_preW[157])};
      end
      if(ce) begin
        core_pairCodeStage2_4_14 <= {_zz_core_pairCodeStage2_4_14,(_zz_core_pairCodeStage2_4_14 ^ core_preW[158])};
      end
      if(ce) begin
        core_pairCodeStage2_4_15 <= {_zz_core_pairCodeStage2_4_15,(_zz_core_pairCodeStage2_4_15 ^ core_preW[159])};
      end
      if(ce) begin
        core_pairCodeStage2_5_0 <= {_zz_core_pairCodeStage2_5_0,(_zz_core_pairCodeStage2_5_0 ^ core_preW[176])};
      end
      if(ce) begin
        core_pairCodeStage2_5_1 <= {_zz_core_pairCodeStage2_5_1,(_zz_core_pairCodeStage2_5_1 ^ core_preW[177])};
      end
      if(ce) begin
        core_pairCodeStage2_5_2 <= {_zz_core_pairCodeStage2_5_2,(_zz_core_pairCodeStage2_5_2 ^ core_preW[178])};
      end
      if(ce) begin
        core_pairCodeStage2_5_3 <= {_zz_core_pairCodeStage2_5_3,(_zz_core_pairCodeStage2_5_3 ^ core_preW[179])};
      end
      if(ce) begin
        core_pairCodeStage2_5_4 <= {_zz_core_pairCodeStage2_5_4,(_zz_core_pairCodeStage2_5_4 ^ core_preW[180])};
      end
      if(ce) begin
        core_pairCodeStage2_5_5 <= {_zz_core_pairCodeStage2_5_5,(_zz_core_pairCodeStage2_5_5 ^ core_preW[181])};
      end
      if(ce) begin
        core_pairCodeStage2_5_6 <= {_zz_core_pairCodeStage2_5_6,(_zz_core_pairCodeStage2_5_6 ^ core_preW[182])};
      end
      if(ce) begin
        core_pairCodeStage2_5_7 <= {_zz_core_pairCodeStage2_5_7,(_zz_core_pairCodeStage2_5_7 ^ core_preW[183])};
      end
      if(ce) begin
        core_pairCodeStage2_5_8 <= {_zz_core_pairCodeStage2_5_8,(_zz_core_pairCodeStage2_5_8 ^ core_preW[184])};
      end
      if(ce) begin
        core_pairCodeStage2_5_9 <= {_zz_core_pairCodeStage2_5_9,(_zz_core_pairCodeStage2_5_9 ^ core_preW[185])};
      end
      if(ce) begin
        core_pairCodeStage2_5_10 <= {_zz_core_pairCodeStage2_5_10,(_zz_core_pairCodeStage2_5_10 ^ core_preW[186])};
      end
      if(ce) begin
        core_pairCodeStage2_5_11 <= {_zz_core_pairCodeStage2_5_11,(_zz_core_pairCodeStage2_5_11 ^ core_preW[187])};
      end
      if(ce) begin
        core_pairCodeStage2_5_12 <= {_zz_core_pairCodeStage2_5_12,(_zz_core_pairCodeStage2_5_12 ^ core_preW[188])};
      end
      if(ce) begin
        core_pairCodeStage2_5_13 <= {_zz_core_pairCodeStage2_5_13,(_zz_core_pairCodeStage2_5_13 ^ core_preW[189])};
      end
      if(ce) begin
        core_pairCodeStage2_5_14 <= {_zz_core_pairCodeStage2_5_14,(_zz_core_pairCodeStage2_5_14 ^ core_preW[190])};
      end
      if(ce) begin
        core_pairCodeStage2_5_15 <= {_zz_core_pairCodeStage2_5_15,(_zz_core_pairCodeStage2_5_15 ^ core_preW[191])};
      end
      if(ce) begin
        core_pairCodeStage2_6_0 <= {_zz_core_pairCodeStage2_6_0,(_zz_core_pairCodeStage2_6_0 ^ core_preW[208])};
      end
      if(ce) begin
        core_pairCodeStage2_6_1 <= {_zz_core_pairCodeStage2_6_1,(_zz_core_pairCodeStage2_6_1 ^ core_preW[209])};
      end
      if(ce) begin
        core_pairCodeStage2_6_2 <= {_zz_core_pairCodeStage2_6_2,(_zz_core_pairCodeStage2_6_2 ^ core_preW[210])};
      end
      if(ce) begin
        core_pairCodeStage2_6_3 <= {_zz_core_pairCodeStage2_6_3,(_zz_core_pairCodeStage2_6_3 ^ core_preW[211])};
      end
      if(ce) begin
        core_pairCodeStage2_6_4 <= {_zz_core_pairCodeStage2_6_4,(_zz_core_pairCodeStage2_6_4 ^ core_preW[212])};
      end
      if(ce) begin
        core_pairCodeStage2_6_5 <= {_zz_core_pairCodeStage2_6_5,(_zz_core_pairCodeStage2_6_5 ^ core_preW[213])};
      end
      if(ce) begin
        core_pairCodeStage2_6_6 <= {_zz_core_pairCodeStage2_6_6,(_zz_core_pairCodeStage2_6_6 ^ core_preW[214])};
      end
      if(ce) begin
        core_pairCodeStage2_6_7 <= {_zz_core_pairCodeStage2_6_7,(_zz_core_pairCodeStage2_6_7 ^ core_preW[215])};
      end
      if(ce) begin
        core_pairCodeStage2_6_8 <= {_zz_core_pairCodeStage2_6_8,(_zz_core_pairCodeStage2_6_8 ^ core_preW[216])};
      end
      if(ce) begin
        core_pairCodeStage2_6_9 <= {_zz_core_pairCodeStage2_6_9,(_zz_core_pairCodeStage2_6_9 ^ core_preW[217])};
      end
      if(ce) begin
        core_pairCodeStage2_6_10 <= {_zz_core_pairCodeStage2_6_10,(_zz_core_pairCodeStage2_6_10 ^ core_preW[218])};
      end
      if(ce) begin
        core_pairCodeStage2_6_11 <= {_zz_core_pairCodeStage2_6_11,(_zz_core_pairCodeStage2_6_11 ^ core_preW[219])};
      end
      if(ce) begin
        core_pairCodeStage2_6_12 <= {_zz_core_pairCodeStage2_6_12,(_zz_core_pairCodeStage2_6_12 ^ core_preW[220])};
      end
      if(ce) begin
        core_pairCodeStage2_6_13 <= {_zz_core_pairCodeStage2_6_13,(_zz_core_pairCodeStage2_6_13 ^ core_preW[221])};
      end
      if(ce) begin
        core_pairCodeStage2_6_14 <= {_zz_core_pairCodeStage2_6_14,(_zz_core_pairCodeStage2_6_14 ^ core_preW[222])};
      end
      if(ce) begin
        core_pairCodeStage2_6_15 <= {_zz_core_pairCodeStage2_6_15,(_zz_core_pairCodeStage2_6_15 ^ core_preW[223])};
      end
      if(ce) begin
        core_pairCodeStage2_7_0 <= {_zz_core_pairCodeStage2_7_0,(_zz_core_pairCodeStage2_7_0 ^ core_preW[240])};
      end
      if(ce) begin
        core_pairCodeStage2_7_1 <= {_zz_core_pairCodeStage2_7_1,(_zz_core_pairCodeStage2_7_1 ^ core_preW[241])};
      end
      if(ce) begin
        core_pairCodeStage2_7_2 <= {_zz_core_pairCodeStage2_7_2,(_zz_core_pairCodeStage2_7_2 ^ core_preW[242])};
      end
      if(ce) begin
        core_pairCodeStage2_7_3 <= {_zz_core_pairCodeStage2_7_3,(_zz_core_pairCodeStage2_7_3 ^ core_preW[243])};
      end
      if(ce) begin
        core_pairCodeStage2_7_4 <= {_zz_core_pairCodeStage2_7_4,(_zz_core_pairCodeStage2_7_4 ^ core_preW[244])};
      end
      if(ce) begin
        core_pairCodeStage2_7_5 <= {_zz_core_pairCodeStage2_7_5,(_zz_core_pairCodeStage2_7_5 ^ core_preW[245])};
      end
      if(ce) begin
        core_pairCodeStage2_7_6 <= {_zz_core_pairCodeStage2_7_6,(_zz_core_pairCodeStage2_7_6 ^ core_preW[246])};
      end
      if(ce) begin
        core_pairCodeStage2_7_7 <= {_zz_core_pairCodeStage2_7_7,(_zz_core_pairCodeStage2_7_7 ^ core_preW[247])};
      end
      if(ce) begin
        core_pairCodeStage2_7_8 <= {_zz_core_pairCodeStage2_7_8,(_zz_core_pairCodeStage2_7_8 ^ core_preW[248])};
      end
      if(ce) begin
        core_pairCodeStage2_7_9 <= {_zz_core_pairCodeStage2_7_9,(_zz_core_pairCodeStage2_7_9 ^ core_preW[249])};
      end
      if(ce) begin
        core_pairCodeStage2_7_10 <= {_zz_core_pairCodeStage2_7_10,(_zz_core_pairCodeStage2_7_10 ^ core_preW[250])};
      end
      if(ce) begin
        core_pairCodeStage2_7_11 <= {_zz_core_pairCodeStage2_7_11,(_zz_core_pairCodeStage2_7_11 ^ core_preW[251])};
      end
      if(ce) begin
        core_pairCodeStage2_7_12 <= {_zz_core_pairCodeStage2_7_12,(_zz_core_pairCodeStage2_7_12 ^ core_preW[252])};
      end
      if(ce) begin
        core_pairCodeStage2_7_13 <= {_zz_core_pairCodeStage2_7_13,(_zz_core_pairCodeStage2_7_13 ^ core_preW[253])};
      end
      if(ce) begin
        core_pairCodeStage2_7_14 <= {_zz_core_pairCodeStage2_7_14,(_zz_core_pairCodeStage2_7_14 ^ core_preW[254])};
      end
      if(ce) begin
        core_pairCodeStage2_7_15 <= {_zz_core_pairCodeStage2_7_15,(_zz_core_pairCodeStage2_7_15 ^ core_preW[255])};
      end
      if(ce) begin
        core_pairCodeStage2_8_0 <= {_zz_core_pairCodeStage2_8_0,(_zz_core_pairCodeStage2_8_0 ^ core_preW[272])};
      end
      if(ce) begin
        core_pairCodeStage2_8_1 <= {_zz_core_pairCodeStage2_8_1,(_zz_core_pairCodeStage2_8_1 ^ core_preW[273])};
      end
      if(ce) begin
        core_pairCodeStage2_8_2 <= {_zz_core_pairCodeStage2_8_2,(_zz_core_pairCodeStage2_8_2 ^ core_preW[274])};
      end
      if(ce) begin
        core_pairCodeStage2_8_3 <= {_zz_core_pairCodeStage2_8_3,(_zz_core_pairCodeStage2_8_3 ^ core_preW[275])};
      end
      if(ce) begin
        core_pairCodeStage2_8_4 <= {_zz_core_pairCodeStage2_8_4,(_zz_core_pairCodeStage2_8_4 ^ core_preW[276])};
      end
      if(ce) begin
        core_pairCodeStage2_8_5 <= {_zz_core_pairCodeStage2_8_5,(_zz_core_pairCodeStage2_8_5 ^ core_preW[277])};
      end
      if(ce) begin
        core_pairCodeStage2_8_6 <= {_zz_core_pairCodeStage2_8_6,(_zz_core_pairCodeStage2_8_6 ^ core_preW[278])};
      end
      if(ce) begin
        core_pairCodeStage2_8_7 <= {_zz_core_pairCodeStage2_8_7,(_zz_core_pairCodeStage2_8_7 ^ core_preW[279])};
      end
      if(ce) begin
        core_pairCodeStage2_8_8 <= {_zz_core_pairCodeStage2_8_8,(_zz_core_pairCodeStage2_8_8 ^ core_preW[280])};
      end
      if(ce) begin
        core_pairCodeStage2_8_9 <= {_zz_core_pairCodeStage2_8_9,(_zz_core_pairCodeStage2_8_9 ^ core_preW[281])};
      end
      if(ce) begin
        core_pairCodeStage2_8_10 <= {_zz_core_pairCodeStage2_8_10,(_zz_core_pairCodeStage2_8_10 ^ core_preW[282])};
      end
      if(ce) begin
        core_pairCodeStage2_8_11 <= {_zz_core_pairCodeStage2_8_11,(_zz_core_pairCodeStage2_8_11 ^ core_preW[283])};
      end
      if(ce) begin
        core_pairCodeStage2_8_12 <= {_zz_core_pairCodeStage2_8_12,(_zz_core_pairCodeStage2_8_12 ^ core_preW[284])};
      end
      if(ce) begin
        core_pairCodeStage2_8_13 <= {_zz_core_pairCodeStage2_8_13,(_zz_core_pairCodeStage2_8_13 ^ core_preW[285])};
      end
      if(ce) begin
        core_pairCodeStage2_8_14 <= {_zz_core_pairCodeStage2_8_14,(_zz_core_pairCodeStage2_8_14 ^ core_preW[286])};
      end
      if(ce) begin
        core_pairCodeStage2_8_15 <= {_zz_core_pairCodeStage2_8_15,(_zz_core_pairCodeStage2_8_15 ^ core_preW[287])};
      end
      if(ce) begin
        core_pairCodeStage2_9_0 <= {_zz_core_pairCodeStage2_9_0,(_zz_core_pairCodeStage2_9_0 ^ core_preW[304])};
      end
      if(ce) begin
        core_pairCodeStage2_9_1 <= {_zz_core_pairCodeStage2_9_1,(_zz_core_pairCodeStage2_9_1 ^ core_preW[305])};
      end
      if(ce) begin
        core_pairCodeStage2_9_2 <= {_zz_core_pairCodeStage2_9_2,(_zz_core_pairCodeStage2_9_2 ^ core_preW[306])};
      end
      if(ce) begin
        core_pairCodeStage2_9_3 <= {_zz_core_pairCodeStage2_9_3,(_zz_core_pairCodeStage2_9_3 ^ core_preW[307])};
      end
      if(ce) begin
        core_pairCodeStage2_9_4 <= {_zz_core_pairCodeStage2_9_4,(_zz_core_pairCodeStage2_9_4 ^ core_preW[308])};
      end
      if(ce) begin
        core_pairCodeStage2_9_5 <= {_zz_core_pairCodeStage2_9_5,(_zz_core_pairCodeStage2_9_5 ^ core_preW[309])};
      end
      if(ce) begin
        core_pairCodeStage2_9_6 <= {_zz_core_pairCodeStage2_9_6,(_zz_core_pairCodeStage2_9_6 ^ core_preW[310])};
      end
      if(ce) begin
        core_pairCodeStage2_9_7 <= {_zz_core_pairCodeStage2_9_7,(_zz_core_pairCodeStage2_9_7 ^ core_preW[311])};
      end
      if(ce) begin
        core_pairCodeStage2_9_8 <= {_zz_core_pairCodeStage2_9_8,(_zz_core_pairCodeStage2_9_8 ^ core_preW[312])};
      end
      if(ce) begin
        core_pairCodeStage2_9_9 <= {_zz_core_pairCodeStage2_9_9,(_zz_core_pairCodeStage2_9_9 ^ core_preW[313])};
      end
      if(ce) begin
        core_pairCodeStage2_9_10 <= {_zz_core_pairCodeStage2_9_10,(_zz_core_pairCodeStage2_9_10 ^ core_preW[314])};
      end
      if(ce) begin
        core_pairCodeStage2_9_11 <= {_zz_core_pairCodeStage2_9_11,(_zz_core_pairCodeStage2_9_11 ^ core_preW[315])};
      end
      if(ce) begin
        core_pairCodeStage2_9_12 <= {_zz_core_pairCodeStage2_9_12,(_zz_core_pairCodeStage2_9_12 ^ core_preW[316])};
      end
      if(ce) begin
        core_pairCodeStage2_9_13 <= {_zz_core_pairCodeStage2_9_13,(_zz_core_pairCodeStage2_9_13 ^ core_preW[317])};
      end
      if(ce) begin
        core_pairCodeStage2_9_14 <= {_zz_core_pairCodeStage2_9_14,(_zz_core_pairCodeStage2_9_14 ^ core_preW[318])};
      end
      if(ce) begin
        core_pairCodeStage2_9_15 <= {_zz_core_pairCodeStage2_9_15,(_zz_core_pairCodeStage2_9_15 ^ core_preW[319])};
      end
      if(ce) begin
        core_pairCodeStage2_10_0 <= {_zz_core_pairCodeStage2_10_0,(_zz_core_pairCodeStage2_10_0 ^ core_preW[336])};
      end
      if(ce) begin
        core_pairCodeStage2_10_1 <= {_zz_core_pairCodeStage2_10_1,(_zz_core_pairCodeStage2_10_1 ^ core_preW[337])};
      end
      if(ce) begin
        core_pairCodeStage2_10_2 <= {_zz_core_pairCodeStage2_10_2,(_zz_core_pairCodeStage2_10_2 ^ core_preW[338])};
      end
      if(ce) begin
        core_pairCodeStage2_10_3 <= {_zz_core_pairCodeStage2_10_3,(_zz_core_pairCodeStage2_10_3 ^ core_preW[339])};
      end
      if(ce) begin
        core_pairCodeStage2_10_4 <= {_zz_core_pairCodeStage2_10_4,(_zz_core_pairCodeStage2_10_4 ^ core_preW[340])};
      end
      if(ce) begin
        core_pairCodeStage2_10_5 <= {_zz_core_pairCodeStage2_10_5,(_zz_core_pairCodeStage2_10_5 ^ core_preW[341])};
      end
      if(ce) begin
        core_pairCodeStage2_10_6 <= {_zz_core_pairCodeStage2_10_6,(_zz_core_pairCodeStage2_10_6 ^ core_preW[342])};
      end
      if(ce) begin
        core_pairCodeStage2_10_7 <= {_zz_core_pairCodeStage2_10_7,(_zz_core_pairCodeStage2_10_7 ^ core_preW[343])};
      end
      if(ce) begin
        core_pairCodeStage2_10_8 <= {_zz_core_pairCodeStage2_10_8,(_zz_core_pairCodeStage2_10_8 ^ core_preW[344])};
      end
      if(ce) begin
        core_pairCodeStage2_10_9 <= {_zz_core_pairCodeStage2_10_9,(_zz_core_pairCodeStage2_10_9 ^ core_preW[345])};
      end
      if(ce) begin
        core_pairCodeStage2_10_10 <= {_zz_core_pairCodeStage2_10_10,(_zz_core_pairCodeStage2_10_10 ^ core_preW[346])};
      end
      if(ce) begin
        core_pairCodeStage2_10_11 <= {_zz_core_pairCodeStage2_10_11,(_zz_core_pairCodeStage2_10_11 ^ core_preW[347])};
      end
      if(ce) begin
        core_pairCodeStage2_10_12 <= {_zz_core_pairCodeStage2_10_12,(_zz_core_pairCodeStage2_10_12 ^ core_preW[348])};
      end
      if(ce) begin
        core_pairCodeStage2_10_13 <= {_zz_core_pairCodeStage2_10_13,(_zz_core_pairCodeStage2_10_13 ^ core_preW[349])};
      end
      if(ce) begin
        core_pairCodeStage2_10_14 <= {_zz_core_pairCodeStage2_10_14,(_zz_core_pairCodeStage2_10_14 ^ core_preW[350])};
      end
      if(ce) begin
        core_pairCodeStage2_10_15 <= {_zz_core_pairCodeStage2_10_15,(_zz_core_pairCodeStage2_10_15 ^ core_preW[351])};
      end
      if(ce) begin
        core_pairCodeStage2_11_0 <= {_zz_core_pairCodeStage2_11_0,(_zz_core_pairCodeStage2_11_0 ^ core_preW[368])};
      end
      if(ce) begin
        core_pairCodeStage2_11_1 <= {_zz_core_pairCodeStage2_11_1,(_zz_core_pairCodeStage2_11_1 ^ core_preW[369])};
      end
      if(ce) begin
        core_pairCodeStage2_11_2 <= {_zz_core_pairCodeStage2_11_2,(_zz_core_pairCodeStage2_11_2 ^ core_preW[370])};
      end
      if(ce) begin
        core_pairCodeStage2_11_3 <= {_zz_core_pairCodeStage2_11_3,(_zz_core_pairCodeStage2_11_3 ^ core_preW[371])};
      end
      if(ce) begin
        core_pairCodeStage2_11_4 <= {_zz_core_pairCodeStage2_11_4,(_zz_core_pairCodeStage2_11_4 ^ core_preW[372])};
      end
      if(ce) begin
        core_pairCodeStage2_11_5 <= {_zz_core_pairCodeStage2_11_5,(_zz_core_pairCodeStage2_11_5 ^ core_preW[373])};
      end
      if(ce) begin
        core_pairCodeStage2_11_6 <= {_zz_core_pairCodeStage2_11_6,(_zz_core_pairCodeStage2_11_6 ^ core_preW[374])};
      end
      if(ce) begin
        core_pairCodeStage2_11_7 <= {_zz_core_pairCodeStage2_11_7,(_zz_core_pairCodeStage2_11_7 ^ core_preW[375])};
      end
      if(ce) begin
        core_pairCodeStage2_11_8 <= {_zz_core_pairCodeStage2_11_8,(_zz_core_pairCodeStage2_11_8 ^ core_preW[376])};
      end
      if(ce) begin
        core_pairCodeStage2_11_9 <= {_zz_core_pairCodeStage2_11_9,(_zz_core_pairCodeStage2_11_9 ^ core_preW[377])};
      end
      if(ce) begin
        core_pairCodeStage2_11_10 <= {_zz_core_pairCodeStage2_11_10,(_zz_core_pairCodeStage2_11_10 ^ core_preW[378])};
      end
      if(ce) begin
        core_pairCodeStage2_11_11 <= {_zz_core_pairCodeStage2_11_11,(_zz_core_pairCodeStage2_11_11 ^ core_preW[379])};
      end
      if(ce) begin
        core_pairCodeStage2_11_12 <= {_zz_core_pairCodeStage2_11_12,(_zz_core_pairCodeStage2_11_12 ^ core_preW[380])};
      end
      if(ce) begin
        core_pairCodeStage2_11_13 <= {_zz_core_pairCodeStage2_11_13,(_zz_core_pairCodeStage2_11_13 ^ core_preW[381])};
      end
      if(ce) begin
        core_pairCodeStage2_11_14 <= {_zz_core_pairCodeStage2_11_14,(_zz_core_pairCodeStage2_11_14 ^ core_preW[382])};
      end
      if(ce) begin
        core_pairCodeStage2_11_15 <= {_zz_core_pairCodeStage2_11_15,(_zz_core_pairCodeStage2_11_15 ^ core_preW[383])};
      end
      if(ce) begin
        core_pairCodeStage2_12_0 <= {_zz_core_pairCodeStage2_12_0,(_zz_core_pairCodeStage2_12_0 ^ core_preW[400])};
      end
      if(ce) begin
        core_pairCodeStage2_12_1 <= {_zz_core_pairCodeStage2_12_1,(_zz_core_pairCodeStage2_12_1 ^ core_preW[401])};
      end
      if(ce) begin
        core_pairCodeStage2_12_2 <= {_zz_core_pairCodeStage2_12_2,(_zz_core_pairCodeStage2_12_2 ^ core_preW[402])};
      end
      if(ce) begin
        core_pairCodeStage2_12_3 <= {_zz_core_pairCodeStage2_12_3,(_zz_core_pairCodeStage2_12_3 ^ core_preW[403])};
      end
      if(ce) begin
        core_pairCodeStage2_12_4 <= {_zz_core_pairCodeStage2_12_4,(_zz_core_pairCodeStage2_12_4 ^ core_preW[404])};
      end
      if(ce) begin
        core_pairCodeStage2_12_5 <= {_zz_core_pairCodeStage2_12_5,(_zz_core_pairCodeStage2_12_5 ^ core_preW[405])};
      end
      if(ce) begin
        core_pairCodeStage2_12_6 <= {_zz_core_pairCodeStage2_12_6,(_zz_core_pairCodeStage2_12_6 ^ core_preW[406])};
      end
      if(ce) begin
        core_pairCodeStage2_12_7 <= {_zz_core_pairCodeStage2_12_7,(_zz_core_pairCodeStage2_12_7 ^ core_preW[407])};
      end
      if(ce) begin
        core_pairCodeStage2_12_8 <= {_zz_core_pairCodeStage2_12_8,(_zz_core_pairCodeStage2_12_8 ^ core_preW[408])};
      end
      if(ce) begin
        core_pairCodeStage2_12_9 <= {_zz_core_pairCodeStage2_12_9,(_zz_core_pairCodeStage2_12_9 ^ core_preW[409])};
      end
      if(ce) begin
        core_pairCodeStage2_12_10 <= {_zz_core_pairCodeStage2_12_10,(_zz_core_pairCodeStage2_12_10 ^ core_preW[410])};
      end
      if(ce) begin
        core_pairCodeStage2_12_11 <= {_zz_core_pairCodeStage2_12_11,(_zz_core_pairCodeStage2_12_11 ^ core_preW[411])};
      end
      if(ce) begin
        core_pairCodeStage2_12_12 <= {_zz_core_pairCodeStage2_12_12,(_zz_core_pairCodeStage2_12_12 ^ core_preW[412])};
      end
      if(ce) begin
        core_pairCodeStage2_12_13 <= {_zz_core_pairCodeStage2_12_13,(_zz_core_pairCodeStage2_12_13 ^ core_preW[413])};
      end
      if(ce) begin
        core_pairCodeStage2_12_14 <= {_zz_core_pairCodeStage2_12_14,(_zz_core_pairCodeStage2_12_14 ^ core_preW[414])};
      end
      if(ce) begin
        core_pairCodeStage2_12_15 <= {_zz_core_pairCodeStage2_12_15,(_zz_core_pairCodeStage2_12_15 ^ core_preW[415])};
      end
      if(ce) begin
        core_pairCodeStage2_13_0 <= {_zz_core_pairCodeStage2_13_0,(_zz_core_pairCodeStage2_13_0 ^ core_preW[432])};
      end
      if(ce) begin
        core_pairCodeStage2_13_1 <= {_zz_core_pairCodeStage2_13_1,(_zz_core_pairCodeStage2_13_1 ^ core_preW[433])};
      end
      if(ce) begin
        core_pairCodeStage2_13_2 <= {_zz_core_pairCodeStage2_13_2,(_zz_core_pairCodeStage2_13_2 ^ core_preW[434])};
      end
      if(ce) begin
        core_pairCodeStage2_13_3 <= {_zz_core_pairCodeStage2_13_3,(_zz_core_pairCodeStage2_13_3 ^ core_preW[435])};
      end
      if(ce) begin
        core_pairCodeStage2_13_4 <= {_zz_core_pairCodeStage2_13_4,(_zz_core_pairCodeStage2_13_4 ^ core_preW[436])};
      end
      if(ce) begin
        core_pairCodeStage2_13_5 <= {_zz_core_pairCodeStage2_13_5,(_zz_core_pairCodeStage2_13_5 ^ core_preW[437])};
      end
      if(ce) begin
        core_pairCodeStage2_13_6 <= {_zz_core_pairCodeStage2_13_6,(_zz_core_pairCodeStage2_13_6 ^ core_preW[438])};
      end
      if(ce) begin
        core_pairCodeStage2_13_7 <= {_zz_core_pairCodeStage2_13_7,(_zz_core_pairCodeStage2_13_7 ^ core_preW[439])};
      end
      if(ce) begin
        core_pairCodeStage2_13_8 <= {_zz_core_pairCodeStage2_13_8,(_zz_core_pairCodeStage2_13_8 ^ core_preW[440])};
      end
      if(ce) begin
        core_pairCodeStage2_13_9 <= {_zz_core_pairCodeStage2_13_9,(_zz_core_pairCodeStage2_13_9 ^ core_preW[441])};
      end
      if(ce) begin
        core_pairCodeStage2_13_10 <= {_zz_core_pairCodeStage2_13_10,(_zz_core_pairCodeStage2_13_10 ^ core_preW[442])};
      end
      if(ce) begin
        core_pairCodeStage2_13_11 <= {_zz_core_pairCodeStage2_13_11,(_zz_core_pairCodeStage2_13_11 ^ core_preW[443])};
      end
      if(ce) begin
        core_pairCodeStage2_13_12 <= {_zz_core_pairCodeStage2_13_12,(_zz_core_pairCodeStage2_13_12 ^ core_preW[444])};
      end
      if(ce) begin
        core_pairCodeStage2_13_13 <= {_zz_core_pairCodeStage2_13_13,(_zz_core_pairCodeStage2_13_13 ^ core_preW[445])};
      end
      if(ce) begin
        core_pairCodeStage2_13_14 <= {_zz_core_pairCodeStage2_13_14,(_zz_core_pairCodeStage2_13_14 ^ core_preW[446])};
      end
      if(ce) begin
        core_pairCodeStage2_13_15 <= {_zz_core_pairCodeStage2_13_15,(_zz_core_pairCodeStage2_13_15 ^ core_preW[447])};
      end
      if(ce) begin
        core_pairCodeStage2_14_0 <= {_zz_core_pairCodeStage2_14_0,(_zz_core_pairCodeStage2_14_0 ^ core_preW[464])};
      end
      if(ce) begin
        core_pairCodeStage2_14_1 <= {_zz_core_pairCodeStage2_14_1,(_zz_core_pairCodeStage2_14_1 ^ core_preW[465])};
      end
      if(ce) begin
        core_pairCodeStage2_14_2 <= {_zz_core_pairCodeStage2_14_2,(_zz_core_pairCodeStage2_14_2 ^ core_preW[466])};
      end
      if(ce) begin
        core_pairCodeStage2_14_3 <= {_zz_core_pairCodeStage2_14_3,(_zz_core_pairCodeStage2_14_3 ^ core_preW[467])};
      end
      if(ce) begin
        core_pairCodeStage2_14_4 <= {_zz_core_pairCodeStage2_14_4,(_zz_core_pairCodeStage2_14_4 ^ core_preW[468])};
      end
      if(ce) begin
        core_pairCodeStage2_14_5 <= {_zz_core_pairCodeStage2_14_5,(_zz_core_pairCodeStage2_14_5 ^ core_preW[469])};
      end
      if(ce) begin
        core_pairCodeStage2_14_6 <= {_zz_core_pairCodeStage2_14_6,(_zz_core_pairCodeStage2_14_6 ^ core_preW[470])};
      end
      if(ce) begin
        core_pairCodeStage2_14_7 <= {_zz_core_pairCodeStage2_14_7,(_zz_core_pairCodeStage2_14_7 ^ core_preW[471])};
      end
      if(ce) begin
        core_pairCodeStage2_14_8 <= {_zz_core_pairCodeStage2_14_8,(_zz_core_pairCodeStage2_14_8 ^ core_preW[472])};
      end
      if(ce) begin
        core_pairCodeStage2_14_9 <= {_zz_core_pairCodeStage2_14_9,(_zz_core_pairCodeStage2_14_9 ^ core_preW[473])};
      end
      if(ce) begin
        core_pairCodeStage2_14_10 <= {_zz_core_pairCodeStage2_14_10,(_zz_core_pairCodeStage2_14_10 ^ core_preW[474])};
      end
      if(ce) begin
        core_pairCodeStage2_14_11 <= {_zz_core_pairCodeStage2_14_11,(_zz_core_pairCodeStage2_14_11 ^ core_preW[475])};
      end
      if(ce) begin
        core_pairCodeStage2_14_12 <= {_zz_core_pairCodeStage2_14_12,(_zz_core_pairCodeStage2_14_12 ^ core_preW[476])};
      end
      if(ce) begin
        core_pairCodeStage2_14_13 <= {_zz_core_pairCodeStage2_14_13,(_zz_core_pairCodeStage2_14_13 ^ core_preW[477])};
      end
      if(ce) begin
        core_pairCodeStage2_14_14 <= {_zz_core_pairCodeStage2_14_14,(_zz_core_pairCodeStage2_14_14 ^ core_preW[478])};
      end
      if(ce) begin
        core_pairCodeStage2_14_15 <= {_zz_core_pairCodeStage2_14_15,(_zz_core_pairCodeStage2_14_15 ^ core_preW[479])};
      end
      if(ce) begin
        core_pairCodeStage2_15_0 <= {_zz_core_pairCodeStage2_15_0,(_zz_core_pairCodeStage2_15_0 ^ core_preW[496])};
      end
      if(ce) begin
        core_pairCodeStage2_15_1 <= {_zz_core_pairCodeStage2_15_1,(_zz_core_pairCodeStage2_15_1 ^ core_preW[497])};
      end
      if(ce) begin
        core_pairCodeStage2_15_2 <= {_zz_core_pairCodeStage2_15_2,(_zz_core_pairCodeStage2_15_2 ^ core_preW[498])};
      end
      if(ce) begin
        core_pairCodeStage2_15_3 <= {_zz_core_pairCodeStage2_15_3,(_zz_core_pairCodeStage2_15_3 ^ core_preW[499])};
      end
      if(ce) begin
        core_pairCodeStage2_15_4 <= {_zz_core_pairCodeStage2_15_4,(_zz_core_pairCodeStage2_15_4 ^ core_preW[500])};
      end
      if(ce) begin
        core_pairCodeStage2_15_5 <= {_zz_core_pairCodeStage2_15_5,(_zz_core_pairCodeStage2_15_5 ^ core_preW[501])};
      end
      if(ce) begin
        core_pairCodeStage2_15_6 <= {_zz_core_pairCodeStage2_15_6,(_zz_core_pairCodeStage2_15_6 ^ core_preW[502])};
      end
      if(ce) begin
        core_pairCodeStage2_15_7 <= {_zz_core_pairCodeStage2_15_7,(_zz_core_pairCodeStage2_15_7 ^ core_preW[503])};
      end
      if(ce) begin
        core_pairCodeStage2_15_8 <= {_zz_core_pairCodeStage2_15_8,(_zz_core_pairCodeStage2_15_8 ^ core_preW[504])};
      end
      if(ce) begin
        core_pairCodeStage2_15_9 <= {_zz_core_pairCodeStage2_15_9,(_zz_core_pairCodeStage2_15_9 ^ core_preW[505])};
      end
      if(ce) begin
        core_pairCodeStage2_15_10 <= {_zz_core_pairCodeStage2_15_10,(_zz_core_pairCodeStage2_15_10 ^ core_preW[506])};
      end
      if(ce) begin
        core_pairCodeStage2_15_11 <= {_zz_core_pairCodeStage2_15_11,(_zz_core_pairCodeStage2_15_11 ^ core_preW[507])};
      end
      if(ce) begin
        core_pairCodeStage2_15_12 <= {_zz_core_pairCodeStage2_15_12,(_zz_core_pairCodeStage2_15_12 ^ core_preW[508])};
      end
      if(ce) begin
        core_pairCodeStage2_15_13 <= {_zz_core_pairCodeStage2_15_13,(_zz_core_pairCodeStage2_15_13 ^ core_preW[509])};
      end
      if(ce) begin
        core_pairCodeStage2_15_14 <= {_zz_core_pairCodeStage2_15_14,(_zz_core_pairCodeStage2_15_14 ^ core_preW[510])};
      end
      if(ce) begin
        core_pairCodeStage2_15_15 <= {_zz_core_pairCodeStage2_15_15,(_zz_core_pairCodeStage2_15_15 ^ core_preW[511])};
      end
      if(ce) begin
        core_sPlusDelayed_4 <= core_sPlusStage2_4;
      end
      if(ce) begin
        core_sPlusDelayed_5 <= core_sPlusStage2_5;
      end
      if(ce) begin
        core_sPlusDelayed_6 <= core_sPlusStage2_6;
      end
      if(ce) begin
        core_sPlusDelayed_7 <= core_sPlusStage2_7;
      end
      if(ce) begin
        core_sPlusStage2_8_regNextWhen <= core_sPlusStage2_8;
      end
      if(ce) begin
        core_sPlusDelayed_8 <= core_sPlusStage2_8_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_9_regNextWhen <= core_sPlusStage2_9;
      end
      if(ce) begin
        core_sPlusDelayed_9 <= core_sPlusStage2_9_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_10_regNextWhen <= core_sPlusStage2_10;
      end
      if(ce) begin
        core_sPlusDelayed_10 <= core_sPlusStage2_10_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_11_regNextWhen <= core_sPlusStage2_11;
      end
      if(ce) begin
        core_sPlusDelayed_11 <= core_sPlusStage2_11_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_12_regNextWhen <= core_sPlusStage2_12;
      end
      if(ce) begin
        core_sPlusStage2_12_regNextWhen_regNextWhen <= core_sPlusStage2_12_regNextWhen;
      end
      if(ce) begin
        core_sPlusDelayed_12 <= core_sPlusStage2_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_13_regNextWhen <= core_sPlusStage2_13;
      end
      if(ce) begin
        core_sPlusStage2_13_regNextWhen_regNextWhen <= core_sPlusStage2_13_regNextWhen;
      end
      if(ce) begin
        core_sPlusDelayed_13 <= core_sPlusStage2_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_14_regNextWhen <= core_sPlusStage2_14;
      end
      if(ce) begin
        core_sPlusStage2_14_regNextWhen_regNextWhen <= core_sPlusStage2_14_regNextWhen;
      end
      if(ce) begin
        core_sPlusDelayed_14 <= core_sPlusStage2_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sPlusStage2_15_regNextWhen <= core_sPlusStage2_15;
      end
      if(ce) begin
        core_sPlusStage2_15_regNextWhen_regNextWhen <= core_sPlusStage2_15_regNextWhen;
      end
      if(ce) begin
        core_sPlusDelayed_15 <= core_sPlusStage2_15_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sMinusDelayed_4 <= core_sMinusStage2_4;
      end
      if(ce) begin
        core_sMinusDelayed_5 <= core_sMinusStage2_5;
      end
      if(ce) begin
        core_sMinusDelayed_6 <= core_sMinusStage2_6;
      end
      if(ce) begin
        core_sMinusDelayed_7 <= core_sMinusStage2_7;
      end
      if(ce) begin
        core_sMinusStage2_8_regNextWhen <= core_sMinusStage2_8;
      end
      if(ce) begin
        core_sMinusDelayed_8 <= core_sMinusStage2_8_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_9_regNextWhen <= core_sMinusStage2_9;
      end
      if(ce) begin
        core_sMinusDelayed_9 <= core_sMinusStage2_9_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_10_regNextWhen <= core_sMinusStage2_10;
      end
      if(ce) begin
        core_sMinusDelayed_10 <= core_sMinusStage2_10_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_11_regNextWhen <= core_sMinusStage2_11;
      end
      if(ce) begin
        core_sMinusDelayed_11 <= core_sMinusStage2_11_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_12_regNextWhen <= core_sMinusStage2_12;
      end
      if(ce) begin
        core_sMinusStage2_12_regNextWhen_regNextWhen <= core_sMinusStage2_12_regNextWhen;
      end
      if(ce) begin
        core_sMinusDelayed_12 <= core_sMinusStage2_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_13_regNextWhen <= core_sMinusStage2_13;
      end
      if(ce) begin
        core_sMinusStage2_13_regNextWhen_regNextWhen <= core_sMinusStage2_13_regNextWhen;
      end
      if(ce) begin
        core_sMinusDelayed_13 <= core_sMinusStage2_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_14_regNextWhen <= core_sMinusStage2_14;
      end
      if(ce) begin
        core_sMinusStage2_14_regNextWhen_regNextWhen <= core_sMinusStage2_14_regNextWhen;
      end
      if(ce) begin
        core_sMinusDelayed_14 <= core_sMinusStage2_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_sMinusStage2_15_regNextWhen <= core_sMinusStage2_15;
      end
      if(ce) begin
        core_sMinusStage2_15_regNextWhen_regNextWhen <= core_sMinusStage2_15_regNextWhen;
      end
      if(ce) begin
        core_sMinusDelayed_15 <= core_sMinusStage2_15_regNextWhen_regNextWhen;
      end
      if(when_W1A16BinaryG256_l149) begin
        _zz_core_negDone_0_1 <= (core_firstD_2 ? _zz__zz_core_negDone_0_1_1 : _zz__zz_core_negDone_0_1_2);
      end
      if(when_W1A16BinaryG256_l149_1) begin
        _zz_core_negDone_1_1 <= (core_firstD_2 ? _zz__zz_core_negDone_1_1_1 : _zz__zz_core_negDone_1_1_2);
      end
      if(when_W1A16BinaryG256_l149_2) begin
        _zz_core_negDone_2_1 <= (core_firstD_2 ? _zz__zz_core_negDone_2_1_1 : _zz__zz_core_negDone_2_1_2);
      end
      if(when_W1A16BinaryG256_l149_3) begin
        _zz_core_negDone_3_1 <= (core_firstD_2 ? _zz__zz_core_negDone_3_1_1 : _zz__zz_core_negDone_3_1_2);
      end
      if(when_W1A16BinaryG256_l149_4) begin
        _zz_core_negDone_4_1 <= (core_firstD_2 ? _zz__zz_core_negDone_4_1_1 : _zz__zz_core_negDone_4_1_2);
      end
      if(when_W1A16BinaryG256_l149_5) begin
        _zz_core_negDone_5_1 <= (core_firstD_2 ? _zz__zz_core_negDone_5_1_1 : _zz__zz_core_negDone_5_1_2);
      end
      if(when_W1A16BinaryG256_l149_6) begin
        _zz_core_negDone_6_1 <= (core_firstD_2 ? _zz__zz_core_negDone_6_1_1 : _zz__zz_core_negDone_6_1_2);
      end
      if(when_W1A16BinaryG256_l149_7) begin
        _zz_core_negDone_7_1 <= (core_firstD_2 ? _zz__zz_core_negDone_7_1_1 : _zz__zz_core_negDone_7_1_2);
      end
      if(when_W1A16BinaryG256_l149_8) begin
        _zz_core_negDone_8_1 <= (core_firstD_2 ? _zz__zz_core_negDone_8_1_1 : _zz__zz_core_negDone_8_1_2);
      end
      if(when_W1A16BinaryG256_l149_9) begin
        _zz_core_negDone_9_1 <= (core_firstD_2 ? _zz__zz_core_negDone_9_1_1 : _zz__zz_core_negDone_9_1_2);
      end
      if(when_W1A16BinaryG256_l149_10) begin
        _zz_core_negDone_10_1 <= (core_firstD_2 ? _zz__zz_core_negDone_10_1_1 : _zz__zz_core_negDone_10_1_2);
      end
      if(when_W1A16BinaryG256_l149_11) begin
        _zz_core_negDone_11_1 <= (core_firstD_2 ? _zz__zz_core_negDone_11_1_1 : _zz__zz_core_negDone_11_1_2);
      end
      if(when_W1A16BinaryG256_l149_12) begin
        _zz_core_negDone_12_1 <= (core_firstD_2 ? _zz__zz_core_negDone_12_1_1 : _zz__zz_core_negDone_12_1_2);
      end
      if(when_W1A16BinaryG256_l149_13) begin
        _zz_core_negDone_13_1 <= (core_firstD_2 ? _zz__zz_core_negDone_13_1_1 : _zz__zz_core_negDone_13_1_2);
      end
      if(when_W1A16BinaryG256_l149_14) begin
        _zz_core_negDone_14_1 <= (core_firstD_2 ? _zz__zz_core_negDone_14_1_1 : _zz__zz_core_negDone_14_1_2);
      end
      if(when_W1A16BinaryG256_l149_15) begin
        _zz_core_negDone_15_1 <= (core_firstD_2 ? _zz__zz_core_negDone_15_1_1 : _zz__zz_core_negDone_15_1_2);
      end
      if(ce) begin
        _zz_C <= {((core_pairCodeStage2_1_1[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_1[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_0[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_0[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_0_regNextWhen <= core_pairCodeStage2_4_0;
      end
      if(ce) begin
        core_pairCodeStage2_4_1_regNextWhen <= core_pairCodeStage2_4_1;
      end
      if(ce) begin
        core_pairCodeStage2_5_0_regNextWhen <= core_pairCodeStage2_5_0;
      end
      if(ce) begin
        core_pairCodeStage2_5_1_regNextWhen <= core_pairCodeStage2_5_1;
      end
      if(ce) begin
        _zz_C_1 <= {((core_pairCodeStage2_5_1_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_1_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_0_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_0_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_0_regNextWhen <= core_pairCodeStage2_8_0;
      end
      if(ce) begin
        core_pairCodeStage2_8_0_regNextWhen_regNextWhen <= core_pairCodeStage2_8_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_1_regNextWhen <= core_pairCodeStage2_8_1;
      end
      if(ce) begin
        core_pairCodeStage2_8_1_regNextWhen_regNextWhen <= core_pairCodeStage2_8_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_0_regNextWhen <= core_pairCodeStage2_9_0;
      end
      if(ce) begin
        core_pairCodeStage2_9_0_regNextWhen_regNextWhen <= core_pairCodeStage2_9_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_1_regNextWhen <= core_pairCodeStage2_9_1;
      end
      if(ce) begin
        core_pairCodeStage2_9_1_regNextWhen_regNextWhen <= core_pairCodeStage2_9_1_regNextWhen;
      end
      if(ce) begin
        _zz_C_2 <= {((core_pairCodeStage2_9_1_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_1_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_0_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_0_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_0_regNextWhen <= core_pairCodeStage2_12_0;
      end
      if(ce) begin
        core_pairCodeStage2_12_0_regNextWhen_regNextWhen <= core_pairCodeStage2_12_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_0_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_0_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_1_regNextWhen <= core_pairCodeStage2_12_1;
      end
      if(ce) begin
        core_pairCodeStage2_12_1_regNextWhen_regNextWhen <= core_pairCodeStage2_12_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_1_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_1_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_0_regNextWhen <= core_pairCodeStage2_13_0;
      end
      if(ce) begin
        core_pairCodeStage2_13_0_regNextWhen_regNextWhen <= core_pairCodeStage2_13_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_0_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_0_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_1_regNextWhen <= core_pairCodeStage2_13_1;
      end
      if(ce) begin
        core_pairCodeStage2_13_1_regNextWhen_regNextWhen <= core_pairCodeStage2_13_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_1_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_1_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_3 <= {((core_pairCodeStage2_13_1_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_1_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_0_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_0_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_4 <= {((core_pairCodeStage2_3_1[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_1[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_0[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_0[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_0_regNextWhen <= core_pairCodeStage2_6_0;
      end
      if(ce) begin
        core_pairCodeStage2_6_1_regNextWhen <= core_pairCodeStage2_6_1;
      end
      if(ce) begin
        core_pairCodeStage2_7_0_regNextWhen <= core_pairCodeStage2_7_0;
      end
      if(ce) begin
        core_pairCodeStage2_7_1_regNextWhen <= core_pairCodeStage2_7_1;
      end
      if(ce) begin
        _zz_C_5 <= {((core_pairCodeStage2_7_1_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_1_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_0_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_0_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_0_regNextWhen <= core_pairCodeStage2_10_0;
      end
      if(ce) begin
        core_pairCodeStage2_10_0_regNextWhen_regNextWhen <= core_pairCodeStage2_10_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_1_regNextWhen <= core_pairCodeStage2_10_1;
      end
      if(ce) begin
        core_pairCodeStage2_10_1_regNextWhen_regNextWhen <= core_pairCodeStage2_10_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_0_regNextWhen <= core_pairCodeStage2_11_0;
      end
      if(ce) begin
        core_pairCodeStage2_11_0_regNextWhen_regNextWhen <= core_pairCodeStage2_11_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_1_regNextWhen <= core_pairCodeStage2_11_1;
      end
      if(ce) begin
        core_pairCodeStage2_11_1_regNextWhen_regNextWhen <= core_pairCodeStage2_11_1_regNextWhen;
      end
      if(ce) begin
        _zz_C_6 <= {((core_pairCodeStage2_11_1_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_1_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_0_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_0_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_0_regNextWhen <= core_pairCodeStage2_14_0;
      end
      if(ce) begin
        core_pairCodeStage2_14_0_regNextWhen_regNextWhen <= core_pairCodeStage2_14_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_0_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_0_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_1_regNextWhen <= core_pairCodeStage2_14_1;
      end
      if(ce) begin
        core_pairCodeStage2_14_1_regNextWhen_regNextWhen <= core_pairCodeStage2_14_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_1_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_1_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_0_regNextWhen <= core_pairCodeStage2_15_0;
      end
      if(ce) begin
        core_pairCodeStage2_15_0_regNextWhen_regNextWhen <= core_pairCodeStage2_15_0_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_0_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_0_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_1_regNextWhen <= core_pairCodeStage2_15_1;
      end
      if(ce) begin
        core_pairCodeStage2_15_1_regNextWhen_regNextWhen <= core_pairCodeStage2_15_1_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_1_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_1_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_7 <= {((core_pairCodeStage2_15_1_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_1_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_0_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_0_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_8 <= {((core_pairCodeStage2_1_3[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_3[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_2[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_2[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_2_regNextWhen <= core_pairCodeStage2_4_2;
      end
      if(ce) begin
        core_pairCodeStage2_4_3_regNextWhen <= core_pairCodeStage2_4_3;
      end
      if(ce) begin
        core_pairCodeStage2_5_2_regNextWhen <= core_pairCodeStage2_5_2;
      end
      if(ce) begin
        core_pairCodeStage2_5_3_regNextWhen <= core_pairCodeStage2_5_3;
      end
      if(ce) begin
        _zz_C_9 <= {((core_pairCodeStage2_5_3_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_3_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_2_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_2_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_2_regNextWhen <= core_pairCodeStage2_8_2;
      end
      if(ce) begin
        core_pairCodeStage2_8_2_regNextWhen_regNextWhen <= core_pairCodeStage2_8_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_3_regNextWhen <= core_pairCodeStage2_8_3;
      end
      if(ce) begin
        core_pairCodeStage2_8_3_regNextWhen_regNextWhen <= core_pairCodeStage2_8_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_2_regNextWhen <= core_pairCodeStage2_9_2;
      end
      if(ce) begin
        core_pairCodeStage2_9_2_regNextWhen_regNextWhen <= core_pairCodeStage2_9_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_3_regNextWhen <= core_pairCodeStage2_9_3;
      end
      if(ce) begin
        core_pairCodeStage2_9_3_regNextWhen_regNextWhen <= core_pairCodeStage2_9_3_regNextWhen;
      end
      if(ce) begin
        _zz_C_10 <= {((core_pairCodeStage2_9_3_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_3_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_2_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_2_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_2_regNextWhen <= core_pairCodeStage2_12_2;
      end
      if(ce) begin
        core_pairCodeStage2_12_2_regNextWhen_regNextWhen <= core_pairCodeStage2_12_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_2_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_2_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_3_regNextWhen <= core_pairCodeStage2_12_3;
      end
      if(ce) begin
        core_pairCodeStage2_12_3_regNextWhen_regNextWhen <= core_pairCodeStage2_12_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_3_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_3_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_2_regNextWhen <= core_pairCodeStage2_13_2;
      end
      if(ce) begin
        core_pairCodeStage2_13_2_regNextWhen_regNextWhen <= core_pairCodeStage2_13_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_2_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_2_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_3_regNextWhen <= core_pairCodeStage2_13_3;
      end
      if(ce) begin
        core_pairCodeStage2_13_3_regNextWhen_regNextWhen <= core_pairCodeStage2_13_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_3_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_3_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_11 <= {((core_pairCodeStage2_13_3_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_3_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_2_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_2_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_12 <= {((core_pairCodeStage2_3_3[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_3[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_2[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_2[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_2_regNextWhen <= core_pairCodeStage2_6_2;
      end
      if(ce) begin
        core_pairCodeStage2_6_3_regNextWhen <= core_pairCodeStage2_6_3;
      end
      if(ce) begin
        core_pairCodeStage2_7_2_regNextWhen <= core_pairCodeStage2_7_2;
      end
      if(ce) begin
        core_pairCodeStage2_7_3_regNextWhen <= core_pairCodeStage2_7_3;
      end
      if(ce) begin
        _zz_C_13 <= {((core_pairCodeStage2_7_3_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_3_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_2_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_2_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_2_regNextWhen <= core_pairCodeStage2_10_2;
      end
      if(ce) begin
        core_pairCodeStage2_10_2_regNextWhen_regNextWhen <= core_pairCodeStage2_10_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_3_regNextWhen <= core_pairCodeStage2_10_3;
      end
      if(ce) begin
        core_pairCodeStage2_10_3_regNextWhen_regNextWhen <= core_pairCodeStage2_10_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_2_regNextWhen <= core_pairCodeStage2_11_2;
      end
      if(ce) begin
        core_pairCodeStage2_11_2_regNextWhen_regNextWhen <= core_pairCodeStage2_11_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_3_regNextWhen <= core_pairCodeStage2_11_3;
      end
      if(ce) begin
        core_pairCodeStage2_11_3_regNextWhen_regNextWhen <= core_pairCodeStage2_11_3_regNextWhen;
      end
      if(ce) begin
        _zz_C_14 <= {((core_pairCodeStage2_11_3_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_3_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_2_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_2_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_2_regNextWhen <= core_pairCodeStage2_14_2;
      end
      if(ce) begin
        core_pairCodeStage2_14_2_regNextWhen_regNextWhen <= core_pairCodeStage2_14_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_2_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_2_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_3_regNextWhen <= core_pairCodeStage2_14_3;
      end
      if(ce) begin
        core_pairCodeStage2_14_3_regNextWhen_regNextWhen <= core_pairCodeStage2_14_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_3_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_3_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_2_regNextWhen <= core_pairCodeStage2_15_2;
      end
      if(ce) begin
        core_pairCodeStage2_15_2_regNextWhen_regNextWhen <= core_pairCodeStage2_15_2_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_2_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_2_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_3_regNextWhen <= core_pairCodeStage2_15_3;
      end
      if(ce) begin
        core_pairCodeStage2_15_3_regNextWhen_regNextWhen <= core_pairCodeStage2_15_3_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_3_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_3_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_15 <= {((core_pairCodeStage2_15_3_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_3_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_2_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_2_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_16 <= {((core_pairCodeStage2_1_5[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_5[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_4[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_4[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_4_regNextWhen <= core_pairCodeStage2_4_4;
      end
      if(ce) begin
        core_pairCodeStage2_4_5_regNextWhen <= core_pairCodeStage2_4_5;
      end
      if(ce) begin
        core_pairCodeStage2_5_4_regNextWhen <= core_pairCodeStage2_5_4;
      end
      if(ce) begin
        core_pairCodeStage2_5_5_regNextWhen <= core_pairCodeStage2_5_5;
      end
      if(ce) begin
        _zz_C_17 <= {((core_pairCodeStage2_5_5_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_5_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_4_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_4_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_4_regNextWhen <= core_pairCodeStage2_8_4;
      end
      if(ce) begin
        core_pairCodeStage2_8_4_regNextWhen_regNextWhen <= core_pairCodeStage2_8_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_5_regNextWhen <= core_pairCodeStage2_8_5;
      end
      if(ce) begin
        core_pairCodeStage2_8_5_regNextWhen_regNextWhen <= core_pairCodeStage2_8_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_4_regNextWhen <= core_pairCodeStage2_9_4;
      end
      if(ce) begin
        core_pairCodeStage2_9_4_regNextWhen_regNextWhen <= core_pairCodeStage2_9_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_5_regNextWhen <= core_pairCodeStage2_9_5;
      end
      if(ce) begin
        core_pairCodeStage2_9_5_regNextWhen_regNextWhen <= core_pairCodeStage2_9_5_regNextWhen;
      end
      if(ce) begin
        _zz_C_18 <= {((core_pairCodeStage2_9_5_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_5_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_4_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_4_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_4_regNextWhen <= core_pairCodeStage2_12_4;
      end
      if(ce) begin
        core_pairCodeStage2_12_4_regNextWhen_regNextWhen <= core_pairCodeStage2_12_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_4_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_4_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_5_regNextWhen <= core_pairCodeStage2_12_5;
      end
      if(ce) begin
        core_pairCodeStage2_12_5_regNextWhen_regNextWhen <= core_pairCodeStage2_12_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_5_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_5_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_4_regNextWhen <= core_pairCodeStage2_13_4;
      end
      if(ce) begin
        core_pairCodeStage2_13_4_regNextWhen_regNextWhen <= core_pairCodeStage2_13_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_4_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_4_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_5_regNextWhen <= core_pairCodeStage2_13_5;
      end
      if(ce) begin
        core_pairCodeStage2_13_5_regNextWhen_regNextWhen <= core_pairCodeStage2_13_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_5_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_5_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_19 <= {((core_pairCodeStage2_13_5_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_5_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_4_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_4_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_20 <= {((core_pairCodeStage2_3_5[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_5[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_4[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_4[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_4_regNextWhen <= core_pairCodeStage2_6_4;
      end
      if(ce) begin
        core_pairCodeStage2_6_5_regNextWhen <= core_pairCodeStage2_6_5;
      end
      if(ce) begin
        core_pairCodeStage2_7_4_regNextWhen <= core_pairCodeStage2_7_4;
      end
      if(ce) begin
        core_pairCodeStage2_7_5_regNextWhen <= core_pairCodeStage2_7_5;
      end
      if(ce) begin
        _zz_C_21 <= {((core_pairCodeStage2_7_5_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_5_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_4_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_4_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_4_regNextWhen <= core_pairCodeStage2_10_4;
      end
      if(ce) begin
        core_pairCodeStage2_10_4_regNextWhen_regNextWhen <= core_pairCodeStage2_10_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_5_regNextWhen <= core_pairCodeStage2_10_5;
      end
      if(ce) begin
        core_pairCodeStage2_10_5_regNextWhen_regNextWhen <= core_pairCodeStage2_10_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_4_regNextWhen <= core_pairCodeStage2_11_4;
      end
      if(ce) begin
        core_pairCodeStage2_11_4_regNextWhen_regNextWhen <= core_pairCodeStage2_11_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_5_regNextWhen <= core_pairCodeStage2_11_5;
      end
      if(ce) begin
        core_pairCodeStage2_11_5_regNextWhen_regNextWhen <= core_pairCodeStage2_11_5_regNextWhen;
      end
      if(ce) begin
        _zz_C_22 <= {((core_pairCodeStage2_11_5_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_5_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_4_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_4_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_4_regNextWhen <= core_pairCodeStage2_14_4;
      end
      if(ce) begin
        core_pairCodeStage2_14_4_regNextWhen_regNextWhen <= core_pairCodeStage2_14_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_4_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_4_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_5_regNextWhen <= core_pairCodeStage2_14_5;
      end
      if(ce) begin
        core_pairCodeStage2_14_5_regNextWhen_regNextWhen <= core_pairCodeStage2_14_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_5_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_5_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_4_regNextWhen <= core_pairCodeStage2_15_4;
      end
      if(ce) begin
        core_pairCodeStage2_15_4_regNextWhen_regNextWhen <= core_pairCodeStage2_15_4_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_4_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_4_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_5_regNextWhen <= core_pairCodeStage2_15_5;
      end
      if(ce) begin
        core_pairCodeStage2_15_5_regNextWhen_regNextWhen <= core_pairCodeStage2_15_5_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_5_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_5_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_23 <= {((core_pairCodeStage2_15_5_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_5_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_4_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_4_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_24 <= {((core_pairCodeStage2_1_7[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_7[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_6[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_6[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_6_regNextWhen <= core_pairCodeStage2_4_6;
      end
      if(ce) begin
        core_pairCodeStage2_4_7_regNextWhen <= core_pairCodeStage2_4_7;
      end
      if(ce) begin
        core_pairCodeStage2_5_6_regNextWhen <= core_pairCodeStage2_5_6;
      end
      if(ce) begin
        core_pairCodeStage2_5_7_regNextWhen <= core_pairCodeStage2_5_7;
      end
      if(ce) begin
        _zz_C_25 <= {((core_pairCodeStage2_5_7_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_7_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_6_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_6_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_6_regNextWhen <= core_pairCodeStage2_8_6;
      end
      if(ce) begin
        core_pairCodeStage2_8_6_regNextWhen_regNextWhen <= core_pairCodeStage2_8_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_7_regNextWhen <= core_pairCodeStage2_8_7;
      end
      if(ce) begin
        core_pairCodeStage2_8_7_regNextWhen_regNextWhen <= core_pairCodeStage2_8_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_6_regNextWhen <= core_pairCodeStage2_9_6;
      end
      if(ce) begin
        core_pairCodeStage2_9_6_regNextWhen_regNextWhen <= core_pairCodeStage2_9_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_7_regNextWhen <= core_pairCodeStage2_9_7;
      end
      if(ce) begin
        core_pairCodeStage2_9_7_regNextWhen_regNextWhen <= core_pairCodeStage2_9_7_regNextWhen;
      end
      if(ce) begin
        _zz_C_26 <= {((core_pairCodeStage2_9_7_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_7_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_6_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_6_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_6_regNextWhen <= core_pairCodeStage2_12_6;
      end
      if(ce) begin
        core_pairCodeStage2_12_6_regNextWhen_regNextWhen <= core_pairCodeStage2_12_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_6_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_6_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_7_regNextWhen <= core_pairCodeStage2_12_7;
      end
      if(ce) begin
        core_pairCodeStage2_12_7_regNextWhen_regNextWhen <= core_pairCodeStage2_12_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_7_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_7_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_6_regNextWhen <= core_pairCodeStage2_13_6;
      end
      if(ce) begin
        core_pairCodeStage2_13_6_regNextWhen_regNextWhen <= core_pairCodeStage2_13_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_6_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_6_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_7_regNextWhen <= core_pairCodeStage2_13_7;
      end
      if(ce) begin
        core_pairCodeStage2_13_7_regNextWhen_regNextWhen <= core_pairCodeStage2_13_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_7_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_7_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_27 <= {((core_pairCodeStage2_13_7_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_7_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_6_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_6_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_28 <= {((core_pairCodeStage2_3_7[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_7[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_6[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_6[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_6_regNextWhen <= core_pairCodeStage2_6_6;
      end
      if(ce) begin
        core_pairCodeStage2_6_7_regNextWhen <= core_pairCodeStage2_6_7;
      end
      if(ce) begin
        core_pairCodeStage2_7_6_regNextWhen <= core_pairCodeStage2_7_6;
      end
      if(ce) begin
        core_pairCodeStage2_7_7_regNextWhen <= core_pairCodeStage2_7_7;
      end
      if(ce) begin
        _zz_C_29 <= {((core_pairCodeStage2_7_7_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_7_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_6_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_6_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_6_regNextWhen <= core_pairCodeStage2_10_6;
      end
      if(ce) begin
        core_pairCodeStage2_10_6_regNextWhen_regNextWhen <= core_pairCodeStage2_10_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_7_regNextWhen <= core_pairCodeStage2_10_7;
      end
      if(ce) begin
        core_pairCodeStage2_10_7_regNextWhen_regNextWhen <= core_pairCodeStage2_10_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_6_regNextWhen <= core_pairCodeStage2_11_6;
      end
      if(ce) begin
        core_pairCodeStage2_11_6_regNextWhen_regNextWhen <= core_pairCodeStage2_11_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_7_regNextWhen <= core_pairCodeStage2_11_7;
      end
      if(ce) begin
        core_pairCodeStage2_11_7_regNextWhen_regNextWhen <= core_pairCodeStage2_11_7_regNextWhen;
      end
      if(ce) begin
        _zz_C_30 <= {((core_pairCodeStage2_11_7_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_7_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_6_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_6_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_6_regNextWhen <= core_pairCodeStage2_14_6;
      end
      if(ce) begin
        core_pairCodeStage2_14_6_regNextWhen_regNextWhen <= core_pairCodeStage2_14_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_6_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_6_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_7_regNextWhen <= core_pairCodeStage2_14_7;
      end
      if(ce) begin
        core_pairCodeStage2_14_7_regNextWhen_regNextWhen <= core_pairCodeStage2_14_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_7_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_7_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_6_regNextWhen <= core_pairCodeStage2_15_6;
      end
      if(ce) begin
        core_pairCodeStage2_15_6_regNextWhen_regNextWhen <= core_pairCodeStage2_15_6_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_6_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_6_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_7_regNextWhen <= core_pairCodeStage2_15_7;
      end
      if(ce) begin
        core_pairCodeStage2_15_7_regNextWhen_regNextWhen <= core_pairCodeStage2_15_7_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_7_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_7_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_31 <= {((core_pairCodeStage2_15_7_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_7_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_6_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_6_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_32 <= {((core_pairCodeStage2_1_9[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_9[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_8[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_8[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_8_regNextWhen <= core_pairCodeStage2_4_8;
      end
      if(ce) begin
        core_pairCodeStage2_4_9_regNextWhen <= core_pairCodeStage2_4_9;
      end
      if(ce) begin
        core_pairCodeStage2_5_8_regNextWhen <= core_pairCodeStage2_5_8;
      end
      if(ce) begin
        core_pairCodeStage2_5_9_regNextWhen <= core_pairCodeStage2_5_9;
      end
      if(ce) begin
        _zz_C_33 <= {((core_pairCodeStage2_5_9_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_9_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_8_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_8_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_8_regNextWhen <= core_pairCodeStage2_8_8;
      end
      if(ce) begin
        core_pairCodeStage2_8_8_regNextWhen_regNextWhen <= core_pairCodeStage2_8_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_9_regNextWhen <= core_pairCodeStage2_8_9;
      end
      if(ce) begin
        core_pairCodeStage2_8_9_regNextWhen_regNextWhen <= core_pairCodeStage2_8_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_8_regNextWhen <= core_pairCodeStage2_9_8;
      end
      if(ce) begin
        core_pairCodeStage2_9_8_regNextWhen_regNextWhen <= core_pairCodeStage2_9_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_9_regNextWhen <= core_pairCodeStage2_9_9;
      end
      if(ce) begin
        core_pairCodeStage2_9_9_regNextWhen_regNextWhen <= core_pairCodeStage2_9_9_regNextWhen;
      end
      if(ce) begin
        _zz_C_34 <= {((core_pairCodeStage2_9_9_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_9_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_8_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_8_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_8_regNextWhen <= core_pairCodeStage2_12_8;
      end
      if(ce) begin
        core_pairCodeStage2_12_8_regNextWhen_regNextWhen <= core_pairCodeStage2_12_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_8_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_8_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_9_regNextWhen <= core_pairCodeStage2_12_9;
      end
      if(ce) begin
        core_pairCodeStage2_12_9_regNextWhen_regNextWhen <= core_pairCodeStage2_12_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_9_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_9_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_8_regNextWhen <= core_pairCodeStage2_13_8;
      end
      if(ce) begin
        core_pairCodeStage2_13_8_regNextWhen_regNextWhen <= core_pairCodeStage2_13_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_8_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_8_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_9_regNextWhen <= core_pairCodeStage2_13_9;
      end
      if(ce) begin
        core_pairCodeStage2_13_9_regNextWhen_regNextWhen <= core_pairCodeStage2_13_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_9_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_9_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_35 <= {((core_pairCodeStage2_13_9_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_9_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_8_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_8_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_36 <= {((core_pairCodeStage2_3_9[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_9[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_8[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_8[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_8_regNextWhen <= core_pairCodeStage2_6_8;
      end
      if(ce) begin
        core_pairCodeStage2_6_9_regNextWhen <= core_pairCodeStage2_6_9;
      end
      if(ce) begin
        core_pairCodeStage2_7_8_regNextWhen <= core_pairCodeStage2_7_8;
      end
      if(ce) begin
        core_pairCodeStage2_7_9_regNextWhen <= core_pairCodeStage2_7_9;
      end
      if(ce) begin
        _zz_C_37 <= {((core_pairCodeStage2_7_9_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_9_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_8_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_8_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_8_regNextWhen <= core_pairCodeStage2_10_8;
      end
      if(ce) begin
        core_pairCodeStage2_10_8_regNextWhen_regNextWhen <= core_pairCodeStage2_10_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_9_regNextWhen <= core_pairCodeStage2_10_9;
      end
      if(ce) begin
        core_pairCodeStage2_10_9_regNextWhen_regNextWhen <= core_pairCodeStage2_10_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_8_regNextWhen <= core_pairCodeStage2_11_8;
      end
      if(ce) begin
        core_pairCodeStage2_11_8_regNextWhen_regNextWhen <= core_pairCodeStage2_11_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_9_regNextWhen <= core_pairCodeStage2_11_9;
      end
      if(ce) begin
        core_pairCodeStage2_11_9_regNextWhen_regNextWhen <= core_pairCodeStage2_11_9_regNextWhen;
      end
      if(ce) begin
        _zz_C_38 <= {((core_pairCodeStage2_11_9_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_9_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_8_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_8_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_8_regNextWhen <= core_pairCodeStage2_14_8;
      end
      if(ce) begin
        core_pairCodeStage2_14_8_regNextWhen_regNextWhen <= core_pairCodeStage2_14_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_8_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_8_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_9_regNextWhen <= core_pairCodeStage2_14_9;
      end
      if(ce) begin
        core_pairCodeStage2_14_9_regNextWhen_regNextWhen <= core_pairCodeStage2_14_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_9_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_9_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_8_regNextWhen <= core_pairCodeStage2_15_8;
      end
      if(ce) begin
        core_pairCodeStage2_15_8_regNextWhen_regNextWhen <= core_pairCodeStage2_15_8_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_8_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_8_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_9_regNextWhen <= core_pairCodeStage2_15_9;
      end
      if(ce) begin
        core_pairCodeStage2_15_9_regNextWhen_regNextWhen <= core_pairCodeStage2_15_9_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_9_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_9_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_39 <= {((core_pairCodeStage2_15_9_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_9_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_8_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_8_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_40 <= {((core_pairCodeStage2_1_11[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_11[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_10[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_10[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_10_regNextWhen <= core_pairCodeStage2_4_10;
      end
      if(ce) begin
        core_pairCodeStage2_4_11_regNextWhen <= core_pairCodeStage2_4_11;
      end
      if(ce) begin
        core_pairCodeStage2_5_10_regNextWhen <= core_pairCodeStage2_5_10;
      end
      if(ce) begin
        core_pairCodeStage2_5_11_regNextWhen <= core_pairCodeStage2_5_11;
      end
      if(ce) begin
        _zz_C_41 <= {((core_pairCodeStage2_5_11_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_11_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_10_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_10_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_10_regNextWhen <= core_pairCodeStage2_8_10;
      end
      if(ce) begin
        core_pairCodeStage2_8_10_regNextWhen_regNextWhen <= core_pairCodeStage2_8_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_11_regNextWhen <= core_pairCodeStage2_8_11;
      end
      if(ce) begin
        core_pairCodeStage2_8_11_regNextWhen_regNextWhen <= core_pairCodeStage2_8_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_10_regNextWhen <= core_pairCodeStage2_9_10;
      end
      if(ce) begin
        core_pairCodeStage2_9_10_regNextWhen_regNextWhen <= core_pairCodeStage2_9_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_11_regNextWhen <= core_pairCodeStage2_9_11;
      end
      if(ce) begin
        core_pairCodeStage2_9_11_regNextWhen_regNextWhen <= core_pairCodeStage2_9_11_regNextWhen;
      end
      if(ce) begin
        _zz_C_42 <= {((core_pairCodeStage2_9_11_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_11_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_10_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_10_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_10_regNextWhen <= core_pairCodeStage2_12_10;
      end
      if(ce) begin
        core_pairCodeStage2_12_10_regNextWhen_regNextWhen <= core_pairCodeStage2_12_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_10_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_10_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_11_regNextWhen <= core_pairCodeStage2_12_11;
      end
      if(ce) begin
        core_pairCodeStage2_12_11_regNextWhen_regNextWhen <= core_pairCodeStage2_12_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_11_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_11_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_10_regNextWhen <= core_pairCodeStage2_13_10;
      end
      if(ce) begin
        core_pairCodeStage2_13_10_regNextWhen_regNextWhen <= core_pairCodeStage2_13_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_10_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_10_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_11_regNextWhen <= core_pairCodeStage2_13_11;
      end
      if(ce) begin
        core_pairCodeStage2_13_11_regNextWhen_regNextWhen <= core_pairCodeStage2_13_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_11_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_11_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_43 <= {((core_pairCodeStage2_13_11_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_11_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_10_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_10_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_44 <= {((core_pairCodeStage2_3_11[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_11[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_10[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_10[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_10_regNextWhen <= core_pairCodeStage2_6_10;
      end
      if(ce) begin
        core_pairCodeStage2_6_11_regNextWhen <= core_pairCodeStage2_6_11;
      end
      if(ce) begin
        core_pairCodeStage2_7_10_regNextWhen <= core_pairCodeStage2_7_10;
      end
      if(ce) begin
        core_pairCodeStage2_7_11_regNextWhen <= core_pairCodeStage2_7_11;
      end
      if(ce) begin
        _zz_C_45 <= {((core_pairCodeStage2_7_11_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_11_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_10_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_10_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_10_regNextWhen <= core_pairCodeStage2_10_10;
      end
      if(ce) begin
        core_pairCodeStage2_10_10_regNextWhen_regNextWhen <= core_pairCodeStage2_10_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_11_regNextWhen <= core_pairCodeStage2_10_11;
      end
      if(ce) begin
        core_pairCodeStage2_10_11_regNextWhen_regNextWhen <= core_pairCodeStage2_10_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_10_regNextWhen <= core_pairCodeStage2_11_10;
      end
      if(ce) begin
        core_pairCodeStage2_11_10_regNextWhen_regNextWhen <= core_pairCodeStage2_11_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_11_regNextWhen <= core_pairCodeStage2_11_11;
      end
      if(ce) begin
        core_pairCodeStage2_11_11_regNextWhen_regNextWhen <= core_pairCodeStage2_11_11_regNextWhen;
      end
      if(ce) begin
        _zz_C_46 <= {((core_pairCodeStage2_11_11_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_11_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_10_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_10_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_10_regNextWhen <= core_pairCodeStage2_14_10;
      end
      if(ce) begin
        core_pairCodeStage2_14_10_regNextWhen_regNextWhen <= core_pairCodeStage2_14_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_10_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_10_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_11_regNextWhen <= core_pairCodeStage2_14_11;
      end
      if(ce) begin
        core_pairCodeStage2_14_11_regNextWhen_regNextWhen <= core_pairCodeStage2_14_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_11_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_11_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_10_regNextWhen <= core_pairCodeStage2_15_10;
      end
      if(ce) begin
        core_pairCodeStage2_15_10_regNextWhen_regNextWhen <= core_pairCodeStage2_15_10_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_10_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_10_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_11_regNextWhen <= core_pairCodeStage2_15_11;
      end
      if(ce) begin
        core_pairCodeStage2_15_11_regNextWhen_regNextWhen <= core_pairCodeStage2_15_11_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_11_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_11_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_47 <= {((core_pairCodeStage2_15_11_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_11_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_10_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_10_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_48 <= {((core_pairCodeStage2_1_13[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_13[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_12[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_12[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_12_regNextWhen <= core_pairCodeStage2_4_12;
      end
      if(ce) begin
        core_pairCodeStage2_4_13_regNextWhen <= core_pairCodeStage2_4_13;
      end
      if(ce) begin
        core_pairCodeStage2_5_12_regNextWhen <= core_pairCodeStage2_5_12;
      end
      if(ce) begin
        core_pairCodeStage2_5_13_regNextWhen <= core_pairCodeStage2_5_13;
      end
      if(ce) begin
        _zz_C_49 <= {((core_pairCodeStage2_5_13_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_13_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_12_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_12_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_12_regNextWhen <= core_pairCodeStage2_8_12;
      end
      if(ce) begin
        core_pairCodeStage2_8_12_regNextWhen_regNextWhen <= core_pairCodeStage2_8_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_13_regNextWhen <= core_pairCodeStage2_8_13;
      end
      if(ce) begin
        core_pairCodeStage2_8_13_regNextWhen_regNextWhen <= core_pairCodeStage2_8_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_12_regNextWhen <= core_pairCodeStage2_9_12;
      end
      if(ce) begin
        core_pairCodeStage2_9_12_regNextWhen_regNextWhen <= core_pairCodeStage2_9_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_13_regNextWhen <= core_pairCodeStage2_9_13;
      end
      if(ce) begin
        core_pairCodeStage2_9_13_regNextWhen_regNextWhen <= core_pairCodeStage2_9_13_regNextWhen;
      end
      if(ce) begin
        _zz_C_50 <= {((core_pairCodeStage2_9_13_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_13_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_12_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_12_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_12_regNextWhen <= core_pairCodeStage2_12_12;
      end
      if(ce) begin
        core_pairCodeStage2_12_12_regNextWhen_regNextWhen <= core_pairCodeStage2_12_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_12_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_13_regNextWhen <= core_pairCodeStage2_12_13;
      end
      if(ce) begin
        core_pairCodeStage2_12_13_regNextWhen_regNextWhen <= core_pairCodeStage2_12_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_13_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_12_regNextWhen <= core_pairCodeStage2_13_12;
      end
      if(ce) begin
        core_pairCodeStage2_13_12_regNextWhen_regNextWhen <= core_pairCodeStage2_13_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_12_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_13_regNextWhen <= core_pairCodeStage2_13_13;
      end
      if(ce) begin
        core_pairCodeStage2_13_13_regNextWhen_regNextWhen <= core_pairCodeStage2_13_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_13_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_51 <= {((core_pairCodeStage2_13_13_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_13_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_12_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_12_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_52 <= {((core_pairCodeStage2_3_13[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_13[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_12[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_12[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_12_regNextWhen <= core_pairCodeStage2_6_12;
      end
      if(ce) begin
        core_pairCodeStage2_6_13_regNextWhen <= core_pairCodeStage2_6_13;
      end
      if(ce) begin
        core_pairCodeStage2_7_12_regNextWhen <= core_pairCodeStage2_7_12;
      end
      if(ce) begin
        core_pairCodeStage2_7_13_regNextWhen <= core_pairCodeStage2_7_13;
      end
      if(ce) begin
        _zz_C_53 <= {((core_pairCodeStage2_7_13_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_13_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_12_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_12_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_12_regNextWhen <= core_pairCodeStage2_10_12;
      end
      if(ce) begin
        core_pairCodeStage2_10_12_regNextWhen_regNextWhen <= core_pairCodeStage2_10_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_13_regNextWhen <= core_pairCodeStage2_10_13;
      end
      if(ce) begin
        core_pairCodeStage2_10_13_regNextWhen_regNextWhen <= core_pairCodeStage2_10_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_12_regNextWhen <= core_pairCodeStage2_11_12;
      end
      if(ce) begin
        core_pairCodeStage2_11_12_regNextWhen_regNextWhen <= core_pairCodeStage2_11_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_13_regNextWhen <= core_pairCodeStage2_11_13;
      end
      if(ce) begin
        core_pairCodeStage2_11_13_regNextWhen_regNextWhen <= core_pairCodeStage2_11_13_regNextWhen;
      end
      if(ce) begin
        _zz_C_54 <= {((core_pairCodeStage2_11_13_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_13_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_12_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_12_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_12_regNextWhen <= core_pairCodeStage2_14_12;
      end
      if(ce) begin
        core_pairCodeStage2_14_12_regNextWhen_regNextWhen <= core_pairCodeStage2_14_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_12_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_13_regNextWhen <= core_pairCodeStage2_14_13;
      end
      if(ce) begin
        core_pairCodeStage2_14_13_regNextWhen_regNextWhen <= core_pairCodeStage2_14_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_13_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_12_regNextWhen <= core_pairCodeStage2_15_12;
      end
      if(ce) begin
        core_pairCodeStage2_15_12_regNextWhen_regNextWhen <= core_pairCodeStage2_15_12_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_12_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_12_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_13_regNextWhen <= core_pairCodeStage2_15_13;
      end
      if(ce) begin
        core_pairCodeStage2_15_13_regNextWhen_regNextWhen <= core_pairCodeStage2_15_13_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_13_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_13_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_55 <= {((core_pairCodeStage2_15_13_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_13_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_12_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_12_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_56 <= {((core_pairCodeStage2_1_15[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_15[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_1_14[0] ? core_sMinusStage2_1 : core_sPlusStage2_1) ^ (core_pairCodeStage2_1_14[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_4_14_regNextWhen <= core_pairCodeStage2_4_14;
      end
      if(ce) begin
        core_pairCodeStage2_4_15_regNextWhen <= core_pairCodeStage2_4_15;
      end
      if(ce) begin
        core_pairCodeStage2_5_14_regNextWhen <= core_pairCodeStage2_5_14;
      end
      if(ce) begin
        core_pairCodeStage2_5_15_regNextWhen <= core_pairCodeStage2_5_15;
      end
      if(ce) begin
        _zz_C_57 <= {((core_pairCodeStage2_5_15_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_15_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_5_14_regNextWhen[0] ? core_sMinusDelayed_5 : core_sPlusDelayed_5) ^ (core_pairCodeStage2_5_14_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_8_14_regNextWhen <= core_pairCodeStage2_8_14;
      end
      if(ce) begin
        core_pairCodeStage2_8_14_regNextWhen_regNextWhen <= core_pairCodeStage2_8_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_8_15_regNextWhen <= core_pairCodeStage2_8_15;
      end
      if(ce) begin
        core_pairCodeStage2_8_15_regNextWhen_regNextWhen <= core_pairCodeStage2_8_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_14_regNextWhen <= core_pairCodeStage2_9_14;
      end
      if(ce) begin
        core_pairCodeStage2_9_14_regNextWhen_regNextWhen <= core_pairCodeStage2_9_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_9_15_regNextWhen <= core_pairCodeStage2_9_15;
      end
      if(ce) begin
        core_pairCodeStage2_9_15_regNextWhen_regNextWhen <= core_pairCodeStage2_9_15_regNextWhen;
      end
      if(ce) begin
        _zz_C_58 <= {((core_pairCodeStage2_9_15_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_15_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_9_14_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_9 : core_sPlusDelayed_9) ^ (core_pairCodeStage2_9_14_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_12_14_regNextWhen <= core_pairCodeStage2_12_14;
      end
      if(ce) begin
        core_pairCodeStage2_12_14_regNextWhen_regNextWhen <= core_pairCodeStage2_12_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_14_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_15_regNextWhen <= core_pairCodeStage2_12_15;
      end
      if(ce) begin
        core_pairCodeStage2_12_15_regNextWhen_regNextWhen <= core_pairCodeStage2_12_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_12_15_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_12_15_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_14_regNextWhen <= core_pairCodeStage2_13_14;
      end
      if(ce) begin
        core_pairCodeStage2_13_14_regNextWhen_regNextWhen <= core_pairCodeStage2_13_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_14_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_15_regNextWhen <= core_pairCodeStage2_13_15;
      end
      if(ce) begin
        core_pairCodeStage2_13_15_regNextWhen_regNextWhen <= core_pairCodeStage2_13_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_13_15_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_13_15_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_59 <= {((core_pairCodeStage2_13_15_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_15_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_13_14_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_13 : core_sPlusDelayed_13) ^ (core_pairCodeStage2_13_14_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        _zz_C_60 <= {((core_pairCodeStage2_3_15[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_15[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_3_14[0] ? core_sMinusStage2_3 : core_sPlusStage2_3) ^ (core_pairCodeStage2_3_14[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_6_14_regNextWhen <= core_pairCodeStage2_6_14;
      end
      if(ce) begin
        core_pairCodeStage2_6_15_regNextWhen <= core_pairCodeStage2_6_15;
      end
      if(ce) begin
        core_pairCodeStage2_7_14_regNextWhen <= core_pairCodeStage2_7_14;
      end
      if(ce) begin
        core_pairCodeStage2_7_15_regNextWhen <= core_pairCodeStage2_7_15;
      end
      if(ce) begin
        _zz_C_61 <= {((core_pairCodeStage2_7_15_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_15_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_7_14_regNextWhen[0] ? core_sMinusDelayed_7 : core_sPlusDelayed_7) ^ (core_pairCodeStage2_7_14_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_10_14_regNextWhen <= core_pairCodeStage2_10_14;
      end
      if(ce) begin
        core_pairCodeStage2_10_14_regNextWhen_regNextWhen <= core_pairCodeStage2_10_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_10_15_regNextWhen <= core_pairCodeStage2_10_15;
      end
      if(ce) begin
        core_pairCodeStage2_10_15_regNextWhen_regNextWhen <= core_pairCodeStage2_10_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_14_regNextWhen <= core_pairCodeStage2_11_14;
      end
      if(ce) begin
        core_pairCodeStage2_11_14_regNextWhen_regNextWhen <= core_pairCodeStage2_11_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_11_15_regNextWhen <= core_pairCodeStage2_11_15;
      end
      if(ce) begin
        core_pairCodeStage2_11_15_regNextWhen_regNextWhen <= core_pairCodeStage2_11_15_regNextWhen;
      end
      if(ce) begin
        _zz_C_62 <= {((core_pairCodeStage2_11_15_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_15_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_11_14_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_11 : core_sPlusDelayed_11) ^ (core_pairCodeStage2_11_14_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(ce) begin
        core_pairCodeStage2_14_14_regNextWhen <= core_pairCodeStage2_14_14;
      end
      if(ce) begin
        core_pairCodeStage2_14_14_regNextWhen_regNextWhen <= core_pairCodeStage2_14_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_14_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_15_regNextWhen <= core_pairCodeStage2_14_15;
      end
      if(ce) begin
        core_pairCodeStage2_14_15_regNextWhen_regNextWhen <= core_pairCodeStage2_14_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_14_15_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_14_15_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_14_regNextWhen <= core_pairCodeStage2_15_14;
      end
      if(ce) begin
        core_pairCodeStage2_15_14_regNextWhen_regNextWhen <= core_pairCodeStage2_15_14_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_14_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_14_regNextWhen_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_15_regNextWhen <= core_pairCodeStage2_15_15;
      end
      if(ce) begin
        core_pairCodeStage2_15_15_regNextWhen_regNextWhen <= core_pairCodeStage2_15_15_regNextWhen;
      end
      if(ce) begin
        core_pairCodeStage2_15_15_regNextWhen_regNextWhen_regNextWhen <= core_pairCodeStage2_15_15_regNextWhen_regNextWhen;
      end
      if(ce) begin
        _zz_C_63 <= {((core_pairCodeStage2_15_15_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_15_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0)),((core_pairCodeStage2_15_14_regNextWhen_regNextWhen_regNextWhen[0] ? core_sMinusDelayed_15 : core_sPlusDelayed_15) ^ (core_pairCodeStage2_15_14_regNextWhen_regNextWhen_regNextWhen[1] ? 17'h1ffff : 17'h0))};
      end
      if(when_W1A16BinaryG256_l217) begin
        core_captured_0_0 <= core_dsps_0_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_1) begin
        core_captured_0_1 <= core_dsps_0_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_2) begin
        core_captured_1_0 <= core_dsps_0_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_3) begin
        core_captured_1_1 <= core_dsps_0_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_4) begin
        core_captured_2_0 <= core_dsps_1_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_5) begin
        core_captured_2_1 <= core_dsps_1_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_6) begin
        core_captured_3_0 <= core_dsps_1_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_7) begin
        core_captured_3_1 <= core_dsps_1_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_8) begin
        core_captured_4_0 <= core_dsps_2_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_9) begin
        core_captured_4_1 <= core_dsps_2_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_10) begin
        core_captured_5_0 <= core_dsps_2_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_11) begin
        core_captured_5_1 <= core_dsps_2_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_12) begin
        core_captured_6_0 <= core_dsps_3_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_13) begin
        core_captured_6_1 <= core_dsps_3_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_14) begin
        core_captured_7_0 <= core_dsps_3_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_15) begin
        core_captured_7_1 <= core_dsps_3_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_16) begin
        core_captured_8_0 <= core_dsps_4_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_17) begin
        core_captured_8_1 <= core_dsps_4_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_18) begin
        core_captured_9_0 <= core_dsps_4_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_19) begin
        core_captured_9_1 <= core_dsps_4_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_20) begin
        core_captured_10_0 <= core_dsps_5_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_21) begin
        core_captured_10_1 <= core_dsps_5_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_22) begin
        core_captured_11_0 <= core_dsps_5_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_23) begin
        core_captured_11_1 <= core_dsps_5_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_24) begin
        core_captured_12_0 <= core_dsps_6_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_25) begin
        core_captured_12_1 <= core_dsps_6_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_26) begin
        core_captured_13_0 <= core_dsps_6_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_27) begin
        core_captured_13_1 <= core_dsps_6_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_28) begin
        core_captured_14_0 <= core_dsps_7_0_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_29) begin
        core_captured_14_1 <= core_dsps_7_1_P[23 : 0];
      end
      if(when_W1A16BinaryG256_l217_30) begin
        core_captured_15_0 <= core_dsps_7_0_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l217_31) begin
        core_captured_15_1 <= core_dsps_7_1_P[47 : 24];
      end
      if(when_W1A16BinaryG256_l224) begin
        core_capNeg_0 <= core_negDone_0;
      end
      if(when_W1A16BinaryG256_l224_1) begin
        core_capNeg_1 <= core_negDone_1;
      end
      if(when_W1A16BinaryG256_l224_2) begin
        core_capNeg_2 <= core_negDone_2;
      end
      if(when_W1A16BinaryG256_l224_3) begin
        core_capNeg_3 <= core_negDone_3;
      end
      if(when_W1A16BinaryG256_l224_4) begin
        core_capNeg_4 <= core_negDone_4;
      end
      if(when_W1A16BinaryG256_l224_5) begin
        core_capNeg_5 <= core_negDone_5;
      end
      if(when_W1A16BinaryG256_l224_6) begin
        core_capNeg_6 <= core_negDone_6;
      end
      if(when_W1A16BinaryG256_l224_7) begin
        core_capNeg_7 <= core_negDone_7;
      end
      if(when_W1A16BinaryG256_l224_8) begin
        core_capNeg_8 <= core_negDone_8;
      end
      if(when_W1A16BinaryG256_l224_9) begin
        core_capNeg_9 <= core_negDone_9;
      end
      if(when_W1A16BinaryG256_l224_10) begin
        core_capNeg_10 <= core_negDone_10;
      end
      if(when_W1A16BinaryG256_l224_11) begin
        core_capNeg_11 <= core_negDone_11;
      end
      if(when_W1A16BinaryG256_l224_12) begin
        core_capNeg_12 <= core_negDone_12;
      end
      if(when_W1A16BinaryG256_l224_13) begin
        core_capNeg_13 <= core_negDone_13;
      end
      if(when_W1A16BinaryG256_l224_14) begin
        core_capNeg_14 <= core_negDone_14;
      end
      if(when_W1A16BinaryG256_l224_15) begin
        core_capNeg_15 <= core_negDone_15;
      end
      if(ce) begin
        core_capValid <= core_captureEnable;
      end
      if(ce) begin
        core_outValidReg <= core_capValid;
      end
      if(when_W1A16BinaryG256_l235) begin
        core_outData_0 <= (_zz_core_outData_0 + _zz_core_outData_0_1);
      end
      if(when_W1A16BinaryG256_l235_1) begin
        core_outData_1 <= (_zz_core_outData_1 + _zz_core_outData_1_1);
      end
      if(when_W1A16BinaryG256_l235_2) begin
        core_outData_2 <= (_zz_core_outData_2 + _zz_core_outData_2_1);
      end
      if(when_W1A16BinaryG256_l235_3) begin
        core_outData_3 <= (_zz_core_outData_3 + _zz_core_outData_3_1);
      end
      if(when_W1A16BinaryG256_l235_4) begin
        core_outData_4 <= (_zz_core_outData_4 + _zz_core_outData_4_1);
      end
      if(when_W1A16BinaryG256_l235_5) begin
        core_outData_5 <= (_zz_core_outData_5 + _zz_core_outData_5_1);
      end
      if(when_W1A16BinaryG256_l235_6) begin
        core_outData_6 <= (_zz_core_outData_6 + _zz_core_outData_6_1);
      end
      if(when_W1A16BinaryG256_l235_7) begin
        core_outData_7 <= (_zz_core_outData_7 + _zz_core_outData_7_1);
      end
      if(when_W1A16BinaryG256_l235_8) begin
        core_outData_8 <= (_zz_core_outData_8 + _zz_core_outData_8_1);
      end
      if(when_W1A16BinaryG256_l235_9) begin
        core_outData_9 <= (_zz_core_outData_9 + _zz_core_outData_9_1);
      end
      if(when_W1A16BinaryG256_l235_10) begin
        core_outData_10 <= (_zz_core_outData_10 + _zz_core_outData_10_1);
      end
      if(when_W1A16BinaryG256_l235_11) begin
        core_outData_11 <= (_zz_core_outData_11 + _zz_core_outData_11_1);
      end
      if(when_W1A16BinaryG256_l235_12) begin
        core_outData_12 <= (_zz_core_outData_12 + _zz_core_outData_12_1);
      end
      if(when_W1A16BinaryG256_l235_13) begin
        core_outData_13 <= (_zz_core_outData_13 + _zz_core_outData_13_1);
      end
      if(when_W1A16BinaryG256_l235_14) begin
        core_outData_14 <= (_zz_core_outData_14 + _zz_core_outData_14_1);
      end
      if(when_W1A16BinaryG256_l235_15) begin
        core_outData_15 <= (_zz_core_outData_15 + _zz_core_outData_15_1);
      end
    end
  end

  always @(posedge clk) begin
    if(ce) begin
      _zz_core_negDone_0 <= (_zz__zz_core_negDone_0 + _zz__zz_core_negDone_0_30);
    end
    if(ce) begin
      _zz_core_negDone_0_2 <= _zz_core_negDone_0_1;
    end
    if(ce) begin
      _zz_core_negDone_0_3 <= _zz_core_negDone_0_2;
    end
    if(ce) begin
      _zz_core_negDone_0_4 <= _zz_core_negDone_0_3;
    end
    if(ce) begin
      core_negDone_0 <= _zz_core_negDone_0_4;
    end
    if(ce) begin
      _zz_core_negDone_1 <= (_zz__zz_core_negDone_1 + _zz__zz_core_negDone_1_30);
    end
    if(ce) begin
      _zz_core_negDone_1_2 <= _zz_core_negDone_1_1;
    end
    if(ce) begin
      _zz_core_negDone_1_3 <= _zz_core_negDone_1_2;
    end
    if(ce) begin
      _zz_core_negDone_1_4 <= _zz_core_negDone_1_3;
    end
    if(ce) begin
      core_negDone_1 <= _zz_core_negDone_1_4;
    end
    if(ce) begin
      _zz_core_negDone_2 <= (_zz__zz_core_negDone_2 + _zz__zz_core_negDone_2_30);
    end
    if(ce) begin
      _zz_core_negDone_2_2 <= _zz_core_negDone_2_1;
    end
    if(ce) begin
      _zz_core_negDone_2_3 <= _zz_core_negDone_2_2;
    end
    if(ce) begin
      _zz_core_negDone_2_4 <= _zz_core_negDone_2_3;
    end
    if(ce) begin
      core_negDone_2 <= _zz_core_negDone_2_4;
    end
    if(ce) begin
      _zz_core_negDone_3 <= (_zz__zz_core_negDone_3 + _zz__zz_core_negDone_3_30);
    end
    if(ce) begin
      _zz_core_negDone_3_2 <= _zz_core_negDone_3_1;
    end
    if(ce) begin
      _zz_core_negDone_3_3 <= _zz_core_negDone_3_2;
    end
    if(ce) begin
      _zz_core_negDone_3_4 <= _zz_core_negDone_3_3;
    end
    if(ce) begin
      core_negDone_3 <= _zz_core_negDone_3_4;
    end
    if(ce) begin
      _zz_core_negDone_4 <= (_zz__zz_core_negDone_4 + _zz__zz_core_negDone_4_30);
    end
    if(ce) begin
      _zz_core_negDone_4_2 <= _zz_core_negDone_4_1;
    end
    if(ce) begin
      _zz_core_negDone_4_3 <= _zz_core_negDone_4_2;
    end
    if(ce) begin
      _zz_core_negDone_4_4 <= _zz_core_negDone_4_3;
    end
    if(ce) begin
      core_negDone_4 <= _zz_core_negDone_4_4;
    end
    if(ce) begin
      _zz_core_negDone_5 <= (_zz__zz_core_negDone_5 + _zz__zz_core_negDone_5_30);
    end
    if(ce) begin
      _zz_core_negDone_5_2 <= _zz_core_negDone_5_1;
    end
    if(ce) begin
      _zz_core_negDone_5_3 <= _zz_core_negDone_5_2;
    end
    if(ce) begin
      _zz_core_negDone_5_4 <= _zz_core_negDone_5_3;
    end
    if(ce) begin
      core_negDone_5 <= _zz_core_negDone_5_4;
    end
    if(ce) begin
      _zz_core_negDone_6 <= (_zz__zz_core_negDone_6 + _zz__zz_core_negDone_6_30);
    end
    if(ce) begin
      _zz_core_negDone_6_2 <= _zz_core_negDone_6_1;
    end
    if(ce) begin
      _zz_core_negDone_6_3 <= _zz_core_negDone_6_2;
    end
    if(ce) begin
      _zz_core_negDone_6_4 <= _zz_core_negDone_6_3;
    end
    if(ce) begin
      core_negDone_6 <= _zz_core_negDone_6_4;
    end
    if(ce) begin
      _zz_core_negDone_7 <= (_zz__zz_core_negDone_7 + _zz__zz_core_negDone_7_30);
    end
    if(ce) begin
      _zz_core_negDone_7_2 <= _zz_core_negDone_7_1;
    end
    if(ce) begin
      _zz_core_negDone_7_3 <= _zz_core_negDone_7_2;
    end
    if(ce) begin
      _zz_core_negDone_7_4 <= _zz_core_negDone_7_3;
    end
    if(ce) begin
      core_negDone_7 <= _zz_core_negDone_7_4;
    end
    if(ce) begin
      _zz_core_negDone_8 <= (_zz__zz_core_negDone_8 + _zz__zz_core_negDone_8_30);
    end
    if(ce) begin
      _zz_core_negDone_8_2 <= _zz_core_negDone_8_1;
    end
    if(ce) begin
      _zz_core_negDone_8_3 <= _zz_core_negDone_8_2;
    end
    if(ce) begin
      _zz_core_negDone_8_4 <= _zz_core_negDone_8_3;
    end
    if(ce) begin
      core_negDone_8 <= _zz_core_negDone_8_4;
    end
    if(ce) begin
      _zz_core_negDone_9 <= (_zz__zz_core_negDone_9 + _zz__zz_core_negDone_9_30);
    end
    if(ce) begin
      _zz_core_negDone_9_2 <= _zz_core_negDone_9_1;
    end
    if(ce) begin
      _zz_core_negDone_9_3 <= _zz_core_negDone_9_2;
    end
    if(ce) begin
      _zz_core_negDone_9_4 <= _zz_core_negDone_9_3;
    end
    if(ce) begin
      core_negDone_9 <= _zz_core_negDone_9_4;
    end
    if(ce) begin
      _zz_core_negDone_10 <= (_zz__zz_core_negDone_10 + _zz__zz_core_negDone_10_30);
    end
    if(ce) begin
      _zz_core_negDone_10_2 <= _zz_core_negDone_10_1;
    end
    if(ce) begin
      _zz_core_negDone_10_3 <= _zz_core_negDone_10_2;
    end
    if(ce) begin
      _zz_core_negDone_10_4 <= _zz_core_negDone_10_3;
    end
    if(ce) begin
      core_negDone_10 <= _zz_core_negDone_10_4;
    end
    if(ce) begin
      _zz_core_negDone_11 <= (_zz__zz_core_negDone_11 + _zz__zz_core_negDone_11_30);
    end
    if(ce) begin
      _zz_core_negDone_11_2 <= _zz_core_negDone_11_1;
    end
    if(ce) begin
      _zz_core_negDone_11_3 <= _zz_core_negDone_11_2;
    end
    if(ce) begin
      _zz_core_negDone_11_4 <= _zz_core_negDone_11_3;
    end
    if(ce) begin
      core_negDone_11 <= _zz_core_negDone_11_4;
    end
    if(ce) begin
      _zz_core_negDone_12 <= (_zz__zz_core_negDone_12 + _zz__zz_core_negDone_12_30);
    end
    if(ce) begin
      _zz_core_negDone_12_2 <= _zz_core_negDone_12_1;
    end
    if(ce) begin
      _zz_core_negDone_12_3 <= _zz_core_negDone_12_2;
    end
    if(ce) begin
      _zz_core_negDone_12_4 <= _zz_core_negDone_12_3;
    end
    if(ce) begin
      core_negDone_12 <= _zz_core_negDone_12_4;
    end
    if(ce) begin
      _zz_core_negDone_13 <= (_zz__zz_core_negDone_13 + _zz__zz_core_negDone_13_30);
    end
    if(ce) begin
      _zz_core_negDone_13_2 <= _zz_core_negDone_13_1;
    end
    if(ce) begin
      _zz_core_negDone_13_3 <= _zz_core_negDone_13_2;
    end
    if(ce) begin
      _zz_core_negDone_13_4 <= _zz_core_negDone_13_3;
    end
    if(ce) begin
      core_negDone_13 <= _zz_core_negDone_13_4;
    end
    if(ce) begin
      _zz_core_negDone_14 <= (_zz__zz_core_negDone_14 + _zz__zz_core_negDone_14_30);
    end
    if(ce) begin
      _zz_core_negDone_14_2 <= _zz_core_negDone_14_1;
    end
    if(ce) begin
      _zz_core_negDone_14_3 <= _zz_core_negDone_14_2;
    end
    if(ce) begin
      _zz_core_negDone_14_4 <= _zz_core_negDone_14_3;
    end
    if(ce) begin
      core_negDone_14 <= _zz_core_negDone_14_4;
    end
    if(ce) begin
      _zz_core_negDone_15 <= (_zz__zz_core_negDone_15 + _zz__zz_core_negDone_15_30);
    end
    if(ce) begin
      _zz_core_negDone_15_2 <= _zz_core_negDone_15_1;
    end
    if(ce) begin
      _zz_core_negDone_15_3 <= _zz_core_negDone_15_2;
    end
    if(ce) begin
      _zz_core_negDone_15_4 <= _zz_core_negDone_15_3;
    end
    if(ce) begin
      core_negDone_15 <= _zz_core_negDone_15_4;
    end
  end


endmodule
