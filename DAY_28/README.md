# Day 28 — SIPO Shift Register (Serial-In Parallel-Out)

## Overview

Day 28 focuses on designing a **4-bit Serial-In Parallel-Out (SIPO) Shift Register** using Verilog HDL.

A SIPO shift register is a sequential logic circuit that accepts data serially, one bit at a time, and makes the accumulated data available simultaneously through parallel outputs.

It is commonly used for serial-to-parallel data conversion.

## Objective

- Understand the working principle of a SIPO shift register.
- Implement a 4-bit SIPO shift register using Verilog.
- Understand serial data input and parallel data output.
- Implement synchronous reset.
- Verify the design using a Verilog testbench.

## Specifications

| Signal | Width | Description |
| ------ | ----- | ----------- |
| `clk` | 1 bit | Clock input |
| `rst` | 1 bit | Active-high synchronous reset |
| `serial_in` | 1 bit | Serial data input |
| `parallel_out` | 4 bits | Parallel data output |

The shift register responds to the **rising edge** of the clock. When `rst` is HIGH at a rising edge, the register is cleared to `0000`.

On every rising clock edge, the incoming serial bit is shifted into the register.

## Working Principle

1. **Reset:** Clears all four register bits to `0000`.
2. **Serial Input:** Accepts one bit of data at a time.
3. **Shifting:** Existing bits shift one position towards the MSB.
4. **Parallel Output:** The complete 4-bit register contents are available simultaneously.

## RTL Design Concept

A clocked `always` block with non-blocking assignments (`<=`) is used to model the sequential behavior.

```verilog
always @(posedge clk) begin
    if (rst)
        shift_reg <= 4'b0000;
    else
        shift_reg <= {shift_reg[2:0], serial_in};
end

assign parallel_out = shift_reg;
```

This snippet illustrates serial data shifting and parallel output. The complete module should declare its input and output ports.

## Example

Suppose the serial input sequence is:

`1 → 0 → 1 → 1`

The register contents after each rising clock edge are:

| Clock Cycle | Serial Input | Register Output |
| ----------- | ------------ | --------------- |
| 1 | 1 | 0001 |
| 2 | 0 | 0010 |
| 3 | 1 | 0101 |
| 4 | 1 | 1011 |

After four clock cycles, the parallel output becomes `1011`.

## Project Structure

```text
Day-28-SIPO-Shift-Register/
├── README.md
├── rtl/
│   └── sipo_shift_register.v
└── tb/
    └── sipo_shift_register_tb.v
```

## Concepts Covered

- Sequential logic design
- Serial-to-parallel data conversion
- Shift register architecture
- Clock-controlled data movement
- Synchronous reset
- Non-blocking assignments (`<=`)
- Testbench development and waveform analysis

## Simulation

Using Icarus Verilog, compile the RTL design and testbench:

```
