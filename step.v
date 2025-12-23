`timescale 1ns/1ns
module StepROM (input[5:0] address,output reg  [31:0] data_out);

    reg [31:0] step_rom [0:63];

    initial begin
        step_rom[ 0] =  7;  step_rom[ 1] = 12; step_rom[ 2] = 17; step_rom[ 3] = 22;
        step_rom[ 4] =  7;  step_rom[ 5] = 12; step_rom[ 6] = 17; step_rom[ 7] = 22;
        step_rom[ 8] =  7;  step_rom[ 9] = 12; step_rom[10] = 17; step_rom[11] = 22;
        step_rom[12] =  7;  step_rom[13] = 12; step_rom[14] = 17; step_rom[15] = 22;

        step_rom[16] =  5;  step_rom[17] =  9; step_rom[18] = 14; step_rom[19] = 20;
        step_rom[20] =  5;  step_rom[21] =  9; step_rom[22] = 14; step_rom[23] = 20;
        step_rom[24] =  5;  step_rom[25] =  9; step_rom[26] = 14; step_rom[27] = 20;
        step_rom[28] =  5;  step_rom[29] =  9; step_rom[30] = 14; step_rom[31] = 20;

        step_rom[32] =  4;  step_rom[33] = 11; step_rom[34] = 16; step_rom[35] = 23;
        step_rom[36] =  4;  step_rom[37] = 11; step_rom[38] = 16; step_rom[39] = 23;
        step_rom[40] =  4;  step_rom[41] = 11; step_rom[42] = 16; step_rom[43] = 23;
        step_rom[44] =  4;  step_rom[45] = 11; step_rom[46] = 16; step_rom[47] = 23;

        step_rom[48] =  6;  step_rom[49] = 10; step_rom[50] = 15; step_rom[51] = 21;
        step_rom[52] =  6;  step_rom[53] = 10; step_rom[54] = 15; step_rom[55] = 21;
        step_rom[56] =  6;  step_rom[57] = 10; step_rom[58] = 15; step_rom[59] = 21;
        step_rom[60] =  6;  step_rom[61] = 10; step_rom[62] = 15; step_rom[63] = 21;
    end

    always @(address) begin
        data_out = step_rom[address];
    end

endmodule
