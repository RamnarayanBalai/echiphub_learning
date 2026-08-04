// SoC Top - ALU output fed to UART (intentional width mismatch bug demo)
module soc_top (
  input            clk,
  input            rst_n,
  input      [3:0] in1,
  input      [3:0] in2,
  input            sel,
  input            tx_en,
  output           tx_done,
  output     [3:0] alu_out
);
  wire [3:0] alu_result;
  assign alu_out = alu_result;

  alu u_alu (
    .a(in1), .b(in2), .sel(sel), .y(alu_result)
  );

  // NOTE: 4-bit ALU result connects to 8-bit UART data input
  // Upper 4 bits will be 0 (Verilator zero-pads)
  uart_stub u_uart (
    .clk(clk), .rst_n(rst_n), .tx_en(tx_en),
    .tx_data({4'b0, alu_result}), .tx_done(tx_done)
  );
endmodule
