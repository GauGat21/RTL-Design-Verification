# 8-bit Barrel Shifter using 2:1 MUXes

## Overview
Designed an 8-bit combinational barrel shifter supporting logical left and logical right shifts using three cascaded stages of 2:1 MUX logic.

## Specifications
- 8-bit data input and output
- 3-bit variable shift amount (0–7)
- Logical left and right shifting
- Zero-fill behavior
- Combinational implementation
- No clock or reset

## Architecture
The design consists of three cascaded stages:
- Stage 1: Conditional shift by 1 bit
- Stage 2: Conditional shift by 2 bits
- Stage 3: Conditional shift by 4 bits

Each stage either shifts its input or passes it unchanged, depending on the corresponding shift amount bit.

## Verification
A self-checking SystemVerilog testbench exhaustively checks all 4096 combinations:
- 256 input values
- 8 shift amounts
- 2 shift directions

The expected output is calculated using an independent reference model.

## Tools
- SystemVerilog
- EDA Playground
- Icarus Verilog

## Result
All 4096 test cases are expected to pass.

https://edaplayground.com/x/LAtL
