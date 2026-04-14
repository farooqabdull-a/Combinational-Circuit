`timescale 1ns / 1ps

module ATM_Machine_TB;

reg clk;
reg rst;
reg [3:0] pin_in;
reg pin_enter;
reg [1:0] command;
reg [7:0] amount;
reg cmd_valid;

wire authenticated;
wire [15:0] balance;
wire valid_operation;
wire error;

ATM_Machine uut (
    .clk(clk),
    .rst(rst),
    .pin_in(pin_in),
    .pin_enter(pin_enter),
    .command(command),
    .amount(amount),
    .cmd_valid(cmd_valid),
    .authenticated(authenticated),
    .balance(balance),
    .valid_operation(valid_operation),
    .error(error)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1; pin_enter = 0; pin_in = 4'b0000; command = 2'b00; amount = 0; cmd_valid = 0;
    #15;
    rst = 0;

    // Wrong PIN attempt
    pin_in = 4'b0001; pin_enter = 1;
    #10; pin_enter = 0;
    #20;

    // Correct PIN attempt
    pin_in = 4'b1010; pin_enter = 1;
    #10; pin_enter = 0;
    #20;

    // Show balance command
    command = 2'b00; cmd_valid = 1;
    #10; cmd_valid = 0;
    #20;

    // Withdraw 100 (valid)
    command = 2'b01; amount = 8'd100; cmd_valid = 1;
    #10; cmd_valid = 0;
    #20;

    // Deposit 50
    command = 2'b10; amount = 8'd50; cmd_valid = 1;
    #10; cmd_valid = 0;
    #20;

    // Withdraw exceeding balance (error expected)
    command = 2'b01; amount = 8'd200; cmd_valid = 1;
    #10; cmd_valid = 0;
    #20;

    $finish;
end

always @(posedge clk) begin
    $display("Time: %0t | Auth: %b | Balance: %d | ValidOp: %b | Error: %b",
             $time, authenticated, balance, valid_operation, error);
end

endmodule

