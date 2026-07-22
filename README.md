# RISC-V-Dadda-Multiplier-Architectures-with-2-Stage-Pipelining-and-SIMD
Verilog implementation of non-pipelined and 2-stage pipelined Dadda multipliers with SIMD acceleration integrated into a custom 32-bit RISC-V processor

## Overview

This repository presents the design and implementation of Dadda multiplier architectures integrated into a custom 32-bit RISC-V processor. The work investigates the impact of pipelining and SIMD-based parallelism on multiplier performance for FPGA-based embedded systems.

Hardware architectures are implemented and compared:

- Non-Pipelined Dadda Multiplier
- Non-Pipelined SIMD Dadda Multiplier
- 2-Stage Pipelined Dadda Multiplier
- 2-Stage SIMD Dadda Multiplier

All designs are developed in Verilog HDL, synthesized and implemented using Xilinx Vivado

---

## Implemented Architectures

### Non-Pipelined Dadda Multiplier
- Recursive 32-bit Dadda multiplier
- Four 16×16 Dadda multiplier blocks
- Baseline implementation

---

### 2-Stage Pipelined Dadda Multiplier
Pipeline stages include:

**Stage 1**
- Parallel generation of four 16×16 partial products
- Pipeline register insertion

**Stage 2**
- Partial-product accumulation
- Final 64-bit product generation

The 2-stage pipeline improves operating frequency while maintaining low hardware overhead.

---

### 2-Stage SIMD Dadda Multiplier

- Two parallel 16-bit Dadda multiplier lanes
- Simultaneous lower and upper half-word multiplication
- SIMD output concatenation
- Optimized for data-parallel image processing and CNN workloads

---

## Features

- 32-bit Recursive Dadda Multiplier
- 16-bit Recursive Dadda Multiplier
- 8-bit and 4-bit Recursive Dadda Modules
- 2-Stage Pipeline Architecture
- SIMD Dual-Lane Multiplication
- Custom RISC-V ALU Integration
- Fully Synthesizable Verilog HDL
- Vivado 2024.1 Compatible

---

## Applications

- CNN Acceleration
- Image Processing
- Embedded AI
- Digital Signal Processing
- FPGA-Based RISC-V Processors
- Edge Computing

---
## Performance Comparison

The implemented architectures were evaluated using **Xilinx Vivado 2024.1**.

| Metric | Non-Pipelined | Non-Pipelined SIMD | 2-Stage Dadda | 2-Stage SIMD |
|:------------------------------|:--------------:|:------------------:|:-------------:|:------------:|
| **WNS (Implementation, ns)** | -9.839 | -12.362 | **+0.978** | **+0.978** |
| **TNS (Implementation, ns)** | -9841.420 | -15563.082 | **0.000** | **0.000** |
| **Critical Path Delay (ns)** | 17.839 | 20.362 | **7.022** | **7.022** |
| **Estimated Fmax (MHz)** | 56.1 | 49.1 | **142.4** | **142.4** |
| **Pipeline Latency (Cycles)** | 1 | 1 | 2 | 2 |
| **Total Endpoints** | 5226 | 5130 | 3162 | 3162 |
| **Failing Endpoints** | 3368 | 4310 | **0** | **0** |
| **Hold Slack (ns)** | 0.130 | 0.079 | **0.237** | **0.237** |
| **Total Power (W)** | 0.238 | 0.240 | **0.108** | **0.108** |
| **Dynamic Power (W)** | 0.145 | 0.147 | **0.017** | **0.017** |
| **Static Power (W)** | 0.093 | 0.093 | **0.092** | **0.092** |
| **Clock Power (W)** | 0.007 | 0.006 | **0.004** | **0.004** |
| **Logic Power (W)** | 0.046 | 0.049 | **0.005** | **0.005** |
| **Signal Power (W)** | 0.090 | 0.091 | **0.008** | **0.008** |
| **Power Delay Product (nJ)** | 4.25 | 4.89 | **0.76** | **0.76** |
| **Energy per Operation (nJ)** | 4.24 | 4.89 | **1.52** | **1.52** |

## Key Results

- ✔️ The **2-stage pipelined architectures** successfully achieved timing closure with **positive Worst Negative Slack (WNS = +0.978 ns)** and **zero failing endpoints**.
- 🚀 Pipelining reduced the **critical path delay** from **17.839 ns** to **7.022 ns**, increasing the estimated maximum operating frequency from **56.1 MHz** to **142.4 MHz**.
- ⚡ The **2-stage architectures** achieved the **lowest total power (0.108 W)** while significantly reducing dynamic, clock, logic, and signal power compared to the non-pipelined implementations.
- 🔋 The **2-stage Dadda** and **2-stage SIMD** architectures exhibited the **lowest Power Delay Product (0.76 nJ)** and **Energy per Operation (1.52 nJ)**, demonstrating superior energy efficiency.
- 🔄 SIMD acceleration enables **parallel 16-bit multiplication** for improved data-level parallelism, making the **2-stage SIMD Dadda multiplier** well suited for FPGA-based image processing and CNN acceleration.

## Experimental Summary

The implemented architectures were evaluated using synthesis, implementation, timing, power, and energy metrics.

Among the evaluated designs, the **2-stage pipelined SIMD Dadda multiplier** achieved the best balance between throughput, power efficiency, and hardware complexity, making it the preferred architecture for FPGA-based CNN acceleration.

---

