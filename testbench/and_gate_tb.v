

`timescale 1ns/1ps

module and_gate_tb;

    reg a, b;
    wire out;

    top_module dut (
        .a(a),
        .b(b),
        .out(out)
    );

    initial begin
        $dumpfile("and_gate.vcd");
        $dumpvars(0, and_gate_tb);

        $monitor("time=%0t a=%b b=%b out=%b",
                 $time, a, b, out);

        a = 0; b = 0;
        #10;

        a = 0; b = 1;
        #10;

        a = 1; b = 0;
        #10;

        a = 1; b = 1;
        #10;

        $finish;
    end

endmodule
