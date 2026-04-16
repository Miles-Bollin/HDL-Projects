// instantiate example: Timer #(.COUNT(N) timer_N (...);

module Timer #(parameter COUNT = 100)(	// Count is in mS
	input CLOCK_50,
	input reset,
	output reg rollover,
	output reg [26:0] count
);

localparam countLIM = (50000 * COUNT) - 1;


	always @(posedge CLOCK_50) begin
		if (reset) begin
			count <= 0;	// <= waits until end of block to update. Mostly used for sequaential logic
			rollover <= 0;
		end
		else begin		// check f/countLIM. set rollover to 1 and reset counter at 20
			if (count == countLIM) begin
				count <= 0;
				rollover <=1;
			end
			else begin	// increase count
				count <= count + 1;
				rollover <= 0;
			end
		end
	end

endmodule
