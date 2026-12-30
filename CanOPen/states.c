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
** @file   states.c
** @author Edouard TISSERANT and Francis DUPIN
** @date   Tue Jun  5 09:32:32 2007
**
** @brief
**
**
*/

#include "data.h"
#include "sysdep.h"

/** Prototypes for internals functions */
/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param newCommunicationState                                                                    
**/     
void switchCommunicationState(CO_Data* d, s_state_communication *newCommunicationState);
	
/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
**                                                                                                 
** @return                                                                                         
**/    
e_nodeState getState(CO_Data* d)
{
  return d->nodeState;
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param m                                                                                        
**/  
void canDispatch(CO_Data* d, Message *m)  /* Can 分 发  过程 数据*/
{
	UNS16 cob_id = UNS16_LE(m->cob_id); // 大小端 变换 
	 switch(cob_id >> 7)
	{
		case SYNC:	//0x01,  bit7=1,nod=0, 0x80 同步报文, can be a SYNC or a EMCY message */
			if(cob_id == 0x080)	/* 同步 或紧急 报文 专有 通道 */
			{
				if(d->CurrentCommunicationState.csSYNC)
					proceedSYNC(d); // // 检测 发送 PDO,  收到 SYNC , 检测  发送 同步 PDO   
			} else 		//0x8x, bit7=1, nod=1~127 节点紧急 事件   EMCY 
				if(d->CurrentCommunicationState.csEmergency) // 节点紧急 事件 
					proceedEMCY(d,m); // 回调函数 空,  修改状态, 调用 紧急 处理 函数 
			break;
		/* case TIME_STAMP: //0x02 时间戳 , 不用 */
		case PDO1tx: //0x03
		case PDO1rx: //0x04
		case PDO2tx: //0x05
		case PDO2rx: //0x06
		case PDO3tx: //0x07
		case PDO3rx: //0x08
		case PDO4tx: //0x09
		case PDO4rx: //0x0A
			if (d->CurrentCommunicationState.csPDO)
				proceedPDO(d,m); //   收到 PDO  ,  将 数据 填充到 CanOpen 中,远程 PDO 暂时不支持 
			break;
		case SDOtx: //0x0B SDO 一对一应答 , 专有 通道
		case SDOrx: //0x0C
			if (d->CurrentCommunicationState.csSDO)
				proceedSDO(d,m); // SDO  数据 , 填充到 CanOpen 中
			break;
		case NODE_GUARD: // 心跳   0x0E 节点 启动,  守护 , .  0x700
			if (d->CurrentCommunicationState.csLifeGuard) // 接收, 删除 超时, 执行 超时 回调函数,  不支持 远 程 
				proceedNODE_GUARD(d,m);  //处理 接收 心跳, 受 csLifeGuard 影响 , ( 主机 为远程, 不支持,) 只 刷新 连接标志 
			break;
		case NMT: // 专有通道  0x00,  nMt, cana 不需要从 的 NMT 响应 
			if (*(d->iam_a_slave)) // 必须 从机 才行 
			{
				proceedNMTstateChange(d,m); // 从机 修改状态, slave 接收  NMT 响应 
			}
            break;
#ifdef CO_ENABLE_LSS
		case LSS: // 自动 节点 分, 专有 通道 , 
			if (!d->CurrentCommunicationState.csLSS)break;
			if ((*(d->iam_a_slave)) && cob_id==MLSS_ADRESS)
			{
				proceedLSS_Slave(d,m);
			}
			else if(!(*(d->iam_a_slave)) && cob_id==SLSS_ADRESS)
			{
				proceedLSS_Master(d,m);
			}
			break;
#endif
	}
}

/* d, newCommunicationState 是 函数 参数 名, 不能改   CommType 宏 csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
#define StartOrStop(CommType, FuncStart, FuncStop) \
	if(newCommunicationState->CommType && d->CurrentCommunicationState.CommType == 0){\
		MSG_WAR(0x9999,#FuncStart, 9999);\
		d->CurrentCommunicationState.CommType = 1;\
		FuncStart;\
	}else if(!newCommunicationState->CommType && d->CurrentCommunicationState.CommType == 1){\
		MSG_WAR(0x9999,#FuncStop, 9999);\
		d->CurrentCommunicationState.CommType = 0;\
		FuncStop;\
	}
#define None

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param newCommunicationState                                                                    
**/  
void switchCommunicationState(CO_Data* d, s_state_communication *newCommunicationState) /* PDOIni, csBoot_Up 会传送 Can message */
{	/* csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
#ifdef CO_ENABLE_LSS
	/* startLSS 空函数, stopLSS 空函数 */
	StartOrStop(csLSS,	startLSS(d),	stopLSS(d)) /* 初始 startLss 无 can message 发送,若 csLSS==1, startLSS, 否则 stopLSS,并 d->CurrentCommunicationState.csLSS=0*/
#endif
	StartOrStop(csSDO,	None,		resetSDO(d)) /* 复位 SDO, 无 can message 发送 */
	StartOrStop(csSYNC,	startSYNC(d),		stopSYNC(d)) /* 发送 同步信号 , 若 csSYNC==1, startSYNC, 否则 stopSYNC,并 d->CurrentCommunicationState.csSYNC=0*/
	StartOrStop(csLifeGuard,	lifeGuardInit(d),	lifeGuardStop(d)) /* 超时 回调, 配置 发送 心跳  */
	StartOrStop(csEmergency,	emergencyInit(d),	emergencyStop(d)) /*  setODentry-1003 回调, 启动 报警 记录,  */
	StartOrStop(csPDO,	PDOInit(d),	PDOStop(d)) /* csPDO 0->1: PDOInit 传送 PDO, 1-->0: PDOStop 无传送, */ 
	StartOrStop(csBoot_Up,	None,	slaveSendBootUp(d))/*// csBoot_Up 由 1 变 0 则发送 第一个 心跳 slaveSendBootUp  */
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param newState                                                                                 
**                                                                                                 
** @return                                                                                         
**/  
UNS8 setState(CO_Data* d, e_nodeState newState)  //csPDO,csSDO,csBoot_UP,csSYNC 在 switchCommunicationState设置 
{
	if(newState != d->nodeState){
		switch( newState ){
			case Initialisation: // 初始化状态 , 有csBoot_Up can message 发送 
			{	/* csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
				s_state_communication newCommunicationState = {1, 0, 0, 0, 0, 0, 0}; // 只 启动 csBoot_Up
				d->nodeState = Initialisation;
				switchCommunicationState(d, &newCommunicationState); // 根据 newCommunicationState 开启  关闭 子功能 
				/* call user app init callback now. */
				/* d->initialisation MUST NOT CALL SetState */
				(*d->initialisation)(d);	// 空函数, 绝对不调用 SetState	, 现为空函数		
			}

			/* Automatic transition - No break statement ! */
			/* Transition from Initialisation to Pre_operational */
			/* is automatic as defined in DS301. */
			/* App don't have to call SetState(d, Pre_operational) */
								
			case Pre_operational: // (配置状态) 预启动 状态 , 无 can message 发送 
			{
				/* csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
				s_state_communication newCommunicationState = {0, 1, 1, 1, 1, 0, 1}; // 关 csBoot_Up,csPDO
				d->nodeState = Pre_operational;
				switchCommunicationState(d, &newCommunicationState); // csBoot_Up 由 1 变 0 则发送 第一个 心跳 
                (*d->preOperational)(d); // 若是 主机 则 发送 复位 应用层指令 
			}
			break;
								
			case Operational: // 操作状态 , 有 PDO can message 发送 
			if(d->nodeState == Initialisation) 
				return 0xFF; // 初始 不能 设为 操作状态 
			{
				// 进入 操作状态 , 完成操作时 会回调 EnterOperationalState  启动所有 从节点 
				/* csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
				s_state_communication newCommunicationState = {0, 1, 1, 1, 1, 1, 0}; // 关 csBoot_Up,cs_LSS
				d->nodeState = Operational;
				newState = Operational;
				switchCommunicationState(d, &newCommunicationState);
				(*d->operational)(d); // 使用所有 从机 进入 操作状态 
			}
			break;
						
			case Stopped: //停止状态, 无 can message 发送 
			if(d->nodeState == Initialisation) return 0xFF;
			{	/* csBoot_Up,csSDO,csEmergency,csSYNC,csLifeGuard,csPDO,csLSS. */
				s_state_communication newCommunicationState = {0, 0, 0, 0, 1, 0, 1}; // 开 csLifeGuard,csLSS
				d->nodeState = Stopped;
				newState = Stopped;
				switchCommunicationState(d, &newCommunicationState);
				(*d->stopped)(d); // 空函数
			}
			break;
			default:
				return 0xFF;

		}/* end switch case */
	
	}
	/* d->nodeState contains the final state */
	/* may not be the requested state */
    return d->nodeState;  
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
**                                                                                                 
** @return                                                                                         
**/ 
UNS8 getNodeId(CO_Data* d) // 取 本设备 ID
{
  return *d->bDeviceNodeId;
}

/*!                                                                                                
**                                                                                                 
**                                                                                                 
** @param d                                                                                        
** @param nodeId                                                                                   
**/   
void setNodeId(CO_Data* d, UNS8 nodeId) // 无 LSS , 不会设置 nodeID,  设置 本机 ID 
{
  UNS16 offset = d->firstIndex->SDO_SVR; // SDO_SVR(15), 偏移 量 
  
#ifdef CO_ENABLE_LSS  // 若 允许 LSS, --- 未允许 , 
  d->lss_transfer.nodeID=nodeId;
  if(nodeId==0xFF){ /* 0xFF ID */
  	*d->bDeviceNodeId = nodeId; // 设置 nodeID 
  	return;
  }
  else
#endif
  if(!(nodeId>0 && nodeId<=127)){ /* ID 不合要求 */
	  MSG_WAR(0x2D01, "Invalid NodeID",nodeId);
	  return;
  }

  // SDO ID 设置,先验证是 本机 , 的 SRV 与 CLT 的 ID 设置: 先验证是 本机 设置 或 bDeviceNodeId==0xFF 无条件 设置 
  if(offset){ /* 字典的 ID==bDeviceNodeId 为本机 ID 设置, 或 bDeviceNodeId=0xFF, 无条件 设 ID   */
    /* Adjust COB-ID Client->Server (rx) only id already set to default value or id not valid (id==0xFF)*/
    if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == 0x600 + *d->bDeviceNodeId)||(*d->bDeviceNodeId==0xFF)){
      /* cob_id_client = 0x600 + nodeId; */
      *(UNS32*)d->objdict[offset].pSubindex[1].pObject = 0x600 + nodeId;
    }
    /* Adjust COB-ID Server -> Client (tx) only id already set to default value or id not valid (id==0xFF)*/
    if((*(UNS32*)d->objdict[offset].pSubindex[2].pObject == 0x580 + *d->bDeviceNodeId)||(*d->bDeviceNodeId==0xFF)){
      /* cob_id_server = 0x580 + nodeId; */
      *(UNS32*)d->objdict[offset].pSubindex[2].pObject = 0x580 + nodeId;
    }
  }

  /* 
   	Initialize the server(s) SDO parameters
  	Remember that only one SDO server is allowed, defined at index 0x1200	
 		
  	Initialize the client(s) SDO parameters 	
  	Nothing to initialize (no default values required by the DS 401)	
  	Initialize the receive PDO communication parameters. Only for 0x1400 to 0x1403 
  */
  // RPDO ID 设置,先验证是 本机 
  {
    UNS8 i = 0;
    UNS16 offset = d->firstIndex->PDO_RCV;
    UNS16 lastIndex = d->lastIndex->PDO_RCV;
    UNS32 cobID[] = {0x200, 0x300, 0x400, 0x500};
    if( offset ){ // PDO SVR 初始化 ,200,300,400,500 
	     while( (offset <= lastIndex) && (i < 4)) {
	      if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == cobID[i] + *d->bDeviceNodeId)||(*d->bDeviceNodeId==0xFF)) // nodid == 0xFF 则需重设 
		      *(UNS32*)d->objdict[offset].pSubindex[1].pObject = cobID[i] + nodeId; // 设置 nod_id
	      i ++;
	      offset ++;
	    }
	}
  }
  // TPDO ID 设置 ,先验证是 本机
  /* ** Initialize the transmit PDO communication parameters. Only for 0x1800 to 0x1803 */
  {
    UNS8 i = 0;
    UNS16 offset = d->firstIndex->PDO_TRS;
    UNS16 lastIndex = d->lastIndex->PDO_TRS;
    UNS32 cobID[] = {0x180, 0x280, 0x380, 0x480};
    i = 0;
    if( offset ) while ((offset <= lastIndex) && (i < 4)) {
      if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == cobID[i] + *d->bDeviceNodeId)||(*d->bDeviceNodeId==0xFF))
	      *(UNS32*)d->objdict[offset].pSubindex[1].pObject = cobID[i] + nodeId;
      i ++;
      offset ++;
    }
  }

  /* Update EMCY COB-ID if already set to default*/
  if((*d->error_cobid == *d->bDeviceNodeId + 0x80)||(*d->bDeviceNodeId==0xFF))
    *d->error_cobid = nodeId + 0x80;

  /* bDeviceNodeId is defined in the object dictionary. */
  *d->bDeviceNodeId = nodeId; // 最后设定 nodeId 
}

void _initialisation(CO_Data* d){} /* 即 initialisation, 空函数   */
void _preOperational(CO_Data* d){ /* 即 preOperational, 预启动函数 */
    if (!(*(d->iam_a_slave))) //主 机 才发 复位 所有 node, 则发送 masterSendNMTstateChange 改变状态 
    {
		
        masterSendNMTstateChange (d, 0, NMT_Reset_Node); // 主机才发送,  复位应用层, NMT_Reset_Node = 0x81,
        
          
    }
}
void _operational(CO_Data* d){} /* operational 函数, 被 EnterOperationalState 取代 */
void _stopped(CO_Data* d){} /* stopped 函数 */
