module DiscountOrStolen (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW);
 output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
 output logic [9:0] LEDR;
 input logic [3:0] KEY;
 input logic [9:0] SW;

 assignDiscAndStol s (.stolen(LEDR[0]), .discount(LEDR[1]), .U(SW[9]), .P(SW[8]), .C(SW[7]), .Mark(SW[0]));
 assign HEX0 = '1;
 assign HEX1 = '1;
 assign HEX2 = '1;
 assign HEX3 = '1;
 assign HEX4 = '1;
 assign HEX5 = '1;
endmodule 

module DiscountOrStolen_testbench();
 logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
 logic [9:0] LEDR;
 logic [3:0] KEY;
 logic [9:0] SW;

 DiscountOrStolen dut (.HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .KEY, .LEDR,
.SW);

 // Try all combinations of inputs.
 integer i;
 initial begin
 SW[6] = 1'b0;
 SW[1] = 1'b0;
 SW[5] = 1'b0;
 SW[4] = 1'b0;
 SW[3] = 1'b0;
 SW[2] = 1'b0;
 
 SW[0] = 1'b1;
 for(i = 0; i < 8; i++) begin
 SW[9:7] = i; #10;
 end
 
 SW[0] = 1'b0;
 for(i = 0; i < 8; i++) begin
 SW[9:7] = i; #10;
 end
 
 end
endmodule
