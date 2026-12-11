
module pipo_register (
    input wire clk,
    input wire rst,
    input wire en,
    input wire [3:0] parallel_in,
    output reg [3:0] parallel_out
);

    always @(posedge clk) begin
        if (rst)
            parallel_out <= 4'b0000;
        else if (en)
            parallel_out <= parallel_in;
    end

endmodule
