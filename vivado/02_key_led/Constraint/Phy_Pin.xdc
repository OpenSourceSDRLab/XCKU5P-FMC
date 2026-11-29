set_property PACKAGE_PIN T24 [get_ports i_sys_clk_p]
set_property IOSTANDARD DIFF_SSTL12 [get_ports i_sys_clk_p]

set_property PACKAGE_PIN K9 [get_ports i_sys_rst]
set_property IOSTANDARD LVCMOS33 [get_ports i_sys_rst]

set_property PACKAGE_PIN K10 [get_ports i_key]
set_property IOSTANDARD LVCMOS33 [get_ports i_key]

set_property PACKAGE_PIN H9 [get_ports o_led]
set_property IOSTANDARD LVCMOS33 [get_ports o_led]

# Compress the bitstream and speed up FPGA configuration
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 63.8 [current_design]

