module reset_top_tb;  
    reg  clk = 0;  
    reg  arst_n = 1;  
    wire [7:0] count;  
    wire srst_n;  
    reset_top dut (  
        .clk(clk),  
        .arst_n(arst_n),  
        .count(count),  
        .srst_n(srst_n)  
    ); 
    always #5 clk = ~clk; // 10 ns clock  
    initial begin  
        $dumpfile("reset_stretch2.vcd");  
        $dumpvars(0, reset_top_tb);  
        #7  arst_n = 0; // Assert off -cycle 
        #11 arst_n = 1; // Release, stretched 2 cycles  
        #100; 
        #3  arst_n = 0; // Quick second reset  
        #12 arst_n = 1;  
        #120 $finish;  
    end 
endmodule
