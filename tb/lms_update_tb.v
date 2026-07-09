`timescale 1ns/1ps

module lms_update_tb;

    // Inputs
    reg clk;
    reg rst;

    reg signed [31:0] error;

    reg signed [15:0] x0;
    reg signed [15:0] x1;
    reg signed [15:0] x2;
    reg signed [15:0] x3;
    reg signed [15:0] x4;
    reg signed [15:0] x5;
    reg signed [15:0] x6;
    reg signed [15:0] x7;

    // Outputs
    wire signed [15:0] w0;
    wire signed [15:0] w1;
    wire signed [15:0] w2;
    wire signed [15:0] w3;
    wire signed [15:0] w4;
    wire signed [15:0] w5;
    wire signed [15:0] w6;
    wire signed [15:0] w7;

    // DUT
    lms_update DUT(

        .clk(clk),
        .rst(rst),

        .error(error),

        .x0(x0),
        .x1(x1),
        .x2(x2),
        .x3(x3),
        .x4(x4),
        .x5(x5),
        .x6(x6),
        .x7(x7),

        .w0(w0),
        .w1(w1),
        .w2(w2),
        .w3(w3),
        .w4(w4),
        .w5(w5),
        .w6(w6),
        .w7(w7)

    );

    //-------------------------
    // Clock Generation
    //-------------------------
    always #5 clk = ~clk;

    //-------------------------
    // Stimulus
    //-------------------------
    initial
    begin

        clk = 0;
        rst = 1;

        error = 0;

        x0 = 0;
        x1 = 0;
        x2 = 0;
        x3 = 0;
        x4 = 0;
        x5 = 0;
        x6 = 0;
        x7 = 0;

        //-----------------
        // Reset
        //-----------------
        #10;
        rst = 0;

        //-----------------
        // Test Case 1
        //-----------------

        error = 32'sd16384;   // 0.5 (Q1.15)

        x0 = 16'sd16384;
        x1 = 16'sd8192;
        x2 = 16'sd4096;
        x3 = 16'sd2048;
        x4 = 16'sd1024;
        x5 = 16'sd512;
        x6 = 16'sd256;
        x7 = 16'sd128;

        #20;

        //-----------------
        // Test Case 2
        //-----------------

        error = -32'sd8192;   // -0.25

        #20;

        //-----------------
        // Test Case 3
        //-----------------

        error = 32'sd0;

        #20;

        $finish;

    end

    //-------------------------
    // Monitor
    //-------------------------

    initial
    begin

        $monitor(
        "T=%0t | Error=%0d | w0=%0d w1=%0d w2=%0d w3=%0d w4=%0d w5=%0d w6=%0d w7=%0d",
        $time,
        error,
        w0,w1,w2,w3,w4,w5,w6,w7
        );

    end

endmodule