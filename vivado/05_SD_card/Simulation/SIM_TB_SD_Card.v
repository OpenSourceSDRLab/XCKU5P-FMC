`timescale 1ns / 1ps
/*------------------------------
Author: OpenSourceSDRLab
Data: 2025-09-07
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: SD card simulation
-------------------------------*/


module SIM_TB_SD_Card();
reg  clk_p,clk_n;
reg  rst;

wire    clk_50m ;

wire SD_clk     ;
wire SD_cs      ;
wire SD_datain  ;
wire SD_dataout ;

initial begin
    clk_p <= 1'b0;
    clk_n <= 1'b1;
    rst <= 1'b0;
    #100
    rst <= 1'b1;
end

always begin
    #10;
    clk_p <= 1'b0;
    clk_n <= 1'b1;
    #10;
    clk_p <= 1'b1;
    clk_n <= 1'b0;
end

assign clk_50m = sd_card_test_u0.sys_clk;

sd_card_test sd_card_test_u0
(
    .i_sys_clk_p    (clk_p      ),     //system clock 200Mhz on board
    .i_sys_clk_n    (clk_n      ),
    .rst_n          (rst        ),     //reset ,low active
    .key            (           ),     //user key on board

    .sd_ncs         (SD_cs      ),     //chip select
    .sd_dclk        (SD_clk     ),     //sd card clock
    .sd_mosi        (SD_datain  ),     //sd card CMD
    .sd_miso        (SD_dataout ),     //sd card  data
    .led            ()      //user leds on board   
);

sd_spi_slave sd_spi_slave_u0
(

    .i_clk	    (clk_50m),
    .i_rst_n    (rst),	
    .i_sclk	    (SD_clk),
    .i_cs_n	    (SD_cs),
    .i_mosi	    (SD_datain),
    .o_miso	    (SD_dataout)
);
endmodule
