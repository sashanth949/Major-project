`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 12:52:10
// Design Name: 
// Module Name: tb_bw_8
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
module tb_bw_8;

    reg  signed [7:0]  a, b;
    reg                clk;
    reg                rst_n;
    wire signed [15:0] p;

    bw_8 uut (
        .p     (p),
        .a     (a),
        .b     (b),
        .clk   (clk),
        .rst_n (rst_n)
    );

    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        rst_n = 0;
        a     = 0;
        b     = 0;

        #20;
        rst_n = 1;
        #20;

        apply_and_check(-6,   -3,   " -6 x -3 ");
        apply_and_check( 7,    5,   " +7 x +5 ");
        apply_and_check(-1,   -1,   " -1 x -1 ");
        apply_and_check(-128, -128, "-128 x -128");
        apply_and_check( 1,   -1,   " +1 x -1 ");
        apply_and_check( 2,   -3,   " +2 x -3 ");
        apply_and_check( 127, -128, "+127 x -128");
        apply_and_check( 5,    4,   " +5 x +4 ");
        apply_and_check( 0,    0,   "  0 x  0 ");
        apply_and_check(-128,  1,   "-128 x +1 ");
        apply_and_check( 127,  127, "+127 x +127");

        #50;
        $display("\n==== Simulation finished ====");
        $finish;
    end

    task apply_and_check;
        input signed [7:0]  ain, bin;
        input [80*8:1]      testname;
        reg   signed [15:0] exp_p;
        begin
            exp_p = ain * bin;

            @(negedge clk);
            a = ain;
            b = bin;

            // 4 clock cycles to match all pipeline stages in bw_8 + 4x4 blocks
            repeat (4) @(posedge clk);
            #1;

            if (p === exp_p)
                $display("PASS | %0s | a=%4d  b=%4d  -> p=%6d  (expected %6d)",
                         testname, ain, bin, p, exp_p);
            else
                $display("FAIL | %0s | a=%4d  b=%4d  -> p=%6d  (expected %6d)",
                         testname, ain, bin, p, exp_p);
        end
    endtask

endmodule
