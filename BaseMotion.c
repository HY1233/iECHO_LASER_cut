//--------------------------------------------------------
//name: BaseMotion.c
//changed by wuyj 2012.5.4
//
//////////////////////////////////////////////////////////////////////

#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "QueueClass.h"
#include "CutIOdef.h"
#include "type_def.h"
#include "ShowMessage.h"
#include <math.h>
#include <C28x_FPU_FastRTS.h>
#include "kory_COMMAND.h"
#include "CutIOdef.h"
#include "Display_cut.h"

//----------------------------------------
//#pragma CODE_SECTION(GetDistanceXY,"RamFuncs");


//-------------------------------------
//#pragma DATA_SECTION(GraphMap,"GragphyBlock");
//#pragma DATA_SECTION(SourceHigh,"GragphyBlock");

extern int ExecuteHpglFunc(int hpglcmd,kMotionCode *pM); // 设置 Hpgl 解码功能函数

extern F32 STARTVEL;
extern TiDuVar_vel TiDu_Vt ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;


//#define MAXMAPSIZE 19375  // [125][155];
//#define MAXMAPSIZE1 3183 // [124][154]/6;
typedef struct _Gragphsource{

//---- 以下数据存在 EEPROM 中 ------------
	U16 XBoard;	// units: mm , x边框距离 25.5cm
	U16 YBoard;	// units: mm, y边框距离
	U16 XRow ;		//X 原始行点数
	U16 YCol ;		//Y 原始列点数
	U16 XRowDis ;	//X 原始行间距 units: 0.01mm
	U16 YColDis ;	//Y 原始列间距 units: 0.01mm
	int SourceHigh[HIGHMAPFORMWORDSIZE*HIGHMAPBLOCKSIZE];		//	[510][511] = CRC  源数据, 临时数据
//----- 以下数据保存在 SRAM 中 -----------
	F32 XBoardPPs;	// units: pps , x边框距离
	F32 YBoardPPs;	// units: pps, y边框距离
	F32 XRowDisPPs; //X 原始行间距 units: pps
	F32 YColDisPPs;	//Y 原始列间距 units: pps
	//U16 XRow_Ex ; 	//X 扩展行点数
	//U16 YCol_Ex ; 	//Y 扩展列点数
	//F32 XRowDis_ExPPs ;	//X 扩展行间距 units: pps
	//F32 YColDis_ExPPs ;	//Y 扩展列间距 units: pps
	//int GragphyHigh[MAXMAPSIZE];	
}GragphSource,*pGraphSource;

//GragphSource GraphMap;

//------- 第 2 高度, 双高度 铣刀 用 ----------
long Absu2 = 0L;

 //----------------
F32 KDZ =  KDZ_CONST;
void 	GLK_VibrationSpeed(int VibrationSpeed,bool bOn);  // 显示 + 髡?speed
int 	WaitShaLunOpen(int bPenDown); // 等待 Motor1NSDSP 与 bPenDown 同相。等待 PENDOWN 靠近，PENUP 远离
//--------------------------------------
//extern int SetMoDaoPressure(int Second,int bDirect);
extern int ResumeZcomPlsZero(); // 中断程序 不能调用， 否则出错  补偿 ZCom 到 0
extern int ResumeCoffsetAngleZero();	// 零间隙 切割 偏转清 0
extern F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec);

//-------------------------
extern int IsAkiSensorBad();
extern int ctrbit[];
extern char GPRS_version[];
extern int	bShowKey; //显示键值
extern kMotionCodeQueue hMotionCode;
extern I32 currFileAbsu;
extern int MainBoardNo;
extern int FunCode;
extern int bErrorSaved;	//出错 标志已保存标志;
extern  _ManualSocketIndex ManualSocketIndex[8]; 
extern int BladeMaxno ;
extern int MillType;
extern I32 SumComDu;
extern I32 SumAbsuByFunDu; // 无高度 巡航 的 U 值
extern int bBladeBroakWarring ;	// 断刀报警标志

//-----------------------------------------



extern int IsLaserOn();

//-------------------------------
extern void ErrorTrap(int errCode,int bwr); // 出错陷阱
extern BOOL PathMove_path3(int bSaveTailCoor,int bmkdelay);
extern void assertEmpty(kMotionCodeQueue *pMQ); // 空队列检测
extern bool WaitMotionIdle(U32 waittime); // 等运动 空闲
extern void FlagDisp(int,F32);	// 标志 显示, 调试用
extern int GetRovelParaNo(int BladeNo);	// 根据刀具号 取 旋转 速度 功能号
extern BOOL DYunMove_Line6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause,F32 Expand,int bFiledu,F32 Acc);

extern int RangeLimitx(int dthigh,int rang);
extern void BKM_ManualAdjustHighDeal(U16 headno); // BKM 处理
extern 	bool	SelHeadProc(int x);	// 选中机头x
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);
extern int GetSocketbDir(int socketno); // 一个刀座上可能是 PPT ,PTM, 有两种刀具
extern int NoRetAllPenUp();
extern void ErrorChkSave(int nRet); // 保存出错码
extern int SocketToManualIndex(int socketno,int subindex);  // 刀座号+子号 转换为 人工刀具 索引
extern U32 CombinData(U16 *pPara,int cnt);	// 
extern int PCMillSpeedSetOpen(int millx,I32 speed,int bOn,int bQuick); // 带速度的 开关 铣刀
extern int IsPCMill(); // 铣刀 是否 是 PC 控制 检测

//-----------------------------------------------
//int GetOffsetHighPPs(F32 absXpps,F32 absYpps); // 取 x,y 对应的 高度相对值
int GetManualSocketbySpx(int  spx) ; // >=0,  根据 spx 取 对应  CutterServer 刀座 值
int GetHeadGroupValue(int socketno,int subindex);  // 取 OUT12,OUT20 的值, 选择IO的值
int GetHeadCtrValue(int socketno,int subindex);  // 取抬落控制 IO 值

int IsVibrationSyn(int BladeNum,BOOL on);
//void GLK_OnOffVibration_A(int VibrationGrade,bool bOn); // 只开不关
void StopGLK_EOT();
I16 SecondH_sa_Move(I32 absH);	// 第 2 高度 移动, 绝对 座标
int SimultaneUpDown(I32 absH1,I32 absH2,F32 vel1,F32 acc1);	// 2 高度同时 移动, 绝对 座标
//static I32 High2LenLimit(F32 absh1,f32 absh2); // 返回 第 2 高度 值


//---------------------------------
extern void	GetSpxBlade(void); //sp 对应的 刀序号 为加快速度
extern int GetCurrentbDir(void);  //当前刀座方向
extern F32 GetZfactor(int socketno)	;
extern F32 GetCurrentZfactor(void);
//extern F32 GetMachineRollacc(void); // pps //旋转加速度
extern F32 GetHighMaxAcc(void);
extern F32 Getufactor(void);
extern F32 GetZRotate(void);
extern int GetBladebDir(int socketno,int subindex); // 取刀具是否需转向
extern int RotateReset(void);  // 无切换动作, 有机型与有无机头检测
extern int CurrentCutRotateReset(void);
extern BOOL SCModelRotateReset(F32 MaxVel);
extern void ChangeBladeTo(int socketno,I32 *zCom,I32 *hCom);  // zCom 切换后 z变化值, hCom 切换后 u变化值
extern F32 Getufactor(void);
extern F32 GetZRotate(void);
extern F32 GetCurrentZfactor(void);
extern 	void SetHeadAlarm(int socket,int subindex);
extern int GetMillingCtrWord(int socketno);	// 确定铣刀控制字 MillingErrCtrWord
//extern bool StartGlk_ki(void); //  取 刀 智 能 零 点,  若 返 回 非 成 功 则 需 报 警

//---------------------
extern int TurnDirectA(I32 pos,BOOL bSacc);
extern int GLK_MoDaoOnOff(int bDown); 
extern int MoDaoTurnDirect(I32 pos,F32 vel,F32 acc,I32 dx,I32 dy); // 磨 刀 转 动  不 暂 停
extern BOOL SCRotateReset(void);
extern F32 GetVx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);
extern F32 GetSx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);

extern F32 GetGlobalTaccDistance(F32 acc,F32 v0,F32 vt);	//整段s加速距离
extern F32 CalCulateDt_Tacc(F32 acc,F32 v0,F32 vt);
extern F32 GetAcc_Tacc(F32 v0,F32 vt,F32 tall);
extern void	GetSpxBlade(void); //sp 对应的 刀序号 为加快速度


//---------------------------------------
extern BOOL SetMillingSpeed(U16 *pspeed,int millindex,int bQuick);
extern U16 GetMillingSpeedParaA(U16 *Para,int millingindex);
//extern void GetRemainderxyz(I32 *dtx,I32 *dty,F32 *dtz,int bUVW);
extern BOOL XiQiOnOff(int bOn); //----冲 孔 吸 气 开 关--
//extern I32  GetRushRotatePls(void); //pls // 取旋转数 units: pls
extern 	F32 GetMaxHighVel(void);
//extern void printftopc(int errorcode);	//	
//extern void printftopc_onlypc(int errorcode);	//	
//extern void GetDriverS_maxvacc_pen(F32 *vel,F32 *sacc,F32 s);
extern BOOL SKRotateReset(I32 dz);
extern BOOL AllHigh_Rotate_Reset(void);  //自动清除警报
extern void printf2B(U16 value,int format);
extern void printf2C(I16 value,int format);
extern bool Write4IOCtrlToFPGA();
//extern F32 GetHEncoderFactor(int bHigh);
//extern int PPsRangeOverCheck(F32 absX,F32 absY);
extern int Delta2CurrentSKRotateReset(void);
extern int SvCurrentHighReset();	//伺 服 方 式 复 位 当 前 机 头
//extern F32 GetXIEDAOAngleOffset03(bool bZangle);  // return units: 0.3度

//-------------added by wuyj 2012.04.23------
//extern long GetDataBufEmptyLen(void);  // 取 空 闲 空 间 长 度
//extern int GetDtxy(I32 ANGLE,F32 len, F32 *dtx, F32 *dty);
extern bool IoBladeUpDown(int CtrIndex,bool bDown); //io控制刀笔抬落
extern int HighReset(int _mmstep);
extern bool SetSvon(int nMotornumber,bool bSVON);
extern 	char* IntConvertToStr(int crcx);
extern bool SetMotorCtrl(int MotorNum,bool bSVON,bool bCDP, bool bPC,bool bRES);
extern F32 FtoINT(F32 x);
extern void ShowMessage(unsigned char *str);
extern F32 GetMinAcc(void);
extern int GetbDir(int SPx);	//取是否需要方向
extern I16 HeadAlarmCheck(void);
extern bool ClearHeadMotorError(void);
extern I16 GetAlarm(void);  		//----------报警检测----
extern void printf(const char * str);
extern void ShowMessageA(char *str);
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void TSK_yield_TSK();
extern void ClearAllBarrier(void);
extern BOOL OpenWindVibration(bool bOn);
extern void ClearVibrationErrFlag(void);
extern BOOL OpenMillingBlade(bool bOn,int MillingNo,int bwait); //开关铣刀
extern BOOL GetMillingTargetSpeed(U16 *pspeed,int millingno);
extern BOOL GetMillingSpeed(U16 *pspeed,int millno);
extern 	void SetHeadAlarm(int socket,int subindex);
extern U16 GetPauseCase(void);
extern 	void ShowBarrierStopMessage(void);

//--------------------------------------------------------------------------
//备份上次断点
//extern void Bak_LastPausPoint(void);
//恢复上次断点
//extern void Resum_LastPausPoint(void);
//----清上?---------
//extern void ClearLastPausPoint(void);
extern void GetSocketOffset(int socket,int subindex,F32 * X, F32 *Y);	
extern 	int GetBladeSocketbDir(int socketno);

//------------added by wuyj 2012.06.22 ------
extern	void 	ReadDspIO(void);
extern	void	WriteDspIO(void );
extern  F32		GetMinDz(f32 zt);
extern bool IsThereHead(void);

//--------------------------------------------------------------------
//extern  I16  _mnet_m4_start_tr_line4(I32 DistX, I32 DistY, I32 DistZ, I32 DistU, F64 StrVel, F64 MaxVel, F64 Tacc, F64 Tdec);
//extern  I16  _mnet_m4_start_path();
//extern I16  m3_start_sr_line3(I32 DistX, I32 DistY, I32 DistZ,  F32 MaxVel );

//----------added by wuyj 2012.05.04----------------
void SetEOTPWM_duty(unsigned int duty); //duty 转速度 最大 3000
void SetShaLunPWM_duty(unsigned int duty); //duty(0~100) 转速度 最大 3000
//void EOT_PWM_duty(UINT duty);  //  最 高 3000
//void GLK_OnOffVibration(int downgrade,bool bOn);
//void GLK_EotSpeedAdjust(int VibrationGrade);  // Only use for GLK
int MotorBladeUp(void);
I16 AllPenUp();
//int ChangeSocketBySpx(int SPx);
int ChangeSocketBySocket(int mainsocketno,int subindex); //手动+ XK  笔+刀座+红光+摄像头
//int GetCtrIOIndex(int socketno,int subindex);  // 取控制 io或motor 序号
void LockSelectHead(int SocketNo,int Tms);
int IsMotorCtr(int PenSocket,int SubIndex); // 查 询 当 前 是 否 为 电 机 升 降 方 式
void ChangeToZhuankong_Vel(int socketno);	// Only use in GLK_MACHINE
int IsSocketbHigh(int socketno);	// 取 机 座 是 否 由 电 机 控 制 高 度

//----------------------------------------------
extern int PenSubIndex;
//extern int bKiSensorBreak;
extern int Glk_ki_Timer;
extern int MillingErrCtrWord; // 4 铣 刀 快速报警 控制字
extern 	I32 Headdh[5];	// 高度差
//extern U16  BKM_HeadNum;		// 机头选通号

//---------------------------------------------------------------------
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern volatile struct DSPIOstatus_var DspIOBlock;
extern volatile I16 HeadGroupValue;	//当前机头//电机刀座切换用(不保存笔座)
extern volatile int dspstatus;   //dsp状态
extern unsigned int MachineRdy;	//机器准备好标志
extern int		bVibrationBad;		//电振动,主动转轮刀,气动振动报警信号
extern unsigned int bRealTime;
extern int  bXiQitrue,bUPBlade3,XiQiTime; //吸气变量

//extern int 	ctrbit1;
//extern int 	ctrbit2;
//extern int 	ctrbit3;
//extern int 	ctrbit4;
//extern int 	ctrbit5;
//extern int 	ctrbit6;
//extern int 	ctrbit7;
//extern int 	ctrbit8;
//extern int 	ctrbit9;
//extern int 	ctrbit10;
//extern int 	ctrbit11;
//extern int 	ctrbit12;
//extern int 	ctrbit13;
//extern int 	ctrbit14;
//extern int 	ctrbit15;
//extern int		bMillingSpeedSet;	//铣刀 标志
extern int DintCnt;	//interrupt count
extern SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数
//extern int GlobalErrorCode;
extern U16 Glk_limits ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态

//////////////////////////////////////////////////////////////////////
int SpxBladeIndex[10];
I32  Head1dtz,Head2dtz,Head3dtz;
I32  Head1dth,Head2dth,Head3dth;

#pragma DATA_SECTION(m_Para,"ExpandConstRam"); // 发送 采用 Xram 缓存
//-----------------------------
int  		bPOTtrue,bMillingtrue;
volatile 	BOOL m_bStop; //停止,退出当前运动
//volatile 	BOOL m_bManualStop;
volatile 	BOOL m_Pause;	//暂停标志
CutterParaInfo m_Para;	//m_Para_bak 为正在切割的临时参数     所有参数,m_CurrentPara1为脉冲值,m_CurrentPara为0.025mm
//---------------------------------
//#pragma DATA_SECTION(HpglPara,"ExpandConstRam");
//#pragma DATA_SECTION(HpglPara_B,"ExpandConstRam");

//HPGLPARA    HpglPara[HPGLBLADECNT][14];	// 刀具参数  ,Hpgl可设置7 个参数 	, 8为刀座号, 7 为参数号
								// 0~3表示刀座,4表示笔座, 20表示暂时只能带 20 个 HPGL 参数
//HPGLPARA_B  HpglPara_B[4][HPGLPARACNT_B+1];	//HPGLPARACNT_B 参数个数, 4 表示 刀座 个数 , 最多 4 种,  [HPGLPARACNT];

//HPGLPARA    HpglPara_old[HPGLBLADECNT][HPGLPARACNT];	// Hpgl可设置20 个参数 	, 5为刀座号, 20 为参数号
								// 0~3表示刀座,4表示笔座, 20表示暂时只能带 20 个 HPGL 参数
	
// 
//I32  Head1dtz,Head2dtz;
//I32  Head1dth,Head2dth;
//I32  Head1Absz,Head2Absz;


//--------------------------------------------------------
// 采 样 线 条 专 用
F32 CY_acc,CY_v0;
I32 CY_Dx0,CY_Dy0,CY_Dxt,CY_Dyt;
F32 CY_Ds,CY_Sxy,CY_Dx,CY_Dy;
// Z
F32 CY_accz,CY_v0z,CY_Dz0,CY_Dzt,CY_Dsz,CY_Dz;

//----------------------------------------------
extern int	U8toInt16(U16 xx);
//------------------取 托 板 机 座 旋 转 值 --------------------------
//int GetHeadSocketRotatez(int headno,int Socketno) //use for BKM, units:pps
//{
//	int rotatez = 0;
//	F32 tmp;
//	int defval = 0;
//
//	switch(headno) // 托 板 值
//	{
//		case 1: // 托 板 1
//		{
//			switch(Socketno) // 机 座 1
//			{
//				case 0: //Get value from m_Para.ExpandPara 
//				rotatez = U8toInt16(Head1Rotatez); // uints:0.1度
//				break;
//				default:
//				defval = 1;
//				break;
//			}
//			break;
//		}
//		case 2: // 托 板 2
//		{
//			switch(Socketno) // 机 座 2
//			{
//				case 0: //Get value from m_Para.ExpandPara 
//				rotatez = U8toInt16(Head2Rotatez); // uints:0.1度
//				break;
//				default:
//				defval = 1;
//				break;
//			}
//			break;
//		}
//		default:
//		defval = 1;
//		break;
//	}
//	if(defval) 
//	{
//		printf("\n Function PARA error!"); // 参数错误
//	}
//	
//	tmp = rotatez; // uints: 0.1度
//	tmp = tmp /3600.0 * zRotate; //0.1 度--> pps 3600 表示 3600(0.1度)/圈  unit:0.1度
//	rotatez = FtoINT(tmp); // 最大 +- 30000, 否则出错
//	return rotatez;
//}


//------------------取 托 板 机 头 高 度 值 --------------------------
int GetHeadSocketHigh(int headno,int Socketno,int *phigh) //use for BKM, headno=(1~4),socketno=(0~2), 取机头刀座高度 返回 units:0.01mm
{
	int high = 0;
	int defval = 0;
	switch(headno) // 托 板 值
	{
		case 1: // 托 板 1
		{
			switch(Socketno) // 机 座 1
			{
				case 0:
				high = (Head1B1Hhigh&0x0FF);  	   
				high <<= 8;						   
				high |= (Head1B1Lhigh&0x0FF); 	   							   
				break;
				default:
				defval = 1;
				break;
			}
			break;
		}
		case 2: // 托 板 2
		{
			switch(Socketno) // 机 座 2
			{
				case 0:
				high = (Head2B1Hhigh&0x0FF);  	   
				high <<= 8;						   
				high |= (Head2B1Lhigh&0x0FF); 	   							   
				break;
				default:
				defval = 1;
				break;
			}
			break;
		}
		default:
		defval = 1;
		break;
	}
	if(defval) 
	{
		printf("\n Function PARA error!"); // 参数错误
	}
	*phigh = high;
	return high;
}
//----- 设 置 机 头 高 度 到   扩 展 参 数 --------------------
void SetHeadSocketHighToExpand(int Headno,int socketno,int Headhi)	// 设 置 机 头 高 度 到   扩 展 参 数
{
	int high;

	//------- 计算 高度 范围  ---------
	high = RangeLimitx(Headhi,700);	// 最大 7mm , 否则复位有问题

	switch(Headno) 
	{
		case 1:	// 第 1 机头
			Head1B1Hhigh = ((high>>8) & 0x0FF);  // m_Para 的值
			Head1B1Lhigh = (high & 0x0FF);
			cHead1B1Hhigh = Head1B1Hhigh ;  // CutterValue_fix 的值
			cHead1B1Lhigh = Head1B1Lhigh ;
			break;
		case 2: // 第 2 机头
			Head2B1Hhigh = ((high>>8) & 0x0FF);
			Head2B1Lhigh = (high & 0x0FF);
			cHead2B1Hhigh = Head2B1Hhigh ; // CutterValue_fix 中的值
			cHead2B1Lhigh = Head2B1Lhigh ;
			break;
		default:
		break;
	}
} 


//-------------------------------------------------------
//888888888888888888888
// 取 PPT 偏移量
//--------------------------------------------------------
void GetSubBladeOffset(int Sub,int Soc,int *pXX,int *pYY) // 可以为, 笔时为0
{
	int XX,YY;

	XX = YY = 0; 
	if(Sub == 1) 
	{	
		switch(Soc)
		{
			case 0: 
			{ 
				XX = (m_Para.ExpandPara[60]&0x0FF);
				XX <<= 8;
				XX |= (m_Para.ExpandPara[61]&0x0FF);
				YY = (m_Para.ExpandPara[62]&0x0FF);
				YY <<= 8;
				YY |= (m_Para.ExpandPara[63]&0x0FF);
				break;
			}
			case 1:	
			{
				XX = (m_Para.ExpandPara[64]&0x0FF);
				XX <<= 8;
				XX |= (m_Para.ExpandPara[65]&0x0FF);
				YY = (m_Para.ExpandPara[66]&0x0FF);
				YY <<= 8;
				YY |= (m_Para.ExpandPara[67]&0x0FF);
				break;
			}
			case 2:
				XX = m_Para.MachinePara.PPT3OffsetX;
				YY = m_Para.MachinePara.PPT3OffsetY;
				break;
			default:
				break;
		}
	}
	*pXX = XX; 
	*pYY = YY;
}

//-------------------------------------------------------
// 磨刀使用

//-------------------------------------------------------
void Ini_tr_CYstaticRam(F32 Dx,F32 Dy,F32 v0,F32 acc) // 初 始 采 样 线 条
{
	F32 tmp;
	CY_acc 	= acc;		// acc
	CY_v0	= v0;		// start  vel
	CY_Dx0 	= 0l;		// start  x
	CY_Dy0 	= 0l;		// start  y
	CY_Dxt 	= 0l;		// target x
	CY_Dyt 	= 0l;		// target y
	CY_Ds	= 0;		// target sxy
	tmp = Dx * Dx;
	tmp += Dy * Dy;
	CY_Sxy	= sqrt(tmp);	// all sxy
	CY_Dx	= Dx;			// all x
	CY_Dy 	= Dy;			// all y
}

F32 Get_tr_DxDy_vel(F32 dt,F32 *dx, F32 *dy,int bDec) // 取 dt 时间中, x , y 轴 的 位 移 量
{
	F32 vxt,ds;
	F32 bi;
	vxt =  GetVx_Tacc(CY_acc,CY_v0,dt,bDec);	//INCVELOCITY);
	ds = GetSx_Tacc(CY_acc,CY_v0,dt,bDec);			//INCVELOCITY);  //加速度
	CY_Ds += ds;
	bi = CY_Ds/CY_Sxy;
	CY_Dxt = (I32)FtoINT(CY_Dx*bi);
	CY_Dyt = (I32)FtoINT(CY_Dy*bi);
	*dx = CY_Dxt - CY_Dx0;
	*dy = CY_Dyt - CY_Dy0;
	//--- 为 下 一 次 准 备 ------
	CY_v0 = vxt;
	CY_Dx0 = CY_Dxt;
	CY_Dy0 = CY_Dyt;
	if(vxt < STARTVEL) 
		vxt = STARTVEL;

	return vxt;
}
F32 Get_tr_DxDy_d0x0y0(F32 *x0,F32 *y0)	//取 已 走 距 离 Ds
{
	*x0 = CY_Dx0;
	*y0 = CY_Dy0;
	return CY_Ds;	
}
F32 Get_tr_Dz_d0z(void) //取 Z 已 走 距 离 Dz
{
	return CY_Dz0;
}
//-------------------------------------------
void Ini_tr_CYstaticRam_Z(F32 Dz,F32 v0,F32 acc) // 初 始 采 样 线 条
{
	CY_accz = acc;		// acc
	CY_v0z	= v0;		// start  vel
	CY_Dz0 	= 0l;		// start z
	CY_Dzt 	= 0l;		// target z
	CY_Dsz	= 0l;
	CY_Dz	= Dz;		// all z
}

F32 Get_tr_Dz_vel(F32 dt,F32 *dz,int bDec) // 取 dt 时间中, x , y 轴 的 位 移 量
{
	F32 vxt,ds;

	vxt =  GetVx_Tacc(CY_accz,CY_v0z,dt,bDec);	//INCVELOCITY);
	ds = GetSx_Tacc(CY_accz,CY_v0z,dt,bDec);			//INCVELOCITY);  //加速
	CY_Dsz += ds;
	CY_Dzt = (I32)FtoINT(CY_Dsz);
	if(CY_Dz < 0) CY_Dzt = -CY_Dzt; // 符 号 位
	*dz = CY_Dzt - CY_Dz0;
	//--- 为 下 一 次 准 备 ------
	CY_v0z = vxt;
	CY_Dz0 = CY_Dzt;
	if(vxt < STARTVEL)
		vxt = STARTVEL;
	return vxt;
}

//-------------------------
F32 GetHighAcc(int BladeIndex) // 取高度加速度 pps
{
	F32 acc,Accmax;

	acc = m_Para.DesignPara.Blade_Info[BladeIndex].PenDownAcc ;	//
	Accmax = GetHighMaxAcc(); 
	if(acc > Accmax) acc = Accmax;
	return acc;
}


//--------------------------------------------------------

//--------斜刀程序-------------------------------------------------------
F32 CalXIEDAOdis0(I32 XIEANGLE,F32 high) //XIEANGLE --> 0.3度 ,0.01mm , high 为高度
{
	//角为刀片与水平方向的夹角,单位:步
	F32 ThisAngle=(F32)XIEANGLE * 0.3 * PI/180.0; //化为弧度值
	F32 tang = tan(ThisAngle);
	F32 len= high*tang; //求x,y合位移;  //单位：0.01mm
	//F32 D100mm = 100.0/Precision;	//x,y位移
	if(len > 10000.0) len =  10000.0;	//最大 10cm
	if(len <-10000.0) len = -10000.0;

	return len;
}
F32 Precision = 0.1;	// 精度
BOOL GetDtxy(I32 ANGLE,F32 len1, F32 *dtx, F32 *dty) //pps,0.01mm,pps,pps
{
	F32 len = len1/100.0;	//0.01mm--->mm
	F32 ThisAngle=(F32)ANGLE/zFactor;	//pps --> 弧度  *2.0f*PI/zRotate;	// (F32)m_CurrentPara1.MachinePara.ZRotate; //化为弧度值
	F32 sinx=(F32)sin(ThisAngle);		//正弦值
	F32 cosx=(F32)cos(ThisAngle);
	len /= Precision;		//mm--->pps
	*dtx=FtoINT(len*sinx);  //法线距离 pps
	*dty=FtoINT(len*cosx);	// pps
	return TRUE;
}

//仅斜刀落刀使用
void CalXIEDAOdis(long XieDaoAngle,I32 xyAngle,F32 *dtx,F32 *dty,F32 high) //0.3度, pps, pps,pps,0.01mm , high 为高度
{
	F32 len;

 	len = CalXIEDAOdis0(XieDaoAngle,high);	// len 可以为负,  将 high 化 为 x,y 合位移  //0.3度,0.01mm  0.01mm
	//求x,y切线角 , Absz 为方向角
	GetDtxy(xyAngle,len,dtx,dty); //根据角度计算, 将合位移 len 化为 dx,dy , pps,0.01mm,pps,pps
}

//斜刀
//void CalXIEDAOUpDownPenpos(long upAngle,I32 xyAngle,I32 *xpos,I32 *ypos,F32 high) //0.3度,pps, pps,pps,0.01mm  , high 为高度
//{
//   F32 dtx = 0 ,dty = 0;
//
//    CalXIEDAOdis(upAngle,xyAngle,&dtx,&dty,high); // upAngle units--> 0.3度dtx,dty units-->pps , 0.01mm
//	*xpos = -dtx;  //x 取负
//	*ypos = dty;	//y 取正
//
//}
//-------根据刀具取对应的sp号------------------
int GetPenSPNum(int SocketNo,int subindex)	//取对应的sp号
{
	int SP_num;
	int BladeIndex1;

	//------------------------------------
	SP_num = 0;	//笔
	if(SocketNo < 0 ) 				return SP_num; // 小于0为红光或其它
	if(SocketNo > MAXSOCKETINDEX) 		return SP_num; 
	BladeIndex1 = m_Para.DesignPara.Socket_Info[SocketNo].BladeIndex[subindex];
	SP_num = m_Para.DesignPara.Blade_Info[BladeIndex1].SP_number ;	//刀具sp号
	return 	SP_num;
}

//---------------------------------
F32 GetPenUpDownVel(int BladeIndex,bool bUp)  // pps 取材料中抬刀速度
{
	F32 vel,Vmax;

	if(bUp)	vel = m_Para.DesignPara.Blade_Info[BladeIndex].PenUp_vel; 	//   PPS
	else	vel = m_Para.DesignPara.Blade_Info[BladeIndex].PenDown_vel; //  PPS

	Vmax = GetMaxHighVel();  // PASS
	if(vel > Vmax) vel = Vmax;
	return vel;
}

int GetMainSocketCnt()  // 取 机型限定的主刀座数, GetTotalSocketCnt 只 取 4 机座中的刀座数, 机座数, 非刀具数
{
	int TotalSocket;	
	
	
	TotalSocket= SpecialPara.MachineHeadCnt; // 取配 置的机值
	if(TotalSocket < 0) TotalSocket = 0;
	if(TotalSocket > 4)	TotalSocket = 4;
	switch(MachineModel) // GLK 的 刀座,刀具未分, 加冲孔 可能超 4 个
	{					//  BK : old --2 个, BKL-- 3 个, BK3---3 个,
						// TK:  old --3 个, 复用时可能超
		case BKM_MACHINE:
			if(TotalSocket > 2) TotalSocket = 2;  // 半固定 	, bkm 最多 2 机头
			if(BKM3)
			{
				if(TotalSocket)	TotalSocket = 1;  // 定死 机头 , bkm3 只能一个机头
			}
			break;
		case SK_MACHINE:
		case BK_MACHINE: // 可以复机头
		case PK2_MACHINE:
		case TK_MACHINE:	
			if(TotalSocket > 3) TotalSocket = 3;  // 最多 3 个 主座
			break;				
		//case MANUALMODEL_MACHINE:
		case GLK_MACHINE:	// 多 裁 GLK
		case SC_MACHINE:
		case SC_TMACHINE:	// 
		default:
			if(TotalSocket > 4) TotalSocket = 4;
			break;
	}
	if(TotalSocket == 0) printf("\n No head! SocketCNT=0");	// 无机头 显示
	return TotalSocket;
}


//根据sp取刀座号及落刀深度(sp指令用)
int GetPenSocketAndDepth(int  SPx,float *pDepth,int *pBladeIndex,int *SubIndex)	// 对所有刀座, 含 pen,redlight,camera
{	// 返回 刀座序号 , 会超 4
	int BladeIndex1;
	int mainsocketno; // 主刀座号
	int Manualsocketno;  // 对应 CutterServer 的 刀具 索引号
	

	Manualsocketno = GetManualSocketbySpx(SPx);  // >=0,  根据 spx 取 对应  CutterServer 刀座 值
	mainsocketno = ManualSocketIndex[Manualsocketno].mainindex;	// 主刀座
	*SubIndex = ManualSocketIndex[Manualsocketno].subindex;	// 子座
	*pBladeIndex = BladeIndex1 = ManualSocketIndex[Manualsocketno].bladeindex;   //刀座对应的刀具引号(0=<BlaseNum<8)
	*pDepth = m_Para.DesignPara.Blade_Info[BladeIndex1].PenDownDepth ;   //落刀深度 units: 0.01mm
	return mainsocketno;	// >0 , 返回 主刀座号
}


void GetHeadMaxOffsetXY(F32 *pX,F32 *pY,F32 *pMinx,F32 *pMaxx,F32 *pMiny,F32 *pMaxy) //units:0.01mm value >=0 , 取机头的最大偏移量
{
	int i1,TotalSocket;
	F32 mindx,mindy,maxdx,maxdy;
	F32 dx,dy;

	//视频座 --- 忽略
	 //---红光座--- 起点
	GetSocketOffset(REDLIGHTSOCKETNO,0,&dx,&dy); // 取
	mindx =  maxdx =  dx;
	mindy =  maxdy =  dy;
	//---笔座 -----------
	GetSocketOffset(PENSOCKETNO,0,&dx,&dy); // 取偏移值
	if(dx < mindx)  mindx = dx;
	if(dx > maxdx)  maxdx = dx;
	if(dy < mindy)  mindy = dy;
	if(dy > maxdy)  maxdy = dy;	
	//----其 -------
 	TotalSocket = GetMainSocketCnt(); // 取 已设置 的 刀座数  只 取 4 机座中的刀座数
   for (i1=0;i1<TotalSocket;i1++) // 已考虑了复机座, 只 取 4 机座中的刀座数
	{
		GetSocketOffset(i1,0,&dx,&dy); // 取偏移值
		if(dx < mindx)  mindx = dx;
		if(dx > maxdx)  maxdx = dx;
		if(dy < mindy)  mindy = dy;
		if(dy > maxdy)  maxdy = dy;
		GetSocketOffset(i1,1,&dx,&dy); // 取偏移值
		if(dx < mindx)  mindx = dx;
		if(dx > maxdx)  maxdx = dx;
		if(dy < mindy)  mindy = dy;
		if(dy > maxdy)  maxdy = dy;
	}
	*pX = maxdx - mindx;
	*pY = maxdy - mindy; 
	*pMinx = mindx;
	*pMiny = mindy;
	*pMaxx = maxdx;
	*pMaxy = maxdy;   
}

F32 GetHeadXMaxOffset(F32 *pMinx,F32 *pMaxx,F32 *pMiny,F32 *pMaxy) //units: 0.01mm 取 X 轴最大偏移值
{
	F32 dx,dy;
	GetHeadMaxOffsetXY(&dx,&dy,pMinx,pMaxx,pMiny,pMaxy);
	return dx;
}

int GetManualSocketbySpx(int  spx)  // >=0, 根据 spx 取 对应  CutterServer 刀座 值
{
	int i;
	int bFind,ManualSocket;
	int bladecnt;

	bFind = 0;
	bladecnt = BladeCnt; // 不含 pen,redlight,camera
	if(bladecnt > BladeMaxno-3)	bladecnt = BladeMaxno-3;
	//在刀中查找
	for(i=0;i<bladecnt;i++)   // 由 ManualSocketIndex 定
	{
		if(ManualSocketIndex[i].spx == spx)
		{
			bFind = 1;
			break;
		}
	}
	if(!bFind)
	{
		for(i=BladeMaxno-3;i<BladeMaxno;i++) // 在 pen,redlight,camera 中找
		{
			if(ManualSocketIndex[i].spx == spx)
			{
				bFind = 1;
				break;
			}
		}
	}
	ManualSocket = i; // 已是序号, if(ManualSocket > 0) ManualSocket -= 1;	// 化为序号
	if(!bFind)	{ ManualSocket = BladeMaxno-3;}  // 未找到 , 则设为 PENSOCKET 笔
	if(ManualSocket < 0)	ManualSocket = 0;
	return ManualSocket;
}

//根据sp取座号(sp指令用)
int GetMainSocketbySpx(int  SPx,int *SubIndex)  // 取主刀座, 对所有刀座 , 含 pen,redlight,camera
{	
	int SocketMainIndex;
	int Manualsocketno;
	
	Manualsocketno = GetManualSocketbySpx(SPx); // >= 0 
	SocketMainIndex = ManualSocketIndex[Manualsocketno].mainindex;
	*SubIndex = ManualSocketIndex[Manualsocketno].subindex;
	return SocketMainIndex;
}

//int GetCurrentMainSocketbyIndex()  // 取主刀座, 对所有刀座 , 含 pen,redlight,camera
//{	
//	int i;
//
//	for(i=0;i<8;i++) //CurrentSocketNo,CurrentSubIndex
//	{
//		if(CurrentSocketNo == ManualSocketIndex[i].mainindex &&
//		   CurrentSubIndex == ManualSocketIndex[i].subindex) 
//		   	return i;
//	}
//	ESTOP0;
//	return 4;
//}


//根据sp取落刀最大深度(sp指令用)
//float GetBladeMaxDepth(int SPx)	// GetPenDownDepth(int  SPx)	
//{	
//	float depth;
//	int BladeIndex;
//	int SubIndex;
//	GetPenSocketAndDepth(SPx,&depth,&BladeIndex,&SubIndex);
//	return depth;
//}


int GetBladeIndex(unsigned spx)
{
	float depth;
	int BladeIndex;
	int SubIndex;

	GetPenSocketAndDepth(spx,&depth,&BladeIndex,&SubIndex);
	return BladeIndex;
}


//取sp对应的刀具号(sp指令用)
int GetBladeNum(int SPx)
{
	int BladeIndex,BladeNum;
	BladeIndex = GetBladeIndex(SPx);
	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	return BladeNum;
}
//int GetBladeNumBySocketA(int socketno,int subindex)  // 根据 刀座 及子号 取 刀具 号
//{
//	int BladeIndex,BladeNum;
//	if(subindex != 0) subindex = 1;
//	if(socketno > MAXSOCKETINDEX) socketno = MAXSOCKETINDEX;	//SOCKET_TOTAL_NUM;
//	if(socketno < 0) socketno = PENSOCKETNO; // 笔座
//	BladeIndex = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex];	//  
//	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//	return BladeNum;
//}
extern int ManualSocketToBladeIndex(int UserManualSocket); //// 查找 人工排序 的座号 所装刀的 刀具序号
int GetBladeNumBySocket(int socketno)  // socketno 为 人工排序 的座号 , 对应 CutterServer 的 刀具数
{
	int BladeIndex,BladeNum;

	BladeIndex = ManualSocketToBladeIndex(socketno);	// 查找 人工排序 的座号 所装刀的 刀具序号

	// GetBladeNumBySocketA
	//if(subindex != 0) subindex = 1;
	//if(socketno > MAXSOCKETINDEX) socketno = MAXSOCKETINDEX;	//SOCKET_TOTAL_NUM;
	//if(socketno < 0) socketno = PENSOCKETNO; // 笔座
	//BladeIndex = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex];	//  
	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	return BladeNum;
}

void SetBladeDirection(int socketno,int bDir)	//Only use for GLK  将刀座x的刀设置方向
{
	int BladeIndex;
	if(socketno > MAXSOCKETINDEX) socketno = MAXSOCKETINDEX;	// SOCKET_TOTAL_NUM;
	if(socketno < 0) socketno = PENSOCKETNO;  // 笔座
	BladeIndex = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[0];	//  //Only use for GLK 
	m_Para.DesignPara.Blade_Info[BladeIndex].bDir = bDir;
}

//int GetCurrentBlade(void)
//{
//	int BladeNum;
//	int BladeIndex;
//	if(CurrentSocketNo <= SOCKET_TOTAL_NUM && CurrentSocketNo >= 0)   
//	{
//		BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[0];
//		BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//	}
//	else
//	{
//		BladeNum = currentBladeNum;
//	}
//	return BladeNum;
//}

//取sp对应刀具  ,
//F32 GetBladeAcc(int SPx,bool bMutiLine) //取sp对应刀具的加速度
//{
//	int BladeIndex;
//	F32 acc;
//	F32 minacc;
//	//F32 acc3m;	//0.3G
//
//	minacc = GetMinAcc();
//	BladeIndex = GetBladeIndex(SPx);
//	if(BladeIndex >= 0 && BladeIndex != PENINDEX) //其它刀具,非笔
//	{
//		acc = m_Para.DesignPara.Blade_Info[BladeIndex].MotionAcc; // * 10.0; // 需乘 10
//		if(acc <= 0.0) acc = MachineCutting_acc ; // 已
//	}
//	else //笔
//		acc = MachineCutting_acc; //
//	if(acc < minacc) acc = minacc;
//	return acc;
//
//}

//---------------------------
//取当前 刀座+刀具的偏角和
F32 GetBladeAngle(int socketno,int subindex) // 取刀具偏转  pps , 红光返回 0
{  // change 2015.5.08, uninclude socketangle
	F32 dz;
	int index;
	F32 bladeoffsetangle;

	dz = 0.0;
	if(socketno< 0 || socketno > 3) return 0.0;		// 返回 0 度 角
	index = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex];
	bladeoffsetangle = m_Para.DesignPara.Blade_Info[index].BladeAngle; //units: 0.01度
	bladeoffsetangle *= (0.01 * PI/180.0); // units: 弧度
	bladeoffsetangle *= GetZfactor(socketno);	//units: pps
	//dz = m_Para.DesignPara.Socket_Info[socketno].BladeSocketAngle + bladeoffsetangle;	//偏角 units: pps
	dz = bladeoffsetangle;	//偏角 units: pps
	dz = FtoINT(dz);
	return dz;
}

//----------------------------------------------------
//取当前 刀座+刀具的偏角和
//不需要转向时, 偏角固定为 0.0
F32 GetCurrentAllAngle(void) //pps //取当前 刀座+刀 具 的 偏 移 角
{
	F32 dz = GetBladeAngle(CurrentSocketNo,CurrentSubIndex);
	return dz;

}

int selectIO = 0;
extern BOOL ZresetRotateReset();
//------复位 SC ?--------
// dz 为偏角
BOOL SCRotateResetA(void)	//SC_ZReset(F32 dz)
{
	return SUCCEED;
}
//{
//	int  tmp;
//	bool pausebak;
//	int nRet;
//	F32 vel;
//	int socketmodel = SocketHead(selectIO);
//
//
//	WaitMotionIdle(2000000);	// 等运动完成
//	SKChangeMa((U32)ZRESETACC);    //SET Ma
//	nRet = SUCCEED;
//	pausebak = m_Pause;
//	m_Pause = FALSE;  // 快 速 复 位 不 暂 停
//	tmp = bRealTime;
//	vel = SCZRESETVEL;
//	if(MachineModel == GLK_MACHINE )
//	{
//		if(DisX2AxisReset || GLS || GLT)	vel *= 2.0; // GLS 旋转复位速度 加倍. = 2.0vel, GLK = vel
//	}
//	else if(!(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE)) vel *=2.0;
//	bRealTime = 1;
//	if(socketmodel == ZRESETHEAD) 	nRet = ZresetRotateReset();	// ZOC 信号 复位
//	else							nRet = SCModelRotateReset(vel);
//	bRealTime = tmp;
//	m_Pause = pausebak;
//	ResetMa();	//恢复加速度
//	//錤home位置为0
//	Absz = 0;
//
//	return nRet;
//
//}

int IsIOCtr(int PenSocket,int SubIndex)  //电机控制  GetCtrModel_A, 取电机控制
{
	int CtrModel;

	//if(PenSocket<0 || PenSocket > 3) return IOCTRL;	// 超 出 4 刀 座 则 为 IO 控制
	CtrModel = GetHeadCtrValue(PenSocket,SubIndex); // GetCtrIOIndex 取控制IO序号
	if(CtrModel > 3)  	return TRUE;// 返回 真   >3为IO控制 1
	else				return FALSE; //>0,<4 电机控制 0
}
int IsMotorCtr(int PenSocket,int SubIndex)	// IsCurrentCtrMotorBlade(void) // 查 询 当 前 是 否 为 电 机 升 降 方 式
{
	int bIOctr;
	bIOctr = IsIOCtr(PenSocket,SubIndex);	// 刀具, 当 前 刀 座 号 及 子 号
	return !bIOctr;
}


// 复 位 当 前 机 ?ManualHeadReset
int ManualHeadReset(int _mmStep)  //Only use for manual, 机头手动复位 ?z 偏角 , 无方向时不会复位方向轴
{
	int nRet,socketcnt;
	//int BladeIndex;
	int bDir;
	int bIOCtrModel;
	F32 dz;


	//------------------------------------------
	nRet = SUCCEED; 
	socketcnt = GetMainSocketCnt();  // 已配置的 机头数
	if(CurrentSocketNo > socketcnt || CurrentSocketNo < 0) return SUCCEED;	//当前座不能复位
//	groupio = GetHeadGroupValue(CurrentSocketNo,CurrentSubIndex); // 选择 IO 的值
	if(CurrentSocketNo != HeadGroupValue)  // 选择 IO 值 不对
	{
		LockSelectHead(CurrentSocketNo,50); //  当 IO > 3 时, 只设置, 不等待, 不操作
		printf("\n Warning: When reset the Head != CurrentSocketNo");
	}
	//-------------------------------------------
	bIOCtrModel = IsIOCtr(CurrentSocketNo,CurrentSubIndex); //0-3,否则出错,  CurrentSocketNo 取 控制IO序号
	bDir 		= GetBladebDir(CurrentSocketNo,CurrentSubIndex);
	dz 			= GetCurrentAllAngle();	// PPS	//units: pps

	//-----U轴对0位---高度复位 ---------------------------
	if(!bIOCtrModel)	// 电机控制 		// 非IO 控制
	{
		bUreset = FALSE;	//找到原点
		nRet = HighReset(_mmStep); //Resethead用 无切换动作, 20mm , maxon or steps 已 有 sc,sc_t
		if(nRet != SUCCEED) return nRet;
		bUreset = TRUE;	//找到原点
	}
	else
		bUreset = TRUE;	//找到
	Absu = 0;	//座标清0
	currFileAbsu = 0L; 
	//SumAbsuByFunDu = 0L;	// Du 运动 函数 使用 .  终点计算用
	//----Z轴对0位---方向复位-------
	if(bDir) //需方向 , 只复位当前机头
	{
		//-------机头复位-------------
		bZreset = FALSE;
		nRet = CurrentCutRotateReset(); // 无 Z 偏移位置, 不 会置 bZreset
		if(nRet == SUCCEED || nRet == UNKNOWHEAD) 
			bZreset = TRUE;
		//--------- 转 动 到 偏 角 ---------
		if(nRet == SUCCEED)
		{
			nRet = RotatePluseTo(dz); // 转到 dz 处
			Absz = 0;
		}
		if(nRet == UNKNOWHEAD) nRet = SUCCEED;  // 手动 时不需理
	}
	return nRet;
}	 

extern void	SaveLianDong(void);	// 保存联动标志 , 暂停用
extern BkmCoor ResumLianDong(void);	// 还原联动
extern bool SelectMHead(int HeadNum); // 在SP2OUT1,2,3,4中,将 HeadNum 设为 1 其它设为 0
extern bool BKM_LianDong(int bOn); // 设 BKM 联动信号
extern void	SelHeadProc_A(int x); // 选 托 板

//----------------------------------------
int BKM_SingleHeadReset(int bHigh,int bDir,int currentsocketno_bak,int currentpensubindex_bak)
{
	F32 dz;
	int nRet = SUCCEED;

	dz = GetBladeAngle(0,0);	//(CurrentSocketNo,CurrentSubIndex);	// PPS	//units: pps
	//-----U0位--------
	if(bHigh) 		// 高 度 控 制
	{
		bUreset = FALSE;	//找到原点
		nRet = HighReset(HIGHTSIZE); //Resethead用 无切换动作, 20mm , maxon or steps 已 有 sc,sc_t
		if(nRet != SUCCEED) return nRet;
		bUreset = TRUE;	//找到原点
		Absu = 0;
	}
	//---- 方 向 复 位 -------------
	if(bDir)
	{
		nRet = CurrentCutRotateReset(); // 无 Z 偏移位置, 不 会置 bZreset
		bZreset = FALSE;
		if(nRet == SUCCEED || nRet == UNKNOWHEAD) 
			bZreset = TRUE;
		//-------- 当 前 机 头 则 --- 转 动 到 偏 角 ---------
		if((currentsocketno_bak==0 && currentpensubindex_bak == 0 )&&nRet == SUCCEED)  
		{
			nRet = RotatePluseTo(dz); // 转到 dz 处
			Absz = 0;
		}
	}
	return nRet;
}

// 取 最 大 下 降 的 高 度
F32 GetMaxDown_DecZP(F32 MaxHigh,F32 MiddleHigh)  // ZP 只影响 最大深度. pps,pps, 取最大高度 (响应 pz ) pps, 返回 pps
{
	return MaxHigh;
}
//{
//	//F32 dthigh;
//	F32 tmp = MaxHigh;
//	//if(dspstatus == DSPCUTTING)	// 自 动 切 割 状 态 的 高 度
//	//{
//		if(HpglPenDownHigh < 0l) HpglPenDownHigh = 0L; //pps
//		tmp  -= HpglPenDownHigh;
//		if(bShowKey)
//			ssprintf(" PZpps:%d ",HpglPenDownHigh);
//		if(tmp < MiddleHigh) tmp = MiddleHigh;
//	//}
//	return tmp;
//}

// 取  2级 高度差 pps,pps 返回 0.01mm
F32 GetPreDownDifferDistance(F32 targetHigh,F32 startHigh)  // 有 正 负 之 分,  pps,pps, 取最大高度 差 (响应 pz ) pps, 返回 0.01mm
{
	F32 dthigh;
	F32 tmp;// = MaxHigh;
	
	dthigh = targetHigh - startHigh;	// fabs(targetHigh - startHigh);
	tmp = FtoINT(dthigh/Ufactor);  //pps---> 0.01mm

	return tmp;	//定高度
}

F32 GetDownMiddleSpeed(F32 acc,F32 high,F32 MiddleHighPPs) // laser 取中间速度
{
	F32 Sxy1 = labs(Absu - MiddleHighPPs);
	F32 Sxy2 = labs(high - MiddleHighPPs);
	F32 Sxy = (Sxy1 > Sxy2) ? Sxy2:Sxy1;   // 取小值
	F32 vv1 = GetTaccVt(acc,Sxy/2.0,STARTVEL,INCVELOCITY); //laser Sxyz 限速
	return vv1;
}
F32 GetDownMiddleSu(F32 high,F32 MiddleHighPPs) // 取中间速度
{
	F32 Sxy1 = labs(Absu - MiddleHighPPs);
	F32 Sxy2 = labs(high - MiddleHighPPs);
	F32 Sxy = (Sxy1 > Sxy2) ? Sxy2:Sxy1;   // 取小值
	return Sxy;
}



F32 GetDistanceXY(F32 dx,F32 dy) // 求 Sxy 合 位 移
{
	F32 Sxy;
	Sxy = dx*dx;
	Sxy += dy*dy;
	Sxy = sqrt(Sxy); 
	return Sxy;
}
F32 GetDistanceXYZ(F32 dx,F32 dy,F32 dz) // 求 Sxyz 合 位
{
	F32 tmp1,tmp2,tmp3;
	F32 Sxyz;
	tmp1 = dx*dx;
	tmp2 = dy*dy;
	tmp3 = dz*dz;
	Sxyz = tmp1 + tmp2 + tmp3;
	Sxyz = sqrt(Sxyz); 
	return Sxyz;
}


//int bHighPls = 0;	// 非 pps 高度值, 快速落刀用
//I32 BladeDeepPPs[3];
void FetchAllDownGradeDepth(int BladeIndex,F32 *pMiddleHighPPs,F32 *pGrade2Depthpps,int bF_ZP) //  斜切割刀 分层切割 需 数据 位置 浜?  , 取刀具 2 级落刀深度
{
	F32 MiddleHighPPs,MaxHighPPs,maxhigh;
	F32 Maxdepth,middlehigh;

	//-----------------------------------
	Maxdepth = m_Para.DesignPara.Blade_Info[BladeIndex].PenDownDepth ;   //落刀深度 units: 0.01mm
	middlehigh = Maxdepth - m_Para.GaoDu - m_Para.MaterialDepth; //第一次落刀所有位置 , units: 0.01mm
	if(middlehigh < 0.0) middlehigh = 0.0;
	MiddleHighPPs = FtoINT(middlehigh*Ufactor);	//0.01mm--->pps 
	MaxHighPPs = FtoINT(Maxdepth*Ufactor); // 大 深 度 0.01mm ---> pps
	//----- 保存 -----
	if(bF_ZP && dspstatus == DSPCUTTING)
		maxhigh = GetMaxDown_DecZP(MaxHighPPs,MiddleHighPPs); // 响 应 F_ZP 指 令 pps,pps, 返回 pps
	else		
		maxhigh = MaxHighPPs;
	*pMiddleHighPPs 	= MiddleHighPPs;	// 1 级落刀深度
	*pGrade2Depthpps	= maxhigh;			// 2 级落渡度, 响应 F_ZP 后的深 度, >= MiddleHighPPs
}

int GetXunHangPPs(int BladeIndex,I32 absx,I32 absy)  // 高度巡航 高度
{
	return 0;
}

//I32 lastFileDu = 0L;  // 文件 高度 值
F32 GetDownGradeDepthPPs(int DownGrade,int BladeIndex,I32 absx,I32 absy,int Comp)  //0--normal,1--all, 2--no lastFileDu, pps 取刀具的最终 绝对 高度值 ,为响应 F_ZP 后的值
{
	F32 MiddleHighPPs,maxhighPPs;
	F32 targetAbshigh,offsethighpps;
	int bRepZP = 0;	 // 响应 ZP 指令

	if(dspstatus == DSPCUTTING) bRepZP = 1;	// 切割状态需响应 ZP 分层
	FetchAllDownGradeDepth(BladeIndex,&MiddleHighPPs,&maxhighPPs,bRepZP); // 斜切割刀 分层切割 需 数据 位置 配合   , maxhighPPs 为响应 F_ZP 后的值
	switch(DownGrade)
	{
		case 0: 	//-抬到顶
			targetAbshigh = 0.0;
			break;
		case 1:		//-落刀中间
			targetAbshigh = MiddleHighPPs;	//  Maxdepth - m_Para.GaoDu - m_Para.MaterialDepth;
			break;
		default:	//落刀底
			targetAbshigh = maxhighPPs;	//	响应 F_ZP后的高度 值
			if(Comp){ // 需补
				offsethighpps = GetXunHangPPs(BladeIndex,absx,absy);
				targetAbshigh += offsethighpps;
				if(bShowKey)
					ssprintf(" XHpps:%-3.0f",offsethighpps); // 巡航 高 度
				if(Comp !=2) // Comp=2 不加 lastFileDu
				{
					targetAbshigh += currFileAbsu;	//lastFileDu;	// 高度偏移值 unit:pps, PenDu 值与文件相关, 新文件则清 0
					if(bShowKey)
						ssprintf(" PHpps:%-3.0f",offsethighpps); // PH 高度
				}
			}
			break;
	}
	return targetAbshigh;	// 返回最终高度值
}


//F32 GetMiddleDepthPPs(int BladeIndex)  // 取刀具的 中点的 绝对 高度值
//{
//	F32 MiddleHighPPs,maxhighPPs;
//	int bRepZP = 0;	 // 响应 ZP 指令
//
//	if(dspstatus == DSPCUTTING) bRepZP = 1;	// 切割状态需响应 ZP 分层
//	FetchAllDownGradeDepth(BladeIndex,&MiddleHighPPs,&maxhighPPs,bRepZP); // 斜切割刀 分层切割 需 数据 位置 配合   , maxhighPPs 为响应 F_ZP 后的值
//
//	return MiddleHighPPs;	// 返回最终高度值
//}
//  计算 抬落运动 合速度
//F32 GetPenHeSpeedAcc(F32 dtx,F32 dty,F32 targetAbshigh,F32 vvel,F32 *pacc) // 计算 抬落运动 合速度
//{
//	F32 Sxy,downhighpps,vel;
//
//	vel = vvel;
//	Sxy = GetDistanceXY(dtx,dty);// 计算 移 动 距离
//	downhighpps = fabs(targetAbshigh - Absu);
//	Sxy = GetDistanceXY(Sxy,downhighpps);// 计算合距离,	F32 Sxy = prehigh*prehigh;
//	//GetDriverS_maxvacc_pen(&vel,pacc,Sxy); // 抬落刀, 计算 vel, 响 应 时 间 限 速 // 根 据 Sxy 调 整 vt + acc
//	return vel;
//}

//void FetchXieDaoXYoffset(F32 targetHighPPs,F32  startHighPPs,I32 *pdx,I32 *pdy)
//{
//	F32 upAngle,prehigh; // prehigh-->0.01mm
//	upAngle = m_Para.ExpandPara[(25+CurrentSocketNo)];	// 斜刀 斜切角度, CurrentSocketNo 表 当前主刀座 //units: 0.3度 26,27,28
//	prehigh = GetPreDownDifferDistance(targetHighPPs,startHighPPs); // prehigh 为 正 或 负 , 取高度差,  pps,pps, 返  0.01mm
//	//------- 将 prehigh 换算成 dtx,dty , prehigh 只跟 落刀等级有关 , 跟落刀补偿无关 -------
//	CalXIEDAOUpDownPenpos(upAngle,Absz,pdx,pdy,prehigh);  // 取 dtx,dty 偏移量, 0.3度, pps,pps,0.01mm 斜刀
//}
//void FetchXieDaoFirstOffset(F32 *pdx,F32 *pdy)	// 取斜刀 斜切面偏移量,并换算成 dx,dy的值, 作用 加力
//{
//	F32 ComHigh;
//	ComHigh = m_Para.ExpandPara[45];	//  斜切面偏移量  200.0;	;	//units: 0.2mm
//	GetDtxy((Absz+zRotate/4),ComHigh,pdx,pdy); //斜切面前移 ComHigh,Absz, 计算 ddx,ddy 分量 , pps,0.01mm,pps,pps
//}


// prehigh 高度值 只与 F_ZP, 最大深度 , 落刀档位 相关, 与 落刀补偿无关. 因为 prehigh 为计算 斜刀平移的.

// 取 抬落刀速度 索引
//static int GetUpDownVelGrade(F32 tarPosPPs,int currentGrade)	// 取速度 索引 ,  tarPos 为目标点, DownGrade 下落 等级
//{
//
//	switch(currentGrade)  //  注: 不跨段
//	{
//		case 0:	// 顶 , 可以 找厚度 -->0,1
//			return 0;	// 上升 或不动 , 	 空抬  速度  return UpUPVel;
//		case 1:	// 中间, 可以 找厚度
//			//与等级无关, 只与 上升下 降 方向相关
//			if(tarPosPPs > Absu)   	return 1;	// 下降   , 	veldn 料 落 速度
//			else 					return 0;	// 上升 或不动, velup 料 抬  速度
//		default: //2  2级, 最低, 不能 找厚度,
//			//与等级无关, 只与 上升下 降 方向相关
//			if(tarPosPPs > Absu)   	return 1;	// 下降   , 	veldn 料 落 速度
//			else 					return 2;	// 上升 或不动, velup 料 抬  速度
//	}
//}


//static F32 GetGradeVel(F32 *vellist,F32 tarPospps,int grade)  // 取等级速度
//{
//	int indexVel;
//	F32 vel;
//	// vellist 的位置, [0]--- 空抬速度, [1]-- 下降速度 , [2]----- 上升速度
//	indexVel = GetUpDownVelGrade(tarPospps,grade); // 速度索引
//	vel = vellist[indexVel];
//	return vel;
//}

//F32 FetchMaoshuaFactor(int milltype)	// 根据 型号 取 铣刀 步长 因子
//{
//	F32 MaoshuaFactor;
//	switch(milltype)  //MillType
//	{
//		case 4:	// 120 铣刀 头 , 2mm,10mm
//			MaoshuaFactor 	= 0.32*6000.0/20000.0*Getufactor(); // Ufactor2_3KW;
//			break;
//		case 0:	// 1kw 铣刀 2mm,2mm 导程
//			MaoshuaFactor 	= 1.6f*6000.0/20000.0*Getufactor(); // Ufactor2_1KW;
//			break;
//		case 2: // 1kw / 1.8kw 10mm 导程
//		case 1: // 3.6kw 铣刀 10mm,10mm
//		default:// 3.6kw 铣刀 10mm,10mm
//			MaoshuaFactor 	= 0.32*6000.0/20000.0*Getufactor(); //Ufactor2_3KW;
//			break;
//	}
//	return MaoshuaFactor;
//}

//static F32 GetMaoshuaDps(int grade)	// 无高度巡航,  0--最高座标, 1---中间座标 , 2-- 最低座标,   取毛刷深度
//{
//	return 0.0;
//	F32 DhighPPs,DhighPPs1,offsethighpps; // 毛刷 底 深度
//	F32 MhighPPs; // 毛刷 中 深度
//	F32 factor2;
//	//----- 毛刷 落到位 -------
//	DhighPPs = CombinData(&m_Para.ExpandPara[153],2); // 0.01mm
//	factor2 = FetchMaoshuaFactor(MillType);
//	//else 				factor2 = Ufactor2_1KW;
//	DhighPPs *= factor2;	// 0.01mm--> PPS
//	DhighPPs = FtoINT(DhighPPs);
//	MhighPPs = FtoINT(1000.0*factor2);	// 上抬 1cm
//	MhighPPs = DhighPPs - MhighPPs;
//	if(MhighPPs < 0.0)	MhighPPs = 0.0;
//
//	offsethighpps = GetOffsetHighPPs(Absx,Absy)*1.6; // 返回: pps取高度巡航 的高度补偿值
//	//targetAbshigh += offsethighpps;
//	DhighPPs1 = DhighPPs + offsethighpps;	// 高度巡航 值
//
//	//------------------------------------
//	if(grade == 0)			return 0.0;
//	else if(grade == 2) 	return DhighPPs1;	// 最大 深度
//	else					return MhighPPs;	// 中间 深度
//}

//static I32 High2LenLimit(F32 absh1,f32 absh2) // 返回 第 2 高度 值
//{
//
//	F32 dth;
//	F32 factor2;
//	F32 dH,Maoh,Principalh;
//	factor2 = FetchMaoshuaFactor(MillType);
//	//if(MillType) 	factor2 = Ufactor2_3KW;
//	//#define DISTANCE3CM 5000.0F	// 5CM 高度差
//	dH = 5000.0f;	// 5cm
//	if(MillType == 2 || MillType == 0) dH = 3500.0f;  // 1kw,1.8kw, 2mm,2mm; 2mm,10mm
//	Maoh = absh2/factor2;	// pps-->0.01mm //if(MillType == 2) dH = 4500.0f;	// 1.8kw,10mm 导程
//	Principalh = absh1/Ufactor;	// pps-->0.01mm //dk = factor2/Ufactor;    // absh2 毛刷
//	dth = Principalh - Maoh;	//absh1 - absh2/dk;	// 将 第2 高度 转为 1 高度 相同单位.  1.6 是 第 2 高度 系数
//	//_3cmppsh = dH * Ufactor;		// 50mm --> pps
//	if(dth > dH)	//if(dth > _3cmppsh)	// 最大 高度差 只能是 5cm
//	{
//		absh2 = absh1/Ufactor - dH; // units: 0.01mm
//		absh2 *= factor2;	// 0.01mm-->PPS
//		if(absh2 < 0.0)	absh2 = 0.0;
//	}
//
//	return FtoINT(absh2);
//}

// ---- 落/抬 铣刀  1-->2 (grade=1), 2--1(grade=2)---penDownPos------


//-------- 测试材料厚度 , 让毛刷 刚落 材媳面 -----------
//extern int MaterialThicknessCHK();  // 利用 第 2 高?检测材料厚度 CombinData;

//int bFindThickness = 0; // 需要 找材料 厚度 , 需要切割前设置
// SecondH_sa_Move() 单独动作
//-------- 双高度 铣刀机头 的抬落 ------------
//int DblMillUpDown(int BladeIndex,int DownGrade)	// 不关 铣刀  CurrentDownGrade 碧? 双高度  铣刀 抬/ 落刀
//{
//	F32 vel,acc;
//	F32 MiddleHighPPs,tarAbshigh;
//	int nRet;
//	//int bFindthick;
//	F32 penUpDownVel[3];
//	F32 penDownPos[3];	//
//	//int bDown;
//
//
//	//---------- 等级合法判断 -----------
//	//int BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//	if(DownGrade < 0 || DownGrade >2 )
//	{printf("\n Mill call error!"); ESTOP0;	return FUNCCALLERROR;}	// 函数调用错误, SUCCEED;	//负则返回
//
//	//----------- 取 抬落刀 的各 档速度 -------
//	FetchUpDownVel(BladeIndex,penUpDownVel); // 0--空抬速度, 1-- 料 落速度 , 2--- 料抬速度
//
//	//----------- 取等级高度 值---------------------
//	nRet = SUCCEED;
//	acc = GetHighAcc(BladeIndex);	//  取 加  速 度
//	tarAbshigh = GetDownGradeDepthPPs(DownGrade,BladeIndex,Absx,Absy,1); // 有高度巡航值,  取刀具的最终 绝对 高度值
//	MiddleHighPPs = GetMiddleDepthPPs(BladeIndex);			// 取 刀具的 中 点 绝对 高度值
//	//--- 保存 3 级 高度值 ---------
//	penDownPos[0] = 0.0;
//	penDownPos[1] = MiddleHighPPs;
//	penDownPos[2] = tarAbshigh;
//
//	//------ 抬 落 速度 --------
//	vel = GetGradeVel(penUpDownVel,tarAbshigh,CurrentDownGrade);	// 取速度
//
//	//--------------- 落刀 ----------------------
//	switch(CurrentDownGrade)  // 由当前落刀等级 定
//	{
//		case 0:	// 落刀 , 可以 找厚度
//		{
//			switch(DownGrade)	// 目标 等级
//			{
//				case 0:		// 0-->0
//					vel = GetGradeVel(penUpDownVel,penDownPos[0],0);	//0-->1 取速度
//					nRet = SimultaneUpDown(penDownPos[0],GetMaoshuaDps(0),vel,acc);	//0-->0 同时运动
//					break;
//					//return nRet;	// 直接返回
//				case 1:		// 0-->1, 可找厚度
//					//------ 0-->1 落刀 --------
//					vel = GetGradeVel(penUpDownVel,penDownPos[1],0);	//0-->1 取速度
//					nRet = SimultaneUpDown(penDownPos[1],GetMaoshuaDps(1),vel,acc);	//0-->1 同时运动
//					break;
//				default:	// 0-->2 , 分段, 可找厚度
//					if(Absu < penDownPos[1])	// 需 0-->1 落刀 , 防止 抬刀
//					{
//					//------ 0-->1 落刀 --------
//					vel = GetGradeVel(penUpDownVel,penDownPos[1],0);	//0-->1 取速度
//					nRet = SimultaneUpDown(penDownPos[1],GetMaoshuaDps(1),vel,acc);	//0-->1 同时运动
//					}
//					//------ 1-->2 落刀 , 非同时---------
//					#define GRADE2TO1 0		// 抬起
//					#define GRADE1TO2 1		// 落下
//					vel = GetGradeVel(penUpDownVel,penDownPos[2],1);	//1-->2 取速度
//					nRet = DblMillUpDown_A(GRADE1TO2,penDownPos,vel,acc); //1-->2 1 到 2 下落
//					break;
//			}
//
//			break;
//		}
//		case 1:	// 中间, 可以 不找厚度
//			switch(DownGrade)	// 目标 等级
//			{
//				case 0:		// 1-->0
//					nRet = SimultaneUpDown(penDownPos[0],GetMaoshuaDps(0),vel,acc);	//1-->0 抬到 顶,  同时运动
//					break;
//				case 1:		// 1-->1
//					return SUCCEED;	// 直接返回
//				default:	// 1-->2
//					nRet = DblMillUpDown_A(GRADE1TO2,penDownPos,vel,acc); //1-->2  1 到 2 下落
//					//if(nRet != SUCCEED) 	return nRet;
//					break;
//			}
//
//			break;
//		default: // 2级, 最低, 不能 找厚度
//			switch(DownGrade)	// 目标 等级
//			{
//				case 0:		// 2-->0 , 分段
//					//-------2-->1 --------
//					if(Absu > penDownPos[1])	// 防落刀, 需 向上 运动
//					{
//					vel = GetGradeVel(penUpDownVel,penDownPos[1],2);	//2->1 取速度
//					nRet = DblMillUpDown_A(GRADE2TO1,penDownPos,vel,acc); //2-->1, 2 到 1 抬起
//					if(nRet != SUCCEED) 	return nRet;
//					}
//					//-------1-->0 --------
//					vel = GetGradeVel(penUpDownVel,penDownPos[0],1);	//1-->0 取速度
//					nRet = SimultaneUpDown(penDownPos[0],GetMaoshuaDps(0),vel,acc);	//1-->0 同时运动
//
//					break;
//				case 1:		// 2-->1
//					nRet = DblMillUpDown_A(GRADE2TO1,penDownPos,vel,acc); //2-->1,  2 到 1 抬起
//					//if(nRet != SUCCEED) 	return nRet;
//					break;
//				default:	// 2-->2 GetMaoshuaDps(1) 取毛刷最大 深度
//					nRet = SimultaneUpDown(penDownPos[2],GetMaoshuaDps(2),vel,acc);	//2-->2 同时运动
//					//  不能返回, 有高度巡航 , return SUCCEED;	// 直接返回
//					break;
//			}
//			break;
//	}
//	return nRet;
//}
extern void StartPenUpDownTimer(int tms);
//extern void StopPenUpDownTimer();
//extern void PenUpDownTimerChk();

int chktime = 100;	// 100ms
//电机抬落刀控制
//SPx---sp值 , DownGrade---落刀等级,0---不落,1---落到中间,>=2---落到底
//Maxdepth 单位: 0.01mm
//抬落刀需禁暂停
I16  MotorBladeUpDown(int BladeIndex, int DownGrade) // 不开关 振动刀,吸气 , 不等待
{
	return SUCCEED;
}


//电机抬落刀控制
//SPx---sp值 , DownGrade---落刀等级,0---不落,1---落到中间,>=2---落到底
//Maxdepth 单位: 0.01mm


int GetLockHead()
{
	return selectIO;
}
int SetLockHead(int selectIOval)
{
	int selectIObk = selectIO;
	//---------- 当 IO > 3 时, 只设置HeadGroupValue, 不等待, 不操作 ---------
	switch(selectIOval)  // 2014.12.12 change 真 值 表
	{
		case MOTORSOCKET1: //0 10, 刀1  XO12 = 0;
			selectIO = HeadGroupValue = 0;
			if(MainBoardNo == 0)	OUT12 = 0;
			else					OUT24 = 0;
			OUT20 = 1;
			break;
		case MOTORSOCKET2:	//1 11, 刀2	XO12 = 1;
			selectIO = HeadGroupValue = 1;
			if(MainBoardNo == 0)	OUT12 = 1;
			else					OUT24 = 1;
			OUT20 = 1;
			break;
		case MOTORSOCKET3:	//2 00, 机头3
			selectIO = HeadGroupValue = 2;
			if(MainBoardNo == 0)	OUT12 = 0;
			else					OUT24 = 0;
			OUT20 = 0;
			break;
		case MOTORSOCKET4:	//3 01, 机头4
			selectIO = HeadGroupValue = 3;
			if(MainBoardNo == 0)	OUT12 = 1;
			else					OUT24 = 1;
			OUT20 = 0;
			break;
		default:
			break;
	}
	WriteDspIO();
	DELAY_US(1000);	// 1ms , 测试 用
	return selectIObk;	// 返回上次值
}

//锁住 选择中的机头
void LockSelectHead(int selectIOval,int Tms)  // 当 IO > 3 时 , 不等待, 不操作 , 只能 0~3,
{
	U32 Tus;

	//---------- 当 IO > 3 时, 只设置HeadGroupValue, 不等待, 不操作 ---------
	if(selectIOval < 0){ HeadGroupValue = selectIOval;	return;}	//SocketNo = 0;
	if(selectIOval > 3){ HeadGroupValue = selectIOval;	return;}	//SocketNo = 3;
	if(HeadGroupValue == selectIOval)	return;	// 已是同一座

	//-------------------------------------
	Tus = (I32)Tms*1000L;
	if(Tus < 100) Tus = 100;
	if(selectIOval != selectIO)
	{	
		WaitMotionIdle(2000000);	// 等运动完成
	}		// Fpga 50ms
	DELAY_US(Tus);	//50ms

	SetLockHead(selectIOval);// 2014.12.12 change 真 值 表

}

extern int GetBKM_HeadNum();	// 取当前工作机头号
//-------取 z 编码器 --------------------
//I32 GetZEncoderValue(void)  //Only use for SKReset ,   SC,SCT,GLK 不会用到 该函数 SC 式复位不用编码器
//{
//	I32 Coor1;
//	int headmodel;
//
//	headmodel = SocketHead(HeadGroupValue); // When head reset , CurrentSocket is not EQU HeadGroupValue, use IO 复位用
//
//	if(headmodel == MAXONHEAD)	// maxon 机头只接到 Z
//	{
//		Coor1 = (I32)FpgaDataBlock.Value.Encode3Value.all;
//	}
//	else	//非 Maxon 电机
//	{
//		//if(BKM3_MACHINE) // BKM3 的 旋转编码器的写取
//		//{
//		//	if(GetBKM_HeadNum()==1) // 托板 1
//		//		Coor1 = (I32)FpgaDataBlock.Value.Encode3Value.all; // 机头 1
//		//	else	// 托板 2
//		//		Coor1 = (I32)FpgaDataBlock.Value.Encode5Value.all; // 机头 1
//		//}
//		//else
//		if(HeadGroupValue == 0) // 复位时 以 选择 io 判断 机头
//		{
//			Coor1 = (I32)FpgaDataBlock.Value.Encode3Value.all; // 机头 1
//		}
//		else if(HeadGroupValue == 1)
//		{
//			Coor1 = (I32)FpgaDataBlock.Value.Encode5Value.all; // 机头 2
//		}
//		else if(HeadGroupValue == 2)
//		{
//			Coor1 = (I32)FpgaDataBlock.Value.Encode1Value.all; // 机头 3
//		}
//		else // socket4 无编码器
//		{
//			Coor1 = 0l;
//		}
//	}
//	return Coor1;
//}


//Only use for DELTAMOTOR2 heads
//void GetZZEncoderValue(I32 *z1,I32 *z2,I32 *z3)
//{
//	*z1 = (I32)FpgaDataBlock.Value.Encode3Value.all;
//	*z2 = (I32)FpgaDataBlock.Value.Encode5Value.all;	// 机头 2
//	*z3 = (I32)FpgaDataBlock.Value.Encode1Value.all;
//}
////Only use for DELTAMOTOR2 heads
//void GetHHEncoderValue(I32 *h1,I32 *h2,I32 *h3)
//{
//	*h1 = (I32)FpgaDataBlock.Value.Encode4Value.all;
//	*h2 = (I32)FpgaDataBlock.Value.Encode6Value.all;	// 机头 2
//	*h3 = (I32)FpgaDataBlock.Value.Encode2Value.all;
//}

//Only use for DELTAMOTOR2 heads
// 保证 encoder : PPS = 1:1
int H1cnttoreset = 0; // 切换机头高度复位
int H2cnttoreset = 0; // 切换机头高度复位
int H3cnttoreset = 0; // 切换机头高度复位
int H4cnttoreset = 0; // 切换机头高度复
void CorrectlyAbszuCoor(I32 *dz,I32 dz2,I32 dz3,I32 *dh,I32 dh2,I32 dh3) // dz ,dh   z,h的总差值
{
	I32 Z,H;
	I32 dz1,dh1;
	//int Hcnttoreset;

	//----------------------
	dz1 = *dz; Z=0L;
	dh1 = *dh; H=0L;
	switch(selectIO)  // 复位时 以选择 IO 值判断 哪一机头
	{
		case 0:  // socket1
			Z = dz1 + Head1dtz;
			//if(!bZCurrent)	{Head1dtz = Z; Z = 0l;} //Z 非当前刀 (还需下恢岬母椿)
			//else			Head1dtz = 0l;
			Head1dtz = 0l;
			Head2dtz += dz2;
			Head3dtz += dz3;	//  
			H = dh1 + Head1dth;
			//if(!bHCurrent)	{Head1dth = H; H = 0l;} //h 非当 (还需下一轴复)
			//else			Head1dth = 0l;
			Head1dth = 0l;
			Head2dth += dh2;
			Head3dth += dh3;	//  
			if(H != 0L)	H1cnttoreset++;
			if(H1cnttoreset >= 15){H1cnttoreset = 0;	H = MAXHIGHPPSERR*2; }// 复位 //Absu -= ddh;
			break;

		case 1: // socket2
			Z = dz2 + Head2dtz;
			Head1dtz += dz1;
			Head2dtz =  0l;
			Head3dtz += dz3;	//  
			H = dh2 + Head2dth;
			Head1dth += dh1;
			Head2dth =  0l;
			Head3dth += dh3;	//  
			if(H != 0L)	H2cnttoreset++;
			if(H2cnttoreset >= 15){H2cnttoreset = 0;	H = MAXHIGHPPSERR*2; }// 复位 //Absu -= ddh;
			break;
		case 2: // socket3
			Z = dz3 + Head3dtz;
			Head1dtz += dz1;
			Head2dtz += dz2;
			Head3dtz =  0l;	//  
			H = dh3 + Head3dth;
			Head1dth += dh1;
			Head2dth += dh2;
			Head3dth += 0l;	//  
			if(H != 0L)	H3cnttoreset++;
			if(H3cnttoreset >= 15){H3cnttoreset = 0;	H = MAXHIGHPPSERR*2; }// 复位 //Absu -= ddh;
			break;
		case 3: //socket4
			Z = 0l;
			Head1dtz += dz1;
			Head2dtz += dz2;
			Head3dtz += dz3;	//  
			H = 0;
			Head1dth += dh1;
			Head2dth += dh2;
			Head3dth += dh3;	//  
			if(H != 0L)	H4cnttoreset++;
			if(H4cnttoreset >= 15){H4cnttoreset = 0;	H = MAXHIGHPPSERR*2; }// 复位 //Absu -= ddh;
			break;
		default:
			break;
	}
	
	{  // 直接补偿
		F32 ddz = 0.0;
		if(labs(Z) <= MAXROTATEPPSERR+2) {ddz = -Z; Z = 0L;}
		if(labs(H) <= MAXHIGHPPSERR+2)	{ H = 0L;}
		if(ddz != 0L)	// || ddh != 0L
		{
			//if(ddh != 0L)	Hcnttoreset++;// 忽略 高度
			DYunMove_Line6(0.0,0.0,ddz,0.0,0.0,0.0,STARTVEL,NOPAUSE,1.0,NOFILEUZ,MachineResetAcc ); //CorrectlyAbszuCoor  移动 后 Absu,Absz 恢复原值
			Absz -= (I32)ddz;	// 恢复
		}
	}
	
	*dz = Z;	//返回 z 误差
	*dh = H;    //返回 h 误差
	printf("\n dz1=");
	printf2C(dz1,DECFORMAT);
	printf(", dz2=");
	printf2C(dz2,DECFORMAT);
	printf(", dz3=");
	printf2C(dz3,DECFORMAT);
	printf(", dh1=");
	printf2C(dh1,DECFORMAT);
	printf(", dh2=");
	printf2C(dh2,DECFORMAT);
	printf(", dh3=");
	printf2C(dh3,DECFORMAT);
	printf("\n 总误差:Z=");
	printf2C(Z,DECFORMAT);
	printf(",H=");
	printf2C(H,DECFORMAT);
}

// 保存 z,h 的0位偏差值
void SaveResetAbszuCoor(void) //Clear Absz, Absu, 保存 z,h 的0位偏差值
{
// 保存偏差值后, 绝对座标需清0
	switch(selectIO) // 复位时 以选择 IO 值判断 一机头
	{
		case 0:  // socket1
			Head1dtz += Absz;
			Head1dth += Absu;
			break;

		case 1: // socket2
			Head2dtz += Absz;
			Head2dth += Absu;
			break;
		case 2: // socket3
			Head3dtz +=  Absz;	//  
			Head3dth +=  Absu;	//  
			break;
		case 3: //socket4
			break;
		default:
			break;
	}
	Absz = 0l;
	Absu = 0l;
}

//----- z 是否静止 ---------
//void WaitZReach(I32 *pz1,I32 *pz2,I32 *pz3,I32 *ph1,I32 *ph2,I32 *ph3,int tms)	// X,Y 不在等待之列   Only for Delta2 and PPT1 PPT2
//{
//	int cnt,cntno;
//	I32 Coor1,Coor2;
//	I32 Coor3,Coor4;
//	I32 Coor5,Coor6;
//	CPU_SR_ALLOC();
//
//
//	DisableInterrupt;
//	GetZZEncoderValue(&Coor1,&Coor2,&Coor3);
//	GetHHEncoderValue(&Coor4,&Coor5,&Coor6);
//	EnableInterrupt;
//	cntno = tms/50+1;
//	cnt = 0;
//	while(1)	//2s
//	{
//		cnt++;
//		DELAY_US(50000);
//		DisableInterrupt;
//		GetZZEncoderValue(pz1,pz2,pz3);
//		GetHHEncoderValue(ph1,ph2,ph3);
//		EnableInterrupt;
//		if((Coor1 == *pz1) && (Coor2 == *pz2)&& (Coor3 == *pz3)
//		 &&(Coor4 == *ph1) && (Coor5 == *ph2)&& (Coor6 == *ph3)) break;
//		if(cnt >= cntno) 		break;	//2s
//		Coor1 = *pz1;
//		Coor2 = *pz2;
//		Coor3 = *pz3;
//		Coor4 = *ph1;
//		Coor5 = *ph2;
//		Coor6 = *ph3;
//	}
//	printf("\n cnt = ");
//	printf2B((U16)cnt,DECFORMAT);
//
//}

// Only use for DELTA motor2 , PPT1 --- PPT2
void LockHead_HSvon(int bLock)  // 台达2 , 非 EK
{
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON4 = bLock;  //H
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON6 = bLock; //H
	Write4IOCtrlToFPGA(); //直接写入
	
}
void LockHead_RSvon(int bLock)  //台达2 , 非 EK
{
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON3 = bLock;  //R
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bLock; //R
	Write4IOCtrlToFPGA(); //直接写入
}

//----BK maxon 机头切换专用 --------
// 不 需 要 软 件 切 换  影 响
//int BkMaxonHighRotateChange(int mainsocketno,int subindex)	// MAXON 机头切换 含高度 , 旋转
//{
//	int nRet,bDir,bladeindex,bladeno;
//	int breset = 1;
//	nRet = SUCCEED;
//
//	//----------已锁上, 不需要复位---------------
//	//groupio = GetHeadGroupValue(mainsocketno,subindex);
//	if(mainsocketno == HeadGroupValue )  // 已到 或 已锁住 则返回
//	{
//		if(bUreset && bZreset) 	return SUCCEED;
//	}
//	if(mainsocketno == selectIO) breset = 0;// 已锁住
//	bDir = GetBladebDir(mainsocketno,subindex);	// 取刀方向
//	//------------------------------
//	LockSelectHead(mainsocketno,50);	//当 IO > 3 时, 只设置, 不等待, 不操作  非电机切换则不改变 ,自动同步运动
//	if(breset)	ClearHeadMotorError();	//松开 后再锁电机, 并清除错误 (bk,sk,sc,sct,ek,delta,etc)
//	DELAY_US(50000);
//	//-------高度-------------
//	if(breset || bUreset==FALSE)
//	{
//		bUreset = FALSE;	//找到原点
//		nRet = HighReset(5); //无机头一定返回 SUCCEED , , 无切换动作, 5mm , maxon or steps 已 有 sc,sc_t
//		if(nRet != SUCCEED) return nRet;
//		bUreset = TRUE;	//找到原点
//	}
//	//------旋转 , 铣刀 不能 转动 ---------------
//	bladeindex = m_Para.DesignPara.Socket_Info[mainsocketno].BladeIndex[subindex];
//	if(bladeindex > MAXBLADEINDEX)	{ printf("\n blade para error!"); bladeindex = MAXBLADEINDEX;}
//	bladeno = m_Para.DesignPara.Blade_Info[bladeindex].BladeNum;
//	if(bladeno != MILLING  &&
//	   bladeno != MILLING1 &&
//	   bladeno != MILLING2 &&
//	   bladeno != MILLING3 )  // 无机头 或 铣刀 不需要 旋转复位
//	{
//		nRet = SUCCEED;
//		if(breset || bZreset==FALSE)
//		{
//			if(bDir)	nRet = RotateReset();	//无 Z 偏移位置,无机头一定返回 SUCCEED , 无切换动作
//		}
//	}
//	if(nRet != SUCCEED) return nRet;
//	bZreset = TRUE; //找到原点
//	return nRet;
//}

extern int GetCurrentDefferent(I32 *px,int bRotate); // 取 当前 差值 , 返回  真假
// 调用程序需保证 mainsocketno,subindex 是 刀,笔,红光,摄像 座的一种, 若非 pen,redlight,camera, 需保证在 BladeCnt 中 ,否则报错
int BkUnMaxonHighRotateChange(int mainsocketno,int subindex)	// BK 非 MAXON 机头切 换
{
	I32 zCom,hCom; // 此 处 变 化 量 zCom,hCom 无 用 .
	int nRet1,nRet;
	int headmodel,bDir;
	int ManualSocketNo,bladeno,bladeindex;
	I32 errVal = 0L;


	//------------- 是否已切换 ------------

	// 刀座号转换为 对应 CutterServer 的 刀具 座号 ,人工刀具 序号
	ManualSocketNo = SocketToManualIndex(mainsocketno,subindex);  //ManualSocketIndex 刀座号转换为 对应 CutterServer 的 刀具 座?,人工刀具 序号
	if(ManualSocketNo >= BladeMaxno )
	{
		printf("\n BkUnMaxon head Change error!");  // 机切换 出错 , 超范围
		ESTOP0;	return FUNCCALLERROR;	// 程序调用出错 , 进入报警程序
	}
	if(ManualSocketNo<(BladeMaxno-3) && ManualSocketNo>BladeCnt )  // 使用了 未设置的刀具
	{
		printf("\n Used unset blade!");  // 机头切换 出错 , 超范围
		ESTOP0;	return FUNCCALLERROR;	// 程序调用出错 , 进入报警程序
	}

	//--------机头高度复位-------------
	bDir = GetSocketbDir( mainsocketno); // 取 主 刀 座 是 否 需要 方 向 ,
									// 当为 PPT,PTM 时 与 GetBladebDir 不 同 , 其 它 相 同
	nRet1 = nRet = SUCCEED;
	ChangeBladeTo(ManualSocketNo,&zCom,&hCom); // 设置 SelectIO 的值, 无 切 换 时, zCom,hCom = 0, 会 检 测 机 头 是 否 需 切换, 得 zCom 的 z变化值,hCom 切换后 u变化值
	headmodel = SocketHead(mainsocketno);
	if(headmodel == MAM_DHEAD)	return nRet;// 标记机头 , 无高度, 无旋转   // 返回 成功
	//------ HighReset 机 头 有 高 度 就 得 复 位, 与 刀 具 无 关 ---高度-----报警或误差太大-----------------------
//	if(headmodel == DELTAHEAD || headmodel == PTMHEAD || headmodel == ZRESETHEAD)// PTMSHEAD 无高度  //Absz,Absu已 = 0, PTM  台达, MAXON 有高度  ,PPT 无 高 ?
//	{
//		if(labs(hCom) > MAXHIGHPPSERR || (bUreset == FALSE))	//Absz,Absu = 0, 重新复位
//		{
//			if(bUreset && GetCurrentDefferent(&errVal,0))	// PK2 差值 为0. 已复位过, 485 读 数
//			{
//				hCom = errVal;	// 取值
//			}else{
//				bUreset = FALSE;
//				nRet = SvCurrentHighReset(); // 复位高度 Absu = 0;
//				hCom = 0;
//			}
//		}
//	}
	//----------RotateReset 机 头 旋 转 复 位-- 误 差 太 大 或  警 ---------
//	bladeindex = m_Para.DesignPara.Socket_Info[mainsocketno].BladeIndex[subindex];
//	if(bladeindex > MAXBLADEINDEX)	{ printf("\n blade para error!"); bladeindex = MAXBLADEINDEX;}
//	bladeno = m_Para.DesignPara.Blade_Info[bladeindex].BladeNum;
//	if(headmodel != NOHEAD &&  (bladeno != MILLING  &&
//								bladeno != MILLING1 &&
//								bladeno != MILLING2 &&
//								bladeno != MILLING3 ))  // 无机头 或 铣刀 不需要 旋次?
//	{
//		int cnt;
//		if(headmodel == PPTHEAD) cnt = MAXROTATEPPSERR;	//暂时改为 7, 以后恢复为 30;	// 80;  // PTM 误 差 大
//		else					 cnt = MAXROTATEPPSERR;
//		if(labs(zCom) > cnt || (bZreset == FALSE))  // 误 差 太 大 或 报 警
//		{
//			if(bZreset && GetCurrentDefferent(&errVal,1))	// PK2 差值 为0.  485 读 数 补偿
//			{
//				 zCom = errVal;	// 取值值
//			}else{
//				if(bDir)  // 有 方 向  ,PPT,PTM 时, 只 要 一 个 有 方 向 另 一 个 无 方 向 也 需 复 位！
//				{
//					printf(" Rereset Z !");
//					bZreset = FALSE;
//					nRet1 = CurrentCutRotateReset();  // 无 Z 偏 角
//					while(nRet1 != SUCCEED)  // 切割时再加一次
//					{	// 多 次 复 位
//						if(dspstatus != DSPCUTTING)  break;	// 非切割则不再复位
//						if(!IsThereHead()) break;	//有 sc,sct
//						DELAY_US(200000);	//0.2S
//			 			nRet1 = CurrentCutRotateReset(); // 无 Z 偏 角
//						break;
//					}
//				}
//				zCom = 0;
//			}
//		}
//	}
//	if(nRet  == SUCCEED)	{Absu = hCom; bUreset = TRUE;}// 补偿
//	if(nRet1 == SUCCEED)	{Absz = zCom; bZreset = TRUE;}	// 补偿

	//----------无机头--SC,SCT,EK 一定有机头 --------------
	if(!IsThereHead())  { printf(" No Head,Head change Ignor!");	return SUCCEED;}

	if(nRet1 != SUCCEED) return nRet1;
	return nRet;

}

//--------------------------------------------
//返回1表正确
//io控制刀笔抬落
I16 IOPenUp(void)  // 无等待延迟  不检测 CurrentIndex
{
	return SUCCEED;
}
//{
//	int nRet;
//	int CtrIndex;
//
//	CtrIndex = ALLSOCKET;	 //取对应的刀座号
//	nRet = IoBladeUpDown(CtrIndex,PENUP);
//
//
//	return nRet;
//}

//电机落刀或笔
//抬落刀有机头  	 有振动刀开关动作
//I16 MotorPenMove(int SPx,int DownGrade)
//{
//	int nRet;
//	int BladeIndex;
//
//	//--------------------------------------------
//	nRet = SUCCEED;
//	BladeIndex = GetBladeIndex(SPx); //
//
//	nRet = MotorBladeUpDown(BladeIndex,DownGrade);
//
//	if(nRet != SUCCEED) return nRet;  //不成功则地
//	return nRet;
//}


//F32 GetMaoshuaDeeps(int milltype,int bSweepBlade)  // 取毛刷深度 0.01mm
//{
//	F32 MaoshuaDeep;
//	switch(milltype)
//	{
//		case 4:	// 120 铣刀 头 , 2mm,10mm
//			//if(bSweepBlade == DUDAOMAOSHUA)		MaoshuaDeep = 9200;// 对刀 7600,400
//			//else
//			if(bSweepBlade == SWEEPBLADE) 	MaoshuaDeep = 10200.0;	// 102mm 换刀
//			else							MaoshuaDeep = 10000.0; // 10cm
//			break;
//		case 0:	// 1kw 铣刀 2mm,2mm 导程
//		case 2: // 1.8kw 铣刀 2mm,10mm 导程
//			//if(bSweepBlade == DUDAOMAOSHUA)		MaoshuaDeep = 4000.0;// 对刀 400
//			//else
//			if(bSweepBlade) 				MaoshuaDeep = 5000.0;	// 110mm 换刀
//			else							MaoshuaDeep = 4000.0; // 4cm
//			break;
//		case 1: // 3.6kw 铣刀 10mm,10mm
//		default:// 3.6kw 铣刀 10mm,10mm
//			//if(bSweepBlade == DUDAOMAOSHUA)		MaoshuaDeep = 7600.0;// 对刀 7600
//			//else
//			if(bSweepBlade) 				MaoshuaDeep = 8500.0;	// 110mm 换刀
//			else							MaoshuaDeep = 8200.0; // 8.2cm
//			break;
//	}
//	return MaoshuaDeep;
//}

//int ManualSecondHighMove(int bDown)		//1---落下-落x ,与厚度相关, 2--抬起, 3---落3cm, 毛刷移动 , 为手动 对刀准备
//{
//	F32 maoDeep,factor2;
//	int nRet = SUCCEED;
//
//
//	//---- 无换刀 功能 则返回 SUCCEED---------
//	//if(!m_Para.ExpandPara[186])	return SUCCEED;	// 无换刀功能
//
//	//---- 非 双高度 铣刀 座 则返回 SUCCEED---------
//	if(SocketHead(CurrentSocketNo) != DBLHMILLHEAD )	return SUCCEED;	// 非 双高度 铣刀 座
//
//	//  需 检测 当前 机头是否 是 DBLHMILLHEAD
//	if(dspstatus != DSPIDLE)	// 非空闲 状态
//		return SUCCEED;
//
//	// 需查厚度, 确定降深度
//	if(bDown==2)	// 抬到顶
//		nRet = SecondH_sa_Move(0L);	// 抬到顶
//	else	// 落下
//	{
//		maoDeep = GetMaoshuaDeeps(MillType,NORMALMAOSHUA); // 取毛刷深度 0.01mm
//		//if(MillType == 1)  maoDeep = 8200.0; // 3.6kw
//		//else					maoDeep = 4000.0;
//		if(bDown == 1)	// 有材料厚度的落
//		{
//			maoDeep -= m_Para.MaterialDepth; // 材料 厚度 units: 0.01mm , 最多下降 3cm
//			if(maoDeep < 0.0)	maoDeep = 0.0;
//		}
//		factor2 = FetchMaoshuaFactor(MillType);
//		//else if(MillType) 	factor2 = Ufactor2_3KW;
//		//else				factor2 = Ufactor2_1KW;
//		maoDeep *= factor2;	// 0.01mm-->PPs
//
//		nRet = SecondH_sa_Move(FtoINT(maoDeep));	//  落下
//	}
//	return nRet;
//}
//
//extern int Sweep_ta_Down(I32 absU,I32 absZ,F32 vmax,F32 acc);	// 主轴下 降 力矩检测


//int SimultaneUpDown(I32 absH1,I32 absH2,F32 vel1,F32 acc1)	// 2 高度同时 移动, 绝对 座标
//{
//	int nRet = SimultaneUpDown_A(absH1,absH2,vel1,acc1,0);
//	return nRet;
//}

//-------sk,bk机头切换-----------
//已 考 虑 了 是 否 需 要 Z 复 位
//只对刀座起作用, 笔座无效 , 需保存 Absz		//已 考 虑 了 是 否 需 要 Z 复 位, 开关振动刀, 切换机头(无暂停)
// 调用程序需保证 mainsocketno,subindex 是 刀,笔,红光,摄像 座的一种, 若非 pen,redlight,camera,就证在 BladeCnt 中 ,否则报错
I16 HeadChange_A(int mainsocketno,int subindex)	// 调用程序需保证 是正确的 刀,笔,红光,摄像 座的一种,  无 Z 偏移位置, 只管刀座,其它直接返回, 不管偏移位置
{
	int nRet;
	int BladeIndex,SPx,BladeNum;
	int bDir;
	
	
	//----------------------------
	if(mainsocketno < 0) 				return SUCCEED;
	if(mainsocketno > MAXSOCKETINDEX) 	return SUCCEED; // 3, BladeMaxno
	bDir = GetBladebDir(mainsocketno,subindex);	// 取刀方向

	//--------------------------
	nRet = SUCCEED;

	nRet = HeadAlarmCheck();	// 检 测 机 头 是 否 有 ?
	if(nRet != SUCCEED) return nRet;

	//------------抬---到---顶 ---Absu = 0 --------------------------------------
	BladeIndex = m_Para.DesignPara.Socket_Info[mainsocketno].BladeIndex[subindex];
	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;		//振动刀使用
	SPx = m_Para.DesignPara.Blade_Info[BladeIndex].SP_number;
	//if(IsMotorCtr(CurrentSocketNo,CurrentSubIndex)) //  可 以 为 红 光, 摄 像 头 等 刀 座, 取 当 前 刀 座 刀 具 的 控 制 方 式
	//	nRet = MotorPenMove(SPx,0);	// 抬刀,  不会关 振动刀 ,不 调用 OnOffVibration
	//else
		nRet = IOPenUp(); // 抬刀具 ,忽 略 出 错

	//------- 开振动刀 , 节省时间 --------------
	if(dspstatus == DSPCUTTING)	// 抬 当 前 刀 具 , 未 切 割 则 忽 略 出 错  忽 略开相应刀的振动
	{
		// 铣刀 换刀 前荒芸, 因为 铣刀与 刀座 相关
		if(BladeNum != MILLING && BladeNum != MILLING1 && BladeNum != MILLING2 && BladeNum != MILLING3)	// 非铣刀
		{
			if(nRet != SUCCEED) return nRet; 	// 抬 当 前 刀 具
			if(CurrentDownGrade != 0)	OnOffVibration(BladeNum,PENON,&nRet);  // 开振动刀  自 动 换 刀  , wait for 1s
			if(nRet != SUCCEED) return nRet;
		}
	}
	
	//-----------------------------------------------------------------
	  // BK,SK,TK , 0<=socketno <=3
	//{
		int headmodel = SocketHead(mainsocketno);  // 主刀座
//		if(headmodel == MAXONHEAD)	//maxon 机头, 复位 ,会处理 bReset,bUreset
//		{	// 不 受 软 件 切 换 标 志 响 应
//			nRet = BkMaxonHighRotateChange(mainsocketno,subindex); //无机头   SUCCEED 	// BK MAXON 机头更换
//			// 注 :一定  Absz =0 一定
//		}
//		else  // 其 它 种 类 机 头
		{
			nRet = BkUnMaxonHighRotateChange(mainsocketno,subindex); //会处理 bReset,bUreset//无机头一定返回 SUCCEED // BK 非 MAXON 机头切换
			// 注 :  Absz = 补偿
		}
		if(nRet != SUCCEED) return nRet;
	//}

	return nRet;
}

I16 HeadChange(int mainsocketno,int subindex)	// 无 Z 偏移位置, 只管刀座,其它直接返回, 不管偏移恢?//已 考 虑 了 是 否 需 要 Z 复 位, 开关振动刀, 切换机头(无暂停)
{
	int nRet,bbk;

	bbk = FunCode;  // 保存 出错码用
	FunCode = CHANGESOCKET;	// 
	nRet = HeadChange_A(mainsocketno,subindex);

	ErrorChkSave(nRet);
	FunCode = bbk;   // 恢复 / 保存 出错码用
	return nRet;
}
//手动复位当前机头
int ManualResetHead_A(void)
{
	int nRet;

	//--------清除机头警报-------------
	if((nRet = HeadAlarmCheck()) != 0) //有 sc, sc_t 清警报 z,u 警报
	{	//不需要抬刀
		nRet = AllHigh_Rotate_Reset();	//Manual reset 自动清除错误, 复位所有机头, 会自动  恢复当前机头
	}
	else //无警报
	{	//-------------------------------
		//if(BKM3_MACHINE)	// BKM3 全复位 ,//复位当前机头 带偏角
		//	nRet = AllHigh_Rotate_Reset();	//Manual reset 自动清除错误, 复位所有机头, 会自动  恢复当前机头
		//else
		{
			nRet = AllPenUp();	// 关振动刀\吸气,抬 刀, 抬所有 IO 刀,
			if(nRet != SUCCEED) return nRet;
			nRet = ManualHeadReset(HIGHTSIZE); //Manual reset 	//复位当前机头 带偏角
		}
	}
	return nRet;
}

int ManualResetHead()  // Fz1参数 设置
{
	int nRet,bbk;
	bbk = FunCode;  // 保存 出错胗?
	FunCode = MANULARESETHEAD;	//  手动复位机头
	nRet = ManualResetHead_A();
	CurrentDownGrade = 0;	// 手动 复位后, 机头一定抬到 顶

	ErrorChkSave(nRet);
	FunCode = bbk;   // 恢复 / 保存 出错码用
	return nRet;
}



int GetHeadCtrValue(int socketno,int subindex)  // 取抬落控制 IO 值
{
	int ctrModel;  // 取 OUT12/OUT24,OUT20 的组合?
	if(subindex != 1) subindex = 0;
	if(socketno < 0) socketno = PENSOCKETNO;	// 最多 4 个座
	if(socketno > MAXSOCKETINDEX) socketno = MAXSOCKETINDEX;
	if(!subindex || (socketno == PENSOCKETNO))	  // 主刀 座.  或 笔座 pensocket 为笔座
		ctrModel = (m_Para.DesignPara.Socket_Info[socketno].CtrModel & 0x0F) ;
	else		// 子在高位
		ctrModel = ((m_Para.DesignPara.Socket_Info[socketno].CtrModel>>4) & 0x0F) ;
	return ctrModel;
}

int GetHeadGroupValue(int socketno,int subindex)  //HeadGroupValue 取 OUT12,OUT20 的值, 选择IO的值
{
	return GetHeadCtrValue(socketno,subindex);
}

int IsSocketbHigh(int socketno)	// 取 机 座 是 否 由 电 机 控 制 高 度
{
	if(IsMotorCtr(socketno,0))	return 1;  // 电机控制
	if(IsMotorCtr(socketno,1))	return 1;  // 电机控制
	return 0;
}


//#define IOCTRL 		1
//#define MOTORCTRL 	0
#define UNKNOWCTRL  -1

int IsSpxIOCtr(int SpNum)
{
	int PenSocket,SubIndex5;
	int bIOCtr;

	PenSocket = GetMainSocketbySpx(SpNum,&SubIndex5); //2012.6.17
	bIOCtr = IsIOCtr(PenSocket,SubIndex5); // 取控制是  0
	return bIOCtr;
}

int IsCurrentSocketIOCtr()	// 取 是否 IO 控制
{
	int bIOCtr;

	bIOCtr = IsIOCtr(CurrentSocketNo,CurrentSubIndex); // 取控制是
	return bIOCtr;
}


//---刀笔起落------------
I16 IOPenDown(int SPx)  // 检测 CurrentIndex
{
	return SUCCEED;
}
//{
//	int nRet;
//	int socketno,CtrIndex;
//	int SubIndex4;
//
//	socketno = GetMainSocketbySpx(SPx,&SubIndex4); 	// 取 主刀座号  取对应的刀座号
//	CtrIndex =  GetHeadCtrValue(socketno,SubIndex4); // GetCtrIOIndex 只能在主刀座中找  取 控制IO序号
//	//----------刀 ---需加入偏移角计算---------------
//	if(socketno != CurrentSocketNo) //偏角
//	{
//		//若走该分支表示有错
//		nRet = IoBladeUpDown(CtrIndex,PENDOWN);
//		//若走该分支表示有错
//		ESTOP0;	nRet = FUNCCALLERROR;
//		//---移动偏移量-----------------------
//
//		//------save current socket-----------
//		CurrentSocketNo = socketno;  CurrentSubIndex = SubIndex4;	//保存当前刀座号,用于抬刀
//		return nRet;	// 调用出错,   ErrorHandler(0xFF);	//
//
//	}
//	else	//
//	{
//		nRet = IoBladeUpDown(CtrIndex,PENDOWN);
//	}
//
//
//
//	return nRet;
//}

//------IO 抬落刀----------
int IOPenUpDown(int DownGrade,int SPx)
{
	int nRet;
	//--------------------
	if(DownGrade < 2)	// 改为 < 2 抬刀  (DownGrade == 0)	//抬刀笔
	//if(DownGrade == 0)	//抬刀笔
		nRet = IOPenUp();  // 不检测 CurrentIndex
	else	//落刀笔
	{
		nRet = IOPenDown(SPx);	// 检测 socketno IO落刀不需等级
	}
	return nRet;
}

//-------------------------
//extern int PT3BladeUpDown(int socketno,int SubIndex1,int grade);
extern int Ki_Z;
//extern int Ki_z_comp(int Dz);  // z 补 偿 ,only use in interrupt  , 只能是z轴, 不能使用 v 轴
int 	bManualHighAdjust = 0;	// 手动对刀 标志
//-------------------------------------------------
//int ManualModelIoUpDown(int DownGrade,int PenSocket,int SPx)  //  自定义机型 IO 抬落刀
//{
//	int nRet = SUCCEED;
//	int bdown = 0;
//	if(MachineModel == MANUALMODEL_MACHINE)
//	{
//		//if(DownGrade>0)	//XK
//		{
//			switch(PenSocket)
//			{
//				case 0:	//刀1
//					if(bDownCut1First) bdown = 1;  
//					break;
//				case 1:	//刀2
//					if(bDownCut2First) bdown = 1;  
//					break;
//				case 2: //刀3
//					if(bDownCut3First) bdown = 1;  
//					break;
//				case 3: //刀4
//					if(bDownCut4First) bdown = 1;  
//					break;
//				default:
//					break;
//			}
//			if(bdown) nRet = IOPenUpDown(DownGrade,SPx);
//		}
//	} 
//	return nRet;  
//}
//extern int SetYalaopangPressure(int bDirect,int bUp); // 设置 压料盘压力

//------- GLK EOT 抬落刀 ----------------
//int GlkEotUpDown(int DownGrade,int SPx)  //Only use for GLK EOT
//{
//	int	VibrationSpeed;
//	int nRet = SUCCEED;
//	if(DownGrade > 0)  // 1.2 则 开振动刀 EOT
//	{
//		WaitQueueEmpty(2000000);	// 等运动完成
//		GLK_OnOffVibration(DownGrade,1); // 开振动刀, DownGrade 决定 振动刀 速度
//	}
//
//
//	//-----------
//	if(DownGrade > 1) //2 落刀
//	{
//		if(DspIOBlock.X005 != 0)  // 落 压盘
//		{
//			WaitQueueEmpty(2000000);	// 等队列空  落刀与落压盘同步
//			DspIOBlock.X005 = 0;		// 落刀压料
//			WriteDspIO();	//写入
//			//------- GLK 需等 40ms 落刀 -----------
//			DELAY_US(200000); // 200ms
//			SetYalaopangPressure(0,0); // 设 下落 压料盘 压力
//		}
//		nRet = IOPenUpDown(2,SPx); // 落刀。
//		FPGA_DELAY(40000); // 40ms
//	}
//	else // 1, 0; 关 Vibration ,0 抬刀
//	{
//		nRet = IOPenUpDown(0,SPx);  // 抬刀
//		if(DspIOBlock.X005 != 1)  // 抬压盘。 200ms 后 抬盘 , 抬 起  一 般 100ms
//		{
//			SetYalaopangPressure(0,1); // 设 抬 压料盘 压力
//			WaitQueueEmpty(2000000);	// 等队列空
//			DELAY_US(200000);  // 200ms  与 刀同步 , 等 FPGA 中的  等 驱动  滞留脉
//			DspIOBlock.X005 = 1;		// 升压料
//			WriteDspIO();			// 写 入
//			//------- GLK 需等 40ms  -----------
//			FPGA_DELAY(40000); // 40ms
//		}
//		//------ 降低 GLK_EOT 振 动速度 ----------
//		VibrationSpeed = m_Para.ExpandPara[72]; //0.1. 多裁  抬 刀 状态时 的 裁 振  速 度
//		GLK_VibrationSpeed(VibrationSpeed,0);  //只调整 速度 , 不开 不 关 ，关闭放大 抬刀延迟 关闭
//		//GLK_OnOffVibration_A(DownGrade,0);	// 只 调速, 不关闭
//	}
//	return nRet;
//}

typedef enum {
	ViOff = 0,
	ViOpen = 1,
	ViBypass = 10
}VibrationMod;

VibrationMod GetVibrationDeal(int DownGrade) // 根据落刀级数, 取 振动刀 将要 的 开关
{
	VibrationMod nVibrationDeal;

	switch(DownGrade)
	{
		case 2:
			nVibrationDeal = ViOpen;
			break;
		case 1:
			if(CurrentDownGrade == 0 )	// 0-> 1 开
			{nVibrationDeal = ViOpen;}
			else 						// 1->1,2->1 不处理
			{nVibrationDeal = ViBypass;}
			break;
		default:
			nVibrationDeal = ViOff;
			break;
	}
	return  nVibrationDeal;
}
	
//int OnOffVibrationByDownGrade(int BladeNum,int DownGrade,int bMotorCtr,int UnOFF,int *pOFF)  // UnOFF, 不关,  0--关, 1--保持不变, 2--开
//{
//	VibrationMod nVibrationDeal; //ViOff,ViOpen,ViBypass	// 不处理
//	int nRet =  SUCCEED;
//
//	//------------------- 0 , 1  落, 10 不处理  -------------------------------
//	nVibrationDeal = GetVibrationDeal(DownGrade);	//返回 0,1,10;  0--关, 1--不处理, 2--开, 根据落刀级数, 取 振动刀 将要 的 开关
//
//	//---------------------振动刀 吸气 --------------------------
//	if(nVibrationDeal != ViBypass)	// On/Off vibration 开/关 振动
//	{
//		if(nVibrationDeal == ViOff) // 关 PENOFF
//		{
//			if(pOFF)	*pOFF = 1;	// 关
//			if(!UnOFF){ // 允许关
//				if(IsVibrationSyn(BladeNum,PENOFF))  // 需同步 则 等 队列 完成 , 开不需要同步
//					{	WaitQueueEmpty(2000000L);  } // 20ms	// 需同步 , 需插入 2s 同步时间
//				OnOffVibration(BladeNum,PENOFF,&nRet);	// 开/关 振 动 刀, 根据 BladeNum 自动延迟
//			}
//			nRet = SUCCEED;	// 关闭则不报错
//		}else{ // 开
//			OnOffVibration(BladeNum,nVibrationDeal,&nRet);	// 开/关 振 动 刀, 根据 BladeNum 自动延迟
//		}
//	}
//	return nRet;
//}


#define UNOFF	1
#define ENOFF	0

extern F32 currXunHangPPs;	// 带高度巡航 后的 深度

//extern int  bZhuanKongWork, bNeedWork;
extern int LaserOnOff(int bOn); 	// 不开关使能， 只 开关 PWM 的有无

//抬落刀
// 已 重 编 , 会 保 存 当 前 sp 为 当 前 刀 具 , bUnMotorMove 不 需 要 高 度 移 动 , 报 警 恢 复 用
//int PenUpDown_A(int SPx,int DownGrade,F32 WaitUs1,F32 WaitUs2,int bUnMotorMove) // 等待时间, 开关振动刀\吸气,抬落刀
//{
//	int nRet, bIOCtrModel;
//	int BladeNum,bWait1,bWait2; //SubIndex1;
//	int bDownGradeSet;   // 设置 下落等级
//	//----------------------------
//	nRet = SUCCEED;
//	if(bManualHighAdjust)
//	{
//		bManualHighAdjust = 0;	// 手动对刀 标志 清 0
//	}
//	bIOCtrModel = IsCurrentSocketIOCtr();	// IsSpxIOCtr(SPx);
//	BladeNum = currentBladeNum;	//m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//
//	//--------判 断 是 否  等 待 ------------
//	bWait1 = bWait2 = 0;
//	//if(CurrentDownGrade != DownGrade) bWait1 = bWait2 = 1;	//位 置 不 同 需 等 待
//	bDownGradeSet = 1;
//	//------------------- 等 待 ---------------
//	if(bWait1)	FPGA_DELAY(WaitUs1);
//	//------ 激光刀处理， 抬 刀 关 pwm 处理  -----------------
//	if( dspstatus == DSPCUTTING ){ // 抬刀   切割 状态,使能，出光，抬刀 关
//		if(DownGrade == 0){	LaserOnOff(0);  }//抬到顶则  关 激光  PWM
//		else if(DownGrade < CurrentDownGrade) {// 抬刀
//			LaserOnOff(0);  // 关激光 PWM
//		}
//	}
//
//	//WaitQueueEmpty(2000000);	// 等运动 完成
//	//------ 激光刀 出光 处理， 落刀使能 处理  -----------------
//	if( nRet == SUCCEED && dspstatus == DSPCUTTING){ // 落刀： 切割 状态,使能，出光
//		if(DownGrade > CurrentDownGrade) //  落刀： 切割 状态,使能，出光
//		{
//			if( (bIOCtrModel && DownGrade ==1) || DownGrade == 2)
//			{ nRet = LaserOnOff(1); if(nRet != SUCCEED) goto UpDownOutLoop;} // 落到底则 开激光
//		}
//	}
//
//	//------- 到 位 的 处 理 --------
//	if(bDownGradeSet)	CurrentDownGrade = DownGrade;  // 设置等级
//	if(!IsThereHead()) {nRet = SUCCEED;	goto UpDownOutLoop; }//需要检测复位是否成功
//	if(nRet != SUCCEED) goto UpDownOutLoop;  // 报 警
//
//	//------ 激光刀 出光 处理， 落刀 出光 pwm 处理  -----------------
//	if( dspstatus == DSPCUTTING)
//	{
//		if(  DownGrade == 2)   LaserOnOff(1);  // 落到底 则 出光
//	}
//	//------------------- 等 待  ---------------
//	if(bWait2)
//		FPGA_DELAY(WaitUs2);
//
//	//------------ 报 警 检 测 ---------------
//	if(!bIOCtrModel) // (CtrModel != IOCTRL)
//		nRet = HeadAlarmCheck(); //无 机 头 时 会 返 回 SUCCEED
//UpDownOutLoop:  // 出口
//	//------ 激光刀 出光 处理， 落刀 出光 pwm 处理  -----------------
//	if(nRet == SUCCEED && dspstatus == DSPCUTTING )
//	{
//		if( !IsLaserOn() &&  DownGrade == 2) {
//			ESTOP0;
//			if(  DownGrade == 2)   LaserOnOff(1);  // 落到底 则 出光
//		}
//	}
//
//	if(nRet != SUCCEED) return nRet;
//	return nRet;
//}

extern int HpglFuncExecute(kMotionCode *pM);	//(int BladeID,F32 *pStep);	// 只对当前刀座,   自动换刀片 , , 则转手动
int DotLaserShot(kMotionCode *pM) // 激光出光 timeus
{
	U16 timeus = pM->xe; // 取时间
	LaserOnOff(1);  // 出 光
	FPGA_DELAY(timeus); // 等待
	LaserOnOff(0); // 关光
	return SUCCEED;
}

//int AutoSweepMill(kMotionCode *pM)	//HpglLine *plines 只对当前刀座,   自动换刀片 , , 则转手动
int HpglLaserShot(int Spx,U16 timeus) // 只 换 刀指令
{
	int nRet = SUCCEED;
	kMotionCode md;

	md.xe = timeus; 	// 刀片号
	//md.SpNum = Spx;
	nRet = ExecuteHpglFunc(LASERDOTSHOT,&md);	//只返回 SUCCEED 插入指令 并执行, 0 表示 不需额外参数

	return nRet;
}


//extern U16 Ki_timer;
extern int bCalBase_Aki,bEnIntelligence,bSoftAki_en,bUser_EN;
extern int GetdtAki_val();
//extern int AkiBase_ADC_CHK();
//extern void FreshBase_Aki_Start(); // 重新开始计算 Base_Aki
extern int bNewZP;
extern F32 GetMaxHighCompensate(I32 absx,I32 absy);  // 取当前刀 高度巡航 此点最大 补偿值. 非电机落刀返回 0,  取高度补偿值
extern void StartAkiBaseChk(int bFast); //启动基准计算  times 一个 1 表示 200ms, 最大 10
extern int aki_test_cnt;
extern int IsNeedWaitting();
extern void SetBase_Aki_Direct();
extern int ResumeCoffsetAngleData(); // 中断程序 不能调用， 否则出错   零间隙到 0
//extern int bCoffsetAngleSet;
extern I32 PenDown_Distance;
extern U32 PenDown_AKIDistance; // 抬落刀后 ，长度清 0

int PenUpDown(int SPx,int DownGrade,F32 WaitUs1,F32 WaitUs2,int bUnMotorMove) // 等待时间, 开关振动刀\吸气,抬涞?
{
	return SUCCEED;
}
//{
//	int nRet,bbk;
//	//int downgrade_bak = CurrentDownGrade;
//	int nRet1 = SUCCEED;
//	//CPU_SR_ALLOC();
//
//	//-------------- 开/关 激光 时间  暂时 清 0 ----------
//	WaitUs1 = 0.0;  // debug
//	WaitUs2 = 0.0;	// debug
//
//	//------------------------------------
//	if(CurrentDownGrade == DownGrade)  // 中间不重抬 落
//	{
//			return SUCCEED;
//	}
//	bNewZP = 0;
//	bbk = FunCode;  // 保存 出错码用
//	if(DownGrade > CurrentDownGrade )		FunCode = FUNCPENDOWN;	//  落
//	else if(DownGrade < CurrentDownGrade)	FunCode = FUNCPENUP;	// 抬刀
//	else									FunCode = PENUPDOWNDUPLICATE;	// 重复抬落刀
//
//	//-------抬落刀 ----------------------
//	nRet = PenUpDown_A( SPx, DownGrade, WaitUs1, WaitUs2, bUnMotorMove);
//
//	//-----------刀智能 抬刀清补偿，落刀 微调 零点--------StartPenUpDownTimer----------------
//	//PenDown_Distance = 0L; // 抬落刀后 ，长度清 0
//	//--------------------------------
//	if(nRet == SUCCEED)  nRet = nRet1;
//	ErrorChkSave(nRet);
//	FunCode = bbk;   // 恢复 / 保存 出错码用
//	return nRet;
//}

F32 GetXunHangDeepPPs(int BladeIndex,F32 absx,F32 absy) // 取 BladeIndex 刀 在 (absx,absy) 的高度 巡航 值
{
	F32 NoFileduHighPPs = GetDownGradeDepthPPs(2,BladeIndex,absx,absy,2); 	// 不含文件 深度的最大深度 值 Comp= 2-- 不加lastFileDu 绝对高度 ,  取当前应落 深度 , set+ highadjust
	F32 NoFileNoXunHangPPs = GetDownGradeDepthPPs(2,BladeIndex,absx,absy,0); 	// 不含 文, 不含 巡航 淖畲
	F32 du = NoFileduHighPPs - NoFileNoXunHangPPs;	// 取 高度 巡航 值 pps
	return du;
}

//---------------取屏蔽位 mask-----------------------
int GetGlkLimitsMask(int penno,int bUp)  // penno 为主刀座值,  只检测 抬落笔
{
	if(penno < 0) penno = 0;
	if(penno > 3) penno = 3;
	if(bUp)
	{
		switch(penno)  // up
		{
			case 0: return 5;	// EOT , 检 EOT 上限 	bit5
			case 1: return 1;	// 钻 1,3	,			bit1
			case 2: return 0;	// 钻孔 2,4, 			bit0
			case 3: return 1;	// 钻孔 1,3, 			bit1
			default: return 1;	// 钻孔 2,4,			bit1
		}
	}
	else
	{
		switch(penno)  // down
		{
			case 0: return 4;	// EOT 下限  bit4
			case 1: return 2;	// 钻孔 1,3, bit2
			case 2: return 3;	// 钻孔 2,4, bit3
			case 3: return 2;	// 钻孔 1,3, bit2
			default: return 0;	// 钻孔 2,4, bit0
		}
	}

}

//-------------------------------------------
int GetGlkLimitsNo(unsigned int limits,int bUp) // GLK 刀 笔 上 限 值
{
	if(bUp) // 抬 刀
	{
		if(limits & (1<<5))				return PENUNREACHUPPOS;// 裁 刀  上 限
		else if(limits & (1<<1)) // 钻孔 1 , 3
		{
			if(CurrentSocketNo == 1)  	return PENUNREACHUPPOS1; // 钻孔上限 1
			else						return PENUNREACHUPPOS3; // 钻孔上限 3
		}
		else if(limits & (1<<0)) // 钻 孔 2, 4
		{
			if(CurrentSocketNo == 2)  	return PENUNREACHUPPOS2; 	// 钻孔上限 2
			else						return SUCCEED; 			// 钻孔上限 4
		}
	}
	else  // 落 刀
	{
		if(limits & (1<<4))				return PENUNREACHDOWNPOS;// 裁 刀  下 限
		else if(limits & (1<<2)) // 钻孔 1 , 3
		{
			if(CurrentSocketNo == 1)  	return PENUNREACHDOWNPOS1; // 钻孔下限 1
			else						return PENUNREACHDOWNPOS3; // 钻孔下限 3
		}
		else if(limits & (1<<3)) // 钻 孔 2, 4
		{
			if(CurrentSocketNo == 2)  	return PENUNREACHDOWNPOS2; 	// 钻孔下限 2
			else						return SUCCEED; 			// 钻孔下限 4
		}
	}
	return SUCCEED;
}

int CurrentSameIndexChk(int BladeIndex) // 当前刀序号检测 , 同则返回成功 否则返回 调用出错
{
	if(BladeIndex != CurrentIndex)    // 只能抬 当前 刀具
	{
		printf("\n Blade index error!");
		//ErrorTrap(FUNCCALLERROR);	// 锁住
		ESTOP0;	return FUNCCALLERROR;	// 程序调用出错 , 进入报警程序
	}
	return SUCCEED;
}

//----抬刀到1级---------

//I16 SpPenUp(int SPx,int bTop)	//  1,2 级抬刀, bTop 抬到 顶, 防 抬刀不 连续
//{
//	I16 nRet;
//	//int CtrModel;
//	int BladeIndex;
//	float WaitTime1,WaitTime2;
//	int Grade;
//
//
//	//-----------若已抬到 1 级  ---------
//	if(bTop) Grade = 0;
//	else	 Grade = 1;	// 一级抬刀
//	BladeIndex = GetBladeIndex(SPx);
//	if((nRet = CurrentSameIndexChk(BladeIndex)) != SUCCEED)
//		return nRet;	// 不是当前刀具号
//	if(CurrentDownGrade <= Grade)	return SUCCEED;	//已抬 到 1 级 或 0 级 则 不需要抬
//
//	//-----抬刀前等待 wait for beforuptime -----------
//	BladeIndex = CurrentIndex; //当前索引号
//	WaitTime1 = m_Para.DesignPara.Blade_Info[BladeIndex].BeforeUpTime;	//抬刀前等待时间ms
//	WaitTime1 *= 1000.0;	//us
//	//-------抬刀后等待 wait for afteruptime --------------
//	WaitTime2= m_Para.DesignPara.Blade_Info[BladeIndex].AfterUpTime;	//抬刀后等待时间ms
//	WaitTime2 *= 1000.0;	//us
//
//	//-------------抬刀------------------------
//	nRet = PenUpDown(SPx,Grade,WaitTime1,WaitTime2,0);	//等待时间, 开关  吸气,抬, SP 抬刀, 只能从 2 抬 起 , 有 BladeIndex 检测,  落 前 后 都 等, SPx在抬 刀时 无作用
//
//	//---------------------------------
//	if(nRet != SUCCEED) 	return nRet;
//
//	//----------抬 刀 到 位 检 测 --- 电机抬落刀,无需 , 需等运动完成  -------------
//	if(MachineModel == GLK_MACHINE && bEnPenUpDownCheck) // GLK
//	{
//		int i = 0;
//		int balarm = 0;
//		if(CurrentSocketNo > 3) return SUCCEED;	// 不需要检测
//		WaitQueueEmpty(2000000);	// 等 运动完成
//		while(Glk_limits & 0x23) // 未 到 位  等 2s
//		{
//			i++;
//			if(i >= 100)	// 2.0s
//			{
//				balarm = 1;
//				break;
//			}
//			DELAY_US(20000);	//20ms
//		}
//		if(balarm)	// 有警报
//		{
//			nRet = GetGlkLimitsNo(Glk_limits & 0x23,1); // 抬 刀
//			return nRet;
//		}
//
//	}
//	return SUCCEED;
//
//
//}

void SpPenUpDelay(int SPx,int bQian) // 只延时, 不抬落刀.  已抬到 1
{
	int BladeIndex;
	float WaitTime1,WaitTime2;

	//----------------------
	if(/*(SPx == CurrentSPx) && */ CurrentDownGrade < 2)	return ;	//已抬刀,不需要抬
	//-----抬刀前等待 wait for beforuptime -----------
	BladeIndex = CurrentIndex; //当前索引号
	WaitTime1 = m_Para.DesignPara.Blade_Info[BladeIndex].BeforeUpTime;	//抬刀前等待时间ms
	WaitTime1 *= 1000.0;	//us
	//-------抬刀后等待 wait for afteruptime --------------
	WaitTime2= m_Para.DesignPara.Blade_Info[BladeIndex].AfterUpTime;	//抬刀后等待时间ms
	WaitTime2 *= 1000.0;	//us

	//------------------ 抬刀----------------
	if(bQian)	FPGA_DELAY(WaitTime1); // 抬刀把
	else		FPGA_DELAY(WaitTime2); // 抬刀后延时
}


//------- 开关 吸尘器 ---XO15-------
int DustOpenClose(int bOpen) // 开关 吸 尘器, 喷油
{
//	if(DspIOBlock.X015 != bOpen) // 吸尘器,
//	{
//		DspIOBlock.X015 = bOpen;	// 吸尘器,  GLK 为冰枪, EK 时 为 X1,X2(v) 轴联动
//		WriteDspIO();
//	}
	return SUCCEED;
}

//------------ 开 / 关 冷 气 枪 , 1---开, 0---关 -----------
int ColdAirGun(int bOn) // ?/ 关 冷 气 枪 , 1---开, 0---关
{
//		//if(DspIOBlock.X015 != bOpen) // 吸尘器,
//		{
//			DspIOBlock.X015 = !bOn;	// 吸尘器,  GLK 为冰枪, EK 时 为 X1,X2(v) 轴联动
//			WriteDspIO();
//		}
		return SUCCEED;
}

extern int CuttingHighChk(int bUpYaLiao);	// 切割前 高度检测, 若需定高度 则需 要对刀

//----------落刀前需检测 是否需对刀 -------------------------------
//按SP落刀,解码用
I16 SpPenDown(int SPx) // SiglePathMove 调用 2 级 落 刀, 落到 2
{
	I16 nRet=SUCCEED,nRet1=SUCCEED;
	int bIOCtrModel;
	int BladeIndex;
	float WaitTime1,WaitTime2;
	int BladeNum;



	//-------落刀前检测 SP 值是否一致 --------------
	BladeIndex = GetBladeIndex(SPx);
	
	// 落都  IO 落刀则 直接 返回
	bIOCtrModel = IsSpxIOCtr(SPx); 
	if(CurrentDownGrade == 2 && bIOCtrModel)  // 同步, 允许 使用 CurrentDownGrade  因电机控制时有深度的差别, 若无差别可以返回
		return SUCCEED;	// 已落到位 且 为 IO 控制 则返回

	
	//-----落刀前等 wait for befordowntime -----------
	//BladeIndex = GetBladeIndex(SPx);
	WaitTime1 = m_Para.DesignPara.Blade_Info[BladeIndex].BeforeDownTime;	//落刀前等待时间ms
	WaitTime1 *= 1000.0;	//us
	//-----落刀后等待 wait for afterdowntime----------------
	WaitTime2 = m_Para.DesignPara.Blade_Info[BladeIndex].AfterDownTime;	//落刀蟮却奔鋗s
	WaitTime2 *= 1000.0;	//us

	//------落刀--------------------------------------------
	
	nRet = PenUpDown(SPx,2,WaitTime1,WaitTime2,0);//等待时间, 开卣穸禱吸气,抬落刀, SP  落 刀,  2~1 级 落刀.  前 后 都 等, 落刀
	if(nRet != SUCCEED) return nRet;


	if(nRet != SUCCEED) 	return nRet;
	return SUCCEED;
	
}

//运动前,需无条饔?AllPenUp(), 以保证程序的正确性
//-------抬所有刀笔-----------
I16 AllPenUp_A(int bUnMotorMove)  //  抬所有 IO 刀,
{
	int nRet;
	int Spx; //,headmodel,subno;
	F32 WaitTime2;


	//----------先IO抬刀笔, 抬所有 IO 刀笔 ---------------
	nRet = IOPenUp();  // 不检测 CurrentIndex
	if(nRet != SUCCEED)  goto AllPenupend;	//return nRet;

	//----------电, 只抬当前 电机 刀 ---------------------
	if(CurrentSubIndex != 1) CurrentSubIndex = 0;

	Spx = GetPenSPNum(CurrentSocketNo,CurrentSubIndex);

	//-------抬刀后等待 wait for afteruptime for punch up --------------
	WaitTime2= m_Para.DesignPara.Blade_Info[CurrentIndex].AfterUpTime;	//抬刀后等待时间ms
	WaitTime2 *= 1000.0;	//us
	//if(CurrentSocketNo == 0)  WaitTime2 = 0.0; // EOT

	nRet = PenUpDown(Spx,0,0.0,WaitTime2,bUnMotorMove);	//等待时间, 开关振动刀\吸气,抬落刀, Allpenup 抬刀, 抬 落 前 后  不 等,
	//---------------------------------------
AllPenupend:	
	//-----------------------------------
	OnOffVibration(0,PENOFF,&nRet);   // 会关掉所有的振动刀
	return nRet;		

}


I16 AllPenUp() // 关振动刀\吸气,抬 刀, 抬所有 IO 刀,
{
	int nRet = AllPenUp_A(0);	// 关振动刀\吸气,抬 ? 抬所有 IO 刀, 需 高 度 ?? 动
	return nRet;
}

int  YaLiaoOn(int bOn) // bOn = 1 时, ?料  缸 落 ?
{
//	if(DspIOBlock.X017 != bOn)
//	{
//		DspIOBlock.X017 = bOn;// bOn = 1 时,  料 气 缸 落 下
//		WriteDspIO();
//		DELAY_US(50000);	// 50ms
//	}
	return SUCCEED;
}
//int IsYaLiaoOn()
//{
//	int bOn = DspIOBlock.X017;// bOn = 1 时,  料 气 缸 落 下
//	return bOn;
//}

//选刀 , 非笔座 (只电脑控制键用)
// use for PC 
int ChangeSocketA(int mainsocketno)  // 只 手 动  使 用  ,
{
	int nRet;
	F32 absx,absy;

	nRet = SUCCEED;
	//------------- 压 料 气 缸 抬 起 ----------------
	YaLiaoOn(0);// 抬 气 缸

	if((nRet = HeadAlarmCheck()) != 0) //清警报 z,u 警报  , 只清 警报, 不换刀
	{
		ClearHeadMotorError();	 //清警报 z,u 警报  // sc, sc_t 开关 Z,U 伺服电机
		AllPenUp_A(1);	//不抬电机, 关振动刀\吸气,抬 刀, 抬所有 IO 刀, 抬当前 电机刀  不 需 高 度 电 机 移 动 ( 无警报)
		nRet = AllHigh_Rotate_Reset();	//会  , 会自动  恢复当前机?
		return nRet;
	}

	//----- 移 到 非 负 座 标 -----
	if(Absx < 0l || Absy < 0l)
	{	
		if(Absx < 0l)	absx = 0.0;
		else			absx = Absx;
		if(Absy < 0l)	absy = 0.0;
		else			absy = Absy;
		nRet = MoveTo(absx,absy,MachineUnCutting_Vel,MachineEmpty_acc,1);
		if(nRet != SUCCEED)	return nRet;
	}
	//------换 刀 ------------
	if(CurrentSocketNo != mainsocketno  || CurrentSubIndex != PenSubIndex )	//换刀
	{	
		nRet = ChangeSocketBySocket(mainsocketno,PenSubIndex);	//手动+ XK   + 喷墨  换刀程
	}
	RotatePluseTo(0);  	//Z轴转到0位, Absz 清0

	return nRet;
}

//按刀具  手动用)
// 1--刀1 ,2- 刀2 ,  3--刀3, 4--刀4, 4--笔
int PenDown_A(int mainsocketno)  // Only use in manual
{
	I16 nRet,nRet1;
	int SPx;
	int bIOCtrModel;
	int BladeIndex,BladeNum;
	float WaitTime,WaitTime1;
	int downgrade1;
	
	if(mainsocketno < 0) 					mainsocketno = PENSOCKETNO;
	if(mainsocketno > MAXSOCKETINDEX)		mainsocketno = MAXSOCKETINDEX;	//SOCKET_TOTAL_NUM;
	//--------------------------------------
	SPx = GetPenSPNum(mainsocketno,PenSubIndex); //手动	//取对应的sp号
	bIOCtrModel = IsSpxIOCtr(SPx);	//取控制方式 , 计算落刀级数

	//------换 刀 检 测------------
	if(CurrentSocketNo != mainsocketno || CurrentSubIndex != PenSubIndex)	//换刀 正确
	{	
		nRet = ChangeSocketA(mainsocketno);  		// 换成当前刀   会 移 动, 只 手 动 使 用
		if(nRet != SUCCEED) 	return nRet;
	}
	//------执 行 抬 落 刀-------需到 ---------
	downgrade1 = CurrentDownGrade +1;
	if(!bIOCtrModel)	//motor控制
	{
		if(downgrade1 > 2) 		downgrade1 = 0;
	}
	else
	{				//io控制
		if(downgrade1 > 1) 		downgrade1 = 0; // ==3
		else			       	downgrade1 = 2; // ==1
	}
	//-----落刀前等 wait for befordowntime  手 动 不 需 要 等 ?-----------
	BladeIndex = m_Para.DesignPara.Socket_Info[mainsocketno].BladeIndex[PenSubIndex];
	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	//-----落刀后等待 wait for afterdowntime---- 需 要 ------------
	WaitTime = 0.0;
	WaitTime1 = 0.0;
	if(BladeNum == RUSH || BladeNum == PUNCH1 || BladeNum == PUNCH2 || BladeNum == FLAT || BladeNum == GLKDRILL)
	{
		WaitTime= m_Para.DesignPara.Blade_Info[BladeIndex].AfterDownTime;	//落刀后等待时间ms
		WaitTime *= 1000.0;	//us
		if(BladeNum == GLKDRILL) // 便于调试钻孔前时间
		{
			WaitTime1= m_Para.DesignPara.Blade_Info[BladeIndex].BeforeDownTime;	//落刀前等待时间ms
			WaitTime1 *= 1000.0;	//us
		}
	}
	//------落刀------PT3 会重新计算时间, 在此不需计算 --------------------------------------
	nRet = PenUpDown(SPx,downgrade1,WaitTime1,WaitTime,0);//等待时间, 开关振动刀\吸气,抬落刀, 手动 抬刀/落刀,  抬 落 后 100ms 预警时间 ,//落刀
	 

	//-----------RUSH,FLAT,PUNCH1,PUNCH2------------------
	nRet1 = SUCCEED;
	if(CurrentDownGrade >= 2)
	{
		//--------需旋转的刀具--------------------------------------
		if(BladeNum == RUSH)
		{
			ShowMessageA(" RUSH finish ");
		}
		else if(BladeNum == PUNCH1 || BladeNum == PUNCH2) ShowMessageA(" PUNCH finish ");
		else if(BladeNum == GLKDRILL ) ShowMessageA(" DRILL finish ");
		else if(BladeNum == FLAT) ShowMessageA(" FLAT finish ");
		//--------落后需  -----PT3 在此不需抬刀, 因为 刀已抬起 --------------------------
		if(BladeNum == RUSH || BladeNum == PUNCH1 || BladeNum == PUNCH2 || BladeNum == FLAT || BladeNum == GLKDRILL)
		{	//-----抬刀前等待 wait for beforuptime -----------
			WaitTime1 = m_Para.DesignPara.Blade_Info[BladeIndex].BeforeUpTime;	//抬刀前等待时间ms
			WaitTime1 *= 1000.0;	//us
			WaitQueueEmpty(2000000); DELAY_US(WaitTime1);	// 等待
			nRet1 = AllPenUp();	// 手动 不能 使用 SpAllPenUp(SPx); 因为 SpAllPenUp 为 队列 函数, 影响 暂停 队列
		}
	}

	if(nRet != SUCCEED) 	return nRet;
	return nRet1;

}

int PenDown(int mainsocketno)  // Only use in manual
{
	int nRet;
	nRet = PenDown_A(mainsocketno);
	if(nRet != SUCCEED)	return nRet;
	WaitMotionIdle(3000000);	// 等运动完成
	nRet = HeadAlarmCheck();
	return nRet;
}
//---------------------------------------------
//若开振动,调用此函数后,需再加2s的延迟,然后才可切割
//返      用于是否加延迟的依据
//开气动有 err 蚍在 err 中
#define SPEEDTIMES 30
bool OffIOVibration(void) //关 IO 型 振动刀 ,无气动与铣刀
{

//	DspIOBlock.X018 = 1; // 关 主动轮转刀
//	DspIOBlock.X010 = 1; // 关 电  振 动
//	WriteDspIO();		// 写 入
//	SetEOTPWM_duty(0);		// 无  转 速
//	//SetShaLunPWM_duty(0); //duty(0~100) 磨刀 砂轮转速度 最大 3000

	return 1;
}

//int IsDRToN()
//{
//	int bOn;
//	if(0 != DspIOBlock.X018) 	bOn = 0;
//	else						bOn = 1;
//	return bOn;
//}


void OnOffVibration_A(int BladeNum,BOOL on,int *err,int bwait) // bwait 需确认, PC 控制 铣刀用
{
	
}
//{
//	CPU_SR_ALLOC();
//
//	*err = SUCCEED;
//
//	//--------- GLK ------------
//	if(MachineModel == GLK_MACHINE)
//	{
//		if(on)	// 开
//		{
//			if(BladeNum == GLKDRILL)	// GLK 钻 孔
//			{
//				printf(" GLKDRILL_ON! ");
//				if(DspIOBlock.X018 != 0)  // 钻孔未
//				{
//					printf(" Turning on GLKDRILL! ");
//					DspIOBlock.X018 = 0;
//					WriteDspIO();	// 开启钻孔速度  , 运动需等待钻孔
//					{
//						long wtt;
//						wtt = (unsigned int)DRTBLADETIME; //启振时间, Units: 0.01s
//						wtt *= 10000; //
//						wtt += 60000;	// 60ms
//						FPGA_DELAY(wtt);	// 运动璧却?DELAY_US(wtt);	// 400ms
//					}
//				}
//			}
//		}
//		else  // 关 GLK
//		{
//			//if(BladeNum == GLKDRILL)	// GLK 钻 P孔
//			{
//				printf(" GLKDRILL_OFF! ");
//				if(!DspIOBlock.X018)
//				{
//				 	printf("\n Trun off GLKDRILL! ");
//					DspIOBlock.X018 = 1;  //关 主动轮转刀
//					WriteDspIO();	//写入
//				}
//			}
//		}
//		return ;	//bOpen; // 多 裁 跳 过
//	}
//
//	//--------- 其 它 机 型 , 全系列(除SC,SCT,GLK)使用PUNCH1 的吸气  ------------
//	if((BladeNum == MILLING1)
//		|| (BladeNum == MILLING2)
//		|| (BladeNum == MILLING3)
//		|| (BladeNum == MILLING)
//		)							// 铣刀 不在 主刀座上, 直接返回
//	{
//		if(CurrentSocketNo < 0 || CurrentSocketNo >=4)
//			return ;
//	}
//	//-----------------------------------------------
//	if(on)
//	{
//		switch(BladeNum)
//		{
//			case EOTBLADE: //开电振动刀
//			case EOTDRILL:
//				//printf(" EOT! ");
//				if(DspIOBlock.X010 != 0)
//				{
//					//if(bGetStatus) { *err = PENOFF; return;}
//					printf(" Turning on EOT! ");
//					DspIOBlock.X010 = 0;
//					WriteDspIO();	// 写 入
//					if(bVibrationBad)	//振动刀出错
//						*err = VIBRATIONERROR;		//振动刀出错
//					else
//					{
//						long wtt;
//						wtt = (unsigned int)EOTBLADETIME; //启振时间, Units: 0.01s
//						wtt *= 20000; //
//						wtt += 60000;	// 60ms
//						FPGA_DELAY(wtt);	// 运动需等待 DELAY_US(wtt);	// 400ms
//					}
//				}
//				break;
//
//			case DRTBLADE: //开启, DRT
//				//printf(" DRT! ");
//				if(DspIOBlock.X018 != 0) // 0 开启
//				{
//					//if(bGetStatus) { *err = PENOFF; return;}
//					printf(" Turning on DRT! ");
//					DspIOBlock.X018 = 0;
//					//bOpen = 0;	// 不需要延迟
//					WriteDspIO();	//写入
//					{
//						long wtt;
//						wtt = (unsigned int)DRTBLADETIME; //启振时间, Units: 0.01s
//						wtt *= 10000; //
//						wtt += 60000;	// 60ms
//						FPGA_DELAY(wtt);	// 运动需等待 DELAY_US(wtt);	// 400ms
//					}
//				}
//				break;
//			case POTBLADE: //开气动振动刀 , PRT 与 POT 相同
//				//printf(" POT! ");
//				//if(bNoCBoard)	//无c板
//				//{
//				//	printf(" Be no c board! ");
//				//	*err =NOCBOARD;
//				//	//bOpen = 0;
//				//	break;
//				//}
////				if(!bPOTtrue)
////				{
////					//if(bGetStatus) { *err = PENOFF; return;}
////					printf(" Turning on POT! ");
////					*err = OpenWindVibration(1);	//开
////					FPGA_DELAY(50000); // 50ms // 运动需等待
////					if(*err == SUCCEED)
////					{
////						OpenWindVibration(1);	// 再 开 一 次
////						bPOTtrue = 1;
////						//bOpen = 0;
////					}
////					else 	printf("\n Start POT error");
////
////				}
//				break;
//			case MILLING:	//开铣刀
//			case MILLING1:	//开铣刀
//			case MILLING2:	//开铣刀
//			case MILLING3:	//车?
////				if(bNoCBoard && !IsPCMill())	// C 板控制, 无C ?
////				{
////					printf(" Be no c board! ");//无c板
////					*err =NOCBOARD;
////					break;
////				}
////
////				if(!bEnMilling) //无铣刀功能
////				{
////					printf(" Be no milling function! ");
////					*err = NOMILLINGFUNCTION; //无铣
////					break;
////				}
////				if(!bMillingtrue) // 未开 铣刀
////				{
////					U16 targetspeed, speed, i,millingindex;
////					U16 MillingSpeed;
////
////					millingindex = GetRovelParaNo(BladeNum);	// 根据刀具号 取 旋转 功能号
////					if(millingindex == 5) break;	// 出错
////					MillingSpeed = GetMillingSpeedParaA(m_Para.ExpandPara,millingindex); // 无监控显示SP铣刀速度值
////					printf(" Turning on Milling! ");
////					*err = GetMillingTargetSpeed(&targetspeed,millingindex); // 无监控显示 PC 时返回 0,  c 板 速度 值
////					if(*err != SUCCEED) break; //不为 成功能
////
////					if(IsPCMill())  // 	PC 开关 铣刀 , 将速度 与 开关 合并
////					{
////						targetspeed = MillingSpeed;  // 设置 bMillingtrue 标志时需使用
////						*err = PCMillSpeedSetOpen(millingindex,MillingSpeed,1,!bwait); // 非快速 开铣刀
////						if(*err != SUCCEED) break; //不 成功能则返回
////						DELAY_US(1000000);	// 主程序 需 1.0S
////					}
////					else	// C 板
////					{
////						if(targetspeed != MillingSpeed)	//设置速度
////						{
////							*err = SetMillingSpeed(&MillingSpeed,millingindex,0); // 不能在 lock 中调用, 因为 有 pend 设速度, 有显示,  pen updown 设铣刀速度
////							targetspeed = MillingSpeed;
////							if(*err != SUCCEED) break; //不 成功能则返回
////						}
////						*err = OpenMillingBlade(1,millingindex,bwait);	//开 铣刀 , 含 PC 铣刀 控制
////						if(*err != SUCCEED)	{*err = MILLCANTSTART; break;}// 启 动 不 了 铣 刀
////						WaitQueueEmpty(3000000); //  等队列空
////						DELAY_US(1000000);	// 主程序 需 1.0S
////					}
////					if(*err == SUCCEED )	//成功 且 C 板通信, 检测速度, 则需 等待
////					{
////						F32 tmp = 0.0;
////						if(targetspeed == 0) break;	//目标速度为0
////						for(i = 0; i< SPEEDTIMES; i++)	//waitting for 7s
////						{
////							*err = GetMillingSpeed(&speed,millingindex);  // 有显示, 含 PC 控制
////							if(*err != SUCCEED) break; //不为 成功能蚍回
////							tmp = (F32)speed/(F32)targetspeed;
////							if(tmp > 0.7) break;
////							DELAY_US(100000);	//0.1S
////						}
////						if(i == SPEEDTIMES && tmp < 0.7)
////							*err = MILLINGSPEEDERROR;	//太慢
////						bMillingtrue = 1;
////					}
////				}
//				break;
//			case PT3_1:  // 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
//			case PT3_2:  // 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
//			case PUNCH1:
//			case PUNCH2:	//开吸气
//				if(!bXiQitrue)
//				{
//					//int xon = 0; // punch2,pt3_2
//					//if(bGetStatus) { *err = PENOFF; return;}  , 是 FPGA IO 不需 特意同步
//					printf(" PUNCH! ");
//					//if(BladeNum == PUNCH1 || BladeNum == PT3_1) xon = 1; // punch1,pt3_1, 刀3 IO
//					//if(m_Para.ExpandPara[148])	xon = 1;// 只用 刀3 吸气IO, 即只用 刀3 为吸气 IO
//					bXiQitrue = 1;	//开吸气
//					DisableInterrupt;
//					bUPBlade3 = 0;	//取消关 吸气
//					EnableInterrupt;
//					XiQiOnOff(PENON);	// 开 吸气  落刀3
//					FPGA_DELAY(50000); // 吸气 等待, 需使用 参数 等待的 时间  运动需等待 50ms
//				}
//				break;
//
//			default:
//				//printf(" NOPEN! ");
//				return ;	// bOpen;
//		}
//		//printf("Turn on.  ");
//
//	}
//	else  // 关
//	{
//		int bTurnOff = 0;
//
//		if(!DspIOBlock.X018)	{ DspIOBlock.X018 = 1; bTurnOff = 1; }//关 主动轮转刀
//		if(!DspIOBlock.X010)	{ DspIOBlock.X010 = 1; bTurnOff = 1; } //关电振动
//		WriteDspIO();	//写入
////		if(bPOTtrue)
////		{
////			*err = SUCCEED;
////		 	//bTurnOff = 0; // 不显示 "关 字符"// 后段 显示 恢葱
////			printf(" Turning off POT! ");
////			//if(!bNoCBoard){
////				*err = OpenWindVibration(0);	//关气动电磁阀
////				if(*err != SUCCEED) printf("\n Stop POT error");
////				else  OpenWindVibration(0);	// 防止 未关. 再 关气动电磁阀}
////			//}
////			bPOTtrue = 0;
////		}
//		if(bMillingtrue) // 铣
//		{
////			*err = SUCCEED;
////			// bTurnOff = 0; // 不显示 "关 字符"// 后段 显示 不执行
////			printf(" Turning off Milling! ");
////
////			if(IsPCMill())	// PC 控制
////				*err = OpenMillingBlade(0,0,bwait);	// 含 PC 控制, 关铣刀 .
////			else				// C 板控制
////			{
////				if(!bNoCBoard)
////					*err = OpenMillingBlade(0,0,bwait);	// 含 PC 控制, 关铣刀 .
////			}
////			if(*err != SUCCEED)
////			{
////				*err = MILLCANTSTOP;	// 不 能 停 铣 刀
////				printf("\n Stop Milling error");
////			}
//				bMillingtrue = 0;
//		}
//		if(bXiQitrue) // 吸气 , 不需要 特意同步
//		{
//			//if(bGetStatus) { *err = PENON; return;}  // FPGA IO 不需要 特意同步
//			*err = SUCCEED;
//			//bTurnOff = 0; // 不显示 "关 字符"// 后段 显示 不执行
//			printf(" seting XiQiTime! ");
//			DisableInterrupt;
//			XiQiTime = m_Para.ExpandPara[8]*2;	//units: 10ms 中现屑剖 (bXiQitrue 计时,到时设 bUPBlade3)
//			if(XiQiTime < 2) XiQiTime = 2;
//			EnableInterrupt;
//			bXiQitrue = 0;	//关吸气
//		}
//		if(bTurnOff)	printf("\n Trun off vibration! ");
//
//	}
//	return ;	// bOpen;
//}

void OnOffVibration(int BladeNum,BOOL on,int *err) // bwait 需确认, PC 控制 铣刀用
{

	OnOffVibration_A(BladeNum,on,err,1); // 1-- 需确认, 等待 ( PC 开关 铣刀 用)
}


//int IsVibrationSyn(int BladeNum,BOOL on)
//{
//	//--------- GLK ------------
//	if(MachineModel == GLK_MACHINE)
//	{
//		if(on)	// 开
//		{
//			if(BladeNum == GLKDRILL)	// GLK  孔
//			{
//				printf(" GLKDRILL_ON! ");
//				if(DspIOBlock.X018 != 0)  // 钻孔
//				{
//					return 0;	//
//					//return 1; 	// 需同步
//				}
//			}
//		}
//		else  // 关 GLK
//		{
//				if(!DspIOBlock.X018)  // 需关
//					return 1;	//  需同步
//		}
//		return 0;	// 不需要同步
//	}
//
//	//--------- 其 它 机 型 , 全系列(除SC,SCT,GLK)使用PUNCH1 的吸气  ------------
//	if(on)
//	{
//		switch(BladeNum)
//		{
//			case EOTBLADE: //开电振动刀
//			case EOTDRILL:
//				if(DspIOBlock.X010 != 0) // 开
//				{
//					return 0;	// 提高切割效率, 提前开 , 不需同步
//					//return 1;	// 需同步
//				}
//				break;
//
//			case DRTBLADE: //开启, DRT
//				if(DspIOBlock.X018 != 0) // 0 开启
//				{
//					return 0;	// 提高切割效率, 提前开 , 不需同步
//					//return 1;	// 需同步
//				}
//				break;
//			case POTBLADE: //开气动振动刀 , PRT 与 POT 相同
//				//if(bNoCBoard)	//无c板
//				//{
//				//	return 0;	//  不需同步
//				//}
//				if(!bPOTtrue)
//				{
//					return 0;	// 提高切割效率, 提前开 , 不需同步
//					//return 1;	// 需同步
//				}
//				break;
//			case MILLING:	//开铣刀
//			case MILLING1:	//开铣刀
//			case MILLING2:	//开铣刀
//			case MILLING3:	//车?
//				if(bNoCBoard)	//无c板
//				{
//					return 0;	//  不需同步
//					//return 1;	// 需同步
//				}
//				if(!bEnMilling) //无铣刀功能
//				{
//					return 0;	//  不需同步
//					//return 1;	// 需同步
//				}
//				if(!bMillingtrue) // 未开 铣刀
//				{
//					return 0;	// 提高切割效率, 提前开 , 不需同步
//					//return 1;	// 需同步
//				}
//				break;
//			case PT3_1:  // 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
//			case PT3_2:  // 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
//			case PUNCH1:
//			case PUNCH2:	//开吸气
//				if(!bXiQitrue)
//				{
//					return 0;	// 提高切割效率, 提前开 , 不需同步
//					//return 1;	// 需同步
//				}
//				break;
//
//			default:
//				return 0;	//不需 同步
//		}
//		return 0;	// 不需要同步
//	}
//	else  // 关
//	{
//		if(!DspIOBlock.X018)	return 1;	// 需同步 主动轮 DRT
// 		if(!DspIOBlock.X010)	return 1;	// 需同步 电振动 EOT
//		if(bPOTtrue)   			return 1;	// 需同步 // POT
//		if(bMillingtrue)		return 1;   // 需同步 铣 刀
//		if(bXiQitrue) 			return 1;	// 需同步 吸气 , 不需要 特意同步 // FPGA IO 不需要 特意同步
//	}
//	return 0;	//不需要同步
//}


// 上电时关所有振动刀
//void ResetVibration(void)
//{
//	DspIOBlock.X018 = 1; //关 主动轮转刀
//	DspIOBlock.X010 = 1; //关电振动
//	WriteDspIO();	//写
//	bPOTtrue = FALSE;
//	bMillingtrue = FALSE;
//	//---关 铣 刀, 关 气 动 振 动 刀-------
//	//if(bNoCBoard)	//无c板
//	//{
//	//	return ;
//	//}
////	//关 气 动 刀
////	printf("\n Turn off Winding vibration!");
////	OpenWindVibration(0);	//关气动电磁阀
//	// 关 铣 刀
////	if(bEnMilling)
////	{
////		printf("\n Turn off Milling blade!");
////		OpenMillingBlade(0,0,0);	//关铣刀 , 含 PC 控制 铣刀 , 不需确认
////		bMillingtrue = 0;
////
////	}
//
//}



//---------------------------------------------------------------
//changed by wuyj 2012.05.15--------
//转到绝对角 pps
extern int IsMoDaoOnOff(int );
int RotatePluseTo(I32 Z) // absZ	//有方向检测, 若 无方向则不转
{
	//Absz = Z;	//送值
	return SUCCEED;
}
//{
//	int bDir, dz, nRet;
//
//	dz = GetMinDz(Z);
//	bDir = GetCurrentbDir();
//	if(!bDir) return SUCCEED;    //不转向
//	nRet = TurnDirect((I32)dz,TACCMODE);
//	if(nRet == SUCCEED) Absz = Z;	//送值
//	return nRet;
//}

int GlkEOTPluseTo(I32 Z) // GLK EOT 无方向也转 , absZ	//有方向检测, 若
{
	int dz;
	int nRet;

	dz = GetMinDz(Z);
	nRet = TurnDirect((I32)dz,TACCMODE);
	if(nRet == SUCCEED) Absz = Z;	//送
	return nRet;
}


//
int GetbDir(int SPx)	// 斜刀一定有方向 , 取sp的方向粜
{
	return 0;
//	int BladeIndex,bDir,BladeNum;
//	//--------------------------------------
//	BladeIndex = GetBladeIndex(SPx);
//	BladeNum = GetBladeNum(SPx);
//	bDir = m_Para.DesignPara.Blade_Info[BladeIndex].bDir ;
//	if(BladeNum == XIEDAO || BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE )	bDir = 1;// 斜刀一定有方向
//	return bDir;

}

int IsTuWenBlade(int SPx)	// Get  bTuWen blade by spx
{
	int bTuWen,BladeNum;
	//--------------------------------------
	//BladeIndex = GetBladeIndex(SPx);
	BladeNum = GetBladeNum(SPx);
	//bDir = m_Para.DesignPara.Blade_Info[BladeIndex].bDir ;
	if(BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE )	bTuWen = 1;// 
	else													bTuWen = 0;
	return bTuWen;

}


//------取刀座南对座 -----------
void GetSocketOffsetPPs(int socketno,int subindex,F32 *X,F32 *Y)	//units: pps  angle: pps
{
	F32 dx,dy;


	//-----------------------------------
	GetSocketOffset(socketno,subindex,&dx,&dy);	//units: 0.01mm 取屏? 含红光座, 视频 ,笔座 等
	 
	//-----To pps----------
	dx /= 100.0;
	dy /= 100.0;
	dx /= Precision;
	dy /= Precision;
	//----save------------
	*X = FtoINT(dx);
	*Y = FtoINT(dy);
	return;
}

// 取 x,y 钪? 当前座标减x,y则为 targetsocket,targetsub 的刀具座标
void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub, F32 *dx,F32 *dy) //pps
{
	F32 dx1,dy1;//dz1;
	F32 dx2,dy2;//dz2;
	F32 ddx,ddy;//ddz;
	//1----------main offset x,y------------   
    GetSocketOffsetPPs(currentsocket,currentsub,&dx1,&dy1);  //units: pps 含PPT,PTM,PTMS
	//2. 取 目 的 偏 移 位 置
    GetSocketOffsetPPs(targetsocket,targetsub,&dx2,&dy2);  //units: pps 含PPT,PTM,PTMS

	//3. 相 对 位 置  pps
	ddx = dx1 - dx2;
	ddy = dy1 - dy2;
	//ddx = dx2 - dx1;
	//ddy = dy2 - dy1;

	//----save----------
	*dx = ddx;
	*dy = ddy;
	//*dz = ddz;
}

//----------------------------------------------------
//显示暂停原
int ShowPauseCase(void) //显示暂停原因
{
	int PauseCase;
	PauseCase = GetPauseCase();	//取暂停原因
	switch(PauseCase)
	{
		case DSPBARRIER: //   ,不退出
			ShowBarrierStopMessage();	//显示信息
			break;
		case SUCCEED:	//无错,为暂停
			ShowMessageA("Press Paus start");
			break;
		case MILLINGERROR: //铣刀错误
			ShowMessageA("Milling error");
			break;
		case VIBRATIONERROR: //振动刀
			ShowMessageA("Vibration error");
			break;
		//--GLK  EOT 刀方虿徽?-----------
		case EOTBREAKSTOP:
			ShowMessageA("Pleas Rerotate");	// 
			break;
		//--GLK  钻 孔 1  不 正 确 -----------
		case DRILL1ALARMBREAK:
			ShowMessageA("Drill1 error!");	// 
			break;
		//--GLK  钻 孔 2 不正确 -----------
		case DRILL2ALARMBREAK:
			ShowMessageA("Drill2 error!");	// 
			break;
		default:	//
			ErrorHandler(PauseCase);	//允
			break;		
	}
	return PauseCase;
}

//---------------------------------------
//自动响应有障碍物的直线移动, 不退出
// 若 bEnPause = 0 ,不响应 障碍物
extern BOOL LineMoveTo3(BOOL bUVW,F32 Dx,F32 Dy,F32 Dz,bool bSacc,bool bEnPause,TiDuVar_vel *pTiDu);
//BOOL LineMove_Line3_DealBarrier(I32 dx,I32 dy,F32 dz,F32 v0,F32 Vt,bool bSacc,bool bEnPause,float acc,bool bEnCancel)
//{
//	int nRet = LineMoveTo3(XYZ,dx,dy,dz,bSacc,(bEnPause||bEnCancel),&TiDu_Vt_E);
//	return nRet;
//}
//{
//	int bPause;
//	int nRet;
//	int bEnPauseCancel;
//	//F32 s; //,oacc,vt;
//	I32 tarx,tary,tarz;
//
//	nRet = SUCCEED;
//	bEnPauseCancel = (bEnPause || bEnCancel);
//	tarx = Absx_val + (I32)dx;
//	tary = Absy + (I32)dy;
//	tarz = Absz + (I32)dz;
//
//	//--------------------------------------------
//	bPause = 0;
//	do{
//		if(!bPause)
//		{
//			nRet = LineMoveTo3(XYZ,dx,dy,dz,v0,Vt,bSacc,bEnPauseCancel,acc,1.0,&TiDu_Vt_E); //Deal barrier move
//			if(nRet == SUCCEED)  break;
//			else  //有障碍 ,不退出
//			{
//				if(nRet != PAUSE ) 	//非障?
//				{
//					m_bStop = 0;
//					m_Pause = 0;
//					MachineRdy = 0;  //需重新复位
//					break;	// 返回
//				}
//				if(m_bStop && bEnCancel) return CANCEL;  //顺
//				m_bStop = 0;
//				m_Pause = 0;
//				bPause = 1;
//				ShowPauseCase();
//			}
//		}
//		else
//		{
//		//------暂停------------------
//			TSK_yield_TSK();  //键扫描 响应
//			if(m_Pause) // 暂 停
//			{
//				if(m_bStop && bEnCancel) return CANCEL;  //退出
//				ClearAllBarrier();
//				m_bStop = 0;
//				m_Pause = 0; //清暂停
//				bPause = 0;	//重新启动
//				dx = (I32)tarx - Absx_val;//GetRemainderxyz(&dx,&dy,&dz,bUVW);	//取剩余值
//				dy = (I32)tary - Absy;
//				dz = (I32)tarz - Absz;
//			}
//			DELAY_US(10000);	//10ms
//		}
//	}while(1);
//
//	return nRet;
//}

int GetSocketBladeIndex(int socketno,int subindex)  // 由刀座取刀具序号 ,
{
	int index;
	if(socketno > MAXSOCKETINDEX) 	socketno = MAXSOCKETINDEX;	//SOCKET_TOTAL_NUM;
	if(socketno < 0) 				socketno = PENSOCKETNO;	//笔座标
	index = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex]; //索引号
	return index;
}

int ZGotoOrginZ(int bDir)  // 无方向时不嶙
{
	F32 zangle;
	int nRet;
	zangle = GetCurrentAllAngle();
	if(!bDir) zangle = 0.0;
	nRet = RotatePluseTo(-zangle); //有方向判断 ,  将方向移到复位处, 有方向判断,
	return nRet;
}

//换刀程
//需保证在饲八忻钪葱型瓿?否则x,y,z座标不对.
//motor 换刀
int ChangeSocketBySocket_A(int mainsocketno,int subindex) // 手动 + XK  , 范围 BladeCnt 由键响应限止
{
	return SUCCEED;
}
//{
//	int nRet,nRet1;
//	float dx,dy;
//	int bSocketchange;
//	int bDir;
//	F32 dz;
//
//	//------------------------------------------
//	if(mainsocketno > MAXSOCKETINDEX) 	mainsocketno = MAXSOCKETINDEX;	//SOCKET_TOTAL_NUM+2;
//	if(mainsocketno < 0)				mainsocketno = PENSOCKETNO;	// 小于 0 则合全定为 笔座
//
//	//--------清除机头警报-------------
//	if((nRet = HeadAlarmCheck()) != 0) //清警报 z,u 警报  , 只清 警报, 不换刀
//	{
//		ClearHeadMotorError();	 //清警报 z,u 警报  // sc, sc_t 开关 Z,U 伺服电机
//		AllPenUp_A(1);	//不抬电机, 关振动刀\吸气,抬 刀, 抬所有 IO 刀, 抬当前 电机刀  不 需 高 度 电 机 移 动 ( 无警报)
//		nRet = AllHigh_Rotate_Reset();	//会  , 会自动  恢复当前机?
//		//bUreset = TRUE;
//		//bZreset = TRUE;
//		return nRet;
//	}
//	else
//	{  //抬 当 前 刀  ,忽 略 出 错,
//		nRet = AllPenUp();	//抬电机, 关振动刀\吸气,抬 刀, 抬所有 IO 刀,抬 当 前 刀 具 ,忽 略 出 错, 抬刀(无暂停)
//		if(nRet != SUCCEED) return nRet;	// 出错则返 回
//	}
//	//--------抬刀后,Absu = 0 ----------
//	dx = dy = 0.0;
//	if((mainsocketno == CurrentSocketNo) && (CurrentSubIndex == subindex))
//		return SUCCEED;		//恍枰谢?
//
//	//----移动到复位时的位置--无方向时,Z不转动--------------
//	bDir = GetBladebDir(CurrentSocketNo,CurrentSubIndex);	// 取刀方向
//	nRet = 	ZGotoOrginZ(bDir);	// 将 当前刀具移到复位位置
//	Absz = 0;	//保证无方向时 Absz = 0
//	if(nRet != SUCCEED) return nRet;	// 出错则返
//
//	bDir = GetBladebDir(mainsocketno,subindex);	// 〉斗较?
//	dz = GetBladeAngle(mainsocketno,subindex); //取目标偏角
//	if(!bDir) dz = 0.0;
//
//	SetHeadAlarm(mainsocketno,subindex); //设置机头  (铣刀与振动刀警报 )
//	// 取 x,y 差值. 当前座标减x,y则为 socketno,subindex 的刀具座标
//	GetDefferentSocketOffsetPPs(CurrentSocketNo,CurrentSubIndex,mainsocketno,subindex,&dx,&dy);	//取相对位屏?,已考虑了红光 ,dz 无?
//
//	//---- 换 刀--- 锁 刀 座 --- 对 准 较 -------------
//	nRet1 = SUCCEED;
//	bSocketchange = TRUE;
//	//---非刀 则 Absz=0  Absu=0 (抬刀可以使 Absu = 0;
//	//if(mainsocketno <= 3 && mainsocketno >= 0)	// >3时, headchange 有检测,  带偏移量  切换 到 刀座 可能懈次欢作 或移动角度动作  blade-->blade  other-->blade
//	{		// 注 :一定  Absz = 补 偿 Absu = 补 偿
//		nRet1 = HeadChange(mainsocketno,subindex); //>3时, headchange 有检测, 无 Z 偏苹?,根据socketindex 锁缁,开振?对准方向
//		if(nRet1 != SUCCEED ) bSocketchange = FALSE;
//		if(nRet1 != SUCCEED)  goto SocketChangeOut;//有 警报  则退出
//	}
//
//	//--- 移动  --- 有 警报  则退出 -------
//	if((nRet = GetAlarm()) != SUCCEED)  goto SocketChangeOut;//有 警报  则退出
//
////---------运动到位----- 运动时有障-- 自动处理障碍物---------
////	if(PPsRangeOverCheck(Absx,Absy))	goto SocketChangeOut;	//检测是否在切割范围外, 切割范围外恍枰贫?
//
////---------运动到位-----防运动时有障?--自动处理障碍物---------
//	//dz -= Absz;// 此时 Absz,Absu 可能不为 0 ,因有补偿
//	nRet = LineMove_Line3_DealBarrier(dx,dy,dz,STARTVEL,MachineUnCutting_Vel,m_Para.bSacc,NOPAUSE,MachineEmpty_acc,NOCANCEL);
//	//
//	FPGA_DELAY(50000);	//50ms
//	//-------------Exit out-- Z 座 标 已 正 确不 需 再 加-------
//SocketChangeOut:
//	if(bSocketchange)	//已  换 成 功
//	{
//		//--------- 设 置 钻 孔 速 度 -----------
//		ChangeToZhuankong_Vel(mainsocketno);  // Only use in GLK
//		//-----------------------------------------------------------------
//		CurrentSPx 			= GetPenSPNum(mainsocketno,subindex);	//红光, 摄像 --> 设取对应的sp号
//		CurrentSocketNo 	= mainsocketno; CurrentSubIndex = subindex;//取对应的刀座号 socketno;
//		CurrentIndex		= GetSocketBladeIndex(mainsocketno,subindex); //索引号 , 红光, 摄像 , 设市蚝?//当前刀蚝?
//		currentBladeNum		= m_Para.DesignPara.Blade_Info[CurrentIndex].BladeNum;	//刀具号
//		//---座标与 -------------------
//		Absx_val -= (I32)dx;
//		Absy -= (I32)dy;
//		Absz -= (I32)dz; // 其实 正常时 Absz = 0
//	}
//	//-----换刀, 修改刀具深度时, 更新 落刀基准深度 ---------
//	//SumComDu = 0L;	// 补偿的高度 值
//	//currXunHangPPs = HighSetDeps = GetCurrentDepthPPs();	// 高度巡航 用
//	//---------------
//	if(nRet1 != SUCCEED) 	return nRet1;
//	return nRet;
//
//}

//-------------------------------------------
extern int Glk_FZParaSet(int bkeeppressure);
extern bool pVacCheck(void); // 气 压 检 测 , 若 返 回 非 成 功 则 需 报 ?
extern int bKeepPressure;
//------------------------------------
 int DSPZhuankong_vel1,DSPZhuankong_vel2,DSPZhuankong_vel3;
//int DSPZhuankong_vel1   = DSPZhuankong2_vel; //  钻 孔 2 速 度
//int DSPZhuankong_vel2   = DSPZhuankong3_vel;//   钻 孔 3 速 度
//int DSPZhuankong_vel3   = DSPZhuankong1_vel;//   钻 孔 1 速 度

void ResumeZhuangkongSpeed(void)  //
{
	DSPZhuankong_vel1 = DSPZhuankong1_vel; //  钻 孔 2 速   ExpandPara[51]
	DSPZhuankong_vel2 = DSPZhuankong2_vel;//   钻 孔 3 速 度 ExpandPara[52]
	DSPZhuankong_vel3 = DSPZhuankong3_vel;//   钻 孔 1 速 度 ExpandPara[84]
}
void ChangeToZhuankong_Vel(int socketno)	// Only use in GLK_MACHINE
{	//--------- 设 置 钻 孔 速 度 -----------
	if(MachineModel == GLK_MACHINE)
	{
		if(socketno == 2)		DSPZhuankong_vel1 = DSPZhuankong2_vel; //  钻 孔 2 速 度
		else if(socketno == 3)	DSPZhuankong_vel1 = DSPZhuankong3_vel;//   钻 孔 3 速 度
		else					DSPZhuankong_vel1 = DSPZhuankong1_vel;//   钻 孔 1 速 度
		Glk_FZParaSet(bKeepPressure);	//保持原气压, 气 压 设 置 (不茉?TSK_yield_TSK 中调用)
	}
}

//int IsGLK_EOT_on()
//{
//	if(DspIOBlock.X010 == 0)	return 1;	// 0 表示开
//	else						return 0;	// 1 表示 关
//}

//需保证在此前所有命令执行完成,否则x,y,z座标不对.
//motor 坏?
int ChangeSocketBySpx_A(int SPx) // Hpgl file, 范围 BladeCnt 由GetMainSocketbySpx 中 GetManualSocketbySpx 限止, 无红光 , 摄像头 , 否则出错
{
	int nRet,nRet1;
	float dx,dy;
	int mainsocketno;
	int index;
	int bSocketchange;
	int SubIndex2;
	F32 dz;
	int bDir;

	//--------清除机头警报-------------
	if((nRet = HeadAlarmCheck()) != 0) //清警报 z,u 警 报
		return nRet;			// 2017.8.28 add , 直接返回 , 以前无
	//------------------------------------------------
	dx = dy = 0.0;
	mainsocketno =  GetMainSocketbySpx(SPx,&SubIndex2);  // 有 BladeCnt 限止, 刀座号 , 机座号相时可能座标偏移量不同
	if(mainsocketno == CurrentSocketNo && SubIndex2 == CurrentSubIndex)	 // 机 座 号 相 同 可 能 座 标 偏 移 量 不 同 (冲孔组件)
		return SUCCEED;		//不需要切换
	
	//---------------------------------
//	if(IsGLK_EOT_on())	// GLK 已 开
//	{
//		GLK_OnOffVibration(0,0);	//// 只有关闭才 有 延迟  先降速 再? Only use for GLK,其它机型不操作, 关 多 裁 振 动 刀
//	}
	// 抬当前刀具
	nRet = AllPenUp();	// 抬电, 关振动刀\吸气,抬 刀, 抬所有 IO 刀, 抬刀(无暂停), 不能返回,否则可能出错
	if(nRet != SUCCEED)				return nRet;	

	//----移动到复位时的位--无方向时,Z不转动--------------
	bDir = GetBladebDir(CurrentSocketNo,CurrentSubIndex);	// 取刀方向
	nRet = 	ZGotoOrginZ(bDir);	// 将 当前刀具移到次晃恢
	Absz = 0;	//保の薹较蚴 Absz = 0
	if(nRet != SUCCEED) return nRet;	// 出错则返回

	bDir = GetBladebDir(mainsocketno,SubIndex2); // 取 刀 方 向
	dz = GetBladeAngle(mainsocketno,SubIndex2);  // 取 目 标 偏 角
	if(!bDir) dz = 0.0;

	SetHeadAlarm(mainsocketno,SubIndex2); //据刀座设定是否需要 检测 振动刀或车故障
	GetDefferentSocketOffsetPPs(CurrentSocketNo,CurrentSubIndex,mainsocketno,SubIndex2,&dx,&dy);	//取相对位移量 ,已考虑了红光 ,dz 无用

	//----换刀?-锁刀座--对准方向-------------
	nRet1 = SUCCEED;
	bSocketchange = TRUE;
	//---非刀 则 Absz=0  Absu=0 (抬刀梢允 Absu = 0;
	//if(mainsocketno <= 3 && mainsocketno >=0)	// 切换 到 刀座 blade-->blade  other-->blade
	{	// 注 :一定  Absz =补偿 Absu = 补偿
		nRet1 = HeadChange(mainsocketno,SubIndex2); //>3时, headchange 有检测,  根据无 Z 莆恢, 锁电机,开振动刀,对准方向
		if(nRet1 != SUCCEED ) bSocketchange = FALSE;
	}
	//---------运动到位-----防运动时有障碍物---自动处理障碍物---------
	dz -= Absz;// 此时 Absz,Absu 可能不为 0 ,因有补
	//7. 设当前刀具, 恢复当前
	if(bSocketchange)	//已 切 换 成 功
	{
		//--------- 设 置 钻 孔 速 度 -----------
		ChangeToZhuankong_Vel(mainsocketno);	// 设 置 钻 孔 速 度

		//---------------------------------
		index = m_Para.DesignPara.Socket_Info[mainsocketno].BladeIndex[SubIndex2]; //索引
		CurrentSPx			= SPx;
		CurrentSocketNo 	= mainsocketno; CurrentSubIndex = SubIndex2;//取  socketno;
		CurrentIndex		= index;
		currentBladeNum		= m_Para.DesignPara.Blade_Info[index].BladeNum;	//刀具号
		//---座标与 ----Z 座 标 已  不 需 再 加---------------
		Absx_val -= (I32)dx;
		Absy -= (I32)dy;
		Absz = -(I32)dz;  //dz 实际未走,所以需减掉
		//PT3HighDeal(0);	// 落 PT3 到位置, 会 检 测 当 前 是 否 为 PT3, PT3 处理抬刀 , 非 PT3 则不处理
	}
	//-----换刀, 修改刀具深度时, 更新 落刀基准深度 ---------
	//SumComDu = 0L;	// 补偿的高度 值
	//currXunHangPPs = HighSetDeps = GetCurrentDepthPPs();	// 高度巡航 用

	//-------------------
	if(nRet1 != SUCCEED) 	return nRet1;
	
	return nRet;
}
//换刀程
//需保      否则x,y,z座标不对.
//motor 换刀

//int ChangeSocketBySpx(int SPx) // 一定切换不到红光
//{
//	//---------------------------------------------------------
//	int nRet = ChangeSocketBySpx_A(SPx);	//换刀程序, 已考虑 redlight
//	//-----------------------------------------------
//	if(!IsThereHead())	//无机头,u,z 可以复位不成功
//	{
//		printf("\n No Head,socketspx ignor!");
//		nRet = SUCCEED;
//	}
////	else // 可以有 4 铣刀
////	{
////		MillingErrCtrWord = GetMillingCtrWord(CurrentSocketNo);	// 确定铣刀   MillingErrCtrWord
////	}
//
////	//-----换刀 则 对刀 ----- 检测 是否 需要对刀 ------
////	if(nRet != SUCCEED)	return nRet;
////		nRet = CuttingHighChk(0);	// 切割前 高度检测, 若需定高度 则需 要对刀
//
//	return nRet;
//}

int ChangeSocketBySocket(int mainsocketno,int subindex) // 手动 , HeadChange 已有功能码, 手动+ XK  笔+刀座+红光+摄像头
{
	int nRet;
	//-------------------------
	nRet = ChangeSocketBySocket_A(mainsocketno,subindex);	//换刀程序, 已考虑 redlight
	if(!IsThereHead())	//无机头,u,z 可以复位不晒?
	{
		printf("\n No Head,socketbysocket ignor!");
		nRet = SUCCEED;
	}
	else  // 可 4 铣刀
	{
		MillingErrCtrWord = GetMillingCtrWord(CurrentSocketNo);	// 确定铣刀控制字 MillingErrCtrWord
	}
	return nRet;
}


void SetEOTPWM_duty(unsigned int duty) //duty 转速度 最大 3000
{
	duty /= 3.0;
	if(duty > PWM_EOT_PERIOD)    duty = PWM_EOT_PERIOD;
	EPwm5Regs.CMPB = duty;	                    // set duty
}

/*
void SetShaLunPWM_duty(unsigned int duty) //duty(0~100) 转速度 最大 3000
{
	if(duty > 100)  duty = 100;
	duty *= 30;
	if(duty > 2999)    duty = 2999;	//最大 2999, 50khz
	EPwm6Regs.CMPB = duty;	                    // set duty
}
*/

void EOT_PWM_duty_immidiatly(UINT dutyx)  // 立即写 刀速度 PWM  最 高 3000
{
	F32 tmp;
	//CPU_SR_ALLOC();
	unsigned int HLevel;
	unsigned int TargetLevel;
	//int Hcnt;	//Tcnt;

	if(dutyx > 255)  dutyx = 255;
	tmp = dutyx;
	tmp /= 255.0;  tmp *= PWM_EOT_PERIOD;
	TargetLevel = EPwm5Regs.CMPB;
	if(TargetLevel > PWM_EOT_PERIOD)  //9999
	{
		TargetLevel = PWM_EOT_PERIOD;
	}
	if(tmp > PWM_EOT_PERIOD)  	HLevel = PWM_EOT_PERIOD;
	else						HLevel = FtoINT(tmp);

	EPwm5Regs.CMPB = HLevel;	                    // set duty 50% initially

}

// Only use in main loop;
void EOT_PWM_duty(UINT dutyx)  //  最 高 3000
{
	F32 tmp;
	//CPU_SR_ALLOC();
	unsigned int HLevel;
	unsigned int TargetLevel;
	//int Hcnt;	//Tcnt;
	//duty /= 3.0;
	if(dutyx > 255)  dutyx = 255;
	tmp = dutyx;
	tmp /= 255.0;  tmp *= PWM_EOT_PERIOD;
	TargetLevel = EPwm5Regs.CMPB;
	if(TargetLevel > PWM_EOT_PERIOD)  //9999
	{
		TargetLevel = PWM_EOT_PERIOD;
	}
	if(tmp > PWM_EOT_PERIOD)  	HLevel = PWM_EOT_PERIOD;
	else						HLevel = FtoINT(tmp);

	if(TargetLevel < HLevel)
	{
		while(TargetLevel != HLevel)
		{
			//改为 伺服电限止 最大 加速度
			TargetLevel += 8;
			EPwm5Regs.CMPB = TargetLevel;	                    // set duty 50% initially
			if(TargetLevel > 7000) 		DELAY_US(3000);	//  3ms                // set duty 50% initially
			else if(TargetLevel > 4000) DELAY_US(800);	// 800US
			else				  		US_DELAY(300); 	// 120US
			if(TargetLevel >= HLevel) break;
		}
	}
	else
	{
		while(TargetLevel != HLevel)
		{
			TargetLevel -= 10;
			EPwm5Regs.CMPB = TargetLevel;	                    // set duty 50% initially
			if(TargetLevel > 700)  		DELAY_US(700);  // 210ms	600
			else if(TargetLevel > 300) 	US_DELAY(400);	// 160ms 	200 0.2ms
			else if(TargetLevel > 10)	US_DELAY(200);	// 60ms 
			else	
			{	
				TargetLevel = HLevel; 
				EPwm5Regs.CMPB = HLevel; 		
			}
			if(TargetLevel <= HLevel) break;

		}
	}
//	//--------- 防 GLK FZ 板 断线检测 报警 -------------------
//	{
//		DisableInterrupt;
//		if(Glk_ki_Timer < 15) Glk_ki_Timer = 15 ;	// 刀 智 能 通 信 故 障 动 作  时 间  150 ms ,  错 200ms
//		EnableInterrupt;
//	}
		
}

//void StopGLK_EOT()	// 防重复关闭	// 关 GLK 振动刀
//{
//	if(DspIOBlock.X010 != 1)	// 1 表示 关闭
//	{
//		DspIOBlock.X010 = 1;
//		WriteDspIO();	// 写 入
//		printf(" Turning off GLK_EOT! ");
//	}
//}


//void StartCLK_EOT()	// 防重复开启	// 开 GLK 振动刀
//{
//	if(DspIOBlock.X010 != 0)	// 0 表示 已开始
//	{
//		printf(" Turning on GLK_EOT! ");
//		DspIOBlock.X010 = 0;
//		WriteDspIO();	//写入
//		DELAY_US(10000); //10ms
//	}
//}


void GLK_VibrationSpeed(int VibrationSpeed,bool bOn)  // 显示 + speed
{
//	if(MachineModel != GLK_MACHINE)  return;// Only use for GLK
//	//VibrationSpeed *= 11.7;	// 转 速 最高为 3000rmp
//	// 显示
//	if(bOn) // 开
//	{
//		StartCLK_EOT();		// 防重复开启 ,  开 GLK 振动刀
//	}
//	EOT_PWM_duty(VibrationSpeed);  // 调到 所需要的速度
	// 关闭 放在 GLK 抬后 等待时间 后?闭
	//if(!bOn)
	//{
	//	StopGLK_EOT(); // 防重复 乇? 并显示
	//}

}



//void GLK_OnOffVibration_A(int VibrationGrade,bool bOn) // 只开不关  // 关闭 放在 GLK 抬后 等待时间 后关 闭 Only use for GLK
//{
//	int	VibrationSpeed;
//	switch(VibrationGrade)
//	{
//		case 0:		// 抬刀速度
//		case 1:		// 抬刀速度, 1 级落刀
//			VibrationSpeed = m_Para.ExpandPara[72]; // 多 裁 振  速 度 , 抬 刀 速 度
//			break;
//		case 2:     //  落 刀 速 度
//			VibrationSpeed = m_Para.ExpandPara[47]; // 多 裁 振 动 速 度 , 落 刀 速 度
//			break;
//		default:	// 磨刀速度
//			VibrationSpeed = m_Para.ExpandPara[53]; // 磨刀速度 , 多 裁 振 动   ,  刀 速 度
//			break;
//	}
//	//if(!bOn)	VibrationSpeed = 10;	// 关 振动 stop GLK_EOT , 不用, 有抬刀速
//	//VibrationSpeed *= 11.7;	// 转 速 最高为 3000rmp
//	//if(MachineModel == GLK_MACHINE)  // Only use for GLK
//	GLK_VibrationSpeed(VibrationSpeed,bOn);  //Only use for GLK , 只开 不 关 , 关闭 放在 GLK 抬后 等待时间 后关 闭
//}


//void GLK_OnOffVibration(int VibrationGrade,bool bOn) // 关闭 放在 GLK 抬后 等待时间 后关 闭 Only use for GLK
//{
//	int VibrationSpeed;
//	switch(VibrationGrade)
//	{
//	case 0:		// 抬刀速度
//	case 1:		// 抬刀速度, 1 级落刀
//		VibrationSpeed = m_Para.ExpandPara[72]; // 多 裁 振  速 度 , 抬 刀 速 度
//		break;
//	case 2:     //  落 刀 速 度
//		VibrationSpeed = m_Para.ExpandPara[47]; // 多 裁 振 动 速 度 , 落 刀 速 度
//		break;
//	default:	// 磨刀速度
//		VibrationSpeed = m_Para.ExpandPara[53]; // 磨刀速度 , 多 裁 振 动   ,  刀 速 度
//		break;
//	}
//	GLK_VibrationSpeed(VibrationSpeed,bOn);  //Only use for GLK , 只开 不 关 , 关闭 放在 GLK 抬后 等待时间 后关 闭
//	//GLK_OnOffVibration_A(VibrationGrade,bOn);	// 只开,  不关
//
//	if(!bOn)  // 只有关闭  有 延迟
//	{
//		DELAY_US(100000);	// 100ms 关闭
//		StopGLK_EOT(); // 防重复 关闭, 并显示
//
//	}
//}




//#define DOWNPOSITION 1
// cnt 表示反转
// 切 割 过 程 中 调 用 需 要 同 步
// 切 割 过 程 中 磨 刀 时 同  需 要 空 走
// 手 动 磨 刀 , 无 现 场 保 存 与 恢 复

I32 GetModaoJiao(int FaceNo,I16 *pmodaojiao )  // 取磨面 夹角
{
	F32 modaojiao_adjust;
	I32 absz;
	F32 modaoconst,modaojiao;

#define JIAJIAO_CONST1_DG  65.0F	// 第1面夹角
#define JIAJIAO_CONST2_DG  210.0F	// 第2面夹角
	if(FaceNo == 1){
		modaojiao_adjust = U8toInt16(m_Para.ExpandPara[107] & 0x0FF); //0.1度 , 有正负
		modaoconst = JIAJIAO_CONST1_DG;
	}else{
		modaojiao_adjust = U8toInt16(m_Para.ExpandPara[108] & 0x0FF); //0.1度 , 有正负
		modaoconst = JIAJIAO_CONST2_DG;
	}
	modaojiao_adjust *= 0.1; // 0.1dg --> dg
	modaojiao = modaoconst + modaojiao_adjust;	// 总夹角
	absz = FtoINT(modaojiao/360.0 * zRotate);
	if(pmodaojiao)	*pmodaojiao = modaojiao*0.1;	// 化为 0.1度
	return absz;
}
void WaitMoDaoTimeOver(int Facesno) // 等待磨刀时间
{
	F32 waitTime;
	if(Facesno == 1){	// 第一面
		waitTime = m_Para.ExpandPara[109];	// 8ms
	}else{	//第 2 面
		waitTime = m_Para.ExpandPara[117];	// 8ms
		if(waitTime == 0)	// 无时间则取 第一面的时间
			waitTime = m_Para.ExpandPara[109];	// 8ms
	}
	if(waitTime < 1)  waitTime = 1;
	waitTime *= 8000;	// unit:8ms
	DELAY_US(waitTime);
}

extern bool SetSP2Out(int sp2no,int bOn);	// 对 FPGA SP2 口操作 (共6个 IO 口)
extern bool SetClrOut(int Clrno,int bOn);	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)
//extern int SetShaLunSpeed(int bDirect);  //设置砂轮速度 //73
int WaitShaLunOpen(int bPenDown) // 等待 Motor1NSDSP 与 bPenDown 同相。等待 PENDOWN 靠近，PENUP 远离
{
	return 1;	// 成功
}
int GLK_MoDao_B(void)	// 主动谁磨刀。 不需要  磨 刀 方式 2 , 电机磨刀
{
	return SUCCEED;
}

//{
//	int nRet;
////	F32 modaojiao_adjust;
//	I32 absz,abszbak;
////	F32 modaojiao,modaotime;
//	int cnt;
//	CPU_SR_ALLOC();
//
//	//-----------------EOT 已落下则不能磨刀 --------------------
//	nRet = SUCCEED;
//	if(MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen2)	return SAFTYPROTECT; //不能磨刀，刀已落
//	//------- 刀智能的 偏转值 清 0---------------
//
//	WaitQueueEmpty(2000000); // 等队列 空
//	if(bSoftAki_en) {
//		ResumeZcomPlsZero();  // 磨刀清 0
//		ResumeCoffsetAngleZero(); //零间隙 偏转 清 0
//	}
//	//------压料盘 不动作 ----------
//	//------抬刀到顶，先磨下半段--------
//	nRet = SetMoDaoPressure(0,0);	// 第1面磨刀压。 队列方式写， 设置 磨刀压力, clrout4
//	nRet = GLK_MoDaoOnOff(PENUP);  // 砂轮远离 刀锋
//	SetClrOut(5,0);	// 磨刀气缸 上抬,抬到上位，先磨下半段
//	if(nRet != SUCCEED)  return nRet;
//	if(!WaitShaLunOpen(PENUP))   return SHALUNKAOJINGERROR;  //等不到  砂轮 未远离 则报警
//	//DELAY_US(100000); //ESTOP0; // debug
//
//	//--------启 动 磨 刀 速 度----------
//	abszbak = Absz;
//	GLK_OnOffVibration(MODAOSPEED,1);	// 磨刀时，开启 振动刀 以 MODAOSPEED 速度 振动
///*
//	磨刀信号列表：
//	IO_OUT1---控制砂片靠近刀锋GLK_MoDaoOnOff
//						CLROUT4	---PWM,FPGA_P182该位置由PWM1控制磨刀压力 及压料盘压力控制。ExpandPara[16], FUN=SetMoDaoPressure
//								压料盘压力控制 ,ExpandPara[17], FUN=SetYalaopangPressure
//						SP2OUT6---PWM,FPGA_P168该位置由PWM2 控制磨刀砂轮速度 ,ExpandPara[73] ,
//						SP2OUT4---控制磨刀砂轮旋转,FUN=SetSP2Out
//						//XIN12------PWM 控制磨刀砂轮速度，     	ExpandPara[73] , 	FUN=SetShaLunPWM_duty --GPIO11
//						CLROUT5---磨振动刀上，下移动控制（注：与振动刀抬落刀控制IO_OUT2不是同一信号,FUN=SetClrOut）
//						IO_OUT10--振动刀EOT使能信号
//						XIN10------PWM,磨刀EOT速度控制信号，	ExpandPara[74], 	FUN=EOT_PWM_duty --GPIO9
//						IO_OUT5---压料盘抬落控制
//						CLROUT6---GLK--磨刀电机方向控制,FUN=SetClrOut
//*/
//	//------ 旋转到第一面磨刀位 ----------
//	abszbak = Absz;	// 保存原始位置
//	cnt = m_Para.ExpandPara[148];  //磨刀次数 ， 最少一次
//	DisableInterrupt;
//	m_Pause = m_bStop = 0;
//	EnableInterrupt;
//	//-------- 开电机 -----------------
//	SetClrOut(6,0);	 // GLK--磨刀电机方向控制
//	nRet = SetMoDaoPressure(0,0);	// 第1面磨刀压。 队列方式写， 设置 磨刀压力, clrout4
//	if(nRet != SUCCEED) 	goto MoDaoFailOutLoop; //DELAY_US(100000); ESTOP0; // debug
//	nRet = SetShaLunSpeed(0);  	// 磨刀。 队列方式写，设置砂轮速度
//	if(nRet != SUCCEED) 	goto MoDaoFailOutLoop; //DELAY_US(100000); ESTOP0; // debug
//	SetSP2Out(4,1);				//  控制砂轮 旋转
//	DELAY_US(100000); //100ms
//	do{
//		//---旋转到位 --------------
//#define FIRSTMODAO 		1
//#define SECONDMODAO  	2
//		absz = GetModaoJiao(FIRSTMODAO,0);  // 取第一面夹角值w
//		nRet = GlkEOTPluseTo(absz);		// 转到位
//		if(nRet != SUCCEED) 	goto MoDaoFailOutLoop;
//		WaitQueueEmpty(2000000); // 等队列 空
//		//----磨刀压力，砂轮靠近，启动磨刀泵轮--------------
//		DELAY_US(10000); // 10MS
//		nRet = GLK_MoDaoOnOff(PENDOWN);  //控制砂片靠近刀锋
//		if(nRet != SUCCEED) 	goto MoDaoFailOutLoop;
//		if(!WaitShaLunOpen(PENDOWN))  { nRet = SHALUNKAOJINGERROR; goto MoDaoFailOutLoop;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//		//DELAY_US(10000); //10ms
//		//----- 等待一段时间 -----------
//		WaitMoDaoTimeOver(1); //等待磨刀 时间到
//		DELAY_US(10000); //ESTOP0; // debug
//		//---------磨上半段，磨刀气 罐下压-----------------
//		SetClrOut(5,1);	// 磨刀气缸 下压
//		DELAY_US(30000); //ESTOP0; // debug
//		//----- 等待一段时间 -----------
//		WaitMoDaoTimeOver(1); //等待磨刀 时间到
//		DELAY_US(10000); //ESTOP0; // debug
//
//		//----- 第一面完成 ，开始下一次 -----------
//		nRet = SetMoDaoPressure(1,0);	// 第2面磨刀压。队列 方式写。 设置 磨刀压力, clrout4
//		SetSP2Out(4,0);	//  砂轮 停转
//		GLK_MoDaoOnOff(PENUP);  // 砂轮远离 刀锋
//		if(!WaitShaLunOpen(PENUP))  { nRet = SHALUNKAOJINGERROR; goto MoDaoFailOutLoop;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//		//DELAY_US(100000);
//		absz = GetModaoJiao(SECONDMODAO,0);  // 取第2面夹角值
//		nRet = GlkEOTPluseTo(absz);		// 转到位
//		if(nRet != SUCCEED) 	goto MoDaoFailOutLoop; //
//		WaitQueueEmpty(2000000); // 等队列 空
//		//----磨刀压力，砂轮靠近，启动磨刀泵轮--------------
//		GLK_MoDaoOnOff(PENDOWN);  //控制砂片靠近刀锋
//		SetClrOut(6,1);	 // GLK--磨刀电机方向控制
//		SetSP2Out(4,1);		//  控制砂轮 旋转
//		if(!WaitShaLunOpen(PENDOWN))  { nRet = SHALUNKAOJINGERROR; goto MoDaoFailOutLoop;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//		//DELAY_US(300000); //100ms
//		//----- 等待一段时间 -----------
//		WaitMoDaoTimeOver(2); //等待磨刀 时间到
//		DELAY_US(10000); //ESTOP0; // debug
//		//---------磨上半段，磨刀气 罐上抬-----------------
//		SetClrOut(5,0);	// 磨刀气缸 上抬
//		DELAY_US(30000); //ESTOP0; // debug
//		//----- 等待一段时间 -----------
//		WaitMoDaoTimeOver(2); //等待磨刀 时间到
//		DELAY_US(10000); //ESTOP0; // debug
//		cnt--;
//		//------ 下一次  ------------
//		GLK_MoDaoOnOff(PENUP);  // 砂轮远离 刀锋
//		if(m_Pause || m_bStop)  break;	// 取消 或 暂停则退出
//		//------ 停转 并换方向 ------------
//		SetSP2Out(4,0);	//  砂轮 停转
//		if(!WaitShaLunOpen(PENUP))  { nRet = SHALUNKAOJINGERROR; goto MoDaoFailOutLoop;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//		//DELAY_US(100000); //100ms
//		SetClrOut(6,0);	 // GLK--磨刀电机方向控制
//		SetSP2Out(4,1);		//  控制砂轮 旋转
//
//	}while(cnt >0);
//
//	//---------- 完成 ------------
//	SetSP2Out(4,0);	//  砂轮 停转
//	GLK_MoDaoOnOff(PENUP);  // 砂轮远离 刀锋
//	if(!WaitShaLunOpen(PENUP))  { nRet = SHALUNKAOJINGERROR;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//	//DELAY_US(300000); //1s
//	nRet = GlkEOTPluseTo(abszbak);	// 转到原位
//	DELAY_US(10000); //ESTOP0; // debug
//	GLK_OnOffVibration(MODAOSPEED,0);	//  关 EOT
//	//DELAY_US(100000); //ESTOP0; // debug
//	return nRet;
//
//MoDaoFailOutLoop:
//	SetSP2Out(4,0);	//  砂轮 停转
//	GLK_MoDaoOnOff(PENUP);  // 砂轮远离 刀锋
//	if((nRet != SHALUNKAOJINGERROR) && !WaitShaLunOpen(PENUP))  { nRet = SHALUNKAOJINGERROR;}  //等待 PENDOWN 靠近，PENUP 远离 砂轮 未远离 则报警
//	SetClrOut(5,0);	// 磨刀气缸 上抬
//	GLK_OnOffVibration(MODAOSPEED,0);	//  关 EOT
//	//DELAY_US(100000); ESTOP0; // debug
//
//	return nRet;
//}

extern void ModaoDeal(void);	// 磨 刀 次 数 会 自 动 加 1, 磨刀缩进量处理
extern int GetGLKMachineModel();
extern int CombinDataInt(U16 *pPara);
// 手 动 磨 刀 , 无 现 场 保 存 与 恢 复
int GLK_MoDao(void)	//  磨 刀  时 x,y 移 动 速 度 ,距 离, 加 速 度
{
	return SUCCEED;
}
//{
//	int nRet;
//	//int	VibrationSpeed = m_Para.ExpandPara[53]; //m_Para.ExpandPara[53] 多 裁 磨 刀 振 动 速 度
//
//	if(MachineModel != GLK_MACHINE)	return SUCCEED;	//非 GLK 则返回
//	nRet = GetGLKMachineModel();
//
//	if(nRet ==3 && m_Para.ExpandPara[149] != GLSC_MODAO  ) return GLKGLSCNOMATCHERROR;//GLSC 被 动磨刀  则出错
//	if(CurrentDownGrade > 0) // 抬 刀
//	{
//		ShowMessage((unsigned char*)"Up head, please!");	//显 示 先 抬 刀
//		return SUCCEED;
//	}
//	//-------- 磨 刀 ----------
//	if(m_Para.ExpandPara[149] == GLSC_MODAO )	// 电机主动磨刀
//	{
//		//if(selectIO != 0)	return 	SAFTYPROTECT;	// 当前刀不是裁刀，不能磨刀
//		if(CurrentSocketNo != 0)	return 	SAFTYPROTECT;	// 当前刀不是裁刀，不能磨刀
//		nRet = GLK_MoDao_B();
//		if(nRet == SUCCEED) {
//			int shapicnt = CombinDataInt(&m_Para.ExpandPara[150]); //砂皮可用次数
//			if(shapicnt != 0) {
//				shapicnt--;
//				m_Para.ExpandPara[150] = (shapicnt>>8);
//				m_Para.ExpandPara[151] = (shapicnt &0x0FF);
//				CutterValue_buff.ExpandPara[150] = m_Para.ExpandPara[150];
//				CutterValue_buff.ExpandPara[151] = m_Para.ExpandPara[151];
//			}
//			else  nRet = SHAPENEEDCHANGE;
//		}
//		SetYalaopangPressure(0,1);	//队列写 还原成 压料盘 压力
//	}
//	else	// GLSA/GLK
//	{
//		ESTOP0; // debug
//		nRet = GLK_MoDao_A();
//	}
//	//---------------
//	GLK_OnOffVibration(MODAOSPEED,0);	// // 只有关闭才 有 延迟  关 振 动 刀
//
//	//------- 磨 刀 缩 进 量 处 理 -----------
//	ModaoDeal();	// 磨 刀 次 数 会 自 动 加 1, 磨刀缩进量处理
//
//
//	return nRet;
//}


int 	ManualGLK_MoDao(void )	//  磨 刀
{
	int nRet = GLK_MoDao();	//(0,0,0.0,0.0);
	return nRet;
}

//--------------------只 能 由 切 割 程 序 调 用 -----------------------------
int GLK_MoDao_tr_Cut(F32 Dx,F32 Dy,F32 velxy,F32 accxy )	// 磨刀 + 移动    x,y 不 准 , 磨 刀  时 x,y ?动 速 度 ,距 离, 加 速 度
{
	return SUCCEED;
}


//-------------------------------------------------------------------
//int GetHighComValue(int xrow,int ycol) // 返回 查表值, units: pps
//{
//	int index; // index = (col-1)Xrow+row-1; // 列减1 * 行总数 + 行值 - 1;
//	int bLow;
//	int offsethigh,offsethighPPS;
//	F32 tmp;
//
//	if(xrow < 0) xrow = 0;
//	if(ycol < 0) ycol = 0;
//	if(xrow > GraphMap.XRow)	xrow = GraphMap.XRow; 	// 行中有多少点
//	if(ycol > GraphMap.YCol) 	ycol = GraphMap.YCol;  // 列中有多少点
//	if(ycol >= 1)	ycol -= 1;
//	index 	= ycol * GraphMap.XRow + xrow;		// 整数行的点数 加入 X 行中的位置
//	if(index >= 1)	index -= 1;
//	//---- 由 高低 字节合并 得到 ， 分 高 低 8 位 ------------
//	bLow = index%2;  // 1 取 低位 值
//	index /= 2;
//	offsethigh = GraphMap.SourceHigh[index]; 	// units: pps , 最大+-1.27mm
//	if(!bLow)  offsethigh >>= 8; //取高位
//	if((offsethigh&0x0080))  offsethigh |= 0xFF00;	// 扩展符号位
//	else					 offsethigh &= 0x00FF;	// 清 除 高 8 位
//	//----- 0.01mm 化为 PPS ----------
//	tmp = offsethigh;
//	tmp *= Ufactor;	// 0.01mm -->pps
//	offsethighPPS = FtoINT(tmp);
//
//	return offsethighPPS;
//}

//--------------------------------------------
//#define DEAFULTNOCOM //默认 无高度巡航 , 正式使用时 , 注释该行
extern int bHighMape;	// 允许高度巡航 标志
//int GetOffsetHighPPs(F32 absXpps,F32 absYpps) // 返回: pps 取 x,y 对应的 高度巡航 补偿 值
//{   // X 方向 为行,  Y 方?为列 , 计算 列数 用 X 间距, 计算 行数 用 Y 间距
//	int xrow,ycol;
//	int offsethigh,offsethighx,offsethighy,offsethighxy,highpps;
//	F32 bbix,bbiy,bbixy;
//	F32 remx,remy,dhx,dhy,dhxy,ddx,ddy,ddxy;
//	F32 highcom,offsetxpps,offsetypps;
//	F32 dth,ddh;
//
//
//	// 默认 有 高度巡航
//	if(!bHighMape || m_Para.ExpandPara[226])	return 0;	// 无巡航 返回 0
//	//#endif
//	offsetypps = (absYpps - GraphMap.YBoardPPs);
//	offsetxpps = (absXpps - GraphMap.XBoardPPs);
//	if(offsetxpps < 0.0)	offsetxpps = 0.0;
//	if(offsetypps < 0.0)	offsetypps = 0.0;
//	xrow = (int)(offsetypps/(GraphMap.XRowDisPPs))+1; // 行数, Y 间距 计逄 行值
//	ycol = (int)(offsetxpps/(GraphMap.YColDisPPs))+1; // 列数, X 隔距 计算 列值 值
//	if(xrow > GraphMap.XRow)	xrow = GraphMap.XRow; 	// 行中有多少点
//	if(ycol > GraphMap.YCol)	ycol = GraphMap.YCol; 	// 行中有多少点
//	remx = offsetxpps - (ycol-1)*(GraphMap.YColDisPPs); // 余值 > 0
//	remy = offsetypps - (xrow-1)*(GraphMap.XRowDisPPs); // 余值 >0
//	bbix = remx/GraphMap.YColDisPPs; if(bbix > 1.0) bbix = 1.0;	//>=0 列间距 是 X 座标
//	bbiy = remy/GraphMap.XRowDisPPs; if(bbiy > 1.0) bbiy = 1.0;	//>=0 行间距 是 Y 座标
//	offsethigh = GetHighComValue(xrow,ycol); // 取高度补偿值 units:pps
//
//	//-----------x--y---------------------------------
//	offsethighx = GetHighComValue(xrow,ycol+1); // 取高度补偿值 units:pps
//	offsethighy = GetHighComValue(xrow+1,ycol); // 取高度补偿值 units:pps
//	dhx = offsethighx - offsethigh;
//	dhy = offsethighy - offsethigh;
//	ddx = dhx * bbix;
//	ddy = dhy * bbiy;
//	//---------- xy --------------------
//	offsethighxy = GetHighComValue(xrow+1,ycol+1); // 取高度补偿值 units:pps
//	dhxy = offsethighxy - offsethigh;
//	bbixy = (bbix > bbiy) ? bbix:bbiy;	// 取大?比例
//	ddxy = dhxy * bbixy;
//	if(bbix >= bbiy)	//x 比例 大, 在x 边, 或对角线上
//	{  // 以 bbix 计算 Y, 以 X 为基点
//		dth = ddxy - ddx;
//		if(bbix == 0.0) ddh = 0.0;
//		else			ddh = dth * bbiy/bbix;	// 取最终补偿值
//		highcom = offsethigh + ddx + ddh;
//	}
//	else  // y 比 例 大, 在y 边,
//	{ // 以 bbiy 计算 X, 以 Y 为基点
//		dth = ddxy - ddy;
//		ddh = dth * bbix/bbiy;
//		highcom = offsethigh + ddy + ddh;
//	}
//	//------------------------------------------
//
//	highpps = (int)FtoINT(highcom ); 	 					//  pps , 正表示向下, 越深
//	return highpps;
//}
//----------- 取 地图 地址 -----------
//U16 *GetGragphMapAddr()
//{
//	U16 *StartAddr = (U16 *)&GraphMap.SourceHigh[0];
//	return StartAddr;
//}

//int  FetchGraphMapBoard() // 取  框架
//{
//	int i;
//	U16 *StartAddr =(U16 *)&GraphMap.SourceHigh[0];
//	U16 OffsetAddr = HIGHMAPFORMWORDSIZE * HIGHMAPBOARDFORMNO; // 63 帧为 框架 帧
//
//	StartAddr += OffsetAddr;
//	i = 0;
//	GraphMap.XBoard 	= StartAddr[i++];   // units: mm , x边框距离 25.5cm
//	GraphMap.YBoard 	= StartAddr[i++];   // units: mm, y边框距离
//	GraphMap.XRow		= StartAddr[i++];   // X 原始行点数
//	GraphMap.YCol		= StartAddr[i++];   // Y 原始列点数
//	GraphMap.XRowDis 	= StartAddr[i++];   // X 原始行间距 units: 0.01mm
//	GraphMap.YColDis 	= StartAddr[i++];   // Y 原始列间距 units: 0.01mm
//	if(GraphMap.XRow < 3 || GraphMap.YCol < 3) 				{ ESTOP0; return 0;	}// < 3行 3列 则  返回无数据 // 行, 列 不符合要求
//	if(GraphMap.XRowDis < 1000 || GraphMap.YColDis < 1000)	{ ESTOP0; return 0;	} // 距离 <10mm 则 返回无数据
//
//	i = (GraphMap.XRow * GraphMap.YCol)/HIGHMAPPCFORMSIZE + 1;  if(i > HIGHMAPBLOCKSIZE_PC+1 ) ESTOP0;
//	//--------- 化为 脉冲数 ,  计算行列 准备 (高 度巡航) -----------------------
//	GraphMap.XBoardPPs 	= FtoINT((F32)(GraphMap.XBoard)/Precision);	// mm-->pps 化为 pps        // units: pps , x边框距离
//	GraphMap.YBoardPPs 	= FtoINT((F32)(GraphMap.YBoard)/Precision);	// mm-->pps 化为 pps        // units: pps, y边框距离
//	if(GraphMap.XBoardPPs  < 0.0)	GraphMap.XBoardPPs 	= 0.0;                                  // X 原始行间距 units: pps
//	if(GraphMap.YBoardPPs  < 0.0)	GraphMap.YBoardPPs 	= 0.0;                                  // Y 原始列间距 units: pps
//	GraphMap.XRowDisPPs = ((F32)(GraphMap.XRowDis)*0.01/Precision); //0.01mm-->pps 间距
//	GraphMap.YColDisPPs = ((F32)(GraphMap.YColDis)*0.01/Precision); //0.01mm-->pps 间距
//	return i;
//
//}

//eMBReadRecoder   HIGHMAPFORMBYTESIZE  HIGHMAPFORMWORDSIZE
extern int WriteHighMapEnd(); // 高度巡航 写 参数  结束
extern int HighMapRead(int RecoderNo); // 高度巡航 数据 读取
extern int HighMapWrite(int RecoderNo); // 高度巡航 数据 写入


extern void ExternalDataRead_Write(int index,unsigned int *pS,int bRead);
//int MapExpand_old() // 采用 dsp EEPROM
//{
//
//	//int RowDis,ColDis;
//	int i,k,j,nRet;
//	int strx[10];
//	int *pS = strx;	//GraphMap.SourceHigh;
//	int *pTarget = GraphMap.SourceHigh;
//	U16 crcval,Crc;
//
//
//	//------ 读数据 -----------------------------
//	// 2~ 66
//	k = 2;   // 2~66
//	j = 0;
//	for(i=0;i<64;i++,k++) // 64*8 = 512 个单元
//	{
//		ExternalDataRead_Write(k,(U16 *)pS,1); // 读数到 pS 中 , 高度巡航
//		pTarget[j++] = (((pS[0] << 8)& 0xFF00) | (pS[1] & 0x0FF));
//		pTarget[j++] = (((pS[2] << 8)& 0xFF00) | (pS[3] & 0x0FF));
//		pTarget[j++] = (((pS[4] << 8)& 0xFF00) | (pS[5] & 0x0FF));
//		pTarget[j++] = (((pS[6] << 8)& 0xFF00) | (pS[7] & 0x0FF));
//	}
//	//--- CRC  提取 -----------
//	crcval = pTarget[255]&0x0FF;	//Hi to Lo pS[511];
//	crcval <<= 8;	// 移 8位
//	crcval |= ((pTarget[255] >>8)& 0x0FF);	// Lo to Hi	//pS[510];
//	//------- 计算 crc 值 ------------
//	Crc = 0;
//	for(i=0;i<255;i++)  // 510
//	{
//		Crc = crc_byte(Crc,(U16)((pTarget[i] >>8) & 0x0FF));   // Hi
//		Crc = crc_byte(Crc,(U16)((pTarget[i] ) & 0x0FF));   //Lo
//	}
//	//-------------------
//	if(Crc != crcval)	return 0;   // 不 允许 巡航
//
//	//--------提取数据-------------------
//	GraphMap.XBoard 	= ((pTarget[250] >>8) & 0x0FF);	// pS[500];
//	GraphMap.YBoard 	= ((pTarget[250] >>0) & 0x0FF);	// pS[501];
//	GraphMap.XRow		= ((pTarget[251] >>8) & 0x0FF);	// pS[502];
//	GraphMap.YCol		= ((pTarget[251] >>0) & 0x0FF);	// pS[503];
//	GraphMap.XRowDis	= ((pTarget[252] >>0) & 0x0FF);	// pS[505];	// 252 lo to hi
//	GraphMap.XRowDis 	<<= 8;
//	GraphMap.XRowDis 	|= 	((pTarget[252] >>8) & 0x0FF);	// pS[504]; //252 hi to lo
//	GraphMap.YColDis	= 	((pTarget[253] >>0) & 0x0FF);	// pS[507];
//	GraphMap.YColDis 	<<= 8;
//	GraphMap.YColDis 	|= 	((pTarget[253] >>8) & 0x0FF);	// pS[506];
//	//----------送入 新 缓存 中 -----------------------
//	{
//		U16 *StartAddr =(U16 *)&GraphMap.SourceHigh[0];
//		U16 OffsetAddr = HIGHMAPFORMWORDSIZE * HIGHMAPBOARDFORMNO; // 63 帧为 框架 帧
//
//		StartAddr += OffsetAddr;
//		i = 0;
//		StartAddr[i++]	= GraphMap.XBoard 	;   // units: mm , x边框距离 25.5cm
//		StartAddr[i++]	= GraphMap.YBoard 	;   // units: mm, y边框距离
//		StartAddr[i++]	= GraphMap.XRow		;   // X 原始行点数
//		StartAddr[i++]	= GraphMap.YCol		;   // Y 原始列点数
//		StartAddr[i++]	= GraphMap.XRowDis 	;   // X 原始行间距 units: 0.01mm
//		StartAddr[i++]	= GraphMap.YColDis 	;   // Y 原始列间距 units: 0.01mm
//	}
//	//----------- 取  框架 ----------
//	nRet = FetchGraphMapBoard(); // 取  框架 ， 返回  0 表示 失败， 1 表示 成功
//	if(nRet == 0)	return 0;
//	return 500;	// 0 表示 失败， 1 表示 成功
//}

//int  MapExpand( int bRead,int recoderCnt) //化为脉冲数, 地形图扩展
//{
//	int i,nRet;
//	int len,cnt;
//
//	//------ 读数据 -----------------------------
//	if(!IS485COMMOD )	return 0;	//MapExpand_old(); // 非 485  则 采用  500 EEPROM.  返回 0 失败
//	if(GPRS_version[0] == 0xFF || GPRS_version[0] == 0) return 0; // 无 GPRS板
//	// 2~ 66
//	len = 0; //k = 2;   // 2~66
//	for(i=0;i<HIGHMAPBLOCKSIZE;i++) // 0~61 数据 帧，62帧为 框架帧
//	{
//		if(bRead)
//			cnt = HighMapRead(i); // 读数据
//		else
//		{	cnt = HighMapWrite(i); if(cnt == -1) ESTOP0; }// 写 数据
//		if(cnt == -1 ){  return 0 ; } // 读 不了 数据 则  不 允许 巡航
//		if(!bRead) { if(i >= recoderCnt-1) break;}
//		len += cnt;
//	}
//
//	if(!bRead) { // 写 结束
//		if(i < HIGHMAPBOARDFORMNO ){
//			cnt = HighMapWrite(HIGHMAPBOARDFORMNO); // 写 框架 数据
//			if(cnt == -1 ) return 0 ;  // 读 不了 数据 则  不 允许 巡航
//		}
//		cnt = WriteHighMapEnd();
//		if(cnt == -1 ) return 0 ;  // 读 不了 数据 则  不 允许 巡航
//	}
//	//----------- 取  框架 ----------
//	nRet = FetchGraphMapBoard(); // 取  框架 ， 返回  0 表示 失败， 1 表示 成功
//	if(nRet == 0)	return 0;
//	return len;	// 0 表示 失败， 1 表示 成功
//}

//int  MapExpand_Read() //化为脉冲数, 地形图扩展
//{
//	if(GPRS_version[0] == 0xFF || GPRS_version[0] == 0) { // 无 GPRS 板
//		bHighMape =	MapExpand_old(); // 不成功 则 采用 500 eeprom
//		//return 0;	// 无 GPRS板
//	}else{
//		bHighMape =	MapExpand(1,200);	// 读  高度巡航数据 , 200 为任意， 无作用，只有写 时才有用
//		if(!bHighMape) bHighMape =	MapExpand_old(); // 不成功 则 采用 500 eeprom
//	}
//	return bHighMape;
//
//}


//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
//----------------end ----------------------------------
