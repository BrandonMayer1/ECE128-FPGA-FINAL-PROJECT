`timescale 1ns / 1ps

// Binary to BCD converter double dabble
module Bin2BCD(clk, rst, bin_in, bcd_out, done);
input clk, rst;
input [11:0] bin_in;
output reg [15:0] bcd_out = 0;
output reg done = 0;

parameter IDLE = 0, SETUP = 1, ADD = 2, SHIFT = 3, DONE = 4;
reg [2:0] state = IDLE;
reg [27:0] bcd_data    = 0; 
reg [3:0]  sh_counter  = 0; 
reg [1:0]  add_counter = 0; 
reg [11:0] old_bin     = 0; // last input, to see when it changes
reg busy = 0;

always @(posedge clk) begin
    if (rst) begin
        state       <= IDLE;
        bcd_data    <= 0;
        sh_counter  <= 0;
        add_counter <= 0;
        old_bin     <= 0;
        bcd_out     <= 0;
        done        <= 0;
        busy        <= 0;
    end
    else begin
        case (state)
            IDLE: begin
                busy <= 0;
                done <= 0;
                if (bin_in != old_bin) begin // new input, start converting
                    old_bin <= bin_in;
                    busy    <= 1;
                    state   <= SETUP;
                end
            end

            SETUP: begin
                bcd_data    <= {16'b0, old_bin};
                sh_counter  <= 0;
                add_counter <= 0;
                state       <= ADD;
            end

            ADD: begin
                case (add_counter)
                    0: begin
                        if (bcd_data[15:12] > 4)
                            bcd_data[27:12] <= bcd_data[27:12] + 3;
                        add_counter <= add_counter + 1;
                    end
                    1: begin
                        if (bcd_data[19:16] > 4)
                            bcd_data[27:16] <= bcd_data[27:16] + 3;
                        add_counter <= add_counter + 1;
                    end
                    2: begin
                        if (bcd_data[23:20] > 4)
                            bcd_data[27:20] <= bcd_data[27:20] + 3;
                        add_counter <= add_counter + 1;
                    end
                    3: begin
                        if (bcd_data[27:24] > 4)
                            bcd_data[27:24] <= bcd_data[27:24] + 3;
                        add_counter <= 0;
                        state       <= SHIFT;
                    end
                endcase
            end

            SHIFT: begin
                sh_counter <= sh_counter + 1;
                bcd_data   <= bcd_data << 1;
                if (sh_counter == 11) // 12 shifts for 12 bits
                    state <= DONE;
                else
                    state <= ADD;
            end

            DONE: begin
                bcd_out <= bcd_data[27:12];
                done    <= 1;
                state   <= IDLE;
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule
