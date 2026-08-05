read_liberty osu018_stdcells.lib  
# Reads your synthesized gate -level Verilog netlist  
ii) read_verilog shift_register _synth.v  
# Links the loaded netlist and library to the top module name  
iii)  link_design shift_register  
# Loads your timing constraints from an SDC file  
iv) read_sdc shift_register .sdc 
# Runs timing analysis to check all timing constraints and generates a report.  
v) report_checks  
