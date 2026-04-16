module t_flipflop (
	input wire clk,
	input wire t,
	input wire reset,
	output reg Q
);
initial begin
Q = 0;
end
	always @(posedge clk) begin
		if (reset)
			Q <= 0;
		else if (t)
			Q <= ~Q;
	end
endmodule