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

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 

/*!
** @file   nmtMaster.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 08:47:18 2007
**
** @brief
**
**
*/
#include "nmtMaster.h"
#include "canfestival.h"
#include "sysdep.h"

/*!
**
**
** @param d
** @param Node_ID
** @param cs
**
** @return
**/
extern  const char strA[];
extern  const char strB[];

UNS8 masterSendNMTstateChange(CO_Data* d, UNS8 Node_ID, UNS8 cs) /* 发cs 到 Node_ID 节点,0 表 广播, 切换状态, CanOpen 应用软件 */
{
  Message m;
  //const char *pstr;

  //if(d->canHandle)
  //  pstr = strA;
  //else
  //  pstr = strB;
 // ssprintf("0x3501,setID%hX \n",Node_ID);	// 显示信息 
  /* message configuration */
  m.cob_id = 0x0000; /*(NMT) << 7*/
  m.rtr = NOT_A_REQUEST; // 本地 
  m.len = 2;
  m.data[0] = cs;
  m.data[1] = Node_ID;
// d->canHandle=1;  // 对 cana 通信 
  return canSend(d->canHandle,&m); // masterSendNMTstateChange 
// d->canHandle=0; // 恢复 对 canab 通信 (pc)
}


/*!
**
**
** @param d
** @param nodeId
**
** @return
**/
//UNS8 masterSendNMTnodeguard(CO_Data* d, UNS8 nodeId) /* 不采用,  远程, 节点保护 发送, 远程 才是节点保护 */
//{
//  Message m;
//
//  /* message configuration */
//  UNS16 tmp = nodeId | (NODE_GUARD << 7); 
//  m.cob_id = UNS16_LE(tmp);
//  m.rtr = REQUEST; // 远程 请求 
//  m.len = 0;
////  m.timevalue = 0;	// 无超时 
//  MSG_WAR(0x3503, "Send_NODE_GUARD to node : ", nodeId);
//
//  return canSend(d->canHandle,&m); //远程请求, 不采用, masterSendNMTnodeguard 无超时 控制 
//}

/*!
**
**
** @param d
** @param nodeId
**
** @return
**/
//UNS8 masterRequestNodeState(CO_Data* d, UNS8 nodeId) /* 不采用, 远程, NMT 请求 节点 状态, 一般不用 */
//{
//  /* FIXME: should warn for bad toggle bit. */
//
//  /* NMTable configuration to indicate that the master is waiting
//    for a Node_Guard frame from the slave whose node_id is ID
//  */
//  d->NMTable[nodeId] = Unknown_state; /* A state that does not exist   */
//
//  if (nodeId == 0) { /* NMT broadcast 若为 广播方式(0)则 全设为 Unknown_state  */
//    UNS8 i = 0;
//    for (i = 0 ; i < NMT_MAX_NODE_ID ; i++) {
//      d->NMTable[i] = Unknown_state;
//    }
//  }
//  return masterSendNMTnodeguard(d,nodeId); // 发送 节点保护 (远程)
//}
//
