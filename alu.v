`timescale 1ns / 1ns
module HashALU #(
    parameter N = 32
) (
    input [N-1:0] A,
    input [N-1:0] B,
    input [N-1:0] C,
    input [N-1:0] D,
    input [1:0] select,
    output reg [N-1:0] F
);

  always @(select, A, B, C, D) begin
    case (select)
      2'b00: begin
        F = (B & C) | ((~B) & D);
      end

      2'b01: begin

        F = (D & B) | ((~D) & C);
      end

      2'b10: begin
        F = B ^ C ^ D;
      end

      2'b11: begin
        F = C ^ (B | (~D));
      end

      default: begin
        F = {N{1'b0}};
      end
    endcase
  end

endmodule
