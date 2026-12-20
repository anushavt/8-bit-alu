
# 8-Bit ALU Design and Verification

## 1. Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs arithmetic, logical and shift operations based on a 3-bit opcode. A SystemVerilog testbench is used to verify the functionality of the design.

## 2. Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT of A |
| 110 | SLL | Logical left shift |
| 111 | SRL | Logical right shift |

Shift amount is determined by the lower three bits of B.

## 3. Design Specifications

- Input operands: 8-bit A and B
- Opcode: 3-bit control input
- Output: 8-bit result
- Status flags:
  - Carry
  - Zero
  - Signed overflow

The arithmetic unit uses a shared adder/subtractor architecture based on two's complement arithmetic.

## 4. Project Structure

- `rtl/` – ALU hardware description
- `tb/` – SystemVerilog verification testbench
- `simulation/` – Simulation outputs and waveform files

## 5. Tools Used

- Verilog HDL
- SystemVerilog
- Icarus Verilog
- GTKWave (planned waveform inspection)

## 6. Verification

The ALU was verified using a SystemVerilog testbench
with 13 test cases.

The testbench checks:

- Addition and subtraction
- Bitwise AND, OR, XOR and NOT
- Logical left and right shifts
- Arithmetic overflow
- Subtraction borrow
- Maximum 8-bit addition
- Zero flag behaviour

All 13 test cases passed successfully using Icarus Verilog.

## 7. Future Improvements

- Expand verification with additional edge cases
- Add randomized testing
- Inspect signal waveforms using GTKWave
- Improve verification coverage
