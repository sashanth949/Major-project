`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 15:50:37
// Design Name: 
// Module Name: tb_bw_trunc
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
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 15:50:37
// Design Name: 
// Module Name: tb_bw_trunc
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
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 15:50:37
// Design Name: 
// Module Name: tb_bw_trunc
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
module tb_bw_trunc;
// Change only these two for each run (values are printed by gen_golden.py)
parameter T = 0;
parameter K = 0;

reg [8*32:1] memfile;
reg clk=0;
reg rst_n=0;
reg signed[7:0]x,y=0;
wire signed[15:0]s;
reg [15:0] gold [0:65535];
integer n, errors = 0;
bw_trunc #(.N(8), .T(T), .K(K)) dut (.clk(clk), .rst_n(rst_n), .x(x), .y(y), .s(s));
always#5 clk=~clk;
initial begin
$sformat(memfile, "golden_t%0d.mem", T);
$readmemh(memfile, gold);
repeat(2)@(negedge clk);
rst_n=1;
for(n=0;n<65536;n=n+1)begin
x = n[15:8]; y = n[7:0];
repeat(2)@(negedge clk);
if (s !== gold[n]) errors = errors + 1;
end
$display("T=%0d K=%0d : errors = %0d of 65536", T, K, errors);
$finish;
end
endmodule
