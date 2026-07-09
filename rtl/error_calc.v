module error_calc(

    input signed [31:0] desired,
    input signed [31:0] y,

    output signed [31:0] error_out

);

assign error_out = desired - y;

endmodule