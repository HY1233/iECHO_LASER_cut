
//2011年2月17 WYJ建
//#include "temp.h"
//#include "typedef_file.h"
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "DSP2833x_OSC.h"   // DSP2833x Examples Include File
#include <math.h>

#include "wyj_queue.h"
#include "Fpga_data.h"
#include "Motion_function.h"
#include "include\extern_virtual_main.h"
#include "Motion_cmd_fpga.h"

#include "XintForspi.h"
#include "CutIOdef.h"
#include "sc_function.h"
#include "ShowMessage.h"
#include "kory_COMMAND.h"
#include "KoryComm.h"

//---------------------------
#include  <os.h>
#include <bsp.h>

//---------------------------
int MoveToStartPoint(I32 AbsX,int *pCmd,F32 vel,F32 acc,int bTrans); // 移 动 到 目标 点

//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒
extern void SetSaveParaFlag();
extern bool SetAccVelProfile(I32 dtvel,F32 v0in,int bSacc,U32 accpps); // 激光时可以固定acc=2M.  vt=v0+dtvel; accdenom==halfdtvel,steps==1, acc==2M

//-----------------------
extern F32 Wfactor;
extern int ctrbit[];
extern F32 KDZ;
extern int bErrorSaved;	//出错 标志已保存标志;
extern int lastErrCode;
extern int MillType;
//extern struct SaccProfile PauseSacc;
extern TiDuVar_vel TiDu_Vt ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;

//-----------------------------
extern int GetPLCVersion();	// 取 PLC 版 本号
extern int WaitToCancel_Pause(int *pbreak,long); // 等 暂 停 键 及 取 消 键  , 不设置 灯
extern BOOL LineMoveTo3(BOOL bUVW,F32 Dx,F32 Dy,F32 Dz,bool bSacc,bool bEnPause,TiDuVar_vel *pTiDu);
extern bool SetClrOut(int Clrno,int bOn);	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)

extern void SetParaFresh();	// 设置 参数刷新标志, PC 同步参数用
extern int SetNoReadFgpa(int x);
extern int SimultaneUpDown(I32 absH1,I32 absH2,F32 vel1,F32 acc1);	// 2 高度同时 移动, 绝对 座标
extern F32 GetMinAcc(void);  // 取最
extern int WaitToPuseAndCancelKey(int,int *); // 等 暂 停 键 及 取 消 键

//---------------------------
extern int ConfirmMillStop();  // 非铣刀 则返回 成功
extern F32 Getufactor(void);
extern F32 GetZRotate(void);

extern F32 GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0);	//laser 整段s加速距离
extern int ZFMFunction(int bOn);	// 再覆膜 压下
extern void BKMSetHeadSocketHighByExpand(int Socketno); //use for BKM, headno=(1~4),socketno=(0~2), 取机头刀座高度 返回 units:0.01mm
extern void SetCurrentHeadHigh(F32 value); // 设当前落刀深度
extern void BKM_ManualAdjustHighDeal(U16 headno); // BKM 处理
extern 	bool	SelHeadProc(int x);	// 选中机头x
extern U32 CombinData(U16 *pPara,int cnt);
extern void SetHeadSocketRotateByExpand(int ); //use for BKM,
extern int FZ1motorOnOff(int bOn);		// 铺助板送料
extern int FZ1ParaSet(void);	//设置 FZ1 参数, 多 裁 周 边 功 能 � 定 , 员� (不能在 TSK_yield_TSK 中调用)
extern void ErrorChkSave(int nRet); // 保存出错码
extern BOOL DLineMove6_u(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand);
extern int IsIOCtr(int PenSocket,int SubIndex);  //电机控制  GetCtrModel_A, 取电机控制
extern I16 MotorPenMove(int SPx,int DownGrade);
extern I16 SecondH_sa_Move(I32 absH);	// 第 2 高度 移动, 绝对 座标
extern int GetFixHighComp(void);	// unit:0.01mm 取 固定 高度补偿值

//-------------------------------
//extern bool FreshParaFromMpara(BCutterParaInfo *p);
extern void GetDuiDaoCoorXY(F32 *X, F32 *Y,U16 *pPara);
//extern void GetDuiDaoCoorXY1(F32 *X, F32 *Y,U16 *pPara);
//extern void printftopc(int errorcode);	//	
extern void GetOrgAndSocketMaxOffset(F32 *X,f32 *Y);
//extern void printftopc_onlypc(int errorcode);	//	
extern 	int CutOverChk(F32 x,F32 y,F32 offsetx);  //pps
//extern F32 GetHEncoderFactor(int bHigh);
extern 	I32 GetZEncoderValue(void);
extern F32  CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0);
//extern int NormalManbite(F32 ddx,int bXmove,int bOrg,I32 *remx,I32 *remw);  // ddx为自动送料长度, bOrg = 1, 表 示 向 原 点 运 动
//extern int Glk_ReceiveMaterialsOnOff(int bOn);  // 启 动 收 料
extern  F32		GetMinDz(f32 zt);

//---------------------extern function 函数----------------------------------
extern int GetDtxy(I32 ANGLE,F32 len, F32 *dtx, F32 *dty);
// extern void ReadDspIO(void);
//extern int GetBladeNum(int SPx);
extern void OnOffVibration(int BladeNum,BOOL on,int *err);
//extern int MotorBladeUp(void);
extern bool SetMotorCtrl(int MotorNum,bool bSVON,bool bCDP, bool bPC,bool bRES);
extern bool Readencoder_Direct_W(void);
//extern void ShowMessageTip( char* message,int sort);
extern void ShowDspMessage(char *pS);
extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void ShowMessageA(char *str);
extern void ClearAllBarrier(void); //清 除 障 碍 物
extern I16 GetRotateAlarm(void); //检测 Rotate 警报
extern int ShowPauseCase(void); //显示暂停原因
extern void printf(const char * str);
extern int HighReset(int _mmSteps); //
extern I16 	AllPenUp();
extern F32 FtoINT(F32 x);

//---------------------函数----------------------------------
//f32 CaluclateMaxSAcc(f32 v0,f32 vt,f32 s);
I16 Step_ZReset(void);


//----------------数据--------------------------------------
extern int DintCnt;	//interrupt count
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern volatile int dspstatus;

extern int bNeedSavePara,bToEEprom;
extern int bEnterKey;
extern int bManualHighAdjust;	// 手动对刀 标志
//extern int bLianDong;
extern SPECIALPARA SpecialPara,SpecialPara_buf;

//------------------------------
//extern int	bTakeawayCnt;	//对刀器拿走信号
extern int 	bTakeaway;
extern int  bThereHead;
//extern 	bool 	bTransMaterial,bManbitting;
extern volatile int TSK_cnt;
extern U16 DSPnvac_set;
//extern U16  BKM_HeadNum;		// 机头选通号

//------------------------数据--------------------------------------
extern volatile struct FPGADATA_var FpgaDataBlock;  //编码器数据及FPGA出错码,FPGA送回的数据
extern volatile struct queue_vars 	QueueBlock;		 //发向FPGA的运动控制指令
extern volatile struct Motionvar_block		MotionVarBlock;	//,MotionVarBlock_bak,MotionVarBlock_bak1,MotionVarBlock_bak2,MotionVarBlock_bak3,MotionVarBlock_bak4,MotionVarBlock_bak5,MotionVarBlock_bak6,MotionVarBlock_bak7;	 //运动变量块
//extern  union	MotionCommandBlock_var	    MotionCmdTemplate;	 //运动命令结构体(不包括短格式命令)
//extern union	MotionShortCommandBlock_var sMotionCmdTemplate; //短命令结构体
extern F32 MotionTime;
extern F32 MotionDt;
extern volatile I32 Encoder1_last,Encoder2_last,Encoder3_last;
extern volatile I32 Encoder4_last,Encoder5_last,Encoder6_last;
extern volatile bool bFpgaFull; 	//用于无队列发送时与FPGA同步
extern volatile struct DSPIOstatus_var DspIOBlock;

//---------------------------------------------------------
//float   toolupspeed;
//float   tooldownspeed;
extern unsigned int MachineRdy;	//机器准备好标志
extern unsigned int bTest;			//测试
extern unsigned int bRealTime;		//实时
//extern bool	TimeEnable;

//----sk数据--------------------------------------
#define SKDEFAULTCHKPOINTX  10000
#define SKDEFAULTCHKPOINTY  10000



#define HOLESIZE			15 //30

//unsigned int HeadSelect;
//----以下变量-----以后不用---------
I32		ChkPointX,ChkPointY,bakChkPointX,bakChkPointY;
//U32		SKMaxHight[SOCKET_TOTAL_NUM];		//sk最大高度
//I32 	HStartPoint;	//高度起点
//-------------------------------

volatile bool    HightLock;   //高度锁定标志
volatile I16 HeadGroupValue;	//当前机头
volatile bool Zready;		//Z已就绪标志
static volatile long Zvalue;
volatile long HolePosition[HOLESIZE];
volatile int HoleCount;
volatile int bppos;
//SK报警信号
volatile int bBarrier;		//被遮挡标志
int bFastStop = 0;		// 快速停标志
extern int bBarrier1;
volatile int lastZols;
volatile int bIr = 0;	//障碍物
//volatile U16 RotateTime;
	
//#define wuyjtest(A,B,C,D) do{A=B;\
//B=C;C=D; }while(0)
extern int Glk_FZParaSet(int bKeepPressure);	//铺助板参数设定
extern void SPICLKLOW(void);
extern void SPIUNSELSB(void);

//------------------------------------------------
// 找到适合位置后再调用
//未开中断
//void InitialSKdata(void)
//{
//	ChkPointX = SKDEFAULTCHKPOINTX;
//	ChkPointY = SKDEFAULTCHKPOINTY;
//
//	//---------------------------
//	//wuyjtest(HightLock,Zvalue,bppos,HoleCount); //dkjfdkjld
//	HightLock = 0;
//	Zvalue = 0;
//	bppos = 0;		//传感器检测有或无, 1---检测有
//	HoleCount = 0;
//	HolePosition[0] = 0;
//	ReadDspIO();
//	DspIOBlock.X005 = 1;		// 刀 4 或 压 料 盘  抬起
//	DspIOBlock.X006 = 1;		// 红 光
//	DspIOBlock.X007 = 0;        //反吹关�
//	DspIOBlock.X008 = 0;		// SPI_CLK
//	DspIOBlock.X009 = 0;
//	DspIOBlock.X010 = 1;		//关 GLK_EOT and EOT 电振动刀
//	DspIOBlock.X011 = 1;		// Un Sel SPI
//	DspIOBlock.X012 = 0;
//	DspIOBlock.X013 = 1;		// DSP 关闭就绪信号
//	DspIOBlock.X014 = 0;
//	DspIOBlock.X015 = 0;	// EK -- x1, GLK--冰枪, 其它为--- 输入切换
//	DspIOBlock.X016 = 1;	//关走料辅助电机
//	DspIOBlock.X017 = 0;	//气阀抬起
//	DspIOBlock.X018 = 1;	//关主动转轮刀
//	DspIOBlock.X019 = 1;	//气泵(关闭)
//	DspIOBlock.X020 = 0;
//	DspIOBlock.X021 = 0;    // 铺助送料电机 方向
//	DspIOBlock.X022 = 1;  // ZFM 抬起
//	DspIOBlock.X023 = 1;  // Un Sel SPI
//	WriteDspIO();	//写入
//}

void SetFinish(int bFinish)
{
	if(bLowFinish)	 // 低电平表示完成
	{
		if(bFinish) bFinish = 0;
		else		bFinish = 1;
	}
	else
	{
		if(bFinish) bFinish = 1;
		else		bFinish = 0;
	}
	DspIOBlock.X014 = bFinish;
	WriteDspIO(); //写入
}
	

//反吹
int FanCuiOn(bool bOn) //1---反吹off,0---开
{
	
	//DspIOBlock.X007 = bOn;	//1---反吹off,0---禁止
	//WriteDspIO();	//写入
	return SUCCEED;
}


//-------取高度 pulse / encoder 的值-------------------
extern _HeadPara HeadParaBlock[4];
F32 GetEncoderFactor(int bHigh) // 复位 只能采用 选择值, 不能使用 CurrentSocketNo
{
	if(bHigh)	return HeadParaBlock[HeadGroupValue].HPtoEncoder;  // 必定为 1.0 ,Maxon为 -0.15
	else		return HeadParaBlock[HeadGroupValue].RPtoEncoder;	// Maxon = 2.0 其它为 1.0
}

//-------z快速复位用--------------------------
//z快速度复位准备
//返回值：TIMEOVER,GETHOME0,GETHOME1,REGETHOMEZ,TRANSPOSITION
//pzCode---位置值, bppos：1 ----无反射，0---反射
//volatile long HolePosition[HOLESIZE];
//volatile int HoleCount;
//-------------------------------------------------

//I16 GetHomeZ10(F32 *pzCode)
//{
//	bool ret = 0;
//	//F32  EncodeZfactor;
//
//	//F32 EncodeZfactor = GetHEncoderFactor(ISROTATEENCODER);
//	F32 EncodeZfactor = GetEncoderFactor(ISROTATEENCODER);
//	do{
//		Readencoder_Direct_W();
//		ret = GetMachineOls(AxisZ);	//检测
//		//10 holes check
//		if( lastZols != ret )  //0---1 or 1---0 valid
//		{
//			*pzCode = ((F32)GetZEncoderValue())*EncodeZfactor;
//			lastZols = ret;
//			if(ret) return GETHOME1;
//			else	return GETHOME0;
//		}
//		//lastZols = ret;
//	}while(bFpgaFull || (GetQueueLength()!=0));
//
//	return TRANSPOSITION;	//要求继续传送运动指令
//
//}

//-------z快速复位用--------------------------
//z快速度复位准备
//返回值：TIMEOVER,GETHOMEZ,REGETHOMEZ,TRANSPOSITION
//pzCode---位置值, bppos：1 ----检测有，0---觳馕�
//volatile long HolePosition[HOLESIZE];
//volatile int HoleCount;
//-------------------------------------------------




//检测是否有机头, SC 无条件有机有机头
bool IsThereHead(void)
{
	int x;
	if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE)/* || MachineModel == EK_MACHINE */|| bDisableHeadCheck)
		x = TRUE;
	else
		x = bThereHead;	//FALSE;	//XIN8;
	return x;

}
//检测是否有机头, SC 无条件有机有机头
bool IsThereHeadA(void)
{
	int x;
	if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE) /*|| MachineModel == EK_MACHINE*/ || bDisableHeadCheck)
		x = TRUE;
	else
		x = XIN8;	//FALSE;	//XIN8;
	return x;

}
extern int	bPsdsp[4];
//bool IsCheckerTakeAway(void) // 压住, 表示到位放好
//{
//	return !bTakeaway;	//拿起对刀器 0--->拿起,1--->放好
//}
bool IsSocketLipUp(void) // 盖子升
{
	return !bPsdsp[0];	//1--->压住, 表示到位放好 , 0---松开, 表示 换刀盖 关闭
}
bool IsSocketBodyUp(void)	// 刀槽 升起
{
	return bTakeaway;	//1--->压住, 表示到位放好 , 0---松开, 表示 换刀槽  关闭
	//return bPsdsp[0];	//1--->压住, 表示到位放好 , 0---松开, 表示 换刀槽 关闭
}

//----------取电机状态值-----------
//返回: 0--失败,1--成 功
//---------------------------------

bool SK_IsReady(void)
{
	if(!ReadyX)	return 0;
	if(!ReadyY)	return 0;
	if(!ReadyZ)	return 0;
	if(!ReadyU)	return 0;
	return 1;
}

//高度传感器初始化
void initializeHsensor(void)
{
	//For SK Hight Chk generate in4 interrupt
	EALLOW;
	GpioCtrlRegs.GPAMUX1.bit.GPIO3 = 0;  //Set as GPIO function
	GpioCtrlRegs.GPADIR.bit.GPIO3 = 0;	  //GPIO3 Inputs
    GpioCtrlRegs.GPAPUD.bit.GPIO3 = 0;   // Enable pull-up on GPIO3 

	GpioIntRegs.GPIOXINT2SEL.bit.GPIOSEL = 0x03;	// 对刀高度   选GPIO3为XINT2

	EDIS;
}

//-------------------------------------------------------------
//锁定所有电
//返回电机状态值
//BIT--RD1,BIT1--RD2,BIT3--RD3,BIT4--RD4, BIT位为1表示锁定成功
I16 SK_LockMotor(void)
{
	I16 MotorStatus = 0;
	SetFpgaDelay(200000); //200ms
	SetMotorCtrl(ALLMOTOR,0,0,0,0); //关所有电机
	DELAY_US(10000);	//10ms
	SetFpgaDelay(200000); //200ms
	SetMotorCtrl(ALLMOTOR,1,0,0,0); //开所有电机
	DELAY_US(10000);	//10ms
	if(ReadyX)	MotorStatus |= 0x01;
	if(ReadyY)	MotorStatus |= 0x02;
	if(ReadyZ)	MotorStatus |= 0x04;
	if(ReadyU)	MotorStatus |= 0x08;
	return MotorStatus;
}
//I16 EK_LockMotor(void)
//{
//	I16 MotorStatus = 0;
//	DELAY_US(10000);	//10ms
//	SetMotorCtrl(ALLMOTOR,1,0,0,0); //开所有电机
//	DELAY_US(10000);	//10ms
//	if(ReadyX)	MotorStatus |= 0x01;
//	if(ReadyY)	MotorStatus |= 0x02;
//	if(ReadyZ)	MotorStatus |= 0x04;
//	if(ReadyU)	MotorStatus |= 0x08;
//	return MotorStatus;
//}
//---------重新锁定电机-------------

extern int GetCmdTime(F32 t,F32 vx);		// int b10ms // 取 指 令 的 最 小 时 间
extern int GetCmdTimeAddSdec(F32 t);	// int b10ms // 取 指 令 的 最 小 时
//extern int Getddt(F32 *pddt,F32 dt,int n);  // 与 GetCmdTime 配合最大 可能出现 40ms 的指令 , 最小 3.3ms 指令
extern int 	CmdTime;
extern  int bMove6_u;// 禁止 队列  速度 检测
//-------------4轴插补函数-------------------------------
//4轴直线插补-Lacc,T型加速
extern F32 GetDistanceXYZ(F32 dx,F32 dy,F32 dz); 
extern F32 GetDistanceXY(F32 dx,F32 dy);
// 加入暂停, 但未加入 减速 停 程序 , use for Z U axis , not for X,Y 不适用
// MaxVel > v0 > vend , 抬 落 刀 专 用 , 只有 ta, 无 sa
//int cmdcnt = 300;
//I16  m4_tr_UpDown(F32 v0,F32 vend,I32 DistX, I32 DistY, I32 DistZ, I32 DistU, F32 MaxVel,F32 acc,bool bPause,int bnSetacc )
//{
//	i16 iRet;
//	volatile F32 Sxyz;   //长
//	F32 temp;
//	volatile F32 vmax;
//	volatile I32 Sadd,Syun,Sdec;
//	volatile F32 t;			//加减速时间 秒
//
//	int n,nRet;
//	float dt, kx,ky,kz,ku;
//	I32 x0,y0,z0,u0;	//
//	I32 xt,yt,zt,ut;	//
//	U32 ds;
//	I32 dels;
//	I32 sTargetX,sTargetY,sTargetZ,sTargetU;
//	F32 vx;
//	F32 mv0,mvt;
//	F32 dx,dy,dz,du;
//	int bEnAlarm = 1;	//(SocketHead(CurrentSocketNo) == DBLHMILLHEAD );	// 双高度 铣刀机头
//
//	//------------------------------------------------
//	if(MaxVel 	> MAbsMaxvel) 	{ ESTOP0; MaxVel = MAbsMaxvel;}
//	if(v0		> MaxVel ) 		{ ESTOP0; v0 = MaxVel;}  // because UpUpVel != Second upVel
//	if(vend 	> MaxVel) 		{ ESTOP0; vend = MaxVel;}
//
//	//-----------------------------------------------------
//	if(MaxVel < 50.0)
//	{
//		printf("\n\rHigh speed < 50hz!");
//		MaxVel = 50.0;
//	}
//	//4轴标志
//	Mdu = 0;
//	Mdv = 0;
//	Mdw = 0;
//
//	//------------------------直线运动------------------------------------------
//	//vLast = v0;	//MVxyz;
//
//	//目的座标,暂停时用
//	sTargetX = Absx + (I32)DistX;
//	sTargetY = Absy + (I32)DistY;
//	sTargetZ = Absz + (I32)DistZ;
//	sTargetU = Absu + (I32)DistU;
//	Sxyz = GetDistanceXYZ(DistX,DistY,DistZ/KDZ); //1.计
//	Sxyz = GetDistanceXY(Sxyz,DistU);	//Sxyz =(sqrt(((F32)DistX*(F32)DistX +(F32)DistY*(F32)DistY) + (F32)DistZ*(F32)DistZ + (F32)DistU*(F32)DistU ); 	//轴长
//	temp = Sxyz;	//不需要 * 4;
//
//	if(Sxyz < 1.0) 	goto xyzsucceed;		   //无距离则转
//	if(Sxyz < 4.0) {MotionDt = Sxyz/vend;	goto LastTimesLoop; } // 距离 太短 则  转 最 后 一 次 运 动
//	kx = (f32)DistX/Sxyz;
//	ky = (f32)DistY/Sxyz;
//	kz = (f32)DistZ/Sxyz;
//	ku = (f32)DistU/Sxyz;
//
//	//-----------两端速度 计 算 --------
//	Sadd = LinearCalculateDecDist(vend,v0,acc); // laser 取 两 端 等 速 度 距 离
//
//	temp = Sxyz - Sadd;
//	if(temp < 0.0)  //v0  太 大, acc  太 小, 需  重 算 acc , v0
//	{
//		temp = 0.0;
//		Sadd = Sxyz;
//		acc = CalCulateAcc_Tacc(Sxyz,v0,vend);  //laser calculate Tacc
//		if(acc > MaxMa)
//		{
//			acc = MaxMa;  //限最大加速
//			v0 = LinearCalculateVelocity(acc,Sxyz,vend); // laser
//		}
//	}
//	bMove6_u = 1;  // 禁止 队列  速度 检测
//	bMove6_u = 0;    // 允许 队列  速度 检测
//	vx = max(v0,vend);	// (v0 > vend) ? v0:vend;  // 取 最 大 值
//	//2.计算可以到达的最高速度
//	vmax = LinearCalculateVelocity(acc,temp/2.0,vx); //laser  T 加速
//   	if(vmax>MaxVel)	vmax = MaxVel;
//	if(v0 > vmax) 	{ ESTOP0; v0 = vmax;}
//	if(vend > vmax) { ESTOP0; vend = vmax;}
//	{
//		I32 dtvel = vmax - v0;
//
//		SetAccVelProfile(dtvel,v0,TACCMODE, acc); //laser  设为 Tacc  返回 SUCCEED,或  QUEUEOVER。
//		//SetLinearAcc(acc);
//		//SetSacc(0);		//选T加速
//	}
//
//	//---------v0 to vmax ---------
//	//. 计算三段速度距离
//	Sadd = LinearCalculateDecDist(vmax,v0,acc);		// laser
//	Sdec = LinearCalculateDecDist(vmax,vend,acc);	// laser
//	//if(Sadd < 10.0) {Sadd = 0.0; v0 = vmax;}
//
//	Syun = Sxyz - Sdec - Sadd;
//	if(Syun <10L)
//	{
//		if(Sdec > Sxyz)  Sdec += (int)(Syun/2.0);
//		Sadd = Sxyz - Sdec;
//		Syun = 0L;
//	}
//	//------------加速运动---------------------
//	mv0 = Mv0 = v0;
//    x0 = y0 = z0 = u0 = 0;
//    dels = 0;
//	if(Sadd == 0.0)  goto YunLoop; //无加速
//	// 计加速时间
//   	t = CalculateLinearacc_time(vmax,v0,acc); // laser
//	//运动
//    CmdTime = GetCmdTime(t); // 最小 5ms GetCmdTimeAddSdec
//    n = (int)(t*CmdTime); //6ms
//    if(n<1)  n=1;
//    dt = t/n;		//求单位时间
//	MotionDt = dt;	//运动时间
//
//    //运动
//   for( ;n>0;n--)
//   {
//	//--------- 加快响应速度 4 轴 插 补 -----------------
//	  nRet = GetAlarm();
//	  if(bEnAlarm && nRet != 0) return nRet;	//return ALMOREMEGENCY;
//
//	//---------------------------
//   	//求速度vt, 距离ds = v0*dt + a*dt*dt/2;
//      ds = (u32)( dt*mv0);
//      mvt = dt * acc; // * 10;	// 乘10倍
//      ds += (u32)(mvt * dt/2);
//	  mvt += mv0;			//速度
//      mv0 = mvt;
//
//	  if(ds < 1) ds = 1;
//      //求 dx,dy,dz
//      dels += ds;
//      xt = dels * kx;
//      yt = dels * ky;
//      zt = dels * kz;
//	  ut = dels * ku;
//      dx = xt-x0;
//      dy = yt-y0;
//      dz = zt-z0;
//	  du = ut-u0;
//      x0 = xt;
//      y0 = yt;
//      z0 = zt;
//	  u0 = ut;
//	  //MotionDt = dt;	//运动时间
//	  //移动
//	  if(DLineMove6_u(dx,dy,dz,du,0.0,0.0,mvt,1.0) != SUCCEED)  goto  queueover;// u 移动  返回
//	  //vLast = mvt;
//   }
//
//  //7.------- 匀速运动段----------------
//YunLoop:
//	mvt = Mv0 = vmax;
//   if(Syun >=1)
//   {
//		F32 tmp = 1.1/vmax;  //保
//
//		if((m_bStop  || m_Pause) && bPause) goto DecLoop;
//		t = (f32)Syun/mvt;	//匀速度时间
// 		CmdTime = GetCmdTime(t);
//  		n = (int)(t * CmdTime );  //5ms
//   		if(n<1)  n=1;
//   		dt = t/n;		//求单位时间
//		if(dt < tmp)
//		{
//			dt = tmp;
//			n = t/dt;
//			if(n<1) n = 1;
//			dt = t/n;
//		}
//		MotionDt = dt;	//运动时间
//		if(n > 10000)  // Only for debug
//		{
//			printf("\n Pen Up Error!");
//		}
//		tmp = Sadd + Syun;
//        for( ;n>0;n--)  // YUN
//        {
//			nRet = GetAlarm();
//			if(bEnAlarm && nRet != 0) return nRet;	//return ALMOREMEGENCY;
//			if((m_bStop  || m_Pause) && bPause) goto DecLoop;
//        	//求速度vt, 距离ds = v0*dt ;
//            ds = (u32)( dt*mvt);
// 		    if(ds < 1) ds = 1;
//           //求 dx,dy,dz
//		   if(n == 1) // 最后一次
//		   {
//			 if(Sdec == 0.0) break;// 无减速 , 最后一次 由 LastTimesLoop 完成
//			 else			dels = tmp; // 取匀速 最大长度
//		   }
//		   else
//           	dels += ds; // 加相对长度
//      	   xt = dels * kx;
//      	   yt = dels * ky;
//      	   zt = dels * kz;
//		   ut = dels * ku;
//           dx = xt-x0;
//           dy = yt-y0;
//           dz = zt-z0;
//		   du = ut-u0;
//           x0 = xt;
//           y0 = yt;
//           z0 = zt;
//		   u0 = ut;
//		   //移动
//	  	   if(DLineMove6_u(dx,dy,dz,du,0.0,0.0,mvt,1.0) != SUCCEED)  goto  queueover;// u 移动  返回
//	  	   //vLast = mvt;
//       }
//   }
//
//	//8.------- 减速运动段--To vend --------------
//DecLoop:
//	mv0 = Mv0 = vmax;
//	if(Sdec == 0.0)  goto LastTimesLoop; //转最后一次运动
//	// 计算加速时间
//   t = CalculateLinearacc_time(vmax,vend,acc);	// laser
//	//运动
//   CmdTime = GetCmdTime(t); // GetCmdTimeAddSdec 最小 5ms ,10ms , 30ms
//   n = (int)(t*CmdTime); //6ms
//   if(n<1)  n=1;
//   dt = t/n;		//求单位时间
//   MotionDt = dt;	//运动时间
//
//    //运动,减速
//   for( ;n>1;n--)  // DEC
//   {
//	//--------- 加快响应速度 4 轴 插 补 -----------------
//   	//求速度vt, 距离ds = v0*dt + a*dt*dt/2;
//      ds = (u32)( dt*mv0);
//      mvt = dt * acc; // * 10;	// 乘10倍
//      ds -= (u32)(mvt * dt/2);
//	  mvt = mv0 - mvt;			//速度
//      mv0 = mvt;
//
//	  if(ds < 1) ds = 1;
//      //求 dx,dy,dz
//      dels += ds;
//      xt = dels * kx;
//      yt = dels * ky;
//      zt = dels * kz;
//	  ut = dels * ku;
//      dx = xt-x0;
//      dy = yt-y0;
//      dz = zt-z0;
//	  du = ut-u0;
//      x0 = xt;
//      y0 = yt;
//      z0 = zt;
//	  u0 = ut;
//	  //MotionDt = dt;	//运动时间
//	  //移动
//	  if(DLineMove6_u(dx,dy,dz,du,0.0,0.0,mvt,1.0) != SUCCEED)  goto  queueover;// u 移动  返回
//	  //vLast = mvt;
//   }
////--------------------------------
//LastTimesLoop:
//   if((m_bStop  || m_Pause) && bPause)  goto PauseCancel; //若暂停或取消 只能放在此, 否则出错
//   //减速段的最后一次
//   mvt = vend;
//   dx = (I32)sTargetX - Absx;
//   dy = (I32)sTargetY - Absy;
//   dz = (I32)sTargetZ - Absz;
//   du = (I32)sTargetU - Absu;
//   if(dx || dy || dz || du)
//	if(DLineMove6_u(dx,dy,dz,du,0.0,0.0,mvt,1.0) != SUCCEED)  goto  queueover;// u 移动  返回
//   goto xyzsucceed;	//转出口
//
//queueover: //队列满
//	MachineRdy = 0;		//机器未准备好
//	return QUEUEOVER;
//PauseCancel:
//	return PAUSE;
//xyzsucceed:
//  	iRet =  SUCCEED;
//
////防振动
//	if(DistX == 0) xt = 0;
//	else		   xt = Mdirx;
//	if(DistY == 0) yt = 0;
//	else		   yt = Mdiry;
//	if(DistZ == 0) zt = 0;
//	else		   zt = Mdirz;
//	if(DistU == 0) ut = 0;
//	else		   ut = Mdiru;
//	if(MotionVarBlock.bSuppress )  suppress(xt,yt,zt,ut,0,0,0,0,0,0); //防振动
//	return iRet;
//
//
//}

I16	m4_ta_UpDow(F32 v0,F32 vend,I32 absx,I32 absy,I32 absz,I32 absu,f32 vel,f32 acc,bool bPause,int bnAcc) // ta 绝对座标
{
	return SUCCEED;
}

//I16	m4_start_ta_line4_noRange(F32 v0,F32 vend,I32 absx,I32 absy,I32 absz,I32 absu,f32 vel,f32 acc,bool bPause) // 绝对座标
//{
//	I32 xt,yt,zt,ut;
//	int nRet,nRet1;
//
//	nRet = nRet1 = SUCCEED;
//	xt = (I32)absx-Absx;
//	yt = (I32)absy-Absy;
//	zt = (I32)absz-Absz;	//GetMinDz(absz);
//	ut = (I32)absu-Absu;
//	if(xt == 0l && yt == 0l && zt == 0l && ut == 0l) return SUCCEED;
//	nRet = m4_tr_UpDown(v0,vend,xt,yt,zt,ut,vel,acc,bPause,SETACC) ; //m4_start_ta_line4_noRange
//	if(nRet1 != SUCCEED) return nRet1;
//	else				 return nRet;
//}

//---------------------高度测试------------------------------
// XIN4
extern int bNoReadFpga;
//int bHighStart = 0;
void StartHightChk(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	HightLock = 0;   

    PieCtrlRegs.PIEIER1.bit.INTx5 = 1;		//open HSensorchk
	bNoReadFpga = 1;		// disable read FPGA 

	EnableInterrupt;
}
void ClearHightLock(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	HightLock = 0;   
	EnableInterrupt;
}


void StopHightChk(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
//	bHighStart = 0;
    PieCtrlRegs.PIEIER1.bit.INTx5 = 0;		//close Hsensorchk
	bNoReadFpga = 0;		// enable read FPGA 
	//PieCtrlRegs.PIEIER1.bit.INTx7 = 1;      //open timer0 interrupt
	EnableInterrupt;
}
//#define EnTimer0InterruptStopHigh() StopHightChk() // 

//高度检测传感器中断程序
// XIN2  采用中断法

interrupt void HSensorChk_isr(void)  // XINT2
{
	//OSIntEnter();
	//volatile int i;
	//if(bHighStart)
	BSP_IntEn(BSP_INT_ID_INT1);	
	HightLock = 1;


//HSensorChk_endloop:
	// Acknowledge this interrupt to get more from group 1
	PieCtrlRegs.PIEACK.all = PIEACK_GROUP1; // PIEACK_GROUP12;	// PIEACK_GROUP1;
	//OSIntExit();
}



// /*

#define FINDHIGHLEVEL 1  //  挡住, 高电平, 或 压下 高电平  需 DEBUG, 未 调试

//extern void HighCheck_EOT(long tUs) // EOTBLADE,DRTBLADE
extern int EOTHighCheckTimer;

//int FindLockEot_Second(I32 du,F32 DownVt,F32 DownAcc) // 静态对刀 才用  bRealTime = 1
//{
//	int nRet;
//	int tt = DUIDAOSTARTTIME; // ExpandPara[58], 振动刀开启时间 ,防启不动
//	if(tt > 10) tt = 10;
//	if(tt < 0)	tt = 0;
//	tt += 5;
//	StartHightChk();
////	nRet = FindHighLock_EOT(50,du,DownVt,DownAcc,tt);
//	StopHightChk();
//	return nRet;
//}

int bNeedPhotoChk = 0;  // 需光电检测
int PhotoElecttricChk(void)	// 光电检测
{
	if(dspstatus == DSPIDLE)
	{
		StartHightChk();	// 开始检测
		//DELAY_US(10000);	// 10sm
		//StartHightChk();	// 开始检测
		bNeedPhotoChk = 1;
	}
	return SUCCEED;
}

void PhotoElecttricChk_Clr(void)
{
	if(dspstatus == DSPIDLE)
	{
		StopHightChk();
		bNeedPhotoChk = 0;
	}
}

//#define DUIDAOHIGH  300	// 129  // 129*0.8*2=206.4mm, 78*0.8*2=124.8mm
//注: UAXISFACTOR个pulse对应编码器1
F32 BrokeValue = 0.0;




//--------------------------------------
int	U8toInt16(U16 xx)  // 符号位扩展
{
	int highcomp,hibyte;
	
	highcomp = (xx & 0x0080);
	if(highcomp)  hibyte = 0xFF00;
	else		  hibyte = 0x0000;
	highcomp = (hibyte | (xx & 0x0FF));
	return highcomp;
}

void GetDuidaoDeeps(int milltype,F32 *PrincipalDeep,F32 *MaoshuaDeep)	// unit: 0.01mm
{
	switch(milltype)
	{
		case 4:	// 120 铣刀 头 , 2mm,10mm
			*PrincipalDeep 	= 6000.0;	// 对刀 深度
			*MaoshuaDeep 	= 9200.0;
			break;
		case 0:	// 1kw 铣刀 2mm,2mm 导程
			*PrincipalDeep 	= 2600.0;	// 对刀 深度
			*MaoshuaDeep 	= 4000.0;	//38.0;
			break;
		case 2: // 1.8kw,10mm,10mm 导 程
			*PrincipalDeep 	= 3200.0;	// 对刀 深度
			*MaoshuaDeep 	= 4500.0;	// 毛 刷
			break;
		default://1: 3.6kw 铣刀 10mm,10mm
			*PrincipalDeep 	= 3200.0;	// 对刀 深度
			*MaoshuaDeep 	= 7600.0;	//
			break;
	}
}


extern F32 STARTVEL;
//----- 对刀前 下到预落高度 处 -----------
int Adjust_preDown() // 自动对刀 高度预下落
{
	int nRet;
	F32 tmp 	= 3000.0;	  // 30mm pps
	F32 highpps = FtoINT(tmp *Ufactor);	// 43-16=29mm
	F32 vel 	= 10000.0*Ufactor;	// 6cm/s
	F32 acc 	= 100000.0;	// 加速度, 1M/ss
	nRet = m4_ta_UpDow(STARTVEL,STARTVEL,Absx,Absy,Absz,highpps,vel,acc,NOPAUSE,SETACC);	//Adjust_preDown //到位
	return nRet;
}

F32 GetCurrentToolDeep2Comp(void)	//取当前 刀具 对应的 高度2 值.  unit:0.01mm 取 固定 高度补偿值
{
	int BladeIndex;
	F32 deep2;
	if(CurrentSubIndex != 1) CurrentSubIndex = 0;  //CurrentSocketNo
	BladeIndex = m_Para.DesignPara.Socket_Info[HeadGroupValue].BladeIndex[CurrentSubIndex];
	deep2 = m_Para.DesignPara.Blade_Info[BladeIndex].downDeep2;	//units: 0.01mm  落刀深度补偿 2
	if( deep2 > 200.0)	deep2 = 200.0; // 限止 范围 +-2mm
	if( deep2 < -200.0)	deep2 = -200.0;
	return deep2;
}


//void GetDuiDaoCoor_01mm(F32 *px,F32 *py) // px,py --units: 0.1mm
//{
//	F32 X,Y;
//	GetDuiDaoCoorXY(&X,&Y,&m_Para.ExpandPara[20]); //unit:0.1mm 0,1 机头对刀点
//	if(bDualHighAdjust || TK3S_MACHINE) // TK3S_MACHINE, 两 边 对 刀  , 第 2 对刀点
//	{
//		int bladecnt = 2;
//		if((m_Para.ExpandPara[140] == 1)) 	bladecnt = 2; // 2+2 对刀  || TK3S_MACHINE
//		else								bladecnt = 1; // 1+1 对刀 1+3
//		if(HeadGroupValue >= bladecnt)  // 第 2 对 刀 点 单 位 为 mm
//		{
//			GetDuiDaoCoorXY(&X,&Y,&m_Para.ExpandPara[136]);  //unit:0.1mm , 2,3 第 2 对刀点
//		}
//	}
//	*px = X;
//	*py = Y;
//}



extern int bAutoHigh[] ;		// 需  对刀 找高度 , 自动手动都可以


extern bool ClrAllEncoder(void);
//-----------快速复位程序-------------------------
//rotate Quick reset check
//sensor only is 1 or 0,
//nStep 需执行的步骤
//pPx,pLastPx is encoder value
//pPos1,pPos2为镜面前后端孔边沿值指针
//返回: 回退，继续, 成功SUCCEED
//本程序分4步找到镜面的前后孔边沿位置
//-------------------------------------------------
#define		BIANYUANJULI	2200     //  by wuyuejie
//----------------------------------------
//10个脉冲程序
//bPos 表示正方向---逆时针方向
//extern bool SetSacc_f(U32 acc,U32 sacc_f);
extern bool SetSacc_Aadd_Dadd(I32 acc,F64 sacc_f,int bSaccfirst);
I16  SK_ZQuickReset(F32 *pPos1, F32 *pPos2,bool bPos, F32 MaxVel,F32 *plastpx )
{
	return SUCCEED;
}


//------------sk转刀次怀绦�-------------------
//#define PENCLOSE 0
extern int IsMotorCtr(int PenSocket,int SubIndex); // 查 询 当 前 是 否 为 电 机 升 降 方 式

void SetNoFpgaRead(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bNoReadFpga = 1;
	EnableInterrupt;
}

void ClearNoFpgaRead(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bNoReadFpga = 0;
	EnableInterrupt;
}


//------------sk转刀复位程序-------------------
//bool  SK_Z10QuickReset(void) // zPjiao z轴偏角, pps
//{
//	//int i;
//	int nRet;
//	int bRealTime_bak = bRealTime;
//	DELAY_US(20000);	//50ms
//	bRealTime = 0;
////	nRet = SK_Z10QuickReset_A();
//	WaitQueueEmpty(2000000);	//2s
//	DELAY_US(30000);	//10ms
//	bRealTime = bRealTime_bak;
//	if(IsThereHead()) 	return nRet;
//	else	{ printf("\n No head,SK_rotate Ignor!");			return SUCCEED;}
//
//}


//-------- 只对 ExpandPara[68],[69] 预定义的数有效, 因为上位机的原因----------
int CombinDataInt(U16 *pPara) // 自定义 的 绝对值 负数格式
{
	int tmp = CombinData(pPara,2); // 返回 无符号数
	if(tmp < 0) // 自定义 的 绝对值 负数格式
	{
		tmp &= 0x7fff;	// 去掉符号
		tmp = -tmp;
	} 
	return tmp;
}

I32 CombinData24(U16 *pPara) // 自定义 的 绝对值 负数格式
{
	//I32 xdata = 0;
	I32 tmp = CombinData(pPara,3); // 返回 无符号数
	if((tmp >= 0x00800000) || tmp < 0L)	// 自定义 的 绝对值 负数格式
	{
		tmp &= 0x7fffff;	//24 位 去 掉 最高位
		tmp = -tmp;
	} 
	return tmp;
}



//-----------------------------------------------------------------------
extern float Precision;
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);
extern void GetSocketOffset(int socket,int subindex,F32 * X, F32 *Y);
extern F32 GetHeadXMaxOffset(F32 *pMinx,F32 *pMaxx,F32 *pMiny,F32 *pMaxy);	// 取最大 X 距离 MachineOrgx
//-----------------------------------------------------------------------------
//送料函数
// 1. tms 压时间  AbsX 夹料点 , 料压时间已尬辽� 1s
// 2. distance 可小于 0 , 反向送料
// 3. 若 自 动 调 用 送 料 , , 否 则 � 点 可 能 出 错
// 4. 送 料 未 完 成, 由 于 报 警 � 出 则 不 能 从 断 点 开 始 切 割 ( 有 障 碍 物 不 会 出 送 料)
// 5. 报 警 退 出 � 要 人 工 干 预 才 能 退 出  (清�, 手动送料到位蟛拍芄ぷ�)
//bool TransMaterial_Drag_A(I32 AbsXpps, I32 distance,F32 Maxvel,F32 tms,int bPN)  // 拖 动  移动脉冲数
//{
//
//    bool ret,nCmd;
//	bool nRet;
//	F32  ExDisx1,ExDisx2,ExDisx1PPs,ExDisx2PPs,maxdis,minx,miny,maxx,maxy,minabsx,maxabsx,dx1,dy1; // 可多移动距离, units: 0.01mm
//	F32 acc,minabsXPPs,maxabsXPPs;
//	F32	ppsLen;
//	F32 tmp;
//	F32 dx;
//	//bool bPause;
//	F32 waitT;
//
//	//-----------------------------
//	if(distance == 0l)	return SUCCEED;	// 无送料长度 ,则返回
//	//------------------------------------
//	OnOffVibration(DRTBLADE,PENOFF,&nRet);
//    OnOffVibration(EOTBLADE,PENOFF,&nRet);
//    OnOffVibration(POTBLADE,PENOFF,&nRet);
//    OnOffVibration(MILLING,PENOFF,&nRet);
//	ShowDspMessage("Feeding ");
//	SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIAL,0,0);	//通知主机 TRANSMATERIAL
//	DELAY_US(10000);	//10ms
//
//	//--------------------------------
//	FZ1ParaSet();	// 设置送料速度
//	ExDisx1 = GetHeadXMaxOffset(&minx,&maxx,&miny,&maxy);	// units: 0.01mm
//	ExDisx2 = MachineOrgx;
//	if(ExDisx2 < 0.0)	ExDisx2 = 0.0;
//	GetSocketOffset(CurrentSocketNo,CurrentSubIndex,&dx1,&dy1); // 取当前刀具偏移量, units: 0.01mm
//	//--- 可多移 笔座相对偏移量---
//	minabsx = dx1 - maxx-1000;	// 多移 10mm 当前 - 最大值, 负 , 在原点前 ,units:0.01mm
//	maxabsx = PlotLength + (dx1 - minx);	// 最大座标为 尾座标 + 当前可移动距离(笔距)
//	//--- 原点 可多移距离, 只能在原点负才行,只改变最小值 ----------
//	minabsx -= ExDisx2; // 变为更负值
//    //--------------------------------
//	DspIOBlock.X017= 0;//抬气缸
//	DspIOBlock.X016= 1;//松电机 , 关闭走料辅助电机
//	DspIOBlock.X021= 0;	// 正方向 , 走料辅助电
//	WriteDspIO();
//	//-----------可以长一点送料----------
//
//	//----化为pps--范围 -----防送料撞边---ExDisx2 只允许向愦�------
//	ppsLen = PlotLength/100.0/Precision;	//units:pps	  //超缂觳�
//	ExDisx1PPs = ExDisx1/100.0/Precision;
//	ExDisx2PPs = ExDisx2/100.0/Precision;
//	maxdis = FtoINT(ppsLen+ExDisx1PPs+ExDisx2PPs);
//	minabsXPPs = FtoINT(minabsx/100.0/Precision);
//	maxabsXPPs = FtoINT(maxabsx/100.0/Precision);
//
//	//---加 nTranslateAddlen // units: 0.05mm----
//	{
//		int	nTranslateAddlen;
//		U16 *xPara = &m_Para.ExpandPara[68];  // 送料补偿  , 送料补偿
//		float compps;
//		nTranslateAddlen = CombinDataInt(xPara); //ExpandPara[68] 自定义 的 绝对值 负数格式
//		if(abs(nTranslateAddlen) > 1000)	// 1cm , 限最大范围 1cm
//		{
//			if(nTranslateAddlen > 0) nTranslateAddlen = 1000; // 1cm
//			else					 nTranslateAddlen = -1000;
//		}
//		compps = (float)nTranslateAddlen * 0.01;	// 化为 units:0.01mm -->1mm
//		compps = FtoINT(compps/Precision);
//		if(distance > 0)	distance += compps;		// 正 向 送 料
//		else				distance -= compps;
//	}
//	//限 distance , 送料长度
//	if(labs(distance) > maxdis) //走料  最大 长度
//	{
//		if(distance > 0)	distance = maxdis;
//		else				distance = -maxdis;
//	}
//	//限 AbsXpps  , 夹料点
//	if(distance > 0)	//送向原点, 正 向 送 料 ,夹料点 = (distance---ppslen)
//	{
//		if(AbsXpps < distance)		AbsXpps = distance;// 需重新计算 AbsX
//		if(AbsXpps > maxabsXPPs)	AbsXpps = maxabsXPPs;	// 超最大座标 则 定为最大 座标
//	}
//	else	//送向机尾, 反 向 送 料 ,夹料点 = (0---distance+ppslen)
//	{
//		tmp = maxabsXPPs + distance;  // 定位 最大夹料点
//		if(AbsXpps > tmp)			AbsXpps = tmp; 	// 最大夹料点位置
//		if(AbsXpps < minabsXPPs) 	AbsXpps = minabsXPPs;	// 最小夹料点位置
//	}
//
//	//--------------------------------------------------
//	if(distance < 0) 	// 定走料方向
//	{
//		DspIOBlock.X021= 1;	// 反方向 , 吡细ㄖ缁�
//		WriteDspIO();
//	}
//	//---------------------走到料点----------------------------
//	ret = MoveToStartPoint(AbsXpps,&nCmd,MachineUnCutting_Vel,500.0,0); // nCmd 等  GLK 用, 移 动 到 起 点, 中间有暂停, 与 取消 处理
//	if(ret != SUCCEED) goto EndTransferloop;	// 取消 则出口
//	WaitQueueEmpty(300000); //0.3s
//	DELAY_US(50000); //50ms
//
//	//------------送料运动----暂停不退出---------------------
//	if(bPN == 6)	// 只 送料
//	{
//		SetClrOut(2,1);	// 送料开始
//	}
//	else if(bPN == 7)	// 只收料
//	{
//		SetClrOut(3,1); // 收料开始
//	}
//	else if(bPN == 1 || bPN == 0)//
//	{  // 必须 马达动
//		SetClrOut(2,1);	// 送料开始
//		SetClrOut(3,1); // 收料开始
//	}
//
//	//-------------落压料气缸, 送料准备----------------
//	DspIOBlock.X017 = 1;//落气缸
//	WriteDspIO();
//	// 落 气 缸 时 间
//	waitT = 100000.0 * (m_Para.ExpandPara[59]&0x0F) ; //化 为 微 秒 , 最大1.6s
//	if(waitT <= 1.0) waitT = 200000.0;;	//0.2s
//	DELAY_US(waitT);	//(3000000); //3S
//
//	//-------------开反吹------------------------
//	DspIOBlock.X007= 1; 	// -开 反 吹 -- 反 吹 --
//	//DspIOBlock.X016= 0; //开启送料电机
//	WriteDspIO();
//	DELAY_US(20000); //20ms  0.3S
//	PumpControl(TRUE);	// 开 气 泵
//	// 反 吹 时 间
//	waitT = 100000.0 * ((YALIAODownTime>>4)&0x0F) ; //化为微秒
//	if(waitT <= 1.0) waitT = 100000.0;	//0.1s
//	DELAY_US(waitT);	//
//
//	//----------------------------
//	dx = -distance;
//	acc = m_Para.ExpandPara[227]*10;
//	if(acc < 100.0)	acc = 100.0; // 10cm/ss 0.001G
//	if(acc > 30000.0)	acc = 30000.0;
//	acc = acc/Precision;	//0.05G
//	if(acc < GetMinAcc())
//		acc = GetMinAcc();
//
//	//-------- 压料走 , 送料 -----------
//	ret = MoveToStartPoint(Absx+dx,&nCmd,Maxvel,acc,1); // 压料走, nCmd 等气压 GLK 用, 移 动 到 起 点, 中间有暂停, 与 取消 处理
//
//	//-------------------------------
//EndTransferloop:
//	{  // 必须 马达 停
//		if(bPN == 6)	// 只 送料
//		{
//			SetClrOut(2,0);	// 送料结束
//		}
//		else if(bPN == 7)	// 只收料
//		{
//			SetClrOut(3,0); // 收料结束
//		}
//		else if(bPN == 1 || bPN == 0)// 同时开始
//		{  // 必须 马达动
//			SetClrOut(2,0);	// 送料 结束
//			SetClrOut(3,0); // 收料 结束
//		}
//	}
//
//	//---------------tms 带来 TransT , 完成后压料时间 -----------------
//	WaitQueueEmpty(1000000);  // 等指令执行完成
//	if(m_Para.ExpandPara[221] == 0)	// 先关反吹, 后 抬气缸
//	{
//		//------ 关反吹 及 等待 ------------
//		DspIOBlock.X007 = 0; // 禁 止 反 吹  , 变为 吸气
//		WriteDspIO();
//		if(tms < 100.0) tms = 100.0;	//只少 100ms
//		DELAY_US((long)(1000.0*tms));	//(3000000); //3S
//		//----- 抬气缸 后 等待时间 ---------
//		DspIOBlock.X017 = 0;//抬气缸
//		WriteDspIO();
//		tms = m_Para.ExpandPara[220] ;  // 气缸抬起时间
//		tms *= 50000.0;	// unit:50ms-->us
//		tms += 100000.0; // 0.1s
//		DELAY_US(tms); //
//	}
//	else // 先 抬气缸, 后 关反吹
//	{
//		F32 tms1=tms;
//		//----- 抬气缸 及 等待  ---------
//		DspIOBlock.X017 = 0;//抬气缸
//		WriteDspIO();
//		tms = m_Para.ExpandPara[220] ;  // 气缸抬起时间
//		tms *= 50000.0;	// unit:50ms-->us
//		tms += 100000.0; // 0.1s
//		DELAY_US(tms); //
//		//----- 关 反 吹 及等待  ----
//		tms = tms1;
//		DspIOBlock.X007 = 0; // 禁 止 反 吹  , 变为 吸气
//		WriteDspIO();
//		if(tms < 100.0) tms = 100.0;	//只少 100ms
//		DELAY_US((long)(1000.0*tms));	//(3000000); //3S
//	}
//
////----显示返回值---------------------
//	nRet = ret;
//	if(ret == SUCCEED)
//		SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIALFINISH,0,0); // 通知主机
//	if(nRet == SUCCEED)
//	{
//		if(dspstatus == DSPCUTTING)	ShowDspMessage("Cutting" );
//		else						ShowDspMessage("Feeding finished" );
//	}
//	else							ShowDspMessage("Feeding cancel" );
//
//	return nRet;
//
//}
extern int WritePLCTransLen_Vel(U16 Lenmm,U16 Velmms);
extern int Socket4OnOff(int bOn);  // 0 升压料, 1 落压料
extern int GetPLCStatus(long *pval);	// 读 PLC 状态 , 送料用
extern int SendPLCTransStart(); // 通知 PLC 送料开始
extern int SendPLCRevTransStart(); // 通知 PLC 送料开始
extern int SendPLCTransFinsh(); // 通知 PLC 送料开始
extern F32 ConvertParkXtoOffsetPPs(F32 ParkAbsX_01mm);	// 将 park 点绝对位置 换算成 相对值, 单位从 0.01mm->pps

int GetPLCAlarm_FromVal(long val) // 从 PLC 返回 值 取 警报值
{
	int alarmx;
	alarmx = val & 0x001F;
	if(alarmx){ // 有错误
		if(alarmx & 0x01)		return ALMOREMEGENCY; //// bit0 PLC 急停 0x0D, EMGALM=0x4A;
		else if(alarmx & 0x02)	return LESSMATERIALALARM; //	0xC8	// 无料告警
		else if(alarmx & 0x08)	return RAISPLATFORMALARM; //	0xC6	// 升降台电机告警
		else if(alarmx & 0x04)	return MATERIALTOOHIGH;	//		0xC7	// 物料过高告警
		else if(alarmx & 0x10)	return WAITPLCRDY; //PLC 未 就 绪
	}
	return SUCCEED;

}

int GetPLCAlarm()	// 取 PLC 报警信号
{
	int nRet;
	long val;
	nRet = GetPLCStatus(&val);
	if(nRet != SUCCEED) return nRet;
	nRet = GetPLCAlarm_FromVal(val); // 从 PLC 返回 值 取 警报值
	return nRet;
}

//---------------------------------- 
void preTransMaterial() // PK2 送料 预处理
{
	int nRet;
	OnOffVibration(DRTBLADE,PENOFF,&nRet);  
    OnOffVibration(EOTBLADE,PENOFF,&nRet); 
    OnOffVibration(POTBLADE,PENOFF,&nRet);
    OnOffVibration(MILLING,PENOFF,&nRet);
	ShowDspMessage("Feeding ");
	SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIAL,0,0);	//通知主机 TRANSMATERIAL
	//DELAY_US(10000);	//10ms
}

int GetPLCIOStatus(long val)
{
	int pstatus = (val & 0xFF00)>>8;
	return pstatus;
}

int GetLBJ_Finish( int *bFinish,int *bAlarm)  // PLC 报警 则 bAlarm 返回 报警值
{
	long val;
	int statusx;
	int nRet;
	// bit0: 就绪
	// bit1: 送料完成
	// bit2: 平台复位完成信号
	// bit3: 平台气缸抬起完成信号
	// bit4: 平台暂停状态
	*bAlarm = SUCCEED;
	nRet = GetPLCStatus(&val);
	if(nRet != SUCCEED) return nRet;
	nRet = GetPLCAlarm_FromVal(val); // 从 PLC 返回 值 取 警报值
	*bAlarm = nRet;
	if(nRet != SUCCEED) return nRet;
	statusx = GetPLCIOStatus(val);	// 从 val 中取 状态 值
	*bFinish = (statusx & 0x02); // 送料 完成
	return nRet;
}

extern int SendPLCTransStop(); //  拉布机: 送料 取消  PK2: 送料 取消
extern int SendPLCTransPause();
extern int LBJ_Pause_start();

//----------------------------------------------
int LBJ_TransMaterial(I32 AbsXpps, I32 distancepps,F32 Maxvel,F32 tms,int bPN,F32 PnWaitTime) // 接布 机   送料
{

	int retIO ;
	int nRet,bPause;
	F32 distance;
	U16 Len_mm,Vel_mms;
	int balarm,cnt;


	//-----------送料预处理----------------
	preTransMaterial(); // 送料预处理
	if(distancepps == 0L) return SUCCEED;

	//--------送料台检测 ------------------
STATESchkloop:
	nRet = GetPLCAlarm();  // PLC 未就绪 ， 急停， PLC 电机出错
	if(nRet != SUCCEED)	{
		if(nRet == WAITPLCRDY) {// 等待
			nRet = WaitToPuseAndCancelKey(WAITPLCRDY,0);	 // 送料 等待 报警  , 闪 红灯
			if(nRet != CANCEL) goto STATESchkloop;
		}
		return nRet;	// 送料出错
	}
	//------ 为送料准备 --------------
	DspIOBlock.X017= 0;	//抬气缸 压 料
	DspIOBlock.X007= 1;	// -开 反 吹 -- 反 吹 --
	if(distancepps > 0L) DspIOBlock.X021= 0;	// 正方向 , 走料辅助电
	else				 DspIOBlock.X021= 1;	// 反方向
	WriteDspIO();
	DELAY_US(50000);	//50ms

	//-------------开 气 泵  ------------------------
	//PumpControl(TRUE);	// 

	//------------ 送 料长 度 与速度 ----------
	distance = distancepps;
	//---加 nTranslateAddlen // units: 0.05mm----
	{
		int	nTranslateAddlen;
		U16 *xPara = &m_Para.ExpandPara[68];  // 送料补偿  , 送料补偿
		float compps;
		nTranslateAddlen = CombinDataInt(xPara); //ExpandPara[68] 自定义 的 绝对值 负数格式
		if(abs(nTranslateAddlen) > 1000)	// 1cm , 限最大范围 1cm
		{
			if(nTranslateAddlen > 0) nTranslateAddlen = 1000; // 1cm
			else					 nTranslateAddlen = -1000;
		}
		compps = (float)nTranslateAddlen * 0.01;	// 化为 units:0.01mm -->1mm
		compps = FtoINT(compps/Precision);
		if(distance > 0)	distance += compps;		// 正 向 送 料
		else				distance -= compps;
	}
	//------------设置 送料 长度 速度----------------------
	Len_mm	= fabs(FtoINT(distance * Precision));	// unit: mm
	Vel_mms = fabs(FtoINT(Maxvel * Precision));  	//unit: mm/s
	nRet = WritePLCTransLen_Vel(Len_mm,Vel_mms);
	if(nRet != SUCCEED)	goto FinishOut_loop;	// 同步未成功 则出错


	//------ 启动 送料 --------------
	if(distance > 0)	nRet = SendPLCTransStart();		// 正 向  送料开始
	else				nRet = SendPLCRevTransStart();		// 反 向  送料开始
	if(nRet != SUCCEED)	goto FinishOut_loop;	// 同步未成功 则出错

	//------ 等 待 完成 ------------
	retIO = 0;	// 防止 退出
	bPause = 0;
	do{
		nRet = WaitToCancel_Pause(&retIO,200L);	// 等待 stop,pause,cancle 键 200ms
		switch(nRet)
		{
			case TIMEOVERFLOW: // �
				break;
			case CANCEL:	// 取消
				SendPLCTransStop();	// 取消
				goto FinishOut_loop; // 出口
			case PAUSE:
				if(!bPause)	{ SendPLCTransPause();	bPause = 1; }	// 暂停
				else		{ LBJ_Pause_start();	bPause = 0; } // 继续
				break;
			default:
				break;
		}
		if(nRet == SUCCEED) break;	// 正常 退出
		nRet = GetLBJ_Finish(&retIO,&balarm);  // 读 送 料  完成 信号
		if(balarm != SUCCEED) { nRet = balarm; break; } // 报警 退出
		if(nRet != SUCCEED) cnt++;
		else				cnt = 0;
		if(cnt >= 10)	break;	// 连续 10 次 （2s) 读 PLC 出错 则退出
	}while(1);
	//------ 完成 后, 关反吹 及 等待 收尾 工作 ---------
FinishOut_loop:
	DspIOBlock.X007 = 0; // 禁 止 反 吹  , 变为 吸气
	WriteDspIO();
	if(tms < 100.0) tms = 100.0;	//只少 100ms
	DELAY_US((long)(1000.0*tms));	//(3000000); //3S

//----显示返回值---------------------
	if(nRet == SUCCEED) 
		SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIALFINISH,0,0); // 通知主机
	if(nRet == SUCCEED)
	{
		if(dspstatus == DSPCUTTING)	ShowDspMessage("Cutting" );
		else						ShowDspMessage("Feeding finished" );
	}
	else							ShowDspMessage("Feeding cancel" );

	return nRet; 
}

//---------------------------
int bMR_end = 1;	// 收料 结束 标志
I16 MReceiveHandler = -1;
timeCallback_x MReceiveHandler_callback;
//void MaterialReceiveEndSet( )
//{
//	bMR_end = 1;
//	DspIOBlock.X016= 1;// 关闭走料辅助电机
//	WriteDspIO();
//	MDelAlarm(MReceiveHandler,MReceiveHandler_callback);	// 清除 定时器
//}
//-----------------------------------
//F32 PK2ReceiveMaterial(int bRevDir,int bFilePn) // PK2 收料 , bFilePn 文件 中 的 PN 引起 ， 需 同步 送料
//{
//	F32 waitT;
//	int bbk = dspstatus;
//
//	dspstatus = DSPTRANSMATERIAL;	// 送料状态
//    //--------------------------------
//	DspIOBlock.X017= 0;			//抬气缸 压 料
//	DspIOBlock.X016= 1;			// 关闭走料辅助电机
//	DspIOBlock.X021= bRevDir;	// 0 正方向 ,1--反方向 。 走料辅助电
//	WriteDspIO();
//	DELAY_US(50000);	//50ms
//	//-------- 收料 -----------
//	DspIOBlock.X007= 1;	// -开 反 吹 -- 反 吹 --
//	DspIOBlock.X016= 0;// 开启走料辅助电机
//	WriteDspIO();
//	waitT = m_Para.ExpandPara[208]; // unit:0.1s
//	waitT *= 100.0;	// 0.1s-->ms
//	if(bFilePn) { MReceiveHandler = MSetAlarm(MaterialReceiveEndSet,waitT,0,&MReceiveHandler_callback);	// 设 结束 标志
//	}else {
//		DELAY_US(waitT*1000.0);
//		DspIOBlock.X007= 0;	// -关 反 吹 -- 开吸气 --
//		DspIOBlock.X016= 1;// 关闭走料辅助电机
//		WriteDspIO();
//		DELAY_US(50000);	//50ms
//		waitT = 0.0;
//	}
//	//-------恢复状态-------------
//	dspstatus = bbk;
//	return waitT;	// 返回 0 us
//}



F32 GetParkPos_01mm()	// 取停靠点位置 , 未设置时则设置 800mm
{
	float x;
	x = CombinDataInt(&m_Para.ExpandPara[209]); // unit:0.1mm
	x *= 10;	// 0.1mm-->0.01mm;
	return x;
}

//-------------------------------------------------------------------
//int PK2_TransMaterial(I32 AbsX, I32 distancepps,F32 Maxvel,F32 tms,int bPN,F32 PnWaitTime) // PK2  送料
//{
//
//    bool ret,nCmd;
//	bool nRet;
//	F32 acc,maxabsXPPs;
//	F32 dx;
//	F32 offsetXpps;
//	F32 waitT,waitX,waitms;
//	F32 d4mm;
//	int waitcnt;
//
//	//-----------送料预处理----------------
//	preTransMaterial(); // 送料预处理
//
//	//--------送料台检测 ------------------
//STATESchkloop:
//	nRet = GetPLCAlarm();
//	if(nRet != SUCCEED)	{
//		if(nRet == WAITPLCRDY) {// 等待
//			nRet = WaitToPuseAndCancelKey(WAITPLCRDY,0);	 // 送料 等待 报警  , 闪 红灯
//			if(nRet != CANCEL) goto STATESchkloop;
//		}
//		return nRet;	// 送料出错
//	}
//	nRet = SendPLCTransStart();		// 同步 PLC , 送料开始
//	if(nRet != SUCCEED)	return nRet;	// 同步未成功 则出错
//
//	//------ 为送料准备 --------------
//	DspIOBlock.X017= 0;	//抬气缸 压 料
//	DspIOBlock.X007= 1;	// -开 反 吹 -- 反 吹 --
//	WriteDspIO();
//	DELAY_US(50000);	//50ms
//	waitms = 50.0;	// 50ms
//	//---------------------走到 夹 料点----------------------------
//	offsetXpps = ConvertParkXtoOffsetPPs(GetParkPos_01mm());
//	AbsX = offsetXpps + Absx;	// 化为绝对座标
//	ret = MoveToStartPoint(AbsX,&nCmd,MachineUnCutting_Vel,500.0,0); // nCmd 返回用. 用于 等气压 GLK 用, 此处无用. 移 动 到 起 点, 中间有暂停, 与 取消 处理
//	if(ret != SUCCEED) goto EndTransferloop;	// 取消 则出口
//	WaitQueueEmpty(300000); //0.3s
//	DELAY_US(50000); //50ms
//	waitms += 50.0;
//	//------修改  送 料 距离-------------------
//	AbsX = GetParkPos_01mm()/100.0/Precision;
//	maxabsXPPs = AbsX;
//	distancepps = labs(distancepps);
//	if(distancepps> maxabsXPPs)	distancepps = maxabsXPPs;
//
//
//	//-------------落压料气缸, 送料准备----------------
//	Socket4OnOff(1);	// 	DspIOBlock.X005 = 0;开吸气
//	DELAY_US(50000);	// 50ms
//	DspIOBlock.X007= 1; 	// -开 反 吹 -- 反 吹 --
//	// ---落 气 缸  ---
//	DspIOBlock.X017 = 1;//落气缸
//	WriteDspIO();
//	waitT = m_Para.ExpandPara[206] ; //50ms
//	if(waitT <= 1.0) waitT = 1.0;	// 50ms = 0.05s
//	waitT *= 50000;	// unit:50ms-->us
//	DELAY_US(waitT);	//(3000000); //3S
//	waitms += waitT/1000.0;
//	//----------  抬压料气缸 -----------
//	DspIOBlock.X017 = 0;//抬气缸
//	WriteDspIO();
//	// 抬 气 缸 时 间
//	waitT = m_Para.ExpandPara[207] ; //50ms
//	if(waitT <= 1.0) waitT = 1;	// 50ms = 0.05s
//	waitT *= 50000;	// unit:50ms-->us
//	DELAY_US(waitT/2);
//	waitms += waitT/1000.0;
//	//------ 加速度 ------
//	acc = m_Para.ExpandPara[227]*10;
//	if(acc < 100.0)	acc = 100.0; // 10cm/ss 0.001G
//	if(acc > 30000.0)	acc = 3000.0;
//	acc = acc/Precision;	//0.05G
//	if(acc < GetMinAcc())
//		acc = GetMinAcc();
//	//------ 再走 4mm 加抖动 ------
//	d4mm = m_Para.ExpandPara[211]*0.1; // unit: 0.1mm--> mm 后退距离
//	d4mm = FtoINT(d4mm/Precision);
//	if(d4mm)
//		ret = MoveToStartPoint(Absx+d4mm,&nCmd,Maxvel,acc,0); // 走料, 0-- 不开辅助电机 , nCmd 等气压 GLK 用, 移 动 到 起 点, 中间有暂停, 与 ∠� 处理
//	DELAY_US(waitT/2);
//
//	//---------准备 走料------------
//	waitX = PnWaitTime - waitms;
//	if(waitX < 10.0 && !bMR_end)  ESTOP0;	// ERROR  等 待时间 出错
//	if(waitX < 2.0) waitcnt = 1;
//	else			waitcnt = FtoINT(waitX/2.0);
//	//----- 等 待 收 料 结束 ----------
//	while(!bMR_end){
//		DELAY_US(2000.0);	// 2ms
//		waitcnt--;
//		if(!waitcnt ) break;
//	}
//	//----- 收 料 未 结 束 处理  --------
//	if(!bMR_end)	{ // 未 结 束 处理
//		ESTOP0;
//		DspIOBlock.X016= 1;// 关闭走料辅助电机
//		WriteDspIO();
//		DELAY_US(50000);	//50ms
//	}
//	//--------- 走料------------
//	dx = -distancepps-d4mm;
//	ret = MoveToStartPoint(Absx+dx,&nCmd,Maxvel,acc,0); // 走料, 0-- 不开辅助电机 , nCmd 等气压 GLK 用, 移 动 到 起 点, 中间有暂停, 与 ∠� 处理
//
//	//-------------------------------
//EndTransferloop:
//	//---------------tms 带来 TransT , 完成后压料时间 -----------------
//	WaitQueueEmpty(1000000);  // 等指令执行完成
//	// ---落 气 缸  ---
////	waitT = 100000.0 * (m_Para.ExpandPara[59]&0x0F) ; //化 为 微 秒 , 最大1.6s
////	if(waitT <= 1.0) waitT = 200000.0;;	//0.2s
//	DspIOBlock.X017 = 1;//落气缸
//	WriteDspIO();
//	waitT = m_Para.ExpandPara[206] ; //50ms
//	if(waitT <= 1.0) waitT = 1.0;	// 50ms = 0.05s
//	waitT *= 50000;	// unit:50ms-->us
//	DELAY_US(waitT);	//(3000000); //3S
//	//------- 禁止反吹 ---------
//	DspIOBlock.X007= 0; 	// -关 反 吹 -- 反 吹 --
//	WriteDspIO();
//	DELAY_US(50000);	// 50MS
//	//------- 关吸气----------
//	Socket4OnOff(0);	// 	关吸气DspIOBlock.X005 = 1;
//	DELAY_US(50000);	// 50ms
//	//----- 抬气缸 后 等待时间 ---------
//	DspIOBlock.X017 = 0;//抬气缸
//	WriteDspIO();
//	tms = m_Para.ExpandPara[220] ;  // 气缸抬起时间
//	tms *= 50000.0;	// unit:50ms-->us
//	tms += 100000.0; // 0.1s
//	DELAY_US(tms); //
//
////------ 移到切割范围 内 -----------
//	if(ret == SUCCEED && Absx < 0)
//		ret = MoveToStartPoint(0L,&nCmd,Maxvel,acc,0); // 移动, 0-- 不开辅助电机 , nCmd 等气压 GLK 用, 移 动 到 起 点, 中间有暂停, 与 ∠� 处理
//
////----显示返回值---------------------
//
//	nRet = ret;
//	if(ret == SUCCEED)
//		SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIALFINISH,0,0); // 通知主机
//	if(nRet == SUCCEED)
//	{
//		if(dspstatus == DSPCUTTING)	ShowDspMessage("Cutting" );
//		else						ShowDspMessage("Feeding finished" );
//	}
//	else							ShowDspMessage("Feeding cancel" );
//	//---------------------------------
//	 SendPLCTransFinsh();		// 同步 PLC , 送料 结束
//
//	return nRet;
//
//}
extern int IsThereLBJ(); // 有拉布机 吗
extern int LBJ_Cylinder_Up(); // 拉布机: 气 缸 抬   PK2: 平台上升,

//bool TransMaterial_Drag(I32 AbsX, I32 distancepps,F32 Maxvel,F32 tms,int bPN)  // 拖 动  移动脉冲数
//{
//	int bbk = dspstatus;
//	int nRet = SUCCEED;
//	F32 ppsLen,waitTime;
//
//	dspstatus = DSPTRANSMATERIAL;	// 送料状态
//
//	//-------------------------------------
////	if(	MachineModel == PK2_MACHINE){ // PK2 送料, 采用 送料ㄖ缁�, 电机定时送料
////		if(bPN) {//  == 7需收料
////			bMR_end = 0;
////			waitTime = PK2ReceiveMaterial(0,1); // 收料 , 返回 等 待时间 ms
////		}
////		nRet = PK2_TransMaterial(AbsX,distancepps,Maxvel,tms,bPN,waitTime);
////		//---- 结尾 清理 ， 可能 收料 未结束 -----
////		DspIOBlock.X007= 0;	// -关 反 吹 -- 开吸气 --
////		DspIOBlock.X016= 1;// 关闭走细ㄖ缁�
////		WriteDspIO();
////		//----- 恢复 状态 -------------
////		dspstatus = bbk;	// 恢复状态
////		return nRet;
////	}
//	//--------- 485 方式 送 料 ----------
//	waitTime = 0.0;
//	if(IS485COMMOD)	{// 485 方式 通信
//		if(m_Para.ExpandPara[213] == 0)  // 自动 检测
//			GetPLCVersion();	// 取 PLC 版 本号, 验证 并 设 ExpandPara[213]
//		if(m_Para.ExpandPara[213] == 1) {	// 拉布机 送料
//			nRet = LBJ_TransMaterial(AbsX,distancepps,Maxvel,tms,bPN,waitTime);// 拉布机 送料
//			dspstatus = bbk;	// 恢复状态
//			return nRet;
//		}
//		//-- 有 拉 布机 则 使 之 不工作 --------
//		if(IsThereLBJ()) LBJ_Cylinder_Up();	// 有拉布机 则 抬 气 缸
//	}
//	//------- 其它机型 送料 ----------
//	ppsLen = FtoINT(PlotLength/100.0/Precision);	//units:pps	  //超界检测
//	nRet = TransMaterial_Drag_A(AbsX,distancepps,Maxvel,tms,bPN);
//	if(nRet == CANCEL || nRet == SUCCEED) // 移到切割范围内
//	{
//		if(Absx < 0)	// < 0 需移到 原
//			MoveTo(0.0,Absy,MachineUnCutting_Vel,MachineEmpty_acc,0); // Z 不动
//		if(Absx > ppsLen) // 回到 最大 座标处
//			MoveTo(ppsLen,Absy,MachineUnCutting_Vel,MachineEmpty_acc,0);// Z 不动
//	}
//	dspstatus = bbk;	// 恢复状态
//	return nRet;
//}
//--------------------------------------------------
extern int	IsReachVacPress(U16 targetvac,int bDown);  // 气压是否�
extern void ShowErrorMessage(int ErrorCode); // 显 示 出 � 信 息
extern int FuMoTimer;
extern int  AlarmStatus;	//报警记录
//--------------------------------------------------------
int NegPressureAlarm_WiatOnce(void)	//  负 压 太 高, 则 报 警 并 等 取 消 或 暂 停 键,  循 环 一次
{
	if(!IsReachVacPress(m_Para.ExpandPara[71],1) && !IsReachVacPress(80,1))		// 未 下 降 到 保 持  空 压 10;
	{ 
		ShowErrorMessage(PRESSURETOOHIGH);	//保 存 负 压 太 大 状 态 ,显 示 出 错 信 息   to LCD
		WaitToPuseAndCancelKey(PRESSURETOOHIGH,0); 	// 保 存 负 压 太 大 状 态 ,等 待 暂 停 键 可 取 消 键
		return    1;	// 气 压 太 高
	}
	else	return 0;  // 负 气 压 正 常
} 

void NegPressureAlarm_WiatDown(void)	// 负 压 太 高, 则 报 � 并 等 取 消 或 暂 停 键, 死 循 环
{ 
	int nRet = 1;
	while(nRet)	// 死 循 环
	{
		nRet = NegPressureAlarm_WiatOnce();	//  负 压 太 高, 则 报 警 并 等 取 消 或 暂 停 键,  循 环 一次
		DELAY_US(10000);	// 10ms
	}
}

extern F32 GetPlotLengthPPs();
//-----------------------------------------------------------
 // 电 机 主 动 送 料 ( 自动送料---不 能 设 为 DSPMANBITE 状 态 , 否则受手动键响应 自动)
// Only use in GLK,  Because IsMotorTransMaterials is zero in other model machine 
bool TransMaterial_Motor_A(I32 AbsX, I32 distance,F32 Maxvel,F32 tms,int nCmd)  // distance--》长度，unit:pps 窗 ,  电 机 主 动 送 料
{
	return SUCCEED;
}

//{ // 只 在 自 动 控 制 切 割 � 使 用  , 手 动 不 用
//
//    bool ret, nRet,bPause;
//	F32 ppsLen,tmp,waitT;
//	F32 dx;
//	CPU_SR_ALLOC();
//	I32 remx=0L,remw=0L;
//	//-----------------------------
//	if(distance == 0l)	return SUCCEED;	// 无送料长度 ,则返回
//	WaitQueueEmpty(300000);	// 等队列空
//
//
//	//------------------------
//	{ // 降 气 压
//		//U16 nvacset = DSPnvac_set;
//		//DSPnvac_set = m_Para.ExpandPara[71];	// 保持真空压 10;
//		Glk_FZParaSet(1);	//设保持气压,.  铺助板参数设定,气 压 设 置 (不能在 TSK_yield_TSK 中调用)
//		DELAY_US(100000); //100ms
//		Glk_FZParaSet(1);	//设保持气压, 铺助板参数设定,气 压 设 置 (不能在 TSK_yield_TSK 中调用)
//		//DSPnvac_set = nvacset;
//		ZFMFunction(0);	// 再覆膜抬起  , 放气
//
//		DELAY_US(1000000); //1s
//		DisableInterrupt;
//		FuMoTimer = 0;
//		EnableInterrupt;
//	}
//
//	//------------------------------------
//	OnOffVibration(DRTBLADE,PENOFF,&nRet);  // 关所有振动刀
//	ShowDspMessage("Feeding ");
//	SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIAL,0,0);	//通知主机 TRANSMETERIAL
//	DELAY_US(10000);	//10ms
//
//	DspIOBlock.X017= 0;// 抬 气 缸
//	WriteDspIO();
//
//	//------ 范 围 限 定 ----- 防 送 料 撞 边 ---------
//	ppsLen = PlotLength/100.0/Precision;	//units:pps	  // 最大长度
//	//限 distance , 送料长度
//	if(labs(distance) > ppsLen)
//	{
//		if(distance > 0)	distance = ppsLen;
//		else				distance = -ppsLen;
//	}
//
//	//---加 nTranslateAddlen // units: 0.05mm----
//	{
//		int	nTranslateAddlen;
//		U16 *xPara = &m_Para.ExpandPara[68]; // 送料补偿  , 送料补偿
//		float compps;
//		nTranslateAddlen = CombinDataInt(xPara);  // ExpandPara[68] 自定义 的 绝对值 负数格式
//		if(abs(nTranslateAddlen) > 1000)	// 1cm , 限最大范围 1cm
//		{
//			if(nTranslateAddlen > 0) nTranslateAddlen = 1000; // 1cm
//			else					 nTranslateAddlen = -1000;
//		}
//		compps = (float)nTranslateAddlen * 0.01;	// 化为 units:0.01mm -->1mm
//		compps = FtoINT(compps/Precision);
//		if(distance > 0)	distance += compps;		// 正 向 送 料
//		else				distance -= compps;
//	}
//	//限 AbsX  , 夹料点
//	if(distance > 0)	//送向原点, 正 向 送 料 ,夹料点 = (distance---ppslen)
//	{
//		if(AbsX < distance)	AbsX = distance;// 需重新计算 AbsX
//		if(AbsX > ppsLen)	AbsX = ppsLen; // 需重新计算 AbsX
//	}
//	else	//送向机尾, 反   送 料 ,夹料点 = (0---distance+ppslen)
//	{
//		tmp = ppsLen + distance;
//		if(AbsX < 0 )	AbsX = 0; // 需重新计算 AbsX
//		if(AbsX > tmp)	AbsX = tmp; // 需重新计算 AbsX
//	}
//
//	//----------再覆膜抬起------------
//	ZFMFunction(0);	// 再
//	WaitQueueEmpty(300000); //0.3s
//	DELAY_US(50000); //50ms
//
//
//	//------------------- 移 到 起 点 ------------------------------
//	if(m_Para.ExpandPara[111] )  // 横梁 随动
//	{
//		//---------------------走到料点----------------------------
//		ret = MoveToStartPoint(AbsX,&nCmd,MachineUnCutting_Vel,500.0,0); // nCmd 等气  GLK 用, 移 动 到 起 点, 中间有暂停, 与 取消 处理
//		if(ret != SUCCEED) goto EndTransferloop;	// 取消 则出口
//		WaitQueueEmpty(300000); //0.3s
//		DELAY_US(50000); //50ms
//
//	}else  // 横梁不随动
//	{
//		F32 MachineLenPPs = GetPlotLengthPPs();
//		F32 _300mmPPs = m_Para.ExpandPara[203];	//cm. 300.0/Precision; // 0.3mm 地方
//		_300mmPPs = _300mmPPs*10.0/Precision;
//		if(_300mmPPs > MachineLenPPs ) _300mmPPs = MachineLenPPs;
//
//		ret = MoveToStartPoint(_300mmPPs,&nCmd,MachineUnCutting_Vel,500.0,0); // GLS,GLT 横梁 定 点
//
//		if(ret) goto EndTransferloop;		// 需 跳 转 则 转
//	}
//
//	//-------------开送料反吹------------------------
//	DspIOBlock.X007= 1; 	//开送料 反吹
//	if(m_Para.ExpandPara[111] )  DspIOBlock.X017 = 1;// 根据移动则 落气缸  // 横梁距离移动
//	WriteDspIO();
//
//	// 落 气 缸 时  间
//	waitT = 100000.0 * (YALIAODownTime&0x0F) ; // ExpandPara[59] 化 为 微 秒 , 最大1.6s
//	if(waitT <= 1.0) waitT = 200000.0;;	//0.2s
//	DELAY_US(waitT);	//(3000000); //3S
//
//	//------------ 等 气 压 到 最 小  , 延 迟 等 待-------------
//	m_Pause = 0;
//	tms = m_Para.ExpandPara[142]; //过窗前等待时间.  单位 0.5s
//	tms *= 50;	// 化为 10ms
//	if(tms < 1000) tms = 1000;	// 小于 10s 则等于 10s
//	while(tms > FuMoTimer ) // 闪 烁 显示 (FuMoTimer < 3000)	// 30s
//	{
//		if(FuMoTimer%100 == 1)	ShowMessageA("                       ");	// 显示等气压
//		if(FuMoTimer%100 == 30)	ShowMessageA("Waitting pressure down!");	// 显示等气压
//		if(IsReachVacPress(m_Para.ExpandPara[71],1))	break;	// 下降到 保持真空压 10;
//		DELAY_US(2000);	// 2ms
//		if(m_bStop)	{ret = CANCEL; nCmd = 1; goto EndTransferloop;}	// 不 等 升 压,  return CANCEL;
//		if(m_Pause) break;  // FuMo 等待时暂停响应
//	}
//	//-------------暂 停 等 待----------------
//	if(m_Pause)	// 电 机 送 料   FuMo 等待时暂停 后的处理
//	{
//		if(FuMoTimer%100 == 1)	ShowMessageA("              "); // 闪 烁 显示
//		if(FuMoTimer%100 == 30)	ShowMessageA("Feeding Pause ");// 暂停 等待
//		ret = WaitToPuseAndCancelKey(TRANSPAUSEWARN,0); 	// 设置 送料 暂停警报 // 死 循 环,  等 待 暂 停 键 可 取 消 键
//		DELAY_US(2000);	// 2ms
//		if(m_Para.ExpandPara[219] && ret == CANCEL)	{nCmd = 1; goto EndTransferloop;}	// 不 等 升 压,  return CANCEL;
//	}
//	ShowMessageA("Feeding ");
//	//---------- 负 压 太 大 警 报, 无 限 等 待 ---------
//	NegPressureAlarm_WiatDown(); // 负 压 警 报, 等 负 压 下 降, 死 循 环
//	m_Pause = 0;	//�
//	m_bStop = 0;
//	ShowMessageA("Feeding ");
//	DELAY_US(2000000);	// 2 s
//	//----------------过窗--------------------------------
//	if(nCmd == 6)	// 只 土�
//	{
//		SetClrOut(2,1);	// 送料开�
//	}
//	else if(nCmd == 7)	// 只收料
//	{
//		SetClrOut(3,1); // 收料开始
//	}
//	else if(nCmd == 1 || nCmd == 0)// 同时开始
//	{  // 必须 马达动
//		SetClrOut(2,1);	// 送料开始
//		SetClrOut(3,1); // 收料开始
//	}
//	//bManbitting = 1; //  暂 停 时 取 加 速   用
//	//暂停不退出
//	dx = -distance;
//
//	//------------- 过窗 ---------------
//	bPause = 0;
//	//tarx = Absx + dx; tarw = Absw + dx;
//	do{
//		if(!bPause)
//		{
//			//------- 发 送 收 令 -------
//			DELAY_US(300000); //0.3S
//			FZ1motorOnOff(1);	//io16 + 通信方式, 启 动 收 料
//			//--------- 过 窗 移 动 ------------------------
//			m_Pause = 0;
//			ret = NormalManbite(dx,1,ORGDIRECT,&remx,&remw);	// 联 动 向 原 运 动
//			//------ 停 止 收 料 ----------
//			//WaitQueueEmpty(1000000); //不 需要 等， 因为 发送 FZ  停止命令需要时间
//			FZ1motorOnOff(0);	//io16 + 通信方式, 停 止 收 料
//			//---------------------------------
//			if(ret == SUCCEED)  break;
//			else
//			{
//				if(ret != PAUSE ) {nCmd = 1;	goto EndTransferloop;}		//非暂停
//				if(m_bStop)	{ret = CANCEL; nCmd = 1;goto EndTransferloop;}	// return CANCEL;
//				//SetClrOut(5,0);	// 机器未 准备 好
//				m_Pause = 0;
//				bPause = 1;
//				ShowPauseCase();	//显示暂停原因
//				ClearAllBarrier();
//				lastErrCode = 0;	//送料 内循环, 需  清除 , 以便 计录下出错时 的 错误码
//			}
//		}
//		else
//		{
//		//------暂停------------------
//			ret = WaitToPuseAndCancelKey(TRANSPAUSEWARN,0);	 // 送料暂停 报警  , 闪 红灯
//			if(m_Para.ExpandPara[219] && ret == CANCEL) {nCmd = 1; goto EndTransferloop;}	// return CANCEL;
//			else	//暂停 托动送料 过程中的 暂停 响应
//			{
//				ClearAllBarrier();
//				//SetClrOut(5,1);	// 机器 准备 好
//				bPause = 0;	//重新启动
//				if(DisX2AxisReset || GLS || GLT ) // GLS,GLT  过窗  梁不 动
//				{
//					tmp = remw; // 剩余 dw值
//					if(ENMOVEWITHCUTTING)
//					{	dx = tmp; }// 边走边裁
//					else
//					{
//						tmp /= Wfactor;	// W pps --> 0.01mm
//						dx = tmp/100.0/Precision;	// 0.01mm-->X pps
//					}
//				}
//				else
//				{
//					dx = remx;
//				}
//				ShowMessageA("Feeding ");
//				SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIAL,0,0);	//通知主机 TRANSMETERIAL
//			}
//			DELAY_US(10000);	//10ms
//		}
//	}while(1);
//
//	//-------------------------------
//EndTransferloop:
//	{  // 必须 马达 停
//		if(nCmd == 6)	// 只 送料
//		{
//			SetClrOut(2,0);	// 送辖崾�
//		}
//		else if(nCmd == 7)	// 只收料
//		{
//			SetClrOut(3,0); // 收料结束
//		}
//		else if(nCmd == 1 || nCmd == 0)// 同时开始
//		{  // 必须 马达动
//			SetClrOut(2,0);	// 送料 结束
//			SetClrOut(3,0); // 收料 结束
//		}
//	}
//
//	//------------------------
//	DisableInterrupt;
//	FuMoTimer = 0;
//	EnableInterrupt;
//
//	//-------升 气 压 ---------------
//	if(nCmd == 0) //此时 nCmd == 0 表示未完,需再切割 ,  PN 不 在 文 件 �
//	{ // bEnPNCoordinate = 1 时, 由 PN 后 � 值 控 制 升 压
//		ZFMFunction(1);	// 再 覆 膜 落 下
//		Glk_FZParaSet(0);	//设正常�, 铺助板参数设定,气 压 设 置 (不能在 TSK_yield_TSK 中调用)
//		DELAY_US(100000); //100us
//		Glk_FZParaSet(0);	//设正常气压, 铺助板参数设定,气 压 设 置 (不能在 TSK_yield_TSK 中调用)
//	}
//
//	WaitQueueEmpty(300000); //0.3s
//	DELAY_US(100000); //0.1S
//	//bManbitting = 0; //  暂 停 时 取 加 速 度 用
//	DspIOBlock.X007= 0; 	// 停 送 料 反 吹
//	WriteDspIO();
//
//	//------ 送 到 位 后 还 需 压 料 的 时 间 -------
//	//if(tms < 100.0) tms = 100.0;	//只少 0.1s
//	DELAY_US((long)(300000.0));	//300ms
//
//	DspIOBlock.X017 = 0;// 抬 气 缸
//	WriteDspIO();
//
//	//------------等升 气 压-------------
//	if(nCmd == 0)   // 需升压
//	{
//		//----- 延 迟 等 待 ---------------
//		tms = m_Para.ExpandPara[120]; // 单位 0.5s
//		tms *= 50;	// 化为 10ms
//		if(tms < 1500)	tms = 1500;
//		while(tms > FuMoTimer )	// (FuMoTimer < 1500)	// 15s
//		{
//			if(FuMoTimer%100 == 1)	ShowMessageA("                     "); // 闪 烁 显示
//			if(FuMoTimer%100 == 30)	ShowMessageA("Waitting pressure up!");// 暂停 等待
//			if(IsReachVacPress(DSPnvac_set,0))	break;	// 上升到 正常真空压 ;
//			if(m_Pause || m_bStop) break;  //GLK FuMo 等待时响应 暂停及 取消键
//			DELAY_US(2000);	// 2ms
//		}
//		DELAY_US(2000000);	// 2s
//	}
////----显示返  --------------------
////TranslateEnd:
//	nRet = ret;
//	if(ret == SUCCEED) ret = TRANSMATERIALFINISH;
//	SendDatasToSCIA_2(SHOW_CONTENT1,ret,0,0);	//通知主机 TRANSMETERIAL
//	DELAY_US(10000); //10ms
//	if(nRet == SUCCEED)
//	{
//		if(dspstatus == DSPCUTTING)	ShowDspMessage("Cutting" );
//		else						ShowDspMessage("Feeding finished" );
//	}
//	else							ShowDspMessage("Feeding cancel" );
//
//	return nRet;
//
//}

bool TransMaterial_Motor(I32 AbsX, I32 distance,F32 Maxvel,F32 tms,int nCmd)  // GLK 专用. 过 窗 ,  电 机 主 动 送 料
{
	int nRet;
	//SetClrOut(2,1);	// 土� 开始
	//SetClrOut(3,1); // 收料 开始
	nRet = TransMaterial_Motor_A(AbsX,distance,Maxvel,tms,nCmd);
	//SetClrOut(2,0);	// 送料 结束
	//SetClrOut(3,0); // 收料 结束
	//SetClrOut(5,1);	// 机器 准备 好
	return nRet;
}


//-------------------------------------------------------------
//-------------------------------------------------------------
//-------------------------------------------------------------
//-------------------------------------------------------------
//-------------------------------------------------------------
//-------------------------------------------------------------
//-------------------------------------------------------------
