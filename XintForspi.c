
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "DSP2833x_OSC.h"   // DSP2833x Include File

#include "XintForspi.h"

//GPIO FOR SPI
void InitSpiaGpio()   // FPGA
{

   EALLOW;
/* Enable internal pull-up for the selected pins */
// Pull-ups can be enabled or disabled by the user.  
// This will enable the pullups for the specified pins.
// Comment out other unwanted lines.

//    GpioCtrlRegs.GPAPUD.bit.GPIO16 = 0;   // Enable pull-up on GPIO16 (SPISIMOA)
//    GpioCtrlRegs.GPAPUD.bit.GPIO17 = 0;   // Enable pull-up on GPIO17 (SPISOMIA)
//    GpioCtrlRegs.GPAPUD.bit.GPIO18 = 0;   // Enable pull-up on GPIO18 (SPICLKA)
//    GpioCtrlRegs.GPAPUD.bit.GPIO19 = 0;   // Enable pull-up on GPIO19 (SPISTEA)


    GpioCtrlRegs.GPBPUD.bit.GPIO54 = 0;   // Enable pull-up on GPIO54 (SPISIMOA)
    GpioCtrlRegs.GPBPUD.bit.GPIO55 = 0;   // Enable pull-up on GPIO55 (SPISOMIA)
    GpioCtrlRegs.GPBPUD.bit.GPIO56 = 0;   // Enable pull-up on GPIO56 (SPICLKA)
    GpioCtrlRegs.GPBPUD.bit.GPIO57 = 0;   // Enable pull-up on GPIO57 (SPISTEA)

/* Set qualification for selected pins to asynch only */
// This will select asynch (no qualification) for the selected pins.
// Comment out other unwanted lines.

//    GpioCtrlRegs.GPAQSEL2.bit.GPIO16 = 3; // Asynch input GPIO16 (SPISIMOA)
//    GpioCtrlRegs.GPAQSEL2.bit.GPIO17 = 3; // Asynch input GPIO17 (SPISOMIA)
//    GpioCtrlRegs.GPAQSEL2.bit.GPIO18 = 3; // Asynch input GPIO18 (SPICLKA)
//    GpioCtrlRegs.GPAQSEL2.bit.GPIO19 = 3; // Asynch input GPIO19 (SPISTEA)

    GpioCtrlRegs.GPBQSEL2.bit.GPIO54 = 3; // asynch input 
    GpioCtrlRegs.GPBQSEL2.bit.GPIO55 = 3; // Asynch input 
    GpioCtrlRegs.GPBQSEL2.bit.GPIO56 = 3; // Asynch input 
    GpioCtrlRegs.GPBQSEL2.bit.GPIO57 = 3; // Asynch input 

    
/* Configure SPI-A pins using GPIO regs*/
// This specifies which of the possible GPIO pins will be SPI functional pins.
// Comment out other unwanted lines.

//    GpioCtrlRegs.GPAMUX2.bit.GPIO16 = 1; // Configure GPIO16 as SPISIMOA
//    GpioCtrlRegs.GPAMUX2.bit.GPIO17 = 1; // Configure GPIO17 as SPISOMIA
//    GpioCtrlRegs.GPAMUX2.bit.GPIO18 = 1; // Configure GPIO18 as SPICLKA
//    GpioCtrlRegs.GPAMUX2.bit.GPIO19 = 1; // Configure GPIO19 as SPISTEA

    GpioCtrlRegs.GPBMUX2.bit.GPIO54 = 1; // Configure GPIO54 as SPISIMOA
    GpioCtrlRegs.GPBMUX2.bit.GPIO55 = 1; // Configure GPIO55 as SPISOMIA
    GpioCtrlRegs.GPBMUX2.bit.GPIO56 = 1; // Configure GPIO56 as SPICLKA
    GpioCtrlRegs.GPBMUX2.bit.GPIO57 = 1; // Configure GPIO57 as SPISTEA

    EDIS;
}


//SPIB------MSB---------初始化FPGA读写程序---------------------------------------------
//SPICCR.6 =0, SPICTL.3 = 1; rising edge with delay
//SPI CONFIG
void spi_fifo_init() //FPGA READ/WRITE
{
// Initialize SPI FIFO registers
   SpiaRegs.SPICCR.bit.SPISWRESET=0; // Reset SPI

   SpiaRegs.SPICCR.all=0x0007;			//8-bit,no_loopback mode //0x001F;       //16-bit character, Loopback mode
   //SpiaRegs.SPICCR.bit.CLKPOLARITY = 1; //falling edge
   SpiaRegs.SPICTL.all=0x0017;   		//Interrupt enabled, Master/Slave XMIT enabled
   SpiaRegs.SPICTL.bit.CLK_PHASE = 0;
   SpiaRegs.SPISTS.all=0x0000;
   SpiaRegs.SPIBRR=0x0004;	//0x0003;				//Baud = LSPCLK/(SPIBRR+1)=37.5M/(3+1)=9.375Mhz. 0x0063;           // Baud rate
   SpiaRegs.SPIFFTX.all=0xC02F;	//0xC030;	//0xC028;  	// Enable FIFO's, set TX FIFO level to 8
   SpiaRegs.SPIFFRX.all=0x002F;	//0x0030;	//0x0028;  	// Set RX FIFO level to 8
   SpiaRegs.SPIFFCT.all=0x01;			//延迟1个serial clocks,//0x00;		//不延迟
   SpiaRegs.SPIPRI.all=0x0010;			//自由状态，仿真时不停止

   SpiaRegs.SPICCR.bit.SPISWRESET=1;  // Enable SPI

   SpiaRegs.SPIFFTX.bit.TXFIFO=1;		//启动传送
   SpiaRegs.SPIFFRX.bit.RXFIFORESET=1;	//启动接收
}
//XINT  FOR SPI
void InitializeXintForspi(void)  // FPGA INT
{
	EALLOW;
	//spi申请 req
	GpioCtrlRegs.GPBMUX2.bit.GPIO58 = 0;  //Set as GPIO function
	GpioCtrlRegs.GPBDIR.bit.GPIO58 = 0;	  //GPIO58 Inputs
    GpioCtrlRegs.GPBPUD.bit.GPIO58 = 0;   // Enable pull-up on GPIO58 
	GpioCtrlRegs.GPBQSEL2.bit.GPIO58 = 3; //Set qualification for selected pin58 采样
	GpioIntRegs.GPIOXINT3SEL.bit.GPIOSEL = 0x1a;	//26 即 选 GPIO58 为 XINT3 的 中 断 源 (FPGA 请求 )
    
	//Fpga Reset
	GpioCtrlRegs.GPBMUX2.bit.GPIO59 = 0;  //Set as GPIO function
	GpioCtrlRegs.GPBDIR.bit.GPIO59 = 1;	  //GPIO59 Outputs
	FPGA_RESET();	

	//Fpga_succed	数据发送正确标志
	GpioCtrlRegs.GPBMUX2.bit.GPIO60 = 0;  //Set as GPIO function
	GpioCtrlRegs.GPBDIR.bit.GPIO60 = 0;	  //GPIO60 Outputs
    GpioCtrlRegs.GPBPUD.bit.GPIO60 = 0;   // Enable pull-up on GPIO60 
	GpioCtrlRegs.GPBQSEL2.bit.GPIO60 = 3; //Set qualification for selected pin60 采样


	EDIS;


}
