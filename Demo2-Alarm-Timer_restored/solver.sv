// timer(0-30) and alarm clock
// HEX5 = mode(0 or 1), HEX4-3 = setup value, HEX2 = empty
// HEX1-HEX0 = current value in decimal 
`timescale 1ns/1ns
module solver(
   input  logic        clk,
	input  logic        reset_n,
	input  logic        start_n,
	input  logic        modesel,     // 0 for alarm clock, 1 for timer
	input  logic [4:0]  in,          // alarm value or timer range, max = in
	output logic [3:0]  HEX4, HEX3,  // display the input in decimal format
	output logic [3:0]  HEX1, HEX0,  // for the 2 HEXs showing the value changing
	output logic        LED_alarm
	);
	
	logic [4:0] cur_value;
	
	// display the input value and the current value in decimal
	always_comb begin
		HEX4 = in / 10;
		HEX3 = in % 10;
		HEX1 = cur_value / 10;
		HEX0 = cur_value % 10;
		end
	
	// clk_1s generation
	parameter t = 25;
	logic [t:0] cnt;
	logic clk1s;
	always_ff@(posedge clk) begin
		if (!reset_n) begin
			cnt <= 'd0;
			clk1s <= 'b0;
			end
		else begin
			if (cnt[t] == '1) begin
				cnt <= 'd0;
				clk1s <= ~clk1s;
				end
			else
				cnt <= cnt + 'd1;
			end
		end
	
	// counter for the timer/alarm
	parameter ALARM = '0, TIMER = '1;
	always_ff@(posedge clk1s) begin
		if (!start_n) begin
			cur_value <= modesel ? 'd0 : in;
			LED_alarm <= '0;
			end
		else begin
			case(modesel)
				ALARM: begin
					if (cur_value == 'd0) begin
						cur_value <= cur_value;
						LED_alarm <= '1;
						end
					else begin
						cur_value <= cur_value - 'd1;
						end
					end
				
				TIMER: begin
					if (cur_value == in) begin
						cur_value <= 'd0;
						end
					else begin
						cur_value <=  cur_value + 'd1;
						end
					end
			endcase
		end
	end
							
							

	
	

endmodule
