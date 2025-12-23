`timescale 1ns / 1ns

module tb_top;

    reg clk;
    reg rst;
    reg start;
    reg [7:0] a0, b0, c0, d0;
    reg [31:0] msg;

    wire done;
    wire [7:0] A, B, C, D;
    wire [31:0]digest;

    top dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .a0(a0),
        .b0(b0),
        .c0(c0),
        .d0(d0),
        .msg(msg),
        .done(done),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .digest(digest)
    );

    initial begin
        clk = 0;
        forever #2 clk = ~clk; 
    end

    initial begin
        rst = 1;
        start = 0;

        msg = 32'h3761eded;

        a0 = 8'h01;
        b0 = 8'h89;
        c0 = 8'hfe;
        d0 = 8'h76;

        #8 rst = 0;

        #4 start = 1;
        #4 start = 0;

        #7000 ;
        msg =32'hdf01f0b7;
        #4 start = 1;
        #4 start = 0;
        #7000 $stop;

    end

endmodule

