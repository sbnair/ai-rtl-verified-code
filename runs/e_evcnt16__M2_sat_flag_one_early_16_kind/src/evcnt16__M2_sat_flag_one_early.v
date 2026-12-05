module evcnt16(input clk, input rst, input inc, output reg [15:0] cnt, output sat);
  assign sat = (cnt >= 16'hFFFE);
  always @(posedge clk) begin
    if (rst) cnt <= 16'd0;
    else if (inc && !sat) cnt <= cnt + 16'd1;
  end
endmodule
