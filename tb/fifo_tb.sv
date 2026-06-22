module fifo_tb;

parameter DATA_WIDTH = 25;
parameter FIFO_DEPTH = 100;

logic clk;
logic rst;
logic wr_en;
logic rd_en;
logic [DATA_WIDTH-1:0] data_in;
logic [DATA_WIDTH-1:0] data_out;
logic full;
logic empty;

integer pass_count;
integer fail_count;

fifo #(
    .DATA_WIDTH(DATA_WIDTH),
    .FIFO_DEPTH(FIFO_DEPTH)
) dut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

task write_data(input [DATA_WIDTH-1:0] value);
    @(posedge clk);
    wr_en = 1;
    data_in = value;
    $display("WRITE : %0d", value);
    @(posedge clk);
    wr_en = 0;
endtask

task read_and_check(input [DATA_WIDTH-1:0] expected);
    @(posedge clk);
    rd_en = 1;
    @(posedge clk);
    rd_en = 0;
    if (data_out === expected) begin
        $display("PASS : Expected=%0d Received=%0d", expected, data_out);
        pass_count = pass_count + 1;
    end else begin
        $display("FAIL : Expected=%0d Received=%0d", expected, data_out);
        fail_count = fail_count + 1;
    end
endtask

initial begin
    clk = 0;
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;
    pass_count = 0;
    fail_count = 0;

    #20;
    rst = 0;

    $display("");
    $display("=== FIFO Verification Started ===");
    $display("");

    $display("--- Test 1: Basic Write and Read ---");
    write_data(10);
    write_data(20);
    write_data(30);
    write_data(40);
    write_data(50);

    read_and_check(10);
    read_and_check(20);
    read_and_check(30);
    read_and_check(40);
    read_and_check(50);

    $display("");
    $display("--- Test 2: Full and Empty Flags ---");
    rst = 1;
    #20;
    rst = 0;

    for (int i = 1; i <= 100; i++)
        write_data(i);

    @(posedge clk);
    if (full === 1'b1) begin
        $display("PASS : Full flag asserted correctly");
        pass_count = pass_count + 1;
    end else begin
        $display("FAIL : Full flag should be 1");
        fail_count = fail_count + 1;
    end

    read_and_check(1);
    read_and_check(2);

    @(posedge clk);
    if (full === 1'b0) begin
        $display("PASS : Full flag de-asserted correctly");
        pass_count = pass_count + 1;
    end else begin
        $display("FAIL : Full flag should be 0");
        fail_count = fail_count + 1;
    end

    $display("");
    $display("--- Test 3: Read until Empty ---");
    for (int i = 3; i <= 100; i++)
        read_and_check(i);

    @(posedge clk);
    if (empty === 1'b1) begin
        $display("PASS : Empty flag asserted correctly");
        pass_count = pass_count + 1;
    end else begin
        $display("FAIL : Empty flag should be 1");
        fail_count = fail_count + 1;
    end

    #20;

    $display("");
    $display("=== Verification Completed ===");
    $display("PASSED: %0d / %0d", pass_count, pass_count + fail_count);
    $display("");

    $finish;
end



endmodule
