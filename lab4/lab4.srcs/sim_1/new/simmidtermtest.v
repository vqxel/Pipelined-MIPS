`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/12/2025 05:33:42 PM
// Design Name: 
// Module Name: simmidtermtest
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


module simmidtermtest(
    );
    reg a, b, c;
    initial begin
    #10 a <= 1'b1;
    #20 b <= 1'b0;
    #40 c <= 1'b1;
    end
endmodule
