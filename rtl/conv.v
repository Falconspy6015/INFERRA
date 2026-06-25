module conv #(
    parameter DATA_WIDTH = 8,
    parameter ACC_WIDTH  = 32
)(
    input clk,
    input rst,

    // 3×3 Input Feature Map
    input signed [DATA_WIDTH-1:0] x0,
    input signed [DATA_WIDTH-1:0] x1,
    input signed [DATA_WIDTH-1:0] x2,
    input signed [DATA_WIDTH-1:0] x3,
    input signed [DATA_WIDTH-1:0] x4,
    input signed [DATA_WIDTH-1:0] x5,
    input signed [DATA_WIDTH-1:0] x6,
    input signed [DATA_WIDTH-1:0] x7,
    input signed [DATA_WIDTH-1:0] x8,

    // Kernel
    input signed [DATA_WIDTH-1:0] w0,
    input signed [DATA_WIDTH-1:0] w1,
    input signed [DATA_WIDTH-1:0] w2,
    input signed [DATA_WIDTH-1:0] w3,
    input signed [DATA_WIDTH-1:0] w4,
    input signed [DATA_WIDTH-1:0] w5,
    input signed [DATA_WIDTH-1:0] w6,
    input signed [DATA_WIDTH-1:0] w7,
    input signed [DATA_WIDTH-1:0] w8,

    output reg signed [ACC_WIDTH-1:0] conv_out
);

always @(posedge clk) begin

    if(rst)

        conv_out <= 0;

    else

        conv_out <=
              x0*w0
            + x1*w1
            + x2*w2
            + x3*w3
            + x4*w4
            + x5*w5
            + x6*w6
            + x7*w7
            + x8*w8;

end

endmodule
