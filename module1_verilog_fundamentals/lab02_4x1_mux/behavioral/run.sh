#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  mux4x1_behavioral.v \
  mux4x1_behavioral_tb.v \
  --top mux4x1_behavioral_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vmux4x1_behavioral_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave mux4x1_behavioral.vcd"
