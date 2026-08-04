module and_gate_non_synth (
  input a, input b, output reg y
);
  initial begin
    y = 0;
  end
  always @(a or b) begin
    y = a & b;
  end
endmodule
