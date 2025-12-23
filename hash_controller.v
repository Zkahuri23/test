`timescale 1ns/1ns
`define init 4'b0000
`define s1 4'b0001
`define s2 4'b0010
`define s5 4'b0101
`define s6 4'b0110
`define s7 4'b0111
`define s8 4'b1000

module hash_controller(
    input clk, rst, co, done_rnd, start,
    output reg sel_A, sel_B, sel_C, sel_D, start_rnd, done, en_reg, en_cnt_up
);

    reg [3:0] ps, ns;

    always @(posedge clk or posedge rst) begin
        if (rst)
            ps <= `init;
        else 
            ps <= ns;
    end

    always @(ps, start, done_rnd, co) begin
        case(ps)
            `init : begin
                if(start) ns = `s1;
                else      ns = `init;
            end
            `s1 : begin 
                ns = `s2;
            end 
            `s2 : begin 
                if(done_rnd)
                    ns = `s5;
                else 
                    ns = `s2;
            end 
            `s5: begin 
                if(co)
                    ns = `s7;
                else 
                    ns = `s6;
            end
            `s6: begin
                ns = `s2;
            end
            `s7: begin 
                ns = `s8;
            end
            `s8: begin 
                if(start)
                    ns = `s1;
                else
                    ns = `s8;
            end
            default: ns = `init;
        endcase
    end

    always @(*) begin
        start_rnd = 0; done = 0; en_reg = 0; en_cnt_up = 0;
        sel_A = 0; sel_B = 0; sel_C = 0; sel_D = 0; 

        case(ps)
            `s1 : begin 
                sel_A = 0; sel_B = 0; sel_C = 0; sel_D = 0;
                en_reg = 1;
                start_rnd = 1;
            end 
            `s2 : ;
            `s5: begin 
                sel_A = 1; sel_B = 1; sel_C = 1; sel_D = 1;
                en_reg = 1;
                en_cnt_up = 1;
            end
            `s6: begin
                start_rnd = 1;
            end
            `s7: begin 
                done = 1;
            end
            `s8: ;
        endcase
    end
    
endmodule