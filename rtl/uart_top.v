module uart_top (
    input        i_clk,
    input        i_tx_dv,
    input  [7:0] i_tx_byte,
    input [15:0] i_clks_per_bit,

    output       o_tx,
    output       o_tx_done,

    output       o_rx_dv,
    output [7:0] o_rx_byte,
    output       o_framing_error
);

wire tx_line;

// TX
uart_tx TX (
    .i_clk(i_clk),
    .i_tx_dv(i_tx_dv),
    .i_tx_byte(i_tx_byte),
    .i_clks_per_bit(i_clks_per_bit),
    .o_tx_serial(tx_line),
    .o_tx_done(o_tx_done)
);

// RX
uart_rx RX (
    .i_clk(i_clk),
    .i_rx_serial(tx_line),
    .i_clks_per_bit(i_clks_per_bit),
    .o_rx_dv(o_rx_dv),
    .o_rx_byte(o_rx_byte),
    .o_framing_error(o_framing_error)
);

assign o_tx = tx_line;

endmodule