# SPDX-License-Identifier: MIT
lassign $argv root output part period slug input_streams dsp_int8 dsp_int24_one58 dsp_int24_two24 require_zero_srl scope
set root [file normalize $root]
set output [file normalize $output]
file mkdir $output
set_param general.maxThreads 4
create_project -in_memory -part $part

read_verilog -sv $root/rtl/generated/$slug/${slug}_core.sv
read_verilog -sv $root/rtl/generated/$slug/${slug}_axis.sv

set fixture [expr {$scope eq "integration"}]
set top ${slug}_axis
if {$fixture} {
    read_verilog -sv $root/rtl/tb/common/axis_fifo2.sv
    read_verilog -sv $root/rtl/tb/$slug/fixture.sv
    set top ${slug}_fixture
} elseif {$scope ne "internal"} {
    error "Unknown implementation scope: $scope"
}

synth_design -top $top -part $part -mode out_of_context
source $root/rtl/scripts/physical.tcl
dsp58_implement $output $period $dsp_int8 $dsp_int24_one58 $dsp_int24_two24 $require_zero_srl

if {$fixture} {
    report_utilization -hierarchical -file $output/hierarchy.rpt
    set downstream [get_cells -hier -filter {NAME =~ downstream/* && REF_NAME =~ FD*}]
    if {![llength $downstream]} {
        error "Missing downstream registered interface boundary"
    }
    if {$input_streams == 1} {
        set upstream [get_cells -hier -filter {NAME =~ upstream/* && REF_NAME =~ FD*}]
        if {![llength $upstream]} {
            error "Missing upstream registered interface boundary"
        }
        set checks [list \
            s_axis_tdata $upstream [all_registers] \
            s_axis_tvalid $upstream [all_registers] \
            s_axis_tready [all_registers] $upstream \
            m_axis_tdata [all_registers] $downstream \
            m_axis_tvalid [all_registers] $downstream \
            m_axis_tready $downstream [all_registers]]
    } else {
        set upstream_act [get_cells -hier -filter {NAME =~ upstream_act/* && REF_NAME =~ FD*}]
        set upstream_weight [get_cells -hier -filter {NAME =~ upstream_weight/* && REF_NAME =~ FD*}]
        if {![llength $upstream_act] || ![llength $upstream_weight]} {
            error "Missing dual upstream registered interface boundaries"
        }
        set checks [list \
            s_axis_act_tdata $upstream_act [all_registers] \
            s_axis_act_tvalid $upstream_act [all_registers] \
            s_axis_act_tready [all_registers] $upstream_act \
            s_axis_weight_tdata $upstream_weight [all_registers] \
            s_axis_weight_tvalid $upstream_weight [all_registers] \
            s_axis_weight_tready [all_registers] $upstream_weight \
            m_axis_tdata [all_registers] $downstream \
            m_axis_tvalid [all_registers] $downstream \
            m_axis_tready $downstream [all_registers]]
    }
    set interface_metrics [open $output/interfaces.tsv w]
    foreach {port source_registers sink_registers} $checks {
        set pins [get_pins -quiet dut/${port}*]
        if {![llength $pins]} {
            error "Missing core boundary pins: $port"
        }
        foreach {kind delay} {setup max hold min} {
            set arguments [list -from $source_registers -through $pins -to $sink_registers \
                -delay_type $delay -max_paths 1]
            set paths [get_timing_paths {*}$arguments]
            if {![llength $paths]} {
                error "Untimed core boundary: $port $kind"
            }
            if {[get_property SLACK $paths] < 0} {
                error "Core boundary timing failed: $port $kind"
            }
            puts $interface_metrics "${port}_${kind}_slack_ns\t[get_property SLACK $paths]"
            report_timing {*}$arguments -file $output/${port}_${kind}.rpt
        }
    }
    close $interface_metrics
}
puts "DSP58_FLOW_PASS"
exit
