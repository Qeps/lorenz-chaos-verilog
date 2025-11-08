module oscillatior_registers
(
    input  wire         clk,
    input  wire         rst,
    input  wire         update,
    input  wire signed [31:0] x_next,
    input  wire signed [31:0] y_next,
    input  wire signed [31:0] z_next,
    output reg  signed [31:0] x_reg,
    output reg  signed [31:0] y_reg,
    output reg  signed [31:0] z_reg
);

always @(posedge clk) begin
    if(rst) begin
        x_reg <= 32'sd6 <<< 24;    // Q8.24
        y_reg <= 32'sd1 <<< 24;    // Q8.24
        z_reg <= 32'sd20 <<< 24;   // Q8.24
    end else if(update) begin
        x_reg <= x_next;
        y_reg <= y_next;
        z_reg <= z_next;
    end
end

endmodule
