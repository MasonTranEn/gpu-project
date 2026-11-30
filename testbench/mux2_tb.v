
`timescale 1ns/1ps

module mux2_tb;

    reg a, b, sel;
    wire out;

    mux2 dut (
        .a(a),
        .b(b),
	.sel(sel),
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
        $dumpfile("mux2.vcd");
        $dumpvars(0, mux2_tb);
 
        $monitor("time=%0t a=%b b=%b sel=%b out=%b",
                 $time, a, b, sel, out);

        a = 0; b = 0; sel = 0;
        check_result(1'd0);

        a = 0; b = 0; sel = 1;
        check_result(1'd0);

        a = 0; b = 1; sel = 0;
        check_result(1'd0);

        a = 0; b = 1; sel = 1;
        check_result(1'd1);
	a = 1; b = 0; sel = 0;
        check_result(1'd1);

        a = 1; b = 0; sel = 1;
        check_result(1'd0);

        a = 1; b = 1; sel = 0;
        check_result(1'd1);

        a = 1; b = 1; sel = 1;
        check_result(1'd1);
        $display("ALL 8 TESTS PASSED");
        $finish;
    end

endmodule

        
