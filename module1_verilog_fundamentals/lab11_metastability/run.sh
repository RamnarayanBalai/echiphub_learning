#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  metastability.v \
  metastability_tb.v \
  --top metastability_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vmetastability_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave metastability.vcd"
