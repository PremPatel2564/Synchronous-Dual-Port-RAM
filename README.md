# Synchronous Dual Port RAM (DPRAM)
## Overview

This project implements a **Synchronous Dual Port RAM (DPRAM)** using Verilog HDL. The design provides two independent memory ports (Port A and Port B), allowing simultaneous read and write operations using separate control signals.
The design is fully synthesizable and verified using a Verilog testbench.

## Features

- Synchronous Dual Port RAM
- Independent Port A and Port B
- Simultaneous read/write operations
- Parameterizable data width and memory depth
- Write collision detection
- Verilog testbench for functional verification

## Module Parameters

| Parameter | Default Value |
|-----------|--------------:|
| `WIDTH`   | 8 bits |
| `DEPTH`   | 256 locations |

---

## Project Files

```
Sync_dpram.v   // RTL Design
dpram_tb.v     // Testbench
README.md
```

---

## Simulation

Compile the design:

```bash
iverilog -o sim Sync_dpram.v dpram_tb.v
```

Run the simulation:

```bash
vvp sim
```

View the waveform:

```bash
gtkwave wave.vcd
```

---

## Verification

The testbench verifies:

- Reset functionality
- Port A read/write operations
- Port B read/write operations
- Simultaneous memory access
- Write collision detection

> **Note:** The testbench intentionally includes a write collision scenario to verify collision detection logic.

---

## Applications

- FPGA Memory Systems
- ASIC Designs
- Embedded Systems
- Shared Memory Architectures
- Digital Signal Processing (DSP)

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

---

## Author

**Prem Patel**

RTL Design • Digital Verification • Verilog • SystemVerilog • FPGA • ASIC
