`timescale 1ns/1ps

module tb_UART (
	output reg CLOCK_50,
	output reg [9:0] SW,
	input wire [35:0] GPIO

);


UART DUT (
	.CLOCK_50(CLOCK_50),
	.SW(SW),
	.GPIO(GPIO)
);

initial begin 
	SW[0] = 1;
	CLOCK_50 = 0;
end

always #10 CLOCK_50 = ~CLOCK_50;

initial begin
	#50	SW[0] = 0;
	
end
endmodule