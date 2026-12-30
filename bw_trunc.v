`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 15:34:24
// Design Name: 
// Module Name: bw_trunc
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
module bw_trunc #(parameter N=8, parameter T=4,
parameter[2*N-1:0] K=16)(
input clk,input rst_n,
input signed[N-1:0]x,input signed[N-1:0]y,
output reg signed[2*N-1:0]s
);
reg[N-1:0]xr,yr;
reg[2*N-1:0]acc,term;
integer i,j;
always@(*)begin
acc=K;
acc = acc + ({{(2*N-1){1'b0}}, 1'b1} << N);
acc = acc + ({{(2*N-1){1'b0}}, 1'b1} << (2*N-1));
for(i=0;i<N;i=i+1)begin
for(j=0;j<N;j=j+1)begin
if(i+j>=T)begin
term=0;
term[0] = (xr[i] & yr[j]) ^ ((i == N-1) != (j == N-1));
acc = acc + (term << (i + j));
end
end
end
end
always@(posedge clk or negedge rst_n)begin
if(!rst_n)begin
xr <= 0;
yr <= 0;
s  <= 0;
end else begin 
xr <= x; yr <= y; s <= acc; 
end
end
endmodule
