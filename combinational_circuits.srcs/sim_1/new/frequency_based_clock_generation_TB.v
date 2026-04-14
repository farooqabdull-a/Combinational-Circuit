`timescale 1ns / 1ps


 module freq_based_clock_gen_TB;
 reg clk_in;
 reg rst;
 wire clk_out;
 freq_based_clock_gen
 #(.INPUT_FREQ_MHz(1000),.OUTPUT_FREQ_MHz(100))
 dut(.clk_in(clk_in),.rst(rst),.clk_out(clk_out));
 initial clk_in = 0;
 always #0.5 clk_in = ~clk_in;
 initial begin
 rst = 1;
 #2 rst = 0;
 end
initial begin
 $monitor("Time=%0t | clk_in=%b | clk_out=%b | rst=%b", $time, clk_in,
 clk_out, rst);
 #5000;
 $finish;
 end
 endmodule
