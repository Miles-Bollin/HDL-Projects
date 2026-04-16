` timescale 1ns/1ps

module tb_Synchronizer (
	output reg clk,
	output reg async_data,
	input wire sync_data
);

	initial begin
		clk = 0;
		async_data = 0;
	end

always #10 clk = ~clk;

	initial begin
		#8 async_data = 1;
		#12 async_data = 0;
		#20 async_data = 1;
		#17 async_data = 0;
		#25 async_data = 1;
		#10 async_data = 0;
	end
Synchronizer DUT (.clk(clk), .async_data(async_data), .sync_data(sync_data));
endmodule