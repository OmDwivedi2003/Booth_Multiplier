# Booth Multiplier (Verilog Implementation)

## Overview

This project implements a **Booth Multiplier using Verilog HDL**.
Booth’s algorithm is an efficient technique for performing **signed binary multiplication** by reducing the number of addition and subtraction operations.

The design is implemented using a **Datapath and Controller based architecture**, which is commonly used in digital system design.

---

## Features

* Signed multiplication using **Booth Algorithm**
* Modular design with separate:

  * Datapath
  * Controller (FSM)
  * Top module
* Fully synthesizable **Verilog code**
* Testbench included for functional verification

---

## Architecture

The multiplier is implemented using two main blocks:

### 1. Datapath

The datapath performs the arithmetic operations required for multiplication.

Components used:

* Accumulator register (A)
* Multiplier register (Q)
* Multiplicand register (M)
* Q-1 register
* Adder/Subtractor
* Arithmetic Right Shift Logic

### 2. Controller

The controller generates control signals based on Booth’s algorithm.

Control signals:

* **Add** – Adds multiplicand to accumulator
* **Sub** – Subtracts multiplicand
* **Shift** – Performs arithmetic right shift
* **Load** – Loads initial values

---

## Booth Algorithm

The algorithm checks two bits: **Q₀ and Q₋₁**

| Q₀ Q₋₁ | Operation             |
| ------ | --------------------- |
| 00     | No operation          |
| 01     | Add multiplicand      |
| 10     | Subtract multiplicand |
| 11     | No operation          |

After the operation, an **arithmetic right shift** is performed.

---

## Project Structure

```
Booth-Multiplier/
│
├── booth_datapath.v
├── booth_controller.v
├── booth_multiplier_top.v
├── booth_tb.v
└── README.md
```

---

## Simulation

The design can be simulated using tools such as:

* ModelSim
* Vivado
* Icarus Verilog

### Running Simulation

1. Compile all Verilog files
2. Run the testbench
3. Observe waveform to verify multiplication results

Example test cases:

```
3 × 2  = 6
-3 × 2 = -6
-2 × -3 = 6
```

---

## Applications

Booth multipliers are widely used in:

* Digital Signal Processing (DSP)
* ALU design in processors
* High-speed arithmetic units
* VLSI arithmetic circuits

---

## Author

Om Dwivedi
M.Tech VLSI Design
NIT Kurukshetra
