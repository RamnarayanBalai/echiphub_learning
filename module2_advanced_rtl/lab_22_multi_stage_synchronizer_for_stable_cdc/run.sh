#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall sync2_stage.v sync3_stage.v sync_tb.v --top sync_tb --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vsync_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave sync_tb.vcd"
