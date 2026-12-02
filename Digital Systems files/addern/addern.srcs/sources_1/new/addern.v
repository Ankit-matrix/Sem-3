`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2025 00:51:44
// Design Name: 
// Module Name: addern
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


module addern(cin, X, Y, S, cout);
parameter n=32;
input cin;
input [n-1:0] X, Y;
output [n-1:0] S;
output cout;
wire [n:0] C;

genvar i;
assign C[0] = cin;
assign cout = C[n];
generate
    for(i=0;i<n;i=i+1)
    begin:addbit
    
    fulladd_v4 stage(X[i], Y[i], S[i], C[i], C[i+1]);
    end
endgenerate
endmodule
