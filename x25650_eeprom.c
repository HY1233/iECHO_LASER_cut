
//2010年8月17 WYJ建
//#include "typedef_file.h"
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "DSP2833x_OSC.h"   // DSP2833x Examples Include File
#include "ShowMessage.h"
#include "include\extern_virtual_main.h"
#include "kory_COMMAND.h"

//--------------------------------------
extern int DintCnt;	//interrupt count

//-----------------------------
extern void ShowError(unsigned int Sort,unsigned int no);

//--------------------------

extern  int  temp_parabytecount,write_para_byte_count;


//-------------------local function------------------------
//unsigned int MC_SPIIn(bool bFromXram);
//void MC_SPIOut(unsigned int,bool bToXram,bool bE2promContinueWrite ); //SPI口输出一个字节数据

//---------------------------------------------------------------------------
// MCBSP_INIT_DELAY determines the amount of CPU cycles in the 2 sample rate
// generator (SRG) cycles required for the Mcbsp initialization routine.
// MCBSP_CLKG_DELAY determines the amount of CPU cycles in the 2 clock
// generator (CLKG) cycles required for the Mcbsp initialization routine.
// For the functions defined in Mcbsp.c, MCBSP_INIT_DELAY and MCBSP_CLKG_DELAY
// are based off of either a 150 MHz SYSCLKOUT (default) or a 100 MHz SYSCLKOUT.
//
// CPU_FRQ_100MHZ and CPU_FRQ_150MHZ are defined in DSP2833x_OSC.h
//---------------------------------------------------------------------------

#if CPU_FRQ_150MHZ                                          // For 150 MHz SYSCLKOUT(default)
  #define CPU_SPD              150E6
  #define MCBSP_SRG_FREQ       CPU_SPD/4                    // SRG input is LSPCLK (SYSCLKOUT/4) 
#endif
#if CPU_FRQ_100MHZ                                          // For 100 MHz SYSCLKOUT
  #define CPU_SPD              100E6
  #define MCBSP_SRG_FREQ       CPU_SPD/4                    // SRG input is LSPCLK (SYSCLKOUT/4) 
#endif

#define CLKGDV_VAL           80	//36	//1     //设为约1Mhz波特率
#define MCBSP_INIT_DELAY     2*(CPU_SPD/MCBSP_SRG_FREQ)                  // # of CPU cycles in 2 SRG cycles-init delay
#define MCBSP_CLKG_DELAY     2*(CPU_SPD/(MCBSP_SRG_FREQ/(1+CLKGDV_VAL))) // # of CPU cycles in 2 CLKG cycles-init delay
//---------------------------------------------------------------------------
// InitMcbsp:
//---------------------------------------------------------------------------
// This function initializes the McBSP to a known state.
//
void delay_loop(void);		// Delay function used for SRG initialization
void clkg_delay_loop(void); // Delay function used for CLKG initialization


//void InitMcbsp(void)
//{
//	  InitMcbspb();
//}

//void InitMcbspb(void)
//{
//
//// McBSP-B register settings

//    McbspbRegs.SPCR2.all=0x0000;		// Reset FS generator, sample rate generator & transmitter
//	McbspbRegs.SPCR1.all=0x0000;		// Reset Receiver, Right justify word
//	McbspbRegs.SPCR1.bit.DLB = 0;	//1;       // Enable loopback mode for test. Comment out for normal McBSP transfer mode.
//
//	McbspbRegs.MFFINT.all=0x0;			// Disable all interrupts
//
  //  McbspbRegs.RCR2.all=0x0;			// Single-phase frame,8bit/frame, No companding	,No delay(Receive)
    //McbspbRegs.RCR1.all=0x0;			//1 word /frame, 8bit/word
//
  //  McbspbRegs.XCR2.all=0x0;			// Single-phase frame, 1 word/frame, No companding	(Transmit)
    //McbspbRegs.XCR1.all=0x0;
//
  //  McbspbRegs.SRGR2.bit.CLKSM = 1;		// CLKSM=1 (If SCLKME=0, i/p clock to SRG is LSPCLK)
//	McbspbRegs.SRGR2.bit.FPER = 31;		//每个同不位的宽度31+1=32CLKG; FPER = 32 CLKG periods
//
  //  McbspbRegs.SRGR1.bit.FWID = 1;		//0; //同步脉冲宽度位1+1=2位,FSG Frame Width = 1 CLKG period
    //McbspbRegs.SRGR1.bit.CLKGDV = CLKGDV_VAL;	// CLKG frequency = LSPCLK/(CLKGDV+1)
//
//	McbspbRegs.PCR.bit.SCLKME = 0;		//wuyujie adds
  // 	McbspbRegs.PCR.bit.FSXM = 1;		// FSX generated internally, FSR derived from an external source
	//McbspbRegs.PCR.bit.CLKXM = 1;		// CLKX generated internally, CLKR derived from an external source
//    delay_loop();                // Wait at least 2 SRG clock cycles
//    McbspbRegs.SPCR2.bit.GRST=1; // Enable the sample rate generator
//	clkg_delay_loop();           // Wait at least 2 CLKG cycles
//	McbspbRegs.SPCR2.bit.XRST=1; // Release TX from Reset
//	McbspbRegs.SPCR1.bit.RRST=1; // Release RX from Reset
  //  McbspbRegs.SPCR2.bit.FRST=1; // Frame Sync Generator reset

//}

//void InitMcbspb8bit(void)
//{
//    McbspbRegs.RCR1.bit.RWDLEN1=0;     // 8-bit word
//    McbspbRegs.XCR1.bit.XWDLEN1=0;     // 8-bit word
//}


//-------------------McBSP_B TO SPIB  初始化eeprom程序------------------------------------

void mcbsp_init_dlb()
{

//*************** RESET MCBSP
   McbspbRegs.SPCR2.bit.FRST=0; // Frame Sync generator reset
   McbspbRegs.SPCR2.bit.GRST=0; // Sample Rate generator Reset
   McbspbRegs.SPCR2.bit.XRST=0; // Transmitter reset
   McbspbRegs.SPCR1.bit.RRST=0; // Receiver reset

//*************** Initialize McBSP Registers
// McBSP register settings for Digital loop back
   McbspbRegs.SPCR2.all=0x0200; // XRST =0
   //BIT15-12	RESERVED

   //BIT11-10	RESERVED
   //BIT9		FREE	=1
   //BIT8		SOFT
   
   //BIT7		FRST
   //BIT6		GRST
   //BIT5-4		XINTM

   //BIT3		XSYNCERR
   //BIT2		XEMPTY
   //BIT1		XRDY
   //BIT0		XRST
   McbspbRegs.SPCR1.all=0x1800;	//CLKSTP=11B,DLB disable,   0x8000; // RRST =0, DLB enabled
   //BIT15		DLB
   //BIT14-13	RJUST
   //BIT12		CLKSTP 	=1

   //BIT11		CLKSTP	=1
   //BIT10-8	RESERVED

   //BIT7		DXENA
   //BIT6		RESERVED
   //BIT5-4		RINTM

   //BIT3		RSYNCERR
   //BIT2		RFULL
   //BIT1		RRDY
   //BIT0		RRST
   McbspbRegs.RCR2.all=0x0001;  // RDATDLY = 1
   //BIT15		RPHASE
   //BIT14-12	RFRLEN2
   
   //BIT12-8	RFRLEN2
   
   //BIT7-5		RWDLEN2
   //BIT4		RCOMPAND

   //BIT3		RCOMPAND
   //BIT2		RFIG
   //BIT1-0		RDATDLY		=1		

   McbspbRegs.RCR1.all=0x0;
   //BIT15		RESERVED
   //BIT14-12	RFRLEN1
   
   //BIT12-8	RFRLEN1
   
   //BIT7-5		RWDLEN1
   //BIT4		RESERVED

   //BIT3-0		RESERVED

   McbspbRegs.XCR2.all=0x0001;  // XDATDLY = 1
   //BIT15		XPHASE
   //BIT14-12	XFRLEN2
   
   //BIT12-8	XFRLEN2
   
   //BIT7-5		XWDLEN2
   //BIT4		XCOMPAND

   //BIT3		XCOMPAND
   //BIT2		XFIG
   //BIT1-0		XDATDLY		

   McbspbRegs.XCR1.all=0x0;
   //BIT15		RESERVED
   //BIT14-12	XFRLEN1
   
   //BIT12-8	XFRLEN1
   
   //BIT7-5		XWDLEN1
   //BIT4		RESERVED

   //BIT3-0		RESERVED

   McbspbRegs.SRGR2.all=0X2001;	//0x3140;
	//bit15		GSYNC
	//BIT14		RESERVED
	//BIT13		CLKSM 	=1
	//BIT12		FSGM 	=0

	//BIT11-0	FPER 	=1
   McbspbRegs.SRGR1.all=0x0124;	//FWID=1,CLKGDV=0X24=36;// 0x010f;
   McbspbRegs.SRGR1.bit.CLKGDV = 36;  //36 1Mhz
   //BIT15-8	FWID	=1
   //BIT7-0		CLKGDV  =36
   McbspbRegs.MCR2.all=0x0;
   //BIT15-10	RESERVED
   //BIT9		XMCME
   //BIT8-7		XPBBLK
   //BIT6-5		XPABLK
   //BIT4-2		XCBLK
   //BIT1-0		XMCM
   McbspbRegs.MCR1.all=0x0;
   //BIT15-10	RESERVED
   //BIT9		RMCME
   //BIT8-7		RPBBLK
   //BIT6-5		RPABLK
   //BIT4-2		RCBLK
   //BIT1		RESERVED
   //BIT0		RMCM
   McbspbRegs.PCR.all=0X0A08;	//0x0A00;
   //BIT15-12	RESERVED=0

   //BIT11		FSXM	=1
   //BIT10		FSRM	
   //BIT9		CLKXM	=1
   //BIT8		CLKRM
   	
   //BIT7		SCLKME	=0
   //BIT6		RESERVED
   //BIT5		DXSTAT
   //BIT4		DRSTAT

   //BIT3		FSXP	=1
   //BIT2		FSRP	=0
   //BIT1		CLKXP	=0
   //BIT0		CLKRP	=0

  // McbspbRegs.MFFINT.bit.XINT = 1; // Enable Transmit Interrupts
  // McbspbRegs.MFFINT.bit.RINT = 1; // Enable Receive Interrupts

   
   McbspbRegs.SPCR1.bit.CLKSTP = 3;
   McbspbRegs.PCR.bit.CLKXP = 0;	//rising
   McbspbRegs.PCR.bit.CLKRP = 0;	//1;	//falling
   McbspbRegs.PCR.bit.CLKXM = 1;	//Master
   delay_loop();                   // Wait at least 2 SRG clock cycles

   McbspbRegs.PCR.bit.SCLKME = 0;
   McbspbRegs.SRGR2.bit.CLKSM = 1;
   McbspbRegs.PCR.bit.FSXM =1;
   McbspbRegs.SRGR2.bit.FSGM = 0;
   McbspbRegs.PCR.bit.FSXP = 1;
   McbspbRegs.RCR2.bit.RDATDLY = 1;
   McbspbRegs.XCR2.bit.XDATDLY = 1;
	

//************* Enable Sample rate generator
   McbspbRegs.SPCR2.bit.GRST=1;
   delay_loop();                   // Wait at least 2 SRG clock cycles

//************ Enable TX/RX unit
	clkg_delay_loop();           // Wait at least 2 CLKG cycles
   McbspbRegs.SPCR2.bit.XRST=1;
   McbspbRegs.SPCR1.bit.RRST=1;

//************ Frame Sync generator reset
   McbspbRegs.SPCR2.bit.FRST=1;
}

void InitMcbspbGpioTospiB(void)
{
    EALLOW;

	GpioCtrlRegs.GPAMUX2.bit.GPIO24 = 3;	// GPIO24 is MDXB pin (Comment as needed)
	GpioCtrlRegs.GPAMUX2.bit.GPIO25 = 3;	// GPIO25 is MDRB pin (Comment as needed)
	GpioCtrlRegs.GPAMUX2.bit.GPIO26 = 3;	// GPIO26 is MCLKXB pin (Comment as needed)
	GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 3;	//设为io,输出1或０ //3;	// GPIO27 is MFSXB pin (Comment as needed)
	//GpioCtrlRegs.GPADIR.bit.GPIO27  = 1;	//设为输出口

	GpioCtrlRegs.GPAPUD.bit.GPIO24 = 0;	    // Enable pull-up on GPIO24 (MDXB) (Comment as needed)
	GpioCtrlRegs.GPAPUD.bit.GPIO25 = 0;	    // Enable pull-up on GPIO25 (MDRB) (Comment as needed)
	GpioCtrlRegs.GPAPUD.bit.GPIO26 = 0;	    // Enable pull-up on GPIO26 (MCLKXB) (Comment as needed)
	GpioCtrlRegs.GPAPUD.bit.GPIO27 = 0;	    // Enable pull-up on GPIO27 (MFSXB) (Comment as needed)

     GpioCtrlRegs.GPAQSEL2.bit.GPIO25 = 3;   // Asynch input GPIO25 (MDRB) (Comment as needed)
     GpioCtrlRegs.GPAQSEL2.bit.GPIO26 = 3;   // Asynch input GPIO26(MCLKXB) (Comment as needed)
     GpioCtrlRegs.GPAQSEL2.bit.GPIO27 = 3;   // Asynch input GPIO27 (MFSXB) (Comment as needed)


	EDIS;
}


//-------------------------------------------------------------
//	EPPROM 子程序
//-------------------------------------------------------------
//#define EnableEEPROM()  GpioDataRegs.GPADAT.bit.GPIO27  = 0
//#define DisableEEPROM() GpioDataRegs.GPADAT.bit.GPIO27  = 1

void EnableEEPROM(void)	//允许eeprom
{
	EALLOW;
	GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 0;	//io
	GpioCtrlRegs.GPADIR.bit.GPIO27  = 1;	//输出口
	EDIS;
	GpioDataRegs.GPADAT.bit.GPIO27  = 0;    //输出0
	US_DELAY(2);
}

void DisableEEPROM(void)  //禁止eeprom
{
	EALLOW;
	GpioCtrlRegs.GPAMUX2.bit.GPIO27 = 3;	//spi_cs;
	EDIS;
	//GpioDataRegs.GPADAT.bit.GPIO27  = 1;    //spi_cs 关闭 
	US_DELAY(3); //5US
}


//向eeprom写入一个字符
void IE_SPIOut(unsigned int SPIByte) 
{
	long cnt1 = 0;
	while(!McbspbRegs.SPCR2.bit.XRDY  )   //等空闲发送
	{
		cnt1 ++;
		if(cnt1 >= 50000) break; // 10 ms
	} 
	McbspbRegs.DXR1.all= SPIByte;		//查询方式发送
	US_DELAY(14);	//15					//等发送完成

}

//读eeprom一个字符
//返回eeprom的值
unsigned int IE_SPIIn(void)
{
	long cnt1= 0l;
	volatile unsigned int ByteSPIIn=0;
	
	for(cnt1 = 1;cnt1 < 40; cnt1++);
	if(McbspbRegs.SPCR1.bit.RRDY) ByteSPIIn = McbspbRegs.DRR1.all; //清0
	IE_SPIOut(0);	//发送时钟脉冲
	while(!McbspbRegs.SPCR1.bit.RRDY)
	{
		cnt1 ++;
		if(cnt1 >= 20000) break;  //1 ms
	} 
	ByteSPIIn=(unsigned int)McbspbRegs.DRR1.all ;  //查询方式读取
	return (ByteSPIIn);
}


/*******************************************************************************
					使能写操作
********************************************************************************/
void MC_EnWriteEEPROM(void)
{
	IE_SPIOut(0x0006);     //使能写操作
	US_DELAY(10);			//50US
}	
/*********************************************************************************
					设置EEPROM为不保护模式
*********************************************************************************/
void MC_NoProtectEEPROM(void)
{	
	IE_SPIOut(0x0001);
	IE_SPIOut(0x0000);   	//写状态字
	US_DELAY(10);
}
/*********************************************************************************
					读状态字					
********************************************************************************/

unsigned int MC_ReadStatusEEPROM(void)
{
	unsigned int u1;
	EnableEEPROM();
	IE_SPIOut(0x0005);
	US_DELAY(10);		//10US
	u1=IE_SPIIn();
	DisableEEPROM();
	return(u1);
}								
/*********************************************************************************
					初始化EEPROM
********************************************************************************/	
//不能在关闭中断中调用
int MC_InitEEPROM(void)
{
	unsigned int u2;
	unsigned int u1;
	bool nRet;
	CPU_SR_ALLOC();
	
	u1 = 0;
	nRet = SUCCEED;
	while(1)
	{
		u1++;
		DisableInterrupt;
		MC_EnWriteEEPROM();    
		US_DELAY(500);
		MC_NoProtectEEPROM();	//设置不保护模式
		US_DELAY(500);
		MC_EnWriteEEPROM();
		US_DELAY(500);	
		u2=MC_ReadStatusEEPROM();
		EnableInterrupt;
		if((u2&0x000e)==0x0002)
		{
			nRet = SUCCEED;
			break;				//读取状态字，设置成功则退出循环
		}
		nRet = EEPROMINIERROR;
		ShowError(EEPROM_INI_ERROR,u1);
		if(u1 == 3)	 break;	//最多3次，1s
		DELAY_US(500000);	//0.5s
    }
	return nRet;
}   

//------------------按地址写-----------------------
bool WriteEEPromByte(unsigned int Addr,unsigned int WordLow)
{
	volatile unsigned  int u2,u1;
	u1=u2=0;
	//等空闲
	while(u1!= 0x02)
	{
		u1=MC_ReadStatusEEPROM();
		if(u1== 0x02)  break;
		else if(u1 == 0)
		{
			MC_EnWriteEEPROM();    //允许写	
			break;
		}
		if( u2++ > 20 ) return 0;	//10ms后返回写不了
		//OSTimeDly(1);
		US_DELAY(500);	//500US
	}
	//写入
	EnableEEPROM();
	IE_SPIOut(0x0002);	//写命令
	IE_SPIOut((Addr>>8) & 0x00ff);	
	IE_SPIOut((Addr>>0) & 0x00ff);
	IE_SPIOut(WordLow);
	DisableEEPROM();
	return 1;	
}
//----------------按地址读-------------------------------
unsigned int ReadEEPromByte(unsigned int Addr)
{
	unsigned int uReturn;
	volatile unsigned  int u2,u1;
	u1=0x0ff;
	u2=0;
	while(u1 == 0x0FF)  //正在写周期,不能读
	{
		u1=MC_ReadStatusEEPROM();
		US_DELAY(500);	//500US
		if( u2++ > 20 ) break;	//10ms后直接读
	}
	EnableEEPROM();
	IE_SPIOut(0x0003);	//读命令
	IE_SPIOut((Addr>>8) & 0x00ff);
	IE_SPIOut((Addr>>0) & 0x00ff);
	uReturn = IE_SPIIn();
	DisableEEPROM();
	return uReturn;
}


void delay_loop(void)
{
    long      i;
    for (i = 0; i < MCBSP_INIT_DELAY; i++) {} //delay in McBsp init. must be at least 2 SRG cycles
}

void clkg_delay_loop(void)
{
    long      i;
    for (i = 0; i < MCBSP_CLKG_DELAY; i++) {} //delay in McBsp init. must be at least 2 SRG cycles
}


/********************************************************************************
			//SPI口输出一个字节数据
********************************************************************************/ 
//按地址写或读
int EEpromWriteOrRead(unsigned int *p,unsigned int Addr,bool bRead)
{
	int count=0;

	if(!bRead) //写
	{
		while(count++<3 &&!WriteEEPromByte(Addr,*p)); 	
	}
	else	//读
	{
		*p = ReadEEPromByte(Addr);
	}
	return 1;

}




