
/******************************************************************************
Module:  KoryComm.c
Notices: 2012.01.05 wyj 修改
******************************************************************************/

#include "KoryComm.h"
#include "include\extern_virtual_main.h"
#include "include\panel.h"
#include "BOOL.h"
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "XintForspi.h"
#include "ShowMessage.h"
#include "include\KeyValue.h"
#include <stdlib.h>
#include "filecom.h"
#include "kory_COMMAND.h"
#include "CutIOdef.h"

//-------------------------------
#include "timer.h"
#include <ucos_ii.h>
#include <bsp.h>


//------------------------
//#pragma CODE_SECTION(crc_byte_File,"RamFuncs");
#pragma CODE_SECTION(getElapsedTime,"RamFuncs");
#pragma CODE_SECTION(setTimer1,"RamFuncs");
#pragma CODE_SECTION(MtimeDispatch,"RamFuncs");

//--------------------------------------------
int GLKShiNengCheck(void);  // Only use in GLK 
void StatusSendToPC(void); // 20ms/次  程序及子程序 不能有 DELAY_US 调用, 否则出错

extern int ColdAirGun(int bOn); // ?/ 关 冷 气 枪 , 1---开, 0---关
//extern int ClrPNWithCutting();
//---------------------------------------------------------------------------
I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒
extern void SetSaveParaFlag();

extern F32 STARTVEL;
extern TiDuVar_vel TiDu_Vt ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;

//-----------------------------------------
//#define MAX_FUN_TIMER 16
#define T1MAX_FUN_TIMER 16
//s_timer_t funtimer[MAX_FUN_TIMER];	// 系统定时 ,unit:10ms 功能函数 定时 时钟,  最小周期 10ms
s_timer_T1 T1funtimer[T1MAX_FUN_TIMER];	// 高精度定时, unit:0.1ms, T1 功能函数 定时 时钟,  最小周期 10ms

int NeedManualHigh = 0;	// 需毛刷 抬落 , 1---落下, 2---抬起 
int bManEnterSweep = 0;	// 进入手动 换刀 标志
//int bStarRealPause = 0;	// 启用 bLastFileFinished 实时发送
int bManualSocketUp = 0;	// 手动 抬落 刀槽 

//---------------------
extern int bCalBase_Aki;
extern int FunCode;
//extern int CardModel;
extern int bOverMoveEn;	// 超 切割 范围 移动 允许 标志  
extern  long Absu2;
extern int bChkWaitCmd;
extern int MillType;
extern int bResetAkiZero;

//-------------------
extern int 	Fun_Pause;
extern int MillBlade;
extern U16 nvac_set;	//Shouliao_vel_H,Shouliao_vel_L,Zhuankong1_vel_set,Zhuankong2_vel_set,Zhuankong3_vel_set;
extern U16 DSPnvac_set; // dsp 设 定 值 
extern int 	bPvactoolow;
//extern int bKiSensorBreak;
extern  _ManualSocketIndex ManualSocketIndex[8]; // 手动时 刀笔序号
extern int bAlarmQuick;
extern int	CurrentSocket_bak,CurrentPenSubIndex_bak;	//当前刀具备份 ,数字化仪使用 use in digital 
extern 	int		BarrierType;
extern int nPlotStatus,nNextPlotStatus;	// 喷墨设置停止的IO 口 
extern int bResetPowerUp;
extern int bSpecialParaWrite,bSpecialPCwrite,bResetPowerUp; // 特 殊 参 数 写 标 志
extern int bManualHighAdjust;	// 手动对刀 标志 
//extern int bLianDong;
extern volatile I16 HeadGroupValue;	//　当前机头
//extern U16  BKM_HeadNum;	
extern int LastErrorCode ;
extern int bGlobalHeadReset; // LastErrorCode 全局机头复位标志 


//----------------------------
extern INT8U SetSem_Flg(U32 flagbit);	// 设置 Set_Flg 标志位

extern BOOL LineMoveTo3(BOOL bUVW,F32 Dx,F32 Dy,F32 Dz,bool bSacc,bool bEnPause,TiDuVar_vel *pTiDu);
extern void SetFileReceiveFlag(int bEnable);
extern void ShowStack(void); // 显示 TSK 堆栈、性能 值 
extern int SetDspStatus(int newstatus);  
extern int SetAlarmStatus(int errCode,int ,int);
extern int SetDspFunCode(int newfuncode);
//extern void DustOpenClose(int bOpen); // 开关 吸 尘器, 喷油


//--------------------------------
extern void  OSTimeDly (U32 ticks) ;
extern I16 SimultaneUpDown(I32 absH1,I32 absH2,F32 vel1,F32 acc1);	// 2 高度同时 移动, 绝对 座标
extern int PhotoElecttricChk(void);	// 光电检测
extern void PhotoElecttricChk_Clr(void);	// 清除 光电检测
extern void OnOffVibration_A(int BladeNum,BOOL on,int *err,int bwait); // bwait 需确认, PC 控制 铣刀用
extern int FetchCurrentBladeID( void);	// 取当前 刀 片号
extern int ManSweepBladeToPC(int funno,int BladeID,int newBladeID); //通知 PC 手动换刀, 做相应提示 , funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀, 手动 换刀 最多 等 3s
extern int socketUpDown(int bUp,int bWait); // 刀槽 抬起 / 落下 , 用 on 为抬起 
//extern int WaitMillingStop(int millindex,int waitMs,int *err,int WaitOff); // 返回: 0--成功, 3-- 取消, b3--超时, 其它无意义. 自动换刀 才用, 手动 换刀 不使用 , 等铣刀 关闭
extern void DbZoneRepSet(int no);	// 设置交汇区 应答确认 函数, 只设置 2bits
extern void SetParaFresh();	// 设置 参数刷新标志, PC 同步参数用

//--------------------------
extern 	bool 	bTransMaterial;
extern 	BOOL	bLastFileFinished;
extern  int		XYAlarm;		//x,y电机报警,或极限报警 
extern int  	AlarmStatus;	//报警记录 
extern unsigned int MachineRdy;	//机器准备好标志 
extern volatile struct DSPIOstatus_var DspIOBlock;
extern int  bOrignMove,bOffsetOrignMove;
extern int  bXiQitrue,bUPBlade3,XiQiTime; //吸气变量 

extern int	bAutoCutCnt;
extern int 	bAutoCut;
extern int	pDisplaycontents ;	//显示内容堆栈
extern char Displaycontents[DISPLAYSTACKLEN][DISPLAYCONTENTSLEN];

extern int 	bNeedAutoHigh;  //自动对刀 
extern int	Glk_ki_Timer;
//extern UINT	Glk_ki_ZeroValue,lastGlk_Ki;
//extern int bEnable_ki; //  刀 智 能 
extern int bShowKiad;  // 显 示 刀 智 能 AD 值 
extern int bInMainprog; // 进入主循环标志 
extern unsigned char ScicRxBuf[30]; //scic用  256bytes
extern int bNeedManualWash ;	// 设置 手动 清洗 


//-----------------------------------------------------
extern int LockDrill(int bOn);	// 1---锁紧钻头 , 0--松开 钻头
extern int ZFMFunction(int bOn);	// 再覆膜 压下 
extern int AutoCutScan(void);  //自动切割扫描 
extern void SetFinish(int bFinish);
extern int GetByteStr(char *str,U16 value); //取8bytes 字符 symbol
void SendCommandToPannel(int cmd,char *str,int len);
//extern void printftopc(int errorcode);	//	
//extern void printftopc_onlypc(int errorcode);	//	
extern 	void IniMachineHeadModel(void);
//extern void GLK_OnOffVibration(int downgrade,bool bOn);
extern int 	ManualGLK_MoDao(void );	//  磨 刀 
extern void printf2C(I16 value,int format);
extern void printfB_Dec(I16 value);
extern void printfB(I16 value);
extern int GetInt16Str(char *str,I16 value,int format);
extern int FanCuiOn(bool bOn); //1---反吹off,0---开
extern void GetMachineHeadPara(void);  // 取机头参数 
extern unsigned int GetHeadData(int headno1,int headno2,int headno3,int headno4);
extern F32 Getufactor(void);
extern 	bool	SelHeadProc(int x);	// 选中机头x
extern bool BKM_LianDong(int bOn); // 设 BKM 联动信号
extern void SetHeadSocketHighByExpand(int );
extern int GetHeadSocketHigh(int headno,int Socketno,int *phigh);
extern int BKM_SecondRotateOffsetTurn(float);	//Only use for BKM, BKM 第 2机头偏移 
extern int FZ1ParaSet(void);	//设置 FZ1 参数, 多 裁 周 边 功 能 ?定 , 员?(不能在 TSK_yield_TSK 中调用)

//------------------add by wuyj----------------------
//extern int PushCutterValueTo(BCutterParaInfo *pSource,unsigned int *pBlock);
extern unsigned int SpecialPara2EEPROM(SPECIALPARA *p);
extern I16 AlarmCheck(void);
extern void ShowMessage(unsigned char *str);
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);
extern void SaveAllPara(BOOL bToEEprom,BCutterParaInfo *pOrgVal);

extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern int ManualResetHead(void);
extern int ChangeSocketA(int SocketNo);
extern I16 AllPenUp();
extern int CutRangeOverChk_Offset(I32 X,I32 Y,int bAll);
//extern void GetPenOffset(int SPx,F32 * X, F32 *Y);
extern F32 FtoINT(F32 x);
extern bool IsThereCutData(void);
extern void RepeatCutFile_Ini(void);  //repeatcutable 重新切割已有数据
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,char * data);
extern void printf(const char * str);//向监视口显示信息,1次最多200字符
extern void GetMaxXY(F32 * X,F32 * Y);
extern void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub,F32 *dx,F32 *dy); //pps
extern I16 GetAlarm(void);  		//----------报警检测---
extern void WriteDspIO(void);
//extern BOOL LineMove_Line3_DealBarrier(I32 dx,I32 dy,F32 dz,F32 v0,F32 Vt,bool bSacc,bool bEnPause,float acc,bool bEnCancel);
extern char * GetRealTimeInfomationStr(int opera,int *len,int bPl); //取实时座标及状态信息 
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,char * data);
extern BOOL RedlightOnOff(int bOn);
extern BOOL XiQiOnOff(int bOn); //----冲 孔 吸 气 开 关--

//------------------add by wuyj----------------------
int QuickKeyRep(ELEMENT *pKey);
int DspKeyRep(void);
void IDLEKeyRep(ELEMENT *pKey); //
void KeyRep_all( ELEMENT * pKey);  // 功能键响应,  被 KeyResponse 调用
void KeyRep(ELEMENT * pKey);  // 被 Keyresponse 调用 
void Keyresponse(void);
//void key_crc_byte(unsigned char datax0);
int EnterSweepBlade(int oldbladeid,int newbladeid,int funo);	// funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀 进入 换刀状态
//int FinishSweepBlade(int bladeid);	// 结束换刀状态

//--------------------- 多  AD 值 ---------
extern int ctrbit[];
//extern U16 Glk_ki,Glk_ki_bak;		// 刀 智 能 AD	初--0x00
extern U16 Glk_nvac ;		//  真 空 度 AD 初--0x00
extern U16 Glk_states ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态 
extern U16 Glk_limits ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态 
extern U16 Glk_pvac ;  //   正 压 值
extern U16	Glk_manbiteKey;	//过 窗 键 值 
extern U16	Glk_preKey;		// 预 留 键 值

extern U16 	Glk_nvac_bak ;		// 负 压 值, 真 空 度 AD 初--0x00
extern U16 	Glk_states_bak ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态 
extern U16 	Glk_limits_bak ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态 
extern U16 	Glk_pvac_bak ;  //   正 压 值  
extern U16	Glk_manbiteKey_bak;	//过 窗 键 值 
extern U16	Glk_preKey_bak;		// 预 留 键 值


//------------------------add by wuyj--------------------
//extern int bKeyScanEnable;	//
//extern int  bXmode; //xmode 模式
extern int  ScibReceivePtr;
extern char ScibRxBuf[30];  //命令
//extern char ShowInfop;		//b口交互命令显示 LCD的缓存
extern int  bShowInfo;		//b口交互命令显示标志
extern int  bCls;			//清屏
extern ELEMENT	LastKeyValue_show; //上次键值,显示测试用
//extern unsigned int ParaSendBuffer[200];	//0x1000
extern SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数
//extern int bAlarmFlag;
extern volatile int dspstatus;   //dsp status
extern int DintCnt;	//interrupt count
extern F32 HandlerX_vel,HandlerY_vel,HandlerAcc; //手动使用
extern F32 HandlerH_vel;	//高度
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern int bManual;
extern int bNeedSavePara,bToEEprom;
extern int bManuanPad;
extern int 	  bResetOffset;
//extern int repeatcutable;  //可重新切割标志
//extern int  ManualPadTimer;	//手操器断线计时器
extern bool bManualPad;		//有手操器标志 
extern int	CurrentSocket_bak;	//当前刀具备份 ,数字化仪使用 use in digital 
//----------------------------------------------------
extern struct CPUTIMER_VARS CpuTimer1;
//extern void   OnKeyPress(long *pstrKey);
extern void WritePortSCIA(char *data,int lenx);
extern void WritePortSCIB(char *data,int lenx);
extern void WritePortSCIC(char *data,int lenx);
extern	int SaveFixToE2PROM();
extern void  ResetXmode(void);	//xmode 复位
//extern void InitializePARAPoint(void);
//extern bool KoryModemReceive_2(void);
//extern void KoryModeIni_inINT(void);	//added by wuyj 2012.04.12

extern void LCDStrDisplay(char* str,int LineNo,BOOL bShadow);
//extern char* IntConvertToStr(int crcx);
extern void ShowKeyToSCIB(ELEMENT* pKey,bool bSCIC);
//extern void ShowKeyToSCIC(ELEMENT* pKey,bool bSCIC);
//extern int ReadFlush_scic(void);
extern int GetPlotPauseIO(int nDefault); // 取喷墨io停止值 
//-----------------local function-------------------------
void crc_byte_fifo(unsigned int);  //单字节求CRC
char* IntConvertToStr(int crcx);
//bool StartGlk_ki(void); //  取 刀 智 能 零 点,  若 返 回 非 成 功 则 需 报 警 

//------移动指针------------add by wuyj------------------------------
#define IsEnd1	 (End1No==Head1No)
#define SetHead1(no)  do {if(no == ZEROPosition) Head1No = 0; else  Head1No=no;}while(0)
#define HStreamBreakTime  52	// 270ms, 手 柄 最 长 断 流 时 间
#define COMMANDLEN     50		// 交 互 命 令 长 50 字 符 

//---------------add by wuyj---------------------------------
//int GetKeyValue(void (*keyrep)(ELEMENT *pKey),ELEMENT *pKey); // 取键值
//int   iHandleInterTime;   //手柄断流时  
//Uint32 count;
//unsigned int key_crc;
Keyrecqueue KeyQueue;  //c,b键值缓存,最多1个
Keyrecqueue KeyQueue_A;	//A  键值缓存,最多1个
//unsigned char temp_buf[SCICRXBUFSIZE+10]; //命令扫描,SendStringToC 发送, 合256bytes
volatile unsigned int crc_fifo;  //crc余试寄存器
//int CutterModel=STOPCTR,CutterModel_bak=STOPCTR;	//切割机模式
int PanelSerialNo=0;
int bPannelIni=0;	//读 手柄 版本号 
int lastAutoSingle=0; 
int nManbite =0;	// 过 窗 
int ManualPenNo,PenSubIndex=0; // 手 动 专 用  
//-----------------------------
I32 Headhx[5];
//I32 Headdh[5];	// 高度差 
//int bMutexParaEnter = 0;// 交汇 参数
 


//---------added by wuyj-----------------
//int  bEnAuto;
int  bShowKey=0;		//显示键值
int  bLCDShowKey=0;
int  bFPGAShow;
//int  bEncoderShow;
int  bSpecialParaWrite = 0;
int  bModeSet=0,bModeRead=0,bManualNamed=0 ;
int  bReadFirstErrCode=0,bReadErrCode=0 ;
//ELEMENT lastKeyValue;   //当前键值,已处理
volatile int TSK_cnt=1;	//added by wuyj 2012.04.30
//int	bShowCoor, bPrintCoor;
int bDspread=0;	//读步长因子
int  bPreView=0;
int bManualResetHead;
//int bManualNamed;
int Sensorvalue=0;
int bThereSensor;	// 影 响 方 向 与 显 示 , 刀 智 能 传 感 器 
int bFindThick =0;	// 找材料厚度 

//-----added 2012.6.20---------------
int  bStartKey=0, StartMachineKey=0;
int  bOrign=0,bOffsetOrign=0;
//int  HandlerTimer; //手柄断线
//------added 2012.9.22----------------
//int bDspPress;
#define DSPKEYRELEASE 	0
#define DSPKEYPRESS		1

//---------added 2012.10.19-------------
int bDigital;	//数字化仪状态	//影响手柄键值转换
int bDigitalExit;
//int bSendCoordinateToScia;
int bDigitaldisp ; //显示等取点标志 
int ManualPenNo;
int bPenDown,bChangeSocket;
int bEnterKey=0;
//****************************************************************************
//            CRC余式表  内存初始化程序 放在 .cinit 中 常数在 .econst 中 
//*****************************************************************************
//unsigned int crc_ta[16]={
//	0x0000,0x1021,0x2042,0x3063,0x4084,0x50a5,0x60c6,0x70e7,
//	0x8108,0x9129,0xa14a,0xb16b,0xc18c,0xd1ad,0xe1ce,0xf1ef,
//	};


//----------------------------------------

//int Format(char * dest,I32 source)
//{
//   char temp[10];
//   int  i,j;
//
//   for(i=10; i>0;i--)
//   {
//      temp[i-1]=(char)(source%10)+0x30;
//	  source=source/10;
//	  if(source==0) {i--;break;}
//   }
//
//   for(j=0;i<10;i++,j++)
//     dest[j]=temp[i];
//
//   return j;
//}
//
//气泵:       	IO_OUT19   0---开气泵  1----关气泵
void PumpControl_A(BOOL on,int bSyn)  //xo19  , 开关气泵与 运动队列 时间一致 
{
	if(bSyn) // 需同步 
	{
		WaitQueueEmpty(3000000); // 等运动队列 空 3s
		DELAY_US(100000); // 100ms
	}
	DspIOBlock.X019 = !on;	//气泵(关闭)
	WriteDspIO();
	bPumpOn=on;
}
int PumpControl(int on)	//(BOOL on)  //xo19  , 开关气泵与 运动队列 时间 可能不 一致 
{
	//int on = (long)pOn;
	PumpControl_A(on,0);	// 非方件中的 开关气泵 
	return SUCCEED;
}
void FilePumpControl(BOOL on)  //xo19  , 开关气泵与 运动队列 时间一致 
{
	if(DspIOBlock.X019 != !on)  // 气泵实际状态与 命令不一致, 需执行命令 
	{
		if(on)	
			printf("F_on pump!");
		else
			printf("F_off pump!");
		PumpControl_A(on,1);	// 文件中的 开关气泵 , 与 运动队列一致 
	}
}

//---- 无返回抬刀 ---- 警报标志在全局 LastErrorCode 中 
int NoRetAllPenUp() //抬电机,  关振动刀\吸气,抬 刀, 
{
	int nRet  = AllPenUp();//抬电机,  关振动刀\吸气,抬 刀, 抬所有 IO 刀,
	if(nRet > 1 )	// 报警
	{
		LastErrorCode = nRet; // 等程序到主程序后再报警 
		bGlobalHeadReset = 1; // LastErrorCode
	}
	return nRet;  // 返回 成功 
}

//--------------------------------------------
int DspCount=0,DspKeyLevel=0;
//int DspKeyStatus=0;	
int dspkey=0;		//dsp 键, 暂停/继续 键 

int TransIOCount=0,TransIOLevel=0;
int Transkey=0;	// 可重定义键 送料键 
int XIN6Key=0;	// 可重定义键
//----------------------------------------------------------
//开中断前使用
//----------------------------------------------------------
extern void Data_QUE_new(receivebufferqueue * queue);
void KoryComm_ini()				//	m_hRead1(m_hz[0]),m_hRead2(m_hz[1])
{
	int i;

	//-----------------------------
	for(i=0;i<DISPLAYCONTENTSLEN;i++)
		Displaycontents[0][i] = 0;
	//------------------------------
//	if(bLowAutoCut) bAutoCut = 1;	//低电平切割
//	else			
	bAutoCut = 0;	//高电平切割 
	//-----dsp 暂停键---------
	DspKeyLevel = XIN5;
	//-----dsp 送料键---------
	TransIOLevel = XIN7;

//------------------------
	key_QUE_CLS(&KeyQueue); 
	key_QUE_CLS(&KeyQueue_A);
	Data_QUE_new(&SciaRx_interrupt); // 文件接收区 清 0 
	//KoryModeIni_inINT();	//---added by wuyj

	//------------------------------------
	LastKeyValue_show.keyvalue = 0; //无键
	LastKeyValue_show.handlex = 0;
	LastKeyValue_show.handley = 0;
	// 

									
}

//----------------------------------------------------------
I16 KeyAlarmTimer = -1;	// 键超时 报警器  
timeCallback_x  KeyAlarmTimer_callback;
extern void iniManualvel(void);  // 手柄速度初始化 
void HandlerTimeOver(void)  // 无 手操器 与 手柄值 需分开 , 
{
	ELEMENT e;
	//------ 断线 键响应 ---------
	e.bType = HANDLESTOP;	// 停手柄 
	e.keyvalue = 0x0FF; // 键 弹起 
	e.handlex = 0x80;
	e.handley = 0x80;	
	key_QUE_put(&KeyQueue,e);	// 插入键值 
	//------ 断线直接 响应 ---------
	iniManualvel(); // 清手 动 移动 
	//------------------------
	StopVarTimer(&KeyAlarmTimer,KeyAlarmTimer_callback);
}

void StopVarTimer(I16 *varx,timeCallback_x varx_callback)  // 停止时钟
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	*varx = MDelAlarm(*varx,varx_callback);
	EnableInterrupt;
}

I16 ManOpertorTimer = -1;
timeCallback_x ManOpertorTimer_callback;
ELEMENT lastScicKey;
ELEMENT lastSciaKey;
void ManOpertorTimeOver()	// 手操器无响应 
{
	bManualPad = 0;			//无手操器 
	bPannelIni = 0; 		//手操器 未 初始 化 
	lastScicKey.keyvalue = 0xFF;	// 无键 
	lastScicKey.handlex = 0x80;
	lastScicKey.handley = 0x80;
	StopVarTimer(&ManOpertorTimer,ManOpertorTimer_callback);
}

I16 PCKeyTimer = -1;
timeCallback_x PCKeyTimer_callback;
void PCKeyTimeOver() // PC 键 100ms 超时 
{
	lastSciaKey.keyvalue = 0xFF;	// 无键 
	lastSciaKey.handlex = 0x80;
	lastSciaKey.handley = 0x80;
	//-----------------------------
	StopVarTimer(&PCKeyTimer,PCKeyTimer_callback);
}

void InsertKeyvalue(ELEMENT e,int Port)   // 还未处理 相同 键值 与相同 手柄键值  
{
	CPU_SR_ALLOC();

	//------- 封锁操器	------------
	if(!bManuanPad && Port == SERIAL_C ) return;	//封锁操器	

	//-----显示键值-----交互测试用----
	if(bShowKey) //to pc
	{
		ShowKeyToSCIB(&e,Port);	//SCIB
	}
	//-------- 移动 手柄 断线 检测, 超时检测 -------------
	if(    (e.handlex != 0x80)
		|| (e.handley != 0x80)) // 有手 柄值 则 断线计时清 0 , 超时时会 打开 bManuanPad
	{
		DisableInterrupt;
		KeyAlarmTimer = MDelAlarm(KeyAlarmTimer,KeyAlarmTimer_callback);
		KeyAlarmTimer = MSetAlarm(HandlerTimeOver,120,0,&KeyAlarmTimer_callback);	// 手 柄 断 线 检 测 手柄 超时报警  HandlerTimer = 10;	//0.10s	// 手 柄 断 线 检 测
		//KeyAlarmTimer_callback = HandlerTimeOver;
		EnableInterrupt;
	}
	//	
	if(Port == SERIAL_C )  // SERIAL_C,  C 为连续发, 需判断 重复 键 , 加入 HandlerX_vel，HandlerY_vel可以重启 手动移动
	{
		if( (  e.keyvalue != lastScicKey.keyvalue)
			|| (e.handlex != lastScicKey.handlex  /*|| HandlerX_vel == 0.0 */)
			|| (e.handley != lastScicKey.handley  /*|| HandlerY_vel == 0.0 */) )
			key_QUE_put(&KeyQueue,e);	 //手操器   
		lastScicKey = e;	// 保存上次值 
	}
	else		//A 单次, 无需 判断重复 , SERIAL_A		, 加入 HandlerX_vel，HandlerY_vel可以重启 手动移动
	{
		if( (  e.keyvalue != lastSciaKey.keyvalue)
			|| (e.handlex != lastSciaKey.handlex /*|| HandlerX_vel == 0.0*/  )
			|| (e.handley != lastSciaKey.handley /*|| HandlerY_vel == 0.0*/ ))
		{	// 设超时 
			DisableInterrupt;
			PCKeyTimer = MDelAlarm(PCKeyTimer,PCKeyTimer_callback);
			PCKeyTimer = MSetAlarm(PCKeyTimeOver,100,0,&PCKeyTimer_callback);	// PC键 超时报警  HandlerTimer = 10;	//0.10s	// 手 柄 断 线 检 测
			EnableInterrupt;

			key_QUE_put(&KeyQueue_A,e);	 //A口键值
			lastSciaKey = e;	// 保存上次值 
		}
	}
}

//dsp键扫描
int KeyXIN5Scan(void)  //pausekey  暂停键 
{
	int key = 0;
	
	//----------暂停键-----------
	if(DspKeyLevel)  //1  松开
	{
		if(XIN5 == 0) //按下
		{
			if(++DspCount >= 3)
			{
				DspKeyLevel = 0;	
				DspCount = 0;
//				DspKeyStatus = DSPKEYPRESS;
				key = 1; //有键值
			}
		}
		else DspCount = 0;
	}
	else  //0  按下
	{
		if(XIN5 == 1) //松开 
		{
			if(++DspCount >= 3)
			{
				DspKeyLevel = 1;	
				DspCount = 0;
//				DspKeyStatus = DSPKEYRELEASE;  //松开
			}
		}
		else DspCount = 0;
	}
	return key;	
}

//手动送料键扫描 XIN7
int KeyXIN7Scan(void)  // 手动送料键扫描 XIN7
{
	int key = 0;
	//----------暂停键-----------
	if(TransIOLevel)  //1  松开
	{
		if(XIN7 == 0) //按下
		{
			if(++TransIOCount >= 3)
			{
				TransIOLevel = 0;	
				TransIOCount = 0;
//				TransIOStatus = DSPKEYPRESS;
				key = 1; //有键值
			}
		}
		else TransIOCount = 0;
	}
	else  //0  按下
	{
		if(XIN7 == 1) //松开 
		{
			if(++TransIOCount >= 3)
			{
				TransIOLevel = 1;	
				TransIOCount = 0;
//				TransIOStatus = DSPKEYRELEASE;  //松开
			}
		}
		else TransIOCount = 0;
	}
	return key;	
}

//新旧手柄值转换
int handlerConvert(int value)  //新旧手柄值转换
{
	int handlex;
	handlex = value;
	switch(value)
	{
		case 0xE2:
			handlex = 0xE0; //NEW
			break;
		case 0xBE:
			handlex = 0xC0;
			break;
		case 0x99:
			handlex = 0xA0;
			break;
		case 0x75:
			handlex = 0x80;
			break;
		case 0x4F:
			handlex = 0x60;
			break;
		case 0x2B:
			handlex = 0x40;
			break;
		case 0x1D:
			handlex = 0x20;
			break;
	}
	return handlex;
}

// 6 无效 
//将数字仪键转为手柄值 -----
BOOL DigitalKeyConvert(ELEMENT * pc) //将数字仪键转为手柄值 -----
{
	BOOL nRet;
	nRet = TRUE;
	switch(pc->keyvalue)
	{
		//----数字化仪----专用键值-----
		case 	PCKEY0: //					
		case DIGITALSTART:			//	KEYSTART 		//KEY0
			pc->keyvalue = DIGITALKEY0;
			break;
		case	PCKEY1: //				0xBB	//无		
			pc->keyvalue = DIGITALKEY1;
			break;
		//case	PCKEY2: //				0xB7	//TOOL4		
		case DIGITALENTER:		//	KEYENTER		//KEY2
			pc->keyvalue = DIGITALKEY2;
			break;
		case	PCKEY3: 		//	0xE8	抬落当前刀具 	
		case DIGITALPEN	:		//	KEYPEN			//KEY3 
		case DIGITALTOOL1:		//	TOOL1			//KEY3 
		case DIGITALTOOL2:		//	TOOL2			//KEY3 
		case DIGITALTOOL3:		//	TOOL3			//KEY3 
		case DIGITALTOOL4:		//	TOOL4			//KEY3 
			pc->keyvalue = DIGITALKEY3;
			break;
		case	PCKEY4: //				0xE7	//换床		
			pc->keyvalue = DIGITALKEY4;
			break;
		//case	PCKEY5: //				0xBE	//PEN		
		case DIGITALOFFSETORG:	//	KEYOFFSETORG	//KEY5	
			pc->keyvalue = DIGITALKEY5;
			break;
		//case	PCKEY6: //				0xBE	//PEN		
		case DIGITALORIGIN:	//	KEYORIGIN	//KEY6	
			pc->keyvalue = DIGITALKEY6;
			break;
		//case	PCKEY7: //				0xDB	//相对原点
		case DIGITALREDPOINT:	//	KEYREDPOINT		//KEY7 
			pc->keyvalue = DIGITALKEY7;
			break;
		//case	PCKEY8: 	//8 换刀 		
		case DIGITALCHANGENIFE:	//	KEYCHANGENIFE 	//KEY8 
			pc->keyvalue = DIGITALKEY8;
			break;
		//---无用键------------------------
		case KEYCANCEL:
		case KEYPAUSE:
			pc->keyvalue = DIGITALKEY6; //无用键 
			break;
		default:		//不处理 
			nRet = FALSE;
			break;
	}
	return nRet;
}



//--远   -----------
int  KeyXIN6Scan(void)  //XIN6  自定义 使用, 0--电平单次, 1---电平实时, 2---冲 
{
	int thisAutoSingle;
	int bAutoSigne = 0;
	thisAutoSingle = AutoCutScan();  // 检测经参数定义后的 电平值. 参数可实现 电平反转.  自定义 使用 

	//-------- 键扫描 ------------
	if(thisAutoSingle != lastAutoSingle)  // 电平 ?
	{
		if(thisAutoSingle)	bAutoSigne = 1; // 0-->1  变化 则 设置  bAutoSigne. ( 有键)
		lastAutoSingle = thisAutoSingle ; // 移到 上次值 中 
	}
	return bAutoSigne;		// 其它机型采用 边沿  键扫描方式, (脉冲)
		
}

//键扫描或命令查 ,需由主程序调用,不能由中断程序调用
//若强制   bKeyScanEnable = 1;
int Undata[14];	//  返回 0x36 设定的值 
int Undata1[20];	// 未用数据 返回 0x38 设定的值 
int bThereFz1 = 0;	// 有 铺助板 
//int DSPUndata[8];	// dsp 的未用数据 
extern U16 Ki_timer; // 刀智能计计时 

void DspKeyScan(void)  //DspKeyRep
{
	//------------XIN6 键值扫描 -----------------------------	
	if(1== KeyXIN6Scan())	
		XIN6Key = 1;	// 出口: XIN6Key 可重定义 
	//-----------dsp 键扫描通用程序 10ms/次 -------------------------------
	if(1==KeyXIN5Scan())  // Pause key scan
		dspkey = 1;	//出口: dspkey, XIN5 键扫描, 有键则存
	if(1==KeyXIN7Scan())	// 手动 送料键扫描, 有键则返回 1
		Transkey = 1;	//出口: Transkey, XIN7, 可重定义。  手动 送料送料 

	if(XIN6Key || dspkey || Transkey)	// dsp 键响应 
		SetSem_Flg(0x1000);	//Sem_Flg 0x1000  设置 DSPIO 有键标志  

}

// KeyScan 出口: Undata1[20],Undata[13], 
// 7 个 GLK 键值.Glk_ki,Glk_nvac,Glk_states,Glk_limits,Glk_pvac,Glk_manbiteKey,Glk_preKey,2 个 bThereFz1 , bThereSensor ;	// 有 传 感 器 
// C 口 KeyQueue 键值队列 	, C 版 本号  PanelSerialNo , 断线检测 
int bManualPannel = 0;	// 手操器通信 			
void SccDataScan(void)	// 手操器模式的   C 口数据 扫描 , 键值 与参数
{	//安全访问---控制面板
	//提取命令并保存
	CPU_SR_ALLOC();
	unsigned char  ScicMainRxBuf[SCICRXMAINBUFSIZE+10]; //命令扫描, 120 byte
	BOOL bGot;
	ELEMENT e;
	unsigned char *str = ScicMainRxBuf;


	//--- 232 处理-----手操器通用键扫描----------------------------------
	//scic 键值
	do{	   
		bGot = GetScicData(ScicMainRxBuf); // SCIC, 手 操 器 用, 参数:id=1---scic, 命 令 串 放 在 ScicMainRxBuf 中;

		if(bGot==1) // SCIC  有值 
		{
			switch(str[2])  //根据命令跳转
			{
			case ISSETVALUE1:	//0x27, 得到由0x38 设 定 的 20 个参数 
			{
				int i = 3;
				int j = 0;
				//-------20 个预留值  从9开始 --------------------
				bThereFz1 = 1;
				for(j=0;j<20;j++)  // 出口: Undata1 20 个 
				{
					Undata1[j] = str[i++]&0x00ff;
				}
			}
				break;
			case ISSETVALUE:	//0x26,  ?由0x36 设 定 的 13 个参数    
			{
				int i = 3;
				int j = 0;
				//-------负 压 接 收 16bits  接收 , // 出口: Undata 13 个  -------------
				bThereFz1 = 1;
				nvac_set 			= 	str[i++]&0x00ff;
				nvac_set 			<<= 8;
				nvac_set 			|= (str[i++]&0x00ff);
				Undata[j++] = nvac_set;  // 比较用 
				//----- 送 料 速 度 -------- 比较用 -----
				Undata[j++] = str[i++]&0x00ff; //Shouliao_vel_H  送 料 速 度 H
				Undata[j++] = str[i++]&0x00ff; //Shouliao_vel_L  送 料 速 度 L
				Undata[j++] = str[i++]&0x00ff; //Zhuankong1_vel_set 钻 孔 1 速 度
				Undata[j++] = str[i++]&0x00ff; //Zhuankong2_vel_set  钻 孔 2 速 度
				Undata[j++] = str[i++]&0x00ff; //Zhuankong3_vel_set	钻 孔 3 速 度
				//-------8 个预留值  从10开始 --------------------
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
				Undata[j++] = str[i++]&0x00ff;
			}
				break;
			case  ANSWER:	//应答
				break;
			case SENSORVALUE:	//0x25  传 感 器 值 , 多 裁 使 用 
				bThereFz1 = 1;
				bThereSensor = 1;	// 有 传 感 器 
				DisableInterrupt;
				//Ki_timer = 10;		// 设刀智能响应( Ki_z_function )
				Glk_ki_Timer = 60; //30;	// 刀 智 能 通 信 故 障 动 作 时 间  150 ms , 纠 错 300ms
				//Glk_ki 		=  str[6]&0x00ff;
				EnableInterrupt;
				if(bShowKiad)	// 显示 Ki Ad , 
				{ // 出口: 7 个 GLK 键值.Glk_ki,Glk_nvac,Glk_states,Glk_limits,Glk_pvac,Glk_manbiteKey,Glk_preKey
					if(	/*Glk_ki != Glk_ki_bak || */
						Glk_nvac != Glk_nvac_bak || 
						Glk_states != Glk_states_bak ||
						Glk_limits != Glk_limits_bak ||
						Glk_manbiteKey != Glk_manbiteKey_bak ||
						Glk_preKey != Glk_preKey_bak ||
						Glk_pvac != Glk_pvac_bak )
					{
						/*Glk_ki_bak 			= Glk_ki;*/
						Glk_nvac_bak 		= Glk_nvac 	; 	
						Glk_states_bak 		= Glk_states;
						Glk_limits_bak 		= Glk_limits;
						Glk_pvac_bak 		= Glk_pvac  ;
						Glk_manbiteKey_bak	= Glk_manbiteKey;	//过 窗 键 值 
						Glk_preKey_bak		= Glk_preKey;		// 预 留 键 值 ( 现 为 急 停 位 置)
						
						//printf(" \n Dec: ki=");
						//printfB_Dec(Glk_ki);
						printf("nvac=");
						printfB_Dec((4 * Glk_nvac)); // units: cm watter
						printf(" pvac=");
						printfB_Dec(( 4* Glk_pvac)); // units: cm watter
						printf(";state=0x");
						printfB(Glk_states);
						printf(" limit=0x");
						printfB(Glk_limits);
						printf(" Manbite=0x");
						printfB(Glk_manbiteKey);
						printf(" preKey=0x");
						printfB(Glk_preKey);

					}
				}			
				Glk_nvac 	=  str[7]&0x00ff;  //units:400pa
				Glk_states 	=  str[8]&0x00ff;
				Glk_limits 	=  str[9]&0x00ff;
				Glk_pvac    =  str[10]&0x00ff; // 正 压 值  
				Glk_manbiteKey =  str[11]&0x0FF; 	// 过 窗 键  , 相 当 手 柄 值 , 0x80 表   
				Glk_preKey	=  str[12]&0x0FF;	//预 留 键 值 
			case KEYVALUE: //键值存入
				e.bType = KEYVALUE;
				e.keyvalue= str[3]&0x00ff;	//保存键值
				e.handlex = str[4]&0x00ff;
				e.handley = str[5]&0x00ff;
				// 插 入 键 值 
				if(bDigital)	DigitalKeyConvert(&e); //将数字仪键值转为手柄值 -----
				// 新 旧 手 柄 值 转 换 
				if(e.keyvalue != 0x35) // 手柄值 + 键值 , 0x35---版本值 
				{
					//ssprintf(" Ci_KEY:%d",opera); // Fz_ KEY, 太多 
					e.handlex = handlerConvert(e.handlex);
					e.handley = handlerConvert(e.handley);
					InsertKeyvalue(e,SERIAL_C); // 相同键不会插入   出口: KeyQueue(C 口),  bShowKey 显示 键值 
				}
				else // 0x35---版本值 , 查询版本号 , 保存 手操器 版 本号 ,出口: PanelSerialNo
				{
					PanelSerialNo = e.handlex;
					PanelSerialNo <<= 8;
					PanelSerialNo |= e.handley;
					DisableInterrupt;
					bPannelIni = 1;
					EnableInterrupt;
				}
				//-------- 手柄超时检测 , 可以采用 超时回调函数 (未修改) -----------
				DisableInterrupt;
				ManOpertorTimer = MDelAlarm(ManOpertorTimer,ManOpertorTimer_callback);   // 超时设置
				ManOpertorTimer = MSetAlarm(ManOpertorTimeOver,100,0,&ManOpertorTimer_callback);	// 手柄 超时报警  HandlerTimer = 10;	//0.10s	// 手 柄 断 线 检 测
				//ManOpertorTimer_callback = ManOpertorTimeOver;
				bManualPad = 1;			// 有 手 操 器  
				EnableInterrupt;				
				break;
			default:
				break; 
			}	
		}
	}while(bGot);

}

//-----------------------------------
//int GLKShiNengTimer = -1;
int GLKShiNengKeyStatus = SUCCEED;
void GLKShiNengKeyScan(void)
{
	GLKShiNengKeyStatus = GLKShiNengCheck(); // StartMachineKey
}

//------LCD , coor to SCIC 100ms/- -显示座标-------
//int bCHKSameCoor = 0;	// 检测 相同座标 
//void LCDShowCoorOffset(void)
//{
//	LCDShowOffset(); //同座标不再刷新显示
//}

keyRPS keyrps_fun = 0;	// 键响应值 
keyRPS Handrps_fun= 0;	// 手柄响应 
void RegisterKeyRepFun( keyRPS keyrep,keyRPS handrep)
{
	CPU_SR_ALLOC();
	CPU_CRITICAL_ENTER();
	keyrps_fun = keyrep;
	Handrps_fun = handrep;
	CPU_CRITICAL_EXIT();
}

//入口: lastKeyValue, KeyQueue_A, KeyQueue(_C),  出口: 回调 keyrep, 返回 键值 pKey
void KeyResponse(void) // 键响应 
{
	//ELEMENT e;	// 键值
	//GetKeyValue(KeyRep_all,&e); // A+C 口 键 响应 , 由应用 程序 RegisterKeyRepFun 设置 响应函数

    ELEMENT e1,e2,*pKey;
	bool bkeyA,bkeyB;
	CPU_SR_ALLOC();


	bkeyA = bkeyB = 0;
	pKey = &e1;
	//---------A  ----单蜗 --手柄先清0--------------
    if(!IsKeyQueueEmpty(&KeyQueue_A))	//A 口
	{
		DisableInterrupt;
		e1=key_QUE_get(&KeyQueue_A);		//bGot=0则队列已满
		EnableInterrupt;
		bkeyA = 1;
		e1.bType = KEYVALUE;
	}
	//------------c,b 口 ----重复响应---------
    if(!IsKeyQueueEmpty(&KeyQueue))	//c,b口
	{
		DisableInterrupt;
		e2=key_QUE_get(&KeyQueue);		//bGot=0则队列已满
		EnableInterrupt;
		bkeyB = 1;
		if(e2.bType == SENSORVALUE)  //多裁传感器值 + 键值
		{
			Sensorvalue = e2.handlex;	//传感器值
			e2.bType = KEYVALUE;
			e2.handlex = 0x80;
			e2.handley = 0x80;
		}
	}
	//---------键 手柄 合并,手操器优先-----------
	if(bkeyA)
		*pKey = e1 ;
	else if(bkeyB) // C 口
		*pKey = e2 ;
	else
		return ; // 无键
	//-------- 两 键 合并 -----------
	if(bkeyB && bkeyA)	//C 口有 值 e2, A 口也可能有
	{
		//键值 合并
		pKey->keyvalue = 0xFF;
		if(e2.keyvalue != 0x0FF)
			pKey->keyvalue = e2.keyvalue;	//C 口 键值 优先 , 不认 C 口的 弹起键值
		else if(e1.keyvalue != 0x0FF)
			pKey->keyvalue = e1.keyvalue;

	 	//C + A 口 手柄 合并 , C 口优先
		// handlex
		pKey->handlex = 0x80;
		if(e2.handlex != 0x80)	//C e2 有
		{
			pKey->handlex  = e2.handlex; //C e2 有
		}else{
			if( e1.handlex != 0x80)	// A e1 有
			{
				pKey->handlex  = e1.handlex;//A e1 有
			}
		}
		// handley
		pKey->handley = 0x80;
		if(e2.handley != 0x80)	//C e2 有
		{
			pKey->handley  = e2.handley; //C e2 有
		}
		else{
			if(e1.handley != 0x80)	// A e1 有
			{
				pKey->handley  = e1.handley;//A e1 有
			}
		}
	}

	//----到此 , 肯定有键值----- 键  显示  -----------
	if(pKey->keyvalue == KEYPAUSE)		//只显示, 不响应,  暂停键 , 只显示, 调试用
	{
		if(bkeyA)	printf("\n PC_");	// 来自 PC 机
		else		printf("\n FZ_");	// 来自 FZ1 板
		printf("PAUSE ");
	}
	//----------- 响应 ------------
	//if(keyrep)	keyrep(pKey);	// NormalKeyRep  键响应
	KeyRep_all(pKey);	// 功能 键响应
	if((pKey->handlex != 0x80 || pKey->handley != 0x80) || HandlerX_vel != 0.0 || HandlerY_vel != 0.0 || dspstatus == DSPMANBITE){  //   HandlerRep 手柄 响应
		if(Handrps_fun )	Handrps_fun(pKey);	// HandlerRep 手柄 响应
	}


}

//void Clrfuntimer(void)	// 清 0 通用 定时器 
//{
//	memset(funtimer,0,sizeof(s_timer_t)*MAX_FUN_TIMER );	// 定时清 0 
//	//memset(T1funtimer,0,sizeof(s_timer_t)*MAX_FUN_TIMER );	// 定时清 0 
//}
void ClrT1funtimer(void)	//T1 清 0 通用 定时器 
{
	//memset(funtimer,0,sizeof(s_timer_t)*MAX_FUN_TIMER );	// 定时清 0 
	memset(T1funtimer,0,sizeof(s_timer_T1)*T1MAX_FUN_TIMER );	// 定时清 0 
}

void IniKeyData() // 初始化 键扫描 周期 
{
	
	SetFileReceiveFlag(0);	// 禁止 文件 接收 存内存 , 因为内存 还未检测
	// 出口: XIN6Key,dspkey,Transkey
	IniSetAlarm(DspKeyScan,5,20);	// dsp 键扫描 , 周期 20ms

	// LCD 显示 100ms /次
	//IniSetAlarm(LCDShowOffset,20,100);	// 100ms/次
	// 向 PC 发送 信息 100ms/次
	IniSetAlarm(StatusSendToPC,15,20);	//  周期 性 向  PC 送座标, 20ms/次 
	// 5s/次 显示 TSK 调度信息 
	IniSetAlarm(ShowStack,15,60000);	//1min, 5s
	// GLK 使 能 键扫描 
	IniSetAlarm(GLKShiNengKeyScan,5,100);	// 100ms/ 次 
	// 启动 报警 计时 
	StartAlarmTimer();

}



////////////////////////////////////////////////////////////////////////
//字符串处理
//0,1,2; 0--奘? 1--有数且正 ; 2--有数但不正确
////////////////////////////////////////////////////////////////////////
//#define SERIAL_C 1
BOOL GetScicData( unsigned char *strtemp) //  SCIC, 手 操 器 用
{
	CPU_SR_ALLOC();
	unsigned char cc; 
	int i,startno=0;
	int endno=0;
	int commandlen;
	int no=0;
	int back=0,index=0;
	
	DisableInterrupt;
	if(Head1No == End1No)
		Head1No = End1No = 0;
	//if(Head2No == End2No)
	//	Head2No = End2No = 0;
	EnableInterrupt;

//---------------找数据头---------------------------
	do { //找数据头
		startno=FindScicChar(0x68); // SCIC, 手 操 器 用   orgstr.Find(0x68,startno);  //找数据头
		if(startno < 0)   break;	//数据头
		index = startno;
		back=0;

        //the last char is convert char
		while(1)	//(cc=='\\')	// 删除反斜 '\'
		{		 
			 if(IsHead(index))  break;    // 在首  	, 后面无字符 	    
			 back++;
		     index=ConvertToP(startno-back); // 转为队列序号 
	 		 cc=ScicRxBuf[index];
			 if(cc !='\\') { back--; break;}
			
		}
		if(back%2==0)       break;	// 找 到 则 转 口 
		
		 //重设指针,再找
		startno++;  // startno 一 定 不 是 队 列 尾 , 由 FindScicChar 函 数 决 定 的
		startno = ConvertToP(startno);
    	DisableInterrupt;
		SetHead1(startno); //处理宋猌EROPositon情况 
		EnableInterrupt;
	}while(TRUE);

	//
	if(startno < 0)	// 无 数据 头   
	{
		DisableInterrupt;
		SetHead1(-startno);   //处理了为ZEROPositon情况
		EnableInterrupt;  
		return FALSE;
	}
	//找到头,清空多余的字符串
	DisableInterrupt;
	SetHead1(startno);   //处理了为ZEROPositon情
	EnableInterrupt;  


//---------------- 找 数 据 尾 -----------------------------
	endno = startno;
	do {// 找 数 据 尾
		endno=FindScicCharNext(0xed,endno); // SCIC, 手 操 器 用    orgstr.Find(0xed,endno); 
		if(endno < 0)  break;	//无
		index = endno;
		back = 0;
	
       //the last char is convert char
		while(1)	//(cc=='\\')	
		{		 
			 if(IsHead(index))  break;   
			 back++;
		     index=ConvertToP(endno-back);
	 		 cc=ScicRxBuf[index];
			 if(cc !='\\') { back--; break;}
		}

		if(back%2==0)       break;	//找 到 尾 则 转 出 口 
		
		endno++;
		endno = ConvertToP(endno);

	}while(TRUE);

	//尾
	if(endno < 0)	 // 无 数 据 尾 
	{   	
		return FALSE;
	}	
	
	//-------- 找 到 数 据 尾 , 计算命令长度, >75  SCICRXMAINBUFSIZE 则 重找命令 头  ---
	commandlen=endno-startno+1; 
	if(commandlen<=0) commandlen += SCICRXBUFSIZE;	// 计  命 令 长 
	if(commandlen > SCICRXMAINBUFSIZE)	//SCICRXMAINBUFSIZE 命 令 长 度 太 长 需 重 找 命 令  头 
	{
		Head1No=endno;	//去掉本数据包		HeadAdd1;	//头指针加1
		return 2;		
	}

	//------ 提 取 数 据 包 并 删 除 反 斜 杠 ------
	for(i=0;i<commandlen;i++)
	{
		strtemp[no]=ScicRxBuf[startno++];
		if(strtemp[no]=='\\')  //删除反斜杠
		{
			startno = ConvertToP(startno); //转换队列指针
			if(++i<commandlen) strtemp[no]=ScicRxBuf[startno++];
			else	break;
		}
		no++;
		startno = ConvertToP(startno); //转换队列指针
	} // 运 算 完 后 , startno 不 再 是 头 指 针 

	// 验 证 正 确 性 , SCIC --CRC, SCIB--CHK
	if(VerifyError(strtemp,no,CRCENABLE))
	{
		endno++;
		endno=ConvertToP(endno);
		Head1No=endno;	//去掉本数据包
		
		switch(strtemp[2])  //根据命令跳转
		{
		case ISSETVALUE:	//查 询 0x36 设置的参数
		case ISSETVALUE1:	//查 询 0x38 设置的参数
		case SENSORVALUE:	// 传 感 器 值 , 多 裁 使 用 
			if(no < 12)	{ 	printf("sensor too short !"); return 2; }
			break;
		case KEYVALUE: //键值存入
			if(no < 9)	{ 	printf("Keyvalue too short !"); return 2; }
			break;
		default:
			break; 
		}	
	}
	else	
	{ 
		printf(" Pannel CRC ! ");
		HeadAdd1;	// 头 指 针 加 1 , 去 掉 本 段 数 据 头 
		return 2;		 // 表 示 有 数 但 不 正 确 
	}

	return TRUE;
}

//void key_crc_byte(unsigned char datax0)
//{
//	key_crc = crc_byte(key_crc,datax0);
    //unsigned char da,datax=(unsigned char )(datax0&0x00ff);
	//da=((unsigned char)(key_crc/256))/16; 		//取CRC的高四?
	//key_crc<<=4;						   		//CRC4位，相当于CRC的低12位）
	//key_crc^=crc_ta[da^(datax/16)];	        	//CRC的高4位和本字节的前半字谙嗉雍蟛楸砑扑鉉RC然后加上上一次CRC
	//da=((unsigned char)(key_crc/256))/16;		//取CRC的高 
	//key_crc<<=4;					 			//CRC右移4位，相当于取CRC的低12位）
	//key_crc^=crc_ta[da^(datax&0x0f)]; 			//CRC的高4位和本字节的后半字节相加后查表计算CRC?然后仙弦淮蜟RC的余数
	
//}
///////////////////////////////////////////////////////////////////////////
//验证数据是否正确
///////////////////////////////////////////////////////////////////////////
BOOL VerifyError(const unsigned char *str,int length,int bCRC)
{
	int i;
	unsigned int  crcchk1,crcchk2;
	unsigned char   c_data;
	unsigned int key_crc;

	if(length<5) return FALSE;	//返回失败

    //if(bSCIB_Panel_Select)  //由不同的发送方式确定
	//{
	    crcchk1=str[length-3];
		crcchk1=(crcchk1<<8)&0x0ff00;
		crcchk1+=str[length-2];
	//}
	//else
	//{
		crcchk2=str[length-2];
		crcchk2=(crcchk2<<8)&0x0ff00;
		crcchk2+=str[length-3];
	//}
	//CRC或CHK检测
	if(bCRC)
	{
		key_crc=0;
		for(i=1;i<length-3;i++)
		{
			c_data=str[i];
			key_crc = crc_byte(key_crc,c_data); //key_crc_byte(c_data);
		}
	}
	else
	{
		key_crc=0;
		for(i=1;i<length-3;i++)
		{
			c_data=str[i];
			key_crc+=c_data;
		}
	}

	if(crcchk1==key_crc) 		return TRUE;
	else if(crcchk2 == key_crc) return TRUE;
	else						return FALSE;
}

// 返 回 负 则 失 败 
int FindChar_InScic(const unsigned char cc,int index)  // SCIC, 手 操 器 用  
{
	unsigned char cx;
	int no1;
	int Num=-1;

	no1 = index;	//Head1No;
	while(1)
	{
		if(no1 == End1No ) // 无 数 据 
		{
			if(no1 == 0) 
				no1 = ZEROPosition;	//ZEROPosition表示0位,没有找到需找的字符
		 	Num = -no1; // -512
		 	break;
		 }  
		 //------- 有 数 据 -----------
		cx = ScicRxBuf[no1];
		if(cx == cc) // 找到字符 
		{ 
			Num = no1; 
			break; 
		}
		if(++no1 >= SCICRXBUFSIZE) no1 = 0;		//移动指针
	}
	return Num;		
}

//在接收的符串中找一个字符,并返回所在位置,无则返回 负的最后位置,0需另夂硕?
//id =1 表示SCIC,  id != 1 示 sicb
int FindScicChar(const unsigned char cc) //SCIC, 手 操 器 用	// scib 为监控口, 不再发送键值 
{
	return (FindChar_InScic(cc,Head1No));  // SCIC 
}

int FindScicCharNext(const unsigned char cc,int index) //SCIC, 手 操 器 用 // scib 为监控口, 不再发送键值 
{
	return (FindChar_InScic(cc,index)); // SCIC, 手 操  用 
}


//判断是否为字符首
BOOL IsHead(int index)
{
	if(index==Head1No) return TRUE;
	else			   return FALSE;
}

BOOL IsEnd(int index)
{
	//if(id==1) // scic
	//{
		if(index==End1No)  return TRUE;
		else			   return FALSE;
	//}
	//else
	//{
	//	if(index==End2No)  return TRUE;
	//	else			   return FALSE;
	//}
}

// 将 整 值 转 换 为 队 列 可 用 的 索 引 
int ConvertToP(int no)
{
	if(no>= SCICRXBUFSIZE) no=0;	
	else if(no<0)		no = no+ SCICRXBUFSIZE;//0;
	return no;
}

extern void InsertCurrentCoor(); // 添加显示座标组
//发送座标到 SCIA
int bOscilloscope = 0;
void SendCoorToScia_A(int bPl) //发送座标到 SCIA
{
	int i;
	char *pc;
	if(bOscilloscope == OSCILLOSCOPE)	return;  // 示波器 显示 AD 时，不显示 座标数据
	pc = GetRealTimeInfomationStr(4,&i,bPl); // x,y,z,u 4个座标
	SendDatasToSCIA_2(SHOW_CONTENT1,SENDSTATUSANDCOOR,i,pc);  //通知主机
}


extern U16 SendCoordinateTimer;
extern int bSendCoor;
void SendCoorToScia(void) //发送座标到 SCIA
{
	InsertCurrentCoor(); // 无PLx,PLy,Sx,Sy 先 添加显示座标组
}

unsigned int CoorSendCnt = 0;
int dspfreq = 0;
extern int KorymodemStart;
void StatusSendToPC(void) // 20ms/次  程序及子程序 不能有 DELAY_US 调用, 否则出错
{
	int bPl = 0 ;
	//------送座标 到 scia 40ms/次 ----------
	//if(CoorSendCnt%20 == 0)	bPl = 1; // 100ms / 次
	if(dspfreq%5 == 0) bPl = 1; // 100ms
	dspfreq++;
	//----------------------------
	if(dspstatus == DSPCUTTING || KorymodemStart){
		if(bPl)  SendCoorToScia_A(bPl); // 发 送
	}
	else{
		SendCoorToScia_A(bPl); // 发 送
	}

}

//extern 	int	U8ToInt(unsigned char x);
//void	BKM_SecondHeadRotateParaSave(void) // BKM 第2机 头 方 向 偏 移 移 动 , 有 联 动 动 作 
//{
//	if(MachineModel == BKM_MACHINE)
//	{	
//		//-----联动 ------------
//		SelHeadProc(upPEN_LIANDONG);	//5--- First PenUp then Liandong  抬 刀 联 动 
//		FPGA_DELAY(50000);	// 50ms 
//	}
//}

//F32 modaocnt = 0.0;
F32 modaolen = 0.0;
//void ModaoDeal(void)	// 磨刀缩进量处理
//{
//	//F32 modaolen;	// = modaocnt; // units: um
//	F32 factor = m_Para.ExpandPara[118];	// units: um/times
//	int bladeindex = m_Para.DesignPara.Socket_Info[0].BladeIndex[0]; //Only use for GLK
//
//	//------------------------------
//	if(factor < 1.0)  factor = 1.0;
//	modaolen +=  (factor/2000.0);  // units: 0.5um --> mm
//	//if(modaolen > 0.01  )
//	{
//		m_Para.DesignPara.Blade_Info[bladeindex].Pre_cut -= modaolen;
//		CutterValue_buff.Blade_Info[bladeindex].Pre_cut = CutterValue_fix.Blade_Info[bladeindex].Pre_cut = m_Para.DesignPara.Blade_Info[bladeindex].Pre_cut;
//		//{  //
//			bToEEprom = 1;	// 到 EEPROM
//			modaolen = 0.0;
//			SetSaveParaFlag();	//bNeedSavePara = 1; // 需保存参数
//			SetParaFresh();	// 设置 参 标志
//			printf(" Chg_Pre_cut ");
//		//}
//	}
//}
//----------------------------------------------------
//extern void SaveParaToBak(void) ; // 备份需改变的原始参数
extern void ClearAllPara(void);  // 不 清 特 殊 参 数,  重 设 机 型 时 需 清 除 所 有 参 数  
extern int MapExpand(int bRead,int);	// 需  地形图扩展
extern void SetPCDisplayMap(int bMap); // 向电脑显示 是否高度巡航 
extern int bHighExpand;
extern unsigned int bErrSave;
//extern 	void WriteErrCodeTsk();
//extern 	int bHighPls;

int bHighMape = 0;	// 关闭 高度巡航 
int bPowerUp = 0;	// 需重律电标志 ( 机 型 切 换 用 ) 
int bNoResponsePc = 0;
int bHighExpand_500 = 0;

extern int FetchGraphMapBoard();
extern int MapExpand_old(); // 采用 dsp EEPROM
//extern int TempCutSpeed ;	// 临时切割速度
extern int bTemplateParaChg;	// 临时 实时参数修改 标志
extern int bSetSP2OUT3 ,bCloseSP2OUT3;  //SetSP2Out(3,1);
extern bool SetSP2Out(int sp2no,int bOn);	// 对 FPGA SP2 口操作 (共6个 IO 口)
extern int StartTSK_yield();	//不堵塞 线程，  执行 TSK_yield_TSK 程序

//TSK_cnt 防递归调用
void TSK_yield_TSK() // 参数保存, 关吸气 2 功能.  TSK LINE
{
	int nRet;
	//--------------------------
	CPU_SR_ALLOC();

	DisableInterrupt;
	if(TSK_cnt != 0) 
	{		
		EnableInterrupt;	
		return;
	}
	TSK_cnt = 1;

	EnableInterrupt;

	//------- 启动任务， 不成功 则 封锁标志清 0
	nRet = StartTSK_yield();
	if(nRet != SUCCEED) {
		DisableInterrupt;
		TSK_cnt = 0;
		EnableInterrupt;
	}

}

void TSK_yield_TSK_RUN() //  关吸气 2 功能.
{
	//--------开启 加热 -------------------
	CPU_SR_ALLOC();
	if( bSetSP2OUT3)
	{
		DisableInterrupt;
		bSetSP2OUT3 = 0; //放在 关中断中调用
		EnableInterrupt;
		SetSP2Out(3,1);
	}
//	//--------关闭 加热 -------------------
//	if( bCloseSP2OUT3)
//	{
//		DisableInterrupt;
//		bCloseSP2OUT3 = 0; //放在 关中断中调用
//		EnableInterrupt;
//		SetSP2Out(3,0);
//	}

	//------关吸气---------------------
	if(bUPBlade3 )
	{
		DisableInterrupt;
		bUPBlade3 = 0;
		EnableInterrupt;
		XiQiOnOff(PENOFF);	//关气
	}

	DisableInterrupt;
	TSK_cnt = 0;
	EnableInterrupt;

	//------------高度巡航 地形图 扩展 , 化为脉冲 ------------------------
//	if(bHighExpand_500)
//	{
//		bHighExpand_500 = 0;
//		bHighMape =	MapExpand_old();	// 需  地形图扩展
//		SetPCDisplayMap(bHighMape);	// 显示 巡航标志
//		bHighExpand = 1;		// 若有 GPRS 则 存入  GPRS
//	}
//	if(bHighExpand)
//	{
//		int len,cnt = bHighExpand;
//		bHighExpand = 0 ;
//		len = FetchGraphMapBoard();
//		if(len){
//			bHighMape =	MapExpand(0,len);	// 写  地形图扩展
//			if( !bHighMape) {
//				ESTOP0;
//				if( cnt < 3  ) bHighExpand = cnt+1;  // 不成功  不 够 3 次 则 再 保存
//			}
//		}
//	}
	
}

extern void display_scib();
void ParaWriteWithEEprom()
{
	//--------------------------
	CPU_SR_ALLOC();

	//-----------------------------------
	//display_scib();  // 交 互 响 应 的 显 示， 受 bShowInfo 影响 显示则


	//-----受 bSpecialParaWrite， bNeedSavePara-，dspstatus  影响-------------
	if(bSpecialParaWrite && (dspstatus != DSPCUTTING)) // 需写 特殊参数 
	{ 
		//bHighPls = 0;	// 非 pps 高度值, 快速落刀用 
		ShowMessage((unsigned char*)"Write special para ");	//只显示写参数
		if(bSpecialPCwrite && (dspstatus == DSPALARM  || dspstatus == POWERUPSELFCHECK  || dspstatus == DSPMACHINEMODELSET)) // 来自 SCIA 的写 ( PC 机)
		{
			if(SpecialPara.Machine_model != SpecialPara_buf.Machine_model)	 // 机型改变
			{
				ClearAllPara(); // 机型改变 , 清除默认参数标志 及 清除 正常参数标志 , 以便重启后自动导入 默认参数
				bNeedSavePara = 0;	// 不再写通用参数 
			} //	AlarmStatus = ErrorCodeNo;
			SpecialPara = SpecialPara_buf;	// 取值  
			bResetPowerUp = 1; 	AlarmStatus = PLEASRESETPOWER;	//置重新上电标志 
			bNoResponsePc = 1;	// 不再响应 PC
		}
		if(bPowerUp) //  需改变机型, 清除默认参数标志 及 清除 正常参数标志 , 以便重启后自动导入
		{
			ClearAllPara(); // 机型改变 , 清除默认参数标志 及 清除 正常参数标志 , 以便重启后自动导入 默认参数 
			bResetPowerUp = 1;	// 中断设置的 需改变机型, 清除默认参数标志 及 清除 正常参数标志 , 以便重启后自动导入 默认参数	
			bNeedSavePara = 0;	// 不 
			bNoResponsePc = 1;	// 不再响应 PC
		}
		SpecialPara2EEPROM(&SpecialPara); // SpecialPara ---> EEPROM 	//写特殊参数
		bNeedSavePara = 0;	// 不再写通用参数 
		DisableInterrupt;
		bSpecialParaWrite = 0;
		bSpecialPCwrite = 0;
		bPowerUp = 0;
		EnableInterrupt;
	}
	//--------- 写 参 数 ----------------------------
	//写参数
	if(bNeedSavePara)	//  && (dspstatus == DSPIDLE || dspstatus == DSPALARM || !bInMainprog)	//空闲或报警,或未成功到主程序 , 写参数
	{  // , // 保存参数 (报警时以写参数)
		SaveAllPara(bToEEprom,&CutterValue_buff);			// Only used in normal para set 有 可 能 运 动, 该程若从运动程序中调用则出错, // 保存参数 (报警时以写参数)
		OSSchedLock();
		//SaveParaToBak(); // 备份 新参数 , 以便 恢复 抬刀量/ . 可修改参数的原始参数, HPGL 修改参数备份
		bNeedSavePara = 0;
		bToEEprom = 0;
		OSSchedUnlock();
	}

}

//dsp 状态显示
//比ShowMessage 多机器名称显示
void ShowDspMessage(char *pS)
{
	ShowMessage((unsigned char*)pS );
	showMachineName();  //显示机型
}

void ShowMessageA(char * ps)
{
	ShowMessage((unsigned char*)ps );
}

#define PCSIZE 24
void ShowMessageB(char *pc,int value)
{
	char str[PCSIZE+6]; 
	int i;
	int hv,lv;

	i = 0;
	while(pc[i] != 0)
	{
		str[i] = pc[i];
		i++;
		if(i >= PCSIZE) break;
	}
	hv = ((value << 4)&0x0F);
	lv = (value & 0x0F);
	if(hv >= 9)	hv += '7';
	else		hv += '0';
	if(lv >= 9)	lv += '7';
	else		lv += '0';
	str[i++] = hv;
	str[i++] = lv;
	str[i++] = NULL;
	ShowMessageA(str);
}

//-------------------------------------------
extern bool SetLinearAcc(U32);
extern BkmCoor HeadCoor;
extern float Precision;
extern int SetXY2_Position(long Xpos,long Ypos,long Zpos);	// 使用定位前，请先关闭 飞行切割模式，否则X轴位置不正常
extern int OnlyLaserEnFlagOn_ini(int bOn); // 开激光使能， 但不出光
extern int LaserOnOff(int bOn); 	// 不开关使能， 只 开关 PWM 的有无
extern void SetTiDu_Vt(F32 StartDis_mm,F32 EndDis_mm,int startPercent,int endPercent,F32 vmaxpps,TiDuVar_vel *pTiDu);
extern U32 CombinData(U16 *pPara,int cnt);	//
extern int SetTiDu_Pwr_fxhz(F32 fxhz,F32 PwrPermillage, TiDuVar_Pwr *pTiDu); // 设置 laser 频率，出光 最大千分比
extern int SetLaserPower_byTiDu(int bStart); // 设置激光出光轴功率与频率  参数
extern int SetXY2_Position_test(long,long,long);


extern bool SetMotorDir(bool Motor1,bool Motor2,bool Motor3,bool Motor4,bool Motor5,bool Motor6,bool Motor7,bool Motor8,bool Motor9,bool Motor10);
extern U16 X_dir,Y_dir,Z_dir,W_dir;
extern 	int OnOffFlayCutting(int bOnFly,int *boldFly); // 开关 飞行切割， 进入主程序前 调用

//红光 预览 
// 以 机 头 点 为 相 对 原 点 
int PreViewMove_A(void)  // 以 机 头 点 为 相 对 原 点
{
	return SUCCEED;
}


int PreViewMove()  //  
{
	int nRet,bbk;
	bbk = FunCode;  // 保存 出错码用 
	FunCode = PREVIEWMOVE;	// 
	nRet = PreViewMove_A();
	// 有些警报不需要保存, 故不加保存 
	FunCode = bbk;   // 恢复 / 保存 出错码用 
	return nRet;
}


//启动机器 
void StartMachine(void)
{
	CPU_SR_ALLOC();
	printf(" Repeat cutting! ");
	
	DisableInterrupt;
	RepeatCutFile_Ini();
	bStartKey = 0;
	SetDspStatus(DSPCUTTING); //开始 切割
	//dspstatus = DSPCUTTING;	//开始 切割
	EnableInterrupt;
}

//------------------------
int GetBKM_HeadNum() // 取 BKM 机头号 	
{
	if(MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2 == 0)	return 1;
	else													return 2;
}

//-------------------------------
extern void SetHeadSocketHighToExpand(int Headno,int socketno,int Headhi);	// 设 置 机 头 高 度 到   扩 展 参 数

//----------------------

typedef int (* pKeyFunc)(int Para);
typedef struct _keyrep {
	int UseStatus;
	int newdspstatus;
	int Para;
	int (* KeyFunc)(int Para);
}KeyFuncType;

#define KEYFUNCCNT 3
KeyFuncType IdleFunData[KEYFUNCCNT] = {{-1,0,0,0},{-1,0,0,0},{-1,0,0,0}}; // 空闲功能函数 

void SetKeyFunc_A(pKeyFunc KeyFunc,int Para,int newdspstatus) //KeyFuncRepScan 
{
	CPU_SR_ALLOC();
	int i;

	DisableInterrupt;
	for(i=0;i<KEYFUNCCNT;i++)
	{
		if(IdleFunData[i].UseStatus == -1) // 无 数据
		{
			IdleFunData[i].UseStatus = 1;	// 在使用 
			IdleFunData[i].newdspstatus = newdspstatus;
			IdleFunData[i].Para = Para;
			IdleFunData[i].KeyFunc = KeyFunc;
			break;
		}
	}
	EnableInterrupt;
}

void SetIDLEKeyFunc(pKeyFunc KeyFunc,int Para) //KeyFuncRepScan 
{
	SetKeyFunc_A(KeyFunc,Para,DSPOTHERMOVE); // 以其它状态 执行 
}

void DelKeyFunc()
{
	CPU_SR_ALLOC();
	int i;

	DisableInterrupt;
	for(i=0;i<KEYFUNCCNT;i++)
	{
		IdleFunData[i].UseStatus = -1;	// 在使用 
		IdleFunData[i].KeyFunc = 0;
	}
	EnableInterrupt;
}

void ClearAllKeyFunc()
{
	DelKeyFunc();	// 清除所有 键 响应函数 
}

int KeyFuncRepScan()	// SetKeyFunc_A  SetIDLEKeyFunc 键功能 响应 扫描
{
	int nRet = SUCCEED;
	int i;

	for(i=0;i<KEYFUNCCNT;i++)
	{
		if(IdleFunData[i].UseStatus != -1)	// 功能响应
		{
			if(IdleFunData[i].KeyFunc)  // 有 空闲 与 手动 换刀 状态 时的响应 
			{
				int dspstatus_old = SetDspStatus(DSPOTHERMOVE);	// 设置 为 其它 运动状态 
				int funcode_old = SetDspFunCode(KEYFUNCREP);	// 设置 键 功能 命令 响应 状态 
				nRet = IdleFunData[i].KeyFunc(IdleFunData[i].Para);  // 执行功能 
				if(nRet != SUCCEED)
					SetAlarmStatus(nRet,500,500); 	// 设置 报警状态 
				else
					//if(IdleFunData[i].KeyFunc != FinishSweepBlade)  // 换刀结束  FinishSweepBlade 会修改 dspstatus 值 ,不能恢复
						SetDspStatus(dspstatus_old); // 非 FinishSweepBlade 则 还原状态 
				SetDspFunCode(funcode_old);	// 还原 功能 号 
			}
		}
		if(nRet != SUCCEED) break;
	}
	DelKeyFunc();	// 删除 
	return nRet;
}

int ManKeyFuncRepScan()	// 键功能 响应 扫描
{
	return KeyFuncRepScan();	// ManKeyFuncRepScan  手动换刀 键功能 响应 扫描
}

//-------------------------------------------
extern 	int  YaLiaoOn(int bOn) ; // bOn = 1 时, 压 料 气 缸 落 ?
//-------空闲状态时的键响应--------------
int		bGLK_EOTtoggle = 0; 	// 开启/关闭 GLK_EOT 
int bMillsta;
int PCLockDrill(int bLock) // 手动 换刀状态时, 键响应 用, PC 锁紧钻头 
{
	// 空闲时可以松刀 , 用于 换刀 过程检测 
	//if(dspstatus == MANUALSWEEPBLADE)	//  换刀状态
//	{
//		if(bLock)
//		{
//			LockDrill(1); // 紧 钻头
//			bMillsta = 0;
//		}
//		else
//		{
//			LockDrill(0); // 松 钻头
//			bMillsta = 1;
//		}
//	}
	return SUCCEED;
}
void SweepBladeKeyRep(ELEMENT *pKey)  // From NormalKeyRep.  MANUALSWEEPBLADE 状态响应. 换刀状态时 调用 DSP进入, 手动 换刀状态时募煊?
{
	switch(pKey->keyvalue)
	{
		//case ENTERSWEEPBLADE:	//  不要, 必须进到该状态时, 才能响应 , 手动换刀状态键 响?
			//EnterSweepBlade(FetchCurrentBladeID(),0,2);   //funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀 DSP 进入, 0--表示未知 刀片ID, 换刀状态时的键响应
			//break;
		case LOCKDRILL	:		// 锁紧钻头 键
			SetIDLEKeyFunc((pKeyFunc)PCLockDrill,1);		//PCLockDrill(1);
			break;	
		case UNLOCKDRILL:		// 松开钻头 键 
			SetIDLEKeyFunc((pKeyFunc)PCLockDrill,0);		//PCLockDrill(0); 
			break;		
//		case EXITSWEEPBLADE:	//  手动换刀 完成 键
//			SetKeyFunc_A(FinishSweepBlade,FetchCurrentBladeID(),MANUALSWEEPBLADE); // 有 MANUALSWEEPBLADE 状态检测
//			break;
		default:
			break;
	}
}


int EOTOnOffVibration(int bPenOn )  //start eot
{
	int nRet = SUCCEED;
	OnOffVibration(EOTBLADE,bPenOn,&nRet);
	return nRet;
}
int DRTOnOffVibration(int bPenOn )  //start eot
{
	int nRet = SUCCEED;
	OnOffVibration(DRTBLADE,bPenOn,&nRet);
	return nRet;
}

int POTOnOffVibration(int bPenOn )  //start eot
{
	int nRet = SUCCEED;
	OnOffVibration(POTBLADE,bPenOn,&nRet);
	return nRet;
}
int MILLOnOffVibration(int bPenOn )  //start eot
{
	int nRet = SUCCEED;
	if(bPenOn == PENON)	OnOffVibration_A(MillBlade,bPenOn,&nRet,0);
	else				OnOffVibration_A(MILLING,bPenOn,&nRet,0);
	return nRet;
}

int bPK2ReceiveMaterial = 0;
//bBusy 时 不响应 所有键
void IDLEKeyRep(ELEMENT *pKey) //
{

	switch(pKey->keyvalue)
	{
		case KEY_SHOULIAO:	// 收料 
			if(MachineModel == PK2_MACHINE)
				bPK2ReceiveMaterial = 1;	
			break;
		case PUMP:			//气泵开关
			if(bPumpOn)	SetIDLEKeyFunc((pKeyFunc)PumpControl,FALSE);	//PumpControl(FALSE);		// 已 开 则 关 气   泵 (bPumpOn 与 PumpControl 联动 )
			else		SetIDLEKeyFunc((pKeyFunc)PumpControl,TRUE);		//PumpControl(TRUE);		//开 
			break;
		case FCPUMPON:
			SetIDLEKeyFunc((pKeyFunc)FanCuiOn,PENON);		//FanCuiOn(PENON);  // 开 反 吹 
			break;
		case FCPUMPOFF:
			SetIDLEKeyFunc((pKeyFunc)FanCuiOn,PENOFF);		//FanCuiOn(PENOFF); // 关 反 吹 
			break;
		case YALIAODOWN:	// 压 料 落 下
			if(MachineModel == GLK_MACHINE)
			{
				ShowMessageA("GLK YaLiao Ignor");
				break;
			}
			else
			{
				ShowMessageA("YaLiao Down");
				SetIDLEKeyFunc((pKeyFunc)YaLiaoOn,1);		//YaLiaoOn(1);// 非 空 闲 态 不 响 应, 落 气 缸 
				SetIDLEKeyFunc((pKeyFunc)FanCuiOn,PENON);		//FanCuiOn(PENON);  // 开 反 吹 
			}
			break;
		case YALIAOUP:	//  料 抬 起
			ShowMessageA("YaLiao Up");
			SetIDLEKeyFunc((pKeyFunc)YaLiaoOn,0);		//YaLiaoOn(0);// 非 空 闲 态 不 响 应, 抬 起 气 缸 
			SetIDLEKeyFunc((pKeyFunc)FanCuiOn,PENOFF);		//FanCuiOn(PENOFF); // 关 反 吹 
			break;

		case ENTERSWEEPBLADE:	// 进入 换刀 换刀状态 
			if(DSPIDLE == dspstatus || MANUALSWEEPBLADE == dspstatus) // 手动 换刀 需关 铣刀 
			{
				bManEnterSweep = 1;  // 进入手动换刀 状态 
			}
			break;
		case LOCKDRILL	:		// PC 锁紧钻头 键 
			SetIDLEKeyFunc((pKeyFunc)PCLockDrill,1);		//PCLockDrill(1);
			break;	
		case UNLOCKDRILL:		// PC 松 头 键 
			SetIDLEKeyFunc((pKeyFunc)PCLockDrill,0);		//PCLockDrill(0); 
			break;		
//		case EXITSWEEPBLADE:	// 退出 换刀 状态
//			if(dspstatus == MANUALSWEEPBLADE)
//				SetKeyFunc_A(FinishSweepBlade,FetchCurrentBladeID(),MANUALSWEEPBLADE); // KeyFuncRepScan 有 MANUALSWEEPBLADE 状态检测
//			//FinishSweepBlade(FetchCurrentBladeID());	//0--表示未知 刀片ID, PC 手动换刀完成 键,  IDLE 响应
//			break;


//		case PCREPEATCUT:	//重新切割
//			if(repeatcutable ) //空闲状态
//			{
//				StartMachine();
//			}
//			break;
		case KEYSTART: 	//开始
			if(!bStartKey )	//&& dspstatus == DSPIDLE)
			{
				bStartKey = 1;
				ShowMessageA(" Ok? ");
			}
			break;
//		case MUTEXENTER: // 双 横梁 交汇 区 确 认键
//			if(CardModel) // 双横梁
//			{
//				bStartKey = 0;
//				bMutexParaEnter = 1;	// 交汇 参数
//			}
//			break;
		case KEYENTER:	//确定 
//			bEnterKey = 1;	//确定
//			if(bStartKey )	//&& dspstatus == DSPIDLE)
//			{
//				printf("\n Start cutting! ");
//				bStartKey = 0;
//				dspstatus = DSPCUTTING;	//切割
//			}
//			else
			if(bOrign)	//回绝对原点
			{
				bOrign = 0;
				bOrignMove = 1;
				ShowMessageA("TOTAL TABLE");			
			}
			else if(bOffsetOrign) //回相对原点 
			{
				bOffsetOrign = 0;
				bOffsetOrignMove = 1;
				ShowMessageA("TOTAL TABLE");			
			}
			break;

		//------------------------------------------------
		case 	KEYPEN:	//笔 
			if(bPenDown || bChangeSocket)	{printf("\n选笔 igron"); break;}
			ManualPenNo = PENSOCKETNO; PenSubIndex = 0;
			if(CurrentSocketNo == ManualPenNo)	//相同
			{
				bPenDown = TRUE;
				if(CurrentDownGrade == 0 )	ShowMessageA("Pen Down");
				else						ShowMessageA("Pen Up");
			}
			else
			{
				bChangeSocket = TRUE;
				ShowMessageA("Select pen");
			}
			break;
		case 	TOOL1:			  
		case 	PCSELECTSOCKET1:	//选择刀 具 (非笔座)
			if(BladeCnt < 1)	{ShowMessageA("No PEN1"); break;} //无 刀 ?
			if(bPenDown || bChangeSocket)	{printf("\n忙,Igron"); break;}
			//ManualPenNo = 0;  PenSubIndex = 0;
			ManualPenNo = ManualSocketIndex[0].mainindex;  // 化为刀座 ?
			PenSubIndex = ManualSocketIndex[0].subindex;
			if(pKey->keyvalue == TOOL1)	//抬落 
			{	
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2)	ShowMessageA("TOOL1 Down");
					else						ShowMessageA("TOOL1 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA("Sel PEN1!");
			}
			break;
		case 	TOOL2:		  
		case 	PCSELECTSOCKET2:	//   具(非笔座)
			if(bPenDown || bChangeSocket)	{printf("\n忙,Igron"); break;}
			ManualPenNo = ManualSocketIndex[1].mainindex;  // 化为刀座 号 
			PenSubIndex = ManualSocketIndex[1].subindex;
			if(BladeCnt < (ManualPenNo + 1)) 		{ShowMessageA("No PEN2"); break;} //无刀 具2
			if(pKey->keyvalue == TOOL2)	//抬落
			{
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2)	ShowMessageA("TOOL2 Down");
					else						ShowMessageA("TOOL2 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA("Sel PEN2!");
			}
			break;
		case 	TOOL3:
		case 	PCSELECTSOCKET3:	//选刀 具(非笔座) ( 1,0)
			if(bPenDown || bChangeSocket)	{printf("\n忙,Igron"); break;}
			ManualPenNo = ManualSocketIndex[2].mainindex;
			PenSubIndex = ManualSocketIndex[2].subindex;
			if(BladeCnt < (ManualPenNo + 1)) 		{ShowMessageA("No PEN3"); break;} //无刀 具3
			if(pKey->keyvalue == TOOL3)	//抬落
			{
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2 )	ShowMessageA("TOOL3 Down");
					else						ShowMessageA("TOOL3 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA("Sel PEN3!");
			}
			break;
		case 	TOOL4: 
		case 	PCSELECTSOCKET4:	//选择刀 具(非笔座)
			if(bPenDown || bChangeSocket)	{printf("\n\rToo fast,Igron"); break;}
			ManualPenNo = ManualSocketIndex[3].mainindex;
			PenSubIndex = ManualSocketIndex[3].subindex;
			if(BladeCnt < (ManualPenNo + 1)) 		{ShowMessageA("No PEN4"); break;} //无刀 具4
			if(pKey->keyvalue == TOOL4)	//抬落
			{
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2)	ShowMessageA("TOOL4 Down");
					else						ShowMessageA("TOOL4 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA(" Sel PEN4!");
			}
			break;

		case 	TOOL5: 
		case 	PCSELECTSOCKET5:	//选择刀 具(非笔座)
			if(bPenDown || bChangeSocket)	{printf("\n Ignore"); break;}
			ManualPenNo = ManualSocketIndex[4].mainindex;
			PenSubIndex = ManualSocketIndex[4].subindex;
			if(BladeCnt < (ManualPenNo + 1)) 		{ShowMessageA("No PEN5"); break;} //无刀 具5
			if(pKey->keyvalue == TOOL5)	//抬落
			{
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2)	ShowMessageA("TOOL4 Down");
					else						ShowMessageA("TOOL4 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA("Sel PEN5!");
			}
			break;

		case 	TOOL6: 
		case 	PCSELECTSOCKET6:	//选择刀 具(非笔座)
			if(bPenDown || bChangeSocket)	{printf("\n太快, Igron"); break;}
			ManualPenNo = ManualSocketIndex[5].mainindex;
			PenSubIndex = ManualSocketIndex[5].subindex;
			if(BladeCnt < (ManualPenNo + 1)) 		{ShowMessageA("No PEN6"); break;} //无刀 具6
			if(pKey->keyvalue == TOOL6)	//抬落
			{
				if(CurrentSocketNo == ManualPenNo && CurrentSubIndex == PenSubIndex)	//相同
				{
					bPenDown = TRUE;
					if(CurrentDownGrade < 2)	ShowMessageA("TOOL4 Down");
					else						ShowMessageA("TOOL4 Up");
					break;
				}
			}
			//------select socket ------
			{
				bChangeSocket = TRUE;
				ShowMessageA("Sel PEN6!");
			}
			break;
		case 	PCUPALLPEN:		//抬所有刀笔
			ShowMessageA("ALL PEN UP");
			CurrentDownGrade = 2; // 设为 2 , 以便抬到顶 
			bPenDown = TRUE;
			break;
		//------------------------------------------------

		case 	KEYREDPOINT: 	//预览
			ShowMessageA("PreView Draw");
			bPreView = 1;		//预览
			break;
		case 	KEYORIGIN:		//原点
			ShowMessageA("To Orign?");
			bOrign = 1;
			break;
		case 	KEYOFFSETORG:	//相对原点
			ShowMessageA("To Offset Orign?");
			bOffsetOrign = 1;
			break;
		case 	PCTRANSMATERIAL:	//手动送料 , 不要显示信息,否则会乱
			//if(dspstatus != DSPTRANSMATERIAL)	// 非送料 状态
			//	bTransMaterial = 1;
			break;
		case 	KEYGLK_CLEAR_KI:	// 刀智能清0

			break;
		case    KEYGLKVIBRATION:	//0x39  开 多 裁 振 动 刀 (会导致 通信断线 ) 
			bGLK_EOTtoggle = 1; 
			break;
		case    KEYGLKMODAO: // 手 动 磨 刀
			SetIDLEKeyFunc((pKeyFunc)ManualGLK_MoDao,0);		//ManualGLK_MoDao();	// 手 动 磨 刀  
			break;
		case 	KEYPAUSE:		//暂停
			if((dspstatus == DSPIDLE) && (bLastFileFinished == 0 ) && (bManual == 0)) //设 
			{
				printf("\n ReStart cutting! ");
				 bStartKey = 0;
				 dspstatus = DSPCUTTING;	//切割
			}
			else 	m_Pause = 1; // dsp 喷墨状态不响应暂停键
			break;
		case 	KEYCANCEL:		//取消	 
			m_Pause = 1;
			m_bStop = 1;
			//if(dspstatus == DSPIDLE)	ClrPNWithCutting();	// 取消 边走边裁
			if(bOffsetOrign || bOrign || bStartKey)  //回相对原点 ,回原点, 切割
			{
				bOffsetOrign = bOrign = bStartKey = 0;
			}
			else if(bResetOffset )	//取  指重新切?
			{
//				if(repeatcutable)
//				{
//					bResetOffset = 0;
//					RepeatCutFile_Ini();
//					ShowMessageA("Clear successful!"); //清除上次超出范围,可重新切割
//					break;
//				}
//				else
				{
					ShowMessageA("Need data!"); //需重发?
//					printftopc(NEEDREPEATSENDFILE);	// 需重发数据 	//通知主机
					break;	
				}
			}
			ShowMessageA("TOTAL TABLE");			
			break;
	//----------数字化仪煊?-------------------------
		//case 	DIGITALENTERANCE:	//进入数字化仪状态
		//		bDigital = 1;		//使用命令进入 
		//		//报告主机
		//		break;
		case 	DIGITALKEY0	: //数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 0");
				SendDatasToSCIA_2(SHOW_CONTENT,'0',0,0); //报告主机
				break;
		case 	DIGITALKEY1	://数字化仪
				bDigitaldisp = 1; //显镜茹 ,为下一次准备 
				ShowMessageA("Fetch point 1");
				SendDatasToSCIA_2(SHOW_CONTENT,'1',0,0); //报告主机
				break;
		case 	DIGITALKEY2	://数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 2");
				SendDatasToSCIA_2(SHOW_CONTENT,'2',0,0); //报告主机
				break;
		case 	DIGITALKEY3	://数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 3");
				SendDatasToSCIA_2(SHOW_CONTENT,'3',0,0); //报告主机
				break;
		case 	DIGITALKEY4	://数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 4");
				SendDatasToSCIA_2(SHOW_CONTENT,'4',0,0); //报告主机
				break;
		case 	DIGITALKEY5	://数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 5");
				SendDatasToSCIA_2(SHOW_CONTENT,'5',0,0); //报告主机
				break;
		case 	DIGITALKEY6	://数字化仪
				bDigitaldisp = 1; //显示等取点 ,为下一次准备 
				ShowMessageA("Fetch point 6");
				SendDatasToSCIA_2(SHOW_CONTENT,'6',0,0); //报告主机
				break;
		case 	DIGITALKEY7	:	//退出数字化仪状态
				bDigitaldisp = 0; //允?
				bDigitalExit = 1;
				ShowMessageA("Fetch point 7");
				SendDatasToSCIA_2(SHOW_CONTENT,'7',0,0); //报告主机
				break;
		case 	DIGITALKEY8	:
				bDigitaldisp = 1; //允镜热〉?,为下一次准备 
				ShowMessageA("Fetch point 8");
				SendDatasToSCIA_2(SHOW_CONTENT,'8',0,0); //报告主机
				break;
	//---------手动复位机头-------------------------------
		case PCHEADREBOOT: //手动复位机头
			bManualResetHead = 1;
			ShowMessageA("Manual Reset Head!");
			break;
		//------ 设为摄像头 ----------
		case STARTCAMERA://设为摄像头
			if(bPenDown || bChangeSocket)	{ printf("\n Set Camera igron"); break;}
			ManualPenNo = CAMERASOCKETNO; PenSubIndex = 0;
			bChangeSocket = TRUE;		printf("\n Set Camera ");
			break;
		//---------------- 开 关 红 光 --------------------------
		case STARTREDLIGHTKEY: //开 关 红 光
			if(bPenDown || bChangeSocket)	{ printf("\n Start red light igron"); break;}
			ManualPenNo = REDLIGHTSOCKETNO; PenSubIndex = 0;
			bChangeSocket = TRUE;
			ShowMessageA("Start red light");
			SetIDLEKeyFunc((pKeyFunc)RedlightOnOff,1);	//RedlightOnOff(1);  //开红光
			break;
		case STOPREDLIGHTKEY :// 关 红 光
			if(bPenDown || bChangeSocket)	{printf("\n Stop red light igron"); break;}
			ManualPenNo = REDLIGHTSOCKETNO; PenSubIndex = 0;
			bChangeSocket = TRUE;
			ShowMessageA("Stop red light");
			SetIDLEKeyFunc((pKeyFunc)RedlightOnOff,0);	//RedlightOnOff(0);	//红光 
			break;
		case STARTEOTKEY	://开振动刀
			ShowMessageA("Start EOT");
			SetIDLEKeyFunc((pKeyFunc)EOTOnOffVibration,PENON);	//OnOffVibration(EOTBLADE,PENON,&nRet);  //start eot
			break;
		case STOPEOTKEY		://关振动刀
			ShowMessageA("Stop EOT");
			SetIDLEKeyFunc((pKeyFunc)EOTOnOffVibration,PENOFF);	//OnOffVibration(EOTBLADE,PENOFF,&nRet); //stop eot
			break;
		case STARTDRTKEY	://开DRT
			ShowMessageA("Start DRT");
			SetIDLEKeyFunc((pKeyFunc)DRTOnOffVibration,PENON);	//OnOffVibration(DRTBLADE,PENON,&nRet);  //start DRT
			break;
		case STOPDRTKEY		://关DRT
			ShowMessageA("Stop DRT");
			SetIDLEKeyFunc((pKeyFunc)DRTOnOffVibration,PENOFF);	//OnOffVibration(DRTBLADE,PENOFF,&nRet); //stop DRT
			break;
//		case PRESSZFM:// 开再覆膜
//			ShowMessageA("Press ZFM");
//			SetIDLEKeyFunc((pKeyFunc)ZFMFunction,1);	//ZFMFunction(1);
//			break;
//		case UPZFM:// 关再覆膜
//			ShowMessageA("Up ZFM");
//			SetIDLEKeyFunc((pKeyFunc)ZFMFunction,0);	//ZFMFunction(0);
//			break;

		case STARTPOTKEY	:// 开POT
			ShowMessageA("Start POT");
			SetIDLEKeyFunc((pKeyFunc)POTOnOffVibration,PENON);	//OnOffVibration(POTBLADE,PENON,&nRet);	//start pot
			break;
		case STOPPOTKEY		: //关 POT
			ShowMessageA("Stop POT");
			SetIDLEKeyFunc((pKeyFunc)POTOnOffVibration,PENOFF);	//OnOffVibration(POTBLADE,PENOFF,&nRet);	//stop pot
			break;
		case STARTMILLINGKEY:// 开铣刀
			ShowMessageA("Start milling");
			SetIDLEKeyFunc((pKeyFunc)MILLOnOffVibration,PENON);	//OnOffVibration_A(MillBlade,PENON,&nRet,0);	//start milling , 不需要确认 , PC 开关铣刀 用 
			break;
		case STOPMILLINGKEY	: // 关铣刀
			ShowMessageA("Stop milling");
			SetIDLEKeyFunc((pKeyFunc)MILLOnOffVibration,PENOFF);	//OnOffVibration_A(MILLING,PENOFF,&nRet,0);	//stop milling, 不需要确认 , PC 开关铣刀 用
			break;
		case ONOFFCOLDAIRGUNKEY:// BK,TK 开关吸尘器 / GLK: 开关 冷 ?枪 , 1---? 0---
			SetIDLEKeyFunc((pKeyFunc)ColdAirGun,!(DspIOBlock.X015));	//DspIOBlock.X015 = !(DspIOBlock.X015);	//EK 时 为 X1,X2(v) 轴联动
			break;
		//-------- 手动对刀 ----------
		case	MANUALADJUSTSTART:	//毛刷 落下0x60
			NeedManualHigh = 1;
			break;
		case 	MANUALADJUSTEND:	//毛刷 抬起
			NeedManualHigh = 2;
			break;
		case 	SWEEPBLADECHK:		//毛刷下降 3cm, 检测 自动对刀 位置 的正确性
			NeedManualHigh = 3;
			break;
		//---- 手动 升起 关闭 对刀槽 ---------
		case SWEEPSOCKETUP:	//升起 
			bManualSocketUp = 1;
			//socketUpDown(1,0); // 1 表示 槽升起, 不能用于 BKM1
			break;
		case SWEEPSOCKETCLOSE: // 关闭
			bManualSocketUp = 2;
			//socketUpDown(0,0); //关闭, 1 表示 槽升起, 不苡于 BKM1
			break;
		case FINDTHICKNESS:		// 找材料厚度 
			if(dspstatus == DSPIDLE)	// 空闲 状态 
			{
				bResetAkiZero = 1;	// 重定位 刀智能零点
			}
			break;
		case SETAKIZERO: //找材料厚度
			if(dspstatus == DSPIDLE)	// 空闲 状态
			{
				bFindThick = 1;	// 找材料厚度 
			}
			break;

		case CHKQUERYCMD:	//查询 命令 验证
			bChkWaitCmd = 1;	
			break;
		//-------- 光电检测 + 自动对刀----------------------
		case PCAUTOADJUSTHIGH2: // 光 对刀
			PhotoElecttricChk();	// 光 对刀起作用
			break;
		case PCAUTOADJUSTHIGH_CLR:	// 清 除 对刀光电检测 
			PhotoElecttricChk_Clr();
			break;
		//------- 手动 铣刀 清洗 ---------
		case MANUALWASHKEY: //手动 铣刀 清洗
			bNeedManualWash = 1;	// 设置 手动 清洗 
			break;
		//--------自动对刀----------------------
		case PCAUTOADJUSTHIGH: //自动对刀
			if(dspstatus == DSPIDLE)	
			{
				if(!bEnAutoHighFun) //无对刀功能 
				{ 
					ShowMessageA("No AutoHigh,Ignor"); 
//					printftopc(NOAUTOHIGHFUNCTION);
					break;
				}
				bNeedAutoHigh = 1;	// 只 要自动对刀 
			}
			break;

		//---------------------------------------
		case PCKEY1:	//手操器上的 选刀键
		case 	KEYCHANGETABLE:	//换床 与 PCKEY4 同	手操器上的 换床键 
		case 	KEYCHANGENIFE:	//换刀
			ShowMessageA("TOTAL TABLE");
			break;
		//-----------选 中 托 ?1,2,3,4----------
		case SELHEAD1://
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 荒艿パ?托板  
			//ShowMessageA("Sel HEAD1"); 
			//SelHeadProc(upSelHEAD1_ESC_LIANDONG);	//1---PenUp then select 1 Head, Cancel Liandong 选中 托 板 1
			break;
		case SELHEAD2:
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Sel HEAD2"); 
			//SelHeadProc(upSelHEAD2_ESC_LIANDONG);	//2---PenUp then select 2 Head, Cancel Liandong 选中 托 板 2
			break;
		case SELHEAD3:  // ≈?托 板 3 , 所有机型无 托 板 3
			printf("There no HEAD3");
			break;
		case SELHEAD4: // 选中 托 板 4, 所有机型无 托 板 4
				printf("There no HEAD4");
			break;

		case ALLHEADCONNECT:	// 所有机头
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Connect all head");  
			//SelHeadProc(upPEN_LIANDONG);	//5--- PenUp then Liandong  抬刀 联动 	
			break;
		
		//----------非抬刀选中-------------
		case SSELHEAD1:
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Sel HEAD1"); 
			//if(bManualHighAdjust)	BKM_ManualAdjustHighDeal(1);	// 处理 上一机头数据, 并初始化 机头 1 数据 
			//SelHeadProc(SelHEAD1_ESC_LIANDONG);	// 6---Only select 1 Head 不抬刀 选中机头1
			break;
		case SSELHEAD2:
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Sel HEAD2"); 
			//if(bManualHighAdjust)	BKM_ManualAdjustHighDeal(2);	// 处理 上一机头数据, 并初始化 ?1 数据 
			//SelHeadProc(SelHEAD2_ESC_LIANDONG);	// 7---Only select 2 Head 选中机头2
			break;
		case SSELHEAD3: // 所有机型无 托 板 3
				printf("There no HEAD3");
			break;
		case SSELHEAD4:  // 所有机型无 托 板 4
				printf("There no HEAD4");
			break;

		case SSALLHEADCONNECT: // 手动对刀 所有机头联动 , 开始 
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Manula high adjust"); 
			//bManualHighAdjust = 1;	// 手动对刀 标志 
			//Headhx[1] = Headhx[2] = Headhx[3] = Headhx[4] = 0;
			//SelHeadProc(LIANDONG);	//10--- Only liandong  不抬刀 联动 		
			break;
			
		case SALLHEADCONNECT:	// 所有机头 不抬刀 联动 0x56
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Connect all head"); 
			//if(bManualHighAdjust)
			//	BKM_ManualAdjustHighDeal(10); // 10 表示联动 
			//SelHeadProc(LIANDONG);	//10---Only liandong  不抬刀 联动 		
			break;
		case SSSALLHEADCONNECT: // 手动 对刀 所有机头联动 结束 
			//IFBKM3_SHOW_MESSAGE_BREAK("BKM3, Ignor.")	// BKM3 不能单选 托板  
			//ShowMessageA("Manula high end"); 
			//BKM_ManualAdjustHighDeal(10); // 10 表示联动 
			//bManualHighAdjust = 0;	// 手动对刀 标志 结束 
			//SelHeadProc(upPEN_LIANDONG);	//5--- PenUp then Liandong  先抬刀 后联动 		
			break;
											   
		default:
			break;
	}
	if(pKey->keyvalue != 0XFF) //清0 操作
	{
		if(pKey->keyvalue != KEYSTART) 		bStartKey = 0;
		if(pKey->keyvalue != KEYORIGIN) 	bOrign = 0;
		if(pKey->keyvalue != KEYOFFSETORG) 	bOffsetOrign = 0;
	}
}
//-------切割状态时的--------------
void CUTTINGKeyRep(ELEMENT *pKey)
{
	switch(pKey->keyvalue)
	{
		case KEYSTART: 	//开始
		case KEYENTER:	//确定
		case 	KEYPEN:	//笔		
		case 	TOOL1:			  
		case 	TOOL2:		  
		case 	TOOL3:
		case 	TOOL4: 
		case 	KEYREDPOINT: 	//预览
		case 	KEYCHANGETABLE:	//换床
		//case 	KEYCLEAR:		//清屏
		case 	KEYCHANGENIFE:	//换刀
		case 	KEYORIGIN:		//
		case 	KEYOFFSETORG:	//相对原点
		case 	PCUPALLPEN:		// 抬刀 
			break;
		case 	PUMP:
			if(bPumpOn)	PumpControl(FALSE);		// XO9 需马上 响应, 不能使用 SetIDLEKeyFunc. 已开则关气 ?(bPumpOn 与 PumpControl 联动 )
			else		PumpControl(TRUE);		// 开 
			break;
		case 	KEYPAUSE:		//暂停
			m_Pause = 1;
			break;
		case 	KEYCANCEL:		//取消	
			m_Pause = 1;
			m_bStop = 1;		
			break;

		//case 	KEY_A:			//A键
		//case 	CONVERTSTATUS:  //状态转换	
		//case 	KEYDIGITIAL:	//数据化仪
		//	break;
		default:
			break;
	}
}

//键响应
//0xFF 为键松开

void NormalKeyRep(ELEMENT * pKey)	// 通用键响应 , 无手柄 
{
	// 2. 快速 响应值 
	if(QuickKeyRep(pKey))  // 键响应 
		return;		// 已响应 则返回 

	// 3. 其它 键 响应 
	switch(dspstatus)
	{
		case DSPIDLE:  // 一般无限止 
			IDLEKeyRep(pKey);
			break;
		case DSPCUTTING:	// 切 割 状 态 
			CUTTINGKeyRep(pKey);	//切 割 时 键 响 应
			break;
		//case DSPPLOTTING: 	// dsp 喷墨状态  
		//case DSPCARMERA:
		case DSPPREVIEW:		//预览 
		case DSPTRANSMATERIAL: //送料
			if(pKey->keyvalue == KEYCANCEL || pKey->keyvalue == KEYPAUSE )
				IDLEKeyRep(pKey); //响应 取消与暂停
			else
			{
				printf(" DSP busy");						
			}
			break;
		case DSPALARM:	//报警 ,上电启动 键, 取消, 暂停, 压料, 气泵 键响应 
			if(bResetDisable && (pKey->keyvalue == KEYSTART)) // 允许上电启动 键 
				StartMachineKey = 1;	// 启 动 标 志 置 1	, 急停 报警 重启动 响应键 
			else if(pKey->keyvalue == KEYCANCEL || pKey->keyvalue == KEYPAUSE || pKey->keyvalue == YALIAOUP 
			|| pKey->keyvalue == PUMP || pKey->keyvalue == FCPUMPON || pKey->keyvalue == FCPUMPOFF  )
			{
				IDLEKeyRep(pKey); //  取消与暂停
			}
			break;
		case MANUALSWEEPBLADE:	// 手动 换刀 状态时的 响应  
			SweepBladeKeyRep(pKey);	// 手动 换刀 状态时的 换刀键响应, 不能 有 break , 因为还要响应 KEYCANCEL,0XFF 键 	
		case STARTFPGA:	//Fpga syn 
		case INIEEPROM: //eeprom
		case INIXRAM:	//ram 
		case POWERUPSELFCHECK:  //power up self test
		case INISYSPARA:
		case AUTOSWEEPBLADE:	// 自动换刀 
		case AUTOADJUSTHIGH:	// 自动对刀 
		case DSPOTHERMOVE:	//其它运动 
		default:
			SpecialKeyRep(pKey);	// 带过虑 的键响应 , 只响应 取消, 暂停 , 确认 几个键 
			break;
	}
} 


void SpecialKeyRep(ELEMENT * pKey)	//STARTFPGA,INIEEPROM,INIXRAM,POWERUPSELFCHECK,INISYSPARA 特殊键响应 
{  // REP: KEYCANCEL, 0xFF,KEYENTER(INISYSPARA) et.4 keys 
	//AUTOSWEEPBLADE,AUTOADJUSTHIGH,DSPOTHERMOVE 还响应:   KEYPAUSE, KEYENTER et. 2 keys
	switch(pKey->keyvalue) // 键响应过滤器 
	{
		case KEYCANCEL:
			IDLEKeyRep(pKey);	// 响应取消键 , m_Pause,m_bStop 的值 
			break;
		case KEYENTER:
			if(dspstatus == INISYSPARA) // 设参数时,ESC-->设置机型, ENTER 按测试键
				bAlarmQuick = 1;   // 上电等待 按测试键, IO 滤波 时间变短, 加快响应, 便于测试功能 
			else
				IDLEKeyRep(pKey); // 响应 enter 键 
			break;
		case KEYPAUSE:
			IDLEKeyRep(pKey); // 响应 暂停键
			break;
		case MUTEXENTER:	// 双 横梁 交汇 区 确 认键
			if(dspstatus == DSPOTHERMOVE)	// 点 到 点 运动  状态 
				IDLEKeyRep(pKey); //点 到 点 运动 才 响应 
			break;
		default:
			break;				
	}
}

void KeyRep_all( ELEMENT * pKey)  // 功能键响应,  被 KeyResponse 调用
{
	if(bManual)	return ;	//正在手柄则不响应
	if(pKey->keyvalue == 0XFF) 	// 键松开 
	{
		if(bDigitalExit)	
		{
			if(bDigital)  //数字化仪 
			{
				F32 dx,dy;
				dx = dy = 0.0;
				GetDefferentSocketOffsetPPs(CurrentSocketNo,CurrentSubIndex,CurrentSocket_bak,CurrentPenSubIndex_bak,&dx,&dy);
				CurrentSocketNo = CurrentSocket_bak; CurrentSubIndex = CurrentPenSubIndex_bak;
				printf("\n Manual Pad cancel digital,change Absx and Absy!\n");
				Absx_val -= (I32)dx;	//变换座标
				Absy -= (I32)dy;
			}
			bDigital = 0; //退出数字化仪状态
		}
		bDigitalExit = 0;
	}
	else  //键压下,  有键值 
	{
		if(pKey->keyvalue != READDSPSTATUS)  // 读 状 态 不 需 显 示 
			showMachineName();  // 显 示 机 型 
		else  // 读 状 态 时 需返回 , 会影响 bStartKey 标志 
		{
			return ;  //  需 返 回 , 会影响 bStartKey 标志
		}
	}
	//---------- 功能键响应 --------------------------
	if(keyrps_fun)
		keyrps_fun(pKey);	// NormalKeyRep 键响应

}


int 	bCaiDuang = 0;  // 裁断线移动 
//#define MANUALMOVEVEL  500.0	//0.5m/s

void stopManbite(void)
{
	nManbite = 0;		//  无 过 窗 
	if(dspstatus == DSPMANBITE)	// 过 窗 键 响 应 
	{
		Fun_Pause = 1;	//m_Pause = 1;	// 设 停 止 标 志 
	}
	//HandlerX_vel = 0.0;
}

// 手 柄 响 应 
void HandlerRep(ELEMENT * pKey)  // 过窗值只借用了 手柄的 x的值,y值  
{
	if(bDigital && bDigitaldisp) 		ShowMessageA("Waiting fetch");
	bDigitaldisp = 0; //只显示一次 
	printf(" Handle_Rep ");
	//----------- X 轴 ----------------
	HandlerAcc  = 200.0/Precision/10.0; //0.20m/ss 0.15m/ss 值需是实际的1/10
	switch(pKey->handlex)
	{
		case 0x80:	//80
		//case 0x75:	//new
			stopManbite();  //过窗键响应
			HandlerX_vel = 0.0;
			break;

		case 0x2D:	// 无范围 限止 ,向原点移动 , 慢速
			bOverMoveEn = 1; 	// 超 切割 范围 移动 允许 标志   
		case 0x01:	// 1 , 慢速
		case 0x20:
		//case 0x1D:	//new
		case 0x40:
		//case 0x2B:	//new
			HandlerX_vel = -MANUALMOVEVEL/Precision;	//0.3m
			break;
		case 0x60:		// 向原点移动, 高速  
		//case 0x4F:	//new
			HandlerAcc  = 2000.0/Precision/10.0; //10m/ss 值需是实际的1/10
			HandlerX_vel = -MANUALMOVEVEL/Precision;	//5cm/s
			break;
		case 0x2E:	// 无范围 限止 ,向 机尾移动 
			bOverMoveEn = 1;	// 超 切割 范围 移动 允许 标志   
		case 0xFF:	//	向尾移动, 慢速
		case 0xE0:
		//case 0xE2:	//new
		case 0xC0:
		//case 0xBE:	//new
			HandlerX_vel = MANUALMOVEVEL/Precision;	//0.3m
			break;

		case 0xA0:
		//case 0x99:	//new
			HandlerAcc  = 2000.0/Precision/10.0; //10m/ss 值需是实际的1/10
			HandlerX_vel = MANUALMOVEVEL/Precision;	//15cm/s
			break;
		//------------- 过 窗 过窗手柄值 -------------
		case 0x28:	// PCGUAOCHUANGKEY  过 窗 向 原 点 移 动, 联 动 横 梁  0.1m/s
			if(dspstatus != DSPMANBITE)	// 过 窗 键 响 应 
				nManbite = 3; // 未 进 入 过 窗 前 才 响 应  
			break;

		//case 0x29:	//未用
		//	nManbite = 4;	// 
		//	break;

		case 0x2A:	// 过 窗 向 原 点 移 动, 不 联 动 横 梁  0.22m/s
			if(dspstatus == DSPMANBITE)	// 过 窗  响 应 
			{
				if(nManbite == 2)	// 由 2 转 过 来 
				{
					m_Pause = 1; // 设 停 止 标 志
					nManbite = 1;
				} // 其 它 不 响 应 
			}
			else	nManbite = 1;	// 
			break;
		case 0x2C:	// 过 窗 向 尾 部 移 ? 不 联 动 横 梁  0.22m/s
			if(dspstatus == DSPMANBITE)	// 过 窗 键 响 应 
			{
				if(nManbite == 1)	// 由 1 转 过 来 
				{
					m_Pause = 1; // 设 停 止 标 志
					nManbite = 2;
				} // 其 它 不 响 应 
			}
			else	nManbite = 2;	// 
			break;

		//---------------------------------
		default:
			break;
	}
	//-------------- Y 轴 --------------------
	bCaiDuang = 0;
	switch(pKey->handley)
	{
		case 0x80:	//80
		//case 0x75:	//new
			HandlerY_vel = 0.0;
			HandlerH_vel = 0.0;
			break;
		case 0x2D:	// 无范围 限止 ,向阋贫?, 慢速
			bOverMoveEn = 1;
		case 0x01:	//原点最高 1
		case 0x20:
		//case 0x1D:	//new
		case 0x40:
		//case 0x2B:	//new
			//HandlerAcc  = 4000.0/Precision/10.0; //10m/ss 值 需 是 实 际 的 1/10
			HandlerY_vel = -MANUALMOVEVEL/Precision;	//0.3m
			break;
		case 0x60:
		//case 0x4F:	//new
			HandlerAcc  = 2000.0/Precision/10.0; //10m/ss 值需是实际的1/10
			HandlerY_vel = -MANUALMOVEVEL/Precision;	//2cm/s
			break;
		case 0xC1:	// 裁 断 
			HandlerX_vel = 0.0;	// X 不动 
			bCaiDuang = 1;
			HandlerY_vel = 200.0/Precision;	//0.2m
			break;
		case 0x2E:	// 无范围 限止 ,向 机尾移动 
			bOverMoveEn = 1;
		case 0xFF:	//尾最高 FF
		case 0xE0:
		//case 0xE2:	//new
		case 0xC0:
		//case 0xBE:	//new
			//HandlerAcc  = 4000.0/Precision/10.0; //10m/ss 值需是实际的1/10
			HandlerY_vel = MANUALMOVEVEL/Precision;	//0.3m
			break;
		case 0xA0:
		//case 0x99:	//new
			HandlerAcc  = 2000.0/Precision/10.0; //10m/ss 值需是实际的1/10
			HandlerY_vel = MANUALMOVEVEL/Precision;	//0.5m/s
			break;
		//--------- 高 度 移 动 ----------------------------
		case  PCHIGHSLOWUPKEY:	// 0x24 慢   
			HandlerH_vel = -200.0 * Ufactor;	//2mm/s
			if(-HandlerH_vel < STARTVEL) HandlerH_vel = -STARTVEL;
			break;
		case  PCHIGHSPEEDUPKEY:	// 0x25  快 速 抬 
			HandlerH_vel = -1000.0 * Ufactor;	//10mm/s
			if(-HandlerH_vel < STARTVEL*2) HandlerH_vel = -STARTVEL*2;
			break;
		case  PCHIGHSLOWDOWNKEY: // 0x26  慢 落 
			HandlerH_vel = 200.0 * Ufactor;	//2mm/s
			if(HandlerH_vel < STARTVEL) HandlerH_vel = STARTVEL;
			break;
		case  PCHIGHSPEEDDOWNKEY: // 0x27  快 落 
			HandlerH_vel = 1000.0 * Ufactor;	//10mm/s
			if(HandlerH_vel < STARTVEL*2) HandlerH_vel = STARTVEL*2;
			break;
		//---------------------------
		default:
			break;	
	}
}
//extern F32 GetMaoshuaDeeps(int milltype,int bSweepBlade);  // 取毛刷深度 0.01mm
//extern F32 FetchMaoshuaFactor(int milltype);	// 根据 型号 取 铣刀 步长 因子
//int ManSweepBladeDown(int bDown)  // 手动 换刀的 上升 与下降
//{
//	int nRet; F32 ds;
//	F32 distance1,MaoshuDeep,vel,acc,factor2;
//	//--- 毛刷 下落 到底 , 刀具 不动  ----
//	factor2 = FetchMaoshuaFactor(MillType);
//	//else			factor2 = Ufactor2_1KW;
//	ds = GetMaoshuaDeeps(MillType,SWEEPBLADE); // 取毛刷深度 0.01mm if(MillType == 1) ds = 8500.0; else ds = 5000.0; //3.6kw 8.5cm
//
//	if(bDown == 1)			{MaoshuDeep = FtoINT(ds * factor2); distance1 = 0.0;}	// 5cm high
//	else if(bDown==2)		{MaoshuDeep = 0.0; 					distance1 = 0.0;}
//	else					return SUCCEED;
//	vel = FtoINT(10000.0 * Ufactor);		// 10cm/s 主轴速度
//	acc = 400000.0;	// 400K
//	nRet = SimultaneUpDown(distance1,MaoshuDeep,vel,acc); // 1s 钟  , 主轴不动, 毛刷下降 4cm
//
//	return nRet;
//}

extern int IsPCMill(); // 铣刀 是否 是 PC 控制 检 
int SweepStatus_bak = DSPIDLE;
int SweepAlarm = SUCCEED;  // 用于设置 报警, 转到 报警状态 
//int ConfirmMillStop()  //PC 控制 专? 非铣刀 则返回 成功
//{//------- 确认铣刀 关闭 ---------
//	int nRet,BladeIndex,BladeNum,millindex,err;
//	if(!IsPCMill())  return SUCCEED;// 	PC 开关 铣刀 , 将速度 与 开关 合并
//	if(CurrentSubIndex != 1) CurrentSubIndex = 0;
//	BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
//	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//	if(BladeNum == MILLING1) 		millindex = 1; 	//1  milling1 485
//	else if(BladeNum == MILLING2) 	millindex = 2; 	//2  milling2 485
//	else if(BladeNum == MILLING3) 	millindex = 3; 	//3  milling3 并 口
//	else if(BladeNum == MILLING)	millindex = 0;
//	else	return SUCCEED;							// 非铣刀 则返回
//	nRet = WaitMillingStop(millindex,9000,&err,1);	// 等待 关闭, 返回 0, CANCEL=3, TIMEROVER=B3
//	if(nRet != SUCCEED)	return nRet; 			// 不成功
//	if(err == 0)		return MILLCANTSTOP;	// 铣刀未停
//	else if(err != 5)	return MILLINGERROR;	// 铣刀 出错
//	return SUCCEED;
//}
//
//void MillLockRep()
//{
// 	if(bMillsta == 0)
//	{
//		LockDrill(0); // 松 钻头
//		bMillsta = 1;
//	}
//	else
//	{
//		LockDrill(1); // 紧 钻头
//		bMillsta = 0;
//
//	}
//}

//int EnterSweepBlade(int oldBladeid,int newBladeid,int funno)	// funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀,  进入 换刀状态
//{
//	int nRet;
//	if(SocketHead(CurrentSocketNo) != DBLHMILLHEAD ) // 非 双高度机头
//		return SUCCEED;		// 非 换刀 机头
//
//	//-------------------------------------
//	if(dspstatus != MANUALSWEEPBLADE)	// 非 手动 换刀状态
//	{
//		//------- 确认铣刀 关闭 ---------
//		nRet = ConfirmMillStop();
//		if(nRet != SUCCEED)
//			return 	nRet;
//
//		SweepStatus_bak = dspstatus;
//		dspstatus = MANUALSWEEPBLADE;
//		bMillsta = 0;	// 铣刀状态 紧
//		TSK_cnt++;
//		SweepAlarm = ManSweepBladeDown(1);	// 毛刷 下降 到 底
//		TSK_cnt--;
//		ManSweepBladeToPC(funno,oldBladeid,newBladeid);  //通知 PC 先卸刀 再装刀
//		return SweepAlarm;  // 设置 警报, 状态转换
//	}
//	else	// 松/ 紧 钻头 切换
//	{
//		MillLockRep();	// 铣刀 松 / 紧 响应
//	}
//	return SUCCEED;
//}

//int ManEnterSweepBlade()  // 手动换刀响应
//{
//	int nRet;
//	//-------------关 铣刀   -------------------
//	int BladeIndex,BladeNum;
//	if(CurrentSubIndex != 1) CurrentSubIndex = 0;
//	BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
//	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//
//	if( BladeNum == MILLING || BladeNum == MILLING1 || BladeNum == MILLING2 || BladeNum == MILLING3)
//	{
//		if(DSPIDLE == dspstatus)	// 空闲时 , 才能 关铣刀
//		{
//			OnOffVibration_A(BladeNum,PENOFF,&nRet,1); //0--不确认, 无等待. 1-- 需确认, 等待 ( PC 开关 铣刀 用)
//			if(nRet != SUCCEED)
//				return nRet;
//		}
//	}
//	else return SUCCEED;	// 非铣刀 则 返回 成功
//	//----- 进入换刀 ------------
//	nRet = EnterSweepBlade(FetchCurrentBladeID(),0,2);	//funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀 DSP  进入 换刀状态
//	return nRet;
//}


//int FinishSweepBlade(int bladeid)	// 结束换刀状态
//{
//	//F32 vel,acc;
//	//#warn "未完成, 完成换铣刀动作,进入到上次状态"
//	//if(dspstatus == MANUALSWEEPBLADE) // 不能有 , 因为 KeyFuncRepScan 调用时 会设 状态 为 1 , 即 其它  状态
//	{
//		dspstatus = SweepStatus_bak;
//		//----- 锁紧 钻头 ------
//		LockDrill(1);	// 锁紧
//		//--- 毛刷, 刀具抬起 到顶----
//		TSK_cnt++;
//		SweepAlarm = ManSweepBladeDown(2);	// 铣刀  上升到顶
//		TSK_cnt--;
//		ManSweepBladeToPC(3,0,bladeid);  //通知 PC 完成 , 0 表未知 刀?号
//		return SweepAlarm;
//
//	}
//	//return SUCCEED;
//}

extern int IsYaLiaoOn();
extern int IsZFM_Down(void);
extern int IsDRToN();
int bManualAlarm = 0;	// 手动警报清0 
//dsp 
int DspKeyRep(void)
{
	int nRet = 0;
	CPU_SR_ALLOC();
	ELEMENT nKey;

	//-------- Transkey 键响应 ------------
	if(Transkey)	// TransIO 键值  XIN7 
	{
		switch(FuncIODefine) // 键值定义 --XIN7 ---
		{
			case 0:		// 压料气缸落下
			{
//				if(IsYaLiaoOn())	nKey.keyvalue = YALIAOUP; // 已压下则抬起
//				else				nKey.keyvalue = YALIAODOWN;
//				if(DSPIDLE == dspstatus) // 空闲状态
//				{
//					IDLEKeyRep(&nKey);	//压料气  响应
//					nRet = 1;
//				}
				break;
			}
			case 1:		// 暂停键 , 
				dspkey = 1;	// 设 暂停 
				break;
			case 2:		//再覆膜  压下 
//				if(IsZFM_Down())	nKey.keyvalue = UPZFM;
//				else				nKey.keyvalue = PRESSZFM;
//				if(DSPIDLE == dspstatus) // 空闲状态
//				{
//					IDLEKeyRep(&nKey);	//响应
//					nRet = 1;
//				}
				break;
			case 3:		// 开启DRT 
//				if(IsDRToN())	nKey.keyvalue = STOPDRTKEY;	// 关闭 DRT
//				else			nKey.keyvalue = STARTDRTKEY; // 开启DRT
//				if(DSPIDLE == dspstatus) // 空闲状态
//				{
//					IDLEKeyRep(&nKey);	// 响应
//					nRet = 1;
//				}
				break;
//			case 4:	// 换刀, 松/ 紧 钻头
//				if(DSPIDLE == dspstatus) // 手动 换刀 需关 铣刀
//				{
//					bManEnterSweep = 1;  // 进入手动换刀 状态
//					//EnterSweepBlade(FetchCurrentBladeID(),0,2);	//funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀 0--表示未知 刀片ID, PC 的 "进入手动换刀" IDLE 时的 响应
//				}
//				else if(MANUALSWEEPBLADE == dspstatus)	// 手动 换刀 状态时的 响应, 无状态 变化, 无 出错 码
//				{
//					MillLockRep();	// 铣刀 松/ 紧 响应
//				}
//				break;
			case 5: 	// 材料 厚度检测 
				if(DSPIDLE == dspstatus)	// 定位为 材料厚度检测
					bFindThick = 1;	// 自动 材料检测 
				break;
			case 6:	// 外部输入 IO XIN7 , 不需要处理 
				break;
			default:
				break;
		}
		Transkey = 0;
	}
	if(1==nRet)	goto KeyOutLoop;	// 不需继续响应 

	//-------- XIN6Key 重定义 键响应 ------------
	if(XIN6Key)	// 有 TransIO 键值
	{
		switch(FuncIODefine1) // XIN6 键值定义 -----
		{
			case 0:		// XK 用, 在自 定义中响应, 此处 不响应 
			{
				break;
			}
//			case 1:		// 确定 键 ,换刀
//				if(dspstatus == MANUALSWEEPBLADE)		//0x07	// 换刀状态
//					FinishSweepBlade(FetchCurrentBladeID());	//0--表示未知 刀片ID, DSP 响应,  结束换刀状态
//				nRet = 1;	// 不需再响应
//				break;
			case 2:		// 换床信号 ,(未用) 
				break;
			case 3:		// 暂停
				dspkey = 1;	// 设 暂停 
				break;
			case 4:		// 开/关 DRT,
//				if(IsDRToN())	nKey.keyvalue = STOPDRTKEY;	// 关闭 DRT
//				else			nKey.keyvalue = STARTDRTKEY; // 开启DRT
//				if(DSPIDLE == dspstatus) // 空闲状态
//				{
//					IDLEKeyRep(&nKey);	// 响应
//					nRet = 1;
//				}
				break;
			case 5:		// 材料厚度检测 
				if(DSPIDLE == dspstatus)	// 定位为 材料厚度检测
					bFindThick = 1;	// 自动 材料检测 
				break;
			case 6:	// 外部输入 IO XIN6 , 不需要处理 
				break;

			default:
				break;
		}
		XIN6Key = 0;
	}
	if(1==nRet)	goto KeyOutLoop;	// 不需继续响应 

	//-------- 暂 停 键 响 应 -----------
	if(dspkey) // 暂 停  始  切割
	{
		if(bManual)	// 手动移?
		{
			bManualAlarm = 1;	// 手 动 警 报 设 1 
		}
		else if((dspstatus == DSPIDLE) && (bLastFileFinished == 0 ))	//  && (bManual == 0)) //设为  
		{  // 暂停时 启动切割 , 非 新 文 件  
			bStartKey = 0;
			dspstatus = DSPCUTTING;	//切?
			printf("\n DSP_Pause:Start cut. ");
		}
		else  // 正在切割时 暂停 
		{
			if(dspstatus == DSPCUTTING) printf("\n DSP_Pause "); // 显 DSP PAUSE
			m_Pause = 1;		//
		}
	}

KeyOutLoop:	
	DisableInterrupt;
	Transkey = 0;	
	XIN6Key = 0; 
	dspkey = 0; 
	EnableInterrupt;
	return nRet;
}


//----发送 dspstatus + CutterModel
void SendDspstatusAndCutterModel(void)
{
	int len,length;
	char str[10];	
	char str1[9]; 
	//--------16进?-----2bytes-----------
	length = 0;
	len = GetByteStr(str1,dspstatus);  // HEX 
	memcpy(&str[length],str1,len); // main
	length += len;
	//-------2 进制------------
	str[length++] = 0;	//(CutterModel_bak & 0xFF); // 8bits , 手动 ,自动 
	str[length++] = bLastFileFinished;	// 0--暂停, 1---非暂 (闲状

	SendCommandToPannel(DSPSTATUSANDCUTMODEL,str,length); //送 dspstatus + CutterModel 

}
extern int DSPZhuankong_vel1,DSPZhuankong_vel2,DSPZhuankong_vel3;
void SendCommandToPannelA(int cmd) //  手 操 器 发 送 命 令 
{
	CPU_SR_ALLOC();
	char stx;

	switch(cmd)
	{
		case READMCUVERSION: //读 MCU 版本 
		{
			int i;

			i = 0;
			DisableInterrupt;
			bPannelIni = 0;
			EnableInterrupt;
			do 
			{
 				if(i++ > 10) break;
				SendCommandToPannel(cmd,&stx,8); //读 MCU 版本 
				DELAY_US(50000);	//50ms
			}while(!bPannelIni);
			break;
		}
		case GLKIOENABLE:		// GLK IO 使 能 
		case GLKIODISABLE:		// GLK IO 禁 止
		case GLKMOVINGENABLE:	// 过 床 使 能 
		case GLKMOVINGDISABLE: // 过 床 禁 止 
		case GLKSTOPSHOULIAO:	//停 止 收 料 
		case GLKSTARTSHOULIAO:	// 启 动 收 料 
		case QUERYSETVALUE:		// 0x37 查 询 mcu 中 由0x36 设 定 的 值 
		case QUERYSETVALUE1:	// 0x39 查 询 mcu 中 由0x38 设 定 的 值 
			SendCommandToPannel(cmd,&stx,8); // 
			break;
		case GLKVALUESET1:		// 0x38 设定 20 个参数
		case GLKVALUESET:		//0x36 设 定 裁 床 负 压 值 + 收料速度 +钻孔速?+ 钻孔速度2 + 预留1+预留2+预留3+预留4
			FZ1ParaSet();	// 设置参数 


		default:
			break;
	}
}

void SendCommandToPannelB(int cmd,int *strx) //  手 操 器 发 送 命 令 
{
	if(IS485COMMOD)	{ ESTOP0; return ; }
	switch(cmd)
	{
		case GLKVALUESET1:		// 0x38 设定 20 个参数
		{
			int length = 0;
			char str[45];	
			//-------未用数据--------
			for(length=0;length<20;length++)
			{
				str[length] = strx[length]; //未用数据 

			}
			SendCommandToPannel(cmd,str,length); //送  
			break;
		}
		case GLKVALUESET:		//0x36 设 定 裁 床 负 压 值 + 收料速度 +钻孔速度1+ 钻孔速度2 + 预留1+预留2+预留3+预留4
		{
			int len,length;
			char str[45];	
			char str1[10]; 
			//----------负  ---------------
			int j = 0;
			length = 0;
			len = GetInt16Str(str1,strx[j],DECFORMAT);  //16bit方式发送 8bit 负 压 DEC
			memcpy(&str[length],str1,len); // main
			length += len;
			str[length++] = ',';
			j++;
			//------速度---------- 发送 --
			str[length++] = strx[j++];	// DSPShouliao_vel_H; // 土纤俣?高 8 位 
			str[length++] = strx[j++];	// DSPShouliao_vel_L; // 送料速度 低 8 位 
			str[length++] = strx[j++];	// DSPZhuankong_vel1; // 钻孔1速度 
			str[length++] = strx[j++];	// DSPZhuankong_vel2; // 钻孔2速度 
			str[length++] = strx[j++];	// DSPZhuankong_vel3; // 钻孔3速度 ExpandPara[84] 
			//-------8 个预留值 未用数据--------
			str[length++] = strx[j++];	 // 未用数据 1 //FZ1 ExpandPara[0]
			str[length++] = strx[j++];	 // 未用数据 2 // 86
			str[length++] = strx[j++];	 // 未用数据 3 // 87
			str[length++] = strx[j++];	 // 未用数据 4 // 88
			str[length++] = strx[j++];	 // 未用数据 5 // 89
			str[length++] = strx[j++];	 // 未用数据 6 // 90
			str[length++] = strx[j++];	 // 未用数据 7 // 91
			str[length++] = strx[j++];	 // 未用数据 8 // 92
			SendCommandToPannel(cmd,str,length); //送  
			break;
		}
		default:
			break;
	}
}

//---------------------取 手操 器 版 本号  ------------
int	GetPannelVersion()		//取 手操器版本号 ,0--- ?线 , 1--- 读 正 常 	
{
	if(IS485COMMOD) {  // 485 方式 
		bPannelIni = 0;
		return bPannelIni;	// 485 方式 手操器 暂时 没有 
	}else{	// 232 方式 
		SendCommandToPannelA(READMCUVERSION);	// 读 版 本 号 
		return bPannelIni;
	}
}

int QuickKeyRep(ELEMENT *pKey)
{
	//------MCU 版本号----NEW---------
	switch(pKey->keyvalue)  // 版本号 , 状态, 模式 设定 
	{
		case KEYCANCEL:	// 取消键 , 清除 交汇区应答标志 
			DbZoneRepSet(0);	//设置 S_X的bit4,5.  设置 指示 标志 = 0;
			break;
		case MUTEXENTER: // 交交汇确认键
			printf("  PC_MUTEXENTER!"); // 交汇确认键  
			break;
		case READDSPSTATUS:	//读 dsp 状态 + 模式 
			SendDspstatusAndCutterModel();  // 不有手柄响应 
			break;
		case SERIALNO:		//mcu 的版本号 ，
			return 1; // 不需要再继续  响应
		default:
			break;
	}
	return 0;
}

//  入口: lastKeyValue, KeyQueue_A, KeyQueue(_C),  出口: 回调 keyrep, 返回 键值 pKey
//int GetKeyValue(void (*keyrep)(ELEMENT *pKey),ELEMENT *pKey) // 取键值 , 高 4 位 手柄, 低4 位 键值
//{
//    ELEMENT e1,e2;
//	bool bkeyA,bkeyB;
//	CPU_SR_ALLOC();
//	int nRet ;
//
//	nRet = 0;
//	bkeyA = bkeyB = 0;
//	//bhandler = 0;
//	//---------A  ----单蜗 --手柄先清0--------------
//    if(!IsKeyQueueEmpty(&KeyQueue_A))	//A 口
//	{
//		DisableInterrupt;
//		e1=key_QUE_get(&KeyQueue_A);		//bGot=0则队列已满
//		EnableInterrupt;
//		bkeyA = 1;
//		e1.bType = KEYVALUE;
//	}
//	//------------c,b 口 ----重复响应---------
//    if(!IsKeyQueueEmpty(&KeyQueue))	//c,b口
//	{
//		DisableInterrupt;
//		e2=key_QUE_get(&KeyQueue);		//bGot=0则队列已满
//		EnableInterrupt;
//		bkeyB = 1;
//		if(e2.bType == SENSORVALUE)  //多裁传感器值 + 键值
//		{
//			Sensorvalue = e2.handlex;	//传感器值
//			e2.bType = KEYVALUE;
//			e2.handlex = 0x80;
//			e2.handley = 0x80;
//		}
//	}
//	//---------键 手柄 合并,手操器优先-----------
//	if(bkeyA)
//		*pKey = e1 ;
//	else if(bkeyB) // C 口
//		*pKey = e2 ;
//	else
//		return nRet; // 无键
//	//-------- 两 键 合并 -----------
//	if(bkeyB && bkeyA)	//C 口有 值 e2, A 口也可能有
//	{
//		//键值 合并
//		pKey->keyvalue = 0xFF;
//		if(e2.keyvalue != 0x0FF)
//			pKey->keyvalue = e2.keyvalue;	//C 口 键值 优先 , 不认 C 口的 弹起键值
//		else if(e1.keyvalue != 0x0FF)
//			pKey->keyvalue = e1.keyvalue;
//
//	 	//C + A 口 手柄 合并 , C 口优先
//		// handlex
//		pKey->handlex = 0x80;
//		if(e2.handlex != 0x80)	//C e2 有
//		{		pKey->handlex  = e2.handlex; //C e2 有
//				//bhandler =1;
//		}else{
//			if( e1.handlex != 0x80)	// A e1 有
//			{	pKey->handlex  = e1.handlex;//A e1 有
//				//bhandler =1;
//			}
//		}
//		// handley
//		pKey->handley = 0x80;
//		if(e2.handley != 0x80)	//C e2 有
//		{		pKey->handley  = e2.handley; //C e2 有
//				//bhandler =1;
//		}
//		else{
//			if(e1.handley != 0x80)	// A e1 有
//			{	pKey->handley  = e1.handley;//A e1 有
//				//bhandler =1;
//			}
//		}
//	}
//
//	//----到此 , 肯定有键值----- 键  显示  -----------
//	if(pKey->keyvalue == KEYPAUSE)		//只显示, 不响应,  暂停键 , 只显示, 调试用
//	{
//		if(bkeyA)	printf("\n PC_");	// 来自 PC 机
//		else		printf("\n FZ_");	// 来自 FZ1 板
//		printf("PAUSE ");
//	}
//	//----------- 响应 ------------
//	if(keyrep)	keyrep(pKey);	// NormalKeyRep  键响应
//	if((pKey->handlex != 0x80 || pKey->handley != 0x80) || HandlerX_vel != 0.0 || HandlerY_vel != 0.0 || dspstatus == DSPMANBITE){  //   HandlerRep 手柄 响应
//		if(Handrps_fun )	Handrps_fun(pKey);	// HandlerRep 手柄 响应
//	}
//	nRet = 0x11;	// 有 手柄 值 , 高 4 位表示
//
//	//-------- ---------
//	return nRet;
//}


//非正常状态下的 取消键响应 
//void SpecialKeyScan(void)
//{
//	bManual = 0;
//	KeyScan();	//扫描 
//
//	SpecialKeyRep();
//}

int bSendToCBusy = 0;
// WritePortSCIC 有 2 分支 , 485 与 手操器 . 即 eMBrwDevice 与 SendStringToC 两基本 函数 ,
// eMBrwDevice 与 SendStringToC  需 加入 标志 防止 不同 TSK 重入破不帧数据
//len可以无限
//id为发送端?id==1 向com1发送(crc); id==2 向com2发送(chk)
int SendStringToC(unsigned char *pStr, int len)  // 有 线程 数据 保护 
{
	//(unsigned char*)(&temp_buf[0]);  //SCICRXBUFSIZE是 temp_buf的长度
	unsigned char  ScicMainTxBuf[SCICRXMAINBUFSIZE+10]; //命令扫描, 120 byte
	unsigned char *pS = ScicMainTxBuf;
	int i,no;
	int length=0;
	unsigned char cc;
	CPU_SR_ALLOC();

	if(!bManualPannel)  // 485 通信 
	{
		return 0;	// 485 通信 则返回 
	}
	//--------等 空闲 并加锁 ------------
	while(bSendToCBusy)  // 有其它 线程 调用 则等待 
	{
		OSTimeDly(2);	// 等 4ms
	}
	DisableInterrupt;	//OSSchedLock(); // 锁锁定 切换
	bSendToCBusy = 1;	// 防止 其它 线程 调用 
	EnableInterrupt;	//OSSchedUnlock();

	//------ 手操器 LCD 显示 ------------
   do{
	    if(len <= 0) break;
		//加入头  , 每次传SCICRXBUFSIZE/2 bytes
		length = len;
		if(length>(SCICRXMAINBUFSIZE-10)) length=(SCICRXMAINBUFSIZE-10); // 一次最多传 SCICRXMAINBUFSIZE-10 字节
		len -= length;
		no=0; crc_fifo=0; 
		pS[no++]=0x68;		//加数据头
		cc=pS[no]=length+3;	//加入长度

		crc_byte_fifo(cc);

		if(cc=='\\' || cc==0x68 )
		{
			pS[no++]='\\';	//加入反 
			pS[no]=cc;
		}
		no++; 
		// 加 入  据
		for(i=0;i<length;i++)
		{
			cc=pStr[i];
			if(cc==0x68 || cc==0xed || cc=='\\')	pS[no++]='\\'; //加入反斜杠
			pS[no++]=cc;
			crc_byte_fifo(cc);	//crc值
		}
		//加入crc或校验和与尾
		cc = crc_fifo&0x0ff;
		if(cc==0x68 || cc==0xed || cc=='\\')	pS[no++]='\\'; //加入反斜杠
		pS[no++]=cc;
		cc = (crc_fifo>>8)&0x0ff;
		if(cc==0x68 || cc==0xed || cc=='\\')	pS[no++]='\\'; //加入葱备?
		pS[no++]=cc;

		pS[no++]=(unsigned char)0xed;
		//发送
	
		WritePortSCIC((char *)pS,no);  // 无 数据 保护 

	}while(1);

	DisableInterrupt;	//OSSchedLock(); // 锁锁定 切换
	bSendToCBusy = 0;	// 开启 其它 线程 调用 
	EnableInterrupt;	//OSSchedUnlock();

	return length;
}

void SendCommandToPannel(int cmd,char *str,int len)
{
	unsigned char str1[62];
	//------将 cmd 入 str1 中 --------------
	if(len > 60) len = 60;
	str1[0] = cmd;
	memcpy(str1+1,str,len); // main
	len++;
	SendStringToC(str1,len);  // 有完整保护 
}



//-----------数据转换16进制ASCII--------------------------
char* IntConvertToStr(int crcx)
{
	static char str[5];
	char cc;
	int i=0;
	cc = ((crcx>>12)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//H低4位
	cc = ((crcx>>8)&0x0f);  //h低4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//L高4位
	cc = ((crcx>>4)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进 SCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//L 位
	cc = ((crcx>>0)&0x0f);  //h?位
	if(cc < 10) cc += '0';		//16进ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	str[i] = 0;
	return str;
}

char* LongConvertToStr(unsigned long crcx)
{
	static char str[9];
	char cc;
	int i=0;

	cc = ((crcx>>28)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;

	cc = ((crcx>>24)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;

	cc = ((crcx>>20)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;

	cc = ((crcx>>16)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	cc = ((crcx>>12)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//H?位
	cc = ((crcx>>8)&0x0f);  //h低4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//L高4位
	cc = ((crcx>>4)&0x0f);  //h高4位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	//L?位
	cc = ((crcx>>0)&0x0f);  //h?位
	if(cc < 10) cc += '0';		//16进制ASCII
	else		cc += ('0'+7);
	str[i++] = cc;
	str[i] = 0;
	return str;
}

//--------------------------------------------------------------
//字符串比较(中断用)
int StrCompare(char* str1,char* str2)
{
	while(*str1 != 0)
	{
		if(*str1++ != *str2++) return 0;
	}
	return 1;
}
//只中断调用 
int GetFloatData(char* str,float *data)
{
	int i;
	//float x;
	char cc;
	int x;
	x = 0;
	for(i=0;i< 6;i++)
	{
		cc = str[i];
		if( cc >= '0' && cc <='9')
		{
			cc -= '0';
			x *=10 ;
			x += cc;
		}
		else	break;
	}
	if(cc != ',') i = 0;	//表示出错
	else		  i += 1;
	*data = x;
	return i;
}
//只中断调用 
extern int bAkiDebug;
int GetHexIntData(char* str,int *data)
{
	int i;
	char cc;
	int x;
	x = 0;
	for(i=0;i< 4;i++)  //hex model
	{
		cc = str[i];
		if( cc >= '0' && cc <='9')
		{
			cc -= '0';
		}
		else if( cc >= 'a' && cc <= 'f')
		{
			cc -= 'W';
		}
		else	break;
		x <<= 4;
		x += cc;
	}
	if(i == 4)
		*data = x;
	return i;
}


extern char ScibRxDispBuf[10]; // 74 //命令
extern int bErase_Flash;	// unlock
extern int bUpdate_Enable;
//------------------交互命令处理,中断用----------------
void CommandDeal(void)   // Use in interrupt 
{
	if(ScibReceivePtr > COMMANDLEN) 
	{
		goto loopend;
	}
	else
	{
		if(StrCompare("ECHOUNLOCK",(char *)ScibRxBuf))  // unlock
		{
			if(dspstatus != DSPCUTTING) //解密 成功后 则 死锁, unlock , After, dead loop;
			{
				bErase_Flash = 1; //解密  UnLock
				bUpdate_Enable = 1;
			}
		}
		else if(StrCompare("name:",(char *)ScibRxBuf))  //设机器名称
		{
			int i,len,j;
			if(ScibReceivePtr < 7) goto loopend;	//长度不够
			len = 5;
			j = ScibReceivePtr - len - 1;
			if(j > 16) j = 16;
			for(i=0;i<16;i++)
			{
				if(j-- <= 0) SpecialPara.MachineName[i] = 0;
				else SpecialPara.MachineName[i] = ScibRxBuf[len++];
			}
			SpecialPara.MachineName[i] = 0;
			bManualNamed = 1;
			bShowInfo = 1; //送
			bModeSet = 1;	//设置
			bSpecialParaWrite = 1;  //保存特殊参数

		}
		else if(StrCompare("pause",(char *)ScibRxBuf)) //暂停
		{
			if(ScibReceivePtr != 6) goto loopend;	//长炔 
			bShowInfo = 1; //
		}
		else if(StrCompare("function set",(char *)ScibRxBuf))	//功 能 模 块 设 置 
		{
			int len;
			if(ScibRxBuf[12] ==' ')
			{
				len = 13;
				if(ScibReceivePtr != 28) goto loopend;	//长度不够 
				if(( GetHexIntData(&ScibRxBuf[len],&SpecialPara.FunControlWord) != 4)) 		goto loopend;	//机型
				if(( GetHexIntData(&ScibRxBuf[len+5],&SpecialPara.FunControlWord1) != 4)) 	goto loopend;	//机型
				if(( GetHexIntData(&ScibRxBuf[len+10],&SpecialPara.FunControlWord2) != 4)) 	goto loopend;	//机型
				bSpecialParaWrite = 1;  //保存特殊参数
				bShowInfo = 1; //送显示
				bModeSet = 1;
			}
			else if(StrCompare("1 ",(char *)&ScibRxBuf[12])) // 扩展参数 
			{
				len = 14;
				if(ScibReceivePtr != 29) goto loopend;	//长度不够 
				if(( GetHexIntData(&ScibRxBuf[len],&SpecialPara.funcword1) != 4)) 		goto loopend;	// 未用
				if(( GetHexIntData(&ScibRxBuf[len+5],&SpecialPara.funcword2) != 4)) 	goto loopend;	// 未用
				if(( GetHexIntData(&ScibRxBuf[len+10],&SpecialPara.funcword3) != 4)) 	goto loopend;	// 未用
				bShowInfo = 1; //送显示
				bModeSet = 1;
				bSpecialParaWrite = 1;  //保存特殊参数

			}
		}
		//else if(StrCompare("show coordinate ",(char *)ScibRxBuf)) //不显示 coordinate
		//{
		//    if(StrCompare("on",(char *)&ScibRxBuf[16])) //
		//	{
		//		bShowCoor = 1;
		//		bShowInfo = 1; //送
		//	}
		//	else if(StrCompare("off",(char *)&ScibRxBuf[16])) //
		//	{
		//		bShowCoor = 0;
		//		bShowInfo = 1; //送
		//	}
		//}
		else if(StrCompare("read ",ScibRxBuf)) //读命令
		{
			if(StrCompare("dsp",(char *)&ScibRxBuf[5])) //读dsp步长因子
			{
				if(ScibReceivePtr != 9) goto loopend;	//长 
				bShowInfo = 1; //送显示
				bDspread = 1; //读置1
			}
		    else if(StrCompare("machine model",(char *)&ScibRxBuf[5])) //读机型
			{
				if(ScibReceivePtr != 19) goto loopend;	//长度不够
				bShowInfo = 1; //送显示
				bModeRead = 1; //读置1
			}
			else if(StrCompare("first error",(char *)&ScibRxBuf[5])) //读首页出错码
			{
				if(ScibReceivePtr != 17) goto loopend;	//长度不够
				bShowInfo = 1; //送显示
				bReadFirstErrCode = 1; //置1
			}
			else if(StrCompare("last error",(char *)&ScibRxBuf[5])) //读下一页出错码
			{
				if(ScibReceivePtr != 16) goto loopend;	//长度不够
				bShowInfo = 1; //送允 
				bReadErrCode = 1; //读置1
			}
			else if(StrCompare("fpga data",(char *)&ScibRxBuf[5]))  //fpga数据
			{
				if(ScibReceivePtr != 15) goto loopend;	//长度不够
				bShowInfo = 1; //送
				bFPGAShow = 1;			
			}
			//else if(StrCompare("encoder",(char *)&ScibRxBuf[5]))  // 编 码 器 数 据 
			//{
			//	if(ScibReceivePtr != 13) goto loopend;	//长炔还
			//	bShowInfo = 1; //送
			//	bEncoderShow = 1;			
			//}
		}
		else if(StrCompare("serial ",ScibRxBuf)) //序号设置
		{
			int i,len;
			if(ScibReceivePtr < 22) goto loopend;	//长度不够
			len = 7;
			for(i=0;i<14;i++)
			{
				SpecialPara.version[i] = ScibRxBuf[len++];
			}
			bShowInfo = 1; //送
			bModeSet = 1;	//设置
			bSpecialParaWrite = 1;  //保存厥獠问?
		}
		else if(StrCompare("machine set ",(char *)ScibRxBuf)) //机型设置命令
		{
			float machinemodel;  //机型
			float machinelength,machinewidth; //长
			float headmodel;	//沸秃?
			int len,i;
			len = 12;
			if(((i = GetFloatData(&ScibRxBuf[len],&machinemodel)) == 0)) 	goto loopend;	//机型
			len += i;
			if(((i = GetFloatData(&ScibRxBuf[len],&machinelength)) == 0))	goto loopend;	//长
			len += i;
			if(((i = GetFloatData(&ScibRxBuf[len],&machinewidth)) == 0))	goto loopend;	//宽
			len += i;
			if(((i = GetFloatData(&ScibRxBuf[len],&headmodel)) == 0))		goto loopend;	//机头
			len += i;
			//------save to eeprom-----------
			i = machinemodel;
			switch(i)
			{
				case SC_MACHINE:
				case SC_TMACHINE:
				case GLK_MACHINE:
				case SK_MACHINE:
				case BK_MACHINE:
				case PK2_MACHINE:
				case BKM_MACHINE:
				case TK_MACHINE:
				//case EK_MACHINE:
//				case MANUALMODEL_MACHINE:
					break;
				default:
					goto loopend;
			}
			if(SpecialPara.Machine_model != machinemodel)	bPowerUp = 1; 	// 机型改变 , 清除默认参数标志 及 清除 正常参数标志 , 以便重启后自动导入 默认参数
			SpecialPara.Machine_model 	 = machinemodel;
			//if(SpecialPara.Machine_model == EK_MACHINE)   // EK 机凡豢缮柚?
			//	{SpecialPara.Head_model 		 = GetHeadData(EKHEAD,EKHEAD,EKHEAD,EKHEAD);   }//EK 机头不可设置   STEPMOTOR1;
			//else 
			if(SpecialPara.Machine_model == SC_MACHINE || SpecialPara.Machine_model == SC_TMACHINE) 
				{SpecialPara.Head_model 		 = GetHeadData(SCTHEAD,SCTHEAD,SCTHEAD,SCTHEAD);   }//SC,SCT 机头不可设置  DELTAMOTOR1;  
			else if(SpecialPara.Machine_model == GLK_MACHINE) 
				{SpecialPara.Head_model 		 = GetHeadData(GLKHEAD,GLKHEAD,GLKHEAD,GLKHEAD);   }//GLK 机头不可设置  DELTAMOTOR1;  
			else if(BKM3_MACHINE)		// BKM3 机头 
				{SpecialPara.Head_model 		 = GetHeadData(PTMSHEAD,NOHEAD,NOHEAD,NOHEAD);   }//BKM3 机头不可设置  DELTAMOTOR1;  
			else	{SpecialPara.Head_model 		 = headmodel;}
			SpecialPara.MachineMaxLongth = machinelength;
			SpecialPara.MachineMaxWidth  = machinewidth;
			bShowInfo = 1; //送显示
			bModeSet = 1;
			bSpecialParaWrite = 1;  //保存特殊参数
			GetMachineHeadPara(); //when special parameters set 初 始 化 机 头 报 警 号 参 数  
		}
		else if(StrCompare("show",(char *)ScibRxBuf))
		{
		    if(StrCompare("aki",(char *)&ScibRxBuf[4])) //AD 值显示
			{
				if(StrCompare("on",(char *)&ScibRxBuf[8]))
				{
					if(ScibReceivePtr != 11) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bAkiDebug = 1;
				}
				else if(StrCompare("off",(char *)&ScibRxBuf[8]))
				{
					if(ScibReceivePtr != 12) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bAkiDebug = 0;
				}
			}
		    else if(StrCompare("ad",(char *)&ScibRxBuf[4])) //AD 值显示
			{
				if(StrCompare("on",(char *)&ScibRxBuf[7])) 
				{
					if(ScibReceivePtr != 9) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bShowKiad = 1;
				}
				else if(StrCompare("off",(char *)&ScibRxBuf[7]))
				{
					if(ScibReceivePtr != 10) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bShowKiad = 0;
				}
			}
		    else if(StrCompare("key ",(char *)&ScibRxBuf[4])) //键值显示
			{
				if(StrCompare("on",(char *)&ScibRxBuf[8])) 
				{
					if(ScibReceivePtr != 11) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bShowKey = 1;
				}
				else if(StrCompare("off",(char *)&ScibRxBuf[8]))
				{
					if(ScibReceivePtr != 12) goto loopend;	//长度不够
					bShowInfo = 1; //送
					bShowKey = 0;
				}
				else if(StrCompare("scic ",(char *)&ScibRxBuf[8])) //向c口
				{
					if(StrCompare("on",(char *)&ScibRxBuf[13]))
					{
						if(ScibReceivePtr != 16) goto loopend;	//长度不够
						bShowInfo = 1; //送
						bLCDShowKey = 1;			
					}
					else if(StrCompare("off",(char *)&ScibRxBuf[13]))
					{
						if(ScibReceivePtr != 17) goto loopend;	//长炔够
						bShowInfo = 1; //送
						bLCDShowKey = 0;
					}
				}
			}
		}
		else if(StrCompare("cancel",(char *)ScibRxBuf)) //取消
		{
			if(ScibReceivePtr != 7) goto loopend;	//长度不够
			bShowInfo = 1; //送显示

		}
		else if(StrCompare("cls",(char *)ScibRxBuf)) //cls
		{
			if(ScibReceivePtr != 4) goto loopend;	//长度还?
			bShowInfo = 1; //送显示
			bCls = 1;

		}
	}
	//if(bShowInfo) 
	//{
	//	ShowInfop = ScibReceivePtr-1;		
	//}
	memcpy(ScibRxDispBuf,ScibRxBuf,ScibReceivePtr);	// interrupt 转移 
loopend:
	ScibReceivePtr = 0;
	SetSem_Flg(0X8000);  //由 bShowInfo 控制显示。 设置  Set_Flg 标志位
	return;
}

//该迟延程序 us<100则不准
extern int IsManbiteWithMove();
//extern int bPN_WMove, bAdd_W,bWriteFpga ;	//允许 加 W 联动
//extern BOOL DLineMove6_W(F32 dt);  // W轴 按计划再运动 dt 时间（ s)
extern int bPathMove;
void MC_Delay_us(unsigned long us)
{

	unsigned long ms;	
	//F32 dt;

	ms = us/2000;	//2ms单
	//dt = 0.002;	// 2ms
	//if(bPN_WMove && IsManbiteWithMove() && !bWriteFpga ) ESTOP0;	// DEBUG
	while(ms > 0)
	{
		ms--;
		//if(bPN_WMove && IsManbiteWithMove() && !bWriteFpga ) 	DLineMove6_W(dt);  //!bPathMove &&  采用 送料延迟
		OSTimeDly(1);	// 2ms
		TSK_yield_TSK();  //其它任务
	}
	//if(!IsManbiteWithMove())
	{
		ms = us%2000;
		US_DELAY(ms);
		TSK_yield_TSK();  //其务
	}

}

void DELAY_US(unsigned long us)  // DELAY LINE Delay Line
{
	MC_Delay_us(us);
}

//********************************************************************************
//                    单字节crc求值子程序
//********************************************************************************
void crc_byte_fifo(unsigned int datax0)
{
	crc_fifo = crc_byte(crc_fifo,datax0);
	
}

volatile unsigned int crc_file = 0;
void crc_byte_File(unsigned int datax0)
{
	crc_file = crc_byte(crc_file,datax0);
    //unsigned char da,datax=(unsigned char )(datax0&0x00ff);
	//da=((unsigned char)(crc_file/256))/16; 		//取CRC的高四位 
	//crc_file<<=4;						   		//CRC右移4位，嗟庇谌RC的低12位）
	//crc_file^=crc_ta[da^(datax/16)];	        	//CRC的高4位和本字 CRC然后加上上一次CRC的余?
	//da=((unsigned char)(crc_file/256))/16;		//取CRC的高四位 
	//crc_file<<=4;					 			//CRC右移4位，相当于取CRC的低12位）
	//crc_file^=crc_ta[da^(datax&0x0f)]; 			//CRC的高4位和本字节的后半  CRC  然后再加上上一次CRC的 
}



//移动指针
#undef HeadAdd1 
//#undef HeadAdd2
#undef EndAdd1  
//#undef EndAdd2  
#undef IsEnd1	 
//#undef IsEnd2	 
#undef SetHead1
//#undef SetHead2 


//-------------- 气 压 检 测 ------------
bool pVacCheck(void) // 气 压 检 测 , 若 返 回 非 ??则 需 报 警 
{
	if(!bEnVacCheck)	return SUCCEED;  // 无 功 能 则 ?接 返 回 成 功 
	if(bThereSensor)
	{
		
		//if(bKiSensorBreak)		return MANUALPADBREAK;	// 手 操 器 断 线
		if(bPvactoolow)		return VACPRESSERROR;	// 气 压 太 低
	}
	else //  传 感 器 
	{
		if(MachineModel == GLK_MACHINE){
			printf("\n There is no ki! ");
			Glk_pvac = 0;
			return MANUALPADVERERROR; // 手 操 器 版   对, 请 换 成 多 裁 的 手 操 ?版 本
		}
	}
	return SUCCEED;
}
extern int FreshBase_Aki(); // Only use in main
extern int bEnIntelligence;
void FixedAkibaseCheckandCal()  // 零点是否 确定 检测 并等待 并计算
{
	int i;
	if(bEnIntelligence && bCalBase_Aki) { // 有刀智能且 需 定位 零点值 则等待

		ShowMessageA("Waitting Cal_BaseAki ");// bCalBase_Aki
		for(i=0;i<50;i++){
			if(bCalBase_Aki)	DELAY_US(100000); // 100ms
			else				return ;
		}
		ESTOP0; //出错
		bCalBase_Aki = 0;  // 取消 重定位 零 点值 //bCalBase_Aki = AdcVal.ch0;  // 取消 重定位 零 点值 //FreshBase_Aki(); // 直接计算 Base_Aki 值， 并 清队 bCalBase_Aki， 禁止 重算
	}

}

int GLKShiNengCheck(void)  // Only use in GLK ,StartMachineKey
{
	if(MachineModel == GLK_MACHINE) // 
	{
		if(bEnCheckShiNeng) // 需 检 测 使 能 状 态 位 
		{
			int bFlag;
			if(!bThereSensor)	//
				return MANUALPADVERERROR; // 手 操 器 版 本 不 对, 请 换 成 多 裁 的 手 操 器 版 本
			//if(bKiSensorBreak)	return MANUALPADBREAK;	// 手 操 器 断 线

			//-------- 报 警 值 检 测 ---------------
			bFlag = ((Glk_states>>7) & 0x01); 	// 报 警 标 志 位 
			if(bFlag)	{ ESTOP0; return PANNELHAVEERROR;}	// 操 作 面 板 报 警 标 志 ?示 有 错 误 存 在 ,请 处 理 好 面 板 错 误
			
			//-------- 使 能 值 检 测 ---------------
			bFlag = ((Glk_states>>6) & 0x01); // 使 能 位 
			if(!bFlag)	return PRESSSTARTKEY;	//请 先 按 使 能 键 
			 	
		}
	}
	return SUCCEED;
}

//-------------- 采用 timer1 定时 分发 ------------
extern void FlagRepDisp(int bF); 
unsigned long elapsed_time = 0L;
unsigned long last_PRD_val = 0xFFFFFFFF;
void setTimer1(unsigned long value)  // 关中时使用 , use in interrupt; value unit:US 设置 相对 时长 需要 化为绝对 时
{
	//CPU_SR_ALLOC();
  	//unsigned long timer,temp;

	//value *= 150;	// 扩大 150 倍 
    //DisableInterrupt;
	if(value < 100u) 
		value = 100u;
	//if(value > 10000000)
    CpuTimer1.RegsAddr->TCR.bit.TSS = 1;      // 1 = Stop timer, 0 = Start/Restart Timer
    CpuTimer1.RegsAddr->PRD.all = value;
	CpuTimer1.RegsAddr->TCR.bit.TRB = 1;	// 匦?装载 
    CpuTimer1.RegsAddr->TCR.bit.TSS = 0;      // 启动  1 = Stop timer, 0 = Start/Restart Timer
	CpuTimer1.RegsAddr->PRD.all = 0xFFFFFFFF; // 下次周期 
	last_PRD_val = value; // 保存周期值 
	//EnableInterrupt;
}

I16 last_timer_raw_T1 = -1;		// 最后 一行 的 超时 警报 序号 
TIMEVAL total_sleep_time = TIMEVAL_MAX;
//Return the elapsed time to tell the Stack how much time is spent since last call.
unsigned long getElapsedTime(void) // 取已过时间 
{
  	unsigned long 	elapsed=0;	
	unsigned long  	timer,prd;	
	//CPU_SR_ALLOC();
	
	timer = CpuTimer1.RegsAddr->TIM.all;	// 倒计时, 剩下的时间  TIM_GetCounter(TIM3);        // Copy the value of the running timer
	if(last_PRD_val > timer )
		prd = last_PRD_val ; // 
	else
		prd = 0xFFFFFFFFu ; // 

  	elapsed = prd-timer + elapsed_time; // 取已过时间 

	return elapsed;
}

unsigned long getRemedTime(void) // 取 剩下 时间 
{
 	unsigned long  	timer;	

	timer = CpuTimer1.RegsAddr->TIM.all;	// 倒计时, 剩下的时间  TIM_GetCounter(TIM3);        // Copy the value of the running timer
	if(last_PRD_val <= timer )
		return 0;	// 小于 则返回 0, 时间 已到 
	if(total_sleep_time <= timer) //周期 > 总延?, 表示 定时 器 已翻转 
		return 0;
	return timer;
}


int bDebug = 0, debugcnt = 6;
void MtimeDispatch(void)  //T1 高精度定时器分发程序 
{
	TIMER_HANDLE i;
	TIMEVAL next_wakeup = TIMEVAL_MAX; // used to compute when should normaly occur next wakeup 
	// First run : change timer state depending on time //
	// Get time since timer signal 
	UNS32 overrun,doverrun,overrun1;
	CPU_SR_ALLOC();
	
	s_timer_T1 *row;
	TIMEVAL real_total_sleep_time;
		

	overrun = (UNS32)getElapsedTime();

	OSSchedLock();	// 不切换 
	real_total_sleep_time = total_sleep_time + overrun;
	for(i=0, row = T1funtimer; i <= last_timer_raw_T1; i++, row++)
	{
		if (row->state & TIMER_ARMED) // bit0 
		{
			if (row->val <= real_total_sleep_time) // 去 触发, to be trigged 
			{
				if( i == debugcnt && bDebug) ESTOP0; 	// 停止
				if (!row->interval) //  单次 . 清 TIMER_ARMED
				{
					row->state = TIMER_TRIG_USED;	// 设置 USED(BIT2), 设TRIG(BIT1).清 ARMED.  TIMER_TRIG(bit0) 无 USED ; // ask for trig 
				}
				else // 周期  period have expired , 不清 TIMER_ARMED(bit0), 并设置 trig. (bit1)
				{
					row->val = row->interval - (overrun % (UNS32)row->interval);
					row->state = TIMER_TRIG_PERIOD; // ask for trig, periodic , 设TRIG(BIT1).设 ARMED
					// Check if this new timer value is the soonest 
					if(row->val < next_wakeup)
						next_wakeup = row->val;
				}
			}
			else // 未触发 则减时间 
			{
				// Each armed timer value in decremented. //
				row->val -= real_total_sleep_time;

				// Check if this new timer value is the soonest //
				if(row->val < next_wakeup)
					next_wakeup = row->val;
			}
		}
	}
	// Remember how much time we should sleep. //
	if(next_wakeup < 200u) next_wakeup = 200u;
	DisableInterrupt;
	overrun1 = (UNS32)getElapsedTime();
	doverrun = overrun1 - overrun;
	if(doverrun > 100)  // debug 
		doverrun = 100;
	if(next_wakeup <= doverrun)
		next_wakeup = 1;
	else
		next_wakeup -= doverrun;
	total_sleep_time = next_wakeup;
	// Set timer to soonest occurence //
	setTimer1(next_wakeup); // 采用 T1 高精度 计时 触发, 精度 1us, 最小 100us 
	EnableInterrupt;
	OSSchedUnlock();	// 开锁 

	// Then trig them or not. //
	for(i=0, row = T1funtimer; i<=last_timer_raw_T1; i++, row++)
	{
		if (row->state & TIMER_TRIG) // bit1
		{
			row->state &= ~TIMER_TRIG; // reset trig state (will be free if not periodic)//
			if(row->callback){
				if (!row->interval) //  单次 . 清 TIMER_ARMED
				{
					row->state = TIMER_FREE;	// 清空，使之空闲
				}
				(*row->callback)();// trig ! //
			}
		}
	}

}
I16 IniSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod) //TimeDispatch_TSK
{	if(msvalue < 1u) msvalue = 1u;
	return T1SetAlarm(callback,msvalue*1000u,msperiod*1000u,1);
}
void StartAlarmTimer()
{
	setTimer1(total_sleep_time);	// 启动 报警 时钟 
}
//#define min_val(a,b) ((a<b)?a:b)
I16 T1SetAlarm( timeCallback_x callback, U32 USvalue, U32 USperiod,int bIni) // T1
{
	I16 row_number;
	s_timer_T1 *row;
	CPU_SR_ALLOC();
	if (!callback) return TIMER_NONE; /* if something to store */
	// in order to decide new timer setting we have to run over all timer rows */
	for(row_number=0, row=T1funtimer; row_number < T1MAX_FUN_TIMER; row_number++, row++) // row_number <= last_timer_raw_T1 + 1 &&
	{
		if ( row->state == TIMER_FREE) /* and empty row */
		{	/* just store */
			TIMEVAL real_timer_value;
			TIMEVAL elapsed_time,remtime;

			OSSchedLock();	// 不切换 
			if (row_number > last_timer_raw_T1) last_timer_raw_T1 = row_number; //  if (row_number == last_timer_raw_T1 + 1) last_timer_raw_T1++;
			if(bIni) 	remtime = total_sleep_time; // 让耗 时 为 0 
			else		remtime = getRemedTime();	// 取剩余时间 , <100us 马上 要触发, 0 表示 已触发 ,  
			elapsed_time = total_sleep_time - remtime; //getElapsedTime();	// 已过时间 
			real_timer_value = USvalue;	
			if ( remtime > real_timer_value && real_timer_value>200u ){ // <100us 马上 要触发， 没必要 重设, 余下 时间 > 将要定时时间 
				DisableInterrupt;
				total_sleep_time = elapsed_time + real_timer_value;
				if(!bIni) setTimer1(real_timer_value); // 初始化 不设置 时钟 
				EnableInterrupt;
			}
			row->callback = callback;
			row->val = USvalue + elapsed_time;
			row->interval = USperiod;
			row->state = TIMER_ARMED;
			OSSchedUnlock();	// 解锁 

			return row_number;
		}
	}

	return TIMER_NONE;
}

extern int nT35mstimer;
extern timeCallback_x nT35mstimer_callback;
extern void T35msIdleRep(void); // 35ms 队列 空 标志 
I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o) // T1  TimeDispatch_TSK
{		

	int nhandler;

	if(msvalue < 1u) msvalue = 1u;
  	nhandler = (T1SetAlarm(callback,msvalue*1000,msperiod*1000,0) );
	if(nhandler == -1) { ESTOP0; ssprintf("\n SET_TIMER_ERR "); }
	if(callback_o)  *callback_o = callback;
  return nhandler;
}

I16 MDelAlarm(I16 handle,timeCallback_x callback) // T1, handle 句柄 ,清除 警报 提醒
{
	/* Quick and dirty. system timer will continue to be trigged, but no action will be preformed. */
	CPU_SR_ALLOC();

	if(handle == TIMER_NONE)  						return TIMER_NONE;// 先删除
	if(T1funtimer[handle].state == TIMER_FREE)  	return TIMER_NONE;// 先删除
	if( T1funtimer[handle].callback != callback )  { return TIMER_NONE; }
	DisableInterrupt;
	if(handle == last_timer_raw_T1) // 若删除的超时 时钟为 最后一个, 则 last_timer_raw 减 1, 加快查询速度
		last_timer_raw_T1--;
	if( handle == debugcnt && bDebug) ESTOP0; 	// 停止
	T1funtimer[handle].state = TIMER_FREE; // 删除 即 设为 空闲
	EnableInterrupt;

	return TIMER_NONE;
}

// 调用前 , 需关中断. 
//I16 MDelAlarm_Fun(I16 handlex,timeCallback_x callback) // 调用前 , 需关中断.  T1, handle 句柄 ,清除 警报 提醒
//{
//	int handle = handlex;
//
//	if(handle == TIMER_NONE)  						return TIMER_NONE;// 先删除
//	if(T1funtimer[handle].state == TIMER_FREE)  	return TIMER_NONE;// 先删除
//	//----- 清除 --------------------------------------
//	if( T1funtimer[handle].callback != callback )  { ESTOP0; return TIMER_NONE; }
//	if(handle == last_timer_raw_T1) // 若删除的超时 时钟为 最后一个, 则 last_timer_raw 减 1, 加快查询速度
//		last_timer_raw_T1--;
//	if( handle == debugcnt && bDebug) ESTOP0; 	// 停止
//	T1funtimer[handle].state = TIMER_FREE; // 删除 即 设为 空闲
//
//	//----- 只 清除 35ms 队列 ---------------------------
//	for(handle=last_timer_raw_T1;handle>=6;handle--)
//	{
//		if(T1funtimer[handle].callback == T35msIdleRep ){ //T35msIdleRep
//			if(T1funtimer[handle].state != TIMER_FREE)
//			{
//				ESTOP0;
//				if(handle == last_timer_raw_T1) // 若删除的超时 时钟为 最后一个, 则 last_timer_raw 减 1, 加快查询速度
//					last_timer_raw_T1--;
//				T1funtimer[handle].state = TIMER_FREE; // 删除 即 设为 空闲
//				break;
//			}
//		}
//	}
//	return TIMER_NONE;
//}

//------------the end -------------
//------------the end -------------
//------------the end -------------
//------------the end -------------
//------------the end -------------
//------------the end -------------
//------------the end -------------
//------W------the end -------------
