
//--------------------------------------------------------
// file name: F2833x-sci.c
// author: wuyj
// date: 2011.9.15
//-----------------------------------------


#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"
#include "filecom.h"
#include "kory_COMMAND.h"


//---------------------------
#include "KoryComm.h"
#include "ModBusEncode.h"
#include "mbrtu.h"

//--------------------------
#include  <os.h>
#include "uCOS_Display.h"
#include <bsp.h>

//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒

//-------------------------------------------
//extern int DintCnt;	//interrupt count
extern OS_FLAG_GRP *Sem_Flg;
extern OS_FLAG_GRP *Sem_Flg_1;
extern OS_EVENT    *AppTaskObjSem;

////////////////////////////-----------

#define CPU_FREQ 	 150E6
#define LSPCLK_FREQ  CPU_FREQ/4
//#define SCIA_FREQ 	 115200	//460800	//921600	//512E3	//115200	
I32 SCIA_FREQ 		= 921600; //921600; //921600 // 115200  460800	//921600
#define SCIA_PRD 	 FtoINT(((F32)LSPCLK_FREQ/((F32)SCIA_FREQ*8))-1) //(LSPCLK_FREQ/(SCIA_FREQ*8))-1

#define SCIB_FREQ 	 115200	
#define SCIB_PRD 	 (LSPCLK_FREQ/(SCIB_FREQ*8))-1
#define SCIC_FREQ 	 115200	
#define SCIC_PRD 	 (LSPCLK_FREQ/(SCIC_FREQ*8))-1 

//--------------------------------------------------------
//#pragma CODE_SECTION(IncDataPoint_Page, "RamFuncs")
//#pragma CODE_SECTION(IncDataPoint_Q, "RamFuncs")
//#pragma CODE_SECTION(InsertToScibTxBuf,"RamFuncs");
#pragma CODE_SECTION(InsertCharToScibTxBuf,"RamFuncs");
#pragma CODE_SECTION(sciaTxFifoIsr,"RamFuncs");	// scia 发送中断 
#pragma CODE_SECTION(sciaRxFifoIsr,"RamFuncs");	// scia 接收中断 
#pragma CODE_SECTION(scicTxFifoIsr,"RamFuncs");	// scic 发送中断 
#pragma CODE_SECTION(scicRxFifoIsr,"RamFuncs");	// scic 接收中断 
#pragma CODE_SECTION(ReadFlush_scic,"RamFuncs");	// scic 接收 子程序  
#pragma CODE_SECTION(ReadFlush_scib,"RamFuncs");	// scib 接收 子程序  
//#pragma CODE_SECTION(ScibSendDataInInterrupt,"RamFuncs");	// scib 发送 子程序, 中断  
//#pragma CODE_SECTION(WritePortSCIA_A,"RamFuncs");

//--------------------------------------------------------
#define SCIAOVERTIME  1	// 5 * 10ms



//---------------------------------------------------------

extern void	XmodeDataFillToXram(char *str,unsigned int i);	//xmode data deal
extern bufferqueue *  KoryDataFillToXram_2();	//(char *buf,unsigned int i);
//extern void xmodefileini(void);
extern void CommandDeal(void);
extern void iniManualvel(void);
extern void ShowMessageInterrupt(char * str);	//cnt<15 在中断中显示信息
extern int MoveQUEDataP(receivebufferqueue * queue,int *pOld);
//extern void ResetQUEDataP(receivebufferqueue * queue,int PointOld);

extern bool ReceiveCutDataCRC_CHK(char * buf, int len,  int *cmd, int *oper);	// use in interrupt
//extern char* GetQUEDataP(receivebufferqueue * queue);
extern void SendDatasToSCIA_2_interrupt(int cmd,int opera,int length,char * data); // Only use in interrupt
extern bool OnDealProtocol_file(char *buff,int len,int cmd,int opera) ; // Only use in interrupt

//-----------------------------------------
//extern void KoryModeIni_inINT(void);
extern void XmodeTimeOutCheck(void);	//xmode scia timer over
//extern void KorymodeTimeOutCheck(void);	//Korymode file transfer timer over check

//extern int KoryModeTimer;
//int TimeOutTimer;
extern int bZipFileReceive;
extern int GetCharTimer;	//Get char time over timer,only use in xmode
extern int 	bModeSet ,bManualNamed;  //命令设定标志
extern int HandlerTimer;
//extern int bSendCoordinateToScia;
extern int bThereSensor;

extern int bPannelIni;	//读 手柄 版本号
extern int bstacksend; // 显示 堆栈 用

//----------use by baiyan's korymode---
//extern int   iHandleInterTime;   //手柄断流时间计数
//extern int DintCnt;	//interrupt count
extern receivebufferqueue  SciaRx_interrupt;

//--------------------function --------------------
BOOL xManualPannelFSM(void); // 手操器 scic 数据 处理
void SciaReset(int x);  //scia reset
void ScibReset(int x);  //scib reset
void ScicReset(int x);  //scic reset
void ReadFlush_scib(void);
int ReadFlush_scic(void);
void SciaSendByteInInterrupt(char cc);
void ScibSendByteInInterrupt(char cc);
void WritePortSCIC(char *data,int length); //发送数据
void WritePortSCIB(char *data,int length);
void WritePortSCIA(char *data,int length);
void InsertCharToScibTxBuf(char cc);  // use in interrupt, 覆盖以前的 
//void IncDataPoint(char **p);
//----------------------------------------------------
#define SCISENDBUFSIZE  400
#define SCIBTXBUFSIZE 	448	 //7b0	//1968	//在运动时可以发送参数,使用大缓存
#define SCIBRXBUFSIZE  64
#define HPGLDATASIZE1	0x10000   //largest is 7*64k datas, 448k
#pragma DATA_SECTION(PlotFileBuf,"HpglFile");
#pragma DATA_SECTION(SciaTxBuf,"SciaBuffer");	// 410 bytes
//#pragma DATA_SECTION(SciaRxBuf,"SciaBuffer");  // 42 bytes
#pragma DATA_SECTION(SciaTxMainBuf,"SciaBuffer");	// 300 bytes , SICA 发送 临时 缓存 
#pragma DATA_SECTION(ScibTxBuf,"ScibTxBuffer");	// 480bytes
#pragma DATA_SECTION(ScibRxBuf,"ScibRxBuffer");	// 74bytes
#pragma DATA_SECTION(ScibRxDispBuf,"ScibRxBuffer"); // 74bytes
#pragma DATA_SECTION(ScicTxBuf,"ScicBuffer");	// 310 bytes
#pragma DATA_SECTION(ScicRxBuf,"ScicBuffer");	// 310 bytes

//#pragma DATA_SECTION(MainErrorBuffer,"ScibErrbuff");
//#pragma DATA_SECTION(InteErrorBuffer,"ScibErrbuff");
//-----------------------------------------------------
//SciaTxMainBuf
//---------------- 刀 智 能 ------------------
//U16		Glk_ki_ZeroValue,lastGlk_Ki;	// 刀 智 能 中 点 值 
int		Glk_ki_Timer;   	//  FZ1 传 送 计 时
//int 	bKiSensorBreak; 	// 传 感 器 中 断
//U16 	Glk_ki=0,Glk_ki_bak=0;	 			// 刀 智 能 AD	初--0x00
int 	bShowKiad;  // 显 示 刀 智 能 AD 值 


//--------------------- 多 裁 其 它 AD 值 ---------
U16 	Glk_nvac=0 ;		// 负 压 值, 真 空 度 AD 初--0x00
U16 	Glk_states=0 ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态 
U16 	Glk_limits =0;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态 
U16 	Glk_pvac = 0xC0;  //   正 压 值  
U16		Glk_manbiteKey;	//过 窗 键 值 
U16		Glk_preKey;		// 预 留 键 值
U16 	Glk_nvac_bak ;		// 负 压 值, 真 空 度 AD 初--0x00
U16 	Glk_states_bak ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态 
U16 	Glk_limits_bak ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态 
U16 	Glk_pvac_bak ;  //   正 压 值 
U16		Glk_manbiteKey_bak;	//过 窗 键 值 
U16		Glk_preKey_bak;		// 预 留 键 值
 
//-------------------------
U16 nvac_set=0; //Shouliao_vel_H,Shouliao_vel_L,Zhuankong1_vel_set,Zhuankong2_vel_set,Zhuankong3_vel_set; // 比较用 
U16 DSPnvac_set; // dsp 设 定 值 


//---------------------数据及交互命令使用-----------------------------
//char * SimulatePos;
unsigned char * DataHead;
unsigned char * DataEnd;
int  SciaWritePtr;
int  SciaSendPtr;
char SciaTxBuf[SCISENDBUFSIZE+10]; // 400+10
char SciaTxMainBuf[SCICTXBUFSIZE+10];// 向A 口送参数 或 其它数据用 ,256
unsigned  char PlotFileBuf[HPGLDATASIZE1];  //数据,以一小块,让编译通过,实际大小以HPGLDATASIZE为准
//char SciaRxBuf[42];	//临时接收区 , 从 FiFo 取数据

int  ScibWritePtr=0;
int  ScibSendPtr=0;
int  ScibReceivePtr=0;
char ScibTxBuf[SCIBTXBUFSIZE+10]; // 480
char ScibRxBuf[SCIBRXBUFSIZE+10]; // 74 //命令
char ScibRxDispBuf[SCIBRXBUFSIZE+10]; // 74 //命令
//char ShowInfop=0;		//b口交互命令显示 LCD的缓存
int  bShowInfo=0;		//b口交互命令显示标志
int  bCls=0;			//清屏
//int  ManualPadTimer = 0;	//手操器断线计时器
bool bManualPad=0;		//有手操器标志 
//bool bKi_ok;			// 刀 智 能 良 好
int  bXiQitrue=0,bUPBlade3=0,XiQiTime=0;
//-------- Error buffer ------------
//int  MainErrorBuffer[0x300];  	// 捕捉 主程序发向 SCIB 的信息
//int  InteErrorBuffer[0x100];	// 捕捉 中断发向 SCIB 的信息

//-----------------------------------------------
int MainErrorIndex; // =MainErrorBuffer;
int InteErrorIndex; // =InteErrorBuffer;
//-------------------------------
//int ReadScicTimer = 0;
int ReadScibTimer = 0;
//int ReadSciaTimer = 0;

//-----added 2012.6.20---------------
//extern int ShowCoordinateTimer;
//extern bool bShowCoordinate; //0.1s座标刷新
extern int Xmodestart;
extern int KorymodemStart;
//extern Incp IncP;	 //only use in Xmodem and Korymodem 函数指针

//---------------键扫描使用-------------------------------------
//scic
char 			ScicTxBuf[SCICTXBUFSIZE+10];   	//300 used in scic
unsigned char 	ScicRxBuf[SCICRXBUFSIZE+10]; 	//300 used in scic
int  			ScicTxBuf_L=0,ScicTxReadPtr=0; 		//used in scic

int   Head1No=0, End1No = 0; //首尾位置
//scib 互联式缓存

//int   Head2No,End2No; // 以 ScibReceivePtr 取代,  SCIB 首尾位置


//--------文件接收标志----------
int GetDisplayBufflen();

//int repeatcutable;  //可重新切割标志

//----------------------------------
int iniErrorBuffer(void)
{
	//int i;
	MainErrorIndex=0;
	InteErrorIndex=0;
	//for(i=0;i<0x400;i++) MainErrorBuffer[i] = 0;	// 清 0
	return 1;
}

//#define MDebugErrorMessage(C) do{ /*if(C<4) break;*/ if(MainErrorIndex<300) MainErrorBuffer[MainErrorIndex++] = C; else {MainErrorBuffer[0] = C; MainErrorIndex = 1;} }while(0)
//#define IDebugErrorMessage(C) do{ /*if(C<4) break;*/ if(InteErrorIndex<100) InteErrorBuffer[InteErrorIndex++] = C; else {InteErrorBuffer[0] = C; InteErrorIndex = 1;} }while(0)


//-------------SCI------initialization---------------
// 在关中断中调用, 否则出错
extern int bFilehigh,bFilehigh_read;
extern I32 FileBytes_All;
void IniFileSpace(void)
{
	DataHead 		= PlotFileBuf;  //文件空间,file's contents main space
	DataEnd  		= PlotFileBuf;
	bFilehigh 		= 0;
	bFilehigh_read  = 0;
	FileBytes_All 	= 0L;
//	zip_cc 	= zip_cc_last = 0;
//	zip_bit	= zip_bit_last = 7; // 已用bit 值
}

//恢复数据区
void ResumFileSpace(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	//if(repeatcutable)
	//{
		DataHead = PlotFileBuf;  //文件空间,file's contents main space
		bFilehigh = 0;
	//}
	EnableInterrupt;

}

//------------------------------------------
INT8U SetSem_Flg(U32 flagbit)	// 设置 Set_Flg 标志位
{
	INT8U os_err;
	char str[15];
	OSFlagPost( Sem_Flg, (OS_FLAGS)flagbit, OS_FLAG_SET,  &os_err ); // 
	if(os_err != OS_ERR_NONE){
		sprintf(str,"0x%hX",flagbit);
		OSprintf(str,os_err);	// 显示出错码 
	}
	return os_err;
} 



//----------------------------------
void sciram_ini(void)  // 上电初始化 , 开中断前 
{
	IniFileSpace();		//文件空间初始化

	ScicRxBuf[0] = 0;

}


//void IncDataPoint(char **p)
//{
//	unsigned long len = (*p) - PlotFileBuf;
//
//	if( len < HPGLDATASIZE )
//		(*p)++;
//	else
//	{
//		*p = PlotFileBuf;  // 内 存 开 始 循 环 ,   则 不 能 重 新 切 割 ,  因 最 早 的 数 据 已 破 坏 .
//		repeatcutable = 0;  //clear repeat cut able flag
//	}
//}

extern I32 Maxcharaddr;
//void IncDataPoint_Page(unsigned char **p)
//{
//	(*p)++;
//	if((long)*p >= Maxcharaddr){
//		*p = PlotFileBuf;
//		repeatcutable = 0;  //clear repeat cut able flag
//	}
//}


//void CheckDataPoint(unsigned char **p)
//{
//	long len;
//	len = *p - PlotFileBuf;
//	if(len < 0) len += HPGLDATASIZE;
//	else if(len > HPGLDATASIZE) len -= HPGLDATASIZE;
//	else len = 0;
//	*p = PlotFileBuf + len;
//}
 

//extern int  FillDataToBuff(char *src,char *tar,Uint16 len) ;
int SCIBBeCanDMA2(int len)	// 必须 关中断 调用   能否使用 DMA2 , 写 显示缓存 FillDataToBuff SCIBTXBUFSIZE ScibTxBuf
{
	//CPU_SR_ALLOC();
	int remlen;

	//DisableInterrupt;
	if(ScibWritePtr == ScibSendPtr) {
		ScibWritePtr = ScibSendPtr = 0;	// 便于 DMA 
		remlen = SCIBTXBUFSIZE-1;	// 全长 
	}
	//EnableInterrupt;
	else if(ScibWritePtr > ScibSendPtr) // ScibWritePtr --> SCIBTXBUFSIZE
	{
		remlen = SCIBTXBUFSIZE - ScibWritePtr;
	}else{ //ScibWritePtr 小 --> ScibSendPtr 
		remlen = ScibSendPtr - ScibWritePtr - 1;
	}
	if(remlen > len ) 	return 1; // 可以 DMA
	else				return 0; // 步算 
}

int SCIABeCanDMA2(int len)	// 必须 关中断 调用   能否使用 DMA2 , 写 显示缓存 
{
	//CPU_SR_ALLOC();
	int remlen;

	//DisableInterrupt;
	if(SciaWritePtr == SciaSendPtr) {
		SciaWritePtr = SciaSendPtr = 0;	// 便于 DMA 
		remlen = SCISENDBUFSIZE-1;	// 全长 
	}
	//EnableInterrupt;
	else if(SciaWritePtr > SciaSendPtr) // SciaWritePtr --> SCISENDBUFSIZE
	{
		remlen = SCISENDBUFSIZE - SciaWritePtr;
	}else{ //SciaWritePtr 小 --> SciaSendPtr 
		remlen = SciaSendPtr - SciaWritePtr - 1;
	}
	if(remlen > len ) 	return 1; // 可以 DMA
	else				return 0; // 步算 
}


//------------------------SCI a-----------------------------------------
//------initialize for data serial-------
extern F32 FtoINT(F32 x);
void scia_fifo_init()
{
   //F32 SCIA_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIA_FREQ*8))-1);
   SciaRegs.SCICCR.all =0x0007;   // 1 stop bit,  No loopback
                                  // No parity,8 char bits,
                                  // async mode, idle-line protocol
   SciaRegs.SCICTL1.all =0x0003;  // enable TX, RX, internal SCICLK,
                                  // Disable RX ERR, SLEEP, TXWAKE
   SciaRegs.SCICTL1.bit.RXERRINTENA = 1;	//Enable Rx ERR interrupt;

   SciaRegs.SCICTL2.bit.TXINTENA =0;
   SciaRegs.SCICTL2.bit.RXBKINTENA =1;
   SciaRegs.SCIHBAUD = 0x0000;
   SciaRegs.SCILBAUD = SCIA_PRD;
   //SciaRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back
   SciaRegs.SCIFFTX.bit.SCIRST = 0;	//clear txfifo
   SciaRegs.SCIFFTX.all=0xC024;		//once 4bytes for tx int
   SciaRegs.SCIFFRX.all=0x002c;		//12bytes interrupt. 12*10us=120us 一次中断。 1ms receive 10 bytes then rx int;
   SciaRegs.SCIFFCT.all=0x0008;		// 延迟 8 

   

   //SciaRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset
   SciaRegs.SCICTL1.bit.SWRESET = 1;	//Enable scia
   SciaRegs.SCIFFTX.bit.TXFIFOXRESET=1;
   SciaRegs.SCIFFRX.bit.RXFIFORESET=1;
}
//-------interrupt for data serial----------
// Tx 发送
interrupt void sciaTxFifoIsr(void)// interrupt
{
	Uint16 i;

	OSIntEnter();
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX
	if(SciaSendPtr != SciaWritePtr )
	{
    	for (i = 16 - SciaRegs.SCIFFTX.bit.TXFFST; (i > 0) && (SciaSendPtr != SciaWritePtr); i --)
		{//
   			SciaRegs.SCITXBUF =SciaTxBuf[SciaSendPtr++];
			if(SciaSendPtr >= SCISENDBUFSIZE ) SciaSendPtr=0;
		}
	}
	
	//transfer completely then close seriala
	SciaRegs.SCIFFTX.bit.TXFFINTCLR=1;	// Clear SCI Interrupt flag
	if(SciaSendPtr == SciaWritePtr)  //transfer completely then close Txa
	{
		SciaRegs.SCIFFTX.bit.TXFFIENA = 0;	// Disable 
	}
    
	PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;	//0x100;       // Issue PIE ack
	OSIntExit();
}

//---------------------------------------------
//int GetOperaInProtocolBuf_interrupt(bufferqueue * pReceive)
//{
//	int opera;
//	unsigned int temp0,temp1;
//	char *buf = (char *)pReceive->RecBuf;
//
//	temp0=buf[4];   //4
// 	temp1=buf[5];   //5
//	if(temp0 > '9')	temp0 -= '7';
//	else			temp0 -= '0';
//	if(temp1 > '9') temp1 -= '7';
//	else			temp1 -= '0';
//	opera =(temp0<<4) + temp1; //取帧号
//	return opera;
//}

extern bufferqueue  SciaRx_NotFile_cmd;
void ReadSicaToIntBuff() // Only use in interrupt. 只能中断调用. 否则出错.   会 激活 线程 SciaAndKeyRep_thread 调用 ScaCmdRepandGetKey。取 sica 数据 到 SciaRx_interrupt 中, 并应答 PC
{
	int len = SciaRegs.SCIFFRX.bit.RXFFST;
	int opera;

	if(len)  
	{
		bufferqueue * pReceive = KoryDataFillToXram_2();	//返回 0 表示 未找到尾   。 取数据到 SciaRx_interrupt 中 // in interrupt，
		if(pReceive != (bufferqueue *)0)  //已接收到尾，表示有一帧数据则处理
		{
			int oldpend,len;

			//---- 移指针 ------
			pReceive->pExtraStr = (unsigned char *)1; 	//	有数据
			if(!MoveQUEDataP(&SciaRx_interrupt,&oldpend)) // 移动指针 保存 ,换另一组存贮 ,
			{	// 换 缓存 SciaRx_NotFile_cmd 处理 接收的数据
				pReceive->pExtraStr = (unsigned char *)0; 	// 本部数据 不能用
				len = SciaRx_NotFile_cmd.Data_l = pReceive->Data_l;
				// 4 种 数据 作废 的条件，  Extr无位置， zip初始化， zipFrame 解码 则数据作废
				if( len > 250 ||
					(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0) || /* 数据 太长 或 上次未处理 则 作废*/
					(pReceive->cmd == RECEIVER_INIT) || /* ZIP 文件初始化*/
					(pReceive->cmd == RECV_FILE))
				//if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0)
				{// 太快, 丢弃 ，数据被 废弃
					if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0)  SetSem_Flg(0x0400);	//  会 激活 线程
					opera = pReceive->opera;	// GetOperaInProtocolBuf_interrupt(pReceive);
					SendDatasToSCIA_2_interrupt(RECEIVE_NAK,opera,0,(char *)pReceive->RecBuf); //向 PC 发送 该 帧被 拒绝
					ssprintf(" REV_Ignor ");
					//ESTOP0;
					//SetSem_Flg(0x0400);	//  会 激活 线程 SciaAndKeyRep_thread , 处理上次数据
					return;
				}
				// 转移 接收的数据，不可能是 RECV_FILE,RECEIVE_INIT 两指令
				memcpy(SciaRx_NotFile_cmd.RecBuf,pReceive->RecBuf,len );	// 转移数据
				SciaRx_NotFile_cmd.cmd = pReceive->cmd;
				SciaRx_NotFile_cmd.len = pReceive->len;
				SciaRx_NotFile_cmd.opera = pReceive->opera;
				SciaRx_NotFile_cmd.pExtraStr = (unsigned char *)1;	// = pReceive->Data_l;
				SetSem_Flg(0x0400);	//  会 激活 线程 SciaAndKeyRep_thread 调用 ScaCmdRepandGetKey。 Sem_Flg 0x0400  OSFlagPost( Sem_Flg, (OS_FLAGS)0x0400, OS_FLAG_SET,  &os_err ); //

			}else{
			//----- 设置 有数据  标志 ----SciaRx_NotFile_cmd---------
				SetSem_Flg(0x0400);	//  会 激活 线程 SciaAndKeyRep_thread 调用 ScaCmdRepandGetKey。 Sem_Flg 0x0400  OSFlagPost( Sem_Flg, (OS_FLAGS)0x0400, OS_FLAG_SET,  &os_err ); //
			}
		}
	}  
}




//RX 接收
interrupt void sciaRxFifoIsr(void)
{
	
	OSIntEnter();
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX 

	if(SciaRegs.SCIRXST.bit.RXERROR)  //if scia error ,do clear scia
	{
		SciaReset(0);
		SciaReset(1);
	}

	ReadSicaToIntBuff();	// 取 sica 数据 到 SciaRx_interrupt 中, 并应答 PC

	SciaRegs.SCIFFRX.bit.RXFFOVRCLR = 1;
	SciaRegs.SCIFFRX.bit.RXFFINTCLR = 1;

	PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;	//0x100;       // Issue PIE ack
	OSIntExit();
}

//----------------SCI-B programmer-------------------
//-------命令 交互式通道----------------------------
//----init for command serial
void scib_fifo_init()
{
   //F32 SCIB_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIB_FREQ*8))-1);
   ScibRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback
                                   // No parity,8 char bits,
                                   // async mode, idle-line protocol
   ScibRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,
                                   // Disable RX ERR interrupt, SLEEP, TXWAKE
   ScibRegs.SCICTL1.bit.RXERRINTENA = 1;	//Enable Rx ERR interrupt;

   ScibRegs.SCICTL2.bit.TXINTENA =0;
   ScibRegs.SCICTL2.bit.RXBKINTENA =1;
   ScibRegs.SCIHBAUD    =0x0000;
   ScibRegs.SCILBAUD    =SCIB_PRD;
   //ScibRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back
   ScibRegs.SCIFFTX.bit.SCIRST = 0;	//clear txfifo

   ScibRegs.SCIFFTX.all=0xC028;  //once 8bytes for tx int, TXFFINT enable 
   ScibRegs.SCIFFRX.all=0x002a;	 //1ms 10bytes, receive 10 bytes then rx int;
   ScibRegs.SCIFFCT.all=0x0000;
   
	
   //ScibRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset
   ScibRegs.SCICTL1.bit.SWRESET = 1;	//enable scib
   ScibRegs.SCIFFTX.bit.TXFIFOXRESET=1;
   ScibRegs.SCIFFRX.bit.RXFIFORESET=1;
   

}

// interrupt for command serial, use for status display
interrupt void scibTxFifoIsr(void)//
{
   	Uint16 i;

	OSIntEnter();
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX
   //--------send str-------------
	if(ScibSendPtr != ScibWritePtr )
	{
    	for (i = 16 - ScibRegs.SCIFFTX.bit.TXFFST; (i > 0) && (ScibSendPtr != ScibWritePtr); i --)
		{//
   			ScibRegs.SCITXBUF =ScibTxBuf[ScibSendPtr++];
			if(ScibSendPtr >= SCIBTXBUFSIZE) ScibSendPtr = 0;
		}
	}
	
	//-------continue send str deal------------
	ScibRegs.SCIFFTX.bit.TXFFINTCLR=1;	// Clear SCI Interrupt flag
 	if(ScibSendPtr == ScibWritePtr )	//close interrupt
	{
		 ScibRegs.SCIFFTX.bit.TXFFIENA = 0;  	//disable
    }

	PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;	// 0x100;       // Issue PIE ack
	OSIntExit();
}

// interrupt for command serial
interrupt void scibRxFifoIsr(void)
{
	OSIntEnter();
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX
	ReadScibTimer = 2; // 10ms 取尾数 
	ReadFlush_scib();   //取数

	if(ScibRegs.SCIRXST.bit.RXERROR)	//if error clear error
	{
		ScibReset(0);
		ScibReset(1);
	}


//SCIBRXOUT:
	ScibRegs.SCIFFRX.bit.RXFFOVRCLR = 1;
	ScibRegs.SCIFFRX.bit.RXFFINTCLR = 1;

	PieCtrlRegs.PIEACK.all = PIEACK_GROUP9;	//0x100;       
	OSIntExit();
}

//-------------sci_c--------------------
//sc显示串口
void scic_fifo_init()
{
   //F32 SCIC_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIC_FREQ*8))-1);
   ScicRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback
                                   // No parity,8 char bits,
                                   // async mode, idle-line protocol
   ScicRegs.SCICCR.bit.STOPBITS = 1; // 2 stop bit;
   ScicRegs.SCICCR.bit.PARITY = 1;		//even parity 偶校验
   ScicRegs.SCICCR.bit.PARITYENA = 1;

   ScicRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,
                                   // Disable RX ERR interrupt, SLEEP, TXWAKE
   ScicRegs.SCICTL1.bit.RXERRINTENA = 1;	//Enable Rx ERR interrupt;

   ScicRegs.SCICTL2.bit.TXINTENA =0;
   ScicRegs.SCICTL2.bit.RXBKINTENA =1;
   ScicRegs.SCIHBAUD    =0x0000;
   ScicRegs.SCILBAUD    =SCIC_PRD;
   //ScicRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back
   ScicRegs.SCIFFTX.bit.SCIRST = 0;	//clear txfifo
   ScicRegs.SCIFFTX.all=0xC028;  //TXFFINT enable 
   ScicRegs.SCIFFTX.bit.TXFFIENA = 0;	// 先禁 止 TXFFINT
   ScicRegs.SCIFFRX.all=0x002a;  //1ms 4 字符, 0x002a = receive 10 bytes
   ScicRegs.SCIFFCT.all=0x0000;
   
	
   //ScicRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset
   ScicRegs.SCICTL1.bit.SWRESET = 1;	//enable scib
   ScicRegs.SCIFFTX.bit.TXFIFOXRESET=1;
   ScicRegs.SCIFFRX.bit.RXFIFORESET=1;
}

//BOOL( *pxMBFrameCBTransmitterEmpty ) ( void ) = 0;
extern CutterParaInfo m_Para;
//interrupt for sc 
interrupt void scicTxFifoIsr(void)//
{
    Uint16 i;
	int len;

    //CPU_CRITICAL_ENTER();// 中断已关, 不需要再关 
    OSIntEnter();					/* 中断 短  计数 */
    //CPU_CRITICAL_EXIT();	
 	BSP_IntEn(BSP_INT_ID_INT8);  // IER8 ,SCIC---TX,RX
	len=ScicRegs.SCIFFTX.bit.TXFFST;

	if(ScicTxBuf_L != ScicTxReadPtr)
	{
 		for (i = 15 - len; (i > 0) && (ScicTxBuf_L != ScicTxReadPtr); i --)
		{
   			ScicRegs.SCITXBUF =ScicTxBuf[ScicTxReadPtr ++];	
			if(ScicTxReadPtr >=SCICTXBUFSIZE) ScicTxReadPtr = 0;
		}
	}
	//-------continue send str deal------------	
	
	ScicRegs.SCIFFTX.bit.TXFFINTCLR=1;	// Clear SCI Interrupt flag
	if(ScicTxBuf_L == ScicTxReadPtr)	//完成
	{		
		ScicRegs.SCIFFTX.bit.TXFFIENA = 0;  //禁止TXC中断
		xMBRTUTransmitFSM();  // 调用 发送完成 后处理函数,  根据 状态  设置 发送完成标志, 无定时
	}
 
	PieCtrlRegs.PIEACK.all = PIEACK_GROUP8;	//bit.ACK8 = 1;  //1;      // Issue PIE ACK

    OSIntExit();	// 开启 任务切换 
				         
 }
 
//SC Display contents
I16 SCICRevFrameTimer = -1;
extern CutterParaInfo m_Para;
int sciccnt = 0;
interrupt void scicRxFifoIsr(void)//
{
	// 中断已关, 不需要再关 
    //CPU_CRITICAL_ENTER();
    OSIntEnter();					/* 中断 短  计数 */
    //CPU_CRITICAL_EXIT();
 	BSP_IntEn(BSP_INT_ID_INT8);  // IER8 ,SCIC---TX,RX

	ReadFlush_scic();	// 不需要 设置 处理标志, 在 定时器中 设 标志 	// 有数 取数  10ms 分隔 

	ScicRegs.SCIFFRX.bit.RXFFOVRCLR = 1;
	ScicRegs.SCIFFRX.bit.RXFFINTCLR = 1;

	if(ScicRegs.SCIRXST.bit.RXERROR)  //if scic error ,do clear scic
	{
		ScicReset(0);
		ScicReset(1);
	}

	PieCtrlRegs.PIEACK.all = PIEACK_GROUP8;	// bit.ACK9 = 1;

	OSIntExit();	// 开启 任务切换 

}


//---------reset sci error------------------

void ScicReset(int x)
{
	if(x) ScicRegs.SCICTL1.bit.SWRESET = 1;
	else  ScicRegs.SCICTL1.bit.SWRESET = 0;	
}
void SciaReset(int x)
{
	if(x) SciaRegs.SCICTL1.bit.SWRESET = 1;
	else  SciaRegs.SCICTL1.bit.SWRESET = 0;	
}
void ScibReset(int x)
{
	if(x) ScibRegs.SCICTL1.bit.SWRESET = 1;
	else  ScibRegs.SCICTL1.bit.SWRESET = 0;
}
//--------------------use for scia tx interrupt--------------

//--------------------use for scib tx interrupt--------------
//only use in interrupt,use for string,
void ScibSendDataInInterrupt(const char *data)  //Only use in interrupt  一次最多 传 30 字节 
{
	int i;
	if(*data == 0) return;	//no datas
	for(i=0; i< 40; i++)	// 每次最多 40 字符
	{
		if(*data == 0)	break;
		InsertCharToScibTxBuf(*data);	// 送入发送区 
		data++;
	}
	if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0) 
		ScibRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable // 开启发送中断 

}


//only be used in interrupt
//get scib remain data
void ReadFlush_scib(void) //  SCIB 监控口,  use in interrupt 
{
 	int leng;
	char cc;
	//int len;
	int bSend;

	
	//---------------------------------
	if(ScibRegs.SCIRXST.bit.RXERROR)	//if error clear error
	{
		ScibReset(0);
		ScibReset(1);
	}
	leng = 	 ScibRegs.SCIFFRX.bit.RXFFST;
	if(0 == leng)	return; 
	if(leng)	bSend = 1;
	else		bSend = 0;
	// ------取 缓 存 区 space = leng --------
    while(leng)
    {
		leng--;
		//--- 换   ---------------
		cc = ScibRxBuf[ScibReceivePtr] = ScibRegs.SCIRXBUF.all;
		InsertCharToScibTxBuf(cc);	// return cc 填入发送区, 若满则覆盖以前的, 保证交互不越界,
		ScibReceivePtr++; // 接收指针 
		if(ScibReceivePtr >=SCIBRXBUFSIZE) ScibReceivePtr--;  //保证交互不越界

		//-----交互式命令处理--------------
		if(cc == 0x0d)	//回车
		{
			CommandDeal();
			InsertCharToScibTxBuf(0x0a);	//change row, return cc 填入发送区, 若满则覆盖以前的, 保证交互不越界,
			ScibReceivePtr = 0;
		}
		else if(cc == 0x08)	//break 退格
		{
			InsertCharToScibTxBuf(' ');	//delete  填入发送区, 若满则覆盖以前的, 保证交互不越界,
			InsertCharToScibTxBuf(cc);	// 填入发送区, 若满则覆盖以前的, 保证交互不越界,
			ScibReceivePtr -= 2;
			if(ScibReceivePtr < 0) ScibReceivePtr = 0;
		}
	}
    //--------------- 中断 关闭 则 开 中断 发送 -------------
	if(bSend) 
	{   // 开启发送中断 
		if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0) 
			ScibRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable // 开启发送中断 
	}
}
int IsRxcBuff() // use in interrupt 
{

	if((End1No-Head1No) != 0)
		return 1;	// 有数
	else
		return 0;	// 无数 
}
int GetRxcLen() // 取 rxc 长度 
{
	int len;
	CPU_SR_ALLOC();
	DisableInterrupt;
	len=End1No-Head1No;
	if(len<0) len+= SCICRXBUFSIZE;
	len = SCICRXBUFSIZE-len;         // 300 
	EnableInterrupt;
	return len;
}

int bEnableScic = 0;
int SccPanneltimer = -1;  // 手操器 定时器
timeCallback_x SccPanneltimer_callback;
//get scic remain data
BOOL ( *SciReceiveDataDeal ) ( void )= xManualPannelFSM; // sci 232 方式 接收处理。 中断调用
void IniScicComMode(int b485Mode)
{
	if(b485Mode)	SciReceiveDataDeal = xMBRTUReceiveFSM; // 485 方式
	else			SciReceiveDataDeal = xManualPannelFSM; // 232 方式
}

int ReadFlush_scic(void)  //in interrupt
{
    Uint16 i;
	int leng;
	int len;

	leng=ScicRegs.SCIFFRX.bit.RXFFST;
	if(0 == leng)	{
		//if(Head1No != End1No)  SciReceiveDataDeal(0);	// 马上执行
		return 0;
	}
	// 取 缓 存  剩 余 长 度 	
	len=End1No-Head1No;
	if(len<0) len+= SCICRXBUFSIZE;
	len = SCICRXBUFSIZE-len;         // 300 
	if(len>0) len--;
	if(leng>len)   	len = leng - len; 	// len 为放不下的字符数  
	else			len = 0;
	//
	// 取 要 取 的 字 符 插 入 队 列 
	for(i=0;i<(leng-len);i++) // 放 下的字符 
	{
		ScicRxBuf[End1No]=ScicRegs.SCIRXBUF.all&0x00ff;	//
		EndAdd1;  //usRcvBufferPos
	}
	// 取 放 不 下 的 字 符, 覆 盖 以 前 数 据 
	for(i=0; i<len;i++)
	{
		ScicRxBuf[End1No]=ScicRegs.SCIRXBUF.all&0x00ff;
		EndAdd1; //usRcvBufferPos
		HeadAdd1;
	}
	//--------- check if enable ---------
	if(ScicRegs.SCIRXST.bit.RXERROR)  //if scic error ,do clear scic
	{
		ScicReset(0);
		ScicReset(1);
	}
	//-----------是否开启检测 , 未开启 接收 则 数据 丢失 ------------------------
	if(!bEnableScic)	
	{  End1No = 0; Head1No = 0;  }

	//------------功能 响应 ------------------
	SciReceiveDataDeal();	// 数据处理 根据 IS485COMMOD 分别选  xMBRTUReceiveFSM 还是 xManualPannelFSM
	//xMBRTUReceiveFSM(); // 485 用 根据 状态 设置 10ms 定时器, 并回调 函数
	//xManualPannelFSM(); // 232   用 调用 接收处理 函数 , 6ms 后由 定时器调用

	return leng;
}

//----------------------------------------------------------
// 用于主程
void WritePortSCIA_A(char *data,int lenx) // Use in main
{
	int len;
	int i;
	char cc;

	if(*data == 0) return;	//no datas

	len = SciaWritePtr - SciaSendPtr;
	if(len < 0)  len += SCISENDBUFSIZE;
	len = SCISENDBUFSIZE - len;
	len--;

	if(len > lenx) len = lenx;

	if(SCIABeCanDMA2(len))// DMA	
	{ memcpy(&SciaTxBuf[SciaWritePtr],data,len);  SciaWritePtr += len; } // FillDataToBuff(data,&SciaTxBuf[SciaWritePtr],len);
	else // 步算 
	{
		for(i=0; i<len; i++)  // 小 于 lenx 则 下 次 发 送 
		{
			cc = *data;
			SciaTxBuf[SciaWritePtr++] = cc; //transfer
			if(SciaWritePtr >= SCISENDBUFSIZE) SciaWritePtr = 0;
			data++;
		}	
	}	
	//---- 覆盖 , 没必 要 -----
	//lenx -= len;
	//for(i=0;i<lenx;i++) // 
	//{
	//	cc = *data;
	//	SciaTxBuf[SciaWritePtr++] = cc; //transfer
	//	if(SciaWritePtr >= SCISENDBUFSIZE) SciaWritePtr = 0;
	//	SciaSendPtr++;
	//	if(SciaSendPtr >= SCISENDBUFSIZE) SciaSendPtr = 0;
	//	data++;
	//}
	if(SciaRegs.SCIFFTX.bit.TXFFIENA == 0) SciaRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable 
    if(PieCtrlRegs.PIEIER9.bit.INTx2 ==0) PieCtrlRegs.PIEIER9.bit.INTx2 = 1;     // PIE Group 9, INT2
}

//---------------------------------------------------------------
//  以下程序只能在主程序中调用,不能在中断中使用,否则出错
//---------------------------------------------------------------
//发完才返回
//-------------------------send to scia--------------------------
//Send data to SCIa
//can't use in interrupt,use for string,
void WritePortSCIA(char *data,int lenx) // Use in main 
{
	int len;
	//int i;
	CPU_SR_ALLOC();
	int finish;


	if(*data == 0) return;	//no datas
	if(lenx > SCISENDBUFSIZE)	return;	// 一帧 太大, 发不出 

	finish = 0;
	do
	{
		DisableInterrupt;	//disable interrupt
		len = SciaWritePtr - SciaSendPtr;
		if(len < 0)  len += SCISENDBUFSIZE;
		len = SCISENDBUFSIZE - len;
		len--;
		if(len > lenx)	
		{
			WritePortSCIA_A(data,lenx);	// 够则发送 
			finish = 1; // 设 退 出 标 志  
		}
		EnableInterrupt;


		DisableInterrupt;
		if(SciaRegs.SCIFFTX.bit.TXFFIENA == 0) SciaRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable 
	    if(PieCtrlRegs.PIEIER9.bit.INTx2 ==0) PieCtrlRegs.PIEIER9.bit.INTx2 = 1;     // PIE Group 9, INT2
		EnableInterrupt;

		if(finish == 0)		US_DELAY(500);	//DELAY 500US

	} while(finish == 0);
}


//-------------------------------------------------------
void InsertCharToScibTxBuf(char cc)  // use in interrupt, 覆盖以前的 
{
	ScibTxBuf[ScibWritePtr++] = cc; //transfer
	if(ScibWritePtr == ScibSendPtr)	// 已加后相等 表示 无空间, 覆盖以前的
	{
		ScibSendPtr++;
		if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;
		if(ScibSendPtr >= SCIBTXBUFSIZE)  ScibSendPtr = 0;
	}
	else
	{
		if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;
	}
}

int GetDisplayBufflen()
{
	int len;
	//CPU_SR_ALLOC();

	//DisableInterrupt;  // 关中断 
	len = ScibWritePtr - ScibSendPtr;  //  环形队列长度 ,
	if(len < 0)  len += SCIBTXBUFSIZE;  // 环形队列长度  
	len = SCIBTXBUFSIZE - len; // 计算剩余空间
	//EnableInterrupt;
	return len;
}

// 向 循环队列 ScibTxBuf 中填数 , 返回已填个数 
int InsertToScibTxBuf(char *data,int lenx) // use in main, 关闭中断 
{
	int len;
	int i;
	char cc;

	CPU_SR_ALLOC();

	DisableInterrupt;  // 关中断 
	len = GetDisplayBufflen();
	if(len < 1)		len = 0; // 计算剩余空间
	else			len -= 1; // 计算剩余空间
	if(lenx > len)  lenx = len; //剩余空间不够则按 剩余空间量 
	
	if(SCIBBeCanDMA2(lenx))	// DMA  
	{ memcpy(&ScibTxBuf[ScibWritePtr],data,lenx); ScibWritePtr += lenx; }//FillDataToBuff(data,&ScibTxBuf[ScibWritePtr],lenx);
	else // 步算 
	{
		for(i=0; i<lenx; i++) // 发送 
		{
			cc = *data;
			ScibTxBuf[ScibWritePtr++] = cc; //transfer
			if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;
			data++;
		}	
	}
	EnableInterrupt;  // 开中断 
	

	return lenx;

}

//Send data to SCIb
//can't use in interrupt,use for string,
//发完才返回
void WritePortSCIB(char *data,int lenx) // use in main
{
	int len;
	int finish;
	CPU_SR_ALLOC();
	volatile int cnt = 0;

	if(lenx <= 0) return;	//no datas
	finish = 0;
	len = InsertToScibTxBuf(data,lenx); 	// 向发送填数 
	do
	{
		lenx -= len;
		if(lenx == 0) 
		{
			finish = 1;
			len = 1;
		}
		DisableInterrupt;
		if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0) 
			ScibRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable 
		EnableInterrupt;

		if(finish == 0)	
		{
			US_DELAY(400);	//DELAY 500US
			len = InsertToScibTxBuf(data,lenx); 	// 向发送填数 
			if(len == 0 )
			{
				cnt++; 
				if( cnt >= 2){	// 连续 1ms 无 则 退出 
					finish = 1;		// 显示 死
				}
			}else {
				cnt = 0;}
		}

	}while(finish == 0);
}

//Send data to SCIc
//can't use in interrupt,use for string,
//发完才返回
void WritePortSCIC(char *data,int lenx)  // use in main
{
	int len;	//length;
	int i;
	char cc;
	int finish;
	CPU_SR_ALLOC();

	if(!bEnableScic)	return;	// 未开始 
	if(lenx >500) lenx = 500;	// 超 500 则退出 
	if(lenx <= 0) return;	//no datas

	finish = 0;
	do
	{
		DisableInterrupt;	//disable interrupt
		//get buffer space length
		if(ScicTxBuf_L == ScicTxReadPtr) ScicTxBuf_L = ScicTxReadPtr =0;
		len = ScicTxBuf_L - ScicTxReadPtr;
		if(len < 0)  len += SCICTXBUFSIZE;
		len = SCICTXBUFSIZE - len;
		len--;
		//---- 写 入 中 断 发 送 缓 存 ------
		if(len > lenx) len = lenx;
		if(ScicTxBuf_L == ScicTxReadPtr) // 无数据 
		{
			memcpy(ScicTxBuf,data,len);	//复制数据 , 加快速度 
			ScicTxBuf_L += len;
			data += len;
		}else{
			for(i=0; i<len; i++)
			{
				cc = *data;
				ScicTxBuf[ScicTxBuf_L++] = cc; //transfer
				if(ScicTxBuf_L >= SCICTXBUFSIZE) ScicTxBuf_L = 0;
				data++;
			}
		}		
		EnableInterrupt;

		lenx -= len;
		if(lenx == 0) 
		{
			finish = 1;
			len = 1;
		}
		DisableInterrupt;
		if(ScicRegs.SCIFFTX.bit.TXFFIENA == 0) ScicRegs.SCIFFTX.bit.TXFFIENA = 1;	// enable 
		EnableInterrupt;

		if(finish == 0)		US_DELAY(1000);	//DELAY 2ms

	}while(finish == 0);
}

void EnableScicRxTx()
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	End1No = Head1No = 0; // 接收 清 0 
	ScicTxBuf_L = ScicTxReadPtr = 0; // 发送清 0
	bEnableScic = 1;	// 允许 
	EnableInterrupt;

}

void DisableScicRxTx()
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	End1No = Head1No = 0; // 接收 清 0 
	ScicTxBuf_L = ScicTxReadPtr = 0; // 发送清 0
	bEnableScic = 0;	// 允许 
	EnableInterrupt;
}


void eMBWritePortSCIC(char *data,int lenx) // 485 方式 写 scic 
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	ScicTxBuf_L = ScicTxReadPtr = 0;
	EnableInterrupt;
	WritePortSCIC(data,lenx); // 
}


extern bool HPGLFull(void);
extern BOOL bHPGLFULL;
void SciaTimeoverChk(void)
{

	if(bHPGLFULL)	HPGLFull();  // 清 除   50ms/ 次 已 满 则 检 测  直 到 bHPGLFULL = 0  

	ReadSicaToIntBuff();	// 取 sica 数据 到 SciaRx_interrupt 中, 并应答 PC
}

//--------------------------------
int PT3Timer;
void IniPT3Timer(int val)  // 初始化 PT3Timer 的
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	PT3Timer = val;
	EnableInterrupt;
}



//------------双横梁 互斥信号 检测用 ---------------------
//extern void MutexSignal_SelfCheck();

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// 10ms one time
// Not is group interrupt, So don`t use PIEACK reg
//20ms for Xmode transfer timeout
//100ms show offset coordinate
extern void FindHomeGreenFlash(); //Timer1 use for Green Led
//extern U16 SendCoordinateTimer;
int FuMoTimer;
//int bSendCoor = 0;
extern void setTimer1(Uint32 value) ;
extern Uint32 elapsed_time;
extern Uint32 last_PRD_val;
//U32 testTimer = 2000000;	// 2s 
interrupt void cpu_timer1_isr(void) // 定时分发 时钟, 非 10ms.  XINT13 timer1,  _10ms Line, 定时分发用
{
	CPU_INT08U err;	



    OSIntEnter();					/* 中断 嵌套 计数 */
 	BSP_IntEn(BSP_INT_ID_INT13);	// timer1 先 开启 定时 中断

	elapsed_time = 0L;
	last_PRD_val = 0xFFFFFFFF;
	//------ 时间到 触发 ---------------------
	//err = OSSemPost( AppTaskObjSem); // T1 定时 触 发   
	err = SetSem_Flg(0x0100);	//Sem_Flg 0x0100  OSFlagPost( Sem_Flg, (OS_FLAGS)0x0100, OS_FLAG_SET,  &err ); // 触 发 T1 定时 分发   
	if(err != OS_ERR_NONE){
		ErrorMessage("\n FLG_ER:");  // 应急发 送, 无完整性 限止
		//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
	}

	
	OSIntExit();	// 开启 任务切换 

}

extern void ADC_Aki_UpDown_Cal();
extern void IoPenUpDwon_interrupt(); // 中断 IO 调用 
// Only use in interrupt 
void _10msInterruptEvent(void) //_10ms 扫描 事件响应
{

	//-------- Read rem data form fifo scib---30ms---
	if(ReadScibTimer)	ReadScibTimer--;
	else
	{
		ReadScibTimer = 2;	// 20ms
		ReadFlush_scib();	//scib data remain
	}

	//-----Get char time over check -------------------
	if(GetCharTimer > 0) GetCharTimer--;  //hpgl解码时无数据时间

	//---- LCD show coordinate-----------
	FuMoTimer++;  // 覆 膜 计 时  ,10ms
	PT3Timer++;		// PT3 计 时,  10ms
//	IoPenUpDwon_interrupt(); // 中断 IO 调用  

	//------ 刀智 能 ADC 上升可 下降 计算, 10ms 一次  -------
	//ADC_Aki_UpDown_Cal();  // 计算 	dtAdc_Aki_10ms ， last_Aki_10ms


	//------- 刀 智 能 断 线 100ms------------
	if(Glk_ki_Timer > 0) Glk_ki_Timer--;
	if(Glk_ki_Timer == 1) 
	{
		if(bThereSensor)	ShowMessageInterrupt("   Ki BREAK ");  // 有 FZ 板 
	}


	//-------关吸气----------------------
	if(!bXiQitrue)
	{
		if(XiQiTime > 0) XiQiTime--;
		if(XiQiTime == 1) bUPBlade3 = 1;	//关吸气抬刀3,
	}


	//--------- 双横梁 互斥信号 检测用 --------
	//MutexSignal_SelfCheck(); // 互斥信号 开机自检

}
//--------- 手操器 定时 器 ------------

BOOL xManualPannelFSM(void) // 手操器 接收 数据 响应
{
	SccPanneltimer = MDelAlarm(SccPanneltimer,SccPanneltimer_callback);
	SccPanneltimer = MSetAlarm(SccDataScan,7,0,&SccPanneltimer_callback);	// 7ms 定时
	return  TRUE;
}


//---------- the end --------------
//---------- the end --------------
//---------- the end --------------
//---------- the end --------------
