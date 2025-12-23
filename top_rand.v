`timescale 1ns/1ns
module top_rand(input clk , rst , start_md,input [5:0]seed , output done_md , output [1:0] rand );
    wire en;
    wire co;
    datapath_rand dp(clk , start_md , rst , en   , seed , co , rand);
    SimpleRandomController cnt(clk,rst,start_md,co,en,done_md );

endmodule