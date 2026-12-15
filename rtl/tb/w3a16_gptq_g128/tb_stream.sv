// SPDX-License-Identifier: MIT
`timescale 1ns/1ps
// Unified AXIS / FIFO / integration / HLS scoreboard for w3a16_gptq_g128 (4x512b act + 6x512b weight per 8-cycle group).
module tb_stream #(
    parameter integer CORE_LATENCY = 9,
    parameter integer HLS_LATENCY = 13,
    parameter integer PACKET_COUNT = 16384,
    parameter integer GROUP_COUNT = 2048
);
    localparam integer ACT_WIDTH = 512, WEIGHT_WIDTH = 512, OUTPUT_WIDTH = 200;
    localparam integer STEPS = 8, ACT_BEATS = 4, WEIGHT_BEATS = 6;
    localparam integer ACT_TOTAL = ACT_BEATS * GROUP_COUNT;
    localparam integer WEIGHT_TOTAL = WEIGHT_BEATS * GROUP_COUNT;

    reg clk = 0;
    always #2.0 clk = ~clk;
    reg rst = 1, ce = 1;
    reg [ACT_WIDTH-1:0] act_data = 0;
    reg [WEIGHT_WIDTH-1:0] weight_data = 0;
    reg act_valid = 0, weight_valid = 0, ready_out = 0;
    wire act_ready, weight_ready, valid_out;
    wire [OUTPUT_WIDTH-1:0] data_out;

`ifdef TEST_HLS
    w3a16_gptq_g128_hls dut (
        .ap_clk(clk), .ap_rst_n(!rst),
        .act_TDATA(act_data), .act_TVALID(act_valid), .act_TREADY(act_ready),
        .weight_TDATA(weight_data), .weight_TVALID(weight_valid), .weight_TREADY(weight_ready),
        .output_r_TDATA(data_out), .output_r_TVALID(valid_out), .output_r_TREADY(ready_out)
    );
`elsif TEST_FIFO
    w3a16_gptq_g128_rtl dut (
        .ap_clk(clk), .ap_rst(rst), .ap_ce(ce),
        .act_dout(act_data), .act_empty_n(act_valid), .act_read(act_ready),
        .weight_dout(weight_data), .weight_empty_n(weight_valid), .weight_read(weight_ready),
        .output_din(data_out), .output_full_n(ready_out), .output_write(valid_out)
    );
`else
`ifdef TEST_INTEGRATION
    w3a16_gptq_g128_fixture dut (
`else
    w3a16_gptq_g128_axis dut (
`endif
        .ap_clk(clk), .ap_rst(rst),
        .s_axis_act_tdata(act_data), .s_axis_act_tvalid(act_valid), .s_axis_act_tready(act_ready),
        .s_axis_weight_tdata(weight_data), .s_axis_weight_tvalid(weight_valid), .s_axis_weight_tready(weight_ready),
        .m_axis_tdata(data_out), .m_axis_tvalid(valid_out), .m_axis_tready(ready_out)
    );
`endif

    reg [639:0] packets[0:PACKET_COUNT-1];
    reg [ACT_WIDTH-1:0] act_words[0:ACT_TOTAL-1];
    reg [WEIGHT_WIDTH-1:0] weight_words[0:WEIGHT_TOTAL-1];
    reg [OUTPUT_WIDTH-1:0] expected_groups[0:GROUP_COUNT-1];
    reg [OUTPUT_WIDTH-1:0] exp_q[0:GROUP_COUNT-1];
    integer act_accept_cycle[0:ACT_TOTAL-1];
    integer weight_accept_cycle[0:WEIGHT_TOTAL-1];
    integer group_accept_cycle[0:GROUP_COUNT-1];

    integer g, s, cycle;
    integer act_idx = 0, weight_idx = 0, queued_grp = 0;
    integer head = 0, tail = 0, outputs = 0, final_outputs = 0, dropped = 0;
    integer seed = 31612802, empty_cycles = 0, stall_checks = 0;
    integer latency_checks = 0, steady_act_pkts = 0, steady_weight_pkts = 0, steady_lat = -1;
    reg [1535:0] half_blk;
    reg held = 0, act_consumed = 0, weight_consumed = 0;
    reg [OUTPUT_WIDTH-1:0] held_data;
    string packets_file, expected_file;

    initial begin
        if (!$value$plusargs("packets=%s", packets_file) ||
            !$value$plusargs("expected=%s", expected_file) ||
            PACKET_COUNT <= 0 || GROUP_COUNT <= 0 || PACKET_COUNT != STEPS * GROUP_COUNT)
            $fatal(1, "Missing or inconsistent vectors");
        $readmemh(packets_file, packets, 0, PACKET_COUNT - 1);
        $readmemh(expected_file, expected_groups, 0, GROUP_COUNT - 1);
        for (g = 0; g < GROUP_COUNT; g = g + 1) begin
            for (s = 0; s < ACT_BEATS; s = s + 1) begin
                act_words[ACT_BEATS * g + s] = {
                    packets[STEPS * g + 2 * s + 1][255:0],
                    packets[STEPS * g + 2 * s][255:0]
                };
            end
            for (s = 0; s < 2; s = s + 1) begin
                half_blk = {
                    packets[STEPS * g + 4 * s + 3][639:256],
                    packets[STEPS * g + 4 * s + 2][639:256],
                    packets[STEPS * g + 4 * s + 1][639:256],
                    packets[STEPS * g + 4 * s][639:256]
                };
                weight_words[WEIGHT_BEATS * g + 3 * s + 0] = half_blk[511:0];
                weight_words[WEIGHT_BEATS * g + 3 * s + 1] = half_blk[1023:512];
                weight_words[WEIGHT_BEATS * g + 3 * s + 2] = half_blk[1535:1024];
            end
        end
        repeat (40) @(negedge clk);

        for (cycle = 0; cycle < PACKET_COUNT * 20 + 30000; cycle = cycle + 1) begin
            if (act_consumed)
                act_valid = 0;
            if (weight_consumed)
                weight_valid = 0;
            act_consumed = 0;
            weight_consumed = 0;

            rst = (cycle == 0 || cycle == 311 || cycle == 650 || cycle == 997);
            ce = (cycle < 256 || (cycle % 19 != 3 && cycle % 19 != 4));
            if (cycle == 311)
                ce = 0;
            ready_out = (cycle < 256 || (($random(seed) & 7) != 0));
            if (cycle >= 600 && cycle < 700)
                ready_out = 0;

            if (rst) begin
                act_valid = 0;
                weight_valid = 0;
                held = 0;
                if (cycle == 997) begin
                    queued_grp = 0;
                    act_idx = 0;
                    weight_idx = 0;
                end else if (cycle == 311 || cycle == 650) begin
                    queued_grp = ((act_idx + ACT_BEATS - 1) / ACT_BEATS > (weight_idx + WEIGHT_BEATS - 1) / WEIGHT_BEATS) ?
                                 ((act_idx + ACT_BEATS - 1) / ACT_BEATS) : ((weight_idx + WEIGHT_BEATS - 1) / WEIGHT_BEATS);
                    act_idx = queued_grp * ACT_BEATS;
                    weight_idx = queued_grp * WEIGHT_BEATS;
                end
            end else begin
                if (!act_valid) begin
                    act_valid = (act_idx < ACT_TOTAL && (cycle < 256 || (($random(seed) & 3) != 0)));
                    if (cycle >= 1200 && cycle < 1350)
                        act_valid = 0;
                    act_data = act_valid ? act_words[act_idx] : {16{$random(seed)}};
                end
                if (!weight_valid) begin
                    weight_valid = (weight_idx < WEIGHT_TOTAL && (cycle < 256 || (($random(seed) & 3) != 0)));
                    if (cycle >= 1200 && cycle < 1350)
                        weight_valid = 0;
                    weight_data = weight_valid ? weight_words[weight_idx] : {16{$random(seed)}};
                end
            end

            @(posedge clk);
            if (rst) begin
                dropped = dropped + (tail - head);
                head = 0;
                tail = 0;
            end else begin
`ifdef TEST_FIFO
                if (!ce && (act_ready || weight_ready || valid_out))
                    $fatal(1, "FIFO transfer while ap_ce is low");
`else
                if (held) begin
                    stall_checks = stall_checks + 1;
                    if (!valid_out || data_out !== held_data)
                        $fatal(1, "AXIS output changed under backpressure");
                end
                held = valid_out && !ready_out;
                held_data = data_out;
`endif
                if (valid_out && ready_out) begin
                    if (head == tail)
                        $fatal(1, "Unexpected or duplicated output cycle=%0d", cycle);
                    if (data_out !== exp_q[head])
                        $fatal(1, "Stream mismatch cycle=%0d got=%h exp=%h", cycle, data_out, exp_q[head]);
                    if (cycle >= 64 && cycle < 256) begin
`ifdef TEST_HLS
                        steady_lat = HLS_LATENCY;
`else
                        steady_lat = CORE_LATENCY;
`endif
                        if (cycle - group_accept_cycle[head] != steady_lat)
                            $fatal(1, "Unexpected steady latency got=%0d exp=%0d cycle=%0d",
                                   cycle - group_accept_cycle[head], steady_lat, cycle);
                        latency_checks = latency_checks + 1;
                    end
                    head = head + 1;
                    outputs = outputs + 1;
                    if (cycle > 997)
                        final_outputs = final_outputs + 1;
                end

                if (act_valid && act_ready) begin
                    act_accept_cycle[act_idx] = cycle;
                    act_idx = act_idx + 1;
                    act_consumed = 1;
                    if (cycle >= 64 && cycle < 256)
                        steady_act_pkts = steady_act_pkts + 1;
                end
                if (weight_valid && weight_ready) begin
                    weight_accept_cycle[weight_idx] = cycle;
                    weight_idx = weight_idx + 1;
                    weight_consumed = 1;
                    if (cycle >= 64 && cycle < 256)
                        steady_weight_pkts = steady_weight_pkts + 1;
                end
                while (queued_grp < GROUP_COUNT &&
                       act_idx >= (queued_grp + 1) * ACT_BEATS &&
                       weight_idx >= (queued_grp + 1) * WEIGHT_BEATS) begin
                    exp_q[tail] = expected_groups[queued_grp];
                    group_accept_cycle[tail] =
                        (act_accept_cycle[queued_grp * ACT_BEATS + ACT_BEATS - 1] >
                         weight_accept_cycle[queued_grp * WEIGHT_BEATS + WEIGHT_BEATS - 1]) ?
                        act_accept_cycle[queued_grp * ACT_BEATS + ACT_BEATS - 1] :
                        weight_accept_cycle[queued_grp * WEIGHT_BEATS + WEIGHT_BEATS - 1];
                    tail = tail + 1;
                    queued_grp = queued_grp + 1;
                end
            end

            #0.1;
            if (act_idx == ACT_TOTAL && weight_idx == WEIGHT_TOTAL && head == tail && !valid_out)
                empty_cycles = empty_cycles + 1;
            else
                empty_cycles = 0;
            if (empty_cycles == 32) begin
                if (final_outputs != GROUP_COUNT || latency_checks < 20 ||
                    steady_act_pkts != 96 || steady_weight_pkts != 144 || dropped == 0)
                    $fatal(1, "Incomplete stream coverage (steady_act=%0d steady_wt=%0d)",
                           steady_act_pkts, steady_weight_pkts);
                $display(
                    "PASS stream groups=%0d outputs=%0d reset_dropped=%0d latency=%0d latency_checks=%0d stall_checks=%0d steady_act=%0d steady_wt=%0d cycles=%0d",
                    GROUP_COUNT, outputs, dropped, steady_lat, latency_checks, stall_checks,
                    steady_act_pkts, steady_weight_pkts, cycle
                );
                $finish;
            end
            @(negedge clk);
        end
        $fatal(1, "Stream timeout");
    end
endmodule
