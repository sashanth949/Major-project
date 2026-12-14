`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 12:50:09
// Design Name: 
// Module Name: tb_bw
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
module tb_bw;
reg signed[3:0]a;
reg signed[3:0]b;
reg clk;
reg rst_n;
wire[7:0]p;
baugh_wooley uut(
.p(p),
.a(a),
.b(b),
.clk(clk),
.rst_n(rst_n)
);
always #5 clk=~clk;
initial begin
clk=0;
rst_n=1'b0;
a=0;
b=0;
// WAIT for the FPGA's internal reset to release
#110; 
@(negedge clk);rst_n = 1'b1;
#110;
@(negedge clk);
a=-6; b=-3;
repeat(2) @(posedge clk);
 #1;
$display("Time=%0t | a=10 (signed -6) x b=13 (signed -3) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=7; b=5;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=7  (signed +7) x b=5  (signed +5) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=15;b=15;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=15 (signed -1) x b=15 (signed -1) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=8;b=8;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=8  (signed -8) x b=8  (signed -8) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=1;b=15;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=1  (signed +1) x b=15 (signed -1) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=2;b=13;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=2  (signed +2) x b=13 (signed -3) = %0d (%0d)", $time, p, $signed(p));
@(negedge clk);
a=5;b=4;
repeat(2) @(posedge clk);
#1;
$display("Time=%0t | a=5  (signed +5) x b=4  (signed +4) = %0d (%0d)", $time, p, $signed(p));
#20 $stop;
end
endmodule
