module Stopwatch (
	input [9:0] SW,
	input [1:0] KEY,
	input CLOCK_50,
	output [7:0] HEX0,
	output [7:0] HEX1,
	output [7:0] HEX2,
	output [7:0] HEX3,
	output [7:0] HEX4,
	output [7:0] HEX5
);
	wire key_sync1, rise1, fall1, key_sync0, rise0, fall0, tick100ms, run;
	wire reset = rise0;
	wire rollover0, rollover1, rollover2, rollover3, rollover4, rollover5;
	wire [3:0] count0, count1, count2, count3, count4, count5;

Synchronizer keySync1 (.async_data(~KEY[1]), .clk(CLOCK_50), .sync_data(key_sync1));
EdgeDetector keyEdge1 (.data_in(key_sync1), .clk(CLOCK_50), .rising(rise1), .falling(fall1));

Synchronizer keySync0 (.async_data(~KEY[0]), .clk(CLOCK_50), .sync_data(key_sync0));
EdgeDetector keyEdge0 (.data_in(key_sync0), .clk(CLOCK_50), .rising(rise0), .falling(fall0));

t_flipflop tff (.clk(CLOCK_50), .reset(1'b0), .t(rise1), .Q(run));

Timer_100ms timer (.CLOCK_50(CLOCK_50), .reset(reset), .rollover(tick100ms), .count());


Counter_4bit counter0 (.clk(CLOCK_50), .enable(run & tick100ms), .reset(reset), .Q(count0), .rollover(rollover0));
hex_to_7_seg display0 (.hex(count0), .seg(HEX0));

Counter_4bit counter1 (.clk(CLOCK_50), .enable(run & rollover0), .reset(reset), .Q(count1), .rollover(rollover1));
hex_to_7_seg display1 (.hex(count1), .seg(HEX1));

Counter_4bit counter2 (.clk(CLOCK_50), .enable(run & rollover1), .reset(reset), .Q(count2), .rollover(rollover2));
hex_to_7_seg display2 (.hex(count2), .seg(HEX2));

Counter_4bit #(5) counter3 (.clk(CLOCK_50), .enable(run & rollover2), .reset(reset), .Q(count3), .rollover(rollover3));
hex_to_7_seg display3 (.hex(count3), .seg(HEX3));

Counter_4bit counter4 (.clk(CLOCK_50), .enable(run & rollover3), .reset(reset), .Q(count4), .rollover(rollover4));
hex_to_7_seg display4 (.hex(count4), .seg(HEX4));

Counter_4bit counter5 (.clk(CLOCK_50), .enable(run & rollover4), .reset(reset), .Q(count5), .rollover(rollover5));
hex_to_7_seg display5 (.hex(count5), .seg(HEX5));

endmodule
