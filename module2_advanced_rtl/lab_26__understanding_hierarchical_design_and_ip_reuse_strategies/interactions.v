module interactions using 
Verilator and GTKWave.  
 Appreciate the value of modularity, parameterization, and reuse in real -world digital 
systems.  
 
Concepts you will learn:  
1. Hierarchical design  breaks complex systems into mana geable modules, each with a 
clear function.  
2. IP Reuse  allows the same Verilog module (IP block) to be used in multiple designs or 
instantiated multiple times, aided by parameterization (e.g., setting data widths).  
3. Testbenches  stimulate and verify the combined operation, and waveform viewers like 
GTKWave visualize the timing and functional relationships between integrated blocks.  
 
 
 
 
   
 
Procedure To Create Project:  
Step 1: Set Up Project Directory  
Create a new lab directory: mkdir hierarchical_design  
Navigate to lab directory: cd hierarchical_design  
Step 2: Create RTL and Testbench Files  
a) Adder: Reusable Parameterized Adder IP  
Create a file for adder :  adder.v  
// Simple parameterized adder  
module adder #(parameter WIDTH = 8 ) ( 
  input [WIDTH -1:0] a,     // First operand  
  input [WIDTH -1:0] b,     // Second operand  
  output [WIDTH -1:0] sum   // Result  
); 
assign sum = a + b;  
endmodule
