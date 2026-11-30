module ripple_adder #(
    parameter WIDTH = 4
)(
    input [WIDTH-1:0] a, b,
    output [WIDTH-1:0] sum,
    output cout
);

wire [WIDTH:0] carry;

assign carry[0] = 1'b0;
assign cout = carry[WIDTH];


genvar i;

generate
    for (i = 0; i < WIDTH; i = i + 1) begin : adder_stage

    full_adder fa (
        .a(a[i]),
        .b(b[i]),
        .cin(carry[i]),
        .sum(sum[i]),
        .cout(carry[i + 1])
    );

        end
endgenerate

endmodule