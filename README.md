# eChipHub Learning Path

> **VLSI Design & Verification using Open-Source EDA Tools**

This repository contains all the laboratory codes and scripts for Modules 1 to 5 of the eChipHub VLSI learning path. It is designed to be executed in a Linux-based Virtual Lab environment with pre-installed Open-Source EDA tools (Verilator, Yosys, OpenSTA, OpenLane).

## Repository Structure

```text
echiphub_learning/
├── module1_verilog_fundamentals/   # Basic logic gates to Mini-SoC (Verilator)
├── module2_advanced_rtl/           # FIFO, CDC, Clock Gating, Reset sync
├── module3_synthesis/              # Yosys synthesis tutorials & labs
├── module4_sta/                    # OpenSTA timing analysis labs
├── module5_physical_design/        # OpenLane physical design / ASIC flow
└── scripts/                        # Helper scripts for simulation/synthesis
```

## Module Details

### Module 1: Verilog Fundamentals
Focuses on design and simulation of RTL blocks using `verilator`.
*   **Combinational Logic**: AND Gate, Multiplexers (Gate/Dataflow/Behavioral), Half/Full Adders, ALU.
*   **Sequential Logic**: JK Flip-Flop, Counters (Up, Down, Ripple).
*   **Protocols & Subsystems**: UART Receiver, APB Timer, APB-UART Bridge, Simple Mini-SoC.
*   **Verification**: Each lab contains a `run.sh` to compile with Verilator and produce `.vcd` files for GTKWave.

### Module 2: Advanced RTL Concepts
*   **Metastability & Synchronization**: 2-stage/3-stage synchronizers for CDC (Clock Domain Crossing).
*   **Low Power Techniques**: Clock Gating, asynchronous FIFOs.
*   **Reset Strategies**: Sync, Async, Global, and Domain-specific resets.

### Module 3: Synthesis (Yosys)
*   Translating RTL code into generic netlists.
*   Understanding synthesis logs, reporting commands, and coding style impact.

### Module 4: Static Timing Analysis (OpenSTA)
*   Analyzing `synth.v` with OpenSTA using provided `.lib` files.
*   Extracting setup/hold margins and generating timing reports.

### Module 5: Physical Design (OpenLane)
*   ASIC Flow: Floorplanning, Placement, CTS (Clock Tree Synthesis), Routing, DRC/LVS.

## How to Run the Labs

Each module folder contains independent lab directories. To run a simulation:

1.  Navigate to the specific lab directory (e.g., `cd module1_verilog_fundamentals/lab05_up_counter`).
2.  Execute the run script: `./run.sh`
3.  Observe the output in the terminal and open the `.vcd` file in GTKWave to view the waveform.

**Dependencies:**
*   `verilator` (v4.0 or newer)
*   `yosys`
*   `opensta`
*   `openlane` (Dockerized environment)
*   `gtkwave` (for viewing waveforms)
