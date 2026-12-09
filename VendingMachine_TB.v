`timescale 1ns / 1ps
// Vending machine FSM testbench
// Test 1: Dime -> Dime -> Nickel  (25 cents, S = 1)
// Test 2: Dime -> Dime -> Dime  (30 cents, S = 1 and R = 1)
module VendingMachine_TB;
reg clk, rst, N, D;
wire S, R;
wire [11:0] amount;

VendingMachine uut(.clk(clk), .rst(rst), .N(N), .D(D), .S(S), .R(R), .amount(amount));
defparam uut.DISPENSE_CYCLES = 5; // 5 clocks instead of 1 s in simulation

// 10 ns clock
always #5 clk = ~clk;

initial begin
    clk = 0; rst = 1; N = 0; D = 0;
    #20 rst = 0;

    // Test 1: exact payment, D -> D -> N
    #20 D = 1;
    #10 D = 0;
    #20 D = 1;
    #10 D = 0;
    #20 N = 1;
    #10 N = 0;
    #100;

    // Test 2: overpayment, D -> D -> D
    #20 D = 1;
    #10 D = 0;
    #20 D = 1;
    #10 D = 0;
    #20 D = 1;
    #10 D = 0;
    #100;

    $finish;
end
endmodule
