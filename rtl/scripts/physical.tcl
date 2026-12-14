# SPDX-License-Identifier: MIT
# Shared OOC implementation and physical acceptance gates, after synthesis.
proc dsp58_implement {output period dsp_int8 dsp_int24_one58 dsp_int24_two24 require_zero_srl} {
    create_clock -name ap_clk -period $period [get_ports ap_clk]
    set_clock_uncertainty -setup 0.1 [get_clocks ap_clk]
    set_clock_uncertainty -hold 0.1 [get_clocks ap_clk]
    # Only external I/O timing is delegated to the integrating design.
    set_false_path -from [get_ports -filter {DIRECTION == IN && NAME != ap_clk}]
    set_false_path -to [all_outputs]
    opt_design
    place_design
    phys_opt_design
    route_design
    report_utilization -file $output/utilization.rpt
    report_timing_summary -report_unconstrained -max_paths 10 -file $output/timing.rpt
    report_route_status -file $output/route.rpt
    report_drc -file $output/drc.rpt
    check_timing -verbose -file $output/check_timing.rpt
    write_checkpoint -force $output/routed.dcp

    set f [open $output/route.rpt r]
    set route_status [read $f]
    close $f
    foreach {label variable} {
        {routable nets} routable {fully routed nets} routed {nets with routing errors} errors
    } {
        set pattern [format {# of %s[. ]*:\s*([0-9]+)} $label]
        if {![regexp $pattern $route_status -> $variable]} {
            error "Missing route-status field: $label"
        }
    }
    if {$routable == 0 || $routed != $routable || $errors != 0} {
        error "Incomplete routing"
    }

    set expected_total [expr {$dsp_int8 + $dsp_int24_one58 + $dsp_int24_two24}]
    set dsps [get_cells -quiet -hier -filter {REF_NAME == DSP58}]
    set int8_count [llength [get_cells -quiet -hier -filter {REF_NAME == DSP58 && DSP_MODE == INT8}]]
    set int24_one58_count [llength [get_cells -quiet -hier -filter {REF_NAME == DSP58 && DSP_MODE == INT24 && USE_SIMD == ONE58}]]
    set int24_two24_count [llength [get_cells -quiet -hier -filter {REF_NAME == DSP58 && DSP_MODE == INT24 && USE_SIMD == TWO24 && USE_MULT == NONE}]]
    if {[llength $dsps] != $expected_total ||
        $int8_count != $dsp_int8 ||
        $int24_one58_count != $dsp_int24_one58 ||
        $int24_two24_count != $dsp_int24_two24} {
        error "Expected DSP58 ($dsp_int8 INT8, $dsp_int24_one58 INT24/ONE58, $dsp_int24_two24 INT24/TWO24/NONE), got ([llength $dsps] total: $int8_count / $int24_one58_count / $int24_two24_count)"
    }
    if {[llength [get_cells -quiet -hier -filter {REF_NAME == DSPFP32 || REF_NAME =~ RAMB* || REF_NAME =~ URAM*}]]} {
        error "Unexpected extra DSP or block memory"
    }
    if {[llength [get_cells -quiet -hier -filter {IS_BLACKBOX == 1}]]} {
        error "Unresolved blackbox"
    }

    set metrics [open $output/metrics.tsv w]
    puts $metrics "period_ns\t$period"
    puts $metrics "DSP58\t[llength $dsps]"
    set utilization [report_utilization -return_string]
    if {![regexp {\| CLB LUTs\*? +\| +([0-9]+)} $utilization -> luts]} {
        error "Missing physical LUT count"
    }
    set srl_luts 0
    regexp {\|   LUT as Shift Register +\| +([0-9]+)} $utilization -> srl_luts
    if {$require_zero_srl && $srl_luts != 0} {
        error "Expected 0 SRL LUTs, got $srl_luts"
    }
    puts $metrics "LUT\t$luts"
    puts $metrics "LUT_SRL\t$srl_luts"
    puts $metrics "FF\t[llength [get_cells -quiet -hier -filter {REF_NAME =~ FD*}]]"
    set timing_ok 1
    foreach {kind delay} {setup max hold min} {
        set paths [get_timing_paths -from [all_registers] -to [all_registers] -delay_type $delay -max_paths 1]
        if {![llength $paths]} {
            error "Missing internal $kind path"
        }
        set slack [get_property SLACK $paths]
        puts $metrics "${kind}_slack_ns\t$slack"
        report_timing -from [all_registers] -to [all_registers] -delay_type $delay -max_paths 10 -file $output/$kind.rpt
        if {$slack < 0} {
            set timing_ok 0
        }
    }
    close $metrics

    set f [open $output/check_timing.rpt r]
    set timing_checks [read $f]
    close $f
    foreach category {no_clock constant_clock unconstrained_internal_endpoints multiple_clock loops latch_loops} {
        if {![regexp "checking $category \\(0\\)" $timing_checks]} {
            error "Failed check_timing: $category"
        }
    }
    if {[llength [get_drc_violations -quiet -filter {SEVERITY == Error || SEVERITY == {Critical Warning}}]]} {
        error "Implementation DRC failed"
    }
    if {!$timing_ok} {
        error "Internal timing failed"
    }
}
