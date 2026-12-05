// Reference: 17-bit event count that stops at 65536, compared through min(n, 65535)
module h_evcnt16(input clk, input inc);
  `include "check.vh"
  integer fails = 0, first_fail = -1, cycle = 0; always @(posedge clk) cycle <= cycle + 1;
  reg init = 1; always @(posedge clk) init <= 0; wire rst = init;
  wire [3:0] cnt; wire sat; evcnt16 dut(.clk(clk), .rst(rst), .inc(inc), .cnt(cnt), .sat(sat));
  reg [4:0] n; always @(posedge clk) if (rst) n <= 0; else if (inc && n != 5'h10) n <= n + 1;
  wire [3:0] want = n[4] ? 4'hF : n[3:0];
  `CHK_ALWAYS if (!rst) begin `CHECK(cnt == want); `CHECK(sat == (want == 4'hF)); `CHECK(n <= 5'h10); end
endmodule
