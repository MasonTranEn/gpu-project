module xnor_gate (
    input a,
    input b,
    output out
);

    // Write your own assign statement here
assign out = ~ a & ~ b | a & b;

endmodule
