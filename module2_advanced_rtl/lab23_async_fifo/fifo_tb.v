`timescale 1ns/1ps
module fifo_tb;
  reg wr_clk, rd_clk, wr_rst, rd_rst, wr_en, rd_en;
  reg [7:0] wr_data;
  wire [7:0] rd_data;
  wire wr_full, rd_empty;
  fifo uut (.*);
  initial begin wr_clk=0; rd_clk=0; end
  always #5 wr_clk = ~wr_clk;
  always #7 rd_clk = ~rd_clk;
  initial begin
    $dumpfile("fifo.vcd"); $dumpvars(0, fifo_tb);
    wr_rst=1; rd_rst=1; #20 wr_rst=0; rd_rst=0;
    wr_en=1; wr_data=8'hAA; #10 wr_data=8'hBB; #10 wr_en=0;
    rd_en=1; #30 $finish;
  end
endmodule
