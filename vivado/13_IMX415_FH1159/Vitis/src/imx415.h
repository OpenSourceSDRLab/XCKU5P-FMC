#ifndef __IMX415_H__
#define __IMX415_H__
#include <stdio.h>
//#include <unistd.h>
#include "sleep.h"

#include "xil_types.h"
#include "xparameters.h"
#include "xiic.h"
#include "xil_cache.h"

#define IIC_DEVICE_ID 		XPAR_AXI_IIC_1_DEVICE_ID
#define IMX415_I2C_ADDR 	0x1A
#define IIC_BASE_ADDRESS	XPAR_AXI_IIC_1_BASEADDR
#define SEQUENCE_END	     0xFFFF

struct reginfo
{
    u16 reg;
    u8 val;
};

int sensor_init(void);

#endif
