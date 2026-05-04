module uart_tx (
    input        i_clk,
    input        i_tx_dv,
    input  [7:0] i_tx_byte,
    input [15:0] i_clks_per_bit,
    output reg   o_tx_serial = 1,
    output reg   o_tx_done = 0
);

localparam IDLE=0, START=1, DATA=2, STOP=3, CLEAN=4;

reg [2:0] state = IDLE;
reg [7:0] data;
reg [2:0] bit_index;
reg [15:0] clk_count;

always @(posedge i_clk) begin
    case(state)

    IDLE: begin
        o_tx_serial <= 1;
        o_tx_done   <= 0;
        clk_count   <= 0;
        bit_index   <= 0;

        if(i_tx_dv) begin
            data <= i_tx_byte;
            state <= START;
        end
    end

    START: begin
        o_tx_serial <= 0;
        if(clk_count < i_clks_per_bit-1)
            clk_count <= clk_count + 1;
        else begin
            clk_count <= 0;
            state <= DATA;
        end
    end

    DATA: begin
        o_tx_serial <= data[bit_index];
        if(clk_count < i_clks_per_bit-1)
            clk_count <= clk_count + 1;
        else begin
            clk_count <= 0;
            if(bit_index < 7)
                bit_index <= bit_index + 1;
            else begin
                bit_index <= 0;
                state <= STOP;
            end
        end
    end

    STOP: begin
        o_tx_serial <= 1;
        if(clk_count < i_clks_per_bit-1)
            clk_count <= clk_count + 1;
        else begin
            o_tx_done <= 1;
            clk_count <= 0;
            state <= CLEAN;
        end
    end

    CLEAN: begin
        o_tx_done <= 0;
        state <= IDLE;
    end

    endcase
end

endmodule