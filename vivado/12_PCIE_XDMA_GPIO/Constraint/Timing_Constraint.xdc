# PCIe reference clock period constraint
create_clock -period 10.000 -name pcie_ref_clk -waveform {0.000 5.000} [get_ports {pcie_ref_clk_p[0]}]

