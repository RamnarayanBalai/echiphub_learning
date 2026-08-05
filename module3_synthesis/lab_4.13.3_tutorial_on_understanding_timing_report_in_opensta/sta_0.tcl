read_liberty osu018_stdcells.lib   
 
Step 3: Read Netlist(.v)  
read_verilog d_ff_synth .v 
 
 
Step 4: Linking design  
Link_design d_ff  
 
Step 5: Read SDC  
read_sdc d_ff.sdc 
 
 
   
 
Step 5: Timing  Report  
report_checks  
