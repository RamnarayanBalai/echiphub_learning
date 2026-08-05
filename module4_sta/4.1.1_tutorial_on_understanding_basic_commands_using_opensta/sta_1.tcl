read_liberty -corner wc example1_slow.lib  //loads data from a liberty format  
                                                                                                     library file.  
read_liberty -corner typ example1_typ.lib  // loads data from a liberty   
                                                                                                        format library file.  
read_liberty -corner bc example1_fast.lib // loads data from a liberty  
                                                                                                        format library file.  
read_verilog example1.v // to read  verilog  code 
link_design top // link the verilog netlist to libraries  
set_timing_derate -early 0.9 //timing derate factor to early  (min) delay path     
 
set_timing_derate -late 1.1 //timing derate  factor to early (max) de lay path  
create_clock -name clk -period 10 {clk1 clk2 clk3} // clock constrai nts 
set_input_delay -clock clk 0 {in1 in2} // input constrai nts 
report_checks // used to generate timing reports  
