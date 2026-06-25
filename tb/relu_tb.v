`timescale 1ns/1ps

module relu_tb;

reg signed [31:0] in;
wire signed [31:0] out;

relu uut(
.in(in),
.out(out)
);

initial begin

$dumpfile("waveforms/relu.vcd");
$dumpvars(0,relu_tb);

in=-10;

#10;

$display("Input=%d Output=%d",in,out);

in=25;

#10;

$display("Input=%d Output=%d",in,out);

$finish;

end

endmodule
