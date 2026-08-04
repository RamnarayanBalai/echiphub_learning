#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  apb_timer.v \
  apb_timer_tb.v \
  --top apb_timer_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vapb_timer_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave apb_timer.vcd"
