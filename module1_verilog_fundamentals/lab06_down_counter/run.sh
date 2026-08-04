#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  down_counter_4bit.v \
  down_counter_4bit_tb.v \
  --top down_counter_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vdown_counter_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave down_counter_4bit.vcd"
