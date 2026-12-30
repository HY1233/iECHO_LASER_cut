
#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"

#include "filecom.h"
#include "kory_COMMAND.h"

//----------------------------
#include "Display_cut.h"
#include "timer.h"


//-----------------------------

#include  <os.h>
#include "uCOS_Display.h"

/* ----------------------- Platform includes --------------------------------*/
#include "port.h"
//#include "dco.h"

/* ----------------------- Modbus includes ----------------------------------*/
#include "mb.h"
#include "mbport.h"
#include <mbframe.h>
#include <mbproto.h>
#include "mbconfig.h"
#include "ModBusEncode.h"
#include "mbrtu.h"
//------------------------------
#include "KoryComm.h"
#include "CutIOdef.h"


//-----------------------------
extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void FlagRepDisp(int bF); 
extern int SetLockHead(int selectIOval);
extern bool WaitMotionIdle(U32 waittime);
extern bool WaitQueueEmpty(U32 waittime);
//extern BOOL LineMoveTo6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,bool bSacc,bool bEnPause,float acc,F32 lExpand,int bFiledu);
extern void scic_fifo_init();
extern void EnableScicRxTx();
extern void DisableScicRxTx();
extern void DELAY_US(unsigned long us);
extern F32 FtoINT(F32 x);

//-------------------------------------------
extern int ctrbit[];
extern CutterParaInfo m_Para;
extern OS_FLAG_GRP *Sem_Flg;
extern 	int   Head1No,End1No;
extern int GetRxcLen(); // 取 rxc 长度
extern unsigned char ScicRxBuf[]; //scic用  256bytes
extern F32 STARTVEL;

//----------------------------
extern int bManualPannel ;

//-------初始化 ------------------------
extern void IniScicComMode(int b485Mode);
int b485Ini = 0;
void InitialSCICToCom()	// scic 手操器初始化
{
	CPU_SR_ALLOC();

    eMBErrorCode    eStatus = MB_ENOERR;
    IniScicComMode(IS485COMMOD); 	// 初始化 接收数据 处理 函数
	if(IS485COMMOD)	// 485 设 			bManualPannel ; //
	{
		bManualPannel = 0 ;  // 设为 485 通信
		do{
			eStatus = eMBInit(MB_RTU,m_Para.ExpandPara[202],3,38400,MB_PAR_NONE ); // 485 地址
			if(eStatus == MB_ENOERR)
			{
				EnableScicRxTx();	// 开启
			}else{
				ESTOP0;	
				FlagRepDisp(FUNCCALLERROR); // ExpandPara[202] 设置错误, 该机型 无 Modbus 功能 , 直到按取消键
			}
		}while(eStatus != MB_ENOERR); // 设置不成功 则不退出
		b485Ini = 1; 	// 设置成功
	}
	else	// 手操器
	{
		bManualPannel = 1;	// 设 为 手操器 通信
		DisableInterrupt;
		scic_fifo_init();	//初始化
		EnableScicRxTx();	// 开启
		EnableInterrupt;
	}
}	

//CmdAddr CmdDataAddr={0x31,0x03,2000,0L,0}; // 读数 设备地址
//CmdAddr WriteDataAddr={0x31,0x03,2000,0L}; // 写数 设备地址
CmdAddr CmdDataAddr={0x31,0x03,2000,0L,0}; // 读数 设备地址
//xMBFunctionHandler xFuncHandlers[MB_FUNC_HANDLERS_MAX]; // = {
//#if MB_FUNC_OTHER_REP_SLAVEID_ENABLED > 0
//    {MB_FUNC_OTHER_REPORT_SLAVEID, eMBFuncReportSlaveID},/* 17 读本机 ID */

//--------------------------------
extern void ClrLastErr();
//extern peMBFrameSend peMBFrameSendCur;
extern eMBErrorCode GetLastErr();
extern xMBFunctionHandler xFuncHandlers;
extern eMBErrorCode xMBFetch4BytesData(CmdAddr *pRecData);
extern eMBErrorCode xMBFetchCHARtoINT(CmdAddr *pRecData);
extern void MBerrShow(const char *ps,eMBErrorCode errCode); // 显示 Modbus 出错信息

#pragma DATA_SECTION(SendFrame,"MODBUSRAMBLOCK");

UCHAR SendFrame[300];	// 发送帧缓存, 通过 原始纪录 生成的最后 485 发送数据


int b485Busy = 0;
eMBErrorCode eMBrwDevice(UCHAR mcAddr,UCHAR cmd,USHORT dataAddr,USHORT CntOrConent,long **pval,int bRead,int *recStr)	// 读/写 485
{
	int i;
	//U32 DelayTime;
	eMBErrorCode errCode1,errCode=MB_ENOERR;
	CPU_SR_ALLOC();


	//--------等 空闲 并加锁 ------------
	while(b485Busy)  // 有其它 线程 调用 则等待
	{
		OSTimeDly(5);	// 等 10ms
	}
	DisableInterrupt;	//OSSchedLock(); // 锁锁定 切换
	b485Busy = 1;	// 防止 其它 线程 调用
	EnableInterrupt;	//OSSchedUnlock();

	//----- 初始 化时, xFuncHandlers.pcmdaddr 已指向 CmdDataAddr----全局变量 ，注: 接收的字符串在 xFuncHandlers.pcmdaddr->RevDataAddr中-----
	xFuncHandlers.pcmdAddr->SlaveMBAddr = mcAddr;
	xFuncHandlers.pcmdAddr->cmd 		= cmd;
	xFuncHandlers.pcmdAddr->dataAddr 	= dataAddr;  // 文件时为  帧号
	xFuncHandlers.pcmdAddr->value 		= **pval;    // 发送数据
	if(bRead)	xFuncHandlers.pxHandler = xMBFetch4BytesData; // 设置 接收 处理函数
	else		xFuncHandlers.pxHandler = 0;
	if(cmd == 0x14 )	{
		xFuncHandlers.pxHandler = xMBFetchCHARtoINT;	// 读写文件纪录  采用  该函数。
	}
	if(recStr && bRead)	xFuncHandlers.pxHandler = 0; // 有
	//------ 发送 -------------
	for(i=0;i<3;i++) // 3次
	{
		// 发送，--SendFrame 帧地址，CntOrConent 个数或 （写）内容。--接收的字符串在 xFuncHandlers.pcmdaddr->RevDataAddr中----
		errCode = eMBRTUSend(mcAddr ,SendFrame,cmd,dataAddr, CntOrConent );  //发送, 接收的字符串在 xFuncHandlers.pcmdaddr->RevDataAddr中-。 发送数据 ，最多等 160ms 接收回应。,接收数据 在

		if(errCode == MB_ENOERR) // 发送 无错
		{
			errCode1 = GetLastErr();	// 取出  接收 错码
			if(errCode1 == MB_ENOERR) break;	// 无错 则 退出
			MBerrShow("\n Rev:",errCode1);	// 显示 出错码
		}
		MBerrShow("\n Send:",errCode);	// 显示 出错码
		ClrLastErr();
	}
	//------- 取字符串 --------------
	if(recStr && bRead) {
		if(errCode == MB_ENOERR ){
			UCHAR *pStr = xFuncHandlers.pcmdAddr->RevDataAddr;
			UCHAR RecLen = pStr[1];	// 取数据长度
			if(RecLen < CntOrConent*2 )	ESTOP0;
			pStr += 2;	// 指向 字符串
			for(i=0; i< RecLen; i++){
				recStr[i] = pStr[i];
			}
			recStr[i] = 0;
		}else{
			recStr[0] = 0;
		}
	}
	//---- 取数 解锁 ---------
	*pval = &xFuncHandlers.pcmdAddr->value;
	DisableInterrupt;	//	OSSchedLock(); // 锁锁定 切换
	b485Busy = 0;	// 开启 其它 线程 调用
	EnableInterrupt;	//OSSchedUnlock();
	return errCode;
}

#define READMODE 	1
#define WRITEMODE	0
eMBErrorCode eMBReadRecoder(UCHAR mcAddr,USHORT recoderno,int cnt_bytes)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = 0;
	long *valx =&value;
	errorCode = eMBrwDevice(mcAddr,0x14,recoderno,cnt_bytes,&valx,READMODE,0); // RecoderData 发送 用 。此处无用，只点位位
	return errorCode;
}
eMBErrorCode eMBReadStr(UCHAR mcAddr,USHORT strAddr,int cnt_bytes,int *pstr)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = 0;
	long *valx =&value;
	errorCode = eMBrwDevice(mcAddr,0x03,strAddr,cnt_bytes,&valx,READMODE,pstr); // RecoderData 发送 用 。此处无用，只点位位
	return errorCode;
}


eMBErrorCode eMBWriteRecoder(UCHAR mcAddr,USHORT recoderno,int cnt_bytes)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = 0;
	long *valx =&value;
	errorCode = eMBrwDevice(mcAddr,0x15,recoderno,cnt_bytes,&valx,WRITEMODE,0); // RecoderData 发送 用 。此处无用，只点位位
	return errorCode;
}


eMBErrorCode eMBReadByCMD(UCHAR mcAddr,USHORT dataAddr,long *pval,int cmd,int cnt_bytes)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = *pval;
	long *valx =&value;
	//long *valx=0L;
	errorCode = eMBrwDevice(mcAddr,cmd,dataAddr,cnt_bytes,&valx,READMODE,0); // RecoderData 此处无用, 纯粹占位用
	if(errorCode == MB_ENOERR) *pval = *valx;
	return errorCode;
}


eMBErrorCode eMBReadBytes(UCHAR mcAddr,USHORT dataAddr,int *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = *pval;
	long *valx =&value;
	errorCode = eMBReadByCMD(mcAddr,dataAddr,valx,3,1);	// 3 读, 1-- 1个 16位
	if(errorCode == MB_ENOERR) *pval = *valx;
	return errorCode;
}

eMBErrorCode eMBReadWord(UCHAR mcAddr,USHORT dataAddr,long *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	return eMBReadByCMD(mcAddr,dataAddr,pval,3,2);	// 3 读, 2-- 2个 16位
}

eMBErrorCode eMBReadBits(UCHAR mcAddr,USHORT dataAddr,long *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	return eMBReadByCMD(mcAddr,dataAddr,pval,2,0x10);	// 2 位 读, 0x10--  16位
}


eMBErrorCode eMBWriteByCmd(UCHAR mcAddr,USHORT dataAddr,long *pval,int cmd)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	eMBErrorCode errorCode;
	long value = *pval;
	long *valx =&value;
	
	errorCode = eMBrwDevice(mcAddr,cmd,dataAddr,value,&valx,WRITEMODE,0); // RecoderData 此处无用, 纯粹占位用
	if(errorCode == MB_ENOERR) // 无错
	{
		if( *pval != *valx) // valx 中为 取回的值
			errorCode = MB_WRITE_ERR; // 写数不成功
	}
	return errorCode;
}

eMBErrorCode eMBWriteBytes(UCHAR mcAddr,USHORT dataAddr,long *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	return eMBWriteByCmd(mcAddr,dataAddr,pval,6);	// 写 参数 命令 6
}


// 写命令 , 送料时 与 PLC 状态同步用
eMBErrorCode eMBWriteBitCMD(UCHAR mcAddr,USHORT dataAddr,long *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
{
	return eMBWriteByCmd(mcAddr,dataAddr,pval,5);  // 位写 命令 5
}

int SendPLCBitCMD(int CmdAddr)	// 发送 PLC 位命令.(  送料 用)
{
	eMBErrorCode errCode;
	long val = 0xFF00;	// 起动位置 1
	if(b485Ini){
		errCode = eMBWriteBitCMD(0x50,CmdAddr,&val);
		if(errCode != MB_ENOERR) return SETPLCERROR;	// 返回设置出错
	}
	return SUCCEED;
}
#define M0 0
#define M1 1
#define M2 2
#define M3 3
#define M4 4
#define M5 5
#define M6 6
#define M7 7
#define M8 8
#define M9 9
#define M10 10
#define M11 11
#define M12 12
#define M13 13
#define M14 14

//---------M0 ~ Mx 发送 ------------
int SendMxBit(int x) //M0 ~ Mx 发送
{
	I16 addrx = 0x0800;
	if(x < 0) { ESTOP0; return SUCCEED; }
	addrx += x;
	return SendPLCBitCMD(addrx); // 发送
}
//---- M0 -------------
int SendPLCTransStart() // PK2, 拉布机, 前进 送料开始 通知 PLC
{
	return SendMxBit(M0);	// M0, return SendPLCBitCMD(0x0800); // 送料开始
}
//---- M1 ----------
int SendPLCTransFinsh() // PK2 送料 结速  , 拉布机 无 。 通知 PLC
{
	return SendMxBit(M1);	//return SendPLCBitCMD(M1); // 送料 终止
}
//-----M2 ---------
int LBJ_Reset() // 拉布机: 复位  PK2: 图文刀1 控制,
{
	return SendMxBit(M2);	//	拉布机: 复位  PK2: 图文刀1 控制,
}
//-----M3 ---------
int PK2_TUWENG2() 		// 拉布机: 无  PK2: 图文刀2 控制,
{
	return SendMxBit(M3);//	拉布机: 无  PK2: 图文刀2 控制,
}
//-----M4 ---------
int LBJ_Pause_start() // 拉布机: 继续  PK2: 除静电 控制,
{
	return SendMxBit(M4);	//	拉布机: 继续  PK2: 除静电  控制,
}
//-----M5 ---------
int LBJ_Cylinder_Up() // 拉布机: 气 缸 抬   PK2: 平台上升,
{
	return SendMxBit(M5);	//	拉布机: 气 缸 抬  PK2: 平台上升
}
//-----M6 ---------
int PK2_Cylinder_Down() // 拉布机: 无  PK2: 平台 下降
{
	return SendMxBit(M6);	//	拉布机: 无  PK2:  平台 下降
}
//-----M7 ---------
int PK2_Alarm_Clean() // 拉布机: 无  PK2: 清 报警 信号
{
	return SendMxBit(M7);	//	拉布机: 无  PK2:  清 报警 信号
}
//-----M8 ---------
int PK2_StartSingle() // 拉布机: 无  PK2: 启动 信号
{
	return SendMxBit(M8);	//	拉布机: 无  PK2:  启动 信号
}
//-----M9 ---------
int SendPLCTransStop() //  拉布机: 送料 取消  PK2: 送料 取消
{
	return SendMxBit(M9);// 拉布机: 送料 取消  PK2: 送料 取消
}
//-----M10 ---------
int SendPLCTransPause() 	//  拉布机: 暂停  PK2: 暂停
{
	return SendMxBit(M10);//  拉布机: 暂停  PK2: 暂停
}
//-----M11 ---------
int SendPLCRevTransStart() // 拉布机, 反向 送料  PK2: 无
{
	return SendMxBit(M11);	//	拉布机: 反向 送料  PK2: 无
}

//-----------------------------
int GetPLCStatus(long *pval)	// 读 PLC 状态 , 送料用
{
	eMBErrorCode errcode;
	if(b485Ini) {	// 在用 PLC 并初始
		errcode = eMBReadBits(0x50,0x0814,pval); // 0x0814 为状态地址
		if(errcode != MB_ENOERR) {
			if(errcode == MB_EIO) return READPLC_CRCERROR;	// CRC 出错
			return READPLCERROR;
		}
	}
	return SUCCEED;
}

// 取 PLC 版 本号
char PLCVerStr[] = {'0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0'};
int FetchStrFormLong(long Lval,char *pstr) // 从 Mbus long 取 字符串
{
	int i=0;
	pstr[i++] = (Lval>>8) & 0x00FF;
	pstr[i++] = (Lval>>0) & 0x00FF;
	pstr[i++] = (Lval>>24) & 0x00FF;
	pstr[i++] = (Lval>>16) & 0x00FF;
	return i;
}

int IsThereLBJ() // 有拉布机 吗
{
	if( b485Ini){
		if(PLCVerStr[0] == 'L' && PLCVerStr[1] == 'B' && PLCVerStr[2] == 'J') 	return 1;
		else																	return 0;
	}else																		return 0;
}

int GetPLCVersion()	// 取 PLC 版 本号
{
	eMBErrorCode eMBErrorCode;
	int i;
	long val[4];

	if( b485Ini) {	// ENPLCPEN， 在用 PLC 并初始
		eMBErrorCode = eMBReadWord(0x50,0x124E	,&val[0]);
		if(eMBErrorCode != MB_ENOERR) return READPLCERROR;	// 读 PLC 出错
		eMBErrorCode = eMBReadWord(0x50,0x1250	,&val[1]);
		if(eMBErrorCode != MB_ENOERR) return READPLCERROR;	// 读 PLC 出错
		eMBErrorCode = eMBReadWord(0x50,0x1252	,&val[2]);
		if(eMBErrorCode != MB_ENOERR) return READPLCERROR;	// 读 PLC 出错
		eMBErrorCode = eMBReadWord(0x50,0x1254	,&val[3]);
		if(eMBErrorCode != MB_ENOERR) return READPLCERROR;	// 读 PLC 出错
	}
	//---- 送入 PLCVerStr ---------
	i = 0;
	i += FetchStrFormLong(val[0],&PLCVerStr[i]);
	i += FetchStrFormLong(val[1],&PLCVerStr[i]);
	i += FetchStrFormLong(val[2],&PLCVerStr[i]);
	i += FetchStrFormLong(val[3],&PLCVerStr[i]);
	//------------ 拉 布 机 检测 -------
	if(IsThereLBJ() && m_Para.ExpandPara[213] == 0)	 // 自动 档 则 设置
		m_Para.ExpandPara[213] = 1; //自动 设为 拉 布机
		
	return SUCCEED;
}
//-------- 使用 Modbus 读编码器值 , 状态值 , 出错码 -----------
// 0x0002 出错码 P0-1 (0 清除出错码)
// 0x0004 状态值 P0-2

//-------------------------------------

extern SPECIALPARA SpecialPara,SpecialPara_buf;

//----------------------------
extern bool IsThereHead(void);
extern int GetSocketheadModel(int socketno);

//----------------------------

void SetBit(U16 *ucByte,U16 bitno, BOOL bitValue)
{
	*ucByte &= (U16)( ~(1L<<bitno)); // 先清 0
	if(bitValue)	*ucByte |= (U16)(1L<<bitno);  // 置 1
}

int GetBitValue(U16 *ucByte,U16 bitno)
{
	U16 ix = *ucByte & (U16)( 1L<<bitno); // 取值
	if(ix)	return 1;	// 1 则返回 1
	else	return 0;	// 0 则返回 0
}


U16 MakeBitMask(U16 bitno)
{
	U16 mask;
	if(bitno > 15) return 0;	// 超 15 位 为 0
	mask = (1L<<bitno);
	return mask;
}

U16 MotorsFlags = 0;	// 电机控制 位 ， 485 总线使用
U16 GetMachineMotors()	//   取  电机 控制 值
{
	int i ;
	int sockethead;

	// 定 X,Y,X1 电机
	MotorsFlags = 0; 
	if(!ISSV485CMD)	return MotorsFlags;	// 伺服 不 使用 485 通信
	if(ENABLEXY485) // 允许
	{
		SetBit(&MotorsFlags,XM,1);	// X motor
		SetBit(&MotorsFlags,YM,1);	// y motor
	} 
	switch(MachineModel)
	{
		case GLK_MACHINE:	// 
			if(!(DisX2AxisReset || GLS || GLT) && ENABLEXY485) // 非 禁止 X1, 非 GLS(GLK 子号 1) , 非 GLT (GLK 子号 2)
				SetBit(&MotorsFlags,X1M,1);	// X1 motor 
			SetBit(&MotorsFlags,Z1M,1);	// 方向
			SetBit(&MotorsFlags,ZDM,1);	// 裁刀 ,.
			SetBit(&MotorsFlags,GCM,1);	// 过窗
			return MotorsFlags;
			
		case SC_MACHINE:
			if(!DisX2AxisReset)	// 未禁止 X1
				SetBit(&MotorsFlags,X1M,1);	// X1 motor 
			SetBit(&MotorsFlags,Z1M,1);	// 方向
			return MotorsFlags;
		case SC_TMACHINE:	// 
			if(!DisX2AxisReset)	// 未禁止 X1
				SetBit(&MotorsFlags,X1M,1);	// X1 motor 
			SetBit(&MotorsFlags,Z1M,1);	// 方向
			return MotorsFlags;
		case BK_MACHINE:
		case PK2_MACHINE:
		case BKM_MACHINE: // BKM 已不支持
		case SK_MACHINE:
			break;
		case TK_MACHINE:
			if(TK3S_MACHINE)	// TK3S 需 X1
				SetBit(&MotorsFlags,X1M,1);	// X1 motor 
			break;
		default:
			break;
	}
	//------- 定 机 头 电机 --------------------
	if(!IsThereHead()) return MotorsFlags;	// 无机 头
	
	//-----------机头-----BK,SK,TK----机  -------------------------
	for(i=0;i<4;i++)  //  485 总线 控制 位
	{
		sockethead = GetSocketheadModel(i);  // 从 SpecialPara中取
		switch(sockethead)
		{
			case GLKHEAD:
			case SCTHEAD:  // sct 机头
			case NOHEAD:	//无机头
				break;
			case MAXONHEAD: // 无 485 通信
				break;
			case ZRESETHEAD:	// 伺服电 Z 复位信号 复位
			case DELTAHEAD:  // 只设报警信号
			case PTMHEAD:	//PTM  有 高 度 及 旋 转
			case DBLHMILLHEAD:	// 双高度 delta 铣刀机头
				if(i == 0)	{SetBit(&MotorsFlags,Z1M,1); SetBit(&MotorsFlags,U1M,1);}	// 旋转 高度  485 总线控制 位
				if(i == 1) 	{SetBit(&MotorsFlags,Z2M,1); SetBit(&MotorsFlags,U2M,1);}
				if(i == 2)	{SetBit(&MotorsFlags,Z3M,1); SetBit(&MotorsFlags,U3M,1);}
				break;
			case MAM_DHEAD:		// MAM_D 无高度, 无旋转
				break;
			case PTMSHEAD:  // PTMS 无 高 度 有 旋 转
			case PPTHEAD:  // 只旋转, 没高度 PTM 在上
				if(i == 0)	{SetBit(&MotorsFlags,Z1M,1);}	// 只有  旋 转
				if(i == 1) 	{SetBit(&MotorsFlags,Z2M,1);}
				if(i == 2)	{SetBit(&MotorsFlags,Z3M,1);}
				break;
			case DELTAMILLHEAD:	// 只高度,   大铣刀 机头
				if(i == 0)	{ SetBit(&MotorsFlags,U1M,1);}	// 只有 高度
				if(i == 1) 	{ SetBit(&MotorsFlags,U2M,1);}
				if(i == 2)	{ SetBit(&MotorsFlags,U3M,1);}
				break;
			default:
				break;
		}
	}
	return MotorsFlags;	// 返回 出错码
}



//----- 电机地址 定义 如下 ---------
#define X1MADDR	0x30
#define XMADDR	0x31
#define YMADDR	0x32
#define Z1MADDR 0x33
#define U1MADDR 0x34
#define Z2MADDR 0x35
#define U2MADDR 0x36
#define Z3MADDR 0x37
#define U3MADDR 0x38
#define CDMADDR 0x39	// 裁刀
#define GCMADDR 0x3A  	// 过窗

//----------- 读 编码器 delta -----------
eMBErrorCode ReadMotorEnCoder(UCHAR MotorNo,I32 *pval) // 读 编码器 , p0-09 (0x0012) 的值
{
	UCHAR motoraddr = 0;

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 读 p0-9(0x0012) 值 , 编码器值 , 注: p0-17 需设为 0, 否则 出错
	return eMBReadWord(motoraddr,0x0012,pval);
}

//----------- 读 出错码 delta -----------
eMBErrorCode ReadMotorErrorCode(UCHAR MotorNo,int *pval) // 读 p0-01 (0x0002) 的值
{
	UCHAR motoraddr = 0;

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	return eMBReadBytes(motoraddr,0x0002,pval);
}
// 16 路电机出错状态
int SVstates[16]={-1,-1,-1,-1,-1,-1,-1,-1,
				  -1,-1,-1,-1,-1,-1,-1,-1};

//------- 送到 PC -----------
int SendMerrToPC(int Sendbit) //送 到 PC
{
	char str[100]; // 16*6=96 字节
	int i,j;

	if(Sendbit)
	{
		j = 0;
		for(i=0;i<16;i++)
		{
			if(Sendbit & MakeBitMask(i) ) // 0xFFFF 未初始化, && SVstates[i] != -1 x1为0 , x为 1
			{
				j += sprintf(&str[j],"%hX,",SVstates[i]);
			}else{
				//str[j++] = '0';
				str[j++] = ',';
			}
		}
		//printf(str);	// use for debug 显示, debug , 查看 格式 是否正确
		SendDatasToSCIA_2(READSVSTATE ,Sendbit,j,str);	// 该函有 阻止 线程 切换 锁 . 向 PC 发送 错误码
	}
	return j;
}
				  
//int bSendPCMbit = 0;
void ReadAllMotorErrorCode(int userBit)  //  TimeDispatch_TSK 的 MtimeDispatch 不能调用 call , 因为 有等待
{
	int bitFlag = (MotorsFlags & userBit);
	int i;

	//------ 设置 X1,X,Y 电机 监控 值 ----------
	for(i=0;i<16;i++)
	{
		if(bitFlag & MakeBitMask(i)) // x1为0 , x为 1
		{
			ReadMotorErrorCode(i,&SVstates[i]);	// 预监控对象
		}
	}
	//----------送到 PC -----------------
	SendMerrToPC(bitFlag); // 送到 pc

}

//----------- 读 平均 力矩  delta -----------
eMBErrorCode ReadMotorTorque(UCHAR MotorNo,int *pval) // 读 力矩 , p0-10 (0x0014) 的值
{
	UCHAR motoraddr = 0;

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 读 p0-10(0x0014) 值
	return eMBReadBytes(motoraddr,0x0014,pval);
}

//----------- 读 输入 脉 冲数  delta -----------
eMBErrorCode ReadMotorInputPls(UCHAR MotorNo,I32 *pval) // 读 输入脉 冲 , p0-11 (0x0016) 的值
{
	UCHAR motoraddr = 0;

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 读 p0-11(0x0016) 值
	return eMBReadWord(motoraddr,0x0016,pval);
}


//------- 写 PLC 运行参 --------
eMBErrorCode WritePLCPara(U16 DataAddr,int data) // p0-17, p0-9 设置 编码器 为 监控 对象
{
	UCHAR Machineaddr = 0x50;
	long val = data; //  值
	// 设置 p0-17（0x0022) = 0; 指向 编码器
	return eMBWriteBytes(Machineaddr,DataAddr,&val); // 
}

int WritePLCPressure(int Penno,int HLevelTime,U16 FaillingPressure,U16 NormalPressure)	// 写 PLC 刀压, FaillingPressure 暂时不写
{
	eMBErrorCode errCode = MB_ENOERR; // 
	int PressureClass;
	int dataAddr1,dataAddr2;

	//------图文刀   --------
	if(!b485Ini)	return SUCCEED; 	// 未初始化则跳过
	if(Penno == 1)	{
		dataAddr1 = 0x11F6;
		dataAddr2 = 0x11F4;
	}else{
		dataAddr1 = 0x11FA;
		dataAddr2 = 0x11F8;
	}
	//-----------------------------------
	NormalPressure /= 2;	
	NormalPressure -= 10;
	if(NormalPressure == 0)		PressureClass = 1;
	else if(NormalPressure > 5)	PressureClass = 5;
	else						PressureClass = NormalPressure;
	errCode = WritePLCPara(dataAddr1,HLevelTime); // 11F6 即 D502 落刀时间 unit:ms
	if(errCode != MB_ENOERR) return SETPLCERROR;
	errCode = WritePLCPara(dataAddr2,PressureClass); // 11F6 即 D500 保持笔压 1~5级
	if(errCode != MB_ENOERR) return SETPLCERROR;
	return SUCCEED;
}

int WritePLCLong2Val(int dataAddr1,int dataAddr2,U16 Lenmm,U16 Velmms)	// unit: mm , mm/s .写 PLC 刀压, FaillingPressure 暂时不写
{
	eMBErrorCode errCode = MB_ENOERR; // 

	//------ 拉布机 送 料 长度 及速度   --------
	if(!b485Ini)	return SUCCEED; 	// 未初始化则跳过
	errCode = WritePLCPara(dataAddr1,Lenmm); // D500  送料 长度 mm
	if(errCode != MB_ENOERR) return SETPLCERROR;
	errCode = WritePLCPara(dataAddr2,Velmms); // D502 送料 速度 mm/s
	if(errCode != MB_ENOERR) return SETPLCERROR;
	return SUCCEED;
}

int WritePLCTransLen_Vel(U16 Lenmm,U16 Velmms)
{
	int dAddr1,dAddr2;
	dAddr1 = 0x11F4;  // D500  送料 长度 mm
	dAddr2 = 0x11F6;  // D502  送料 速度 mm/s
	return WritePLCLong2Val(dAddr1,dAddr2,Lenmm,Velmms);
}

//----------- 设置监控 对象  delta -----------
eMBErrorCode SetEncoderMonitor(UCHAR MotorNo) // p0-17, p0-9 设置 编码器 为 监控 对象
{
	UCHAR motoraddr = 0;
	long val = 0; // 指向 编码器 值

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 设置 p0-17（0x0022) = 0; 指向 编码器
	return eMBWriteBytes(motoraddr,0x0022,&val); // 
}

eMBErrorCode SetTorqueMonitor(UCHAR MotorNo) // p0-18,p0-10 设置 平均力矩 为 监控 对象
{
	UCHAR motoraddr = 0;
	long val = 12; // 指向 平均 力矩

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 设置 p0-18（0x0024) = 0; 指向 平均力矩
	return eMBWriteBytes(motoraddr,0x0024,&val); // 
}

eMBErrorCode SetInPluseMonitor(UCHAR MotorNo) // p0-19,p0-11 设置 输入脉冲数 为 监控 对象
{
	UCHAR motoraddr = 0;
	long val = 1; // 指向 输入脉冲数

	if(MotorNo > 0x0F) return MB_MOTORNOERR;	// 调用参数出错, 使用了不存在的 电机号
	motoraddr = MotorNo + 0x30;	// 化为 485 地址
	// 设置 p0-19（0x0026) = 0; 指向 平均力矩
	return eMBWriteBytes(motoraddr,0x0026,&val); // 
}


eMBErrorCode MotorpreSet(UCHAR MotorNo) // 电机值 预设 监控 对象
{
	eMBErrorCode errCode = MB_ENOERR; // 
	//------ 预设 编码器 监控 --------
	errCode = SetEncoderMonitor(MotorNo);
	if(errCode != MB_ENOERR) return errCode;

	//-----预设 力矩 监控 -----------
	errCode = SetTorqueMonitor(MotorNo);
	if(errCode != MB_ENOERR) return errCode;

	//-----预设 输入脉冲 监控 -----------
	errCode = SetInPluseMonitor(MotorNo);
	//if(errCode != MB_ENOERR) return errCode;

	return errCode;
}


//---------------------------------------
eMBErrorCode preSV485Com(int bitFlag) // 只由主程序调用 , 定时调用 会失败 ， 因为接收是 定时程序 , 所以 等待时不会接收
{
	eMBErrorCode errorCode=MB_ENOERR;

	//------ 设置 X1,X,Y 电机 监控 值 ----------
	if(bitFlag & MakeBitMask(X1M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(X1M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	if(bitFlag & MakeBitMask(XM)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(XM);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	if(bitFlag & MakeBitMask(YM)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(YM);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	//---- head1 -------------------
	if(bitFlag & MakeBitMask(Z1M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(Z1M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	if(bitFlag & MakeBitMask(U1M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(U1M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	//---- head2 -------------------
	if(bitFlag & MakeBitMask(Z2M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(Z2M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	if(bitFlag & MakeBitMask(U2M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(U2M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	//---- head3 -------------------
	if(bitFlag & MakeBitMask(Z3M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(Z3M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	if(bitFlag & MakeBitMask(U3M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		errorCode = MotorpreSet(U3M);	// 预监控对象
		if(errorCode != MB_ENOERR) return errorCode;
	}
	//-------- 返回 -----------
	return errorCode;
		
}

I32 XOrgEncoder  = 0L;
I32 YOrgEncoder  = 0L;
I32 Z1OrgEncoder = 0L;
I32 U1OrgEncoder = 0L;
I32 Z2OrgEncoder = 0L;
I32 U2OrgEncoder = 0L;
I32 Z3OrgEncoder = 0L;
I32 U3OrgEncoder = 0L;

int bEnXOrg  = 0;	// 允许 x 编码 原点
int bEnYOrg  = 0;	// 允许 x 编码 原点
int bEnZ1Org = 0;	// 允许 Z1 编码 原点
int bEnU1Org = 0;	// 允许 U1 编码 原点
int bEnZ2Org = 0;	// 允许 Z2 编码 原点
int bEnU2Org = 0;	// 允许 U2 编码 原点
int bEnZ3Org = 0;	// 允许 Z3 编码 原点
int bEnU3Org = 0;	// 允许 U3 码 原点
F32 xfactor=1.0,yfactor=1.0,z1factor=1.0,z2factor=1.0,z3factor=1.0,u1factor=1.0,u2factor=1.0,u3factor=1.0;

extern int bEnSV485Com;

extern int selectIO;

//---------selectIO  取 方向 高度 电机 控制 号-------------
U16 GetCurrentMotorNo(int bRotate)	// selectIO  取 方向 高度 电机 控制 号
{
	int Motorno = 0 ;
	int sockethead;

	// 定 X,Y,X1 电机
	switch(MachineModel)
	{
		case GLK_MACHINE:	// 
		case SC_MACHINE:
		case SC_TMACHINE:	// 
			if(bRotate)	return Z1M;		// 旋转
			else		return 0;		// 高度无
		case BK_MACHINE:
		case PK2_MACHINE:
		case BKM_MACHINE: // BKM 已不支持
		case SK_MACHINE:
		case TK_MACHINE:
		default:
			break;
	}
	//------- 定 机 头 电机 --------------------
	if(!IsThereHead()) return 0;	// 无机 头
	
	//-----------机头-----BK,SK,TK----机  -------------------------
	if(selectIO < 0 || selectIO > 2)  return 0;	// 无
	sockethead = GetSocketheadModel(selectIO);  // 从 SpecialPara中取
	switch(sockethead)
	{
		case GLKHEAD:
		case SCTHEAD:  // sct 机头
		case NOHEAD:	//无
		case MAXONHEAD: // 无 485 通信
			return 0;
		case ZRESETHEAD:	// 伺服电 Z 复位信号 复位
		case DELTAHEAD:  // 只设报警信号
		case PTMHEAD:	//PTM  有 高  及 旋 转
		case DBLHMILLHEAD:	// 双高度 delta 铣刀机头
			if(selectIO == 0)	{if(bRotate) Motorno = Z1M; else Motorno = U1M;break;}	// 旋转 高度 485 总线 控制 位
			if(selectIO == 1) 	{if(bRotate) Motorno = Z2M; else Motorno = U2M;break;}
			if(selectIO == 2)	{if(bRotate) Motorno = Z3M; else Motorno = U3M;break;}
			break;
		case MAM_DHEAD:		// MAM_D 无高度, 无旋转
			break;
		case PTMSHEAD:  // PTMS 无 高 度 有 旋 转
		case PPTHEAD:  // 只旋转, 没高度 PTM 在上
			if(selectIO == 0)	{if(bRotate) Motorno = Z1M;break; }	// 只有  旋 转
			if(selectIO == 1) 	{if(bRotate) Motorno = Z2M;break; }
			if(selectIO == 2)	{if(bRotate) Motorno = Z3M;break; }
			break;
		case DELTAMILLHEAD:	// 只高度,   大铣刀 机头
			if(selectIO == 0)	{ if(!bRotate) Motorno = U1M;break; }	// 只有 高度
			if(selectIO == 1) 	{ if(!bRotate) Motorno = U2M;break; }
			if(selectIO == 2)	{ if(!bRotate) Motorno = U3M;break; }
			break;
		default:
			break;
	}
	return Motorno;
}

// 检测是否存在
/*
int GetCurrentMBOrg(int motorno,I32 *pOrg) // 检测 是否存有原 点
{
	switch(motorno)
	{
		case XM:
		case X1M:
			if(bEnXOrg) *pOrg = XOrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case YM:
			if(bEnYOrg) *pOrg = YOrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case Z1M:
			if(bEnZ1Org) *pOrg = Z1OrgEncoder;
			else		return 0;	// 返回 失败
			break;
		case U1M:
			if(bEnU1Org) *pOrg = U1OrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case Z2M:
			if(bEnZ2Org) *pOrg = Z2OrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case U2M:
			if(bEnU2Org) *pOrg = U2OrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case Z3M:
			if(bEnZ3Org) *pOrg = Z3OrgEncoder; 
			else		return 0;	// 返回 失败
			break;
		case U3M:
			if(bEnU3Org) *pOrg = U3OrgEncoder;
			else		return 0;	// 返回 失败
			break;
		default:
			return 0;	// 无
	}

	return 1;	// 返回 成功
}
*/

//----------------------------
int FetchValAddr(int Axisno,I32 **pOrgVal,int **pbOrg,F32 **factor)
{
	switch(Axisno)
	{
		case XM:
		case X1M:
			*pOrgVal = &XOrgEncoder ;
			*pbOrg 	= &bEnXOrg;
			*factor = &xfactor;
			break;
		case YM:
			*pOrgVal = &YOrgEncoder ;
			*pbOrg 	= &bEnYOrg;
			*factor = &yfactor;
			break;
		case Z1M:
			*pOrgVal = &Z1OrgEncoder ;
			*pbOrg 	= &bEnZ1Org;
			*factor = &z1factor;
			break;
		case U1M:
			*pOrgVal = &U1OrgEncoder ;
			*pbOrg 	= &bEnU1Org;
			*factor = &u1factor;
			break;
		case Z2M:
			*pOrgVal = &Z2OrgEncoder ;
			*pbOrg 	= &bEnZ2Org;
			*factor = &z2factor;
			break;
		case U2M:
			*pOrgVal = &U2OrgEncoder ;
			*pbOrg 	= &bEnU2Org;
			*factor = &u2factor;
			break;
		case Z3M:
			*pOrgVal = &Z3OrgEncoder ;
			*pbOrg 	= &bEnZ3Org;
			*factor = &z3factor;
			break;
		case U3M:
			*pOrgVal = &U3OrgEncoder ;
			*pbOrg 	= &bEnU3Org;
			*factor = &u3factor;
			break;
		default:
		ESTOP0;		return FUNCCALLERROR;
	}
	return SUCCEED;
}

int GetCurrentMBOrg(int motorno,I32 *pVal,F32 *pfactor) // 检测 是否存有原 点
{
	int nRet;
	F32 *factor;
	I32 *pOrgVal;
	int *bEnOrg;


	nRet = FetchValAddr(motorno,&pOrgVal,&bEnOrg,&factor);
	if(nRet != SUCCEED)	return 0;  // 返回 失败
	*pfactor 	= *factor;
	*pVal 		= *pOrgVal;
	if( *bEnOrg == 0 )	return 0;	// 无 原点 标志
	return 1;  // 返回 成功
}

int GetCurrentDefferent(I32 *px,int bRotate) // Encoder PK2 返回 差值 0  取 当前 差值 , 返回  真假
{
	eMBErrorCode errCode;
	int axisno;
	I32 orgval,curval;
	F32 offsetpps;
	F32 factor;

	//---- PK2 不需要 电机 切换 , 所以 差值为 0 -------
	if(MachineModel == PK2_MACHINE){
		*px = 0L;
		return 1;		// 返回 成功
	}
	//---------取机头 MB 原点 -----
	axisno = GetCurrentMotorNo(bRotate); // 取旋转 原点值
	if(!GetCurrentMBOrg(axisno,&orgval,&factor))  return 0;	// 取值不成功 , 无原点
	//--------- 取当前值 ---------
	errCode = ReadMotorEnCoder(axisno,&curval); //
	if(errCode != MB_ENOERR) {
		ssprintf(" MB_R_ERR "); return 0; // 485 通信 不成功 , 返回失败
	}
	//------ 取差值 ----factor = encoder/pps , 一个  encode 对应的  pps ---------
	offsetpps = curval - orgval;  // encoder
	offsetpps /= factor;  // encode-->pps
	*px = FtoINT(offsetpps);

	return 1; // 返回 成功
}

//---------------------------------------
int SetModbusOrg(int Axisno)
{
	int nRet = SUCCEED;
	eMBErrorCode errCode;
	F32 *factor;
	I32 *pOrgVal;
	int *pbOrg;

	nRet = FetchValAddr(Axisno,&pOrgVal,&pbOrg,&factor);
	if(nRet != SUCCEED)	return nRet;

	//-------- 设置 --------------------
	errCode = ReadMotorEnCoder(Axisno,pOrgVal);
	if(errCode == MB_ENOERR)
		*pbOrg = 1;	// 设  原点可用
	else
		nRet = SETMODBUSORGERR;	// 设置 Modbus 失败
	return nRet;	// 返回
}

//----------- 设置 机头 Z 座标 -------
int SetModbusZOrg()
{
	int axisno = selectIO * 2 + 3;
	int nRet = SetModbusOrg(axisno);  // set Z mb org 
	return nRet;
}
//----------- 设置 机头 U 座标 -------
int SetModbusUOrg()
{
	int axisno = selectIO * 2 + 4;
	int nRet = SetModbusOrg(axisno); // set U mb org
	return nRet;
}

//----------- 设置 X,Y 座标 -------
int SetModbusXYOrg()
{
	int nRet = SUCCEED;
	if(ENABLEXY485)
	{
		nRet = SetModbusOrg(XM);  // set X mb org
		if(nRet != SUCCEED) return nRet;
		nRet = SetModbusOrg(YM);  // set Y mb org 
	}
	return nRet;
}

//---------------------------------------
int SetModbusXYZHOrg() //  设置 旋转 高度原点
{
	int bitFlag = MotorsFlags;

	if(!bEnSV485Com) return SUCCEED;// 无 sv 485 通信 , 不设置  , 直接返回 真
		
	//---- X Y 原点 编码值 --------
	if(ENABLEXY485 && (!bEnXOrg || !bEnYOrg))	return SETMODBUSORGERR;

	//---- head1 -------------------
	if(bitFlag & MakeBitMask(Z1M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		if(!bEnZ1Org) return SETMODBUSORGERR;
	}
	if(bitFlag & MakeBitMask(U1M)) // X1 电机 ( 实为 x2, 此处 x0 为 x电机)
	{
		if(!bEnU1Org) return SETMODBUSORGERR;
	}
	//---- head2 -------------------
	if(bitFlag & MakeBitMask(Z2M)) // 
	{
		if(!bEnZ2Org) return SETMODBUSORGERR;
	}
	if(bitFlag & MakeBitMask(U2M)) // 
	{
		if(!bEnU2Org) return SETMODBUSORGERR;
	}
	//---- head3 -------------------
	if(bitFlag & MakeBitMask(Z3M)) // 
	{
		if(!bEnZ3Org) return SETMODBUSORGERR;
	}
	if(bitFlag & MakeBitMask(U3M)) // 
	{
		if(!bEnU3Org) return SETMODBUSORGERR;
	}

	//-------- 返回, 1 表示 成功  -----------
	return SUCCEED; 
		
}

#define TSTINPUTPLS 100.0
//---- 轴 Modbus 原点  检测 --------
//int AxisChkModbusAddr(int Axisno)
//{
//	//I32 *pp;
//	//int *bFlag;
//	F32 dx,dy,dz,du;
//	long valu2,valu1,dval;
//	long pls1,pls2,dpls;
//	eMBErrorCode errCode;
//	int bOk;
//	F32 *pfactor;
//
//	dx = dy = dz = du = 0.0;
//	//dpls = 100; // 移动值
//	switch(Axisno)
//	{
//		case XM:
//		case X1M:
//			dx = TSTINPUTPLS;
//			pfactor = &xfactor;
//			break;
//		case YM:
//			//pp = &YOrgEncoder;
//			//bFlag = &bEnYOrg;
//			dy = TSTINPUTPLS;
//			pfactor = &yfactor;
//			break;
//		case Z1M:
//			dz = TSTINPUTPLS;
//			pfactor = &z1factor;
//			break;
//		case U1M:
//			du = TSTINPUTPLS;
//			pfactor = &u1factor;
//			break;
//		case Z2M:
//			dz = TSTINPUTPLS;
//			pfactor = &z2factor;
//			break;
//		case U2M:
//			du = TSTINPUTPLS;
//			pfactor = &u2factor;
//			break;
//		case Z3M:
//			dz = TSTINPUTPLS;
//			pfactor = &z3factor;
//			break;
//		case U3M:
//			du = TSTINPUTPLS;
//			pfactor = &u3factor;
//			break;
//		default:
//		ESTOP0;		return FUNCCALLERROR;
//	}
//
//	//----  原点 编码值 , 读取 与检测 --------
//	WaitMotionIdle(2000000);	// 等运动 结束
//	//DELAY_US(20000);	// 等 20ms
//	errCode = ReadMotorEnCoder(Axisno,&valu1); //
//	if(errCode != MB_ENOERR) return SV485PRESETERR; // 485 通信 不成功
//	errCode = ReadMotorInputPls(Axisno,&pls1); //
//	if(errCode != MB_ENOERR) return SV485PRESETERR; // 485 通信 不成功
//
//	// 移动验证
//	bOk = LineMoveTo6(dx,dy,dz,du,0.0,0.0,STARTVEL,10000.0,1,NOPAUSE,10000.0,1.0,NOFILEUZ); //AxisChkModbusAddr, 到位
//	if(bOk != SUCCEED) return bOk;
//	WaitMotionIdle(2000000);	// 等运动 结束
//	DELAY_US(50000);	// 等 50ms
//	errCode = ReadMotorInputPls(Axisno,&pls2); //
//	if(errCode != MB_ENOERR) return SV485PRESETERR; // 485 通信 不成功
//	dpls = pls2 - pls1;
//	if(fabs(dpls) != TSTINPUTPLS)  return MODBUSADDRERR; // 地址 对应 出错 或 脉冲有 干扰
//	//---- 读 反馈 , 计算 比例 因子 ------------
//	errCode = ReadMotorEnCoder(Axisno,&valu2);  // 读编码 值
//	if(errCode != MB_ENOERR) return SV485PRESETERR; // 485 通信 不成功
//	dval = valu2-valu1;
//	*pfactor = dval/TSTINPUTPLS;
//	// 移动 还原
//	bOk = LineMoveTo6(-dx,-dy,-dz,-du,0.0,0.0,STARTVEL,10000.0,1,NOPAUSE,10000.0,1.0,NOFILEUZ); //AxisChkModbusAddr到位
//	if(bOk != SUCCEED) return bOk;
//	WaitQueueEmpty(2000000u);	// 等队列 空
//
//	return SUCCEED;
//}

extern int GetSocketbDir(int socketno); // 机头, 含复用头,  取
extern int GetLockHead();
//int ChkModbusAddr(int bSetOrg) // 与预设地址 一致性检测 , 由于使用了 原点值, 所以必须复位后在 原点处使用 , 否则出错
//{
//	int nRet = SUCCEED;
//	int selIO,bDir;
//
//	//------------------------------
//	if(!bEnSV485Com) return SUCCEED;// 无 sv 485 通信 , 不设置  , 直接返回 成功
//
//	//---- 原点设置 -----------
//	if(bSetOrg)
//	{
//		nRet = SetModbusXYZHOrg();	// 设置 不成功
//		if(nRet != SUCCEED)	return nRet;	// 返回 设置 原点不成功
//	}
//	//-----------------------------------
//	selIO = GetLockHead(0); // 取 锁定值, 还原用
//	//---- X 原点 编码值 , 读取 与检测 --------
//	if(ENABLEXY485)
//	{
//		nRet = AxisChkModbusAddr(XM);
//		if(nRet != SUCCEED) return nRet;
//
//		//---- Y 原点 编码值 , 读取 与检测 --------
//		nRet = AxisChkModbusAddr(YM);
//		if(nRet != SUCCEED) return nRet;
//	}
//	//----- Head1 原点 与检测 -------
//	SetLockHead(0);
//	DELAY_US(100000); // 100ms
//	if(bEnZ1Org)
//	{
//		bDir = GetSocketbDir(0); // 机头, 含复用头,
//		if(bDir){
//			nRet = AxisChkModbusAddr(Z1M);
//			if(nRet != SUCCEED) goto resumloop;
//		}
//	}
//	if(bEnU1Org)
//	{
//		nRet = AxisChkModbusAddr(U1M);
//		if(nRet != SUCCEED) goto resumloop;
//	}
//	//----- Head2 原点 与检测 -------
//	WaitQueueEmpty(1000000);
//	DELAY_US(50000); // 100ms
//	SetLockHead(1);
//	DELAY_US(50000); // 100ms
//	if(bEnZ2Org)
//	{
//		bDir = GetSocketbDir(1); // 机头, 含复用头,
//		if(bDir){
//			nRet = AxisChkModbusAddr(Z2M);
//			if(nRet != SUCCEED) goto resumloop;
//		}
//	}
//	if(bEnU2Org)
//	{
//		nRet = AxisChkModbusAddr(U2M);
//		if(nRet != SUCCEED) goto resumloop;
//	}
//	//----- Head3 原点 与检测 -------
//	WaitQueueEmpty(1000000);
//	DELAY_US(50000); // 100ms
//	SetLockHead(2);
//	DELAY_US(50000); // 100ms
//	if(bEnZ3Org)
//	{
//		bDir = GetSocketbDir(2); // 机头, 含复用头,
//		if(bDir){
//			nRet = AxisChkModbusAddr(Z3M);
//			if(nRet != SUCCEED) goto resumloop;
//		}
//	}
//	if(bEnU3Org)
//	{
//		nRet = AxisChkModbusAddr(U3M);
//		if(nRet != SUCCEED) goto resumloop;
//	}
//	//----- 退出 ---------------------
//resumloop:
//	WaitQueueEmpty(1000000);
//	DELAY_US(50000); // 100ms
//	SetLockHead(selIO); // 还原
//	return nRet;  // 成功
//}

char GPRS_version[] = {0,0,0,0,0,0,0,0,0,0,0,0,0,14,15,0};
// -------- 高度巡航 写 参数  结束 -------------
int ReadGPRSVersion() // 取 GPRS 版本号
{
	eMBErrorCode err;
	UCHAR Machineaddr = 0x52;
	U16 DataAddr  = 0x1110;	// 高度巡航 结束 标志 对应的寄存器 地址

	if( b485Ini) {	// ENPLCPEN， 在用 PLC 并初始
		err = eMBReadStr(Machineaddr,DataAddr,7,(int *)GPRS_version); // 读 14 位 版本号
		if(err == MB_ENOERR) 	return 1;
		else					return -1;
	}
	GPRS_version[0] = 0xFF;	// 设为 未初始化
	return -1;
}

int WriteHighMapEnd() // 高度巡航 写 参数  结束
{
	eMBErrorCode err;
	UCHAR Machineaddr = 0x52;
	U16 DataAddr  = 0x2117;	// 高度巡航 结束 标志 对应的寄存器 地址
	long val = 1; //  高度巡航 结束 标志 对应的寄存器 的 值
	// 设置 p0-17（0x0022) = 0; 指向 编码器
	err = eMBWriteBytes(Machineaddr,DataAddr,&val); //
	if(err == MB_ENOERR) 	return 1;
	else					return -1;
}

//eMBReadRecoder   HIGHMAPFORMBYTESIZE  HIGHMAPFORMWORDSIZE
int HighMapRead(int RecoderNo) // 高度巡航 数据 读取
{
	eMBErrorCode err;
	U16 mcAddr = 0x52;	// GPRS 板 地址
	int recoderLen = HIGHMAPFORMWORDSIZE;
	err = eMBReadRecoder(mcAddr,RecoderNo,recoderLen);
	if(err == MB_ENOERR)  	return recoderLen;
	else					return -1;
}

int HighMapWrite(int RecoderNo) // 高度巡航 数据 写入
{
	eMBErrorCode err;
	U16 mcAddr = 0x52;	// GPRS 板 地址
	int recoderLen = HIGHMAPFORMWORDSIZE;
	err = eMBWriteRecoder(mcAddr,RecoderNo,recoderLen);
	if(err == MB_ENOERR)  	return recoderLen;
	else					return -1;
}

//int HighMapRead_Write(i,pS,1,&MapErr)

//eMBErrorCode eMBWriteWord(UCHAR mcAddr,USHORT dataAddr,long *pval)	// *pval 指向 所取数据地址. 读 485 的 编码器值
//{
//	eMBErrorCode errorCode;
//	long value;
//	long *valx =&value;
//	*valx = *pval;
//	errorCode = eMBrwDevice(mcAddr,6,dataAddr,2,&valx,WRITEMODE);
//	return errorCode;
//}


//eMBErrorCode DeltaeMBReadByte(UCHAR mcAddr,USHORT dataAddr)	// *pval 指向 所取数据地址. 读 485 的 编码器值
//{
//	int val;
//	eMBErrorCode errorCode;
//	errorCode = eMBReadBytes(mcAddr,dataAddr,&val); // 值在 pval 中
//	return errorCode;
//}
//




//----------the end --------------
