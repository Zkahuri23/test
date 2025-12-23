`timescale 1ns/1ns

module hash_datapth #(
    parameter N = 8
)(
    input clk, rst,
    input sel_A, sel_B, sel_C, sel_D,
    input en_up_cnt, en_reg,
    input [1:0] rnd,
    input [31:0] msg,
    input [N-1:0] a0, b0, c0, d0,
    output co_up_cnt, 
    output [5:0] cnt,
    output [N-1:0] out_reg_A, out_reg_B, out_reg_C, out_reg_D
);


    wire [N-1:0] out_A, out_B, out_C, out_D;
    wire [N-1:0] out_alu, adder_out, out_mult;
    wire [7:0] data_out, data_out_msg, sum_b;
    wire [1:0] sel_alu;

    mux #(N) mux_A (sel_A, a0, out_reg_D, out_A);
    mux #(N) mux_B (sel_B, b0, sum_b, out_B);
    mux #(N) mux_C (sel_C, c0, out_reg_B, out_C);
    mux #(N) mux_D (sel_D, d0, out_reg_C, out_D);


    register_file #(N) reg_A (en_reg, clk, rst, out_A, out_reg_A);
    register_file #(N) reg_B (en_reg, clk, rst, out_B, out_reg_B);
    register_file #(N) reg_C (en_reg, clk, rst, out_C, out_reg_C);
    register_file #(N) reg_D (en_reg, clk, rst, out_D, out_reg_D);

    
    param_counter #(6) up_cnt (clk, rst, en_up_cnt, cnt, co_up_cnt, sel_alu);
    HashALU #(8) alu (out_reg_A, out_reg_B, out_reg_C, out_reg_D, sel_alu, out_alu);


    ConstantROM #(6,8) rom (cnt, data_out);
    param_adder_4 #(8) adder (out_alu, data_out_msg, data_out, out_reg_A, adder_out);
    m_rnd mrand (rnd, msg, data_out_msg);
    Adder32 adder_2 (out_reg_B, out_mult, sum_b);

    HalfMultiplier mult(adder_out,out_mult);

endmodule
