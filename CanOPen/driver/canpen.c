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
/******************************************************************************
Project description:
Test projekt for a DS 401 slave, running on Atmel's STK500 with AT90CAN128
Short description:
  PORTA:	Inputs (Keys, low active)
  PORTB:	Outputs (LEDs, low active)
  PORTC:	Node ID (1 BCD switch, low active)

******************************************************************************/

#include "canfestival.h"
#include "can_f28335f1.h"
#include "..\ObjDict.h"

#include "..\CanaObjDict.h"

/************************** Hardware Makros **********************************/

// Read the inputs
unsigned char get_inputs=0;
// Write the outputs
//unsigned char set_outputs=0;
//unsigned char tyy;

unsigned char timer_interrupt = 0;		// Set if timer interrupt eclapsed
unsigned char inputs;

// CAN
unsigned char CanbnodeID,CananodeID;  // 全局 
//unsigned char digital_input[1] = {0};
//unsigned char digital_output[1] = {0};


/*
// DS 401 Digital IO handling according DS 401 V2.1 "Device Profile for Generic I/O Modules"
unsigned char digital_input_handler(CO_Data* d, unsigned char *newInput, unsigned char size)
{
  unsigned char loops, i, input, transmission = 0;

  loops = (sizeof(Read_Inputs_8_Bit) <= size) ? sizeof(Read_Inputs_8_Bit) : size; // 取小值 

  for (i=0; i < loops; i++)
  {
    input = *newInput;
    if (Read_Inputs_8_Bit[i] != input)
      {
	        transmission = 1;  // 新值 ,alloc 设 需 传送标志 
      }
      // update object dict
      Read_Inputs_8_Bit[i] = input; // 保存新值 , CanOpen 将会发送 Read_Inputs_8_Bit 的值 
		  newInput++;			// 地址加 1 
		if (transmission)
       {
         // force emission of PDO by artificially changing last emitted, 人为改变 最后发布 
         d->PDO_status[0].last_message.cob_id = 0; // 设数据改变, 为发送准备.  cob_id==0 表示发布 
        sendPDOevent(d);  //发送 事件 或 周期  PDO (非同步 PDO)
       }
	 }

  return 1;
}

unsigned char digital_output_handler(CO_Data* d, unsigned char *newOutput, unsigned char size) // Write_Outputs_8_Bit[i] 写到 newOutput中
{
  unsigned char loops, i, error, type;
  uint32_t varsize = 1;

  loops = (sizeof(Write_Outputs_8_Bit) <= size) ? sizeof(Write_Outputs_8_Bit) : size;

  for (i=0; i < loops; i++)
  { 
  	//  0x1001 error register,取值 到 error 中 , varsize 为字节数, type为 类型, 若返回 OD_SUCCESSFUL 则成功 
    getODentry(d, 0x1001, 0x0, &error, &varsize, &type, RO); //  取 取出错 值 到 error 中, varsize=1, 
   
    *newOutput = Write_Outputs_8_Bit[i]; // 更新 newOutput;
    newOutput++;
  }
  return 1;
}

unsigned char analog_input_handler(CO_Data* d, unsigned int *newInput, unsigned char size)
{
  return 0;
}

unsigned char analog_output_handler(CO_Data* d, unsigned int *newOutput, unsigned char size)
{
  return 0;
}
*/

void canopeninit(uint32_t bitrate,unsigned char canAnodeid,unsigned char canBnodeid) // 对 delta 电机, 只对 canb 初始化，  初始化 CanOpen 
{
	#define CANA    1
	#define CANB	0                          
  canInit(CANA,&CanaObjDict_Data,bitrate);   // messBuf 首尾指针相等, 指向起始地址,data 回调函数  设置
  canInit(CANB,&ObjDict_Data,bitrate);   // // messBuf 首尾指针相等, 指向起始地址,data 回调函数  设置
	#undef	CANA
	#undef  CANB
  initTimer(1);                      // CANA 启动 bAlarmChkStart+1 而矣.  Start timer for the CANopen stack
  initTimer(0);                      // CANB 启动 bAlarmChkStart+1 而矣.  Start timer for the CANopen stack
  CananodeID = canAnodeid;			// 到全局变量 CananodeID 中 , Read node ID first, 
  setNodeId (&CanaObjDict_Data, CananodeID); // CANa
  CanbnodeID = canBnodeid;				// 到全局变量 CanbnodeID 中, Read node ID first, 
  setNodeId (&ObjDict_Data, CanbnodeID); // CANb
  //--- 设置 同步信号 3ms, 只设 host, slave 不需要设置, canb 是主站 ---
  *ObjDict_Data.Sync_Cycle_Period = 0x03;	//设置 syn 周期 
  *ObjDict_Data.COB_ID_Sync = (*ObjDict_Data.COB_ID_Sync & 0x40000000uL); // 启动 syn 

  // 注: 主机没有 状态 的限止 
  setState(&CanaObjDict_Data, Initialisation);	// CANa  设为初始状态, 并 通报节点从初始化态进入配置态, 枚举量 Initialisation, Init the state ,
  setState(&ObjDict_Data, Initialisation);	// CANb  设为初始状态, 并 通报节点从初始化态进入配置态, 枚举量 Initialisation, Init the state ,
 
}

/*
void Getinandout(void)		                        // forever loop
{

	 tyy=getNodeId(&ObjDict_Data); // 取本机 ID , tyy 无用 
	 digital_input[0] = get_inputs; // 取输入值
	 digital_input_handler(&ObjDict_Data, digital_input, sizeof(digital_input));  // CanOpen 输出 
	 digital_output_handler(&ObjDict_Data, digital_output, sizeof(digital_output)); // Write_Outputs_8_Bit[i] 写到 digital_output 中 
	 set_outputs=digital_output[0]; // 状态 灯  输出值 

}
*/     
	  // Check if CAN address has been changed, 未用 
//void Setslaveidandbitrate(uint32_t bitrate,unsigned char Setnodeid) // 未用,  设置 从机 id 与 波特 率 
//     {
//        
//		    nodeID = Setnodeid;    // 到全局变量 nodeID 中,   // Save the new CAN adress
//        setState(&ObjDict_Data, Stopped);         // 先停止, Stop the node, to change the node ID
//		    canInit(&ObjDict_Data,bitrate);             // Initialize the CANopen bus
//        setNodeId(&ObjDict_Data, nodeID);         // Now the CAN adress is changed
//        setState(&ObjDict_Data, Pre_operational); // 设为 预操作, Set to Pre_operational, master must boot it again
//      }	  

//---------不需要----------------------------
//void 	canOpenStart() // 启动 CanOpen 到 预操作状态 
//{
//	setState(&ObjDict_Data,Pre_operational); // 启动 CanOpen 到 预操作状态 
//}
//------------ the end -----------------
//------------ the end -----------------
//------------ the end -----------------
