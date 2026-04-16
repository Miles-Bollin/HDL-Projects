module shift_reg10 (		//width = numBits
	input wire CLOCK_50,
	input wire reset, load, enable,
	input wire [7:0] data_in,
	output reg data_out
);

	reg [9:0] shift_reg;
	reg latch;

	wire pulse_roll;
	wire [9:0] pulse_count;

Timer_8_68us uartTime (
	.CLOCK_50(CLOCK_50),
	.reset(reset),
	.rollover(pulse_roll),
	.count(pulse_count)
);

	always @(posedge CLOCK_50) begin
		if (reset)
			latch <= 0;
		else if (load)
			latch <= 1;
		else if (enable)
			latch <= 1;
		else if (pulse_roll)
			latch <= 0;
	end

	always @(posedge CLOCK_50) begin
		if (reset) begin
			shift_reg <= 10'b0;
			data_out <= 1'b1;
		end else if (load) begin
			shift_reg <= {1'b1, data_in, 1'b0};
		end else if (latch && pulse_roll) begin
			data_out <= shift_reg[0];		//LSB out
			shift_reg <= {1'b1, shift_reg[9:1]};	// right shift
		end
	end
endmodule