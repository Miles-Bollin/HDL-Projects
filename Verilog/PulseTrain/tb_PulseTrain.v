` timescale 1ns/1ps

module tb_PulseTrain (
	output reg CLOCK_50,
	output reg [9:0] SW,
	input wire [9:0] LEDR
);


initial begin
	CLOCK_50 = 0;
	forever #20 CLOCK_50 = ~CLOCK_50;
end

initial begin
	SW[0] = 1;
	SW[9] = 0;
end

initial begin
	#30 SW[0] = 0;
	#60 SW[9] = 1;
	#50 SW[9] = 0;
end

PulseTrain DUT (.CLOCK_50(CLOCK_50), .SW(SW), .LEDR(LEDR[0]));

endmodule