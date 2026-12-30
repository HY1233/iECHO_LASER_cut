

#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "CutIOdef.h"
#include "type_def.h"
#include "filecom.h"


#include "Display_cut.h"
#include  <ucos_ii.h>
#include <bsp.h>


//---------------------------------------

extern volatile struct DSPIOstatus_var DspIOBlock;
extern int MainBoardNo;
extern int CBoardStrToInt(unsigned char *str);  // 将 CBoard 收到的 字符 转换 为 int


//---------------------------
extern void DELAY_US(unsigned long us);  // DELAY LINE Delay Line
extern unsigned int crc_byte(unsigned int lastcrc,unsigned char datax);
extern unsigned char crcchk(unsigned char *str);


//------------SPI_SDO 选择线, BK3 与 以前的 BK,TK,BKL-------
//int GetSDO(void) { return 0; }
int GetSDO(void)
{
	int nRet;
	if(MainBoardNo) nRet = SPI_SDO2; // 新主板有 CAN, 采用未用 口 GPIO11做 SDO 即 XIN12 ,  XIN10 做 GLK_PWM
	else			nRet = SPI_SDO1;	 // 无 CAN, 用 XIN9 SDO
	return nRet;

}


//------------------------------------------------------------------------------
/////////////////////////////
//contorl areawind code
//----------------------------
void spi_delay(unsigned int x)
{
	unsigned int i;
	for(i=0; i<x ; i++);

}

void SPICLKLOW(void)
{
	//DisableInterrupt;
	SPI_CLK0 = 1; 	DspIOBlock.X008 = 0;
	//EnableInterrupt;
}
void SPICLKHIGH(void)
{
	//DisableInterrupt;
	SPI_CLK1 = 1; 	DspIOBlock.X008 = 1;
	//EnableInterrupt;
}

void SPISELSB(void)  // OLD XO11, NEW XO23
{
	//ESTOP0;
	if(MainBoardNo == 0)	// 旧板
	{ SPI_SSB0 = 1;	DspIOBlock.X011 = 0;}
	else // 新板
	{ SPI_SSB0A = 1;	DspIOBlock.X023 = 0;}
}
void SPIUNSELSB(void) // OLD XO11, NEW XO23
{
	if(MainBoardNo == 0)	// 旧板
	{ SPI_SSB1 = 1;		DspIOBlock.X011 = 1;}
	else // new
	{ SPI_SSB1A = 1;	DspIOBlock.X023 = 1;}
}
void SPISDA0(void) // 清 0
{
	SPI_SDA0 = 1;	DspIOBlock.X009 = 0;
}
void SPISDA1(void)  //置 1
{
	SPI_SDA1 = 1;	DspIOBlock.X009 = 1;
}
//--------------
//c board receive programe 气域接收程序
#define SPI_QIYUDELAY  40 //15 = 2.5us 5us/bit	//30	//60
int CrevDly = 100; // 100us

void LaserSendClock(U16 cx,U16 *prec) // 8bit clk, send cx, receive prec
{
	U16 rec;
	//-------------------
	//ESTOP0;
	rec = 0;
	//-------bit 7------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;

	//-------bit 6------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 5------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 4------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 3------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 2------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 1------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 0------------
	spi_delay(SPI_QIYUDELAY/2); //spi_delay(100);
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;

	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	SPISDA0();

	*prec = rec;

}

int LaserPLSwideSetA(U16 plswide) // 设置 脉宽
{

	U16 cx;
	U16 rec;
	CPU_SR_ALLOC();

	//ESTOP0;
	//------- 准备 -----------
	SPICLKLOW();	//SPI_CLK = 0;
	SPISELSB();		//选中
	DELAY_US(30); // 等 30us

	//-------------------------
	DisableInterrupt;

	//---------先发 送 侦头  0xA5-----------------
	cx = 0xA5;
	LaserSendClock(cx,&rec);
	//ESTOP0;
	//-------发送命令字 0x01-----------------
	cx = 0x01;
	LaserSendClock(cx,&rec);
	//if(rec != 0xA5)  { ESTOP0; goto FailOut; }// 返回失败
	//ESTOP0;
	//-------发送 高8 位-----------------
	cx = (plswide>>8)&0x0FF;
	LaserSendClock(cx,&rec);
	if(rec != 0x00)  { ESTOP0; goto FailOut; }// 返回失败

	//-------发送 低8 位-----------------
	cx = (plswide>>0)&0x0FF;
	LaserSendClock(cx,&rec);
	if(rec != 0x00)  { ESTOP0; goto FailOut; }// 返回失败

	//-------------恢复-------------
	spi_delay(SPI_QIYUDELAY); // 20us;
	SPIUNSELSB();	//spi复位
	DELAY_US(SPI_QIYUDELAY); //(10);
	EnableInterrupt;
	return true;

FailOut:	// 返回失败
	SPIUNSELSB();	//spi复位
	DELAY_US(SPI_QIYUDELAY); //(10);
	EnableInterrupt;
	return false;

}

int LaserPLSwideSet(U16 plswide) // 设置 脉宽
{
	int i = 0;
	int nRet; // = LaserPLSwideSetA(plswide);
	ESTOP0;
	do{
		i++;
		nRet = LaserPLSwideSetA(plswide);
		if(nRet != true)  DELAY_US(100000);  // 100ms后再通信
		if(i > 10)  return LASERCOMERR; // 激光通信出错

		//ESTOP0;
	}while(nRet !=true );
	return SUCCEED;
}

//c board send programe
void SpiComm_send(unsigned char *cc)
{
	unsigned char cx = *cc;
	unsigned char rec;
	CPU_SR_ALLOC();

	SPICLKLOW();	//SPI_CLK = 0;
	SPISELSB();		//选中
	if((cx & 0x80) > 0) SPISDA1(); // 置 1
	else				SPISDA0();	// 清 0
	cx <<= 1;
	rec = 0;
	//-------bit 7------------
	DELAY_US(30); // 等 30us
	DisableInterrupt;
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 6------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 5------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 4------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 3------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 2------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 1------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 0------------
	if((cx & 0x80) > 0) SPISDA1();
	else				SPISDA0();
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY); //spi_delay(100);
	rec <<= 1;
	rec |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------------恢复-------------
	spi_delay(SPI_QIYUDELAY); // 20us;

	EnableInterrupt;
	SPIUNSELSB();	//spi复位
	DELAY_US(SPI_QIYUDELAY); //(10);
	*cc = rec;

}


unsigned char SpiComm_receive(void)
{
	CPU_SR_ALLOC();
	unsigned char cx;
	SPICLKLOW();	//SPI_CLK = 0;
	SPISELSB();	//
	SPISDA0();	//SPI_SDA0 = 1;   //SDA清0
	cx = 0;
	//-------bit 7------------
	DELAY_US(CrevDly);	//100US
	DisableInterrupt;
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 6------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 5------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 4------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 3------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 2------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 1------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------bit 0------------
	cx <<= 1;
	spi_delay(SPI_QIYUDELAY);
	//CLK HIGH
	SPICLKHIGH();	//SPI_CLK = 1;
	spi_delay(SPI_QIYUDELAY);
	cx |= SPI_SDO;
	//CLK LOW
	SPICLKLOW();	//SPI_CLK = 0;
	//-------------恢复-------------
	spi_delay(SPI_QIYUDELAY);

	EnableInterrupt;
	SPIUNSELSB();	//	//spi复
	//DELAY_US(100);
	return cx;

}


//0x23 -------
//0x32 -------
//0x41 -------缩小气域范围
//0x52 -------停
//命令
void CBoard_Cmd_send(unsigned char cmd,unsigned int datano)
{
	unsigned char cc;
	unsigned int crcx;
	cc = SOH;
	crcx = 0;
	SpiComm_send(&cc); //通信开始
	//高4位
	cc = ((cmd>>4)&0x0f);  //高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc?
	SpiComm_send(&cc);
	//低4位
	cc = (cmd&0x0f);  //低4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);
	//文开
	cc = STX;
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);	//报文开始
	//
	cc = ((datano>>12)&0x0f);  //高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);
	//低4
	cc = ((datano>>8)&0x0f);  //?位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);
	//高4位
	cc = ((datano>>4)&0x0f);  //高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);
	//低4
	cc = (datano&0x0f);  //低4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	crcx = crc_byte(crcx,cc);	//crc?
	SpiComm_send(&cc);
	//报文结束
	cc = ETX;
	crcx = crc_byte(crcx,cc);	//crc值
	SpiComm_send(&cc);	//报文结束
	//发crc值
	//H高4?
	cc = ((crcx>>12)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16ASCII
	else		cc += ('0'+7);
	SpiComm_send(&cc);
	//H低4位
	cc = ((crcx>>8)&0x0f);  //h低4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	SpiComm_send(&cc);
	//L高4位
	cc = ((crcx>>4)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	SpiComm_send(&cc);
	//L 4位
	cc = ((crcx>>0)&0x0f);  //h 4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	SpiComm_send(&cc);

}


unsigned int GetCBoardData_tsk(int cmd, unsigned int *data)
{
	unsigned char str[16];
	unsigned char i;

	CBoard_Cmd_send(cmd,0); //GetQData  
	for(i=0;i<16;i++)
		str[i] = 0;
	OSTimeDly(10);  //等20ms
	//--------head end check------------
	str[0] = SpiComm_receive();
	if((str[0] != STX))	return FALSE; // && (str[0] != SOH))
	
	//------ 数据 接收 --------
	for(i=1;i<11;i++)
	{
		//OSTimeDly(1);	// 等待 2ms 
		str[i] = SpiComm_receive();
	}
	str[i] = 0;

	//-----------TSK CBOARD-----crc ---------------
	if(!crcchk(str)) 
	{	
		return FALSE;	//crc失败返回失败
	}
	*data = CBoardStrToInt(str);
	return TRUE;

}


