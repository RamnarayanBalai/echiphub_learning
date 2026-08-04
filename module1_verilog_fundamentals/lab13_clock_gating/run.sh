#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  ff_no_gating.v \
  ff_with_gating.v \
  ff_tb.v \
  --top ff_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vff_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave clock_gating.vcd"
