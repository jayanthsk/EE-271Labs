//Lab 5 main sv file
module seatac_lights (clk, reset, sw1, sw0, led0, led1, led2);
	input logic clk, reset, sw1, sw0;
	output logic led0, led1, led2;
	// State variables
	enum { s_010, s_101, s_100rl, s_001rl, s_010rl, s_100lr, s_001lr, s_010lr} ledState, nledState;

	// output logic and next state logic
	always_comb begin
			case (ledState)
				s_010: begin
					led0 = 1'b0;
					led1 = 1'b1;
					led2 = 1'b0;
					
					if(sw1) nledState = s_010lr;
					else if(sw0) nledState = s_010rl;
					else nledState = s_101;
				end
			
				s_101: begin
					led0 = 1'b1;
					led1 = 1'b0;
					led2 = 1'b1;
					
					if(sw1) nledState = s_010lr;
					else if(sw0) nledState = s_010rl;
					else nledState = s_010;
				end
					
				s_010rl: begin
					led0 = 1'b0;
					led1 = 1'b1;
					led2 = 1'b0;
					
					if(sw1) nledState = s_001lr;
					else if(sw0) nledState = s_100rl;
					else nledState = s_010;
				end
				
				s_100rl: begin
					led0 = 1'b1;
					led1 = 1'b0;
					led2 = 1'b0;
					
					if(sw1) nledState = s_010lr;
					else if(sw0) nledState = s_001rl;
					else nledState = s_010;
				end
						
				s_001rl: begin
					led0 = 1'b0;
					led1 = 1'b0;
					led2 = 1'b1;
					
					if(sw1) nledState = s_100lr;
					else if(sw0) nledState = s_010rl;
					else nledState = s_010;
				end
				
				s_010lr: begin
					led0 = 1'b0;
					led1 = 1'b1;
					led2 = 1'b0;
					
					if(sw1) nledState = s_001lr;
					else if(sw0) nledState = s_100rl;
					else nledState = s_010;
				end
				
				s_100lr: begin
					led0 = 1'b1;
					led1 = 1'b0;
					led2 = 1'b0;
					
					if(sw1) nledState = s_010lr;
					else if(sw0) nledState = s_001rl;
					else nledState = s_010;
				end
					
				s_001lr: begin
					led0 = 1'b0;
					led1 = 1'b0;
					led2 = 1'b1;
					
					if(sw1) nledState = s_100lr;
					else if(sw0) nledState = s_010rl;
					else nledState = s_010;
				end
			endcase
	end
	
	// DFFs
	always_ff @(posedge clk) begin
		if (reset)
			ledState <= s_010;
		else
			ledState <= nledState;
	end
endmodule

module seatac_lights_testbench();
	logic clk, reset, sw1, sw0;
	logic led0, led1, led2;

	seatac_lights dut (clk, reset, sw1, sw0, led0, led1, led2);

	// Set up a simulated clock.
	parameter CLOCK_PERIOD=100;
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
	end

 // Set up the inputs to the design. Each line is a clock cycle.
	initial begin
									@(posedge clk);
		reset <= 1;				@(posedge clk); // Always reset FSMs at start
		reset <= 0; sw1 <= 0; sw0 <= 0; 	@(posedge clk);
									@(posedge clk);
									@(posedge clk);
									@(posedge clk);
		sw1 <= 1; sw0 <= 0;					@(posedge clk);
		sw1 <= 0; sw0 <= 0; 					@(posedge clk);
		sw1 <= 1; sw0 <= 0; 					@(posedge clk);
									@(posedge clk);
									@(posedge clk);
									@(posedge clk);
		sw1 <= 0; sw0 <= 1;					@(posedge clk);
		sw1 <= 0; sw0 <= 0; 					@(posedge clk);
		sw1 <= 0; sw0 <= 1; 					@(posedge clk);
									@(posedge clk);
									@(posedge clk);
									@(posedge clk);
									
		sw1 <= 0; sw0 <= 0;					@(posedge clk);
								@(posedge clk);
		$stop; // End the simulation.
	end
endmodule 
