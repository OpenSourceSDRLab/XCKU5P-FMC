//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Tue Jun 16 21:27:14 2026
//Host        : OpenSourceSDRLab
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (C0_SYS_CLK_0_clk_n,
    C0_SYS_CLK_0_clk_p,
    HDMI_TX_DAT_N_OUT,
    HDMI_TX_DAT_P_OUT,
    IDT_8T49N241_LOL_IN,
    IIC_IMX415_scl_io,
    IIC_IMX415_sda_io,
    IMX_415_CLK,
    IMX_GPIO_tri_o,
    PLL_RST,
    TX_DDC_OUT_scl_io,
    TX_DDC_OUT_sda_io,
    TX_EN_OUT,
    TX_HPD_IN,
    TX_REFCLK_N_IN,
    TX_REFCLK_P_IN,
    ddr4_rtl_0_act_n,
    ddr4_rtl_0_adr,
    ddr4_rtl_0_ba,
    ddr4_rtl_0_bg,
    ddr4_rtl_0_ck_c,
    ddr4_rtl_0_ck_t,
    ddr4_rtl_0_cke,
    ddr4_rtl_0_cs_n,
    ddr4_rtl_0_dm_n,
    ddr4_rtl_0_dq,
    ddr4_rtl_0_dqs_c,
    ddr4_rtl_0_dqs_t,
    ddr4_rtl_0_odt,
    ddr4_rtl_0_reset_n,
    iic_dp159_scl_io,
    iic_dp159_sda_io,
    mipi_phy_if_0_clk_n,
    mipi_phy_if_0_clk_p,
    mipi_phy_if_0_data_n,
    mipi_phy_if_0_data_p,
    uart_rtl_0_rxd,
    uart_rtl_0_txd);
  input C0_SYS_CLK_0_clk_n;
  input C0_SYS_CLK_0_clk_p;
  output [3:0]HDMI_TX_DAT_N_OUT;
  output [3:0]HDMI_TX_DAT_P_OUT;
  input IDT_8T49N241_LOL_IN;
  inout IIC_IMX415_scl_io;
  inout IIC_IMX415_sda_io;
  output IMX_415_CLK;
  output [1:0]IMX_GPIO_tri_o;
  output [0:0]PLL_RST;
  inout TX_DDC_OUT_scl_io;
  inout TX_DDC_OUT_sda_io;
  output [0:0]TX_EN_OUT;
  input TX_HPD_IN;
  input [0:0]TX_REFCLK_N_IN;
  input [0:0]TX_REFCLK_P_IN;
  output ddr4_rtl_0_act_n;
  output [16:0]ddr4_rtl_0_adr;
  output [1:0]ddr4_rtl_0_ba;
  output [0:0]ddr4_rtl_0_bg;
  output [0:0]ddr4_rtl_0_ck_c;
  output [0:0]ddr4_rtl_0_ck_t;
  output [0:0]ddr4_rtl_0_cke;
  output [0:0]ddr4_rtl_0_cs_n;
  inout [3:0]ddr4_rtl_0_dm_n;
  inout [31:0]ddr4_rtl_0_dq;
  inout [3:0]ddr4_rtl_0_dqs_c;
  inout [3:0]ddr4_rtl_0_dqs_t;
  output [0:0]ddr4_rtl_0_odt;
  output ddr4_rtl_0_reset_n;
  inout iic_dp159_scl_io;
  inout iic_dp159_sda_io;
  input mipi_phy_if_0_clk_n;
  input mipi_phy_if_0_clk_p;
  input [3:0]mipi_phy_if_0_data_n;
  input [3:0]mipi_phy_if_0_data_p;
  input uart_rtl_0_rxd;
  output uart_rtl_0_txd;

  wire C0_SYS_CLK_0_clk_n;
  wire C0_SYS_CLK_0_clk_p;
  wire [3:0]HDMI_TX_DAT_N_OUT;
  wire [3:0]HDMI_TX_DAT_P_OUT;
  wire IDT_8T49N241_LOL_IN;
  wire IIC_IMX415_scl_i;
  wire IIC_IMX415_scl_io;
  wire IIC_IMX415_scl_o;
  wire IIC_IMX415_scl_t;
  wire IIC_IMX415_sda_i;
  wire IIC_IMX415_sda_io;
  wire IIC_IMX415_sda_o;
  wire IIC_IMX415_sda_t;
  wire IMX_415_CLK;
  wire [1:0]IMX_GPIO_tri_o;
  wire [0:0]PLL_RST;
  wire TX_DDC_OUT_scl_i;
  wire TX_DDC_OUT_scl_io;
  wire TX_DDC_OUT_scl_o;
  wire TX_DDC_OUT_scl_t;
  wire TX_DDC_OUT_sda_i;
  wire TX_DDC_OUT_sda_io;
  wire TX_DDC_OUT_sda_o;
  wire TX_DDC_OUT_sda_t;
  wire [0:0]TX_EN_OUT;
  wire TX_HPD_IN;
  wire [0:0]TX_REFCLK_N_IN;
  wire [0:0]TX_REFCLK_P_IN;
  wire ddr4_rtl_0_act_n;
  wire [16:0]ddr4_rtl_0_adr;
  wire [1:0]ddr4_rtl_0_ba;
  wire [0:0]ddr4_rtl_0_bg;
  wire [0:0]ddr4_rtl_0_ck_c;
  wire [0:0]ddr4_rtl_0_ck_t;
  wire [0:0]ddr4_rtl_0_cke;
  wire [0:0]ddr4_rtl_0_cs_n;
  wire [3:0]ddr4_rtl_0_dm_n;
  wire [31:0]ddr4_rtl_0_dq;
  wire [3:0]ddr4_rtl_0_dqs_c;
  wire [3:0]ddr4_rtl_0_dqs_t;
  wire [0:0]ddr4_rtl_0_odt;
  wire ddr4_rtl_0_reset_n;
  wire iic_dp159_scl_i;
  wire iic_dp159_scl_io;
  wire iic_dp159_scl_o;
  wire iic_dp159_scl_t;
  wire iic_dp159_sda_i;
  wire iic_dp159_sda_io;
  wire iic_dp159_sda_o;
  wire iic_dp159_sda_t;
  wire mipi_phy_if_0_clk_n;
  wire mipi_phy_if_0_clk_p;
  wire [3:0]mipi_phy_if_0_data_n;
  wire [3:0]mipi_phy_if_0_data_p;
  wire uart_rtl_0_rxd;
  wire uart_rtl_0_txd;

  IOBUF IIC_IMX415_scl_iobuf
       (.I(IIC_IMX415_scl_o),
        .IO(IIC_IMX415_scl_io),
        .O(IIC_IMX415_scl_i),
        .T(IIC_IMX415_scl_t));
  IOBUF IIC_IMX415_sda_iobuf
       (.I(IIC_IMX415_sda_o),
        .IO(IIC_IMX415_sda_io),
        .O(IIC_IMX415_sda_i),
        .T(IIC_IMX415_sda_t));
  IOBUF TX_DDC_OUT_scl_iobuf
       (.I(TX_DDC_OUT_scl_o),
        .IO(TX_DDC_OUT_scl_io),
        .O(TX_DDC_OUT_scl_i),
        .T(TX_DDC_OUT_scl_t));
  IOBUF TX_DDC_OUT_sda_iobuf
       (.I(TX_DDC_OUT_sda_o),
        .IO(TX_DDC_OUT_sda_io),
        .O(TX_DDC_OUT_sda_i),
        .T(TX_DDC_OUT_sda_t));
  design_1 design_1_i
       (.C0_SYS_CLK_0_clk_n(C0_SYS_CLK_0_clk_n),
        .C0_SYS_CLK_0_clk_p(C0_SYS_CLK_0_clk_p),
        .HDMI_TX_DAT_N_OUT(HDMI_TX_DAT_N_OUT),
        .HDMI_TX_DAT_P_OUT(HDMI_TX_DAT_P_OUT),
        .IDT_8T49N241_LOL_IN(IDT_8T49N241_LOL_IN),
        .IIC_IMX415_scl_i(IIC_IMX415_scl_i),
        .IIC_IMX415_scl_o(IIC_IMX415_scl_o),
        .IIC_IMX415_scl_t(IIC_IMX415_scl_t),
        .IIC_IMX415_sda_i(IIC_IMX415_sda_i),
        .IIC_IMX415_sda_o(IIC_IMX415_sda_o),
        .IIC_IMX415_sda_t(IIC_IMX415_sda_t),
        .IMX_415_CLK(IMX_415_CLK),
        .IMX_GPIO_tri_o(IMX_GPIO_tri_o),
        .PLL_RST(PLL_RST),
        .TX_DDC_OUT_scl_i(TX_DDC_OUT_scl_i),
        .TX_DDC_OUT_scl_o(TX_DDC_OUT_scl_o),
        .TX_DDC_OUT_scl_t(TX_DDC_OUT_scl_t),
        .TX_DDC_OUT_sda_i(TX_DDC_OUT_sda_i),
        .TX_DDC_OUT_sda_o(TX_DDC_OUT_sda_o),
        .TX_DDC_OUT_sda_t(TX_DDC_OUT_sda_t),
        .TX_EN_OUT(TX_EN_OUT),
        .TX_HPD_IN(TX_HPD_IN),
        .TX_REFCLK_N_IN(TX_REFCLK_N_IN),
        .TX_REFCLK_P_IN(TX_REFCLK_P_IN),
        .ddr4_rtl_0_act_n(ddr4_rtl_0_act_n),
        .ddr4_rtl_0_adr(ddr4_rtl_0_adr),
        .ddr4_rtl_0_ba(ddr4_rtl_0_ba),
        .ddr4_rtl_0_bg(ddr4_rtl_0_bg),
        .ddr4_rtl_0_ck_c(ddr4_rtl_0_ck_c),
        .ddr4_rtl_0_ck_t(ddr4_rtl_0_ck_t),
        .ddr4_rtl_0_cke(ddr4_rtl_0_cke),
        .ddr4_rtl_0_cs_n(ddr4_rtl_0_cs_n),
        .ddr4_rtl_0_dm_n(ddr4_rtl_0_dm_n),
        .ddr4_rtl_0_dq(ddr4_rtl_0_dq),
        .ddr4_rtl_0_dqs_c(ddr4_rtl_0_dqs_c),
        .ddr4_rtl_0_dqs_t(ddr4_rtl_0_dqs_t),
        .ddr4_rtl_0_odt(ddr4_rtl_0_odt),
        .ddr4_rtl_0_reset_n(ddr4_rtl_0_reset_n),
        .iic_dp159_scl_i(iic_dp159_scl_i),
        .iic_dp159_scl_o(iic_dp159_scl_o),
        .iic_dp159_scl_t(iic_dp159_scl_t),
        .iic_dp159_sda_i(iic_dp159_sda_i),
        .iic_dp159_sda_o(iic_dp159_sda_o),
        .iic_dp159_sda_t(iic_dp159_sda_t),
        .mipi_phy_if_0_clk_n(mipi_phy_if_0_clk_n),
        .mipi_phy_if_0_clk_p(mipi_phy_if_0_clk_p),
        .mipi_phy_if_0_data_n(mipi_phy_if_0_data_n),
        .mipi_phy_if_0_data_p(mipi_phy_if_0_data_p),
        .uart_rtl_0_rxd(uart_rtl_0_rxd),
        .uart_rtl_0_txd(uart_rtl_0_txd));
  IOBUF iic_dp159_scl_iobuf
       (.I(iic_dp159_scl_o),
        .IO(iic_dp159_scl_io),
        .O(iic_dp159_scl_i),
        .T(iic_dp159_scl_t));
  IOBUF iic_dp159_sda_iobuf
       (.I(iic_dp159_sda_o),
        .IO(iic_dp159_sda_io),
        .O(iic_dp159_sda_i),
        .T(iic_dp159_sda_t));
endmodule
