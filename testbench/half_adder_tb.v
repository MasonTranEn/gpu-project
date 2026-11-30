
`timescale 1ns/1ps

module half_adder_tb;

    reg a, b;
    wire sum, carry;

    half_adder dut (
        .a(a),
        .b(b),
	    .sum(sum),
        .carry(carry)
    );

    task check_result;
        input [1:0] expected;
        begin
            #10;
            if ({carry, sum} !== expected) begin
                $display("FAIL: time=%0t expected=%b actual=%b", $time, expected, {carry, sum});
                $stop;
            end
        end
    endtask

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);
 
        $monitor("time=%0t a=%b b=%b sum=%b carry=%b",
                 $time, a, b, sum, carry);

        a = 0; b = 0;
        check_result(2'd0);

        a = 0; b = 1;
        check_result(2'd1);

        a = 1; b = 0;
        check_result(2'd1);

        a = 1; b = 1;
        check_result(2'd2);

        
        $display("ALL 4 TESTS PASSED");
        $finish;
    end

endmodule

        
