`timescale 1ns/1ps
module ff_tb;
  reg  clk, rst, d, enable;
  wire q_nogate, q_gate;

  initial clk = 0;
  always #5 clk = ~clk;

  ff_no_gating   u1 (.clk(clk), .rst(rst), .d(d), .q(q_nogate));
  ff_with_gating u2 (.clk(clk), .rst(rst), .d(d), .enable(enable), .q(q_gate));

  initial begin
    $dumpfile("clock_gating.vcd");
    $dumpvars(0, ff_tb);
    rst = 1; d = 0; enable = 0;
    #10 rst = 0;
    d = 1; #20;
    enable = 1; #30;
    enable = 0; d = 0; #30;
    $finish;
  end
endmodule
