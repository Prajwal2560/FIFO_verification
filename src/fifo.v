module fifo #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 100
)(
    input  wire clk,
    input  wire rst,
    input  wire wr_en,
    input  wire rd_en,
    input  wire [DATA_WIDTH-1:0] data_in,
    output reg  [DATA_WIDTH-1:0] data_out,
    output wire full,
    output wire empty
);

reg [DATA_WIDTH-1:0] mem [0:FIFO_DEPTH-1];
reg [$clog2(FIFO_DEPTH):0] wr_ptr;
reg [$clog2(FIFO_DEPTH):0] rd_ptr;
reg [$clog2(FIFO_DEPTH):0] count;

assign full  = (count == FIFO_DEPTH);
assign empty = (count == 0);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        wr_ptr  <= 0;
        rd_ptr  <= 0;
        count   <= 0;
        data_out <= 0;
    end else begin
        if (wr_en && !full) begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end

        if (rd_en && !empty) begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1;
        end

        if (wr_en && !full && !(rd_en && !empty))
            count <= count + 1;
        else if (rd_en && !empty && !(wr_en && !full))
            count <= count - 1;
    end
end

endmodule
