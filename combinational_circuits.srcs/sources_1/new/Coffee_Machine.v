`timescale 1ns / 1ps

module Coffee_Machine(
    input clk,
    input rst,
    input start,
    output reg brewing,
    output reg done
);

reg [1:0] state, next_state;

parameter IDLE = 2'b00;
parameter SELECT = 2'b01;
parameter BREW = 2'b10;
parameter DONE = 2'b11;

reg [3:0] brew_timer;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
        brew_timer <= 0;
        brewing <= 0;
        done <= 0;
    end else begin
        state <= next_state;
        if (state == BREW)
            brew_timer <= brew_timer + 1;
        else
            brew_timer <= 0;
    end
end

always @(*) begin
    next_state = state;
    brewing = 0;
    done = 0;

    case(state)
        IDLE: begin
            if (start)
                next_state = SELECT;
        end
        SELECT: begin
            next_state = BREW;
        end
        BREW: begin
            brewing = 1;
            if (brew_timer == 10)
                next_state = DONE;
        end
        DONE: begin
            done = 1;
            if (!start)
                next_state = IDLE;
        end
    endcase
end

endmodule
