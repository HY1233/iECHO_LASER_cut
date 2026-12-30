
#ifndef __MasterConfig_
#define __MasterConfig_

void HeartBeatError(CO_Data* d, UNS8 heartbeatID);
void EnterInitialisationState(CO_Data* d);
void EnterPreOperationalState(CO_Data* d);
void EnterStoppedState(CO_Data* d);  // 只显示, 以前为 _stopped, 空函数 
void PostTPDO(CO_Data* d);  // 空函数 
void PostEmcy(CO_Data* d, UNS8 nodeID, UNS16 errCode, UNS8 errReg); // 显示出错码 
void SlaveStateChange(CO_Data* d, UNS8 nodeId, e_nodeState newNodeState);  // 原本 _post_SlaveStateChange 空函数 
void SlaveBootup(CO_Data* d, UNS8 SlaveID); // 从机启动配置 程序 
void CheckReadInfoSDO(CO_Data* d, UNS8 nodeid); // 未用
UNS8 ReadSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType); // 未用 
UNS8 BlockReadSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType); // 未用 
UNS8 WriteSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, void *data, UNS32 count);
UNS8 BlockWriteSDO(UNS8 nodeId, UNS16 index, UNS8 subIndex, UNS8 dataType, void *data, UNS32 count);
void EnterOperationalState(CO_Data* d);



#endif

//--------the end ---------
