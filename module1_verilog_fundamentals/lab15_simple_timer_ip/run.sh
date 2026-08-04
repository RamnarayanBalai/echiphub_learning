#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  simple_timer.v \
  simple_timer_tb.v \
  --top simple_timer_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vsimple_timer_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave simple_timer.vcd"
