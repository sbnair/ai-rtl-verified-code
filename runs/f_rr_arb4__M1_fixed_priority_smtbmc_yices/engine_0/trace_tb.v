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
  reg [3:0] PI_req;
  h_rr_arb4 UUT (
    .clk(PI_clk),
    .req(PI_req)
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
    UUT.dut.last = 2'b00;
    UUT.init = 1'b1;
    UUT.last = 2'b00;

    // state 0
    PI_req = 4'b0000;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_req <= 4'b1100;
    end

    // state 2
    if (cycle == 1) begin
      PI_req <= 4'b1110;
    end

    genclock <= cycle < 2;
    cycle <= cycle + 1;
  end
endmodule
