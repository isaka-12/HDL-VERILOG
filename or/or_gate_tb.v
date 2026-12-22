`include "or_gate.v"

module or_gate_tb();
    reg a,b;
    wire y;
    or_gate DUT (a,b,y);

    initial begin
        
        $dumpfile("or_gate_tb.vcd");
        $dumpvars(0,or_gate_tb);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Done! For OR GATE");
    end
endmodule