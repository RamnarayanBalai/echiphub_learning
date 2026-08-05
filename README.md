# eChipHub Learning Path: VLSI Design & Verification

> **Comprehensive VLSI Design & Verification Curriculum using Open-Source EDA Tools**

This repository contains all **55 laboratory exercises** and tutorial scripts for Modules 1 through 5 of the eChipHub VLSI learning path. It is designed to be executed in a Linux-based Virtual Lab environment using industry-standard Open-Source EDA tools: **Verilator**, **Yosys**, **OpenSTA**, and **OpenLane**.

---

## Table of Contents

1. [Repository Structure](#1-repository-structure)
2. [Module 1: Verilog Fundamentals (18 Labs)](#2-module-1-verilog-fundamentals)
3. [Module 2: Advanced RTL Concepts (10 Labs)](#3-module-2-advanced-rtl-concepts)
4. [Module 3: Synthesis with Yosys (18 Labs)](#4-module-3-synthesis-with-yosys)
5. [Module 4: Static Timing Analysis with OpenSTA (5 Labs)](#5-module-4-static-timing-analysis)
6. [Module 5: Physical Design with OpenLane (4 Labs)](#6-module-5-physical-design)
7. [How to Run the Labs](#7-how-to-run-the-labs)
8. [Toolchain Dependencies](#8-toolchain-dependencies)

---

## 1. Repository Structure

The curriculum is strictly divided into five progressive modules, mirroring the actual ASIC design flow: from RTL design and simulation, to synthesis, timing analysis, and final physical layout.

```text
echiphub_learning/
├── module1_verilog_fundamentals/   # Basic logic gates to Mini-SoC (18 Labs)
├── module2_advanced_rtl/           # FIFO, CDC, Clock Gating, Reset sync (10 Labs)
├── module3_synthesis/              # Yosys synthesis tutorials & scripts (18 Labs)
├── module4_sta/                    # OpenSTA timing analysis labs (5 Labs)
├── module5_physical_design/        # OpenLane physical design / ASIC flow (4 Labs)
└── README.md                       # This file
```

---

## 2. Module 1: Verilog Fundamentals
**Focus:** Digital logic design and cycle-accurate C++ simulation using Verilator.

This module contains **18 labs**, progressing from basic gates to a complete mini System-on-Chip (SoC).
*   **Combinational Logic (`lab01` - `lab03`):** AND Gate, 4x1 Multiplexers, Half/Full Adders, and ALU design.
*   **Sequential Logic (`lab04` - `lab07`):** JK Flip-Flop, Up/Down Counters, and Ripple Counters.
*   **Protocols & IP (`lab08` - `lab10`):** UART Receiver, APB Timer, and APB-UART Bridges.
*   **System Integration (`lab15` - `lab18`):** Simple Timer IP, Mini-SoC integration, Clock/Reset synchronization, and SoC debugging.

### Simulation Methodology (`run.sh`)
Every lab uses a standardized `run.sh` script to automate Verilator compilation and execution. For example, `lab05_up_counter` executes:
```bash
# Compile Verilog to C++ executable with waveform tracing enabled
verilator --binary -j 0 -Wall up_counter_4bit.v up_counter_4bit_tb.v \
    --top up_counter_tb --timing --CFLAGS "-std=c++20" --trace

# Run the generated simulation model
./obj_dir/Vup_counter_tb
```
This produces `.vcd` files that can be viewed in **GTKWave**.

---

## 3. Module 2: Advanced RTL Concepts
**Focus:** Industry-standard techniques for robust ASIC design.

This module contains **10 labs** covering complex timing and power domains:
*   **Clock Domain Crossing (CDC) (`lab22`, `lab24`, `lab28`):** 2-stage and multi-stage synchronizers, clock multiplexers, and clock dividers to safely pass signals between asynchronous domains.
*   **Asynchronous FIFOs (`lab23`):** Gray-code pointers and dual-port RAM architectures for safe multi-clock data transfer.
*   **Low Power Design (`lab25`, `lab29`):** Implementation of Clock Gating cells at the RTL level to reduce dynamic power, and an introduction to Power Gating.
*   **Reset Strategies (`lab27`):** Global vs. Synchronized resets, asynchronous assertion, and synchronous de-assertion techniques.
*   **Architecture (`lab26`):** Hierarchical design and IP reuse strategies.

---

## 4. Module 3: Synthesis with Yosys
**Focus:** Translating behavioral RTL into technology-mapped gate-level netlists.

This module contains **18 labs** exploring every facet of logic synthesis:
*   **Basic Synthesis (`3.1`, `3.2`):** Synthesizing 2x1 Muxes, Half/Full Adders, and 8-bit Shift Registers.
*   **Advanced Synthesis (`3.13`):** Synthesizing a 16-bit ALU and generating highly optimized netlists.
*   **Yosys Scripting (`synth_0.ys`):** Understanding the Yosys command flow. A typical Yosys script in these labs performs:
    ```tcl
    read_verilog mux_2x1.v 
    hierarchy -check -top mux_2x1 
    proc; opt; map; opt;           # High-level RTL optimization
    techmap; opt                   # Mapping to internal generic cells
    dfflibmap -liberty osu018_stdcells.lib  # Mapping flip-flops to target PDK
    abc -liberty osu018_stdcells.lib        # Mapping combinational logic using ABC
    clean
    write_verilog mux_2x1_synth.v
    ```
*   **Debugging (`lab_3.12`):** Parsing Yosys logs, understanding errors, and using reporting commands to analyze area and cell counts.

---

## 5. Module 4: Static Timing Analysis
**Focus:** Validating setup and hold constraints using OpenSTA.

This module contains **5 labs** dedicated to timing closure:
*   **Constraint Generation:** Writing SDC (Synopsys Design Constraints) files for clock definitions, input/output delays, and load/transition limits.
*   **Timing Analysis (`4.5`, `4.6`):** Analyzing the `synth.v` gate-level netlists of Multiplexers, Counters, and D-Flip-Flops using `.lib` liberty timing files.
*   **Reporting (`4.13`):** Generating and understanding Setup/Hold timing reports, identifying negative slack, and analyzing critical paths (e.g., in a GCD module).

---

## 6. Module 5: Physical Design
**Focus:** The complete RTL-to-GDSII ASIC implementation flow using OpenLane.

This module contains **4 labs** that tie everything together:
*   **The OpenLane Flow (`5.1`):** End-to-end execution of the automated TCL flow from RTL to GDSII layout.
*   **File Formats (`5.2.2`):** Understanding the artifacts generated at each stage: `DEF` (Design Exchange Format), `LEF` (Library Exchange Format), `SPEF` (Standard Parasitic Exchange Format), and `GDSII`.
*   **Clock Tree Synthesis (CTS) (`5.5`):** Concepts of H-trees, buffered trees, and minimizing clock skew across the die.
*   **Floorplanning (`5.7`):** Analyzing die area, core utilization, pin placement, and Power Distribution Networks (PDN).

---

## 7. How to Run the Labs

Each of the 55 labs is designed to be standalone. To run a specific simulation or synthesis task:

1.  Navigate into the specific lab directory:
    ```bash
    cd module1_verilog_fundamentals/lab05_up_counter
    ```
2.  Execute the provided run script or Yosys script:
    ```bash
    ./run.sh          # For Verilator simulations
    # OR
    yosys synth_0.ys  # For Yosys synthesis labs
    ```
3.  **Simulation Results:** For Verilator labs, observe the terminal output. To view the waveform, open the generated `.vcd` file:
    ```bash
    gtkwave up_counter_4bit.vcd
    ```

---

## 8. Toolchain Dependencies

To execute all 5 modules, the following Open-Source EDA tools must be installed:

*   **Verilator** (`v4.0` or newer) — For cycle-accurate C++ simulation.
*   **Yosys** — For RTL logic synthesis and technology mapping.
*   **OpenSTA** — For Static Timing Analysis (Setup/Hold verification).
*   **OpenLane** — Dockerized environment for the complete RTL-to-GDSII Physical Design flow.
*   **GTKWave** — For viewing simulation waveforms (`.vcd` / `.fst`).
