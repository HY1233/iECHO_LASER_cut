//-----------------------------------------------------------------
//2012年2月9 WuYJ建
//功能: 用户定义的运动函数
//-----------------------------------------------------------------

#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "EnCodeHPGL.h"
#include "motion_darc.h" 

#include "wyj_queue.h"
#include "Fpga_data.h"
#include "Motion_function.h"
#include "include\extern_virtual_main.h"
#include "Motion_cmd_fpga.h"
#include "ShowMessage.h"
#include <math.h>
#include <C28x_FPU_FastRTS.h>

#include "XintForspi.h"
#include "CutIOdef.h"
#include "motion_darc.h"
#include "kory_COMMAND.h"
#include "include\panel.h"

//-------------------------------
#include "Display_cut.h"
#include  <os.h>
#include "uCosPrio.h"
#include <string.h>

//----------------------------
#define DOWNCUTOVER 1
#define UPCUTOVER 	0
#define MUTITYPE	0
#define SINGLETYPE	1
#define KIMAXVEL	15000	// 当动态刀智能开启时需设为	6000	// 刀智能的最大速度

#define MAXSACCNO	20		// 20 段 加减速
					// 动态时 KIMAXVEL = 6000 否则脉冲数有可能不对。
//-------------曲线计算速度-----------
//#pragma CODE_SECTION(GetMaxAccandSpeed,"RamFuncs");
#pragma CODE_SECTION(GetMinDzA,"RamFuncs"); 
//#pragma CODE_SECTION(LineToArcConvert,"RamFuncs");
//#pragma CODE_SECTION(GetDistance,"RamFuncs");
//#pragma CODE_SECTION(GetJiaJiao_A,"RamFuncs");
//#pragma CODE_SECTION(CombinShortLine_Quick,"RamFuncs");
//#pragma CODE_SECTION(GetLine2LineVel,"RamFuncs");
//#pragma CODE_SECTION(GetRemlenArcs_A,"RamFuncs");
#pragma CODE_SECTION(GetComplex,"RamFuncs");
//#pragma CODE_SECTION(PathToArcCut,"RamFuncs");
//#pragma CODE_SECTION(CalculateCurveDir,"RamFuncs");
//#pragma CODE_SECTION(XiangXingAdjust_vt,"RamFuncs");
#pragma CODE_SECTION(GetEqu_r,"RamFuncs");
//#pragma CODE_SECTION(GetRollAcc_vel,"RamFuncs");
#pragma CODE_SECTION(GetMindtangle,"RamFuncs"); // 取 最 小 差 角 , 弧 度
//#pragma CODE_SECTION(GetPianJao,"RamFuncs");

#pragma CODE_SECTION(FtoINT,"RamFuncs");
//#pragma CODE_SECTION(AdjustCurveAngle,"RamFuncs");
//#pragma CODE_SECTION(InsertMutiMotionArc,"RamFuncs");


//#pragma CODE_SECTION(PointAddCenterOffset,"RamFuncs");
//#pragma CODE_SECTION(PointCenterOffset_B,"RamFuncs");
//#pragma CODE_SECTION(GetYCenterOffsetPPs,"RamFuncs");
//#pragma CODE_SECTION(GetpM_r,"RamFuncs");
//#pragma CODE_SECTION(MutexPauseCheck,"RamFuncs");
//#pragma CODE_SECTION(GetAngleVel,"RamFuncs");  // 提高运算速度
#pragma CODE_SECTION(GetArc,"RamFuncs");
//-----------------------------------------


//---------- 本地 变量 ----------------------
#pragma DATA_SECTION(MMotionCode,"MotionCodeBlock"); 
#pragma DATA_SECTION(HMotionCode,"MotionCodeBlock"); 
#pragma DATA_SECTION(CurveSacc,"ExpandConstRam"); // CurveSacc 块
#pragma DATA_SECTION(CurveSegTable,"ExpandConstRam");	// 曲线分 段 数据 块

typedef struct _CurveSegBlock{
	int bUsed; // 双路 加 减 ， 1---单 ， 2---双
	int bDel;
	int startIndex;
	int endIndex;
	//F32 acc1;   // 加速度
	//F32 acc2;	// 计算 前 保存  gradeSpeed 速度
	F32 v0;
	F32 vmax;  //vmax: 0--INCVELOCITY, 1--DECVELOCITY, 2--YUNVELOCITY, >500 为 速度， <0 负数 参考 匀 速 速度
	F32 vend;
	F32	Smax;
	TiDuVar_vel TiDux;
}CurveSeg,*pCurveSeg;
#define MAXCURVENO	500
CurveSeg CurveSegTable[MAXCURVENO];
F32 STARTVEL = MINVEL;	// 起跳速度

kMotionCode  MMotionCode[MAXMOTIONCODE0];//={{0,NODATA,0,0,0,  0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,  0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0},};	// 运动码
kMotionCode  HMotionCode[MAXMOTIONCODE0];//={{0,NODATA,0,0,0,  0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,  0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0},}; 	// hpgl 解码
kMotionCodeQueue MotionCode={&MMotionCode[3],0,0,0,0,0,0,0,1.0,650000.0,0L}; // expand = 1.0; pauseacc = 450k,func=0;
kMotionCodeQueue hMotionCode={&HMotionCode[3],0,0,0,0,0,0,0,1.0,650000.0,0L}; // expand = 1.0; pauseacc = 450k,func=0;
kPausePoint  PausePoint;	//上次断点
Saccprofile	 CurveSacc[MAXSACCNO];
//I32			 TuWen1Dir = 0L;	// 图文 刀 1 方向
//I32			 TuWen2Dir = 0L;	// 图文 刀 2 方向
I32			 TargetDir = 0L;	// 需转到的方向 pps, 图文 刀用
F32			 TuWenNextxe = 0L;	// 旋转 到的点
F32			 TuWenNextye = 0L;
F32			 TuWenAngle = 0.0;	// 图文刀旋转 圆心角 , 用于调试
int 		 Fun_Pause = 0;		// PT3 定时到时 控制 旋转时使用
int 		bCompatible = 0;	// 以 MUTI 方式 运动
//-------------------------------
extern int bCharscan;
extern F32		KDZ;
extern int 	bEnSyn; // 速度 同步 禁?
extern int bEnSV485Com;
extern int GLKShiNengKeyStatus;
//extern 	F32 QueueTime;
extern int PT3Timer;
extern int ctrbit[];
//extern int bPN_WMove;
extern int SetLaserPower_byTiDu(int bStart); // 设置激光出光轴功率与频率  参数
extern void SetTiDu_Vt(F32 StartDis_mm,F32 EndDis_mm,int startPercent,int endPercent,F32 vmaxpps,TiDuVar_vel *pTiDu);
extern U16 SetSem_Flg(U32 flagbit);

//---- 梯度 定义 -----------
extern TiDuVar_vel TiDu_Vt  ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;

extern BOOL Curve_pQ_m_Append(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int linecnt);
extern BOOL Curve_pQ_m_AppendA(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int linecnt);
extern void SetLaserScanPwr(U16 laserPwr); // 设置 激光扫描 功率， laserPwr 100分比。 不写 FPGA
//extern int WaitFpgaQueue64(int bWait);  // 等待 FPGA 队列 长度 达 64bytes 才 执行
extern int MutiLaserOnOff(int bOn,I16 x_10us); 	//  运动时开关使能， 只 开关 PWM 的有无

//----------------------------------------------
extern int SetXY2_Position(long Xpos,long Ypos,long Zpos);	// 使用定位前，请先关闭 飞行切割模式，否则X轴位置不正常
extern int IsPNWithCuttingFinish();
extern I32 ConvertFilecoorToAbsx(I32 xepps);	// 将 文件座标 转换 为 absx 座标
extern void StoporOnFZ1motor_BianZhouBianChai(int );	// 边走边裁 之 关闭 收料 电机，bPN_WMove = 0;	// 清除 边走边裁 的 PN 指令
extern bool Move_Axis6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bLine);
extern void ReCalculateTiDu(F32 vmax,const TiDuVar_vel *pTiDu,TiDuVar_vel *OTidu);
extern void ReCalculateTiDu_A(F32 vmax,F32 v0,F32 vend,F32 acc1,F32 acc2,TiDuVar_vel *OTidu);


//extern I32 ConvertFilecoorToMachinePoint(I32 xepps);	// 将 文件中的座标 转换 为裁床 对应 的 实际 位置座标
extern	void StopandCombinAbsxandCoorW();	// 关闭边走裁，合并 X 与 W 的座标
extern 	void StartBianZhouBianChai();		// 开始 边走边裁
//extern 	long GetManbiteWithMoveXe_dtx(I32 xe);
extern 	long GetManbiteWithMove_remdistance();
extern void IniTransferWithCut_ini(I32 distance_pps);  // 边走边裁初始化  distance TransferCoor_W
extern F32 GetSaccVt_Mix(F32 sacc,U32 Sadd,F32 v0,bool bDec,int bSacc);
//extern F32 CorrectSaccProfile_ByS(Saccprofile *pSacc,F32 Sx); // v0,vt,Vmid1,Vmid2 不 变 ， 变 acc, S_all,S_arcs,Sacc_T
extern F32 GetMixAcc_BySx(const Saccprofile *pSacc,F32 Sx);
//extern int SetYalaopangPressure(int bDirect,int bUp); // 设置 压料盘压力
//extern int WriteFpgaSyn_Aki(int Aki_flag );
extern int WriteFpgaSyn_CoffsetAngle(int dv,int Aki_flag ); // 写 刀偏转 同步信号 bit1
extern int GetZoffsetAngle(int zvalue);	// 取 方向偏转值


extern int IsPunch_A(int BladeNum);
extern F32 GetTaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); // 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
extern BOOL LineMoveTo6_TiDu(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,const TiDuVar_vel *pTiDu ,bool bSacc,bool bEnPause); //NOMUTI,bFiledu
extern void SetBit(U16 *ucByte,U16 bitno, BOOL bitValue);
extern void SetBits(U16 *ucByte,U16 bitno,int Value,int bitcnt);
extern int GetBitValue(U16 *ucByte,U16 bitno);
extern F32 GetSacc_t_MutibyV(Saccprofile *pSacc,f32 Vx); //laser Used:v0,vt,Sacc_T,acc,w. 返回 Sacc 过程中的 S 点 时刻

extern CPU_INT08U CreatePathMove(void *pData,INT8U);
extern void IniPT3Timer(int val);  // 跏蓟?PT3Timer 的值
extern bool IoBladeUpDown_A(int CtrIndex,bool bDown);  // 插入式调用. (并行) 5 路 IO 控制 , 有 GLK 笔的判?, 该函数后 GLK,SC,SCT 归为一类
extern int GetHeadCtrValue(int socketno,int subindex);
extern U16 GetZMotorOneTimesPls(void); // 取 Z 轴一圈的 pls
// 根据 sacc 的 Sarcs,Vt, sx 计算 将要加速到的 速度范围。
//extern F32 GetSaccVelByS(F32 Sarcs,F32 Vt,F32 sx,F32 *maxV); // 适用 SACC 加速模式, 减速时需 转换 vt,v0,remS 为加速模式. 返回 最小速度值
extern F32 GetSaccVxbySx_Mix(Saccprofile *pSacc,F32 Sx); //Used:v0,acc,w,vt,Sacc_T.

extern F32 GetGlobalSaccDistanceByT(F32 acc,F32 *pTx,F32 v0,F32 vend);	// vend 只减速时用, acc 必须为正.   Tx 为 Sacc 全程时间
extern bool Darc_sr_path_arc6_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,int bSacc,F32 molen,int bMuti); // 需定 arc, sacc  可以不定
extern void GetSaccProfile_A(Saccprofile *pSacc,F32 v0,F32 Vt,F32 Smax,F32 PauseAcc,int bSacc); // 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 由 v0,Vt,Smax 定 SaccProfile
extern BOOL LineMove_Line6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bThereYun);
//extern bool Darc_sr_path_line6_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,int bSacc,F32 molen,int bMuti); // 带 暂停 运动  struct arcsaccp *pPausePosition
//extern F32 GetpMSmax_compatible(kMotionCode *pM,int bNoZ,ArcPos *pArc); // 计算 pM 的长度值


//---------------------------------------------
extern void DebugTrap(int errCode,int bwr); // 正式发行后 ,. 不需要 , 可置为空函数
//extern void	WakeUpMainApp(); // 若 main 挂起 则唤醒
extern int HpglFuncExecute(kMotionCode *pM);	//(int BladeID,F32 *pStep);	// 只对当前刀座,   自动换刀片 , , 则转手动
extern 	CPU_INT08U CreateHpglEncode(void *pData);
//extern int MoveToLastBreakPoint(); // 运动到 上次断点处
extern int SetModbusXYZHOrg(); // 设 置 Modbus 复位  原点 , 无 bEnSV485Com 时不会设置
extern void FlagRepDisp(int bF); 
//extern int ChkModbusAddr(int bSetOrg); // 与预设地址 一致性检测 , 由于使用了 原点值, 所以必须复位后在 原点处使用 , 否则出错
extern int SetModbusXYOrg();
extern void ErrorTrap(int errCode,int bwr); // 出错陷阱
void SPLineTo(pHpglLine pline,int bTop,int nochk_Rangeover);
extern int CuttingAdjustHigh(void);	// 切割过程中的 自动 对刀
extern int TransMaterial(I32 AbsX,I32 distance,F32 Maxvel,F32 tms,int nCmd);


//extern F32 GetDistance_Sacc(const struct SaccProfile *pSacc,f32 t);
//extern F32 Get6AxisLineSmax(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand); // 求 muti 距离 长
extern F32 Get6AxisLineSmax(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand); // 求 muti 距离 长
extern F32 Get6AxisArcSmax(ArcPos *parc,I32 Dz,I32 Du,I32 Dv,I32 Dw,int bMuti); // 求模长
extern F32 GetpMotionSmax_Muti(const kMotionCode *pM,F32 Expand);	// 修改 pM ,  计算 pM 的 距离
//extern F32 GetpMotionMolen_Muti(const kMotionCode *pM,F32 Expand,int bNoZ,int bMuti);  // 修改 pM->Dz, 然后还原 ,  计算 pM 的模长
extern F32 GetSaccAccByS(F32 s,F32 v0,F32 t);	// 由 s,t 计算 acc s ,t 为全程 距离与时间
extern F64 GetSaccAccByV(F64 T,F32 v0,F32 vt);	// 由 t,vt 计算 acc
extern F64 GetSACC_T(F64 acc,F32 v0,F32 vt);	// 由
extern F32 GetSaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); // 由 v0,Vt,Smax 定 SaccProfile
//extern F32 GetSaccProfile_Mix(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); // 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
extern F32 GetSaccProfile_Mix_Vmid(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc,F32 vmid1); // 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
extern int GetSacc_t_MutibyS(const Saccprofile *pSacc,F64 t0,f32 st,F64 *p_tx); // Sacc: star_T,Sacc_T,v0,acc,w,n
extern F32 GetVelocity_Sacc(Saccprofile *pSacc,F64 t,bool bDec);

//--------------------------------
//int FZ1motorOnOff(int bOn); //io16 + 通信, FZ1 收料信号. 开 /关 辅助送料电机
//F32 preCalVmax_Mint(F32 Smax);  // 从0速计算。  预估 DriverMinT*2 限止的速度 。
F32 GetSaccTaccVt_byS_Acc_v0vt(F32 v0,F32 vt,F32 workacc,F32 Sx,F32 *oacc); // laser 若 vt < v0 则出错 。 根据 Smax 限止 计算 vt,acc
//void ReCalculateVel_Pause(kMotionCode *pM,int cnt,F32 workacc); // 根据 bbi , 将 曲线 分 成 若干 段 加 减 速 段， 保存 在 CurveSegTable 中。
//F32 GetS20msVel(F32 Smax); // laser  由 10ms 定
//int V0VmaxVendSingleChk(F32 Smax,F32 v0,F32 Vt,F32 vend,F32 *oMaxvel); // 1-- 单加 减, 2--双 加减
//F32 GetS25msVel(F32 Smax); // 计算 pSeg->vmax,bUsed,acc1,acc2  4 个 值
F32 GetMaxaccByVtV0_Limit(F32 Vt,F32 V0); //laser  15M
//void VelAddChk(kMotionCode *pM,int cnt); // 检测
//F32 GetpM_arcs(kMotionCode *pM,int bMuti,int bBrust_r); //求 等 效 弧 长
//F32 GetMachineAnglevel_k(void) ;  // 最 机型 允许 的 角 度 速度 系数
void ClrpMbVelCtr(kMotionCode *pM,int len); // 清除 速度 标志
F32 GetYunTaccMaxvel(F32 v0,F32 Acc,F32 sx,int bDec,F32 vt,F32 *oacc); // 取 Tacc 的 最大速度
//int CalculateMutiPointVmax(F32 Sadd,F32 Sdec,F32 v0,F32 vend,F32 vmax,F32 sall,F32 workacc,F32 *Ovmax,F32 *prealAcc1,F32 *prealAcc2,F32 *kx,int bXYmove,int b14kx);
//int GetCurveTz(kMotionCode *pM,int cnt,CurveTz *pTz,F32 v0); // 祷刈钚∷俣� 序号, nMaxvelIndex 为 最大速度序号
F32 GetMachineModelCurveAcc(int brollacc);	//pps 取 机 型 曲 线 ?大 加 速 度
//F32 GetMachineModelCurveVel(void);	//pps 取 机 型 曲 线 最 大 速 度
kMotionCode *  HeadInsertSpChgSocket(kMotionCodeQueue *pMQ, int Spx);  // 在头 插入 换刀 指令
void assertEmpty(kMotionCodeQueue *pMQ); // 空队列检测
//void ClearLastCutFile();// 删除 解码 线程. 设 切
void DelHpglEncode();// 删除 解码 线程.
void ChkMotionandStart(); // 检测 运动 线程, 若已关闭则启动
//kMotionCode * HeadInsertPenDown(kMotionCodeQueue *pMQ,int Spx);
//kMotionCode * HeadInsertLineRotate(kMotionCodeQueue *pMQ,int Spx,I32 absx,I32 absy, F32 anglet,F32 Expand); // 不需速度, 运动时才计算. 以 Absx,y 为 基 点
//int GetTuWenBladeOffset(int Spx,F32 *X,F32 *Y,F32 anglet); // anglet 弧度。 取 刀的偏 量, 非图文刀则 *X = 0,*Y = 0; 返回 0, 否则返回 1
//int GetTuWenIndex(int Spx);	// 取 spx 图文刀 序号, 非图文刀则返回 -1
//int GetTuWenBladeOffset_Rev(int Spx,F32 *X,F32 *Y,F32 anglet);
void IniMotionByline(kMotionCode *pM,F32 acc,int Spx, float Expand);
int DispatchSacc_Muti(kMotionCode *pp,int cnt,int bRecal); //,int bNoz,int Expand 加减 由 pSacc->v0,vt定. 返回 处理点的位置. 出错为糊. 会修改 Sacc 尾点的 vmax 值
void PathSaccFlagSet_Add(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart); // 首: Sstart: 加速起点
//void PathTaccFlagSet_Add_Dec(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart,int bAccStart,int bAccEnd,int bDec); // 可能是 Tacc 加速度. 匀速 无 起点
void PathFlagSet_Yund(kMotionCode *pM,F32 v0,int cnt,F32 acc); //bMutiVel 中间结束.  可能是 Tacc 加速度. 匀速 无 起点
void PathSaccFlagSet_Dec(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart); // : Sstart: 加速起点
//int CalMotionCodeSpeed(kMotionCode *pp,int cnt,F32 workacc,F32 realS,int bRecal,int bLine,F32 Expand,int *bChg); // 计算 MotionCode 点速度
int CalculateMaxAccandVelByMint(F32 s,F32 vmax,F32 V0,F32 *pacc,F32 *pvel); //pacc,pvel 不需初始化. vmax 为限速. t>MINT 只对 xy 计算 accxy, 不高度与旋转. 因为 高度与旋转 大得多
kMotionCode * InsertMkDelay(kMotionCodeQueue *pMQ,unsigned long Delayus);


//------- 本地类型 ----------------------
// --- 双圆弧纸信息结构体 ------
typedef struct _ArcPathToCode{
	int bDir;
	int SpNum;
	int PtIndex;	// 点 序号, 用于计算 z 的 K 值, 首点 的 K 值可以为任意值.
	int bTailPt;	// 尾志
	psHpglLine  lastpline;
	psHpglLine  thispline; // 速度+ 指向sHpglLine指针的指针.
	F32	lastArcComAngle; // 上次弧 段 刀方向偏移角
	F32 lastlineAnglet;		// 上条线的终止角
	F32 lastBangle0; //
	F32 Bangle0; // 刀初始角 units: 弧度
	F32 lastKz;		// 上次 z 的比例
	F32 Banglet;	// 本次刀角度(本线段的最终角)
	F32 CheiFengLen; //-->pps
	F32 CheiFengLen_3;	// Precut+1mm ; pps, 加快计算速度用
	F32 CheiFengLen_2;	// 拆分长度, 线段分为 2 段用 , 只少 2mm
	F32 acc;
	F32 SumArcs;	// 曲线
	//-- 受力平衡分析法用 -------
	//F32 GradeK;				// 平 衡 等 级
	F32 pps_1mm;		// 1mm pps
	F32 pps_12mm;

}ArcPathToCode,*pArcPathToCode;

//------------------------------
//extern int MotionCodeNo;
//extern F32 PauseVT;
extern int FunCode;
extern int bErrorSaved;	//出错 标志已保存标志;
extern I32  Head1dtz,Head2dtz,Head3dtz;
extern I32  Head1dth,Head2dth,Head3dth;
//extern int bFindThickness ; // 需要 找材料 厚度 , 需要切割前设置
extern HPGLPARA    HpglPara[HPGLBLADECNT][14];	// Hpgl可设置20 个参数 	, 5为刀座号, 20 为参数号
extern HPGLPARA_B  HpglPara_B[4][HPGLPARACNT_B+1];	// Hpgl可设置20 个参数 	, 5为刀? 20 为参数号
extern I32 lastFileDu,SumComDu,SumAbsuByFunDu,currFileAbsu,currFileAbsu_bak;

//---------------------------
F32 GetArcAngle(F32 x0,F32 y0,F32 xe,F32 ye,F32 r); // 求圆心角
BOOL PathMove_path3_A(); // 以 Motion Code 为处理 点. 大?>3 为曲线

//void CalRollVelandAcc(F32 dx,F32 dy,F32 dz,F32 *pvel,F32 *pacc);

//----------------------------------
extern void ClrAlarmFlash(void);	// 清报警 ?
extern void SetGreenFlash(int LightTime,int DarkTime);	// 设置 报警 灯闪
extern void FlagDisp(int,F32);	// 标志 显示, 调试用
extern int GetRovelParaNo(int BladeNo);	// 根据刀具号 取 旋转 速度 功能号
extern bool SetClrOut(int Clrno,int bOn);	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)
extern void ErrorChkSave(int nRet); // 保存出错码
//extern bool ArcMove_Arc6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bthereYun);
extern int GetHeadGroupValue(int socketno,int subindex);  //HeadGroupValue 取 OUT12,OUT20 的值, 选择IO的值
extern F32 GetCurrentOffsetXpps();	// 刀具偏移量,  双横梁用, 互 斥 用 ,units:pps
extern F32 GetMaxOffsetXpps();	// 取最大 刀具偏移量,  双横梁用, 互 斥 用 ,units:pps
extern U32 CombinData(U16 *pPara,int cnt);
extern int IsSpxIOCtr(int SpNum);
extern BOOL LineMoveTo3(BOOL bUVW,F32 Dx,F32 Dy,F32 Dz,bool bSacc,bool bEnPause,TiDuVar_vel *pTiDu);

//--------------------------------
void SetS_XBit(int bitno,int bitValue);

//int FileCutting(void);
int StartHpglEncode();  // 唤醒 HpglEncode_TSK, 挂起 主线程

//-------------------------------------------
//F32 GetMotionSall(kMotionCode *pM,int cnt); // 计算  长度
F32 GetArcComAngle_A(F32 L,F32 r,F32 k);// 差 角, 刀 心 受 力  衡 分 析 法	//L 为刀宽(units:pps), r 为 半径 pps , 祷?角度  units:弧度 ( 正 值 )
F32 SINGetChangeAngle_B(F32 Lpps,F32 arcs,F32 Dz,F32 k);
F32 GetLineStartAngle(F32 anglet,psHpglLine thispline); // 计 算 anglet 相对 thispline 的 关 系  值
F32 CalculatePMDirection(kMotionCode *pM,F32 baseAngle); 	//  1. baseAngle 为基准方向 , 2. 计算 pM 的 方向(bbi 弧度), 夹角 Dz( 弧度) ,替.
BOOL CalculateArc(Cutter2DPos *p0,Cutter2DPos *p1,F32 angle,ArcPos *pArc); // 计算圆弧
//F32 GetLineBanglet(F32 Bangle0 ,F32 LastAngle,F32 bbi);  // 线段 计算 最终角角公式
//int SetDualBeamZone();
//int IsMutexing(int AreaNo);	// 检测 互斥条件 是否成功 , 对向横梁可能 退出互斥区域
//int SetLocalArea(int AreaNo);  // 设置本机所在区域  , 返回值是出错码, SUCCEED 为成功
//int SetLocalArea_A(int AreaNo);  // 设置本机所在区域  , 实时
//void SynLocalArea();	// 同步当前 Absx 所在 区域
//int MutexLevelFlow_main(int bLevel,int _Xms);	//5ms 检测同步, 检测时间 间隔 1ms, bLevel = 0 或 1, 否则出错, 电平跟随 检测
//int  GetMutexAreaPx(F32 *pmaxPPs);
//F32 GetAreaMaxpps(int AreaNo);  // 取区域对应的最大 pps 值
//void ShowMutexMessage();
//void MutexVarClear();
int GetBladebDir(int socketno,int subindex); // 取刀具是否需转向
//void FetchPenUpDownOffset(int SpNum,F32 anglet,I32 *psx,I32 *psy); // anglet:pps , psx,psy: pps
//void GetAreaValue(F32 *pX0pps,F32 *pX1pps,F32 *pX2pps,F32 *maxXpps);
//void GetAreaValue_buf(F32 *pX0pps,F32 *pX1pps,F32 *pX2pps);
//F32 GetParPos(); // 取停靠点位置

//------------------------------
//int targetMutexArea = 0;
F32 VzClass =5.0;   // 转角 降 旋转 速度用
//int bEnPauseS = 0;
	
//typedef  struct _DualBeamVarBlock{
//	int ABeamArea;			// 净恢�
//	//int ABeamArea_B;		// 本机暂停用 所在位置 , 与 本� _15cmpls
//	int BBeamArea;			// 对向机位置  产生 暂停避让 标志 用
//	int lastABeamArea;		// 机上次位置
//	int lastABeamArea_B;	// 本机暂停用 上次位置
//	int lastBBeamArea;		// 对向机上次位置
////	int bDecvel;			// 允许 优先时 减速 (当交汇区 > 4cm 时, 该标志 设为 1)
//	I32 Zone2Val;
//	I32 Zone1Val;  //18cm
//	I32 Zone0Val;	// 27cm  pps
//	I32 Plotlen;	// pps
//	I32 Zone2Val_buf;
//	I32 Zone1Val_buf;  //18cm
//	I32 Zone0Val_buf;	// 27cm  pps
//	I32 AZonePls;		// 独立区大小 pps
//	//I32 CZonePls;		// 交汇区大小 pps
//
//}DualBeam,*pDualBeam;
//DualBeam DualBeamVarBlock;
//int MutexPauseArea = 3;	// 互斥暂停时所在区域
//int bMutexPauseLock = 1;	// 互斥暂停  锁定
//int bCuttingMutexPause = 0;	// 只切割时用,  切割 互斥暂停

//--------------------------------------
extern psHpglLine Curve_pQ_RemoveHead(PHPGLLINECURVE m_pQ); // 取对应的 hpgl限速点
//extern void Curve_pQ_RemoveA(PHPGLLINECURVE m_pQ); // 取对应的 hpgl限速点

//extern F32 GetAngleVel(F32 angle);
extern float GetBladeMaxDepth(int SPx);	// GetPenDownDepth(int  SPx)
extern void SpPenUpDelay(int spx,int bQian); // 已抬到 1 则不延迟 , ?
extern F32 GetDistanceXYZ(F32 dx,F32 dy,F32 dz); // 求 Sxy 合 位 移
//extern int GetCurveCompWidthpps(void);	//units: 0.01mm , return pps
extern void WriteDspIO(void);
extern void	SaveLianDong(void);	// 保存联动标志 , 暂停用
extern void	SelHeadProc_A(int); // 联 动
extern bool BKM_LianDong(int bOn); // 设 BKM 联动信号
extern void OffsetOrginSave(bool bRead); // 保存或读取 相对原点 使用
extern psHpglLine GetQueueBlockHeadID(PHPGLLINECURVE m_pQ);
extern psHpglLine GetQueueBlockEndID(PHPGLLINECURVE m_pQ);  // 取 数 据 尾 地 址
extern bool IoBladeUpDown(int CtrIndex,bool bDown); //io控制刀笔抬落
extern U16 GetPauseCase(void);
extern int NoRetAllPenUp();

//------------------------------------
extern int GetWAxisAlarm(void);
extern int CuttingWaitToStart(int err);
extern int GLK_MoDao_tr_Cut(F32 Dx,F32 Dy,F32 velxy,F32 accxy );
extern void ColdAirGun(int bOn); // 开 / 关 冷 气 枪 , 1---开, 0---关
extern 	int ZGotoOrginZ(int bDir);  // 无方向时不会转动
extern F32 Getufactor(void);
extern F32 GetZRotate(void);
extern F32 GetCurrentZfactor(void);
extern 	void SetHeadAlarm(int socket,int subindex);
extern int GetPenSPNum(int SocketNo,int subindex) ;	//取对应的sp号
extern int GetSocketBladeIndex(int socketno,int subindex);  // 由刀座取刀具序 ,
extern void CircleCtrWordDeal(void);
extern void GetCurrentOrgOffset(F32 *px,F32 *py);  // 取当前原点偏移量 units: 0.01mm
extern void pausePClear(struct arcsacc * pArcSaccPara);
//extern bool Darc_tr_path_line6(const GlobalAllCoor * pCoor,const ArcPos* pa,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc);
//extern bool Darc_sr_path_arc6(int bPart,struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc,int bSacc);
//extern bool Darc_tr_path_arc6(int bPart,ArcPos* pa,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc);
//--------------------------------------------
//extern void printftopc(int errorcode);	//	
//extern void printftopc_onlypc(int errorcode);	//	
extern bool IsCheckerTakeAway(void);
//extern F32 GetMaxDown_DecZP(F32 MaxHigh,F32 MiddleHigh);
extern 	F32 GetPreDownBladeDistance(F32 MaxHigh,F32 MiddleHigh);  //pps,pps, 取最大高度
//extern void CalXIEDAOUpDownPenpos(long upAngle,I32 xyAngle,I32 *xpos,I32 *ypos,F32 high); //0.3度, pps,pps,0.01mm
extern int ManualHeadReset(int _mmStep);
//extern int SpAllPenUp(int SPx);
extern F32 GetArcDistance(ArcPos *p,F32 Dz);
extern F32 GetArcmaxv(U32 Sarcs,I32 Dz,F32 vt);
extern F32 GetDistanceXY(F32 dx,F32 dy); // 求 Sxy 合 位 移
//extern int RedlightCameraToPen(int socketno); //红光, 摄像 --> 设为笔
extern void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub,F32 *dx,F32 *dy); //pps 
extern F32 CalculateEndDist_SaccA(F32 acc,F32 v0,f32 t,bool bDec);
//extern void GLK_OnOffVibration(int downgrade,bool bOn);
//extern bool StartGlk_ki(void); //  取 刀 智 能 零 点,  若 返 回 非 成 功 则 需 报 警
extern 	void SendCommandToPannelA(int cmd); // 向 手 操 器 发 送 命 令
extern 	void SendCommandToPannelB(int cmd,int *strx); // 向 手 操 器 发 送 命 令
extern bool pVacCheck(void); // 气 压 检 测 , 若 返 回 非 成 功 则 需 报 警
//extern int GLKShiNengCheck(void);	// 使 能 状 + 面 板 报 警  状 态 检 测

//-----------------------------------------------------
//extern int ChangeSocketBySpx(int SPx);	//// 一定切换不到红光
extern bool IsThereHead(void);
extern void ShowPrecision(void);
extern int GetMainSocketbySpx(int  SPx,int *SubIndex);
//extern 	int HpglLineto(pHpglLine pos);
extern void printf(const char * str);//向监视口显示信息,1次最多200字符
extern int CutRangeOverChk_Offset(I32 X,I32 Y,int bAll); // 以 机 头 点 为 相 对 原 点 ,
extern int IsAbleToCut(int SPx);
extern void RepeatCutFile_Ini(void);
extern 	void SendCoorToScia(); //发送座标到 SCIA
extern int GetCurrentBlade(void);
extern bool OffIOVibration(void); //关 IO 型 振动刀
extern void GetOrgAndSocketMaxOffset(F32 *X,f32 *Y);
extern void printf2B(U16 value,int format);
extern kMotionCode * InsertPunchA(psHpglLine pline,Cutter2DPos *lastp, F32 acc,int BladeNum,kMotionCode *pM);  //冲孔,平刀
extern void ShowSecondMessage(char *str);
extern I16 SpPenUp(int SPx,int bTop);				
extern int ChangeSocketBySocket(int socketno,int subindex); 
extern void SetFinish(int bFinish);
//extern void ShowCutterModel(void);

//------------------added by wuyj 2012.06.16-------
extern int FanCuiOn(bool bOn); //1---反吹off,0---开
extern void ShowDspMessage(char *pS);
extern void ShowMessageA(char *str);
extern  int Motion_HpglEncode(void);	//hpgl解码
extern int GetbDir(int SPx);	//取是向
extern void ShowMessageTip( char* message,int sort);
extern 	int CutOverChk(F32 x,F32 y,F32 offsetx);  //pps
extern int CutOverChk_Directly(F32 fileppsx,F32 fileppsy);  //pps
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void LockSelectHead(int SocketNo,int Tms);
extern int GetXunHangPPs(int BladeIndex,I32 absx,I32 absy);
//--------------------extern function------------------------------
extern I16 AllPenUp();
extern I16 SpPenDown(int SPx);
extern 	F32 GetCutDirection(F32 dx,F32 dy); //返回z轴位座
//extern F32 GetBladeVel(int SPx,bool bMutiLine); //取sp对应刀具的速度
//extern F32 GetBladeAcc(int SPx,bool bMutiLine); //取sp对应刀具的加速度
//extern I16  Darc_sr_path_line3(bool bUVW,I32 DistX, I32 DistY, F32 DistZ,F32 v0, F32 Vt,F32 Expand,bool bEnPause );
//extern bool Darc_sr_path_arc3(ArcPos* pa,F32 Dz,F32 v0,F32 Vt,bool bEnPause);
//extern bool Darc_tr_path_arc3(ArcPos* pa,F32 Dz,F32 v0,F32 Vt,bool bEnPause);
//extern bool ArcMove_arc3(ArcPos* pa,F32 Dz,F32 v0,F32 Vt,F32 Vend,bool bSacc,bool bEnPause,float acc);
extern int GetBladeNum(int SPx); 
extern int GetBladeNumBySocket(int socketno);
extern void SetBladeDirection(int socketno,int bDir);	//将刀座x的刀设置方向
extern F32 GetCutArcDirA(F32 dx,F32 dy,bool bPos,F32 r); //返回切线方向的座标值
extern void	GetCircleEndPoint(pHpglLine pline,float rx,float angle0);	//计算起刀位置,起点角度为0.0度(CIRCLEANGLE0)
extern int GetBladeIndex(int SPx);
//extern bool CircleMove_arc3(F32 r,F32 angle0,F32 Dz,F32 Vt,bool bPos,bool bSacc,float acc);
extern void Curve_pQ_Clear(PHPGLLINECURVE m_pQ);
extern F32 GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0);	// laser 整段s加速距离
extern F32 GetGlobalTaccDistance(F32 acc,F32 v0,F32 vt);	//整段s加速距离
extern F32  CalCulateAcc_Sacc(F32 s,F32 vt,F32 v0);
extern F32  CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0);
extern f32 GetCutDirectionA(F32 dx,F32 dy,F32 *pSxy);

//---------PATH MOVE----------------
extern psHpglLine Curve_pQ_Remove(PHPGLLINECURVE m_pQ);
extern psHpglLine Curve_pQ_Insert(PHPGLLINECURVE m_pQ, psHpglLine pp); // 在 线 尾 加 入 一 点
extern psHpglLine Get_pQ_Next(PHPGLLINECURVE m_pQ);
extern int  Curve_pQ_GetQueueLen(PHPGLLINECURVE m_pQ);	//取已插入的个数
extern psHpglLine Curve_pQ_InsertHead(PHPGLLINECURVE m_pQ, psHpglLine pp); // 在 线 首 加 入 一 点

extern BOOL Curve_pQ_IsEmpty(PHPGLLINECURVE m_pQ);
extern int Curve_pQ_PreMovePos(PHPGLLINECURVE m_pQ);	//反向移动指针
extern int Curve_pQ_MovePos(PHPGLLINECURVE m_pQ);		//移动指针
extern int  Curve_pQ_SetPos(BOOL bHead,PHPGLLINECURVE m_pQ);			//设置操作指针或尾
extern int  Curve_pQ_GetQueueLen(PHPGLLINECURVE m_pQ);	//取已插入数
extern int  Curve_pQ_GetQueueRemain(PHPGLLINECURVE m_pQ);	//取剩余资源
extern int Curve_pQ_GetEndData(psHpglLine dat,PHPGLLINECURVE m_pQ);	//取尾数据
extern psHpglLine Curve_pQ_GetEndID(PHPGLLINECURVE m_pQ);
extern psHpglLine Curve_pQ_GetNextID(PHPGLLINECURVE m_pQ);				//取当前指针,并序号加1
extern psHpglLine Curve_pQ_GetPreID(PHPGLLINECURVE m_pQ);
extern F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec);

//--------------------------------------------------
extern F32 FtoINT(F32 x);
extern void GetSocketOffset(int socket,int subindex,F32 * X, F32 *Y);
//----------------------------------------------

extern volatile struct DSPIOstatus_var DspIOBlock;
extern int  bFileCut;
//extern F32 	PauseAcc,PauseS;
//extern 	F32	HpglCurveVel[10]; //速度
//extern sHpglLineA pxline;	// 带速度
extern int MillingErrCtrWord; // 4 铣 刀 快速报警 控制字
extern int Undata[14];	//  返回 0x36 设定的值
extern int Undata1[20];	// 未用数据 返回 0x38 设定的值
extern int bFastStop;
//extern int bEnable_ki; //  刀 智 能
//extern int bEnKiReal,bEnKi_pre; // 刀智能用
extern int bThereFz1;
//extern int Mutex_Pause;
//extern int bEnMutex_Pause;
	extern 	int		BarrierType;

//----------------------------------------------
extern volatile I16 HeadGroupValue;	//当前机头
extern volatile int dspstatus;   //dsp状态
extern SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数
extern psHpglLine  pHpglCurve[10]; //指针
extern int GlobalErrorCode;
//extern UINT	Glk_ki_ZeroValue,lastGlk_Ki; // ,lastGlk_Ki 差分计算用
extern unsigned int Glk_ki;
extern U16 nvac_set;	//Shouliao_vel_H,Shouliao_vel_L,Zhuankong1_vel_set,Zhuankong2_vel_set,Zhuankong3_vel_set;
extern U16 DSPnvac_set; // dsp 设 定 值
extern int bManualPad;		// 手 操 器 标 志
//extern int bKiSensorBreak;
extern int  	AlarmStatus;	//报警记录
extern U16 Glk_states ;	// 终 端 设 备 工 作 状 态
extern U16 Glk_nvac ;		//  真 空 度 AD 初--0x00

//--------------------extern variable--2012.06.21----------------------------
//extern 	int 			FileReceivestart;
extern 	unsigned char * 			DataEnd;
extern 	unsigned char * 			DataHead;
//extern 	unsigned int 	DataReadBufLen;
//extern 	HpglLine  		PauseHpglPos;		//暂停恢复用
//extern 	FileHpglData 	HpglVarBlock;   //解码的全局变量
extern 	BOOL			bLastFileFinished;	//上次切割完成标志
extern 	int 	  		bResetOffset;
extern 	HpglLine		FirstCurveLine;	//用于保存曲呤椎? 直线运动时用
extern volatile int 	TSK_cnt;	//added by wuyj 2012.04.30
extern int				CurrentSocket_bak,CurrentPenSubIndex_bak;	//当前刀具备份
extern unsigned int 	MachineRdy;	//机器准备好标志
//extern int 				CutPrecisionCtr;//切割模式 0--快速, 1--亚快速(标准2), 2--普通(标准1), 3--精细(慢速)  ArcAngle bit0,bit1
extern int 				repeatcutable;  //可重新切割
extern int	 			bNeedCutData;	//需发文件
extern int 				bEnHeadAlaramCheck;
extern HPGLLINECURVE 	Curve_pQ_v;		//hpgl queue
extern int  			bPOTtrue,bMillingtrue;			//气振动刀状态

//extern 	int CutterModel,CutterModel_bak;	//切割机?
//extern 	int  bStartKey;
//extern 		int  AutoCutKey;
extern _HeadPara HeadParaBlock[4];
//--------------------local function------------------------------
//int ConfirmSucceed(); // Mutex 通信成功 , 确认程序
//F32 GetMachineMaxAcc_max15vel(); //vxy 取 向 心 加 速 度 限  的 最 高 速 度

//-----------------------------------------------
void XYFactorCalculate(CutterParaInfo *pPara,BCutterParaInfo *pOrgVal);
int MoveTo(float absx,float absy,float vel,float acc,int bZmove);
F32 GetAbsMinZ(F32 Z);
//void ClearLastPausPoint(void);
bool GetArc(ArcPos *parc,I32 x0,I32 y0,I32 xe,I32 ye,F64 angle); // angle 圆心角 , 有 正 负
//备份上次断点
//void Bak_LastPausPoint(void);
//恢洗味系?
//void Resum_LastPausPoint(void);

//int MainSendAZone_A(); // 返回: 0--成功, 1--未同步, 2--超时未响应

//----清上次运动产生的断点----------
//void ClearLastPausPoint(void);
//void SetMaterialDepth(F32 *pHigh,int bSet);
int Glk_FZParaSet(int bKeepPressure);	//铺助板参数设定
F32 GetDirectPointToPoint(const Cutter2DPos *p0,const Cutter2DPos *p1);
//F32 GetSpliteWidth() ; //pps 拆分 长度。 取 拆 线 宽 度 pps , 误差值 pErrorLen --> pps
F32 GetBladeStartAngle(psHpglLine thispline,F32 baseangle);  // 返 回 弧
//F32 GetBladeStartAngle_B(pHpglLine thispline);  // 返 回 弧 度

//----------------------------------
kMotionCode * InsertSingleLine(kMotionCodeQueue *pMQ,plinePos psourceline,float v0,float vt,float dz,float Expand);

F32 GetLine3AxisVel(F32 dx,F32 dy,F32 ddz,F32 Vxyset,int bDir,int bCut); //单 直 线 驱 动 器 需 限 速, 取 三 轴 运 动 合 速 度
//F32 GetJiaJiao_A(F32 L2,F32 L3,F32 angle); // ,angle<PI/2.0 弧 度 为 L1,L3 的夹角的补角 ,L2的对角, 求 L3 的对角
int SlaveReceiveAZone();	// 从机接收数据
//int MainSendAZone(); // 主机切割前发送数据

//--------------------local variable------------------------------
//HpglLine 	DebugLine; //onley oused for debug
//I32 		MAXAbsx;	//最大 x 值, 送料用
//F32 		D013;	//0.13mm 的 pps
//F32 		D200,Dl200;	//20mm 的 pps
//int  bStartAuto;
//-----------------------------------
int bMutexActive = 0;	// 互斥信号激活标志
//I32 AZone,PCCZone,CZone,AZone1,AZone2,ABZone;	// Azone 为独立区, CZone 为 区 ,units:0.01mm
//I32 AZonePls,CZonePls;	// units:pls, 中断用 用
//I32 Absxlast;	// 中断
//int bActiveStep = 0;
//unsigned int	bActiveTime=0;
int	CountAche=0;
//int bSlaveSYN = 0;	// 同步成功标志
//int bMainSYN = 0;
//----- 互斥用 ------
int MutexIn1last;
int MutexOut1_sendCount=0;
int MutexIn1_receiveCount=0;
//----- 同步用 -------
int MutexInlast,MutexInlastlast;
int MutexIn_receiveCount=0;

//--------------------------------
// Azone : 0.01mm , AZone1: 5cm(IO), AZone2:0.01mm(PC), Czone:0.01mm
//-----------------------------
typedef struct _Motion_Coor{
	int used;
	I32 tarx;
	I32 tary;
	I32 tarz;
	I32 taru;
	I32 tarv;
	I32 tarw;
	I32	currXunHangPPs_bak;
	F32 Expand;
	F32 acc;
}MotionCoor;


//-----------断点备份-------------------
I32		bak_Remainderx=0L;
I32		bak_Remaindery=0L;
I32		bak_Remainderz=0L;
		//------圆弧清0----
I32		bak_RemainderArcx0 =0L;
I32		bak_RemainderArcy0 =0L;
I32		bak_RemainderAngle0=0L;
I32		bak_RemainderArcxe =0L;
I32		bak_RemainderArcye =0L;
I32		bak_Remainderr	   =0L;
I32		bak_Remainderpos   =0L;
I32		bak_RemainderAnglet=0L;
//I32		bak_Remainderz	   =0L;
I32		bak_Remainderu	   =0L;
I32		bak_RemainderCMD   =0L;
I32 	bak_filedu=0L;
//-------------------------------------

//int bNoUpOverCut = 0;
//int lastbNoUpOverCut = 0;
Cutter2DPos lastTailPos={0.0,0.0};	//unit:pps  上次 lastpp0 刀运动到的位置,

F32 lastBladeAngle = 0.0;	// unit:pps 上次 刀方向 , 弧度
void SaveLastEndCoor(I32 x,I32 y,F32 anglet) // pps 保存上次末尾座标
{
//	lastbNoUpOverCut = bNoUpOverCut;
//	bNoUpOverCut = bNoUpFlag;		// 无 抬 刀 过 切 ?标 志
	lastTailPos.LxPos = x;	//pM->xe ;
	lastTailPos.LyPos = y;	//pM->ye ;
	lastBladeAngle = anglet;	//pM->anglet;
	if(fabs(anglet)/zRotate > 100.0) // pps-> 圈 数
		ESTOP0;
}
//void SaveLastFlagOnly(int bNoUpFlag) // 只保存标志
//{
//	lastbNoUpOverCut = bNoUpOverCut;
//	bNoUpOverCut = bNoUpFlag;		// 无 抬 刀 过 切 ?标 志
//}


void clearMotionCode(kMotionCodeQueue * pMQ) // 清 pMQ 数据
{
	pMQ->MotionCodeNo = pMQ->MotionCodeHead = 0;
	pMQ->CmdType = 0;
	pMQ->HpglFunc = 0;	// 清 0
	pMQ->bNoRangerChk = 0; // 需检测 长宽
}

//-----------------------------------
// 轮刀高度补偿 判断
//-----------------------------------
//int IsNeedDRTHighCom(int SpNum)  // 轮刀 高度 补偿判断
//{
//	int BladeIndex =  GetBladeIndex(SpNum); //
//	int bDir = GetbDir(SpNum);	// 有斜刀 一定有方向 的判断
//	int BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//
//	//------------------ 方向 判断 ---------------------------
//	if(!bDir)					return 0;
//	//------------------刀具号 判断---------------------------
//	if(BladeNum != DRTBLADE)  	return 0;	// 非轮刀则返回  0
//	//------------------补偿值判断  ---------------------------
//	if(!m_Para.ExpandPara[205])	return 0;	// 无高度补偿值 则返回 0
//	return 1;
//}

//-------------------------------------------
//(调试用)
BOOL DebugCoordinate(I32 X,I32 Y,F32 *dx,F32 *dy)
{
	
	I32 x,y;
	x = X + OffsetX;
	y = Y + OffsetY;
	X = Absx;
	Y = Absy;
	*dx = *dy = 0l;
	if(X != x || Y != y)
	{
		ShowMessageA("Err Coordinate");
		*dx = x - X;
		*dy = y - Y;
		return TRUE;
	}
	
	return FALSE;
}
// 座 标 检  (调试用)

//BOOL DebugCoordinate3(I32 X,I32 Y,I32 Z) // x,y 为 文件座标 pps
//{
//
//	I32 x,y;
//	//int n;
//	//I32 z1;
//	//I32 z2,rz;
//	//I32 xx = ConvertFilecoorToAbsx(X);	// 将文件座标转换 为 absx 对应的值
//
//	x = X + OffsetX; //
//	y = Y + OffsetY;
//	X = Absx_val; // 转换为裁床的实际位置
//	Y = Absy;
//	if(X != x || Y != y)
//	{
//		ShowMessageA("Err_Path_Coor!");
//		ESTOP0;	return FUNCCALLERROR;	//ErrorTrap(FUNCCALLERROR);
//		//return TRUE;  // 座标 失败
//	}
//	//----- 不检测旋转 轴 ----，z 由旋转变为 聚焦轴  ， 不需要 ---
////	z1 = Z - Absz;
////	rz =  zRotate;
////	z2 = z1%rz;
////	if(z2 != 0L)	//(z2 != z1)
////	{
////		printf("Err_Z_Coor!");	//只显 监视窗口
////		ESTOP0;	return FUNCCALLERROR;	//ErrorTrap(FUNCCALLERROR);
////	}
//	return SUCCEED;	//FALSE;
//}
//--------------------------------
//断点保存检测  调试用
void PauseSaveDebug(void)
{

}


//------------------------------------------------------------
//转换为pps座标
void LinePosToPPs(pHpglLine pHline,plinePos pLine) //转换为pps座标
{
	pLine->p1.LxPos = FtoINT(pHline->Pos.LxPos*Filefactor); 
	pLine->p0.LxPos = FtoINT(pHline->lastPos.LxPos*Filefactor); //计算相对位置
	pLine->p1.LyPos = FtoINT(pHline->Pos.LyPos*Filefactor); 
	pLine->p0.LyPos = FtoINT(pHline->lastPos.LyPos*Filefactor);
	pLine->anglet = FtoINT(pHline->anglet*zFactor);		//方向
	pLine->angle0 = FtoINT(pHline->angle0*zFactor);
}
void GetPPsToL(F32 anglet,psHpglLine plastHline,psHpglLine pHline,plinePos pLine)	//取座标
{
	//pLine->lastx = plastHline->Pos.LxPos; //计算
	//pLine->lasty = plastHline->Pos.LyPos;
	pLine->p0 = plastHline->Pos;
	//pLine->thisx = pHline->Pos.LxPos; 
	//pLine->thisy = pHline->Pos.LyPos; 
	pLine->p1 = pHline->Pos;
	pLine->angle0 = pLine->anglet;
	pLine->anglet = anglet;		//方向
}


F32 GetPPsAngle(float anglet)
{
	F32 angle;
	angle = FtoINT(anglet*zFactor);
	return angle;
}



void ASSERTMINACC(F32 acc)
{
	if(acc < MINACC)
	{
		ESTOP0;
		ssprintf("\nErr_ACC<=:%-3.0f",acc);
	}
}

//----------------加入到线段路径运动单元---------------
//返回个新单元
kMotionCode * InsertMotionLineB(int bSingle,kMotionCode *pM,float v0,float vt,F32 acc,F32 x0,F32 y0,F32 xe,F32 ye ,F32 anglet, F32 dz,F32 Expand)
{
	pM->v0 = v0;
	pM->vt = vt;	//changed
	pM->Dz = dz;
	pM->acc = acc;
	if(bSingle)		pM->LineType = SINGLELINE;
	else			pM->LineType = MUTILINE;
	ASSERTMINACC(pM->acc);	//	if(pM->acc < MINACC) ESTOP0;

	pM->x0 = x0;	//pps
	pM->y0 = y0;	//pps
	pM->xe = xe;	//pps
	pM->ye = ye;	//pps
	pM->anglet = anglet; //units:pps 目标角
	pM->angle = 0.0;	//units:弧度,
	pM->r = 0L;
	if(Expand < 1.0) {Expand = 1.0; ESTOP0; }
	pM->Expand = Expand;
	//----save-------pM与MotionCodeNo必须同时加,否则出错
	pM++; 
	return pM;
}

//-------------插入单线------- dz    绝对角-------------------------
kMotionCode * InsertSingleLineA(kMotionCode *pM,F32 x0,F32 y0,F32 xe,F32 ye,F32 anglet,F32 dz,F32 v0,F32 vt,F32 Expand)
{
	return InsertMotionLineB(1,pM,v0,vt,pM->acc,x0,y0,xe,ye,anglet,dz,Expand); // 会加 1
}

//-------------插入单线------- dz    绝对角-------------------------
kMotionCode * InsertSingleLine(kMotionCodeQueue *pMQ,plinePos pline,float v0,float vt,float dz,float Expand)
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];

	pM = InsertSingleLineA(pM,pline->p0.LxPos,pline->p0.LyPos,pline->p1.LxPos,pline->p1.LyPos,pline->anglet,dz,v0,vt,Expand);
	pMQ->MotionCodeNo++;
	return pM;
}
/*
{
	//---直线 ------
	pM->LineType = SINGLELINE;
	pM->v0 = v0;
	pM->vt = vt;	//changed
	//送入?
	pM->x0 = psourceline->p0.LxPos;	//lastx ; //pps
	pM->y0 = psourceline->p0.LyPos;	//lasty ;	//pps
	pM->xe = psourceline->p1.LxPos;	//thisx ; //pps
	pM->ye = psourceline->p1.LyPos;	//thisy ; //pps
	pM->anglet = psourceline->anglet; //units:pps 目标角
	pM->angle = 0.0;	//units:《? 圆心角
	pM->Dz = dz;	//0.0;

	pM->Expand = Expand;
	//----save-------pM隡otionCodeNo必须同时?否则出错
	pM++; 
	pMQ->MotionCodeNo++;

	return pM;
}
*/
kMotionCode * InsertMotionLineA(kMotionCodeQueue *pMQ,float v0,float vt,F32 acc,F32 x0,F32 y0,F32 xe,F32 ye , float dz,float Expand)
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	
	pM = InsertMotionLineB(0,pM,v0,vt,acc,x0,y0,xe,ye,0.0,dz,Expand);
	pMQ->MotionCodeNo++;
	return pM;
}
						
kMotionCode * InsertMotionLine(kMotionCodeQueue *pMQ,float v0,float vt,F32 acc,linePos *pline , float dz,float Expand)
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	
	pM = InsertMotionLineB(0,pM,v0,vt,acc,pline->p0.LxPos,pline->p0.LyPos,pline->p1.LxPos,pline->p1.LyPos,pline->anglet,dz,Expand);
	pMQ->MotionCodeNo++;
	return pM;
}


extern float Precision;
//--------- 插入 弧 运动点 -----------
kMotionCode * InsertMutiMotionArcA(kMotionCode *pM,F32 v0,F32 vt,F32 x0,F32 y0,F32 xe,F32 ye ,F32 anglet,F32 dz,F32 angle,F32 r,float Expand) // x0,y0,xe,ye,anglet,dz,r 为 pps, angle 弧度
{
	pM->LineType = MUTIARC;	//属性
	pM->v0 = v0;
	pM->vt = vt;
	pM->Dz = dz;//圆心角+补偿角

	pM->x0 = x0;	//lastx ; //pps
	pM->y0 = y0;	//lasty ;	//pps
	pM->xe = xe;	//thisx ; //pps
	pM->ye = ye;	//thisy ; //pps
	pM->anglet = anglet; //units:pps 目标
	pM->angle = angle;	//units:弧度, 圆心角
	pM->r = r;
	if(Expand < 1.0) { ESTOP0; Expand = 1.0; }
	pM->Expand = Expand;
	//----save-------pM与MotionCodeNo必须同时加,
	pM++; 
	return pM;
}

kMotionCode * InsertMotionArc_A(int bSingle,kMotionCode *pM,F32 v0,F32 vmax,F32 vend,F32 x0,F32 y0,F32 xe,F32 ye,F32 anglet ,F32 dz,F32 angle,F32 r,F32 Expand)
{
	InsertMutiMotionArcA(pM,v0,vend,x0,y0,xe,ye,anglet,dz,angle,r,Expand);
	if(bSingle)	{pM->LineType = SINGLEARC; pM->vt = vmax;}
	else		{pM->LineType = MUTIARC;}	// 属 性
	//--- CurveSpeedDealA  时 会 使 用 以 下 两 个 量 ----------
	pM->Sxy	   = vmax; 	// 不能改	//当 bbi = 1.0 时 , pM->Sxy 表 示 最 高 速 度
	pM->bbi	   = 1.0; 	// 不能改 	//当 bbi = 1.0 时 表?Muti 中间 有 加速度运动
	//----save-------pM隡otionCodeNo必须同时加,否则出错
	pM++; 	
	return pM;
}


//----------------加入到圆弧路径运动单元---------------
//返回下一新单元
kMotionCode * InsertMutiMotionArc(kMotionCodeQueue *pMQ,F32 v0,F32 vt,linePos *pline ,F32 dz,F32 angle,F32 r,float Expand)
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	pM = InsertMutiMotionArcA(pM,v0,vt,pline->p0.LxPos,pline->p0.LyPos,pline->p1.LxPos,pline->p1.LyPos,pline->anglet,dz,angle,r,Expand);
	pMQ->MotionCodeNo++;
	return pM;
}


// Only use ine arc and circle . use in arc trun z 
kMotionCode * InsertMotionArc_All(int bSingle,kMotionCodeQueue *pMQ,F32 v0,F32 vmax,F32 vend,linePos *pline ,F32 dz,F32 angle,F32 r,float Expand)
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	InsertMutiMotionArc(pMQ,v0,vend,pline,dz,angle,r,Expand);
	if(bSingle)	{pM->LineType = SINGLEARC; pM->vt = vmax;}
	else		{pM->LineType = MUTIARC;}	// 属 性
	//--- CurveSpeedDealA  时 会 使 用 以 下 两 个 量 ----------
	pM->Sxy	   = vmax; 	// 不能改	//当 bbi = 1.0 时 , pM->Sxy 表 示 最 高 速 度
	pM->bbi	   = 1.0; 	// 不能改 	//当 bbi = 1.0 时 表?Muti 中间 有 加速度运动
	//----save-------pM隡otionCodeNo必须同时,否则出错
	pM++; 	//MotionCodeNo  不 需 要  ,  or wrong
	return pM;
}

extern float HpglUnit;
//步长因子的计算
//calculate factor from CutterValue_fix and HpglUnit
//读参数时需重新计算
//---步长因子计算有问题
void XYFactorCalculate_ByLen(CutterParaInfo *pPara,F32 RealDistance,F32 preDistance)  // GetAxisWFactor  GenerateFlycutWord
{
	F32 Temp1,Temp2,Temp3;
	F32 maxWide;
	F32 BasePrecision;

	Temp1= RealDistance;	//pOrgVal->XY_Factor.xvalue.paravalue.floattype;	 //实测值
	Temp2= preDistance;	//pOrgVal->XY_Factor.xvalue.range.floattype;		 //预定值
	if(Temp1 < 1.0)  return;   //若出错则不改变
	if(Temp2 < 1.0)  return;	//若出不改变
	Temp3 = Temp1/Temp2 ;  // 实测/预定
	//计算比例因子,以0.01mm为基准, MACHINEPRECISION=0.01f, DEFAULTFILEPRECISION=0.025f	//文件精度
	//以当前比例因子
	//限范围
	if(Temp3 > 1.2) Temp3 = 1.2;
	if(Temp3 < 0.8) Temp3 = 0.8;
	maxWide = CombinData(&(*pPara).ExpandPara[4],2);   // 最大同宽  units: 0.1mm
	maxWide /= 10.0; // 0.1mm --> mm
	if(maxWide < 10.0)   maxWide = 300.0;
	BasePrecision = maxWide/65535L ; // 脉冲当量
	Precision = BasePrecision * Temp3; // 预定大实测小需要 增加 脉冲当量



	//pPara->BaseXYfactor = HpglUnit/BasePrecision;  // 一个文件单位对应的脉 冲数
	pPara->MachinePara.XYfactor = HpglUnit/Precision;  // Filefactor 一个文件单位对应的脉 冲数
	pPara->MachinePara.Yfactor = pPara->MachinePara.Xfactor; //x,y步长同


//	pPara->MachinePara.Xfactor = pPara->BaseXYfactor*Temp3 ; //步长因子
//	pPara->MachinePara.Yfactor = pPara->MachinePara.Xfactor; //x,y步长同
//	//hpgl解码用步长因子
//	pPara->MachinePara.XYfactor = pPara->MachinePara.Xfactor * HpglUnit /DEFAULTFILEPRECISION ; //scale后的步长   //解码用
//	Precision = (1.0/pPara->MachinePara.XYfactor) * HpglUnit; //unit: mm;	//计算机器实际精度(1脉冲移动量)
}

void GetGalvoComPara_pps(U16 *ppsX,U16 *ppsY)  //取 标定 范围 的补偿值 pps
{
	F32 maxWide; // 最 大范围
	F32 flagWide,BasePrecision; // 标定范围
	//U16 flagpps;
	*ppsX = 0;
	*ppsY = 0;
	/*
	//ESTOP0;
	maxWide = CombinData(&m_Para.ExpandPara[4],2);   // 最大同宽  units: 0.1mm
	maxWide /= 10.0; // 0.1mm --> mm
	if(maxWide < 10.0)   maxWide = 300.0;
	BasePrecision = maxWide/65536L ; // 脉冲当量


	flagWide = CombinData(&m_Para.ExpandPara[2],2);   // 标定范围  units: 0.1mm
	flagWide /= 10.0; // 0.1mm --> mm
	if(flagWide < 5.0)   flagWide = maxWide; // 0 表示 与 最大范围 相同
	if(flagWide > maxWide )  flagWide = maxWide; //最大不超过标定范围

	*ppsX = ( maxWide - flagWide) /BasePrecision; // 必定为正   宽度差 化为 pps

	flagWide = CombinData(&m_Para.ExpandPara[0],2);   // 标定范围  units: 0.1mm
	flagWide /= 10.0; // 0.1mm --> mm
	if(flagWide < 5.0)   flagWide = maxWide; // 0 表示 与 最大范围 相同
	if(flagWide > maxWide )  flagWide = maxWide; //最大不超过标定范围

	*ppsY = ( maxWide - flagWide) /BasePrecision; // 必定为正

	//return flagpps; // 返回 mm
	*/
}


void XYFactorCalculate(CutterParaInfo *pPara,BCutterParaInfo *pOrgVal)
{
	F32 Temp1,Temp2;
	//F32 MaxFactor,MinFactor;

	Temp1= pOrgVal->XY_Factor.xvalue.paravalue.floattype;	 //实测值
	Temp2= pOrgVal->XY_Factor.xvalue.range.floattype;		 //预定值
	if(Temp1 < 1.0)  return;   //若出错则不改变
	if(Temp2 < 1.0)  return;	//若出不改变
	pPara->ExpandPara[4] = pOrgVal->ExpandPara[4];
	pPara->ExpandPara[5] = pOrgVal->ExpandPara[5];
	XYFactorCalculate_ByLen(pPara,Temp1,Temp2);
	//---- 显示 ------------
	ShowPrecision(); //显示到监控
}

void CalculateDefaultXYFactor(CutterParaInfo *pPara)
{
	XYFactorCalculate_ByLen(pPara,1000.0,1000.0); // 实测 值 ， 预 定值
}
//计算"文件--->脉冲"的比例
F32 CalculateFilefactor(void)
{
	//ESTOP0; MachineWidth.paravalue.floattype
	Filefactor = HpglUnit/Precision;  // 一个文件单位对应的脉 冲数  (Defaltfactor) * HpglUnit /DEFAULTFILEPRECISION ;
	//Precision = (1.0/Filefactor) * HpglUnit;	//unit:mm,计算最大速度用
	return Filefactor;
}
//--------------------------------------------------------------------


// 取最小夹角
F32 GetMinDzA(F32 zt,F32 z0)  // 取 最 小 夹 角  pps , z0 起 始 角 , 返回 pps
{
	F32 dz;
	F32 ddz;
	long Z,Z0;

	Z = FtoINT(zt);
	Z0 = z0;
	
  	dz = Z - Z0;
	ddz = fabs(dz);
	while(ddz > zRotate/2)  ddz -= zRotate;
	if(dz < 0) 	ddz = -ddz;

	return ddz;

}
//只能用于运动时计算
//取最小偏转方向?Absz zt is same coordinate system
// zt is abs Rotate
F32 GetMinDz(F32 zt)
{
	F32 ddz = GetMinDzA(zt,Absz);
	return ddz;

}

//判断两线段点是否重合
BOOL IsSameLine(psHpglLine pline1,psHpglLine pline2)
{
	Cutter2DPos p1,p2;

	p1 = pline1->Pos;
	p2 = pline2->Pos;
	return 	CUT2DPOSEQU1(p1,p2,0);
}

// 取 偏心距， 暂停 取 消 刀前 锋 的 关联
F32 GetXCenterOffsetPPs(int BladeIndex)	// 暂停 取 消 刀前 锋 的 关联  GetOverLenPPs, X 偏心距 // 取 非 斜刀, 平刀 的偏心距 (因为单位不一,位置不一样)
{
	F32 len = 0.0;  // PathToA 方式时, 偏心时只需调整 刀前锋与刀后锋的量确定. X偏心直接为0. 因为PathToA已计算在内.
	int bDir,BladeNum;

	//-----------------------------------------
	if(BladeIndex == PENINDEX) return 0.0; //笔 无 偏 心 参 数

	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	bDir = m_Para.DesignPara.Blade_Info[BladeIndex].bDir;
	//---无 图文 刀  算法 --------
	//-------- 无 方向 且非 斜刀 则转 0.0 ----------
	if(!bDir && BladeNum != XIEDAO )	return 0.0;	// 无 方向 且非 斜刀 则转 0.0
	//------- 其它 刀具, 偏 心 暂时  与 刀 前锋  脱钩   -------
	// 刀 前 锋
	len = -m_Para.DesignPara.Blade_Info[BladeIndex].Pre_cut;	//unit: mm
	len /= Precision;	// mm-->pps

	// 刀偏心
	len +=  m_Para.DesignPara.Blade_Info[BladeIndex].CenterOffset; // pps , 刀偏心

	// 交 叉 量
	if(m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum == FLAT)	// 平刀  还有 交 叉 量, unit:0.01mm
		len += m_Para.DesignPara.FlatUpDownSet/100.0/Precision;	// 平 刀 交 叉 量  unit:0.01mm->pps  方向上平

	return len;

}
// Y 偏心 , 与  相
F32 GetYCenterOffsetPPs(int BladeIndex)	//(int socketno)  // 非 斜 刀,  非 平 刀  // Y
{
	//int BladeIndex;
	int cx,cx1;
	F32 CenterOffsetDistance,CenterOffsetPPs;
	int BladeNum,bDir;

	//-----------------------------------------
	if(BladeIndex == PENINDEX) return 0.0; //笔 无 偏 心 参 数

	BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	bDir = m_Para.DesignPara.Blade_Info[BladeIndex].bDir;
	//--- 图文 刀 1, 图文刀 2 Y向无偏移 --------
	if(	BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE ) return 0.0;


	//----------偏心计算 --不对 平刀 斜刀 计算,否则出错 --Y 偏 心 距 离  ----------------
	if(BladeNum != XIEDAO) // 非斜刀
	{
		if(bDir)	{// 允许 刀偏 心
			cx = (m_Para.ExpandPara[33+BladeIndex] & 0x0FF); //交叉量, 偏心距 座 (垂直方向偏移量)
			if(cx >= 0x80) cx = (cx - 0x100);	//负
			CenterOffsetDistance = (F32)cx/100.0;	// Y len units:0.01mm 偏心距(垂直方向偏移量)
		}else{
			CenterOffsetDistance = 0.0;
		}
	}
	else
	{
		//---------斜刀交叉量, 偏心 座标平移 (垂直方向偏移量) ---- 为 正负数---
		cx1 = m_Para.ExpandPara[225]; // 斜刀 Y 偏心 2
		if(cx1 > 0x80)	cx1 -= 0x100;	// 负数
		if(CurrentSocketNo < 0 || CurrentSocketNo > 3)
		{	cx = 0; cx1 = 0;}	// 无 Y 偏移量
		else
			cx = (m_Para.ExpandPara[29+CurrentSocketNo] & 0x0FF); // Y 向偏移量 units: 0.1mm
		if(cx > 0x80) cx = (cx - 0x100);	//负 斜刀
		// 斜刀 Y 偏心 2
		cx += cx1;
		//--------- 偏 心 距 ( Y 垂 直 方 向 偏 移 量, X 为 运 动 方 向 ) --肚胺?-----
		CenterOffsetDistance = (F32)cx/10.0;	// Y len units:0.1mm 偏心 (垂直方向偏移量)
	}
	CenterOffsetPPs = CenterOffsetDistance/Precision; //法线方向


	return CenterOffsetPPs;
}

//-------------------------------
F32 GetMindtangle(F32 dtangle)
{
	F32 cnt;
	F32 tmp;
	cnt = FtoINT(dtangle/(PI * 2.0));
	if(fabs(cnt) > 100)
		ESTOP0;
	tmp = dtangle - cnt * (PI * 2.0);
	while(fabs(tmp) > PI)
	{
		if(tmp > 0) tmp -= 2.0*PI;
		else		tmp += 2.0*PI;
	}
	return tmp;
}

//---------------------------------------------------------------------

//确定旋转方向 ,
int CalculateCurveDir(PHPGLLINECURVE m_pQ)  // CurveToPPs 会导致方向不准, 返回是否含弧,  调 用 该 函 数 时,
{
	int len;
	psHpglLine thispLine;
	volatile F32 anglet,dtangle,angle;
	int i;
	int bChange;
	volatile F32 angle0,anglex;
	int bArc ;

	//-----------------------------------------
	bArc = 0;
	len = Curve_pQ_GetQueueLen(m_pQ); // 长 度
	if(len < 2)  return bArc;
			
	Curve_pQ_SetPos(CURVEHEAD,m_pQ); // 指 向 首 数 据
	thispLine = Curve_pQ_GetNextID(m_pQ); // 取 数 据 , 起 始 点
	if((thispLine->nCommandID)==F_AA  ) // 首闶?方向 为 首点起始方向
	{
		bArc = 1;
		thispLine->anglet = (thispLine+1)->anglet - (thispLine+1)->angle; //thispLine->Arcangle0 = thispLine->anglet - thispLine->angle;	//圆 心 角
	} 
	else 
	{ thispLine->anglet = (thispLine+1)->anglet; }

	thispLine = Curve_pQ_GetNextID(m_pQ); // 取 数 据 , 第 一 线
	 angle0 = thispLine->anglet;		// 首 角
	
	for(i= 1;i<len; i++)  // 计算 dtangle(不含圆心角), 修改 anglet
	{
		//
		anglet = thispLine->anglet;		// 终 止 角
		if(thispLine->nCommandID==F_AA  )	//圆 心 角 , 一定无 F_AAA
		{
			bArc = 1;
			angle = thispLine->angle; // 起 始 角
		}
		else 
			angle = 0.0;		// 圆 心 角

		//取最小夹角， 有
		dtangle = anglet - angle0 - angle; // 最小夹角不含圆心角
		bChange = 0;
		anglex = GetMindtangle(dtangle); // 换算成小于 PI 的角
		if(anglex != dtangle)
		{
			dtangle = anglex; // dtange 改为 anglex 值, <=PI
			bChange = 1;
		}

		//-----保存结果 (同样适用于圆弧)------
		if(bChange)  //修改 anglet,Arcangle0
		{
			anglet = angle0 + dtangle + angle;  //圆心起角 + 圆心 角, 改变起始角,保证与dtangle 同方向
			thispLine->anglet = anglet;
		}
		//-------------------------------------------------
		angle0 = anglet;
		thispLine++;// = Curve_pQ_GetNextID(m_pQ); //取数据
	}
	return bArc;
}

F32 GetAngleDir(HpglLine *thispLine,F32 angle0)	//  ( F32 anglet,F32 angle,F32 anglet0)
{
	F32 anglet,angle;
	F32 dtangle,anglex;

	anglet = thispLine->anglet;		// 终 止 角
	if(thispLine->nCommandID==F_AA  )	//圆 心 角 , 一定无 F_AAA
	{
		angle = thispLine->angle; // 起 始 角
	}
	else
		angle = 0.0;		// 圆 心 角

	//取最小夹角， 有
	dtangle = anglet - angle0 - angle; // 最小夹角不含圆心角
	anglex = GetMindtangle(dtangle); // 换算成小于 PI 的角
	if(anglex != dtangle)
	{
		dtangle = anglex; // dtange 改为 anglex 值, <=PI
	}
	if(fabs(anglex) < 0.6)	anglex = 0.0;	// 转角小于 34  度 则 无方向
	return anglex;
}

//--------------------------------------
//计算长度
f32 GetDistance(const Cutter2DPos *p0,const Cutter2DPos *p1)
{
	float sx,sy,len;
	float dx,dy;

	dx = p1->LxPos - p0->LxPos;
	dy = p1->LyPos - p0->LyPos;		
	sx = dx * dx;
	sy = dy * dy;
	len = sx + sy;
	len = sqrt(len);
	return len;
}


void ConvertLineToPPs(psHpglLine thispLine)  //line 转为 pps 单位
{
	thispLine->Pos.LxPos		= FtoINT(thispLine->Pos.LxPos*Filefactor); 
	thispLine->Pos.LyPos		= FtoINT(thispLine->Pos.LyPos*Filefactor); 
	thispLine->arcs				= FtoINT(thispLine->arcs*Filefactor);
	//thispLine->du	= (int)((F32)thispLine->du*2.5 * Ufactor); // 最大 32767
	// rem by wuyj 2014.12.31
	
	//{
	//	thispLine->r *= Filefactor;	//pps
	//}

}

//---------------恢复切割的 hpgl 参 --------------------------
extern  _ManualSocketIndex ManualSocketIndex[8]; // 手动时
extern int BladeMaxno ;


int ManualSocketToBladeIndex(int UserManualSocket)  // 查找 人工排序 的座号 所装刀的 刀具序号
{
	int index;
	//int socketno,subindex,index=8;
	if(UserManualSocket > MAXSOCKETINDEX)  // 座号 6,  最多 4+3=7.
	{
		printf("\n Invoke error!"); // FUNCCALLERROR , 有错误
		index = PENINDEX;  // 笔, CAMERAINDEX;	// 摄像头,
	}
	index = ManualSocketIndex[UserManualSocket].bladeindex;	// 取 刀具序号

	return index;
}

int ManualBladeToBladeIndex(int UserManualBladeno)  // 查找 人工排序 的刀号 所装刀的 刀具序号
{
	int index;
	//int socketno,subindex,index=8;
	if(UserManualBladeno > MAXMANUALBLAECNT)  // 座号 12,  最多 4+3=7.
	{
		printf("\n Invoke error!"); // FUNCCALLERROR , 有错误
		index = PENINDEX;  // 笔, CAMERAINDEX;	// 摄像头,
		return index;
	}
	if(UserManualBladeno > BladeMaxno)	index = PENINDEX;  // 笔,// 超出定义 刀具数
	else  // 查找 刀序号
	{
		index = ManualSocketIndex[UserManualBladeno].bladeindex;	// 取 刀具序号
	}
	return index;
}

extern void	SetValueToPara(int funno,int parano,U16 valx,int bOld);  // valx 为 Hpgl 规定的 单位, 自动变化为 参数单位

//------------------------------------------------------
//F32 PlotLengthCache,PlotLengthCachelast; // 机器长度 栈 2 级 ,主从板 的 临时 切 割 长 度
extern int CardModel;
extern int noCutMutex;

void printfRangeOverData(I32 x, I32 y)   //units:0.025mm 显 示 超 范 围 点 及 范 围
{
	ssprintf("X*2.5=%ld,Y*2.5=%ld,LengthX=%ld,WidthY=%ld \n",x*2.5,y*2.5,PlotLength,PlotWidth );
}


//F32  _5cmpls = 5000;
F32  _15cmpls  = 10000;	//(100/Precision) // 17000			// 10cm 脉冲数 0.006mm
//----------------------------------------------------------


void ConvertLineToPPs_All(pHpglLine thispLine)  //line 转为 pps 单位
{
	thispLine->Pos.LxPos		= FtoINT(thispLine->Pos.LxPos*Filefactor); 
	thispLine->Pos.LyPos		= FtoINT(thispLine->Pos.LyPos*Filefactor); 
	thispLine->lastPos.LxPos	= FtoINT(thispLine->lastPos.LxPos*Filefactor); 
	thispLine->lastPos.LyPos	= FtoINT(thispLine->lastPos.LyPos*Filefactor); 
	thispLine->arcs				= FtoINT(thispLine->arcs*Filefactor);
	if(thispLine->nCommandID == F_AA  || thispLine->nCommandID == F_CI  )
	{
		thispLine->r *= Filefactor;	//pps 
		thispLine->centerx = FtoINT(thispLine->centerx*Filefactor);  //圆心
		thispLine->centery = FtoINT(thispLine->centery*Filefactor);
	}

}

//-------转换为PPS-------------------
void CurveToPPs(PHPGLLINECURVE m_pQ) // 只转 首尾点, 及 模长 为 pps
{
	int len;
	psHpglLine thispLine;
	int i;

	//-----------------------------------------
	len = Curve_pQ_GetQueueLen(m_pQ); //长度
	if(len < 1)  return ;		
	Curve_pQ_SetPos(CURVEHEAD,m_pQ); //指向首数据
	//ESTOP0;
	thispLine = Curve_pQ_GetNextID(m_pQ); //取数据
	//ESTOP0;
	ConvertLineToPPs(thispLine);  // 只转 点 及 模 长 为 pps
	for(i= 1;i<len; i++)
	{
		thispLine++;	// = Curve_pQ_GetNextID(m_pQ); //取数据
		ConvertLineToPPs(thispLine);
	}
	return ;

}
//-----------------------------------------------------------------------
//根据径向,法向偏移距离,角度,求位移 dtx,dty
void GetComplex(F32 JingDirLen,F32 FaDirLen,F32 anglet,I32 *dtx,I32 *dty) // anglet ?弧 度
{
	F32 sinx = sin(anglet);
	F32 cosx = cos(anglet);
	F32 dx = JingDirLen * cosx;
	F32 dy = JingDirLen * sinx;
	F32 sinx1 = sin(anglet + PI/2.0);
	F32 cosx1 = cos(anglet + PI/2.0);
	F32 ddx = FaDirLen * cosx1;	//sinx;
	F32 ddy = FaDirLen * sinx1;	//cosx;
	*dtx = FtoINT(dx + ddx);
	*dty = FtoINT(dy + ddy);
}


//---取对应线型最大限速值------------
// 笔 确定速度
//1. 调用前  m_Para.DesignPara.Blade_Info，否
//2. 调用需spBladeIndex已对应,否(解码保证)
//注: Blade_Info未初始化, 需在 m_Para
//注: BladeIndex 终与SpNum同步
F32 GetPlotMaxv(int nCommandID)  // 取空走 或 切割速度, 具体由 nCommandID 定
{
	F32	vel;

	if(nCommandID != F_PU ) // PD
	{
		vel = MachineMaxVel;	//MachineCutting_Vel;	//m_Para.MotionPara.MaxLineVel;   ////机器最大速度
	}
	else 	//PU  空走速度
	{
		vel = MachineUnCutting_Vel;	//m_Para.MotionPara.UnCutting_Vel;	//空走速度
	}

	if(vel < STARTVEL) 		vel = STARTVEL;
	if(vel > MAbsMaxvel) 	vel = MAbsMaxvel;
	
	return vel;

}
//取加速度(: Blade_Info未初始化, 需在 m_Para中加入初始化）
F32 GetPlotAcc(int nCommandID) // 取空走 或 切割 加 速度 acc , 具体由 nCommandID 定
{
	F32 acc;
	if(nCommandID != F_PU  ) // PD,AA
	{
		acc = m_Para.MotionPara.MaxLineAcc;	//直线加速度
	}
	else 	//PU ,空走
	{
		acc = m_Para.MotionPara.Empting_acc;	//空走加速度
	}
	return acc;
}

//extern int GetMainSocketCnt();	// 机座数 , 堑毒呤?
extern int GetPenSocketAndDepth(int  SPx,float *pDepth,int *pBladeIndex,int *SubIndex);	// 对所有刀座, 含 pen,redlight,camera

//根据参数取刀座号及刀具?sp指令用)
void GetSocketAndBlade(pHpglLine pline,int *psubindex)	 // 
{	
	F32 Depth;

	int SPx = pline->SpNum; //取sp号
	// 找到 刀具索引 号 到 pline->BladeIndex 及 刀座 主索引 值 到 pline->PenSocket
	pline->PenSocket = GetPenSocketAndDepth(SPx,&Depth,&pline->BladeIndex,psubindex); // 返回 刀 主索引

}

//-----------------------------------------------
//是否需转方向判断
bool IsNeedDirection(int SpNum) //是否需转方向判断
{
	return (GetbDir(SpNum));	//
}
extern bool SynSpeedMove(F32 vel);
//---------added by wuyj 2012.05.04-------------------------
int TurnDirectC(I32 dz,BOOL bSacc,F32 vel,F32 acc,I32 dx,I32 dy)  // 不 暂 停 //
{
  	BOOL nRet; 
	F32 StartVel;
	// 转 动
	if(dz == 0l) return SUCCEED;
	StartVel = STARTVEL;	//10000.0; // 10k;
	if(StartVel > vel) StartVel = vel;
	nRet = LineMoveTo3(XYZ,dx,dy,dz,bSacc,NOPAUSE,&TiDu_Vt_E); // 旋 转 不 暂 停
	return nRet;	
}
//--------------------------
//int bInterruptIOCtr = 0; // 中断中 刀笔 io 动作

//void SetIOCtrTimer(int t1,int t2,int t3,int iono,waitIO *pWt){
//	if(pWt){
//		pWt->t1 = t1; // 到时 iono = 1 , 落刀 , 只少 10ms
//		pWt->t2 = t2; // 到时 iono = 0 , 抬刀
//		pWt->t3 = t3; // 过程结束 , 若 t3 < 运动时间 表示有错误
//		pWt->CtrIOID = iono;
//	}
//}

//void IoPenUpDwon_interrupt() // 运动中 插入  IO 调用
//{
//	if(!bInterruptIOCtr) return;	// 无
//
//	if(WaitT.WaitT1 >= WaitT.WaitT2 || WaitT.WaitT1 >= WaitT.WaitT3 || WaitT.WaitT2 >= WaitT.WaitT3) 
//	{ bInterruptIOCtr = 0;  return;}
//	if( WaitT.WaitT1 == PT3Timer) { // 落刀前等待
//		IoBladeUpDown_A(WaitT.CtrIOID,PENDOWN); // 落刀. 并行, 插入式调用
//	}else if( WaitT.WaitT2 == PT3Timer)	{ //落刀 后 + 抬刀前 等待
//		IoBladeUpDown_A(WaitT.CtrIOID,PENUP); // 抬刀 并行, 插入式调用
//	}else if(WaitT.WaitT3 == PT3Timer) { //-  抬刀 后 等待 --
//		Fun_Pause = 1;	// 设停止
//	}
//	if(PT3Timer >= WaitT.WaitT3) bInterruptIOCtr = 0; // 设置 结束
//}

//-----------------------------
//int CheckLineMoveEnd() // 检测 线运动是否结束
//{
//	if(!bInterruptIOCtr) 	// 运动线 程 结束 则启动
//		return 1;	// 已结束
//	else
//		return 0;  	// 不在运行
//}	

//extern void GetLineMoveSacc(F32 Smax,F32 v0,F32 Vt,F32 Vend,bool bSacc,F32 Lacc,Saccprofile *pSacc1,Saccprofile *pSacc2);
int bMovez = 0;


// 转 动  不 暂 停   	//
int TurnDirect(I32 pos,BOOL bSacc)
{
	return SUCCEED;
}
//{
//	I16 nRet;
////	Bak_LastPausPoint();	//备份
//	nRet = TurnDirectA(pos,bSacc);
////	Resum_LastPausPoint();	//恢复断?
//	return nRet;
//}

// 磨 刀 转 动  不 暂 停   	//
int MoDaoTurnDirect(I32 pos,F32 vel,F32 acc,I32 dx, I32 dy) // 磨 刀 转 动  不  停
{
	return SUCCEED;
}

// 取最小加速度
F32 GetMinAcc(void)  // 取最小加速度
{
	return MINACC;
	//F32 minacc;
	//minacc = 1.0/Precision;	//0.001G 加速度
	//if(minacc < MINACC) minacc = MINACC;
	//return minacc;
}


//取空走线的加速度及速度
void GetVelandAccByCmd(int nCommandID,float *pvel, float *pacc) //取空走 或 懈?Vel,acc.   GetLineUnCutVelandAcc_get
{
	float maxv,maxacc,acc;
	float vel;
	F32 minacc;
	//------vel--度控制-----------MAbsMaxvel-----
	maxv = GetPlotMaxv(nCommandID);	// 取空走 或 切割速度, 具体由 nCommandID 定, Get max LINE vel
//	if(HpglUnCutting_Vel != 0)
//		vel = HpglUnCutting_Vel;  //文件定义的空度
//	else
		vel = MachineUnCutting_Vel;
	if(vel > maxv) vel = maxv;
	if(vel < STARTVEL) vel = STARTVEL;
	*pvel = vel;
	//-----acc-------------------------
	maxacc = GetPlotAcc(nCommandID);	// 取空走 或 切割 加 速度 acc, 具体由 nCommandID 定 //Get max empting acc
//	if(HpglEmpting_acc != 0.0)
//		acc = HpglEmpting_acc;
//	else
		acc = MachineEmpty_acc;
	if(acc > maxacc) acc = maxacc;
	minacc = GetMinAcc();
	if(acc < minacc ) acc = minacc;
	*pacc = acc;
}



//void GetCutPrecisionPara(F32 *pacc,F32 *pvel,F32 *prollacc,F32 *ClassDs)  // 向心加速度。 acc,vel,rollacc,classDs
//{
//	F32 acc1,vel1; //_04GAcc;
//	F32 rollacc;	// = 400.0/Precision;	// 0.4G, 暂时不用 参数 MachineRotate_acc; // 向 心 加 速 度
//	F32 ds;  //2倍 30 度 时 的 误 差
//	//F32 _maxRollGacc;  // 最大 向心 加速度
//
//	//ESTOP0;  // DEBUG
//	//------ 以 最大 值  来 计算 ---------------
//	ds = 0.04/Precision;	// 由0.1mm 改为 0.04mm 距离
//	acc1 = MachineMaxAcc;	// 取 机型 最大加速度
//	vel1 = MachineMaxVel;	// 取 机型 最大 速度   GetMachineModelCurveVel();	// 取 机型 最大速度 vel
//	rollacc = m_Para.MotionPara.MaxRotateAcc;	// //FtoINT(1500.0/Precision);
//	switch(CutPrecisionCtr)   // 向心加速度。 acc,vel,rollacc,classDs
//	{
//		case 0:	// 快 速 急 转 弯
//			acc1  *= 1.0;
//			vel1  *= 1.0;
//			rollacc *= 1.0;	//
//			ds	  *= 3.0; // 误 差  0.12mm
//			break;
//		case 1: // 快速 稳 转 弯
//			acc1  *= 1.0;	// 直线 不 减
//			vel1  *= 1.0;	//  速度 不减
//			rollacc *= 0.5;  // 力 减 半 rollacc1 = 350.0/Precision;		//0.35 G
//			ds	  *= 2.0; // 误 差  0.08 mm
//			break;
//		case 2:	// 中速 缓 转弯
//			acc1  *= 0.6;
//			vel1  *= 0.5;
//			rollacc *= 0.25;  //rollacc1 = 250.0/Precision;		//0.25 G
//			ds	  *= 1.0; // 误 差  0.04mm
//			break;
//		case 3:	//精细切割
//			acc1  *= 0.3;
//			vel1  *= 0.25;
//			rollacc *= 0.2;  //rollacc1 = 200.0/Precision;		//0.20, 0.15 G
//			ds	  *= 0.8; // 误 差  0.04mm
//			break;
//		default:
//			break;
//	}
//	//---------与 设定 比较 ---------------
//	if(acc1 	> MachineCutting_acc)	acc1 	= MachineCutting_acc;	//
//	if(rollacc 	> acc1)					rollacc = acc1;
//	if(vel1 	> MachineCutting_Vel)	vel1 	= MachineCutting_Vel;
//
//	//------- 赋值 -------------
//	*pacc = acc1;
//	*pvel = vel1;
//	*prollacc = rollacc;
//	*ClassDs = ds;
//}


//根据切 割  限精度
//F32 GetCutPrecisionDs(void) // 非 空 走 速 度  , 合 并 线 段 用
//{
//	F32 acc,vel,rollacc,ds;
//
//	GetCutPrecisionPara(&acc,&vel,&rollacc,&ds); // ds
//	return ds;
//}
//
////根据切割模式 限加速度
F32 GetCutPrecisionAcc() // 非 空 走 速 度
{
	//F32 acc,vel,rollacc,ds;

	//GetCutPrecisionPara(&acc,&vel,&rollacc,&ds); // acc

	return MachineMaxAcc;
}

//根据切割模式
F32 GetCutPrecisionVel()
{
	//F32 acc,vel,rollacc,ds;

	//GetCutPrecisionPara(&acc,&vel,&rollacc,&ds); // vel

	return MachineMaxVel;
}

//F32 GetCutPrecisionRollacc()
//{
//	//F32 acc,vel,rollacc,ds;
//
//	//GetCutPrecisionPara(&acc,&vel,&rollacc,&ds); // rollacc
//
//	return MachineMaxAcc; // 取 机型 最大加速度
//}

//extern F32 TempCutSpeedPPs ;	// 临时切割速度
//取切割的加速度及速度(非空走)
//void GetCutVelandAcc(int cmd,int SPx,F32 hpglvel,F32 hpglacc,F32 *pvel, F32 *pacc,bool bMutiLine)// 已 *10 pacc 不需要跏蓟�
//{
//		float maxv,maxacc,acc,acc1,acc2;
//		float vel,v2;
//		float minacc;
//
//		//------vel--------MAbsMaxvel----------
//		maxv = GetPlotMaxv(cmd);	// 取空走 或 切割速度, 具体由 nCommandID 定 //Get max LINE vel
//		if(hpglvel >= MINVEL)  //hgpl 速度
//			vel = hpglvel;
//		else
//			vel = MachineCutting_Vel; // 机器设速度
//		//----------------------------------
////		v1 = GetBladeVel(SPx,bMutiLine); //取sp对应刀
////		v2 = GetCutPrecisionVel();
////		if(vel > v1) vel = v1;
////		if(vel > v2) vel = v2;
////		if(vel > maxv) vel = maxv;
////		if(vel < STARTVEL) vel = STARTVEL;
////		*pvel = vel;
//
//		//----- 实时切割  速度 -----------
//		v2 = GetCutPrecisionVel();	//5M
//		//if(vel > v1) vel = v1;
//		if(vel > v2) vel = v2;
//		if(vel > maxv) vel = maxv;
//		if(vel < STARTVEL) vel = STARTVEL;
//		*pvel = vel;
//		//----acc-------------------------
//		maxacc = GetPlotAcc(cmd);	// . 取空走 或 切割 加  acc, 具体由 nCommandID 定 //Get max empting acc
//		acc = MachineCutting_acc;  //  ，切 割 加 速 度
//
////		acc1 = GetBladeAcc(SPx,bMutiLine);   //  取 sp 对 应 刀 的加 速 度
////		acc2 = GetCutPrecisionAcc();		//
////		if(acc > acc1)   acc = acc1;
////		if(acc > acc2)   acc = acc2;
//		if(acc > maxacc) acc = maxacc;
//		minacc = GetMinAcc();
//		if(acc < minacc) acc = minacc;
//		*pacc = acc;
//}
//取 单 线 的 加 速 度 及 速 度
extern F32 HpglVel;
void GetLineCutVelandAcc(float *pvel, float *pacc) // 受 文 件 切 割 速 度 影 响
{
	if(HpglVel != 0.0)  {
		*pvel = min(HpglVel,MachineCutting_Vel);
	}
	else	*pvel = MachineCutting_Vel;
	*pacc =  MachineCutting_acc;
}


F32 GetF_PUVel() //取空走 ?切割 Vel
{
	F32 vel,acc;
	GetVelandAccByCmd(F_PU,&vel,&acc); //取空走 或 切割 Vel,acc. 受 文 件 切 ?速 度 影 响
	return vel;
}

F32 GetF_PUAcc() //取空走 或 蓄 acc
{
	F32 vel,acc;
	GetVelandAccByCmd(F_PU,&vel,&acc); //取空走 或 切割 Vel,acc.,  受 文 件 切 割 ?度 影 响
	return acc;
}





//--------------------------------
// ??座 是 否 需, 复 位 专 用
int GetSocketbDir(int socketno) // 机头, 含复用头,  取
{
	int bDir,bDir0,bDir1;
	int headmodel;

	headmodel = SocketHead(socketno); // 机头型号
	if(headmodel == PTMSHEAD || headmodel == PTMHEAD || headmodel == PPTHEAD  ) // 双,  旋转冲孔组 或 冲孔组件 ,// PTM 需检测 子刀座的方向
	{
		bDir0 = GetBladebDir(socketno,0);	// 复机头
		bDir1 = GetBladebDir(socketno,1);
		bDir = (bDir0 || bDir1);
	}
	else			// 单
	{
		bDir = GetBladebDir(socketno,0); // 取主刀 方向 , 铣刀座 自动 无方向
	}
	return bDir;
}

int GetBladebDir(int socketno,int subindex) // 取刀具是
{
	int bDir;
	int Index;

	if(subindex > 1) subindex = 1;	// 从 最大 为 1
	if(socketno >= PENSOCKETNO)	bDir = FALSE;
	else if(socketno < 0)		bDir = FALSE;
	else
	{
		Index = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex]; // 扩展 只 要 有 一 个 有 方 向 则 必 须 复 位
		if((MAM_DHEAD == SocketHead(socketno)) || (DELTAMILLHEAD == SocketHead(socketno)) || (DBLHMILLHEAD == SocketHead(socketno)))	
			bDir = 0;// 标笔座 , 台达铣刀座, 双高度铣刀座, 无方向 ,刀方 向 无
		else									
			bDir = m_Para.DesignPara.Blade_Info[Index].bDir ; // 取刀具方向
	}
	return bDir;
}

/*
int GetBladebDz(int socketno,int subindex)
{	
	int bDz;
	int Index;
	int BladeNum;

	Index = m_Para.DesignPara.Socket_Info[socketno].BladeIndex[subindex]; // 扩展 只 要 有 一 个 有 方 向 则 必 须 复 位
	BladeNum = m_Para.DesignPara.Blade_Info[Index].BladeNum ; 
	bDz = GetBladebDir(socketno,subindex);
	if(BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE ) 
	{	bDz = 0;  }	// 图文刀 不需 要 使用 z 旋转
	if(BladeNum == PT3_1 || BladeNum == PT3_2)
	{	bDz = 0;  }	// pt3 不枰� 方向

	return bDz;
}
*/

//--------断点保存-------------
#define MINT 0.02f	//30ms. 0.150f	// 150ms, 电机 反应时间 MINT/2
#define MIDMINT	0.1F // 曲线中间段
//#define MINTOLD 0.150f
//-----取驱动器的最小响应时间-------------
//F32 GetPressmodeTx(int *bHurry) // 取减振 模式  时间
//{
//	F32 t1;
//	F32 pressmode = m_Para.ExpandPara[46];  // 减振等级
//	if(bHurry) {
//		if(pressmode == 4.0) *bHurry = 1;
//		else				 *bHurry = 0;
//	}
//	if(pressmode > 3.0) pressmode = 0.0;
//	t1 = 0.01*pressmode;	// 一等级 10ms
//
//	return t1;
//}

//F32 GetMachineMint(int bLargeT) //MINT,  bMuti 中 间 加 ?度 ,pressmode;  // 减 振 强 弱
//{
//	F32 mint,t1,t2;
//
//	t1 = GetPressmodeTx(0);	// 取 减振 模式  时间
//
//	switch(MachineModel)
//	{
//		case TK_MACHINE:
//			t2 = 0.02;		// 20ms
//			break;
//		case PK2_MACHINE:
//		case BK_MACHINE:
//		case BKM_MACHINE:
////		case MANUALMODEL_MACHINE:
//			t2 = 0.005;
//			break;
//		case SK_MACHINE:
//		case SC_TMACHINE:
//		case GLK_MACHINE:
//			t2 = 0.04;	// 40ms
//			break;
//		//case EK_MACHINE:
//		case SC_MACHINE:
//		default:
//			t2 = 0.05;	// 50ms
//			break;
//	}
//	mint = t1 + t2;
//	if(bLargeT)
//		mint += MINT;	// 30ms
//
//	return mint;
//}


// 设最小响应时间 为最小周期时间  , 即 等于 Sacc_T 的时间
//Maxacc=(Vt-v0)*pi/2/Sacc_T
//F32 GetDriverMaxaccByVt(F32 Vt,F32 v0,F32 mint) // 取伺服 最奔?限止 的 acc
//{
//	//Maxacc=(Vt-v0)*pi/2/Sacc_T/10 ; ?1/10 表示
//	F32 Maxacc = fabs(Vt-v0)*PI/20.0F/mint;
//	if(Maxacc < MINACC) Maxacc = MINACC;
//	return Maxacc;
//}
//F32 GetDriverMaxaccByS(F32 S,F32 v0,F32 mint) // 取伺服 最小驱动时间 限止 的 acc
//{
//	// 由 s = (v0 + a0*t/2 +a*t/pi)*t , 得: a<=(s/tmin-v0)*pi/tmin
//	F32 Maxacc = fabs(S/mint-v0)*PI/mint; // v0 >= S/MINT 减速 允许
//	if(Maxacc < MINACC) Maxacc = MINACC;
//	return Maxacc;
//}


#define SMALLT 0
#define LARGET 1
#define LINELARGET 1  // SMALL
#define CURVELARGET 2	// LARGELARGE

int GetFixHighComp(void)	// unit:0.01mm 取 固定 高度补偿值
{
	U32 val;
	val = m_Para.JianShuBianjie/LOWEXPRESS;	// 化为 mm 单位
	val &= 0x0F0;
	val >>= 4;		//移 4 位 HIGHFIXCOMP
	if(val == HIGHFIXCOMP)	return 600;// 6mm
	if(val == NHIGHFIXCOMP)	return -600;// -6mm
	else					return 0;	// 0mm
}


//void GetDriverS_maxvacc_pen(F32 *vel,F32 *sacc,F32 s)
//{
//	F32 vt;
//
//
//	vt = *vel;
//	GetDriverS_maxvacc(vel,sacc,s);	// 无方向 , 提速
//	if(*vel > vt) *vel = vt;
//
//}

//---------------------------------------------
//过切量,由上位机计,2012.6.6
//座标与MotionVarBlock步
int MoveTo_A(float absx,float absy,float vel,float acc,int bZmove,int bUmove)  // 有抬刀动作
{
	bool bOk;
	bool bSacc;
	float dx,dy;
	float dz;
	int bDir,hi;
	//---------------------------------



	//----------------------------------
	bDir = 0;
	if(bUmove) hi = 0;
	else 	   hi = 1;
	bOk = SUCCEED;
	if(CurrentDownGrade >hi )
	{
		if(bOk = AllPenUp() != SUCCEED) goto OutLoop;	// 抬电机,  关振动刀\吸气,抬 刀,
	}
	bSacc = m_Para.bSacc;
	//------运 -----
	//对正方向,笔,铣刀,可以跳
	dx = (I32)absx - Absx;
	dy = (I32)absy - Absy;
	if(dx == 0.0 && dy == 0.0)  goto OutLoop; // 不 移 动
//	if(bZmove)
//	{
//		dz = GetCutDirection(dx,dy);	//  FtoINT(pline->anglet*zFactor);
//		dz = GetMinDz(dz);  //用到Absz
//		bDir = GetBladebDir(CurrentSocketNo,CurrentSubIndex); //GetSocketbDir(CurrentSocketNo);	//取当前刀具是否需要转向
//		if(!bDir) dz = 0;    //不转向
//		bOk = TurnDirect((I32)dz,SACCMODE);
//		if(bOk != SUCCEED) goto OutLoop;
//	}
	//-------------
	//F32 vhe;
	//vhe = vel; // 计算 合 速 度

	bOk = LineMoveTo3(XYZ,dx,dy,0.0,bSacc,ENABLEPAUSE,&TiDu_Vt_E); //MoveTo_A
	//FPGA_DELAY(50000);	//等50ms
	

OutLoop:
//	if(bOk == PAUSE) 	RemainderCMD   = F_PU;	//暂停恢复用,抬刀命令

	return bOk;
}

int MoveTo(float absx,float absy,float vel,float acc,int bZmove)  // 空走到 一个绝对座标志   有抬刀动作
{
	int nRet;
	nRet = MoveTo_A(absx,absy,vel,acc,bZmove,1); // 抬刀到 顶
	return nRet;
}

int MutexMoveTo(float absx,float absy,float vel,float acc)  // 互斥 避让 运动 , 有 抬刀动作
{
	int nRet = MoveTo_A(absx,absy,vel,acc,0,0); // 抬刀到 1
	return nRet;
}

//-----r 计算 对 比---------------
//void DebugCompare(F32 pMr,F32 arcr)	//r 对比
//{
//	F32 tmp;
//	tmp = fabs(pMr-arcr);	//*Precision;	//units: mm
//	if(tmp > 200.0)
//	{
//		printf("warning dtr>200!");
//	}
//
//}


//取圆弧最大
// 0<=anglet  <= 2PI 
void	FetchArcMaxXY(ArcPos *parc,F32 *pmaxX,F32 *pminX,F32 *pmaxY,F32 *pminY) // 座标值
{
	F32 MaxX,MaxY,MinX,MinY;

	//----------------------------
	F32 centerx = parc->bi;
	F32 centery = parc->Expand;

	//--------x ------------------------------------------
	if(parc->anglet >= (2*PI) || parc->anglet <= 0.0) 	//取最大值 , 土�
	{
		MaxX = FtoINT( parc->r)  ;	//最大弧座标 , (bi,Expand) 圆心
	}
	else
	{
		MaxX = (parc->xe > parc->x0) ?  parc->xe : parc->x0;
	}

	if((parc->angle0<= PI && parc->anglet >= PI) || (parc->angle0>= PI && parc->anglet <= PI ) || parc->anglet >= (3*PI) || parc->anglet <= -PI ) //最小
	{
		MinX = -FtoINT(parc->r);
	}
	else
	{
		MinX = (parc->xe < parc->x0) ?  parc->xe : parc->x0;
	}
	//------y-------------------------------------------------
	if((parc->angle0<=(0.5*PI) && parc->anglet >= (0.5*PI)) || (parc->angle0>= (0.5*PI) && parc->anglet <= (0.5*PI)) ||  parc->anglet >= (2.5*PI) || parc->anglet <= -(1.5*PI) ) 	//取最大值 , 送料用
	{
		MaxY = FtoINT( parc->r);	//最大∽?, (bi,Expand) 圆心
	}
	else
	{
		MaxY = (parc->ye > parc->y0) ?  parc->ye : parc->y0;
	}

	if((parc->angle0<=(1.5*PI) && parc->anglet >= (1.5*PI)) || (parc->angle0>= (1.5*PI) && parc->anglet <= (1.5*PI)) ||  parc->anglet >= (3.5*PI) || parc->anglet <= -(0.5*PI) ) 	//取最小值 , 送料用
	{
		MinY = -FtoINT(parc->r);	// , (bi,Expand) 残
	}
	else
	{
		MinY = (parc->ye < parc->y0) ?  parc->ye : parc->y0;

	}
	// 根 据 圆 心 平 移  标 ,从 圆 心 座 标 系 转 到 平   座   系,
	MaxX += centerx;
	MaxY += centery;
	MinX += centerx;
	MinY += centery;

	*pmaxX = MaxX;
	*pminX = MinX;
	*pmaxY = MaxY;
	*pminY = MinY;
}
//  运 动   范 围 检 测
int MotionArcOverCheck(ArcPos *parc)  // use Absx,Absy
{
	F32 MaxX,MinX,MaxY,MinY;  //圆弧用
	F32 centerx,centery;
	F32 dx,dy;

	int bOk = SUCCEED;


	centerx = parc->bi;
	centery = parc->Expand;
	FetchArcMaxXY(parc,&MaxX,&MinX,&MaxY,&MinY); // 座 标 值
	//--- 平 移 到 圆 心 ?标 ?-----
	MaxX -= centerx;
	MaxY -= centery;
	MinX -= centerx;
	MinY -= centery;
	//-----计 化 算 到 x0 , y0 的 变 化 量---------
	dx = MaxX - parc->x0;
	dy = MaxY - parc->y0;
	if(CutOverChk(dx,dy,0.0) )	//, use Absx, Absy
	{
		bOk =	DSPRANGEOVER;	// overflow
		return bOk;
	}
	dx = MinX - parc->x0;
	dy = MinY - parc->y0;
	if(CutOverChk(dx,dy,0.0) )	//检测座晔欠癯段?
	{
		bOk =	DSPRANGEOVER;	// overflow
	}
	return bOk;
}

//----------------区域判断, 只卸锨否 跨区, 缦?小区 -----------DualBeamVarBlock.BBeamArea-----------------
extern int IsMotorCtr(int PenSocket,int SubIndex); // 查 询 当 前 是 否 为 电 机 升 降 方 ?
extern F32 GetDownGradeDepthPPs(int DownGrade,int BladeIndex,I32 absx,I32 absy,int comp);  // 取刀具淖钪?绝对 高度值
extern F32 GetXunHangDeepPPs(int BladeIndex,F32 absx,F32 absy); // 取 BladeIndex 刀 在 (absx,absy) 的高度 巡航 值
extern F32 GetSaccVt_A(F32 v0,F32 a,F32 sacc_T,int bDec); // 由 v0,a,sacc_T 计算 最终 vt
extern void GetYunProfile(Saccprofile *pSacc,F32 Vt,F32 Smax,F32 Acc); // 由匀速 Vt 初始 Sacc

//int NoHighCom = 0; //  高度巡航 补偿值.
F32 currXunHangPPs = 0.0;	//  设置深度
F32 GetMaxHighCompensate(I32 absx,I32 absy)  // 取当前刀 高度巡航 此点最大 补偿值. 非电机落刀返回 0,  取高度补偿值
{
	int BladeIndex;
	F32 du,_128mmPPs;

	if(CurrentSubIndex != 1)	CurrentSubIndex = 0;
	if(IsMotorCtr(CurrentSocketNo,CurrentSubIndex) && CurrentDownGrade == 2)  // 电机控制 , 在 2 级落刀处
	{
		_128mmPPs = 12.8/Precision;
		BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
		du = GetXunHangDeepPPs(BladeIndex,Absx,Absy); //取 BladeIndex 刀 在 (absx,absy) 的高度 巡航 值
		if(fabs(du) > _128mmPPs) { // 高度补偿出错
			printf("\n High comp error"); 
			du = 0.0;
			ESTOP0;	DebugTrap(FUNCCALLERROR,0); // 调用 出错 , 死锁
		}
	}
	else 
		du = 0.0;	// 不补偿高度
	return du;
}

F32 GetHighCompensate(I32 absx,I32 absy)  //  高度巡航 补偿值. 非电机落刀返回 0,  取高度补偿值
{
	F32 du;

	F32 lastmaxDu = currXunHangPPs;
	currXunHangPPs = GetMaxHighCompensate(absx,absy);
	du = currXunHangPPs - lastmaxDu;
	return du;

}
#define BITSET_BITNO 		0	//0
#define SACC_ADD_BITNO 		1	//1
#define TACC_ADD_BITNO 		2	//9
#define YUN_BITNO  			3	//2
#define SACC_DEC_BITNO 		4	//3
#define TACC_DEC_BITNO 		5	//10
#define ADD_HEAD_BITNO 		6	//4
#define DEC_HEAD_BITNO		7	//5
#define YUNCONTINUE_BITNO  	8	//6
#define ADD_END_BITNO		9	//7
#define DEC_END_BITNO		10	//8
#define STARTS_ZERO_BITNO  	11  //11 //0--首起点0, 1--- 首起点 Expand
#define NOCHK_RANGOVER		12  //12 不 检测 超 范围
#define SACC_TACC_MIX1		13	// SACC_TACC1 混合 SACC 加速 段
#define SACC_TACC_MIX2		14	// SACC_TACC2 混合 SACC 减速 段

//int IsChkRangeOver(kMotionCode *pM)
//{
//	if(!GetBitValue((U16 *)&pM->bVelCtr,NOCHK_RANGOVER)) 	return 1; // 0 则 返回 需 检测 范围
//	else													return 0; //1 则 返回 不检测
//}
void SetNoChkRangeOver(kMotionCode *pM) 	// 设 不检测 范围 标志
{
	SetBit((U16 *)&pM->bVelCtr,NOCHK_RANGOVER,1);	//NOCHK_RANGOVER 位 设为 1
}

//extern F32 GetSacc_t_MutibyV_Mix(Saccprofile *pSacc,f32 Vx); //Used:v0,vt,Sacc_T,acc,w. 返回 Sacc 过程中的 S 点 时刻
extern F32 GetMixSacc_Vt(const Saccprofile *pSacc); // laser 取 剩余时间  Sacc: star_T,Sacc_T,v0,acc,w,n
//extern F32 GetMixSacc_Sacc_T(const Saccprofile *pSacc); // 取 剩余时间  Sacc: star_T,Sacc_T,v0,acc,w,n
extern F32 GetTACC_T(F32 acc,F32 v0,F32 vt);//laser
int FechtSaccFrompM(Saccprofile *pSacc1,Saccprofile *pSacc2,int *bpAdd,int *bpYun,int *bpDec,kMotionCode *pM,int *bThereYun) // 修改 pM: bVelCtr,acc,bbi,v0,start_T,dt_t,Expand,next_S,next_Acc(r),nextVt
{
	U16 vctr;
	F32 v0,vt,acc,vx;
	F32 dt_t1,dt_t2;
	F64 tx ;
	int bDec,bTDec;
// use bVelCtr flage for sacc: 
		// bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
		// bit1---加速 Sacc 	0:无,1--有
		// bit2---加速 Tacc 	0:无,1--有 	 0--Sacc,	  1---Tacc. 加 bit9
		// bit3---匀 		0:无 1:有
		// bit4---减 Sacc 	0:无,1--有
		// bit5---减 Tacc. 	0--Sacc,    1---Tacc. 减  bit10
		// bit6--- 加 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit7--- 减 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit8--- 匀 1: 继续 , 0: 无
		// bit9----ADD_END_BITNO		9	//7
		// bit10---DEC_END_BITNO		10	//8
		// bit11---STARTS_ZERO_BITNO  	11  //11 //0--首起点0, 1--- 首起点 Expand
		// bit12---NOCHK_RANGOVER		12  //12 不 检测 超 范围
		// bit13---SACC_TACC_MIX1		13	// SACC_TACC1 混合 SACC 加速 段
		// bit14---SACC_TACC_MIX2		14	// SACC_TACC2 混合 SACC 减速 段

		//	pM->acc 	= pSacc->acc;	// ４� 加速度
		//	pM->thisVt 	= pSacc->vt;	// dt_t 保存最高速度
		//	pM->endVt   = vendVt; //  加速 尾速度 , 匀速速度, 减速 起始速度, 最终为 本点尾速度
		//	pM->r 		= pSacc2->acc;	// 保存 尾 加速度
		//	pM->bbi		= pSacc2->vt;	// bbi 保存 尾 最高速度

	//-------------------------------------
	vctr = pM->bVelCtr;
	if(!GetBitValue(&vctr,BITSET_BITNO)) { ESTOP0; return FUNCCALLERROR; } //  错
	bDec 	= GetBitValue(&vctr,SACC_DEC_BITNO);
	bTDec 	= GetBitValue(&vctr,TACC_DEC_BITNO);
	*bThereYun = GetBitValue(&vctr,YUN_BITNO);	// 取匀速 标志
	//-------- 多段方式 Sacc 的读取 ---------
	if(pM->Expand < -1.0) ESTOP0;	// 出错
	pSacc1->rem_S	= pM->Expand; // 剩余 长度
	pSacc2->rem_S 	= pM->Expand;	// 剩余 长度
	dt_t1 = dt_t2 = 0.0;
	//s1 = s2 = 0.0;
	//---- 加速度 --sacc 之 bNoSetAcc,(v0),start_v0,dt_t,(vt),start_T----带括号的 只起点才有 ---
	//pSacc1->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX1);
	//pSacc2->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX2);
	vt = v0 = pM->start_v0;	//pM->v0;
	*bpAdd = 0;
	//pSacc1->start_v0 = v0;	// 起点速度
	pSacc1->bUsed = 0;
	if(GetBitValue(&vctr,SACC_ADD_BITNO)){ // 有 Sacc 加速度段
		//if(!pM->bSacc)	ESTOP0;	// 有错误  FunFlag&0x01
		//---- pSacc1 形状, bNoSetAcc -----
		pSacc1->bUsed = 1;
		// Sacc
			if(GetBitValue(&vctr,ADD_HEAD_BITNO)) {// 有加速度起点
				//pSacc1->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX1);
				vx = pM->thisVt;
				acc = pM->acc;
				if(v0 > vx ) ESTOP0;	// 非 加 速 则 出 错
				//GetSaccProfile_Mix_Vmid(pSacc1,v0,vx,acc,pM->v0);	// 设 v0, 计算 Sacc 形状 , Sarcs 需用到
				//else
					GetSaccProfile(pSacc1,v0,vx,acc);	// 设 v0, 计算 Sacc 形状 , Sarcs 需用到
				pSacc1->bNoSetAcc = SETACC;	// 设 Acc

			}else{
				pSacc1->start_v0 = v0; // 防止 暂停 时 不正确, 暂停时  start_v0 一定 不等于 v0.
				pSacc1->bNoSetAcc = NOSETACC;	// 不设 Acc
				pSacc1->start_T  = pSacc1->end_T;	// 防止 暂停 时 不正确  // 已有, 不需要	// 转换为对应的时间
			}

		//----- start_v0,start_T ----------
		//if(pSacc1->v0 > pSacc1->vt) ESTOP0; // 非 加 速则出错 GetMixSacc_Sacc_T
		if(bDec || bTDec) { vt = GetMixSacc_Vt(pSacc1); tx = pSacc1->Sacc_T; /* GetMixSacc_Sacc_T(pSacc1) ; */ }	//laser  加速段 已过 。 后 有  加 速 段， 则 Sacc 加完
		else	  { vt = pM->endVt;  tx = GetSacc_t_MutibyV(pSacc1,vt); } // 中间  段， 需 将 vt 转换为 tx
		pSacc1->end_T = tx;	// 减少 计算量用
		dt_t1 = tx - pSacc1->start_T;
		if(dt_t1 <= 0.0)	{ ESTOP0; dt_t1 = 0.0;}
		*bpAdd = 1;
		pSacc1->dt_t = dt_t1;
	}else if(GetBitValue(&vctr,TACC_ADD_BITNO)){ // 有 Tacc 加速
		//if(pM->bSacc)	ESTOP0;	// 有错误 FunFlag&0x01
		pSacc1->bUsed = 1;
		 // Tacc
		if(GetBitValue(&vctr,ADD_HEAD_BITNO)) {// 有加速度起点
			vx = pM->thisVt;
			acc = pM->acc;
			if(v0 > vx ) ESTOP0;	// 非 加 速则出错
			GetTaccProfile(pSacc1,v0,vx,acc);	// 计算 Sacc 形状 , Sarcs 需用到
			pSacc1->bNoSetAcc = SETACC;	// 设 Acc
			//pSacc1->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX1);
			//pSacc1->end_T = 0.0;  // 计算用
		}else{ // 非 起 点
			pSacc1->bNoSetAcc = NOSETACC;	// 不设 Acc
			pSacc1->start_v0 = v0; // 防止 暂停 时 不正确, 暂停时  start_v0 一定 不等于 v0.
			pSacc1->start_T  = pSacc1->end_T;	//  防止 暂停 时 不正确   转换为对应的时间
		}
		//----- start_v0,start_T ----------
		if(pSacc1->v0 > pSacc1->vt) ESTOP0; // 非 加 速则出错
		if( bDec || bTDec) 	{ vt = pSacc1->vt; }	// 后 有 减 速 段， 则 Sacc 加完
		else	   			{ vt = pM->endVt;  } // 无减速 段， 需 将 vt 转换为 tx
		acc = pSacc1->acc;
		*bpAdd = 1;
		tx = GetTACC_T(acc,v0,vt); //laser dt 量
		pSacc1->end_T += tx;	// 减少 计算量用
		pSacc1->dt_t = tx ;
	}else{
		pSacc1->start_v0 = v0;	// 保存 起点速度
	}
	pSacc1->vend = vt;
	//------ 匀速 ------------
	*bpYun = 0;
	if(GetBitValue(&vctr,YUN_BITNO))
	{
		 *bpYun = 1; // 有匀速
	}
	//------ 减速 -----------
	*bpDec = 0;
	//pSacc2->start_v0 = vt;	// 起点速度
	pSacc2->bUsed = 0;
	if(GetBitValue(&vctr,SACC_DEC_BITNO)){ // 有 减 速度段
		//ESTOP0; //if(!pM->bSacc)	ESTOP0;	// 有错误 FunFlag&0x01
		//-------------------------
		pSacc2->bUsed = 1;
		if(GetBitValue(&vctr,DEC_HEAD_BITNO)) {  // 
			//ESTOP0; //pSacc2->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX2);
			vx = pM->bbi;	// nextVt
			acc = pM->r;	// next acc 
			if(vt < vx  ) ESTOP0;	//|| pM->next_S==0.0 非  ,pM->next_S , pSacc2 起点
			//GetSaccProfile_Mix_Vmid(pSacc2,vt,vx,acc,pM->vt);	// 以 vt 做 初速度 v0  计算 Sacc 形状 , Sarcs 需用到
			//else
				GetSaccProfile(pSacc2,vt,vx,acc);	// 以 vt 做 初速度 v0  计算 Sacc 形状 , Sarcs 需用到
			pSacc2->bNoSetAcc = SETACC;	// 设 Acc
			pSacc2->start_T  = 0.0;	//GetSacc_t_MutibyV(pSacc2,pSacc2->start_v0);	// 转换为对应的时间
			
		}else{
			//ESTOP0;
			pSacc2->bNoSetAcc = NOSETACC;	// 不设 Acc
			pSacc2->start_v0 = vt;  // 防止 暂停 时 不正确, 暂停时  start_v0 一定 不等于
			//vvt = vt; // debug;
			//if(vvt == 19607.0) ESTOP0; // debug
			pSacc2->start_T  = pSacc2->end_T;	// 防止 暂停 时 不正确   // 已有, 不需要	// 转换为对应的时间
		}
		//----- start_v0,start_T ----------
		if(pSacc2->v0 < pSacc2->vt) ESTOP0; // 非 减 速则出错
		vt = pM->endVt;   // 减  计算 量用
		tx = GetSacc_t_MutibyV(pSacc2,vt);
		pSacc2->end_T = tx;	// 减少 计算量用
		dt_t2 = tx - pSacc2->start_T;
		if(dt_t2 < 0.0)	{ ESTOP0; dt_t2 = 0.0; }
		*bpDec = 1;
		pSacc2->dt_t = dt_t2;
	}else if(GetBitValue(&vctr,TACC_DEC_BITNO)){ // Tacc 
		//if(pM->bSacc)	ESTOP0;	// 有错误 FunFlag&0x01
		//----------------------------
		pSacc2->bUsed = 1;
		if(GetBitValue(&vctr,DEC_HEAD_BITNO)) {  // 
			vx = pM->bbi;	// nextVt
			acc = pM->r;	// next acc 
			if(vt < vx  ) ESTOP0;	//|| pM->next_S==0.0 非  ,pM->next_S , pSacc2 起点
			GetTaccProfile(pSacc2,vt,vx,acc);	// 以 vt 做 初速度 v0  计算 Sacc 形状 , Sarcs 需用到
			pSacc2->bNoSetAcc = SETACC;	//pSacc2->bSaccTacc = GetBitValue(&vctr,SACC_TACC_MIX2); // 设 Acc
		}else{
			pSacc2->bNoSetAcc = NOSETACC;	// 不设 Acc
			pSacc2->start_v0 = vt;  // 防止 暂停 时 不正确, 暂停时  start_v0 一定 不等于
			pSacc2->start_T  = pSacc2->end_T;	// 防止 暂停 时 不正确  // 已有, 不需要	// 转换为对应的时间
		}
		//----- start_v0,start_T ----------
		if(pSacc2->v0 < pSacc2->vt) ESTOP0; // 非 减 速则出错
		vt = pM->endVt;   // 减  计算 量用
		acc = pSacc2->acc;
		*bpDec = 1;
		tx = GetTACC_T(acc,pSacc2->start_v0,vt); //laser
		pSacc2->end_T += tx;	// 减少 计算量用
		pSacc2->dt_t = tx ;	
	}else{
		pSacc2->start_v0 = vt;	// 保存 中点速度
	}
	pSacc2->vend = vt;  // 最尾速度
	//--------------------
	if(pM->endVt != vt) ESTOP0;
	
	return SUCCEED;
}



//extern void FetchpMSacc_compatible(Arcsacc *p,Saccprofile *pSacc2, kMotionCode *pM,int bNoZ,F32 pauseacc );
void FetchArcFrompM(kMotionCode *pM,ArcPos *pArc,F32 Expand) //  pM dx,dy,Expand,barc 到 arc 中
{
	int bArc;
	F32 Dx,Dy;

	//----------------------------
	Dx = pM->xe - pM->x0;
	Dy = pM->ye - pM->y0;
	if(Expand < 1.0) Expand = 1.0;
	if(pM->LineType == SINGLEARC || pM->LineType == MUTIARC){
		bArc = GetArc(pArc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // dx,dy 相对量. 弧计算
	}else{
		bArc = 0;
		pArc->xe = Dx;  // dx,dy 相对量
		pArc->ye = Dy;
		//pArc->x0 = 0L;  // 可以 不需要
		//pArc->y0 = 0L;  // 可以 不需要
	}
	//-------- 写 arc ----------
	pArc->bLine 	= !bArc;	// 设为 弧
	pArc->Expand 	= Expand;
}

// 注: 非第一次 时, 需用到 pSacc 中的 v0,vt, 否则出错
int FetchArcSacc(Arcsacc *p,Saccprofile *pSacc2, kMotionCode *pM, F32 Expand,F32 pauseacc,int bNoZ,int bMuti,int *pbYun ) // 3 段式速度 .  取 Sacc 参数值
{
	// 暂停时 只取 剩余长度
	int nRet;
	Saccprofile *pSacc1 = p->Sacc;
	int bAdd,bYun,bDec;
	
	//--------- 兼容模式  Sacc 的读取 -------
	if(bMuti == COMPATIBLE)	{// 兼容模式
		//FetchpMSacc_compatible(p,pSacc2,pM,bNoZ,pauseacc);
		ESTOP0;
		return FUNCCALLERROR;
	}

	FetchArcFrompM(pM,&p->arc,Expand ); //pM dx,dy,Expand,barc 到 arc 中
	nRet = FechtSaccFrompM(pSacc1,pSacc2,&bAdd,&bYun,&bDec,pM,pbYun);
	pSacc1->pauseacc = pauseacc;
	pSacc2->pauseacc = pauseacc;
	// ----- 取值后 需 满足以下条件, 否则出错  --------
	// pSacc1->start_v0 = pM->v0; //
	// pSacc2->start_v0 = vmax;
	// pSacc2->vend = pM->endVt;
	if(fabs(pM->endVt - pSacc2->vend) > 100.0) ESTOP0;	// 误差太大
	return nRet;
}
			

int pMPauseErrChk(kMotionCode *pM,int nRet) // 修改 为 PAUSE
{
	//if(nRet == SUCCEED)	// 成功
	//{
	//	ESTOP0; nRet = PAUSE;	//改为 暂停
	//}
	return nRet;
}


int GetbNoZ(int spx)
{
	return 1;	// bNoz 无 Dz
}
//{
//	int bNoz;
//	int 	BladeNum = GetBladeNum(spx);
//	int 	bDir = IsNeedDirection(spx);
//
//	if(BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE )
//	{	bDir = 0;  }	// 图文刀 不需 要 使用 z 旋转
//	if(BladeNum == PT3_1 || BladeNum == PT3_2)
//	{	bDir = 0;  }	// pt3 不枰� 方向
//	bNoz = !bDir;	//!IsNeedDirection(pM->SpNum);
//	return bNoz;
//}
U32 testvel = 130030;
struct SaccProfile pathSacc1={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};
struct SaccProfile pathSacc2={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};
struct SaccProfile pathSacc_2={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}; //Sacc 下半段 ， Sacc,Tacc 混合时 使用
void GlobalPathSaccClear()
{
	memset(&pathSacc1,0,sizeof(pathSacc1));
	memset(&pathSacc2,0,sizeof(pathSacc2));
	memset(&pathSacc_2,0,sizeof(pathSacc_2));
}
int bPathEnd = 0; // For test
int bLaserDelayOn = 0; // 激光 延迟开启
extern LaserData laserPara; // 激光参数

extern int ResumeCoffsetAngleData(); // 中断程序 不能调用， 否则出错   零间隙到 0
//单条直线,圆弧,圆运动, only used by PathMove_path3
//该程序运行时,不允许重新设置SP值,否
// 调用前需对准方向, 否则方向出错
// bEnd 测试 暂Ｓ
//	bPathEnd = bEnd;
extern int WaitForSign(int bSoft,I32 Softpps); 	// 等待信号触发
extern int LaserOnOff(int bOn); 	// 不开关使能， 只 开关 PWM 的有无
extern bool Line_Yun_Scan_Muti(F32 Dx,F32 Dy,F32 Dz,F32 Vt);
extern void NeedWangZhenFlag(); // 需要 完整性 标志

//int WaitFpgaQueue64(int bWait) // 等待 FPGA 队列 长度 达 64bytes 才 执行
int SiglePathMove_A(volatile kMotionCode* ppM,int bDir,F32 Expand,F32 pauseacc,int bMuti,int bEnd ) //单条直线,圆弧,圆运动
{

	bool bOk = SUCCEED,bNoz;
	F32 dt;
	//CPU_SR_ALLOC();
	//int bMuti;
	float dx,dy,dz,du,dv,dw;
//	F32 v0;
	//F32 Sxy, Vmax,Svw;	//暂停用
	int nRet1=SUCCEED; // bPause 旋转暂停用
	//int BladeNum;
	//F32 Vmax;
	static struct arcsacc ArcSaccx;
	int bThereYun;	// 有匀速  吗
	F32 xe,ye;
	kMotionCode* pM = (kMotionCode* )ppM;

	//-----------------------
	ArcSaccx.Sacc 	= &pathSacc1;
	ArcSaccx.Sacc2 	= &pathSacc_2;	//Sacc 下半段 ， Sacc,Tacc 混合时 使用
	du = 0.0;
	//-----------------------------------------------------
	//v0 = pM->v0;
	//if(pM->x0 == 8258.0 && pM->y0 == 19590.0 && pM->xe == 8154.0 && pM->ye == 19669.0) ESTOP0; // DEBUG
	//Vmax = (v0 > vt) ? v0:vt;
	pathSacc2.bUsed = 0;
	pathSacc1.bUsed = 0;
	//------------MUTIARC:SINGLEARC:MUTILINE:SINGLELINE----------------------------------
	//ESTOP0;
	bNoz = GetbNoZ(pM->SpNum);
	bOk = SUCCEED;
	nRet1 = SUCCEED;
	//ESTOP0;
	switch(pM->LineType)
	{
		case NODATA:
			//Vmax = 0.0;  //  停 用
			break;
		case TRANSMATER:	// SiglePathMove  送料
			bOk = TransMaterial(pM->xe,pM->Sxy,pM->vt,pM->bbi,pM->bVelCtr); // Ax,dis,vt,tms,ncmd
			pM->bVelCtr = 0;	// 收料清 0
			break;
		case MARKDELAY_MK: // SiglePathMove  标刻延迟
		{
			U32 delayus = pM->anglet; // CombinData(&m_Para.ExpandPara[29],3); // 返回 无符号数   CombinData24(&m_Para.ExpandPara[7]);
			//ESTOP0;
			if(delayus != 0L) {
				//ESTOP0;
				//FPGA_DELAY(delayus);	// 不能有，  等待
			}
		}
			break;
//		case ALLPENUP:	// 关激光。  SiglePathMove 抬所有刀
//			NoRetAllPenUp();  // AllPenUp
//			break;
		case LINEPENUP:	// 关激光。   SiglePathMove 抬 刀
//			//Vmax = 0.0;
//			bOk = SpPenUp(pM->SpNum,pM->bVelCtr);	// bDir 抬 刀 到顶
//			SendCoorToScia();	//send coordiante to PC
			break;
		case LINEPENDOWN: // 开激光。  落 刀
			//WaitFpgaQueue64(1); // 设置 等队列 64 命令，写 FPGA
			if(bLaserDelayOn)  // 无作用   激光 延迟开启
			{
				ESTOP0;
				//-------- 设置完整性标志 ----------
				WaitQueueEmpty(1000000);
				NeedWangZhenFlag(); // 需要 完整性 标志
				//------------------
				bOk = LaserOnOff(1);   // 开激光并延迟
				bLaserDelayOn = 0; 		// 必须放在 开关激光后面，否则出错 。  激光 延迟开启 标志清0
			}

			break;

		case LINEROTATE:	//跳转。 SiglePathMove  振镜移动到位， 绝 对 标,  对正方向, 抬刀转, 转 ?使 用 绝 对 标  , 转 刀 + 落  过 切 量
		{
			//------ 运动 速度 是 运动时 才计算 --------------
			if(Absx > 65535)  ESTOP0;
			//ESTOP0;
			xe = pM->xe + OffsetX;
			ye = pM->ye + OffsetY;
			if(CutOverChk(xe-Absx,ye-Absy,0.0)) { bOk =	DSPRANGEOVER; break; }	//检测  超出切割段

			SetLaserScanPwr(0); //  设置 激光扫描 功率0， laserPwr 100分比。 不写 FPGA
			//----------- 移动到位 --------------
			{
				//------------距离 计算  -------无相对座标 OffsetX，OffsetY------------------------
				F32 dx = (I32)xe - Absx ; //pM->x0;
				F32 dy = (I32)ye - Absy ; //pM->y0;
				F32 dz = 0.0;
				//-------- 无 范围检测 , 无 Dz---------------
				if(dx != 0.0 || dy != 0.0)
					LineMoveTo6_TiDu(dx,dy,dz,0.0,0.0,0.0,&TiDu_Vt_E,TACCMODE,ENABLEPAUSE); //pM->accSiglePathMove 非文件  到位 NOPAUSE,//含 速度 Vt, acc 检测 与限止
				//DELAY_US(100000); //100MS
				//DELAY_US(2000);
				//ESTOP0;
			}

			//------- 设置 激光 功率 起始 梯度 ----------
			bOk = SetLaserPower_byTiDu(1); // 设置 激光 功率 起始 梯度

			//------ 跳转后延迟  不需要，由 SPMOVETO 执行 -----------
//			{
//				U32 delayus = CombinData(&m_Para.ExpandPara[7],3); // 返回 无符号数   CombinData24(&m_Para.ExpandPara[7]);
//				FPGA_DELAY(delayus);	// 等待
//			}
			//-------- 设置完整性标志 ----------
			NeedWangZhenFlag(); // 需要 完整性 标志
			break;
		}

		case SINGLELINE: //SiglePathMove 单直线运动 使用绝对座标, 走过, 方向不对
			SendCoorToScia();	//send coordiante to PC
		case MUTILINE:	//多线段
singlelineloop:
			//ESTOP0;
			//-------- 设置 激光扫描 功率， laserPwr 万分比。 ----------
			{
				U16 laserPwr = pM->laserPwr;
				SetLaserScanPwr(laserPwr); // 设置 激光扫描 功率， laserPwr 100分比。 不写 FPGA
				laserPwr *= 100; // 保存为万分比
				m_Para.ExpandPara[18] = ((laserPwr >> 8)&0x0FF); // 保存扫描 功率
				m_Para.ExpandPara[19] = ((laserPwr >> 0)&0x0FF);
			}

			dx = pM->xe - pM->x0;
			dy = pM->ye - pM->y0;
			du = 0.0; //pM->Du;
			dz = pM->Dz;
			dv = 0.0; //pM->Dv;
			dw = 0.0; //pM->Dw;
			if( !dx && !dy && !dz && !du && !dv && !dw) {ESTOP0; break;}	// 全 0 则返回
			//------运动-------------------
			if(CutOverChk(dx,dy,0.0)) { bOk =	DSPRANGEOVER; break; }	//检测  超出切割段


			//------ 取 dx,dy, Sacc1,Sacc2 的值 ----------
			//if(pM->x0 == 21102.0 && pM->y0 == 108454.0) ESTOP0; //DEBUG
			bOk = FetchArcSacc(&ArcSaccx,&pathSacc2,pM,Expand,pauseacc,bNoz,bMuti,&bThereYun);
			if(bOk != SUCCEED)  break;
			//-------- 运动 ----------------
			if(pM->FunFlag &(1<<7))		{ ESTOP0;  FPGA_DELAY(50000); } // 需等待50ms
			if((pM->FunFlag & (1<<8)) )	{ bOk = MutiLaserOnOff(1,pM->FunPara); }  // 开激光并延迟 MutiLaserOnOff
			if((pM->FunFlag & (1<<9)) )	{ bOk = MutiLaserOnOff(0,pM->FunPara); }  // 关激光并延迟
			//if((pM->FunFlag & (1<<10)) ){ bOk = SetLaserPower_byTiDu(1); } // 设置 激光 功率 起始 梯度
			if((pM->FunFlag & (1<<11)) ){  bOk = SetLaserPower_byTiDu(0); } // 设置 激光 功率 终止 梯度
			{
				F32 Smax = Get6AxisLineSmax(dx,dy,0,0,0,0,1.0); //
				F32 Vt = pathSacc2.start_v0;
				dt = Smax/Vt;	//
			}

			if(laserPara.bDotPwr && dt <= 0.01) { // 扫描  t <= 10ms
				bOk = Line_Yun_Scan_Muti(dx,dy,0.0,pathSacc2.start_v0);
			}
			else {
				//ArcSaccx.Sacc->start_v0 = pathSacc2.start_v0 = pathSacc2.vend = testvel; //120030.0; //130030.0; // 131071.0; //130030.0;
				bOk = Move_Axis6_Muti(&ArcSaccx,&pathSacc2,dz,du,dv,dw,ArcSaccx.Sacc->start_v0,pathSacc2.start_v0,pathSacc2.vend,ENABLEPAUSE,FILEUZ,(pM->FunFlag&0x01),bMuti,LINEMOVE);	//
			}
			//if((pM->FunFlag & (1<<2)) )  WriteFpgaSyn_Aki(0);	//Aki_disable 刀眼结束。 设置 FPGA 切割时 开启 刀智能
		      //----------转角延迟-----F_PY------------
		      if(pM->FunFlag &(1<<4))
		      {
		    	  U32 delayus = CombinData(&m_Para.ExpandPara[32],3); // 返回 无符号数   CombinData24(&m_Para.ExpandPara[7]);
		    	  if(delayus != 0L) { //ESTOP0;
		    	  FPGA_DELAY(delayus);}	// 不需要 等待， 有拐角时再 延迟
		      }

			//-------------------------------
			break;

		case SINGLEARC: //SiglePathMove 单圆弧运动
			SendCoorToScia();	//send coordiante to PC 
		case MUTIARC:	// SiglePathMove  多圆弧
			bOk = GetArc(&ArcSaccx.arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // 弧计算
			//ESTOP0;
			if(bOk != TRUE) 
			{
				printf("\n Arc to line!");
				if(pM->LineType == MUTIARC)	{ pM->LineType = MUTILINE; 	 pM->angle = 0.0; } // 多圆弧 转直
				else						{ pM->LineType = SINGLELINE; pM->angle = 0.0; } 	// 单圆弧 转直线运动
				goto singlelineloop;
			}
			//------- 取 圆 弧 最 大 座 与 最 小 座 标  --, 超 范 围 ------------
			bOk = MotionArcOverCheck(&ArcSaccx.arc);
			if(bOk != SUCCEED) break;
			//----------- 取  值---------------------
			dx = pM->xe - pM->x0;
			dy = pM->ye - pM->y0;
			du = 0.0; //pM->Du;	//GetHighCompensate(Absx+dx,Absy+dy);	//非电机落刀返回 0, 取目标点 高度补偿值
			dz = pM->Dz; 
			dv = 0.0; //pM->Dv;
			dw = 0.0; //pM->Dw;
			if(bMuti == COMPATIBLE) { dv = 0.0; dw = 0.0;}
			if(bNoz) 	dz = 0.0;
			if( !dx && !dy && !dz && !du && !dv && !dw) {ESTOP0; break;}	// 全 0 则返回
			//---------------------

			bOk = FetchArcSacc(&ArcSaccx,&pathSacc2,pM,Expand,pauseacc,bNoz,bMuti,&bThereYun);
			if(bOk != SUCCEED)  break;

			//---------------------------
			if(pM->FunFlag &(1<<7))		{ ESTOP0; FPGA_DELAY(50000); } // 需等待 20ms
			if((pM->FunFlag & (1<<8)) )	{ bOk = MutiLaserOnOff(1,pM->FunPara); }  // 开激光并延迟 MutiLaserOnOff
			if((pM->FunFlag & (1<<9)) )	{ bOk = MutiLaserOnOff(0,pM->FunPara); }  // 关激光并延迟
			if((pM->FunFlag & (1<<11)) ){ bOk = SetLaserPower_byTiDu(0); } // 设置 激光 功率 终止 梯度
			bOk = Move_Axis6_Muti(&ArcSaccx,&pathSacc2,dz,du,dv,dw,ArcSaccx.Sacc->start_v0,pathSacc2.start_v0,pathSacc2.vend,ENABLEPAUSE,FILEUZ,(pM->FunFlag&0x01),bMuti,ARCMOVE);	//
			//bOk = ArcMove_Arc6_Muti(&ArcSaccx,&pathSacc2,dz,du,dv,dw,ArcSaccx.Sacc->start_v0,pathSacc2.start_v0,pathSacc2.vend,ENABLEPAUSE,FILEUZ,(pM->FunFlag&0x01),bMuti,bThereYun);	//
			//if((pM->FunFlag & (1<<2)) )  {  WriteFpgaSyn_Aki(0);	}//Aki_disable 刀眼结束。 设置 FPGA 切割时 开启 刀智能

			if(bEnd && m_Pause)	bOk = pMPauseErrChk(pM,bOk); // 修改 为 PAUSE

		    //----------转角延迟-----F_PY------------
		    if(pM->FunFlag &(1<<4))
			{
				U32 delayus = CombinData(&m_Para.ExpandPara[32],3); // 返回 无符号数   CombinData24(&m_Para.ExpandPara[7]);
				if(delayus != 0L) { ESTOP0;
					FPGA_DELAY(delayus);	// 不需要 等待， 有拐角时再 延迟
				}
			}


			//----------------保存图文刀方向----------------------

			break;
//		case WAITDELAY:	//延迟(再生曲线尾使用)
//			//Vmax = 0.0;  //暂停
//			FPGA_DELAY(50000);	//50ms
//			break;
		default:
			//Vmax = 0.0;  //暂停用
			break;

	}

	if(nRet1 != SUCCEED) 
		return nRet1;	//
	
	return bOk;
}

extern int StoporOnFZ1motor_ByAssistant(int bOn);  //辅助线程 关闭 收料 电机， 不堵塞 线程
extern int IsFz1MotorOn();
int SiglePathMove(volatile kMotionCode* pM,int bDir,F32 Expand,F32 pauseacc,int bMuti,int bEnd ) //单条直线,圆弧,圆运动
{
	int nRet;
	bPathEnd = bEnd; // 暂停 测试用
	nRet = SiglePathMove_A(pM,bDir,Expand,pauseacc,bMuti,bEnd);
	//ESTOP0;
	bPathEnd = 0;
	//if(IsPNWithCuttingFinish() && IsFz1MotorOn())   StoporOnFZ1motor_ByAssistant(0); // 辅助线程 关闭 收料 电机， 边走边裁 完成 则 关闭 收料
	return nRet;
}

//备份上次断点
//void Bak_LastPausPoint(void)
//{
//    bak_Remainderx		=	Remainderx ; 	
//    bak_Remaindery		=	Remaindery ;	
//    bak_Remainderz		=	Remainderz ;	
//    bak_Remainderu		=	Remainderu ;	
//	//bak_filedu			= 	lastFileDu;
//   //------圆弧清0----		//------圆弧清0-
//    bak_RemainderArcx0 =	RemainderArcx0 ;
//    bak_RemainderArcy0 =	RemainderArcy0 ;
//    bak_RemainderAngle0=	RemainderAngle0;
//    bak_RemainderArcxe =	RemainderArcxe ;
//    bak_RemainderArcye =	RemainderArcye ;
//    bak_Remainderr	   =	Remainderr	   ;
//    bak_Remainderpos   =	Remainderpos   ;
//    bak_RemainderAnglet=	RemainderAnglet;
//    bak_Remainderz	   =	Remainderz	   ;
//    bak_RemainderCMD   =	RemainderCMD   ;
//}
//恢复上次断点
//void Resum_LastPausPoint(void)
//{
//	Remainderx = 	bak_Remainderx;
//	Remaindery = 	bak_Remaindery;
//	Remainderz = 	bak_Remainderz;
//	Remainderu = 	bak_Remainderu;
//	//lastFileDu 	   =    bak_filedu;
//	//------圆弧清0--//------圆弧清0----
//	RemainderArcx0 = bak_RemainderArcx0 ;
//	RemainderArcy0 = bak_RemainderArcy0 ;
//	RemainderAngle0= bak_RemainderAngle0;
//	RemainderArcxe = bak_RemainderArcxe ;
//	RemainderArcye = bak_RemainderArcye ;
//	Remainderr	   = bak_Remainderr	   ;
//	Remainderpos   = bak_Remainderpos   ;
//	RemainderAnglet =bak_RemainderAnglet;
//	Remainderz	   = bak_Remainderz	   ;
//	RemainderCMD   = bak_RemainderCMD   ;
//}
//

//--------------
//void ClearLastPausPoint(void)
//{
//	//------线段清0---------------------
//	Remainderx = 0l;	
//	Remaindery = 0l;	
//	Remainderz = 0l;	
//	//------圆弧清0---------------------
//	RemainderArcx0 = 0l;
//	RemainderArcy0 = 0l;
//	RemainderAngle0= 0l;	//
//	RemainderArcxe = 0l;
//	RemainderArcye = 0l;
//	Remainderr	   = 0l;		//半径  圆
//	Remainderpos   = 0l;		//较?
//	RemainderAnglet = 0l; 		//结束
//	Remainderz	   = 0l;
//	RemainderCMD   = F_PU;
//}
//PausePoint 清 0
void ClearPausePoint(void)
{
	PausePoint.pausepoint.LineType = NOLINEARC;	//无数据

}
void ClearPausePointA(void)
{
//	ClearLastPausPoint();
	ClearPausePoint();
	PausePoint.PausCMD = F_PU;	//设为抬刀
}

//int IsThereBreakData(void)  // 判断是否有断点数据
//{
//	int bPoint; 
//	//--- 判 断 是 否 线line,弧arc,圆CI 的断点 ---------
//	bPoint = 0;
//	switch(Mselline)
//	{
//		case SINGLELINE:	//0 line
//			if(Remainderx != 0l || Remaindery != 0l || Remainderz != 0l) bPoint = 1;
//			else	//
//			{
//				if((RemainderArcx0 != RemainderArcxe) || (RemainderArcy0 != RemainderArcye)) 
//					printf(" line_bak err!");
//			}
//			break;
//		case SINGLEARC:		//2 arc
//			if((RemainderArcx0 != RemainderArcxe) || (RemainderArcy0 != RemainderArcye)) 
//			   		bPoint = 1;
//			else
//			{
//				if(Remainderx != 0l || Remaindery != 0l || Remainderz != 0l) 
//					printf(" arc_bak err!");
//			}
//			break;
//		default:			// CI 圆
//			if(Remainderr != 0) bPoint = 1;
//			break;
//	}
//	return bPoint;
//}

//------------ 保存当前 位置 到 断?, 清除以前的 的位置 -------
void ClrPausePoint(void)	// 清除当前断点
{
	//-----绝对位置---------------
	PausePoint.absx = Absx;
	PausePoint.absy = Absy;
	PausePoint.absz = Absz;
	PausePoint.absu = Absu;
	PausePoint.absv = Absv;
	PausePoint.absw = Absw;
//	PausePoint.PausCMD = RemainderCMD;	//保
 	PausePoint.PauseSpNum = CurrentSPx; // 若 采 用 PauseSp; 刚 换 刀 时 则 出 错,CurrentSPx 与 PauseSp 不 一 致   //刀号
	PausePoint.PauseDownGrade = CurrentDownGrade;
	// 无断点
	PausePoint.pausepoint.LineType = NOLINEARC;	//数据
	PausePoint.pausepoint.x0 = Absx ;
	PausePoint.pausepoint.y0 = Absy ;
	PausePoint.pausepoint.anglet = Absz ;
}


F32 GetpMSmax(kMotionCode *pM,F32 Expand) // 以 是否能 建 弧 区分 线与 弧.  取 pM 的长度
{	
	F32 Smax;

	Smax = GetpMotionSmax_Muti(pM,Expand); // 以 angle == 0.0 区分 线与弧
	return Smax;
}


// 根据 目标 tarz 及 Absz 计 算 pM 剩余 dz, 带校验
//F32 GetRemDzpMbyAbsZ(kMotionCode *pM,F32 tarz) {// 根据 目标 tarz 及 Absz 计 算 rem_dz, 带校验
//	F32 Dz,dz;
	//if(fabs(pM->Dz) > zRotate/2.0)  ESTOP0; // 大于 半圈 出错
	//Dz = GetMinDz(pM->anglet);	// 取最小值
	//if( Dz * pM->Dz < 0.0)  { ESTOP0; Dz = -Dz;  }		// 改为 同号, 不同号 出错
	//if(fabs(pM->Dz) - fabs(Dz) < -1.0 ) { Dz = pM->Dz; ESTOP0;}// 值变大 则出错
	//dz = tarz - Absz;
	//if(Dz != dz)	{ESTOP0; Dz = dz;}
	//return dz;
//}


extern I32 ConvertAbsxToFilecoor(I32 absx);
kMotionCode * SavePathMotionCode(kMotionCodeQueue *pMQ,const MotionCoor *pCoor)	// 保? 曲线 点
{
	kMotionCode *pM = 0;
	F32 arcs,angle,Smax,ready_S;
	F32 Dz;
	int bDir;
	int bOk;
	ArcPos arc;
	//-----速度及加速度信息-------
	pM = &pMQ->pMotionCode[pMQ->MotionCodeHead]; // 直接使用
	bDir = GetbDir(pM->SpNum);
	//BladeNum = GetBladeNum(pM->SpNum);
	//if(BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE) bDir = 0;
	if(pMQ->bCompatible)   ESTOP0;	// 出错
	//--------------------------------
	pM->v0 = STARTVEL;
	arcs = 0.0;
	switch(pM->LineType)  // 计算起点
	{
		case SINGLELINE: //单直线运动 使用绝对座标, 走过, 方向不对
		case MUTILINE:	//多线段
		{
			//---------- 取总长度 ---------
			if(pM->angle != 0.0) { ESTOP0; pM->angle = 0.0; }
			Smax = GetpMSmax(pM,pMQ->Expand); // 以 angle == 0.0 区分 线与弧
			if(Smax - pM->Sxy > 2.0)  ESTOP0;
			//------ 通用参数 起 点 及 角----------------
			pM->x0 = ConvertAbsxToFilecoor(Absx) - OffsetX ;				// ??
			pM->y0 = Absy - OffsetY ;
			//pM->Du = pCoor->taru - Absu + (currXunHangPPs - pCoor->currXunHangPPs_bak);
			//pM->Dv = pCoor->tarv - Absv;
			//pM->Dw = pCoor->tarw - Absw;
			//------ z 轴计算 -------------
			arcs = GetpMSmax(pM,pMQ->Expand); // 以 angle == 0.0 区分 线与弧
			if(bDir){	// 有方向
				Dz = pCoor->tarz - Absz;	//Dz = GetRemDzpMbyAbsZ(pM,pCoor->tarz); // 带校验
			}else{ // 无方向
				Dz = FtoINT(pM->Dz * arcs/Smax);
			}
			pM->Dz = Dz ;	 //z轴步数
			arcs = GetpMSmax(pM,pMQ->Expand); // 有 Z 后 重算 Sxy
			ready_S = pM->Sxy - arcs;  if(ready_S < -1.0)  { ESTOP0; ready_S = 0.0; }
			pM->Expand -= ready_S;	// 剩余距离
			pM->Sxy = arcs ;
			
			break;
		}
		case SINGLEARC: //单圆弧运动
		case MUTIARC:	// SavePathMotionCode 多圆弧
			//---------- 取总长度 ---------
			Smax = GetpMSmax(pM,pMQ->Expand); //  以 是否能 建 弧 区分 线� 弧.
			bOk = GetArc(&arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // 弧计算
			if(!bOk) { ESTOP0; arc.r = pM->r; } // 出错
			//-----通用参数-- 起 点 及 角----------------

			pM->x0 = ConvertAbsxToFilecoor(Absx) - OffsetX ;				// 还原为文件座标// 起 点,文件座标
			pM->y0 = Absy - OffsetY ;
			//pM->Du = pCoor->taru - Absu + (currXunHangPPs - pCoor->currXunHangPPs_bak);
			//pM->Dv = pCoor->tarv - Absv;
			//pM->Dw = pCoor->tarw - Absw;
			//------------angle---------------
			angle = GetArcAngle(pM->x0,pM->y0,pM->xe,pM->ye,arc.r);
			if( pM->angle * angle < 0.0)	{ angle = -angle; } // 同号
			if(fabs(angle) > fabs(pM->angle)+0.0001) {ESTOP0; angle = pM->angle; }
			pM->angle = angle;	//RemainderAnglet - RemainderAngle0;	// 圆(弧度)

			//------ z 轴计算 -------------
			arcs = GetpMSmax(pM,pMQ->Expand); //  以 是否能 建 弧 区分 线与 弧.
			if(bDir){	// 有方向
				Dz = pCoor->tarz - Absz;	//Dz = GetRemDzpMbyAbsZ(pM,pCoor->tarz); // 带校验
			}else{
				Dz = FtoINT(pM->Dz * arcs/Smax);
			}
			pM->Dz = Dz ;	 //z轴步数
			arcs = GetpMSmax(pM,pMQ->Expand); //   有 Z 后 重算
			ready_S = pM->Sxy - arcs;  if(ready_S < -1.0)  { ESTOP0; ready_S = 0.0; }
			pM->Expand -= ready_S;	// 剩余距离
			pM->Sxy = arcs;
			break;
		default:  // 函数调用 错误
			//pM = 0;
			ssprintf("\nUnKnow_CMD "); // 删除 不认识 指令
			ESTOP0;	DebugTrap(FUNCCALLERROR,0);	// 死锁
			break;
	}
	return pM;
}

kMotionCode * pathPauseLineSave(kMotionCodeQueue *pMQ,const MotionCoor *pCoor)	// 曲 线保存
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeHead]; // 直接使用
	if(pMQ->MotionCodeNo == pMQ->MotionCodeHead ) // 无 path 或无 断点 则 死锁
	{ 
		ssprintf("\n MotionLock Err! "); 
		ESTOP0;	DebugTrap(FUNCCALLERROR,0);
		return pM;
	} // 无 path 则死锁
	//----- 提 取 断 点----------------------
	PausePoint.pausepoint.LineType = NOLINEARC;	//数据
	PausePoint.pausepoint.x0 = ConvertAbsxToFilecoor(Absx) ;
	PausePoint.pausepoint.y0 = Absy ;
	PausePoint.pausepoint.anglet = Absz ;
	pM = SavePathMotionCode(pMQ,pCoor);	// 会计算 pM->Sxy . 保存 ( 还原) 到 pMQ 中

	PauseSaveDebug();	//存线 调试用
	return pM;
}

int IsLinePoint(kMotionCode *pM) // 线点检测
{
	switch(pM->LineType)  // 计算起点
	{
		case SINGLELINE: //IsLinePoint 单直线运动 使用绝对座标, 走过, 方向不对
		case MUTILINE:	//多线段
//		case LINE3MOVE:	  //纯 3 轴 运 动 , 所 有 值 为 相 对 量
		case SINGLEARC: //单圆弧运动
		case MUTIARC:	// IsLinePoint 多圆弧
			return 1;
		default:  // 函数调用 错误
			break;
	}
	return 0;
}

//-------计 算 预加速度 -----------
//F32 GetpreAcc(F32 workacc,int bLine,int bMuti)
//{
//	F32 acctest;
//	F32 acc;
//	if(bLine) 	{ acctest = 800.0/Precision; acc = workacc*0.7; }	// 0.8 让匀速 时间 长点. 需 以 2 倍计算.  限 试 运动  加速度, 0.8G
//	else 		{ acctest = 600.0/Precision; acc = workacc*0.707; }	// 算.  限 试 运动  加速度, 0.3G
//	if(bMuti == MUTI) { acctest *= 2.0;} // muti  需 以 2 倍计
//	acctest = min(acctest,acc); // 试商 距离用, 已双倍
//	return acctest;
//}

//F32 GetpreAcc_Muti(F32 workacc,int bLine)
//{
//	return GetpreAcc(workacc,bLine,MUTI);
//}

int MotionCodeVelChk(kMotionCode *pM,int cnt) // 计� MotionCode 点速度
{
	int i;
	for(i=0;i<cnt;i++)
	{
		if(pM[i].vt < STARTVEL)	{
			ESTOP0;	//出错
			return FUNCCALLERROR;
		}
	}
	return SUCCEED;
}
int Motionrem_S_Chk(kMotionCode *pM,int cnt) // 计� MotionCode 点速度
{
	int i;
	for(i=0;i<cnt-1;i++)
	{
		if(pM[i].Expand <= pM[i].Sxy) {	ESTOP0;	 return TRUE; }//出错
	}
	return FALSE;
}
int Motionangle_Chk(kMotionCode *pM,int cnt) // 计� MotionCode 点速度
{
	int i;
	for(i=0;i<cnt;i++)
	{
		if(pM[i].LineType == MUTILINE || pM[i].LineType == SINGLELINE)
		 	if(pM[i].angle != 0.0) { ESTOP0; return TRUE; }
	}
	return FALSE;
}

F32 GetPathSall(kMotionCode *pM,int cnt)
{
	int i;
	F32 Sall = 0.0;
	for(i=0;i<cnt;i++)
	{
		Sall += pM[i].Sxy;
	}
	return Sall;
}
F32 DistributePath_remS(kMotionCode *pM,int cnt)
{
	int i;
	F32 Sallx;
	F32 lastSxy = 0.0;
	F32 Sall = GetPathSall(pM,cnt);
	Sallx = Sall;
	for(i=0; i< cnt; i++)  
	{
		Sall -= lastSxy; // 减上段
		pM[i].Expand = Sall; // 保存 s_rem 的值
		lastSxy = pM[i].Sxy;
	}
	return Sallx;
}

void SetpMYunVel(kMotionCode *pM,F32 vt) // 匀 速 设 速度
{	
	if(!GetBitValue((U16*)&pM->bVelCtr,SACC_ADD_BITNO) && !GetBitValue((U16*)&pM->bVelCtr,TACC_ADD_BITNO)) pM->start_v0 = vt;	// 无加 匀速值
	if(!GetBitValue((U16*)&pM->bVelCtr,SACC_DEC_BITNO) && !GetBitValue((U16*)&pM->bVelCtr,TACC_DEC_BITNO)) pM->endVt = vt;	// 无减 匀速值
}
//重 新 计   Motion Code
//void pathReCalculateVel(kMotionCodeQueue *pMQ) // 暂停用 . 需分兼容模式与 多段模式 两种。 重新计算速度 , 必须是 Motion Code
//{
//	kMotionCode *pM,*pM1;
//	F32 workacc;
//	int len;
//
//	//-----------初 ----------------------
//	if(pMQ->MotionCodeHead == pMQ->MotionCodeNo )  return;	// 无数据 则不需要重新 计算 速度
//	pM = &pMQ->pMotionCode[pMQ->MotionCodeHead]; // 直接使用
//	if(!IsLinePoint(pM))	return; // 非线 点 则 不需要 重算速度
//	pM = &pMQ->pMotionCode[pMQ->MotionCodeHead]; //取数
//	if(pMQ->bCompatible)  ESTOP0;	// 可能出错
////路径
//	//------取  线 点的个数, 抬刀指令不算 ,  抬刀点 为曲   --------------
//	len = 0;
//	pM1 = pM;
//	do  //计算 线点个数 , 从 [2] 开始计算 , 需得知 单?或 多点
//	{
//		if(!IsLinePoint(pM1)) break; // 非线点 则终止
//		len++;
//		pM1++;
//	}while(pM1 != &pMQ->pMotionCode[pMQ->MotionCodeNo]);
//
//	//-------pM,cnt,workacc,realS,bRecal----------------
//	workacc = pMQ->pauseacc;
//
//	//-------- 单 线  运 动  ---------------------------
//	if(len <=1 ) //仅 一 条 线
//	{
//		if(pM->LineType == MUTIARC || pM->LineType == MUTILINE || pM->LineType == SINGLEARC || pM->LineType == SINGLELINE ) // 线
//		{ //PathSaccFlagSet_Add  DispatchSacc_Muti
//			ReCalculateVel_Pause(pM,len,workacc);  // 重算 速度
//		}
//		return;
//	}
//
//	//----------多线段  , 非 6 轴运动, 冲孔 以 空走速度运动  -------------------------------
//	ReCalculateVel_Pause(pM,len,workacc);  //
//
//}


//------断点保?-----------------------
extern struct SaccProfile PauseSacc;
//void pathPausePointSave(const MotionCoor *pCoor) // 曲径 暂停保存, 若路径 完成, 则 产生错误,  进入死锁,
//{
//	//int BladeNum;
//	F32	Smax;
//	I32 anglet;
//	kMotionCodeQueue *pMQ = &MotionCode; // PausePointSave 暂停 保存 必须是 Motion Code
//	kMotionCode *pM1 = 0;
//	kMotionCode *pM  = &pMQ->pMotionCode[pMQ->MotionCodeHead];
//	int cmd = pM->LineType;
//	int Spx = pM->SpNum;
//
//	//------------ROTATE 需 CAN 同步 --------------
//	//if(bRomteSynCutting)  { pMQ->bNeedCanSyn = 1;	} // bRomteSynCutting
//	//else					pMQ->bNeedCanSyn = 0;
//
//	//-----绝晕置------------75683,6924---
////	PauseSacc.bPause = 0;	// 清除暂停, 为下次准备
//	PausePoint.absx = Absx;
//	PausePoint.absy = Absy;
//	PausePoint.absz = Absz;
//	PausePoint.absu = Absu;
//	PausePoint.absv = Absv;
//	PausePoint.absw = Absw;
////	PausePoint.PausCMD = RemainderCMD;	//保
// 	PausePoint.PauseSpNum = CurrentSPx; // 若 采 用 PauseSp; 刚 换 刀 时 则 ?错,CurrentSPx 与 PauseSp 不 一 致   //刀号
//	PausePoint.PauseDownGrade = CurrentDownGrade;
//
//	//------ 路径保存 无直线 ----------
//	PausePoint.pausepoint.LineType = NOLINEARC;	//数据
//
//	//---------- 检测 出错则死锁 -----------
//	if(pMQ->MotionCodeNo == pMQ->MotionCodeHead) // 结束 则 锁住
//	{
//		ssprintf("\n pathMotion Err!");
//		ESTOP0;	//ErrorTrap(FUNCCALLERROR);      // 死锁
//	}
//	//----- 4 新加命令 断点处理 ----------
//	//BladeNum = GetBladeNum(pM->SpNum);
//	switch(cmd)  // 冲孔只有 线转 与 落刀
//	{
//		//----- 直接删除 ----------
//		case NODATA:	// pathPausePointSave 无数据
//		case TRANSMATER: // pathPausePointSave送料
//		//	if(MachineModel != PK2_MACHINE) // PK2 不删除
//				pMQ->MotionCodeHead++;	// 删除 磨刀 , 抬刀
//			break;
//		//------ 删除 后 ??加入 换刀 -----------
//		case WAITDELAY:	//延迟(再生曲线尾使用)
////		case MODAOCMD:	// pathPausePointSave 磨刀  删除
////		case ALLPENUP:	//pathPausePointSave 抬所有刀 删除
//		case LINEPENUP:	// pathPausePointSave 抬 刀 删除
//			pMQ->MotionCodeHead++;	// 删除 磨刀 , 抬刀
//			HeadInsertSpChgSocket(pMQ,Spx); // 首 加入换刀
//			break;
//		// --------- 保持原 态  ------------------
////		case SPCHGHEAD:	// pathPausePointSave 换
////			break;
//		//--------- 前 加入 换刀 -----------------
//		//case FILECANSYN: // Can 同步 SAVE，  加入 换刀, 并转换为 COORCANSYN
//		//	pM->LineType = COORCANSYN;	// 转换 为 座标同步
//		//	pM->xe = Absx;
//		//	pM->ye = Absy;
//		//	pM->vt = 0.0;
//		//	pM->acc = 0.0;
//		//	pM->anglet = Absz;
//		//case COORCANSYN:	// 座标同步， 只加入换刀
////		case SWEEPBLADEHEAD:// pathPausePointSave 换刀具 (铣刀) AutoSweepBlade
////		case LINEROTATE://pathPausePointSave 绝 对 ,  对正方向, 抬刀转, 转 向 使 用 绝 对 标  , 转 刀 + 落  过 切 量
////		case CUTADJUSTHIGH: //pathPausePointSave 对刀 前需加 入换
////			HeadInsertSpChgSocket(pMQ,Spx); // 首 加入换刀
////			break;
//		//--------前加 旋转 到位, 换刀  -----
//		case LINEPENDOWN: //pathPausePointSave 落 刀
//			// 方向 到位
//			anglet = Absz;
//			pM1 = HeadInsertLineRotate(pMQ,Spx,Absx-OffsetX,Absy-OffsetY,anglet,1.0);// 方向 到位
//
//			// 加入 刀 切换
//			HeadInsertSpChgSocket(pMQ,Spx); // 首 加入换刀
//			break;
//
//	//----- 计算 断点起点, 重新计算速度, 前加 落刀,  旋转 到位, 换刀  --------
//		case  SINGLELINE :	//单线段,已定义
//		case  MUTILINE	:	//多线段,已定义
//		case  SINGLEARC :	//单圆弧
//		case  MUTIARC	:	// pathPausePointSave 多圆弧
////		case  LINE3MOVE	:	//3轴
//			//------ 重置 Expand ( rem_S), pM->Sxy ，Dz 等------------
//			pM1 = pathPauseLineSave(pMQ,pCoor); // 保存断点，重新计算 pM->Sxy,pM->Expand 无断点时 会删除 该点. 保存 起点 , 冲孔 无线移动, 有则出错 死锁
//			//----------剩余长度 为 0 则 删除该点  ---------
//		 	if(cmd == SINGLELINE || cmd == MUTILINE){
//		 		if(pM1->angle != 0.0) {ESTOP0; pM1->angle = 0.0; }
//			}
//			Smax = GetpMSmax(pM1,pMQ->Expand); // 以 angle == 0.0 区分 线与弧,  以 是否能 建 弧 区分 线与 弧.  取总长度,
//			if(Smax == 0.0)	{ // 距离为 0 则 删除
//				pMQ->MotionCodeHead++;
//				pM1++;
//				pM++;
//			}
//			//------ 无数据 则转出口 --------
//			if(pMQ->MotionCodeNo == pMQ->MotionCodeHead )  break; // 不需检测. 无 path 或无 断点 则  直接退出
//
//			//---有数据 则 重新计算速度, 重置 vmax, --------
//			pathReCalculateVel(pMQ);	// 暂停 后 重新 , 冲孔 无线移动, 有则出错 死锁
//			//---- 计算 图 文 刀方向 -------
//			anglet = Absz;
//			// 前 加 落 刀,
//			pM = HeadInsertPenDown(pMQ,Spx);
//			pM->anglet = anglet;	//设定方向 pps
//			// 前 加 对准方向 （若斜刀 , 需 计算 刀 落下前 位置 )
//			if(CurrentDownGrade != 2) // 已同步, 使用正确   刀未落 到底. 当前解码, 不可能有 刀未落
//			{
//				ssprintf("\nPenUnDown_ERR."); // 刀落下 错误
//				ESTOP0;	DebugTrap(FUNCCALLERROR,0);	// 锁住
//			}
//			// 斜刀 在 落到 底 前 才需提前 让出位置 ( 斜刀 )
//			pM = HeadInsertLineRotate(pMQ,Spx,Absx-OffsetX,Absy-OffsetY,anglet,1.0);
//			// 加入 刀 切换
//			HeadInsertSpChgSocket(pMQ,Spx); // 首 加入换刀
//			break;
//
//		default: // 不认吨噶� 锁住
//			ssprintf("\nunKnow Err!");
//			ESTOP0;	DebugTrap(FUNCCALLERROR,0);      // 死锁
//			break;
//	}
//}
extern I32 ConvertAbsxToMachinePoint(int absx); // 还原 Absx 为 裁床的位置值，返回还原前的值
//void pathPausePointSave(const MotionCoor *pCoor) // 曲径 暂停保存, 若路径 完成, 则 产生错误,  进入死锁,
//{
//	I32 absx_old;
//	CPU_SR_ALLOC();
//	DisableInterrupt;
//	absx_old = ConvertAbsxToMachinePoint(); // 修改Absx 为 床体的位置值
//	EnableInterrupt;
//	pathPausePointSave_A(pCoor);
//	DisableInterrupt;
//	Absx = absx_old ; // 还原 为实际值
//	EnableInterrupt;
//}

int IsCoorData(kMotionCode *pM)  // 返回 的 pm->xe,ye,anglet 为最终座标 pps
{
	
	switch(pM->LineType)  // xe,ye,anglet  
	{
		case LINEROTATE:
		case SINGLELINE: //IsLinePoint 单直线运动 使用绝对座标, 走过, 方向不对
		case MUTILINE:	//多线段
//		case LINE3MOVE:	  //纯 3 轴 运 动 , 所 有 值 为 相 对 量
		case SINGLEARC: //单圆弧运动
		case MUTIARC:	//IsCoorData 多圆弧
			return 1;
		default:  // 函数调用 错误
			break;
	}
	return 0;
}

kMotionCode * FetchTailPosCoor(kMotionCodeQueue *pMQ) // 找到 尾座标点, xe,ye,anglet为终点
{
	int i;
	kMotionCode * pM = 0;
	//---------- 检测 出错则死锁 -----------
	//if(pMQ->MotionCodeNo == pMQ->MotionCodeHead)  return pM;	// 无则返回, 不保存
	//---------- 保存 座标 ----------
	for(i = pMQ->MotionCodeNo-1; i >= 1; i--) //pMQ->MotionCodeHead;
	{
		pM = & pMQ->pMotionCode[i];
		if(IsCoorData(pM)) return pM;	// 提取并 保存 座标志
	}
		 pM = 0;
	return pM;	// 未找到
}




//------断点数据检测--------------------
//bool PausPointChk(void)
//{
//	bool bPoint;
//	//判断是否卸系?
//	bPoint = 0;
//	if(PausePoint.pausepoint.LineType != NOLINEARC)	bPoint = 1;
//	return bPoint;
//}
//-----保存当前的 sp, bladeno,index 等--------
//断点恢复用
void SaveCurrentBlade(void)
{
	PausePoint.PauseSpNum  = CurrentSPx; 			//鼻皊p号,用于继切割
	PausePoint.PauseDownGrade = CurrentDownGrade;
}

//use in abs coor for start point 
BOOL PunchPathError() //冲孔曲线
{
	//---- 出 错 显 示 -------------------
	ESTOP0;	// 仿真用
	printf("\n Err:Use curve for punch ");
	ShowMessageTip("Punch format err ",SECONDSHOW);	//第2
	ShowMessageTip("Press CANCEL key ",THIRDSHOW);	//3 行
	return PUNCHFORMATERROR;	
}
int  CalVmax_bySmax_v0vend(F32 v0vend,F32 Smax,F32 vmax,F32 acc,F32 *oacc,F32 *ovel) // 计算 SaccTacc 在 acc,v0vend 加到的最高速度 ，v0,vend 相差  > 200 则出错
{
	F32 vt; //vmax_max;;
	F32 dvel;
	F32 acc1;

	acc1 	= min(GetMaxaccByVtV0_Limit(v0vend,   vmax),acc); 		//laser  15M  最大 加速度
	if(acc1 < MINACC)  { ESTOP0; acc1 = MINACC;}
	*oacc 	= acc1;
	vt  	= GetSaccVt_Mix(acc1,Smax/2.0,v0vend,INCVELOCITY,TACCMODE); //Tacc 加到的最高速度
	dvel 	= vt - v0vend;
	if(dvel < 200.0)	return 1; // 返回 匀速， 中间 不 加速

	//---- 双 加 速 ----------
	*ovel = FtoINT(min(vmax,vt)); //  加减 带
	*oacc = acc1;
	return 2;		// 返回 中间 加速
}

int GetAccMaxvByMint_limit(F32 s,F32 acc,F32 vvmax,F32 *pacc,F32 *pvel) // v0 从0开始。只计算DriverMinT*2 限止的速度 。  Mtui 专用  返回 匀速 YUNVELOCITY 或 加速标志 INCVELOCITY ,pacc,pvel 不需初始化. vmax 为限速. t>MINT 只对 xy 计算 accxy, 不高度与旋转. 因为 高度与旋转 大得多
{
	//int bSingleMove;
	F32 maxvel,Acc;
	//ESTOP0;
	F32 minVel = TiDu_Vt.StartVel;

	minVel = max(minVel,MINVEL);
	//--------超 短 距离  处理 ---------------
	if(*pacc < 10000)  *pacc = 10000;
	if(s<=20.0){  // 匀速  2ms
		*pacc = acc;	// 10k
		maxvel = s/0.0001;
		*pvel = min(vvmax,maxvel);
		return YUNVELOCITY; // 返回 匀速
	}
	//----- 响应时间 2ms ------------
	maxvel = s/2.0/0.0001;	//preCalVmax_Mint(s); // 从0速计算。  只计算DriverMinT*2 限止的速度 。 中间加速， 2---可以，1--不行
	*pvel = min(vvmax,maxvel);
	Acc = GetMaxaccByVtV0_Limit( *pvel,STARTVEL); //15M, laser   由 F<8M,T>10ms 推出
	*pacc = min(Acc,acc);
	return INCVELOCITY;

}

int GetAccMaxvByMint_limit_TiDu(F32 Sxy,const TiDuVar_vel *pTidu,TiDuVar_vel *OTidu) // v0 从0开始。只计算DriverMinT*2 限止的速度 。  Mtui 专用  返回 匀速 YUNVELOCITY 或 加速标志 INCVELOCITY ,pacc,pvel 不需初始化. vmax 为限速. t>MINT 只对 xy 计算 accxy, 不高度与旋转. 因为 高度与旋转 大得多
{
	//int bSingleMove;
	//F32 maxvel,Acc;
	//F32 minVel;
	F32 Smin,maxvel,maxvel_bak;
	int bChg = 0;

	//F32 T1,T2,Tall;

	// a = (vt*vt)/1.27s   CalCulateAcc_Sacc(F32 s,F32 vt,F32 v0)  //laser chg. Global. 计算 acc. 可 改 vt
	// s = (vt*vt)/1.27a   GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0)
	// GetSaccVt(F32 acc,U32 Sadd,F32 v0,bool bDec)
	//--------------------------------
	*OTidu = *pTidu;

	//--------- 计算 加速 曲线 ------------
	//  T = dvt/(2/pi *a) = dvt/0.6366a   GetSACC_T(F64 acc,F32 v0,F32 vt)
	//----- 最高速 计算  --- 匀速 也适用 -------
	Smin = (*pTidu).EndDistance + (*pTidu).StartDistance;
	if(Smin > 200)	Smin += 100;
	else			Smin *= 1.5;
	if(Sxy >= Smin  || Smin==0.0)		maxvel = (*pTidu).maxVel;					// 距离够则  最大速度不变
	else								{
		maxvel = sqrt(Sxy/Smin) * (*pTidu).maxVel ;	// 不够则重新 计算
		bChg = 1;
	}
	//-------根据首尾速度限止 最高速度   -------------------------
	maxvel_bak = maxvel;
	if(maxvel_bak < (*OTidu).StartVel)  { maxvel = (*OTidu).StartVel;	(*OTidu).StartDistance = 0.0; bChg = 1;} // 最大速度 不能 小于首 速度
	if(maxvel_bak < (*OTidu).EndVel)	{ maxvel_bak = (*OTidu).EndVel;	(*OTidu).EndDistance = 0,0; bChg = 1;}	// 最大速度 不能 小于尾 速度
	maxvel = max(maxvel,maxvel_bak); // 取首尾速度 的大值
	//------ 设定 最高速度 --------------
	(*OTidu).maxVel  = maxvel;

	//------ 重新定 首尾距离 -----------
	if(bChg){
		(*OTidu).StartDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc1,(*OTidu).maxVel,(*OTidu).StartVel );
		//(*OTidu).T1 			= GetSACC_T((*OTidu).acc1,(*OTidu).StartVel,(*OTidu).maxVel);
		(*OTidu).EndDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc2,(*OTidu).maxVel,(*OTidu).EndVel );
		//(*OTidu).T2 			= GetSACC_T((*OTidu).acc2,(*OTidu).EndVel,(*OTidu).maxVel);
	}


	//----- 根据距离  设定 首尾速度 -----匀速 也适用---------------
	if((*OTidu).StartDistance == 0.0)  	(*OTidu).StartVel 	= maxvel; // 起始为 0, 直接为 最高速度
	if((*OTidu).EndDistance == 0.0)  	(*OTidu).EndVel 	= maxvel; // 尾速度为 0, 直接为 最高速度

	//------- 计算 T1,T2 --------匀速 也适用---------------
	(*OTidu).T1 			= GetTACC_T((*OTidu).acc1,(*OTidu).StartVel,(*OTidu).maxVel);
	(*OTidu).T2 			= GetTACC_T((*OTidu).acc2,(*OTidu).EndVel,(*OTidu).maxVel);

	//----- 根据时间 长短 确定 是否 直接跳 到最高速度 ---200us-------------
	if((*OTidu).T1 < 0.0002 || (*OTidu).acc1 > 1000000000L){
		(*OTidu).StartDistance = 0.0;
		(*OTidu).T1 = 0.0;
		(*OTidu).StartVel = maxvel;
	}
	if((*OTidu).T2 < 0.0002 || (*OTidu).acc2 > 1000000000L){
		(*OTidu).EndDistance = 0.0;
		(*OTidu).T2 = 0.0;
		(*OTidu).EndVel = maxvel;
	}

	//------ 根据 首尾长度 确定是否 为匀速 -----------------
	if((*OTidu).StartDistance ==0.0 && (*OTidu).EndDistance == 0.0){
		(*OTidu).bYun			= 1;
		return YUNVELOCITY; // 返回 匀速
	}


	//-----------------找出匀速 段 ---------------------------
	if((*OTidu).StartDistance ==0.0 && (*OTidu).EndDistance == 0.0){
		(*OTidu).bYun			= 1;
		return YUNVELOCITY; // 返回 匀速
	}

	//------------- 非匀速 -------------------
	return INCVELOCITY;
}

//{
//	//----- 最高速 计算  ----------
//	Smin = (*pTidu).EndDistance + (*pTidu).StartDistance;
//	Smin *= 1.5;
//	if(Sxy >= Smin)	{
//		maxvel = (*pTidu).maxVel;
//	}
//	else
//	{
//		// 若 (*OTidu).EndDistance == 0 ; (*OTidu).StartDistance == 0 表示 匀速， 只认 vmax, 其它 无效
//		maxvel = sqrt(Sxy/Smin) * (*pTidu).maxVel ;
//		if(maxvel < (*OTidu).StartVel)  maxvel = (*OTidu).StartVel;
//		if(maxvel < (*OTidu).EndVel)	maxvel = (*OTidu).EndVel;
//		(*OTidu).maxVel = maxvel;
//	}
//
//	// -----  首速 --StartDistance---T1, T1 < 100us 则采用 直接跳转 或匀速-
//	// s = (vt*vt)/1.27a   GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0)
//	(*OTidu).StartDistance 	= GetGlobalSaccDistanceByV((*OTidu).acc1,(*OTidu).maxVel,(*OTidu).StartVel );
//	(*OTidu).T1 			= GetSACC_T((*OTidu).acc1,(*OTidu).StartVel,(*OTidu).maxVel);
//	if((*OTidu).T1 < 0.0001) { // 100us  起跳与最高速同， 跳变 T
//		(*OTidu).StartDistance 	= 0;
//		(*OTidu).StartVel 		= maxvel;
//		(*OTidu).T1				= 0.0;
//	}
//
//	//--- 尾 速 -----EndDistance-T2,T2 < 100us 则采用 直接跳转 或匀速 -----
//	(*OTidu).EndDistance 	= GetGlobalSaccDistanceByV((*OTidu).acc2,(*OTidu).maxVel,(*OTidu).EndVel );
//	(*OTidu).T2 			= GetSACC_T((*OTidu).acc2,(*OTidu).EndVel,(*OTidu).maxVel);
//	if((*OTidu).T2 < 0.0001) { //100us 尾 速  与最高速同 ， 跳变
//		(*OTidu).EndDistance 	= 0;
//		(*OTidu).EndVel 		= maxvel;
//		(*OTidu).T2				= 0.0;
//	}
//	if(((*OTidu).T1 < 0.0001) && ((*OTidu).T2 < 0.0001))
//			(*OTidu).bYun	= 1;
//	return INCVELOCITY;
//}

//int GetAccMaxvByMint_limit_TiDu(F32 Sxy,TiDuVar_vel *pTidu,TiDuVar_vel *OTidu)
int CalculateAccandVmax_sigle_Mix(F32 Smax,F32 Maxvel,F32 workacc,F32 *oacc,F32 *ovel) // 由 0 速 算 最高 速度 ， 由 Mint 限速，
{
	int bYun,bUsed;
	F32 acc = workacc,vmax=Maxvel;
	//ESTOP0;
	bYun = GetAccMaxvByMint_limit(Smax,workacc,Maxvel,&acc,&vmax); // 从 0 速计算。 只计算DriverMinT*2 限止的速度 。  Mtui 专用  返回 匀速 YUNVELOCITY 或 加速标志 INCVELOCITY ,
	if(!bYun) {
		bUsed = CalVmax_bySmax_v0vend(STARTVEL,Smax,vmax,acc,oacc,ovel); // 根据  acc,v0vend,Smax 计算 能加到的 Vmax
		if(bUsed == 1)  return YUNVELOCITY;
		else			return 0;	// 返回 加速
	}else{ *oacc = acc; *ovel = vmax; }
	return YUNVELOCITY;	// 返回 匀速
}

//int CalculateAccandVmax_sigle_TiDu(F32 Sxy,const TiDuVar_vel *pTidu,TiDuVar_vel *OTidu) // 由 0 速 算 最高 速度 ， 由 Mint 限速，
//{
//	int bYun = GetAccMaxvByMint_limit_TiDu(Sxy,pTidu,OTidu);
//	return bYun;
//}


//-------  旋转  到位 速度 -------------------
//void CalRollVelandAcc(F32 dx,F32 dy,F32 dz,F32 *pvel,F32 *pacc) //GetRollAccandVel
//{
//	//-------------------定 vel, acc 合速度 ------------------------------
//	F32 Sxy,Sxyz;
//	F32 dzXvel,dzXvelvel,xyXvel,xyXvelvel;
//	F32 sumSquare;
//	F32 vhe,Acche;
//	F32 dzXacc,dzXaccacc,xyXacc,xyXaccacc;
//	F32 mainsxy,savexy,xhysumsquare,xyVhe,bbi;
//
//	if(fabs(dx)<1.0 && fabs(dy) < 1.0 && fabs(dz) < 1.0 ) { *pacc = MachineEmpty_acc; *pvel = MachineUnCutting_Vel; return;}// 无值  不提速
//	//----- z 轴 ----------
//	Sxy = 	GetDistanceXY(dx,dy);
//	Sxyz =  GetDistanceXYZ(dx,dy,dz/KDZ);
//	dzXvel = dz/KDZ * MachineRollVel/KDZ;
//	dzXvelvel = dzXvel*dzXvel;
//	//----- x he y 提 速  -----------
//	mainsxy = max(fabs(dx),fabs(dy));
//	savexy  = min(fabs(dx),fabs(dy));
//	if(mainsxy >= 1.0)	bbi = (savexy/mainsxy);
//	else				bbi = 0.0;
//	xhysumsquare = 1.0 + bbi*bbi;
//	xyVhe = FtoINT(sqrt(xhysumsquare)*MachineUnCutting_Vel);
//	//ESTOP0;
//	//----- xy -----------
//	xyXvel = Sxy*xyVhe;
//	xyXvelvel = xyXvel *xyXvel;
//	sumSquare = dzXvelvel + xyXvelvel;
//	//------- 合成 ----------
//	// vhe*Sxyz = sqrt( SumSquare );
//	vhe	= FtoINT(sqrt( sumSquare )/Sxyz);
//
//	//----- z 轴 ----------
//	dzXacc = dz/KDZ * MachineRollacc;
//	dzXaccacc = dzXacc*dzXacc;
//	//----- xy -----------
//	xyXacc = Sxy*MachineEmpting_acc;
//	xyXaccacc = xyXacc *xyXacc;
//	sumSquare = dzXaccacc + xyXaccacc;
//	//------- 合成 ----------
//	// Acche*Sxyz = sqrt( SumSquare );
//	Acche	= FtoINT(sqrt( sumSquare )/Sxyz);
//	if(Acche < 100.0)  { ESTOP0; Acche = 100.0; }
//
//	//---------- 限止 ------------
//	CalculateAccandVmax_sigle_Mix(Sxyz,vhe,Acche,pacc,pvel);	// 由 0 加到  最高 速度Vx ， GetDriverS_maxvacc_20ms(&vhe,&Acche,Sxyz);	// 定 vel,acc
//
//	// *pvel = vhe;
//	// *pacc = Acche;
//}



//----------------------------------------------


/*
F32 GetMachineModelCurveAcc(int bRollAcc)	//pps 取 机 型 曲 线 大 加 速 度
{
	F32 gradeno;
	F32 rollacc;
	switch(MachineModel)
	{
		case GLK_MACHINE:	//
			gradeno = 500.0/Precision;	//0.25G;  // 0.05G ~ 0.2G
			rollacc = 300.0/Precision;
			break;
		case SC_MACHINE:
			gradeno = 600.0/Precision;	//0.3G;
			rollacc = 400.0/Precision;
			break;
		case SC_TMACHINE:	//
			gradeno = 800.0/Precision;	//0.4G;
			rollacc = 600.0/Precision;
			break;
		case PK2_MACHINE:
			gradeno = 1000.0/Precision;	//0.5 G;
			rollacc = 600.0/Precision;
			break;
		case BK_MACHINE:
		case BKM_MACHINE:
		case SK_MACHINE:
		case TK_MACHINE:
			gradeno = 1200.0/Precision;	//0.6 G;
			rollacc = 700.0/Precision;  // 0.7G
			break;

		default:
//		case MANUALMODEL_MACHINE:
			gradeno = 600.0/Precision;	//0.6G;
			rollacc = 300.0/Precision;  // 0.7G
			break;
	}
	if(bRollAcc)	return rollacc;
	else			return gradeno;
}
*/


//------------- 送数并运动 ----------------
U16 pathnRet = 0xFF;
void MotionQueueRun() // 启动 新 path 运动
{
	//int nRet;
	U16 os_err;
	kMotionCode *pMotion;//kMotionCodeQueue tmp;
	CPU_SR_ALLOC();

	if(hMotionCode.pauseacc > 150000000.0 || hMotionCode.pauseacc < 1000.0) ESTOP0;
	DisableInterrupt;
	pMotion = MotionCode.pMotionCode; //tmp = MotionCode;		// 交换
	MotionCode = hMotionCode; // 交换
	hMotionCode.pMotionCode = pMotion; // hMotionCode.MotionCodeHead , MotionCodeNo 清 0
	hMotionCode.MotionCodeHead = hMotionCode.MotionCodeNo = 0;	// 清 0; 保险
	hMotionCode.CmdType = 0;	// 清除 函数命令 类型
	hMotionCode.HpglFunc = 0;	// 清除 函数 体 变量
	hMotionCode.pauseacc =750000.0;
	EnableInterrupt;

	//------数据头 加入 换刀指令 --------
	//if(!MotionCode.CmdType && MotionCode.pMotionCode[MotionCode.MotionCodeHead].LineType != SPCHGHEAD )// 加入 刀 切换
	//	HeadInsertSpChgSocket(&MotionCode,MotionCode.pMotionCode[MotionCode.MotionCodeHead].SpNum); // 首 加入换刀
	//------------------------------
	os_err = CreatePathMove(&pathnRet,PATHMOTIONPRIO);  // 启动 PathMove_path3_A 线程 , 运动返回值 在 pathnRet 中
	if(os_err != OS_ERR_NONE){
		OSprintf("\nCreatPath:",os_err); // 显示 出错码
		//ESTOP0;	//ErrorTrap(FUNCCALLERROR);	// 有未知错误, 锁住
	}

}

//---------------------------------------
//  曲线 运动 线程
// 用途: 提高 运动 解码快速响应
//----------------------------------------
void PathMotionEnCode(void *pdata)  //CreatePathMove,  MotionQueueRun 线程.  接口 PathMove_path3  函数 10 级 PATHMOTIONPRIO
{
	INT8U os_err;
	int nRet;
	CPU_SR_ALLOC();
	
	if(!pdata) goto MotionEndloop; // 无任务

	if(pdata == &pathnRet)	//解码运动
	{
		if(*(unsigned int *)pdata != 0xFF)
		{
			ESTOP0;	// 调用 用
			*(unsigned int *)pdata = 0xFF;	// 初始为 0xFF , 表示 未有返回 结果
		}
		// 运动 解码, 完成后删除
		nRet = PathMove_path3_A(); // 会自动 断点 数据
		DisableInterrupt;
		if(MotionCode.MotionCodeHead == MotionCode.MotionCodeNo)  {  //已 空 则清 空
			MotionCode.MotionCodeHead = MotionCode.MotionCodeNo= 0;	// 清 0; 保险
			MotionCode.CmdType = 0;	// 清除 函数命令 类型
			MotionCode.HpglFunc = 0;	// 清除 函数 体 变量
			MotionCode.pauseacc =150000000.0;
		}else if(nRet == SUCCEED) { ESTOP0; }  // 成功但 数据未完成则出错。
		*(unsigned int *)pdata = nRet;
		if(MotionCode.pauseacc > 150000000.0 || MotionCode.pauseacc < 200.0) ESTOP0;
		EnableInterrupt;
	}

MotionEndloop:	// 退出
	//------ 删除 自  ----------
	os_err = OSTaskDel(OS_PRIO_SELF);	// 完成 或 退出 后 则 删除 本线程
	if(os_err != OS_ERR_NONE)
	{
		OSprintf("\nDelPath:",os_err);
	} 
}

void WakeUpMainSuspSelf(int nRet)//唤醒  主 线程, 挂 起自己 .  文件切割 下一步 文件切割 下一步
{
	INT8U os_err;


	//--------- 设定 返回 ?-------------
	OSTaskRegSet(HPGLENCODEPRIO,0,nRet,&os_err); // 璩踔� SUCCEED
	if(os_err != OS_ERR_NONE)
	{
		OSprintf("\nSetRet:",os_err);
	} 

	//--------- 唤 main --------
	os_err = OSTaskResume(MAINAPPPRIO);	// 唤醒  主 线程
	if(os_err != OS_ERR_NONE)	// || os_err == OS_ERR_TASK_NOT_SUSPENDED
	{
		OSprintf("\nResumMain:",os_err);
	} 
	//----- 挂起 自己 ----------
	os_err = OSTaskSuspend(HPGLENCODEPRIO);	//OS_PRIO_SELF 挂 起自己
	if(os_err != OS_ERR_NONE)
	{
		OSprintf("\nSuspHpgl:",os_err);
	} 	

}

void HpglEncode_TSK(void *pdata)  // 线程  由 StartHpglEncode 建立 或 唤醒. File Cutting 文件切割 线程
{
	//INT8U os_err;
	int nRet;
	
	do{
		OSTimeDly(2);	// 先等待, 让建立者准备就绪
		nRet = Motion_HpglEncode();	//FileCutting();
		if(pdata)
			*(int *)pdata = nRet;	// 赋  值
		//--- 函数返回 , 切割完成 或取消 -------
		DELAY_US(10000);	// 等 10ms , 防止 main 未挂起.
		WakeUpMainSuspSelf(nRet); //HpglEncode_TSK 唤醒  主 线程, 挂 起自己 .  文件切割 下一步 文件切割 下一步

	}while(1);
}

//------------------
int IsPathFinish(kMotionCodeQueue *pMQ)  // 检测 队列  是否完成
{
	if(pMQ->MotionCodeHead >= pMQ->MotionCodeHead)  return 1;
	else											return 0;
}


int WaitPathFinish() // 调用前 需保证 MotionCode.pauseacc 正确。 只返回 SUCCEED .等待运动结束
{
	CPU_INT08U os_err;
	//int bHalt;
	int nRet = SUCCEED;
	CPU_SR_ALLOC();

	//-------------------------
	kMotionCodeQueue *pMQ = &MotionCode;
	DisableInterrupt;
	nRet = pathnRet;
	EnableInterrupt;
	if(nRet == 0xFF) // 从未启动 则启动
		ChkMotionandStart();	// 重新 启动 线程

	//------ 检测 运动 线程 是否 存在 -------------
pathstartloop:
	do{
		os_err = OSTaskDelReq(PATHMOTIONPRIO);	// 检测 路径 运动线 程 是否结束
		if(os_err != OS_ERR_NONE && os_err != OS_ERR_TASK_NOT_EXIST) // 出错 则锁 住
		{
			ssprintf("\n DelRep Err ");
			ESTOP0;	//ErrorTrap(FUNCCALLERROR); // 调用 出错, 表示 有 未知 错误, 锁住
		} 
		OSTimeDly(1);	// 等待 4ms
	}while(os_err != OS_ERR_TASK_NOT_EXIST); // 直到线程  删除
	//------ 检测 上次 运动 线程 返回 结果-------------
	DisableInterrupt;
	nRet = pathnRet;
	pathnRet = 0xFF;	// 清除为 未使用
	EnableInterrupt;
	//bHalt = (nRet == SUCCEED && m_Pause);	// 成功后需暂停
	if(nRet != SUCCEED )
	{ 
		//------ RANGE OVER DEBUG -------------------
		if(nRet ==  DSPRANGEOVER) // 超范围 显示 , 调用 用
			printfRangeOverData(pMQ->pMotionCode[pMQ->MotionCodeHead-1].xe/Filefactor ,pMQ->pMotionCode[pMQ->MotionCodeHead-1].ye/Filefactor);   // 显 示 超 范 围 点 及 范 围
		//-------唤醒  主 线程, 挂 起自己(HpglEncode_TSK) .--------
		WakeUpMainSuspSelf(nRet);//WaitPathFinish 唤醒  主 线程, 挂 起自己(HpglEncode_TSK) .
		//--- 重新 启动 运动线  程 -------
		ChkMotionandStart();	//  启动 运动 线程
		//--- 转 程序 首 --------
		goto pathstartloop;  // 只运动 Motion Code
	}
	else // 成功
	{
		if(m_Pause) // 程序到此 说明 暂停 有错误. 在此 纠PauseSacc. 有暂停 ,运 动 成功, 但 需暂停 - 唤醒  主 线程, 挂 起自己-
		{
			//------- 成功 改 暂停 ------------
			DisableInterrupt;
			if(PauseSacc.bPause )	
			{ PauseSacc.bPause = 0; PauseSacc.bUsed = 0;	}
			EnableInterrupt;
			ssprintf(" PathSucced_Chg_PAUSE ");									  
			WakeUpMainSuspSelf(PAUSE);//WaitPathFinish 唤醒  主 线程, 挂 起自己(HpglEncode_TSK) .
			
		}
	}
	//------- 出错 陷阱 ---------
	if(!IsPathFinish(pMQ))	// 上次 运动未完成 出错
	{
		ESTOP0;	//ErrorTrap(FUNCCALLERROR); // 调用 出? 表示 有 未知 错误, 锁住
		WakeUpMainSuspSelf(FUNCCALLERROR); }
	//----- 清除 Motion Code -----------
	clearMotionCode(pMQ); // WaitPathFinish 清数据

	return nRet;
}

int HpglCmdPauseCut()	// hpgl 文件 命令 暂停 切割
{
	CPU_SR_ALLOC();
	int nRet = SUCCEED;
	
	DisableInterrupt;
	m_Pause = 1;	// 设为暂�
	EnableInterrupt;
	//---- 等待 Motion Code 结 束 -------
	nRet = WaitPathFinish(); // 只返回 SUCCEED .等待运动结束 , 并 休眠

	return nRet;
}



BOOL PathMove_path3(int bSaveTailCoor,int bMkDelay) // 一定返回 SUCCEED;	//等待 上次 完成, 交换 Motion Code,hMotion Code 地址, 清空 hMotion Code
{
	kMotionCode *pM;
	kMotionCodeQueue *pMQ = &hMotionCode;

	pMQ->LinelaserPara = laserPara; // 保存 当前 激光 梯度

	//-----尾座标处理 --SaveTailPosCoor-----
	pM = FetchTailPosCoor(pMQ); // 找到 尾座标点, xe,ye,anglet为终点
	if(bSaveTailCoor){   // 需 保存 尾 座标， 只有需要保持尾标志的才是线运动，才有必要需要延迟
		if(pM !=(kMotionCode *)0 )
			SaveLastEndCoor(pM->xe,pM->ye,pM->anglet); //
	}
	//bNoUpOverCut = 0;	//  清 0;
	//-----------------------
	WaitPathFinish(); // 等待 运动 结束
	//------ 启动   , 下次调用 PathMove_path3 时才   -------------
	if(bMkDelay) // 需标刻延迟
	{
		U32 delayus = CombinData(&m_Para.ExpandPara[29],3);
		InsertMkDelay(pMQ,delayus);
	}
	MotionQueueRun(); // 启动 新 path  pathnRet

	return SUCCEED;
}

void ChkMotionandStart() // 检测 运动 线程, 若已关闭则启动
{
	CPU_INT08U os_err;
	int bStart = 0;
	//OSSchedLock();
	if(OSTaskDelReq(PATHMOTIONPRIO) == OS_ERR_TASK_NOT_EXIST) 	// 运动线 程 结束 则启动
		bStart = 1; // 
	//OSSchedUnlock();
	if(bStart){
		//if(MotionCode.pauseacc > 150000000.0 || MotionCode.pauseacc < 200.0) ESTOP0;
		os_err = CreatePathMove(&pathnRet,PATHMOTIONPRIO);  // 启动 PathMove_path3_A 线程 , 运动返回值 在 pathnRet 中
		if(os_err != OS_ERR_NONE){
			OSprintf("\nCreatPath:",os_err); // 显示 出错码
			//ESTOP0;	//ErrorTrap(FUNCCALLERROR);	// 有未知错误, 锁住
		}
	}
}



//--------------------------------------
void IniMotionCoor(MotionCoor *ptar)
{
	ptar->used 				= 0;	// 未使用
	ptar->tarx 				= Absx_val;
	ptar->tary 				= Absy;
	ptar->tarz 				= Absz;
	ptar->taru 				= Absu;
	ptar->tarv 				= Absv;
	ptar->tarw 				= Absw;
	ptar->currXunHangPPs_bak = currXunHangPPs;
}

void SetMotionCoor(MotionCoor *ptar,const kMotionCode *pM)  // 保存绝对座标,  暂停用
{
	ptar->used 					= 1;	// 未使用
	ptar->tarx 					= pM->xe;
	ptar->tary 					= pM->ye;
	ptar->tarz 					= Absz + pM->Dz;
	ptar->taru 					= 0.0; //Absu + pM->Du;
	ptar->tarv 					= 0.0; //Absv + pM->Dv;
	ptar->tarw 					= 0.0; //Absw + pM->Dw;
	ptar->currXunHangPPs_bak 	= currXunHangPPs;
	ptar->Expand 				= pM->Expand;
	ptar->acc 					= pM->acc;
}


//extern void AbsuDebug(); // 高度 检测 debug
//换刀或换刀座需对好偏角及位置
//调用前,需 vel, acc 需已设定好 , 否则运动出错
//需定好 dx,dy,dz,Dz,Expand, Dz已包含补偿角
//pPauseP 返回 暂 停 时 的 断 点
//需要 对正方向,落 刀 等 , 否则动作不
//int bEnToggle = 1; 	// 允许 交替
int motionhead_bak = 0; // for debug
extern int bPathMove;
extern void ClearWangZhenFlag();
BOOL PathMove_path3_A() // MotionQueueRun 以 Motion Code 为处理 点. 大 >3 为曲线
{
	int iReturn; // 
	volatile kMotionCode* pM; // *startpM;
	volatile kMotionCodeQueue *pMQ = &MotionCode; // PathMove_path3_A 运动处理 必须是 Motion Code
	int bDir,bMuti;
	F32 pauseacc;
	//------ 萃 橹用 ---------
	MotionCoor tar;
	F32 Expand = pMQ->Expand; // 加速度模长倍数

	//------------------------------------
	IniMotionCoor(&tar);  //  只影响 u,v,w 轴
	pauseacc = pMQ->pauseacc;
	if(pMQ->bCompatible)	bMuti = COMPATIBLE;	// 兼容方式
	else					bMuti = MUTI;
	//if(!pMQ->CmdType)  ESTOP0;
	//----------------------------------------------------
	if(pathnRet != 0xFF)
	{
		ESTOP0;	// 调用 用
	}
	GlobalPathSaccClear();	// 清除 pathsacc
	//-----------------------------------------
	if(pMQ->MotionCodeNo <= pMQ->MotionCodeHead) {
		//WaitFpgaQueue64(0); // 清除 等队列 64 命令，写 FPGA
		return SUCCEED;
	}
	//if(pauseacc > 500000.0 || pauseacc < 2000.0 )	ESTOP0;
	pM = (volatile kMotionCode*)&pMQ->pMotionCode[pMQ->MotionCodeHead]; // 取 数 据
	bDir = pMQ->bDir;
	//-------------- 能 切 割 吗  ----------------------------
	motionhead_bak = pMQ->MotionCodeHead;
	iReturn = IsAbleToCut(pMQ->pMotionCode[1].SpNum);		// 有机头, 需要检测复  , 无机头则 不报警 , 能切割吗
	if(iReturn != SUCCEED)  { 
		printf("Can't cut;\n"); 
		//WaitFpgaQueue64(0); // 清除 等队列 64 命令，写 FPGA
		return iReturn;
	}
	//---- 需 暂 停 吗 ------------------------
	if(m_Pause)  iReturn = PAUSE;		// 不能返回 暂停(因为 能死锁 ) 曲线运动未开始 , 检测
	else		 iReturn = SUCCEED;
	if(iReturn != SUCCEED) 
	{
		//WaitFpgaQueue64(0); // 清除 等队列 64 命令，写 FPGA
		return PAUSE;
	}

	//---------- 绿  -------------
	SetGreenFlash(20,100);	// 绿灯闪

	//------------- 运 动 --------------------
	bPathMove = 1;	// 路径运动 开始
	pM = (volatile kMotionCode*)&pMQ->pMotionCode[pMQ->MotionCodeHead]; // 取 数 据
	do
	{	
		SetMotionCoor(&tar,( kMotionCode*)pM);   //  只影响 z,u,v,w 轴 保存绝对座标,  暂停用
		if(pMQ->CmdType){ // 功能 命令, 只有 激光点射
			//ESTOP0;
			if(pMQ->HpglFunc)
				iReturn = pMQ->HpglFunc(( kMotionCode*)pM); // 命令 函数
			else
				iReturn = SUCCEED;
		}else{ //队列 命令， 运动命令
			if(pMQ->bNoRangerChk == 2)  SetNoChkRangeOver(( kMotionCode*)pM); // 设 不检测 范围 标志
			iReturn = SiglePathMove(pM,bDir,Expand,pauseacc,bMuti,((pMQ->MotionCodeHead+1) == pMQ->MotionCodeNo));	//   pPauseP 返回 暂 停 时 的 断 ?
		}
		pM = (volatile kMotionCode*)&pMQ->pMotionCode[++pMQ->MotionCodeHead]; 	// 数 据  &pMQ->pMotionCode[pMQ->MotionCodeHead]
		if(iReturn != SUCCEED) 
		{ ssprintf("\n path3_Ret=%d",iReturn); goto OutLoop;}

	}while(pMQ->MotionCodeHead != pMQ->MotionCodeNo);	
	goto OutLoop_succeed;
	//-----出 --------------------------------
OutLoop:  // 非正常 出 口
	bPathMove = 0;		// 路径运动结束
	pM--; // 回到正大执行的 曲线段
	pMQ->MotionCodeHead--; //  恢 复 序号
	//-- 保存断点 ------
//	pathPausePointSave(&tar); //  只影响 z,u,v,w 轴 PathMove_path3_A 保存到 Motion Code 中. 只用到 pauseP中 bAxis6 标志量,6 轴 arc6To) . 保 存 ??座 标 及 未 ?成 的 线 段 -----
	//------ 退出 --------
OutLoop_succeed:
	//---------  清除 -------------------------
	ClearWangZhenFlag(); // 清除需要完整性 标志
	//------ 其它 ---------------
	bPathMove = 0;		// 路径运动结束
	ClrAlarmFlash();	// 绿常亮
	//WaitFpgaQueue64(0); // 清除 等队列 64 命令，写 FPGA

	return iReturn;
}



//--------------------------------------
//以线型初始
// sp, acc , vel 
void IniMotionByline(kMotionCode *pM,F32 acc,int Spx, float Expand)
{
	pM->LineType = NODATA;
	pM->SpNum = Spx;
	pM->FunFlag = 0;	//m_Para.bSacc;
	pM->bVelCtr = 0;	// 不控制速度
	pM->acc = acc;
	pM->Expand = Expand;
	pM->laserPwr = 0.0;
	//pM->Dv = 0.0;
	//pM->Dw = 0.0;	// added by wuyj 2019.2.28
	pM->thisVt = 0.0;
	pM->endVt = 0.0;      
}

void IniMotionBylineA(kMotionCode *pM,pArcPathToCode pL)
{
	IniMotionByline(pM,pL->acc,pL->SpNum,1.0);
}

F32 GetArcAngle(F32 x0,F32 y0,F32 xe,F32 ye,F32 r) // 求圆心角
{
	float p,q,bi;		//m,n,p,q means see 《求圆心.doc》
	float lenlen;
	float sinb;
	float bu,angle;
	float pp,qq;

	//--------------------------------------
	//弦长/2
	//m  = (float)(xe + x0)/2.0;
	//n  = (float)(ye + y0)/2.0;
	p = (xe - x0)/2.0;
	q = (ye - y0)/2.0;
	pp = p*p;
	qq = q*q;
	lenlen = pp + qq; //len平方
	bi = sqrt(lenlen);  //弦长/2
	if(bi < 1.0)	return 0.0;	// 弦长 < 1.0 , 太短则 返回 失败

	//----- 此运算 由 GetArc 参考 得 ------
	sinb = bi/r;  // 正
	bu = asin(sinb);	// 求 半 角
	angle = bu * 2.0;

	return angle;

}


//------根据两点,圆心角笤不?-----
//已验证
//angle 不能为 0
//0--- 失 ?, 1--- ?功 .
// x0,y0,xe,ye 标 ?座 标 系
bool GetArc(ArcPos *parc,I32 x0,I32 y0,I32 xe,I32 ye,F64 angle) // angle 圆心角 , 有 正 负
{
	F64 m,n,p,q;		//m,n,p,q means see 《求圆心.doc》
	F64 lenlen;
	F64 max_r;
	F64 sinb;
	F64 u,absu,bu;
	F64 centerx,centery;
	F64 r1;
	F64 pp,qq;
	F64 tanb;
	I32 dx,dy;

	//------ 圆心角 ---------
	u = angle; 
	absu = fabs(u);
	if(absu < 0.0009)	return 0;	// 0.057 度,   , 非弧 , 直线段
	//--------------------------------------
	//弦长/2
	m  = (float)(xe + x0)/2.0;
	n  = (float)(ye + y0)/2.0;
	p = (xe - x0)/2.0;
	q = (ye - y0)/2.0;
	pp = p*p;
	qq = q*q;
	lenlen = pp + qq; //len平方
	parc->bi = sqrt(lenlen);  //弦长/2
	if(parc->bi < 1.0)	return 0;	// 弦长 < 1.0 , 太?返回 失败

	//校
	u = angle; 
	absu = fabs(u); 
	while(absu > (2.0*PI)) absu -= 2.0*PI;  //Tudu<2PI,保证不  <2PI
	if(u > 0.0) 	angle = absu;  // 还原符号
	else			angle = -absu;
	bu = u/2.0;	// bu = angle/2.0 
	parc->angle = angle;

	sinb = sin(bu); // bu = angle/2.0
	parc->r = fabs(parc->bi/sinb); //借用了bi内存
	//-------- 曲率 判断 > 30 位则  非 弧,防止计算误差  ---------------
	max_r = parc->r/absu;
	if(max_r > MAXARC_BBI)  { return 0; } // 曲率太小， 非弧，返回不成功
	//----Get circle center point 圆 ---------------
	//计算方法见《 .doc》len*len= p*p+q*q; r*r/(len*len) = 1/(sinb*sinb)
	//temp = ctg(a)
	//if(bArc) 	max_r = MAXARC_R;	// 2^31
	//else		
	max_r = MAXARC_R;
	if(parc->r > max_r) 	//计 u = 0或 PI 情况
	{
		return 0;	//返回0
	}
	else
	{
		tanb = tan(bu);  //bu ==0或 PI 有问题,当bu= +-PI/2.0时无问题, bu = angle/2.0
	}
	centerx = FtoINT(m - q/tanb);  //圆心
	centery = FtoINT(n + p/tanb);
	//---------save arc------------
	parc->x0 = (x0 - centerx);
	parc->y0 = (y0 - centery);
	//parc->xe = xe - centerx;
	//parc->ye = ye - centery;
	// 角 度 放 在  数 , 防 误 差
	parc->angle0 = GetCutDirectionA(parc->x0,parc->y0,0); //法线角
	parc->anglet = parc->angle0 + angle;
	if((parc->anglet - parc->angle0) == 0.0) return 0;	//返回0
	dx = xe - x0; //parc->x0 = FtoINT(parc->x0);
	dy = ye - y0; //parc->y0 = FtoINT(parc->y0);
	parc->xe = parc->x0 + dx;//FtoINT(parc->xe); //
	parc->ye = parc->y0 + dy;//FtoINT(parc->ye);
	parc->bi = 1.0;
	//parc->Expand = Expand;
	//----重算parc->r, 防计算误差-----------
	//r1 = 	(F32)(parc->x0) * (F32)(parc->x0);
	//temp = 	(F32)(parc->y0) * (F32)(parc->y0);
	//r1 += temp;
	//r1 = sqrt(r1);
	r1 = GetDistanceXY(parc->x0,parc->y0);
	parc->r = r1;
	//----------计算最大 X 座标 ，送料用---use bi----
	parc->bi 		= centerx ; //pps 	//取最大值 , 送料 及 范围检测用
	parc->Expand 	= centery;	//pps 借用
	parc->angle = angle;	// 圆心角
	return 1;  //返
}
//---- vt --> T 分 4 段, 0~0.1,0.1~0.5,0.5~1,1~1.5--------
// 1 段: T=T0max+(vt-0)/0.1*AccK0    0.1m/s T1max = T0max + 0.1/0.1*AccK0 = T0max + K0, 	   AccK0 = 0.07
// 2 段: T=T1max+(vt-0.1)/0.1*AccK1  0.5m/s T2max = T1max + (0.5-0.1)/0.1*AccK1 = T1max+0.056  AccK1 = 0.017
// 3 段: T=T2max+(vt-0.5)/0.1*AccK2  1.0m/s T3max = T2max + (1.0-0.5)/0.1*AccK2 = T2max + 0.05  AccK2 = 0.008
// 4 段: T=T3max+(vt-1.0)/0.1*AccK3  1.5m/s T4max = T3max + (1.5-1.0)/0.1*AccK3=T3max+0.015 	AccK3 = 0.005
//F32 T0max,T1max,T2max,T3max,T4max,T5max;
//F32 T1vel,T2vel,T3vel,T4vel,T5vel;
//F32 AccK0,AccK1,AccK2,AccK3,AccK4,AccK5;
//#define T1VEL	0.09F
//#define T2VEL	0.15F
//#define T3VEL	0.19F
//#define T4VEL	0.26F
//#define T5VEL	0.35F
typedef struct _AccCtr {
	F32 AccK0;
	F32 AccK1;
	F32 AccK2;
	F32 AccK3;
	F32 AccK4;
	F32 AccK5;
	F32 T1vel;
	F32 T2vel;
	F32 T3vel;
	F32 T4vel;
	F32 T5vel;
	F32 t0max;
}MachineAccCtr,*pMachineAccCtr;

//void IniT123max(F32 acck0,F32 acck1,F32 acck2,F32 acck3,F32 acck4,F32 acck5,F32 t1vel,F32 t2vel,F32 t3vel,F32 t4vel,F32 t5vel,F32 t0max)
MachineAccCtr MotionAccCtr;
//void IniT123max(const MachineAccCtr *pAcc)
//{
//	MotionAccCtr = *pAcc;
//	T0max = pAcc->t0max;	//S
//	T1max = T0max+ pAcc->T1vel/0.1* pAcc->AccK0;
//	T2max = T1max+ (pAcc->T2vel- pAcc->T1vel)/0.1* pAcc->AccK1;
//	T3max = T2max+ (pAcc->T3vel- pAcc->T2vel)/0.1* pAcc->AccK2;
//	T4max = T3max+ (pAcc->T4vel- pAcc->T3vel)/0.1* pAcc->AccK3;
//	T5max = T4max+ (pAcc->T5vel- pAcc->T4vel)/0.1* pAcc->AccK4;
//}

//--------------------- 取 机型 允许 的 角度 变化  加速度 --------
int LineMode = LINELARGET;
int GetBKMachineModel() // 取 BK 分 型 号
{			
	if(	SpecialPara.MachineName[0] == 'B' &&
		SpecialPara.MachineName[1] == 'K' )
	{
		if(SpecialPara.MachineName[2] == '2') return 2;
		if(SpecialPara.MachineName[2] == '3') return 3;
		if(SpecialPara.MachineName[2] == '4') return 4;
		if(SpecialPara.MachineName[2] == 'L') return 5;

		return 0; // BKL
	}
	return 0x0FF;
}

int GetGLKMachineModel() // 取 GLK,GLSA,GLSC 分 型 号
{
	if(	SpecialPara.MachineName[0] == 'G' &&
		SpecialPara.MachineName[1] == 'L' )
	{
		if(SpecialPara.MachineName[2] == 'S')
		{
			if(SpecialPara.MachineName[3] == 'C') 	return 3;	// GLSC
			return 2; // GLSA
		}

		return 1; // GLK
	}
	return 1;  // GLK
}


#define BK2T0MAX 0.030F //30ms
#define BK3T0MAX 0.040F //40ms
#define BK4T0MAX 0.020F //20ms
//                      		 acck0,acck1,acck2,acck3,acck4, acck5, t1vel,t2vel,t3vel,t4vel,t5vel
//const MachineAccCtr BK2AccCtr = {0.07F,0.04F,0.08F,0.01F,0.02F, 0.006F,0.09F,0.15F,0.19F,0.26F,0.35F,BK2T0MAX};
//const MachineAccCtr BK3AccCtr = {0.05F,0.06F,0.03F,0.015F,0.007F, 0.004F, 0.04F,0.11F,0.19F,0.35F,0.60F,BK3T0MAX};
//const MachineAccCtr BK4AccCtr = {0.05F,0.06F,0.03F,0.015F,0.007F, 0.004F, 0.04F,0.11F,0.19F,0.35F,0.60F,BK3T0MAX};
//void IniMachineAcc()
//{
//	//F32 acck0,acck1,acck2,acck3,acck4,acck5,t0max,t1vel,t2vel,t3vel,t4vel,t5vel;
//	const MachineAccCtr *PA;
//	int bkmode;
//
//	//-------BK2 -------------
//	PA = &BK2AccCtr;
//	//---- 由机型初始化 Acck0,1,2,3,4 -----
//	switch(MachineModel)
//	{
//		case TK_MACHINE:
//			break;
//		case BK_MACHINE:
//		case PK2_MACHINE:
//		case BKM_MACHINE:
////		case MANUALMODEL_MACHINE:
//			PA = &BK2AccCtr;
//			bkmode = GetBKMachineModel();// 取 BK 分 型 号
//			if(bkmode == 3)			PA = &BK3AccCtr;  // BK3 机器 重
//			else if(bkmode == 4)	PA = &BK4AccCtr;  // BK4
//
//			break;
//		case SK_MACHINE:
//		case SC_TMACHINE:
//			break;
//		//case EK_MACHINE:
//		case SC_MACHINE:
//		case GLK_MACHINE:
//		default:
//			break;
//	}
//	//---------------------------
//	//acck0 = PA[0]; //0.07;	//S
//	//acck1 = PA[1]; //0.04;	//S
//	//acck2 = PA[2]; //0.08;	//S
//	//acck3 = PA[3]; //0.01;	//S
//	//acck4 = PA[4]; //0.02;	//S
//	//acck5 = PA[5]; //0.006;	//S
//	//t1vel = PA[6]; //T1VEL;
//	//t2vel = PA[7]; //T2VEL;
//	//t3vel = PA[8]; ///T3VEL;
//	//t4vel = PA[9]; //T4VEL;
//	//t5vel = PA[10]; //T5VEL;
//	//t0max = PA[11]; //T0; 0.030;	//S
//
//	//IniT123max(PA);	//(PA[0],PA[1],PA[2],PA[3],PA[4],PA[5],PA[6],PA[7],PA[8],PA[9],PA[01],PA[11]);
//}



//extern F32 XBurstVel_vmax,YBurstVel_vmax,ZBurstVel_vmax;
F32 XBurstVel_vmax = 30000.0;
F32 YBurstVel_vmax = 30000.0;
F32 ZBurstVel_vmax = 30000.0;

F32 GetangleVel_byNextAngle(F32 dtangle,F32 v0) // dtangle 弧度
{
	F32 vt;
	F32 ddanglet;
	F32 absdtangle;
	F32 angleErr = 0.05; // 3 度角全速
	F32 dcos;

	if(v0 < MINVEL)  v0 = MINVEL;

	absdtangle = fabs(dtangle);
	if(absdtangle <= angleErr) {
		absdtangle = 0.0;
		vt = MachineMaxVel; // 5M
		return vt;
	}

	ddanglet = absdtangle - angleErr;
	if(ddanglet >= 1.5)  { // 大于 90 度 ， 设置最小限止速度
		vt = v0; //STARTVEL;
	}else{
		dcos = fabs(cos(ddanglet));
		vt  = XBurstVel_vmax/(1.0f-dcos);
		if(vt < v0)  vt = v0;
	}

//	ddanglet *= 1.5;  // 24 度时 速度 下降到 1 半, 36 度 归 0
//	if(ddanglet >= 1.5)  { // 大于 90 度 ， 设置最小限止速度
//		vt = v0; //STARTVEL;
//	}else{
//		vt = MachineMaxVel*0.5 * cos(ddanglet); // 以 12m/s 计算
//		if(vt < v0)  vt = v0;
//	}
	return vt;
}

//F32 GetangleVel_byNextAngle(F32 *pthissin,F32 *pthiscos,F32 nextAngle,F32 angleErr,F32 *pv2) // Vthis 无用.  pM->Dz 为差角, 弧度
//{
//	F32 nextsin,nextcos;
//	F32 dsin, dcos;
//	F32 velbyx,velbyy;
//	F32 vt;
//	F32 vhe;
//	F32 angle;
//
//	//---------------------
//	angleErr = fabs(angleErr);
//	nextAngle = fabs(nextAngle);
//	if(nextAngle > angleErr ) {
//		angle = nextAngle - angleErr;
//	}
//	else	angle = 0.01;
//	if(angle < 0.01) angle = 0.01;
//	//---------------------------------
//	sincos(angle,&nextsin,&nextcos);
//	dsin = fabs(nextsin); // - *pthissin);
//	dcos = fabs(nextcos); // - *pthiscos);
//	//if(dsin > angleErr)	dsin -= angleErr;
//	//else				dsin = 0.0;
//	//if(dcos > angleErr)	dcos -= angleErr;
//	//else				dcos = 0.0;
//	if(dsin < 0.0001)	dsin = 0.0001;
//	if(dcos < 0.0001)	dcos = 0.0001;
//
//	//------- XY 突变 限止 速度 ----------
//	vhe  = XBurstVel_vmax/(1.0f-dcos);
//	//velbyy	= YBurstVel_vmax/dsin;
//	*pv2	= vhe; //min(velbyx,velbyy);
//	*pthissin = nextsin;
//	*pthiscos = nextcos;
//	vt = *pv2;	// 以 nextAngle 定 本点 角速度
//	return vt;
//
//}



F32 GetpMangleVel_byNextpM(kMotionCode *pM,kMotionCode *nextpM,F32 v0,F32 *BrushAngle) // BrushAngle 突变角(弧度） ，Vthis 无用.  pM->Dz 为差角, 弧度
{
	F32 vt;
	F32 anglet,nextangle0;
	F32 dtangle;


	//---------使用 nextpM  Dz 计 pM 速度  ------------
//	Sxy = nextpM->Sxy;	//GetDistanceXY(pM->xe-pM->x0,pM->ye-pM->y0); // pps
//	Sxy *= Precision;	// pps->mm
//	angleErr = 0.04/Sxy;	// 0.04mm 误差角 需减掉
//	if(angleErr < 0.01)  angleErr = 0.01; // 0.57 度 可 忽略
//	if(angleErr > 0.1)	 angleErr = 0.1;	// 最大 0.1
//	angleErr = 0.08; // 5 度角全速
	//------- bbi 线 方向 角 --------------
	anglet = pM->bbi;
	nextangle0 = nextpM->bbi;
	if(nextpM->LineType == MUTIARC || nextpM->LineType == SINGLEARC)
		nextangle0 -= nextpM->angle;		// 除去圆心角, 算 起始角

	dtangle = nextangle0 - anglet; // 突变角 值
	vt = GetangleVel_byNextAngle(dtangle,v0);
	*BrushAngle = fabs(dtangle);//if(fabs(dtangle) >= 0.61)  pM->

	return vt;
}

F32 GetpMangleVel_byDtangle(F32 anglet0,kMotionCode *nextpM) // Vthis 无用.  pM->Dz 为差角, 弧度
{
	F32 vt;
//	F32 Sxy,angleErr;
//	F32 angle;

	F32 dtangle,angleErr ;
	F32 decvel,minvel ;


	//-------- 差角 5 度 ------------
	angleErr = 0.08; // 5 度角全速
	//------- bbi 线 方向 角 --------------
	dtangle = nextpM->bbi - nextpM->angle - anglet0;
	dtangle = fabs(dtangle);
	//------ 减误差值 --------------
	if(dtangle > angleErr) 	dtangle -= angleErr;
	else					dtangle = 0.0;

	//------- 速度分为 20 等级 ,  最大值  MachineCutting_Vel--------
	minvel = MachineCutting_Vel /20.0; //
	decvel = MachineCutting_Vel * dtangle/0.026;
	if(minvel < STARTVEL)  minvel = STARTVEL;

	//-------- 计算最大速度 ---------
	vt = MachineCutting_Vel - decvel;
	vt = max(vt,minvel); // 限最小值




	return vt;
}

//{
//	sincos(angle,&nextsin,&nextcos);
//	dsin = fabs(nextsin - *pthissin);
//	dcos = fabs(nextcos - *pthiscos);
//	if(dsin > angleErr)	dsin -= angleErr;
//	else				dsin = 0.0;
//	if(dcos > angleErr)	dcos -= angleErr;
//	else				dcos = 0.0;
//	if(dsin < 0.0001)	dsin = 0.0001;
//	if(dcos < 0.0001)	dcos = 0.0001;
//
//	//------- XY 突变 限止 速度 ----------
//#define XBURSTVEL	4000.0F
//#define YBURSTVEL	5000.0F
//	velbyx  = XBURSTVEL/dcos;
//	velbyy	= YBURSTVEL/dsin;
//	*pv2	= min(velbyx,velbyy);
//	// *pv2 = GetpMangleVel_B(thissin,thiscos,nextpM);
//	*pthissin = nextsin;
//	*pthiscos = nextcos;
//	vt = *pv2;	// 以 nextAngle 定 本点 角速度
//	return vt;
//}

// ---- 去掉 函数中的子程序调用 ---------
// anglet 为 绝 对 , ??的 目 标 角
kMotionCode * InsertLineRotate(kMotionCodeQueue *pMQ,pCutter2DPos p1,float anglet,float Expand) // 不需速度, 运动时才计算. 以 Absx,y 为 基 点
{
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	//-------------//-----------
	pM->LineType = LINEROTATE;	//对正  , 越?
	pM->v0 = STARTVEL;	//v0; 无用
	pM->vt = 100000.0;		//运动时才计算, 旋转速度

	pM->x0 = 0.0;	// 运动时计算 p0->LxPos;	    //pps
	pM->y0 = 0.0;	// 运动时计算 p0->LyPos;		//pps
	pM->xe = p1->LxPos ;	//0.0 ; //pps
	pM->ye = p1->LyPos ;	//0.0 ; //pps
	pM->anglet = anglet; //units:pps 目标角
	pM->angle = 0.0;	//units:《? 圆心角
	pM->Dz = 0.0;

	//----save-------pM与MotionCodeNo必胪奔?否则出?
	pM->Expand = Expand;
	pM++;
	pMQ->MotionCodeNo++; // 总对
	return pM;
}


//3 轴 运 动 , 全 相 对 量
//kMotionCode * InsertLine3Move(kMotionCodeQueue *pMQ,float v0,float vt,F32 dx,F32 dy,float dz,float Expand,F32 absx,F32 absy,F32 absz)
//{
//	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
//	//------------------------
//	pM->LineType = LINE3MOVE;	// 相 对 量
//	pM->v0 = v0;
//	pM->vt = vt;
//
//	pM->x0 = dx;	//0.0 ; //pps
//	pM->y0 = dy;	//0.0 ;	//pps
//	pM->xe = absx;	//0.0 ; //pps
//	pM->ye = absy;	//0.0 ; //pps
//	pM->anglet = absz; //units:pps 目标角
//	pM->angle = 0.0;	//units:弧度, 圆
//	pM->Dz = dz;
//
//	//----save-------pM与MotionCodeNo必须同时加,否则出错
//	pM->Expand = Expand;
//	pM++; 
//	pMQ->MotionCodeNo++;
//	return pM;
//}



//----------------------------------------------------
kMotionCode * InsertCmd(kMotionCodeQueue *pMQ, int Spx, int cmd)
{
	pMQ->pMotionCode[pMQ->MotionCodeNo].LineType = cmd;	//换刀
	pMQ->pMotionCode[pMQ->MotionCodeNo].SpNum = Spx;	//刀号
	//----save-------pM与MotionCodeNo必须同时加,否则出错
	pMQ->MotionCodeNo++;

	return &pMQ->pMotionCode[pMQ->MotionCodeNo]; // 返回 地址
}

//void SetMotionCmd(kMotionCode *pM,int Spx,int cmd)
//{
//	pM->LineType = cmd;	//换刀
//	pM->SpNum = Spx;	//刀号
//}

//kMotionCode * HeadInsertCmd(kMotionCodeQueue *pMQ, int Spx, int cmd)
//{
//	pMQ->MotionCodeHead--;
//	pMQ->pMotionCode[pMQ->MotionCodeHead].LineType = cmd;	//换刀
//	pMQ->pMotionCode[pMQ->MotionCodeHead].SpNum = Spx;	//刀号
//
//	return &pMQ->pMotionCode[pMQ->MotionCodeHead]; // 返回 地址
//}



//----------------------------------------------------
//插入落刀指令
kMotionCode * InsertPenDown(kMotionCodeQueue *pMQ,int Spx,unsigned long angletPPs)
{
	kMotionCode *pM = InsertCmd(pMQ,Spx,LINEPENDOWN);
	(pM-1)->anglet = angletPPs;
	return pM;
}

kMotionCode * InsertMkDelay(kMotionCodeQueue *pMQ,unsigned long Delayus)
{
	int Spx = pMQ->pMotionCode[pMQ->MotionCodeNo-1].SpNum;
	kMotionCode *pM = InsertCmd(pMQ,Spx,MARKDELAY_MK);  // 加入 标刻延迟 时间
	(pM-1)->anglet = Delayus;
	return pM;
}


//kMotionCode * InsertPenUp(kMotionCodeQueue *pMQ, int Spx,int bTop)
//{
//	kMotionCode *pM = InsertCmd(pMQ,Spx,LINEPENUP);
//	(pM-1)->bVelCtr = bTop; // 抬刀到顶标志
//	return pM;
//}

//kMotionCode * InsertSpPenUp(kMotionCodeQueue *pMQ,int Spx,int bTop)
//{
//	return InsertPenUp(pMQ,Spx,bTop);
//}

//kMotionCode *  InsertSpChgSocket(kMotionCodeQueue *pMQ, int Spx)  // 插入 换刀 指令
//{
//	return	InsertCmd(pMQ,Spx,SPCHGHEAD); // 插入 换刀 指令
//}

//kMotionCode *  InsertAllPenUp( kMotionCodeQueue *pMQ, int Spx) //插入 抬刀指令
//{
//	return InsertCmd(pMQ,Spx,ALLPENUP);//
//}

//kMotionCode *  InsertAutoAdjust( kMotionCodeQueue *pMQ, int Spx) //插入 自动 对刀 指令
//{
//	return InsertCmd(pMQ,Spx,CUTADJUSTHIGH);//
//}

//kMotionCode *  InsertAutoSweep( kMotionCodeQueue *pMQ, int Spx,int bladeid) //插入 自动 换刀  指令
//{
//	kMotionCode * pM = InsertCmd(pMQ,Spx,SWEEPBLADEHEAD);//
//	pM--;
//	pM->x0 = bladeid; 	// 刀?
//	pM->y0 = 0; 		// 步骤 记录
//	pM++;
//	return pM;
//}


//kMotionCode *  InsertTransMaterial( kMotionCodeQueue *pMQ, int Spx,
//			I32 AbsX,I32 distance,F32 Maxvel,F32 tms,int nCmd	) //插入 自动  送料 指令
//{
//	kMotionCode * pM = InsertCmd(pMQ,Spx,TRANSMATER);//
//	pM--;
//	pM->xe = AbsX; 			// 起点
//	pM->Sxy = distance; 	// 送料长度
//	pM->vt = Maxvel;		// 送料速度
//	pM->bbi = tms;			// 送料 时间 ms
//	pM->bVelCtr = nCmd;		//送料 中 IO 命令符
//	pM++;
//	return pM;
//}
//
//kMotionCode *  InsertMoDaotoPath(  kMotionCodeQueue *pMQ,F32 dx,F32 dy,F32 vel,F32 acc, int Spx)
//{
//	kMotionCode *pM = InsertCmd(pMQ,Spx,MODAOCMD);// 磨 ?
//	pM--;
//	//----save--- 保存 x,y,vt,acc 值---
//	pM->x0 = dx;	// 相对量
//	pM->y0 = dy;
//	pM->vt = vel;
//	pM->acc = acc;
//	//----save-------pM与MotionCodeNo必须同时加,否则出错---
//	pM++;
//	return pM;
//}
//----------在头插入 -----------

//kMotionCode *  HeadInsertPenUp( kMotionCodeQueue *pMQ, int Spx) // 在 头插入 抬刀指令
//{
//	return HeadInsertCmd(pMQ,Spx,ALLPENUP);
//}

//kMotionCode *  HeadInsertSpChgSocket(kMotionCodeQueue *pMQ, int Spx)  // 在头 插入 换刀 指令
//{
//	return HeadInsertCmd(pMQ,Spx,SPCHGHEAD);//换刀
//}
//kMotionCode * HeadInsertPenDown(kMotionCodeQueue *pMQ,int Spx)
//{
//	return HeadInsertCmd(pMQ,Spx,LINEPENDOWN);
//}

//kMotionCode * HeadInsertLineRotate(kMotionCodeQueue *pMQ,int Spx,I32 absx,I32 absy, F32 anglet,F32 Expand) // 不需速度, 运动时才计算. 以 Absx,y 为 基 点
//{
////	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
////	return pM; // pM 指向 刚 设置好的 地址
//	kMotionCode *pM = HeadInsertCmd(pMQ,Spx,LINEROTATE);
//	pM->v0 = STARTVEL;	//v0; 无用
//	pM->vt = 100000.0;		//运动时才计算, 旋转速度
//	pM->x0 = 0.0;	// 运动时计算 p0->LxPos;	    //pps
//	pM->y0 = 0.0;	// 运动时计算 p0->LyPos;		//pps
//	pM->xe = absx ;	 //pps
//	pM->ye = absy ;	 //pps
//	pM->anglet = anglet; //units:pps 目标角
//	pM->angle = 0.0;	//units:弧度, 圆心角
//	pM->Dz = 0.0;
//	//----save-------pM与MotionCodeNo必胪奔?否则出错
//	pM->Expand = Expand;
//	return pM; // pM 指向 刚 设置好的 地址
//}


//------------------------------
//int SpPenUptoPath( int Spx) // 只插入 hMotionCode, 并马上执行
//{
//	int nRet = SUCCEED;
//	//int BladeNum;
//	//--------------------------------------------
//	kMotionCodeQueue *pMQ = &hMotionCode; //OnlySpPenDown
//	assertEmpty(pMQ); // 空队列保证 , 并指针 清 0
//	pMQ->bDir = GetbDir(Spx);
//	//------------------刀具号 ---------------------------
//
//	InsertPenUp(pMQ,Spx,0); // 只抬刀到 中
//	//----------
//	pMQ->bCompatible = 0;	// 非 兼容方式
//	//pMQ->delayMode = 0;
//	//----- 计rem_S , 兼容时放在 next_S 中 ------
//	pMQ->pauseacc = 450000.0;	// 抬刀   暂停  加 速度 100k.
//	nRet = PathMove_path3(0); // 一定返回 SUCCEED; SpPenUptoPath
//	return nRet;
//}


//int OnlySpPenDown(int Spx) // 宦刀指令
//{
//	int nRet = SUCCEED;
//	//--------------------------------------------
//	kMotionCodeQueue *pMQ = &hMotionCode; //OnlySpPenDown
//	assertEmpty(pMQ); // 空队列保证 , 并指针 ?0
//	InsertPenDown(pMQ,Spx,Absz);  //平刀落刀
//	//----------
//	pMQ->bCompatible = 0;	// 非 兼容方式
//	//pMQ->delayMode = 0;
//	pMQ->pauseacc = 450000.0;	// 落刀  暂停  加 速度 100k.
//	nRet = PathMove_path3(0); // 一定返回 SUCCEED;SpPenDown
//	return nRet;
//}

//int laserShot(int Spx,int timeus) // 点射出光
//{
//	int nRet = SUCCEED;
//	//--------------------------------------------
//	kMotionCodeQueue *pMQ = &hMotionCode; //OnlySpPenDown
//	assertEmpty(pMQ); // 空队列保证 , 并指针 ?0
//	InsertPenDown(pMQ,Spx,Absz);  //平刀落刀
//	//----------
//	pMQ->bCompatible = 0;	// 非 兼容方式
//	pMQ->delayMode = 0;
//	pMQ->pauseacc = 450000.0;	// 落刀  暂停  加 速度 100k.
//	nRet = PathMove_path3(0); // 一定返回 SUCCEED;SpPenDown
//	return nRet;
//}


// ChangeSocketBySpx(Hpglpos.SpNum);
//int pathSpChgSocket(int Spx) // 只 换 刀指令
//{
//	int nRet = SUCCEED;
//	//--------------------------------------------
//	kMotionCodeQueue *pMQ = &hMotionCode; //pathSpChgSocket
//	assertEmpty(pMQ); // 空队列保证 , 并指针 清 0
//	InsertSpChgSocket(pMQ,Spx);  // 切�?
//	//----------
//	//ESTOP0;	// 需调试 debug
//	pMQ->bCompatible = 0;	// 非 兼容方式
//	pMQ->delayMode = 0;
//	pMQ->pauseacc = 100000.0;	// 换刀  暂停  加 速度 100k.
//	nRet = PathMove_path3(0); // 一定 SUCCEED; pathSpChgSocket 只返?SUCCEED
//	return nRet;
//}

kMotionCode * CpyToMotion(kMotionCodeQueue *pMQ,kMotionCode *pM)
{
	pMQ->pMotionCode[pMQ->MotionCodeNo] = *pM;
	return &pMQ->pMotionCode[pMQ->MotionCodeNo];
}

void SetHpglFunc(kMotionCodeQueue *pMQ,int hpglcmd,kMotionCode *pM) // 设置 Hpgl
{
	//-------插入-----------------------
	pMQ->CmdType = 1;	// 设为 功能 函数 执行
	if(pM)	CpyToMotion(pMQ,pM);	//  拷贝 参数 , 只内容 , 不增加
	InsertCmd(pMQ,0,hpglcmd);		// 插入 命令 , 增加 个数
	pMQ->HpglFunc = HpglFuncExecute;	// 插入 功能函数
}

int ExecuteHpglFunc(int hpglcmd,kMotionCode *pM) //只返回 SUCCEED 设置 Hpgl 解码功能函数
{
	//int nRet = SUCCEED;
	//--------------------------------SWEEPBLADEHEAD------------
	kMotionCodeQueue *pMQ = &hMotionCode; // SetHpglFunc
	assertEmpty(pMQ); // 空队列保证 , 并指针 清 0
	pMQ->bDir = 0; //GetbDir(Spx);	//取方向
	//-------- 插入 --------------------
	SetHpglFunc(pMQ,hpglcmd,pM); // 插入 命令 与参数
	
	//-------执行 ------自动  对刀 , 换刀 用到 ----------------
	//ESTOP0;	// 需调试
	pMQ->bCompatible = 0;	// 非 兼容方式
	pMQ->pauseacc = 450000.0;	// 功能  暂停  加 速度 450k.
	PathMove_path3(0,0); //只返回 SUCCEED,  必须为0，否则会重置 pMQ->delayMode. 一定返回 SUCCEED; ExcuteHpglFunc  只返回 SUCCEED

	return SUCCEED;
}

// AutoSweepBlade(Hpglpos.centerx,&Hpglpos.centery); 
//int HpglAutoSweep(int bladeid,int Spx) // 只 换 刀指令
//{
//	int nRet = SUCCEED;
//	kMotionCode md;
//
//	md.x0 = bladeid; 	// 刀片号
//	nRet = ExecuteHpglFunc(SWEEPBLADEHEAD,&md);	//插入指令 并执行, 0 表示 不需额外参数
//
//	return nRet;
//}



void GetOverdtPos(F32 overlen,F32 anglet,I32 *overx,I32 *overy)
{
	*overx = FtoINT(overlen*cos(anglet));
	*overy = FtoINT(overlen*sin(anglet));
}

BOOL LineToArcConvert(F32 arcs,F32 thisdtangle,F32 nextdtangle,F32 *pangle,F32 *pr)
{
	F32 angle;
	//F32 halfangle;
	F32 maxangle;	//最大圆心?
	//int bSameSign;	// 
	F32 absthisdtangle;


	//if(arcs > D200)				return FAILED;	//返回失败, > 20mm 则不转换 , 拆分 时会由于向心加速度 匏, 导致  俣炔痪?
	angle = min(fabs(thisdtangle), fabs(nextdtangle)) ; //thisdtangle;	// 圆心角 , 弧度   《?
	if(angle < 0.002)	 return FAILED;		// 圆心角太小

	//------ 2. --- 反向 > 20 度 不拟合, Dz 为本次变化角, 弧  ----------
	if(nextdtangle*thisdtangle <=0.0) return FAILED; // 反相 不拟合
	absthisdtangle = fabs(thisdtangle);
	if(absthisdtangle > 1.39)	return FAILED;	// >80 度, 变化  则 不拟合
	if(arcs < 150.0 )			return FAILED;	//150==0.9mm. <1mm==168. < 0.1mm==17 不拟合

	//-----3---0.1mm 精度  定 最 大 圆 心 角 maxangle ----------------------------
	// 公式：precision/(arcs/2.0) = tan(maxangle/2.0) ==> maxangle/2.0 = atan(2.0precision/arcs) ==> maxangle=2*atan(0.16/arcs);
	// 0.16mm=26.56pps
	maxangle = 2.0*atan(26.56/arcs); // maxangle = 4.0 * D013/arcs;	// > 0
	if( maxangle< 0.002)	return FAILED;	// 范围太小 0.1度 , 恍要拟合

	// ---4. 圆心角 < dtangle, < maxangle, < sumdtangle----------
	angle = min(maxangle,(angle*2.0-0.00003));
	//if(angle < 0.002)	 return FAILED;		// 圆心角太小

	//------- 定 半 径 , 并保存 ------------------------------
	//halfangle = angle/2.0;
	*pr = arcs/angle;	// 约等于 。  (arcs/2.0/halfangle);	// sin(halfangle)); //pps
	if(thisdtangle < 0.0)	angle = -angle;	// 定符号
	*pangle = angle;

	return SUCCEED;	//TRUE;
}



// 线段到圆
//nextdtangle 与下一线
//D013 ---> 0.13mm 的 pps, 最大?差 = 0.13/2 = 0.065mm
//BOOL pMToArcConvert(kMotionCode *pM,F32 thisdtangle,F32 nextdtangle)  // 修改 pM->angle,pM->bbi, LineType
//{
//	int nRet;
//	F32 arcs;
//	F32 thisangle,nextangle;
//
//	//-----------------------------------------
//	if(pM->bVelCtr == 10)			return FAILED;	// 刀眼  不修改为 弧
//	if(pM->LineType == MUTIARC)		return FAILED;	//不 返回 成功
//	//ESTOP0;  // DEBUGS
//	//------- 圆心角最大为 该 线 两端点的最小夹角值  --------
//	thisangle = thisdtangle; nextangle = nextdtangle; //thisdtangle;	// 圆心角 , 弧度   《?
//	if(fabs(thisangle) > 0.03 )  thisangle = thisdtangle/2.0;  // > 1.7 度 则拆分
//	if(fabs(nextangle) > 0.03 )  nextangle = nextdtangle/2.0;
//	arcs = pM->Sxy;
//	//if(arcs < minlen) arcs = minlen;  // 限最小弧长 , 因为是 拆分后的 点, 防 毛刺
//	nRet = LineToArcConvert(arcs,thisangle,nextangle,&pM->angle,&pM->r); // Change pM->angle,pM->r  4.5mm 弧长 表示 只允许 最多 7.639 ?残慕?
//	if(nRet == SUCCEED)
//	{
//		//ESTOP0;
//		pM->LineType = MUTIARC;		//LINETOARC;	// 设为 线转 弧
//		pM->bbi 	+= pM->angle/2.0;	// 终止角 , 以后统一计算
//		pM->Dz  	-= pM->angle/2.0;	// 不含圆心角的 夹角 （减小）
//		(pM+1)->Dz  -= pM->angle/2.0;	// 影响 下一条 ， 不影响 上一条
//	}
//	return nRet;
//
//}

BOOL HpglToArcConvert(	psHpglLine thispLine,F32 thisdtangle,F32 nextdtangle)  // 修改 angle,anglet,r, nCommandID
{
	int nRet;
	F32 arcs;
	F32 thisangle,nextangle;

	//-----------------------------------------
	if(thispLine->nCommandID != F_PD)		return FAILED;	//不 返回 成功 , 只转换  PD

	//------- 圆心角最大为 该 线 两端点的最小夹角值  --------
	thisangle = thisdtangle; nextangle = nextdtangle; //thisdtangle;	// 圆心角 , 弧度   《?
	if(fabs(thisangle) > 0.03 )  thisangle = thisdtangle/2.0;  // > 1.7 度 则拆分
	if(fabs(nextangle) > 0.03 )  nextangle = nextdtangle/2.0;
	arcs = thispLine->arcs;

	nRet = LineToArcConvert(arcs,thisangle,nextangle,&thispLine->angle,&thispLine->r); // Change pM->angle,pM->r  4.5mm 弧长 表示 只允许 最多 7.639 ?残慕?
	if(nRet == SUCCEED)  // 需修改 anglet
	{
		//ESTOP0;
		thispLine->nCommandID = F_AA;		//LINETOARC;	// 设为 线转 弧
		thispLine->anglet 	+= thispLine->angle/2.0;	// 终止角 , 以后统一计算
	}
	return nRet;

}



//取直线段转换为圆弧的最大误
//最大误差 = D013/2 PPS
//F32 GetMaxArcErr(void) //确定 Line to Arc 时 误差 值 D013,D200。 定精度
//{
//	F32 MaxError,sx;  // sx 计算 等效半径用
//	F32 bi = 0.06;
//	F32 MaxArclen = 8.0;
//	switch(CutPrecisionCtr)  // 确定 Line to Arc 时 误差 值 D013,D200。 定精度   MaxError  ,
//	{
//		case 0:		//高速
//			bi = 0.15;	//0.32;	//mm  //error = 0.16mm
//			MaxArclen = 20.0;	// 20 mm
//			sx = 3.0;	// 2mm
//			break;
//		case 1:		//强焖?标准2)
//			bi = 0.12;	//0.20;		//error = 0.09mm
//			MaxArclen = 13.0;	// 8 mm
//			sx = 2.7;	// 2mm
//			break;
//		case 2:		// 普通(标准1)
//			bi = 0.08;		//0.1mm error = 0.045mm
//			MaxArclen = 8.0;	// 8 mm
//			sx = 2.4;	// 2mm
//			break;
//		default:
//		case 3:		//精细(慢速)
//			bi = 0.05;		//error = 0.025mm
//			MaxArclen = 5.0;	// 5 mm
//			sx = 2.0;	// 1mm
//			break;
//	}
//	// 最 大 误 差 = bi/2 mm
//	MaxError = FtoINT(bi/Precision);	//转换成圆弧时的最大误差值 pps 圆弧变  gloable 全局
//	if(MaxError < 2.0) MaxError = 2.0;
//	D013 = MaxError;
//	D200 = FtoINT(MaxArclen/Precision);	//20mm pps 圆弧变换使用 gloable 全局
//	if(D200 < 20.0) D200 = 20.0;
//	Dl200 = FtoINT(sx/Precision);	// 计算等
//
//	return MaxError;
//}
//----------------------------------------------
F32 GetPenHengAngleGrade(void)	//静态刀智能 等效刀宽系数。  取 平 衡 角 等 ?大 小 0~ 7
{
	F32 tmp;	int grade1;
	if(m_Para.ExpandPara[110] == 0)	return 3.0F;
	grade1 =((m_Para.ExpandPara[110]-1) & 0x07); //bit0~3 共3 位  0 --- 31
	//grade1 = (grade1 & 0x07) ;		// 0~7 共8级 灵敏度 , 值越大则越灵敏
	tmp = grade1;
	return tmp;
}

// 取 不 同 精 � 下 的 最 � 拆 � 长 度
//void GetSpliteMinSpliteLenAndErrorLen(F32 *pMinSpliteLen, F32 *pErrorLen)  //拆分 长度。  return mm
//{
//	F32 MinSpliteLen,ErrorLen;;
//	switch(CutPrecisionCtr)  // 拆分 长度。 MinSpliteLen,Errorlen
//	{
//		case 0:		//高速
//			MinSpliteLen = 0.8;	// 1.2;	//mm
//			ErrorLen = 0.3;
//			break;
//		case 1:		//亚快速(标准2)
//			MinSpliteLen = 0.65;	//1.0;
//			ErrorLen = 0.25;
//			break;
//		case 2:		// 普通 (标�1)
//			MinSpliteLen = 0.5;	//0.8;
//			ErrorLen = 0.2;
//			break;
//		default:
//		case 3:		//
//			MinSpliteLen = 0.35;	//0.5;
//			ErrorLen = 0.1;
//			break;
//	}
//	// ?大 ?差 = bi/2 mm
//	*pMinSpliteLen = MinSpliteLen;	//FtoINT(MinSpliteLen/Precision);	//转换成 pps 圆弧
//	*pErrorLen = ErrorLen;	// FtoINT(ErrorLen/Precision);
//}

//-----------------------------------------
//void PointCenterOffset_B(F32 OverLenPPs,F32 CenterOffsetPPs,I32 *X,I32 *Y,F32 anglet,int bDec)	//,int CurveComPPs)  // 有 关于 GLK EOT 的处理
//{
//	I32 dtx,dty;
//	GetComplex(OverLenPPs,CenterOffsetPPs,anglet,&dtx,&dty); //求偏移距?pps
//	//--补偿 , , 座标平移 -------
//	if(bDec){ // dec
//		*X -= dtx;
//		*Y -= dty;
//	}else{ // add
//		*X += dtx;
//		*Y += dty;
//	}
//}
//-----------------------------------------------------------------
//void PointCenterOffset(int bladeindex,I32 *X,I32 *Y, F32 anglet,int bDec)	//,int CurveComPPs)  // 有 关于 GLK EOT 的处理
//{
//	//int BladeNum = m_Para.DesignPara.Blade_Info[bladeindex].BladeNum;
//	F32 OverLenPPs = GetXCenterOffsetPPs(bladeindex);	//units: pps  // 线段方向
//	F32 CenterOffsetPPs = GetYCenterOffsetPPs(bladeindex);	//pps  法线方向
//	int bDir = m_Para.DesignPara.Blade_Info[bladeindex].bDir ; //因为是刀起反计算, 在蓖勾判断方�?
//	if(!bDir){		//所以需加  断, 无方向则无补偿
////		if(BladeNum != TUWEN1BLADE && BladeNum != TUWEN2BLADE)  // 非 图文刀 无方向 则 补偿 0
//			return;
//	}
//	PointCenterOffset_B(OverLenPPs,CenterOffsetPPs,X,Y,anglet,bDec); // 计算 X,Y 新 位置, 采用 加 法
//}

//-------------------------------------------------------------------
//void PointAddCenterOffset(int bladeindex,I32 *X,I32 *Y,F32 anglet) // PointAddCenterOffset_Flat 同 , 有 关于 GLK EOT 拇?
//{
//	PointCenterOffset(bladeindex,X,Y,anglet,0); // 以加法方式 计算 补偿
//}

//void PointAddCenterOffset_A(int bladeindex,I32 *X,I32 *Y,F32 anglet) // PointAddCenterOffset_Flat 同 , 有 关于 GLK EOT 拇?
//{
////	F32 x = *X;
////	F32 y = *Y;
//	PointCenterOffset(bladeindex,X,Y,anglet,0); // 以加法方式 计算 补偿
////	*X = x;
////	*Y = y;
//}

int GetTuWenIndex(int Spx)	// 取 spx 图文刀 序号, 非图文刀则返回 负数
{
	int BladeIndex = GetBladeIndex(Spx);
	int BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	if(BladeNum == TUWEN1BLADE || BladeNum == TUWEN2BLADE)  // 图文刀 则修改位置
	{
		return BladeIndex;	// 返回 图文刀
	}
	//----- 非图文刀则返回 -1 --------
	return -1;
}

//int GetTuWenBladeOffset(int Spx,F32 *X,F32 *Y,F32 anglet) //anglet 弧度。  取图文 刀的偏 量, 非图文刀则 *X = 0,*Y = 0; 返回 0, 否则返回 1
//{
//	int BladeIndex = GetTuWenIndex(Spx);
//	if(BladeIndex != -1)	// 图文刀
//	{
//		PointCenterOffset(BladeIndex,X,Y,anglet,0); // 以加法方式 计算 补偿
//		return 1;	// 返回 图文刀
//	}
//	return 0; // 非图文�
//}

//int GetTuWenBladeOffset_Rev(int Spx,F32 *X,F32 *Y,F32 anglet)
//{
//	int BladeIndex = GetTuWenIndex(Spx);
//	if(BladeIndex != -1)	// 图文刀
//	{
//		PointCenterOffset(BladeIndex,X,Y,anglet,1); // 以 减法 方式 计算 补偿
//		return 1;	// 返回 图文刀
//	}
//	return 0; // 非图文刀
//}

//void PointAddCenterOffset_Rev(int bladeindex,pCutter2DPos px,F32 anglet)	// 采用减法
//{
//	//F32 xe,ye;
//	//xe = px->LxPos;
//	//ye = px->LyPos;
//	PointCenterOffset(bladeindex,&px->LxPos,&px->LyPos,anglet,1); // 以 减法 方式 计算 补偿
//	//px->LxPos = xe;
//	//px->LyPos = ye;
//}



//F32 GetDownOverCutPPs(BOOL bDownOver )
//{
//	F32 d10,dd;
//	d10 = FtoINT(MAXUPDOWNCOMSIZE/Precision);	// 刀补与过切最多 3cm
//	if(bDownOver)	dd = FtoINT(DownOverCut);
//	else			dd = FtoINT(UpOverCut);
//	if(dd > d10)	dd = d10;
//	if(dd < -d10)	dd = -d10;
//	return dd;
//}

//----------------------------------------
F32 GetRolline_Acche(F32 axy, F32 r)	 // axy 不 能 为 负, 取 最 高 旋 加 速 度 限 定 ?合 加 速 度
{
	return MachineMaxAcc;
}
//	F32 acche;	// 合 加 速 ? axy = aroll/zFactor * r;
//	F32 aroll ;
//	F32 tmp;
//
//
//	if(r < 1.0) r = 1.0;
//	tmp = r/zFactor;
//	aroll = axy/tmp;	// /r*zFactor;
//	if(aroll > MachineRollacc ) aroll = MachineRollacc;
//	acche = (tmp + 1.0) * aroll;
//	if(acche > MachineMaxAcc) acche = MachineMaxAcc; // 最大 XY 平移 加速度
//	return acche;
//}

//--------------------------------
F32 GetEqu_r(F32 sxy,F32 dz) // 取 等 效 r
{
	F32 angle,r;

	if(fabs(dz) - 0.01 < 0.01)	 dz = 0.01;
	angle = dz/zFactor;	//弧度
	r = fabs(sxy/angle);
	return r;
}


// 落刀/抬刀 过切量 anglet,angle0 : units: 弧度
void PointAddCutOver(plinePos lastline,F32 angle0,F32 anglet,F32 OverDis,BOOL bDownOver) // 落刀/抬刀 过切量
{
	F32 anglex;
	I32 PreCutX,PreCutY;

	//------------------------------------
	//OverDis = GetDownOverCutPPs(bDownOver);
	if(bDownOver) 	anglex = angle0; //落刀
	else			anglex = anglet; //У
	GetOverdtPos(OverDis,anglex,&PreCutX,&PreCutY); //取抬/落刀偏移量
	if(bDownOver)  //落刀过切量
	{
		lastline->p0.LxPos -= PreCutX;		//改变起始� lastx
		lastline->p0.LyPos -= PreCutY;		// lasty
	}
	else		// 抬刀辛
	{
		lastline->p1.LxPos += PreCutX;		//改变终点 thisx
		lastline->p1.LyPos += PreCutY;		// thisy
	}

}


BOOL CalculateArc(Cutter2DPos *p0,Cutter2DPos *p1,F32 angle,ArcPos *pArc) // 计算圆弧
{
	int bOk;
	if(p0 == p1) return 0;
	bOk = GetArc(pArc,p0->LxPos,p0->LyPos,p1->LxPos,p1->LyPos,angle);
	return bOk;
}


F32	HpglVelRemove(PHPGLLINECURVE m_pQ) //计算 曲线总长度,  转移速度  //r值---速度  到 hpglCurveVel
{
	int len;
	//psHpglLine firstpline;
	int velp;
	int i,i1;
	F32 sumarcs;	// 曲线总长?
	//F32 *pVel;

	//----------需 要 用 到 -------------------------------
	//HpglCurveVel[0] = 0.0;
	//pVel = &HpglCurveVel[0]; // [1] // 地址向前移动一格, 因 Hpglvel 限该点后的速度, 而 计算时 表示到该点的速度,
							// 在 Hpgl中表起始, 而计算时表终止速度, 所以 vel 需前移一点.
	//pVel[0] = 0.0;	// 速度保存
	//pVel[1] = 0.0;
	len = Curve_pQ_GetQueueLen(m_pQ); //长 度
	Curve_pQ_SetPos(CURVEHEAD,m_pQ); //指  首  , 与 m_pHead 相等
	velp = m_pQ->m_pPos;  // 取首位置
	for(i=0;i<velp;i++) // 非 座标点 数据转移 ， 地址向前移动一格, 因 Hpglvel 限该点后的速度, 而 计算时 表示到该点的速度,
	{
		m_pQ->m_pElements[i].hpglvel = 0.0;  //pVel[i] = 0.0;
	}
	velp += len;
	sumarcs = 0.0; i1 = i; m_pQ->m_pElements[i].hpglvel = 0.0; // 首 起 点 Hpglvel 清 0
	for(;i<velp;i++) // 座标点数据转移 ， 地址向前移动一格, 因 Hpglvel 限该点后的速度, 而 计算时 表示到该点的速度,
	{
		//m_pQ->m_pElements[i+1].hpglvel = m_pQ->m_pElements[i].Axis3Vel; //地址向前移动一格, 因 Hpglvel 限该点后的速度, 而 计算时 表示到该点的速度,
		m_pQ->m_pElements[i].hpglvel = m_pQ->m_pElements[i].Axis3Vel; //地址不移动, 因 Hpglvel 限该点后的速度, 2021。11。8 change
		if(i!=i1)	sumarcs += m_pQ->m_pElements[i].arcs;	//firstpline->arcs; // 起始点无长度
	}
	m_pQ->m_pElements[i].hpglvel = 0.0;
	return sumarcs;
}

//
//---------------------------------------
F32 GetPianJao(F32 s,F32 r) // 根 据 弦 ?,  扑闫?圆心的一?
{
	F32 tmp;
	F32 tmp1;
	//----------------
	tmp = s/2.0;
	tmp /= r;
	tmp1 = fabs(tmp);
	if(tmp1 > 1.0)	tmp1 = 1.0; // 最大 60 度 , 最小 0 度
	tmp = asin(tmp1);  // >0
	return tmp;
}
//--------- 取 偏 角 ---anglex<30 度 ------
// 圆弧时: L/r = anglex 圆心角 , 弧长 Lc=
F32 GetBladeToLineDtangle(psHpglLine thispline,F32 PreCutPPs) // 60度, , 弧度,  以PreCutPPs为?, 取 偏 角
{
	F32 pianjao,maxangle;
	
	if(thispline->nCommandID == F_AA  )	//  刀宽 的偏角, 圆 弧
	{
		if(PreCutPPs == 0.0) // 无 刀 前 锋
		{
			pianjao = 0.0;	
		}
		else
		{
			pianjao = GetPianJao(PreCutPPs,thispline->r);	//最大60 度 , 訮reCutPPs为弦长求圆心角的一半, 取 刀 补 偏 角 ,   定 ??
			//if(MachineModel == GLK_MACHINE) maxangle = 0.866;	// 50 度
			maxangle = 0.523;	// 32 ?
			if(pianjao > maxangle) pianjao = maxangle;  
			if(thispline->angle < 0.0) //顺时钟方向
			{
				pianjao = - pianjao ; 
			}
		}
	}
	else pianjao = 0.0;	//无 � ?时 不  要 计 算 偏 角
 
	return pianjao;		//  返
}



//--------------------------------------------------
#define WHOLEPATH 		1
#define NOWHOLEPATH 	0


//---------------------------------------------
void  RangeLimit(F32 *pvar,F32 prange,F32 nrange)  // 范围限定 prange 正范围, nrange 负范围
{
	if(prange < nrange) prange = nrange;
	if(*pvar > prange) *pvar = prange;
	if(*pvar < nrange) *pvar = nrange;

}

//------------计算刀锋点------------------
// 只对线?欢栽不?
//void CalculateDaoFengPoint(Cutter2DPos *pS,F32 anglet,F32 LenPPs,Cutter2DPos *pTarget) // 只对线段,不对圆弧, 计算刀锋点 anglet 弧度
//{
//	I32 dx,dy ;
//	GetOverdtPos(LenPPs,anglet,&dx,&dy); //取偏?
//	pTarget->LxPos = pS->LxPos + dx;
//	pTarget->LyPos = pS->LyPos + dy;
//}

#define UnitChangeAnglePPs	m_Para.DesignPara.Blade_Info[CurrentIndex].ChangeAnglePPs 
F32 PreAndPosRangeLimit(F32 *Precut,F32 *Poscut)  //Use for all machine model 参 数 设 ?时 调 ?
{
	F32 Angle90PPs,BladeWidth,PreCutPPs;
	F32 TChangeAnglePPs;
	F32 minWidth;	//  

	//----------------------------------------------
	minWidth = 0.0;
	Angle90PPs = FtoINT(90.0 /360.0 * zRotate);	//90 度 的 步 数
	if(MachineModel == GLK_MACHINE)	RangeLimit(Precut,4.0,-10.0);		// 畲笙?cm
	else							RangeLimit(Precut,20.0,-20.0);
	if(MachineModel == GLK_MACHINE)	RangeLimit(Poscut,10.0,-4.0);		// 最大限1cm
	else							RangeLimit(Poscut,20.0,-20.0);		//最大限2cm
	BladeWidth = *Precut + *Poscut;
	if(MachineModel == GLK_MACHINE)	minWidth = 1.0;	// 2.5mm 
	if(BladeWidth < minWidth)	// 5mm , old=1.5	// 小于1ms
	{
		BladeWidth = minWidth;	// 5mm, old=1.5;
		*Precut = BladeWidth - *Poscut;	// 重新计算 刀前锋
	}
	PreCutPPs = BladeWidth/Precision;
	if(PreCutPPs < 1.0)	PreCutPPs = 1.0;// 防止分母为 0
	TChangeAnglePPs = Angle90PPs/PreCutPPs;	//求出 ppz/pps
	return TChangeAnglePPs;
}


//F32 	Angle60PPs ;	// 60 度 的
void GLKEOTCenterOffsetSet(void)//切割暗用 , 与 CenterOffset 无关 , 计 算 UnitChangeAnglePPs  ---------------
{
	F32 BladeWidth,PreCutPPs;
	F32 Angle90PPs;
	int bladeindex,bak1; // = CurrentIndex;

	//------------------GLK  第1把刀----------------------------
	Angle90PPs = FtoINT(90.0 /360.0 * zRotate);	//90 度 的  ?
	bladeindex = m_Para.DesignPara.Socket_Info[0].BladeIndex[0]; // GLK	//第1把刀具索引号
	if(m_Para.DesignPara.Blade_Info[bladeindex].BladeNum != EOTBLADE) return; // 穸� 才有?
	bak1 = CurrentIndex;
	CurrentIndex = bladeindex; 

	BladeWidth = PreCut + PosCut;
	PreCutPPs = BladeWidth/Precision;
	UnitChangeAnglePPs = Angle90PPs/PreCutPPs;	//求出 ppz/pps
	
	CurrentIndex = bak1;	// 恢复
}

int bRedlightCut = 0;
int BladeWidthCheck(void) // 刀够宽则返回1,  Only use for GLK, 检测刀宽是否达 3.5mm
{
	F32 	BladeWidth;
	F32 	ManSetWidth;
	int bladeindex = m_Para.DesignPara.Socket_Info[0].BladeIndex[0];  // GLK 

	if(bRedlightCut) return 0;	// 红光切割
	ManSetWidth = m_Para.ExpandPara[222];	// unit:0.1mm
	ManSetWidth *= 0.1;		// unit:0.1mm --> mm
	BladeWidth = m_Para.DesignPara.Blade_Info[bladeindex].Pre_cut + m_Para.DesignPara.Blade_Info[bladeindex].Post_cut; // units: mm 
	if(BladeWidth < 3.5 || BladeWidth < ManSetWidth)  	return 0;	// 不够 宽
	else												return 1;	// 够  宽

}


F32 GetUnitChangeAnglePPs(void)
{
	return	UnitChangeAnglePPs ;	//求出 ppz/pps
}



//------------------------------------------
F32 kerr,v03;	//
void IniErrorVel(void)
{
	v03 = 30.0/Precision; //0.03m/s --> pps
	kerr = (30.0/360.0 * zRotate);  // pps
}


int GetPointCnt(F32 arcs,F32 dtangle,int *pkcnt,int bYunSplit)  // bYunSplit: 角线 均分 线段. 取拆分点数
{
	int	cnt = arcs/15;	//0.1mm; 34;	// 以 0.2mm 拆分
	int cnt1 = fabs(dtangle)/0.314+1; // 18 度 , 使用  变化 角, 含圆心角, 确定 分段数
	if(cnt > cnt1) 	cnt = cnt1;	// 取小的 cnt = min(cnt,cnt1)
	if(cnt > 5)		cnt = 5;
	if(arcs > 450.0)	// 线够长
	{
		if(cnt < *pkcnt)	cnt = *pkcnt;	// 受 Kz 影响
	}
	else // 不够 cnt 条件 的 则 设 kcnt = 1;
	{
		if(*pkcnt > cnt)	// >cnt 不能调角度 , 但能分点 , 在角度 再调整时有 用
		{
			cnt = *pkcnt-1;
			*pkcnt = 1;  // 只分点, 不调整
		}
	}
	if(cnt < 1) cnt = 1;
	if(bYunSplit) *pkcnt = 1; // 需 均匀 分�, 防止 偏心计算 时 方向 反转
	return cnt;
}

kMotionCode * MUTICAtoArcByCnt(kMotionCode *pM,int *pCnt,int cnt,F32 Burstdtangle) // 将 ppM 的 多段 弧圆  分 为 3 段 弧
{
	kMotionCode sM,*psM;
	int i;
	F32 dsxy;

	sM = *pM; //
	psM = &sM;	 // 指向 数据体

	//--------初始 化  -------
	if(cnt < 3)	{ ESTOP0; cnt = 3; }
	if(cnt > 24) { ESTOP0; cnt = 24; } // 圆最多分 24 段，每段最少 15 度
	//danglex = dtangle/cnt;
	//------ 多段  圆  分为 3 段 弧  ---------
	{
		F32 Direcangle,angle0,px,py;
		F32 Arcangle0 	= psM->anglet - psM->angle;	//dtangle;   // 始角
		F32 ddangle 	= psM->angle/cnt; // 每段的 圆心角
		//F32 dtangle		= Burstdtangle/cnt;
		//F32 sumanglet	= 0.0;
		F32 firstdtangle = Burstdtangle;
		F32 sumdangle 	= 0.0;
		F32	sumdu 		= 0.0;
		F32 ddu			= 0.0; //FtoINT(psM->Du/cnt);
		F32 centerx,centery;

		//---------多段  圆  分为 3 段 弧 -----------
		dsxy = psM->Sxy/cnt;  // 每段的嗬
		//---------计算圆心点------------
		if(pM->Expand < 1.0) { ESTOP0; pM->Expand = 1.0; }
		psM->LineType = MUTIARC;	// 化为 弧
		centerx = FtoINT((pM->x0 + pM->xe)/2.0); // 圆心 pM->x0   R 起点; pM->xe 	R 盏? //pps
		centery = FtoINT((pM->y0 + pM->ye)/2.0); //		 pM->y0   R 起点; pM->ye 	R 终点; //pps
		// ---- 法线 起始角 ------------------
		px = pM->x0- centerx;  // 到圆心的距离
		py = pM->y0- centery;
		if(px == 0.0 && py == 0.0) 	{		  angle0 = 0.0; printf("CA 多段圆 err! ");}	//同一点
		else						{F32 sxy; angle0 = GetCutDirectionA(px,py,&sxy); } //sxy 无用(在其它地方用于加速度), 法线角 弧  if px,py==0 then error
		//---- 分 点 ----------------
		for(i=0;i<cnt-1;i++) // 新点  MUTICA 全 换算  MUTIARC
		{
			*pM = *psM;  /* 初始化*/
			sumdangle 		+= ddangle;	// 计算 xe,ye 用
			Direcangle		 = angle0+ sumdangle; /* 圆弧中*/
			pM->xe  		= FtoINT(centerx + pM->r * cos(Direcangle)); /* 圆 弧 中 点*/
			pM->ye  		= FtoINT(centery + pM->r * sin(Direcangle)); /*  圆 弧 中 点*/
			//sumanglet 		+=	dtangle;
			pM->anglet 		= Burstdtangle + Arcangle0 + sumdangle ; /* units:弧度 目标角 */
			pM->angle 		= ddangle; 	/*units:弧度, 圆心角*/
			//pM->Du			= ddu;
			sumdu 			+= ddu;
			pM->Sxy			= dsxy;
			pM->bbi			= pM->angle + firstdtangle;	// dtangle 为  1mm 分段 准备，为 调整 kz 用。
			firstdtangle 	= 0.0;	// 清0， 只加一次
			//----------
			pM++;
			(*pCnt)++;
		}
		//------ 最后一段 , --------------
		*pM = *psM;  // 初始化
		pM->xe  		= pM->x0  ;	// 圆 终 点 , 与 起点重合
		pM->ye  		= pM->y0  ;	//  圆 终 点, 与 起点重合
		pM->angle 		= ddangle; 	//units:弧度, 圆心角
		pM->Sxy			= dsxy;	//ddarcs; // 长度
		//pM->Du			-= sumdu;
		pM->bbi			= pM->angle+ firstdtangle ;	// dtangle 为  1mm 分段 准备，为 调整 kz 用。
		//pM++;			// 不能加, 返回 指向 最后一点
		//(*pCnt)++;
	}
	return pM;
}


kMotionCode * ArcSpliteByCnt( kMotionCode *pM,int *pCnt,F32 Burstdtangle,int cnt,int bToLine,ArcPos *parc) //dtangle 为变化角.  拆分 圆 心角 到 < 120 度
{
	kMotionCode sM,*psM;
	int i;
	F32 dsxy;
	ArcPos arc = *parc;


	//--------------------------
	psM = &sM;	 // 指向 数据体
	sM = *pM;
	if(psM->LineType != MUTIARC)	{
		ESTOP0;	// 跳过 当前  点
		return pM; //跳过 当前  点
	} // 非 MUTIARC 不处理
	//--------角度 太小 不处理  -------
	if(cnt < 2)		return pM;// 不需转换
	//if(bToLine)		{ pM->LineType = MUTILINE;	} // 需 转换 为 线段
	//----- 不成 弧 变 线后 跳过 当前  点----------
	//----------------------------
	{
		F32 Direcangle;
		F32 ddangle 	= psM->angle/cnt;  // 圆 心角
		F32 anglet0		= psM->anglet - psM->angle - Burstdtangle;
		F32 firstdtangle = Burstdtangle;
		//F32 dangle		= Burstdtangle/cnt;	// 突变 变化角
		//F32 sumanglet	= 0.0;
		F32 sumdangle 	= 0.0;
		F32 sumdu 		= 0.0;
		F32 ddu			= 0.0; //FtoINT(psM->Du/cnt);
		//ESTOP0;	//DEBUG
		//------- 弧 > 120 度 则 分线
		dsxy = psM->Sxy/cnt;  // 每段的嗬
		//------ 分点   ----------
		for(i=0;i<cnt-1;i++) // 新点
		{
			*pM = *psM;  /* 初始化 */
			//pM->x0 				= x0; // 可以 不用
			//pM->y0				= y0;
			sumdangle 			+= ddangle;   //加 圆 心角
			Direcangle 			= arc.angle0+ sumdangle; /* 圆 */
			pM->xe  			= FtoINT(arc.bi + arc.r * cos(Direcangle));		 /*  弧 中 点*/
			pM->ye  			= FtoINT(arc.Expand + arc.r * sin(Direcangle)); /*  弧 中 点*/
			//sumanglet			+= dangle;  // 加 变化角
			pM->anglet 			= Burstdtangle + anglet0 + sumdangle; /* units:弧度 目标角 */
			if(bToLine)			{ pM->angle = 0.0; pM->LineType = MUTILINE;}	/*units:弧度, 圆心角*/
			else				pM->angle 	= ddangle; 	/*units:弧度, 圆心角*/
			//pM->Du				= ddu;
			sumdu 				+= ddu;
			pM->Sxy				= dsxy;
			pM->bbi				= firstdtangle + ddangle;	// dangle 为变化角.  为  1mm 分段 准备，为 调整 kz 用。
			firstdtangle 		= 0.0;
			//--------下一点 --------
			//x0 = pM->xe; // 可以 不用
			//y0 = pM->ye;
			pM++;
			(*pCnt)++;
		}
		//------ 最后一段 , --------------
		*pM = *psM;  // 初始化
		//pM->x0 			= x0; // 可以 不用 , 因为 下 一步 是将 上点的 尾 做为 本点 的起点
		//pM->y0			= y0;
		if(bToLine)			{ pM->angle 	= 0.0; pM->LineType = MUTILINE;}	/*units:弧度, 圆心角*/
		else				pM->angle 	-= sumdangle;	//ddangle; 	//units:弧度, 圆心角
		pM->Sxy				= dsxy;	//ddarcs; // 长度
		//pM->Du				-= sumdu;  // 高度值
		pM->bbi				= firstdtangle + ddangle;	// dtangle 为  1mm 分段 准备，为 调整 kz 用。
		//pM++;		// 不能加, 返回 指向 最后一点
		//(*pCnt)++;
	}
	return pM;
}

kMotionCode * ArcSpliteAngleless120( kMotionCode *pM,int *pCnt,F32 BurstDtangle) // dtangle 无用.  拆分 圆 心角 到 < 120 度
{

	int cnt,bOk,cnt1;
	kMotionCode *psM;
	ArcPos  arc;

	//---------------------------------------
	if(pM->LineType != MUTIARC)	{
		ESTOP0;	// 跳过 当前  点
		return pM; //跳过 当前  点
	} // 非 MUTIARC 不处理

	//----- 一定为 ARC, 非 arc 不入 --------------
	cnt = (fabs(pM->angle)/2.01) +1;	// 角度, 大于 40 度
	//if(cnt >= 2)  { ESTOP0; }
	cnt1 = pM->Sxy/15000.0; // 1w= 9cm
	cnt = max(cnt,cnt1);
	if(cnt < 2)		return pM;// 不需转换

	bOk 		= GetArc(&arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // 弧计算
	if(!bOk)	{ ESTOP0; pM->LineType = MUTILINE; pM->angle = 0.0; return pM; } // 出错 	// 需 转换 为 线段

	psM = ArcSpliteByCnt(pM,pCnt,BurstDtangle,cnt,0,&arc); // 1 表示 分段 后 全转 换为 MUTILINE, 0 表示 不转换
	return psM;
}

//kMotionCode * LineSpliteByCnt( kMotionCode *pM,int *pCnt,F32 dtangle,int cnt) // 拆分
//{
//	kMotionCode sM,*psM;
//	int i;
//	I32 dx,dy;
//
//
//	//--------------------------
//	psM = &sM;	 // 指向 数据体
//	sM = *pM;
//	if(psM->LineType != MUTILINE)	{
//		ESTOP0;	// 跳过 当前  点
//		return pM; //跳过 当前  点
//	} // 非 MUTIARC 不处理
//	//--------点 数 判断  -------
//	if(cnt > 10) { ESTOP0; return pM; }
//	if(cnt <= 1)	return pM;	// 不需转换
//
//	//----------------------------
//	{
//		F32 anglet0		= psM->anglet - dtangle;
//		F32 sumdangle 	= 0.0;
//		F32 dangle 		= dtangle/cnt;
//		F32 sumdu 		= 0.0;
//		F32 ddu			= FtoINT(psM->Du/cnt);
//		F32 sumarcs		= 0.0;
//		F32 dsxy 		= psM->Sxy/cnt;  // 每段的嗬
//
//		//------ 分点   ----------
//		for(i=0;i<cnt-1;i++) // 新点
//		{
//			*pM = *psM;  /* 初始化 */
//			sumdangle += dangle;
//			sumarcs += dsxy;	//pVal[i].arcs;	// ddarcs;
//			GetOverdtPos(psM->Sxy-sumarcs,psM->anglet,&dx,&dy); //
//			pM->xe 			= psM->xe - dx;
//			pM->ye 			= psM->ye - dy;
//			pM->anglet 		= anglet0 + sumdangle;	//pVal[i].anglet;	// pLineInfo->Bangle0 + sumanglet ; //units:∪ 目标角
//			pM->Sxy			= dsxy;	//pVal[i].arcs;	// ddarcs; // 长度
//			pM->Du			= ddu;
//			sumdu 			+= ddu;
//			pM->bbi 		= dangle;	//为  1mm 分段 准备，为 调整 kz 用
//			//-------------------
//			pM++;
//			(*pCnt)++;
//		}
//		//------ 最后一段 , --------------
//		*pM = *psM;  // 初始化
//		pM->Sxy			= dsxy;	//ddarcs; // 长度
//		pM->Du			-= sumdu;  // 高度值
//		pM->bbi 		= dangle;	// 为  1mm 分段 准备，为 调整 kz 用
//		//pM++;		// 不能加, 返回 指向 最后一点
//		//(*pCnt)++;
//	}
//	return pM;
//}



kMotionCode * ArcandCIASpliet( kMotionCode *pM,int *pCnt,F32 Burstdtangle) //处理掉 MUTICA, arcs, anglet,angle,Pos 分为 <= 5cm 线段
{
// 将 pM 拆分为 <= 5cm 段 ,parc 的起始角必须正确, 否则出错
	if(pM->LineType == MUTIARC)	// 弧, 将 > 120 度 的 弧 分 段
	{
		pM = ArcSpliteAngleless120( pM,pCnt,Burstdtangle); // dtangle 为  1mm 分段 准备，为 调整 kz 用。 返回 pM 指向 最后点 拆分 圆 心角 到 < 120 度
	}
	//------ 指 向 下一条  ----------
	pM++;
	(*pCnt)++;
	return pM;
}



//------- 直径 方式 定的圆 转为 arc
void F_CAtoArc(Cutter2DPos *pPos1,Cutter2DPos *pPos2,F32 angle,ArcPos *parc)
{
// pPos1 起点, pPos2  终点
	F32 centerx,centery,px,py;
	ArcPos arc;


	//---------------------------------------------------
	arc.r = GetDistance(pPos1,pPos2)/2.0; // 计算半径 pps
	//------ 圆心 -------
	arc.bi 		= centerx = FtoINT((pPos1->LxPos + pPos2->LxPos)/2.0); // 圆心 x0   R 起点; xe 	R 终点; //pps
	arc.Expand 	= centery = FtoINT((pPos1->LyPos + pPos2->LyPos)/2.0); //	  y0   R 起点; ye 	R 终点; //pps

	// ----计算 法线 起始角 ------------------
	px = pPos1->LxPos - centerx;  // 到圆心的距离
	py = pPos1->LyPos - centery;
	if(px == 0.0 && py == 0.0) 	{		  arc.angle0 = 0.0; printf("CA 多段圆 err! ");}	//同一点
	else						{F32 sxy; arc.angle0 = GetCutDirectionA(px,py,&sxy); } //sxy 无用(其胤用于加速度), 法线角 弧  if px,py==0 then error
	//---- 法线终止角 --顺时钟时  angle 为负-----
	arc.anglet = arc.angle0 + angle; //
	arc.angle = angle;
	//----- 圆弧起点 与终点 ---------
	arc.x0 = pPos1->LxPos - centerx; // 起点与终点相同
	arc.y0 = pPos1->LyPos - centery;
	arc.xe = arc.x0;
	arc.ye = arc.y0;

	//--------------save -------------
	*parc = arc;
}

//------------ PF  拆分 ------------
//sSpliteLine SpliteData[6];	// 6 点分线
//int bfirstPtRotatePF = 0; // PF ?PtRotateSplite 中分点专用
psHpglLine mutipline=0;
// 计算 线尾时 刀的 终止角
F32 GetLineEndAngle(const psHpglLine pline,F32 BladeWidth,F32 BladeAngle0,F32 gradeK) // 根据线长计算 线尾时 刀的 终止角
{
	F32 bbi,Banglet;
	bbi = fabs(pline->arcs/BladeWidth); // 一定为 正
	if(bbi >= 1.0)
		Banglet = pline->anglet;	// 线最终角
	else
	{
		F32 SinAngle,dtangle;
		dtangle =  pline->anglet - BladeAngle0;
		SinAngle = SINGetChangeAngle_B(BladeWidth,pline->arcs,dtangle,gradeK);					
		Banglet = BladeAngle0 + SinAngle;
	}
	return Banglet;
}

F32 GetLineDtagle(F32 arcs,F32 BladeWidth,F32 DtangleAll) // 根据线长计算 线尾时 刀的 终止角
{
	F32 bbi,dtangle,angle;
	F32 bbi1;
	bbi = fabs(arcs/BladeWidth); // 一定为 正
	if(bbi >= 0.999)
		dtangle = DtangleAll;	// pline->anglet;	// 线最终角
	else
	{
		angle = asin(bbi);	// >=0 , 一定为正
		bbi1 = angle/1.57;
		dtangle = DtangleAll * bbi1;
	}
	return dtangle;
}


kMotionCode * PF_LineSplite(const pArcPathToCode pLineInfo, psHpglLine pline,int spliteCnt,F32 Bangle0,F32 BendAngle,F32 comlen,kMotionCode *pM) // comlen 刀尖 补偿 长度
{
	F32 len,darcs,dtangle,dcomlen;
	I32  dx,dy,dcomx,dcomy;
	int remcnt,bneg;

	if(spliteCnt<0)  return 0;	//恍枰侄
	darcs = pline->arcs/spliteCnt;
	GetOverdtPos(darcs ,pline->anglet,&dx,&dy);
	dtangle = (BendAngle - Bangle0)/spliteCnt;
	if(comlen < 0.0)	bneg = 1;
	else				bneg = 0;
	dcomlen = fabs(comlen/spliteCnt);
	for(;spliteCnt;spliteCnt--)
	{
		IniMotionBylineA(pM,pLineInfo); //初始化 acc,bDir,SpNum
//		pM->bDir 	= pLineInfo->bDir;
		pM->v0 		= pLineInfo->thispline->hpglvel ; // 速度
		pM->bVelCtr = 3;  // 刀眼,  定速度 用
		// 角 , 点 , 长度
		remcnt = spliteCnt-1;
		pM->anglet 	= BendAngle - dtangle*remcnt; //units: 弧度 目标角
		if(bneg) //刀偏 由大 到 小
			len = dcomlen*remcnt; // 刀偏 长度
		else	//刀偏 由 小到 大
			len = comlen - dcomlen*remcnt; // 刀偏 长度
		GetOverdtPos(len ,pM->anglet,&dcomx,&dcomy);
		pM->xe 		= pline->Pos.LxPos - FtoINT(dx*remcnt)-FtoINT(dcomx); // -dx 为分段点, -dcomx 为 偏移点   //pps
		pM->ye 		= pline->Pos.LyPos - FtoINT(dy*remcnt)-FtoINT(dcomx); //  //pps
		pM->Sxy 	= darcs;  // 
		// 类型 , angle, r, Du
		pM->LineType = MUTILINE;
		//ASSERTMINACC(pM->acc);	//// 诺 速度计算时 检测
		pM->angle = 0.0;	//units:, 
		pM->r = 0L;
		//pM->Du = 0.0; //
		pM->bbi = dtangle; // 为 下 一次 拆分 1mm 线段用. 为 调整 kz 准备
		pM++;
	}
	return pM;
}	

//kMotionCode * PF_Splite(pArcPathToCode pLineInfo,kMotionCode *pM,int *pCnt)
//{
//	psHpglLine thispline,lastpline,endpline;
//	sHpglLine tmpline;
//	//kMotionCode tmpMotionCode;	// 临时 保存   bMutiCut==1 表 受力治龇?
//	//ArcPos arc;		// 圆 弧 计 算 用
//	F32 Bladeangle0,lastAnglet,mutiAnglet,thisAnglet,BladeEndAngle;
//	F32 comlen,_02mm;	// 补偿长度
//	int splitecnt;
//	I32 dx,dy;
//	F32 len;
//
//
//	//--------无方向不分点-------
//	thispline = pLineInfo->thispline; // PF 终点
//	tmpline = *thispline;
//	lastpline = &tmpline; // thisp 右线 中点 , MutiPFPt 左线 终点
//	len = thispline->arcs* 2.0/ 3.0; // 分为 2 段  , 1/3 + 2/3
//	//---- thispline 的 中点用 lastpline 表示 -----
//	GetOverdtPos(len ,lastpline->anglet,&dx,&dy);
//	lastpline->arcs  = thispline->arcs/3.0;
//	lastpline->Pos.LxPos 	= thispline->Pos.LxPos - FtoINT(dx); // -dx 为分段点, -dcomx 为 偏移点   //pps
//	lastpline->Pos.LyPos 	= thispline->Pos.LyPos - FtoINT(dy); //
//
//	//------- 计� 角?------------------
//	Bladeangle0 =  pLineInfo->Bangle0;
//	mutiAnglet = GetLineEndAngle(mutipline,pLineInfo->CheiFengLen,Bladeangle0,pLineInfo->GradeK);
//	thisAnglet = GetLineEndAngle(thispline,pLineInfo->CheiFengLen,mutiAnglet,pLineInfo->GradeK);
//	lastAnglet = mutiAnglet + (thisAnglet - mutiAnglet)/2.0; //取变化角的一半
//	BladeEndAngle = thispline->r;	// 刀眼的最终角 放在 thispline->r 中, F_PFCorrectly_C 计算 的
//	//----- 补偿量 取值 ------------
//	comlen = 0.5*pLineInfo->GradeK;	//unit:mm;	//3000.0;	// pps
//	comlen = comlen * fabs(sin(thispline->r - thisAnglet))*2.0; // r 表示 水平角 unit:mm
//	comlen = FtoINT(comlen/Precision);	// unit: mm->pps
//	if(comlen > thispline->arcs/6)
//		comlen = thispline->arcs/6;	// 不允?comlen > arcs/6
//	_02mm = FtoINT(0.2/Precision);
//	if(comlen < _02mm)  comlen = _02mm; //if(comlen > 2.0) comlen = 2.0;
//	//------- 分 左边点 -----------
//	splitecnt = 4; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,mutipline,splitecnt,Bladeangle0,mutiAnglet,comlen,pM); // 返回 splitecnt
//	(*pCnt) += splitecnt;
//
//	//------分 右 边半段 ------------
//	splitecnt = 3; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,lastpline,splitecnt,mutiAnglet,lastAnglet,-comlen,pM); //-comlen 表示 偏 差 由 蟮叫?偏。 返回 splitecnt
//	(*pCnt) += splitecnt;
//
//	//------ 分 右 上 半段, 以一半 补偿进行  ------------
//	comlen *= 2.0/3.0;
//	if(comlen < _02mm)  comlen = _02mm;
//	thispline->arcs *= 2.0/3.0;	// 取半
//	splitecnt = 3; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,thispline,splitecnt,lastAnglet,thisAnglet,comlen,pM); //comlen 表示 偏 差 由 小到大 偏。 返回 splitecnt
//	(*pCnt) += splitecnt;
//	thispline->arcs *= 3.0/2.0;	// 恢复
//
//	//------ 转刀到?, 重组 endpline ---------------
//	tmpline = *thispline;
//	endpline = &tmpline; // thisp 右线 中点 , MutiPFPt 左线 终点
//	endpline->arcs = comlen; // 补偿长度
//	//endpline->Pos = thispline->Pos;  // 终点 已经相同
//	endpline->anglet = thisAnglet;	// 角度
//	splitecnt = 2; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,endpline,splitecnt,thisAnglet,BladeEndAngle,-comlen,pM); //-comlen 表示 偏 差 ?大叫?偏。 返回 splitecnt
//	(*pCnt) += splitecnt;
//
//	//------- 为下一点准备, 空出thisplineA,Banglet -----
//	pLineInfo->lastBangle0	= thisAnglet;
//	pLineInfo->Bangle0 		= BladeEndAngle;
//	pLineInfo->lastpline  	= thispline;
//
//	return pM;
//}


//void LinePlane_Xmm(const psHpglLine thisplinex,psHpglLine nextpline,psHpglLine pLevelline) // 平移 xmm
//{
//	// thispline+1 = nextpline
//	F32 anglet,anglex;
//	F32 F_PFpps,dx,dy,_05mm;
//
//	//ESTOP0;
//	//---------------------------------
//	_05mm = 0.5/Precision;
//	*pLevelline = *nextpline;
//	// 设置 F_PFpps 的值
//	F_PFpps = nextpline->arcs/5.0;	// 1/Precision; // To pps
//	if(F_PFpps < _05mm)	F_PFpps = _05mm;
//	GetOverdtPos(F_PFpps,nextpline->r,&dx,&dy); //nextpline->r 为 线 水平 角 度
//	// 终 点值
//	(nextpline)->Pos.LxPos -= dx;
//	(nextpline)->Pos.LyPos -= dy;
//	// anglet,dtangle
//	anglet = GetDirectPointToPoint(&thisplinex->Pos,&(nextpline)->Pos); //计算 PF终止线的最终角 anglet
//	anglex = GetLineStartAngle(anglet,thisplinex);	// anglet 换算成相对  px->anglet 的 值
//	(nextpline)->anglet = anglex; // V 字 右边 线 角
//	// 刀眼水平 距  第 2 点距离
//	(nextpline)->arcs = GetDistance(&thisplinex->Pos,&(nextpline)->Pos);
//
//	//-------- 水平线 赋值 ------------------
//	// xe,ye 已赋值
//	pLevelline->anglet 	= nextpline->r;	// 水平角
//	pLevelline->arcs 	= F_PFpps;
//	pLevelline->du   	= 0;
//	pLevelline->Fun_V   = 0;
//
//}

F32 GetLineStartAngle_A(F32 anglet,F32 angle0) // 计 ?anglet 相对 thispline 的 关 系  值
{
	//F32 ddz = GetMinDzA(zt,Absz);
	F32 dtangle0,BladeAngle;
	dtangle0 = GetMinDzA(FtoINT(angle0 * zFactor),FtoINT(anglet*zFactor));	//anglet 到 angle0 的 pps, 	//  相 ?值 pps
	dtangle0 /= zFactor;			//  化 为 弧 度
	BladeAngle = angle0 - dtangle0;  //
	return BladeAngle;	// 返回 thispline 相关的 ??始 ?向 , 用到 Absz

}

//void LinePlane_Xmm_1(const Cutter2DPos *pstart_Pos,psHpglLine nextpline) // 一字刀眼 平移 0.5mm
//{
//	// thispline+1 = nextpline
//	F32 anglet,anglex;
//	F32 F_PFpps,dx,dy;
//	F32 angle0;
//	//ESTOP0;
//	//---------------------------------
//	// 设置 F_PFpps 的值
//	angle0 = nextpline->r; //nextpline->r 为 线 水平 角 度
//	F_PFpps = (nextpline)->arcs/5.0; // To pps
//	GetOverdtPos(F_PFpps,angle0,&dx,&dy); //
//	// 终 点值
//	(nextpline)->Pos.LxPos -= dx;
//	(nextpline)->Pos.LyPos -= dy;
//	// anglet,dtangle
//	anglet = GetDirectPointToPoint(pstart_Pos,&(nextpline)->Pos); //计算 PF终止线的最终角 anglet
//	anglex = GetLineStartAngle_A(anglet,angle0);	// anglet 换算成相对  angle0  的 值
//	(nextpline)->anglet = anglex; // V 字 右边 线 角
//	// 刀眼水平 距  第 2 点距离
//	(nextpline)->arcs = GetDistance(pstart_Pos,&(nextpline)->Pos);
//
//}

//void LinePlane_Cut_LL(const Cutter2DPos *pstart_Pos,psHpglLine nextpline,F32 LLpps) // chg (x,y),arcs
//{
//	// thispline+1 = nextpline
////	F32 anglet,anglex;
//	F32 dx,dy;
////	F32 angle0;
//	//ESTOP0;
//	//---------------------------------
//	// 设置 F_PFpps 的值
////	angle0 = nextpline->r; //nextpline->r 为 线 水平 角 度
////	F_PFpps = (nextpline)->arcs/5.0; // To pps
//	GetOverdtPos(LLpps,nextpline->anglet,&dx,&dy); //
//	// 终 点值
//	(nextpline)->Pos.LxPos = pstart_Pos->LxPos + dx;
//	(nextpline)->Pos.LyPos = pstart_Pos->LyPos + dy;
//	// anglet,dtangle
////	anglet = GetDirectPointToPoint(pstart_Pos,&(nextpline)->Pos); //计算 PF终止线的最终角 anglet
////	anglex = GetLineStartAngle_A(anglet,angle0);	// anglet 换算成相对  angle0  的 值
////	(nextpline)->anglet = anglex; // V 字 右边 线 角
//	// 刀眼水平 距  第 2 点距离
//	(nextpline)->arcs = GetDistance(pstart_Pos,&(nextpline)->Pos);
//
//}


//kMotionCode * PF_V_Splite(pArcPathToCode pLineInfo,kMotionCode *pM,int *pCnt)
//{
//	psHpglLine thispline;	//endpline;
//	F32 Bladeangle0,mutiAnglet,thisAnglet,BladeEndAngle,LevelAnglet,angleLeve;//lastAnglet
//	int splitecnt;
//	F32 dtangle;
//	sHpglLine Levelline;
//
//
//
//	//--------无方向不分点----mutipline---
//	thispline = pLineInfo->thispline; // PF 终点
//	angleLeve = thispline->r;	// 水平角
//	LinePlane_Xmm(mutipline,thispline,&Levelline); // PF 终点平 移 1mm,后生成 斜线与水平线
//
//	//ESTOP0;
//	//------- 计 算  角------------------
//	Bladeangle0 =  pLineInfo->Bangle0;
//#define PF_GRADE_K1 1.0	// 2.0 表示 以刀宽为标准
//	mutiAnglet = GetLineEndAngle(mutipline,pLineInfo->CheiFengLen,Bladeangle0,PF_GRADE_K1); // GradeK CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//	dtangle = mutiAnglet - angleLeve;
//#define PF_MAXANGLE1  0.689 // 40 度  23 度
//	if(fabs(dtangle) > PF_MAXANGLE1 ) {   // 0.349 = 20 度
//		if(dtangle < 0.0)		dtangle = -PF_MAXANGLE1;
//		else				dtangle = PF_MAXANGLE1;
//		mutiAnglet = angleLeve + dtangle;
//	}
//	thisAnglet = GetLineEndAngle(thispline,pLineInfo->CheiFengLen,mutiAnglet,PF_GRADE_K1);  //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//	dtangle = thisAnglet - angleLeve;
//#define 	PF_MAXANGLE2  0.261  //  15 度
//	if(fabs(dtangle) > PF_MAXANGLE2 ) {   // 0.226 = 13 度
//		if(dtangle < 0.0)		dtangle = -PF_MAXANGLE2;
//		else				dtangle = PF_MAXANGLE2;
//		thisAnglet = angleLeve + dtangle;
//	}
//	LevelAnglet = GetLineEndAngle(&Levelline,pLineInfo->CheiFengLen,thisAnglet,PF_GRADE_K1);
////
////
//	BladeEndAngle = LevelAnglet;
//	//------- 分 左边点 -----------
//	splitecnt = 4; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,mutipline,splitecnt,Bladeangle0,mutiAnglet,pM); // 返回 splitecnt
//	(*pCnt) += splitecnt;
//	(pM-1)->FunFlag |=  (1<<3); 	// 刀眼顶点
//	//---------- 调整角度 -------------------
//	//ESTOP0;
//#define ANGLECOMX 0.026	// 1.5度
//	dtangle = mutiAnglet - Bladeangle0;
//	if(dtangle < 0.0)	dtangle = -ANGLECOMX;
//	else				dtangle = ANGLECOMX;
//	//anglet0 = (pM-4)->anglet - (pM-4)->bbi;  if(anglet0 != Bladeangle0 )  ESTOP0;
//	//anglet0 = (pM-5)->anglet;  if(anglet0 != Bladeangle0 )  ESTOP0;
////	(pM-4)->bbi -= dtangle;
////	(pM-4)->anglet = (pM-5)->anglet + (pM-4)->bbi;
////	(pM-3)->bbi -= dtangle/3.0;
////	(pM-3)->anglet = (pM-4)->anglet + (pM-3)->bbi;
////	(pM-2)->bbi += dtangle/3.0;
////	(pM-2)->anglet = (pM-3)->anglet + (pM-2)->bbi;
////	(pM-1)->bbi += dtangle;
//	//anglet0 = (pM-2)->anglet + (pM-1)->bbi; if(anglet0 != (pM-1)->anglet ) ESTOP0;
//
//	//------分 右 边 点 ------------
//	splitecnt = 4; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,thispline,splitecnt,mutiAnglet,thisAnglet,pM); // 返回 splitecnt
//	(*pCnt) += splitecnt;
//	(pM-1)->FunFlag |=  (1<<3); 	// 刀眼顶点
//
//	//------分 水平 点 ------------
//	splitecnt = 2; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,&Levelline,splitecnt,thisAnglet,LevelAnglet,pM); // 返回 splitecnt
//	(*pCnt) += splitecnt;
//
//	//-------- 还原 POS点 ------------
//	thispline->Pos = Levelline.Pos;	// 还原 POS 点
//	//------- 为下一点准备, 空出thisplineA,Banglet -----
//	pLineInfo->lastBangle0	= BladeEndAngle;	// thisAnglet; 由于 PF已到 BladeEndAngle, 已提前转到位，所以 lastBangle0 需设为 BladeEndAngle, 否则出错
//	pLineInfo->Bangle0 		= BladeEndAngle;
//	pLineInfo->lastpline  	= thispline;
//
//	return pM;
//}

//kMotionCode * PF_1_Splite(pArcPathToCode pLineInfo,kMotionCode *pM,int *pCnt)
//{
//	kMotionCode *pMs ;
//	psHpglLine thispline;	//endpline;
//	F32 mutiAnglet,BladeEndAngle;//lastAnglet
//	int splitecnt;
//	F32 dtangle,Bladeangle0;
//	sHpglLine mutiline_chg = *mutipline;
//	Cutter2DPos start_Pos;
//
//	//ESTOP0;
//	//--------无方向不分点----mutipline---
//	thispline = pLineInfo->thispline; // PF 终点
//	mutiline_chg.r = pLineInfo->Bangle0;	// 保存水平角
//	start_Pos.LxPos = (pM-1)->xe;
//	start_Pos.LyPos = (pM-1)->ye;
//	LinePlane_Xmm_1(&start_Pos,&mutiline_chg);
//
//#define PF_GRADE_K  1.5	//2.0	// 2.0 表示 以刀宽为标准
////------- 计 算  角------------------
//	Bladeangle0 =  pLineInfo->Bangle0;
//	mutiAnglet = GetLineEndAngle(&mutiline_chg,pLineInfo->CheiFengLen,Bladeangle0,PF_GRADE_K); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//	//-------------------------------------
//	dtangle = mutiAnglet - Bladeangle0;
//#define PF_1MAXANGLE  1.1	// 60 度
//	if(fabs(dtangle) > PF_1MAXANGLE ) {   // 0.6 = 34 度
//		//ESTOP0;
//		if(dtangle < 0.0)		dtangle = - PF_1MAXANGLE ;
//		else					dtangle =  PF_1MAXANGLE ;
//		mutiAnglet = Bladeangle0 + dtangle;
//	}
//	BladeEndAngle = Bladeangle0;	// thisAnglet;
//
//	//------- 分 左边点 -----------
//	splitecnt = 3; // 不能为负, <0 则出错
//	pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); // 返回 splitecnt
//	(*pCnt) += splitecnt;
//	(pM-1)->FunFlag |=  (1<<3); 	// 刀眼顶点
//
//	//------ 回退 -----------
//	pMs = pM;
//	*pMs = *(pM-2);
//	pMs->bbi = -(pM-1)->bbi;	// 夹角 方向反向
//	pMs->Sxy = (pM-1)->Sxy;
//	pMs++;
//	*pMs = *(pM-3);
//	pMs->bbi = -(pM-2)->bbi;	// 夹角 方向反向
//	pMs->Sxy = (pM-2)->Sxy;
//	pMs++;
//	*pMs = *(pM-4);
//	pMs->bbi = -(pM-3)->bbi;	// 夹角 方向反向
//	pMs->Sxy = (pM-3)->Sxy;
//	pMs++;
//	(*pCnt) += splitecnt;
//	pM = pMs;	//
//
//	//------- 为下一点准备, 空出thisplineA,Banglet -----
//	pLineInfo->lastBangle0	= BladeEndAngle;	// thisAnglet; 由于 PF已到 BladeEndAngle, 已提前转到位，所以 lastBangle0 需设为 BladeEndAngle, 否则出错
//	pLineInfo->Bangle0 		= BladeEndAngle;
//	pLineInfo->lastpline  	= thispline;
//
//	return pM;
//}

F32 FVarRangeDec(F32 datax,F32 decVal) // 绝对值 》 minAdc
{
	F32 xx = datax;
	//ESTOP0;
	if(fabs(xx) > fabs(decVal)){
		xx = fabs(xx) - fabs(decVal);
		if(datax < 0)	xx = -xx;
	}else{
		xx = 0.0;
	}
	return xx;
}

F32 FVarRangeInc(F32 datax,F32 addVal) // 绝对值 》 minAdc
{
	F32 xx = datax;
	if(xx < 0)   xx  -= fabs(addVal);
	else		 xx  += fabs(addVal);
	return xx;
}


F32 FVarRangeSmallThan(F32 datax,F32 maxval) // 绝对值 < maxAdc
{
	F32 xx = datax;
	if(fabs(xx) > maxval){
		xx = fabs(maxval);
		if(datax < 0.0)	xx = -xx;
	}
	return xx;
}

//F32 LIUANGLE = 0.0;
//kMotionCode * Large_Angle_Splite(pArcPathToCode pLineInfo,kMotionCode *pM,int *pCnt)
//{
//	//kMotionCode *pMs ;
//	psHpglLine thispline;	//endpline;
//	F32 mutiAnglet,BladeEndAngle;//lastAnglet
//	int splitecnt;
//	F32 dtangle,Bladeangle0;
//	sHpglLine mutiline_chg;	// = *mutipline;
//	int bCal = 1;
//	F32 ChgCnt,bbi,dtangleAll,SumLen,SumLen0;
//	Cutter2DPos start_Pos;
//	I32 CheiFengLenx;
//	//F32 dtangleAll_bak;
//
//
//	if(*pCnt > 2)	 ESTOP0; // 非首点可能出错
//	//--------无方向不分点----mutipline---
//	thispline = pLineInfo->thispline; //  终点
//	mutiline_chg = *thispline;
//	//mutiline_chg.r = pLineInfo->Bangle0;	// 保存水平角
//	CheiFengLenx = pLineInfo->CheiFengLen ;	// 刀宽 + 0.7mm
//	//-------- 分 4 段 ------0.5,0.866,1---------------
//	Bladeangle0 =  pLineInfo->Bangle0;
//	dtangleAll  =  mutiline_chg.anglet - pLineInfo->Bangle0;
//	//dtangleAll_bak = dtangleAll;
//#define MINAGLE_10		0.087	//5=0.087, 6=1.06度，0.174   // 10 度
////#define MINAGLE_10_1	0.174	//  10 度， 0.154
//	dtangleAll  = FVarRangeDec(dtangleAll,MINAGLE_10);	// 减 10 度
//	SumLen0 = 0.0;
//	bbi = 0.0;
//	ChgCnt = mutiline_chg.arcs/(F32)CheiFengLenx;
//	bbi = 0.4;	//0.5;
//	//--------------- 第 1 段 -----0~22----------------
//	// 22 度(0~0.4) 0.4*8 = 3.2mm /22
//	if(ChgCnt < 0.5 )	{ bbi = ChgCnt; bCal = 0; }
//	{  // < 23  // 0.4
//		mutiline_chg = *thispline;
//		SumLen = (F32)CheiFengLenx*bbi;
//		dtangle = GetLineDtagle(SumLen,CheiFengLenx,dtangleAll); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//		mutiAnglet =  pLineInfo->Bangle0 + dtangle; // 终止角
//		if(bCal){
//			start_Pos.LxPos = (pM-1)->xe;
//			start_Pos.LyPos = (pM-1)->ye;
//			LinePlane_Cut_LL(&start_Pos,&mutiline_chg, SumLen - SumLen0 ); //chg (x,y),arcs
//		}
//		SumLen0 = SumLen; 	//迭代
//		//------- 分 点 1-----------
//		splitecnt = fabs(FtoINT((mutiAnglet-Bladeangle0)/0.14)); // 8 度
//		if(splitecnt < 1) splitecnt = 1;
//		pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); //Bladeangle0 = mutiAnglet-dtangle 返回 splitecnt
//		(*pCnt) += splitecnt;
//		Bladeangle0 = mutiAnglet;	//迭代  -dtangle;
//
//	}
//	//--------------- 第 2 段 ------30~64-------------
//	if(bCal) // 未分完，需再分 22 ~ 68 = 46,  (0.4~0.9)0.5*8 = 4mm/46
//	{
//		bbi = 0.85;  // 0.95
//		if(ChgCnt < 0.9 )	{ bbi = ChgCnt; bCal = 0; }
//		mutiline_chg = *thispline;
//		SumLen = (F32)CheiFengLenx*bbi;
//		dtangle = GetLineDtagle(SumLen,CheiFengLenx,dtangleAll); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//		mutiAnglet =  pLineInfo->Bangle0 + dtangle; // 终止角
//		if(bCal){
//			start_Pos.LxPos = (pM-1)->xe;
//			start_Pos.LyPos = (pM-1)->ye;
//			LinePlane_Cut_LL(&start_Pos,&mutiline_chg, SumLen - SumLen0 ); //chg (x,y),arcs
//		}else{ mutiline_chg.arcs -= SumLen0; }
//		SumLen0 = SumLen; 	//迭代
//		//------- 分 点 1-----------
//		splitecnt = fabs(FtoINT((mutiAnglet-Bladeangle0)/0.184)); // 10。5 度
//		if(splitecnt < 1) splitecnt = 1;
//		pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); //Bladeangle0 = mutiAnglet-dtangle 返回 splitecnt
//		(*pCnt) += splitecnt;
//		Bladeangle0 = mutiAnglet;	//迭代
//	}
//
//	//--------------- 第 3 段 -------61~84--------------
//	if(bCal) // 未分完，需再分 68~85 = 25, (0.9~1.1)0.2*8 = 1.6mm/25
//	{
//		bbi = 1.1;  // 1.1
//		if(ChgCnt < 1.2 )	{ bbi = ChgCnt; bCal = 0; }
//		mutiline_chg = *thispline;
//		SumLen = (F32)CheiFengLenx*bbi;
//		dtangle = GetLineDtagle(SumLen,CheiFengLenx,dtangleAll); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//		mutiAnglet =  pLineInfo->Bangle0 + dtangle; // 终止角
//		if(bCal){
//			start_Pos.LxPos = (pM-1)->xe;
//			start_Pos.LyPos = (pM-1)->ye;
//			LinePlane_Cut_LL(&start_Pos,&mutiline_chg, SumLen - SumLen0 ); //chg (x,y),arcs
//		}else{ mutiline_chg.arcs -= SumLen0; }
//		SumLen0 = SumLen; 	//迭代
//		//------- 分 点 1-----------
//		splitecnt = fabs(FtoINT((mutiAnglet-Bladeangle0)/0.2)); // 11.4度
//		if(splitecnt < 1) splitecnt = 1;
//		pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); //Bladeangle0 = mutiAnglet-dtangle 返回 splitecnt
//		(*pCnt) += splitecnt;
//		Bladeangle0 = mutiAnglet;	//迭代
//	}
//
//
//	//ESTOP0;
//	//--------------- 第 4 段 -------1.0--------------
//	if(bCal) // 未分完，需再分 6 度 ，（0.95~1.9) 0.5*8 = 7.6mm/6
//	{
//		F32 dtangle1;
//		bbi = 1.5;	//1.9;
//		if(ChgCnt < 1.7 )	{ bbi = ChgCnt; bCal = 0; }
//		mutiline_chg = *thispline;
//		SumLen = (F32)CheiFengLenx*bbi;
//		dtangle = GetLineDtagle(SumLen,CheiFengLenx,dtangleAll); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//		//----- 按比例 叠加 MINAGLE_10 -----------------
//		if(bbi <= 1.0)  dtangle1 = 0.0;
//		else	{
//			dtangle1 = MINAGLE_10 * (bbi - 1.2)/0.5;
//			if(dtangleAll<0)	dtangle1 = -dtangle1; // 符号
//			dtangle1 = FVarRangeSmallThan(dtangle1,MINAGLE_10); // 限止最大 MINAGLE_10_1 度
//		}
//		dtangle += dtangle1;
//		//-------计算 最终角 -----------------
//		mutiAnglet =  pLineInfo->Bangle0 + dtangle; // 终止角
//		if(bCal){
//			start_Pos.LxPos = (pM-1)->xe;
//			start_Pos.LyPos = (pM-1)->ye;
//			LinePlane_Cut_LL(&start_Pos,&mutiline_chg, SumLen - SumLen0 ); //chg (x,y),arcs
//		}else{ mutiline_chg.arcs -= SumLen0; }
//		SumLen0 = SumLen; 	//迭代
//		//------- 分 点 1-----------
//		splitecnt = 1;	//fabs(FtoINT((mutiAnglet-Bladeangle0)/0.24)); // 13 度
//		if(splitecnt < 1) splitecnt = 1;
//		pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); //Bladeangle0 = mutiAnglet-dtangle 返回 splitecnt
//		(*pCnt) += splitecnt;
//		Bladeangle0 = mutiAnglet;	//迭代
//	}
//	//--------------- 第 5 段 ------->1.0--------------
//	if(bCal) // 直线 ，非圆弧，  未分完，需再分
//	{
//		bbi = ChgCnt; bCal = 0;
//		mutiline_chg = *thispline;
//		SumLen = mutiline_chg.arcs;
//		dtangle = 0.0;	//GetLineDtagle(SumLen,CheiFengLenx,dtangleAll); //CheiFengLen为刀宽。 根据线长计算 线尾时 刀的 终止角
//		mutiAnglet =  mutiline_chg.anglet;	// 直到位  pLineInfo->Bangle0 + dtangle; // 终止角
//		mutiline_chg.arcs -= SumLen0;
//		SumLen0 = SumLen; 	//迭代
//		//------- 分 点 1-----------
//		splitecnt = 1;
//		pM = PF_LineSplite(pLineInfo,&mutiline_chg,splitecnt,Bladeangle0,mutiAnglet,pM); //Bladeangle0 = mutiAnglet-dtangle 返回 splitecnt
//		(*pCnt) += splitecnt;
//		Bladeangle0 = mutiAnglet;	//迭代
//	}
//	BladeEndAngle = mutiAnglet;
//
//	(pM-1)->FunFlag |=  (1<<4); 	// 角度 尾段
//
//	//------- 为下一点准备, 空出thisplineA,Banglet -----
//	pLineInfo->lastBangle0	= BladeEndAngle;	// thisAnglet; 由于 PF已到 BladeEndAngle, 已提前转到位，所以 lastBangle0 需设为 BladeEndAngle, 否则出错
//	pLineInfo->Bangle0 		= BladeEndAngle;
//	pLineInfo->lastpline  	= thispline;
//
//	return pM;
//}


//------ 根据曲率 补偿 轮刀 抬刀 ---------
#define MAXCURVATURE 3.8

void InsertpPointtoMotionCode(kMotionCode *pM,const psHpglLine  thispline,F32 vel,F32 anglet0) // dtangle 为  1mm 分段 准备，为 调整 kz 用/ 含 有 F_CA 分 3 点 ,F_AA >120 度 会  自动 分点 。PD 不分 点
{
	pM->laserPwr = thispline->laserPwr;	// 保存功率 值
	pM->v0 		= vel;	// 速度 限止
	pM->bVelCtr = 0;
	pM->xe 		= thispline->Pos.LxPos; // F_CA 时, R 终点; //pps
	pM->ye 		= thispline->Pos.LyPos; // F_CA 时, R 终点; //pps
	pM->anglet 	= thispline->anglet; //units: 弧度 目标角
	pM->Sxy 	= thispline->arcs;  // F_CA 时 需鸱  pps
	if(pM->Expand < 1.0) { ESTOP0; pM->Expand = 1.0; }
	pM->bbi 	= thispline->anglet - anglet0;	// 弧度 ，  dtangle 为  1mm 分段 准备，为 调整 kz 用。暂 存与 bbi 中
	//多段圆 的拆分 在 下面 实现
	if( thispline->nCommandID == F_AA)	// 弧
	{
		pM->LineType =  MUTIARC;	//属
		pM->angle 	= 	thispline->angle;	//units:弧度, 圆心角
		pM->r 		= 	thispline->r;
	}
	else	//  PD.  线
	{
		pM->LineType = MUTILINE;
		pM->angle = 0.0;	//units:,
		pM->r = 0.0;
		//pM->Du = FtoINT( -(F32)thispline->du*2.5*Ufactor); // 取负值 , 因为 正为 上抬
	}
}

// 含 有 F_CA 分 3 点 ,F_AA >120 度 会  自动 分点 。PD 不分 点
kMotionCode * InsertPointByLineA(kMotionCode *pM,int *pCnt,const pArcPathToCode pLineInfo) // 含 有 F_CA 分 3 点 ,F_AA >120 度 会  自动 分点 。PD 不分 点
{
	psHpglLine  thispline = pLineInfo->thispline;
	//F32 vel = pLineInfo->thispline->hpglvel ; // 速度 限止
	F32 Burstdtangle = thispline->anglet - thispline->angle - pLineInfo->Bangle0;  // dtangle 保存 在 bbi, 为  1mm 分段 准备，为 调整 kz 用
	InsertpPointtoMotionCode(pM,thispline,0.0,pLineInfo->Bangle0);  //v0=0,bVelCtr=0,xe,ye,anglet,Sxy,bbi(dtangle);
	if( thispline->nCommandID == F_AA )	 // 多 段 弧  不分点, 在 ArcandCIASpliet 中分线 (至少 3 段 弧, 变为 MUTIARC)
	{
		pM->x0 		= pLineInfo->lastpline->Pos.LxPos; //  R 起点; //pps
		pM->y0 		= pLineInfo->lastpline->Pos.LyPos; //  R 起点; //pps
	}
	//--------- 拆分 ---PD 不拆分 ，拆分 F_CA,F_AA----------
	pM = ArcandCIASpliet(pM,pCnt,Burstdtangle);	// 突变 角 平分到 弧中.  只分 F_AA,F_CA 的线。 pM,pCnt 已 自动 指 向 下一条. CIA, 及 AA>120 度 的 分 线 , 在pM 中 进行

	// ---------
	// pM++; 不需要 ，否则 出错

	return pM;
}



//kMotionCode * SplitlastpM_1mm(kMotionCode *lastpM,int *pCnt,F32 thisdtangle) //const pArcPathToCode pLineInfo // 拆分 上段 pM . 分 尾 点  1ms
//{
//	kMotionCode *pM = lastpM;
//	F32 _1mmpps,_3mmpps;
//	I32	dx,dy;
//	// F32 x0,y0; // 可以 不用 , 因为 下 一步 是将 上点的 尾 做为 本点 的起点
//
//	if(lastpM->LineType == MUTILINE || lastpM->LineType == MUTIARC) // 弧   线   分段
//	{
//		_1mmpps = FtoINT(1.0/Precision);
//		_3mmpps = FtoINT(_1mmpps * 3.0);
//		if(lastpM->Sxy > _3mmpps && fabs(thisdtangle) > 0.122) // 上段 长度 > 2mm 且 本 段 变化 角 > 7度
//		{
//			ArcPos arc; int bOk;
//			F32 x0,y0;
//			if(pM->LineType == MUTIARC){
//				if((pM-1)->LineType == LINEPENDOWN)	{ x0 = pM->x0; 		y0 = pM->y0; }  // 落刀，表示  已到 最前端
//				else								{ x0 = (pM-1)->xe;	y0 = (pM-1)->ye; }
//				bOk = GetArc(&arc,x0,y0,pM->xe,pM->ye,pM->angle); // 弧计算
//				if(!bOk){ ESTOP0;  pM->LineType = MUTILINE;		pM->angle = 0.0;	}
//			}
//			pM[1] = pM[0];	// copy pM
//			if(lastpM->LineType == MUTIARC) // 圆弧 分 1mm
//			{	//----- 不成 弧 变 线后 跳过 当前  点----------
//				F32 kx				= _1mmpps/pM->Sxy;
//				F32 _1mmdangle 		= kx* pM->bbi;	// 1mm 对应的  变化  角
//				F32 _1mmddu			= FtoINT(pM->Du *kx);
//				F32 _1mmangle		= kx* pM->angle;	// 1mm 对应 的 圆 角
//				F32 Direcangle 		= arc.anglet - _1mmangle; /* 圆 */
//				//------ 分点  以 _1mmangle 分点  ----------
//				if( lastpM->Sxy > _3mmpps*2) // 长度够  6mm. 上段 变化 角 < 7 度 或 是 弧， 则 分 出 1mm
//				{
//					pM->xe  			= FtoINT(arc.bi + arc.r * cos(Direcangle));		 /*  弧 中 点*/
//					pM->ye  			= FtoINT(arc.Expand + arc.r * sin(Direcangle)); /*  弧 中 点*/
//					pM->anglet 			-= _1mmdangle;	// 减 1mm 对应 的变化 角 .  anglet0 + sumanglet; /* units:弧度 目标角 */
//					pM->angle 			-= _1mmangle;	//ddangle; 	/*units:弧度, 圆心角*/
//					pM->Du				-= _1mmddu;
//					pM->Sxy				-= _1mmpps;		//dsxy;
//					pM->bbi				-= _1mmdangle;	// dangle 为变化角.  为  1mm 分段 准备，为 调整 kz 用。
//					//-------下一点 ------------
//					//x0 = pM->xe; // 可以 不用 , 因为 下 一步 是将 上点的 尾 做为 本点 的起点
//					//y0 = pM->ye;
//					pM++;
//					(*pCnt)++;
//					//------ 最后一段 ,  _1mm 段 , --------------
//					//pM->x0 				= x0; // 可以 不用 , 因为 下 一步 是将 上点的 尾 做为 本点 的起点
//					//pM->y0				= y0;
//					pM->angle 			= _1mmangle;	//units:弧度, 圆心角
//					pM->Sxy				= _1mmpps;	//ddarcs; // 长度
//					pM->Du				= _1mmddu;  // 高度值
//					pM->bbi				= _1mmdangle;	// dtangle 为  1mm 分段 准备，为 调整 kz 用。
//				}
//
//			}
//			else // MUTILINE 分 1mm
//			{
//				F32 kx				= _1mmpps/pM->Sxy;
//				F32 _1mmdangle 		= kx* pM->bbi;	// 1mm 对应的  变化  角
//				F32 _1mmddu			= FtoINT(pM->Du *kx);
//				//------ 分点   , 修改 首点 ----------
//				if(fabs(pM->bbi) < 0.122 )  // 上段 变化 角 < 7 度 或 是 弧， 则 分 出 1mm
//				{
//					GetOverdtPos(_1mmpps,pM->anglet,&dx,&dy); //
//					pM->xe 			-=  dx;
//					pM->ye 			-=  dy;
//					pM->anglet 		-= _1mmdangle;	 //units: 弧度
//					pM->Sxy			-= _1mmpps;	//pVal[i].arcs;	// ddarcs; // 长度
//					pM->Du			-= _1mmddu;
//					pM->bbi 		-= _1mmdangle;	//为  1mm 分段 准备，为 调整 kz 用
//					//-----指 向 下 一点 ----------
//					pM++;
//					(*pCnt)++;
//
//					//------ _1mm 段 , --------------
//					pM->Sxy			= _1mmpps;	//ddarcs; // 长度
//					pM->Du			= _1mmddu;  // 高度值
//					pM->bbi 		= _1mmdangle;	// 为  1mm 分段 准备，为 调整 kz 用
//				}
//			}
//		}
//	}
//	return pM+1; // 返回 指向 加 点后 的下一点
//}


//----- 以 thispline 为  基础 ， chefenlen 拆分 ----------------
//kMotionCode * InsertpLineToMotionCode(kMotionCode *pM,int *pCnt,const pArcPathToCode pLineInfo,const Cutter2DPos *pEndPos,F32 chefenlen,F32 Banglet)
//{
//	int cnt1,cnt,bOk;
//	F32 dlen,lineAnglet0,kx,Burstdtangle;
//	ArcPos  arc;
//	psHpglLine thispline 	= pLineInfo->thispline;
//	F32 		vel 		= pLineInfo->thispline->hpglvel;
//	sHpglLine  thisline 	= *thispline;
//
//	//--------------------------------------
//	dlen = thispline->arcs - chefenlen;
//	if(dlen < 0.0)	{if(dlen > 1.0) ESTOP0; chefenlen = thispline->arcs;}	// 拆 分 长度  大于 arcs 则出错
//	//----- 将 当 前 段 写入 thisline 中 ----------
//	thisline.Pos 	= *pEndPos;			// 尾点 座标
//	thisline.arcs 	= chefenlen;	// 拆 分 长度
//	thisline.anglet = Banglet;		// 终 止 角
//	kx 				= chefenlen/thispline->arcs;
//	thisline.angle 	= thispline->angle * kx;		// 拆 分 长度 对应的 圆心角
//	thisline.du		= thispline->du * kx;	//chefenlen/thispline->arcs ;
//	//----- 将   thisline 插入  pM 中  ----------
//	lineAnglet0 	= thisline.anglet - thisline.angle;
//	Burstdtangle 	= lineAnglet0 - pLineInfo->Bangle0;
//	//dta = Burstdtangle + thisline.angle; // 含 圆 心角,为  1mm 分段 准备，为 调整 kz 用
//	InsertpPointtoMotionCode(pM,&thisline,vel,pLineInfo->Bangle0);  // arc 需 修改 bbi (变化 角）。 将 thispline vel 插入 pM 中
//	if( thispline->nCommandID == F_AA )	// 多 段 弧  不分点, 在 下面 函数 中分线 (至少 3 段 弧, 变为 MUTIARC)
//	{
//		pM->x0 		= pLineInfo->lastpline->Pos.LxPos; //  R 起点; //pps
//		pM->y0 		= pLineInfo->lastpline->Pos.LyPos; //  R 起点; //pps
//		bOk 		= GetArc(&arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // 弧计算
//		if(!bOk)	{ pM->LineType = MUTILINE; pM->angle = 0.0; }	// 需 转换 为 线段
//	}else { if(thispline->angle != 0.0 )  ESTOP0; }	// 出错
//
//	//----分 段 - pM 按 10 度 细分 成 cnt 段 ， 并插入 motioncode 中 ---------
//	if(pM->LineType != MUTILINE)	cnt = FtoINT(fabs(Burstdtangle)/0.139);	// 弧 8 度 - 分
//	else							cnt = FtoINT(fabs(Burstdtangle)/0.174);	// 线 10 度 - 分
//	if(cnt > 10)	cnt = 10;
//	cnt1 = chefenlen/(0.1/Precision);
//	cnt = min(cnt1,cnt);
//	if(cnt > 1)	{
//		if(pM->LineType == MUTIARC){
//			int bToline = 0;
//			F32 slen = pM->Sxy /cnt;
//			F32 _04mm = 0.4/Precision;
//			if(slen < _04mm ) { 	bToline = 1;	}  // 太短 则变为  线
//			//else		ESTOP0;  // debug, 按 圆弧分
//			pM = ArcSpliteByCnt(pM,pCnt,Burstdtangle,cnt,bToline,&arc);  // 1 表示 分段 后 全转 换为 MUTILINE, 0 表示 不转换
//		}else{
//			pM = LineSpliteByCnt(pM,pCnt,Burstdtangle,cnt); // 继续 拆 分  cnt 段, 段中 的 pM->bbi 即是 dtangle
//		}
//	}
//	//------ 指 向 下一条  ----------
//	pM++;
//	(*pCnt)++;
//	//---------------------
//	return pM;
//}


typedef struct _AngleSplite_{
	F32 Angle_K;		// 线/角 系数  dtangle = linelen *Angle_K
	F32 lastdtAngle;	// 已走线长度
	F32 dtAngle_All;	// 总突变变化角 （不含圆心角)， 当 dtangle >= dtAngle_All 时，Angle_K 清 0
	F32 Banglet;		// 需到的 平衡角( 绝对角值)	， 检测用
	F32 absBanglet;			// 本线段 长 ，检测用
	F32 angle;		// 本段 圆心角 变化值, 无渐变过程，与 暂变量 dtAngle_All 叠加使用
}SpliteLenAngle;  // 随 长度 角度 暂变型

SpliteLenAngle  LenAngle[11];	//={{0.0,0.0,0.0,0.0},{0.0,0.0,0.0,0.0}};	// 共 10 个，最多拆分 10次

void InsertSpliteAngle(F32 angle_k,F32 dtangle_all,F32 angle ) // 插入一个拆分角
{
	int i;
	if(angle_k == 0.0)  {  return; } // 不用插入
	for(i=9;i>0;i--) // 移动
	{
		if(LenAngle[i-1].Angle_K == 0) continue;
		LenAngle[i] = LenAngle[i-1];
	}
	LenAngle[0].Angle_K = angle_k;
	LenAngle[0].dtAngle_All = dtangle_all;
	LenAngle[0].lastdtAngle = 0.0;	// 已拆分角度值
	//LenAngle[0].Banglet		= AllBanglet;	// 刀锋最终需到的方向( 绝对角值)	， 检测用
	LenAngle[0].angle 		= angle;	// 圆心角 比例

}

void ClearSpliteAngles()	//清  除 所 有拆分 角 (F32 angle_k,F32 splitedangle,F32 dtangle_all)
{
	int i;
	for(i=0;i<11;i++)
	{
		LenAngle[i].Angle_K = 0.0;
	}
}

F32 GetorFillSplitedtAngle(F32 sx,int bchg)	// int bEnd  // 取 角度 累加值
{
	F32 SpliteAngles[10];
	F32 tmpangle;
	int i;
	F32 dtangles  = 0.0;

	//------- 非 最尾一段, 按长度计算 累加 值 ----------
	dtangles  = 0.0;
	for(i=0;i<9;i++) // 只算 前  9 段
	{
		if(LenAngle[i].Angle_K == 0.0  )	break;
		SpliteAngles[i]  = sx* LenAngle[i].Angle_K;	// Angle_K 可能是负值
		tmpangle = LenAngle[i].lastdtAngle + SpliteAngles[i];
		if(fabs(tmpangle) >= fabs(LenAngle[i].dtAngle_All)) { // 角度 拆分 完成
			SpliteAngles[i]  = LenAngle[i].dtAngle_All-LenAngle[i].lastdtAngle;
			if(bchg)	LenAngle[i].Angle_K = 0.0;	//角度 拆分 完成，清 0
		}
		dtangles += SpliteAngles[i];	// 累加到 所有线 变化 角 总值 中
		if(bchg)	LenAngle[i].lastdtAngle += SpliteAngles[i];	// 累加到 i 线段 变化 角总角 中

	}
	//--- 最后 一段， 需全加 后 清 0  ------
	if(LenAngle[9].Angle_K != 0.0)	{
		SpliteAngles[9]  = LenAngle[9].dtAngle_All-LenAngle[9].lastdtAngle;
		if(bchg)	LenAngle[9].Angle_K = 0.0;	//角度 拆分 完成，清 0
		dtangles += SpliteAngles[9];	// 累加到 变化 角中
	}
	return dtangles;
}

F32 GetSplitedtAngle(F32 sx)	// 只取值。 int bEnd  // 取 角度 累加值
{
	F32 dtangle = GetorFillSplitedtAngle(sx,0); // 只取数，不修改数
	return dtangle;
}

F32 GetandFillSplitedtAngle(F32 len)	// int bEnd  // 取 角度 累加值
{
	F32 dtangle = GetorFillSplitedtAngle(len,1); // 取数  并 修改数
	return dtangle;
}

F32 GetRealSxbyMaxoffset_Limit(F32 sx,F32 angle,F32 anglet0,F32 targetAnglet,int *bchg,F32 *realDtangle)  //angle:圆心角。 targetAnglet :目标角
{
	F32 dtangle,anglet,Banglet0,ddangle;
	F32 Sreal;	// 实际变化量

	//---------取 Sx 对应的 角-------------
	*bchg = 0; *realDtangle = 0.0;
	if(sx <1.0) { ESTOP0; return 0.0; }
	Banglet0 = anglet0 + angle;	// 固定 终止 角位置
	dtangle = GetSplitedtAngle(sx);	// 取 sx对应的偏移角
	*realDtangle = dtangle;
	//----------范围限定 --targetAnglet 为 最终角 ----------
	anglet = anglet0 + angle + dtangle; // 加入变化 角
	ddangle = targetAnglet - anglet;	// 角度 最大偏差值
	if(fabs(ddangle)>1.14 ) {  //防止出错， 偏移角 最大需取  65度，因为 圆弧最大偏转 57度
		//ESTOP0;	// debug
		if(ddangle < 0.0) 	ddangle = -1.0; 	// 最大 57 度
		else				ddangle = 1.0;
		anglet	= targetAnglet - ddangle;
		*realDtangle = anglet - Banglet0; //重算 最终角 角度
		*bchg = 1;
	}
	//------- 填充数据 ------------
	Sreal = sx;
	if(*bchg){  // 需范围调整
		ddangle = dtangle *(*realDtangle);
		if(ddangle < 0.0)	//出错。 异号处理,
		{
			ESTOP0;  //出错。

		}else{	// 同号  或 0.0
			if(fabs(dtangle) < 0.00001 || fabs(*realDtangle) < 0.00001 ) //0 处理。 极小值处理
			{
				ESTOP0;  // debug

			}else{  // 两个有值
				Sreal = sx * (*realDtangle)/dtangle; if(Sreal <0.0) { ESTOP0; Sreal = - Sreal; }
				if(Sreal - sx < -0.00001) ESTOP0;	// 出错
			}
		}
	}
	return Sreal;
}

F32 GetorFillSplitedtAngle_all(int bchg) // 取 可 填充 所有 数据
{
	int i;
	F32 SpliteAngles[10];
	F32 dtangles = 0.0;

	for(i=0;i<10;i++)
	{
		if(LenAngle[i].Angle_K == 0.0)	break;
		SpliteAngles[i]  = LenAngle[i].dtAngle_All-LenAngle[i].lastdtAngle;
		dtangles += SpliteAngles[i];	// 累加到 所有线 变化 角 总值 中
		if(bchg)	LenAngle[i].Angle_K = 0.0;	//角度 拆分 完成，清 0
	}
	return dtangles;	// 返回 总变化 角值
}

F32 GetandFillSplitedtAngle_all() // 取值 并 填充 所有 数据
{
	F32 dtangle = GetorFillSplitedtAngle_all(1);	// 取值 并修改
	return dtangle;
}

F32 GetSplitedtAngle_all() // 只 取 数
{
	F32 dtangle = GetorFillSplitedtAngle_all(0);	// 取值  不 修改
	return dtangle;
}

int IsLenAngleOk(F32 dtangle1,F32 dtangle2) // 角度正确性检测
{
	F32 dta;
	dta = fabs(dtangle1-dtangle2);
	if(dta > 0.001) { ESTOP0;  return 0;}
	return 1;	// 返回正确
}

//-------------------------------------------------------------
F32 GetArcComAngle(F32 CheiFengLen,F32 r,F32 GradeKx) // 求  本次 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
{

	F32 thisArcComAngle; // 最大补偿角
	//F32 gradex;

	// GradeKx 范围：0.25~2.0
	if(GradeKx < 0.25 ||  GradeKx > 2.0)  { ESTOP0; GradeKx = 1.0; }
	if(CheiFengLen < 0.0 || GradeKx <0.0)  ESTOP0;
	//gradex = GradeKx * 0.5 + 0.5;	//0.6125~1.0
	thisArcComAngle= GetArcComAngle_A(CheiFengLen,r,GradeKx); // r为负则输出 负。  最大  旋转补偿 偏移 角 值
	return thisArcComAngle;
}

//当非弧时,Banglet=thispline->anglet;
F32 InsertThisplineAngle(F32 angleBust,pArcPathToCode pLineInfo ,F32 allBanglet,F32 sx,F32 angle,F32 Bangle0)	// ArcangleBust 为 本次 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
{
	F32 dtangle,angle_k;	//arcAngle_k;
	F32 dtangles,Doneangle,thisBanglet;

	//ESTOP0;
	dtangle = angleBust;// 线突变角。  dtangle = thispline->anglet - pLineInfo->lastlineAnglet - thispline->angle;	// 计算 本线段 突变角
	//  注：刀沿弧转动 的补偿量 需减掉，如式	Banglet = thispline->anglet - ArcangleBust; ArcangleBust为 刀沿弧转动 的补偿量
	//dtangle -= ArcangleBust; //注：本次弧度突变与 角度突变值 是相减的
	angle_k = dtangle/fabs(pLineInfo->CheiFengLen ); //* (pLineInfo->GradeK)); // GradeK 范围：0.25~2.0
	InsertSpliteAngle(angle_k,dtangle,angle);	// 突变角 需加入 暂变过程。
	dtangles 	= GetSplitedtAngle_all(); // 只 取 数 不修改
	//--------以 测试 用 ------------
	Doneangle  = GetSplitedtAngle(sx);	// 计算本次 走 的 角度
	thisBanglet = Bangle0 + angle + Doneangle;
	LenAngle[0].Banglet = thisBanglet;	// 保存
	//angle0 		= allBanglet - angle - dtangles; 	// 计算起始角
	//if(fabs(Bangle0 - angle0) > 0.0001)  ESTOP0; 	// 出错 ， 可能有错误
	LenAngle[0].absBanglet = allBanglet ;	// 计算本次需到的 角度

	return dtangles;	// 返回 总变化 角
}

// ------- 更 改为  thisArcComAngle时， 修改 LenAngle[0] 时使用。 此时 还未拆分才能正确-----
F32 ChgThisplineAngle(pArcPathToCode pLineInfo,F32 thisArcComAngle,F32 Banglet,F32 sx,F32 Bangle0,F32 angle)	// 修改  LenAngle[0]的 ComAngle为 thisArcComAnngle. ArcangleBust 为 本次 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
{
	F32 dtangle,angle_k;
	F32 dtangles;
	//F32 angle0; //Doneangle;

	if(LenAngle[0].Angle_K == 0.0 || LenAngle[0].lastdtAngle != 0.0)	ESTOP0;	// 出错
	dtangle = LenAngle[0].dtAngle_All - pLineInfo->lastArcComAngle + thisArcComAngle ;
	angle_k = dtangle/fabs(pLineInfo->CheiFengLen); //  * (pLineInfo->GradeK)); // GradeK 范围：0.25~2.0
	LenAngle[0].Angle_K 		= angle_k;
	LenAngle[0].dtAngle_All 	= dtangle;
	LenAngle[0].lastdtAngle 	= 0.0;	// 已拆分角度值
	dtangles = GetSplitedtAngle_all(); // 只 取 数 不修改

	if(fabs(LenAngle[0].absBanglet - Banglet) > 0.001) { ESTOP0; LenAngle[0].absBanglet = Banglet ;}	// 计算本次需到的 角度
	//angle0 		= Banglet - angle - dtangles; 	// 计算起始角
	//if(fabs(Bangle0 - angle0) > 0.001)  ESTOP0; 	// 出错 ， 可能有错误
	//Doneangle  = GetSplitedtAngle(sx);	// 计算本次 走 的 角度
	//if(fabs(Banglet - LenAngle[0].Banglet) > 0.001 )	ESTOP0;  // 出错  检测

	return dtangles;	// 返回 总变化 角
}

// 将 截取 LL 长弧存入 pM 中, dtangle 为 线 角突变值
F32 InterceptArcpMby_LL(const ArcPos *parc,kMotionCode *pM,F32 LL,F32 Bangle0,F32 dtangle,F64 *parc_angle0)	// 将 pM 截取	 为 LL 长，突变角 为 dtangle 的 pM, 起始角 Bangle0
{
	F32 ddangle,ddu,Direcangle;

	if(pM->LineType != MUTIARC)	ESTOP0;  // 非 弧 则出错
	pM->bVelCtr 	= 0;  // 圆弧   设为 0
	ddangle 		= pM->angle * LL/pM->Sxy; //  圆心角。 计算 xe,ye 用
	ddu				= 0.0; //FtoINT(pM->Du *  LL/pM->Sxy);
	//dtangle			= GetSplitedtAngle(LL); // 取暂变值, 不修改 AngleLen
	Direcangle		= parc->angle0+ ddangle; 	// 圆弧中
	pM->xe  		= FtoINT(parc->bi + parc->r * cos(Direcangle)); //圆centerx = arc.bi;  弧 中 点
	pM->ye  		= FtoINT(parc->Expand + parc->r * sin(Direcangle)); //  圆c entery = arc.Expand 弧 中 点
	pM->anglet 		= Bangle0 + ddangle + dtangle; // 终止角 = 起始角+ 突变角 + 圆心角。 units:弧度 目标角
	pM->angle 		= ddangle; 	/*units:弧度, 圆心角*/
	//pM->Du			= ddu ;
	pM->Sxy			= LL;
	pM->bbi			= ddangle + dtangle;	// 为 调整 kz 用。
	*parc_angle0	= Direcangle; 	//下段弧 起始角 （法相)
	return 			pM->anglet;		//下段线 起始角 (切向）
}
//---拆分 弧 pM为 几段 pM， 调用前pM->anglet需正确 ----------
kMotionCode * SpliteArcpMtopMs(const ArcPos *parc,kMotionCode *pM,int *pCnt,F32 RealSpliteSx,F32 Bangle0,int cnt) //调用前pM->anglet需正确。 RealSpliteSx 用于角度地算
{
	F32 Direcangle,ddangle,dtangle;
	F32 sumanglet	= 0.0;
	F32 sumdangle 	= 0.0;
	F32	sumdu 		= 0.0;
	F32 ddu			;

	int i;
	F32 sxy,dsxy,Banglet;
	kMotionCode sM,*psM;

	//-------------pM->anglet 必须正确， 否则 出错  -------------
	sM = *pM; //
	psM = &sM;	 // 指向 数据体

	//---------检测 pSM->Sxy 暂变距离 是否够--------------
	if(psM->LineType != MUTIARC) { ESTOP0;	psM->LineType = MUTIARC; } // 出错
	ddu			= 0.0; //FtoINT(psM->Du/cnt);	// 高度 值 平分
	ddangle 	= psM->angle/cnt; // 因定角 ，圆心角
	dsxy 		= RealSpliteSx/cnt;	// 计算 暂停角 用长度
	sxy  		= psM->Sxy/cnt; // 实际拆分长度
	//---- 分 点 ----------------
	for(i=0;i<cnt-1;i++) // 新点  MUTICA 全 换算  MUTIARC
	{
		*pM = *psM;
		pM->bVelCtr 	= 0;  // 圆弧  设为 0
		sumdangle 		+= ddangle;				// 圆心角。 计算 xe,ye 用
		Direcangle		= parc->angle0+ sumdangle; 	// 圆弧中
		pM->xe  		= FtoINT(parc->bi + parc->r * cos(Direcangle)); //圆centerx = arc.bi;  弧 中 点
		pM->ye  		= FtoINT(parc->Expand + parc->r * sin(Direcangle)); //  圆c entery = arc.Expand 弧 中 点
		dtangle			= GetandFillSplitedtAngle(dsxy); // 取暂变值
		sumanglet 		+=	dtangle;  // 突变角和
		pM->anglet 		= Bangle0 + sumdangle + sumanglet; /* units:弧度 目标角 */
		pM->angle 		= ddangle; 	/*units:弧度, 圆心角*/
		//pM->Du			= ddu;
		sumdu 			+= ddu;
		pM->Sxy			= sxy;
		pM->bbi			= ddangle + dtangle;	// 为 调整 kz 用。
		//----------
		pM++;
		(*pCnt)++;
	}
	//------ 最后一段 , --------------
	*pM = *psM;  // 初始化
	pM->bVelCtr 	= 0;  // 圆弧  设为 0
	Banglet 		= Bangle0 + sumdangle + sumanglet; //最后一段 起始角
	//pM->xe  		 ;	// 圆 终 点 , 不修改
	//pM->ye  		 ;	//  圆 终 点, 不修改
	//pM->anglet	 ;  // 不修改
	dtangle			= GetandFillSplitedtAngle(dsxy); // 取暂变值, 保证 修改 LenAngle暂变 角数组
	if(fabs(Banglet + dtangle + ddangle - pM->anglet) > 0.001)  ESTOP0; // debug
	pM->angle 		= psM->angle - sumdangle; 	//units:弧度, 圆心角
	pM->Sxy			= sxy;	//ddarcs; // 长度
	//pM->Du			-= sumdu;
	pM->bbi			= pM->anglet - Banglet;	// 为 调整 kz 用。
	//----------
	pM++;
	(*pCnt)++;
	return pM;
}

//F32 InterceptLinepMby_LL(const Cutter2DPos *pPos,kMotionCode *pM,F32 LL,F32 Bangle0,F32 dtangle,I32 *premDu)	// 将 pM 截取	 为 LL 长，突变角 为 dtangle 的 pM, 起始角 Bangle0
//{
//	F32 ddu,ddangle,dx,dy;
//
//	ddangle 		= 0.0;	//pM->angle * LL/pM->Sxy; //  圆心角。 计算 xe,ye 用
//	pM->bVelCtr 	= 0;  // 线段  设为 0
//	ddu				= FtoINT(pM->Du *  LL/pM->Sxy);
//	*premDu 		= pM->Du - ddu;
//	GetOverdtPos(LL,pM->anglet,&dx,&dy); // 采用 本身的 anglet 分点
//	pM->xe 			= pPos->LxPos + dx;
//	pM->ye 			= pPos->LyPos + dy;
//	pM->anglet 		= Bangle0 + ddangle + dtangle; // 终止角 = 起始角+ 突变角 + 圆心角。 units:弧度 目标角
//	pM->angle 		= ddangle; 	/*units:弧度, 圆心角*/
//	pM->Du			= ddu ;
//	pM->Sxy			= LL;
//	pM->bbi			= ddangle + dtangle;	// 为 调整 kz 用。
//	return 			pM->anglet;		//下段线 起始角 (切向）
//
//}

//---拆分 弧 pM为 几段 pM， 调用前pM->anglet需正确 ----------
//kMotionCode * SpliteLinepMtopMs(const Cutter2DPos *pPos,kMotionCode *pM,int *pCnt,F32 RealSpliteSx,F32 Bangle0,int cnt) //调用前pM->anglet需正确。 RealSpliteSx 用于角度地算
//{
//	F32 ddu,dx,dy;
//	F32 dtangle;
//	int i;
//	F32 sxy,dsxy,Banglet;
//	kMotionCode sM,*psM;
//	F32 sumsxy = 0.0;
//	F32 sumanglet	= 0.0;
//	F32	sumdu 		= 0.0;
//
//	//-------------pM->anglet 必须正确， 否则 出错  -------------
//	sM = *pM; //
//	psM = &sM;	 // 指向 数据体
//
//	//---------检测 pSM->Sxy 暂变距离 是否够--------------
//	if(psM->LineType != MUTILINE) { ESTOP0;	psM->LineType = MUTIARC; } // 出错
//	ddu			= FtoINT(psM->Du/cnt);	// 高度 值 平分
//	dsxy 		= RealSpliteSx/cnt;	// 计算 暂停角 用长度
//	sxy  		= psM->Sxy/cnt; // 实际拆分长度
//	//---- 分 点 ----------------
//	for(i=0;i<cnt-1;i++) // 新点  MUTICA 全 换算  MUTIARC
//	{
//		*pM = *psM;
//		pM->bVelCtr = 0;  // 线段  设为 0
//		sumsxy 			+= sxy;
//		GetOverdtPos(sumsxy,pM->anglet,&dx,&dy); // 采用 本身的 anglet 分点
//		pM->xe 			= pPos->LxPos + dx;
//		pM->ye 			= pPos->LyPos + dy;
//		dtangle			= GetandFillSplitedtAngle(dsxy); // 取暂变值
//		sumanglet 		+=	dtangle;  // 突变角和
//		pM->anglet 		= Bangle0  + sumanglet; /* units:弧度 目标角 */
//		pM->angle 		= 0.0; 	/*units:弧度, 圆心角*/
//		pM->Du			= ddu;
//		sumdu 			+= ddu;
//		pM->Sxy			= sxy;
//		pM->bbi			= dtangle;	// 为 调整 kz 用。
//		//----------
//		pM++;
//		(*pCnt)++;
//	}
//	//------ 最后一段 , --------------
//	*pM = *psM;  // 初始化
//	pM->bVelCtr = 0;  // 线段  设为 0
//	Banglet = Bangle0 + sumanglet; //最后一段 起始角
//	//pM->xe  		 ;	// 圆 终 点 , 不修改
//	//pM->ye  		 ;	//  圆 终 点, 不修改
//	//pM->anglet	 ;  // 不修改
//	dtangle			= GetandFillSplitedtAngle(dsxy); // 取暂变值, 保证 修改 LenAngle暂变 角数组
//	if(fabs(Banglet + dtangle - pM->anglet) > 0.001)  ESTOP0; //出错  debug
//	pM->angle 		= 0.0; 	//units:弧度, 圆心角
//	pM->Sxy			= sxy;	//ddarcs; // 长度
//	pM->Du			-= sumdu;
//	pM->bbi			= pM->anglet - Banglet;	// 为 调整 kz 用。
//	//----------
//	pM++;
//	(*pCnt)++;
//	return pM;
//}

//InterceptLinepMby_LL
//kMotionCode * PD_Splite(const psHpglLine thispline,const pArcPathToCode pLineInfo,F32 dtangle_all,kMotionCode *pM,int *pCnt)
//{
//
//	F32 _03dpps;
//	Cutter2DPos startPos;
//	//F32 Banglet;
//
//
//	_03dpps = FtoINT(0.3/Precision);
//	if(thispline->nCommandID != F_PD )  ESTOP0;	// 出错
//	//------- 先 加入 pM, 为分段准备。再 分 为 3 段 弧  ，然后再细分 -------------
//	IniMotionBylineA(pM,pLineInfo); //初始化 acc,bDir,SpNum
//	InsertpPointtoMotionCode(pM,thispline,thispline->hpglvel,pLineInfo->Bangle0);  // 先整体 插入pM. 终止角尚未计算。暂时为thispline->anglet    arc 需 修改 bbi。 dtangle 为  1mm 分段 准备，为 调整 kz 用。save in bbi. 将 thispline vel 插入 pM 中
//	startPos.LxPos = pM->x0 	= pLineInfo->lastpline->Pos.LxPos; //  R 起点; //pps
//	startPos.LyPos = pM->y0 	= pLineInfo->lastpline->Pos.LyPos; //  R 起点; //pps
//	//------- 拆分  ---------------
//	{
//		int cnt1,cnt3,bchg;
//		I32 remdu;
//		F32 LL,spliteSx;	// 乘以系数后的刀宽
//		kMotionCode sM,*psM;
//		sM = *pM; //
//		psM = &sM;	 // 指向 数据体
//		//-------暂变长度 是 乘以系数后的刀宽--------------------
//		LL = (pLineInfo->GradeK)*pLineInfo->CheiFengLen;	//0.5625~1.0, k 用于增加或缩减 刀宽
//		if(thispline->arcs <= (LL+_03dpps)){ //thispline->arcs < _03dpps ||  距离太短 ，只一次 需位
//			//-----1 段 , 然后 拆分 cnt3 段 ---GetAngleDir --------
//			if(pLineInfo->bTailPt)	{// 最尾段 需到位
//				//ESTOP0;
//				spliteSx = LL;	// 分角到 底， 即 thispline->anglet. dtangle_all 需到位,因此 需 以 LL 宽来拆分
//			}else{  //非尾 重算 dtangle_all
//				//ESTOP0;
//				spliteSx = GetRealSxbyMaxoffset_Limit(thispline->arcs,thispline->angle,pLineInfo->Bangle0,thispline->anglet/*-thispline->angle*/,&bchg,&dtangle_all); // 计算 dtangle_all
//			}
//			//------------ 计算 cnt3--拆分 段数 ---------
//			cnt3 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//			if(cnt3 < 1)  cnt3 = 1;
//			*pM = *psM;
//			InterceptLinepMby_LL(&startPos,pM,thispline->arcs,pLineInfo->Bangle0,dtangle_all,&remdu); // 返回终止角。 将 截取 全程arcs 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//			pM->xe = psM->xe;	// 防止误差
//			pM->ye = psM->ye;	// 防止误差
//			pM = SpliteLinepMtopMs(&startPos,pM,pCnt,spliteSx,pLineInfo->Bangle0,cnt3);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//
//		}else{ // 长度够则，分 2 次。先 切 LL cnt1匀分， 然后以 60 度 cnt2 均分 , 再次 以暂变方式回到 thispline->anglet 角
//			//ESTOP0;
//			//----拆分长度： LL/cnt1-----
//			cnt1 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//			if(cnt1 < 1)  {  cnt1 = 1;}
//			//------1。 - 截一段 LL 长的  弧  插入 pM，然后 pM 再 均分,注需 以 psM为源  ，Banglet,arc.angle0为下一次准备---------------
//			*pM = *psM;
//			InterceptLinepMby_LL(&startPos,pM,LL,pLineInfo->Bangle0,dtangle_all,&remdu); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//			pM = SpliteLinepMtopMs(&startPos,pM,pCnt,pM->Sxy,pLineInfo->Bangle0,cnt1);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//			ClearSpliteAngles();	// 清 除上次所有拆分 角 LenAngle
//			//-----2。 ---截剩余长度的 remsx-LL 长 ，终点 必须相等，角度 就是  thispline->anglet -----------
//			spliteSx = thispline->arcs - LL;
//			//cnt2 = 1;
//			*pM = *psM;
//			//Bangle0 = Banglet;
//			pM->Sxy = spliteSx;	// 修改 长度
//			pM->Du 	= remdu;	// u 的相对值， 另外 v,w 不计算，统统为 0
//			pM->bbi	= 0.0;	// 变化角值。 为 调整 kz 用。
//			//pM->anglet 	// 终止角 未变
//			//pM->angle 	// 圆心角未变
//
//			//------ 加入 一个 pM 结构 点 -------
//			pM++;
//			(*pCnt)++;
//		}
//	}
//	return pM;
//}



//kMotionCode * AA_Splite(ArcPos *pArc,const psHpglLine thispline,const pArcPathToCode pLineInfo,F32 dtangle_all,kMotionCode *pM,int *pCnt)
//{
//	F32 Banglet,Bangle0,thisArcComAngle;
//	F32 BurstLineangle,dtangle,_03dpps;
//	ArcPos arc;
//
//
//	_03dpps = FtoINT(0.3/Precision);
//	arc = *pArc;
//	if(thispline->nCommandID != F_AA )  ESTOP0;	// 出错
//	//------- 先 加入 pM, 为分段准备。再 分 为 3 段 弧  ，然后再细分 -------------
//	IniMotionBylineA(pM,pLineInfo); //初始化 acc,bDir,SpNum
//	InsertpPointtoMotionCode(pM,thispline,thispline->hpglvel,pLineInfo->Bangle0);  // v0 先整体 插入pM. 终止角尚未计算。暂时为thispline->anglet    arc 需 修改 bbi。 dtangle 为  1mm 分段 准备，为 调整 kz 用。save in bbi. 将 thispline vel 插入 pM 中
//	pM->x0 		= pLineInfo->lastpline->Pos.LxPos; //  R 起点; //pps
//	pM->y0 		= pLineInfo->lastpline->Pos.LyPos; //  R 起点; //pps
//	//------- 拆分  ---------------
//	{
//		int cnt1,cnt2,cnt3,bchg;
//		F32 LL,spliteSx;	// 乘以系数后的刀宽
//		kMotionCode sM,*psM;
//		sM = *pM; //
//		psM = &sM;	 // 指向 数据体
//		//if(psM->LineType != MUTIARC)  { ESTOP0; 	psM->LineType = MUTIARC; }	// 化为 弧
//
//		//-------暂变长度 是 乘以系数后的刀宽--------------------
//		LL = pLineInfo->CheiFengLen;	//0.5625~1.0, k 用于增加或缩减 刀宽
//		if(pLineInfo->bTailPt)	{// 最尾段 需到位
//			ESTOP0;
//			if(thispline->arcs <= (LL+_03dpps)){ // 最尾段  距离太短 ，需 一次 需位
//				ESTOP0;
//				thisArcComAngle = 0.0;	// 补偿变为 0
//				Banglet 					= thispline->anglet; //Bangle0 = Banglet;
//				dtangle_all 				= ChgThisplineAngle(pLineInfo,thisArcComAngle,Banglet,thispline->arcs,pLineInfo->Bangle0,thispline->angle);	//修改  LenAngle[0]的 ComAngle为 thisArcComAnngle.
//				pLineInfo->lastArcComAngle 	= thisArcComAngle;	// 保存本次值
//				dtangle 					= Banglet - pLineInfo->Bangle0 - thispline->angle; // 变化总角，验证用
//				IsLenAngleOk(dtangle_all,dtangle); //验证。 检测 变化总角 与  LenAngle  角度变化值 是否相等
//				//-----2. 剩余 段 , 拆分 cnt3 段 -----------
//				spliteSx = LL;	//dtangle_all 需到位,因此 需 以 LL 宽来拆分
//				cnt3 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle/2.0)/1.047); // 60 度分, 非第2段， 借用 cnt2 做过程保存。
//				cnt3 = max(cnt3,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt3 < 1)  cnt3 = 1;
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,thispline->arcs,pLineInfo->Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM->xe = psM->xe;	// 防止误差
//				pM->ye = psM->ye;	// 防止误差
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,spliteSx,pLineInfo->Bangle0,cnt3);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//
//			}else	if(thispline->arcs <= (2.2*LL+_03dpps))  // 长度 够， 分 2 次 ,最后一段 归 0
//			{  //拆分长度：  arcs/cnt
//				ESTOP0;
//				// 重新计算 半长的  变化角。 dtangle_all, 及对应的拆分长度 spliteSx.
//				// 该函数计算的是 突变角，所以采用 angle全值， 不影响差值
//				spliteSx = GetRealSxbyMaxoffset_Limit(thispline->arcs/2.0,thispline->angle,pLineInfo->Bangle0,thispline->anglet/*-thispline->angle*/,&bchg,&dtangle_all);
//				if(spliteSx > LL)  spliteSx = LL;  // 全程  角度 暂变
//				cnt1 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle/2.0)/1.047); // 60 度分, 非第2段， 借用 cnt2 做过程保存。
//				cnt1 = max(cnt1,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt1 < 1)  { ESTOP0; cnt1 = 1;}
//				//-----1. 中分 1  段后 再 拆分 cnt1 --------------
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,thispline->arcs/2.0,pLineInfo->Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,spliteSx,pLineInfo->Bangle0,cnt1);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度  算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//				ClearSpliteAngles();	// 清 除上次所有拆分 角 LenAngle
//				//-------- 计算 暂 变 到 anglet 的 变化 值,插入到 LenAgle,为下一步准备 ---------------
//				Bangle0 					= Banglet;
//				thisArcComAngle 			= 0.0;	// 补偿变为 0
//				Banglet						= thispline->anglet;
//				//ddangle 					= thisArcComAngle - pLineInfo->lastArcComAngle ; //本次 弧度 突变值。 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
//				pLineInfo->lastArcComAngle 	= thisArcComAngle;	// 保存本次值
//				//if(Bangle0 != pLineInfo->Banglet ) ESTOP0;
//				BurstLineangle 				= Banglet - Bangle0 - (arc.anglet - arc.angle0);	// 计算 本线段 突变角
//				//pLineInfo->Banglet			= Banglet;  // 不能 赋值 ，应为为中间过程
//				dtangle_all 				= InsertThisplineAngle(BurstLineangle,pLineInfo,Banglet,thispline->arcs/2.0,(arc.anglet - arc.angle0),Bangle0);	//ddangle 为弧度突变角. 本段角度变化值 插入 LenAngle，为计算 最终角 准备。 直线时 Banglet==thispline->anglet
//				//-----2. 剩余 段 , 拆分 cnt3 段 -----------
//				spliteSx = LL;	//dtangle_all 需到位,因此 需 以 LL 宽来拆分
//				cnt3 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle/2.0)/1.047); // 60 度分, 非第2段， 借用 cnt2 做过程保存。
//				cnt3 = max(cnt3,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt3 < 1)  cnt3 = 1;
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,thispline->arcs/2.0,Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM->xe = psM->xe;	// 防止误差
//				pM->ye = psM->ye;	// 防止误差
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,spliteSx,Bangle0,cnt3);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//
//			}else{ // 长度够则，分 3 次。先 切 LL cnt1匀分， 然后以 60 度 cnt2 均分 , 再次 以暂变方式回到 thispline->anglet 角
//				ESTOP0;
//				//----拆分长度： LL/cnt1-----
//				cnt1 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle * LL/thispline->arcs)/1.047); // 60 度分
//				cnt1 = max(cnt1,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt1 < 1)  { ESTOP0; cnt1 = 1;}
//				//------1。 - 截一段 LL 长的  弧  插入 pM，然后 pM 再 均分,注需 以 psM为源  ，Banglet,arc.angle0为下一次准备---------------
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,LL,pLineInfo->Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,pM->Sxy,pLineInfo->Bangle0,cnt1);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//				ClearSpliteAngles();	// 清 除上次所有拆分 角 LenAngle
//				//-----2。 ---截剩余长度的 remsx-LL 长 -----------
//				spliteSx = thispline->arcs - 2*LL;
//				cnt2 = FtoINT(fabs(thispline->angle * spliteSx/thispline->arcs)/1.047); // 60 度分
//				if(cnt2 < 1)  cnt2 = 1;
//				*pM = *psM;
//				Bangle0 = Banglet;
//				Banglet = InterceptArcpMby_LL(&arc,pM,thispline->arcs-2*LL,Bangle0,0.0,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,pM->Sxy,Bangle0,cnt2);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//				//-------- 计算 暂 变 到 anglet 的 变化 值,插入到 LenAgle,为下一步准备 ---------------
//				Bangle0 = Banglet;
//				thisArcComAngle = 0.0;	// 补偿变为 0
//				Banglet = thispline->anglet;	// - (arc.anglet - arc.angle0);	// 减圆心角
//				//ddangle = thisArcComAngle - pLineInfo->lastArcComAngle ; //本次 弧度 突变值。 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
//				pLineInfo->lastArcComAngle 	= thisArcComAngle;	// 保存本次值
//				//if(Bangle0 != pLineInfo->Banglet ) ESTOP0;
//				BurstLineangle 				= Banglet - Bangle0 - (arc.anglet - arc.angle0);	// 计算 本线段 突变角
//				//pLineInfo->Banglet			= Banglet; // 不能 赋值 ，应为为中间过程
//				dtangle_all = InsertThisplineAngle(BurstLineangle,pLineInfo,Banglet,LL,(arc.anglet - arc.angle0),Bangle0);	//ddangle 为弧度突变角. 本段角度变化值 插入 LenAngle，为计算 最终角 准备。 直线时 Banglet==thispline->anglet
//				//-----3。 ---截剩余长 LL 长 -----------
//				cnt3 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				spliteSx = LL;
//				cnt2 = FtoINT(fabs(thispline->angle * spliteSx/thispline->arcs)/1.047); // 60 度分
//				cnt3 = max(cnt3,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt3 < 1)  cnt3 = 1;
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,LL,Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				if(fabs(Banglet-thispline->anglet)>0.001) ESTOP0;	// 可能出错
//				pM->anglet = thispline->anglet; //修改最终角  Banglet = thispline->anglet;
//				pM->xe = psM->xe;	// 防止误差
//				pM->ye = psM->ye;	// 防止误差
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,pM->Sxy,Bangle0,cnt3);	// 将 pM 均分 为 cnt1 段 ,必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//			}
//
//		}else{ // 非 尾点
//			//---- 只2 阶段 ， 暂变到 thisArcComAngle ,然后 匀---------
//			if(thispline->arcs <= (LL+_03dpps))  //thispline->arcs < _03dpps ||  长度 不够， 则按 cnt1 匀分
//			{	//拆分长度：  arcs/cnt
//				//ESTOP0;
//				// 重新计算 半长的  变化角。 dtangle_all, 及对应的拆分长度 spliteSx.
//				// 该函数计算的是 突变角，所以采用 angle全值， 不影响差值
//				spliteSx = GetRealSxbyMaxoffset_Limit(thispline->arcs,thispline->angle,pLineInfo->Bangle0,thispline->anglet/*-thispline->angle*/,&bchg,&dtangle_all);
//				cnt1 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle)/1.047); // 60 度分, 非第2段， 借用 cnt2 做过程保存。
//				cnt1 = max(cnt1,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt1 < 1)  {  cnt1 = 1;}
//				//-----直接拆分  --------------
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,thispline->arcs,pLineInfo->Bangle0,dtangle_all,&arc.angle_t); // 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM->xe = psM->xe;	// 防止误差
//				pM->ye = psM->ye;	// 防止误差
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,spliteSx,pLineInfo->Bangle0,cnt1);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//
//			}else{ // 长度够则，先 切 LL cnt1匀分， 然后以 60 度 cnt2 均分 剩余长度
//				//ESTOP0;
//				//----拆分长度： LL/cnt1-----
//				cnt1 = FtoINT(fabs(dtangle_all)/0.174);	// 10度拆分。 暂变 次数
//				cnt2 = FtoINT(fabs(thispline->angle * LL/thispline->arcs)/1.047); // 60 度分
//				cnt1 = max(cnt1,cnt2);		// 第一阶段 的拆分次数 cnt1
//				if(cnt1 < 1)  {  cnt1 = 1;}
//				//------1。 - 截一段 LL 长的  弧  插入 pM，然后 pM 再 均分,注需 以 psM为源  ，Banglet,arc.angle0为下一次准备---------------
//				*pM = *psM;
//				Banglet = InterceptArcpMby_LL(&arc,pM,LL,pLineInfo->Bangle0,dtangle_all,&arc.angle_t); //会修改 arc.angle0。 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,pM->Sxy+1,pLineInfo->Bangle0,cnt1);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//				ClearSpliteAngles();	// 清 除上次所有拆分 角 LenAngle
//				//-----2。 ---截剩余长度的 remsx-LL 长 -----------
//				spliteSx = thispline->arcs - LL;
//				cnt2 = FtoINT(fabs(thispline->angle * spliteSx/thispline->arcs)/1.047); // 60 度分
//				if(cnt2 < 1)  cnt2 = 1;
//				*pM = *psM;
//				Bangle0 = Banglet;
//				Banglet = InterceptArcpMby_LL(&arc,pM,spliteSx,Bangle0,0.0,&arc.angle_t); //会修改 arc.angle0。 返回终止角。 将 截取 LL 长弧存入 pM 中。 使用完成后, arc.angle0 未变，LenAngle 未变
//				pM->xe = psM->xe;	// 防止误差
//				pM->ye = psM->ye;	// 防止误差
//				//------分线----------
//				pM = SpliteArcpMtopMs(&arc,pM,pCnt,pM->Sxy,Bangle0,cnt2);	// 将 pM 均分 为 cnt1 段 ,LenAngle 需清0-//拆分 弧 pM为 几段 pM. pM->Sxy 用于角度地算，必须配合 InterceptArcpMby_LL
//				arc.angle0 = arc.angle_t;	// 修改弧初始角
//			}
//		}
//	}
//	return pM;
//}

//kMotionCode * CA_Splite(pArcPathToCode pLineInfo,kMotionCode *pM,int *pCnt,const psHpglLine thispline)
//{
//	ArcPos arc;
//	F32 rr,thisArcComAngle,Banglet;
//	F32 BurstLineangle,dtangle_all,dtangle;
//
//
//	//------------- 求  本次 刀沿弧转动与 上次沿弧转动 补偿量的 突变值 -----------------------
//	F_CAtoArc(&pLineInfo->lastpline->Pos,&thispline->Pos,thispline->angle,&arc);	// 负 angle 表示  顺时针 。 多段圆 转换到 arc 中
//	rr = arc.r;
//	if(thispline->angle < 0.0)  rr = -rr; // angle<0 或 r<0 为顺时针
//	thisArcComAngle = GetArcComAngle(pLineInfo->CheiFengLen,rr,1.0);  //(pLineInfo->GradeK),rr为正时返回 正 dtangle,否则为负。  取 偏转 补修值
//	Banglet = thispline->anglet - thisArcComAngle;	// 应转到的方向角
//	//-------- 保存突变角，为 分段 计算暂变 角度准备-------------
//	//ddangle = thisArcComAngle - pLineInfo->lastArcComAngle ; 	//本次 弧度 突变值。 刀沿弧转动与 上次沿弧转动 补偿量的 突变值
//	pLineInfo->lastArcComAngle 	= thisArcComAngle;				// 保存本次值
//	BurstLineangle 				= Banglet - pLineInfo->Banglet - thispline->angle;	//线突变角。   计算 本线段 突变角
//	pLineInfo->Banglet			= Banglet;
//	dtangle_all = InsertThisplineAngle(BurstLineangle,pLineInfo,Banglet,thispline->arcs,thispline->angle,pLineInfo->Bangle0);	//ddangle 为弧度突变角. 本段角度变化值 插入 LenAngle，为计算 最终角 准备。 直线时 Banglet==thispline->anglet
//	dtangle	 	= Banglet - pLineInfo->Bangle0 - thispline->angle; // 变化总角，验证用
//	IsLenAngleOk(dtangle_all,dtangle); //验证。 检测 变化总角 与  LenAngle  角度变化值 是否相等
//
//	//---------弧 AA  拆分 --------------------
//	pM = AA_Splite(&arc,thispline,pLineInfo,dtangle_all,pM,pCnt); 	// 弧线拆分
//
//	return pM;
//}

//kMotionCode *MUTILINE_Splite2Seg(kMotionCode *pM,F32 kx)	// 只拆分 PD  kx 为拆分比
//{
//	//kMotionCode mps;
//	kMotionCode *padd,*pdec;
//	F32	ddx,ddy,ddz,ddu,ddv,ddw,dsxy,dtangle;
//
//	//------ 判断 是否符合 要求 --------------
//	if(pM->LineType != MUTILINE )  { ESTOP0; return pM; } // 不拆分
//	if(kx >= 1.0 || kx <=0.0 ) { ESTOP0; return pM; }	// 直接返回
//
//	//----- MUTILINE---------
//	ddx = FtoINT((pM->xe - (pM-1)->x0)*kx);
//	ddy = FtoINT((pM->ye - (pM-1)->y0)*kx);
//	dtangle = pM->bbi * kx;	// bbi 为角度变化值
//	ddz = FtoINT(pM->Dz * kx);
//	ddu = FtoINT(pM->Du * kx);
//	ddv = FtoINT(pM->Dv * kx);
//	ddw = FtoINT(pM->Dw * kx);
//	dsxy = pM->Sxy * kx;
//	//----- 计算 ----------------------------------
//	*(pM+1) = *pM;	// 复制
//	pdec 			= pM;   			padd 		= pM+1;
//	pdec->xe 		-= ddx;				padd->x0 	= pdec->xe;
//	pdec->ye 		-= ddy;				padd->y0 	= pdec->ye;
//	pdec->anglet 	-= dtangle; 		//padd->anglet 角度 不变
//	pdec->bbi		-= dtangle;			pdec->bbi 	= dtangle; // 为 调整 kz 用。
//	pdec->Dz 		-= ddz;				padd->Dz 	= ddz;
//	pdec->Du 		-= ddu; 			padd->Du 	= ddu;
//	pdec->Dv		-= ddv;				padd->Dv 	= ddv;
//	pdec->Dw		-= ddw; 			padd->Dw 	= ddw;
//	pdec->Sxy		-= dsxy;  			padd->Sxy 	= dsxy;
//	pdec->endVt		= 0.0;	//尾端速 取消 ， 移到 第2 段尾， padd 中
//	pdec->FunFlag	= 0;	//&= ~(0x0F<<1);	//bit1,2,3,4 清0 ，移到了 padd 上
//
//	return (pM+1);
//}

//kMotionCode *   Ahead_PF_Deal(kMotionCode *pMs, int *pCnt, pArcPathToCode pLineInfo) // PF 前端 转向 3 度处理
//{
//	// 转入偏转 3 度（修改 pm->anglet,pLineInfo->Bangle0)，长度不超过 LL(刀宽），若超过 则 切断，新加一点
//	F32 dtangle;
//	kMotionCode *pM = pMs-1;
//
//	//ESTOP0;
//	if(*pCnt <= 2) 	return pMs; // 首段 不处理
//	//---- 修改 pM 点，anglet,bbi -----------
//	if(pM->LineType == MUTIARC || pM->LineType == MUTILINE )
//	{
//		dtangle = mutipline->anglet - pLineInfo->Bangle0;
//		if(fabs(dtangle) >= 1.62) return pMs;	//93 度 夹角太大 不需要调整
//		//-----太长 ，需拆分------------
//		if(pM->Sxy > (pLineInfo->CheiFengLen*1.5 )){ // 太长 ，需拆分
//			kMotionCode *pMold = pM;
//			if(pM->LineType == MUTIARC)	return pMs;	// 弧不拆分
//			pM = MUTILINE_Splite2Seg(pM,pLineInfo->CheiFengLen/pM->Sxy );
//			if(pM != pMold)	(*pCnt) += 1;	// 加一点
//		}
//		//----- 偏转 3 度 ---------
//		if(pM->anglet != pLineInfo->Bangle0)	ESTOP0;	// 出错
//		if(dtangle < 0.0)  {
//			pM->anglet += 0.052;	//1.5 度 变大
//			pM->bbi	+= 0.052;
//		}else{
//			pM->anglet -= 0.052;	//1.5 变小
//			pM->bbi -= 0.052;
//		}
//		pLineInfo->Bangle0 = pM->anglet;
//	}
//	return pM+1;
//}

//kMotionCode *   Ahead_TailNoUp_Deal(kMotionCode *pMs, int *pCnt, pArcPathToCode pLineInfo) // 不抬刀 前端 转向 3 度处理
//{
//	// 转入偏转 3 度（修改 pm->anglet,pLineInfo->Bangle0)，长度不超过 LL(刀宽），若超过 则 切断，新加一点
//	F32 dtangle;
//	kMotionCode *pM = pMs-1;
//
//	//ESTOP0;
//	if(*pCnt <= 2) 	return pMs; // 首段 不处理Hpglpos
//	//---- 修改 pM 点，anglet,bbi -----------
//	if(pM->LineType == MUTIARC || pM->LineType == MUTILINE )
//	{
//		dtangle = GetAngleDir(&Hpglpos,pLineInfo->Bangle0);	 // mutipline->anglet - pLineInfo->Bangle0;
//		if(dtangle == 0.0)   return pMs;
//		//-----太长 ，需拆分------------
//		if(pM->Sxy > (pLineInfo->CheiFengLen*1.5 )){ // 太长 ，需拆分
//			kMotionCode *pMold = pM;
//			if(pM->LineType == MUTIARC)	return pMs;	// 弧不拆分
//			pM = MUTILINE_Splite2Seg(pM,pLineInfo->CheiFengLen/pM->Sxy );
//			if(pM != pMold)	(*pCnt) += 1;	// 加一点
//		}
//		//----- 偏转 3 度 ---------
//		if(pM->anglet != pLineInfo->Bangle0)	ESTOP0;	// 出错
//		if(dtangle < 0.0)  {
//			pM->anglet += 0.030;	//2.0, 1.5 度 变大
//			pM->bbi	+= 0.030;
//		}else{
//			pM->anglet -= 0.030;	//1.5 变小
//			pM->bbi -= 0.030;
//		}
//		pLineInfo->Bangle0 = pM->anglet;
//	}
//	return pM+1;
//}


//平移 刀眼 结束标志
//void MoveFPendFlag(kMotionCode *pM_Start,kMotionCode *pM,F32 CheiFengLenx) //平移 刀眼 结束标志
//{
//	kMotionCode *ppM = pM_Start;
//	if(pM > ppM)	// 正向 ，未到尾部
//	{
//		if(((ppM-1)->FunFlag &(1<<2)) && (ppM-1)->vmax < CheiFengLenx-1 )	// 刀眼尾部, 距离不够刀宽
//		{
//			F32 Sxy = 0.0;
//			//ESTOP0;	// FOR DEBUG
//			(ppM-1)->FunFlag &= ~(1<<2);	// 清除结尾标志
//			do{
//				if(ppM != pM){
//					Sxy += ppM->Sxy;
//					if(Sxy >= (CheiFengLenx -1) )
//					{
//						if(Sxy >= (CheiFengLenx *2) )	// 太长 则设置上一点
//						{
//							(ppM-1)->FunFlag |= (1<<2);
//							(ppM-1)->vmax += Sxy;
//						}else{	// 刚好 则设置 本点
//							ppM->FunFlag |= (1<<2);
//							ppM->vmax += Sxy;
//							ppM->bVelCtr = 10;	// 改为 PF刀眼，防止角度调整
//						}
//						break;
//					}
//					ppM->bVelCtr = 10;	// 改为 PF刀眼，防止角度调整
//				}else{	// 不够长度 则最尾点设置
//					(ppM-1)->FunFlag |= (1<<2);
//					(ppM-1)->vmax += Sxy;
//					break;
//				}
//				//----- 指向 下一点 --------------
//				ppM++;
//			}while(1);
//
//		}
//	}
//}

extern int GetJianShuBianJieFlag(int zvalue);
//--- 旋转拆分处理 pLineInfo  --------
// 拆分后, anglet ,Dz
kMotionCode *  PtRotateSplite(pArcPathToCode pLineInfo,kMotionCodeQueue *pMQ)// 处理掉 F_CA, 3 功 能 Rotate,pendown,splitepoint, 将 起  点 插 入 pM, 用到 CurrentDownGrade, Absz
{  //  对 lastpline 处 理, thispline 只 计  速 度 用
	psHpglLine thispline;
	ArcPos arc;		// 圆 弧 计 算 用
	int *pCnt;
	//Cutter2DPos pos_bak ;


	//---------- 取 处理 点 pM----------------
	pCnt = &pMQ->MotionCodeNo;
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	thispline = pLineInfo->thispline;
	kMotionCode *pMBak = pM;


	//------ 分 段 前 处 理  , 弧 需 先 放入 arc ------------------
	if(thispline->nCommandID == F_AA)	// 弧 , 重算  r ,
	{
		int bOk = CalculateArc(&pLineInfo->lastpline->Pos,&thispline->Pos,thispline->angle,&arc); // pps
		if(bOk)	thispline->r = arc.r;	//
		else	thispline->nCommandID = F_PD;	// 非圆弧
	}

	//----------- 加入 ---------------------------
	IniMotionBylineA(pM,pLineInfo); //初始化 acc,bDir,SpNum
	pM = InsertPointByLineA(pM,pCnt,pLineInfo);	// 分后  pM->bbi 为 旋转 值 , 弧度。含 有 F_CA 分 3 点 ,F_AA >120 度 会  自动 分点 。PD 不分 点
	//------- 指向下一条线点, 为下点准备, 空出thisplineA,Banglet -----
	pLineInfo->lastBangle0	= pLineInfo->Bangle0;
	pLineInfo->Bangle0 		= thispline->anglet;
	//pos_bak = pLineInfo->lastpline->Pos;	// 保存  起点, 因为 多段 圆 , 不能修改 起点， 圆的 起点与终重合
	pLineInfo->lastpline  	= thispline;

	//--------- 有 功能码 属性 -----------
	//int FunFlag;	// bit0---Sacc,
					// bit1: 1--刀眼开始
					// bit2: 1--刀眼结速(vmax 为结束点后的距离），
					// bit3: 刀眼顶点，0 速度点
					// bit4: 段尾
					// bit5; 刀偏转
					// bit6; 减速边界
					// bit7  等待 100ms
					// bit8 开激光
					// bit9 关激光
					// bit10 设置功率起始梯度
					// bit11 设置功率终止梯度
					// 12--- 未定义
	if(thispline->Fun_V != 0 )
	{
		U16 funo = ((thispline->Fun_V >> 13) & 0x07); // 取高3位位功能码
		pMBak->FunPara = (thispline->Fun_V & 0x1FFF);	// 取低 13 位
		//ESTOP0;
		switch(funo)
		{
		case 1:  //开光延迟
			pMBak->FunFlag |= (1<<8);  // bit8 开激光
			break;
		case 2: //关光延迟、
			pMBak->FunFlag |= (1<<9);  // bit9 关激光
			break;
		default:
			break;
		}
	}
	else{
		pMBak->FunPara = 22; // For debug
	}
	//------ CIA, 及 AA>120 度 的 分 线 , 在pM 中 进行 ---------
	return pM;

}

// 取角度分线次数
int GetFengXianCnt(F32 dtangle) // 取角度分线问?
{
	F32 absdtangle = fabs(dtangle);
	int cnt = 1;
	if(absdtangle < 0.349)	cnt = 1;// 20 度
	else
	{
		cnt = absdtangle/0.262 + 1;	// 15 度
		if(cnt > 6)	cnt = 6;
	}
	return cnt;
}
extern F32 _50mmFile;
//extern int BladeWidthfileCnt;
int GetFengXiangCnt(pHpglLine pline,F32 dtangle) //  CurveDeal 专用
{
	int cnt1;
	int cnt = 1;

	switch(pline->nCommandID)
	{
//		case F_PF:	return 12;  // 刀眼 分为 12 点
		case F_PD:
		case F_PH: // PH 不需要分段  1 条
		case F_AA: //
		case F_PU:
		//case F_PA:
			cnt = GetFengXianCnt(dtangle);
			cnt1 = 1;
			if(cnt1 > cnt)	cnt = cnt1;	// 取大值
			return cnt;
		default:
			return cnt;
	}
}


//肪拆分,分 解 成 圆 弧 与 直 线 段  含 落 刀 ?令！ 分 解 为 圆 弧 与 直 线 段 , 并 限 最 大 转 角 速 度---
// � 无 方 向 不 影 响 限 速
//int PathTo(PHPGLLINECURVE m_pQ,int bChongHe) //路径拆分,分 解 ?圆 弧 ?直 ?段  含 落 刀 指 睿 分 解 为 圆 弧 与 直 线 段 , 并 ?最 大 转 角  度---
//{
//	int nRet;
//	if(MutiCutModel || MachineModel == GLK_MACHINE) // 多 裁 或 其 它机型 主 动 开 启 该 ?法
//		nRet = PathToB_B(m_pQ,bChongHe); //受力分析法, 分 ?成 圆 弧 与 直 ?段  含 落 ?指 令！ 分 解 为 圆 弧 与 ?线 段 , 并 限 最 大 转 角 速 度
//	else
//		nRet = PathToA(m_pQ,bChongHe); // 切 线 法 或   分 解 成 圆 弧 与 直 线 段  含 落 刀 指 令！ ?解 为 圆 弧 与 直 线 � , 并 限 最 大 转 角 速 度
//	return nRet;
//}

int ReCalculateAngletArcs(psHpglLine thispline)
{
	F32 px,py;
	F32 nextangle0;
	F32 anglet,anglex,dtangle;

	// 从后蚯巴扑?上点 起始角, 得到本点终止?
	if(((thispline+1)->nCommandID)==F_AA ) // 下一点的起始角
		nextangle0 = (thispline+1)->anglet - (thispline+1)->angle;	// Arcangle0
	else
		nextangle0 = (thispline+1)->anglet;	// Arcangle0
	px = thispline->Pos.LxPos - (thispline-1)->Pos.LxPos ; // 减起点
	py = thispline->Pos.LyPos - (thispline-1)->Pos.LyPos ;
	if(px == 0.0 && py == 0.0)  // 这点需删除
	{
		thispline->anglet = (thispline+1)->anglet;	// 取下坏?角度 , arcs =0
		thispline->arcs = 0.0;
		return 0;	// 祷?失 败
	}
	else
	{
		ArcPos arc; 
		int bOk=0;
		if(thispline->nCommandID == F_AA)	// 弧
		{
			bOk = GetArc(&arc,(thispline-1)->Pos.LxPos,(thispline-1)->Pos.LyPos,thispline->Pos.LxPos,thispline->Pos.LyPos,thispline->angle);	//计算弧
			if(!bOk)	thispline->nCommandID = F_PD;
		}
//		if(thispline->nCommandID == F_CA)	// 多段圆 , 注: 分解后, 不能有 F_CA, 若有 则出错
//		{
//			anglet = thispline->anglet;	// 法线角 弧度
//		}
//		else
			if(bOk )	// 弧
		{
			anglet = arc.anglet;	// 法线角 弧度
			if(thispline->angle > 0.0) 	anglet += PI/2.0;	//切线方向  起始角 切向量
			else				   		anglet -= PI/2.0;
			thispline->arcs = fabs(arc.r * thispline->angle);	// 弧?
		}
		else 	// 线段
		{
			anglet = GetCutDirectionA(px,py,&thispline->arcs);  //弧度 if px,py==0 then error
			thispline->angle = 0.0;
		}
	}

	//取最小夹角， 有方向
	dtangle = nextangle0 - anglet;  // 下次角 减本次角
	anglex = GetMindtangle(dtangle); // 换算成小于 PI 的角度值
	dtangle = anglex; // dtange 改?anglex 值, <=PI
	anglet = nextangle0 - dtangle;	// 计算 本目标角
	thispline->anglet = anglet;

	return  1;

}
#define NEXTPLINE	1
#define LASTPLINE   0 
F32 SynpLineAngle(psHpglLine pline,F32 anglet,int bNext)	// anglet 同步 thispline 的角度, 同步即 差角 <= PI
{//------ 同绞冀� -----------
	F32 angle0,dtangle,anglex,Tanglet;
	if(bNext)	// 与下一条同步
	{
		angle0 = pline->anglet - pline->angle; // 下点起始方向
		dtangle = angle0 - anglet;	// 计算差角, 同步 anglet
		anglex = GetMindtangle(dtangle); // 角 不许 >PI.
		Tanglet = angle0 - anglex;	
	}else{ //与上一条?
		angle0 = pline->anglet; // 下点起始方向
		dtangle = anglet - angle0;	// 计算差角, 同步 anglet
		anglex = GetMindtangle(dtangle); // 差角 不许 >PI.
		Tanglet = angle0 + anglex;	
	}
	return Tanglet;
}

extern int IsTuWenBlade(int SPx);	// Get  bTuWen blade by spx


//F32 GetAngleVel_xyBurstVel(F32 angle0,F32 anglet,F32 *pv2) // anglet 不 含 圆心角
//{
//	//F32 thissin,thiscos;
//	F32 vt;
//	//sincos(angle0,&thissin,&thiscos);
//	vt = GetangleVel_byNextAngle(anglet-angle0); // anglet 已除 去 圆心角
//	*pv2 = vt;
//	return vt;
//}

extern 	F32 SpliteAngle;		// 段 角
extern F32 UPAngle;
//F32 Getthispline_vt(psHpglLine thispline,F32 Angle0,int bnoz)	// 已消最大误差.  根据 当前夹角 求 最大速度
//{
//	F32 thissin,thiscos;
//	F32 vel;
//	F32 anglet,angle;
//
//	//-------- 计算 两线 突变 角 -----------
//	if(thispline->nCommandID == F_AA) // 弧的 Maxdtangle 表 到切叩慕, 线的 为最大变化角
//		angle = thispline->angle;
//	else
//		angle = 0.0;
//	anglet = thispline ->anglet - angle;
//	//---------------------------
//	sincos(Angle0,&thissin,&thiscos);
//	vel = GetangleVel_byNextAngle(&thissin,&thiscos,anglet,0.02,&vel); // 除掉 1.7 度。 anglet 已除 去 圆心角
//	if(vel < STARTVEL)			vel = STARTVEL;
//	return vel;
//}


void pMSxyChk(kMotionCode *pM,int cnt)  // Only use for debug
{
	int i;
	F32 Sxy,dSxy;
	for(i=0;i<cnt;i++ )
	{
		Sxy = GetDistanceXY((pM[i].xe-pM[i-1].xe),(pM[i].ye-pM[i-1].ye));
		dSxy = fabs(Sxy - pM[i].Sxy);
		if( dSxy> 20.0) ESTOP0;
	}
}


int ArcPathTo(kMotionCodeQueue *pMQ,PHPGLLINECURVE m_pQ,int bChongHe,F32 sumarcss,int bLine,int bJunYunSplite) // 双  ,sumarcss units:pps
{
	//F32 tmp;
	ArcPathToCode LineInfo;
	psHpglLine thispline;	//lastpline,llpline,nextpline;
	//F32 lastAnglet;	//lastpline,llpline,nextpline;
	kMotionCode *pM; // *lastpM;
	//int BladeNum;	// = GetBladeNum(LineInfo.SpNum);
	//int i,len,nRet,bNoz;
	int i,len;
	//----------------------------------
	//nRet = SUCCEED;
	//-----------初始化变量 ----------------
	LineInfo.Bangle0= GetBladeStartAngle((GetQueueBlockHeadID(m_pQ)+1),lastBladeAngle); // 需起始角在 +-PI 之内, 否则 不唯一, 刀 , 弧度
	LineInfo.PtIndex = 0;	// 序号 0
	LineInfo.lastKz = 0;	// Z 轴比例
	LineInfo.bTailPt = 0;	// 非尾点
	LineInfo.lastBangle0=0.0;
	LineInfo.CheiFengLen = 600.0; // 固定为 600pps	//GetSpliteWidth();	//(&tmp);  // 取拆分长度。 线 宽 度 pps , 蟛钪� pErrorLen --> pps, 与 精 度 等 级 相 关

	LineInfo.SumArcs = sumarcss;	// 曲  , 线重合时用
	if(!bChongHe) LineInfo.SumArcs += 100000.0;	// 10w , 表示 角度不受限
	//LineInfo.GradeK = 1.0;	//(GetPenHengAngleGrade() * (3.0/6.0)+0.5); // 3.0/14.0, 受力分析用	//越 大,变, 取 平 衡 角 等 级 大 小 , 0.5~2
	LineInfo.pps_1mm = 1.0/Precision;
	LineInfo.pps_12mm = 12.0/Precision;
	//LineInfo.SpliteK = 0.24 * GetClass25tmmLen(_PPSUNITS );	//10度5mm, 60度对应 1.2mm, //  对应的不分线长度 , 与等级相关 , 单位  nUnits 确定

	//------- 准备 ----------
	pM = pMQ->pMotionCode;  // 
	len = Curve_pQ_GetQueueLen(m_pQ); 	// 长 度
	SendCoorToScia();	// send coordiante to PC

	//----------  取首点 -------------------------
	LineInfo.thispline = thispline = Curve_pQ_RemoveHead(m_pQ);	// 取值 在 pxline 的 pLine 中,即现在的 thispline 中   初始化, 取数据 首
	LineInfo.SpNum = (thispline+1)->SpNum;	
	LineInfo.bDir = 0;	//GetbDir(LineInfo.SpNum);
	LineInfo.acc =  TiDu_Vt_E.acc1; // m_pQ->Hpglacc;
	IniMotionBylineA(pM,&LineInfo); //acc,bDir,SpNum

	//------------ 插入第一点, 图文 刀 需要 目标 旋转角 , 做落刀时用  ------------
	{
		F32 tanglePPs;
		F32 Tangle;
		//------- 转动到 tanglePPs,  转 动 到 位, 会自动 考虑 无方向情况 --------------------
		Tangle = (thispline+1)->anglet;
		if((thispline+1)->nCommandID == F_AA  )
			Tangle -= (thispline+1)->angle ;	// 需对  方  角
		tanglePPs = FtoINT(Tangle*zFactor);
		pM = InsertLineRotate(pMQ,&thispline->Pos,tanglePPs,1.0);	//ArcPathTo_A 插 入 运 动 队 列
		*pM = *(pM-1);	IniMotionBylineA(pM,&LineInfo);

		//--------------落刀-------保留 （未用）---------
		pM->anglet = tanglePPs;	// 目    pps
		pM = InsertPenDown(pMQ,LineInfo.SpNum,tanglePPs);	//插入落刀运动?
		IniMotionBylineA(pM,&LineInfo);

		//----- 指向   ------------------
		LineInfo.Banglet 		= Tangle; // 保存到线信息, 为下一点计算用
		LineInfo.lastBangle0 	= LineInfo.Bangle0;
		LineInfo.Bangle0 		= LineInfo.Banglet;
		//LineInfo.Bangle0PPs 	= tanglePPs;
		LineInfo.lastpline  	= LineInfo.thispline;
	}

	//------------ 首点终点 , 直角转 弯  -------------------
	if(len <= 2)	// 线 ,当中间修改 刀前锋, 可能出现 删点, 若 3 除一点则刚好 2 点
		LineInfo.bTailPt = 1;	// 尾点 , Z 轴变化率可任意
	thispline = LineInfo.thispline = Curve_pQ_Remove(m_pQ);	// 变化量 全局变量 pxline 中,LineInfo.thisplineA 指向 pxline, 取 首 点终点, hpglvel=0;  Curve_pQ_Remove时 将 HpglCurveVel 转到 hpglvel中
	//lastAnglet = thispline->anglet;		// 首点 尾方向
	if(len <= 2)	LineInfo.SumArcs = 0.0;	// 尾, 当中间修改 刀前? 可能出现 删点, 若 3 除一点�  2 点
	else			LineInfo.SumArcs -= LineInfo.thispline->arcs; // 减 本线长度
	//------ 同步起始角 -----------
	LineInfo.Bangle0 = SynpLineAngle(thispline,LineInfo.Bangle0,NEXTPLINE);	//同步下一条线的 嵌 , 保证 差角 <= PI
	LineInfo.lastpline->anglet =	thispline->anglet; // 起点与终点 相, PtRotateSplite 枋用
	//--------  图文 刀 首点不分线 ----------------
	//bNoz = GetbNoZ(pM->SpNum); //
	pM = PtRotateSplite(&LineInfo,pMQ); //对thisp拆分, 无方向则不分点
	//lastpM = pM-1;	//指向 尾点

	//----------- 其它 中间 点 -----------
	for(i=2;i<len-1;i++)
	{
		LineInfo.PtIndex = i;	//  , 为中间点
		thispline = LineInfo.thispline = Curve_pQ_Remove(m_pQ);	// 变化量在 全局变量 pxline 中,LineInfo.thisplineA 指向 pxline, 取 点, hpglvel=0;  Curve_pQ_Remove时 将 HpglCurveVel  hpglvel中
		//lastpM->endVt = Getthispline_vt(thispline,lastAnglet,bNoz); // bNoz 影响 提速.计算 夹角 限止 的最大  角速度
		//lastAnglet = thispline->anglet;		//  MottionCode 最尾点 方向 角
		LineInfo.SumArcs -= LineInfo.thispline->arcs; // 减 本线长度
		pM = PtRotateSplite(&LineInfo,pMQ); // 无方向则不分点
		//lastpM = pM-1; //指向 尾点
	}

	//------------ 尾点 ------------
	if(len > 2) // 非线 , 当中间修改 刀前锋,  , 若 3 除一点则 2 点
	{
		LineInfo.bTailPt = 1;	// 尾?, Z 轴变化率可任意
		thispline = LineInfo.thispline = Curve_pQ_Remove(m_pQ);	// 变化量  直量 pxline 中,LineInfo.thisplineA 指向 pxline, 取 点, hpglvel=0;  Curve_pQ_Remove时 将 HpglCurveVel 转到 hpglvel中
		//lastpM->endVt = Getthispline_vt(thispline,lastAnglet,bNoz); //  bNoz 影响 提速.计算 夹角 限止 的最大  撬俣�
		//lastAnglet = thispline->anglet;		//  MottionCode 最尾� 方� 角
		LineInfo.SumArcs = 0.0;	//
		pM = PtRotateSplite(&LineInfo,pMQ); // 无方向则不值?
		//lastpM = pM-1; //指向 尾点
	}

	return SUCCEED;	//LineInfo.bDir;	// 返回方虮曛?, bDir 表示逊段,  bDir = 0 表示未分段
}



	
//刀智能角妓愎? a=0.4(K-1) + 0.1sqrt(20-4(K-1)*(K-1)) , (详见:刀智能悒)K = L/r ?L刀长, r 为圆弧半径
// 偏角? r = 0.006Sxy * 6000/(pi*Dz) = 36Sxy/(pi*Dz)= 11.459Sxy/Dz = 11.459/k; //k为曲率 , r 单位:mm
// K = L/r(L冻?mm,r弧半径,单籱m),以
// K = 7/r = 7*pi*Dz/(36*Sxy) = 0.61*Dz/Sxy=0.61k (Dz单位-->pps, Sxy单位-->pps)
// 令 f = K-1 得
// f = K-1=0.61k-1 , k定义: k = Dz/Sxy ,  Dz单位-->pps, Sxy单位-->pps
// a=0.4f+0.1sqrt(20-4f*f); a单位 弧度
// ap = a*6000/pi=6000/pi*0.4*f+600/pi*sqrt(20-4f*f) 
// ap = 763.9437f + 190.9859sqrt(20-4f*f)

// 移动距离>=arcs = 2*a*r , 才能产� ap 的变化角 , 从平衡位置开始浠
// rp = r/0.006 = Sxy*6000/(pi*Dz)=1909.859Sxy/Dz = 1909.859/k; //k为曲率 , rp 单:pps
// arcsp = 2*a*r/0.006=2*a*rp=2*a*Sxyt*6000/(pi*Dz)=a*Sxy*12000/(pi*Dz)=3819.719*a*Sxy/Dz=3819.719a/k  ; arcspノ?pps


// 计算圆弧    返回弧度
// r 绝对值为半径, 负值表顺时针 .
// 计 算 以 不 到 的 角
// 因为 2sin(x) - cos(x) = L/r-1;  设  a = L/r - 1; 则 sin(x) =(2*a+sqrt(5-a*a))/5,
//
F32 GetArcComAngle_A(F32 L,F32 r,F32 k )//
{
	//F32 a, kk,maxv; // r/L
	F32 LL,sinx,tmp,a;
	F32 dtangle;
	F32 maxerrangle ; //51.56度
	//------------ 比?>15 倍时, 以切线绞角蓄 ---------------------------------
	if(L < 0.0  || k < 0.0)  ESTOP0;
	maxerrangle = 1.0;	//57.29度  fabs(maxerrangle);	// 最绝对值
	LL = k*L;	// k 用于增加或缩减 刀宽
	a = fabs(LL/r)-1;  // a = L/r-1
	if(a>2.0)	a = 2.0; // 因为 a = 2sin(x) - cos(x) <= 2.0
	//----sinx=(2*a+sqrt(5-a*a))/5----------------
	tmp = (2*a)+sqrt(5.0-a*a);	//不可能是负值。 2a+sqrt(5-a*a)
	sinx = tmp/5.0; //sinx=(2*a+sqrt(5-a*a))/5
	dtangle = asin(sinx); //不可能是负值
	if(dtangle < 0.0)  ESTOP0;
	//--------------
	if(dtangle > maxerrangle ) dtangle = maxerrangle;
	if(r<0)	dtangle = -dtangle;
	return dtangle;
}
//{
//	kk = fabs(r)/L;	// 比?
//	if(kk > 10.0)
//	{
//		return 0.0;
//	}
//	//--------- k*L/4r ----
//	kk = fabs(k*L/(4.0*r));
//	if(maxerrangle > 0.9)	maxv = 0.9;	//64度;
//	else					maxv = maxerrangle;
//	if(kk > maxv)  kk = 	maxv;	 // 度
//	a = asin(kk);
//	//--------------------------------
//	if(r<0)	a = -a;
//	return a;		// 弧 度
//
//}

//F32 GetArcComAngle(F32 L,F32 r,F32 k)// 差 角, 刀 心 受 力  衡 分 析 ?//L 犊?units:pps), r 为 半径 pps , 祷?角度  units:弧度 ( 正 值 )
//{
//	F32 a; // r/L
//
//	//---------------------
//
//	//maxangle = 0.90;	//64度;	// 49.6 度 ---60
//	a = GetArcComAngle_A(L,r,k);
//	return a;		// 弧 度
//
//}

//------ 根 据 长 度 , 角 度 求 线 的 变 化 角 ------------
// arcs/b = lx/Dz  ; 正 弦 定 理 , b ?sinb, Dz 为 sina
// lx = arcs+(Lpps-arcs)/2*k
// 返 ?变 化 角 , 返 回 值 单 位 与 Dz  单 位 相 同
//F32 SINGetChangeAngle(F32 Lpps,F32 arcs,F32 Dz,F32 *LDz,F32 k) // 差值, 0.5<k<2, Lpps 犊?units:pps), arcs--线长,pps, Dz 单位任意
//{  // 角 b = arcs/lx*a 即 b=arcs/lx*Dz
//	F32 b1,tmp1,tmp2,lx;
//	if(Dz == 0.0)		return Dz;
//	if(arcs>=Lpps)	return Dz;	// 大 于 刀 长 则 无 限 制
//	tmp1 = (Lpps-arcs)/2.0;
//	tmp2 = tmp1*k;
//	lx = arcs + tmp2;
//	tmp1 = arcs/lx;
//	b1 = tmp1*Dz; // 有 正 负

//	//------- 注: 当直接反回 Dz ,相当于 *LDz * 1.0 的? 不会出错 ---------
//	tmp2 = *LDz;
//	*LDz = tmp1*tmp2;	// 计算线线角变化角 (节省计算量,才有 *LDz)
//	return b1;		// 返 回 值 有 ??数
//}

F32 SINGetChangeAngle_B(F32 Lpps,F32 arcs,F32 Dz,F32 k) // 差值, 0.5<k<2, Lpps 为刀宽(units:pps), arcs--线长,pps, Dz 单位任意
{  // 角 b = arcs/lx*a 即 b=arcs/lx*Dz
	F32 b1,tmp1,tmp2,lx;
	if(Dz == 0.0)		return Dz;
	if(arcs>=Lpps)	return Dz;	// 大 于 刀 长 则 无 限 制
	tmp1 = (Lpps-arcs)/2.0;
	tmp2 = tmp1*k;  // (Lpps-arcs)*k/2.0
	lx = arcs + tmp2; // arcs + (Lpps-arcs)*k/2.0
	tmp1 = arcs/lx;  // arcs/(arcs + (Lpps-arcs)*k/2.0); // 注 Lpps>= arcs
	b1 = tmp1*Dz; // 有 正 负

	return b1;		// 返 回 值 有 正 负 数
}

// b1 = arcs/((Lpps-arcs)(Lpps-arcs)/Lpps+arcs)*Dz , 推导见"刀智能算法.doc"  ??三
// b1 = l2/(l3+l2)*Dz, l3=(1-l2/Lpps)*lx; lx=Lpps-l2; l2=arcs; 频技�"吨悄芩惴�.doc"  公 式 三
// 返 � � 化 角 , 返 回 值 单 位 与 Dz  单 位 相 同 ,LDz 为 线 线 角
//F32 SINGetChangeAngle_3(F32 Lpps,F32 arcs,F32 Dz,F32 *LDz) //Lpps 犊?units:pps), arcs--线长,pps, Dz 单位任意
//{
// b1 = arcs/(l3+arcs)*Dz, l3=(1-arcs/Lpps)*lx; lx=Lpps-arcs; l2=arcs; 推导见"刀能算法.doc"  ?式 三
// 2015.5.12 改 ?采 用 公 式 四 b1 = arcs/(L/2+arcs/2) * Dz
//	F32 b1,tmp1,lx,tmp2; // lx,l1,l3 见 "刀智能算法.doc"  公 ?三
//	if(Dz == 0.0)		return Dz;
//	if(arcs>=Lpps)		return Dz;	// 大 于 刀 长 则 无 限 制
//	lx = (Lpps + arcs)/2.0;	
//	tmp1 = arcs/lx;		
//	b1 = tmp1*Dz; // 有 正 负
//	tmp2 = *LDz;
//	*LDz = tmp2 * tmp1;	// 计算 线线角变化角 (节省扑懔?才有 *LDz)
//	return b1;		// 返 回 值 有 正 负 数
//}

//F32 SINGetChangeAngle_3Finish(F32 Lpps,F32 arcs,F32 Dz,F32 bbi)	// � � 例 分 角
//{
//	F32 anglex = SINGetChangeAngle_3(Lpps,arcs*bbi,Dz);
//	return anglex;
//}


//--------------- 刀智能角度调整 ---------------------------
int preKi_Z = 0;
F32 KiAutokk = 1.0;	// Ki 自视ο凳?
// 固定
//--------------------------------------------------
//void GetCurveAnglebbi( kMotionCode *pp, int cnt )  //保证 , bbi=Dz/Sxy,  no use Expand,
//{
//	kMotionCode *pM; // = &pp[2];
//	int i;
//
//	//-----------角度调整-----第一点不调整-------------------
//	pM = &pp[3]; //第一点不调整
//	cnt -= 1;  //最后 一点不调整
//
//	for(i=0;i<cnt; i++)
//	{
//		pM->bbi = (pM->Dz / pM->Sxy);  //z 与 xy 的比
//		pM++;	//取下一个
//	}
//}
#define BRUST_R  1
#define CIRCLE_R 0



F32 GetRollVel_bybbi(F32 rollacc,F32 bbi)
{
	F32 rpps,vel;
	//-------------注: pM->bbi = Dz/Sxy--------------------
	if(bbi < 0.0)  { ESTOP0; bbi = fabs(bbi); }
	if(bbi <0.00001)	bbi = 0.00001;
	rpps	= zFactor/bbi;	//zFactor==994. r= zFactor/fabs(pM->bbi); // unit:pps
	vel 	= sqrt(rpps*rollacc);	// rollacc 需 *10
	//----------------------
	if(vel < STARTVEL)	{ ESTOP0; vel = STARTVEL;}
	return 	vel;

}

F32 GetVelBy_r(F32 rpps,TiDuVar_vel *pDidu)
{
	F32 vel, acc = max((*pDidu).acc1,(*pDidu).acc2); // 加速距离==0时，acc=1000M
	acc *= 10.0;	// 保存的 ACC 是 实际的 1/10
	if(acc < 100000000.0)  acc = 100000000.0; // 100M
	vel = sqrt(rpps*acc);		// 2.4G  2pi*r/vel = 2pir/sqrt(r*acc)  T*T= 4PI*PI*R*R/R/ACC=4PI*PI*R/ACC, T=2PISQRT(R/ACC)
	if(vel < STARTVEL)  vel = STARTVEL;
	return vel;
}

// 计算  向 心 加 速度 到 thisvt 中.
void CalPaththisVt_rollvel(kMotionCode *pM,int cnt,TiDuVar_vel *pTidu,	F32 minAngleVel ) // 只 改变 Vt ,thisVt 值 . 计算 path 中的 v0,vmax,vt. 初值: v0--hpglvel,vmax--? vt--转角速度
{
	int i;

	F32 dtangle;
	F32 vel,rxpps;

	//----- 向心 加速度 存入 pM->thisVt 中 -------------------
	//angle0 = pM[2].Dz;
	for(i=2;i<cnt;i++)	//
	{
		dtangle = pM[i].Dz; // Dz 为本段变化 角。  fabs(anglet - angle0);
		if(dtangle < 0.001)  {
			pM[i].thisVt = MachineMaxVel;
		}else{
			dtangle -= 0.0005;
			if(pM[i].LineType == MUTIARC) rxpps = pM[i].r;
			rxpps = pM[i].Sxy/dtangle;  // 半径  s=r*angle==>r= s/angle
			// acc = v*v/r; => v= sqrt(r*acc); 以 0.1s 加速到 3M
			vel = GetVelBy_r(rxpps,pTidu);
			if(vel < minAngleVel)  vel = minAngleVel;
			pM[i].thisVt = vel;
			//if(pM[i].r == 0.0) pM[i].r = rxpps; //非弧 则保存半径  保存半径
		}
		pM[i].Dz = pM[i].Expand; //转为下一段的突变角值，弧度, 只有正
	}
}

//(pM-1)->FunFlag |=  (1<<4); 	// 角度 尾段
//void InsertHpglVel_VelSeg(kMotionCode *pM,int cnt) // 加入 VS(HPGLVEL) 速度段尾控制 标志。 只 改变 FunFlag
//{
//	int i;
//	F32 v0;
//
//
//	//--------- 向心 加速度  rollacc ---- v0  为  hpglvel 值, 无时一定为 0.0 --------
//	v0 = 0.0;		//切 割 模 式 限 止 向 心 加 速 度
//
//	//----- 向心 加速度 存入 pM->thisVt 中 -------------------
//	for(i=2;i<cnt;i++)	//
//	{
//		if(v0 != pM[i].v0)  {
//			pM[i-1].FunFlag |= (1<<4);	// 设上点为速度尾
//		}
//		v0 = pM[i].v0;
//	}
//}


F32 AdjustDz_by2Sxy(F32 s1,F32 s2,F32 Adjlen,F32 AdjDz,F32 nextAdjustDz)		//-限 nextAdjustDz--通过 两段 s 和 限 最大值 ---
{
	//F32 maxSxy	 = max(lastSxy,nextSxy);
	F32 maxAdjDz = FtoINT(Adjlen/(s1+s2) * AdjDz);

	if(fabs(nextAdjustDz) > maxAdjDz) {  if(nextAdjustDz > 0.0) nextAdjustDz = maxAdjDz; else  nextAdjustDz = -maxAdjDz; }
	return nextAdjustDz;
}

void AdjustpM_Dz(kMotionCode *pM,F32 MaxAdjustLen,F32 MaxAdjustDz,F32 Adjlen,F32 AdjDz) //	//AdjDz,Adjlen 必须 为正， 否则 出错。
{
	F32 lastSxy,nextSxy,allSxy,allDz,thisSxy;
	int lastbPass,thisbPass,nextbPass;
	F32 lastAdjustDz,thisAdjustDz,nextAdjustDz;
	F32 needKx;
	F32 thislast,thisnext,nextlast;
	//----- 确认 有 效 长度 ---------
	lastbPass = thisbPass = nextbPass = 0;
	lastSxy = (pM-1)->Sxy;
	if(lastSxy > MaxAdjustLen)	{ lastSxy = MaxAdjustLen; lastAdjustDz = 0.0; lastbPass = 1;}
	nextSxy	= (pM+1)->Sxy;
	if(nextSxy > MaxAdjustLen)	{ nextSxy = MaxAdjustLen; nextAdjustDz = 0.0; nextbPass = 1;}
	thisSxy = pM->Sxy;
	if(thisSxy > MaxAdjustLen)	{ thisSxy = MaxAdjustLen; thisAdjustDz = 0.0; thisbPass = 1; return; } // this 段 若不 能变角度，改角 取消
	//---- 计算 平 均 比例 -------
	allSxy = lastSxy + nextSxy + thisSxy;
	allDz = (pM-1)->Dz + pM->Dz + (pM+1)->Dz;
	needKx = allDz/allSxy;

	//---- 计算  各段 最大 调整  值 -----------
	//AdjDz,Adjlen 必须 为正， 否则 出错。
	if((thisbPass && lastbPass) || (thisbPass && nextbPass) || (lastbPass && nextbPass))	return;	// 任意 两 个 太长 则 不调整
	if(!thisbPass)	{
		F32 maxAdjDz = FtoINT(Adjlen/thisSxy * AdjDz);
		thisAdjustDz = FtoINT((pM->bbi - needKx ) * thisSxy) ; // 本 点 需 减 少  的值
		if(fabs(thisAdjustDz) > maxAdjDz) { if(thisAdjustDz > 0.0) thisAdjustDz = maxAdjDz; else  thisAdjustDz = -maxAdjDz; }
	}
	if(!lastbPass)  {
		F32 maxAdjDz = FtoINT(Adjlen/lastSxy * AdjDz);
		lastAdjustDz = FtoINT(((pM-1)->bbi - needKx) * lastSxy) ; // 上 点 需 减少 的值
		if(fabs(lastAdjustDz) > maxAdjDz) { if(lastAdjustDz > 0.0) lastAdjustDz = maxAdjDz; else  lastAdjustDz = -maxAdjDz; }
	}
	if(!nextbPass)	{
		F32 maxAdjDz = FtoINT(Adjlen/nextSxy * AdjDz);
		nextAdjustDz = FtoINT(((pM+1)->bbi - needKx) * nextSxy) ; // 上 点 需 减少 的值
		if(fabs(nextAdjustDz) > maxAdjDz) { if(nextAdjustDz > 0.0) nextAdjustDz = maxAdjDz; else  nextAdjustDz = -maxAdjDz; }
	}
	// ---- 最大 改变 值  限止 ----------
	if(fabs(thisAdjustDz) > MaxAdjustDz ) { if(thisAdjustDz > 0)	thisAdjustDz = MaxAdjustDz; else thisAdjustDz = -MaxAdjustDz; }
	if(fabs(lastAdjustDz) > MaxAdjustDz ) { if(lastAdjustDz > 0)	lastAdjustDz = MaxAdjustDz; else lastAdjustDz = -MaxAdjustDz; }
	if(fabs(nextAdjustDz) > MaxAdjustDz ) { if(nextAdjustDz > 0)	nextAdjustDz = MaxAdjustDz; else nextAdjustDz = -MaxAdjustDz; }
	//----- 计算 各段 调整 值 （具体）----------
	thislast = thisAdjustDz * lastAdjustDz;
	thisnext = thisAdjustDz * nextAdjustDz;
	nextlast = lastAdjustDz * nextAdjustDz;
	//ESTOP0;
	if(thislast*nextlast == 0.0) // 有 一个 为 0
	{
		if(thisAdjustDz == 0.0){ // 两边 补 	//AdjDz,Adjlen 必须 为正， 否则 出错。
			F32 maxSxy	 = max(lastSxy,nextSxy);
			if(nextlast > 0.0)	{ if(!thisbPass) ESTOP0; return;}	// 同 号 出错
			if(fabs(nextAdjustDz) > fabs(lastAdjustDz)) nextAdjustDz = -lastAdjustDz;
			else										lastAdjustDz = -nextAdjustDz;
			//--- 限 最大值 ---
			nextAdjustDz = AdjustDz_by2Sxy(maxSxy,thisSxy,Adjlen,AdjDz,nextAdjustDz); // 限 最大值
			lastAdjustDz = -nextAdjustDz;
		}else if(lastAdjustDz == 0.0){
			if(thisnext > 0.0)	{ if(!lastbPass) ESTOP0; return;}	// 同 号 出错
			//ESTOP0;
			if(fabs(nextAdjustDz) > fabs(thisAdjustDz)) nextAdjustDz = -thisAdjustDz;
			else										thisAdjustDz = -nextAdjustDz;

		}else if(nextAdjustDz == 0.0){
			if(thislast > 0.0)	{ if(!nextbPass) ESTOP0; return;}	// 同 号 出错
			//ESTOP0;
			if(fabs(thisAdjustDz) > fabs(lastAdjustDz)) thisAdjustDz = -lastAdjustDz;
			else										lastAdjustDz = -thisAdjustDz;
		}
	}
	else	if(thislast > 0.0)	 // 同号, next is boss
	{
		F32 kx;
		F32 maxAdjDz = allDz = thisAdjustDz + lastAdjustDz;
		if(nextAdjustDz*maxAdjDz > 0.0)		{ ESTOP0; return ;}	//3 个 同 号 则出错
		//--- 限 最大 值 -----------
		if(fabs(maxAdjDz) > fabs(nextAdjustDz) ) { maxAdjDz = - nextAdjustDz; } // 反 符号，限 最大 值
		//--- next boss. need s1+s2 limit  ---------
		maxAdjDz = AdjustDz_by2Sxy(lastSxy,thisSxy,Adjlen,AdjDz,maxAdjDz); // 限 最大值
		//------ 分配 , 所需 超 出 则按 比例 分配---------
		if(fabs(maxAdjDz) < fabs(allDz))  	kx = fabs(maxAdjDz) / fabs(allDz);	// 不 够 分
		else								kx = 1.0;
		thisAdjustDz = FtoINT(thisAdjustDz * kx);
		lastAdjustDz = FtoINT(lastAdjustDz * kx);
		nextAdjustDz = -(thisAdjustDz + lastAdjustDz);			// 反  符号
	}
	else if(thisnext > 0.0)	// last is boss
	{
		F32 kx;
		F32 maxAdjDz = allDz = thisAdjustDz + nextAdjustDz;
		if(lastAdjustDz*maxAdjDz > 0.0)		{ ESTOP0; return ;}	//3 个 同 号 则出错
		//--- 限 最大 值 -----------
		if(fabs(maxAdjDz) > fabs(lastAdjustDz) ) { maxAdjDz = - lastAdjustDz; } // 反 符号，限 最大 值
		//--- last boss. need s1+s2 limit  ---------
		maxAdjDz = AdjustDz_by2Sxy(thisSxy,nextSxy,Adjlen,AdjDz,maxAdjDz); // 限 最大值
		//------ 分配  按 长 度---------
		if(fabs(maxAdjDz) < fabs(allDz))  	kx = fabs(maxAdjDz) / fabs(allDz);	// 不 够 分
		else								kx = 1.0;
		thisAdjustDz = FtoINT(thisAdjustDz * kx);
		nextAdjustDz = FtoINT(nextAdjustDz * kx);
		lastAdjustDz = -(thisAdjustDz + nextAdjustDz);			// 反  符号
	}
	else if(nextlast > 0.0)		// this is boss
	{
		F32 kx;
		F32 maxAdjDz = allDz =  nextAdjustDz + lastAdjustDz;
		if(thisAdjustDz*maxAdjDz > 0.0)		{ ESTOP0; return ;}	//3 个 同 号 则出错
		//--- 限 最大 值 -----------
		if(fabs(maxAdjDz) > fabs(thisAdjustDz) ) { maxAdjDz = - thisAdjustDz; } // 反 符号，限 最大 值
		//--- this boss. needn't s1+s2 limit  ---------
		//maxAdjDz = AdjustDz_by2Sxy(thisSxy,nextSxy,Adjlen,AdjDz,maxAdjDz); // 限 最大值
		//------ 分配 ---------
		if(fabs(maxAdjDz) < fabs(allDz))  	kx = fabs(maxAdjDz) / fabs(allDz);	// 不 够 分
		else								kx = 1.0;
		lastAdjustDz = FtoINT(lastAdjustDz * kx);
		nextAdjustDz = FtoINT(nextAdjustDz * kx);
		thisAdjustDz = -(nextAdjustDz + lastAdjustDz);			// 反  符号
	}
	else{
		ESTOP0;  return;
	}
	//------- 修改 -------------
	(pM-1)->Dz 		-= lastAdjustDz;
	(pM-0)->Dz 		-= thisAdjustDz;
	(pM+1)->Dz 		-= nextAdjustDz;
	(pM-1)->anglet 	-= lastAdjustDz;
	(pM-0)->anglet 	= (pM-1)->anglet + pM->Dz;
	//allDz 		= pM->anglet + (pM+1)->Dz;
	//if(allDz != (pM+1)->anglet)	ESTOP0;	// 出错
	// (pM+1)->anglet 是不能变的
	//----- 重 算 bbi ---------
	(pM-1)->bbi = (pM-1)->Dz/(pM-1)->Sxy;
	(pM-0)->bbi = (pM-0)->Dz/(pM-0)->Sxy;
	(pM+1)->bbi = (pM+1)->Dz/(pM+1)->Sxy;
}

//--------------------------------------------------
void AdjustCurveAngle( kMotionCode *pM, int cnt )  // 调整 Dz(pps), pM->angle(pps). 计算  bbi=Dz/Sxy,
{
	F32 MaxAdjustDz,MaxAdjustLen;
	F32 Adjxdg_len,Adjxdg_Dz;
	int i;
	F32 _5Dgpps,chgDz,angleDz;

	//----- --调试 由5度 变为 3度 ---------
	//GetMaxAdjustDzAndDistance(&MaxAdjustDz,&Adj5dg_len); // Len:pps, distance:pps
	MaxAdjustDz 	= FtoINT(0.052*zFactor); //0.052=3度。 0.0872=5度,最大 调整角度
	MaxAdjustLen 	= FtoINT(15.0/Precision);	// 最长 15mm
	Adjxdg_len  	= FtoINT(3.0/Precision);	// 调整 长度 基数  3mm
	Adjxdg_Dz		= FtoINT(0.052*zFactor);	//0.1047 = 6 度 对 应  Adjxdg_len =3mm, 6mm对应 3 度
	//--------- 长线 段 角度 前 向 调整 -------------
	_5Dgpps = FtoINT(0.052*zFactor);	//由 5 度 改为 3 度 对应 的 pps
	for(i=3; i<cnt; i++)
	{
		angleDz = FtoINT(pM[i].angle * zFactor);
		chgDz = pM[i].Dz - angleDz;
		if(pM[i].Sxy > MaxAdjustLen && chgDz != 0.0 ){  // 需 将 角度 变为 0

			if(pM[i-1].Sxy > MaxAdjustLen ) { continue;	}
			else{  // Dz,anglet,bbi
				if(fabs(chgDz) >_5Dgpps) 	{if(chgDz >0.0) chgDz = _5Dgpps; else chgDz = -_5Dgpps; }
				//---- 修改  Dz,anglet,bbi ----------
				//ESTOP0;
				pM[i].Dz 		-= chgDz;	// pM[i].anglet 不变
				pM[i-1].Dz 		+= chgDz;
				pM[i-1].anglet	+= chgDz;
				pM[i].bbi 		= pM[i].Dz/pM[i].Sxy;
				pM[i-1].bbi		= pM[i-1].Dz/pM[i-1].Sxy;
			}
		}
	}

	//---------- 角度 重 新 分配 ------------------
	for(i = 3 ;i<cnt-1;i +=3)  //每 3 段  一 调整
	{
		if(pM[i].bVelCtr == 10 || pM[i+1].bVelCtr == 10 || pM[i+2].bVelCtr == 10)  continue; // PF 不调整角度
		AdjustpM_Dz(&pM[i],MaxAdjustLen,MaxAdjustDz,Adjxdg_len,Adjxdg_Dz);
	}
	//------- 错 位 后 再 计算 一次 ----------
	for(i = 4 ;i<cnt-1;i +=3)  // 每 3 段  一 调整
	{
		if(pM[i].bVelCtr == 10 || pM[i+1].bVelCtr == 10 || pM[i+2].bVelCtr == 10)  continue; // PF 不调整角度
		AdjustpM_Dz(&pM[i],MaxAdjustLen,MaxAdjustDz,Adjxdg_len,Adjxdg_Dz);
	}
}

//--------------------------------------------------
void AdjustCurveLineSx( kMotionCode *pM, int cnt )  // 防止一线段切割成超短线段，导致速度由于板卡原因限速。 调整 Sxy 线 的长度, anglet,Dz,x0,y0,xe,ye,Du,Dv,Dw,Sxy 会修改 ，Dz/Sxy=bbi 未改
{
	int i;
	F32 Expand = 1.0;
	F32 Sxyz1,Sxyz2,halfSall,Ssplite,_3mmpps,_5mmpps,_1dgpps,kpps;
	F32 Dz,kx;
	F32 chgpps,realChgpps;
	kMotionCode *pp,*padd,*pdec;
	F32	ddx,ddy,ddz,ddu,ddv,ddw;
	int startp;

	//-------1  度 可 调整 3mm, 5 度 可调 0.6mm, 最大 可调 5mm, 最大 可调 角 15 度。>5mm 则不调整  -----------
	// 公式： dlen * Dz = _3mmpps*_1dgpps; ==>dlen = _1dgpps*_3mmpps/Dz,
	// dlen * Dz = _3mmpps*_1dgpps; kpps = _1dgpps*_3mmpps; 则  dlen = kpps/Dz;
	_5mmpps 		= FtoINT(15.0/Precision);	// 15mm 对应 的 pps ， 大于则不合并
	_3mmpps  		= FtoINT(5.0/Precision);	//  6mm pps
	_1dgpps			= FtoINT(0.01745*zFactor);	// 1 度 对应 的 Dz. 3mm 长度
	kpps 			= _1dgpps*_3mmpps;			// dlen * Dz = _3mmpps*_1dgpps; kpps = _1dgpps*_3mmpps; 则  dlen = kpps/Dz;

	//--------- 长线 段 角度 前 向 调整， 借用 Expand 保存 Sxyzuvw, 需 重算  Sxy -------------
	if(cnt < 4)		return;	// 不够 2 条线 则  退出
	startp = 2;
LindAddDecLoop:
	for(i=startp; (i+1)<cnt; i += 2)  // 0,1 是 转向移动，落刀。不需要合并
	{
		if(pM[i].LineType == MUTIARC || pM[i].LineType == SINGLEARC)  continue;	// 不 拆分--合并 弧
		Sxyz1 = GetpMotionSmax_Muti(&pM[i],Expand);  //  以 angle == 0.0 区分 线与弧, 否则出错. 重新计算 pM->Sxy  距离已 *2. 重新计算 Sxy, 含 Dz
		Sxyz2 = GetpMotionSmax_Muti(&pM[i+1],Expand);  //  以 angle == 0.0 区分 线与弧, 否则出错. 重新计算 pM->Sxy  距离已 *2. 重新计算 Sxy, 含 Dz
		if(Sxyz1 > _5mmpps  && Sxyz2 > _5mmpps)  continue; // 都大于 5mm 则 不合并
		Dz = max(fabs(pM[i].Dz),fabs(pM[i+1].Dz));	// 取最大值
		if(Dz < 1.0)	chgpps = _5mmpps;	// 最大 5mm
		else			chgpps = kpps/Dz;
		if(chgpps > _5mmpps)  chgpps = _5mmpps;
		halfSall		= (Sxyz1 + Sxyz2)/2.0;
		realChgpps		= fabs(halfSall - Sxyz1);
		if(realChgpps > chgpps)  realChgpps = chgpps;
		if(realChgpps < 5.0)	continue;			// 改变距离  太小 ， 则不合并
		//------- 切断 合并 -------anglet,Dz,x0,y0,xe,ye,Du,Dv,Dw 会修改 ，Sxy,Dz/Sxy=bbi 未改-----------
		if(Sxyz1 > halfSall)  	{ pp = &pM[i]; 	Ssplite = Sxyz1;  } // pM[i] 为拆分段
		else					{ pp = &pM[i+1];Ssplite = Sxyz2;   }
		kx = realChgpps / Ssplite;	// 取比例
		ddx = FtoINT((pp->xe - pp->x0)*kx);
		ddy = FtoINT((pp->ye - pp->y0)*kx);
		ddz = FtoINT(pp->Dz * kx);
		ddu = 0.0; //FtoINT(pp->Du * kx);
		ddv = 0.0; //FtoINT(pp->Dv * kx);
		ddw = 0.0; //FtoINT(pp->Dw * kx);
		//-----------anglet,Dz,x0,y0,xe,ye,Du,Dv,Dw，Sxy 会修改 ,Dz/Sxy=bbi 未改 ----------------------
		//ESTOP0;  //DEBUG
		if(Sxyz1 > halfSall)  { // i 为 减 ， i+1 为 加
			pdec = &pM[i];   					padd = &pM[i+1];
			pdec->xe 		-= ddx;				padd->x0 	= pdec->xe;
			pdec->ye 		-= ddy;				padd->y0 	= pdec->ye;
			pdec->Dz 		-= ddz;				padd->Dz 	+= ddz;
			pdec->anglet 	-= ddz; 			//padd->anglet 角度 不变
			//pdec->Du 		-= ddu; 			padd->Du 	+= ddu;
			//pdec->Dv		-= ddv;				padd->Dv 	+= ddv;
			//pdec->Dw		-= ddw; 			padd->Dw 	+= ddw;
			pdec->Sxy	= Sxyz1 - realChgpps;  	padd->Sxy 	= Sxyz2 + realChgpps;

		}else{	// i 为 加  i+1 为减 ，
			padd = &pM[i];						pdec = &pM[i+1];
			padd->xe 		+= ddx;				pdec->x0 	= padd->xe;
			padd->ye 		+= ddy;				pdec->y0 	= padd->ye;
			padd->Dz 		+= ddz;				pdec->Dz 	-= ddz;
			padd->anglet 	+= ddz; 			//pdec->anglet 角度 不变
			//padd->Du 		+= ddu;				pdec->Du 	-= ddu;
			//padd->Dv 		+= ddv;				pdec->Dv 	-= ddv;
			//padd->Dw 		+= ddw;				pdec->Dw 	-= ddw;
			padd->Sxy = Sxyz1 + realChgpps; 	pdec->Sxy 	= Sxyz2 - realChgpps;
		}
		//ESTOP0;
	}

	//--------- 错 位 后再 次 合并
	if(cnt < 5)		return;	// 不够 2 条线 则  退出
	if(startp == 2) { // 已 3 为 起 点 再 来 一次
		startp = 3;
		goto LindAddDecLoop;
	}

}

void CalculateRotateDir(kMotionCode *pp) // 计算 旋 转 方 向 pM+2  员  算 角度
{
	//F32 lastanglet;
	kMotionCode *pM;
	F32 baseangPPs,dpps;

	//---------- 与 thisp 统一角度 ----------
	pM = &pp[0];  // 定死为 向角
	//lastanglet = pM->anglet;	// 第一点的 anglet 为 PPS 值
	baseangPPs = FtoINT(((pM+2)->anglet-(pM+2)->angle) * zFactor);	//anglet 化为 pps
	//dpps = GetMinDzA(pM->anglet,baseangPPs);
	//if(dpps == 0.0) 	return;
	pM->anglet = baseangPPs;	//lastanglet;	// save 到 方
	dpps = GetMinDzA(pM->anglet,baseangPPs);
	if(dpps != 0.0) ESTOP0;// 刀方向 角

}

void CorrectlyRotateDir_byBBi(kMotionCode *pp) // 以 bbi 为线角. 纠正 旋  方 向 pM+2  员  算 角度
{
	F32 lastanglet;
	kMotionCode *pM;
	F32 baseangPPs;
	F32 dtpps;
	//---------- 与 thisp 统一角度 ----------
	if(CurrentDownGrade == 2) return;
	pM = &pp[0];  // 定死为 向角
	lastanglet = pM->anglet;	// 第一点的 anglet 为 PPS 值
	baseangPPs = FtoINT((pM+2)->bbi * zFactor);	//anglet 化为 pps
	dtpps = fabs(lastanglet - baseangPPs);
	if(dtpps > 55) ESTOP0;	// > 1 度 则 断点 调试
	pM->anglet = baseangPPs;	// save 到 方
}


void GetPathAngleSpeed(kMotionCode *pp,int cnt,F32 minAngleVel ) // 计算 Vt,endVt, anglet-->pps, Expand 线夹角，Dz-->pps( 刀方向 pps), 最大顶点速度, 放在 vt 中, Dz 改为 刀方向 。线夹角到 Expand 将 anglet,Dz 改为 pps ,Dz弧度转?Expand,  清?bVelCtr
{
	kMotionCode *pM;
	int i;
	F32 Brushangle; // 突变角
	//TiDuVar_vel UsedTiDu = *pTiDu;

	//---------- 与 thisp 统一角度 ----------
	pM = &pp[0];
	//lastanglet = pM->anglet;	// 已经与 pM+2 统一方向了, 调用 程序保证   第一点的 anglet 为 PPS �

	//----------bbi 为 anglet 的弧度 值 -------
	pM++;	// 落刀
	pM++;	// 第1 点 // bbi 表 线方向, Dz 表 , 弧度

	//----- 第 2 点以后 ---bbi 为角度（弧度），Dz 变化 角--------
	for(i=2;i<cnt-1;i++) //  角速度, 需褂下一点的变化角,  从2开始,址 , 0--旋转,1--落刀,  2 是
	{

		pM->vt = GetpMangleVel_byNextpM(pM,pM+1,minAngleVel,&Brushangle); //  计算该顶点速度。  除去圆心角, 算 起始角, Vthis,Vnext 未用. 以  pM+1->Dz 计算 本 顶 点 角度, 速度 vt 中
		pM->endVt = pM->vt;	// 本点顶点速度即是 所允许的最大尾速度
		if(Brushangle > 0.78) pM->FunFlag |= (1<<4);	//44.69=0.78,35=0.61 突变角大于 35度 则 设置 尾段， 转角 等待
		pM->Expand = Brushangle; //下一条的突变角 units: 弧度， 只有正值， 无负
		pM++;
	}
	//---------- 最后一点 , vt 中  -----------
	pM->Expand = 0.0; //下一条的突变角 units: 弧度， 只有正值， 无负
	pM->vt = minAngleVel; //UsedTiDu.EndVel;
	pM->endVt = pM->vt;	// 本点顶点速度即是 所允许的最大尾速度

}

//F32 GetDecSpeedPercent(int bJianShuBianJie) // 取减速比例
//{
//	F32 kx = 0.0;
//	if(bJianShuBianJie)	{ //减速边界 ExpandPara[143]
//		kx = abs(m_Para.ExpandPara[143]);
//	}else{	//0 间隙 减速
//		kx = abs(m_Para.ExpandPara[115]);
//	}
//	if(kx == 0)  kx = 20;
//	kx /= 100.0;
//	if(kx > 1.0)  	kx = 1.0;
//	if(kx < 0.03)	kx = 0.03;
//	return kx;
//}
//
//F32 GetBladeCutSpeed(int SpNum)
//{
//	F32 maxvel ;
//	if(HpglVel != 0.0)  {
//		maxvel = min(HpglVel,MachineCutting_Vel);
//	}
//	else	maxvel = MachineCutting_Vel;
//
//	//GetCutVelandAcc(F_PD,SpNum,0.0,0.0, &maxvel,&workacc,MUTILINE); // // 受 sp 刀具 , 切割模式 限止.  取 或 切割 vel,acc.  hpglvel=0.0, hpglacc=0.0;
//	return maxvel;
//}

//F32 FetchBladeDecSpeed(int bJianShuBianJie,int SpNum) // 取 0间隙 与 减速边界速度
//{
//	F32 vel = GetBladeCutSpeed(SpNum);
//	F32 kx = GetDecSpeedPercent(bJianShuBianJie);
//	vel *= kx;
//	if(vel < STARTVEL)  vel = STARTVEL;
//	return vel;
//}

//void SetPathZeroJianShuBianJieSpeed(kMotionCode *pp,int cnt)	// 减速 边界 速度设置  放在 vt 中
//{
//	kMotionCode *pM;
//	int i,j;
//	int flag,bJianShuBianjie;
//	F32 JianShuBianJieSpeed,ZeroClearaceSpeed;
//	F32 PianJiao;	// 偏角
//	F32 MaxSpeed,_15Speed,_01Speed;
//	F32 vel;
////	int bPF = 0;
//
//
//	//---------- 与 thisp 统一角度 ----------
//	pM = &pp[0];
//	//----------bbi 表 线方向 -------
//	//pM++;	// 落刀
//	//pM++;	// 第1 点 // bbi 表 线方向, Dz 表 , 弧度
////	SpNum = pM->SpNum;
//#define JIANSHUBIANJIE 1
//#define ZEROCLEARACE	0
//	JianShuBianJieSpeed = FetchBladeDecSpeed(JIANSHUBIANJIE,pM[2].SpNum);
//	ZeroClearaceSpeed 	= FetchBladeDecSpeed(ZEROCLEARACE,pM[2].SpNum);
//	_15Speed = FtoINT(120/Precision); // 0.12m/s
//	_01Speed = FtoINT(15/Precision); // 10mm/s
//	//----- 第 2 点以后 -----------
//	for(i=2;i<cnt;i++) //  角速度, 需褂下一点的变化角,  从2开始,址 , 0--旋转,1--落刀,  2 是
//	{
//		flag = pM[i].FunFlag & (1<<5);	// 取标志
////		if((pM[i].FunFlag & (1<<1)))		bPF = 1;	// 刀眼起点 , 需修改上点 尾速度
////		if((pM[i].FunFlag & (1<<2)))		bPF = 0;	// 刀眼起点 , 需修改上点 尾速度
//		if(!flag)	continue;	// 无减速 则 跳过
//		PianJiao = pM[i].Zoffset;	// 取偏角
//		if(PianJiao == 0)  { continue;}	// 是尾 则跳过
//		//ESTOP0;
//		if(abs(PianJiao) < 20)	MaxSpeed = _15Speed * 2;
//		else				MaxSpeed = _15Speed + 100.0/(F32)abs(PianJiao)*_01Speed;
//		bJianShuBianjie = 0;
//		if((pM[i].FunFlag & (1<<6)))	bJianShuBianjie = 1;
//		if(bJianShuBianjie)		vel =	min(MaxSpeed,JianShuBianJieSpeed); // 减速边界
//		else					vel =   min(MaxSpeed,ZeroClearaceSpeed);	// 0 间隙
//		//if(!bPF)
//		{ if(pM[i].v0 != 0.0)	{ pM[i].v0  = min(pM[i].v0,vel); } else {pM[i].v0 = vel; }}
//		// 找尾点
//		for(j=i+1;j<cnt;j++){
//			//if((pM[j].FunFlag & (1<<1)))	{ 	bPF = 1;	}// 刀眼起点 , 需修改上点 尾速度
//			flag = pM[j].FunFlag & (1<<5);	// 取标志
//			//if(!bPF)
//			{ if(pM[j].v0 != 0.0)	{ pM[j].v0  = min(pM[j].v0,vel); } else {pM[j].v0 = vel; }}
//			//if((pM[j].FunFlag & (1<<2)))		bPF = 0;	// 刀眼终点 , 需修改上点 尾速度
//			if(flag)	break;	// 找到尾
//		}
//		i = j;
//	}
//	//---------- 最后一点 , vt 中  -----------
//	pM->vt = STARTVEL;
//}

int PathToArcline(kMotionCode *pp,int cnt)	// 修改 pM->Dz, pM->angle,pM->bbi, LineType,曲线光滑 , 暂时封锁  转换成 弧线
{
	int i;
	F32 lastanglet;
	kMotionCode *pM;


	//--------- 初始角------------------------------------
	pM = &pp[0];
	//GetMaxArcErr();	// 取误差值, 初始化 D200, D013 , 根精度相关
	lastanglet = pM->anglet/zFactor;	// 已经与 pM+2 统一方向了, 调用 程序保证 初始角 , 化为 弧度 , 首点的 bbi,Dz 表 比例, Dz 表?pps
	//ESTOP0;	// DEBUG
	//-------- 计算 突变角  放入Dz ------------------
	for(i=2;i<cnt;i++) // 从2开始,址 , 0--旋转,1--落刀,  2 鞘椎愕?
	{
		if(pM[i].LineType == MUTIARC)	pM[i].Dz -= pM[i].angle; // 线 突变角, 需减去 圆心角
		else { if(pM[i].angle != 0.0)	ESTOP0; }
	}

	//------------------ 计算 Dz 线 夹角 --------------
	for(i=2;i<cnt;i++) // 从2开始,址 , 0--旋转,1--落刀,  2 鞘椎愕?
	{
		pM[i].Dz = pM[i].bbi - lastanglet; // 线 变化角, 弧度
		lastanglet = pM[i].bbi;	// 为下一点计算准备.
	}

	//-------- 重新计算 anglet 与 dtangle, 即 bbi,与 Dz
	return SUCCEED;
}

int HpglCurvetoArcline(PHPGLLINECURVE m_pQ)	// 修改 pM->Dz, pM->angle,pM->bbi, LineType,曲线光滑 , 暂时封锁  转换成 弧线
{
	int cnt;
	psHpglLine thispLine;
	int i;
	F32 thisDz,nextDz;

	//-----------------------------------------
	cnt = Curve_pQ_GetQueueLen(m_pQ); //长度
	if(cnt < 2)  return SUCCEED;
	Curve_pQ_SetPos(CURVEHEAD,m_pQ); //指向首数据
	thispLine = Curve_pQ_GetNextID(m_pQ); //取数据

	//-------- 计算 突变角  放入Dz ------------------
	for(i=1;i<cnt-1;i++) // 修改 thispLine[i]的  angle,anglet,r, nCommandID
	{
		if(thispLine[i].nCommandID != F_PD && thispLine[i].nCommandID != F_PH ) {  continue; }
		if(thispLine[i].angle != 0)  ESTOP0;	// 出错
		thisDz = thispLine[i].anglet - thispLine[i-1].anglet;	// 本线段 突变角值
		nextDz = thispLine[i+1].anglet - thispLine[i].anglet;
		nextDz -= thispLine[i+1].angle;
		HpglToArcConvert(&thispLine[i],thisDz,nextDz); // Dz 为 弧度。arcs 为 pps. 修改 thispLine[i]的  angle,anglet,r, nCommandID
	}

	return SUCCEED;
}


// 曲 线 偏 计 算 , 需要取刀宽
//int	CenterCaluclate_A(kMotionCode *pp,int cnt) //CurveDeal  重新计算  Sxy,x0,y0,xe,ye , 但 Dz 未算, anglet为弧度:
//{									// 需将 bVelCtr=1,2 改变为 弧或线段
//	kMotionCode *pM;
//	int i, Bladeindex,BladeNum;
//	F32 OverLenPPs;			//units: pps  // 线段方向
//	F32 CenterOffsetPPs;	//pps  ㄏ叻津
//
//	//------ 允 许 偏 心 或 多 裁 裁 刀 则 计  偏 心 ------
//	pM = pp;
//
//	//--- 取 X, Y 偏 心 距 ----- 无 方 向 则 不 计 算 偏  -------
//	Bladeindex = GetBladeIndex(pM->SpNum);  // 刀 ?号
//	OverLenPPs = GetXCenterOffsetPPs(Bladeindex);	// 暂停 取 消 刀前 锋 的 关联， !bDir 返回 0pps .  可以是负 刀前锋, units: pps  //与交叉量重?X 方向偏? 线段方向
//	CenterOffsetPPs = GetYCenterOffsetPPs(Bladeindex);	// 暂停 取 消 刀前 锋 的 关联， !bDir 返回 0pps ,  斜刀,  Y 方向偏心  , 可以是负
//
//	// ------ 平刀 , 冲 孔 ,PT3   --------
//	BladeNum = m_Para.DesignPara.Blade_Info[Bladeindex].BladeNum;
//	if(IsPunch_A(BladeNum))
//	{
//		ShowMessageA("\n\rCall CenterOffset ERR!");	// PC, LCD 显示
//		ESTOP0;
//		return PATHINVOKEERROR;  // 路径调用 出错
//	}
//
//	//-----斜刀不  bEnCenterOffset 控  ----- 无 偏 心 计 , 填充 pM->x0,pM->y0 -----
//	if(OverLenPPs == 0.0 && CenterOffsetPPs == 0.0)
//		return FAILED;
//
//	//----当 前 座 标 为 pM->x0,pM->y0,不 需 要 偏 心 计 算 , 首 点 (pM->xe,pM->ye) 需偏心计算 , 图文刀例外  ---------------
//	// 第 一 点 anglet 已 化 为 pps
//	{
//		I32 xe = pM->xe, ye = pM->ye;
//		PointCenterOffset_B(OverLenPPs,CenterOffsetPPs,&xe ,&ye , pM->anglet / zFactor,0);	 // 旋转 点.  加. 偏 心 计 算  // 计 算 偏 心 距
//		pM->xe = xe; pM->ye = ye;
//	}
//	pM++;	// 旋?刀 指 令
//	pM++;	// 落刀  跳 过
//
//	//---------- 其 它 点 ---------------------
//	for(i=2;i<cnt; i++)  // 偏心 补 , Sxy 的值 不再正确
//	{
//		//--已初始 数据 ----bDir ,v0 ,,xe ,ye ,anglet ,bVelCtr ,LineType,angle,r ,Sxy, anglet 已是 pps
//		{
//			I32 xe = pM->xe, ye = pM->ye;
//			PointCenterOffset_B(OverLenPPs,CenterOffsetPPs,&xe ,&ye ,pM->anglet/zFactor,0);	// 加  //偏 心 计 算  //计算偏心?
//			pM->xe = xe; pM->ye = ye;
//		}
//
//		//----next point--------
//		pM++;
//	}
//	return	 SUCCEED;
//}

//---Fill x0,y0 ,  pM 变形后 的 r, LineDir: bbi, 夹角  Dz (弧度),  Sxy, 填充 x0,y0 , 夹 值   Dz (弧度), ---
void CalculatePathDir(kMotionCodeQueue *pMQ)  //pM->bbi 线方向.pM->Sxy,pM->Dz 变化角( 弧度 ).  删除 Sxy<5 的点. 夹角 Dz 中, 计 Motion Code 中的线方向到 bbi, 夹 值 Dz 中, 单位 弧
{
	int i,cnt;
	F32 baseAngle;
	F32 x0,y0;
	F32 dx,dy,Sxy;
	kMotionCode *pM,*pTarg;

	//-----------角度 计算 ------------------------
	cnt = pMQ->MotionCodeNo; // 点数
	pM = &pMQ->pMotionCode[0];	
	
	//---------------------------------------------
	// -- 初始角 ---
	i = 0;
	baseAngle = pM->anglet/zFactor;	// 起始角 -->pps，已经与 pM+2 统 一, 调用 程序保证 初始角 , 化为 弧度 , 首点的 bbi,Dz ?比例, Dz 表转角,pps
	//ESTOP0;
	if(fabs(baseAngle) > 60.0)
	{
		printf("There is angle error!");
	}
	dx = pM->xe - pM->x0;
	dy = pM->ye - pM->y0;
	pM->Sxy = GetDistanceXY(dx,dy);  // 重新计算 Sxy
	x0 = pM->xe;
	y0 = pM->ye;

	pM++;	// 落刀
	pM++;	// 第一点 // bbi 表 线方向, Dz 表差角, 弧度
	pTarg = pM;
	for(i=2;i<cnt;i++) // 从2开始,址 , 0--旋转,1--落刀  2 是首点地
	{
		//-------- 填充 x0,y0, 计算 Sxy, ---------------
		pM->x0 = x0;  //  起始点
		pM->y0 = y0;
		Sxy = GetDistanceXY((pM->xe-pM->x0),(pM->ye-pM->y0));

		//--- Sxy, 用到 pM->x0,pM->y0--- 计算 线 方向---bbi, -- 弧度 ----
		if(Sxy < 1.0  )	ESTOP0;	// > 10.0 (0.06mm) 且 无 Du 的 点 则被删除
		//if(pM[0].x0 == 198435.0 && pM[0].y0 == 110283.0 )	ESTOP0;	//DEBUG
		x0 = pM->xe;	// 下一点起点
		y0 = pM->ye;
		baseAngle = CalculatePMDirection(pM,baseAngle); 	// 计算 Sxy,bbi,Dz.  .  计算  线方向   bbi, Sxy=0时, 返回 baseAngle.  1. baseAngle 为基准方向 , 2. 计算 pM 的 方向(bbi 弧度), 夹角 Dz
		if(pTarg != pM)	{ ESTOP0; *pTarg = *pM;	} // 出错。  复制 , 相同 则不需要复制
		pTarg++;

		//------ 更新源 -------
		pM++;	
	}

}

//填充 x0,y0 , Sxy ,转 anglet 为 pps,  计算 Dz = anglet-anglet0  bbi=Dz/Sxy
void CalculatePathDir_First(kMotionCodeQueue *pMQ)  //pM->bbi 线方向.pM->Sxy,pM->Dz 变化角( 弧度 ).  删除 Sxy<5 的点. 夹角 Dz 中, 计 Motion Code 中的线方向到 bbi, 夹 值 Dz 中, 单位 弧
{
	int i,cnt;
	F32 x0,y0;
	F32 dx,dy;
	kMotionCode *pM;
	F32 anglet0;

	//-----------角度 计算 ------------------------
	cnt = pMQ->MotionCodeNo; // 点数
	pM = &pMQ->pMotionCode[0];

	//---------------------------------------------
	// -- 初始角 ---
	i = 0;
	anglet0 = pM[2].anglet; //pM->anglet;  // 角起 始
	dx = pM->xe - pM->x0;
	dy = pM->ye - pM->y0;
	pM->Sxy = GetDistanceXY(dx,dy);  // 重新计算 Sxy
	x0 = pM->xe;
	y0 = pM->ye;
	//ESTOP0;
	for(i=2;i<cnt;i++) // 从2开始,址 , 0--旋转,1--落刀  2 是首点地
	{
		//-------- 填充 x0,y0, 计算 Sxy, 转换 anglet 为 pps, 计算 Dz , bbi ---------------
		pM[i].x0 		= x0;  //  起始点
		pM[i].y0 		= y0;
		if(pM[i].LineType != MUTIARC)	pM[i].Sxy 		= GetDistanceXY((pM[i].xe-pM[i].x0),(pM[i].ye-pM[i].y0));
		pM[i].bbi 		= pM[i].anglet; // 弧度角 转移到 bbi 中
		pM[i].Dz		= pM[i].anglet - anglet0;	// 变化角， 弧度值
		anglet0 		= pM[i].anglet;	// 为下一步准备
		pM[i].anglet 	= FtoINT(pM[i].anglet * zFactor);	// TO pps

		//-----------------------------------
		x0 = pM[i].xe;
		y0 = pM[i].ye;
	}

}





F32 GetMaxVheByVz(const kMotionCode *pM,F32 vz,F32 *pSmax)  // 根据 最大 Vz 速度 计算 最大 合 速度
{
	F32 Vmax;
	F32 dz = fabs(pM->Dz);
	vz = min(vz,MachineRollVel);
	*pSmax = pM->Sxy;	// pM->Sxy 已 是 合 长度 ， GetpMSmax(pM,1.0); 	// 兼容 方式 计算 距离
	if(dz < 1.0) dz = 1.0;
	Vmax = *pSmax/dz * vz; // 由于 dz 需 除 以 3 , vz 需除以3, 所以  不除也 不 乘
	return FtoINT(Vmax);
}

//void GetPathZAngleSpeed(kMotionCode *pM,int cnt)  //只 修改 vt, thisVt.  Z 轴提速并 最大 旋转速度 限止 合 速度。  注 ： 无 首 2 点,pM 已全是 轨迹 点
//{
//
//	volatile int i,bNoZ;
//	F32 Smax,Sxy,Vmax;//RollVt;
//	F32 nextSmax; //nextVmax;
//	F32 bei,vk;
//	F32 bPF = 0;
//	volatile F32 thisAngleZ,nextAngleZ,dangleZ,Vz,VmaxByMachineRollVel;
//
//	//------ 无  方向 ----------------
//	bNoZ = GetbNoZ(pM->SpNum);
//	if(bNoZ) 		return; // 无方向 , 无 Z 运动
//
//	//-------- 有 方向 -----加入 最大 旋转 速度 限止 -----------
//
//	for(i=0; i<cnt; i++) // 使用了 pM->acc 保存 v合/vxy, pM->bbi = Dz/Sxy
//	{
//		//----- Z 轴 顶 点 提 速 --------VmaxByMachineRollVel--------
//		Vmax = GetMaxVheByVz(&pM[i],MachineRollVel,&nextSmax);	//  Vmax = nextVmax;	//GetMaxVheByVz(&pM[i],MachineRollVel,&Smax); // 根据 最大 MachineRollVel 速度 计算 最大 合 速度
//		Smax = nextSmax;
//		Sxy = GetDistanceXY(pM[i].xe-pM[i].x0,pM[i].ye - pM[i].y0) ;
//		pM[i].thisVt 	= FtoINT(min(pM[i].thisVt,Vmax));	// 限止 thisVt,
//		pM[i].vt 		= FtoINT(min(pM[i].vt,Vmax));		// 限止 本 段 尾 速度
//		//-----------------------------------
//		if(pM[i].FunFlag & (1<<1))	{
//			bPF = 1;  // 刀眼开始
//			pM[i-1].vt = STARTVEL+200;
//		}
//		if(pM[i].FunFlag & (3<<2))	//刀眼顶 点 为起跳速度 ((pM->FunFlag & (1<<3)) || (pM->FunFlag & (1<<2))  || (pM->FunFlag & (1<<1)))
//		{
//			//ESTOP0;
//			if(pM[i].FunFlag & (1<<2))  bPF = 0;
//			pM[i].vt = STARTVEL+200;	// 本点  尾速 设为起跳速度
//		}
//
//	}
//}

void FilePathPointV0Vmax(kMotionCode *pM,int cnt)  // 只修改 v0,vmax.  填充 v0,vmax,vt, 观察用
{
	int i;
	F32 v0 = pM[0].thisVt;
	//-------- --------
	//v0 = max(TiDu_Vt.StartVel,MINVEL); 	//STARTVEL;
	for(i=0; i<cnt; i++) // 最 小 1。25 MS 限止
	{
		pM[i].v0 		= min(v0,pM[i].thisVt); // 需小于 允许速度
		pM[i].vmax	 	= pM[i].thisVt ;
		v0 				= pM[i].vt;		//pM[i].vt 		= FtoINT(min(pM[i].vt,vmax));
	}
}

void ClearDzbybNoZ(kMotionCode *pM,int cnt) // 计算 bbi + Drivervel + Reals , return Drivervel
{
	int i;
	//int bNoZ = GetbNoZ(pM->SpNum);

	//if(bNoZ)
	{	// Dz 清 0
		for(i=0;i<cnt-1; i++) //
		{
			pM[i].bbi = pM[i+1].Dz;	// 本顶点变化值。  bbi 化为变化值
			//pM[i].Dz = pM[i].Expand; // 突变角值
			pM[i].Dz = 0.0; // Dz 清 0
		}
		pM[cnt-1].bbi = 0.0;	// 最后顶点变化值=0。  bbi 化为变化值
		pM[cnt-1].Dz = 0.0; // Dz 清 0
	}
}

void CalCurve_bbi(kMotionCode *pM,int cnt) // 计算 bbi 为 曲率， 为计算 速度 与 分段 用
{
	int i;
	//F32 Sxy;
	for(i=0;i<cnt; i++) // (Dz-14)/55=0。25  度 后 再 /2 来做为  曲率 。
	{
		pM[i].bbi = pM[i].Dz/pM[i].Sxy;
	}
}


//F32 GetMaxvel(int machinemodel) // return unit: mm/s
//{
//	int bkmode;
//	F32 gradeno;
//	switch(machinemodel)
//	{
//		case GLK_MACHINE:	//
//			if(GLT_MACHINE)	gradeno = 600.0;	// GLT 最高切钏俣�      0.6m/s
//			else			gradeno = 400.0;	// GLK, GLS 罡咔懈钏俣?0.4m/s
//			break;
//		case SC_MACHINE:
//			gradeno = 1800.0;	//1.5m/s, 1.2m/s;
//			break;
//		case SC_TMACHINE:	//
//			gradeno = 1800.0;	//1.5m/s, 1.2m/s;
//			break;
//		case PK2_MACHINE:
//			gradeno = 1000.0;	//1.0m/s, 1.2m/s;
//			break;
//		case BK_MACHINE:
//		case BKM_MACHINE:
//		case SK_MACHINE:
//		case TK_MACHINE:
//			gradeno = 1800.0;	//1.5m/s, 1m/s
//			bkmode = GetBKMachineModel();// 取 BK 分 型 号
//			if(bkmode == 4)	 gradeno = 1920.0;// BK4 1.8M/S
//			break;
//
//		default:
//			gradeno = 800.0;	//0.8m/s
//			break;
//	}
//	return gradeno;
//}

//F32 GetMachineModelCurveVel(void)	//pps 取 机 型 曲 线 最 大 速 度
//{
//	F32 maxvel;
//	maxvel = GetMaxvel(MachineModel);	// unit: mm/s
//	maxvel /= Precision;	// mm/s -->pps/s
//	return maxvel;
//}

//----- 取 钚〖 浠�  --------
//先计算到 pbaseAngle夹莇z?计算 pM 的方向 anglet,pps 并保  pbaseAngle中, 返回 dz.
// 1. baseAngle 为基准  较 , 2. 计算 pM 的 方向(bbi 弧度), 夹角 Dz( 弧度)
F32 CalculatePMDirection(kMotionCode *pM,F32 baseAngle) 	// 计算 Sxy,bbi,Dz.  1. baseAngle(pps) 为基准方向 , 2. pM 的 向(bbi 弧度), ,替.
{ // 不 含 MUTIARC6
	ArcPos arc;
	F32 anglet,dz,sxy;
	int bOk = 0;
	if(pM->LineType == SINGLEARC || pM->LineType == MUTIARC )  // 弧 则重算 arc, 及 arc.r
	{
		bOk = GetArc(&arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); 
		if(bOk)		pM->r = arc.r;
		else	{	
			//ESTOP0; // debug 
			pM->LineType = MUTILINE;	
			pM->angle = 0.0;
		}

	}
	if(bOk) // 圆 弧  anglet , pps, sxy 一定不  0
	{
		anglet = arc.anglet ; //   弧度
		if(pM->angle < 0.0) anglet -= PI/2; 	// 切线 角
		else				anglet += PI/2;
		sxy = arc.r * fabs(pM->angle);
	}
	else	// 线 段 , 重新计算   anglet , 弧
	{	F32 dx,dy;
		dx = pM->xe - pM->x0;
		dy = pM->ye - pM->y0;
		sxy = 1.0;
		if(dx == 0.0 && dy == 0.0) 	anglet = baseAngle;
		else						anglet = GetCutDirectionA(dx,dy,&sxy);	//取线的方向 anglet 为 弧度  , dx,dy = 0则出错
	}
	dz = GetMindtangle(anglet - baseAngle); // 取最小差角
	anglet = baseAngle + dz;	// 弧度 , 圆弧含圆心角
	//------ 保存 anglet,sxy , 不再 保存夹角 ----------
	pM->bbi = anglet; //线方向, 以 bbi 保 , 切线角 .  弧度
	pM->Dz 	= dz;
	pM->Sxy = sxy;	// 计算 线长

	return anglet;

}



//F32 GetpM_arcs(kMotionCode *pM,int bMuti,int bBust_r) //求 等 效 弧 长
//{
//	return pM->Sxy;
//	if(pM->LineType == MUTIARC) // 弧 , 直接 取 pM->vt 即可
//	{
//		if(bMuti)	Sxy = pM->Sxy/2.0; // MUTI 时 Sxy 已 * 2
//		else		Sxy = pM->Sxy;
//		#define BUSTSXYFORR 1000.0f
//		if(bBust_r)	{if(Sxy > BUSTSXYFORR) Sxy = BUSTSXYFORR;	} //2000=12mm 端点 速 才 限 长。  9mm, 1 度 时, r= 0.5729m , vel=1.5m 时 acc=1.5*1.5/r = 3.92m/ss=0.4G
//	}else  { // 线段
//		//-----------计算 长度 值 -----------------------
//		if(bMuti)	Sxy = pM->Sxy/2.0;  // MUTI 时 Sxy 已 * 2
//		else		Sxy = pM->Sxy;
//		if(!bBust_r)	{if(Sxy > 2000.0) Sxy = 2000.0; } // 向心
//		else 			{if(Sxy > BUSTSXYFORR) Sxy = BUSTSXYFORR;	} //2000=12mm 端点 速 才 限 长。  9mm, 1 度 时, r= 0.5729m , vel=1.5m 时 acc=1.5*1.5/r = 3.92m/ss=0.4G
//	}
//	return Sxy;
//}



/*
F32 kx = 1.0;  // Only use for debug 
//F32 kxv = 1.0;  // Only use for debug
// 取 曲 线 点 的 加 速 度
// GetDirectPointToPoint , max30vel 与 GetMachineModelVelGradeNo 相关 , bUseExpand 表示 褂?Expand的值, --- 线角
F32 GetMaxAccandSpeed(F32 *panglet0,kMotionCode *pM,F32 *pVel,F32 MaxAcc,F32 MinAcc,F32 rotateacc) //arcs<0 则 出 错 , anglet0
{
	F32 v1,r;
	F32 Acc;
	F32 Dist;
	int bV1;

	//bV1 = 0;
	//if(bUseExpand) // 采用 Expand值为线角, 使用 夹角计算
	// Expand 为 Dz 变化角 , 弧度 值
	if((pM+1)->LineType == MUTIARC) // 计算点速度. 下段弧 , 直接 � pM->vt 即可
	{
		r = (pM+1)->r;  // r 用于计算 加速度
		pM->Expand = 1.0;	// 还原 Expand 本来意义, 为
		bV1 = 1;  // 被免使用跳转语句, 运行加速
	}else  { // 下段不为 弧  , 采用向心加速限止 --- 使 Expand 中的角度值  计算 r,  速 度--
		r = GetpM_r_A(pM,pM+1);  //使用 Expand, 采用夹角方式 扑?刃?刖�,  ??� 等 效 圆 弧 半 径
		pM->Expand = 1.0;	// 还原 Expand 本来意义, 为以后计算准?
		bV1 = 0;
	}
	//-------------------------
	if(!bV1)	v1 = GetRollAcc_vel(r,rotateacc);	// //  /1.22 为 真 正 向 ?限 止 ,	 //?向 心 加 速 ?限 止 的 ??速 度
	else		v1 = pM->vt;
	//--------------  速度 加速度计算-------------------------
	if(v1 < STARTVEL)	v1 = STARTVEL;	// DEFINEMINVEL;
	*pVel = v1;

	//------ 定 加 速 度 , 采 用 长 度 + 角度 限 加 速 度 , 线段越短, 加速度越小 --------------------
	Dist = r/7;  // 8 度时 的弧长 , Dist = Sxy < 1000
	if(Dist > pM->Sxy)	Dist = pM->Sxy;
	Acc = sqrt(Dist/500.0); // 3mm 最大铀度
	if(Acc >= 1.0) Acc = 1.0;
	Acc *= MaxAcc;
	if(Acc < MinAcc) Acc = MinAcc;
	return Acc;

}

F32 GetRollMaxSpeed(kMotionCode *pM,F32 rotateacc) //会修改 pM->Expand, arcs<0 则 出 错 , anglet0
{
	F32 vel,r;
	int bV1;
	//bV1 = 0;
	// Expand 为 Dz 变化角 , 弧度 值
	if((pM+1)->LineType == MUTIARC) // 点速度. 下段弧 , 直接 取 pM->vt 即可
	{
		r = (pM+1)->r;  // r 用于计算 加速度
		pM->Expand = 1.0;	// 还原 Expand 本来意义, 为以后计算准备
		bV1 = 1;  // 被免使用跳转语句, 诵屑铀?
	}else  { // 线段 , 采用向心加速限止 --- 使 Expand 械慕嵌戎  扑?r,  速 度--
		r = GetpM_r_A(pM,pM+1);  //使用 Expand, 采用夹角方式 扑?刃?半径,  ??为 等 效 圆 弧 半 径
		pM->Expand = 1.0;	// 还原 Expand 本来意义, 为以后计算准?
		bV1 = 0;  // 
	}
	//----------------------
	if(!bV1)	vel = GetRollAcc_vel(r,rotateacc);	// //  /1.22 为 真 正 向 ?限 止 ,	 //?向 心 加 速 ?限 止 的 ??速 度
	else		vel = pM->vt;
	//--------------  速度 加速度计�-------------------------
	if(vel < STARTVEL)	vel= STARTVEL;	//DEFINEMINVEL;
	return vel;
}
*/
//F32 GetpM_r_Brust(kMotionCode *pM)
//{
//	F32 r = GetpM_r(pM); // 使用 Expand 为夹角 取等效 r, bEnd 无用. 只对 pM 已切断的 小线段转角有效
// 	if(r < 10.0) r = 10.0;
// 	return r;
//}




F32 GetpMMaxVel(F32 sxy,F32 acc,F32 vxy0,F32 maxvel,F32 bbixy,int bSacc,int bDir)  //laser  返回合速度. 由 sxy,acc,vxy0 计算 加速可到 的 vel
{
	F32 vxy,v2;
	F32 LL = sxy;

	if(bSacc)	vxy = GetSaccVt(acc,LL,vxy0,INCVELOCITY);	//laser Sacc计算可到 , pM->Dw 为 acc
	else		vxy = GetTaccVt(acc,LL,vxy0,INCVELOCITY);	//laser Tacc
	if(vxy > maxvel) 	vxy = maxvel;
	if(bDir) 	v2 = vxy * bbixy;	//bbixymin;  //旋 转 最 大 速 度 限 止 ?计 算, 不 ?要 ?次 计 算
	else		v2 = vxy;
	return 		v2;
}


#define MUTI_01GACC 33200.0	// muti 状态下的 0.1G 加速度 值
//---- vt --> T 分 4 段, 0~0.1,0.1~0.5,0.5~1,1~1.5--------
// 1 段: T=T0max+(vt-0)/0.1*AccK0    0.1m/s T1max = T0max + 0.1/0.1*AccK0 = T0max + K0, 	   AccK0 = 0.07
// 2 段: T=T1max+(vt-0.1)/0.1*AccK1  0.5m/s T2max = T1max + (0.5-0.1)/0.1*AccK1 = T1max+0.056  AccK1 = 0.014
// 3 段: T=T2max+(vt-0.5)/0.1*AccK2  1.0m/s T3max = T2max + (1.0-0.5)/0.1*AccK2 = T2max + 0.05  AccK2 = 0.01
// 4 段: T=T3max+(vt-1.0)/0.1*AccK3  1.5m/s T4max = T3max + (1.5-1.0)/0.1*AccK3=T3max+0.015 	AccK3 = 0.003
F32 GetSaccTByVt(F32 dvt,int bLarge) // laser  vt : unit: m/s
{
	return 0.01; // 10ms
}

//{
//	F32 Tx,Tpress,pressT,largetx1,largetx2;
//	int bHurried;	// 急促 模式
//
//	Tpress = GetPressmodeTx(&bHurried);	// 取 减振 模式  时间
//	dvt = fabs(dvt);  // unit: m/s
//	 if(	dvt <= MotionAccCtr.T1vel)  	{ Tx = T0max + dvt/0.1* MotionAccCtr.AccK0; 		  } // <0.09m/s
//	else if(dvt <= MotionAccCtr.T2vel)  	{ Tx = T1max + (dvt- MotionAccCtr.T1vel)/0.1* MotionAccCtr.AccK1; } // <0.15m/s
//	else if(dvt <= MotionAccCtr.T3vel)  	{ Tx = T2max + (dvt- MotionAccCtr.T2vel)/0.1* MotionAccCtr.AccK2; } // <0.19m/s
//	else if(dvt <= MotionAccCtr.T4vel)  	{ Tx = T3max + (dvt- MotionAccCtr.T3vel)/0.1* MotionAccCtr.AccK3; } //<0.35m/s
//	else if(dvt <= MotionAccCtr.T5vel)  	{ Tx = T4max + (dvt- MotionAccCtr.T4vel)/0.1* MotionAccCtr.AccK4; }
//	else									{ Tx = T5max + (dvt- MotionAccCtr.T5vel)/0.1* MotionAccCtr.AccK5; }
//	//----- 减振时间 --------------
//	if(Tx > 0.06)	pressT = min(((Tx-0.06)*0.4),Tpress);
//	else			pressT = 0.0;
//	//---- SMALL,LARGE,LARGELARGE 时长  模式 累加 -------
//	if(bLarge == SMALLT) 			{Tx -= T0max; Tx += 0.010;} //Small 以 10ms
//	else if(bLarge == CURVELARGET) 	{// largelarge  圈 多 50ms largelarge
//		if(Tx > 0.06)	largetx1 = min(((Tx-0.06)*0.5),0.06);
//		else			largetx1 = 0.0;
//		if(Tx > 0.2) 	largetx2 = min(((Tx-0.2)*0.5),0.06);
//		else		 	largetx2 = 0.0;
//		Tx += (largetx1 - largetx2);
//	}
//	//------ 加减振时间 ---------
//	Tx += pressT;
//	if(bHurried) Tx *= 0.6;	// 时间 0.6
//	if(Tx < T0max) Tx = T0max;
//
//	return Tx;
//}
#define ZMOVE 0
F32 GetSaccTByVt_pps(F32 dvtpps_XY,int bLarge,F32 Expand,int bXYmove) // laser 根据 Expand 还原为真实 速度, 不需要, 因为 dvtpps 为虚. dvtpps : unit: pps
{
	F32 vt,Tx;
	
	vt = dvtpps_XY*Precision/Expand/1000.0;	// 需要 Expand 还原 实际 速度,  pps --> m/s
	if(vt > 3.0) { ESTOP0; vt = 3.0; }
	Tx = GetSaccTByVt(vt,bLarge);	//laser 10ms  需 实际 值 realValue
	//if(bXYmove == ZMOVE) {
		//Tx /= 4.0;	// Z 轴 时间 为 1/4
		//if(Tx < T0max/2.0) Tx = T0max/2.0;
	//}
	return Tx;
}


//int SpeedShapeVerify_B(F32 v0,F32 vend,F32 vmax,F32 *Ovmax,F32 kx) // 单线
//{
//	F32 dvel;
//	// 加减速 形状  破坏 , 则 以 max(v0,vend) 最大速度限止
//	*Ovmax = max(vend,v0);	// 输出 最高速度
//	dvel = vmax - *Ovmax;
//	if(dvel < 1000.0 || dvel < (*Ovmax * kx) ) 	return 1;	// 速度 形状 需 修正
//	else										return 0;	// 速度 形状 正确
//}


//----- 取 由 v0,vt 确定 的 acc ----------
F32 GetAccBy_VoVt(F32 vt,F32 v0,int bLarge,F32 expand,int bXYmove) // 取 由 v0,vt 确定 的 acc
{
	F32 Tx,acc;
	if( vt - v0 < 500.0) return 1000.0;	// 速度 差 太小 则 不计算  acc
	Tx = GetSaccTByVt_pps(fabs(vt-v0),bLarge,expand,bXYmove); // 10ms.  laser
	acc = GetSaccAccByV(Tx,v0,vt);	//laser  pps
	return acc;
}

//------------------ v0,s 定 , vt,workacc 不定 ------------------------------------
//step1: tx = s/v0; 若 tx < T0max 则 匀速
//step2: fabs(vt - v0) < 2000.0   则 匀速
//step3: dvt-->Tacc: 由 vt-v0 取 对应 的 Tacc。 acc=min(Tacc,workacc). 过程 由中间量 Tx 实现. (vt,v0)--GetSaccTByVt_pps-->Tx; (v0,vt,Tx)--GetSaccAccByV-->acc; acc = min(acc,workacc);
//step4: (v0,acc,s)--GetSaccVt-->Tvx;  由 v0,acc,s 计算 Tvx, vx = min(vt,Tvx);
//step5: 若 vt - Tvx < 1000.0 则 *oacc=Tacc,*Ovel=Tvx; 退出 , 否则 vt=Tvx 继续 step2
// 只 计算 加速 --- 减 速 则出错 ---------
//int GetCorrectAcc(F32 v0,F32 vt,F32 workacc,F32 s,F32 *Oacc,F32 *Ovel,int bLargeT,F32 Expand,int bXYmove) // 以 XY 速度 计算, 恰当 的 acc,mint
//{
//	F32 acc,vx,Tvx,Tacc,kvx,kva,dvx,dva;
//	int i;
//	F32 Tx;
//
//	//----------------------------
//	if(vt <= v0) { ESTOP0; return YUNVELOCITY; }//返回 匀速段
//	Tx = s/v0; //
//
//	//----- step1 ----tx < T0max 则 匀速 --------------------------------------------------
//	*Oacc = workacc; *Ovel = v0;	// 匀速
//	if(Tx <= T0max || vt - v0 < 1500.0 ) 			return YUNVELOCITY; //返回 匀速段
//	i = 0;  // 计次 清 0
//	// 计算 由 vt-v0 取 对应 的 Tacc
//	Tacc = GetAccBy_VoVt(vt,v0,bLargeT,Expand,bXYmove); // 由 v0,vt 确定 的 Tacc
//	Tacc = min(Tacc,workacc);
//	do{
//	//---- step2: fabs(vt - v0) < 2000.0   则 匀速 ----------------------------------------
//		if(fabs(v0-vt) < 1500.0) { *Oacc = acc; *Ovel = v0; return YUNVELOCITY;} // <2k 匀速 . 返回 匀速段
//
//	//----step3: dvt-->acc: 由 vt-v0 取 对应 的 acc。 acc=min(acc,workacc).--------------
//		acc = Tacc;
//
//	//--step4: (v0,acc,s)--GetSaccVt-->Tvx;  由 v0,acc,s 计算 Tvx, vx = min(vt,Tvx)--------
//		Tvx = GetSaccVt(acc,s,v0,INCVELOCITY);
//		vx = min(Tvx,vt);
//	//---step5: 若 vt - Tvx < 1500.0 则 *oacc=Tacc,*Ovel=vx; 退出 , 否则 vt=vx 继续 step2
//		dvx = vt - vx;
//		if(vt < 100000.0)	kvx = 1.0;	//dvx/vx;
//		else				kvx = dvx/vx;
//		if( dvx < 1500.0 || kvx < 0.03 ) {*Oacc = acc; *Ovel = vx; return INCVELOCITY; } // 正� 出
//		i++;
//		vt = vx;
//	//-- 计算 � vt-v0 取 对应 的 Tacc ---
//		Tacc = GetAccBy_VoVt(vx,v0,bLargeT,Expand,bXYmove); // 由 v0,vx 确定 的 acc
//		Tacc = min(Tacc,workacc);
//		dva = acc - Tacc;
//		kva = 1.0;	//dva/Tacc;
//		if( dva < 1500.0 || kva < 0.01 )  	{*Oacc = acc; *Ovel = vx; return INCVELOCITY; } // vel 确定的 acc 正常 退出
//	}while(i<6);  //最多 5 次
//	//----- 非 正常 退出 -----------
//	ESTOP0;
//	*Oacc = acc; *Ovel = vx;
//	return INCVELOCITY;  //
//
//}




//----初始化 距离 加速度表 ------------
F32 _001gAcc = 1667.0;
//void IniDistanceAccTable()
//{
//	int i;
//	F32 acc,Sacc_T;
//	F32 Dvt1,Dvt2,Dvt;
//
//	_001gAcc = FtoINT(10.0/Precision);
//	for(i=0;i<=_01GACCCNT;i++)
//	{
//		acc = FtoINT(_001gAcc*(i+1));
//		Dvt1 = FtoINT(2.0/PI*acc*10*DriverMinT);
//		Dvt2 = FtoINT(acc*acc/(AccAcc_k*AccAcc_k));
//		Dvt = max(Dvt1,Dvt2);
//		Sacc_T = (Dvt)/(2.0/PI*acc*10);
//		MachineDvttoAccTable[i].Dvt = Dvt;
//		MachineDvttoAccTable[i].Sacc_T = Sacc_T;
//	}
//}

//#define DRIVERMINT	0.005; //0.015	// MINT 10ms
//#define BK4MINT		0.015
//#define BK3MINT		0.017
//#define BK2MINT		0.018
//#define BKLMINT		0.017
//#define TKMINT		0.018
//#define SKMINT		0.020
//#define GLKMINT		0.021

//#define DRIVERMINT1	0.003; //0.010	// MINT1 10ms
//#define BK4MINT1	0.012  //3
//#define BK3MINT1	0.013
//#define BK2MINT1	0.013
//#define BKLMINT1	0.012
//#define TKMINT1		0.013
//#define SKMINT1		0.015
//#define GLKMINT1	0.015

F32 DriverMinT 	= 0.005;	//5ms DRIVERMINT;  // MINT ACC= ACCACC_K*SQRT(DVT)
//F32 DriverMinT1	= DRIVERMINT1;  // MINT1  ACC= ACCACC_K*SQRT(DVT)

#define TKACCACCK	450.0;	//550.0 //TK  546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK2ACCACCK	500.0;	//600.0 //BK2 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BKLACCACCK	500.0;	//650.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK3ACCACCK	500.0;	//650.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK4ACCACCK	550.0;	//700.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define SKACCACCK	450.0;	//600.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define SCACCACCK	450.0;	//450.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define GLKACCACCK	450.0;	//450.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出

#define TKACCACCK1	600.0;	//550.0 //TK  546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK2ACCACCK1	650.0;	//600.0 //BK2 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BKLACCACCK1	650.0;	//650.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK3ACCACCK1	650.0;	//650.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define BK4ACCACCK1	680.0;	//700.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define SKACCACCK1	600.0;	//600.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define SCACCACCK1	550.0;	//450.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出
#define GLKACCACCK1	550.0;	//450.0 //BKL 546==>8M. 546.0*sqrt(dvt);	//  F<16M ==> 772. 由 F<8M  推 出


//F32 AccAcc_k	= 700.0;  // 加加 速度系统  (250K==1.5M/S ACC=400*SQRT(250K)=200K=1.2G
//F32 AccAcc_k1 = 770.0;	// 16M Sacc_F 限止
//F32 GetMachineMinT()
//{
//	DriverMinT = BK3MINT;
//	DriverMinT1 = BK3MINT1;
//
//	return DriverMinT;
//}

//{
//	int bkmode;
//
//	//---- 由机型初始化 Acck0,1,2,3,4 -----
//	switch(MachineModel)
//	{
//		case TK_MACHINE:
//			DriverMinT = TKMINT;
//			DriverMinT1 = TKMINT1;
//			AccAcc_k = TKACCACCK;
//			AccAcc_k1 = TKACCACCK1;
//			break;
//		case BK_MACHINE:
//		case PK2_MACHINE:
//		case BKM_MACHINE:
////		case MANUALMODEL_MACHINE:
//			DriverMinT = BK2MINT;
//			DriverMinT1 = BK2MINT1;
//			bkmode = GetBKMachineModel();// 取 BK 分 型 号
//			if(bkmode == 3)			{DriverMinT = BK3MINT; DriverMinT1 = BK3MINT1; AccAcc_k = BK3ACCACCK; AccAcc_k1 = BK3ACCACCK1; }  // BK3 机器 重
//			else if(bkmode == 4)	{DriverMinT = BK4MINT; DriverMinT1 = BK4MINT1; AccAcc_k = BK4ACCACCK; AccAcc_k1 = BK4ACCACCK1; } // BK4
//			else if(bkmode == 5)	{DriverMinT = BKLMINT; DriverMinT1 = BKLMINT1; AccAcc_k = BKLACCACCK; AccAcc_k1 = BKLACCACCK1; } // BKL
//			else if(bkmode == 2)	{DriverMinT = BK2MINT; DriverMinT1 = BK2MINT1; AccAcc_k = BK2ACCACCK; AccAcc_k1 = BK2ACCACCK1; }
//
//			break;
//		case SK_MACHINE:
//		case SC_TMACHINE:
//			AccAcc_k = SKACCACCK;
//			DriverMinT = SKMINT;
//			DriverMinT1 = SKMINT1;
//			AccAcc_k1 = SKACCACCK1;
//			break;
//		//case EK_MACHINE:
//		case SC_MACHINE:
//		case GLK_MACHINE:
//			DriverMinT = GLKMINT;
//			DriverMinT1 = GLKMINT1;
//			AccAcc_k = GLKACCACCK;
//			AccAcc_k1 = GLKACCACCK1;
//			break;
//		default:
//			DriverMinT = BK2MINT;
//			DriverMinT1 = BK2MINT1;
//			AccAcc_k = SCACCACCK;
//			AccAcc_k1 = SCACCACCK1;
//			break;
//	}
//	return DriverMinT;
//}

//void  VibrationTimeDriverMint()	//   减振动时间，机头数影响值  加入到 驱动 时间 中
//{
//	F32 VibrationMode,t1,t2,tt;
//
//
//	//ESTOP0;  // debug
//	//--------减 振 及 机头 个数  时间。 计算 量 化 时间 --------
//	VibrationMode 	= (m_Para.ExpandPara[46] & 0x03);	// 只取 2 位
//	t1 				= 0.001 * VibrationMode ;	// 档位  增加 2ms
//	t2 				= 0.0;	//0.002*3; // 机头 增加赶时间 1ms
//	tt				= t1+t2;
//
//
//	//------- 加入 ---------------
//	DriverMinT 		+= tt;
//
//
//}


F32 GetMaxaccByVtV0_Limit(F32 Vt,F32 V0) //laser  3Mhz
{
	F32 acc = fabs(Vt - V0);
	acc = acc * 500;	// *500 表示 只少 2ms
	if(acc < 10000.0) acc = 10000.0; // 最小 10k
	return acc;	// 15M. 3000000.0;  // 3M 最大 限止 固定为  3M
}



//F32 GetS20msVel(F32 Smax) //laser  只计算DriverMinT*2 限止的速度 。首尾 速度 为 0 才正确
//{
//	// 因为   maxvel = s/moveTime; moveTime >=25ms, 所以 maxvel <= 2/25ms ==> maxvel<= 40*s;
//	F32 maxvel = FtoINT(Smax /(DriverMinT*2));
//	return FtoINT(maxvel);
//}


//F32 preCalVmax_Mint(F32 Smax)  // 从 0 速 计算。 预估 DriverMinT*2 限止的速度 。
//{
//	F32 vmax= GetS20msVel(Smax)*2.0; //laser 只计算DriverMinT*2 限止的速度 。 if(b20ms)	*oMaxvel 	= GetS20msVel(Smax)*2.0;	// 75%
//	return vmax;
//}


//------ 计算 vmax, 去除 山形 速度 形状--------------------
//int CalVmaxandSetflag_bySmax(CurveSeg *pSeg,F32 workacc,int bVend) // 计算 pSeg->vmax,bUsed, 2个 值, bUsed 可 能设 1加 or 减,2 Add and Dec, 等 3种
//{
//	F32 vt,vt1,vt2,kx,kthis;
//	F32 max_v0vend,dvel,vmax_max,min_v0vend; //vmax_bak;
//	F32 kmx,Tadd;
//	int bSaccTacc;
//	//Saccprofile sacc1;
//	//--------本点 vmax 定  单 加减。 与 pSeg->vmax 比 ------------
//	if(pSeg->v0 < STARTVEL)  ESTOP0;
//	Tadd = 0;//if(pSeg->startIndex == 59 && pSeg->endIndex == 62 && fabs(pSeg->Smax - 95.0) < 2.0)  ESTOP0; // DEBUG
//	if(pSeg->vend < STARTVEL) ESTOP0;
//	pSeg->v0 = FtoINT(pSeg->v0);
//	pSeg->vend = FtoINT(pSeg->vend);
//	max_v0vend	= max(pSeg->vend,pSeg->v0);
//	min_v0vend  = min(pSeg->vend,pSeg->v0);
//	kthis = pSeg->vmax / max_v0vend; //vmax_bak = pSeg->vmax;
//	dvel = pSeg->vmax - max_v0vend;
//	if(pSeg->vmax < max_v0vend) {  pSeg->vmax = max_v0vend;}
//	//---------------------------------
//	if(kthis < 1.05 || dvel < 2000.0 ){ // 单 加减 , 抬高 端 点 速度  设 为 vmax
//SingleAccedLoop:
//		pSeg->bUsed = 1;
//		if(pSeg->vend < STARTVEL) ESTOP0;
//		if(bVend)	vmax_max = FtoINT(max(max_v0vend,pSeg->vmax));  // 正 向计算 取 大值
//		else		vmax_max = max_v0vend;							// 反向 计算 取 端 点 速度为最大值
//		if(vmax_max < STARTVEL)   ESTOP0;
//		pSeg->vmax = vmax_max;
//		if(bVend)	{ // 能修改  vend, 速 度 不计算 时 ， 不再修改 acc, 否则 acc,v0,vend,sx 对不上
//			if(pSeg->vend >= pSeg->v0 && pSeg->vend != STARTVEL+50) { // v0 < vend 是小值. 能修改 vend
//				pSeg->acc1 = min(GetMaxaccByVtV0_Limit(min_v0vend, pSeg->vmax),workacc); 		 //laser
//				pSeg->vend = vmax_max;
//				vt1    = GetSaccVt_Mix(pSeg->acc1,pSeg->Smax,pSeg->v0,INCVELOCITY,&bSaccTacc); //GetSaccVt- 计逄 -
//				if(vt1 < STARTVEL) { ESTOP0; vt1 = STARTVEL; }
//				if(vt1 < vmax_max) { 	pSeg->vend = vt1;	pSeg->vmax = vt1;	}
//				//----------debug ---------------
//
//			}
//		}else{	// 修改 v0
//			if(pSeg->vend <= pSeg->v0 && pSeg->v0 != STARTVEL) { // vend > v0, 可以侯 v0
//				pSeg->acc1 = min(GetMaxaccByVtV0_Limit(min_v0vend, pSeg->vmax),workacc); 		//laser   由 F<8M,T>10ms 推出
//				pSeg->v0   = vmax_max;
//				vt1    = GetSaccVt_Mix(pSeg->acc1,pSeg->Smax,pSeg->vend,INCVELOCITY,&bSaccTacc); //GetSaccVt- 计逄 -
//				if(vt1 < STARTVEL) { ESTOP0; vt1 = STARTVEL; }
//				if(vt1 < vmax_max) { pSeg->v0 = vt1;	   pSeg->vmax = vt1;	}
//				//----------debug ---------------
//
//			}
//		}
//		if(pSeg->vend < STARTVEL) ESTOP0;
//		return pSeg->bUsed;	// 返回  后 会继续  计算 vmax
//	}
//	//------- 算 时间 ----------------
//	// 公式： S = (v0+vt)*T/2 ==> T = 2s/(v0+vt)
//	dvel = max_v0vend + min_v0vend;
//	Tadd = (pSeg->Smax * 2)/dvel;
//	if(Tadd < DriverMinT)  { pSeg->vmax = max_v0vend; goto SingleAccedLoop; } // 转 单 加速
//	//--------------------------
//
//	//-----线长限止 . 本点 pSeg->vmax 够高 ，则与 能 加 得 上的 vt 比。 以 1/2smax 计算-----
//	vmax_max = pSeg->vmax;
//	if(vmax_max < STARTVEL)   ESTOP0;
//AccCalloop:
//	pSeg->acc1 = min(GetMaxaccByVtV0_Limit(pSeg->v0,   vmax_max),workacc); 		 //laser   由 F<8M,T>10ms 推出
//	pSeg->acc2 = min(GetMaxaccByVtV0_Limit(pSeg->vend, vmax_max),workacc); 		 //laser   由 F<8M,T>10ms 推出
//	vt1 	   = GetSaccVt_Mix(pSeg->acc1,pSeg->Smax/2.0,pSeg->v0,INCVELOCITY,&bSaccTacc); //GetSaccVt- 计逄 -
//	vt2 	   = GetSaccVt_Mix(pSeg->acc2,pSeg->Smax/2.0,pSeg->vend,INCVELOCITY,&bSaccTacc); //GetSaccVt- 计逄 -
//	vt 		   = min(vt1,vt2);
//	if(vt < max_v0vend)  { vt = max_v0vend; }// 出错
//	kx 		   = vt / max_v0vend;
//	dvel 	   = vt - max_v0vend;
//	if(kx < 1.2  || dvel < 4000.0 ) { pSeg->vmax = vt;  goto SingleAccedLoop;} // 单，   最 大速度 为 端 点 速度
//	kmx		   = vmax_max/vt;
//	if(kmx > 1.5) 					{  vmax_max = vt;  goto AccCalloop; }// 计算 Acc
//	//---- 双 加 速 ----------
//	pSeg->vmax = FtoINT(min(pSeg->vmax,vt)); // 定最大值
//	pSeg->bUsed = 2.0;
//	if(pSeg->vend < STARTVEL) ESTOP0;
//
//	return pSeg->bUsed;	// 返回 标志
//}


//F32  CalVmax_bySmax_v0EQUvend(CurveSeg *pSeg) // 两端  v0==vend 相等。 计算 SaccTacc 在 acc,v0==vend 加到的最高速度  ，v0,vend 相差  > 200 则出错
//{
//	F32 oacc,ovel;
//
//	if(fabs(pSeg->v0 - pSeg->vend) > 100 ) ESTOP0;	// 首尾 速度相差  100 则出错
//	pSeg->bUsed = CalVmax_bySmax_v0vend(pSeg->v0,pSeg->Smax,pSeg->vmax,workacc,&oacc,&ovel); //
//	pSeg->acc1 = pSeg->acc2 = oacc;
//	pSeg->vmax = ovel;
//	return pSeg->vmax;
//}


// ---- 现在  只有 暂停 重算 速度时 使用  CalVmax_bySmax_Mix-----------
int  CalVmax_bySmax_Mix(F32 v0,F32 Vmax,F32 vend,F32 workacc,F32 Smax,F32 *oacc1,F32 *oacc2,F32 *ovmax,F32 *ovend) // laser 非 0 起速 计算 vmax. v0,vend 不变。 0--INC，1--DEC,2--YUN,3--INC_DEC  速度 ，v0,vend 相差  > 200 则出错
{
	F32 vt1,vt2,vt,max_v0vend,vmax_max;;
	F32 kmx,dvel,kthis;
	F32 acc1,acc2;
	F32 min_v0vend;

	//-------- 距离 太短则返回 匀速 ---------------
	if(Smax < 10.0) { *oacc1 = *oacc2 = workacc; *ovmax = *ovend = v0; return YUNVELOCITY; } // 返回 匀速 2

	max_v0vend = max(v0, vend);
	min_v0vend  = min(v0,vend);
	vmax_max = Vmax;
	kthis = Vmax / max_v0vend; //vmax_bak = pSeg->vmax;
	dvel = Vmax - max_v0vend;
	if(kthis < 1.03 || dvel < 200.0 )  goto  SingleIncLoop; // 单 加减 , 抬高 端 点 速度  设 为 vmax

	//----- 双  加 速  计算 ， 山形 计算 ----------------
AccCalloop:
	//ESTOP0;
	acc1 = min(GetMaxaccByVtV0_Limit(v0,   vmax_max),workacc); 		 // 固定为 3M.  laser   由 F<8M,T>10ms 推出
	acc2 = min(GetMaxaccByVtV0_Limit(vend, vmax_max),workacc); 		//固定为 3M. laser   由 F<8M,T>10ms 推出
	vt1  = GetSaccVt_Mix(acc1,Smax/2.0,v0,INCVELOCITY,TACCMODE); // laser GetSaccVt- 计逄 -
	vt2  = GetSaccVt_Mix(acc2,Smax/2.0,vend,INCVELOCITY,TACCMODE); //laser GetSaccVt- 计逄 -
	vt 	 = min(vt1,vt2);
	if(vt < max_v0vend)  	goto SingleIncLoop;	// 转 单 加 速 计算
	dvel 	   = vt - max_v0vend;
	if(dvel < 200.0)		goto SingleIncLoop;	// 转 单 加 速 计算
	kmx		   = vmax_max/vt;
	if(kmx > 1.3) 		{  vmax_max = vt;  goto AccCalloop; }// 计算 Acc
	//---- 双 加 速 ----------
	*ovmax = FtoINT(min(Vmax,vt)); //
	*ovend = vend;
	*oacc1 = acc1;
	*oacc2 = acc2;
	return 3;			// 0--INC，1--DEC,2--YUN,3--INC_DEC

	//--------- 单 段 计算 -------------
SingleIncLoop:
	dvel = fabs(v0 - vend);
	if(dvel < 100.0)	{ *oacc1 = *oacc2 = workacc; *ovmax = *ovend = v0; return YUNVELOCITY; } // 2 返回 匀速 2
	min_v0vend = min(v0, vend);
	vt = GetSaccTaccVt_byS_Acc_v0vt(min_v0vend ,max_v0vend,workacc,Smax,&acc1);  //laser 根据 Smax 限止 计算 vt,acc
	// *ovmax = FtoINT(min(Vmax,vt)); //
	*ovend = FtoINT(min(vend,vt));
	*ovmax = max(v0,*ovend);		// 单 加速
	*oacc1 = acc1;
	*oacc2 = acc1;
	if(v0 < vend)  	return INCVELOCITY;	// 0 返回 加速
	else		{ ESTOP0;	return DECVELOCITY; } // 1。 出现  减 速 ， 可能出错
}



void InsertYunPath(int cnt,kMotionCode *pM,F32 acc,F32 vel,int bMuti) // 整 段曲线匀速
{

	PathFlagSet_Yund(pM,vel,cnt,acc);

}

#define OVERMINVEL 	2000.0	// 允许 超 过的 最大速度
#define RECALVEL 	2000.0  // 是否 重算 允许 最大 速度 差
#define MINDEFVEL	500.0F  // 匀速判断

F32 GetOverMinvel(F32 vt) // 取 10% 溢出  值 , 最小 OVERMINVEL
{
	F32 vx = vt *0.4; // 允许 超 40%, 10k 可超 4k, 50k-->20k, 100k-->40k
	vx = max(OVERMINVEL,vx);
	return vx;
}

//--- 根据 s 长度 找 pM 点 序号 ----
//int GetForwordPoint(kMotionCode *pM,F32 sx,int maxCnt,F32 *remS)  // 返回 负数 表示未找到
//{
//	int len;
//	F32 ds,dds;
//	for(len=0;len<maxCnt;len++)	// 找 加速尾 pM
//	{
//		ds += pM[len].Sxy;
//		if(ds >= sx)
//		{
//			dds = ds - sx;
//			if(dds < 1.0)	dds = 0.0;
//			*remS = dds;	// 嘤喑ざ?
//			return len;
//		}
//	}
//	return -1;
//}
//


void Getrem_S(kMotionCodeQueue *pMQ )  //兼容用 , 计算 值 next_S 中
{
	int cnt;
	kMotionCode *pM;
	F32 Sall,TiDu_end_Ds,tmpDs;
	 int i,j;
	//-------------计算 正 方向  总长度 ---------
	cnt = pMQ->MotionCodeNo-2;	// 除 旋转, 落刀 后的 运动 点
	pM = &pMQ->pMotionCode[2];	// pp[2];
	Motionangle_Chk(pM,cnt);	// 直线  圆心角 非 0 检测
	Sall = DistributePath_remS(pM,cnt);	// 确定 每 点 剩余 距离

	//-------- 功率终止 梯度 长度 值 --------
	TiDu_end_Ds = laserPara.end_Ds;
	if(TiDu_end_Ds > Sall/2.0) { TiDu_end_Ds = Sall/2.0; } // 最多一半

	if(TiDu_end_Ds < 10.0)	return; // < 0.06mm  给i我v
	tmpDs = 0.0;
	for(i=cnt-1;i>0;i--)
	{
		tmpDs = pM[i].Expand - TiDu_end_Ds ;  // 取差值
		if(fabs(tmpDs) <= 40) { // 找到 则插入 功率终止梯度
			pM[i].FunFlag |= (1L<<11); // 插入 功率终止梯度 标志
			break;
		}
		// pM[i].Expand 为 剩余长度 值
		if(tmpDs > 0) { // 超过 功率终止梯度所需的长度值， 需拆分
			ArcPos Arcx; int bOk;
			//ESTOP0;
			for(j=cnt;j>i;j--)  {	pM[j] = pM[j-1];	}// 向后平移动一位
			pMQ->MotionCodeNo++; // 增加一线段
			//------ 弧判断  -------------
			if(pM[i].LineType == MUTIARC ){
				bOk = GetArc(&Arcx,pM[i].x0,pM[i].y0,pM[i].xe,pM[i].ye,pM[i].angle); // 弧计算
				if(bOk != TRUE)
				{
					if(pM->LineType == MUTIARC)	{ pM->LineType = MUTILINE; 	 pM->angle = 0.0; } // 多圆弧 转直
					else						{ pM->LineType = SINGLELINE; pM->angle = 0.0; } 	// 单圆弧 转直线运动
				}
			}
			//-----------initial pM[i+1]-不需要，因 上面的 for 已初始化 ---------
			//pM[i+1] = pM[i];

			//------ 拆分 -------------
			if(pM[i].LineType == MUTIARC ) // 弧切分
			{
				ESTOP0;
				ArcPos *parc = &Arcx;
				F32 Direcangle;
				F32 ddangle = tmpDs/parc->r; // 弧度
				F32 ddanglePPs,Bangle0 ;


				if(pM[i].angle < 0.0) ddangle = -ddangle;
				Direcangle		= parc->angle0+ ddangle; 	// 圆弧中
				pM[i].xe  		= FtoINT(parc->bi + parc->r * cos(Direcangle)); //圆centerx = arc.bi;  弧 中 点
				pM[i].ye  		= FtoINT(parc->Expand + parc->r * sin(Direcangle)); //  圆c entery = arc.Expand 弧 中 点

				Bangle0 		= pM[i].anglet - (pM[i].angle * zFactor); // 起始角
				ddanglePPs 		= ddangle * zFactor;
				pM[i].anglet 		= Bangle0 + ddanglePPs; /* units:弧度 目标角 */
				pM[i].angle 		= ddangle; 	/*units:弧度, 圆心角*/
				//pM->Du			= ddu;
				//sumdu 			+= ddu;
				pM[i].Sxy			= tmpDs;
				//pM[i].bbi			= ddangle ;	// 为 调整 kz 用。


				//------ 最后一段 , --------------
				pM[i+1].x0	= pM[i].xe;
				pM[i+1].y0	= pM[i].ye;
				//pM[i+1].xe  		 ;	// 圆 终 点 , 不修改
				//pM[i+1].ye  		 ;	//  圆 终 点, 不修改
				//pM[i+1].anglet	 ;  // 不修改
				pM[i+1].angle 		-= ddangle; 	//units:弧度, 圆心角
				pM[i+1].Sxy			-= tmpDs;	//ddarcs; // 长度
				//pM->bbi			= 0.0; //pM->anglet - Banglet;	// 为 调整 kz 用。

			}
			else
			{
				I32 dx,dy;
				F32 anglet = (pM[i].anglet /zFactor); // pps->弧度

				//ESTOP0;
				GetOverdtPos(tmpDs,anglet,&dx,&dy); // 采用 本身的 anglet 分点
				//x0
				//y0 保持 不变
				pM[i].xe 		= pM[i].x0 + dx;
				pM[i].ye 		= pM[i].y0 + dy;
				//pM[i]。anglet 	保持 不变
				pM[i].angle 	= 0.0; 	/*units:弧度, 圆心角*/
				//pM[i].Dz			 保持 不变
				pM[i].Sxy		= tmpDs;
				//pM[i].bbi			保持 不变 //= dtangle;	// 为 调整 kz 用。

				//------ 最后一段 , --------------
				pM[i+1].x0 		= pM[i].xe;
				pM[i+1].y0 		= pM[i].ye;
				//pM[i+1].xe  		 ;	//  终 点 , 不修改
				//pM[i+1].ye  		 ;	//  终 点, 不修改
				//pM[i+1].anglet	 ;  // 不修改
				pM[i+1].angle 		= 0.0; 	//units:弧度, 圆心角
				pM[i+1].Sxy			-= tmpDs;	//ddarcs; // 长度
				//pM[i+1].Dz		//保持 不变
				//pM[i+1].bbi		保持 不变 //	= pM->anglet - Banglet;	// 为 调整 kz 用。
				//----------
			}

			//--------------------
			pM[i+1].FunFlag |= (1L<<11); // 插入 功率终止梯度 标志
			pM[i+1].Expand  = TiDu_end_Ds; // 剩余长度，
			break;
		}
	}

	//------ 兼容 模式 ----------
	if(pMQ->bCompatible) ESTOP0;  // 出错
}



// 取 pM 之 hpglvel , 注: v0 初值需是双倍, 计算出的 hpglvel 是双倍
// 调用 前 pM->v0 不能 *2 , 否则出错
F32 GetpMHpglvel_Muti(kMotionCode *pM) //含 hpglvel 与 向心 速度. 只 计算 Vxy 速度. 非 合速度. 限 向 心 速度, 未 *2；
{ // 注: v0 初值需是双倍, 计算出的 hpglvel

	F32 rollvel;
	F32 hpglvel = pM->v0;	// 文件 速度 不 *2.0;
	rollvel = pM->thisVt;	//GetThisRollMaxSpeed(pM,rollacc); // 只为 Vxy 速度. 此时 Sxy 已 *2; 向心 加 速度, 使用 Expand 为夹角 ,bEnd 无用 。
	// -hpglvel 文件 限速  -- 取 最小 值  --------
	if(hpglvel != 0.0)	hpglvel = min(hpglvel,rollvel);
	else				hpglvel = rollvel;
	//-- 最小 限 速 --------
	if(hpglvel < STARTVEL) hpglvel = STARTVEL;

	return FtoINT(hpglvel);
}



int ChkpMv0maxvt(kMotionCode *pM)
{
	F32 vmax = max(pM->v0,pM->vt);
	if(vmax - pM->vmax > 1.0) return 1;	// pM->vmax 不是最大的 则出错
	return 0;
}

//void ChkPathv0maxvt(kMotionCode *pM,int cnt)
//{
//	int i;
//	for(i=0;i<cnt;i++)
//	{
//		if(ChkpMv0maxvt(&pM[i])) ESTOP0;	
//	}
//}


//--- 取 向 心 突 变 力 -----------
// vel = sqrt(r1*r2/fabs(r1-r2) * acc)



#define CONSTMAXDV 5000.0F	// 最大 突变 速度 5k
F32 ConstDv = CONSTMAXDV;



F32 GetMaxValBy_xyz(F32 bbi,F32 MaxZval,F32 MaxXYval,F32 *pK) // 可计算 vel 也 可计算 acc
{
	F32 bk;
	F32 maxByz,maxByxy;
	F32 maxval;

	if(bbi == 0.0)	{ maxval = MaxXYval; if(pK)	*pK =  1.0; }
	else if(bbi > KDZ) { // vz = v*KDZ ; vxy = v*KDZ/bbi; ==> v=vz/KDZ, v= vxy*bbi/KDZ = vx *pk
		bk 			=  bbi/KDZ;
		if(pK)	*pK =  bk;
		maxByz 		= MaxZval/KDZ;		//v=vz/KDZ
		maxByxy 	= MaxXYval* bk;  	// v= vxy*bbi/KDZ = vx *pk
		maxval 		= min(maxByz,maxByxy);
	}else{				// vz = v*bbi; vxy = v; ==> v = vz/bbi; v = vxy;
		maxByz 		= MaxZval/bbi; 	// v = vz/bbi
		maxByxy 	= MaxXYval;   		// v = vxy;
		maxval 		= min(maxByz,maxByxy);
	}
	return maxval;
}

//--------- 取 由 pM bbi 提升的 maxvel, 及 提升 系 数 ----------
F32 FetchpMRiseVmaxandAcc(kMotionCode *pM,F32 MaxVz,F32 MaxVxy,F32 *pK,F32 MaxAccxy,F32 MaxAccz,F32 *pacc) // MaxVel 已 *2， 取 由 pM bbi 提升的 maxvel, 及 提升 系 数 --------
{
	F32 maxvel;

	// 合 速度 v 与 vz,vxy 的关系 :
	// Z 轴 速度 : bbi>KDZ 时 vz = v*KDZ ; bbi < KDZ 时 , vz = v * bbi;
	// xy 轴 速度: bbi>KDZ 时 vxy = v*KDZ/bbi; bbi<KDZ 时, vxy = v;
	//ESTOP0;	// DEBUG 
	*pK = 1.0;
	if( pM->bbi == 0.0) { maxvel = MaxVxy; *pacc = MaxAccxy; }
	else{  // vxy,vz 相互 限止 MaxVxy = MaxVel, MaxVz = MachineRollVel;
		maxvel 	= GetMaxValBy_xyz(pM->bbi,MaxVz,MaxVxy,pK);
		//if(maxvel > MaxVxy) ESTOP0;	// DEBUG 
		*pacc 	= GetMaxValBy_xyz(pM->bbi,MaxAccz,MaxAccxy,0);
	}
	if(maxvel < STARTVEL) { ESTOP0;	maxvel = STARTVEL;}
	if(*pacc < 100.0)	{ ESTOP0;	*pacc = 100.0; }
	return maxvel;
}


void CalPathVt_thisVt(kMotionCode *pM,int cnt,F32 MaxVel) // 只 改变 Vt ,thisVt 值 . 计算 path 中的 v0,vmax,vt. 初值: v0--hpglvel,vmax--? vt--转角速度
{	
	//F32 MaxVel = (*pTiDu).maxVel;
	int i;
	F32 V0andthisVt,nextV0andthisVt;
	//kMotionCode *pMx = pM;

	//ESTOP0;
	// 本段 向心 到 hpglvel 中, v0 为 hpglvel，vt 为顶点速度
	V0andthisVt = GetpMHpglvel_Muti(&pM[0]); // v0,thisVt 合并。 含 hpglvel 与 向心 速度  thisvt. 非 合.

	//-----hpglvel, 向心 加速度, MaxVel  合成后 存入 pM->thisVt 中 -------------------
	for(i=0;i<cnt;i++)	//  hpglvel, 向心 加速度, MaxVel  合成后 存入 pM->thisVt 中
	{
		//----- 本 点 向心 加 速 度 限止 -v0 为 HPGL 速度， thisVt 为 向 心 速度 -------
		pM[i].thisVt 	= V0andthisVt; //min(V0andthisVt,MaxVel);		//（v0,thisvt),MaxVel 合并 到 pM->thisVt.  非 合.
		pM[i].vt 		= min(pM[i].thisVt,pM[i].vt);	// 本顶点速度 vt 必须小于 thisVt
		//----- 下 段 向心 加速度 限止 本 点 端 点 速度 ，-------------
  		if(i!= cnt-1)	{// 中间点 ， 计算向心加速度 , 使用 pM+1
  			nextV0andthisVt = GetpMHpglvel_Muti(&pM[i+1]);  //下一点 向心 速度.
  			pM[i].vt = min(pM[i].vt,nextV0andthisVt);	// 本顶点速度 vt 必须小于  nextthisVt
		}else{ // 最后一点 限止
			pM[i].vt = pM[i].thisVt; // (*pTiDu).EndVel; // STARTVEL+50; // 略高, 防止误差
		}
		//------- 为 下一段准备 ---------
		V0andthisVt = nextV0andthisVt;
	}
	//------- MaxVel 限止 -----------------------
	for(i=0;i<cnt;i++)	//  hpglvel, 向心 加速度, MaxVel  合成后 存入 pM->thisVt 中
	{
		pM[i].thisVt 	= min(pM[i].thisVt,MaxVel ) ; 	//min(V0andthisVt,MaxVel);		//（v0,thisvt),MaxVel 合并 到 pM->thisVt.  非 合.
		pM[i].vt 		= min(pM[i].vt,MaxVel);			//
	}

}



// < 2000.0=6mm 线长 为 短 线 段
int GetPathShortlineSet(kMotionCode *pM,int cnt,int *ostartIndex,int *oendIndex) // 找 小 线段 集合 （至少 3 点
{
	int i,j;
	int k,fcnt;


	if(cnt < 3) return FALSE;	// 无 小 线 段 集
	//ESTOP0;	// DEBUG
	#define SHORTLINEVALUE 150.0
	for(k = 0; k<cnt ; k++)
	{
		//---找 集 合 头 ---

		for(i = k;i<cnt;i++){
			if( pM[i].Sxy < 5000.0 && (pM[i].Sxy* pM[i].Expand) <= SHORTLINEVALUE ) break;
		}
		if(i == cnt) return FALSE;	// 未找到
		*ostartIndex = i;	// 头
		//--- 找 集 合 尾 ----
		for(j=i+1;j<cnt;j++){
			if( pM[j].Sxy < 5000.0 && (pM[j].Sxy* pM[j].Expand) > SHORTLINEVALUE ) break;
			//if((pM[j].Sxy* pM[j].Expand) > SHORTLINEVALUE)  break; // 实际 为 j-1 点
		}
		fcnt = j-i; // 实际 点 为 j-1 位置 减 i 后 加 1, 不含 j 点 . 所以 为 j-i
		if( fcnt >= 3) { *oendIndex = j-1; return TRUE; } // 找到 , 位置为 j-1 的位置
		//-----  未找到 则跳 过 j 的位置, 直接 找 j+1 的位置 数据
		k = j+1; 
	}
	return FALSE;	// 没找到
}

void FilterPathVel(kMotionCode *pM,int cnt)  // 只修改 pM->vt
{
	int i;
	F32 dvx,BaseVel,Maxdv,lastV;

	if(cnt < 3) { ESTOP0; return ; }
	//ESTOP0; // DEBUG 
	lastV = pM[0].vt;
	for(i=1;i<cnt-1;i++){
		BaseVel = (lastV + pM[i+1].vt)/2.0;
		dvx = (BaseVel - pM[i].vt )/2.0 ;
		if(dvx > 4000.0)	{ // 大幅 提 升 速度
			Maxdv = pM[i].vt * 0.3;	// 最大 提 升 30%
			if(dvx > Maxdv) dvx = Maxdv;
		}
		lastV = pM[i].vt;
		pM[i].vt += dvx;
		//pM[i].vmax = max(pM[i].vt,pM[i].vmax);
	}
}

// v0,vt 通过 acc,s 能  到的最高速
//int GetMaxVelByS_Muti(F32 s,F32 acc,F32 vmax,F32 v0,F32 vt,F32 kv0,F32 *pvel,int bXYmove,F32 *oacc1,F32 *oacc2,int bLarge) //  只用于 MUTI, 因 受 Expand 影响, 计算 v0,vt 通过 acc,s 加速 后的最高速度 vel, vel<=vmax
//{
//	int bDec;
//	F32 vel,vtop,vx;
//	F32 maxStartVel;
//	F32 s1,s2,acc1,acc2;
//
//	//---------------------------------------------
//	if(kv0 >= 1.0 || kv0 < 0.001) { ESTOP0;return YUNVELOCITY;}
//
//	//-----------------------------------
//	*oacc1 = *oacc2 = acc;
//	s1 = s*kv0;
//	s2 = s-s1;
//	if(s1 < 10.0 || s2 < 10.0) return YUNVELOCITY;
//	maxStartVel = max(v0,vt);
//	if(vmax <= maxStartVel) { ESTOP0; return YUNVELOCITY;}
//	 bDec = GetSaccVelandAcc(s1,acc,vmax,v0,&acc1,&vel,bXYmove,bLarge,2.0); // Muti 的 Expand 恒 � 2.0
//	//if(bLarge) bDec = GetAccVelByMint_LARGE_Muti(s1,acc,vmax,v0,&acc1,&vel,bXYmove);  //只用于 MUTI, 因 受 Expand 影响,
//	//else		 bDec = GetAccVelByMint_SMALL_Muti(s1,acc,vmax,v0,&acc1,&vel,bXYmove);  //只用于 MUTI, 因 受 Expand 影响,
//	if(bDec == YUNVELOCITY) return YUNVELOCITY;
//	//----- 第 2 段 -----
// 	bDec = GetSaccVelandAcc(s2,acc,vmax,vt,&acc2,&vtop,bXYmove,bLarge,2.0); // Muti 的 Expand 恒 为 2.0
//	//if(bLarge) bDec = GetAccVelByMint_LARGE_Muti(s2,acc,vmax,vt,&acc2,&vtop,bXYmove);// 只用于 MUTI, 因 受 Expand 影响,
//	//else		 bDec = GetAccVelByMint_SMALL_Muti(s2,acc,vmax,vt,&acc2,&vtop,bXYmove);// 只用于 MUTI, 因 受 Expand 影响,
//	if(bDec == YUNVELOCITY) return YUNVELOCITY;
//	else {
//		vx = min(vel,vtop);
//		if(vx <= maxStartVel) return YUNVELOCITY;
//		*pvel = min(vmax,vx);
//		//*oacc = max(acc1,acc2);
//		*oacc1 = acc1;
//		*oacc2 = acc2;
//		return INCVELOCITY;
//	}
//
//}

F32 GetV0Vtbbi(F32 v0,F32 vt)
{
	F32 kk;
	kk = v0/(v0+vt);
	if(kk < 0.1) kk = 0.1;
	if(kk > 0.9) kk = 0.9;
	return kk;
}


//void ChangepMTailvel(kMotionCode *pM,int len,F32 vx) // 从尾 将 vmax,vt 提升 到 vx
//{
//	int i;
//
//	//---前面其它 点 ---------
//	for(i = len-1;i>=0;i--){ // 不含 首点
//		if(pM[i].vt >= vx) break; // 超 vx 则 终止
//		pM[i].vt = vx;			// 取大值
//		pM[i+1].v0 = pM[i].vt ;	// 下一点的 初速 等于 本点的 尾速度
//		if(i== len-1) 	pM[i+1].vmax = max3(pM[i+1].v0,pM[i+1].vt,pM[i+1].vmax);
//		if(pM[i].vmax >= vx) break; // 超 vx 则 终止
//		pM[i].vmax = vx;	// 取大值
//	}
//	if(i<0) ESTOP0;	// 出错 ,  中间没有 龅� > vx 的值 , 有错�
//	//return nRet;	// 0--不修改,  1--- 修改
//}

//void ChangepMHeadvel(kMotionCode *pM,int len,F32 vx) // 从 首  将 vmax,vt 提升 到 vx
//{
//	int i;
//
//	//---前面其它 点 ---------
//	//if(len == 1) ESTOP0;	// Debug
//	for(i = 0;i<len;i++){ // 不含 首点
//		if(pM[i].v0 >= vx) break;
//		pM[i-1].vt = pM[i].v0 = vx;
//		if(i == 0) pM[i-1].vmax = max3(pM[i-1].v0,pM[i-1].vt,pM[i-1].vmax);
//		if(pM[i].vmax >= vx) break;
//		pM[i].vmax = vx;
//	}
//	//if(i == len) ESTOP0;	// 出错 ,  中间没有 碰到 > vx 的值 , 有错误
//
//}

F32 GetMaxvelByHalfS(F32 Sx,F32 v0,F32 workacc)
{
	F32 vx = GetSaccVt(workacc,Sx,v0,INCVELOCITY); // 由 距离 计算 出最大
	return vx;
}

//int GetCurveTz_DownVel(kMotionCode *pp,F32 cnt,F32 *pSmax,F32 *pVmax,F32 *ov0) //  < 40k, vmax/vmin > 10 倍速.  限止 最高俣�.  滤波
//{
//	F32 vmax,v0;
//	kMotionCode *pM;
//	CurveTz tz;	//曲线特征点
//	int len,nx1,nx;
//
//
//	//------- 初始变量 -----
//	pM = pp;
//	tz.bFind = 0;
//	len = cnt;
//	nx = nx1 = GetCurveTz(pM,len,&tz,pM->v0);//tz.bFind==3 不含尾, 4 含尾. 0--凑医. 找一段 add,dec路径, 结果放 tz �. 找畲笾� vel //   寻找 终点速度 点及 终点速度
//	if(tz.bFind != 3) { ESTOP0;  } // 含半点则出错 , 只有 3 才正确 , 且不含  tz.minPvelindex 点, 4 含 tz.minPvelindex 半点
//	*pSmax = tz.sx;
//	*pVmax = tz.maxPvel;
//	*ov0 = max(tz.minPvel,tz.v0);	// 取最大 端 点速度
//	v0 = pM->v0;
//	if(tz.bEnd || tz.minPvel < 40000.0 )	return nx;	//40k = 0.12m/s 仅一段  因为 速度 已 *2
//	len 	-= nx1;
//	pM 		+= nx1;   //  尾点即是下一点的起  点
//
//	do{	//   限止 vmax
//		//------------------------------------
//		nx1 = GetCurveTz(pM,len,&tz,pM->v0);//tz.bFind==3 不含尾, 4 含尾. 0--未找�. 找一段 add,dec路径, 结果放 tz 中. 找畲笾� vel //   寻找 终点速度 点及 终点速度
//		//nx2 = GetCurveTz(&pM[nx1],len-nx1,&tz,pM[nx1].v0);//tz.bFind==3 不含�, 4 含尾. 0--未找�. 找一段 add,dec路径, 结果放 tz 中. 找畲笾� vel //   寻找 终点速度 点及 终点速�
//		if(tz.bFind != 3) { ESTOP0;  } // 含半点则出错 , 只有 3 才正确 , 且不含  tz.minPvelindex 点, 4 含 tz.minPvelindex 半点
//		//------ 提 低 速 , 偿 试 合并 ----------
//		*pSmax += tz.sx;  // 距离 相加
//		vmax = tz.maxPvel;
//		*pVmax = max(vmax,*pVmax);  // 取 最大速度
//		*ov0 = max(v0,tz.minPvel);	// 取最大 端 点速度
//		nx += nx1;					// 点数 相加
//		if(tz.bEnd || tz.minPvel < 40000.0 )	return nx;	// 40k = 0.12m/s 仅一段 , 因为 速度 已 *2
//		//------下一 步 移动点 判断 -------------
//		len 	-= nx1;
//		pM 		+= nx1;   //  尾点即是下一点的起  点
//
//	}while(!tz.bEnd);
//	ESTOP0;	// ERROR
//	return nx;
//}





//--------- bbi 分段 表 -------------
//const F32	bbiGradeTable_const1[12] = {0.02,0.026,0.034,0.043,0.057,0.074,0.096,0.125,0.163,0.212,0.275,0.358,0.465 };
//const F32	bbiGradeTable_const[] = {0.03,0.06,0.12,0.24,0.48,0.96,1.98,4.0,8.0,16.0,32.0 };
//F32 gradebbiTable[11];   // 周长: 6000/bbi  r = 6000/bbi/2/pi; v= sqrt(r*a); 0.7G=1166.666k;
//F32 gradeSpeedTable[11];  // 236k,166k,118k, }; // 0.7G 向 心   6000/2/pi=954.9,  v=sqrt(954.9/bbi*a)= sqrt(1114kk/bbi)=sqrt(1114/bbi)k


//int CalSegV0VmaxVend_All(CurveSeg *pSeg,F32 workacc,int cnt,int *pbUsed2) //  由 Smax 计算  v0,vmax,vend
//{
//	F32 v0,vt,vmax,dvel;
//	int i,segcnt;
//
//	// 正向 速度 vt 限止
//	i = 0;
//	v0 = pSeg[0].v0;
//	*pbUsed2 = 0;
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	for(i=0;i<cnt;i++) { // 修改 本段 vend 及 下 一段 的 v0
//
//		if(!pSeg[i].bUsed) 	break;	// 终止
//		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
//		//--- --修改 v0------
//		pSeg[i].v0 = v0;
//
//		//------- 修改 vend ---------
//		CalVmax_bySmaxWorkacc(&pSeg[i],workacc,1); //由 workacc,smax 计算  修改 vmax, 若 山形 不成立 还会 修改 bUsed
//
//		//----- 单 加 速 处理 ------------
//		if(pSeg[i].bUsed == 1){	// 单 加 减 速
//			//------ 修改 vend -----
//			if(pSeg[i].v0 < pSeg[i].vend)	// 加 速段
//			{
//				vt = FtoINT(GetTaccVt(workacc,pSeg[i].Smax,pSeg[i].v0,INCVELOCITY));
//				dvel = vt - pSeg[i].vend;
//				if(dvel < 0.0)  { //比 vend 小, 修改 vend
//					pSeg[i].vend 	= vt;		// 修改 vend
//					pSeg[i].vmax 	= vt;
//				}else{ // 不修改 vend
//					vt 			 = pSeg[i].vend + FtoINT(dvel/2.0);
//					vmax 		 = FtoINT(min(vt,pSeg[i].vend*1.3));
//					pSeg[i].vmax = min(vmax,pSeg[i].vmax);
//				}
//
//			}
//		}
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].vend;
//	}
//	//-------- 反 向 计算 ------------
//	//i = cnt-1;	// 指 向 尾
//	segcnt = 0;
//	v0 = pSeg[cnt-1].vend;
//	for(i=cnt-1;i>0; i--)
//	{
//		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
//		//---需 处理 的 段 --修改 本 段 v0 , 上 段 的 vend------
//		pSeg[i].vend = v0; // i+1 段的 v0 修改 本段 的 vend
//		segcnt++;
//		//------- 修改  vmax ----------
//		CalVmax_bySmaxWorkacc(&pSeg[i],workacc,0); //由 workacc,smax 计算  修改 vmax, ，  若 山形 不成立 还会 修改 bUsed
//
//		//----- 单 加 速 处理 -----修改 v0-------
//		if(pSeg[i].bUsed == 1){	// 单 加 减 速
//			//------ 修改 v0 -----
//			if(pSeg[i].v0 > pSeg[i].vend)	// 单 减 速段
//			{
//				vt = FtoINT(GetTaccVt(workacc,pSeg[i].Smax,pSeg[i].vend,INCVELOCITY));
//				dvel = vt - pSeg[i].v0;
//				if(dvel < 0.0){  // vt < v0, 修改 v0
//					pSeg[i].v0 		= vt;
//					pSeg[i].vmax	= vt;
//				}else{ // vt > v0, 不改 v0. 改 vmax
//					vt = pSeg[i].v0 + FtoINT(dvel/2.0);
//					vmax = min(vt,pSeg[i].v0*1.3);
//					pSeg[i].vmax = min(pSeg[i].vmax,vmax);
//				}
//			}
//		}else{  *pbUsed2 = *pbUsed2 +1; }
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].v0;	//本 段 的  v0 为 下一段 的 vend
//	}
//
//	return  segcnt; // 返回 段数
//}
// 根据 Smax 限止 计算 vt,acc
F32 GetSaccTaccVt_byS_Acc_v0vt(F32 v0,F32 vt,F32 workacc,F32 Sx,F32 *oacc) //laser 若 vt < v0 则出错 。 根据 Smax 限止 计算 vt,acc
{
	//Saccprofile sacc1;
	F32 acc1,vx;
	//int bSaccTacc;

	if(vt < STARTVEL)  ESTOP0;
	if(v0 < STARTVEL)  ESTOP0;
	if(vt <= v0) { ESTOP0; *oacc = workacc; vx = v0; return vx; }
calaccloop:
	acc1 = min(GetMaxaccByVtV0_Limit(v0,vt),workacc);	 //laser   由 F<8M,T>10ms 推出
	vx = GetSaccVt_Mix(acc1,Sx,v0,INCVELOCITY,TACCMODE);  //laser GetSaccVt
	if(vx < STARTVEL)  { ESTOP0; vx = STARTVEL; return vx; }
	if(vt/vx > 1.2) { vt = vx; goto calaccloop; }  // 重 算  acc
	*oacc = acc1;

	return vx;
}

//----- 由 Smax 计算 段 的 速度 --------------
//int CalSegV0VmaxVend_bySxy(CurveSeg *pSeg,F32 workacc,int *pbUsed2) //  由 Smax 计算 段 的 速度
//{
//	F32 v0,vt,Tadd;
//	int i;
//
//	// 正向 速度 vt 限止
//	i = 0;
//	v0 = pSeg[0].v0;
//	*pbUsed2 = 0;
//	if(v0 < STARTVEL)  ESTOP0;
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	for(i=0;i<MAXCURVENO;i++) { // 修改 本段 vend 及 下 一段 的 v0
//
//		if(!pSeg[i].bUsed) 	break;	// 终止
//		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
//		if(pSeg[i].vend < STARTVEL)  ESTOP0;
//		if(pSeg[i].v0 < STARTVEL)  ESTOP0;
//		//--- --修改 v0------
//		if(v0 < STARTVEL)  ESTOP0;
//		pSeg[i].v0 = v0;
//		//------- 修改 vend ---------
//		CalVmaxandSetflag_bySmax(&pSeg[i],workacc,1); // 1--匀时 设置 vmax==pvmax 端点速度， 修改 vmax, 若 山形 不成立 还会 修改 bUsed
//
//		//----- 单 加 速 处理 ------------
//		if(pSeg[i].bUsed == 1){	// 单 加 减 速
//			//------ 修改 vend -----
//			if(pSeg[i].v0 <= pSeg[i].vend)	// 加 速段
//			{
//
//				if(fabs(pSeg[i].vend - pSeg[i].v0) < 200.0  )	{ // 小于 6ms 则 匀 速 段
//YunLoop1:					//ESTOP0;
//					pSeg[i].vend = v0;	// 直接 相等
//					pSeg[i].vmax = v0;
//				}else{ // 加速 ， 有速度 台阶
//					Tadd = (pSeg[i].Smax * 2)/(pSeg[i].v0 + pSeg[i].vend);
//					if(Tadd < 0.01)  {  goto YunLoop1;}
//					vt = GetSaccTaccVt_byS_Acc_v0vt(pSeg[i].v0,pSeg[i].vend,workacc,pSeg[i].Smax,&pSeg[i].acc1);  //laser 根据 Smax 限止 计算 vt,acc
//					if(vt < STARTVEL)  { ESTOP0; vt = STARTVEL; }
//					pSeg[i].vend = FtoINT(min(pSeg[i].vend,vt));	// 修改 vend
//					pSeg[i].vmax = pSeg[i].vend;
//				}
//			}
//		}
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].vend;
//		if(v0 < STARTVEL)  ESTOP0;
//	}
//	//-------- 反 向 计算 ------------
//	i--;	// 指 向 尾
//	v0 = pSeg[i].vend;
//	do{
//		if(pSeg[i].bDel)	{	i--;	continue;	}// 已删除 的 段 则 跳过
//		//---需 处理 的 段 --修改 本 段 v0 , 上 段 的 vend------
//		pSeg[i].vend = v0; // i+1 段的 v0 修改 本段 的 vend
//
//		//------- 修改  vmax ----------
//		CalVmaxandSetflag_bySmax(&pSeg[i],workacc,0); // 1--匀时 设置 vmax==pvmax 端点速度， 修改 vmax, 若 山形 不成立 还会 修改 bUsed
//
//		//----- 单 加 速 处理 -----修改 v0-------
//		if(pSeg[i].bUsed == 1){	// 单 加 减 速
//			//------ 修改 v0 -----
//			if(pSeg[i].v0 >= pSeg[i].vend)	// 单 减 速段
//			{
//				if(fabs(pSeg[i].v0-pSeg[i].vend) < 200.0)	{ //设为 匀 速 段
//YunLoop2:					//ESTOP0;
//					pSeg[i].v0 = v0;	// 直接 相等
//					pSeg[i].vmax = v0;
//				}else{ // 有速度 台阶
//					Tadd = (pSeg[i].Smax * 2)/(pSeg[i].v0 + pSeg[i].vend);
//					if(Tadd < 0.01)  {  goto YunLoop2;}
//					vt = GetSaccTaccVt_byS_Acc_v0vt(pSeg[i].vend,pSeg[i].v0,workacc,pSeg[i].Smax,&pSeg[i].acc1);  // laser 根据 Smax 限止 计算 vt,acc
//					pSeg[i].v0 = FtoINT(min(pSeg[i].v0,vt));	// 修改 v0
//					pSeg[i].vmax = pSeg[i].v0;
//				}
//			}
//		}else{  *pbUsed2 = *pbUsed2 +1; }
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].v0;	//本 段 的  v0 为 下一段 的 vend
//		i--;
//	}while(i>=0);
//
//	return  SUCCEED;
//}


//-------- 加速 时 保证 fabs(v0-vend) > 200
void VerifySegV0VmaxVend(CurveSeg *pSeg) //  由 Smax 计算 段 的 速度
{
	F32 v0;
	int i;

	// 正向 速度 vt 限止
	i = 0;
	v0 = pSeg[0].v0;
	//--------- 处理 pSeg[i].vt( vend ) ------------
	for(i=0;i<MAXCURVENO;i++) { // 修改 本段 vend 及 下 一段 的 v0

		if(!pSeg[i].bUsed) 	break;	// 终止
		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
		//--- --修改 v0------
		pSeg[i].v0 = v0;

		//------- 检测 双加速 ---------
		if(pSeg[i].bUsed == 2){
			//F32 min_v0vend = min(pSeg[i].v0,pSeg[i].vend);
			F32 max_v0vend = max(pSeg[i].v0,pSeg[i].vend);
			F32 dvel  = pSeg[i].vmax - max_v0vend;
			if(dvel < 200.0)	{ ESTOP0; pSeg[i].bUsed = 1; } // 改为 单加速
		}
		//---- 检测 单加速 , 修改 vend --------------
		if(pSeg[i].bUsed == 1){
			if(pSeg[i].v0 < pSeg[i].vend ){ //加 速
				if(fabs(pSeg[i].v0-pSeg[i].vend) < 200.0){
					//ESTOP0;
					pSeg[i].vend = v0;	// 直接 相等
					pSeg[i].vmax = v0;
				}
			}
		}
		//---- 为 计算 下一段 准备 -----------
		v0 = pSeg[i].vend;
	}
	//-------- 反 向 计算 ------------
	i--;	// 指 向 尾
	v0 = pSeg[i].vend;
	do{
		if(pSeg[i].bDel)	{	i--;	continue;	}// 已删除 的 段 则 跳过
		//---需 处理 的 段 --修改 本 段 v0 , 上 段 的 vend------
		pSeg[i].vend = v0; // i+1 段的 v0 修改 本段 的 vend

		//------- 检测 双加速 ---------
		if(pSeg[i].bUsed == 2){
			F32 max_v0vend = max(pSeg[i].v0,pSeg[i].vend);
			F32 dvel  = pSeg[i].vmax - max_v0vend;
			if(dvel < 200.0)	{ ESTOP0; pSeg[i].bUsed = 1; } // 改为 单加速
		}
		//---- 检测 单加速 , 修改 vend --------------
		if(pSeg[i].bUsed == 1){
			if(pSeg[i].v0 > pSeg[i].vend ){ //减 速
				if(fabs(pSeg[i].v0-pSeg[i].vend) < 200.0){
					//ESTOP0;
					pSeg[i].v0 = v0;	// 直接 相等
					pSeg[i].vmax = v0;
				}
			}
		}
		//---- 为 计算 下一段 准备 -----------
		v0 = pSeg[i].v0;	//本 段 的  v0 为 下一段 的 vend
		i--;
	}while(i>=0);


}


//----- 由 Smax 计算 段 的 速度 --------------
//int CalSegVmax_bySxy(CurveSeg *pSeg,F32 workacc,int *pUsed2) //去除 山形 速度。  由 Smax 计算 Vmax 速度
//{
//	int i,j,n;
//
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	i = 0; j = 0; n = 0;
//	for(i=0;i<MAXCURVENO;i++) { // 修改 本段 vend 及 下 一段 的 v0
//
//		if(!pSeg[i].bUsed) 		break;	// 终止
//		if(pSeg[i].bDel)		continue;	// 已删除 的 段 则 跳过
//		//---需 处理 的 段 --修改 vend------
//		//if(pSeg[i].bUsed != 2)	continue;
//		//--- 去除 山形 速度。 计算 pSeg->vmax,bUsed, 2个 值, bUsed 可 能设 1加 or 减,2 Add and Dec,
//		CalVmaxandSetflag_bySmax(&pSeg[i],workacc);  //0--匀 时 设置 最大 1.3vmax ，修改 vmax  由 距离  计算 最大 速度，并设 bUsed 标志
//		if(pSeg[i].bUsed != 2) 	j++;
//		else					n++;
//	}
//	*pUsed2 = n;
//	return j;
//}


//--- 限止曲率 变化  引起的 vxy 在 3.0k 以 内-----------
/*
F32 GetVmaxbyGradeChange(F32 *cos_angle,int gradeno2)  // 计算 曲率 变化  引起的 vxy 变化 速度 <3.0k 的 最大 合速度
{
	F32 bbi;
	F32 nextZangle,next_Cos;
	F32 tmp,Vhe;

	if(gradeno2 > 10)  { ESTOP0; gradeno2 = 10; }
	if(gradeno2 < 0)   { ESTOP0; gradeno2 = 0; }
	//ESTOP0;
	bbi = gradebbiTable[gradeno2];  // 表中的 bbi 一定为  正 值
	nextZangle 		= atan(bbi/KDZ);

	// Z 变化角  thisVxy = Vhe * cos(thisZangle);  nextVxy = Vhe*cos(nextZangle)
	// fabs(nextVxy-thisVxy) < 3.0k ==> fabs(Vhe*(cos(nextZangle) - cos(thisZangle))) < 3.0k
	// Vhe < 3.0k/fabs(cos(nextZangle) - cos(thisZangle))
#define XYBRUSTSPEED	1000.0  // x,y 突 变速度 限止
	next_Cos = cos(nextZangle);
	tmp = fabs(*cos_angle - next_Cos);
	Vhe = FtoINT(XYBRUSTSPEED/tmp);
	*cos_angle = next_Cos;
	return Vhe;
}
*/
//F32 GetVmaxbyGradeChange_13(F32 *sin_angle,F32 lastbbi,F32 *cos_angle,F32 bbi,int bNoZ)  // 计算 曲率 变化  引起的 vxy 变化 速度 <3.0k 的 最大 合速度
//{
//	F32 next_sin; //next_Cos,nextZangle
//	F32 Vhe;
//	F32 angleErr;
////	nextZangle 		= atan(bbi/KDZ);
//
//	// Z 变化角  thisVxy = Vhe * cos(thisZangle);  nextVxy = Vhe*cos(nextZangle)
//	// fabs(nextVxy-thisVxy) < 3.0k ==> fabs(Vhe*(cos(nextZangle) - cos(thisZangle))) < 3.0k
//	// Vhe < 3.0k/fabs(cos(nextZangle) - cos(thisZangle))
//	//----- XY 轴 突变 速度 限止 ----------
////#define XYBRUSTSPEED	2500.0  // x,y 突 变速度 限止
////	next_Cos = cos(nextZangle);
////	tmp = fabs(*cos_angle - next_Cos);
//	Vhe = 5000000.0;	//FtoINT(XYBRUSTSPEED/tmp);
////	*cos_angle = next_Cos;
//
//	//----- Z 轴 速度 突变 限止 20k 限止  ---------
//	// vhe*sin(atan(bbi/kdz)) = vz, zangle
//	// vz1 = vhe*sin(zangle1);
//	// vz2 = vhe*sin(zangle2);
//	// vz1 - vz2 < 10k ==> vhe(sin(zagle1 - sin(zangle2)) <= 10k;
//	// vhe < 10k/(sin_this - sin_next)
//	next_sin = sin(atan(bbi));	// 计算  vz 用
//	if(!bNoZ) { // 有 Z 旋转， 才限止  速度
//		F32 vchg,dsin;
//		angleErr = 0.05;
//		//if( fabs(lastbbi-bbi) >0.1 ) //  && fabs(lastbbi-bbi) < 1.0  	//(fabs(lastbbi) > 0.25 || fabs(bbi) > 0.25)	// 大于 1.0 才 限止 速度
//		{
//			dsin 	= fabs(*sin_angle - next_sin);
//			if(dsin > angleErr)	dsin -= angleErr;
//			else				dsin = 0.0;
//			if(dsin < 0.0001)	dsin = 0.0001;
//			vchg  	= FtoINT(ZBurstVel_vmax/dsin);
//			if(vchg < STARTVEL)  vchg = STARTVEL;
//			if(Vhe > vchg ) {
//				Vhe = vchg;
//			}
//		}
//	}
//	*sin_angle = next_sin;
//
//	return Vhe;
//}

//----------------------------------
/*
void LimitV0Vend_bygradeSpeed(CurveSeg *pSeg,int cnt) //速度 等级  限止 最大速度vmax，等级 变 换 限止 段 端 点 速度 (v0,vend) , 首尾 速度 相接，并设 加/减/匀 标志. 由  v0, vt and dvt>300  确定
{
	F32 v0;
	int i,gradeno,Segcnt;
	F32 maxvel,gradeSpeed,VheLimit,vmax,vel_k;
	F32 bbi,this_cos,thisZangle;

	// 正向 速度 vt 限止
	i = 0;
	if(!pSeg[i].bUsed)	{ ESTOP0; return;	}//转 出错 处理	// 无数据 则 退出
	//----- 首 点 ----------
	v0 = pSeg[0].v0;
	bbi 			= gradebbiTable[pSeg[i].bUsed-1];  // 表中的 bbi 一定为  正 值
	thisZangle 		= atan(bbi/KDZ);
	this_cos		= cos(thisZangle);
	//--------- 处理 pSeg[i].vt( vend ) ------------
	for(i=0;i<cnt-1;i++)  // 修改 本段 vend 及 下 一段 的 v0
	{
		if(!pSeg[i].bUsed) break;	// 终止

		//---- 线段  极限 时间 限止  v0,vend  ---------------
		Segcnt = pSeg[i].endIndex - pSeg[i].startIndex +1;
		if(Segcnt == 1)			vel_k = 4000.0;	// 1段  0.25ms
		else if(Segcnt == 2) 	vel_k = 2000.0;	// 2 段  0.5ms
		else					vel_k = 1000.0;	// 3 段  1.1ms 每 段
		vmax = FtoINT(pSeg[i].Smax/Segcnt * vel_k); // 2000 表 示 1000/0.5ms = 2000.0;
		if(v0 > vmax) 			{ if(Segcnt > 1)	ESTOP0;	v0 = vmax;  if(i != 0) pSeg[i-1].vend = vmax;} // 修改 本点 v0, 及上点 的 vend
		if(pSeg[i].vend > vmax)	{ if(Segcnt > 1)	ESTOP0;	pSeg[i].vend = vmax;	}			// 修改 本点 vend

		//--- 等级 gradeSpeed 限止 vmax. 处理 首 尾 相接 ,-----
		pSeg[i].v0 		= v0;
		gradeno 		= pSeg[i].bUsed -1;
		gradeSpeed		= FtoINT(gradeSpeedTable[gradeno]);
		maxvel 			= max(pSeg[i].v0,pSeg[i].vend);
		pSeg[i].vmax 	= min(pSeg[i].vmax,gradeSpeed);	// 段 速度 限止 最 大速度
		pSeg[i].vmax	= max(pSeg[i].vmax,maxvel);
		//----- 下一段 等 级 变化 限止  vend ----------
		VheLimit 	= GetVmaxbyGradeChange(&this_cos,pSeg[i+1].bUsed-1);   //限止曲率 变化  引起的 vxy 在 3.0k 以 内
		pSeg[i].vend = min(pSeg[i].vend,VheLimit);
		pSeg[i].bUsed	= 1;	// 清除 本 段 等级

		//---- 为 计算 下一段 准备 -----------
		v0 = pSeg[i].vend;
	}
	//---最后 一段，  等级 gradeSpeed 限止 vmax. 处理 首 尾 相接 ,-----
	if(!pSeg[i].bUsed) { ESTOP0; return; }	// 终止
	pSeg[i].v0 		= v0;
	gradeno 		= pSeg[i].bUsed -1;
	gradeSpeed		= gradeSpeedTable[gradeno];
	maxvel 			= max(pSeg[i].v0,pSeg[i].vend);
	pSeg[i].vmax 	= min(pSeg[i].vmax,gradeSpeed);	// 段 速度 限止 最 大速度
	pSeg[i].vmax	= max(pSeg[i].vmax,maxvel);
	//-----   vend 不修改  ----------
	pSeg[i].bUsed	= 1;	// 清除 本 段 等级

}
*/
//F32 GetbbiRollvel(F32 bbi)
//{
//	volatile F32 rollacc;
//	F32 rollvel;
//
//	//--------- 向心 加速度  rollacc ---- v0  为  hpglvel 值, 无时一定为 0.0 --------
//	rollacc 	= GetCutPrecisionRollacc();		//切 割 模 式 限 止 向 心 加 速 度
//	rollvel 	= GetRollVel_bybbi(rollacc,bbi);
//	if(rollvel < STARTVEL) { ESTOP0; rollvel = STARTVEL; }
//	return FtoINT(rollvel);
//}

//void LimitV0Vend_byTiDu(CurveSeg *pSeg,int cnt) //根据TiDu设置 acc1,acc2,vmax
//{
//	int i;
//	// 正向 速度 vt 限止
//	i = 0;
//	if(!pSeg[0].bUsed)	{ ESTOP0; return;	}//转 出错 处理	// 无数据 则 退出
//
//	//-------速度 ，加速度与 TiDu_Vt 挂钩 --------
//	pSeg[0].v0 			= TiDu_Vt.StartVel;
//	pSeg[cnt-1].vend 	= TiDu_Vt.EndVel;
//	for(i=0;i<cnt;i++)  // 正形
//	{
//		if(pSeg[i].vmax < pSeg[i].v0) 	{ ESTOP0;	pSeg[i].vmax = pSeg[i].v0;}
//		if(pSeg[i].vmax < pSeg[i].vend) { ESTOP0;	pSeg[i].vmax = pSeg[i].vend;}
//	}
//	//------ 每段的 TiDux 初始化 --------
//}

//{
//
//	//----- 首 点 ----------
//	v0 = pSeg[0].v0;
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	for(i=0;i<cnt-1;i++)  // 修改 本段 vend 及 下 一段 的 v0
//	{
//		if(!pSeg[i].bUsed) break;	// 终止
//		//---- 线段  极限 时间 限止  v0,vend  ---------------
//		Segcnt = pSeg[i].endIndex - pSeg[i].startIndex +1;
//		vel_k = 2000.0;	// 1段  0.53ms
//		vmax = FtoINT(pSeg[i].Smax/Segcnt * vel_k); // 2000 表 示 1000/0.5ms = 2000.0;
//		if(vmax < STARTVEL) { ESTOP0; vmax = STARTVEL;}
//		if(v0 > vmax) 			{ v0 = vmax;  if(i != 0) pSeg[i-1].vend = vmax;} // 修改 本点 v0, 及上点 的 vend
//		if(pSeg[i].vend > vmax)	{ pSeg[i].vend = vmax;	}			// 修改 本点 vend
//
//		//------ 本段 尾 bbi 限止 -----------
//		//ESTOP0;
//		gradeendv		= GetbbiRollvel(fabs(pSeg[i].acc1)); // 本段 尾速度  限止
//		pSeg[i].vend 	= min(pSeg[i].vend,gradeendv);
//
//		//--- 等级 gradeSpeed 限止 vmax. 处理 首 尾 相接 ,-----
//		pSeg[i].v0 		= v0;
//		gradeSpeed		= GetbbiRollvel(fabs(pSeg[i].acc2));	//FtoINT(gradeSpeedTable[gradeno]);
//		if(!bNoZ && fabs(pSeg[i].acc2) > 1.0)	gradeSpeed = FtoINT(gradeSpeed * fabs(pSeg[i].acc2));	// 无方向 不提速。 Z 轴 提 速
//		maxvel 			= max(pSeg[i].v0,pSeg[i].vend);
//		pSeg[i].vmax 	= min(pSeg[i].vmax,gradeSpeed);	// 段 速度 限止 最 大速度
//		pSeg[i].vmax	= max(pSeg[i].vmax,maxvel);    // 最 大速度 不能低 于 两 端 速度， 所以 取 端 点最大值 。
//		//----- 下一段 等 级 变化 限止  vend ----------
//		VheLimit 	= GetVmaxbyGradeChange_13(&this_sin,pSeg[i].acc2,&this_cos,pSeg[i+1].acc2,bNoZ);   //限止曲率 变化  引起的 vxy 在 3.0k 以 内
//		pSeg[i].vend = min(pSeg[i].vend,VheLimit);
//		pSeg[i].bUsed	= 1;	// 清除 本 段 等级
//
//
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].vend;
//	}
//	//---最后 一段，  等级 gradeSpeed 限止 vmax. 处理 首 尾 相接 ,-----
//	if(!pSeg[i].bUsed) { ESTOP0; return; }	// 终止
//	pSeg[i].v0 		= v0;
//	//gradeno 		= pSeg[i].bUsed -1;
//	gradeSpeed		= GetbbiRollvel(fabs(pSeg[i].acc2));	//gradeSpeedTable[gradeno];
//	maxvel 			= max(pSeg[i].v0,pSeg[i].vend);
//	pSeg[i].vmax 	= min(pSeg[i].vmax,gradeSpeed);	// 段 速度 限止 最 大速度
//	pSeg[i].vmax	= max(pSeg[i].vmax,maxvel);
//	//-----   vend 不修改  ----------
//	pSeg[i].bUsed	= 1;	// 清除 本 段 等级
//
//}


//int SetIncDecYun_byV0Vt(CurveSeg *pSeg) // 首尾 速度 相接，并设 加/减/匀 标志. 由  v0, vt and dvt>300  确定
//{
//	F32 v0;
//	int i;
//
//	// 正向 速度 vt 限止
//	i = 0;
//	v0 = pSeg[0].v0;
//	if(!pSeg[i].bUsed)	{ ESTOP0; goto SEGERROR_LOOP;	}//转 出错 处理	// 无数据 则 退出
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	for(i=0;i<MAXCURVENO;i++) { // 修改 本段 vend 及 下 一段 的 v0
//
//		if(!pSeg[i].bUsed) break;	// 终止
//		if(pSeg[i].bDel)	{	continue;	}// 已删除 的 段 则 跳过
//		//---需 处理 的 段 --修改 vend------
//		pSeg[i].v0 = v0;
//		if(pSeg[i].bUsed == 1){	// 单 加 减 速
//SingleDealLoop://------ 修改 vend -----
//			if(fabs(pSeg[i].vend - pSeg[i].v0) < 300.0) { // 改为 匀 速
//				pSeg[i].vend = pSeg[i].v0;
//				pSeg[i].vmax = 2.0;	// 改为 匀 速
//			}else{
//				if(pSeg[i].vend < pSeg[i].v0 )  pSeg[i].vmax = 1.0;	// 减 速 段
//				else							pSeg[i].vmax = 0.0; // 加 速 段
//			}
//		}else if(pSeg[i].bUsed == 2){ //dobule Inc_dec. 双 加 减 速, 不 修改 vend
//			F32 vmax  = max(pSeg[i].v0,pSeg[i].vend);
//			F32 dvel = pSeg[i].vmax - vmax;
//			if(dvel < 200.0 || dvel/vmax < 0.2){  // 改 为 单 加 或 单 减
//				pSeg[i].bUsed = 1;
//				goto SingleDealLoop;	// 转 单 段 处理
//			}
//		}else{ //出错, 未用 的 数据 段 3。4，5。。。
//			ESTOP0;	// 程序 到此 则出错
//SEGERROR_LOOP:
//			ssprintf("\n SEG_VEL_ERR ");
//			return FUNCCALLERROR;			// 返回 函数 调用 出错
//		}
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].vend;
//	}
//
//	return  SUCCEED;
//}


//int SetYunV0Vend_byMaxv(CurveSeg *pSeg) // 首尾 速度 相接，并设 加/减/匀 标志. 由  v0, vt and dvt>300  确定
//{
//	F32 v0;
//	int i;
//
//	// 正向 速度 vt 限止
//	i = 0;
//	v0 = pSeg[0].v0;
//	if(!pSeg[i].bUsed)	{ ESTOP0;	}//转 出错 处理	// 无数据 则 退出
//	//--------- 处理 pSeg[i].vt( vend ) ------------
//	for(i=0;i<MAXCURVENO;i++) { // 修改 本段 vend 及 下 一段 的 v0
//
//		if(!pSeg[i].bUsed) break;	// 终止
//		if(pSeg[i].bDel)	{	continue;	}// 已删除 的 段 则 跳过
//		//---需 处理 的 段 --修改 vend------
//		pSeg[i].v0 = v0;
//		if(pSeg[i].bUsed == 1 && (pSeg[i].v0 - pSeg[i].vend < 300.0) )
//		{
//			pSeg[i].vmax = v0;
//			pSeg[i].vend = v0;
//		}
//		//---- 为 计算 下一段 准备 -----------
//		v0 = pSeg[i].vend;
//	}
//	return  SUCCEED;
//}


//int FlattenVmax_byDv(CurveSeg *pSeg,int cnt,F32 workacc) // 扁平 化  vmax, 小幅提升 端 点 速度 v0,vend
//{
//	F32 dvel,vpmax;
//	int i,singlecnt;
//	//F32 v0,vend;
//
//	// 正向 速度 vt 限止
//	i = 0;
//	singlecnt = 0;	////if(!pSeg[i].bUsed)	{ ESTOP0; return;	}//转 出错 处理	// 无数据 则 退出
//	//---------修改 pSeg[i].v0 ------------
//	for(i=0;i<cnt;i++)  // 修改 本段 vend 及 下 一段 的 v0
//	{
//		if(!pSeg[i].bUsed) break;	// 终止
//		if(pSeg[i].bDel)	{	continue;	}// 已删除 的 段 则 跳过
//		pSeg[i].acc2 = 0.0; // 先 清 0
//		//---vend------
//		vpmax = max(pSeg[i].v0,pSeg[i].vend);
//		if(pSeg[i].vmax < vpmax)  ESTOP0;
//		dvel = pSeg[i].vmax - pSeg[i].vend;
//		if(dvel < 200.0 || dvel/vpmax < 0.2)
//		{
//			singlecnt++;
//			//pSeg[i].acc2 = -2.0;	// 单首 尾 加 减
//		}else {  // s = (vt*vt-v0*v0)/(4/pi*a)
//			F32 v0,vt,vmax;
//			//----- 先 计算 vmax ---------
//			v0 = vpmax;	//max(pSeg[i].v0,pSeg[i].vend);
//			vt = GetSaccVt(workacc,pSeg[i].Smax,v0,INCVELOCITY); //vt = 0.6366	* a		// 2/pi = 0.6366
//			dvel = (vt - v0)/2.0;
//			vmax = v0 + dvel;
//			pSeg[i].vmax = min(pSeg[i].vmax ,vmax);
//			//----- 再 计算 vend ---------
//			dvel = pSeg[i].vmax - pSeg[i].vend;
//			if(dvel < 200.0 || dvel/vpmax < 0.2)
//			{
//				singlecnt++;
//				//pSeg[i].acc2 = -2.0;	// 单首 尾 加 减
//			}
//		}
//	}
//	return singlecnt;
//}


void EnsureVmaxBig_Seg(CurveSeg *pSeg, int cnt) // 确保 vmax 是 最大 值
{
	int i;

	// 正向 速度 vt 限止
	if(!pSeg[0].bUsed)	{ ESTOP0; return;	}//转 出错 处理	// 无数据 则 退出
	//--------- 首 段------------
	if(cnt <= 1) return;	// 只 一 段 ， 直接 返回
	i = 0;
	if(pSeg[i].vend > pSeg[i].vmax)	{ pSeg[i+1].v0 = pSeg[i].vend = pSeg[i].vmax; }  // 修改 this_vend, next_v0

	//---------中间 段 -----------
	for(i=1;i<cnt-1;i++) { // 修改 本段 vend 及 下 一段 的 v0
		if(!pSeg[i].bUsed) 	break;	// 终止
		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
		//--------
		if(pSeg[i].v0 > pSeg[i].vmax)	{ pSeg[i-1].vend 	= pSeg[i].v0 	= pSeg[i].vmax; }
		if(pSeg[i].vend > pSeg[i].vmax)	{ pSeg[i+1].v0 		= pSeg[i].vend 	= pSeg[i].vmax; }
	}
	//------ 最后 一段 -----------
	if(pSeg[i].v0 > pSeg[i].vmax)	{ pSeg[i-1].vend 	= pSeg[i].v0 	= pSeg[i].vmax; }
}

//--- 小段 合 并 ---------------------------
/*
void CombinYunSeg(CurveSeg *pSeg,int cnt)	// 只合 并 pSeg->max = 2.0 的 段
{
	int i,j;
	F32 Tx;

	for(i=1;i<cnt-1;i++)  // 合 并 超 小 匀 速 段
	{
		if(!pSeg[i].bUsed)	break;
		if(pSeg[i].vmax == 2.0 ) // YUNVELOCITY || pSeg[i].vmax < 0.0
		{
			Tx = pSeg[i].Smax/pSeg[i].v0;
			if(Tx < 0.02){	// 小于 20ms, 需合并
				j = i-1;
				while(pSeg[j].bDel) { j--; if(j==0) break; } // 首 点一 定 不 会删除
				if(pSeg[j].vmax == 0.0 || pSeg[j].vmax == 2.0 ) // 加 匀。 前为   INCVELOCITY or YUNVELOCITY
				{ // 与 前 段 合 并
					pSeg[i].bDel = 1; // 删除 本段
					pSeg[j].endIndex = pSeg[i].endIndex; // 合并 到 前 段 中
					pSeg[j].Smax += pSeg[i].Smax;
					//if(pSeg[i].vmax < 0.0 ) pSeg[j].vend = min(pSeg[j].vend,pSeg[i].vend);
					continue;
				}
				j = i+1;
				while(pSeg[j].bDel) { j++; if(j == cnt-1) break; } // 最后 点一 定 不 会删除
				if(pSeg[j].bDel) continue;	// 无 法 删除
				if(pSeg[j].vmax == 1.0 || pSeg[j].vmax == 2.0 ) // 前为  DECVELOCITY or YUNVELOCITY
				{ // 与后段 合并
					pSeg[i].bDel = 1; // 删除 本段
					pSeg[j].startIndex = pSeg[i].startIndex; // 合并 到 后 段 中
					pSeg[j].Smax += pSeg[i].Smax;
					i = j;	// 跳过 下一段
				}
			}
		}
	}
}
*/

//int CombinSeg_first(CurveSeg *pSeg,int cnt)	// 只合 并 pSeg->max = 2.0 的 段
//{
//	int i,j,k;
//
//	k = 1;
//	for(i=0;i<cnt-1;i++)  // 合 并 超 小 匀 速 段
//	{
//		if(!pSeg[i].bUsed)	break;
//		if(pSeg[i].bDel)	continue;
//		k++;
//
//		//------- 本段 vmax == vend 才 能合并 ----------
//		if(pSeg[i].vend != pSeg[i].vmax)	continue;
//
//		//------------ 找 下 一段  vmax == v0 才 能合并 ----------
//		j = i+1; // 下一段
//		while(pSeg[j].bDel) { j++; if(j == cnt-1) return k; } // 最后 点一 定 不 会删除
//		if(pSeg[j].v0 != pSeg[j].vmax)	continue;
//
//		// ---------- 合并 ----------------
//		//ESTOP0;
//		pSeg[i].bDel 		= 1; // 删除 本段
//		pSeg[j].startIndex 	= pSeg[i].startIndex; // 合并 到 后 段 中
//		pSeg[j].Smax 		+= pSeg[i].Smax;
//		pSeg[j].v0 	 		= pSeg[i].v0;
//		i = j-1; k--;	// 不 跳过 j 段，
//	}
//	return k;
//}
int SegSingle_chk(CurveSeg *pSeg,int cnt,int *pindex)	// 检测 是 否 只 一条  seg
{

	int i,segcnt;

	segcnt = 0;
	//--------- 处理 pSeg[i].vt( vend ) ------------
	for(i=0;i<cnt+1;i++) { // 修改 本段 vend 及 下 一段 的 v0
		if(!pSeg[i].bUsed) 	break;	// 终止
		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
		segcnt++; *pindex = i;	// 保存 序号
	}
	if(!segcnt)	{ ESTOP0;  }	// 出错
	return  segcnt;
}

//----- 根据  线段 长短  确定 是 否 合并 ------------
int CombinSeg_bySxy(CurveSeg *pSeg,int cnt,F32 workacc,int *pCombinCnt)	//根据 长短 计算 是否 合 并 ， 不合 并 则 计算 最大 vmax
{

	F32 vt,dvel,vmax;
	int i,j,segcnt;

	// 正向 速度 vt 限止
	i = 0;
	*pCombinCnt = 0;
	//--------- 处理 pSeg[i].vt( vend ) ------------
	for(i=0;i<cnt-1;i++) { // 修改 本段 vend 及 下 一段 的 v0
		if(!pSeg[i].bUsed) 	break;	// 终止
		if(pSeg[i].bDel)	continue;	// 已删除 的 段 则 跳过
		if(pSeg[i].v0   < STARTVEL)  ESTOP0;
		if(pSeg[i].vend < STARTVEL)  ESTOP0;
		//------ 合 并 判断  -----
		if(pSeg[i].v0 < pSeg[i].vend)	// 加 速段
		{
			vt = FtoINT(GetTaccVt(workacc,pSeg[i].Smax,pSeg[i].v0,INCVELOCITY)); // laser
			dvel = vt - pSeg[i].vend;
			if(dvel < 2000.0  ) // 比 vend+2000 小 则 合并
			{
ComBinLoop:
				j = i+1; // 找 下一段
				while(pSeg[j].bDel) { if(j == cnt-1) goto nextloop; j++; } //
				pSeg[i].bDel 		= 1; // 删除 本段
				pSeg[j].startIndex 	= pSeg[i].startIndex; // 合并 到 后 段 中
				pSeg[j].Smax 		+= pSeg[i].Smax;
				pSeg[j].v0 	 		= pSeg[i].v0;
				i = j-1; 			// 不 跳过 j 段，
				(*pCombinCnt)++;		// 合并 段 加 1  *pCombinCnt  = *pCombinCnt +1 ;		// 合并 段 加 1
			}else{  // >= 200.0 则 计算 比例 在 1.1 可 合并
				F32 kx = vt/pSeg[i].vend;
				if(kx < 1.2)	goto ComBinLoop;	// 转 合并
				//---- 不合并 则计算 最大 速度
				vmax = pSeg[i].vend + FtoINT(dvel/2.0);
				if( pSeg[i].vmax > vmax) {  pSeg[i].vmax = vmax; }
			}
		}
	}
	//-------- 反 向 计算 ------------
nextloop:
	segcnt = 0;
	for(i=cnt-1; i>0; i--)// 指 向 尾
	{
		if(pSeg[i].bDel)		continue;
		segcnt++;
		//----- 单 加 速 处理 -----修改 v0-------

		if(pSeg[i].v0 > pSeg[i].vend)	// 单 减 速段
		{
			vt = FtoINT(GetTaccVt(workacc,pSeg[i].Smax,pSeg[i].vend,INCVELOCITY));  //laser
			dvel = vt - pSeg[i].v0;
			if(dvel < 2000.0  ) // 比 v0+200 小 则 合并
			{
ComBinLoop1:
				j = i-1;  // 找 下一段
				while(pSeg[j].bDel) { if(j == 0) return segcnt; j--; } //
				pSeg[i].bDel 		= 1; // 删除 本段
				pSeg[j].endIndex	= pSeg[i].endIndex ; // 合并 到 前 段 中
				pSeg[j].Smax 		+= pSeg[i].Smax;
				pSeg[j].vend 		= pSeg[i].vend;
				i = j+1; segcnt--;			// 不 跳过 j 段，
				(*pCombinCnt)++;		// 合并 段 加 1
			}else{  // >= 200.0 则 计算 比例 在 1.1 可 合并
				F32 kx = vt/pSeg[i].v0;
				if(kx < 1.2)	goto ComBinLoop1;	// 转 合并
				//---- 不合并 则计算 最大 速度
				vmax = pSeg[i].v0 + FtoINT(dvel/2.0);
				if( pSeg[i].vmax > vmax) {  pSeg[i].vmax = vmax; }
			}
		}
	}
	return  segcnt;
}




//--- 小段 合 并 -------------------------
//int CombinYunSeg_enhance(CurveSeg *pSeg,int cnt,int *pCombinCnt)	// 合 并  最大速度 相近 的 2 段 线。
//{
//	int i,j,k;
//	F32 vpmax1,vpmax2,vpmax;
//	F32 vmax_min,vmax_k,vmax_max,_13vend;
//
//	k = 1; *pCombinCnt = 0;
//	for(i=0;i<cnt-1;i++)  // 合 并 超 小 匀 速 段
//	{
//		if(!pSeg[i].bUsed)	break;
//		if(pSeg[i].bDel)	continue;
//		k++;
//
//		//------------ 找 下 一段  合并 段  --------------
//		j = i+1; // 下一段
//		while(pSeg[j].bDel) { if(j == cnt-1) return k;  j++; k++; } // 最后 点一 定 不 会删除
//		//if(pSeg[j].bUsed == 2)	{ i = j; k++; continue;} 	//  跳 过  j, 不 合并,
//		//---------合 并 条 件 判断 1, 两 段 最大值 的 小值 必须 > 任意 端 点 速度  -------------------
//		vpmax1 = max(pSeg[i].v0,pSeg[i].vend);
//		vpmax2 = max(pSeg[j].v0,pSeg[j].vend);
//		vpmax = max(vpmax1,vpmax2);
//		vmax_min = min(pSeg[i].vmax,pSeg[j].vmax);
//		//vmax_max = max(pSeg[i].vmax,pSeg[j].vmax);
//		if(vmax_min <= vpmax-1.0 )	{  i = j-1; continue; } // 放过 vmax_min 包不住端点 速度的。 不能包含  所有 端 点 速度 则 不 合并。 不 跳 过 j
//		//----- vmax_min 扩 1.2 --------
//		//vmax_max = max(pSeg[i].vmax,pSeg[j].vmax);
//		//vmax_min = FtoINT(min(vmax_min*1.2,vmax_max));
//		//---- 两 vmax1/vmax2 比例 > 1.3 不合并 -----------
//		vmax_k = pSeg[i].vmax/pSeg[j].vmax; //vpmax1 = vpmax2;
//		if(vmax_k < 1.0)	vmax_k = 1.0/vmax_k;
//		if(vmax_k > 1.3)	{  i = j-1; continue; }  // 放过 vmax 相 差 太大的。 不 跳 过 j
//		//------- 合并 端 速度 vmax_min <= 1.2(vend,v0 ) 或  vend,v0 为 最大端 速度 ---------
//		if( pSeg[i].vend >= pSeg[i].v0 && pSeg[j].v0 >= pSeg[j].vend )	// 山形 直接 合并
//		{
//			_13vend = FtoINT(pSeg[i].vend * 1.4F);
//			//------- 合并 ------------
//CombinLoop:
//			vmax_max = max(pSeg[i].vmax,pSeg[j].vmax);
//			vmax_min = FtoINT(min(_13vend,vmax_max));
//			pSeg[i].bDel 		= 1; // 删除 本段
//			pSeg[j].startIndex 	= pSeg[i].startIndex; // 合并 到 后 段 中
//			pSeg[j].Smax 		+= pSeg[i].Smax;
//			pSeg[j].bUsed 		= 2;		// 山形
//			pSeg[j].vmax 		= vmax_min;		//pSeg[i].vend;	// 本点 最大速度
//			pSeg[j].v0 	 		= pSeg[i].v0;
//			i = j-1;	k--; // 不 跳过 j 段
//			*pCombinCnt = *pCombinCnt + 1;
//
//		}else{  // v 形 需 判断 是 否 可合并
//			_13vend = FtoINT(pSeg[i].vend * 1.3F);
//			if(vmax_min <= _13vend ) {  goto CombinLoop; }
//			i = j;		// 跳过 j
//		}
//	}
//	return k;
//}

// --- 1.3 倍 中间速度 不能 包 两点速度及 合并 后 长 10ms 的 则 不合并
int SegCombinChk(CurveSeg *pSeg1,CurveSeg *pSeg2,F32 *pvmax,F32 *pdt)
{
	F32 vpmax1,vpmax2,vpmax;
	F32 vend_13;
	F32 vmax_max,vmax_he;
	F32 t_he,told,dt;
	//---------中间点 1.2倍后 还 不能 包含 两端点 速度 则 放过 （不合并）  -------------------
	vpmax1 = max(pSeg1->v0,pSeg1->vend);
	vpmax2 = max(pSeg2->v0,pSeg2->vend);
	vpmax = max(vpmax1,vpmax2);
	vend_13	= pSeg1->vend * 1.3;
	if(vend_13 <= vpmax-1.0 )		return 0;	// 放过 1.2vend 包不住端点 速度的。 不能包含  所有 端 点 速度 则 不 合并， 返回 不 能合并
	//----- 合并 后 时间 长 过 10ms 则放过 ----------
	vmax_max = max(pSeg1->vmax,pSeg2->vmax);
	vmax_he	 = min(vmax_max,vend_13);		// 合并 速度 必须 小于 vmax_max
	t_he 	= (pSeg1->Smax + pSeg2->Smax ) / vmax_he;
	told	= pSeg1->Smax/pSeg1->vmax + pSeg2->Smax/pSeg2->vmax;
	dt		= t_he - told;
	if(dt > 0.008)	return 0;	// 合并 后 时间 长 过 8ms 则放过 -
	//------ 保存 参数 值 ----------
	*pdt = dt;
	*pvmax = vmax_he;
	return 1;	// 返回 可以合并
}
//------------------------------------
int CombinSeg_enhance_vmax(CurveSeg *pSeg,int cnt,int *pCombinCnt)	// 合 并  最大速度 相近 的 2 段 线。
{
	int i,j,k,m;
	//F32 vpmax1,vpmax2,vpmax;
	//F32 vmax_min,vmax_k,vmax_max,_13vend;
	F32 Vhe1,dt1,Vhe2,dt2;
	int bComb;

	k = 0; *pCombinCnt = 0;
	for(i=0;i<cnt;i++)  // 合 并 超 小 匀 速 段
	{
		if(!pSeg[i].bUsed)	break;
		if(pSeg[i].bDel)	continue;
		k++;
		if(pSeg[i].v0   < STARTVEL)  ESTOP0;
		if(pSeg[i].vend < STARTVEL)  ESTOP0;

		//------------ 找 下 一段  合并 段  --------------
		j = i+1; // 下一段
		while(pSeg[j].bDel) { if(j == cnt-1) return k;  j++; } // 最后 点一 定 不 会删除
		if(j >= cnt)  return k;
		//---------- 检测 是 否 可合并 ------------
		bComb = SegCombinChk(&pSeg[i],&pSeg[j],&Vhe1,&dt1);
		if(!bComb)	continue;		// 不能合并
		//------- 可 合并, 检测 与 再 下 一段 的 合并  段---------------
		m = j+1;
		while(pSeg[m].bDel) { if(m == cnt-1) goto comijseg; m++; } // 最后 点一 定 不 会删除
		bComb = SegCombinChk(&pSeg[j],&pSeg[m],&Vhe2,&dt2);
		if(!bComb)	goto comijseg;
		if(dt1 < dt2) goto comijseg; // 合并 时间 较短 的段
		//----- j,m 合并 --------------
		//ESTOP0;
		pSeg[j].bDel 		= 1; // 删除 本段
		pSeg[m].startIndex 	= pSeg[j].startIndex; // 合并 到 后 段 中
		pSeg[m].Smax 		+= pSeg[j].Smax;
		pSeg[m].bUsed 		= 2;		// 山形
		pSeg[m].vmax 		= Vhe2;		//pSeg[i].vend;	// 本点 最大速度
		pSeg[m].v0 	 		= pSeg[j].v0;
		i--;	k--; //  i 段 重 算
		*pCombinCnt = *pCombinCnt + 1;
		continue;
		//---------- i,j 合并 -------------------
comijseg:	// 与 i,j 合并
		pSeg[i].bDel 		= 1; // 删除 本段
		pSeg[j].startIndex 	= pSeg[i].startIndex; // 合并 到 后 段 中
		pSeg[j].Smax 		+= pSeg[i].Smax;
		pSeg[j].bUsed 		= 2;		// 山形
		pSeg[j].vmax 		= Vhe1;		//pSeg[i].vend;	// 本点 最大速度
		pSeg[j].v0 	 		= pSeg[i].v0;
		i = j-1;	k--; // 不 跳过 j 段
		*pCombinCnt = *pCombinCnt + 1;
	}
	return k;
}

void Segverify_chk(CurveSeg *pSeg,int cnt)	// 只合 并 pSeg->max = 2.0 的 段
{
	int i,j;
	int bjSet = 0;
	j = 0;
	if(pSeg[0].vend < STARTVEL) ESTOP0;	// 出错
	for(i=1;i<cnt;i++)  //
	{
		if(!pSeg[i].bUsed)	break;
		if(pSeg[i].bDel)	continue;
		if(pSeg[i].vend < STARTVEL) ESTOP0;	// 出错
		if(pSeg[i].bUsed ==2 && pSeg[i].vmax <(max(pSeg[i].v0,pSeg[i].vend))) ESTOP0;
		if(!bjSet) {j = i; bjSet = 1;}
		else if(pSeg[i].v0 != pSeg[j].vend) ESTOP0;
		j = i;
	}
}


//----- 由 Smax 计算 段 的 速度 --------------
void CalSegV0Vend_bySxy(CurveSeg *pSeg,int cnt,TiDuVar_vel *pTiDu) // 根据 TiDu_Vt，Smax 计算 每一段的  vmax, TiDux
{

	//TiDuVar_vel UsedTiDu = *pTiDu;
	int i;


	//------出错 检测-----------------------
	if(pSeg[cnt-1].bUsed == 0) ESTOP0;
	//--------- 根据TiDu_Vt设置 首尾速度 Startvel,endvel. 及 速度整形（ vmax 比首尾速度都高） --------
	//LimitV0Vend_byTiDu(pSeg,cnt);  //根据TiDu_Vt设置 首尾速度 Startvel,endvel. 及 速度整形（ vmax 比首尾速度都高）

	// ----- 根据 TiDu_Vt.acc1,acc2，Smax 计算 每一段的  vmax, TiDux----
	for(i=0;i<cnt;i++)
	{
		TiDuVar_vel Tidux;
		if((*pTiDu).bYun) // 匀速
		{
			//pSeg[i].vmax 	= min(pSeg[i].vmax,(*pTiDu).maxVel); // 已经成立，无需再 计算
			pSeg[i].v0 		= pSeg[i].vmax;
			pSeg[i].vend 	= pSeg[i].vmax;
			pSeg[i].bUsed 	= 1;
			ReCalculateTiDu_A(pSeg[i].vmax,pSeg[i].v0,pSeg[i].vend,(*pTiDu).acc1,(*pTiDu).acc2,&pSeg[i].TiDux );  // 根据 vmax,v0,vend,acc1,acc2 生成梯度值
			//continue;
		}else{  // 非匀速
			// 整形
			//pSeg[i].vmax 	= min(pSeg[i].vmax,(*pTiDu).maxVel); // 已经成立，无需再 计算
			pSeg[i].v0 		= min(pSeg[i].v0,(*pTiDu).StartVel);
			pSeg[i].vend 	= min(pSeg[i].vend,(*pTiDu).EndVel);
			//---- 计算 新 的 梯度 值 ------------------------
			ReCalculateTiDu_A(pSeg[i].vmax,pSeg[i].v0,pSeg[i].vend,(*pTiDu).acc1,(*pTiDu).acc2,&Tidux );  // 根据 vmax,v0,vend,acc1,acc2 生成梯度值
			//--- 根据新梯度值 计算 最大速度 并生成 新梯度值 -----------
			GetAccMaxvByMint_limit_TiDu(pSeg[i].Smax,&Tidux,&pSeg[i].TiDux ); // 计算首尾加减速 及 最大速度
			pSeg[i].bUsed = 1;
			pSeg[i].vmax = pSeg[i].TiDux.maxVel;
		}
	}
}


//------- 填充 pM 的 vmax,vt
//void FillpMvt(kMotionCode *pM,F32 vmax,F32 vt)
//{
//	pM->vmax 	= vmax;
//	pM->vt 		= vt ;
//	(pM+1)->v0  = vt;
//}

//------- 填充 pM 的 thisVt,endVt
//void FillpMvx(kMotionCode *pM,F32 thisVt,F32 endVt)
//{
//	pM->thisVt 		= thisVt;
//	pM->endVt 		= endVt ;
//	(pM+1)->start_v0 = endVt;
//}
//void FillPathvx(kMotionCode *pM,int cnt,F32 vx)
//{
//	int i;
//	for(i=0;i<cnt;i++)  // 全以 MaxVel 来定速
//	{
//		FillpMvx(&pM[i],vx,vx);
//	}
//}

//void FillpMvx_Rec(kMotionCode *pM,F32 thisVt,F32 endVt)
//{
//	pM->thisVt 		= thisVt;
//	//pM->endVt 	= endVt ;
//	pM->start_v0	= endVt;
//	(pM-1)->endVt 	= endVt;
//}
//void  ChangepMThisVtvel_Rec(kMotionCode *pM,int cnt,F32 vx,F32 v0) // 加入 vx 最大速度限止
//{
//	int i;
//
//	//F32 vt;
////  修改 已设置好的 点 表示 需 重新 设置 速度
//	if(v0 != pM[cnt-1].endVt)  ESTOP0; // 出错
//	for(i=cnt-1;i>=0;i--){ // 不含 首点
//		if(pM[i].thisVt < vx)   break; // 保 证 特环体 外 最大值 位置 正确
//		pM[i].thisVt = vx;
//		pM[i].start_v0 = min(pM[i].start_v0,vx) ;	// 修改所有 速度相等
//		pM[i-1].endVt = pM[i].start_v0 ;	// 下一点的 初速 等于 本点的 尾速度
//	}
//	pM[i].thisVt = max(pM[i].start_v0,pM[i].endVt);  // 保证 thisVt 最大
//	//return nRet;	// 0--不修改,  1--- 修改
//}
//-------------------------------------------------------------------------------
#define ACCSTART 1 // 加速起点
#define ACCEND	 1 // 加速度 结速
// 固定 从 0.0 开始
// 计算 加速  段 seg 所有点速度 并做 标志, 含 均速


void SetpMV0VtVmax(kMotionCode *pM,F32 v0,F32 vend,F32 vmax) // 暂时 设置 v0,vmax,vend, 以后不需要 ， 影响暂停
{
	pM[0].start_v0 	= v0;	// pM[i+1].start_v0 = vx;
	pM[0].endVt 	= vend; // 保存  本点  速度 ，下一点 的 起始速度
	pM[0].v0 		= v0;
	pM[0].vmax 		= vmax;	//
	pM[0].vt 		= vend;

}

void SetpMxV0VtVmaxBySacc(kMotionCode *pM,Saccprofile *pSacc,int cnt,int bRev) // laser  根据sacc 计算 pM->v0,vt,vmax,start_v0,endVt
{
	int i;
	F32 vx;
	F32 sas 	= 0.0;  // 起 点 位置
	F32 v0 		= pSacc->v0;
	if(v0 < STARTVEL) { ESTOP0; v0 = STARTVEL; }
	if(!bRev){//---- 正 向 计算 速度 ------
		for(i=0;i<cnt;i++)  // 加 速   因 为 加 速 后 是 匀速， 所以 尾 速度 pM->vend 一定 为  pSacc->vt
		{
			sas += pM[i].Sxy;	// 统计长度
			vx = GetSaccVxbySx_Mix(pSacc,sas); //laser  local. 超 出 Sarcs 计算 的 速度 也是 正确 的
			if(vx < STARTVEL)  ESTOP0; // 出错
			pM[i].start_v0 	= v0;	// pM[i+1].start_v0 = vx;
			pM[i].endVt 	= vx; // 保存  本点  速度 ，下一点 的 起始速度
			pM[i].v0 		= v0;
			pM[i].vmax 		= vx;	//
			pM[i].vt 		= vx;
			//--- 下一段 -----
			v0 = vx;
		}
	}else{ //---- 反  向 计算 速度 ------
		for(i=cnt-1;i >=0;i--)  // 减 速.  因 为 加 速 后 是 匀速， 所以 尾 速度 pM->vend 一定 为  pSacc->vt
		{
			sas += pM[i].Sxy;	// 统计长度
			vx = GetSaccVxbySx_Mix(pSacc,sas); // laser local. 超 出 Sarcs 计算 的 速度 也是 正确 的
			if(vx < STARTVEL)  ESTOP0;	// 出错
			pM[i].start_v0 	= vx;	//
			pM[i].endVt 	= v0; // 保存  本点  速度 ，下一点 的 起始速度
			pM[i].v0 		= vx;
			pM[i].vmax 		= vx;	//
			pM[i].vt 		= v0;
			//--- 下一段 -----
			v0 = vx;
		}
	}
}



extern int GetSacc_t_MutibyS_Mix(const Saccprofile *pSacc,f32 sx,F64 *p_tx); // Sacc: star_T,Sacc_T,v0,acc,w,n
extern F32 GetSacc_t_MutibyS_Mix_rem(const Saccprofile *pSacc,f32 sx);  //laser  取 剩余时间  Sacc: star_T,Sacc_T,v0,acc,w,n

void CalSegPointVel_Seg_Add(CurveSeg *pSeg,kMotionCode *pM) // 计算 加速  段 seg 所有点速度 并做标志
{
	//此时本段的 TiDux,vmax 已与  TiDu_Vt，Smax 已适配好了。
	Saccprofile sacc1;
	int i,cnt,saccCnt,yunCnt;
	int bBreak = 0;
	F32 Syun;
	int yunstartIndex;
	F32 Sxy,Sarcs,sas;

	//--add------pSeg->v0 < pSeg->vend , 否则 出错 --------------
	if(pSeg->v0 >= pSeg->vend)  ESTOP0;	// 减 速、匀速 段 则出错

	//---------确定 Sacc,bBreak,saccCnt-----------------
	cnt = pSeg->endIndex - pSeg->startIndex +1;
	Sarcs = pSeg->TiDux.StartDistance ; 	//laser 计算 Sacc 形状 , Sarcs 需用到
	//if(fabs(pSeg->TiDux.StartDistance -Sarcs) > 10.0)  ESTOP0;  // 出错

	Syun = pSeg->Smax - Sarcs;
	if(Syun <10.0)  ESTOP0;	// 距离太短
	yunstartIndex = cnt;

	 // 剩下 匀 速 段 时间 超 过 1ms. 有 匀 速 段
	sas = 0.0;
	saccCnt = cnt;
	for(i=0;i<cnt;i++)
	{
		sas += pM[i].Sxy;	// 统计长度
		if(sas >= Sarcs)   // 长度 已够, 计算 后 退出 循 环
		{
			F32 Syunx = sas-Sarcs;
			if(Syunx < 50.0) 	//  i 点 Sacc完成 后的 匀速 时间  小于 50, 需 Sacc 延伸 到 该 点 尾 部
			{
				yunstartIndex = i+1; //  本 点 无 匀速
				//---本 点 全  Sacc 延伸 到 i  点 尾 部， 其它 点 匀 速 ------
				bBreak = 0;		// 不 切 断 点
				saccCnt = i+1;	//  0---i 加 速， >i 后 匀 速
				Sarcs = sas-1.0;	//修改 Sacc 长 度 到 i 点 尾
				//----- v0==TiDu.StartVel, vend==TiDu.EndVel-----
				pSeg->TiDux.acc1  	= CalCulateAcc_Tacc(Sarcs,pSeg->TiDux.maxVel,pSeg->TiDux.StartVel);
				//Sxy = GetSaccProfile(&sacc1,pSeg->v0,pSeg->vend,pSeg->TiDux.acc1);
				Sxy = GetTaccProfile(&sacc1,pSeg->v0,pSeg->vend,pSeg->TiDux.acc1);
				if(fabs(Sxy-Sarcs) > 10.0)  ESTOP0;

			}else{  //  有匀速。 i 点 Sacc完成 后的 匀速 时间  大于  > 3ms
				//------ 该段 分 为 匀 速 与 Sacc ---------
				yunstartIndex = i; // 匀速 起始点，本 点 就有 匀 速 部分
				saccCnt = i+1;	//  0---i 加 速， >i 后 匀 速
				bBreak = 1;		// 第 i 点 需 拆分 运动， 分 加 速 与 匀 速 2 段
				//Sxy = GetSaccProfile(&sacc1,pSeg->v0,pSeg->vend,pSeg->TiDux.acc1);
				Sxy = GetTaccProfile(&sacc1,pSeg->v0,pSeg->vend,pSeg->TiDux.acc1);
				if(fabs(Sxy - pSeg->TiDux.StartDistance ) > 10.0)  ESTOP0;
			}
			break;	// 退 出
		}
	}
	//---- 正 向 计算 速度 , 将速度  加入到每段线的 v0.vend 中 ------
	SetpMxV0VtVmaxBySacc(&pM[0],&sacc1,cnt,0);  // laser 0 表示 正 向 计算 pM->v0,vt,vmax,start_v0,endVt

	//------加 速 段  设置 标志 ---------
	PathSaccFlagSet_Add(pM,&sacc1,saccCnt,0.0); // 加速  start_S  固定为 0
	yunCnt = cnt - saccCnt;		// 匀 速 点 的个 数
	//----- 匀 速 段 -----------
	if(bBreak)	yunCnt++;
	if(yunCnt)	// 有 匀 速 点
	{	PathFlagSet_Yund(&pM[yunstartIndex],pSeg->vend,yunCnt,pSeg->TiDux.acc1); }// vend 匀 速, 因为 Yun 在 INC 加 速 的 后面
}

void CalSegPointVel_Seg_Dec(CurveSeg *pSeg,kMotionCode *pM) // 计算 加速  段 seg 所有点速度 并做标志
{
	Saccprofile sacc1;
//	F32 vx;
	int i,cnt,saccCnt,yunCnt,saccStartIndex;
	int bBreak = 0;
	//F32 acc; //kx
	F32 sas,Sarcs;
	F32 start_S ;
	F32 Sxy;


	//--add------pSeg->v0 < pSeg->vend , 否则 出错 --------------
	if(pSeg->v0 <= pSeg->vend)  ESTOP0;	// 加 速 ，匀 速  段 则出错

	//---------确定 Sacc,bBreak,saccCnt-----------------
	cnt = pSeg->endIndex - pSeg->startIndex +1;
	Sarcs =  pSeg->TiDux.EndDistance; //  laser 从 尾 部 开始 。计算 Sacc 形状 , Sarcs 需用到


	//Tyun = (pSeg->Smax - Sarcs)/pSeg->v0;
	saccStartIndex = 0;
	start_S = 0.0;
	// 剩下 匀 速 段 时间 超 过 3ms. 有 匀 速 段
	sas = 0.0;
	saccCnt = cnt;
	for(i=cnt-1;i >= 0;i--)
	{
		sas += pM[i].Sxy;	// 统计长度
		if(sas >= Sarcs)   // 长度 已够, 计算 后 退出 循 环
		{
			F32 Syunx = sas - Sarcs;
			saccStartIndex = i;		// 本 点 Sacc 开 始
			if( Syunx < 50.0 ) 	//  i 点 Sacc完成 后的 匀速  距离太短, 需 Sacc 延伸 到 该 点 尾 部
			{
				bBreak = 0;	// 点 不 拆分 运动
				//--- 本 点 全 为 Sacc 延伸 到 i  点 尾 部， 其它 点 匀 速 ------
				bBreak = 0;		// 不 切 断 点
				saccCnt = cnt-i;	//  saccCnt  加 速， >i 后 匀 速
				Sarcs = sas-1.0;	//修改 Sacc 长 度 到 i 点 尾
				//----- v0==TiDu.StartVel, vend==TiDu.EndVel-----
				pSeg->TiDux.acc2  	= CalCulateAcc_Tacc(Sarcs,pSeg->TiDux.maxVel,pSeg->TiDux.EndVel );
				//Sxy = GetSaccProfile(&sacc1,pSeg->vend,pSeg->v0,pSeg->TiDux.acc2);
				Sxy = GetTaccProfile(&sacc1,pSeg->vend,pSeg->v0,pSeg->TiDux.acc2);
				if(fabs(Sxy-Sarcs) > 10.0)  ESTOP0;

			}else{  //   i 点 Sacc完成 后的 匀速 时间    > 3ms

				//------ 该段 分 为 匀 速 与 Sacc ---------
				start_S = sas - Sarcs;  // i 点 Sacc 的 起始位置
				saccCnt = cnt-i;	// saccCnt  加 速
				bBreak = 1;		// 第 i 点 需 拆分 运动， 分 加 速 与 匀 速 2 段
				//Sxy = GetSaccProfile(&sacc1,pSeg->vend,pSeg->v0,pSeg->TiDux.acc2);
				Sxy = GetTaccProfile(&sacc1,pSeg->vend,pSeg->v0,pSeg->TiDux.acc2);
				if(fabs(Sxy - pSeg->TiDux.EndDistance ) > 10.0)  ESTOP0;

			}
			break;	// 退 出
		}
	}

	//----  反  向 计算 速度 ------
	SetpMxV0VtVmaxBySacc(&pM[0],&sacc1,cnt,1);  // laser 1 表示 反 向 计算 pM->v0,vt,vmax,start_v0,endVt

	//------减 速 段  设置 标志 ---------
	PathSaccFlagSet_Dec(&pM[saccStartIndex],&sacc1,saccCnt,start_S); // 加速  start_S  固定为 0
	yunCnt = cnt - saccCnt;		// 匀 速 点 的个 数
	//----- 匀 速 段 -----------
	if(bBreak)	yunCnt++;
	if(yunCnt)	// 有 匀 速 点
	{	PathFlagSet_Yund(pM,pSeg->v0,yunCnt,pSeg->TiDux.acc2); }// v0 匀 速, 因为 匀速 在 Dec 的前 面

}


//-------- Add, Dec -----------------
void CalSegPointVel_Seg_Add_Dec(CurveSeg *pSeg,kMotionCode *pM) // 山形, 计算 加速  段 seg 所有点速度 并做标志
{
	Saccprofile sacc1,sacc2;
	int i,cnt,bBreak;
	F32 sas,Sarcs1,Sarcs2;
	CurveSeg Seg1,Seg2;
	F32 ds,Syun;
	F32 start_S;
	F32 pmv0bak,pmvtbak;

	TiDuVar_vel UsedTiDu;


	//--add------pSeg->v0 < pSeg->vend , 否则 出错 --------------
	//if(pSeg->bUsed != 2)		ESTOP0;	// 双 加 减 速
	if(pSeg->vmax < STARTVEL)  	ESTOP0;	// 最大速度
	if(pSeg->vmax <= (max(pSeg->v0,pSeg->vend)))  ESTOP0;	// 与 端点速度 相等或 小于 则表示 出错

	//---------确定 Sacc,bBreak,saccCnt-----------------
	cnt = pSeg->endIndex - pSeg->startIndex +1;
	Sarcs1 = pSeg->TiDux.StartDistance; //  laser 从 尾 部 开始 。计算 Sacc 形状 , Sarcs 需用到
	Sarcs2 = pSeg->TiDux.EndDistance;	//  laser  都为 加速
	if((pSeg->Smax - Sarcs1 - Sarcs2) < 0.0)
	{
		ESTOP0;	printf(" SEG_2_ERROR ");// 出错
	}

	//----- 定 Seg1,Seg2 ----------
	bBreak = 0; 	// 先 设 在 不 同 点
	Syun = 0.0;
	sas = 0.0;
	Seg1 = Seg2 = *pSeg;
	for(i=0;i<cnt;i++)
	{
		sas += pM[i].Sxy;	//
		if(sas >= Sarcs1)   // 加 速 段 尾部是 点  i
		{
			if(pSeg->vmax < STARTVEL ) ESTOP0;
			ds = pSeg->Smax - sas;
			if(ds >= Sarcs2)  // s1,s2  不 在 同 一 点
			{
				//----- S1 为 单 加 速 ---两段 无 交汇------
				bBreak = 0;
				Seg1.Smax 		= sas;  // 两段 无 交汇
				Seg1.bUsed 		= 1;	//化为 单
				Seg1.endIndex 	= pSeg->startIndex + i;	//尾 点 序号
				Seg1.vend 		= pSeg->vmax;
				ReCalculateTiDu_A(Seg1.vmax,Seg1.v0,Seg1.vend,TiDu_Vt.acc1,TiDu_Vt.acc2,&UsedTiDu );
				GetAccMaxvByMint_limit_TiDu(Seg1.Smax,&UsedTiDu,&Seg1.TiDux ); // 计算首尾加减速 及 最大速度
				CalSegPointVel_Seg_Add(&Seg1,&pM[0]);
				//----- S2 为 单 减 速 ---------
				Seg2.Smax 		= pSeg->Smax - sas;
				Seg2.bUsed 		= 1; // 化为单
				Seg2.startIndex = pSeg->startIndex + i+1; // 起始 点序号
				Seg2.v0 		= pSeg->vmax;
				ReCalculateTiDu_A(Seg2.vmax,Seg2.v0,Seg2.vend,TiDu_Vt.acc1,TiDu_Vt.acc2,&UsedTiDu );
				//ESTOP0;
				GetAccMaxvByMint_limit_TiDu(Seg2.Smax,&UsedTiDu,&Seg2.TiDux ); // 计算首尾加减速 及 最大速度
				CalSegPointVel_Seg_Dec(&Seg2,&pM[i+1]);
				return;

			}else // S1,S2 在 相 同 点
			{
				F32 acc1,acc2,Sxy;

				Syun = pSeg->Smax - Sarcs1 - Sarcs2;
				bBreak = 1;	// 在 相 同 点
				//----- 两 段 交汇 --------------
				if(Syun < 50.0 ) // < 10ms 则 无 匀 速 段, 匀速 段 加 入到 端 点 点 速度 大的端
				{
					if(Sarcs1 > Sarcs2 )
					{
						Sarcs2 += Syun;
					}else
					{
						Sarcs1 += Syun;
					}
					Syun = 0.0;
					//----- v0==TiDu.StartVel, vend==TiDu.EndVel-----
					acc1  	= CalCulateAcc_Tacc(Sarcs1,pSeg->TiDux.maxVel,pSeg->TiDux.StartVel );
					acc2  	= CalCulateAcc_Tacc(Sarcs2,pSeg->TiDux.maxVel,pSeg->TiDux.EndVel );
					ReCalculateTiDu_A((*pSeg).vmax,(*pSeg).v0,(*pSeg).vend,acc1,acc2,&UsedTiDu );
					GetAccMaxvByMint_limit_TiDu((*pSeg).Smax,&UsedTiDu,&(*pSeg).TiDux ); // 计算首尾加减速 及 最大速度

				}else //  有 匀速 段
				{
					Syun = pSeg->Smax - Sarcs1 - Sarcs2;
				} // end >6ms

				//Sxy = GetSaccProfile(&sacc1,pSeg->v0,pSeg->vmax,(*pSeg).TiDux.acc1);	// laser 从 尾 部 开始 。计算 Sacc 形状 , Sarcs 需用到
				Sxy = GetTaccProfile(&sacc1,pSeg->v0,pSeg->vmax,(*pSeg).TiDux.acc1);	// laser 从 尾 部 开始 。计算 Sacc 形状 , Sarcs 需用到
				if(fabs(Sxy-Sarcs1) > 10.0)  ESTOP0;
				//Sxy = GetSaccProfile(&sacc2,pSeg->vend,pSeg->vmax,(*pSeg).TiDux.acc2);  //laser  都为 加速
				Sxy = GetTaccProfile(&sacc2,pSeg->vend,pSeg->vmax,(*pSeg).TiDux.acc2);  //laser  都为 加速
				if(fabs(Sxy-Sarcs2) > 10.0)  ESTOP0;
				break;
			}  // end sacc1,sacc2 在 同 点 重合
		} // end sas > sarcs1
	} // end for

	//------- sas 正向 i 点 总 长度，Syun 匀速 长度，---------------
	start_S = Sarcs1 - (sas - pM[i].Sxy); // 在 i 点 的 位置 , 是下 一sacc 的 起点, 含 匀 速点

	//-------- 根据 Sacc 设置 前 面 0~i 点 的  pM->v0,vt,vmax ---------
	SetpMxV0VtVmaxBySacc(&pM[0],&sacc1,i+1,0); // laser 0 表示 正 向 计算 pM->v0,vt,vmax,start_v0,endVt
	pmv0bak = pM[i].v0;  //若有 重合, 减 速度计算 时 会 覆盖 v0,start_v0. pM[i].start_v0 == pM[i].v0
	SetpMxV0VtVmaxBySacc(&pM[i],&sacc2,cnt-i,1); // laser 含 i 点， 1 表示 反 向 计算 pM->v0,vt,vmax,start_v0,endVt
	pmvtbak = pM[i].vt; // vt == vend 返向 计算时  vt,vend 会 覆盖
	// sacc1 i 点 縂  长 所 达到 的 速度  为 v0, sacc2 Sarcs2---- Syun,
	if(bBreak) { // 在 中间 段  重合 时 速度 计算， 该 段 有 加 匀 减 速 3 种
		F32 vend,v0;
		F32 Sxi_1 = sas - pM[i].Sxy;	// sacc1 有 i 点 前 距离
		F32 Sxi_2 = Sarcs2 - (pM[i].Sxy - start_S - Syun);
		v0 		= GetSaccVxbySx_Mix(&sacc1,Sxi_1); 	//laser  sacc1 加 速 到 i 点 首 的 速度
		if(fabs(v0-pmv0bak) > 50.0) ESTOP0;
		vend 	= GetSaccVxbySx_Mix(&sacc2,Sxi_2); //laser  sacc2 反向 加 速到 i 点 尾   的速度
		if(fabs(vend-pmvtbak) > 500.0) ESTOP0;
		v0 = pmv0bak; vend = pmvtbak;
		SetpMV0VtVmax(&pM[i],v0,vend,pSeg->vmax); //sacc1.vend 设置 中间 点 速度 。
	}

	//------加 速 段  设置 标志, 无 匀 速  ---------
	PathSaccFlagSet_Add(&pM[0],&sacc1,i+1,0.0); // 加速  start_S  固定为 0

	//------减 速 段  设置 标志 ---------
	PathSaccFlagSet_Dec(&pM[i],&sacc2,cnt-i,start_S); // 起点 start_S

	//-----  匀 速 段  只剩下 最中间  一段 -----------
	if(Syun != 0.0)
		PathFlagSet_Yund(&pM[i],pSeg->vmax,1,pSeg->TiDux.acc1); // 匀 速 在 中间, use Vmax

}


void CalPointVel_bySeg(kMotionCode *pM,CurveSeg *pSeg)	// 计算 加速  段 seg 所有点速度 并做标志
{
	//此时每段 TiDux,vmax 已与  TiDu_Vt，Smax 已适配好了。
	int i,j,cnt;

	for(i=0;i<MAXCURVENO;i++)
	{
		if(!pSeg[i].bUsed)	break;
		if(pSeg[i].bDel)	continue;

		//------- 开始 计算 ------------
		//pSeg[i].acc1 = min(GetMaxaccByVtV0_Limit(pSeg[i].v0,pSeg[i].vend),workacc);	 // 与 GetMaxAccBy8M_limit 合用
		if(pSeg[i].TiDux.bYun ) // (pSeg[i].TiDux.StartDistance <1.0 && pSeg[i].TiDux.EndDistance <1.0)	//匀速  (pSeg[i].TiDux.bYun)
		{
			if(pSeg[i].v0 != pSeg[i].vend ) ESTOP0;	// 出错
			for(j=pSeg[i].startIndex; j<= pSeg[i].endIndex; j++) // 设定 v0,vt,vmax
			{ pM[j].vmax = pM[j].v0 = pM[j].vt = pSeg[i].v0; }
			//---- 设 匀 速 特征 ，为运动准备 ------------
			cnt = pSeg[i].endIndex - pSeg[i].startIndex + 1;
			PathFlagSet_Yund(&pM[pSeg[i].startIndex],pSeg[i].vmax,cnt,pSeg[i].TiDux.acc1 ); // 匀速

		}else if(pSeg[i].TiDux.StartDistance >1.0 && pSeg[i].TiDux.EndDistance <1.0)	// 加速
		{
			CalSegPointVel_Seg_Add(&pSeg[i],&pM[pSeg[i].startIndex]);  // 加 速 段设置

		}else if(pSeg[i].TiDux.StartDistance <1.0 && pSeg[i].TiDux.EndDistance >1.0) 	// 减速
		{
			CalSegPointVel_Seg_Dec(&pSeg[i],&pM[pSeg[i].startIndex]);	// 减 速 段 设置

		}else {  // 山形
			CalSegPointVel_Seg_Add_Dec(&pSeg[i],&pM[pSeg[i].startIndex]);

		}

	}// end for
}


#define NOMUTIVEL 0
#define MUTIVEL  1


//------------------- 反向 计算  曲线 减速 速度 ----------------------
// 会 输出 最终点序号 sdecindex, 剩余 距离 Sdec_start, 已走距离 GoneSx ( 返回 FALSE 时才 正确 )
//int CalculatePathAddVel(F32 Sall,F32 v0,F32 vmax,F32 realAcc1,kMotionCode *pM,int maxIndex,int *psaddindex,F32 *pSadd_start,F32 *Ovmax,F32 *Saddrem,F32 Expand)
//int CalPathPointVel(F32 Saddx,F32 Sdecx,F32 Sall,F32 vstart,F32 vvmax,F32 * pvend,F32 realAcc,kMotionCode *pM,int cnt,int *obChg,int bXYMove) //int *psaddindex,F32 *pSadd_start,F32 *Ovmax,F32 *Saddrem,F32 Expand


void ClrpMbVelCtr(kMotionCode *pM,int len) // 清除 速度 标志
{
	int i;
	for(i=0;i<len;i++){ // 不� 首点
		pM[i].bVelCtr = 0;	// 所有速度 控制 清 0
	}
}


//void RaiseSpeed_14(kMotionCode *pM,int cnt,F32 vmax,F32 kk) // 提速 40%， 最大 vmax
//{
//	int i;
//	F32 vt,vvx,vx;
//	for(i=0;i<cnt-1;i++)  // 首 v0 ，尾 vt 不修改. 限 速 vmax
//	{
//		vt 	= min(pM[i].vt*kk,vmax);	// 以 vmax 盖顶 , 1.4 倍 pM->vt 值比较
//		vvx = max(pM[i].v0,vt); 		// 取 1.4 倍 后的 最大 端点速度
//		vx 	= max(pM[i].vmax,vvx);// 中间速度. 保证 最高速度 不小于 端点速度
//		vx 	= min(vx,vmax);		// 中间速度 不能高于 vmax
//		FillpMvt(&pM[i],vx,vt);	// 填充 到 pM.vmax,vt ,pM+1.v0 中
//	}
//	pM[i].vmax = max(pM[i].vmax,pM[i].v0);  // 保证 vmax 最大
//}

//int RisePathSegVel(kMotionCode *pp,int cnt,F32 Expand) //int *psaddindex,F32 *pSadd_start,F32 *Ovmax,F32 *Saddrem
//{
//	//--------------------
//	kMotionCode *pM;
//	CurveTz tz;	//曲线特征点
//	int len,nx;
//	int bEnd; //maxaddIndex;
//	//int i;
//	F32 v0,vend,vmax;
//
//
//	// ----------------
//	if(Expand != 1.0)	ESTOP0;
//
//	//------- 初始变量 -----
//	pM = pp;
//	v0 = pp[0].v0;
//	tz.bFind = 0;
//	len = cnt;
//	bEnd = 0;	//  最后一段 )
//
//	//----------------
//	do{
//
//		nx = GetCurveTz(pM,len,&tz,v0);//tz.bFind==3 不含尾, 4 含尾. 0--未找�. 找一段 add,dec路径, 结果放 tz 中. 找畲笾� vel //   寻找 终点速度 点及 终点速度
//		if(tz.bFind == 0 )	{ ESTOP0; return FUNCCALLERROR; }	// 出错 则 返回
//		if(tz.bFind == 9){	// 匀速
//			//ESTOP0;	// debug
//			if(tz.maxPvelindex != len)	{ ESTOP0; return FUNCCALLERROR; } // 未完 是匀速 则出错
//			//vmax = tz.maxPvel+1000.0;
//			//RaiseSpeed_14(pM,nx,vmax,1.4); //提升 40%, 最后点 vt 不改
//			return SUCCEED;
//		}
//		//------- 尾段 标志 ------------
//		bEnd = tz.bEnd;	// 尾段曲线 标志
//		if(bEnd){
//			if((len - nx) > 0) ESTOP0; //非 最后欢� 则出错
//		}
//		//----- 特征 距� 与 速度 v0 == pM->v0 或 vmax ------------
//		if(tz.v0 != v0)	ESTOP0;	// 起始速度不等  则 有错误
//		if(tz.bFind != 3) { ESTOP0;  } // 含半点则出错 , 只有 3 才正确 , 且不含  tz.minPvelindex 点, 4 含 tz.minPvelindex 半点
//		vmax = tz.maxPvel;		//  最大 速度
//		vend = tz.minPvel;
//
//		//----- 提升 20%, 最后点 vt 不改  ---------
//		RaiseSpeed_14(pM,nx,vmax,1.2); // 所有 点 提升 20%, 除最后点  与 最 高速� 点 vt 不改
//		//---- 为下一段准备 ---------------
//		len -= nx;
//		pM += nx;   //  尾点即是下一愕钠�  �
//		v0 = vend;	// 尾速度 换为 起点速度
//
//	}while(len>0);	// len
//
//	if(tz.bFind == 0) ESTOP0;	// 没计算 点 则 出错
//
//	return SUCCEED;
//}





void ClearSurveSeg(CurveSeg *pSeg,int cnt)
{
	int i;
	for(i=0;i<cnt;i++)
	{
		pSeg[i].bDel 	= 0;
		pSeg[i].bUsed 	= 0;
	}
}

void ClearSurveSegBlock()
{
	ClearSurveSeg(CurveSegTable,MAXCURVENO);
}


//void IniCurveSeg(CurveSeg *pSeg,kMotionCode *pM,int index,F32 v0 )
//{
//	if(v0 < STARTVEL)  ESTOP0;
//	if(pM[index].thisVt < STARTVEL)  ESTOP0;
//	if(pM[index].vt < STARTVEL)  ESTOP0;
//	pSeg[0].bUsed 		= 1;
//	pSeg[0].bDel 		= 0;
//	pSeg[0].endIndex 	= index;
//	pSeg[0].startIndex 	= index;
//	pSeg[0].v0 			= v0;
//	pSeg[0].vmax 		= pM[index].thisVt;
//	pSeg[0].vend		= pM[index].vt;
//	pSeg[0].Smax		= pM[index].Sxy;  // 含 Dz 的 距离
//	//pSeg[0].acc1		= acc1;
//}

void SetCurveSegEnd(CurveSeg *pSeg,int index1,int endindex,F32 v0,F32 vmax,F32 vend,F32 seg_S)
{
	if(v0 < MINVEL)  ESTOP0;
	if(vend < MINVEL)  ESTOP0;
	if(vmax < MINVEL)  ESTOP0;

	pSeg[0].bUsed 		= 1;
	pSeg[0].bDel 		= 0;
	pSeg[0].startIndex 	= index1;
	pSeg[0].endIndex 	= endindex;

	pSeg[0].v0 			= v0;
	pSeg[0].vmax 		= vmax;
	pSeg[0].vend		= vend;
	pSeg[0].Smax		= seg_S;  // 含 Dz 的 距离

}


void ArcSeg_preDeal(kMotionCode *pM,int cnt,F32 v0,F32 vmax,F32 vend) // 计算 vmax, 设标志 bVelCtr中，加速信息 acc,thisVt,r,bbi,v0,vt 单段 Seg速度 计算 。无速度计算
{
	// vt,thisVt,bbi;
	int i;
	pM[0].v0			= v0;
	for(i=0;i<cnt;i++)
	{
		pM[i].vmax 		= vmax;
		pM[i].vt		= vmax;	// 顶点速度
		pM[i].thisVt	= vmax;	//
		pM[i].bbi		= 0.0;
		pM[i].bVelCtr	= 0;
		pM[i].endVt		= vmax;
	}
	pM[cnt-1].endVt		= vend;
}





int CurveSpliteSeg_Raise(kMotionCode *pM,int cnt) // 根据 bbi（本顶点变化角） , 将 曲线 分 成 若干 段 加 减 速 段， 保存 在 CurveSegTable 中。
{  // 注： pM 从 第 1点 开始 ， 不 含 旋转 与 落 刀  点
	int i,j,endIndex,startIndex;
	F32 dbbi1,dbbi2;
	F32 v0,vend,Seg_S;
	F32 vmax,lastvt;
	//int bvmax = 0;

	//------- 准备 ----thisVt,Vt,（thisVt >= Vt)------------
	ClearSurveSegBlock();  // 分段 区 清 0
	//InibbiGradeTable(baseK);	// 初始化 分段表
	//IniCurveSeg
	endIndex = 0;
	startIndex = 0;
	i = 0;
	j = 0;// blastRise = bRise = 0;
	Seg_S 	= pM[i].Sxy;  // x,y,z 的 合成 距离
	v0 		= pM[i].thisVt; //STARTVEL; //TiDu_Vt.StartVel; // STARTVEL;
	vmax 	= pM[i].thisVt; // 向心 速
	vend 	= pM[i].vt;		// 顶点速
	lastvt 	= pM[i].vt;		// 顶点速

	//------分段，pM->vt,pM->thisVt ,bbi 为 已知条件 --------------------
	//(pM-1)->FunFlag |=  (1<<4); 	// 角度 尾段

	//------- vt/thisvt 比差 小于  10%  合并 ，--------------
	for(i=1;i<cnt;i++)
	{

		if(pM[i].thisVt < pM[i].vt) ESTOP0;	// 小于 则出错
		if(pM[i].FunFlag &(1<<4)) goto ContainPoint; 	// 角度 尾段, 转 含本点 分段， 有转角延迟

		//-------- 不含本点 --------------------
		//if(lastvt > pM[i].thisVt) 	dbbi1 = pM[i].thisVt/lastvt;  // <= 1.0
		//else						dbbi1 = lastvt/pM[i].thisVt;	// <= 1.0;
		//if(dbbi1 < 0.70 ) // < 70%  ,有过不去的坎，需  不含 i 点  分段， 不含i点
		dbbi1 = fabs(pM[i].thisVt - lastvt);
		if(dbbi1 > 100000.0)  //> 100k  需  不含 i 点  分段， 不含i点
		{  // 分段
			//ESTOP0;
			endIndex = i-1; //if(i != 0) endIndex = i-1; // 非 首 点 则 插入 尾段
			//------ fill endindex,Smax,vend ------
			if(vend > vmax) { ESTOP0; vend = vmax; }
			SetCurveSegEnd( &CurveSegTable[j],startIndex,endIndex,v0,vmax,vend,Seg_S);
			startIndex = endIndex+1;
			j++;
			//------ 为下一点准务 ----------
			v0 		= vend;
			vmax 	= pM[i].thisVt; // 向心 速
			vend 	= pM[i].vt;		// 顶点速
			lastvt 	= pM[i].vt;		// 判断 用
			Seg_S	= pM[i].Sxy;
			continue;
		}
		//------ i 点 速度 下降太快， 需含i点 分段 --------
		//dbbi2 = pM[i].vt/pM[i].thisVt;
		//if(dbbi2 < 0.70) // 比例大，速度速度下降太快 , 需含i点 分段
		dbbi2 = fabs(pM[i].thisVt - pM[i].vt);
		if(dbbi2 > 100000.0 || pM[i].bbi >0.2 ) //变化角 >12 度，或速度 变化值 > 100K
		{
ContainPoint:	//		 含本点
			//ESTOP0;
			endIndex = i; // 含本点
			vend = pM[i].vt;		// 顶点速度
			Seg_S += pM[i].Sxy;
			vmax = max(vmax,pM[i].thisVt); // 计算 合并后 的最高速度

			//------ fill endindex,Smax,vend ------
			if(vend > vmax) { ESTOP0; vend = vmax; }
			SetCurveSegEnd( &CurveSegTable[j],startIndex,endIndex,v0,vmax,vend,Seg_S);
			startIndex = endIndex+1;
			j++;
			//------ 为下一点准务 ----------
			v0 		= vend;
			vmax 	= pM[i+1].thisVt; 	// 向心 速
			vend 	= pM[i+1].vt;		// 顶点速
			lastvt 	= pM[i+1].vt;		// 判断 用
			Seg_S	= 0.0;
			continue;

		}else{  // 合并
			vmax 	= max(vmax,pM[i].thisVt); // 计算 合并后 的最高速度
			vend 	= pM[i].vt;		// 顶点速度
			lastvt 	= pM[i].vt;
			Seg_S 	+= pM[i].Sxy;
		}
	}
	//-------- 剩余的点组成段 ----------------
	//ESTOP0;
	if(startIndex < cnt)  // 组成段
	{
		SetCurveSegEnd( &CurveSegTable[j],startIndex,cnt-1,v0,vmax,vend,Seg_S);
		j++;
	}

	return j;
}


int IsAccStart(kMotionCode *pM) // 0---非 加/减, 1---Only add, 2---Only dec, 3---add and dec
{
	int bDec = 0;
	int bAdd = 0;
	int bFlag = 0;
	U16 velctr;

	//------------ Add ----------------
	velctr = pM[0].bVelCtr;
	if(GetBitValue(&velctr,SACC_ADD_BITNO) &&
	   GetBitValue(&velctr,ADD_HEAD_BITNO))	// 有 Sacc加速度起点
			bAdd = 1;
	if(GetBitValue(&velctr,TACC_ADD_BITNO) &&
	   GetBitValue(&velctr,ADD_HEAD_BITNO))	// 有 Tacc 加速有加速度起点
			bAdd = 1;
	//----- ------ Dec -----------------
	if(GetBitValue(&velctr,SACC_DEC_BITNO) &&
	   GetBitValue(&velctr,DEC_HEAD_BITNO) &&
	   !GetBitValue(&velctr,SACC_ADD_BITNO) &&
	   !GetBitValue(&velctr,TACC_ADD_BITNO) &&
	   !GetBitValue(&velctr,YUN_BITNO) )  // 有 减 速头， 无加速，无匀速
	{
		//ESTOP0;	//DEBUG
		bDec = 1;
	}
	if(GetBitValue(&velctr,TACC_DEC_BITNO) &&
	   GetBitValue(&velctr,DEC_HEAD_BITNO) &&
	   !GetBitValue(&velctr,SACC_ADD_BITNO) &&
	   !GetBitValue(&velctr,TACC_ADD_BITNO) &&
	   !GetBitValue(&velctr,YUN_BITNO) )  // 有 减 速头， 无加速
	{
		ESTOP0;	//DEBUG
		bDec = 1;
	}
	//------------合成 -----1--add, 2--dec, 3--add_dec ----------
	if(bAdd)  bFlag |= 0x01;
	if(bDec)  bFlag |= 0x02;
	return bFlag;
}

//void ReCalculateVel_Pause(kMotionCode *pM,int cnt,F32 workacc) // 根据 bbi , 将 曲线 分 成 若干 段 加 减 速 段， 保存 在 CurveSegTable 中。
//{  // 注： pM 从 第 1点 开始 ， 不 含 旋转 与 落 刀  点
//	int i,endIndex;
//	F32 v0,vend,Seg_S;
//	F32 vmax,vmax_last;
//	CurveSeg PauseCurveSeg[2];
//	int ret,bFinished;
//	F32 vvmax,vvend;
//	F32 acc1,acc2,Smax;
//
//
//	//ESTOP0;
//	//------- 准备 ------------
//	//bSaccTacc = 0;
//	ClearSurveSeg(PauseCurveSeg,2);
//	endIndex = 0;
//	i = 0;
//	Seg_S 	= pM[i].Sxy;  // x,y,z 的 合成 距离
//	v0 		= STARTVEL;
//	vmax 	= pM[i].vmax;
//	vend 	= pM[i].endVt ;
//	IniCurveSeg(&PauseCurveSeg[0],&pM[i],0,STARTVEL,workacc);	// 初始 pSeg
//	PauseCurveSeg[1].bUsed = 0;
//	bFinished = 0;
//	//------分段，pM->vt,pM->thisVt ,bbi 为 已知条件 --------------------
//	for(i=1;i<cnt;i++)
//	{
//		Seg_S += pM[i].Sxy;
//		vmax_last = vmax;
//		vmax = max(vmax,pM[i].vmax);
//
//		//-------- 超过 则 断开 ， 另起一段 ------------
//		ret = IsAccStart(&pM[i]);
//		if(ret) // 有 加减 速起点
//		{
//			vend = pM[i].start_v0;	// 起始速度  F32 GetSacc_Dec_Sdec(kMotionCode *pM)
//			Smax = Seg_S-pM[i].Sxy;
//			//---- 计算 能到 的速度 ----------------
//			ret = CalVmax_bySmax_Mix(v0,vmax_last,vend,workacc,Smax,&acc1,&acc2,&vvmax,&vvend); //laser 非 0 起速 计算 vmaxRET: 0--INC，1--DEC,2--YUN,3--INC_DEC
//			if(fabs(vend-vvend) > 10.0)  continue;	// 达到 vend ，需 继续  取点
//			//------ fill endindex,Smax,vend ------
//			bFinished = 1;
//			//Seg_S -= pM[i].Sxy;
//			endIndex = i-1;
//			SetCurveSegEnd( &PauseCurveSeg[0],endIndex,v0,vvmax,vend,Smax);
//			break;
//		}
//	}
//	//--------- 需 处理  曲线 段 ， 计算 最 大 速度 ， 定 尾 速度 ------------
//	if(!bFinished)	{ // 没有结尾 则 结尾
//		vend = STARTVEL+50;
//		ret = CalVmax_bySmax_Mix(v0,vmax,vend,workacc,Seg_S,&acc1,&acc2,&vvmax,&vvend); // laser 非 0 起速 计算 vmax RET: 0--INC，1--DEC,2--YUN,3--INC_DEC
//		SetCurveSegEnd( &PauseCurveSeg[0],cnt-1,v0,vvmax,vend,Seg_S);
//	}
//
//	//-------- pM->bVelCtr 清 0 -----------------
//	for(i= PauseCurveSeg[0].startIndex ;i<=PauseCurveSeg[0].endIndex;i++ )
//	{
//		pM[i].bVelCtr = 0;
//	}
//	if(ret == 3) 	PauseCurveSeg[0].bUsed = 2;	// 山形
//	else			PauseCurveSeg[0].bUsed = 1; // 加 、减、匀
//	PauseCurveSeg[1].bUsed = 0;
//	if(ret == 2)	PauseCurveSeg[0].vend = PauseCurveSeg[0].v0;
//	PauseCurveSeg[0].acc1 = acc1;
//	PauseCurveSeg[0].acc2 = acc2;
//	//------- 计算 速度 -----------
//	CalPointVel_bySeg(pM,&PauseCurveSeg[0],workacc);
//
//}
//TiDuVar_vel

//向心 rollvel，MachineRollVel， hpglvel, 顶速度 vt, 参数 MaxVel 合并到  vt 与 thisVt
void CalPathV0VmaxVt(kMotionCode *pM,int cnt,F32 maxVel) // 重新计算 Vt(顶点）,thisVt（向心），并将算好的 Vt,thisVt 移动位置 到 v0,vmax
{
	//F32 maxvel = (*pTiDu).maxVel;
	// v0,thisVt,MaxVel,vt,vend 合 并 到 pM->vt 中。v0,thisVt,MaxVel thisVt 合并到 thisVt 中。
	CalPathVt_thisVt(pM,cnt,maxVel); // 修改  thisvt（线中速度）, vt(顶点速）

	//----- 清除 --bVelCtr 标志 ， 为 计算 速度 准备 -------------
	ClrpMbVelCtr(pM,cnt);	// bVelCtr 清 0
	//----- 将  Vt-->nextV0; thisVt-->vmax ----------
	FilePathPointV0Vmax(pM,cnt); // 只修改 v0,vmax. 将 Vt,thisVt 移动位置 到 v0,vmax.

}


// 插入特征点 数据
//void InsertpTzData(CurveTz *pTz,int index,F32 vel,F32 sx,int bMax,int nFind) // 插入特征点 数据
//{
//	if(sx == 0.0)	ESTOP0;	// 出错
//	if(bMax){ // 大值 点
//		pTz->maxPvelindex 	= index;
//		pTz->maxPvel 		= vel;
//		pTz->maxPsx 		= sx;
//		pTz->maxFind		= nFind;
//	}else{	// 小值 点
//		pTz->minPvelindex 	= index;
//		pTz->minPvel 		= vel;
//		pTz->minPsx 		= sx;
//		pTz->minFind		= nFind;
//
//	}
//}

//void ChgpTzPsx(CurveTz *pTz,F32 sx,int bMax) // 插入特征点 数据
//{
//	if(sx == 0.0)	ESTOP0;	// 出错
//	if(bMax){ // 大值 点
//		pTz->maxPsx 		= sx;
//	}else{	// 小值 点
//		pTz->minPsx 		= sx;
//	}
//}

//int GetCurveTz_Filter(kMotionCode *pM,int cnt,CurveTz *pTz,F32 maxvel) // 祷刈钚∷俣� 序号, nMaxvelIndex 为 最大速度序号
//{
//	F32 sx;
//	int i;
//	F32 vmax,vmin;
//
//#define FILTERMINVEL 5000.0
//
//	// ---找最大值 vel,Sadd ----
//	if(cnt < 1) { ESTOP0; pTz->bFind = 0; return 0; } // bFind = 0 表示 未找到, 有错误。 祷� 0.0
//	//-----------------------------
//	pTz->bFind = 0;
//	pTz->bEnd = 0;
//	pTz->maxStart = 0;
//	//--------------------------
//	i = 0;
//	if(maxvel <= FILTERMINVEL) {	// 最大速度 小 于 3k 则另处理
//		// minVelDeal();	// 小速度处理 , 统一为 一段
//		return i;
//	}
//	// ---最 大速度 > 3k 滤波  -----
//	vmax = pM[0].vmax;
//	vmin = pM[0].vt;
//	sx = 0.0;
//	pTz->bFind = 1;
//	//------- vel,Sadd 找最大 vel -------
//	for(i=1;i<cnt;i++,pM++)	{// 找最大值 vel //   寻找 终点速度 点及 终点速度
//		vmax = max(vmax,pM->vmax);
//		if(i != (cnt-1)) {
//			vmin = min(vmin,pM->vt);
//			if(vmin <= FILTERMINVEL) break;
//		}else{
//			pTz->bEnd = 1;  // 最尾点
//		}
//		sx += pM->Sxy;
//	}
//	pTz->maxPvel = vmax;
//	pTz->minPvel = vmin;
//	pTz->minPvelindex = i;
//	pTz->minPsx = sx;
//	return i;
//}



//int GetCurveTz(kMotionCode *pM,int cnt,CurveTz *pTz,F32 v0) //  序号, nMaxvelIndex 为 最大速度序号
//{
//	F32 Sadd,Sdec,Syun,Sx;
//	F32 vel,vt;
//	int i,bFind;
//
//	// ---找最大值 vel,Sadd ----
//	if(cnt < 1) { ESTOP0; pTz->bFind = 0; return 0; } // bFind = 0 表示 凑业�, 有错误。 祷� 0.0
//	bFind = pTz->bFind; pTz->bFind = 0;
//	pTz->bEnd = 0;
//	// ----vel,Sadd 找最大 值 vel 之 pM -----
//	Syun = 0.0;
//	Sadd = 0.0;
//	if(bFind == 4)	{ // 含半点，出错。 检测 pM->vt 时退出 ,
//		ESTOP0; bFind = 2;  // 对比 pM->vt
//	}else { 		//  检测 pM->vmax 时退出.  本 点 pM 还未比较, 由 上个 ,
//		bFind = 1; // 对比 pM->vmax
//	}
//	vel = v0;
//	pTz->v0 = vel;
//	//------- vel,Sadd 找最大 vel -------
//	pTz->maxStart = 0;
//	for(i=0;i<cnt;i++,pM++)	{// 找最大值 vel //   寻找 终点速度 慵� 终点速度
//		if(vel < pM->vmax) pTz->maxStart = i;	// 最大值 vmax 的序号
//		if(bFind == 1) { // 与 pM->vmax 比较
//			if(vel > pM->vmax)  { bFind = 5; InsertpTzData(pTz,i,vel,Sadd,1,bFind);  break;} // 1大于则退出
//			bFind = 2;
//			Sadd += pM->Sxy*0.5;
//			if(vel == pM->vmax) Syun += pM->Sxy*0.5;
//			else 				Syun = pM->Sxy*0.5; // 不等时直接取  半�
//			vel = pM->vmax;
//		}
//		if(bFind == 2) {	// 与 pM->vt 比较
//			if(vel > pM->vt)	{ bFind = 6; InsertpTzData(pTz,i,vel,Sadd,1,bFind); break;} // 2
//			bFind = 1;
//			Sadd += pM->Sxy*0.5;
//			if(vel == pM->vmax) Syun += pM->Sxy*0.5;
//			else 				Syun = pM->Sxy*0.5;  // 不等时直接取  半长
//			vel = pM->vt;
//		}
//
//	}
//	//------找不到 最大 值的处理 ---------------
//	if(Sadd == 0.0)	{ ESTOP0; pTz->bFind = 0;  pTz->bEnd = 1;	return i;}// bFind = 0 表示 未找到, 出错
//	else { // 有 数据 点
//		if(bFind < 5)	{ // 匀速  . 未 找到 最大速, 以 9 表示 匀速
//		 	pTz->bEnd = 1; // 到尾
//			InsertpTzData(pTz,i,vel,Sadd,1,bFind); // 最大最小 为同一点
//			InsertpTzData(pTz,i,vel,Sadd,0,bFind);
//			if((pM-1)->vmax != (pM-1)->vt) ESTOP0;	// 速度不等 表示 有错�
//			if((pM-1)->vmax < pTz->v0)	ESTOP0;			// 俣仍诮� , 表示 有错误
//			pTz->bFind = 9; //未 找到 最大速, 以 9 表示 匀速
//			return i;
//		}else {
//			bFind -= 4;	// 化为 1,2
//		}
//	}
//	// ----vt,Sdec. 找最小值 vt 之 Curve ----
//	Sdec = 0.0;
//	vt = vel;
//	for(;i<cnt;i++,pM++)	// 找最小值 vt //   寻找 终点速度 点及 终点速度
//	{	// 找最 小 值 vel
//		if(bFind == 1) { // pM->vmax 冉
//			if(vt < pM->vmax)  { bFind = 3; break; }// 小于则退出 , 下次 3-->0, 表从头开始,
//			bFind = 2;
//			Sdec += pM->Sxy*0.5;
//			vt = pM->vmax;
//		}
//		if( bFind == 2)  { // pM->vt 比较, 含半点, 表示有错误
//			if(vt < pM->vt)	   { ESTOP0; bFind = 4; break; }// 下次时 , 4--> 1 , 表示 中间开始
//			bFind = 1;
//			Sdec += pM->Sxy*0.5;
//			vt = pM->vt;
//		}
//	}
//	//if(Sdec == 0.0) { ESTOP0; pTz->bFind = 0; return i;} // 无距�. 龃?
//	//else {	// 有距离
//	if( bFind < 3)	{ bFind = 3; pTz->bEnd = 1;}	// 未 结果, 但是最尾 则直接设 bFind = 3;
//	//}
//	//------ 保存 min------------
//	pTz->sx	= (Sadd + Sdec);
//	Sx = pTz->sx * 0.5;
//	Sdec += Syun;	// 后段需加入 匀速值
//	Sdec = min(Sx,Sdec);
//	InsertpTzData(pTz,i,vt,Sdec,0,bFind);
//
//	//----- 返回   --------
//	pTz->bFind		= bFind;
//
//	return i;
//}

//----------------------------------------------------------
void SetpMSaccFlag(Saccprofile *pSacc,Saccprofile *pSacc2,
				kMotionCode *pM,
				int bFirstSet,int bEndSet,int bYunSet,
				int firstFlag,int endFlag,int yunFlag,
				int firstStart,int endStart,int bYunStart,
				F32 start_S,F32 end_S,int bSacc)
{
// use bVelCtr flage for sacc: bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
		// bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
		// bit1---加速 sacc 0:无,1--有
		// bit2---  0--Sacc,	  1---Tacc. 加 bit9
		// bit3---匀 0:无 1:有
		// bit4---减 sacc 0:无,1--有
		// bit5--- 0--Sacc,    1---Tacc. 减  bit10
		// bit6--- 加 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit7--- 减 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit8--- 匀 1: 继续 , 0: 无
		// bit9----ADD_END_BITNO		9	//70--无意义,   1---Addend
		// bit10---DEC_END_BITNO		10	//8
		// bit11---STARTS_ZERO_BITNO  	11  //11 //0--首起点0, 1--- 首起点 Expand
		// bit12---NOCHK_RANGOVER		12  //12 不 检测 超 范围
		// bit13---SACC_TACC_MIX1		13	// SACC_TACC1 混合 SACC 加速 段
		// bit14---SACC_TACC_MIX2		14	// SACC_TACC2 混合 SACC 减速 段
		//	pM->acc 	= pSacc->acc;	// 保存 加速度
		//	pM->thisVt 	= pSacc->vt;	// dt_t 保存最高速度
		//	pM->endVt   = vendVt; //  加速 尾速度 , 匀速速度, 减速 起始速度, 最终为 本点尾速度
		//	pM->r 		= pSacc2->acc;	// 保存 尾 加速度
		//	pM->bbi		= pSacc2->vt;	// bbi 保存 尾 最高速度


	// Tacc 都是 bVelCtr = 0, 点首  点尾结束
	//------- 开启 总开关 ---------
	SetBit((U16 *)&pM->bVelCtr,BITSET_BITNO,1);	// 开启动总开关
	if(bSacc)	pM->FunFlag |= (1<<0);
	
	//-------- Sacc 段 --------------
	if(bSacc){	// Sacc
		//----- 加 速 首 sacc 设置 ---------
		if(bFirstSet){ // 加 速 设置
			SetBit((U16 *)&pM->bVelCtr,SACC_ADD_BITNO,firstFlag);	// 有 首 Sacc
			SetBit((U16 *)&pM->bVelCtr,ADD_HEAD_BITNO,firstStart);	// 设置起点
			//if(pSacc->bSaccTacc )	SetBit((U16 *)&pM->bVelCtr,SACC_TACC_MIX1,1);	// 设置 SaccTacc 标志

			// 起点需 要 sacc 4 要素 v0,acc,vmax,start_s, v0 已知, 不需要 重复保存
			if(firstStart){ // Sacc 加速 起点 需保 额外 参数
				if(!pSacc) { ESTOP0; return ; }	
				pM->acc 	= pSacc->acc;	// 保存 加速度
				pM->thisVt 	= pSacc->vend;	// dt_t 保存最高速度
				//if(pSacc->bSaccTacc )	pM->v0	= pSacc->Vmid1;	//
				if(start_S != 0.0) {  // 首 起点  非 0 开始
					SetBit((U16 *)&pM->bVelCtr,STARTS_ZERO_BITNO,1);	// 设置起点 位置 ， 放 Expand 中
				}
			}
		}
		//--------减 速 尾 Sacc 设置 ------------
		if(bEndSet){ //  减 速 设 置
			SetBit((U16 *)&pM->bVelCtr,SACC_DEC_BITNO,endFlag);	// 有 尾  Sacc
			SetBit((U16 *)&pM->bVelCtr,DEC_HEAD_BITNO,endStart);	// 设置起点
			// 起点需 要 sacc 4 要素 v0,acc,vmax,start_s, v0 已知, 不需要 重复保存
			if(pSacc2) {
				pM->r 		= pSacc2->acc;	// 保存 尾 加速度
				pM->bbi		= pSacc2->v0;	// 由于使用了加速形状做减速, 所以 使用 v0. bbi 保存 尾 最高速度
			}
			if(endStart){ // Sacc 减 速 起点 需保 额外 参数
				if(!pSacc2) { ESTOP0; return ; }	
				pM->r 		= pSacc2->acc;	// 保存 尾 加速度
				//pM->bbi		= pSacc2->v0;	// 由于使用了加速形状做减速, 所以 使用 v0. bbi 保存 尾 最高速度
				SetBit((U16 *)&pM->bVelCtr,STARTS_ZERO_BITNO,1);	// 设置起点 位， 放 Expand 中
			}
		}  
	}else{	//----- Tacc 或 匀 速 ------bit6 不需要 -----

		//----- 首 Tacc 设置 ---------
		if(bFirstSet){ // Tacc 加 速 设置
			SetBit((U16 *)&pM->bVelCtr,TACC_ADD_BITNO,1);	// Tacc 加速
			SetBit((U16 *)&pM->bVelCtr,ADD_HEAD_BITNO,firstStart);	// 设置起点
			if(firstStart){ // Tacc 加速 起点 需保 额外 参数
				if(!pSacc) { ESTOP0; return ; }	
				pM->acc 	= pSacc->acc;	// 保存 加速度
				pM->thisVt 	= pSacc->vt;	// dt_t 保存最高速度
				if(start_S != 0.0) {  // 首 起点  非 0 开始
					SetBit((U16 *)&pM->bVelCtr,STARTS_ZERO_BITNO,1);	// 设置起点 位置 ， 放 Expand 中
				}
			}	
		}

		//-------- 尾 Tacc 设置 ------------
		if(bEndSet){ // Tacc 减 速 设置
			SetBit((U16 *)&pM->bVelCtr,TACC_DEC_BITNO,1);	// Tacc 减速
			SetBit((U16 *)&pM->bVelCtr,DEC_HEAD_BITNO,endStart);	// 设置起点
			if(pSacc2) {
				pM->r 		= pSacc2->acc;	// 保存 尾 加速度
				pM->bbi		= pSacc2->v0;	// 由于使用了加速形状做减速, 所以 使用 v0. bbi 保存 尾 最高速度
			}
			if(endStart){ // Tacc 减 速 起点 需保 额外 参数
				if(!pSacc2) { ESTOP0; return ; }	
				pM->r 		= pSacc2->acc;	// 保存 尾 加速度
				//pM->bbi		= pSacc2->v0;	//  所以 使用 v0. bbi 保存 尾 最高速度
				SetBit((U16 *)&pM->bVelCtr,STARTS_ZERO_BITNO,1);	// 设置起点 位置 ， 放 Expand 中
			}
		}  
	}
	//------ 绝对  匀速 --------------
	if(bYunSet){	// 匀 Sacc
		SetBit((U16 *)&pM->bVelCtr,YUN_BITNO,yunFlag);	// 有 匀
		if(!GetBitValue((U16*)&pM->bVelCtr,SACC_ADD_BITNO) && !GetBitValue((U16*)&pM->bVelCtr,TACC_ADD_BITNO)) pM->start_v0 = pSacc2->vend;	// 无加 匀速值
		if(!GetBitValue((U16*)&pM->bVelCtr,SACC_DEC_BITNO) && !GetBitValue((U16*)&pM->bVelCtr,TACC_DEC_BITNO)) pM->endVt = pSacc2->vend;	// 无减 匀速值
	}

}


void PathSaccFlagSet(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart,int bDec,int bSacc,int bAccStart) // Sstart: 加速起点
{
	//---- 加速段 -----------
	int j;
	int bFirstSet,bEndSet,bYunSet;
	int firstFlag,endFlag,yunFlag;
	int firstStart,endStart,yunStart;
	//int bMutiVel;		// Tacc 用. 中间 速度 最高， 只取半距离 , 速度 vx 保存 thisVt 中， 非 endVt 中
	//F32 Sxy,v0,vt,acc,vx;
	//int Dbstep; // 双步 标志

// use bVelCtr flage for sacc: bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
		// bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
		// bit1---加  Sacc 	0:无,1--有
		// bit2---加  Tacc 	0:无,1--有 	 0--Sacc,	  1---Tacc. 加 bit9
		// bit3---匀 		0:无 1:有
		// bit4---减 Sacc 	0:无,1--有
		// bit5---减 Tacc. 	0--Sacc,    1---Tacc. 减  bit10
		// bit6--- 加 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit7--- 减 1:sacc 起点,  0:sacc继续, 无 bit1,2,3 时 无意义
		// bit8--- 匀 1: 继续 , 0: 无
		// bit9: 0---无意义,   1---Addend
		// bit10: 0--无意义,   1---Decend
		// bit11: 0--首起点0, 1--- 首起点 Expand
		//	pM->acc 	= pSacc->acc;	// 保存 加速度
		//	pM->thisVt 	= pSacc->vt;	// dt_t 保存最高速度
		//	pM->endVt   = vendVt; //  加速 尾速度 , 匀速速度, 减速 起始速度, 最终为 本点尾速度
		//	pM->r 		= pSacc2->acc;	// 保存 尾 加速度
		//	pM->bbi		= pSacc2->vt;	// bbi 保存 尾 最高速度


	//-----------------------
	if(cnt < 0)	{ ESTOP0; return; } 
	if(pSacc->acc > 1100000000.0)	{ ESTOP0;  pSacc->acc = 1100000000.0; }	// 出错

	//---- set ------flag----------
	firstFlag=endFlag=yunFlag=0;
	bFirstSet=bEndSet=bYunSet=0;
	if(bDec == INCVELOCITY)			{ bFirstSet = 1; firstFlag = 1;}	// 加 速
	else if(bDec == DECVELOCITY )	{ bEndSet = 1; endFlag = 1; }	// 减 速
	else							{ bYunSet = 1; yunFlag = 1;}	// 匀 速
	
	//注: 所有 Tacc 都是 bVelCtr = 0,  , 点尾结束
	//---- 首点 0 开始 -----------
	firstStart=endStart=yunStart=0;  // 继续
	if(bAccStart) { // 需 加速 起点 设置
		if(bDec == INCVELOCITY)			firstStart 	= 1; // 加 速  起点
		else if(bDec == DECVELOCITY )	endStart 	= 1; // 减 速  起点
		else							yunStart 	= 1; // 匀 速  起 点
	}
	//-------- Sacc  设置 首点 含 起点 ------------
	//if(bDec == DECVELOCITY)	SaccTaccNo = SACC_TACC_MIX2;  // Mix 加减 位设置
	//else					SaccTaccNo = SACC_TACC_MIX1;  // Mix 加减 位设置
	SetpMSaccFlag(	pSacc,pSacc,pM,
					bFirstSet,bEndSet,bYunSet,
					firstFlag,endFlag,yunFlag,
					firstStart,endStart,yunStart,
					Sstart,Sstart,bSacc);
	//if(pSacc->bSaccTacc)	SetBit((U16 *)&pM->bVelCtr,SaccTaccNo,1);	// 设置 SaccTacc 标志
	firstStart=endStart=yunStart=0;  // 清 除 起点 后 继续
	//------ 其余 点 , 1 开始 ---------
	for(j = 1;j<cnt ;j++){	// 设置 加速度标志
		//------------------------------
		SetpMSaccFlag(	pSacc,pSacc,&pM[j],
						bFirstSet,bEndSet,bYunSet,
						firstFlag,endFlag,yunFlag,
						firstStart,endStart,yunStart,
						0.0,0.0,bSacc);
		//if(pSacc->bSaccTacc )	SetBit((U16 *)&pM[j].bVelCtr,SaccTaccNo,1);	// 设置 SaccTacc 标志

	}
}

// Sacc 加 速 设置
void PathSaccFlagSet_Add(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart) // 首: Sstart: 加速起点
{
	PathSaccFlagSet(pM,pSacc,cnt,Sstart,INCVELOCITY,TACCMODE,ACCSTART);	// Sacc 加 速 设置 带 起点
	// Sacc 加速 结束  标志 设置
	if(cnt > 0) 	SetBit((U16 *)&pM[cnt-1].bVelCtr,ADD_END_BITNO,1);	// 加速结束 标志
	else			{ ESTOP0; SetBit((U16 *)&pM[0].bVelCtr,ADD_END_BITNO,1);}	// 加速结束 标志
}
// Sacc 减 速 设置
void PathSaccFlagSet_Dec(kMotionCode *pM,Saccprofile *pSacc,int cnt,F32 Sstart) // 使用加速形状 做减速 . 尾: Sstart: 加速起�
{
	PathSaccFlagSet(pM,pSacc,cnt,Sstart,DECVELOCITY,TACCMODE,ACCSTART); // Sacc 减 速 设置 带 起点
	// Sacc 减 速 结 速 标志 设置
	if(cnt > 0) 	SetBit((U16 *)&pM[cnt-1].bVelCtr,DEC_END_BITNO,1);			// 减 速结束 标志
	else			{ ESTOP0; SetBit((U16 *)&pM[0].bVelCtr,DEC_END_BITNO,1);}	// 减 速结束 标志
}

void PathFlagSet_Yund(kMotionCode *pM,F32 v0,int cnt,F32 acc) //bMutiVel 中间结束.  可能是 Tacc 加速度. 匀速 无 起点
{ // 不设 首 尾 点 速度, 防 冲突
	//int i;
	Saccprofile YundSacc;
	//YundSacc.bSaccTacc = 0;
	YundSacc.v0 	= v0;
	YundSacc.vend 	= v0;
	YundSacc.vt 	= v0;
	YundSacc.acc 	= acc;
	PathSaccFlagSet(pM,&YundSacc,cnt,0.0,YUNVELOCITY,TACCMODE,0); //
	//for( i = 1; i< cnt-1; i++) { pM[i].start_v0 = pMi].endVt = v0; } // 只设 中间 点 速度
}






int IspMbVelZero(kMotionCode *pM,int len) // 清除 速度 标志
{
	int i;
	for(i=0;i<len;i++){ // 不含 首点
		if(pM[i].bVelCtr == 0) return 1;	// 所有速度 控制 清 0
	}
	return 0;
}




F32 GetYunTaccMaxvel(F32 v0,F32 Acc,F32 sx,int bDec,F32 vt,F32 *oacc) //laser  取 Tacc 的 最大速度
{
	F32 _015Gacc,acc,vx;

	//if((v0 != vt) && fabs(v0 - vt) < 30.0)	{ return v0; }
	_015Gacc = 50.0/Precision * 2.0;	//0.5m/ss  Muti need *2
	acc = min(Acc,_015Gacc);
	vx = GetTaccVt(acc,sx,v0,bDec); //laser
	if(bDec == INCVELOCITY) 	vx = min(vx,vt); // 加速
	else						vx = max(vx,vt); // 减速
	*oacc = acc; //if(fabs(vx - v0) < 30.0) 	vx = v0;	// 加太少
	return vx;
}


//int SpeedShapeVerify(F32 v0,F32 vend,F32 vmax,F32 *Ovmax) // Ovmax 输出 v0,vend 的 最高速
//{	
//	return SpeedShapeVerify_B(v0,vend,vmax,Ovmax,0.2);	// 以 1.2 倍 端速度
//} 
 
#define LARGEMODE 1
#define SMALLMODE 0
//int CalculateMutiPointVmax(F32 Sadd,F32 Sdec,F32 v0,F32 vend,F32 vmax,F32 sall,F32 workacc,F32 *Ovmax,F32 *prealAcc1,F32 *prealAcc2,F32 *kx,int bXYmove,int b14kx)
//{
//	F32 vx,vt; //vadd,vdec,MaxVel;
//	F32 kkx;
//
//	//-----------------------------
//	if(b14kx)	kkx = 0.4; //
//	else		kkx = 0.2;
//	if(SpeedShapeVerify_B(v0,vend,vmax,&vt,kkx))  { *Ovmax = vt;	return FALSE; }//vt 两端点 最大速度  速度 形状 不 则返回 ， 此时 Ovmax 中是 v0,vend 的最大值
//
//	//-----------------------
//	vx = CalMaxVelByS_Muti(Sadd,Sdec,sall,workacc,vmax,v0,vend,bXYmove,kx,prealAcc1,prealAcc2,LARGEMODE); // 加 速 到 最大 kk, 减速 到 最小 kk
//	*prealAcc1 += 100.0; // 扩大, 防止 误
//	*prealAcc2 += 100.0; // 扩大, 防止 误
//	//------------------------------
//
//	*Ovmax = vx;
//	if(SpeedShapeVerify_B(v0,vend,vx,&vt,kkx))  { *Ovmax = vt;	return FALSE; }//vt 两端点 最大速度  速度 形状 不 则返回 ， 此时 Ovmax 中是 v0,vend 的最大值
//	return TRUE;
//}




F32 CalPathAccSx(kMotionCode *pM,int cnt) // 有含 dz 的 计算.  计算 加速度 的 长度 s
{	
	int i,bChk;
	F32 Sx,Smax;
	//F32 Sz;
		
	//----- --------
	// 正向 速度 vt 限止
	if(cnt < 1) ESTOP0;
	bChk = 0;
	Smax = Sx = 0.0;
	for(i=0;i<cnt;i++)	//   
	{	
		Sx += pM[i].Sxy;
		//------------------
		if(bChk){
			if(pM[i].vt < 5000.0) { // 清 0,  从头开始
				Smax = max(Smax,Sx);
				Sx = 0.0;
				bChk = 0;	
			}
		}
		if(pM[i].vt  > 15000.0)	bChk = 1;	// 大于 10k 之后才 设 检测 标志
	}

	Smax = max(Smax,Sx);
	if(Smax < 1.0) ESTOP0;
	return Smax;

}

//  带向心 加速限止
int CurveSpeedDealA_Muti(kMotionCodeQueue *pMQ ,int bLine,TiDuVar_vel *pTidu )  // 用到 bbi. bSacc==1. pM->v0 不 为 0  表 示 有  HPGL 或 角 度 限 速
{ 
//	F32 acc,rollacc,workacc,hpglacc;
//	F32 Driver_vel; //acctest,vtest;
//	F32 vel;
//	F32 MaxCurveAcc,MinCurveAcc,maxvel;
//	F32 realS,Smax;
	int SegCnt, cnt;
	kMotionCode *pM;
	int nRet = SUCCEED; //bChg;
//	F32 Expand;
//	int bNoZ,bYun = 0;
//	CPU_SR_ALLOC();

	//--------- pM->v0=hpglvel,pM->vt 顶点速度 ---------------------------------
	cnt = pMQ->MotionCodeNo-2;	// 除 旋转, 落刀 后的 运?点
	if(cnt == 1)  ESTOP0;
	pMQ->Expand = 1.0;		// 取 切割 模式 等级 Expand
	pMQ->bCompatible = 0;	// 非 兼容 方式
	pMQ->bLine = bLine;
	//rollacc = GetCutPrecisionRollacc();		//切 割 模 式 限 止 向 心 加 速 度, 不能设置

	//---------realS 为全长 ----计 算 驱 动 卡 允 许 的 最 大   度 ---- acc 的 是 v 合 / vxy 的 比 --------------------
	pM = &pMQ->pMotionCode[2];	// &pp[2];

	//------real_S已为 2 倍. real_S 限止 maxvel,workacc,  0.1s 加速限止, 使用 2molen 需 *2, realS 咽� 2 倍 -------
	// 大于 10k 才 计算 s 及 acc
	//Smax = CalPathAccSx(&pMQ->pMotionCode[2],pMQ->MotionCodeNo-2); // 计算 最大的 加减速速度 距离，最尾速度 < 5k
	//ESTOP0;
	//----向心 rollvel，MachineRollVel， hpglvel, 顶速度 vt, 参数 MaxVel 合并到  vt 与 thisVt----------
	// 每点 最少  1.25ms 的限止 ，修改 pM->vt,pM->thisVt,pM->vmax.
	CalPathV0VmaxVt(pM,cnt,pTidu->maxVel); // 重新计算 Vt(顶点）,thisVt（向心），并将算好的 Vt,thisVt 分别移动 到 v0,vmax

	//---use pM->vt,thisVt,bbi. 根据pM-> bbi , 将 曲线 分 成 若干 段 加 减 速 段， 保存 在 CurveSegTable 中。
	SegCnt = CurveSpliteSeg_Raise(pM,cnt);  // 曲线 根据 bbi 分 段， 速度 未与 TiDu_Vt.startVel,endVel 挂钩
	//ESTOP0;
	//---- 根据 Smax 计算 分 段 的 v0,vend,vmax ----------------
	CalSegV0Vend_bySxy(&CurveSegTable[0],SegCnt,pTidu); //根据 TiDu_Vt，Smax 计算 每一段的  vmax, TiDux


	//------- 计算 速度 -----------
	CalPointVel_bySeg(pM,&CurveSegTable[0]);


	return nRet;
}

//extern sHpglLine   HpglCurve1[50]; // 用 于 插 ? 最 少 ??现 80/4 = 20 点 ?线
//extern psHpglLine GetCurve1HeadAddress(void); //// 取拆分数荼存地址1 取空块的首地址
extern int GetCurve1MaxLen(void);
extern int GetQueueBlockEmptyLen(PHPGLLINECURVE m_pQ);
extern psHpglLine GetQueueBlockEmptyHeadID(PHPGLLINECURVE m_pQ); // 取 空 块 的 ?地 ?
extern psHpglLine GetQueueBlockZeroHeadID(PHPGLLINECURVE m_pQ); // 取 绝 对 首 地 址 ( 0 地 ?



//#define GLKYiZiPPs 200
//#define BKLYiZiPPs 80	// 0.5mm
#define YiZiPPs 200	// pps  1.2mm




//-------------------------------------------
//F32 GetRotateAngleFactor(F32 * pBladeWidth) // 取旋转角度因子
//{
//	F32 AngleFactor,BladeWidth;
//
//	BladeWidth = PreCut + PosCut; //刀宽, uints: mm
//	if(MachineModel == GLK_MACHINE)	// GLK , 么?
//	{
//		if(BladeWidth < 4.0)	// 小于5ms
//		{
//			BladeWidth = 4.0;
//			//PosCut = BladeWidth - PreCut;	//重算刀后?
//		}
//	}
//	else	//
//	{	
//		//if(!bANGLEADJUSTCtr)	return 0.0;	// 不 需 ?方 向 调 整, ExpandPara[107]
//		if(BladeWidth < 0.2)	return 0.0;	// 小于0.2mm
//		if(BladeWidth > 20.0)	BladeWidth = 20.0;	// 20mm 
//	}
//	//BladeWidth *= 0.8;	// 只取 4/5 的刀?计算, 剩下的 1/5 用于 静态刀智能或前刀锋处理 .
//	BladeWidth /= Precision;	// 化为 pps
//	*pBladeWidth = BladeWidth;	// 保 存 刀 宽
//	AngleFactor = PI/2.0/BladeWidth;	// 计 算 角 度 因
//	return AngleFactor; 
//}
// 取 线 宽 度 pps , 精 ?越 高 则 需 要 分 长 度 越 小.
//取最大转换误差 FtoINT(0.13/Precision);	//0.13mm pps 圆弧变换使用 gloable 全局
//F32 GetSpliteWidth()  // 拆分 长度。 取 拆 线 宽 度 pps , 误差值 pErrorLen --> pps
//{
//	//F32 MinSpliteLen,ErrorLen;	// 最 小 拆 分  度 , 及  拆 分 ?差 值
//	F32 SpliteWidth = PreCut + PosCut; //刀宽, uints: mm
//	//GetSpliteMinSpliteLenAndErrorLen(&MinSpliteLen, &ErrorLen);  //拆分 长度。 最小0.2mm 与 精 度 相
////	if(MachineModel == GLK_MACHINE)	// GLK , 裁床
////	{
////		if(SpliteWidth < 4.0) SpliteWidth = 4.0;	//4mm 小于4ms
////	}
////	else	// 其 � 机 型
//	{
//		if(SpliteWidth > 20.0)	SpliteWidth = 20.0;	// 20mm
//		if(SpliteWidth < 1.0)	SpliteWidth = 1.0;
//	}
//	{
//		SpliteWidth /= Precision;	// � pps
//	}
//	return SpliteWidth; // pps
//}

//------- 定 Absz 相 对 thispline 的 弧 度 ----------
F32 GetBladeStartAngle(psHpglLine thispline,F32 baseangle)  //lastBladeAngle 返 回 弧   Used Absz
{
	F32 angle0,dtangle0,BladeAngle;
	if(thispline->nCommandID == F_AA  ) //   圆
		angle0 = thispline->anglet- thispline->angle;	//thispline->Arcangle0;
	else
		angle0 = thispline->anglet;
	dtangle0 = GetMinDzA(FtoINT(angle0 * zFactor),baseangle); // pps. 以上次 刀方� 为起点
	//dtangle0 = GetMinDz(FtoINT(angle0 * zFactor));	// Absz 到 angle0 的pps, ?到 Absz	// 取  相 对 值 pps
	dtangle0 /= zFactor;				//   为 弧 度
	BladeAngle = angle0 - dtangle0; // 
	return BladeAngle;	// 返回 与 thispline 相啬 刀 初 始 方 向 , 用到 Absz
}

//void GetBladeStartPos(pCutter2DPos pp0,int bFile)  //  bFile 以文件系统座标为座标 ,需要去  , bFile=0表示不偏?
//{
//	F32 BladeAngle0;
//	//-----移 到   点 ---并 对 准 方 向(thisp定的 anglet) --
//#error " 需删除"	GetCurrentPPsCoordinate(pp0);	//以当前座标为起?,用到 Absx,Absy
//	BladeAngle0 = Absz/zFactor; // 偏心时需用到,   度 值
//	if(bFile)	// 去偏心?
//	{
//		//if(bEnCenterOffset || currentBladeNum == XIEDAO) 
//			PointAddCenterOffset_Rev(CurrentIndex,pp0 ,BladeAngle0);	 // ?原 ?心 计 算  // 计 算 偏 心 距
//	}
//} 

// 显示 用
void GetBladeStartPos_Absxy(pCutter2DPos pp0,int bFile)  // used Absz.  bFile 以文件系统晡晗�,需テ揭,去偏心 , bFile=0表示不去偏心
{
	//F32 BladeAngle0;
	//-----移 到 起 点 ---并 对 准  向(thisp定的 anglet) --
	pp0->LxPos = Absx;
	pp0->LyPos = Absy;
//	BladeAngle0 = Absz/zFactor; // 去刀氖毙栌? 弧 度 值
//	if(bFile)	// 去偏心值
//	{
//		PointAddCenterOffset_Rev(CurrentIndex,pp0 ,BladeAngle0);	 // 还 原 偏 心 计 算  // 计 算 偏 心 距
//	}
} 

//------计 算 anglet 相对 thispline 的 关 系  值 --------
F32 GetLineStartAngle(F32 anglet,psHpglLine thispline) // 计 ?anglet 相对 thispline 的 关 系  值
{
	//F32 ddz = GetMinDzA(zt,Absz);
	F32 angle0,dtangle0,BladeAngle;
	if(thispline->nCommandID == F_AA  ) // 圆 弧
		angle0 = thispline->anglet - thispline->angle;
	else
		angle0 = thispline->anglet;
	dtangle0 = GetMinDzA(FtoINT(angle0 * zFactor),FtoINT(anglet*zFactor));	//anglet 到 angle0 的 pps, 	//  相 ?值 pps
	dtangle0 /= zFactor;			//  化 为 弧 度
	BladeAngle = angle0 - dtangle0;  //
	return BladeAngle;	// 返回 thispline 相关的 ??始 ?向 , 用到 Absz

}



extern int	U8toInt16(U16 xx);


//void F_PFCorrectly_C(PHPGLLINECURVE m_pQ) //angle<0.0003则转为 F_PD, 有方向才有刀眼, 加入刀眼补偿量,  不符合条件的刀眼则化为PD 轮廓线
//{ //  2mm , 即 ExpandPara[117] 的值
//	psHpglLine thispline,tailpline;
//	F32 d50;
//	int bSecond = 0;
//	int bDir = GetbDir(Curve_pQ_GetEndID(m_pQ)->SpNum);	//
//
//
//	//-----------------------------------------
//	d50 = 7.0/Precision;	//	7mm pps
//	Curve_pQ_SetPos(CURVEHEAD,m_pQ); // 指 ?首 数 据
//	thispline = Curve_pQ_GetNextID(m_pQ); // ??据
//	thispline++;	// 起始点
//	tailpline = Curve_pQ_GetEndID(m_pQ); //取数据
//
	//-------- GLK 机型 PF 处理 --------
//	while(thispline <=tailpline)
//	{
//		if(thispline->nCommandID == F_PF)	// 刀 眼, 判 断 长 度
//		{
//			if(thispline->arcs > d50 || thispline == tailpline) //  太长 处沓 F_PD ,  本条长
//			{ // 线 太 长 或 线 尾 则 变 为 F_PD
//				thispline->nCommandID = F_PD;
//				thispline->angle = 0.0;	//angle 清  0
//				if(thispline == tailpline)	break;	// 线? 退出
//				ESTOP0;
//				if((thispline+1)->nCommandID == F_PF) { (thispline+1)->nCommandID = F_PD; (thispline+1)->angle = 0.0; }
//			}
//			else  // 非 线 尾, 不太长, 本 条 长 度 符 合 要 求
//			{
//				if(!bSecond) // 只判断第一点 PF. 上 次有 F_PF, 需判断第 2线 是 F_PF;
//				{ //第1次有 F_FP,
//					bSecond = 1;
//					if((thispline+1)->nCommandID != F_PF) // 第2 条 不是 F_PF
//					{
//						ESTOP0;
//						thispline->nCommandID = F_PD;
//						thispline->angle = 0.0;	//angle 清  0
//					}
//					else // 第2 条 是 F_PF
//					{
//						if((thispline+1)->arcs > d50) // 第 2 条 长 度 > 7mm, 不 符 合 要 求
//						{
//							ESTOP0;
//							thispline->nCommandID = F_PD;
//							(thispline+1)->nCommandID = F_PD;
//							thispline->angle = 0.0;	//angle 清  0
//							(thispline+1)->angle = 0.0;	//angle 清  0
//						}
//						else //第 2 条 长 度    合 要 求 ,  ExpandPara[117]
//						{
//							F32 anglet;
//							//F32 F_PFpps,dx,dy;
//							F32 anglex = GetDirectPointToPoint(&(thispline-1)->Pos,&(thispline+1)->Pos); // 水平角, 弧度
//							F32 dlen = GetDistance(&(thispline-1)->Pos,&(thispline+1)->Pos); // pps
//							if(dlen > (YiZiPPs) )  // F_PFpps 补偿值, 后还是 V 字刀眼, 一字刀
//							{ // 无平移 F_PFpps
//								anglex = GetLineStartAngle(anglex,thispline);	//水平角 anglex 换算成相对 thispline->anglet 的值
//								(thispline+1)->r = anglex;	//V 字刀眼 ，  PFangle , 以 angle  保存 刀眼 平线
//								// 设置 F_PFpps 的值
//								//F_PFpps = 1.0/Precision; // To pps
//								//GetOverdtPos(F_PFpps,anglex,&dx,&dy); //anglex 为 线 的 角 度, ?偏 移 量
//								// 终 点值
//								//(thispline+1)->Pos.LxPos -= dx;
//								//(thispline+1)->Pos.LyPos -= dy;
//								// anglet,dtangle
//								anglet = GetDirectPointToPoint(&thispline->Pos,&(thispline+1)->Pos); //计算 PF终止线的最终角 anglet
//								anglex = GetLineStartAngle(anglet,thispline);	// anglet 换算成相对  px->anglet 的 值
//								(thispline+1)->anglet = anglex; // V 字 右边 线 角
//								// 刀眼水平 距  第 2 点距离
//								(thispline+1)->arcs = GetDistance(&thispline->Pos,&(thispline+1)->Pos);
//								//if((thispline+2) <= tailpline)	// 刀眼后有线
//								//	(thispline+2)->arcs = GetDistance(&(thispline+1)->Pos,&(thispline+2)->Pos);
//
//								//thispline->nCommandID = F_PD; // 第一点 改为 PD ,第2点保持 PF
//								thispline->angle = 5.0; // 5.0 表 示 'V' 字刀眼
//								(thispline+1)->angle = 5.0;	// 5.0 表 示 'V' 字刀眼
//							}
//							else // 一字刀眼( 第 二点 ）
//							{
//								//终 点 , 不修改  修改 第一点
//								//ESTOP0;
//								//thispline->nCommandID = F_PD; // 第一点 改为 PD ,第2点保持 PF
//								thispline->angle = 0.0;
//								//------ 第 2 点 保持  PF ------
//								(thispline+1)->angle = 0.0;	// 1.0; 圆心角 需变为 0 	// 1.0 表示 '1' 字刀眼
//
//							}
//						}
//					}
//				}
//				else bSecond = 0; // 第 2 F_PF 已有则清 0
//			}
//		}
//		else
//		{
//			bSecond = 0;
//		}
//		thispline++;
//	}
//
//}

//F32 GetRemlenArcs(PHPGLLINECURVE m_pQ,int indexno) //取 剩 余 长 度
//{
//	int i;
//	F32 arcs = 0.0;
//	psHpglLine pEndx =	GetQueueBlockEndID(m_pQ); // 取数菸�
//	for(i=0;i<indexno;i++)
//	{
//		arcs += (pEndx-i)->arcs;
//	}
//	return arcs;
//}

//F32 GetRemlenArcs_A(PHPGLLINECURVE m_pQ,psHpglLine pStart,int indexno) //indexno 负时, arcs=0;	?剩 余 ?度
//{
//	int i;
//	//int _2len = maxpps/4;
//	F32 arcs = 0.0;
//	for(i=0;i<indexno;i++)
//	{
//		arcs += (pStart+i)->arcs; // 取累加长度
//	}
//	//if(arcs > _2len)	arcs -= _2len;
//	//else				arcs = 0.0;
//	return arcs;
//}
//
//
/* //------- 合 ?小 ?段 , 为 加 快 切 割 速 度 准 备 ------ 暂时不使用 , 怀疑导致数据变形----------------
int CombinShortLine(PHPGLLINECURVE m_pQ)  // F_AA,F_CA 不删 点 ,  用  函 时,
{
	int len;
	psHpglLine llpline,lastpline,thispline,nextpline,tailpline;
	int cnt;
	psHpglLine Curvepline;

	F32 d50,d02;
	F32 Sxy;
	F32 lastdtangle,nextdtangle;
	F32 dtangle;
	int blastCombin;	// 与 上 ?条 线 合 并
	F32 anglet; 
	int lasti,i,nexti;

	//-----------------------------------------
	//IniCurvePoint(m_pQ);
	len = Curve_pQ_GetQueueLen(m_pQ); // 长 度
	if(len < 7)  return len; //由3 改为 7
	cnt = len;
	d50 = 5.0/Precision;	//  5mm 改为 5 mm ,  pps
	d02 = GetCutPrecisionDs(); // 长 度 0.12mm , d02 一定不为 0
	 
	if(d02 <= 0.0) return len;	// 无 合 并
	Curve_pQ_SetPos(CURVEHEAD,m_pQ); //指 向 首 数 据
	thispline = Curve_pQ_GetNextID(m_pQ); // 数 据 椎�
	thispline++;	// 起始点 llpline
	pHpglCurve[0] = llpline = thispline;	// 起 �  llpline
	thispline++;	// lastpline
	lasti = 1;
	i = 2;
	nexti = 3;
	pHpglCurve[lasti] = lastpline = thispline; // lastpline
	thispline++;  // thispline
	pHpglCurve[i]   = thispline;  // thispline 
	pHpglCurve[nexti]	= nextpline = thispline + 1; // nextpline
	tailpline = Curve_pQ_GetEndID(m_pQ); //取数�
	while(thispline < tailpline) // 未 到 尾 , 涫?当 len <5 时会导陆涣?循环体
	{
		Sxy = thispline->arcs; 
		// F_PF 无合并,  圆弧 无 合 并 ,
		if(Sxy < d50 
		  && (thispline->nCommandID != F_AA && thispline->nCommandID != F_PF && thispline->nCommandID != F_CA && thispline->du == 0) 
		  &&((lastpline->nCommandID != F_AA && lastpline->nCommandID != F_PF && lastpline->nCommandID != F_CA && lastpline->du == 0)   
		  	 || (nextpline->nCommandID != F_AA && nextpline->nCommandID != F_PF && nextpline->nCommandID != F_CA && nextpline->du == 0)) 
		  )  // 小 于 5mm , 标 准: 30 度 = 0.5236, len = 0.2mm
		{   // 线段, 弧则出错.   长度达标,非圆强自?可以合?  // 上点为非 F_AA, F_PF ?下一点为 非 F_AA, F_PF .
			lastdtangle = fabs(thispline->anglet-lastpline->anglet);	//(thispline->dtangle);
			nextdtangle = fabs(nextpline->anglet-thispline->anglet);	//(nextpline->dtangle);
			
			//-------至少有2点满足合并条件 , F_AA,F_PF 奚镜�  ---------
			if(lastpline->nCommandID == F_PF 
				|| lastpline->nCommandID == F_AA 
				|| lastpline->nCommandID == F_CA
				|| lastpline->du != 0
				) //上点 不能 合并, 上点 或 下点 为  F_PF, 上点 du !=0 则 不参与 合�
			{
				blastCombin = 0; // 上点不能合并 , 只能喜下一点
			}  
			else if(nextpline->nCommandID == F_PF  
			   || nextpline->nCommandID == F_AA
			   || nextpline->nCommandID == F_CA
			   || nextpline->du != 0
			    ) // 下 合并, 上点 或 下点 为  F_PF
			{
				blastCombin = 1; // 下点不能合并 , 只能合并上
			}  
			else	// 两点都行则取
			{
				if(lastdtangle < nextdtangle) 	blastCombin = 1; // 上点夹角>下点夹角, 则可以 与 上 一 条 合
				else							blastCombin = 0; // 否虿豢梢�
			}

			//------------------------------------------------------
			dtangle = d02/Sxy;  //units: 弧 度,   d02 = 0.12mm
			if(blastCombin) // 下 点 不 能 合 并, 与 上 一 条 线 合 并
			{
				F32 sumlen = Sxy+lastpline->arcs;
				
				dtangle = dtangle*(sumlen/lastpline->arcs);  //units: 弧 度,   d02 = 0.12mm
				if(dtangle > 0.523)	dtangle = 0.523;	// 最大 30 度
				if(lastdtangle < dtangle ) // 且 夹 角 <d02 角 � 合 并, 为 圆 弧 则 出 错
				{ // 删除 last一 重算本线 arcs,anglet,dtangle , 移动, 指针减1
					F32 dx,dy; //  
					dx = thispline->Pos.LxPos - llpline->Pos.LxPos;
					dy = thispline->Pos.LyPos - llpline->Pos.LyPos;
					anglet = GetCutDirectionA(dx,dy,&thispline->arcs);	//计阈孪叱� arcs, 取线的较?anglet 为 弧度  , dx,dy = 0则出错
					dtangle = GetMindtangle(anglet - llpline->anglet); // 取最小差角
					thispline->anglet = llpline->anglet + dtangle;	// 计算 anglet 弧度 , 圆弧含圆心角
					//---- du 合并 ---
					lastpline->du += thispline->du;	
					thispline->du = lastpline->du;
					//---- 移 动 队 列 ----
					pHpglCurve[lasti] = (psHpglLine)0; // 境?lastpline;lastp数据体还在,但无指针指向它
					pHpglCurve[nexti] =  nextpline; // 保存 nexp (地址)
					//llpline = lastpline;  //  不能要, 因� lastp 被删, 只需要移被删点后的指针
					lastpline = thispline; // 贫� lastp,thisp,nextp.  llp未移 (合并后的线)
					thispline = nextpline; // 移动 thisp
					nextpline++; //贫?nextp
					lasti = i;
					i = nexti;
					nexti++;
					m_pQ->m_pEnd--; len--;// 总减1

					//-------- 需将 lastpline (合并的线) 移 llpline ----------
					if(thispline >= tailpline)	break;	// 离开 循环 体
					pHpglCurve[nexti] =  nextpline; // 保� nexp指针 (地址)
					llpline = lastpline;
					lastpline = thispline;
					thispline = nextpline;
					nextpline++; //移动 nextp
					lasti = i;
					i = nexti;
					nexti++;  // 移动对应的序号
					continue;  // 指 针 不  要 移 动
				}
			}
			else // 与 下 一 条 线 合
			{
				F32 sumlen = Sxy+nextpline->arcs;
			
				dtangle = dtangle*(sumlen/nextpline->arcs);  //units: 弧 度,   d02 = 0.12mm
				if(dtangle > 0.523)	dtangle = 0.523;	// 最大 30 度
				if(nextdtangle < dtangle ) //夹角<30 度, 且夹角<d02角� 合 并
				{ //删除this点,重算下一?arcs,anglet,dtangle ,   移动, 指针减1
					F32 dx,dy; //  
					dx = nextpline->Pos.LxPos - lastpline->Pos.LxPos;
					dy = nextpline->Pos.LyPos - lastpline->Pos.LyPos;
					anglet = GetCutDirectionA(dx,dy,&nextpline->arcs);	//计阈孪叱?arcs, 取线的较?anglet 为 弧度  , dx,dy = 0则龃?
					dtangle = GetMindtangle(anglet - lastpline->anglet); // 取最小差角
					nextpline->anglet = lastpline->anglet + dtangle;	// 计算 anglet 弧度 , 圆弧含圆慕?
					//---- du 合并 ---
					thispline->du += nextpline->du;	
					nextpline->du = thispline->du;

					//----- 移 动 队 列 --------
					pHpglCurve[i] = (psHpglLine)0; // 删除 thispline; thisp数据体乖?但无指针指向它
					pHpglCurve[nexti] =  nextpline; // 保存 nexp指针 (刂?
					//llpline = lastpline;  //  不能要, 蛭� thisp 被删, 只需要移被删点后的指?
					//lastpline = thispline; // 不能要, 因为 thisp被删 , 恍枰票簧镜愫蟮闹刚?
					thispline = nextpline; // 移动 thisp,nextp.  llp,lastp 不移, (合并后的线)
					nextpline++;
					i = nexti;
					nexti++;
					//pHpglCurve[nexti++] = nextpline++;
					m_pQ->m_pEnd--; len--;//  长度 减 1
					//-------- 需将 thispline (合并后的线) 移到 llpline , 移 2 次 ----------
					// 第 1 次
					if(thispline >= tailpline)	break;	// 离开 循环 ?
					pHpglCurve[nexti] =  nextpline; // ?nexp指?(地址)
					llpline = lastpline;
					lastpline = thispline;
					thispline = nextpline;
					nextpline++; //移动 nextp
					lasti = i;
					i = nexti;
					nexti++;  // 移动对应的序号
					// 第 2 次
					if(thispline >= tailpline)	break;	// 离开 循环 体
					pHpglCurve[nexti] =  nextpline; // 保� nexp指针 (地址)
					llpline = lastpline;
					lastpline = thispline;
					thispline = nextpline;
					nextpline++; //移动 nextp
					lasti = i;
					i = nexti;
					nexti++;  // 移动对应的序号
					continue;   // 指 针 不 ?要 移 动
				}
			}
		}
		//--------------无合并------------------------
		pHpglCurve[nexti] =  nextpline; // 存 nexp指针 (地址)
		llpline = lastpline;
		lastpline = thispline;
		thispline = nextpline;
		nextpline++; //移动 nextp
		lasti = i;
		i = nexti;
		nexti++;  // 移杂Φ男蚝?
	}
	// 删 除  据 实
	cnt = i+1; //  注: 赋值?cnt ? i+1; 否则错
	for(i=0;i<cnt;i++) // 找
	{
		if(pHpglCurve[i] == (psHpglLine)0) break;  
	}
	Curvepline = pHpglCurve[i-1] + 1; // Curvepline 指蛟恿�
	while(i<cnt)
	{
		thispline = pHpglCurve[i++];
		if(thispline != (psHpglLine)0)  // 转 移
		{
			*Curvepline = *thispline; // 
			Curvepline++;
		}
	}


	return len;
}
*/
/*
//------- 合 并 小 线 段 , 为 加 快 切 割 速 度 准 备 ------ 暂时不使用 , 怀疑贾率荼湫?---------------
int CombinShortLine_Quick(PHPGLLINECURVE m_pQ)  // F_AA 不删 ?
{
	int len, cnt;
	F32 bbi;

	//-----------------------------------------
	len = Curve_pQ_GetQueueLen(m_pQ); // 长 度
	if(len < 8)  return len; // 8 

	cnt = CombinShortLine(m_pQ);

	//---- 第 2 次合 并 ---------
	if(cnt < 8)  return cnt;
	bbi = cnt;	bbi /= len;	//(F32)cnt/(F32)len;
	if(bbi < 0.8)
		cnt = CombinShortLine(m_pQ);

	return cnt;

}
*/

//------------ 点 到 点 角 度 -------------
F32 GetDirectPointToPoint(const Cutter2DPos *p0,const Cutter2DPos *p1) // 弧 度
{
	F32 anglet;
	F32 px,py,sxy;

	px = p1->LxPos - p0->LxPos ;
	py = p1->LyPos - p0->LyPos ;
	if(px == 0.0 && py == 0.0) 	anglet = 0.0;	//同一点
	else						anglet = GetCutDirectionA(px,py,&sxy);  //弧度 if px,py==0 then error
	return anglet;
}


//------  径 负 过 切 量 的 ? ,  已 加入 圆 弧 分 析 --------------
//int PathNegOverCut(PHPGLLINECURVE m_pQ) // 已被?F_CA.  负 过 切, 以加入 圆 弧 分 析, 否 则 出 错
//{
//	int len;
//	psHpglLine thispline,firstpline,llpline,endpline,headpline;
//	F32 zLen;
//	//-------------new var----------------
//	Cutter2DPos p0;
//	//----------------------------------------
//	F32 DownOverCutPPs;
//	F32 UpOverCutPPs;
////	BOOL bChongHe;	//首尾重合标志
//	F32 Sxy,Sall;
//	F32 arcs;
//	int i;
//	//------ 圆 弧 新 加 -----------
//	ArcPos arc;
//	//-----------------
//
//	//-----------------------------------------
//	len = Curve_pQ_GetQueueLen(m_pQ); // 长 ?
//	if(len < 2)  return len;
//	Curve_pQ_SetPos(CURVEHEAD,m_pQ); // 指 向 首 数 据
//	headpline = firstpline = Curve_pQ_GetNextID(m_pQ); // 取 据  起
//	thispline = Curve_pQ_GetNextID(m_pQ); // 首 线 的 终 点  取 据  //取数据
//	p0 = firstpline->Pos;//
//
//	//-----------是 否 首 尾 重 合, 重   则 无 过 切  --------------------
//	llpline = Curve_pQ_GetEndID(m_pQ); //  GetQueueBlockEndID
////	bChongHe = IsTailSameLine(llpline,firstpline,thispline); // 有 F_CA 则不重合
////	if(bChongHe)	return len;  // remed 2019.6.3  重 合 时, 不 需 要 负 过 切
////	bChongHe = FALSE;	//
//	//------负 落 刀 过 切 量, 无 抬 落 ?负 过 切 量 则  ----------
//	DownOverCutPPs = GetDownOverCutPPs(1);	// 落
//	UpOverCutPPs = GetDownOverCutPPs(0);	// У量
////	if(firstpline->nCommandID == F_PF) 	DownOverCutPPs = 0.0 ; // 刀 眼 无 落 刀 补 偿
////	if(llpline->nCommandID == F_PF) 	UpOverCutPPs = 0.0 ; 	// 刀 眼 无 抬 刀 补 偿
//	if(DownOverCutPPs > 0.0) 	DownOverCutPPs = 0.0;
//	if(UpOverCutPPs > 0.0)	 UpOverCutPPs = 0.0;
//	DownOverCutPPs = fabs(DownOverCutPPs);
//	UpOverCutPPs = fabs(UpOverCutPPs);
//	if(DownOverCutPPs < 20.0) 	DownOverCutPPs = 0.0;  // 小于 20 pls , 不补
//	if(UpOverCutPPs < 20.0)	 	UpOverCutPPs = 0.0;		// 小于 20 pls , 不补
//	Sall = DownOverCutPPs + UpOverCutPPs;
//	if(Sall == 0.0) return len;		// 抬 落 刀 无 负 过 切    , 无 ?切 量
//	if(!lastbNoUpOverCut)  // 抬刀 过切量. 已У? if(CurrentDownGrade != 2 )   // 已落刀则无 落刀 补偿, 若是GLK  , 未 ?刀  ,
//	{
//		//if(thispline->nCommandID == F_CA) DownOverCutPPs = 0.0;	// 首点是 F_CA;
//		if( DownOverCutPPs > 0.0) 	// 落 刀 补
//		{
//			zLen = 0.0;	// 调度值不能 删除
//			Sxy = 0.0;
//			//------- 根 据 ?线 距  寻 找 目 标 点 (2015.1.8 修改, 以前为 直线距离)-------------
//			for(i= 1;i<len; i++)  // 裁 刀 需 重 新 计 算 两 点 距 离 ,  以 前 为 直 线 距 离
//			{
//				//if(thispline->nCommandID == F_CA){ if(Sxy>10.0 ) DownOverCutPPs=Sxy-10.0; else DownOverCutPPs=Sxy-1; 	break;} // F_CA 不许刀 切入(负补偿), 修改 补偿长度
//				Sxy += thispline->arcs;
//				if(i != len-1)	zLen += thispline->du; //  高度
//				if(Sxy > DownOverCutPPs) break;
//				thispline++;	// = Curve_pQ_GetNextID(m_pQ); // 首 线 的 终 点 取 ?据  ?标 点 // 取 数 据
//			}
//			//--------- 重 新 计 算 起 点 --------------------
//			if(Sxy <= DownOverCutPPs)	// 总 长 不 够 长, 取为 10---0.25mm , 取 最 大 距 离
//			{
//				firstpline = llpline-1;
//				llpline->arcs = 10;	// 改为 10 , 需重新计算起点
//				if(llpline->nCommandID == F_AA )	llpline->nCommandID = F_PD;	//  不能做圆弧 // 圆弧 需计算圆�
//				// 直 线 , 重  算 起 点
//				GetOverdtPos(llpline->arcs,llpline->anglet,&p0.LxPos,&p0.LyPos); //取 偏 移 量
//				firstpline->Pos.LxPos = llpline->Pos.LxPos - p0.LxPos;
//				firstpline->Pos.LyPos = llpline->Pos.LyPos - p0.LyPos;
//				llpline->du += zLen;
//				//firstpline->dtangle = 0.0;
//				//firstpline->anglet = llpline->anglet;	// 嵌炔槐?
//				m_pQ->m_pHead = m_pQ->m_pEnd - 2;	// 两点
//				goto PathNegOverCut_end;	// 转 出 口
//			}
// 			else	// 够 长	计 算 起 点		,F_CA 一定到此, 因为 修改 DownOverCutPPs 长度,
//	 		{
//				F32 dlen = thispline->arcs; // 圆 弧 用
//				int bArc = 0; // 圆 ?用
//
//	 			arcs = Sxy - DownOverCutPPs;
//				//------- 保存 切断后的 arcs,zLen 到 thispline, 方向 不变, 若不能 AA, 则转为 PD ----------
//				firstpline = thispline - 1; //
//				thispline->arcs = arcs;  // 保 存 � 离 需 重 新 计 算 起 点
//				if(thispline == llpline)
//					thispline->du += zLen;	// 最后一段 需加入 本身高度
//				else
//					thispline->du = zLen;
////				if(thispline->nCommandID == F_CA)
////					printf("F_CA Neg_over err! ");  // F_CA 处理 龃?
//				if(thispline->nCommandID == F_AA  )	// 圆 � 需 计 算 圆 ,
//				{
//					bArc = CalculateArc(&firstpline->Pos,&thispline->Pos,thispline->angle,&arc); // pps
//					if(!bArc)	thispline->nCommandID = F_PD;	//
//				}
//				//---------- 计 算 起 点, 圆 弧 / 线 段  到 firstpline -------------------
//				if(bArc)  // 圆 弧 只 需 重 新 � 算 � 点 Pos, Arcangle0,angle ;  anglet, dtangle,arcs 已算好
//				{
//
//					firstpline->anglet = thispline->anglet;
//					//	计 算 补 偿  圆 弧 起 点 准 ?
//					dlen = arcs - dlen ; // dlen 为 缩 进 量 , dlen 中 ??弧 � 本 来 长
//					if(arc.angle > 0.0) dlen = -dlen;
//					ArcAddCutOver(&arc,dlen,1);	//根据dlen计算 圆心? 起始角, dlen为负, 弧缩小,  + 最终角  落读�
//					// 圆 弧 起 点
//					firstpline->Pos.LxPos = FtoINT(arc.bi 	  + arc.x0);		// bi 为 圆 心 X
//					firstpline->Pos.LyPos = FtoINT(arc.Expand + arc.y0);	// Expand为圆心 Y
//					// 圆 心 角
//					thispline->angle = arc.angle;
//					// 起 始 角
//					//thispline->Arcangle0 = thispline->anglet - angle;  // 保证角度统一
//				}
//				else // 直线 , 只 需 重 新 计 算 首 点 Pos ;  anglet, dtangle
//				{
//					GetOverdtPos(arcs,thispline->anglet,&p0.LxPos,&p0.LyPos); //取 位 移 量
//					firstpline->Pos.LxPos = thispline->Pos.LxPos - p0.LxPos;
//					firstpline->Pos.LyPos = thispline->Pos.LyPos - p0.LyPos;
//				}
//				//---------若不在首点切 断, 则 需 增 加 方向点 , 长 15pps 带方向 ----
//				if(i != 1){ // thisp( nCommandID=F_PD,arcs,anglet ), firstp(pos,anglet)
//					F32 dx,dy,anglet;
//					//------ 准备 -------
//					i--;
//					thispline = firstpline;
//					firstpline--;
//					thispline->nCommandID = F_PD;
//					//------ 长度 ------------
//					arcs = 20.0;	// pps
//					thispline->arcs = arcs; // 15pps
//					//---- 计算 角度 anglet----------
//					dx =  thispline->Pos.LxPos - headpline->Pos.LxPos ;
//					dy =  thispline->Pos.LyPos - headpline->Pos.LyPos ;
//					anglet = GetCutDirectionA(dx,dy,0);
//					anglet = SynpLineAngle(thispline+1,anglet,NEXTPLINE);	//同步下一条线� 角度, 保证 差角 <= PI
//					thispline->anglet = anglet;
//					//--- 计算 firstpline 的 pos 点 -------
//					GetOverdtPos(arcs,thispline->anglet,&p0.LxPos,&p0.LyPos); //取 位 移 量
//					firstpline->Pos.LxPos = thispline->Pos.LxPos - p0.LxPos;
//					firstpline->Pos.LyPos = thispline->Pos.LyPos - p0.LyPos;
//					firstpline->anglet = anglet;	// 不用也可以
//				//--------- 移 动 队 列 ---可以不移,只移指针 , 2015.1.7 wuy 说明 -----------
//					m_pQ->m_pHead += i;	// 够长	计 算 起 点	后 需 移动指针, 指向数据首
//				}
//			}
//		}
//	}
//	//----------- 抬 刀 过 切 量 ----------
//	len = Curve_pQ_GetQueueLen(m_pQ); 	//长度
//	Curve_pQ_SetPos(CURVEHEAD,m_pQ); // 指 向 首 数 据
//	firstpline = Curve_pQ_GetNextID(m_pQ); // 取 首 点 地 ?
//	Curve_pQ_SetPos(CURVEEND,m_pQ); 	//指向尾数据
//	thispline = Curve_pQ_GetPreID(m_pQ); //去 掉 空 数 据
//	thispline = Curve_pQ_GetPreID(m_pQ); //尾 数 据
//	llpline = thispline; 				// 是 否 移 动 ?断
//	endpline = thispline;				// 保存阒刚�
//	if(UpOverCutPPs > 0.0 && !bNoUpOverCut )		//PathNegOverCut  抬 刀 负 补 偿
//	{
//		int bArc = 0;
//		//---------  根 据 曲 线 距 离 补偿 点 --GLK 才有可能首尾重合 ------
//		Sxy = 0.0;
//		zLen = 0.0;
//		for(i= 1;i<len; i++) // thispline 指向尾 , len 表示 点数
//		{
//			//if(thispline->nCommandID == F_CA){ if(Sxy>10.0 ) UpOverCutPPs=Sxy-10.0; else UpOverCutPPs=Sxy-1; 	break;} // F_CA 不许刀 切入(负补偿), 修改 补偿长度
//			Sxy += thispline->arcs;
//			if(i != len-1)	zLen += thispline->du;	// 最首悴患� 入 du
//			if(Sxy > (UpOverCutPPs+10)) break;
//			thispline--; // 首线的终点 取数据  //取数据
//		}
//		//-------- 化------------
//		if(Sxy <= UpOverCutPPs || (len == i) ) // 不  或 线 首, 以 线 段 方 式 计 算 终 点 , 尾 数 据 , 直 ?段
//		{
//			thispline = firstpline+1;
//			if(Sxy <= UpOverCutPPs)			{arcs = 10.0;  thispline->nCommandID = F_PD;} //不 够 长 则取 为 10 , 改为非圆弧
//			else							arcs = Sxy - UpOverCutPPs; 	// 够 长, 但 只 有 一 点
//			thispline->du += zLen;	// 加入 高度 值
//			m_pQ->m_pEnd = m_pQ->m_pHead + 2;  // 只一点
//		}
//		else // F_CA 一定从这  否则出错, 够 长	计 算 终 点	后 需 移动刚
//		{
//			arcs = Sxy - UpOverCutPPs;
//			m_pQ->m_pEnd -= (i-1);
//		}
//		//-------- 从尾部删点, 计 � 终 ?, 分 圆 弧 � 线 � ----------------
//		if(thispline == (firstpline+1))
//			thispline->du += zLen;	// 首点 需加入 本身高度
//		else						// 非首点
//			thispline->du = zLen;
//		//------------------------------------
////		if(thispline->nCommandID == F_CA)
////			printf("F_CA Neg_over err! ");  // F_CA 处理 出错
//		if(thispline->nCommandID == F_AA)	// 圆弧 需计算圆弧
//		{
//			bArc = CalculateArc(&(thispline-1)->Pos,&thispline->Pos,thispline->angle,&arc); // pps
//			if(!bArc)	thispline->nCommandID = F_PD;	//  不 能 做 ?
//		}
//		//--------- 计 算 终 点,  指 � m_pEnd 已计算好 --------------
//		if(bArc) //  的 终 点
//		{
//			//F64 angle = thispline->angle;  // 圆弧用
//			F32 dlen = arcs - thispline->arcs; // 不用 dlen 为 缩进量
//			F32 Arcangle0 = thispline->anglet - thispline->angle;
//
//			if(fabs(arc.anglet - arc.angle0 - thispline->angle) > 0.001) ESTOP0;	// 出�
//			thispline->arcs = arcs;  // 保
//			if(arc.angle > 0.0) dlen = -dlen; // +v-  -v+
//			ArcAddCutOver(&arc,dlen,0);	//dlen为,  , 改变圆心角 + 最  抬刀量
//			// 圆 弧 终 点
//			thispline->Pos.LxPos = FtoINT(arc.bi 	 + arc.xe);		// bi为 圆心 X
//			thispline->Pos.LyPos = FtoINT(arc.Expand + arc.ye);	// Expand为圆心 Y
//			// 圆 心 角
//			thispline->angle = arc.angle;
//			// 终 止 角
//			thispline->anglet = Arcangle0 + arc.angle;  // 保证角度统一
//			// ?化 角
//			//thispline->dtangle = thispline->anglet - lastanglet;
//		}
//		else	// 线 段 的 终 点
//		{
//			thispline->arcs = arcs;  // 保 存 距 离
//			GetOverdtPos(arcs,thispline->anglet,&p0.LxPos,&p0.LyPos); //取偏移量
//			thispline->Pos.LxPos = (thispline-1)->Pos.LxPos + p0.LxPos;
//			thispline->Pos.LyPos = (thispline-1)->Pos.LyPos + p0.LyPos;
//		}
//		//---------若不在尾点切 断, 则 需 增 加 方向点 , 长 15pps 带方向 ----
//		if(endpline != thispline){ // thisp( nCommandID=F_PD,arcs,anglet ,pos)
//			F32 dx,dy,anglet;
//			//------ 准备 -------
//			m_pQ->m_pEnd++;	// 加长坏�
//			firstpline = thispline;
//			thispline++;
//			thispline->nCommandID = F_PD;
//			//------ 长度 ------------
//			arcs = 20.0;	// pps
//			thispline->arcs = arcs; // 15pps
//			//---- 计算 角度 anglet----------
//			dx =  endpline->Pos.LxPos - firstpline->Pos.LxPos ;
//			dy =  endpline->Pos.LyPos - firstpline->Pos.LyPos ;
//			anglet = GetCutDirectionA(dx,dy,0);
//			anglet = SynpLineAngle(firstpline,anglet,LASTPLINE);	//同步下一条线� 角度, 保证 差角 <= PI
//			thispline->anglet = anglet;
//			//--- 计算 thisp 的 pos 点 -------
//			GetOverdtPos(arcs,thispline->anglet,&p0.LxPos,&p0.LyPos); //取偏屏?
//			thispline->Pos.LxPos = (thispline-1)->Pos.LxPos + p0.LxPos;
//			thispline->Pos.LyPos = (thispline-1)->Pos.LyPos + p0.LyPos;
//		}
//
//
//	}
//
//PathNegOverCut_end:
//	//--------- 检 �  切 之 后 的 数 据  ,---------
//	len = Curve_pQ_GetQueueLen(m_pQ); // 长 度 小 ?3 , 则 转 入 直 线 运 动
//
//	return len;		//
//
//}  // end PathNegOverCut


//  
int MiddleSpliteArc(PHPGLLINECURVE m_pQ) // 最后一段弧一分为2 , , 然后变为曲线运动
{
	ArcPos arc;
	F32 Dirangle;
	int bOk;
	int Thispno = m_pQ->m_pEnd-1;
	int Endpno = m_pQ->m_pEnd;
	F32 anglet = m_pQ->m_pElements[Thispno].anglet;
	F32 angle = m_pQ->m_pElements[Thispno].angle;
	//F32 Arcangle0 = m_pQ->m_pElements[Endpno].anglet - angle;

	//--------- 圆弧计算 -----------
	bOk = CalculateArc(&m_pQ->m_pElements[Thispno-1].Pos,&m_pQ->m_pElements[Thispno].Pos,angle,&arc); // pps 
	if(!bOk) return FALSE;
	//-------------加一----------------
	m_pQ->m_pElements[Endpno] = m_pQ->m_pElements[Thispno]; // 复制 尾点
	m_pQ->m_pEnd++; // 增加一 , 改为曲线

	//---- 圆心角分? , Endpno------------
	m_pQ->m_pElements[Endpno].angle = angle/2;		// 圆心角恢?
	//----- Arcangle0 恍�?Endpno, thispno不需改 ----
	//m_pQ->m_pElements[Endpno].Arcangle0 = anglet - angle/2;
	//----- 弧?分一半 ------------
	m_pQ->m_pElements[Endpno].arcs /=2;		// 圆心角一分为2
	//---- Endpno 的 anglet 不需薷 --------
	//---- dtangle 未初始化, 不修改-----
	//----Endpno ?Pos  不需改 -----
	//---r 相同, 不需修改 ----------

	//---- 残那分一 thispno------------
	m_pQ->m_pElements[Thispno].angle = angle/2;
	//-----Thispno 的  Arcangle0 不需改 ----
	//m_pQ->m_pElements[Thispno].Arcangle0 = Arcangle0;
	//----- 弧长 忠话?------------
	m_pQ->m_pElements[Thispno].arcs /=2;
	//------anglet 值 ----------------
	m_pQ->m_pElements[Thispno].anglet = anglet - angle/2;

	//---- dtangle 未跏蓟? 不修改-----
	//---- Pos 只需改 Thisno 圆 弧 ?点 -----
	Dirangle = arc.angle0+angle/2;
	m_pQ->m_pElements[Thispno].Pos.LxPos = FtoINT(arc.bi + arc.r * cos(Dirangle));		// bi为 圆心 X
	m_pQ->m_pElements[Thispno].Pos.LyPos = FtoINT(arc.Expand + arc.r * sin(Dirangle));	// Expand为圆心 Y
	//---r 相同, 不需修改 ----------

	return TRUE;
}

// 最后一段弧一分为2
int MiddleSpliteLine(PHPGLLINECURVE m_pQ) // 最后 线段 一分为2 , , 然后变为曲线运动
{
	//ArcPos arc;
	I32 dx,dy;
	//int bOk;
	int Thispno = m_pQ->m_pEnd-1; // 尾点
	int Endpno = m_pQ->m_pEnd;
	//F32 anglet = m_pQ->m_pElements[Thispno].anglet;
	//F32 angle = m_pQ->m_pElements[Thispno].angle;
	

	//-------------加一点 , 线段 ----------------
	m_pQ->m_pElements[Endpno] = m_pQ->m_pElements[Thispno]; // 复?尾点  到 空位
	m_pQ->m_pEnd++; // 增加一点 , 改为曲线

	//---- 圆心=0  , Endpno------------
	m_pQ->m_pElements[Endpno].angle = 0;		// 圆心角?
	//----- Arcangle0 恍韪?Endpno, thispno不需改 ----
	//m_pQ->m_pElements[Endpno].Arcangle0 = anglet - angle/2;
	//----- 弧长 分一半 ------------
	m_pQ->m_pElements[Endpno].arcs /=2;		// 圆心角一分为2
	//---- Endpno 的 anglet 不需修改 --------
	//---- dtangle 未初始化, 不修改-----
	//----Endpno 的 Pos  不需改 -----
	//---r 相同, 不需薷?----------
	//---dv 分半 ----------------------
	//m_pQ->m_pElements[Endpno].du /=2;		// dv一分?

	//---- 圆慕欠忠话?thispno------------
	m_pQ->m_pElements[Thispno].angle = 0;
	//-----Thispno 的  Arcangle0 不需改 ----
	//m_pQ->m_pElements[Thispno].Arcangle0 = Arcangle0;
	//----- 弧?分一半 ------------
	m_pQ->m_pElements[Thispno].arcs /=2;
	//------anglet ?----------------
	//m_pQ->m_pElements[Thispno].anglet = anglet ;
	//---dv 分半 ----------------------
	//m_pQ->m_pElements[Thispno].du /=2;		// dv一治�2

	//---- dtangle 闯跏蓟? 不修改-----
	//---- Pos 只需改 Thisno  中间 点 -----
	//------- � 算 起 点 --------------
	GetOverdtPos(m_pQ->m_pElements[Thispno].arcs,m_pQ->m_pElements[Thispno].anglet,&dx,&dy); // 取 偏 移 量
	m_pQ->m_pElements[Thispno].Pos.LxPos = m_pQ->m_pElements[Endpno].Pos.LxPos - dx;  // 计算起点
	m_pQ->m_pElements[Thispno].Pos.LyPos = m_pQ->m_pElements[Endpno].Pos.LyPos - dy; 


	return TRUE;
}

//------------------------------------------------------------
//kMotionCode *InsertRollDown(kMotionCodeQueue *pMQ,F32 vt,F32 laserPwr) // 在尾加入 轮刀 下落补偿, 使补偿清 0
//{
//	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
//	*pM = *(pM-1);	// 复制
//	IniMotionByline(pM,50000.0,(pM-1)->SpNum,(pM-1)->Expand);	// acc = 50k
//	//---直线 ------
//	pM->LineType = SINGLELINE;
//	pM->v0 = STARTVEL;
//	pM->vt = vt;	//changed
//	//送入座标
//	pM->x0 = pM->xe; // 被免 座标检测 出错  pps
//	pM->y0 = pM->ye; // 被免 座标检测 出错  pps
//	//pM->xe = 0.0;	//thisx ; //pps
//	//pM->ye = 0.0;	//thisy ; //pps
//	pM->angle = 0.0;	//units:《? 圆心角
//	pM->Dz = 0.0;	//0.0;
//	pM->laserPwr = laserPwr;
//	//pM->anglet = ; //units:pps 目标�
//	pM->Expand = 1.0;
//	//----save-------pM与MotionCodeNo必须同时加,否则出错
//	pM++;
//	pMQ->MotionCodeNo++;
//
//	return pM;
//
//}

#define NEEDDIRECTION 1
#define NODIRECTION 0
extern U32 Hpgl_PLX,Hpgl_PLY;
extern U32 PL_X,PL_Y;
extern int lineAllcnt;
extern 	int BK3HeadRotateReset(void) ;
extern F32 SetHpglposSocketandUpangle_A(int SP_num,int *pErr); // 根据 sp 初始刀座 , 设置 抬刀角
//int HpglEncodeCnt =0;
// 曲 线  落 刀 无 抬  刀
BOOL CurveDeal_A(PHPGLLINECURVE m_pQ,int bMkDelay)  // 一定 返回 成功, 否则 不返回, 上次结果
{

	int nRet = SUCCEED;
	int len;
	int bChongHe;
	F32 sumarcs;
	TiDuVar_vel UsedTiDu ;
	F32 minAngleVel = 40000.0; // 20k, 顶点任意角允许速度 40k

//	int bDir,bLineDir;	// 方向标志, 同时也是拆分标志,
	int bLine; //bUsedbbi ; // bUsedbbi 线角度 , 图文刀使用 线角度

	//---------------------------
	kMotionCodeQueue *pMQ = &hMotionCode; // CurveDeal 必胧?hMotion Code

	assertEmpty(pMQ); // 空队列保证 , 否则 锁住
	

	//----------------------------------
	nRet = SUCCEED;
	len = Curve_pQ_GetQueueLen(m_pQ); 	//	长	度
	if(len == 0 || len == 1) 			//
	{	
		nRet = SUCCEED;
		goto outloop;
	}
	SetHpglposSocketandUpangle_A(m_pQ->m_pElements[2].SpNum,&nRet); // 根据 sp  ,  抬刀角
	if(nRet != SUCCEED)	return nRet;
	TSK_yield_TSK();  // 关吸气 2 功能.


	//---------------------------------
	printf(" FUN_CURVE ");
	bLine = 0;	// 非 直线
	if(len == 2)	//  线, 刀 眼 不 出 现 在 单 线 中 为 len >2
	{
		if(m_pQ->m_pElements[m_pQ->m_pEnd-1].nCommandID == F_AA)
		{	// 单弧 // 再分坏� , 然后变为曲线运动
			int bOk =MiddleSpliteArc(m_pQ); //(所以无 单独 弧运动 )
			if(bOk)	len = 3; // 若是 冲孔 , 则会 在 多线段处理 的 孔判断 返回 出错
			else
			{
				ESTOP0;
				m_pQ->m_pElements[m_pQ->m_pEnd-1].nCommandID = F_PD;	//
				goto 	SinglePD_loop1;	//  转 单 指令判
			}
		}
		else{	// 非弧 , 转线段运动 , 单 独直线  运动
SinglePD_loop1:
			bLine = 1;
			MiddleSpliteLine(m_pQ);	// 分为 2� 直线处理
			len = 3;

		}
	}

	//--------多指令处理--- � 少 有 一 个 顶 点 -------------------------------
	//若 有 数 据 , 不 管 暂 停 , 必  全 放 入 motioncode �,才 能 退 出 , 否 则 出 错
	//---------lastPos,Pos,arcs 转 为pps -------------------
	CurveToPPs(m_pQ); // 含 F_AA,//lastPos,Pos,arcs 转为pps .  anglet, dtangle 不是 pps 无 r

	//-----------统  一 角 度 , 返回是否含 ?标志, 转圆弧时会用. 无 dtangle-------------------
	CalculateCurveDir(m_pQ);  // 含 F_PF, F_AA , F_CA
	TSK_yield_TSK();

	//--------- r 转移到 HpglCurveVel  并 向 后移一 点, 返回   sumarcs  ------------------------
	sumarcs = HpglVelRemove(m_pQ);  //速度向    点,返回 线段总长度 sumarcs ,units:pps,  hpglvel 从 r 转移 HpglCurveVel 中,并 向 后移一 点
	//STARTVEL = TiDu_Vt.StartVel;	// 设置 起跳速度

	//----------------------------------------------
	//-- 返回是否拆分,  初始化 数据 -- endVt,  v0=hpglvel ,xe ,ye ,anglet ,bVelCtr ,LineType,angle,r ,Sxy, bbi== dtangle	----
	nRet = ArcPathTo(pMQ,m_pQ,bChongHe,sumarcs,bLine,1);	// v0=0,bVelCtr=0, xe,ye,(弧：x0,y0), anglet,Sxy,bbi(dtangle)

	//----- 只 算 一 点 pM+2, 统一 Rotate 的向 , 与 曲  , 只有旋转方  一点 ---------
	CalculateRotateDir(pMQ->pMotionCode); // Only Calculate  pM+2 this point , 计算  pM+2 方向  以便接 减 角度

	//-----已知v0=0,bVelCtr=0,xe,ye,anglet,Sxy,bbi(dtangle 弧度) ----
	//-----填充 x0,y0 , 重算Sxy ,转 anglet 为 pps, 算 Dz = anglet-anglet0(弧度）  bbi=anglet(弧度值) --------------
	CalculatePathDir_First(pMQ);	//填充 x0,y0 , Sxy, 计算   Dz变化角(弧度，向心用), pM->anglet(pps). 计算  bbi= anglet 弧度值


	//------ 根据 长度 计算 最大速度 梯度值 --------------------
	GetAccMaxvByMint_limit_TiDu(sumarcs,&TiDu_Vt,&UsedTiDu ); // 计算首尾加减速 及 最大速度


	//------已知  v0=0,bVelCtr=0,xe,ye,anglet,Sxy,bbi(本线方向，弧度)-------bbi 为 anglet 弧度， Dz变化 弧度 ------------------------------
	// ----------根据 bbi,及下条 bbi 计算 pM->vt(顶点速度）, pM->endVt, 最小 STARTVEL, 设置 转角 延迟 ------------------
	minAngleVel = max(MINVEL,TiDu_Vt.StartVel);
	GetPathAngleSpeed(pMQ->pMotionCode,pMQ->MotionCodeNo,minAngleVel);// 以 线  角 bbi 计算 顶点 速度 vt ,  线 夹角 nextBrush angle突变角->Expand 只有正值， 无负。 Dz 无用,

	//--------根据 本段 的变化 角 Dz（弧度） 计算 thisVt(向心限速）， 保存 r 到 pM->r 中   --------------
	CalPaththisVt_rollvel(pMQ->pMotionCode,pMQ->MotionCodeNo,&UsedTiDu,minAngleVel ); //由Dz 只 改变thisVt 值, vel = 5M, 转移 Expand下一段的突变角 ->Dz 中（弧度）

	//-------- 清 空 Dz, 设置 pM->bbi 为  顶点 变化角(弧度）  --------------
	ClearDzbybNoZ(pMQ->pMotionCode,pMQ->MotionCodeNo); 	//  Dz-->bbi  清  Dz


	//----- 计rem_S , 计算 功率梯度 ------
	Getrem_S(pMQ);


	// ------ bbi 为  顶点 变化角(弧度） ,r 为 等效半径  ---------------------
	//---- bbi = Dz/Sxy 限 速  非 冲 孔 , 注 pM->v0 若 不 为 0 则 表 示 有 角 度 限 速  HPGL 限 速----
	nRet = CurveSpeedDealA_Muti(pMQ,bLine,&UsedTiDu);	// 长度，向心 加速 限止.  用到 bbi.  加 速 限 止 , v0 为限速, 需 vl , bbi=为 下一段 顶点 变化角(弧度）  1---表示使用Expand表角度, 限 速 , 由 Sxy,r, pM->v0,pM->vt  限 速
	if(nRet != SUCCEED) goto outloop;	// 转出错


	//------ 启动 运  线程 -------------
	PathMove_path3(1,bMkDelay); // 不成功 不返回。

	SendCoorToScia();	//send coordinate to pc
	//----以上 代码 需放?运动 线程 中 ----------

outloop:
//	PauseAcc = 0.0;			// 暂＜速度无效
	Curve_pQ_Clear(m_pQ);  	// 清 空 数 据
	//bNoUpOverCut = 0;	// 当前 不抬标志( 连续) 清 0;
	//if(nSta != SUCCEED)	return nSta;
	return nRet;
}

void HaltHpglEncode(int *pnRet)  // 睡眠自己，传出 nRet 到主程序去显示，直到自己被唤醒。   nRet 会被置 SUCCEED 只返回 SUCCEED, 暂停 解码 线程 ,唤醒  主 线程, 挂 起自己
{
	CPU_SR_ALLOC();

	int nRet = *pnRet;

	//-------- PathMotionEnCode 若未结束 ， 则出错   --------
	if(OSTaskDelReq(PATHMOTIONPRIO) != OS_ERR_TASK_NOT_EXIST) // 出错 判断
	{
		//nRet = FUNCCALLERROR;
		ESTOP0;	//ErrorTrap(FUNCCALLERROR); // 异常 则 锁住
		printf(" SetPause_WaitPath_End ");
		if(!m_Pause)	m_Pause = 1;		// 设暂停标志， 使 路径 线程 快速退出
		WaitPathFinish();	// 等待 路径  线程完成
	}

	//-------唤醒   , 挂 起自己(HpglEncode_TSK) .--------
	WakeUpMainSuspSelf(nRet);//  唤醒  主 线程, 挂 起自己(HpglEncode_TSK) .  直到 被 唤醒 再执行 下一句

	//------ 醒后 直线 处理 ------------
	DisableInterrupt;
	pathnRet = 0xFF;	// 先设为 成功 , 防止 无 path
	EnableInterrupt;

	//----- 原 出错码 清除 ---------
	*pnRet = SUCCEED;


}

void CurveDeal(PHPGLLINECURVE m_pQ,int bMkDelay)  // 送入 本次路径运动，不成功 不 退出。
{
	int nRet = CurveDeal_A(&Curve_pQ_v,bMkDelay);//清除
	if(nRet != SUCCEED) // 不成功 则 需 完成 上次 路 后 再 显示
	{
		//---- 完成 上次 路径运动 --------------
		WaitPathFinish(); //等待 PathMotionEnCode退出 并 成功才 退出。  只能由 HpglEncode_TSK 调用，否则出错 。
		//----- 去显示 本次 错误 ---------
		HaltHpglEncode(&nRet);  //nRet 会被置 SUCCEED 只返回 SUCCEED, 暂停 解码 线程 ,唤醒  主 线程, 挂 起自己
	}
}

//--------找 ------------------------------
//---can't change this symbols---
#define REALMODEL 	1
#define QIFAOFF	  	0  // 反 吹 ?用
#define QIFAON		1

//extern int SetXY2_HomePos(); //(int Xpos,int Ypos); // 设置振镜XY2 基准点
//-------------------------------------
int FindMachineHome_A(void) //找机
{
	float ResetVel;
	int nRet;
	float dx,dy,dz;
	int socketno;
	//float dx1,dy1;
	F32 resetvel;
	//F32 ddx,ddy;

	//-------显示-------------
	ShowDspMessage("Finding home");	//("正在复?);	//显示 在复
	DELAY_US(100000);	//100ms
    OffIOVibration();	// 关振动刀
	FanCuiOn(QIFAOFF);	 	// OFF QIFA
	//------复位-------------------------------
	if(MachineModel == GLK_MACHINE) resetvel = 100.0;	//0.12m/s
	else							resetvel = RESETVEL;
	ResetVel = FtoINT(resetvel/Precision);  //化为脉冲 hz
	nRet = SUCCEED;
	CurrentSocketNo = 0; // 固定为第0刀
//	groupio = GetHeadGroupValue(0,0);//选谝桓龌?// 选择 IO 的值
	LockSelectHead(CurrentSocketNo,50); // SelectIOValue 与 CurrentSocketNo 同步
	bEnSyn = 0;	// 速度 同 步 禁止
	SetGreenFlash(500,500);	// 绿灯闪
	nRet = MotionReset(ResetVel,REALMODEL,0);//复位 , 会调用 	LockSelectHead(MOTORSOCKET1,50);	//选第一个机?//  堑缁谢或不改?,自动同步硕�
	ClrAlarmFlash(); // 绿灯常亮
	Head1dtz = Head1dth = Head2dtz = Head2dth = Head3dtz = Head3dth = 0;  // 系绺次� 补偿值清 0
	bEnSyn = 1;	// 速度 同步 允许
	if(nRet != SUCCEED)  
	{
		ErrorHandler(nRet);	//显示
		return nRet; 
	}

	//-----//设 置 振动 刀 或铣 刀 报   测-笔----------------------
	SetHeadAlarm(PENSOCKETNO,0); //设 置 振动 刀 或铣刀 报   检 测
	//---------2. 设当前刀  ?红 光 点 的 位 置 ---------------
	socketno 			= REDLIGHTSOCKETNO; //  
	CurrentSPx 			= GetPenSPNum(socketno,0);	//subindex 可任意设 ,红光, 摄像 --> 设为笔//取 p号
	CurrentSocketNo 	= socketno; CurrentSubIndex = 0;//取对应的刀座 号 socketno;
	CurrentIndex		= GetSocketBladeIndex(socketno,0); //索引号 , 红 光, 摄像 ,
	currentBladeNum		= m_Para.DesignPara.Blade_Info[CurrentIndex].BladeNum;	//刀具
	CurrentSocket_bak   = CurrentSocketNo;  CurrentPenSubIndex_bak = CurrentSubIndex;//与 ?

	//---距离光绲位置  取当前原点偏移量 units: 0.01mm
	GetCurrentOrgOffset(&dx,&dy);  // 取当前原点偏屏?units: 0.01mm

	//-------- PPS ----------
	dx /= 100.0;		//change to mm
	dy /= 100.0;
	dx /= Precision;	//units: pps/s
	dy /= Precision;

	//------------- 合 并 --------------------------
	// 对准方向(若z轴    -- 不需要-
	dz = 0.0;  // 当前一定不是刀, 所以 dz = 0
		
	dx = FtoINT(dx);
	dy = FtoINT(dy);
	dz = FtoINT(dz);
	//-------运动---------------------
	TSK_cnt = 1;	//封键响应 (暂?
	m_Pause = 0;	//清暂?

	TSK_cnt = 0;	//开启键响应 (暂停)
	DELAY_US(300000);  //0.3S
	ClrMotionVarPosition();		// 座标平移后 调用, FindMachineHome_A 清座标值
	//SumComDu = 0L;		// 高度 初始 0
	//SumAbsuByFunDu = 0L;
	currFileAbsu = 0L;
	//lastFileDu = 0L;  // 复位
	//------参数初始  显示----------------
	ShowDspMessage("TOTAL TABLE"); //显示整床

//	if(nRet == SUCCEED 	&& bEnSV485Com )
//	{
//		int xret;
//		if(ENABLEXY485)
//			SetModbusXYOrg(); // 设置 x,y modbus 原点
//		xret = ChkModbusAddr(0); // 检测 , 除 xy
//		if(xret != SUCCEED)	ErrorTrap(xret,1);  // 有出错 则锁 住
//		//----- 收集 原点标志 x1,x,y,z1,z2,z3,h1,h2,h3 等 ------------
//	}
	DELAY_US(50000);  // 50ms

	return nRet;
}

extern F64 GetSaccAccByV_A(F64 T,F32 v0,F32 vt);	// Global. Units:s,m/s,m/s


//------------------------------------
int FindMachineHome(void) //找机器原点
{
	int nRet;


	bEnHeadAlaramCheck = 0; 	//凡榇?
	nRet = pVacCheck();			// 气 压 检
	if(nRet != SUCCEED) return nRet;	// 返回

	//SetClrOut(5,0);	 					//
	nRet = FindMachineHome_A();
	//if(nRet == SUCCEED)	SetClrOut(5,1);	 // 机器 运行


	SetFinish(1);				//设已完成
	bEnHeadAlaramCheck = 1; 	// 头 查 错
	return nRet;
}

//检  是  存 在 切 割 数  数 据
extern int KorymodemStart; 
bool IsThereCutData(void)  // 未检测 hMotion Code , 需修改
{
	float dx,dy,dz;

	//---   -------------------------
	if(!bFileCut) 				return false;	// 上电后
	if( KorymodemStart /*FileReceivestart*/ ) 		return true;	//正在发送
	if( DataEnd != DataHead)	return true;	//内存中已有数据
	//---未咄甑南头是否取?------

	switch(PausePoint.pausepoint.LineType)
	{
		case SINGLELINE:
		case MUTILINE:
			dx = PausePoint.pausepoint.xe-PausePoint.pausepoint.x0;
			dy = PausePoint.pausepoint.ye-PausePoint.pausepoint.y0;
			dz = PausePoint.pausepoint.Dz;
			if(dx != 0l || dy != 0l || dz != 0l) 	return true;
			break;
		case SINGLEARC:
		case MUTIARC: //IsThereCutData
			if((PausePoint.pausepoint.x0 != PausePoint.pausepoint.xe) || (PausePoint.pausepoint.y0 != PausePoint.pausepoint.ye)) 		return true;
			break;
		case NOLINEARC:	// 无 线头
		default:
			break;
	}
	
	//---未走 完 ---
	if(MotionCode.MotionCodeHead != MotionCode.MotionCodeNo)// IsThereCutData 检测  点
		return true;   
	if(hMotionCode.MotionCodeHead != hMotionCode.MotionCodeNo)// IsThereCutData 检测  点
		return true;  

	//---解码时已取出 ---------
	//if(PauseHpglPos.nCommandID != F_NO) return true;	//无数据则返回

	//----无数据--------------------
	return false;
}
//清除所有断数据
void ClrAllPausline(void)
{
	ClearPausePointA();
}

void ClrAllMotionCode()
{
	clearMotionCode(&MotionCode);	// ClrAllMotionCode 接收文件 无条件 清
	pathnRet = 0xFF;	// 清 MotionCode 时, 必须 初始化 pathnRet
	clearMotionCode(&hMotionCode);	// ClrAllMotionCode 邮瘴募?无条件 清

}

//int  ZFMFunction(int bOn)	// 再覆膜 压下
//{
//	if(bOn)	DspIOBlock.X022 = 0;
//	else	DspIOBlock.X022 = 1;
//	WriteDspIO();	//写入
//	return SUCCEED;
//}

//int IsZFM_Down(void)
//{
//	int bOn;
//	if(0 == DspIOBlock.X022) bOn = 1;
//	else					 bOn = 0;
//	return bOn;
//}

//---------------返回值 检测 , 检测切割是否完� ---------------------------
int		FinishedCheck(int nRet) // 返回值处理---bLastFileFinished 不?设 0 , 为 返回时 的值已为 0
{
	int bFinished = 0;
	if(nRet == SUCCEED)		bFinished = 1;	// 设 切割完成标志
	else if(nRet == PAUSE || nRet == CANCEL)	//暂停与∠拇?
	{
	//------ =0 不需要?因为原值为0  --------------------
		if(m_bStop) 	//取 消,若 repeatcutable = 0 则需要匦路⑹?
		{
			bFinished = 1;	//从头开切割
		}
	}
	return bFinished;
}

//-------- 完成---bLastFileFinished --------
//-------- 完成 ---bLastFileFinished --------
void	FinishedDeal(int *pRet) //范?暂停 与 取消 情况,若 "取消" 需复位募指针 , 祷荡?--bLastFileFinished 不?设 0 , 因为 返回时 的值盐?0
{
	int nRet = *pRet;
	//if(MachineModel == GLK_MACHINE) Glk_FZParaSet(1);	//设 保持气压 Ｆz1 铺 助 板  数  定, 有 机 型 检 测 , 气 压 设 定 (不能在 TSK_yield_TSK 中饔�)
	if(nRet == SUCCEED)		
	{
		printf(" CHK_succeed");
		if(MachineModel == GLK_MACHINE) Glk_FZParaSet(1);	//设 保持气压 Ｆz1 铺 助 板  数  定, 有 机 型 检 测 , 气 压 设 定 (不能在 TSK_yield_TSK 中饔?
//		if(KorymodemStart==0 )	// 已发送 完成
//		{
//			if(MachineModel == GLK_MACHINE) repeatcutable = 0;	//  不能重切
//			//ClearLastCutFile();	// 不需要，线程退出时 会调用。 bLastFileFinished = 1 , 设
//		}
	}
	else if(nRet == PAUSE || nRet == CANCEL)	//暂停与取消的处理
	{
		if(m_bStop)	printf(" CHK_Cancel");
		else		printf(" CHK_Pause");
	//------ =0 不需要设,因为原   --------------------
		if(m_bStop) 	//取 消,若 repeatcutable = 0 则需要重新发数据
		{
			F32 offsetx,offsety;	//保存相对原点
			// 取消时不降气压  改为 暂停� 不降气
			if(MachineModel == GLK_MACHINE) Glk_FZParaSet(1);	//设 保持气压 Ｆz1 铺 助 板 参 数 设 定, 有 机 型 检 测 , 气 压  定 (不茉� TSK_yield_TSK 绪用)

			offsetx = OffsetX;
			offsety = OffsetY;
			RepeatCutFile_Ini();   // 不能从 断点 继续切割, 不清 repeatcutable;
			//ClearLastCutFile();	// 不需要，线程退出时 会调用。 bLastFileFinished = 1, 设 切割完成标志 表示不能再切割
			SetS_XBit(3,1);			//bit3---- 由"取消"进入的"切割完成"
			nRet = CANCEL;
//			OffsetX = offsetx;		//恢复相 对
//			OffsetY = offsety;
			Curve_pQ_Clear(&Curve_pQ_v);  //清空数据  Curve data
			//if(MachineModel == GLK_MACHINE) 
			//	repeatcutable = 0;	//  不能重切
		}
	}else{  // 其它 都 降 气压
		if(MachineModel == GLK_MACHINE) Glk_FZParaSet(1);	//设 保持气压 Ｆz1 铺 助 板  数  定, 有 机 型 检 测 , 气 压 设 定 (不能在 TSK_yield_TSK 中饔�)
	}
	*pRet = nRet;
}


//------------------------------------
extern int bReadLogicData;
extern int TowHeadLianDong(void); // 2机芬贫喽缘�0,并联动
extern int DintCnt;	//interrupt count
extern unsigned int DualBeamTimer;
//void MutexVarClear()
//{
//	BarrierType = 0;
//	Mutex_Pause = 0;	// 清 互
//	m_bStop = 0;
//	m_Pause = 0;
//	bFastStop = 0; // 快偻Ｇ?0 , 暂Ｓ?
//}

//-----------------------------
//extern int MutexPenup();	// 崃?互斥 暂停 时 的 抬刀
//#warn  "MutexPauseDeal 非 path , 为单元命令, 无需改为 path "
//int MutexPauseDeal()  // 互斥暂停处理
//{
//	int nRet, i,areano;
//	CPU_SR_ALLOC();
//
//	I32 ParkPos;  // 停靠
//	I32 ExitPosx;
//	int bReQuest;
//	//F32 x0,x1,x2;
//
//
//	//----- 双横梁 互斥 -1 表示 只降速,  不抬刀---------
//	nRet = SUCCEED;
//	if(targetMutexArea == -1)	// 只需降速 , 惶У?
//	{
//		printf(" Dec vel succeed "); // use for debug
//		targetMutexArea = 0;	//-2;
//		goto	Mutexendloop;  // 恢复 切割
//	}
//	//------已停住 , 需检测 暂停条件  还成� ----------------
//	printf("\n MutexLoop: ");
//	if(Mutex_Pause == 2)	bReQuest = 1;
//	else					bReQuest = 0;
//	if(targetMutexArea == -14)  // 不正常
//	{
//		printf(" targetMutexArea -14 ");
//		targetMutexArea = DualBeamVarBlock.ABeamArea;
//	}
//	//-----------------------------------------
//	ExitPosx = Absx;	// 退出点
//	nRet = SUCCEED;
//	MutexVarClear();
//	//GetAreaValue_buf(&x0,&x1,&x2);
//	//ParkPos = x2 - 10 ; // 停靠点  在 3 区, 独立区 Azone
//	ParkPos = GetParPos(); // 取 停靠点  在 3 区, 独立区 Azone
//
//	//----- 双横梁 互斥 抬刀 --双横梁  互斥 暂停 , 需抬刀---------
//	if(CurrentDownGrade == 2 && (Absx > ParkPos) ) // 抬刀  // 抬 刀 1 级
//	{
//		SpPenUpDelay(CurrentSPx,1); // 单机 抬前延时
//		nRet = MutexPenup();	// 无返回 У , У?不受 暂?�?跋?
//		if(nRet != SUCCEED)
//		{
//			bMutexPauseLock = 0;	//  解锁 区域变化 , 准备继续 切割
//			MutexVarClear();
//			return nRet;
//		}
//	}
//	//----bMutexPauseLock  已锁定 , 区域不会变化, 不能 解锁----
//	DisableInterrupt;
//	DualBeamTimer = 0;	// 等待时间 清 0 , units: 5ms
//	EnableInterrupt;
//	if(!IsMutexing(targetMutexArea))  goto MutexCheckLoop;	// 已无互斥, 则争仲�?
//
////-------------------------------------------------
//WaitMutexLoop:
//	bMutexPauseLock = 1;	//  � ?区虮浠?, 准备继续 切割
//	MutexVarClear();
//	DisableInterrupt;
//	DualBeamTimer = 0;	// 等待时间 清 0 , units: 5ms
//	EnableInterrupt;
//	if(Absx > ParkPos)	// 不后耸�, 虿惶У? 后 退 到 停靠点, 在 C 区, 需移动
//	{
//		if(bReQuest)	{	bReQuest = 0;	SetLocalArea_A(3); bMutexPauseLock = 1; }// 设置 本机 为 3 区域 , 让对方前来 , 以节省时间
//		else				bMutexPauseLock = 0;	//  解 锁 区域变化 , 准讣?切割
//		//bMutexPauseLock = 0;	//  ?锁 区虮?, 准备继续 切?
//		bCuttingMutexPause = 1;	// 运动 暂停
//		nRet = MutexMoveTo(ParkPos,Absy,MachineUnCutting_Vel,MachineEmpty_acc);  //会抬刀, 顺霰患觳馐欠瘢�?
//		bCuttingMutexPause = 0;	//if(bReQuest) {bReQuest = 0; DELAY_US(400); }// 等 1s
//		if(nRet != SUCCEED)
//		{
//			if(nRet == PAUSE)
//			{
//			 	if(!IsMutexing(targetMutexArea))  goto MutexCheckLoop;	// 已藁コ? 则转竞争仲裁
//				if(BarrierType == MUTEXPAUSE) 	goto WaitMutexLoop;	// コ庠萃� 则重新开始
//			}
//			printf(" First exit! ");
//			return nRet; //未到
//		}
//	}
//	//------------------------------------------
//	bMutexPauseLock = 1;	//  加 锁 区域变化 , 准备继� 切割
//	MutexVarClear();
//	areano = 3;
//	SetLocalArea_A(areano); // 设置 本机 为 3 区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//	WaitQueueEmpty(2000000);	// 等队列空, 2s
//	if(CardModel == 2)	DELAY_US(200000);	// 从卡 200ms  竞争失败等 200ms
//	else				DELAY_US(100000);	// 主卡 100ms
//	//-------  互斥  等待 , 只检测 互斥信号 MutexIn_1 --------
//	while(1)	// 正 在 互斥  等待 , 此时无 互斥 暂停
//	{
//		DELAY_US(10000);	// 10ms
//		if(m_bStop)	return CANCEL;	// 返回 取消
//		if(m_Pause) { printf(" Waitting Exit! "); return PAUSE; }	// 返回 暂停
//		if(!IsMutexing(targetMutexArea))
//		{
//			DELAY_US(10000);	// 10ms
//			if(m_bStop)	return CANCEL;	// 返回 取消
//			if(m_Pause)  { printf(" Waitting Exit! "); return PAUSE; }	// 返回 暂停
//			if(!IsMutexing(targetMutexArea))	break;	// 两次无互斥则 进入下一步
//		}
//		if(DualBeamTimer > 1200 && DualBeamTimer < 1205)	//  1200(6s), 肭蠖苑饺贸?
//		{
//			printf("\n Mutex ReQuest! ");
//			SetLocalArea(0);	// 设为 最 高 互 斥
//		}
//		//------ 死锁 解锁 ----------------
//		if(DualBeamTimer > 1600 )	//  锁后 2s 觳?
//		{
//			if(DualBeamTimer > 1800)  // 4s 后 强制解锁
//			{
//				printf(" Mutex Dead 2S,Force UnLock! ");
//				SetLocalArea(3);	// 解锁
//				DisableInterrupt;
//				DualBeamTimer = 600;	// 3s 后再?
//				EnableInterrupt;
//			}
//			//-------------------------------
//			if(DualBeamVarBlock.BBeamArea == 0) // 2s
//			{
//				printf(" Mutex Dead Lock,UnLock! ");
//				SetLocalArea(3);	// 解锁
//				DisableInterrupt;
//				DualBeamTimer = 600;	// 3s 后再锁
//				EnableInterrupt;
//			}
//		}
//	}
//
//	//------- 互斥消失 , 防 主 从 竞 ?------
//MutexCheckLoop:
//	bMutexPauseLock = 1;	//  加 锁 区域变化 , 准备继续 切割
//	SetLocalArea_A(targetMutexArea); // 设置 本?为 目标 区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//	for(i=0;i<12;i++) // 60ms 检测信号是否翻转
//	{
//		DELAY_US(5000);	// 5ms
//		if(IsMutexing(targetMutexArea))		i = 100;   // 一旦检测 有 互斥, 马上退出 .
//	}
//	//------- 信号翻转 ?-----------------
//	if(i>= 100)	// 觳舛苑?机器有 コ庑藕?
//	{
//		if(CardModel == 1)		goto WaitMutexLoop; //	return 0;// 主卡  赫О? 直接退出 竞争
//
//		// ?卡 连续 60ms 则退出
//		for(i=0;i<10;i++) // 100ms // 从卡 再持续检测 100ms
//		{
//			DELAY_US(10000);	// 5ms
//			if(!IsMutexing(targetMutexArea))	break;   // 一旦检?无 , 终止计时 .
//		}
//		DELAY_US(5000);	// 5ms
//		if(!IsMutexing(targetMutexArea)) 	goto WaitMutexLoop; //	return 0;	 // 一旦检?有 斥信号, 马上退出 .
//	}
//
//	//------ 运剿? ------------------
//	if(Absx != ExitPosx)	// 为锁  移动 到退龅�
//	{
//		MutexVarClear();
//		bCuttingMutexPause = 0;	// 只懈钍庇?  切割 互庠萃?
//	//	bMutexPauseLock = 0;	// 不能 解锁 区域变化 , 准备继续 切割
//		nRet = MutexMoveTo(ExitPosx,Absy,MachineUnCutting_Vel,MachineEmpty_acc);
//		if(nRet != SUCCEED)
//		{
//			if(nRet != PAUSE) return nRet;
//			else  // PAUSE
//			{
//				if(BarrierType != MUTEXPAUSE) 	{ printf(" Last exit! "); return nRet;	}//
//				else						 	goto WaitMutexLoop; // 醋叩� 位, 避让 另一横梁
//			}
//		 }
//	}
//Mutexendloop:
//	//---------- 为 记割准备 --------
//	printf(" Normal exit! ");
//	bMutexPauseLock = 0;	//  解?区域变化 ,  切割
//	MutexVarClear();
//	return SUCCEED;
//}

extern int preHpglEncode(); // 解码前预处理
extern void BkmSynHeadCoor(void);	// 纷晖�, HeadOffsetYpps 也同步
extern BOOL OpenWindVibration(bool bOn);
extern StartCmd CutCmdBlock;
extern void TransJianShuSet(int VelClass); // 送料 减速调整
int FileCutting_C()
{
	int nRet ;
	//F32 ParkPos;
//-----------------------------------------
	//RotatePluseTo(0);  	// Z 轴 转 到 0 位, Absz 清 0

	//------------双 横�  防撞 , 会设置 暂停曛?--------
	bFastStop = 0; // 快速停清 0 , 暂停用
	//printf(" FileCut_C ");

	//--------------------------------
	nRet = preHpglEncode(); // 解码前预处理
	if(CutCmdBlock.bActive != 1 || (CutCmdBlock.CmdMode != 1 && CutCmdBlock.CmdMode != 2)) return SUCCEED;  // 命令数据 未作用 则返回

	if(nRet == SUCCEED) // 成功 则启动 解码线程
	{
		//------ 送料 速度  恢复正常  -----
		TransJianShuSet(2); //2 表示 正常 送料速度
		currFileAbsu = currFileAbsu_bak;
		nRet = StartHpglEncode();  // 	按文件切割 , 切割后退出
		currFileAbsu_bak = currFileAbsu; currFileAbsu = 0L; // 文件高度 不影响 空闲 落刀高度
		//------ 送料 速度  恢复正常  -----
		TransJianShuSet(2); //2 表示 正常 送料速度
	}

	//----------------------------
	// 等  同步
	WaitQueueEmpty(1000000);  // 必须 放在 NoRetAllPenUp 的前面   等 1s 运动 队列 数据 完成
	DELAY_US(100000);	// 无条件 等 100ms  // 等 运动线程运动全部 完成。

	//------ 切割完成 需要 启动 读取 内置 逻辑分析仪数据 ---------
	if(bReadLogicData) { // 切换完成后  需要读取   SetSem_Flg
		bReadLogicData = 0; // 切换完成后  需要读取
		SetSem_Flg((1L<<20)); //切割完成  启动 读取 内置 逻辑分析仪数据
	}

	//-----------------------------------------
	printf(" OUT_");

	return nRet;
}

void ShowandCutandDeal(int nRet)  //1. 显 示 返 回 信 ? m_Pause=0; 2. 超懈罘段?-则 bResetOffset=1;  3. 若有不识别指令--- bNeedCutData = TRUE;	4. 急停---MachineRdy = 0;
{								   // 
	DELAY_US(20000);	//20ms 100 ms
	//--------返回值显示--及必要的处 理-----------------------------
	if(nRet == SUCCEED)		ShowDspMessage("Cut Finished" );
	else					
	{
		switch(nRet) //  ?示 , 超范围则 bResetOffset=1, 不能识别指令则 bNeedCutData=TRUE
		{
			case DSPRANGEOVER:
				bResetOffset = 1;	// 允 许 清 相 对 原 点 , 允 许 从 ?切 ?
				//ShowDspMessage("Range Over");
				break;
			case HIGHRESETERROR:	//high can't reset
				//ShowDspMessage("high reset error!");
				break;
			case ROTATERESETERROR:  //Rotate reset error!
				//ShowDspMessage("Rotate reset error!");
				break;
			case NEEDREPEATCUTTING:	//需初始化,匦滦割 劝?cancel 清砦?
				//ShowDspMessage("press CANCEL to clear! ");
				break;
			case NEEDREPEATSENDFILE:	//数据已破坏枰胤⑽募?
				//ShowDspMessage(" Need send file!");
				break;
			case CANCEL:
				ShowDspMessage("Cut be canceled");	//("切割已关闭" );
				break;
			case PAUSE:
				ShowDspMessage("Press Paus start");	//("切割已关闭" );
				break;					
//-----------兼容错误---------------------------
	  		case UNKNOWF_AA:	// 不 能 识 别 弧
	  		case UNKNOWF_CI:	// 不 能 识 别 圆 指 ?
				bNeedCutData = TRUE;	// 需 要 发 数 ?
				break;
//-----------------------------------------------
			//case ALMOREMEGENCY:
			//	MachineRdy = 0;
			default:
				ShowDspMessage("Cut breaked");	// 
				break;
		}
	}
	//-------------------------------------------
	//抬刀需注意暂 停 ,可能出错
	m_Pause = 0;	//取消萃?
	DELAY_US(50000);	// 50ms (400000); // 400ms 
}
//----------------------------------
//int ManualFileCutting()  // 自
//{
//	int nRet = SUCCEED;
//	ShowCutterModel();
//	if(CutterModel == STOPCTR) //不切割
//	{
//		return nRet;
//	}
//	else // 自动或手
//	{
//		if(bUnNeededData )  //扩故中 //CutterModel == AUTOCTR &&
//		{
//			if(bEnXalarm)  		nRet = CutXorYLine(XLINE);  // 懈?
//			else if(bEnYalarm)	nRet = CutXorYLine(YLINE);
//			ShowandCutandDeal(nRet);  //1. 显 示 返 回 信 息; m_Pause=0; 2. 超切割范围--则 bResetOffset=1;  3. 若胁皇侗鹬噶?-- bNeedCutData = TRUE;	4. 急停---MachineRdy = 0;
//			return nRet;				
//		}
//	}
//	return nRet;
//}
//-----------------------------------------
//void RedLightPosChange(int nRet) // 根据 nRet 的值 改 当  笔 为 红 光, ?障 碍 物 则 不 切 换
//{
//	if(nRet == SUCCEED || nRet == PAUSE || nRet==CANCEL)
//	{
//		NoRetAllPenUp();	// 无返回 抬刀 , 报警 lastErrorCode 中
//		//---------------改 当 前 笔 为 红 , 有 ?碍 � 则 不 切 ? ------------------
//		//if(MachineModel == BKM3_MACHINE)  return; //  BKM3 不谢�, 因为有错误, 所以封锁
////		if(SUCCEED == nRet || (SUCCEED == GetPauseCase())) // 切 割 完 成 , 暂 停 , 取 消   切 换 成 红 ?位 置
////		{
////			int bMovexy = FinishedCheck(nRet); // 检测切割是否完成 , 以确定
////			printf("\n Redlight_exchange");
////			ChangeToRedLightPos(bMovexy); // 有 对 BKM3 ?处 ?, 未 切 割 完 成 则 只 , 会自动转到0位 , BKM 不 需 要 连 动
////		}
//	}
//}

//----------------------------------------
extern U32 CutTimerCnt;  // 切割计时器 units: 5ms
extern int bFileCutting ; // 切割计时
extern int bEnSpiErrRead;
extern int bJKLMsysIni;	// FPGA
extern int bHighMape;  // 高度巡航数据
//extern int  bZhuanKongWork, bNeedWork;
extern int OnlyLaserEnFlagOn_ini(int bOn); // 开激光使能， 但不出光
extern void refreshLaserParaA();


//extern int bTemplateParaChg;
int FileCutting_A(void)
{
	int nRet;
	int tmp;
	//CPU_SR_ALLOC();
	//-------------------------
	nRet = SUCCEED;

	//-------- 高度巡航 检测 -------
	//if(!bHighMape && m_Para.ExpandPara[226] == 0)  return NOHIGHMAPDATA_ERROR;  // 无高度巡航数据 ， 请禁止高度巡航或 输入巡航数据 。

	//-----------非自定义机型的 ---------------
	if(!IsThereCutData())  // 无数
	{
		ShowDspMessage("No cut data");	
		DELAY_US(10000);  //10ms 100ms	 // 10ms
		return NOCUTTINGDATA;	// 返回 无切割数据
	}
	else  // 有数据
	{
		//-------- 需 要 重 新 发送数据  ---------------------
		if(bNeedCutData)	// ?要 重 新 发褪?
		{
			ShowDspMessage(" Need send file!");	
			return NEEDREPEATSENDFILE;
		}
		//------ 上 次 切 割 完 成 需  检 � 否 超 出 切 割 范 围   -------------
//		if(bLastFileFinished) // 上 ?已 切 割 完 成, 检测是否超出切割范围,  ?检 测 撞 原 点
//		{
//			int ret = CutRangeOverChk_Offset(FileMaxx,FileMaxy,1); //1 表示 不 减双机头范围,
//			if(ret)  // 1 表示采  不减双机头范围, 以 机 头 点 为 相 对 原 点 , 超范围不需要 保存
//			{
//				ShowDspMessage("Range Over");  //显示
//				nRet = DSPRANGEOVER;
//				DELAY_US(100000);	//100 ms
//				return SUCCEED;  // 不 需 进 入 报 ?
//			}
//		}
		//----  ---------
		nRet = IsAbleToCut(PausePoint.pausepoint.SpNum); //可清除机头报警, 检测机头能否切割,无机头时
		if(nRet != SUCCEED) return nRet;

		//-------- 显 示 "Cutting..." -------------------
		ShowDspMessage("Cutting...");	//("正在切割" );
		//DELAY_US(20000);  // 20ms

		//-------设 POT, MILL 初始状态为 关 , ?反 吹 --------------------
		bPOTtrue = 0;  // 设 POT 初始刺 关
		bMillingtrue = 0; //需重开气动痘蛳� ?
		FanCuiOn(PENOFF);			// 关 反 吹 2013.11.01 ADD

		//-------- 切割 ----CardModel 双横梁-----------------
		bJKLMsysIni = 0;	// FPGA jklm 初始清 0 , 谑?QueueBlock 的珍�
		//if(CardModel) 	QueueTime = 0.10;	// 0.10s
		//else			QueueTime *= 3.0;	// 切割 安全 时间 提? 提高效率
		//----- 使用 HPGL 切 割 新 参 数 ----------
		//ResumeHpglParaNew(); // 改为新参数

		//------- 设置 压料盘压力 ------
		//SetYalaopangPressure(0); //队列 方式 写入

		//--- PC 机需要使-------
		SetS_XBit(3,0);			//bit3---- 清除 由"取消"进入的"懈钔瓿�" 标志

		//----- 切割 --------
		if(currXunHangPPs)	// 高度巡航用, 最大 高度
		{
			ssprintf("\n XunHang_Err_NOZERO ");
			ESTOP0;	return FUNCCALLERROR;	//ErrorTrap(FUNCCALLERROR);	// 锁住 饔贸龃�
		}
		if(!bNoCBoard) 	bEnSpiErrRead = 1;	// 允许 连续 读 CBoard 出错 码

		//-------- 开激光 使能 ------------
		bCharscan = 0; // 打标未开始
		STARTVEL = 5000.0; //FtoINT( max(MINVEL,TiDu_Vt.StartVel)); //  FtoINT( max(MINVEL,MachineCutting_Vel/15.0)); //初始起跳速度
		//if(TiDu_Vt_E.bYun == 1 || TiDu_Vt.bYun == 1) { ESTOP0; TiDu_Vt_E.bYun = 0; TiDu_Vt.bYun = 0; }
		SetTiDu_Vt(5.0,5.0,10,10,900000,&TiDu_Vt_E); // 固定 空走 梯度 10mm
		nRet = OnlyLaserEnFlagOn_ini(1); // 预电离， 开激光使能
		if(nRet != SUCCEED)  return nRet;

		CutTimerCnt = 0L; //切割计时器清0，units:5ms
		bFileCutting = 1; // 开启切割计时
		nRet = FileCutting_C();		// 有 BKM 的联动处理, 双横梁 互斥响应, 切 割
		bFileCutting = 0; // 关闭 切割计时
		if(nRet != SUCCEED && nRet != CANCEL)  ESTOP0;
		bEnSpiErrRead = 0; 	// 禁止 连续 读 CBoard 出错 码
		DELAY_US(2000); // 等 2ms（让关光延迟完成）, 为下一段立即关光准备
		OnlyLaserEnFlagOn_ini(0); // 关激光使能
		STARTVEL = MINVEL;

		//---------双横梁 进入 独立区 , 让 出 交汇区  ------------------
		//------- 保 存 相 对 原 点 到 EEPROM  ------
		OffsetOrginSave(0);			// 相  对 原 点 到 EEPROM ?
		//-------------------------------
		OnOffVibration(0,PENOFF,&tmp); 	//关振动刀 (包括  气振动禱主动转轮刀 )
		FanCuiOn(PENOFF);			//胤创�
		//--- 红光改变位置 --------------
//		if(m_Para.ExpandPara[223] == 0)	// 非 锁定, 需切换
//		{
//			RedLightPosChange(nRet);  // 根据 nRet 的值 改 当 前 笔  红 光, 有 障 碍 物 则 ?切 换
//		}
		//-----返回值处理---bLastFileFinished 不需 设 0 , 因为 返回时 的值已为 0 ---------------------------
		FinishedDeal(&nRet); //范?Pause 与 Cancel 情况,若 "Cancel" 则 复 位 ?件 指 针,  bLastFileFinished 标志 "取消" 响应 (跏集)
		//-----切割 ------------------------
		ShowandCutandDeal(nRet);  //1. 显 示  回  息,m_Pause=0; 2. --则 bResetOffset=1;  3. 若有不识别指令--- bNeedCutData = TRUE;	4. ?--MachineRdy = 0;

	}
	return nRet;
}

//-----------检飧浩故欠竦酱� -------------------------
int	IsReachVacPress(U16 targetvac,int bDown)  // 气压是否到
{
	U16 maxvac,minvac;
	U16 vacpress = Glk_nvac*4;
	maxvac = targetvac * 1.3;
	minvac = targetvac * 0.7;
	if(bDown)	// 气压下降
	{
		if(vacpress < maxvac) 	return 1;
		else					return 0;
	}
	else // 气压铣�
	{
		if(vacpress > minvac)	return 1;
		else					return 0;
	}
}
//-----------------------------------------------
extern void ResumeZhuangkongSpeed(void);  // 恢复钻孔速?
extern int YaLiaoOn(int bOn) ; // bOn = 1 时, ?料 气 缸 落 下
extern int TowHeadLianDong(void); // 2机芬贫喽到0,⒘?

//------- 傻?光电对 刀 器 藕眉觳?---------
// 放好 返回 SUCCEED, 否则 返回 PLACEHIGHCHECKER
//int HighSensorCheck() //  放好 返回 SUCCEED, 否返?PLACEHIGHCHECKER
//{
//	int bUnPlace = IsCheckerTakeAway();	// 1 表 示 对镀?已拿起 , � 未 放 到 位 对 刀 器 ?放 ?标 志  XIN1;
//	if(bUnPlace) // 对刀器 涯闷?, 或 未 放 到 位
//	{
//		ShowDspMessage("place high_CHKer!"); // 拿 走 对 刀 器  , 放
//		return PLACEHIGHCHECKER;
//	}
//	return SUCCEED;
//}
extern int FuMoTimer;
//int GLKDealFirst()	//Only use in GLK,  GLK ??前 处 理 , 未 使 则 能 不 退 , 循 环
//{
//	int nRet = SUCCEED;
//	CPU_SR_ALLOC();
//
//	//------一定有刀偏心计算 , 刀前锋计算 -------------------
//	bEnCenterOffset = 1;	//GLK 允许计算刀偏心 .
//	//--- GLK 关 裁刀振动 --------
//	GLK_OnOffVibration(CurrentDownGrade,0);	//先 关 on , Only use in GLK , 只有关闭才延迟
//	//------- 多 裁 使 能 检 测 --------Glk_states---------
//	nRet = GLKShiNengKeyStatus;	//GLKShiNengCheck();	// 使 能 及 报 警 状 ??检 测, GLK ㄓ?, 非 GLK 时无条件返回 SUCCEED
//	if(nRet != SUCCEED)
//	{
//		nRet = CuttingWaitToStart(nRet); 	//可  否则 � 待 �  机 键  使 能 检 测
//		if(nRet == SUCCEED)
//			return PAUSE;			// 返 回 暂 停
//		else
//			return nRet;
//
//	}
//	//--------- 正 气 压 检  , 可以是其它机型 ---------------
//	nRet = pVacCheck();
//	if(nRet != SUCCEED) return nRet;
//	//--------- 负 气 压 检 ?只对 GLK , 其 SUCCEED ----------
//	// 气 压 设 定 (不能在 TSK_yield_TSK 中调用)
//	nRet = Glk_FZParaSet(0);	//设Ｆ, 铺   板 参 数 设 �, 有 机 型 检 测 , 气 ?设 定 (不能?TSK_yield_TSK 中饔?
//	if(nRet != SUCCEED) return nRet;	// � 回 出 错 ??
//	if(DSPnvac_set > 11) // 气 压 � 测,  <=11 不 用 检 测
//	{
//		F32 txp = DSPnvac_set;
//		if(!IsReachVacPress(txp,0))		//70%即可, 上升到 正常真空压 ;
//		{
//			F32 tms;
//			DisableInterrupt;
//			FuMoTimer = 0;
//			EnableInterrupt;
//		//----- 延 迟 等 待 ---------------
//			tms = m_Para.ExpandPara[142]; // 单位 0.5s
//			tms *= 50;	// ?10ms
//			if(tms < 1500)	tms = 1500;
//			while(tms > FuMoTimer )	// (FuMoTimer < 1500) 	// 15s
//			{
//				if(FuMoTimer%100 == 1)	ShowMessageA("                     "); // 闪 烁 显�
//				if(FuMoTimer%100 == 30)	ShowMessageA("Waitting pressure up!");//
//				if(IsReachVacPress(txp,0))	break;	//70% / 90% = 77.7% 即可, 上升?正常真空压 ;
//				DELAY_US(2000); // 2ms
//				//if(m_Pause)	return SUCCEED;  // 等气压时 无 暂停 响应
//				if(m_bStop)
//				{
//					ShowDspMessage("Cutting Cancel");
//					nRet = CANCEL;
//					FinishedDeal(&nRet); // 做取?动作
//					return nRet;  // 切割 前 有 取消键 , 则返�
//				}
//
//				if(FuMoTimer > tms-1)  // 75 * 0.2 = 15s
//				{
//					ShowDspMessage("Unreach set VAC!"); // Glk_nvac的 units400pa , *4后?100pa
//					return UNREACHVACERROR; // 5s
//				}
//			}
//
//			DELAY_US(20000); // 20ms
//			ShowMessageA("Cutting...");	// 显示等气压
//			DELAY_US(20000); // 20ms
//		}
//	}
//
//	//---------送料 , 过 窗   机 警 报 ,GLK 用  --------
//	if(IsMotorTransMaterials )	// 电 机 主 动 走 料 ,台达双机头时该设置无?
//	{
//		nRet = GetWAxisAlarm();
//		if(nRet != SUCCEED) return nRet;
//	}
//	//-------检测刀0是否是振动刀----------------BLADE0MUSTBEEOT-------
//	if(GetBladeNumBySocket(0) != EOTBLADE)
//		return BLADE0MUSTBEEOT;  // 多 裁 刀0 应设为 振�?
//	//--------------
//	SetBladeDirection(0,1);	//0的刀设
//	GLKEOTCenterOffsetSet();	// 肚坝氲逗蠓� 计算准?
//	//------- ?刀 � 刀 宽 检 测 -----------
//	if(!BladeWidthCheck())  return BLADEWIDTHTOONARROW;// 刀 宽 太 窄, 请 换 刀 , BLADEWIDTHTOONARROW
//
//	//---------------------------
//	if((m_Para.ExpandPara[228]&0x02)) ColdAirGun(1);		// GLK ㄓ? ?冷 气 枪 ( EK 自 动 ?效 )
//
//	return nRet;
//}
// --------- GLK  期 处 理  ----------------
//void GLKDealLast()  // GLK 后 期 处 理
//{
//	ResumeZhuangkongSpeed();  //GLK 专用 恢 ?钻 孔 速 度 , 因为换刀时会改变钻姿俣�
//	if((m_Para.ExpandPara[228]&0x02)) ColdAirGun(0);	// GLK 专用  关 冷  枪 ( EK 自 动 无 效 )
//	GLK_OnOffVibration(CurrentDownGrade,0);	//  GLK 专 用  	// 关    振 动 刀
//	// Glk_FZParaSet(1);	// 放在完成处理中 FinishDeal 中 设保制压, 铺助板参数设定,气 压 设 置 (不能在 TSK_yield_TSK 中饔?
//}
	extern int MillOn ;	// 铣刀开 , 提速用
//----------------- 切 割  ------------------
extern FixedAkibaseCheckandCal();
extern int socketUpDown(int bUp,int bWait); // 刀槽 抬起 / 落下 , 用 on 为抬起
//extern void DustOpenClose(int bOpen); // 开关 吸 尘器, 喷油
extern int bBKM_HEADON;
int FileCutting_B(void)
{
	int nRet;

	//------------- 压 料 气 缸 抬 起 ----------------
	//YaLiaoOn(0);//  气 缸
	//---- 落刀槽 -----------------------
	//if(m_Para.ExpandPara[186])	// 有刀槽
	//{
	//	nRet = socketUpDown(0,1); // 0 表示   1--等待,   BKM1 有 QUEUEOVER,SOCKETUNREACH,SOCKETUNCLOSED 等 3 种错误
	//	if(nRet != SUCCEED)		return nRet;
	//}
	//-------- 抬 刀  --------------
	NoRetAllPenUp();	// 无返回 抬刀 , 报警标志朐贚astErrorCode 中
	//--------- 正 气 压 检 测 , 可以是渌------------
//	nRet = pVacCheck();
//	if(nRet != SUCCEED) return nRet;
//	//---------刀智能检测 并等待-------------
//	FixedAkibaseCheckandCal();

	// 开吸尘器
	//--------- 准 备 切 割 ---------------------------
 	IniErrorVel();  	// 为 速 度 计 算 v03,kerr(30度转角系数)
	SetFinish(0);		// 设 已 开 始 ,(设未完成信号 )
	//ZFMFunction(1);		// 落下 再覆膜落下

	//------- 切割 ------------

	nRet = FileCutting_A();		// 切 割
	MillOn = 1;	// 下次 需 确 铣刀关 的 检测

	//------- 后期处理 -------------
//	if(bLastFileFinished) ZFMFunction(0);	// 切 割 完 成 则 抬 起  再 覆 膜
//	if(MachineModel == GLK_MACHINE) GLKDealLast();	// GLK 后期处理
//	//--------  关 吸, 或 喷油 -------
//	else	DustOpenClose(0);	// 开吸尘?, 只关 , 由 退出� 或 换刀关
	
	SetFinish(1);		// 设 非切割
	NoRetAllPenUp();	// 无返  抬刀 , lastErrorCode 中

	//-------------------------------
//	if(CutterModel != CutterModel_bak) CutterModel = CutterModel_bak;  // 自定义的 切割模式
	//if(bCutLevelCtr != 2)	AutoCutKey = 0; // 非 需 清  0 , 自动切割键
	return nRet;
}


extern 	int	LastErrorCode ; // 清 上 次 出 错 标 志
extern void ClearAllKeyFunc();

int FileCutting_D(void)
{
	int nRet;

	//m_Para_bak = m_Para;// HPGL 修改参数备份
	bErrorSaved = 1;	//切割 需 保存  标志 , 出错时需保存出
	LastErrorCode = SUCCEED; // 清 上 次 出 错 标  , 防止 上次 跋?到切割
	//SaveParaToBak();  // 开始切割时， 保存参数，为临时 参数 准备.  Cut first, save para for tmp para 备份 可修改参数的原始参数, HPGL 修改参数备份

	//------- 切 割 ----------
	
	nRet = FileCutting_B(); // 可芑嵝薷牟问�
	ClearAllKeyFunc(); //	清除 未响应的 功能表上的 事件
	
	//ResumeHpglParaOld(); // 恢复到未改变前的参数 (旧参数)

	return nRet;
}

extern int bAutoHigh[] ;		// 需  对刀 找高度 , 自动手动都可以
extern int IsCurrentSocketIOCtr();	// 取当前机头 是?IO 刂�

//int CuttingHighChk(int bUpYaLiao)	// 切割 高度检测, 若需定高度 则需 要对刀
//{
//	int nRet;
//
//	//------- 无 自动 换刀功能 不需要 高度 检测 ------
//	if(!m_Para.ExpandPara[186])	return SUCCEED;	// 无 自动 换 功能
//
//	// 是否是 电机  ( 否则 返回 成功, 不对刀 )
//	if(IsCurrentSocketIOCtr())	// 当前机  IO 控制
//	{
//		bAutoHigh[CurrentSocketNo] = 0;		// 切割 前必须 自动 对刀 一次
//		return SUCCEED;			// 不需要 自动对刀
//	}
//	// 是  对刀, 无蚍祷� 成功, 不对刀
//	if(!bAutoHigh[CurrentSocketNo])	return SUCCEED;	//
//
//	// 抬气缸
//	if(bUpYaLiao)	YaLiaoOn(0);// 抬 气
//
//	// 对刀
//	nRet = CuttingAdjustHigh();	// 懈钋暗� 由 ExpandPara[186] 带的  远?对刀, 找高度
//	if(nRet != SUCCEED)	 return nRet;// 不晒�
//	bAutoHigh[CurrentSocketNo] = 0;		// 前必须 ?对刀 一次
//	return SUCCEED;
//}
// #define LINELIFETEST
#ifdef LINELIFETEST
int LineLifeTest()  // 托 链 线 寿命 测试
{
	int nRet;
	F32 absx,absy;
	F32 vel = 2600.0/Precision; // 2.12m/s
	F32 acc = 1000.0/Precision; // 1.5G
	do{
		absx = 400.0/Precision;
		absy = 600.0/Precision;
		nRet = MoveTo(absx,absy,vel,acc,0);
		if(nRet != SUCCEED) { m_Pause = 0; m_bStop = 0; return nRet;}
		absx = 0.0;
		absy = 0.0;
		nRet = MoveTo(absx,absy,vel,acc,0);
		if(nRet != SUCCEED) { m_Pause = 0; m_bStop = 0; return nRet;}

	}while(1);
}
#endif 

void	LineLifeTestIni()  // 托 链 线 寿命 测试
{
#ifdef LINELIFETEST 
	ESTOP0;	// debug
	dspstatus = DSPCUTTING;	// 设为 测试 状态
#endif
}

int bPC_Syn = 0;

int FileCutting(void)
{
	int nRet,bbk;
	CPU_SR_ALLOC();
	
#ifdef LINELIFETEST 
	return LineLifeTest();
#endif

	bPC_Syn  = (m_Para.ExpandPara[77] & 0x01);
	//---- 报警检测 ---------

	nRet = IsAbleToCut(0); // � sp0 检?机头报警, 可清除机头报? 检测机头能否切割,无机头�
	if(nRet != SUCCEED) return nRet;
	
	//------- 切割 -----------
	bbk = FunCode;  // ４� 出错码用
	FunCode = FUNCCUTTING;	// 切割 功�
	if(Fun_Pause) {
		DisableInterrupt;
		Fun_Pause = 0;
		EnableInterrupt;
	}

	nRet = FileCutting_D();
	FunCode = FUNCUTEXITTING;	// 切割退出
	ErrorChkSave(nRet);  // 保存龃?
	FunCode = bbk;   // 恢复

	if(nRet == SUCCEED) printf("\n DSP idle.");
	else if(nRet > 1 && nRet != 3)	printf("\n DSP alarm"); // 3 表示 取消

	return nRet;
}

//------------------------------------------
void DelHpglEncode()// HPGL 线程不能调用, 只能其它 线程调用. 删除 解码 线程.
{
	INT8U os_err;

	if(HPGLENCODEPRIO == OSTCBCur->OSTCBPrio)	// HpglEncode 调用 则出错
	{
		ESTOP0; // 仿真用
		ErrorTrap(FUNCCALLERROR,0);	// HpglEncode 调用 则 锁住
	}
	//--------------------------------------------
	if( OSTaskDelReq(HPGLENCODEPRIO) == OS_ERR_NONE )	//  有 则 删除
	{
		//---- 出错  检测 ---------------
		OS_TCB  *pptcb = OSTCBPrioTbl[HPGLENCODEPRIO]; // HpglEncode 线程
		if(pptcb->OSTCBStat != OS_STAT_SUSPEND)	// 未 挂起 则出错
			ESTOP0; // 仿真用
		//-------- 删除 hpglEncode 挝�  ---------
		os_err = OSTaskDel(HPGLENCODEPRIO); // 删除 解码线程
		if(os_err != OS_ERR_NONE)
		{
			OSprintf("\nHpglDel:",os_err);
			//ESTOP0;	//ErrorTrap(FUNCCALLERROR); //  有 未知 错误, 锁住
		} 
	}
}

//PATHMOTIONPRIO
void DelHpglPath()// 删除 曲线 运动 线程.
{
	INT8U os_err;
	if( OSTaskDelReq(PATHMOTIONPRIO) == OS_ERR_NONE )	//  有 则 删除
	{
		ESTOP0;	// 仿真 用, 程序到此 则徽�
		os_err = OSTaskDel(PATHMOTIONPRIO); // 删除 解码线程
		if(os_err != OS_ERR_NONE)
		{
			OSprintf("\npathDel:",os_err);
			//ESTOP0;	//ErrorTrap(FUNCCALLERROR); //  有 粗� 错误, 锁住
		} 
	}
}

void ClearLastCutFile() // 清除上次切割 , 注意, 若 main 挂起 需唤醒 main
{
	CPU_SR_ALLOC();
	DelHpglPath();	// 删除 曲线运动 程序
	DisableInterrupt;
	bLastFileFinished = 1; // 设切割完成标志
	ClrAllMotionCode();	// 清 运动队列
	EnableInterrupt;
}
//---------------------------------------
extern int IsTskActivite(int prio); // 检测 线程是否 为激活状态, 非休眠

int StartHpglEncode()  //   HpglEncode_TSK, 挂起 主线程
{
	INT8U os_err;
	INT8U nRet = 0xFF;  // 祷� 0xFF 则死锁
	int val = SUCCEED;
	
	//----- HpglEncode_TSK 存在 则唤醒, 否则 建立 ----------
	if( OSTaskDelReq(HPGLENCODEPRIO) == OS_ERR_TASK_NOT_EXIST)	// OS_STAT_SUSPEND 不存在
	{
		if(CreateHpglEncode(&nRet) != OS_ERR_NONE)  // 建立
		{
			ErrorTrap(FUNCCALLERROR,0);	// 不成功 则 死 锁
		}
	}
	//------ 初始返回 值 ---------
	OSTaskRegSet(HPGLENCODEPRIO,0,val,&os_err); // 设初值 SUCCEED
	if(os_err != OS_ERR_NONE)
	{
		OSprintf("\nSetVal:",os_err);
		//ESTOP0;	//ErrorTrap(FUNCCALLERROR); //  有 未知 错�, 锁住
	} 
	//-----唤醒 切割 线程 ---------
	os_err = OSTaskResume(HPGLENCODEPRIO);	// 唤醒  文件 切割 线程
	if(os_err != OS_ERR_NONE ) // && os_err != OS_ERR_TASK_NOT_SUSPENDED
	{
		OSprintf("\nResumHpgl:",os_err);
		//ESTOP0;	//ErrorTrap(FUNCCALLERROR); //  有 未知 错误, 锁住
	} 
	//----- 挂 起 自己(Main) , 等待 HpglEncode_TSK 唤醒 main --------
	if(IsTskActivite(HPGLENCODEPRIO)) { // hpgl 已激活 则挂起自已, 否则跳过. 因为 HPGL 优先级高, 可能已休眠自已
		os_err = OSTaskSuspend(MAINAPPPRIO);	//挂 起  主程序, OS_PRIO_SELF 挂 起 自己 ( 主程序)
		if(os_err != OS_ERR_NONE)
			OSprintf("\nSuspMain:",os_err);
	}else{
		ESTOP0;	// hpgl 文件 已快速完成
		printf(" HPGL_FAST_EXIT ");
	}
	//-----main 换叫押?先 取 返回 ?----------
	val = OSTaskRegGet(HPGLENCODEPRIO,0,&os_err); // 设初值 SUCCEED
	if(os_err != OS_ERR_NONE)
	{
		OSprintf("\nGetRet:",os_err);
		//ESTOP0;	//ErrorTrap(FUNCCALLERROR); //  有 未知 错误, 锁住
	} 
	//------ 判断是否需 删除 解码线程 ---------
	if(val == PAUSE && m_bStop)  val = CANCEL;
	if(val == SUCCEED || val == CANCEL )	// 完成 或取消 则删除
	{
		ClearLastCutFile(); //  线程退 出时 设置。  bLastFileFinished = 1, 设 切割完成标志 表示不能再切割
		DelHpglEncode();	// 删除解胂叱�
	}
	return val;
}






extern int DintCnt;	//interrupt count


//void MutexAreaINI(void)  // 互斥信号初始化, 双横梁用
//{
//	I32 xm = m_Para.ExpandPara[144]*2;	// 奖都鼻?
//	I32 ABlen,EmgAreaPls;
//	ABlen = xm* 200  ;	// 2mm --> 0.01mm
//	ABlen += PlotLength;  // 双横梁长度 , units: 0.01mm
//	ABZone = ABlen;  // pc 发来, units: 0.01mm , 双横梁 ざ?
//	AZone = PlotLength/2;  //pc , units: 0.01mm
//	CZone = 100;	//AZone/3; // pc 发来, units:0.01mm
//	AZone1 = 0L; // IO units: 5cm
//	AZone2 = AZone; // pc 发来, units:0.01mm
//	CountAche=0;
//	MutexIn1last=MutexIn_1;
//	MutexInlast=MutexIn;
//	AZonePls = (F32)AZone/100.0/Precision; // 0.01mm--> pps
//	CZonePls = (F32)CZone/100.0/Precision;
////	Absxlast = 0;
//
//	//------ 分层分区 ---------
//	MutexPauseArea = 3;
//	// 设置 A 区长? ?运算
//	DualBeamVarBlock.AZonePls = AZonePls;  // 注 AZonePls 是范围 值
//	// --- 急停区 pps -----
//	EmgAreaPls = (I32)m_Para.ExpandPara[144] * 2; //2mm->mm 最小急停范围
//	EmgAreaPls = (F32)EmgAreaPls/Precision; // mm --> pps
//
//	//--------- , 参朐硕沏 -------------
//	//AZonePls -= EmgAreaPls;
//	DualBeamVarBlock.Zone0Val = AZonePls;	// C0 即 Zone0 呓�
//	DualBeamVarBlock.Zone1Val = AZonePls - EmgAreaPls;	// C1 即 Zone1 呓?
//	DualBeamVarBlock.Zone2Val = AZonePls - 2*EmgAreaPls;// C2 即 Zone2 边界,独立区边缘 , 值最小
//	//------ AZone 15cm 判断 , 单机懈� 榭�, 有相撞风险  -------
//	if(DualBeamVarBlock.Zone0Val < _15cmpls)  // 10cm 	从机卸? 因为主机肯定满 足 条�
//		DualBeamVarBlock.Zone0Val =	_15cmpls;	// 强制最小值, � 暂停 使用
//	if(DualBeamVarBlock.Zone1Val < _15cmpls)  // 10cm 	从机判断, 因为主机肯定满足条件
//		DualBeamVarBlock.Zone1Val =	_15cmpls;	// 强制最小值, 够 暂� 使用
//	if(DualBeamVarBlock.Zone2Val < _15cmpls)  // 10cm 	从机判断, 因为主机肯定满足条件
//		DualBeamVarBlock.Zone2Val =	_15cmpls;	// 强制最小值, 够 暂停 使用
//	DualBeamVarBlock.Plotlen = DualBeamVarBlock.Zone0Val + 200;	//
//	//------ 交 汇区 柙龃?_15cmpls, 用作 暂；撼迩?-------- _15cmpls = 10cm
//	DualBeamVarBlock.Zone2Val_buf = DualBeamVarBlock.Zone2Val+_15cmpls*0.5; // 2 是 座标最小的
//	DualBeamVarBlock.Zone1Val_buf = DualBeamVarBlock.Zone1Val+_15cmpls*0.5;
//	DualBeamVarBlock.Zone0Val_buf = DualBeamVarBlock.Zone0Val+_15cmpls*0.5;  // 0 座标是最大的
//
//	//-------- 区域值 -------------------
//	DualBeamVarBlock.ABeamArea 		= 3;   // 本横梁所在区域值
//	//DualBeamVarBlock.ABeamArea_B 	= 3; // 本横梁 避让 用 区域值.
//	DualBeamVarBlock.BBeamArea 		= 3;	  // 对向横梁所在区域值
//	DualBeamVarBlock.lastABeamArea	= 3;
//	DualBeamVarBlock.lastABeamArea_B= 3;
//	DualBeamVarBlock.lastBBeamArea	= 3;
//
////	DualBeamVarBlock.bDecvel = 0;	// 禁止 减速
//
//}

//void MutexSingleINI(void)  // コ庑藕懦跏蓟? 双横梁用
//{
//	bMutexActive = 0; // 互斥信号激活标志
//	CountAche=0;
//	MutexIn1last=MutexIn_1;
//	MutexInlast=MutexIn;
//	AZonePls = AZone;
//	CZonePls = CZone;
////	Absxlast = 0;
//	bMutexPauseLock = 1;	// 初始化 锁定 区域变化, 不理会 区域变?
//	bCuttingMutexPause = 0;	// 只切割时用,  懈?互斥暂停
//}


extern bool Readencoder_Direct_W(void);

//------------双横梁 互斥藕?检测用 ---------------------
//extern int SetMutexOut1_A(int bOn);
//extern void SetMutexOut_A(); // 同 步 及 ?斥 信 号 检 测

//SetTemplatePlotLength;
//int SetDualBeamZone() // 注 Apps,Cpps 都是范围 值
//{
//	I32 xlen;
//	I32 EmgArea,EmgAreaPls,EmgA;
//	F32 C0zone; //Hzone;
//	//------------------------------------------
//	if(CardModel == 0)	return  SUCCEED;	 // 单卡模式不需重设
//	if(CZone < 0)	CZone = 0;
//	if(AZone2< 0) 	AZone2 = 0;  // 来自 PC
//
//	//----------------E144 参数 的值为两距离的一半 ----------------------------------
//	EmgA = EmgArea = (I32)m_Para.ExpandPara[144] * 200; //2mm->0.01mm 最小急停范围
//	EmgArea *= 2;	// 2 倍, 因为双横为 双份 急停� , 从崃河�
//	//EmgA -= 5000;	// 减 6cm
//	if(EmgA < 5000)	EmgA = 5000;	// 最小 6cm
//	//Hzone = CZone/2;  // + _15CM*200; // 0 区 撼?= 半 换闱?+ 2 倍 急停区
//	//C0zone = EmgA/2 - Hzone; // 最少一个 急停区
//	//if(C0zone < 0.0)	C0zone = 0.0;  //C0zone 为 交汇 区补偿值
//	C0zone = 0.0;	 //C0zone 为 交汇 区补ブ?
//	//------------------------------------------------
//	xlen = AZone2 + CZone;  //主梁 范围: 独立区 + 交汇
//	if(xlen > PlotLength)  // 髁撼?> PlotLength ?, 主梁 A+B>PLOTLENGTH , 主从都会报警
//	{
//		return AandCLargeLENGTH; // 返回 A+B>PLOTLENGTH, 大于机器长度
//	}
//	if(CardModel == 1)	// 是主卡吗 , 骰?
//	{
//		if(AZone2 < (EmgA+(_15CM*100)+C0zone) )  // units: 0.01mm 主机 独⑶?<  急停范围 + 10cm 则报警
//			return 	AZONETOOSMALL;	// 返回 独立太小, 不够 暂停 使用
//		AZone = AZone2; // 设置独立区 为 PC 发来的 AZone2
//		PlotLength=xlen;  // 设置ざ?
//	}
//	else  // 从机 警报 , 重新计算 AZone , ABZone 为双崃旱某度 , From PC
//	{
//		I32 ABlen;
//		I32 x2 = AZone2/5000;  // 检测 AZone2 (来自PC) 莸恼�?
//		I32 db = labs(AZone1-x2);
//		//-------- AZone1 与 AZone2  一致检测 ------
//		if(db >=3 ) return MUTEXERRORTOLARGE; // DSP 与 PC 的交汇区不一致 .
//
//		//------- 双横梁 长度 与 文件长度 一致性检� ----------
//		ABlen = EmgArea + PlotLength;	// 双横梁长度 units: 0.01mm
//		db = labs(ABlen-ABZone);
//		if(db >= 300 ) return DOUBLEBEAMLENERR; //3mm 误差  DSP 与 数据 的最大长度 lenX 不一致 .(计算交汇区的依据
//
//		//计算 PlotLength ,由   xlen 为主 梁 全机长度
//		AZone = ABZone - xlen; // 设 从机 独� 区, xlen 为主机全机长度
//		if(AZone < (EmgA+(_15CM*100)+C0zone) )  // units: 0.01mm 主机 独 立区 <  急停范围 + 10cm 则报警
//			return 	AZONETOOSMALL;	// 返回 独立太小, 不够 暂停 使用
//		PlotLength = AZone + CZone; // 设置长度 , 机器切割长度  units:0.01mm
//	}
//
//	//---独立湫�, AZone 转为 pls , 懒区需技蓖Ｇ?, 运动时不嶙� ---
//	xlen = AZone - C0zone;	// units:0.01mm ,C0zone 为 交汇 区补ブ�
//	xlen /= 100;	// units:mm
//	xlen /= Precision; // mm --> pls
//	AZonePls = xlen;  // 计算 独立区 转为 pps
//	// 设置 A 区长度, 不参与 运动计?
//	DualBeamVarBlock.AZonePls = AZonePls;  // 注 AZonePls 是段?值
//	// --- 急停区 pps -----
//	//EmgAreaPls = (I32)m_Para.ExpandPara[144] * 2; //2mm->mm 最小急停范围
//	EmgAreaPls = (F32)EmgA*0.01/Precision; // 0.01mm --> pps
//	//minx = GetMaxOffsetXpps()+2*EmgAreaPls+_15cmpls; // 最小独立区
//
//	//--------- 设置 ,  -------------
//	DualBeamVarBlock.Zone0Val = AZonePls;	// C0 即 Zone0 边界
//	DualBeamVarBlock.Zone1Val = AZonePls - EmgAreaPls ;	// C1   Zone1 边界
//	DualBeamVarBlock.Zone2Val = AZonePls - 2*EmgAreaPls ; //+ 30.0/Precision ;// C2 即 Zone2 边�,  , 值最小
//	//------ AZone 15cm 判断 , 单机切割 情况, 有相撞风险  -------
//	if(DualBeamVarBlock.Zone0Val < _15cmpls)  // 10cm 	从机判断, 因为主机肯定满足条件
//		DualBeamVarBlock.Zone0Val =	_15cmpls;	// 强制最小值, 够 暂停 褂?
//	if(DualBeamVarBlock.Zone1Val < _15cmpls)  // 10cm 	机判? 因为主机肯定满足条件
//		DualBeamVarBlock.Zone1Val =	_15cmpls;	// 强制最小值, 够 暂停 使用
//	if(DualBeamVarBlock.Zone2Val < _15cmpls)  // 10cm 	从机卸�, 因为主机肯定满足条?
//		DualBeamVarBlock.Zone2Val =	_15cmpls;	// 制最值, 够 萃?使用
//	//------ � 汇区 需增大 _15cmpls, 用作 暂；撼迩?10cm--------
//	DualBeamVarBlock.Zone2Val = DualBeamVarBlock.Zone2Val-_15cmpls; // 2 是 座标
//	DualBeamVarBlock.Zone1Val = DualBeamVarBlock.Zone1Val-_15cmpls;
//	DualBeamVarBlock.Zone0Val = DualBeamVarBlock.Zone0Val-_15cmpls; // - 20/Precision;  // 再向退 2cm 0 晔亲畲蟮?
//	// 互斥后, 停靠 检测用 暂停用
//	CZonePls = (CZone-5000) * 0.01/Precision; // 缩小 5cm
//	if(CZonePls < 200) CZonePls = 200;
//	DualBeamVarBlock.Plotlen  = DualBeamVarBlock.Zone0Val+CZonePls ;	//	// (F32)PlotLength/100.0/Precision;	// 0.01mm-->pps
//	DualBeamVarBlock.Zone2Val_buf = DualBeamVarBlock.Zone2Val+_15cmpls*0.5; // 2 是 座标最〉?
//	DualBeamVarBlock.Zone1Val_buf = DualBeamVarBlock.Zone1Val+_15cmpls*0.5;
//	DualBeamVarBlock.Zone0Val_buf = DualBeamVarBlock.Zone0Val+_15cmpls*0.5;  // 0 座标是最大的
//	return SUCCEED;
//}



//void FreshOtherSideArea()	// 取对方所在
//{
//	int x;
//	x = 0;
//	if(MutexIn  == MUTEXON)	x = 1;	// 高位, 对方所在?
//	else					x = 0;
//	x <<= 1;	//笠?1 位
//	if(MutexIn_1== MUTEXON) x |= 0x01;  //低位, 0  表示 互斥
//	else					x |= 0x00;
//	if(x != DualBeamVarBlock.BBeamArea) 	ShowMutexMessage();	// 显示 区域 信息
//	DualBeamVarBlock.lastBBeamArea = DualBeamVarBlock.BBeamArea;
//	DualBeamVarBlock.BBeamArea = x;
//}
//void GetAreaValue(F32 *pX0pps,F32 *pX1pps,F32 *pX2pps,F32 *maxXpps)
//{
//	I32 x0,x1,x2,maxX;
//	F32 offsetx;
//	F32 nBAreapps;
//
//	nBAreapps = 0.0; // 最多超 出 的距离 先设为0
//	// 因为 效率, 封锁, 但0 区 有相撞风险
//	//if(DualBeamVarBlock.BBeamArea == 0) nBAreapps = GetMaxOffsetXpps(); // 对方在 0 区, 最多超 出 的距离
//
//	offsetx = GetCurrentOffsetXpps();
//	offsetx += nBAreapps;
//	x2 = DualBeamVarBlock.Zone2Val-offsetx;
//	if(x2 < _15cmpls)  x2 = _15cmpls;// 10cm
//	x1 = DualBeamVarBlock.Zone1Val-offsetx;
//	if(x1 < _15cmpls)  x1 = _15cmpls;// 10cm 	从卸, 因为主机肯定满闾跫�
//	x0 = DualBeamVarBlock.Zone0Val-offsetx;  // x0 座标是最蟮?
//	if(x0 < _15cmpls)  x0 = _15cmpls;// 10cm 	从机判断, 因为主机肯定满 足条件
//	maxX = DualBeamVarBlock.Plotlen-offsetx;
//	if(maxX < _15cmpls)  maxX = _15cmpls;// 10cm 	从机判断, 因为主机肯定满足条件
//	*pX0pps = x0;
//	*pX1pps = x1;
//	*pX2pps = x2;
//	*maxXpps = maxX;
//}
//void GetAreaValue_buf(F32 *pX0pps,F32 *pX1pps,F32 *pX2pps)
//{
//	I32 x0,x1,x2;
//	F32 offsetx;
//	F32 nBAreapps;
//
//	nBAreapps = 0.0; // B 横梁 最多超 出 的距离 先设为0
//	// 蛭?�, 封锁, 但0 区 有相撞风险
//	//if(DualBeamVarBlock.BBeamArea == 0) nBAreapps = GetMaxOffsetXpps(); // 对方在 0 区, 最多超 出 的距离
//
//	offsetx = GetCurrentOffsetXpps();
//	offsetx += nBAreapps;
//	x2 = DualBeamVarBlock.Zone2Val_buf-offsetx;
//	if(x2 < _15cmpls)  x2 = _15cmpls;// 10cm
//	x1 = DualBeamVarBlock.Zone1Val_buf-offsetx;
//	if(x1 < _15cmpls)  x1 = _15cmpls;// 10cm 	从机判断, 因为主隙闾跫?
//	x0 = DualBeamVarBlock.Zone0Val_buf-offsetx;  // x0 座标是畲蟮?
//	if(x0 < _15cmpls)  x0 = _15cmpls;// 10cm 	从卸? 因为主机肯定满足条件
//	*pX0pps = x0;
//	*pX1pps = x1;
//	*pX2pps = x2;
//}

//F32 GetParPos() // 取停
//{
//	F32 parkpos;
//	F32 offsetx;
//	F32 nBAreapps;
//
//	offsetx = GetCurrentOffsetXpps(); // 当前 刀具 偏移值 (参数值)
//	//  nBAreapps 采用 offsetx, 前提是 对方使用 相同的刀具 及偏移
//	nBAreapps = offsetx;	//GetMaxOffsetXpps(); //采?offsetx, 前提?对方使用 相同的刀具 及偏? 对方在 0 区, 最多超 出 的嗬?
//	parkpos = DualBeamVarBlock.Zone2Val_buf- offsetx - nBAreapps;
//	parkpos = FtoINT(parkpos);
//	if(parkpos < 0.0) parkpos = 0.0;
//	return parkpos;
//}
//
//int GetLocalArea(I32 absx)	// 取本?absx 所在区域
//{
//	F32 x0,x1,x2,maxX;
//
//	GetAreaValue(&x0,&x1,&x2,&maxX);
//
//	if(dspstatus == DSPCUTTING)
//	{
//		if(absx > x0)			return 0;  // 0 区座标是最大的
//		else if(absx > x1) 		return 1;
//		else if(absx > x2)		return 2;
//		else					return 3;	// 3 区座标是最小的
//	}
//	else
//	{
//		if(absx >= maxX)		return -1;
//		else if(absx > x0)		return 0;  // 0 蟮?
//		else if(absx > x1) 		return 1;
//		else if(absx > x2)		return 2;
//		else					return 3;	// 3 区座标是最小的
//	}
//}
//
//int GetLocalArea_Buf(I32 absx)	// 取本地 absx 所在区域
//{
//	F32 x0,x1,x2;
//
//	GetAreaValue_buf(&x0,&x1,&x2);
//	if(absx > x0)			return 0;  // 0 晔亲畲蟮?
//	else if(absx > x1) 		return 1;
//	else if(absx > x2)		return 2;
//	else					return 3;	// 3 区座标?
//}

//---------------------------------------------

//---------- 写本机所有区域 -------
extern bool WriteSP2OUT(int bQuick); //Only use in main 向 FPGA 写入 SP2 涑鲂藕?
extern 	bool WriteSP2OUT_Real(); //Only use in main 向 FPGA 立即 写入 SP2 涑鲂藕?
//int SetLocalArea_B(int AreaNo,int bReal)  // 设置本机所在区域  , 中断程虻饔?使用 非实时, 否则出错
//{
//	int nRet;
//	int x0,x1;
//	if(AreaNo > 3)	AreaNo = 3;
//	if(AreaNo < 0)  AreaNo = 0;
//	x0 = MutexOut;
//	x1 = MutexOut_1;
//	if((AreaNo & 0x02)) 	MutexOut = 0;  // 臀?
//	else					MutexOut = 1;
//	if((AreaNo & 0x01)) 	MutexOut_1 = 0;	// 高位
//	else					MutexOut_1 = 1;
//	if(bReal)	nRet = WriteSP2OUT_Real(); // 该写入, 有关中断动作, Only use in main 向 FPGA 立即 写入 SP2 输鲂藕�
//	else		nRet = WriteSP2OUT(1);	//快?队� 写入  , 中断使用
//	if(!nRet) {MutexOut = x0; MutexOut_1 = x1; }	// 不成υ蚧乖?
//	return nRet;
//}
//
//int SetLocalArea_A(int AreaNo)  // 设置本机所在区域  , 实时
//{
//	int nRet;
//
//	if(!bMutexReady)			return FAILED;	// 未准备好 , 则返回 失败
//	if(AreaNo < 0) 	AreaNo = 0;
//	if(AreaNo > 3)	AreaNo = 3;
//	nRet = SetLocalArea_B(AreaNo,1);	// 实时
//	if(nRet) // 成功
//	{
//		if(AreaNo != DualBeamVarBlock.ABeamArea) 	ShowMutexMessage();	// 显示 区域 畔�
//		DualBeamVarBlock.lastABeamArea = DualBeamVarBlock.ABeamArea;	// 保嫖弦淮蔚奈恢�
//		DualBeamVarBlock.ABeamArea = AreaNo;	// 保存当前位?
//		//if(AreaNo == 0)
//		//	printf("0 ");
//		return 	SUCCEED;
//	}
//	return QUEUEOVER;	// 返回 队列 满
//
//}
//
//// 本机互斥信号的设置
//int SetLocalArea(int AreaNo)  // Onley use for motioncmd  设置本机所在区域  , 返回值是出错码, SUCCEED 为晒?
//{
//	int nRet;
//	if(AreaNo < 0) 	AreaNo = 0;
//	if(AreaNo > 3)	AreaNo = 3;
//	if( AreaNo == DualBeamVarBlock.ABeamArea)	return SUCCEED; 	// 在同一位�, 则直接返回 晒?
//	 // 不谕晃恢� , 需设置
//	nRet = SetLocalArea_A(AreaNo);  // 实时
//	return nRet;
//}
//
//void SynLocalArea()	// 同步 当前 Absx 那?
//{
//	if(CardModel != 0)	// 双横梁, 设为 0 区, 并 锁定
//	{
//		int AreaNo;
//		AreaNo = GetLocalArea(Absx);	// 取本地 absx 的 区域
//		SetLocalArea_A(AreaNo); // 设置 本导仕?区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//	}
//}

//
//int IsMutexing(int AreaNo )	// 检测 互斥跫?是否成功 , 对向横梁可能 退出互斥区域
//{
//	FreshOtherSideArea();	// 刷新 并 保存 对向横谇� 到 DualBeamVarBlock.BBeamArea
//	if((AreaNo + DualBeamVarBlock.BBeamArea) < 3) 	return 1; // 设暂停 避让 信号
//	else										  	return 0;
//}
//
//int DxMutexing_Check(I32 preAbsX,int bGet) //absx为绝对座标, 糜手动移动, 座标志互斥吗
//{
//	int AreaNo,nRet;
//	I32 dx;
//
//	dx = preAbsX - Absx;
//	if(dx <= 0L)	return 0;	// 返回 不互斥
//	AreaNo = GetLocalArea(preAbsX);	// 取本地 absx 的 区域 , AreaNo 可能 = -1
//	nRet = IsMutexing(AreaNo);
//	//--- 丛萃? 需设置 本机 横梁 所在 新 ?--------
//	if(!bGet)	SetLocalArea_A(AreaNo); // 设置 本机实际所在 区?, 并保存到 DualBeamVarBlock.ABeamArea 中
//	return nRet;
//}
//
//
//// 返回 0 则成? 其它值表示失败
//int QuestMutexMove_A(I32 absx)  //Only use for IDLE, 只使用于空闲,  手柄. 点动 等 互斥 检测
//{
//	int nRet; // MUTEXSINGLEERR
//	if(!MutexIn1Good || !bMutexActive)   return 1;	// 不成功
//
//	nRet = DxMutexing_Check(absx,1); // 设当� 座标, 并检测 互斥 标志
//	return nRet;
//}
//
//int IsOtherSideAzone()	// 与 QuestMutexMove 类似,  对方是否在 Azone
//{
//	if(CardModel == 0)					return 1;	// 非双横梁 则直接 返回 1 , 成功
//	FreshOtherSideArea();	// 刷新 并 保存 对向横所谇� 到 DualBeamVarBlock.BBeamArea
//	if(DualBeamVarBlock.BBeamArea == 3)	return 1;
//	else								return 0;
//}
//
//int QuestMutexMove(I32 absx)  //与 IsOtherSideAzone类似, dx 为绝对座标, 会自动 觳?是否撬崃� , Only use for IDLE, 皇褂糜诳障?  手柄. 点动 等 互斥 觳?
//{
//	int nRet;
//	if(CardModel == 0)	return SUCCEED;  // 非
//	nRet = QuestMutexMove_A(absx);
//	if(!nRet)	return SUCCEED;  // 0 表 成功
//
//	if(!MutexIn1Good || !bMutexActive)   return MUTEXSINGLEERR;	// 返回信号线有问题
//	return  MUTEXOTHERMACHINE;  // 返 コ�
//}

//extern int GetByteStr_Dec(char *str,U16 value);
//void ShowMutexMessage()
//{
//	//int i,cnt;
//	//char MessageStr[20];
//	int cnt;
//	cnt = DualBeamVarBlock.ABeamArea + DualBeamVarBlock.BBeamArea;
//	ssprintf(" %-5hd+%-5hd=%-5hd",DualBeamVarBlock.ABeamArea,DualBeamVarBlock.BBeamArea,cnt);
//	//i = 0;
//	//MessageStr[i++] = ' ';
//	//i += GetByteStr_Dec(&MessageStr[i],DualBeamVarBlock.ABeamArea);
//	//MessageStr[i-1] = '+';
//	//i += GetByteStr_Dec(&MessageStr[i],DualBeamVarBlock.BBeamArea);
//	//MessageStr[i-1] = '=';
//	//cnt = DualBeamVarBlock.ABeamArea + DualBeamVarBlock.BBeamArea;
//	//i += GetByteStr_Dec(&MessageStr[i],cnt);
//	//MessageStr[i++] = 0;
//	//printf(MessageStr);
//}
extern int MainBoardNo;
void ShowMainBoardMessage(int no)  //显示主板型号, str 最多 30 字符
{
	char *pStr;

	printf("MainBoard: ");
	switch(no)
	{
		case 0:
			pStr = "V2.0 without CAN,XIN9 SPI-DO"; 
			break;
		case 1:
		default:
			pStr = "V2.1 with CAN,XIN12 SPI-DO" ;
			break;
	}
	printf(pStr);
}

//void MutexPauseCheck(I32 dx)	// 指令级 生成 互斥 暂停 曛?
//{
//	//int nRet;
//	int AreaNo;
//	I32 preAbsX;  // 要到?X 值
//	//char MessageStr[20];
//
//	//-----------------------------
//	FreshOtherSideArea();	// 刷新 并 保存 对向横所在区域 到 DualBeamVarBlock.BBeamArea
//	// 绝对座标
//	preAbsX = Absx + (I32)dx;	// 所到绝对座标
//	// 需到区域
//	AreaNo = GetLocalArea(preAbsX);	// 取本地 absx 的 区域 ,与实际区不同 , 切割时, 3<=AreaNo >= 0
//
//	if(bMutexPauseLock)	return ;  // 锁定时不需设置 暂停
//
//	//------ 切割状态的互斥暂停 -----------
//	if(dspstatus == DSPCUTTING)		// 切割状态
//	{
//		if(bCuttingMutexPause)	// 避让时, 若无互斥 则 产生互斥暂停号
//		{
//			if(AreaNo > DualBeamVarBlock.ABeamArea)	// 防对方暂停, 浪费时间
//				SetLocalArea(AreaNo); //噶钣? 柚� 本导仕� 区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//			if((targetMutexArea + DualBeamVarBlock.BBeamArea) >= 3) // 无需 避 让
//			{
//				Mutex_Pause = 1;	// 设暂停  信号,
//				return ;			// 返回
//			}
//		}
//		else	// 需 互斥 , 产生 互斥 暂停
//		{
//		//------适用� 主从机 , 互斥检测 ----------
//			if((AreaNo + DualBeamVarBlock.BBeamArea) >= 3) // 无互斥
//			{
//				SetLocalArea(AreaNo); //指令用, 设置 本机实际所在 区域 , 并保存?DualBeamVarBlock.ABeamArea 中
//				if( targetMutexArea == -14)	// 有 未煊Φ??肭?
//				{
//					printf(" Cancel Mutex Resp ");
//					targetMutexArea = AreaNo;	// 取消 顺?响应, 保存 目标区
//				}
//			}
//			else  // 需 互斥
//			{
//			//------ ==1,2 互斥 , 情况--- 0,1,2 等 3种情况  ---互斥----
//				if(AreaNo != 0)	targetMutexArea = AreaNo;
//				switch(AreaNo)
//				{
//					case 0:	// 1-->0, 0-->0, 不 避 让 , 对方 2
//				//---------- 0 区响应后 = -14, 只煊�,哪怕对方退?, 本机У扼就 立?避让 ---------------------------------------
//						if(targetMutexArea == -14) 	// 抬刀后暂停 , 成功后 , targetMutexArea 会自动改变
//						{
//							printf(" Resp");//SetLocalArea(AreaNo); //指令�, 柚?本导仕?区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//							if(CurrentDownGrade < 2 )	// 抬刀   紧急暂� , 保?切割完整性, 岣咔懈钚Ч?
//							{
//								printf(" Mutex avoid "); 	// 请求避让
//								targetMutexArea = AreaNo;	// 保存 目
//								bMutexPauseLock = 1;	//  不再设置区域 , 直到停下 后 , 再检测是袂�?
//								Mutex_Pause = 2;	// 请求避让的 暂１曛�, 设暂停 避让 信号
//							}
//						}
//				//---- <=2 时互斥,  0,1 --- 1,0 --- 0,0 --- 互斥 ------
//						else if((AreaNo + DualBeamVarBlock.BBeamArea) < 2) // 对方 1, ?1-->0 ?0-->0  ; 请 求 让 ?  设暂停 避让 信
//						{ // 请 求 ?位
//							printf("\n Mutex Resp: ");//SetLocalArea(AreaNo); //指令用, 设置 本机实际所在 区域 , ⒈４娴?DualBeamVarBlock.ABeamArea 中
//							targetMutexArea = -14;	// 抬刀后暂停
//						}
//						break;
//					case 1:	// 2-->1  避 让 , 1-->1 从 避 让 ,
//						if((AreaNo + DualBeamVarBlock.BBeamArea) < 2)   //==1   对方 0, 已 2-->1 或 0-->1 ,1-->1 ;	对方 =0,   请 求 让 �,  设暂停 避让 信号
//						{
//							if(dx > 0.0) // 不包括 落刀 ,设置 紧急 暂停
//							{
//								printf("\n Mutex1 EMG_Pause");   // use for debug
//								targetMutexArea = AreaNo;	// 保存 目标区
//								bMutexPauseLock = 1;	// 锁定 , 不再设置区域 , 直到停下 后 , 再检测欠袂宄�
//								Mutex_Pause = 1; return;	// 设暂停 苋?信号
//							}
//						}
//						else if(AreaNo < DualBeamVarBlock.ABeamArea)	// 2-->1 变小, 小诘鼻扒域 , 需启动 暂?避让检测
//						{
//							printf("\n Mutex2->1 Pause");   // use for debug
//							targetMutexArea = AreaNo;	// 保存 目标区
//							bMutexPauseLock = 1;	// 锁定 , 不勹置区域 , 直到停下 后 , 再检测是否清除
//							Mutex_Pause = 1;	// 设暂停 避让 信号
//							return ;			// 返回
//						}
//						else  //  1-->1 互斥, if(DualBeamVarBlock.ABeamArea == AreaNo)	//1-->1 互斥补破坏 的处理, 冲过暂停线,
//						{ //---- 从机  让 --
//							if(dx > 0)	// maxdx && CardModel == 2  //则从鞫苋? 10 的回退速度  速度太小 , 需设互斥
//							{
//								printf("\n Err Area=2,Mutex_1 Pause");   // use for debug
//								targetMutexArea = AreaNo;	// 保存 目标区
//								bMutexPauseLock = 1;	// 锁定 , 辉偕柚螟�?, 钡酵Ｏ?后 , 再检测是否清除
//								Mutex_Pause = 1;	// 设暂停 避让 藕?
//								return ;			// 返回
//							}
//							printf(" Area=2,1_Ret "); // 回退
//						}
//						break;
//					case 2:	// 3-->2  避 让 , 2-->2  避 让, (无 1-->2), 对方 0
//					default:  // 不可能出现 <2 情形 , 不可能有 AreaNo+DualBeamVarBlock.ABeamArea<2 的情形
//						if(AreaNo < DualBeamVarBlock.ABeamArea)	// 3-->2 变小, 小于当前区域 , 需启动 暂停 避让检测
//						{
//							printf("\n Mutex3->2 Pause");   // use for debug
//							targetMutexArea = AreaNo;	// 保存 目昵?
//							bMutexPauseLock = 1;		// 锁定 , 不再设置区域 , 直到Ｏ?后 , 再检测是否清除
//							Mutex_Pause = 1;			// 设萃?避让 信号
//							return ;					// 返回
//						}
//						else  // 2-->2 互斥  , 主动让 另一横梁
//						{
//							int  areano,bSetMpause=0;
//							areano = GetLocalArea_Buf(preAbsX);
//							if( dx <= 0.0)	bSetMpause = 0; // 非 靠近 不 萃?
//							else
//							{
//								if(areano > AreaNo )  // 在缓迩� , 0.6m 蛟萃?
//								{
//									if( dx>40 && Mv0 > (600.0/Precision))	bSetMpause = 1;  // 6cm/s 靠近 则暂停
//									else									bSetMpause = 0;
//								}
//								else bSetMpause = 1;  // 非缓冲区  一?暂停 /
//							}
//							if(bSetMpause)	// (dx > maxdx) // >10cm/s 则互斥
//							{
//								printf("\n Err Area=2,Avoid other Pause");   // use for debug
//								targetMutexArea = AreaNo;	// 保存 目标区
//								bMutexPauseLock = 1;		// 锁定 , 不再设置区域 , 直到停下 后 , 再检测是否清除
//								Mutex_Pause = 1;			// 设暂停 避让 信号
//								return ;					// 返回
//							}
//						}
//						printf(" Area=2,2_Ret "); // 回退
//						break;
//				}
//				SetLocalArea(AreaNo); //指令用, 设置 本机实际所?区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//			}
//		}
//	}
//	else  // 非切割状?时?暂停设置 , 非切割状态 不设置 targetMutexArea
//	{
//		// 凳?无跫?设� 本机导仕??, 并保存到 DualBeamVarBlock.ABeamArea 中
//		SetLocalArea(AreaNo); //  设置  区域 , 并保存到 DualBeamVarBlock.ABeamArea 中
//		//----   コ饧忧� 检?---------------
//		if(dx <= 0)	return;		// 向闼动, 不设置暂停
//		if((AreaNo + DualBeamVarBlock.BBeamArea) < 3) // 设暂停 避让 信号
//		{
//			Mutex_Pause = 1;	// 设暂停 避让 信号
//			return ;			// 返回
//		}
//	}
//}


//---------------------------------
// 机器启动前 5s 不停门号 翻转 , 枚苑郊觳馐欠衲芊?
//void MutexSignal_SelfCheck() //Use in interrupt , 撬崃也是如�?
//{
//	if(CardModel == 0)	return ;  // 为魇?暂时封?
//	if(MutexOut1_sendCount <= MUTEXCHECKTIME)	//动?5s 不停信号 翻转, 5s
//	{
//		int nRet = 0;
//		if(	MutexOut1_sendCount < MUTEXCHECKTIME)		  //小环路检测用
//		{
//			SetMutexOut_A(); // 同 步 及 互 ?信 ?检 � , Use in interrupt;
//			MutexOut1_sendCount++;
//		}
//		else	// ==500
//		{
//			nRet = SetLocalArea_B(3,0);  //非实时, 队列方式,因为 实时需关中断, 初始化 本机所在区域 =3
//			if(nRet)	// 成功
//				MutexOut1_sendCount++;	// 加 1 退?
//		}
//	}
//}

	//---------- 双横梁  检测 ---------
	// 检测两
//void MutexIn1_Selfcheck()  //Use in interrupt 统计 MutexIn_1 变化次?
//{
//	if(bMutexReady)	return;	// 检测完成后,不再检测,( 挥?舳� 时 5s 检测 )
//	if(!MutexIn1Good)		// 互 斥 检 测  未�?
//	{
//		if(MutexIn_1 != MutexIn1last)
//		{
//			MutexIn1_receiveCount++;
//			MutexIn1last = MutexIn_1;
//			if(MutexIn1_receiveCount > 4) MutexIn1Good = 1;
//		}
//	}
//	if(!bMutexActive) // 同 步 信 号 检 测
//	{
//		if(MutexIn != MutexInlast)
//		{
//			MutexIn_receiveCount++;
//			MutexInlast = MutexIn;
//			if(MutexIn_receiveCount > 4) bMutexActive = 1;
//		}
//	}
//}

//----------------------------------
extern int bNoReadFpga;


//
//void FreshMutexIn()  // 刷新 MutexInlast 的值 , ㄐ�?
//{
//	MutexInlastlast = MutexInlast;
//	MutexInlast = MutexIn;
//}

//
//int MutexSynCheck(int _Xms)	//  自动 TSK 扫描一次 ,检测  4ms 内 电平是否变化
//{
//	int i;
//	for(i=0;i<_Xms;i++)	//  5ms 检
//	{ // 主机 ?2ms 一次
//		DELAY_US(1000);	// 1ms 觳?, 自动 TSK 扫描淮�
//		Readencoder_Direct_W();
//		FreshMutexIn();	// 刷新 Mutexlast,Mutelastlast
//		if(MutexInlast != MutexInlastlast)	return 1;	// 检测到 电平变化
//	}
//	return 0;
//}

//int LevelChangeCheck(int _Xms)  //_Xms ?检测 对方电平 是否 翻转 , 非 0 表成功
//{
//	int nRet;
//	//--- 两 次, 表示 初始 Mutexlast = Mutelastlast
//	FreshMutexIn();	// 刷新 Mutexlast,Mutelastlast
//	FreshMutexIn();	// 刷新 Mutexlast,Mutelastlast
//	TSK_cnt++;	// 锁 TSK
//	nRet = MutexSynCheck(_Xms);	// 5ms 内, 检测电平是否再次变化
//	TSK_cnt--;	// 解 TSK
//	return nRet;	// 1 翻转, 0 表示未翻转 .
//}
//
//// _Xms 跟随 对方, 1 表成功, 0 ?失?
//int MutexLevelFlow_slave(int _Xms)  // _Xms 跟随 对方, 1 表成功, 0 表 失败
//{
//	int i,nRet;
//	for(i=0;i<_Xms;i++)
//	{
//		SetMutexOut(MutexInlast);	// 柚� 本机电平 跟随, ㄖ� 对方 本机已 同步
//		nRet = LevelChangeCheck(1);	// 1ms ?, 对降缙绞欠穹�?
//		if(nRet)	return 1; // 翻?, 返?跟随 成功
//	}
//	return 0;
//}
//

//
//int MutexLevelFlow_main(int bLevel,int _Xms)	//5ms 检测同步, 觳馐奔?间隔 1ms, bLevel = 0 或 1, 否则出错, 电平跟随 检?
//{
//	int i,nRet;
//	for(i=0;i<_Xms;i++)
//	{
//		SetMutexOut(bLevel);	// 主动 设置 本机电平
//		nRet = LevelChangeCheck(1);	// 1ms 内 , 检测 对方电平是否翻转
//		if(nRet)	return 0; // 翻转 , 返回  成功
//	}
//	return 2;  // 不成功 返回 超?
//}
//
//
//// 检测 slave 机 是否 � 电平翻转 , 0 成功, 2 超时
//int MainSynReceive_A(int _Xms) // 检测 slave 机 是否 同步 电平翻转 , 0 成? 2 超时
//{
//	int i, nRet;
//	int bLevel;
//	//---- 对方 与 逊?电平 10ms 内 ?翻转  2 次, 表示同成功 --
//	for(i=0;i<2;i++)
//	{
//		bLevel = MutexOut;
//		nRet = MutexLevelFlow_main(!bLevel,_Xms); 	// 5ms 内 检测 对方是否翻转, 2 超时, 0 成功
//		if(nRet )	return 2; // 超时   未成功
//	}
//	return 0;
//}
//
//int SynMutexComm()  // 主, 调用 前需 初始化 DualBeamTimer, 否则出错
//{
//	int nRet,i;
//
//	//---- 找到 对方 第一个 Mutex 电� 变化  , 2.5s ----
//	i = 0;
//	while(DualBeamTimer < 500)  // 主动发送
//	{
//		i++;
//		nRet = MainSynReceive_A(3);	// 以 3ms 检测同步
//		if(nRet == 0)	return 0;	// 同步成功 , 返回 0
//		if((i++)%20 == 19) DELAY_US(100000);	// 第 20(60ms) 次 停 100ms
//	}
//	return 2;	// 超时
//}
//
//int SlaveSynReceive_A()	// 从机接收同步 , 同步成功? 电平 不 一定?0
//{
//	int nRet ;
//	int i;
//	for(i=0;i<4;i++)	// 4 次翻转
//	{
//		nRet = LevelChangeCheck(5);	// 5ms 内 , 苑降缙绞欠癍�?
//		if(nRet == 0)	return 0; // 未翻转 , 返回
//	}
//	//---- 对方电平与 已方 相同, 再等 ?5ms----
//	if(MutexOut == MutexInlast)	// 相同 , 需等乱恢芷� , 再次翻转
//	{
//		nRet = LevelChangeCheck(5);	// 5ms 内 , 对方电平是否翻转
//		if(nRet == 0)	return 0; // 未翻转 , 返回 未成功
//	}
//	//---- 对方与已方电平已不同, 保持  , 通知苑? 需  2 次--
//	for(i=0;i<2;i++)
//	{
//		nRet = MutexLevelFlow_slave(5); 	// 5ms  , 1 成功, 0 不成功
//		if(nRet == 0)	return 0; // 未翻转 , 返回 未成功
//	}
//	return 1;
//}
//
//int SlaveSynReceive()	// 从机接收?, 同匠晒? 电平 不 一定?0
//{
//	int nRet ;
//	CPU_SR_ALLOC();
//	//---- 检测 互斥 电平是否翻转 ---------
//	DisableInterrupt;
//	bNoReadFpga=1;		// 禁止 自动 读 FPGA , 需手动调枚寥?
//	EnableInterrupt;
//	nRet = SlaveSynReceive_A();	//1 表示翻转, 从机接收同步 , 同步成功后, 电平 不 一定为 0
//	DisableInterrupt;
//	bNoReadFpga=0;		// 允许自动 读 FPGA ,
//	EnableInterrupt;
//	return nRet;
//}
//

// 反回 0 表示成功, 返回 2  表示 超时, 不会返仄渌?
//int SendToSlaveQuick(int count) //只返回 0, 2  向 从机快速发送数据
//{
//	int i,level;
//	int nRet;
//	//----------------------
//	//bActiveStep = 0;
//	if(count>500)	count=500;
//
//	//-------------------
//	for(i=0;i<count;i++)
//	{
//		level = MutexOut;
//		nRet = MutexLevelFlow_main(!level,5);	//5ms 检测时间 间隔 1ms, 1-->0, 将电平变化到 0 .
//		if(nRet)	return nRet;	// nRet 非 0 , 表超时, 对方电平未翻转, 直接 返回
//	}// end for
//
//	//------ 发送成功 -------------
//	return 0;	// 祷?成功
//
//}
//
//int MainSendAZone_B() // 反回 0 硎旧�? 返回 2 表示 超时, 不会返 回其它
//{
//	int nRet;
//	int count,tt;
//	CPU_SR_ALLOC();
//
//	//-----------------------
//	DisableInterrupt;
//	DualBeamTimer=0;		//主, units: 5ms 清总时 , 主
//	EnableInterrupt;
//	if(bMainSYN) 	tt = 400;	//2.0S bSlaveSYN500ms // 已同步成功
//	else			tt = 1000;	// 5.0s	2.5s
//
//	//--------------------------
//StartSendLoop:
//	nRet = SynMutexComm();		// 与对方机器 同步 , 主
//	if(nRet) // 同 超时
//	{
//		DELAY_US(100000);	// 100ms 等 60ms  , 下一次重发
//		if(DualBeamTimer < tt)  // 未到时间 则 转 再同� , 5.0s, 2.5s  主
//		{
//			goto StartSendLoop;	// 转 再同步
//		}
//		else  // 时间训�
//		{
//			if(bMainSYN)	nRet = SUCCEED;	//bSlaveSYN 上次已成功, 忽略本次 通信
//			return nRet;	// 返回 超时 则返回
//		}
//	}
//	//------已同步, MutexInlast = 0 -------------------
//
//	MutexInlast = 0;	// 同步后 , MutexInlast 一定为 0
//
//	//------- 计算 次   并 发 送  -----------
//	count = AZone2/5000L +4 ;	// 已发送
//	TSK_cnt++;	// 加锁 TSK
//	nRet = SendToSlaveQuick(count); // 结束曛? 等 50ms , MutexIn 无变化 , 表示结束
//	TSK_cnt--;	// 解?TSK
//	DELAY_US(100000);	// 100ms 等 60ms  , 下一次重发
//	if(nRet != 0)	// 未成功
//	{
//		if(DualBeamTimer < tt)  //5.0s  2.5s  主
//		{
//			goto StartSendLoop;	// 转从新发送端
//		}
//	}
//
//	return nRet;
//}


//
//int MainSendAZone_A() // 祷? 0--成功, 1--未同步, 2--超时未响应
//{
//	int nRet;
//	CPU_SR_ALLOC();
//
//	DisableInterrupt;
//	bNoReadFpga=1;		// 禁止 自动  FPGA , 需手动调用读
//	EnableInterrupt;
//
//	nRet = MainSendAZone_B(); //  发送数据
//	if(nRet == 0)	bMainSYN = 1; //bSlaveSYN 成 功
//	// 清 时 间 , 等 待 下 一 次
//	DisableInterrupt;
//	bNoReadFpga=0;		// 允许 自动 读 FPGA ,
//	EnableInterrupt;
//
//
//	return nRet;
//}

int SetNoReadFgpa(int x)
{
	int vx;
	CPU_SR_ALLOC();

	DisableInterrupt;
	vx = bNoReadFpga;
	bNoReadFpga=x;		// 允许 自动 读 FPGA ,
	EnableInterrupt;
	return vx;
}

//int MainSendAZone() // 主机切割前发送
//{
//	int Area_old;
//	int nRet = 0;
//
//	//--------2017.9.26 ADDED ---------------
//	if(bMainSYN) return 0;	//bSlaveSYN 返 回 成功 // 已匠晒�
//	if(noCutMutex)		return 0;	// 不需要 互斥， 则直接返回 成功， 0
//
//	//--------------------------------
//	Area_old = DualBeamVarBlock.ABeamArea;
//	printfMutex();	// 显示 AZone1,Azone2
//	nRet = MainSendAZone_A();		//0---- 成功 .1-- 从机无响应.可能断?
//									//2. 接收时 超 10ms, 接收中断. 3-- 数据成 ,但确认不成功
//									//4. 上次已同步(bMainSYN=1),� 本次同 (MutexIn=0)
//									//5. 从机无响 .可能短
//	SetLocalArea_A(Area_old);		// 还原区域
//
//	return nRet;
//
//}
//
//int ReceiveIODataQuick() // 等 50ms , MutexIn 无变化 , 表示结束, 只返 回 0, 2
//{
//	int i,nRet,cnt;
//	I32 AZone1_bak;
//	CountAche = 0;
//	while(1)
//	{
//		nRet = MutexLevelFlow_slave(5); 	// 5ms 内跟对方 , 1 成功, 0 不成功
//		CountAche++;
//		if(nRet == 0)	break;	// return 0; // 未翻转 , 返回 未成功
//		if(CountAche > 510)	break; 	// 超大
//
//	}
//	//-----值 大 小判断  ---------
//	if(CountAche < 4) return 2;	//  值太小 , 则返回 失败
//
//	//----- 20 ms 内 无变化 ---------
//
//	MutexInlastlast = MutexInlast; cnt = 0;
//	for(i = 0;i<30;i++)		// 最多 再等 30ms , 防 TSK 的干扰
//	{
//		if(MutexInlast != MutexInlastlast )	{MutexInlastlast = MutexInlast; cnt++;}	//
//		if(cnt > 2)	break;	// 失败
//		DELAY_US(1000);	// 等 1000us
//		Readencoder_Direct_W();	// 取 FPGA 数据
//		FreshMutexIn();	//刷新 MutexInlast
//	}
//
//	//------- 保存 通信 值 并显示 --------------
//	AZone1_bak = AZone1;
//	AZone1 = CountAche - 4;
//	printfMutex();	// 显示 AZone1,Azone2
//	if(i != 30)	{printf("\n IOcom unfinish!");AZone1 = AZone1_bak; return 2;	}// 通信未成功
//
//	//------- 返回 成功 ?--------------
//	return 0;	// 祷� 成功 0
//}



//F32 GetAreaMaxpps(int AreaNo)  // ∏蛟应的最大 pps 值
//{
//	F32 x0,x1,x2,maxX;
//	GetAreaValue(&x0,&x1,&x2,&maxX);
//	switch(AreaNo)
//	{
//		case 0:
//			return maxX-2;
//		case 1:
//			return x0-2;
//		case 2:
//			return x1-2;
//		case 3:
//		default:
//			return x2-2;
//	}
//}


//F32 GetMutexPointX() //
//{
//	int AreaNo_Other,SelfAreaNo;
//	F32 maxPPs;
//	//if(Xpps > DualBeamVarBlock.Plotlen)	Xpps = DualBeamVarBlock.Plotlen;  // 定最大范?
//	FreshOtherSideArea();	// 取对方所在区域
//	AreaNo_Other = DualBeamVarBlock.BBeamArea;	// 取对蝤�?
//	//AreaNo = GetLocalArea(Absx);
//	SelfAreaNo = 3-AreaNo_Other;  // 0~3
//	maxPPs = GetAreaMaxpps(SelfAreaNo);
//	return maxPPs;
//}
//
//int  GetMutexAreaPx(F32 *pmaxPPs)  // 取 切割前 起始位置
//{
//	int nRet = 0;
//	F32 maxPPs = Absx;
//	SynLocalArea();		// 设置 本机当前 梁位�?
//	FreshOtherSideArea(); // 双横梁, 刷新 对方数据
//	if( (DualBeamVarBlock.BBeamArea+DualBeamVarBlock.ABeamArea) < 3)
//	{
//		maxPPs = GetMutexPointX();
//		//SelfmaxAreaNo = 3-DualBeamVarBlock.BBeamArea;	//  值为 1,2,3
//		//maxPPs = GetAreaMaxpps(SelfmaxAreaNo); //
//		nRet = 1;	// 有?
//	}
//	*pmaxPPs = maxPPs;
//	return nRet;
//}

//int SlaveReceiveScan()  // 从卡 Mutex  数据接收  扫描
//{
//	//int bIn;
//	int nRet;
//	int Area_old;
//	CPU_SR_ALLOC();
//
//
//	//---- 检?互斥 电平欠穹?---------
//	Area_old = DualBeamVarBlock.ABeamArea;
//	nRet = SlaveSynReceive();	//1 表示翻转, 从机接收同步 , 同步成? 电平 不 一定为 0
//	if(nRet == 0)		return 1; // 返回 接收未?
//
//	//------通信------------------
//	DisableInterrupt;
//	bNoReadFpga=1;		// ?自动 读 FPGA , 需手动髅读�?
//	EnableInterrupt;
//
//	bSlaveSYN = 0;	// 若主机发送, 则  清从机? 2017.9.26 added
//	TSK_cnt++;			// 馑?TSK
//	nRet = ReceiveIODataQuick();  // 只返回 0, 2
//	TSK_cnt--;			// 解锁 TSK
//
//	DisableInterrupt;
//	bNoReadFpga=0;		// 允许自动 读 FPGA ,
//	EnableInterrupt;
//
//	//-----------------------
//	DELAY_US(40000);	// 40ms 确认 退出
//	if(nRet == 0)	bSlaveSYN = 1;	// 设 成 功 标志
//	SetLocalArea_A(Area_old);		// 还原区域
//
//	return nRet;
//}

//
//int SlaveReceiveAZone()	// 从机接收数据
//{
//	int tt;
//	int nRet = 0;
//	CPU_SR_ALLOC();
//
//	//--------------------
//	if(noCutMutex)	return 0;	// 不需要互斥  则接 返回 成功
//
//	//--------------------
//	DisableInterrupt;
//	DualBeamTimer = 0;  // 5ms 中断 , 从
//	EnableInterrupt;
//	if(bSlaveSYN)	tt = 100; // 0.5s, 因为 主淹绞?辉俜⒚? 此时 从机 会 ?tt 时间
//	else			tt = 800;	// 4.0s
//	while(1)
//	{
//		nRet = SlaveReceiveScan();	// 偿试接收 数据
//
//		if(nRet == 0)	return 0;  // 成功
//		if(DualBeamTimer > tt)  //  超时 , 从
//		{
//			if(bSlaveSYN) return 0;	  // 已同步
//			return nRet;	// 返回 峁�
//		}
//		//---- 未 超 时  ---------
//		DELAY_US(100000);	// 100ms // 1ms  // 防 数据接收 不响应
//	}
//}
//


F32  CalculateAfterComDistance(F32 s,F32 *pDownOverCutPPs,int dtDis)
{
	F32 sbak = s;
	s += *pDownOverCutPPs;
	if( s < dtDis)
	{
		*pDownOverCutPPs = dtDis - sbak;
		s = dtDis;
	}
	return s;
}

int IsMotionCodeEmpty(kMotionCodeQueue *pMQ)
{
	if(pMQ->MotionCodeHead == pMQ->MotionCodeNo) return 1;
	else										 return 0;
}
void assertEmpty(kMotionCodeQueue *pMQ) // 空恿屑觳�
{
	if(!IsMotionCodeEmpty(pMQ)){
		ssprintf("\n hMotion Unempty.");
		ErrorTrap(FUNCCALLERROR,0); // 队列 不空 则出错, 锁住
	}
	//clearMotionCode(pMQ); // 刚肭?0
}

//-----空走轿?-------------
//?线,由上位机计算,2012.6.6
//
// use abs coor for start point;
// 荒苁褂� Motion Code[2]及院蟮牡ピ�, 否 ?暂 停 恢 复 会 落 刀
int SPPGMoveTo(pHpglLine pline)  // PG 专用. 方向 归 0 . 已 path 互斥。 空走 , PG 指令调用.  -有  ---
{
	//F32 v0,vt ;
	kMotionCode *pM;
	int nSta = SUCCEED;	//回状态
	//float dz;
	float Expand;
	linePos lastline;	//线座?units:pps
	//float dx,dy;
	//F32 s;
  //	int bDir;

	//----------------------------
	kMotionCodeQueue *pMQ = &hMotionCode; //SPPGMoveTo
	assertEmpty(pMQ); // 空队列保证
	pMQ->bDir = GetbDir(pline->SpNum);	//取方向
	pMQ->pauseacc	= MachineEmpty_acc ; //pline->acc;
	//pMQ->pauseacc = 100000.0;	// PN 对刀  暂停  加 速度 100k.
	//---------------------
//	RemainderCMD   = F_PU;	//暂停恢复用,У睹�
	Expand = 1.0;	
	pM = &pMQ->pMotionCode[pMQ->MotionCodeHead];  //pM  MotionCodeNo同时加, 则�?

	LinePosToPPs(pline,&lastline);	//change to pps	//---------------
//	PauseAcc = MachineEmpty_acc; // PauseS = s;, 不需要, path3 会计算
	
	//-------对 正 方 向  同 时 走 ----------Z 方向 0------------------------------------------
	IniMotionByline(pM,pline->acc,pline->SpNum,Expand);	//use line initialize motioncode
	// 根据 dx,dy,dz 确定  pM->acc, vmax
	pM = InsertLineRotate(pMQ,&lastline.p1,0.0,Expand);	//SPPGMoveTo 对 准 方 向 硕 ?
	IniMotionByline(pM,pline->acc,pline->SpNum,Expand);	//use line initialize motioncode
	pline->angle0 = pline->anglet;
	
	//--------运动到位------------------------------
	pMQ->bCompatible = 0;	//   PG MOVE to
	//pMQ->delayMode = 0;
	nSta = PathMove_path3(0,0); // 一定返回 SUCCEED; SPPGMoveTo,

//	PauseAcc = 0.0;  // 暂停加
	return nSta;
}





extern void FetchAllDownGradeDepth(int BladeIndex,F32 *pMiddleHighPPs,F32 *pGrade2Depthpps,int bF_ZP); // 取刀具 2 级落刀深度
extern F32 GetPreDownDifferDistance(F32 MaxHigh,F32 MiddleHigh);  //pps,pps, 取最大高度 差 (响应 pz ) pps, 返回 0.01mm

							   
kMotionCode *SpliteAndInserLine(kMotionCodeQueue *pMQ,F32 v0,F32 vt,linePos *pline ,F32 dz,F32 Expand,F32 acc)  // 斜刀ㄓ? 将 直线 拆分 并 计算速度
{
	F32 dx,dy,Sxyz,dts;
	F32 sumx,sumx0,sumy,sumy0,sumz,sumz0;
	F32 Sumarcs,anglet;
	linePos lastline;	//线座标,units:pps
	F32 vx,vend;
	int bDec,i,cnt,SpNum;
	F32 _3cmXYpps,bbi;
	F32 ddx,ddy,ddz;

	//-----------------------------
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	//---------------------------------------
	SpNum = pM->SpNum;
	dx = pline->p1.LxPos - pline->p0.LxPos;
	dy = pline->p1.LyPos - pline->p0.LyPos;
	Sxyz = GetDistanceXYZ(dx,dy,dz);	//检测用
	anglet = pline->anglet - dz;
	if(Sxyz >= 1.0)
	{
		if(v0 == vt) 		bDec = YUNVELOCITY;	// 匀速
		else if(v0 < vt)	bDec = INCVELOCITY;	// 加速
		else				bDec = DECVELOCITY;	// 减速
		//-------------- 初 始 化 ----------------
		_3cmXYpps = FtoINT(40.0/Precision);
		sumx = sumx0 = sumy = sumy0 = sumz = sumz0 = 0.0;
		Sumarcs = 0.0;		vend = vx = v0;
		lastline = *pline;	
		cnt = FtoINT(Sxyz/_3cmXYpps)+1;	// 铀俣?段数
		dts 	= Sxyz/cnt;
		//------------------------------------
		for(i=0;i<cnt-1;i++)
		{
		//---------- 起 点 终 点 ,ddx,ddy,ddz ---------
			Sumarcs += dts;
			bbi = Sumarcs/Sxyz;
			sumx = FtoINT(dx * bbi);
			sumy = FtoINT(dy * bbi);
			sumz = FtoINT(dz * bbi);
			ddx = sumx - sumx0;
			ddy = sumy - sumy0;
			ddz = sumz - sumz0;
		//----------- 旋 转 角 pps 方 向 ----------------------
			anglet += ddz; 
			lastline.anglet = anglet;	// 验 证 方 向 用
		//----------- 终 点 pps -----------------------
			lastline.p1.LxPos = lastline.p0.LxPos + ddx ;
			lastline.p1.LyPos = lastline.p0.LyPos + ddy ;

		//--------- 速度 计算 -------------
			if(bDec != YUNVELOCITY) // 非匀速
			{
				if(m_Para.bSacc)	vend = GetSaccVt(acc,Sumarcs,v0,bDec);	//laser  Sacc 计 ?可 到 的 最 大 速 度
				else				vend = GetTaccVt(acc,Sumarcs,v0,bDec);	//laser Tacc
			}
			if(bDec == INCVELOCITY && vend > vt) 		vend = vt; // 加速
			if(bDec == DECVELOCITY && vend < vt) 		vend = vt;	// 减速
		//------------------------------------
			InsertMotionLine(pMQ,vx,vend,acc,&lastline,ddz,Expand); //pM动向前加1 , pline->vel 为文

			pM->Sxy	   = dts; 	// 不能改	//当 bbi = 1.0 时 , pM->Sxy 表 示 最 高 速 度
			pM->bbi	   = 0.0; 	// 不能改 	//当 bbi = 1.0 时 表?Muti 中间 有 加速度运?
			//----save-------pM与MotionCodeNo必须同时?否则出错
			pM++; 	//MotionCodeNo  不 需 要  ,  or wrong
			
			IniMotionByline(pM,acc,SpNum,Expand);	//use line initialize motioncode
			sumx0 = sumx;
			sumy0 = sumy;
			sumz0 = sumz;
			lastline.p0 = lastline.p1;	//lastline.lastx = lastline.thisx;	//移动首
			vx = vend;
		}
		//----- 加 速 的詈蠡�?--------------------
		lastline.p1 = pline->p1;
		ddz = dz - sumz0;
		lastline.anglet = pline->anglet;	// 验 证 方 向 用
		InsertMotionLine(pMQ,vx,vt,acc,&lastline,ddz,Expand); //pM自动向前加1 , pline->vel 为文
		pM->Sxy	   = Sxyz - Sumarcs ; 	// 不能改	//当 bbi = 1.0 时 , pM->Sxy 表 示 最 ?速 度
		pM->bbi	   = 0.0; 	// 不能改 	//当 bbi = 1.0 时 表?Muti 中间 � 加速度运动
		//----save-------pM与MotionCodeNo必须同时加,裨蝣错
		pM++; 	//MotionCodeNo  不 需 要  ,  or wrong
		
		IniMotionByline(pM,acc,SpNum,Expand);	//use line initialize motioncode


	}
	return pM;
}

kMotionCode *InsertSpliteLine(kMotionCodeQueue *pMQ,F32 v0,F32 vt,linePos *pline,F32 dz,F32 Expand) // 斜刀专用,
{
	F32 s,dx,dy,vx;
	linePos lastline;
	F32 Sadd,Syun,Sdec;
	F32 _3cmXYpps;

	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	//---------------------------------------------
	lastline = *pline;
	dx = lastline.p1.LxPos - lastline.p0.LxPos;
	dy = lastline.p1.LyPos - lastline.p0.LyPos;
	s = GetDistanceXYZ(dx,dy,dz);

	if(m_Para.bSacc) 	vx = GetSaccVt(pM->acc,s/2,v0,INCVELOCITY)-1000;  //laser
	else	  			vx = GetTaccVt(pM->acc,s/2,v0,INCVELOCITY)-1000;  //laser  计算可到的最高速度
	if(vt > vx) 		vt = vx;
	if(vt < STARTVEL)	vt = STARTVEL;

	if(m_Para.bSacc) 	Sadd = GetGlobalSaccDistanceByV(pM->acc,v0,vt);		//laser  有初速度
	else	  			Sadd = GetGlobalTaccDistanceByV(pM->acc,v0,vt);		// laser
	Sdec = Sadd;
	Syun = s - Sadd - Sdec;
	if(Syun < 200.0)	Sadd = Sdec = s/2.0;	
	//---------------anglet 验证 用 --------------------
	_3cmXYpps = FtoINT(40.0/Precision); // 4cm 
	if(s > _3cmXYpps)
	{
		F32 bbi,angle0,ddx,ddy,ddz;

		if(Sadd < 100)	{ Sadd = Sdec = 0.0; vt = v0; Syun = s;} 	// 加速 距?�
		//------------- 初始化 ---------------------------
		angle0 = lastline.anglet - dz;
		dx = lastline.p1.LxPos - lastline.p0.LxPos;
		dy = lastline.p1.LyPos - lastline.p0.LyPos;
		//---------- 铀?--------------------
		bbi = Sadd/s;
		ddx = FtoINT(dx*bbi);
		ddy = FtoINT(dy*bbi);
		ddz = FtoINT(dz*bbi);
		lastline.p1.LxPos = lastline.p0.LxPos + ddx;
		lastline.p1.LyPos =	lastline.p0.LyPos + ddy;
		lastline.anglet   = angle0 + ddz;
		pM = SpliteAndInserLine(pMQ,v0,vt,&lastline,ddz,Expand,pM->acc); // xie dao 加速度
		lastline.p0 = lastline.p1;
		angle0 += ddz;	 
		//-----�?-------------------
		bbi = Syun/s;
		ddx = FtoINT(dx*bbi);
		ddy = FtoINT(dy*bbi);
		ddz = FtoINT(dz*bbi);
		lastline.p1.LxPos = lastline.p0.LxPos + ddx;
		lastline.p1.LyPos =	lastline.p0.LyPos + ddy;
		lastline.anglet   = angle0 + ddz;
		pM = SpliteAndInserLine(pMQ,vt,vt,&lastline,ddz,Expand,pM->acc); // xie dao 加速度
		lastline.p0 = lastline.p1;
		angle0 += ddz;	 
		//----- 减� -------------------
		lastline.p1 	= pline->p1;		// 尾点
		lastline.anglet = pline->anglet;
		ddz = pline->anglet - angle0;
		pM = SpliteAndInserLine(pMQ,vt,v0,&lastline,ddz,Expand,pM->acc); // xie dao 加速度
		lastline.p0 = lastline.p1;
		angle0 += ddz;
	}
	else
	{
		pM = InsertSingleLine(pMQ,&lastline,v0,vt,dz,Expand);  //xie dao 插单独直
	}
	return pM;
}



// 超 范 围 检 测
//int ArcCutOverChk(F32 angle,ArcPos *parc) // ?范 围 检 测
//{
//	F32 MaxX,MaxY,MinX,MinY;
//	F32 centerx,centery;
//	int nRet;
//	//I32 max,min;
//	I32 r;
//
//	nRet = SUCCEED;
//	centerx = parc->bi;
//	centery = parc->Expand;
//	if(fabs(angle) > (1.5*PI)) //-≡不∽� 与最小座标
//	{
//		r = FtoINT(parc->r);
//		//------ 转 为 座 标 值 --------
//		MaxX = centerx+r;
//		MinX = centerx-r;
//		MaxY = centery+r;
//		MinY = centery-r;
//	}
//	else
//	{
//		FetchArcMaxXY(parc,&MaxX,&MinX,&MaxY,&MinY); // 座 标 值
//	}
//	//------ 比 较 ---------------
//	if(CutOverChk_Directly(MaxX,MaxY))	//检测座标是否段
//		nRet = DSPRANGEOVER;	// overflow
//	if(CutOverChk_Directly(MinX,MinY))	//检测座标是癯范围
//		nRet = DSPRANGEOVER;	// overflow
//	return nRet;
//}

//---------------------------
F32 GetRollLine_vel(F32 r) //取 最 高  � 转 速 度  ?定 的 ?速 �
{
	F32 MaxLinev;
	F32 rr;
	if(r < 1.0) rr = 1.0;
	else		rr = r;
	MaxLinev = MachineRollVel*rr/zFactor; // 线  度,  限 定 的 ?高 速 ?
	
	return MaxLinev;
}


////----?算 合 速 度 ----------------
//F32 GetVhe(F32 Dz,F32 arcs,F32 vt) // 由  速 度 ,   旋 转 ?合 速 度 Vhe
//{
//	F32 Vhe;
//	F32 tmp;
//	if(arcs < 1.0) arcs = 1.0;
//	tmp = Dz*Dz + arcs*arcs;
//	tmp =sqrt(tmp);
//	Vhe = tmp*vt/arcs;
//	return Vhe;
//}

// 取 三 轴 运 动 合 � 度  , 调 用 该 函 数 前 已 GetDriverS_maxvacc_A 确定了 Vxyset
//F32 GetLine3AxisVel(F32 dx,F32 dy,F32 ddz,F32 Vxyset,int bDir,int bCut) //单 直 线 驱 动 ??限 速, ?三 轴 运 动 合 速 ?
//{
//	F32 tmp;
//	F32 Vhe;
//	F32 vxy;
//	F32 MaxLinev;
//	F32 Sxy;
//	F32 r;
//
//	if(Vxyset < STARTVEL) Vxyset = STARTVEL;
//	tmp = dx*dx + dy*dy;
//	Sxy = tmp = sqrt(tmp);	// 距 �
//	if(tmp < 10.0) // tmp = Sxy 只旋
//	{
//		Vhe = MachineRollVel;
//	}
//	else  // 走 +  旋 转
//	{
//		if(bCut)	vxy = MachineCutting_Vel;	// 切割线速度
//		else		vxy = MachineUnCutting_Vel;
//		r = GetEqu_r(Sxy,ddz);
//	 	MaxLinev = GetRollLine_vel(r);  // tmp = Sxy //取 最 高 旋 转 速 度  限 定 的 线 速 度
//		if(vxy > MaxLinev)		vxy = MaxLinev;  // 符合 MachineRollVel 值
//		if(vxy > Vxyset) 		vxy = Vxyset;
//
//		//------ vxy 换  合 速 度 ---------------
//		if(!bDir) ddz = 0.0;
//		Vhe = GetVhe(ddz,tmp,vxy);
//		if(Vhe < STARTVEL) 	Vhe = STARTVEL;
//		if(Vhe > ABSVEL)	Vhe = ABSVEL;
//	}
//	return Vhe;
//}

//F32  GetArcMaxVelhe(ArcPos *parc,F32 angle,F32 Vt,F32 acc)  // 取 圆 弧 可 到 的 最 大 � 度
//{
//	F32 Dz;
//	F32 Dis;
//	F32 Vhe;
//	//F32 bi;
//
//	Dz = fabs(angle);
//	if(Dz > (1.5*PI)) Dz = 1.5*PI;
//	Dz *= zFactor;
//	Dis = GetArcDistance(parc,Dz);  //计算虚度,与t,v对应
//	if(m_Para.bSacc)	Vhe = GetSaccVt(acc,Dis/2,STARTVEL,INCVELOCITY);	//laser  Sacc计算可到的最高速?
//	else				Vhe = GetTaccVt(acc,Dis/2,STARTVEL,INCVELOCITY);	//laser  Tacc
//	if(Vt > Vhe) 		Vt = Vhe;
//
//	return Vt;
//}


//---------圆弧-------带补偿-----------------
// ?圆 补 ?角
//F32 GetCompAngle(int bNishizheng)  // 返 回 弧 度
//{
//	F32 Fangle;
//	int angle;
//	if(bNishizheng)	// 逆 时 钟 方 向 , 低 8?
//	{
//		angle = (m_Para.MachinePara.verticalerror & 0x00FF);     //圆补偿角
//	}
//	else // 顺 时 钟 方 向  , 高 8位
//	{
//		angle = ((m_Para.MachinePara.verticalerror>>8) & 0x00FF);     //圆补偿角
//	}
//	if(angle >= 0x80) angle = (angle - 0x100);	//负 0.05度
//	Fangle = angle;
//	Fangle = Fangle * 0.05 * PI/180.0; // 化 为 ?度
//	return Fangle;
//}

//过切量,由上位机计算,2012.6.6
// angle 以为任意值
// 圆 弧 运 动 一 ?抬 刀 ---------
// r>0, angle 可?
//  调 用 前 先 ?证 spx 与 CurrentSocket 一致, 否 则 出 ?
// 刻 函 ?只 用 当 ?刀 � ?�,  angle0 切 线 方 向
// 最 多 取 PI 的 圆 弧 段 加 速 度 计 ?最 大  度 , ??� ?出 错
#define ONLYROTATE	1
#define _3AXISMOVE	2
// Arc3To 奕氲斗绞?
// Arc3To 泽可圆挥?
//
// ---- 求 ?弧 最 大 线 ?速 度 ----------------
//F32 GetMaxCircleAcc(F32 angle,F32 r,F32 *pvt,F32 v0)  //  vt 最长 10cm 的加速度, 求 ?弧 最 ?线 加 速 度 ,sacc 用
//{
//	F32 absangle,arcss,aacc;
//	absangle = fabs(angle)/2.5;
//	if(absangle > 0.7)	absangle = 0.7; // 最多 90 度
//	arcss = absangle * r;
//	if(arcss > 16000)	arcss = 16000;	// 最长 10cm 的加速度
//	aacc = CalCulateAcc_Sacc(arcss,*pvt,v0); // 可 vt 值 , 受 acc 最大迪拗?
//	return aacc;
//}


//------------ 圆弧拆分 ----------------
// Sxyz 含 z 的 合 弧长, angle 圆心角 弧度 , dzpps 转动的 Z 脉冲 ,
// ?arc.r,arc.x0,arc.y0, arc.angle0, arc.bi=centerx,arc.Expand=centery.  anglet 检测 方向用 (初始较? pps
kMotionCode *SpliteAndInserArc(	kMotionCodeQueue *pMQ,F32 acc,ArcPos *parc,F32 v0,F32 Vhe,F32 Sxyz,F32 angle,F32 dzpps,F32 anglet,F32 Expand)  // 弧拆?并 计算速度
{
	ArcPos arc;
	F32 ArcDirect0,ArcDirecte;
	linePos lastline;	//线座标,units:pps
	int SpNum;
	F32 centerx,centery;
	F32 xe1,ye1;

	//---------------------------
	kMotionCode *pM = &pMQ->pMotionCode[pMQ->MotionCodeNo];
	//-------------------------------------------
	SpNum = pM->SpNum;
	if(Sxyz >= 1.0)  // 有距离
	{
		//-------- 初 始 化 --------------
		arc = *parc;
		centerx = arc.bi;
		centery = arc.Expand;
		ArcDirect0 = arc.angle0; // 圆 弧 起 始 角 , 与 起 点 对 �

 		//------- 首 尾 点 座 ?-----------------
		lastline.p0.LxPos = arc.x0 + centerx;	//x01;  // 需 2 点
		lastline.p0.LyPos = arc.y0 + centery;	//y01;

		//---------------------------
		anglet += dzpps;
		lastline.anglet = anglet;	// 验 证 方 向 用
		ArcDirecte = ArcDirect0 + angle;
		xe1 = FtoINT(centerx + arc.r*cos(ArcDirecte)); //尾
		ye1 = FtoINT(centery + arc.r*sin(ArcDirecte));
		lastline.p1.LxPos = xe1;
		lastline.p1.LyPos = ye1;
		InsertMutiMotionArc(pMQ,v0,Vhe,&lastline,dzpps,angle,arc.r,Expand);
		pM->Sxy	   = Sxyz;	// - Sumarcs; 	// 不能改	//当 bbi = 1.0 时 , pM->Sxy ?示 最 高 速 度
		pM->bbi	   = 0.0; 	// 不能改 	//当 bbi = 1.0 时 表?Muti 中间 有 加速仍硕?
		//----save-------pM与MotionCodeNo必须同时加,裨虺龃
		pM++; 	//MotionCodeNo  不 需 要  ,  or wrong

		IniMotionByline(pM,acc,SpNum,Expand);	//use line initialize motioncode
		//------ 返回 给 调?程序 -----------
		parc->x0 = xe1-centerx;	// 返回用
		parc->y0 = ye1-centery;
		parc->angle0 = ArcDirecte;
	}
	return pM;
}
//----------------------------------------------
void CalCulateSmaxQueue(kMotionCode *pM,int cnt,F32 Expand)  // 计算 Sxy
{
	int i;
	for(i=0;i<cnt;i++)  // 计算 线长
	{
		if(!IsLinePoint(&pM[i])) { ESTOP0; break; } // 非线点 则 出错 终止
		pM[i].Sxy = GetpMotionSmax_Muti(&pM[i],Expand); // 以 angle == 0.0 区分 线与弧
	}
}


//----------hpgl  ----- 否则出错----
//  pps
// 
int SPArcTo(pHpglLine pline1) //
{
	int nRet = FUNCCALLERROR; // 无独立 弧硕?, 有则饔贸龃?
	ESTOP0;	
	return nRet;
}

extern void Cmd_Execute(int cmd,I32 data,I32 data2,I32 data3);
// SPMove 与 MoDao 程序
int SpMove(pHpglLine pline)  //---磨刀 或 移动  ----
{
	linePos lastline;	//线座标,units:pps
	float dx,dy;
	F32 s;


	LinePosToPPs(pline,&lastline);	//change to pps	//---------------
	if(pline->lastPos.LxPos != pline->Pos.LxPos || pline->lastPos.LyPos != pline->Pos.LyPos)
		lastline.p0 = lastTailPos;	// 取上次尾点座标
	dx = lastline.p1.LxPos - lastline.p0.LxPos;
	dy = lastline.p1.LyPos - lastline.p0.LyPos;
	s = dx*dx + dy*dy;
	s = sqrt(s);
	if(s<1.0)  return SUCCEED;

	//----- 采用带 定位 path ----SPMoveTo---------
	//InsertLineRotate(pMQ,&lastline.p1,Absz,1.0);	//  插 入 运 动  定位 Rotate
	Cmd_Execute(SPMOVETO,lastline.p1.LxPos ,lastline.p1.LyPos,0 ); // 关光并延迟， 执行时存入 参数
	return SUCCEED;

}
int SPMoveTo(pHpglLine pline)
{
	return SpMove(pline);	// PU 定位 到 位
}
extern I32 HpglCircleCtrWord;
//--hpgl文件中的---pline 中 为 切 线 角 -------------
int SPCircleTo(pHpglLine pline)  // 可以是斜切刀,  圆 , 使 用 arc4, 不用 arc6 ?bAxis6 = 0;
{
	int nRet = SUCCEED;
//	int socketno;
	//F32 vt,acc,tmp,Distance,Vxy;
	//Cutter2DPos CenterPos;
//	int BladeIndex;
//	int BladeNum ;
	HpglLine linex;
	F32 dangle,SUMangle = 0.0;
	F32 angle12,angle66,angle20;
	//------------------------------
	if(pline->nCommandID != F_CI)  // 弧
	{
		ShowMessageA("\n\rCall SPCircleTo ERR");
		ESTOP0;	return FUNCCALLERROR;	//函数
	}else{
		printf(" CI_Draw ");
	}
	//--------- - --------------------
	pline->nCommandID = F_AA; // 
	//-------- 启点 -------------
	if((*pline).r > 0) 	{ angle12 = 0.20943951;   angle66 = 1.1519173 ; angle20 = 0.0;  } // 12 度 66;
	else				{ angle12 = -0.20943951;  angle66 = -1.1519173 ; angle20 = 0.0;} //-12 /-66;
	SUMangle = angle20;
	GetCircleEndPoint(pline,fabs(pline->r),SUMangle); // 计算 pos
	pline->lastPos = pline->Pos; // 修改起点
	pline->angle0 = SUMangle; // 启点

	linex = *pline;	// copy

	// 起始为正
	//---- 首点 ----------90 度--------------
//	if(angle12 > 0.0 )
//		dangle = angle66;// 正方向直接以 66 度始
//	else
		dangle = angle12 ;
	linex.lastPos = (*pline).Pos;  // 首点即起点
	linex.angle0  = SUMangle; // SUMangle 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_AppendA(&linex,&Curve_pQ_v,3); // 插入首点

//	if(angle12 > 0.0 )
//	dangle = angle12 *2.0;
//	else
		dangle = angle66;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

	//----- 第 2 点 ---90 度--------
//	if(angle12 > 0.0 )
//	dangle = angle66;// 正方向直接以 66 度始
//	else
		dangle = angle12 *2.0;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

//	if(angle12 > 0.0 )
//	dangle = angle12 *2.0;
//	else
		dangle = angle66;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

	//----- 第 3 点 ----90 度-------
//	if(angle12 > 0.0 )
//	dangle = angle66;// 正方向直接以 66 度始
//	else
		dangle = angle12 *2.0;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

//	if(angle12 > 0.0 )
//	dangle = angle12 *2.0;
//	else
		dangle = angle66;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

	//----- 第 4 点 ---90 度--------
//	if(angle12 > 0.0 )
//	dangle = angle66;// 正方向直接以 66 度始
//	else
		dangle = angle12 *2.0;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

//	if(angle12 > 0.0 )
//	dangle = angle12 *2.0;
//	else
		dangle = angle66;
	linex.lastPos = linex.Pos;  // 首点即起点
	linex.angle0  = linex.anglet; // 0 度开始
	linex.angle   = dangle; // 圆心角
	linex.anglet  = linex.angle0 + linex.angle;
	//linex.r 	  = fabs((*pline).r);
	linex.arcs	  = linex.r * fabs(dangle);
	SUMangle += dangle;
	//linex.Pos = pline->Pos;
	GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
	Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点

	//-----------half------------
	//	if(angle12 > 0.0 )
	//	dangle = angle66;// 正方向直接以 66 度始
	//	else
			dangle = angle12 ;
		linex.lastPos = linex.Pos;  // 首点即起点
		linex.angle0  = linex.anglet; // 0 度开始
		linex.angle   = dangle; // 圆心角
		linex.anglet  = linex.angle0 + linex.angle;
		//linex.r 	  = fabs((*pline).r);
		linex.arcs	  = linex.r * fabs(dangle);
		SUMangle += dangle;
		//linex.Pos = pline->Pos;
		GetCircleEndPoint(&linex,fabs(linex.r),SUMangle); // 尾点 pos
		Curve_pQ_m_Append(&linex,&Curve_pQ_v,3); // 其它点



	//--------- 运动 ----------------
	CurveDeal(&Curve_pQ_v,1 );

//CircleLoop:
	HpglCircleCtrWord = 0l;	// 清 除 圆 控 制 字
	CircleCtrWordDeal();	//  清除 处 理 圆 控 制 字

	return nRet ;
}

//--------------------------
extern int DSPZhuankong_vel1,DSPZhuankong_vel2,DSPZhuankong_vel3;
void FillbufBy36Set(int *pbuf) // 比较用  取 由 0x36 设玫� 14 个原始参数
{
	//---取 0x36 所设的14个---------
	int i,j;
	unsigned int *DSPUndata = &m_Para.ExpandPara[85]; // 8 个预留值 未用数-
	int vel;
	vel = FtoINT( Trans_vel * Precision); //pps --> mm
	i = j = 0;
	
	pbuf[i++] = (DSPnvac_set&0x0ff); // 真空压
	if(MachineModel == GLK_MACHINE)
	{
	pbuf[i++] = DSPShouliao_vel_H; // ExpandPara[49]送料速度 高 8 位
	pbuf[i++] = DSPShouliao_vel_L; // ExpandPara[50]送料速度 低 8 位
	}
	else
	{
	pbuf[i++] = ((vel>>8)&0x00FF); // ExpandPara[49]送料速 高 8 ?
	pbuf[i++] = (vel & 0x0FF); // ExpandPara[50]送料俣?低 8 位
	}
	pbuf[i++] = DSPZhuankong_vel1; // ExpandPara[51]钻?速度
	pbuf[i++] = DSPZhuankong_vel2; // ExpandPara[52] 钻孔2速?
	pbuf[i++] = DSPZhuankong_vel3; // ExpandPara[84] 钻孔3速度 ExpandPara[84]
	//-------8 个预留值 未用数?-------
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数?1 85
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数据 2 86
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数据 3 87
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数据 4 88
	pbuf[i++] = DSPUndata[j++]; 	 // 未檬?5 89
	pbuf[i++] = DSPUndata[j++]; 	 // 从檬?6 91
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数?7 92
	pbuf[i++] = DSPUndata[j++]; 	 // 未用数据 8 93
}

int CompareStr(int *str1,int *str2,int len) // 完 成 对 比  91 不比
{
	int i;
	for(i=0;i<len;i++)
	{
		if(str1[i] != str2[i]) return 0;
	}
	return 1;
}

// Fz1板 参数?
// 会根据 bThereFz1 板是翊嬖� 慈范?是否报错, bThereFz1 由接收格式 确定, 默认 无 FZ1
int FZ1ParaSet(void)	//bStart 用于开启/关闭  , 多 裁 周 边 功 能  定 ,  (不能在 TSK_yield_TSK 中调用)
{
	int i;
	int b1,b2;
	int  OrgPara[14];	// 14 个原始

	//-------------------------
	if(IS485COMMOD){ // 485 方式 ， 辅助 板 暂 时 无功能
		return SUCCEED;
	}
	//----------FZ1 板---------------------
	FillbufBy36Set(OrgPara);	//用于冉?非发送, 取 由 0x36 设玫� 14 个原疾问�
	i = 0;
	b1 = b2 = 0;
	do  // 对比
	{
		i++;
		if(!b1)	// 不相同则写参
			SendCommandToPannelB(GLKVALUESET,OrgPara); // 13个 1组 参 数
		if(!b2) //
			SendCommandToPannelB(GLKVALUESET1,(int *)&m_Para.ExpandPara[93]); // 20个2组 未用 参 数
		DELAY_US(70000);	//70ms
		if(!bThereFz1) break;	// 无响应 , ?
		if(i >= 4) break;  // 280ms
	}while(!(b1=CompareStr(OrgPara,Undata,14)) || !(b2=CompareStr((int *)&m_Para.ExpandPara[93],Undata1,20))); // 对比
	
#ifndef OLD_GLKMACHINE
	if(!CompareStr(OrgPara,Undata,14) || !CompareStr((int *)&m_Para.ExpandPara[93],Undata1,20)) // 不嗟仍蛩得鳙顺功
	{
		return GLKFUNSET_ERR;	// 多 裁 功 能 设 置 不 了
	}
#endif
	return SUCCEED;
}

void WriteNvaPressure() // 232 方式。 GLSC.  0x36 设 定 裁 床 负 压 值 + 收料速度 +钻孔速度1+ 钻孔速度2 + 预留1+预留2+预留3+预留4
{
	int  OrgPara[14];	// 14 个原始
	//-------------------------
	if(IS485COMMOD)  return ; // 485 方式 ， 辅助 板 暂 时 无功能
	//----------FZ1 板---------------------
	FillbufBy36Set(OrgPara);	//用于冉?非发送, 取 由 0x36 设玫� 14 个原疾问�
	SendCommandToPannelB(GLKVALUESET,OrgPara); // 13个 1组 参 数

}

// Glk_ioval
int bKeepPressure = 0;	// 正常气压
int Glk_FZParaSet(int bKeeppressure)	//铺助板参数设定, 多 ?周 边 功 能 ??, 员?(荒茉?TSK_yield_TSK 中调�)
{
	int nRet;
	U16 nvacset = DSPnvac_set;
	if(MachineModel != GLK_MACHINE) return SUCCEED; // 
//	if(bKiSensorBreak)				return GLKFUNSET_ERR;	// 多 裁 功 能 设 了

	if(bKeeppressure)	DSPnvac_set = m_Para.ExpandPara[71];	//FZ1ParaSet 用到 ExpandPara[71], ３终婵昭?10;
	bKeepPressure = bKeeppressure;	// 保存状态

	nRet = FZ1ParaSet();	//发送

	DSPnvac_set = nvacset; // 还原气压
	return nRet;
}
//extern void DELAY_US_Queue(unsigned long us); // 等队列 空的延迟
int FZ1motorOnOff_A(int bOn)
{
	int i;
	int cmd;
	int bFlag;
	int j;

	if(IS485COMMOD)	// 485 方式 设置 辅助 板 方式 暂时 无
	{
		return FAILED; 	//485 菔� 无该 功能, 则 返回 失败
	}
	//----- 232 方式 与 辅助 板 通信 ----------
	if(bOn)	cmd = GLKSTARTSHOULIAO;
	else	cmd = GLKSTOPSHOULIAO;
	i = 0;
	j = 0;
	do{
		do{ // 90ms 
			i++;
			SendCommandToPannelA(cmd); // 送 命 令
			OSTimeDly(15);	// 30ms //DELAY_US_Queue(30000);	//30ms, 保证 延迟等待 时 不 送料 W
			bFlag = ((Glk_states>>1) & 0x01); 	// 收 料 启 ?标 ?位
			if(bOn)
			{
				if(bFlag)	// 已 开
					return SUCCEED;	
			}
			else
			{ 
				if(!bFlag)	// 已 停
					return SUCCEED;
			}
			if(i >= 3) break;
		}while(1); 
	//-------------启动过窗不成功--------------
		if(!bThereFz1) break;	// 无响应 , 则返?
		if(bOn)	printf("\n Rec_motor no start!");
		else	printf("\n Rec_motor no stop!");
		OSTimeDly(50);	//DELAY_US_Queue(100000);	// 100ms, 保证 延迟等待 时 不 送料 W
		if(j++ > 3) break; //600ms 后退出 no
	}while(1);
	return SUCCEED;
}

//int FZ1motorOnOff(int bOn) //io16 + 通信, FZ1 收料信号. 开 /关 辅助送料电机
//{
//	if(bThereFz1)	FZ1motorOnOff_A(bOn);	// 向 FZ1 板送 送料开始信号
//	if(bOn)	DspIOBlock.X016= 0; //开启辅助送料电机
//	else	DspIOBlock.X016= 1; //关闭辅助送料电机
//	WriteDspIO();
//	//DELAY_US(100000);	// 该 延迟 保证 在等待时不会100ms
//	return SUCCEED;
//}
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
//---------------------the end ----------------
