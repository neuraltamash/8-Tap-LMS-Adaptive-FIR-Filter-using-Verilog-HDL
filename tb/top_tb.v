`timescale 1ns/1ps

module top_tb;

    // Inputs
    reg clk;
    reg rst;

    reg signed [15:0] sample_in;
    reg signed [31:0] desired;

    // Outputs
    wire signed [31:0] y;
    wire signed [31:0] error;

    // Instantiate DUT
    top DUT(

        .clk(clk),
        .rst(rst),

        .sample_in(sample_in),
        .desired(desired),

        .y(y),
        .error(error)

    );

    //-----------------------------------
    // Clock Generation (100 MHz)
    //-----------------------------------
    always #5 clk = ~clk;

    //-----------------------------------
    // Stimulus
    //-----------------------------------
    initial
    begin

        clk = 0;
        rst = 1;

        sample_in = 0;
        desired   = 0;

        //-------------------------
        // Apply Reset
        //-------------------------
        #20;
        rst = 0;

        //-------------------------
        // Input Sequence
        //-------------------------

        desired = 32'sd16384;      // 0.5 (Q1.15)

        sample_in = 16'sd1000;
        #10;

        sample_in = 16'sd2000;
        #10;

        sample_in = 16'sd3000;
        #10;

        sample_in = 16'sd4000;
        #10;

        sample_in = 16'sd5000;
        #10;

        sample_in = 16'sd6000;
        #10;

        sample_in = 16'sd7000;
        #10;

        sample_in = 16'sd8000;
        #10;

        //-------------------------
        // Change Desired Output
        //-------------------------

        desired = 32'sd20000;

        sample_in = 16'sd9000;
        #10;

        sample_in = 16'sd10000;
        #10;

        sample_in = 16'sd11000;
        #10;

        sample_in = 16'sd12000;
        #10;

        //-------------------------
        // Negative Inputs
        //-------------------------

        desired = -32'sd10000;

        sample_in = -16'sd2000;
        #10;

        sample_in = -16'sd4000;
        #10;

        sample_in = -16'sd6000;
        #10;

        sample_in = -16'sd8000;
        #10;

        #20;

        $finish;

    end

    //-----------------------------------
    // Monitor
    //-----------------------------------
    initial
    begin

        $monitor(
        "T=%0t | In=%0d | Desired=%0d | y=%0d | Error=%0d",
        $time,
        sample_in,
        desired,
        y,
        error
        );

    end

endmodule