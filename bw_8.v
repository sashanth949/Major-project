`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 12:42:39
// Design Name: 
// Module Name: bw_8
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
module bw_8(p,a,b,clk,rst_n);
output reg signed [15:0] p;
input signed [7:0] a,b;
input clk;
input rst_n;
wire signed [7:0] m0, m1, m2, m3;
    // Four 4x4 Baugh-Wooley multiplier instances (2 cycles latency each)
baugh_wooley M0 (.p(m0), .a(a[3:0]), .b(b[3:0]), .clk(clk), .rst_n(rst_n));
baugh_wooley M1 (.p(m1), .a(a[7:4]), .b(b[3:0]), .clk(clk), .rst_n(rst_n));
baugh_wooley M2 (.p(m2), .a(a[3:0]), .b(b[7:4]), .clk(clk), .rst_n(rst_n));
baugh_wooley M3 (.p(m3), .a(a[7:4]), .b(b[7:4]), .clk(clk), .rst_n(rst_n));
reg signed [3:0] al_d1, al_d2;
reg signed [3:0] ah_d1, ah_d2;
reg signed [3:0] bl_d1, bl_d2;
reg signed [3:0] bh_d1, bh_d2;
reg a3_d1, a3_d2;
reg b3_d1, b3_d2;
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
al_d1 <= 4'sd0; al_d2 <= 4'sd0;
ah_d1 <= 4'sd0; ah_d2 <= 4'sd0;
bl_d1 <= 4'sd0; bl_d2 <= 4'sd0;
bh_d1 <= 4'sd0; bh_d2 <= 4'sd0;
a3_d1 <= 1'b0;  a3_d2 <= 1'b0;
b3_d1 <= 1'b0;  b3_d2 <= 1'b0;
end else begin
al_d1 <= a[3:0]; al_d2 <= al_d1;
ah_d1 <= a[7:4]; ah_d2 <= ah_d1;
bl_d1 <= b[3:0]; bl_d2 <= bl_d1;
bh_d1 <= b[7:4]; bh_d2 <= bh_d1;
a3_d1 <= a[3];   a3_d2 <= a3_d1;
b3_d1 <= b[3];   b3_d2 <= b3_d1;
end
end
wire signed [15:0] M0_s = {{8{m0[7]}}, m0};
wire signed [15:0] M1_s = {{8{m1[7]}}, m1};
wire signed [15:0] M2_s = {{8{m2[7]}}, m2};
wire signed [15:0] M3_s = {{8{m3[7]}}, m3};
    // Unsigned extensions for lower nibbles (0..15)
wire signed [15:0] AL_u = {12'b0, al_d2};
wire signed [15:0] BL_u = {12'b0, bl_d2};
// Signed extensions for upper nibbles (-8..7)
wire signed [15:0] AH_s = {{12{ah_d2[3]}}, ah_d2};
wire signed [15:0] BH_s = {{12{bh_d2[3]}}, bh_d2};
// a_L * b_L = M0 + 16*b3*a_L + 16*a3*b_L - 256*(a3 & b3)
wire signed [15:0] T0 =
        M0_s
        + (b3_d2 ? (AL_u <<< 4) : 16'sd0)
        + (a3_d2 ? (BL_u <<< 4) : 16'sd0)
        - ((a3_d2 && b3_d2) ? 16'sd256 : 16'sd0);
// (a_H * b_L) << 4 = (M1 << 4) + (b3 ? (a_H << 8) : 0)
wire signed [15:0] T1 =
        (M1_s <<< 4)
        + (b3_d2 ? (AH_s <<< 8) : 16'sd0);
// (a_L * b_H) << 4 = (M2 << 4) + (a3 ? (b_H << 8) : 0)
wire signed [15:0] T2 =
        (M2_s <<< 4)
        + (a3_d2 ? (BH_s <<< 8) : 16'sd0);
// (a_H * b_H) << 8
wire signed [15:0] T3 = M3_s <<< 8;
wire signed [15:0] p_comb = T0 + T1 + T2 + T3;
always @(posedge clk or negedge rst_n) begin
if (!rst_n)
p <= 16'sd0;
else
p <= p_comb;
end
endmodule
