`timescale 1ns/1ps

module tb_uart;

// ==========================================================
// CLOCK
// ==========================================================
reg clk = 0;
always #5 clk = ~clk;

// ==========================================================
// CONFIG
// ==========================================================
reg [15:0] baud;
reg terminal_mode = 1;  // 1 = terminal demo, 0 = debug

// ==========================================================
// DUT SIGNALS
// ==========================================================
reg tx_dv;
reg [7:0] tx_byte;

wire tx;
wire tx_done;
wire rx_dv;
wire [7:0] rx_byte;
wire error;

// ==========================================================
// DUT
// ==========================================================
uart_top DUT (
    .i_clk(clk),
    .i_tx_dv(tx_dv),
    .i_tx_byte(tx_byte),
    .i_clks_per_bit(baud),
    .o_tx(tx),
    .o_tx_done(tx_done),
    .o_rx_dv(rx_dv),
    .o_rx_byte(rx_byte),
    .o_framing_error(error)
);

// ==========================================================
// SCOREBOARD
// ==========================================================
reg [7:0] queue [0:255];
integer wr=0, rd=0;
integer pass=0, fail=0;

// ==========================================================
// DUMP
// ==========================================================
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_uart);
end

// ==========================================================
// SEND BYTE
// ==========================================================
task send(input [7:0] data);
begin
    @(posedge clk);
    tx_byte <= data;
    tx_dv   <= 1;

    queue[wr] = data;
    wr++;

    @(posedge clk);
    tx_dv <= 0;

    wait(tx_done);
end
endtask

// ==========================================================
// SEND STRING (ASCII)
// ==========================================================
task send_str(input [8*32-1:0] str);
    integer i;
    reg [7:0] ch;
begin
    for (i = 0; i < 32; i = i + 1) begin
        ch = str[8*(31-i) +: 8];
        if (ch != 0)
            send(ch);
    end
end
endtask

// ==========================================================
// MONITOR
// ==========================================================
always @(posedge clk) begin
    if (rx_dv) begin

        // ---------------- TERMINAL MODE ----------------
        if (terminal_mode) begin
            if (rx_byte >= 32 && rx_byte <= 126)
                $write("%c", rx_byte);
            else if (rx_byte == 8'h0A)
                $write("\n");
        end

        // ---------------- DEBUG MODE ----------------
        else begin
            $display("0x%0h -> 0x%0h",
                     queue[rd], rx_byte);
        end

        // scoreboard (always active)
        if (rx_byte == queue[rd])
            pass++;
        else
            fail++;

        rd++;
    end

    if (error)
        $display("Framing error detected @ %0t", $time);
end

// ==========================================================
// TEST SEQUENCE
// ==========================================================
initial begin
    baud = 20;

    tx_dv = 0;
    tx_byte = 0;

    #100;

    // ======================================================
    // TERMINAL DEMO
    // ======================================================
    $display("\n===== UART TERMINAL DEMO =====");

    terminal_mode = 1;

    send_str("HELLO UART\n");
    send_str("TEST SUCCESS\n");

    #1000;

    // ======================================================
    // DEBUG TEST
    // ======================================================
    terminal_mode = 0;

    $display("\n===== RANDOM DATA TEST =====");

    repeat (10)
        send($urandom_range(0,255));

    #5000;

    // ======================================================
    // RESULTS
    // ======================================================
    $display("\n========== RESULTS ==========");
    $display("PASS=%0d FAIL=%0d", pass, fail);

    if (fail == 0)
        $display("STATUS = PASS :)");
    else
        $display("STATUS = FAIL :(");

    $finish;
end

endmodule