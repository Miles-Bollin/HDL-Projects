
module Counter_4bit #(parameter MAX = 9) (
	input clk,
	input enable,
	input reset,
	output reg rollover,
	output reg [3:0] Q
);

	always @(posedge clk) begin
		if (reset) begin
			Q <= 4'd0;
			rollover <= 1'b0;
		end
		else if (enable) begin
			if (Q == MAX) begin
				Q <= 4'd0;
				rollover <= 1'b1;
			end
			else begin
				Q <= Q + 1;
				rollover <= 1'b0;
			end
		end
		else begin
			rollover <= 1'b0;
		end
	end
endmodule