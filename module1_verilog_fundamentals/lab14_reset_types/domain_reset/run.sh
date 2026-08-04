#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  domain_reset.v \
  domain_reset_tb.v \
  --top domain_reset_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vdomain_reset_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave domain_reset.vcd"
