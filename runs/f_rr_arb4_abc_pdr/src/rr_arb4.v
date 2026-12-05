module rr_arb4(input clk, input rst, input [3:0] req, output reg [3:0] gnt);
  reg [1:0] last; integer i; reg found; reg [1:0] idx;
  always @* begin
    gnt = 4'b0; found = 1'b0;
    for (i = 1; i <= 4; i = i + 1) begin
      idx = last + i;
      if (!found && req[idx]) begin gnt[idx] = 1'b1; found = 1'b1; end
    end
  end
  always @(posedge clk) begin
    if (rst) last <= 2'd3;
    else if (|gnt) last <= (gnt[0] ? 2'd0 : gnt[1] ? 2'd1 : gnt[2] ? 2'd2 : 2'd3);
  end
endmodule
