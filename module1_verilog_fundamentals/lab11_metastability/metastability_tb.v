`timescale 1ns/1ps
module metastability_tb;
  reg  clk;
  reg  async_in;
  wire sampled;

  initial clk = 0;
  always #5 clk = ~clk;

  metastability uut (.clk(clk), .async_in(async_in), .sampled(sampled));

  initial begin
    async_in = 0;
    $dumpfile("metastability.vcd");
    $dumpvars(0, metastability_tb);
    #12 async_in = 1;
    #7  async_in = 0;
    #6  async_in = 1;
    #9  async_in = 0;
    #50 $finish;
  end
endmodule
