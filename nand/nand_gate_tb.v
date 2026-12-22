`include "nand_gate.v"
module nand_gate_tb();
    reg a,b;
    wire y;
    nand_gate DUT (a,b,y);

    initial begin
        
        $dumpfile("nand_gate_tb.vcd");
        $dumpvars(0,nand_gate_tb);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Done! For NAND GATE");
    end
endmodule