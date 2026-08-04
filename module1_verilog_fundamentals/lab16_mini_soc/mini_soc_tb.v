`timescale 1ns/1ps
module mini_soc_tb;
  reg        clk, rst, alu_sel, mux_sel;
  wire [1:0] soc_out;

  initial clk = 0;
  always #5 clk = ~clk;

  mini_soc uut (.clk(clk), .rst(rst), .alu_sel(alu_sel),
                .mux_sel(mux_sel), .soc_out(soc_out));

  initial begin
    $dumpfile("mini_soc.vcd");
    $dumpvars(0, mini_soc_tb);
    $monitor("Time=%0t rst=%b alu_sel=%b mux_sel=%b soc_out=%b",
             $time, rst, alu_sel, mux_sel, soc_out);
    rst = 1; alu_sel = 0; mux_sel = 0;
    #15 rst = 0;
    #50 alu_sel = 1;
    #50 mux_sel = 1;
    #50 alu_sel = 0;
    #50 $finish;
  end
endmodule
