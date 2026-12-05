// Reference model: a 4-slot shift queue + occupancy, written differently from a pointer FIFO
module h_fifo4(input clk, input push, input pop, input [7:0] din);
  `include "check.vh"
  integer fails = 0, first_fail = -1, cycle = 0; always @(posedge clk) cycle <= cycle + 1;
  reg init = 1; always @(posedge clk) init <= 0; wire rst = init;
  wire [7:0] dout; wire full, empty; wire [2:0] count;
  fifo4 dut(.clk(clk), .rst(rst), .push(push), .pop(pop), .din(din), .dout(dout), .full(full), .empty(empty), .count(count));
  reg [7:0] q0, q1, q2, q3; reg [2:0] n;
  wire rp = pop && n != 0; wire wp = push && (n != 4 || rp);
  wire [2:0] m = rp ? n - 1 : n;           // occupancy after the pop
  always @(posedge clk) if (rst) n <= 0; else begin
    if (rp) begin q0 <= q1; q1 <= q2; q2 <= q3; end
    if (wp) case (m) 0: q0 <= din; 1: q1 <= din; 2: q2 <= din; default: q3 <= din; endcase
    n <= m + wp;
  end
  `CHK_ALWAYS if (!rst) begin
    `CHECK(count == n); `CHECK(full == (n == 4)); `CHECK(empty == (n == 0));
    if (n != 0) `CHECK(dout == q0);
  end
endmodule
