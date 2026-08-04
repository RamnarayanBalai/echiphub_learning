`timescale 1ns/1ps
module soc_tb;
  reg        clk, rst_n;
  reg  [3:0] in1, in2;
  reg        sel, tx_en;
  wire       tx_done;
  wire [3:0] alu_out;

  initial clk = 0;
  always #5 clk = ~clk;

  soc_top uut (
    .clk(clk), .rst_n(rst_n),
    .in1(in1), .in2(in2), .sel(sel),
    .tx_en(tx_en), .tx_done(tx_done), .alu_out(alu_out)
  );

  initial begin
    $dumpfile("soc_debug.vcd");
    $dumpvars(0, soc_tb);
    $monitor("Time=%0t rst_n=%b in1=%b in2=%b sel=%b alu=%b tx_en=%b tx_done=%b",
             $time, rst_n, in1, in2, sel, alu_out, tx_en, tx_done);
    rst_n = 0; in1 = 0; in2 = 0; sel = 0; tx_en = 0;
    #15 rst_n = 1;
    in1 = 4'b1010; in2 = 4'b1100; sel = 0; #10;
    tx_en = 1; #10; tx_en = 0;
    sel = 1; #10;
    tx_en = 1; #10; tx_en = 0;
    #50 $finish;
  end
endmodule
