`include "mux8to1.v"
module mux8to1_tb();
    reg [7:0] a;
    reg [2:0] select;
    wire y;
    mux8to1 DUT (a, select, y); 

    initial begin
        
        $dumpfile("mux8to1_tb.vcd");
        $dumpvars(0, mux8to1_tb);
    
        $monitor("time=%0t | select=%b | inputs=%b | output=%b", $time, select, a, y);
        a = 8'b00000001; select = 3'b000; #10;
        a = 8'b00000010; select = 3'b001; #10;
        a = 8'b00000100; select = 3'b010; #10;
        a = 8'b00001000; select = 3'b011; #10;
        a = 8'b00010000; select = 3'b100; #10;
        a = 8'b00100000; select = 3'b101; #10;
        a = 8'b01000000; select = 3'b110; #10;
        a = 8'b10000000; select = 3'b111; #10;

        $display("Done! For MUX8to1");
        $finish;
    end
endmodule