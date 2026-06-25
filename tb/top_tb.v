`timescale 1ns/1ps

module top_tb;

reg clk;
reg rst;

// Feature Map
reg signed [7:0]
x0,x1,x2,
x3,x4,x5,
x6,x7,x8;

// Kernel
reg signed [7:0]
w0,w1,w2,
w3,w4,w5,
w6,w7,w8;

wire signed [31:0] pool_out;

top uut(

.clk(clk),
.rst(rst),

.x0(x0),.x1(x1),.x2(x2),
.x3(x3),.x4(x4),.x5(x5),
.x6(x6),.x7(x7),.x8(x8),

.w0(w0),.w1(w1),.w2(w2),
.w3(w3),.w4(w4),.w5(w5),
.w6(w6),.w7(w7),.w8(w8),

.pool_out(pool_out)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("waveforms/top.vcd");
    $dumpvars(0, top_tb);

    clk = 0;
    rst = 1;

    #10;
    rst = 0;

    // 3x3 Input Feature Map
    x0=1; x1=2; x2=3;
    x3=4; x4=5; x5=6;
    x6=7; x7=8; x8=9;

    // All ones Kernel
    w0=1;  w1=1;  w2=1;
    w3=1;  w4=1;  w5=1;
    w6=1;  w7=1;  w8=1;

    #20;

    $display("--------------------------");
    $display("Inferra CNN Pipeline");
    $display("--------------------------");
    $display("Final Output = %d", pool_out);
    $display("--------------------------");

    #10;

    $finish;

end

endmodule
