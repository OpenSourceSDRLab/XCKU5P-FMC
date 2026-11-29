`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: low-level LED driver for one LED. The running-light sequence is built in the top level
-------------------------------*/
module led_driver
#(
    parameter       P_OSC_CLK   =   32'd200_000_000 //PLL output frequency
)
(
    input           wire            i_clk       ,   //PLL clock
    input           wire            i_rst       ,

    input           wire            i_frame_en  ,   //Enables this LED driver, one pulse

    output          wire            o_led
);

reg     [31:0]      led_1s_cnt          ;
reg                 ri_frame_en = 1'b0  ;
reg                 ro_led              ;

assign  o_led = ro_led;

always @(posedge i_clk) begin
    ri_frame_en <= i_frame_en;
end

always @(posedge i_clk or posedge i_rst) begin
    if (i_rst)
        led_1s_cnt <= 32'd0;
    else if (led_1s_cnt == P_OSC_CLK - 1'd1)
        led_1s_cnt <= 32'd0;
    else if(ri_frame_en || led_1s_cnt)
        led_1s_cnt <= led_1s_cnt + 1'd1;
    else
        led_1s_cnt <= led_1s_cnt;
end

always @(posedge i_clk or posedge i_rst) begin
    if (i_rst)
        ro_led <= 1'b0;
    else if (led_1s_cnt == P_OSC_CLK - 'd2)
        ro_led <= 1'b0;
    else if (ri_frame_en)
        ro_led <= 1'b1;
    else
        ro_led <= ro_led;
end

endmodule
