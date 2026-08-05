#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall clk_divider.v implements.v multi_clk_tb.v --top multi_clk_tb --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vmulti_clk_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave multi_clk_tb.vcd"
