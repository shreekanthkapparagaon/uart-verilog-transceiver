# Simulation Guide

## Tools
- Icarus Verilog
- GTKWave

## Run Simulation

```bash
iverilog -g2012 -o uart_sim rtl/*.v tb/tb_uart.v
vvp uart_sim
```
## Waveform

```bash
gtkwave dump.vcd
```
## Expected Output
### Terminal Demo

    HELLO UART
    TEST SUCCESS

### Debug Mode

    0x55 -> 0x55
    0xaa -> 0xaa

    PASS=XX FAIL=0


---
