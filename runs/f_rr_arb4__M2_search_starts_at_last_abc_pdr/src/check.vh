`ifdef FORMAL
  `define CHECK(c) assert (c)
`else
  `define CHECK(c) if (!(c)) begin if (fails == 0) first_fail = cycle; fails = fails + 1; end
`endif
