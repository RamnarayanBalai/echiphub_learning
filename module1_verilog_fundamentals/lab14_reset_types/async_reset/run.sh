#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  async_reset_ff.v \
  async_reset_tb.v \
  --top async_reset_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vasync_reset_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave async_reset.vcd"
