module tb_traffic_light_controller;

    logic clk;
    logic rst;
    logic R1_G, R1_Y, R1_R;
    logic R2_G, R2_Y, R2_R;

    // DUT instantiation
    traffic_light_controller dut (
        .clk(clk),
        .rst(rst),
        .R1_G(R1_G),
        .R1_Y(R1_Y),
        .R1_R(R1_R),
        .R2_G(R2_G),
        .R2_Y(R2_Y),
        .R2_R(R2_R)
    );

    // Clock generation (10 time-unit period)
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        #10 rst = 0;   // Release reset

        #100 $finish; // End simulation
    end

    // Monitor signals
    initial begin
        $monitor(
            "Time=%0t | R1[G Y R]=%b %b %b | R2[G Y R]=%b %b %b",
            $time,
            R1_G, R1_Y, R1_R,
            R2_G, R2_Y, R2_R
        );
    end

endmodule
