`timescale 1ns / 1ps
module Traffic_Light (
    input clk,
    input rst,
    output reg red,
    output reg yellow,
    output reg green
);

reg [1:0] state;
parameter SRED = 2'b00,
          SYELLOW1 = 2'b01,
          SGREEN = 2'b10,
          SYELLOW2 = 2'b11;

always @(posedge clk or posedge rst) begin
    if (rst)
        state <= SRED;
    else begin
        case(state)
            SRED:     state <= SYELLOW1;  // red -> yellow1
            SYELLOW1: state <= SGREEN;    // yellow1 -> green
            SGREEN:   state <= SYELLOW2;  // green -> yellow2
            SYELLOW2: state <= SRED;      // yellow2 -> red
            default:  state <= SRED;
        endcase
    end
end

always @(*) begin
    red = (state == SRED);
    green = (state == SGREEN);
    yellow = (state == SYELLOW1) || (state == SYELLOW2);
end

endmodule


