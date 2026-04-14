`timescale 1ns / 1ps

 module mod5_upcounter_50duty (input wire clk,input wire reset,output reg
 [2:0] count,output reg out_clk);
 always @(posedge clk) begin
 if (reset) begin
 count <= 3'd0;
 out_clk <= 1'b0;
 end
 else begin
 if (count == 3'd4) begin
 count <= 3'd0;
 out_clk <= ~out_clk;
 end
 else begin
 count <= count + 1;
 end
 end
 end
 endmodule