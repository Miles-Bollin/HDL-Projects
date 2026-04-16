`timescale 1ns/1ps

// this version must be run with the short timer in main StateMachine and f/6ms to see full rollover
module tb_PulseTrain2 (
    output reg CLOCK_50,
    output reg [9:0] SW,
    input wire [9:0] LEDR
);

    PulseTrain DUT (
        .CLOCK_50(CLOCK_50),
        .SW(SW),
        .LEDR(LEDR)
    );

    initial begin
        CLOCK_50 = 0;
        forever #10 CLOCK_50 = ~CLOCK_50;
    end

    // Initialize inputs
    initial begin
        SW  = 10'b1;    // trigger low
	
	SW[0] = 0;
	#30 SW[0] = 0;
	#60 SW[9] = 1;
	#50 SW[9] = 0;
	#1260;
    end

endmodule
