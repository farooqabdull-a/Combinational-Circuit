`timescale 1ns / 1ps
module BCD_adder_TB;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    BCD_adder uut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $monitor("Time=%0t a=%d b=%d cin=%b | sum=%d cout=%b",
                 $time, a, b, cin, sum, cout);

        cin = 0; a = 4'd6; b = 4'd4; #10; // 6+4=10
        cin = 0; a = 4'd9; b = 4'd7; #10; // 9+7=16
        cin = 1; a = 4'd1; b = 4'd8; #10; // 1+8+1=10

        $finish;
    end
endmodule

