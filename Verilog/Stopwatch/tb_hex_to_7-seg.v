` timescale 1ns/1ps

module tb_hex_to_7_seg (
	output reg [3:0] hex,
	input wire [6:0] seg
);

	initial begin
		hex = 0;
	end

	initial begin
		for (hex = 0; hex < 9; hex = hex + 1) begin
			#10;
		end
	end
	
	hex_to_7_seg DUT (.hex(hex), .seg(seg));
endmodule