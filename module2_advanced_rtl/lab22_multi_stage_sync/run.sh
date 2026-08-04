#!/bin/bash
set -e
verilator --binary -j 0 -Wall \
  sync2_stage.v \
  sync3_stage.v \
  sync_tb.v \
  --top sync_tb --timing \
  --CFLAGS "-std=c++20" --trace
cd obj_dir
./Vsync_tb
echo "=== Simulation Complete ==="
