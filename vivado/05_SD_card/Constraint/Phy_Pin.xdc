# system clk
set_property PACKAGE_PIN T24 [get_ports i_sys_clk_p]
set_property IOSTANDARD DIFF_SSTL12 [get_ports i_sys_clk_p]

set_property PACKAGE_PIN K10 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

set_property IOSTANDARD LVCMOS33 [get_ports key]
set_property PACKAGE_PIN K9 [get_ports key]

# SD card
set_property PACKAGE_PIN Y15 [get_ports sd_dclk]
set_property PACKAGE_PIN AB14 [get_ports sd_miso]
set_property PACKAGE_PIN AA15 [get_ports sd_mosi]
set_property PACKAGE_PIN AB15 [get_ports sd_ncs]

set_property IOSTANDARD LVCMOS33 [get_ports sd_dclk]
set_property IOSTANDARD LVCMOS33 [get_ports sd_miso]
set_property IOSTANDARD LVCMOS33 [get_ports sd_mosi]
set_property IOSTANDARD LVCMOS33 [get_ports sd_ncs]
set_property PULLUP true [get_ports sd_miso]

# LED
set_property PACKAGE_PIN H11 [get_ports {led[3]}]
set_property PACKAGE_PIN G11 [get_ports {led[2]}]
set_property PACKAGE_PIN J9 [get_ports {led[1]}]
set_property PACKAGE_PIN H9 [get_ports {led[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]

