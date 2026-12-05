`ifndef VERILATOR
module testbench;
  reg [4095:0] vcdfile;
  reg clock;
`else
module testbench(input clock, output reg genclock);
  initial genclock = 1;
`endif
  reg genclock = 1;
  reg [31:0] cycle = 0;
  wire [0:0] PI_clk = clock;
  reg [0:0] PI_inc;
  h_evcnt16 UUT (
    .clk(PI_clk),
    .inc(PI_inc)
  );
`ifndef VERILATOR
  initial begin
    if ($value$plusargs("vcd=%s", vcdfile)) begin
      $dumpfile(vcdfile);
      $dumpvars(0, testbench);
    end
    #5 clock = 0;
    while (genclock) begin
      #5 clock = 0;
      #5 clock = 1;
    end
  end
`endif
  initial begin
`ifndef VERILATOR
    #1;
`endif
    UUT.dut.cnt = 16'b1111111111111111;
    UUT.init = 1'b0;
    UUT.n = 17'b01111111111111111;

    // state 0
    PI_inc = 1'b0;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_inc <= 1'b0;
    end

    // state 2
    if (cycle == 1) begin
      PI_inc <= 1'b0;
    end

    // state 3
    if (cycle == 2) begin
      PI_inc <= 1'b1;
    end

    // state 4
    if (cycle == 3) begin
      PI_inc <= 1'b0;
    end

    genclock <= cycle < 4;
    cycle <= cycle + 1;
  end
endmodule
