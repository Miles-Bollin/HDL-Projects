` timescale 1ns/1ps

module tb_shift_reg (
	output reg CLOCK_50,
	output reg reset,
	output reg load,
	output reg enable,
	output reg [7:0] data_in,
	output reg [2:0] count,
	input wire data_out,
	input wire done
);

initial begin
	CLOCK_50 = 0;
	reset = 1;
	load = 0;
	enable = 0;
	data_in = 8'b10100000;
	count = 3'd2;
end

always #10 CLOCK_50 = ~CLOCK_50;

initial begin
	#50 reset = 0;
	#20 load = 1;
	#20 load = 0;
	
	repeat(2) begin
		#100 enable = 1;
		#20 enable = 0;
	end
end

shift_reg DUT (
	.CLOCK_50(CLOCK_50),
	.reset(reset),
	.load(load),
	.enable(enable),
	.data_in(data_in),
	.count(count),
	.data_out(data_out),
	.done(done)
);

endmodule