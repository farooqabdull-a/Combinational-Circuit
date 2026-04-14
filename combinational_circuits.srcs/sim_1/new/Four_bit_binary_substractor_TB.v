`timescale 1ns / 1ps

module Four_bit_binary_subtractor_TB;
    reg [3:0] A, B;
    reg Bin;
    wire [3:0] D;
    wire Bout;

    Four_bit_binary_subtractor uut (.A(A), .B(B), .Bin(Bin), .D(D), .Bout(Bout));

    initial begin
        $monitor("Time=%0t | A=%b | B=%b | Bin=%b || D=%b | Bout=%b",
                 $time, A, B, Bin, D, Bout);

        A = 4'b1001; B = 4'b0011; Bin = 0; #10; // 9-3
        A = 4'b0111; B = 4'b1000; Bin = 0; #10; // 7-8 
        A = 4'b1111; B = 4'b1111; Bin = 0; #10; // 15-15
        A = 4'b1010; B = 4'b0110; Bin = 0; #10; // 10-6
        A = 4'b0100; B = 4'b0111; Bin = 1; #10; // 4-7-1 
        $finish;
    end
endmodule

