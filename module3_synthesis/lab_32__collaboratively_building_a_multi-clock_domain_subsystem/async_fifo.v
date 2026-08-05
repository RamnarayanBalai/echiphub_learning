module async_fifo #(  
  parameter DEPTH = 8,       // FIFO depth  
  parameter DATA_WIDTH = 8 // Width of each data entry  
)( 
  input                   wr_clk,  
  input                   wr_rst,  
  input                   wr_en,  
  input  [DATA_WIDTH -1:0] wr_data,  
  output reg              wr_full,  
  input                   rd_clk,  
  input                   rd_rst,  
  input                   rd_en,  
  output reg [DATA_WIDTH -1:0] rd_data,  
  output reg              rd_empty     
 
); 
  // Memory storage for FIFO entries  
  reg [DATA_WIDTH -1:0] mem [0:DEPTH -1]; 
  // Calculate pointer width based on DEPTH  
  localparam PTR_WIDTH = $clog2(DEPTH);  
  // Write and read pointers (binary counters)  
  reg [PTR_WIDTH -1:0] wr_ptr = 0;  
  reg [PTR_WIDTH -1:0] rd_ptr = 0;  
  // Write domain logic  
  always @(posedge wr_clk or posedge wr_rst) begin  
    if (wr_rst) begin  
      wr_ptr <= 0;  
      wr_full <= 0;  
    end else if (wr_en && !wr_full) begin  
      mem[wr_ptr] <= wr_data;  
      wr_ptr <= wr_ptr + 1;  
      wr_full <= ((wr_ptr + 1) == rd_ptr);  // Simple full 
condition  
    end else begin  
      wr_full <= ((wr_ptr + 1) == rd_ptr);  
    end 
  end 
  // Read domain logic  
  always @(posedge rd_clk or posedge rd_rst) begin  
    if (rd_rst) begin  
      rd_ptr <= 0;  
      rd_empty <= 1;  
      rd_data <= 0;  
    end else if (rd_en && !rd_empty) begin  
      rd_data <= mem[rd_ptr];  
      rd_ptr <= rd_ptr + 1;     
 
      rd_empty <= (rd_ptr + 1 == wr_ptr);  // Simple empty 
condition  
    end else begin  
      rd_empty <= (rd_ptr == wr_ptr);  
    end 
  end 
endmodule
