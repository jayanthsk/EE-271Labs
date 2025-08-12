module hexmarker (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW);
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;

	assignDiscAndStol sevenstolChecker (.stolen(LEDR[0]), .discount(LEDR[1]), .U(SW[9]), .P(SW[8]), .C(SW[7]), .Mark(SW[0]));
	seg7 sevenChecker (.bcd(SW[9:7]), .leds0(HEX0), .leds1(HEX1), .leds2(HEX2), .leds3(HEX3), .leds4(HEX4), .leds5(HEX5));
endmodule 

module hexmarker_testbench();
	logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0] LEDR;
	logic [3:0] KEY;
	logic [9:0] SW;

	hexmarker dut (.HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .KEY, .LEDR, .SW);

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
