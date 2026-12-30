/*
  This file is part of CanFestival, a library implementing CanOpen
  Stack.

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
  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307
  USA
*/
/*!
** @file   nmtSlave.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 08:50:53 2007
**
** @brief
**
**
*/
// 必须 加在包含文件 前面, 否则 无效 
//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 
//#define DEBUG_ERR_CONSOLE_ON	// 不需要, 因 没有 MSG_ERR 引用 


#include "nmtSlave.h"
#include "states.h"
#include "canfestival.h"
#include "sysdep.h"
//------------------------

/*!
** put the slave in the state wanted by the master
**
** @param d
** @param m
**/
void proceedNMTstateChange(CO_Data* d, Message *m) // 人机状态改变,  slave  机的 NMT 响应   
{
  if( d->nodeState == Pre_operational ||
      d->nodeState == Operational ||
      d->nodeState == Stopped ) {

    MSG_WAR(0x3400, "NMT received. for node :", (*m).data[1]);
	
    /* Check if this NMT-message is for this node */
    /* byte 1 = 0 : all the nodes are concerned (broadcast), data1=0 或 data1=nodid 则匹配成功 */

    if( ( (*m).data[1] == 0 ) || ( (*m).data[1] == *d->bDeviceNodeId ) ){ /*data1=0 或 data1=nodid 则匹配成功 */

      switch( (*m).data[0]){ /* command specifier (cs) */
      case NMT_Start_Node: //0x01,  启动 节点 , 只能在 Pre_operational,Stopped状态 , 才能启动
        if ( (d->nodeState == Pre_operational) || (d->nodeState == Stopped) ) // 只能在 Pre_operational,Stopped状态 , 才能启动
          setState(d,Operational);
        break;

      case NMT_Stop_Node: //0x02, 停止. 只有 Pre_operation, Operational 才能 设为 Stopped 状态
        if ( d->nodeState == Pre_operational ||
             d->nodeState == Operational )
          setState(d,Stopped);
        break;

      case NMT_Enter_PreOperational: // 0x80, Enter preOperal, 设置 设备 到 配置 状态(预操作), 只能在 Operational,Stopped 才能进入
        if ( d->nodeState == Operational ||
             d->nodeState == Stopped )
          setState(d,Pre_operational);
        break;

      case NMT_Reset_Node:  // 0x81 ,复位节点 
         if(d->NMT_Slave_Node_Reset_Callback != NULL)
            d->NMT_Slave_Node_Reset_Callback(d); // 空函数 
        setState(d,Initialisation); // 设置 为 Initialisation 状态
        break;

      case NMT_Reset_Comunication: //0x82, 复位通信, nodeID 不变, 进入 initialization 状态
         {
         UNS8 currentNodeId = getNodeId(d); // *d->bDeviceNodeId
         
            if(d->NMT_Slave_Communications_Reset_Callback != NULL)
               d->NMT_Slave_Communications_Reset_Callback(d); // 空 函数 , 无 函数 
#ifdef CO_ENABLE_LSS
            // LSS changes NodeId here in case lss_transfer.nodeID doesn't 
            // match current getNodeId()
            if(currentNodeId!=d->lss_transfer.nodeID)
               currentNodeId = d->lss_transfer.nodeID;
#endif

            // clear old NodeId to make SetNodeId reinitializing
            // SDO, EMCY and other COB Ids
            *d->bDeviceNodeId = 0xFF;  // 设 为 0xFF , 表示未设定 , 才能设置 真正 nodeID
         
            setNodeId(d, currentNodeId); // 只有 bDeviceNodeId == 0xFF 时 才能设置 nodeid
         }
         setState(d,Initialisation); // 设置 为 Initialisation 状态
         break;

      }/* end switch */

    }/* end if( ( (*m).data[1] == 0 ) || ( (*m).data[1] ==    bDeviceNodeId ) ) */
  }
}

  const char strA[]="canA";
  const char strB[]="canB";

/*!
**
**
** @param d
**
** @return
**/
UNS8 slaveSendBootUp(CO_Data* d) // 从机发送 的第一个 心跳, (发送)通报节点从初始化态进入配置态 . 从机使用  
{
  Message m;
 // const char *pstr;

//#ifdef CO_ENABLE_LSS
//  if(*d->bDeviceNodeId==0xFF)return 0;
//#endif
//  if(d->canHandle)
//	pstr = strA;
//  else
//	pstr = strB;
  ssprintf("0x3407,Boot-Up.  ");
 // 	MSG_DISP(0x3407, "canA Send a Boot-Up msg ", 0);
 // else 
  //	MSG_DISP(0x3407, "canB Send a Boot-Up msg ", 0);

  /* message configuration */
  { // BootUp 报文: 0x0E 即 NODE_GUARD. 发送后由 NODE_GUARD 响应
	  UNS16 tmp = NODE_GUARD << 7 | *d->bDeviceNodeId; //从机发送 的 第一个心跳,  NODE_GUARD = 0xE, 1110xxxxxxx 即 NMT 网络管理错误控制
	  m.cob_id = UNS16_LE(tmp);
  }
  m.rtr = NOT_A_REQUEST; // 本地 
  m.len = 1;
  m.data[0] = 0x00;
//  m.timevalue = 0;	// 无超时 
  return canSend(d->canHandle,&m); // slaveSendBootUp 无超时 
}

//-------------------------------------
//void 	canOpenStart() // 启动 CanOpen 到 预操作状态 
//{
//	setState(&ObjDict_Data,Pre_operational); // 启动 CanOpen 到 预操作状态 
//}


//------------the end ----------
