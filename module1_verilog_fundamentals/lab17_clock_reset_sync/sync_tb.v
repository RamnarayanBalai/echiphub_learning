`timescale 1ns/1ps
module sync_tb;
  reg  clk, async_reset, async_signal;
  wire synced_reset, synced_signal;

  initial clk = 0;
  always #5 clk = ~clk;

  top_with_sync uut (
    .clk(clk), .async_reset(async_reset), .async_signal(async_signal),
    .synced_reset(synced_reset), .synced_signal(synced_signal)
  );

  initial begin
    $dumpfile("sync_tb.vcd");
    $dumpvars(0, sync_tb);
    $monitor("Time=%0t | async_rst=%b sync_rst=%b | async_sig=%b sync_sig=%b",
             $time, async_reset, synced_reset, async_signal, synced_signal);
    async_reset  = 1;
    async_signal = 0;
    #20 async_reset = 0;
    #13 async_signal = 1;
    #7  async_signal = 0;
    #11 async_signal = 1;
    #50 $finish;
  end
endmodule
