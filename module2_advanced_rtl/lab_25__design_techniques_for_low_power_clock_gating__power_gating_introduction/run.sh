#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall counter_baseline.v counter_clk_gate.v counter_pwr_gate.v low_power_tb.v --top low_power_tb --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vlow_power_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave low_power_tb.vcd"
