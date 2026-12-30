/*
This file is part of CanFestival, a library implementing CanOpen Stack.

Copyright (C): Edouard TISSERANT and Francis DUPIN
AVR Port: Andreas GLAUSER and Peter CHRISTEN

See COPYING file for copyrights details.

This library is free software; you can redistribute it and/or
modify it under the terms of the GNU Lesser General Public
License as published by the Free Software Foundation; either
version 2.1 of the License, or (at your option) any later version.

This library is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Lesser General Public License for more details.

You should have received a copy of the GNU Lesser General Public
License along with this library; if not, write to the Free Software
Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
*/

//#define DEBUG_WAR_CONSOLE_ON
//#define DEBUG_ERR_CONSOLE_ON  // 不需要, 因 没有 MSG_ERR 引用 
//------------------------------
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "Type_def.h"


//---------------------------------
#include "can_f28335f1.h"
#include "timer.h"
#include "data.h"
//------------------------
#include "MasterConfig.h"

//---------------------------------------
#pragma DATA_SECTION(messBuf,"ExpandConstRam"); // 发送 采用 Xram 缓存 
#pragma DATA_SECTION(messBuf_b,"ExpandConstRam"); // 发送 采用 Sram, 内部 缓存, 驱动器需要快  

//------------------------------
//extern int DintCnt;	//interrupt count
extern CanRxBuf_t  	CanaRxBuf;
extern CanRxBuf_t	CanbRxBuf;

//--------------------------------
extern void printf(const char * str);//向监视口显示信息,1次最多200字符
extern void ShowMessageInterrupt(char * str);

//----------------------------
/* Gestion d'un buffer tournant de messages CAN en Tx pour que le transfert
 * en mode block fonctionne avec SDO_BLOCK_SIZE > 3 
 */
#define MESS_BUFFER_SIZE (SDO_BLOCK_SIZE + 3)  /* real  16+3 */
typedef struct  
{  // Message size = 3+8=11 ram(16bit)
    Message Buf[MESS_BUFFER_SIZE]; /* 8+3=11 条 CAN 消息( MAX:3*32bit) */
    Message *readp;
    Message *writep;
} MessBuf_t;


//--------------------------
int GetMessBuf_len(MessBuf_t *pFifo); // 写入 缓存 
int CanRxBuf_Read(CanRxBuf_t *pFifo, Message *mrx);
void CanRxBuf_Init(CanRxBuf_t *pFifo);

//---------------------------------
MessBuf_t messBuf;  // 发送 CanOpen a 消息 缓存 
MessBuf_t messBuf_b;  // 发送  CanOpen b 消息 缓存 

void MessBuf_Init(MessBuf_t *pFifo);
int MessBuf_Write(MessBuf_t *pFifo, Message *pgd);
int MessBuf_Read(MessBuf_t *pFifo, Message *pgd); // Only use in interrupt 

 uint8_t txa_fifo_in_use = 0;
 uint8_t txb_fifo_in_use = 0;

//TIMEVAL last_counter_val = 0;
//TIMEVAL last_counter_val_b = 0;
//TIMEVAL elapsed_time = 0;

static CO_Data *Canaco_data = NULL;
static CO_Data *Canbco_data = NULL;

//void clearTimer(void)  /* 无调用, 时钟硬件初始化, CANopen 清 时钟, 暂时无功能 */

//int bAlarmChkStart = 0;
void start_callback(CO_Data* d, UNS32 id)  /* 空函数, 报警时 回调 , call back function */
{
//	bAlarmChkStart++;
} 

extern s_timer_entry timers_a[]; //= {{TIMER_FREE, NULL, NULL, 0, 0, 0},};
extern s_timer_entry timers_b[]; //= {{TIMER_FREE, NULL, NULL, 0, 0, 0},};

// Initializes the timer, turn on the interrupt and put the interrupt time to zero
void initTimer(int bCana) // 只对CANb, 启动 CanOpen, 计时器 清 0 
{

 	if(bCana)
		memset(timers_a,0,sizeof(s_timer_entry)*MAX_NB_TIMER );
	else
		memset(timers_b,0,sizeof(s_timer_entry)*MAX_NB_TIMER );

	// this is needed for correct canfestival virtual timer management start
	if(bCana)
		SetAlarm(Canaco_data, 0, start_callback, 100000, 0);  /*只对 CANb  报警 start_callback, 100ms, 单次  */
	else
		SetAlarm(Canbco_data, 0, start_callback, 100000, 0);  /*只对 CANb  报警 start_callback, 100ms, 单次  */

}

TIMEVAL getTimer(int bCana)	// 取当前 时间值
{
	TIMEVAL time;
	if(bCana)
		time = ECanaRegs.CANTSC ;	// units: us
	else
		time = ECanbRegs.CANTSC ;	// units: us 
	return time; 
	 
}

//Set the timer for the next alarm.
void setTimer(TIMEVAL value,int bCana)  /* 设置 TCS 溢出 时间 */
{
	U32 Flag;
	// = ECanShadow.CANTRS.all;
	//------- 重 设 超时时间 ----------------
	if(bCana){
		Flag = ECanaRegs.CANTOC.all;
		Flag &= ~(1L<<16);	// Close rev 16 超时 
		ECanaRegs.CANTOC.all = Flag;	// Close rev 16 超时 
	}else{
		Flag = ECanbRegs.CANTOC.all;
		Flag &= ~(1L<<16);	// Close rev 16 超时 
		ECanbRegs.CANTOC.all = Flag;	// Close rev 16 超时  
	}

	Flag |= (1L<<16);	// Open rev16 
	if(bCana){
		ECanaMOTORegs.MOTO16 = value;	//  超时 
		ECanaRegs.CANTOC.all = Flag;	// Open rev 16 超时 比较 开, 发送 超时 全开 
	}else{
		ECanbMOTORegs.MOTO16 = value;	//  超时 
		ECanbRegs.CANTOC.all = Flag;	// Open rev 16 超时 比较 开, 发送 超时 全开 
	}
}

//

//Return the elapsed time to tell the Stack how much time is spent since last call.
// 全设为 Canb
//TIMEVAL getElapsedTime()  // 消耗时间 一间取出, last_counter_val 值就会改变 
//{
//  	TIMEVAL elapsed=0;	//U32
//	uint32_t timer;
//	
//
//	timer = ECanbRegs.CANTSC;	 
//	//last_counter_val = timer; // 设置时间起点 // 设置 时间 起点 
//	if(timer < last_counter_val) //换算成绝对 时间 值 
//		timer += 0x80000000U;
//  	elapsed = timer - last_counter_val;	// + elapsed_time;
//	////printf("elapsed %lu - %lu %lu %lu\r\n", elapsed, timer, last_counter_val, elapsed_time);
//	return elapsed;
//}


// This function handles Timer 3 interrupt request.
//void TIM3_IRQHandler(void)  /*  不需要,  时钟 中断请求, 时间发布  */
//{
//	////printf("--\r\n");
//	//if(TIM_GetFlagStatus(TIM3, TIM_SR_UIF) == RESET)
//	//	return;
//	//last_counter_val = 0;
//	//elapsed_time = 0;
//	//TIM_ClearITPendingBit(TIM3, TIM_SR_UIF);
//	timeDispatch(); // 只对 CANb
//}


void 	InitializeMessBuf() // can 消息队列 清 0 , 指向 初始位 	
{
  	MessBuf_Init(&messBuf); // 发送  can 消息队列 清 0 , 指向 初始位    
  	MessBuf_Init(&messBuf_b); // 发送 can 消息队列 清 0 , 指向 初始位 
  	CanRxBuf_Init(&CanaRxBuf);   // 接收  cana
	CanRxBuf_Init(&CanbRxBuf);	// 接收  
}

//Initialize the CAN hardware 
unsigned char canInit(int bCana,CO_Data * d, uint32_t bitrate)  // messBuf 首尾指针相等, 指向起始地址,data 回调函数  设置
{
    
  /* save the canfestival handle */  
  
  //bCana = *(d->iam_a_slave);	//  CANA 从机  
  	if(bCana){
	  	Canaco_data = d; // 保存到全局指针中 
	  	MessBuf_Init(&messBuf); /*// can 消息队列  0 , 指向 初始位    */
	  	CanRxBuf_Init(&CanaRxBuf);   // cana
  	}
  	else
  	{
		Canbco_data = d; // 保存到全局指针中 
		MessBuf_Init(&messBuf_b); // 发送 can 消息队列 清 0 , 指向 初始位    
		CanRxBuf_Init(&CanbRxBuf); // 接收 缓存 队列指针 首尾 相等 		
	}
  // 回调函数 
	d->heartbeatError = HeartBeatError;  		 // ConsumerHeartbeatAlarm 调用, 显示出错码, 原本是 空函数  
	d->initialisation = EnterInitialisationState; //setState-Initialisation调用, 空函数, 原本是 空函数  
	d->preOperational = EnterPreOperationalState; //setState-Pre_operational 调用, 复位 全体 node 通信层, 原是 _preOperational, 复位 全体 应用层 
	if (!(*(d->iam_a_slave)))	// 主机 , 回调 启动 所有 从机 
		d->operational = EnterOperationalState;		//setState-Operational,  启动所有 从 节点, 原本 _operational 空函数 
    d->post_SlaveStateChange = SlaveStateChange;//proceedNODE_GUARD-newNodeState 调用, 状态切换显示, 原本 _post_SlaveStateChange 空函数,
	if (!(*(d->iam_a_slave)))	// 主机 , 回调 配置 从机 
		d->post_SlaveBootup = SlaveBootup;   // 启动配置, proceedNODE_GUARD-Initialisation 调用, 启动 初始 配置, 原本 _post_SlaveBootup 空函数 
	d->stopped = EnterStoppedState;				//setState-stop 调用, 显示, 原本 _stopped, 空函数
	d->post_TPDO = PostTPDO;  					//proceedSYNC 调用, 空函数, 原本空函数_post_TPDO 
	//d->post_RPDO = PostRPDO; 
	d->post_emcy = PostEmcy;					//proceedEMCY 调用, 显示出错码,  原本空函数 _post_emcy, 

	// WriteSDO 参数 CheckSDOBeforeContinue 	//transfers[line].Callback = CheckSDOBeforeContinue, 被 proceedSDO 调用. 

  return 1;
}


//-------- 设置 发送 超时 --------------
void setTxOVTime(volatile U32 *pMotox,volatile struct ECAN_REGS *pCanx,int mboxX,U32 timex)
{
	U32 data;
	*pMotox = pCanx->CANTSC + timex;	// 0.1s 发送超时 
	data = pCanx->CANTOC.all;
	data |= (1L<<mboxX);	// 设 TOCx
	pCanx->CANTOC.all = data;
}

//------------------------------
#define CAN_ID_STD 		0	// 标准 CAN
#define CAN_RTR_REMOTE	1 	// 远程
#define CAN_RTR_DATA	0	// 本地 CAN
// The driver send a CAN message passed from the CANopen stack
// 从 Canopen 发送一帧 can 帧 
void lowlevel_canFilled( volatile struct MBOX *pCanBox,Message *m) //  调用前 需关 ME 
{
	struct MBOX TxMessage = {0};

	//-------- 填充 ------------
	TxMessage.MSGID.bit.STDMSGID = m->cob_id; // StdId
	TxMessage.MSGID.bit.IDE = CAN_ID_STD;
	if(m->rtr)
  		TxMessage.MSGCTRL.bit.RTR = CAN_RTR_REMOTE;
	else
  		TxMessage.MSGCTRL.bit.RTR = CAN_RTR_DATA;
	TxMessage.MSGCTRL.bit.DLC = m->len;

	TxMessage.MDL.byte.BYTE0 = m->data[0];
	TxMessage.MDL.byte.BYTE1 = m->data[1];
	TxMessage.MDL.byte.BYTE2 = m->data[2];
	TxMessage.MDL.byte.BYTE3 = m->data[3];
	TxMessage.MDH.byte.BYTE4 = m->data[4];
	TxMessage.MDH.byte.BYTE5 = m->data[5];
	TxMessage.MDH.byte.BYTE6 = m->data[6];
	TxMessage.MDH.byte.BYTE7 = m->data[7];

	//------ 写入 ------------
	*pCanBox = TxMessage;

}


//void USB_HP_CAN1_TX_IRQHandler(int bCana) // 中断 CAN1 发送 中断程序 
void canTxHandler(int bCana)	// 中断调用, 或关中断调用, 0~9 can 发送中断 , 访问邮箱的 2 种方法, 1, 中断法, 2, CDR 法, 快速修改邮箱, 需使用 TRR, TRS 
{
  	volatile struct ECAN_REGS *pCan;
	volatile struct ECAN_MBOXES *pCanBox;
	volatile struct MBOX *pBox;
	//volatile struct MOTO_REGS *pCanMoto;
	struct ECAN_REGS ECanShadow;
	volatile struct MOTO_REGS *pMoto;
	unsigned long transflag;
	Message msg;
	MessBuf_t *pMess;
	//U32 timevalue;
	int len;

	//--- 定指针 -------------
	if(bCana)
	{
		pCan 	= &ECanaRegs;
		pCanBox = &ECanaMboxes;	//.MBOX0;
		pMess = &messBuf;
		pMoto = &ECanaMOTORegs;
	}
	else
	{
		pCan 	= &ECanbRegs;
		pCanBox = &ECanbMboxes;	//.MBOX0;
		pMess = &messBuf_b;
		pMoto = &ECanbMOTORegs;
	}
	//----- 取数据 -----------
	len = GetMessBuf_len(pMess); // 取队列 长度 
	transflag = 0L;

	if(len > 0) // 有数据 , 一次最多 发送 10 条 message ,10, 11,12,13,14,15 等 6 ，邮箱未用 
	{
	
		{
			//-- ME 需关闭 才能 修改 MSGID------禁止 bit15~bit6 ME , 才可修改 MSGID -------------------
			ECanShadow.CANME.all = pCan->CANME.all;
			ECanShadow.CANME.all &= ~0x3FFL; // bit9~0 清0 , 禁止 ME 
			pCan->CANME.all = ECanShadow.CANME.all; 	// 禁止 

			if(len > 10) len = 10;
			
			if(len == 10)
			{
				pBox = &pCanBox->MBOX9;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));		// 设置发送标志 
				setTxOVTime(&pMoto->MOTO9,pCan,9,100000L);	// 0.1s 发送超时 pMoto->MOTO9 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 9)
			{
				pBox = &pCanBox->MBOX8;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO8,pCan,8,100000L);	// 0.1s 发送超时 pMoto->MOTO8 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 8)
			{
				pBox = &pCanBox->MBOX7;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO7,pCan,7,100000L);	// 0.1s 发送超时 pMoto->MOTO7 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 7)
			{
				pBox = &pCanBox->MBOX6;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO6,pCan,6,100000L);	// 0.1s 发送超时 	pMoto->MOTO6 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 6)
			{
				pBox = &pCanBox->MBOX5;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO5,pCan,5,100000L);	// 0.1s 发送超时 pMoto->MOTO5 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 5)
			{
				pBox = &pCanBox->MBOX4;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO4,pCan,4,100000L);	// 0.1s 发送超时 pMoto->MOTO4 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 4)
			{
				pBox = &pCanBox->MBOX3;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO3,pCan,3,100000L);	// 0.1s 发送超时 pMoto->MOTO3 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 3)
			{
				pBox = &pCanBox->MBOX2;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO2,pCan,2,100000L);	// 0.1s 发送超时 pMoto->MOTO2 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 2)
			{
				pBox = &pCanBox->MBOX1;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO1,pCan,1,100000L);	// 0.1s 发送超时 pMoto->MOTO1 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			}

			if(len == 1)
			{
				pBox = &pCanBox->MBOX0;
				MessBuf_Read(pMess, &msg);	// 取数
				lowlevel_canFilled(pBox,&msg); // 填充 
				transflag |= (1L<<(--len));			// 设置发送标志 
				setTxOVTime(&pMoto->MOTO0,pCan,0,100000L);	// 0.1s 发送超时 pMoto->MOTO0 = pCan->CANTSC + 100000L;	// 0.1s 发送超时 
			} // end len==1
		}// end 填充 		
		
		//-- ME 需开启  -------------------
		ECanShadow.CANME.all = pCan->CANME.all;
		ECanShadow.CANME.all |= 0x3FFL; // bit15~6 清0 , 禁止 ME 
		pCan->CANME.all = ECanShadow.CANME.all; 	// 禁止 

		// 发送 
		pCan->CANTRS.all |= transflag;	// 32bit 操作  //BOX0 发送
		if(bCana)	txa_fifo_in_use = 1;	// 设置 正 在发送 		
		else		txb_fifo_in_use = 1;	//  在中断中, 不需要 关中断
	}
	else // 无数据 
	{
		if(bCana)	txa_fifo_in_use = 0;	// 设置 正 在发送 		
		else		txb_fifo_in_use = 0;	// 在中断中, 不需要 
	}
}

//----- 直接发送 -------
void lowlevel_canSend( U32 bCana,Message *m) // 需 中断 或 关中断 调用, 直接发送 
{
  	volatile struct ECAN_REGS *pCan;
	volatile struct ECAN_MBOXES *pCanBox;
	volatile struct MBOX *pBox;
	struct ECAN_REGS ECanShadow;
	volatile struct MOTO_REGS *pMoto;
	//U32 data;

	//--- 定指针 -------------
	if(bCana)
	{
		pCan 	= &ECanaRegs;
		pCanBox = &ECanaMboxes;	//.MBOX0;
		pMoto 	= &ECanaMOTORegs;
	}
	else
	{
		pCan 	= &ECanbRegs;
		pCanBox = &ECanbMboxes;	//.MBOX0;
		pMoto 	= &ECanbMOTORegs;
	}

	//-- ME 需关闭 才能 修改 MSGID------禁止 bit15~bit6 ME , 才可修改 MSGID -------------------
	ECanShadow.CANME.all = pCan->CANME.all;
	ECanShadow.CANME.all &= ~(1L<<0);	// 0xFFFFFFFEL; // bit0 清0 , 禁止 ME 
	pCan->CANME.all = ECanShadow.CANME.all; 	// 禁止 

	//------ 写入 -------
	pBox = &pCanBox->MBOX0;
	lowlevel_canFilled(pBox,m); // 填充 
	setTxOVTime(&pMoto->MOTO0,pCan,0,100000L);	// 0.1s 发送超时 
	//-- ME 需开启  -------------------
	ECanShadow.CANME.all = pCan->CANME.all;
	ECanShadow.CANME.all |= (1L<<0); //0x3FFL; // 开 ME 
	pCan->CANME.all = ECanShadow.CANME.all; 	// 开启  

	//  计时器 清 0 
	//EALLOW;
	//pCan->CANTSC = 0x00000000;	// 计数器 清 0 ,  60ms 超时 
	//EDIS;

	//--- 发送 ----
	pCan->CANTRS.all |= 0x01L;	// 32bit 操作  / 设置发送标志 

}

// The driver send a CAN message passed from the CANopen stack
unsigned char canSend(CAN_PORT portx, Message *m)  // 返回 0 表示 成功
{
	CPU_SR_ALLOC();
	unsigned char rv=0;
	MessBuf_t *pMess ;	// CANa
 	volatile struct ECAN_REGS *pCan;
	U32 trans;
	//U32 portx = (U32)notused;
	uint8_t tx_fifo_in_use;

	//--- 定指针 -------------
	//portx = !portx;	// need rem 
	if(portx)	// CANa
	{
		tx_fifo_in_use =txa_fifo_in_use;
		pCan 	= &ECanaRegs;
		pMess 	= &messBuf;
	}
	else	// CANb
	{
		tx_fifo_in_use =txb_fifo_in_use;
		pCan 	= &ECanbRegs;
		pMess 	= &messBuf_b;
	}
	//----------查看发送 值---------------------
	trans = pCan->CANTRS.all & 0x01L;

  	// 
	DisableInterrupt;	// 关中断 
	if (tx_fifo_in_use) //  正 在 发送
		rv = MessBuf_Write(pMess, m);	// ? 0 : 1; // MessBuf_Write 返回 1, 表示 无空间 , 无空间 rv = 0, 否则 rv=1(成功) 
	else{
		if(trans)	// 正在发送 , 会产生中断, 只需写入队列, 同时 说明有错误
		{
			printf("\n Cana send error! "); // 显示 出错信息 
			rv = MessBuf_Write(pMess, m);	// ? 0 : 1; // MessBuf_Write 返回 1, 表示 无空间 , 无空间 rv = 0, 否则 rv=1(成功) 
		}
		else // 未发送, 则启动 发送 
		{
			lowlevel_canSend(portx,m); // 低层直接 发送 
			rv = 0;	// 表示 成功 
		}
		if(portx)	txa_fifo_in_use = 1;	// 设置 正 在发送 		
		else		txb_fifo_in_use = 1;

	}
	EnableInterrupt;	// 开中断 
	return rv;
}

//The driver pass a received CAN message to the stack
/*
unsigned char canReceive(Message *m)
{
}
*/
#define CAN_Id_Standard 0
void CAN_Receive(volatile struct MBOX *pBox,CanRxBuf_t *pRevBuf, char *dispStr ) // 中断 或 关中断时 调用 .
{
	int Space;

	/* calcul espace restant dans la fifo , 计算 队列 空余 长度 */	
	Space = (pRevBuf->writep < pRevBuf->readp) ? 
		(pRevBuf->readp - pRevBuf->writep -1) : (pRevBuf->readp - pRevBuf->writep + (CANRX_BUFFER_SIZE-1));
	if(Space == 0)  // 长度
	{ 
		ShowMessageInterrupt(dispStr);
		return ;  //不够长 , 无空间 
	}
	/* Get the Id */
	pRevBuf->writep->IDE =(uint8_t)0x01 & pBox->MSGID.bit.IDE; 
	if (pRevBuf->writep->IDE == CAN_Id_Standard) // 标准帧 
	{
		pRevBuf->writep->StdId = pBox->MSGID.bit.STDMSGID ;
	}
	else
	{
		pRevBuf->writep->ExtId = (uint32_t)0x1FFFFFFF & (pBox->MSGID.all );
	}

	pRevBuf->writep->RTR = pBox->MSGCTRL.bit.RTR ;
	/* Get the DLC */
	pRevBuf->writep->DLC = pBox->MSGCTRL.bit.DLC ;
	/* Get the data field */
	pRevBuf->writep->Data[0] = pBox->MDL.byte.BYTE0 ; //(uint8_t)0xFF & pBox->MDL.byte.BYTE0 ; //
	pRevBuf->writep->Data[1] = pBox->MDL.byte.BYTE1 ; //(uint8_t)0xFF & pBox->MDL.byte.BYTE1 ; //
	pRevBuf->writep->Data[2] = pBox->MDL.byte.BYTE2 ; //(uint8_t)0xFF & pBox->MDL.byte.BYTE2 ; //
	pRevBuf->writep->Data[3] = pBox->MDL.byte.BYTE3 ; //(uint8_t)0xFF & pBox->MDL.byte.BYTE3 ; //
	pRevBuf->writep->Data[4] = pBox->MDH.byte.BYTE4 ; //(uint8_t)0xFF & pBox->MDH.byte.BYTE4 ; //
	pRevBuf->writep->Data[5] = pBox->MDH.byte.BYTE5 ; //(uint8_t)0xFF & pBox->MDH.byte.BYTE5 ; //
	pRevBuf->writep->Data[6] = pBox->MDH.byte.BYTE6 ; //(uint8_t)0xFF & pBox->MDH.byte.BYTE6 ; //
	pRevBuf->writep->Data[7] = pBox->MDH.byte.BYTE7 ; //(uint8_t)0xFF & pBox->MDH.byte.BYTE7 ; //

  //------- 移动指针 -----------
	pRevBuf->writep++;
	if (pRevBuf->writep >= (pRevBuf->Buf + CANRX_BUFFER_SIZE ))
		pRevBuf->writep = pRevBuf->Buf;

}


unsigned char canChangeBaudRate_driver( CAN_HANDLE fd, char* baud)
{
	return 0;
}

/**
  * @brief  This function handles CAN1 RX0 interrupt request.
  * @param  None
  * @retval None
  */

//void USB_LP_CAN1_RX0_IRQHandler(void) // 接收 中断 
int bCanOpenStart = 0;	// 启动 CanOpen
void canRxDealHandler(int canport) // canopen 接收 处理 
{
	int bFail;
	CanRxBuf_t	*pBuf;
	Message rxm = {0};

	if(bCanOpenStart == 0)	return;	// 未开始 
	if(canport == CANa)	{// CANa
		pBuf = &CanaRxBuf;
	}else{	// CANb
		pBuf = &CanbRxBuf;
	}

	//------ 一次处理 完 所有数据 ----------
	do{
		bFail = CanRxBuf_Read(pBuf,&rxm); // 有 数据 
		if(bFail == 0) {// 有 数据 
			if(canport)
				canDispatch(Canaco_data, &rxm);  /* Cana 分配, 发送 过程 数据*/
			else
				canDispatch(Canbco_data, &rxm);  /* Canb 分配, 发送 过程 数据*/
		}
	}while(!bFail);
}

//void disable_it(void)
//{
//	TIM_ITConfig(TIM3, TIM_IT_Update, DISABLE);
//  	CAN_ITConfig(CANx, CAN_IT_FMP0, DISABLE);
//}

//void enable_it(void)
//{
//	TIM_ITConfig(TIM3, TIM_IT_Update, ENABLE);
//	CAN_ITConfig(CANx, CAN_IT_FMP0, ENABLE);
//}

void CanRxBuf_Init(CanRxBuf_t *pFifo)
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	pFifo->readp=pFifo->writep=pFifo->Buf;  // can 消息队列 清 0 , 指向 初始位
	EnableInterrupt; 
}


/*--------- Jeu de fonctions pour utiliser le buffer de messages CAN ----------*/
/*=============================================================================*/

void MessBuf_Init(MessBuf_t *pFifo)
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	pFifo->readp=pFifo->writep=pFifo->Buf;  // can 消息队列 清 0 , 指向 初始位
	EnableInterrupt; 
}

//----- 计算长度  --------
int GetMessBuf_len(MessBuf_t *pFifo) // 写入 缓存 
{
	int Space;
	/* calcul espace restant dans la fifo , 计算 队列 空余 长度 */
	
	Space = (pFifo->writep < pFifo->readp) ? 
		(pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writep + (MESS_BUFFER_SIZE-1));
	//------- 计算 队列 长度 --------
	Space = MESS_BUFFER_SIZE - Space-1;  // 计算 长度 
	
	return Space;  // 返回 队列 长度  
}

/* Ecriture d'un nouveau message dans le buffer
 * retour :  1 buffer plein
 *           0 ok
 */
int MessBuf_Write(MessBuf_t *pFifo, Message *pgd) // 关中断 后 才能 调用,  写入 缓存 
{
	int Space;
	/* calcul espace restant dans la fifo , 计算 队列 空余 长度 */
	 
	Space = (pFifo->writep < pFifo->readp) ? 
		(pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writep + (MESS_BUFFER_SIZE-1));
	if(Space == 0)  // 长度 
		return 1;  //不够长 , 则返回 1, 无空间 
	*(pFifo->writep)=*pgd;  // 写入队列 
	//------ 移动指针 -------
	pFifo->writep++;
	if (pFifo->writep >= (pFifo->Buf + MESS_BUFFER_SIZE ))
		pFifo->writep = pFifo->Buf;
	return 0;
}

/* Lecture d'un  message dans le buffer
 * retour :  1 buffer vide
 *           0 ok
 */
int MessBuf_Read(MessBuf_t *pFifo, Message *pgd) // 中断调用 , 不需要 关中断, 从 pFifo 中 读数据 到 pgd 中 
{
	if (pFifo->readp == pFifo->writep)
		return 1;
	*pgd=*(pFifo->readp);
	//---中断调用, 不需 关中断处理 --- 移动指针 -------
	//DisableInterrupt;
	pFifo->readp++;
	if(pFifo->readp >= (pFifo->Buf + MESS_BUFFER_SIZE))
		pFifo->readp = pFifo->Buf;
	//EnableInterrupt;

	return 0;
}

int CanRxBuf_Write(CanRxBuf_t *pFifo, CanRxMsg *pgd) // 暂时未用,  关中断 后 才能 调用,  写入 缓存 
{
	int Space;

	/* calcul espace restant dans la fifo , 计算 队列 空余 长度 */	
	Space = (pFifo->writep < pFifo->readp) ? 
		(pFifo->readp - pFifo->writep -1) : (pFifo->readp - pFifo->writep + (CANRX_BUFFER_SIZE-1));
	if(Space == 0)  // 长度 
		return 1;  //不够长 , 则返回 1, 无空间 
	*(pFifo->writep)=*pgd;  // 写入队列 
	//------ 移动指针 -------
	pFifo->writep++;
	if (pFifo->writep >= (pFifo->Buf + CANRX_BUFFER_SIZE ))
		pFifo->writep = pFifo->Buf;
	return 0;
}


//void MoveCanBufPoint(CanRxBuf_t *pFifo) // 主程序调用 , 否则出错 
//{
//	//--- 主程序 调用, --- 移动指针 -------
//	DisableInterrupt;
//	pFifo->readp++;
//	if(pFifo->readp >= (pFifo->Buf + CANRX_BUFFER_SIZE))
//		pFifo->readp = pFifo->Buf;
//	EnableInterrupt;
//}

int CanRxBuf_Read(CanRxBuf_t *pFifo, Message *mrx) // 主程序 调用 , 需要 关中断, 从 pFifo 中 读数据 到 pgd 中 
{ 
	CPU_SR_ALLOC();

	while(pFifo->readp != pFifo->writep)	// 有数据 
	{
		if(pFifo->readp->IDE == 1)	// 跳过 扩展帧 
		{
			//--- 主程序 调用, --- 移动指针 -------
			DisableInterrupt;
			pFifo->readp++;
			if(pFifo->readp >= (pFifo->Buf + CANRX_BUFFER_SIZE))
				pFifo->readp = pFifo->Buf;
			EnableInterrupt;
			continue;
		}
		//----- 转移数据 ---------
		mrx->cob_id = pFifo->readp->StdId;
	  	if(pFifo->readp->RTR == CAN_RTR_REMOTE)
			mrx->rtr = 1;
		mrx->len = pFifo->readp->DLC;
		{
			int i;
			for(i=0 ; i< mrx->len ; i++) // 取数据 
	  		 	mrx->data[i] = pFifo->readp->Data[i];
		}
		//--- 主程序 调用, --- 移动指针 -------
		DisableInterrupt;
		pFifo->readp++;
		if(pFifo->readp >= (pFifo->Buf + CANRX_BUFFER_SIZE))
			pFifo->readp = pFifo->Buf;
		EnableInterrupt;

		return 0;		// 取数据 成功 , 返回 0
	}
	return 1; // 无数据 

}




//--------------------the end --------

