`timescale 1ns/1ps
module sync_reset_tb;
  reg  clk, rst, d;
  wire q;

  initial clk = 0;
  always #5 clk = ~clk;

  sync_reset_ff uut (.clk(clk), .rst(rst), .d(d), .q(q));

  initial begin
    rst = 0; d = 0;
    $dumpfile("sync_reset.vcd");
    $dumpvars(0, sync_reset_tb);
    d = 1; #3;
    rst = 1; #7;
    rst = 0; #20;
    $finish;
  end
endmodule
