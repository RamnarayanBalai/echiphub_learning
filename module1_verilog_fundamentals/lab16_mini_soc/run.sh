#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  counter.v \
  alu.v \
  mux2x1.v \
  mini_soc.v \
  mini_soc_tb.v \
  --top mini_soc_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vmini_soc_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave mini_soc.vcd"
