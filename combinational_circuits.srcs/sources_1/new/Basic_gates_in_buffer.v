`timescale 1ns / 1ps

 module basic_gates_buffer(input A,output reg AND_out,output reg
 OR_out,output reg NOT_out,output reg XOR_out,output reg XNOR_out);
 always @(*) begin
 AND_out = A&1'b1;
 OR_out = A|1'b0;
 NOT_out = A^1'b1;
 XOR_out = A^1'b0;
 XNOR_out = ~(A ^ 1'b1);
 end
 endmodule