`timescale 1ns/1ps

module delay_line_tb;

reg clk;
reg rst;
reg signed [15:0] sample_in;

wire signed [15:0] x0,x1,x2,x3,x4,x5,x6,x7;

delay_line dut(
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

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    sample_in = 0;

    #10;
    rst = 0;

    sample_in = 5;  #10;
    sample_in = 9;  #10;
    sample_in = 2;  #10;
    sample_in = 7;  #10;
    sample_in = 1;  #10;
    sample_in = 4;  #10;
    sample_in = 8;  #10;
    sample_in = 6;  #10;

    $finish;

end

initial begin

$monitor("T=%0t | IN=%0d | x0=%0d x1=%0d x2=%0d x3=%0d x4=%0d x5=%0d x6=%0d x7=%0d",
$time,sample_in,x0,x1,x2,x3,x4,x5,x6,x7);

end

endmodule