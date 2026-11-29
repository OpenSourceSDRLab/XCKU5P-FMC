`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: key debounce and LED control logic
-------------------------------*/
module key_led_driver
#(
    parameter       P_CNT_20MS  =   22'd4_000_000
)
(
    input           wire            i_clk   ,
    input           wire            i_rst   ,

    input           wire            i_key   ,
    output          wire            o_led   
);

(* mark_debug = "true" *)
wire                    key_pos             ;
(* mark_debug = "true" *)
wire                    key_neg             ;
(* mark_debug = "true" *)
reg     [21:0]          filter_cnt          ;

reg     [2:0]           ri_key  = 3'b000    ;
(* mark_debug = "true" *)
reg                     filter_over_flag    ;
(* mark_debug = "true" *)
reg                     ro_led              ;

assign key_pos =  ri_key[1] & ~ri_key[2];
assign key_neg =  ~ri_key[1] & ri_key[2];
assign o_led   =  ro_led;

always @(posedge i_clk) begin
    ri_key <= {ri_key[1:0],i_key};
end

always @(posedge i_clk or posedge i_rst) begin
    if (i_rst)
        filter_cnt <= 22'd0;
    else if (key_pos || key_neg)
        filter_cnt <= 22'd0;
    else if (filter_cnt == P_CNT_20MS - 1'd1)
        filter_cnt <= filter_cnt;
    else if (ri_key[2] == 1'b0)
        filter_cnt <= filter_cnt + 1'd1;
    else
        filter_cnt <= filter_cnt;
end

always @(posedge i_clk or posedge i_rst) begin
    if (i_rst)
        filter_over_flag <= 1'b0;
    else if (filter_cnt == P_CNT_20MS - 'd2)
        filter_over_flag <= 1'b1;
    else
        filter_over_flag <= 1'b0;
end

always @(posedge i_clk or posedge i_rst) begin
    if (i_rst)
        ro_led <= 1'b0;
    else if (filter_over_flag)
        ro_led <= ~ro_led;
    else
        ro_led <= ro_led;
end

endmodule
