`timescale 1ns/1ps

module ripple_adder_tb;

    reg [15:0] a, b;
    wire [15:0] sum;
    wire cout;

    ripple_adder #(.WIDTH(16)) uut (
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
    );

integer i;
integer errors;

initial begin
    errors = 0;

    for (i = 0; i < 65536; i = i + 1) begin
        a = i[15:0];
        b = 16'd1;

        #10;

        if ({cout, sum} !== ({1'b0, a} + {1'b0, b})) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

    if (errors == 0)
        $display("ALL 65536 TESTS PASSED");
    else begin
        $display("FAILED: %0d errors", errors);
        $stop;
    end

    $finish;
end
endmodule