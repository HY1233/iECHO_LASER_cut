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
 * File: $Id: mbrtu.c,v 1.18 2007/09/12 10:15:56 wolti Exp $
 */

//---------------------------
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"
#include "KoryComm.h"		// 定时函数 

//-------------------------
#include  <os.h>
#include "uCOS_Display.h"

/* ----------------------- Platform includes --------------------------------*/
#include "port.h"

/* ----------------------- Modbus includes ----------------------------------*/
#include "mb.h"
#include "mbrtu.h"
#include "mbframe.h"

//#include "mbcrc.h"
#include "mbport.h"


/* ----------------------- Defines ------------------------------------------*/
#define MB_SER_PDU_SIZE_MIN     4       /*!< Minimum size of a Modbus RTU frame. */
#define MB_SER_PDU_SIZE_MAX     256     /*!< Maximum size of a Modbus RTU frame. */
#define MB_SER_PDU_SIZE_CRC     2       /*!< Size of CRC field in PDU. */
#define MB_SER_PDU_ADDR_OFF     0       /*!< Offset of slave address in Ser-PDU. */
#define MB_SER_PDU_PDU_OFF      1       /*!< Offset of Modbus-PDU in Ser-PDU. */

//--------------------------------
extern unsigned int CRC16_calculata_q(unsigned int *pstr,int len);
//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒

//----------------------------
extern unsigned char ScicRxBuf[]; //scic用  256bytes
//extern OS_FLAG_GRP *Sem_Flg;
extern OS_EVENT *_485RevSem;				// eeprom 数据 信号 

/* ----------------------- Type definitions ---------------------------------*/
typedef enum
{
    STATE_RX_INIT,              /*!< Receiver is in initial state. */
    STATE_RX_IDLE,              /*!< Receiver is in idle state. */
    STATE_RX_RCV,               /*!< Frame is beeing received. */
    STATE_RX_ERROR              /*!< If the frame is invalid. */
} eMBRcvState;

typedef enum
{
    STATE_TX_IDLE,              /*!< Transmitter is in idle state. */
    STATE_TX_XMIT               /*!< Transmitter is in transfer state. */
} eMBSndState;

/* ----------------------- Static variables ---------------------------------*/
static volatile eMBSndState eSndState;
static volatile eMBRcvState eRcvState;

//volatile UCHAR  ucRTUBuf[MB_SER_PDU_SIZE_MAX];
#define  ucRTUBuf ScicRxBuf
//static volatile UCHAR *pucSndBufferCur;
//static volatile USHORT usSndBufferCount;

#define usRcvBufferPos End1No
//static volatile USHORT usRcvBufferPos;

//---------------------------------------
// 半字节CRC16(Dow_右移逆序) 0xA001 余式表
//---------------------------------------
#pragma DATA_SECTION(CRC_16_Tab,"OPT_DATA2");
const unsigned int CRC_16_Tab[16] =
{
  0x0000, 0xCC01, 0xD801, 0x1400, 0xF001, 0x3C00, 0x2800, 0xE401,
  0xA001, 0x6C00, 0x7800, 0xB401, 0x5000, 0x9C01, 0x8801, 0x4400
};

unsigned int crc16(unsigned char * pdata, unsigned char pdata_len)
{
  unsigned char i,temp;
  unsigned int crc_16 = 0xffff;
  for(i=0;i<pdata_len;i++)
  {
    temp = ((unsigned char)(crc_16&0x000F))^(pdata[i]&0x0F);
    crc_16 >>= 4;
    crc_16 ^= CRC_16_Tab[temp];
    temp = ((unsigned char)(crc_16&0x000F))^(pdata[i]>>4);
    crc_16 >>= 4;
    crc_16 ^= CRC_16_Tab[temp];
  }
  return crc_16;
}

/* ----------------------- Start implementation -----------------------------*/
int ModbusDataTimer = -1;
timeCallback_x	ModbusDataTimer_callback = 0;

eMBErrorCode  eMBRTUInit( UCHAR ucSlaveAddress, UCHAR ucPort, ULONG ulBaudRate, eMBParity eParity )
{
    eMBErrorCode    eStatus = MB_ENOERR;

	CPU_SR_ALLOC();

    ( void )ucSlaveAddress;
    ENTER_CRITICAL_SECTION(  ); // 关中断 , 有 ucCriticalNesting 嵌套计算 

    /* Modbus RTU uses 8 Databits. */
	eRcvState = STATE_RX_INIT;
    eSndState = STATE_TX_IDLE; // 设为  空闲 状态 
    if( xMBPortSerialInit( ucPort, ulBaudRate, 8, eParity ) == FALSE )
    {
        eStatus = MB_EPORTERR;
    }

    EXIT_CRITICAL_SECTION(  );  // 开中断 

    return eStatus;
}


void vMBPortTimersDisable( void ) // 由中断 调用. 关闭 10ms 超时 
{
	ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback);
}

#pragma DATA_SECTION(ReceiveStrBlock,"MODBUSRAMBLOCK");
UCHAR ReceiveStrBlock[300];	// 保存 485 接收 数据

//------------------------------------
//----- 485 接收 数据 处理 ---------------
eMBErrorCode  eMBRTUReceive( UCHAR * pucRcvAddress, UCHAR ** pucFrame, USHORT * pusLength )//   验证 crc, 并 取设备地址, 数据地址, 及长度. 由轮询 应答 调用
{
    eMBErrorCode    eStatus = MB_ENOERR;


    assert( usRcvBufferPos < MB_SER_PDU_SIZE_MAX );  // 256

    /* Length and CRC check */
    if( ( usRcvBufferPos >= MB_SER_PDU_SIZE_MIN )
        && ( crc16( ucRTUBuf, usRcvBufferPos ) == 0 ) ) //Crc 正确
    {
    	memcpy(ReceiveStrBlock,ucRTUBuf,usRcvBufferPos);
        /* Save the address field. All frames are passed to the upper layed
         * and the decision if a frame is used is done there.
         */
        *pucRcvAddress = ReceiveStrBlock[MB_SER_PDU_ADDR_OFF]; // 取 设备 地址

        /* Total length of Modbus-PDU is Modbus-Serial-Line-PDU minus
         * size of address field and CRC checksum.
         */
        *pusLength = ( USHORT )( usRcvBufferPos - MB_SER_PDU_PDU_OFF - MB_SER_PDU_SIZE_CRC );  // 取数据 长度

        /* Return the start of the Modbus PDU to the caller. */
        *pucFrame = ( UCHAR * ) & ReceiveStrBlock[MB_SER_PDU_PDU_OFF]; // 取数据 首地址。 采用 ScicRxBuf 全局变量数组
       // xFrameReceived = TRUE;
    }
    else
    {
		ucRTUBuf[usRcvBufferPos] = 0;	// 字符尾 
		if(usRcvBufferPos < MB_SER_PDU_SIZE_MIN) {
			ssprintf("\n SIZE_MIN,%s \n",ucRTUBuf);
		}else{
			ssprintf("\n CRC_ERR,%s \n",ucRTUBuf);
		}
        eStatus = MB_EIO;  // CRC 出错 
    }

    return eStatus;
}

// 生成 RTU MB 发送数据 
int  eMBRtuDataBuild( UCHAR ucSlaveAddress,UCHAR * pucFrame,UCHAR cmd,USHORT ucDataAddr,USHORT CntOrConent ) // 生成 发送 一帧 
{
    USHORT          usCRC16;
	UCHAR *pucSndBufferCur;
	int i=0;

    /* First byte before the Modbus-PDU is the slave address. */
    pucSndBufferCur = ( UCHAR * ) pucFrame;
    pucSndBufferCur[i++] = ucSlaveAddress;
    pucSndBufferCur[i++] = cmd;
	//-- 数据地址 ---------
    pucSndBufferCur[i++] = ( unsigned char )( ucDataAddr >> 8 ); // HIGH 8
    pucSndBufferCur[i++] = ( unsigned char )( ucDataAddr & 0xFF ); // LOW 8 
	//---- 数据长度(读) 或 数据 内容(写)
    pucSndBufferCur[i++] = ( unsigned char )( CntOrConent >> 8 ); // HIGH 8  读： 数据长度， 写：数据内容
    pucSndBufferCur[i++] = ( unsigned char )( CntOrConent & 0xFF ); // LOW 8 

    /* Calculate CRC16 checksum for Modbus-Serial-Line-PDU. */
    usCRC16 = crc16(  pucSndBufferCur, i );
    pucSndBufferCur[i++] = ( UCHAR )( usCRC16 & 0xFF );
    pucSndBufferCur[i++] = ( UCHAR )( usCRC16 >> 8 );
 
     return i;
}

// 生成 纪录 RTU MB 发送数据， 只对 0x14或 15
int  eMBRtuRecoderBuild( UCHAR ucSlaveAddress,UCHAR * pucFrame,USHORT recoderno,USHORT recoderlen,const USHORT *pStr ,int bWrite) // 生成  多数据 一帧
{
    USHORT          usCRC16;
	UCHAR *pucSndBufferCur;
	int i=0,j=0,cnt;

	if(recoderno > 66 ) { ESTOP0; recoderno = 66; }
	if(recoderlen > 140 ) { ESTOP0; recoderlen = 140; }
    /* First byte before the Modbus-PDU is the slave address. */
    pucSndBufferCur = ( UCHAR * ) pucFrame;
    pucSndBufferCur[i++] = ucSlaveAddress; // addr
    if(bWrite)	pucSndBufferCur[i++] = 0x15;	// 写  0x15
    else		pucSndBufferCur[i++] = 0x14;	// 读  0x14
    //---- 数据长度 ---- 写：7+Cnt*2, 读: 7+2 ----
    if(bWrite)	cnt = 7 + recoderlen*2 ; // 写
    else		cnt = 7;	// 7 +2 读
    pucSndBufferCur[i++] = cnt;
    //------ 参考 类型 ---06-------------
    pucSndBufferCur[i++] = 0x06;
    //-------文件号 ---- 01 ---------
    pucSndBufferCur[i++] = 0x00;
    pucSndBufferCur[i++] = 0x01;
    //------- 计录号 -----recoderno --------
    pucSndBufferCur[i++] = ( unsigned char )( recoderno >> 8 ); // HIGH 8
    pucSndBufferCur[i++] = ( unsigned char )( recoderno & 0xFF ); // LOW 8
    //-------计录长度 -----recoderlen-----------
    pucSndBufferCur[i++] = ( unsigned char )( recoderlen >> 8 ); // HIGH 8
    pucSndBufferCur[i++] = ( unsigned char )( recoderlen & 0xFF ); // LOW 8
    //----- 计录数据 -----pStr------------------------
    if(bWrite){
		for(j=0;j<recoderlen;j++)
		{
			pucSndBufferCur[i++] = ( unsigned char )(( pStr[j] >> 8 ) & 0xFF); // HIGH 8
			pucSndBufferCur[i++] = ( unsigned char )( pStr[j] & 0xFF ); // LOW 8
		}
    }
    /* Calculate CRC16 checksum for Modbus-Serial-Line-PDU. */
    usCRC16 = crc16(  pucSndBufferCur, i );
    pucSndBufferCur[i++] = ( UCHAR )( usCRC16 & 0xFF );
    pucSndBufferCur[i++] = ( UCHAR )( usCRC16 >> 8 );

     return i;
}
extern USHORT *GetGragphMapAddr();
eMBErrorCode  eMBRTUSend( UCHAR ucSlaveAddress,UCHAR * pucFrame,UCHAR cmd,USHORT ucDataAddr,USHORT CntOrConent ) // CntOrConent 解读。  读： 数据长度， 写：数据内容  发送一帧 命令
{
	int uLen;
	//const USHORT *pStr;

	if(eRcvState != STATE_RX_IDLE)  // 非空闲则 等 10ms 
	{
		OSTimeDly(5);	// 10ms 等待 
		if(eRcvState != STATE_RX_IDLE){ // 非空闲则 出错返回 
			ssprintf("\n485_txIO_err ");
			return MB_EIO; // scic 串口 出错 
		}
	}
	//----- 生成 发送帧 -------------
	uLen = eMBRtuDataBuild(ucSlaveAddress,pucFrame,cmd,ucDataAddr,CntOrConent);  //CntOrConent 解读。  读： 数据长度， 写：数据内容 生成 发送命令

	// 先设 标志,. 因为中断可能先发生 . 发完后  由 xMBRTUTransmitFSM 设为 STATE_TX_XMIT,以便 接收数据 有效. 无其它 用处
    eSndState = STATE_TX_XMIT;			// 发完后  由 xMBRTUTransmitFSM 设为 STATE_TX_XMIT , 接收数据 有效. 

	//------ 发送 数据 ---------------
	eMBWritePortSCIC((char *)pucFrame,uLen); // 发送。 485 写 串口
	
    							
	//------最多等 160ms 来接收 数据 . -设超时,  等待 信号 --------------
	{	INT8U os_err;
		OSSemSet (_485RevSem,0,&os_err);  // 信号 先 清 0
		OSSemPend(_485RevSem,100,&os_err); // 等待 信号量 200ms
		if(os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NONE ) // 非超时 
		{
			OSprintf("\nMBSem_pend:",os_err); // 显示出错码 
			return MB_WAITERR;	// 设置 等待标志时出错 
		}
		//------- 超时检测 ----------
		if(os_err == OS_ERR_TIMEOUT)
		{
			eRcvState = STATE_RX_IDLE;	// 超时 恢复 为 空闲 
			return MB_READTIMEOUT;		// 485 超时 
		}
		//----- 正常返回 ----------
		return MB_ENOERR;

	}
}




BOOL  xMBRTUReceiveFSM( void ) // 485  由 sci 接收中断调用。 设置 10ms 接收超时, 若无数据 则 产生定时中断处理 接收数据.  sci 接收中断调用 , 过程
{
    BOOL   xTaskNeedSwitch = FALSE;
 
    assert( eSndState == STATE_TX_IDLE );

	//--- 出错 状态 判断 ---------
    switch ( eRcvState )// 接收状态 
    {
    case STATE_RX_INIT: // 初始状态 则 开定时器 1800us
    case STATE_RX_ERROR: // 接收 出错 则 开定时器 
    case STATE_RX_IDLE: // 接收空闲 则 ucRTUBuf[1] 为起始地址 , 设 为接收状态 , 并开定时器 
        break;

    case STATE_RX_RCV: // 接收状态 若 小于 最大接收数 则 保存接收的 字符 , 再次开 定时器 
        if( End1No >= MB_SER_PDU_SIZE_MAX )
		{
            eRcvState = STATE_RX_ERROR; // 接收出错 
        }
        break;
	default:
		break;
    }
    //--- 设置 定时 处理 中断 --------------
	ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback);
	ModbusDataTimer = MSetAlarm(xMBRTURevDataDeal,12,0,&ModbusDataTimer_callback);	// 12ms 后 调用 xMBRTURevDataDeal 处理理数据
    //vMBPortTimersEnable(  ); //设 10ms 定时器 .
    return xTaskNeedSwitch;
}

BOOL  xMBRTUTransmitFSM( void ) // 设接收有效状态,  功能：只设 STATE_TX_IDLE 。 由发送中断 调用 , 发完会关闭 中断
{
    BOOL            xNeedPoll = FALSE;
	CPU_SR_ALLOC();

    assert( eRcvState == STATE_RX_IDLE ); // 确保 接收状态为 空闲, 否则出错 

    switch ( eSndState )  // 根据 发送状态 跳转 
    {
    case STATE_TX_IDLE: // 发送  空闲  则 激活 接收 中断  
        break;

    case STATE_TX_XMIT: // 发送完成 , 为接收准备 
		 DisableInterrupt;
		 End1No = Head1No = 0; // 接收 清 0 
    	 eRcvState = STATE_RX_RCV; //  设 为 接收状态 , 接收数据 有用 
         eSndState = STATE_TX_IDLE; // 设为  空闲 状态 
		 EnableInterrupt;
		 //----- 设置 接 收数据 处理 
		 ModbusDataTimer = MDelAlarm(ModbusDataTimer,ModbusDataTimer_callback);
		 ModbusDataTimer = MSetAlarm(xMBRTURevDataDeal,15,0,&ModbusDataTimer_callback);	// 15ms 后 调用 pxMBPortCBDataDeal 处理理数据

        break;
	default:
		break;
    }

    return xNeedPoll;
}

//--- 时间 到后 485 接收 数据  处理 --- 
void xMBRTURevDataDeal( void ) //功能: 设置 就绪、接收完成 事件, 并关定时器. 设 接收空闲 状态. 由定时中断调用,  RTU 超时处理 
{

	eMBErrorCode errCode = MB_ENOERR;
	//int len;
	CPU_SR_ALLOC();


    switch ( eRcvState ) // 由接收状态 化为 事件  
    {
    case STATE_RX_INIT: // 初始化状态 
		eRcvState = STATE_RX_IDLE;	// 设为空闲 状态 
        break;
    case STATE_RX_RCV: // 接收状态  超时 则设置 接收完成 
		errCode = MBusRevData_main();	// 取接收数据 , 并处理  
		MBerrShow("\nRCV:",errCode);	// 显示 出错码 
        //xMBPortEventPost( EV_FRAME_RECEIVED ); //  接收 完成 事件 (超时设置)
        break;
    case STATE_RX_ERROR: // 接收出错 , 无事件 
        break;
    default: // 其它状态 
        assert( ( eRcvState == STATE_RX_INIT ) ||
                ( eRcvState == STATE_RX_RCV ) || ( eRcvState == STATE_RX_ERROR ) );
		break;
    }

	//----- 关 10ms 超时 ----------
    vMBPortTimersDisable(  ); // 关闭 10ms 超时

	//----- 清理  ----------
	DisableInterrupt;
    eRcvState = STATE_RX_IDLE;
	Head1No = End1No = 0;
	EnableInterrupt;

}
