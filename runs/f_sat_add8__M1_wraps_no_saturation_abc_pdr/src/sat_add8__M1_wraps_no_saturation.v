module sat_add8(input signed [7:0] a, input signed [7:0] b, output reg signed [7:0] y);
  wire signed [8:0] s = a + b;
  always @* begin
    y = s[7:0];
  end
endmodule
