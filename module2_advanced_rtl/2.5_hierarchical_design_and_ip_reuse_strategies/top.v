module top;
  wire [4:0] result;
  adder u_adder(.a(4'd5), .b(4'd7), .sum(result));
endmodule
