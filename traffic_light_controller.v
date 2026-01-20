module traffic_light_controller (
    input  clk,
    input  rst,
    output reg R1_G, R1_Y, R1_R,
    output reg R2_G, R2_Y, R2_R
);

    // State encoding (pure Verilog)
    parameter S0 = 2'b00;  // Road1 Green, Road2 Red
    parameter S1 = 2'b01;  // Road1 Yellow, Road2 Red
    parameter S2 = 2'b10;  // Road1 Red, Road2 Green
    parameter S3 = 2'b11;  // Road1 Red, Road2 Yellow

    reg [1:0] state, next_state;

    // ----------------------------
    // State Register
    // ----------------------------
    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // ----------------------------
    // Next State Logic
    // ----------------------------
    always @(*) begin
        case (state)
            S0: next_state = S1;
            S1: next_state = S2;
            S2: next_state = S3;
            S3: next_state = S0;
            default: next_state = S0;
        endcase
    end

    // ----------------------------
    // Output Logic (Moore FSM)
    // ----------------------------
    always @(*) begin
        // Default OFF
        R1_G = 0; R1_Y = 0; R1_R = 0;
        R2_G = 0; R2_Y = 0; R2_R = 0;

        case (state)
            S0: begin
                R1_G = 1;
                R2_R = 1;
            end
            S1: begin
                R1_Y = 1;
                R2_R = 1;
            end
            S2: begin
                R1_R = 1;
                R2_G = 1;
            end
            S3: begin
                R1_R = 1;
                R2_Y = 1;
            end
        endcase
    end

endmodule
