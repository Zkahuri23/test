module HalfMultiplier (
    input  [7:0] data_in,
    output [7:0] data_out
);

    wire [3:0] high_nibble;
    wire [3:0] low_nibble;

    assign high_nibble = data_in[7:4];
    assign low_nibble  = data_in[3:0];

    assign data_out = high_nibble * low_nibble;

endmodule