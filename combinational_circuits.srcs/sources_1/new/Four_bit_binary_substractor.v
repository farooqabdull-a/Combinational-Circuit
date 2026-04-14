`timescale 1ns / 1ps

module Full_Subtractor(
    input A, B, Bin,
    output reg Diff, Bout
);
    always @(*) begin
        Diff = A ^ B ^ Bin;
        Bout = (~A & B) | ((~A | B) & Bin);
    end
endmodule

module Four_bit_binary_subtractor(
    input [3:0] A, B,
    input Bin,
    output [3:0] D,
    output Bout
);
    wire B0, B1, B2;
    
    Full_Subtractor F0(A[0], B[0], Bin,  D[0], B0);
    Full_Subtractor F1(A[1], B[1], B0,   D[1], B1);
    Full_Subtractor F2(A[2], B[2], B1,   D[2], B2);
    Full_Subtractor F3(A[3], B[3], B2,   D[3], Bout);
endmodule

