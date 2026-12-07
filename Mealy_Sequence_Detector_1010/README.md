# 1010 Overlapping Sequence Detector using Mealy FSM

## 1. Project Overview

This project implements a **1010 Overlapping Sequence Detector** using a Mealy Finite State Machine (FSM) with Verilog HDL.

The main objective is to detect the binary pattern `1010` from a continuous serial input stream.

The detector generates a HIGH output (`y = 1`) whenever the required sequence is detected. It also supports overlapping detection, meaning that consecutive occurrences of the pattern can share common bits.

The design was developed using Verilog HDL and functionally verified through behavioral simulation in Xilinx Vivado 2025.2.

## 2. Project Objectives

- To understand the design and implementation of Finite State Machines.
- To implement a Mealy FSM using Verilog HDL.
- To detect the serial input sequence `1010`.
- To implement overlapping sequence detection.
- To understand state encoding and state transition logic.
- To develop a testbench for functional verification.
- To analyze the output using simulation waveforms.

## 3. Design Specifications

| Parameter | Description |
|---|---|
| Project Name | 1010 Sequence Detector |
| FSM Type | Mealy Machine |
| Detection Pattern | 1010 |
| Detection Mode | Overlapping |
| Number of States | 4 |
| Clock | Positive-edge triggered |
| Reset | Synchronous, Active HIGH |
| HDL | Verilog |
| Simulation Tool | Xilinx Vivado 2025.2 |

## 4. Input and Output Ports

### Inputs

| Signal | Description |
|---|---|
| `clk` | Clock input used for state transitions |
| `rst` | Active-HIGH synchronous reset |
| `x` | Serial binary input |

### Output

| Signal | Description |
|---|---|
| `y` | Becomes HIGH when the sequence 1010 is detected |

## 5. FSM State Description

The design uses four states to track the progress of the sequence detection.

| State | Binary Encoding | Description |
|---|---|---|
| S0 | 00 | No bits matched |
| S1 | 01 | First bit `1` detected |
| S2 | 10 | First two bits `10` detected |
| S3 | 11 | First three bits `101` detected |

### State Transition Explanation

- **S0:** If input is `1`, move to S1. If input is `0`, remain in S0.
- **S1:** If input is `0`, move to S2. If input is `1`, remain in S1.
- **S2:** If input is `1`, move to S3. If input is `0`, return to S0.
- **S3:** If input is `0`, the complete sequence `1010` is detected. Generate output HIGH and move to S2 to support overlapping detection. If input is `1`, move to S1.

## 6. State Transition Table

| Present State | Input (x) | Next State | Output (y) |
|---|---:|---|---:|
| S0 | 0 | S0 | 0 |
| S0 | 1 | S1 | 0 |
| S1 | 0 | S2 | 0 |
| S1 | 1 | S1 | 0 |
| S2 | 0 | S0 | 0 |
| S2 | 1 | S3 | 0 |
| S3 | 0 | S2 | 1 |
| S3 | 1 | S1 | 0 |

## 7. Working Principle

The sequence detector operates by comparing the incoming serial input bits with the required pattern `1010`.

The operation follows these steps:

1. Initially, the FSM enters state S0 after reset.
2. When input `1` is received, the FSM moves to S1.
3. When the next input `0` is received, it moves to S2.
4. When input `1` is received, it moves to S3.
5. When the next input `0` is received, the complete sequence `1010` is detected.
6. The output `y` becomes HIGH for the detection cycle.
7. The FSM moves to S2 instead of S0 to support overlapping detection.

## 8. Overlapping Sequence Detection

One of the important features of this project is overlapping sequence detection.

Consider the input stream:

`101010`

The pattern `1010` is detected twice:

- First occurrence: Bits 1 to 4 → `1010`
- Second occurrence: Bits 3 to 6 → `1010`

The two detected sequences share the middle bits `10`.

After detecting the first occurrence, the FSM moves from S3 to S2. This preserves the matching suffix `10`, which can be used as the beginning of the next sequence.

Therefore, the detector can identify consecutive overlapping occurrences without restarting from the initial state.

## 9. Verilog RTL Implementation

The design is implemented using two main procedural blocks.

### A. Sequential Logic

The sequential block updates the present state at every positive edge of the clock.

- If reset is HIGH, the FSM returns to S0.
- Otherwise, the next state is assigned to the present state.

### B. Combinational Logic

The combinational block determines the next state and output based on the present state and current input.

A `case` statement is used to implement the state transition conditions.

The output is generated according to the Mealy FSM architecture.

## 10. Testbench Development

A separate Verilog testbench is developed to verify the functionality of the sequence detector.

The testbench performs the following operations:

- Generates the clock signal.
- Applies the reset condition.
- Provides serial input sequences.
- Monitors the present state and next state.
- Observes the sequence detection output.

Different input patterns are applied to verify the detector's operation.

## 11. Expected Simulation Results

**Test Input:**

`101010`

**Expected Output:**

`000101`

| Input Bit | 1 | 0 | 1 | 0 | 1 | 0 |
|---|---|---|---|---|---|---|
| Output | 0 | 0 | 0 | 1 | 0 | 1 |

The output becomes HIGH when the complete pattern `1010` is detected.

## 12. Simulation and Verification

The design was compiled, elaborated, and simulated using Xilinx Vivado 2025.2.

The following signals were observed during behavioral simulation:

- Clock (`clk`)
- Reset (`rst`)
- Serial Input (`x`)
- Present State (`ps`)
- Next State (`ns`)
- Detection Output (`y`)

The simulation waveform is used to verify the state transitions and the expected sequence detection behavior.

## 13. Key Concepts Learned

- Finite State Machine (FSM) Design
- Mealy Machine Architecture
- State Encoding and State Transitions
- Sequential and Combinational Logic
- Overlapping Sequence Detection
- RTL Design using Verilog HDL
- Testbench Development and Functional Verification
- Behavioral Simulation using Vivado

## 14. Tools and Technologies

- Verilog HDL
- Xilinx Vivado 2025.2
- Behavioral Simulation
- RTL Design

## 15. Applications

Sequence detectors are useful in digital systems where specific bit patterns must be recognized.

Some application areas include:

- Serial communication systems
- Digital data pattern recognition
- Control and monitoring circuits
- Protocol detection
- Digital communication interfaces

## 16. Conclusion

This project demonstrates the practical implementation of a Mealy FSM-based overlapping sequence detector using Verilog HDL.

Through this project, the concepts of state transitions, output generation, sequential logic, combinational logic, and overlapping pattern detection were implemented and verified through simulation.

It provided practical experience in RTL coding, FSM design, testbench development, and behavioral verification using Xilinx Vivado.
