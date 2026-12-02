`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// 
// Create Date: 12/02/2026 11:51:20 PM
// Design Name: 
// Module Name: simulation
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


module simulation();
reg [3:0] a,b;
reg cin;
wire [3:0] sum;
wire cout;



carr_lookAhead tst(.a(a), .b(b) , .sum(sum) , .cin(cin) , .cout(cout));

initial begin
a=0;b=0;cin=0;
#10 a=4'd15;b=4'd5;cin=1'd0;
#10 a=4'd7;b=4'd9;cin=1'd1;
#10 a=4'd2;b=4'd13;cin=1'd1;
#10 a=4'd15;b=4'd15;cin=1'd0;
#10 a=4'd4;b=4'd11;cin=1'd1;
#10 $finish;

end
endmodule
