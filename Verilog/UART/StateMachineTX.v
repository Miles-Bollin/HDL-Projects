module StateMachineTX (
    input wire CLOCK_50,
    input wire reset,
    input wire rx_line,
    output reg load, enable
);

    reg timer_reset; // Controlled by FSM
    wire first_roll;
    wire pulse_roll;
    
    // Timer for 4.34us (Half Bit)
    Timer_4_34us firstPulse (
        .CLOCK_50(CLOCK_50),
        .reset(reset || timer_reset), // FIX: Connected timer_reset
        .rollover(first_roll)
    );

    // Timer for 8.68us (Full Bit)
    Timer_8_68us uartPulse (
        .CLOCK_50(CLOCK_50),
        .reset(reset || timer_reset), // FIX: Connected timer_reset
        .rollover(pulse_roll)
    );

    localparam
        WAIT_START   = 3'd0,
        LOAD_PULSE   = 3'd1,
        FIRST_EN     = 3'd2,
        ENABLE_PULSE = 3'd3,
        WAIT_868     = 3'd4;

    reg [2:0] State, Next_State;
    reg [3:0] enable_count;

    // Next State Logic
    always @(*) begin
        Next_State = State;
        case (State)
            WAIT_START: begin
                if (rx_line == 1'b0) // Start Bit Detected
                    Next_State = LOAD_PULSE;
            end
            LOAD_PULSE: begin
                if (first_roll) Next_State = FIRST_EN;
            end
            FIRST_EN:     Next_State = WAIT_868;
            ENABLE_PULSE: Next_State = WAIT_868;
            WAIT_868: begin
                if (pulse_roll) begin
                    if (enable_count == 4'd9) // 10 pulses total (Start + 8 Data + Stop)
                        Next_State = WAIT_START;
                    else
                        Next_State = ENABLE_PULSE;
                end
            end
            default: Next_State = WAIT_START;
        endcase
    end

    // State Register
    always @(posedge CLOCK_50) begin
        if (reset) State <= WAIT_START;
        else       State <= Next_State;
    end

    // Output Logic
    always @(posedge CLOCK_50) begin
        if (reset) begin
            load <= 0;
            enable <= 0;
            enable_count <= 0;
            timer_reset <= 1; 
        end else begin
            load <= 0;
            enable <= 0;
            timer_reset <= 0; 

            case (State)
                WAIT_START: begin
                    enable_count <= 0;
                    timer_reset <= 1; // Hold timers at 0
                end
                LOAD_PULSE: begin
                    load <= 1; 
                    // Timers are running now
                end
                FIRST_EN: begin
                    enable <= 1; // Sample Start Bit
                    timer_reset <= 1; // Reset timers for next interval
                end
                ENABLE_PULSE: begin
                    enable <= 1; // Sample Data Bits
                    enable_count <= enable_count + 1;
                    timer_reset <= 1; // Reset timers for next interval
                end
            endcase
        end
    end
endmodule


