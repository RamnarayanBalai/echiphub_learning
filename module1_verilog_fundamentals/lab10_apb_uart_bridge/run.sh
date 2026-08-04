#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall \
  uart.v \
  apb_uart_bridge.v \
  apb_uart_top.v \
  apb_uart_tb.v \
  --top apb_uart_tb --timing \
  --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vapb_uart_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave apb_uart_dump.vcd"
