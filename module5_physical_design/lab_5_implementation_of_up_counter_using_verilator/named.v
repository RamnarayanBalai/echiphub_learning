module named up_counter_4bit which 
implements a 4 -bit simple up counter. This module has three ports: clock input(clk), 
input reset (asynchronous), and count, which is a 4 -bit output register used to hold the  
current counter value. The always block is sensitive to the positive edge of both clk and 
reset, meaning the logic inside this block will execute whenever the clock signal rises 
or when the reset signal goes from low to high. Inside the block, a condition  checks if 
the reset is active; if it is, the counter is immediately set to 0000, clearing the count. If 
the reset is not active, the counter increments by 1 on each rising edge of the clock. 
Since the counter is 4 bits wide, it can count from 0000 (decima l 0) to 1111 (decimal 
15), and then wrap again to 0000, continuing in a loop.   
  
 
   
 
  
Truth table  
Clock 
Pulse   Q4 (MSB)  
  Q3  Q2  Q1 (LSB)   Binary   Decimal   
0  0  0  0  0  0000   0  
1  0  0  0  1  0001   1  
2  0  0  1  0  0010   2  
3  0  0  1  1  0011   3  
4  0  1  0  0  0100   4  
5  0  1  0  1  0101  5  
6  0  1  1  0  0110  6  
7  0  1  1  1  0111  7  
8  1  0  0  0  1000  8  
9  1  0  0  1  1001  9  
10  1  0  1  0  1010  10  
11  1  0  1  1  1011  11  
12  1  1  0  0  1100  12  
13  1  1  0  1  1101  13  
14  1  1  1  0  1110  14  
15  1  1  1  1  1111  15  
16  0  0  0  0  0000  0 (Repeat)  
  
Application:  
These versatile components are crucial in various digital systems, finding applications 
in areas such as timekeeping for digital clocks, frequency division, event tracking, and 
creating sequences in timers and controllers.  
Procedure to create project:  
Step 1: Set up Project Directory  
1.1:   Create a directory for your lab: mkdir <project_name>   
1.2:   Open lab directory: cd <Project_name>   
1.3:  Create directory for project: mkdir  simple_up_counter   
1.4:   Open project directory: cd simple_up_counter  
  
Step 2: Create Design file  
2.1:   Open gvim  editor for design with command:  
gvim up_counter_4bit.v  
 
 
    
 
 
RTL Design Code:   
module up_counter_4bit (input clk,  
      input reset,  
      output reg [3:0]count);  
always @(posedge clk or posedge reset)   
  begin    
 if(reset)      
 count <= 4'b0000;    
 else   
           count <= count + 1;  
  end  
endmodule
