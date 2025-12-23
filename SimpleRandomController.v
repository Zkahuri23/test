`define init  2'b00
`define s1    2'b01
`define s2    2'b10
`define s3    2'b11

module SimpleRandomController (
    input wire clk,
    input wire rst,
    input wire start_rnd,
    input wire co, 
    output reg shift_enable,
    output reg done_rnd 
);

reg [1:0] current_state;
reg [1:0] next_state;


always @(posedge clk or posedge rst) begin
    if (rst) begin
        current_state <= `init;
    end
    else begin
        current_state <= next_state;
    end
end

always @(*) begin

    next_state = current_state; 
    
    case (current_state)
        `init : begin
            if(start_rnd) next_state = `s1;
            else          next_state = `init;
        end
        `s1: begin
            if (start_rnd) next_state = `s1;
            else           next_state = `s2;
        end
        `s2: begin
            if (co)        next_state = `s3;
            else           next_state = `s2;
        end
        `s3: begin
            next_state = `init; 
        end
        default: next_state = `init;
    endcase
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        shift_enable <= 1'b0;
        done_rnd     <= 1'b0;
    end
    else begin
        shift_enable <= 1'b0;
        done_rnd     <= 1'b0;
        
        case (next_state) 
            `s2: shift_enable <= 1'b1;
            `s3: done_rnd     <= 1'b1;
        endcase
    end
end

endmodule