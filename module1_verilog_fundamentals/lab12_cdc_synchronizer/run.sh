#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  cdc_sync.v \
  cdc_sync_tb.v \
  --top cdc_sync_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vcdc_sync_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave cdc_sync.vcd"
