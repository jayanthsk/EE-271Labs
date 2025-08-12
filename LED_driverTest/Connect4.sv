module Connect4 (Clock, Reset, red, green, SW);
	input logic Clock, Reset; //reset = SW[9] 
	output logic [15:0][15:0] red, green;
	input logic [8:0] SW; //game controlls -> sw[7:0]
	
	//Thus SW[8] is free for testing purposes
	
	//used as an output for "Check if any pressed" method
	logic anypressed;
	checkIfAnyPressed chec (.Clock(Clock), .toggled(anypressed), .SW(SW[7:0]));
	
	//used as output for "Player Turn" method
	logic [1:0] playerTurn;
	playerTurn turnTables (.Clock(Clock), .Reset(Reset), .toggled(anypressed), .pres(playerTurn));
	
	//Player one will be red and player two will be green
	
	
	
	
endmodule 

//starts with player one playing. He/she will toggle the switches,
//the code checks if the switch is on, if so, it will output "2'b01" for player one and "2'b10" for player 2
// any other output is hold -> decided that the output is 2'b00

//THis method is only useful for figuring out whose turn it is. Not which switch was toggled.
module playerTurn(Clock, Reset, toggled, pres);
	input logic Clock, Reset;
	input logic toggled;
	output logic [1:0] pres;
	reg [1:0] PS, NS;
	parameter [1:0] on1 = 2'b00, hold1 = 2'b01, on2 = 2'b10, hold2 = 2'b11;

	always @(*)
	case(PS)
		on1:	if (toggled) NS = hold1;
				else NS = on1;
		hold1: if (toggled) NS = hold1;
				else NS = on2;
		on2: 	if (toggled) NS = hold2;
				else NS = on2;
		hold2: if (toggled) NS = hold2;
				else NS = on1;
	endcase
	
	always @(*)
	case(PS)
		on1: pres = 2'b01;
		hold1: pres = 2'b00;
		on2: pres = 2'b10;
		hold2: pres = 2'b00;
	endcase
		
	always @(posedge Clock)
		if (Reset) PS <= on1;
		else PS <= NS;
	
endmodule

//checks if any of the given SW is toggled on. IF so, toggled is 1 else toggled is 0
module checkIfAnyPressed (Clock, toggled, SW);
	output logic toggled;
	input logic Clock;
	input logic [7:0] SW;
	
	always @(*)
		if(SW > 8'b00000000) toggled = 1;
		else toggled = 0;
		
endmodule 

//checks if the given curr, adj1, adj2 and adj3 are the same. Also checks if curr is not blank
//if the curr is not blank and every one of the 4 spots are the same, output is 1 else
//output is 0
module single4Check (Clock, Reset, curr, adj1, adj2, adj3, match);
	input logic Clock, Reset;
	input logic [1:0] curr, adj1, adj2, adj3;
	output logic match;
	
	reg PS, NS;
	parameter mat0 = 0, mat1 = 1;

	always @(*)
	case(PS)
		mat0: begin 
					if((curr != 2'b00) & (curr == adj1) & (curr == adj2) & (curr == adj3)) NS = mat1;
					else NS = mat0;
					match <= NS;
				end
		mat1: begin 
					NS = mat1;
					match <= NS;
				end
	endcase
	
	always @(posedge Clock) begin 	
		if (Reset) PS <= mat0;
		else PS <= NS;
	end 
endmodule 


