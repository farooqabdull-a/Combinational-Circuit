`timescale 1ns / 1ps


module Three_bit_binary_multiplier(input [2:0]A,[2:0]B,output reg [6:0]OUT);

reg [2:0]pp1,pp2,pp3;
reg [5:0]temp1,temp2;

always @(*)begin

if (B[0]) pp1=A;
else pp1=3'b0;

if (B[1]) pp2=A;
else pp2=3'b0;

if (B[2]) pp3=A;
else pp3=3'b0;

temp1 = {pp2,1'b0};
temp2 = {pp3,2'b0};

OUT = {3'b0+pp1}+temp1+temp2;
end

endmodule

