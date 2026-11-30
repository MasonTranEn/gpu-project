module alu16 (
    input [15:0] a, b,
    input [2:0] op,
    output reg [15:0] result
);

wire [15:0] arithmetic_result;
wire [15:0] aANDb = a & b;
wire [15:0] aORb = a | b;
wire [15:0] aXORb = a ^ b;

always @(*) begin
    case (op)
        3'b000: result = arithmetic_result;
        3'b001: result = arithmetic_result;
        3'b010: result = aANDb;
        3'b011: result = aORb;
        3'b100: result = aXORb;
    

        default: result = 16'b0;
    endcase
end


    add_sub16 arithmetic_unit (
        .a(a),
        .b(b),
        .sub(op[0]),
        .result(arithmetic_result),
        .cout()
    );

endmodule