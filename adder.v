`timescale 1ns / 1ns

module param_adder_4 #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] a,b , c ,d,
    output [WIDTH-1:0] sum
);
  assign sum = a + b + c + d;
endmodule
