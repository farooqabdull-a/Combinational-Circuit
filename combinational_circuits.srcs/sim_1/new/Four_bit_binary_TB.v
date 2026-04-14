`timescale 1ns / 1ps
module Four_bit_binary_adder_TB;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] S;
    wire Cout;

    Four_bit_binary_adder uut (.A(A),.B(B),.Cin(Cin),.S(S),.Cout(Cout));

    initial begin
        
 $monitor("Time=%0t | A=%b | B=%b | Cin=%b || S=%b | Cout=%b",$time, A, B, Cin, S, Cout);

       
        A = 4'b0000; B = 4'b0000; Cin = 0; #10; // 0+0+0
        A = 4'b0101; B = 4'b0011; Cin = 0; #10; // 5+3+0
        A = 4'b1111; B = 4'b0001; Cin = 0; #10; // 15+1+0
        A = 4'b0111; B = 4'b0101; Cin = 1; #10; // 7+5+1
        A = 4'b1001; B = 4'b1001; Cin = 0; #10; // 9+9+0
        A = 4'b1111; B = 4'b1111; Cin = 1; #10; // 15+15+1
        A = 4'b1100; B = 4'b0011; Cin = 1; #10; // 12+3+1

        $finish;
    end
endmodule

