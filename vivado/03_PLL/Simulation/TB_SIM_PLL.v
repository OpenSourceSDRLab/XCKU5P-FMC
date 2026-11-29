`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: simulation of the PLL logic
-------------------------------*/
module TB_SIM_PLL();

reg sys_clk_p   ;
reg sys_clk_n   ;

/* Initialise system clock and reset */
initial begin
    sys_clk_p = 1'b0;
    sys_clk_n = 1'b1;
end

/* Generate the 200 MHz clock */
always begin
    sys_clk_p = 1'b0;
    sys_clk_n = 1'b1;
    #2.5;
    sys_clk_p = 1'b1;
    sys_clk_n = 1'b0;
    #2.5;
end


PLL_TOP PLL_TOP_U0
(
    .i_sys_clk_p    (sys_clk_p),
    .i_sys_clk_n    (sys_clk_n)
);
endmodule
