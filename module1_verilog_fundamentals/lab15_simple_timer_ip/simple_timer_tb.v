`timescale 1ns/1ps
module simple_timer_tb;
  reg       clk, rst, start;
  reg [7:0] load_val;
  wire      done;

  initial clk = 0;
  always #5 clk = ~clk;

  simple_timer #(.WIDTH(8)) uut (
    .clk(clk), .rst(rst), .start(start),
    .load_val(load_val), .done(done)
  );

  initial begin
    $dumpfile("simple_timer.vcd");
    $dumpvars(0, simple_timer_tb);
    $monitor("Time=%0t | rst=%b start=%b load=%0d done=%b",
             $time, rst, start, load_val, done);
    rst = 1; start = 0; load_val = 8'd5;
    #15 rst = 0;
    #10 start = 1; #10 start = 0;
    #100;
    load_val = 8'd3;
    start = 1; #10 start = 0;
    #60 $finish;
  end
endmodule
