`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2025 11:43:14 PM
// Design Name: 
// Module Name: ripple_counter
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


module ripple_counter(
    input  wire clk,
    output wire q0,
    output wire q1,
    output wire q2
    );

    // First tff - clock comes from external clk
    tff u_tff0 (
        .clk(clk),
        .q(q0),
        .notq()
    );

    // Second tff - clock comes from q0
    tff u_tff1 (
        .clk(q0),
        .q(q1),
        .notq()
    );

    // Third tff - clock comes from q1
    tff u_tff2 (
        .clk(q1),
        .q(q2),
        .notq()
    );
endmodule
