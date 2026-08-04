// Top module integrating reset and CDC synchronizers
module top_with_sync (
  input  clk,
  input  async_reset,
  input  async_signal,
  output synced_reset,
  output synced_signal
);
  reset_sync u_rst  (.clk(clk), .async_reset(async_reset), .sync_reset(synced_reset));
  cdc_sync   u_cdc  (.clk(clk), .async_in(async_signal),   .sync_out(synced_signal));
endmodule
