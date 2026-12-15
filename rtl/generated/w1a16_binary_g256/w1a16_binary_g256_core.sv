// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : w1a16_binary_g256_core
// SPDX-License-Identifier: MIT
// Generated from rtl/spinal/; edit Scala and run cmake --build <build-dir> --target rtl-gen.

`timescale 1ns/1ps
module w1a16_binary_g256_core (
  input  wire          clk,
  input  wire          rst,
  input  wire          ce,
  input  wire          in_act_valid,
  output wire          in_act_ready,
  input  wire [511:0]  in_act,
  input  wire          in_weight_valid,
  output wire          in_weight_ready,
  input  wire [511:0]  in_weight,
  output wire          out_valid,
  output wire [191:0]  out_data
);

  wire       [33:0]   dsp58Simd_A;
  wire       [23:0]   dsp58Simd_B;
  wire       [57:0]   dsp58Simd_C;
  wire       [33:0]   core_dsps_0_0_A;
  wire       [23:0]   core_dsps_0_0_B;
  wire       [57:0]   core_dsps_0_0_C;
  wire                lut62_I0;
  wire                lut62_I1;
  wire                lut62_I2;
  wire                lut62_1_I0;
  wire                lut62_1_I1;
  wire                lut62_1_I2;
  wire                lut62_2_I0;
  wire                lut62_2_I1;
  wire                lut62_2_I2;
  wire                lut62_3_I0;
  wire                lut62_3_I1;
  wire                lut62_3_I2;
  wire                lut62_4_I0;
  wire                lut62_4_I1;
  wire                lut62_4_I2;
  wire                lut62_5_I0;
  wire                lut62_5_I1;
  wire                lut62_5_I2;
  wire                lut62_6_I0;
  wire                lut62_6_I1;
  wire                lut62_6_I2;
  wire                lut62_7_I0;
  wire                lut62_7_I1;
  wire                lut62_7_I2;
  wire       [33:0]   dsp58Simd_1_A;
  wire       [23:0]   dsp58Simd_1_B;
  wire       [57:0]   dsp58Simd_1_C;
  wire       [33:0]   core_dsps_0_1_A;
  wire       [23:0]   core_dsps_0_1_B;
  wire       [57:0]   core_dsps_0_1_C;
  wire                lut62_8_I0;
  wire                lut62_8_I1;
  wire                lut62_8_I2;
  wire                lut62_9_I0;
  wire                lut62_9_I1;
  wire                lut62_9_I2;
  wire                lut62_10_I0;
  wire                lut62_10_I1;
  wire                lut62_10_I2;
  wire                lut62_11_I0;
  wire                lut62_11_I1;
  wire                lut62_11_I2;
  wire                lut62_12_I0;
  wire                lut62_12_I1;
  wire                lut62_12_I2;
  wire                lut62_13_I0;
  wire                lut62_13_I1;
  wire                lut62_13_I2;
  wire                lut62_14_I0;
  wire                lut62_14_I1;
  wire                lut62_14_I2;
  wire                lut62_15_I0;
  wire                lut62_15_I1;
  wire                lut62_15_I2;
  wire       [33:0]   dsp58Simd_2_A;
  wire       [23:0]   dsp58Simd_2_B;
  wire       [57:0]   dsp58Simd_2_C;
  wire       [33:0]   core_dsps_0_2_A;
  wire       [23:0]   core_dsps_0_2_B;
  wire       [57:0]   core_dsps_0_2_C;
  wire                lut62_16_I0;
  wire                lut62_16_I1;
  wire                lut62_16_I2;
  wire                lut62_17_I0;
  wire                lut62_17_I1;
  wire                lut62_17_I2;
  wire                lut62_18_I0;
  wire                lut62_18_I1;
  wire                lut62_18_I2;
  wire                lut62_19_I0;
  wire                lut62_19_I1;
  wire                lut62_19_I2;
  wire                lut62_20_I0;
  wire                lut62_20_I1;
  wire                lut62_20_I2;
  wire                lut62_21_I0;
  wire                lut62_21_I1;
  wire                lut62_21_I2;
  wire                lut62_22_I0;
  wire                lut62_22_I1;
  wire                lut62_22_I2;
  wire                lut62_23_I0;
  wire                lut62_23_I1;
  wire                lut62_23_I2;
  wire       [33:0]   dsp58Simd_3_A;
  wire       [23:0]   dsp58Simd_3_B;
  wire       [57:0]   dsp58Simd_3_C;
  wire       [33:0]   core_dsps_0_3_A;
  wire       [23:0]   core_dsps_0_3_B;
  wire       [57:0]   core_dsps_0_3_C;
  wire                lut62_24_I0;
  wire                lut62_24_I1;
  wire                lut62_24_I2;
  wire                lut62_25_I0;
  wire                lut62_25_I1;
  wire                lut62_25_I2;
  wire                lut62_26_I0;
  wire                lut62_26_I1;
  wire                lut62_26_I2;
  wire                lut62_27_I0;
  wire                lut62_27_I1;
  wire                lut62_27_I2;
  wire                lut62_28_I0;
  wire                lut62_28_I1;
  wire                lut62_28_I2;
  wire                lut62_29_I0;
  wire                lut62_29_I1;
  wire                lut62_29_I2;
  wire                lut62_30_I0;
  wire                lut62_30_I1;
  wire                lut62_30_I2;
  wire                lut62_31_I0;
  wire                lut62_31_I1;
  wire                lut62_31_I2;
  wire       [33:0]   dsp58Simd_4_A;
  wire       [23:0]   dsp58Simd_4_B;
  wire       [57:0]   dsp58Simd_4_C;
  wire       [33:0]   core_dsps_1_0_A;
  wire       [23:0]   core_dsps_1_0_B;
  wire       [57:0]   core_dsps_1_0_C;
  wire                lut62_32_I0;
  wire                lut62_32_I1;
  wire                lut62_32_I2;
  wire                lut62_33_I0;
  wire                lut62_33_I1;
  wire                lut62_33_I2;
  wire                lut62_34_I0;
  wire                lut62_34_I1;
  wire                lut62_34_I2;
  wire                lut62_35_I0;
  wire                lut62_35_I1;
  wire                lut62_35_I2;
  wire                lut62_36_I0;
  wire                lut62_36_I1;
  wire                lut62_36_I2;
  wire                lut62_37_I0;
  wire                lut62_37_I1;
  wire                lut62_37_I2;
  wire                lut62_38_I0;
  wire                lut62_38_I1;
  wire                lut62_38_I2;
  wire                lut62_39_I0;
  wire                lut62_39_I1;
  wire                lut62_39_I2;
  wire       [33:0]   dsp58Simd_5_A;
  wire       [23:0]   dsp58Simd_5_B;
  wire       [57:0]   dsp58Simd_5_C;
  wire       [33:0]   core_dsps_1_1_A;
  wire       [23:0]   core_dsps_1_1_B;
  wire       [57:0]   core_dsps_1_1_C;
  wire                lut62_40_I0;
  wire                lut62_40_I1;
  wire                lut62_40_I2;
  wire                lut62_41_I0;
  wire                lut62_41_I1;
  wire                lut62_41_I2;
  wire                lut62_42_I0;
  wire                lut62_42_I1;
  wire                lut62_42_I2;
  wire                lut62_43_I0;
  wire                lut62_43_I1;
  wire                lut62_43_I2;
  wire                lut62_44_I0;
  wire                lut62_44_I1;
  wire                lut62_44_I2;
  wire                lut62_45_I0;
  wire                lut62_45_I1;
  wire                lut62_45_I2;
  wire                lut62_46_I0;
  wire                lut62_46_I1;
  wire                lut62_46_I2;
  wire                lut62_47_I0;
  wire                lut62_47_I1;
  wire                lut62_47_I2;
  wire       [33:0]   dsp58Simd_6_A;
  wire       [23:0]   dsp58Simd_6_B;
  wire       [57:0]   dsp58Simd_6_C;
  wire       [33:0]   core_dsps_1_2_A;
  wire       [23:0]   core_dsps_1_2_B;
  wire       [57:0]   core_dsps_1_2_C;
  wire                lut62_48_I0;
  wire                lut62_48_I1;
  wire                lut62_48_I2;
  wire                lut62_49_I0;
  wire                lut62_49_I1;
  wire                lut62_49_I2;
  wire                lut62_50_I0;
  wire                lut62_50_I1;
  wire                lut62_50_I2;
  wire                lut62_51_I0;
  wire                lut62_51_I1;
  wire                lut62_51_I2;
  wire                lut62_52_I0;
  wire                lut62_52_I1;
  wire                lut62_52_I2;
  wire                lut62_53_I0;
  wire                lut62_53_I1;
  wire                lut62_53_I2;
  wire                lut62_54_I0;
  wire                lut62_54_I1;
  wire                lut62_54_I2;
  wire                lut62_55_I0;
  wire                lut62_55_I1;
  wire                lut62_55_I2;
  wire       [33:0]   dsp58Simd_7_A;
  wire       [23:0]   dsp58Simd_7_B;
  wire       [57:0]   dsp58Simd_7_C;
  wire       [33:0]   core_dsps_1_3_A;
  wire       [23:0]   core_dsps_1_3_B;
  wire       [57:0]   core_dsps_1_3_C;
  wire                lut62_56_I0;
  wire                lut62_56_I1;
  wire                lut62_56_I2;
  wire                lut62_57_I0;
  wire                lut62_57_I1;
  wire                lut62_57_I2;
  wire                lut62_58_I0;
  wire                lut62_58_I1;
  wire                lut62_58_I2;
  wire                lut62_59_I0;
  wire                lut62_59_I1;
  wire                lut62_59_I2;
  wire                lut62_60_I0;
  wire                lut62_60_I1;
  wire                lut62_60_I2;
  wire                lut62_61_I0;
  wire                lut62_61_I1;
  wire                lut62_61_I2;
  wire                lut62_62_I0;
  wire                lut62_62_I1;
  wire                lut62_62_I2;
  wire                lut62_63_I0;
  wire                lut62_63_I1;
  wire                lut62_63_I2;
  wire       [33:0]   dsp58Simd_8_A;
  wire       [23:0]   dsp58Simd_8_B;
  wire       [57:0]   dsp58Simd_8_C;
  wire       [33:0]   core_dsps_2_0_A;
  wire       [23:0]   core_dsps_2_0_B;
  wire       [57:0]   core_dsps_2_0_C;
  wire                lut62_64_I0;
  wire                lut62_64_I1;
  wire                lut62_64_I2;
  wire                lut62_65_I0;
  wire                lut62_65_I1;
  wire                lut62_65_I2;
  wire                lut62_66_I0;
  wire                lut62_66_I1;
  wire                lut62_66_I2;
  wire                lut62_67_I0;
  wire                lut62_67_I1;
  wire                lut62_67_I2;
  wire                lut62_68_I0;
  wire                lut62_68_I1;
  wire                lut62_68_I2;
  wire                lut62_69_I0;
  wire                lut62_69_I1;
  wire                lut62_69_I2;
  wire                lut62_70_I0;
  wire                lut62_70_I1;
  wire                lut62_70_I2;
  wire                lut62_71_I0;
  wire                lut62_71_I1;
  wire                lut62_71_I2;
  wire       [33:0]   dsp58Simd_9_A;
  wire       [23:0]   dsp58Simd_9_B;
  wire       [57:0]   dsp58Simd_9_C;
  wire       [33:0]   core_dsps_2_1_A;
  wire       [23:0]   core_dsps_2_1_B;
  wire       [57:0]   core_dsps_2_1_C;
  wire                lut62_72_I0;
  wire                lut62_72_I1;
  wire                lut62_72_I2;
  wire                lut62_73_I0;
  wire                lut62_73_I1;
  wire                lut62_73_I2;
  wire                lut62_74_I0;
  wire                lut62_74_I1;
  wire                lut62_74_I2;
  wire                lut62_75_I0;
  wire                lut62_75_I1;
  wire                lut62_75_I2;
  wire                lut62_76_I0;
  wire                lut62_76_I1;
  wire                lut62_76_I2;
  wire                lut62_77_I0;
  wire                lut62_77_I1;
  wire                lut62_77_I2;
  wire                lut62_78_I0;
  wire                lut62_78_I1;
  wire                lut62_78_I2;
  wire                lut62_79_I0;
  wire                lut62_79_I1;
  wire                lut62_79_I2;
  wire       [33:0]   dsp58Simd_10_A;
  wire       [23:0]   dsp58Simd_10_B;
  wire       [57:0]   dsp58Simd_10_C;
  wire       [33:0]   core_dsps_2_2_A;
  wire       [23:0]   core_dsps_2_2_B;
  wire       [57:0]   core_dsps_2_2_C;
  wire                lut62_80_I0;
  wire                lut62_80_I1;
  wire                lut62_80_I2;
  wire                lut62_81_I0;
  wire                lut62_81_I1;
  wire                lut62_81_I2;
  wire                lut62_82_I0;
  wire                lut62_82_I1;
  wire                lut62_82_I2;
  wire                lut62_83_I0;
  wire                lut62_83_I1;
  wire                lut62_83_I2;
  wire                lut62_84_I0;
  wire                lut62_84_I1;
  wire                lut62_84_I2;
  wire                lut62_85_I0;
  wire                lut62_85_I1;
  wire                lut62_85_I2;
  wire                lut62_86_I0;
  wire                lut62_86_I1;
  wire                lut62_86_I2;
  wire                lut62_87_I0;
  wire                lut62_87_I1;
  wire                lut62_87_I2;
  wire       [33:0]   dsp58Simd_11_A;
  wire       [23:0]   dsp58Simd_11_B;
  wire       [57:0]   dsp58Simd_11_C;
  wire       [33:0]   core_dsps_2_3_A;
  wire       [23:0]   core_dsps_2_3_B;
  wire       [57:0]   core_dsps_2_3_C;
  wire                lut62_88_I0;
  wire                lut62_88_I1;
  wire                lut62_88_I2;
  wire                lut62_89_I0;
  wire                lut62_89_I1;
  wire                lut62_89_I2;
  wire                lut62_90_I0;
  wire                lut62_90_I1;
  wire                lut62_90_I2;
  wire                lut62_91_I0;
  wire                lut62_91_I1;
  wire                lut62_91_I2;
  wire                lut62_92_I0;
  wire                lut62_92_I1;
  wire                lut62_92_I2;
  wire                lut62_93_I0;
  wire                lut62_93_I1;
  wire                lut62_93_I2;
  wire                lut62_94_I0;
  wire                lut62_94_I1;
  wire                lut62_94_I2;
  wire                lut62_95_I0;
  wire                lut62_95_I1;
  wire                lut62_95_I2;
  wire       [33:0]   dsp58Simd_12_A;
  wire       [23:0]   dsp58Simd_12_B;
  wire       [57:0]   dsp58Simd_12_C;
  wire       [33:0]   core_dsps_3_0_A;
  wire       [23:0]   core_dsps_3_0_B;
  wire       [57:0]   core_dsps_3_0_C;
  wire                lut62_96_I0;
  wire                lut62_96_I1;
  wire                lut62_96_I2;
  wire                lut62_97_I0;
  wire                lut62_97_I1;
  wire                lut62_97_I2;
  wire                lut62_98_I0;
  wire                lut62_98_I1;
  wire                lut62_98_I2;
  wire                lut62_99_I0;
  wire                lut62_99_I1;
  wire                lut62_99_I2;
  wire                lut62_100_I0;
  wire                lut62_100_I1;
  wire                lut62_100_I2;
  wire                lut62_101_I0;
  wire                lut62_101_I1;
  wire                lut62_101_I2;
  wire                lut62_102_I0;
  wire                lut62_102_I1;
  wire                lut62_102_I2;
  wire                lut62_103_I0;
  wire                lut62_103_I1;
  wire                lut62_103_I2;
  wire       [33:0]   dsp58Simd_13_A;
  wire       [23:0]   dsp58Simd_13_B;
  wire       [57:0]   dsp58Simd_13_C;
  wire       [33:0]   core_dsps_3_1_A;
  wire       [23:0]   core_dsps_3_1_B;
  wire       [57:0]   core_dsps_3_1_C;
  wire                lut62_104_I0;
  wire                lut62_104_I1;
  wire                lut62_104_I2;
  wire                lut62_105_I0;
  wire                lut62_105_I1;
  wire                lut62_105_I2;
  wire                lut62_106_I0;
  wire                lut62_106_I1;
  wire                lut62_106_I2;
  wire                lut62_107_I0;
  wire                lut62_107_I1;
  wire                lut62_107_I2;
  wire                lut62_108_I0;
  wire                lut62_108_I1;
  wire                lut62_108_I2;
  wire                lut62_109_I0;
  wire                lut62_109_I1;
  wire                lut62_109_I2;
  wire                lut62_110_I0;
  wire                lut62_110_I1;
  wire                lut62_110_I2;
  wire                lut62_111_I0;
  wire                lut62_111_I1;
  wire                lut62_111_I2;
  wire       [33:0]   dsp58Simd_14_A;
  wire       [23:0]   dsp58Simd_14_B;
  wire       [57:0]   dsp58Simd_14_C;
  wire       [33:0]   core_dsps_3_2_A;
  wire       [23:0]   core_dsps_3_2_B;
  wire       [57:0]   core_dsps_3_2_C;
  wire                lut62_112_I0;
  wire                lut62_112_I1;
  wire                lut62_112_I2;
  wire                lut62_113_I0;
  wire                lut62_113_I1;
  wire                lut62_113_I2;
  wire                lut62_114_I0;
  wire                lut62_114_I1;
  wire                lut62_114_I2;
  wire                lut62_115_I0;
  wire                lut62_115_I1;
  wire                lut62_115_I2;
  wire                lut62_116_I0;
  wire                lut62_116_I1;
  wire                lut62_116_I2;
  wire                lut62_117_I0;
  wire                lut62_117_I1;
  wire                lut62_117_I2;
  wire                lut62_118_I0;
  wire                lut62_118_I1;
  wire                lut62_118_I2;
  wire                lut62_119_I0;
  wire                lut62_119_I1;
  wire                lut62_119_I2;
  wire       [33:0]   dsp58Simd_15_A;
  wire       [23:0]   dsp58Simd_15_B;
  wire       [57:0]   dsp58Simd_15_C;
  wire       [33:0]   core_dsps_3_3_A;
  wire       [23:0]   core_dsps_3_3_B;
  wire       [57:0]   core_dsps_3_3_C;
  wire                lut62_120_I0;
  wire                lut62_120_I1;
  wire                lut62_120_I2;
  wire                lut62_121_I0;
  wire                lut62_121_I1;
  wire                lut62_121_I2;
  wire                lut62_122_I0;
  wire                lut62_122_I1;
  wire                lut62_122_I2;
  wire                lut62_123_I0;
  wire                lut62_123_I1;
  wire                lut62_123_I2;
  wire                lut62_124_I0;
  wire                lut62_124_I1;
  wire                lut62_124_I2;
  wire                lut62_125_I0;
  wire                lut62_125_I1;
  wire                lut62_125_I2;
  wire                lut62_126_I0;
  wire                lut62_126_I1;
  wire                lut62_126_I2;
  wire                lut62_127_I0;
  wire                lut62_127_I1;
  wire                lut62_127_I2;
  wire       [57:0]   dsp58Simd_P;
  wire       [57:0]   dsp58Simd_PCOUT;
  wire       [57:0]   core_dsps_0_0_P;
  wire       [57:0]   core_dsps_0_0_PCOUT;
  wire                lut62_O5;
  wire                lut62_O6;
  wire                lut62_1_O5;
  wire                lut62_1_O6;
  wire                lut62_2_O5;
  wire                lut62_2_O6;
  wire                lut62_3_O5;
  wire                lut62_3_O6;
  wire                lut62_4_O5;
  wire                lut62_4_O6;
  wire                lut62_5_O5;
  wire                lut62_5_O6;
  wire                lut62_6_O5;
  wire                lut62_6_O6;
  wire                lut62_7_O5;
  wire                lut62_7_O6;
  wire       [57:0]   dsp58Simd_1_P;
  wire       [57:0]   dsp58Simd_1_PCOUT;
  wire       [57:0]   core_dsps_0_1_P;
  wire       [57:0]   core_dsps_0_1_PCOUT;
  wire                lut62_8_O5;
  wire                lut62_8_O6;
  wire                lut62_9_O5;
  wire                lut62_9_O6;
  wire                lut62_10_O5;
  wire                lut62_10_O6;
  wire                lut62_11_O5;
  wire                lut62_11_O6;
  wire                lut62_12_O5;
  wire                lut62_12_O6;
  wire                lut62_13_O5;
  wire                lut62_13_O6;
  wire                lut62_14_O5;
  wire                lut62_14_O6;
  wire                lut62_15_O5;
  wire                lut62_15_O6;
  wire       [57:0]   dsp58Simd_2_P;
  wire       [57:0]   dsp58Simd_2_PCOUT;
  wire       [57:0]   core_dsps_0_2_P;
  wire       [57:0]   core_dsps_0_2_PCOUT;
  wire                lut62_16_O5;
  wire                lut62_16_O6;
  wire                lut62_17_O5;
  wire                lut62_17_O6;
  wire                lut62_18_O5;
  wire                lut62_18_O6;
  wire                lut62_19_O5;
  wire                lut62_19_O6;
  wire                lut62_20_O5;
  wire                lut62_20_O6;
  wire                lut62_21_O5;
  wire                lut62_21_O6;
  wire                lut62_22_O5;
  wire                lut62_22_O6;
  wire                lut62_23_O5;
  wire                lut62_23_O6;
  wire       [57:0]   dsp58Simd_3_P;
  wire       [57:0]   dsp58Simd_3_PCOUT;
  wire       [57:0]   core_dsps_0_3_P;
  wire       [57:0]   core_dsps_0_3_PCOUT;
  wire                lut62_24_O5;
  wire                lut62_24_O6;
  wire                lut62_25_O5;
  wire                lut62_25_O6;
  wire                lut62_26_O5;
  wire                lut62_26_O6;
  wire                lut62_27_O5;
  wire                lut62_27_O6;
  wire                lut62_28_O5;
  wire                lut62_28_O6;
  wire                lut62_29_O5;
  wire                lut62_29_O6;
  wire                lut62_30_O5;
  wire                lut62_30_O6;
  wire                lut62_31_O5;
  wire                lut62_31_O6;
  wire       [57:0]   dsp58Simd_4_P;
  wire       [57:0]   dsp58Simd_4_PCOUT;
  wire       [57:0]   core_dsps_1_0_P;
  wire       [57:0]   core_dsps_1_0_PCOUT;
  wire                lut62_32_O5;
  wire                lut62_32_O6;
  wire                lut62_33_O5;
  wire                lut62_33_O6;
  wire                lut62_34_O5;
  wire                lut62_34_O6;
  wire                lut62_35_O5;
  wire                lut62_35_O6;
  wire                lut62_36_O5;
  wire                lut62_36_O6;
  wire                lut62_37_O5;
  wire                lut62_37_O6;
  wire                lut62_38_O5;
  wire                lut62_38_O6;
  wire                lut62_39_O5;
  wire                lut62_39_O6;
  wire       [57:0]   dsp58Simd_5_P;
  wire       [57:0]   dsp58Simd_5_PCOUT;
  wire       [57:0]   core_dsps_1_1_P;
  wire       [57:0]   core_dsps_1_1_PCOUT;
  wire                lut62_40_O5;
  wire                lut62_40_O6;
  wire                lut62_41_O5;
  wire                lut62_41_O6;
  wire                lut62_42_O5;
  wire                lut62_42_O6;
  wire                lut62_43_O5;
  wire                lut62_43_O6;
  wire                lut62_44_O5;
  wire                lut62_44_O6;
  wire                lut62_45_O5;
  wire                lut62_45_O6;
  wire                lut62_46_O5;
  wire                lut62_46_O6;
  wire                lut62_47_O5;
  wire                lut62_47_O6;
  wire       [57:0]   dsp58Simd_6_P;
  wire       [57:0]   dsp58Simd_6_PCOUT;
  wire       [57:0]   core_dsps_1_2_P;
  wire       [57:0]   core_dsps_1_2_PCOUT;
  wire                lut62_48_O5;
  wire                lut62_48_O6;
  wire                lut62_49_O5;
  wire                lut62_49_O6;
  wire                lut62_50_O5;
  wire                lut62_50_O6;
  wire                lut62_51_O5;
  wire                lut62_51_O6;
  wire                lut62_52_O5;
  wire                lut62_52_O6;
  wire                lut62_53_O5;
  wire                lut62_53_O6;
  wire                lut62_54_O5;
  wire                lut62_54_O6;
  wire                lut62_55_O5;
  wire                lut62_55_O6;
  wire       [57:0]   dsp58Simd_7_P;
  wire       [57:0]   dsp58Simd_7_PCOUT;
  wire       [57:0]   core_dsps_1_3_P;
  wire       [57:0]   core_dsps_1_3_PCOUT;
  wire                lut62_56_O5;
  wire                lut62_56_O6;
  wire                lut62_57_O5;
  wire                lut62_57_O6;
  wire                lut62_58_O5;
  wire                lut62_58_O6;
  wire                lut62_59_O5;
  wire                lut62_59_O6;
  wire                lut62_60_O5;
  wire                lut62_60_O6;
  wire                lut62_61_O5;
  wire                lut62_61_O6;
  wire                lut62_62_O5;
  wire                lut62_62_O6;
  wire                lut62_63_O5;
  wire                lut62_63_O6;
  wire       [57:0]   dsp58Simd_8_P;
  wire       [57:0]   dsp58Simd_8_PCOUT;
  wire       [57:0]   core_dsps_2_0_P;
  wire       [57:0]   core_dsps_2_0_PCOUT;
  wire                lut62_64_O5;
  wire                lut62_64_O6;
  wire                lut62_65_O5;
  wire                lut62_65_O6;
  wire                lut62_66_O5;
  wire                lut62_66_O6;
  wire                lut62_67_O5;
  wire                lut62_67_O6;
  wire                lut62_68_O5;
  wire                lut62_68_O6;
  wire                lut62_69_O5;
  wire                lut62_69_O6;
  wire                lut62_70_O5;
  wire                lut62_70_O6;
  wire                lut62_71_O5;
  wire                lut62_71_O6;
  wire       [57:0]   dsp58Simd_9_P;
  wire       [57:0]   dsp58Simd_9_PCOUT;
  wire       [57:0]   core_dsps_2_1_P;
  wire       [57:0]   core_dsps_2_1_PCOUT;
  wire                lut62_72_O5;
  wire                lut62_72_O6;
  wire                lut62_73_O5;
  wire                lut62_73_O6;
  wire                lut62_74_O5;
  wire                lut62_74_O6;
  wire                lut62_75_O5;
  wire                lut62_75_O6;
  wire                lut62_76_O5;
  wire                lut62_76_O6;
  wire                lut62_77_O5;
  wire                lut62_77_O6;
  wire                lut62_78_O5;
  wire                lut62_78_O6;
  wire                lut62_79_O5;
  wire                lut62_79_O6;
  wire       [57:0]   dsp58Simd_10_P;
  wire       [57:0]   dsp58Simd_10_PCOUT;
  wire       [57:0]   core_dsps_2_2_P;
  wire       [57:0]   core_dsps_2_2_PCOUT;
  wire                lut62_80_O5;
  wire                lut62_80_O6;
  wire                lut62_81_O5;
  wire                lut62_81_O6;
  wire                lut62_82_O5;
  wire                lut62_82_O6;
  wire                lut62_83_O5;
  wire                lut62_83_O6;
  wire                lut62_84_O5;
  wire                lut62_84_O6;
  wire                lut62_85_O5;
  wire                lut62_85_O6;
  wire                lut62_86_O5;
  wire                lut62_86_O6;
  wire                lut62_87_O5;
  wire                lut62_87_O6;
  wire       [57:0]   dsp58Simd_11_P;
  wire       [57:0]   dsp58Simd_11_PCOUT;
  wire       [57:0]   core_dsps_2_3_P;
  wire       [57:0]   core_dsps_2_3_PCOUT;
  wire                lut62_88_O5;
  wire                lut62_88_O6;
  wire                lut62_89_O5;
  wire                lut62_89_O6;
  wire                lut62_90_O5;
  wire                lut62_90_O6;
  wire                lut62_91_O5;
  wire                lut62_91_O6;
  wire                lut62_92_O5;
  wire                lut62_92_O6;
  wire                lut62_93_O5;
  wire                lut62_93_O6;
  wire                lut62_94_O5;
  wire                lut62_94_O6;
  wire                lut62_95_O5;
  wire                lut62_95_O6;
  wire       [57:0]   dsp58Simd_12_P;
  wire       [57:0]   dsp58Simd_12_PCOUT;
  wire       [57:0]   core_dsps_3_0_P;
  wire       [57:0]   core_dsps_3_0_PCOUT;
  wire                lut62_96_O5;
  wire                lut62_96_O6;
  wire                lut62_97_O5;
  wire                lut62_97_O6;
  wire                lut62_98_O5;
  wire                lut62_98_O6;
  wire                lut62_99_O5;
  wire                lut62_99_O6;
  wire                lut62_100_O5;
  wire                lut62_100_O6;
  wire                lut62_101_O5;
  wire                lut62_101_O6;
  wire                lut62_102_O5;
  wire                lut62_102_O6;
  wire                lut62_103_O5;
  wire                lut62_103_O6;
  wire       [57:0]   dsp58Simd_13_P;
  wire       [57:0]   dsp58Simd_13_PCOUT;
  wire       [57:0]   core_dsps_3_1_P;
  wire       [57:0]   core_dsps_3_1_PCOUT;
  wire                lut62_104_O5;
  wire                lut62_104_O6;
  wire                lut62_105_O5;
  wire                lut62_105_O6;
  wire                lut62_106_O5;
  wire                lut62_106_O6;
  wire                lut62_107_O5;
  wire                lut62_107_O6;
  wire                lut62_108_O5;
  wire                lut62_108_O6;
  wire                lut62_109_O5;
  wire                lut62_109_O6;
  wire                lut62_110_O5;
  wire                lut62_110_O6;
  wire                lut62_111_O5;
  wire                lut62_111_O6;
  wire       [57:0]   dsp58Simd_14_P;
  wire       [57:0]   dsp58Simd_14_PCOUT;
  wire       [57:0]   core_dsps_3_2_P;
  wire       [57:0]   core_dsps_3_2_PCOUT;
  wire                lut62_112_O5;
  wire                lut62_112_O6;
  wire                lut62_113_O5;
  wire                lut62_113_O6;
  wire                lut62_114_O5;
  wire                lut62_114_O6;
  wire                lut62_115_O5;
  wire                lut62_115_O6;
  wire                lut62_116_O5;
  wire                lut62_116_O6;
  wire                lut62_117_O5;
  wire                lut62_117_O6;
  wire                lut62_118_O5;
  wire                lut62_118_O6;
  wire                lut62_119_O5;
  wire                lut62_119_O6;
  wire       [57:0]   dsp58Simd_15_P;
  wire       [57:0]   dsp58Simd_15_PCOUT;
  wire       [57:0]   core_dsps_3_3_P;
  wire       [57:0]   core_dsps_3_3_PCOUT;
  wire                lut62_120_O5;
  wire                lut62_120_O6;
  wire                lut62_121_O5;
  wire                lut62_121_O6;
  wire                lut62_122_O5;
  wire                lut62_122_O6;
  wire                lut62_123_O5;
  wire                lut62_123_O6;
  wire                lut62_124_O5;
  wire                lut62_124_O6;
  wire                lut62_125_O5;
  wire                lut62_125_O6;
  wire                lut62_126_O5;
  wire                lut62_126_O6;
  wire                lut62_127_O5;
  wire                lut62_127_O6;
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
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_0;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_0_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_0_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_0_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_0_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_1;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_1_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_1_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_1_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_1_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_2_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_2_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_2_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_2_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_3;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_3_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_3_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_3_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_3_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_4;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_4_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_4_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_4_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_4_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_5;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_5_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_5_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_5_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_5_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_6;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_6_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_6_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_6_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_6_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_7;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_7_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_7_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_7_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_7_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_8;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_8_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_8_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_8_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_8_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_9;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_9_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_9_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_9_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_9_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_10;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_10_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_10_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_10_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_10_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_11;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_11_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_11_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_11_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_11_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_12;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_12_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_12_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_12_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_12_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_13;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_13_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_13_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_13_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_13_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_14;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_14_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_14_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_14_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_14_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_15;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_15_1;
  wire       [16:0]   _zz__zz_core_sMinusHiStage2_15_2;
  wire       [15:0]   _zz__zz_core_sMinusHiStage2_15_3;
  wire       [16:0]   _zz_core_sMinusHiStage2_15_1;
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
  wire       [7:0]    _zz__zz_core_negDone_0_2_1;
  wire       [7:0]    _zz__zz_core_negDone_0_2_2;
  wire       [7:0]    _zz__zz_core_negDone_0_2_3;
  wire       [7:0]    _zz__zz_core_negDone_0_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_1_2_1;
  wire       [7:0]    _zz__zz_core_negDone_1_2_2;
  wire       [7:0]    _zz__zz_core_negDone_1_2_3;
  wire       [7:0]    _zz__zz_core_negDone_1_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_2_2_1;
  wire       [7:0]    _zz__zz_core_negDone_2_2_2;
  wire       [7:0]    _zz__zz_core_negDone_2_2_3;
  wire       [7:0]    _zz__zz_core_negDone_2_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_3_2_1;
  wire       [7:0]    _zz__zz_core_negDone_3_2_2;
  wire       [7:0]    _zz__zz_core_negDone_3_2_3;
  wire       [7:0]    _zz__zz_core_negDone_3_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_4_2_1;
  wire       [7:0]    _zz__zz_core_negDone_4_2_2;
  wire       [7:0]    _zz__zz_core_negDone_4_2_3;
  wire       [7:0]    _zz__zz_core_negDone_4_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_5_2_1;
  wire       [7:0]    _zz__zz_core_negDone_5_2_2;
  wire       [7:0]    _zz__zz_core_negDone_5_2_3;
  wire       [7:0]    _zz__zz_core_negDone_5_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_6_2_1;
  wire       [7:0]    _zz__zz_core_negDone_6_2_2;
  wire       [7:0]    _zz__zz_core_negDone_6_2_3;
  wire       [7:0]    _zz__zz_core_negDone_6_2_4;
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
  wire       [7:0]    _zz__zz_core_negDone_7_2_1;
  wire       [7:0]    _zz__zz_core_negDone_7_2_2;
  wire       [7:0]    _zz__zz_core_negDone_7_2_3;
  wire       [7:0]    _zz__zz_core_negDone_7_2_4;
  wire       [23:0]   _zz_B_64;
  wire       [16:0]   _zz_B_65;
  wire       [23:0]   _zz_A_64;
  wire       [16:0]   _zz_A_65;
  wire       [23:0]   _zz_C_160;
  wire       [16:0]   _zz_C_161;
  wire       [23:0]   _zz_C_162;
  wire       [16:0]   _zz_C_163;
  wire       [23:0]   _zz_B_66;
  wire       [16:0]   _zz_B_67;
  wire       [23:0]   _zz_A_66;
  wire       [16:0]   _zz_A_67;
  wire       [23:0]   _zz_C_164;
  wire       [16:0]   _zz_C_165;
  wire       [23:0]   _zz_C_166;
  wire       [16:0]   _zz_C_167;
  wire       [23:0]   _zz_B_68;
  wire       [16:0]   _zz_B_69;
  wire       [23:0]   _zz_A_68;
  wire       [16:0]   _zz_A_69;
  wire       [23:0]   _zz_C_168;
  wire       [16:0]   _zz_C_169;
  wire       [23:0]   _zz_C_170;
  wire       [16:0]   _zz_C_171;
  wire       [23:0]   _zz_B_70;
  wire       [16:0]   _zz_B_71;
  wire       [23:0]   _zz_A_70;
  wire       [16:0]   _zz_A_71;
  wire       [23:0]   _zz_C_172;
  wire       [16:0]   _zz_C_173;
  wire       [23:0]   _zz_C_174;
  wire       [16:0]   _zz_C_175;
  wire       [23:0]   _zz_B_72;
  wire       [16:0]   _zz_B_73;
  wire       [23:0]   _zz_A_72;
  wire       [16:0]   _zz_A_73;
  wire       [23:0]   _zz_C_176;
  wire       [16:0]   _zz_C_177;
  wire       [23:0]   _zz_C_178;
  wire       [16:0]   _zz_C_179;
  wire       [23:0]   _zz_B_74;
  wire       [16:0]   _zz_B_75;
  wire       [23:0]   _zz_A_74;
  wire       [16:0]   _zz_A_75;
  wire       [23:0]   _zz_C_180;
  wire       [16:0]   _zz_C_181;
  wire       [23:0]   _zz_C_182;
  wire       [16:0]   _zz_C_183;
  wire       [23:0]   _zz_B_76;
  wire       [16:0]   _zz_B_77;
  wire       [23:0]   _zz_A_76;
  wire       [16:0]   _zz_A_77;
  wire       [23:0]   _zz_C_184;
  wire       [16:0]   _zz_C_185;
  wire       [23:0]   _zz_C_186;
  wire       [16:0]   _zz_C_187;
  wire       [23:0]   _zz_B_78;
  wire       [16:0]   _zz_B_79;
  wire       [23:0]   _zz_A_78;
  wire       [16:0]   _zz_A_79;
  wire       [23:0]   _zz_C_188;
  wire       [16:0]   _zz_C_189;
  wire       [23:0]   _zz_C_190;
  wire       [16:0]   _zz_C_191;
  wire       [23:0]   _zz_B_80;
  wire       [16:0]   _zz_B_81;
  wire       [23:0]   _zz_A_80;
  wire       [16:0]   _zz_A_81;
  wire       [23:0]   _zz_C_192;
  wire       [16:0]   _zz_C_193;
  wire       [23:0]   _zz_C_194;
  wire       [16:0]   _zz_C_195;
  wire       [23:0]   _zz_B_82;
  wire       [16:0]   _zz_B_83;
  wire       [23:0]   _zz_A_82;
  wire       [16:0]   _zz_A_83;
  wire       [23:0]   _zz_C_196;
  wire       [16:0]   _zz_C_197;
  wire       [23:0]   _zz_C_198;
  wire       [16:0]   _zz_C_199;
  wire       [23:0]   _zz_B_84;
  wire       [16:0]   _zz_B_85;
  wire       [23:0]   _zz_A_84;
  wire       [16:0]   _zz_A_85;
  wire       [23:0]   _zz_C_200;
  wire       [16:0]   _zz_C_201;
  wire       [23:0]   _zz_C_202;
  wire       [16:0]   _zz_C_203;
  wire       [23:0]   _zz_B_86;
  wire       [16:0]   _zz_B_87;
  wire       [23:0]   _zz_A_86;
  wire       [16:0]   _zz_A_87;
  wire       [23:0]   _zz_C_204;
  wire       [16:0]   _zz_C_205;
  wire       [23:0]   _zz_C_206;
  wire       [16:0]   _zz_C_207;
  wire       [23:0]   _zz_B_88;
  wire       [16:0]   _zz_B_89;
  wire       [23:0]   _zz_A_88;
  wire       [16:0]   _zz_A_89;
  wire       [23:0]   _zz_C_208;
  wire       [16:0]   _zz_C_209;
  wire       [23:0]   _zz_C_210;
  wire       [16:0]   _zz_C_211;
  wire       [23:0]   _zz_B_90;
  wire       [16:0]   _zz_B_91;
  wire       [23:0]   _zz_A_90;
  wire       [16:0]   _zz_A_91;
  wire       [23:0]   _zz_C_212;
  wire       [16:0]   _zz_C_213;
  wire       [23:0]   _zz_C_214;
  wire       [16:0]   _zz_C_215;
  wire       [23:0]   _zz_B_92;
  wire       [16:0]   _zz_B_93;
  wire       [23:0]   _zz_A_92;
  wire       [16:0]   _zz_A_93;
  wire       [23:0]   _zz_C_216;
  wire       [16:0]   _zz_C_217;
  wire       [23:0]   _zz_C_218;
  wire       [16:0]   _zz_C_219;
  wire       [23:0]   _zz_B_94;
  wire       [16:0]   _zz_B_95;
  wire       [23:0]   _zz_A_94;
  wire       [16:0]   _zz_A_95;
  wire       [23:0]   _zz_C_220;
  wire       [16:0]   _zz_C_221;
  wire       [23:0]   _zz_C_222;
  wire       [16:0]   _zz_C_223;
  wire       [23:0]   _zz_B_96;
  wire       [16:0]   _zz_B_97;
  wire       [23:0]   _zz_A_96;
  wire       [16:0]   _zz_A_97;
  wire       [23:0]   _zz_C_224;
  wire       [16:0]   _zz_C_225;
  wire       [23:0]   _zz_C_226;
  wire       [16:0]   _zz_C_227;
  wire       [23:0]   _zz_B_98;
  wire       [16:0]   _zz_B_99;
  wire       [23:0]   _zz_A_98;
  wire       [16:0]   _zz_A_99;
  wire       [23:0]   _zz_C_228;
  wire       [16:0]   _zz_C_229;
  wire       [23:0]   _zz_C_230;
  wire       [16:0]   _zz_C_231;
  wire       [23:0]   _zz_B_100;
  wire       [16:0]   _zz_B_101;
  wire       [23:0]   _zz_A_100;
  wire       [16:0]   _zz_A_101;
  wire       [23:0]   _zz_C_232;
  wire       [16:0]   _zz_C_233;
  wire       [23:0]   _zz_C_234;
  wire       [16:0]   _zz_C_235;
  wire       [23:0]   _zz_B_102;
  wire       [16:0]   _zz_B_103;
  wire       [23:0]   _zz_A_102;
  wire       [16:0]   _zz_A_103;
  wire       [23:0]   _zz_C_236;
  wire       [16:0]   _zz_C_237;
  wire       [23:0]   _zz_C_238;
  wire       [16:0]   _zz_C_239;
  wire       [23:0]   _zz_B_104;
  wire       [16:0]   _zz_B_105;
  wire       [23:0]   _zz_A_104;
  wire       [16:0]   _zz_A_105;
  wire       [23:0]   _zz_C_240;
  wire       [16:0]   _zz_C_241;
  wire       [23:0]   _zz_C_242;
  wire       [16:0]   _zz_C_243;
  wire       [23:0]   _zz_B_106;
  wire       [16:0]   _zz_B_107;
  wire       [23:0]   _zz_A_106;
  wire       [16:0]   _zz_A_107;
  wire       [23:0]   _zz_C_244;
  wire       [16:0]   _zz_C_245;
  wire       [23:0]   _zz_C_246;
  wire       [16:0]   _zz_C_247;
  wire       [23:0]   _zz_B_108;
  wire       [16:0]   _zz_B_109;
  wire       [23:0]   _zz_A_108;
  wire       [16:0]   _zz_A_109;
  wire       [23:0]   _zz_C_248;
  wire       [16:0]   _zz_C_249;
  wire       [23:0]   _zz_C_250;
  wire       [16:0]   _zz_C_251;
  wire       [23:0]   _zz_B_110;
  wire       [16:0]   _zz_B_111;
  wire       [23:0]   _zz_A_110;
  wire       [16:0]   _zz_A_111;
  wire       [23:0]   _zz_C_252;
  wire       [16:0]   _zz_C_253;
  wire       [23:0]   _zz_C_254;
  wire       [16:0]   _zz_C_255;
  wire       [23:0]   _zz_B_112;
  wire       [16:0]   _zz_B_113;
  wire       [23:0]   _zz_A_112;
  wire       [16:0]   _zz_A_113;
  wire       [23:0]   _zz_C_256;
  wire       [16:0]   _zz_C_257;
  wire       [23:0]   _zz_C_258;
  wire       [16:0]   _zz_C_259;
  wire       [23:0]   _zz_B_114;
  wire       [16:0]   _zz_B_115;
  wire       [23:0]   _zz_A_114;
  wire       [16:0]   _zz_A_115;
  wire       [23:0]   _zz_C_260;
  wire       [16:0]   _zz_C_261;
  wire       [23:0]   _zz_C_262;
  wire       [16:0]   _zz_C_263;
  wire       [23:0]   _zz_B_116;
  wire       [16:0]   _zz_B_117;
  wire       [23:0]   _zz_A_116;
  wire       [16:0]   _zz_A_117;
  wire       [23:0]   _zz_C_264;
  wire       [16:0]   _zz_C_265;
  wire       [23:0]   _zz_C_266;
  wire       [16:0]   _zz_C_267;
  wire       [23:0]   _zz_B_118;
  wire       [16:0]   _zz_B_119;
  wire       [23:0]   _zz_A_118;
  wire       [16:0]   _zz_A_119;
  wire       [23:0]   _zz_C_268;
  wire       [16:0]   _zz_C_269;
  wire       [23:0]   _zz_C_270;
  wire       [16:0]   _zz_C_271;
  wire       [23:0]   _zz_B_120;
  wire       [16:0]   _zz_B_121;
  wire       [23:0]   _zz_A_120;
  wire       [16:0]   _zz_A_121;
  wire       [23:0]   _zz_C_272;
  wire       [16:0]   _zz_C_273;
  wire       [23:0]   _zz_C_274;
  wire       [16:0]   _zz_C_275;
  wire       [23:0]   _zz_B_122;
  wire       [16:0]   _zz_B_123;
  wire       [23:0]   _zz_A_122;
  wire       [16:0]   _zz_A_123;
  wire       [23:0]   _zz_C_276;
  wire       [16:0]   _zz_C_277;
  wire       [23:0]   _zz_C_278;
  wire       [16:0]   _zz_C_279;
  wire       [23:0]   _zz_B_124;
  wire       [16:0]   _zz_B_125;
  wire       [23:0]   _zz_A_124;
  wire       [16:0]   _zz_A_125;
  wire       [23:0]   _zz_C_280;
  wire       [16:0]   _zz_C_281;
  wire       [23:0]   _zz_C_282;
  wire       [16:0]   _zz_C_283;
  wire       [23:0]   _zz_B_126;
  wire       [16:0]   _zz_B_127;
  wire       [23:0]   _zz_A_126;
  wire       [16:0]   _zz_A_127;
  wire       [23:0]   _zz_C_284;
  wire       [16:0]   _zz_C_285;
  wire       [23:0]   _zz_C_286;
  wire       [16:0]   _zz_C_287;
  wire       [20:0]   _zz__zz_core_outData_0;
  wire       [19:0]   _zz__zz_core_outData_0_1;
  wire       [20:0]   _zz__zz_core_outData_0_2;
  wire       [19:0]   _zz__zz_core_outData_0_3;
  wire       [20:0]   _zz__zz_core_outData_0_1_1;
  wire       [20:0]   _zz__zz_core_outData_0_1_2;
  wire       [19:0]   _zz__zz_core_outData_0_1_3;
  wire       [20:0]   _zz__zz_core_outData_0_1_4;
  wire       [19:0]   _zz__zz_core_outData_0_1_5;
  wire       [20:0]   _zz__zz_core_outData_0_1_6;
  wire       [20:0]   _zz__zz_core_outData_0_1_7;
  wire       [7:0]    _zz__zz_core_outData_0_1_8;
  wire       [23:0]   _zz__zz_core_outData_0_2_1;
  wire       [23:0]   _zz__zz_core_outData_0_2_2;
  wire       [23:0]   _zz__zz_core_outData_0_3_1;
  wire       [20:0]   _zz__zz_core_outData_1;
  wire       [19:0]   _zz__zz_core_outData_1_1;
  wire       [20:0]   _zz__zz_core_outData_1_2;
  wire       [19:0]   _zz__zz_core_outData_1_3;
  wire       [20:0]   _zz__zz_core_outData_1_1_1;
  wire       [20:0]   _zz__zz_core_outData_1_1_2;
  wire       [19:0]   _zz__zz_core_outData_1_1_3;
  wire       [20:0]   _zz__zz_core_outData_1_1_4;
  wire       [19:0]   _zz__zz_core_outData_1_1_5;
  wire       [20:0]   _zz__zz_core_outData_1_1_6;
  wire       [20:0]   _zz__zz_core_outData_1_1_7;
  wire       [7:0]    _zz__zz_core_outData_1_1_8;
  wire       [23:0]   _zz__zz_core_outData_1_2_1;
  wire       [23:0]   _zz__zz_core_outData_1_2_2;
  wire       [23:0]   _zz__zz_core_outData_1_3_1;
  wire       [20:0]   _zz__zz_core_outData_2;
  wire       [19:0]   _zz__zz_core_outData_2_1;
  wire       [20:0]   _zz__zz_core_outData_2_2;
  wire       [19:0]   _zz__zz_core_outData_2_3;
  wire       [20:0]   _zz__zz_core_outData_2_1_1;
  wire       [20:0]   _zz__zz_core_outData_2_1_2;
  wire       [19:0]   _zz__zz_core_outData_2_1_3;
  wire       [20:0]   _zz__zz_core_outData_2_1_4;
  wire       [19:0]   _zz__zz_core_outData_2_1_5;
  wire       [20:0]   _zz__zz_core_outData_2_1_6;
  wire       [20:0]   _zz__zz_core_outData_2_1_7;
  wire       [7:0]    _zz__zz_core_outData_2_1_8;
  wire       [23:0]   _zz__zz_core_outData_2_2_1;
  wire       [23:0]   _zz__zz_core_outData_2_2_2;
  wire       [23:0]   _zz__zz_core_outData_2_3_1;
  wire       [20:0]   _zz__zz_core_outData_3;
  wire       [19:0]   _zz__zz_core_outData_3_1;
  wire       [20:0]   _zz__zz_core_outData_3_2;
  wire       [19:0]   _zz__zz_core_outData_3_3;
  wire       [20:0]   _zz__zz_core_outData_3_1_1;
  wire       [20:0]   _zz__zz_core_outData_3_1_2;
  wire       [19:0]   _zz__zz_core_outData_3_1_3;
  wire       [20:0]   _zz__zz_core_outData_3_1_4;
  wire       [19:0]   _zz__zz_core_outData_3_1_5;
  wire       [20:0]   _zz__zz_core_outData_3_1_6;
  wire       [20:0]   _zz__zz_core_outData_3_1_7;
  wire       [7:0]    _zz__zz_core_outData_3_1_8;
  wire       [23:0]   _zz__zz_core_outData_3_2_1;
  wire       [23:0]   _zz__zz_core_outData_3_2_2;
  wire       [23:0]   _zz__zz_core_outData_3_3_1;
  wire       [20:0]   _zz__zz_core_outData_4;
  wire       [19:0]   _zz__zz_core_outData_4_1;
  wire       [20:0]   _zz__zz_core_outData_4_2;
  wire       [19:0]   _zz__zz_core_outData_4_3;
  wire       [20:0]   _zz__zz_core_outData_4_1_1;
  wire       [20:0]   _zz__zz_core_outData_4_1_2;
  wire       [19:0]   _zz__zz_core_outData_4_1_3;
  wire       [20:0]   _zz__zz_core_outData_4_1_4;
  wire       [19:0]   _zz__zz_core_outData_4_1_5;
  wire       [20:0]   _zz__zz_core_outData_4_1_6;
  wire       [20:0]   _zz__zz_core_outData_4_1_7;
  wire       [7:0]    _zz__zz_core_outData_4_1_8;
  wire       [23:0]   _zz__zz_core_outData_4_2_1;
  wire       [23:0]   _zz__zz_core_outData_4_2_2;
  wire       [23:0]   _zz__zz_core_outData_4_3_1;
  wire       [20:0]   _zz__zz_core_outData_5;
  wire       [19:0]   _zz__zz_core_outData_5_1;
  wire       [20:0]   _zz__zz_core_outData_5_2;
  wire       [19:0]   _zz__zz_core_outData_5_3;
  wire       [20:0]   _zz__zz_core_outData_5_1_1;
  wire       [20:0]   _zz__zz_core_outData_5_1_2;
  wire       [19:0]   _zz__zz_core_outData_5_1_3;
  wire       [20:0]   _zz__zz_core_outData_5_1_4;
  wire       [19:0]   _zz__zz_core_outData_5_1_5;
  wire       [20:0]   _zz__zz_core_outData_5_1_6;
  wire       [20:0]   _zz__zz_core_outData_5_1_7;
  wire       [7:0]    _zz__zz_core_outData_5_1_8;
  wire       [23:0]   _zz__zz_core_outData_5_2_1;
  wire       [23:0]   _zz__zz_core_outData_5_2_2;
  wire       [23:0]   _zz__zz_core_outData_5_3_1;
  wire       [20:0]   _zz__zz_core_outData_6;
  wire       [19:0]   _zz__zz_core_outData_6_1;
  wire       [20:0]   _zz__zz_core_outData_6_2;
  wire       [19:0]   _zz__zz_core_outData_6_3;
  wire       [20:0]   _zz__zz_core_outData_6_1_1;
  wire       [20:0]   _zz__zz_core_outData_6_1_2;
  wire       [19:0]   _zz__zz_core_outData_6_1_3;
  wire       [20:0]   _zz__zz_core_outData_6_1_4;
  wire       [19:0]   _zz__zz_core_outData_6_1_5;
  wire       [20:0]   _zz__zz_core_outData_6_1_6;
  wire       [20:0]   _zz__zz_core_outData_6_1_7;
  wire       [7:0]    _zz__zz_core_outData_6_1_8;
  wire       [23:0]   _zz__zz_core_outData_6_2_1;
  wire       [23:0]   _zz__zz_core_outData_6_2_2;
  wire       [23:0]   _zz__zz_core_outData_6_3_1;
  wire       [20:0]   _zz__zz_core_outData_7;
  wire       [19:0]   _zz__zz_core_outData_7_1;
  wire       [20:0]   _zz__zz_core_outData_7_2;
  wire       [19:0]   _zz__zz_core_outData_7_3;
  wire       [20:0]   _zz__zz_core_outData_7_1_1;
  wire       [20:0]   _zz__zz_core_outData_7_1_2;
  wire       [19:0]   _zz__zz_core_outData_7_1_3;
  wire       [20:0]   _zz__zz_core_outData_7_1_4;
  wire       [19:0]   _zz__zz_core_outData_7_1_5;
  wire       [20:0]   _zz__zz_core_outData_7_1_6;
  wire       [20:0]   _zz__zz_core_outData_7_1_7;
  wire       [7:0]    _zz__zz_core_outData_7_1_8;
  wire       [23:0]   _zz__zz_core_outData_7_2_1;
  wire       [23:0]   _zz__zz_core_outData_7_2_2;
  wire       [23:0]   _zz__zz_core_outData_7_3_1;
  (* shreg_extract = "no" *) reg        [2:0]    core_step;
  wire                core_needWeight;
  wire                core_stepReady;
  wire                core_take;
  (* shreg_extract = "no" *) reg        [511:0]  core_preAct;
  (* shreg_extract = "no" *) reg        [255:0]  core_preW;
  (* shreg_extract = "no" *) reg        [255:0]  core_wHi;
  (* shreg_extract = "no" *) reg                 core_preValid;
  (* shreg_extract = "no" *) reg                 core_preFirst;
  (* shreg_extract = "no" *) reg                 core_preLast;
  (* shreg_extract = "no" *) reg                 core_validD_1;
  (* shreg_extract = "no" *) reg                 core_validD_2;
  (* shreg_extract = "no" *) reg                 core_validD_3;
  (* shreg_extract = "no" *) reg                 core_validD_4;
  (* shreg_extract = "no" *) reg                 core_validD_5;
  (* shreg_extract = "no" *) reg                 core_validD_6;
  (* shreg_extract = "no" *) reg                 core_firstD_1;
  (* shreg_extract = "no" *) reg                 core_firstD_2;
  (* shreg_extract = "no" *) reg                 core_firstD_3;
  (* shreg_extract = "no" *) reg                 core_firstD_4;
  (* shreg_extract = "no" *) reg                 core_firstD_5;
  (* shreg_extract = "no" *) reg                 core_firstD_6;
  (* shreg_extract = "no" *) reg                 core_lastD_1;
  (* shreg_extract = "no" *) reg                 core_lastD_2;
  (* shreg_extract = "no" *) reg                 core_lastD_3;
  (* shreg_extract = "no" *) reg                 core_lastD_4;
  (* shreg_extract = "no" *) reg                 core_lastD_5;
  (* shreg_extract = "no" *) reg                 core_lastD_6;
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
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_0;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_0;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_1;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_1;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_2;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_2;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_3;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_3;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_4;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_4;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_5;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_5;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_6;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_6;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_7;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_7;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_8;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_8;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_9;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_9;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_10;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_10;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_11;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_11;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_12;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_12;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_13;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_13;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_14;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_14;
  (* use_dsp = "no" *) wire       [16:0]   _zz_core_sMinusHiStage2_15;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiStage2_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_0_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_1_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_2_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_3_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_4_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_5_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_6_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_7_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_8;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_9;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_10;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_11;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_12;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_13;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_14;
  (* shreg_extract = "no" *) reg        [16:0]   core_sPlusDelayed_15;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_8;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_9;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_10;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_11;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_12;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_13;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_14;
  (* shreg_extract = "no" *) reg        [15:0]   core_sMinusHiDelayed_15;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_0;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_0_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_0;
  wire       [7:0]    _zz_core_negDone_0_2;
  wire                when_W1A16BinaryG256_l157;
  wire                when_W1A16BinaryG256_l158;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_1;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_1_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_1;
  wire       [7:0]    _zz_core_negDone_1_2;
  wire                when_W1A16BinaryG256_l157_1;
  wire                when_W1A16BinaryG256_l158_1;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_2;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_2_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_2;
  wire       [7:0]    _zz_core_negDone_2_2;
  wire                when_W1A16BinaryG256_l157_2;
  wire                when_W1A16BinaryG256_l158_2;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_3;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_3_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_3;
  wire       [7:0]    _zz_core_negDone_3_2;
  wire                when_W1A16BinaryG256_l157_3;
  wire                when_W1A16BinaryG256_l158_3;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_4;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_4_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_4;
  wire       [7:0]    _zz_core_negDone_4_2;
  wire                when_W1A16BinaryG256_l157_4;
  wire                when_W1A16BinaryG256_l158_4;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_5;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_5_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_5;
  wire       [7:0]    _zz_core_negDone_5_2;
  wire                when_W1A16BinaryG256_l157_5;
  wire                when_W1A16BinaryG256_l158_5;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_6;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_6_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_6;
  wire       [7:0]    _zz_core_negDone_6_2;
  wire                when_W1A16BinaryG256_l157_6;
  wire                when_W1A16BinaryG256_l158_6;
  (* shreg_extract = "no" *) reg        [4:0]    _zz_core_negDone_7;
  (* shreg_extract = "no" *) reg        [6:0]    _zz_core_negDone_7_1;
  (* shreg_extract = "no" *) reg        [7:0]    core_negDone_7;
  wire       [7:0]    _zz_core_negDone_7_2;
  wire                when_W1A16BinaryG256_l157_7;
  wire                when_W1A16BinaryG256_l158_7;
  wire                _zz_I3;
  wire                _zz_I4;
  wire                _zz_B;
  reg        [16:0]   _zz_B_1;
  wire                _zz_I3_1;
  wire                _zz_I4_1;
  wire                _zz_A;
  reg        [16:0]   _zz_A_1;
  wire                _zz_I3_2;
  wire                _zz_I4_2;
  wire                _zz_C;
  reg        [16:0]   _zz_C_1;
  wire                _zz_I3_3;
  wire                _zz_I4_3;
  wire                _zz_C_2;
  reg        [16:0]   _zz_C_3;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_4;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_1_regNextWhen;
  wire                _zz_I3_4;
  wire                _zz_I4_4;
  wire                _zz_B_2;
  reg        [16:0]   _zz_B_3;
  wire                _zz_I3_5;
  wire                _zz_I4_5;
  wire                _zz_A_2;
  reg        [16:0]   _zz_A_3;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_1_regNextWhen;
  wire                _zz_I3_6;
  wire                _zz_I4_6;
  wire                _zz_C_5;
  reg        [16:0]   _zz_C_6;
  wire                _zz_I3_7;
  wire                _zz_I4_7;
  wire                _zz_C_7;
  reg        [16:0]   _zz_C_8;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_9;
  wire                _zz_I3_8;
  wire                _zz_I4_8;
  wire                _zz_B_4;
  reg        [16:0]   _zz_B_5;
  wire                _zz_I3_9;
  wire                _zz_I4_9;
  wire                _zz_A_4;
  reg        [16:0]   _zz_A_5;
  wire                _zz_I3_10;
  wire                _zz_I4_10;
  wire                _zz_C_10;
  reg        [16:0]   _zz_C_11;
  wire                _zz_I3_11;
  wire                _zz_I4_11;
  wire                _zz_C_12;
  reg        [16:0]   _zz_C_13;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_14;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_1_regNextWhen;
  wire                _zz_I3_12;
  wire                _zz_I4_12;
  wire                _zz_B_6;
  reg        [16:0]   _zz_B_7;
  wire                _zz_I3_13;
  wire                _zz_I4_13;
  wire                _zz_A_6;
  reg        [16:0]   _zz_A_7;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_1_regNextWhen;
  wire                _zz_I3_14;
  wire                _zz_I4_14;
  wire                _zz_C_15;
  reg        [16:0]   _zz_C_16;
  wire                _zz_I3_15;
  wire                _zz_I4_15;
  wire                _zz_C_17;
  reg        [16:0]   _zz_C_18;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_19;
  wire                _zz_I3_16;
  wire                _zz_I4_16;
  wire                _zz_B_8;
  reg        [16:0]   _zz_B_9;
  wire                _zz_I3_17;
  wire                _zz_I4_17;
  wire                _zz_A_8;
  reg        [16:0]   _zz_A_9;
  wire                _zz_I3_18;
  wire                _zz_I4_18;
  wire                _zz_C_20;
  reg        [16:0]   _zz_C_21;
  wire                _zz_I3_19;
  wire                _zz_I4_19;
  wire                _zz_C_22;
  reg        [16:0]   _zz_C_23;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_24;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_1_regNextWhen;
  wire                _zz_I3_20;
  wire                _zz_I4_20;
  wire                _zz_B_10;
  reg        [16:0]   _zz_B_11;
  wire                _zz_I3_21;
  wire                _zz_I4_21;
  wire                _zz_A_10;
  reg        [16:0]   _zz_A_11;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_1_regNextWhen;
  wire                _zz_I3_22;
  wire                _zz_I4_22;
  wire                _zz_C_25;
  reg        [16:0]   _zz_C_26;
  wire                _zz_I3_23;
  wire                _zz_I4_23;
  wire                _zz_C_27;
  reg        [16:0]   _zz_C_28;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_29;
  wire                _zz_I3_24;
  wire                _zz_I4_24;
  wire                _zz_B_12;
  reg        [16:0]   _zz_B_13;
  wire                _zz_I3_25;
  wire                _zz_I4_25;
  wire                _zz_A_12;
  reg        [16:0]   _zz_A_13;
  wire                _zz_I3_26;
  wire                _zz_I4_26;
  wire                _zz_C_30;
  reg        [16:0]   _zz_C_31;
  wire                _zz_I3_27;
  wire                _zz_I4_27;
  wire                _zz_C_32;
  reg        [16:0]   _zz_C_33;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_34;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_1_regNextWhen;
  wire                _zz_I3_28;
  wire                _zz_I4_28;
  wire                _zz_B_14;
  reg        [16:0]   _zz_B_15;
  wire                _zz_I3_29;
  wire                _zz_I4_29;
  wire                _zz_A_14;
  reg        [16:0]   _zz_A_15;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_0_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_1_regNextWhen;
  wire                _zz_I3_30;
  wire                _zz_I4_30;
  wire                _zz_C_35;
  reg        [16:0]   _zz_C_36;
  wire                _zz_I3_31;
  wire                _zz_I4_31;
  wire                _zz_C_37;
  reg        [16:0]   _zz_C_38;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_39;
  wire                _zz_I3_32;
  wire                _zz_I4_32;
  wire                _zz_B_16;
  reg        [16:0]   _zz_B_17;
  wire                _zz_I3_33;
  wire                _zz_I4_33;
  wire                _zz_A_16;
  reg        [16:0]   _zz_A_17;
  wire                _zz_I3_34;
  wire                _zz_I4_34;
  wire                _zz_C_40;
  reg        [16:0]   _zz_C_41;
  wire                _zz_I3_35;
  wire                _zz_I4_35;
  wire                _zz_C_42;
  reg        [16:0]   _zz_C_43;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_44;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_3_regNextWhen;
  wire                _zz_I3_36;
  wire                _zz_I4_36;
  wire                _zz_B_18;
  reg        [16:0]   _zz_B_19;
  wire                _zz_I3_37;
  wire                _zz_I4_37;
  wire                _zz_A_18;
  reg        [16:0]   _zz_A_19;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_3_regNextWhen;
  wire                _zz_I3_38;
  wire                _zz_I4_38;
  wire                _zz_C_45;
  reg        [16:0]   _zz_C_46;
  wire                _zz_I3_39;
  wire                _zz_I4_39;
  wire                _zz_C_47;
  reg        [16:0]   _zz_C_48;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_49;
  wire                _zz_I3_40;
  wire                _zz_I4_40;
  wire                _zz_B_20;
  reg        [16:0]   _zz_B_21;
  wire                _zz_I3_41;
  wire                _zz_I4_41;
  wire                _zz_A_20;
  reg        [16:0]   _zz_A_21;
  wire                _zz_I3_42;
  wire                _zz_I4_42;
  wire                _zz_C_50;
  reg        [16:0]   _zz_C_51;
  wire                _zz_I3_43;
  wire                _zz_I4_43;
  wire                _zz_C_52;
  reg        [16:0]   _zz_C_53;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_54;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_3_regNextWhen;
  wire                _zz_I3_44;
  wire                _zz_I4_44;
  wire                _zz_B_22;
  reg        [16:0]   _zz_B_23;
  wire                _zz_I3_45;
  wire                _zz_I4_45;
  wire                _zz_A_22;
  reg        [16:0]   _zz_A_23;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_3_regNextWhen;
  wire                _zz_I3_46;
  wire                _zz_I4_46;
  wire                _zz_C_55;
  reg        [16:0]   _zz_C_56;
  wire                _zz_I3_47;
  wire                _zz_I4_47;
  wire                _zz_C_57;
  reg        [16:0]   _zz_C_58;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_59;
  wire                _zz_I3_48;
  wire                _zz_I4_48;
  wire                _zz_B_24;
  reg        [16:0]   _zz_B_25;
  wire                _zz_I3_49;
  wire                _zz_I4_49;
  wire                _zz_A_24;
  reg        [16:0]   _zz_A_25;
  wire                _zz_I3_50;
  wire                _zz_I4_50;
  wire                _zz_C_60;
  reg        [16:0]   _zz_C_61;
  wire                _zz_I3_51;
  wire                _zz_I4_51;
  wire                _zz_C_62;
  reg        [16:0]   _zz_C_63;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_64;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_3_regNextWhen;
  wire                _zz_I3_52;
  wire                _zz_I4_52;
  wire                _zz_B_26;
  reg        [16:0]   _zz_B_27;
  wire                _zz_I3_53;
  wire                _zz_I4_53;
  wire                _zz_A_26;
  reg        [16:0]   _zz_A_27;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_3_regNextWhen;
  wire                _zz_I3_54;
  wire                _zz_I4_54;
  wire                _zz_C_65;
  reg        [16:0]   _zz_C_66;
  wire                _zz_I3_55;
  wire                _zz_I4_55;
  wire                _zz_C_67;
  reg        [16:0]   _zz_C_68;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_69;
  wire                _zz_I3_56;
  wire                _zz_I4_56;
  wire                _zz_B_28;
  reg        [16:0]   _zz_B_29;
  wire                _zz_I3_57;
  wire                _zz_I4_57;
  wire                _zz_A_28;
  reg        [16:0]   _zz_A_29;
  wire                _zz_I3_58;
  wire                _zz_I4_58;
  wire                _zz_C_70;
  reg        [16:0]   _zz_C_71;
  wire                _zz_I3_59;
  wire                _zz_I4_59;
  wire                _zz_C_72;
  reg        [16:0]   _zz_C_73;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_74;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_3_regNextWhen;
  wire                _zz_I3_60;
  wire                _zz_I4_60;
  wire                _zz_B_30;
  reg        [16:0]   _zz_B_31;
  wire                _zz_I3_61;
  wire                _zz_I4_61;
  wire                _zz_A_30;
  reg        [16:0]   _zz_A_31;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_2_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_3_regNextWhen;
  wire                _zz_I3_62;
  wire                _zz_I4_62;
  wire                _zz_C_75;
  reg        [16:0]   _zz_C_76;
  wire                _zz_I3_63;
  wire                _zz_I4_63;
  wire                _zz_C_77;
  reg        [16:0]   _zz_C_78;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_79;
  wire                _zz_I3_64;
  wire                _zz_I4_64;
  wire                _zz_B_32;
  reg        [16:0]   _zz_B_33;
  wire                _zz_I3_65;
  wire                _zz_I4_65;
  wire                _zz_A_32;
  reg        [16:0]   _zz_A_33;
  wire                _zz_I3_66;
  wire                _zz_I4_66;
  wire                _zz_C_80;
  reg        [16:0]   _zz_C_81;
  wire                _zz_I3_67;
  wire                _zz_I4_67;
  wire                _zz_C_82;
  reg        [16:0]   _zz_C_83;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_84;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_5_regNextWhen;
  wire                _zz_I3_68;
  wire                _zz_I4_68;
  wire                _zz_B_34;
  reg        [16:0]   _zz_B_35;
  wire                _zz_I3_69;
  wire                _zz_I4_69;
  wire                _zz_A_34;
  reg        [16:0]   _zz_A_35;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_5_regNextWhen;
  wire                _zz_I3_70;
  wire                _zz_I4_70;
  wire                _zz_C_85;
  reg        [16:0]   _zz_C_86;
  wire                _zz_I3_71;
  wire                _zz_I4_71;
  wire                _zz_C_87;
  reg        [16:0]   _zz_C_88;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_89;
  wire                _zz_I3_72;
  wire                _zz_I4_72;
  wire                _zz_B_36;
  reg        [16:0]   _zz_B_37;
  wire                _zz_I3_73;
  wire                _zz_I4_73;
  wire                _zz_A_36;
  reg        [16:0]   _zz_A_37;
  wire                _zz_I3_74;
  wire                _zz_I4_74;
  wire                _zz_C_90;
  reg        [16:0]   _zz_C_91;
  wire                _zz_I3_75;
  wire                _zz_I4_75;
  wire                _zz_C_92;
  reg        [16:0]   _zz_C_93;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_94;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_5_regNextWhen;
  wire                _zz_I3_76;
  wire                _zz_I4_76;
  wire                _zz_B_38;
  reg        [16:0]   _zz_B_39;
  wire                _zz_I3_77;
  wire                _zz_I4_77;
  wire                _zz_A_38;
  reg        [16:0]   _zz_A_39;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_5_regNextWhen;
  wire                _zz_I3_78;
  wire                _zz_I4_78;
  wire                _zz_C_95;
  reg        [16:0]   _zz_C_96;
  wire                _zz_I3_79;
  wire                _zz_I4_79;
  wire                _zz_C_97;
  reg        [16:0]   _zz_C_98;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_99;
  wire                _zz_I3_80;
  wire                _zz_I4_80;
  wire                _zz_B_40;
  reg        [16:0]   _zz_B_41;
  wire                _zz_I3_81;
  wire                _zz_I4_81;
  wire                _zz_A_40;
  reg        [16:0]   _zz_A_41;
  wire                _zz_I3_82;
  wire                _zz_I4_82;
  wire                _zz_C_100;
  reg        [16:0]   _zz_C_101;
  wire                _zz_I3_83;
  wire                _zz_I4_83;
  wire                _zz_C_102;
  reg        [16:0]   _zz_C_103;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_104;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_5_regNextWhen;
  wire                _zz_I3_84;
  wire                _zz_I4_84;
  wire                _zz_B_42;
  reg        [16:0]   _zz_B_43;
  wire                _zz_I3_85;
  wire                _zz_I4_85;
  wire                _zz_A_42;
  reg        [16:0]   _zz_A_43;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_5_regNextWhen;
  wire                _zz_I3_86;
  wire                _zz_I4_86;
  wire                _zz_C_105;
  reg        [16:0]   _zz_C_106;
  wire                _zz_I3_87;
  wire                _zz_I4_87;
  wire                _zz_C_107;
  reg        [16:0]   _zz_C_108;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_109;
  wire                _zz_I3_88;
  wire                _zz_I4_88;
  wire                _zz_B_44;
  reg        [16:0]   _zz_B_45;
  wire                _zz_I3_89;
  wire                _zz_I4_89;
  wire                _zz_A_44;
  reg        [16:0]   _zz_A_45;
  wire                _zz_I3_90;
  wire                _zz_I4_90;
  wire                _zz_C_110;
  reg        [16:0]   _zz_C_111;
  wire                _zz_I3_91;
  wire                _zz_I4_91;
  wire                _zz_C_112;
  reg        [16:0]   _zz_C_113;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_114;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_5_regNextWhen;
  wire                _zz_I3_92;
  wire                _zz_I4_92;
  wire                _zz_B_46;
  reg        [16:0]   _zz_B_47;
  wire                _zz_I3_93;
  wire                _zz_I4_93;
  wire                _zz_A_46;
  reg        [16:0]   _zz_A_47;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_4_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_5_regNextWhen;
  wire                _zz_I3_94;
  wire                _zz_I4_94;
  wire                _zz_C_115;
  reg        [16:0]   _zz_C_116;
  wire                _zz_I3_95;
  wire                _zz_I4_95;
  wire                _zz_C_117;
  reg        [16:0]   _zz_C_118;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_119;
  wire                _zz_I3_96;
  wire                _zz_I4_96;
  wire                _zz_B_48;
  reg        [16:0]   _zz_B_49;
  wire                _zz_I3_97;
  wire                _zz_I4_97;
  wire                _zz_A_48;
  reg        [16:0]   _zz_A_49;
  wire                _zz_I3_98;
  wire                _zz_I4_98;
  wire                _zz_C_120;
  reg        [16:0]   _zz_C_121;
  wire                _zz_I3_99;
  wire                _zz_I4_99;
  wire                _zz_C_122;
  reg        [16:0]   _zz_C_123;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_124;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_8_7_regNextWhen;
  wire                _zz_I3_100;
  wire                _zz_I4_100;
  wire                _zz_B_50;
  reg        [16:0]   _zz_B_51;
  wire                _zz_I3_101;
  wire                _zz_I4_101;
  wire                _zz_A_50;
  reg        [16:0]   _zz_A_51;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_9_7_regNextWhen;
  wire                _zz_I3_102;
  wire                _zz_I4_102;
  wire                _zz_C_125;
  reg        [16:0]   _zz_C_126;
  wire                _zz_I3_103;
  wire                _zz_I4_103;
  wire                _zz_C_127;
  reg        [16:0]   _zz_C_128;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_129;
  wire                _zz_I3_104;
  wire                _zz_I4_104;
  wire                _zz_B_52;
  reg        [16:0]   _zz_B_53;
  wire                _zz_I3_105;
  wire                _zz_I4_105;
  wire                _zz_A_52;
  reg        [16:0]   _zz_A_53;
  wire                _zz_I3_106;
  wire                _zz_I4_106;
  wire                _zz_C_130;
  reg        [16:0]   _zz_C_131;
  wire                _zz_I3_107;
  wire                _zz_I4_107;
  wire                _zz_C_132;
  reg        [16:0]   _zz_C_133;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_134;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_10_7_regNextWhen;
  wire                _zz_I3_108;
  wire                _zz_I4_108;
  wire                _zz_B_54;
  reg        [16:0]   _zz_B_55;
  wire                _zz_I3_109;
  wire                _zz_I4_109;
  wire                _zz_A_54;
  reg        [16:0]   _zz_A_55;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_11_7_regNextWhen;
  wire                _zz_I3_110;
  wire                _zz_I4_110;
  wire                _zz_C_135;
  reg        [16:0]   _zz_C_136;
  wire                _zz_I3_111;
  wire                _zz_I4_111;
  wire                _zz_C_137;
  reg        [16:0]   _zz_C_138;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_139;
  wire                _zz_I3_112;
  wire                _zz_I4_112;
  wire                _zz_B_56;
  reg        [16:0]   _zz_B_57;
  wire                _zz_I3_113;
  wire                _zz_I4_113;
  wire                _zz_A_56;
  reg        [16:0]   _zz_A_57;
  wire                _zz_I3_114;
  wire                _zz_I4_114;
  wire                _zz_C_140;
  reg        [16:0]   _zz_C_141;
  wire                _zz_I3_115;
  wire                _zz_I4_115;
  wire                _zz_C_142;
  reg        [16:0]   _zz_C_143;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_144;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_12_7_regNextWhen;
  wire                _zz_I3_116;
  wire                _zz_I4_116;
  wire                _zz_B_58;
  reg        [16:0]   _zz_B_59;
  wire                _zz_I3_117;
  wire                _zz_I4_117;
  wire                _zz_A_58;
  reg        [16:0]   _zz_A_59;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_13_7_regNextWhen;
  wire                _zz_I3_118;
  wire                _zz_I4_118;
  wire                _zz_C_145;
  reg        [16:0]   _zz_C_146;
  wire                _zz_I3_119;
  wire                _zz_I4_119;
  wire                _zz_C_147;
  reg        [16:0]   _zz_C_148;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_149;
  wire                _zz_I3_120;
  wire                _zz_I4_120;
  wire                _zz_B_60;
  reg        [16:0]   _zz_B_61;
  wire                _zz_I3_121;
  wire                _zz_I4_121;
  wire                _zz_A_60;
  reg        [16:0]   _zz_A_61;
  wire                _zz_I3_122;
  wire                _zz_I4_122;
  wire                _zz_C_150;
  reg        [16:0]   _zz_C_151;
  wire                _zz_I3_123;
  wire                _zz_I4_123;
  wire                _zz_C_152;
  reg        [16:0]   _zz_C_153;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_154;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_14_7_regNextWhen;
  wire                _zz_I3_124;
  wire                _zz_I4_124;
  wire                _zz_B_62;
  reg        [16:0]   _zz_B_63;
  wire                _zz_I3_125;
  wire                _zz_I4_125;
  wire                _zz_A_62;
  reg        [16:0]   _zz_A_63;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_6_regNextWhen;
  (* shreg_extract = "no" *) reg        [1:0]    core_pairCodeStage2_15_7_regNextWhen;
  wire                _zz_I3_126;
  wire                _zz_I4_126;
  wire                _zz_C_155;
  reg        [16:0]   _zz_C_156;
  wire                _zz_I3_127;
  wire                _zz_I4_127;
  wire                _zz_C_157;
  reg        [16:0]   _zz_C_158;
  (* dont_touch = "yes" , shreg_extract = "no" *) reg        [33:0]   _zz_C_159;
  (* shreg_extract = "no" *) reg                 core_emitOut;
  (* shreg_extract = "no" *) reg                 core_outValidReg;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_0;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_0_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_0_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_0_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_0;
  wire                when_W1A16BinaryG256_l249;
  wire                when_W1A16BinaryG256_l253;
  wire                when_W1A16BinaryG256_l257;
  wire                when_W1A16BinaryG256_l260;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_1;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_1_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_1_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_1_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_1;
  wire                when_W1A16BinaryG256_l249_1;
  wire                when_W1A16BinaryG256_l253_1;
  wire                when_W1A16BinaryG256_l257_1;
  wire                when_W1A16BinaryG256_l260_1;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_2;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_2_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_2_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_2_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_2;
  wire                when_W1A16BinaryG256_l249_2;
  wire                when_W1A16BinaryG256_l253_2;
  wire                when_W1A16BinaryG256_l257_2;
  wire                when_W1A16BinaryG256_l260_2;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_3;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_3_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_3_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_3_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_3;
  wire                when_W1A16BinaryG256_l249_3;
  wire                when_W1A16BinaryG256_l253_3;
  wire                when_W1A16BinaryG256_l257_3;
  wire                when_W1A16BinaryG256_l260_3;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_4;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_4_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_4_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_4_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_4;
  wire                when_W1A16BinaryG256_l249_4;
  wire                when_W1A16BinaryG256_l253_4;
  wire                when_W1A16BinaryG256_l257_4;
  wire                when_W1A16BinaryG256_l260_4;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_5;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_5_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_5_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_5_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_5;
  wire                when_W1A16BinaryG256_l249_5;
  wire                when_W1A16BinaryG256_l253_5;
  wire                when_W1A16BinaryG256_l257_5;
  wire                when_W1A16BinaryG256_l260_5;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_6;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_6_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_6_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_6_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_6;
  wire                when_W1A16BinaryG256_l249_6;
  wire                when_W1A16BinaryG256_l253_6;
  wire                when_W1A16BinaryG256_l257_6;
  wire                when_W1A16BinaryG256_l260_6;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_7;
  (* shreg_extract = "no" *) reg        [20:0]   _zz_core_outData_7_1;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_7_2;
  (* shreg_extract = "no" *) reg        [23:0]   _zz_core_outData_7_3;
  (* shreg_extract = "no" *) reg        [23:0]   core_outData_7;
  wire                when_W1A16BinaryG256_l249_7;
  wire                when_W1A16BinaryG256_l253_7;
  wire                when_W1A16BinaryG256_l257_7;
  wire                when_W1A16BinaryG256_l260_7;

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
  assign _zz__zz_core_sMinusHiStage2_0_1 = core_preAct[15 : 0];
  assign _zz__zz_core_sMinusHiStage2_0 = {{1{_zz__zz_core_sMinusHiStage2_0_1[15]}}, _zz__zz_core_sMinusHiStage2_0_1};
  assign _zz__zz_core_sMinusHiStage2_0_3 = core_preAct[31 : 16];
  assign _zz__zz_core_sMinusHiStage2_0_2 = {{1{_zz__zz_core_sMinusHiStage2_0_3[15]}}, _zz__zz_core_sMinusHiStage2_0_3};
  assign _zz_core_sMinusHiStage2_0_1 = _zz_core_sMinusHiStage2_0;
  assign _zz__zz_core_sMinusHiStage2_1_1 = core_preAct[47 : 32];
  assign _zz__zz_core_sMinusHiStage2_1 = {{1{_zz__zz_core_sMinusHiStage2_1_1[15]}}, _zz__zz_core_sMinusHiStage2_1_1};
  assign _zz__zz_core_sMinusHiStage2_1_3 = core_preAct[63 : 48];
  assign _zz__zz_core_sMinusHiStage2_1_2 = {{1{_zz__zz_core_sMinusHiStage2_1_3[15]}}, _zz__zz_core_sMinusHiStage2_1_3};
  assign _zz_core_sMinusHiStage2_1_1 = _zz_core_sMinusHiStage2_1;
  assign _zz__zz_core_sMinusHiStage2_2_1 = core_preAct[79 : 64];
  assign _zz__zz_core_sMinusHiStage2_2 = {{1{_zz__zz_core_sMinusHiStage2_2_1[15]}}, _zz__zz_core_sMinusHiStage2_2_1};
  assign _zz__zz_core_sMinusHiStage2_2_3 = core_preAct[95 : 80];
  assign _zz__zz_core_sMinusHiStage2_2_2 = {{1{_zz__zz_core_sMinusHiStage2_2_3[15]}}, _zz__zz_core_sMinusHiStage2_2_3};
  assign _zz_core_sMinusHiStage2_2_1 = _zz_core_sMinusHiStage2_2;
  assign _zz__zz_core_sMinusHiStage2_3_1 = core_preAct[111 : 96];
  assign _zz__zz_core_sMinusHiStage2_3 = {{1{_zz__zz_core_sMinusHiStage2_3_1[15]}}, _zz__zz_core_sMinusHiStage2_3_1};
  assign _zz__zz_core_sMinusHiStage2_3_3 = core_preAct[127 : 112];
  assign _zz__zz_core_sMinusHiStage2_3_2 = {{1{_zz__zz_core_sMinusHiStage2_3_3[15]}}, _zz__zz_core_sMinusHiStage2_3_3};
  assign _zz_core_sMinusHiStage2_3_1 = _zz_core_sMinusHiStage2_3;
  assign _zz__zz_core_sMinusHiStage2_4_1 = core_preAct[143 : 128];
  assign _zz__zz_core_sMinusHiStage2_4 = {{1{_zz__zz_core_sMinusHiStage2_4_1[15]}}, _zz__zz_core_sMinusHiStage2_4_1};
  assign _zz__zz_core_sMinusHiStage2_4_3 = core_preAct[159 : 144];
  assign _zz__zz_core_sMinusHiStage2_4_2 = {{1{_zz__zz_core_sMinusHiStage2_4_3[15]}}, _zz__zz_core_sMinusHiStage2_4_3};
  assign _zz_core_sMinusHiStage2_4_1 = _zz_core_sMinusHiStage2_4;
  assign _zz__zz_core_sMinusHiStage2_5_1 = core_preAct[175 : 160];
  assign _zz__zz_core_sMinusHiStage2_5 = {{1{_zz__zz_core_sMinusHiStage2_5_1[15]}}, _zz__zz_core_sMinusHiStage2_5_1};
  assign _zz__zz_core_sMinusHiStage2_5_3 = core_preAct[191 : 176];
  assign _zz__zz_core_sMinusHiStage2_5_2 = {{1{_zz__zz_core_sMinusHiStage2_5_3[15]}}, _zz__zz_core_sMinusHiStage2_5_3};
  assign _zz_core_sMinusHiStage2_5_1 = _zz_core_sMinusHiStage2_5;
  assign _zz__zz_core_sMinusHiStage2_6_1 = core_preAct[207 : 192];
  assign _zz__zz_core_sMinusHiStage2_6 = {{1{_zz__zz_core_sMinusHiStage2_6_1[15]}}, _zz__zz_core_sMinusHiStage2_6_1};
  assign _zz__zz_core_sMinusHiStage2_6_3 = core_preAct[223 : 208];
  assign _zz__zz_core_sMinusHiStage2_6_2 = {{1{_zz__zz_core_sMinusHiStage2_6_3[15]}}, _zz__zz_core_sMinusHiStage2_6_3};
  assign _zz_core_sMinusHiStage2_6_1 = _zz_core_sMinusHiStage2_6;
  assign _zz__zz_core_sMinusHiStage2_7_1 = core_preAct[239 : 224];
  assign _zz__zz_core_sMinusHiStage2_7 = {{1{_zz__zz_core_sMinusHiStage2_7_1[15]}}, _zz__zz_core_sMinusHiStage2_7_1};
  assign _zz__zz_core_sMinusHiStage2_7_3 = core_preAct[255 : 240];
  assign _zz__zz_core_sMinusHiStage2_7_2 = {{1{_zz__zz_core_sMinusHiStage2_7_3[15]}}, _zz__zz_core_sMinusHiStage2_7_3};
  assign _zz_core_sMinusHiStage2_7_1 = _zz_core_sMinusHiStage2_7;
  assign _zz__zz_core_sMinusHiStage2_8_1 = core_preAct[271 : 256];
  assign _zz__zz_core_sMinusHiStage2_8 = {{1{_zz__zz_core_sMinusHiStage2_8_1[15]}}, _zz__zz_core_sMinusHiStage2_8_1};
  assign _zz__zz_core_sMinusHiStage2_8_3 = core_preAct[287 : 272];
  assign _zz__zz_core_sMinusHiStage2_8_2 = {{1{_zz__zz_core_sMinusHiStage2_8_3[15]}}, _zz__zz_core_sMinusHiStage2_8_3};
  assign _zz_core_sMinusHiStage2_8_1 = _zz_core_sMinusHiStage2_8;
  assign _zz__zz_core_sMinusHiStage2_9_1 = core_preAct[303 : 288];
  assign _zz__zz_core_sMinusHiStage2_9 = {{1{_zz__zz_core_sMinusHiStage2_9_1[15]}}, _zz__zz_core_sMinusHiStage2_9_1};
  assign _zz__zz_core_sMinusHiStage2_9_3 = core_preAct[319 : 304];
  assign _zz__zz_core_sMinusHiStage2_9_2 = {{1{_zz__zz_core_sMinusHiStage2_9_3[15]}}, _zz__zz_core_sMinusHiStage2_9_3};
  assign _zz_core_sMinusHiStage2_9_1 = _zz_core_sMinusHiStage2_9;
  assign _zz__zz_core_sMinusHiStage2_10_1 = core_preAct[335 : 320];
  assign _zz__zz_core_sMinusHiStage2_10 = {{1{_zz__zz_core_sMinusHiStage2_10_1[15]}}, _zz__zz_core_sMinusHiStage2_10_1};
  assign _zz__zz_core_sMinusHiStage2_10_3 = core_preAct[351 : 336];
  assign _zz__zz_core_sMinusHiStage2_10_2 = {{1{_zz__zz_core_sMinusHiStage2_10_3[15]}}, _zz__zz_core_sMinusHiStage2_10_3};
  assign _zz_core_sMinusHiStage2_10_1 = _zz_core_sMinusHiStage2_10;
  assign _zz__zz_core_sMinusHiStage2_11_1 = core_preAct[367 : 352];
  assign _zz__zz_core_sMinusHiStage2_11 = {{1{_zz__zz_core_sMinusHiStage2_11_1[15]}}, _zz__zz_core_sMinusHiStage2_11_1};
  assign _zz__zz_core_sMinusHiStage2_11_3 = core_preAct[383 : 368];
  assign _zz__zz_core_sMinusHiStage2_11_2 = {{1{_zz__zz_core_sMinusHiStage2_11_3[15]}}, _zz__zz_core_sMinusHiStage2_11_3};
  assign _zz_core_sMinusHiStage2_11_1 = _zz_core_sMinusHiStage2_11;
  assign _zz__zz_core_sMinusHiStage2_12_1 = core_preAct[399 : 384];
  assign _zz__zz_core_sMinusHiStage2_12 = {{1{_zz__zz_core_sMinusHiStage2_12_1[15]}}, _zz__zz_core_sMinusHiStage2_12_1};
  assign _zz__zz_core_sMinusHiStage2_12_3 = core_preAct[415 : 400];
  assign _zz__zz_core_sMinusHiStage2_12_2 = {{1{_zz__zz_core_sMinusHiStage2_12_3[15]}}, _zz__zz_core_sMinusHiStage2_12_3};
  assign _zz_core_sMinusHiStage2_12_1 = _zz_core_sMinusHiStage2_12;
  assign _zz__zz_core_sMinusHiStage2_13_1 = core_preAct[431 : 416];
  assign _zz__zz_core_sMinusHiStage2_13 = {{1{_zz__zz_core_sMinusHiStage2_13_1[15]}}, _zz__zz_core_sMinusHiStage2_13_1};
  assign _zz__zz_core_sMinusHiStage2_13_3 = core_preAct[447 : 432];
  assign _zz__zz_core_sMinusHiStage2_13_2 = {{1{_zz__zz_core_sMinusHiStage2_13_3[15]}}, _zz__zz_core_sMinusHiStage2_13_3};
  assign _zz_core_sMinusHiStage2_13_1 = _zz_core_sMinusHiStage2_13;
  assign _zz__zz_core_sMinusHiStage2_14_1 = core_preAct[463 : 448];
  assign _zz__zz_core_sMinusHiStage2_14 = {{1{_zz__zz_core_sMinusHiStage2_14_1[15]}}, _zz__zz_core_sMinusHiStage2_14_1};
  assign _zz__zz_core_sMinusHiStage2_14_3 = core_preAct[479 : 464];
  assign _zz__zz_core_sMinusHiStage2_14_2 = {{1{_zz__zz_core_sMinusHiStage2_14_3[15]}}, _zz__zz_core_sMinusHiStage2_14_3};
  assign _zz_core_sMinusHiStage2_14_1 = _zz_core_sMinusHiStage2_14;
  assign _zz__zz_core_sMinusHiStage2_15_1 = core_preAct[495 : 480];
  assign _zz__zz_core_sMinusHiStage2_15 = {{1{_zz__zz_core_sMinusHiStage2_15_1[15]}}, _zz__zz_core_sMinusHiStage2_15_1};
  assign _zz__zz_core_sMinusHiStage2_15_3 = core_preAct[511 : 496];
  assign _zz__zz_core_sMinusHiStage2_15_2 = {{1{_zz__zz_core_sMinusHiStage2_15_3[15]}}, _zz__zz_core_sMinusHiStage2_15_3};
  assign _zz_core_sMinusHiStage2_15_1 = _zz_core_sMinusHiStage2_15;
  assign _zz__zz_core_negDone_0_1 = (_zz__zz_core_negDone_0_2 + _zz__zz_core_negDone_0_16);
  assign _zz__zz_core_negDone_0 = {1'd0, _zz__zz_core_negDone_0_1};
  assign _zz__zz_core_negDone_0_3 = (_zz__zz_core_negDone_0_4 + _zz__zz_core_negDone_0_10);
  assign _zz__zz_core_negDone_0_2 = {1'd0, _zz__zz_core_negDone_0_3};
  assign _zz__zz_core_negDone_0_5 = (_zz__zz_core_negDone_0_6 + _zz__zz_core_negDone_0_8);
  assign _zz__zz_core_negDone_0_4 = {1'd0, _zz__zz_core_negDone_0_5};
  assign _zz__zz_core_negDone_0_7 = core_preW[0];
  assign _zz__zz_core_negDone_0_6 = {1'd0, _zz__zz_core_negDone_0_7};
  assign _zz__zz_core_negDone_0_9 = core_preW[16];
  assign _zz__zz_core_negDone_0_8 = {1'd0, _zz__zz_core_negDone_0_9};
  assign _zz__zz_core_negDone_0_11 = (_zz__zz_core_negDone_0_12 + _zz__zz_core_negDone_0_14);
  assign _zz__zz_core_negDone_0_10 = {1'd0, _zz__zz_core_negDone_0_11};
  assign _zz__zz_core_negDone_0_13 = core_preW[32];
  assign _zz__zz_core_negDone_0_12 = {1'd0, _zz__zz_core_negDone_0_13};
  assign _zz__zz_core_negDone_0_15 = core_preW[48];
  assign _zz__zz_core_negDone_0_14 = {1'd0, _zz__zz_core_negDone_0_15};
  assign _zz__zz_core_negDone_0_17 = (_zz__zz_core_negDone_0_18 + _zz__zz_core_negDone_0_24);
  assign _zz__zz_core_negDone_0_16 = {1'd0, _zz__zz_core_negDone_0_17};
  assign _zz__zz_core_negDone_0_19 = (_zz__zz_core_negDone_0_20 + _zz__zz_core_negDone_0_22);
  assign _zz__zz_core_negDone_0_18 = {1'd0, _zz__zz_core_negDone_0_19};
  assign _zz__zz_core_negDone_0_21 = core_preW[64];
  assign _zz__zz_core_negDone_0_20 = {1'd0, _zz__zz_core_negDone_0_21};
  assign _zz__zz_core_negDone_0_23 = core_preW[80];
  assign _zz__zz_core_negDone_0_22 = {1'd0, _zz__zz_core_negDone_0_23};
  assign _zz__zz_core_negDone_0_25 = (_zz__zz_core_negDone_0_26 + _zz__zz_core_negDone_0_28);
  assign _zz__zz_core_negDone_0_24 = {1'd0, _zz__zz_core_negDone_0_25};
  assign _zz__zz_core_negDone_0_27 = core_preW[96];
  assign _zz__zz_core_negDone_0_26 = {1'd0, _zz__zz_core_negDone_0_27};
  assign _zz__zz_core_negDone_0_29 = core_preW[112];
  assign _zz__zz_core_negDone_0_28 = {1'd0, _zz__zz_core_negDone_0_29};
  assign _zz__zz_core_negDone_0_31 = (_zz__zz_core_negDone_0_32 + _zz__zz_core_negDone_0_46);
  assign _zz__zz_core_negDone_0_30 = {1'd0, _zz__zz_core_negDone_0_31};
  assign _zz__zz_core_negDone_0_33 = (_zz__zz_core_negDone_0_34 + _zz__zz_core_negDone_0_40);
  assign _zz__zz_core_negDone_0_32 = {1'd0, _zz__zz_core_negDone_0_33};
  assign _zz__zz_core_negDone_0_35 = (_zz__zz_core_negDone_0_36 + _zz__zz_core_negDone_0_38);
  assign _zz__zz_core_negDone_0_34 = {1'd0, _zz__zz_core_negDone_0_35};
  assign _zz__zz_core_negDone_0_37 = core_preW[128];
  assign _zz__zz_core_negDone_0_36 = {1'd0, _zz__zz_core_negDone_0_37};
  assign _zz__zz_core_negDone_0_39 = core_preW[144];
  assign _zz__zz_core_negDone_0_38 = {1'd0, _zz__zz_core_negDone_0_39};
  assign _zz__zz_core_negDone_0_41 = (_zz__zz_core_negDone_0_42 + _zz__zz_core_negDone_0_44);
  assign _zz__zz_core_negDone_0_40 = {1'd0, _zz__zz_core_negDone_0_41};
  assign _zz__zz_core_negDone_0_43 = core_preW[160];
  assign _zz__zz_core_negDone_0_42 = {1'd0, _zz__zz_core_negDone_0_43};
  assign _zz__zz_core_negDone_0_45 = core_preW[176];
  assign _zz__zz_core_negDone_0_44 = {1'd0, _zz__zz_core_negDone_0_45};
  assign _zz__zz_core_negDone_0_47 = (_zz__zz_core_negDone_0_48 + _zz__zz_core_negDone_0_54);
  assign _zz__zz_core_negDone_0_46 = {1'd0, _zz__zz_core_negDone_0_47};
  assign _zz__zz_core_negDone_0_49 = (_zz__zz_core_negDone_0_50 + _zz__zz_core_negDone_0_52);
  assign _zz__zz_core_negDone_0_48 = {1'd0, _zz__zz_core_negDone_0_49};
  assign _zz__zz_core_negDone_0_51 = core_preW[192];
  assign _zz__zz_core_negDone_0_50 = {1'd0, _zz__zz_core_negDone_0_51};
  assign _zz__zz_core_negDone_0_53 = core_preW[208];
  assign _zz__zz_core_negDone_0_52 = {1'd0, _zz__zz_core_negDone_0_53};
  assign _zz__zz_core_negDone_0_55 = (_zz__zz_core_negDone_0_56 + _zz__zz_core_negDone_0_58);
  assign _zz__zz_core_negDone_0_54 = {1'd0, _zz__zz_core_negDone_0_55};
  assign _zz__zz_core_negDone_0_57 = core_preW[224];
  assign _zz__zz_core_negDone_0_56 = {1'd0, _zz__zz_core_negDone_0_57};
  assign _zz__zz_core_negDone_0_59 = core_preW[240];
  assign _zz__zz_core_negDone_0_58 = {1'd0, _zz__zz_core_negDone_0_59};
  assign _zz__zz_core_negDone_0_2_1 = {3'd0, _zz_core_negDone_0};
  assign _zz__zz_core_negDone_0_2_2 = (_zz__zz_core_negDone_0_2_3 + _zz__zz_core_negDone_0_2_4);
  assign _zz__zz_core_negDone_0_2_3 = {1'd0, _zz_core_negDone_0_1};
  assign _zz__zz_core_negDone_0_2_4 = {3'd0, _zz_core_negDone_0};
  assign _zz__zz_core_negDone_1_1 = (_zz__zz_core_negDone_1_2 + _zz__zz_core_negDone_1_16);
  assign _zz__zz_core_negDone_1 = {1'd0, _zz__zz_core_negDone_1_1};
  assign _zz__zz_core_negDone_1_3 = (_zz__zz_core_negDone_1_4 + _zz__zz_core_negDone_1_10);
  assign _zz__zz_core_negDone_1_2 = {1'd0, _zz__zz_core_negDone_1_3};
  assign _zz__zz_core_negDone_1_5 = (_zz__zz_core_negDone_1_6 + _zz__zz_core_negDone_1_8);
  assign _zz__zz_core_negDone_1_4 = {1'd0, _zz__zz_core_negDone_1_5};
  assign _zz__zz_core_negDone_1_7 = core_preW[1];
  assign _zz__zz_core_negDone_1_6 = {1'd0, _zz__zz_core_negDone_1_7};
  assign _zz__zz_core_negDone_1_9 = core_preW[17];
  assign _zz__zz_core_negDone_1_8 = {1'd0, _zz__zz_core_negDone_1_9};
  assign _zz__zz_core_negDone_1_11 = (_zz__zz_core_negDone_1_12 + _zz__zz_core_negDone_1_14);
  assign _zz__zz_core_negDone_1_10 = {1'd0, _zz__zz_core_negDone_1_11};
  assign _zz__zz_core_negDone_1_13 = core_preW[33];
  assign _zz__zz_core_negDone_1_12 = {1'd0, _zz__zz_core_negDone_1_13};
  assign _zz__zz_core_negDone_1_15 = core_preW[49];
  assign _zz__zz_core_negDone_1_14 = {1'd0, _zz__zz_core_negDone_1_15};
  assign _zz__zz_core_negDone_1_17 = (_zz__zz_core_negDone_1_18 + _zz__zz_core_negDone_1_24);
  assign _zz__zz_core_negDone_1_16 = {1'd0, _zz__zz_core_negDone_1_17};
  assign _zz__zz_core_negDone_1_19 = (_zz__zz_core_negDone_1_20 + _zz__zz_core_negDone_1_22);
  assign _zz__zz_core_negDone_1_18 = {1'd0, _zz__zz_core_negDone_1_19};
  assign _zz__zz_core_negDone_1_21 = core_preW[65];
  assign _zz__zz_core_negDone_1_20 = {1'd0, _zz__zz_core_negDone_1_21};
  assign _zz__zz_core_negDone_1_23 = core_preW[81];
  assign _zz__zz_core_negDone_1_22 = {1'd0, _zz__zz_core_negDone_1_23};
  assign _zz__zz_core_negDone_1_25 = (_zz__zz_core_negDone_1_26 + _zz__zz_core_negDone_1_28);
  assign _zz__zz_core_negDone_1_24 = {1'd0, _zz__zz_core_negDone_1_25};
  assign _zz__zz_core_negDone_1_27 = core_preW[97];
  assign _zz__zz_core_negDone_1_26 = {1'd0, _zz__zz_core_negDone_1_27};
  assign _zz__zz_core_negDone_1_29 = core_preW[113];
  assign _zz__zz_core_negDone_1_28 = {1'd0, _zz__zz_core_negDone_1_29};
  assign _zz__zz_core_negDone_1_31 = (_zz__zz_core_negDone_1_32 + _zz__zz_core_negDone_1_46);
  assign _zz__zz_core_negDone_1_30 = {1'd0, _zz__zz_core_negDone_1_31};
  assign _zz__zz_core_negDone_1_33 = (_zz__zz_core_negDone_1_34 + _zz__zz_core_negDone_1_40);
  assign _zz__zz_core_negDone_1_32 = {1'd0, _zz__zz_core_negDone_1_33};
  assign _zz__zz_core_negDone_1_35 = (_zz__zz_core_negDone_1_36 + _zz__zz_core_negDone_1_38);
  assign _zz__zz_core_negDone_1_34 = {1'd0, _zz__zz_core_negDone_1_35};
  assign _zz__zz_core_negDone_1_37 = core_preW[129];
  assign _zz__zz_core_negDone_1_36 = {1'd0, _zz__zz_core_negDone_1_37};
  assign _zz__zz_core_negDone_1_39 = core_preW[145];
  assign _zz__zz_core_negDone_1_38 = {1'd0, _zz__zz_core_negDone_1_39};
  assign _zz__zz_core_negDone_1_41 = (_zz__zz_core_negDone_1_42 + _zz__zz_core_negDone_1_44);
  assign _zz__zz_core_negDone_1_40 = {1'd0, _zz__zz_core_negDone_1_41};
  assign _zz__zz_core_negDone_1_43 = core_preW[161];
  assign _zz__zz_core_negDone_1_42 = {1'd0, _zz__zz_core_negDone_1_43};
  assign _zz__zz_core_negDone_1_45 = core_preW[177];
  assign _zz__zz_core_negDone_1_44 = {1'd0, _zz__zz_core_negDone_1_45};
  assign _zz__zz_core_negDone_1_47 = (_zz__zz_core_negDone_1_48 + _zz__zz_core_negDone_1_54);
  assign _zz__zz_core_negDone_1_46 = {1'd0, _zz__zz_core_negDone_1_47};
  assign _zz__zz_core_negDone_1_49 = (_zz__zz_core_negDone_1_50 + _zz__zz_core_negDone_1_52);
  assign _zz__zz_core_negDone_1_48 = {1'd0, _zz__zz_core_negDone_1_49};
  assign _zz__zz_core_negDone_1_51 = core_preW[193];
  assign _zz__zz_core_negDone_1_50 = {1'd0, _zz__zz_core_negDone_1_51};
  assign _zz__zz_core_negDone_1_53 = core_preW[209];
  assign _zz__zz_core_negDone_1_52 = {1'd0, _zz__zz_core_negDone_1_53};
  assign _zz__zz_core_negDone_1_55 = (_zz__zz_core_negDone_1_56 + _zz__zz_core_negDone_1_58);
  assign _zz__zz_core_negDone_1_54 = {1'd0, _zz__zz_core_negDone_1_55};
  assign _zz__zz_core_negDone_1_57 = core_preW[225];
  assign _zz__zz_core_negDone_1_56 = {1'd0, _zz__zz_core_negDone_1_57};
  assign _zz__zz_core_negDone_1_59 = core_preW[241];
  assign _zz__zz_core_negDone_1_58 = {1'd0, _zz__zz_core_negDone_1_59};
  assign _zz__zz_core_negDone_1_2_1 = {3'd0, _zz_core_negDone_1};
  assign _zz__zz_core_negDone_1_2_2 = (_zz__zz_core_negDone_1_2_3 + _zz__zz_core_negDone_1_2_4);
  assign _zz__zz_core_negDone_1_2_3 = {1'd0, _zz_core_negDone_1_1};
  assign _zz__zz_core_negDone_1_2_4 = {3'd0, _zz_core_negDone_1};
  assign _zz__zz_core_negDone_2_1 = (_zz__zz_core_negDone_2_2 + _zz__zz_core_negDone_2_16);
  assign _zz__zz_core_negDone_2 = {1'd0, _zz__zz_core_negDone_2_1};
  assign _zz__zz_core_negDone_2_3 = (_zz__zz_core_negDone_2_4 + _zz__zz_core_negDone_2_10);
  assign _zz__zz_core_negDone_2_2 = {1'd0, _zz__zz_core_negDone_2_3};
  assign _zz__zz_core_negDone_2_5 = (_zz__zz_core_negDone_2_6 + _zz__zz_core_negDone_2_8);
  assign _zz__zz_core_negDone_2_4 = {1'd0, _zz__zz_core_negDone_2_5};
  assign _zz__zz_core_negDone_2_7 = core_preW[2];
  assign _zz__zz_core_negDone_2_6 = {1'd0, _zz__zz_core_negDone_2_7};
  assign _zz__zz_core_negDone_2_9 = core_preW[18];
  assign _zz__zz_core_negDone_2_8 = {1'd0, _zz__zz_core_negDone_2_9};
  assign _zz__zz_core_negDone_2_11 = (_zz__zz_core_negDone_2_12 + _zz__zz_core_negDone_2_14);
  assign _zz__zz_core_negDone_2_10 = {1'd0, _zz__zz_core_negDone_2_11};
  assign _zz__zz_core_negDone_2_13 = core_preW[34];
  assign _zz__zz_core_negDone_2_12 = {1'd0, _zz__zz_core_negDone_2_13};
  assign _zz__zz_core_negDone_2_15 = core_preW[50];
  assign _zz__zz_core_negDone_2_14 = {1'd0, _zz__zz_core_negDone_2_15};
  assign _zz__zz_core_negDone_2_17 = (_zz__zz_core_negDone_2_18 + _zz__zz_core_negDone_2_24);
  assign _zz__zz_core_negDone_2_16 = {1'd0, _zz__zz_core_negDone_2_17};
  assign _zz__zz_core_negDone_2_19 = (_zz__zz_core_negDone_2_20 + _zz__zz_core_negDone_2_22);
  assign _zz__zz_core_negDone_2_18 = {1'd0, _zz__zz_core_negDone_2_19};
  assign _zz__zz_core_negDone_2_21 = core_preW[66];
  assign _zz__zz_core_negDone_2_20 = {1'd0, _zz__zz_core_negDone_2_21};
  assign _zz__zz_core_negDone_2_23 = core_preW[82];
  assign _zz__zz_core_negDone_2_22 = {1'd0, _zz__zz_core_negDone_2_23};
  assign _zz__zz_core_negDone_2_25 = (_zz__zz_core_negDone_2_26 + _zz__zz_core_negDone_2_28);
  assign _zz__zz_core_negDone_2_24 = {1'd0, _zz__zz_core_negDone_2_25};
  assign _zz__zz_core_negDone_2_27 = core_preW[98];
  assign _zz__zz_core_negDone_2_26 = {1'd0, _zz__zz_core_negDone_2_27};
  assign _zz__zz_core_negDone_2_29 = core_preW[114];
  assign _zz__zz_core_negDone_2_28 = {1'd0, _zz__zz_core_negDone_2_29};
  assign _zz__zz_core_negDone_2_31 = (_zz__zz_core_negDone_2_32 + _zz__zz_core_negDone_2_46);
  assign _zz__zz_core_negDone_2_30 = {1'd0, _zz__zz_core_negDone_2_31};
  assign _zz__zz_core_negDone_2_33 = (_zz__zz_core_negDone_2_34 + _zz__zz_core_negDone_2_40);
  assign _zz__zz_core_negDone_2_32 = {1'd0, _zz__zz_core_negDone_2_33};
  assign _zz__zz_core_negDone_2_35 = (_zz__zz_core_negDone_2_36 + _zz__zz_core_negDone_2_38);
  assign _zz__zz_core_negDone_2_34 = {1'd0, _zz__zz_core_negDone_2_35};
  assign _zz__zz_core_negDone_2_37 = core_preW[130];
  assign _zz__zz_core_negDone_2_36 = {1'd0, _zz__zz_core_negDone_2_37};
  assign _zz__zz_core_negDone_2_39 = core_preW[146];
  assign _zz__zz_core_negDone_2_38 = {1'd0, _zz__zz_core_negDone_2_39};
  assign _zz__zz_core_negDone_2_41 = (_zz__zz_core_negDone_2_42 + _zz__zz_core_negDone_2_44);
  assign _zz__zz_core_negDone_2_40 = {1'd0, _zz__zz_core_negDone_2_41};
  assign _zz__zz_core_negDone_2_43 = core_preW[162];
  assign _zz__zz_core_negDone_2_42 = {1'd0, _zz__zz_core_negDone_2_43};
  assign _zz__zz_core_negDone_2_45 = core_preW[178];
  assign _zz__zz_core_negDone_2_44 = {1'd0, _zz__zz_core_negDone_2_45};
  assign _zz__zz_core_negDone_2_47 = (_zz__zz_core_negDone_2_48 + _zz__zz_core_negDone_2_54);
  assign _zz__zz_core_negDone_2_46 = {1'd0, _zz__zz_core_negDone_2_47};
  assign _zz__zz_core_negDone_2_49 = (_zz__zz_core_negDone_2_50 + _zz__zz_core_negDone_2_52);
  assign _zz__zz_core_negDone_2_48 = {1'd0, _zz__zz_core_negDone_2_49};
  assign _zz__zz_core_negDone_2_51 = core_preW[194];
  assign _zz__zz_core_negDone_2_50 = {1'd0, _zz__zz_core_negDone_2_51};
  assign _zz__zz_core_negDone_2_53 = core_preW[210];
  assign _zz__zz_core_negDone_2_52 = {1'd0, _zz__zz_core_negDone_2_53};
  assign _zz__zz_core_negDone_2_55 = (_zz__zz_core_negDone_2_56 + _zz__zz_core_negDone_2_58);
  assign _zz__zz_core_negDone_2_54 = {1'd0, _zz__zz_core_negDone_2_55};
  assign _zz__zz_core_negDone_2_57 = core_preW[226];
  assign _zz__zz_core_negDone_2_56 = {1'd0, _zz__zz_core_negDone_2_57};
  assign _zz__zz_core_negDone_2_59 = core_preW[242];
  assign _zz__zz_core_negDone_2_58 = {1'd0, _zz__zz_core_negDone_2_59};
  assign _zz__zz_core_negDone_2_2_1 = {3'd0, _zz_core_negDone_2};
  assign _zz__zz_core_negDone_2_2_2 = (_zz__zz_core_negDone_2_2_3 + _zz__zz_core_negDone_2_2_4);
  assign _zz__zz_core_negDone_2_2_3 = {1'd0, _zz_core_negDone_2_1};
  assign _zz__zz_core_negDone_2_2_4 = {3'd0, _zz_core_negDone_2};
  assign _zz__zz_core_negDone_3_1 = (_zz__zz_core_negDone_3_2 + _zz__zz_core_negDone_3_16);
  assign _zz__zz_core_negDone_3 = {1'd0, _zz__zz_core_negDone_3_1};
  assign _zz__zz_core_negDone_3_3 = (_zz__zz_core_negDone_3_4 + _zz__zz_core_negDone_3_10);
  assign _zz__zz_core_negDone_3_2 = {1'd0, _zz__zz_core_negDone_3_3};
  assign _zz__zz_core_negDone_3_5 = (_zz__zz_core_negDone_3_6 + _zz__zz_core_negDone_3_8);
  assign _zz__zz_core_negDone_3_4 = {1'd0, _zz__zz_core_negDone_3_5};
  assign _zz__zz_core_negDone_3_7 = core_preW[3];
  assign _zz__zz_core_negDone_3_6 = {1'd0, _zz__zz_core_negDone_3_7};
  assign _zz__zz_core_negDone_3_9 = core_preW[19];
  assign _zz__zz_core_negDone_3_8 = {1'd0, _zz__zz_core_negDone_3_9};
  assign _zz__zz_core_negDone_3_11 = (_zz__zz_core_negDone_3_12 + _zz__zz_core_negDone_3_14);
  assign _zz__zz_core_negDone_3_10 = {1'd0, _zz__zz_core_negDone_3_11};
  assign _zz__zz_core_negDone_3_13 = core_preW[35];
  assign _zz__zz_core_negDone_3_12 = {1'd0, _zz__zz_core_negDone_3_13};
  assign _zz__zz_core_negDone_3_15 = core_preW[51];
  assign _zz__zz_core_negDone_3_14 = {1'd0, _zz__zz_core_negDone_3_15};
  assign _zz__zz_core_negDone_3_17 = (_zz__zz_core_negDone_3_18 + _zz__zz_core_negDone_3_24);
  assign _zz__zz_core_negDone_3_16 = {1'd0, _zz__zz_core_negDone_3_17};
  assign _zz__zz_core_negDone_3_19 = (_zz__zz_core_negDone_3_20 + _zz__zz_core_negDone_3_22);
  assign _zz__zz_core_negDone_3_18 = {1'd0, _zz__zz_core_negDone_3_19};
  assign _zz__zz_core_negDone_3_21 = core_preW[67];
  assign _zz__zz_core_negDone_3_20 = {1'd0, _zz__zz_core_negDone_3_21};
  assign _zz__zz_core_negDone_3_23 = core_preW[83];
  assign _zz__zz_core_negDone_3_22 = {1'd0, _zz__zz_core_negDone_3_23};
  assign _zz__zz_core_negDone_3_25 = (_zz__zz_core_negDone_3_26 + _zz__zz_core_negDone_3_28);
  assign _zz__zz_core_negDone_3_24 = {1'd0, _zz__zz_core_negDone_3_25};
  assign _zz__zz_core_negDone_3_27 = core_preW[99];
  assign _zz__zz_core_negDone_3_26 = {1'd0, _zz__zz_core_negDone_3_27};
  assign _zz__zz_core_negDone_3_29 = core_preW[115];
  assign _zz__zz_core_negDone_3_28 = {1'd0, _zz__zz_core_negDone_3_29};
  assign _zz__zz_core_negDone_3_31 = (_zz__zz_core_negDone_3_32 + _zz__zz_core_negDone_3_46);
  assign _zz__zz_core_negDone_3_30 = {1'd0, _zz__zz_core_negDone_3_31};
  assign _zz__zz_core_negDone_3_33 = (_zz__zz_core_negDone_3_34 + _zz__zz_core_negDone_3_40);
  assign _zz__zz_core_negDone_3_32 = {1'd0, _zz__zz_core_negDone_3_33};
  assign _zz__zz_core_negDone_3_35 = (_zz__zz_core_negDone_3_36 + _zz__zz_core_negDone_3_38);
  assign _zz__zz_core_negDone_3_34 = {1'd0, _zz__zz_core_negDone_3_35};
  assign _zz__zz_core_negDone_3_37 = core_preW[131];
  assign _zz__zz_core_negDone_3_36 = {1'd0, _zz__zz_core_negDone_3_37};
  assign _zz__zz_core_negDone_3_39 = core_preW[147];
  assign _zz__zz_core_negDone_3_38 = {1'd0, _zz__zz_core_negDone_3_39};
  assign _zz__zz_core_negDone_3_41 = (_zz__zz_core_negDone_3_42 + _zz__zz_core_negDone_3_44);
  assign _zz__zz_core_negDone_3_40 = {1'd0, _zz__zz_core_negDone_3_41};
  assign _zz__zz_core_negDone_3_43 = core_preW[163];
  assign _zz__zz_core_negDone_3_42 = {1'd0, _zz__zz_core_negDone_3_43};
  assign _zz__zz_core_negDone_3_45 = core_preW[179];
  assign _zz__zz_core_negDone_3_44 = {1'd0, _zz__zz_core_negDone_3_45};
  assign _zz__zz_core_negDone_3_47 = (_zz__zz_core_negDone_3_48 + _zz__zz_core_negDone_3_54);
  assign _zz__zz_core_negDone_3_46 = {1'd0, _zz__zz_core_negDone_3_47};
  assign _zz__zz_core_negDone_3_49 = (_zz__zz_core_negDone_3_50 + _zz__zz_core_negDone_3_52);
  assign _zz__zz_core_negDone_3_48 = {1'd0, _zz__zz_core_negDone_3_49};
  assign _zz__zz_core_negDone_3_51 = core_preW[195];
  assign _zz__zz_core_negDone_3_50 = {1'd0, _zz__zz_core_negDone_3_51};
  assign _zz__zz_core_negDone_3_53 = core_preW[211];
  assign _zz__zz_core_negDone_3_52 = {1'd0, _zz__zz_core_negDone_3_53};
  assign _zz__zz_core_negDone_3_55 = (_zz__zz_core_negDone_3_56 + _zz__zz_core_negDone_3_58);
  assign _zz__zz_core_negDone_3_54 = {1'd0, _zz__zz_core_negDone_3_55};
  assign _zz__zz_core_negDone_3_57 = core_preW[227];
  assign _zz__zz_core_negDone_3_56 = {1'd0, _zz__zz_core_negDone_3_57};
  assign _zz__zz_core_negDone_3_59 = core_preW[243];
  assign _zz__zz_core_negDone_3_58 = {1'd0, _zz__zz_core_negDone_3_59};
  assign _zz__zz_core_negDone_3_2_1 = {3'd0, _zz_core_negDone_3};
  assign _zz__zz_core_negDone_3_2_2 = (_zz__zz_core_negDone_3_2_3 + _zz__zz_core_negDone_3_2_4);
  assign _zz__zz_core_negDone_3_2_3 = {1'd0, _zz_core_negDone_3_1};
  assign _zz__zz_core_negDone_3_2_4 = {3'd0, _zz_core_negDone_3};
  assign _zz__zz_core_negDone_4_1 = (_zz__zz_core_negDone_4_2 + _zz__zz_core_negDone_4_16);
  assign _zz__zz_core_negDone_4 = {1'd0, _zz__zz_core_negDone_4_1};
  assign _zz__zz_core_negDone_4_3 = (_zz__zz_core_negDone_4_4 + _zz__zz_core_negDone_4_10);
  assign _zz__zz_core_negDone_4_2 = {1'd0, _zz__zz_core_negDone_4_3};
  assign _zz__zz_core_negDone_4_5 = (_zz__zz_core_negDone_4_6 + _zz__zz_core_negDone_4_8);
  assign _zz__zz_core_negDone_4_4 = {1'd0, _zz__zz_core_negDone_4_5};
  assign _zz__zz_core_negDone_4_7 = core_preW[4];
  assign _zz__zz_core_negDone_4_6 = {1'd0, _zz__zz_core_negDone_4_7};
  assign _zz__zz_core_negDone_4_9 = core_preW[20];
  assign _zz__zz_core_negDone_4_8 = {1'd0, _zz__zz_core_negDone_4_9};
  assign _zz__zz_core_negDone_4_11 = (_zz__zz_core_negDone_4_12 + _zz__zz_core_negDone_4_14);
  assign _zz__zz_core_negDone_4_10 = {1'd0, _zz__zz_core_negDone_4_11};
  assign _zz__zz_core_negDone_4_13 = core_preW[36];
  assign _zz__zz_core_negDone_4_12 = {1'd0, _zz__zz_core_negDone_4_13};
  assign _zz__zz_core_negDone_4_15 = core_preW[52];
  assign _zz__zz_core_negDone_4_14 = {1'd0, _zz__zz_core_negDone_4_15};
  assign _zz__zz_core_negDone_4_17 = (_zz__zz_core_negDone_4_18 + _zz__zz_core_negDone_4_24);
  assign _zz__zz_core_negDone_4_16 = {1'd0, _zz__zz_core_negDone_4_17};
  assign _zz__zz_core_negDone_4_19 = (_zz__zz_core_negDone_4_20 + _zz__zz_core_negDone_4_22);
  assign _zz__zz_core_negDone_4_18 = {1'd0, _zz__zz_core_negDone_4_19};
  assign _zz__zz_core_negDone_4_21 = core_preW[68];
  assign _zz__zz_core_negDone_4_20 = {1'd0, _zz__zz_core_negDone_4_21};
  assign _zz__zz_core_negDone_4_23 = core_preW[84];
  assign _zz__zz_core_negDone_4_22 = {1'd0, _zz__zz_core_negDone_4_23};
  assign _zz__zz_core_negDone_4_25 = (_zz__zz_core_negDone_4_26 + _zz__zz_core_negDone_4_28);
  assign _zz__zz_core_negDone_4_24 = {1'd0, _zz__zz_core_negDone_4_25};
  assign _zz__zz_core_negDone_4_27 = core_preW[100];
  assign _zz__zz_core_negDone_4_26 = {1'd0, _zz__zz_core_negDone_4_27};
  assign _zz__zz_core_negDone_4_29 = core_preW[116];
  assign _zz__zz_core_negDone_4_28 = {1'd0, _zz__zz_core_negDone_4_29};
  assign _zz__zz_core_negDone_4_31 = (_zz__zz_core_negDone_4_32 + _zz__zz_core_negDone_4_46);
  assign _zz__zz_core_negDone_4_30 = {1'd0, _zz__zz_core_negDone_4_31};
  assign _zz__zz_core_negDone_4_33 = (_zz__zz_core_negDone_4_34 + _zz__zz_core_negDone_4_40);
  assign _zz__zz_core_negDone_4_32 = {1'd0, _zz__zz_core_negDone_4_33};
  assign _zz__zz_core_negDone_4_35 = (_zz__zz_core_negDone_4_36 + _zz__zz_core_negDone_4_38);
  assign _zz__zz_core_negDone_4_34 = {1'd0, _zz__zz_core_negDone_4_35};
  assign _zz__zz_core_negDone_4_37 = core_preW[132];
  assign _zz__zz_core_negDone_4_36 = {1'd0, _zz__zz_core_negDone_4_37};
  assign _zz__zz_core_negDone_4_39 = core_preW[148];
  assign _zz__zz_core_negDone_4_38 = {1'd0, _zz__zz_core_negDone_4_39};
  assign _zz__zz_core_negDone_4_41 = (_zz__zz_core_negDone_4_42 + _zz__zz_core_negDone_4_44);
  assign _zz__zz_core_negDone_4_40 = {1'd0, _zz__zz_core_negDone_4_41};
  assign _zz__zz_core_negDone_4_43 = core_preW[164];
  assign _zz__zz_core_negDone_4_42 = {1'd0, _zz__zz_core_negDone_4_43};
  assign _zz__zz_core_negDone_4_45 = core_preW[180];
  assign _zz__zz_core_negDone_4_44 = {1'd0, _zz__zz_core_negDone_4_45};
  assign _zz__zz_core_negDone_4_47 = (_zz__zz_core_negDone_4_48 + _zz__zz_core_negDone_4_54);
  assign _zz__zz_core_negDone_4_46 = {1'd0, _zz__zz_core_negDone_4_47};
  assign _zz__zz_core_negDone_4_49 = (_zz__zz_core_negDone_4_50 + _zz__zz_core_negDone_4_52);
  assign _zz__zz_core_negDone_4_48 = {1'd0, _zz__zz_core_negDone_4_49};
  assign _zz__zz_core_negDone_4_51 = core_preW[196];
  assign _zz__zz_core_negDone_4_50 = {1'd0, _zz__zz_core_negDone_4_51};
  assign _zz__zz_core_negDone_4_53 = core_preW[212];
  assign _zz__zz_core_negDone_4_52 = {1'd0, _zz__zz_core_negDone_4_53};
  assign _zz__zz_core_negDone_4_55 = (_zz__zz_core_negDone_4_56 + _zz__zz_core_negDone_4_58);
  assign _zz__zz_core_negDone_4_54 = {1'd0, _zz__zz_core_negDone_4_55};
  assign _zz__zz_core_negDone_4_57 = core_preW[228];
  assign _zz__zz_core_negDone_4_56 = {1'd0, _zz__zz_core_negDone_4_57};
  assign _zz__zz_core_negDone_4_59 = core_preW[244];
  assign _zz__zz_core_negDone_4_58 = {1'd0, _zz__zz_core_negDone_4_59};
  assign _zz__zz_core_negDone_4_2_1 = {3'd0, _zz_core_negDone_4};
  assign _zz__zz_core_negDone_4_2_2 = (_zz__zz_core_negDone_4_2_3 + _zz__zz_core_negDone_4_2_4);
  assign _zz__zz_core_negDone_4_2_3 = {1'd0, _zz_core_negDone_4_1};
  assign _zz__zz_core_negDone_4_2_4 = {3'd0, _zz_core_negDone_4};
  assign _zz__zz_core_negDone_5_1 = (_zz__zz_core_negDone_5_2 + _zz__zz_core_negDone_5_16);
  assign _zz__zz_core_negDone_5 = {1'd0, _zz__zz_core_negDone_5_1};
  assign _zz__zz_core_negDone_5_3 = (_zz__zz_core_negDone_5_4 + _zz__zz_core_negDone_5_10);
  assign _zz__zz_core_negDone_5_2 = {1'd0, _zz__zz_core_negDone_5_3};
  assign _zz__zz_core_negDone_5_5 = (_zz__zz_core_negDone_5_6 + _zz__zz_core_negDone_5_8);
  assign _zz__zz_core_negDone_5_4 = {1'd0, _zz__zz_core_negDone_5_5};
  assign _zz__zz_core_negDone_5_7 = core_preW[5];
  assign _zz__zz_core_negDone_5_6 = {1'd0, _zz__zz_core_negDone_5_7};
  assign _zz__zz_core_negDone_5_9 = core_preW[21];
  assign _zz__zz_core_negDone_5_8 = {1'd0, _zz__zz_core_negDone_5_9};
  assign _zz__zz_core_negDone_5_11 = (_zz__zz_core_negDone_5_12 + _zz__zz_core_negDone_5_14);
  assign _zz__zz_core_negDone_5_10 = {1'd0, _zz__zz_core_negDone_5_11};
  assign _zz__zz_core_negDone_5_13 = core_preW[37];
  assign _zz__zz_core_negDone_5_12 = {1'd0, _zz__zz_core_negDone_5_13};
  assign _zz__zz_core_negDone_5_15 = core_preW[53];
  assign _zz__zz_core_negDone_5_14 = {1'd0, _zz__zz_core_negDone_5_15};
  assign _zz__zz_core_negDone_5_17 = (_zz__zz_core_negDone_5_18 + _zz__zz_core_negDone_5_24);
  assign _zz__zz_core_negDone_5_16 = {1'd0, _zz__zz_core_negDone_5_17};
  assign _zz__zz_core_negDone_5_19 = (_zz__zz_core_negDone_5_20 + _zz__zz_core_negDone_5_22);
  assign _zz__zz_core_negDone_5_18 = {1'd0, _zz__zz_core_negDone_5_19};
  assign _zz__zz_core_negDone_5_21 = core_preW[69];
  assign _zz__zz_core_negDone_5_20 = {1'd0, _zz__zz_core_negDone_5_21};
  assign _zz__zz_core_negDone_5_23 = core_preW[85];
  assign _zz__zz_core_negDone_5_22 = {1'd0, _zz__zz_core_negDone_5_23};
  assign _zz__zz_core_negDone_5_25 = (_zz__zz_core_negDone_5_26 + _zz__zz_core_negDone_5_28);
  assign _zz__zz_core_negDone_5_24 = {1'd0, _zz__zz_core_negDone_5_25};
  assign _zz__zz_core_negDone_5_27 = core_preW[101];
  assign _zz__zz_core_negDone_5_26 = {1'd0, _zz__zz_core_negDone_5_27};
  assign _zz__zz_core_negDone_5_29 = core_preW[117];
  assign _zz__zz_core_negDone_5_28 = {1'd0, _zz__zz_core_negDone_5_29};
  assign _zz__zz_core_negDone_5_31 = (_zz__zz_core_negDone_5_32 + _zz__zz_core_negDone_5_46);
  assign _zz__zz_core_negDone_5_30 = {1'd0, _zz__zz_core_negDone_5_31};
  assign _zz__zz_core_negDone_5_33 = (_zz__zz_core_negDone_5_34 + _zz__zz_core_negDone_5_40);
  assign _zz__zz_core_negDone_5_32 = {1'd0, _zz__zz_core_negDone_5_33};
  assign _zz__zz_core_negDone_5_35 = (_zz__zz_core_negDone_5_36 + _zz__zz_core_negDone_5_38);
  assign _zz__zz_core_negDone_5_34 = {1'd0, _zz__zz_core_negDone_5_35};
  assign _zz__zz_core_negDone_5_37 = core_preW[133];
  assign _zz__zz_core_negDone_5_36 = {1'd0, _zz__zz_core_negDone_5_37};
  assign _zz__zz_core_negDone_5_39 = core_preW[149];
  assign _zz__zz_core_negDone_5_38 = {1'd0, _zz__zz_core_negDone_5_39};
  assign _zz__zz_core_negDone_5_41 = (_zz__zz_core_negDone_5_42 + _zz__zz_core_negDone_5_44);
  assign _zz__zz_core_negDone_5_40 = {1'd0, _zz__zz_core_negDone_5_41};
  assign _zz__zz_core_negDone_5_43 = core_preW[165];
  assign _zz__zz_core_negDone_5_42 = {1'd0, _zz__zz_core_negDone_5_43};
  assign _zz__zz_core_negDone_5_45 = core_preW[181];
  assign _zz__zz_core_negDone_5_44 = {1'd0, _zz__zz_core_negDone_5_45};
  assign _zz__zz_core_negDone_5_47 = (_zz__zz_core_negDone_5_48 + _zz__zz_core_negDone_5_54);
  assign _zz__zz_core_negDone_5_46 = {1'd0, _zz__zz_core_negDone_5_47};
  assign _zz__zz_core_negDone_5_49 = (_zz__zz_core_negDone_5_50 + _zz__zz_core_negDone_5_52);
  assign _zz__zz_core_negDone_5_48 = {1'd0, _zz__zz_core_negDone_5_49};
  assign _zz__zz_core_negDone_5_51 = core_preW[197];
  assign _zz__zz_core_negDone_5_50 = {1'd0, _zz__zz_core_negDone_5_51};
  assign _zz__zz_core_negDone_5_53 = core_preW[213];
  assign _zz__zz_core_negDone_5_52 = {1'd0, _zz__zz_core_negDone_5_53};
  assign _zz__zz_core_negDone_5_55 = (_zz__zz_core_negDone_5_56 + _zz__zz_core_negDone_5_58);
  assign _zz__zz_core_negDone_5_54 = {1'd0, _zz__zz_core_negDone_5_55};
  assign _zz__zz_core_negDone_5_57 = core_preW[229];
  assign _zz__zz_core_negDone_5_56 = {1'd0, _zz__zz_core_negDone_5_57};
  assign _zz__zz_core_negDone_5_59 = core_preW[245];
  assign _zz__zz_core_negDone_5_58 = {1'd0, _zz__zz_core_negDone_5_59};
  assign _zz__zz_core_negDone_5_2_1 = {3'd0, _zz_core_negDone_5};
  assign _zz__zz_core_negDone_5_2_2 = (_zz__zz_core_negDone_5_2_3 + _zz__zz_core_negDone_5_2_4);
  assign _zz__zz_core_negDone_5_2_3 = {1'd0, _zz_core_negDone_5_1};
  assign _zz__zz_core_negDone_5_2_4 = {3'd0, _zz_core_negDone_5};
  assign _zz__zz_core_negDone_6_1 = (_zz__zz_core_negDone_6_2 + _zz__zz_core_negDone_6_16);
  assign _zz__zz_core_negDone_6 = {1'd0, _zz__zz_core_negDone_6_1};
  assign _zz__zz_core_negDone_6_3 = (_zz__zz_core_negDone_6_4 + _zz__zz_core_negDone_6_10);
  assign _zz__zz_core_negDone_6_2 = {1'd0, _zz__zz_core_negDone_6_3};
  assign _zz__zz_core_negDone_6_5 = (_zz__zz_core_negDone_6_6 + _zz__zz_core_negDone_6_8);
  assign _zz__zz_core_negDone_6_4 = {1'd0, _zz__zz_core_negDone_6_5};
  assign _zz__zz_core_negDone_6_7 = core_preW[6];
  assign _zz__zz_core_negDone_6_6 = {1'd0, _zz__zz_core_negDone_6_7};
  assign _zz__zz_core_negDone_6_9 = core_preW[22];
  assign _zz__zz_core_negDone_6_8 = {1'd0, _zz__zz_core_negDone_6_9};
  assign _zz__zz_core_negDone_6_11 = (_zz__zz_core_negDone_6_12 + _zz__zz_core_negDone_6_14);
  assign _zz__zz_core_negDone_6_10 = {1'd0, _zz__zz_core_negDone_6_11};
  assign _zz__zz_core_negDone_6_13 = core_preW[38];
  assign _zz__zz_core_negDone_6_12 = {1'd0, _zz__zz_core_negDone_6_13};
  assign _zz__zz_core_negDone_6_15 = core_preW[54];
  assign _zz__zz_core_negDone_6_14 = {1'd0, _zz__zz_core_negDone_6_15};
  assign _zz__zz_core_negDone_6_17 = (_zz__zz_core_negDone_6_18 + _zz__zz_core_negDone_6_24);
  assign _zz__zz_core_negDone_6_16 = {1'd0, _zz__zz_core_negDone_6_17};
  assign _zz__zz_core_negDone_6_19 = (_zz__zz_core_negDone_6_20 + _zz__zz_core_negDone_6_22);
  assign _zz__zz_core_negDone_6_18 = {1'd0, _zz__zz_core_negDone_6_19};
  assign _zz__zz_core_negDone_6_21 = core_preW[70];
  assign _zz__zz_core_negDone_6_20 = {1'd0, _zz__zz_core_negDone_6_21};
  assign _zz__zz_core_negDone_6_23 = core_preW[86];
  assign _zz__zz_core_negDone_6_22 = {1'd0, _zz__zz_core_negDone_6_23};
  assign _zz__zz_core_negDone_6_25 = (_zz__zz_core_negDone_6_26 + _zz__zz_core_negDone_6_28);
  assign _zz__zz_core_negDone_6_24 = {1'd0, _zz__zz_core_negDone_6_25};
  assign _zz__zz_core_negDone_6_27 = core_preW[102];
  assign _zz__zz_core_negDone_6_26 = {1'd0, _zz__zz_core_negDone_6_27};
  assign _zz__zz_core_negDone_6_29 = core_preW[118];
  assign _zz__zz_core_negDone_6_28 = {1'd0, _zz__zz_core_negDone_6_29};
  assign _zz__zz_core_negDone_6_31 = (_zz__zz_core_negDone_6_32 + _zz__zz_core_negDone_6_46);
  assign _zz__zz_core_negDone_6_30 = {1'd0, _zz__zz_core_negDone_6_31};
  assign _zz__zz_core_negDone_6_33 = (_zz__zz_core_negDone_6_34 + _zz__zz_core_negDone_6_40);
  assign _zz__zz_core_negDone_6_32 = {1'd0, _zz__zz_core_negDone_6_33};
  assign _zz__zz_core_negDone_6_35 = (_zz__zz_core_negDone_6_36 + _zz__zz_core_negDone_6_38);
  assign _zz__zz_core_negDone_6_34 = {1'd0, _zz__zz_core_negDone_6_35};
  assign _zz__zz_core_negDone_6_37 = core_preW[134];
  assign _zz__zz_core_negDone_6_36 = {1'd0, _zz__zz_core_negDone_6_37};
  assign _zz__zz_core_negDone_6_39 = core_preW[150];
  assign _zz__zz_core_negDone_6_38 = {1'd0, _zz__zz_core_negDone_6_39};
  assign _zz__zz_core_negDone_6_41 = (_zz__zz_core_negDone_6_42 + _zz__zz_core_negDone_6_44);
  assign _zz__zz_core_negDone_6_40 = {1'd0, _zz__zz_core_negDone_6_41};
  assign _zz__zz_core_negDone_6_43 = core_preW[166];
  assign _zz__zz_core_negDone_6_42 = {1'd0, _zz__zz_core_negDone_6_43};
  assign _zz__zz_core_negDone_6_45 = core_preW[182];
  assign _zz__zz_core_negDone_6_44 = {1'd0, _zz__zz_core_negDone_6_45};
  assign _zz__zz_core_negDone_6_47 = (_zz__zz_core_negDone_6_48 + _zz__zz_core_negDone_6_54);
  assign _zz__zz_core_negDone_6_46 = {1'd0, _zz__zz_core_negDone_6_47};
  assign _zz__zz_core_negDone_6_49 = (_zz__zz_core_negDone_6_50 + _zz__zz_core_negDone_6_52);
  assign _zz__zz_core_negDone_6_48 = {1'd0, _zz__zz_core_negDone_6_49};
  assign _zz__zz_core_negDone_6_51 = core_preW[198];
  assign _zz__zz_core_negDone_6_50 = {1'd0, _zz__zz_core_negDone_6_51};
  assign _zz__zz_core_negDone_6_53 = core_preW[214];
  assign _zz__zz_core_negDone_6_52 = {1'd0, _zz__zz_core_negDone_6_53};
  assign _zz__zz_core_negDone_6_55 = (_zz__zz_core_negDone_6_56 + _zz__zz_core_negDone_6_58);
  assign _zz__zz_core_negDone_6_54 = {1'd0, _zz__zz_core_negDone_6_55};
  assign _zz__zz_core_negDone_6_57 = core_preW[230];
  assign _zz__zz_core_negDone_6_56 = {1'd0, _zz__zz_core_negDone_6_57};
  assign _zz__zz_core_negDone_6_59 = core_preW[246];
  assign _zz__zz_core_negDone_6_58 = {1'd0, _zz__zz_core_negDone_6_59};
  assign _zz__zz_core_negDone_6_2_1 = {3'd0, _zz_core_negDone_6};
  assign _zz__zz_core_negDone_6_2_2 = (_zz__zz_core_negDone_6_2_3 + _zz__zz_core_negDone_6_2_4);
  assign _zz__zz_core_negDone_6_2_3 = {1'd0, _zz_core_negDone_6_1};
  assign _zz__zz_core_negDone_6_2_4 = {3'd0, _zz_core_negDone_6};
  assign _zz__zz_core_negDone_7_1 = (_zz__zz_core_negDone_7_2 + _zz__zz_core_negDone_7_16);
  assign _zz__zz_core_negDone_7 = {1'd0, _zz__zz_core_negDone_7_1};
  assign _zz__zz_core_negDone_7_3 = (_zz__zz_core_negDone_7_4 + _zz__zz_core_negDone_7_10);
  assign _zz__zz_core_negDone_7_2 = {1'd0, _zz__zz_core_negDone_7_3};
  assign _zz__zz_core_negDone_7_5 = (_zz__zz_core_negDone_7_6 + _zz__zz_core_negDone_7_8);
  assign _zz__zz_core_negDone_7_4 = {1'd0, _zz__zz_core_negDone_7_5};
  assign _zz__zz_core_negDone_7_7 = core_preW[7];
  assign _zz__zz_core_negDone_7_6 = {1'd0, _zz__zz_core_negDone_7_7};
  assign _zz__zz_core_negDone_7_9 = core_preW[23];
  assign _zz__zz_core_negDone_7_8 = {1'd0, _zz__zz_core_negDone_7_9};
  assign _zz__zz_core_negDone_7_11 = (_zz__zz_core_negDone_7_12 + _zz__zz_core_negDone_7_14);
  assign _zz__zz_core_negDone_7_10 = {1'd0, _zz__zz_core_negDone_7_11};
  assign _zz__zz_core_negDone_7_13 = core_preW[39];
  assign _zz__zz_core_negDone_7_12 = {1'd0, _zz__zz_core_negDone_7_13};
  assign _zz__zz_core_negDone_7_15 = core_preW[55];
  assign _zz__zz_core_negDone_7_14 = {1'd0, _zz__zz_core_negDone_7_15};
  assign _zz__zz_core_negDone_7_17 = (_zz__zz_core_negDone_7_18 + _zz__zz_core_negDone_7_24);
  assign _zz__zz_core_negDone_7_16 = {1'd0, _zz__zz_core_negDone_7_17};
  assign _zz__zz_core_negDone_7_19 = (_zz__zz_core_negDone_7_20 + _zz__zz_core_negDone_7_22);
  assign _zz__zz_core_negDone_7_18 = {1'd0, _zz__zz_core_negDone_7_19};
  assign _zz__zz_core_negDone_7_21 = core_preW[71];
  assign _zz__zz_core_negDone_7_20 = {1'd0, _zz__zz_core_negDone_7_21};
  assign _zz__zz_core_negDone_7_23 = core_preW[87];
  assign _zz__zz_core_negDone_7_22 = {1'd0, _zz__zz_core_negDone_7_23};
  assign _zz__zz_core_negDone_7_25 = (_zz__zz_core_negDone_7_26 + _zz__zz_core_negDone_7_28);
  assign _zz__zz_core_negDone_7_24 = {1'd0, _zz__zz_core_negDone_7_25};
  assign _zz__zz_core_negDone_7_27 = core_preW[103];
  assign _zz__zz_core_negDone_7_26 = {1'd0, _zz__zz_core_negDone_7_27};
  assign _zz__zz_core_negDone_7_29 = core_preW[119];
  assign _zz__zz_core_negDone_7_28 = {1'd0, _zz__zz_core_negDone_7_29};
  assign _zz__zz_core_negDone_7_31 = (_zz__zz_core_negDone_7_32 + _zz__zz_core_negDone_7_46);
  assign _zz__zz_core_negDone_7_30 = {1'd0, _zz__zz_core_negDone_7_31};
  assign _zz__zz_core_negDone_7_33 = (_zz__zz_core_negDone_7_34 + _zz__zz_core_negDone_7_40);
  assign _zz__zz_core_negDone_7_32 = {1'd0, _zz__zz_core_negDone_7_33};
  assign _zz__zz_core_negDone_7_35 = (_zz__zz_core_negDone_7_36 + _zz__zz_core_negDone_7_38);
  assign _zz__zz_core_negDone_7_34 = {1'd0, _zz__zz_core_negDone_7_35};
  assign _zz__zz_core_negDone_7_37 = core_preW[135];
  assign _zz__zz_core_negDone_7_36 = {1'd0, _zz__zz_core_negDone_7_37};
  assign _zz__zz_core_negDone_7_39 = core_preW[151];
  assign _zz__zz_core_negDone_7_38 = {1'd0, _zz__zz_core_negDone_7_39};
  assign _zz__zz_core_negDone_7_41 = (_zz__zz_core_negDone_7_42 + _zz__zz_core_negDone_7_44);
  assign _zz__zz_core_negDone_7_40 = {1'd0, _zz__zz_core_negDone_7_41};
  assign _zz__zz_core_negDone_7_43 = core_preW[167];
  assign _zz__zz_core_negDone_7_42 = {1'd0, _zz__zz_core_negDone_7_43};
  assign _zz__zz_core_negDone_7_45 = core_preW[183];
  assign _zz__zz_core_negDone_7_44 = {1'd0, _zz__zz_core_negDone_7_45};
  assign _zz__zz_core_negDone_7_47 = (_zz__zz_core_negDone_7_48 + _zz__zz_core_negDone_7_54);
  assign _zz__zz_core_negDone_7_46 = {1'd0, _zz__zz_core_negDone_7_47};
  assign _zz__zz_core_negDone_7_49 = (_zz__zz_core_negDone_7_50 + _zz__zz_core_negDone_7_52);
  assign _zz__zz_core_negDone_7_48 = {1'd0, _zz__zz_core_negDone_7_49};
  assign _zz__zz_core_negDone_7_51 = core_preW[199];
  assign _zz__zz_core_negDone_7_50 = {1'd0, _zz__zz_core_negDone_7_51};
  assign _zz__zz_core_negDone_7_53 = core_preW[215];
  assign _zz__zz_core_negDone_7_52 = {1'd0, _zz__zz_core_negDone_7_53};
  assign _zz__zz_core_negDone_7_55 = (_zz__zz_core_negDone_7_56 + _zz__zz_core_negDone_7_58);
  assign _zz__zz_core_negDone_7_54 = {1'd0, _zz__zz_core_negDone_7_55};
  assign _zz__zz_core_negDone_7_57 = core_preW[231];
  assign _zz__zz_core_negDone_7_56 = {1'd0, _zz__zz_core_negDone_7_57};
  assign _zz__zz_core_negDone_7_59 = core_preW[247];
  assign _zz__zz_core_negDone_7_58 = {1'd0, _zz__zz_core_negDone_7_59};
  assign _zz__zz_core_negDone_7_2_1 = {3'd0, _zz_core_negDone_7};
  assign _zz__zz_core_negDone_7_2_2 = (_zz__zz_core_negDone_7_2_3 + _zz__zz_core_negDone_7_2_4);
  assign _zz__zz_core_negDone_7_2_3 = {1'd0, _zz_core_negDone_7_1};
  assign _zz__zz_core_negDone_7_2_4 = {3'd0, _zz_core_negDone_7};
  assign _zz_B_65 = _zz_B_1;
  assign _zz_B_64 = {{7{_zz_B_65[16]}}, _zz_B_65};
  assign _zz_A_65 = _zz_A_1;
  assign _zz_A_64 = {{7{_zz_A_65[16]}}, _zz_A_65};
  assign _zz_C_161 = _zz_C_4[33 : 17];
  assign _zz_C_160 = {{7{_zz_C_161[16]}}, _zz_C_161};
  assign _zz_C_163 = _zz_C_4[16 : 0];
  assign _zz_C_162 = {{7{_zz_C_163[16]}}, _zz_C_163};
  assign _zz_B_67 = _zz_B_3;
  assign _zz_B_66 = {{7{_zz_B_67[16]}}, _zz_B_67};
  assign _zz_A_67 = _zz_A_3;
  assign _zz_A_66 = {{7{_zz_A_67[16]}}, _zz_A_67};
  assign _zz_C_165 = _zz_C_9[33 : 17];
  assign _zz_C_164 = {{7{_zz_C_165[16]}}, _zz_C_165};
  assign _zz_C_167 = _zz_C_9[16 : 0];
  assign _zz_C_166 = {{7{_zz_C_167[16]}}, _zz_C_167};
  assign _zz_B_69 = _zz_B_5;
  assign _zz_B_68 = {{7{_zz_B_69[16]}}, _zz_B_69};
  assign _zz_A_69 = _zz_A_5;
  assign _zz_A_68 = {{7{_zz_A_69[16]}}, _zz_A_69};
  assign _zz_C_169 = _zz_C_14[33 : 17];
  assign _zz_C_168 = {{7{_zz_C_169[16]}}, _zz_C_169};
  assign _zz_C_171 = _zz_C_14[16 : 0];
  assign _zz_C_170 = {{7{_zz_C_171[16]}}, _zz_C_171};
  assign _zz_B_71 = _zz_B_7;
  assign _zz_B_70 = {{7{_zz_B_71[16]}}, _zz_B_71};
  assign _zz_A_71 = _zz_A_7;
  assign _zz_A_70 = {{7{_zz_A_71[16]}}, _zz_A_71};
  assign _zz_C_173 = _zz_C_19[33 : 17];
  assign _zz_C_172 = {{7{_zz_C_173[16]}}, _zz_C_173};
  assign _zz_C_175 = _zz_C_19[16 : 0];
  assign _zz_C_174 = {{7{_zz_C_175[16]}}, _zz_C_175};
  assign _zz_B_73 = _zz_B_9;
  assign _zz_B_72 = {{7{_zz_B_73[16]}}, _zz_B_73};
  assign _zz_A_73 = _zz_A_9;
  assign _zz_A_72 = {{7{_zz_A_73[16]}}, _zz_A_73};
  assign _zz_C_177 = _zz_C_24[33 : 17];
  assign _zz_C_176 = {{7{_zz_C_177[16]}}, _zz_C_177};
  assign _zz_C_179 = _zz_C_24[16 : 0];
  assign _zz_C_178 = {{7{_zz_C_179[16]}}, _zz_C_179};
  assign _zz_B_75 = _zz_B_11;
  assign _zz_B_74 = {{7{_zz_B_75[16]}}, _zz_B_75};
  assign _zz_A_75 = _zz_A_11;
  assign _zz_A_74 = {{7{_zz_A_75[16]}}, _zz_A_75};
  assign _zz_C_181 = _zz_C_29[33 : 17];
  assign _zz_C_180 = {{7{_zz_C_181[16]}}, _zz_C_181};
  assign _zz_C_183 = _zz_C_29[16 : 0];
  assign _zz_C_182 = {{7{_zz_C_183[16]}}, _zz_C_183};
  assign _zz_B_77 = _zz_B_13;
  assign _zz_B_76 = {{7{_zz_B_77[16]}}, _zz_B_77};
  assign _zz_A_77 = _zz_A_13;
  assign _zz_A_76 = {{7{_zz_A_77[16]}}, _zz_A_77};
  assign _zz_C_185 = _zz_C_34[33 : 17];
  assign _zz_C_184 = {{7{_zz_C_185[16]}}, _zz_C_185};
  assign _zz_C_187 = _zz_C_34[16 : 0];
  assign _zz_C_186 = {{7{_zz_C_187[16]}}, _zz_C_187};
  assign _zz_B_79 = _zz_B_15;
  assign _zz_B_78 = {{7{_zz_B_79[16]}}, _zz_B_79};
  assign _zz_A_79 = _zz_A_15;
  assign _zz_A_78 = {{7{_zz_A_79[16]}}, _zz_A_79};
  assign _zz_C_189 = _zz_C_39[33 : 17];
  assign _zz_C_188 = {{7{_zz_C_189[16]}}, _zz_C_189};
  assign _zz_C_191 = _zz_C_39[16 : 0];
  assign _zz_C_190 = {{7{_zz_C_191[16]}}, _zz_C_191};
  assign _zz_B_81 = _zz_B_17;
  assign _zz_B_80 = {{7{_zz_B_81[16]}}, _zz_B_81};
  assign _zz_A_81 = _zz_A_17;
  assign _zz_A_80 = {{7{_zz_A_81[16]}}, _zz_A_81};
  assign _zz_C_193 = _zz_C_44[33 : 17];
  assign _zz_C_192 = {{7{_zz_C_193[16]}}, _zz_C_193};
  assign _zz_C_195 = _zz_C_44[16 : 0];
  assign _zz_C_194 = {{7{_zz_C_195[16]}}, _zz_C_195};
  assign _zz_B_83 = _zz_B_19;
  assign _zz_B_82 = {{7{_zz_B_83[16]}}, _zz_B_83};
  assign _zz_A_83 = _zz_A_19;
  assign _zz_A_82 = {{7{_zz_A_83[16]}}, _zz_A_83};
  assign _zz_C_197 = _zz_C_49[33 : 17];
  assign _zz_C_196 = {{7{_zz_C_197[16]}}, _zz_C_197};
  assign _zz_C_199 = _zz_C_49[16 : 0];
  assign _zz_C_198 = {{7{_zz_C_199[16]}}, _zz_C_199};
  assign _zz_B_85 = _zz_B_21;
  assign _zz_B_84 = {{7{_zz_B_85[16]}}, _zz_B_85};
  assign _zz_A_85 = _zz_A_21;
  assign _zz_A_84 = {{7{_zz_A_85[16]}}, _zz_A_85};
  assign _zz_C_201 = _zz_C_54[33 : 17];
  assign _zz_C_200 = {{7{_zz_C_201[16]}}, _zz_C_201};
  assign _zz_C_203 = _zz_C_54[16 : 0];
  assign _zz_C_202 = {{7{_zz_C_203[16]}}, _zz_C_203};
  assign _zz_B_87 = _zz_B_23;
  assign _zz_B_86 = {{7{_zz_B_87[16]}}, _zz_B_87};
  assign _zz_A_87 = _zz_A_23;
  assign _zz_A_86 = {{7{_zz_A_87[16]}}, _zz_A_87};
  assign _zz_C_205 = _zz_C_59[33 : 17];
  assign _zz_C_204 = {{7{_zz_C_205[16]}}, _zz_C_205};
  assign _zz_C_207 = _zz_C_59[16 : 0];
  assign _zz_C_206 = {{7{_zz_C_207[16]}}, _zz_C_207};
  assign _zz_B_89 = _zz_B_25;
  assign _zz_B_88 = {{7{_zz_B_89[16]}}, _zz_B_89};
  assign _zz_A_89 = _zz_A_25;
  assign _zz_A_88 = {{7{_zz_A_89[16]}}, _zz_A_89};
  assign _zz_C_209 = _zz_C_64[33 : 17];
  assign _zz_C_208 = {{7{_zz_C_209[16]}}, _zz_C_209};
  assign _zz_C_211 = _zz_C_64[16 : 0];
  assign _zz_C_210 = {{7{_zz_C_211[16]}}, _zz_C_211};
  assign _zz_B_91 = _zz_B_27;
  assign _zz_B_90 = {{7{_zz_B_91[16]}}, _zz_B_91};
  assign _zz_A_91 = _zz_A_27;
  assign _zz_A_90 = {{7{_zz_A_91[16]}}, _zz_A_91};
  assign _zz_C_213 = _zz_C_69[33 : 17];
  assign _zz_C_212 = {{7{_zz_C_213[16]}}, _zz_C_213};
  assign _zz_C_215 = _zz_C_69[16 : 0];
  assign _zz_C_214 = {{7{_zz_C_215[16]}}, _zz_C_215};
  assign _zz_B_93 = _zz_B_29;
  assign _zz_B_92 = {{7{_zz_B_93[16]}}, _zz_B_93};
  assign _zz_A_93 = _zz_A_29;
  assign _zz_A_92 = {{7{_zz_A_93[16]}}, _zz_A_93};
  assign _zz_C_217 = _zz_C_74[33 : 17];
  assign _zz_C_216 = {{7{_zz_C_217[16]}}, _zz_C_217};
  assign _zz_C_219 = _zz_C_74[16 : 0];
  assign _zz_C_218 = {{7{_zz_C_219[16]}}, _zz_C_219};
  assign _zz_B_95 = _zz_B_31;
  assign _zz_B_94 = {{7{_zz_B_95[16]}}, _zz_B_95};
  assign _zz_A_95 = _zz_A_31;
  assign _zz_A_94 = {{7{_zz_A_95[16]}}, _zz_A_95};
  assign _zz_C_221 = _zz_C_79[33 : 17];
  assign _zz_C_220 = {{7{_zz_C_221[16]}}, _zz_C_221};
  assign _zz_C_223 = _zz_C_79[16 : 0];
  assign _zz_C_222 = {{7{_zz_C_223[16]}}, _zz_C_223};
  assign _zz_B_97 = _zz_B_33;
  assign _zz_B_96 = {{7{_zz_B_97[16]}}, _zz_B_97};
  assign _zz_A_97 = _zz_A_33;
  assign _zz_A_96 = {{7{_zz_A_97[16]}}, _zz_A_97};
  assign _zz_C_225 = _zz_C_84[33 : 17];
  assign _zz_C_224 = {{7{_zz_C_225[16]}}, _zz_C_225};
  assign _zz_C_227 = _zz_C_84[16 : 0];
  assign _zz_C_226 = {{7{_zz_C_227[16]}}, _zz_C_227};
  assign _zz_B_99 = _zz_B_35;
  assign _zz_B_98 = {{7{_zz_B_99[16]}}, _zz_B_99};
  assign _zz_A_99 = _zz_A_35;
  assign _zz_A_98 = {{7{_zz_A_99[16]}}, _zz_A_99};
  assign _zz_C_229 = _zz_C_89[33 : 17];
  assign _zz_C_228 = {{7{_zz_C_229[16]}}, _zz_C_229};
  assign _zz_C_231 = _zz_C_89[16 : 0];
  assign _zz_C_230 = {{7{_zz_C_231[16]}}, _zz_C_231};
  assign _zz_B_101 = _zz_B_37;
  assign _zz_B_100 = {{7{_zz_B_101[16]}}, _zz_B_101};
  assign _zz_A_101 = _zz_A_37;
  assign _zz_A_100 = {{7{_zz_A_101[16]}}, _zz_A_101};
  assign _zz_C_233 = _zz_C_94[33 : 17];
  assign _zz_C_232 = {{7{_zz_C_233[16]}}, _zz_C_233};
  assign _zz_C_235 = _zz_C_94[16 : 0];
  assign _zz_C_234 = {{7{_zz_C_235[16]}}, _zz_C_235};
  assign _zz_B_103 = _zz_B_39;
  assign _zz_B_102 = {{7{_zz_B_103[16]}}, _zz_B_103};
  assign _zz_A_103 = _zz_A_39;
  assign _zz_A_102 = {{7{_zz_A_103[16]}}, _zz_A_103};
  assign _zz_C_237 = _zz_C_99[33 : 17];
  assign _zz_C_236 = {{7{_zz_C_237[16]}}, _zz_C_237};
  assign _zz_C_239 = _zz_C_99[16 : 0];
  assign _zz_C_238 = {{7{_zz_C_239[16]}}, _zz_C_239};
  assign _zz_B_105 = _zz_B_41;
  assign _zz_B_104 = {{7{_zz_B_105[16]}}, _zz_B_105};
  assign _zz_A_105 = _zz_A_41;
  assign _zz_A_104 = {{7{_zz_A_105[16]}}, _zz_A_105};
  assign _zz_C_241 = _zz_C_104[33 : 17];
  assign _zz_C_240 = {{7{_zz_C_241[16]}}, _zz_C_241};
  assign _zz_C_243 = _zz_C_104[16 : 0];
  assign _zz_C_242 = {{7{_zz_C_243[16]}}, _zz_C_243};
  assign _zz_B_107 = _zz_B_43;
  assign _zz_B_106 = {{7{_zz_B_107[16]}}, _zz_B_107};
  assign _zz_A_107 = _zz_A_43;
  assign _zz_A_106 = {{7{_zz_A_107[16]}}, _zz_A_107};
  assign _zz_C_245 = _zz_C_109[33 : 17];
  assign _zz_C_244 = {{7{_zz_C_245[16]}}, _zz_C_245};
  assign _zz_C_247 = _zz_C_109[16 : 0];
  assign _zz_C_246 = {{7{_zz_C_247[16]}}, _zz_C_247};
  assign _zz_B_109 = _zz_B_45;
  assign _zz_B_108 = {{7{_zz_B_109[16]}}, _zz_B_109};
  assign _zz_A_109 = _zz_A_45;
  assign _zz_A_108 = {{7{_zz_A_109[16]}}, _zz_A_109};
  assign _zz_C_249 = _zz_C_114[33 : 17];
  assign _zz_C_248 = {{7{_zz_C_249[16]}}, _zz_C_249};
  assign _zz_C_251 = _zz_C_114[16 : 0];
  assign _zz_C_250 = {{7{_zz_C_251[16]}}, _zz_C_251};
  assign _zz_B_111 = _zz_B_47;
  assign _zz_B_110 = {{7{_zz_B_111[16]}}, _zz_B_111};
  assign _zz_A_111 = _zz_A_47;
  assign _zz_A_110 = {{7{_zz_A_111[16]}}, _zz_A_111};
  assign _zz_C_253 = _zz_C_119[33 : 17];
  assign _zz_C_252 = {{7{_zz_C_253[16]}}, _zz_C_253};
  assign _zz_C_255 = _zz_C_119[16 : 0];
  assign _zz_C_254 = {{7{_zz_C_255[16]}}, _zz_C_255};
  assign _zz_B_113 = _zz_B_49;
  assign _zz_B_112 = {{7{_zz_B_113[16]}}, _zz_B_113};
  assign _zz_A_113 = _zz_A_49;
  assign _zz_A_112 = {{7{_zz_A_113[16]}}, _zz_A_113};
  assign _zz_C_257 = _zz_C_124[33 : 17];
  assign _zz_C_256 = {{7{_zz_C_257[16]}}, _zz_C_257};
  assign _zz_C_259 = _zz_C_124[16 : 0];
  assign _zz_C_258 = {{7{_zz_C_259[16]}}, _zz_C_259};
  assign _zz_B_115 = _zz_B_51;
  assign _zz_B_114 = {{7{_zz_B_115[16]}}, _zz_B_115};
  assign _zz_A_115 = _zz_A_51;
  assign _zz_A_114 = {{7{_zz_A_115[16]}}, _zz_A_115};
  assign _zz_C_261 = _zz_C_129[33 : 17];
  assign _zz_C_260 = {{7{_zz_C_261[16]}}, _zz_C_261};
  assign _zz_C_263 = _zz_C_129[16 : 0];
  assign _zz_C_262 = {{7{_zz_C_263[16]}}, _zz_C_263};
  assign _zz_B_117 = _zz_B_53;
  assign _zz_B_116 = {{7{_zz_B_117[16]}}, _zz_B_117};
  assign _zz_A_117 = _zz_A_53;
  assign _zz_A_116 = {{7{_zz_A_117[16]}}, _zz_A_117};
  assign _zz_C_265 = _zz_C_134[33 : 17];
  assign _zz_C_264 = {{7{_zz_C_265[16]}}, _zz_C_265};
  assign _zz_C_267 = _zz_C_134[16 : 0];
  assign _zz_C_266 = {{7{_zz_C_267[16]}}, _zz_C_267};
  assign _zz_B_119 = _zz_B_55;
  assign _zz_B_118 = {{7{_zz_B_119[16]}}, _zz_B_119};
  assign _zz_A_119 = _zz_A_55;
  assign _zz_A_118 = {{7{_zz_A_119[16]}}, _zz_A_119};
  assign _zz_C_269 = _zz_C_139[33 : 17];
  assign _zz_C_268 = {{7{_zz_C_269[16]}}, _zz_C_269};
  assign _zz_C_271 = _zz_C_139[16 : 0];
  assign _zz_C_270 = {{7{_zz_C_271[16]}}, _zz_C_271};
  assign _zz_B_121 = _zz_B_57;
  assign _zz_B_120 = {{7{_zz_B_121[16]}}, _zz_B_121};
  assign _zz_A_121 = _zz_A_57;
  assign _zz_A_120 = {{7{_zz_A_121[16]}}, _zz_A_121};
  assign _zz_C_273 = _zz_C_144[33 : 17];
  assign _zz_C_272 = {{7{_zz_C_273[16]}}, _zz_C_273};
  assign _zz_C_275 = _zz_C_144[16 : 0];
  assign _zz_C_274 = {{7{_zz_C_275[16]}}, _zz_C_275};
  assign _zz_B_123 = _zz_B_59;
  assign _zz_B_122 = {{7{_zz_B_123[16]}}, _zz_B_123};
  assign _zz_A_123 = _zz_A_59;
  assign _zz_A_122 = {{7{_zz_A_123[16]}}, _zz_A_123};
  assign _zz_C_277 = _zz_C_149[33 : 17];
  assign _zz_C_276 = {{7{_zz_C_277[16]}}, _zz_C_277};
  assign _zz_C_279 = _zz_C_149[16 : 0];
  assign _zz_C_278 = {{7{_zz_C_279[16]}}, _zz_C_279};
  assign _zz_B_125 = _zz_B_61;
  assign _zz_B_124 = {{7{_zz_B_125[16]}}, _zz_B_125};
  assign _zz_A_125 = _zz_A_61;
  assign _zz_A_124 = {{7{_zz_A_125[16]}}, _zz_A_125};
  assign _zz_C_281 = _zz_C_154[33 : 17];
  assign _zz_C_280 = {{7{_zz_C_281[16]}}, _zz_C_281};
  assign _zz_C_283 = _zz_C_154[16 : 0];
  assign _zz_C_282 = {{7{_zz_C_283[16]}}, _zz_C_283};
  assign _zz_B_127 = _zz_B_63;
  assign _zz_B_126 = {{7{_zz_B_127[16]}}, _zz_B_127};
  assign _zz_A_127 = _zz_A_63;
  assign _zz_A_126 = {{7{_zz_A_127[16]}}, _zz_A_127};
  assign _zz_C_285 = _zz_C_159[33 : 17];
  assign _zz_C_284 = {{7{_zz_C_285[16]}}, _zz_C_285};
  assign _zz_C_287 = _zz_C_159[16 : 0];
  assign _zz_C_286 = {{7{_zz_C_287[16]}}, _zz_C_287};
  assign _zz__zz_core_outData_0_1 = core_dsps_0_0_P[19 : 0];
  assign _zz__zz_core_outData_0 = {{1{_zz__zz_core_outData_0_1[19]}}, _zz__zz_core_outData_0_1};
  assign _zz__zz_core_outData_0_3 = core_dsps_0_1_P[19 : 0];
  assign _zz__zz_core_outData_0_2 = {{1{_zz__zz_core_outData_0_3[19]}}, _zz__zz_core_outData_0_3};
  assign _zz__zz_core_outData_0_1_1 = ($signed(_zz__zz_core_outData_0_1_2) + $signed(_zz__zz_core_outData_0_1_4));
  assign _zz__zz_core_outData_0_1_3 = core_dsps_0_2_P[19 : 0];
  assign _zz__zz_core_outData_0_1_2 = {{1{_zz__zz_core_outData_0_1_3[19]}}, _zz__zz_core_outData_0_1_3};
  assign _zz__zz_core_outData_0_1_5 = core_dsps_0_3_P[19 : 0];
  assign _zz__zz_core_outData_0_1_4 = {{1{_zz__zz_core_outData_0_1_5[19]}}, _zz__zz_core_outData_0_1_5};
  assign _zz__zz_core_outData_0_1_6 = _zz__zz_core_outData_0_1_7;
  assign _zz__zz_core_outData_0_1_8 = (core_lastD_4 ? core_negDone_0 : 8'h0);
  assign _zz__zz_core_outData_0_1_7 = {13'd0, _zz__zz_core_outData_0_1_8};
  assign _zz__zz_core_outData_0_2_1 = {{3{_zz_core_outData_0[20]}}, _zz_core_outData_0};
  assign _zz__zz_core_outData_0_2_2 = {{3{_zz_core_outData_0_1[20]}}, _zz_core_outData_0_1};
  assign _zz__zz_core_outData_0_3_1 = ($signed(_zz_core_outData_0_3) + $signed(_zz_core_outData_0_2));
  assign _zz__zz_core_outData_1_1 = core_dsps_0_0_P[43 : 24];
  assign _zz__zz_core_outData_1 = {{1{_zz__zz_core_outData_1_1[19]}}, _zz__zz_core_outData_1_1};
  assign _zz__zz_core_outData_1_3 = core_dsps_0_1_P[43 : 24];
  assign _zz__zz_core_outData_1_2 = {{1{_zz__zz_core_outData_1_3[19]}}, _zz__zz_core_outData_1_3};
  assign _zz__zz_core_outData_1_1_1 = ($signed(_zz__zz_core_outData_1_1_2) + $signed(_zz__zz_core_outData_1_1_4));
  assign _zz__zz_core_outData_1_1_3 = core_dsps_0_2_P[43 : 24];
  assign _zz__zz_core_outData_1_1_2 = {{1{_zz__zz_core_outData_1_1_3[19]}}, _zz__zz_core_outData_1_1_3};
  assign _zz__zz_core_outData_1_1_5 = core_dsps_0_3_P[43 : 24];
  assign _zz__zz_core_outData_1_1_4 = {{1{_zz__zz_core_outData_1_1_5[19]}}, _zz__zz_core_outData_1_1_5};
  assign _zz__zz_core_outData_1_1_6 = _zz__zz_core_outData_1_1_7;
  assign _zz__zz_core_outData_1_1_8 = (core_lastD_4 ? core_negDone_1 : 8'h0);
  assign _zz__zz_core_outData_1_1_7 = {13'd0, _zz__zz_core_outData_1_1_8};
  assign _zz__zz_core_outData_1_2_1 = {{3{_zz_core_outData_1[20]}}, _zz_core_outData_1};
  assign _zz__zz_core_outData_1_2_2 = {{3{_zz_core_outData_1_1[20]}}, _zz_core_outData_1_1};
  assign _zz__zz_core_outData_1_3_1 = ($signed(_zz_core_outData_1_3) + $signed(_zz_core_outData_1_2));
  assign _zz__zz_core_outData_2_1 = core_dsps_1_0_P[19 : 0];
  assign _zz__zz_core_outData_2 = {{1{_zz__zz_core_outData_2_1[19]}}, _zz__zz_core_outData_2_1};
  assign _zz__zz_core_outData_2_3 = core_dsps_1_1_P[19 : 0];
  assign _zz__zz_core_outData_2_2 = {{1{_zz__zz_core_outData_2_3[19]}}, _zz__zz_core_outData_2_3};
  assign _zz__zz_core_outData_2_1_1 = ($signed(_zz__zz_core_outData_2_1_2) + $signed(_zz__zz_core_outData_2_1_4));
  assign _zz__zz_core_outData_2_1_3 = core_dsps_1_2_P[19 : 0];
  assign _zz__zz_core_outData_2_1_2 = {{1{_zz__zz_core_outData_2_1_3[19]}}, _zz__zz_core_outData_2_1_3};
  assign _zz__zz_core_outData_2_1_5 = core_dsps_1_3_P[19 : 0];
  assign _zz__zz_core_outData_2_1_4 = {{1{_zz__zz_core_outData_2_1_5[19]}}, _zz__zz_core_outData_2_1_5};
  assign _zz__zz_core_outData_2_1_6 = _zz__zz_core_outData_2_1_7;
  assign _zz__zz_core_outData_2_1_8 = (core_lastD_4 ? core_negDone_2 : 8'h0);
  assign _zz__zz_core_outData_2_1_7 = {13'd0, _zz__zz_core_outData_2_1_8};
  assign _zz__zz_core_outData_2_2_1 = {{3{_zz_core_outData_2[20]}}, _zz_core_outData_2};
  assign _zz__zz_core_outData_2_2_2 = {{3{_zz_core_outData_2_1[20]}}, _zz_core_outData_2_1};
  assign _zz__zz_core_outData_2_3_1 = ($signed(_zz_core_outData_2_3) + $signed(_zz_core_outData_2_2));
  assign _zz__zz_core_outData_3_1 = core_dsps_1_0_P[43 : 24];
  assign _zz__zz_core_outData_3 = {{1{_zz__zz_core_outData_3_1[19]}}, _zz__zz_core_outData_3_1};
  assign _zz__zz_core_outData_3_3 = core_dsps_1_1_P[43 : 24];
  assign _zz__zz_core_outData_3_2 = {{1{_zz__zz_core_outData_3_3[19]}}, _zz__zz_core_outData_3_3};
  assign _zz__zz_core_outData_3_1_1 = ($signed(_zz__zz_core_outData_3_1_2) + $signed(_zz__zz_core_outData_3_1_4));
  assign _zz__zz_core_outData_3_1_3 = core_dsps_1_2_P[43 : 24];
  assign _zz__zz_core_outData_3_1_2 = {{1{_zz__zz_core_outData_3_1_3[19]}}, _zz__zz_core_outData_3_1_3};
  assign _zz__zz_core_outData_3_1_5 = core_dsps_1_3_P[43 : 24];
  assign _zz__zz_core_outData_3_1_4 = {{1{_zz__zz_core_outData_3_1_5[19]}}, _zz__zz_core_outData_3_1_5};
  assign _zz__zz_core_outData_3_1_6 = _zz__zz_core_outData_3_1_7;
  assign _zz__zz_core_outData_3_1_8 = (core_lastD_4 ? core_negDone_3 : 8'h0);
  assign _zz__zz_core_outData_3_1_7 = {13'd0, _zz__zz_core_outData_3_1_8};
  assign _zz__zz_core_outData_3_2_1 = {{3{_zz_core_outData_3[20]}}, _zz_core_outData_3};
  assign _zz__zz_core_outData_3_2_2 = {{3{_zz_core_outData_3_1[20]}}, _zz_core_outData_3_1};
  assign _zz__zz_core_outData_3_3_1 = ($signed(_zz_core_outData_3_3) + $signed(_zz_core_outData_3_2));
  assign _zz__zz_core_outData_4_1 = core_dsps_2_0_P[19 : 0];
  assign _zz__zz_core_outData_4 = {{1{_zz__zz_core_outData_4_1[19]}}, _zz__zz_core_outData_4_1};
  assign _zz__zz_core_outData_4_3 = core_dsps_2_1_P[19 : 0];
  assign _zz__zz_core_outData_4_2 = {{1{_zz__zz_core_outData_4_3[19]}}, _zz__zz_core_outData_4_3};
  assign _zz__zz_core_outData_4_1_1 = ($signed(_zz__zz_core_outData_4_1_2) + $signed(_zz__zz_core_outData_4_1_4));
  assign _zz__zz_core_outData_4_1_3 = core_dsps_2_2_P[19 : 0];
  assign _zz__zz_core_outData_4_1_2 = {{1{_zz__zz_core_outData_4_1_3[19]}}, _zz__zz_core_outData_4_1_3};
  assign _zz__zz_core_outData_4_1_5 = core_dsps_2_3_P[19 : 0];
  assign _zz__zz_core_outData_4_1_4 = {{1{_zz__zz_core_outData_4_1_5[19]}}, _zz__zz_core_outData_4_1_5};
  assign _zz__zz_core_outData_4_1_6 = _zz__zz_core_outData_4_1_7;
  assign _zz__zz_core_outData_4_1_8 = (core_lastD_4 ? core_negDone_4 : 8'h0);
  assign _zz__zz_core_outData_4_1_7 = {13'd0, _zz__zz_core_outData_4_1_8};
  assign _zz__zz_core_outData_4_2_1 = {{3{_zz_core_outData_4[20]}}, _zz_core_outData_4};
  assign _zz__zz_core_outData_4_2_2 = {{3{_zz_core_outData_4_1[20]}}, _zz_core_outData_4_1};
  assign _zz__zz_core_outData_4_3_1 = ($signed(_zz_core_outData_4_3) + $signed(_zz_core_outData_4_2));
  assign _zz__zz_core_outData_5_1 = core_dsps_2_0_P[43 : 24];
  assign _zz__zz_core_outData_5 = {{1{_zz__zz_core_outData_5_1[19]}}, _zz__zz_core_outData_5_1};
  assign _zz__zz_core_outData_5_3 = core_dsps_2_1_P[43 : 24];
  assign _zz__zz_core_outData_5_2 = {{1{_zz__zz_core_outData_5_3[19]}}, _zz__zz_core_outData_5_3};
  assign _zz__zz_core_outData_5_1_1 = ($signed(_zz__zz_core_outData_5_1_2) + $signed(_zz__zz_core_outData_5_1_4));
  assign _zz__zz_core_outData_5_1_3 = core_dsps_2_2_P[43 : 24];
  assign _zz__zz_core_outData_5_1_2 = {{1{_zz__zz_core_outData_5_1_3[19]}}, _zz__zz_core_outData_5_1_3};
  assign _zz__zz_core_outData_5_1_5 = core_dsps_2_3_P[43 : 24];
  assign _zz__zz_core_outData_5_1_4 = {{1{_zz__zz_core_outData_5_1_5[19]}}, _zz__zz_core_outData_5_1_5};
  assign _zz__zz_core_outData_5_1_6 = _zz__zz_core_outData_5_1_7;
  assign _zz__zz_core_outData_5_1_8 = (core_lastD_4 ? core_negDone_5 : 8'h0);
  assign _zz__zz_core_outData_5_1_7 = {13'd0, _zz__zz_core_outData_5_1_8};
  assign _zz__zz_core_outData_5_2_1 = {{3{_zz_core_outData_5[20]}}, _zz_core_outData_5};
  assign _zz__zz_core_outData_5_2_2 = {{3{_zz_core_outData_5_1[20]}}, _zz_core_outData_5_1};
  assign _zz__zz_core_outData_5_3_1 = ($signed(_zz_core_outData_5_3) + $signed(_zz_core_outData_5_2));
  assign _zz__zz_core_outData_6_1 = core_dsps_3_0_P[19 : 0];
  assign _zz__zz_core_outData_6 = {{1{_zz__zz_core_outData_6_1[19]}}, _zz__zz_core_outData_6_1};
  assign _zz__zz_core_outData_6_3 = core_dsps_3_1_P[19 : 0];
  assign _zz__zz_core_outData_6_2 = {{1{_zz__zz_core_outData_6_3[19]}}, _zz__zz_core_outData_6_3};
  assign _zz__zz_core_outData_6_1_1 = ($signed(_zz__zz_core_outData_6_1_2) + $signed(_zz__zz_core_outData_6_1_4));
  assign _zz__zz_core_outData_6_1_3 = core_dsps_3_2_P[19 : 0];
  assign _zz__zz_core_outData_6_1_2 = {{1{_zz__zz_core_outData_6_1_3[19]}}, _zz__zz_core_outData_6_1_3};
  assign _zz__zz_core_outData_6_1_5 = core_dsps_3_3_P[19 : 0];
  assign _zz__zz_core_outData_6_1_4 = {{1{_zz__zz_core_outData_6_1_5[19]}}, _zz__zz_core_outData_6_1_5};
  assign _zz__zz_core_outData_6_1_6 = _zz__zz_core_outData_6_1_7;
  assign _zz__zz_core_outData_6_1_8 = (core_lastD_4 ? core_negDone_6 : 8'h0);
  assign _zz__zz_core_outData_6_1_7 = {13'd0, _zz__zz_core_outData_6_1_8};
  assign _zz__zz_core_outData_6_2_1 = {{3{_zz_core_outData_6[20]}}, _zz_core_outData_6};
  assign _zz__zz_core_outData_6_2_2 = {{3{_zz_core_outData_6_1[20]}}, _zz_core_outData_6_1};
  assign _zz__zz_core_outData_6_3_1 = ($signed(_zz_core_outData_6_3) + $signed(_zz_core_outData_6_2));
  assign _zz__zz_core_outData_7_1 = core_dsps_3_0_P[43 : 24];
  assign _zz__zz_core_outData_7 = {{1{_zz__zz_core_outData_7_1[19]}}, _zz__zz_core_outData_7_1};
  assign _zz__zz_core_outData_7_3 = core_dsps_3_1_P[43 : 24];
  assign _zz__zz_core_outData_7_2 = {{1{_zz__zz_core_outData_7_3[19]}}, _zz__zz_core_outData_7_3};
  assign _zz__zz_core_outData_7_1_1 = ($signed(_zz__zz_core_outData_7_1_2) + $signed(_zz__zz_core_outData_7_1_4));
  assign _zz__zz_core_outData_7_1_3 = core_dsps_3_2_P[43 : 24];
  assign _zz__zz_core_outData_7_1_2 = {{1{_zz__zz_core_outData_7_1_3[19]}}, _zz__zz_core_outData_7_1_3};
  assign _zz__zz_core_outData_7_1_5 = core_dsps_3_3_P[43 : 24];
  assign _zz__zz_core_outData_7_1_4 = {{1{_zz__zz_core_outData_7_1_5[19]}}, _zz__zz_core_outData_7_1_5};
  assign _zz__zz_core_outData_7_1_6 = _zz__zz_core_outData_7_1_7;
  assign _zz__zz_core_outData_7_1_8 = (core_lastD_4 ? core_negDone_7 : 8'h0);
  assign _zz__zz_core_outData_7_1_7 = {13'd0, _zz__zz_core_outData_7_1_8};
  assign _zz__zz_core_outData_7_2_1 = {{3{_zz_core_outData_7[20]}}, _zz_core_outData_7};
  assign _zz__zz_core_outData_7_2_2 = {{3{_zz_core_outData_7_1[20]}}, _zz_core_outData_7_1};
  assign _zz__zz_core_outData_7_3_1 = ($signed(_zz_core_outData_7_3) + $signed(_zz_core_outData_7_2));
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_PCOUT[57:0]    ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_0_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62 (
    .I0 (lut62_I0), //i
    .I1 (lut62_I1), //i
    .I2 (lut62_I2), //i
    .I3 (_zz_I3  ), //i
    .I4 (_zz_I4  ), //i
    .I5 (1'b1    ), //i
    .O5 (lut62_O5), //o
    .O6 (lut62_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_1 (
    .I0 (lut62_1_I0), //i
    .I1 (lut62_1_I1), //i
    .I2 (lut62_1_I2), //i
    .I3 (_zz_I3_1  ), //i
    .I4 (_zz_I4_1  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_1_O5), //o
    .O6 (lut62_1_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_2 (
    .I0 (lut62_2_I0), //i
    .I1 (lut62_2_I1), //i
    .I2 (lut62_2_I2), //i
    .I3 (_zz_I3_2  ), //i
    .I4 (_zz_I4_2  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_2_O5), //o
    .O6 (lut62_2_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_3 (
    .I0 (lut62_3_I0), //i
    .I1 (lut62_3_I1), //i
    .I2 (lut62_3_I2), //i
    .I3 (_zz_I3_3  ), //i
    .I4 (_zz_I4_3  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_3_O5), //o
    .O6 (lut62_3_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_4 (
    .I0 (lut62_4_I0), //i
    .I1 (lut62_4_I1), //i
    .I2 (lut62_4_I2), //i
    .I3 (_zz_I3_4  ), //i
    .I4 (_zz_I4_4  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_4_O5), //o
    .O6 (lut62_4_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_5 (
    .I0 (lut62_5_I0), //i
    .I1 (lut62_5_I1), //i
    .I2 (lut62_5_I2), //i
    .I3 (_zz_I3_5  ), //i
    .I4 (_zz_I4_5  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_5_O5), //o
    .O6 (lut62_5_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_6 (
    .I0 (lut62_6_I0), //i
    .I1 (lut62_6_I1), //i
    .I2 (lut62_6_I2), //i
    .I3 (_zz_I3_6  ), //i
    .I4 (_zz_I4_6  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_6_O5), //o
    .O6 (lut62_6_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_7 (
    .I0 (lut62_7_I0), //i
    .I1 (lut62_7_I1), //i
    .I2 (lut62_7_I2), //i
    .I3 (_zz_I3_7  ), //i
    .I4 (_zz_I4_7  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_7_O5), //o
    .O6 (lut62_7_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_1_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_1_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_1_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_1_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_8 (
    .I0 (lut62_8_I0), //i
    .I1 (lut62_8_I1), //i
    .I2 (lut62_8_I2), //i
    .I3 (_zz_I3_8  ), //i
    .I4 (_zz_I4_8  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_8_O5), //o
    .O6 (lut62_8_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_9 (
    .I0 (lut62_9_I0), //i
    .I1 (lut62_9_I1), //i
    .I2 (lut62_9_I2), //i
    .I3 (_zz_I3_9  ), //i
    .I4 (_zz_I4_9  ), //i
    .I5 (1'b1      ), //i
    .O5 (lut62_9_O5), //o
    .O6 (lut62_9_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_10 (
    .I0 (lut62_10_I0), //i
    .I1 (lut62_10_I1), //i
    .I2 (lut62_10_I2), //i
    .I3 (_zz_I3_10  ), //i
    .I4 (_zz_I4_10  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_10_O5), //o
    .O6 (lut62_10_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_11 (
    .I0 (lut62_11_I0), //i
    .I1 (lut62_11_I1), //i
    .I2 (lut62_11_I2), //i
    .I3 (_zz_I3_11  ), //i
    .I4 (_zz_I4_11  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_11_O5), //o
    .O6 (lut62_11_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_12 (
    .I0 (lut62_12_I0), //i
    .I1 (lut62_12_I1), //i
    .I2 (lut62_12_I2), //i
    .I3 (_zz_I3_12  ), //i
    .I4 (_zz_I4_12  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_12_O5), //o
    .O6 (lut62_12_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_13 (
    .I0 (lut62_13_I0), //i
    .I1 (lut62_13_I1), //i
    .I2 (lut62_13_I2), //i
    .I3 (_zz_I3_13  ), //i
    .I4 (_zz_I4_13  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_13_O5), //o
    .O6 (lut62_13_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_14 (
    .I0 (lut62_14_I0), //i
    .I1 (lut62_14_I1), //i
    .I2 (lut62_14_I2), //i
    .I3 (_zz_I3_14  ), //i
    .I4 (_zz_I4_14  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_14_O5), //o
    .O6 (lut62_14_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_15 (
    .I0 (lut62_15_I0), //i
    .I1 (lut62_15_I1), //i
    .I2 (lut62_15_I2), //i
    .I3 (_zz_I3_15  ), //i
    .I4 (_zz_I4_15  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_15_O5), //o
    .O6 (lut62_15_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_2_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_2_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_0_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_2_A[33:0]    ), //i
    .B             (core_dsps_0_2_B[23:0]    ), //i
    .C             (core_dsps_0_2_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_2_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_2_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_16 (
    .I0 (lut62_16_I0), //i
    .I1 (lut62_16_I1), //i
    .I2 (lut62_16_I2), //i
    .I3 (_zz_I3_16  ), //i
    .I4 (_zz_I4_16  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_16_O5), //o
    .O6 (lut62_16_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_17 (
    .I0 (lut62_17_I0), //i
    .I1 (lut62_17_I1), //i
    .I2 (lut62_17_I2), //i
    .I3 (_zz_I3_17  ), //i
    .I4 (_zz_I4_17  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_17_O5), //o
    .O6 (lut62_17_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_18 (
    .I0 (lut62_18_I0), //i
    .I1 (lut62_18_I1), //i
    .I2 (lut62_18_I2), //i
    .I3 (_zz_I3_18  ), //i
    .I4 (_zz_I4_18  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_18_O5), //o
    .O6 (lut62_18_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_19 (
    .I0 (lut62_19_I0), //i
    .I1 (lut62_19_I1), //i
    .I2 (lut62_19_I2), //i
    .I3 (_zz_I3_19  ), //i
    .I4 (_zz_I4_19  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_19_O5), //o
    .O6 (lut62_19_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_20 (
    .I0 (lut62_20_I0), //i
    .I1 (lut62_20_I1), //i
    .I2 (lut62_20_I2), //i
    .I3 (_zz_I3_20  ), //i
    .I4 (_zz_I4_20  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_20_O5), //o
    .O6 (lut62_20_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_21 (
    .I0 (lut62_21_I0), //i
    .I1 (lut62_21_I1), //i
    .I2 (lut62_21_I2), //i
    .I3 (_zz_I3_21  ), //i
    .I4 (_zz_I4_21  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_21_O5), //o
    .O6 (lut62_21_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_22 (
    .I0 (lut62_22_I0), //i
    .I1 (lut62_22_I1), //i
    .I2 (lut62_22_I2), //i
    .I3 (_zz_I3_22  ), //i
    .I4 (_zz_I4_22  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_22_O5), //o
    .O6 (lut62_22_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_23 (
    .I0 (lut62_23_I0), //i
    .I1 (lut62_23_I1), //i
    .I2 (lut62_23_I2), //i
    .I3 (_zz_I3_23  ), //i
    .I4 (_zz_I4_23  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_23_O5), //o
    .O6 (lut62_23_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_0_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_0_3_A[33:0]    ), //i
    .B             (core_dsps_0_3_B[23:0]    ), //i
    .C             (core_dsps_0_3_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_3_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_0_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_0_3_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_24 (
    .I0 (lut62_24_I0), //i
    .I1 (lut62_24_I1), //i
    .I2 (lut62_24_I2), //i
    .I3 (_zz_I3_24  ), //i
    .I4 (_zz_I4_24  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_24_O5), //o
    .O6 (lut62_24_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_25 (
    .I0 (lut62_25_I0), //i
    .I1 (lut62_25_I1), //i
    .I2 (lut62_25_I2), //i
    .I3 (_zz_I3_25  ), //i
    .I4 (_zz_I4_25  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_25_O5), //o
    .O6 (lut62_25_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_26 (
    .I0 (lut62_26_I0), //i
    .I1 (lut62_26_I1), //i
    .I2 (lut62_26_I2), //i
    .I3 (_zz_I3_26  ), //i
    .I4 (_zz_I4_26  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_26_O5), //o
    .O6 (lut62_26_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_27 (
    .I0 (lut62_27_I0), //i
    .I1 (lut62_27_I1), //i
    .I2 (lut62_27_I2), //i
    .I3 (_zz_I3_27  ), //i
    .I4 (_zz_I4_27  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_27_O5), //o
    .O6 (lut62_27_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_28 (
    .I0 (lut62_28_I0), //i
    .I1 (lut62_28_I1), //i
    .I2 (lut62_28_I2), //i
    .I3 (_zz_I3_28  ), //i
    .I4 (_zz_I4_28  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_28_O5), //o
    .O6 (lut62_28_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_29 (
    .I0 (lut62_29_I0), //i
    .I1 (lut62_29_I1), //i
    .I2 (lut62_29_I2), //i
    .I3 (_zz_I3_29  ), //i
    .I4 (_zz_I4_29  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_29_O5), //o
    .O6 (lut62_29_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_30 (
    .I0 (lut62_30_I0), //i
    .I1 (lut62_30_I1), //i
    .I2 (lut62_30_I2), //i
    .I3 (_zz_I3_30  ), //i
    .I4 (_zz_I4_30  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_30_O5), //o
    .O6 (lut62_30_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_31 (
    .I0 (lut62_31_I0), //i
    .I1 (lut62_31_I1), //i
    .I2 (lut62_31_I2), //i
    .I3 (_zz_I3_31  ), //i
    .I4 (_zz_I4_31  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_31_O5), //o
    .O6 (lut62_31_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_4_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_4_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_4_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_0_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_32 (
    .I0 (lut62_32_I0), //i
    .I1 (lut62_32_I1), //i
    .I2 (lut62_32_I2), //i
    .I3 (_zz_I3_32  ), //i
    .I4 (_zz_I4_32  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_32_O5), //o
    .O6 (lut62_32_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_33 (
    .I0 (lut62_33_I0), //i
    .I1 (lut62_33_I1), //i
    .I2 (lut62_33_I2), //i
    .I3 (_zz_I3_33  ), //i
    .I4 (_zz_I4_33  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_33_O5), //o
    .O6 (lut62_33_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_34 (
    .I0 (lut62_34_I0), //i
    .I1 (lut62_34_I1), //i
    .I2 (lut62_34_I2), //i
    .I3 (_zz_I3_34  ), //i
    .I4 (_zz_I4_34  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_34_O5), //o
    .O6 (lut62_34_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_35 (
    .I0 (lut62_35_I0), //i
    .I1 (lut62_35_I1), //i
    .I2 (lut62_35_I2), //i
    .I3 (_zz_I3_35  ), //i
    .I4 (_zz_I4_35  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_35_O5), //o
    .O6 (lut62_35_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_36 (
    .I0 (lut62_36_I0), //i
    .I1 (lut62_36_I1), //i
    .I2 (lut62_36_I2), //i
    .I3 (_zz_I3_36  ), //i
    .I4 (_zz_I4_36  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_36_O5), //o
    .O6 (lut62_36_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_37 (
    .I0 (lut62_37_I0), //i
    .I1 (lut62_37_I1), //i
    .I2 (lut62_37_I2), //i
    .I3 (_zz_I3_37  ), //i
    .I4 (_zz_I4_37  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_37_O5), //o
    .O6 (lut62_37_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_38 (
    .I0 (lut62_38_I0), //i
    .I1 (lut62_38_I1), //i
    .I2 (lut62_38_I2), //i
    .I3 (_zz_I3_38  ), //i
    .I4 (_zz_I4_38  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_38_O5), //o
    .O6 (lut62_38_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_39 (
    .I0 (lut62_39_I0), //i
    .I1 (lut62_39_I1), //i
    .I2 (lut62_39_I2), //i
    .I3 (_zz_I3_39  ), //i
    .I4 (_zz_I4_39  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_39_O5), //o
    .O6 (lut62_39_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_5_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_5_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_5_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_1_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_40 (
    .I0 (lut62_40_I0), //i
    .I1 (lut62_40_I1), //i
    .I2 (lut62_40_I2), //i
    .I3 (_zz_I3_40  ), //i
    .I4 (_zz_I4_40  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_40_O5), //o
    .O6 (lut62_40_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_41 (
    .I0 (lut62_41_I0), //i
    .I1 (lut62_41_I1), //i
    .I2 (lut62_41_I2), //i
    .I3 (_zz_I3_41  ), //i
    .I4 (_zz_I4_41  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_41_O5), //o
    .O6 (lut62_41_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_42 (
    .I0 (lut62_42_I0), //i
    .I1 (lut62_42_I1), //i
    .I2 (lut62_42_I2), //i
    .I3 (_zz_I3_42  ), //i
    .I4 (_zz_I4_42  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_42_O5), //o
    .O6 (lut62_42_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_43 (
    .I0 (lut62_43_I0), //i
    .I1 (lut62_43_I1), //i
    .I2 (lut62_43_I2), //i
    .I3 (_zz_I3_43  ), //i
    .I4 (_zz_I4_43  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_43_O5), //o
    .O6 (lut62_43_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_44 (
    .I0 (lut62_44_I0), //i
    .I1 (lut62_44_I1), //i
    .I2 (lut62_44_I2), //i
    .I3 (_zz_I3_44  ), //i
    .I4 (_zz_I4_44  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_44_O5), //o
    .O6 (lut62_44_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_45 (
    .I0 (lut62_45_I0), //i
    .I1 (lut62_45_I1), //i
    .I2 (lut62_45_I2), //i
    .I3 (_zz_I3_45  ), //i
    .I4 (_zz_I4_45  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_45_O5), //o
    .O6 (lut62_45_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_46 (
    .I0 (lut62_46_I0), //i
    .I1 (lut62_46_I1), //i
    .I2 (lut62_46_I2), //i
    .I3 (_zz_I3_46  ), //i
    .I4 (_zz_I4_46  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_46_O5), //o
    .O6 (lut62_46_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_47 (
    .I0 (lut62_47_I0), //i
    .I1 (lut62_47_I1), //i
    .I2 (lut62_47_I2), //i
    .I3 (_zz_I3_47  ), //i
    .I4 (_zz_I4_47  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_47_O5), //o
    .O6 (lut62_47_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_1_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_2_A[33:0]    ), //i
    .B             (core_dsps_1_2_B[23:0]    ), //i
    .C             (core_dsps_1_2_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_6_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_2_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_48 (
    .I0 (lut62_48_I0), //i
    .I1 (lut62_48_I1), //i
    .I2 (lut62_48_I2), //i
    .I3 (_zz_I3_48  ), //i
    .I4 (_zz_I4_48  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_48_O5), //o
    .O6 (lut62_48_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_49 (
    .I0 (lut62_49_I0), //i
    .I1 (lut62_49_I1), //i
    .I2 (lut62_49_I2), //i
    .I3 (_zz_I3_49  ), //i
    .I4 (_zz_I4_49  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_49_O5), //o
    .O6 (lut62_49_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_50 (
    .I0 (lut62_50_I0), //i
    .I1 (lut62_50_I1), //i
    .I2 (lut62_50_I2), //i
    .I3 (_zz_I3_50  ), //i
    .I4 (_zz_I4_50  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_50_O5), //o
    .O6 (lut62_50_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_51 (
    .I0 (lut62_51_I0), //i
    .I1 (lut62_51_I1), //i
    .I2 (lut62_51_I2), //i
    .I3 (_zz_I3_51  ), //i
    .I4 (_zz_I4_51  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_51_O5), //o
    .O6 (lut62_51_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_52 (
    .I0 (lut62_52_I0), //i
    .I1 (lut62_52_I1), //i
    .I2 (lut62_52_I2), //i
    .I3 (_zz_I3_52  ), //i
    .I4 (_zz_I4_52  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_52_O5), //o
    .O6 (lut62_52_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_53 (
    .I0 (lut62_53_I0), //i
    .I1 (lut62_53_I1), //i
    .I2 (lut62_53_I2), //i
    .I3 (_zz_I3_53  ), //i
    .I4 (_zz_I4_53  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_53_O5), //o
    .O6 (lut62_53_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_54 (
    .I0 (lut62_54_I0), //i
    .I1 (lut62_54_I1), //i
    .I2 (lut62_54_I2), //i
    .I3 (_zz_I3_54  ), //i
    .I4 (_zz_I4_54  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_54_O5), //o
    .O6 (lut62_54_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_55 (
    .I0 (lut62_55_I0), //i
    .I1 (lut62_55_I1), //i
    .I2 (lut62_55_I2), //i
    .I3 (_zz_I3_55  ), //i
    .I4 (_zz_I4_55  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_55_O5), //o
    .O6 (lut62_55_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_7_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_7_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_1_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_1_3_A[33:0]    ), //i
    .B             (core_dsps_1_3_B[23:0]    ), //i
    .C             (core_dsps_1_3_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_7_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_1_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_1_3_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_56 (
    .I0 (lut62_56_I0), //i
    .I1 (lut62_56_I1), //i
    .I2 (lut62_56_I2), //i
    .I3 (_zz_I3_56  ), //i
    .I4 (_zz_I4_56  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_56_O5), //o
    .O6 (lut62_56_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_57 (
    .I0 (lut62_57_I0), //i
    .I1 (lut62_57_I1), //i
    .I2 (lut62_57_I2), //i
    .I3 (_zz_I3_57  ), //i
    .I4 (_zz_I4_57  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_57_O5), //o
    .O6 (lut62_57_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_58 (
    .I0 (lut62_58_I0), //i
    .I1 (lut62_58_I1), //i
    .I2 (lut62_58_I2), //i
    .I3 (_zz_I3_58  ), //i
    .I4 (_zz_I4_58  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_58_O5), //o
    .O6 (lut62_58_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_59 (
    .I0 (lut62_59_I0), //i
    .I1 (lut62_59_I1), //i
    .I2 (lut62_59_I2), //i
    .I3 (_zz_I3_59  ), //i
    .I4 (_zz_I4_59  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_59_O5), //o
    .O6 (lut62_59_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_60 (
    .I0 (lut62_60_I0), //i
    .I1 (lut62_60_I1), //i
    .I2 (lut62_60_I2), //i
    .I3 (_zz_I3_60  ), //i
    .I4 (_zz_I4_60  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_60_O5), //o
    .O6 (lut62_60_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_61 (
    .I0 (lut62_61_I0), //i
    .I1 (lut62_61_I1), //i
    .I2 (lut62_61_I2), //i
    .I3 (_zz_I3_61  ), //i
    .I4 (_zz_I4_61  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_61_O5), //o
    .O6 (lut62_61_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_62 (
    .I0 (lut62_62_I0), //i
    .I1 (lut62_62_I1), //i
    .I2 (lut62_62_I2), //i
    .I3 (_zz_I3_62  ), //i
    .I4 (_zz_I4_62  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_62_O5), //o
    .O6 (lut62_62_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_63 (
    .I0 (lut62_63_I0), //i
    .I1 (lut62_63_I1), //i
    .I2 (lut62_63_I2), //i
    .I3 (_zz_I3_63  ), //i
    .I4 (_zz_I4_63  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_63_O5), //o
    .O6 (lut62_63_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                  ), //i
    .ACIN          (34'h0                  ), //i
    .BCIN          (24'h0                  ), //i
    .P             (dsp58Simd_8_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_8_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_8_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_0_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_64 (
    .I0 (lut62_64_I0), //i
    .I1 (lut62_64_I1), //i
    .I2 (lut62_64_I2), //i
    .I3 (_zz_I3_64  ), //i
    .I4 (_zz_I4_64  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_64_O5), //o
    .O6 (lut62_64_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_65 (
    .I0 (lut62_65_I0), //i
    .I1 (lut62_65_I1), //i
    .I2 (lut62_65_I2), //i
    .I3 (_zz_I3_65  ), //i
    .I4 (_zz_I4_65  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_65_O5), //o
    .O6 (lut62_65_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_66 (
    .I0 (lut62_66_I0), //i
    .I1 (lut62_66_I1), //i
    .I2 (lut62_66_I2), //i
    .I3 (_zz_I3_66  ), //i
    .I4 (_zz_I4_66  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_66_O5), //o
    .O6 (lut62_66_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_67 (
    .I0 (lut62_67_I0), //i
    .I1 (lut62_67_I1), //i
    .I2 (lut62_67_I2), //i
    .I3 (_zz_I3_67  ), //i
    .I4 (_zz_I4_67  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_67_O5), //o
    .O6 (lut62_67_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_68 (
    .I0 (lut62_68_I0), //i
    .I1 (lut62_68_I1), //i
    .I2 (lut62_68_I2), //i
    .I3 (_zz_I3_68  ), //i
    .I4 (_zz_I4_68  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_68_O5), //o
    .O6 (lut62_68_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_69 (
    .I0 (lut62_69_I0), //i
    .I1 (lut62_69_I1), //i
    .I2 (lut62_69_I2), //i
    .I3 (_zz_I3_69  ), //i
    .I4 (_zz_I4_69  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_69_O5), //o
    .O6 (lut62_69_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_70 (
    .I0 (lut62_70_I0), //i
    .I1 (lut62_70_I1), //i
    .I2 (lut62_70_I2), //i
    .I3 (_zz_I3_70  ), //i
    .I4 (_zz_I4_70  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_70_O5), //o
    .O6 (lut62_70_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_71 (
    .I0 (lut62_71_I0), //i
    .I1 (lut62_71_I1), //i
    .I2 (lut62_71_I2), //i
    .I3 (_zz_I3_71  ), //i
    .I4 (_zz_I4_71  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_71_O5), //o
    .O6 (lut62_71_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_9_PCOUT[57:0]  ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_1_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_72 (
    .I0 (lut62_72_I0), //i
    .I1 (lut62_72_I1), //i
    .I2 (lut62_72_I2), //i
    .I3 (_zz_I3_72  ), //i
    .I4 (_zz_I4_72  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_72_O5), //o
    .O6 (lut62_72_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_73 (
    .I0 (lut62_73_I0), //i
    .I1 (lut62_73_I1), //i
    .I2 (lut62_73_I2), //i
    .I3 (_zz_I3_73  ), //i
    .I4 (_zz_I4_73  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_73_O5), //o
    .O6 (lut62_73_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_74 (
    .I0 (lut62_74_I0), //i
    .I1 (lut62_74_I1), //i
    .I2 (lut62_74_I2), //i
    .I3 (_zz_I3_74  ), //i
    .I4 (_zz_I4_74  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_74_O5), //o
    .O6 (lut62_74_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_75 (
    .I0 (lut62_75_I0), //i
    .I1 (lut62_75_I1), //i
    .I2 (lut62_75_I2), //i
    .I3 (_zz_I3_75  ), //i
    .I4 (_zz_I4_75  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_75_O5), //o
    .O6 (lut62_75_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_76 (
    .I0 (lut62_76_I0), //i
    .I1 (lut62_76_I1), //i
    .I2 (lut62_76_I2), //i
    .I3 (_zz_I3_76  ), //i
    .I4 (_zz_I4_76  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_76_O5), //o
    .O6 (lut62_76_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_77 (
    .I0 (lut62_77_I0), //i
    .I1 (lut62_77_I1), //i
    .I2 (lut62_77_I2), //i
    .I3 (_zz_I3_77  ), //i
    .I4 (_zz_I4_77  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_77_O5), //o
    .O6 (lut62_77_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_78 (
    .I0 (lut62_78_I0), //i
    .I1 (lut62_78_I1), //i
    .I2 (lut62_78_I2), //i
    .I3 (_zz_I3_78  ), //i
    .I4 (_zz_I4_78  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_78_O5), //o
    .O6 (lut62_78_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_79 (
    .I0 (lut62_79_I0), //i
    .I1 (lut62_79_I1), //i
    .I2 (lut62_79_I2), //i
    .I3 (_zz_I3_79  ), //i
    .I4 (_zz_I4_79  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_79_O5), //o
    .O6 (lut62_79_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_10_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_10_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_2_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_2_A[33:0]    ), //i
    .B             (core_dsps_2_2_B[23:0]    ), //i
    .C             (core_dsps_2_2_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_10_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_2_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_80 (
    .I0 (lut62_80_I0), //i
    .I1 (lut62_80_I1), //i
    .I2 (lut62_80_I2), //i
    .I3 (_zz_I3_80  ), //i
    .I4 (_zz_I4_80  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_80_O5), //o
    .O6 (lut62_80_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_81 (
    .I0 (lut62_81_I0), //i
    .I1 (lut62_81_I1), //i
    .I2 (lut62_81_I2), //i
    .I3 (_zz_I3_81  ), //i
    .I4 (_zz_I4_81  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_81_O5), //o
    .O6 (lut62_81_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_82 (
    .I0 (lut62_82_I0), //i
    .I1 (lut62_82_I1), //i
    .I2 (lut62_82_I2), //i
    .I3 (_zz_I3_82  ), //i
    .I4 (_zz_I4_82  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_82_O5), //o
    .O6 (lut62_82_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_83 (
    .I0 (lut62_83_I0), //i
    .I1 (lut62_83_I1), //i
    .I2 (lut62_83_I2), //i
    .I3 (_zz_I3_83  ), //i
    .I4 (_zz_I4_83  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_83_O5), //o
    .O6 (lut62_83_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_84 (
    .I0 (lut62_84_I0), //i
    .I1 (lut62_84_I1), //i
    .I2 (lut62_84_I2), //i
    .I3 (_zz_I3_84  ), //i
    .I4 (_zz_I4_84  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_84_O5), //o
    .O6 (lut62_84_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_85 (
    .I0 (lut62_85_I0), //i
    .I1 (lut62_85_I1), //i
    .I2 (lut62_85_I2), //i
    .I3 (_zz_I3_85  ), //i
    .I4 (_zz_I4_85  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_85_O5), //o
    .O6 (lut62_85_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_86 (
    .I0 (lut62_86_I0), //i
    .I1 (lut62_86_I1), //i
    .I2 (lut62_86_I2), //i
    .I3 (_zz_I3_86  ), //i
    .I4 (_zz_I4_86  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_86_O5), //o
    .O6 (lut62_86_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_87 (
    .I0 (lut62_87_I0), //i
    .I1 (lut62_87_I1), //i
    .I2 (lut62_87_I2), //i
    .I3 (_zz_I3_87  ), //i
    .I4 (_zz_I4_87  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_87_O5), //o
    .O6 (lut62_87_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_11_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_11_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_2_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_2_3_A[33:0]    ), //i
    .B             (core_dsps_2_3_B[23:0]    ), //i
    .C             (core_dsps_2_3_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_11_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_2_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_2_3_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_88 (
    .I0 (lut62_88_I0), //i
    .I1 (lut62_88_I1), //i
    .I2 (lut62_88_I2), //i
    .I3 (_zz_I3_88  ), //i
    .I4 (_zz_I4_88  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_88_O5), //o
    .O6 (lut62_88_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_89 (
    .I0 (lut62_89_I0), //i
    .I1 (lut62_89_I1), //i
    .I2 (lut62_89_I2), //i
    .I3 (_zz_I3_89  ), //i
    .I4 (_zz_I4_89  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_89_O5), //o
    .O6 (lut62_89_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_90 (
    .I0 (lut62_90_I0), //i
    .I1 (lut62_90_I1), //i
    .I2 (lut62_90_I2), //i
    .I3 (_zz_I3_90  ), //i
    .I4 (_zz_I4_90  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_90_O5), //o
    .O6 (lut62_90_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_91 (
    .I0 (lut62_91_I0), //i
    .I1 (lut62_91_I1), //i
    .I2 (lut62_91_I2), //i
    .I3 (_zz_I3_91  ), //i
    .I4 (_zz_I4_91  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_91_O5), //o
    .O6 (lut62_91_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_92 (
    .I0 (lut62_92_I0), //i
    .I1 (lut62_92_I1), //i
    .I2 (lut62_92_I2), //i
    .I3 (_zz_I3_92  ), //i
    .I4 (_zz_I4_92  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_92_O5), //o
    .O6 (lut62_92_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_93 (
    .I0 (lut62_93_I0), //i
    .I1 (lut62_93_I1), //i
    .I2 (lut62_93_I2), //i
    .I3 (_zz_I3_93  ), //i
    .I4 (_zz_I4_93  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_93_O5), //o
    .O6 (lut62_93_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_94 (
    .I0 (lut62_94_I0), //i
    .I1 (lut62_94_I1), //i
    .I2 (lut62_94_I2), //i
    .I3 (_zz_I3_94  ), //i
    .I4 (_zz_I4_94  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_94_O5), //o
    .O6 (lut62_94_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_95 (
    .I0 (lut62_95_I0), //i
    .I1 (lut62_95_I1), //i
    .I2 (lut62_95_I2), //i
    .I3 (_zz_I3_95  ), //i
    .I4 (_zz_I4_95  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_95_O5), //o
    .O6 (lut62_95_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_12_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_0_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_0_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_96 (
    .I0 (lut62_96_I0), //i
    .I1 (lut62_96_I1), //i
    .I2 (lut62_96_I2), //i
    .I3 (_zz_I3_96  ), //i
    .I4 (_zz_I4_96  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_96_O5), //o
    .O6 (lut62_96_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_97 (
    .I0 (lut62_97_I0), //i
    .I1 (lut62_97_I1), //i
    .I2 (lut62_97_I2), //i
    .I3 (_zz_I3_97  ), //i
    .I4 (_zz_I4_97  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_97_O5), //o
    .O6 (lut62_97_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_98 (
    .I0 (lut62_98_I0), //i
    .I1 (lut62_98_I1), //i
    .I2 (lut62_98_I2), //i
    .I3 (_zz_I3_98  ), //i
    .I4 (_zz_I4_98  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_98_O5), //o
    .O6 (lut62_98_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_99 (
    .I0 (lut62_99_I0), //i
    .I1 (lut62_99_I1), //i
    .I2 (lut62_99_I2), //i
    .I3 (_zz_I3_99  ), //i
    .I4 (_zz_I4_99  ), //i
    .I5 (1'b1       ), //i
    .O5 (lut62_99_O5), //o
    .O6 (lut62_99_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_100 (
    .I0 (lut62_100_I0), //i
    .I1 (lut62_100_I1), //i
    .I2 (lut62_100_I2), //i
    .I3 (_zz_I3_100  ), //i
    .I4 (_zz_I4_100  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_100_O5), //o
    .O6 (lut62_100_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_101 (
    .I0 (lut62_101_I0), //i
    .I1 (lut62_101_I1), //i
    .I2 (lut62_101_I2), //i
    .I3 (_zz_I3_101  ), //i
    .I4 (_zz_I4_101  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_101_O5), //o
    .O6 (lut62_101_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_102 (
    .I0 (lut62_102_I0), //i
    .I1 (lut62_102_I1), //i
    .I2 (lut62_102_I2), //i
    .I3 (_zz_I3_102  ), //i
    .I4 (_zz_I4_102  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_102_O5), //o
    .O6 (lut62_102_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_103 (
    .I0 (lut62_103_I0), //i
    .I1 (lut62_103_I1), //i
    .I2 (lut62_103_I2), //i
    .I3 (_zz_I3_103  ), //i
    .I4 (_zz_I4_103  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_103_O5), //o
    .O6 (lut62_103_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_13_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_13_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (dsp58Simd_13_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_1_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_1_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_104 (
    .I0 (lut62_104_I0), //i
    .I1 (lut62_104_I1), //i
    .I2 (lut62_104_I2), //i
    .I3 (_zz_I3_104  ), //i
    .I4 (_zz_I4_104  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_104_O5), //o
    .O6 (lut62_104_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_105 (
    .I0 (lut62_105_I0), //i
    .I1 (lut62_105_I1), //i
    .I2 (lut62_105_I2), //i
    .I3 (_zz_I3_105  ), //i
    .I4 (_zz_I4_105  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_105_O5), //o
    .O6 (lut62_105_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_106 (
    .I0 (lut62_106_I0), //i
    .I1 (lut62_106_I1), //i
    .I2 (lut62_106_I2), //i
    .I3 (_zz_I3_106  ), //i
    .I4 (_zz_I4_106  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_106_O5), //o
    .O6 (lut62_106_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_107 (
    .I0 (lut62_107_I0), //i
    .I1 (lut62_107_I1), //i
    .I2 (lut62_107_I2), //i
    .I3 (_zz_I3_107  ), //i
    .I4 (_zz_I4_107  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_107_O5), //o
    .O6 (lut62_107_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_108 (
    .I0 (lut62_108_I0), //i
    .I1 (lut62_108_I1), //i
    .I2 (lut62_108_I2), //i
    .I3 (_zz_I3_108  ), //i
    .I4 (_zz_I4_108  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_108_O5), //o
    .O6 (lut62_108_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_109 (
    .I0 (lut62_109_I0), //i
    .I1 (lut62_109_I1), //i
    .I2 (lut62_109_I2), //i
    .I3 (_zz_I3_109  ), //i
    .I4 (_zz_I4_109  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_109_O5), //o
    .O6 (lut62_109_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_110 (
    .I0 (lut62_110_I0), //i
    .I1 (lut62_110_I1), //i
    .I2 (lut62_110_I2), //i
    .I3 (_zz_I3_110  ), //i
    .I4 (_zz_I4_110  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_110_O5), //o
    .O6 (lut62_110_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_111 (
    .I0 (lut62_111_I0), //i
    .I1 (lut62_111_I1), //i
    .I2 (lut62_111_I2), //i
    .I3 (_zz_I3_111  ), //i
    .I4 (_zz_I4_111  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_111_O5), //o
    .O6 (lut62_111_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .PCIN          (58'h0                   ), //i
    .ACIN          (34'h0                   ), //i
    .BCIN          (24'h0                   ), //i
    .P             (dsp58Simd_14_P[57:0]    ), //o
    .PCOUT         (dsp58Simd_14_PCOUT[57:0]), //o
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_3_2 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_2_A[33:0]    ), //i
    .B             (core_dsps_3_2_B[23:0]    ), //i
    .C             (core_dsps_3_2_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_14_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_2_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_2_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_112 (
    .I0 (lut62_112_I0), //i
    .I1 (lut62_112_I1), //i
    .I2 (lut62_112_I2), //i
    .I3 (_zz_I3_112  ), //i
    .I4 (_zz_I4_112  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_112_O5), //o
    .O6 (lut62_112_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_113 (
    .I0 (lut62_113_I0), //i
    .I1 (lut62_113_I1), //i
    .I2 (lut62_113_I2), //i
    .I3 (_zz_I3_113  ), //i
    .I4 (_zz_I4_113  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_113_O5), //o
    .O6 (lut62_113_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_114 (
    .I0 (lut62_114_I0), //i
    .I1 (lut62_114_I1), //i
    .I2 (lut62_114_I2), //i
    .I3 (_zz_I3_114  ), //i
    .I4 (_zz_I4_114  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_114_O5), //o
    .O6 (lut62_114_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_115 (
    .I0 (lut62_115_I0), //i
    .I1 (lut62_115_I1), //i
    .I2 (lut62_115_I2), //i
    .I3 (_zz_I3_115  ), //i
    .I4 (_zz_I4_115  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_115_O5), //o
    .O6 (lut62_115_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_116 (
    .I0 (lut62_116_I0), //i
    .I1 (lut62_116_I1), //i
    .I2 (lut62_116_I2), //i
    .I3 (_zz_I3_116  ), //i
    .I4 (_zz_I4_116  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_116_O5), //o
    .O6 (lut62_116_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_117 (
    .I0 (lut62_117_I0), //i
    .I1 (lut62_117_I1), //i
    .I2 (lut62_117_I2), //i
    .I3 (_zz_I3_117  ), //i
    .I4 (_zz_I4_117  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_117_O5), //o
    .O6 (lut62_117_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_118 (
    .I0 (lut62_118_I0), //i
    .I1 (lut62_118_I1), //i
    .I2 (lut62_118_I2), //i
    .I3 (_zz_I3_118  ), //i
    .I4 (_zz_I4_118  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_118_O5), //o
    .O6 (lut62_118_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_119 (
    .I0 (lut62_119_I0), //i
    .I1 (lut62_119_I1), //i
    .I2 (lut62_119_I2), //i
    .I3 (_zz_I3_119  ), //i
    .I4 (_zz_I4_119  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_119_O5), //o
    .O6 (lut62_119_O6)  //o
  );
  DSP58 #(
    .DSP_MODE      ("INT24"),
    .USE_SIMD      ("TWO24"),
    .USE_MULT      ("NONE" ),
    .CREG          (0      ),
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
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
    .OPMODEREG     (0      ),
    .AREG          (1      ),
    .ACASCREG      (1      ),
    .BREG          (1      ),
    .BCASCREG      (1      ),
    .PREG          (1      ),
    .MREG          (0      ),
    .ADREG         (0      ),
    .DREG          (0      ),
    .INMODEREG     (0      ),
    .ALUMODEREG    (0      ),
    .CARRYINREG    (0      ),
    .CARRYINSELREG (0      )
  ) core_dsps_3_3 (
    .CLK           (clk                      ), //i
    .A             (core_dsps_3_3_A[33:0]    ), //i
    .B             (core_dsps_3_3_B[23:0]    ), //i
    .C             (core_dsps_3_3_C[57:0]    ), //i
    .D             (27'h0                    ), //i
    .PCIN          (dsp58Simd_15_PCOUT[57:0] ), //i
    .ACIN          (34'h0                    ), //i
    .BCIN          (24'h0                    ), //i
    .P             (core_dsps_3_3_P[57:0]    ), //o
    .PCOUT         (core_dsps_3_3_PCOUT[57:0]), //o
    .OPMODE        (9'h01f                   ), //i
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
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_120 (
    .I0 (lut62_120_I0), //i
    .I1 (lut62_120_I1), //i
    .I2 (lut62_120_I2), //i
    .I3 (_zz_I3_120  ), //i
    .I4 (_zz_I4_120  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_120_O5), //o
    .O6 (lut62_120_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_121 (
    .I0 (lut62_121_I0), //i
    .I1 (lut62_121_I1), //i
    .I2 (lut62_121_I2), //i
    .I3 (_zz_I3_121  ), //i
    .I4 (_zz_I4_121  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_121_O5), //o
    .O6 (lut62_121_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_122 (
    .I0 (lut62_122_I0), //i
    .I1 (lut62_122_I1), //i
    .I2 (lut62_122_I2), //i
    .I3 (_zz_I3_122  ), //i
    .I4 (_zz_I4_122  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_122_O5), //o
    .O6 (lut62_122_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_123 (
    .I0 (lut62_123_I0), //i
    .I1 (lut62_123_I1), //i
    .I2 (lut62_123_I2), //i
    .I3 (_zz_I3_123  ), //i
    .I4 (_zz_I4_123  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_123_O5), //o
    .O6 (lut62_123_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_124 (
    .I0 (lut62_124_I0), //i
    .I1 (lut62_124_I1), //i
    .I2 (lut62_124_I2), //i
    .I3 (_zz_I3_124  ), //i
    .I4 (_zz_I4_124  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_124_O5), //o
    .O6 (lut62_124_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_125 (
    .I0 (lut62_125_I0), //i
    .I1 (lut62_125_I1), //i
    .I2 (lut62_125_I2), //i
    .I3 (_zz_I3_125  ), //i
    .I4 (_zz_I4_125  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_125_O5), //o
    .O6 (lut62_125_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_126 (
    .I0 (lut62_126_I0), //i
    .I1 (lut62_126_I1), //i
    .I2 (lut62_126_I2), //i
    .I3 (_zz_I3_126  ), //i
    .I4 (_zz_I4_126  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_126_O5), //o
    .O6 (lut62_126_O6)  //o
  );
  LUT6_2 #(
    .INIT (64'h33f00fcc55aa55aa)
  ) lut62_127 (
    .I0 (lut62_127_I0), //i
    .I1 (lut62_127_I1), //i
    .I2 (lut62_127_I2), //i
    .I3 (_zz_I3_127  ), //i
    .I4 (_zz_I4_127  ), //i
    .I5 (1'b1        ), //i
    .O5 (lut62_127_O5), //o
    .O6 (lut62_127_O6)  //o
  );
  assign core_needWeight = (! core_step[0]);
  assign core_stepReady = (in_act_valid && ((! core_needWeight) || in_weight_valid));
  assign core_take = (ce && core_stepReady);
  assign in_act_ready = (ce && ((! core_needWeight) || in_weight_valid));
  assign in_weight_ready = ((ce && core_needWeight) && in_act_valid);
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
  assign _zz_core_sMinusHiStage2_0 = ($signed(_zz__zz_core_sMinusHiStage2_0) - $signed(_zz__zz_core_sMinusHiStage2_0_2));
  assign _zz_core_sMinusHiStage2_1 = ($signed(_zz__zz_core_sMinusHiStage2_1) - $signed(_zz__zz_core_sMinusHiStage2_1_2));
  assign _zz_core_sMinusHiStage2_2 = ($signed(_zz__zz_core_sMinusHiStage2_2) - $signed(_zz__zz_core_sMinusHiStage2_2_2));
  assign _zz_core_sMinusHiStage2_3 = ($signed(_zz__zz_core_sMinusHiStage2_3) - $signed(_zz__zz_core_sMinusHiStage2_3_2));
  assign _zz_core_sMinusHiStage2_4 = ($signed(_zz__zz_core_sMinusHiStage2_4) - $signed(_zz__zz_core_sMinusHiStage2_4_2));
  assign _zz_core_sMinusHiStage2_5 = ($signed(_zz__zz_core_sMinusHiStage2_5) - $signed(_zz__zz_core_sMinusHiStage2_5_2));
  assign _zz_core_sMinusHiStage2_6 = ($signed(_zz__zz_core_sMinusHiStage2_6) - $signed(_zz__zz_core_sMinusHiStage2_6_2));
  assign _zz_core_sMinusHiStage2_7 = ($signed(_zz__zz_core_sMinusHiStage2_7) - $signed(_zz__zz_core_sMinusHiStage2_7_2));
  assign _zz_core_sMinusHiStage2_8 = ($signed(_zz__zz_core_sMinusHiStage2_8) - $signed(_zz__zz_core_sMinusHiStage2_8_2));
  assign _zz_core_sMinusHiStage2_9 = ($signed(_zz__zz_core_sMinusHiStage2_9) - $signed(_zz__zz_core_sMinusHiStage2_9_2));
  assign _zz_core_sMinusHiStage2_10 = ($signed(_zz__zz_core_sMinusHiStage2_10) - $signed(_zz__zz_core_sMinusHiStage2_10_2));
  assign _zz_core_sMinusHiStage2_11 = ($signed(_zz__zz_core_sMinusHiStage2_11) - $signed(_zz__zz_core_sMinusHiStage2_11_2));
  assign _zz_core_sMinusHiStage2_12 = ($signed(_zz__zz_core_sMinusHiStage2_12) - $signed(_zz__zz_core_sMinusHiStage2_12_2));
  assign _zz_core_sMinusHiStage2_13 = ($signed(_zz__zz_core_sMinusHiStage2_13) - $signed(_zz__zz_core_sMinusHiStage2_13_2));
  assign _zz_core_sMinusHiStage2_14 = ($signed(_zz__zz_core_sMinusHiStage2_14) - $signed(_zz__zz_core_sMinusHiStage2_14_2));
  assign _zz_core_sMinusHiStage2_15 = ($signed(_zz__zz_core_sMinusHiStage2_15) - $signed(_zz__zz_core_sMinusHiStage2_15_2));
  assign _zz_core_negDone_0_2 = (core_firstD_1 ? _zz__zz_core_negDone_0_2_1 : _zz__zz_core_negDone_0_2_2);
  assign when_W1A16BinaryG256_l157 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158 = (! core_lastD_1);
  assign _zz_core_negDone_1_2 = (core_firstD_1 ? _zz__zz_core_negDone_1_2_1 : _zz__zz_core_negDone_1_2_2);
  assign when_W1A16BinaryG256_l157_1 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_1 = (! core_lastD_1);
  assign _zz_core_negDone_2_2 = (core_firstD_1 ? _zz__zz_core_negDone_2_2_1 : _zz__zz_core_negDone_2_2_2);
  assign when_W1A16BinaryG256_l157_2 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_2 = (! core_lastD_1);
  assign _zz_core_negDone_3_2 = (core_firstD_1 ? _zz__zz_core_negDone_3_2_1 : _zz__zz_core_negDone_3_2_2);
  assign when_W1A16BinaryG256_l157_3 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_3 = (! core_lastD_1);
  assign _zz_core_negDone_4_2 = (core_firstD_1 ? _zz__zz_core_negDone_4_2_1 : _zz__zz_core_negDone_4_2_2);
  assign when_W1A16BinaryG256_l157_4 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_4 = (! core_lastD_1);
  assign _zz_core_negDone_5_2 = (core_firstD_1 ? _zz__zz_core_negDone_5_2_1 : _zz__zz_core_negDone_5_2_2);
  assign when_W1A16BinaryG256_l157_5 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_5 = (! core_lastD_1);
  assign _zz_core_negDone_6_2 = (core_firstD_1 ? _zz__zz_core_negDone_6_2_1 : _zz__zz_core_negDone_6_2_2);
  assign when_W1A16BinaryG256_l157_6 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_6 = (! core_lastD_1);
  assign _zz_core_negDone_7_2 = (core_firstD_1 ? _zz__zz_core_negDone_7_2_1 : _zz__zz_core_negDone_7_2_2);
  assign when_W1A16BinaryG256_l157_7 = (ce && core_validD_1);
  assign when_W1A16BinaryG256_l158_7 = (! core_lastD_1);
  assign _zz_I3 = core_pairCodeStage2_0_0[0];
  assign _zz_I4 = core_pairCodeStage2_0_0[1];
  assign _zz_B = (_zz_I3 ^ _zz_I4);
  assign lut62_I0 = core_sPlusStage2_0[0];
  assign lut62_I1 = core_sPlusStage2_0[1];
  assign lut62_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_B_1[0] = lut62_O5;
    _zz_B_1[1] = lut62_O6;
    _zz_B_1[2] = ((_zz_B ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3);
    _zz_B_1[3] = ((_zz_B ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3);
    _zz_B_1[4] = ((_zz_B ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3);
    _zz_B_1[5] = ((_zz_B ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3);
    _zz_B_1[6] = ((_zz_B ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3);
    _zz_B_1[7] = ((_zz_B ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3);
    _zz_B_1[8] = ((_zz_B ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3);
    _zz_B_1[9] = ((_zz_B ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3);
    _zz_B_1[10] = ((_zz_B ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3);
    _zz_B_1[11] = ((_zz_B ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3);
    _zz_B_1[12] = ((_zz_B ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3);
    _zz_B_1[13] = ((_zz_B ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3);
    _zz_B_1[14] = ((_zz_B ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3);
    _zz_B_1[15] = ((_zz_B ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3);
    _zz_B_1[16] = ((_zz_B ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3);
  end

  assign _zz_I3_1 = core_pairCodeStage2_0_1[0];
  assign _zz_I4_1 = core_pairCodeStage2_0_1[1];
  assign _zz_A = (_zz_I3_1 ^ _zz_I4_1);
  assign lut62_1_I0 = core_sPlusStage2_0[0];
  assign lut62_1_I1 = core_sPlusStage2_0[1];
  assign lut62_1_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_A_1[0] = lut62_1_O5;
    _zz_A_1[1] = lut62_1_O6;
    _zz_A_1[2] = ((_zz_A ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_1);
    _zz_A_1[3] = ((_zz_A ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_1);
    _zz_A_1[4] = ((_zz_A ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_1);
    _zz_A_1[5] = ((_zz_A ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_1);
    _zz_A_1[6] = ((_zz_A ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_1);
    _zz_A_1[7] = ((_zz_A ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_1);
    _zz_A_1[8] = ((_zz_A ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_1);
    _zz_A_1[9] = ((_zz_A ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_1);
    _zz_A_1[10] = ((_zz_A ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_1);
    _zz_A_1[11] = ((_zz_A ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_1);
    _zz_A_1[12] = ((_zz_A ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_1);
    _zz_A_1[13] = ((_zz_A ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_1);
    _zz_A_1[14] = ((_zz_A ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_1);
    _zz_A_1[15] = ((_zz_A ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_1);
    _zz_A_1[16] = ((_zz_A ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_1);
  end

  assign _zz_I3_2 = core_pairCodeStage2_1_0[0];
  assign _zz_I4_2 = core_pairCodeStage2_1_0[1];
  assign _zz_C = (_zz_I3_2 ^ _zz_I4_2);
  assign lut62_2_I0 = core_sPlusStage2_1[0];
  assign lut62_2_I1 = core_sPlusStage2_1[1];
  assign lut62_2_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_1[0] = lut62_2_O5;
    _zz_C_1[1] = lut62_2_O6;
    _zz_C_1[2] = ((_zz_C ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_2);
    _zz_C_1[3] = ((_zz_C ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_2);
    _zz_C_1[4] = ((_zz_C ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_2);
    _zz_C_1[5] = ((_zz_C ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_2);
    _zz_C_1[6] = ((_zz_C ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_2);
    _zz_C_1[7] = ((_zz_C ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_2);
    _zz_C_1[8] = ((_zz_C ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_2);
    _zz_C_1[9] = ((_zz_C ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_2);
    _zz_C_1[10] = ((_zz_C ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_2);
    _zz_C_1[11] = ((_zz_C ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_2);
    _zz_C_1[12] = ((_zz_C ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_2);
    _zz_C_1[13] = ((_zz_C ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_2);
    _zz_C_1[14] = ((_zz_C ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_2);
    _zz_C_1[15] = ((_zz_C ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_2);
    _zz_C_1[16] = ((_zz_C ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_2);
  end

  assign _zz_I3_3 = core_pairCodeStage2_1_1[0];
  assign _zz_I4_3 = core_pairCodeStage2_1_1[1];
  assign _zz_C_2 = (_zz_I3_3 ^ _zz_I4_3);
  assign lut62_3_I0 = core_sPlusStage2_1[0];
  assign lut62_3_I1 = core_sPlusStage2_1[1];
  assign lut62_3_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_3[0] = lut62_3_O5;
    _zz_C_3[1] = lut62_3_O6;
    _zz_C_3[2] = ((_zz_C_2 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_3);
    _zz_C_3[3] = ((_zz_C_2 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_3);
    _zz_C_3[4] = ((_zz_C_2 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_3);
    _zz_C_3[5] = ((_zz_C_2 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_3);
    _zz_C_3[6] = ((_zz_C_2 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_3);
    _zz_C_3[7] = ((_zz_C_2 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_3);
    _zz_C_3[8] = ((_zz_C_2 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_3);
    _zz_C_3[9] = ((_zz_C_2 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_3);
    _zz_C_3[10] = ((_zz_C_2 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_3);
    _zz_C_3[11] = ((_zz_C_2 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_3);
    _zz_C_3[12] = ((_zz_C_2 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_3);
    _zz_C_3[13] = ((_zz_C_2 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_3);
    _zz_C_3[14] = ((_zz_C_2 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_3);
    _zz_C_3[15] = ((_zz_C_2 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_3);
    _zz_C_3[16] = ((_zz_C_2 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_3);
  end

  assign dsp58Simd_B = _zz_B_64;
  assign dsp58Simd_A = {10'h0,_zz_A_64};
  assign dsp58Simd_C = {{10'h0,_zz_C_160},_zz_C_162};
  assign _zz_I3_4 = core_pairCodeStage2_8_0_regNextWhen[0];
  assign _zz_I4_4 = core_pairCodeStage2_8_0_regNextWhen[1];
  assign _zz_B_2 = (_zz_I3_4 ^ _zz_I4_4);
  assign lut62_4_I0 = core_sPlusDelayed_8[0];
  assign lut62_4_I1 = core_sPlusDelayed_8[1];
  assign lut62_4_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_B_3[0] = lut62_4_O5;
    _zz_B_3[1] = lut62_4_O6;
    _zz_B_3[2] = ((_zz_B_2 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_4);
    _zz_B_3[3] = ((_zz_B_2 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_4);
    _zz_B_3[4] = ((_zz_B_2 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_4);
    _zz_B_3[5] = ((_zz_B_2 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_4);
    _zz_B_3[6] = ((_zz_B_2 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_4);
    _zz_B_3[7] = ((_zz_B_2 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_4);
    _zz_B_3[8] = ((_zz_B_2 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_4);
    _zz_B_3[9] = ((_zz_B_2 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_4);
    _zz_B_3[10] = ((_zz_B_2 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_4);
    _zz_B_3[11] = ((_zz_B_2 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_4);
    _zz_B_3[12] = ((_zz_B_2 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_4);
    _zz_B_3[13] = ((_zz_B_2 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_4);
    _zz_B_3[14] = ((_zz_B_2 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_4);
    _zz_B_3[15] = ((_zz_B_2 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_4);
    _zz_B_3[16] = ((_zz_B_2 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_4);
  end

  assign _zz_I3_5 = core_pairCodeStage2_8_1_regNextWhen[0];
  assign _zz_I4_5 = core_pairCodeStage2_8_1_regNextWhen[1];
  assign _zz_A_2 = (_zz_I3_5 ^ _zz_I4_5);
  assign lut62_5_I0 = core_sPlusDelayed_8[0];
  assign lut62_5_I1 = core_sPlusDelayed_8[1];
  assign lut62_5_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_A_3[0] = lut62_5_O5;
    _zz_A_3[1] = lut62_5_O6;
    _zz_A_3[2] = ((_zz_A_2 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_5);
    _zz_A_3[3] = ((_zz_A_2 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_5);
    _zz_A_3[4] = ((_zz_A_2 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_5);
    _zz_A_3[5] = ((_zz_A_2 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_5);
    _zz_A_3[6] = ((_zz_A_2 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_5);
    _zz_A_3[7] = ((_zz_A_2 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_5);
    _zz_A_3[8] = ((_zz_A_2 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_5);
    _zz_A_3[9] = ((_zz_A_2 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_5);
    _zz_A_3[10] = ((_zz_A_2 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_5);
    _zz_A_3[11] = ((_zz_A_2 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_5);
    _zz_A_3[12] = ((_zz_A_2 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_5);
    _zz_A_3[13] = ((_zz_A_2 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_5);
    _zz_A_3[14] = ((_zz_A_2 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_5);
    _zz_A_3[15] = ((_zz_A_2 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_5);
    _zz_A_3[16] = ((_zz_A_2 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_5);
  end

  assign _zz_I3_6 = core_pairCodeStage2_9_0_regNextWhen[0];
  assign _zz_I4_6 = core_pairCodeStage2_9_0_regNextWhen[1];
  assign _zz_C_5 = (_zz_I3_6 ^ _zz_I4_6);
  assign lut62_6_I0 = core_sPlusDelayed_9[0];
  assign lut62_6_I1 = core_sPlusDelayed_9[1];
  assign lut62_6_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_6[0] = lut62_6_O5;
    _zz_C_6[1] = lut62_6_O6;
    _zz_C_6[2] = ((_zz_C_5 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_6);
    _zz_C_6[3] = ((_zz_C_5 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_6);
    _zz_C_6[4] = ((_zz_C_5 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_6);
    _zz_C_6[5] = ((_zz_C_5 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_6);
    _zz_C_6[6] = ((_zz_C_5 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_6);
    _zz_C_6[7] = ((_zz_C_5 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_6);
    _zz_C_6[8] = ((_zz_C_5 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_6);
    _zz_C_6[9] = ((_zz_C_5 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_6);
    _zz_C_6[10] = ((_zz_C_5 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_6);
    _zz_C_6[11] = ((_zz_C_5 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_6);
    _zz_C_6[12] = ((_zz_C_5 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_6);
    _zz_C_6[13] = ((_zz_C_5 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_6);
    _zz_C_6[14] = ((_zz_C_5 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_6);
    _zz_C_6[15] = ((_zz_C_5 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_6);
    _zz_C_6[16] = ((_zz_C_5 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_6);
  end

  assign _zz_I3_7 = core_pairCodeStage2_9_1_regNextWhen[0];
  assign _zz_I4_7 = core_pairCodeStage2_9_1_regNextWhen[1];
  assign _zz_C_7 = (_zz_I3_7 ^ _zz_I4_7);
  assign lut62_7_I0 = core_sPlusDelayed_9[0];
  assign lut62_7_I1 = core_sPlusDelayed_9[1];
  assign lut62_7_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_8[0] = lut62_7_O5;
    _zz_C_8[1] = lut62_7_O6;
    _zz_C_8[2] = ((_zz_C_7 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_7);
    _zz_C_8[3] = ((_zz_C_7 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_7);
    _zz_C_8[4] = ((_zz_C_7 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_7);
    _zz_C_8[5] = ((_zz_C_7 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_7);
    _zz_C_8[6] = ((_zz_C_7 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_7);
    _zz_C_8[7] = ((_zz_C_7 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_7);
    _zz_C_8[8] = ((_zz_C_7 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_7);
    _zz_C_8[9] = ((_zz_C_7 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_7);
    _zz_C_8[10] = ((_zz_C_7 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_7);
    _zz_C_8[11] = ((_zz_C_7 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_7);
    _zz_C_8[12] = ((_zz_C_7 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_7);
    _zz_C_8[13] = ((_zz_C_7 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_7);
    _zz_C_8[14] = ((_zz_C_7 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_7);
    _zz_C_8[15] = ((_zz_C_7 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_7);
    _zz_C_8[16] = ((_zz_C_7 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_7);
  end

  assign core_dsps_0_0_B = _zz_B_66;
  assign core_dsps_0_0_A = {10'h0,_zz_A_66};
  assign core_dsps_0_0_C = {{10'h0,_zz_C_164},_zz_C_166};
  assign _zz_I3_8 = core_pairCodeStage2_2_0[0];
  assign _zz_I4_8 = core_pairCodeStage2_2_0[1];
  assign _zz_B_4 = (_zz_I3_8 ^ _zz_I4_8);
  assign lut62_8_I0 = core_sPlusStage2_2[0];
  assign lut62_8_I1 = core_sPlusStage2_2[1];
  assign lut62_8_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_B_5[0] = lut62_8_O5;
    _zz_B_5[1] = lut62_8_O6;
    _zz_B_5[2] = ((_zz_B_4 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_8);
    _zz_B_5[3] = ((_zz_B_4 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_8);
    _zz_B_5[4] = ((_zz_B_4 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_8);
    _zz_B_5[5] = ((_zz_B_4 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_8);
    _zz_B_5[6] = ((_zz_B_4 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_8);
    _zz_B_5[7] = ((_zz_B_4 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_8);
    _zz_B_5[8] = ((_zz_B_4 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_8);
    _zz_B_5[9] = ((_zz_B_4 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_8);
    _zz_B_5[10] = ((_zz_B_4 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_8);
    _zz_B_5[11] = ((_zz_B_4 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_8);
    _zz_B_5[12] = ((_zz_B_4 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_8);
    _zz_B_5[13] = ((_zz_B_4 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_8);
    _zz_B_5[14] = ((_zz_B_4 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_8);
    _zz_B_5[15] = ((_zz_B_4 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_8);
    _zz_B_5[16] = ((_zz_B_4 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_8);
  end

  assign _zz_I3_9 = core_pairCodeStage2_2_1[0];
  assign _zz_I4_9 = core_pairCodeStage2_2_1[1];
  assign _zz_A_4 = (_zz_I3_9 ^ _zz_I4_9);
  assign lut62_9_I0 = core_sPlusStage2_2[0];
  assign lut62_9_I1 = core_sPlusStage2_2[1];
  assign lut62_9_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_A_5[0] = lut62_9_O5;
    _zz_A_5[1] = lut62_9_O6;
    _zz_A_5[2] = ((_zz_A_4 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_9);
    _zz_A_5[3] = ((_zz_A_4 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_9);
    _zz_A_5[4] = ((_zz_A_4 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_9);
    _zz_A_5[5] = ((_zz_A_4 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_9);
    _zz_A_5[6] = ((_zz_A_4 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_9);
    _zz_A_5[7] = ((_zz_A_4 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_9);
    _zz_A_5[8] = ((_zz_A_4 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_9);
    _zz_A_5[9] = ((_zz_A_4 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_9);
    _zz_A_5[10] = ((_zz_A_4 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_9);
    _zz_A_5[11] = ((_zz_A_4 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_9);
    _zz_A_5[12] = ((_zz_A_4 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_9);
    _zz_A_5[13] = ((_zz_A_4 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_9);
    _zz_A_5[14] = ((_zz_A_4 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_9);
    _zz_A_5[15] = ((_zz_A_4 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_9);
    _zz_A_5[16] = ((_zz_A_4 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_9);
  end

  assign _zz_I3_10 = core_pairCodeStage2_3_0[0];
  assign _zz_I4_10 = core_pairCodeStage2_3_0[1];
  assign _zz_C_10 = (_zz_I3_10 ^ _zz_I4_10);
  assign lut62_10_I0 = core_sPlusStage2_3[0];
  assign lut62_10_I1 = core_sPlusStage2_3[1];
  assign lut62_10_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_11[0] = lut62_10_O5;
    _zz_C_11[1] = lut62_10_O6;
    _zz_C_11[2] = ((_zz_C_10 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_10);
    _zz_C_11[3] = ((_zz_C_10 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_10);
    _zz_C_11[4] = ((_zz_C_10 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_10);
    _zz_C_11[5] = ((_zz_C_10 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_10);
    _zz_C_11[6] = ((_zz_C_10 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_10);
    _zz_C_11[7] = ((_zz_C_10 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_10);
    _zz_C_11[8] = ((_zz_C_10 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_10);
    _zz_C_11[9] = ((_zz_C_10 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_10);
    _zz_C_11[10] = ((_zz_C_10 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_10);
    _zz_C_11[11] = ((_zz_C_10 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_10);
    _zz_C_11[12] = ((_zz_C_10 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_10);
    _zz_C_11[13] = ((_zz_C_10 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_10);
    _zz_C_11[14] = ((_zz_C_10 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_10);
    _zz_C_11[15] = ((_zz_C_10 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_10);
    _zz_C_11[16] = ((_zz_C_10 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_10);
  end

  assign _zz_I3_11 = core_pairCodeStage2_3_1[0];
  assign _zz_I4_11 = core_pairCodeStage2_3_1[1];
  assign _zz_C_12 = (_zz_I3_11 ^ _zz_I4_11);
  assign lut62_11_I0 = core_sPlusStage2_3[0];
  assign lut62_11_I1 = core_sPlusStage2_3[1];
  assign lut62_11_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_13[0] = lut62_11_O5;
    _zz_C_13[1] = lut62_11_O6;
    _zz_C_13[2] = ((_zz_C_12 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_11);
    _zz_C_13[3] = ((_zz_C_12 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_11);
    _zz_C_13[4] = ((_zz_C_12 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_11);
    _zz_C_13[5] = ((_zz_C_12 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_11);
    _zz_C_13[6] = ((_zz_C_12 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_11);
    _zz_C_13[7] = ((_zz_C_12 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_11);
    _zz_C_13[8] = ((_zz_C_12 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_11);
    _zz_C_13[9] = ((_zz_C_12 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_11);
    _zz_C_13[10] = ((_zz_C_12 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_11);
    _zz_C_13[11] = ((_zz_C_12 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_11);
    _zz_C_13[12] = ((_zz_C_12 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_11);
    _zz_C_13[13] = ((_zz_C_12 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_11);
    _zz_C_13[14] = ((_zz_C_12 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_11);
    _zz_C_13[15] = ((_zz_C_12 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_11);
    _zz_C_13[16] = ((_zz_C_12 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_11);
  end

  assign dsp58Simd_1_B = _zz_B_68;
  assign dsp58Simd_1_A = {10'h0,_zz_A_68};
  assign dsp58Simd_1_C = {{10'h0,_zz_C_168},_zz_C_170};
  assign _zz_I3_12 = core_pairCodeStage2_10_0_regNextWhen[0];
  assign _zz_I4_12 = core_pairCodeStage2_10_0_regNextWhen[1];
  assign _zz_B_6 = (_zz_I3_12 ^ _zz_I4_12);
  assign lut62_12_I0 = core_sPlusDelayed_10[0];
  assign lut62_12_I1 = core_sPlusDelayed_10[1];
  assign lut62_12_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_B_7[0] = lut62_12_O5;
    _zz_B_7[1] = lut62_12_O6;
    _zz_B_7[2] = ((_zz_B_6 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_12);
    _zz_B_7[3] = ((_zz_B_6 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_12);
    _zz_B_7[4] = ((_zz_B_6 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_12);
    _zz_B_7[5] = ((_zz_B_6 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_12);
    _zz_B_7[6] = ((_zz_B_6 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_12);
    _zz_B_7[7] = ((_zz_B_6 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_12);
    _zz_B_7[8] = ((_zz_B_6 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_12);
    _zz_B_7[9] = ((_zz_B_6 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_12);
    _zz_B_7[10] = ((_zz_B_6 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_12);
    _zz_B_7[11] = ((_zz_B_6 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_12);
    _zz_B_7[12] = ((_zz_B_6 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_12);
    _zz_B_7[13] = ((_zz_B_6 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_12);
    _zz_B_7[14] = ((_zz_B_6 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_12);
    _zz_B_7[15] = ((_zz_B_6 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_12);
    _zz_B_7[16] = ((_zz_B_6 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_12);
  end

  assign _zz_I3_13 = core_pairCodeStage2_10_1_regNextWhen[0];
  assign _zz_I4_13 = core_pairCodeStage2_10_1_regNextWhen[1];
  assign _zz_A_6 = (_zz_I3_13 ^ _zz_I4_13);
  assign lut62_13_I0 = core_sPlusDelayed_10[0];
  assign lut62_13_I1 = core_sPlusDelayed_10[1];
  assign lut62_13_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_A_7[0] = lut62_13_O5;
    _zz_A_7[1] = lut62_13_O6;
    _zz_A_7[2] = ((_zz_A_6 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_13);
    _zz_A_7[3] = ((_zz_A_6 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_13);
    _zz_A_7[4] = ((_zz_A_6 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_13);
    _zz_A_7[5] = ((_zz_A_6 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_13);
    _zz_A_7[6] = ((_zz_A_6 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_13);
    _zz_A_7[7] = ((_zz_A_6 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_13);
    _zz_A_7[8] = ((_zz_A_6 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_13);
    _zz_A_7[9] = ((_zz_A_6 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_13);
    _zz_A_7[10] = ((_zz_A_6 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_13);
    _zz_A_7[11] = ((_zz_A_6 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_13);
    _zz_A_7[12] = ((_zz_A_6 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_13);
    _zz_A_7[13] = ((_zz_A_6 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_13);
    _zz_A_7[14] = ((_zz_A_6 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_13);
    _zz_A_7[15] = ((_zz_A_6 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_13);
    _zz_A_7[16] = ((_zz_A_6 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_13);
  end

  assign _zz_I3_14 = core_pairCodeStage2_11_0_regNextWhen[0];
  assign _zz_I4_14 = core_pairCodeStage2_11_0_regNextWhen[1];
  assign _zz_C_15 = (_zz_I3_14 ^ _zz_I4_14);
  assign lut62_14_I0 = core_sPlusDelayed_11[0];
  assign lut62_14_I1 = core_sPlusDelayed_11[1];
  assign lut62_14_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_16[0] = lut62_14_O5;
    _zz_C_16[1] = lut62_14_O6;
    _zz_C_16[2] = ((_zz_C_15 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_14);
    _zz_C_16[3] = ((_zz_C_15 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_14);
    _zz_C_16[4] = ((_zz_C_15 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_14);
    _zz_C_16[5] = ((_zz_C_15 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_14);
    _zz_C_16[6] = ((_zz_C_15 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_14);
    _zz_C_16[7] = ((_zz_C_15 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_14);
    _zz_C_16[8] = ((_zz_C_15 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_14);
    _zz_C_16[9] = ((_zz_C_15 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_14);
    _zz_C_16[10] = ((_zz_C_15 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_14);
    _zz_C_16[11] = ((_zz_C_15 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_14);
    _zz_C_16[12] = ((_zz_C_15 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_14);
    _zz_C_16[13] = ((_zz_C_15 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_14);
    _zz_C_16[14] = ((_zz_C_15 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_14);
    _zz_C_16[15] = ((_zz_C_15 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_14);
    _zz_C_16[16] = ((_zz_C_15 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_14);
  end

  assign _zz_I3_15 = core_pairCodeStage2_11_1_regNextWhen[0];
  assign _zz_I4_15 = core_pairCodeStage2_11_1_regNextWhen[1];
  assign _zz_C_17 = (_zz_I3_15 ^ _zz_I4_15);
  assign lut62_15_I0 = core_sPlusDelayed_11[0];
  assign lut62_15_I1 = core_sPlusDelayed_11[1];
  assign lut62_15_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_18[0] = lut62_15_O5;
    _zz_C_18[1] = lut62_15_O6;
    _zz_C_18[2] = ((_zz_C_17 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_15);
    _zz_C_18[3] = ((_zz_C_17 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_15);
    _zz_C_18[4] = ((_zz_C_17 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_15);
    _zz_C_18[5] = ((_zz_C_17 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_15);
    _zz_C_18[6] = ((_zz_C_17 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_15);
    _zz_C_18[7] = ((_zz_C_17 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_15);
    _zz_C_18[8] = ((_zz_C_17 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_15);
    _zz_C_18[9] = ((_zz_C_17 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_15);
    _zz_C_18[10] = ((_zz_C_17 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_15);
    _zz_C_18[11] = ((_zz_C_17 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_15);
    _zz_C_18[12] = ((_zz_C_17 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_15);
    _zz_C_18[13] = ((_zz_C_17 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_15);
    _zz_C_18[14] = ((_zz_C_17 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_15);
    _zz_C_18[15] = ((_zz_C_17 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_15);
    _zz_C_18[16] = ((_zz_C_17 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_15);
  end

  assign core_dsps_0_1_B = _zz_B_70;
  assign core_dsps_0_1_A = {10'h0,_zz_A_70};
  assign core_dsps_0_1_C = {{10'h0,_zz_C_172},_zz_C_174};
  assign _zz_I3_16 = core_pairCodeStage2_4_0[0];
  assign _zz_I4_16 = core_pairCodeStage2_4_0[1];
  assign _zz_B_8 = (_zz_I3_16 ^ _zz_I4_16);
  assign lut62_16_I0 = core_sPlusStage2_4[0];
  assign lut62_16_I1 = core_sPlusStage2_4[1];
  assign lut62_16_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_B_9[0] = lut62_16_O5;
    _zz_B_9[1] = lut62_16_O6;
    _zz_B_9[2] = ((_zz_B_8 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_16);
    _zz_B_9[3] = ((_zz_B_8 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_16);
    _zz_B_9[4] = ((_zz_B_8 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_16);
    _zz_B_9[5] = ((_zz_B_8 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_16);
    _zz_B_9[6] = ((_zz_B_8 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_16);
    _zz_B_9[7] = ((_zz_B_8 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_16);
    _zz_B_9[8] = ((_zz_B_8 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_16);
    _zz_B_9[9] = ((_zz_B_8 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_16);
    _zz_B_9[10] = ((_zz_B_8 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_16);
    _zz_B_9[11] = ((_zz_B_8 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_16);
    _zz_B_9[12] = ((_zz_B_8 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_16);
    _zz_B_9[13] = ((_zz_B_8 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_16);
    _zz_B_9[14] = ((_zz_B_8 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_16);
    _zz_B_9[15] = ((_zz_B_8 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_16);
    _zz_B_9[16] = ((_zz_B_8 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_16);
  end

  assign _zz_I3_17 = core_pairCodeStage2_4_1[0];
  assign _zz_I4_17 = core_pairCodeStage2_4_1[1];
  assign _zz_A_8 = (_zz_I3_17 ^ _zz_I4_17);
  assign lut62_17_I0 = core_sPlusStage2_4[0];
  assign lut62_17_I1 = core_sPlusStage2_4[1];
  assign lut62_17_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_A_9[0] = lut62_17_O5;
    _zz_A_9[1] = lut62_17_O6;
    _zz_A_9[2] = ((_zz_A_8 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_17);
    _zz_A_9[3] = ((_zz_A_8 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_17);
    _zz_A_9[4] = ((_zz_A_8 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_17);
    _zz_A_9[5] = ((_zz_A_8 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_17);
    _zz_A_9[6] = ((_zz_A_8 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_17);
    _zz_A_9[7] = ((_zz_A_8 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_17);
    _zz_A_9[8] = ((_zz_A_8 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_17);
    _zz_A_9[9] = ((_zz_A_8 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_17);
    _zz_A_9[10] = ((_zz_A_8 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_17);
    _zz_A_9[11] = ((_zz_A_8 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_17);
    _zz_A_9[12] = ((_zz_A_8 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_17);
    _zz_A_9[13] = ((_zz_A_8 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_17);
    _zz_A_9[14] = ((_zz_A_8 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_17);
    _zz_A_9[15] = ((_zz_A_8 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_17);
    _zz_A_9[16] = ((_zz_A_8 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_17);
  end

  assign _zz_I3_18 = core_pairCodeStage2_5_0[0];
  assign _zz_I4_18 = core_pairCodeStage2_5_0[1];
  assign _zz_C_20 = (_zz_I3_18 ^ _zz_I4_18);
  assign lut62_18_I0 = core_sPlusStage2_5[0];
  assign lut62_18_I1 = core_sPlusStage2_5[1];
  assign lut62_18_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_21[0] = lut62_18_O5;
    _zz_C_21[1] = lut62_18_O6;
    _zz_C_21[2] = ((_zz_C_20 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_18);
    _zz_C_21[3] = ((_zz_C_20 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_18);
    _zz_C_21[4] = ((_zz_C_20 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_18);
    _zz_C_21[5] = ((_zz_C_20 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_18);
    _zz_C_21[6] = ((_zz_C_20 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_18);
    _zz_C_21[7] = ((_zz_C_20 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_18);
    _zz_C_21[8] = ((_zz_C_20 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_18);
    _zz_C_21[9] = ((_zz_C_20 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_18);
    _zz_C_21[10] = ((_zz_C_20 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_18);
    _zz_C_21[11] = ((_zz_C_20 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_18);
    _zz_C_21[12] = ((_zz_C_20 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_18);
    _zz_C_21[13] = ((_zz_C_20 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_18);
    _zz_C_21[14] = ((_zz_C_20 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_18);
    _zz_C_21[15] = ((_zz_C_20 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_18);
    _zz_C_21[16] = ((_zz_C_20 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_18);
  end

  assign _zz_I3_19 = core_pairCodeStage2_5_1[0];
  assign _zz_I4_19 = core_pairCodeStage2_5_1[1];
  assign _zz_C_22 = (_zz_I3_19 ^ _zz_I4_19);
  assign lut62_19_I0 = core_sPlusStage2_5[0];
  assign lut62_19_I1 = core_sPlusStage2_5[1];
  assign lut62_19_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_23[0] = lut62_19_O5;
    _zz_C_23[1] = lut62_19_O6;
    _zz_C_23[2] = ((_zz_C_22 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_19);
    _zz_C_23[3] = ((_zz_C_22 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_19);
    _zz_C_23[4] = ((_zz_C_22 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_19);
    _zz_C_23[5] = ((_zz_C_22 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_19);
    _zz_C_23[6] = ((_zz_C_22 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_19);
    _zz_C_23[7] = ((_zz_C_22 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_19);
    _zz_C_23[8] = ((_zz_C_22 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_19);
    _zz_C_23[9] = ((_zz_C_22 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_19);
    _zz_C_23[10] = ((_zz_C_22 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_19);
    _zz_C_23[11] = ((_zz_C_22 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_19);
    _zz_C_23[12] = ((_zz_C_22 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_19);
    _zz_C_23[13] = ((_zz_C_22 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_19);
    _zz_C_23[14] = ((_zz_C_22 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_19);
    _zz_C_23[15] = ((_zz_C_22 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_19);
    _zz_C_23[16] = ((_zz_C_22 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_19);
  end

  assign dsp58Simd_2_B = _zz_B_72;
  assign dsp58Simd_2_A = {10'h0,_zz_A_72};
  assign dsp58Simd_2_C = {{10'h0,_zz_C_176},_zz_C_178};
  assign _zz_I3_20 = core_pairCodeStage2_12_0_regNextWhen[0];
  assign _zz_I4_20 = core_pairCodeStage2_12_0_regNextWhen[1];
  assign _zz_B_10 = (_zz_I3_20 ^ _zz_I4_20);
  assign lut62_20_I0 = core_sPlusDelayed_12[0];
  assign lut62_20_I1 = core_sPlusDelayed_12[1];
  assign lut62_20_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_B_11[0] = lut62_20_O5;
    _zz_B_11[1] = lut62_20_O6;
    _zz_B_11[2] = ((_zz_B_10 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_20);
    _zz_B_11[3] = ((_zz_B_10 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_20);
    _zz_B_11[4] = ((_zz_B_10 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_20);
    _zz_B_11[5] = ((_zz_B_10 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_20);
    _zz_B_11[6] = ((_zz_B_10 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_20);
    _zz_B_11[7] = ((_zz_B_10 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_20);
    _zz_B_11[8] = ((_zz_B_10 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_20);
    _zz_B_11[9] = ((_zz_B_10 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_20);
    _zz_B_11[10] = ((_zz_B_10 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_20);
    _zz_B_11[11] = ((_zz_B_10 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_20);
    _zz_B_11[12] = ((_zz_B_10 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_20);
    _zz_B_11[13] = ((_zz_B_10 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_20);
    _zz_B_11[14] = ((_zz_B_10 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_20);
    _zz_B_11[15] = ((_zz_B_10 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_20);
    _zz_B_11[16] = ((_zz_B_10 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_20);
  end

  assign _zz_I3_21 = core_pairCodeStage2_12_1_regNextWhen[0];
  assign _zz_I4_21 = core_pairCodeStage2_12_1_regNextWhen[1];
  assign _zz_A_10 = (_zz_I3_21 ^ _zz_I4_21);
  assign lut62_21_I0 = core_sPlusDelayed_12[0];
  assign lut62_21_I1 = core_sPlusDelayed_12[1];
  assign lut62_21_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_A_11[0] = lut62_21_O5;
    _zz_A_11[1] = lut62_21_O6;
    _zz_A_11[2] = ((_zz_A_10 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_21);
    _zz_A_11[3] = ((_zz_A_10 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_21);
    _zz_A_11[4] = ((_zz_A_10 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_21);
    _zz_A_11[5] = ((_zz_A_10 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_21);
    _zz_A_11[6] = ((_zz_A_10 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_21);
    _zz_A_11[7] = ((_zz_A_10 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_21);
    _zz_A_11[8] = ((_zz_A_10 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_21);
    _zz_A_11[9] = ((_zz_A_10 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_21);
    _zz_A_11[10] = ((_zz_A_10 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_21);
    _zz_A_11[11] = ((_zz_A_10 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_21);
    _zz_A_11[12] = ((_zz_A_10 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_21);
    _zz_A_11[13] = ((_zz_A_10 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_21);
    _zz_A_11[14] = ((_zz_A_10 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_21);
    _zz_A_11[15] = ((_zz_A_10 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_21);
    _zz_A_11[16] = ((_zz_A_10 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_21);
  end

  assign _zz_I3_22 = core_pairCodeStage2_13_0_regNextWhen[0];
  assign _zz_I4_22 = core_pairCodeStage2_13_0_regNextWhen[1];
  assign _zz_C_25 = (_zz_I3_22 ^ _zz_I4_22);
  assign lut62_22_I0 = core_sPlusDelayed_13[0];
  assign lut62_22_I1 = core_sPlusDelayed_13[1];
  assign lut62_22_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_26[0] = lut62_22_O5;
    _zz_C_26[1] = lut62_22_O6;
    _zz_C_26[2] = ((_zz_C_25 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_22);
    _zz_C_26[3] = ((_zz_C_25 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_22);
    _zz_C_26[4] = ((_zz_C_25 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_22);
    _zz_C_26[5] = ((_zz_C_25 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_22);
    _zz_C_26[6] = ((_zz_C_25 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_22);
    _zz_C_26[7] = ((_zz_C_25 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_22);
    _zz_C_26[8] = ((_zz_C_25 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_22);
    _zz_C_26[9] = ((_zz_C_25 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_22);
    _zz_C_26[10] = ((_zz_C_25 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_22);
    _zz_C_26[11] = ((_zz_C_25 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_22);
    _zz_C_26[12] = ((_zz_C_25 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_22);
    _zz_C_26[13] = ((_zz_C_25 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_22);
    _zz_C_26[14] = ((_zz_C_25 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_22);
    _zz_C_26[15] = ((_zz_C_25 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_22);
    _zz_C_26[16] = ((_zz_C_25 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_22);
  end

  assign _zz_I3_23 = core_pairCodeStage2_13_1_regNextWhen[0];
  assign _zz_I4_23 = core_pairCodeStage2_13_1_regNextWhen[1];
  assign _zz_C_27 = (_zz_I3_23 ^ _zz_I4_23);
  assign lut62_23_I0 = core_sPlusDelayed_13[0];
  assign lut62_23_I1 = core_sPlusDelayed_13[1];
  assign lut62_23_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_28[0] = lut62_23_O5;
    _zz_C_28[1] = lut62_23_O6;
    _zz_C_28[2] = ((_zz_C_27 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_23);
    _zz_C_28[3] = ((_zz_C_27 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_23);
    _zz_C_28[4] = ((_zz_C_27 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_23);
    _zz_C_28[5] = ((_zz_C_27 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_23);
    _zz_C_28[6] = ((_zz_C_27 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_23);
    _zz_C_28[7] = ((_zz_C_27 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_23);
    _zz_C_28[8] = ((_zz_C_27 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_23);
    _zz_C_28[9] = ((_zz_C_27 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_23);
    _zz_C_28[10] = ((_zz_C_27 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_23);
    _zz_C_28[11] = ((_zz_C_27 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_23);
    _zz_C_28[12] = ((_zz_C_27 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_23);
    _zz_C_28[13] = ((_zz_C_27 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_23);
    _zz_C_28[14] = ((_zz_C_27 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_23);
    _zz_C_28[15] = ((_zz_C_27 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_23);
    _zz_C_28[16] = ((_zz_C_27 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_23);
  end

  assign core_dsps_0_2_B = _zz_B_74;
  assign core_dsps_0_2_A = {10'h0,_zz_A_74};
  assign core_dsps_0_2_C = {{10'h0,_zz_C_180},_zz_C_182};
  assign _zz_I3_24 = core_pairCodeStage2_6_0[0];
  assign _zz_I4_24 = core_pairCodeStage2_6_0[1];
  assign _zz_B_12 = (_zz_I3_24 ^ _zz_I4_24);
  assign lut62_24_I0 = core_sPlusStage2_6[0];
  assign lut62_24_I1 = core_sPlusStage2_6[1];
  assign lut62_24_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_B_13[0] = lut62_24_O5;
    _zz_B_13[1] = lut62_24_O6;
    _zz_B_13[2] = ((_zz_B_12 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_24);
    _zz_B_13[3] = ((_zz_B_12 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_24);
    _zz_B_13[4] = ((_zz_B_12 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_24);
    _zz_B_13[5] = ((_zz_B_12 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_24);
    _zz_B_13[6] = ((_zz_B_12 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_24);
    _zz_B_13[7] = ((_zz_B_12 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_24);
    _zz_B_13[8] = ((_zz_B_12 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_24);
    _zz_B_13[9] = ((_zz_B_12 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_24);
    _zz_B_13[10] = ((_zz_B_12 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_24);
    _zz_B_13[11] = ((_zz_B_12 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_24);
    _zz_B_13[12] = ((_zz_B_12 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_24);
    _zz_B_13[13] = ((_zz_B_12 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_24);
    _zz_B_13[14] = ((_zz_B_12 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_24);
    _zz_B_13[15] = ((_zz_B_12 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_24);
    _zz_B_13[16] = ((_zz_B_12 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_24);
  end

  assign _zz_I3_25 = core_pairCodeStage2_6_1[0];
  assign _zz_I4_25 = core_pairCodeStage2_6_1[1];
  assign _zz_A_12 = (_zz_I3_25 ^ _zz_I4_25);
  assign lut62_25_I0 = core_sPlusStage2_6[0];
  assign lut62_25_I1 = core_sPlusStage2_6[1];
  assign lut62_25_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_A_13[0] = lut62_25_O5;
    _zz_A_13[1] = lut62_25_O6;
    _zz_A_13[2] = ((_zz_A_12 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_25);
    _zz_A_13[3] = ((_zz_A_12 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_25);
    _zz_A_13[4] = ((_zz_A_12 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_25);
    _zz_A_13[5] = ((_zz_A_12 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_25);
    _zz_A_13[6] = ((_zz_A_12 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_25);
    _zz_A_13[7] = ((_zz_A_12 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_25);
    _zz_A_13[8] = ((_zz_A_12 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_25);
    _zz_A_13[9] = ((_zz_A_12 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_25);
    _zz_A_13[10] = ((_zz_A_12 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_25);
    _zz_A_13[11] = ((_zz_A_12 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_25);
    _zz_A_13[12] = ((_zz_A_12 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_25);
    _zz_A_13[13] = ((_zz_A_12 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_25);
    _zz_A_13[14] = ((_zz_A_12 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_25);
    _zz_A_13[15] = ((_zz_A_12 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_25);
    _zz_A_13[16] = ((_zz_A_12 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_25);
  end

  assign _zz_I3_26 = core_pairCodeStage2_7_0[0];
  assign _zz_I4_26 = core_pairCodeStage2_7_0[1];
  assign _zz_C_30 = (_zz_I3_26 ^ _zz_I4_26);
  assign lut62_26_I0 = core_sPlusStage2_7[0];
  assign lut62_26_I1 = core_sPlusStage2_7[1];
  assign lut62_26_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_31[0] = lut62_26_O5;
    _zz_C_31[1] = lut62_26_O6;
    _zz_C_31[2] = ((_zz_C_30 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_26);
    _zz_C_31[3] = ((_zz_C_30 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_26);
    _zz_C_31[4] = ((_zz_C_30 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_26);
    _zz_C_31[5] = ((_zz_C_30 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_26);
    _zz_C_31[6] = ((_zz_C_30 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_26);
    _zz_C_31[7] = ((_zz_C_30 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_26);
    _zz_C_31[8] = ((_zz_C_30 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_26);
    _zz_C_31[9] = ((_zz_C_30 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_26);
    _zz_C_31[10] = ((_zz_C_30 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_26);
    _zz_C_31[11] = ((_zz_C_30 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_26);
    _zz_C_31[12] = ((_zz_C_30 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_26);
    _zz_C_31[13] = ((_zz_C_30 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_26);
    _zz_C_31[14] = ((_zz_C_30 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_26);
    _zz_C_31[15] = ((_zz_C_30 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_26);
    _zz_C_31[16] = ((_zz_C_30 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_26);
  end

  assign _zz_I3_27 = core_pairCodeStage2_7_1[0];
  assign _zz_I4_27 = core_pairCodeStage2_7_1[1];
  assign _zz_C_32 = (_zz_I3_27 ^ _zz_I4_27);
  assign lut62_27_I0 = core_sPlusStage2_7[0];
  assign lut62_27_I1 = core_sPlusStage2_7[1];
  assign lut62_27_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_33[0] = lut62_27_O5;
    _zz_C_33[1] = lut62_27_O6;
    _zz_C_33[2] = ((_zz_C_32 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_27);
    _zz_C_33[3] = ((_zz_C_32 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_27);
    _zz_C_33[4] = ((_zz_C_32 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_27);
    _zz_C_33[5] = ((_zz_C_32 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_27);
    _zz_C_33[6] = ((_zz_C_32 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_27);
    _zz_C_33[7] = ((_zz_C_32 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_27);
    _zz_C_33[8] = ((_zz_C_32 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_27);
    _zz_C_33[9] = ((_zz_C_32 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_27);
    _zz_C_33[10] = ((_zz_C_32 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_27);
    _zz_C_33[11] = ((_zz_C_32 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_27);
    _zz_C_33[12] = ((_zz_C_32 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_27);
    _zz_C_33[13] = ((_zz_C_32 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_27);
    _zz_C_33[14] = ((_zz_C_32 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_27);
    _zz_C_33[15] = ((_zz_C_32 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_27);
    _zz_C_33[16] = ((_zz_C_32 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_27);
  end

  assign dsp58Simd_3_B = _zz_B_76;
  assign dsp58Simd_3_A = {10'h0,_zz_A_76};
  assign dsp58Simd_3_C = {{10'h0,_zz_C_184},_zz_C_186};
  assign _zz_I3_28 = core_pairCodeStage2_14_0_regNextWhen[0];
  assign _zz_I4_28 = core_pairCodeStage2_14_0_regNextWhen[1];
  assign _zz_B_14 = (_zz_I3_28 ^ _zz_I4_28);
  assign lut62_28_I0 = core_sPlusDelayed_14[0];
  assign lut62_28_I1 = core_sPlusDelayed_14[1];
  assign lut62_28_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_B_15[0] = lut62_28_O5;
    _zz_B_15[1] = lut62_28_O6;
    _zz_B_15[2] = ((_zz_B_14 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_28);
    _zz_B_15[3] = ((_zz_B_14 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_28);
    _zz_B_15[4] = ((_zz_B_14 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_28);
    _zz_B_15[5] = ((_zz_B_14 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_28);
    _zz_B_15[6] = ((_zz_B_14 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_28);
    _zz_B_15[7] = ((_zz_B_14 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_28);
    _zz_B_15[8] = ((_zz_B_14 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_28);
    _zz_B_15[9] = ((_zz_B_14 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_28);
    _zz_B_15[10] = ((_zz_B_14 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_28);
    _zz_B_15[11] = ((_zz_B_14 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_28);
    _zz_B_15[12] = ((_zz_B_14 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_28);
    _zz_B_15[13] = ((_zz_B_14 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_28);
    _zz_B_15[14] = ((_zz_B_14 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_28);
    _zz_B_15[15] = ((_zz_B_14 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_28);
    _zz_B_15[16] = ((_zz_B_14 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_28);
  end

  assign _zz_I3_29 = core_pairCodeStage2_14_1_regNextWhen[0];
  assign _zz_I4_29 = core_pairCodeStage2_14_1_regNextWhen[1];
  assign _zz_A_14 = (_zz_I3_29 ^ _zz_I4_29);
  assign lut62_29_I0 = core_sPlusDelayed_14[0];
  assign lut62_29_I1 = core_sPlusDelayed_14[1];
  assign lut62_29_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_A_15[0] = lut62_29_O5;
    _zz_A_15[1] = lut62_29_O6;
    _zz_A_15[2] = ((_zz_A_14 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_29);
    _zz_A_15[3] = ((_zz_A_14 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_29);
    _zz_A_15[4] = ((_zz_A_14 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_29);
    _zz_A_15[5] = ((_zz_A_14 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_29);
    _zz_A_15[6] = ((_zz_A_14 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_29);
    _zz_A_15[7] = ((_zz_A_14 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_29);
    _zz_A_15[8] = ((_zz_A_14 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_29);
    _zz_A_15[9] = ((_zz_A_14 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_29);
    _zz_A_15[10] = ((_zz_A_14 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_29);
    _zz_A_15[11] = ((_zz_A_14 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_29);
    _zz_A_15[12] = ((_zz_A_14 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_29);
    _zz_A_15[13] = ((_zz_A_14 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_29);
    _zz_A_15[14] = ((_zz_A_14 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_29);
    _zz_A_15[15] = ((_zz_A_14 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_29);
    _zz_A_15[16] = ((_zz_A_14 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_29);
  end

  assign _zz_I3_30 = core_pairCodeStage2_15_0_regNextWhen[0];
  assign _zz_I4_30 = core_pairCodeStage2_15_0_regNextWhen[1];
  assign _zz_C_35 = (_zz_I3_30 ^ _zz_I4_30);
  assign lut62_30_I0 = core_sPlusDelayed_15[0];
  assign lut62_30_I1 = core_sPlusDelayed_15[1];
  assign lut62_30_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_36[0] = lut62_30_O5;
    _zz_C_36[1] = lut62_30_O6;
    _zz_C_36[2] = ((_zz_C_35 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_30);
    _zz_C_36[3] = ((_zz_C_35 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_30);
    _zz_C_36[4] = ((_zz_C_35 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_30);
    _zz_C_36[5] = ((_zz_C_35 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_30);
    _zz_C_36[6] = ((_zz_C_35 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_30);
    _zz_C_36[7] = ((_zz_C_35 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_30);
    _zz_C_36[8] = ((_zz_C_35 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_30);
    _zz_C_36[9] = ((_zz_C_35 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_30);
    _zz_C_36[10] = ((_zz_C_35 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_30);
    _zz_C_36[11] = ((_zz_C_35 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_30);
    _zz_C_36[12] = ((_zz_C_35 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_30);
    _zz_C_36[13] = ((_zz_C_35 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_30);
    _zz_C_36[14] = ((_zz_C_35 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_30);
    _zz_C_36[15] = ((_zz_C_35 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_30);
    _zz_C_36[16] = ((_zz_C_35 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_30);
  end

  assign _zz_I3_31 = core_pairCodeStage2_15_1_regNextWhen[0];
  assign _zz_I4_31 = core_pairCodeStage2_15_1_regNextWhen[1];
  assign _zz_C_37 = (_zz_I3_31 ^ _zz_I4_31);
  assign lut62_31_I0 = core_sPlusDelayed_15[0];
  assign lut62_31_I1 = core_sPlusDelayed_15[1];
  assign lut62_31_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_38[0] = lut62_31_O5;
    _zz_C_38[1] = lut62_31_O6;
    _zz_C_38[2] = ((_zz_C_37 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_31);
    _zz_C_38[3] = ((_zz_C_37 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_31);
    _zz_C_38[4] = ((_zz_C_37 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_31);
    _zz_C_38[5] = ((_zz_C_37 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_31);
    _zz_C_38[6] = ((_zz_C_37 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_31);
    _zz_C_38[7] = ((_zz_C_37 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_31);
    _zz_C_38[8] = ((_zz_C_37 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_31);
    _zz_C_38[9] = ((_zz_C_37 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_31);
    _zz_C_38[10] = ((_zz_C_37 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_31);
    _zz_C_38[11] = ((_zz_C_37 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_31);
    _zz_C_38[12] = ((_zz_C_37 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_31);
    _zz_C_38[13] = ((_zz_C_37 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_31);
    _zz_C_38[14] = ((_zz_C_37 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_31);
    _zz_C_38[15] = ((_zz_C_37 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_31);
    _zz_C_38[16] = ((_zz_C_37 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_31);
  end

  assign core_dsps_0_3_B = _zz_B_78;
  assign core_dsps_0_3_A = {10'h0,_zz_A_78};
  assign core_dsps_0_3_C = {{10'h0,_zz_C_188},_zz_C_190};
  assign _zz_I3_32 = core_pairCodeStage2_0_2[0];
  assign _zz_I4_32 = core_pairCodeStage2_0_2[1];
  assign _zz_B_16 = (_zz_I3_32 ^ _zz_I4_32);
  assign lut62_32_I0 = core_sPlusStage2_0[0];
  assign lut62_32_I1 = core_sPlusStage2_0[1];
  assign lut62_32_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_B_17[0] = lut62_32_O5;
    _zz_B_17[1] = lut62_32_O6;
    _zz_B_17[2] = ((_zz_B_16 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_32);
    _zz_B_17[3] = ((_zz_B_16 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_32);
    _zz_B_17[4] = ((_zz_B_16 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_32);
    _zz_B_17[5] = ((_zz_B_16 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_32);
    _zz_B_17[6] = ((_zz_B_16 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_32);
    _zz_B_17[7] = ((_zz_B_16 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_32);
    _zz_B_17[8] = ((_zz_B_16 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_32);
    _zz_B_17[9] = ((_zz_B_16 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_32);
    _zz_B_17[10] = ((_zz_B_16 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_32);
    _zz_B_17[11] = ((_zz_B_16 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_32);
    _zz_B_17[12] = ((_zz_B_16 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_32);
    _zz_B_17[13] = ((_zz_B_16 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_32);
    _zz_B_17[14] = ((_zz_B_16 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_32);
    _zz_B_17[15] = ((_zz_B_16 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_32);
    _zz_B_17[16] = ((_zz_B_16 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_32);
  end

  assign _zz_I3_33 = core_pairCodeStage2_0_3[0];
  assign _zz_I4_33 = core_pairCodeStage2_0_3[1];
  assign _zz_A_16 = (_zz_I3_33 ^ _zz_I4_33);
  assign lut62_33_I0 = core_sPlusStage2_0[0];
  assign lut62_33_I1 = core_sPlusStage2_0[1];
  assign lut62_33_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_A_17[0] = lut62_33_O5;
    _zz_A_17[1] = lut62_33_O6;
    _zz_A_17[2] = ((_zz_A_16 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_33);
    _zz_A_17[3] = ((_zz_A_16 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_33);
    _zz_A_17[4] = ((_zz_A_16 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_33);
    _zz_A_17[5] = ((_zz_A_16 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_33);
    _zz_A_17[6] = ((_zz_A_16 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_33);
    _zz_A_17[7] = ((_zz_A_16 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_33);
    _zz_A_17[8] = ((_zz_A_16 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_33);
    _zz_A_17[9] = ((_zz_A_16 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_33);
    _zz_A_17[10] = ((_zz_A_16 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_33);
    _zz_A_17[11] = ((_zz_A_16 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_33);
    _zz_A_17[12] = ((_zz_A_16 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_33);
    _zz_A_17[13] = ((_zz_A_16 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_33);
    _zz_A_17[14] = ((_zz_A_16 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_33);
    _zz_A_17[15] = ((_zz_A_16 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_33);
    _zz_A_17[16] = ((_zz_A_16 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_33);
  end

  assign _zz_I3_34 = core_pairCodeStage2_1_2[0];
  assign _zz_I4_34 = core_pairCodeStage2_1_2[1];
  assign _zz_C_40 = (_zz_I3_34 ^ _zz_I4_34);
  assign lut62_34_I0 = core_sPlusStage2_1[0];
  assign lut62_34_I1 = core_sPlusStage2_1[1];
  assign lut62_34_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_41[0] = lut62_34_O5;
    _zz_C_41[1] = lut62_34_O6;
    _zz_C_41[2] = ((_zz_C_40 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_34);
    _zz_C_41[3] = ((_zz_C_40 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_34);
    _zz_C_41[4] = ((_zz_C_40 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_34);
    _zz_C_41[5] = ((_zz_C_40 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_34);
    _zz_C_41[6] = ((_zz_C_40 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_34);
    _zz_C_41[7] = ((_zz_C_40 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_34);
    _zz_C_41[8] = ((_zz_C_40 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_34);
    _zz_C_41[9] = ((_zz_C_40 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_34);
    _zz_C_41[10] = ((_zz_C_40 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_34);
    _zz_C_41[11] = ((_zz_C_40 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_34);
    _zz_C_41[12] = ((_zz_C_40 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_34);
    _zz_C_41[13] = ((_zz_C_40 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_34);
    _zz_C_41[14] = ((_zz_C_40 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_34);
    _zz_C_41[15] = ((_zz_C_40 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_34);
    _zz_C_41[16] = ((_zz_C_40 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_34);
  end

  assign _zz_I3_35 = core_pairCodeStage2_1_3[0];
  assign _zz_I4_35 = core_pairCodeStage2_1_3[1];
  assign _zz_C_42 = (_zz_I3_35 ^ _zz_I4_35);
  assign lut62_35_I0 = core_sPlusStage2_1[0];
  assign lut62_35_I1 = core_sPlusStage2_1[1];
  assign lut62_35_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_43[0] = lut62_35_O5;
    _zz_C_43[1] = lut62_35_O6;
    _zz_C_43[2] = ((_zz_C_42 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_35);
    _zz_C_43[3] = ((_zz_C_42 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_35);
    _zz_C_43[4] = ((_zz_C_42 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_35);
    _zz_C_43[5] = ((_zz_C_42 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_35);
    _zz_C_43[6] = ((_zz_C_42 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_35);
    _zz_C_43[7] = ((_zz_C_42 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_35);
    _zz_C_43[8] = ((_zz_C_42 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_35);
    _zz_C_43[9] = ((_zz_C_42 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_35);
    _zz_C_43[10] = ((_zz_C_42 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_35);
    _zz_C_43[11] = ((_zz_C_42 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_35);
    _zz_C_43[12] = ((_zz_C_42 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_35);
    _zz_C_43[13] = ((_zz_C_42 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_35);
    _zz_C_43[14] = ((_zz_C_42 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_35);
    _zz_C_43[15] = ((_zz_C_42 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_35);
    _zz_C_43[16] = ((_zz_C_42 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_35);
  end

  assign dsp58Simd_4_B = _zz_B_80;
  assign dsp58Simd_4_A = {10'h0,_zz_A_80};
  assign dsp58Simd_4_C = {{10'h0,_zz_C_192},_zz_C_194};
  assign _zz_I3_36 = core_pairCodeStage2_8_2_regNextWhen[0];
  assign _zz_I4_36 = core_pairCodeStage2_8_2_regNextWhen[1];
  assign _zz_B_18 = (_zz_I3_36 ^ _zz_I4_36);
  assign lut62_36_I0 = core_sPlusDelayed_8[0];
  assign lut62_36_I1 = core_sPlusDelayed_8[1];
  assign lut62_36_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_B_19[0] = lut62_36_O5;
    _zz_B_19[1] = lut62_36_O6;
    _zz_B_19[2] = ((_zz_B_18 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_36);
    _zz_B_19[3] = ((_zz_B_18 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_36);
    _zz_B_19[4] = ((_zz_B_18 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_36);
    _zz_B_19[5] = ((_zz_B_18 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_36);
    _zz_B_19[6] = ((_zz_B_18 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_36);
    _zz_B_19[7] = ((_zz_B_18 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_36);
    _zz_B_19[8] = ((_zz_B_18 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_36);
    _zz_B_19[9] = ((_zz_B_18 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_36);
    _zz_B_19[10] = ((_zz_B_18 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_36);
    _zz_B_19[11] = ((_zz_B_18 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_36);
    _zz_B_19[12] = ((_zz_B_18 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_36);
    _zz_B_19[13] = ((_zz_B_18 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_36);
    _zz_B_19[14] = ((_zz_B_18 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_36);
    _zz_B_19[15] = ((_zz_B_18 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_36);
    _zz_B_19[16] = ((_zz_B_18 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_36);
  end

  assign _zz_I3_37 = core_pairCodeStage2_8_3_regNextWhen[0];
  assign _zz_I4_37 = core_pairCodeStage2_8_3_regNextWhen[1];
  assign _zz_A_18 = (_zz_I3_37 ^ _zz_I4_37);
  assign lut62_37_I0 = core_sPlusDelayed_8[0];
  assign lut62_37_I1 = core_sPlusDelayed_8[1];
  assign lut62_37_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_A_19[0] = lut62_37_O5;
    _zz_A_19[1] = lut62_37_O6;
    _zz_A_19[2] = ((_zz_A_18 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_37);
    _zz_A_19[3] = ((_zz_A_18 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_37);
    _zz_A_19[4] = ((_zz_A_18 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_37);
    _zz_A_19[5] = ((_zz_A_18 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_37);
    _zz_A_19[6] = ((_zz_A_18 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_37);
    _zz_A_19[7] = ((_zz_A_18 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_37);
    _zz_A_19[8] = ((_zz_A_18 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_37);
    _zz_A_19[9] = ((_zz_A_18 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_37);
    _zz_A_19[10] = ((_zz_A_18 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_37);
    _zz_A_19[11] = ((_zz_A_18 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_37);
    _zz_A_19[12] = ((_zz_A_18 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_37);
    _zz_A_19[13] = ((_zz_A_18 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_37);
    _zz_A_19[14] = ((_zz_A_18 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_37);
    _zz_A_19[15] = ((_zz_A_18 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_37);
    _zz_A_19[16] = ((_zz_A_18 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_37);
  end

  assign _zz_I3_38 = core_pairCodeStage2_9_2_regNextWhen[0];
  assign _zz_I4_38 = core_pairCodeStage2_9_2_regNextWhen[1];
  assign _zz_C_45 = (_zz_I3_38 ^ _zz_I4_38);
  assign lut62_38_I0 = core_sPlusDelayed_9[0];
  assign lut62_38_I1 = core_sPlusDelayed_9[1];
  assign lut62_38_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_46[0] = lut62_38_O5;
    _zz_C_46[1] = lut62_38_O6;
    _zz_C_46[2] = ((_zz_C_45 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_38);
    _zz_C_46[3] = ((_zz_C_45 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_38);
    _zz_C_46[4] = ((_zz_C_45 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_38);
    _zz_C_46[5] = ((_zz_C_45 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_38);
    _zz_C_46[6] = ((_zz_C_45 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_38);
    _zz_C_46[7] = ((_zz_C_45 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_38);
    _zz_C_46[8] = ((_zz_C_45 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_38);
    _zz_C_46[9] = ((_zz_C_45 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_38);
    _zz_C_46[10] = ((_zz_C_45 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_38);
    _zz_C_46[11] = ((_zz_C_45 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_38);
    _zz_C_46[12] = ((_zz_C_45 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_38);
    _zz_C_46[13] = ((_zz_C_45 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_38);
    _zz_C_46[14] = ((_zz_C_45 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_38);
    _zz_C_46[15] = ((_zz_C_45 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_38);
    _zz_C_46[16] = ((_zz_C_45 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_38);
  end

  assign _zz_I3_39 = core_pairCodeStage2_9_3_regNextWhen[0];
  assign _zz_I4_39 = core_pairCodeStage2_9_3_regNextWhen[1];
  assign _zz_C_47 = (_zz_I3_39 ^ _zz_I4_39);
  assign lut62_39_I0 = core_sPlusDelayed_9[0];
  assign lut62_39_I1 = core_sPlusDelayed_9[1];
  assign lut62_39_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_48[0] = lut62_39_O5;
    _zz_C_48[1] = lut62_39_O6;
    _zz_C_48[2] = ((_zz_C_47 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_39);
    _zz_C_48[3] = ((_zz_C_47 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_39);
    _zz_C_48[4] = ((_zz_C_47 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_39);
    _zz_C_48[5] = ((_zz_C_47 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_39);
    _zz_C_48[6] = ((_zz_C_47 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_39);
    _zz_C_48[7] = ((_zz_C_47 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_39);
    _zz_C_48[8] = ((_zz_C_47 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_39);
    _zz_C_48[9] = ((_zz_C_47 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_39);
    _zz_C_48[10] = ((_zz_C_47 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_39);
    _zz_C_48[11] = ((_zz_C_47 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_39);
    _zz_C_48[12] = ((_zz_C_47 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_39);
    _zz_C_48[13] = ((_zz_C_47 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_39);
    _zz_C_48[14] = ((_zz_C_47 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_39);
    _zz_C_48[15] = ((_zz_C_47 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_39);
    _zz_C_48[16] = ((_zz_C_47 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_39);
  end

  assign core_dsps_1_0_B = _zz_B_82;
  assign core_dsps_1_0_A = {10'h0,_zz_A_82};
  assign core_dsps_1_0_C = {{10'h0,_zz_C_196},_zz_C_198};
  assign _zz_I3_40 = core_pairCodeStage2_2_2[0];
  assign _zz_I4_40 = core_pairCodeStage2_2_2[1];
  assign _zz_B_20 = (_zz_I3_40 ^ _zz_I4_40);
  assign lut62_40_I0 = core_sPlusStage2_2[0];
  assign lut62_40_I1 = core_sPlusStage2_2[1];
  assign lut62_40_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_B_21[0] = lut62_40_O5;
    _zz_B_21[1] = lut62_40_O6;
    _zz_B_21[2] = ((_zz_B_20 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_40);
    _zz_B_21[3] = ((_zz_B_20 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_40);
    _zz_B_21[4] = ((_zz_B_20 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_40);
    _zz_B_21[5] = ((_zz_B_20 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_40);
    _zz_B_21[6] = ((_zz_B_20 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_40);
    _zz_B_21[7] = ((_zz_B_20 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_40);
    _zz_B_21[8] = ((_zz_B_20 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_40);
    _zz_B_21[9] = ((_zz_B_20 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_40);
    _zz_B_21[10] = ((_zz_B_20 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_40);
    _zz_B_21[11] = ((_zz_B_20 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_40);
    _zz_B_21[12] = ((_zz_B_20 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_40);
    _zz_B_21[13] = ((_zz_B_20 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_40);
    _zz_B_21[14] = ((_zz_B_20 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_40);
    _zz_B_21[15] = ((_zz_B_20 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_40);
    _zz_B_21[16] = ((_zz_B_20 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_40);
  end

  assign _zz_I3_41 = core_pairCodeStage2_2_3[0];
  assign _zz_I4_41 = core_pairCodeStage2_2_3[1];
  assign _zz_A_20 = (_zz_I3_41 ^ _zz_I4_41);
  assign lut62_41_I0 = core_sPlusStage2_2[0];
  assign lut62_41_I1 = core_sPlusStage2_2[1];
  assign lut62_41_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_A_21[0] = lut62_41_O5;
    _zz_A_21[1] = lut62_41_O6;
    _zz_A_21[2] = ((_zz_A_20 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_41);
    _zz_A_21[3] = ((_zz_A_20 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_41);
    _zz_A_21[4] = ((_zz_A_20 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_41);
    _zz_A_21[5] = ((_zz_A_20 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_41);
    _zz_A_21[6] = ((_zz_A_20 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_41);
    _zz_A_21[7] = ((_zz_A_20 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_41);
    _zz_A_21[8] = ((_zz_A_20 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_41);
    _zz_A_21[9] = ((_zz_A_20 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_41);
    _zz_A_21[10] = ((_zz_A_20 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_41);
    _zz_A_21[11] = ((_zz_A_20 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_41);
    _zz_A_21[12] = ((_zz_A_20 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_41);
    _zz_A_21[13] = ((_zz_A_20 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_41);
    _zz_A_21[14] = ((_zz_A_20 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_41);
    _zz_A_21[15] = ((_zz_A_20 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_41);
    _zz_A_21[16] = ((_zz_A_20 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_41);
  end

  assign _zz_I3_42 = core_pairCodeStage2_3_2[0];
  assign _zz_I4_42 = core_pairCodeStage2_3_2[1];
  assign _zz_C_50 = (_zz_I3_42 ^ _zz_I4_42);
  assign lut62_42_I0 = core_sPlusStage2_3[0];
  assign lut62_42_I1 = core_sPlusStage2_3[1];
  assign lut62_42_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_51[0] = lut62_42_O5;
    _zz_C_51[1] = lut62_42_O6;
    _zz_C_51[2] = ((_zz_C_50 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_42);
    _zz_C_51[3] = ((_zz_C_50 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_42);
    _zz_C_51[4] = ((_zz_C_50 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_42);
    _zz_C_51[5] = ((_zz_C_50 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_42);
    _zz_C_51[6] = ((_zz_C_50 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_42);
    _zz_C_51[7] = ((_zz_C_50 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_42);
    _zz_C_51[8] = ((_zz_C_50 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_42);
    _zz_C_51[9] = ((_zz_C_50 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_42);
    _zz_C_51[10] = ((_zz_C_50 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_42);
    _zz_C_51[11] = ((_zz_C_50 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_42);
    _zz_C_51[12] = ((_zz_C_50 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_42);
    _zz_C_51[13] = ((_zz_C_50 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_42);
    _zz_C_51[14] = ((_zz_C_50 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_42);
    _zz_C_51[15] = ((_zz_C_50 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_42);
    _zz_C_51[16] = ((_zz_C_50 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_42);
  end

  assign _zz_I3_43 = core_pairCodeStage2_3_3[0];
  assign _zz_I4_43 = core_pairCodeStage2_3_3[1];
  assign _zz_C_52 = (_zz_I3_43 ^ _zz_I4_43);
  assign lut62_43_I0 = core_sPlusStage2_3[0];
  assign lut62_43_I1 = core_sPlusStage2_3[1];
  assign lut62_43_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_53[0] = lut62_43_O5;
    _zz_C_53[1] = lut62_43_O6;
    _zz_C_53[2] = ((_zz_C_52 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_43);
    _zz_C_53[3] = ((_zz_C_52 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_43);
    _zz_C_53[4] = ((_zz_C_52 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_43);
    _zz_C_53[5] = ((_zz_C_52 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_43);
    _zz_C_53[6] = ((_zz_C_52 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_43);
    _zz_C_53[7] = ((_zz_C_52 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_43);
    _zz_C_53[8] = ((_zz_C_52 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_43);
    _zz_C_53[9] = ((_zz_C_52 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_43);
    _zz_C_53[10] = ((_zz_C_52 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_43);
    _zz_C_53[11] = ((_zz_C_52 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_43);
    _zz_C_53[12] = ((_zz_C_52 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_43);
    _zz_C_53[13] = ((_zz_C_52 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_43);
    _zz_C_53[14] = ((_zz_C_52 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_43);
    _zz_C_53[15] = ((_zz_C_52 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_43);
    _zz_C_53[16] = ((_zz_C_52 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_43);
  end

  assign dsp58Simd_5_B = _zz_B_84;
  assign dsp58Simd_5_A = {10'h0,_zz_A_84};
  assign dsp58Simd_5_C = {{10'h0,_zz_C_200},_zz_C_202};
  assign _zz_I3_44 = core_pairCodeStage2_10_2_regNextWhen[0];
  assign _zz_I4_44 = core_pairCodeStage2_10_2_regNextWhen[1];
  assign _zz_B_22 = (_zz_I3_44 ^ _zz_I4_44);
  assign lut62_44_I0 = core_sPlusDelayed_10[0];
  assign lut62_44_I1 = core_sPlusDelayed_10[1];
  assign lut62_44_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_B_23[0] = lut62_44_O5;
    _zz_B_23[1] = lut62_44_O6;
    _zz_B_23[2] = ((_zz_B_22 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_44);
    _zz_B_23[3] = ((_zz_B_22 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_44);
    _zz_B_23[4] = ((_zz_B_22 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_44);
    _zz_B_23[5] = ((_zz_B_22 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_44);
    _zz_B_23[6] = ((_zz_B_22 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_44);
    _zz_B_23[7] = ((_zz_B_22 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_44);
    _zz_B_23[8] = ((_zz_B_22 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_44);
    _zz_B_23[9] = ((_zz_B_22 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_44);
    _zz_B_23[10] = ((_zz_B_22 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_44);
    _zz_B_23[11] = ((_zz_B_22 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_44);
    _zz_B_23[12] = ((_zz_B_22 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_44);
    _zz_B_23[13] = ((_zz_B_22 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_44);
    _zz_B_23[14] = ((_zz_B_22 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_44);
    _zz_B_23[15] = ((_zz_B_22 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_44);
    _zz_B_23[16] = ((_zz_B_22 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_44);
  end

  assign _zz_I3_45 = core_pairCodeStage2_10_3_regNextWhen[0];
  assign _zz_I4_45 = core_pairCodeStage2_10_3_regNextWhen[1];
  assign _zz_A_22 = (_zz_I3_45 ^ _zz_I4_45);
  assign lut62_45_I0 = core_sPlusDelayed_10[0];
  assign lut62_45_I1 = core_sPlusDelayed_10[1];
  assign lut62_45_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_A_23[0] = lut62_45_O5;
    _zz_A_23[1] = lut62_45_O6;
    _zz_A_23[2] = ((_zz_A_22 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_45);
    _zz_A_23[3] = ((_zz_A_22 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_45);
    _zz_A_23[4] = ((_zz_A_22 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_45);
    _zz_A_23[5] = ((_zz_A_22 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_45);
    _zz_A_23[6] = ((_zz_A_22 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_45);
    _zz_A_23[7] = ((_zz_A_22 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_45);
    _zz_A_23[8] = ((_zz_A_22 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_45);
    _zz_A_23[9] = ((_zz_A_22 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_45);
    _zz_A_23[10] = ((_zz_A_22 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_45);
    _zz_A_23[11] = ((_zz_A_22 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_45);
    _zz_A_23[12] = ((_zz_A_22 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_45);
    _zz_A_23[13] = ((_zz_A_22 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_45);
    _zz_A_23[14] = ((_zz_A_22 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_45);
    _zz_A_23[15] = ((_zz_A_22 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_45);
    _zz_A_23[16] = ((_zz_A_22 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_45);
  end

  assign _zz_I3_46 = core_pairCodeStage2_11_2_regNextWhen[0];
  assign _zz_I4_46 = core_pairCodeStage2_11_2_regNextWhen[1];
  assign _zz_C_55 = (_zz_I3_46 ^ _zz_I4_46);
  assign lut62_46_I0 = core_sPlusDelayed_11[0];
  assign lut62_46_I1 = core_sPlusDelayed_11[1];
  assign lut62_46_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_56[0] = lut62_46_O5;
    _zz_C_56[1] = lut62_46_O6;
    _zz_C_56[2] = ((_zz_C_55 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_46);
    _zz_C_56[3] = ((_zz_C_55 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_46);
    _zz_C_56[4] = ((_zz_C_55 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_46);
    _zz_C_56[5] = ((_zz_C_55 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_46);
    _zz_C_56[6] = ((_zz_C_55 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_46);
    _zz_C_56[7] = ((_zz_C_55 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_46);
    _zz_C_56[8] = ((_zz_C_55 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_46);
    _zz_C_56[9] = ((_zz_C_55 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_46);
    _zz_C_56[10] = ((_zz_C_55 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_46);
    _zz_C_56[11] = ((_zz_C_55 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_46);
    _zz_C_56[12] = ((_zz_C_55 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_46);
    _zz_C_56[13] = ((_zz_C_55 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_46);
    _zz_C_56[14] = ((_zz_C_55 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_46);
    _zz_C_56[15] = ((_zz_C_55 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_46);
    _zz_C_56[16] = ((_zz_C_55 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_46);
  end

  assign _zz_I3_47 = core_pairCodeStage2_11_3_regNextWhen[0];
  assign _zz_I4_47 = core_pairCodeStage2_11_3_regNextWhen[1];
  assign _zz_C_57 = (_zz_I3_47 ^ _zz_I4_47);
  assign lut62_47_I0 = core_sPlusDelayed_11[0];
  assign lut62_47_I1 = core_sPlusDelayed_11[1];
  assign lut62_47_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_58[0] = lut62_47_O5;
    _zz_C_58[1] = lut62_47_O6;
    _zz_C_58[2] = ((_zz_C_57 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_47);
    _zz_C_58[3] = ((_zz_C_57 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_47);
    _zz_C_58[4] = ((_zz_C_57 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_47);
    _zz_C_58[5] = ((_zz_C_57 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_47);
    _zz_C_58[6] = ((_zz_C_57 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_47);
    _zz_C_58[7] = ((_zz_C_57 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_47);
    _zz_C_58[8] = ((_zz_C_57 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_47);
    _zz_C_58[9] = ((_zz_C_57 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_47);
    _zz_C_58[10] = ((_zz_C_57 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_47);
    _zz_C_58[11] = ((_zz_C_57 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_47);
    _zz_C_58[12] = ((_zz_C_57 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_47);
    _zz_C_58[13] = ((_zz_C_57 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_47);
    _zz_C_58[14] = ((_zz_C_57 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_47);
    _zz_C_58[15] = ((_zz_C_57 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_47);
    _zz_C_58[16] = ((_zz_C_57 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_47);
  end

  assign core_dsps_1_1_B = _zz_B_86;
  assign core_dsps_1_1_A = {10'h0,_zz_A_86};
  assign core_dsps_1_1_C = {{10'h0,_zz_C_204},_zz_C_206};
  assign _zz_I3_48 = core_pairCodeStage2_4_2[0];
  assign _zz_I4_48 = core_pairCodeStage2_4_2[1];
  assign _zz_B_24 = (_zz_I3_48 ^ _zz_I4_48);
  assign lut62_48_I0 = core_sPlusStage2_4[0];
  assign lut62_48_I1 = core_sPlusStage2_4[1];
  assign lut62_48_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_B_25[0] = lut62_48_O5;
    _zz_B_25[1] = lut62_48_O6;
    _zz_B_25[2] = ((_zz_B_24 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_48);
    _zz_B_25[3] = ((_zz_B_24 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_48);
    _zz_B_25[4] = ((_zz_B_24 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_48);
    _zz_B_25[5] = ((_zz_B_24 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_48);
    _zz_B_25[6] = ((_zz_B_24 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_48);
    _zz_B_25[7] = ((_zz_B_24 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_48);
    _zz_B_25[8] = ((_zz_B_24 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_48);
    _zz_B_25[9] = ((_zz_B_24 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_48);
    _zz_B_25[10] = ((_zz_B_24 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_48);
    _zz_B_25[11] = ((_zz_B_24 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_48);
    _zz_B_25[12] = ((_zz_B_24 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_48);
    _zz_B_25[13] = ((_zz_B_24 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_48);
    _zz_B_25[14] = ((_zz_B_24 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_48);
    _zz_B_25[15] = ((_zz_B_24 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_48);
    _zz_B_25[16] = ((_zz_B_24 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_48);
  end

  assign _zz_I3_49 = core_pairCodeStage2_4_3[0];
  assign _zz_I4_49 = core_pairCodeStage2_4_3[1];
  assign _zz_A_24 = (_zz_I3_49 ^ _zz_I4_49);
  assign lut62_49_I0 = core_sPlusStage2_4[0];
  assign lut62_49_I1 = core_sPlusStage2_4[1];
  assign lut62_49_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_A_25[0] = lut62_49_O5;
    _zz_A_25[1] = lut62_49_O6;
    _zz_A_25[2] = ((_zz_A_24 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_49);
    _zz_A_25[3] = ((_zz_A_24 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_49);
    _zz_A_25[4] = ((_zz_A_24 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_49);
    _zz_A_25[5] = ((_zz_A_24 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_49);
    _zz_A_25[6] = ((_zz_A_24 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_49);
    _zz_A_25[7] = ((_zz_A_24 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_49);
    _zz_A_25[8] = ((_zz_A_24 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_49);
    _zz_A_25[9] = ((_zz_A_24 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_49);
    _zz_A_25[10] = ((_zz_A_24 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_49);
    _zz_A_25[11] = ((_zz_A_24 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_49);
    _zz_A_25[12] = ((_zz_A_24 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_49);
    _zz_A_25[13] = ((_zz_A_24 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_49);
    _zz_A_25[14] = ((_zz_A_24 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_49);
    _zz_A_25[15] = ((_zz_A_24 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_49);
    _zz_A_25[16] = ((_zz_A_24 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_49);
  end

  assign _zz_I3_50 = core_pairCodeStage2_5_2[0];
  assign _zz_I4_50 = core_pairCodeStage2_5_2[1];
  assign _zz_C_60 = (_zz_I3_50 ^ _zz_I4_50);
  assign lut62_50_I0 = core_sPlusStage2_5[0];
  assign lut62_50_I1 = core_sPlusStage2_5[1];
  assign lut62_50_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_61[0] = lut62_50_O5;
    _zz_C_61[1] = lut62_50_O6;
    _zz_C_61[2] = ((_zz_C_60 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_50);
    _zz_C_61[3] = ((_zz_C_60 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_50);
    _zz_C_61[4] = ((_zz_C_60 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_50);
    _zz_C_61[5] = ((_zz_C_60 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_50);
    _zz_C_61[6] = ((_zz_C_60 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_50);
    _zz_C_61[7] = ((_zz_C_60 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_50);
    _zz_C_61[8] = ((_zz_C_60 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_50);
    _zz_C_61[9] = ((_zz_C_60 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_50);
    _zz_C_61[10] = ((_zz_C_60 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_50);
    _zz_C_61[11] = ((_zz_C_60 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_50);
    _zz_C_61[12] = ((_zz_C_60 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_50);
    _zz_C_61[13] = ((_zz_C_60 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_50);
    _zz_C_61[14] = ((_zz_C_60 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_50);
    _zz_C_61[15] = ((_zz_C_60 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_50);
    _zz_C_61[16] = ((_zz_C_60 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_50);
  end

  assign _zz_I3_51 = core_pairCodeStage2_5_3[0];
  assign _zz_I4_51 = core_pairCodeStage2_5_3[1];
  assign _zz_C_62 = (_zz_I3_51 ^ _zz_I4_51);
  assign lut62_51_I0 = core_sPlusStage2_5[0];
  assign lut62_51_I1 = core_sPlusStage2_5[1];
  assign lut62_51_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_63[0] = lut62_51_O5;
    _zz_C_63[1] = lut62_51_O6;
    _zz_C_63[2] = ((_zz_C_62 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_51);
    _zz_C_63[3] = ((_zz_C_62 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_51);
    _zz_C_63[4] = ((_zz_C_62 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_51);
    _zz_C_63[5] = ((_zz_C_62 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_51);
    _zz_C_63[6] = ((_zz_C_62 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_51);
    _zz_C_63[7] = ((_zz_C_62 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_51);
    _zz_C_63[8] = ((_zz_C_62 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_51);
    _zz_C_63[9] = ((_zz_C_62 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_51);
    _zz_C_63[10] = ((_zz_C_62 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_51);
    _zz_C_63[11] = ((_zz_C_62 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_51);
    _zz_C_63[12] = ((_zz_C_62 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_51);
    _zz_C_63[13] = ((_zz_C_62 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_51);
    _zz_C_63[14] = ((_zz_C_62 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_51);
    _zz_C_63[15] = ((_zz_C_62 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_51);
    _zz_C_63[16] = ((_zz_C_62 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_51);
  end

  assign dsp58Simd_6_B = _zz_B_88;
  assign dsp58Simd_6_A = {10'h0,_zz_A_88};
  assign dsp58Simd_6_C = {{10'h0,_zz_C_208},_zz_C_210};
  assign _zz_I3_52 = core_pairCodeStage2_12_2_regNextWhen[0];
  assign _zz_I4_52 = core_pairCodeStage2_12_2_regNextWhen[1];
  assign _zz_B_26 = (_zz_I3_52 ^ _zz_I4_52);
  assign lut62_52_I0 = core_sPlusDelayed_12[0];
  assign lut62_52_I1 = core_sPlusDelayed_12[1];
  assign lut62_52_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_B_27[0] = lut62_52_O5;
    _zz_B_27[1] = lut62_52_O6;
    _zz_B_27[2] = ((_zz_B_26 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_52);
    _zz_B_27[3] = ((_zz_B_26 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_52);
    _zz_B_27[4] = ((_zz_B_26 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_52);
    _zz_B_27[5] = ((_zz_B_26 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_52);
    _zz_B_27[6] = ((_zz_B_26 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_52);
    _zz_B_27[7] = ((_zz_B_26 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_52);
    _zz_B_27[8] = ((_zz_B_26 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_52);
    _zz_B_27[9] = ((_zz_B_26 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_52);
    _zz_B_27[10] = ((_zz_B_26 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_52);
    _zz_B_27[11] = ((_zz_B_26 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_52);
    _zz_B_27[12] = ((_zz_B_26 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_52);
    _zz_B_27[13] = ((_zz_B_26 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_52);
    _zz_B_27[14] = ((_zz_B_26 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_52);
    _zz_B_27[15] = ((_zz_B_26 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_52);
    _zz_B_27[16] = ((_zz_B_26 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_52);
  end

  assign _zz_I3_53 = core_pairCodeStage2_12_3_regNextWhen[0];
  assign _zz_I4_53 = core_pairCodeStage2_12_3_regNextWhen[1];
  assign _zz_A_26 = (_zz_I3_53 ^ _zz_I4_53);
  assign lut62_53_I0 = core_sPlusDelayed_12[0];
  assign lut62_53_I1 = core_sPlusDelayed_12[1];
  assign lut62_53_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_A_27[0] = lut62_53_O5;
    _zz_A_27[1] = lut62_53_O6;
    _zz_A_27[2] = ((_zz_A_26 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_53);
    _zz_A_27[3] = ((_zz_A_26 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_53);
    _zz_A_27[4] = ((_zz_A_26 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_53);
    _zz_A_27[5] = ((_zz_A_26 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_53);
    _zz_A_27[6] = ((_zz_A_26 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_53);
    _zz_A_27[7] = ((_zz_A_26 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_53);
    _zz_A_27[8] = ((_zz_A_26 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_53);
    _zz_A_27[9] = ((_zz_A_26 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_53);
    _zz_A_27[10] = ((_zz_A_26 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_53);
    _zz_A_27[11] = ((_zz_A_26 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_53);
    _zz_A_27[12] = ((_zz_A_26 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_53);
    _zz_A_27[13] = ((_zz_A_26 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_53);
    _zz_A_27[14] = ((_zz_A_26 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_53);
    _zz_A_27[15] = ((_zz_A_26 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_53);
    _zz_A_27[16] = ((_zz_A_26 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_53);
  end

  assign _zz_I3_54 = core_pairCodeStage2_13_2_regNextWhen[0];
  assign _zz_I4_54 = core_pairCodeStage2_13_2_regNextWhen[1];
  assign _zz_C_65 = (_zz_I3_54 ^ _zz_I4_54);
  assign lut62_54_I0 = core_sPlusDelayed_13[0];
  assign lut62_54_I1 = core_sPlusDelayed_13[1];
  assign lut62_54_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_66[0] = lut62_54_O5;
    _zz_C_66[1] = lut62_54_O6;
    _zz_C_66[2] = ((_zz_C_65 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_54);
    _zz_C_66[3] = ((_zz_C_65 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_54);
    _zz_C_66[4] = ((_zz_C_65 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_54);
    _zz_C_66[5] = ((_zz_C_65 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_54);
    _zz_C_66[6] = ((_zz_C_65 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_54);
    _zz_C_66[7] = ((_zz_C_65 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_54);
    _zz_C_66[8] = ((_zz_C_65 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_54);
    _zz_C_66[9] = ((_zz_C_65 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_54);
    _zz_C_66[10] = ((_zz_C_65 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_54);
    _zz_C_66[11] = ((_zz_C_65 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_54);
    _zz_C_66[12] = ((_zz_C_65 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_54);
    _zz_C_66[13] = ((_zz_C_65 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_54);
    _zz_C_66[14] = ((_zz_C_65 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_54);
    _zz_C_66[15] = ((_zz_C_65 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_54);
    _zz_C_66[16] = ((_zz_C_65 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_54);
  end

  assign _zz_I3_55 = core_pairCodeStage2_13_3_regNextWhen[0];
  assign _zz_I4_55 = core_pairCodeStage2_13_3_regNextWhen[1];
  assign _zz_C_67 = (_zz_I3_55 ^ _zz_I4_55);
  assign lut62_55_I0 = core_sPlusDelayed_13[0];
  assign lut62_55_I1 = core_sPlusDelayed_13[1];
  assign lut62_55_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_68[0] = lut62_55_O5;
    _zz_C_68[1] = lut62_55_O6;
    _zz_C_68[2] = ((_zz_C_67 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_55);
    _zz_C_68[3] = ((_zz_C_67 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_55);
    _zz_C_68[4] = ((_zz_C_67 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_55);
    _zz_C_68[5] = ((_zz_C_67 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_55);
    _zz_C_68[6] = ((_zz_C_67 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_55);
    _zz_C_68[7] = ((_zz_C_67 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_55);
    _zz_C_68[8] = ((_zz_C_67 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_55);
    _zz_C_68[9] = ((_zz_C_67 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_55);
    _zz_C_68[10] = ((_zz_C_67 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_55);
    _zz_C_68[11] = ((_zz_C_67 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_55);
    _zz_C_68[12] = ((_zz_C_67 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_55);
    _zz_C_68[13] = ((_zz_C_67 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_55);
    _zz_C_68[14] = ((_zz_C_67 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_55);
    _zz_C_68[15] = ((_zz_C_67 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_55);
    _zz_C_68[16] = ((_zz_C_67 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_55);
  end

  assign core_dsps_1_2_B = _zz_B_90;
  assign core_dsps_1_2_A = {10'h0,_zz_A_90};
  assign core_dsps_1_2_C = {{10'h0,_zz_C_212},_zz_C_214};
  assign _zz_I3_56 = core_pairCodeStage2_6_2[0];
  assign _zz_I4_56 = core_pairCodeStage2_6_2[1];
  assign _zz_B_28 = (_zz_I3_56 ^ _zz_I4_56);
  assign lut62_56_I0 = core_sPlusStage2_6[0];
  assign lut62_56_I1 = core_sPlusStage2_6[1];
  assign lut62_56_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_B_29[0] = lut62_56_O5;
    _zz_B_29[1] = lut62_56_O6;
    _zz_B_29[2] = ((_zz_B_28 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_56);
    _zz_B_29[3] = ((_zz_B_28 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_56);
    _zz_B_29[4] = ((_zz_B_28 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_56);
    _zz_B_29[5] = ((_zz_B_28 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_56);
    _zz_B_29[6] = ((_zz_B_28 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_56);
    _zz_B_29[7] = ((_zz_B_28 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_56);
    _zz_B_29[8] = ((_zz_B_28 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_56);
    _zz_B_29[9] = ((_zz_B_28 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_56);
    _zz_B_29[10] = ((_zz_B_28 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_56);
    _zz_B_29[11] = ((_zz_B_28 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_56);
    _zz_B_29[12] = ((_zz_B_28 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_56);
    _zz_B_29[13] = ((_zz_B_28 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_56);
    _zz_B_29[14] = ((_zz_B_28 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_56);
    _zz_B_29[15] = ((_zz_B_28 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_56);
    _zz_B_29[16] = ((_zz_B_28 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_56);
  end

  assign _zz_I3_57 = core_pairCodeStage2_6_3[0];
  assign _zz_I4_57 = core_pairCodeStage2_6_3[1];
  assign _zz_A_28 = (_zz_I3_57 ^ _zz_I4_57);
  assign lut62_57_I0 = core_sPlusStage2_6[0];
  assign lut62_57_I1 = core_sPlusStage2_6[1];
  assign lut62_57_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_A_29[0] = lut62_57_O5;
    _zz_A_29[1] = lut62_57_O6;
    _zz_A_29[2] = ((_zz_A_28 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_57);
    _zz_A_29[3] = ((_zz_A_28 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_57);
    _zz_A_29[4] = ((_zz_A_28 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_57);
    _zz_A_29[5] = ((_zz_A_28 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_57);
    _zz_A_29[6] = ((_zz_A_28 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_57);
    _zz_A_29[7] = ((_zz_A_28 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_57);
    _zz_A_29[8] = ((_zz_A_28 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_57);
    _zz_A_29[9] = ((_zz_A_28 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_57);
    _zz_A_29[10] = ((_zz_A_28 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_57);
    _zz_A_29[11] = ((_zz_A_28 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_57);
    _zz_A_29[12] = ((_zz_A_28 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_57);
    _zz_A_29[13] = ((_zz_A_28 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_57);
    _zz_A_29[14] = ((_zz_A_28 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_57);
    _zz_A_29[15] = ((_zz_A_28 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_57);
    _zz_A_29[16] = ((_zz_A_28 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_57);
  end

  assign _zz_I3_58 = core_pairCodeStage2_7_2[0];
  assign _zz_I4_58 = core_pairCodeStage2_7_2[1];
  assign _zz_C_70 = (_zz_I3_58 ^ _zz_I4_58);
  assign lut62_58_I0 = core_sPlusStage2_7[0];
  assign lut62_58_I1 = core_sPlusStage2_7[1];
  assign lut62_58_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_71[0] = lut62_58_O5;
    _zz_C_71[1] = lut62_58_O6;
    _zz_C_71[2] = ((_zz_C_70 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_58);
    _zz_C_71[3] = ((_zz_C_70 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_58);
    _zz_C_71[4] = ((_zz_C_70 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_58);
    _zz_C_71[5] = ((_zz_C_70 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_58);
    _zz_C_71[6] = ((_zz_C_70 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_58);
    _zz_C_71[7] = ((_zz_C_70 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_58);
    _zz_C_71[8] = ((_zz_C_70 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_58);
    _zz_C_71[9] = ((_zz_C_70 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_58);
    _zz_C_71[10] = ((_zz_C_70 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_58);
    _zz_C_71[11] = ((_zz_C_70 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_58);
    _zz_C_71[12] = ((_zz_C_70 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_58);
    _zz_C_71[13] = ((_zz_C_70 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_58);
    _zz_C_71[14] = ((_zz_C_70 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_58);
    _zz_C_71[15] = ((_zz_C_70 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_58);
    _zz_C_71[16] = ((_zz_C_70 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_58);
  end

  assign _zz_I3_59 = core_pairCodeStage2_7_3[0];
  assign _zz_I4_59 = core_pairCodeStage2_7_3[1];
  assign _zz_C_72 = (_zz_I3_59 ^ _zz_I4_59);
  assign lut62_59_I0 = core_sPlusStage2_7[0];
  assign lut62_59_I1 = core_sPlusStage2_7[1];
  assign lut62_59_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_73[0] = lut62_59_O5;
    _zz_C_73[1] = lut62_59_O6;
    _zz_C_73[2] = ((_zz_C_72 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_59);
    _zz_C_73[3] = ((_zz_C_72 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_59);
    _zz_C_73[4] = ((_zz_C_72 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_59);
    _zz_C_73[5] = ((_zz_C_72 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_59);
    _zz_C_73[6] = ((_zz_C_72 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_59);
    _zz_C_73[7] = ((_zz_C_72 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_59);
    _zz_C_73[8] = ((_zz_C_72 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_59);
    _zz_C_73[9] = ((_zz_C_72 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_59);
    _zz_C_73[10] = ((_zz_C_72 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_59);
    _zz_C_73[11] = ((_zz_C_72 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_59);
    _zz_C_73[12] = ((_zz_C_72 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_59);
    _zz_C_73[13] = ((_zz_C_72 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_59);
    _zz_C_73[14] = ((_zz_C_72 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_59);
    _zz_C_73[15] = ((_zz_C_72 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_59);
    _zz_C_73[16] = ((_zz_C_72 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_59);
  end

  assign dsp58Simd_7_B = _zz_B_92;
  assign dsp58Simd_7_A = {10'h0,_zz_A_92};
  assign dsp58Simd_7_C = {{10'h0,_zz_C_216},_zz_C_218};
  assign _zz_I3_60 = core_pairCodeStage2_14_2_regNextWhen[0];
  assign _zz_I4_60 = core_pairCodeStage2_14_2_regNextWhen[1];
  assign _zz_B_30 = (_zz_I3_60 ^ _zz_I4_60);
  assign lut62_60_I0 = core_sPlusDelayed_14[0];
  assign lut62_60_I1 = core_sPlusDelayed_14[1];
  assign lut62_60_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_B_31[0] = lut62_60_O5;
    _zz_B_31[1] = lut62_60_O6;
    _zz_B_31[2] = ((_zz_B_30 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_60);
    _zz_B_31[3] = ((_zz_B_30 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_60);
    _zz_B_31[4] = ((_zz_B_30 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_60);
    _zz_B_31[5] = ((_zz_B_30 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_60);
    _zz_B_31[6] = ((_zz_B_30 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_60);
    _zz_B_31[7] = ((_zz_B_30 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_60);
    _zz_B_31[8] = ((_zz_B_30 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_60);
    _zz_B_31[9] = ((_zz_B_30 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_60);
    _zz_B_31[10] = ((_zz_B_30 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_60);
    _zz_B_31[11] = ((_zz_B_30 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_60);
    _zz_B_31[12] = ((_zz_B_30 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_60);
    _zz_B_31[13] = ((_zz_B_30 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_60);
    _zz_B_31[14] = ((_zz_B_30 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_60);
    _zz_B_31[15] = ((_zz_B_30 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_60);
    _zz_B_31[16] = ((_zz_B_30 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_60);
  end

  assign _zz_I3_61 = core_pairCodeStage2_14_3_regNextWhen[0];
  assign _zz_I4_61 = core_pairCodeStage2_14_3_regNextWhen[1];
  assign _zz_A_30 = (_zz_I3_61 ^ _zz_I4_61);
  assign lut62_61_I0 = core_sPlusDelayed_14[0];
  assign lut62_61_I1 = core_sPlusDelayed_14[1];
  assign lut62_61_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_A_31[0] = lut62_61_O5;
    _zz_A_31[1] = lut62_61_O6;
    _zz_A_31[2] = ((_zz_A_30 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_61);
    _zz_A_31[3] = ((_zz_A_30 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_61);
    _zz_A_31[4] = ((_zz_A_30 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_61);
    _zz_A_31[5] = ((_zz_A_30 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_61);
    _zz_A_31[6] = ((_zz_A_30 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_61);
    _zz_A_31[7] = ((_zz_A_30 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_61);
    _zz_A_31[8] = ((_zz_A_30 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_61);
    _zz_A_31[9] = ((_zz_A_30 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_61);
    _zz_A_31[10] = ((_zz_A_30 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_61);
    _zz_A_31[11] = ((_zz_A_30 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_61);
    _zz_A_31[12] = ((_zz_A_30 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_61);
    _zz_A_31[13] = ((_zz_A_30 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_61);
    _zz_A_31[14] = ((_zz_A_30 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_61);
    _zz_A_31[15] = ((_zz_A_30 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_61);
    _zz_A_31[16] = ((_zz_A_30 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_61);
  end

  assign _zz_I3_62 = core_pairCodeStage2_15_2_regNextWhen[0];
  assign _zz_I4_62 = core_pairCodeStage2_15_2_regNextWhen[1];
  assign _zz_C_75 = (_zz_I3_62 ^ _zz_I4_62);
  assign lut62_62_I0 = core_sPlusDelayed_15[0];
  assign lut62_62_I1 = core_sPlusDelayed_15[1];
  assign lut62_62_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_76[0] = lut62_62_O5;
    _zz_C_76[1] = lut62_62_O6;
    _zz_C_76[2] = ((_zz_C_75 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_62);
    _zz_C_76[3] = ((_zz_C_75 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_62);
    _zz_C_76[4] = ((_zz_C_75 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_62);
    _zz_C_76[5] = ((_zz_C_75 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_62);
    _zz_C_76[6] = ((_zz_C_75 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_62);
    _zz_C_76[7] = ((_zz_C_75 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_62);
    _zz_C_76[8] = ((_zz_C_75 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_62);
    _zz_C_76[9] = ((_zz_C_75 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_62);
    _zz_C_76[10] = ((_zz_C_75 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_62);
    _zz_C_76[11] = ((_zz_C_75 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_62);
    _zz_C_76[12] = ((_zz_C_75 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_62);
    _zz_C_76[13] = ((_zz_C_75 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_62);
    _zz_C_76[14] = ((_zz_C_75 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_62);
    _zz_C_76[15] = ((_zz_C_75 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_62);
    _zz_C_76[16] = ((_zz_C_75 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_62);
  end

  assign _zz_I3_63 = core_pairCodeStage2_15_3_regNextWhen[0];
  assign _zz_I4_63 = core_pairCodeStage2_15_3_regNextWhen[1];
  assign _zz_C_77 = (_zz_I3_63 ^ _zz_I4_63);
  assign lut62_63_I0 = core_sPlusDelayed_15[0];
  assign lut62_63_I1 = core_sPlusDelayed_15[1];
  assign lut62_63_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_78[0] = lut62_63_O5;
    _zz_C_78[1] = lut62_63_O6;
    _zz_C_78[2] = ((_zz_C_77 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_63);
    _zz_C_78[3] = ((_zz_C_77 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_63);
    _zz_C_78[4] = ((_zz_C_77 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_63);
    _zz_C_78[5] = ((_zz_C_77 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_63);
    _zz_C_78[6] = ((_zz_C_77 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_63);
    _zz_C_78[7] = ((_zz_C_77 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_63);
    _zz_C_78[8] = ((_zz_C_77 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_63);
    _zz_C_78[9] = ((_zz_C_77 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_63);
    _zz_C_78[10] = ((_zz_C_77 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_63);
    _zz_C_78[11] = ((_zz_C_77 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_63);
    _zz_C_78[12] = ((_zz_C_77 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_63);
    _zz_C_78[13] = ((_zz_C_77 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_63);
    _zz_C_78[14] = ((_zz_C_77 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_63);
    _zz_C_78[15] = ((_zz_C_77 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_63);
    _zz_C_78[16] = ((_zz_C_77 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_63);
  end

  assign core_dsps_1_3_B = _zz_B_94;
  assign core_dsps_1_3_A = {10'h0,_zz_A_94};
  assign core_dsps_1_3_C = {{10'h0,_zz_C_220},_zz_C_222};
  assign _zz_I3_64 = core_pairCodeStage2_0_4[0];
  assign _zz_I4_64 = core_pairCodeStage2_0_4[1];
  assign _zz_B_32 = (_zz_I3_64 ^ _zz_I4_64);
  assign lut62_64_I0 = core_sPlusStage2_0[0];
  assign lut62_64_I1 = core_sPlusStage2_0[1];
  assign lut62_64_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_B_33[0] = lut62_64_O5;
    _zz_B_33[1] = lut62_64_O6;
    _zz_B_33[2] = ((_zz_B_32 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_64);
    _zz_B_33[3] = ((_zz_B_32 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_64);
    _zz_B_33[4] = ((_zz_B_32 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_64);
    _zz_B_33[5] = ((_zz_B_32 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_64);
    _zz_B_33[6] = ((_zz_B_32 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_64);
    _zz_B_33[7] = ((_zz_B_32 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_64);
    _zz_B_33[8] = ((_zz_B_32 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_64);
    _zz_B_33[9] = ((_zz_B_32 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_64);
    _zz_B_33[10] = ((_zz_B_32 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_64);
    _zz_B_33[11] = ((_zz_B_32 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_64);
    _zz_B_33[12] = ((_zz_B_32 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_64);
    _zz_B_33[13] = ((_zz_B_32 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_64);
    _zz_B_33[14] = ((_zz_B_32 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_64);
    _zz_B_33[15] = ((_zz_B_32 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_64);
    _zz_B_33[16] = ((_zz_B_32 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_64);
  end

  assign _zz_I3_65 = core_pairCodeStage2_0_5[0];
  assign _zz_I4_65 = core_pairCodeStage2_0_5[1];
  assign _zz_A_32 = (_zz_I3_65 ^ _zz_I4_65);
  assign lut62_65_I0 = core_sPlusStage2_0[0];
  assign lut62_65_I1 = core_sPlusStage2_0[1];
  assign lut62_65_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_A_33[0] = lut62_65_O5;
    _zz_A_33[1] = lut62_65_O6;
    _zz_A_33[2] = ((_zz_A_32 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_65);
    _zz_A_33[3] = ((_zz_A_32 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_65);
    _zz_A_33[4] = ((_zz_A_32 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_65);
    _zz_A_33[5] = ((_zz_A_32 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_65);
    _zz_A_33[6] = ((_zz_A_32 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_65);
    _zz_A_33[7] = ((_zz_A_32 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_65);
    _zz_A_33[8] = ((_zz_A_32 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_65);
    _zz_A_33[9] = ((_zz_A_32 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_65);
    _zz_A_33[10] = ((_zz_A_32 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_65);
    _zz_A_33[11] = ((_zz_A_32 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_65);
    _zz_A_33[12] = ((_zz_A_32 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_65);
    _zz_A_33[13] = ((_zz_A_32 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_65);
    _zz_A_33[14] = ((_zz_A_32 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_65);
    _zz_A_33[15] = ((_zz_A_32 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_65);
    _zz_A_33[16] = ((_zz_A_32 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_65);
  end

  assign _zz_I3_66 = core_pairCodeStage2_1_4[0];
  assign _zz_I4_66 = core_pairCodeStage2_1_4[1];
  assign _zz_C_80 = (_zz_I3_66 ^ _zz_I4_66);
  assign lut62_66_I0 = core_sPlusStage2_1[0];
  assign lut62_66_I1 = core_sPlusStage2_1[1];
  assign lut62_66_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_81[0] = lut62_66_O5;
    _zz_C_81[1] = lut62_66_O6;
    _zz_C_81[2] = ((_zz_C_80 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_66);
    _zz_C_81[3] = ((_zz_C_80 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_66);
    _zz_C_81[4] = ((_zz_C_80 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_66);
    _zz_C_81[5] = ((_zz_C_80 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_66);
    _zz_C_81[6] = ((_zz_C_80 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_66);
    _zz_C_81[7] = ((_zz_C_80 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_66);
    _zz_C_81[8] = ((_zz_C_80 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_66);
    _zz_C_81[9] = ((_zz_C_80 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_66);
    _zz_C_81[10] = ((_zz_C_80 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_66);
    _zz_C_81[11] = ((_zz_C_80 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_66);
    _zz_C_81[12] = ((_zz_C_80 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_66);
    _zz_C_81[13] = ((_zz_C_80 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_66);
    _zz_C_81[14] = ((_zz_C_80 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_66);
    _zz_C_81[15] = ((_zz_C_80 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_66);
    _zz_C_81[16] = ((_zz_C_80 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_66);
  end

  assign _zz_I3_67 = core_pairCodeStage2_1_5[0];
  assign _zz_I4_67 = core_pairCodeStage2_1_5[1];
  assign _zz_C_82 = (_zz_I3_67 ^ _zz_I4_67);
  assign lut62_67_I0 = core_sPlusStage2_1[0];
  assign lut62_67_I1 = core_sPlusStage2_1[1];
  assign lut62_67_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_83[0] = lut62_67_O5;
    _zz_C_83[1] = lut62_67_O6;
    _zz_C_83[2] = ((_zz_C_82 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_67);
    _zz_C_83[3] = ((_zz_C_82 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_67);
    _zz_C_83[4] = ((_zz_C_82 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_67);
    _zz_C_83[5] = ((_zz_C_82 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_67);
    _zz_C_83[6] = ((_zz_C_82 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_67);
    _zz_C_83[7] = ((_zz_C_82 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_67);
    _zz_C_83[8] = ((_zz_C_82 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_67);
    _zz_C_83[9] = ((_zz_C_82 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_67);
    _zz_C_83[10] = ((_zz_C_82 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_67);
    _zz_C_83[11] = ((_zz_C_82 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_67);
    _zz_C_83[12] = ((_zz_C_82 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_67);
    _zz_C_83[13] = ((_zz_C_82 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_67);
    _zz_C_83[14] = ((_zz_C_82 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_67);
    _zz_C_83[15] = ((_zz_C_82 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_67);
    _zz_C_83[16] = ((_zz_C_82 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_67);
  end

  assign dsp58Simd_8_B = _zz_B_96;
  assign dsp58Simd_8_A = {10'h0,_zz_A_96};
  assign dsp58Simd_8_C = {{10'h0,_zz_C_224},_zz_C_226};
  assign _zz_I3_68 = core_pairCodeStage2_8_4_regNextWhen[0];
  assign _zz_I4_68 = core_pairCodeStage2_8_4_regNextWhen[1];
  assign _zz_B_34 = (_zz_I3_68 ^ _zz_I4_68);
  assign lut62_68_I0 = core_sPlusDelayed_8[0];
  assign lut62_68_I1 = core_sPlusDelayed_8[1];
  assign lut62_68_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_B_35[0] = lut62_68_O5;
    _zz_B_35[1] = lut62_68_O6;
    _zz_B_35[2] = ((_zz_B_34 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_68);
    _zz_B_35[3] = ((_zz_B_34 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_68);
    _zz_B_35[4] = ((_zz_B_34 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_68);
    _zz_B_35[5] = ((_zz_B_34 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_68);
    _zz_B_35[6] = ((_zz_B_34 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_68);
    _zz_B_35[7] = ((_zz_B_34 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_68);
    _zz_B_35[8] = ((_zz_B_34 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_68);
    _zz_B_35[9] = ((_zz_B_34 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_68);
    _zz_B_35[10] = ((_zz_B_34 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_68);
    _zz_B_35[11] = ((_zz_B_34 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_68);
    _zz_B_35[12] = ((_zz_B_34 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_68);
    _zz_B_35[13] = ((_zz_B_34 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_68);
    _zz_B_35[14] = ((_zz_B_34 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_68);
    _zz_B_35[15] = ((_zz_B_34 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_68);
    _zz_B_35[16] = ((_zz_B_34 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_68);
  end

  assign _zz_I3_69 = core_pairCodeStage2_8_5_regNextWhen[0];
  assign _zz_I4_69 = core_pairCodeStage2_8_5_regNextWhen[1];
  assign _zz_A_34 = (_zz_I3_69 ^ _zz_I4_69);
  assign lut62_69_I0 = core_sPlusDelayed_8[0];
  assign lut62_69_I1 = core_sPlusDelayed_8[1];
  assign lut62_69_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_A_35[0] = lut62_69_O5;
    _zz_A_35[1] = lut62_69_O6;
    _zz_A_35[2] = ((_zz_A_34 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_69);
    _zz_A_35[3] = ((_zz_A_34 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_69);
    _zz_A_35[4] = ((_zz_A_34 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_69);
    _zz_A_35[5] = ((_zz_A_34 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_69);
    _zz_A_35[6] = ((_zz_A_34 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_69);
    _zz_A_35[7] = ((_zz_A_34 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_69);
    _zz_A_35[8] = ((_zz_A_34 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_69);
    _zz_A_35[9] = ((_zz_A_34 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_69);
    _zz_A_35[10] = ((_zz_A_34 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_69);
    _zz_A_35[11] = ((_zz_A_34 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_69);
    _zz_A_35[12] = ((_zz_A_34 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_69);
    _zz_A_35[13] = ((_zz_A_34 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_69);
    _zz_A_35[14] = ((_zz_A_34 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_69);
    _zz_A_35[15] = ((_zz_A_34 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_69);
    _zz_A_35[16] = ((_zz_A_34 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_69);
  end

  assign _zz_I3_70 = core_pairCodeStage2_9_4_regNextWhen[0];
  assign _zz_I4_70 = core_pairCodeStage2_9_4_regNextWhen[1];
  assign _zz_C_85 = (_zz_I3_70 ^ _zz_I4_70);
  assign lut62_70_I0 = core_sPlusDelayed_9[0];
  assign lut62_70_I1 = core_sPlusDelayed_9[1];
  assign lut62_70_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_86[0] = lut62_70_O5;
    _zz_C_86[1] = lut62_70_O6;
    _zz_C_86[2] = ((_zz_C_85 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_70);
    _zz_C_86[3] = ((_zz_C_85 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_70);
    _zz_C_86[4] = ((_zz_C_85 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_70);
    _zz_C_86[5] = ((_zz_C_85 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_70);
    _zz_C_86[6] = ((_zz_C_85 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_70);
    _zz_C_86[7] = ((_zz_C_85 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_70);
    _zz_C_86[8] = ((_zz_C_85 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_70);
    _zz_C_86[9] = ((_zz_C_85 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_70);
    _zz_C_86[10] = ((_zz_C_85 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_70);
    _zz_C_86[11] = ((_zz_C_85 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_70);
    _zz_C_86[12] = ((_zz_C_85 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_70);
    _zz_C_86[13] = ((_zz_C_85 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_70);
    _zz_C_86[14] = ((_zz_C_85 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_70);
    _zz_C_86[15] = ((_zz_C_85 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_70);
    _zz_C_86[16] = ((_zz_C_85 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_70);
  end

  assign _zz_I3_71 = core_pairCodeStage2_9_5_regNextWhen[0];
  assign _zz_I4_71 = core_pairCodeStage2_9_5_regNextWhen[1];
  assign _zz_C_87 = (_zz_I3_71 ^ _zz_I4_71);
  assign lut62_71_I0 = core_sPlusDelayed_9[0];
  assign lut62_71_I1 = core_sPlusDelayed_9[1];
  assign lut62_71_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_88[0] = lut62_71_O5;
    _zz_C_88[1] = lut62_71_O6;
    _zz_C_88[2] = ((_zz_C_87 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_71);
    _zz_C_88[3] = ((_zz_C_87 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_71);
    _zz_C_88[4] = ((_zz_C_87 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_71);
    _zz_C_88[5] = ((_zz_C_87 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_71);
    _zz_C_88[6] = ((_zz_C_87 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_71);
    _zz_C_88[7] = ((_zz_C_87 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_71);
    _zz_C_88[8] = ((_zz_C_87 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_71);
    _zz_C_88[9] = ((_zz_C_87 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_71);
    _zz_C_88[10] = ((_zz_C_87 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_71);
    _zz_C_88[11] = ((_zz_C_87 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_71);
    _zz_C_88[12] = ((_zz_C_87 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_71);
    _zz_C_88[13] = ((_zz_C_87 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_71);
    _zz_C_88[14] = ((_zz_C_87 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_71);
    _zz_C_88[15] = ((_zz_C_87 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_71);
    _zz_C_88[16] = ((_zz_C_87 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_71);
  end

  assign core_dsps_2_0_B = _zz_B_98;
  assign core_dsps_2_0_A = {10'h0,_zz_A_98};
  assign core_dsps_2_0_C = {{10'h0,_zz_C_228},_zz_C_230};
  assign _zz_I3_72 = core_pairCodeStage2_2_4[0];
  assign _zz_I4_72 = core_pairCodeStage2_2_4[1];
  assign _zz_B_36 = (_zz_I3_72 ^ _zz_I4_72);
  assign lut62_72_I0 = core_sPlusStage2_2[0];
  assign lut62_72_I1 = core_sPlusStage2_2[1];
  assign lut62_72_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_B_37[0] = lut62_72_O5;
    _zz_B_37[1] = lut62_72_O6;
    _zz_B_37[2] = ((_zz_B_36 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_72);
    _zz_B_37[3] = ((_zz_B_36 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_72);
    _zz_B_37[4] = ((_zz_B_36 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_72);
    _zz_B_37[5] = ((_zz_B_36 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_72);
    _zz_B_37[6] = ((_zz_B_36 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_72);
    _zz_B_37[7] = ((_zz_B_36 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_72);
    _zz_B_37[8] = ((_zz_B_36 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_72);
    _zz_B_37[9] = ((_zz_B_36 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_72);
    _zz_B_37[10] = ((_zz_B_36 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_72);
    _zz_B_37[11] = ((_zz_B_36 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_72);
    _zz_B_37[12] = ((_zz_B_36 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_72);
    _zz_B_37[13] = ((_zz_B_36 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_72);
    _zz_B_37[14] = ((_zz_B_36 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_72);
    _zz_B_37[15] = ((_zz_B_36 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_72);
    _zz_B_37[16] = ((_zz_B_36 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_72);
  end

  assign _zz_I3_73 = core_pairCodeStage2_2_5[0];
  assign _zz_I4_73 = core_pairCodeStage2_2_5[1];
  assign _zz_A_36 = (_zz_I3_73 ^ _zz_I4_73);
  assign lut62_73_I0 = core_sPlusStage2_2[0];
  assign lut62_73_I1 = core_sPlusStage2_2[1];
  assign lut62_73_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_A_37[0] = lut62_73_O5;
    _zz_A_37[1] = lut62_73_O6;
    _zz_A_37[2] = ((_zz_A_36 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_73);
    _zz_A_37[3] = ((_zz_A_36 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_73);
    _zz_A_37[4] = ((_zz_A_36 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_73);
    _zz_A_37[5] = ((_zz_A_36 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_73);
    _zz_A_37[6] = ((_zz_A_36 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_73);
    _zz_A_37[7] = ((_zz_A_36 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_73);
    _zz_A_37[8] = ((_zz_A_36 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_73);
    _zz_A_37[9] = ((_zz_A_36 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_73);
    _zz_A_37[10] = ((_zz_A_36 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_73);
    _zz_A_37[11] = ((_zz_A_36 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_73);
    _zz_A_37[12] = ((_zz_A_36 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_73);
    _zz_A_37[13] = ((_zz_A_36 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_73);
    _zz_A_37[14] = ((_zz_A_36 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_73);
    _zz_A_37[15] = ((_zz_A_36 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_73);
    _zz_A_37[16] = ((_zz_A_36 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_73);
  end

  assign _zz_I3_74 = core_pairCodeStage2_3_4[0];
  assign _zz_I4_74 = core_pairCodeStage2_3_4[1];
  assign _zz_C_90 = (_zz_I3_74 ^ _zz_I4_74);
  assign lut62_74_I0 = core_sPlusStage2_3[0];
  assign lut62_74_I1 = core_sPlusStage2_3[1];
  assign lut62_74_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_91[0] = lut62_74_O5;
    _zz_C_91[1] = lut62_74_O6;
    _zz_C_91[2] = ((_zz_C_90 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_74);
    _zz_C_91[3] = ((_zz_C_90 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_74);
    _zz_C_91[4] = ((_zz_C_90 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_74);
    _zz_C_91[5] = ((_zz_C_90 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_74);
    _zz_C_91[6] = ((_zz_C_90 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_74);
    _zz_C_91[7] = ((_zz_C_90 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_74);
    _zz_C_91[8] = ((_zz_C_90 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_74);
    _zz_C_91[9] = ((_zz_C_90 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_74);
    _zz_C_91[10] = ((_zz_C_90 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_74);
    _zz_C_91[11] = ((_zz_C_90 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_74);
    _zz_C_91[12] = ((_zz_C_90 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_74);
    _zz_C_91[13] = ((_zz_C_90 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_74);
    _zz_C_91[14] = ((_zz_C_90 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_74);
    _zz_C_91[15] = ((_zz_C_90 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_74);
    _zz_C_91[16] = ((_zz_C_90 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_74);
  end

  assign _zz_I3_75 = core_pairCodeStage2_3_5[0];
  assign _zz_I4_75 = core_pairCodeStage2_3_5[1];
  assign _zz_C_92 = (_zz_I3_75 ^ _zz_I4_75);
  assign lut62_75_I0 = core_sPlusStage2_3[0];
  assign lut62_75_I1 = core_sPlusStage2_3[1];
  assign lut62_75_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_93[0] = lut62_75_O5;
    _zz_C_93[1] = lut62_75_O6;
    _zz_C_93[2] = ((_zz_C_92 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_75);
    _zz_C_93[3] = ((_zz_C_92 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_75);
    _zz_C_93[4] = ((_zz_C_92 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_75);
    _zz_C_93[5] = ((_zz_C_92 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_75);
    _zz_C_93[6] = ((_zz_C_92 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_75);
    _zz_C_93[7] = ((_zz_C_92 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_75);
    _zz_C_93[8] = ((_zz_C_92 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_75);
    _zz_C_93[9] = ((_zz_C_92 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_75);
    _zz_C_93[10] = ((_zz_C_92 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_75);
    _zz_C_93[11] = ((_zz_C_92 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_75);
    _zz_C_93[12] = ((_zz_C_92 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_75);
    _zz_C_93[13] = ((_zz_C_92 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_75);
    _zz_C_93[14] = ((_zz_C_92 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_75);
    _zz_C_93[15] = ((_zz_C_92 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_75);
    _zz_C_93[16] = ((_zz_C_92 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_75);
  end

  assign dsp58Simd_9_B = _zz_B_100;
  assign dsp58Simd_9_A = {10'h0,_zz_A_100};
  assign dsp58Simd_9_C = {{10'h0,_zz_C_232},_zz_C_234};
  assign _zz_I3_76 = core_pairCodeStage2_10_4_regNextWhen[0];
  assign _zz_I4_76 = core_pairCodeStage2_10_4_regNextWhen[1];
  assign _zz_B_38 = (_zz_I3_76 ^ _zz_I4_76);
  assign lut62_76_I0 = core_sPlusDelayed_10[0];
  assign lut62_76_I1 = core_sPlusDelayed_10[1];
  assign lut62_76_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_B_39[0] = lut62_76_O5;
    _zz_B_39[1] = lut62_76_O6;
    _zz_B_39[2] = ((_zz_B_38 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_76);
    _zz_B_39[3] = ((_zz_B_38 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_76);
    _zz_B_39[4] = ((_zz_B_38 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_76);
    _zz_B_39[5] = ((_zz_B_38 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_76);
    _zz_B_39[6] = ((_zz_B_38 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_76);
    _zz_B_39[7] = ((_zz_B_38 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_76);
    _zz_B_39[8] = ((_zz_B_38 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_76);
    _zz_B_39[9] = ((_zz_B_38 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_76);
    _zz_B_39[10] = ((_zz_B_38 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_76);
    _zz_B_39[11] = ((_zz_B_38 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_76);
    _zz_B_39[12] = ((_zz_B_38 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_76);
    _zz_B_39[13] = ((_zz_B_38 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_76);
    _zz_B_39[14] = ((_zz_B_38 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_76);
    _zz_B_39[15] = ((_zz_B_38 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_76);
    _zz_B_39[16] = ((_zz_B_38 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_76);
  end

  assign _zz_I3_77 = core_pairCodeStage2_10_5_regNextWhen[0];
  assign _zz_I4_77 = core_pairCodeStage2_10_5_regNextWhen[1];
  assign _zz_A_38 = (_zz_I3_77 ^ _zz_I4_77);
  assign lut62_77_I0 = core_sPlusDelayed_10[0];
  assign lut62_77_I1 = core_sPlusDelayed_10[1];
  assign lut62_77_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_A_39[0] = lut62_77_O5;
    _zz_A_39[1] = lut62_77_O6;
    _zz_A_39[2] = ((_zz_A_38 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_77);
    _zz_A_39[3] = ((_zz_A_38 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_77);
    _zz_A_39[4] = ((_zz_A_38 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_77);
    _zz_A_39[5] = ((_zz_A_38 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_77);
    _zz_A_39[6] = ((_zz_A_38 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_77);
    _zz_A_39[7] = ((_zz_A_38 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_77);
    _zz_A_39[8] = ((_zz_A_38 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_77);
    _zz_A_39[9] = ((_zz_A_38 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_77);
    _zz_A_39[10] = ((_zz_A_38 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_77);
    _zz_A_39[11] = ((_zz_A_38 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_77);
    _zz_A_39[12] = ((_zz_A_38 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_77);
    _zz_A_39[13] = ((_zz_A_38 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_77);
    _zz_A_39[14] = ((_zz_A_38 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_77);
    _zz_A_39[15] = ((_zz_A_38 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_77);
    _zz_A_39[16] = ((_zz_A_38 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_77);
  end

  assign _zz_I3_78 = core_pairCodeStage2_11_4_regNextWhen[0];
  assign _zz_I4_78 = core_pairCodeStage2_11_4_regNextWhen[1];
  assign _zz_C_95 = (_zz_I3_78 ^ _zz_I4_78);
  assign lut62_78_I0 = core_sPlusDelayed_11[0];
  assign lut62_78_I1 = core_sPlusDelayed_11[1];
  assign lut62_78_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_96[0] = lut62_78_O5;
    _zz_C_96[1] = lut62_78_O6;
    _zz_C_96[2] = ((_zz_C_95 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_78);
    _zz_C_96[3] = ((_zz_C_95 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_78);
    _zz_C_96[4] = ((_zz_C_95 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_78);
    _zz_C_96[5] = ((_zz_C_95 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_78);
    _zz_C_96[6] = ((_zz_C_95 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_78);
    _zz_C_96[7] = ((_zz_C_95 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_78);
    _zz_C_96[8] = ((_zz_C_95 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_78);
    _zz_C_96[9] = ((_zz_C_95 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_78);
    _zz_C_96[10] = ((_zz_C_95 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_78);
    _zz_C_96[11] = ((_zz_C_95 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_78);
    _zz_C_96[12] = ((_zz_C_95 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_78);
    _zz_C_96[13] = ((_zz_C_95 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_78);
    _zz_C_96[14] = ((_zz_C_95 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_78);
    _zz_C_96[15] = ((_zz_C_95 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_78);
    _zz_C_96[16] = ((_zz_C_95 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_78);
  end

  assign _zz_I3_79 = core_pairCodeStage2_11_5_regNextWhen[0];
  assign _zz_I4_79 = core_pairCodeStage2_11_5_regNextWhen[1];
  assign _zz_C_97 = (_zz_I3_79 ^ _zz_I4_79);
  assign lut62_79_I0 = core_sPlusDelayed_11[0];
  assign lut62_79_I1 = core_sPlusDelayed_11[1];
  assign lut62_79_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_98[0] = lut62_79_O5;
    _zz_C_98[1] = lut62_79_O6;
    _zz_C_98[2] = ((_zz_C_97 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_79);
    _zz_C_98[3] = ((_zz_C_97 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_79);
    _zz_C_98[4] = ((_zz_C_97 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_79);
    _zz_C_98[5] = ((_zz_C_97 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_79);
    _zz_C_98[6] = ((_zz_C_97 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_79);
    _zz_C_98[7] = ((_zz_C_97 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_79);
    _zz_C_98[8] = ((_zz_C_97 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_79);
    _zz_C_98[9] = ((_zz_C_97 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_79);
    _zz_C_98[10] = ((_zz_C_97 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_79);
    _zz_C_98[11] = ((_zz_C_97 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_79);
    _zz_C_98[12] = ((_zz_C_97 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_79);
    _zz_C_98[13] = ((_zz_C_97 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_79);
    _zz_C_98[14] = ((_zz_C_97 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_79);
    _zz_C_98[15] = ((_zz_C_97 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_79);
    _zz_C_98[16] = ((_zz_C_97 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_79);
  end

  assign core_dsps_2_1_B = _zz_B_102;
  assign core_dsps_2_1_A = {10'h0,_zz_A_102};
  assign core_dsps_2_1_C = {{10'h0,_zz_C_236},_zz_C_238};
  assign _zz_I3_80 = core_pairCodeStage2_4_4[0];
  assign _zz_I4_80 = core_pairCodeStage2_4_4[1];
  assign _zz_B_40 = (_zz_I3_80 ^ _zz_I4_80);
  assign lut62_80_I0 = core_sPlusStage2_4[0];
  assign lut62_80_I1 = core_sPlusStage2_4[1];
  assign lut62_80_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_B_41[0] = lut62_80_O5;
    _zz_B_41[1] = lut62_80_O6;
    _zz_B_41[2] = ((_zz_B_40 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_80);
    _zz_B_41[3] = ((_zz_B_40 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_80);
    _zz_B_41[4] = ((_zz_B_40 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_80);
    _zz_B_41[5] = ((_zz_B_40 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_80);
    _zz_B_41[6] = ((_zz_B_40 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_80);
    _zz_B_41[7] = ((_zz_B_40 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_80);
    _zz_B_41[8] = ((_zz_B_40 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_80);
    _zz_B_41[9] = ((_zz_B_40 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_80);
    _zz_B_41[10] = ((_zz_B_40 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_80);
    _zz_B_41[11] = ((_zz_B_40 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_80);
    _zz_B_41[12] = ((_zz_B_40 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_80);
    _zz_B_41[13] = ((_zz_B_40 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_80);
    _zz_B_41[14] = ((_zz_B_40 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_80);
    _zz_B_41[15] = ((_zz_B_40 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_80);
    _zz_B_41[16] = ((_zz_B_40 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_80);
  end

  assign _zz_I3_81 = core_pairCodeStage2_4_5[0];
  assign _zz_I4_81 = core_pairCodeStage2_4_5[1];
  assign _zz_A_40 = (_zz_I3_81 ^ _zz_I4_81);
  assign lut62_81_I0 = core_sPlusStage2_4[0];
  assign lut62_81_I1 = core_sPlusStage2_4[1];
  assign lut62_81_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_A_41[0] = lut62_81_O5;
    _zz_A_41[1] = lut62_81_O6;
    _zz_A_41[2] = ((_zz_A_40 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_81);
    _zz_A_41[3] = ((_zz_A_40 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_81);
    _zz_A_41[4] = ((_zz_A_40 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_81);
    _zz_A_41[5] = ((_zz_A_40 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_81);
    _zz_A_41[6] = ((_zz_A_40 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_81);
    _zz_A_41[7] = ((_zz_A_40 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_81);
    _zz_A_41[8] = ((_zz_A_40 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_81);
    _zz_A_41[9] = ((_zz_A_40 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_81);
    _zz_A_41[10] = ((_zz_A_40 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_81);
    _zz_A_41[11] = ((_zz_A_40 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_81);
    _zz_A_41[12] = ((_zz_A_40 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_81);
    _zz_A_41[13] = ((_zz_A_40 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_81);
    _zz_A_41[14] = ((_zz_A_40 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_81);
    _zz_A_41[15] = ((_zz_A_40 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_81);
    _zz_A_41[16] = ((_zz_A_40 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_81);
  end

  assign _zz_I3_82 = core_pairCodeStage2_5_4[0];
  assign _zz_I4_82 = core_pairCodeStage2_5_4[1];
  assign _zz_C_100 = (_zz_I3_82 ^ _zz_I4_82);
  assign lut62_82_I0 = core_sPlusStage2_5[0];
  assign lut62_82_I1 = core_sPlusStage2_5[1];
  assign lut62_82_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_101[0] = lut62_82_O5;
    _zz_C_101[1] = lut62_82_O6;
    _zz_C_101[2] = ((_zz_C_100 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_82);
    _zz_C_101[3] = ((_zz_C_100 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_82);
    _zz_C_101[4] = ((_zz_C_100 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_82);
    _zz_C_101[5] = ((_zz_C_100 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_82);
    _zz_C_101[6] = ((_zz_C_100 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_82);
    _zz_C_101[7] = ((_zz_C_100 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_82);
    _zz_C_101[8] = ((_zz_C_100 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_82);
    _zz_C_101[9] = ((_zz_C_100 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_82);
    _zz_C_101[10] = ((_zz_C_100 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_82);
    _zz_C_101[11] = ((_zz_C_100 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_82);
    _zz_C_101[12] = ((_zz_C_100 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_82);
    _zz_C_101[13] = ((_zz_C_100 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_82);
    _zz_C_101[14] = ((_zz_C_100 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_82);
    _zz_C_101[15] = ((_zz_C_100 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_82);
    _zz_C_101[16] = ((_zz_C_100 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_82);
  end

  assign _zz_I3_83 = core_pairCodeStage2_5_5[0];
  assign _zz_I4_83 = core_pairCodeStage2_5_5[1];
  assign _zz_C_102 = (_zz_I3_83 ^ _zz_I4_83);
  assign lut62_83_I0 = core_sPlusStage2_5[0];
  assign lut62_83_I1 = core_sPlusStage2_5[1];
  assign lut62_83_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_103[0] = lut62_83_O5;
    _zz_C_103[1] = lut62_83_O6;
    _zz_C_103[2] = ((_zz_C_102 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_83);
    _zz_C_103[3] = ((_zz_C_102 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_83);
    _zz_C_103[4] = ((_zz_C_102 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_83);
    _zz_C_103[5] = ((_zz_C_102 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_83);
    _zz_C_103[6] = ((_zz_C_102 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_83);
    _zz_C_103[7] = ((_zz_C_102 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_83);
    _zz_C_103[8] = ((_zz_C_102 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_83);
    _zz_C_103[9] = ((_zz_C_102 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_83);
    _zz_C_103[10] = ((_zz_C_102 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_83);
    _zz_C_103[11] = ((_zz_C_102 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_83);
    _zz_C_103[12] = ((_zz_C_102 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_83);
    _zz_C_103[13] = ((_zz_C_102 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_83);
    _zz_C_103[14] = ((_zz_C_102 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_83);
    _zz_C_103[15] = ((_zz_C_102 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_83);
    _zz_C_103[16] = ((_zz_C_102 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_83);
  end

  assign dsp58Simd_10_B = _zz_B_104;
  assign dsp58Simd_10_A = {10'h0,_zz_A_104};
  assign dsp58Simd_10_C = {{10'h0,_zz_C_240},_zz_C_242};
  assign _zz_I3_84 = core_pairCodeStage2_12_4_regNextWhen[0];
  assign _zz_I4_84 = core_pairCodeStage2_12_4_regNextWhen[1];
  assign _zz_B_42 = (_zz_I3_84 ^ _zz_I4_84);
  assign lut62_84_I0 = core_sPlusDelayed_12[0];
  assign lut62_84_I1 = core_sPlusDelayed_12[1];
  assign lut62_84_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_B_43[0] = lut62_84_O5;
    _zz_B_43[1] = lut62_84_O6;
    _zz_B_43[2] = ((_zz_B_42 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_84);
    _zz_B_43[3] = ((_zz_B_42 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_84);
    _zz_B_43[4] = ((_zz_B_42 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_84);
    _zz_B_43[5] = ((_zz_B_42 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_84);
    _zz_B_43[6] = ((_zz_B_42 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_84);
    _zz_B_43[7] = ((_zz_B_42 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_84);
    _zz_B_43[8] = ((_zz_B_42 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_84);
    _zz_B_43[9] = ((_zz_B_42 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_84);
    _zz_B_43[10] = ((_zz_B_42 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_84);
    _zz_B_43[11] = ((_zz_B_42 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_84);
    _zz_B_43[12] = ((_zz_B_42 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_84);
    _zz_B_43[13] = ((_zz_B_42 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_84);
    _zz_B_43[14] = ((_zz_B_42 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_84);
    _zz_B_43[15] = ((_zz_B_42 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_84);
    _zz_B_43[16] = ((_zz_B_42 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_84);
  end

  assign _zz_I3_85 = core_pairCodeStage2_12_5_regNextWhen[0];
  assign _zz_I4_85 = core_pairCodeStage2_12_5_regNextWhen[1];
  assign _zz_A_42 = (_zz_I3_85 ^ _zz_I4_85);
  assign lut62_85_I0 = core_sPlusDelayed_12[0];
  assign lut62_85_I1 = core_sPlusDelayed_12[1];
  assign lut62_85_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_A_43[0] = lut62_85_O5;
    _zz_A_43[1] = lut62_85_O6;
    _zz_A_43[2] = ((_zz_A_42 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_85);
    _zz_A_43[3] = ((_zz_A_42 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_85);
    _zz_A_43[4] = ((_zz_A_42 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_85);
    _zz_A_43[5] = ((_zz_A_42 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_85);
    _zz_A_43[6] = ((_zz_A_42 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_85);
    _zz_A_43[7] = ((_zz_A_42 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_85);
    _zz_A_43[8] = ((_zz_A_42 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_85);
    _zz_A_43[9] = ((_zz_A_42 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_85);
    _zz_A_43[10] = ((_zz_A_42 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_85);
    _zz_A_43[11] = ((_zz_A_42 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_85);
    _zz_A_43[12] = ((_zz_A_42 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_85);
    _zz_A_43[13] = ((_zz_A_42 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_85);
    _zz_A_43[14] = ((_zz_A_42 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_85);
    _zz_A_43[15] = ((_zz_A_42 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_85);
    _zz_A_43[16] = ((_zz_A_42 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_85);
  end

  assign _zz_I3_86 = core_pairCodeStage2_13_4_regNextWhen[0];
  assign _zz_I4_86 = core_pairCodeStage2_13_4_regNextWhen[1];
  assign _zz_C_105 = (_zz_I3_86 ^ _zz_I4_86);
  assign lut62_86_I0 = core_sPlusDelayed_13[0];
  assign lut62_86_I1 = core_sPlusDelayed_13[1];
  assign lut62_86_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_106[0] = lut62_86_O5;
    _zz_C_106[1] = lut62_86_O6;
    _zz_C_106[2] = ((_zz_C_105 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_86);
    _zz_C_106[3] = ((_zz_C_105 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_86);
    _zz_C_106[4] = ((_zz_C_105 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_86);
    _zz_C_106[5] = ((_zz_C_105 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_86);
    _zz_C_106[6] = ((_zz_C_105 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_86);
    _zz_C_106[7] = ((_zz_C_105 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_86);
    _zz_C_106[8] = ((_zz_C_105 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_86);
    _zz_C_106[9] = ((_zz_C_105 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_86);
    _zz_C_106[10] = ((_zz_C_105 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_86);
    _zz_C_106[11] = ((_zz_C_105 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_86);
    _zz_C_106[12] = ((_zz_C_105 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_86);
    _zz_C_106[13] = ((_zz_C_105 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_86);
    _zz_C_106[14] = ((_zz_C_105 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_86);
    _zz_C_106[15] = ((_zz_C_105 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_86);
    _zz_C_106[16] = ((_zz_C_105 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_86);
  end

  assign _zz_I3_87 = core_pairCodeStage2_13_5_regNextWhen[0];
  assign _zz_I4_87 = core_pairCodeStage2_13_5_regNextWhen[1];
  assign _zz_C_107 = (_zz_I3_87 ^ _zz_I4_87);
  assign lut62_87_I0 = core_sPlusDelayed_13[0];
  assign lut62_87_I1 = core_sPlusDelayed_13[1];
  assign lut62_87_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_108[0] = lut62_87_O5;
    _zz_C_108[1] = lut62_87_O6;
    _zz_C_108[2] = ((_zz_C_107 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_87);
    _zz_C_108[3] = ((_zz_C_107 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_87);
    _zz_C_108[4] = ((_zz_C_107 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_87);
    _zz_C_108[5] = ((_zz_C_107 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_87);
    _zz_C_108[6] = ((_zz_C_107 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_87);
    _zz_C_108[7] = ((_zz_C_107 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_87);
    _zz_C_108[8] = ((_zz_C_107 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_87);
    _zz_C_108[9] = ((_zz_C_107 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_87);
    _zz_C_108[10] = ((_zz_C_107 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_87);
    _zz_C_108[11] = ((_zz_C_107 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_87);
    _zz_C_108[12] = ((_zz_C_107 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_87);
    _zz_C_108[13] = ((_zz_C_107 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_87);
    _zz_C_108[14] = ((_zz_C_107 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_87);
    _zz_C_108[15] = ((_zz_C_107 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_87);
    _zz_C_108[16] = ((_zz_C_107 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_87);
  end

  assign core_dsps_2_2_B = _zz_B_106;
  assign core_dsps_2_2_A = {10'h0,_zz_A_106};
  assign core_dsps_2_2_C = {{10'h0,_zz_C_244},_zz_C_246};
  assign _zz_I3_88 = core_pairCodeStage2_6_4[0];
  assign _zz_I4_88 = core_pairCodeStage2_6_4[1];
  assign _zz_B_44 = (_zz_I3_88 ^ _zz_I4_88);
  assign lut62_88_I0 = core_sPlusStage2_6[0];
  assign lut62_88_I1 = core_sPlusStage2_6[1];
  assign lut62_88_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_B_45[0] = lut62_88_O5;
    _zz_B_45[1] = lut62_88_O6;
    _zz_B_45[2] = ((_zz_B_44 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_88);
    _zz_B_45[3] = ((_zz_B_44 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_88);
    _zz_B_45[4] = ((_zz_B_44 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_88);
    _zz_B_45[5] = ((_zz_B_44 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_88);
    _zz_B_45[6] = ((_zz_B_44 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_88);
    _zz_B_45[7] = ((_zz_B_44 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_88);
    _zz_B_45[8] = ((_zz_B_44 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_88);
    _zz_B_45[9] = ((_zz_B_44 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_88);
    _zz_B_45[10] = ((_zz_B_44 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_88);
    _zz_B_45[11] = ((_zz_B_44 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_88);
    _zz_B_45[12] = ((_zz_B_44 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_88);
    _zz_B_45[13] = ((_zz_B_44 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_88);
    _zz_B_45[14] = ((_zz_B_44 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_88);
    _zz_B_45[15] = ((_zz_B_44 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_88);
    _zz_B_45[16] = ((_zz_B_44 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_88);
  end

  assign _zz_I3_89 = core_pairCodeStage2_6_5[0];
  assign _zz_I4_89 = core_pairCodeStage2_6_5[1];
  assign _zz_A_44 = (_zz_I3_89 ^ _zz_I4_89);
  assign lut62_89_I0 = core_sPlusStage2_6[0];
  assign lut62_89_I1 = core_sPlusStage2_6[1];
  assign lut62_89_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_A_45[0] = lut62_89_O5;
    _zz_A_45[1] = lut62_89_O6;
    _zz_A_45[2] = ((_zz_A_44 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_89);
    _zz_A_45[3] = ((_zz_A_44 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_89);
    _zz_A_45[4] = ((_zz_A_44 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_89);
    _zz_A_45[5] = ((_zz_A_44 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_89);
    _zz_A_45[6] = ((_zz_A_44 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_89);
    _zz_A_45[7] = ((_zz_A_44 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_89);
    _zz_A_45[8] = ((_zz_A_44 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_89);
    _zz_A_45[9] = ((_zz_A_44 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_89);
    _zz_A_45[10] = ((_zz_A_44 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_89);
    _zz_A_45[11] = ((_zz_A_44 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_89);
    _zz_A_45[12] = ((_zz_A_44 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_89);
    _zz_A_45[13] = ((_zz_A_44 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_89);
    _zz_A_45[14] = ((_zz_A_44 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_89);
    _zz_A_45[15] = ((_zz_A_44 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_89);
    _zz_A_45[16] = ((_zz_A_44 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_89);
  end

  assign _zz_I3_90 = core_pairCodeStage2_7_4[0];
  assign _zz_I4_90 = core_pairCodeStage2_7_4[1];
  assign _zz_C_110 = (_zz_I3_90 ^ _zz_I4_90);
  assign lut62_90_I0 = core_sPlusStage2_7[0];
  assign lut62_90_I1 = core_sPlusStage2_7[1];
  assign lut62_90_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_111[0] = lut62_90_O5;
    _zz_C_111[1] = lut62_90_O6;
    _zz_C_111[2] = ((_zz_C_110 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_90);
    _zz_C_111[3] = ((_zz_C_110 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_90);
    _zz_C_111[4] = ((_zz_C_110 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_90);
    _zz_C_111[5] = ((_zz_C_110 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_90);
    _zz_C_111[6] = ((_zz_C_110 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_90);
    _zz_C_111[7] = ((_zz_C_110 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_90);
    _zz_C_111[8] = ((_zz_C_110 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_90);
    _zz_C_111[9] = ((_zz_C_110 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_90);
    _zz_C_111[10] = ((_zz_C_110 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_90);
    _zz_C_111[11] = ((_zz_C_110 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_90);
    _zz_C_111[12] = ((_zz_C_110 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_90);
    _zz_C_111[13] = ((_zz_C_110 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_90);
    _zz_C_111[14] = ((_zz_C_110 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_90);
    _zz_C_111[15] = ((_zz_C_110 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_90);
    _zz_C_111[16] = ((_zz_C_110 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_90);
  end

  assign _zz_I3_91 = core_pairCodeStage2_7_5[0];
  assign _zz_I4_91 = core_pairCodeStage2_7_5[1];
  assign _zz_C_112 = (_zz_I3_91 ^ _zz_I4_91);
  assign lut62_91_I0 = core_sPlusStage2_7[0];
  assign lut62_91_I1 = core_sPlusStage2_7[1];
  assign lut62_91_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_113[0] = lut62_91_O5;
    _zz_C_113[1] = lut62_91_O6;
    _zz_C_113[2] = ((_zz_C_112 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_91);
    _zz_C_113[3] = ((_zz_C_112 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_91);
    _zz_C_113[4] = ((_zz_C_112 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_91);
    _zz_C_113[5] = ((_zz_C_112 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_91);
    _zz_C_113[6] = ((_zz_C_112 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_91);
    _zz_C_113[7] = ((_zz_C_112 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_91);
    _zz_C_113[8] = ((_zz_C_112 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_91);
    _zz_C_113[9] = ((_zz_C_112 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_91);
    _zz_C_113[10] = ((_zz_C_112 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_91);
    _zz_C_113[11] = ((_zz_C_112 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_91);
    _zz_C_113[12] = ((_zz_C_112 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_91);
    _zz_C_113[13] = ((_zz_C_112 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_91);
    _zz_C_113[14] = ((_zz_C_112 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_91);
    _zz_C_113[15] = ((_zz_C_112 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_91);
    _zz_C_113[16] = ((_zz_C_112 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_91);
  end

  assign dsp58Simd_11_B = _zz_B_108;
  assign dsp58Simd_11_A = {10'h0,_zz_A_108};
  assign dsp58Simd_11_C = {{10'h0,_zz_C_248},_zz_C_250};
  assign _zz_I3_92 = core_pairCodeStage2_14_4_regNextWhen[0];
  assign _zz_I4_92 = core_pairCodeStage2_14_4_regNextWhen[1];
  assign _zz_B_46 = (_zz_I3_92 ^ _zz_I4_92);
  assign lut62_92_I0 = core_sPlusDelayed_14[0];
  assign lut62_92_I1 = core_sPlusDelayed_14[1];
  assign lut62_92_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_B_47[0] = lut62_92_O5;
    _zz_B_47[1] = lut62_92_O6;
    _zz_B_47[2] = ((_zz_B_46 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_92);
    _zz_B_47[3] = ((_zz_B_46 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_92);
    _zz_B_47[4] = ((_zz_B_46 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_92);
    _zz_B_47[5] = ((_zz_B_46 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_92);
    _zz_B_47[6] = ((_zz_B_46 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_92);
    _zz_B_47[7] = ((_zz_B_46 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_92);
    _zz_B_47[8] = ((_zz_B_46 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_92);
    _zz_B_47[9] = ((_zz_B_46 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_92);
    _zz_B_47[10] = ((_zz_B_46 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_92);
    _zz_B_47[11] = ((_zz_B_46 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_92);
    _zz_B_47[12] = ((_zz_B_46 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_92);
    _zz_B_47[13] = ((_zz_B_46 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_92);
    _zz_B_47[14] = ((_zz_B_46 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_92);
    _zz_B_47[15] = ((_zz_B_46 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_92);
    _zz_B_47[16] = ((_zz_B_46 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_92);
  end

  assign _zz_I3_93 = core_pairCodeStage2_14_5_regNextWhen[0];
  assign _zz_I4_93 = core_pairCodeStage2_14_5_regNextWhen[1];
  assign _zz_A_46 = (_zz_I3_93 ^ _zz_I4_93);
  assign lut62_93_I0 = core_sPlusDelayed_14[0];
  assign lut62_93_I1 = core_sPlusDelayed_14[1];
  assign lut62_93_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_A_47[0] = lut62_93_O5;
    _zz_A_47[1] = lut62_93_O6;
    _zz_A_47[2] = ((_zz_A_46 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_93);
    _zz_A_47[3] = ((_zz_A_46 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_93);
    _zz_A_47[4] = ((_zz_A_46 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_93);
    _zz_A_47[5] = ((_zz_A_46 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_93);
    _zz_A_47[6] = ((_zz_A_46 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_93);
    _zz_A_47[7] = ((_zz_A_46 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_93);
    _zz_A_47[8] = ((_zz_A_46 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_93);
    _zz_A_47[9] = ((_zz_A_46 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_93);
    _zz_A_47[10] = ((_zz_A_46 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_93);
    _zz_A_47[11] = ((_zz_A_46 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_93);
    _zz_A_47[12] = ((_zz_A_46 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_93);
    _zz_A_47[13] = ((_zz_A_46 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_93);
    _zz_A_47[14] = ((_zz_A_46 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_93);
    _zz_A_47[15] = ((_zz_A_46 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_93);
    _zz_A_47[16] = ((_zz_A_46 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_93);
  end

  assign _zz_I3_94 = core_pairCodeStage2_15_4_regNextWhen[0];
  assign _zz_I4_94 = core_pairCodeStage2_15_4_regNextWhen[1];
  assign _zz_C_115 = (_zz_I3_94 ^ _zz_I4_94);
  assign lut62_94_I0 = core_sPlusDelayed_15[0];
  assign lut62_94_I1 = core_sPlusDelayed_15[1];
  assign lut62_94_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_116[0] = lut62_94_O5;
    _zz_C_116[1] = lut62_94_O6;
    _zz_C_116[2] = ((_zz_C_115 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_94);
    _zz_C_116[3] = ((_zz_C_115 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_94);
    _zz_C_116[4] = ((_zz_C_115 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_94);
    _zz_C_116[5] = ((_zz_C_115 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_94);
    _zz_C_116[6] = ((_zz_C_115 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_94);
    _zz_C_116[7] = ((_zz_C_115 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_94);
    _zz_C_116[8] = ((_zz_C_115 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_94);
    _zz_C_116[9] = ((_zz_C_115 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_94);
    _zz_C_116[10] = ((_zz_C_115 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_94);
    _zz_C_116[11] = ((_zz_C_115 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_94);
    _zz_C_116[12] = ((_zz_C_115 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_94);
    _zz_C_116[13] = ((_zz_C_115 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_94);
    _zz_C_116[14] = ((_zz_C_115 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_94);
    _zz_C_116[15] = ((_zz_C_115 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_94);
    _zz_C_116[16] = ((_zz_C_115 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_94);
  end

  assign _zz_I3_95 = core_pairCodeStage2_15_5_regNextWhen[0];
  assign _zz_I4_95 = core_pairCodeStage2_15_5_regNextWhen[1];
  assign _zz_C_117 = (_zz_I3_95 ^ _zz_I4_95);
  assign lut62_95_I0 = core_sPlusDelayed_15[0];
  assign lut62_95_I1 = core_sPlusDelayed_15[1];
  assign lut62_95_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_118[0] = lut62_95_O5;
    _zz_C_118[1] = lut62_95_O6;
    _zz_C_118[2] = ((_zz_C_117 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_95);
    _zz_C_118[3] = ((_zz_C_117 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_95);
    _zz_C_118[4] = ((_zz_C_117 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_95);
    _zz_C_118[5] = ((_zz_C_117 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_95);
    _zz_C_118[6] = ((_zz_C_117 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_95);
    _zz_C_118[7] = ((_zz_C_117 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_95);
    _zz_C_118[8] = ((_zz_C_117 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_95);
    _zz_C_118[9] = ((_zz_C_117 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_95);
    _zz_C_118[10] = ((_zz_C_117 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_95);
    _zz_C_118[11] = ((_zz_C_117 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_95);
    _zz_C_118[12] = ((_zz_C_117 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_95);
    _zz_C_118[13] = ((_zz_C_117 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_95);
    _zz_C_118[14] = ((_zz_C_117 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_95);
    _zz_C_118[15] = ((_zz_C_117 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_95);
    _zz_C_118[16] = ((_zz_C_117 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_95);
  end

  assign core_dsps_2_3_B = _zz_B_110;
  assign core_dsps_2_3_A = {10'h0,_zz_A_110};
  assign core_dsps_2_3_C = {{10'h0,_zz_C_252},_zz_C_254};
  assign _zz_I3_96 = core_pairCodeStage2_0_6[0];
  assign _zz_I4_96 = core_pairCodeStage2_0_6[1];
  assign _zz_B_48 = (_zz_I3_96 ^ _zz_I4_96);
  assign lut62_96_I0 = core_sPlusStage2_0[0];
  assign lut62_96_I1 = core_sPlusStage2_0[1];
  assign lut62_96_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_B_49[0] = lut62_96_O5;
    _zz_B_49[1] = lut62_96_O6;
    _zz_B_49[2] = ((_zz_B_48 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_96);
    _zz_B_49[3] = ((_zz_B_48 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_96);
    _zz_B_49[4] = ((_zz_B_48 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_96);
    _zz_B_49[5] = ((_zz_B_48 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_96);
    _zz_B_49[6] = ((_zz_B_48 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_96);
    _zz_B_49[7] = ((_zz_B_48 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_96);
    _zz_B_49[8] = ((_zz_B_48 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_96);
    _zz_B_49[9] = ((_zz_B_48 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_96);
    _zz_B_49[10] = ((_zz_B_48 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_96);
    _zz_B_49[11] = ((_zz_B_48 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_96);
    _zz_B_49[12] = ((_zz_B_48 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_96);
    _zz_B_49[13] = ((_zz_B_48 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_96);
    _zz_B_49[14] = ((_zz_B_48 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_96);
    _zz_B_49[15] = ((_zz_B_48 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_96);
    _zz_B_49[16] = ((_zz_B_48 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_96);
  end

  assign _zz_I3_97 = core_pairCodeStage2_0_7[0];
  assign _zz_I4_97 = core_pairCodeStage2_0_7[1];
  assign _zz_A_48 = (_zz_I3_97 ^ _zz_I4_97);
  assign lut62_97_I0 = core_sPlusStage2_0[0];
  assign lut62_97_I1 = core_sPlusStage2_0[1];
  assign lut62_97_I2 = core_sMinusHiStage2_0[0];
  always @(*) begin
    _zz_A_49[0] = lut62_97_O5;
    _zz_A_49[1] = lut62_97_O6;
    _zz_A_49[2] = ((_zz_A_48 ? core_sMinusHiStage2_0[1] : core_sPlusStage2_0[2]) ^ _zz_I3_97);
    _zz_A_49[3] = ((_zz_A_48 ? core_sMinusHiStage2_0[2] : core_sPlusStage2_0[3]) ^ _zz_I3_97);
    _zz_A_49[4] = ((_zz_A_48 ? core_sMinusHiStage2_0[3] : core_sPlusStage2_0[4]) ^ _zz_I3_97);
    _zz_A_49[5] = ((_zz_A_48 ? core_sMinusHiStage2_0[4] : core_sPlusStage2_0[5]) ^ _zz_I3_97);
    _zz_A_49[6] = ((_zz_A_48 ? core_sMinusHiStage2_0[5] : core_sPlusStage2_0[6]) ^ _zz_I3_97);
    _zz_A_49[7] = ((_zz_A_48 ? core_sMinusHiStage2_0[6] : core_sPlusStage2_0[7]) ^ _zz_I3_97);
    _zz_A_49[8] = ((_zz_A_48 ? core_sMinusHiStage2_0[7] : core_sPlusStage2_0[8]) ^ _zz_I3_97);
    _zz_A_49[9] = ((_zz_A_48 ? core_sMinusHiStage2_0[8] : core_sPlusStage2_0[9]) ^ _zz_I3_97);
    _zz_A_49[10] = ((_zz_A_48 ? core_sMinusHiStage2_0[9] : core_sPlusStage2_0[10]) ^ _zz_I3_97);
    _zz_A_49[11] = ((_zz_A_48 ? core_sMinusHiStage2_0[10] : core_sPlusStage2_0[11]) ^ _zz_I3_97);
    _zz_A_49[12] = ((_zz_A_48 ? core_sMinusHiStage2_0[11] : core_sPlusStage2_0[12]) ^ _zz_I3_97);
    _zz_A_49[13] = ((_zz_A_48 ? core_sMinusHiStage2_0[12] : core_sPlusStage2_0[13]) ^ _zz_I3_97);
    _zz_A_49[14] = ((_zz_A_48 ? core_sMinusHiStage2_0[13] : core_sPlusStage2_0[14]) ^ _zz_I3_97);
    _zz_A_49[15] = ((_zz_A_48 ? core_sMinusHiStage2_0[14] : core_sPlusStage2_0[15]) ^ _zz_I3_97);
    _zz_A_49[16] = ((_zz_A_48 ? core_sMinusHiStage2_0[15] : core_sPlusStage2_0[16]) ^ _zz_I3_97);
  end

  assign _zz_I3_98 = core_pairCodeStage2_1_6[0];
  assign _zz_I4_98 = core_pairCodeStage2_1_6[1];
  assign _zz_C_120 = (_zz_I3_98 ^ _zz_I4_98);
  assign lut62_98_I0 = core_sPlusStage2_1[0];
  assign lut62_98_I1 = core_sPlusStage2_1[1];
  assign lut62_98_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_121[0] = lut62_98_O5;
    _zz_C_121[1] = lut62_98_O6;
    _zz_C_121[2] = ((_zz_C_120 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_98);
    _zz_C_121[3] = ((_zz_C_120 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_98);
    _zz_C_121[4] = ((_zz_C_120 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_98);
    _zz_C_121[5] = ((_zz_C_120 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_98);
    _zz_C_121[6] = ((_zz_C_120 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_98);
    _zz_C_121[7] = ((_zz_C_120 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_98);
    _zz_C_121[8] = ((_zz_C_120 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_98);
    _zz_C_121[9] = ((_zz_C_120 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_98);
    _zz_C_121[10] = ((_zz_C_120 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_98);
    _zz_C_121[11] = ((_zz_C_120 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_98);
    _zz_C_121[12] = ((_zz_C_120 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_98);
    _zz_C_121[13] = ((_zz_C_120 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_98);
    _zz_C_121[14] = ((_zz_C_120 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_98);
    _zz_C_121[15] = ((_zz_C_120 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_98);
    _zz_C_121[16] = ((_zz_C_120 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_98);
  end

  assign _zz_I3_99 = core_pairCodeStage2_1_7[0];
  assign _zz_I4_99 = core_pairCodeStage2_1_7[1];
  assign _zz_C_122 = (_zz_I3_99 ^ _zz_I4_99);
  assign lut62_99_I0 = core_sPlusStage2_1[0];
  assign lut62_99_I1 = core_sPlusStage2_1[1];
  assign lut62_99_I2 = core_sMinusHiStage2_1[0];
  always @(*) begin
    _zz_C_123[0] = lut62_99_O5;
    _zz_C_123[1] = lut62_99_O6;
    _zz_C_123[2] = ((_zz_C_122 ? core_sMinusHiStage2_1[1] : core_sPlusStage2_1[2]) ^ _zz_I3_99);
    _zz_C_123[3] = ((_zz_C_122 ? core_sMinusHiStage2_1[2] : core_sPlusStage2_1[3]) ^ _zz_I3_99);
    _zz_C_123[4] = ((_zz_C_122 ? core_sMinusHiStage2_1[3] : core_sPlusStage2_1[4]) ^ _zz_I3_99);
    _zz_C_123[5] = ((_zz_C_122 ? core_sMinusHiStage2_1[4] : core_sPlusStage2_1[5]) ^ _zz_I3_99);
    _zz_C_123[6] = ((_zz_C_122 ? core_sMinusHiStage2_1[5] : core_sPlusStage2_1[6]) ^ _zz_I3_99);
    _zz_C_123[7] = ((_zz_C_122 ? core_sMinusHiStage2_1[6] : core_sPlusStage2_1[7]) ^ _zz_I3_99);
    _zz_C_123[8] = ((_zz_C_122 ? core_sMinusHiStage2_1[7] : core_sPlusStage2_1[8]) ^ _zz_I3_99);
    _zz_C_123[9] = ((_zz_C_122 ? core_sMinusHiStage2_1[8] : core_sPlusStage2_1[9]) ^ _zz_I3_99);
    _zz_C_123[10] = ((_zz_C_122 ? core_sMinusHiStage2_1[9] : core_sPlusStage2_1[10]) ^ _zz_I3_99);
    _zz_C_123[11] = ((_zz_C_122 ? core_sMinusHiStage2_1[10] : core_sPlusStage2_1[11]) ^ _zz_I3_99);
    _zz_C_123[12] = ((_zz_C_122 ? core_sMinusHiStage2_1[11] : core_sPlusStage2_1[12]) ^ _zz_I3_99);
    _zz_C_123[13] = ((_zz_C_122 ? core_sMinusHiStage2_1[12] : core_sPlusStage2_1[13]) ^ _zz_I3_99);
    _zz_C_123[14] = ((_zz_C_122 ? core_sMinusHiStage2_1[13] : core_sPlusStage2_1[14]) ^ _zz_I3_99);
    _zz_C_123[15] = ((_zz_C_122 ? core_sMinusHiStage2_1[14] : core_sPlusStage2_1[15]) ^ _zz_I3_99);
    _zz_C_123[16] = ((_zz_C_122 ? core_sMinusHiStage2_1[15] : core_sPlusStage2_1[16]) ^ _zz_I3_99);
  end

  assign dsp58Simd_12_B = _zz_B_112;
  assign dsp58Simd_12_A = {10'h0,_zz_A_112};
  assign dsp58Simd_12_C = {{10'h0,_zz_C_256},_zz_C_258};
  assign _zz_I3_100 = core_pairCodeStage2_8_6_regNextWhen[0];
  assign _zz_I4_100 = core_pairCodeStage2_8_6_regNextWhen[1];
  assign _zz_B_50 = (_zz_I3_100 ^ _zz_I4_100);
  assign lut62_100_I0 = core_sPlusDelayed_8[0];
  assign lut62_100_I1 = core_sPlusDelayed_8[1];
  assign lut62_100_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_B_51[0] = lut62_100_O5;
    _zz_B_51[1] = lut62_100_O6;
    _zz_B_51[2] = ((_zz_B_50 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_100);
    _zz_B_51[3] = ((_zz_B_50 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_100);
    _zz_B_51[4] = ((_zz_B_50 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_100);
    _zz_B_51[5] = ((_zz_B_50 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_100);
    _zz_B_51[6] = ((_zz_B_50 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_100);
    _zz_B_51[7] = ((_zz_B_50 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_100);
    _zz_B_51[8] = ((_zz_B_50 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_100);
    _zz_B_51[9] = ((_zz_B_50 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_100);
    _zz_B_51[10] = ((_zz_B_50 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_100);
    _zz_B_51[11] = ((_zz_B_50 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_100);
    _zz_B_51[12] = ((_zz_B_50 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_100);
    _zz_B_51[13] = ((_zz_B_50 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_100);
    _zz_B_51[14] = ((_zz_B_50 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_100);
    _zz_B_51[15] = ((_zz_B_50 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_100);
    _zz_B_51[16] = ((_zz_B_50 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_100);
  end

  assign _zz_I3_101 = core_pairCodeStage2_8_7_regNextWhen[0];
  assign _zz_I4_101 = core_pairCodeStage2_8_7_regNextWhen[1];
  assign _zz_A_50 = (_zz_I3_101 ^ _zz_I4_101);
  assign lut62_101_I0 = core_sPlusDelayed_8[0];
  assign lut62_101_I1 = core_sPlusDelayed_8[1];
  assign lut62_101_I2 = core_sMinusHiDelayed_8[0];
  always @(*) begin
    _zz_A_51[0] = lut62_101_O5;
    _zz_A_51[1] = lut62_101_O6;
    _zz_A_51[2] = ((_zz_A_50 ? core_sMinusHiDelayed_8[1] : core_sPlusDelayed_8[2]) ^ _zz_I3_101);
    _zz_A_51[3] = ((_zz_A_50 ? core_sMinusHiDelayed_8[2] : core_sPlusDelayed_8[3]) ^ _zz_I3_101);
    _zz_A_51[4] = ((_zz_A_50 ? core_sMinusHiDelayed_8[3] : core_sPlusDelayed_8[4]) ^ _zz_I3_101);
    _zz_A_51[5] = ((_zz_A_50 ? core_sMinusHiDelayed_8[4] : core_sPlusDelayed_8[5]) ^ _zz_I3_101);
    _zz_A_51[6] = ((_zz_A_50 ? core_sMinusHiDelayed_8[5] : core_sPlusDelayed_8[6]) ^ _zz_I3_101);
    _zz_A_51[7] = ((_zz_A_50 ? core_sMinusHiDelayed_8[6] : core_sPlusDelayed_8[7]) ^ _zz_I3_101);
    _zz_A_51[8] = ((_zz_A_50 ? core_sMinusHiDelayed_8[7] : core_sPlusDelayed_8[8]) ^ _zz_I3_101);
    _zz_A_51[9] = ((_zz_A_50 ? core_sMinusHiDelayed_8[8] : core_sPlusDelayed_8[9]) ^ _zz_I3_101);
    _zz_A_51[10] = ((_zz_A_50 ? core_sMinusHiDelayed_8[9] : core_sPlusDelayed_8[10]) ^ _zz_I3_101);
    _zz_A_51[11] = ((_zz_A_50 ? core_sMinusHiDelayed_8[10] : core_sPlusDelayed_8[11]) ^ _zz_I3_101);
    _zz_A_51[12] = ((_zz_A_50 ? core_sMinusHiDelayed_8[11] : core_sPlusDelayed_8[12]) ^ _zz_I3_101);
    _zz_A_51[13] = ((_zz_A_50 ? core_sMinusHiDelayed_8[12] : core_sPlusDelayed_8[13]) ^ _zz_I3_101);
    _zz_A_51[14] = ((_zz_A_50 ? core_sMinusHiDelayed_8[13] : core_sPlusDelayed_8[14]) ^ _zz_I3_101);
    _zz_A_51[15] = ((_zz_A_50 ? core_sMinusHiDelayed_8[14] : core_sPlusDelayed_8[15]) ^ _zz_I3_101);
    _zz_A_51[16] = ((_zz_A_50 ? core_sMinusHiDelayed_8[15] : core_sPlusDelayed_8[16]) ^ _zz_I3_101);
  end

  assign _zz_I3_102 = core_pairCodeStage2_9_6_regNextWhen[0];
  assign _zz_I4_102 = core_pairCodeStage2_9_6_regNextWhen[1];
  assign _zz_C_125 = (_zz_I3_102 ^ _zz_I4_102);
  assign lut62_102_I0 = core_sPlusDelayed_9[0];
  assign lut62_102_I1 = core_sPlusDelayed_9[1];
  assign lut62_102_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_126[0] = lut62_102_O5;
    _zz_C_126[1] = lut62_102_O6;
    _zz_C_126[2] = ((_zz_C_125 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_102);
    _zz_C_126[3] = ((_zz_C_125 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_102);
    _zz_C_126[4] = ((_zz_C_125 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_102);
    _zz_C_126[5] = ((_zz_C_125 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_102);
    _zz_C_126[6] = ((_zz_C_125 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_102);
    _zz_C_126[7] = ((_zz_C_125 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_102);
    _zz_C_126[8] = ((_zz_C_125 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_102);
    _zz_C_126[9] = ((_zz_C_125 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_102);
    _zz_C_126[10] = ((_zz_C_125 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_102);
    _zz_C_126[11] = ((_zz_C_125 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_102);
    _zz_C_126[12] = ((_zz_C_125 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_102);
    _zz_C_126[13] = ((_zz_C_125 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_102);
    _zz_C_126[14] = ((_zz_C_125 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_102);
    _zz_C_126[15] = ((_zz_C_125 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_102);
    _zz_C_126[16] = ((_zz_C_125 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_102);
  end

  assign _zz_I3_103 = core_pairCodeStage2_9_7_regNextWhen[0];
  assign _zz_I4_103 = core_pairCodeStage2_9_7_regNextWhen[1];
  assign _zz_C_127 = (_zz_I3_103 ^ _zz_I4_103);
  assign lut62_103_I0 = core_sPlusDelayed_9[0];
  assign lut62_103_I1 = core_sPlusDelayed_9[1];
  assign lut62_103_I2 = core_sMinusHiDelayed_9[0];
  always @(*) begin
    _zz_C_128[0] = lut62_103_O5;
    _zz_C_128[1] = lut62_103_O6;
    _zz_C_128[2] = ((_zz_C_127 ? core_sMinusHiDelayed_9[1] : core_sPlusDelayed_9[2]) ^ _zz_I3_103);
    _zz_C_128[3] = ((_zz_C_127 ? core_sMinusHiDelayed_9[2] : core_sPlusDelayed_9[3]) ^ _zz_I3_103);
    _zz_C_128[4] = ((_zz_C_127 ? core_sMinusHiDelayed_9[3] : core_sPlusDelayed_9[4]) ^ _zz_I3_103);
    _zz_C_128[5] = ((_zz_C_127 ? core_sMinusHiDelayed_9[4] : core_sPlusDelayed_9[5]) ^ _zz_I3_103);
    _zz_C_128[6] = ((_zz_C_127 ? core_sMinusHiDelayed_9[5] : core_sPlusDelayed_9[6]) ^ _zz_I3_103);
    _zz_C_128[7] = ((_zz_C_127 ? core_sMinusHiDelayed_9[6] : core_sPlusDelayed_9[7]) ^ _zz_I3_103);
    _zz_C_128[8] = ((_zz_C_127 ? core_sMinusHiDelayed_9[7] : core_sPlusDelayed_9[8]) ^ _zz_I3_103);
    _zz_C_128[9] = ((_zz_C_127 ? core_sMinusHiDelayed_9[8] : core_sPlusDelayed_9[9]) ^ _zz_I3_103);
    _zz_C_128[10] = ((_zz_C_127 ? core_sMinusHiDelayed_9[9] : core_sPlusDelayed_9[10]) ^ _zz_I3_103);
    _zz_C_128[11] = ((_zz_C_127 ? core_sMinusHiDelayed_9[10] : core_sPlusDelayed_9[11]) ^ _zz_I3_103);
    _zz_C_128[12] = ((_zz_C_127 ? core_sMinusHiDelayed_9[11] : core_sPlusDelayed_9[12]) ^ _zz_I3_103);
    _zz_C_128[13] = ((_zz_C_127 ? core_sMinusHiDelayed_9[12] : core_sPlusDelayed_9[13]) ^ _zz_I3_103);
    _zz_C_128[14] = ((_zz_C_127 ? core_sMinusHiDelayed_9[13] : core_sPlusDelayed_9[14]) ^ _zz_I3_103);
    _zz_C_128[15] = ((_zz_C_127 ? core_sMinusHiDelayed_9[14] : core_sPlusDelayed_9[15]) ^ _zz_I3_103);
    _zz_C_128[16] = ((_zz_C_127 ? core_sMinusHiDelayed_9[15] : core_sPlusDelayed_9[16]) ^ _zz_I3_103);
  end

  assign core_dsps_3_0_B = _zz_B_114;
  assign core_dsps_3_0_A = {10'h0,_zz_A_114};
  assign core_dsps_3_0_C = {{10'h0,_zz_C_260},_zz_C_262};
  assign _zz_I3_104 = core_pairCodeStage2_2_6[0];
  assign _zz_I4_104 = core_pairCodeStage2_2_6[1];
  assign _zz_B_52 = (_zz_I3_104 ^ _zz_I4_104);
  assign lut62_104_I0 = core_sPlusStage2_2[0];
  assign lut62_104_I1 = core_sPlusStage2_2[1];
  assign lut62_104_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_B_53[0] = lut62_104_O5;
    _zz_B_53[1] = lut62_104_O6;
    _zz_B_53[2] = ((_zz_B_52 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_104);
    _zz_B_53[3] = ((_zz_B_52 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_104);
    _zz_B_53[4] = ((_zz_B_52 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_104);
    _zz_B_53[5] = ((_zz_B_52 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_104);
    _zz_B_53[6] = ((_zz_B_52 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_104);
    _zz_B_53[7] = ((_zz_B_52 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_104);
    _zz_B_53[8] = ((_zz_B_52 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_104);
    _zz_B_53[9] = ((_zz_B_52 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_104);
    _zz_B_53[10] = ((_zz_B_52 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_104);
    _zz_B_53[11] = ((_zz_B_52 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_104);
    _zz_B_53[12] = ((_zz_B_52 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_104);
    _zz_B_53[13] = ((_zz_B_52 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_104);
    _zz_B_53[14] = ((_zz_B_52 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_104);
    _zz_B_53[15] = ((_zz_B_52 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_104);
    _zz_B_53[16] = ((_zz_B_52 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_104);
  end

  assign _zz_I3_105 = core_pairCodeStage2_2_7[0];
  assign _zz_I4_105 = core_pairCodeStage2_2_7[1];
  assign _zz_A_52 = (_zz_I3_105 ^ _zz_I4_105);
  assign lut62_105_I0 = core_sPlusStage2_2[0];
  assign lut62_105_I1 = core_sPlusStage2_2[1];
  assign lut62_105_I2 = core_sMinusHiStage2_2[0];
  always @(*) begin
    _zz_A_53[0] = lut62_105_O5;
    _zz_A_53[1] = lut62_105_O6;
    _zz_A_53[2] = ((_zz_A_52 ? core_sMinusHiStage2_2[1] : core_sPlusStage2_2[2]) ^ _zz_I3_105);
    _zz_A_53[3] = ((_zz_A_52 ? core_sMinusHiStage2_2[2] : core_sPlusStage2_2[3]) ^ _zz_I3_105);
    _zz_A_53[4] = ((_zz_A_52 ? core_sMinusHiStage2_2[3] : core_sPlusStage2_2[4]) ^ _zz_I3_105);
    _zz_A_53[5] = ((_zz_A_52 ? core_sMinusHiStage2_2[4] : core_sPlusStage2_2[5]) ^ _zz_I3_105);
    _zz_A_53[6] = ((_zz_A_52 ? core_sMinusHiStage2_2[5] : core_sPlusStage2_2[6]) ^ _zz_I3_105);
    _zz_A_53[7] = ((_zz_A_52 ? core_sMinusHiStage2_2[6] : core_sPlusStage2_2[7]) ^ _zz_I3_105);
    _zz_A_53[8] = ((_zz_A_52 ? core_sMinusHiStage2_2[7] : core_sPlusStage2_2[8]) ^ _zz_I3_105);
    _zz_A_53[9] = ((_zz_A_52 ? core_sMinusHiStage2_2[8] : core_sPlusStage2_2[9]) ^ _zz_I3_105);
    _zz_A_53[10] = ((_zz_A_52 ? core_sMinusHiStage2_2[9] : core_sPlusStage2_2[10]) ^ _zz_I3_105);
    _zz_A_53[11] = ((_zz_A_52 ? core_sMinusHiStage2_2[10] : core_sPlusStage2_2[11]) ^ _zz_I3_105);
    _zz_A_53[12] = ((_zz_A_52 ? core_sMinusHiStage2_2[11] : core_sPlusStage2_2[12]) ^ _zz_I3_105);
    _zz_A_53[13] = ((_zz_A_52 ? core_sMinusHiStage2_2[12] : core_sPlusStage2_2[13]) ^ _zz_I3_105);
    _zz_A_53[14] = ((_zz_A_52 ? core_sMinusHiStage2_2[13] : core_sPlusStage2_2[14]) ^ _zz_I3_105);
    _zz_A_53[15] = ((_zz_A_52 ? core_sMinusHiStage2_2[14] : core_sPlusStage2_2[15]) ^ _zz_I3_105);
    _zz_A_53[16] = ((_zz_A_52 ? core_sMinusHiStage2_2[15] : core_sPlusStage2_2[16]) ^ _zz_I3_105);
  end

  assign _zz_I3_106 = core_pairCodeStage2_3_6[0];
  assign _zz_I4_106 = core_pairCodeStage2_3_6[1];
  assign _zz_C_130 = (_zz_I3_106 ^ _zz_I4_106);
  assign lut62_106_I0 = core_sPlusStage2_3[0];
  assign lut62_106_I1 = core_sPlusStage2_3[1];
  assign lut62_106_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_131[0] = lut62_106_O5;
    _zz_C_131[1] = lut62_106_O6;
    _zz_C_131[2] = ((_zz_C_130 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_106);
    _zz_C_131[3] = ((_zz_C_130 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_106);
    _zz_C_131[4] = ((_zz_C_130 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_106);
    _zz_C_131[5] = ((_zz_C_130 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_106);
    _zz_C_131[6] = ((_zz_C_130 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_106);
    _zz_C_131[7] = ((_zz_C_130 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_106);
    _zz_C_131[8] = ((_zz_C_130 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_106);
    _zz_C_131[9] = ((_zz_C_130 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_106);
    _zz_C_131[10] = ((_zz_C_130 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_106);
    _zz_C_131[11] = ((_zz_C_130 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_106);
    _zz_C_131[12] = ((_zz_C_130 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_106);
    _zz_C_131[13] = ((_zz_C_130 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_106);
    _zz_C_131[14] = ((_zz_C_130 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_106);
    _zz_C_131[15] = ((_zz_C_130 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_106);
    _zz_C_131[16] = ((_zz_C_130 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_106);
  end

  assign _zz_I3_107 = core_pairCodeStage2_3_7[0];
  assign _zz_I4_107 = core_pairCodeStage2_3_7[1];
  assign _zz_C_132 = (_zz_I3_107 ^ _zz_I4_107);
  assign lut62_107_I0 = core_sPlusStage2_3[0];
  assign lut62_107_I1 = core_sPlusStage2_3[1];
  assign lut62_107_I2 = core_sMinusHiStage2_3[0];
  always @(*) begin
    _zz_C_133[0] = lut62_107_O5;
    _zz_C_133[1] = lut62_107_O6;
    _zz_C_133[2] = ((_zz_C_132 ? core_sMinusHiStage2_3[1] : core_sPlusStage2_3[2]) ^ _zz_I3_107);
    _zz_C_133[3] = ((_zz_C_132 ? core_sMinusHiStage2_3[2] : core_sPlusStage2_3[3]) ^ _zz_I3_107);
    _zz_C_133[4] = ((_zz_C_132 ? core_sMinusHiStage2_3[3] : core_sPlusStage2_3[4]) ^ _zz_I3_107);
    _zz_C_133[5] = ((_zz_C_132 ? core_sMinusHiStage2_3[4] : core_sPlusStage2_3[5]) ^ _zz_I3_107);
    _zz_C_133[6] = ((_zz_C_132 ? core_sMinusHiStage2_3[5] : core_sPlusStage2_3[6]) ^ _zz_I3_107);
    _zz_C_133[7] = ((_zz_C_132 ? core_sMinusHiStage2_3[6] : core_sPlusStage2_3[7]) ^ _zz_I3_107);
    _zz_C_133[8] = ((_zz_C_132 ? core_sMinusHiStage2_3[7] : core_sPlusStage2_3[8]) ^ _zz_I3_107);
    _zz_C_133[9] = ((_zz_C_132 ? core_sMinusHiStage2_3[8] : core_sPlusStage2_3[9]) ^ _zz_I3_107);
    _zz_C_133[10] = ((_zz_C_132 ? core_sMinusHiStage2_3[9] : core_sPlusStage2_3[10]) ^ _zz_I3_107);
    _zz_C_133[11] = ((_zz_C_132 ? core_sMinusHiStage2_3[10] : core_sPlusStage2_3[11]) ^ _zz_I3_107);
    _zz_C_133[12] = ((_zz_C_132 ? core_sMinusHiStage2_3[11] : core_sPlusStage2_3[12]) ^ _zz_I3_107);
    _zz_C_133[13] = ((_zz_C_132 ? core_sMinusHiStage2_3[12] : core_sPlusStage2_3[13]) ^ _zz_I3_107);
    _zz_C_133[14] = ((_zz_C_132 ? core_sMinusHiStage2_3[13] : core_sPlusStage2_3[14]) ^ _zz_I3_107);
    _zz_C_133[15] = ((_zz_C_132 ? core_sMinusHiStage2_3[14] : core_sPlusStage2_3[15]) ^ _zz_I3_107);
    _zz_C_133[16] = ((_zz_C_132 ? core_sMinusHiStage2_3[15] : core_sPlusStage2_3[16]) ^ _zz_I3_107);
  end

  assign dsp58Simd_13_B = _zz_B_116;
  assign dsp58Simd_13_A = {10'h0,_zz_A_116};
  assign dsp58Simd_13_C = {{10'h0,_zz_C_264},_zz_C_266};
  assign _zz_I3_108 = core_pairCodeStage2_10_6_regNextWhen[0];
  assign _zz_I4_108 = core_pairCodeStage2_10_6_regNextWhen[1];
  assign _zz_B_54 = (_zz_I3_108 ^ _zz_I4_108);
  assign lut62_108_I0 = core_sPlusDelayed_10[0];
  assign lut62_108_I1 = core_sPlusDelayed_10[1];
  assign lut62_108_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_B_55[0] = lut62_108_O5;
    _zz_B_55[1] = lut62_108_O6;
    _zz_B_55[2] = ((_zz_B_54 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_108);
    _zz_B_55[3] = ((_zz_B_54 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_108);
    _zz_B_55[4] = ((_zz_B_54 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_108);
    _zz_B_55[5] = ((_zz_B_54 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_108);
    _zz_B_55[6] = ((_zz_B_54 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_108);
    _zz_B_55[7] = ((_zz_B_54 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_108);
    _zz_B_55[8] = ((_zz_B_54 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_108);
    _zz_B_55[9] = ((_zz_B_54 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_108);
    _zz_B_55[10] = ((_zz_B_54 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_108);
    _zz_B_55[11] = ((_zz_B_54 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_108);
    _zz_B_55[12] = ((_zz_B_54 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_108);
    _zz_B_55[13] = ((_zz_B_54 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_108);
    _zz_B_55[14] = ((_zz_B_54 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_108);
    _zz_B_55[15] = ((_zz_B_54 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_108);
    _zz_B_55[16] = ((_zz_B_54 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_108);
  end

  assign _zz_I3_109 = core_pairCodeStage2_10_7_regNextWhen[0];
  assign _zz_I4_109 = core_pairCodeStage2_10_7_regNextWhen[1];
  assign _zz_A_54 = (_zz_I3_109 ^ _zz_I4_109);
  assign lut62_109_I0 = core_sPlusDelayed_10[0];
  assign lut62_109_I1 = core_sPlusDelayed_10[1];
  assign lut62_109_I2 = core_sMinusHiDelayed_10[0];
  always @(*) begin
    _zz_A_55[0] = lut62_109_O5;
    _zz_A_55[1] = lut62_109_O6;
    _zz_A_55[2] = ((_zz_A_54 ? core_sMinusHiDelayed_10[1] : core_sPlusDelayed_10[2]) ^ _zz_I3_109);
    _zz_A_55[3] = ((_zz_A_54 ? core_sMinusHiDelayed_10[2] : core_sPlusDelayed_10[3]) ^ _zz_I3_109);
    _zz_A_55[4] = ((_zz_A_54 ? core_sMinusHiDelayed_10[3] : core_sPlusDelayed_10[4]) ^ _zz_I3_109);
    _zz_A_55[5] = ((_zz_A_54 ? core_sMinusHiDelayed_10[4] : core_sPlusDelayed_10[5]) ^ _zz_I3_109);
    _zz_A_55[6] = ((_zz_A_54 ? core_sMinusHiDelayed_10[5] : core_sPlusDelayed_10[6]) ^ _zz_I3_109);
    _zz_A_55[7] = ((_zz_A_54 ? core_sMinusHiDelayed_10[6] : core_sPlusDelayed_10[7]) ^ _zz_I3_109);
    _zz_A_55[8] = ((_zz_A_54 ? core_sMinusHiDelayed_10[7] : core_sPlusDelayed_10[8]) ^ _zz_I3_109);
    _zz_A_55[9] = ((_zz_A_54 ? core_sMinusHiDelayed_10[8] : core_sPlusDelayed_10[9]) ^ _zz_I3_109);
    _zz_A_55[10] = ((_zz_A_54 ? core_sMinusHiDelayed_10[9] : core_sPlusDelayed_10[10]) ^ _zz_I3_109);
    _zz_A_55[11] = ((_zz_A_54 ? core_sMinusHiDelayed_10[10] : core_sPlusDelayed_10[11]) ^ _zz_I3_109);
    _zz_A_55[12] = ((_zz_A_54 ? core_sMinusHiDelayed_10[11] : core_sPlusDelayed_10[12]) ^ _zz_I3_109);
    _zz_A_55[13] = ((_zz_A_54 ? core_sMinusHiDelayed_10[12] : core_sPlusDelayed_10[13]) ^ _zz_I3_109);
    _zz_A_55[14] = ((_zz_A_54 ? core_sMinusHiDelayed_10[13] : core_sPlusDelayed_10[14]) ^ _zz_I3_109);
    _zz_A_55[15] = ((_zz_A_54 ? core_sMinusHiDelayed_10[14] : core_sPlusDelayed_10[15]) ^ _zz_I3_109);
    _zz_A_55[16] = ((_zz_A_54 ? core_sMinusHiDelayed_10[15] : core_sPlusDelayed_10[16]) ^ _zz_I3_109);
  end

  assign _zz_I3_110 = core_pairCodeStage2_11_6_regNextWhen[0];
  assign _zz_I4_110 = core_pairCodeStage2_11_6_regNextWhen[1];
  assign _zz_C_135 = (_zz_I3_110 ^ _zz_I4_110);
  assign lut62_110_I0 = core_sPlusDelayed_11[0];
  assign lut62_110_I1 = core_sPlusDelayed_11[1];
  assign lut62_110_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_136[0] = lut62_110_O5;
    _zz_C_136[1] = lut62_110_O6;
    _zz_C_136[2] = ((_zz_C_135 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_110);
    _zz_C_136[3] = ((_zz_C_135 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_110);
    _zz_C_136[4] = ((_zz_C_135 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_110);
    _zz_C_136[5] = ((_zz_C_135 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_110);
    _zz_C_136[6] = ((_zz_C_135 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_110);
    _zz_C_136[7] = ((_zz_C_135 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_110);
    _zz_C_136[8] = ((_zz_C_135 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_110);
    _zz_C_136[9] = ((_zz_C_135 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_110);
    _zz_C_136[10] = ((_zz_C_135 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_110);
    _zz_C_136[11] = ((_zz_C_135 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_110);
    _zz_C_136[12] = ((_zz_C_135 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_110);
    _zz_C_136[13] = ((_zz_C_135 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_110);
    _zz_C_136[14] = ((_zz_C_135 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_110);
    _zz_C_136[15] = ((_zz_C_135 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_110);
    _zz_C_136[16] = ((_zz_C_135 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_110);
  end

  assign _zz_I3_111 = core_pairCodeStage2_11_7_regNextWhen[0];
  assign _zz_I4_111 = core_pairCodeStage2_11_7_regNextWhen[1];
  assign _zz_C_137 = (_zz_I3_111 ^ _zz_I4_111);
  assign lut62_111_I0 = core_sPlusDelayed_11[0];
  assign lut62_111_I1 = core_sPlusDelayed_11[1];
  assign lut62_111_I2 = core_sMinusHiDelayed_11[0];
  always @(*) begin
    _zz_C_138[0] = lut62_111_O5;
    _zz_C_138[1] = lut62_111_O6;
    _zz_C_138[2] = ((_zz_C_137 ? core_sMinusHiDelayed_11[1] : core_sPlusDelayed_11[2]) ^ _zz_I3_111);
    _zz_C_138[3] = ((_zz_C_137 ? core_sMinusHiDelayed_11[2] : core_sPlusDelayed_11[3]) ^ _zz_I3_111);
    _zz_C_138[4] = ((_zz_C_137 ? core_sMinusHiDelayed_11[3] : core_sPlusDelayed_11[4]) ^ _zz_I3_111);
    _zz_C_138[5] = ((_zz_C_137 ? core_sMinusHiDelayed_11[4] : core_sPlusDelayed_11[5]) ^ _zz_I3_111);
    _zz_C_138[6] = ((_zz_C_137 ? core_sMinusHiDelayed_11[5] : core_sPlusDelayed_11[6]) ^ _zz_I3_111);
    _zz_C_138[7] = ((_zz_C_137 ? core_sMinusHiDelayed_11[6] : core_sPlusDelayed_11[7]) ^ _zz_I3_111);
    _zz_C_138[8] = ((_zz_C_137 ? core_sMinusHiDelayed_11[7] : core_sPlusDelayed_11[8]) ^ _zz_I3_111);
    _zz_C_138[9] = ((_zz_C_137 ? core_sMinusHiDelayed_11[8] : core_sPlusDelayed_11[9]) ^ _zz_I3_111);
    _zz_C_138[10] = ((_zz_C_137 ? core_sMinusHiDelayed_11[9] : core_sPlusDelayed_11[10]) ^ _zz_I3_111);
    _zz_C_138[11] = ((_zz_C_137 ? core_sMinusHiDelayed_11[10] : core_sPlusDelayed_11[11]) ^ _zz_I3_111);
    _zz_C_138[12] = ((_zz_C_137 ? core_sMinusHiDelayed_11[11] : core_sPlusDelayed_11[12]) ^ _zz_I3_111);
    _zz_C_138[13] = ((_zz_C_137 ? core_sMinusHiDelayed_11[12] : core_sPlusDelayed_11[13]) ^ _zz_I3_111);
    _zz_C_138[14] = ((_zz_C_137 ? core_sMinusHiDelayed_11[13] : core_sPlusDelayed_11[14]) ^ _zz_I3_111);
    _zz_C_138[15] = ((_zz_C_137 ? core_sMinusHiDelayed_11[14] : core_sPlusDelayed_11[15]) ^ _zz_I3_111);
    _zz_C_138[16] = ((_zz_C_137 ? core_sMinusHiDelayed_11[15] : core_sPlusDelayed_11[16]) ^ _zz_I3_111);
  end

  assign core_dsps_3_1_B = _zz_B_118;
  assign core_dsps_3_1_A = {10'h0,_zz_A_118};
  assign core_dsps_3_1_C = {{10'h0,_zz_C_268},_zz_C_270};
  assign _zz_I3_112 = core_pairCodeStage2_4_6[0];
  assign _zz_I4_112 = core_pairCodeStage2_4_6[1];
  assign _zz_B_56 = (_zz_I3_112 ^ _zz_I4_112);
  assign lut62_112_I0 = core_sPlusStage2_4[0];
  assign lut62_112_I1 = core_sPlusStage2_4[1];
  assign lut62_112_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_B_57[0] = lut62_112_O5;
    _zz_B_57[1] = lut62_112_O6;
    _zz_B_57[2] = ((_zz_B_56 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_112);
    _zz_B_57[3] = ((_zz_B_56 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_112);
    _zz_B_57[4] = ((_zz_B_56 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_112);
    _zz_B_57[5] = ((_zz_B_56 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_112);
    _zz_B_57[6] = ((_zz_B_56 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_112);
    _zz_B_57[7] = ((_zz_B_56 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_112);
    _zz_B_57[8] = ((_zz_B_56 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_112);
    _zz_B_57[9] = ((_zz_B_56 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_112);
    _zz_B_57[10] = ((_zz_B_56 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_112);
    _zz_B_57[11] = ((_zz_B_56 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_112);
    _zz_B_57[12] = ((_zz_B_56 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_112);
    _zz_B_57[13] = ((_zz_B_56 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_112);
    _zz_B_57[14] = ((_zz_B_56 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_112);
    _zz_B_57[15] = ((_zz_B_56 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_112);
    _zz_B_57[16] = ((_zz_B_56 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_112);
  end

  assign _zz_I3_113 = core_pairCodeStage2_4_7[0];
  assign _zz_I4_113 = core_pairCodeStage2_4_7[1];
  assign _zz_A_56 = (_zz_I3_113 ^ _zz_I4_113);
  assign lut62_113_I0 = core_sPlusStage2_4[0];
  assign lut62_113_I1 = core_sPlusStage2_4[1];
  assign lut62_113_I2 = core_sMinusHiStage2_4[0];
  always @(*) begin
    _zz_A_57[0] = lut62_113_O5;
    _zz_A_57[1] = lut62_113_O6;
    _zz_A_57[2] = ((_zz_A_56 ? core_sMinusHiStage2_4[1] : core_sPlusStage2_4[2]) ^ _zz_I3_113);
    _zz_A_57[3] = ((_zz_A_56 ? core_sMinusHiStage2_4[2] : core_sPlusStage2_4[3]) ^ _zz_I3_113);
    _zz_A_57[4] = ((_zz_A_56 ? core_sMinusHiStage2_4[3] : core_sPlusStage2_4[4]) ^ _zz_I3_113);
    _zz_A_57[5] = ((_zz_A_56 ? core_sMinusHiStage2_4[4] : core_sPlusStage2_4[5]) ^ _zz_I3_113);
    _zz_A_57[6] = ((_zz_A_56 ? core_sMinusHiStage2_4[5] : core_sPlusStage2_4[6]) ^ _zz_I3_113);
    _zz_A_57[7] = ((_zz_A_56 ? core_sMinusHiStage2_4[6] : core_sPlusStage2_4[7]) ^ _zz_I3_113);
    _zz_A_57[8] = ((_zz_A_56 ? core_sMinusHiStage2_4[7] : core_sPlusStage2_4[8]) ^ _zz_I3_113);
    _zz_A_57[9] = ((_zz_A_56 ? core_sMinusHiStage2_4[8] : core_sPlusStage2_4[9]) ^ _zz_I3_113);
    _zz_A_57[10] = ((_zz_A_56 ? core_sMinusHiStage2_4[9] : core_sPlusStage2_4[10]) ^ _zz_I3_113);
    _zz_A_57[11] = ((_zz_A_56 ? core_sMinusHiStage2_4[10] : core_sPlusStage2_4[11]) ^ _zz_I3_113);
    _zz_A_57[12] = ((_zz_A_56 ? core_sMinusHiStage2_4[11] : core_sPlusStage2_4[12]) ^ _zz_I3_113);
    _zz_A_57[13] = ((_zz_A_56 ? core_sMinusHiStage2_4[12] : core_sPlusStage2_4[13]) ^ _zz_I3_113);
    _zz_A_57[14] = ((_zz_A_56 ? core_sMinusHiStage2_4[13] : core_sPlusStage2_4[14]) ^ _zz_I3_113);
    _zz_A_57[15] = ((_zz_A_56 ? core_sMinusHiStage2_4[14] : core_sPlusStage2_4[15]) ^ _zz_I3_113);
    _zz_A_57[16] = ((_zz_A_56 ? core_sMinusHiStage2_4[15] : core_sPlusStage2_4[16]) ^ _zz_I3_113);
  end

  assign _zz_I3_114 = core_pairCodeStage2_5_6[0];
  assign _zz_I4_114 = core_pairCodeStage2_5_6[1];
  assign _zz_C_140 = (_zz_I3_114 ^ _zz_I4_114);
  assign lut62_114_I0 = core_sPlusStage2_5[0];
  assign lut62_114_I1 = core_sPlusStage2_5[1];
  assign lut62_114_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_141[0] = lut62_114_O5;
    _zz_C_141[1] = lut62_114_O6;
    _zz_C_141[2] = ((_zz_C_140 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_114);
    _zz_C_141[3] = ((_zz_C_140 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_114);
    _zz_C_141[4] = ((_zz_C_140 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_114);
    _zz_C_141[5] = ((_zz_C_140 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_114);
    _zz_C_141[6] = ((_zz_C_140 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_114);
    _zz_C_141[7] = ((_zz_C_140 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_114);
    _zz_C_141[8] = ((_zz_C_140 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_114);
    _zz_C_141[9] = ((_zz_C_140 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_114);
    _zz_C_141[10] = ((_zz_C_140 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_114);
    _zz_C_141[11] = ((_zz_C_140 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_114);
    _zz_C_141[12] = ((_zz_C_140 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_114);
    _zz_C_141[13] = ((_zz_C_140 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_114);
    _zz_C_141[14] = ((_zz_C_140 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_114);
    _zz_C_141[15] = ((_zz_C_140 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_114);
    _zz_C_141[16] = ((_zz_C_140 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_114);
  end

  assign _zz_I3_115 = core_pairCodeStage2_5_7[0];
  assign _zz_I4_115 = core_pairCodeStage2_5_7[1];
  assign _zz_C_142 = (_zz_I3_115 ^ _zz_I4_115);
  assign lut62_115_I0 = core_sPlusStage2_5[0];
  assign lut62_115_I1 = core_sPlusStage2_5[1];
  assign lut62_115_I2 = core_sMinusHiStage2_5[0];
  always @(*) begin
    _zz_C_143[0] = lut62_115_O5;
    _zz_C_143[1] = lut62_115_O6;
    _zz_C_143[2] = ((_zz_C_142 ? core_sMinusHiStage2_5[1] : core_sPlusStage2_5[2]) ^ _zz_I3_115);
    _zz_C_143[3] = ((_zz_C_142 ? core_sMinusHiStage2_5[2] : core_sPlusStage2_5[3]) ^ _zz_I3_115);
    _zz_C_143[4] = ((_zz_C_142 ? core_sMinusHiStage2_5[3] : core_sPlusStage2_5[4]) ^ _zz_I3_115);
    _zz_C_143[5] = ((_zz_C_142 ? core_sMinusHiStage2_5[4] : core_sPlusStage2_5[5]) ^ _zz_I3_115);
    _zz_C_143[6] = ((_zz_C_142 ? core_sMinusHiStage2_5[5] : core_sPlusStage2_5[6]) ^ _zz_I3_115);
    _zz_C_143[7] = ((_zz_C_142 ? core_sMinusHiStage2_5[6] : core_sPlusStage2_5[7]) ^ _zz_I3_115);
    _zz_C_143[8] = ((_zz_C_142 ? core_sMinusHiStage2_5[7] : core_sPlusStage2_5[8]) ^ _zz_I3_115);
    _zz_C_143[9] = ((_zz_C_142 ? core_sMinusHiStage2_5[8] : core_sPlusStage2_5[9]) ^ _zz_I3_115);
    _zz_C_143[10] = ((_zz_C_142 ? core_sMinusHiStage2_5[9] : core_sPlusStage2_5[10]) ^ _zz_I3_115);
    _zz_C_143[11] = ((_zz_C_142 ? core_sMinusHiStage2_5[10] : core_sPlusStage2_5[11]) ^ _zz_I3_115);
    _zz_C_143[12] = ((_zz_C_142 ? core_sMinusHiStage2_5[11] : core_sPlusStage2_5[12]) ^ _zz_I3_115);
    _zz_C_143[13] = ((_zz_C_142 ? core_sMinusHiStage2_5[12] : core_sPlusStage2_5[13]) ^ _zz_I3_115);
    _zz_C_143[14] = ((_zz_C_142 ? core_sMinusHiStage2_5[13] : core_sPlusStage2_5[14]) ^ _zz_I3_115);
    _zz_C_143[15] = ((_zz_C_142 ? core_sMinusHiStage2_5[14] : core_sPlusStage2_5[15]) ^ _zz_I3_115);
    _zz_C_143[16] = ((_zz_C_142 ? core_sMinusHiStage2_5[15] : core_sPlusStage2_5[16]) ^ _zz_I3_115);
  end

  assign dsp58Simd_14_B = _zz_B_120;
  assign dsp58Simd_14_A = {10'h0,_zz_A_120};
  assign dsp58Simd_14_C = {{10'h0,_zz_C_272},_zz_C_274};
  assign _zz_I3_116 = core_pairCodeStage2_12_6_regNextWhen[0];
  assign _zz_I4_116 = core_pairCodeStage2_12_6_regNextWhen[1];
  assign _zz_B_58 = (_zz_I3_116 ^ _zz_I4_116);
  assign lut62_116_I0 = core_sPlusDelayed_12[0];
  assign lut62_116_I1 = core_sPlusDelayed_12[1];
  assign lut62_116_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_B_59[0] = lut62_116_O5;
    _zz_B_59[1] = lut62_116_O6;
    _zz_B_59[2] = ((_zz_B_58 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_116);
    _zz_B_59[3] = ((_zz_B_58 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_116);
    _zz_B_59[4] = ((_zz_B_58 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_116);
    _zz_B_59[5] = ((_zz_B_58 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_116);
    _zz_B_59[6] = ((_zz_B_58 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_116);
    _zz_B_59[7] = ((_zz_B_58 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_116);
    _zz_B_59[8] = ((_zz_B_58 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_116);
    _zz_B_59[9] = ((_zz_B_58 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_116);
    _zz_B_59[10] = ((_zz_B_58 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_116);
    _zz_B_59[11] = ((_zz_B_58 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_116);
    _zz_B_59[12] = ((_zz_B_58 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_116);
    _zz_B_59[13] = ((_zz_B_58 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_116);
    _zz_B_59[14] = ((_zz_B_58 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_116);
    _zz_B_59[15] = ((_zz_B_58 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_116);
    _zz_B_59[16] = ((_zz_B_58 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_116);
  end

  assign _zz_I3_117 = core_pairCodeStage2_12_7_regNextWhen[0];
  assign _zz_I4_117 = core_pairCodeStage2_12_7_regNextWhen[1];
  assign _zz_A_58 = (_zz_I3_117 ^ _zz_I4_117);
  assign lut62_117_I0 = core_sPlusDelayed_12[0];
  assign lut62_117_I1 = core_sPlusDelayed_12[1];
  assign lut62_117_I2 = core_sMinusHiDelayed_12[0];
  always @(*) begin
    _zz_A_59[0] = lut62_117_O5;
    _zz_A_59[1] = lut62_117_O6;
    _zz_A_59[2] = ((_zz_A_58 ? core_sMinusHiDelayed_12[1] : core_sPlusDelayed_12[2]) ^ _zz_I3_117);
    _zz_A_59[3] = ((_zz_A_58 ? core_sMinusHiDelayed_12[2] : core_sPlusDelayed_12[3]) ^ _zz_I3_117);
    _zz_A_59[4] = ((_zz_A_58 ? core_sMinusHiDelayed_12[3] : core_sPlusDelayed_12[4]) ^ _zz_I3_117);
    _zz_A_59[5] = ((_zz_A_58 ? core_sMinusHiDelayed_12[4] : core_sPlusDelayed_12[5]) ^ _zz_I3_117);
    _zz_A_59[6] = ((_zz_A_58 ? core_sMinusHiDelayed_12[5] : core_sPlusDelayed_12[6]) ^ _zz_I3_117);
    _zz_A_59[7] = ((_zz_A_58 ? core_sMinusHiDelayed_12[6] : core_sPlusDelayed_12[7]) ^ _zz_I3_117);
    _zz_A_59[8] = ((_zz_A_58 ? core_sMinusHiDelayed_12[7] : core_sPlusDelayed_12[8]) ^ _zz_I3_117);
    _zz_A_59[9] = ((_zz_A_58 ? core_sMinusHiDelayed_12[8] : core_sPlusDelayed_12[9]) ^ _zz_I3_117);
    _zz_A_59[10] = ((_zz_A_58 ? core_sMinusHiDelayed_12[9] : core_sPlusDelayed_12[10]) ^ _zz_I3_117);
    _zz_A_59[11] = ((_zz_A_58 ? core_sMinusHiDelayed_12[10] : core_sPlusDelayed_12[11]) ^ _zz_I3_117);
    _zz_A_59[12] = ((_zz_A_58 ? core_sMinusHiDelayed_12[11] : core_sPlusDelayed_12[12]) ^ _zz_I3_117);
    _zz_A_59[13] = ((_zz_A_58 ? core_sMinusHiDelayed_12[12] : core_sPlusDelayed_12[13]) ^ _zz_I3_117);
    _zz_A_59[14] = ((_zz_A_58 ? core_sMinusHiDelayed_12[13] : core_sPlusDelayed_12[14]) ^ _zz_I3_117);
    _zz_A_59[15] = ((_zz_A_58 ? core_sMinusHiDelayed_12[14] : core_sPlusDelayed_12[15]) ^ _zz_I3_117);
    _zz_A_59[16] = ((_zz_A_58 ? core_sMinusHiDelayed_12[15] : core_sPlusDelayed_12[16]) ^ _zz_I3_117);
  end

  assign _zz_I3_118 = core_pairCodeStage2_13_6_regNextWhen[0];
  assign _zz_I4_118 = core_pairCodeStage2_13_6_regNextWhen[1];
  assign _zz_C_145 = (_zz_I3_118 ^ _zz_I4_118);
  assign lut62_118_I0 = core_sPlusDelayed_13[0];
  assign lut62_118_I1 = core_sPlusDelayed_13[1];
  assign lut62_118_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_146[0] = lut62_118_O5;
    _zz_C_146[1] = lut62_118_O6;
    _zz_C_146[2] = ((_zz_C_145 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_118);
    _zz_C_146[3] = ((_zz_C_145 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_118);
    _zz_C_146[4] = ((_zz_C_145 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_118);
    _zz_C_146[5] = ((_zz_C_145 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_118);
    _zz_C_146[6] = ((_zz_C_145 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_118);
    _zz_C_146[7] = ((_zz_C_145 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_118);
    _zz_C_146[8] = ((_zz_C_145 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_118);
    _zz_C_146[9] = ((_zz_C_145 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_118);
    _zz_C_146[10] = ((_zz_C_145 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_118);
    _zz_C_146[11] = ((_zz_C_145 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_118);
    _zz_C_146[12] = ((_zz_C_145 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_118);
    _zz_C_146[13] = ((_zz_C_145 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_118);
    _zz_C_146[14] = ((_zz_C_145 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_118);
    _zz_C_146[15] = ((_zz_C_145 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_118);
    _zz_C_146[16] = ((_zz_C_145 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_118);
  end

  assign _zz_I3_119 = core_pairCodeStage2_13_7_regNextWhen[0];
  assign _zz_I4_119 = core_pairCodeStage2_13_7_regNextWhen[1];
  assign _zz_C_147 = (_zz_I3_119 ^ _zz_I4_119);
  assign lut62_119_I0 = core_sPlusDelayed_13[0];
  assign lut62_119_I1 = core_sPlusDelayed_13[1];
  assign lut62_119_I2 = core_sMinusHiDelayed_13[0];
  always @(*) begin
    _zz_C_148[0] = lut62_119_O5;
    _zz_C_148[1] = lut62_119_O6;
    _zz_C_148[2] = ((_zz_C_147 ? core_sMinusHiDelayed_13[1] : core_sPlusDelayed_13[2]) ^ _zz_I3_119);
    _zz_C_148[3] = ((_zz_C_147 ? core_sMinusHiDelayed_13[2] : core_sPlusDelayed_13[3]) ^ _zz_I3_119);
    _zz_C_148[4] = ((_zz_C_147 ? core_sMinusHiDelayed_13[3] : core_sPlusDelayed_13[4]) ^ _zz_I3_119);
    _zz_C_148[5] = ((_zz_C_147 ? core_sMinusHiDelayed_13[4] : core_sPlusDelayed_13[5]) ^ _zz_I3_119);
    _zz_C_148[6] = ((_zz_C_147 ? core_sMinusHiDelayed_13[5] : core_sPlusDelayed_13[6]) ^ _zz_I3_119);
    _zz_C_148[7] = ((_zz_C_147 ? core_sMinusHiDelayed_13[6] : core_sPlusDelayed_13[7]) ^ _zz_I3_119);
    _zz_C_148[8] = ((_zz_C_147 ? core_sMinusHiDelayed_13[7] : core_sPlusDelayed_13[8]) ^ _zz_I3_119);
    _zz_C_148[9] = ((_zz_C_147 ? core_sMinusHiDelayed_13[8] : core_sPlusDelayed_13[9]) ^ _zz_I3_119);
    _zz_C_148[10] = ((_zz_C_147 ? core_sMinusHiDelayed_13[9] : core_sPlusDelayed_13[10]) ^ _zz_I3_119);
    _zz_C_148[11] = ((_zz_C_147 ? core_sMinusHiDelayed_13[10] : core_sPlusDelayed_13[11]) ^ _zz_I3_119);
    _zz_C_148[12] = ((_zz_C_147 ? core_sMinusHiDelayed_13[11] : core_sPlusDelayed_13[12]) ^ _zz_I3_119);
    _zz_C_148[13] = ((_zz_C_147 ? core_sMinusHiDelayed_13[12] : core_sPlusDelayed_13[13]) ^ _zz_I3_119);
    _zz_C_148[14] = ((_zz_C_147 ? core_sMinusHiDelayed_13[13] : core_sPlusDelayed_13[14]) ^ _zz_I3_119);
    _zz_C_148[15] = ((_zz_C_147 ? core_sMinusHiDelayed_13[14] : core_sPlusDelayed_13[15]) ^ _zz_I3_119);
    _zz_C_148[16] = ((_zz_C_147 ? core_sMinusHiDelayed_13[15] : core_sPlusDelayed_13[16]) ^ _zz_I3_119);
  end

  assign core_dsps_3_2_B = _zz_B_122;
  assign core_dsps_3_2_A = {10'h0,_zz_A_122};
  assign core_dsps_3_2_C = {{10'h0,_zz_C_276},_zz_C_278};
  assign _zz_I3_120 = core_pairCodeStage2_6_6[0];
  assign _zz_I4_120 = core_pairCodeStage2_6_6[1];
  assign _zz_B_60 = (_zz_I3_120 ^ _zz_I4_120);
  assign lut62_120_I0 = core_sPlusStage2_6[0];
  assign lut62_120_I1 = core_sPlusStage2_6[1];
  assign lut62_120_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_B_61[0] = lut62_120_O5;
    _zz_B_61[1] = lut62_120_O6;
    _zz_B_61[2] = ((_zz_B_60 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_120);
    _zz_B_61[3] = ((_zz_B_60 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_120);
    _zz_B_61[4] = ((_zz_B_60 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_120);
    _zz_B_61[5] = ((_zz_B_60 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_120);
    _zz_B_61[6] = ((_zz_B_60 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_120);
    _zz_B_61[7] = ((_zz_B_60 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_120);
    _zz_B_61[8] = ((_zz_B_60 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_120);
    _zz_B_61[9] = ((_zz_B_60 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_120);
    _zz_B_61[10] = ((_zz_B_60 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_120);
    _zz_B_61[11] = ((_zz_B_60 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_120);
    _zz_B_61[12] = ((_zz_B_60 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_120);
    _zz_B_61[13] = ((_zz_B_60 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_120);
    _zz_B_61[14] = ((_zz_B_60 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_120);
    _zz_B_61[15] = ((_zz_B_60 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_120);
    _zz_B_61[16] = ((_zz_B_60 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_120);
  end

  assign _zz_I3_121 = core_pairCodeStage2_6_7[0];
  assign _zz_I4_121 = core_pairCodeStage2_6_7[1];
  assign _zz_A_60 = (_zz_I3_121 ^ _zz_I4_121);
  assign lut62_121_I0 = core_sPlusStage2_6[0];
  assign lut62_121_I1 = core_sPlusStage2_6[1];
  assign lut62_121_I2 = core_sMinusHiStage2_6[0];
  always @(*) begin
    _zz_A_61[0] = lut62_121_O5;
    _zz_A_61[1] = lut62_121_O6;
    _zz_A_61[2] = ((_zz_A_60 ? core_sMinusHiStage2_6[1] : core_sPlusStage2_6[2]) ^ _zz_I3_121);
    _zz_A_61[3] = ((_zz_A_60 ? core_sMinusHiStage2_6[2] : core_sPlusStage2_6[3]) ^ _zz_I3_121);
    _zz_A_61[4] = ((_zz_A_60 ? core_sMinusHiStage2_6[3] : core_sPlusStage2_6[4]) ^ _zz_I3_121);
    _zz_A_61[5] = ((_zz_A_60 ? core_sMinusHiStage2_6[4] : core_sPlusStage2_6[5]) ^ _zz_I3_121);
    _zz_A_61[6] = ((_zz_A_60 ? core_sMinusHiStage2_6[5] : core_sPlusStage2_6[6]) ^ _zz_I3_121);
    _zz_A_61[7] = ((_zz_A_60 ? core_sMinusHiStage2_6[6] : core_sPlusStage2_6[7]) ^ _zz_I3_121);
    _zz_A_61[8] = ((_zz_A_60 ? core_sMinusHiStage2_6[7] : core_sPlusStage2_6[8]) ^ _zz_I3_121);
    _zz_A_61[9] = ((_zz_A_60 ? core_sMinusHiStage2_6[8] : core_sPlusStage2_6[9]) ^ _zz_I3_121);
    _zz_A_61[10] = ((_zz_A_60 ? core_sMinusHiStage2_6[9] : core_sPlusStage2_6[10]) ^ _zz_I3_121);
    _zz_A_61[11] = ((_zz_A_60 ? core_sMinusHiStage2_6[10] : core_sPlusStage2_6[11]) ^ _zz_I3_121);
    _zz_A_61[12] = ((_zz_A_60 ? core_sMinusHiStage2_6[11] : core_sPlusStage2_6[12]) ^ _zz_I3_121);
    _zz_A_61[13] = ((_zz_A_60 ? core_sMinusHiStage2_6[12] : core_sPlusStage2_6[13]) ^ _zz_I3_121);
    _zz_A_61[14] = ((_zz_A_60 ? core_sMinusHiStage2_6[13] : core_sPlusStage2_6[14]) ^ _zz_I3_121);
    _zz_A_61[15] = ((_zz_A_60 ? core_sMinusHiStage2_6[14] : core_sPlusStage2_6[15]) ^ _zz_I3_121);
    _zz_A_61[16] = ((_zz_A_60 ? core_sMinusHiStage2_6[15] : core_sPlusStage2_6[16]) ^ _zz_I3_121);
  end

  assign _zz_I3_122 = core_pairCodeStage2_7_6[0];
  assign _zz_I4_122 = core_pairCodeStage2_7_6[1];
  assign _zz_C_150 = (_zz_I3_122 ^ _zz_I4_122);
  assign lut62_122_I0 = core_sPlusStage2_7[0];
  assign lut62_122_I1 = core_sPlusStage2_7[1];
  assign lut62_122_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_151[0] = lut62_122_O5;
    _zz_C_151[1] = lut62_122_O6;
    _zz_C_151[2] = ((_zz_C_150 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_122);
    _zz_C_151[3] = ((_zz_C_150 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_122);
    _zz_C_151[4] = ((_zz_C_150 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_122);
    _zz_C_151[5] = ((_zz_C_150 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_122);
    _zz_C_151[6] = ((_zz_C_150 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_122);
    _zz_C_151[7] = ((_zz_C_150 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_122);
    _zz_C_151[8] = ((_zz_C_150 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_122);
    _zz_C_151[9] = ((_zz_C_150 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_122);
    _zz_C_151[10] = ((_zz_C_150 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_122);
    _zz_C_151[11] = ((_zz_C_150 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_122);
    _zz_C_151[12] = ((_zz_C_150 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_122);
    _zz_C_151[13] = ((_zz_C_150 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_122);
    _zz_C_151[14] = ((_zz_C_150 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_122);
    _zz_C_151[15] = ((_zz_C_150 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_122);
    _zz_C_151[16] = ((_zz_C_150 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_122);
  end

  assign _zz_I3_123 = core_pairCodeStage2_7_7[0];
  assign _zz_I4_123 = core_pairCodeStage2_7_7[1];
  assign _zz_C_152 = (_zz_I3_123 ^ _zz_I4_123);
  assign lut62_123_I0 = core_sPlusStage2_7[0];
  assign lut62_123_I1 = core_sPlusStage2_7[1];
  assign lut62_123_I2 = core_sMinusHiStage2_7[0];
  always @(*) begin
    _zz_C_153[0] = lut62_123_O5;
    _zz_C_153[1] = lut62_123_O6;
    _zz_C_153[2] = ((_zz_C_152 ? core_sMinusHiStage2_7[1] : core_sPlusStage2_7[2]) ^ _zz_I3_123);
    _zz_C_153[3] = ((_zz_C_152 ? core_sMinusHiStage2_7[2] : core_sPlusStage2_7[3]) ^ _zz_I3_123);
    _zz_C_153[4] = ((_zz_C_152 ? core_sMinusHiStage2_7[3] : core_sPlusStage2_7[4]) ^ _zz_I3_123);
    _zz_C_153[5] = ((_zz_C_152 ? core_sMinusHiStage2_7[4] : core_sPlusStage2_7[5]) ^ _zz_I3_123);
    _zz_C_153[6] = ((_zz_C_152 ? core_sMinusHiStage2_7[5] : core_sPlusStage2_7[6]) ^ _zz_I3_123);
    _zz_C_153[7] = ((_zz_C_152 ? core_sMinusHiStage2_7[6] : core_sPlusStage2_7[7]) ^ _zz_I3_123);
    _zz_C_153[8] = ((_zz_C_152 ? core_sMinusHiStage2_7[7] : core_sPlusStage2_7[8]) ^ _zz_I3_123);
    _zz_C_153[9] = ((_zz_C_152 ? core_sMinusHiStage2_7[8] : core_sPlusStage2_7[9]) ^ _zz_I3_123);
    _zz_C_153[10] = ((_zz_C_152 ? core_sMinusHiStage2_7[9] : core_sPlusStage2_7[10]) ^ _zz_I3_123);
    _zz_C_153[11] = ((_zz_C_152 ? core_sMinusHiStage2_7[10] : core_sPlusStage2_7[11]) ^ _zz_I3_123);
    _zz_C_153[12] = ((_zz_C_152 ? core_sMinusHiStage2_7[11] : core_sPlusStage2_7[12]) ^ _zz_I3_123);
    _zz_C_153[13] = ((_zz_C_152 ? core_sMinusHiStage2_7[12] : core_sPlusStage2_7[13]) ^ _zz_I3_123);
    _zz_C_153[14] = ((_zz_C_152 ? core_sMinusHiStage2_7[13] : core_sPlusStage2_7[14]) ^ _zz_I3_123);
    _zz_C_153[15] = ((_zz_C_152 ? core_sMinusHiStage2_7[14] : core_sPlusStage2_7[15]) ^ _zz_I3_123);
    _zz_C_153[16] = ((_zz_C_152 ? core_sMinusHiStage2_7[15] : core_sPlusStage2_7[16]) ^ _zz_I3_123);
  end

  assign dsp58Simd_15_B = _zz_B_124;
  assign dsp58Simd_15_A = {10'h0,_zz_A_124};
  assign dsp58Simd_15_C = {{10'h0,_zz_C_280},_zz_C_282};
  assign _zz_I3_124 = core_pairCodeStage2_14_6_regNextWhen[0];
  assign _zz_I4_124 = core_pairCodeStage2_14_6_regNextWhen[1];
  assign _zz_B_62 = (_zz_I3_124 ^ _zz_I4_124);
  assign lut62_124_I0 = core_sPlusDelayed_14[0];
  assign lut62_124_I1 = core_sPlusDelayed_14[1];
  assign lut62_124_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_B_63[0] = lut62_124_O5;
    _zz_B_63[1] = lut62_124_O6;
    _zz_B_63[2] = ((_zz_B_62 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_124);
    _zz_B_63[3] = ((_zz_B_62 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_124);
    _zz_B_63[4] = ((_zz_B_62 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_124);
    _zz_B_63[5] = ((_zz_B_62 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_124);
    _zz_B_63[6] = ((_zz_B_62 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_124);
    _zz_B_63[7] = ((_zz_B_62 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_124);
    _zz_B_63[8] = ((_zz_B_62 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_124);
    _zz_B_63[9] = ((_zz_B_62 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_124);
    _zz_B_63[10] = ((_zz_B_62 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_124);
    _zz_B_63[11] = ((_zz_B_62 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_124);
    _zz_B_63[12] = ((_zz_B_62 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_124);
    _zz_B_63[13] = ((_zz_B_62 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_124);
    _zz_B_63[14] = ((_zz_B_62 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_124);
    _zz_B_63[15] = ((_zz_B_62 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_124);
    _zz_B_63[16] = ((_zz_B_62 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_124);
  end

  assign _zz_I3_125 = core_pairCodeStage2_14_7_regNextWhen[0];
  assign _zz_I4_125 = core_pairCodeStage2_14_7_regNextWhen[1];
  assign _zz_A_62 = (_zz_I3_125 ^ _zz_I4_125);
  assign lut62_125_I0 = core_sPlusDelayed_14[0];
  assign lut62_125_I1 = core_sPlusDelayed_14[1];
  assign lut62_125_I2 = core_sMinusHiDelayed_14[0];
  always @(*) begin
    _zz_A_63[0] = lut62_125_O5;
    _zz_A_63[1] = lut62_125_O6;
    _zz_A_63[2] = ((_zz_A_62 ? core_sMinusHiDelayed_14[1] : core_sPlusDelayed_14[2]) ^ _zz_I3_125);
    _zz_A_63[3] = ((_zz_A_62 ? core_sMinusHiDelayed_14[2] : core_sPlusDelayed_14[3]) ^ _zz_I3_125);
    _zz_A_63[4] = ((_zz_A_62 ? core_sMinusHiDelayed_14[3] : core_sPlusDelayed_14[4]) ^ _zz_I3_125);
    _zz_A_63[5] = ((_zz_A_62 ? core_sMinusHiDelayed_14[4] : core_sPlusDelayed_14[5]) ^ _zz_I3_125);
    _zz_A_63[6] = ((_zz_A_62 ? core_sMinusHiDelayed_14[5] : core_sPlusDelayed_14[6]) ^ _zz_I3_125);
    _zz_A_63[7] = ((_zz_A_62 ? core_sMinusHiDelayed_14[6] : core_sPlusDelayed_14[7]) ^ _zz_I3_125);
    _zz_A_63[8] = ((_zz_A_62 ? core_sMinusHiDelayed_14[7] : core_sPlusDelayed_14[8]) ^ _zz_I3_125);
    _zz_A_63[9] = ((_zz_A_62 ? core_sMinusHiDelayed_14[8] : core_sPlusDelayed_14[9]) ^ _zz_I3_125);
    _zz_A_63[10] = ((_zz_A_62 ? core_sMinusHiDelayed_14[9] : core_sPlusDelayed_14[10]) ^ _zz_I3_125);
    _zz_A_63[11] = ((_zz_A_62 ? core_sMinusHiDelayed_14[10] : core_sPlusDelayed_14[11]) ^ _zz_I3_125);
    _zz_A_63[12] = ((_zz_A_62 ? core_sMinusHiDelayed_14[11] : core_sPlusDelayed_14[12]) ^ _zz_I3_125);
    _zz_A_63[13] = ((_zz_A_62 ? core_sMinusHiDelayed_14[12] : core_sPlusDelayed_14[13]) ^ _zz_I3_125);
    _zz_A_63[14] = ((_zz_A_62 ? core_sMinusHiDelayed_14[13] : core_sPlusDelayed_14[14]) ^ _zz_I3_125);
    _zz_A_63[15] = ((_zz_A_62 ? core_sMinusHiDelayed_14[14] : core_sPlusDelayed_14[15]) ^ _zz_I3_125);
    _zz_A_63[16] = ((_zz_A_62 ? core_sMinusHiDelayed_14[15] : core_sPlusDelayed_14[16]) ^ _zz_I3_125);
  end

  assign _zz_I3_126 = core_pairCodeStage2_15_6_regNextWhen[0];
  assign _zz_I4_126 = core_pairCodeStage2_15_6_regNextWhen[1];
  assign _zz_C_155 = (_zz_I3_126 ^ _zz_I4_126);
  assign lut62_126_I0 = core_sPlusDelayed_15[0];
  assign lut62_126_I1 = core_sPlusDelayed_15[1];
  assign lut62_126_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_156[0] = lut62_126_O5;
    _zz_C_156[1] = lut62_126_O6;
    _zz_C_156[2] = ((_zz_C_155 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_126);
    _zz_C_156[3] = ((_zz_C_155 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_126);
    _zz_C_156[4] = ((_zz_C_155 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_126);
    _zz_C_156[5] = ((_zz_C_155 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_126);
    _zz_C_156[6] = ((_zz_C_155 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_126);
    _zz_C_156[7] = ((_zz_C_155 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_126);
    _zz_C_156[8] = ((_zz_C_155 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_126);
    _zz_C_156[9] = ((_zz_C_155 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_126);
    _zz_C_156[10] = ((_zz_C_155 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_126);
    _zz_C_156[11] = ((_zz_C_155 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_126);
    _zz_C_156[12] = ((_zz_C_155 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_126);
    _zz_C_156[13] = ((_zz_C_155 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_126);
    _zz_C_156[14] = ((_zz_C_155 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_126);
    _zz_C_156[15] = ((_zz_C_155 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_126);
    _zz_C_156[16] = ((_zz_C_155 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_126);
  end

  assign _zz_I3_127 = core_pairCodeStage2_15_7_regNextWhen[0];
  assign _zz_I4_127 = core_pairCodeStage2_15_7_regNextWhen[1];
  assign _zz_C_157 = (_zz_I3_127 ^ _zz_I4_127);
  assign lut62_127_I0 = core_sPlusDelayed_15[0];
  assign lut62_127_I1 = core_sPlusDelayed_15[1];
  assign lut62_127_I2 = core_sMinusHiDelayed_15[0];
  always @(*) begin
    _zz_C_158[0] = lut62_127_O5;
    _zz_C_158[1] = lut62_127_O6;
    _zz_C_158[2] = ((_zz_C_157 ? core_sMinusHiDelayed_15[1] : core_sPlusDelayed_15[2]) ^ _zz_I3_127);
    _zz_C_158[3] = ((_zz_C_157 ? core_sMinusHiDelayed_15[2] : core_sPlusDelayed_15[3]) ^ _zz_I3_127);
    _zz_C_158[4] = ((_zz_C_157 ? core_sMinusHiDelayed_15[3] : core_sPlusDelayed_15[4]) ^ _zz_I3_127);
    _zz_C_158[5] = ((_zz_C_157 ? core_sMinusHiDelayed_15[4] : core_sPlusDelayed_15[5]) ^ _zz_I3_127);
    _zz_C_158[6] = ((_zz_C_157 ? core_sMinusHiDelayed_15[5] : core_sPlusDelayed_15[6]) ^ _zz_I3_127);
    _zz_C_158[7] = ((_zz_C_157 ? core_sMinusHiDelayed_15[6] : core_sPlusDelayed_15[7]) ^ _zz_I3_127);
    _zz_C_158[8] = ((_zz_C_157 ? core_sMinusHiDelayed_15[7] : core_sPlusDelayed_15[8]) ^ _zz_I3_127);
    _zz_C_158[9] = ((_zz_C_157 ? core_sMinusHiDelayed_15[8] : core_sPlusDelayed_15[9]) ^ _zz_I3_127);
    _zz_C_158[10] = ((_zz_C_157 ? core_sMinusHiDelayed_15[9] : core_sPlusDelayed_15[10]) ^ _zz_I3_127);
    _zz_C_158[11] = ((_zz_C_157 ? core_sMinusHiDelayed_15[10] : core_sPlusDelayed_15[11]) ^ _zz_I3_127);
    _zz_C_158[12] = ((_zz_C_157 ? core_sMinusHiDelayed_15[11] : core_sPlusDelayed_15[12]) ^ _zz_I3_127);
    _zz_C_158[13] = ((_zz_C_157 ? core_sMinusHiDelayed_15[12] : core_sPlusDelayed_15[13]) ^ _zz_I3_127);
    _zz_C_158[14] = ((_zz_C_157 ? core_sMinusHiDelayed_15[13] : core_sPlusDelayed_15[14]) ^ _zz_I3_127);
    _zz_C_158[15] = ((_zz_C_157 ? core_sMinusHiDelayed_15[14] : core_sPlusDelayed_15[15]) ^ _zz_I3_127);
    _zz_C_158[16] = ((_zz_C_157 ? core_sMinusHiDelayed_15[15] : core_sPlusDelayed_15[16]) ^ _zz_I3_127);
  end

  assign core_dsps_3_3_B = _zz_B_126;
  assign core_dsps_3_3_A = {10'h0,_zz_A_126};
  assign core_dsps_3_3_C = {{10'h0,_zz_C_284},_zz_C_286};
  assign when_W1A16BinaryG256_l249 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_1 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_1 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_1 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_1 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_2 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_2 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_2 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_2 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_3 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_3 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_3 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_3 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_4 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_4 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_4 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_4 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_5 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_5 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_5 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_5 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_6 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_6 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_6 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_6 = (ce && core_emitOut);
  assign when_W1A16BinaryG256_l249_7 = (ce && core_validD_4);
  assign when_W1A16BinaryG256_l253_7 = (ce && core_validD_5);
  assign when_W1A16BinaryG256_l257_7 = (ce && core_validD_6);
  assign when_W1A16BinaryG256_l260_7 = (ce && core_emitOut);
  assign out_valid = core_outValidReg;
  assign out_data = {{{{{{{core_outData_7,core_outData_6},core_outData_5},core_outData_4},core_outData_3},core_outData_2},core_outData_1},core_outData_0};
  always @(posedge clk) begin
    if(rst) begin
      core_step <= 3'b000;
      core_preAct <= 512'h0;
      core_preW <= 256'h0;
      core_wHi <= 256'h0;
      core_preValid <= 1'b0;
      core_preFirst <= 1'b0;
      core_preLast <= 1'b0;
      core_validD_1 <= 1'b0;
      core_validD_2 <= 1'b0;
      core_validD_3 <= 1'b0;
      core_validD_4 <= 1'b0;
      core_validD_5 <= 1'b0;
      core_validD_6 <= 1'b0;
      core_firstD_1 <= 1'b0;
      core_firstD_2 <= 1'b0;
      core_firstD_3 <= 1'b0;
      core_firstD_4 <= 1'b0;
      core_firstD_5 <= 1'b0;
      core_firstD_6 <= 1'b0;
      core_lastD_1 <= 1'b0;
      core_lastD_2 <= 1'b0;
      core_lastD_3 <= 1'b0;
      core_lastD_4 <= 1'b0;
      core_lastD_5 <= 1'b0;
      core_lastD_6 <= 1'b0;
      _zz_core_negDone_0_1 <= 7'h0;
      core_negDone_0 <= 8'h0;
      _zz_core_negDone_1_1 <= 7'h0;
      core_negDone_1 <= 8'h0;
      _zz_core_negDone_2_1 <= 7'h0;
      core_negDone_2 <= 8'h0;
      _zz_core_negDone_3_1 <= 7'h0;
      core_negDone_3 <= 8'h0;
      _zz_core_negDone_4_1 <= 7'h0;
      core_negDone_4 <= 8'h0;
      _zz_core_negDone_5_1 <= 7'h0;
      core_negDone_5 <= 8'h0;
      _zz_core_negDone_6_1 <= 7'h0;
      core_negDone_6 <= 8'h0;
      _zz_core_negDone_7_1 <= 7'h0;
      core_negDone_7 <= 8'h0;
      _zz_C_4 <= 34'h0;
      _zz_C_9 <= 34'h0;
      _zz_C_14 <= 34'h0;
      _zz_C_19 <= 34'h0;
      _zz_C_24 <= 34'h0;
      _zz_C_29 <= 34'h0;
      _zz_C_34 <= 34'h0;
      _zz_C_39 <= 34'h0;
      _zz_C_44 <= 34'h0;
      _zz_C_49 <= 34'h0;
      _zz_C_54 <= 34'h0;
      _zz_C_59 <= 34'h0;
      _zz_C_64 <= 34'h0;
      _zz_C_69 <= 34'h0;
      _zz_C_74 <= 34'h0;
      _zz_C_79 <= 34'h0;
      _zz_C_84 <= 34'h0;
      _zz_C_89 <= 34'h0;
      _zz_C_94 <= 34'h0;
      _zz_C_99 <= 34'h0;
      _zz_C_104 <= 34'h0;
      _zz_C_109 <= 34'h0;
      _zz_C_114 <= 34'h0;
      _zz_C_119 <= 34'h0;
      _zz_C_124 <= 34'h0;
      _zz_C_129 <= 34'h0;
      _zz_C_134 <= 34'h0;
      _zz_C_139 <= 34'h0;
      _zz_C_144 <= 34'h0;
      _zz_C_149 <= 34'h0;
      _zz_C_154 <= 34'h0;
      _zz_C_159 <= 34'h0;
      core_emitOut <= 1'b0;
      core_outValidReg <= 1'b0;
      _zz_core_outData_0 <= 21'h0;
      _zz_core_outData_0_1 <= 21'h0;
      _zz_core_outData_0_2 <= 24'h0;
      _zz_core_outData_0_3 <= 24'h0;
      core_outData_0 <= 24'h0;
      _zz_core_outData_1 <= 21'h0;
      _zz_core_outData_1_1 <= 21'h0;
      _zz_core_outData_1_2 <= 24'h0;
      _zz_core_outData_1_3 <= 24'h0;
      core_outData_1 <= 24'h0;
      _zz_core_outData_2 <= 21'h0;
      _zz_core_outData_2_1 <= 21'h0;
      _zz_core_outData_2_2 <= 24'h0;
      _zz_core_outData_2_3 <= 24'h0;
      core_outData_2 <= 24'h0;
      _zz_core_outData_3 <= 21'h0;
      _zz_core_outData_3_1 <= 21'h0;
      _zz_core_outData_3_2 <= 24'h0;
      _zz_core_outData_3_3 <= 24'h0;
      core_outData_3 <= 24'h0;
      _zz_core_outData_4 <= 21'h0;
      _zz_core_outData_4_1 <= 21'h0;
      _zz_core_outData_4_2 <= 24'h0;
      _zz_core_outData_4_3 <= 24'h0;
      core_outData_4 <= 24'h0;
      _zz_core_outData_5 <= 21'h0;
      _zz_core_outData_5_1 <= 21'h0;
      _zz_core_outData_5_2 <= 24'h0;
      _zz_core_outData_5_3 <= 24'h0;
      core_outData_5 <= 24'h0;
      _zz_core_outData_6 <= 21'h0;
      _zz_core_outData_6_1 <= 21'h0;
      _zz_core_outData_6_2 <= 24'h0;
      _zz_core_outData_6_3 <= 24'h0;
      core_outData_6 <= 24'h0;
      _zz_core_outData_7 <= 21'h0;
      _zz_core_outData_7_1 <= 21'h0;
      _zz_core_outData_7_2 <= 24'h0;
      _zz_core_outData_7_3 <= 24'h0;
      core_outData_7 <= 24'h0;
    end else begin
      if(core_take) begin
        core_step <= (core_step + 3'b001);
        core_preAct <= in_act;
        core_preW <= (core_needWeight ? in_weight[255 : 0] : core_wHi);
        if(core_needWeight) begin
          core_wHi <= in_weight[511 : 256];
        end
      end
      if(ce) begin
        core_preValid <= core_stepReady;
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
        core_validD_6 <= core_validD_5;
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
        core_firstD_5 <= core_firstD_4;
      end
      if(ce) begin
        core_firstD_6 <= core_firstD_5;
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
        core_lastD_6 <= core_lastD_5;
      end
      if(when_W1A16BinaryG256_l157) begin
        if(when_W1A16BinaryG256_l158) begin
          _zz_core_negDone_0_1 <= _zz_core_negDone_0_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_0 <= _zz_core_negDone_0_2;
        end
      end
      if(when_W1A16BinaryG256_l157_1) begin
        if(when_W1A16BinaryG256_l158_1) begin
          _zz_core_negDone_1_1 <= _zz_core_negDone_1_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_1 <= _zz_core_negDone_1_2;
        end
      end
      if(when_W1A16BinaryG256_l157_2) begin
        if(when_W1A16BinaryG256_l158_2) begin
          _zz_core_negDone_2_1 <= _zz_core_negDone_2_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_2 <= _zz_core_negDone_2_2;
        end
      end
      if(when_W1A16BinaryG256_l157_3) begin
        if(when_W1A16BinaryG256_l158_3) begin
          _zz_core_negDone_3_1 <= _zz_core_negDone_3_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_3 <= _zz_core_negDone_3_2;
        end
      end
      if(when_W1A16BinaryG256_l157_4) begin
        if(when_W1A16BinaryG256_l158_4) begin
          _zz_core_negDone_4_1 <= _zz_core_negDone_4_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_4 <= _zz_core_negDone_4_2;
        end
      end
      if(when_W1A16BinaryG256_l157_5) begin
        if(when_W1A16BinaryG256_l158_5) begin
          _zz_core_negDone_5_1 <= _zz_core_negDone_5_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_5 <= _zz_core_negDone_5_2;
        end
      end
      if(when_W1A16BinaryG256_l157_6) begin
        if(when_W1A16BinaryG256_l158_6) begin
          _zz_core_negDone_6_1 <= _zz_core_negDone_6_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_6 <= _zz_core_negDone_6_2;
        end
      end
      if(when_W1A16BinaryG256_l157_7) begin
        if(when_W1A16BinaryG256_l158_7) begin
          _zz_core_negDone_7_1 <= _zz_core_negDone_7_2[6:0];
        end
        if(core_lastD_1) begin
          core_negDone_7 <= _zz_core_negDone_7_2;
        end
      end
      if(ce) begin
        _zz_C_4 <= {_zz_C_3,_zz_C_1};
      end
      if(ce) begin
        _zz_C_9 <= {_zz_C_8,_zz_C_6};
      end
      if(ce) begin
        _zz_C_14 <= {_zz_C_13,_zz_C_11};
      end
      if(ce) begin
        _zz_C_19 <= {_zz_C_18,_zz_C_16};
      end
      if(ce) begin
        _zz_C_24 <= {_zz_C_23,_zz_C_21};
      end
      if(ce) begin
        _zz_C_29 <= {_zz_C_28,_zz_C_26};
      end
      if(ce) begin
        _zz_C_34 <= {_zz_C_33,_zz_C_31};
      end
      if(ce) begin
        _zz_C_39 <= {_zz_C_38,_zz_C_36};
      end
      if(ce) begin
        _zz_C_44 <= {_zz_C_43,_zz_C_41};
      end
      if(ce) begin
        _zz_C_49 <= {_zz_C_48,_zz_C_46};
      end
      if(ce) begin
        _zz_C_54 <= {_zz_C_53,_zz_C_51};
      end
      if(ce) begin
        _zz_C_59 <= {_zz_C_58,_zz_C_56};
      end
      if(ce) begin
        _zz_C_64 <= {_zz_C_63,_zz_C_61};
      end
      if(ce) begin
        _zz_C_69 <= {_zz_C_68,_zz_C_66};
      end
      if(ce) begin
        _zz_C_74 <= {_zz_C_73,_zz_C_71};
      end
      if(ce) begin
        _zz_C_79 <= {_zz_C_78,_zz_C_76};
      end
      if(ce) begin
        _zz_C_84 <= {_zz_C_83,_zz_C_81};
      end
      if(ce) begin
        _zz_C_89 <= {_zz_C_88,_zz_C_86};
      end
      if(ce) begin
        _zz_C_94 <= {_zz_C_93,_zz_C_91};
      end
      if(ce) begin
        _zz_C_99 <= {_zz_C_98,_zz_C_96};
      end
      if(ce) begin
        _zz_C_104 <= {_zz_C_103,_zz_C_101};
      end
      if(ce) begin
        _zz_C_109 <= {_zz_C_108,_zz_C_106};
      end
      if(ce) begin
        _zz_C_114 <= {_zz_C_113,_zz_C_111};
      end
      if(ce) begin
        _zz_C_119 <= {_zz_C_118,_zz_C_116};
      end
      if(ce) begin
        _zz_C_124 <= {_zz_C_123,_zz_C_121};
      end
      if(ce) begin
        _zz_C_129 <= {_zz_C_128,_zz_C_126};
      end
      if(ce) begin
        _zz_C_134 <= {_zz_C_133,_zz_C_131};
      end
      if(ce) begin
        _zz_C_139 <= {_zz_C_138,_zz_C_136};
      end
      if(ce) begin
        _zz_C_144 <= {_zz_C_143,_zz_C_141};
      end
      if(ce) begin
        _zz_C_149 <= {_zz_C_148,_zz_C_146};
      end
      if(ce) begin
        _zz_C_154 <= {_zz_C_153,_zz_C_151};
      end
      if(ce) begin
        _zz_C_159 <= {_zz_C_158,_zz_C_156};
      end
      if(ce) begin
        core_emitOut <= (core_validD_6 && core_lastD_6);
      end
      if(ce) begin
        core_outValidReg <= core_emitOut;
      end
      if(when_W1A16BinaryG256_l249) begin
        _zz_core_outData_0 <= ($signed(_zz__zz_core_outData_0) + $signed(_zz__zz_core_outData_0_2));
        _zz_core_outData_0_1 <= ($signed(_zz__zz_core_outData_0_1_1) + $signed(_zz__zz_core_outData_0_1_6));
      end
      if(when_W1A16BinaryG256_l253) begin
        _zz_core_outData_0_2 <= ($signed(_zz__zz_core_outData_0_2_1) + $signed(_zz__zz_core_outData_0_2_2));
      end
      if(when_W1A16BinaryG256_l257) begin
        _zz_core_outData_0_3 <= (core_firstD_6 ? _zz_core_outData_0_2 : _zz__zz_core_outData_0_3_1);
      end
      if(when_W1A16BinaryG256_l260) begin
        core_outData_0 <= _zz_core_outData_0_3;
      end
      if(when_W1A16BinaryG256_l249_1) begin
        _zz_core_outData_1 <= ($signed(_zz__zz_core_outData_1) + $signed(_zz__zz_core_outData_1_2));
        _zz_core_outData_1_1 <= ($signed(_zz__zz_core_outData_1_1_1) + $signed(_zz__zz_core_outData_1_1_6));
      end
      if(when_W1A16BinaryG256_l253_1) begin
        _zz_core_outData_1_2 <= ($signed(_zz__zz_core_outData_1_2_1) + $signed(_zz__zz_core_outData_1_2_2));
      end
      if(when_W1A16BinaryG256_l257_1) begin
        _zz_core_outData_1_3 <= (core_firstD_6 ? _zz_core_outData_1_2 : _zz__zz_core_outData_1_3_1);
      end
      if(when_W1A16BinaryG256_l260_1) begin
        core_outData_1 <= _zz_core_outData_1_3;
      end
      if(when_W1A16BinaryG256_l249_2) begin
        _zz_core_outData_2 <= ($signed(_zz__zz_core_outData_2) + $signed(_zz__zz_core_outData_2_2));
        _zz_core_outData_2_1 <= ($signed(_zz__zz_core_outData_2_1_1) + $signed(_zz__zz_core_outData_2_1_6));
      end
      if(when_W1A16BinaryG256_l253_2) begin
        _zz_core_outData_2_2 <= ($signed(_zz__zz_core_outData_2_2_1) + $signed(_zz__zz_core_outData_2_2_2));
      end
      if(when_W1A16BinaryG256_l257_2) begin
        _zz_core_outData_2_3 <= (core_firstD_6 ? _zz_core_outData_2_2 : _zz__zz_core_outData_2_3_1);
      end
      if(when_W1A16BinaryG256_l260_2) begin
        core_outData_2 <= _zz_core_outData_2_3;
      end
      if(when_W1A16BinaryG256_l249_3) begin
        _zz_core_outData_3 <= ($signed(_zz__zz_core_outData_3) + $signed(_zz__zz_core_outData_3_2));
        _zz_core_outData_3_1 <= ($signed(_zz__zz_core_outData_3_1_1) + $signed(_zz__zz_core_outData_3_1_6));
      end
      if(when_W1A16BinaryG256_l253_3) begin
        _zz_core_outData_3_2 <= ($signed(_zz__zz_core_outData_3_2_1) + $signed(_zz__zz_core_outData_3_2_2));
      end
      if(when_W1A16BinaryG256_l257_3) begin
        _zz_core_outData_3_3 <= (core_firstD_6 ? _zz_core_outData_3_2 : _zz__zz_core_outData_3_3_1);
      end
      if(when_W1A16BinaryG256_l260_3) begin
        core_outData_3 <= _zz_core_outData_3_3;
      end
      if(when_W1A16BinaryG256_l249_4) begin
        _zz_core_outData_4 <= ($signed(_zz__zz_core_outData_4) + $signed(_zz__zz_core_outData_4_2));
        _zz_core_outData_4_1 <= ($signed(_zz__zz_core_outData_4_1_1) + $signed(_zz__zz_core_outData_4_1_6));
      end
      if(when_W1A16BinaryG256_l253_4) begin
        _zz_core_outData_4_2 <= ($signed(_zz__zz_core_outData_4_2_1) + $signed(_zz__zz_core_outData_4_2_2));
      end
      if(when_W1A16BinaryG256_l257_4) begin
        _zz_core_outData_4_3 <= (core_firstD_6 ? _zz_core_outData_4_2 : _zz__zz_core_outData_4_3_1);
      end
      if(when_W1A16BinaryG256_l260_4) begin
        core_outData_4 <= _zz_core_outData_4_3;
      end
      if(when_W1A16BinaryG256_l249_5) begin
        _zz_core_outData_5 <= ($signed(_zz__zz_core_outData_5) + $signed(_zz__zz_core_outData_5_2));
        _zz_core_outData_5_1 <= ($signed(_zz__zz_core_outData_5_1_1) + $signed(_zz__zz_core_outData_5_1_6));
      end
      if(when_W1A16BinaryG256_l253_5) begin
        _zz_core_outData_5_2 <= ($signed(_zz__zz_core_outData_5_2_1) + $signed(_zz__zz_core_outData_5_2_2));
      end
      if(when_W1A16BinaryG256_l257_5) begin
        _zz_core_outData_5_3 <= (core_firstD_6 ? _zz_core_outData_5_2 : _zz__zz_core_outData_5_3_1);
      end
      if(when_W1A16BinaryG256_l260_5) begin
        core_outData_5 <= _zz_core_outData_5_3;
      end
      if(when_W1A16BinaryG256_l249_6) begin
        _zz_core_outData_6 <= ($signed(_zz__zz_core_outData_6) + $signed(_zz__zz_core_outData_6_2));
        _zz_core_outData_6_1 <= ($signed(_zz__zz_core_outData_6_1_1) + $signed(_zz__zz_core_outData_6_1_6));
      end
      if(when_W1A16BinaryG256_l253_6) begin
        _zz_core_outData_6_2 <= ($signed(_zz__zz_core_outData_6_2_1) + $signed(_zz__zz_core_outData_6_2_2));
      end
      if(when_W1A16BinaryG256_l257_6) begin
        _zz_core_outData_6_3 <= (core_firstD_6 ? _zz_core_outData_6_2 : _zz__zz_core_outData_6_3_1);
      end
      if(when_W1A16BinaryG256_l260_6) begin
        core_outData_6 <= _zz_core_outData_6_3;
      end
      if(when_W1A16BinaryG256_l249_7) begin
        _zz_core_outData_7 <= ($signed(_zz__zz_core_outData_7) + $signed(_zz__zz_core_outData_7_2));
        _zz_core_outData_7_1 <= ($signed(_zz__zz_core_outData_7_1_1) + $signed(_zz__zz_core_outData_7_1_6));
      end
      if(when_W1A16BinaryG256_l253_7) begin
        _zz_core_outData_7_2 <= ($signed(_zz__zz_core_outData_7_2_1) + $signed(_zz__zz_core_outData_7_2_2));
      end
      if(when_W1A16BinaryG256_l257_7) begin
        _zz_core_outData_7_3 <= (core_firstD_6 ? _zz_core_outData_7_2 : _zz__zz_core_outData_7_3_1);
      end
      if(when_W1A16BinaryG256_l260_7) begin
        core_outData_7 <= _zz_core_outData_7_3;
      end
    end
  end

  always @(posedge clk) begin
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
      core_sMinusHiStage2_0 <= _zz_core_sMinusHiStage2_0_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_1 <= _zz_core_sMinusHiStage2_1_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_2 <= _zz_core_sMinusHiStage2_2_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_3 <= _zz_core_sMinusHiStage2_3_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_4 <= _zz_core_sMinusHiStage2_4_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_5 <= _zz_core_sMinusHiStage2_5_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_6 <= _zz_core_sMinusHiStage2_6_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_7 <= _zz_core_sMinusHiStage2_7_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_8 <= _zz_core_sMinusHiStage2_8_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_9 <= _zz_core_sMinusHiStage2_9_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_10 <= _zz_core_sMinusHiStage2_10_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_11 <= _zz_core_sMinusHiStage2_11_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_12 <= _zz_core_sMinusHiStage2_12_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_13 <= _zz_core_sMinusHiStage2_13_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_14 <= _zz_core_sMinusHiStage2_14_1[16 : 1];
    end
    if(ce) begin
      core_sMinusHiStage2_15 <= _zz_core_sMinusHiStage2_15_1[16 : 1];
    end
    if(ce) begin
      core_pairCodeStage2_0_0 <= {core_preW[8],core_preW[0]};
    end
    if(ce) begin
      core_pairCodeStage2_0_1 <= {core_preW[9],core_preW[1]};
    end
    if(ce) begin
      core_pairCodeStage2_0_2 <= {core_preW[10],core_preW[2]};
    end
    if(ce) begin
      core_pairCodeStage2_0_3 <= {core_preW[11],core_preW[3]};
    end
    if(ce) begin
      core_pairCodeStage2_0_4 <= {core_preW[12],core_preW[4]};
    end
    if(ce) begin
      core_pairCodeStage2_0_5 <= {core_preW[13],core_preW[5]};
    end
    if(ce) begin
      core_pairCodeStage2_0_6 <= {core_preW[14],core_preW[6]};
    end
    if(ce) begin
      core_pairCodeStage2_0_7 <= {core_preW[15],core_preW[7]};
    end
    if(ce) begin
      core_pairCodeStage2_1_0 <= {core_preW[24],core_preW[16]};
    end
    if(ce) begin
      core_pairCodeStage2_1_1 <= {core_preW[25],core_preW[17]};
    end
    if(ce) begin
      core_pairCodeStage2_1_2 <= {core_preW[26],core_preW[18]};
    end
    if(ce) begin
      core_pairCodeStage2_1_3 <= {core_preW[27],core_preW[19]};
    end
    if(ce) begin
      core_pairCodeStage2_1_4 <= {core_preW[28],core_preW[20]};
    end
    if(ce) begin
      core_pairCodeStage2_1_5 <= {core_preW[29],core_preW[21]};
    end
    if(ce) begin
      core_pairCodeStage2_1_6 <= {core_preW[30],core_preW[22]};
    end
    if(ce) begin
      core_pairCodeStage2_1_7 <= {core_preW[31],core_preW[23]};
    end
    if(ce) begin
      core_pairCodeStage2_2_0 <= {core_preW[40],core_preW[32]};
    end
    if(ce) begin
      core_pairCodeStage2_2_1 <= {core_preW[41],core_preW[33]};
    end
    if(ce) begin
      core_pairCodeStage2_2_2 <= {core_preW[42],core_preW[34]};
    end
    if(ce) begin
      core_pairCodeStage2_2_3 <= {core_preW[43],core_preW[35]};
    end
    if(ce) begin
      core_pairCodeStage2_2_4 <= {core_preW[44],core_preW[36]};
    end
    if(ce) begin
      core_pairCodeStage2_2_5 <= {core_preW[45],core_preW[37]};
    end
    if(ce) begin
      core_pairCodeStage2_2_6 <= {core_preW[46],core_preW[38]};
    end
    if(ce) begin
      core_pairCodeStage2_2_7 <= {core_preW[47],core_preW[39]};
    end
    if(ce) begin
      core_pairCodeStage2_3_0 <= {core_preW[56],core_preW[48]};
    end
    if(ce) begin
      core_pairCodeStage2_3_1 <= {core_preW[57],core_preW[49]};
    end
    if(ce) begin
      core_pairCodeStage2_3_2 <= {core_preW[58],core_preW[50]};
    end
    if(ce) begin
      core_pairCodeStage2_3_3 <= {core_preW[59],core_preW[51]};
    end
    if(ce) begin
      core_pairCodeStage2_3_4 <= {core_preW[60],core_preW[52]};
    end
    if(ce) begin
      core_pairCodeStage2_3_5 <= {core_preW[61],core_preW[53]};
    end
    if(ce) begin
      core_pairCodeStage2_3_6 <= {core_preW[62],core_preW[54]};
    end
    if(ce) begin
      core_pairCodeStage2_3_7 <= {core_preW[63],core_preW[55]};
    end
    if(ce) begin
      core_pairCodeStage2_4_0 <= {core_preW[72],core_preW[64]};
    end
    if(ce) begin
      core_pairCodeStage2_4_1 <= {core_preW[73],core_preW[65]};
    end
    if(ce) begin
      core_pairCodeStage2_4_2 <= {core_preW[74],core_preW[66]};
    end
    if(ce) begin
      core_pairCodeStage2_4_3 <= {core_preW[75],core_preW[67]};
    end
    if(ce) begin
      core_pairCodeStage2_4_4 <= {core_preW[76],core_preW[68]};
    end
    if(ce) begin
      core_pairCodeStage2_4_5 <= {core_preW[77],core_preW[69]};
    end
    if(ce) begin
      core_pairCodeStage2_4_6 <= {core_preW[78],core_preW[70]};
    end
    if(ce) begin
      core_pairCodeStage2_4_7 <= {core_preW[79],core_preW[71]};
    end
    if(ce) begin
      core_pairCodeStage2_5_0 <= {core_preW[88],core_preW[80]};
    end
    if(ce) begin
      core_pairCodeStage2_5_1 <= {core_preW[89],core_preW[81]};
    end
    if(ce) begin
      core_pairCodeStage2_5_2 <= {core_preW[90],core_preW[82]};
    end
    if(ce) begin
      core_pairCodeStage2_5_3 <= {core_preW[91],core_preW[83]};
    end
    if(ce) begin
      core_pairCodeStage2_5_4 <= {core_preW[92],core_preW[84]};
    end
    if(ce) begin
      core_pairCodeStage2_5_5 <= {core_preW[93],core_preW[85]};
    end
    if(ce) begin
      core_pairCodeStage2_5_6 <= {core_preW[94],core_preW[86]};
    end
    if(ce) begin
      core_pairCodeStage2_5_7 <= {core_preW[95],core_preW[87]};
    end
    if(ce) begin
      core_pairCodeStage2_6_0 <= {core_preW[104],core_preW[96]};
    end
    if(ce) begin
      core_pairCodeStage2_6_1 <= {core_preW[105],core_preW[97]};
    end
    if(ce) begin
      core_pairCodeStage2_6_2 <= {core_preW[106],core_preW[98]};
    end
    if(ce) begin
      core_pairCodeStage2_6_3 <= {core_preW[107],core_preW[99]};
    end
    if(ce) begin
      core_pairCodeStage2_6_4 <= {core_preW[108],core_preW[100]};
    end
    if(ce) begin
      core_pairCodeStage2_6_5 <= {core_preW[109],core_preW[101]};
    end
    if(ce) begin
      core_pairCodeStage2_6_6 <= {core_preW[110],core_preW[102]};
    end
    if(ce) begin
      core_pairCodeStage2_6_7 <= {core_preW[111],core_preW[103]};
    end
    if(ce) begin
      core_pairCodeStage2_7_0 <= {core_preW[120],core_preW[112]};
    end
    if(ce) begin
      core_pairCodeStage2_7_1 <= {core_preW[121],core_preW[113]};
    end
    if(ce) begin
      core_pairCodeStage2_7_2 <= {core_preW[122],core_preW[114]};
    end
    if(ce) begin
      core_pairCodeStage2_7_3 <= {core_preW[123],core_preW[115]};
    end
    if(ce) begin
      core_pairCodeStage2_7_4 <= {core_preW[124],core_preW[116]};
    end
    if(ce) begin
      core_pairCodeStage2_7_5 <= {core_preW[125],core_preW[117]};
    end
    if(ce) begin
      core_pairCodeStage2_7_6 <= {core_preW[126],core_preW[118]};
    end
    if(ce) begin
      core_pairCodeStage2_7_7 <= {core_preW[127],core_preW[119]};
    end
    if(ce) begin
      core_pairCodeStage2_8_0 <= {core_preW[136],core_preW[128]};
    end
    if(ce) begin
      core_pairCodeStage2_8_1 <= {core_preW[137],core_preW[129]};
    end
    if(ce) begin
      core_pairCodeStage2_8_2 <= {core_preW[138],core_preW[130]};
    end
    if(ce) begin
      core_pairCodeStage2_8_3 <= {core_preW[139],core_preW[131]};
    end
    if(ce) begin
      core_pairCodeStage2_8_4 <= {core_preW[140],core_preW[132]};
    end
    if(ce) begin
      core_pairCodeStage2_8_5 <= {core_preW[141],core_preW[133]};
    end
    if(ce) begin
      core_pairCodeStage2_8_6 <= {core_preW[142],core_preW[134]};
    end
    if(ce) begin
      core_pairCodeStage2_8_7 <= {core_preW[143],core_preW[135]};
    end
    if(ce) begin
      core_pairCodeStage2_9_0 <= {core_preW[152],core_preW[144]};
    end
    if(ce) begin
      core_pairCodeStage2_9_1 <= {core_preW[153],core_preW[145]};
    end
    if(ce) begin
      core_pairCodeStage2_9_2 <= {core_preW[154],core_preW[146]};
    end
    if(ce) begin
      core_pairCodeStage2_9_3 <= {core_preW[155],core_preW[147]};
    end
    if(ce) begin
      core_pairCodeStage2_9_4 <= {core_preW[156],core_preW[148]};
    end
    if(ce) begin
      core_pairCodeStage2_9_5 <= {core_preW[157],core_preW[149]};
    end
    if(ce) begin
      core_pairCodeStage2_9_6 <= {core_preW[158],core_preW[150]};
    end
    if(ce) begin
      core_pairCodeStage2_9_7 <= {core_preW[159],core_preW[151]};
    end
    if(ce) begin
      core_pairCodeStage2_10_0 <= {core_preW[168],core_preW[160]};
    end
    if(ce) begin
      core_pairCodeStage2_10_1 <= {core_preW[169],core_preW[161]};
    end
    if(ce) begin
      core_pairCodeStage2_10_2 <= {core_preW[170],core_preW[162]};
    end
    if(ce) begin
      core_pairCodeStage2_10_3 <= {core_preW[171],core_preW[163]};
    end
    if(ce) begin
      core_pairCodeStage2_10_4 <= {core_preW[172],core_preW[164]};
    end
    if(ce) begin
      core_pairCodeStage2_10_5 <= {core_preW[173],core_preW[165]};
    end
    if(ce) begin
      core_pairCodeStage2_10_6 <= {core_preW[174],core_preW[166]};
    end
    if(ce) begin
      core_pairCodeStage2_10_7 <= {core_preW[175],core_preW[167]};
    end
    if(ce) begin
      core_pairCodeStage2_11_0 <= {core_preW[184],core_preW[176]};
    end
    if(ce) begin
      core_pairCodeStage2_11_1 <= {core_preW[185],core_preW[177]};
    end
    if(ce) begin
      core_pairCodeStage2_11_2 <= {core_preW[186],core_preW[178]};
    end
    if(ce) begin
      core_pairCodeStage2_11_3 <= {core_preW[187],core_preW[179]};
    end
    if(ce) begin
      core_pairCodeStage2_11_4 <= {core_preW[188],core_preW[180]};
    end
    if(ce) begin
      core_pairCodeStage2_11_5 <= {core_preW[189],core_preW[181]};
    end
    if(ce) begin
      core_pairCodeStage2_11_6 <= {core_preW[190],core_preW[182]};
    end
    if(ce) begin
      core_pairCodeStage2_11_7 <= {core_preW[191],core_preW[183]};
    end
    if(ce) begin
      core_pairCodeStage2_12_0 <= {core_preW[200],core_preW[192]};
    end
    if(ce) begin
      core_pairCodeStage2_12_1 <= {core_preW[201],core_preW[193]};
    end
    if(ce) begin
      core_pairCodeStage2_12_2 <= {core_preW[202],core_preW[194]};
    end
    if(ce) begin
      core_pairCodeStage2_12_3 <= {core_preW[203],core_preW[195]};
    end
    if(ce) begin
      core_pairCodeStage2_12_4 <= {core_preW[204],core_preW[196]};
    end
    if(ce) begin
      core_pairCodeStage2_12_5 <= {core_preW[205],core_preW[197]};
    end
    if(ce) begin
      core_pairCodeStage2_12_6 <= {core_preW[206],core_preW[198]};
    end
    if(ce) begin
      core_pairCodeStage2_12_7 <= {core_preW[207],core_preW[199]};
    end
    if(ce) begin
      core_pairCodeStage2_13_0 <= {core_preW[216],core_preW[208]};
    end
    if(ce) begin
      core_pairCodeStage2_13_1 <= {core_preW[217],core_preW[209]};
    end
    if(ce) begin
      core_pairCodeStage2_13_2 <= {core_preW[218],core_preW[210]};
    end
    if(ce) begin
      core_pairCodeStage2_13_3 <= {core_preW[219],core_preW[211]};
    end
    if(ce) begin
      core_pairCodeStage2_13_4 <= {core_preW[220],core_preW[212]};
    end
    if(ce) begin
      core_pairCodeStage2_13_5 <= {core_preW[221],core_preW[213]};
    end
    if(ce) begin
      core_pairCodeStage2_13_6 <= {core_preW[222],core_preW[214]};
    end
    if(ce) begin
      core_pairCodeStage2_13_7 <= {core_preW[223],core_preW[215]};
    end
    if(ce) begin
      core_pairCodeStage2_14_0 <= {core_preW[232],core_preW[224]};
    end
    if(ce) begin
      core_pairCodeStage2_14_1 <= {core_preW[233],core_preW[225]};
    end
    if(ce) begin
      core_pairCodeStage2_14_2 <= {core_preW[234],core_preW[226]};
    end
    if(ce) begin
      core_pairCodeStage2_14_3 <= {core_preW[235],core_preW[227]};
    end
    if(ce) begin
      core_pairCodeStage2_14_4 <= {core_preW[236],core_preW[228]};
    end
    if(ce) begin
      core_pairCodeStage2_14_5 <= {core_preW[237],core_preW[229]};
    end
    if(ce) begin
      core_pairCodeStage2_14_6 <= {core_preW[238],core_preW[230]};
    end
    if(ce) begin
      core_pairCodeStage2_14_7 <= {core_preW[239],core_preW[231]};
    end
    if(ce) begin
      core_pairCodeStage2_15_0 <= {core_preW[248],core_preW[240]};
    end
    if(ce) begin
      core_pairCodeStage2_15_1 <= {core_preW[249],core_preW[241]};
    end
    if(ce) begin
      core_pairCodeStage2_15_2 <= {core_preW[250],core_preW[242]};
    end
    if(ce) begin
      core_pairCodeStage2_15_3 <= {core_preW[251],core_preW[243]};
    end
    if(ce) begin
      core_pairCodeStage2_15_4 <= {core_preW[252],core_preW[244]};
    end
    if(ce) begin
      core_pairCodeStage2_15_5 <= {core_preW[253],core_preW[245]};
    end
    if(ce) begin
      core_pairCodeStage2_15_6 <= {core_preW[254],core_preW[246]};
    end
    if(ce) begin
      core_pairCodeStage2_15_7 <= {core_preW[255],core_preW[247]};
    end
    if(ce) begin
      core_sPlusDelayed_8 <= core_sPlusStage2_8;
    end
    if(ce) begin
      core_sPlusDelayed_9 <= core_sPlusStage2_9;
    end
    if(ce) begin
      core_sPlusDelayed_10 <= core_sPlusStage2_10;
    end
    if(ce) begin
      core_sPlusDelayed_11 <= core_sPlusStage2_11;
    end
    if(ce) begin
      core_sPlusDelayed_12 <= core_sPlusStage2_12;
    end
    if(ce) begin
      core_sPlusDelayed_13 <= core_sPlusStage2_13;
    end
    if(ce) begin
      core_sPlusDelayed_14 <= core_sPlusStage2_14;
    end
    if(ce) begin
      core_sPlusDelayed_15 <= core_sPlusStage2_15;
    end
    if(ce) begin
      core_sMinusHiDelayed_8 <= core_sMinusHiStage2_8;
    end
    if(ce) begin
      core_sMinusHiDelayed_9 <= core_sMinusHiStage2_9;
    end
    if(ce) begin
      core_sMinusHiDelayed_10 <= core_sMinusHiStage2_10;
    end
    if(ce) begin
      core_sMinusHiDelayed_11 <= core_sMinusHiStage2_11;
    end
    if(ce) begin
      core_sMinusHiDelayed_12 <= core_sMinusHiStage2_12;
    end
    if(ce) begin
      core_sMinusHiDelayed_13 <= core_sMinusHiStage2_13;
    end
    if(ce) begin
      core_sMinusHiDelayed_14 <= core_sMinusHiStage2_14;
    end
    if(ce) begin
      core_sMinusHiDelayed_15 <= core_sMinusHiStage2_15;
    end
    if(ce) begin
      _zz_core_negDone_0 <= (_zz__zz_core_negDone_0 + _zz__zz_core_negDone_0_30);
    end
    if(ce) begin
      _zz_core_negDone_1 <= (_zz__zz_core_negDone_1 + _zz__zz_core_negDone_1_30);
    end
    if(ce) begin
      _zz_core_negDone_2 <= (_zz__zz_core_negDone_2 + _zz__zz_core_negDone_2_30);
    end
    if(ce) begin
      _zz_core_negDone_3 <= (_zz__zz_core_negDone_3 + _zz__zz_core_negDone_3_30);
    end
    if(ce) begin
      _zz_core_negDone_4 <= (_zz__zz_core_negDone_4 + _zz__zz_core_negDone_4_30);
    end
    if(ce) begin
      _zz_core_negDone_5 <= (_zz__zz_core_negDone_5 + _zz__zz_core_negDone_5_30);
    end
    if(ce) begin
      _zz_core_negDone_6 <= (_zz__zz_core_negDone_6 + _zz__zz_core_negDone_6_30);
    end
    if(ce) begin
      _zz_core_negDone_7 <= (_zz__zz_core_negDone_7 + _zz__zz_core_negDone_7_30);
    end
    if(ce) begin
      core_pairCodeStage2_8_0_regNextWhen <= core_pairCodeStage2_8_0;
    end
    if(ce) begin
      core_pairCodeStage2_8_1_regNextWhen <= core_pairCodeStage2_8_1;
    end
    if(ce) begin
      core_pairCodeStage2_9_0_regNextWhen <= core_pairCodeStage2_9_0;
    end
    if(ce) begin
      core_pairCodeStage2_9_1_regNextWhen <= core_pairCodeStage2_9_1;
    end
    if(ce) begin
      core_pairCodeStage2_10_0_regNextWhen <= core_pairCodeStage2_10_0;
    end
    if(ce) begin
      core_pairCodeStage2_10_1_regNextWhen <= core_pairCodeStage2_10_1;
    end
    if(ce) begin
      core_pairCodeStage2_11_0_regNextWhen <= core_pairCodeStage2_11_0;
    end
    if(ce) begin
      core_pairCodeStage2_11_1_regNextWhen <= core_pairCodeStage2_11_1;
    end
    if(ce) begin
      core_pairCodeStage2_12_0_regNextWhen <= core_pairCodeStage2_12_0;
    end
    if(ce) begin
      core_pairCodeStage2_12_1_regNextWhen <= core_pairCodeStage2_12_1;
    end
    if(ce) begin
      core_pairCodeStage2_13_0_regNextWhen <= core_pairCodeStage2_13_0;
    end
    if(ce) begin
      core_pairCodeStage2_13_1_regNextWhen <= core_pairCodeStage2_13_1;
    end
    if(ce) begin
      core_pairCodeStage2_14_0_regNextWhen <= core_pairCodeStage2_14_0;
    end
    if(ce) begin
      core_pairCodeStage2_14_1_regNextWhen <= core_pairCodeStage2_14_1;
    end
    if(ce) begin
      core_pairCodeStage2_15_0_regNextWhen <= core_pairCodeStage2_15_0;
    end
    if(ce) begin
      core_pairCodeStage2_15_1_regNextWhen <= core_pairCodeStage2_15_1;
    end
    if(ce) begin
      core_pairCodeStage2_8_2_regNextWhen <= core_pairCodeStage2_8_2;
    end
    if(ce) begin
      core_pairCodeStage2_8_3_regNextWhen <= core_pairCodeStage2_8_3;
    end
    if(ce) begin
      core_pairCodeStage2_9_2_regNextWhen <= core_pairCodeStage2_9_2;
    end
    if(ce) begin
      core_pairCodeStage2_9_3_regNextWhen <= core_pairCodeStage2_9_3;
    end
    if(ce) begin
      core_pairCodeStage2_10_2_regNextWhen <= core_pairCodeStage2_10_2;
    end
    if(ce) begin
      core_pairCodeStage2_10_3_regNextWhen <= core_pairCodeStage2_10_3;
    end
    if(ce) begin
      core_pairCodeStage2_11_2_regNextWhen <= core_pairCodeStage2_11_2;
    end
    if(ce) begin
      core_pairCodeStage2_11_3_regNextWhen <= core_pairCodeStage2_11_3;
    end
    if(ce) begin
      core_pairCodeStage2_12_2_regNextWhen <= core_pairCodeStage2_12_2;
    end
    if(ce) begin
      core_pairCodeStage2_12_3_regNextWhen <= core_pairCodeStage2_12_3;
    end
    if(ce) begin
      core_pairCodeStage2_13_2_regNextWhen <= core_pairCodeStage2_13_2;
    end
    if(ce) begin
      core_pairCodeStage2_13_3_regNextWhen <= core_pairCodeStage2_13_3;
    end
    if(ce) begin
      core_pairCodeStage2_14_2_regNextWhen <= core_pairCodeStage2_14_2;
    end
    if(ce) begin
      core_pairCodeStage2_14_3_regNextWhen <= core_pairCodeStage2_14_3;
    end
    if(ce) begin
      core_pairCodeStage2_15_2_regNextWhen <= core_pairCodeStage2_15_2;
    end
    if(ce) begin
      core_pairCodeStage2_15_3_regNextWhen <= core_pairCodeStage2_15_3;
    end
    if(ce) begin
      core_pairCodeStage2_8_4_regNextWhen <= core_pairCodeStage2_8_4;
    end
    if(ce) begin
      core_pairCodeStage2_8_5_regNextWhen <= core_pairCodeStage2_8_5;
    end
    if(ce) begin
      core_pairCodeStage2_9_4_regNextWhen <= core_pairCodeStage2_9_4;
    end
    if(ce) begin
      core_pairCodeStage2_9_5_regNextWhen <= core_pairCodeStage2_9_5;
    end
    if(ce) begin
      core_pairCodeStage2_10_4_regNextWhen <= core_pairCodeStage2_10_4;
    end
    if(ce) begin
      core_pairCodeStage2_10_5_regNextWhen <= core_pairCodeStage2_10_5;
    end
    if(ce) begin
      core_pairCodeStage2_11_4_regNextWhen <= core_pairCodeStage2_11_4;
    end
    if(ce) begin
      core_pairCodeStage2_11_5_regNextWhen <= core_pairCodeStage2_11_5;
    end
    if(ce) begin
      core_pairCodeStage2_12_4_regNextWhen <= core_pairCodeStage2_12_4;
    end
    if(ce) begin
      core_pairCodeStage2_12_5_regNextWhen <= core_pairCodeStage2_12_5;
    end
    if(ce) begin
      core_pairCodeStage2_13_4_regNextWhen <= core_pairCodeStage2_13_4;
    end
    if(ce) begin
      core_pairCodeStage2_13_5_regNextWhen <= core_pairCodeStage2_13_5;
    end
    if(ce) begin
      core_pairCodeStage2_14_4_regNextWhen <= core_pairCodeStage2_14_4;
    end
    if(ce) begin
      core_pairCodeStage2_14_5_regNextWhen <= core_pairCodeStage2_14_5;
    end
    if(ce) begin
      core_pairCodeStage2_15_4_regNextWhen <= core_pairCodeStage2_15_4;
    end
    if(ce) begin
      core_pairCodeStage2_15_5_regNextWhen <= core_pairCodeStage2_15_5;
    end
    if(ce) begin
      core_pairCodeStage2_8_6_regNextWhen <= core_pairCodeStage2_8_6;
    end
    if(ce) begin
      core_pairCodeStage2_8_7_regNextWhen <= core_pairCodeStage2_8_7;
    end
    if(ce) begin
      core_pairCodeStage2_9_6_regNextWhen <= core_pairCodeStage2_9_6;
    end
    if(ce) begin
      core_pairCodeStage2_9_7_regNextWhen <= core_pairCodeStage2_9_7;
    end
    if(ce) begin
      core_pairCodeStage2_10_6_regNextWhen <= core_pairCodeStage2_10_6;
    end
    if(ce) begin
      core_pairCodeStage2_10_7_regNextWhen <= core_pairCodeStage2_10_7;
    end
    if(ce) begin
      core_pairCodeStage2_11_6_regNextWhen <= core_pairCodeStage2_11_6;
    end
    if(ce) begin
      core_pairCodeStage2_11_7_regNextWhen <= core_pairCodeStage2_11_7;
    end
    if(ce) begin
      core_pairCodeStage2_12_6_regNextWhen <= core_pairCodeStage2_12_6;
    end
    if(ce) begin
      core_pairCodeStage2_12_7_regNextWhen <= core_pairCodeStage2_12_7;
    end
    if(ce) begin
      core_pairCodeStage2_13_6_regNextWhen <= core_pairCodeStage2_13_6;
    end
    if(ce) begin
      core_pairCodeStage2_13_7_regNextWhen <= core_pairCodeStage2_13_7;
    end
    if(ce) begin
      core_pairCodeStage2_14_6_regNextWhen <= core_pairCodeStage2_14_6;
    end
    if(ce) begin
      core_pairCodeStage2_14_7_regNextWhen <= core_pairCodeStage2_14_7;
    end
    if(ce) begin
      core_pairCodeStage2_15_6_regNextWhen <= core_pairCodeStage2_15_6;
    end
    if(ce) begin
      core_pairCodeStage2_15_7_regNextWhen <= core_pairCodeStage2_15_7;
    end
  end


endmodule
