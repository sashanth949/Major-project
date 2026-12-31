`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 09:13:00
// Design Name: 
// Module Name: tb_bw_trunc_n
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



// Self-checking testbench for bw_trunc at any width (needs T < N). No .mem file needed.
module tb_bw_trunc_n;
// Change only these three for each run
parameter N = 16;
parameter T = 8;
parameter K = 512;

localparam TESTS = 20000;

reg clk = 0;
reg rst_n = 0;
reg signed [N-1:0] x = 0, y = 0;
wire signed [2*N-1:0] s;
integer n, a, b, errors = 0, checked = 0;
reg signed [N-1:0] corner [0:4];

bw_trunc #(.N(N), .T(T), .K(K)) dut (.clk(clk), .rst_n(rst_n), .x(x), .y(y), .s(s));

always #5 clk = ~clk;

// Reference: exact product, minus the dropped partial-product bits, plus K
function [2*N-1:0] expected(input signed [N-1:0] p, input signed [N-1:0] q);
    integer i, j;
    reg signed [2*N-1:0] r;
    begin
        r = p * q;
        for (i = 0; i < T; i = i + 1)
            for (j = 0; i + j < T; j = j + 1)
                if (p[i] & q[j]) r = r - (1 << (i + j));
        expected = r + K;
    end
endfunction

task check(input signed [N-1:0] p, input signed [N-1:0] q);
    begin
        x = p; y = q;
        repeat (2) @(negedge clk);
        checked = checked + 1;
        if (s !== expected(p, q)) errors = errors + 1;
    end
endtask

initial begin
    corner[0] = 0;
    corner[1] = 1;
    corner[2] = -1;
    corner[3] = {1'b0, {(N-1){1'b1}}};   // largest positive
    corner[4] = {1'b1, {(N-1){1'b0}}};   // most negative
    repeat (2) @(negedge clk);
    rst_n = 1;
    for (a = 0; a < 5; a = a + 1)
        for (b = 0; b < 5; b = b + 1)
            check(corner[a], corner[b]);
    for (n = 0; n < TESTS; n = n + 1)
        check($urandom, $urandom);
    $display("N=%0d T=%0d K=%0d : errors = %0d of %0d", N, T, K, errors, checked);
    $finish;
end
endmodule
