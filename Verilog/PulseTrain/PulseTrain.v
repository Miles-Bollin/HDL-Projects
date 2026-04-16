
module PulseTrain(
	input wire CLOCK_50,
	input wire [9:0] SW,	//trigger / reset
	output wire [9:0] LEDR	// leds
);

wire reset,  trigger, Enable_Timer;
reg pulse;
wire [2:0] Pulses, Sets;

assign reset = SW[0];
assign trigger = SW[9];
assign Pulses = SW[4:2];
assign Sets = SW[7:5];

reg [3:0] Pulse_Count;	// count all 8 pulses
reg [2:0] Set_Count;	// count number of 8 pulse sets
reg [2:0] State, Next_State;
reg [3:0] delay_sec;

localparam 	RESET = 3'd0,
		PULSE_H = 3'd1,
		PULSE_L = 3'd2,
		LOW2 = 3'd3,
		LOW3 = 3'd4;
		
localparam	DELAY = 9;

//This module implements the state register and handles reset and enable.
always @(posedge CLOCK_50) begin
	if (reset)
		State <= RESET;
	else if (Enable_Timer)
		State<= Next_State;
end

//counters
always @(posedge CLOCK_50) begin
	if(reset) begin
		Pulse_Count <= 0;
		Set_Count <= 0;
		delay_sec <= 0;
	end else if (Enable_Timer) begin
	case(State)
		RESET: begin
			Pulse_Count <= 0;
			Set_Count <=0;
			delay_sec <= 0;
		end
		PULSE_H: begin
			if (Pulse_Count < Pulses + 1)
			Pulse_Count <= Pulse_Count + 1;
		end

		LOW3: begin	// set counter
			Pulse_Count <= 0;
			if (Set_Count < Sets + 1)
			Set_Count <= Set_Count + 1;
		end

		LOW2: begin
			if (delay_sec < DELAY)
				delay_sec <= delay_sec + 1;
			else
				delay_sec <= 0;
		end

		default: begin
			Pulse_Count <= Pulse_Count;
			Set_Count <= Set_Count;
		end
	endcase
	end
end // counter end

//State transition logic
always @(*) begin		// currently trigger stops pulses immediatly regardless of count
	case(State)
		RESET:		Next_State = (trigger) ? PULSE_H: RESET;
		PULSE_H:	Next_State = PULSE_L;
		PULSE_L:	Next_State = (Pulse_Count < Pulses + 1) ? PULSE_H : LOW2;
		LOW2:		Next_State = (delay_sec < DELAY) ? LOW2 : LOW3;
		LOW3:		Next_State = (Set_Count < Sets) ? PULSE_H : RESET;
		default:	Next_State = RESET;
	endcase
end

//Output decode logic
always @(*) begin
	case(State)
		RESET:		pulse = 1'b0;
		PULSE_H:	pulse = 1'b1;
		PULSE_L:	pulse = 1'b0;
		LOW2:		pulse = 1'b0;
		LOW3:		pulse = 1'b0;
		default: 	pulse = 1'b0;
	endcase
end


Timer #(.COUNT(250)) timer_250ms (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(Enable_Timer), .count());

assign LEDR[0] = pulse;
assign LEDR[9:1] = 9'b0;
endmodule
