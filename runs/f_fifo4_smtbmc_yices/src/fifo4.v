module fifo4(input clk, input rst, input push, input pop, input [7:0] din,
             output [7:0] dout, output full, output empty, output reg [2:0] count);
  reg [7:0] mem [0:3]; reg [1:0] rd, wr;
  assign full = (count == 3'd4); assign empty = (count == 3'd0);
  assign dout = mem[rd];
  wire do_pop = pop && !empty;
  wire do_push = push && (!full || do_pop);
  always @(posedge clk) begin
    if (rst) begin rd <= 0; wr <= 0; count <= 0; end
    else begin
      if (do_push) begin mem[wr] <= din; wr <= wr + 1'b1; end
      if (do_pop) rd <= rd + 1'b1;
      count <= count + do_push - do_pop;
    end
  end
endmodule
