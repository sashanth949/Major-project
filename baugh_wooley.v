`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 11:59:02
// Design Name: 
// Module Name: baugh_wooley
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
module baugh_wooley(p,a,b,clk,rst_n);
output reg[7:0]p;
input signed[3:0]a;
input signed[3:0]b;
input clk;
input rst_n;
reg[3:0]a_r,b_r;
wire[8:1]s;
wire[13:0]c;
wire[14:0]x;
wire[7:0]p_c;
wire unused_cout;
always@(posedge clk or negedge rst_n)begin
if(!rst_n)begin
a_r<=4'b0;
b_r<=4'b0;
p<=8'b0;
end else begin
a_r<=a;
b_r<=b;
p<=p_c;
end
end
assign p_c[0]=(a_r[0]&b_r[0]);
assign x[0]=(a_r[1]&b_r[0]);
assign x[1]=(a_r[0]&b_r[1]);
assign x[2]=(a_r[0]&b_r[2]);
assign x[3]=(a_r[1]&b_r[1]);
assign x[4]=(a_r[1]&b_r[2]);
assign x[5]=((~(a_r[0]))&b_r[3]);
assign x[6]=(a_r[2]&b_r[0]);
assign x[7]=(a_r[2]&b_r[1]);
assign x[8]=(a_r[3]&(~(b_r[1])));
assign x[9]=(a_r[2]&b_r[2]);
assign x[10]=(a_r[3]&(~(b_r[0])));
assign x[11]=((~(a_r[1]))&b_r[3]);
assign x[12]=((~(a_r[2]))&b_r[3]);
assign x[13]=(a_r[3]&((~b_r[2])));
assign x[14]=(a_r[3]&b_r[3]);
ha ha1(p_c[1],c[0],x[0],x[1]);
ha ha2(s[1],c[1],x[2],x[3]);
fa fa1(p_c[2],c[2],s[1],c[0],x[6]);
ha ha3(s[2],c[3],x[4],x[5]);
fa fa2(s[3],c[4],s[2],c[1],x[7]);
fa fa3(s[4],c[5],s[3],c[2],x[10]);
fa fa4(p_c[3],c[6],s[4],a_r[3],b_r[3]);
fa fa5(s[5],c[7],x[9],c[3],x[8]);
fa fa6(s[6],c[8],s[5],c[4],x[11]);
fa fa7(p_c[4],c[9],s[6],c[5],c[6]);
fa fa8(s[7],c[10],x[13],c[7],x[12]);
fa fa9(p_c[5],c[11],s[7],c[8],c[9]);
fa fa10(s[8],c[12],(~(a_r[3])),(~(b_r[3])),x[14]);
fa fa11(p_c[6],c[13],s[8],c[10],c[11]);
fa fa12(p_c[7],unused_cout,1'b1,c[12],c[13]);
endmodule

