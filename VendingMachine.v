`timescale 1ns / 1ps

// Moore vending machine
//A soda costs 25 cents
// N = nickel press, D = dime press
// S = soda, R = return a nickel, amount = credit shown on the display

module VendingMachine(clk, rst, N, D, S, R, amount);
input clk, rst, N, D;
output reg S, R;
output reg [11:0] amount;

// how long to stay in S25/S30 before going back to S0
parameter DISPENSE_CYCLES = 100000000; // 1 s at 100 MHz

parameter S0 = 0, S5 = 1, S10 = 2, S15 = 3, S20 = 4, S25 = 5, S30 = 6;
reg [2:0] CS, NS;
reg [26:0] timer;

// state register
always @(posedge clk) begin
    if (rst)
        CS <= S0;
    else
        CS <= NS;
end

// dispense timer - counts while the soda is coming out
always @(posedge clk) begin
    if (rst)
        timer <= 0;
    else if (CS == S25 || CS == S30)
        timer <= timer + 1;
    else
        timer <= 0;
end

// next state logic
always @(*) begin
    case (CS)
        S0: begin
            if (N == 1 && D == 0)
                NS = S5;
            else if (N == 0 && D == 1)
                NS = S10;
            else
                NS = S0;
        end
        S5: begin
            if (N == 1 && D == 0)
                NS = S10;
            else if (N == 0 && D == 1)
                NS = S15;
            else
                NS = S5;
        end
        S10: begin
            if (N == 1 && D == 0)
                NS = S15;
            else if (N == 0 && D == 1)
                NS = S20;
            else
                NS = S10;
        end
        S15: begin
            if (N == 1 && D == 0)
                NS = S20;
            else if (N == 0 && D == 1)
                NS = S25;
            else
                NS = S15;
        end
        S20: begin
            if (N == 1 && D == 0)
                NS = S25;
            else if (N == 0 && D == 1)
                NS = S30;
            else
                NS = S20;
        end
        S25: begin // soda, wait then go back to S0
            if (timer == DISPENSE_CYCLES - 1)
                NS = S0;
            else
                NS = S25;
        end
        S30: begin // soda + nickel back, wait then go back to S0
            if (timer == DISPENSE_CYCLES - 1)
                NS = S0;
            else
                NS = S30;
        end
        default: NS = S0;
    endcase
end

// output logic
always @(*) begin
    S = 0;
    R = 0;
    amount = 0;
    case (CS)
        S0:  amount = 0;
        S5:  amount = 5;
        S10: amount = 10;
        S15: amount = 15;
        S20: amount = 20;
        S25: begin amount = 25; S = 1; end
        S30: begin amount = 30; S = 1; R = 1; end
        default: amount = 0;
    endcase
end

endmodule
