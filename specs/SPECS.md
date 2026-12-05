# English specs given to the AI (verbatim)
S1 sat_add8: Combinational. Inputs signed [7:0] a, b. Output signed [7:0] y = a + b, saturated to the range -128..127.
S2 fifo4: Synchronous FIFO, 4 entries x 8 bits, synchronous active-high reset rst. Inputs push, pop, din[7:0]. Outputs dout[7:0]
   (the oldest entry, valid whenever not empty), full, empty, count[2:0]. A push when full is ignored unless a pop happens in the
   same cycle, in which case both happen. A pop when empty is ignored.
S3 rr_arb4: Round-robin arbiter, 4 requesters. Inputs clk, rst, req[3:0]. Output gnt[3:0], combinational, one-hot or zero, gnt only
   to a requester that is asking. Priority starts just after the requester granted most recently (after reset: requester 0 first).
S4 evcnt16: Event counter. Inputs clk, rst, inc. Output cnt[15:0] = number of cycles with inc=1 since reset, saturating at 65535,
   and sat = (cnt == 65535).
