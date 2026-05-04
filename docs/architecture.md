# Architecture

## Top-Level Design

uart_top
 ├── uart_tx
 ├── uart_rx
 └── (optional) uart_fifo

## UART TX

- FSM-based design
- States:
  - IDLE
  - START
  - DATA
  - STOP

## UART RX

- Mid-bit sampling
- Start bit detection
- Data reconstruction
- Stop bit validation
- Framing error detection

## Data Flow

[Parallel Input] → TX → Serial → RX → [Parallel Output]