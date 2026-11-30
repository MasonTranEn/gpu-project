`timescale 1ns/1ps

module add_sub16_tb;

    reg [15:0] a, b;
    reg sub;
    wire [15:0] result;
    wire cout;

    add_sub16 uut (
    .a(a),
    .b(b),
    .sub(sub),
    .result(result),
    .cout(cout)
);

integer i;
integer errors;

initial begin
    errors = 0;

    for (i = 0; i < 65536; i = i + 1) begin
        a = i[15:0];
        b = 16'd1;
        sub = 1'd0;

        #10;

        if ({cout, result} !== ({1'b0, a} + {1'b0, b})) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

        for (i = 0; i < 65536; i = i + 1) begin
        a = i[15:0];
        b = 16'd1;
        sub = 1'd1;

        #10;

        if (result !== (a - b)) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

        $dumpfile("add_sub16.vcd");
        $dumpvars(0, add_sub16_tb);
 
        $monitor("time=%0t a=%d b=%d sub=%d result=%d cout=%b",
                 $time, a, b, sub, result, cout);

        a = 25; b = 17; sub = 0;
        #10;



        if ({cout, result} !== 17'd42) begin
            errors = errors + 1;
            $display("FAIL: 25 + 17");
        end


        a = 25; b = 17; sub = 1;
        #10;

        if (result !== 16'd8) begin
            errors = errors + 1;
            $display("FAIL: 25 - 17");
        end

        a = 5; b = 10; sub = 1;
        #10;

        if (result !== 16'hFFFB) begin
            errors = errors + 1;
            $display("FAIL: 5 - 10");
        end


        a = 65535; b = 65535; sub = 0;
        #10;

        if ({cout, result} !== 17'd131070) begin
            errors = errors + 1;
            $display("FAIL: 65535 + 65535");
        end



    if (errors == 0)
        $display("ALL 131076 TESTS PASSED");
    else begin
        $display("FAILED: %0d errors", errors);
        $stop;
    end

    $finish;
end
endmodule