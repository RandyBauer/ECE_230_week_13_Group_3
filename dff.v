`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2025 10:37:06 PM
// Design Name: 
// Module Name: dff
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


module dff(
    input wire clk,
    input wire d,
    output reg q,
    output wire notq
    );
    
    initial q = 1'b0;
    
    always @(posedge clk) begin
        q <= d;
        end
        
    assign notq = ~q;
endmodule
