module top(

    input clk,
    input rst,

    input signed [15:0] sample_in,
    input signed [31:0] desired,

    output signed [31:0] y,
    output signed [31:0] error

);

    //-----------------------------
    // Delay Line Outputs
    //-----------------------------
    wire signed [15:0] x0,x1,x2,x3,x4,x5,x6,x7;

    //-----------------------------
    // LMS Weight Outputs
    //-----------------------------
    wire signed [15:0] w0,w1,w2,w3,w4,w5,w6,w7;

    //-----------------------------
    // Delay Line
    //-----------------------------
    delay_line DL(

        .clk(clk),
        .rst(rst),
        .sample_in(sample_in),

        .x0(x0),
        .x1(x1),
        .x2(x2),
        .x3(x3),
        .x4(x4),
        .x5(x5),
        .x6(x6),
        .x7(x7)

    );

    //-----------------------------
    // FIR Filter
    //-----------------------------
    fir_filter FIR(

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
        .w7(w7),

        .y(y)

    );

    //-----------------------------
    // Error Calculator
    //-----------------------------
    error_calc EC(

        .desired(desired),
        .y(y),
        .error_out(error)

    );

    //-----------------------------
    // LMS Weight Update
    //-----------------------------
    lms_update LMS(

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

endmodule