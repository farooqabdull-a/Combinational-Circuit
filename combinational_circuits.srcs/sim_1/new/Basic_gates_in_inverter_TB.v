`timescale 1ns / 1ps

 module basic_gates_inverter_TB;
 reg A;
 wire AND_out, OR_out, NOT_out, XOR_out, XNOR_out;
 basic_gates_inverter dut
 (.A(A),.AND_out(AND_out),.OR_out(OR_out),.NOT_out(NOT_out),
 .XOR_out(XOR_out),.XNOR_out(XNOR_out));
 initial begin
 A=0;#10;
 A=1;#10;
 $finish;
 end
 endmodule
