`timescale 1ns/1ns

module tb_solver();

   // Inputs
   reg clk;
   reg reset;
   reg start;
   reg modesel;
   reg [4:0] in;

   // Outputs
   wire [3:0] HEX4, HEX3, HEX1, HEX0;
   wire LED_alarm;

   // Instantiate the solver module
   solver uut (
      .clk(clk),
      .reset(reset),
      .start(start),
      .modesel(modesel),
      .in(in),
      .HEX4(HEX4),
      .HEX3(HEX3),
      .HEX1(HEX1),
      .HEX0(HEX0),
      .LED_alarm(LED_alarm)
   );

   // Clock generation
   always #5 clk = ~clk;

   // Initial values
   initial begin
      clk = 0;
      reset = 1;
		start = 0;
      modesel = 0;
      in = 15; // Initialize with some value
      #10 reset = 0;
		
		#100;
		start = 1;
		#100;
		start = 0;
		
		#10000;
		$stop;

   end

endmodule
