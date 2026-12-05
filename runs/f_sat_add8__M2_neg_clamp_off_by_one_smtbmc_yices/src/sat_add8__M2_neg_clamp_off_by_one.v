module sat_add8(input signed [7:0] a, input signed [7:0] b, output reg signed [7:0] y);
  wire signed [8:0] s = a + b;
  always @* begin
    if (s > 127) y = 8'sd127;
    else if (s < -128) y = -8'sd127;
    else y = s[7:0];
  end
endmodule
