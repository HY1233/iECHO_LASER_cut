/* 
 * FreeModbus Libary: A portable Modbus implementation for Modbus ASCII/RTU.
 * Copyright (c) 2006 Christian Walter <wolti@sil.at>
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions
 * are met:
 * 1. Redistributions of source code must retain the above copyright
 *    notice, this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright
 *    notice, this list of conditions and the following disclaimer in the
 *    documentation and/or other materials provided with the distribution.
 * 3. The name of the author may not be used to endorse or promote products
 *    derived from this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR
 * IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
 * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED.
 * IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT,
 * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT
 * NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
 * DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
 * THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
 * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF
 * THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 * File: $Id: mb.c,v 1.28 2010/06/06 13:54:40 wolti Exp $
 */

/* ----------------------- System includes ----------------------------------*/
//---------------------------
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"
#include "KoryComm.h"		// 定时函数 
#include <stdlib.h>     // NULL, atoi ,itoa ,labs,fabs
#include "Display_cut.h"

/* ----------------------- Platform includes --------------------------------*/
#include "port.h"

/* ----------------------- Modbus includes ----------------------------------*/
#include "mb.h"
#include "mbconfig.h"
#include "mbframe.h"
#include "mbproto.h"
//#include "mbfunc.h"

#include "mbport.h"
#if MB_RTU_ENABLED == 1
#include "mbrtu.h"
#endif
#if MB_ASCII_ENABLED == 1
#include "mbascii.h"
#endif
#if MB_TCP_ENABLED == 1
#include "mbtcp.h"
#endif

#ifndef MB_PORT_HAS_CLOSE
#define MB_PORT_HAS_CLOSE 0
#endif

//-----------------------------
#include "Display_cut.h"
#include  <os.h>
#include "uCOS_Display.h"


//-----------------------------
//extern OS_FLAG_GRP *Sem_Flg;
extern OS_EVENT *_485RevSem;

/* ----------------------- Static variables ---------------------------------*/

//extern UCHAR DeviceNodeAddr;
//#define ucMBAddress DeviceNodeAddr
static UCHAR    ucMBAddress; // 本机 485 地址. m_Para.ExpandPara[202];  // CanOpen, 485 总线地址 
//static eMBMode  eMBCurrentMode;


//static enum
//{
//    STATE_ENABLED,
//    STATE_DISABLED,
//    STATE_NOT_INITIALIZED
//} eMBState = STATE_NOT_INITIALIZED;

/* Functions pointer which are initialized in eMBInit( ). Depending on the
 * mode (RTU or ASCII) the are set to the correct implementations.
 */
//peMBFrameSend peMBFrameSendCur;
//static pvMBFrameStart pvMBFrameStartCur;
//static pvMBFrameStop pvMBFrameStopCur;
//static peMBFrameReceive peMBFrameReceiveCur;
//static pvMBFrameClose pvMBFrameCloseCur;

/* Callback functions required by the porting layer. They are called when
 * an external event has happend which includes a timeout or the reception
 * or transmission of a character.
 */
//extern BOOL( *pxMBFrameCBByteReceived ) ( void ); // sci 接收中断调用
//extern BOOL( *pxMBFrameCBTransmitterEmpty ) ( void ); // 发送 直到完成
//void( *pxMBPortCBTimerExpired ) ( void )=0 ; // 定时中断调用
//void( *pxMBPortCBDataDeal ) ( void )=0 ; // Modbus 数据 处理

//BOOL( *pxMBFrameCBReceiveFSMCur ) ( void )=0;
//BOOL( *pxMBFrameCBTransmitFSMCur ) ( void )=0;

/* An array of Modbus functions handlers which associates Modbus function
 * codes with implementing functions.
 */
extern CmdAddr CmdDataAddr;
eMBErrorCode xMBFetch4BytesData(CmdAddr *pRecData);
eMBErrorCode xMBFetchCHARtoINT(CmdAddr *pRecData);
//extern CmdAddr WriteDataAddr;
// 功能函数表 
xMBFunctionHandler xFuncHandlers = {0,&CmdDataAddr}; //MB_FUNC_READ_HOLDING_REGISTER 初始为 读 
//xMBFunctionHandler xFuncHandlers[MB_FUNC_HANDLERS_MAX] = {
//    {MB_FUNC_READ_HOLDING_REGISTER, 0,&ReadDataAddr}, /* 3 读保持寄存器   */
//    {MB_FUNC_WRITE_REGISTER, 0,&WriteDataAddr},/* 6,写 单个 保持寄存器 */
//    {MB_FUNC_WRITE_MULTIPLE_REGISTERS, 0,0}, /* 16,写 多个 保持寄存器  */
//    {MB_FUNC_READWRITE_MULTIPLE_REGISTERS, 0,0},/* 23,读 多个 保持寄存器 */
//    {MB_FUNC_OTHER_REPORT_SLAVEID, eMBFuncReportSlaveID},/* 17 读本机 ID */
//    {MB_FUNC_READ_INPUT_REGISTER, eMBFuncReadInputRegister}, /* 4 读输入 寄存器 */
//    {MB_FUNC_READ_COILS, eMBFuncReadCoils},/* 1, 读 线圈 */
//    {MB_FUNC_WRITE_SINGLE_COIL, eMBFuncWriteCoil}, /* 5, 写 单个 线圈 */
//    {MB_FUNC_WRITE_MULTIPLE_COILS, eMBFuncWriteMultipleCoils},/* 15, 写多个 线圈 */
//    {MB_FUNC_READ_DISCRETE_INPUTS, eMBFuncReadDiscreteInputs},/* 2, 读 散 输入 */
//};

static eMBErrorCode lastMBError = MB_ENOERR;	// 出错码
eMBErrorCode GetLastErr()
{
	return lastMBError;
}
void ClrLastErr()
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	lastMBError = MB_ENOERR; // 保存出错码 
	EnableInterrupt;
}

//-------------------------------------------------
eMBErrorCode xMBFetch4BytesData(CmdAddr *pRecData) // 取 4 字节 的回调函数 .  取数据 
{
	eMBErrorCode errorCode = MB_ENOERR;

	UCHAR RecLen;
	UCHAR *pstr = pRecData->RevDataAddr;

	RecLen = pstr[1];	// 取数据长度 
	if( RecLen > 4)
	 errorCode = MB_DATA_TOOLONG ;
	else // 取数 
	{
		if(RecLen <= 2)	
		{
			USHORT val;
			val = pstr[2];
			val <<= 8;
			val |= pstr[3];
			pRecData->value = val;
		}
		else
		{
			long val;
			//---高 8 位 ----
			val = pstr[4]; // 高 8 位 
			val <<= 8;
			val |= pstr[5];
			//--- 低 8 位 
			val <<= 8;
			val |= pstr[2];
			val <<= 8;
			val |= pstr[3];
			pRecData->value = val;
		}
	}
	return errorCode;
}



extern USHORT *GetGragphMapAddr();
extern int FetchGraphMapBoard();
eMBErrorCode xMBFetchCHARtoINT(CmdAddr *pRecData) // 取 4 字节 的回调函数 .  取数据
{
	eMBErrorCode errorCode = MB_ENOERR;

	return errorCode;
}
//{
//	int i,OffsetAddr,j;
//	USHORT *StartAddr  GetGragphMapAddr();
//
//	UCHAR RecLen,RecoderLen;
//	UCHAR *pstr = pRecData->RevDataAddr;
//
//	if(pRecData->dataAddr > HIGHMAPBLOCKSIZE)  { ESTOP0; pRecData->dataAddr = HIGHMAPBLOCKSIZE; }
//	if(pstr[3] != 6)	ESTOP0;	// 出错
//	RecLen = pstr[1];	// 取数据长度
//	if( RecLen < 7)		// 小于 7 则 太短
//	{ ESTOP0; return MB_DATA_TOOSHORT ; }
//	RecoderLen = pstr[2]-1;
//	if(RecoderLen != HIGHMAPFORMBYTESIZE )	ESTOP0;	// 可能出错
//	i = RecoderLen%2;
//	if(i!=0)	ESTOP0;
//	//--------分配 到 GraphMap 中  ------------
//	pstr += 4;	// 指向数据
//	OffsetAddr = pRecData->dataAddr * HIGHMAPFORMWORDSIZE;
//	StartAddr += OffsetAddr;	// 找到首地址
//	j = 0;
//	for(i=0;i<RecoderLen;i++)
//	{
//		StartAddr[j] = (pstr[i++]&0xFF);
//		StartAddr[j] <<= 8;
//		StartAddr[j] |= (pstr[i]&0xFF);
//		j++;
//	}
//	if( pRecData->dataAddr == HIGHMAPBOARDFORMNO) FetchGraphMapBoard(); // 将 框架 取到 结构体中。
//	return errorCode;
//}

eMBErrorCode xMBRcvData_Save( UCHAR * pucFrame, xMBFunctionHandler *pfun ) // 接收数据处理
{
	eMBErrorCode errorCode = MB_ENOERR;

	UCHAR	 Rcvcmd;


    pfun->pcmdAddr->RevDataAddr = pucFrame;	//  保存字符 串首地址。  保存接收地址, 为处理不了的数据 交上层程序处理
	Rcvcmd = pfun->pcmdAddr->RevDataAddr[0];
	if(Rcvcmd != pfun->pcmdAddr->cmd)	// 命令码不同 表示 出错
	{
		errorCode = MB_CMD_DEFFERENT;// 数据被拒绝 或 数据地址出错 
	}
	else // 相同 则取 数据 , 调用 回调函数 
	{
		if(pfun->pxHandler)  //有处理函数。
		{
			errorCode = (pfun->pxHandler)(pfun->pcmdAddr);  //调用处理 函数 , 将 pcmdAddr 做参数
		}
	}
	return errorCode;
}

//---------------------------------------------
eMBErrorCode MBusRevData_main( void ) // 主设备 Modbus 数据接收  
{
    UCHAR   *ucMBFrame;
    UCHAR    ucRcvAddress;
    USHORT   usLength;
	//int i;
	INT8U	err;
    eMBErrorCode    eStatus = MB_ENOERR;
	

  	eStatus = eMBRTUReceive( &ucRcvAddress, &ucMBFrame, &usLength ); // 会验证CRC. 取 设备地址ucRcvAddress, 数据地址ucMBFrame  及  长度
    if( eStatus == MB_ENOERR ) // 无错
    {
		if(ucRcvAddress == xFuncHandlers.pcmdAddr->SlaveMBAddr) // 设备地址相等
			eStatus = xMBRcvData_Save(ucMBFrame,&xFuncHandlers); //保存 数据 到 xFuncHandlers 中。 xFuncHandlers 全局数据块
		else
			eStatus = MB_ADDRESS_DEFFERENT; // 设备地址 不同 出错 
		
		//----- 送出数据 接收消息 ----------
		err = OSSemPost(_485RevSem);  // 最多等待 160ms. 已收到数据，设置 事件
		if(err != OS_ERR_NONE){
			const char *ps = Get_OSErrorStr(err);
			ErrorMessage("\n FLG_ER:");  // 应急发 送, 无完整性 限止
			ErrorMessage(ps);  // 应急发 送, 无完整性 限止
		}
  
    }
	lastMBError = eStatus; // 保存出错码 
	return eStatus;
}

void MBerrShow(const char *ps,eMBErrorCode errCode) // 显示 Modbus 出错信息 
{
	if(MB_ENOERR != errCode) // 有错误
	{
		const char *pstr;
		switch(errCode)
		{
		    //MB_ENOREG,                  /*!< illegal register address. */
		    case MB_EPORTERR:                /*!< porting layer error. */
				pstr = "M_PORTERR ";
				break;
		    case MB_ENORES:                  /*!< insufficient resources. */
				pstr = "M_NORES ";
				break;
		    case MB_EIO:                     /*!< I/O error. */
				pstr = " M_IO ";
				break;
		    case MB_EILLSTATE:               /*!< protocol stack in illegal state. */
				pstr = " M_ILLSTA ";  // 未开始 
				break;
		    case MB_ETIMEDOUT:                /*!< timeout error occurred. */
				pstr = " M_TIMEOUT ";
				break;
			case MB_ILLEGAL_FUNCTION:    // 无功能号
				pstr = " M_NOFUNNO ";
				break;
			case MB_ADDRESS_DEFFERENT: // 设备地址 不同 出错 
				pstr = " MCADR_ERR ";
				break;
			case MB_CMD_DEFFERENT: // 数据 地址出错. 命令 不同 出错  
				pstr = " MDADR_ERR ";
				break;
			case MB_DATA_TOOLONG:
				pstr = " MDTOOLONG_ERR "; // 数据太长 
				break;
			case MB_DATA_TOOSHORT:
				pstr = " MDTOOSHORT_ERR "; // 数据太长
				break;
			case MB_WRITE_ERR:		// 写数不 成功 
				pstr = " MWRITE_ERR "; // 数据太长 
				break;
			case MB_READTIMEOUT:	// 读 485 超时 
				pstr = " MREADTIMEOUT_ERR "; // 数据太长 
				break;
			case MB_WAITERR:		// 设置 等待 标志时出错 
				pstr = " MWAITERR_ERR "; // 数据太长 
				break;
			case MB_MOTORNOERR:		// motor no 序号错误, 使用了 不 存在 的 机号 , 参数出错  
				pstr = " MMOTORNOERR_ERR "; // 数据太长 
				break;
		    case MB_EINVAL:                  /*!< illegal argument. */
				pstr = "M_INVAL ";
				break;
			default:
				pstr = "UNKNOW_ERR";
				break;
		}
		ssprintf("%s,%s",ps,pstr); // 显示 
	}
}


/* ----------------------- Start implementation -----------------------------*/
eMBErrorCode   eMBInit( eMBMode eMode, UCHAR ucSlaveAddress, UCHAR ucPort, ULONG ulBaudRate, eMBParity eParity )
{
    eMBErrorCode    eStatus = MB_ENOERR;

    /* check preconditions */
    if( ( ucSlaveAddress == MB_ADDRESS_BROADCAST ) ||
        ( ucSlaveAddress < MB_ADDRESS_MIN ) || ( ucSlaveAddress > MB_ADDRESS_MAX ) )
    {
        //eStatus = MB_EINVAL; // 非法段 
		ucSlaveAddress = MB_ADDRESS_MIN;
    }


    {
        ucMBAddress = ucSlaveAddress; // 设置地址 
	//---- 设置 处理函数  地址 
        switch ( eMode )
        {
#if MB_RTU_ENABLED > 0
        case MB_RTU:
            //peMBFrameSendCur = eMBRTUSend; // 发送数据 ，最多等 160ms 接收回应。 功能: 保存数据， 并设置 发送事件
            //peMBFrameReceiveCur = eMBRTUReceive; // 功能: 接收, 由轮询 应答 调用
            //pxMBFrameCBByteReceived = xMBRTUReceiveFSM; // // sci 接收中断调用
            //pxMBFrameCBTransmitterEmpty = xMBRTUTransmitFSM; // 发送 直到完成
            //pxMBPortCBDataDeal = xMBRTURevDataDeal; // 被 接收 超时中断 调用 . 功能: 设置 就绪、接收完成 事件, 并关定时器. 设 接收空闲 状态.

            eStatus = eMBRTUInit( ucMBAddress, ucPort, ulBaudRate, eParity );
            break;
#endif
#if MB_ASCII_ENABLED > 0
//        case MB_ASCII:
//            peMBFrameSendCur = eMBASCIISend;   //发送数据 ，最多等 160ms 接收回应。
//            peMBFrameReceiveCur = eMBASCIIReceive;
//            pxMBFrameCBByteReceived = xMBASCIIReceiveFSM;
//            pxMBFrameCBTransmitterEmpty = xMBASCIITransmitFSM;
//            pxMBPortCBDataDeal = xMBASCIITimerT1SExpired;
//
//            eStatus = eMBASCIIInit( ucMBAddress, ucPort, ulBaudRate, eParity );
//            break;
#endif
        default:
            eStatus = MB_EINVAL; // 非法数码 
        }

    }
    return eStatus;
}

//eMBErrorCode
//eMBRegisterCB( UCHAR ucFunctionCode, pxMBFunctionHandler pxHandler ) // 设置 功能 码 与 对应的 功能 函数 
//
//

//eMBErrorCode eMBPoll( void ) // 从设备 Modbus 数据接收  
//

