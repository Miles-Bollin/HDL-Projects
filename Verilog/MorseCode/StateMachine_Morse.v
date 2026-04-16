module StateMachine_Morse(
	input wire CLOCK_50,
	input wire [9:0] SW,	// sw9 f/trigger
	input wire [1:0] KEY,	//key1 f/reset
	output wire [9:0] LEDR
);

wire trigger, reset, enable_timer, done;
wire [2:0] letter;
reg [11:0] morse_patt;
reg [3:0] morse_len;
reg [2:0] State, Next_State;

assign trigger = ~KEY[1];
assign reset = ~KEY[0];
assign letter = SW[2:0];
assign LEDR[9:1] = 9'b000000000;


localparam 	IDLE = 3'd0,
		LOAD = 3'd1,
		SEND = 3'd2,
		DONE = 3'd3;

// Morse Code bit sel
localparam	A = 3'b000,
		B = 3'b001,
		C = 3'b010,
		D = 3'b011,
		E = 3'b100,
		F = 3'b101,
		G = 3'b110,
		H = 3'b111;

//This module implements the state register and handles reset and enable.
always @(posedge CLOCK_50) begin
	if (reset)
		State <= IDLE;
	else
		State <= Next_State;
end

//State transition logic
always @(*) begin
	case(State)
		IDLE:		Next_State = (trigger) ? LOAD : IDLE;	//if trig -> LOAD
		LOAD:		Next_State = SEND;
		SEND:		Next_State = (done && enable_timer) ? DONE : SEND;
		DONE:		Next_State =  (trigger) ? DONE : IDLE;
		default:	Next_State = IDLE;
	endcase
end

// Morse letter logic
always @(*) begin
	case (letter)
		A: begin morse_patt = 12'b101110_000000; morse_len = 3'd6; end
		B: begin morse_patt = 12'b1110101010_00; morse_len = 4'd10; end
		C: begin morse_patt = 12'b111010111010; morse_len = 4'd12; end
		D: begin morse_patt = 12'b11101010_0000; morse_len = 3'd8; end
		E: begin morse_patt = 12'b10_0000000000; morse_len = 3'd2; end
		F: begin morse_patt = 12'b1010111010_00; morse_len = 4'd10; end
		G: begin morse_patt = 12'b1110111010_00; morse_len = 4'd10; end
		H: begin morse_patt = 12'b10101010_0000; morse_len = 3'd8; end
		default: begin morse_patt = 12'b0; morse_len = 3'd0; end
	endcase
end

shift_reg #(.WIDTH(12)) morse_shift (
	.CLOCK_50(CLOCK_50),
	.reset(reset),
	.load(State == LOAD),
	.enable(enable_timer),
	.data_in(morse_patt),
	.count(morse_len),
	.data_out(LEDR[0]),
	.done(done)
);

Timer #(.COUNT(250)) timer_250ms (
	.CLOCK_50(CLOCK_50),
	.reset(reset),
	.rollover(enable_timer),
	.count()
);
// Test timer f/tb_ only
//Timer #(.COUNT(1)) timer_500ms (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(enable_timer), .count());

//assign LEDR[3:0] = Digit;
//assign LEDR[9:4] = 6'b000000;
//assign Enable = 1'b1;//Comment this out to test on board
endmodule
