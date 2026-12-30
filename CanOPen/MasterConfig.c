

//#define DEBUG_WAR_CONSOLE_ON // MSG_WAR 调试时 才使用 
//#define DEBUG_ERR_CONSOLE_ON  // 需要,  MSG_ERR 大量 引用 

#include <stdlib.h>

#include "canfestival.h"
#include "sysdep.h"
#include "ObjDict.h"

#include "MasterConfig.h"

/* Uncomment if your compiler does not support inline functions */
//#define NO_INLINE

//#ifdef NO_INLINE
//#define INLINE 
//#else
//#define INLINE inline
//#endif

/*Internals prototypes*/
//static int  init_step = 0;
static void ConfigureSlaveNode(CO_Data* d, UNS8 nodeId);


static void CheckSDOBeforeContinue(CO_Data* d, UNS8 nodeId)
{
	UNS32 abortCode;

	if(getWriteResultNetworkDict (d, nodeId, &abortCode) != SDO_FINISHED)
		ssprintf(" Ini 0x%2.2hX Failed,Abd:%4.4x \n", nodeId, abortCode);

	/* Finalise last SDO transfer with this node */
	closeSDOtransfer(d, nodeId, SDO_CLIENT);
	if(!d->canHandle)	// canb , master, 需配置
		ConfigureSlaveNode(d, nodeId);
}

// ****************心跳回函数 *************************************************
void HeartBeatError(CO_Data* d, UNS8 heartbeatID)
{
	ssprintf("\n HeartbeatErr 0x%hX ", heartbeatID);
}

//----- 初始状态 回调函数 -------
void EnterInitialisationState(CO_Data* d)
{

}

//---- 预操作 状态 回调函数 --------
void EnterPreOperationalState(CO_Data* d)
{
	//masterSendNMTstateChange (d, slavenodeid,NMT_Reset_Comunication );   //从控通讯复位
    if (!(*(d->iam_a_slave))) //主 机 才发 复位 所有 node, 则发送 masterSendNMTstateChange 改变状态 
    {
		ssprintf(" Ini_Motor "); // 初始化 电机 
        masterSendNMTstateChange (d, 0, NMT_Reset_Node); //NMT_Reset_Node, NMT_Reset_Comunication主机才发送,  复位应用层, NMT_Reset_Node = 0x81,   
    }
}

void EnterStoppedState(CO_Data* d)  // 只显示, 以前为 _stopped, 空函数 
{
	ssprintf("\n TestMaster_stopped ");
}

void PostTPDO(CO_Data* d)  // 空函数 
{

}

void PostEmcy(CO_Data* d, UNS8 nodeID, UNS16 errCode, UNS8 errReg) // 显示出错码 
{
	ssprintf(" %hXErr%hX ", nodeID, errCode, errReg);
}

// 显示 状态切换 
void SlaveStateChange(CO_Data* d, UNS8 nodeId, e_nodeState newNodeState)  // 原本 _post_SlaveStateChange 空函数 
{
	//ssprintf("\n %hXChgto ", nodeId);

	//if(slavenodeid == nodeId) {
       switch(newNodeState)
	   {
	   case Initialisation:
		    ssprintf("\n %hXChgtoIni ",nodeId);
		   break;
	   case Disconnected:
		    ssprintf("\n %hXChgtoDisc ",nodeId);
			break;
	   case Connecting:
		    ssprintf("\n %hXChgtoConn ",nodeId);
		    break;
	   case Stopped:
		   ssprintf("\n %hXChgtoStop ",nodeId);
		   break;
	   case Operational:
		   ssprintf("\n %hXChgtoOpera ",nodeId);
		   break;
	   case Pre_operational:
		   ssprintf("\n %hXChgtoPreop ",nodeId);
		   break;
	   case Unknown_state:
		  ssprintf("\n %hXChgtoOther ",nodeId);
		   break;
	   }
	//}
}

void SlaveBootup(CO_Data* d, UNS8 SlaveID) // 从机启动配置 程序 
{
	ssprintf(" Start%hX ", SlaveID);
	ConfigureSlaveNode(d, SlaveID);
}
/*

// 非块写 
UNS8 ReadSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType) // 未用 
{
	UNS8 err = 0;
	
	err = readNetworkDictCallback(&ObjDict_Data, nodeId, index, subIndex, dataType, CheckReadInfoSDO, 0);

	return err;
}
// 块读方式 
UNS8 BlockReadSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType) // 未用 
{
	UNS8 err = 0;
	
	err = readNetworkDictCallback(&ObjDict_Data, nodeId, index, subIndex, dataType, CheckReadInfoSDO, 1);

	return err;
}
*/
// 非块写 
UNS8 WriteSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, void *data, UNS32 count) // canb, 伺服 
{
	UNS8 res = 0;
	
	res = writeNetworkDictCallBackAI (&ObjDict_Data, /*CO_Data* d*/
		nodeId, 									/*UNS8 nodeId*/
		index, 										/*UNS16 index*/
		subIndex, 									/*UNS16 subindex*/
		count, 										/*UNS8 count*/
		dataType, 									/*UNS8 dataType*/
		data,	                 					/*void *data*/
		CheckSDOBeforeContinue,     				/*SDOCallback_t Callback*/
		0,									/* endianize */
		0); 								/* BlockMode */

    return res;
}

// 块写方式 SDO 
UNS8 BlockWriteSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, void *data, UNS32 count) // canb, 伺服 
{
	UNS8 res = 0;

	res = writeNetworkDictCallBackAI (&ObjDict_Data, /*CO_Data* d*/
		nodeId, 									/*UNS8 nodeId*/
		index, 										/*UNS16 index*/
		subIndex, 									/*UNS16 subindex*/
		count, 										/*UNS8 count*/
		dataType, 									/*UNS8 dataType*/
		data,	                 					/*void *data*/
		CheckSDOBeforeContinue,     				/*SDOCallback_t Callback*/
		0,									/* endianize */
		1); 								/* BlockMode */

    return res;
}

inline void start_node(CO_Data* d, UNS8 nodeId){
    /* Ask slave node to go in operational mode */
    masterSendNMTstateChange (d, nodeId, NMT_Start_Node);
    d->NMTable[nodeId] = Operational;
}

void EnterOperationalState(CO_Data* d)  // 显示 并启动所有 节点 
{
	//从控进入预操作状态,  并回调 EnterOperationalState 启动所有 节点 
	if (!(*(d->iam_a_slave)))	// 主机 
	{
		ssprintf("\n Host_in_operation. ");
		//start_node(d,0);  //启动所有 从 节点, 
	}
}

//void HostSetToOperaChk(CO_Data* d)	// 主机进入 操作状态判断 
//{
//	if(!(*d->iam_a_slave))	// 主机
//	{
//		if(d->NMTNodeIniStep[0x31] == 0x30 && d->NMTNodeIniStep[0x32] == 0x30 ) // x,y 启动 成功 
//		{
//			setState(d, Operational); // 回调函数 EnterOperationalState 会 启动所有 从 节点 
//		}
//	}
//}

static void ConfigureSlaveNode(CO_Data* d, UNS8 nodeId)
{
	UNS8 step,res = 0;

	if(nodeId >= NMT_MAX_NODE_ID)    // NMTNodeIniStep[NMT_MAX_NODE_ID];	// 初始化步骤 
	{ ssprintf("\n Err: nodeId>=%d ",nodeId);	return;	}				// 出错, 超范围 
	
	if(*(d->iam_a_slave))	// slave 则返回 , 不设置 
		return;

	//---- 下一步处理 ---------
	step = d->NMTNodeIniStep[nodeId];
	if(step == 26)
		ssprintf("\n %hXstp%hd ", nodeId, step);
	switch(step)
	{
		//----------配置从站心跳 ---------
		case 0:   //配置从站心跳
			//{	
			//	UNS16 slave_heart_time = 500; //500;  //MS
			//	res =  WriteSDO(nodeId, 0x1017, 0x00,uint16,&slave_heart_time,2 );
			//	//ssprintf("hT%d ms ", slave_heart_time);
			//	step++;
			//	break;
			//}	

		//------- TPDO1 通信 参数 --------------
		case 1: // 禁止 PDO1 
			{
				UNS32  cob_id  = 0x80000000 + 0x180 + nodeId;	// PDO 受 0x80000000 控制 _sendPDOevent
				res =  WriteSDO(nodeId,0x1800,0x01,uint32,&cob_id,4	); // 置 PDO COB_ID
				//ssprintf("DisPDO1 ");
				step = 2;	// 下一步 2 
				break;
			}
		case 2: // 设置 PDO1 类型 , 0--TRANS_SYNC_ACYCLIC异步
			{		// 1~240, 同步,  252--远程同步, 253--远程, 254,255---事件触发
				UNS8  trans_type = TRANS_EVENT_PROFILE; // 事件触发 255
				res =  WriteSDO(nodeId,0x1800,0x02,uint8,&trans_type,1);
				//ssprintf("type ");
				step++;
				break;
			}
		case 3: // 设置 PDO1 约束时间 Inhibit_Time, subindex = 3 
			{		
				UNS16  Inhibit_Time = 30; // 3.0ms 约束时间  unit:0.1ms
				res =  WriteSDO(nodeId,0x1800,0x03,uint16,&Inhibit_Time,2);
				//ssprintf("Inhibit%2dms ", Inhibit_Time*0.1);
				step++;
				break;
			}
		case 4: // 设置 PDO1 周期 时间 Event_Timer, subindex = 5
			{		
				UNS16  Event_Timer = 2000; // 20ms 周期 发送   unit: ms
				res =  WriteSDO(nodeId,0x1800,0x05,uint16,&Event_Timer,2);
				//ssprintf("Event%dms ", Event_Timer);
				step = 9;	//++;
				break;
			}
/*		//------------ TPDO2 通信 参数 --------------
		case 5: // 禁止 PDO2
			{
				UNS32  cob_id  = 0x80000000 + 0x280 + nodeId;	// PDO 受 0x80000000 控制 _sendPDOevent
				res =  WriteSDO(nodeId,0x1801,0x01,uint32,&cob_id,4	); // 置 PDO COB_ID
				ssprintf("\n Disable 0x%hX TPDO2,COB-ID (0x%4hX) ", nodeId, cob_id);
				step++;
				break;
			}
		case 6: // 设置 PDO2 类型 , 0--TRANS_SYNC_ACYCLIC异步
			{		// 1~240, 同步,  252--远程同步, 253--远程, 254,255---事件触发
				UNS8  trans_type = TRANS_EVENT_PROFILE; // 事件触发 255
				res =  WriteSDO(nodeId,0x1801,0x02,uint8,&trans_type,1);
				ssprintf("\n 0x%hX TPDO2,transtype(0x%2hX) ", nodeId, trans_type);
				step++;
				break;
			}
		case 7: // 设置 PDO2 约束时间 Inhibit_Time, subindex = 3
			{		
				UNS16  Inhibit_Time = 30; // 3.0ms 约束时间  unit:0.1ms
				res =  WriteSDO(nodeId,0x1801,0x03,uint16,&Inhibit_Time,2);
				ssprintf("\n 0x%hX TPDO2,Inhibit_Time(0x%2hX) ", nodeId, Inhibit_Time);
				step++;
				break;
			}
		case 8: // 设置 PDO2 周期 时间 Event_Timer, subindex = 5
			{		
				UNS16  Event_Timer = 20; // 20ms 周期 发送  unit:ms
				res =  WriteSDO(nodeId,0x1801,0x05,uint16,&Event_Timer,2);
				ssprintf("\n 0x%hX TPDO2,Event_Timer(0x%2hX) ", nodeId, Event_Timer);
				step++;
				break;
			}
*/
		//---- TPDO1 影射参数 -------------
		case 9: // 禁止映射,(才能修改) config TPDO1 Mapping count
			{
				UNS8 nSubindexCount = 0; // 将 子 索引 的值 改为 0 则 取消映射 , 只有先禁止, 才能修改 
				res =  WriteSDO(nodeId,0x1A00,0x00,uint8,&nSubindexCount,1);
				//ssprintf("DisMap ");
				step++;
				break;
			}
		case 10: // change TPDO1 Mapping para1 , 电机位置 ( 编码值)
			{	
				UNS32  nMapValue = 0x60640020; //0x200A  402 协议, 6064 索引, 电机 位置 32bit
				res =  WriteSDO(nodeId,0x1A00,0x01,uint32,&nMapValue,4);
				//ssprintf("Map1 ");
				step++;
				break;
			}	
		case 11: // 电流值  per thousand of rated current, 千分 额定 电流值  
			{
				UNS32  nMapValue = 0x60780010; //0x200B  402 协议, 6078 索引, 电机 电流 16bit
				res =  WriteSDO(nodeId,0x1A00,0x02,uint32,&nMapValue,4);
				//ssprintf("Map2 ");
				step++;
				break;
			}
		case 12: // 状态值 
			{
				UNS32  nMapValue = 0x20010010; //0x2001  402 协议, 603F 索引, 电机 报警状态, 状态 16bit
				res =  WriteSDO(nodeId,0x1A00,0x03,uint32,&nMapValue,4);
				//ssprintf("Map3 ");
				step++;
				break;
			}
		case 13: // 开启 TPDO1 映射, 即 设置 总项值 3 (位置, 电流, 状态), 这样 子项就 不能修改了 
			{
				UNS8 nSubindexCount = 3;
				res =  WriteSDO(nodeId,0x1A00,0x00,uint8,&nSubindexCount,1);
				//ssprintf("EnMap ");
				step = 18;	// ++;
				break;
			}
/*
		//---- TPDO2 影射参数 -------------
		case 14: // 禁止 TPDO2 , (改为 0 则禁止) config TPDO2 Mapping count
			{
				UNS8 nSubindexCount = 0; // 将 子 索引 的值 改为 0 则 取消映射 , 只有先禁止, 才能修改 
				res =  WriteSDO(nodeId,0x1A01,0x00,uint8,&nSubindexCount,1);
				ssprintf("\n Disable 0x%hXMap2, count=%hd ", nodeId, nSubindexCount);
				step++;
				break;
			}
		case 15: // change TPDO2 Mapping para1 , 电机 速度 
			{	
				UNS32  nMapValue = 0x606C0020; //  402 协议, 606c 索引, 电机 速度 32bits 
				res =  WriteSDO(nodeId,0x1A01,0x01,uint32,&nMapValue,4);
				ssprintf("\n 0x%hXMap2 1A01 01 =%x ", nodeId, nMapValue);
				step++;
				break;
			}	
		case 16: //  
			{
				UNS32  nMapValue = 0x20010010; //  402 协议, 603F 索引, 电机 状态字 
				res =  WriteSDO(nodeId,0x1A01,0x02,uint32,&nMapValue,4);
				ssprintf("\n 0x%hXMap2 1A01 02=%x\n", nodeId, nMapValue);
				step++;
				break;
			}
		case 17: //开启 TPDO2 映射, 即设置 总项值 2 (位置, 电流), 这样 子项就 不能修改了 
			{
				UNS8 nSubindexCount = 2;
				res =  WriteSDO(nodeId,0x1A01,0x00,uint8,&nSubindexCount,1);
				ssprintf("\n Enable 0x%hXMap2 1A01 00=%d ", nodeId, nSubindexCount);
				step++;
				break;
			}
		//---- TPDO2 不启动 --------------
		//
*/

		//--- 启动 TPDO1 ------------------
		case 18:
			{
				UNS32  cob_id  = 0x180 + nodeId; // 启动 TPDO1 
				res =  WriteSDO(nodeId,0x1800,0x01,uint32,&cob_id,4 );
				//ssprintf("EnPDO1 ");
				step++; // = 26; // 转 本机 状态设置 
				break;
			}
		//----------配置从站心跳 ---------
		case 19:   //配置从站心跳
			{	
				UNS16 slave_heart_time = 500; //500;  //MS
				res =  WriteSDO(nodeId, 0x1017, 0x00,uint16,&slave_heart_time,2 );
				//ssprintf("hT%d ms ", slave_heart_time);
				step = 26; // = 26;  转 本机 状态设置
				break;
			}	

		//--------------------------------------
		//case 25:   //配置从控监视主站心跳, 消费者 心跳 用  
		//	{	
		//		UNS32 master_heart_time = 600; //500;  //MS
		//
		//		master_heart_time = ((masternodeid << 16) | master_heart_time);
		//
		//		res =  WriteSDO(
		//			nodeId, 
		//			0x1016, 
		//			0x01, 	
		//			uint32, 
		//			&master_heart_time,
		//			4 				   
		//			);
		//		printf("配置从站监视主站(%2x)心跳 %d ms\n", (master_heart_time>>16), (master_heart_time&0xFFFF));
		//		break;
		//	}		

		case 26: //设置 本机 进入 操作状态 ，完成时 会调回调函数 EnterOperationalState 启动所有 节点  
			{
				d->NMTNodeIniStep[nodeId] = 0x30;	// 完成 
				step = 0x30 ;
				if(d->nodeState != Operational)	// 主机 非操作状态 则 进入 操作状态 
				  setState(d, Operational);	// 主机进入 操作状态
				// 从机进入 操作状态 
				//ssprintf("Operation "); // 进入 操作状态 
				start_node(d,nodeId); // 设置从机  进入 操作状态 
				break;
			}

		default: break;
	}
	
	d->NMTNodeIniStep[nodeId] = step; // 保存, 为下次设置  用 

	if(res)	// 设置出错 , 只返回 FE 与 FF , 0 等 3 值 
	{	
		if(res > 0x50)
			d->NMTNodeIniStep[nodeId] = res;	// 出错 
		else
			d->NMTNodeIniStep[nodeId] = 0x50;	// 出错 则退出设置 
	}
}

//---------- the end -----------------
//---------- the end -----------------
//---------- the end -----------------
//---------- the end -----------------

