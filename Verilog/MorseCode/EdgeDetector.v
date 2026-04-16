//This module is provided to the ECE4623/5623 class to be used freely in any
//class project.
module EdgeDetector(
	input wire data_in,clk,
	output reg rising, falling
);

reg old_data;

always @(posedge clk) begin
	old_data <= data_in;
end

always @(*) begin
	rising = data_in & ~old_data;
	falling = ~data_in & old_data;
end

endmodule
