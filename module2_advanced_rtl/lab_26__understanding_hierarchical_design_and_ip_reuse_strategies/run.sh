#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall counter.v for.v interactions.v module.v --top counter --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vcounter

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave counter.vcd"
