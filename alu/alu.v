module alu(input [3:0] a, b, input [2:0] select, output reg [3:0] result);
    always @(*) begin
        case (select)
            3'b000: result = a & b; // AND operation
            3'b001: result = a | b; // OR operation
            3'b010: result = ~(a & b); // NAND operation
            3'b011: result = ~(a | b); // NOR operation
            3'b100: result = a ^ b; // XOR operation
            3'b101: result = ~(a ^ b); // XNOR operation
            3'b110: result = a + b; // Addition
            3'b111: result = a - b; // Subtraction
            default: result = 4'b0000; // Default case
        endcase
    end
endmodule