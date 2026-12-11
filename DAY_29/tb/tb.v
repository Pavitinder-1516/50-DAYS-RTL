
module pipo_register_tb;

    reg clk, rst, en;
    reg [3:0] parallel_in;
    wire [3:0] parallel_out;

    pipo_register uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .parallel_in(parallel_in),
        .parallel_out(parallel_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pipo_register.vcd");
        $dumpvars(0, pipo_register_tb);

        clk = 0;
        rst = 1;
        en = 0;
        parallel_in = 4'b0000;

        // Reset
        @(negedge clk);
        @(posedge clk); #1;
        $display("Reset: Output = %b", parallel_out);

        rst = 0;

        // Load first data
        @(negedge clk);
        en = 1;
        parallel_in = 4'b1010;
        @(posedge clk); #1;
        $display("Load: Output = %b", parallel_out);

        // Load second data
        @(negedge clk);
        parallel_in = 4'b1100;
        @(posedge clk); #1;
        $display("Load: Output = %b", parallel_out);

        // Disable enable - hold previous data
        @(negedge clk);
        en = 0;
        parallel_in = 4'b0011;
        @(posedge clk); #1;
        $display("Hold: Output = %b", parallel_out);

        // Enable again
        @(negedge clk);
        en = 1;
        @(posedge clk); #1;
        $display("Load: Output = %b", parallel_out);

        // Reset again
        @(negedge clk);
        rst = 1;
        @(posedge clk); #1;
        $display("Reset: Output = %b", parallel_out);

        $finish;
    end

endmodule
