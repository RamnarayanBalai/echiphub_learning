`timescale 1ns/1ps
module async_reset_tb;
  reg  clk, rst_n, d;
  wire q;

  initial clk = 0;
  always #5 clk = ~clk;

  async_reset_ff uut (.clk(clk), .rst_n(rst_n), .d(d), .q(q));

  initial begin
    rst_n = 1; d = 0;
    $dumpfile("async_reset.vcd");
    $dumpvars(0, async_reset_tb);
    d = 1; #8;
    rst_n = 0; #4;
    rst_n = 1; #20;
    $finish;
  end
endmodule
