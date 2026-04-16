// 4.34us = 217 cycles at 50MHz
module Timer_4_34us (
    input CLOCK_50,
    input reset,
    output reg rollover
);
    parameter countLIM = 217 - 1;
    reg [9:0] count;

    always @(posedge CLOCK_50) begin
        if (reset) begin
            count <= 0;
            rollover <= 0;
        end else if (count == countLIM) begin
            count <= 0;
            rollover <= 1;
        end else begin
            count <= count + 1;
            rollover <= 0;
        end
    end
endmodule