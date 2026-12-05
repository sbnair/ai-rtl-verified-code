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
  reg [0:0] PI_push;
  wire [0:0] PI_clk = clock;
  reg [7:0] PI_din;
  reg [0:0] PI_pop;
  h_fifo4 UUT (
    .push(PI_push),
    .clk(PI_clk),
    .din(PI_din),
    .pop(PI_pop)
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
    UUT.dut.count = 3'b101;
    UUT.dut.rd = 2'b10;
    UUT.dut.wr = 2'b10;
    UUT.init = 1'b0;
    UUT.n = 3'b101;
    UUT.q0 = 8'b00000000;
    UUT.q1 = 8'b10000000;
    UUT.q2 = 8'b10000000;
    UUT.q3 = 8'b00000000;
    UUT.dut.mem[2'b10] = 8'b00000000;
    UUT.dut.mem[2'b11] = 8'b10000000;
    UUT.dut.mem[2'b00] = 8'b00000000;

    // state 0
    PI_push = 1'b0;
    PI_din = 8'b00000000;
    PI_pop = 1'b0;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 2
    if (cycle == 1) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 3
    if (cycle == 2) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 4
    if (cycle == 3) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 5
    if (cycle == 4) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 6
    if (cycle == 5) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 7
    if (cycle == 6) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 8
    if (cycle == 7) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 9
    if (cycle == 8) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 10
    if (cycle == 9) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 11
    if (cycle == 10) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 12
    if (cycle == 11) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 13
    if (cycle == 12) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 14
    if (cycle == 13) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 15
    if (cycle == 14) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 16
    if (cycle == 15) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 17
    if (cycle == 16) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    // state 18
    if (cycle == 17) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b1;
    end

    // state 19
    if (cycle == 18) begin
      PI_push <= 1'b1;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b1;
    end

    // state 20
    if (cycle == 19) begin
      PI_push <= 1'b0;
      PI_din <= 8'b00000000;
      PI_pop <= 1'b0;
    end

    genclock <= cycle < 20;
    cycle <= cycle + 1;
  end
endmodule
