# 32-bit Arithmetic Logic Unit (ALU) in Verilog HDL

## Overview

This project implements a **32-bit Arithmetic Logic Unit (ALU)** in Verilog HDL. The ALU supports arithmetic, logical, shift, and comparison operations and generates processor status flags. The design was functionally verified using a custom Verilog testbench in Xilinx Vivado.

---

## Features

- 32-bit combinational ALU
- 16 ALU operations
- Carry Flag
- Zero Flag
- Negative Flag
- Overflow Flag
- Enable (ACK) signal
- Functional verification using a custom testbench

---

## Inputs

| Signal | Width | Description |
|--------|------:|-------------|
| a | 32 | Operand A |
| b | 32 | Operand B |
| op | 4 | Operation Select |
| en | 1 | Enable Signal |

---

## Outputs

| Signal | Width | Description |
|--------|------:|-------------|
| result | 33 | ALU Result |
| carry | 1 | Carry Flag |
| zero | 1 | Zero Flag |
| negative | 1 | Negative Flag |
| overflow | 1 | Overflow Flag |
| ack | 1 | Acknowledge Signal |

---

## Supported Operations

| Opcode | Operation |
|--------|-----------|
|0000|Addition|
|0001|Subtraction|
|0010|Increment|
|0011|Decrement|
|0100|Equality Check|
|0101|NOT|
|0110|AND|
|0111|OR|
|1000|XOR|
|1001|NAND|
|1010|NOR|
|1011|XNOR|
|1100|Logical Left Shift|
|1101|Logical Right Shift|
|1110|Greater Than|
|1111|Less Than|

---

## Status Flags

- **Carry** – Indicates carry-out during arithmetic operations.
- **Zero** – Set when the result is zero.
- **Negative** – Indicates a negative result (MSB = 1).
- **Overflow** – Indicates signed arithmetic overflow.

---

## Tools Used

- Verilog HDL
- Xilinx Vivado

---

## Repository Structure

```
32-bit-ALU-Verilog/
│
├── rtl/
│   └── ALU_32.v
│
├── tb/
│   └── ALU_32_tb.v
│
├── simulation/
│   
│   ├── alu_waveform.png
│   └── console_output.png
│
└── README.md
```

---

## Author
**Shrinithi K L**

ECE Student | RTL & VLSI Enthusiast
