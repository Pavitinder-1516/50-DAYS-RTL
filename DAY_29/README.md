# Day 29 — PIPO Register (Parallel-In Parallel-Out)

## Overview

Day 29 focuses on designing a **4-bit Parallel-In Parallel-Out (PIPO) Register** using Verilog HDL.

A PIPO register is a sequential logic circuit that accepts multiple bits of data simultaneously and makes the stored data available simultaneously at its parallel outputs.

Unlike serial shift registers, PIPO registers transfer all bits together in a single clock cycle.

## Objective

- Understand the working principle of a PIPO register.
- Implement a 4-bit PIPO register using Verilog HDL.
- Understand parallel data loading and storage.
- Implement synchronous reset and write enable.
- Verify the design using a Verilog testbench.

## Specifications

| Signal | Width | Description |
| ------ | ----- | ----------- |
| `clk` | 1 bit | Clock input |
| `rst` | 1 bit | Active-high synchronous reset |
| `en` | 1 bit | Register enable |
| `parallel_in` | 4 bits | Parallel data input |
| `parallel_out` | 4 bits | Parallel data output |

The register responds to the **rising edge** of the clock. When `rst` is HIGH at a rising edge, the register is cleared to `0000`.

When `en` is HIGH, the input data is loaded into the register. When `en` is LOW, the register retains its previous value.

## Operation Table

| `rst` | `en` | Operation |
| ----- | ----- | --------- |
| 1 | X | Clear register |
| 0 | 0 | Hold previous data |
| 0 | 1 | Load parallel data |

## Working Principle

1. **Reset:** Clears all four register bits to `0000`.
2. **Parallel Loading:** Loads all four input bits simultaneously on the rising clock edge.
3. **Data Storage:** Stores the loaded data until another load operation occurs.
4. **Parallel Output:** Makes all four stored bits available simultaneously.

## RTL Design Concept

A clocked `always` block with non-blocking assignments (`<=`) is used to model the sequential behavior.

```verilog
always @(posedge clk) begin
    if (rst)
        data_out <= 4'b0000;
    else if (en)
        data_out <= parallel_in;
end
```

This snippet illustrates synchronous reset and parallel data loading. When enable is LOW, no assignment is made, so the register holds its previous value.

## Example

Suppose the parallel input is:

`parallel_in = 4'b1011`

When `en = 1` at the rising clock edge:

`parallel_out = 1011`

If the input changes to `1100` while `en = 0`, the output remains:

`parallel_out = 1011`

The register updates only when enabled at a rising clock edge.

## Project Structure

```text
Day-29-PIPO-Register/
├── README.md
├── rtl/
│   └── pipo_register.v
└── tb/
    └── pipo_register_tb.v
```

## Concepts Covered

- Sequential logic design
- Parallel data transfer
- Register architecture
- Clock-controlled data storage
- Synchronous reset
- Enable-controlled registers
- Non-blocking assignments (`<=`)
- Testbench development and waveform analysis

## Simulation

Using Icarus Verilog, compile the RTL design and testbench:

```bash
iverilog -o pipo_sim rtl/pipo_register.v tb/pipo_register_tb.v
```

Run the simulation:

```bash
vvp pipo_sim
```

To inspect the waveform, if the testbench generates `pipo_register.vcd`:

```bash
gtkwave pipo_register.vcd
```

## Verification Checklist

- [ ] Verify synchronous reset operation.
- [ ] Verify parallel loading of all four bits.
- [ ] Verify data retention when enable is LOW.
- [ ] Verify register updates only on rising clock edges.
- [ ] Test multiple parallel input patterns.
- [ ] Verify reset priority over enable.
- [ ] Inspect the simulation waveform.

## Applications

- Temporary data storage
- CPU and processor registers
- Data buffering
- Digital signal processing
- Parallel data transfer systems

## Learning Outcome

After completing Day 29, I will understand how a PIPO register stores and transfers multiple bits simultaneously using clock-controlled Verilog logic.

## Next Step — Day 30: Universal Shift Register

Design a 4-bit Universal Shift Register and explore parallel loading, left shifting, right shifting, and hold operations using control signals.

## Progress Tracker

- [x] Day 1 — Basic Logic Gates
- [x] Day 2 — NAND, NOR, XOR and XNOR Gates
- [x] Day 3 — 2:1 Multiplexer
- [x] Day 4 — 4:1 Multiplexer
- [x] Day 5 — 1:4 Demultiplexer
- [x] Day 6 — 2-to-4 Decoder
- [x] Day 7 — 4-to-2 Encoder
- [x] Day 8 — 4-to-2 Priority Encoder
- [x] Day 9 — Half Adder
- [x] Day 10 — Full Adder
- [x] Day 11 — Ripple Carry Adder
- [x] Day 12 — Carry Look-Ahead Adder
- [x] Day 13 — 4-bit ALU
- [x] Day 14 — 4-bit Magnitude Comparator
- [x] Day 15 — Priority Encoder
- [x] Day 16 — 4-bit Barrel Shifter
- [x] Day 17 — Parity Generator and Checker
- [x] Day 18 — Binary-to-Gray Code Converter
- [x] Day 19 — Multi-Operand Adder
- [x] Day 20 — Binary Tree Adder
- [x] Day 21 — D Flip-Flop
- [x] Day 22 — JK Flip-Flop
- [x] Day 23 — T Flip-Flop
- [x] Day 24 — 4-bit Register
- [x] Day 25 — SISO Shift Register
- [ ] Day 26 — To be updated
- [ ] Day 27 — PISO Shift Register
- [ ] Day 28 — SIPO Shift Register
- [ ] Day 29 — PIPO Register

---

*Part of my 50 Days of RTL Design challenge — building digital design fundamentals through Verilog, simulation, and verification.*
