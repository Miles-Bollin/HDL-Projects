module StateMachine (
	input wire CLOCK_50,
	input wire reset,
	input wire key1,
	output reg load, enable
);

	wire pulse_roll;
	wire [9:0] pulse_count;

Timer_8_68us uartTime (
	.CLOCK_50(CLOCK_50),
	.reset(reset),
	.rollover(pulse_roll),
	.count(pulse_count)
);


localparam
	WAIT_KEY	= 3'd0,
	LOAD_PULSE	= 3'd1,
	FIRST_EN	= 3'd2,
	ENABLE_PULSE	= 3'd3,
	WAIT_868	= 3'd4;


	reg [2:0] State, Next_State;
	reg [3:0] enable_count;

always @(*) begin
	case (State)
		WAIT_KEY:	Next_State = (key1) ? LOAD_PULSE : WAIT_KEY;
		LOAD_PULSE:	Next_State = FIRST_EN;
		FIRST_EN:	Next_State = WAIT_868;
		ENABLE_PULSE:	Next_State = WAIT_868;
		WAIT_868:	Next_State = (pulse_roll) ? ((enable_count == 4'd9) ? WAIT_KEY : ENABLE_PULSE) : WAIT_868;
	default: Next_State = WAIT_KEY;
	endcase
end

always @(posedge CLOCK_50) begin
	if (reset)
		State <= WAIT_KEY;
	else
		State <= Next_State;
end

always @(posedge CLOCK_50) begin
	if (reset) begin
		load 		<= 0;
		enable 		<= 0;
		enable_count 	<= 0;
	end else begin
		load <= 0;
		enable <= 0;

		case (State)
			LOAD_PULSE: load <= 1;
			FIRST_EN: begin
				enable_count <=0;
				enable <= 1;
			end

			ENABLE_PULSE: begin
				enable_count <= enable_count + 1;
				enable <= 1;
			end
		endcase
	end

end

endmodule