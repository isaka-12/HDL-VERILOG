module mux8to1(input [7:0] a, input [2:0] select, output y);
    assign y = (select == 3'b000) ? a[0] :
               (select == 3'b001) ? a[1] :
               (select == 3'b010) ? a[2] :
               (select == 3'b011) ? a[3] :
               (select == 3'b100) ? a[4] :
               (select == 3'b101) ? a[5] :
               (select == 3'b110) ? a[6] :
               a[7];
endmodule