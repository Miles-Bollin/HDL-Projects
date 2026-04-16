` timescale 1ns/1ps

module tb_StateMachine_Morse (
	output reg CLOCK_50,
	output reg [9:0] SW,
	output reg [1:0] KEY,
	input wire [9:0] LEDR
);

initial begin
	CLOCK_50 = 0;
	SW[9:0] = 10'b0;
	KEY = 2'b11;
end

always #1 CLOCK_50 = ~CLOCK_50;

	integer i;
initial begin
	#5 KEY[0] = 0;
	#5 KEY[0] = 1;

	for (i=0; i < 8; i = i + 1) begin
		SW[2:0] = i;
		KEY[1] = 0;
	#5	KEY[1] = 1;
	#(20*12);
	end
end

StateMachine_Morse DUT (
	.CLOCK_50(CLOCK_50),
	.SW(SW),
	.KEY(KEY),
	.LEDR(LEDR)
);

endmodule