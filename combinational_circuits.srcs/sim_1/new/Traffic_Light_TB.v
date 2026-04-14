`timescale 1ns/1ns

module tb_Traffic_Light;

reg clk;
reg rst;
wire red, yellow, green;

// Instantiate the Traffic Light
Traffic_Light dut (
    .clk(clk),
    .rst(rst),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation: 10 ns period
initial clk = 0;
always #5 clk = ~clk;

initial begin
    // Initialize reset
    rst = 1;
    #15;
    rst = 0;

    // Run for enough cycles to see multiple state transitions
    repeat (12) @(posedge clk);

    $stop;
end

// Monitor signals on every clock edge
initial begin
    $display("Time  clk  rst  red  yellow  green");
    $monitor("%0t   %b    %b    %b    %b       %b",
             $time, clk, rst, red, yellow, green);
end

endmodule

