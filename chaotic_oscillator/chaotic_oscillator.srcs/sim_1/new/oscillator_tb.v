`timescale 1ns/1ps

module tb;
    reg clk = 0;
    reg rst = 1;

    always #5 clk = ~clk;  // 100 MHz

    top_level dut (
        .clk(clk),
        .rst(rst)
    );

    // podgląd rejestrów
    wire signed [31:0] x_reg = dut.u_regs.x_reg;
    wire signed [31:0] y_reg = dut.u_regs.y_reg;
    wire signed [31:0] z_reg = dut.u_regs.z_reg;

    integer f;
    integer counter = 0;

    initial begin
        f = $fopen("lorenz_log.txt", "w");
    end

    always @(posedge clk) begin
        if (!rst) begin
            counter <= counter + 1;
            if(counter % 10 == 0) begin
                $fwrite(f, "%0d %0d %0d\n", x_reg, y_reg, z_reg);
            end
        end
    end

    initial begin
        #20 rst = 0;              // start
        #10000000;                // długa symulacja
        $fclose(f);               // dopiero teraz zamykamy plik
        $stop;
    end
endmodule
