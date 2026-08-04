#!/bin/bash
set -e
verilator --binary -j 0 -Wall \
  fifo.v \
  fifo_tb.v \
  --top fifo_tb --timing \
  --CFLAGS "-std=c++20" --trace
cd obj_dir
./Vfifo_tb
echo "=== Simulation Complete ==="
