`timescale 1ns / 1ps

// Top module 
// (Left Button) btnL = nickel, (Right Button) btnR = dime, (Center Button) btnC = reset
// led[0] = Dispense soda, led[1] = Nickel change, 7-segment shows the current credit
module VendingMachine_Top(clk, btnC, btnL, btnR, seg, an, dp, led);
input clk, btnC, btnL, btnR;
output [6:0] seg;
output [3:0] an;
output dp;
output [1:0] led;

wire rst;
wire N, D, S, R;
wire [11:0] amount;
wire [15:0] bcd;
wire done;

assign rst = btnC;
assign dp = 1'b1; // decimal point off
assign led[0] = S;
assign led[1] = R;

//Button Pulse for both nickle and dime, since the count of presses matter
ButtonPulse u1(.clk(clk), .rst(rst), .button(btnL), .pulse(N));
ButtonPulse u2(.clk(clk), .rst(rst), .button(btnR), .pulse(D));

VendingMachine u3(.clk(clk), .rst(rst), .N(N), .D(D), .S(S), .R(R), .amount(amount));
Bin2BCD u4(.clk(clk), .rst(rst), .bin_in(amount), .bcd_out(bcd), .done(done));
multi_digit_driver u5(.clk(clk), .rst(rst), .bcd_in(bcd),
                     .seg_anode(an), .seg_cathode(seg));

endmodule
