`timescale 1ns/1ps
module cdc_sync_tb;
  reg  clk;
  reg  async_in;
  wire synced;

  initial clk = 0;
  always #5 clk = ~clk;

  cdc_synchronizer uut (.clk(clk), .async_in(async_in), .synced(synced));

  initial begin
    async_in = 0;
    $dumpfile("cdc_sync.vcd");
    $dumpvars(0, cdc_sync_tb);
    #12 async_in = 1;
    #7  async_in = 0;
    #6  async_in = 1;
    #9  async_in = 0;
    #50 $finish;
  end
endmodule
