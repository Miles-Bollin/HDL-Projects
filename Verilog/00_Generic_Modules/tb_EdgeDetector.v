` timescale 1ns/1ps

module tb_EdgeDetector (
	output reg clk,
	output reg data_in,
	input wire rising,
	input wire falling
);

	initial begin
		clk = 0;
		data_in = 0;
	end

always #10 clk = ~clk;

	initial begin
		#15 data_in = 1;
		#10 data_in = 0;
		#35 data_in = 1;
		#60 data_in = 0;
	end

EdgeDetector DUT(.clk(clk), .data_in(data_in), .rising(rising), .falling(falling));
endmodule