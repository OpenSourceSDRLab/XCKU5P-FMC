# uixdmairq IP (not included)

The block design of this example instantiates a small third-party helper IP,
`xilinx.com:user:uixdmairq:1.0`, which drives the XDMA user-interrupt request signals.
Its licence does not allow us to redistribute the source, so it is not part of this repository.

To rebuild the project, replace the IP in the block design with your own interrupt logic for the
`usr_irq_req` / `usr_irq_ack` ports of the AMD XDMA IP (see AMD PG195), or contact
support@opensourcesdrlab.com. The prebuilt bitstream for this example is attached to the
[Releases](https://github.com/OpenSourceSDRLab/XCKU5P-FMC/releases) page.
