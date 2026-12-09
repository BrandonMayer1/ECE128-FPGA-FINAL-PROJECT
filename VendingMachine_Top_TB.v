`timescale 1ns / 1ps
// btnR = dime, btnL = nickel, btnC = reset
module VendingMachine_Top_TB;
reg clk, btnC, btnL, btnR;
wire [6:0] seg;
wire [3:0] an;
wire dp;
wire [1:0] led;

VendingMachine_Top uut(.clk(clk), .btnC(btnC), .btnL(btnL), .btnR(btnR), .seg(seg), .an(an), .dp(dp), .led(led));

// short times so the simulation is faster
defparam uut.u1.DEBOUNCE_CYCLES = 4;
defparam uut.u2.DEBOUNCE_CYCLES = 4;
defparam uut.u3.DISPENSE_CYCLES = 200;

// 10 ns clock
always #5 clk = ~clk;

initial begin
    clk = 0; btnC = 1; btnL = 0; btnR = 0;
    #100 btnC = 0;

    // Test 1: exact payment, Right -> Right -> Left
    #200 btnR = 1;
    #200 btnR = 0;
    #800 btnR = 1;
    #200 btnR = 0;
    #800 btnL = 1;
    #200 btnL = 0;
    #3000;

    // Test 2: overpayment, Right -> Right -> Right
    #200 btnR = 1;
    #200 btnR = 0;
    #800 btnR = 1;
    #200 btnR = 0;
    #800 btnR = 1;
    #200 btnR = 0;
    #3000;

    $finish;
end
endmodule
