`timescale 1ns / 1ns
module register_file #(
    parameter N = 32
) (
    input en,
    clk,
    rst,
    input [N - 1 : 0] inp,
    output reg [N -1 : 0] out
);
  always @(posedge clk) begin
    if (rst) begin
      out = {N{1'b0}};
    end else if (en) begin
      out = inp;
    end
  end
endmodule
