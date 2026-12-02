`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2025 01:40:38
// Design Name: 
// Module Name: fulladd_v4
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


module fulladd_v4(x, y, s, cin, cout);
input x, y, cin;
output reg s, cout;

always @(x, y, cin)
    begin
    {cout, s} = x + y + cin;
    end
endmodule
