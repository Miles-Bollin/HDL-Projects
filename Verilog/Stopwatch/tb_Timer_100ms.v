
` timescale 1ns/1ps

module tb_Timer_100ms (
	output reg CLOCK_50,
	output reg reset,
	input wire rollover,
	input wire [26:0] count
);

	initial begin
		CLOCK_50 = 1;
		reset = 1;
	end

always #10 CLOCK_50 = ~CLOCK_50;

	initial begin
		#50	reset = 0;
	end
Timer_100ms DUT (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(rollover), .count(count));

endmodule