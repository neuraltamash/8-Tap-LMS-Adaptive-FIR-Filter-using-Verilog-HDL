module fir_filter(

input signed [15:0] x0,x1,x2,x3,x4,x5,x6,x7,
input signed [15:0] w0,w1,w2,w3,w4,w5,w6,w7,

output signed [31:0] y

);

wire signed [31:0] p0,p1,p2,p3,p4,p5,p6,p7;

assign p0 = (x0*w0)>>>15;
assign p1 = (x1*w1)>>>15;
assign p2 = (x2*w2)>>>15;
assign p3 = (x3*w3)>>>15;
assign p4 = (x4*w4)>>>15;
assign p5 = (x5*w5)>>>15;
assign p6 = (x6*w6)>>>15;
assign p7 = (x7*w7)>>>15;

wire signed [31:0] s0,s1,s2,s3;

assign s0 = p0+p1;
assign s1 = p2+p3;
assign s2 = p4+p5;
assign s3 = p6+p7;

wire signed [31:0] s4,s5;

assign s4 = s0+s1;
assign s5 = s2+s3;

assign y = s4+s5;

endmodule