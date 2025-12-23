`timescale 1ns / 1ns

module mux #(parameter N = 32)(
    input sel,
    input [N-1:0] inp_1,
    input [N-1:0] inp_2,
    output [N-1:0] out
);

    assign out = (sel) ? inp_2 : inp_1;

endmodule
