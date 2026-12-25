# UART (Universal Asynchronous Receiver-Transmitter) — RTL Design & Verification

A parameterized, synthesizable **UART Receiver (`uart_rx`)** and Transmitter (`uart_tx`) design written in **Verilog / SystemVerilog** as part of my RTL-to-GDSII signoff coursework (NIELIT ChipCraft) and VLSI design portfolio.

## Overview

UART is a widely used asynchronous serial communication protocol that transmits and receives data frame-by-frame without a shared clock. This project implements configurable baud-rate timing using clock-cycle counters (`CLKS_PER_BIT`), 2-stage flip-flop input synchronization to mitigate metastability, and mid-bit sampling for reliable noise immunity.

### Key Features
- **Configurable Baud Rate:** Parameterized via `CLK_FREQ` and `BAUD_RATE` (or directly via `CLKS_PER_BIT = CLK_FREQ / BAUD_RATE`).
- **8N1 Frame Format:** 1 Start bit (`0`), 8 Data bits (LSB-first), No Parity, 1 Stop bit (`1`).
- **Metastability Protection:** Synchronized serial input (`rx_sync`) using a 2-FF synchronizer chain.
- **Mid-Bit Sampling:** Verifies the Start bit at `CLKS_PER_BIT >> 1` and samples each subsequent data bit near its center to tolerate clock drift and line noise.
- **Self-Checking Testbench:** Automated SystemVerilog verification environment with task-based stimulus generation and pass/fail checks.

---

## Architecture & FSM Design

### UART Receiver (`uart_rx`)
The receiver operates as a 4-state Finite State Machine (FSM):

| State | Description |
| :--- | :--- |
| **`IDLE`** | Monitors `rx_sync` for a falling edge (`1'b0`), indicating the start of a frame. |
| **`START`** | Counts up to `CLKS_PER_BIT >> 1` (midpoint of the start bit). Re-checks `rx_sync == 1'b0` to filter false glitches; returns to `IDLE` if high, else transitions to `RECV`. |
| **`RECV`** | Counts `CLKS_PER_BIT - 1` cycles per bit across 8 iterations, shifting in each bit **LSB-first** into the output data register. |
| **`STOP`** | Waits for one full bit period (`CLKS_PER_BIT - 1`) to sample the stop bit (`1'b1`), asserts the `rx_done` / `data_valid` pulse, and returns to `IDLE`. |

---

## Port List (`uart_rx`)

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock |
| `rst_n` / `rst` | Input | 1 | Synchronous/Asynchronous reset |
| `rx` | Input | 1 | Asynchronous serial receive line |
| `rx_data` | Output | 8 | Received parallel byte (LSB-first) |
| `rx_done` | Output | 1 | Single-cycle pulse asserted when a valid byte is received |

*(Adjust signal names if your top-level module uses slightly different port identifiers.)*

---

## Repository Structure

```text
├── rtl/
│   ├── uart_rx.v          # UART Receiver RTL
│   ├── uart_tx.v          # UART Transmitter RTL (if included)
│   └── uart_top.v         # Top-level wrapper (if included)
├── tb/
│   └── uart_rx_tb.sv      # Self-checking SystemVerilog testbench
├── docs/
│   └── waveforms/         # Simulation waveform screenshots
└── README.md
