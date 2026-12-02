`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.09.2025 17:43:04
// Design Name: 
// Module Name: full_adder_tb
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


module full_adder_tb();
reg a,b,c;
wire cout,s;
full_adder uut(.a(a),.b(b),.c(c),.cout(cout),.s(s));
initial
begin
a=0;
b=0;
c=0;
#10
a=1;
b=0;
c=0;
#10
a=0;
b=1;
c=0;
#10
a=0;
b=0;
c=1;
#10
a=1;
b=1;
c=0;
end
endmodule
