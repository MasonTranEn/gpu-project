`timescale 1ns/1ps

module alu16_tb;

    reg [15:0] a, b;
    reg [2:0] op;
    wire [15:0] result;

    alu16 uut (
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

integer i;
integer errors;

initial begin
    errors = 0;

    for (i = 0; i < 65536; i = i + 1) begin
        a = i[15:0];
        b = 16'd1;
        op = 3'b000;

        #10;

        if (result !== (a + b)) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

        for (i = 0; i < 65536; i = i + 1) begin
        a = i[15:0];
        b = 16'd1;
        op = 3'b001;

        #10;

        if (result !== (a - b)) begin
            errors = errors + 1;
            $display("FAIL: a=%d b=%d", a, b);
        end
    end

        $dumpfile("alu16.vcd");
        $dumpvars(0, alu16_tb);
 
        $monitor("time=%0t a=%d b=%d op=%d result=%d",
                 $time, a, b, op, result);

        a = 10; b = 5; op = 3'b000;
        #10;

        if (result !== 16'd15) begin
            errors = errors + 1;
            $display("FAIL: 10 + 5");
        end


        a = 10; b = 5; op = 3'b001;
        #10;

        if (result !== 16'd5) begin
            errors = errors + 1;
            $display("FAIL: 10 - 5");
        end


        a = 10; b = 5; op = 3'b010;
        #10;

        if (result !== 16'd0) begin
            errors = errors + 1;
            $display("FAIL: 10 AND 5");
        end



        a = 10; b = 5; op = 3'b011;
        #10;

        if (result !== 16'd15) begin
            errors = errors + 1;
            $display("FAIL: 10 OR 5");
        end



        a = 10; b = 5; op = 3'b100;
        #10;

        if (result !== 16'd15) begin
            errors = errors + 1;
            $display("FAIL: 10 XOR 5");
        end

$monitoroff;
$dumpoff;

for (i = 0; i < 65536; i = i + 1) begin
    a = i[15:0];
    b = 16'hA5C3 ^ (i >> 1);

    // AND
    op = 3'b010;
    #10;

    if (result !== (a & b)) begin
        errors = errors + 1;
        $display("AND FAIL: a=%d b=%d", a, b);
    end

    // OR
    op = 3'b011;
    #10;

    if (result !== (a | b)) begin
        errors = errors + 1;
        $display("OR FAIL: a=%d b=%d", a, b);
    end

    // XOR
    op = 3'b100;
    #10;

    if (result !== (a ^ b)) begin
        errors = errors + 1;
        $display("XOR FAIL: a=%d b=%d", a, b);
    end
end

    if (errors == 0)
        $display("ALL TESTS PASSED");
    else begin
        $display("FAILED: %0d errors", errors);
        $stop;
    end

    $finish;
end
endmodule