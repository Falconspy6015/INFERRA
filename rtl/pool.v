module pool #(
    parameter DATA_WIDTH = 32
)(
    input signed [DATA_WIDTH-1:0] a,
    input signed [DATA_WIDTH-1:0] b,
    input signed [DATA_WIDTH-1:0] c,
    input signed [DATA_WIDTH-1:0] d,

    output reg signed [DATA_WIDTH-1:0] max_out
);

always @(*) begin

    max_out = a;

    if(b > max_out)
        max_out = b;

    if(c > max_out)
        max_out = c;

    if(d > max_out)
        max_out = d;

end

endmodule
