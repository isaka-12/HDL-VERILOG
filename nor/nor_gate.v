module nor_gate(input a,b, output x);
    assign x = ~(a | b);
endmodule