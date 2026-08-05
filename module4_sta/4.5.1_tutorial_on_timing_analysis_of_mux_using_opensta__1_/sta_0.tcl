read_liberty osu018_stdcells.lib  
# Reads your synthesized gate -level Verilog netlist  
ii) read_verilog mux_2x1_synth.v     
 
# Links the loaded netlist and library to the top module name  
iii)  link_design mux_2x1 
# Loads your timing constraints from an SDC file  
iv) read_sdc mux_2x1.sdc  
# Runs timing analysis to check all timing constraints and generates a report.  
v) report_checks  
