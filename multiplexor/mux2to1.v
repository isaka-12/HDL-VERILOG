module mux2to1(input a,b,input select, output y );
    assign y = select ? a : b;
endmodule