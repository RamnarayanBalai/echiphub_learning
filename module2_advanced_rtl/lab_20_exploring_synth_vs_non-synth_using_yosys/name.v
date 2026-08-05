module 
name as and_gate)  
 
proc; opt; fsm; opt; memory; opt  
#(This command performs the internal processes done by yosys tool as well as map the 
fsms, and memory block if any are present in the design)  
 
techmap; opt  
#(This command maps the design to your internal cell library)  
 
dfflibmap -liberty /home/<coe -
no>/Desktop/Technology_PDKs/osu018/osu018_stdcells.lib  
#(This command maps the flip -flops present in your design to your standard cell library)  
 
abc –liberty /home/<coe -
no>/Desktop/Technology_PDKs/osu018/osu018_stdcells.lib  
#(This command maps the logic of your design to your standard cell library )  
clean  
#(This command removes the unused wires if any from your design)     
 
 
show 
#(This command opens a pictorial representation of your design showing how many 
standard cells are used and how they are connected in your design)  
 
write_verilog and_gate_netlist.v  
#(This command writes the synthesized gate level netlist in Verilog format with the name 
and_gate_netlist.v)  
 
3.3: Save and exit the editor  
Type :wq! and press Enter  
3.4: List the files to confirm they are saved  : ls 
Step 4: Synthesize the Design using Yosys  
4.1: Run Yosys Open -Synthesis Suit Tool  
yosys 
4.2: Now run the script file you have created for the design  
script and_gate.ys  
Step 5: View Synthesis Output  
5.1: The synthesis will pass for the synthesizable Verilog code.  
 
5.2:  Now exit from the Yosys tool  
exit 
5.3: After successful synthesis, a new file i.e. synthesized gate level netlist 
and_gate_netlist .v will be created . 
 
5.4 Observe the difference between  and_gate.v and and_gate_netlist.v  
   
 
 
Lab 2 : Synthesis of And_Gate non-synthesizable design code  
Step 1: Navigate into the project directory:  and_gate  
Step 2: Open GVim to write the non-synthesizable and gate  design code  
gvim and_gate _non_synth .v  (non-synthesizable design code)  
// Non -Synthesizable AND gate design code  
 
module and_gate_non_synth (  
input a,  
input b,  
output reg y  
); 
 
// Non-synthesizable construct: Initial block  
initial begin  
y = 0; 
end 
 
// Non-synthesizable construct: Delay (#)  
always @(a or b) begin  
#5 y = a & b;  
end 
 
// Non-synthesizable construct: $display system task  
always @(y) begin  
$display("TIME=%0t : a=%b b=%b y=%b", $time, a, b, y);  
end 
 
// Non-synthesizable construct: $monitor task  
initial begin  
$monitor("MONITOR: time=%0t a=%b b=%b y=%b", $time, a, b, y);  
end 
// Non-synthesizable construct: Simulation termination  
initial begin  
#120; 
$display("Simulation Fin ished");  
$finish;  
end 
 
endmodule
