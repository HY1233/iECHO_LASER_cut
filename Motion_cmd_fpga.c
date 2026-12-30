
//2010年8月13 WYJ建
#include "type_def.h"
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "DSP2833x_OSC.h"   // DSP2833x Examples Include File

#include "wyj_queue.h"
#include "Fpga_data.h"

#include "Motion_cmd_fpga.h"
#include "CutIOdef.h"
#include "Motion_function.h"
#include "kory_COMMAND.h"
//---------------------------------

#include  <ucos_ii.h>
#include <uCOS_Display.h>
#include <bsp.h>

#include "KoryComm.h"
#include "ModBusEncode.h"
//--------------------------
extern int ctrbit[];
extern int bEnIntelligence;

//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒

//-------------------外部函数-----------------------
extern int Ki_z_change(int Dz);
extern void Ki_z_function(void);
extern int GetSDO(void);
extern void ErrorChkSave(int nRet); // 保存出错码 
extern int canRxHandler(int bCana);  // Only use in interrupt; 只 能 中断 调用 , 否则出错
extern void RotateZ_com_in_main(int datax);

//--------------added wy wuyj-------------
extern void SaveTestData(struct command_regs *p);  //测试用
//extern bool SVLineEndCompensate(void);
extern int ReadFlush_scic(void);
extern void ReadFlush_scib(void);
extern void ScibSendDataInInterrupt(const char *data);
extern void ShowMessageInterrupt(char * str);	//cnt<15 在中断中显示信息,
extern int  BarrierScan(void);		//障碍物检测扫描 
extern void WriteErrorcodeBuftoBuf(unsigned int ErrCode); //used in interrupt
//#define WriteErrCodeA WriteErrorcodeBuftoBuf
extern void AlarmScan(void);	//电机报警扫描 
extern void AlarmScan1(void);	//电机报警扫描 
extern void AlarmScan2(void);	//电机报警扫描 
extern void AlarmScan3(void);	//电机报警扫描 
extern void AlarmScan4(void);	//电机报警扫描 
extern void ClearAllMotorAlarm(void);
extern void SPISELSB(void);
extern void SPICLKHIGH(void);
extern void SPICLKLOW(void);
extern void SPIUNSELSB(void);
//void fpgaini(void);
//extern void startFpga(void);
//----------------extern varable-------
extern volatile struct Motionvar_block		MotionVarBlock;	 //运动变量块
extern volatile int sciprdt;
//extern unsigned short crc_ta[16];
//extern int DintCnt;	//interrupt count

//extern int bEnable_ki; //  刀 智 能
//extern int Ki_Z;
//----------------------------------------------
//volatile unsigned int crc;  //crc余试寄存器
volatile struct FPGADATA_var  FpgaDataBlock;
extern long LogicDataXY[3][203];

extern Uint16 RamfuncsLoadStart;
extern Uint16 RamfuncsLoadEnd;
extern Uint16 RamfuncsRunStart;

//#pragma CODE_SECTION(CRC16_calculata_q,"RamFuncs");
#pragma CODE_SECTION(crc_byte,"RamFuncs");
//#pragma CODE_SECTION(ReCalculateFpgaData_crc,"RamFuncs");
#pragma CODE_SECTION(convert,"RamFuncs");



extern 	void printf(const char * str);//向监视口显示信息,1次最多200字符
extern int bSignWait;
volatile I32 Encoder1_last,Encoder2_last,Encoder3_last;
volatile I32 Encoder4_last,Encoder5_last,Encoder6_last;
volatile bool bFpgaFull; 	//用于无队列发送时与FPGA同步
//volatile U16 timex,timey,timez,timeu,timev,timew;
//volatile U16 timetable;
volatile struct DSPIOstatus_var DspIOBlock;
volatile int NoFpgaINTtime;

char TxBufferInInterrupt[200];	//临时变量,中断中发送信息缓存
// only use in interrupt 
int FpgaWriteErrorCnt;
int FpgaReadErrorCnt; 
volatile int BadFpgaRead = 0;
volatile int BadFpgaWrite;


//---------读dsp IO值--------------------
void ReadDspIO(void)
{
	DspIOBlock.X005 =XO5;	// 刀 4 , GLK 为 压料盘 
	DspIOBlock.X006 =XO6;  //红光 
	DspIOBlock.X007 =XO7;
	DspIOBlock.X008 =XO8;
	DspIOBlock.X009 =XO9;
	DspIOBlock.X010 =XO10;
	DspIOBlock.X011 =XO11;	// CANRXA, 以前 SPI_SSB , SPI_SSB=XO24 = XO12
	DspIOBlock.X012 =XO12;  // CANTXA, 以前 MOTOR_SELECTOR  机头切换 , XO23 = XO11
	DspIOBlock.X013 =XO13;	// XO13 DSP 就绪信号 
	DspIOBlock.X014 =XO14;
	DspIOBlock.X015 =XO15;	//EK V 电机与 X1 连动 
	DspIOBlock.X016 =XO16;	//走料辅助电机
	DspIOBlock.X017 =XO17;
	DspIOBlock.X018 =XO18;
	DspIOBlock.X019 =XO19;
	DspIOBlock.X020 =XO20;
	DspIOBlock.X021 =XO21;  // GPIO34,  影响仿真,
	DspIOBlock.X022 =XO22;  // 再覆膜 
	DspIOBlock.X023 =XO23;  // new GPIO36 XO11 145
	DspIOBlock.X024 =XO24;  // new GPIO35 XO12 148

}


//------写dsp IO-------------
void WriteDspIO(void)
{
	U32 iodata,temp,setbitdata;
	
	iodata = GpioDataRegs.GPADAT.all;  // 0 -- 11 bits is input, bit12-->bit21 清 0 
	iodata &= 0xFFC00FFF;	//bit12~bit21 清0, ((u32)(~0x3FF)<<12);  //0,1,2,3,4,5,6,7 is input;8=CANBTX,9=PWM,10=CANBRX,11=SDO,12->21 is output, bit22,23=Txb,Rxb, 24,25,26,27 EEPROM, 28,29--dsp_Rxa,Txa,30,31--ADDr18,17
	temp = 0;
							 // (1L<<0)  对刀器 is input
							 // (1L<<1)  振动刀故障检测 is input
							 // (1L<<2)  障碍物检测口 is input
							 // (1L<<3)  光纤,自动测试落刀高度 (中断法), BK3对刀为查询法is input
							 // (1L<<4)  暂停键 (也可以是自动设备上的控制信号 ,停止信号(高电平停止) is input
							 // (1L<<5)  自动切割启动信号 (XK使用), 必须在自动状态下才有效 ,复位后为手动状态is input
							 // (1L<<6)  可重定义键值,默认压料气缸落下 is input
							 // (1L<<7)   机 头 检 测
							 // (1L<<8)  CANTXB(P96_92) //bit25=0 时SPI_SDO (GPIO8),旧板用is input
							 // (1L<<9)   GLK--振动刀速(PWM)输出口(P96_94) is input
							 // (1L<<10) CANRXB(P96_96)---P96_96以后悬空 is input
							 // (1L<<11) SPI_SDO,V2.0主板为空脚, V2.1及以后为 P96_92脚,以前的 SP_SDO的管脚 is input
	if(DspIOBlock.X005) temp |= (1L<<12);  	//12 刀4 或 吸气 或 压料盘
	if(DspIOBlock.X006) temp |= (1L<<13);	//13 红光
	if(DspIOBlock.X007) temp |= (1L<<14);	//14 反吹 
	if(DspIOBlock.X008) temp |= (1L<<15);	//15----SPI_CLK
	if(DspIOBlock.X009) temp |= (1L<<16);	//16----SPI_SDA
	if(DspIOBlock.X010) temp |= (1L<<17);	//17 振动刀开启 
	if(DspIOBlock.X011) temp |= (1L<<18);	//18----CANRXA, old is SPI_SSB
	if(DspIOBlock.X012) temp |= (1L<<19);	//19----CANTXA, old is Head select
	if(DspIOBlock.X013) temp |= (1L<<20);	//20 24v电源控制 
	if(DspIOBlock.X014) temp |= (1L<<21);	//21 切割完成信号 
	iodata |= temp;
	GpioDataRegs.GPADAT.all = iodata;

	// bit32(0)--Green led, bit33(1) red led, bit34(2)--辅助送料方向, bit35(3)---换 XO11, bit36(4)--换 XO12
	// bit37--Xram CE,bit38--Xram WE,bit39~bit47: Xram ADDR16,0,1,2,3,4,5,7
	// bit48(16)走料 毛毡送料纠偏; bit49(17)吸尘器(手动), Glk--->冰枪; bit50(18)---走料辅助电机
	// bit51(19)---压料电磁阀;     bit52(20)--主动轮刀,气动振动 ,GLK钻孔旋转, bit53(21)---气泵开 关 
	iodata = GpioDataRegs.GPBDAT.all;
	// 生成 清 0 位 
	setbitdata =(1L<<02)|
				(1L<<03)|
				(1L<<04)|
				(1L<<16)|
				(1L<<17)|
				(1L<<18)|
				(1L<<19)|
				(1L<<20)|
				(1L<<21)|
				(1L<<29);
	// 清 0 
	temp = 0;
	iodata &= (~setbitdata); // 清 0 需要的位 
							  //(1L<<00) 0-----Green led
							  //(1L<<01) 1-----red led
	if(DspIOBlock.X021) temp |= (1L<<02);  // 走 料 辅 助 电 机 
	if(DspIOBlock.X024) temp |= (1L<<03);  // XO12 GPIO35  --OUT24, new Head select
	if(DspIOBlock.X023) temp |= (1L<<04);  // X011 GPIO36  new SSB
	if(DspIOBlock.X022) temp |= (1L<<16);   //XO22 走料 毛毡送料纠偏。 SK,BK,TK振动刀降速， GLK---再覆膜 
	if(DspIOBlock.X015) temp |= (1L<<17);   //吸尘器(手动)  , Glk--->冰枪 
	if(DspIOBlock.X016) temp |= (1L<<18);   //走料辅助电机
	if(DspIOBlock.X017) temp |= (1L<<19);   //压料电磁阀 
	if(DspIOBlock.X018) temp |= (1L<<20);   //主动轮转刀,气动振动 ,GLK--钻孔起动
	if(DspIOBlock.X019) temp |= (1L<<21);   //气泵  0--->开气泵  1--->关气泵
							//  (1L<<22) GPIO54-----EEPROM  SI
							//  (1L<<23) GPIO55-----EEPROM  SO
							//  (1L<<24) GPIO56-----EEPROM  CLK
							//  (1L<<25) GPIO57-----EEPROM  CS
							//  (1L<<26) GPIO58-----FPGA->INTER 中断 (输入)
							//  (1L<<27) GPIO59-----FPGA->RESET
							//  (1L<<28) GPIO60-----FPGA->CHK_ERROR
	if(DspIOBlock.X020) temp |= (1L<<29);   //GPIO61 -- OUT20, MOTOR_SELECTOR2(4机头准备), 以前SK为红光,SC未用, HEAD SELECT 2
							//  (1L<<30) GPIO62-----PC RXC
							//  (1L<<31) GPIO63-----PC TXC
	iodata |= temp;
	GpioDataRegs.GPBDAT.all = iodata;

}


void SetTransmaterialVel(int nClass)
{
	switch(nClass)
	{
	case 0: // 1/4
		printf(" DecVel4 ");
		DspIOBlock.X018 = 1;	// 1/4
		DspIOBlock.X022 = 0;	// 1/2
		WriteDspIO();
		break;
	case 1: // 1/2
		printf(" DecVel2 ");
		DspIOBlock.X018 = 0;	// 1/4
		DspIOBlock.X022 = 1;	// 1/2
		WriteDspIO();
		break;
	default: // 1/1
		printf(" NormVel ");
		DspIOBlock.X018 = 0;	// 1/4
		DspIOBlock.X022 = 0;	// 1/2
		WriteDspIO();
		break;
	}
}


//--------------------------------------------------
//初始化FPGA输入数据
//--------------------------------------------------
//int Fpga_Aki_disable = 0;
void InitFPGAData(void)
{
	ClearAllMotorAlarm(); //清报警标志 
	//ClearFpgaError();
	FpgaWriteErrorCnt = 0;
	FpgaReadErrorCnt = 0;
	BadFpgaRead = 0;
	BadFpgaWrite = 0;
//	FpgaIni = 0;
	FpgaDataBlock.ConfigandIO.EmgFinishflags.all = 0;
	FpgaDataBlock.ConfigandIO.EncoderConfigX2U.all = 0;
	FpgaDataBlock.ConfigandIO.FpgaIOStatus.all = 0;
	FpgaDataBlock.ConfigandIO.Motor12Ctr.all = 0;
	FpgaDataBlock.ConfigandIO.Motor34Ctr.all = 0;
	FpgaDataBlock.ConfigandIO.Motor56Ctr.all = 0;
	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all = 0;
	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all = 0;
	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all = 0;
	FpgaDataBlock.FpgaError.all = 0;
	FpgaDataBlock.Roll.Encode1Roll = 0;
	FpgaDataBlock.Roll.Encode2Roll = 0;
	FpgaDataBlock.Roll.Encode3Roll = 0;
	FpgaDataBlock.Roll.Encode4Roll = 0;
	FpgaDataBlock.Roll.Encode5Roll = 0;
	FpgaDataBlock.Roll.Encode6Roll = 0;
	FpgaDataBlock.Value.Encode1Value = 0L;
	FpgaDataBlock.Value.Encode2Value = 0L;
	FpgaDataBlock.Value.Encode3Value = 0L;
	FpgaDataBlock.Value.Encode4Value = 0L;
	FpgaDataBlock.Value.Encode5Value = 0L;
	FpgaDataBlock.Value.Encode6Value = 0L;
	FpgaDataBlock.Version = 0;
	FpgaDataBlock.bValid = 0;
	Encoder1_last=Encoder2_last=Encoder3_last=0L;
	Encoder4_last=Encoder5_last=Encoder6_last=0L;	
	FpgaDataBlock.ErrX = 0;
	FpgaDataBlock.ErrY = 0;
	FpgaDataBlock.ErrZ = 0;
	FpgaDataBlock.ErrU = 0;
	FpgaDataBlock.ErrV = 0;
	FpgaDataBlock.ErrW = 0;
}


//----------------------------------------------------------------------------
//            CRC余式表 
//----------------------------------------------------------------------------
#pragma DATA_SECTION(CRC16Table,"Table_data");
const unsigned int CRC16Table[256]={
    0x0000, 0x1021, 0x2042, 0x3063, 0x4084, 0x50a5, 0x60c6, 0x70e7,
    0x8108, 0x9129, 0xa14a, 0xb16b, 0xc18c, 0xd1ad, 0xe1ce, 0xf1ef,
    0x1231, 0x0210, 0x3273, 0x2252, 0x52b5, 0x4294, 0x72f7, 0x62d6,
    0x9339, 0x8318, 0xb37b, 0xa35a, 0xd3bd, 0xc39c, 0xf3ff, 0xe3de,
    0x2462, 0x3443, 0x0420, 0x1401, 0x64e6, 0x74c7, 0x44a4, 0x5485,
    0xa56a, 0xb54b, 0x8528, 0x9509, 0xe5ee, 0xf5cf, 0xc5ac, 0xd58d,
    0x3653, 0x2672, 0x1611, 0x0630, 0x76d7, 0x66f6, 0x5695, 0x46b4,
    0xb75b, 0xa77a, 0x9719, 0x8738, 0xf7df, 0xe7fe, 0xd79d, 0xc7bc,
    0x48c4, 0x58e5, 0x6886, 0x78a7, 0x0840, 0x1861, 0x2802, 0x3823,
    0xc9cc, 0xd9ed, 0xe98e, 0xf9af, 0x8948, 0x9969, 0xa90a, 0xb92b,
    0x5af5, 0x4ad4, 0x7ab7, 0x6a96, 0x1a71, 0x0a50, 0x3a33, 0x2a12,
    0xdbfd, 0xcbdc, 0xfbbf, 0xeb9e, 0x9b79, 0x8b58, 0xbb3b, 0xab1a,
    0x6ca6, 0x7c87, 0x4ce4, 0x5cc5, 0x2c22, 0x3c03, 0x0c60, 0x1c41,
    0xedae, 0xfd8f, 0xcdec, 0xddcd, 0xad2a, 0xbd0b, 0x8d68, 0x9d49,
    0x7e97, 0x6eb6, 0x5ed5, 0x4ef4, 0x3e13, 0x2e32, 0x1e51, 0x0e70,
    0xff9f, 0xefbe, 0xdfdd, 0xcffc, 0xbf1b, 0xaf3a, 0x9f59, 0x8f78,
    0x9188, 0x81a9, 0xb1ca, 0xa1eb, 0xd10c, 0xc12d, 0xf14e, 0xe16f,
    0x1080, 0x00a1, 0x30c2, 0x20e3, 0x5004, 0x4025, 0x7046, 0x6067,
    0x83b9, 0x9398, 0xa3fb, 0xb3da, 0xc33d, 0xd31c, 0xe37f, 0xf35e,
    0x02b1, 0x1290, 0x22f3, 0x32d2, 0x4235, 0x5214, 0x6277, 0x7256,
    0xb5ea, 0xa5cb, 0x95a8, 0x8589, 0xf56e, 0xe54f, 0xd52c, 0xc50d,
    0x34e2, 0x24c3, 0x14a0, 0x0481, 0x7466, 0x6447, 0x5424, 0x4405,
    0xa7db, 0xb7fa, 0x8799, 0x97b8, 0xe75f, 0xf77e, 0xc71d, 0xd73c,
    0x26d3, 0x36f2, 0x0691, 0x16b0, 0x6657, 0x7676, 0x4615, 0x5634,
    0xd94c, 0xc96d, 0xf90e, 0xe92f, 0x99c8, 0x89e9, 0xb98a, 0xa9ab,
    0x5844, 0x4865, 0x7806, 0x6827, 0x18c0, 0x08e1, 0x3882, 0x28a3,
    0xcb7d, 0xdb5c, 0xeb3f, 0xfb1e, 0x8bf9, 0x9bd8, 0xabbb, 0xbb9a,
    0x4a75, 0x5a54, 0x6a37, 0x7a16, 0x0af1, 0x1ad0, 0x2ab3, 0x3a92,
    0xfd2e, 0xed0f, 0xdd6c, 0xcd4d, 0xbdaa, 0xad8b, 0x9de8, 0x8dc9,
    0x7c26, 0x6c07, 0x5c64, 0x4c45, 0x3ca2, 0x2c83, 0x1ce0, 0x0cc1,
    0xef1f, 0xff3e, 0xcf5d, 0xdf7c, 0xaf9b, 0xbfba, 0x8fd9, 0x9ff8,
    0x6e17, 0x7e36, 0x4e55, 0x5e74, 0x2e93, 0x3eb2, 0x0ed1, 0x1ef0
};


//********************************************************************************
//                    单字节crc求值子程序
//  lastcrc 上字节的 crc
//  返回加入本次后的crc
//********************************************************************************
unsigned int crc_byte(unsigned int lastcrc,unsigned char datax)
{
    unsigned int  crc16 = lastcrc;
    unsigned char crcregister;
	unsigned char data;
	//int i;

    crcregister = (unsigned int)crc16 >> 8;  // 高 8 位 
    crc16 *=256; //crc16 <<= 8;
	data = (unsigned char)(datax & 0x0ff);//1
    crc16 ^= CRC16Table[(crcregister ^ data) & 0x00ff];
 	
	return crc16;
}

/*************************************************************
    描    述：  CRC16校验查表子程序,速度快，占用空间大
    入口参数：  指向数组指针，校验字节个数
    出口参数：  16位CRC校验码
**************************************************************/
//14个连续字符求crc(接收用)
unsigned int CRC16_calculata_q(unsigned int *pstr,int len)
{
    unsigned int  crc16 = 0;
    //unsigned char crcregister;
	//unsigned char data;
	int i;
	//int len = 14;
	
	for(i=0;i<len;i++){
		crc16 = crc_byte(crc16,pstr[i]);
	    //crcregister = (unsigned int)crc16 >> 8;  // 高 8 位 
	    //crc16 *=256; //crc16 <<= 8;
		//data = (unsigned char)((pstr[i]) & 0x0ff);//1
	    //crc16 ^= CRC16Table[(crcregister ^ data) & 0x00ff];
 	}
	return crc16;
}



//--------------------类型转换函数---------------------------------------
void convert(struct command_regs1* pSource,struct command_regs* pTarget)
{
	pTarget->data[0] = (((pSource->CmdorOther.all)<<8) & 0x0FF00 );
	pTarget->data[1] = (((pSource->data1.all) >>8) & 0x0FF00); // 24
	pTarget->data[2] = (((pSource->data1.all) ) & 0x0FF00);		// 16
	pTarget->data[3] = (((pSource->data1.all) <<8) & 0x0FF00);	// 8
	pTarget->data[4] = (((pSource->data2.all) >>8) & 0x0FF00);
	pTarget->data[5] = (((pSource->data2.all) ) & 0x0FF00);
	pTarget->data[6] = (((pSource->data2.all) <<8) & 0x0FF00);    
	pTarget->data[7] = pSource->savepps ;
	pTarget->dt		 = pSource->dt;		           
		
	pTarget->data[0] = ((pTarget->data[0] ) | ((pTarget->data[0])>>8));	 
	pTarget->data[1] = ((pTarget->data[1] ) | ((pTarget->data[1])>>8));	          
	pTarget->data[2] = ((pTarget->data[2] ) | ((pTarget->data[2])>>8));	          
	pTarget->data[3] = ((pTarget->data[3] ) | ((pTarget->data[3])>>8));	          
	pTarget->data[4] = ((pTarget->data[4] ) | ((pTarget->data[4])>>8));	          
	pTarget->data[5] = ((pTarget->data[5] ) | ((pTarget->data[5])>>8));	          
	pTarget->data[6] = ((pTarget->data[6] ) | ((pTarget->data[6])>>8));	           

}


//-----------------运动控制命令转换成带crc的FPGA数据段------------------------

// 中 断 用 ( 纠 错 用 )
unsigned int ReCalculateFpgaData_crc(struct FPGAData_var *pcmd)
{
    //unsigned char 	crcregister;
	unsigned char 	chd[14];
	//unsigned char* 	pcrc=chd;
	
    unsigned int  	crc16 = 0;
	
	//取数2us
	//crc16 = 0;
 	chd[0] 	=(unsigned char) ((pcmd->Motioncmd1.data[0]) & 0x00ff);
	chd[1] 	=(unsigned char) ((pcmd->Motioncmd1.data[1]) & 0x00ff);
	chd[2] 	=(unsigned char) ((pcmd->Motioncmd1.data[2]) & 0x00ff);
	chd[3] 	=(unsigned char) ((pcmd->Motioncmd1.data[3]) & 0x00ff);
	chd[4] 	=(unsigned char) ((pcmd->Motioncmd1.data[4]) & 0x00ff);
	chd[5] 	=(unsigned char) ((pcmd->Motioncmd1.data[5]) & 0x00ff);
	chd[6] 	=(unsigned char) ((pcmd->Motioncmd1.data[6]) & 0x00ff);

 	chd[7] 	=(unsigned char) ((pcmd->Motioncmd2.data[0]) & 0x00ff);
	chd[8] 	=(unsigned char) ((pcmd->Motioncmd2.data[1]) & 0x00ff);
	chd[9] 	=(unsigned char) ((pcmd->Motioncmd2.data[2]) & 0x00ff);
	chd[10] =(unsigned char) ((pcmd->Motioncmd2.data[3]) & 0x00ff);
	chd[11] =(unsigned char) ((pcmd->Motioncmd2.data[4]) & 0x00ff);
	chd[12] =(unsigned char) ((pcmd->Motioncmd2.data[5]) & 0x00ff);
	chd[13] =(unsigned char) ((pcmd->Motioncmd2.data[6]) & 0x00ff);
	
	 crc16 = CRC16_calculata_q((unsigned int *)&chd[0],14);
	 ////1.
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];  //1 ^ 按位异或 
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];  //2
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//3
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//4
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//5
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//6
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//7
	////2.
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//8
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//9
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//10
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//11
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//12
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//13
     //crcregister = (unsigned int)crc16 >> 8;
     //crc16 *=256;	//<<= 8;
     //crc16 ^= CRC16Table[(crcregister ^ *pcrc) & 0x00ff];//14

	pcmd->crc = crc16;
    return crc16;
}

//only use in interrupt
void writezero(void)
{
	int i;
	int data;
	data = 0x0000;	//0x0FFFF;
	for(i=0; i<16 ; i++) //发送 16 个 FF
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data;				//发送
	}
}

#define FPGAREAD  1
#define FPGAWRITE 0
//fpga 主动同步
//only use in interrupt
void synfpga(bool bRead)  //还不能重新同步, 仅仅显示而已 
{
	const char *pc;
	//int data;

	const char pc1[9]="SynFpWr ";
	const char pc2[9]="SynFpRd ";
	if(bRead)	pc = pc2;
	else		pc = pc1;
	ScibSendDataInInterrupt(pc);  //显示 
	
	//同步 
	if(bEnFpgaSny)
	{
		//int i;
		//for(i=0; i<16 ; i++)
		//{
		//	while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		//	SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		//	SpiaRegs.SPITXBUF = 0xFFFF;				//发送
		//}
	}
	
}
// only use in interrupt 
void FpgaWriteErrorAdd(int bAdd)
{
	if(bAdd) 
	{
		FpgaWriteErrorCnt++;
		synfpga(FPGAWRITE);	//显示 
		if(FpgaWriteErrorCnt >= 10) BadFpgaWrite = 1;
	}
	else	 FpgaWriteErrorCnt = 0;
}
void FpgaReadErrorAdd(int bAdd)
{
	if(bAdd)
	{
		FpgaReadErrorCnt++;
		synfpga(FPGAREAD);	//显示 
		if(FpgaReadErrorCnt >= 200)
			BadFpgaRead = 1;
	}
	else	 FpgaReadErrorCnt = 0;
}

extern OS_FLAG_GRP *Sem_Flg;
//int bMotionIdle35ms = 0;	// 运动 队列 空闲 35ms 标志
//int nT35mstimer = -1;
//timeCallback_x nT35mstimer_callback;
//int bPosTsk = 0;	// 唤醒 tsk
//void T35msIdleRep(void) // 35ms 队列 空 标志
//{
//	CPU_SR_ALLOC();
//
//	if(nT35mstimer == -1){  return ; }
//	DisableInterrupt;
//	bMotionIdle35ms = 1;
//	EnableInterrupt;
//	//nT35mstimer = MDelAlarm(nT35mstimer); // 响应后 删除 35ms 定时器
//
//}



//--------------------extern interrupt 3,FPGA运动指令的发送----------------------
int bSetFpga = 0;
extern U16 SetSem_Flg(U32 flagbit);


interrupt void xint3_isr(void)
{
//	unsigned int i,cnt,len;
//	unsigned int data[2];
//	struct FPGAData_var	 fpgadata;
//	//struct FPGAData_var * pcmd = &fpgadata;
//	struct command_regs* p0;	// *p1;
//	const char pl[8]="ReCrc ";
//	const char * pc;

	OSIntEnter();
	BSP_IntEn(BSP_INT_ID_INT12); // 开启组中断 

	//----- 设置 写 FPGA ---------
	if(bSetFpga)
		SetSem_Flg(0x4000);	// 写 FPGA

	// Acknowledge this interrupt to get more from group 1
	PieCtrlRegs.PIEACK.all = PIEACK_GROUP12;
	OSIntExit();
}

#define IsSendSucced(A)  (GpioDataRegs.GPBDAT.bit.GPIO60 ==A)
#define pd1 	fpgadata.Motioncmd1.data
#define pd2		fpgadata.Motioncmd2.data
static 	f32 MotionTime_old, MotionDistance_old;
f32		MotionTime = 0.0;
extern F32 MotionDistance;
I32 PenDown_Distance = 0L;
U16 bLineWangZhen = 0;
U16 WFpgaCnt = 0;
extern int SetWangZhenFlag(); // 设置需完整性， 其实是 清除完整标志
void NeedWangZhenFlag() // 清完整性标志
{
	SetWangZhenFlag(); // 设置需完整性， 其实是 清除完整标志
}

void ClearWangZhenFlag() // 清除需要完整性标志
{
	CPU_SR_ALLOC();

	if(bLineWangZhen) return;
	//ESTOP0;
	DisableInterrupt;
	bLineWangZhen = 1; // 1 表示已完整 ， 不需要 完整性
	EnableInterrupt;
}


void EventWriteFpga() // 写 FPGA 
{
	unsigned int i,cnt,len;
	unsigned int data[2];
	struct FPGAData_var	 fpgadata;
	//struct FPGAData_var * pcmd = &fpgadata;
	struct command_regs* p0;	// *p1;
	const char pl[8]="ReCrc ";
	const char * pc;
	int bRepeat = 2;
	CPU_SR_ALLOC();
	I32 PenDown_Distance_old;


//###########################发送运动控制命令########################
	DisableInterrupt;
	NoFpgaINTtime = 0;	//FPGA中断看门狗清0
	bFpgaFull = 0;	// 用 于 无 队 列 与 FPGA 同 步 	
	EnableInterrupt;
	if(!bLineWangZhen)  { // 无完整标志  则判断
		if(GetQueueLength() <(Qsize-10) && MotionTime < 0.01 ) // 10ms
		{
			WFpgaCnt++;
			if(WFpgaCnt < 50) 	goto   Xint_endloop;//未到 9 则判断 ，9 次 后无条件 读数据
			//ESTOP0;
			bLineWangZhen = 1;
		}else{
			//ESTOP0;
			bLineWangZhen = 1;
		}
	}
	//---------------------------
	WFpgaCnt = 0; //清0
	if(BadFpgaWrite) 	goto   Xint_endloop;		//已出错很多次 转出口	
	//if(FpgaVersion >= 216)  bRepeat = 6; // 一次 最多 5*6 = 30帧， 一帧 16bytes ,total = 480bytes
	pc = pl;
	
REPEATLOOP:  // 多发 2 个，由 bRepeat 标志 定
	//-------------------取队列数据1--------------------------
	p0 =  GetpHead();
	len = GetQueueLength();

	MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;
	PenDown_Distance_old = PenDown_Distance;
	if(ReadOut(&(fpgadata.Motioncmd1)))
	{
		if(!ReadOut(&(fpgadata.Motioncmd2)))
		{
			ClearCmd(&(fpgadata.Motioncmd2)); //第2命令0
		}
	}
	else  goto Xint_endloop;		//转出口
	//----------------发送命令数据1	,左对----------------------
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd1[i];				//发送
	}
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd2[i];				//发送
	}

	data[0] = ReCalculateFpgaData_crc(&fpgadata);
	data[1] = (data[0]<<8);
	for(i=0; i<2 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}	
	//---------发送成功确认1-----------------------------------
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	cnt = 0;
	do{
		if(IsSendSucced(1)) break;
		US_DELAY(2);	//延迟1us
		if(IsSendSucced(1)) break;
		US_DELAY(2);
		if(IsSendSucced(1)) break;
		cnt++;
		if(cnt >= 3) break;
		// 重 发  
		ScibSendDataInInterrupt(pc);
		data[0] = ReCalculateFpgaData_crc(&fpgadata);
		data[1] = (data[0]<<8);
		WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA 故障码 used in interrupt

		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd1[i];				//发送
		}
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//赡芩阑
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd2[i];				//发送
		}

		for(i=0; i<2 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}	

		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
				
	}while(1);
	if(cnt >=3)  
	{
		pc = "Wer1 ";
		ScibSendDataInInterrupt(pc);
		//ScibSendStrInInterrupt(pd1,pd2,data);	//将数据命令发送显示
		MotionTime = MotionTime_old;   MotionDistance = MotionDistance_old;
		PenDown_Distance = PenDown_Distance_old;
		RestorepHead(p0,len);			//恢复数据指针
		WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR1); //WriteErrCodeA 故障码 used in interrupt
		FpgaWriteErrorAdd(1);	//显示 并 计次
		goto   Xint_endloop;		//转出口
	}
	else 	FpgaWriteErrorAdd(0);	//显示 并 计次

	//-----------------------取第2个数据-------------------------
	if(bLineWangZhen == 0) goto Xint_endloop;		//转
	p0  = GetpHead();
	len = GetQueueLength();
	MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;
	PenDown_Distance_old = PenDown_Distance;
	if(ReadOut(&(fpgadata.Motioncmd1)))
	{
		if(!ReadOut(&(fpgadata.Motioncmd2)))
		{
			ClearCmd(&(fpgadata.Motioncmd2)); //第2命令清0
		}
	}
	else   goto Xint_endloop;		//转
	//----------------发兔数据2	,左对----------------------
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd1[i];				//发送
	}
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd2[i];				//发送
	}

	data[0] = ReCalculateFpgaData_crc(&fpgadata);
	data[1] = (data[0]<<8);
	for(i=0; i<2 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}	
	//---------发送成功确认2-----------------------------------
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	cnt = 0;
	do{

		if(IsSendSucced(1)) break;
		US_DELAY(2);	//延迟1us
		if(IsSendSucced(1)) break;
		US_DELAY(2);
		if(IsSendSucced(1)) break;
		cnt++;
		if(cnt >= 3) break;
		//重发
		ScibSendDataInInterrupt(pc);
		data[0] = ReCalculateFpgaData_crc(&fpgadata);
		data[1] = (data[0]<<8);
		WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA 故障码 used in interrupt

		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd1[i];				//发送
		}
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd2[i];				//发送
		}

		for(i=0; i<2 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}	

		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
				
	}while(1);
	if(cnt >=3)  
	{
		pc = "Wer2 ";
		ScibSendDataInInterrupt(pc);
		//ScibSendStrInInterrupt(pd1,pd2,data);	//将数据命令发送显示
		MotionTime = MotionTime_old;   MotionDistance = MotionDistance_old;
		PenDown_Distance = PenDown_Distance_old;
		RestorepHead(p0,len);			//恢复数据指针
		WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR2); //WriteErrCodeA 故障码 used in interrupt
		FpgaWriteErrorAdd(1);	//显示 并 计次
		//synfpga();	// FPGA
		goto   Xint_endloop;		//转出口
	}
	else 	FpgaWriteErrorAdd(0);	//显示 并 计次

	//-----------------------取第3个数据-------------------------
	if(bLineWangZhen == 0) goto Xint_endloop;		//转
	p0  = GetpHead();
	len = GetQueueLength();
	MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;
	PenDown_Distance_old = PenDown_Distance;
	if(ReadOut(&(fpgadata.Motioncmd1)))
	{
		if(!ReadOut(&(fpgadata.Motioncmd2)))
		{
			ClearCmd(&(fpgadata.Motioncmd2)); //第2命令清0
		}
	}
	else   goto Xint_endloop;		//转出口
	//----------------发送命令数据3	,左对----------------------
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标
		SpiaRegs.SPITXBUF = pd1[i];				//发送
	}
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd2[i];				//发送
	}

	data[0] = ReCalculateFpgaData_crc(&fpgadata);
	data[1] = (data[0]<<8);
	for(i=0; i<2 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}	
	//---------发送成功确认3-----------------------------------
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	cnt = 0;
	do{

		if(IsSendSucced(1)) break;
		US_DELAY(2);	//延迟1us
		if(IsSendSucced(1)) break;
		US_DELAY(2);
		if(IsSendSucced(1)) break;
		cnt++;
		if(cnt >= 3) break;
		//重发
		ScibSendDataInInterrupt(pc);
		data[0] = ReCalculateFpgaData_crc(&fpgadata);
		data[1] = (data[0]<<8);
		WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA 故障码 used in interrupt

		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd1[i];				//发送
		}
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd2[i];				//发送
		}

		for(i=0; i<2 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}	

		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
				
	}while(1);
	if(cnt >=3)  
	{
		pc = "Wer3 ";
		ScibSendDataInInterrupt(pc);
		//ScibSendStrInInterrupt(pd1,pd2,data);	//将数据命令发送显示
		MotionTime = MotionTime_old;   MotionDistance = MotionDistance_old;
		PenDown_Distance = PenDown_Distance_old;
		RestorepHead(p0,len);			//恢复数针
		WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR3); //WriteErrCodeA 故障码 used in interrupt
		FpgaWriteErrorAdd(1);	//显示 并 计次
		goto   Xint_endloop;		//转出口
	}
	else 		FpgaWriteErrorAdd(0);	//显示 并 计次

	//-----------------------取第4个数据-------------------------
	if(bLineWangZhen == 0) goto Xint_endloop;		//转
	p0 = GetpHead();
	len = GetQueueLength();
	MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;
	PenDown_Distance_old = PenDown_Distance;
	if(ReadOut(&(fpgadata.Motioncmd1)))
	{
		if(!ReadOut(&(fpgadata.Motioncmd2)))
		{
			ClearCmd(&(fpgadata.Motioncmd2)); //第2命令清0
		}
	}
	else   goto Xint_endloop;		//转出口
	//----------------发送命令数据4	,左对----------------------
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd1[i];				//发送
	}
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//灞曛
		SpiaRegs.SPITXBUF = pd2[i];				//发送
	}

	data[0] = ReCalculateFpgaData_crc(&fpgadata);
	data[1] = (data[0]<<8);
	for(i=0; i<2 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}	
	//---------发送成功确认4-----------------------------------
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	cnt = 0;
	do{

		if(IsSendSucced(1)) break;
		US_DELAY(2);	//延迟1us
		if(IsSendSucced(1)) break;
		US_DELAY(2);
		if(IsSendSucced(1)) break;
		cnt++;
		if(cnt >= 3) break;
		//重发
		ScibSendDataInInterrupt(pc);
		data[0] = ReCalculateFpgaData_crc(&fpgadata);
		data[1] = (data[0]<<8);
		WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA 故障码 used in interrupt
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd1[i];				//发送
		}
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd2[i];				//⑺
		}

		for(i=0; i<2 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}	

		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可芩阑
				
	}while(1);
	if(cnt >=3)  
	{
		pc = "Wer4 ";
		ScibSendDataInInterrupt(pc);	//显示
		//ScibSendStrInInterrupt(pd1,pd2,data);	//将数据命令发送显示
		MotionTime = MotionTime_old;   MotionDistance = MotionDistance_old;
		PenDown_Distance = PenDown_Distance_old;
		RestorepHead(p0,len);			//恢复数据指针
		WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR4); //WriteErrCodeA 故障码 used in interrupt
		FpgaWriteErrorAdd(1);	//显示 并 计次
		goto   Xint_endloop;		//转出口
	}
	else 	FpgaWriteErrorAdd(0);	//显示 并 计次

	//-----------------------取第5个数据-------------------------
	if(bLineWangZhen == 0) goto Xint_endloop;		//转
	p0 = GetpHead();
	len = GetQueueLength();
	MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;
	PenDown_Distance_old = PenDown_Distance;
	if(ReadOut(&(fpgadata.Motioncmd1)))
	{
		if(!ReadOut(&(fpgadata.Motioncmd2)))
		{
			ClearCmd(&(fpgadata.Motioncmd2)); //第2命令清0
		}
	}
	else   goto Xint_endloop;		//转出口
	//----------------发送命令数据5	,左对----------------------
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = pd1[i];				//发送
	}
	for(i=0; i<7 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//灞曛
		SpiaRegs.SPITXBUF = pd2[i];				//发送
	}

	data[0] = ReCalculateFpgaData_crc(&fpgadata);
	data[1] = (data[0]<<8);
	for(i=0; i<2 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}
	//---------发送成功确认5-----------------------------------
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	cnt = 0;
	do{

		if(IsSendSucced(1)) break;
		US_DELAY(2);	//延迟1us
		if(IsSendSucced(1)) break;
		US_DELAY(2);
		if(IsSendSucced(1)) break;
		cnt++;
		if(cnt >= 3) break;
		//重发
		ScibSendDataInInterrupt(pc);
		data[0] = ReCalculateFpgaData_crc(&fpgadata);
		data[1] = (data[0]<<8);
		WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA 故障码 used in interrupt
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd1[i];				//发送
		}
		for(i=0; i<7 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = pd2[i];				//⑺
		}

		for(i=0; i<2 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}

		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可芩阑

	}while(1);
	if(cnt >=3)
	{
		pc = "Wer5 ";
		ScibSendDataInInterrupt(pc);	//显示
		MotionTime = MotionTime_old;   MotionDistance = MotionDistance_old;
		PenDown_Distance = PenDown_Distance_old;
		RestorepHead(p0,len);			//恢复数据指针
		WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR4); //WriteErrCodeA 故障码 used in interrupt
		FpgaWriteErrorAdd(1);	//显示 并 计次
		goto   Xint_endloop;		//转出口
	}
	else 	FpgaWriteErrorAdd(0);	//显示 并 计次

	//--------- 5 *3 帧  一帧 16bytes, total=5*3*16=240----------------
	if(bLineWangZhen == 0) goto Xint_endloop;		//转
	if(bRepeat)	{ bRepeat--; goto REPEATLOOP; }


//-------------------------------------------------------------------------			
Xint_endloop:
	i = 100;

}


#undef pd1 
#undef pd2	




//---------- 双横梁  检测 ---------
//extern void MutexIn1_Selfcheck();  // 统计 MutexIn_1 变化次数

extern int bPenDown_100ms; //用于 刀智能 落刀 运动后 100ms 内 静默
int PenUpDownTimer = 10;	// 100ms
void DisableAkiTimer_Interrupt(int tms)  // Only use in interrupt 中断 或 关 中断 调用。 启动刀智能 静默 tms
{
	int dtick = tms/5;	// unit: ms-->5ms
	PenUpDownTimer = dtick;	// 50ms
	bPenDown_100ms = 0;	// 启动 刀智能静默
}

void StartPenUpDownTimer(int tms)  // 启动刀智能 静默 tms
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	DisableAkiTimer_Interrupt(tms);
	EnableInterrupt;
}



//----------------------编码器及出错数据的存入--------------------------------
//						发送						
//-----------------------------TINT0 , timer0-----------------------------------------------
//时间中断
//5ms 中断,发送读数据指令
//Uint_16 bReadFpga;  //读FPGA标志,中 
//Uint_16 cnt;		//读出数据个数，中断专用
//U16 Ki_timer = 0;
//U16 SendCoordinateTimer=0;

int bNoReadFpga = 0;
//extern int ReadSciaTimer;
extern OS_FLAG_GRP *Sem_Flg;
//extern unsigned int bActiveTime;
int EOTHighCheckTimer;
extern void SciaTimeoverChk(void);
extern int IsRxcBuff(); // use in interrupt 
extern void _10msInterruptEvent(void); //10ms 响应 
//unsigned int DualBeamTimer=0;
unsigned int _10msCnt = 0;
//extern I16 SCICRevFrameTimer;
extern int sciccnt;

//int  bPreZhuanKongRe = 0,  bZhuanKongWork = 0;
unsigned long PreJiaReTime = 0;
int bSetSP2OUT3 = 0,bCloseSP2OUT3 = 0;  // 开关 标志 SetSP2Out(3,1);
//int bNeedWork = 0,bNeedWork_last = 0; // 需工作， 在 切割 时 需设置
//int HeattoWorkTimer = 0;	// 加热到工作
//int CooltoSafeTimer = 0;	// 冷却到安全温度
//int XunHuangTimer	 = 0;	// 循环 时间
//int heattime1 = 0;

//void JuanKongJiaReProce()
//{
//	I32 tmp;
//	//----- 工作安全状态切换时 计时器 赋值----------------
//	if(bNeedWork_last != bNeedWork) { //状态切换
//		bNeedWork_last = bNeedWork;
//		if(bNeedWork) { // 切换到 工作状态
//			tmp = m_Para.ExpandPara[232]&0x00F ; tmp *= (1000/5); // s-->5ms
//			if(tmp < 2) tmp = 2;
//			if(!bZhuanKongWork )  HeattoWorkTimer = tmp; // 需加热
//			else		{ if(HeattoWorkTimer > tmp )  HeattoWorkTimer = tmp; }
//		}else{ // 切换到 安全状态
//			if(bZhuanKongWork )  {//需冷却
//				CooltoSafeTimer = (m_Para.ExpandPara[232]>>4)&0x00F ;
//				CooltoSafeTimer *= (1000/5);
//				if(CooltoSafeTimer < 10) CooltoSafeTimer = 10;
//			}
//		}
//	}
//	//------- 工作 过程 ---------------
//	if(!bPreZhuanKongRe) // 预加热
//	{
//		if((m_Para.ExpandPara[228]&0x01)){ // 允许 加热
//			if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3 == 0)  bSetSP2OUT3 = 1; // 设置开加热
//			PreJiaReTime++;
//			tmp = m_Para.ExpandPara[29]; // unit: 0.1min
//			tmp = tmp * 6 * 1000/5 ; // 0.1min--> 5ms
//			if(tmp < 2) tmp = 2;
//			if(PreJiaReTime >= 0x2FFFF || PreJiaReTime > tmp )   {
//				bPreZhuanKongRe = 1; 	// 最长 2FFFF*5/1000/60=16.384min
//				bZhuanKongWork = 0;
//				bNeedWork = bNeedWork_last = 0;
//			}
//		}else{ // 不允许 加热
//			if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3 == 1)  bCloseSP2OUT3 = 1; // 关闭 加热
//			if(PreJiaReTime > 0)	PreJiaReTime--; // 时间需清 0，冷却， 为下次预加准备
//			bNeedWork = bNeedWork_last = 0;
//		}
//
//	}else{  // 已预加热
//		if(!(m_Para.ExpandPara[228]&0x01)) // 不需要加热
//		{
//			bPreZhuanKongRe = 0;
//		}else{
//			//-------- 工作 及 安全 2 种 状态 的 工作 -------------
//			if(bNeedWork) // 工作加热（由切割程序设置）
//				}
//			}else{		// 安全温度加热
//				if(bZhuanKongWork )  { // 非 工作 状态，冷却 到 安全温度
//					if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3 == 1)  bCloseSP2OUT3 = 1; // 设置 关 加热
//					HeattoWorkTimer++;
//					CooltoSafeTimer--;
//					if(CooltoSafeTimer == 0) 	{ bZhuanKongWork = 0; XunHuangTimer = 0; } // 0.1s-->5ms进入安全状态,
//				}else{ // 比例加热
//				}
//			}
//		}
//	}
//
//}
int bFileCutting = 0;
extern U32 CutTimerCnt;
extern unsigned int CoorSendCnt;
extern void ADC_Aki_UpDown_Cal();
//int need485rep = 0;	//&& need485rep 不需要 485 应答 , 为主时 need485rep 为应答次数, 从时 一直为 大值, 保持响应 
interrupt void cpu_timer0_isr(void)  // 5ms/timer 有 flag 设置, 必须加 OSIntEnter.  timer0  读 FPGA 数据 _5ms Line
{

	// 中断已关, 不需要再关 
    //CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 短  计数 */
    //CPU_CRITICAL_EXIT();
	BSP_IntEn(BSP_INT_ID_INT1);

	//----------落刀 运动后 倒计时 ，用于 刀智能 落刀 100ms 内 静默 GetdtAki_val -------------------
	if(PenUpDownTimer){
		if(PenUpDownTimer == 1) bPenDown_100ms = 1;
		PenUpDownTimer--;
	}

	//--------- 切割时间统计 --------------
	if(bFileCutting)	CutTimerCnt++;

	//--------- CANA,CANB 取 数据 , 可能任务 切换 , 防切换 使用 OSIntEnter ----------
	canRxHandler(CANa);	// CANA 取数据
	canRxHandler(CANb);	// CANB 取数据 

	//---------scia ------通信数据 ------------
	SciaTimeoverChk();  // 5ms/ 次
	//------ scic-- 5ms --------------------
	ReadFlush_scic();
	//------ 刀智 能 ADC 上升可 下降 计算, 5ms 一次  -------
	//ADC_Aki_UpDown_Cal();  // 计算 	dtAdc_Aki_10ms ， last_Aki_10ms
	CoorSendCnt++;
	//if(CoorSendCnt%20 == 0)	bPl = 1; // 100ms / 次

	//------ 10ms 响应事件， scib 读 取  ----------
	if(_10msCnt)  _10msCnt--;
	else
	{
		_10msCnt = 1;	// 10ms 响应一次 	
		_10msInterruptEvent();
	}

	//-------- EOT 能计时--------------
	EOTHighCheckTimer++;
	
	//----------钻孔加热 -------------
	//JuanKongJiaReProce();	// 钻孔加热

	//----------FPGA 中 断 看 门 狗 ------------------------
	if(NoFpgaINTtime < 2001) 		NoFpgaINTtime++;  //ClrQueueFpgaCmd(); // 清除 队列型指令 使用 0x8b，0x8a 命令
	if(NoFpgaINTtime == 100) 		{WriteErrorcodeBuftoBuf(NOFPGAINTERRUPT1S); /* ESTOP0;*/	ShowMessageInterrupt(" NOINT 0.5S "); }//WriteErrCodeA 0.5s故障码 used in interrupt
	else if(NoFpgaINTtime == 200) 	{WriteErrorcodeBuftoBuf(NOFPGAINTERRUPT1S1); /* ESTOP0;*/	 ShowMessageInterrupt(" NOINT 1.0S "); }//WriteErrCodeA 1s
	else if(NoFpgaINTtime == 2000)  {WriteErrorcodeBuftoBuf(NOFPGAINTERRUPT1S10); ESTOP0;	 ShowMessageInterrupt(" NOINT 10S "); } //WriteErrCodeA 10s


	//------------------------组读数据命令--------------------------
	if(bSetFpga && !BadFpgaWrite && !bNoReadFpga) // 读数 并扫描 警报信号 
		SetSem_Flg(0x2000); //  设置 读 FPGA 信号. 无 报警 信号 扫描.
	//  只 扫描 警报信号 
	AlarmScan();  // 5ms  扫描 警报信号. 电机报警信号,RD CHECK---准备信号, 障碍物 ,-对刀器拿走信号扫描

//----------------------------------------
//Timer0int_endloop:  
	// 检测两信号是否能翻转 , 双横梁用 
	//MutexIn1_Selfcheck();  // 两互斥信号线 自检, 双横梁用, 统计 MutexIn_1 变化次数
	//求误差值
	if((FpgaDataBlock.bValid & 0x30) == 0x30) 
	{
		Errx = Absx - (I32)Encoder1;
		Erry = Absy - (I32)Encoder2;
		Errz = Absz - (I32)Encoder3;
		Erru = Absu - (I32)Encoder4;
		Errv = Absv - (I32)Encoder5;
		Errw = Absw - (I32)Encoder6;	
	}
//Timer0int_endloop1:  
   // Acknowledge this interrupt to receive more interrupts from group 1
   PieCtrlRegs.PIEACK.all = PIEACK_GROUP1;

    OSIntExit();	// 开启 任务切换 

}

//-------------------------------
extern U16 LaserPwr,LaserVel,bLaserOn,Fpga_XCoor,Fpga_YCoor;
extern long GalvoX,GalvoW,GalvoBoth;
//extern int bReadLogicData;

int logicXYcnt = 0;
int FLAG_OLSx[3] = {0,0,0};
extern int MotionCoffsetAngle;	// 运动过程 中的 刀偏转值 pps, 由 解码程序 赋值， 同时 需检测上一条 偏指令是否执行，未执行则待待
int bReadFpga = 0;
U32 FPGA_Move_Speed = 1000;
extern int ResumeZcom();
I32 FlyEncoderVal = 0; // 飞行长度 值 pps
U16 FPGA_data1 = 0,FPGA_data2 = 0;
	 U16 TestData[15]={0xFF,0xFF,0xFF,0xFF,0xFF},ix=0,ij=0;
int bRangeOver = 0;
//-----------------------
int ReadFpga_A() // 返回 1 成功, 0 失败  或最高优先级调用 中断中调用 , _5ms
{
	volatile unsigned int data[16];
	unsigned int crcdata;
	int i;
	int bSucceed = 1;
	//U16 tmp;
	bReadFpga = 1;
	if((FpgaDataBlock.bValid & 0x30) == 0x30)
	{
		Encoder1_last = Encoder1;
		Encoder2_last = Encoder2;
		Encoder3_last = Encoder3;
		Encoder4_last = Encoder4;
		Encoder5_last = Encoder5;
		Encoder6_last = Encoder6;
	}
	//----------------------------------------------------------------
	//发送命令数据	
	data[0] = 0x8900;	// (((pcmd->Motioncmd1.CmdorOther.all)<<8) & 0x0FF00 );
	data[1] = 0;
	data[2] = 0;
	data[3] = 0;
	data[4] = 0;
	data[5] = 0;
	data[6] = 0;
	data[7] = 0;
	data[8] = 0;
	data[9] = 0;
	data[10] = 0;
	data[11] = 0;
	data[12] = 0;
	data[13] = 0;
	data[14] = 0x0c700;	//crc值c774
	data[15] = 0x7400;	//crc值

	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}

	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		// 等到发送完成  取剩余数,可能死机

	//---------发送成功确认-------------------------------
	do{
		if(IsSendSucced(1)) break;
		US_DELAY(3);	//延迟
		if(IsSendSucced(1)) break;
		//写 5 场 0 数据 
		writezero();
		US_DELAY(3);	//延
		writezero();
		US_DELAY(3);	//延迟
		writezero();
		US_DELAY(3);	//
		writezero();
		US_DELAY(3);	//延迟
		writezero();
		US_DELAY(3);	//延迟
		//WriteErrorcodeBuftoBuf(READCMDERR);	//WriteErrCodeA 故障码 used in interrupt
		//FpgaWriteErrorAdd(1);	//出错计次
		break;
		//return 0;	// 失败  goto   Timer0int_endloop;		//转出口
				
	}while(1);
	FpgaWriteErrorAdd(0);	//出错清 0 

//################### 接收数据 #############################################
	SpiaRegs.SPIFFRX.bit.RXFIFORESET = 0;  //rxfifo 清0
	SpiaRegs.SPIFFRX.bit.RXFFOVFCLR=1;  // Clear Overflow flag
	SpiaRegs.SPIFFRX.bit.RXFFINTCLR=1; 	// Clear Interrupt flag
	asm("  nop");
	asm("  nop");
	SpiaRegs.SPIFFRX.bit.RXFIFORESET = 1;	//重新允许rxfifo
	asm("  nop");
	asm("  nop");
	asm("  nop");

	//第1∈
	for(i=0; i<16 ; i++)
	{
		SpiaRegs.SPITXBUF = 0;  //发送数据,产生spiclk
	}

	//取数
	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 

	}
	//第2场数据
	for(i=0; i<16 ; i++)
	{
		SpiaRegs.SPITXBUF = 0;  //发 ,产生spiclk
	}

	#warn " 不需要"	AlarmScan1();

	//保存第1场接收的数据
	crcdata = CRC16_calculata_q((unsigned int*)data,14); //计算crc
	if(crcdata == ((data[14]<<8) | data[15])) //crc值对则保存数据
	{
		if(data[7] == 0x82)  // 0x81 , 0x82
		{
			//FpgaDataBlock.Value.Encode1Value = (((U32)(data[1] & 0x00ff)<<24) | ((U32)(data[2] & 0x00ff)<<16) | ((U32)(data[3] & 0x00ff)<<8) | ((data[4] & 0x00ff)));
			//FpgaDataBlock.Value.Encode2Value = (((U32)(data[5] & 0x00ff)<<24) | ((U32)(data[6] & 0x00ff)<<16) | ((U32)(data[8] & 0x00ff)<<8) | ((data[9] & 0x00ff)));
			//FpgaDataBlock.Value.Encode3Value = (((U32)(data[10] & 0x00ff)<<24) | ((U32)(data[11] & 0x00ff)<<16) | ((U32)(data[12] & 0x00ff)<<8) | ((data[13] & 0x00ff)));
			Fpga_XCoor = (((U32)(data[1] & 0x00ff)<<8) | ((U32)(data[2] & 0x00ff)));
			Fpga_YCoor = (((U32)(data[3] & 0x00ff)<<8) | ((U32)(data[4] & 0x00ff)));
			LaserPwr = (((U32)(data[5] & 0x00ff)<<8) | ((U32)(data[6] & 0x00ff)));
			FPGA_data1 = (((U32)(data[8] & 0x00ff)<<8) | ((U32)(data[9] & 0x00ff)));  //  CMD=0X0F PWM_FREQ 传入DSP 的bit20~8的值，光纤激光频率值  可以测试，标记使用 用
			FPGA_data2 = (((U32)(data[10] & 0x00ff)<<8) | ((U32)(data[11] & 0x00ff)));  //CMD=0X0A  传入DSP 的 linedtV 比例
			// data[10],[11] 固定为 0XFFFF, data[12] 固定为 0XFFFF,
			//bLaserOn = data[13]&0x0F;  //bit0--laseronoff,  data[13].bit7~4 固定为 0xFF, bit3,2,1 为 global finish,delaycmdfinish,tiggerfinish
			bLaserOn = (((U32)(data[12] & 0x00ff)<<8) | ((U32)(data[13] & 0x00ff))); //bit15--laseron,bit14--finish,bit13--delayfinish,bit12-0: DsStart/Dsend

		FpgaDataBlock.bValid |= 0x10;
		}
		else  //失败
		{
			data[1] = 0xff;
			bSucceed = 0; // 失败 
		}
	}
	else 
	{
		char pc[8]="Rerr ";
		ScibSendDataInInterrupt(pc);
		FpgaDataBlock.bValid &= 0x0EF;
	}
	//取数
	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数据
	}

	//第3 
	for(i=0; i<16 ; i++)
	{
		SpiaRegs.SPITXBUF = 0;  //  ,产生spiclk
	}

	#warn " 不需要"	AlarmScan2();

	//４ 场接收的 数据 
	crcdata = CRC16_calculata_q((unsigned int*)data,14); //计算crc
	if(crcdata == ((data[14]<<8) | data[15])) //crc值对则保存数据
	{
		if(data[7] == 0x84)  // 0x83,0x84
		{
		FpgaDataBlock.FpgaError.all = (data[0] & 0x00ff); // 出错 码 {emg,sigleaccfinish,interpolationerr,saccerr,accfinish,xyz_finish,WaitStart,saccsel}
		// Encoder1
		FpgaDataBlock.Value.Encode4Value = (((U32)(data[1] & 0x00ff)<<24) | ((U32)(data[2] & 0x00ff)<<16) | ((U32)(data[3] & 0x00ff)<<8) | ((data[4] & 0x00ff)));
		// Encode2 Axisw 飞行 轴 ， 送料 轴 编码器
		FpgaDataBlock.Value.Encode5Value = (((U32)(data[5] & 0x00ff)<<24) | ((U32)(data[6] & 0x00ff)<<16) | ((U32)(data[8] & 0x00ff)<<8) | ((data[9] & 0x00ff)));
		//if((data[6]&(1<<7))) {  FpgaDataBlock.Value.Encode5Value |= 0xFF000000;}
		// Encode3
		FpgaDataBlock.Value.Encode6Value = (((U32)(data[10] & 0x00ff)<<24) | ((U32)(data[11] & 0x00ff)<<16) | ((U32)(data[12] & 0x00ff)<<8) | ((data[13] & 0x00ff)));



		GalvoX 		= FpgaDataBlock.Value.Encode4Value; // Xpls
		GalvoBoth 	= FpgaDataBlock.Value.Encode5Value; // Both
		GalvoW 		= FpgaDataBlock.Value.Encode6Value; // wpls

		if(bSignWait && logicXYcnt <203) { //debug
			//LogicDataXY[0][logicXYcnt] 	= Absx;
			LogicDataXY[0][logicXYcnt] 	= GalvoX; // Xpls
			LogicDataXY[1][logicXYcnt] 	= GalvoW; // wpls
			//if(logicXYcnt == 195) ESTOP0;
			LogicDataXY[2][logicXYcnt] = GalvoBoth; // Both
			if(logicXYcnt != 0) {

			}
			logicXYcnt++;
			if(logicXYcnt == 203) logicXYcnt = 202;
		}
		// data[5] == 0XFF, 因为 编码器送来 24位， data[5] 固定为 0xFF
		FpgaDataBlock.bValid |= 0x20;
		}
		else //失败
		{
			data[1] = 0xff;
			bSucceed = 0; // 失败 
		}
	}
	else 
		FpgaDataBlock.bValid &= 0x0DF;

	//取数
	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数据
	}
	//第4场数据
	for(i=0; i<16 ; i++)
	{
		SpiaRegs.SPITXBUF = 0;  //发送数据,产生spiclk
	}

	#warn " 不需要"	AlarmScan3();

	//保存第3场接收的数据
	crcdata = CRC16_calculata_q((unsigned int*)data,14); //计算crc

	if(crcdata == ((data[14]<<8) | data[15])) //crc值对则保存数据
	{		
		if(data[0] == 0x85)  // 0x85,0x86
		{
			FPGA_Move_Speed = data[1];  // FPGA_Move_Speed 为 FPGA 正在解码的起 速度 : units: pps
			FPGA_Move_Speed <<= 8;
			FPGA_Move_Speed |= data[2];
			FPGA_Move_Speed <<= 8;
			FPGA_Move_Speed |= data[3];
			LaserVel = (FPGA_Move_Speed>>5); // FPGA 速度 缩小 32 倍

		//	FPGA_data1 = data[4];   // VC1,   即  Fpga_XCoor
		//	FPGA_data1 <<= 8;
		//	FPGA_data1 |= data[5];
			//if(FPGA_Move_Speed >= 200000)  ESTOP0;  // DEBUG
		//FpgaDataBlock.Roll.Encode1Roll = ((data[1] << 8) & data[2]);
		//FpgaDataBlock.Roll.Encode2Roll = ((data[3] << 8) & data[4]);
		FpgaDataBlock.Roll.Encode3Roll = ((data[5] << 8) & data[6]);  // 送料 编码器值
		FpgaDataBlock.Roll.Encode4Roll = ((data[8] << 8) & data[9]) ;
		FpgaDataBlock.Roll.Encode5Roll = ((data[10] << 8) & data[11]) ;
		FpgaDataBlock.Roll.Encode6Roll = ((data[12] << 8) & data[13]) ;
		FpgaDataBlock.bValid |= 0x40;
		}
		else //失败
		{
			data[1] = 0xff;
			bSucceed = 0; // 失败 
		}
	}
	else 
		FpgaDataBlock.bValid &= 0x0BF;

	//取数
	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数据
	}
	//保存第4场接收的数据
	crcdata = CRC16_calculata_q((unsigned int*)data,14); //计算crc
	if(crcdata == ((data[14]<<8) | data[15])) //crc值对则保存数据
	{		
		if(data[0] == 0x87)  //87,88
		{
			int datax = Aki_disable;	// 刀眼 CoffsetAngle_syn;	//	FpgaDataBlock.ConfigandIO.FpgaIOStatus.bit.Aki_bit0
			int datax2 = CoffsetAngle_syn;	// 刀偏转
			FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all = data[1]; // (data[1] & 0x00ff);
			FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all |= (data[2]<<8); // (data[2] & 0x00ff);
			FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all = data[3]; // (data[3] & 0x00ff);
			FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all |= (data[4]<<8); // (data[4] & 0x00ff);
			FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all = data[5]; // (data[5] & 0x00ff);
			FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all |= (data[6]<<8); // (data[6] & 0x00ff);

			FpgaDataBlock.Version 							= data[7]; // (data[7] & 0x00ff);
			FpgaDataBlock.ConfigandIO.EmgFinishflags.all 	= data[8]; // {emg,delayfinish,ols8,ols9,DistanceFinish,alarm,cmdfinish,siglefinish};
			//bLaserOn = (data[8]&0x7);  // 只有 bit0 是 bLaserOn, bit1,2为 Ycoor 的bit1,2

			FpgaDataBlock.ConfigandIO.EncoderConfigX2U.all 	= data[9]; // (data[9] & 0x00ff);
			FpgaDataBlock.ConfigandIO.Motor12Ctr.all 		= data[10]; // (data[10] & 0x00ff);
			FpgaDataBlock.ConfigandIO.Motor34Ctr.all 		= data[11]; // (data[11] & 0x00ff);
			FpgaDataBlock.ConfigandIO.Motor56Ctr.all 		= data[12]; // (data[12] & 0x00ff);
			FpgaDataBlock.ConfigandIO.FpgaIOStatus.all 		= data[13]; // bit0,1-- 刀智能同步命令反馈。bit2,3 --刀2,3 nopwm, bit4,5,6,7 表示 pen,blade1,2,3 的开关状态

			FpgaDataBlock.bValid |= 0x80;
			FpgaReadErrorAdd(0);	//出错计次 清 0

			//--- 比较 ols7,ols8,ols9 ----------
			FLAG_OLSx[0] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols7 ; //  电离信号，就绪信号
			FLAG_OLSx[1] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols8 ;	// 高压报警信号
			FLAG_OLSx[2] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols9 ;	// 水冷报警
			if(FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.LaserRangeOver) { if(!bRangeOver) printf("\n Gen_Over ");	 bRangeOver = 1;} // {emg,delayfinish,ols8,ols9,DistanceFinish,alarm,cmdfinish,siglefinish}; 只设置 不清 0
			//FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Unused_la1
			//FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Unused_lb1
		}
		else  // 失 败 
		{
			FpgaReadErrorAdd(1);	//出错计次
			data[1] = 0xff;
			bSucceed = 0; // 失败 
		}
	}
	else 
	{
		FpgaReadErrorAdd(1);	//出错计次
		WriteErrorcodeBuftoBuf(READCRCERR); //crc出 WriteErrCodeA
		FpgaDataBlock.bValid &= 0x07F;
		bSucceed = 0; // 失败 
	}

	if((Encoder5 & 0x800000) == 0x800000) 	FlyEncoderVal = ((Encoder5 & 0xFFFFFF) | 0xFF000000);	// 飞行长度
	else									FlyEncoderVal = (Encoder5 & 0xFFFFFF);


	return bSucceed;	// 1 成功, 0 失败 
}

void EventReadFpga() // 或最高优先级调用 中断中调用 _5ms interrupt
{
	if(bReadFpga) { ESTOP0; printf("\n FPGA_R_FATAL_ERR ");	return;}// 出错
	ReadFpga_A();
	bReadFpga = 0;
}

bool Readencoder_Direct(void)
{
	int nRet = 0;
	CPU_SR_ALLOC();

	DisableInterrupt;

	if(bReadFpga) { ESTOP0; printf("\n FPGA_R_FATAL_ERR "); EnableInterrupt; DELAY_US(1000); return nRet; }//1MS 后 返回 出错
	nRet = ReadFpga_A();
	bReadFpga = 0;

	EnableInterrupt;
	return nRet;	// 1 成功, 0 失败 
}

//------- 取内置逻辑分析仪捕捉数据 ----LogicData-------
extern int LogicData[6][256];

int ReadFpga_LogicData() // 读内置逻辑分析仪 数据
{
	volatile unsigned int data[16];
	unsigned long timecnt = 0L;
	int i,datano,j;
	int bSucceed = 1;
	U16 tmp;

	bReadFpga = 1;

	//----------------------------------------------------------------
	//发送命令数据
	data[0] = 0x9C00;	//Read logicdata ;
	data[1] = 0;
	data[2] = 0;
	data[3] = 0;
	data[4] = 0;
	data[5] = 0;
	data[6] = 0;
	data[7] = 0;
	data[8] = 0;
	data[9] = 0;
	data[10] = 0;
	data[11] = 0;
	data[12] = 0;
	data[13] = 0;
	data[14] = 0x8700;	//crc值4787
	data[15] = 0x4700;	//crc值

	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}

	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		// 等到发送完成  取剩余数,可能死机

	//---------发送成功确认-------------------------------
	do{
		if(IsSendSucced(1)) break;
		US_DELAY(3);	//延迟
		if(IsSendSucced(1)) break;
		//写 5 场 0 数据
		ESTOP0; 	// 出错
		//FpgaWriteErrorAdd(1);	//出错计次
		break;
	}while(1);

//################### 接收数据 #############################################
	SpiaRegs.SPIFFRX.bit.RXFIFORESET = 0;  //rxfifo 清0
	SpiaRegs.SPIFFRX.bit.RXFFOVFCLR=1;  // Clear Overflow flag
	SpiaRegs.SPIFFRX.bit.RXFFINTCLR=1; 	// Clear Interrupt flag
	asm("  nop");
	asm("  nop");
	SpiaRegs.SPIFFRX.bit.RXFIFORESET = 1;	//重新允许rxfifo
	asm("  nop");
	asm("  nop");
	asm("  nop");

	//
	datano = 0;
	timecnt = 0;	//取数
	j=0;
	do{
		for(i=0; i<16 ; i++){	SpiaRegs.SPITXBUF = 0; } // 16 bytes  发送数据,产生spiclk
		while(SpiaRegs.SPIFFRX.bit.RXFFST != 16) {
			timecnt++;
			if(timecnt >100000L) { ESTOP0; break; }
		}
		i=0;
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数
		if(datano != data[i])  ESTOP0;
		i++; //1
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datax h
		LogicData[0][j] = (data[i]<<8);
		i++; //2
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datax l
		LogicData[0][j] |= (data[i]<<0);
		i++; //3
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datay h
		LogicData[1][j] = (data[i]<<8);
		i++; //4
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datay l
		LogicData[1][j] |= (data[i]<<0);
		i++; //5
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 wpos l
		LogicData[2][j] = (data[i]<<0);
		i++; //6
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 comy l
		LogicData[3][j] = (data[i]<<0);
		i++; //7
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 wpos h8
		LogicData[2][j] |= (((data[i]>>0)&0xFF)<<8);
		i++;
		//-----------ycom h -------------------
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数
		if(0x50 != (data[i]&0xF0))  ESTOP0;
		LogicData[3][j] |= (((data[i]>>0)&0x0F)<<8);  //取数 comy h4
		if((data[i]&(1<<3)))	LogicData[3][j] |= 0xF000;	//comy 符号位扩展
		//------ change frame --------
		j++;
		i++; //1
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datax h
		LogicData[0][j] = (data[i]<<8);
		i++; //2
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datax l
		LogicData[0][j] |= (data[i]<<0);
		i++; //3
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datay h
		LogicData[1][j] = (data[i]<<8);
		i++; //4
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 datay l
		LogicData[1][j] |= (data[i]<<0);
		i++; //5
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 wpos l
		LogicData[2][j] = (data[i]<<0);
		i++; //6
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 comy l (少 高 4 位 ）
		LogicData[3][j] = (data[i]<<0);
		i++; //7
		data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //取数 wpos h4
		LogicData[2][j] |= (((data[i]>>0)&0xFF)<<8);

		//LogicData[2][j] |= (((data[i]>>4)&0x0F)<<8);
		//LogicData[3][j] |= (((data[i]>>0)&0x0F)<<8);  //取数 comy h4
		//if((data[i]&(1<<7)))	LogicData[2][j] |= 0xF000;	//comx 符号位扩展
		//if((data[i]&(1<<3)))	LogicData[3][j] |= 0xF000;	//comy 符号位扩展

		j++;
		datano++;
		//ESTOP0;
	}while(j<256);

	bReadFpga = 0;		//
	ESTOP0;
	return bSucceed;	// 1 成功, 0 失败
}


//直接命令 only use interrupt, only used in FpgaReadable_chk()
//only used in FpgaReadable_chk()
bool DirectionCommandB(unsigned int *data)
{

	unsigned int crcdata;
	int i;
	int cnt;

	//发送命令数据	
	crcdata = CRC16_calculata_q(data,14); //计算crc
	data[14] =((crcdata>>8) & 0x00ff);
	data[15] =(crcdata & 0x00ff);
	for(i= 0; i<16 ; i++)
	{
		data[i] = (data[i] <<8);
	}
	
	for(i=0; i<16 ; i++)
	{
		while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
		SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
		SpiaRegs.SPITXBUF = data[i];				//发送
	}
	while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
	//---------发送成功确认-------------------------------
	cnt = 0;
	do{
		cnt++;
		if(IsSendSucced(1)) break;
		US_DELAY(3);	//延迟1us
		if(IsSendSucced(1)) break;
		if(cnt >= 3) break;
		for(i=0; i<16 ; i++)
		{
			while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}  	//可能死机
			SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;		//清标志
			SpiaRegs.SPITXBUF = data[i];				//发送
		}
		while(SpiaRegs.SPIFFTX.bit.TXFFST) { }		//取剩余数,可能死机
				
	}while(1);

	if(cnt >=3) return 0;		//发送失败
	else		return 1;

}

bool DirectionCommandA(unsigned int *data)
{
	int nRet = DirectionCommandB(data);
	if(!nRet)	// 失败
	{
		char pc[12]="IniFpgaErr ";
		ScibSendDataInInterrupt(pc);
	}
	return nRet;
}

//直接命令,0---FAIL
bool DirectionCommand(unsigned int *data)
{
	int nRet;
	CPU_SR_ALLOC();

	DisableInterrupt;	
	nRet = DirectionCommandB(data);
	EnableInterrupt;
	if( !nRet )  // 失败 
	{
		char pc[8]="DWerr ";
		ScibSendDataInInterrupt(pc);
		WriteErrorcodeBuftoBuf(DIRECTWRITFPGAERR); // 保存出错 码 WriteErrCodeA
		FpgaWriteErrorAdd(1);	//显示 并 计次
	}
	else  FpgaWriteErrorAdd(0);	//显示 并 计次

	return nRet;
}



// 编码器直接读取函数
//只主程序调用 //used in main program
bool Readencoder_Direct_W(void) //返回成功1,失败0
{
	int nRet;

	nRet = Readencoder_Direct(); //成功1，，0---失败
	if(nRet == 0)
	{
		ErrorChkSave(READCMDERR); //直接读数出错(crc不对或读命令写不进)
	}
	return nRet;
}
// ---------the end -------

