# SPDX-License-Identifier: MIT
# Import ONLY a relocated package through the Vivado IP catalog.
lassign $argv root package output part period input_streams input_width act_width weight_width output_width dsp_int8 dsp_int24_one58 dsp_int24_two24 require_zero_srl
set package [file normalize $package]
set output [file normalize $output]
file mkdir $output
set_param general.maxThreads 4
set core [ipx::open_core $package/component.xml]
set vlnv [get_property VLNV $core]
foreach group [ipx::get_file_groups -of_objects $core] {
    foreach item [ipx::get_files -of_objects $group] {
        set name [get_property NAME $item]
        set path [file normalize [file join $package $name]]
        if {[file pathtype $name] ne "relative" ||
            [string first "$package/" $path] != 0 || ![file isfile $path]} {
            error "Package references missing/external file: $name"
        }
    }
}
ipx::unload_core $core
create_project -force check_ip $output/project -part $part
set_property ip_repo_paths [list $package] [current_project]
update_ip_catalog
create_ip -vlnv $vlnv -module_name imported_dsp58
set ip [get_ips imported_dsp58]
set_property generate_synth_checkpoint false [get_files imported_dsp58.xci]
generate_target all $ip
synth_design -top imported_dsp58 -part $part -mode out_of_context
if {$input_streams == 2} {
    if {[llength [get_ports -quiet {s_axis_act_tdata* act_TDATA*}]] != $act_width ||
        [llength [get_ports -quiet {s_axis_weight_tdata* weight_TDATA*}]] != $weight_width ||
        [llength [get_ports -quiet {m_axis_tdata* output_r_TDATA*}]] != $output_width} {
        error "Imported dual-input IP stream widths do not match selected precision"
    }
} else {
    if {[llength [get_ports -quiet {s_axis_tdata* input_r_TDATA*}]] != $input_width ||
        [llength [get_ports -quiet {m_axis_tdata* output_r_TDATA*}]] != $output_width} {
        error "Imported IP stream widths do not match selected precision"
    }
}
source [file join $root rtl scripts physical.tcl]
dsp58_implement $output $period $dsp_int8 $dsp_int24_one58 $dsp_int24_two24 $require_zero_srl
puts "DSP58_FLOW_PASS"
exit
