module mux2 (input a, input b, input sel, output out);

	assign out = ~sel & a  | sel & b;
	
endmodule
 
