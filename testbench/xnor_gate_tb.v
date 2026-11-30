	
`timescale 1ns/1ps

module xnor_gate_tb;

    reg a, b;
    wire out;

    xnor_gate dut (
        .a(a),
        .b(b),
        .out(out)
    );

    task check_result;
        input expected;
        begin
            #10;
            if (out !== expected) begin
                $display("FAIL: time=%0t expected=%b actual=%b", $time, expected, out);
                $stop;
            end
        end
    endtask

    initial begin
        $dumpfile("xnor_gate.vcd");
        $dumpvars(0, xnor_gate_tb);

        $monitor("time=%0t a=%b b=%b out=%b",
                 $time, a, b, out);

        a = 0; b = 0;
        check_result(1'd1);

        a = 0; b = 1;
        check_result(1'd0);

        a = 1; b = 0;
        check_result(1'd0);

        a = 1; b = 1;
        check_result(1'd1);

        $display("ALL 4 TESTS PASSED");
        $finish;
    end

endmodule

