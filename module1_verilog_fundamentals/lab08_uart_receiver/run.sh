#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  uart_receiver.v \
  uart_receiver_tb.v \
  --top uart_receiver_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vuart_receiver_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave uart_receiver_tb.vcd"
