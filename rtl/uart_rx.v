module uart_rx (
    input        i_clk,
    input        i_rx_serial,
    input [15:0] i_clks_per_bit,
    output reg   o_rx_dv = 0,
    output reg [7:0] o_rx_byte = 0,
    output reg   o_framing_error = 0
);

localparam IDLE=0, START=1, DATA=2, STOP=3, CLEAN=4;

reg [2:0] state = IDLE;
reg [15:0] clk_count;
reg [2:0] bit_index;
reg [7:0] data;

always @(posedge i_clk) begin
    case(state)

    IDLE: begin
        o_rx_dv <= 0;
        o_framing_error <= 0;
        clk_count <= 0;
        bit_index <= 0;

        if(i_rx_serial == 0)
            state <= START;
    end

    START: begin
        if(clk_count == (i_clks_per_bit-1)/2) begin
            if(i_rx_serial == 0) begin
                clk_count <= 0;
                state <= DATA;
            end else
                state <= IDLE;
        end else
            clk_count <= clk_count + 1;
    end

    DATA: begin
        if(clk_count < i_clks_per_bit-1)
            clk_count <= clk_count + 1;
        else begin
            clk_count <= 0;
            data[bit_index] <= i_rx_serial;

            if(bit_index < 7)
                bit_index <= bit_index + 1;
            else begin
                bit_index <= 0;
                state <= STOP;
            end
        end
    end

    STOP: begin
        if(clk_count < i_clks_per_bit-1)
            clk_count <= clk_count + 1;
        else begin
            clk_count <= 0;

            if(i_rx_serial == 1) begin
                o_rx_byte <= data;
                o_rx_dv   <= 1;
            end else begin
                o_framing_error <= 1;
            end

            state <= CLEAN;
        end
    end

    CLEAN: begin
        state <= IDLE;
        o_rx_dv <= 0;
    end

    endcase
end

endmodule