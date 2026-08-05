#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall plug.v top.v What.v --top plug --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vplug

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave plug.vcd"
