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
  reg [0:0] PI_pop;
  reg [7:0] PI_din;
  wire [0:0] PI_clk = clock;
  reg [0:0] PI_push;
  h_fifo4 UUT (
    .pop(PI_pop),
    .din(PI_din),
    .clk(PI_clk),
    .push(PI_push)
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
    UUT.dut.count = 3'b000;
    UUT.dut.rd = 2'b10;
    UUT.dut.wr = 2'b00;
    UUT.init = 1'b1;
    UUT.n = 3'b000;
    UUT.q0 = 8'b11111001;
    UUT.q1 = 8'b10000110;
    UUT.q2 = 8'b00000000;
    UUT.q3 = 8'b00000000;
    UUT.dut.mem[2'b10] = 8'b00111001;
    UUT.dut.mem[2'b00] = 8'b11111001;

    // state 0
    PI_pop = 1'b0;
    PI_din = 8'b00000000;
    PI_push = 1'b0;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_pop <= 1'b0;
      PI_din <= 8'b11111011;
      PI_push <= 1'b1;
    end

    // state 2
    if (cycle == 1) begin
      PI_pop <= 1'b0;
      PI_din <= 8'b01111011;
      PI_push <= 1'b1;
    end

    // state 3
    if (cycle == 2) begin
      PI_pop <= 1'b0;
      PI_din <= 8'b11111011;
      PI_push <= 1'b1;
    end

    // state 4
    if (cycle == 3) begin
      PI_pop <= 1'b0;
      PI_din <= 8'b00000000;
      PI_push <= 1'b0;
    end

    genclock <= cycle < 4;
    cycle <= cycle + 1;
  end
endmodule
