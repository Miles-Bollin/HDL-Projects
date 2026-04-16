// 8.68us = 434 cycles at 50MHz
module Timer_8_68us (
    input CLOCK_50,
    input reset,
    output reg rollover,
    output reg [9:0] count
);
    parameter countLIM = 434 - 1; 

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




