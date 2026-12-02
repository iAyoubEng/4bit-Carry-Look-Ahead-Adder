`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Ayoub
//
// Create Date: 12/02/2026
// Module Name: tb_carr_lookAhead
// Description: Testbench for 4-bit Carry Look-Ahead Adder
//              Applies six test vectors covering zero, normal, carry-out,
//              and maximum-value cases. Prints results to console.
//////////////////////////////////////////////////////////////////////////////////

module tb_carr_lookAhead();
    reg  [3:0] a, b;
    reg         cin;
    wire [3:0] sum;
    wire        cout;

    // Device Under Test
    carr_lookAhead DUT (
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum),
        .cout (cout)
    );

    initial begin
        $display("=============================================================");
        $display("        4-bit Carry Look-Ahead Adder - Simulation Results     ");
        $display("=============================================================");
        $display("  Time |   a  +   b  + cin =  cout : sum  | Expected | PASS?");
        $display("-------------------------------------------------------------");

        // Test 1: Zero case
        a = 4'd0;  b = 4'd0;  cin = 1'b0;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 0, (cout == 0 && sum == 0) ? "PASS" : "FAIL");

        // Test 2: 15 + 5 = 20 (overflow: cout=1, sum=4)
        a = 4'd15; b = 4'd5;  cin = 1'b0;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 20, ({cout, sum} == 5'd20) ? "PASS" : "FAIL");

        // Test 3: 7 + 9 + 1 = 17 (overflow: cout=1, sum=1)
        a = 4'd7;  b = 4'd9;  cin = 1'b1;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 17, ({cout, sum} == 5'd17) ? "PASS" : "FAIL");

        // Test 4: 2 + 13 + 1 = 16 (overflow: cout=1, sum=0)
        a = 4'd2;  b = 4'd13; cin = 1'b1;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 16, ({cout, sum} == 5'd16) ? "PASS" : "FAIL");

        // Test 5: 15 + 15 = 30 (maximum values, overflow: cout=1, sum=14)
        a = 4'd15; b = 4'd15; cin = 1'b0;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 30, ({cout, sum} == 5'd30) ? "PASS" : "FAIL");

        // Test 6: 4 + 11 + 1 = 16 (overflow: cout=1, sum=0)
        a = 4'd4;  b = 4'd11; cin = 1'b1;
        #10;
        $display("  %3t | %4d + %4d +  %1b  =   %1b  : %4d |   %2d     |  %s",
                 $time, a, b, cin, cout, sum, 16, ({cout, sum} == 5'd16) ? "PASS" : "FAIL");

        $display("=============================================================");
        $display("               All test vectors applied.                      ");
        $display("=============================================================");
        $finish;
    end

endmodule
