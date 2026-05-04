# UART Serial Transceiver – Overview

## Description
This project implements a UART (Universal Asynchronous Receiver/Transmitter) in Verilog with a self-checking verification environment.

## Features
- 8N1 UART protocol
- Runtime configurable baud rate
- Framing error detection
- Self-checking testbench
- Terminal-style ASCII simulation
- Randomized testing
- CI automation (GitHub Actions)

## Architecture

TX → Serial Line → RX

- Transmitter converts parallel data to serial
- Receiver reconstructs serial data into bytes
- Testbench simulates real UART communication

## Use Cases
- Embedded systems communication
- FPGA-based serial interfaces
- Debug/console interfaces