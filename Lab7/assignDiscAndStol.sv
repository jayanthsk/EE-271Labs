module assignDiscAndStol (stolen, discount, U, P, C, Mark);
	output logic stolen, discount;
	input logic U, P, C, Mark;
	//Note that the stolenC, mark and P refer to the intermediate
	//   steps taken to get Mark-Bar, C-Bar and P-Bar
	logic discountAnd, stolenOr, stolenC;
	
	// This checks whether or not there is a discount attached
	//    to the given UPC code. 
	//    This is done via the formula: P + CU
	and discountAnding (discountAnd, C, U);
	or discountOring (discount, P, discountAnd);
	
	// This checks whether the item is stolen or not.
	//    This is done via the formula: ~Mark  ~P  (U + ~C)
	not stolenInverseC (stolenC, C);
	nor stolenNoring (stolenOr, U, stolenC);
	nor stolenFinalCalc (stolen, P, Mark, stolenOr);
endmodule 