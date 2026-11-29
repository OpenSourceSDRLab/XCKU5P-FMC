`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 01/11/2026 11:28:25 AM
// Design Name:
// Module Name: IM415_FH1159_TOP
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////


module IMX415_FH1159_TOP
(
  //DDR interface
  input             C0_SYS_CLK_0_clk_n  ,
  input             C0_SYS_CLK_0_clk_p  ,
  output            ddr4_rtl_0_act_n    ,
  output    [16:0]  ddr4_rtl_0_adr      ,
  output    [1:0]   ddr4_rtl_0_ba       ,
  output    [0:0]   ddr4_rtl_0_bg       ,
  output    [0:0]   ddr4_rtl_0_ck_c     ,
  output    [0:0]   ddr4_rtl_0_ck_t     ,
  output    [0:0]   ddr4_rtl_0_cke      ,
  output    [0:0]   ddr4_rtl_0_cs_n     ,
  inout     [3:0]   ddr4_rtl_0_dm_n     ,
  inout     [31:0]  ddr4_rtl_0_dq       ,
  inout     [3:0]   ddr4_rtl_0_dqs_c    ,
  inout     [3:0]   ddr4_rtl_0_dqs_t    ,
  output    [0:0]   ddr4_rtl_0_odt      ,
  output            ddr4_rtl_0_reset_n  ,

  //MIPI interface
  input             mipi_phy_if_0_clk_n ,
  input             mipi_phy_if_0_clk_p ,

  input     [3:0]   mipi_phy_if_0_data_n,
  input     [3:0]   mipi_phy_if_0_data_p,

  output            IMX_415_CLK         ,
  output [1:0]      IMX_GPIO_tri_o      ,

  //HDMI interface
  input             TX_REFCLK_N_IN      ,
  input             TX_REFCLK_P_IN      ,

  output    [3:0]   HDMI_TX_DAT_N_OUT   ,
  output    [3:0]   HDMI_TX_DAT_P_OUT   ,

  input             IDT_8T49N241_LOL_IN ,

  output            TX_EN_OUT           ,
  input             TX_HPD_IN           ,

  //CFG interface
  output            PLL_RST             ,

  inout             iic_dp159_scl_io    ,
  inout             iic_dp159_sda_io    ,

  inout             TX_DDC_OUT_scl_io   ,
  inout             TX_DDC_OUT_sda_io   ,

  inout             IIC_IMX415_scl_io   ,
  inout             IIC_IMX415_sda_io   ,

  input             uart_rtl_0_rxd      ,
  output            uart_rtl_0_txd
);

design_1_wrapper design_1_wrapper_u0
(
    .C0_SYS_CLK_0_clk_n     ( C0_SYS_CLK_0_clk_n    ),
    .C0_SYS_CLK_0_clk_p     ( C0_SYS_CLK_0_clk_p    ),
    .HDMI_TX_DAT_N_OUT      ( HDMI_TX_DAT_N_OUT     ),
    .HDMI_TX_DAT_P_OUT      ( HDMI_TX_DAT_P_OUT     ),
    .IDT_8T49N241_LOL_IN    ( IDT_8T49N241_LOL_IN   ),
    .IIC_IMX415_scl_io      ( IIC_IMX415_scl_io     ),
    .IIC_IMX415_sda_io      ( IIC_IMX415_sda_io     ),
    .IMX_GPIO_tri_o         ( IMX_GPIO_tri_o        ),
    .IMX_415_CLK            ( IMX_415_CLK           ),
    .PLL_RST                ( PLL_RST               ),
    .TX_DDC_OUT_scl_io      ( TX_DDC_OUT_scl_io     ),
    .TX_DDC_OUT_sda_io      ( TX_DDC_OUT_sda_io     ),
    .TX_EN_OUT              ( TX_EN_OUT             ),
    .TX_HPD_IN              ( TX_HPD_IN             ),
    .TX_REFCLK_N_IN         ( TX_REFCLK_N_IN        ),
    .TX_REFCLK_P_IN         ( TX_REFCLK_P_IN        ),
    .ddr4_rtl_0_act_n       ( ddr4_rtl_0_act_n      ),
    .ddr4_rtl_0_adr         ( ddr4_rtl_0_adr        ),
    .ddr4_rtl_0_ba          ( ddr4_rtl_0_ba         ),
    .ddr4_rtl_0_bg          ( ddr4_rtl_0_bg         ),
    .ddr4_rtl_0_ck_c        ( ddr4_rtl_0_ck_c       ),
    .ddr4_rtl_0_ck_t        ( ddr4_rtl_0_ck_t       ),
    .ddr4_rtl_0_cke         ( ddr4_rtl_0_cke        ),
    .ddr4_rtl_0_cs_n        ( ddr4_rtl_0_cs_n       ),
    .ddr4_rtl_0_dm_n        ( ddr4_rtl_0_dm_n       ),
    .ddr4_rtl_0_dq          ( ddr4_rtl_0_dq         ),
    .ddr4_rtl_0_dqs_c       ( ddr4_rtl_0_dqs_c      ),
    .ddr4_rtl_0_dqs_t       ( ddr4_rtl_0_dqs_t      ),
    .ddr4_rtl_0_odt         ( ddr4_rtl_0_odt        ),
    .ddr4_rtl_0_reset_n     ( ddr4_rtl_0_reset_n    ),
    .iic_dp159_scl_io       ( iic_dp159_scl_io      ),
    .iic_dp159_sda_io       ( iic_dp159_sda_io      ),
    .mipi_phy_if_0_clk_n    ( mipi_phy_if_0_clk_n   ),
    .mipi_phy_if_0_clk_p    ( mipi_phy_if_0_clk_p   ),
    .mipi_phy_if_0_data_n   ( mipi_phy_if_0_data_n  ),
    .mipi_phy_if_0_data_p   ( mipi_phy_if_0_data_p  ),
    .uart_rtl_0_rxd         ( uart_rtl_0_rxd        ),
    .uart_rtl_0_txd         ( uart_rtl_0_txd        )
);

endmodule
