module integrator_core
(
    input  wire signed [31:0] x_in,
    input  wire signed [31:0] y_in,
    input  wire signed [31:0] z_in,
    output wire signed [31:0] x_next,
    output wire signed [31:0] y_next,
    output wire signed [31:0] z_next
);

    // Parametry Lorentza w Q8.24
    localparam signed [31:0] SIGMA = 32'sd10 <<< 24;
    localparam signed [31:0] RHO   = 32'sd28 <<< 24;
    localparam signed [31:0] BETA  = 32'sd8  <<< 24;

    // Mniejsze dt => stabilność chaosu
    localparam signed [31:0] DT = 32'sd1 <<< 14;  // ≈ 1 / 16384

    // Pochodne
    wire signed [63:0] dx = (SIGMA * (y_in - x_in)) >>> 24;
    wire signed [63:0] dy = ((x_in * (RHO - z_in)) >>> 24) - y_in;
    wire signed [63:0] dz = ((x_in * y_in) >>> 24) - ((BETA * z_in) >>> 24);

    // Integracja Eulera
    assign x_next = x_in + ((dx * DT) >>> 24);
    assign y_next = y_in + ((dy * DT) >>> 24);
    assign z_next = z_in + ((dz * DT) >>> 24);

endmodule
