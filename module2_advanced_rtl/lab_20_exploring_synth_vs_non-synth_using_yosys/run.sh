#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall alu.v and_gate.v counter.v mux2x1.v name.v with.v --top alu --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Valu

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave alu.vcd"
