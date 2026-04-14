`timescale 1ns / 1ps

module clock24hours_TB;

reg Clk_1sec;
reg reset;
wire [5:0] seconds;
wire [5:0] minutes;
wire [4:0] hours;

clock24hour uut (
    .Clk_1sec(Clk_1sec),
    .reset(reset),
    .seconds(seconds),
    .minutes(minutes),
    .hours(hours)
);

initial begin
    Clk_1sec = 0;
    forever #0.5 Clk_1sec = ~Clk_1sec;
end

initial begin
    reset = 1;
    #2;
    reset = 0;
    #65;
    reset = 1;
    #2;
    reset = 0;
    #10;
    $finish;
end

always @(posedge Clk_1sec) begin
    $display("Time: %02d:%02d:%02d", hours, minutes, seconds);
end

endmodule

