`include "mux2to1.v"
module mux2to1_tb();
    reg a,b,select;
    wire y;
    mux2to1 DUT (a,b,select,y);

    initial begin
        
        $dumpfile("mux2to1_tb.vcd");
        $dumpvars(0,mux2to1_tb);
        a = 0; b = 0; select = 0; #10;
        a = 0; b = 1; select = 0; #10;
        a = 1; b = 0; select = 0; #10;
        a = 1; b = 1; select = 0; #10;

        a = 0; b = 0; select = 1; #10;
        a = 0; b = 1; select = 1; #10;
        a = 1; b = 0; select = 1; #10;
        a = 1; b = 1; select = 1; #10;

        $display("Done! For MUX2to1");
    end
endmodule