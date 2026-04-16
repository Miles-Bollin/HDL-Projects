module StateMachine(
	input wire CLOCK_50,
	input wire [9:0] SW,	// sw9 f/trigger
	input wire [1:0] KEY,	//key1 f/reset
	output wire [9:0] LEDR,
	output wire [7:0] HEX4
);

wire trigger, reset, Enable_timer;
reg [3:0] Digit;
reg [2:0] State, Next_State;

assign reset = ~KEY[1];
assign trigger = SW[9];

localparam 	RESET = 3'd0,
		PULSE_H = 3'd1,
		PULSE_L = 3'd2,
		LOW2 = 3'd3,
		LOW3 = 3'd4;

//This module implements the state register and handles reset and enable.
always @(posedge CLOCK_50) begin
	if (reset)
		State <= RESET;
	else if (Enable_timer)
		State <= Next_State;
	else
		State <= State;
end

//State transition logic
always @(*) begin
	case(State)
		RESET:		Next_State = (trigger) ? PULSE_H: RESET;
		PULSE_H:	Next_State = (trigger) ? PULSE_L: LOW2;
		PULSE_L:	Next_State = (trigger) ? PULSE_H: LOW2;
		LOW2:		Next_State =  LOW3;
		LOW3:		Next_State = (trigger) ? PULSE_H : RESET;
		default:	Next_State = RESET;
	endcase
end

//Output decode logic
always @(*) begin
	case(State)
		RESET:		Digit = 4'd0;
		PULSE_H:	Digit = 4'd8;
		PULSE_L:	Digit = 4'd2;
		LOW2:		Digit = 4'd7;
		LOW3:		Digit = 4'd4;
		default: 	Digit = 4'b0;
	endcase
end

hex_to_7_seg disp4 (.hex(Digit), .seg(HEX4));
Timer #(.COUNT(500)) timer_500ms (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(Enable_timer), .count());
// Test timer f/tb_ only
//Timer #(.COUNT(1)) timer_500ms (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(Enable_timer), .count());

assign LEDR[3:0] = Digit;
assign LEDR[9:4] = 6'b000000;
//assign Enable = 1'b1;//Comment this out to test on board
endmodule
