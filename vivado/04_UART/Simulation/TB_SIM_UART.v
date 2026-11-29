`timescale 1ns / 1ps
/*------------------------------
Author: OpenSourceSDRLab
Data: 2025-08-30
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: UART transmit
-------------------------------*/

module TB_SIM_UART();

//reg define
reg            sys_clk_p    ;  //Clock, P side
wire           sys_clk_n    ;  //Clock, N side
reg            uart_rxd     ;  //UART receive pin

//wire define
wire           uart_txd ;  //UART transmit pin

wire           sys_rst_n;

//*****************************************************
//**                    main code
//*****************************************************

//Send 8'h55  8'b0101_0101
initial begin
    sys_clk_p   <= 1'b0;
    uart_rxd <= 1'b1;
    wait(sys_rst_n);
    #10000
    uart_rxd <= 1'b0;   //Start bit
    #8680
    uart_rxd <= 1'b1;   //D0
    #8680
    uart_rxd <= 1'b0;   //D1
    #8680
    uart_rxd <= 1'b1;   //D2
    #8680
    uart_rxd <= 1'b0;   //D3
    #8680
    uart_rxd <= 1'b1;   //D4
    #8680
    uart_rxd <= 1'b0;   //D5
    #8680
    uart_rxd <= 1'b1;   //D6
    #8680
    uart_rxd <= 1'b0;   //D7 
    #8680
    uart_rxd <= 1'b1;   //Stop bit
    #8680
    uart_rxd <= 1'b1;   //Idle state
end

//200 MHz clock, period 1/200 MHz = 5 ns, so toggle every 2.5 ns
always #2.5 sys_clk_p = ~sys_clk_p;

assign sys_clk_n = ~sys_clk_p;
assign sys_rst_n = uart_loopback_top_u0.w_sys_rst;

//Instantiate the top level
uart_loopback_top uart_loopback_top_u0
(
    .i_sys_clk_p    (sys_clk_p),
    .i_sys_clk_n    (sys_clk_n),

    .i_uart_rx      (uart_rxd),
    .o_uart_tx      ()
);

endmodule
