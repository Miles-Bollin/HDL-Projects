` timescale 1ns/1ps

module tb_Stopwatch (
	output reg [9:0] SW,
	output reg KEY0,
	output reg CLOCK_50,
	input wire [9:0] LEDR,
	input wire [7:0] HEX0
);

	initial begin
		SW = 10'b0;
		KEY0 = 0;
		CLOCK_50 = 0;
	end
always #10 CLOCK_50 = ~CLOCK_50;

	initial begin
		#40 SW = 1'd0;
		#40 SW = 1'd1;
		#40 SW = 1'd2;
		#40 SW = 1'd3;
		#40 SW = 1'd4;

		#20 KEY0 = 1;
		#40 KEY0 = 0;
		#50 KEY0 = 1;
		#40 KEY0 = 0;
		#50 KEY0 = 1;
		#40 KEY0 = 0;
	end
Stopwatch DUT (.SW(SW), .KEY0(KEY0), .CLOCK_50(CLOCK_50), .LEDR(LEDR), .HEX0(HEX0));
endmodule