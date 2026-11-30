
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

    initial begin
        $dumpfile("mux2.vcd");
        $dumpvars(0, mux2_tb);
 
        $monitor("time=%0t a=%b b=%b sel=%b out=%b",
                 $time, a, b, sel, out);

        a = 0; b = 0; sel = 0;
        #10;

        a = 0; b = 0; sel = 1;
        #10;

        a = 0; b = 1; sel = 0;
        #10;

        a = 0; b = 1; sel = 1;
        #10;
	a = 1; b = 0; sel = 0;
        #10;

        a = 1; b = 0; sel = 1;
        #10;

        a = 1; b = 1; sel = 0;
        #10;

        a = 1; b = 1; sel = 1;
        #10;
        $finish;
    end

endmodule

        
