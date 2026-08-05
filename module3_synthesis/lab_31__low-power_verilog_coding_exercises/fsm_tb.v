module fsm_tb;  
 
  reg clk = 0;  
  reg rst = 1;  
  reg start = 0;  
  wire [1:0] state_inefficient, state_optimized;  
  wire done_inefficient, done_optimized;  
 
  always #5 clk = ~clk; // 10ns clock  
 
  // Instantiate inefficient FSM  
  inefficient_fsm u_bad (  
    .clk(clk), .rst(rst), .start(start),  
    .state(state_inefficient), .done(done_inefficient)  
  ); 
 
  // Instantiate optimized FSM  
  optimized_fsm u_opt (  
    .clk(clk), .rst(rst), .start(start),  
    .state(state_optimized), .done(done_optimized)  
  ); 
 
    
 
  initial begin  
    $dumpfile("dump.vcd");  
    $dumpvars(0, fsm_tb);  
 
    #12 rst = 0;        // Release reset after 12ns  
    #10 start = 1;      // Start FSM after 10ns  
    #20 start = 0;      // Deactivate start after 20ns  
    #100 $finish;       // End simulation  
  end 
 
endmodule
