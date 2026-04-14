`timescale 1ns / 1ps


module TtoD_flipflop_TB;
reg D,reset,clk;
wire Q;

TtoD_flipflop uut (.D(D),.reset(reset),.clk(clk),.Q(Q));

always #5 clk=~clk;

initial begin 
clk=0; reset=1; D=0;
 #10 reset=0;
 #10 D=1;
 #10 D=0;
 #10 D=1;
 #10 D=1;
 #10 D=0;
 
 #20 $finish;
  //$monitor("Time=%0t | D=%b | reset=%b | clk=%b || Q=%b", $time, D, reset, clk, Q);
end
endmodule
