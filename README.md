# ECE 128 Final Project - Vending Machine

Brandon Mayer, Rory Subarsky, Miles Braunstein

The goal of this project was to build a vending machine on the Basys 3 that sells a 25 cent soda. It is a Moore state machine that takes nickels and dimes. At 25 cents it dispenses a soda (S), and at 30 cents it dispenses a soda and gives back a nickel (R). The total shows on the seven segment display, and after one second it goes back to 0 on its own. We reused the Bin2BCD and display driver files from our Lab 7 counter.

Files
- VendingMachine_Top.v - top level, connects the buttons, FSM, Bin2BCD and display
- VendingMachine.v - the FSM, states S0 to S30 for the amount in cents
- ButtonPulse.v - synchronizes and debounces a button (10 ms) and gives one pulse per press
- Bin2BCD.v - converts the amount to BCD with double dabble
- multi_digit_driver.v, refresh_counter.v, decoder2to4.v, mux4to1.v, BCDtoSevenSegment.v - seven segment display driver from Lab 7
- VendingMachine_TB.v - testbench for the FSM, VendingMachine_Top_TB.v - testbench for the whole design with the buttons and display
- Basys3_VendingMachine.xdc - constraints

On the board BTNL = nickel, BTNR = dime, BTNC = reset, LED0 = S (soda), LED1 = R (nickel back), and the display shows the amount from 0000 to 0030.

Run Instructions: Create a new project for the Basys3 board. Add all the .v files except the two testbenches as design sources, add VendingMachine_TB and VendingMachine_Top_TB as simulation sources, and add Basys3_VendingMachine.xdc as the constraint. Set VendingMachine_Top as the top module. Run Synthesis, Implementation and Generate Bitstream, then program the device.

Example: Press BTNR twice and BTNL once. The display goes 0010, 0020, 0025, LED0 turns on for one second, then it goes back to 0000.
