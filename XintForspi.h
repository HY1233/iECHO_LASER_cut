
#ifndef XINTFORSPI_H
#define XINTFORSPI_H

//¸´Î»FPGA
#define FPGA_RESET()	GpioDataRegs.GPBDAT.bit.GPIO59 = 1	 
#define	FPGA_BEGIN()	GpioDataRegs.GPBDAT.bit.GPIO59 = 0


#endif

