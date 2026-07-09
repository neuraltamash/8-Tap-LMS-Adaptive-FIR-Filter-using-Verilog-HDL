`timescale 1ns/1ps

module error_calc_tb;

reg signed [31:0] desired;
reg signed [31:0] y;

wire signed [31:0] error_out;

error_calc DUT(

.desired(desired),
.y(y),
.error_out(error_out)

);

initial
begin

// Test 1
desired = 100;
y = 80;

#10;

$display("Test1 Error = %d", error_out);

// Test 2
desired = 50;
y = 75;

#10;

$display("Test2 Error = %d", error_out);

// Test 3
desired = 30;
y = 30;

#10;

$display("Test3 Error = %d", error_out);

$finish;

end

endmodule