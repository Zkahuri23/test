`timescale 1ns / 1ns
module ConstantROM #(
    parameter ADDR_WIDTH = 6,
    parameter DATA_WIDTH = 8
) (
    input [ADDR_WIDTH-1:0] address,
    output reg [DATA_WIDTH-1:0] data_out
);

    reg [DATA_WIDTH-1:0] rom_memory [0:63];

    initial begin
        rom_memory[0]  = 8'h78; rom_memory[1]  = 8'h56; rom_memory[2]  = 8'hdb; rom_memory[3]  = 8'hee;
        rom_memory[4]  = 8'haf; rom_memory[5]  = 8'h2a; rom_memory[6]  = 8'h13; rom_memory[7]  = 8'h01;
        rom_memory[8]  = 8'hd8; rom_memory[9]  = 8'haf; rom_memory[10] = 8'hb1; rom_memory[11] = 8'hbe;
        rom_memory[12] = 8'h22; rom_memory[13] = 8'h93; rom_memory[14] = 8'h8e; rom_memory[15] = 8'h21;
        rom_memory[16] = 8'h62; rom_memory[17] = 8'h40; rom_memory[18] = 8'h51; rom_memory[19] = 8'haa;
        rom_memory[20] = 8'h5d; rom_memory[21] = 8'h53; rom_memory[22] = 8'h81; rom_memory[23] = 8'hc8;
        rom_memory[24] = 8'he6; rom_memory[25] = 8'hd6; rom_memory[26] = 8'h87; rom_memory[27] = 8'hed;
        rom_memory[28] = 8'h05; rom_memory[29] = 8'hf8; rom_memory[30] = 8'hd9; rom_memory[31] = 8'h8a;
        rom_memory[32] = 8'h42; rom_memory[33] = 8'h81; rom_memory[34] = 8'h22; rom_memory[35] = 8'h0c;
        rom_memory[36] = 8'h44; rom_memory[37] = 8'ha9; rom_memory[38] = 8'h60; rom_memory[39] = 8'h70;
        rom_memory[40] = 8'hc6; rom_memory[41] = 8'hfa; rom_memory[42] = 8'h85; rom_memory[43] = 8'h05;
        rom_memory[44] = 8'h39; rom_memory[45] = 8'he5; rom_memory[46] = 8'hf8; rom_memory[47] = 8'h65;
        rom_memory[48] = 8'h44; rom_memory[49] = 8'h97; rom_memory[50] = 8'ha7; rom_memory[51] = 8'h39;
        rom_memory[52] = 8'hc3; rom_memory[53] = 8'h92; rom_memory[54] = 8'h7d; rom_memory[55] = 8'hd1;
        rom_memory[56] = 8'h4f; rom_memory[57] = 8'he0; rom_memory[58] = 8'h14; rom_memory[59] = 8'ha1;
        rom_memory[60] = 8'h82; rom_memory[61] = 8'h35; rom_memory[62] = 8'hbb; rom_memory[63] = 8'h91;
    end

    always @(*) begin
        data_out = rom_memory[address];
    end

endmodule