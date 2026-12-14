// SPDX-License-Identifier: MIT
`timescale 1ns/1ps

// Two slots decouple both forward data/valid and reverse ready paths.
// No combinational path crosses from one external interface to the other.
module axis_fifo2 #(
    parameter integer WIDTH = 128
) (
    input wire clk,
    input wire rst,
    input wire [WIDTH-1:0] s_data,
    input wire s_valid,
    output wire s_ready,
    output wire [WIDTH-1:0] m_data,
    output wire m_valid,
    input wire m_ready
);
    (* ram_style = "registers" *) reg [WIDTH-1:0] storage[0:1];
    reg write_pointer, read_pointer;
    reg [1:0] count;
    assign s_ready = !rst && count != 2;
    assign m_valid = !rst && count != 0;
    assign m_data = storage[read_pointer];
    wire push = s_valid && s_ready;
    wire pop = m_valid && m_ready;
    always @(posedge clk) begin
        if (rst) begin
            storage[0] <= 0;
            storage[1] <= 0;
            write_pointer <= 0;
            read_pointer <= 0;
            count <= 0;
        end else begin
            if (push) begin
                storage[write_pointer] <= s_data;
                write_pointer <= !write_pointer;
            end
            if (pop)
                read_pointer <= !read_pointer;
            case ({push, pop})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase
        end
    end
endmodule
