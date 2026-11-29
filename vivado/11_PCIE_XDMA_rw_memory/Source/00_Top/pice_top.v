`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-11-09
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: PCIe top-level module
-------------------------------*/
module pcie_top
(
output          C0_DDR4_act_n   ,
output [16:0]   C0_DDR4_adr     ,
output [1 :0]   C0_DDR4_ba      ,
output [0 :0]   C0_DDR4_bg      ,
output [0 :0]   C0_DDR4_ck_c    ,
output [0 :0]   C0_DDR4_ck_t    ,
output [0 :0]   C0_DDR4_cke     ,
output [0 :0]   C0_DDR4_cs_n    ,
inout  [3 :0]   C0_DDR4_dm_n    ,
inout  [31:0]   C0_DDR4_dq      ,
inout  [3 :0]   C0_DDR4_dqs_c   ,
inout  [3 :0]   C0_DDR4_dqs_t   ,
output [0 :0]   C0_DDR4_odt     ,
output          C0_DDR4_reset_n ,
input           sysclk_clk_n    ,
input           sysclk_clk_p    ,
input           pcie_rst_n      ,  
input  [3 :0]   pcie_mgt_rxn,
input  [3 :0]   pcie_mgt_rxp,
output [3 :0]   pcie_mgt_txn,
output [3 :0]   pcie_mgt_txp,
input  [0 :0]   pcie_ref_clk_n,
input  [0 :0]   pcie_ref_clk_p
);


wire axi_aclk;
wire user_irq_en_o;
reg  [21:0]timer_cnt;
reg  timer_r1,timer_r2;
reg [1:0]int_p;
reg [3:0]user_irq_req_i;
wire inter = !timer_r2 && timer_r1;

always @(posedge axi_aclk)begin
    if(user_irq_en_o == 1'b0)begin
            timer_cnt <= 22'd0;
    end
    else begin
            timer_cnt <= timer_cnt + 1'b1;
    end
end

always @(posedge axi_aclk)begin
    if(user_irq_en_o == 1'b0)begin
            timer_r1 <= 1'd0;
            timer_r2 <= 1'd0;
    end
    else begin
            timer_r1 <= timer_cnt[20];
            timer_r2 <= timer_r1;
    end
end


always @(posedge axi_aclk)begin
    if(user_irq_en_o == 1'b0)begin
            int_p[1:0]  <= 4'd0;
            user_irq_req_i <= 4'd0;
    end 
    else begin
        if(inter)  int_p <= int_p + 1'b1;
        user_irq_req_i <= 4'd0;
        user_irq_req_i[int_p] <= 1'b1;   
    end
end

design_1_wrapper design_1_wrapper_u0
(    
    //DDR PIN
    .C0_DDR4_act_n              (C0_DDR4_act_n  ),
    .C0_DDR4_adr                (C0_DDR4_adr    ),
    .C0_DDR4_ba                 (C0_DDR4_ba     ),
    .C0_DDR4_bg                 (C0_DDR4_bg     ),
    .C0_DDR4_ck_c               (C0_DDR4_ck_c   ),
    .C0_DDR4_ck_t               (C0_DDR4_ck_t   ),
    .C0_DDR4_cke                (C0_DDR4_cke    ),
    .C0_DDR4_cs_n               (C0_DDR4_cs_n   ),
    .C0_DDR4_dm_n               (C0_DDR4_dm_n   ),
    .C0_DDR4_dq                 (C0_DDR4_dq     ),
    .C0_DDR4_dqs_c              (C0_DDR4_dqs_c  ),
    .C0_DDR4_dqs_t              (C0_DDR4_dqs_t  ),
    .C0_DDR4_odt                (C0_DDR4_odt    ),
    .C0_DDR4_reset_n            (C0_DDR4_reset_n),
    
    //200M System clk
    .sysclk_clk_n               (sysclk_clk_n   ),
    .sysclk_clk_p               (sysclk_clk_p   ),

    //PCIE Pin
    .pcie_ref_clk_n             (pcie_ref_clk_n ),
    .pcie_ref_clk_p             (pcie_ref_clk_p ),
    .pcie_mgt_rxn               (pcie_mgt_rxn   ),
    .pcie_mgt_rxp               (pcie_mgt_rxp   ),
    .pcie_mgt_txn               (pcie_mgt_txn   ),
    .pcie_mgt_txp               (pcie_mgt_txp   ),
    .pcie_rst_n                 (pcie_rst_n     ),

    .axi_aclk                   (axi_aclk       ),
    .user_irq_en_o              (user_irq_en_o  ),
    .user_irq_req_i_0           (user_irq_req_i )
);
endmodule
