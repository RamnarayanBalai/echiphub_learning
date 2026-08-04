`timescale 1ns/1ps
module global_reset_tb;
  reg  clk, global_rst, d1, d2;
  wire q1, q2;

  initial clk = 0;
  always #5 clk = ~clk;

  global_reset uut (.clk(clk), .global_rst(global_rst),
                    .d1(d1), .d2(d2), .q1(q1), .q2(q2));

  initial begin
    global_rst = 0; d1 = 1; d2 = 1;
    $dumpfile("global_reset.vcd");
    $dumpvars(0, global_reset_tb);
    #10 global_rst = 1;
    #10 global_rst = 0;
    #20 $finish;
  end
endmodule
