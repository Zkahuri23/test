`timescale 1ns/1ns

module datapath_rand (
    input clk,
    input start_rnd,
    input rst,
    input en,
    input [5:0] seed,
    output co,
    output [1:0] rand
);

    wire [5:0] q;
    wire [2:0] count;

    lfsr_6bit register (clk,rst,start_rnd,en,seed,q,rand);

    counter_6 counter (clk,rst,en,count,co);

endmodule
