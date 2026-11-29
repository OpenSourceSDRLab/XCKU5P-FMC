---
title: XCKU5P-FMC Quick Start Guide
product: XCKU5P-FMC
doc_id: OSSDRLAB-XCKU5P-FMC-QSG
version: 1.0
date: 2026-11-28
repo: https://github.com/OpenSourceSDRLab/XCKU5P-FMC
---

<!-- ossl:header -->
<p><a href="https://www.opensourcesdrlab.com"><img src="../images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# XCKU5P-FMC Quick Start Guide

| Product | Document | Version | Date |
|---|---|---|---|
| XCKU5P-FMC | OSSDRLAB-XCKU5P-FMC-QSG | 1.0 | 2026-11-28 |
<!-- /ossl:header -->

## 1. Overview

The OpenSourceSDRLab KU5P FPGA Development Board (XCKU5P-FMC) is an AMD Kintex UltraScale+ XCKU5P-2FFVB676I card with 2 GB DDR4, 512 Mbit QSPI flash, FMC HPC, QSFP28, PCIe 3.0 x4, Gigabit Ethernet, MIPI CSI, a 40-pin header, microSD, LEDs, keys and on-board JTAG/UART. This guide covers the first power-up, programming and the example designs.

> **Important:** use **Vivado / Vitis 2023.1** (or earlier). Do **not** use 2023.2 or later: the board's MX25U51245G flash is not supported correctly by those versions and can end up write-protected.

## 2. What you need

| Item | Notes |
|---|---|
| XCKU5P-FMC board, 12 V / 3 A adapter, USB Type-C cable | included in the package |
| Windows or Linux PC | with Vivado 2023.1, from AMD: <https://www.xilinx.com/support/download.html> |
| Prebuilt files | `XCKU5P-FMC_prebuilt_Vivado2023.1.zip` from the [Releases](../../../releases) page |
| Optional | microSD card (8–32 GB), QSFP28 module and fibre, FMC loopback card, PCIe slot, MIPI IMX415 camera module, FH1159 HDMI FMC card |
| Serial terminal | any terminal program, 115200 baud |

## 3. Board connectors

![Connectors](../images/XCKU5P-FMC-connectors.jpg)

| Item | Function |
|---|---|
| +12V jack and push switch | 12 V input (10–14 V) with over-current, reverse-polarity and surge protection |
| PCIe edge connector | PCIe 3.0 x4; also powers the board (the push switch then has no effect) |
| USB Type-C (debug) | JTAG and UART through FT2232HQ |
| QSFP28 | 4 GTY lanes, 156.25 MHz reference clock |
| FMC HPC | 34 LA differential pairs and 8 GTY lanes; VADJ 1.8 V (1.2 V by changing the resistor marked RA) |
| RJ45 | Gigabit Ethernet, RTL8211F |
| MIPI CSI | 4-lane camera connector |
| 40-pin header | 34 I/O (17 pairs), 3.3 V only, plus 5 V, 3.3 V and ground |
| microSD, 4 LEDs, 4 keys, fan | the fan is a 2-wire type without speed control |

Pin names are listed in [Pinout.md](Pinout.md); the full circuit is in `hardware/XCKU5P-FMC_Schematic.pdf`.

## 4. First power-up and programming

1. Connect the USB Type-C debug port to the PC. It provides a JTAG cable and a serial port.
2. Connect the 12 V adapter and press the power switch. The DONE LED lights when the FPGA is configured.
3. Open **Vivado 2023.1 > Hardware Manager > Open target > Auto connect**.
4. Right-click `xcku5p` > **Program device**, select a `.bit` file (and the matching `.ltx` if there is one).

### Programming the QSPI flash

To keep a design after power-off, write its `.bin` file to the flash. In Hardware Manager choose **Add configuration memory device**, part `mx25u51245g-spi-x1_x2_x4`, or use the command line (adjust the install path):

    C:\Xilinx\Vitis\2023.1\bin\program_flash -f <design>.bin -offset 0 -flash_type mx25u51245g-spi-x1_x2_x4

Power-cycle the board afterwards.

## 5. Examples

| Folder | What it does | How to check |
|---|---|---|
| `01_LED` | running light | the four LEDs light in sequence |
| `02_key_led` | key debounce | each press of the key on pin K10 toggles the LED on pin H9; the key on K9 is reset |
| `03_PLL` | clocking wizard from the 200 MHz differential clock | observe with the ILA (`.ltx`) |
| `04_UART` | serial loopback | 115200 baud, 8N1: typed characters are echoed |
| `05_SD_card` | writes one sector, reads it back (see below) | insert a microSD card; the LEDs show the data read back; inspect with the ILA |
| `06_DDR_AXI` | DDR4 read/write test through AXI (see below) | the calibration-done LED (pin H11) lights and the error LED (pin G11) stays off |
| `08_IBERT` | GTY bit-error and eye-scan test | see below |
| `10_PCIE_XDMA` | PCIe XDMA endpoint | see below |
| `11_PCIE_XDMA_rw_memory` | host reads and writes board memory over XDMA | see below |
| `12_PCIE_XDMA_GPIO` | host controls GPIO over XDMA | see below |
| `13_IMX415_FH1159` | IMX415 camera to HDMI (4K) with MicroBlaze | needs the camera and the FH1159 card |

### SD card and DDR4 (`05_SD_card`, `06_DDR_AXI`)

The SD card SPI driver modules (`spi_master.v`, `sd_card_top.v`, `sd_card_cmd.v`, `sd_card_sec_read_write.v`) in `05_SD_card` and the DDR memory test module (`mem_test.v`) in `06_DDR_AXI` are third-party code and are not included in this repository. Supply your own implementation when rebuilding from source; the prebuilt `.bit` files in Releases can be used directly.

### Transceiver eye scan (IBERT)

1. Fit a QSFP28 module with fibre loopback (and, for the FMC lanes, an FMC loopback card).
2. Program `08_IBERT/qsfp28/` (4 links) or `08_IBERT/12_links/` (QSFP28 and FMC lanes) together with its `.ltx`.
3. In Hardware Manager open **Serial I/O Links > Auto-detect links**. Without the FMC loopback card only the four QSFP28 links connect.
4. Create a scan on each link to view the eye diagram.

### PCIe examples

1. Write the example's `.bin` to the QSPI flash, then fit the board in a PCIe slot (or a Thunderbolt expansion dock) with the PC powered off.
2. Start the PC. The device appears as a Xilinx PCI Express device.
3. Install the AMD XDMA driver. AMD publishes the driver sources for Linux and Windows at <https://github.com/Xilinx/dma_ip_drivers>; its test programs transfer data to and from the board.

Windows requires a signed driver, or test-signing mode, to load a driver you build yourself.

### Camera to HDMI (`13_IMX415_FH1159`)

Connect the IMX415 camera to the MIPI connector (cable contacts facing up) and the FH1159 HDMI card to the FMC connector. Program the bitstream from the release, then run `KU5P_FH1159.elf` on the MicroBlaze from Vitis 2023.1, or write `IMX415_FH1159_TOP_spi4_boot.bin` to the flash. The design uses AMD HDMI subsystem IP: rebuilding it needs an AMD licence for that IP (an evaluation licence produces a time-limited bitstream). In addition, the image crop module (`Image_Crop_IP.v`) is third-party code and is not included in this repository; supply your own implementation when rebuilding from source, or use the prebuilt `.bit` in Releases directly.

## 6. Rebuilding from source

1. Open the `.xpr` file in `vivado/<example>/Project/` with Vivado 2023.1.
2. If Vivado reports locked or out-of-date IP, upgrade it and generate the output products.
3. Run synthesis, implementation and bitstream generation.

Several examples use third-party modules whose source is not included in this repository and must be supplied before rebuilding (the prebuilt `.bit` files in Releases can be used directly): the SD card SPI driver (`spi_master.v`, `sd_card_top.v`, `sd_card_cmd.v`, `sd_card_sec_read_write.v`) in `05_SD_card`, the DDR test module (`mem_test.v`) in `06_DDR_AXI`, the interrupt IP in `10_PCIE_XDMA`–`12_PCIE_XDMA_GPIO` (see `third_party_ip/03_ip/uixdmairq/README.md`), and the image crop module (`Image_Crop_IP.v`) in `13_IMX415_FH1159`. For `13_IMX415_FH1159`, after rebuilding the hardware export `.xsa`, create a Vitis 2023.1 bare-metal MicroBlaze application from the sources in `Vitis/src`, and place the resulting `KU5P_FH1159.elf` in a `Build/` folder next to `Project/` (the copy in the release can be used as is).

## 7. Support

- Product page: <https://opensourcesdrlab.com/products/opensourcesdrlab-ku5p-fpga-development-board-xcku5p-fmc-hpc-qsfp28-100g-optical-port-pcie30>
- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>

<!-- ossl:footer -->
---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
<!-- /ossl:footer -->
