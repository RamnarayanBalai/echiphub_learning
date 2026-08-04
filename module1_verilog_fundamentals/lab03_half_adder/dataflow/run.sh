#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  half_adder_dataflow.v \
  half_adder_dataflow_tb.v \
  --top half_adder_dataflow_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vhalf_adder_dataflow_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave half_adder_dataflow.vcd"
