`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 15:48:40
// Design Name: 
// Module Name: tb_bw8_ex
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


module tb_bw8_ex;
reg signed[7:0]x,y;
reg clk;
reg rst_n;
wire[15:0]s;
wire signed[15:0]s_signed=s;
baugh_wooley_8 uut(
.s(s),
.x(x),
.y(y),
.clk(clk),
.rst_n(rst_n)
);
always #5 clk=~clk;
integer i, j;
integer errors = 0;
reg signed[15:0] expected;
initial begin
$timeformat(-9, 0, " ns", 10);
clk=0;
rst_n=1'b0;
x=8'sd0;
y=8'sd0;
repeat(4)@(posedge clk);
@(negedge clk);
rst_n=1'b1;
// Wait for any internal reset / power-up
#110;
@(negedge clk);
$display("=================================================");
$display(" Starting exhaustive 8x8 Baugh Wooley multiplier test");
$display("=================================================");
for (i = -128; i <= 127; i = i + 1) begin
    for (j = -128; j <= 127; j = j + 1) begin
// Apply new inputs on negedge (safe)
@(negedge clk);
x = i;
y = j;
// Wait 2 clock cycles for the registered output
repeat (2) @(posedge clk);
#1;// small delay so we sample after the FF updates
expected =$signed(x) * $signed(y);
if (s_signed !== expected) begin
$display("FAIL  @ %0t  |  %4d x %4d  got %6d (unsign=%3d, hex=8'h%02h)  expected %4d (unsign=%3d, hex=8'h%02h)",
           $time, $signed(x), $signed(y), s_signed, s, s, expected, expected[15:0], expected[15:0]);
errors = errors + 1;
end else begin
$display("PASS  @ %0t  |  %4d x %4d = %6d (unsign=%3d, hex=8'h%02h)",
           $time, $signed(x), $signed(y), s_signed, s, s);
end
end
end
$display("=================================================");
if (errors == 0)
$display(" SUCCESS: All 65536 cases passed!");
else
$display(" FAILED : %0d errors found", errors);
$display("=================================================");
#20 $finish;
end
endmodule
