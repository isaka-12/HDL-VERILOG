`include "not_gate.v"
module not_gate_tb();
    reg a;
    wire x;
    not_gate DUT (a,x);

    initial begin
        
        $dumpfile("not_gate_tb.vcd");
        $dumpvars(0,not_gate_tb);
        a = 0; #10;
        a = 1; #10;

        $display("Done! For NOT GATE");
    end
endmodule