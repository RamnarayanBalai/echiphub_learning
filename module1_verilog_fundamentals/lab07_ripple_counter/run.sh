#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  ripple_up_counter_4bit.v \
  ripple_up_counter_4bit_tb.v \
  --top ripple_up_counter_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vripple_up_counter_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave ripple_up_counter.vcd"
