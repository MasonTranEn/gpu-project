`timescale 1ns/1ps

module adder4_tb;

    reg [3:0] a, b;
    wire [3:0] sum;
    wire cout;

    adder4 uut (
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
    );

integer i;
integer errors;

initial begin
    errors = 0;

    for (i = 0; i < 256; i = i + 1) begin
        a = i[3:0];
        b = i[7:4];

        #10;

        if ({cout, sum} !== ({1'b0, a} + {1'b0, b})) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

    if (errors == 0)
        $display("ALL 256 TESTS PASSED");
    else begin
        $display("FAILED: %0d errors", errors);
        $stop;
    end

    $finish;
end
endmodule