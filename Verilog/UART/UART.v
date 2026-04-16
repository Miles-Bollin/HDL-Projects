module UART (
    input wire CLOCK_50,
    input wire [9:0] SW,
    input wire [1:0] KEY,
    inout wire [35:0] GPIO,
    output wire [9:0] LEDR
);

    wire load_pulse, enable_pulse, tx_out, reset;
    assign reset = SW[9];

    // Synchronize the asynchronous UART input to our clock
    reg rx_sync1, rx_sync2;
    always @(posedge CLOCK_50) begin
        rx_sync1 <= GPIO[0];
        rx_sync2 <= rx_sync1;
    end
    wire rx_data = rx_sync2;

    // State Machine controls the timing
    StateMachineTX SM(
        .CLOCK_50(CLOCK_50),
        .reset(reset),
        .load(load_pulse),
        .rx_line(rx_data),   // Input is the synchronized UART line
        .enable(enable_pulse)
    );

    wire [7:0] uart_data_bits;

    // Shift register is now a "slave" to the State Machine
    shift_regTX uart_in (
        .CLOCK_50(CLOCK_50),
        .reset(reset),
        .enable(enable_pulse),
        .data_in(rx_data),
        .data_bits(uart_data_bits)
    );

    assign LEDR[9:8] = 2'b00;
    assign LEDR[7:0] = uart_data_bits;

    assign GPIO[35:2] = {34{1'bz}};
    assign GPIO[1] = 1'bz; // Not transmitting
    assign GPIO[0] = 1'bz; // Input (High Z)
endmodule

