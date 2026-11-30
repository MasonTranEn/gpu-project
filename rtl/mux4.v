module mux4 (input a, input b, input c, input d, input sel0, input sel1, output out);

	assign out = (a & ~sel1 & ~sel0) | (b & ~sel1 & sel0) | (c & sel1 & ~sel0) | (d & sel1 & sel0);

endmodule
