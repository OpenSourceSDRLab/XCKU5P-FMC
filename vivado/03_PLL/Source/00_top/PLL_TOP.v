`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: PLL output control logic
-------------------------------*/


module PLL_TOP
(
    input       wire        i_sys_clk_p ,
    input       wire        i_sys_clk_n
);

(* mark_debug = "true" *)
wire        locked      ;
wire        clk_100m    ;
wire        clk_100m_180;
wire        clk_200m    ;
(* mark_debug = "true" *)
wire        clk_50m     ;

clk_wiz_0 clk_wiz_0_U0
(
    .clk_out1   (clk_100m       ),     // output clk_out1
    .clk_out2   (clk_100m_180   ),     // output clk_out2
    .clk_out3   (clk_200m       ),     // output clk_out3
    .clk_out4   (clk_50m        ),     // output clk_out4

    .locked     (locked         ),       // output locked

    .clk_in1_p  (i_sys_clk_p    ),    // input clk_in1_p
    .clk_in1_n  (i_sys_clk_n    )    // input clk_in1_n
);
endmodule
