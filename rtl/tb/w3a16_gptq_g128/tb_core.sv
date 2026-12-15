// SPDX-License-Identifier: MIT
`timescale 1ns/1ps
// Direct core scoreboard for w3a16_gptq_g128_core (latency 9, multi-rate 4x512b act + 6x512b weight per 8-step group, CE pauses, mid-group reset).
module tb_core #(
    parameter integer PACKET_COUNT = 16384,
    parameter integer GROUP_COUNT = 2048
);
    localparam integer ACT_WIDTH = 512, WEIGHT_WIDTH = 512, OUTPUT_WIDTH = 200;
    localparam integer STEPS = 8, ACT_BEATS = 4, WEIGHT_BEATS = 6;
    localparam integer ACT_TOTAL = ACT_BEATS * GROUP_COUNT;
    localparam integer WEIGHT_TOTAL = WEIGHT_BEATS * GROUP_COUNT;
    localparam integer CORE_LATENCY = 9;

    reg clk = 0;
    always #2.0 clk = ~clk;
    reg rst = 1, ce = 0;
    reg in_act_valid = 0, in_weight_valid = 0;
    wire in_act_ready, in_weight_ready;
    reg [ACT_WIDTH-1:0] in_act = 0;
    reg [WEIGHT_WIDTH-1:0] in_weight = 0;
    wire out_valid;
    wire [OUTPUT_WIDTH-1:0] out_data;

    w3a16_gptq_g128_core dut (.*);

    reg [639:0] packets[0:PACKET_COUNT-1];
    reg [ACT_WIDTH-1:0] act_words[0:ACT_TOTAL-1];
    reg [WEIGHT_WIDTH-1:0] weight_words[0:WEIGHT_TOTAL-1];
    reg [OUTPUT_WIDTH-1:0] expected_groups[0:GROUP_COUNT-1];
    reg [OUTPUT_WIDTH-1:0] exp_q[0:GROUP_COUNT-1];
    integer act_accept_en[0:ACT_TOTAL-1];
    integer weight_accept_en[0:WEIGHT_TOTAL-1];
    integer accepted_at[0:GROUP_COUNT-1];

    integer g, s, cycle;
    integer act_idx = 0, weight_idx = 0, queued_grp = 0;
    integer head = 0, tail = 0, enabled_cycle = 0;
    integer seed = 31612801, outputs = 0, final_outputs = 0;
    integer held_checks = 0, reset_ce_checks = 0, latency_checks = 0, dropped = 0;
    integer empty_cycles = 0;
    reg [1535:0] half_blk;
    reg previous_valid;
    reg [OUTPUT_WIDTH-1:0] previous_data;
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

        for (cycle = 0; cycle < PACKET_COUNT * 16 + 20000; cycle = cycle + 1) begin
            rst = (cycle == 0 || cycle == 311 || cycle == 997);
            ce = (cycle < 256 || (($random(seed) & 3) != 0));
            if (cycle == 0 || cycle == 311)
                ce = 0;
            if (cycle >= 600 && cycle < 700)
                ce = 0;
            in_act_valid = !rst && act_idx < ACT_TOTAL && (cycle < 256 || (($random(seed) & 3) != 0));
            in_weight_valid = !rst && weight_idx < WEIGHT_TOTAL && (cycle < 256 || (($random(seed) & 3) != 0));
            in_act = (ce && in_act_valid) ? act_words[act_idx] : {16{$random(seed)}};
            in_weight = (ce && in_weight_valid) ? weight_words[weight_idx] : {16{$random(seed)}};
            previous_valid = out_valid;
            previous_data = out_data;
            @(posedge clk);
            if (rst) begin
                dropped = dropped + (tail - head);
                head = 0;
                tail = 0;
                if (cycle == 311) begin
                    queued_grp = ((act_idx + ACT_BEATS - 1) / ACT_BEATS > (weight_idx + WEIGHT_BEATS - 1) / WEIGHT_BEATS) ?
                                 ((act_idx + ACT_BEATS - 1) / ACT_BEATS) : ((weight_idx + WEIGHT_BEATS - 1) / WEIGHT_BEATS);
                    act_idx = queued_grp * ACT_BEATS;
                    weight_idx = queued_grp * WEIGHT_BEATS;
                end else if (cycle == 997) begin
                    queued_grp = 0;
                    act_idx = 0;
                    weight_idx = 0;
                    final_outputs = 0;
                end
            end else if (ce) begin
                if (out_valid) begin
                    if (head == tail || out_data !== exp_q[head])
                        $fatal(1, "Core mismatch cycle=%0d got=%h exp=%h", cycle, out_data, exp_q[head]);
                    if (enabled_cycle - accepted_at[head] != CORE_LATENCY)
                        $fatal(1, "Core latency mismatch got=%0d exp=%0d",
                               enabled_cycle - accepted_at[head], CORE_LATENCY);
                    latency_checks = latency_checks + 1;
                    head = head + 1;
                    outputs = outputs + 1;
                    if (cycle > 997)
                        final_outputs = final_outputs + 1;
                end
                if (in_act_valid && in_act_ready) begin
                    act_accept_en[act_idx] = enabled_cycle;
                    act_idx = act_idx + 1;
                end
                if (in_weight_valid && in_weight_ready) begin
                    weight_accept_en[weight_idx] = enabled_cycle;
                    weight_idx = weight_idx + 1;
                end
                while (queued_grp < GROUP_COUNT &&
                       act_idx >= (queued_grp + 1) * ACT_BEATS &&
                       weight_idx >= (queued_grp + 1) * WEIGHT_BEATS) begin
                    exp_q[tail] = expected_groups[queued_grp];
                    accepted_at[tail] =
                        (act_accept_en[queued_grp * ACT_BEATS + ACT_BEATS - 1] >
                         weight_accept_en[queued_grp * WEIGHT_BEATS + WEIGHT_BEATS - 1]) ?
                        act_accept_en[queued_grp * ACT_BEATS + ACT_BEATS - 1] :
                        weight_accept_en[queued_grp * WEIGHT_BEATS + WEIGHT_BEATS - 1];
                    tail = tail + 1;
                    queued_grp = queued_grp + 1;
                end
                enabled_cycle = enabled_cycle + 1;
            end
            #0.1;
            if (rst) begin
                if (out_valid !== 0 || out_data !== 0)
                    $fatal(1, "Synchronous reset did not clear core state");
                if (!ce)
                    reset_ce_checks = reset_ce_checks + 1;
            end else if (!ce) begin
                if (out_valid !== previous_valid || out_data !== previous_data)
                    $fatal(1, "Core changed while CE was low");
                held_checks = held_checks + 1;
            end
            if (act_idx == ACT_TOTAL && weight_idx == WEIGHT_TOTAL && head == tail && !out_valid)
                empty_cycles = empty_cycles + 1;
            else
                empty_cycles = 0;
            if (empty_cycles == 32) begin
                if (final_outputs != GROUP_COUNT || held_checks < 100 ||
                    reset_ce_checks < 2 || latency_checks < GROUP_COUNT || dropped == 0)
                    $fatal(1, "Incomplete core coverage");
                $display("PASS core groups=%0d latency_checks=%0d held_checks=%0d reset_ce_checks=%0d",
                         GROUP_COUNT, latency_checks, held_checks, reset_ce_checks);
                $finish;
            end
            @(negedge clk);
        end
        $fatal(1, "Core timeout");
    end
endmodule
