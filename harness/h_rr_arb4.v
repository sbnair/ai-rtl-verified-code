// Reference: rotate req so the slot after 'last' is bit 0, take the lowest set bit, rotate back
module h_rr_arb4(input clk, input [3:0] req);
  `include "check.vh"
  integer fails = 0, first_fail = -1, cycle = 0; always @(posedge clk) cycle <= cycle + 1;
  reg init = 1; always @(posedge clk) init <= 0; wire rst = init;
  wire [3:0] gnt; rr_arb4 dut(.clk(clk), .rst(rst), .req(req), .gnt(gnt));
  reg [1:0] last;
  wire [7:0] rr2 = {req, req} >> (last + 3'd1);
  wire [3:0] rr = rr2[3:0];
  wire [3:0] low = rr & (~rr + 4'd1);              // lowest set bit
  wire [7:0] back2 = {low, low} << (last + 3'd1);
  wire [3:0] want = back2[7:4];
  always @(posedge clk) if (rst) last <= 2'd3; else if (|want) last <= want[1] ? 1 : want[2] ? 2 : want[3] ? 3 : 0;
  `CHK_ALWAYS if (!rst) `CHECK(gnt == want);
endmodule
