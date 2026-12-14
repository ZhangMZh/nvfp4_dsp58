# SPDX-License-Identifier: MIT
# CMake supplies argv: root work part period mode slug input_streams hls_top precision_cflags.
lassign $argv root work part period mode slug input_streams hls_top precision_cflags
set root [file normalize $root]
set work [file normalize $work]
if {$mode ni {csim synth cosim ip}} {
    error "Unknown HLS mode: $mode"
}
open_project -reset $work/project
set_top $hls_top
set flags "-std=c++14 -DAP_INT_MAX_W=2048 -I$root/hls/include $precision_cflags"
add_files $root/hls/src/$slug/top.cpp -cflags $flags
add_files -blackbox $work/${slug}.json
add_files -tb $root/hls/tb/$slug/test.cpp -cflags $flags
if {$input_streams == 1} {
    add_files -tb $work/vectors.mem
} elseif {$input_streams == 2} {
    add_files -tb $work/packets.mem
    add_files -tb $work/expected.mem
} else {
    error "Unknown input_streams: $input_streams"
}
open_solution -reset solution -flow_target vivado
set_part $part
create_clock -period $period -name default
config_compile -pipeline_loops 0
config_rtl -reset all -reset_level high
csim_design -O
if {$mode ne "csim"} {
    csynth_design
}
if {$mode eq "cosim"} {
    cosim_design -rtl verilog -tool xsim -trace_level none -random_stall
}
if {$mode eq "ip"} {
    # Work around the 2025.1 blackbox metadata writer's inconsistent path roots.
    # This changes only this process, never the installed AMD tools.
    if {[string match "2025.1*" [version -short]]} {
        set procname ::AP::DESIGN_DATA::generate_json
        set old {set filepath_args [list "-quiet" "-filepaths" "relative" "-fileroot" $outdir]}
        if {[info procs $procname] ne "" && [string first $old [info body $procname]] >= 0} {
            set args {}
            foreach arg [info args $procname] {
                if {[info default $procname $arg value]} {
                    lappend args [list $arg $value]
                } else {
                    lappend args [list $arg]
                }
            }
            proc $procname $args [string map [list $old {set filepath_args [list "-quiet" "-filepaths" "absolute"]}] [info body $procname]]
        }
    }
    export_design -format ip_catalog -rtl verilog -vendor dsp58.org -library hls
}
puts "DSP58_FLOW_PASS"
exit
