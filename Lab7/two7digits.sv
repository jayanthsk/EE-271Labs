module two7digits (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW);
 output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
 output logic [9:0] LEDR;
 input logic [3:0] KEY;
 input logic [9:0] SW;

 seg7digits upper (.bcd(SW[3:0]), .leds(HEX0));
 seg7digits lower (.bcd(SW[7:4]), .leds(HEX1));
 assign HEX2 = '1;
 assign HEX3 = '1;
 assign HEX4 = '1;
 assign HEX5 = '1;
endmodule 

module two7digits_testbench();
 logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
 logic [9:0] LEDR;
 logic [3:0] KEY;
 logic [9:0] SW;

 two7digits dut (.HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .KEY, .LEDR,
.SW);

 // Try all combinations of inputs.
 integer i;
 initial begin

 SW[8] = 1'b1;
 SW[9] = 1'b1;
 
 for(i = 0; i < 256; i++) begin
 SW[7:0] = i; #10;
 end

 end
endmodule
