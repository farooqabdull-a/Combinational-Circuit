`timescale 1ns / 1ps

module Two_flipflop_synchronizer_TB;
 reg clk;
 reg async_in;
 wire sync_out;
 Two_flipflop_synchronizer dut (.clk(clk),.async_in(async_in),.sync_out(sync_out));
 initial begin
 clk = 0;
forever #5 clk = ~clk;
 end
 initial begin
 $display("Time\tclk\tasync_in\tsync_out");
 $monitor("%0t\t%b\t%b\t\t%b", $time, clk, async_in, sync_out);
 async_in = 0;
 #20;
 #7 async_in = 1;
 #13 async_in = 0;
 #9 async_in = 1;
 #6 async_in = 0;
 #15 async_in = 1;
 #11 async_in = 0;
 #20 async_in = 1;
 #30 async_in = 0;
 #40;
 $display("Simulation Complete.");
 $finish;
 end
endmodule
