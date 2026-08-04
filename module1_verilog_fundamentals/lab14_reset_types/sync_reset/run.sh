#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  sync_reset_ff.v \
  sync_reset_tb.v \
  --top sync_reset_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vsync_reset_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave sync_reset.vcd"
