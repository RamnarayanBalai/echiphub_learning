`timescale 1ns/1ps
module domain_reset_tb;
  reg  clk1, clk2, rst1, rst2, d1, d2;
  wire q1, q2;

  initial begin clk1 = 0; clk2 = 0; end
  always #4 clk1 = ~clk1;
  always #6 clk2 = ~clk2;

  domain_reset uut (.clk1(clk1), .clk2(clk2),
                    .rst1(rst1), .rst2(rst2),
                    .d1(d1), .d2(d2), .q1(q1), .q2(q2));

  initial begin
    rst1 = 0; rst2 = 0; d1 = 1; d2 = 1;
    $dumpfile("domain_reset.vcd");
    $dumpvars(0, domain_reset_tb);
    #10 rst1 = 1; #8;  rst1 = 0;
    #15 rst2 = 1; #10; rst2 = 0;
    #30 $finish;
  end
endmodule
