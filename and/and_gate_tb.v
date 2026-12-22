`include "and_gate.v"

module and_gate_tb();
    reg a,b;
    wire x;
    and_gate DUT (a,b,x);

    initial begin
        
        $dumpfile("and_gate_tb.vcd");
        $dumpvars(0,and_gate_tb);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Done!");
    end
endmodule
