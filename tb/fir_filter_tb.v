`timescale 1ns/1ps

module fir_filter_tb;

reg signed [15:0] x0,x1,x2,x3,x4,x5,x6,x7;
reg signed [15:0] w0,w1,w2,w3,w4,w5,w6,w7;

wire signed [31:0] y;

fir_filter DUT(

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

initial
begin

x0 = 16'd16384;
x1 = 16'd16384;
x2 = 16'd16384;
x3 = 16'd16384;
x4 = 16'd16384;
x5 = 16'd16384;
x6 = 16'd16384;
x7 = 16'd16384;

w0 = 16'd16384;
w1 = 16'd16384;
w2 = 16'd16384;
w3 = 16'd16384;
w4 = 16'd16384;
w5 = 16'd16384;
w6 = 16'd16384;
w7 = 16'd16384;

#10;

$display("Output = %d",y);

$finish;

end

endmodule
