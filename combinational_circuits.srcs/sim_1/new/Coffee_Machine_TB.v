`timescale 1ns / 1ps

module Coffee_Machine_TB;

reg clk;
reg rst;
reg start;
wire brewing;
wire done;

Coffee_Machine uut (
    .clk(clk),
    .rst(rst),
    .start(start),
    .brewing(brewing),
    .done(done)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;  
end

initial begin
    rst = 1; start = 0;
    #20;
    rst = 0;
    start = 1;
    #100; 
    start = 0;
    #20;
    start = 1;
    #100;

    $finish;
end

always @(posedge clk) begin
    $display("Time=%0t | Brewing=%b | Done=%b", $time, brewing, done);
end

endmodule

