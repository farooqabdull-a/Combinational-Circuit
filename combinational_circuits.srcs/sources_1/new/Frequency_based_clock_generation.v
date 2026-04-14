`timescale 1ns / 1ps

module freq_based_clock_gen#(parameter
 INPUT_FREQ_MHz=1000,OUTPUT_FREQ_MHz=100)(input wire
 clk_in,input wire rst,output reg clk_out);
 localparam integer
 DIVIDE_COUNT=(INPUT_FREQ_MHz/OUTPUT_FREQ_MHz)/2;
integer count;
 always@(posedge clk_in or posedge rst)
 begin
 if (rst) begin
 count<=0;
 clk_out<=0;
 end
 else begin
 if(count==DIVIDE_COUNT-1)
 begin
 clk_out<=~clk_out;
 count<=0;
 end
 else
 begin
 count<=count+1;
 end
 end
 end
 endmodule
