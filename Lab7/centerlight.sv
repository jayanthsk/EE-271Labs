/*module centerLight (Clock, Reset, L, R, NL, NR, lightOn, lightNL, lightNR);
	input logic Clock, Reset;
	// L is true when left key is pressed, R is true when the right key
	// is pressed, NL is true when the light on the left is on, and NR
	// is true when the light on the right is on.
	input logic L, R, NL, NR;
	// when lightOn is true, the center light should be on.
	output logic lightOn, lightNL, lightNR;
	// Your code goes here!!
	while(L == 1) begin
		if(NR == 1) begin
			lightOn = 1;
		end
	end
	
	while(R == 1) begin
		if(NL == 1) begin
			lightOn = 1;
		end
	end
	
	if(lightOn == 1) begin
		if(NL == 1) lightNL = 0;
		if(NR == 1) lightNR = 0;
	end
endmodule

module normalLight (Clock, Reset, L, R, NL, NR, lightOn, lightNL, lightNR);
	input logic Clock, Reset;
	// L is true when left key is pressed, R is true when the right key
	// is pressed, NL is true when the light on the left is on, and NR
	// is true when the light on the right is on.
	input logic L, R, NL, NR;
	// when lightOn is true, the normal light should be on.
	output logic lightOn, lightNL, lightNR;
	// Your code goes here!!
	
	while(L) begin
		if(NR) begin
			lightOn = 1;
		end
	end
	
	while(R) begin
		if(NL) begin
			lightOn = 1;
		end
	end
	
	if(lightOn) begin
		if(NL) lightNL = 0;
		if(NR) lightNR = 0;
	end
endmodule 

module edgeLightl (Clock, Reset, L, R, Nedge, Pwin);
	input logic Clock, Reset;
	// L is true when left key is pressed, R is true when the right key
	// is pressed, NL is true when the light on the left is on, and NR
	// is true when the light on the right is on.
	input logic L, R, NL, NR;
	// when lightOn is true, the normal light should be on.
	output logic lightOn, lightNL, lightNR;
	// Your code goes here!!
	
	while(L) begin
		if(Ndge) begin
			lightOn = 1;
		end
	end
	
	if(lightOn) begin
		Pwin = 1;
	end
endmodule

module edgeLightr (Clock, Reset, L, R, Nedge, Pwin);
	input logic Clock, Reset;
	// L is true when left key is pressed, R is true when the right key
	// is pressed, NL is true when the light on the left is on, and NR
	// is true when the light on the right is on.
	input logic L, R, NL, NR;
	// when lightOn is true, the normal light should be on.
	output logic lightOn, lightNL, lightNR;
	// Your code goes here!!
	
	while(R) begin
		if(Ndge) begin
			lightOn = 1;
		end
	end
	
	if(lightOn) begin
		Pwin = 1;
	end
endmodule*/
