`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: running-light simulation
-------------------------------*/


module SIM_TB_LED();

reg sys_clk_p   ;
reg sys_clk_n   ;
reg sys_rst     ;

/* Initialise system clock and reset */
initial begin
    sys_clk_p = 1'b0;
    sys_clk_n = 1'b1;
    sys_rst   = 1'b0;
    #100
    sys_rst   = 1'b1;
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

xcku5p_led_top xcku5p_led_top_u0
(
    .i_sys_clk_p    (sys_clk_p  ),
    .i_sys_clk_n    (sys_clk_n  ),
    .i_sys_rst      (sys_rst    ),
    .o_led          ()
);

endmodule
