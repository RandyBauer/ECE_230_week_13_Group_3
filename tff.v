`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2025 10:41:16 PM
// Design Name: 
// Module Name: tff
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


module tff(
    input wire clk,
    output wire q,
    output wire notq
    );
    
    wire d_next;
    assign d_next = ~q;
    
    dff u_dff(
        .clk(clk),
        .d(d_next),
        .q(q),
        .notq(notq)
    );
endmodule
