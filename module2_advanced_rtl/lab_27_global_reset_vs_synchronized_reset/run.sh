#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall counter_async.v counter_sync.v reset_sync.v tb.v --top counter_async --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vcounter_async

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave counter_async.vcd"
