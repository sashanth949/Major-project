`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 13:04:37
// Design Name: 
// Module Name: mult_ref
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

(*use_dsp="no"*)
module mult_ref #(parameter N=8)(
input clk,input rst_n,
input signed [N-1:0] x, input signed [N-1:0] y,
output reg signed [2*N-1:0] s);
reg signed[N-1:0]xr,yr;
always@(posedge clk or negedge rst_n)begin
if (!rst_n) begin xr <= 0; yr <= 0; s <= 0; end
else        begin xr <= x; yr <= y; s <= xr * yr; end
end
endmodule
