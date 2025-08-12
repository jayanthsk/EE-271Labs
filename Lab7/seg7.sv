module seg7 (bcd, leds0, leds1, leds2, leds3, leds4, leds5);
//This code refers to the seg 7 word making and marking device. See Seg7digits.sv for the other version
 input logic [2:0] bcd;
 output logic [6:0] leds0, leds1, leds2, leds3, leds4, leds5;

 always_comb begin
 case (bcd)
 // Light: 6543210
 3'b000: begin
		leds0 = 7'b0000110; // Selfi(E) (camera) 
		leds1 = 7'b1111011; // self(i)e lebled as lower half of (i)
		leds2 = 7'b0001110; // sel(f)ie
		leds3 = 7'b1111001; // se(l)fie
		leds4 = 7'b0000110; // s(e)lfie
		leds5 = 7'b0010010; // (s)elfie
	end
		
 3'b001: begin
		leds0 = 7'b1111000; // ba(T) (Labeled as 7)
		leds1 = 7'b0001000; // b(A)T
		leds2 = 7'b0000011; // (b)aT (Labeled as 7)
		leds3 = 7'b1111111; // baT (none)
		leds4 = 7'b1111111; // baT (none)
		leds5 = 7'b1111111; // baT (none)
	end
	
	
 3'b011: begin
		leds0 = 7'b1111000; // co(T)
		leds1 = 7'b1000000; // c(o)t
		leds2 = 7'b1000110; // (c)oT
		leds3 = 7'b1111111; // coT (none)
		leds4 = 7'b1111111; // coT (none)
		leds5 = 7'b1111111; // coT (none)
	end
	
 3'b100: begin
		leds0 = 7'b1111000; // table(T)
		leds1 = 7'b0000110; // tabl(E)T
		leds2 = 7'b1111001; // tab(l)eT
		leds3 = 7'b0000011; // ta(b)leT
		leds4 = 7'b0001000; // t(a)bleT
		leds5 = 7'b1111000; // (t)ableT
	end
		
 3'b101: begin
		leds0 = 7'b0000110; // tabl(E)
		leds1 = 7'b1111001; // tab(l)E
		leds2 = 7'b0000011; // ta(b)lE
		leds3 = 7'b0001000; // t(a)blE
		leds4 = 7'b1111000;  // (t)ablE
		leds5 = 7'b1111111; // tablE (none)
	end
		
 3'b110: begin
		leds0 = 7'b1111001; // bal(l) labled as 1
		leds1 = 7'b1111001; // ba(l)l labled as 1
		leds2 = 7'b0001000; // b(a)ll
		leds3 = 7'b0000011; // (b)all
		leds4 = 7'b1111111; // ball (none)
		leds5 = 7'b1111111; // ball (none)
	end

 default: begin
		leds0 =7'bX;
		leds1 =7'bX;
		leds2 =7'bX;
		leds3 =7'bX;
		leds4 =7'bX;
		leds5 = 7'bX;
	end

 endcase
 end
endmodule 