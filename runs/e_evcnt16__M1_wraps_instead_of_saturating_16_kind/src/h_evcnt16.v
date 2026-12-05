// Reference: 17-bit event count that stops at 65536, compared through min(n, 65535)
module h_evcnt16(input clk, input inc);
  `include "check.vh"
  integer fails = 0, first_fail = -1, cycle = 0; always @(posedge clk) cycle <= cycle + 1;
  reg init = 1; always @(posedge clk) init <= 0; wire rst = init;
  wire [15:0] cnt; wire sat; evcnt16 dut(.clk(clk), .rst(rst), .inc(inc), .cnt(cnt), .sat(sat));
  reg [16:0] n; always @(posedge clk) if (rst) n <= 0; else if (inc && n != 17'h10000) n <= n + 1;
  wire [15:0] want = n[16] ? 16'hFFFF : n[15:0];
  `CHK_ALWAYS if (!rst) begin `CHECK(cnt == want); `CHECK(sat == (want == 16'hFFFF)); `CHECK(n <= 17'h10000); end
endmodule
