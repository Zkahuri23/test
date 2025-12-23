module lfsr_6bit(
    input clk,
    input reset,
    input start, 
    input en,
    input [5:0] seed,
    output reg [5:0] q,
    output reg [1:0] rand_out
);

    wire feedback;
    assign feedback = q[5] ^ q[3] ^ q[1];

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            q <= 6'b000000; 
            rand_out <= 2'b00;
        end 
        else if (start) begin
            q <= seed;
        end 
        else if (en) begin
            q = {q[4:0], feedback};
            rand_out = {q[5], q[4]};
        end
    end

endmodule