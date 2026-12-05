// Property = full functional spec: y == clamp(a+b) computed independently at 16 bits
module h_sat_add8(input clk, input signed [7:0] a, input signed [7:0] b);
  `include "check.vh"
  integer fails = 0, first_fail = -1, cycle = 0; always @(posedge clk) cycle <= cycle + 1;
  wire signed [7:0] y; sat_add8 dut(.a(a), .b(b), .y(y));
  wire signed [15:0] s = a + b;
  wire signed [7:0] want = (s > 16'sd127) ? 8'sd127 : (s < -16'sd128) ? -8'sd128 : s[7:0];
  `CHK_ALWAYS `CHECK(y == want);
endmodule
