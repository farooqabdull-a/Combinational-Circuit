`timescale 1ns / 1ps

 module basic_gates_inverter(input A,output reg AND_out,output reg
 OR_out,output reg NOT_out,output reg XOR_out,output reg XNOR_out);
 reg A_bar;
 always @(*) begin
 A_bar = ~A;
 AND_out = A_bar & 1'b1;
 OR_out = A_bar | 1'b0;
 NOT_out = ~A;
 XOR_out = A^1'b1;
 XNOR_out = ~(A ^ 1'b0);
 end
 endmodule