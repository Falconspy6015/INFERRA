module top(

input clk,
input rst,

input signed [7:0]
x0,x1,x2,
x3,x4,x5,
x6,x7,x8,

input signed [7:0]
w0,w1,w2,
w3,w4,w5,
w6,w7,w8,

output signed [31:0] pool_out

);

wire signed [31:0] conv_out;
wire signed [31:0] relu_out;

conv conv_inst(

.clk(clk),
.rst(rst),

.x0(x0),.x1(x1),.x2(x2),
.x3(x3),.x4(x4),.x5(x5),
.x6(x6),.x7(x7),.x8(x8),

.w0(w0),.w1(w1),.w2(w2),
.w3(w3),.w4(w4),.w5(w5),
.w6(w6),.w7(w7),.w8(w8),

.conv_out(conv_out)

);

relu relu_inst(

.in(conv_out),

.out(relu_out)

);

pool pool_inst(

.a(relu_out),
.b(0),
.c(0),
.d(0),

.max_out(pool_out)

);

endmodule
