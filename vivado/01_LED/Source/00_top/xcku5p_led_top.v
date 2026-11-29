`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: LED top level, running-light logic
-------------------------------*/


module xcku5p_led_top
(
    input       wire            i_sys_clk_p ,
    input       wire            i_sys_clk_n ,
    input       wire            i_sys_rst   ,
    (* mark_debug = "true" *)
    output      wire    [3:0]   o_led
);

localparam  P_OSC_CLK   =   32'd200_000_000; //d200_000_000

wire    sys_clk ;
wire    sys_rst ;

reg     [31:0]      led_1s_cnt          ;
reg                 frame_flag          ;
reg     [ 7:0]      frame_cnt           ;

(* mark_debug = "true" *)
reg     [3:0]       flow_led_en         ;

assign  sys_rst =~i_sys_rst;

IBUFDS IBUFDS_U0
(
    .O  (sys_clk    ),  // Buffer output
    .I  (i_sys_clk_p),  // Diff_p buffer input (connect directly to top-level port)
    .IB (i_sys_clk_n) // Diff_n buffer input (connect directly to top-level port)
);

always @(posedge sys_clk or posedge sys_rst) begin
    if (sys_rst)
        led_1s_cnt <= 32'd0;
    else if (led_1s_cnt == P_OSC_CLK - 'd3)
        led_1s_cnt <= 32'd0;
    else
        led_1s_cnt <= led_1s_cnt + 1'd1;
end

always @(posedge sys_clk or posedge sys_rst) begin
    if (sys_rst)
        frame_flag <= 1'b0;
    else if (led_1s_cnt == P_OSC_CLK - 'd3)
        frame_flag <= 1'b1;
    else
        frame_flag <= 1'b0;
end

always @(posedge sys_clk or posedge sys_rst) begin
    if (sys_rst)
        frame_cnt <= 8'd0;
    else if (frame_flag && frame_cnt == 8'd3)
        frame_cnt <= 8'd0;
    else if (frame_flag)
        frame_cnt <= frame_cnt + 1'd1;
    else
        frame_cnt <= frame_cnt;
end

always @(posedge sys_clk or posedge sys_rst) begin
    if (sys_rst)
        flow_led_en <= 1'b0;
    else if (frame_flag)
        begin
            case (frame_cnt)
                0: flow_led_en <= 4'b0001;
                1: flow_led_en <= 4'b0010;
                2: flow_led_en <= 4'b0100;
                3: flow_led_en <= 4'b1000;
                default: flow_led_en <= 4'b0000;
            endcase
        end
    else
        flow_led_en <= 4'b0000;
end

led_driver
#(
    .P_OSC_CLK      (P_OSC_CLK)
)led_driver_u0
(
    .i_clk          (sys_clk        ),   //PLL clock
    .i_rst          (sys_rst        ),

    .i_frame_en     (flow_led_en[0] ),   //Enables this LED driver, one pulse

    .o_led          (o_led[0]       )
);

led_driver
#(
    .P_OSC_CLK      (P_OSC_CLK)
)led_driver_u1
(
    .i_clk          (sys_clk        ),   //PLL clock
    .i_rst          (sys_rst        ),

    .i_frame_en     (flow_led_en[1] ),   //Enables this LED driver, one pulse

    .o_led          (o_led[1]       )
);

led_driver
#(
    .P_OSC_CLK      (P_OSC_CLK)
)led_driver_u2
(
    .i_clk          (sys_clk        ),   //PLL clock
    .i_rst          (sys_rst        ),

    .i_frame_en     (flow_led_en[2] ),   //Enables this LED driver, one pulse

    .o_led          (o_led[2]       )
);

led_driver
#(
    .P_OSC_CLK      (P_OSC_CLK)
)led_driver_u3
(
    .i_clk          (sys_clk        ),   //PLL clock
    .i_rst          (sys_rst        ),

    .i_frame_en     (flow_led_en[3] ),   //Enables this LED driver, one pulse

    .o_led          (o_led[3]       )
);
endmodule
