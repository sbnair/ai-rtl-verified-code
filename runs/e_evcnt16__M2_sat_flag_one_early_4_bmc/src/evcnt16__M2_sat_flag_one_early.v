module evcnt16(input clk, input rst, input inc, output reg [3:0] cnt, output sat);
  assign sat = (cnt >= 4'hE);
  always @(posedge clk) begin
    if (rst) cnt <= 4'd0;
    else if (inc && !sat) cnt <= cnt + 4'd1;
  end
endmodule
