`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2025 00:58:51
// Design Name: 
// Module Name: addern_tb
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
module addern_tb;
    parameter n = 32;
    reg cin;
    reg [n-1:0] X, Y;
    wire [n-1:0] S;
    wire cout;

    // Instantiate the addern module
    addern uut (
        .cin(cin),
        .X(X),
        .Y(Y),
        .S(S),
        .cout(cout)
    );

    // Stimulus generation
    initial begin
        // Initialize inputs
        cin = 0;
        X = 0;
        Y = 0;

        // Test case 1: 0 + 0
        #10;
        X = 0;
        Y = 0;
        cin = 0;
        $display("Test 1: %d + %d + %d = %d, cout = %d", X, Y, cin, S, cout);

        // Test case 2: 1 + 1
        #10;
        X = 1;
        Y = 1;
        cin = 0;
        $display("Test 2: %d + %d + %d = %d, cout = %d", X, Y, cin, S, cout);

        // Test case 3: All ones
        #10;
        X = 32'hFFFFFFFF;
        Y = 32'hFFFFFFFF;
        cin = 1;
        $display("Test 3: %h + %h + %d = %h, cout = %d", X, Y, cin, S, cout);

        // Test case 4: Random values
        #10;
        X = 32'h12345678;
        Y = 32'h9ABCDEF0;
        cin = 0;
        $display("Test 4: %h + %h + %d = %h, cout = %d", X, Y, cin, S, cout);

        // End simulation
        #10;
        $finish;
    end
endmodule

