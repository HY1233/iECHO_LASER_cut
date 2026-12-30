
#ifndef _KEYCOMM_
#define _KEYCOMM_
// KoryComm.h: interface for the KoryComm class.
//
//#include "PserialPort.h"
//#include "queue.h"
//#include "SWMRG.h"
#include "include\Type_def.h"
//#include "include\CommandDataDef.h"
//////////////////////////////////////////////////////////////////////
//命令长度
#include "BOOL.h"
//------------------------------
#define MANUALMOVEVEL1 ((m_Para.ExpandPara[212]) ? (float)(m_Para.ExpandPara[212]*2):420.0f)
#define MANUALMOVEVEL	(min(MANUALMOVEVEL1,420.0F))
//----------------------------------
typedef void (*timeCallback_x)(void);
// 定义时钟 , 最小周期 10ms 
//struct struct_s_timer{
//	U8 state;
//	timeCallback_x callback;
//	U16 val;	// 时间终点
//	U16 interval; // Period 周期, 0 表示 单次 
//};
//typedef struct struct_s_timer s_timer_t;

//------- 高精度 ------------
struct struct_s_timerT1{
	U8 state;
	timeCallback_x callback;
	U32 val;	// 时间终点
	U32 interval; // Period 周期, 0 表示 单次 
};

typedef struct struct_s_timerT1 s_timer_T1;


//------------------------------------
//	volatile unsigned char 	ComOb_AnswerVal1,ComOb_AnswerVal2;
int SendStringToC(unsigned char *pStr,int len);
void StopVarTimer(I16 *varx,timeCallback_x varx_callback);  // 停止时钟


void KoryComm_ini();


void RegisterKeyRepFun( keyRPS keyrep,keyRPS handrep);
void SpecialKeyRep(ELEMENT * pKey);	// 有过虑的 键响应 
void NormalKeyRep(ELEMENT * pKey);	// 通用键响应 
void HandlerRep(ELEMENT * pKey);  // 过窗值只借用了 手柄的 x的值,y值从?
//void Clrfuntimer(void);	// 清 0 通用 定时器 
void ClrT1funtimer(void);	// 清 0 通用 定时器 
//void MtimeDispatch(void); //  通用 时间 警报 发布 funtimer , 最长 60s 定时 
//I16 MSetAlarm( timeCallback_x callback, U16 value, U16 period); //  若 timers 中 有则修改, 无则 添加, 设置 报警 回调函数, 时间, 周期 
//I16 MDelAlarm(I16 handle); // handle 句柄 ,清除 警报 提醒 
void IniKeyData(); // 初始化 键扫描 周期 
void StatusSendToPC(void); // 程序及子程序 不能有 DELAY_US 调用, 否则出错 
void MtimeDispatch(void);  // 高精度定时器分发程序 
I16 MDelAlarm(I16 handle,timeCallback_x callback); // handle 句柄 ,清除 警报 提醒
I16 T1SetAlarm( timeCallback_x callback, U32 USvalue, U32 USperiod,int bIni); //  若 timers 中 有则修改, 无则 添加, 设置 报警 回调函数, 时间, 周期 
I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1SetAlarm  若 timers 中 有则修改, 无则 添加, 设置 报警 回调函数, 时间, 周期
I16 IniSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod);
void StartAlarmTimer();




//extern  int   Head2No,End2No; //首尾位置
extern 	int   Head1No,End1No;	
	//变量
//--------------------------------------------------------
	int ConvertToP(int no);
	BOOL IsHead(int index);
	BOOL IsEnd(int index);
	//unsigned  ReadScicChar(int no);
	int FindScicChar(const unsigned char cc);  //SCIC, 手 操 器 用
	int FindScicCharNext(const unsigned char cc,int index);

	void SccDataScan(void);


	BOOL GetScicData(unsigned char *strtemp);
	BOOL VerifyError(const unsigned char *str,int length,int bCRC);
	int GetFreeLen(int id);		//接收字符串用

	//------------------------------------------
#define ADC_GATE  	5.0 // (4-1)AD/2mm=1.5度偏差以 积分调整，无快速响应
#define ADC_GATE1  	6.0 // 6AD/4ms  60AD/40ms  1.2mm/40ms 30mm/s= 3mm/100ms


#endif

//-----------The end ---------------------------
//--------------------------------------
//--------------------------------------
//--------------------------------------


