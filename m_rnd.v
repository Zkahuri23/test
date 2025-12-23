`timescale 1ns/1ns
module m_rnd(
    input [1:0] rnd,
    input [31:0] msg,
    output reg [7:0] msg_rnd  
);

    always @(rnd) begin
        case(rnd)
            2'b00: msg_rnd = msg[31:24];
            2'b01: msg_rnd = msg[23:16];
            2'b10: msg_rnd = msg[15:8];
            2'b11: msg_rnd = msg[7:0];
            default: msg_rnd = 8'b0; 
        endcase
    end

endmodule
