`timescale 1ns/1ns
module top_hash(
    input clk, rst, start, done_rnd, 
    input [1:0] rnd, 
    input [31:0] msg,
    input [7:0] a0, b0, c0, d0,
    output start_rnd, done, 
    output [7:0] A, B, C, D,
    output [5:0] cnt,
    output [31:0] digest
);
    wire sel_A, sel_B, sel_C, sel_D, en_up_cnt, en_down_cnt, en_reg;
    wire load_down_cnt, load_rotate, co_up_cnt, co_down_cnt;
    
    assign digest = {A, B, C, D};


    hash_datapth#(8) hash_dp( 
        clk, rst, sel_A, sel_B, sel_C, sel_D,
        en_up_cnt, en_reg, rnd, msg, a0, b0, c0, d0, co_up_cnt,
        cnt, A, B, C, D
    ); 

    hash_controller hash_cnt(
        clk, rst, co_up_cnt, done_rnd, start,
        sel_A, sel_B, sel_C, sel_D, start_rnd, done, en_reg,
        en_up_cnt
    );
endmodule
