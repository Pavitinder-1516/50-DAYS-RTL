# Day 27 — PISO Shift Register (Parallel-In Serial-Out)

## Overview

Day 27 focuses on designing a **4-bit Parallel-In Serial-Out (PISO) Shift Register** using Verilog HDL.

A PISO shift register is a sequential logic circuit that accepts multiple bits of data simultaneously through parallel inputs and transmits them serially, one bit at a time.

It supports two main operations: parallel loading and serial shifting.

## Objective

- Understand the working principle of a PISO shift register.
- Implement a 4-bit PISO shift register using Verilog.
- Understand parallel data loading and serial data transmission.
- Implement synchronous reset and load control.
- Verify the design using a Verilog testbench.

## Specifications

| Signal | Width | Description |
| ------ | ----- | ----------- |
| `clk` | 1 bit | Clock input |
| `rst` | 1 bit | Active-high synchronous reset |
| `load` | 1 bit | Parallel load control |
| `parallel_in` | 4 bits | Parallel data input |
| `serial_out` | 1 bit | Serial data output |

The shift register responds to the **rising edge** of the clock. When `rst` is HIGH at a rising edge, the register is cleared to `0000`.

When `load` is HIGH, parallel data is loaded into the register. When `load` is LOW, the register shifts its contents towards the serial output.

## Operation Table

| `rst` | `load` | Operation |
| ----- | ------ | --------- |
| 1 | X | Clear register |
| 0 | 1 | Parallel load |
| 0 | 0 | Shift data |

## Working Principle

1. **Reset:** Clears all four register bits to `0000`.
2. **Parallel Load:** Loads all four input bits simultaneously.
3. **Serial Shifting:** Shifts the stored data by one position on every rising clock edge.
4. **Serial Output:** Outputs one bit at a time through `serial_out`.

For a right-shifting implementation, the MSB is shifted towards the LSB, and the LSB is transmitted through the serial output.

## RTL Design Concept

A clocked `always` block with non-blocking assignments (`<=`) is used to model the sequential behavior.

```verilog
always @(posedge clk) begin
    if (rst)
        shift_reg <= 4'b0000;
    else if (load)
        shift_reg <= parallel_in;
    else
        shift_reg <= {1'b0, shift_reg[3:1]};
end

assign serial_out = shift_reg[0];
```

This snippet illustrates synchronous reset, parallel loading, and right-shift operation. The complete module should declare its input and output ports.

## Example

Suppose the parallel input is:

`parallel_in = 4'b1011`

After parallel loading:

`shift_reg = 1011`

During successive right shifts, the serial output sequence is:

`1 → 1 → 0 → 1`

The bits are transmitted one at a time, starting with the LSB.

## Project Structure

```text
Day-27-PISO-Shift-Register/
├── README.md
├── rtl/
│   └── piso_shift_register.v
└── tb/
    └── piso_shift_register_tb.v
```

## Concepts Covered

- Sequential logic design
- Parallel data loading
- Serial data transmission
- Shift register architecture
- Clock-controlled data movement
- Synchronous reset
- Non-blocking assignments (`<=`)
- Testbench development and waveform analysis

## Simulation

Using Icarus Verilog, compile the RTL design and testbench:

```bash
iverilog -o piso_sim rtl/piso_shift_register.v tb/piso_shift_register_tb.v
```

Run the simulation:

```bash
vvp piso_sim
```

To inspect the waveform, if the testbench generates `piso_shift_register.vcd`:

```bash
gtkwave piso_shift_register.vcd
```

## Verification Checklist

- [ ] Verify synchronous reset operation.
- [ ] Verify parallel loading of all four bits.
- [ ] Verify right-shift operation.
- [ ] Check serial output bit by bit.
- [ ] Confirm that data shifts only on rising clock edges.
- [ ] Verify that parallel loading takes priority over shifting.
- [ ] Inspect the simulation waveform.

## Applications

- Serial communication systems
- Parallel-to-serial data conversion
- Data transmission interfaces
- Microprocessor communication
- Digital data processing systems

## Learning Outcome

After completing Day 27, I will understand how a PISO shift register loads parallel data and converts it into a serial bit stream using clock-controlled Verilog logic.

## Next Step — Day 28: SIPO Shift Register

Design a Serial-In Parallel-Out (SIPO) shift register and explore how serial input data can be shifted into a register and made available simultaneously through parallel outputs.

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
- [ ] Day 27 — PISO Shift Register

---

*Part of my 50 Days of RTL Design challenge — building digital design fundamentals through Verilog, simulation, and verification.*
