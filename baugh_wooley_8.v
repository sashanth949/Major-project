`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 07:21:16
// Design Name: 
// Module Name: baugh_wooley_8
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
module baugh_wooley_8(s,x,y,clk,rst_n);
output reg signed [15:0]s;
input signed[7:0]x,y;
input clk,rst_n;
wire[42:1]sum;
wire[55:0]c;
wire[63:1]p;
wire unused_cout;
reg[7:0]x_r,y_r;
wire signed[15:0]s_reg;
always@(posedge clk or negedge rst_n)begin
if(!rst_n)begin
x_r<=8'b0;
y_r<=8'b0;
s<=16'b0;
end else begin
x_r<=x;
y_r<=y;
s<=s_reg;
end
end
assign s_reg[0]=(x_r[0]&y_r[0]);
assign p[1]=(x_r[1]&y_r[0]);
assign p[2]=x_r[2]&y_r[0];
assign p[3]=x_r[3]&y_r[0];
assign p[4]=x_r[4]&y_r[0];
assign p[5]=x_r[5]&y_r[0];
assign p[6]=x_r[6]&y_r[0];
assign p[7]=~(x_r[7]&y_r[0]);
assign p[8]=x_r[0]&y_r[1];
assign p[9]=x_r[1]&y_r[1];
assign p[10]=x_r[2]&y_r[1];
assign p[11]=x_r[3]&y_r[1];
assign p[12]=x_r[4]&y_r[1];
assign p[13]=x_r[5]&y_r[1];
assign p[14]=x_r[6]&y_r[1];
assign p[15]=~(x_r[7]&y_r[1]);
assign p[16]=x_r[0]&y_r[2];
assign p[17]=x_r[1]&y_r[2];
assign p[18]=x_r[2]&y_r[2];
assign p[19]=x_r[3]&y_r[2];
assign p[20]=x_r[4]&y_r[2];
assign p[21]=x_r[5]&y_r[2];
assign p[22]=x_r[6]&y_r[2];
assign p[23]=~(x_r[7]&y_r[2]);
assign p[24]=x_r[0]&y_r[3];
assign p[25]=x_r[1]&y_r[3];
assign p[26]=x_r[2]&y_r[3];
assign p[27]=x_r[3]&y_r[3];
assign p[28]=x_r[4]&y_r[3];
assign p[29]=x_r[5]&y_r[3];
assign p[30]=x_r[6]&y_r[3];
assign p[31]=~(x_r[7]&y_r[3]);
assign p[32]=x_r[0]&y_r[4];
assign p[33]=x_r[1]&y_r[4];
assign p[34]=x_r[2]&y_r[4];
assign p[35]=x_r[3]&y_r[4];
assign p[36]=x_r[4]&y_r[4];
assign p[37]=x_r[5]&y_r[4];
assign p[38]=x_r[6]&y_r[4];
assign p[39]=~(x_r[7]&y_r[4]);
assign p[40]=x_r[0]&y_r[5];
assign p[41]=x_r[1]&y_r[5];
assign p[42]=x_r[2]&y_r[5];
assign p[43]=x_r[3]&y_r[5];
assign p[44]=x_r[4]&y_r[5];
assign p[45]=x_r[5]&y_r[5];
assign p[46]=x_r[6]&y_r[5];
assign p[47]=~(x_r[7]&y_r[5]);
assign p[48]=x_r[0]&y_r[6];
assign p[49]=x_r[1]&y_r[6];
assign p[50]=x_r[2]&y_r[6];
assign p[51]=x_r[3]&y_r[6];
assign p[52]=x_r[4]&y_r[6];
assign p[53]=x_r[5]&y_r[6];
assign p[54]=x_r[6]&y_r[6];
assign p[55]=~(x_r[7]&y_r[6]);
assign p[56]=~(x_r[0]&y_r[7]);
assign p[57]=~(x_r[1]&y_r[7]);
assign p[58]=~(x_r[2]&y_r[7]);
assign p[59]=~(x_r[3]&y_r[7]);
assign p[60]=~(x_r[4]&y_r[7]);
assign p[61]=~(x_r[5]&y_r[7]);
assign p[62]=~(x_r[6]&y_r[7]);
assign p[63]=x_r[7]&y_r[7];
ha ha1(s_reg[1],c[0],p[1],p[8]);
ha ha2(sum[1],c[1],p[2],p[9]);
ha ha3(sum[2],c[2],p[3],p[10]);
ha ha4(sum[3],c[3],p[4],p[11]);
ha ha5(sum[4],c[4],p[5],p[12]);
ha ha6(sum[5],c[5],p[6],p[13]);
ha ha7(sum[6],c[6],p[7],p[14]);
fa fa1(s_reg[2],c[7],p[16],sum[1],c[0]);
fa fa2(sum[7],c[8],p[17],sum[2],c[1]);
fa fa3(sum[8],c[9],p[18],sum[3],c[2]);
fa fa4(sum[9],c[10],p[19],sum[4],c[3]);
fa fa5(sum[10],c[11],p[20],sum[5],c[4]);
fa fa6(sum[11],c[12],p[21],sum[6],c[5]);
fa fa7(sum[12],c[13],p[22],p[15],c[6]);
fa fa8(s_reg[3],c[14],p[24],sum[7],c[7]);
fa fa9(sum[13],c[15],p[25],sum[8],c[8]);
fa fa10(sum[14],c[16],p[26],sum[9],c[9]);
fa fa11(sum[15],c[17],p[27],sum[10],c[10]);
fa fa12(sum[16],c[18],p[28],sum[11],c[11]);
fa fa13(sum[17],c[19],p[29],sum[12],c[12]);
fa fa14(sum[18],c[20],p[30],p[23],c[13]);
fa fa15(s_reg[4],c[21],p[32],sum[13],c[14]);
fa fa16(sum[19],c[22],p[33],sum[14],c[15]);
fa fa17(sum[20],c[23],p[34],sum[15],c[16]);
fa fa18(sum[21],c[24],p[35],sum[16],c[17]);
fa fa19(sum[22],c[25],p[36],sum[17],c[18]);
fa fa20(sum[23],c[26],p[37],sum[18],c[19]);
fa fa21(sum[24],c[27],p[38],p[31],c[20]);
fa fa22(s_reg[5],c[28],p[40],sum[19],c[21]);
fa fa23(sum[25],c[29],p[41],sum[20],c[22]);
fa fa24(sum[26],c[30],p[42],sum[21],c[23]);
fa fa25(sum[27],c[31],p[43],sum[22],c[24]);
fa fa26(sum[28],c[32],p[44],sum[23],c[25]);
fa fa27(sum[29],c[33],p[45],sum[24],c[26]);
fa fa28(sum[30],c[34],p[46],p[39],c[27]);
fa fa29(s_reg[6],c[35],p[48],sum[25],c[28]);
fa fa30(sum[31],c[36],p[49],sum[26],c[29]);
fa fa31(sum[32],c[37],p[50],sum[27],c[30]);
fa fa32(sum[33],c[38],p[51],sum[28],c[31]);
fa fa33(sum[34],c[39],p[52],sum[29],c[32]);
fa fa34(sum[35],c[40],p[53],sum[30],c[33]);
fa fa35(sum[36],c[41],p[54],p[47],c[34]);
fa fa36(s_reg[7],c[42],p[56],sum[31],c[35]);
fa fa37(sum[37],c[43],p[57],sum[32],c[36]);
fa fa38(sum[38],c[44],p[58],sum[33],c[37]);
fa fa39(sum[39],c[45],p[59],sum[34],c[38]);
fa fa40(sum[40],c[46],p[60],sum[35],c[39]);
fa fa41(sum[41],c[47],p[61],sum[36],c[40]);
fa fa42(sum[42],c[48],p[62],p[55],c[41]);
fa fa43(s_reg[8],c[49],1'b1,sum[37],c[42]);
fa fa44(s_reg[9],c[50],sum[38],c[43],c[49]);
fa fa45(s_reg[10],c[51],sum[39],c[44],c[50]);
fa fa46(s_reg[11],c[52],sum[40],c[45],c[51]);
fa fa47(s_reg[12],c[53],sum[41],c[46],c[52]);
fa fa48(s_reg[13],c[54],sum[42],c[47],c[53]);
fa fa49(s_reg[14],c[55],p[63],c[48],c[54]);
ha ha8(s_reg[15],unused_cout,1'b1,c[55]);
endmodule
