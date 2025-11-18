`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 03:45:58 PM
// Design Name: 
// Module Name: modulo_divider
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module modulo_divider(
    input  wire clk,
    input  wire reset,
    output wire [2:0] count,
    output wire out
    );

    // mod counter output bits
    wire q0;
    wire q1;
    wire q2;

    // toggle output state
    wire toggle_q;

    // adder outputs (counter bits + 1)
    wire sum0;
    wire sum1;
    wire sum2;

    wire carry0;
    wire carry1;

    // Add 1 to bit 0
    full_adder fa0(
        .A   (q0),
        .B   (1'b1),
        .Cin (1'b0),
        .Y   (sum0),
        .Cout(carry0)
    );

    // Add carry to bit 1
    full_adder fa1(
        .A   (q1),
        .B   (1'b0),
        .Cin (carry0),
        .Y   (sum1),
        .Cout(carry1)
    );

    // Add carry to bit 2
    full_adder fa2(
        .A   (q2),
        .B   (1'b0),
        .Cin (carry1),
        .Y   (sum2),
        .Cout()
    );

    // calculates modulo counter max
    wire max_value;
    assign max_value = q2 & (~q1) & q0;

    // set enable high while not at max_value
    wire count_enable;
    assign count_enable = (~reset) & (~max_value);

    wire next_q0;
    wire next_q1;
    wire next_q2;

    assign next_q0 = count_enable & sum0;
    assign next_q1 = count_enable & sum1;
    assign next_q2 = count_enable & sum2;

    wire hold_case;
    wire toggle_case;
    wire next_toggle;

    assign hold_case   = (~reset) & (~max_value) &  toggle_q;
    assign toggle_case = (~reset) &  max_value & (~toggle_q);
    assign next_toggle = hold_case | toggle_case;

    dff dff0(
        .clk(clk),
        .d  (next_q0),
        .q  (q0),
        .notq()
    );

    dff dff1(
        .clk(clk),
        .d  (next_q1),
        .q  (q1),
        .notq()
    );

    dff dff2(
        .clk(clk),
        .d  (next_q2),
        .q  (q2),
        .notq()
    );

    dff dff_toggle(
        .clk(clk),
        .d  (next_toggle),
        .q  (toggle_q),
        .notq()
    );

    assign count = {q2, q1, q0};
    assign out   = toggle_q;

endmodule
