`timescale 1ns / 1ps

// Debounce 
module ButtonPulse(clk, rst, button, pulse);
input clk, rst, button;
output pulse;

parameter DEBOUNCE_CYCLES = 1000000; // 10 ms at 100 MHz

reg [19:0] counter;
reg clean;
reg clean_last;
wire TC;

// reset and increment counter
always @(posedge clk) begin
    if (rst || ~button)
        counter <= 0;
    else
        counter <= counter + 1;
end

assign TC = (counter == DEBOUNCE_CYCLES - 1);

// change output signal when counter reaches max
always @(posedge clk) begin
    if (rst || ~button)
        clean <= 0;
    else if (TC)
        clean <= 1;
end

// rising edge of the clean signal = one coin pulse
always @(posedge clk) begin
    if (rst)
        clean_last <= 0;
    else
        clean_last <= clean;
end

assign pulse = clean & ~clean_last;

endmodule
