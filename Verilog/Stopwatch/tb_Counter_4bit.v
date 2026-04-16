

` timescale 1ns/1ps

module tb_Counter_4bit (
	output reg clk,
	output reg enable,
	output reg reset,
	input wire rollover,
	input wire [3:0] Q
);

	initial begin
		clk = 1;
		enable = 1;
		reset = 1;
	end

always #10 clk = ~clk; // always #n should constantly run the code following it every n untis
	initial begin
		#50 reset = 0; enable = 1;
		#40 enable = 0; 
		#60 enable = 1;
	end

Counter_4bit DUT (.rollover(rollover), .clk(clk), .enable(enable), .reset(reset), .Q(Q));

endmodule