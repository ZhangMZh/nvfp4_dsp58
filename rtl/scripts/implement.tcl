# SPDX-License-Identifier: MIT
lassign $argv root output part period scaled scope
if {$scaled eq ""} { set scaled 0 }
set root [file normalize $root]
set output [file normalize $output]
file mkdir $output
set_param general.maxThreads 4
create_project -in_memory -part $part
set family [expr {$scaled ? "nvfp4_scaled_dot16" : "nvfp4_dot16"}]
read_verilog -sv $root/rtl/generated/${family}.sv
read_verilog -sv $root/rtl/generated/${family}_axis.sv
set fixture [expr {$scope eq "integration"}]
set top ${family}_axis
if {$fixture} {
    if {$scaled} { set_property verilog_define {BLOCK_SCALING=1} [current_fileset] }
    read_verilog -sv $root/rtl/tb/nvfp4_dot16_fixture.sv
    set top ${family}_fixture
} elseif {$scope ne "internal"} {
    error "Unknown implementation scope: $scope"
}
synth_design -top $top -part $part -mode out_of_context
source $root/rtl/scripts/physical.tcl
dot16_implement $output $period $scaled
if {$fixture} {
    # Require actual register-to-register timing paths through all six core AXIS ports.
    set upstream [get_cells -hier -filter {NAME =~ upstream/* && REF_NAME =~ FD*}]
    set downstream [get_cells -hier -filter {NAME =~ downstream/* && REF_NAME =~ FD*}]
    if {![llength $upstream] || ![llength $downstream]} {
        error "Missing registered interface boundaries"
    }
    report_utilization -hierarchical -file $output/hierarchy.rpt
    set interface_metrics [open $output/interfaces.tsv w]
    foreach {port source_registers sink_registers} [list \
        s_axis_tdata $upstream [all_registers] \
        s_axis_tvalid $upstream [all_registers] \
        s_axis_tready [all_registers] $upstream \
        m_axis_tdata [all_registers] $downstream \
        m_axis_tvalid [all_registers] $downstream \
        m_axis_tready $downstream [all_registers]] {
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
puts "DOT16_FLOW_PASS"
exit
