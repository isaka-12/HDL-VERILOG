`include "nor_gate.v"
module nor_gate_tb();
    reg a,b;
    wire y;
    nor_gate DUT (a,b,y);

    initial begin
        
        $dumpfile("nor_gate_tb.vcd");
        $dumpvars(0,nor_gate_tb);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Done! For NOR GATE");
    end
endmodule