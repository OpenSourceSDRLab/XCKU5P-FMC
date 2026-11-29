`timescale 1ns / 1ps
/*------------------------------
Author: OpenSourceSDRLab
Data: 2025-08-30
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: UART loopback top level
-------------------------------*/


module uart_loopback_top
(
    input       wire        i_sys_clk_p ,
    input       wire        i_sys_clk_n ,

    input       wire        i_uart_rx   ,
    output      wire        o_uart_tx   
);

//parameter define
parameter CLK_FREQ = 50000000;    //System clock frequency
parameter UART_BPS = 115200  ;    //UART baud rate

wire            w_pll_locked    ;
wire            w_sys_clk       ;
wire            w_sys_rst       ;

//wire define
(* mark_debug = "true" *)
wire         uart_rx_done;    //UART receive done
(* mark_debug = "true" *)
wire  [7:0]  uart_rx_data;    //UART received data

assign w_sys_rst = w_pll_locked;

clk_wiz_0 clk_wiz_0_u0
(
    .clk_in1_p  (i_sys_clk_p    ), 
    .clk_in1_n  (i_sys_clk_n    ), 

    .clk_out1   (w_sys_clk      ),
    .locked     (w_pll_locked   )
);

//UART receiver
uart_rx 
#(
    .CLK_FREQ       (CLK_FREQ           ),
    .UART_BPS       (UART_BPS           )
)u_uart_rx
(
    .clk           (w_sys_clk   ),
    .rst_n         (w_sys_rst   ),
    .uart_rxd      (i_uart_rx   ),
    .uart_rx_done  (uart_rx_done),
    .uart_rx_data  (uart_rx_data)
);

//UART transmitter
uart_tx 
#(
    .CLK_FREQ       (CLK_FREQ           ),
    .UART_BPS       (UART_BPS           )
)u_uart_tx
(
    .clk            (w_sys_clk   ),
    .rst_n          (w_sys_rst   ),
    .uart_tx_en     (uart_rx_done),
    .uart_tx_data   (uart_rx_data),
    .uart_txd       (o_uart_tx   ),
    .uart_tx_busy   (            )
);
endmodule
