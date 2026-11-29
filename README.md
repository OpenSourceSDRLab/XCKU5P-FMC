<p><a href="https://www.opensourcesdrlab.com"><img src="images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# XCKU5P-FMC

Schematic, pin assignment, Vivado example designs and prebuilt files for the **OpenSourceSDRLab KU5P FPGA Development Board**: an AMD Kintex UltraScale+ XCKU5P card with FMC HPC, QSFP28, PCIe 3.0 x4, DDR4, Gigabit Ethernet and MIPI CSI.

<p align="center">
  <img src="images/XCKU5P-FMC-main.jpg" alt="XCKU5P-FMC" width="45%">
  <img src="images/XCKU5P-FMC-angle.jpg" alt="XCKU5P-FMC, angled view" width="45%">
</p>

## Product link

<https://opensourcesdrlab.com/products/opensourcesdrlab-ku5p-fpga-development-board-xcku5p-fmc-hpc-qsfp28-100g-optical-port-pcie30>

> The XCKU5P on this board is a second-hand (previously used) FPGA, as stated on the product page.

## About the board

<p align="center"><img src="images/XCKU5P-FMC-connectors.jpg" alt="XCKU5P-FMC connectors" width="80%"></p>

- FPGA: AMD Kintex UltraScale+ **XCKU5P-2FFVB676I**
- Memory: 2 GB **DDR4** (2 × MT40A512M16LY-062E, 32-bit), 512 Mbit **QSPI flash** (MX25U51245G), microSD slot
- High-speed: **QSFP28** (4 × 25 Gb/s), **PCIe 3.0 x4** edge connector (x8 mechanical), **FMC HPC** with 34 LA pairs and 8 GTY lanes (VADJ 1.8 V by default)
- Other I/O: **Gigabit Ethernet** (RTL8211F, RGMII), **MIPI CSI** 4-lane camera connector, 40-pin 2.54 mm header (34 I/O, 3.3 V), 4 LEDs, 4 keys
- Debug: on-board **JTAG + UART** (FT2232HQ) on USB Type-C
- Power: 12 V DC (10–14 V) with push switch, or from the PCIe slot; size 131.06 × 107.62 × 39.5 mm
- Tool version: **Vivado / Vitis 2023.1**

> **Important:** do **not** use Vivado 2023.2 or later with this board. The MX25U51245G flash is not supported correctly by those versions and can end up write-protected.

## Quick start

1. Connect the USB Type-C debug port to your PC and power the board from the 12 V adapter.
2. Download `XCKU5P-FMC_prebuilt_Vivado2023.1.zip` from the [Releases](../../releases) page.
3. In the Vivado 2023.1 Hardware Manager, program `01_LED/xcku5p_led_top.bit`: the four LEDs run in sequence.

The full steps (flash programming, DDR4, SD card, transceiver eye scan, PCIe and camera examples) are in the **[Quick Start Guide](docs/Quick-Start-Guide.md)** ([PDF](docs/Quick-Start-Guide.pdf)).

## Repository layout

| Path | Contents |
|---|---|
| `hardware/` | Schematic and placement/dimension drawing (PDF), pin assignment and FMC / header trace lengths (`.xlsx`) |
| `vivado/01_LED` … `vivado/06_DDR_AXI` | LED, key, PLL, UART, SD card and DDR4 (AXI) examples (see note below) |
| `vivado/08_IBERT` | GTY IBERT eye-scan projects (QSFP28, and 12 links with an FMC loopback card) |
| `vivado/10_PCIE_XDMA` … `vivado/12_PCIE_XDMA_GPIO` | PCIe XDMA examples (see note below) |
| `vivado/13_IMX415_FH1159` | IMX415 camera to HDMI 4K design with MicroBlaze application; needs an FH1159 HDMI FMC daughter card (see note below) |
| `docs/` | Quick Start Guide (Markdown and PDF), pin tables ([Pinout.md](docs/Pinout.md)) |
| `images/` | Product photos |

Several examples omit third-party modules whose source is not included in this repository: the SD card SPI driver (`spi_master.v`, `sd_card_top.v`, `sd_card_cmd.v`, `sd_card_sec_read_write.v`) in `05_SD_card`, the DDR memory test module (`mem_test.v`) in `06_DDR_AXI`, the interrupt IP (`uixdmairq`, see `third_party_ip/03_ip/uixdmairq/README.md`) in the PCIe examples, and the image crop module (`Image_Crop_IP.v`) in `13_IMX415_FH1159`. Supply your own implementation when rebuilding from source; the prebuilt `.bit` files in Releases can be used directly.

## Downloads (Releases)

Large files are attached to the [Releases](../../releases) page instead of being stored in the repository:

| File | Contents |
|---|---|
| `XCKU5P-FMC_prebuilt_Vivado2023.1.zip` | Bitstreams, flash images, debug probes and the camera application for the examples |
| `SHA256SUMS.txt` | SHA-256 checksums of the files above |

Check a download with `shasum -a 256 -c SHA256SUMS.txt` (macOS / Linux) or `certutil -hashfile <file> SHA256` (Windows).

## Licence

Files created by OpenSourceSDRLab are released under the [Apache License 2.0](LICENSE). The example designs also contain code from AMD/Xilinx and other authors, which remains under its own terms; see [NOTICE.md](NOTICE.md).

## Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>
- Blog and user manuals: <https://blog.opensourcesdrlab.com>

---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
