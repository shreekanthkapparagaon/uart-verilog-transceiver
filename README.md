# UART Serial Transceiver (Verilog)

![CI](https://github.com/shreekanthkapparagaon/uart-verilog-transceiver/actions/workflows/sim.yml/badge.svg)

![License](https://img.shields.io/badge/License-MIT-yellow.svg)
![HDL](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Viewer-GTKWave-purple)

---

## 🚀 Overview

A modular UART (Universal Asynchronous Receiver/Transmitter) implemented in Verilog with a self-checking verification environment, terminal-style simulation, and waveform validation.

---

## 🎬 Demo

![UART Demo](docs/images/demo.gif)

---

## ✨ Features

* 8N1 UART protocol (8 data bits, no parity, 1 stop bit)
* Configurable baud rate
* FSM-based TX and RX design
* Framing error detection
* Self-checking testbench (scoreboard)
* Terminal-style ASCII simulation
* Clean waveform validation testbench
* GitHub Actions CI integration

---

## 📁 Project Structure

```id="k1q2e9"
uart-transceiver/
├── rtl/
│   ├── uart_tx.v
│   ├── uart_rx.v
│   ├── uart_top.v
├── tb/
│   ├── tb_uart.v        # full verification TB
│   └── tb_waveform.v    # clean waveform TB
├── docs/
│   ├── overview.md
│   ├── architecture.md
│   ├── simulation.md
│   ├── waveform.md
│   ├── results.md
│   └── images/
│       └── waveform_uart_frame.png
├── .github/workflows/sim.yml
└── README.md
```

---

## ⚙️ Simulation

Using Icarus Verilog

### Run full verification

```id="x4v8l2"
iverilog -g2012 -o uart_sim rtl/*.v tb/tb_uart.v
vvp uart_sim
```

### Run waveform test

```id="d9x8kf"
iverilog -g2012 -o wave_sim rtl/*.v tb/tb_waveform.v
vvp wave_sim
gtkwave waveform.vcd
```

---

## 🧪 Example Output

```id="q7z2fa"
===== UART TERMINAL DEMO =====
HELLO UART
TEST SUCCESS

PASS=36 FAIL=0
STATUS = PASS
```

---

## 📡 UART Waveform

![UART Waveform](docs/images/waveform_uart_frame.png)

### Description

* Idle line is **HIGH**
* Start bit = **LOW**
* Data bits transmitted **LSB first**
* Stop bit = **HIGH**

### Example frames

* `0x55` → `10101010` (alternating pattern)
* `0xAA` → `01010101` (inverse pattern)

### RX behavior

* `rx_dv` pulses when data is valid
* `rx_byte` matches transmitted value
* `error = 0` → no framing error

---

## ⚡ Baud Rate Formula

```id="t4zq2n"
CLKS_PER_BIT = Fclk / Baud
```

Example:

* 50 MHz clock
* 115200 baud → `≈ 434`

---

## 🏗️ Design

### Modules

* **uart_tx.v** → Transmitter FSM
* **uart_rx.v** → Receiver with sampling + error detection
* **uart_top.v** → Integration layer

---

## 🧪 Verification

* Deterministic waveform testbench
* Randomized testing
* Self-checking scoreboard
* Terminal-style ASCII output

---

## 📚 Documentation

* [Overview](docs/overview.md)
* [Architecture](docs/architecture.md)
* [Simulation](docs/simulation.md)
* [Waveform](docs/waveform.md)
* [Results](docs/results.md)

---

## 🎯 Resume Summary

* Designed UART TX/RX in Verilog using FSM architecture
* Implemented configurable baud rate and framing error detection
* Developed self-checking and waveform-focused verification environment
* Demonstrated UART communication via terminal-style simulation

---

## 🔮 Future Work

* Parity support (even/odd)
* FIFO buffering
* Interrupt-driven UART
* AXI/APB integration
* FPGA deployment

---

## 📜 License

MIT License
