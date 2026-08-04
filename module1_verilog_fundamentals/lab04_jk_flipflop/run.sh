#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  jk_ff.v \
  jk_ff_tb.v \
  --top jk_ff_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vjk_ff_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave jk_ff.vcd"
