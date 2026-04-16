module shift_reg #(parameter WIDTH = 8) (		//width = numBits
	input wire CLOCK_50,
	input wire reset, load, enable,
	input wire [WIDTH - 1:0] data_in,
	input wire [3:0] count,				// num bits
	output reg data_out,
	output reg done
);

	reg [WIDTH-1:0] shift_reg;
	reg [3:0] shift_count;

	always @(posedge CLOCK_50) begin
		if (reset) begin
			shift_reg <= 0;
			data_out <= 0;
			done <= 0;
			shift_count <= 0;
		end else begin
			if (load) begin
				shift_reg <= data_in;
				shift_count <= count;
				done <= 0;
			end else if (enable && !done) begin
				data_out <= shift_reg[WIDTH-1];		//MSB out
				shift_reg <= {shift_reg[WIDTH-2:0], 1'b0};	// left shift
				if (shift_count == 3'd1)
					done <= 1;	//last bit out
				else
					shift_count <= shift_count - 1;
			end
		end
	end
endmodule