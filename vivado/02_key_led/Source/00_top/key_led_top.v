`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: top level of the key debounce and LED logic
-------------------------------*/


module key_led_top
(
    input           wire        i_sys_clk_p ,
    input           wire        i_sys_clk_n ,
    input           wire        i_sys_rst   ,

    input           wire        i_key       ,
    output          wire        o_led
);

localparam P_CNT_20MS = 22'd4_000_000;

wire        sys_clk;
wire        sys_rst;

assign  sys_rst = ~i_sys_rst;

IBUFDS IBUFDS_U0
(
    .O  (sys_clk        ),  // Buffer output
    .I  (i_sys_clk_p    ),  // Diff_p buffer input (connect directly to top-level port)
    .IB (i_sys_clk_n    ) // Diff_n buffer input (connect directly to top-level port)
);

key_led_driver
#(
    .P_CNT_20MS         (P_CNT_20MS)
)key_led_driver_u0
(
    .i_clk   (sys_clk),
    .i_rst   (sys_rst),

    .i_key   (i_key),
    .o_led   (o_led)
);

endmodule
