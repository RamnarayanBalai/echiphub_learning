module clock_tree (
    input wire clk_in,
    output wire clk_ff1,
    output wire clk_ff2
);
    wire clk_buf1;
    wire clk_buf2;
    // Buffer stage 1
    assign clk_buf1 = clk_in;
    // Two branches with buffers
    assign clk_ff1 = clk_buf1;   // First branch
    assign clk_ff2 = clk_buf1;   // Second branch
endmodule
