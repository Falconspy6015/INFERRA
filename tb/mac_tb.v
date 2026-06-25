`timescale 1ns/1ps

module mac_tb;

reg clk;
reg rst;

reg signed [7:0] a;
reg signed [7:0] b;

reg signed [31:0] acc_in;

wire signed [31:0] acc_out;

mac uut(
    .clk(clk),
    .rst(rst),
    .a(a),
    .b(b),
    .acc_in(acc_in),
    .acc_out(acc_out)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waveforms/mac.vcd");
    $dumpvars(0, mac_tb);

    clk = 0;
    rst = 1;

    a = 0;
    b = 0;
    acc_in = 0;

    #10;

    rst = 0;

    a = 3;
    b = 4;
    acc_in = 0;

    #10;

    a = 5;
    b = 2;
    acc_in = acc_out;

    #10;

    a = -2;
    b = 6;
    acc_in = acc_out;

    #20;

    $finish;

end

endmodule
