//This module is provided to the ECE4623/5623 class to be used freely in any
//class project.
module Synchronizer(
	input wire async_data,clk,
	output reg sync_data
);

reg delay1, delay2;

always @(posedge clk) begin //Three-stage synchronizer
	sync_data <= delay2;
	delay2 <= delay1;
	delay1 <= async_data;
end

endmodule
