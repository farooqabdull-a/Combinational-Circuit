`timescale 1ns / 1ps
module BCD_to_7seg_TB;
    reg [3:0] bcd;
    wire [6:0] seg;

    BCD_to_7seg uut(.bcd(bcd), .seg(seg));

    initial begin
        $monitor("bcd=%d seg=%b", bcd, seg);

        bcd = 4'd0; #10;
        bcd = 4'd1; #10;
        bcd = 4'd2; #10;
        bcd = 4'd3; #10;
        bcd = 4'd4; #10;
        bcd = 4'd5; #10;
        bcd = 4'd6; #10;
        bcd = 4'd7; #10;
        bcd = 4'd8; #10;
        bcd = 4'd9; #10;

        $finish;
    end
endmodule

