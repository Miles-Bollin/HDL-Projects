module MorseCode (
	input wire CLOCK_50,
	input wire [9:0] SW,
	input wire [1:0] KEY,
	output wire [9:0] LEDR
);

	wire sync_trigger, sync_rest, trigger_edge, reset_edge, trigger_fall, reset_fall;

	Synchronizer trigger (
		.clk(CLOCK_50),
		.async_data(~KEY[1]),
		.sync_data(sync_trigger)
	);

	Synchronizer reset (
		.clk(CLOCK_50),
		.async_data(~KEY[0]),
		.sync_data(sync_reset)
	);

	EdgeDetector trigger_key (
		.clk(CLOCK_50),
		.data_in(sync_trigger),
		.rising(trigger_edge),
		.falling(trigger_fall)
	);

	EdgeDetector reset_key (
		.clk(CLOCK_50),
		.data_in(sync_reset),
		.rising(reset_edge),
		.falling(reset_fall)
	);

	StateMachine_Morse statemachine (
		.CLOCK_50(CLOCK_50),
		.SW(SW),
		.KEY({~sync_reset, ~sync_trigger}),
		.LEDR(LEDR)
	);

endmodule