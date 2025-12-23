`timescale 1ns/1ns
module top(
    input clk, rst, start,
    input [7:0] a0, b0, c0, d0,
    input [31:0] msg,
    output done, 
    output [7:0] A, B, C, D, 
    output [31:0] digest
);
    wire start_rnd , done_rnd;
    wire[1:0]rand;
    wire [5:0]seed;
    top_rand rand_top(clk , rst , start_rnd,seed , done_rnd , rand );
    top_hash hash_top(clk , rst , start , done_rnd,rand ,msg , a0, b0,c0,d0,  start_rnd , done ,  A ,  B , C, D , seed , digest);
endmodule