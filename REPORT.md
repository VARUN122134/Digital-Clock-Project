# Digital Clock Project — Verilog FPGA Implementation

**Author:** Varun C  
**Project:** Moon Projects  
**Date:** July 2026  

---

## Table of Contents

1. [Introduction](#1-introduction)  
2. [System Architecture](#2-system-architecture)  
3. [Technology Stack](#3-technology-stack)  
4. [Module Descriptions](#4-module-descriptions)  
5. [Implementation Details](#5-implementation-details)  
6. [Usage Guide](#6-usage-guide)  
7. [Results and Conclusion](#7-results-and-conclusion)  
8. [Future Scope](#8-future-scope)  
9. [References](#9-references)  

---

## 1. Introduction

### Problem Statement

Designing a digital clock on FPGA requires fundamental understanding of sequential logic, counters, and display drivers. This project serves as a learning platform for Verilog HDL, module hierarchy, and simulation workflows.

### Objectives

- Design a 24-hour digital clock using Verilog
- Implement modular counters, BCD decoders, and digit split logic
- Simulate with a C++ testbench using Verilator
- Generate `.vcd` waveforms for verification

---

## 2. System Architecture

```
                         ┌──────────────┐
    clk ─────────────────▶              │
    rst ─────────────────▶  digital_    │
                         │  clock_top   │
                         │              │
                         └──────┬───────┘
                                │
          ┌─────────────────────┼────────────────────┐
          ▼                     ▼                    ▼
   ┌──────────────┐    ┌──────────────┐    ┌──────────────────┐
   │  counter_60  │    │  counter_60  │    │  hour counter    │
   │  (seconds)   │───▶│  (minutes)   │───▶│  (0–23)          │
   └──────────────┘    └──────────────┘    └────────┬─────────┘
                                                    │
                                                    ▼
                                          ┌──────────────────┐
                                          │   split_digits   │
                                          │  4× BCD output   │
                                          └────────┬─────────┘
                                                    │
                                          ┌──────────────────┐
                                          │  7-segment       │
                                          │  decoders (×4)   │
                                          └──────────────────┘
```

### Module Hierarchy

```
digital_clock_top
├── counter_60        (sec_counter)
├── counter_60        (min_counter)
├── hour_counter      (hours 0–23)
├── split_digits      (BCD digit extraction)
├── seven_segment_decoder (×4)
```

---

## 3. Technology Stack

| Technology | Purpose | Rationale |
|------------|---------|-----------|
| **Verilog (IEEE 1364-2001)** | HDL design | Industry standard for FPGA/ASIC |
| **Verilator** | Lint + simulation | Fast, C++-based, open-source |
| **Icarus Verilog** | Alternative sim | .vvp workflow, GTKWave support |
| **C++** | Testbench | Verilator-native, precise timing control |
| **Makefile** | Build automation | Simplifies compile/simulate cycle |

---

## 4. Module Descriptions

### 4.1 `counter_60`

- **Inputs:** `clk`, `rst`, `enable`
- **Outputs:** `count[5:0]` (0–59), `carry`
- **Description:** Counts from 0 to 59 on each rising edge when enabled. Generates a carry pulse on reaching 59.

### 4.2 `seven_segment_decoder`

- **Inputs:** `bcd[3:0]`
- **Outputs:** `seg[6:0]` (active-low segments a–g)
- **Description:** Converts BCD (0–9) to 7-segment display pattern.

### 4.3 `split_digits`

- **Inputs:** `value[7:0]`
- **Outputs:** `tens[3:0]`, `ones[3:0]`
- **Description:** Splits an 8-bit binary value into two BCD digits via repeated subtraction or lookup.

### 4.4 `digital_clock_top`

- **Inputs:** `clk_1hz`, `rst`
- **Outputs:** `seg0–seg3[6:0]`
- **Description:** Top module that instantiates and connects all sub-modules.

---

## 5. Implementation Details

### Counter Design

All counters are synchronous with active-low reset. The `counter_60` is implemented as:

```verilog
always @(posedge clk or negedge rst) begin
  if (!rst)
    count <= 6'd0;
  else if (enable) begin
    if (count == 6'd59)
      count <= 6'd0;
    else
      count <= count + 1'b1;
  end
end
```

### C++ Testbench

The testbench (`tb.cpp`) uses Verilator's `Vdigital_clock_top` class:

1. Instantiate the DUT
2. Apply reset
3. Toggle `clk_1hz` for 86400 cycles (24 hours simulation)
4. Monitor BCD outputs
5. Dump waveforms to `.vcd`
6. Verify counter rollovers at 59 and hour reset at 23

### Simulation Results

- Counter rollover at second 59 → minute increment
- Minute rollover at minute 59 → hour increment
- Hour rollover at hour 23 → midnight reset
- All 7-segment decoders produce correct patterns for 0–9

---

## 6. Usage Guide

### Prerequisites

- Verilator 4.x or Icarus Verilog
- C++ compiler (gcc/clang)
- GTKWave (optional, for waveform viewing)

### Running Simulation

```bash
# Verilator flow
verilator -Wall --cc digital_clock_top.v --exe tb.cpp
make -C obj_dir -f Vdigital_clock_top.mk
./obj_dir/Vdigital_clock_top

# Icarus flow
iverilog -o clock_tb.vvp digital_clock_top.v tb.v
vvp clock_tb.vvp
gtkwave clock.vcd
```

---

## 7. Results and Conclusion

The digital clock design was successfully simulated for 24 hours of real time (1 Hz clock, 86400 cycles). Module hierarchy and interconnection were verified via waveform analysis.

Key achievements:
- All counters operate correctly with proper cascading
- BCD to 7-segment conversion is accurate
- Top-level integration passes all testbench assertions
- `.vcd` waveforms confirm expected timing

The project demonstrates a clean modular Verilog design with industry-standard simulation tools.

---

## 8. Future Scope

- FPGA synthesis and bitstream generation (e.g., Nexys A7, Artix-7)
- Push-button time setting (set hours/minutes)
- Alarm functionality
- Additional display features (AM/PM indicator, date display)
- PLL-based clock generation from 50 MHz system clock
- Debouncing logic for physical buttons

---

## 9. References

1. Verilator — [https://www.veripool.org/verilator](https://www.veripool.org/verilator)
2. Icarus Verilog — [http://iverilog.icarus.com](http://iverilog.icarus.com)
3. IEEE Std 1364-2001 — Verilog Hardware Description Language
4. FPGA4Fun — Digital Clock Examples
