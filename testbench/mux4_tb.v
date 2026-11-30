`timescale 1ns/1ps

module mux4_tb;

    reg a, b, c, d, sel0, sel1;
    wire out;

    mux4 dut (
        .a(a),
        .b(b),
	    .c(c),
	    .d(d),
        .sel0(sel0),
        .sel1(sel1),
        .out(out)
    );

    integer i;
    integer errors = 0;


    initial begin
        $dumpfile("mux4.vcd");
        $dumpvars(0, mux4_tb);

        $monitor("time=%0t a=%b b=%b c=%b d=%b sel0=%b sel1=%b out=%b",
                 $time, a, b, c, d, sel0, sel1, out);

        
        for (i = 0; i < 64; i = i + 1) begin
            {a, b, c, d} = i[3:0];
            sel0 = i[4];
            sel1 = i[5];
            #10;
        

        if (sel1 == 0 && sel0 == 0) begin
            if (out !== a) begin
                $display("FAIL");
                errors = errors + 1;
            end
        end

        if (sel1 == 0 && sel0 == 1) begin
            if (out !== b) begin
                $display("FAIL");
                errors = errors + 1;
            end
        end
            

        if (sel1 == 1 && sel0 == 0) begin
            if (out !== c) begin
                $display("FAIL");
                errors = errors + 1;
            end
        end 

        if (sel1 == 1 && sel0 == 1) begin
            if (out !== d) begin
                $display("FAIL");
                errors = errors + 1;
            end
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