`ifdef FORMAL
  `define CHECK(c) assert (c)
`else
  `define CHECK(c) if (!(c)) begin if (fails == 0) first_fail = cycle; fails = fails + 1; end
`endif
`ifdef FORMAL
  `define CHK_ALWAYS always @*
`else
  `define CHK_ALWAYS always @(negedge clk)
`endif
