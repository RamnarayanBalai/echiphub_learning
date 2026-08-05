#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall async_fifo.v async_fifo_tb.v --top async_fifo_tb --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vasync_fifo_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave async_fifo_tb.vcd"
