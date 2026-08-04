#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  half_adder_gatelevel.v \
  half_adder_gatelevel_tb.v \
  --top half_adder_gatelevel_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vhalf_adder_gatelevel_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave half_adder_gatelevel.vcd"
