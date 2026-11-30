
`timescale 1ns/1ps

module full_adder_tb;
    reg a, b, cin;
    wire sum, cout;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check_result;
        input [1:0] expected;
        begin
            #10;
            if ({cout, sum} !== expected) begin
                $display("FAIL: time=%0t expected=%b actual=%b", $time, expected, {cout, sum});
                $stop;
            end
        end
    endtask

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, full_adder_tb);
 
        $monitor("time=%0t a=%b b=%b cin=%b sum=%b cout=%b",
                 $time, a, b, cin, sum, cout);

        a = 0; b = 0; cin = 0;
        check_result(2'd0);

        a = 0; b = 1; cin = 0;
        check_result(2'd1);

        a = 1; b = 0; cin = 0;
        check_result(2'd1);

        a = 1; b = 1; cin = 0;
        check_result(2'd2);

        a = 0; b = 0; cin = 1;
        check_result(2'd1);

        a = 0; b = 1; cin = 1;
        check_result(2'd2);

        a = 1; b = 0; cin = 1;
        check_result(2'd2);

        a = 1; b = 1; cin = 1;
        check_result(2'd3);

        
        $display("ALL 8 TESTS PASSED");
        $finish;
    end

endmodule

        
