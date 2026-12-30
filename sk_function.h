
#ifndef _H_FUNCTION_SK_
#define _H_FUNCTION_SK_


extern I16 SK_LockMotor(void); //锁定电机
extern bool IsThereHead(void);	//查询是否有机头
extern void InitialSKdata(void); //sk  数据初始化
//------------------------------------------------------
extern I16	m4_ta_UpDow(F32 v0,F32 vend,I32 absx,I32 absy,I32 absz,I32 absu,f32 vel,F32 acc,BOOL bPause,int bnAcc); //4轴绝对位置移动---
extern I16 GetHomeZ(long *pzCode);
extern I16 GetHomeZ10(long *pzCode);
extern I16  SK_ZQuickReset(F32 *pPos1, F32 *pPos2,bool bPos, F32 MaxVel,F32 *plastpx );
extern bool  SK_Z10QuickReset(I32 zPjiao);

#endif

