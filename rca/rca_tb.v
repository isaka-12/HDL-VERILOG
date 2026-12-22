`include "rca.v"
module rca_tb();
    reg [3:0] a,b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    rca DUT (a,b,cin,sum,cout); 

    initial begin
        
        $dumpfile("rca_tb.vcd");
        $dumpvars(0,rca_tb);
        $display("Testing RCA...");
        $monitor("Time: %0t | a: %b | b: %b | cin: %b | sum: %b | cout: %b", $time, a, b, cin, sum, cout);
        
        a = 4'b0000; b = 4'b0000; cin = 1'b0; #10;
        a = 4'b0001; b = 4'b0010; cin = 1'b0; #10;
        a = 4'b0011; b = 4'b0100; cin = 1'b0; #10;
        a = 4'b0111; b = 4'b1000; cin = 1'b0; #10;
        a = 4'b1111; b = 4'b1111; cin = 1'b0; #10;

        $display("Done! For RCA");
    end
endmodule