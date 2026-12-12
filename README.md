# vending_machine_rtl
# Vending Machine Controller (FSM) in Verilog
A synchronous Finite State Machine (FSM) design for a ₹15 Vending Machine Controller with transaction cancellation and exact coin refund, implemented in Verilog HDL and verified using Icarus Verilog on EDA Playground.

## Overview
This project models a digital vending machine controller that accepts ₹5 and ₹10 coins, dispenses an item once the total reaches ₹15, returns ₹5 change if ₹20 is inserted, and refunds the exact deposited amount if the user cancels the transaction mid-way.

## Pin Description

| **Signal** | **Direction** | **Width** | **Description** |
|---|---|---|---|
| `clk` | Input | 1-bit | System clock (positive-edge triggered) |
| `rst` | Input | 1-bit | Active-high synchronous reset |
| `coin` | Input | 2-bit | Coin input (`00`: No coin, `01`: ₹5, `10`: ₹10) |
| `cancel` | Input | 1-bit | Transaction cancel trigger (`1`: Cancel & refund) |
| `dispense` | Output | 1-bit | Goes high (`1`) for one clock cycle when item is dispensed |
| `change` | Output | 1-bit | Goes high (`1`) when ₹5 change is returned |
| `refund` | Output | 2-bit | Exact refund amount (`00`: None, `01`: ₹5, `10`: ₹10) |

## FSM Architecture
The design uses a **2-always-block Mealy FSM** structure (separate sequential state register and combinational next-state/output logic) with three states:

*   **`s0` (`2'b00`)**: Idle / ₹0 balance
*   **`s5` (`2'b01`)**: ₹5 balance accumulated
*   **`s10` (`2'b10`)**: ₹10 balance accumulated

### State Transition Summary
*   **In `s0`**: ₹5 moves to `s5`; ₹10 moves to `s10`.
*   **In `s5`**: `cancel = 1` outputs `refund = 2'b01` (₹5) and resets to `s0`; ₹5 moves to `s10`; ₹10 asserts `dispense = 1` and returns to `s0`.
*   **In `s10`**: `cancel = 1` outputs `refund = 2'b10` (₹10) and resets to `s0`; ₹5 asserts `dispense = 1` and returns to `s0`; ₹10 asserts both `dispense = 1` and `change = 1` and returns to `s0`.

## Simulation & Verification
The design was verified using a testbench (`tb_vending_machine.v`) covering:
1.  **Exact payment (`₹5 + ₹10 = ₹15`):** Verified `dispense` pulses high while `change` and `refund` remain low.
2.  **Overpayment (`₹10 + ₹10 = ₹20`):** Verified both `dispense` and `change` pulse high simultaneously.
3.  **Cancel & Refund:** Verified `refund` outputs `2'b01` from `s5` and `2'b10` from `s10`, immediately returning the FSM to `s0`.

### Simulation Waveform
![Simulation Waveform](<img width="1356" height="404" alt="Screenshot 2026-12-12 225717" src="https://github.com/user-attachments/assets/d697810c-6f43-4705-b631-70e4545e3d73" />
)

## Files in Repository
*   `vending_machine.v` – Synthesizable RTL design module
*   `tb_vending_machine.v` – Testbench for functional simulation
*   `waveform.png` – EPWave simulation output screenshot
