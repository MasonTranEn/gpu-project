module add_sub16 (
    input [15:0] a, b,
    input sub,
    output [15:0] result,
    output cout
);

wire [15:0] modified_b;
wire [16:0] carry;

assign modified_b = b ^ {16{sub}};
assign carry[0] = sub;
assign cout = carry[16];

genvar i;

generate
    for (i = 0; i < 16; i = i + 1) begin : adder_stage

    full_adder fa (
        .a(a[i]),
        .b(modified_b[i]),
        .cin(carry[i]),
        .sum(result[i]),
        .cout(carry[i + 1])
    );

        end
endgenerate

endmodule