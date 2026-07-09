module lms_update (

    input               clk,
    input               rst,

    input  signed [31:0] error,

    input  signed [15:0] x0,
    input  signed [15:0] x1,
    input  signed [15:0] x2,
    input  signed [15:0] x3,
    input  signed [15:0] x4,
    input  signed [15:0] x5,
    input  signed [15:0] x6,
    input  signed [15:0] x7,

    output reg signed [15:0] w0,
    output reg signed [15:0] w1,
    output reg signed [15:0] w2,
    output reg signed [15:0] w3,
    output reg signed [15:0] w4,
    output reg signed [15:0] w5,
    output reg signed [15:0] w6,
    output reg signed [15:0] w7

);

    // -------------------------------------------------
    // Intermediate multiplication results
    // 32-bit error × 16-bit sample = 48-bit result
    // -------------------------------------------------

    wire signed [47:0] mult0 = error * x0;
    wire signed [47:0] mult1 = error * x1;
    wire signed [47:0] mult2 = error * x2;
    wire signed [47:0] mult3 = error * x3;
    wire signed [47:0] mult4 = error * x4;
    wire signed [47:0] mult5 = error * x5;
    wire signed [47:0] mult6 = error * x6;
    wire signed [47:0] mult7 = error * x7;

    //--------------------------------------------------
    // Weight Update
    // μ = 1/16
    // Total shift = 15 (Q1.15 scaling)
    //             + 4 (μ)
    //             = 19
    //--------------------------------------------------

    always @(posedge clk)
    begin

        if(rst)
        begin
            w0 <= 16'sd0;
            w1 <= 16'sd0;
            w2 <= 16'sd0;
            w3 <= 16'sd0;
            w4 <= 16'sd0;
            w5 <= 16'sd0;
            w6 <= 16'sd0;
            w7 <= 16'sd0;
        end

        else
        begin

            w0 <= w0 + (mult0 >>> 19);
            w1 <= w1 + (mult1 >>> 19);
            w2 <= w2 + (mult2 >>> 19);
            w3 <= w3 + (mult3 >>> 19);
            w4 <= w4 + (mult4 >>> 19);
            w5 <= w5 + (mult5 >>> 19);
            w6 <= w6 + (mult6 >>> 19);
            w7 <= w7 + (mult7 >>> 19);

        end

    end

endmodule