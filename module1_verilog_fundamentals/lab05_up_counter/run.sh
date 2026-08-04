#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  up_counter_4bit.v \
  up_counter_4bit_tb.v \
  --top up_counter_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vup_counter_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave up_counter_4bit.vcd"
