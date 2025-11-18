`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 04:15:04 PM
// Design Name: 
// Module Name: top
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


module top(
    input  wire btnU,
    input  wire btnC,
    output wire [6:0] led
    );

    // Wires for ripple counter outputs
    wire rc_q0;
    wire rc_q1;
    wire rc_q2;

    // Wires for modulo divider outputs
    wire [2:0] mod_count;
    wire       mod_out;


    ripple_counter u_ripple (
        .clk(btnC),
        .q0(rc_q0),
        .q1(rc_q1),
        .q2(rc_q2)
    );

    modulo_divider u_mod (
        .clk(btnC),
        .reset(btnU),
        .count(mod_count),
        .out(mod_out)
    );

    // Ripple LED's
    assign led[0] = rc_q0;
    assign led[1] = rc_q1;
    assign led[2] = rc_q2;

    // Modulo divider LED's
    assign led[3] = mod_count[0];
    assign led[4] = mod_count[1];
    assign led[5] = mod_count[2];

    // Modulo output toggle
    assign led[6] = mod_out;

endmodule

