module top_level (
    input wire clk,
    input wire rst
);

    wire signed [31:0] x_reg, y_reg, z_reg;
    wire signed [31:0] x_next, y_next, z_next;

    // sterowanie krokiem: na razie krok co cykl zegara
    wire update = 1'b1;

    oscillatior_registers u_regs (
        .clk(clk),
        .rst(rst),
        .update(update),
        .x_next(x_next),
        .y_next(y_next),
        .z_next(z_next),
        .x_reg(x_reg),
        .y_reg(y_reg),
        .z_reg(z_reg)
    );

    integrator_core u_core (
        .x_in(x_reg),
        .y_in(y_reg),
        .z_in(z_reg),
        .x_next(x_next),
        .y_next(y_next),
        .z_next(z_next)
    );

endmodule