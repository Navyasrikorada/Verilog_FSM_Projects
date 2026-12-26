
# Vending Machine Controller using Verilog HDL

## 1. Project Overview

This project implements a Vending Machine Controller using Verilog HDL based on a Mealy Finite State Machine (FSM).

The vending machine is designed to dispense a product when the total deposited amount reaches ₹15.

The system accepts ₹5 and ₹10 coins through a 2-bit input and controls product dispensing and change return based on the amount deposited.

It also supports a cancellation operation, allowing the user to receive a refund of the deposited amount.

The design demonstrates the practical application of FSM concepts in digital system design.

---

## 2. Project Objectives

- To design a vending machine controller using Verilog HDL.
- To understand the working of a Mealy FSM.
- To implement state transitions based on coin inputs.
- To generate product dispensing and change outputs.
- To understand sequential and combinational logic.
- To verify the design using a Verilog testbench.

---

## 3. Design Specifications

| Parameter | Description |
|---|---|
| Design Type | Mealy Finite State Machine |
| Product Price | ₹15 |
| Coin Input Width | 2 bits |
| Clock | Positive Edge Triggered |
| Reset | Active High, Asynchronous |
| State Register | 2 bits |
| Dispense Output | 1 bit |
| Change Output | 4 bits |
| HDL | Verilog |

---

## 4. Input and Output Description

### Inputs

| Signal | Width | Description |
|---|---|---|
| clk | 1 bit | Clock signal |
| rst | 1 bit | Reset signal |
| coin | 2 bits | Coin input |

### Outputs

| Signal | Width | Description |
|---|---|---|
| dispense | 1 bit | Indicates product dispensing |
| change | 4 bits | Indicates the returned amount |

### Coin Encoding

| Coin Input | Meaning |
|---|---|
| 00 | No Coin / Cancel |
| 01 | ₹5 |
| 10 | ₹10 |
| 11 | Invalid Input |

The change output represents the returned amount in binary.

Examples:

- 0000 = ₹0
- 0101 = ₹5
- 1010 = ₹10

---

## 5. FSM State Description

The vending machine uses three states to track the deposited amount.

| State | State Encoding | Amount |
|---|---|---|
| S0 | 00 | ₹0 |
| S1 | 01 | ₹5 |
| S2 | 10 | ₹10 |

### State S0 – Initial State

- Represents an initial deposited amount of ₹0.
- The machine waits for a coin.
- Inserting ₹5 moves the machine to S1.
- Inserting ₹10 moves the machine to S2.

### State S1 – ₹5 Deposited

- Represents a deposited amount of ₹5.
- Inserting another ₹5 moves the machine to S2.
- Inserting ₹10 completes the ₹15 payment.
- The machine dispenses the product.
- If the user cancels, ₹5 is returned.

### State S2 – ₹10 Deposited

- Represents a deposited amount of ₹10.
- Inserting ₹5 completes the ₹15 payment.
- The machine dispenses the product.
- Inserting ₹10 results in ₹20.
- The machine dispenses the product and returns ₹5 as change.
- If the user cancels, ₹10 is returned.

---

## 6. FSM State Transition Table

| Present State | Coin Input | Next State | Dispense | Change |
|---|---|---|---|---|
| S0 | 00 | S0 | 0 | ₹0 |
| S0 | 01 | S1 | 0 | ₹0 |
| S0 | 10 | S2 | 0 | ₹0 |
| S1 | 00 | S0 | 0 | ₹5 |
| S1 | 01 | S2 | 0 | ₹0 |
| S1 | 10 | S0 | 1 | ₹0 |
| S2 | 00 | S0 | 0 | ₹10 |
| S2 | 01 | S0 | 1 | ₹0 |
| S2 | 10 | S0 | 1 | ₹5 |

---

## 7. Working Principle

The vending machine operates according to the deposited amount and the current FSM state.

### Case 1: ₹5 + ₹5 + ₹5

1. Initially, the machine is in S0.
2. The first ₹5 moves the machine to S1.
3. The second ₹5 moves the machine to S2.
4. The third ₹5 completes the payment of ₹15.
5. The product is dispensed.

Expected Output:
- Dispense = 1
- Change = ₹0

### Case 2: ₹5 + ₹10

1. The first ₹5 moves the machine to S1.
2. The next ₹10 completes the payment of ₹15.
3. The machine dispenses the product.

Expected Output:
- Dispense = 1
- Change = ₹0

### Case 3: ₹10 + ₹10

1. The first ₹10 moves the machine to S2.
2. The second ₹10 makes the total ₹20.
3. The product is dispensed.
4. The extra ₹5 is returned.

Expected Output:
- Dispense = 1
- Change = ₹5

### Case 4: ₹5 + Cancel

1. The machine receives ₹5.
2. It moves to S1.
3. The user selects cancel.
4. The machine returns ₹5.

Expected Output:
- Dispense = 0
- Change = ₹5

### Case 5: ₹10 + Cancel

1. The machine receives ₹10.
2. It moves to S2.
3. The user selects cancel.
4. The machine returns ₹10.

Expected Output:
- Dispense = 0
- Change = ₹10

---

## 8. Verilog Implementation

The design is divided into two main sections:

### A. Sequential Logic

- Implemented using an always block triggered by the positive edge of the clock or positive edge of reset.
- Stores the present state.
- Uses non-blocking assignment (<=) to update the state.
- Reset initializes the FSM to S0.

### B. Combinational Logic

- Implemented using an always @(*) block.
- Determines the next state based on the present state and coin input.
- Generates dispense and change outputs.
- Uses case statements for state and input selection.
- Uses blocking assignments (=).

---

## 9. Mealy FSM Architecture

This project uses a Mealy Finite State Machine.

In a Mealy machine, the outputs depend on both:

- Present State
- Current Input

The dispense and change outputs are generated based on the current state and the incoming coin value.

This allows the machine to respond to coin inputs without requiring separate output states.

---

## 10. Simulation and Verification

The design is verified using a Verilog testbench.

The testbench generates:
- Clock signal
- Reset signal
- Different coin inputs

The following scenarios are tested:

| Test Case | Input Sequence | Expected Result |
|---|---|---|
| 1 | ₹5 + ₹5 + ₹5 | Dispense |
| 2 | ₹5 + ₹10 | Dispense |
| 3 | ₹10 + ₹10 | Dispense + ₹5 Change |
| 4 | ₹5 + Cancel | ₹5 Refund |
| 5 | ₹10 + Cancel | ₹10 Refund |

Simulation tools:
- Icarus Verilog
- GTKWave

A waveform can be used to observe the clock, reset, coin, dispense and change signals.

---

## 11. Key Concepts Learned

### Finite State Machine (FSM)
Used to represent the different deposited amounts through states S0, S1 and S2.

### Mealy Machine
Used to generate outputs based on the present state and current input.

### State Transition Logic
Used to determine the next state depending on the coin inserted.

### Sequential Logic
Used to store the present state using clock-triggered registers.

### Combinational Logic
Used to calculate the next state and generate outputs.

### Non-Blocking Assignment
Used in sequential logic to update state registers correctly at the clock edge.

### Testbench Development
Used to verify different input combinations and expected outputs.

---

## 12. Applications

- Automated vending machines
- Ticket dispensing systems
- Automated payment systems
- Digital transaction controllers
- Embedded control systems

---

## 13. Project Structure

```text
Vending_Machine_Controller/
│
├── vending_machine.v
├── vending_machine_tb.v
├── waveform/
│   └── vending_machine_waveform.png
│
└── README.md
```

---

## 14. Conclusion

Successfully designed and simulated a Vending Machine Controller using Verilog HDL and a Mealy Finite State Machine.

The project demonstrates state-based control, coin processing, product dispensing and change-return functionality.

It strengthened my understanding of FSM design, sequential logic, combinational logic and functional verification using Verilog HDL.

---

## 15. Tools and Technologies

- Verilog HDL
- Xilinx vivado 2026.2
- GitHub

## Author

ECE | VLSI Enthusiast
