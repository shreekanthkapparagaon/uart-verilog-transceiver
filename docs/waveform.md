# Waveform Analysis

## Signals to Observe

- tx (serial output)
- rx_byte (received data)
- rx_dv (data valid)
- clk

## UART Frame

| Start | Data | Stop |
|-------|------|------|
|   0   | 8bit |  1   |

## What to Verify

- Start bit = 0
- Data bits correct (LSB first)
- Stop bit = 1
- Timing matches baud rate