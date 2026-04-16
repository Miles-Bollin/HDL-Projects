module shift_regTX (
    input wire CLOCK_50,
    input wire reset, 
    input wire enable,     // Controlled by State Machine
    input wire data_in,
    output wire [7:0] data_bits
);

    reg [9:0] shift_reg;

    // Extract the middle 8 bits. 
    // Format after 10 shifts: [Stop, D7, D6... D0, Start]
    assign data_bits = shift_reg[8:1]; 

    always @(posedge CLOCK_50) begin
        if (reset) begin
            shift_reg <= 10'b1111111111; // Initialize to Idle (High)
        end else if (enable) begin
            // Shift Right: New bit enters MSB [9], Old LSB [0] drops off
            shift_reg <= {data_in, shift_reg[9:1]};
        end
    end

endmodule


