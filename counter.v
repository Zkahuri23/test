`timescale 1ns / 1ns

module param_counter #(
    parameter N = 8
) (
    input clk,
    rst,
    en,
    output reg [N-1:0] q,
    output co,
    output [1:0] sel
);
  assign co  = en && (q == {N{1'b1}});
  assign sel = {q[N-1], q[N-2]};
  always @(posedge clk) begin
    if (rst) q = {N{1'b0}};
    else if (en) q = q + 1'b1;
  end

endmodule
