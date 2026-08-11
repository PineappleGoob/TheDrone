////////////////////////////////////////////////////////////////////////////////////////////////////
//
//        File: top.v
//      Author: P. Athanas
//        Date: 1/30/17 
//     Version: 4.0 (Modified on 25 January 2024 by J.S. Thweatt)
// Description: This is the top-level model of the solver system.
//              This instances the user's solver and I/O for monitoring the results.
//
////////////////////////////////////////////////////////////////////////////////////////////////////

module top( 
   input         CLOCK_50,                             // 50 MHz clock
   input   [3:0] KEY,                                  // The four active-low pushbuttons on the DE1
	input   [9:0] SW,                                   // The ten slider switches on the DE1
	output  [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0,   // The six hex displays on the DE1
   output  [9:0] LED                                   // The ten red LEDs on the DE1
);

// -----------------
// Wire declarations
// -----------------
	logic [3:0] h4,h3,h1,h0;

	solver u0(
	   .clk       (CLOCK_50), 
		.reset_n   (KEY[0]),
		.start_n   (KEY[1]),
		.modesel   (SW[9]),
		.in        (SW[4:0]),
		.HEX4      (h4),
		.HEX3      (h3),
		.HEX1      (h1),
		.HEX0      (h0),
		.LED_alarm (LED[0])
   );

	
	hex_display d1({3'd0, SW[9]}, HEX5);  // 0 for alarm, 1 for timer
	hex_display d2(h4, HEX4);             // HEX4-3 = setup_values
	hex_display d3(h3, HEX3);
	assign HEX2 = 7'b1111111;             // HEX2 = empty
	hex_display d5(h1, HEX1);           // HEX1-0 = current_values
	hex_display d6(h0, HEX0);
	
   assign LED[9:1] = 9'b0;

endmodule
