`timescale 1ns / 1ps

module Three_bit_binary_multiplier_TB;
reg [2:0] a,b;
wire [6:0] Out;

   Three_bit_binary_multiplier  uut(.A(a), .B(b), .OUT(Out));

    initial begin
        $monitor("a=%b b=%b Our=%b", a, b, Out);

        a = 3'b101; b = 3'b011; #10; // 5*3=15
        a = 3'b110; b = 3'b010; #10; // 6*2=12
        a = 3'b001; b = 3'b100; #10; // 1*4=4
        a = 3'b111; b = 3'b111; #10; // 7*7=49

        $finish;
    end
endmodule

