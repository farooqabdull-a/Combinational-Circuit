`timescale 1ns / 1ps

module BCD_adder(
    input [3:0] a, b,
    input cin,
    output reg [3:0] sum,
    output reg cout
);
    reg [4:0] temp;
    always @(*) begin
        temp = a + b + cin;
        if(temp > 9) begin
            sum = temp - 10;
            cout = 1;
        end else begin
            sum = temp[3:0];
            cout = 0;
        end
    end
endmodule
