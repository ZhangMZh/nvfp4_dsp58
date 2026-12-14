// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : w3a16_gptq_g128_core
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module w3a16_gptq_g128_core (
  input  wire          clk,
  input  wire          rst,
  input  wire          ce,
  input  wire          in_valid,
  input  wire [255:0]  in_act,
  input  wire [383:0]  in_weight,
  output wire          out_valid,
  output wire [199:0]  out_data
);

  wire       [33:0]   dsp58Mac_A;
  wire       [23:0]   dsp58Mac_B;
  wire       [33:0]   dsp58Mac_1_A;
  wire       [23:0]   dsp58Mac_1_B;
  wire       [33:0]   dsp58Mac_2_A;
  wire       [23:0]   dsp58Mac_2_B;
  wire       [33:0]   core_dsps_0_0_A;
  wire       [23:0]   core_dsps_0_0_B;
  wire       [8:0]    core_dsps_0_0_OPMODE;
  wire       [33:0]   dsp58Mac_3_A;
  wire       [23:0]   dsp58Mac_3_B;
  wire       [33:0]   dsp58Mac_4_A;
  wire       [23:0]   dsp58Mac_4_B;
  wire       [33:0]   dsp58Mac_5_A;
  wire       [23:0]   dsp58Mac_5_B;
  wire       [33:0]   core_dsps_0_1_A;
  wire       [23:0]   core_dsps_0_1_B;
  wire       [8:0]    core_dsps_0_1_OPMODE;
  wire       [33:0]   dsp58Mac_6_A;
  wire       [23:0]   dsp58Mac_6_B;
  wire       [33:0]   dsp58Mac_7_A;
  wire       [23:0]   dsp58Mac_7_B;
  wire       [33:0]   dsp58Mac_8_A;
  wire       [23:0]   dsp58Mac_8_B;
  wire       [33:0]   core_dsps_0_2_A;
  wire       [23:0]   core_dsps_0_2_B;
  wire       [8:0]    core_dsps_0_2_OPMODE;
  wire       [33:0]   dsp58Mac_9_A;
  wire       [23:0]   dsp58Mac_9_B;
  wire       [33:0]   dsp58Mac_10_A;
  wire       [23:0]   dsp58Mac_10_B;
  wire       [33:0]   dsp58Mac_11_A;
  wire       [23:0]   dsp58Mac_11_B;
  wire       [33:0]   core_dsps_0_3_A;
  wire       [23:0]   core_dsps_0_3_B;
  wire       [8:0]    core_dsps_0_3_OPMODE;
  wire       [33:0]   dsp58Mac_12_A;
  wire       [23:0]   dsp58Mac_12_B;
  wire       [33:0]   dsp58Mac_13_A;
  wire       [23:0]   dsp58Mac_13_B;
  wire       [33:0]   dsp58Mac_14_A;
  wire       [23:0]   dsp58Mac_14_B;
  wire       [33:0]   core_dsps_1_0_A;
  wire       [23:0]   core_dsps_1_0_B;
  wire       [8:0]    core_dsps_1_0_OPMODE;
  wire       [33:0]   dsp58Mac_15_A;
  wire       [23:0]   dsp58Mac_15_B;
  wire       [33:0]   dsp58Mac_16_A;
  wire       [23:0]   dsp58Mac_16_B;
  wire       [33:0]   dsp58Mac_17_A;
  wire       [23:0]   dsp58Mac_17_B;
  wire       [33:0]   core_dsps_1_1_A;
  wire       [23:0]   core_dsps_1_1_B;
  wire       [8:0]    core_dsps_1_1_OPMODE;
  wire       [33:0]   dsp58Mac_18_A;
  wire       [23:0]   dsp58Mac_18_B;
  wire       [33:0]   dsp58Mac_19_A;
  wire       [23:0]   dsp58Mac_19_B;
  wire       [33:0]   dsp58Mac_20_A;
  wire       [23:0]   dsp58Mac_20_B;
  wire       [33:0]   core_dsps_1_2_A;
  wire       [23:0]   core_dsps_1_2_B;
  wire       [8:0]    core_dsps_1_2_OPMODE;
  wire       [33:0]   dsp58Mac_21_A;
  wire       [23:0]   dsp58Mac_21_B;
  wire       [33:0]   dsp58Mac_22_A;
  wire       [23:0]   dsp58Mac_22_B;
  wire       [33:0]   dsp58Mac_23_A;
  wire       [23:0]   dsp58Mac_23_B;
  wire       [33:0]   core_dsps_1_3_A;
  wire       [23:0]   core_dsps_1_3_B;
  wire       [8:0]    core_dsps_1_3_OPMODE;
  wire       [33:0]   dsp58Mac_24_A;
  wire       [23:0]   dsp58Mac_24_B;
  wire       [33:0]   dsp58Mac_25_A;
  wire       [23:0]   dsp58Mac_25_B;
  wire       [33:0]   dsp58Mac_26_A;
  wire       [23:0]   dsp58Mac_26_B;
  wire       [33:0]   core_dsps_2_0_A;
  wire       [23:0]   core_dsps_2_0_B;
  wire       [8:0]    core_dsps_2_0_OPMODE;
  wire       [33:0]   dsp58Mac_27_A;
  wire       [23:0]   dsp58Mac_27_B;
  wire       [33:0]   dsp58Mac_28_A;
  wire       [23:0]   dsp58Mac_28_B;
  wire       [33:0]   dsp58Mac_29_A;
  wire       [23:0]   dsp58Mac_29_B;
  wire       [33:0]   core_dsps_2_1_A;
  wire       [23:0]   core_dsps_2_1_B;
  wire       [8:0]    core_dsps_2_1_OPMODE;
  wire       [33:0]   dsp58Mac_30_A;
  wire       [23:0]   dsp58Mac_30_B;
  wire       [33:0]   dsp58Mac_31_A;
  wire       [23:0]   dsp58Mac_31_B;
  wire       [33:0]   dsp58Mac_32_A;
  wire       [23:0]   dsp58Mac_32_B;
  wire       [33:0]   core_dsps_2_2_A;
  wire       [23:0]   core_dsps_2_2_B;
  wire       [8:0]    core_dsps_2_2_OPMODE;
  wire       [33:0]   dsp58Mac_33_A;
  wire       [23:0]   dsp58Mac_33_B;
  wire       [33:0]   dsp58Mac_34_A;
  wire       [23:0]   dsp58Mac_34_B;
  wire       [33:0]   dsp58Mac_35_A;
  wire       [23:0]   dsp58Mac_35_B;
  wire       [33:0]   core_dsps_2_3_A;
  wire       [23:0]   core_dsps_2_3_B;
  wire       [8:0]    core_dsps_2_3_OPMODE;
  wire       [33:0]   dsp58Mac_36_A;
  wire       [23:0]   dsp58Mac_36_B;
  wire       [33:0]   dsp58Mac_37_A;
  wire       [23:0]   dsp58Mac_37_B;
  wire       [33:0]   dsp58Mac_38_A;
  wire       [23:0]   dsp58Mac_38_B;
  wire       [33:0]   core_dsps_3_0_A;
  wire       [23:0]   core_dsps_3_0_B;
  wire       [8:0]    core_dsps_3_0_OPMODE;
  wire       [33:0]   dsp58Mac_39_A;
  wire       [23:0]   dsp58Mac_39_B;
  wire       [33:0]   dsp58Mac_40_A;
  wire       [23:0]   dsp58Mac_40_B;
  wire       [33:0]   dsp58Mac_41_A;
  wire       [23:0]   dsp58Mac_41_B;
  wire       [33:0]   core_dsps_3_1_A;
  wire       [23:0]   core_dsps_3_1_B;
  wire       [8:0]    core_dsps_3_1_OPMODE;
  wire       [33:0]   dsp58Mac_42_A;
  wire       [23:0]   dsp58Mac_42_B;
  wire       [33:0]   dsp58Mac_43_A;
  wire       [23:0]   dsp58Mac_43_B;
  wire       [33:0]   dsp58Mac_44_A;
  wire       [23:0]   dsp58Mac_44_B;
  wire       [33:0]   core_dsps_3_2_A;
  wire       [23:0]   core_dsps_3_2_B;
  wire       [8:0]    core_dsps_3_2_OPMODE;
  wire       [33:0]   dsp58Mac_45_A;
  wire       [23:0]   dsp58Mac_45_B;
  wire       [33:0]   dsp58Mac_46_A;
  wire       [23:0]   dsp58Mac_46_B;
  wire       [33:0]   dsp58Mac_47_A;
  wire       [23:0]   dsp58Mac_47_B;
  wire       [33:0]   core_dsps_3_3_A;
  wire       [23:0]   core_dsps_3_3_B;
  wire       [8:0]    core_dsps_3_3_OPMODE;
  wire       [57:0]   dsp58Mac_P;
  wire       [57:0]   dsp58Mac_PCOUT;
  wire       [57:0]   dsp58Mac_1_P;
  wire       [57:0]   dsp58Mac_1_PCOUT;
  wire       [57:0]   dsp58Mac_2_P;
  wire       [57:0]   dsp58Mac_2_PCOUT;
  wire       [57:0]   core_dsps_0_0_P;
  wire       [57:0]   core_dsps_0_0_PCOUT;
  wire       [57:0]   dsp58Mac_3_P;
  wire       [57:0]   dsp58Mac_3_PCOUT;
  wire       [57:0]   dsp58Mac_4_P;
  wire       [57:0]   dsp58Mac_4_PCOUT;
  wire       [57:0]   dsp58Mac_5_P;
  wire       [57:0]   dsp58Mac_5_PCOUT;
  wire       [57:0]   core_dsps_0_1_P;
  wire       [57:0]   core_dsps_0_1_PCOUT;
  wire       [57:0]   dsp58Mac_6_P;
  wire       [57:0]   dsp58Mac_6_PCOUT;
  wire       [57:0]   dsp58Mac_7_P;
  wire       [57:0]   dsp58Mac_7_PCOUT;
  wire       [57:0]   dsp58Mac_8_P;
  wire       [57:0]   dsp58Mac_8_PCOUT;
  wire       [57:0]   core_dsps_0_2_P;
  wire       [57:0]   core_dsps_0_2_PCOUT;
  wire       [57:0]   dsp58Mac_9_P;
  wire       [57:0]   dsp58Mac_9_PCOUT;
  wire       [57:0]   dsp58Mac_10_P;
  wire       [57:0]   dsp58Mac_10_PCOUT;
  wire       [57:0]   dsp58Mac_11_P;
  wire       [57:0]   dsp58Mac_11_PCOUT;
  wire       [57:0]   core_dsps_0_3_P;
  wire       [57:0]   core_dsps_0_3_PCOUT;
  wire       [57:0]   dsp58Mac_12_P;
  wire       [57:0]   dsp58Mac_12_PCOUT;
  wire       [57:0]   dsp58Mac_13_P;
  wire       [57:0]   dsp58Mac_13_PCOUT;
  wire       [57:0]   dsp58Mac_14_P;
  wire       [57:0]   dsp58Mac_14_PCOUT;
  wire       [57:0]   core_dsps_1_0_P;
  wire       [57:0]   core_dsps_1_0_PCOUT;
  wire       [57:0]   dsp58Mac_15_P;
  wire       [57:0]   dsp58Mac_15_PCOUT;
  wire       [57:0]   dsp58Mac_16_P;
  wire       [57:0]   dsp58Mac_16_PCOUT;
  wire       [57:0]   dsp58Mac_17_P;
  wire       [57:0]   dsp58Mac_17_PCOUT;
  wire       [57:0]   core_dsps_1_1_P;
  wire       [57:0]   core_dsps_1_1_PCOUT;
  wire       [57:0]   dsp58Mac_18_P;
  wire       [57:0]   dsp58Mac_18_PCOUT;
  wire       [57:0]   dsp58Mac_19_P;
  wire       [57:0]   dsp58Mac_19_PCOUT;
  wire       [57:0]   dsp58Mac_20_P;
  wire       [57:0]   dsp58Mac_20_PCOUT;
  wire       [57:0]   core_dsps_1_2_P;
  wire       [57:0]   core_dsps_1_2_PCOUT;
  wire       [57:0]   dsp58Mac_21_P;
  wire       [57:0]   dsp58Mac_21_PCOUT;
  wire       [57:0]   dsp58Mac_22_P;
  wire       [57:0]   dsp58Mac_22_PCOUT;
  wire       [57:0]   dsp58Mac_23_P;
  wire       [57:0]   dsp58Mac_23_PCOUT;
  wire       [57:0]   core_dsps_1_3_P;
  wire       [57:0]   core_dsps_1_3_PCOUT;
  wire       [57:0]   dsp58Mac_24_P;
  wire       [57:0]   dsp58Mac_24_PCOUT;
  wire       [57:0]   dsp58Mac_25_P;
  wire       [57:0]   dsp58Mac_25_PCOUT;
  wire       [57:0]   dsp58Mac_26_P;
  wire       [57:0]   dsp58Mac_26_PCOUT;
  wire       [57:0]   core_dsps_2_0_P;
  wire       [57:0]   core_dsps_2_0_PCOUT;
  wire       [57:0]   dsp58Mac_27_P;
  wire       [57:0]   dsp58Mac_27_PCOUT;
  wire       [57:0]   dsp58Mac_28_P;
  wire       [57:0]   dsp58Mac_28_PCOUT;
  wire       [57:0]   dsp58Mac_29_P;
  wire       [57:0]   dsp58Mac_29_PCOUT;
  wire       [57:0]   core_dsps_2_1_P;
  wire       [57:0]   core_dsps_2_1_PCOUT;
  wire       [57:0]   dsp58Mac_30_P;
  wire       [57:0]   dsp58Mac_30_PCOUT;
  wire       [57:0]   dsp58Mac_31_P;
  wire       [57:0]   dsp58Mac_31_PCOUT;
  wire       [57:0]   dsp58Mac_32_P;
  wire       [57:0]   dsp58Mac_32_PCOUT;
  wire       [57:0]   core_dsps_2_2_P;
  wire       [57:0]   core_dsps_2_2_PCOUT;
  wire       [57:0]   dsp58Mac_33_P;
  wire       [57:0]   dsp58Mac_33_PCOUT;
  wire       [57:0]   dsp58Mac_34_P;
  wire       [57:0]   dsp58Mac_34_PCOUT;
  wire       [57:0]   dsp58Mac_35_P;
  wire       [57:0]   dsp58Mac_35_PCOUT;
  wire       [57:0]   core_dsps_2_3_P;
  wire       [57:0]   core_dsps_2_3_PCOUT;
  wire       [57:0]   dsp58Mac_36_P;
  wire       [57:0]   dsp58Mac_36_PCOUT;
  wire       [57:0]   dsp58Mac_37_P;
  wire       [57:0]   dsp58Mac_37_PCOUT;
  wire       [57:0]   dsp58Mac_38_P;
  wire       [57:0]   dsp58Mac_38_PCOUT;
  wire       [57:0]   core_dsps_3_0_P;
  wire       [57:0]   core_dsps_3_0_PCOUT;
  wire       [57:0]   dsp58Mac_39_P;
  wire       [57:0]   dsp58Mac_39_PCOUT;
  wire       [57:0]   dsp58Mac_40_P;
  wire       [57:0]   dsp58Mac_40_PCOUT;
  wire       [57:0]   dsp58Mac_41_P;
  wire       [57:0]   dsp58Mac_41_PCOUT;
  wire       [57:0]   core_dsps_3_1_P;
  wire       [57:0]   core_dsps_3_1_PCOUT;
  wire       [57:0]   dsp58Mac_42_P;
  wire       [57:0]   dsp58Mac_42_PCOUT;
  wire       [57:0]   dsp58Mac_43_P;
  wire       [57:0]   dsp58Mac_43_PCOUT;
  wire       [57:0]   dsp58Mac_44_P;
  wire       [57:0]   dsp58Mac_44_PCOUT;
  wire       [57:0]   core_dsps_3_2_P;
  wire       [57:0]   core_dsps_3_2_PCOUT;
  wire       [57:0]   dsp58Mac_45_P;
  wire       [57:0]   dsp58Mac_45_PCOUT;
  wire       [57:0]   dsp58Mac_46_P;
  wire       [57:0]   dsp58Mac_46_PCOUT;
  wire       [57:0]   dsp58Mac_47_P;
  wire       [57:0]   dsp58Mac_47_PCOUT;
  wire       [57:0]   core_dsps_3_3_P;
  wire       [57:0]   core_dsps_3_3_PCOUT;
  wire       [3:0]    _zz__zz_A_3;
  wire       [3:0]    _zz__zz_A_3_1;
  wire       [3:0]    _zz__zz_A_3_2;
  wire       [3:0]    _zz__zz_A_7;
  wire       [3:0]    _zz__zz_A_7_1;
  wire       [3:0]    _zz__zz_A_7_2;
  wire       [3:0]    _zz__zz_A_11;
  wire       [3:0]    _zz__zz_A_11_1;
  wire       [3:0]    _zz__zz_A_11_2;
  wire       [3:0]    _zz__zz_A_15;
  wire       [3:0]    _zz__zz_A_15_1;
  wire       [3:0]    _zz__zz_A_15_2;
  wire       [3:0]    _zz__zz_A_19;
  wire       [3:0]    _zz__zz_A_19_1;
  wire       [3:0]    _zz__zz_A_19_2;
  wire       [3:0]    _zz__zz_A_23;
  wire       [3:0]    _zz__zz_A_23_1;
  wire       [3:0]    _zz__zz_A_23_2;
  wire       [3:0]    _zz__zz_A_27;
  wire       [3:0]    _zz__zz_A_27_1;
  wire       [3:0]    _zz__zz_A_27_2;
  wire       [3:0]    _zz__zz_A_31;
  wire       [3:0]    _zz__zz_A_31_1;
  wire       [3:0]    _zz__zz_A_31_2;
  wire       [3:0]    _zz__zz_A_35;
  wire       [3:0]    _zz__zz_A_35_1;
  wire       [3:0]    _zz__zz_A_35_2;
  wire       [3:0]    _zz__zz_A_39;
  wire       [3:0]    _zz__zz_A_39_1;
  wire       [3:0]    _zz__zz_A_39_2;
  wire       [3:0]    _zz__zz_A_43;
  wire       [3:0]    _zz__zz_A_43_1;
  wire       [3:0]    _zz__zz_A_43_2;
  wire       [3:0]    _zz__zz_A_47;
  wire       [3:0]    _zz__zz_A_47_1;
  wire       [3:0]    _zz__zz_A_47_2;
  wire       [3:0]    _zz__zz_A_51;
  wire       [3:0]    _zz__zz_A_51_1;
  wire       [3:0]    _zz__zz_A_51_2;
  wire       [3:0]    _zz__zz_A_55;
  wire       [3:0]    _zz__zz_A_55_1;
  wire       [3:0]    _zz__zz_A_55_2;
  wire       [3:0]    _zz__zz_A_59;
  wire       [3:0]    _zz__zz_A_59_1;
  wire       [3:0]    _zz__zz_A_59_2;
  wire       [3:0]    _zz__zz_A_63;
  wire       [3:0]    _zz__zz_A_63_1;
  wire       [3:0]    _zz__zz_A_63_2;
  wire       [3:0]    _zz__zz_A_67;
  wire       [3:0]    _zz__zz_A_67_1;
  wire       [3:0]    _zz__zz_A_67_2;
  wire       [3:0]    _zz__zz_A_71;
  wire       [3:0]    _zz__zz_A_71_1;
  wire       [3:0]    _zz__zz_A_71_2;
  wire       [3:0]    _zz__zz_A_75;
  wire       [3:0]    _zz__zz_A_75_1;
  wire       [3:0]    _zz__zz_A_75_2;
  wire       [3:0]    _zz__zz_A_79;
  wire       [3:0]    _zz__zz_A_79_1;
  wire       [3:0]    _zz__zz_A_79_2;
  wire       [3:0]    _zz__zz_A_83;
  wire       [3:0]    _zz__zz_A_83_1;
  wire       [3:0]    _zz__zz_A_83_2;
  wire       [3:0]    _zz__zz_A_87;
  wire       [3:0]    _zz__zz_A_87_1;
  wire       [3:0]    _zz__zz_A_87_2;
  wire       [3:0]    _zz__zz_A_91;
  wire       [3:0]    _zz__zz_A_91_1;
  wire       [3:0]    _zz__zz_A_91_2;
  wire       [3:0]    _zz__zz_A_95;
  wire       [3:0]    _zz__zz_A_95_1;
  wire       [3:0]    _zz__zz_A_95_2;
  wire       [3:0]    _zz__zz_A_99;
  wire       [3:0]    _zz__zz_A_99_1;
  wire       [3:0]    _zz__zz_A_99_2;
  wire       [3:0]    _zz__zz_A_103;
  wire       [3:0]    _zz__zz_A_103_1;
  wire       [3:0]    _zz__zz_A_103_2;
  wire       [3:0]    _zz__zz_A_107;
  wire       [3:0]    _zz__zz_A_107_1;
  wire       [3:0]    _zz__zz_A_107_2;
  wire       [3:0]    _zz__zz_A_111;
  wire       [3:0]    _zz__zz_A_111_1;
  wire       [3:0]    _zz__zz_A_111_2;
  wire       [3:0]    _zz__zz_A_115;
  wire       [3:0]    _zz__zz_A_115_1;
  wire       [3:0]    _zz__zz_A_115_2;
  wire       [3:0]    _zz__zz_A_119;
  wire       [3:0]    _zz__zz_A_119_1;
  wire       [3:0]    _zz__zz_A_119_2;
  wire       [3:0]    _zz__zz_A_123;
  wire       [3:0]    _zz__zz_A_123_1;
  wire       [3:0]    _zz__zz_A_123_2;
  wire       [3:0]    _zz__zz_A_127;
  wire       [3:0]    _zz__zz_A_127_1;
  wire       [3:0]    _zz__zz_A_127_2;
  wire       [3:0]    _zz__zz_A_131;
  wire       [3:0]    _zz__zz_A_131_1;
  wire       [3:0]    _zz__zz_A_131_2;
  wire       [3:0]    _zz__zz_A_135;
  wire       [3:0]    _zz__zz_A_135_1;
  wire       [3:0]    _zz__zz_A_135_2;
  wire       [3:0]    _zz__zz_A_139;
  wire       [3:0]    _zz__zz_A_139_1;
  wire       [3:0]    _zz__zz_A_139_2;
  wire       [3:0]    _zz__zz_A_143;
  wire       [3:0]    _zz__zz_A_143_1;
  wire       [3:0]    _zz__zz_A_143_2;
  wire       [3:0]    _zz__zz_A_147;
  wire       [3:0]    _zz__zz_A_147_1;
  wire       [3:0]    _zz__zz_A_147_2;
  wire       [3:0]    _zz__zz_A_151;
  wire       [3:0]    _zz__zz_A_151_1;
  wire       [3:0]    _zz__zz_A_151_2;
  wire       [3:0]    _zz__zz_A_155;
  wire       [3:0]    _zz__zz_A_155_1;
  wire       [3:0]    _zz__zz_A_155_2;
  wire       [3:0]    _zz__zz_A_159;
  wire       [3:0]    _zz__zz_A_159_1;
  wire       [3:0]    _zz__zz_A_159_2;
  wire       [3:0]    _zz__zz_A_163;
  wire       [3:0]    _zz__zz_A_163_1;
  wire       [3:0]    _zz__zz_A_163_2;
  wire       [3:0]    _zz__zz_A_167;
  wire       [3:0]    _zz__zz_A_167_1;
  wire       [3:0]    _zz__zz_A_167_2;
  wire       [3:0]    _zz__zz_A_171;
  wire       [3:0]    _zz__zz_A_171_1;
  wire       [3:0]    _zz__zz_A_171_2;
  wire       [3:0]    _zz__zz_A_175;
  wire       [3:0]    _zz__zz_A_175_1;
  wire       [3:0]    _zz__zz_A_175_2;
  wire       [3:0]    _zz__zz_A_179;
  wire       [3:0]    _zz__zz_A_179_1;
  wire       [3:0]    _zz__zz_A_179_2;
  wire       [3:0]    _zz__zz_A_183;
  wire       [3:0]    _zz__zz_A_183_1;
  wire       [3:0]    _zz__zz_A_183_2;
  wire       [3:0]    _zz__zz_A_187;
  wire       [3:0]    _zz__zz_A_187_1;
  wire       [3:0]    _zz__zz_A_187_2;
  wire       [3:0]    _zz__zz_A_191;
  wire       [3:0]    _zz__zz_A_191_1;
  wire       [3:0]    _zz__zz_A_191_2;
  wire       [3:0]    _zz__zz_A_195;
  wire       [3:0]    _zz__zz_A_195_1;
  wire       [3:0]    _zz__zz_A_195_2;
  wire       [3:0]    _zz__zz_A_199;
  wire       [3:0]    _zz__zz_A_199_1;
  wire       [3:0]    _zz__zz_A_199_2;
  wire       [3:0]    _zz__zz_A_203;
  wire       [3:0]    _zz__zz_A_203_1;
  wire       [3:0]    _zz__zz_A_203_2;
  wire       [3:0]    _zz__zz_A_207;
  wire       [3:0]    _zz__zz_A_207_1;
  wire       [3:0]    _zz__zz_A_207_2;
  wire       [3:0]    _zz__zz_A_211;
  wire       [3:0]    _zz__zz_A_211_1;
  wire       [3:0]    _zz__zz_A_211_2;
  wire       [3:0]    _zz__zz_A_215;
  wire       [3:0]    _zz__zz_A_215_1;
  wire       [3:0]    _zz__zz_A_215_2;
  wire       [3:0]    _zz__zz_A_219;
  wire       [3:0]    _zz__zz_A_219_1;
  wire       [3:0]    _zz__zz_A_219_2;
  wire       [3:0]    _zz__zz_A_223;
  wire       [3:0]    _zz__zz_A_223_1;
  wire       [3:0]    _zz__zz_A_223_2;
  wire       [3:0]    _zz__zz_A_227;
  wire       [3:0]    _zz__zz_A_227_1;
  wire       [3:0]    _zz__zz_A_227_2;
  wire       [3:0]    _zz__zz_A_231;
  wire       [3:0]    _zz__zz_A_231_1;
  wire       [3:0]    _zz__zz_A_231_2;
  wire       [3:0]    _zz__zz_A_235;
  wire       [3:0]    _zz__zz_A_235_1;
  wire       [3:0]    _zz__zz_A_235_2;
  wire       [3:0]    _zz__zz_A_239;
  wire       [3:0]    _zz__zz_A_239_1;
  wire       [3:0]    _zz__zz_A_239_2;
  wire       [3:0]    _zz__zz_A_243;
  wire       [3:0]    _zz__zz_A_243_1;
  wire       [3:0]    _zz__zz_A_243_2;
  wire       [3:0]    _zz__zz_A_247;
  wire       [3:0]    _zz__zz_A_247_1;
  wire       [3:0]    _zz__zz_A_247_2;
  wire       [3:0]    _zz__zz_A_251;
  wire       [3:0]    _zz__zz_A_251_1;
  wire       [3:0]    _zz__zz_A_251_2;
  wire       [3:0]    _zz__zz_A_255;
  wire       [3:0]    _zz__zz_A_255_1;
  wire       [3:0]    _zz__zz_A_255_2;
  wire       [24:0]   _zz__zz_core_outData_0;
  wire       [24:0]   _zz__zz_core_outData_0_1;
  wire       [24:0]   _zz__zz_core_outData_0_1_1;
  wire       [24:0]   _zz__zz_core_outData_0_1_2;
  wire       [24:0]   _zz__zz_core_outData_1;
  wire       [24:0]   _zz__zz_core_outData_1_1;
  wire       [24:0]   _zz__zz_core_outData_1_1_1;
  wire       [24:0]   _zz__zz_core_outData_1_1_2;
  wire       [24:0]   _zz__zz_core_outData_1_1_3;
  wire       [24:0]   _zz__zz_core_outData_1_1_4;
  wire       [24:0]   _zz__zz_core_outData_1_1_5;
  wire       [2:0]    _zz__zz_core_outData_1_1_6;
  wire       [2:0]    _zz__zz_core_outData_1_1_7;
  wire       [2:0]    _zz__zz_core_outData_1_1_8;
  wire       [2:0]    _zz__zz_core_outData_1_1_9;
  wire       [0:0]    _zz__zz_core_outData_1_1_10;
  wire       [2:0]    _zz__zz_core_outData_1_1_11;
  wire       [0:0]    _zz__zz_core_outData_1_1_12;
  wire       [2:0]    _zz__zz_core_outData_1_1_13;
  wire       [0:0]    _zz__zz_core_outData_1_1_14;
  wire       [2:0]    _zz__zz_core_outData_1_1_15;
  wire       [0:0]    _zz__zz_core_outData_1_1_16;
  wire       [24:0]   _zz__zz_core_outData_2;
  wire       [24:0]   _zz__zz_core_outData_2_1;
  wire       [24:0]   _zz__zz_core_outData_2_1_1;
  wire       [24:0]   _zz__zz_core_outData_2_1_2;
  wire       [24:0]   _zz__zz_core_outData_3;
  wire       [24:0]   _zz__zz_core_outData_3_1;
  wire       [24:0]   _zz__zz_core_outData_3_1_1;
  wire       [24:0]   _zz__zz_core_outData_3_1_2;
  wire       [24:0]   _zz__zz_core_outData_3_1_3;
  wire       [24:0]   _zz__zz_core_outData_3_1_4;
  wire       [24:0]   _zz__zz_core_outData_3_1_5;
  wire       [2:0]    _zz__zz_core_outData_3_1_6;
  wire       [2:0]    _zz__zz_core_outData_3_1_7;
  wire       [2:0]    _zz__zz_core_outData_3_1_8;
  wire       [2:0]    _zz__zz_core_outData_3_1_9;
  wire       [0:0]    _zz__zz_core_outData_3_1_10;
  wire       [2:0]    _zz__zz_core_outData_3_1_11;
  wire       [0:0]    _zz__zz_core_outData_3_1_12;
  wire       [2:0]    _zz__zz_core_outData_3_1_13;
  wire       [0:0]    _zz__zz_core_outData_3_1_14;
  wire       [2:0]    _zz__zz_core_outData_3_1_15;
  wire       [0:0]    _zz__zz_core_outData_3_1_16;
  wire       [24:0]   _zz__zz_core_outData_4;
  wire       [24:0]   _zz__zz_core_outData_4_1;
  wire       [24:0]   _zz__zz_core_outData_4_1_1;
  wire       [24:0]   _zz__zz_core_outData_4_1_2;
  wire       [24:0]   _zz__zz_core_outData_5;
  wire       [24:0]   _zz__zz_core_outData_5_1;
  wire       [24:0]   _zz__zz_core_outData_5_1_1;
  wire       [24:0]   _zz__zz_core_outData_5_1_2;
  wire       [24:0]   _zz__zz_core_outData_5_1_3;
  wire       [24:0]   _zz__zz_core_outData_5_1_4;
  wire       [24:0]   _zz__zz_core_outData_5_1_5;
  wire       [2:0]    _zz__zz_core_outData_5_1_6;
  wire       [2:0]    _zz__zz_core_outData_5_1_7;
  wire       [2:0]    _zz__zz_core_outData_5_1_8;
  wire       [2:0]    _zz__zz_core_outData_5_1_9;
  wire       [0:0]    _zz__zz_core_outData_5_1_10;
  wire       [2:0]    _zz__zz_core_outData_5_1_11;
  wire       [0:0]    _zz__zz_core_outData_5_1_12;
  wire       [2:0]    _zz__zz_core_outData_5_1_13;
  wire       [0:0]    _zz__zz_core_outData_5_1_14;
  wire       [2:0]    _zz__zz_core_outData_5_1_15;
  wire       [0:0]    _zz__zz_core_outData_5_1_16;
  wire       [24:0]   _zz__zz_core_outData_6;
  wire       [24:0]   _zz__zz_core_outData_6_1;
  wire       [24:0]   _zz__zz_core_outData_6_1_1;
  wire       [24:0]   _zz__zz_core_outData_6_1_2;
  wire       [24:0]   _zz__zz_core_outData_7;
  wire       [24:0]   _zz__zz_core_outData_7_1;
  wire       [24:0]   _zz__zz_core_outData_7_1_1;
  wire       [24:0]   _zz__zz_core_outData_7_1_2;
  wire       [24:0]   _zz__zz_core_outData_7_1_3;
  wire       [24:0]   _zz__zz_core_outData_7_1_4;
  wire       [24:0]   _zz__zz_core_outData_7_1_5;
  wire       [2:0]    _zz__zz_core_outData_7_1_6;
  wire       [2:0]    _zz__zz_core_outData_7_1_7;
  wire       [2:0]    _zz__zz_core_outData_7_1_8;
  wire       [2:0]    _zz__zz_core_outData_7_1_9;
  wire       [0:0]    _zz__zz_core_outData_7_1_10;
  wire       [2:0]    _zz__zz_core_outData_7_1_11;
  wire       [0:0]    _zz__zz_core_outData_7_1_12;
  wire       [2:0]    _zz__zz_core_outData_7_1_13;
  wire       [0:0]    _zz__zz_core_outData_7_1_14;
  wire       [2:0]    _zz__zz_core_outData_7_1_15;
  wire       [0:0]    _zz__zz_core_outData_7_1_16;
  wire                core_take;
  reg        [2:0]    core_step;
  (* shreg_extract = "no" *) reg        [383:0]  core_preW;
  (* shreg_extract = "no" *) reg        [255:0]  core_preAct;
  (* shreg_extract = "no" *) reg                 core_preValid;
  (* shreg_extract = "no" *) reg                 core_preFirst;
  (* shreg_extract = "no" *) reg                 core_preLast;
  (* shreg_extract = "no" *) reg                 core_validD_1;
  (* shreg_extract = "no" *) reg                 core_validD_2;
  (* shreg_extract = "no" *) reg                 core_validD_3;
  (* shreg_extract = "no" *) reg                 core_validD_4;
  (* shreg_extract = "no" *) reg                 core_validD_5;
  (* shreg_extract = "no" *) reg                 core_firstD_1;
  (* shreg_extract = "no" *) reg                 core_firstD_2;
  (* shreg_extract = "no" *) reg                 core_firstD_3;
  (* shreg_extract = "no" *) reg                 core_firstD_4;
  (* shreg_extract = "no" *) reg                 core_lastD_1;
  (* shreg_extract = "no" *) reg                 core_lastD_2;
  (* shreg_extract = "no" *) reg                 core_lastD_3;
  (* shreg_extract = "no" *) reg                 core_lastD_4;
  (* shreg_extract = "no" *) reg                 core_lastD_5;
  wire       [23:0]   core_wDelayed_0;
  wire       [23:0]   core_wDelayed_1;
  wire       [23:0]   core_wDelayed_2;
  wire       [23:0]   core_wDelayed_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_4;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_5;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_6;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_7;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_8;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_8;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_9;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_9;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_10;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_10;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_11;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_11;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_12;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_12_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_12;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_13;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_13_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_13;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_14;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_14_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_14;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_15;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_wDelayed_15_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_wDelayed_15;
  wire       [15:0]   core_xDelayed_0;
  wire       [15:0]   core_xDelayed_1;
  wire       [15:0]   core_xDelayed_2;
  wire       [15:0]   core_xDelayed_3;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_4;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_5;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_6;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_7;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_8;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_8;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_9;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_9;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_10;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_10;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_11;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_11;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_12;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_12_1;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_12;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_13;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_13_1;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_13;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_14;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_14_1;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_14;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_15;
  (* shreg_extract = "no" *) reg        [15:0]   _zz_core_xDelayed_15_1;
  (* shreg_extract = "no" *) reg        [15:0]   core_xDelayed_15;
  wire       [2:0]    _zz_A;
  wire       [2:0]    _zz_A_1;
  wire                _zz_A_2;
  wire       [26:0]   _zz_A_3;
  wire       [2:0]    _zz_A_4;
  wire       [2:0]    _zz_A_5;
  wire                _zz_A_6;
  wire       [26:0]   _zz_A_7;
  wire       [2:0]    _zz_A_8;
  wire       [2:0]    _zz_A_9;
  wire                _zz_A_10;
  wire       [26:0]   _zz_A_11;
  wire       [2:0]    _zz_A_12;
  wire       [2:0]    _zz_A_13;
  wire                _zz_A_14;
  wire       [26:0]   _zz_A_15;
  wire       [2:0]    _zz_A_16;
  wire       [2:0]    _zz_A_17;
  wire                _zz_A_18;
  wire       [26:0]   _zz_A_19;
  wire       [2:0]    _zz_A_20;
  wire       [2:0]    _zz_A_21;
  wire                _zz_A_22;
  wire       [26:0]   _zz_A_23;
  wire       [2:0]    _zz_A_24;
  wire       [2:0]    _zz_A_25;
  wire                _zz_A_26;
  wire       [26:0]   _zz_A_27;
  wire       [2:0]    _zz_A_28;
  wire       [2:0]    _zz_A_29;
  wire                _zz_A_30;
  wire       [26:0]   _zz_A_31;
  wire       [2:0]    _zz_A_32;
  wire       [2:0]    _zz_A_33;
  wire                _zz_A_34;
  wire       [26:0]   _zz_A_35;
  wire       [2:0]    _zz_A_36;
  wire       [2:0]    _zz_A_37;
  wire                _zz_A_38;
  wire       [26:0]   _zz_A_39;
  wire       [2:0]    _zz_A_40;
  wire       [2:0]    _zz_A_41;
  wire                _zz_A_42;
  wire       [26:0]   _zz_A_43;
  wire       [2:0]    _zz_A_44;
  wire       [2:0]    _zz_A_45;
  wire                _zz_A_46;
  wire       [26:0]   _zz_A_47;
  wire       [2:0]    _zz_A_48;
  wire       [2:0]    _zz_A_49;
  wire                _zz_A_50;
  wire       [26:0]   _zz_A_51;
  wire       [2:0]    _zz_A_52;
  wire       [2:0]    _zz_A_53;
  wire                _zz_A_54;
  wire       [26:0]   _zz_A_55;
  wire       [2:0]    _zz_A_56;
  wire       [2:0]    _zz_A_57;
  wire                _zz_A_58;
  wire       [26:0]   _zz_A_59;
  wire       [2:0]    _zz_A_60;
  wire       [2:0]    _zz_A_61;
  wire                _zz_A_62;
  wire       [26:0]   _zz_A_63;
  wire       [2:0]    _zz_A_64;
  wire       [2:0]    _zz_A_65;
  wire                _zz_A_66;
  wire       [26:0]   _zz_A_67;
  wire       [2:0]    _zz_A_68;
  wire       [2:0]    _zz_A_69;
  wire                _zz_A_70;
  wire       [26:0]   _zz_A_71;
  wire       [2:0]    _zz_A_72;
  wire       [2:0]    _zz_A_73;
  wire                _zz_A_74;
  wire       [26:0]   _zz_A_75;
  wire       [2:0]    _zz_A_76;
  wire       [2:0]    _zz_A_77;
  wire                _zz_A_78;
  wire       [26:0]   _zz_A_79;
  wire       [2:0]    _zz_A_80;
  wire       [2:0]    _zz_A_81;
  wire                _zz_A_82;
  wire       [26:0]   _zz_A_83;
  wire       [2:0]    _zz_A_84;
  wire       [2:0]    _zz_A_85;
  wire                _zz_A_86;
  wire       [26:0]   _zz_A_87;
  wire       [2:0]    _zz_A_88;
  wire       [2:0]    _zz_A_89;
  wire                _zz_A_90;
  wire       [26:0]   _zz_A_91;
  wire       [2:0]    _zz_A_92;
  wire       [2:0]    _zz_A_93;
  wire                _zz_A_94;
  wire       [26:0]   _zz_A_95;
  wire       [2:0]    _zz_A_96;
  wire       [2:0]    _zz_A_97;
  wire                _zz_A_98;
  wire       [26:0]   _zz_A_99;
  wire       [2:0]    _zz_A_100;
  wire       [2:0]    _zz_A_101;
  wire                _zz_A_102;
  wire       [26:0]   _zz_A_103;
  wire       [2:0]    _zz_A_104;
  wire       [2:0]    _zz_A_105;
  wire                _zz_A_106;
  wire       [26:0]   _zz_A_107;
  wire       [2:0]    _zz_A_108;
  wire       [2:0]    _zz_A_109;
  wire                _zz_A_110;
  wire       [26:0]   _zz_A_111;
  wire       [2:0]    _zz_A_112;
  wire       [2:0]    _zz_A_113;
  wire                _zz_A_114;
  wire       [26:0]   _zz_A_115;
  wire       [2:0]    _zz_A_116;
  wire       [2:0]    _zz_A_117;
  wire                _zz_A_118;
  wire       [26:0]   _zz_A_119;
  wire       [2:0]    _zz_A_120;
  wire       [2:0]    _zz_A_121;
  wire                _zz_A_122;
  wire       [26:0]   _zz_A_123;
  wire       [2:0]    _zz_A_124;
  wire       [2:0]    _zz_A_125;
  wire                _zz_A_126;
  wire       [26:0]   _zz_A_127;
  wire       [2:0]    _zz_A_128;
  wire       [2:0]    _zz_A_129;
  wire                _zz_A_130;
  wire       [26:0]   _zz_A_131;
  wire       [2:0]    _zz_A_132;
  wire       [2:0]    _zz_A_133;
  wire                _zz_A_134;
  wire       [26:0]   _zz_A_135;
  wire       [2:0]    _zz_A_136;
  wire       [2:0]    _zz_A_137;
  wire                _zz_A_138;
  wire       [26:0]   _zz_A_139;
  wire       [2:0]    _zz_A_140;
  wire       [2:0]    _zz_A_141;
  wire                _zz_A_142;
  wire       [26:0]   _zz_A_143;
  wire       [2:0]    _zz_A_144;
  wire       [2:0]    _zz_A_145;
  wire                _zz_A_146;
  wire       [26:0]   _zz_A_147;
  wire       [2:0]    _zz_A_148;
  wire       [2:0]    _zz_A_149;
  wire                _zz_A_150;
  wire       [26:0]   _zz_A_151;
  wire       [2:0]    _zz_A_152;
  wire       [2:0]    _zz_A_153;
  wire                _zz_A_154;
  wire       [26:0]   _zz_A_155;
  wire       [2:0]    _zz_A_156;
  wire       [2:0]    _zz_A_157;
  wire                _zz_A_158;
  wire       [26:0]   _zz_A_159;
  wire       [2:0]    _zz_A_160;
  wire       [2:0]    _zz_A_161;
  wire                _zz_A_162;
  wire       [26:0]   _zz_A_163;
  wire       [2:0]    _zz_A_164;
  wire       [2:0]    _zz_A_165;
  wire                _zz_A_166;
  wire       [26:0]   _zz_A_167;
  wire       [2:0]    _zz_A_168;
  wire       [2:0]    _zz_A_169;
  wire                _zz_A_170;
  wire       [26:0]   _zz_A_171;
  wire       [2:0]    _zz_A_172;
  wire       [2:0]    _zz_A_173;
  wire                _zz_A_174;
  wire       [26:0]   _zz_A_175;
  wire       [2:0]    _zz_A_176;
  wire       [2:0]    _zz_A_177;
  wire                _zz_A_178;
  wire       [26:0]   _zz_A_179;
  wire       [2:0]    _zz_A_180;
  wire       [2:0]    _zz_A_181;
  wire                _zz_A_182;
  wire       [26:0]   _zz_A_183;
  wire       [2:0]    _zz_A_184;
  wire       [2:0]    _zz_A_185;
  wire                _zz_A_186;
  wire       [26:0]   _zz_A_187;
  wire       [2:0]    _zz_A_188;
  wire       [2:0]    _zz_A_189;
  wire                _zz_A_190;
  wire       [26:0]   _zz_A_191;
  wire       [2:0]    _zz_A_192;
  wire       [2:0]    _zz_A_193;
  wire                _zz_A_194;
  wire       [26:0]   _zz_A_195;
  wire       [2:0]    _zz_A_196;
  wire       [2:0]    _zz_A_197;
  wire                _zz_A_198;
  wire       [26:0]   _zz_A_199;
  wire       [2:0]    _zz_A_200;
  wire       [2:0]    _zz_A_201;
  wire                _zz_A_202;
  wire       [26:0]   _zz_A_203;
  wire       [2:0]    _zz_A_204;
  wire       [2:0]    _zz_A_205;
  wire                _zz_A_206;
  wire       [26:0]   _zz_A_207;
  wire       [2:0]    _zz_A_208;
  wire       [2:0]    _zz_A_209;
  wire                _zz_A_210;
  wire       [26:0]   _zz_A_211;
  wire       [2:0]    _zz_A_212;
  wire       [2:0]    _zz_A_213;
  wire                _zz_A_214;
  wire       [26:0]   _zz_A_215;
  wire       [2:0]    _zz_A_216;
  wire       [2:0]    _zz_A_217;
  wire                _zz_A_218;
  wire       [26:0]   _zz_A_219;
  wire       [2:0]    _zz_A_220;
  wire       [2:0]    _zz_A_221;
  wire                _zz_A_222;
  wire       [26:0]   _zz_A_223;
  wire       [2:0]    _zz_A_224;
  wire       [2:0]    _zz_A_225;
  wire                _zz_A_226;
  wire       [26:0]   _zz_A_227;
  wire       [2:0]    _zz_A_228;
  wire       [2:0]    _zz_A_229;
  wire                _zz_A_230;
  wire       [26:0]   _zz_A_231;
  wire       [2:0]    _zz_A_232;
  wire       [2:0]    _zz_A_233;
  wire                _zz_A_234;
  wire       [26:0]   _zz_A_235;
  wire       [2:0]    _zz_A_236;
  wire       [2:0]    _zz_A_237;
  wire                _zz_A_238;
  wire       [26:0]   _zz_A_239;
  wire       [2:0]    _zz_A_240;
  wire       [2:0]    _zz_A_241;
  wire                _zz_A_242;
  wire       [26:0]   _zz_A_243;
  wire       [2:0]    _zz_A_244;
  wire       [2:0]    _zz_A_245;
  wire                _zz_A_246;
  wire       [26:0]   _zz_A_247;
  wire       [2:0]    _zz_A_248;
  wire       [2:0]    _zz_A_249;
  wire                _zz_A_250;
  wire       [26:0]   _zz_A_251;
  wire       [2:0]    _zz_A_252;
  wire       [2:0]    _zz_A_253;
  wire                _zz_A_254;
  wire       [26:0]   _zz_A_255;
  wire                core_captureEnable;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_0_0;
  wire                when_W3A16GptqG128_l146;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_0_1;
  wire                when_W3A16GptqG128_l146_1;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_0_2;
  wire                when_W3A16GptqG128_l146_2;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_0_3;
  wire                when_W3A16GptqG128_l146_3;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_1_0;
  wire                when_W3A16GptqG128_l146_4;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_1_1;
  wire                when_W3A16GptqG128_l146_5;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_1_2;
  wire                when_W3A16GptqG128_l146_6;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_1_3;
  wire                when_W3A16GptqG128_l146_7;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_2_0;
  wire                when_W3A16GptqG128_l146_8;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_2_1;
  wire                when_W3A16GptqG128_l146_9;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_2_2;
  wire                when_W3A16GptqG128_l146_10;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_2_3;
  wire                when_W3A16GptqG128_l146_11;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_3_0;
  wire                when_W3A16GptqG128_l146_12;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_3_1;
  wire                when_W3A16GptqG128_l146_13;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_3_2;
  wire                when_W3A16GptqG128_l146_14;
  (* shreg_extract = "no" *) reg        [22:0]   core_capLo_3_3;
  wire                when_W3A16GptqG128_l146_15;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_0_0;
  wire                when_W3A16GptqG128_l154;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_0_1;
  wire                when_W3A16GptqG128_l154_1;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_0_2;
  wire                when_W3A16GptqG128_l154_2;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_0_3;
  wire                when_W3A16GptqG128_l154_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_1_0;
  wire                when_W3A16GptqG128_l154_4;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_1_1;
  wire                when_W3A16GptqG128_l154_5;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_1_2;
  wire                when_W3A16GptqG128_l154_6;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_1_3;
  wire                when_W3A16GptqG128_l154_7;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_2_0;
  wire                when_W3A16GptqG128_l154_8;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_2_1;
  wire                when_W3A16GptqG128_l154_9;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_2_2;
  wire                when_W3A16GptqG128_l154_10;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_2_3;
  wire                when_W3A16GptqG128_l154_11;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_3_0;
  wire                when_W3A16GptqG128_l154_12;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_3_1;
  wire                when_W3A16GptqG128_l154_13;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_3_2;
  wire                when_W3A16GptqG128_l154_14;
  (* shreg_extract = "no" *) reg        [23:0]   core_capHi_3_3;
  wire                when_W3A16GptqG128_l154_15;
  (* shreg_extract = "no" *) reg                 core_capBorrow_0_0;
  wire                when_W3A16GptqG128_l162;
  (* shreg_extract = "no" *) reg                 core_capBorrow_0_1;
  wire                when_W3A16GptqG128_l162_1;
  (* shreg_extract = "no" *) reg                 core_capBorrow_0_2;
  wire                when_W3A16GptqG128_l162_2;
  (* shreg_extract = "no" *) reg                 core_capBorrow_0_3;
  wire                when_W3A16GptqG128_l162_3;
  (* shreg_extract = "no" *) reg                 core_capBorrow_1_0;
  wire                when_W3A16GptqG128_l162_4;
  (* shreg_extract = "no" *) reg                 core_capBorrow_1_1;
  wire                when_W3A16GptqG128_l162_5;
  (* shreg_extract = "no" *) reg                 core_capBorrow_1_2;
  wire                when_W3A16GptqG128_l162_6;
  (* shreg_extract = "no" *) reg                 core_capBorrow_1_3;
  wire                when_W3A16GptqG128_l162_7;
  (* shreg_extract = "no" *) reg                 core_capBorrow_2_0;
  wire                when_W3A16GptqG128_l162_8;
  (* shreg_extract = "no" *) reg                 core_capBorrow_2_1;
  wire                when_W3A16GptqG128_l162_9;
  (* shreg_extract = "no" *) reg                 core_capBorrow_2_2;
  wire                when_W3A16GptqG128_l162_10;
  (* shreg_extract = "no" *) reg                 core_capBorrow_2_3;
  wire                when_W3A16GptqG128_l162_11;
  (* shreg_extract = "no" *) reg                 core_capBorrow_3_0;
  wire                when_W3A16GptqG128_l162_12;
  (* shreg_extract = "no" *) reg                 core_capBorrow_3_1;
  wire                when_W3A16GptqG128_l162_13;
  (* shreg_extract = "no" *) reg                 core_capBorrow_3_2;
  wire                when_W3A16GptqG128_l162_14;
  (* shreg_extract = "no" *) reg                 core_capBorrow_3_3;
  wire                when_W3A16GptqG128_l162_15;
  (* shreg_extract = "no" *) reg                 core_capValid;
  (* shreg_extract = "no" *) reg                 core_sumValid;
  (* shreg_extract = "no" *) reg                 core_outValidReg;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_0;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_0_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_0;
  wire                when_W3A16GptqG128_l183;
  wire                when_W3A16GptqG128_l197;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_1;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_1_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_1;
  wire                when_W3A16GptqG128_l192;
  wire                when_W3A16GptqG128_l197_1;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_2;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_2_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_2;
  wire                when_W3A16GptqG128_l183_1;
  wire                when_W3A16GptqG128_l197_2;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_3;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_3_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_3;
  wire                when_W3A16GptqG128_l192_1;
  wire                when_W3A16GptqG128_l197_3;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_4;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_4_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_4;
  wire                when_W3A16GptqG128_l183_2;
  wire                when_W3A16GptqG128_l197_4;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_5;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_5_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_5;
  wire                when_W3A16GptqG128_l192_2;
  wire                when_W3A16GptqG128_l197_5;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_6;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_6_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_6;
  wire                when_W3A16GptqG128_l183_3;
  wire                when_W3A16GptqG128_l197_6;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_7;
  (* shreg_extract = "no" *) reg        [24:0]   _zz_core_outData_7_1;
  (* shreg_extract = "no" *) reg        [24:0]   core_outData_7;
  wire                when_W3A16GptqG128_l192_3;
  wire                when_W3A16GptqG128_l197_7;

  assign _zz__zz_A_3 = ($signed(_zz__zz_A_3_1) - $signed(_zz__zz_A_3_2));
  assign _zz__zz_A_3_1 = {_zz_A_1[2],_zz_A_1};
  assign _zz__zz_A_3_2 = {3'b000,_zz_A_2};
  assign _zz__zz_A_7 = ($signed(_zz__zz_A_7_1) - $signed(_zz__zz_A_7_2));
  assign _zz__zz_A_7_1 = {_zz_A_5[2],_zz_A_5};
  assign _zz__zz_A_7_2 = {3'b000,_zz_A_6};
  assign _zz__zz_A_11 = ($signed(_zz__zz_A_11_1) - $signed(_zz__zz_A_11_2));
  assign _zz__zz_A_11_1 = {_zz_A_9[2],_zz_A_9};
  assign _zz__zz_A_11_2 = {3'b000,_zz_A_10};
  assign _zz__zz_A_15 = ($signed(_zz__zz_A_15_1) - $signed(_zz__zz_A_15_2));
  assign _zz__zz_A_15_1 = {_zz_A_13[2],_zz_A_13};
  assign _zz__zz_A_15_2 = {3'b000,_zz_A_14};
  assign _zz__zz_A_19 = ($signed(_zz__zz_A_19_1) - $signed(_zz__zz_A_19_2));
  assign _zz__zz_A_19_1 = {_zz_A_17[2],_zz_A_17};
  assign _zz__zz_A_19_2 = {3'b000,_zz_A_18};
  assign _zz__zz_A_23 = ($signed(_zz__zz_A_23_1) - $signed(_zz__zz_A_23_2));
  assign _zz__zz_A_23_1 = {_zz_A_21[2],_zz_A_21};
  assign _zz__zz_A_23_2 = {3'b000,_zz_A_22};
  assign _zz__zz_A_27 = ($signed(_zz__zz_A_27_1) - $signed(_zz__zz_A_27_2));
  assign _zz__zz_A_27_1 = {_zz_A_25[2],_zz_A_25};
  assign _zz__zz_A_27_2 = {3'b000,_zz_A_26};
  assign _zz__zz_A_31 = ($signed(_zz__zz_A_31_1) - $signed(_zz__zz_A_31_2));
  assign _zz__zz_A_31_1 = {_zz_A_29[2],_zz_A_29};
  assign _zz__zz_A_31_2 = {3'b000,_zz_A_30};
  assign _zz__zz_A_35 = ($signed(_zz__zz_A_35_1) - $signed(_zz__zz_A_35_2));
  assign _zz__zz_A_35_1 = {_zz_A_33[2],_zz_A_33};
  assign _zz__zz_A_35_2 = {3'b000,_zz_A_34};
  assign _zz__zz_A_39 = ($signed(_zz__zz_A_39_1) - $signed(_zz__zz_A_39_2));
  assign _zz__zz_A_39_1 = {_zz_A_37[2],_zz_A_37};
  assign _zz__zz_A_39_2 = {3'b000,_zz_A_38};
  assign _zz__zz_A_43 = ($signed(_zz__zz_A_43_1) - $signed(_zz__zz_A_43_2));
  assign _zz__zz_A_43_1 = {_zz_A_41[2],_zz_A_41};
  assign _zz__zz_A_43_2 = {3'b000,_zz_A_42};
  assign _zz__zz_A_47 = ($signed(_zz__zz_A_47_1) - $signed(_zz__zz_A_47_2));
  assign _zz__zz_A_47_1 = {_zz_A_45[2],_zz_A_45};
  assign _zz__zz_A_47_2 = {3'b000,_zz_A_46};
  assign _zz__zz_A_51 = ($signed(_zz__zz_A_51_1) - $signed(_zz__zz_A_51_2));
  assign _zz__zz_A_51_1 = {_zz_A_49[2],_zz_A_49};
  assign _zz__zz_A_51_2 = {3'b000,_zz_A_50};
  assign _zz__zz_A_55 = ($signed(_zz__zz_A_55_1) - $signed(_zz__zz_A_55_2));
  assign _zz__zz_A_55_1 = {_zz_A_53[2],_zz_A_53};
  assign _zz__zz_A_55_2 = {3'b000,_zz_A_54};
  assign _zz__zz_A_59 = ($signed(_zz__zz_A_59_1) - $signed(_zz__zz_A_59_2));
  assign _zz__zz_A_59_1 = {_zz_A_57[2],_zz_A_57};
  assign _zz__zz_A_59_2 = {3'b000,_zz_A_58};
  assign _zz__zz_A_63 = ($signed(_zz__zz_A_63_1) - $signed(_zz__zz_A_63_2));
  assign _zz__zz_A_63_1 = {_zz_A_61[2],_zz_A_61};
  assign _zz__zz_A_63_2 = {3'b000,_zz_A_62};
  assign _zz__zz_A_67 = ($signed(_zz__zz_A_67_1) - $signed(_zz__zz_A_67_2));
  assign _zz__zz_A_67_1 = {_zz_A_65[2],_zz_A_65};
  assign _zz__zz_A_67_2 = {3'b000,_zz_A_66};
  assign _zz__zz_A_71 = ($signed(_zz__zz_A_71_1) - $signed(_zz__zz_A_71_2));
  assign _zz__zz_A_71_1 = {_zz_A_69[2],_zz_A_69};
  assign _zz__zz_A_71_2 = {3'b000,_zz_A_70};
  assign _zz__zz_A_75 = ($signed(_zz__zz_A_75_1) - $signed(_zz__zz_A_75_2));
  assign _zz__zz_A_75_1 = {_zz_A_73[2],_zz_A_73};
  assign _zz__zz_A_75_2 = {3'b000,_zz_A_74};
  assign _zz__zz_A_79 = ($signed(_zz__zz_A_79_1) - $signed(_zz__zz_A_79_2));
  assign _zz__zz_A_79_1 = {_zz_A_77[2],_zz_A_77};
  assign _zz__zz_A_79_2 = {3'b000,_zz_A_78};
  assign _zz__zz_A_83 = ($signed(_zz__zz_A_83_1) - $signed(_zz__zz_A_83_2));
  assign _zz__zz_A_83_1 = {_zz_A_81[2],_zz_A_81};
  assign _zz__zz_A_83_2 = {3'b000,_zz_A_82};
  assign _zz__zz_A_87 = ($signed(_zz__zz_A_87_1) - $signed(_zz__zz_A_87_2));
  assign _zz__zz_A_87_1 = {_zz_A_85[2],_zz_A_85};
  assign _zz__zz_A_87_2 = {3'b000,_zz_A_86};
  assign _zz__zz_A_91 = ($signed(_zz__zz_A_91_1) - $signed(_zz__zz_A_91_2));
  assign _zz__zz_A_91_1 = {_zz_A_89[2],_zz_A_89};
  assign _zz__zz_A_91_2 = {3'b000,_zz_A_90};
  assign _zz__zz_A_95 = ($signed(_zz__zz_A_95_1) - $signed(_zz__zz_A_95_2));
  assign _zz__zz_A_95_1 = {_zz_A_93[2],_zz_A_93};
  assign _zz__zz_A_95_2 = {3'b000,_zz_A_94};
  assign _zz__zz_A_99 = ($signed(_zz__zz_A_99_1) - $signed(_zz__zz_A_99_2));
  assign _zz__zz_A_99_1 = {_zz_A_97[2],_zz_A_97};
  assign _zz__zz_A_99_2 = {3'b000,_zz_A_98};
  assign _zz__zz_A_103 = ($signed(_zz__zz_A_103_1) - $signed(_zz__zz_A_103_2));
  assign _zz__zz_A_103_1 = {_zz_A_101[2],_zz_A_101};
  assign _zz__zz_A_103_2 = {3'b000,_zz_A_102};
  assign _zz__zz_A_107 = ($signed(_zz__zz_A_107_1) - $signed(_zz__zz_A_107_2));
  assign _zz__zz_A_107_1 = {_zz_A_105[2],_zz_A_105};
  assign _zz__zz_A_107_2 = {3'b000,_zz_A_106};
  assign _zz__zz_A_111 = ($signed(_zz__zz_A_111_1) - $signed(_zz__zz_A_111_2));
  assign _zz__zz_A_111_1 = {_zz_A_109[2],_zz_A_109};
  assign _zz__zz_A_111_2 = {3'b000,_zz_A_110};
  assign _zz__zz_A_115 = ($signed(_zz__zz_A_115_1) - $signed(_zz__zz_A_115_2));
  assign _zz__zz_A_115_1 = {_zz_A_113[2],_zz_A_113};
  assign _zz__zz_A_115_2 = {3'b000,_zz_A_114};
  assign _zz__zz_A_119 = ($signed(_zz__zz_A_119_1) - $signed(_zz__zz_A_119_2));
  assign _zz__zz_A_119_1 = {_zz_A_117[2],_zz_A_117};
  assign _zz__zz_A_119_2 = {3'b000,_zz_A_118};
  assign _zz__zz_A_123 = ($signed(_zz__zz_A_123_1) - $signed(_zz__zz_A_123_2));
  assign _zz__zz_A_123_1 = {_zz_A_121[2],_zz_A_121};
  assign _zz__zz_A_123_2 = {3'b000,_zz_A_122};
  assign _zz__zz_A_127 = ($signed(_zz__zz_A_127_1) - $signed(_zz__zz_A_127_2));
  assign _zz__zz_A_127_1 = {_zz_A_125[2],_zz_A_125};
  assign _zz__zz_A_127_2 = {3'b000,_zz_A_126};
  assign _zz__zz_A_131 = ($signed(_zz__zz_A_131_1) - $signed(_zz__zz_A_131_2));
  assign _zz__zz_A_131_1 = {_zz_A_129[2],_zz_A_129};
  assign _zz__zz_A_131_2 = {3'b000,_zz_A_130};
  assign _zz__zz_A_135 = ($signed(_zz__zz_A_135_1) - $signed(_zz__zz_A_135_2));
  assign _zz__zz_A_135_1 = {_zz_A_133[2],_zz_A_133};
  assign _zz__zz_A_135_2 = {3'b000,_zz_A_134};
  assign _zz__zz_A_139 = ($signed(_zz__zz_A_139_1) - $signed(_zz__zz_A_139_2));
  assign _zz__zz_A_139_1 = {_zz_A_137[2],_zz_A_137};
  assign _zz__zz_A_139_2 = {3'b000,_zz_A_138};
  assign _zz__zz_A_143 = ($signed(_zz__zz_A_143_1) - $signed(_zz__zz_A_143_2));
  assign _zz__zz_A_143_1 = {_zz_A_141[2],_zz_A_141};
  assign _zz__zz_A_143_2 = {3'b000,_zz_A_142};
  assign _zz__zz_A_147 = ($signed(_zz__zz_A_147_1) - $signed(_zz__zz_A_147_2));
  assign _zz__zz_A_147_1 = {_zz_A_145[2],_zz_A_145};
  assign _zz__zz_A_147_2 = {3'b000,_zz_A_146};
  assign _zz__zz_A_151 = ($signed(_zz__zz_A_151_1) - $signed(_zz__zz_A_151_2));
  assign _zz__zz_A_151_1 = {_zz_A_149[2],_zz_A_149};
  assign _zz__zz_A_151_2 = {3'b000,_zz_A_150};
  assign _zz__zz_A_155 = ($signed(_zz__zz_A_155_1) - $signed(_zz__zz_A_155_2));
  assign _zz__zz_A_155_1 = {_zz_A_153[2],_zz_A_153};
  assign _zz__zz_A_155_2 = {3'b000,_zz_A_154};
  assign _zz__zz_A_159 = ($signed(_zz__zz_A_159_1) - $signed(_zz__zz_A_159_2));
  assign _zz__zz_A_159_1 = {_zz_A_157[2],_zz_A_157};
  assign _zz__zz_A_159_2 = {3'b000,_zz_A_158};
  assign _zz__zz_A_163 = ($signed(_zz__zz_A_163_1) - $signed(_zz__zz_A_163_2));
  assign _zz__zz_A_163_1 = {_zz_A_161[2],_zz_A_161};
  assign _zz__zz_A_163_2 = {3'b000,_zz_A_162};
  assign _zz__zz_A_167 = ($signed(_zz__zz_A_167_1) - $signed(_zz__zz_A_167_2));
  assign _zz__zz_A_167_1 = {_zz_A_165[2],_zz_A_165};
  assign _zz__zz_A_167_2 = {3'b000,_zz_A_166};
  assign _zz__zz_A_171 = ($signed(_zz__zz_A_171_1) - $signed(_zz__zz_A_171_2));
  assign _zz__zz_A_171_1 = {_zz_A_169[2],_zz_A_169};
  assign _zz__zz_A_171_2 = {3'b000,_zz_A_170};
  assign _zz__zz_A_175 = ($signed(_zz__zz_A_175_1) - $signed(_zz__zz_A_175_2));
  assign _zz__zz_A_175_1 = {_zz_A_173[2],_zz_A_173};
  assign _zz__zz_A_175_2 = {3'b000,_zz_A_174};
  assign _zz__zz_A_179 = ($signed(_zz__zz_A_179_1) - $signed(_zz__zz_A_179_2));
  assign _zz__zz_A_179_1 = {_zz_A_177[2],_zz_A_177};
  assign _zz__zz_A_179_2 = {3'b000,_zz_A_178};
  assign _zz__zz_A_183 = ($signed(_zz__zz_A_183_1) - $signed(_zz__zz_A_183_2));
  assign _zz__zz_A_183_1 = {_zz_A_181[2],_zz_A_181};
  assign _zz__zz_A_183_2 = {3'b000,_zz_A_182};
  assign _zz__zz_A_187 = ($signed(_zz__zz_A_187_1) - $signed(_zz__zz_A_187_2));
  assign _zz__zz_A_187_1 = {_zz_A_185[2],_zz_A_185};
  assign _zz__zz_A_187_2 = {3'b000,_zz_A_186};
  assign _zz__zz_A_191 = ($signed(_zz__zz_A_191_1) - $signed(_zz__zz_A_191_2));
  assign _zz__zz_A_191_1 = {_zz_A_189[2],_zz_A_189};
  assign _zz__zz_A_191_2 = {3'b000,_zz_A_190};
  assign _zz__zz_A_195 = ($signed(_zz__zz_A_195_1) - $signed(_zz__zz_A_195_2));
  assign _zz__zz_A_195_1 = {_zz_A_193[2],_zz_A_193};
  assign _zz__zz_A_195_2 = {3'b000,_zz_A_194};
  assign _zz__zz_A_199 = ($signed(_zz__zz_A_199_1) - $signed(_zz__zz_A_199_2));
  assign _zz__zz_A_199_1 = {_zz_A_197[2],_zz_A_197};
  assign _zz__zz_A_199_2 = {3'b000,_zz_A_198};
  assign _zz__zz_A_203 = ($signed(_zz__zz_A_203_1) - $signed(_zz__zz_A_203_2));
  assign _zz__zz_A_203_1 = {_zz_A_201[2],_zz_A_201};
  assign _zz__zz_A_203_2 = {3'b000,_zz_A_202};
  assign _zz__zz_A_207 = ($signed(_zz__zz_A_207_1) - $signed(_zz__zz_A_207_2));
  assign _zz__zz_A_207_1 = {_zz_A_205[2],_zz_A_205};
  assign _zz__zz_A_207_2 = {3'b000,_zz_A_206};
  assign _zz__zz_A_211 = ($signed(_zz__zz_A_211_1) - $signed(_zz__zz_A_211_2));
  assign _zz__zz_A_211_1 = {_zz_A_209[2],_zz_A_209};
  assign _zz__zz_A_211_2 = {3'b000,_zz_A_210};
  assign _zz__zz_A_215 = ($signed(_zz__zz_A_215_1) - $signed(_zz__zz_A_215_2));
  assign _zz__zz_A_215_1 = {_zz_A_213[2],_zz_A_213};
  assign _zz__zz_A_215_2 = {3'b000,_zz_A_214};
  assign _zz__zz_A_219 = ($signed(_zz__zz_A_219_1) - $signed(_zz__zz_A_219_2));
  assign _zz__zz_A_219_1 = {_zz_A_217[2],_zz_A_217};
  assign _zz__zz_A_219_2 = {3'b000,_zz_A_218};
  assign _zz__zz_A_223 = ($signed(_zz__zz_A_223_1) - $signed(_zz__zz_A_223_2));
  assign _zz__zz_A_223_1 = {_zz_A_221[2],_zz_A_221};
  assign _zz__zz_A_223_2 = {3'b000,_zz_A_222};
  assign _zz__zz_A_227 = ($signed(_zz__zz_A_227_1) - $signed(_zz__zz_A_227_2));
  assign _zz__zz_A_227_1 = {_zz_A_225[2],_zz_A_225};
  assign _zz__zz_A_227_2 = {3'b000,_zz_A_226};
  assign _zz__zz_A_231 = ($signed(_zz__zz_A_231_1) - $signed(_zz__zz_A_231_2));
  assign _zz__zz_A_231_1 = {_zz_A_229[2],_zz_A_229};
  assign _zz__zz_A_231_2 = {3'b000,_zz_A_230};
  assign _zz__zz_A_235 = ($signed(_zz__zz_A_235_1) - $signed(_zz__zz_A_235_2));
  assign _zz__zz_A_235_1 = {_zz_A_233[2],_zz_A_233};
  assign _zz__zz_A_235_2 = {3'b000,_zz_A_234};
  assign _zz__zz_A_239 = ($signed(_zz__zz_A_239_1) - $signed(_zz__zz_A_239_2));
  assign _zz__zz_A_239_1 = {_zz_A_237[2],_zz_A_237};
  assign _zz__zz_A_239_2 = {3'b000,_zz_A_238};
  assign _zz__zz_A_243 = ($signed(_zz__zz_A_243_1) - $signed(_zz__zz_A_243_2));
  assign _zz__zz_A_243_1 = {_zz_A_241[2],_zz_A_241};
  assign _zz__zz_A_243_2 = {3'b000,_zz_A_242};
  assign _zz__zz_A_247 = ($signed(_zz__zz_A_247_1) - $signed(_zz__zz_A_247_2));
  assign _zz__zz_A_247_1 = {_zz_A_245[2],_zz_A_245};
  assign _zz__zz_A_247_2 = {3'b000,_zz_A_246};
  assign _zz__zz_A_251 = ($signed(_zz__zz_A_251_1) - $signed(_zz__zz_A_251_2));
  assign _zz__zz_A_251_1 = {_zz_A_249[2],_zz_A_249};
  assign _zz__zz_A_251_2 = {3'b000,_zz_A_250};
  assign _zz__zz_A_255 = ($signed(_zz__zz_A_255_1) - $signed(_zz__zz_A_255_2));
  assign _zz__zz_A_255_1 = {_zz_A_253[2],_zz_A_253};
  assign _zz__zz_A_255_2 = {3'b000,_zz_A_254};
  assign _zz__zz_core_outData_0 = {{2{core_capLo_0_0[22]}}, core_capLo_0_0};
  assign _zz__zz_core_outData_0_1 = {{2{core_capLo_0_1[22]}}, core_capLo_0_1};
  assign _zz__zz_core_outData_0_1_1 = {{2{core_capLo_0_2[22]}}, core_capLo_0_2};
  assign _zz__zz_core_outData_0_1_2 = {{2{core_capLo_0_3[22]}}, core_capLo_0_3};
  assign _zz__zz_core_outData_1 = {{1{core_capHi_0_0[23]}}, core_capHi_0_0};
  assign _zz__zz_core_outData_1_1 = {{1{core_capHi_0_1[23]}}, core_capHi_0_1};
  assign _zz__zz_core_outData_1_1_1 = ($signed(_zz__zz_core_outData_1_1_2) + $signed(_zz__zz_core_outData_1_1_3));
  assign _zz__zz_core_outData_1_1_2 = {{1{core_capHi_0_2[23]}}, core_capHi_0_2};
  assign _zz__zz_core_outData_1_1_3 = {{1{core_capHi_0_3[23]}}, core_capHi_0_3};
  assign _zz__zz_core_outData_1_1_4 = _zz__zz_core_outData_1_1_5;
  assign _zz__zz_core_outData_1_1_6 = (_zz__zz_core_outData_1_1_7 + _zz__zz_core_outData_1_1_15);
  assign _zz__zz_core_outData_1_1_5 = {22'd0, _zz__zz_core_outData_1_1_6};
  assign _zz__zz_core_outData_1_1_7 = (_zz__zz_core_outData_1_1_8 + _zz__zz_core_outData_1_1_13);
  assign _zz__zz_core_outData_1_1_8 = (_zz__zz_core_outData_1_1_9 + _zz__zz_core_outData_1_1_11);
  assign _zz__zz_core_outData_1_1_10 = core_capBorrow_0_0;
  assign _zz__zz_core_outData_1_1_9 = {2'd0, _zz__zz_core_outData_1_1_10};
  assign _zz__zz_core_outData_1_1_12 = core_capBorrow_0_1;
  assign _zz__zz_core_outData_1_1_11 = {2'd0, _zz__zz_core_outData_1_1_12};
  assign _zz__zz_core_outData_1_1_14 = core_capBorrow_0_2;
  assign _zz__zz_core_outData_1_1_13 = {2'd0, _zz__zz_core_outData_1_1_14};
  assign _zz__zz_core_outData_1_1_16 = core_capBorrow_0_3;
  assign _zz__zz_core_outData_1_1_15 = {2'd0, _zz__zz_core_outData_1_1_16};
  assign _zz__zz_core_outData_2 = {{2{core_capLo_1_0[22]}}, core_capLo_1_0};
  assign _zz__zz_core_outData_2_1 = {{2{core_capLo_1_1[22]}}, core_capLo_1_1};
  assign _zz__zz_core_outData_2_1_1 = {{2{core_capLo_1_2[22]}}, core_capLo_1_2};
  assign _zz__zz_core_outData_2_1_2 = {{2{core_capLo_1_3[22]}}, core_capLo_1_3};
  assign _zz__zz_core_outData_3 = {{1{core_capHi_1_0[23]}}, core_capHi_1_0};
  assign _zz__zz_core_outData_3_1 = {{1{core_capHi_1_1[23]}}, core_capHi_1_1};
  assign _zz__zz_core_outData_3_1_1 = ($signed(_zz__zz_core_outData_3_1_2) + $signed(_zz__zz_core_outData_3_1_3));
  assign _zz__zz_core_outData_3_1_2 = {{1{core_capHi_1_2[23]}}, core_capHi_1_2};
  assign _zz__zz_core_outData_3_1_3 = {{1{core_capHi_1_3[23]}}, core_capHi_1_3};
  assign _zz__zz_core_outData_3_1_4 = _zz__zz_core_outData_3_1_5;
  assign _zz__zz_core_outData_3_1_6 = (_zz__zz_core_outData_3_1_7 + _zz__zz_core_outData_3_1_15);
  assign _zz__zz_core_outData_3_1_5 = {22'd0, _zz__zz_core_outData_3_1_6};
  assign _zz__zz_core_outData_3_1_7 = (_zz__zz_core_outData_3_1_8 + _zz__zz_core_outData_3_1_13);
  assign _zz__zz_core_outData_3_1_8 = (_zz__zz_core_outData_3_1_9 + _zz__zz_core_outData_3_1_11);
  assign _zz__zz_core_outData_3_1_10 = core_capBorrow_1_0;
  assign _zz__zz_core_outData_3_1_9 = {2'd0, _zz__zz_core_outData_3_1_10};
  assign _zz__zz_core_outData_3_1_12 = core_capBorrow_1_1;
  assign _zz__zz_core_outData_3_1_11 = {2'd0, _zz__zz_core_outData_3_1_12};
  assign _zz__zz_core_outData_3_1_14 = core_capBorrow_1_2;
  assign _zz__zz_core_outData_3_1_13 = {2'd0, _zz__zz_core_outData_3_1_14};
  assign _zz__zz_core_outData_3_1_16 = core_capBorrow_1_3;
  assign _zz__zz_core_outData_3_1_15 = {2'd0, _zz__zz_core_outData_3_1_16};
  assign _zz__zz_core_outData_4 = {{2{core_capLo_2_0[22]}}, core_capLo_2_0};
  assign _zz__zz_core_outData_4_1 = {{2{core_capLo_2_1[22]}}, core_capLo_2_1};
  assign _zz__zz_core_outData_4_1_1 = {{2{core_capLo_2_2[22]}}, core_capLo_2_2};
  assign _zz__zz_core_outData_4_1_2 = {{2{core_capLo_2_3[22]}}, core_capLo_2_3};
  assign _zz__zz_core_outData_5 = {{1{core_capHi_2_0[23]}}, core_capHi_2_0};
  assign _zz__zz_core_outData_5_1 = {{1{core_capHi_2_1[23]}}, core_capHi_2_1};
  assign _zz__zz_core_outData_5_1_1 = ($signed(_zz__zz_core_outData_5_1_2) + $signed(_zz__zz_core_outData_5_1_3));
  assign _zz__zz_core_outData_5_1_2 = {{1{core_capHi_2_2[23]}}, core_capHi_2_2};
  assign _zz__zz_core_outData_5_1_3 = {{1{core_capHi_2_3[23]}}, core_capHi_2_3};
  assign _zz__zz_core_outData_5_1_4 = _zz__zz_core_outData_5_1_5;
  assign _zz__zz_core_outData_5_1_6 = (_zz__zz_core_outData_5_1_7 + _zz__zz_core_outData_5_1_15);
  assign _zz__zz_core_outData_5_1_5 = {22'd0, _zz__zz_core_outData_5_1_6};
  assign _zz__zz_core_outData_5_1_7 = (_zz__zz_core_outData_5_1_8 + _zz__zz_core_outData_5_1_13);
  assign _zz__zz_core_outData_5_1_8 = (_zz__zz_core_outData_5_1_9 + _zz__zz_core_outData_5_1_11);
  assign _zz__zz_core_outData_5_1_10 = core_capBorrow_2_0;
  assign _zz__zz_core_outData_5_1_9 = {2'd0, _zz__zz_core_outData_5_1_10};
  assign _zz__zz_core_outData_5_1_12 = core_capBorrow_2_1;
  assign _zz__zz_core_outData_5_1_11 = {2'd0, _zz__zz_core_outData_5_1_12};
  assign _zz__zz_core_outData_5_1_14 = core_capBorrow_2_2;
  assign _zz__zz_core_outData_5_1_13 = {2'd0, _zz__zz_core_outData_5_1_14};
  assign _zz__zz_core_outData_5_1_16 = core_capBorrow_2_3;
  assign _zz__zz_core_outData_5_1_15 = {2'd0, _zz__zz_core_outData_5_1_16};
  assign _zz__zz_core_outData_6 = {{2{core_capLo_3_0[22]}}, core_capLo_3_0};
  assign _zz__zz_core_outData_6_1 = {{2{core_capLo_3_1[22]}}, core_capLo_3_1};
  assign _zz__zz_core_outData_6_1_1 = {{2{core_capLo_3_2[22]}}, core_capLo_3_2};
  assign _zz__zz_core_outData_6_1_2 = {{2{core_capLo_3_3[22]}}, core_capLo_3_3};
  assign _zz__zz_core_outData_7 = {{1{core_capHi_3_0[23]}}, core_capHi_3_0};
  assign _zz__zz_core_outData_7_1 = {{1{core_capHi_3_1[23]}}, core_capHi_3_1};
  assign _zz__zz_core_outData_7_1_1 = ($signed(_zz__zz_core_outData_7_1_2) + $signed(_zz__zz_core_outData_7_1_3));
  assign _zz__zz_core_outData_7_1_2 = {{1{core_capHi_3_2[23]}}, core_capHi_3_2};
  assign _zz__zz_core_outData_7_1_3 = {{1{core_capHi_3_3[23]}}, core_capHi_3_3};
  assign _zz__zz_core_outData_7_1_4 = _zz__zz_core_outData_7_1_5;
  assign _zz__zz_core_outData_7_1_6 = (_zz__zz_core_outData_7_1_7 + _zz__zz_core_outData_7_1_15);
  assign _zz__zz_core_outData_7_1_5 = {22'd0, _zz__zz_core_outData_7_1_6};
  assign _zz__zz_core_outData_7_1_7 = (_zz__zz_core_outData_7_1_8 + _zz__zz_core_outData_7_1_13);
  assign _zz__zz_core_outData_7_1_8 = (_zz__zz_core_outData_7_1_9 + _zz__zz_core_outData_7_1_11);
  assign _zz__zz_core_outData_7_1_10 = core_capBorrow_3_0;
  assign _zz__zz_core_outData_7_1_9 = {2'd0, _zz__zz_core_outData_7_1_10};
  assign _zz__zz_core_outData_7_1_12 = core_capBorrow_3_1;
  assign _zz__zz_core_outData_7_1_11 = {2'd0, _zz__zz_core_outData_7_1_12};
  assign _zz__zz_core_outData_7_1_14 = core_capBorrow_3_2;
  assign _zz__zz_core_outData_7_1_13 = {2'd0, _zz__zz_core_outData_7_1_14};
  assign _zz__zz_core_outData_7_1_16 = core_capBorrow_3_3;
  assign _zz__zz_core_outData_7_1_15 = {2'd0, _zz__zz_core_outData_7_1_16};
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac (
    .CLK           (clk                 ), //i
    .A             (dsp58Mac_A[33:0]    ), //i
    .B             (dsp58Mac_B[23:0]    ), //i
    .C             (58'h0               ), //i
    .D             (27'h0               ), //i
    .PCIN          (58'h0               ), //i
    .ACIN          (34'h0               ), //i
    .BCIN          (24'h0               ), //i
    .P             (dsp58Mac_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_PCOUT[57:0]), //o
    .OPMODE        (9'h005              ), //i
    .ALUMODE       (4'b0000             ), //i
    .INMODE        (5'h0                ), //i
    .NEGATE        (3'b000              ), //i
    .CARRYIN       (1'b0                ), //i
    .CARRYINSEL    (3'b000              ), //i
    .CARRYCASCIN   (1'b0                ), //i
    .MULTSIGNIN    (1'b0                ), //i
    .CEA1          (ce                  ), //i
    .CEA2          (ce                  ), //i
    .CEB1          (ce                  ), //i
    .CEB2          (ce                  ), //i
    .CEAD          (ce                  ), //i
    .CEALUMODE     (ce                  ), //i
    .CEC           (ce                  ), //i
    .CECARRYIN     (ce                  ), //i
    .CECTRL        (ce                  ), //i
    .CED           (ce                  ), //i
    .CEINMODE      (ce                  ), //i
    .CEM           (ce                  ), //i
    .CEP           (ce                  ), //i
    .RSTA          (rst                 ), //i
    .RSTB          (rst                 ), //i
    .RSTC          (rst                 ), //i
    .RSTD          (rst                 ), //i
    .RSTM          (rst                 ), //i
    .RSTP          (rst                 ), //i
    .RSTCTRL       (rst                 ), //i
    .RSTALUMODE    (rst                 ), //i
    .RSTINMODE     (rst                 ), //i
    .RSTALLCARRYIN (rst                 ), //i
    .ASYNC_RST     (1'b0                )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_1 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_1_A[33:0]    ), //i
    .B             (dsp58Mac_1_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_1_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_1_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_2 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_2_A[33:0]    ), //i
    .B             (dsp58Mac_2_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_1_PCOUT[57:0]), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_2_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_2_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_0_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_0_A[33:0]    ), //i
    .B             (core_dsps_0_0_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_2_PCOUT[57:0]   ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_3 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_3_A[33:0]    ), //i
    .B             (dsp58Mac_3_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (58'h0                 ), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_3_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_3_PCOUT[57:0]), //o
    .OPMODE        (9'h005                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_4 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_4_A[33:0]    ), //i
    .B             (dsp58Mac_4_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_3_PCOUT[57:0]), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_4_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_4_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_5 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_5_A[33:0]    ), //i
    .B             (dsp58Mac_5_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_4_PCOUT[57:0]), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_5_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_5_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_0_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_1_A[33:0]    ), //i
    .B             (core_dsps_0_1_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_5_PCOUT[57:0]   ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_6 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_6_A[33:0]    ), //i
    .B             (dsp58Mac_6_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (58'h0                 ), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_6_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_6_PCOUT[57:0]), //o
    .OPMODE        (9'h005                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_7 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_7_A[33:0]    ), //i
    .B             (dsp58Mac_7_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_6_PCOUT[57:0]), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_7_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_7_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_8 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_8_A[33:0]    ), //i
    .B             (dsp58Mac_8_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (dsp58Mac_7_PCOUT[57:0]), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_8_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_8_PCOUT[57:0]), //o
    .OPMODE        (9'h015                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_0_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_2_A[33:0]    ), //i
    .B             (core_dsps_0_2_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_8_PCOUT[57:0]   ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_2_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_0_2_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_9 (
    .CLK           (clk                   ), //i
    .A             (dsp58Mac_9_A[33:0]    ), //i
    .B             (dsp58Mac_9_B[23:0]    ), //i
    .C             (58'h0                 ), //i
    .D             (27'h0                 ), //i
    .PCIN          (58'h0                 ), //i
    .ACIN          (34'h0                 ), //i
    .BCIN          (24'h0                 ), //i
    .P             (dsp58Mac_9_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_9_PCOUT[57:0]), //o
    .OPMODE        (9'h005                ), //i
    .ALUMODE       (4'b0000               ), //i
    .INMODE        (5'h0                  ), //i
    .NEGATE        (3'b000                ), //i
    .CARRYIN       (1'b0                  ), //i
    .CARRYINSEL    (3'b000                ), //i
    .CARRYCASCIN   (1'b0                  ), //i
    .MULTSIGNIN    (1'b0                  ), //i
    .CEA1          (ce                    ), //i
    .CEA2          (ce                    ), //i
    .CEB1          (ce                    ), //i
    .CEB2          (ce                    ), //i
    .CEAD          (ce                    ), //i
    .CEALUMODE     (ce                    ), //i
    .CEC           (ce                    ), //i
    .CECARRYIN     (ce                    ), //i
    .CECTRL        (ce                    ), //i
    .CED           (ce                    ), //i
    .CEINMODE      (ce                    ), //i
    .CEM           (ce                    ), //i
    .CEP           (ce                    ), //i
    .RSTA          (rst                   ), //i
    .RSTB          (rst                   ), //i
    .RSTC          (rst                   ), //i
    .RSTD          (rst                   ), //i
    .RSTM          (rst                   ), //i
    .RSTP          (rst                   ), //i
    .RSTCTRL       (rst                   ), //i
    .RSTALUMODE    (rst                   ), //i
    .RSTINMODE     (rst                   ), //i
    .RSTALLCARRYIN (rst                   ), //i
    .ASYNC_RST     (1'b0                  )  //i
  );
  DSP58 #(
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_10 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_10_A[33:0]    ), //i
    .B             (dsp58Mac_10_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_9_PCOUT[57:0] ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_10_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_10_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_11 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_11_A[33:0]    ), //i
    .B             (dsp58Mac_11_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_10_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_11_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_11_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_0_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_3_A[33:0]    ), //i
    .B             (core_dsps_0_3_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_11_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_3_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_0_3_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_12 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_12_A[33:0]    ), //i
    .B             (dsp58Mac_12_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_12_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_12_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_13 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_13_A[33:0]    ), //i
    .B             (dsp58Mac_13_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_12_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_13_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_13_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_14 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_14_A[33:0]    ), //i
    .B             (dsp58Mac_14_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_13_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_14_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_14_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_1_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_0_A[33:0]    ), //i
    .B             (core_dsps_1_0_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_14_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_15 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_15_A[33:0]    ), //i
    .B             (dsp58Mac_15_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_15_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_15_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_16 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_16_A[33:0]    ), //i
    .B             (dsp58Mac_16_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_15_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_16_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_16_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_17 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_17_A[33:0]    ), //i
    .B             (dsp58Mac_17_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_16_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_17_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_17_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_1_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_1_A[33:0]    ), //i
    .B             (core_dsps_1_1_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_17_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_18 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_18_A[33:0]    ), //i
    .B             (dsp58Mac_18_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_18_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_18_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_19 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_19_A[33:0]    ), //i
    .B             (dsp58Mac_19_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_18_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_19_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_19_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_20 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_20_A[33:0]    ), //i
    .B             (dsp58Mac_20_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_19_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_20_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_20_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_1_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_2_A[33:0]    ), //i
    .B             (core_dsps_1_2_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_20_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_2_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_1_2_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_21 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_21_A[33:0]    ), //i
    .B             (dsp58Mac_21_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_21_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_21_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_22 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_22_A[33:0]    ), //i
    .B             (dsp58Mac_22_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_21_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_22_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_22_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_23 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_23_A[33:0]    ), //i
    .B             (dsp58Mac_23_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_22_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_23_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_23_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_1_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_3_A[33:0]    ), //i
    .B             (core_dsps_1_3_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_23_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_3_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_1_3_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_24 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_24_A[33:0]    ), //i
    .B             (dsp58Mac_24_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_24_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_24_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_25 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_25_A[33:0]    ), //i
    .B             (dsp58Mac_25_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_24_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_25_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_25_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_26 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_26_A[33:0]    ), //i
    .B             (dsp58Mac_26_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_25_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_26_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_26_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_2_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_0_A[33:0]    ), //i
    .B             (core_dsps_2_0_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_26_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_27 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_27_A[33:0]    ), //i
    .B             (dsp58Mac_27_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_27_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_27_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_28 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_28_A[33:0]    ), //i
    .B             (dsp58Mac_28_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_27_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_28_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_28_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_29 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_29_A[33:0]    ), //i
    .B             (dsp58Mac_29_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_28_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_29_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_29_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_2_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_1_A[33:0]    ), //i
    .B             (core_dsps_2_1_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_29_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_30 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_30_A[33:0]    ), //i
    .B             (dsp58Mac_30_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_30_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_30_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_31 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_31_A[33:0]    ), //i
    .B             (dsp58Mac_31_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_30_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_31_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_31_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_32 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_32_A[33:0]    ), //i
    .B             (dsp58Mac_32_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_31_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_32_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_32_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_2_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_2_A[33:0]    ), //i
    .B             (core_dsps_2_2_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_32_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_2_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_2_2_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_33 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_33_A[33:0]    ), //i
    .B             (dsp58Mac_33_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_33_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_33_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_34 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_34_A[33:0]    ), //i
    .B             (dsp58Mac_34_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_33_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_34_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_34_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_35 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_35_A[33:0]    ), //i
    .B             (dsp58Mac_35_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_34_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_35_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_35_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_2_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_3_A[33:0]    ), //i
    .B             (core_dsps_2_3_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_35_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_3_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_2_3_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_36 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_36_A[33:0]    ), //i
    .B             (dsp58Mac_36_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_36_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_36_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_37 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_37_A[33:0]    ), //i
    .B             (dsp58Mac_37_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_36_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_37_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_37_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_38 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_38_A[33:0]    ), //i
    .B             (dsp58Mac_38_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_37_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_38_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_38_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_3_0 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_0_A[33:0]    ), //i
    .B             (core_dsps_3_0_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_38_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_39 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_39_A[33:0]    ), //i
    .B             (dsp58Mac_39_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_39_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_39_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_40 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_40_A[33:0]    ), //i
    .B             (dsp58Mac_40_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_39_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_40_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_40_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_41 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_41_A[33:0]    ), //i
    .B             (dsp58Mac_41_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_40_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_41_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_41_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_3_1 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_1_A[33:0]    ), //i
    .B             (core_dsps_3_1_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_41_PCOUT[57:0]  ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_42 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_42_A[33:0]    ), //i
    .B             (dsp58Mac_42_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_42_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_42_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_43 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_43_A[33:0]    ), //i
    .B             (dsp58Mac_43_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_42_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_43_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_43_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_44 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_44_A[33:0]    ), //i
    .B             (dsp58Mac_44_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_43_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_44_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_44_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_3_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_2_A[33:0]    ), //i
    .B             (core_dsps_3_2_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_44_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_2_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_3_2_OPMODE[8:0]), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_45 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_45_A[33:0]    ), //i
    .B             (dsp58Mac_45_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_45_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_45_PCOUT[57:0]), //o
    .OPMODE        (9'h005                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_46 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_46_A[33:0]    ), //i
    .B             (dsp58Mac_46_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_45_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_46_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_46_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) dsp58Mac_47 (
    .CLK           (clk                    ), //i
    .A             (dsp58Mac_47_A[33:0]    ), //i
    .B             (dsp58Mac_47_B[23:0]    ), //i
    .C             (58'h0                  ), //i
    .D             (27'h0                  ), //i
    .PCIN          (dsp58Mac_46_PCOUT[57:0]), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Mac_47_P[57:0]    ), //o
    .PCOUT         (dsp58Mac_47_PCOUT[57:0]), //o
    .OPMODE        (9'h015                 ), //i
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
    .DSP_MODE      ("INT24"   ),
    .USE_SIMD      ("ONE58"   ),
    .USE_MULT      ("MULTIPLY"),
    .AREG          (1         ),
    .ACASCREG      (1         ),
    .BREG          (1         ),
    .BCASCREG      (1         ),
    .PREG          (1         ),
    .OPMODEREG     (1         ),
    .MREG          (0         ),
    .CREG          (0         ),
    .ADREG         (0         ),
    .DREG          (0         ),
    .INMODEREG     (0         ),
    .ALUMODEREG    (0         ),
    .CARRYINREG    (0         ),
    .CARRYINSELREG (0         )
  ) core_dsps_3_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_3_A[33:0]    ), //i
    .B             (core_dsps_3_3_B[23:0]    ), //i
    .C             (58'h0                    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Mac_47_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_3_PCOUT[57:0]), //o
    .OPMODE        (core_dsps_3_3_OPMODE[8:0]), //i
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
  assign core_wDelayed_0 = core_preW[23 : 0];
  assign core_wDelayed_1 = core_preW[47 : 24];
  assign core_wDelayed_2 = core_preW[71 : 48];
  assign core_wDelayed_3 = core_preW[95 : 72];
  assign core_xDelayed_0 = core_preAct[15 : 0];
  assign core_xDelayed_1 = core_preAct[31 : 16];
  assign core_xDelayed_2 = core_preAct[47 : 32];
  assign core_xDelayed_3 = core_preAct[63 : 48];
  assign _zz_A = core_wDelayed_0[2 : 0];
  assign _zz_A_1 = core_wDelayed_0[5 : 3];
  assign _zz_A_2 = _zz_A[2];
  assign _zz_A_3 = {{_zz__zz_A_3,(_zz_A_2 ? 20'hfffff : 20'h0)},_zz_A};
  assign dsp58Mac_A = {(_zz_A_3[26] ? 7'h7f : 7'h0),_zz_A_3};
  assign dsp58Mac_B = {(core_xDelayed_0[15] ? 8'hff : 8'h0),core_xDelayed_0};
  assign _zz_A_4 = core_wDelayed_4[2 : 0];
  assign _zz_A_5 = core_wDelayed_4[5 : 3];
  assign _zz_A_6 = _zz_A_4[2];
  assign _zz_A_7 = {{_zz__zz_A_7,(_zz_A_6 ? 20'hfffff : 20'h0)},_zz_A_4};
  assign dsp58Mac_1_A = {(_zz_A_7[26] ? 7'h7f : 7'h0),_zz_A_7};
  assign dsp58Mac_1_B = {(core_xDelayed_4[15] ? 8'hff : 8'h0),core_xDelayed_4};
  assign _zz_A_8 = core_wDelayed_8[2 : 0];
  assign _zz_A_9 = core_wDelayed_8[5 : 3];
  assign _zz_A_10 = _zz_A_8[2];
  assign _zz_A_11 = {{_zz__zz_A_11,(_zz_A_10 ? 20'hfffff : 20'h0)},_zz_A_8};
  assign dsp58Mac_2_A = {(_zz_A_11[26] ? 7'h7f : 7'h0),_zz_A_11};
  assign dsp58Mac_2_B = {(core_xDelayed_8[15] ? 8'hff : 8'h0),core_xDelayed_8};
  assign _zz_A_12 = core_wDelayed_12[2 : 0];
  assign _zz_A_13 = core_wDelayed_12[5 : 3];
  assign _zz_A_14 = _zz_A_12[2];
  assign _zz_A_15 = {{_zz__zz_A_15,(_zz_A_14 ? 20'hfffff : 20'h0)},_zz_A_12};
  assign core_dsps_0_0_A = {(_zz_A_15[26] ? 7'h7f : 7'h0),_zz_A_15};
  assign core_dsps_0_0_B = {(core_xDelayed_12[15] ? 8'hff : 8'h0),core_xDelayed_12};
  assign core_dsps_0_0_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_16 = core_wDelayed_1[2 : 0];
  assign _zz_A_17 = core_wDelayed_1[5 : 3];
  assign _zz_A_18 = _zz_A_16[2];
  assign _zz_A_19 = {{_zz__zz_A_19,(_zz_A_18 ? 20'hfffff : 20'h0)},_zz_A_16};
  assign dsp58Mac_3_A = {(_zz_A_19[26] ? 7'h7f : 7'h0),_zz_A_19};
  assign dsp58Mac_3_B = {(core_xDelayed_1[15] ? 8'hff : 8'h0),core_xDelayed_1};
  assign _zz_A_20 = core_wDelayed_5[2 : 0];
  assign _zz_A_21 = core_wDelayed_5[5 : 3];
  assign _zz_A_22 = _zz_A_20[2];
  assign _zz_A_23 = {{_zz__zz_A_23,(_zz_A_22 ? 20'hfffff : 20'h0)},_zz_A_20};
  assign dsp58Mac_4_A = {(_zz_A_23[26] ? 7'h7f : 7'h0),_zz_A_23};
  assign dsp58Mac_4_B = {(core_xDelayed_5[15] ? 8'hff : 8'h0),core_xDelayed_5};
  assign _zz_A_24 = core_wDelayed_9[2 : 0];
  assign _zz_A_25 = core_wDelayed_9[5 : 3];
  assign _zz_A_26 = _zz_A_24[2];
  assign _zz_A_27 = {{_zz__zz_A_27,(_zz_A_26 ? 20'hfffff : 20'h0)},_zz_A_24};
  assign dsp58Mac_5_A = {(_zz_A_27[26] ? 7'h7f : 7'h0),_zz_A_27};
  assign dsp58Mac_5_B = {(core_xDelayed_9[15] ? 8'hff : 8'h0),core_xDelayed_9};
  assign _zz_A_28 = core_wDelayed_13[2 : 0];
  assign _zz_A_29 = core_wDelayed_13[5 : 3];
  assign _zz_A_30 = _zz_A_28[2];
  assign _zz_A_31 = {{_zz__zz_A_31,(_zz_A_30 ? 20'hfffff : 20'h0)},_zz_A_28};
  assign core_dsps_0_1_A = {(_zz_A_31[26] ? 7'h7f : 7'h0),_zz_A_31};
  assign core_dsps_0_1_B = {(core_xDelayed_13[15] ? 8'hff : 8'h0),core_xDelayed_13};
  assign core_dsps_0_1_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_32 = core_wDelayed_2[2 : 0];
  assign _zz_A_33 = core_wDelayed_2[5 : 3];
  assign _zz_A_34 = _zz_A_32[2];
  assign _zz_A_35 = {{_zz__zz_A_35,(_zz_A_34 ? 20'hfffff : 20'h0)},_zz_A_32};
  assign dsp58Mac_6_A = {(_zz_A_35[26] ? 7'h7f : 7'h0),_zz_A_35};
  assign dsp58Mac_6_B = {(core_xDelayed_2[15] ? 8'hff : 8'h0),core_xDelayed_2};
  assign _zz_A_36 = core_wDelayed_6[2 : 0];
  assign _zz_A_37 = core_wDelayed_6[5 : 3];
  assign _zz_A_38 = _zz_A_36[2];
  assign _zz_A_39 = {{_zz__zz_A_39,(_zz_A_38 ? 20'hfffff : 20'h0)},_zz_A_36};
  assign dsp58Mac_7_A = {(_zz_A_39[26] ? 7'h7f : 7'h0),_zz_A_39};
  assign dsp58Mac_7_B = {(core_xDelayed_6[15] ? 8'hff : 8'h0),core_xDelayed_6};
  assign _zz_A_40 = core_wDelayed_10[2 : 0];
  assign _zz_A_41 = core_wDelayed_10[5 : 3];
  assign _zz_A_42 = _zz_A_40[2];
  assign _zz_A_43 = {{_zz__zz_A_43,(_zz_A_42 ? 20'hfffff : 20'h0)},_zz_A_40};
  assign dsp58Mac_8_A = {(_zz_A_43[26] ? 7'h7f : 7'h0),_zz_A_43};
  assign dsp58Mac_8_B = {(core_xDelayed_10[15] ? 8'hff : 8'h0),core_xDelayed_10};
  assign _zz_A_44 = core_wDelayed_14[2 : 0];
  assign _zz_A_45 = core_wDelayed_14[5 : 3];
  assign _zz_A_46 = _zz_A_44[2];
  assign _zz_A_47 = {{_zz__zz_A_47,(_zz_A_46 ? 20'hfffff : 20'h0)},_zz_A_44};
  assign core_dsps_0_2_A = {(_zz_A_47[26] ? 7'h7f : 7'h0),_zz_A_47};
  assign core_dsps_0_2_B = {(core_xDelayed_14[15] ? 8'hff : 8'h0),core_xDelayed_14};
  assign core_dsps_0_2_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_48 = core_wDelayed_3[2 : 0];
  assign _zz_A_49 = core_wDelayed_3[5 : 3];
  assign _zz_A_50 = _zz_A_48[2];
  assign _zz_A_51 = {{_zz__zz_A_51,(_zz_A_50 ? 20'hfffff : 20'h0)},_zz_A_48};
  assign dsp58Mac_9_A = {(_zz_A_51[26] ? 7'h7f : 7'h0),_zz_A_51};
  assign dsp58Mac_9_B = {(core_xDelayed_3[15] ? 8'hff : 8'h0),core_xDelayed_3};
  assign _zz_A_52 = core_wDelayed_7[2 : 0];
  assign _zz_A_53 = core_wDelayed_7[5 : 3];
  assign _zz_A_54 = _zz_A_52[2];
  assign _zz_A_55 = {{_zz__zz_A_55,(_zz_A_54 ? 20'hfffff : 20'h0)},_zz_A_52};
  assign dsp58Mac_10_A = {(_zz_A_55[26] ? 7'h7f : 7'h0),_zz_A_55};
  assign dsp58Mac_10_B = {(core_xDelayed_7[15] ? 8'hff : 8'h0),core_xDelayed_7};
  assign _zz_A_56 = core_wDelayed_11[2 : 0];
  assign _zz_A_57 = core_wDelayed_11[5 : 3];
  assign _zz_A_58 = _zz_A_56[2];
  assign _zz_A_59 = {{_zz__zz_A_59,(_zz_A_58 ? 20'hfffff : 20'h0)},_zz_A_56};
  assign dsp58Mac_11_A = {(_zz_A_59[26] ? 7'h7f : 7'h0),_zz_A_59};
  assign dsp58Mac_11_B = {(core_xDelayed_11[15] ? 8'hff : 8'h0),core_xDelayed_11};
  assign _zz_A_60 = core_wDelayed_15[2 : 0];
  assign _zz_A_61 = core_wDelayed_15[5 : 3];
  assign _zz_A_62 = _zz_A_60[2];
  assign _zz_A_63 = {{_zz__zz_A_63,(_zz_A_62 ? 20'hfffff : 20'h0)},_zz_A_60};
  assign core_dsps_0_3_A = {(_zz_A_63[26] ? 7'h7f : 7'h0),_zz_A_63};
  assign core_dsps_0_3_B = {(core_xDelayed_15[15] ? 8'hff : 8'h0),core_xDelayed_15};
  assign core_dsps_0_3_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_64 = core_wDelayed_0[8 : 6];
  assign _zz_A_65 = core_wDelayed_0[11 : 9];
  assign _zz_A_66 = _zz_A_64[2];
  assign _zz_A_67 = {{_zz__zz_A_67,(_zz_A_66 ? 20'hfffff : 20'h0)},_zz_A_64};
  assign dsp58Mac_12_A = {(_zz_A_67[26] ? 7'h7f : 7'h0),_zz_A_67};
  assign dsp58Mac_12_B = {(core_xDelayed_0[15] ? 8'hff : 8'h0),core_xDelayed_0};
  assign _zz_A_68 = core_wDelayed_4[8 : 6];
  assign _zz_A_69 = core_wDelayed_4[11 : 9];
  assign _zz_A_70 = _zz_A_68[2];
  assign _zz_A_71 = {{_zz__zz_A_71,(_zz_A_70 ? 20'hfffff : 20'h0)},_zz_A_68};
  assign dsp58Mac_13_A = {(_zz_A_71[26] ? 7'h7f : 7'h0),_zz_A_71};
  assign dsp58Mac_13_B = {(core_xDelayed_4[15] ? 8'hff : 8'h0),core_xDelayed_4};
  assign _zz_A_72 = core_wDelayed_8[8 : 6];
  assign _zz_A_73 = core_wDelayed_8[11 : 9];
  assign _zz_A_74 = _zz_A_72[2];
  assign _zz_A_75 = {{_zz__zz_A_75,(_zz_A_74 ? 20'hfffff : 20'h0)},_zz_A_72};
  assign dsp58Mac_14_A = {(_zz_A_75[26] ? 7'h7f : 7'h0),_zz_A_75};
  assign dsp58Mac_14_B = {(core_xDelayed_8[15] ? 8'hff : 8'h0),core_xDelayed_8};
  assign _zz_A_76 = core_wDelayed_12[8 : 6];
  assign _zz_A_77 = core_wDelayed_12[11 : 9];
  assign _zz_A_78 = _zz_A_76[2];
  assign _zz_A_79 = {{_zz__zz_A_79,(_zz_A_78 ? 20'hfffff : 20'h0)},_zz_A_76};
  assign core_dsps_1_0_A = {(_zz_A_79[26] ? 7'h7f : 7'h0),_zz_A_79};
  assign core_dsps_1_0_B = {(core_xDelayed_12[15] ? 8'hff : 8'h0),core_xDelayed_12};
  assign core_dsps_1_0_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_80 = core_wDelayed_1[8 : 6];
  assign _zz_A_81 = core_wDelayed_1[11 : 9];
  assign _zz_A_82 = _zz_A_80[2];
  assign _zz_A_83 = {{_zz__zz_A_83,(_zz_A_82 ? 20'hfffff : 20'h0)},_zz_A_80};
  assign dsp58Mac_15_A = {(_zz_A_83[26] ? 7'h7f : 7'h0),_zz_A_83};
  assign dsp58Mac_15_B = {(core_xDelayed_1[15] ? 8'hff : 8'h0),core_xDelayed_1};
  assign _zz_A_84 = core_wDelayed_5[8 : 6];
  assign _zz_A_85 = core_wDelayed_5[11 : 9];
  assign _zz_A_86 = _zz_A_84[2];
  assign _zz_A_87 = {{_zz__zz_A_87,(_zz_A_86 ? 20'hfffff : 20'h0)},_zz_A_84};
  assign dsp58Mac_16_A = {(_zz_A_87[26] ? 7'h7f : 7'h0),_zz_A_87};
  assign dsp58Mac_16_B = {(core_xDelayed_5[15] ? 8'hff : 8'h0),core_xDelayed_5};
  assign _zz_A_88 = core_wDelayed_9[8 : 6];
  assign _zz_A_89 = core_wDelayed_9[11 : 9];
  assign _zz_A_90 = _zz_A_88[2];
  assign _zz_A_91 = {{_zz__zz_A_91,(_zz_A_90 ? 20'hfffff : 20'h0)},_zz_A_88};
  assign dsp58Mac_17_A = {(_zz_A_91[26] ? 7'h7f : 7'h0),_zz_A_91};
  assign dsp58Mac_17_B = {(core_xDelayed_9[15] ? 8'hff : 8'h0),core_xDelayed_9};
  assign _zz_A_92 = core_wDelayed_13[8 : 6];
  assign _zz_A_93 = core_wDelayed_13[11 : 9];
  assign _zz_A_94 = _zz_A_92[2];
  assign _zz_A_95 = {{_zz__zz_A_95,(_zz_A_94 ? 20'hfffff : 20'h0)},_zz_A_92};
  assign core_dsps_1_1_A = {(_zz_A_95[26] ? 7'h7f : 7'h0),_zz_A_95};
  assign core_dsps_1_1_B = {(core_xDelayed_13[15] ? 8'hff : 8'h0),core_xDelayed_13};
  assign core_dsps_1_1_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_96 = core_wDelayed_2[8 : 6];
  assign _zz_A_97 = core_wDelayed_2[11 : 9];
  assign _zz_A_98 = _zz_A_96[2];
  assign _zz_A_99 = {{_zz__zz_A_99,(_zz_A_98 ? 20'hfffff : 20'h0)},_zz_A_96};
  assign dsp58Mac_18_A = {(_zz_A_99[26] ? 7'h7f : 7'h0),_zz_A_99};
  assign dsp58Mac_18_B = {(core_xDelayed_2[15] ? 8'hff : 8'h0),core_xDelayed_2};
  assign _zz_A_100 = core_wDelayed_6[8 : 6];
  assign _zz_A_101 = core_wDelayed_6[11 : 9];
  assign _zz_A_102 = _zz_A_100[2];
  assign _zz_A_103 = {{_zz__zz_A_103,(_zz_A_102 ? 20'hfffff : 20'h0)},_zz_A_100};
  assign dsp58Mac_19_A = {(_zz_A_103[26] ? 7'h7f : 7'h0),_zz_A_103};
  assign dsp58Mac_19_B = {(core_xDelayed_6[15] ? 8'hff : 8'h0),core_xDelayed_6};
  assign _zz_A_104 = core_wDelayed_10[8 : 6];
  assign _zz_A_105 = core_wDelayed_10[11 : 9];
  assign _zz_A_106 = _zz_A_104[2];
  assign _zz_A_107 = {{_zz__zz_A_107,(_zz_A_106 ? 20'hfffff : 20'h0)},_zz_A_104};
  assign dsp58Mac_20_A = {(_zz_A_107[26] ? 7'h7f : 7'h0),_zz_A_107};
  assign dsp58Mac_20_B = {(core_xDelayed_10[15] ? 8'hff : 8'h0),core_xDelayed_10};
  assign _zz_A_108 = core_wDelayed_14[8 : 6];
  assign _zz_A_109 = core_wDelayed_14[11 : 9];
  assign _zz_A_110 = _zz_A_108[2];
  assign _zz_A_111 = {{_zz__zz_A_111,(_zz_A_110 ? 20'hfffff : 20'h0)},_zz_A_108};
  assign core_dsps_1_2_A = {(_zz_A_111[26] ? 7'h7f : 7'h0),_zz_A_111};
  assign core_dsps_1_2_B = {(core_xDelayed_14[15] ? 8'hff : 8'h0),core_xDelayed_14};
  assign core_dsps_1_2_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_112 = core_wDelayed_3[8 : 6];
  assign _zz_A_113 = core_wDelayed_3[11 : 9];
  assign _zz_A_114 = _zz_A_112[2];
  assign _zz_A_115 = {{_zz__zz_A_115,(_zz_A_114 ? 20'hfffff : 20'h0)},_zz_A_112};
  assign dsp58Mac_21_A = {(_zz_A_115[26] ? 7'h7f : 7'h0),_zz_A_115};
  assign dsp58Mac_21_B = {(core_xDelayed_3[15] ? 8'hff : 8'h0),core_xDelayed_3};
  assign _zz_A_116 = core_wDelayed_7[8 : 6];
  assign _zz_A_117 = core_wDelayed_7[11 : 9];
  assign _zz_A_118 = _zz_A_116[2];
  assign _zz_A_119 = {{_zz__zz_A_119,(_zz_A_118 ? 20'hfffff : 20'h0)},_zz_A_116};
  assign dsp58Mac_22_A = {(_zz_A_119[26] ? 7'h7f : 7'h0),_zz_A_119};
  assign dsp58Mac_22_B = {(core_xDelayed_7[15] ? 8'hff : 8'h0),core_xDelayed_7};
  assign _zz_A_120 = core_wDelayed_11[8 : 6];
  assign _zz_A_121 = core_wDelayed_11[11 : 9];
  assign _zz_A_122 = _zz_A_120[2];
  assign _zz_A_123 = {{_zz__zz_A_123,(_zz_A_122 ? 20'hfffff : 20'h0)},_zz_A_120};
  assign dsp58Mac_23_A = {(_zz_A_123[26] ? 7'h7f : 7'h0),_zz_A_123};
  assign dsp58Mac_23_B = {(core_xDelayed_11[15] ? 8'hff : 8'h0),core_xDelayed_11};
  assign _zz_A_124 = core_wDelayed_15[8 : 6];
  assign _zz_A_125 = core_wDelayed_15[11 : 9];
  assign _zz_A_126 = _zz_A_124[2];
  assign _zz_A_127 = {{_zz__zz_A_127,(_zz_A_126 ? 20'hfffff : 20'h0)},_zz_A_124};
  assign core_dsps_1_3_A = {(_zz_A_127[26] ? 7'h7f : 7'h0),_zz_A_127};
  assign core_dsps_1_3_B = {(core_xDelayed_15[15] ? 8'hff : 8'h0),core_xDelayed_15};
  assign core_dsps_1_3_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_128 = core_wDelayed_0[14 : 12];
  assign _zz_A_129 = core_wDelayed_0[17 : 15];
  assign _zz_A_130 = _zz_A_128[2];
  assign _zz_A_131 = {{_zz__zz_A_131,(_zz_A_130 ? 20'hfffff : 20'h0)},_zz_A_128};
  assign dsp58Mac_24_A = {(_zz_A_131[26] ? 7'h7f : 7'h0),_zz_A_131};
  assign dsp58Mac_24_B = {(core_xDelayed_0[15] ? 8'hff : 8'h0),core_xDelayed_0};
  assign _zz_A_132 = core_wDelayed_4[14 : 12];
  assign _zz_A_133 = core_wDelayed_4[17 : 15];
  assign _zz_A_134 = _zz_A_132[2];
  assign _zz_A_135 = {{_zz__zz_A_135,(_zz_A_134 ? 20'hfffff : 20'h0)},_zz_A_132};
  assign dsp58Mac_25_A = {(_zz_A_135[26] ? 7'h7f : 7'h0),_zz_A_135};
  assign dsp58Mac_25_B = {(core_xDelayed_4[15] ? 8'hff : 8'h0),core_xDelayed_4};
  assign _zz_A_136 = core_wDelayed_8[14 : 12];
  assign _zz_A_137 = core_wDelayed_8[17 : 15];
  assign _zz_A_138 = _zz_A_136[2];
  assign _zz_A_139 = {{_zz__zz_A_139,(_zz_A_138 ? 20'hfffff : 20'h0)},_zz_A_136};
  assign dsp58Mac_26_A = {(_zz_A_139[26] ? 7'h7f : 7'h0),_zz_A_139};
  assign dsp58Mac_26_B = {(core_xDelayed_8[15] ? 8'hff : 8'h0),core_xDelayed_8};
  assign _zz_A_140 = core_wDelayed_12[14 : 12];
  assign _zz_A_141 = core_wDelayed_12[17 : 15];
  assign _zz_A_142 = _zz_A_140[2];
  assign _zz_A_143 = {{_zz__zz_A_143,(_zz_A_142 ? 20'hfffff : 20'h0)},_zz_A_140};
  assign core_dsps_2_0_A = {(_zz_A_143[26] ? 7'h7f : 7'h0),_zz_A_143};
  assign core_dsps_2_0_B = {(core_xDelayed_12[15] ? 8'hff : 8'h0),core_xDelayed_12};
  assign core_dsps_2_0_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_144 = core_wDelayed_1[14 : 12];
  assign _zz_A_145 = core_wDelayed_1[17 : 15];
  assign _zz_A_146 = _zz_A_144[2];
  assign _zz_A_147 = {{_zz__zz_A_147,(_zz_A_146 ? 20'hfffff : 20'h0)},_zz_A_144};
  assign dsp58Mac_27_A = {(_zz_A_147[26] ? 7'h7f : 7'h0),_zz_A_147};
  assign dsp58Mac_27_B = {(core_xDelayed_1[15] ? 8'hff : 8'h0),core_xDelayed_1};
  assign _zz_A_148 = core_wDelayed_5[14 : 12];
  assign _zz_A_149 = core_wDelayed_5[17 : 15];
  assign _zz_A_150 = _zz_A_148[2];
  assign _zz_A_151 = {{_zz__zz_A_151,(_zz_A_150 ? 20'hfffff : 20'h0)},_zz_A_148};
  assign dsp58Mac_28_A = {(_zz_A_151[26] ? 7'h7f : 7'h0),_zz_A_151};
  assign dsp58Mac_28_B = {(core_xDelayed_5[15] ? 8'hff : 8'h0),core_xDelayed_5};
  assign _zz_A_152 = core_wDelayed_9[14 : 12];
  assign _zz_A_153 = core_wDelayed_9[17 : 15];
  assign _zz_A_154 = _zz_A_152[2];
  assign _zz_A_155 = {{_zz__zz_A_155,(_zz_A_154 ? 20'hfffff : 20'h0)},_zz_A_152};
  assign dsp58Mac_29_A = {(_zz_A_155[26] ? 7'h7f : 7'h0),_zz_A_155};
  assign dsp58Mac_29_B = {(core_xDelayed_9[15] ? 8'hff : 8'h0),core_xDelayed_9};
  assign _zz_A_156 = core_wDelayed_13[14 : 12];
  assign _zz_A_157 = core_wDelayed_13[17 : 15];
  assign _zz_A_158 = _zz_A_156[2];
  assign _zz_A_159 = {{_zz__zz_A_159,(_zz_A_158 ? 20'hfffff : 20'h0)},_zz_A_156};
  assign core_dsps_2_1_A = {(_zz_A_159[26] ? 7'h7f : 7'h0),_zz_A_159};
  assign core_dsps_2_1_B = {(core_xDelayed_13[15] ? 8'hff : 8'h0),core_xDelayed_13};
  assign core_dsps_2_1_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_160 = core_wDelayed_2[14 : 12];
  assign _zz_A_161 = core_wDelayed_2[17 : 15];
  assign _zz_A_162 = _zz_A_160[2];
  assign _zz_A_163 = {{_zz__zz_A_163,(_zz_A_162 ? 20'hfffff : 20'h0)},_zz_A_160};
  assign dsp58Mac_30_A = {(_zz_A_163[26] ? 7'h7f : 7'h0),_zz_A_163};
  assign dsp58Mac_30_B = {(core_xDelayed_2[15] ? 8'hff : 8'h0),core_xDelayed_2};
  assign _zz_A_164 = core_wDelayed_6[14 : 12];
  assign _zz_A_165 = core_wDelayed_6[17 : 15];
  assign _zz_A_166 = _zz_A_164[2];
  assign _zz_A_167 = {{_zz__zz_A_167,(_zz_A_166 ? 20'hfffff : 20'h0)},_zz_A_164};
  assign dsp58Mac_31_A = {(_zz_A_167[26] ? 7'h7f : 7'h0),_zz_A_167};
  assign dsp58Mac_31_B = {(core_xDelayed_6[15] ? 8'hff : 8'h0),core_xDelayed_6};
  assign _zz_A_168 = core_wDelayed_10[14 : 12];
  assign _zz_A_169 = core_wDelayed_10[17 : 15];
  assign _zz_A_170 = _zz_A_168[2];
  assign _zz_A_171 = {{_zz__zz_A_171,(_zz_A_170 ? 20'hfffff : 20'h0)},_zz_A_168};
  assign dsp58Mac_32_A = {(_zz_A_171[26] ? 7'h7f : 7'h0),_zz_A_171};
  assign dsp58Mac_32_B = {(core_xDelayed_10[15] ? 8'hff : 8'h0),core_xDelayed_10};
  assign _zz_A_172 = core_wDelayed_14[14 : 12];
  assign _zz_A_173 = core_wDelayed_14[17 : 15];
  assign _zz_A_174 = _zz_A_172[2];
  assign _zz_A_175 = {{_zz__zz_A_175,(_zz_A_174 ? 20'hfffff : 20'h0)},_zz_A_172};
  assign core_dsps_2_2_A = {(_zz_A_175[26] ? 7'h7f : 7'h0),_zz_A_175};
  assign core_dsps_2_2_B = {(core_xDelayed_14[15] ? 8'hff : 8'h0),core_xDelayed_14};
  assign core_dsps_2_2_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_176 = core_wDelayed_3[14 : 12];
  assign _zz_A_177 = core_wDelayed_3[17 : 15];
  assign _zz_A_178 = _zz_A_176[2];
  assign _zz_A_179 = {{_zz__zz_A_179,(_zz_A_178 ? 20'hfffff : 20'h0)},_zz_A_176};
  assign dsp58Mac_33_A = {(_zz_A_179[26] ? 7'h7f : 7'h0),_zz_A_179};
  assign dsp58Mac_33_B = {(core_xDelayed_3[15] ? 8'hff : 8'h0),core_xDelayed_3};
  assign _zz_A_180 = core_wDelayed_7[14 : 12];
  assign _zz_A_181 = core_wDelayed_7[17 : 15];
  assign _zz_A_182 = _zz_A_180[2];
  assign _zz_A_183 = {{_zz__zz_A_183,(_zz_A_182 ? 20'hfffff : 20'h0)},_zz_A_180};
  assign dsp58Mac_34_A = {(_zz_A_183[26] ? 7'h7f : 7'h0),_zz_A_183};
  assign dsp58Mac_34_B = {(core_xDelayed_7[15] ? 8'hff : 8'h0),core_xDelayed_7};
  assign _zz_A_184 = core_wDelayed_11[14 : 12];
  assign _zz_A_185 = core_wDelayed_11[17 : 15];
  assign _zz_A_186 = _zz_A_184[2];
  assign _zz_A_187 = {{_zz__zz_A_187,(_zz_A_186 ? 20'hfffff : 20'h0)},_zz_A_184};
  assign dsp58Mac_35_A = {(_zz_A_187[26] ? 7'h7f : 7'h0),_zz_A_187};
  assign dsp58Mac_35_B = {(core_xDelayed_11[15] ? 8'hff : 8'h0),core_xDelayed_11};
  assign _zz_A_188 = core_wDelayed_15[14 : 12];
  assign _zz_A_189 = core_wDelayed_15[17 : 15];
  assign _zz_A_190 = _zz_A_188[2];
  assign _zz_A_191 = {{_zz__zz_A_191,(_zz_A_190 ? 20'hfffff : 20'h0)},_zz_A_188};
  assign core_dsps_2_3_A = {(_zz_A_191[26] ? 7'h7f : 7'h0),_zz_A_191};
  assign core_dsps_2_3_B = {(core_xDelayed_15[15] ? 8'hff : 8'h0),core_xDelayed_15};
  assign core_dsps_2_3_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_192 = core_wDelayed_0[20 : 18];
  assign _zz_A_193 = core_wDelayed_0[23 : 21];
  assign _zz_A_194 = _zz_A_192[2];
  assign _zz_A_195 = {{_zz__zz_A_195,(_zz_A_194 ? 20'hfffff : 20'h0)},_zz_A_192};
  assign dsp58Mac_36_A = {(_zz_A_195[26] ? 7'h7f : 7'h0),_zz_A_195};
  assign dsp58Mac_36_B = {(core_xDelayed_0[15] ? 8'hff : 8'h0),core_xDelayed_0};
  assign _zz_A_196 = core_wDelayed_4[20 : 18];
  assign _zz_A_197 = core_wDelayed_4[23 : 21];
  assign _zz_A_198 = _zz_A_196[2];
  assign _zz_A_199 = {{_zz__zz_A_199,(_zz_A_198 ? 20'hfffff : 20'h0)},_zz_A_196};
  assign dsp58Mac_37_A = {(_zz_A_199[26] ? 7'h7f : 7'h0),_zz_A_199};
  assign dsp58Mac_37_B = {(core_xDelayed_4[15] ? 8'hff : 8'h0),core_xDelayed_4};
  assign _zz_A_200 = core_wDelayed_8[20 : 18];
  assign _zz_A_201 = core_wDelayed_8[23 : 21];
  assign _zz_A_202 = _zz_A_200[2];
  assign _zz_A_203 = {{_zz__zz_A_203,(_zz_A_202 ? 20'hfffff : 20'h0)},_zz_A_200};
  assign dsp58Mac_38_A = {(_zz_A_203[26] ? 7'h7f : 7'h0),_zz_A_203};
  assign dsp58Mac_38_B = {(core_xDelayed_8[15] ? 8'hff : 8'h0),core_xDelayed_8};
  assign _zz_A_204 = core_wDelayed_12[20 : 18];
  assign _zz_A_205 = core_wDelayed_12[23 : 21];
  assign _zz_A_206 = _zz_A_204[2];
  assign _zz_A_207 = {{_zz__zz_A_207,(_zz_A_206 ? 20'hfffff : 20'h0)},_zz_A_204};
  assign core_dsps_3_0_A = {(_zz_A_207[26] ? 7'h7f : 7'h0),_zz_A_207};
  assign core_dsps_3_0_B = {(core_xDelayed_12[15] ? 8'hff : 8'h0),core_xDelayed_12};
  assign core_dsps_3_0_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_208 = core_wDelayed_1[20 : 18];
  assign _zz_A_209 = core_wDelayed_1[23 : 21];
  assign _zz_A_210 = _zz_A_208[2];
  assign _zz_A_211 = {{_zz__zz_A_211,(_zz_A_210 ? 20'hfffff : 20'h0)},_zz_A_208};
  assign dsp58Mac_39_A = {(_zz_A_211[26] ? 7'h7f : 7'h0),_zz_A_211};
  assign dsp58Mac_39_B = {(core_xDelayed_1[15] ? 8'hff : 8'h0),core_xDelayed_1};
  assign _zz_A_212 = core_wDelayed_5[20 : 18];
  assign _zz_A_213 = core_wDelayed_5[23 : 21];
  assign _zz_A_214 = _zz_A_212[2];
  assign _zz_A_215 = {{_zz__zz_A_215,(_zz_A_214 ? 20'hfffff : 20'h0)},_zz_A_212};
  assign dsp58Mac_40_A = {(_zz_A_215[26] ? 7'h7f : 7'h0),_zz_A_215};
  assign dsp58Mac_40_B = {(core_xDelayed_5[15] ? 8'hff : 8'h0),core_xDelayed_5};
  assign _zz_A_216 = core_wDelayed_9[20 : 18];
  assign _zz_A_217 = core_wDelayed_9[23 : 21];
  assign _zz_A_218 = _zz_A_216[2];
  assign _zz_A_219 = {{_zz__zz_A_219,(_zz_A_218 ? 20'hfffff : 20'h0)},_zz_A_216};
  assign dsp58Mac_41_A = {(_zz_A_219[26] ? 7'h7f : 7'h0),_zz_A_219};
  assign dsp58Mac_41_B = {(core_xDelayed_9[15] ? 8'hff : 8'h0),core_xDelayed_9};
  assign _zz_A_220 = core_wDelayed_13[20 : 18];
  assign _zz_A_221 = core_wDelayed_13[23 : 21];
  assign _zz_A_222 = _zz_A_220[2];
  assign _zz_A_223 = {{_zz__zz_A_223,(_zz_A_222 ? 20'hfffff : 20'h0)},_zz_A_220};
  assign core_dsps_3_1_A = {(_zz_A_223[26] ? 7'h7f : 7'h0),_zz_A_223};
  assign core_dsps_3_1_B = {(core_xDelayed_13[15] ? 8'hff : 8'h0),core_xDelayed_13};
  assign core_dsps_3_1_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_224 = core_wDelayed_2[20 : 18];
  assign _zz_A_225 = core_wDelayed_2[23 : 21];
  assign _zz_A_226 = _zz_A_224[2];
  assign _zz_A_227 = {{_zz__zz_A_227,(_zz_A_226 ? 20'hfffff : 20'h0)},_zz_A_224};
  assign dsp58Mac_42_A = {(_zz_A_227[26] ? 7'h7f : 7'h0),_zz_A_227};
  assign dsp58Mac_42_B = {(core_xDelayed_2[15] ? 8'hff : 8'h0),core_xDelayed_2};
  assign _zz_A_228 = core_wDelayed_6[20 : 18];
  assign _zz_A_229 = core_wDelayed_6[23 : 21];
  assign _zz_A_230 = _zz_A_228[2];
  assign _zz_A_231 = {{_zz__zz_A_231,(_zz_A_230 ? 20'hfffff : 20'h0)},_zz_A_228};
  assign dsp58Mac_43_A = {(_zz_A_231[26] ? 7'h7f : 7'h0),_zz_A_231};
  assign dsp58Mac_43_B = {(core_xDelayed_6[15] ? 8'hff : 8'h0),core_xDelayed_6};
  assign _zz_A_232 = core_wDelayed_10[20 : 18];
  assign _zz_A_233 = core_wDelayed_10[23 : 21];
  assign _zz_A_234 = _zz_A_232[2];
  assign _zz_A_235 = {{_zz__zz_A_235,(_zz_A_234 ? 20'hfffff : 20'h0)},_zz_A_232};
  assign dsp58Mac_44_A = {(_zz_A_235[26] ? 7'h7f : 7'h0),_zz_A_235};
  assign dsp58Mac_44_B = {(core_xDelayed_10[15] ? 8'hff : 8'h0),core_xDelayed_10};
  assign _zz_A_236 = core_wDelayed_14[20 : 18];
  assign _zz_A_237 = core_wDelayed_14[23 : 21];
  assign _zz_A_238 = _zz_A_236[2];
  assign _zz_A_239 = {{_zz__zz_A_239,(_zz_A_238 ? 20'hfffff : 20'h0)},_zz_A_236};
  assign core_dsps_3_2_A = {(_zz_A_239[26] ? 7'h7f : 7'h0),_zz_A_239};
  assign core_dsps_3_2_B = {(core_xDelayed_14[15] ? 8'hff : 8'h0),core_xDelayed_14};
  assign core_dsps_3_2_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign _zz_A_240 = core_wDelayed_3[20 : 18];
  assign _zz_A_241 = core_wDelayed_3[23 : 21];
  assign _zz_A_242 = _zz_A_240[2];
  assign _zz_A_243 = {{_zz__zz_A_243,(_zz_A_242 ? 20'hfffff : 20'h0)},_zz_A_240};
  assign dsp58Mac_45_A = {(_zz_A_243[26] ? 7'h7f : 7'h0),_zz_A_243};
  assign dsp58Mac_45_B = {(core_xDelayed_3[15] ? 8'hff : 8'h0),core_xDelayed_3};
  assign _zz_A_244 = core_wDelayed_7[20 : 18];
  assign _zz_A_245 = core_wDelayed_7[23 : 21];
  assign _zz_A_246 = _zz_A_244[2];
  assign _zz_A_247 = {{_zz__zz_A_247,(_zz_A_246 ? 20'hfffff : 20'h0)},_zz_A_244};
  assign dsp58Mac_46_A = {(_zz_A_247[26] ? 7'h7f : 7'h0),_zz_A_247};
  assign dsp58Mac_46_B = {(core_xDelayed_7[15] ? 8'hff : 8'h0),core_xDelayed_7};
  assign _zz_A_248 = core_wDelayed_11[20 : 18];
  assign _zz_A_249 = core_wDelayed_11[23 : 21];
  assign _zz_A_250 = _zz_A_248[2];
  assign _zz_A_251 = {{_zz__zz_A_251,(_zz_A_250 ? 20'hfffff : 20'h0)},_zz_A_248};
  assign dsp58Mac_47_A = {(_zz_A_251[26] ? 7'h7f : 7'h0),_zz_A_251};
  assign dsp58Mac_47_B = {(core_xDelayed_11[15] ? 8'hff : 8'h0),core_xDelayed_11};
  assign _zz_A_252 = core_wDelayed_15[20 : 18];
  assign _zz_A_253 = core_wDelayed_15[23 : 21];
  assign _zz_A_254 = _zz_A_252[2];
  assign _zz_A_255 = {{_zz__zz_A_255,(_zz_A_254 ? 20'hfffff : 20'h0)},_zz_A_252};
  assign core_dsps_3_3_A = {(_zz_A_255[26] ? 7'h7f : 7'h0),_zz_A_255};
  assign core_dsps_3_3_B = {(core_xDelayed_15[15] ? 8'hff : 8'h0),core_xDelayed_15};
  assign core_dsps_3_3_OPMODE = ((core_firstD_3 && core_validD_3) ? 9'h015 : 9'h095);
  assign core_captureEnable = (core_lastD_5 && core_validD_5);
  assign when_W3A16GptqG128_l146 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_1 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_2 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_3 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_4 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_5 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_6 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_7 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_8 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_9 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_10 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_11 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_12 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_13 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_14 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l146_15 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_1 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_2 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_3 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_4 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_5 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_6 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_7 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_8 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_9 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_10 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_11 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_12 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_13 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_14 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l154_15 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_1 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_2 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_3 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_4 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_5 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_6 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_7 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_8 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_9 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_10 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_11 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_12 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_13 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_14 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l162_15 = (ce && core_captureEnable);
  assign when_W3A16GptqG128_l183 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l192 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_1 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l183_1 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_2 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l192_1 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_3 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l183_2 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_4 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l192_2 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_5 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l183_3 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_6 = (ce && core_sumValid);
  assign when_W3A16GptqG128_l192_3 = (ce && core_capValid);
  assign when_W3A16GptqG128_l197_7 = (ce && core_sumValid);
  assign out_valid = core_outValidReg;
  assign out_data = {{{{{{{core_outData_7,core_outData_6},core_outData_5},core_outData_4},core_outData_3},core_outData_2},core_outData_1},core_outData_0};
  always @(posedge clk) begin
    if(rst) begin
      core_step <= 3'b000;
      core_preW <= 384'h0;
      core_preValid <= 1'b0;
      core_preFirst <= 1'b0;
      core_preLast <= 1'b0;
      core_validD_1 <= 1'b0;
      core_validD_2 <= 1'b0;
      core_validD_3 <= 1'b0;
      core_validD_4 <= 1'b0;
      core_validD_5 <= 1'b0;
      core_firstD_1 <= 1'b0;
      core_firstD_2 <= 1'b0;
      core_firstD_3 <= 1'b0;
      core_firstD_4 <= 1'b0;
      core_lastD_1 <= 1'b0;
      core_lastD_2 <= 1'b0;
      core_lastD_3 <= 1'b0;
      core_lastD_4 <= 1'b0;
      core_lastD_5 <= 1'b0;
      core_wDelayed_4 <= 24'h0;
      core_wDelayed_5 <= 24'h0;
      core_wDelayed_6 <= 24'h0;
      core_wDelayed_7 <= 24'h0;
      _zz_core_wDelayed_8 <= 24'h0;
      core_wDelayed_8 <= 24'h0;
      _zz_core_wDelayed_9 <= 24'h0;
      core_wDelayed_9 <= 24'h0;
      _zz_core_wDelayed_10 <= 24'h0;
      core_wDelayed_10 <= 24'h0;
      _zz_core_wDelayed_11 <= 24'h0;
      core_wDelayed_11 <= 24'h0;
      _zz_core_wDelayed_12 <= 24'h0;
      _zz_core_wDelayed_12_1 <= 24'h0;
      core_wDelayed_12 <= 24'h0;
      _zz_core_wDelayed_13 <= 24'h0;
      _zz_core_wDelayed_13_1 <= 24'h0;
      core_wDelayed_13 <= 24'h0;
      _zz_core_wDelayed_14 <= 24'h0;
      _zz_core_wDelayed_14_1 <= 24'h0;
      core_wDelayed_14 <= 24'h0;
      _zz_core_wDelayed_15 <= 24'h0;
      _zz_core_wDelayed_15_1 <= 24'h0;
      core_wDelayed_15 <= 24'h0;
      core_capLo_0_0 <= 23'h0;
      core_capLo_0_1 <= 23'h0;
      core_capLo_0_2 <= 23'h0;
      core_capLo_0_3 <= 23'h0;
      core_capLo_1_0 <= 23'h0;
      core_capLo_1_1 <= 23'h0;
      core_capLo_1_2 <= 23'h0;
      core_capLo_1_3 <= 23'h0;
      core_capLo_2_0 <= 23'h0;
      core_capLo_2_1 <= 23'h0;
      core_capLo_2_2 <= 23'h0;
      core_capLo_2_3 <= 23'h0;
      core_capLo_3_0 <= 23'h0;
      core_capLo_3_1 <= 23'h0;
      core_capLo_3_2 <= 23'h0;
      core_capLo_3_3 <= 23'h0;
      core_capHi_0_0 <= 24'h0;
      core_capHi_0_1 <= 24'h0;
      core_capHi_0_2 <= 24'h0;
      core_capHi_0_3 <= 24'h0;
      core_capHi_1_0 <= 24'h0;
      core_capHi_1_1 <= 24'h0;
      core_capHi_1_2 <= 24'h0;
      core_capHi_1_3 <= 24'h0;
      core_capHi_2_0 <= 24'h0;
      core_capHi_2_1 <= 24'h0;
      core_capHi_2_2 <= 24'h0;
      core_capHi_2_3 <= 24'h0;
      core_capHi_3_0 <= 24'h0;
      core_capHi_3_1 <= 24'h0;
      core_capHi_3_2 <= 24'h0;
      core_capHi_3_3 <= 24'h0;
      core_capBorrow_0_0 <= 1'b0;
      core_capBorrow_0_1 <= 1'b0;
      core_capBorrow_0_2 <= 1'b0;
      core_capBorrow_0_3 <= 1'b0;
      core_capBorrow_1_0 <= 1'b0;
      core_capBorrow_1_1 <= 1'b0;
      core_capBorrow_1_2 <= 1'b0;
      core_capBorrow_1_3 <= 1'b0;
      core_capBorrow_2_0 <= 1'b0;
      core_capBorrow_2_1 <= 1'b0;
      core_capBorrow_2_2 <= 1'b0;
      core_capBorrow_2_3 <= 1'b0;
      core_capBorrow_3_0 <= 1'b0;
      core_capBorrow_3_1 <= 1'b0;
      core_capBorrow_3_2 <= 1'b0;
      core_capBorrow_3_3 <= 1'b0;
      core_capValid <= 1'b0;
      core_sumValid <= 1'b0;
      core_outValidReg <= 1'b0;
      _zz_core_outData_0 <= 25'h0;
      _zz_core_outData_0_1 <= 25'h0;
      core_outData_0 <= 25'h0;
      _zz_core_outData_1 <= 25'h0;
      _zz_core_outData_1_1 <= 25'h0;
      core_outData_1 <= 25'h0;
      _zz_core_outData_2 <= 25'h0;
      _zz_core_outData_2_1 <= 25'h0;
      core_outData_2 <= 25'h0;
      _zz_core_outData_3 <= 25'h0;
      _zz_core_outData_3_1 <= 25'h0;
      core_outData_3 <= 25'h0;
      _zz_core_outData_4 <= 25'h0;
      _zz_core_outData_4_1 <= 25'h0;
      core_outData_4 <= 25'h0;
      _zz_core_outData_5 <= 25'h0;
      _zz_core_outData_5_1 <= 25'h0;
      core_outData_5 <= 25'h0;
      _zz_core_outData_6 <= 25'h0;
      _zz_core_outData_6_1 <= 25'h0;
      core_outData_6 <= 25'h0;
      _zz_core_outData_7 <= 25'h0;
      _zz_core_outData_7_1 <= 25'h0;
      core_outData_7 <= 25'h0;
    end else begin
      if(core_take) begin
        core_step <= (core_step + 3'b001);
      end
      if(ce) begin
        core_preW <= (in_valid ? in_weight : 384'h0);
      end
      if(ce) begin
        core_preValid <= in_valid;
      end
      if(ce) begin
        core_preFirst <= (core_step == 3'b000);
      end
      if(ce) begin
        core_preLast <= (core_step == 3'b111);
      end
      if(ce) begin
        core_validD_1 <= core_preValid;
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
        core_firstD_1 <= core_preFirst;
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
        core_lastD_1 <= core_preLast;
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
        core_wDelayed_4 <= core_preW[119 : 96];
      end
      if(ce) begin
        core_wDelayed_5 <= core_preW[143 : 120];
      end
      if(ce) begin
        core_wDelayed_6 <= core_preW[167 : 144];
      end
      if(ce) begin
        core_wDelayed_7 <= core_preW[191 : 168];
      end
      if(ce) begin
        _zz_core_wDelayed_8 <= core_preW[215 : 192];
      end
      if(ce) begin
        core_wDelayed_8 <= _zz_core_wDelayed_8;
      end
      if(ce) begin
        _zz_core_wDelayed_9 <= core_preW[239 : 216];
      end
      if(ce) begin
        core_wDelayed_9 <= _zz_core_wDelayed_9;
      end
      if(ce) begin
        _zz_core_wDelayed_10 <= core_preW[263 : 240];
      end
      if(ce) begin
        core_wDelayed_10 <= _zz_core_wDelayed_10;
      end
      if(ce) begin
        _zz_core_wDelayed_11 <= core_preW[287 : 264];
      end
      if(ce) begin
        core_wDelayed_11 <= _zz_core_wDelayed_11;
      end
      if(ce) begin
        _zz_core_wDelayed_12 <= core_preW[311 : 288];
      end
      if(ce) begin
        _zz_core_wDelayed_12_1 <= _zz_core_wDelayed_12;
      end
      if(ce) begin
        core_wDelayed_12 <= _zz_core_wDelayed_12_1;
      end
      if(ce) begin
        _zz_core_wDelayed_13 <= core_preW[335 : 312];
      end
      if(ce) begin
        _zz_core_wDelayed_13_1 <= _zz_core_wDelayed_13;
      end
      if(ce) begin
        core_wDelayed_13 <= _zz_core_wDelayed_13_1;
      end
      if(ce) begin
        _zz_core_wDelayed_14 <= core_preW[359 : 336];
      end
      if(ce) begin
        _zz_core_wDelayed_14_1 <= _zz_core_wDelayed_14;
      end
      if(ce) begin
        core_wDelayed_14 <= _zz_core_wDelayed_14_1;
      end
      if(ce) begin
        _zz_core_wDelayed_15 <= core_preW[383 : 360];
      end
      if(ce) begin
        _zz_core_wDelayed_15_1 <= _zz_core_wDelayed_15;
      end
      if(ce) begin
        core_wDelayed_15 <= _zz_core_wDelayed_15_1;
      end
      if(when_W3A16GptqG128_l146) begin
        core_capLo_0_0 <= core_dsps_0_0_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_1) begin
        core_capLo_0_1 <= core_dsps_0_1_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_2) begin
        core_capLo_0_2 <= core_dsps_0_2_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_3) begin
        core_capLo_0_3 <= core_dsps_0_3_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_4) begin
        core_capLo_1_0 <= core_dsps_1_0_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_5) begin
        core_capLo_1_1 <= core_dsps_1_1_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_6) begin
        core_capLo_1_2 <= core_dsps_1_2_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_7) begin
        core_capLo_1_3 <= core_dsps_1_3_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_8) begin
        core_capLo_2_0 <= core_dsps_2_0_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_9) begin
        core_capLo_2_1 <= core_dsps_2_1_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_10) begin
        core_capLo_2_2 <= core_dsps_2_2_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_11) begin
        core_capLo_2_3 <= core_dsps_2_3_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_12) begin
        core_capLo_3_0 <= core_dsps_3_0_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_13) begin
        core_capLo_3_1 <= core_dsps_3_1_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_14) begin
        core_capLo_3_2 <= core_dsps_3_2_P[22 : 0];
      end
      if(when_W3A16GptqG128_l146_15) begin
        core_capLo_3_3 <= core_dsps_3_3_P[22 : 0];
      end
      if(when_W3A16GptqG128_l154) begin
        core_capHi_0_0 <= core_dsps_0_0_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_1) begin
        core_capHi_0_1 <= core_dsps_0_1_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_2) begin
        core_capHi_0_2 <= core_dsps_0_2_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_3) begin
        core_capHi_0_3 <= core_dsps_0_3_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_4) begin
        core_capHi_1_0 <= core_dsps_1_0_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_5) begin
        core_capHi_1_1 <= core_dsps_1_1_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_6) begin
        core_capHi_1_2 <= core_dsps_1_2_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_7) begin
        core_capHi_1_3 <= core_dsps_1_3_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_8) begin
        core_capHi_2_0 <= core_dsps_2_0_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_9) begin
        core_capHi_2_1 <= core_dsps_2_1_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_10) begin
        core_capHi_2_2 <= core_dsps_2_2_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_11) begin
        core_capHi_2_3 <= core_dsps_2_3_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_12) begin
        core_capHi_3_0 <= core_dsps_3_0_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_13) begin
        core_capHi_3_1 <= core_dsps_3_1_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_14) begin
        core_capHi_3_2 <= core_dsps_3_2_P[46 : 23];
      end
      if(when_W3A16GptqG128_l154_15) begin
        core_capHi_3_3 <= core_dsps_3_3_P[46 : 23];
      end
      if(when_W3A16GptqG128_l162) begin
        core_capBorrow_0_0 <= core_dsps_0_0_P[22];
      end
      if(when_W3A16GptqG128_l162_1) begin
        core_capBorrow_0_1 <= core_dsps_0_1_P[22];
      end
      if(when_W3A16GptqG128_l162_2) begin
        core_capBorrow_0_2 <= core_dsps_0_2_P[22];
      end
      if(when_W3A16GptqG128_l162_3) begin
        core_capBorrow_0_3 <= core_dsps_0_3_P[22];
      end
      if(when_W3A16GptqG128_l162_4) begin
        core_capBorrow_1_0 <= core_dsps_1_0_P[22];
      end
      if(when_W3A16GptqG128_l162_5) begin
        core_capBorrow_1_1 <= core_dsps_1_1_P[22];
      end
      if(when_W3A16GptqG128_l162_6) begin
        core_capBorrow_1_2 <= core_dsps_1_2_P[22];
      end
      if(when_W3A16GptqG128_l162_7) begin
        core_capBorrow_1_3 <= core_dsps_1_3_P[22];
      end
      if(when_W3A16GptqG128_l162_8) begin
        core_capBorrow_2_0 <= core_dsps_2_0_P[22];
      end
      if(when_W3A16GptqG128_l162_9) begin
        core_capBorrow_2_1 <= core_dsps_2_1_P[22];
      end
      if(when_W3A16GptqG128_l162_10) begin
        core_capBorrow_2_2 <= core_dsps_2_2_P[22];
      end
      if(when_W3A16GptqG128_l162_11) begin
        core_capBorrow_2_3 <= core_dsps_2_3_P[22];
      end
      if(when_W3A16GptqG128_l162_12) begin
        core_capBorrow_3_0 <= core_dsps_3_0_P[22];
      end
      if(when_W3A16GptqG128_l162_13) begin
        core_capBorrow_3_1 <= core_dsps_3_1_P[22];
      end
      if(when_W3A16GptqG128_l162_14) begin
        core_capBorrow_3_2 <= core_dsps_3_2_P[22];
      end
      if(when_W3A16GptqG128_l162_15) begin
        core_capBorrow_3_3 <= core_dsps_3_3_P[22];
      end
      if(ce) begin
        core_capValid <= core_captureEnable;
      end
      if(ce) begin
        core_sumValid <= core_capValid;
      end
      if(ce) begin
        core_outValidReg <= core_sumValid;
      end
      if(when_W3A16GptqG128_l183) begin
        _zz_core_outData_0 <= ($signed(_zz__zz_core_outData_0) + $signed(_zz__zz_core_outData_0_1));
        _zz_core_outData_0_1 <= ($signed(_zz__zz_core_outData_0_1_1) + $signed(_zz__zz_core_outData_0_1_2));
      end
      if(when_W3A16GptqG128_l197) begin
        core_outData_0 <= ($signed(_zz_core_outData_0) + $signed(_zz_core_outData_0_1));
      end
      if(when_W3A16GptqG128_l192) begin
        _zz_core_outData_1 <= ($signed(_zz__zz_core_outData_1) + $signed(_zz__zz_core_outData_1_1));
        _zz_core_outData_1_1 <= ($signed(_zz__zz_core_outData_1_1_1) + $signed(_zz__zz_core_outData_1_1_4));
      end
      if(when_W3A16GptqG128_l197_1) begin
        core_outData_1 <= ($signed(_zz_core_outData_1) + $signed(_zz_core_outData_1_1));
      end
      if(when_W3A16GptqG128_l183_1) begin
        _zz_core_outData_2 <= ($signed(_zz__zz_core_outData_2) + $signed(_zz__zz_core_outData_2_1));
        _zz_core_outData_2_1 <= ($signed(_zz__zz_core_outData_2_1_1) + $signed(_zz__zz_core_outData_2_1_2));
      end
      if(when_W3A16GptqG128_l197_2) begin
        core_outData_2 <= ($signed(_zz_core_outData_2) + $signed(_zz_core_outData_2_1));
      end
      if(when_W3A16GptqG128_l192_1) begin
        _zz_core_outData_3 <= ($signed(_zz__zz_core_outData_3) + $signed(_zz__zz_core_outData_3_1));
        _zz_core_outData_3_1 <= ($signed(_zz__zz_core_outData_3_1_1) + $signed(_zz__zz_core_outData_3_1_4));
      end
      if(when_W3A16GptqG128_l197_3) begin
        core_outData_3 <= ($signed(_zz_core_outData_3) + $signed(_zz_core_outData_3_1));
      end
      if(when_W3A16GptqG128_l183_2) begin
        _zz_core_outData_4 <= ($signed(_zz__zz_core_outData_4) + $signed(_zz__zz_core_outData_4_1));
        _zz_core_outData_4_1 <= ($signed(_zz__zz_core_outData_4_1_1) + $signed(_zz__zz_core_outData_4_1_2));
      end
      if(when_W3A16GptqG128_l197_4) begin
        core_outData_4 <= ($signed(_zz_core_outData_4) + $signed(_zz_core_outData_4_1));
      end
      if(when_W3A16GptqG128_l192_2) begin
        _zz_core_outData_5 <= ($signed(_zz__zz_core_outData_5) + $signed(_zz__zz_core_outData_5_1));
        _zz_core_outData_5_1 <= ($signed(_zz__zz_core_outData_5_1_1) + $signed(_zz__zz_core_outData_5_1_4));
      end
      if(when_W3A16GptqG128_l197_5) begin
        core_outData_5 <= ($signed(_zz_core_outData_5) + $signed(_zz_core_outData_5_1));
      end
      if(when_W3A16GptqG128_l183_3) begin
        _zz_core_outData_6 <= ($signed(_zz__zz_core_outData_6) + $signed(_zz__zz_core_outData_6_1));
        _zz_core_outData_6_1 <= ($signed(_zz__zz_core_outData_6_1_1) + $signed(_zz__zz_core_outData_6_1_2));
      end
      if(when_W3A16GptqG128_l197_6) begin
        core_outData_6 <= ($signed(_zz_core_outData_6) + $signed(_zz_core_outData_6_1));
      end
      if(when_W3A16GptqG128_l192_3) begin
        _zz_core_outData_7 <= ($signed(_zz__zz_core_outData_7) + $signed(_zz__zz_core_outData_7_1));
        _zz_core_outData_7_1 <= ($signed(_zz__zz_core_outData_7_1_1) + $signed(_zz__zz_core_outData_7_1_4));
      end
      if(when_W3A16GptqG128_l197_7) begin
        core_outData_7 <= ($signed(_zz_core_outData_7) + $signed(_zz_core_outData_7_1));
      end
    end
  end

  always @(posedge clk) begin
    if(ce) begin
      core_preAct <= in_act;
    end
    if(ce) begin
      core_xDelayed_4 <= core_preAct[79 : 64];
    end
    if(ce) begin
      core_xDelayed_5 <= core_preAct[95 : 80];
    end
    if(ce) begin
      core_xDelayed_6 <= core_preAct[111 : 96];
    end
    if(ce) begin
      core_xDelayed_7 <= core_preAct[127 : 112];
    end
    if(ce) begin
      _zz_core_xDelayed_8 <= core_preAct[143 : 128];
    end
    if(ce) begin
      core_xDelayed_8 <= _zz_core_xDelayed_8;
    end
    if(ce) begin
      _zz_core_xDelayed_9 <= core_preAct[159 : 144];
    end
    if(ce) begin
      core_xDelayed_9 <= _zz_core_xDelayed_9;
    end
    if(ce) begin
      _zz_core_xDelayed_10 <= core_preAct[175 : 160];
    end
    if(ce) begin
      core_xDelayed_10 <= _zz_core_xDelayed_10;
    end
    if(ce) begin
      _zz_core_xDelayed_11 <= core_preAct[191 : 176];
    end
    if(ce) begin
      core_xDelayed_11 <= _zz_core_xDelayed_11;
    end
    if(ce) begin
      _zz_core_xDelayed_12 <= core_preAct[207 : 192];
    end
    if(ce) begin
      _zz_core_xDelayed_12_1 <= _zz_core_xDelayed_12;
    end
    if(ce) begin
      core_xDelayed_12 <= _zz_core_xDelayed_12_1;
    end
    if(ce) begin
      _zz_core_xDelayed_13 <= core_preAct[223 : 208];
    end
    if(ce) begin
      _zz_core_xDelayed_13_1 <= _zz_core_xDelayed_13;
    end
    if(ce) begin
      core_xDelayed_13 <= _zz_core_xDelayed_13_1;
    end
    if(ce) begin
      _zz_core_xDelayed_14 <= core_preAct[239 : 224];
    end
    if(ce) begin
      _zz_core_xDelayed_14_1 <= _zz_core_xDelayed_14;
    end
    if(ce) begin
      core_xDelayed_14 <= _zz_core_xDelayed_14_1;
    end
    if(ce) begin
      _zz_core_xDelayed_15 <= core_preAct[255 : 240];
    end
    if(ce) begin
      _zz_core_xDelayed_15_1 <= _zz_core_xDelayed_15;
    end
    if(ce) begin
      core_xDelayed_15 <= _zz_core_xDelayed_15_1;
    end
  end


endmodule
