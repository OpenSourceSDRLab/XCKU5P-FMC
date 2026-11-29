# Third-party notices

This repository and its release files contain work by OpenSourceSDRLab together with third-party material. The Apache License 2.0 in [LICENSE](LICENSE) applies **only** to the files created by or supplied to OpenSourceSDRLab:

- `README.md`, `NOTICE.md`, `docs/`, `hardware/`, `images/`
- in `vivado/`: the Verilog sources, testbenches and constraint files of examples `01_LED`, `02_key_led`, `03_PLL`; `04_UART/Source/00_top/`, `04_UART/Simulation/` and the UART constraints; `05_SD_card/Source/00_top/`, `05_SD_card/Simulation/`; `06_DDR_AXI/Source/00_top/`; the top-level files and constraints of the PCIe examples; `13_IMX415_FH1159/Source/`, its constraints, and `Vitis/src/imx415.c`, `imx415.h`

All other files keep their own copyright notices and terms:

| Component | Files | Owner | Terms |
|---|---|---|---|
| UART, AXI-master and push-button debounce modules that follow widely circulated example code, original headers not available | `04_UART/Source/02_uart_driver/`, `06_DDR_AXI/Source/02_ddr/aq_axi_master.v`, `05_SD_card/Source/04_ax_debounce/ax_debounce.v` | their original authors | not covered by the Apache licence |
| DDR4 simulation model and AMD example testbench | `06_DDR_AXI/Simulation/` | AMD/Xilinx and Micron Technology | as stated in each file header |
| HDMI, video and MicroBlaze driver/application code | `13_IMX415_FH1159/Vitis/src/` files carrying an AMD/Xilinx header | AMD / Xilinx, Inc. | MIT or as stated in each file header |
| Demosaic and gamma LUT drivers | `Vitis/src/demosaic.c`, `demosaic.h`, `gamma_lut.c`, `gamma_lut.h` | Greg Taylor | MIT, see file headers |
| AES-256 | `Vitis/src/aes256.c`, `aes256.h` | Ilya O. Levin | permissive licence in the file header |
| SHA-256 | `Vitis/src/sha256.c`, `sha256.h` | Brad Conte | as stated in the file header |
| IP cores, block designs, IBERT example designs and other Vivado-generated files | `*.xci`, `*.bd`, `*.xpr`, `08_IBERT/`, and the AMD parts of the release bitstreams | AMD / Xilinx, Inc. | AMD/Xilinx licence terms |

Not included in this repository (proprietary tools or third-party modules whose source is not redistributed; supply your own implementation when rebuilding from source, or use the prebuilt bitstreams in Releases directly):

- AMD Vivado / Vitis 2023.1 and licences for the HDMI subsystem IP;
- the AMD XDMA host drivers: <https://github.com/Xilinx/dma_ip_drivers>;
- the SD card SPI driver modules (`spi_master.v`, `sd_card_top.v`, `sd_card_cmd.v`, `sd_card_sec_read_write.v`) in `05_SD_card`;
- the DDR memory test module (`mem_test.v`) in `06_DDR_AXI`;
- the `uixdmairq` interrupt IP used by the PCIe examples (`10_PCIE_XDMA`, `11_PCIE_XDMA_rw_memory`, `12_PCIE_XDMA_GPIO`; object code is contained in the prebuilt PCIe bitstreams);
- the image crop module (`Image_Crop_IP.v`) in `13_IMX415_FH1159`.

"AMD", "Xilinx", "Kintex", "UltraScale+", "Vivado", "Micron" and other product names are trademarks of their respective owners. They are used here only to describe compatibility and do not imply endorsement.
