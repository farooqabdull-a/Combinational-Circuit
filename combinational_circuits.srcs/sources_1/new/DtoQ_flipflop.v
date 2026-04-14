`timescale 1ns / 1ps

module TtoD_flipflop(input D,clk,reset,output reg Q);
wire T;
assign T = D ^ Q;

always @(posedge clk or posedge reset)
begin 
if (reset)
Q <= 0;
else if (T)
Q <= ~Q;
else 
Q <= Q;
end 
endmodule


