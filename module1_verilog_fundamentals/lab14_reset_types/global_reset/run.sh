#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  global_reset.v \
  global_reset_tb.v \
  --top global_reset_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vglobal_reset_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave global_reset.vcd"
