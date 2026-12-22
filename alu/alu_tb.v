`include "alu.v"
module alu_tb();
    reg [3:0] a,b;
    reg [2:0] select;
    wire [3:0] y;
    alu DUT (a,b,select,y);

    initial begin
        
        $dumpfile("alu_tb.vcd");
        $dumpvars(0,alu_tb);
        $monitor("a=%b b=%b select=%b y=%b", a,b,select,y);
        
        a = 4'b0000; b = 4'b0000; select = 3'b000; #10;
        a = 4'b0001; b = 4'b0010; select = 3'b001; #10;
        a = 4'b0011; b = 4'b0100; select = 3'b010; #10;
        a = 4'b0101; b = 4'b0110; select = 3'b011; #10;
        a = 4'b0111; b = 4'b1000; select = 3'b100; #10;
        a = 4'b1001; b = 4'b1010; select = 3'b101; #10;
        a = 4'b1011; b = 4'b1100; select = 3'b110; #10;
        a = 4'b1101; b = 4'b1110; select = 3'b111; #10;

        $display("Done! For ALU");
    end
endmodule