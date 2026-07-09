module delay_line (

    input clk,
    input rst,
    input signed [15:0] sample_in,

    output reg signed [15:0] x0,
    output reg signed [15:0] x1,
    output reg signed [15:0] x2,
    output reg signed [15:0] x3,
    output reg signed [15:0] x4,
    output reg signed [15:0] x5,
    output reg signed [15:0] x6,
    output reg signed [15:0] x7

);

always @(posedge clk)
begin

    if(rst)
    begin
        x0 <= 16'd0;
        x1 <= 16'd0;
        x2 <= 16'd0;
        x3 <= 16'd0;
        x4 <= 16'd0;
        x5 <= 16'd0;
        x6 <= 16'd0;
        x7 <= 16'd0;
    end

    else
    begin
        x7 <= x6;
        x6 <= x5;
        x5 <= x4;
        x4 <= x3;
        x3 <= x2;
        x2 <= x1;
        x1 <= x0;
        x0 <= sample_in;
    end

end

endmodule