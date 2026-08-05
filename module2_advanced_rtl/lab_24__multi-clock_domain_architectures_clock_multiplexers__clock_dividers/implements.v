module implements a simple clock multiplexer. It selects between two c lock sources 
(clk0  and clk1) using the select signal (sel), outputting either  clk0 or clk1 as clk_out.  
Create a file for Clock multiplexer: clk_mux.v  
  
   
 
// Clock multiplexer to select between two clock sources  
module clk_mux (  
  input clk0,  
  input clk1,  
  input sel, // select signal: 0 → clk0, 1 → clk1  
  output clk_out  
); 
  // Output assigned based on selection (no glitch handling)  
  assign clk_out = (sel == 1'b0)? clk0: clk1;  
endmodule
