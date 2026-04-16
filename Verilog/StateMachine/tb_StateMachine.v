`timescale 1ns/1ps

// this version must be run with the short timer in main StateMachine and f/6ms to see full rollover
module tb_StateMachine (
    output reg CLOCK_50,
    output reg [9:0] SW,
    output reg [1:0] KEY,
    input wire [9:0] LEDR,
    input wire [7:0] HEX4
);

    StateMachine DUT (
        .CLOCK_50(CLOCK_50),
        .SW(SW),
        .KEY(KEY),
        .LEDR(LEDR),
        .HEX4(HEX4)
    );

    initial begin
        CLOCK_50 = 0;
        forever #10 CLOCK_50 = ~CLOCK_50;
    end

    // Initialize inputs
    initial begin
        // Start with reset active (KEY[1] pressed → 0)
        KEY = 2'b01;    // KEY[1]=0 (reset active), KEY[0]=1 unused
        SW  = 10'b0;    // trigger low

        #30 KEY[1] = 1; // release reset at t=30 ns

        #60 SW[9] = 1;
        #50 SW[9] = 0;
        #60 SW[9] = 1;
        #2000000 SW[9] = 0;
    end

endmodule
