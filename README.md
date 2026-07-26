# Digital Clock Project

Verilog-based digital clock system for FPGA with C++ testbench using Verilator.

## Tech Stack

- **Verilog (HDL)** — Hardware description
- **C++** — Testbench
- **Verilator** — Lint/simulation
- **Icarus Verilog** — Alternative simulation (.vvp)

## Features

- Module-based design:
  - `counter_60` — Seconds and minutes counter
  - `seven_segment_decoder` — BCD to 7-segment display
  - `split_digits` — Binary to individual digit conversion
  - `digital_clock_top` — Top-level integration
- 4-digit 7-segment display output
- Cascading counters (seconds → minutes → hours)
- C++ testbench with `.vcd` waveform dump

## Project Structure

```
Digital_Clock_Project/
├── counter_60.v
├── seven_segment_decoder.v
├── split_digits.v
├── digital_clock_top.v
├── tb.cpp            # C++ testbench
└── Makefile
```

## Setup

```bash
# Install Verilator (Windows via WSL or MSYS2)
# Or use Icarus Verilog
```

## How to Run

```bash
# With Verilator
verilator --cc digital_clock_top.v --exe tb.cpp
make -C obj_dir -f Vdigital_clock_top.mk
./obj_dir/Vdigital_clock_top

# With Icarus Verilog
iverilog -o clock_tb.vvp digital_clock_top.v tb.v
vvp clock_tb.vvp
gtkwave clock.vcd
```

## Author

**Varun C** — Moon Projects
