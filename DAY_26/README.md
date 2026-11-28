# Day 26 — Ring Counter

## Overview
Day 26 focuses on the design and implementation of a **Ring Counter** using Verilog RTL.

A Ring Counter is a sequential circuit in which the output of the last flip-flop is connected back to the input of the first flip-flop. A logic HIGH bit circulates through the flip-flops with every active clock edge.

## Objectives
- Understand the working principle of a Ring Counter.
- Understand the role of flip-flops in sequential circuits.
- Learn circular shifting and feedback connections.
- Implement a 4-bit Ring Counter using Verilog.
- Verify the design using a testbench.
- Observe the output sequence through simulation.

## Theory

A Ring Counter consists of multiple flip-flops connected in a circular manner. The output of the last flip-flop is fed back to the input of the first flip-flop.

For a 4-bit Ring Counter, the initial state is `1000`.

The output sequence is:

```text
1000 → 0100 → 0010 → 0001 → 1000
