`timescale 1ns/1ps
module sync_tb;
  reg clk, async_in;
  wire sync_out2, sync_out3;
  initial clk = 0;
  always #5 clk = ~clk;
  sync2_stage u2 (.clk(clk), .async_in(async_in), .sync_out(sync_out2));
  sync3_stage u3 (.clk(clk), .async_in(async_in), .sync_out(sync_out3));
  initial begin
    $dumpfile("sync.vcd"); $dumpvars(0, sync_tb);
    async_in = 0; #12 async_in = 1; #23 async_in = 0; #50 $finish;
  end
endmodule
