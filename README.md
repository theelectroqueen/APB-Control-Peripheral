# APB-Based Control Peripheral Design and Verification

## Overview

This project implements a custom APB-based Control Peripheral in Verilog. The peripheral contains memory-mapped registers that can be accessed through the AMBA APB protocol. Functional verification was performed using ModelSim.

## Features

* APB Read and Write Transactions
* Address Decoding Logic
* Memory-Mapped Register Architecture
* Read-Only Version Register
* Status Register Update Logic
* Simulation-Based Verification

## Register Map

| Address | Register    | Access     |
| ------- | ----------- | ---------- |
| 0x00    | CONTROL_REG | Read/Write |
| 0x04    | STATUS_REG  | Read/Write |
| 0x08    | DATA_REG    | Read/Write |
| 0x0C    | VERSION_REG | Read Only  |

## Design Flow

1. APB Master initiates transaction.
2. Address decoder selects target register.
3. Write transactions update register contents.
4. Read transactions return register data through PRDATA.
5. Version register remains read-only.

## Verification

The design was verified using a custom Verilog testbench in ModelSim.

Verified Scenarios:

* Reset Operation
* CONTROL_REG Write and Read
* STATUS_REG Update
* DATA_REG Write and Read
* VERSION_REG Read
* APB Protocol Timing

## Tools Used

* Verilog HDL
* ModelSim Intel FPGA Edition
* Git
* GitHub

## Results

Successful simulation demonstrated correct APB protocol operation and register functionality.

## Author

Snigdha Roy Chowdhury
