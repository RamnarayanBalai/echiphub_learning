#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  and_gate_design.v \
  and_gate_tb.v \
  --top and_gate_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vand_gate_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave and_gate_dump.vcd"
