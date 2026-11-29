module tb_ring_counter;

reg clk, rst;
wire [3:0] q;

// DUT Instantiation
ring_counter DUT (
    .clk(clk),
    .rst(rst),
    .q(q)
);

// Clock Generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;

    // Apply Reset
    #10;
    rst = 0;

    // Monitor Outputs
    $monitor("Time=%0t | Reset=%b | Q=%b", 
              $time, rst, q);

    // Wait for counter sequence
    #60;

    $finish;
end

endmodule
