# SPDX-License-Identifier: MIT
lassign $argv root output part period slug precision_name input_streams
set root [file normalize $root]
set output [file normalize $output]
set package $output/ip
file mkdir $package/hdl
foreach name [list ${slug}_core ${slug}_axis] {
    file copy -force $root/rtl/generated/$slug/$name.sv $package/hdl/$name.sv
}
create_project -force package_ip $output/project -part $part
add_files [glob $package/hdl/*.sv]
set_property top ${slug}_axis [current_fileset]
ipx::package_project -root_dir $package -vendor dsp58.org -library rtl -taxonomy /UserIP -import_files -set_current true
set core [ipx::current_core]
set_property name ${slug}_axis $core
if {$slug eq "nvfp4_block16"} {
    set_property display_name {NVFP4_BLOCK16 exact block-scaled 16-element dot product} $core
    set_property description {Five-cycle exact E4M3 block-16 scaled E2M1 dot16; II=1, 5 DSP58s. Input {scale_b,scale_a,b,a} (144b); output bits 47:0 signed result/2^20, bit 48 invalid, bits 63:49 zero.} $core
} elseif {$slug eq "w2a16_gptq_g128"} {
    set_property display_name {W2A16_GPTQ_G128 Hybrid DSP58 INT24 Engine} $core
    set_property description {Nine-cycle exact 8x128 BFP-16 x INT2 group dot engine; 256 MAC/cycle, 64 DSP58 INT24 ONE58 slices (M+C hybrid), 1088 LUT6_2, 0 SRLs. Dual 512b act/weight AXIS inputs; 192b (8xint24) output per 4 packets.} $core
} elseif {$slug eq "w1p58a16_bitnet"} {
    set_property display_name {W1P58A16_BITNET Ternary Hybrid DSP58 INT24 Engine} $core
    set_property description {Nine-cycle exact 8x128 BFP-16 x BitNet ternary group dot engine; 256 MAC/cycle, 64 DSP58 INT24 ONE58 slices (M+C hybrid), 1024 4-input LUT6_2, 0 SRLs. Dual 512b act/weight AXIS inputs; 192b (8xint24) output per 4 packets.} $core
} elseif {$slug eq "w3a16_gptq_g128"} {
    set_property display_name {W3A16_GPTQ_G128 Hybrid 32-DSP58 INT24 Engine} $core
    set_property description {Nine-cycle exact 8x128 BFP-16 x INT3 group dot engine; 128 MAC/cycle, 32 DSP58 INT24 ONE58 slices (M+C hybrid with shared 3*X and Stage-0 512b 3:4 weight/act unpack), 0 SRLs. Dual 512b act (4 beats) / 512b weight (6 beats) AXIS inputs; 200b (8xint25) output per 8 steps.} $core
} elseif {$slug eq "w1a16_binary_g256"} {
    set_property display_name {W1A16_BINARY_G256 8-Row Paired 32-DSP58 TWO24 SIMD Engine} $core
    set_property description {Nine-cycle exact 8x256 BFP-16 x Binary {-1,+1} group dot engine; 256 MAC/cycle, 8 MAC/DSP on 32 DSP58 TWO24 SIMD slices with shared S+/S- 2-stripe pairing and Stage-0 512b->256b weight half-slicer, 0 SRLs. Dual 512b act (8 beats) / 512b weight (4 beats) AXIS inputs; 192b (8xint24) output per 8 steps.} $core
} else {
    error "Unknown precision slug for packaging: $slug"
}
set_property supported_families {versal Production} $core
ipx::infer_bus_interfaces xilinx.com:interface:axis_rtl:1.0 $core
ipx::infer_bus_interfaces xilinx.com:signal:clock_rtl:1.0 $core
ipx::infer_bus_interfaces xilinx.com:signal:reset_rtl:1.0 $core
set clock [ipx::get_bus_interfaces ap_clk -of_objects $core]
set param [ipx::add_bus_parameter ASSOCIATED_BUSIF $clock]
if {$input_streams == 2} {
    set_property value {s_axis_act:s_axis_weight:m_axis} $param
} else {
    set_property value {s_axis:m_axis} $param
}
set param [ipx::add_bus_parameter ASSOCIATED_RESET $clock]
set_property value ap_rst $param
set param [ipx::add_bus_parameter FREQ_HZ $clock]
set_property value [expr {round(1.0e9 / $period)}] $param
set reset [ipx::get_bus_interfaces ap_rst -of_objects $core]
set param [ipx::add_bus_parameter POLARITY $reset]
set_property value ACTIVE_HIGH $param
ipx::create_xgui_files $core
ipx::update_checksums $core
ipx::check_integrity $core
ipx::save_core $core
file copy -force $root/README.md $root/LICENSE $package/
puts "DSP58_FLOW_PASS"
exit
