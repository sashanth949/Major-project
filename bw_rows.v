`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 15:22:50
// Design Name: 
// Module Name: bw_rows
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

// Row-wise signed modified Baugh-Wooley multiplier with column truncation.
// Same ports and parameters as bw_trunc. Latency: 2 clocks.
module bw_rows #(parameter N = 8, parameter T = 4,
                 parameter [2*N-1:0] K = 16) (
    input clk, input rst_n,
    input signed [N-1:0] x, input signed [N-1:0] y,
    output reg signed [2*N-1:0] s
);
    localparam W = 2*N;
    // Baugh-Wooley ones plus the truncation correction
    localparam [W-1:0] CONST = ({{(W-1){1'b0}}, 1'b1} << N)
                             + ({{(W-1){1'b0}}, 1'b1} << (W-1)) + K;
    reg [N-1:0] xr, yr;
    wire [W-1:0] row [0:N-1];

    genvar i, j;
    generate
        for (j = 0; j < N; j = j + 1) begin : g_row
            for (i = 0; i < W; i = i + 1) begin : g_col
                if (i >= j && i < j + N && i >= T) begin : g_pp
                    assign row[j][i] = (xr[i-j] & yr[j]) ^ ((i-j == N-1) != (j == N-1));
                end else begin : g_zero
                    assign row[j][i] = 1'b0;
                end
            end
        end
    endgenerate

    // balanced adder tree (written for N = 8)
    wire [W-1:0] a0 = row[0] + row[1], a1 = row[2] + row[3];
    wire [W-1:0] a2 = row[4] + row[5], a3 = row[6] + row[7];
    wire [W-1:0] total = ((a0 + a1) + (a2 + a3)) + CONST;

    always @(posedge clk or negedge rst_n)
        if (!rst_n) begin xr <= 0; yr <= 0; s <= 0; end
        else        begin xr <= x; yr <= y; s <= total; end
endmodule
