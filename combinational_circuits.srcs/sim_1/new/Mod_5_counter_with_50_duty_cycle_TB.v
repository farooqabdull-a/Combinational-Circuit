`timescale 1ns / 1ps
 
 module mod5_upcounter_50duty_TB;
 reg clk;
 reg reset;
 wire [2:0] count;
 wire out_clk;
mod5_upcounter_50duty dut
 (.clk(clk),.reset(reset),.count(count),.out_clk(out_clk));
 initial begin
 clk = 0;
 forever #5 clk = ~clk;
 end
 initial begin
 $display("Time\tclk\treset\tcount\tout_clk");
 $monitor("%0t\t%b\t%b\t%0d\t%b", $time, clk, reset, count, out_clk);
 reset = 1;
 #15 reset = 0;
 repeat (30) @(posedge clk);
 reset = 1;
 @(posedge clk);
 reset = 0;
 repeat (30) @(posedge clk);
 $display("Simulation Complete.");
 $finish;
 end
 endmodule