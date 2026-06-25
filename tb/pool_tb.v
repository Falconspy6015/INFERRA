`timescale 1ns/1ps

module pool_tb;

reg signed [31:0] a,b,c,d;

wire signed [31:0] max_out;

pool uut(
.a(a),
.b(b),
.c(c),
.d(d),
.max_out(max_out)
);

initial begin

$dumpfile("waveforms/pool.vcd");
$dumpvars(0,pool_tb);

a=3;
b=9;
c=2;
d=7;

#10;

$display("Max=%d",max_out);

$finish;

end

endmodule
