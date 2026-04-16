` timescale 1ns/1ps

module tb_t_flipflop (
	output reg clk,
	output reg t,
	output reg reset,
	input wire Q
);

	initial begin
		clk = 0;
		reset = 1;
		t = 0;
	end
always #10 clk = ~clk;

	initial begin
		#20 reset = 1'b0;
		#20 t = 1'b1;
		#20 t = 1'b0;
		#20 t = 1'b1;
		#20 t = 1'b0;
		#20 t = 1'b1;
		#20 t = 1'b0;
	end

t_flipflop DUT (.clk(clk), .t(t), .Q(Q), .reset(reset));
endmodule