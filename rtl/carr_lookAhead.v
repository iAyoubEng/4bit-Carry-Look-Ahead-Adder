`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Ayoub
//
// Create Date: 12/02/2026
// Module Name: carr_lookAhead
// Description: 4-bit Carry Look-Ahead Adder
//              Computes all carry bits in parallel using generate (g) and
//              propagate (p) signals, eliminating the ripple-carry delay.
//
// Target Device: Xilinx Artix-7 (xc7s6csga225-1Q)
// Tool Version: Vivado 2025.2
//////////////////////////////////////////////////////////////////////////////////

module carr_lookAhead(sum, cout, a, b, cin);
    input  [3:0] a, b;
    input         cin;
    output [3:0] sum;
    output        cout;

    wire p0, p1, p2, p3;       // propagate signals
    wire g0, g1, g2, g3;       // generate signals
    wire c1, c2, c3, c4;       // carry look-ahead

    // Propagate: p_i = a_i XOR b_i
    assign p0 = a[0] ^ b[0],
           p1 = a[1] ^ b[1],
           p2 = a[2] ^ b[2],
           p3 = a[3] ^ b[3];

    // Generate: g_i = a_i AND b_i
    assign g0 = a[0] & b[0],
           g1 = a[1] & b[1],
           g2 = a[2] & b[2],
           g3 = a[3] & b[3];

    // Carry Look-Ahead Logic
    assign c1 = g0 | (p0 & cin),
           c2 = g1 | (p1 & g0) | (p1 & p0 & cin),
           c3 = g2 | (p2 & g1) | (p2 & p1 & g0) | (p2 & p1 & p0 & cin),
           c4 = g3 | (p3 & g2) | (p3 & p2 & g1) | (p3 & p2 & p1 & g0) | (p3 & p2 & p1 & p0 & cin);

    // Sum
    assign sum[0] = p0 ^ cin,
           sum[1] = p1 ^ c1,
           sum[2] = p2 ^ c2,
           sum[3] = p3 ^ c3;

    // Carry Out
    assign cout = c4;

endmodule
