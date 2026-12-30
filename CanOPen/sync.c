/*
This file is part of CanFestival, a library implementing CanOpen Stack. 


Copyright (C): Edouard TISSERANT and Francis DUPIN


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

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 

/*!
** @file   sync.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 09:32:32 2007
**
** @brief
**
**
*/

#include "data.h"
#include "sync.h"
#include "canfestival.h"
#include "sysdep.h"

/* Prototypes for internals functions */

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param id                                                                                       
**/  
void SyncAlarm(CO_Data* d, UNS32 id);
UNS32 OnCOB_ID_SyncUpdate(CO_Data* d, const indextable * unsused_indextable, 
	UNS8 unsused_bSubindex);

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param id                                                                                       
**/   
void SyncAlarm(CO_Data* d, UNS32 id) //主 机, 发送 SYNC 
{
	sendSYNC(d) ;
}

/*!                                                                                                
** This is called when Index 0x1005 is updated.                                                                                                
**                                                                                                 
** @param d                                                                                        
** @param unsused_indextable                                                                       
** @param unsused_bSubindex                                                                        
**                                                                                                 
** @return                                                                                         
**/  
UNS32 OnCOB_ID_SyncUpdate(CO_Data* d, const indextable * unsused_indextable, UNS8 unsused_bSubindex)
{
	startSYNC(d);
	return 0;
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
**/ 
void startSYNC(CO_Data* d)  // 启动 同步信号 发送 由 0x40000000 控制 
{
	if(d->syncTimer != TIMER_NONE){ // 先删除 , 再设置 超时 时钟 
		stopSYNC(d);
	}
	// 注册 回调 函数 , 无发送 can message 
	// 修改 0x1005,0x1006 参数时 , 会调用 OnCOB_ID_SyncUpdate 回调函数 . 
	RegisterSetODentryCallBack(d, 0x1005, 0, &OnCOB_ID_SyncUpdate); /* sync COB ID 设置( 注册) 回调函数 , COB_ID message, 同步报文COB标识符 */
	RegisterSetODentryCallBack(d, 0x1006, 0, &OnCOB_ID_SyncUpdate); /* sync period 设置( 注册) 回调函数 , 循环同步周期us, Cycle period */

	if(*d->COB_ID_Sync & 0x40000000ul && *d->Sync_Cycle_Period) // 设置 警报 时间 
	{	// 由 于 COB_ID_Sync 为 ObjDict_obj1005, 值 为 0x80, 所 以 *d->COB_ID_Sync & 0x40000000ul == 0 不会设置 
		 /*No id needed, SyncAlarm函数 的参数 id=0 */
		 /*  SyncAlarm 主机发送 同步信号 及 同步 PDO , 时间: Sync_Cycle_Period ms */
		d->syncTimer = SetAlarm(d,0,&SyncAlarm,	US_TO_TIMEVAL(*d->Sync_Cycle_Period), US_TO_TIMEVAL(*d->Sync_Cycle_Period)); // 设置周期 提醒 
		//#warn "需在些 断 点 调试 程序是否经过该分支 "
	}
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
**/   
void stopSYNC(CO_Data* d) /* 无发送 can message */
{
    RegisterSetODentryCallBack(d, 0x1005, 0, NULL);/* 设置( 注册) 回调函数 , COB_ID message, 同步报文COB标识符 */
    RegisterSetODentryCallBack(d, 0x1006, 0, NULL);/* 设置( 注册) 回调函数 , 循环同步周期us, Cycle period */
	d->syncTimer = DelAlarm(d->syncTimer,d->canHandle); // 删除 警报 时间 
}


/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param cob_id                                                                                   
**                                                                                                 
** @return                                                                                         
**/  
UNS8 sendSYNCMessage(CO_Data* d) //发送 SYNC 信号, CANa 使用时 需 d->canHandle=1, 否则是 CANb
{
  Message m;
  
  MSG_WAR(0x3001, "sendSYNC ", 0);
  
  m.cob_id = (UNS16)UNS16_LE(*d->COB_ID_Sync); // 高位被 切断, 0x80, UNS16_LE 什么 也没 做 
  m.rtr = NOT_A_REQUEST; 
  m.len = 0;
//  m.timevalue = 0;
  return canSend(d->canHandle,&m); // 返回  0 表示无数据, d->canHandle = 0, 初始化时为 NULL, 即 CANb
}


/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param cob_id                                                                                   
**                                                                                                 
** @return                                                                                         
**/  
UNS8 sendSYNC(CO_Data* d) // 主动 发送 SYNC 
{
  UNS8 res;
  res = sendSYNCMessage(d);  // 发送 SYNC 信号, 
  proceedSYNC(d) ; //  检测 发送 同步 PDO 需发送 
  return res ;
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param m                                                                                        
**                                                                                                 
** @return                                                                                         
**/ 
UNS8 proceedSYNC(CO_Data* d) // 收到 SYNC , 则 检测是否 有 PDO 需发送 
{

  UNS8 res;
  
  MSG_WAR(0x3002, "SYNC received. Proceed. ", 0);
  
  (*d->post_sync)(d); // 发送 SYNC 消息, 此处为 空函数 

  /* only operational state allows PDO transmission */
  if(! d->CurrentCommunicationState.csPDO)  // PDO 已允许吗 
    return 0;

  res = _sendPDOevent(d, 1 /*isSyncEvent*/ );  //  同步  PDO , 条件不满足 不发送 
  
  /*Call user app callback*/
  (*d->post_TPDO)(d);  // 空函数 
  
  return res;
  
}


void _post_sync(CO_Data* d){} //post_sync
void _post_TPDO(CO_Data* d){}
