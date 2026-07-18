# Vector-8: MCU–FPGA Hardware Accelerator

![Language](https://img.shields.io/badge/HDL-Verilog-blue)
![Platform](https://img.shields.io/badge/FPGA-Renesas%20SLG47910V-orange)
![MCU](https://img.shields.io/badge/MCU-RP2040-green)

Vector-8 is a custom **8-bit RISC-inspired hardware accelerator** designed to demonstrate MCU–FPGA co-design by offloading computationally intensive operations from a microcontroller to programmable logic.

The accelerator introduces a custom instruction model based on **Atomic Multi-Operations (AMOs)**, allowing multiple low-level operations to be compressed into a single hardware command. This reduces communication overhead over SPI and enables significant performance improvements compared to software-only execution.

---

## Overview

Microcontrollers are often limited by sequential execution when performing repetitive arithmetic and bit-manipulation workloads. Vector-8 addresses this bottleneck by pairing an RP2040 microcontroller with a Renesas SLG47910V ForgeFPGA device.

The RP2040 handles high-level control and workload management, while Vector-8 executes computational kernels directly in hardware.

```
              SPI Interface

+-----------+                  +----------------+
|           |                  |                |
|  RP2040   |  ------------->  |   Vector-8     |
|   MCU     |                  |   Accelerator |
|           |  <-------------  |                |
+-----------+                  +----------------+
                                |
                                |
                         Custom Hardware Datapath
                         (ALU + AMO Execution)
```

---

## Key Features

- Custom **8-bit RISC-inspired accelerator architecture**
- Hardware datapath implemented in **Verilog**
- RP2040 host interface through **SPI**
- Custom **Atomic Multi-Operation (AMO)** instruction framework
- Hardware execution of arithmetic and bit-manipulation workloads
- Automated Python benchmarking infrastructure
- Parametric frequency characterization

---

## Architecture

Vector-8 consists of three primary components:

### Control Interface

- SPI slave interface for MCU communication
- Command decoding
- Operand buffering
- Result transmission

### Execution Engine

- Custom instruction decoder
- 8-bit arithmetic datapath
- Bit manipulation units
- Atomic operation execution logic

### Host Software

- MicroPython firmware running on RP2040
- Workload generation
- Accelerator communication
- Performance benchmarking

---

## Atomic Multi-Operations (AMO)

Traditional MCU execution requires multiple instructions and memory accesses for compound operations.

Example:

```
Software Execution:

LOAD → SHIFT → MASK → ADD → STORE
```

Vector-8 combines these operations into a single accelerator command:

```
MCU:

SEND AMO COMMAND

        ↓

FPGA:

Decode → Execute → Return Result
```

This reduces:

- SPI communication overhead
- Instruction execution overhead
- MCU workload

---

## Performance Results

| Metric | Result |
|---|---:|
| Reduction in bus transactions | **92%** |
| Performance improvement over software | **12.3×** |
| Deterministic hardware overhead floor | **239 μs** |

---

## Frequency Characterization

The accelerator was evaluated across an operating frequency range of:

```
100 kHz ───────────────────── 6.5 MHz
```

The characterization mapped:

- Hardware execution overhead
- Communication bottlenecks
- Hardware/software crossover point

This identified the workload complexity threshold where FPGA offloading becomes more efficient than native MCU execution.

---

## Scaling Analysis

Vector-8 demonstrates fundamentally different scaling behavior compared to software execution.

### Software Execution

```
Runtime ∝ Number of Operations

O(N)
```

Additional operations require additional MCU instructions and execution cycles.

### Hardware Execution

```
Runtime ≈ Constant

O(1)
```

Dedicated hardware logic enables near-constant execution latency for supported operations.

---

## Tools & Technologies

### Hardware Design
- Verilog
- ForgeFPGA Designer
- Renesas SLG47910V

### Embedded Software
- RP2040
- MicroPython
- SPI Communication

### Verification & Analysis
- Python benchmarking framework
- Automated performance characterization
- Frequency sweep analysis

---

## Future Improvements

- Expand instruction set architecture
- Add pipelined execution stages
- Implement DMA-based MCU communication
- Support multiple parallel execution units
- Develop compiler-assisted instruction generation

---

## Author

**Mohammed Zaid Ali**

Electronics & Communication Engineering  
Focused on FPGA architectures, computer architecture, embedded systems, and hardware acceleration.
