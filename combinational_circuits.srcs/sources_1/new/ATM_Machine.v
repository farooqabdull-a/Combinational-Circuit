`timescale 1ns / 1ps


module ATM_Machine(
    input clk,
    input rst,
    input [3:0] pin_in,
    input pin_enter,
    input [1:0] command,
    input [7:0] amount,
    input cmd_valid,
    output reg authenticated,
    output reg [15:0] balance,
    output reg valid_operation,
    output reg error
);

reg [2:0] state, next_state;
reg [1:0] attempts;

parameter IDLE = 3'b000;
parameter PIN_CHECK = 3'b001;
parameter AUTHENTICATED = 3'b010;
parameter SHOW_BALANCE = 3'b011;
parameter WITHDRAW = 3'b100;
parameter DEPOSIT = 3'b101;
parameter ERROR_STATE = 3'b110;

reg [3:0] correct_pin = 4'b1010;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
        balance <= 1000;
        authenticated <= 0;
        attempts <= 0;
        valid_operation <= 0;
        error <= 0;
    end else begin
        state <= next_state;
    end
end

always @(*) begin
    next_state = state;
    authenticated = 0;
    valid_operation = 0;
    error = 0;

    case(state)
        IDLE: begin
            if(pin_enter)
                next_state = PIN_CHECK;
        end
        PIN_CHECK: begin
            if(pin_in == correct_pin) begin
                next_state = AUTHENTICATED;
                authenticated = 1;
                attempts = 0;
            end else begin
                if(attempts < 2) begin
                    next_state = IDLE;
                    error = 1;
                    authenticated = 0;
                    attempts = attempts + 1;
                end else begin
                    next_state = ERROR_STATE;
                end
            end
        end
        AUTHENTICATED: begin
            authenticated = 1;
            if(cmd_valid) begin
                case(command)
                    2'b00: next_state = SHOW_BALANCE;
                    2'b01: next_state = WITHDRAW;
                    2'b10: next_state = DEPOSIT;
                    default: next_state = AUTHENTICATED;
                endcase
            end
        end
        SHOW_BALANCE: begin
            valid_operation = 1;
            next_state = AUTHENTICATED;
        end
        WITHDRAW: begin
            if(amount <= balance) begin
                balance = balance - amount;
                valid_operation = 1;
                next_state = AUTHENTICATED;
            end else begin
                error = 1;
                next_state = AUTHENTICATED;
            end
        end
        DEPOSIT: begin
            balance = balance + amount;
            valid_operation = 1;
            next_state = AUTHENTICATED;
        end
        ERROR_STATE: begin
            error = 1;
            authenticated = 0;
        end
    endcase
end

endmodule
