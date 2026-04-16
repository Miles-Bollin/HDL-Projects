` timescale 1ns/1ps

module tb_MorseCode (
	output reg CLOCK_50,
	output reg [9:0] SW,
	output reg [1:0] KEY,
	input wire [9:0] LEDR
);

initial begin
	CLOCK_50 = 0;
	KEY = 2'b00;
	SW = 10'b0;
end

always #10 CLOCK_50 = ~CLOCK_50;

initial begin
	#50 KEY[0] = 1;
	#50 KEY[1] = 1;
	#20 KEY[1] = 0;
	#30 SW[2:0] = 3'b001;
end

endmodule
