// 4-bit ALU for SoC debug lab
module alu (
  input      [3:0] a,
  input      [3:0] b,
  input            sel,
  output reg [3:0] y
);
  always @(*) begin
    case (sel)
      1'b0:    y = a & b;  // AND
      1'b1:    y = a + b;  // ADD
      default: y = 4'b0;
    endcase
  end
endmodule
