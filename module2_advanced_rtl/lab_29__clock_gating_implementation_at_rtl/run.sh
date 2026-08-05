#!/bin/bash
set -e

# Step 1: Compile with Verilator
verilator --binary -j 0 -Wall icg_cell_model.v icg_cell_model_tb.v neg_latch_gating.v neg_latch_gating_tb.v pos_latch_gating.v pos_latch_gating_tb.v --top icg_cell_model_tb --timing --CFLAGS "-std=c++20" --trace

# Step 2: Run simulation
cd obj_dir
./Vicg_cell_model_tb

echo ""
echo "=== Simulation Complete ==="
echo "To view waveform: gtkwave icg_cell_model_tb.vcd"
