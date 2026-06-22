# VLSI Project – FIFO Verification

## Overview

This project demonstrates the design and verification of a synchronous FIFO (First-In-First-Out) memory using Verilog HDL and SystemVerilog. The FIFO stores incoming data and retrieves it in the same order, ensuring data integrity during communication between digital systems.

## Objectives

- Design a parameterized FIFO using Verilog HDL
- Implement write and read operations with full/empty flag protection
- Develop a SystemVerilog testbench
- Verify FIFO functionality through simulation
- Perform synthesis on Xilinx FPGA

## Tools Used

- Vivado 2020.1
- Verilog HDL
- SystemVerilog
- XSim Simulator

## Project Files

```
├── src/
│   └── fifo.v              # FIFO RTL Design
├── tb/
│   └── fifo_tb.sv          # SystemVerilog Testbench
└── sim/
    ├── run_vivado.tcl      # Simulation Script
    ├── run_synthesis.tcl   # Synthesis Script
    └── Makefile            # Icarus Verilog Script
```

## FIFO Specifications

| Parameter      | Value  |
|----------------|--------|
| Data Width     | 8-bit  |
| FIFO Depth     | 100    |
| Full Flag      | Yes    |
| Empty Flag     | Yes    |
| Overflow Protection | Yes |

## FIFO Operation

### Write Sequence
```
WRITE : 1
WRITE : 2
...
WRITE : 100
```

### Read Sequence
```
PASS : Expected=1 Received=1
PASS : Expected=2 Received=2
...
PASS : Expected=100 Received=100
```

## Simulation Results

```
=== FIFO Verification Started ===

--- Test 1: Basic Write and Read ---
WRITE : 10
WRITE : 20
WRITE : 30
WRITE : 40
WRITE : 50
PASS : Expected=10 Received=10
PASS : Expected=20 Received=20
PASS : Expected=30 Received=30
PASS : Expected=40 Received=40
PASS : Expected=50 Received=50

--- Test 2: Full and Empty Flags ---
PASS : Full flag asserted correctly
PASS : Full flag de-asserted correctly

--- Test 3: Read until Empty ---
PASS : Empty flag asserted correctly

=== Verification Completed ===
PASSED: 107 / 107
```

## Verification Flow

1. Apply Reset
2. Write Data into FIFO
3. Read Data from FIFO
4. Compare Expected and Received Data
5. Verify Data Integrity
6. Check Full and Empty Flags
7. Analyze Waveforms

## How to Run

### Simulation (Vivado)
```bash
cd sim
vivado -mode batch -source run_vivado.tcl
```

### Synthesis (Vivado)
```bash
cd sim
vivado -mode batch -source run_synthesis.tcl
```

### Simulation (Icarus Verilog)
```bash
cd sim
make simulate
make wave
```

## Key Learning Outcomes

- FIFO Architecture
- Verilog RTL Design
- SystemVerilog Testbench Development
- Functional Verification
- FPGA Synthesis
- Simulation and Debugging
- Waveform Analysis

## Author

Prajwal Gowda N S

B.E Electronics & Communication Engineering (ECE)

VLSI & FPGA Learner
