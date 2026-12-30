//-----------------------------------------------------------------
//2012年1月30 WuYJ建
//功能: 双圆弧插补运动
//-----------------------------------------------------------------
#include "wyj_queue.h"
#include "Fpga_data.h"
#include "CutIOdef.h"
#include "DSP2833x_Device.h"

#include "Motion_function.h"
#include "EnCodeHPGL.h"
#include "include\cutter.h"
#include <math.h>
//#include <C28x_FPU_FastRTS.h>
#include "motion_darc.h"
#include "kory_COMMAND.h"
#include "ParaSet1.h"
//--------------------------- 
#include "Display_cut.h"

//----------------------------------
#define ARCE 0   //SetArcSaccPoint
#define ARC0 1
#define SARCE (1<<1)
#define SARC0 (2<<1)
#define SARCALL (3<<1)

#define ISPART	1
#define NOPART  0


//--------------------------------
#pragma CODE_SECTION(GetSacc_t_MutibyS,"RamFuncs");


#pragma DATA_SECTION(charlibs,"LibsRam");
char charlibs[10][300];  // 标签打印 0~9 字符码
//----------------------------------------------
//#define CMDTIME1		5		// 指令 5ms / 次
#define CMDTIME1		1000	// 1000	// 1000  指令 1ms / 次 , 匀速用
#define CMDTIME2		500		// 1000/3  指令 3ms / 次 , 匀速用
#define CMDTIME3		300		// 1000/3  指令 3ms / 次 , 匀速用
#define CMDTIME4		250		// 1000/4  指令 5ms / 次 , 匀速用
#define CMDTIME5		200		// 1000/5  指令 5ms / 次 , 匀速用
#define CMDTIME6		167		// 1000/6  指令 5ms / 次 , 匀速用
#define CMDTIME7		142		// 1000/6  指令 5ms / 次 , 匀速用
#define CMDTIME8		125    // 1000/8  8ms/次 , 加速用
#define CMDTIME10		100    // 1000/10 10ms/次 , 加速用
#define CMDTIME15		67		// 1000/15  15ms
//#define CMDTIME20		50		// 1000/20  20ms/次 , 刀智能
//#define CMDTIME30		33		// 1000/30  30ms/次 , 刀智能
//#define CMDTIME40		25		// 1000/25  40ms/次 , 刀智能

//----------------------
//typedef struct _caidua{
//	int bThisMachine;
//	int bUsed;
//	int Spx;
//	I32 x;
//	I32 y1;
//	I32 y2;
//	I32 len1;
//	I32 len2;
//}CaiDuang;

extern int fileloop;

//CaiDuang MutiCaiDuan = {0,0,0,0L,0L,0L,0L,0L};
int bHpgl_ZcomSet = 0; // 方向偏角为 0

F32 HpglVel = 0.0;  // 0 无作用
//---- 梯度 定义 -----------
TiDuVar_vel TiDu_Vt 		= {200000.0,5000.0,50000.0,5000.0,50000.0,590551.0,590551.0,0.25, 0.25,0.0133,0.0133,0};
TiDuVar_vel TiDu_Vt_E		= {200000.0,5000.0,10000.0,5000.0,10000.0,59055.0,59055.0,0.50, 0.50,0.0133,0.0133,0};
//TiDuVar_vel TiDu_Vt_E 		= {500000.0,5000.0,50000.0,5000.0,50000.0,39400000.0,39400000.0,0.1, 0.1,0.0020,0.0020,0}; // 空走参数
TiDuVar_Pwr TiDu_Pwr 		= {200.0,5000.0,50.0,5000.0,50000.0,   20000L,200000.0};

//F32 MachineCutting_Vel 		= 200000.0; // 1.2m/s
//F32 MachineUnCutting_Vel 	= 500000.0; // 3.0m/s
//F32 MachineCutting_acc		= 5905511.0; // 3.5G
//F32 MachineEmpty_acc		= 5905511.0; // 3.5G

F32 GetTaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); //laser 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile

extern int KorymodemStart;
extern F32 STARTVEL;
extern LaserData laserPara; // 激光参数
extern int bLaserDelayOn ; // 激光 延迟开启
extern void SetLaserScanPwr(U16 laserPwr); // 设置 激光扫描 功率， laserPwr 100分比。 不写 FPGA
extern U32 CombinData(U16 *pPara,int cnt);	//
extern int freshLaserPara();  // 返回 SUCCEED,QUEUEOVER. 齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。 发送 飞行切割 参数
extern int ClrFpga_RangeOver(); // 清除FPGA 的超出切割范围 标志

//-------------------------
extern int 	Fun_Pause;
extern int bPC_Syn;
extern F32 KDZ;
extern int ctrbit[];
extern U32 PL_X,PL_Y,Hpgl_PLX,Hpgl_PLY;
extern int bBladeBroakWarring ;	// 断刀报警标志
extern int bPN_WMove;
extern U16 XHomePos ,YHomePos ,ZHomePos ;

extern int ClrQueueFpgaCmd(); //int CancelQueueFpgaCmd(); int NormQueueFpgaCmd();
//---------------------------------
extern I32 ConvertMachineRangeToAbsx(I32 rangepps);	// 裁床 范围 座标 转换为 Absx (边走边裁的)
extern I32 ConvertFilecoorToAbsx(I32 xepps);	// 将 文件座标 转换 为 absx 座标
extern bool SetAccVelProfile(I32 dtvel,F32 v0in,int bSacc,U32 accpps); // 激光时可以固定acc=2M.  vt=v0+dtvel; accdenom==halfdtvel,steps==1, acc==2M
extern int DotLaserShot(kMotionCode *pM); // 激光出光 timeus
extern int WaitForSign(int bSoft,I32 Softpps); 	// 等待信号触发
extern I32 GetFlyDistancePPs(F32 xmm);  // mm-->fly_pps
extern int SetLaserPower_byTiDu(int bStart); // 设置激光出光轴功率与频率  参数
extern int LaserOnOff(int bOn); 	// 不开关使能， 只 开关 PWM 的有无
extern F32  CalCulateAcc_Sacc(F32 s,F32 vt,F32 v0);
extern F32 CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0);// laser 单倍
extern void SetLaserPWM_para(F32 maxVelpps,F32 maxPwr,F32 minPwr);
extern int GetAccMaxvByMint_limit_TiDu(F32 Sxy,const TiDuVar_vel *pTidu,TiDuVar_vel *OTidu); // 由 0 速 算 最高 速度 ， 由 Mint 限速，



//extern I32 ConvertFilecoorToMachinePoint(I32 xepps);	// 将 文件中的座标 转换 为裁床 对应 的 实际 位置座标
extern void IniTransferWithCut_ini(I32 distance_pps);  // 边走边裁初始化  distance TransferCoor_W
//extern bool  BianZhouBianCaiSet(int bBianZhouBianCai); // 写 入 FPGA
extern void ExcuteRealParaChg(); // 执行 实时参数
extern void  OSTimeDly (U32 ticks) ;
//extern void GetDriverS_maxvacc_20ms(F32 *vel,F32 *accx,F32 s,F32 v0); // 注: 只计算加速  驱  器 响 应 时 间
extern int SPMoveTo(pHpglLine pline);
extern int IsNextF_PN(); // 下一条 还是 PN 吗
extern int GetZoffsetAngle(int zvalue);	// 取 方向偏转值

//-----------------------------------

//F32 GetSaccProfile_Mix_Vmid(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc,F32 Vmid1); // 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
//F32 CorrectSaccProfile_ByS(Saccprofile *pSacc,F32 Sx); // v0,vt,Vmid1,Vmid2 不 变 ， 变 acc, S_all,S_arcs,Sacc_T
F32 GetGlobalTaccDistance(F32 acc,F32 v0,F32 vt);//laser GetDistance_Tacc
//F32 GetSaccProfile_Mix(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); // 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
//void CreateSacc2profile(const Saccprofile *pSource,Saccprofile *pTarget ); // laser  生成 Sacc2 段 的 Sacc
//bool Darc_sr_path_arc6_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,int bSacc,F32 molen,int bMuti); // 需定 arc, sacc  可以不定
void GetSaccProfile_A(Saccprofile *pSacc,F32 v0,F32 Vt,F32 Smax,F32 PauseAcc,int bSacc); //laser 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 由 v0,Vt,Smax 定 SaccProfile
//bool Darc_sr_path_line6_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,int bSacc,F32 molen,int bMuti); // 带 暂停 运动  struct arcsaccp *pPausePosition
F32 Get6AxisArcSmax(ArcPos *parc,I32 Dz,I32 Du,I32 Dv,I32 Dw,int bMuti); // 求模长
F32 Get6AxisArcMolen(ArcPos *parc,I32 Dz,I32 Du,I32 Dv,I32 Dw,int bMuti); // 求模长
F32 Get6AxisLineSmax(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand); // 求 muti 距离 长
F32 Get6AxisLineMolen(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand); // 求 muti 距离 长
void GetYunProfile(Saccprofile *pSacc,F32 Vt,F32 Smax,F32 pauseAcc,int bSetAcc); //laser 由匀速 Vt 初始 Sacc
bool DSaccMove_Muti(struct arcsacc *p,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause ,int bFiledu,int bSacc,int bMuti,int bLine ); // bMuti =0 时， Use old calculature.
bool   Darc_sr_path_B_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 Vt,bool bEnPause,int bFiledu,int bSacc,int bMuti,int bLine);// 设 v0, 若 暂停 v0-->startvel
BOOL LineMove_Line6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bThereYun);
bool Move_Axis6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bLine);
F32 GetSaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc); //laser 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
int PauseMove_Muti(struct arcsacc *p,F32 dz,F32 du,F32 dv,F32 dw,int bFiledu,int bSacc,int bMuti,int bLine); // 只定 p 中的 v0, arc
int SetTiDu_Pwr_fxhz(F32 fxhz,F32 PwrPermillage, TiDuVar_Pwr *pTiDu); // 设置 laser 频率，出光 最大千分比


//----------------------------------
extern F32 GetMindtangle(F32 dtangle);
extern BOOL FetchCurve_binLastPoint(pHpglLine  pLine,PHPGLLINECURVE m_pQ); //注: pHpglLine 一定不能为 psHpglLine
extern GetAccVelByMint_LARGE_Com(F32 Sall,F32 workacc,F32 vvmax,F32 V0,F32 *pacc,F32 *pvel,int bXYmove,F32 Expand); // 整 段线 , 首尾速度  相等. 匀速 YUNVELOCITY 或 加速标志 INCVELOCITY ,pacc,pvel 不需初始化. vmax 为限速.
extern F32 GetSaccRdySxByvel(Saccprofile *pSacc,F32 tagVx); // 以 Sacc 变速到 tagVx 所需距离
extern bool GetArc(ArcPos *parc,I32 x0,I32 y0,I32 xe,I32 ye,F64 angle); // angle 圆心角 , 有 正 负
extern F32 GetDistance_ByTx(const struct SaccProfile *pSacc,F64 t,bool bDec,int bSacc); // acc,v0,t,bDec
extern F32 GetVelocity_ByTx(struct SaccProfile *pSacc,F64 t,bool bDec,int bSacc); // t 时刻点的 速度

//extern void ArcAddCutOver(ArcPos *pArc,F32 OverDis,BOOL bDownOver); //抬刀用的是anglet, 落刀用的是 angle0, OverDis以弧长计算, units: pps,弧度, 弧度,pps . 圆心角+ -起始角
extern 	void DelHpglEncode();// 删除 解码 线程.
extern void ClrAlarmFlash(void);	// 清报警 闪烁
extern void ChkMotionandStart(); // 检测 运动 线程, 若已关闭则启动
//extern int SpPenUptoPath( int Spx);
extern void HaltHpglEncode(int *nRet);  // 只返回 SUCCEED, 暂停 解码 线程 ,唤醒  主 线程, 挂 起自己
extern int OnlySpPenDown(int Spx); // 只落刀指令
extern int HpglAutoSweep(int bladeid,int Spx); // 只 换 刀指令
//extern int pathSpChgSocket(int Spx); // 只 换 刀指令
extern BOOL PathMove_path3(int bSaveTailCoor,int bmk);
extern void assertEmpty(kMotionCodeQueue *pMQ); // 空队列检测
//			I32 AbsX,I32 distance,F32 Maxvel,F32 tms,int nCmd	); //插入 自动  送料 指令
extern int HpglCmdPauseCut();	// hpgl 文件 命令 暂停 切割
extern int ExecuteHpglFunc(int hpglcmd,kMotionCode *pM); // 设置 Hpgl 解码功能函数
extern void ErrorTrap(int errCode,int bwr); // 出错陷阱
extern void SaveLastFlagOnly(int bNoUpFlag); // 保存上次末尾座标
//extern F32	GetSaccVt_byAcc(F32 acc,F32 v0,int bDec);
U16 FileTimes = 0;

//----------------------------------
//int PauseArcMove(struct arcsacc *p,F32 dz,F32 du,F32 dv,F32 dw,int bFiledu,F32 acc,int bSacc,int bMuti);
void SetArcSaccPoint(struct arcsacc *p, ArcPos  *parc,int bp0,I32 z,I32 remz,I32 remu,I32 remv,I32 remw,F32 vx,I32 remx,I32 remy); //设置 弧 已到 位置
F32 GetUpAngle(int spx);
I16 Axis6LineMove(F32 dx,F32 dy,F32 dz,F32 du,F32 dv,F32 dw,F32 Vt,bool bVLoad,U32 Molen,int bFiledu);
BOOL DLineMove6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand,int bFiledu);


//bool Darc_tr_path_arc6(int bPart,ArcPos* pa,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc);
//bool Darc_sr_path_arc6(int bPart,struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc,int bSacc);
BOOL DSaccMove_Line6(struct SaccProfile * pSacc,F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause,F32 Expand,int bFiledu,int bSacc);
BOOL DSaccMove_Line6A(struct SaccProfile * pSacc,F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 vel,bool bEnPause,F32 Expand,int bFiledu,int bSacc);
int MillWashFun(int *pfinish);  // 清洗铣刀

//-------------------------------
extern void SetGreenFlash(int LightTime,int DarkTime);	// 设置 报警 灯闪
//extern F32 GetMotionSall(kMotionCode *pM,int cnt); // 计算  长度
extern F32 FGetMin(F32 a1,F32 a2);

extern F32 GetHighCompensate(I32 absx,I32 absy);  //非电机落刀返回 0,  取高度补偿值

//------------------------------
extern kMotionCodeQueue hMotionCode;
extern int GLKShiNengKeyStatus;
extern	F32 currXunHangPPs;	// 补偿后的高度值
extern int bInterruptErrSaved;
extern int bErrorSaved;	//出错 标志已保存标志;
extern int lastErrCode;
//extern F32 MoMutiple;
extern int bHighAdjustPoint;
extern int bNeedSavePara,bToEEprom;
//extern int MaxMotionCodeNo;
extern F32 VzClass;
//extern int bEnPauseS;
extern I32 lastFileDu,currFileAbsu;

//------------------------------
extern int WaitPathFinish(); // 等待运动结束
//extern bool SetClrOut(int Clrno,int bOn);
extern bool ClrDSPErrorAndSvon(int nMotornumber); 
//extern void DustOpenClose(int bOpen); // 开 吸 尘器,
//extern void ConvertHpglPara(FileHpglData* pHpgl,bool bToPulse); // hpgl-->pls
extern void SetParaFresh();	// 设置 参数刷新标志
extern void ErrorChkSave(int nRet); // 保存出错码
extern int GetBladeID_info(BladeID_Info *pInfo,int socketindex); // 取刀槽 信号 , 注 socketindex 只能是 1,2,3~9 . 其它 出错
extern void GetBladeID_info_Manual(BladeID_Info *pInfo) ;
extern void ClrManualSocket();	// 清除 虚 换刀 槽
extern void SetManualSocket(U16 bladeid,int socket);  // socket 为 0,1,2
extern I16 SimultaneUpDown(I32 absH1,I32 absH2,F32 vel1,F32 acc1);	// 2 高度同时 移动, 绝对 座标
//extern I16  m4_tr_UpDown(F32 v0,F32 vend,I32 DistX, I32 DistY, I32 DistZ, I32 DistU, F32 MaxVel,F32 acc,bool bPause,int bnAcc );
extern int LockDrillSyn(int bOn);	// 带同步的 紧/松 钻头
extern int ManSweepBladeToPC(int funno,int BladeID,int newBladeID); //通知 PC 手动换刀, 做相应提示 , funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后装刀, 手动 换刀 最多 等 3s
extern int EnterSweepBlade(int oldbladeid,int newbladeid,int funno);	// funno: 0--卸刀, 1---手动装刀, 2---先卸刀,笞暗?3-- 完成换刀 进入 换刀状态
//extern 	int AutoHighAdjust(void); //// 固定式 对刀方式   , 自 动 对 刀,
extern int	U8toInt16(U16 xx);
//extern void printf(const char * str);
extern void printf2B(U16 value,int format);
extern int ConfirmMillStop();  // 非铣刀 则返回 成功
extern void ClrPausePoint(void);	// 清除当前断点
extern int SimultaneUpDown_A(I32 absH1,I32 absH2,F32 vel1,F32 acc1,int bTorqueChk);	// 2 高度同时 移动, 绝对 座标

//------------------------------------
extern int FZ1motorOnOff(int bOn);
//extern int SetMutexOut_1(int bOn);  // use in main
//extern void SetMaterialDepth(F32 *pHigh,int bSet);
extern void printf2C(I16 value,int format);
//extern int GLKShiNengCheck(void);	// 使 能 状 + 面 板 报 警  状 态 检 测
extern int WaitToStartKey(int ); // 有错误码则不等待, 直接返回, 否则等待 使能键
extern void AlarmToIni(void);  // 报警初始化
extern void	SaveLianDong(void);	// 保存联动标志 , 暂停用
extern BkmCoor ResumLianDong(void);	// 还原联动
extern bool BKM_LianDong(int bOn); // 设 BKM 联动信号

extern F32 Y2mmToPPs(F32 revpps); // Y2 mm to pps
extern int BKM1HeadRotateHighReset(void);  //Only use for BKM Head2, 机头手动复位 有 z 偏角 , 无方向时不会复位方向轴
extern F32 PPsToY2mm(F32 revy2mm); // pps to Y2 mm
extern void ResumeHpglParaNew();  // 暂停时恢复hpgl 参数
extern void	SelHeadProc_A(int x); // 选  板
extern int NoRetAllPenUp();
extern int GetBKM_HeadNum();	// 取当前工作机头号
extern void FilePumpControl(BOOL on);	// 文件 中的 开关气泵 , 与运动队列致

//------------------------------------------
int bNewZP=0;
int bladeid=0;	// 刀号, 换刀用
//F32 	fManbiteAcc=10000.0;
F32 	UPAngle;


int 	bFileCut=0;
F32 	CmdTime = 0.01;	// CMDTIME5;
int  	bScanx = 0;
I32 	nScanLen = 0L; // 扫描长度

//------------------------------------------
extern volatile int bBarrier,bFastStop;		//被遮挡标志
extern int bBarrier1;		//被遮挡标志
extern int DintCnt;	//interrupt count
extern int bManualResetHead;
extern U16 CBoardMark;
extern int bCutterPlot;	//bCameraAdjust摄像头
extern BOOL bPointMove,bZPointMove;
extern Cutter2DPos PCPoint;
extern 	int		BarrierType;
//extern int bNoUpOverCut;	// 曲 线 不 抬 刀 , 不 要 抬 刀 过 切 量  标 志
//extern int GlobalErrorCode;



extern int nManbite ;	// 过 窗
extern volatile struct DSPIOstatus_var DspIOBlock;
//extern 	bool 	bTransMaterial,bManbitting;
extern int nPlotStatus,nNextPlotStatus;	// 喷墨设置停止的IO 口
extern int bXin1,bXin5,bXin6,bXin7;
//extern F32 HeadOffsetY;
//extern long Head1YCoor, Head2YCoor,HeadOffsetYpps;
extern BkmCoor HeadCoor,HeadCoorlast,HeadCoorlastlast;
//extern U16  BKM_HeadNum;		// 机头选通号

//-----------SDSP 信号---------------
extern int	bPsdsp[4];
extern int 	bNsdsp[4];
extern int  PenSubIndex;
//extern I32 	HpglPenDownHigh_bak;
extern int BKMResetCnt;	// BKM 机头自动复位用
extern SPECIALPARA SpecialPara,SpecialPara_buf; // 硬 件 参 数

//----------------------------
extern int GetEmg(void);
//extern int SPMoDaoTo(pHpglLine pline);  //-有断点保存----
//extern int Glk_ReceiveMaterialsOnOff(int bOn);  // 启 动 收 料
extern void WriteDspIO(void);
extern BOOL TransMaterial_Motor(I32 AbsX,I32 distance,F32 Maxvel,F32 tms,int nCmd);
extern void OffsetOrginSave(bool bRead); // 保存或读取  使用
extern F32 Getufactor(void);
extern F32 GetZRotate(void);
extern F32 GetCurrentZfactor(void);
//extern F32  GetGlobalPenVel(void);	 // 取全局抬落刀速度 -
extern int ChangeSocketBySocket(int socketno,int subindex); 

extern int CutRangeOverChk(I32 X,I32 Y); //x,y units: 0.01mm
extern F32 GetDistanceXY(F32 dx,F32 dy); // 求 Sxy 合 位 移
extern F32 GetDistanceXYZ(F32 dx,F32 dy,F32 dz); // 求 Sxy 合 位 移
extern bool Axis6Move(bool bXYZMove,bool bUVWMove,bool bArc,bool bLoad); // 6 轴运动
extern int GetWAxisAlarm(void); //过窗报警检测

//-----------------------------------------------
extern U16 GetPauseCase(void);
extern void ShowErrorMessage(int ErrorCode); //显示出错信息
extern bool ClrMotorErrorAndSvon(int nMotornumber);	//复位出错
extern BOOL ClearMillingError(void);
extern int GetBladeIndex(int SPx);
//extern int SPPunchTo(pHpglLine pline);  //冲孔,平刀
extern void InsertLinePenUpA(kMotionCodeQueue *pMQ,int Spx);
extern F32 GetMaxHigh(int model); //units: 0.01mm
extern int GetUnClearError(void);
//extern I16 MotorAlarmCheck1(void);
//extern void printftopc(int errorcode);	//	
extern void printftopc_onlypc(int errorcode);	//	
//extern int SpAllPenUp(int SPx);
extern BOOL AllHigh_Rotate_Reset(void);  //自动清除警报
extern I16 	AllPenUp_A(int bUnMotorMove);
extern F32 GetSaccTvt(F32 sacc,F32 v0,F32 t);	// 计 算 s 的 速 度
//extern F32 GetMachineMint(); // bMuti 中 间
extern bool IsNeedDirection(int SpNum); //是否需转较蚺卸?
//extern float GetDs(kMotionCode *pM);

//--------------------------------------------------
extern void DebugTrap(int errCode,int bwr); // 正式发行后 ,. 不需要 , 可置为空函数
extern bool IsThereHead(void);
extern int HighReset(int _mmsteps);
extern 	void printf(const char * str);//向监视口显示信息,1次最多200字符
extern int GetbDir(int SPx);	//取是否需要方向
//extern int GetMainSocketbySpx(int  SPx,int *SubIndex);
extern F32 GetMinAcc(void);  // 取最小加?
extern void ShowDspMessage(char *pS); 
extern 	bool SetSvon(int nMotornumber,bool bSVON);
extern void ClearAllBarrier(void); //清除物
extern I16 GetHighAlarm(void);
extern I16 GetRotateAlarm(void); //检测 Rotate 警报
extern I16 HeadAlarmCheck(void);
extern bool ClearHeadMotorError(void);
extern 	void	FetchArcMaxXY(ArcPos *parc,F32 *pmaxX,F32 *pminX,F32 *pmaxY,F32 *pminY);
extern void PauseSaveDebug(void);		//调试用
extern int FanCuiOn(bool bOn); //1---反吹off,0---开
extern int ManualHeadReset(int _mmStep);

extern void SendCoorToScia(); //发送座标到 SCIA
extern BOOL GetCBoardErrMark(U16 cmd,U16 *pmark);
extern 	int ShowPauseCase(void); //显示暂停原因
extern 	BOOL ClearCBoardError(void);
extern int GetByteStr(char *str,U16 value); //取8bytes 字符 symbol
extern void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub,F32 *dx,F32 *dy); //
extern 	void ShowBarrierStopMessage(void);
extern int FinishSweepBlade(int bladeid);	// 结束换刀状态

//----------------added by wuyj-------------------
extern I16 AllPenUp();

//extern int CurveSpeedDeal(PHPGLLINECURVE m_pQ); //计算确定转角速度
extern F32 GetDircet_dz(F32 dx,F32 dy); //当前位置到目标方向的相对值
//extern bool minMoveXYZLine(bool bLoad);
extern bool minMoveXYZLine_Quick(bool bLoad);
//extern bool minMoveUVWLine(bool bLoad);
//extern bool MoveSelectLine(bool bXYZMove,bool bUVWMove,bool load);
//extern bool MoveJKLMLine(bool load);
//extern int ChangeSocketBySpx(int SPx);	//换刀
extern void ShowMessageA(char *str);
extern void ShowMessageB(char *pc,int value);	//显示数据
extern void ClrAllPausline(void);	//清所有断点
extern void IniHpglEncode(void);	//初始化解码及暂停数据
extern void LinePosToPPs(pHpglLine pHline,plinePos pLine); //转换为pps座标
//extern float GetSaccVtoT(float vt,float vmin,float w,float acc);//计算Sacc 的 V 所对应的时刻 T
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);

//------5个运动函数----实现所有运动 (除落刀笔外)-------------
extern int SPCircleTo(pHpglLine pline);
extern int SPArcTo(pHpglLine pline);
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);
extern int SPPGMoveTo(pHpglLine pline);
extern int LineTo(pHpglLine pline);
extern int SPLineTo(pHpglLine pline,int bTop,int nochk_Rangeover);  // 冲孔与裁断 , 一定抬刀
extern int XIEDAOSPLineTo(pHpglLine pline,int bTop);
extern int CurveDeal(PHPGLLINECURVE m_pQ,int bmk);
//extern int ResumePathTo  ();	//停止后重新恢复运动
//int PausePointMove();//若 MotionVarBlock中有断点,则按MotionVarBlock ,否则按 PausPoint中的断点运动
//extern void ClearLastPausPoint(void);
extern void ResumFileSpace(void); //恢复数据区
extern void PausePointSave();
extern BOOL DebugCoordinate(I32 X,I32 Y,I32 *dx,I32 *dy);

//----------------extern function-----------------
extern void Curve_pQ_Clear(PHPGLLINECURVE m_pQ);
extern void ConvertCutterInfoValueTo(CutterParaInfo *pPara,bool bMillingSpeed,BCutterParaInfo *pOrgVal);
extern void ToolSocketsZero();
extern int RotatePluseTo(I32 Z);
extern unsigned int EnCodeHPGL_MC_ReadHPGL(HpglLine *lPos);
extern void IniHpglPara(); //FileHpglData* pHpgl;	//Initialize Hpgl decode vel and acc parameters

//---------PATH MOVE----------------
extern psHpglLine Curve_pQ_Remove(PHPGLLINECURVE m_pQ);
extern int  Curve_pQ_GetQueueLen(PHPGLLINECURVE m_pQ);	//取已插入的个数
extern BOOL Curve_pQ_m_Append(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int linecnt);
extern BOOL Curve_pQ_m_AppendA(pHpglLine  pElement,PHPGLLINECURVE m_pQ,int linecnt);
extern void TSK_yield_TSK();
//extern unsigned int  ReCalculateMinDistance(void);  //计算解码的最矩长度
//----------单位换算------------------
extern F32 CalculateFilefactor(void);//计算"文件--->脉冲"的比例


//---------motion function------
extern f32 GetCutDirectionA(F32 dx,F32 dy,F32 *pSxy);
extern I16 GetAlarm(void);  		//报警检测-------
extern bool IsSameXian(F32 x0,F32 y0,F32 xe,F32 ye);
extern void GetXianPoint(F32 x0,F32 y0,bool bPos,F32 r,F32 *px, F32 *py);
extern bool MoveXYZArc(bool changv);
//extern I16 Alarm_Deal(void);	//报警响应程序
extern F32 GetDistance_Sacc(const struct SaccProfile *pSacc,f32 t);
extern F32 GetVelocity_Sacc(const struct SaccProfile *pSacc,F64 t,bool bDec);
extern F32 GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0);	//laser  整段s加速
extern F32 GetGlobalTaccDistanceByV(F32 acc,F32 vt,F32 v0);	//laser  整段s加速
//extern	bool SetSaccP0(void);
extern F64 GetTACC_T(F64 acc,F32 v0,F32 vt);  // laser
extern F64 GetSACC_T(F64 acc,F32 v0,F32 vt);  // laser
extern U32 SACC_T2SACC_Fa(F32 acc,F32 nSACC_T);
//extern bool SetSacc_f(U32 acc,U32 sacc_f);
extern bool SetSacc_Aadd_Dadd(I32 acc,F64 sacc_f,int bSaccfirst);
extern void WritePortSCIB(char *data,int lenx);	//出错信息
extern	bool suppress(I16 x,I16 y,I16 z,I16 u,I16 v,I16 w,I16 j,I16 k,I16 l,I16 m); //防振动
//#define SetTacc(a) SetLinearAcc(a)
extern bool SetLinearAcc(U32 Linearacc);//设置Tacc--
extern F32 GetdAngle(F32 angle0,F32 anglet,bool bPos); //计算夹角
//extern F32 GetMaxSacc(SaccfVx* accv);
extern void CalculateCurveDir(PHPGLLINECURVE m_pQ);

//------------ 根 据 sp  取 相 应 的 刀 座 号 及 刀 具 信 息 -----------
extern void GetSocketAndBlade(pHpglLine pline,int *psubindex);
extern void Hpgl_IN_Deal(void);
//extern int CuttingHighChk(int bUpYaLiao);	// 切割前 高度检测, 若需定高度 则需 要对刀

//----------------extern variable-----------------
extern HPGLLINECURVE Curve_pQ_v;		//hpgl queue
//extern CutterParaInfo Para;   //子程序时变量
extern CutterParaInfo m_Para;	//m_CurrentPara,m_CurrentPara1;
//extern bool bChangeToolZreset; //baiyan zhuandao
//extern BOOL FailFlag;  //切割失
extern volatile BOOL m_bStop; //切割状态
extern unsigned int MachineRdy;	//机器准备好标志
extern F32 	MotionDt; 
extern volatile int dspstatus;
extern int FpgaWriteErrorCnt;
extern int FpgaReadErrorCnt;
extern int BadFpgaRead;
extern volatile int BadFpgaWrite;

//-----------解码---------
//extern 	FileHpglData 	HpglVarBlock;   //解码的全局变量
//extern 	int 			repeatcutable;  //可重
extern 	kPausePoint  	PausePoint;		//上次断
extern 	int 			PageNo;			//分页数
extern 	int  			AlarmStatus;		//记录 报警 时的当前哪种报警
//---------运动数据数---
//extern int		 MotionCodeNo;  //存入的指令数
extern int 		 MotionCodeHead;
extern 	BOOL		bLastFileFinished;	//上次切割完成标志
//extern I32 		 MAXAbsx;	//自动送料使用
//----------------local function-----------------
//int PausePointMove(int bsacc,F32 v0,I32 dx,I32 dy,I32 dz,I32 du,I32 dv,I32 dw,F32 Lacc, F32 Expand,int bFiledu);


F32 CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0);
//F32 CalCulateDt_Tacc(F32 acc,F32 v0,F32 vt);
F32 GetVx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);
F32 GetSx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);
F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec);
F32 FtoINT(F32 x);
float	GetSaccVt_A_P(struct SaccProfile *pSacc,float Sdec,int bDec); //对应时刻 pSacc->dt_t
//void BaseMotionPauseSave(int bArc,ArcPos *pa,F32 vel,I32 TargetX,I32 TargetY,I32 TargetZorDZ,int bUVW);
//BOOL DTaccMove_Line6(struct SaccProfile * pSacc,F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause,F32 Expand,int bFiledu);
//bool Darc_tr_path_line6(const GlobalAllCoor * pCoor,const ArcPos* pa,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 acc,int bSacc);

//int CutOverYChk_BKM(F32 x,F32 y) ; //pps , x,y 需移动距离 pps
void GetRangeY(F32 *pmax,F32 * pmin);

//------added by wuyj 2012.6.14---------
HpglLine  Hpglpos,Hpglpos1,Hpglpos2;	//最近取出的3点
//HpglLine  PauseHpglPos;		//暂停恢复用
int 	  bResetOffset=0;
//F32 	  MaxXlen=0;
int		bThereEmg=0;
int 	bAutoHigh[12] ;		// 需  对刀 找高度  标志


//-----------------------------
//typedef struct _OffsetCoor{
//	I32 Dx;
//	I32 Dy;
//	I32 Dz;
//	I32 Du;
//	I32 Dv;
//	I32 Dw;
//	F32 Expand;
//	F32 acc;
//}OffsetCoor;

#define SACC 1
#define TACC 0

//----------------------------------------------
//-----------------------------------------------



//---------------------------------------------------------------
// 公式：dv = -(v0+Tx/2*acc)+-sqrt((v0+Tx/2*acc)*(v0+Tx/2*acc)+2*acc*Sall;  //Tacc 的 Dv 计算公式
// 因为 只取正，所以 dv = -(v0+Tx/2*acc)+sqrt((v0+Tx/2*acc)*(v0+Tx/2*acc)+2*acc*Sall; // acc 只取正值。
//F32 GetTaccVt_Mix_byS(F32 acc,F32 Sall,int bDec,F32 v0,F32 Tx)	//F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec)
//{
//	// 公式： dv= Vt - v0;  Vt = -Tx/2*acc + sqrt((v0+Tx/2*acc)*(v0+Tx/2*acc)+2*acc*Sall; // acc 只取正值。
//	F32 tmp1,tmptmp1,tmp2,tmp3;
//	F32 sqrt_v,dv,Vt;
//
//	//------------------------------
//	if(acc < 0.0) { ESTOP0; acc = -acc; }
//	if(bDec)	acc = -acc; // 减 速 时 需 模拟 acc 为 负
//	acc *= 10.0;	// 需以 10 倍计算
//	//-- v0+Tx/2*acc ------
//	tmp1 = v0 + Tx/2*acc;
//	//---- 2*acc*Sall------
//	tmp2 = 2*acc*Sall;
//	//---(v0+Tx/2*acc)*(v0+Tx/2*acc)---
//	tmptmp1 = tmp1*tmp1;
//	//---sqrt((v0+Tx/2*acc)*(v0+Tx/2*acc)+2*acc*Sall---
//	tmp3 = tmptmp1 + tmp2;
//	if(tmp3 < 1.0)	{ ESTOP0; sqrt_v = 1.0; }
//	else			sqrt_v = sqrt(tmp3);
//	//---- 求 变化 速度 -------
//	dv = -tmp1 + sqrt_v;
//	Vt = v0 + dv;
//	if(Vt < 1.0)  { ESTOP0; Vt = 1.0; }
//	return FtoINT(Vt);
//}


//----------------------------------------------
F32 GetSaccVt_Mix(F32 acc,U32 Sadd,F32 v0,bool bDec,int bSacc)	//laser  Global. CalculateEndVelocity_Sacc(F32 sacc,U32 Sadd,F32 v0,bool bDec)
{

// 公式: Sall = S_sacc + S_tacc +- Sacc_com;  // Sacc 全程，S_tacc 混合段Tacc的距离 ， Sacc_com --Sacc上移后的 补偿距离
	F32 Vt; //Vmid1,Vmid2,dv;
	Saccprofile sacc1;

	//-----------------------------
	if(acc < 10.0)  { ESTOP0; acc = 10.0; }
	//---------------------------------
	sacc1.pauseacc = acc;	// 暂停时的 ACC
	// *bSaccTacc = 0;
	// 距离 太短 则 转为		//单纯 的 Sacc
	Vt = GetSaccVt(acc,Sadd,v0,bDec); // laser  acc 可以大于 1MHz
	if(Vt < STARTVEL)  { ESTOP0; Vt = STARTVEL;}
	//-------- DEBUG ---------
	GetSaccProfile_A(&sacc1,v0,Vt,Sadd,acc,bSacc);	//laser 从 尾 部 开始 。计算 Sacc 形状 , Sarcs 需用到
	return Vt;

}
//-----------------------------------------------
//重新切割内存中已有数据
void RepeatCutFile_Ini(void)  //repeatcutable 重新切割已有数据
{
	DelHpglEncode(); 	// 删除 解码线程
	OffsetOrginSave(1);	//读上次相对原点到 OffsetX,OffsetY 中
	HPGL_Initialize(); 	// 文件 解码初始化
	ResumFileSpace();	 //恢复数据区
}

//void ResumeCutFile_Ini(void)  //repeatcutable 重新切割已有数据
//{
//	HPGL_Initialize(); 	// 文件 解码初始化
//	ResumFileSpace();	 //恢复数据区
//}


F32 Wfactor = WFACTOR;
extern float Precision;
//F32 GetManbitePauseAcc(F32 vel)	// 取 送 料 暂 停 加 速 度
//{
//	F32 tmp;
//	F32 acc;
//
//	if(ENMOVEWITHCUTTING)
//		tmp = 10.0/Precision;// 边走边裁
//	else
//		tmp = 10.0 * 100.0 * Wfactor; // 0.1m/ss
//	acc = vel/8.0;	// 0.8s 加速到最高
//	if(acc < tmp) acc = tmp;
//	//fManbiteAcc = acc;
//	return acc;
//}

//----------------------------------------------------------------
extern unsigned int  CalculateMinDistance(void);
extern int MinDistance;
//修改HPGL文件长度单位,影响长度参数
void HpglUnitChange(void)
{
	//To add unit change program
	//1.修改步长因子,偏移量,裁床范围为固定单位mm,因此不需修改各个偏移量,裁床范围等,
	CalculateFilefactor();	 //calculate Filefactor, (XYfactor)
	//2.以脉冲为单位的参数也不需修改
	//3. 修改解码的最短
	//ReCalculateMinDistance();  //calculate mindistance 相同点判断用
	MinDistance = CalculateMinDistance(); //calculate mindistance 相同点判断用  必须初始化HpglUnit Precision后用

	return;
}

//--------------------------------------------------------------
//Xiang Xian adjudge  
bool IsSameDirectionB(ArcPos* pA,bool bPos)
{
	float angle;
	
	angle = GetdAngle(pA->angle0,pA->anglet,bPos);  //可
	if(angle == 0.0) {ESTOP0; return 0;	}// 

	if(IsSameXian(pA->x0,pA->y0,pA->xe,pA->ye) != FANXIANG)	//同象
	{
		if(bPos) //正方向
		{
			if(angle > 0)  return 1; // 同方向
			else		   return -1;// 跨象限
		}
		else  //负方向，顺
		{
			if(angle > 0)  return -1;// 跨象限
			else		   return 1; // 同方向
		}
	}
	else 
		return 	-1;	//不同象则 跨象限
}

// 小 数 取 整
F32 FtoINT(F32 x)
{
	if(x > 0.0) x = (I32)(x + 0.5);
	else		x = (I32)(x - 0.5);
	return x;
}

void SetMvt(F32 vel)
{
	Mvt = vel;
	if(vel < 50) 			Mvt = 50;
	if(vel > MAbsMaxvel) 	Mvt = MAbsMaxvel;
	if(vel > MAbsMaxvel+1 || vel < 49)
	{ ESTOP0;	ssprintf("\nMvt_Err%-5.0f ",vel); }
}

//extern bool MoveJKLMLine_Q(bool load); // 同步用 , 节省 Queue 空间
// 同 步 FPGA 速 度
int bJKLMsysIni = 0;	// jklm 初始化
extern bool SynByAxisL(I32 v0); // 只同步速度

extern void ShowVelTooLow();
extern void ShowVelTooLarge();
extern F32 GetManbiteCurrentVel();
//extern int IsManbiteWithMove();
I32 xyzMoveSpeed = 1000;
bool SynSpeedMove_6(int Axisno,F32 vel) // 不能重复调用, 否则 MoMutiple 将会为 1, 将无调节作用. use L axis, 6 轴 同 步 FPGA 速 度
{  // 尽量保持 速度 不突变
	F32 v0,dtv; //bbi;

	//------------------------------------------
	MotionDt = 0.0;	//0us 运动时间
	//if(btestJKLM)	{SetMvt(vel);	return SUCCEED;} // 测试用 use for debug
	//if(Axisno == AxisL) {SynByAxisL(vel); 	return SUCCEED;	}	//
	//---- 变化 模长 ----------------
	v0 = (F32)Mvt;
	dtv = vel - v0;
	if(fabs(dtv) < 999.0 ) 	{   return  SUCCEED;	}	// 不需同步
	SynByAxisL(vel);
	//------- 其它情况放在  外 处理 -------

	return SUCCEED;

}


bool SynSpeedMove(F32 vel) // 不能重复调用, 否则 MoMutiple 将会为 1, 将无调节作用. use L axis, 6 轴 同 步 FPGA 速 度
{
	return SynSpeedMove_6(AxisX,vel); //AxisL
}

//计算插补的虚拟长度(比实际长度长或相等)
//bi 是实际长度长/虚长度 ,bi<=1
F32 GetArcDistance(ArcPos *p,F32 Dz)
{
	F32 	Distance,ArcsAll,lines,arcs;
	
	//if(p->bLine == 1)	// 直线
	lines = GetDistanceXY(p->xe - p->x0, p->ye - p->y0);
	//else				// 弧
	arcs = GetArcs(p->r,p->angle0,p->anglet); //计算总弧长
	ArcsAll = max(lines,arcs);
	Distance = GetDistanceXY(ArcsAll,Dz);

	p->bi = ArcsAll/Distance; //bi==0时不会出错
	return Distance;
}


F32 GetCmdTime(F32 t,F32 vx)	// return s 取 指 令 的 最 小 时
{
	F32 dt = 4000.0/vx; // units: s
	if(laserPara.bDotPwr)  	CmdTime = 0.005; //CMDTIME5; // 扫描模式采用 5ms
	else					CmdTime = 0.001; //CMDTIME1; // 1ms
	CmdTime = min(CmdTime,dt);
	return CmdTime;
}

I32 _400mmSpeedPPs,_250mmSpeedPPs,_150mmSpeedPPs,_80mmSpeedPPs;
void IniSpeedPoint() // 初始化速度点
{
	_400mmSpeedPPs = 400.0/Precision; // 0.5m/s --> pps
	_250mmSpeedPPs = 250.0/Precision;	// 0.25m/s --> pps
	_150mmSpeedPPs = 150.0/Precision;	// 0.15m/s --> pps 
	_80mmSpeedPPs = 80.0/Precision;		// 0.08m/s
}

//int Getddt(F32 *pddt,F32 dt,int n)  // 与 GetCmdTime 配合 40ms ?, 最小 3.3ms 指令
//{
//	F32 ddt = dt;
//	if(n>2 && Mv0 < _400mmSpeedPPs) {	ddt += dt; n--; }// FAST  0.4m/s, 每步时间加倍
//	//if(n>2 && Mv0 < _250mmSpeedPPs) {	ddt += dt; n--; }// FAST 低速时, 0.25m/s, 每步时间加倍
//	//if(n>2 && Mv0 < _150mmSpeedPPs) {	ddt += dt; n--; }// FAST 低速时, 0.15m/s, 每步时间加倍
//	//if(n>2 && Mv0 < _80mmSpeedPPs) {	ddt += dt; n--; }// FAST 低速时, 0.08m/s, 每绞奔浼颖?
//	*pddt = ddt;
//	return n;
//	//----- 无检测 -------
//	// *pddt = dt;
//	// return n;
//}
//int HighDebug = 0;
void FlagDisp(int x,F32 val)	// 标志 显示, 调试用
{
	int no;
	//if(!HighDebug)	return;	// 非调试状态 不显示
	no = x;
	switch(no)
	{
		case 0:
			ssprintf(" ErrH "); break;
		//case 1:	// 抬 显示高度值MotionVarBlock.AbsU
		//	ssprintf("\n Up:Absu=%5ld,SetDeps=%5.0f,lastDu=%5ld ",Absu,HighSetDeps,lastFileDu ); break;
		//case 2: // 落到底
		//	ssprintf("\n Down:Absu=%5ld,SetDeps=%5.0f,lastDu=%5ld ",Absu,HighSetDeps,lastFileDu ); break;
		case 3: // 显示 du， single
			ssprintf(" +%4.0f ",val); break;
		case 4: // 显示 du , 分段 中
			ssprintf("%4.0f ",val); break;
		case 5:	// 显示 V 字刀眼 理出错
			ssprintf("\n V_DEAL_ERR "); break;
		default:
			break;
	}
}

// debug du
//int	IsDuZero(F32 dx)		// debug  检测 du 是否为 0
//{
//	if(fabs(dx) < 1.0)
//		return 1;
//	ESTOP0;		DebugTrap(FUNCCALLERROR);	// 锁住  ssprintf(" du_ERR ");
//	return 0;
//}

F32 GetSxyzMo(F32 Sxyz,F32 Suvw) // 取矫嬖硕械?模长 , 未乘 3
{	
	F32 Smax;
	Smax = (Sxyz > Suvw) ? Sxyz:Suvw ;  // 以 Sxyz 的 3 倍与 Suvw 比, 以免办 Vxy. 当 Sxyz=0 , Suvw 按 V运动
	return Smax;
}

//extern int NoHighCom;
I32 currFileAbsu = 0L, currFileAbsu_bak = 0L; // 函数 切割 使用
I32 SumComDu = 0L;  // 补偿的 高度值
//I32 SumAbsuByFunDu = 0L; // 通过 函数 Du 累加的 值
int bEnSyn = 0;
// 最小 6 轴运动 函数 ,pv0,Expand 同步用 , 不发送到 FPGA
// 带 高度 巡航 计算
I16 currentDRThighpps = 0;
F32 DRThigh_k = 0.0;
F32 maxDRThighpps = 0.0;

void IniDRThigh()  // 初始化  轮刀 压刀 参数
{
	F32 _1mVel = 1000.0/Precision;
	F32 _02mm  = m_Para.ExpandPara[205];//Unit:0.002mm  0.25 * 100.0 * Ufactor;
	_02mm = _02mm*0.2*Ufactor;	// 0.002mm-->pps
	DRThigh_k = _02mm/_1mVel;
	maxDRThighpps  = 40.0 * Ufactor; // 0.4mm 的  upps
}


extern int IsMotorCtr(int PenSocket,int SubIndex); // 查 询 当 前 是 否 为 电 机 升 降 方 式
F32 GetDRTHighpps(F32 Vt)
{
	F32 ddu;
	if(m_Para.ExpandPara[205] == 0)	return 0.0;
	if(CurrentSubIndex != 1)	CurrentSubIndex = 0;
	if(IsMotorCtr(CurrentSocketNo,CurrentSubIndex) && CurrentDownGrade == 2)  // 电机控制 , 在 2 级落刀处
	{
		int lastDRThighpps = currentDRThighpps;
		if(Vt < 10000.0)	currentDRThighpps = 0.0;
		else				currentDRThighpps = FtoINT(Vt*DRThigh_k );
		if(currentDRThighpps > maxDRThighpps)	currentDRThighpps = maxDRThighpps;
		ddu = currentDRThighpps - lastDRThighpps;
		return ddu;
	}
	return 0.0;
}

F32 debugVx = 150000.0;
I16 Axis6LineMove(F32 dx,F32 dy,F32 dz,F32 du,F32 dv,F32 dw,F32 Vt,bool bVLoad,U32 Molen,int bFiledu) //  可能 由  转来的
{
	int bxyz,buvw;
	int nRet = SUCCEED;
	//F32 ddu;
	F32 Suvw,Sxyz,Smax;
	F32 dtbak = MotionDt;

	//------ 不移动处理 -------
	if(fabs(dx) < 1.0 && fabs(dy) < 1.0 && fabs(dz) < 1.0 && fabs(du) < 1.0 && fabs(dv) < 1.0 && fabs(dw) < 1.0 )  
	{	F32 Dt;
		//ESTOP0;	// 可能 出错
		Dt = MotionDt * 1000000.0;	//us 
		if(Dt > 1000.0) Dt = 1000.0;
		FPGA_DELAY(Dt);
		return SUCCEED;
	}
	//------------- 检测 -----------------------
	//Sxy = GetDistanceXY(dx,dy);
	Sxyz = GetDistanceXYZ(dx,dy,dz);
	Suvw = GetDistanceXYZ(du,dv,dw);
	Smax = FtoINT(GetSxyzMo(Sxyz,Suvw));	//Smax = (Sxyz > Suvw) ? Sxyz:Suvw ;
	if( Smax > Molen) {  // > 模 长 表示  出错
		ESTOP0;
		Molen = FtoINT(Smax) + 1.0;
	}

	//--------------文件高度 计值-------------------------------------
	if(bFiledu){  // 先加 du , 然后 设置 buvw
		currFileAbsu += du;	// 文件 高度
	}
	//------------ 巡航高度 计值 -------------
	bxyz = buvw = 0; 	if(fabs(dx) >=1.0 ||fabs(dy) >=1.0 ||fabs(dz) >=1.0 )  bxyz = 1;

	//------------------------------------------------------
	if(fabs(du) >=1.0 ||fabs(dv) >=1.0 ||fabs(dw) >=1.0 )	
		buvw = 1;
	//------- 速度同步处理 ----------
	if(bxyz || buvw) // 插入 du 之后的处理
	{
		 
		InputLineMoveData(Vt,dx,dy,dz,du,dv,dw,Molen); // Molen 为 模长
		if(!Axis6Move(bxyz,buvw,(bool)NOARC,bVLoad))  goto queueover;  // 非 arc 的 6 轴运动
	}
	MotionDt = dtbak;
	return nRet;
queueover:
	nRet = QUEUEOVER;
	MachineRdy = 0;		// 机 器  准 备 好
	return nRet;
}

// 最小弧 , pv0,Expand 同步用 , 会修改 pArc
//  带 高度 巡航 计算
I16 Axis6ArcMove(ArcPos *pArc,F32 R,F32 dz,F32 du,F32 dv,F32 dw,F32 Vt,bool bVLoad,F32 MOarcs,F32 arcs,int bFiledu)  //
{
	int bxyz,buvw;
	int nRet = SUCCEED;
	F32 dx,dy;
	//F32 ddu;
	//F32 bErr=0;
	F32 Sxyz,Suvw,Smax,Sxy;

	//-------------------------------
	//ESTOP0;
	dx = pArc->xe - pArc->x0;
	dy = pArc->ye - pArc->y0;
	//------ 不移动处理 -------
	if(fabs(dx) < 1.0 && fabs(dy) < 1.0 && fabs(dz) < 1.0 && fabs(du) < 1.0 && fabs(dv) < 1.0 && fabs(dw) < 1.0 )  
	{	F32 Dt;
		Dt = MotionDt * 1000000.0;	//us 
		if(Dt > 10000.0) Dt = 10000.0;
		FPGA_DELAY(Dt);
		return SUCCEED;
	}
	//----------非 弧 判断 --------------
	if(fabs(dx) <= 2.0 || fabs(dy) <= 2.0) // 值太小时, arc误差太大, 所以转为  转为 直线
	{
		//ESTOP0;
		printf("Ar2Ln1 ");
		//v0= *pv0; *pv0 = Vt;
		return Axis6LineMove(dx,dy,dz,du,dv,dw,Vt,bVLoad,MOarcs,bFiledu);  // 转为 直线
	}

	//----------弧运动 ---------
	Sxy =  GetArcDistance(pArc,0.0);
	Sxyz = GetArcDistance(pArc,dz);  //  arc.bi, 取圆 ３
	Suvw = GetDistanceXYZ(du,dv,dw);
	Smax = GetSxyzMo(Sxyz,Suvw);	//Smax = (Sxyz > Suvw) ? Sxyz:Suvw ;
	//---------------------------
	if(MOarcs < 4.0) { ESTOP0; MOarcs = 4.0; R = 4.0; }
	//------------ 巡航高度 计值 -------------
	bxyz = buvw = 0;
	if(fabs(dx) >=1.0 ||fabs(dy) >=1.0 ||fabs(dz) >=1.0 )
	{
		bxyz = 1;
	}
	//-----------------------------------------
	if(fabs(du) >=1.0 ||fabs(dv) >=1.0 ||fabs(dw) >=1.0 )	buvw = 1;
	if(bxyz || buvw)
	{
		ArcPos arc = *pArc;

		Marcx0 = (I32)pArc->x0;
		Marcy0 = (I32)pArc->y0;
		Marcxe = (I32)pArc->xe;
		Marcye = (I32)pArc->ye;
		Mr	   = (I32)R;		//  弧用。  注: 非半径, 半径的 模长,  R 已 乘 4.0
	//-------------------------------
		Marcs  = (I32)MOarcs;		// 圆弧 长度 ,Z 轴用
		InputLineMoveData(Vt,dx,dy,dz,du,dv,dw,MOarcs); // Molen 为 模长
		MSxy = arcs;	// 弧长 , 只能放在 Input 后 , 会覆盖
		if(!Axis6Move(bxyz,buvw,(bool)ISARC,bVLoad))  goto queueover;  //  arc 的 6 轴运动
		// *pv0 = Vt; // Vt
	}
	return nRet;
queueover:
	nRet = QUEUEOVER;
	MachineRdy = 0;		// 机 器  准 备 好
	return nRet;

}


//---------calculate distance for Tacc -- T形------
//T
#define GetDistance_Tacc(a,b,c)  GetGlobalTaccDistance(a,b,c)
F32 GetGlobalTaccDistance(F32 acc,F32 v0,F32 vt)  //laser   GetDistance_Tacc
{	// s= (vt*vt - v0*v0)/2a
	F32 s;
	
	acc *= 10;	//10 倍 关 系
	v0 *= v0;
	vt *= vt;
	s = fabs(vt-v0)/2.0/fabs(acc);
	return s;
}
//计算T形加速度Tacc
//vt,v0,s>0
F32 CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0)// laser 单倍
{ // acc = (vt*vt - v0*v0)/2s
	F32 acc;
	v0 *= v0; 
	vt *= vt;
	acc = fabs(vt-v0)/2.0/fabs(s);
	acc /= 10;	//10倍关系
	//if(acc < 0.0) acc = 0.0; 一定 >0
	return acc;	
}
// t = (-b+-sqrt(b*b-4ac))/2a
//acc,v0,vt>0
//F32 CalCulateDt_Tacc(F32 acc,F32 v0,F32 vt) // laser
//{
//	F32 t;
//	//t = fabs((vt/2.0-v0/2.0)/acc/10.0); // 因为只需要 实际速度的1/2 即可，FPGA内部有提升 2倍速度的功能。
//	t = fabs((vt-v0)/acc/10.0); // 因为只需要 实际速度的1/2 即可，FPGA内部有提升 2倍速度的功能。
//	return t;
//}

// t = (-b+-sqrt(b*b-4ac))/2a, s = v0*t + a*t*t/2;
F32 GetTacc_t_Muti(F32 sx,F32 v0,F32 acc,int bDec)  // laser  F32 GetTaccVt(F32 sx,F32 v0,F32 acc,bool bDec)
{  // t = (-b+-sqrt(b*b-4ac))/2a ; a=acc/2 , b=v0, c = -s 注:t为负则丢 , 灾挥 +
	F32 b,_4ac,t1,t2;
	F32 tmp1,tmp2;
	if(fabs(acc) < 50.0)	ESTOP0;	// ACC ==0 则出错
	acc *= 10.0;	// 10 倍关系
	b = v0;
	if(bDec) acc = -acc;
	_4ac = -2.0*acc*sx; // 4ac = 4*(acc/2)*(-s) = -2*acc*s
	//sqrt(b*b-4ac)
	tmp1 = b*b;  // v0*v0
	tmp1 -= _4ac;
	if(tmp1 < 0.0)	{ESTOP0; tmp1 = 0.0;}
	tmp2 = sqrt(tmp1);
	// (-b+-sqrt(b*b-4ac)/2a
	t1 = (-b+tmp2)/acc; 	// 值 小  2a = acc
	t2 = (-b-tmp2)/acc; 	// 值 大 .  2a = acc
	if(t1 < 0.0 && t2<0.0) { ESTOP0; return 0.01; }
	if(t1 < 0.0){
		if(t2 < 0.0)	{ ESTOP0; return 0.01; }
		else			return t2;
	}else if( t2 < 0.0) {
		if(t1 < 0.0)	{ ESTOP0; return 0.01; }
		else			return t1;
	}else{
		F32 tx = min(t1,t2);
		return tx;			// 返回 小 时间
	}
//	if(acc > 0.0) { // 加速， 取小值
//		if(t1 < 0.0) {ESTOP0; t1 = 0.01;}
//		return t1;
//	}else{   // 减速， 取大值
//		if(t2 < 0.0) {ESTOP0; t2 = 0.01;}
//		return t2;
//	}
}

//a=(s-v0*t)*2/t/t
F32 GetAcc_Tacc_byS(F32 s,F32 v0,F32 t) // laser
{
	F32 acc,t2t;
	F32 sx = s - v0*t;
	sx *= 2.0; // (s-v0*t)*2
	t2t = t*t;	// t*t
	acc = sx/t2t;
	acc *= 0.1;	// 1/10
	return acc;
}
// vx = v0 + a*t
F32 GetVx_Tacc_byT(F32 v0,F32 acc,F32 tx) // laser
{
	F32 vx,tmp;
	tmp = acc*tx*10.0; // 10倍
	vx = v0+tmp;
	return vx;
}

F32 GetAcc_Tacc(F32 v0,F32 vt,F32 tall) // laser
{ // acc = (vt-v0)/tall
	F32 tmp;
	F32 tacc;
	tmp = fabs(vt - v0);
	tacc = tmp/tall/10.0;	// 1/1
	return tacc;

}
//acc,dt,v0>0
F32 GetVx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec)  // laser
{ // vt = v0 + a*t
	F32 vt;
	if(bDec) vt = v0 - 10*acc*dt; //10倍关系
	else	 vt = v0 + 10*acc*dt;
	if(vt < 0.0) vt = 0.0;
	return vt;
}
//acc,dt,v0>0
F32 GetSx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec)  // laser
{
	// s= v0t+1/2*a*t*t
	F32 S;
	F32 temp1,temp2;

	temp1 = v0*dt;
	temp2 = 10.0*acc*dt*dt/2;  //10 acc
	if(bDec) S = temp1 - temp2;
	else	 S = temp1 + temp2;
	if(S < 0.0) S = 0.0;
	return S;
}

//acc,v0,s>0
F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec)  // laser
{
	//vt*vt = v0*v0 +2as
	F32 vt,temp,temp1;
	v0 *= v0;
	temp = fabs(2*acc*s*10); //10倍关系
	if(bDec) temp1 = v0 - temp;
	else	 temp1 = v0 + temp;
	vt = sqrt(temp1);
	if(vt < 20.0) vt = 20.0;
	return vt;
}


F32 GetSacc_t_MutibyV(Saccprofile *pSacc,f32 Vx) //laser  Used:v0,vt,Sacc_T,acc,w. 返回 Sacc 过程中的 S 点 时刻
{			
	f32 vx,dvel;
	F32 tt,dtall,t0;
	bool bDec;
	int cnt = 18;

	//-----------超 出 时 的 时间 --------------
	if(pSacc->v0 > pSacc->vt) 	{ // 减速
		bDec = DECVELOCITY;
		if(Vx <= pSacc->vt)	return pSacc->Sacc_T;// 到尾速度 时间点  // vt 为最低速度, 已小于 开始速度 则 无减速度距离
		if(Vx >= pSacc->v0)	return 0.0;	// 到起点速度 时间点
	}else{							// 加速
		bDec = INCVELOCITY;
		if(Vx >= pSacc->vt)	return pSacc->Sacc_T;// 到尾速度 时间点// vt 为最 高 速度,
		if(Vx <= pSacc->v0)	return 0.0; // 到起点速度 时间点
	}
	//-----------------------
	tt = pSacc->Sacc_T;
	t0 = 0.0;
	if(t0 > tt)	ESTOP0;	// 出错
	//-------- 算 --------------
	do{
		dtall = (t0+tt)/2.0;
		vx = GetVelocity_Sacc(pSacc,dtall,bDec);	//laser  Used:v0,acc,w, 求0-t时刻的速度(0<t<SACC_T)
		dvel = vx - Vx;
		if(fabs(dvel) < 0.1) break;
		else
		{
			if(cnt == 0) 	break;	//return dtall;  //递归次数
			else			cnt--;
			if(bDec) 	//减速
			{
				if(dvel < 0.0)	tt = dtall; // 太小, 减速太多, 时间过头 , 以 此为 终止时间点
				else			t0 = dtall;	// 太大, 减速不够, 时间太少 , 以 此为 起始时间点
			}else{		//加速
				if(dvel < 0.0)	t0 = dtall; // 太小, 加速太少, 时间不够 , 以 此为 起始时间点
				else			tt = dtall;	// 太大, 加速超过, 时间过头 , 以 此为 终止时间点
			}
		}
	}while(1);
	return dtall; // 返回 Sacc 过程 未 完成
}

//F32 GetSacc_t_MutibyV_Mix(Saccprofile *pSacc,f32 Vx) //Used:v0,vt,Sacc_T,acc,w. 返回 Sacc 过程中的 S 点 时刻
//{
//
//	if(pSacc->vt > pSacc->v0)  		bDec = INCVELOCITY;
//	else if(pSacc->vt < pSacc->v0 ) bDec = DECVELOCITY;
//	else		{ ESTOP0;	return 0.0;	} // 匀速 ，出错
//
//	//----------- 在 首段 --------------
//	return GetSacc_t_MutibyV(pSacc,Vx);	//laser  在 首段
//}

int GetSacc_t_MutibyS(const Saccprofile *pSacc,F64 t0,f32 sx,F64 *p_tx) //laser  Sacc: star_T,Sacc_T,v0,acc,w,n
{			
	f32 dels,ds;
	F32 tt,dtall;
	int cnt = 18;
	//int bDec;
	
	//----------------------------------------------
	if(sx >= pSacc->S_arcs || t0 >= pSacc->Sacc_T || (sx + 2.0)>=pSacc->S_arcs )  	// 超全长
	{
		*p_tx = pSacc->Sacc_T;	//取最大
		return 1;	// 已结 束
	}
	if(sx < 1.0) { *p_tx = 0.0;	return 0;	}//t0 = pSacc->start_T;
	tt = pSacc->Sacc_T;
	if(t0 > tt)	ESTOP0;	// 出错
	//-------- 算 --------------
	do{
		dtall = (t0+tt)/2.0;
		dels = GetDistance_Sacc(pSacc,dtall);//laser  use(v0,w,acc), 0-t 的距离 (t<SACC_T 全  fs
		ds = dels - sx;
		if(fabs(ds) < 0.5) { if(dtall >pSacc->Sacc_T) ESTOP0; break; }	//return dtall;  //精度够了  则返回
		else
		{
			if(cnt == 0) { if(dtall >pSacc->Sacc_T) ESTOP0;	break;	}//return dtall;  //递归次数
			else			cnt--;

			if(ds < 0.0)  		t0 = dtall;	// dtall 不够, 以 dtall 为起点 再计算
			else				tt = dtall; // dtall 超过, 以 dtall 为 终点 再计算
		}
	}while(1);
	if(dtall > pSacc->Sacc_T ) { ESTOP0; dtall = pSacc->Sacc_T; }
	*p_tx = dtall;	// 返回值
	//if( dtall - pSacc->Sacc_T > 0.0001) return 1; // 返回 Sacc 过程 结束
	return 0; // 返回 Sacc 过程 未 完成
}

int GetSacc_t_MutibyS_Mix(const Saccprofile *pSacc,f32 sx,F64 *p_tx) //laser  Sacc: star_T,Sacc_T,v0,acc,w,n
{
	//------------------------------------
	return GetSacc_t_MutibyS(pSacc,0.0,sx,p_tx); //laser
}

F32 GetSacc_t_MutibyS_Mix_rem(const Saccprofile *pSacc,f32 sx) //laser  取 剩余时间  Sacc: star_T,Sacc_T,v0,acc,w,n
{
	F64 tx;
	F32 Trem,Ttacc;
	GetSacc_t_MutibyS_Mix(pSacc,sx,&tx); if(pSacc->Sacc_T < 0.0001)  ESTOP0;  // laser  计算 到 i 点 时间  Tlast;
	//if(pSacc->bSaccTacc ) 	Ttacc = CalCulateDt_Tacc(pSacc->acc,pSacc->Vmid1,pSacc->Vmid2);	//laser Tacc 全程时间
	//else
		Ttacc = 0.0;
	Trem = pSacc->Sacc_T + Ttacc - tx;	// i 点 Sacc 时间
	return Trem;
}


F32 GetMixSacc_Vt(const Saccprofile *pSacc) //laser 取 剩余时间  Sacc: star_T,Sacc_T,v0,acc,w,n
{
	F32 mix_vt,dv;

	//if(pSacc->bSaccTacc)	{ dv = pSacc->Vmid2 - pSacc->Vmid1; }
	//else
		dv = 0.0;
	mix_vt = pSacc->vt + dv;
	return mix_vt;
}



extern F32 Get_SACC_T2SACC_Fa(F32 acc,F32 nSACC_T);
extern F64 ConvertAcctoPara(F64 Ax); //真实加速度  到加速度参数值的转换
extern F64 ConvertVeltoPara(F64 Vx); //真实速度  到速度参数值的转换
//---------------------------------------
void SetSaccProfile_A(struct SaccProfile *pSacc,int Middle)
{
	volatile F64 Sacc_T;			//加减速时间 秒
	F32 v0;
	F32 vt;
	//U32 x0;
	F64 sacc_f;
	//--------------- 异常检测 ------------
	ESTOP0;
	v0 = pSacc->v0;
	vt = pSacc->vt;
	if(fabs(vt-v0) < MINGRADESPEED/2.0 || pSacc->acc < 5.0)	// 异常
	{
		ESTOP0;
		ssprintf("Err:vt%-3.0f,v0%-3.0f,acc%-3.0f",vt,v0,pSacc->acc);
	}
	//-------------------
	Sacc_T = GetSACC_T(pSacc->acc,v0,vt);  //只需要输入 实际速度的1/2 即可，FPGA内部提升 2倍速度。  SACC全程时间
	sacc_f = Get_SACC_T2SACC_Fa(ConvertAcctoPara(pSacc->acc),Sacc_T); //时间转换为积分频率, 需先将 acc 转换 为 加速度参数
	//sacc_f *= 0.98;	// 频率慢点, 让过程时间长点, 保证加速度过程 . 2% 误差
	//if( sacc_f > SACC_F )	sacc_f = SACC_F;
	Sacc_F = sacc_f;  // 未用
	if(pSacc->acc < 50.0)  //16M 加速度太小 或 时间太短, 加速度频率 达不到
	{
		SetLinearAcc(ConvertAcctoPara(pSacc->acc/1.2));
		SetSacc(0);		//选T加速
	}else{ // s 加速度
		if(Middle){ //从中间开始, 只后 半段 S
			Saccx0 = pSacc->acc ;	//pSacc->acc;           //设圆弧加速度起点
			Saccy0 = 0L;			//-pSacc->acc;
		}else{		// 从最前端开始 , 前 半段 S 或 全 S
			Saccx0 = 0L;           	//设圆弧加速度起点
			Saccy0 = -pSacc->acc;
		}
		if(Middle) 	//减 加 速
			SetSacc_Aadd_Dadd(ConvertAcctoPara(pSacc->acc),sacc_f,0); // 减 加 速 , 设置 S 加速度, acc及sacc_f(w)写入FPGA	// sacc_f,及最大加速度
		else		// 加 加 速
			SetSacc_Aadd_Dadd(ConvertAcctoPara(pSacc->acc),sacc_f,1); // 设置 S 加速度, acc及sacc_f(w)写入FPGA	// sacc_f,及最大加速度
		SetSacc(1);				//选S加速
	}

	pSacc->w 		= PI/Sacc_T;
	//if(Middle){	// 从中间开始. 只后段 S
	//	pSacc->start_T 	= Sacc_T/2.0;  	// 起点为 0 s
	//	pSacc->start_v0 = (v0 + vt)/2.0;	// 起点速度
	//}else{  // 从 0 点开始
	//	pSacc->start_T 	= 0.0;  	// 起点为 0 s
	//	pSacc->start_v0 = v0;	// 起点速度
	//}
}


	#define SACCSTART 0
	#define SACCMIDDLE 1


F32 lastLineAcc = 0.0;

void SetTaccProfile(struct SaccProfile *pSacc)  //
{
	if(lastLineAcc != pSacc->acc){
		SetLinearAcc(ConvertAcctoPara(pSacc->acc));
		lastLineAcc = pSacc->acc;
	}
	SetSacc(0);		//选T加速
//	pSacc->Sacc_T = CalCulateDt_Tacc(pSacc->acc,v0,vt);
	pSacc->start_T 	= 0.0;  	// 起点为 0 s
	pSacc->start_v0 = pSacc->v0;	// 起点速度
//	pSacc->vt		= vt;
//	pSacc->v0		= v0;
}



// v0 是p->sacc->start_v0,  速度从 v0-->Vt
bool Darc_sr_path_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,int bSacc,int bMuti,int bLine) // 需定 arc, sacc  可以不定
{
	I16 nRet = SUCCEED;
	F32	Smax;	//end_S,end_T,S_end;
	I32 tagx,tagy,tagz;
	I32 dx,dy;
	I32 remx,remy,rem_S_bak,Smax1,rem_S;

	//------ 验证用 ---------
	if(bLine){
		dx = p->arc.xe ;
		dy = p->arc.ye ;
	}else{
		dx = p->arc.xe - p->arc.x0;
		dy = p->arc.ye - p->arc.y0;
	}
	tagx = Absx_val+ (I32)dx;
	tagy = Absy+ (I32)dy;
	tagz = Absz+ (I32)Dz;
	//-------------------------------------------
	if(p->arc.Expand < 1.0)  p->arc.Expand = 1.0;
	p->zt = 0;		//已走过的z
	p->remx = dx;
	p->remy = dy;
	p->remz = Dz;
	p->remu = Du;
	p->remv = Dv;
	p->remw = Dw;
	rem_S_bak = p->Sacc->rem_S;  // 测试用
	//---------计算 Smax--------------
	if(bLine)
		Smax = Get6AxisLineSmax(dx,dy,Dz,Du,Dv,Dw,p->arc.Expand) ; // Ignor_Z 求 总? Smax 为 总长
	else
		Smax = Get6AxisArcSmax(&p->arc,Dz,Du,Dv,Dw,bMuti) ; // Ignor_Z 求 总长. Smax 为 总长
	if(Smax < 1.0)	return SUCCEED;
	if(p->Sacc->start_v0 != v0)	ESTOP0;	// v0 == p->Sacc->start_v0

	//----------暂停跳转------------------------
	if(MPause && bEnPause)  goto NextMotionLoop;	// 鲈 则转下一步 Mvt
	//ESTOP0;
	//-------- 运动 arc or line ----------------
	nRet = Darc_sr_path_B_Muti(p,Dz,Du,Dv,Dw,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine ); // 设 v0, 若 暂停 v0-->startvel
	if(nRet == QUEUEOVER)	MachineRdy = 0;		//机器未准备好

	//---- SUCCEED 确定剩余 量, 暂停用 -------
NextMotionLoop:
	//------------返回判断 -----------
	if(nRet != SUCCEED)		return nRet;   // 报警返回
	//----- SUCCEED 座标 判断 ------
	if(bLine){
		remx = (I32)tagx - Absx_val;
		remy = (I32)tagy - Absy;
	}else{
		remx = p->arc.xe - p->arc.x0;
		remy = p->arc.ye - p->arc.y0;
	}
	if(!MPause){
		if(remx || remy	|| p->remz || p->remu || p->remv || p->remw)	ESTOP0;
		if(Absx_val != tagx || Absy != tagy || Absz != tagz)  ESTOP0;
	}
	//--- 测试 rem_S -------

		if(bLine)
			Smax1 = Get6AxisLineSmax(remx,remy,p->remz,p->remu,p->remv,p->remw,p->arc.Expand) ; // Ignor_Z 求 总长. Smax 为 总长
		else
			Smax1 = Get6AxisArcSmax(&p->arc,p->remz,p->remu,p->remv,p->remw,bMuti) ; // Ignor_Z 求 总长. Smax 为 总长
		rem_S = rem_S_bak - Smax + Smax1;
		if( fabs(rem_S - p->Sacc->rem_S) > 50.0) ESTOP0;	// 测试 .剩余值 有错误

//	//--------------------------------
//	if(!MPause)   	return nRet;	// SUCCEED 无暂停标志 直接返回
//	if(!bEnPause)	return nRet;	// 不许暂停, 直接返回
//
//	//----- 萃６ -----直线 设为 相对量-----------------
//	if(bLine)	{ //初始变量 , arc 不需初始
//		p->arc.xe = remx;
//		p->arc.ye = remy;
//	}
//	//---只有 PauseMove_Muti 才能返回 pause. 该函数 无距离时 会自动 返回 SUCCEED ----------
//	nRet = PauseMove_Muti(p,p->remz,p->remu,p->remv,p->remw,bFiledu,bSacc,bMuti,bLine);	// Darc_sr_path_arc6 只定 p 中的 v0, arc
//
//	//----------- 验证用 -----------
//	if(nRet == SUCCEED)
//	{
//		if(Absx_val != tagx || Absy != tagy || Absz != tagz)  ESTOP0;
//	}

	//----------------
	return nRet;
}

//------------双圆弧路径运动函数 ,中间过程------------------------------------
//1. 调用前,必须先初始化pa中所有的数据
//2. 调用前：需设定MachinePauseAcc,Mminv至?否则暂停减速有问题
//3. v0--vt有最小跳跃值MINGRADESPEED
//4. ?1.0,否则出错
//需保证angle0,anglet正确性,否出? v0,Vt 为樗俣?
//extern F32 CheckVtV0(F32 *pv0,F32 *pvt);  // 会按比例薷?v0,vt,并返回 bi

bool Darc_sr_path_line6(const ArcPos* pa,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 v0,F32 Vt,bool bEnPause,int bFiledu,F32 Lacc,int bSacc) //laser  带 暂停 运? struct arcsaccp *pPausePosition
{
	struct arcsacc ps;
	struct SaccProfile Saccx;
	F32 Smax;
	I32 Dx,Dy;

	ps.arc 	= *pa;
	ps.Sacc = &Saccx;
	Dx = pa->xe;	// - pa->x0;
	Dy = pa->ye;	// - pa->y0;

	if(fabs(Vt - v0) < MINGRADESPEED) v0 = Vt;	//限速茸钚”浠?
	// sacc 之 v0,start_v0,bNoSetAcc,molen=0,dt_t 必须正确 , 含 匀速
	Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,pa->Expand);


	//------ 定 SaccProfile, 不设 FPGA  ---------
	if(bSacc)	GetSaccProfile(&Saccx,v0,Vt,Lacc);			//laser  设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t
	else		GetSaccProfile_A(&Saccx,v0,Vt,Smax,Lacc,bSacc);	// laser 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t
	Saccx.bNoSetAcc  = SETACC;
	Saccx.bUsed = 1;
	Saccx.end_T = Saccx.Sacc_T; // 检测 时 需使用
	Saccx.rem_S = Smax;	// 设 剩余长度, 防止报警

	return Darc_sr_path_Muti(&ps,Dz,Du,Dv,Dw,v0,Vt,bEnPause,bFiledu,bSacc,COMPATIBLE,LINEMOVE); // line

}

//--Tacc 直线路径运动-----------------------------------------------------
//v > MMINVEL   v0 运动到 Vt
I16  Darc_tr_path_line3(bool bUVW,I32 DistX, I32 DistY, F32 DistZ,F32 v0, F32 Vt,F32 Expand,bool bEnPause,int bFiledu,F32 Lacc)
{
	int nRet;
	F32 dx,dy,dz,du,dv,dw;
	ArcPos arc;
	F32 Smax,acc;
	//------- 加速度 校正, 防报错 -------
	if(v0 < MINVEL) v0 = MINVEL;
	if(Vt < MINVEL) Vt = MINVEL;
	if(Vt > MAbsMaxvel+1)	{ ESTOP0; Vt = MAbsMaxvel; }
	if(fabs(Vt - v0) < MINGRADESPEED)  { v0 = Vt;  Lacc = MachineMaxAcc; }	// 匀速 , 加速度设置 , 防警报
	if(Expand < 1.0) Expand = 1.0;
	Smax = GetDistanceXYZ(DistX,DistY,DistZ)*Expand;
	if(Smax < 1.0)	return SUCCEED;	// 蘧嗬 则返回
	if(Vt != v0)
		acc = CalCulateAcc_Tacc(Smax,Vt,v0); // 计算 Tacc
	else
		acc = Lacc;
	//if(acc < Lacc) acc = Lacc;
	if(bUVW)
	{ 
		dx = 0.0; 
		dy = 0.0;
		dz = 0.0; 
		du = DistX; 
		dv = DistY; 
		dw = DistZ;
	}
	else 
	{	
		dx = DistX; 
		dy = DistY; 
		dz = DistZ; 
		du = 0.0; 
		dv = 0.0; 
		dw = 0.0; 
	}
	arc.xe = dx;	
	arc.ye = dy;
	arc.Expand = Expand;
	nRet = Darc_sr_path_line6(&arc,dz,du,dv,dw,v0,Vt,bEnPause,bFiledu,acc,TACC); //Darc_tr_path_line3
	return nRet;

}

//--------- 校正 v0,vt,vend 的值 -------
int CorrectVoVtVend_comp(F32 *pv0,F32 *pVt,F32 *pVend) // 保证 vt >v0, vt>vend.
{
	int bYun = 0;
	F32 v0 = *pv0,Vt = *pVt,Vend = *pVend;
	F32 maxv0vend;

	if(Vt 	> MAbsMaxvel) 	{ ESTOP0; Vt = MAbsMaxvel; }	// 限最大值
	if(Vend < MINVEL) 		{ ESTOP0; Vend = MINVEL;	printf(" V<MinV ");}
	if(v0 	< MINVEL) 		{ ESTOP0; v0 = MINVEL;	printf(" V<MinV ");}
	maxv0vend = max(v0,Vend);
	Vt = max(Vt,maxv0vend);
	//------- 尾 速  不 变 -------
	if(Vt-maxv0vend < MINGRADESPEED)	// 非 山形
	{
		Vt = maxv0vend;  // 可能 单 加减
		if(fabs(v0 - Vend) 	< MINGRADESPEED) {	v0 = Vt = Vend ;  bYun = 1;} // 以  vend 匀速
	}
	//---- 山形 不需 修改 v0,vend -----------
	*pv0 = v0;
	*pVt = Vt;
	*pVend = Vend;
	return bYun;
}

//----------------------------------------------
extern int  CalVmax_bySmax_Mix(F32 v0,F32 Vmax,F32 vend,F32 workacc,F32 Smax,F32 *oacc1,F32 *oacc2,F32 *ovmax,F32 *ovend); // laser 非 0 起速 计算 vmax. v0,vend 不变。 0--INC，1--DEC,2--YUN,3--INC_DEC  速度 ，v0,vend 相差  > 200 则出错
extern int V0VmaxVendChk(F32 Smax,F32 v0,F32 Vt,F32 vend,F32 *oMaxvel ); // 1-- 单加 减, 2--双 加减

void GetLineVelocityProfile_byTiDu(Saccprofile *pSacc1,Saccprofile *pSacc2,TiDuVar_vel *pTiDu,F32 Smax,F32 rem_S,int bSacc,F32 pauseacc ) // laser
{
	int bYun = 0;
	F32 s1,s2,dts;
	F32 maxvel;
	//F32 kx;
	F32 Syun;
	//F32 yundtx;
	F32 v0,Vend;
	F32 Sxy;

	//ESTOP0;
	//------------计算  *pVt--------------------------------
	bYun = pTiDu->bYun; // CorrectVoVtVend_comp(&v0,pVt,&Vend); // 校正 v0,Vt,Vend 的值
	maxvel = pTiDu->maxVel;
	v0 = pTiDu->StartVel;
	Vend = pTiDu->EndVel;

	//---------------------------------------
	// 若 pTiDu->bYun == 1;则 StartDistance=EndDistance=0; T1=T2=0; StartVel=EndVel=maxVel;
	// bYun == 0; 若 StartDistance=0,T1也一定为0，且 StartVel == maxVel 匀速， 同理，EndDistance=0,T2也一定为0，且EndVel==maxVel

	//-----------初始 pSacc1, pSacc2 -----------------------
	if(rem_S < 0.0)	ESTOP0;

	//---------- 写 Sacc ----------------------
	//pSacc1->bSaccTacc 	= 0;
	pSacc1->bUsed = pSacc2->bUsed = 0;
	pSacc1->v0 			= pTiDu->StartVel;
	pSacc1->start_v0 	= pTiDu->StartVel ;
	pSacc1->vt 			= pTiDu->maxVel;
	pSacc1->vend		= pTiDu->maxVel; // 保存本段的最终速度，path3 used
	pSacc1->acc 		= pTiDu->acc1;
	pSacc1->pauseacc 	= pauseacc;
	pSacc1->rem_S 		= rem_S;   	// 剩余长度
	pSacc1->bNoSetAcc 	= SETACC;	//
	pSacc1->start_T 	= 0.0;
	pSacc1->start_S 	= 0.0;

	// *pSacc2 			= *pSacc1;	// 第 2 Sacc 相同
	pSacc2->v0 			= pTiDu->maxVel;
	pSacc2->start_v0 	= pTiDu->maxVel ;
	pSacc2->vt 			= pTiDu->EndVel;
	pSacc2->vend		= pTiDu->EndVel; // 保存本段的最终速度，path3 used
	pSacc2->acc 		= pTiDu->acc2;
	pSacc2->pauseacc 	= pauseacc;
	pSacc2->rem_S 		= rem_S;   	// 剩余长度
	pSacc2->bNoSetAcc 	= SETACC;	//
	pSacc2->start_T 	= 0.0;
	pSacc2->start_S 	= 0.0;


	//----- 两 端 速 度 相 等  -----匀速处理------------------------
	if(bYun)	 // 只需 保证 p->Sacc->start_v0 == v0, acc,pauseacc 正确. Vt 为最高速度
	{
		GetYunProfile(pSacc1,maxvel,Smax,pauseacc,0); // laser  Sacc 到尾 , 需按 匀速运动 , 由匀速 Vt 初始 Sacc
		return;
	}
	//------ 计算  S1,S2 ------------

	s1 		= FtoINT(pTiDu->StartDistance);
	s2 		= FtoINT(pTiDu->EndDistance);
	dts 	= (long)s1+(long)s2;
	Syun 	= Smax - dts;
	if(Smax < dts)  { ESTOP0; }

	//--------- 计算  Sacc1,Sacc2 -设 Sacc 之 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0--------
	if(s1 >= 1.0){
		if(bSacc) 	Sxy = GetSaccProfile(pSacc1,pTiDu->StartVel,pTiDu->maxVel,pTiDu->acc1);
		else		Sxy = GetTaccProfile(pSacc1,pTiDu->StartVel,pTiDu->maxVel,pTiDu->acc1);
		if(fabs(Sxy-s1) > 10.0) ESTOP0;
		pSacc1->end_T = pSacc1->dt_t; //检测 时使用
	}
	// 设 Sacc 之 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0
	if(s2 >= 1.0){
		if(bSacc) 	Sxy = GetSaccProfile(pSacc2,pTiDu->maxVel,pTiDu->EndVel,pTiDu->acc1);
		else		Sxy = GetTaccProfile(pSacc2,pTiDu->maxVel,pTiDu->EndVel,pTiDu->acc1);
		if(fabs(Sxy-s1) > 10.0) ESTOP0;
		pSacc2->end_T = pSacc2->dt_t; //检测 时使用
	}
}


//--- 调用   前 若 不限 Vt, Lacc 则出错 , 导致 运动 速度 失常 ----------
//#define MAXABSVEL 950000.0F


//F32 GetVelCulateSmax(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 Expand) // 提速 Z,U 两轴速度
//{
//	F32 Smax;
	//F32 nv,nu,Sxy;

	//Sxy = GetDistanceXY(Dx,Dy);
	//nv = nu = 1.0;
	//if(Sxy != 0.0)
	//{
	//	nv = fabs(Dz)/Sxy ;
	//	if(nv < 1.0) 		nv = 1.0;
	//	else if(nv > 10.0)  nv = 5.0;
	//	nu = fabs(Du)/Sxy ;
	//	if(nu < 1.0) 		nu = 1.0;
	//	else if(nu > 2.0)  	nu = 2.0;
	//}
	

//	if(fabs(Dz - Smax) < 1.0)	Smax *= 2.0;	// Z 主, 不能降速 需 *2
//	return Smax;
//}

//bSacc加速方式,0----Tacc, 1------Sacc
//acc通过限速起作用
//若进入最小限速(小于起跳速度),其运动必定为匀速
//GlobalAllCoor  LineMove_Line6_v0vt 暂停合  注: 可 以 使 用 S 加 速
// 必须是 加速 匀速 减速 形状,  否则 出错
//BOOL LineMove_Line6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0x,F32 Vt,F32 Vend,bool bSacc,bool bEnPause,float Lacc,F32 Expand,int bFiledu)
//{
//	//F32 t1,t2,t3,tall;
//	Arcsacc ArcSaccx;  //  pauseacc, acc, start_v0
//	Saccprofile Line6Sacc1;
//	static Saccprofile Line6Sacc2;
//	Saccprofile	Sacc2;
//	int  bThereYun;	// 有匀 速
//	F32 acc;
//	F32 v0 = v0x;
//	F32 Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,Expand); // 计算最大距离
//	if(Smax < 1.0) { return SUCCEED; }	//无距离
//	ArcSaccx.Sacc = &Line6Sacc1;
//	ArcSaccx.Sacc2 = &Line6Sacc2;
//	ArcSaccx.arc.Expand = Expand;
//	ArcSaccx.arc.xe = Dx;
//	ArcSaccx.arc.ye = Dy;
//	acc = Lacc;
//	Line6Sacc1.bUsed = 0; Sacc2.bUsed = 0;
//	//---- 定最大速度 ------------
//
//	//ESTOP0;
//	if(Vt < v0) Vt = v0;
//	if(Vt < Vend) Vt = Vend;
//	//  会根据 v0,Vt,Vend 重新计 是否分段 Line6Sacc
//	GetLineVelocityProfile_bySmax(&bThereYun,&Line6Sacc1,&Sacc2,v0,&Vt,Vend,acc,Smax,Smax,bSacc,Lacc); // 会 限速。 计算 sacc1,sacc2
//	return	Move_Axis6_Muti(&ArcSaccx,&Sacc2,Dz,Du,Dv,Dw,v0,Vt,Vend,bEnPause,bFiledu,bSacc,COMPATIBLE,LINEMOVE,bThereYun);// 速度 分段
//	//return	LineMove_Line6_Muti(&ArcSaccx,&Sacc2,Dz,Du,Dv,Dw,v0,Vt,Vend,bEnPause,bFiledu,bSacc,COMPATIBLE,bThereYun);
//
//}

BOOL LineMove_Line6_Tidu(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,TiDuVar_vel *pTiDu ,bool bSacc,bool bEnPause,float Lacc,F32 Expand,int bFiledu)
{
	//F32 t1,t2,t3,tall;
	Arcsacc ArcSaccx;  //  pauseacc, acc, start_v0
	Saccprofile Line6Sacc1;
	static Saccprofile Line6Sacc2;
	Saccprofile	Sacc2;
	//int  bThereYun;	// 有匀 速
	F32 Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,Expand); // 计算最大距离
	if(Smax < 1.0) { return SUCCEED; }	//无距离
	ArcSaccx.Sacc = &Line6Sacc1;
	ArcSaccx.Sacc2 = &Line6Sacc2;
	ArcSaccx.arc.Expand = Expand;
	ArcSaccx.arc.xe = Dx;
	ArcSaccx.arc.ye = Dy;
	Line6Sacc1.bUsed = 0; Sacc2.bUsed = 0;
	//---- 定最大速度 ------------

	//  会根据 TiDu 重新计 Line6Sacc1,Sacc2
	//GetLineVelocityProfile_bySmax(&bThereYun,&Line6Sacc1,&Sacc2,v0,&Vt,Vend,acc,Smax,Smax,bSacc,Lacc); // 会 限速。 计算 sacc1,sacc2
	GetLineVelocityProfile_byTiDu(&Line6Sacc1,&Sacc2, pTiDu ,Smax,Smax,bSacc,Lacc); // TiDu 转换为  sacc1,sacc2
	return	Move_Axis6_Muti(&ArcSaccx,&Sacc2,Dz,Du,Dv,Dw,pTiDu->StartVel,pTiDu->maxVel,pTiDu->EndVel,bEnPause,bFiledu,bSacc,COMPATIBLE,LINEMOVE);// 速度 分段
	//return	LineMove_Line6_Muti(&ArcSaccx,&Sacc2,Dz,Du,Dv,Dw,v0,Vt,Vend,bEnPause,bFiledu,bSacc,COMPATIBLE,bThereYun);

}


extern int CalculateAccandVmax_sigle_Mix(F32 Smax,F32 Maxvel,F32 workacc,F32 *oacc,F32 *ovel); // 计算 由 0 加到 高 Vmax ， 由 Mint 限速
//extern void IniT123max_A();//
// ------含 速度 Vt, acc 检测 与限止 -----------

BOOL LineMoveTo6_TiDu(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,const TiDuVar_vel *pTiDu ,bool bSacc,bool bEnPause) //NOMUTI,bFiledu
{
	int nRet = SUCCEED;
	F32 Smaxx;
	TiDuVar_vel UsedTiDu;

	//---------- 限止 ------------
	//if(Lacc <= 100.0)	{ ESTOP0; Lacc = MachineEmpty_acc; } // 可能出错
	Smaxx = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,1.0);
	if(Smaxx < 1.0)	return SUCCEED;

	//--------- 从 0 速 计算 能到 的最大速度 ---------------
	UsedTiDu = *pTiDu;
	GetAccMaxvByMint_limit_TiDu(Smaxx,pTiDu,&UsedTiDu); // 计算首尾加减速 及 最大速度
//------------运动  -----------------
	nRet = LineMove_Line6_Tidu(Dx,Dy,Dz,Du,Dv,Dw,&UsedTiDu,bSacc,bEnPause,1000000.0,1.0,0); //一定为 NOMUTI Path Rotate

	return nRet;

}


//-------含 速度 Vt, acc 检测 与限止 -------------
BOOL LineMoveTo3(BOOL bUVW,F32 Dx,F32 Dy,F32 Dz,bool bSacc,bool bEnPause,TiDuVar_vel *pTiDu) //NOMUTI,NOFILEUZ
{

	int nRet = SUCCEED;
	F32 dx,dy,dz,du,dv,dw;
	F32 vhe,vx,vy;

	//----------------------
	if(bUVW)	
	{
		dx = 0.0;
		dy = 0.0;
		dz = 0.0; 
		du = Dx; 
		dv = Dy; 
		dw = Dz;
	}else		
	{
		dx = Dx; 
		dy = Dy;
		dz = Dz; 
		du = 0.0; 
		dv = 0.0; 
		dw = 0.0;
	}
	//------- LineMoveTo6 含 速度 Vt, acc 检测 与限止 -----------
	nRet = LineMoveTo6_TiDu(dx,dy,dz,du,dv,dw,pTiDu ,bSacc,bEnPause); //含 速度 Vt, acc 检测 与限止
	return nRet;
}


//需处理弧长<10,Dz较大的情况,转为line运动(已加入)
//需r>1.0,否则出错
//  pa->angle0,anglet的正确性
//调用前,需对正方向
//若进入最小限速(小于起跳速度),湓硕鬲匀速, Vt > 50,当Vt<50, vx = 50
//Vt 可为任意值,不会出
//bool ArcMove_arc6(ArcPos* pa,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bSacc,bool bEnPause,float acc,int bFiledu)
// 保证 p->Sacc->start_v0 == v0, acc,pauseacc,rem_S 正确. Vt 为最高速度 ,pSacc2 第二段的 加速度形状
F32 GetSaccSxbyVx(Saccprofile *pSacc,F32 Vx) //laser local. Used:v0,acc,w,vt,Sacc_T.
{
	//int bDec;
	F32 start_S,end_S;
	F32 tx,sx;
	//F32 v0 = pSacc->start_v0;

	//-------- 首段 --------
	if(pSacc->start_v0 == Vx) { return 0.0; } 	// 是匀速时 返回 加速度距离为 0.0
	//if(v0 > Vx ){ bDec = DECVELOCITY; if( pSacc->vt > pSacc->v0) ESTOP0;  }	// 有冲突 . 1 减速
	//else		{ bDec = INCVELOCITY; if( pSacc->v0 > pSacc->vt) ESTOP0;  } // 有冲突 . 0 加速
	start_S =	GetDistance_Sacc(pSacc,pSacc->start_T); 	// laser  Used:v0,acc,w 量  S 加速度   已走 的 虚 轴 长 度
	//------ Vx 对 应 的 路 程 点 -------
	tx = GetSacc_t_MutibyV( pSacc, Vx);		// laser  Used:v0,acc,w,vt,Sacc_T. 返回 Sacc 过程中的 S 点 时刻
	end_S =	GetDistance_Sacc(pSacc,tx); 	//lasr  Used:v0,acc,w.  S 加速度   已走 的 虚 轴 长 度
	//----- 距离 ----------
	sx = end_S - start_S;	// 需走 距离
	if(sx < 0.0)	{ESTOP0; sx = 0.0; }
	return sx;
}

F32 GetSaccVxbySx(Saccprofile *pSacc,F32 Sx) //laser  限 最终 速度 vt.  local. Used:v0,acc,w,vt,Sacc_T.
{
	int bDec;
	F64 tx;
	F32 v0 = pSacc->start_v0;
	F32 Vx = pSacc->vt;
	F32 vel;

	//-------- 首段 --------
	if(v0 == Vx) { return Vx; } 	// 是匀速时 返回 加速度距离为 0.0
	if(v0 > Vx ){ bDec = DECVELOCITY; }	// 有冲突 . 1 减速
	else		{ bDec = INCVELOCITY; } // 有冲突 . 0 加速
	if(Sx <= 0.0) 	return pSacc->v0;
	//--------- Tacc 的 加速 ---------
	if(pSacc->n == 1){   // Sacc 装 的是 Tacc
		//ESTOP0;	// debug 
		vel = GetTaccVt(pSacc->acc,Sx,pSacc->v0,bDec); // laser
		if(bDec == INCVELOCITY) { if(vel > pSacc->vt) vel = pSacc->vt;}// 加速
		else  { if(vel < pSacc->vt) vel = pSacc->vt;}//  减 速
	}else{
		//------ Sacc Vx 对 应 的 路 程 点 -------
		GetSacc_t_MutibyS( pSacc,pSacc->start_T, Sx,&tx);			//laser  local. Used:v0,acc,w,vt,Sacc_T. 返回 Sacc 过程中的 S 点 时刻
		vel = GetVelocity_Sacc(pSacc,tx,bDec);	//laser 求0-t时刻的速度(0<t<SACC_T)
	}
	if(vel < STARTVEL) vel = STARTVEL;

	return FtoINT(vel);
}

F32 GetSaccVxbySx_Mix(Saccprofile *pSacc,F32 sx) //laser  限 最终 速度 vt.  local. Used:v0,acc,w,vt,Sacc_T.
{
	F32 Vt;
		Vt = GetSaccVxbySx(pSacc,sx);	//laser  返回 速度
		return (Vt);
}

F32 GetSaccSxbyVx_Mix(Saccprofile *pSacc,F32 Vx) //laser local. Used:v0,acc,w,vt,Sacc_T.
{
	F32 S1;
	//int bDec;

	//----------------------------------
	//if(pSacc->vt > pSacc->v0)	bDec = INCVELOCITY;
	//else						bDec = DECVELOCITY;
	//ESTOP0;
	//------------------------------------
	//if( !pSacc->n)  ESTOP0; // 纯 Sacc
	S1 = GetSaccSxbyVx(pSacc,Vx);	//laser 会减 start_S(由 start_t 计算得) , 返回 还需要 走 的距离
	return S1;
}


//--- 有首尾速度 -----------
bool Move_Axis6_Muti( Arcsacc * p,Saccprofile *pSacc2,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 v0,F32 Vt,F32 Vend,bool bEnPause,int bFiledu,bool bSacc,int bMuti,int bLine)
{
	I16  nRet;
	F32 dx,dy,dz,du,dv,dw;
	F32	TargetX,TargetY,TargetZ,TargetV,TargetW,TargetU;

	F32 bbi,angle;
	volatile F32 Smax; //Molen;
	Saccprofile 	Axis6Sacc;
	Arcsacc 		ArcSaccx;
	int	bYun;
	volatile F32 dts;
	volatile F32 s1,s2,Syun;
	F32 Dx,Dy,Du1,Du2,Du3;
	int bS1,bS2;
	volatile F32 yuntx;
	//---------------------------------------------------------
	//ESTOP0;
	//bSetSacc = 0;	// 在 匀速 段 需 设 Sacc, 因 为 bYun 由 减 速 太小 变换 还来的
	if((nRet = GetAlarm()) != SUCCEED) 	return nRet;
	//------- 参数检测 --保证 start_v0 == v0, acc,pauseacc 正确. Vt 为最高速度
	if(p->Sacc->start_v0 != v0 )  	ESTOP0; 
	if(pSacc2->start_v0 != Vt)		ESTOP0;
	if(Vend < MINVEL || v0 < MINVEL) 	// 小 于 起拇
	{
		printf(" V<MinV ");
		if(Vend < MINVEL) Vend = MINVEL; 
		if(v0 < MINVEL) v0 = MINVEL;
	}
	if(Vt < MINVEL ) Vt = MINVEL;
	//--------变量 初始 ------------
	if(p->arc.Expand < 1.0)	p->arc.Expand = 1.0;
	ArcSaccx = *p;
	ArcSaccx.Sacc = &Axis6Sacc;
	Axis6Sacc = *p->Sacc;
	//ArcSaccx.arc = p->arc;
	//--------v0,Vt,Vend 初 始 -----------------
	Du1 = Du2 = Du3 = 0.0;
	bYun = 0;
	if(fabs(v0 - Vend) < MINGRADESPEED) {//限速度最小变化量
		v0 = Vend;	
		if(fabs(v0 - Vt) < MINGRADESPEED) 
		{	v0 = Vend = Vt; bYun = 1; }
	}
	//--- 保证 p->Sacc->start_v0 == v0, acc,pauseacc 正确 ----
	Axis6Sacc.start_v0 = v0;
	
	//----------------初始  -------------------------------
	angle = p->arc.anglet - p->arc.angle0;
	Dx = p->arc.xe - p->arc.x0;	// Use in line
	Dy = p->arc.ye - p->arc.y0; // Use in line
	dz = Dz;
	du = Du;
	dv = Dv;
	dw = Dw;
	if(bLine){
		Dx = p->arc.xe;	// Use in line
		Dy = p->arc.ye; // Use in line
	}
	TargetX = Absx + (I32)Dx;
	TargetY = Absy + (I32)Dy;
	TargetZ = Absz + (I32)Dz;
	TargetU = Absu + (I32)Du;	//SumAbsuByFunDu + Du;
	TargetV = Absv + (I32)Dv;
	TargetW = Absw + (I32)Dw;

	// ----求S加速距离--------
	if(bLine)	Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,p->arc.Expand); // 计算最大距离 , arc 中已含 Expandf
	else		Smax = Get6AxisArcSmax(&p->arc,Dz,Du,Dv,Dw,bMuti); // 计算最大距离 , arc 中已含 Expandf
	if(Smax < 1.0) { ESTOP0; return SUCCEED; }	//无距离

	//----------暂停跳转------------------------
	if(MPause && bEnPause)  {
		//if(bPN_WMove)		ESTOP0;  // DEBUG
		nRet = Darc_sr_path_Muti(p,Dz,Du,Dv,Dw,v0,Vend,bEnPause,bFiledu,bSacc,bMuti,bLine);	// 暂停 分支
		goto OutLoop;	// 转 出口
	}
	//----- 两 端 速 度 相 等  -----------------------------
	if(bYun)	 //  若  bYun 是 由  Axis6Sacc 初 始 转 来的,需 设 Axis6Sacc. v0 --> vt --> v0
	{
		// 非 暂停 ， 从 sacc 转 为匀 速 ，需 要 设置 Sacc, 否则  错过。
		if(!(MPause && bEnPause) ){  // 非 暂停 且有  Sacc 设置， 一般为 减 速 。
			//------- 需 先 设置 S 加速度 模型 , 因为需初始化 Sacc 中的一些量 ------------
			if(p->Sacc->bUsed && !(p->Sacc->bNoSetAcc))   // 在 匀速 段 需 设 Sacc, 因 为 bYun 由 减 速 太小 变换 还来的
			{	// 设置时 设置 start_v0,start_T 的值 , 但不设置 dt_t
				//ESTOP0;	//出错
				if(bSacc){ if(p->Sacc->start_T != 0.0) ESTOP0;	//出错
					SetSaccProfile_A(p->Sacc,SACCSTART); }	//laser ,SACCSTART设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型
				else {	SetTaccProfile(p->Sacc); }	//设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型
			}
			if(pSacc2->bUsed && !(pSacc2->bNoSetAcc))  // 在 匀速 段 需 设 Sacc, 因 为 bYun 由 减 速 太小 变换 还来的
			{
				if(bSacc){ if(pSacc2->start_T != 0.0) ESTOP0;	//出错
					SetSaccProfile_A(pSacc2,SACCSTART); }	//laser ,SACCSTART设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型
				else {	SetTaccProfile(pSacc2); }	//设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型
			}
		}

		GetYunProfile(ArcSaccx.Sacc,Vt,Smax,ArcSaccx.Sacc->pauseacc,0); //laser 设置 Axis6Sacc 时，acc,v0,vt 需正确

		// 保证 p->Sacc->start_v0 == v0, acc,pauseacc 正确. Vt 为最高速度
		nRet = Darc_sr_path_Muti(&ArcSaccx,Dz,Du,Dv,Dw,v0,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine);	// ALL_Yun

		goto OutLoop;
	}else
	{  // 非匀速 两 端 速 度 不 等  !bMuti
	 // ----多段 sacc 方式 (new), ?2 段 验证----
		bS1 = p->Sacc->bUsed; //
		bS2 = pSacc2->bUsed; //

		//---------------------------------
		if(bSacc) { // Sacc 检测
			// 第 1 段
			if(bS1){
				s1 = GetSaccSxbyVx_Mix(p->Sacc,Vt);	// laser Used:v0,acc,w,vt,Sacc_T. 第一段 所需距离
				if(s1 < 1.0)	s1 = 0.0;		// 太小则  Axis6Sacc
				if(s1 - Smax > 2.0 ) { if(s1 - Smax < 2000.0) { s1 = Smax; }else { ESTOP0; s1 = Smax;  } } // 太大则出错
			}else{ s1 = 0.0; }
			// 第 3 段
			if(bS2){
				s2 = GetSaccSxbyVx_Mix(pSacc2,Vend);	// laser  匀速时 返回 0.0; Used:v0,acc,w,vt,Sacc_T. 第2段 所需距离
				if(s2 < 1.0)	s2 = 0.0;		// 太小则 不使用 Axis6Sacc
				if(s2 - Smax > 2.0 ) { if(s2 - Smax < 200.0) { s2 = Smax; }else {ESTOP0;s2 = Smax;}} // 太大则出错
			}else{ s2 = 0.0; }
			// 中间段
			dts = (long)s1+(long)s2;
			if(dts > Smax + 10.0) {ESTOP0;  } 
			Syun = Smax - dts;
			yuntx = Syun/Vt;
			if( Smax < dts || Syun <10.0 ) {  //计算误差 或 无 匀 速 则  纠错
				//if(!bthereYun && Syun > 200.0)  ESTOP0;
				//if(bthereYun && yuntx < 0.0001)	ESTOP0;
				bbi = Smax/dts;
				s1 = (long)(s1*bbi);
				s2 = (long)(s2*bbi);
				dts = s1 + s2;
				Syun = 0.0;
			}else{
				if(yuntx < 0.00005 && (bS1 || bS2))  ESTOP0;
			}

		}else{  // Tacc
			// 第 1 段
			if(bS1){
				s1 = GetGlobalTaccDistance(p->Sacc->acc,v0,Vt); // 计算 v0 到 Vt 的距离
				if(s1 < 1.0)	s1 = 0.0;		// 太小则 不使用 Axis6Sacc
				if(s1 - Smax > 2.0 ) { ESTOP0; return FUNCCALLERROR;} // 太大则出错
			}else{ s1 = 0.0;}
			// 第 3 段
			if(bS2){
				s2 = GetGlobalTaccDistance(pSacc2->acc,Vt,Vend); // 计算 Vt 到 Vend 的距离
				if(s2 < 1.0)	s2 = 0.0;		// 太小则 不使用 Axis6Sacc
				if(s2 - Smax > 2.0 ) { ESTOP0; return FUNCCALLERROR;} // 太大
			}else{ s2 = 0.0; }
			// 中间段
			dts = (long)s1+(long)s2;
			if(dts > Smax + 10.0) {ESTOP0; return FUNCCALLERROR; } 
			if( Smax < dts) {  // 纠错
			//	ESTOP0;			// 出错
				bbi = Smax/dts;
				s1 = (long)(s1*bbi);
				s2 = (long)(s2*bbi);
				dts = s1 + s2;
			}
			Syun = Smax - dts;
			{ volatile F32 yuntx = Syun/Vt;
			if(Syun > 2.0 && yuntx < 0.0001)  ESTOP0; }
		}
		//---- 距离 毛刺 处理 --------
		if(s1 < 1.0) s1 = 0.0;
		if(s2 < 1.0) s2 = 0.0;
		Syun = (long)(Smax - s1 - s2);
		if(Syun <= 5.0) {// 需并入 较 短一端
			if(!bS2 && !bS1)	{Syun = Smax; 	s1 = 0.0; 	s2 = 0.0; }
			else	if(!bS1)	{Syun = 0.0;	s1 = 0.0;	s2 = Smax; }
			else	if(!bS2)	{Syun = 0.0;	s1 = Smax;	s2 = 0.0; }
			else
			{ // 两段都有用 , 加入到 较 短一端
				if(s1 == 0.0) 			s2 = Smax;
				else if( s2 == 0.0)		s1 = Smax;
				else{	//  0
					if(s1 < s2) s1 = Smax - s2;
					else		s2 = Smax - s1;
				}
				Syun = 0.0;
			}
		}
		//------- ----圆 弧 加 减 速 运 动 段 ------------
		//ESTOP0;
		if( s1 != 0.0){// 	
			if(Syun == 0.0 && s2 == 0.0) {// 只有一段
				bbi = 1.0;	
				if(bLine){
					ArcSaccx.arc.xe = Dx; // 相对量
					ArcSaccx.arc.ye = Dy;
				}else{
					ArcSaccx.arc = p->arc;
				}
			}else{ // 止 一段
				bbi = s1/Smax;
				if(bLine){
					ArcSaccx.arc.xe = FtoINT(Dx*bbi); // 相对量
					ArcSaccx.arc.ye = FtoINT(Dy*bbi);
				}else{
					ArcSaccx.arc.anglet = ArcSaccx.arc.angle0 + angle*bbi; //目标角度
					ArcSaccx.arc.xe = p->arc.r*cos(ArcSaccx.arc.anglet); 	//-求 xe,ye,dz--------
					ArcSaccx.arc.ye = p->arc.r*sin(ArcSaccx.arc.anglet);
					ArcSaccx.arc.xe = FtoINT(ArcSaccx.arc.xe);
					ArcSaccx.arc.ye = FtoINT(ArcSaccx.arc.ye);
				}
			}
			dz = FtoINT(bbi * Dz); 				//z位置
			du = FtoINT(bbi * Du); 				//
			dv = FtoINT(bbi * Dv); 				//
			dw = FtoINT(bbi * Dw); 				//
			Du1 = du; // 保存， 为 Yun,S2 用。//molen1 = FtoINT(bbi * molen);
			//ESTOP0;
			nRet = Darc_sr_path_Muti(&ArcSaccx,dz,du,dv,dw,v0,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine);	//  S1
			if(nRet != SUCCEED) goto OutLoop;   //出错,暂停处理
			// 设 Axis6Sacc 之 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0
			//p->Sacc->bSaccTacc 	= ArcSaccx.Sacc->bSaccTacc;
			p->Sacc->start_S 	= ArcSaccx.Sacc->start_S;
			p->Sacc->start_T 	= ArcSaccx.Sacc->start_T;
			p->Sacc->start_v0 	= ArcSaccx.Sacc->start_v0;

			//----- 弧起点 ---------
			ArcSaccx.arc.x0 	= ArcSaccx.arc.xe;
			ArcSaccx.arc.y0 	= ArcSaccx.arc.ye;
			ArcSaccx.arc.angle0 = ArcSaccx.arc.anglet;
		}
		//2. --------------圆弧匀速运动段------------------
		//DELAY_US(2000000);
		//ESTOP0;

		if(Syun >= 1.0)	   // 匀 速
		{
			if(s2 != 0.0)	{// 后面运动距离
				bbi = Syun/Smax;
				if(bLine){
					ArcSaccx.arc.xe = FtoINT(Dx*bbi); // 相对量
					ArcSaccx.arc.ye = FtoINT(Dy*bbi);
				}else{
					ArcSaccx.arc.anglet = ArcSaccx.arc.angle0 + angle*bbi; //目杲嵌?
					ArcSaccx.arc.xe = p->arc.r*cos(ArcSaccx.arc.anglet); 	//----求 xe,ye,dz--------
					ArcSaccx.arc.ye = p->arc.r*sin(ArcSaccx.arc.anglet);
					ArcSaccx.arc.xe = FtoINT(ArcSaccx.arc.xe);
					ArcSaccx.arc.ye = FtoINT(ArcSaccx.arc.ye);
				}
				dz = FtoINT(bbi * Dz); 				//z位置
				du = FtoINT(bbi * Du); 				//
				dv = FtoINT(bbi * Dv); 				//
				dw = FtoINT(bbi * Dw); 				//
				//Ymolen = FtoINT(bbi * molen);
			}else{	// 匀速后 再无运动
				if(bLine){
					ArcSaccx.arc.xe = TargetX - (F32)Absx; // 相对量
					ArcSaccx.arc.ye = TargetY - (F32)Absy;
				}else{
					ArcSaccx.arc.xe 	= p->arc.xe;
					ArcSaccx.arc.ye 	= p->arc.ye;
					ArcSaccx.arc.anglet = p->arc.anglet;
				}
				dz = TargetZ - (F32)Absz;  //z位置
				du = Du - Du1;	//TargetU - (F32)Absu + (currXunHangPPs - currXunHangPPs_bak) +(currentDRThighpps - currentDRThighpps_bak);  //SumAbsuByFunDu;  //位置
				dv = TargetV - (F32)Absv;  //位置
				dw = TargetW - (F32)Absw;  //位置
				//Ymolen = molen - molen1;
			}
			// 设 Sacc 之 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0
			GetYunProfile(ArcSaccx.Sacc,Vt,Syun,ArcSaccx.Sacc->pauseacc,0); //laser
			Du2 = du;	// s2 计算 用
			nRet = Darc_sr_path_Muti(&ArcSaccx,dz,du,dv,dw,Vt,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine);	// M_Yun
			if(nRet != SUCCEED) goto OutLoop;   //出错,暂停处理
			// 设 Sacc 之 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0
			//p->Sacc->bSaccTacc 	= ArcSaccx.Sacc->bSaccTacc; //Sacc.rem_S -= Syun; // 余下距离
			p->Sacc->start_S 	= ArcSaccx.Sacc->start_S;
			p->Sacc->start_T 	= ArcSaccx.Sacc->start_T;
			p->Sacc->start_v0 	= ArcSaccx.Sacc->start_v0;

			//---- 弧起点 移到终点---------
			ArcSaccx.arc.x0 	= ArcSaccx.arc.xe;
			ArcSaccx.arc.y0 	= ArcSaccx.arc.ye;
			ArcSaccx.arc.angle0 = ArcSaccx.arc.anglet;
		}
		//3. ----------------圆弧 减 速 运 动 段   ------------------
		//DELAY_US(1000000);
		//ESTOP0;
		if(Axis6Sacc.rem_S < -2.0) ESTOP0;	pSacc2->rem_S = Axis6Sacc.rem_S;
		if(s2 != 0.0){
			if(bLine){
				ArcSaccx.arc.xe = TargetX - (F32)Absx; // 相对量
				ArcSaccx.arc.ye = TargetY - (F32)Absy;
			}else{
				ArcSaccx.arc.xe 	= p->arc.xe;
				ArcSaccx.arc.ye 	= p->arc.ye;
				ArcSaccx.arc.anglet = p->arc.anglet;
			}
			dz = TargetZ - (F32)Absz;  //z位置
			du = Du - Du1 - Du2;	//TargetU - (F32)Absu + (currXunHangPPs - currXunHangPPs_bak) +(currentDRThighpps-currentDRThighpps_bak);  //SumAbsuByFunDu;  //位置
			dv = TargetV - (F32)Absv;  //恢
			dw = TargetW - (F32)Absw;  //置
			//Molen = molen - molen1 - Ymolen;
			Du3 = du; //p->arc.bLine = 0;	// 设为 弧
			ArcSaccx.Sacc = pSacc2;	// 使用 第2 个 加速度曲线
			nRet = Darc_sr_path_Muti(&ArcSaccx,dz,du,dv,dw,Vt,Vend,bEnPause,bFiledu,bSacc,bMuti,bLine);	// S2
			//if(nRet != SUCCEED) goto OutLoop;   //出错,暂停处理
			//pSacc2->bSaccTacc   = ArcSaccx.Sacc->bSaccTacc; //Sacc.rem_S -= Syun; // 余下距离
			pSacc2->start_S 	= ArcSaccx.Sacc->start_S;
			pSacc2->start_T 	= ArcSaccx.Sacc->start_T;
			pSacc2->start_v0 	= ArcSaccx.Sacc->start_v0;

			//---- 弧起点 移到终点---------
			ArcSaccx.arc.x0 	= ArcSaccx.arc.xe;
			ArcSaccx.arc.y0 	= ArcSaccx.arc.ye;
			ArcSaccx.arc.angle0 = ArcSaccx.arc.anglet;

		}else{ // 无距离 ,若需设置 Saccprofile 时则需单独设置
			if(pSacc2->bUsed && pSacc2->bNoSetAcc == SETACC)
			{ ESTOP0;	if(pSacc2->start_T != 0.0) ESTOP0; SetSaccProfile_A(pSacc2,SACCSTART);	}//laser ,SACCSTART 设置 Sacc
		}
		//DELAY_US(1000000);
		//ESTOP0;
	}
	//ESTOP0;
//----------------------------------------------------------------------------------
OutLoop:
	//--------剩余值 保存--------------------
	p->remx = dx = (I32)TargetX - Absx;
	p->remy = dy = (I32)TargetY - Absy;
	p->remz = dz = (I32)TargetZ - Absz;  //z位置
	p->remu = du = Du - Du1 - Du2 - Du3;	//(I32)TargetU - Absu + (currXunHangPPs - currXunHangPPs_bak)+(currentDRThighpps-currentDRThighpps_bak);	//SumAbsuByFunDu;  //位置
	p->remv = dv = (I32)TargetV - Absv;  //位置
	p->remw = dw = (I32)TargetW - Absw;  //位置

	if(nRet != SUCCEED)	{ ESTOP0;	return nRet; }
	//---------------正常返回 , 下次再次暂停 -------
	if(dx || dy || dz || du || dv || dw) ESTOP0;	// 出错
	return SUCCEED;
}


extern F32 GetMaxaccByVtV0_Limit(F32 Vt,F32 V0); // 由 F<8M,T>10ms 推出


//extern F32 GetpMSmax(kMotionCode *pM,F32 Expand,int bCompatible); // 以 是否能 建 弧 区分 线与 弧.  取 pM 的长度
//extern void FetchArcFrompM(kMotionCode *pM,ArcPos *pArc,F32 Expand); //  pM dx,dy,Expand,barc 到 arc 中
//F32 GetpMSmax_compatible(kMotionCode *pM,int bNoZ,ArcPos *pArc) // 计算 pM 的长度值
//{
//	F32 Smax;
//
//	//----------------------------
//	FetchArcFrompM(pM,pArc,pM->Expand ); //pM dx,dy,Expand,barc 到 arc ?
//
////------------------求 S 运动 距离-----------------------
//	Smax = GetpMSmax(pM,pM->Expand,1); 	// 兼容 方式 计算 距离
//
//	return Smax;
//}


//
//---------------------------------------------
//void  OffsetXYSet(F32 posFilefactor,int bYoffset)  // 设 ?相 对 原 点
//{
//	F32 ofpps = FtoINT(posFilefactor * Filefactor); // 化为 pps;
//	F32 ppsLen;
//	if(!bYoffset) 	// X 相 对 原 点 设 定
//	{
//		OffsetX = ofpps;
//		if(OffsetX < 0l) OffsetX = 0l;
//		ppsLen = PlotLength/100.0/Precision;	//units:pps	  // 超 界 检 ?
//		if(OffsetX > ppsLen) OffsetX = ppsLen;
//	}
//	else   // Y  ?原 ? 定
//	{
//		OffsetY = ofpps;
//		if(OffsetY < 0l) OffsetY = 0l;
//		ppsLen = PlotWidth/100.0/Precision;	//units:pps	  // 超 界 检 测
//		if(OffsetY > ppsLen) OffsetY = ppsLen;
//
//	}
//	//return SUCCEED;
//}


// 返 回 未 联 动 轴 修 正 后 的 刀 具 Y 座 标 值
//F32 CalCulateHeadCoor(void) //  计算 BKM ?HeadCoor.HeadOffsetYpps 座标  , 返回 未联动正刀吆蟮腨Coor值
//{
//	F32 dx,dy,YCoor;
//
//	// 约定:
//	// 1 未联动时 位置一定为 blade2 的位
//	// 托板2 未联动时 位置一定为 blade1 的位置
//	// Absy 为 CurrentBlade 的恢?
//
//	if(bLianDong) // 联动
//	{
//		YCoor = Absy;
//		HeadCoor.HeadOffsetYpps = HeadCoor.Head2YCoor - HeadCoor.Head1YCoor;	// YCoor 为 HeadCoor.Head1YCoor 换算后的 刀(0,0)座标
//	}
//	else if(GetBKM_HeadNum()==1)	//head1 work  ,需 Y2(0,0)座标, 则 Absy 与 HeadCoor.Head1YCoor 相同,
//	{ // head1 work // 刀具可能不同, HeadOffsetYpps不正确, But Head2YCoor is Blade(0,1) pos
//		// 计算 托板2 当前毒咚谧?YCoor
//		GetDefferentSocketOffsetPPs(0,0,CurrentSocketNo,CurrentSubIndex,&dx,&dy);	//取相对位移量 ,已考虑了红光 ,dz 无?
//		YCoor = HeadCoor.Head2YCoor - dy; //托板2 刀具 (0,1)当前位置: YCoor
//		HeadCoor.HeadOffsetYpps = YCoor - HeadCoor.Head1YCoor; // 取差?
//	}
//	else //head2 work //联是 2 work ,需将 Head2YCoor换为刀(0,1)座标 , 因 Head1YCoor 是 刀(0,1)的座标
//	{// 刀可能不? HeadOffsetYpps不正确, But Head1YCoor is Blade(0,0) pos
//		// 计算 托板1 当前刀具所在座标 YCoor
//		GetDefferentSocketOffsetPPs(0,1,CurrentSocketNo,CurrentSubIndex,&dx,&dy);	//取相对位移量 ,已考橇旃 ,dz 无?
//		YCoor = HeadCoor.Head1YCoor - dy; //托板1 刀具 (0,1)当前位置: YCoor
//		HeadCoor.HeadOffsetYpps = HeadCoor.Head2YCoor - YCoor ; // 取差?
//	}
//
//	if(HeadCoor.HeadOffsetYpps < 0l) 
//	{
//		HeadCoor.HeadOffsetYpps = 0;
//		SHOW_MESSAGE("There is error!");
//		ErrorChkSave(BKMOFFSETISNEG);  // BKM 的 HeadCoor.HeadOffsetYpps 座标 为负, 出错
//	}
//	return YCoor;
//}
//
//void BkmSynHeadCoor(void)	// 机头座标同步, HeadOffsetYpps 也同步
//{
//	//int BKM_HeadNum=GetBKM_HeadNum();
//	if(bLianDong) // 联动 时, 两 托 ?固 定 差 HeadOffsetYpps
//	{
//		HeadCoor.Head1YCoor = Absy ;
//		HeadCoor.Head2YCoor = HeadCoor.Head1YCoor + HeadCoor.HeadOffsetYpps;	// Y2 座标
//	}
//	else  // 非 联 动 , 注: 机头偏移不计入 Abscoor 中
//	{
//		if(GetBKM_HeadNum()==1) // Head1 work, 机头 1 单独工作
//		{
//			HeadCoor.Head1YCoor = Absy ;
//		}
//		else // Head2 work
//		{
//			HeadCoor.Head2YCoor = Absy ;			
//		}
//		CalCulateHeadCoor(); 	//  计 算 两 托 板 的 中 间 距 离 , BKM 的 HeadCoor.HeadOffsetYpps 座标
//	}
//}
//
extern F32 GetBladeAngle(int socketno,int subindex); // 取刀具偏转?pps
extern int GetBladebDir(int socketno,int subindex); // 取刀
//void ToLianDongandCoor(void ) //联动状态切换 , 选 刀 1 联动


int IsPunch_A(int BladeNum)
{
	if(BladeNum == RUSH || BladeNum == PUNCH1 || BladeNum == PUNCH2 || \
	   BladeNum == FLAT || BladeNum == GLKDRILL  || BladeNum == PT3_1 || BladeNum == PT3_2) 
	{
		return TRUE;	// 冲孔 无裁断线
	}
	return FALSE;
}

int IsPunch(int SPx)
{
	int BladeIndex = GetBladeIndex(SPx); 
	int BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
	return IsPunch_A(BladeNum);
}


//int MutiHpglCaiDuang( CaiDuang *pCaiduVal)
//{
//	HpglLine hpos1,hpos2;
//	int nRet;
//	F32 oy = OffsetY/Filefactor;
//
//	//ESTOP0;	// debug
//	//---- hpos1 向 原点  ------------
//	hpos1.SpNum 		= pCaiduVal->Spx;
//	hpos1.nCommandID 	= F_PD;		// 化为 LINE
//	hpos1.arcs 			= fabs(pCaiduVal->len1);				// pps -> file unite
//	hpos1.lastPos.LxPos = pCaiduVal->x ;  //  X 座标
//	hpos1.lastPos.LyPos = pCaiduVal->y1 - oy ;
//	hpos1.Pos.LxPos 	= pCaiduVal->x ;  // 指 X 
//	hpos1.Pos.LyPos 	= hpos1.lastPos.LyPos - pCaiduVal->len1 ; // 指向 原点
//	hpos1.anglet 		= -PI/2.0;		// 方向
//	hpos1.acc			= 0.0;	//清 hpglvel,  MachineCutting_acc;	// 切割  加速度
//	hpos1.vel			= 0.0;	//清 hpglacc, MachineCutting_Vel;	// 设置  速度
//
//	//---- hpos2 向 尾点  ------------
//	hpos2.SpNum 		= pCaiduVal->Spx;
//	hpos2.nCommandID 	= F_PD;		// 化为 LINE
//	hpos2.arcs 			= fabs(pCaiduVal->len2);				// pps -> file unite
//	hpos2.lastPos.LxPos = pCaiduVal->x ;  //  X 座标
//	hpos2.lastPos.LyPos = pCaiduVal->y2 - oy ;
//	hpos2.Pos.LxPos 	= pCaiduVal->x ;  // 指 X 
//	hpos2.Pos.LyPos 	= hpos2.lastPos.LyPos + pCaiduVal->len2 ; // 指向 原点
//	hpos2.anglet 		= PI/2.0;		// 方向
//	//------- 运动 ----------
//	nRet = SPLineTo(&hpos1,1,2);   // 冲孔与裁断 , 一定抬刀 / 受 文 件 速 度 影 响
//	if(nRet != SUCCEED ) return nRet;
//	nRet = SPLineTo(&hpos2,1,2);   // 冲孔与裁断 , 一定抬刀 / 受 文 件 速 度 影 响
//	if(nRet != SUCCEED ) return nRet;
//
//	return nRet;
//}


//--------- Hpgl 裁断线 -----------------
//int	HpglCaiDuang( HpglLine *hpos)  // PATH
//{
//	//HpglLine Caipos = *hpos;
//	int iReturn = SUCCEED;
//	//BladeNum == XIEDAO // 斜刀 无 裁断线
//	if(IsPunch(hpos->SpNum)) // 冲孔 无裁断线
//	{
//		return SUCCEED;	// 冲孔 无裁断线
//
//	}else{	//其它刀
//		//---- 起点, 终点 ------------
//		F32 oy = OffsetY/Filefactor;
// 		F32 oy1 = 0.0;
//		int chaiduaMode = 1;
//		if(hpos->centery > 10) oy1 = ((hpos->centery-10) * 10.0)/Precision; // cm --> pps
//		if(oy1 > 1) chaiduaMode = 2;	// 不检测范围
//		hpos->nCommandID = F_PD;		// 化为 LINE
//		hpos->arcs = PlotWidth/100.0/Precision; // 线长   units: 0.01mm --> pps
//		hpos->arcs /= Filefactor;				// pps -> file unit
//		oy1 /= Filefactor;	// pps->file unit
//		hpos->arcs += oy1;	// 长度增加
//		hpos->lastPos.LxPos = hpos->centerx ;  // 恢复 X 座标
//		hpos->lastPos.LyPos = 0L - oy - oy1 ; // 起点修改
//
//		hpos->Pos.LxPos = hpos->centerx ;  // 指 X 
//		hpos->Pos.LyPos = hpos->lastPos.LyPos + hpos->arcs;	// 计算 终 点
//		hpos->anglet = PI/2.0;		// 方向
//
//		iReturn = SPLineTo(hpos,1,chaiduaMode); //HpglCaiDuang  // 冲孔与裁断 , 一定抬刀 / 受 文 件 速 度 影 响
//	}
//	return iReturn;
//}

//------- 查找 当前工   刀 ---------
int GetCurrentBladeID(BladeID_Info *pBladeInfo) //--查找 当前工具头的 刀片号 , ---------
{
	int i,socketno;
	for(i=1;i<10;i++)	// 所有刀槽
	{
		GetBladeID_info(pBladeInfo,i); //从扩展 参数 【156】~【185】 中 取数据到 pInfo 中, i 在 1~9 之间,
		if(!pBladeInfo->bSet)	continue;	// 刀槽 无刀片
		if(pBladeInfo->BladeSocketInsert)	// 刀片 已安装到工具?
		{
			socketno = pBladeInfo->BladeSocketInsert-1;	// 因为 BladeSocketInsert 从 1 开始, 需减 1
			if(socketno ==  CurrentSocketNo)
				return 1;	// 返回 找到
		}
	}		

	return 0;	// 返回 未 找到 当盎 刀片 对?的刀槽 号
}

int GetCurrentBladeID_Manual(BladeID_Info *pBladeInfo) // 在虚拟 刀槽上 找
{
	int socketno;
	//--- 在  虚拟 槽 找刀 片信息 -------------
	GetBladeID_info_Manual(pBladeInfo);   // 虚拟 刀槽 有 记录 , 成功取得当前 刀片号 , 刀片号相同则不换
	if(!pBladeInfo->bSet)	return 0;	// 无当前 刀片信息
	if(pBladeInfo->BladeSocketInsert)	// 刀片 已安装到工具头
	{
		socketno = pBladeInfo->BladeSocketInsert-1;	// 因为 BladeSocketInsert 从 1 开始, 需减 1
		if(socketno ==  CurrentSocketNo)  // 有当前 工具头上
			return 1;	// 返回 找到
	}
	return 0;
}


int FindBladeIDinSocket(BladeID_Info *pBladeInfo,int bladeid) //-- 查找 刀片号 所在的 刀槽 信息, eXcept ---------
{
	int i;
	for(i=1;i<10;i++)	// 所有刀槽
	{
		GetBladeID_info(pBladeInfo,i); //从扩展 参数 【156】~【185】 中 取数据到 pInfo 中, i 在 1~9 之间, 其它出错
		if(!pBladeInfo->bSet)	continue;	// 刀槽 无刀片
		if(!pBladeInfo->BladeSocketInsert)	// 刀片 还在刀槽
		{
			if(pBladeInfo->BladeID == bladeid)	// 找到 刀片
				return 1;	// 返回 找到
		}
	}
	return 0;	// 返回 未 找到 当前机头 刀片 对应 的刀槽 号
}

extern int MillType;
extern void GetHuanDaoFixXY(F32 *X,F32 *Y,U16 *pSource); // units: 0.01mm
extern void GetHuanDaoFixXY1(F32 *X,F32 *Y,U16 *pSource); // units: 0.01mm
// 座标平移 旋转 公式 a=atan(dy/dx),  dx = X1-X,  dy=Y1-Y;
//					  x=pxCOSa - pySINa + X
//					  y=pxSINa + pyCOSa + Y
// 以定位为座标的 槽位座标值, 机械图确定 1Kw
//static const int SocketCoor1[][2]={{0,17}, {35,-10},{85 ,0},{135,10}, \
//									   	{210,-10},{260,0},{310,10}, \
//										{385,-10},{435,0},{485,10},	\
//										{641,-17},				/* 清次恢?10 */
//										{520,17}};  // 定位位置, units:mm
//// 3.6kw
//static const int SocketCoor2[][2]={{0,17}, {50,0},{120 ,0},{190,0}, \
//									   	{260,0},{330,0},{400,0}, \
//										{470,0},{470,0},{470,0},	\
//										{641,-17},				/* 清洗位置 10 */
//										{520,17}};  // 定位位置, units:mm

//static int GetSocketPos(I32 *pXpps,I32 *pYpps,int socketno)	// 12 表 手动换刀位置, 根据 刀槽号 取位置 座标, socketno 刀槽号, 1--9 有效, 其它无效
//{
//	F32 x1,y1,x2,y2,px,py;
//	F32 sina,cosa,a;
//	F32 a1,b1,a2,b2;
//	F32 x,y;
//
//	const int (*SocketCoor)[2];
//
//	//--------------------------------
//	if(MillType == 1) // 3.6kw
//	{	SocketCoor = SocketCoor2; if(socketno ==8 || socketno == 9) return FALSE;}	// 3.6kw 无 8,9 刀片 返回 失败
//	else	// 1Kw, 1.8kw ,120 机头 使用 该 刀 库
//		SocketCoor = SocketCoor1;
//
//	//------------------------------
//	if(socketno < 1 || socketno > 12) return FALSE;	// 返回 失败
//
//
//	//-------12 表示 手动 换刀 位置 187,188, units: 2cm ---------
//	if(socketno == 12)	// 表示 手动 换刀 位置
//	{
//		x = U8toInt16(m_Para.ExpandPara[187]);	//m_Para.ExpandPara[187]; //units:2cm
//		x *= 20.0;	//2cm-->mm
//		x /= Precision;	// mm-->pps
//
//		y = U8toInt16(m_Para.ExpandPara[188]);	//m_Para.ExpandPara[188]; //units:2cm
//		y *= 10.0;	//1cm-->mm
//		y /= Precision;	// mm-->pps
//
//		//------ 送出 --------------
//		*pXpps = FtoINT(x);
//		*pYpps = FtoINT(y);
//		return TRUE;
//	}
//	// cosa = ((a2-a1)(x2-x1)+(b2-b1)(y2-y1))/(sqrt((a2-a1)*(a2-a1)+(b2-b1)*(b2-b1))*sqrt((x2-x1)(x2-x1)+(y2-y1)(y2-y1))
//	//----- 取 p1,p2 在 A 座标系的值 -------
//	a1 = SocketCoor[0][0];	// a1, 槽位座标 ,uits:mm
//	b1 = SocketCoor[0][1];	// b1, 槽位座标 ,uits:mm
//	a2 = SocketCoor[11][0];	// a1, 槽位座标 ,uits:mm
//	b2 = SocketCoor[11][1];	// b1, 槽位座标 ,uits:mm
//	//------ 取 x1,y1,x2,y2------------
//	GetHuanDaoFixXY(&x1,&y1,m_Para.ExpandPara);	//(x1,y1)  units:0.01mm
//	GetHuanDaoFixXY1(&x2,&y2,m_Para.ExpandPara);//(x2,y2)  units:0.01mm
//	x1 *= 0.01;	// 0.01mm-->mm
//	y1 *= 0.01;
//	x2 *= 0.01;	// 0.01mm-->mm
//	y2 *= 0.01;
//
//	//------ 计算 cosa --------
//	{
//		F32 dta,dtb,dtx,dty;
//		F32 t1,t2,tt1,tt2;
//		F32 fenzi,fenmu;
//		int sign;
//		dta = a2-a1;		// mm
//		dtx = x2-x1;	// unit: 0.01mm
//		dtb = b2-b1;
//		dty = y2-y1;  	// unit: 0.01mm
//		t1 = dta * dtx;
//		t2 = dtb * dty;
//		fenzi = t1+t2;
//		t1 = dta*dta; // mm*mm
//		t2 = dtb*dtb; // mm*mm
//		tt1 = sqrt(t1+t2); //mm
//		t1 = dtx*dtx;	// 0.01mm*0.01mm
//		t2 = dty*dty;
//		tt2 = sqrt(t1+t2);	// 0.01mm
//		fenmu = tt1 * tt2; // 0.01mm*mm
//		cosa = fenzi/fenmu;
//		if(cosa>1.0)	cosa = 1.0;
//		if(cosa<-1.0)	cosa = -1.0;
//		//---- 计算 sina -------
//		a = acos(cosa);
//		//--- 计算 方向 角 ------
//		sign = dta * dty - dtb*dtx;
//		if(sign < 0)	a = -a;
//	}
//	//--- 计算 sina -------
//
//	sina = sin(a);
//	//--------- 取需变换 量 px,py -------
//	px = SocketCoor[socketno][0];	// x, 槽位座标 ,uits:mm
//	py = SocketCoor[socketno][1];	// y, 槽位座标 ,uits:mm
//
//	//------- 计算变换后的值 ----------
//	// x = (px-a1)*cosa - (py-b1)sina + z1;  变换 公式
//	// y = (py-a1)*sina - (py-b1)cosa + y1;  变换 公式
//	x = (px-a1)*cosa - (py-b1)*sina + x1;
//	y = (px-a1)*sina + (py-b1)*cosa + y1;
//
//	//------ 送出 --------------
//	*pXpps = FtoINT(x/Precision);
//	*pYpps = FtoINT(y/Precision);
//
//	return TRUE;	// 返回 真
//}

//F32 GetPrincipalDeeps(int milltype)	// int bWash  // 取 主 轴 深度unit: mm
//{
//	F32 PrincipalDeep;
//	switch(milltype)
//	{
//		case 4:	// 120 铣刀 头 , 2mm,10mm
//			PrincipalDeep = 145.0;	// 120 铣刀机头   参考点
//			break;
//		case 0:	// 1kw 铣刀 2mm,2mm 导程
//			PrincipalDeep = 75.0;	// 75mm  参考点
//			break;
//		case 2: //1.8kw 10mm,2mm
//			PrincipalDeep 	=  75.0;	// 75mm  清洗 深度
//			break;
//		case 1: // 1: 3.6kw 铣刀 10mm,10mm
//		default://1: 3.6kw 铣刀 10mm,10mm, 2: 1.8kw 10mm,2mm
//			PrincipalDeep = 115.0;	// 115mm   参考点
//			break;
//	}
//	return PrincipalDeep;
//}

//void GetWashDeeps(int milltype,F32 *PrincipalDeep,F32 *MaoshuaDeep)	// int bWash  // 取 主 轴 深度unit: mm
//{
//	switch(milltype)
//	{
//		case 4:	// 120 铣刀 头 , 2mm,10mm
//			*PrincipalDeep = 148.0;	// 148mm  清洗 深度
//			*MaoshuaDeep = 98.0; // 98mm
//			break;
//		case 0:	// 1kw 铣刀 2mm,2mm 导程
//			*PrincipalDeep = 75.0;	// 75mm  清洗 深度
//			*MaoshuaDeep = 38.0;
//			break;
//		case 2: // 1.8kw,10mm,10mm 导 程
//			*PrincipalDeep 	=  75.0;	// 75mm  清洗 深度
//			*MaoshuaDeep 	= 40.0;	// 毛 刷
//			break;
//		case 1: // 3.6kw 铣刀 10mm,10mm
//		default:// 3.6kw 铣刀 10mm,10mm
//			*PrincipalDeep = 87.0;	// 87mm  清洗 深度
//			*MaoshuaDeep = 75.0;
//			break;
//	}
//
//}

//extern F32 FetchMaoshuaFactor(int milltype);	// 根据 型号 取 铣刀 匠?因子
//extern F32 GetMaoshuaDeeps(int milltype,int bSweepBlade);  // 取毛刷深度 0.01mm
//void GetSweepBladeDeep(F32 *MillDeepPPs,F32 *MaoShaDeepPPs) // 取主轴及 毛刷 的下落深度
//{
//	F32 Deep,maoDeep,factor2;
//	//----- 主轴深度 ----------
//	//#warn "主轴换刀深度 需修改 "
//	Deep = U8toInt16(m_Para.ExpandPara[189]);	//units:0.05mm 取微调高度
//	Deep *= 0.2;	// 0.2mm-->mm
//	Deep += GetPrincipalDeeps(MillType);	// unit:mm if(MillType == 1 ) 	Deep += 115.0;// 3.6kw//115.0;	// 主轴  以 115mm 为参考点
//	//else 				Deep += 75.0;	//75.0;	// 主轴  以 75mm 为参考点
//
//	Deep *= 100.0;	// mm-->0.01mm
//	Deep *= Ufactor;	// 0.01mm-->pps
//	//-----毛刷深度 ---------
//	maoDeep = GetMaoshuaDeeps(MillType,NORMALMAOSHUA); // 取毛刷深度 0.01mm if(MillType == 1) 	maoDeep = 8200.0;
//	//else				maoDeep = 4000.0; // 4cm
//	factor2 = FetchMaoshuaFactor(MillType);
//	//else				factor2 = Ufactor2_1KW;
//	maoDeep *= factor2;;  // 0.01mm-->pps
//	//---- 输出 --------
//	*MillDeepPPs 	= FtoINT(Deep);
//	*MaoShaDeepPPs 	= FtoINT(maoDeep);
//
//}

// 取绝对 深度
//void GetWashBladeDeep(F32 *MillDeepPPs,F32 *MaoShaDeepPPs,int nGrade) // 洗刀, nGrade=0 顶, 1 表1级深度, 2 表 2级深度. ≈髦峒?毛刷 的下落深度
//{
//	F32 Deep,maoDeep,factor2;
//
//	if(nGrade == 0)
//	{
//		Deep = 0.0;	// 主轴  以 80mm 为参考点
//		maoDeep = 0.0;
//	}
//	else	// 2 级深度
//	{
//		//----- 主轴深度 ----------
//		GetWashDeeps(MillType,&Deep,&maoDeep);  // unit: mm
//		//if(MillType == 1) // 3.6kw
//		//{	Deep = 87;	maoDeep = 75.0; } //119.0;	// 主轴  以 120mm 为参考点
//		//else
//		//{	Deep = 76.0;	maoDeep = 38;	}	// 主轴  以 80mm 为参考点
//		Deep *= 100.0;	// mm-->0.01mm
//	}
//	Deep *= Ufactor;	// 0.01mm-->pps
//	//-----毛刷深度 ---------
//	factor2 = FetchMaoshuaFactor(MillType);
//	//else			factor2 = Ufactor2_1KW;
//	maoDeep *= 100.0;
//	maoDeep *= factor2;  // 0.01mm-->pps
//	//---- 输出 --------
//	*MillDeepPPs 	= FtoINT(Deep);
//	*MaoShaDeepPPs 	= FtoINT(maoDeep);
//
//}

//#warn "需修改 AutoSweepBladeUpDown 为力矩 落刀方式 "
//int AutoSweepBladeUpDown(int bDown) //自动 换刀 抬起与 落下, bLock = 0 , 表松刀
//{
//	int nRet;
//	F32 PrincipalDeepPPs,MaoDeepPPs;
//	F32 vel,acc,s2;
//
//	if(bDown)
//	{
//		GetSweepBladeDeep(&PrincipalDeepPPs,&MaoDeepPPs);	// 取下落深度
//	}
//	else
//	{
//		PrincipalDeepPPs = 0.0;
//		MaoDeepPPs = 0.0;
//	}
//	#define SWEEPWORKVEL	800.0	// 换刀下降速度: 800个 0.01mm 即 8mm/s
//	#define SWEEPTESTVEL	200.0	// 换刀下降速度: 200个 0.01mm 即 2mm/s
//	#define SWEEPUPVEL		12000.0 // 换刀上升速度   12cm/s
//	if(bDown)  // 换刀下降速度
//	{
//		if((m_Para.ExpandPara[198] & 0x02)==2) // 工作速?
//			vel = SWEEPWORKVEL*Ufactor;	// 8mm/s
//		else
//			vel = SWEEPTESTVEL*Ufactor;	//测用俣, 2mm下降 1.6cm/s
//	}
//	else	// 换刀上升速?
//			vel = SWEEPUPVEL*Ufactor;	// 上升 12cm/s
//	acc = 24000.0*Ufactor;	// 加速度, 240cm/ss
//	s2 = PrincipalDeepPPs;
//	if(bDown)	//  下落 前 30mm 处 降速度
//	{
//		F32 ds,vel1;
//		ds = FtoINT(4000.0*Ufactor);	// 40mm
//		PrincipalDeepPPs -= ds;
//		vel1 = 6000.0*Ufactor;	//  6cm/s
//		if(PrincipalDeepPPs > Absu)
//		{
//			nRet = SimultaneUpDown_A(PrincipalDeepPPs,MaoDeepPPs,vel1,acc,1);	// 力矩检测 的下落
//			if(nRet != SUCCEED)	return nRet;
//		}
//		nRet = SimultaneUpDown_A(s2,MaoDeepPPs,vel,acc,1); //SimultaneUpDown
//	}
//	else
//	{
//		nRet = SimultaneUpDown(s2,MaoDeepPPs,vel,acc);  // 抬起
//	}
//
//	return nRet;
//}

//int TestSweepBladeUpDown()	// 测试 力矩落刀用
//{
//	int nRet,nRet1;
//	nRet = AutoSweepBladeUpDown(1);  //test
//	nRet1 = AutoSweepBladeUpDown(0);	//test
//	if(nRet != SUCCEED) return nRet;
//	else				return nRet1;
//}

extern int SweepAlarm; 
extern U16 ExpandCmdRep;	// 外扩命令 回应 , 255 表示 无效
extern int socketUpDown(int bUp,int bWait); // 刀槽 抬起 / 落下 , 用 on 为抬起
extern void SendPCMillQueryCmd(int millindex); // 发送 铣刀 刺?询命令
int MillOn = 0;	// 铣刀开 , 提速用

//int WaitMillingStop_A(int millindex,int waitMs,int *err,int WaitOff) // 返回: 0--成功, 3-- ∠, b3--超时, 其它无意义. 自刀 庞? 手动 坏 皇用 , 等铣刀 关闭
//{
//	//int nRet;
//	int bOver;
//	int cnt,i;
//
//
////	*err = 5;
////	return SUCCEED;
//
//	//------ 2 进入 手动换状态, 毛刷上抬, 主轴下移 --------
//	*err = SUCCEED;	// EnterSweepBlade 用到 该 值
//	ExpandCmdRep = 255;	// 用于 查看 命令 是否成功
//	SendPCMillQueryCmd(millindex);	// 查询 铣刀 是否停止
//	cnt = waitMs/200;
//	m_bStop = 0;	// 取消 清 0
//	i = 0;
//	bOver = 1;	// 超时设 1
//	//-----------3. 等待 换刀完成 或取消 -------
//	do	//  等待 PC 提示  与 换刀完成
//	{
//		i++;
//		DELAY_US(200000);	// 100ms, 0.2s
//		if(ExpandCmdRep == 255)  // PC 未响应, 则继续 发送
//		{
//			if((i%5)== 4)	// 每 1s 发送 1 次
//			SendPCMillQueryCmd(millindex);	// 查询 铣刀
//		}
//		else  // 有回应
//		{
//			int revOpera = ((ExpandCmdRep & 0xFF00)>>8);	// 接收到的操作码
//			int errCode =  ((ExpandCmdRep & 0x00FF));		// 接收到的 出错码
//			if(revOpera == 19 )			// 查询 码
//			{
//
//				*err = errCode;	// 0 表 示铣刀在动, 5 表示 铣刀停,  其它 表示有故障
//				if(errCode != 0 && errCode != 5)	return  MILLINGERROR;	// 铣刀故障
//				else
//				{
//					int tarSta;
//					if(WaitOff)	tarSta = 5;					// 等待 停机
//					else		tarSta = 0;					// 等待 开机
//					if(errCode == tarSta)
//					{
//						if(tarSta)	// 停机
//							MillOn = 0;	// 铣刀停
//						return SUCCEED;	// 等待 成
//					}
//				}
//				bOver = 0;
//				ExpandCmdRep = 255;	// 未等到, 则等待 , 清除
//				//return SUCCEED;	// 返回成功
//			}
//			else // 非 本 次 应答
//				ExpandCmdRep = 255;	// 非 所需应答 , 清除
//		}
//
//		if(m_bStop)	// 被取消
//		{
//			m_bStop = 0;
//			return CANCEL;	//  取消 3
//		}
//
//	}while(i<cnt);	// 从此退出同样是调用 FinishSweepBlade 来实现的. 手动换刀状态
//	if(!bOver) return SUCCEED;	// 有应答 ,  不是想要的结果
//	return MILLCOMTIMEROVER;	//  铣刀 通信 超?
//}
//int WaitMillingStop(int millindex,int waitMs,int *err,int WaitOff) // 返回: 0--? 3-- 取消, b3--超时, 其它无意义. 自动换刀 才用, 手动 换刀 不使用 , 等铣刀 关闭
//{
//	int nRet;
//
//	printf("\n Cmd_9_19 ");
//	nRet = WaitMillingStop_A( millindex, waitMs,err, WaitOff);
//	printf(" Cmd_end ");
//	return nRet;
//}

//int DischargeBlade_A(int SocketIndex,int bLock,int *bFinish)	//bLock=0 卸 刀 / bLock=1 装刀 , SocketIndex 对应 刀槽号
//{
//	I32 Xpps,Ypps,xt,yt;
//	int nRet ;
//	F32 vel,acc;
//
//
//
//	//------- 确认铣刀 关闭 ---------
//	if(MillOn)	// 铣刀开 需确认 关闭
//	{
//		int BladeIndex,BladeNum,millindex,err;
//		if(CurrentSubIndex != 1) CurrentSubIndex = 0;
//		BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
//		BladeNum = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
//		if(BladeNum == MILLING1) 		millindex = 1; 	//1  milling1 485
//		else if(BladeNum == MILLING2) 	millindex = 2; 	//2  milling2 485
//		else if(BladeNum == MILLING3) 	millindex = 3; 	//3  milling3  口
//		else							millindex = 0;
//		nRet = WaitMillingStop(millindex,9000,&err,1);	// 返回 0, CANCEL=3, TIMEROVER=B3
//		if(nRet != SUCCEED)	return nRet; // 不成?
//		if(err == 0)		return MILLCANTSTOP;	// 铣刀未停
//		else if(err != 5)	return MILLINGERROR;	// 铣刀 出错
//	}
//
//	//------若 刀槽 未 升起 , 则 升起刀槽 0.5s --------
//	nRet = socketUpDown(1,1); // 1 表示 槽升? 能用于 BKM1
//	if(nRet != SUCCEED)	return nRet;  // 有 QUEUEOVER,SOCKETUNREACH,SOCKETUNCLOSED 等 3 种错误
//	if(bLock)	LockDrillSyn(0); // 要装刀 , 需 先 松开
//	FPGA_DELAY(200000);	// 等 0.2s
//
//	//------ 主?毛刷 同时 下降 到位, 与松 锁 气缸 为同一动作 ,  ---------
//	nRet = AutoSweepBladeUpDown(1);	// 主轴,毛刷 同时 下降
//	if(nRet != SUCCEED)	return nRet;
//	FPGA_DELAY(100000);	// 等 0.1s
//
//	//----- 松/ 紧 气 缸 (才做 刀具切换 记录, 报警 处理用 ) --------------
//	LockDrillSyn(bLock); // 松开 / 锁紧
//	FPGA_DELAY(1000000);	// 等 1s
//	*bFinish = 1;		//设置 动作 完成标志
//
//	//----- 主轴 毛刷 到顶 --------
//	nRet = AutoSweepBladeUpDown(0);	// 主轴,毛刷 同时 上升到 顶
//	if(nRet != SUCCEED)	return nRet;
//
//	return SUCCEED;
//}  //end DischargeBlade_A ( 自动换刀 )

//int ManualSweepBlade(int oldSocketIndex,int newSocketIndex,int funno) //funno: 0--卸? 1---手动装刀, 2---先卸刀,后装刀,3-- 完成换刀
//{
//	int nRet,bSendPC;
//	I32 Xpps,Ypps;
//	F32 xt,yt;
//
//
//	//----- 设 需 对刀 标志. 切割 前必须 自动 对刀 一次-------------------
//	bAutoHigh[CurrentSocketNo] = 1;		//设 需 对刀 标志. 切割 前必须 自动 对刀 一次
//
//	//-----------3. 等?换刀完成 ∠?-------
//	bSendPC = 1;
//	do	//  等待 PC 提示  与 换刀完成
//	{
//		DELAY_US(200000);	// 100ms, 0.2s
//		if(bSendPC)
//		{
//			if(ExpandCmdRep == 255)  // PC 未响应, 则继续 发送
//			{
//				ManSweepBladeToPC(funno,oldSocketIndex,newSocketIndex);  //通知 PC 先卸刀 再装刀
//				if(nRet != SUCCEED)	return nRet;	// 移动不成功
//			}
//			else  // 检测 是否被取消
//			{
//				int revOpera = ((ExpandCmdRep & 0xFF00)>>8);	// 接收到的操作码
//				//int errCode =  ((ExpandCmdRep & 0x00FF));		// 接收到的 出错码
//				if(revOpera == (13+funno) )			// 操作码相同
//				{
//					bSendPC = 0;	// 不再发送
//				}
//				else
//					ExpandCmdRep = 255;	// 非 所需应答 , 清除
//			}
//		}
//		if(m_bStop)	// 被取消
//		{
//			m_bStop = 0;
//			nRet = FinishSweepBlade(oldSocketIndex);	// 结束换刀 ,上升到顶, PC 响应
//			if(nRet != SUCCEED)	return nRet;	// 移动不成功
//			nRet = CANCEL;
//			return nRet;
//		}
//
//	}while(dspstatus == MANUALSWEEPBLADE);	// 从此退出同样是调用 FinishSweepBlade 来实现的. 手动换刀状态
//
//
//	return nRet;
//}

	



extern int WashIOOpenClose(int bOn); // 清洗 刀头 开/关


//int MillWashFun(int *bfinish)
//{
//	int nRet,nRet1;
//	nRet = MillWashFun_A(bfinish);	// 铣刀清先
//	nRet1 = WashIOOpenClose(0);		// 关 吹气
//	if(nRet1 != SUCCEED)	return nRet1;
//	return 	nRet;
//
//}

//int ManualDischargeBlade(int oldSocketIndex,int newSocketIndex)	//在切割中,  手动 卸 刀 , SocketIndex 对应 刀槽号 , pFinish 表示动作 完成
//{
//	int nRet;
//	printf("\n Manual discharge blade!");	// 手动   卸刀
//	nRet = ManualSweepBlade(oldSocketIndex,newSocketIndex,0);	// 手动 卸刀
//	return nRet;
//}

//int ManualUploadBlade(int oldSocketIndex,int newSocketIndex)	//在切割中,  手动 装 刀 , SocketIndex 杂?刀槽号 , pFinish 表示动作 完成
//{
//	int nRet;
//	printf("\n Manual upload blade!");	// 手动   装刀
//	nRet = ManualSweepBlade(oldSocketIndex,newSocketIndex,1);	// 手 装刀
//	return nRet;
//}

//int ManualDischargeAndUploadBlade(int oldSocketIndex,int newSocketIndex)	// 在切割,  手动 卸刀 装刀
//{
//	int nRet ;
//	printf("\n Manual discharge and upload blade!");	// 手动  卸刀 再 装刀
//	nRet = ManualSweepBlade(oldSocketIndex,newSocketIndex,2);	// 手动 兜?再 装刀
//	return nRet;
//}
//
//int DischargeBlade(int SocketIndex,int *pFinish)	// 卸 刀 , SocketIndex 对应 刀槽号 , pFinish 硎径?完成
//{
//	int nRet;
//	//int bbk = dspstatus;
//
//	printf("\n Auto discharge blade!");	// 手动   暗?
//	//dspstatus = AUTOSWEEPBLADE;	// 自动换刀状态
//	nRet = DischargeBlade_A(SocketIndex,0,pFinish);	// 卸 刀
//
//	//dspstatus = bbk;	// 恢复 状态
//	return nRet;
//
//}
//
//int UpLoadBlade(int SocketIndex,int *pFinish)	// 装刀, SocketIndex 对应 刀酆?
//{
//	int nRet;
//	//int bbk = dspstatus;
//
//	//dspstatus = AUTOSWEEPBLADE;	// 自动换刀状?
//	//#warn "未完成"
//	printf("\n Auto upload blade!");	// 手动   装刀
//	nRet = DischargeBlade_A(SocketIndex,1,pFinish);	//
//
//	//dspstatus = bbk;	// 恢复 状态
//	return nRet;
//}

//---------------------------------------
int FetchCurrentBladeID( void)	// 取  刀 片号
{
	return 0;
}
//int FetchCurrentBladeID( void)	// 取  刀 片号
//{
//	BladeID_Info CurrentBladeInfo;  // 刀槽信息
//
//	if(!GetCurrentBladeID(&CurrentBladeInfo))	//刀槽 找不到放的位置
//	{
//		if(!GetCurrentBladeID_Manual(&CurrentBladeInfo))   // 在 虚拟 刀槽 找 记录 , 成功取得当前 刀片号 , 刀片号相不换
//		{
//			return 0;	// 找不到 刀片 ID , 返回 0
//		}
//	}
//
//	return CurrentBladeInfo.BladeID;	// 返回 刀片 ID
//}
extern int FunCode;
extern 	int bNeedPhotoChk;  // 需光电检测
extern int IsIOCtr(int PenSocket,int SubIndex);  //电机控制  GetCtrModel_A, 取电机控制

int CuttingAdjustHigh(void)	// 切割过程中的 自动 对刀 DSPCUTTING
{
	return SUCCEED;
}

//{
//	int bbk,stat;
//	int nRet;
//
//
//	//----- 对刀 判断 -------
//	if(IsIOCtr(CurrentSocketNo,CurrentSubIndex))	// IO 制? 欢缘?
//	{
//		ShowMessageA("UnAuto High,Ignor");
//		return SUCCEED;
//	}
//	if(CurrentSocketNo < 0 || CurrentSocketNo > 3) // 非 刀 具 工 具 头  不 能 对 刀
//	{
//		ShowMessageA("Not Blade Socket");
//		return SUCCEED;
//	}
//	//------ 有无 自动 功能---------
//	if(!bEnAutoHighFun) //无对刀功能
//	{
//		ShowMessageA("No AutoHigh,Ignor");
//		return  NOAUTOHIGHFUNCTION;			// 无自动对刀功能 , 胧侄?对刀
//	}
//	//--------- 自动 对刀 ------------
//	bbk = FunCode;  // 保存 出错码用
//	stat = dspstatus;
//
//	FunCode = AUTOADJUSTKNIFE;	// 自动对刀
//	dspstatus = AUTOADJUSTHIGH;	// 自动 对刀 状态
//	bNeedPhotoChk = 0; // 切割 时不检测 自动对刀器, 清除对刀 器 检测
//	nRet = AutoHighAdjust();
//
//	//----- 恢复状态 --------------
//	FunCode = bbk;
//	dspstatus = stat;
//
//	//------- 宄鼻?切割 断点 --------
//	ClrPausePoint();	// 清除当前断点 , 保存为 当前 的绝对位置
//
//	//----------------------------------
//	return nRet;
//}

//int AutoSweepBlade_pM(kMotionCode *pM)	// 只对当前刀座,   自动换刀片 , , 则转手动
//{
//kk
//}


//-------- 自动换刀 ----------
#define ALLMANUALSWEEP 27
int AutoSweepBlade(int BladeID,F32 *pStep)	//HpglLine *plines 只对当前刀座,   自动换刀片 , , 则转手动
{
	return SUCCEED;
}


int AutoSweepMill(kMotionCode *pM)	//HpglLine *plines 只对当前刀座,   自动换刀片 , , 则转手动
{
	return AutoSweepBlade(pM->x0,&pM->y0); // x0 --bladeid, y0--step
}


static void File_DELAY(F32 tms) // 文件等待时间
{
	int i,cnt;
	I32 Tus;
	F32 tus = fabs(tms)*1000.0; // ms-->us
	i = tus/100000.0; // 0.1S
	if(i>100)	{i=100; Tus=10000000;}	// 最大 10s
	else		Tus = tus;

	printf("\n File Delay "); printf2B((tms/100),DECFORMAT); printf("*100ms"); // 显示延迟多久
	if(Tus <= 100000.0)	FPGA_DELAY(Tus);	// 小于 0.1s,  到 FPGA 执行
	else  // 长时间 等待 则 清队列 后执行, 保持 响应的即时性
	{
		I32 ttus = Tus%100000; // 0.1S
		FPGA_DELAY(ttus);	// us
		if(m_Pause) return;
		for(cnt = 0;cnt < i;cnt++)
		{
			FPGA_DELAY(100000);	// 0.1S
			if(m_Pause) break; // 暂停或取消
		}
	}
	return;
}

int pump_delay(kMotionCode *pM)  //HpglLine *pline  开/关,  程序延迟 子程序
{
	F32 fcmdorTime;
	int bOpen;

	fcmdorTime = pM->xe;
	bOpen = pM->ye;
	if(fcmdorTime == 2.0)	//气泵
	{
		switch(bOpen)
		{
			case 0: FilePumpControl(PENOFF); break;	// 关 气泵
			case 1: FilePumpControl(PENON); break;	// 关 气泵
			case 2: FanCuiOn(PENOFF); break;	// 关 反吹
			case 3: FanCuiOn(PENON); break;	// 开 反 吹
			default:
				break;
		}
	}
	else	// 运动队列 延?ms , 最长 10s
	{
		File_DELAY(fcmdorTime);	// 文件 等待 队列 时间
	}
	return SUCCEED;
}

int TiDu_PwrLimitbyVel(F32 vmaxpps,TiDuVar_Pwr *pTiDu)
{
	F32 vmax = MINVEL;
	int bChg = 0;

	//ESTOP0;

	vmax = max(vmaxpps,MINVEL);

	if((*pTiDu).maxVel != vmax)  bChg = 1;
	else						 bChg = 0;
	(*pTiDu).maxVel = vmax;
	//ESTOP0;
	return bChg;
}

extern U32 CutTimesCount ;
int bReadLogicData = 0;
extern void TransJianShuSet(int VelClass); // 送料 减速调整
extern int StartLogAnalyzer(); // 启动逻辑分析仪
//extern int ClrTranslatePls(int ); //清除振镜 送料脉冲
extern int ClrFPGAWaitStartFlag(int Syn); // 先 清除 FPGA的 WaitStart 标志 及 振镜中 的 送料 长度值。 返回 SUCCEED,QUEUEOVER
extern StartCmd CutCmdBlock;
extern int DotLaserShot(kMotionCode *pM); // 激光出光 timeus
int bWaitPCforFileLoop = 0;
int HpglFuncExecute(kMotionCode *pM) // Hpgl 功能函数执行
{
	int nRet = SUCCEED;
	//I32 len;

	switch(pM->LineType )
	{

	case 	WAITFORTRIGGER_WD: // 清除送料脉冲, 不等待
	{
		int bClrpls = pM->ye;
		if(bClrpls) { // 需清除 送料脉冲 , 不能是 硬件触发
			if(CutCmdBlock.CmdMode == 2)   bClrpls = 0; //文件命令 是  等射标  则 不需要 清 0
		}
		//if(!IsFlyCutOn() ) break; //退出 ，

		nRet = ClrFPGAWaitStartFlag(bClrpls); //0x09 是否清 0 同步, 先 清除 FPGA的 WaitStart 标志 及 振镜中 的 送料 长度值。 返回 SUCCEED,QUEUEOVER

		break;
	}

	//case	 POSITIONANDPOWER_PH 		  // 位置、功率 （扫描线中功率变化，非单一命令）
	case	 WAITFORTRIGGER_WF:			  // 等待信号触发
		LaserOnOff(0); // 先关激光
		nRet = WaitForSign(1,pM->xe);	  //1--表示软件等待， 等待 xe pps
		//------ 降 送料 速度 -----
		if(nRet == SUCCEED) { //
			if( KorymodemStart )   TransJianShuSet(5); // 还 在 接 收//5 表示 由 文件长度 决定 送料速度
		}
		break;
	case  WAITFORTRIGGER_WH:  // 等待信号触发 (FPGA队列）
		LaserOnOff(0); // 先关激光
		nRet = WaitForSign(0,0);  // 0x0E, 等射标 信号, 飞行切割 模式未开启则 忽略，无等待。
		//------ 降 送料 速度 -----
		if(nRet == SUCCEED) { //
			if( KorymodemStart )   TransJianShuSet(5); // 还 在 接 收 //5 表示 由 文件长度 决定 送料速度
		}
		break;

//	case  WAITFORTRIGGER_WSF:  // 文件循环起始点
//
//		break;

	case  WAITFORTRIGGER_WSH:  // 文件循环终点，等待触发
	{
		int filetimes = pM->r;
		LaserOnOff(0); // 先关激光

		//--------- 等待 条件 触发 -----------------
		nRet = WaitForFileSign(pM->xe,pM->ye);

		//------ 判断 是否 文件 循环 继续 -------------
		if(nRet == SUCCEED) {
			CutTimesCount++; // 统计加 1
			if(FileTimes) { // 文件循环 未结束
				FileTimes--;
				if(!m_bStop) ResumeFileloopPoint(); //SaveFileloopPoint 恢复指针// 未取消 m_bStop
				else		 FileTimes = 0; // 取消则  文件循环次数清0
			}
		}
		//------ 启动 解码 继续 ---------
		bWaitPCforFileLoop = 0; //F_WSH 继续解码用， 清除 等待标志，文件解码 继续

	}
		break;

	case LASERMODESET_LM	:		  // 激光出光模式设定 （命令+参数）
	{
		int mode = pM->xe;
		int bDot,bFixmode;
		if(mode > 2)  mode = 2;
		m_Para.ExpandPara[12] = mode;  // LMx;  LM 为“激光模式设定”命令字，x为模式值：0—变功率模式，1---恒功率，2—扫描模式。
		// 设置 模式， 功率 与频率
		bDot = bFixmode = 0;
		if(m_Para.ExpandPara[12] == 2)  	{ bDot = 1; } // 2—扫描模式， 由 0x11 命令 作用
		else if(m_Para.ExpandPara[12] == 1) { bFixmode = 1; } // MODE==1 恒功率
		//ESTOP0;
		TiDu_Pwr.bDot = bDot;  // 激光 扫描模式
		TiDu_Pwr.bFixmode = bFixmode;
		laserPara.bDotPwr = bDot; //// 激光 扫描模式
		laserPara.bFixPower = bFixmode;
		//ESTOP0;
		if(bFixmode)	nRet = SetLaserPower_byTiDu(1); // 写 FPGA 设置激光出光轴功率 与频率  参数, bDot 表示点扫描模式，写入 laserPara.bDotPwr 中
		if(bDot)   // 激光 扫描模式 时  需 匀速 运动
		{
			TiDu_Vt.EndDistance = TiDu_Vt.StartDistance = 0.0;
			TiDu_Vt.bYun = 1; // 匀速
		}
		break;
	}
	case POWERRAMP_PR		:		  // 功率梯度 （激光功率参数）
	{
//		//I32 maxVel = pM->xe; // 最大速度 pps
//		I16 minPwr = pM->ye; // 百分比. 最小出光功率
//
//		//if(maxVel > 1000000.0)  maxVel = 1000000.0; // 最大 1M ， 30m/s
//		//ESTOP0;
//		if(minPwr < 0)  minPwr = 0;
//		if(minPwr > 100) minPwr = 100;
//		//m_Para.ExpandPara[14] = minPwr;  // 写入 最小功率

		nRet = SetLaserPower_byTiDu(1); // 已写入 TiDu_Pwr中, 不需要重复写入。 写 FPGA 设置激光出光轴功率 与频率  参数, bDot 表示点扫描模式
		break;
	}

	case	SETPOWERANDFREQUENCY_PW:  	  // 功率、频率 2 （命令 + 参数）
	{
		int bChg = 0;
		I32 maxPwr = pM->xe; // 千分比
		I32 laserfx = pM->ye; // 频率
		F32 maxVel = pM->r;	// 速度
		F32 minfx = 400;
		if(maxPwr > 1000)  	maxPwr = 1000; // 千分比
		if(maxPwr < 10)  	maxPwr = 10;

		if(m_Para.ExpandPara[42] == 1)  minfx = 1000; // 光纤
		if(laserfx < minfx)  	laserfx = minfx;

		m_Para.ExpandPara[10] = ((maxPwr >> 8)&0x0FF);	// 最大功率千分比
		m_Para.ExpandPara[11] = ((maxPwr >> 0)&0x0FF);

		if(m_Para.ExpandPara[42] == 1)	{
			if(laserfx > 3900000)  laserfx = 3900000; // 4Mhz
			laserfx /=  60;  // 60hz
		}else{
			if(laserfx > 98000)  laserfx = 98000; // 100khz
			laserfx /= 3; // unit: 3hz
		}
		m_Para.ExpandPara[16] = ((laserfx >> 8)&0x0FF);	// 激光频率
		m_Para.ExpandPara[17] = ((laserfx >> 0)&0x0FF);


		bChg = SetTiDu_Pwr_fxhz(pM->ye,maxPwr, &TiDu_Pwr);  // 频率写在梯度中。 Hpglpos.centerx--功率千分比,Hpglpos.centery--频率, 设置 laser 频率，出光 最大千分比
		if(bChg)	nRet = SetLaserPower_byTiDu(1); 		//fx频率在此写入FPGA。 TiDu_Pwr 已设置，不需重复写入。 写 FPGA 设置激光出光轴功率 与频率  参数, bDot 表示点扫描模式
		break;
	}
	case 	SETVELOCITY_VSA		:		  // 线中速度设置 ， 非FPGA （运动） // 根据新速度 重算 激光跟随值
	{
		I32 maxVel = pM->xe; // 速度
		int bChg;

		bChg 	= TiDu_PwrLimitbyVel(maxVel,&TiDu_Pwr); // 设置激光出光 速度限止，TiDu_Pwr.maxVel在此修改
		 if(bChg)	nRet = SetLaserPower_byTiDu(1); //// 暂时 封闭， 写 FPGA 设置激光出光轴功率 与频率  参数, bDot 表示点扫描模式
		break;
	}

	case DELAYCONNER_PY		:		  // 转角延迟	（命令+参数）
	{
		I32 delayus = pM->xe; //  //UNITS:US 返回 无符号数  CombinDataInt
		if(delayus > 10000000)  delayus = 10000000; // 10s
		if(delayus < 0)  delayus = 0L;
		m_Para.ExpandPara[32] = ((delayus >> 16)& 0x0FF);
		m_Para.ExpandPara[33] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[34] = ((delayus >> 0)& 0x0FF);
		//FPGA_DELAY(delayus);	// 不需要 等待， 有拐角时再 延迟
		break;
	}
	//case SCANX_SCX			:			// X行扫描指令，前面紧跟PH指令 （运动+功率）
	//case SCANX_SCY			:			// Y行扫描指令，前面紧跟PH指令  （运动+功率）
	case MARKDELAY_MK		:		  // 标刻延迟  （命令+参数）
	{
		I32 delayus = pM->xe; //  //UNITS:US 返回 无符号数  CombinDataInt
		if(delayus > 10000000)  delayus = 10000000; // 10s
		if(delayus < 0)  delayus = 0L;
		m_Para.ExpandPara[29] = ((delayus >> 16)& 0x0FF);
		m_Para.ExpandPara[30] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[31] = ((delayus >> 0)& 0x0FF);
		FPGA_DELAY(delayus);	// 等待
		break;
	}
	case KEEPDELAY_KT		:		  // 保持延迟 （单纯 命令）
	{
		I32 delayus = pM->xe; //  //UNITS:US 返回 无符号数  CombinDataInt
		if(delayus > 10000000)  delayus = 10000000; // 10s
		if(delayus < 0)  delayus = 0L;
		FPGA_DELAY(delayus);	// 等待
		break;
	}
	case JUMPDELAY_JM		:		  // 空走（跳转）延迟 （命令+参数）
	{
		I32 delayus = pM->xe; //  //UNITS:US 返回 无符号数  CombinDataInt
		if(delayus > 10000000)  delayus = 10000000; // 10s
		if(delayus < 0)  delayus = 0L;
		m_Para.ExpandPara[7] = ((delayus >> 16)& 0x0FF);
		m_Para.ExpandPara[8] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[9] = ((delayus >> 0)& 0x0FF);
		//FPGA_DELAY(delayus);	// 不需要， PU 时 再延迟
		break;
	}
	case STARTINSIDELOGANALYZER: //启动 内置逻辑分析仪
		WaitQueueEmpty(1000000L);  //
		DELAY_US(10000); // Wait 10ms
		StartLogAnalyzer(); // 启动逻辑分析仪
		bReadLogicData = 1; // 切换完成后  需要读取   SetSem_Flg

		break;
	case LASERONDELAY_LI	:		  // 激光条件出光延迟 1（命令+参数）
	case LASERONDELAY_LS	:		  // 激光出光延迟 1（命令+参数）
	{
		I32 delayus = pM->xe ; // ; //UNITS:US 返回 无符号数  CombinDataInt
		//freshLaserPara(); //防止抖动  debug
		delayus = labs(delayus);
		if(delayus > 0x800000 )  delayus = 0x7FFFFF;
		if(pM->xe < 0)  delayus |= 0x800000; // 加负号
		m_Para.ExpandPara[35] = ((delayus >> 16)& 0x0FF);  // 最高位符号位， 有正负区分
		m_Para.ExpandPara[36] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[37] = ((delayus >> 0)& 0x0FF);
		if(pM->LineType == LASERONDELAY_LS){  // 立即执行
			ESTOP0;
			nRet = LaserOnOff(1);   // 开激光并延迟
			bLaserDelayOn = 0; 	// 激光 延迟开启 标志清0
		}else{
			ESTOP0;
			bLaserDelayOn = 1; 	// 激光 延迟开启 标志置 1
		}
		break;
	}
	case LASEROFFDELAY_LF	:		 // 激光关光延迟 （命令+参数）
	{
		I32 delayus = pM->xe ; // ; //UNITS:US 返回 无符号数  CombinDataInt
		delayus = labs(delayus);
		if(delayus > 0x800000 )  delayus = 0x7FFFFF;
		m_Para.ExpandPara[38] = ((delayus >> 16)& 0x0FF); //激光关光延迟
		m_Para.ExpandPara[39] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[40] = ((delayus >> 0)& 0x0FF);
		nRet = LaserOnOff(0);   // 关激光并延迟
		break;
	}
	case  SPMOVETO: 	// 空走到
	{
		F32 xe = pM->xe + OffsetX;
		F32 ye = pM->ye + OffsetY;
		//------------距离 计算  -------无相对座标 OffsetX，OffsetY------------------------
		F32 dx = (I32)xe - Absx ; //pM->x0;
		F32 dy = (I32)ye - Absy ; //pM->y0;
		F32 dz = 0.0;
		//-------- 无 范围检测 , 无 Dz---------------
		SetLaserScanPwr(0); // 设置 激光扫描 功率 0 ， laserPwr 100分比。 不写 FPGA

		LineMoveTo6_TiDu(dx,dy,dz,0.0,0.0,0.0,&TiDu_Vt_E,TACCMODE,ENABLEPAUSE); //pM->accSiglePathMove 非文件  到位 NOPAUSE,//含 速度 Vt, acc 检测 与限止

		//------ 跳转后延迟 -----------
		{
			U32 delayus = CombinData(&m_Para.ExpandPara[7],3); // 返回 无符号数   CombinData24(&m_Para.ExpandPara[7]);
			if(delayus != 0L) {
				//ESTOP0;
				FPGA_DELAY(delayus);	// 等待
			}
		}

		break;
	}
	//case WAITDISTANCE_WD	:		  // 设置等待长度 （参数）
	//case VELOCITYRAMP_VR	:		  // 速度梯度 （运动参数）


	case PBPUMPDELAY: //开气泵延迟
		nRet = pump_delay(pM);
		break;
	case LASERDOTSHOT: // 激光点射
		nRet = DotLaserShot(pM);
		break;
	default:
		break;
	}

	return nRet;
}


int PBrep_pump_delay(HpglLine *pline) //
{
	int nRet = SUCCEED;
	kMotionCode md;

	md.xe = pline->centerx;	// 命令 或 延迟时间. 2.0为开关气泵命令
	md.ye = pline->centery; // 开/ 关
	nRet = ExecuteHpglFunc(PBPUMPDELAY,&md);	//只返回 SUCCEED 插入指令 并执行, 0 表示 不需额外参数

	return nRet;
}



void Cmd_Execute(int cmd,I32 data,I32 data2,I32 data3)
{
	kMotionCode md;

	md.xe = data;	// 参数1
	md.ye = data2; // 参数2
	md.r  = data3;
	ExecuteHpglFunc(cmd,&md);	//只返回 SUCCEED 插入指令 并执行, 0 表示 不需额外参数

}



int TransMaterial(I32 AbsX,I32 distance,F32 Maxvel,F32 tms,int nCmd)
{
	int nRet = SUCCEED;
//	if(IsMotorTransMaterials && MachineModel == GLK_MACHINE)	// GLK 电  过 窗 已 有 功 能
//		nRet = TransMaterial_Motor(AbsX,distance,Maxvel,tms,nCmd);	// GLK 专用.  , 0.3m, 3s 压料
//	else
//		nRet = TransMaterial_Drag(AbsX,distance,Maxvel,tms,nCmd);	//送料 , 0.3m, 3s 压料
//	if(nRet != SUCCEED)
//	{
////		repeatcutable=0;	// 不 能 重 切
//		bResetOffset = 1;	// 数 据 已 破 坏
//	}
	return nRet;		
}

//
//----------------------------------------------------------------------
//extern int bEnMutex_Pause;
extern int CardModel;
//extern int Mutex_Pause,bMutexPauseLock;
extern 	HpglLine F_PFPos;	// 刀眼座标

F32 GetLineDirection(F32 x0,F32 y0,F32 xe,F32 ye)
{
	F32 px,py,sxy;
	F32 anglet = 0.0;
	px = xe- x0 ;
	py = ye - y0 ;
	if(px != 0.0 || py != 0.0) 		anglet = GetCutDirectionA(px,py,&sxy);  //弧度 if px,py==0 then error
	return anglet;
}

//计算直线(或弧线)目标角
F32 GetTargetAngle_A(pHpglLine pline,F32 *psxy) //计算直线(或弧线) 目标角
{
	float anglet,anglet1,anglet2;
	F32  px,py,sxy;


//----------不会返 -------------------
	if(psxy == 0L) psxy = &sxy;
	*psxy = 0.0;
	anglet = pline->anglet;
	switch(pline->nCommandID)
	{
		case F_PU:	//PU	
		case F_PD:
		case F_PH:
			px = pline->Pos.LxPos - pline->lastPos.LxPos ;
			py = pline->Pos.LyPos - pline->lastPos.LyPos ;
			if(px == 0.0 && py == 0.0) 	anglet = pline->angle0;	//同
			else						anglet = GetCutDirectionA(px,py,psxy);  //弧度 if px,py==0 then error
			break;
							
		case F_AA:			// 计算 角 圆弧
			px = pline->lastPos.LxPos - pline->centerx;  // 皆残牡木嗬 ,r
			py = pline->lastPos.LyPos - pline->centery;
			if(px == 0.0 && py == 0.0) 	anglet = pline->angle0;	//同一
			else						anglet = GetCutDirectionA(px,py,psxy);  // 法线角 弧  if px,py==0 then error
			*psxy = *psxy * fabs(pline->angle);	// 弧长
			if(pline->angle > 0.0) anglet += PI/2.0;	//切线? 起始角 向量
			else				   anglet -= PI/2.0;
			pline->Arcangle0 = anglet;	// 起始点 切线方向
			//目标
			anglet = pline->Arcangle0 + pline->angle; // 终止角
			
			break;
		case F_CI:	//
			if(pline->r >= 0.0)	anglet = CIRCLEANGLE0 + PI/2.0;	// 切 线 角
			else				anglet = CIRCLEANGLE0 - PI/2.0;
			pline->Arcangle0 = anglet;
			if(pline->r >= 0.0)	pline->angle = (2.0*PI);
			else	  			pline->angle = -(2.0*PI);
			pline->r = fabs(pline->r);	//化为正
			anglet += pline->angle;
			pline->arcs = 2.0*PI* (pline->r);	// 周?, 在此计算, 非 圆  ?计 算
			*psxy = pline->arcs;	// 弧长
			break;
		default:
			return pline->angle0;
	}
	pline->anglet = anglet;
	return anglet;
}

//计算直线(或弧线)目标角
F32 GetTargetAngle(int datatype,pHpglLine pline,F32 *sxy)
{
	float anglet; //anglet1,anglet2;
	//F32  px,py;

	*sxy = 0.0;
	anglet = pline->anglet;
	switch(datatype)
	{
	case ENDCODE:
		return pline->anglet;
	case F_SINGLECOMMAND:	//SP,SC,IP,DT,FL,PB,VS,ZS,ZP,AS,PW,UC,UA带座标点
		return pline->anglet;
	//-----------------------------
	case F_MUTIPLCOMMAND:  //PU,PD,AA,CI
		anglet = GetTargetAngle_A(pline,sxy);		
		return anglet;
	default:
		return pline->anglet;

	}
	//pline->anglet = anglet;
	//return anglet;
}

F32 GetChangeAngle_A(F32 angle0,F32 anglet) // 
{
	F32 angle = angle0 - anglet;
	angle = GetMindtangle(angle);
	return fabs(angle);
}

//--------------取上下两点方向变化角---------------
//调用前需确定已调用 GetTargetAngle, 否则出错
F32 GetChangeAngle(pHpglLine pline,int lastCMDID) // PU,PD,AA,CI  已减误差值. 计算变化角,  刀眼取  ?angletx, 判断是否抬刀
{
	F32 angle,errAngle;

	errAngle = 0.0;
	switch(pline->nCommandID)
	{
		case F_PU:	//PU	
			if(pline->arcs < 5.0) { angle = 0.0; break; }  // 小于 5.0 的 不计算 角度
		case F_PD:
		case F_PH:
			if(pline->arcs < 4.9) 	{  pline->arcs = 5.0;}
			angle = pline->anglet - pline->angle0;
			errAngle = 1.0/pline->arcs;
			break;
		case F_AA:			//计算变化角, 圆弧
			angle = pline->Arcangle0 - pline->angle0;
			if(pline->arcs < 4.9) 	{ ESTOP0; pline->arcs = 5.0;}
			errAngle = 1.0/pline->arcs;
			break;
		case F_CI:
			angle = pline->angle; // 变化角 为 圆心角。  PI*2.0;
			//if(pline->r < 0.0)  angle = -angle;
			//if(pline->arcs < 4.9) 	{ ESTOP0; pline->arcs = 5.0;}
			//errAngle = 0.01; //1.0/pline->arcs;
			return angle; //break;
	   // case F_PH:// 返回 变化 为 0
		default:
			angle = 0.0;
	}
	angle = fabs(angle);
	if(angle > errAngle) 	angle -= errAngle;
	else					angle = 0.0;
	angle = fabs(GetMindtangle(angle));

	return angle;  //夹角值,一定为正
}



//F32 nfactor = 4.0; // 0.1mm
F32 GetMaxAppandAngle(pHpglLine pline,int lastCMDID)  // 取最大的 可合并角
{
	F32 angle;
	
	F32 maxangle = 0.33;	// 19.08度

	// 以 1.5mm 长, 0.1mm 误差 合并

	angle = 6.0/(pline->arcs);  // nfactor/(pline->arcs);  // 误差 0.075mm 时的角度误差
	if(angle > maxangle)	angle = maxangle;	//取小值

	switch(pline->nCommandID)
	{
		case F_PU:	//PU	
		case F_CI:
			angle = 0.0;	//angletx;
			break;
		default:
			break;
	}
	return angle;  // 一定为正
}


//加入机型选择
//----------------------------
//取对应线型抬刀角
//根据刀座,笔号确定抬刀?
//未完成
//F32 GetHpglBladeUpAngle(pHpglLine pline)
//{
//	return 30.0/180.0*PI;
//}

//  
F32 GetUpAngle(int spx)
{
	//return 30.0/180.0*PI;
	//int socketno;
	int bladeindex;
	float UpAngle;

	bladeindex = GetBladeIndex(spx); //   m_Para.DesignPara.Socket_Info[socketno].BladeIndex[0];
	UpAngle = m_Para.DesignPara.Blade_Info[bladeindex].UpAngle; // 度
	UpAngle *= (PI/180.0);	// zFactor;	//change to arcs 弧度
	return UpAngle;

}

//save hpglpos to pauseHpglPos
//void InsertHpglLine(pHpglLine pglpos)	//保存
//{
//   PauseHpglPos = *pglpos;
//   PauseSaveDebug();	//存线
//}

void GetMaxXY(F32 * X,F32 * Y)  // units: pps 
{
	F32 maxx,maxy;
	maxx = PlotLength + 400;	//扩大4mm
	maxy = PlotWidth + 400;		//扩大4mm
	maxx /= 100;	//units: mm
	maxy /= 100;
	maxx /= Precision;	//units: pps
	maxy /= Precision;	

	//if(BKM3_MACHINE )  // BKM 超 范 围
	//{
	//	if(bLianDong)
	//	{
	//		maxy -= HeadCoor.HeadOffsetYpps; // 减相对量
	//	}
	//	else if(GetBKM_HeadNum() == 1)	// 第1 托 板 工作 , 以 托 板 2 为边界
	//	{
	//		if(maxy > HeadCoor.Head2YCoor)
	//			maxy = HeadCoor.Head2YCoor;
	//	}
	//}
	*X = FtoINT(maxx);
	*Y = FtoINT(maxy);
}

void GetMinXY(F32 * X,F32 * Y)  // units: pps 
{
	F32 minx,miny;

	minx = MINABSX/Precision;
	miny = MINABSY/Precision;

	*X = FtoINT(minx);
	*Y = FtoINT(miny);
}
void GetRangeY(F32 *pmax,F32 * pmin)
{
	*pmax = (PlotWidth + 400)/100/Precision;		//扩大4mm
	*pmin = MINABSY/Precision;
}
void GetRangeX(F32 *pmax,F32 * pmin)
{
	*pmax = (PlotLength + 400)/100/Precision;		//扩大4mm
	*pmin = MINABSX/Precision;
}


//--------------------------------------------------
//X,Y  units:0.01mm
//是 否 超 出 切 割 范 围
// X,Y为需走的距离,相对嗬?

int CutRangeOverChk_Offset(I32 X,I32 Y,int bAll) //  bAll 表全范围, 以 机 头 点 为 相 对 原 点(绝对原点) , X,Y units:0.01mm
{
	return SUCCEED;
}


//-----pps compare------------------
int CutOverChk(F32 x,F32 y,F32 offsetx)  // x,y为相对量。  x,y 移动量,  pps , x,y 需移动距离 pps
{
	//float maxx,maxy;
	//float minx,miny;
	F32 galvoX,galvoY;

	//return FALSE;
	//-----------------------------
	x += Absx; //将边走边裁 X座标 absx 转换为 裁床的实际 位置值
	y += Absy;
	//GetMaxXY(&maxx,&maxy); //pps
	//maxx += offsetx;
	//maxx = ConvertMachineRangeToAbsx(maxx); // 将 X 范围 转换为 边走边裁的 Absx值
	//GetMinXY(&minx,&miny); //pps
	//minx += offsetx;
	galvoX = x + XHomePos;
	galvoY = y + YHomePos;
	if(galvoX < 0.0 || galvoX > 65535 || galvoY < 0.0 || galvoY > 65535 )
	{
		ESTOP0;		// 仿真用
		return TRUE;
	}
	return FALSE;
}






//-----检测机头能否切?无机头可以切割 ----
int IsAbleToCut(int SPx) // 有机头, 需要检测次皇欠癯晒?, 无机?ň?
{
	int iReturn;
	bool bDir;

	iReturn = SUCCEED;
	if(IsThereHead())	// 有机头, 需要检测复位是否成?
	{
		iReturn = HeadAlarmCheck();
		if(iReturn != SUCCEED)	return iReturn;	// added by wuyj 2017.8.28
		bDir = GetbDir(SPx); //GetBladeSocketbDir(HeadGroupValue);	//取方
		if(bDir)
		{
			if(!bUreset || !bZreset || (iReturn != SUCCEED))	
			{
				iReturn = AllHigh_Rotate_Reset();	//会 判, 自 动 清 除 错 误, 复 位 所 有 机 头,  会 自 动  恢 复 当 前 机 头
			}
		}
	}
	else	//无机头不报警
	{
		if(!bUreset || !bZreset)
		{	
			iReturn = AllHigh_Rotate_Reset();	//会  , 会自动  恢复当前机?
			bUreset = TRUE;
			bZreset = TRUE;
		}
		if(iReturn != QUEUEOVER) iReturn = SUCCEED;	// ROTATERESETERROR;
	}
	return iReturn;
}


//--------------------------------------------------
void OffsetOrginSet()	//(long orgx,long orgy) // 设相对原点
{
		OffsetX = 0L;	//32768L; //orgx;	//Absx;	  //保存相对原点,刀笔舠p,
		OffsetY = 0L; 	//32768L; //orgy;	// Absy;
		if(OffsetX < 0l) OffsetX = 0l;
		if(OffsetY < 0l) OffsetY = 0l;
        OffsetOrginSave(0);	//保存相对原点到 EEPROM 中
}
//----------------------------------
I32 PNy_ControlBit = 0l; //PN 后 y的值 , 可用于控制 , 未定义
extern 	int ZGotoOrginZ(int bDir);  // 无方向时不会转动
extern StartCmd CutCmdBlock;

extern int IsFlyCutOn();//--------- 文 件 结 束 处 理 --------------------------------
int FileEndDeal(int bFilecheck)	//  处理Curve_pQ_v 数据, 抬刀 , 为下一次初始化, 文件结束处理,
{

	int nRet = SUCCEED;
	int cnt = abs(CutCmdBlock.times);
	CPU_SR_ALLOC();

	CurveDeal(&Curve_pQ_v,1);// 送入 本次路径运动，不成功 不 退出。
	//WaitPathFinish(); //等待 PathMotionEnCode退出 并 成功才 退出。  只能由 HpglEncode_TSK 调用，否则出错 。
//------------恢复 解码 缓存区, 恢复数据区 指针 ------------------------
	HPGL_Initialize(); // 恢复 解码 缓存区
	ResumFileSpace();	 //恢复数据区 指针
	printf(" Hpgl_Exit ");
	CutTimesCount++; // 统计加 1
	switch(CutCmdBlock.CmdMode )
	{
	case 0:  // 取消
		CutCmdBlock.times = 0;  // 直接 退出切割
		break; // 退出切割
	case 1: // 立即
		if(CutCmdBlock.times >= 1) CutCmdBlock.times-- ;
		if(CutCmdBlock.times == 0 ) {
			//ClrQueueFpgaCmd(); // WF  清除 队列型指令 使用 0x8b，0x8a 命令
			break; // 退出切割
		}
		else {
			//----- 等待 长度 ----------------
			printf(" Repeat ");
			return SUCCEED;	// 继续 再 切
		}
	case 2: // 等色标, 无限切割 ，  cnt 表示 等待色标 的次数
	{
		if(!IsFlyCutOn() ) break; //退出切割，

		//------- Wait Sign --cnt 色标次数 ----
		do{
			if(nRet == CANCEL || m_bStop) { ESTOP0; break;}  // 退出切割 退出切割， 取消则  结束 切割
			Cmd_Execute(WAITFORTRIGGER_WH,0,0,0); // 设置等待 射标。 清除送料脉冲
			if(cnt > 0)  cnt--;
		}while(cnt); // 等待足够 次数
		return SUCCEED; // 返回成功，继续切割

	}
	default:
		break; // 退出切割
	}
	WaitPathFinish(); //等待 PathMotionEnCode退出 并 成功才 退出。  只能由 HpglEncode_TSK 调用，否则出错 。
	//ClrQueueFpgaCmd(); // WF  清除 队列型指令 使用 0x8b，0x8a 命令
	return ENDCODE;  // 正常  退出切割

}

extern char endcc ;

I32 OrgOffsetX,OrgOffsetY;
 // 根据 Hpglpos 初始刀座 , 设置 抬刀角, 并化 pps 到 lastline 中
F32 SetHpglposSocketandUpangle(linePos * plastline,int *pErr) // 根据 Hpglpos 初始刀座 , 设置 抬刀角, 并化 pps 到 lastline 中
{
	int subindex;
	F32 UpAngle = (PI/180.0);	// zFactor;	//change to arcs 弧度
	*pErr = SUCCEED;  // 出错 码
	return UpAngle;
}
//{
//	int subindex;
//	*pErr = SUCCEED;  // 出错 码
//	GetSocketAndBlade(&Hpglpos,&subindex);	//计
//	if(CurrentSocketNo != Hpglpos.PenSocket || CurrentSubIndex != subindex )	//不 同 sp 与 socketno 不 统 一
//	{
//		*pErr = ChangeSocketBySpx(Hpglpos.SpNum);	//,机头未移动 换 刀 程 序, 已 考 虑 redlight (无
//	}
//	LinePosToPPs(&Hpglpos,plastline);	//change to pps	//---------------
//	// 笔 抬刀角度 200 度
//	return (GetUpAngle(Hpglpos.SpNum));	// Change sp, then change upangle, 取 抬 刀 角 ?
//
//}
	
extern int GetPenSocketAndDepth(int  SPx,float *pDepth,int *pBladeIndex,int *SubIndex);	// 对所有刀座, 含 pen,redlight,camera
F32 SetHpglposSocketandUpangle_A(int SPx,int *pErr) // 根据 sp 初始刀座 , 设置 抬刀角
{
	int bladeindex,subindex;
	F32 Depth;
	//  
	// 找到 刀具索引 号 到 pline->BladeIndex 及 刀座 主索  值 到 pline->PenSocket
	int socketno = GetPenSocketAndDepth(SPx,&Depth,&bladeindex,&subindex); // 返回 刀 主索引
//	if(CurrentSocketNo != socketno || CurrentSubIndex != subindex )	//?同 sp 与 socketno 不 统 一
//	{
//		*pErr = ChangeSocketBySpx(SPx);	//只变?机肺匆贫?换 刀 程 序, 已  虑 redlight (无
//	}
	// 笔 抬刀 200 度
	return (GetUpAngle(SPx));	// Change sp, then change upangle, 取 抬 刀 角 度
}	

//--------- 同步 等待 PC 响应 , 可以 取消 -------------
int bWaitPCSyn = 0;
int WaitPCSyn()	// 等待 PC 同步 bWaitPCSyn
{
	int nRet = SUCCEED;
	SetS_XBit(24,1);  // 设置 等待 同步标志
	do{
		DELAY_US(6000);	// 等 6ms
		if(m_bStop) { nRet = CANCEL; break; } // 取消
	}while(bWaitPCSyn);

	m_Pause = 0;	// 清除暂停 标志
	SetS_XBit(24,0);  // 设置 等待 同步标志
	return nRet;
}

//------------------------------------------------
F32 _50mmFile = 2000.0;	// 50mm
//extern int HpglEncodeCnt;
extern int lineAllcnt;  // 拆分后 点的预算值
extern int bNeedCoor;
//extern int BladeWidthfileCnt;
extern int GetFengXiangCnt(pHpglLine pline,F32 dtangle);
//extern F32 GetSpliteWidth(F32 *pErrorLen,int nUnits) ;
extern void SaveLastEndCoor(I32 x,I32 y,F32 anglet); // pps 保存上次末尾座标
extern int SetXY2_PositionA(long Xpos,long Ypos,long Zpos);	// 使用定位前，请先关闭 飞行切割模式，否则X轴位置不正常
extern int bRangeOver;

int preHpglEncode() // 暂停后再?需处理的变量. 解码前预处理
{
	linePos lastline;	//  将 Hpglpos 化为 pps 到 lastline
	int nRet;
	CPU_SR_ALLOC();
	//-------------------------------------------------
	m_Pause = FALSE; 	// 暂 停 标 志
	m_bStop = FALSE; Fun_Pause = 0;	// ?消
	HpglVel = 0.0; // 先清 0
	//------ 清除  超范围 标志 ---------
	DisableInterrupt;
	bRangeOver = 0; // 超范围 先清 0
	EnableInterrupt;
	ClrFpga_RangeOver(); // 清除 FPGA  超范围标志
	//------ 送料 速度  恢复正常  -----
	//TransJianShuSet(2); //2 表示 正常 送料速度

	//TiDu_Pwr.maxVel = MachineCutting_Vel;
	//TiDu_Vt.maxVel	= MachineCutting_Vel;
	//laserPara.vmaxpps = MachineCutting_Vel;  // 取 速度 值
	//---------- 移动座标到 0 点  -------------
	//SetXY2_PositionA(0,0,0); // 移动座标到 0 点
	//------- lastTailPos 尾点与当前座标一致 --------
	SaveLastEndCoor(Absx,Absy,Absz); // lastTailPos 尾点与当前座标一致

	//------抬刀角 . 根据 Hpglpos 切换刀座, 将 Hpglpos 化为 pps 到 lastline, 返 回 抬 刀 角---- 暂 停 时 的 线 段 已 处 理 完 毕 ---------------------
//	OrgOffsetX = Absx;	// 相对原点用
//	OrgOffsetY = Absy;
	UPAngle = SetHpglposSocketandUpangle(&lastline,&nRet); // 根据 Hpglpos 初 , 设置 抬刀角, 并化 pps 到 lastline 中
	if(nRet != SUCCEED)	return nRet;

	return SUCCEED;
}

extern U16 GetBitValues(const U32 *ucWord,int bitno,int cnt); // 0<=bitno< 31, 1<= cnt <8
int GetPL_Funno(U32 PL_Y_val)
{
	U32 HpglPLY = PL_Y_val;
	int funno = GetBitValues(&HpglPLY,28,4); // bit28~bit31 4 位
	return funno;
}

//自动解码HPGL文(自动切割线程调用)
//1. 调用此程序前需完成暂停时未完成氖  据
//2. 调用 : 	m_Pause=FALSE---暂停标志,m_bStop = FALSE---取消,否则不工作
//3. 调用前需设置: DuringCutData = TRUE;---by baiyan

// 根 据 返 回  处 理
F32 SpliteAngle = 0.7;		// 段 角
//extern int lastbNoUpOverCut;
extern float HpglUnit;

void ReCalculateTiDu(F32 vmax,const TiDuVar_vel *pTiDu,TiDuVar_vel *OTidu)
{
	//ESTOP0;
	*OTidu = *pTiDu;

	if(vmax >= pTiDu->maxVel)  vmax = pTiDu->maxVel  ; // 不超出 最大速度

	if(vmax < pTiDu->StartVel)  vmax = pTiDu->StartVel;
	if(vmax < pTiDu->EndVel)	vmax = pTiDu->EndVel;

	(*OTidu).maxVel 		= vmax;
	(*OTidu).Scal1			= (*OTidu).StartVel/vmax;
	(*OTidu).Scal2 			= (*OTidu).EndVel/vmax;
	//acc1,acc2 不需计算
	(*OTidu).StartDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc1,(*OTidu).maxVel,(*OTidu).StartVel );
	(*OTidu).T1 			= GetTACC_T((*OTidu).acc1,(*OTidu).StartVel,(*OTidu).maxVel);
	(*OTidu).EndDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc2,(*OTidu).maxVel,(*OTidu).EndVel );
	(*OTidu).T2 			= GetTACC_T((*OTidu).acc2,(*OTidu).EndVel,(*OTidu).maxVel);

	if((*OTidu).T1 < 0.0001  || (*OTidu).acc1 > 1000000000L) { // 100us  起跳与最高速同， 跳变 T
		(*OTidu).StartDistance 	= 0.0;
		(*OTidu).StartVel 		= vmax;
		(*OTidu).T1				= 0.0;
	}
	if((*OTidu).T2 < 0.0001 || (*OTidu).acc2 > 1000000000L) { //100us 尾 速  与最高速同 ， 跳变
		(*OTidu).EndDistance 	= 0.0;
		(*OTidu).EndVel 		= vmax;
		(*OTidu).T2				= 0.0;
	}

	if((*OTidu).StartDistance ==0.0 && (*OTidu).EndDistance 	== 0.0)
		(*OTidu).bYun	= 1;
}


void ReCalculateTiDu_A(F32 vmax,F32 v0,F32 vend,F32 acc1,F32 acc2,TiDuVar_vel *OTidu) // 根据 vmax,v0,vend,acc1,acc2 生成梯度值
{
	*OTidu = TiDu_Vt;

	//ESTOP0;
	if(vmax < v0)  { ESTOP0; vmax = v0; }
	if(vmax < vend) { ESTOP0; vmax = vend; }
	(*OTidu).acc1 			= acc1;
	(*OTidu).acc2 			= acc2;
	(*OTidu).StartVel 		= v0;
	(*OTidu).EndVel			= vend;
	(*OTidu).maxVel 		= vmax;
	(*OTidu).Scal1			= (*OTidu).StartVel/vmax;
	(*OTidu).Scal2 			= (*OTidu).EndVel/vmax;
	//acc1,acc2 不需计算
	(*OTidu).StartDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc1,(*OTidu).maxVel,(*OTidu).StartVel );
	(*OTidu).T1 			= GetTACC_T((*OTidu).acc1,(*OTidu).StartVel,(*OTidu).maxVel);
	(*OTidu).EndDistance 	= GetGlobalTaccDistanceByV((*OTidu).acc2,(*OTidu).maxVel,(*OTidu).EndVel );
	(*OTidu).T2 			= GetTACC_T((*OTidu).acc2,(*OTidu).EndVel,(*OTidu).maxVel);

	//if((*OTidu).EndDistance < 100)  ESTOP0;

	if((*OTidu).T1 < 0.0001 || (*OTidu).acc1 > 1000000000L) { // 100us  起跳与最高速同， 跳变 T
		(*OTidu).StartDistance 	= 0;
		(*OTidu).StartVel 		= vmax;
		(*OTidu).T1				= 0.0;
	}
	if((*OTidu).T2 < 0.0001 || (*OTidu).acc2 > 1000000000L) { //100us 尾 速  与最高速同 ， 跳变
		(*OTidu).EndDistance 	= 0;
		(*OTidu).EndVel 		= vmax;
		(*OTidu).T2				= 0.0;
	}
	if(((*OTidu).T1 < 0.0001) && ((*OTidu).T2 < 0.0001))
		(*OTidu).bYun	= 1;
	//ESTOP0;
}

void SetTiDu_Vt(F32 StartDis_mm,F32 EndDis_mm,int startPercent,int endPercent,F32 vmaxpps,TiDuVar_vel *pTiDu)
{
	(*pTiDu).bYun	= 0; // 先清0
	(*pTiDu).maxVel			= vmaxpps;
	(*pTiDu).StartDistance 	= FtoINT(StartDis_mm/Precision); // unit: mm-->pps
	(*pTiDu).Scal1 			= (float)startPercent/100.0;	 // 百分比
	(*pTiDu).StartVel		= FtoINT((*pTiDu).maxVel * (*pTiDu).Scal1); (*pTiDu).StartVel = max((*pTiDu).StartVel,STARTVEL);
	(*pTiDu).EndDistance	= FtoINT(EndDis_mm/Precision);			// units: mm-->pps
	(*pTiDu).Scal2			= (float)endPercent/100.0;		// 百分比
	(*pTiDu).EndVel			= FtoINT((*pTiDu).maxVel * (*pTiDu).Scal2) ; (*pTiDu).EndVel = max((*pTiDu).EndVel,STARTVEL);
	(*pTiDu).acc1 			= CalCulateAcc_Tacc((*pTiDu).StartDistance,(*pTiDu).maxVel,(*pTiDu).StartVel);
	(*pTiDu).acc2  			= CalCulateAcc_Tacc((*pTiDu).EndDistance,(*pTiDu).maxVel,(*pTiDu).EndVel);
	(*pTiDu).T1 			= GetTACC_T((*pTiDu).acc1,(*pTiDu).StartVel,(*pTiDu).maxVel);
	(*pTiDu).T2 			= GetTACC_T((*pTiDu).acc2,(*pTiDu).EndVel,(*pTiDu).maxVel);

	if((*pTiDu).T1 < 0.0001 || (*pTiDu).acc1 > 1000000000L) { // 100us  起跳与最高速同， 跳变 T
		(*pTiDu).StartDistance 	= 0;
		(*pTiDu).StartVel 		= (*pTiDu).maxVel ;
		(*pTiDu).T1				= 0.0;
	}
	if((*pTiDu).T2 < 0.0001 || (*pTiDu).acc2 > 1000000000L) { //100us 尾 速  与最高速同 ， 跳变
		(*pTiDu).EndDistance 	= 0;
		(*pTiDu).EndVel 		= (*pTiDu).maxVel;
		(*pTiDu).T2				= 0.0;

	}
	if((*pTiDu).acc2 > 1000000000L)  (*pTiDu).acc2 = 1000000000L;
	if((*pTiDu).acc1 > 1000000000L)  (*pTiDu).acc1 = 1000000000L;

	//ESTOP0;
	if((*pTiDu).StartDistance ==0.0 && (*pTiDu).EndDistance 	== 0.0)
		(*pTiDu).bYun	= 1;

}

void SetTiDu_Vt_noDis(F32 vmaxpps,TiDuVar_vel *pTiDu) // 设置最大速度
{
	(*pTiDu).bYun	= 0; // 先 清0
	(*pTiDu).maxVel			= vmaxpps;
	(*pTiDu).StartVel		= FtoINT((*pTiDu).maxVel * (*pTiDu).Scal1); (*pTiDu).StartVel = max((*pTiDu).StartVel,STARTVEL);
	(*pTiDu).EndVel			= FtoINT((*pTiDu).maxVel * (*pTiDu).Scal2) ; (*pTiDu).EndVel = max((*pTiDu).EndVel,STARTVEL);
	(*pTiDu).acc1 			= CalCulateAcc_Tacc((*pTiDu).StartDistance,(*pTiDu).maxVel,(*pTiDu).StartVel);
	(*pTiDu).acc2  			= CalCulateAcc_Tacc((*pTiDu).EndDistance,(*pTiDu).maxVel,(*pTiDu).EndVel);
	(*pTiDu).T1 			= GetTACC_T((*pTiDu).acc1,(*pTiDu).StartVel,(*pTiDu).maxVel);
	(*pTiDu).T2 			= GetTACC_T((*pTiDu).acc2,(*pTiDu).EndVel,(*pTiDu).maxVel);
	//ESTOP0;
	if((*pTiDu).T1 < 0.0001 || (*pTiDu).acc1 > 1000000000L) { // 100us  起跳与最高速同， 跳变 T
		(*pTiDu).StartDistance 	= 0;
		(*pTiDu).StartVel 		= (*pTiDu).maxVel ;
		(*pTiDu).T1				= 0.0;
	}
	if((*pTiDu).T2 < 0.0001 || (*pTiDu).acc2 > 1000000000L) { //100us 尾 速  与最高速同 ， 跳变
		(*pTiDu).EndDistance 	= 0;
		(*pTiDu).EndVel 		= (*pTiDu).maxVel;
		(*pTiDu).T2				= 0.0;

	}
	if((*pTiDu).acc2 > 1000000000L)  (*pTiDu).acc2 = 1000000000L;
	if((*pTiDu).acc1 > 1000000000L)  (*pTiDu).acc1 = 1000000000L;

	if((*pTiDu).StartDistance ==0.0 && (*pTiDu).EndDistance 	== 0.0)
		(*pTiDu).bYun	= 1;
}

int SetTiDu_Pwr_fxhz(F32 fxhz,F32 PwrPermillage, TiDuVar_Pwr *pTiDu) // 设置 laser 频率，出光 最大千分比
{
	int bChg = 0;

	if((*pTiDu).maxPwr != PwrPermillage) 	{ bChg = 1;		(*pTiDu).maxPwr = PwrPermillage;} 	//Hpglpos.centerx; // 功率千分比
	if((*pTiDu).fxhz   != fxhz)				{ bChg = 1;		(*pTiDu).fxhz 	= fxhz;   } 		//Hpglpos.centery; // 频率
	//(*pTiDu).StartPwr		= FtoINT((*pTiDu).maxPwr * (*pTiDu).Scal1);
	//(*pTiDu).EndPwr			= FtoINT((*pTiDu).maxPwr * (*pTiDu).Scal2) ;

	return bChg;
}

void CopylaserBaseParatoTiDu_Pwr(TiDuVar_Pwr *pTiDu)
{
	//ESTOP0;
	(*pTiDu).maxPwr 	= laserPara.maxPwr; //Hpglpos.centerx; // 功率千分比
	(*pTiDu).fxhz 		= laserPara.fxHz; //Hpglpos.centery; // 频率
	(*pTiDu).bDot 		= laserPara.bDotPwr;				// 扫描模式
	(*pTiDu).bFixmode 	= laserPara.bFixPower;			// 功率固定不变
	(*pTiDu).laserPwr 	= laserPara.laser_pwr;		// 激光扫描功率
	//(*pTiDu).minPwr 	= ((m_Para.ExpandPara[14]>100) ? 100:m_Para.ExpandPara[14]) ; 	// 最小功率 , 百分比
	(*pTiDu).StartPwr	= ((m_Para.ExpandPara[14]>100) ? 100:m_Para.ExpandPara[14]) ; 	// 最小功率 , 百分比FtoINT((*pTiDu).maxPwr * (*pTiDu).Scal1);
	(*pTiDu).EndPwr		= ((m_Para.ExpandPara[14]>100) ? 100:m_Para.ExpandPara[14]) ; 	// 最小功率 , 百分比FtoINT((*pTiDu).maxPwr * (*pTiDu).Scal2) ;
	//ESTOP0;
}

//int TiDu_PwrLimitbyVel(F32 vmaxpps,TiDuVar_Pwr *pTiDu);
void SetTiDu_Pwr(F32 StartDis_mm,F32 EndDis_mm,int startPermillage,int endPermillage,F32 vmaxpps,TiDuVar_Pwr *pTiDu)
{
	F32 vmax = MINVEL;
	F32 Scal1,Scal2;
	//ESTOP0;
	(*pTiDu).StartDistance 	= StartDis_mm/Precision; // unit: mm-->pps
	Scal1 			= (float)startPermillage/1000;	 // 千分比 // 比率
	(*pTiDu).StartPwr		= FtoINT((*pTiDu).maxPwr * Scal1); // 千分值， 1000 表示 100%
	(*pTiDu).EndDistance	= (float)EndDis_mm/Precision;			// units: mm-->pps
	Scal2			= (float)endPermillage/1000;		// 千分比 // 比率
	(*pTiDu).EndPwr			= FtoINT((*pTiDu).maxPwr * Scal2) ; //千分值， 1000 表示 100%

	//----- 超始 梯度 -----------------
	vmax = max(MINVEL,vmaxpps);
	(*pTiDu).maxVel = vmax;
	//ESTOP0;
}

//------------- 标签打印 ---------------

extern U16 SerNum ,NumDispps,NumCnt ; //  可变序号打标， SerNum 序号，NumDispps 间距离， NumCnt 每次打标字符数
extern F32 TableDirect ; //弧度， 标签方向
extern I32 TableOffsetx ,TableOffsety ; // PPS  标签位置
void TableCharsIni() // 标签字符初始清0
{
	int i;
	char *p;
	for(i=0;i<10;i++)
	{
		p = &charlibs[i][0];
		*p = 0;
	}
}

int TablePrint() // 标签打印
{
	int i,j;
	char *p;
	for(i=0;i<10;i++)
	{
		p = &charlibs[i][199];
		*p = 0;

	}
	return SUCCEED;
}

//-----------------------
extern void SaveFileloopPoint(); // 保存文件循环指针


extern void ResumeFileloopPoint(); // 恢复文件循环指针




int File_LocalSyn_index = 0;
long LocalSyn_PosX = 0L;
int LocalSyn_id = 0;

//------------------------------------------------------------
//F32 Filedistmm = 0.0; //units: mm
int bMKDelay = 0;  // 标刻延迟 标志
int Motion_HpglEncode(void)  //WakeUpMainSuspSelf 返回   HpglEncoder  HpglEncode
{
	bool bFinish;
	int nRet; //Ptaddcnt;	// Ptaddcnt
	int cmd;
	F32 sxy; //linePos lastline;	//   线座标,units:pps
	F32 maxx;
	F32 MaxAppandAngle;	// 最大叠加
	int linecnt = 1; // 分线个数
	HpglLine AddHpglpos;	// 合并点用
	int QueuePointCnt  = 200; // 队列长度, 改变分谓嵌?
	F32 ChangeAngle; //,lastChangeAngle,thisChangeAngle,dChgAngle; // 合并 后 的 夹角 值
	//F32 heBingAngle,heBingAngle1,heBingAngle2;
	//int bLineAdd = 0;	// 黄鸬闵柚? 以后不设 钡胶喜⒅罩埂?0--- 不合并 , 1--- 合并, 2---有条件 合并
	CPU_SR_ALLOC();

	//----------------变量初始化 ----------------------------
	//QueuePointCnt = 180; // 队列长? 狈段角度 防 解码时间过长
	m_Pause = FALSE; 	// 暂 停 标 志
	m_bStop = FALSE;	// 消

	//-------------初始maxx,pauseP, 设 置 相 对 原 点, 并 完 成 上 次 未 切  ?线 段------------------
	if(!bFileCut) 	return NOCUTTINGDATA;	// 上电后未发送文件

	//----------从头 切割  , 设下次切割的起点--------------------
	currFileAbsu = 0L;	//lastFileDu = 0L;	// 切完, 起点相对深度
	//VzClass =5.0;
	// 相对原点,相对原点按键用
	//MaxXlen = 0.0;
	bResetOffset = 0;
	//lastbNoUpOverCut = 0; // 上次线段 未抬标志 清 0
	//if(!bEnAbsOrgSet)	// 允许设置相对原点
	//	OffsetOrginSet(OrgOffsetX,OrgOffsetY); // 换刀前用. 设相对原点
	//else	// 绝对
	OffsetOrginSet();	//(32768L,32768L); // 设置绝对原点

	IniHpglEncode(); 	//清所有断点, ,切割单位

	//------------------------------------------------------
	//ESTOP0;
	if(m_Pause || m_bStop ) return PAUSE;	//返回暂停
	nRet = SUCCEED;		//初始化返回值
	bFinish = 0;
	endcc = 0;		// 非 文件 未发完 , 清未发完标
	#define SPLITEANGLE  0.61 	//0.61 35 度. 0.349	// 20 度. 0.523	// 30 度.  1.22;	// 分段角 设为 70 度
	#define SPLITEANGLE1 0.349	// 20 度. 0.262	// 15 度. 0.523;	// 30 度.  1.22;	// 分段角 设为 70 度
	SpliteAngle = SPLITEANGLE;	// 20 度. 0.523;	// 30 度.  1.22;	// 分段角 设为 70 度
	_50mmFile = 50.0/HpglUnit;  // 2.5vm 文件单位值
	ChangeAngle = 0.0; //lastChangeAngle = thisChangeAngle = dChgAngle = 0.0;
	//heBingAngle = heBingAngle1 = heBingAngle2 = 0.0;

	//-------- 起始触发切割 判断 --------------
	if(CutCmdBlock.CmdMode == 2) // 等射标信号
	{
		LaserOnOff(0); // 先关激光
		nRet = WaitForSign(0,0);  // 等射标 信号, 飞行切割 模式未开启则 忽略，无等待。
		if(nRet != SUCCEED )  return nRet; // 取消则  退出切割
	}else{
		Cmd_Execute(WAITFORTRIGGER_WD,1000,1,0); //调用 ClrFPGAWaitStartFlag(1)  清0; x=1000,y=1,r=0, (x无用，y=1表示清0)  清除送料脉冲(定起始点），不等待 ，
	}

	//------------ 开 始 解 ?--- 正 式 切 割 --------------------------------
	while(!bFinish)          //数据接收是否完成
	{
		F32 r;

		nRet = SUCCEED;
		bLastFileFinished = 0;	// 解 码 已 开 始 但 未 ?成

		//---------------------------------------------------------
		cmd=EnCodeHPGL_MC_ReadHPGL(&Hpglpos);  //F_CA 的 r,arcs,angle 正确, 笔号与座标自动 hpgl 座标,取出的 数 据 放 在 pos 中
		//ESTOP0;

		//---------------------------
FunPl_loop: // PL 处理
		if( Hpglpos.nCommandID == F_PL) 	// PL 响应
		{
			int funno = GetPL_Funno(Hpgl_PLY);	// 取功能号
			int spx = Hpglpos.SpNum;		// 取 sp 值
			U32 lx = Hpgl_PLX, ly = Hpgl_PLY;	// 保存 本 次 PL 值， 因为需要再读一条指令， 以判断 是否抬刀
			int bangle = 0;

			//----再读 一条指令 -------------------
			cmd=EnCodeHPGL_MC_ReadHPGL(&Hpglpos);  //F_CA 的 r,arcs,angle 正确, 笔号与座标自动 hpgl 座标,取出的 数 据 放 在 pos 中
			if(Hpglpos.nCommandID == F_PD) // 判断 是否需要抬刀，计算 改变角
			{
				//----- 在 r 位置 存 hpglvel
				r = Hpglpos.r ;	// 圆弧半径  移出, 因为 r 用作 Axis3Vel 速度
				Hpglpos.vel = 0.0; //HpglCutting_Vel;	// vel   unit: pps/s , 切割 速度 .
				if(Hpglpos.nCommandID != F_CI)	Hpglpos.Axis3Vel = Hpglpos.vel; //r=vel 非 圆 或 圆 弧,  因 为 r 用 作 hpgl 速 度
				//--------------------------
				Hpglpos.acc = 0.0; //HpglCutting_acc;	// acc 加速度, 放在 m_pQ 中 , 只能一条线一个加速度,  取加   unit: pps/s/s
				Hpglpos.angle0 = Hpglpos.anglet; // 上 次 线 的 角 度
				GetTargetAngle(cmd,&Hpglpos,&sxy);//计算值保存在 Hpglpos.anglet 中, 计算目标角 , , fabs(r),Arcangle0 , arcs, 含 F_AA,F_CA
				ChangeAngle = GetChangeAngle(&Hpglpos,Hpglpos1.nCommandID);	//计算跳变角,返回正值, 含 F_AA,F_CA
				bangle = 1;
			}

			switch(funno)
			{
			case 3:	// PC 同步 等待 指令
				if(!bPC_Syn)	break;	// 不需要同步 则 转 读 下一个命令
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				WaitPathFinish(); //等待 PathMotionEnCode退出 并 成功才 退出。  只能由 HpglEncode_TSK 调用，否则出错 。
				//------ 等待 PC 同步 指令 ------
				DisableInterrupt;
				bWaitPCSyn = 1;	// 设置 等待 标志
				EnableInterrupt;
				PL_X = lx ;	// 发送序号
				PL_Y = ly ;
				//----- 线程 暂停 接口 --------
				nRet = WaitPCSyn();	// 等待 PC 同步 bWaitPCSyn
				if(nRet != SUCCEED)  HaltHpglEncode(&nRet);   // 睡眠自己，传出 nRet 到主程序去显示，直到自己被唤醒。   nRet 会被置 SUCCEED
				break;

			case 4: // FPGA 绝对同步指令
				CurveDeal(&Curve_pQ_v,1);// 送入 本次路径运动，不成功 不 退出。
				WaitPathFinish(); //等待 PathMotionEnCode退出 并 成功才 退出。  只能由 HpglEncode_TSK 调用，否则出错 。
				WaitQueueEmpty(2000000);	// 等待同步
				PL_X = lx ;	// 发送序号
				PL_Y = ly ;
				break;

//			case 5: // CAN 同步指令
//				if(m_Para.ExpandPara[202]) {
//					CurveDeal(&Curve_pQ_v,1);//需 CAN 同步, 送入 本次路径运动，不成功 不 退出。
//					if(ChangeAngle >= UPAngle && bangle) 	// 角度太大, 需 加入抬刀
//					{
//						SpPenUptoPath(spx); // 不成功 不返回。 只返回 succeed
//					}
//				}
//				PL_X = lx ;	//
//				PL_Y = ly ;
//
//				//----- 计 算 等待座标值  LocalSyn_PosX----------
//				DisableInterrupt;
//				LocalSyn_PosX = (PL_X & 0x1FFFFFF); // 取 bit24~0, 需等待的 座标值 ，unit: file
//				if((PL_X & (1L<<25))) LocalSyn_PosX |= 0xFE000000;	// 是负数则高位置 1, unit:0.01mm
//				LocalSyn_PosX *= Filefactor;	// 化 为 pps
//				EnableInterrupt;
//				//------计 算  等待 板卡地址 -LocalSyn_id-----------
//				if((PL_X & (1L<<25) ))  { // 指定号同步
//					LocalSyn_id = ((PL_X >> 26)&0xFF);	// bit0~bit7 共 8 卡同步， bit1 对应 nodeId=1,如此类推。
//				}else {
//					LocalSyn_id = 0;	// F_PL指定的同步板卡号。 -1 表示 未初始。 0 表示 已激活的 所有卡
//				}
//				//------计 算  等待 同步序号-File_LocalSyn_index---------
//				File_LocalSyn_index = (PL_Y & 0x0FFFF);	// 低 16 位,F_PL指定的同步序号。 -1 表示同步还未开始。从0 开始。 本址需同步的序号
//
//				//------ 去加入 PathMove_path3 中 ， 不成功 不返回 -----------------
//				if(m_Para.ExpandPara[202])  FileCANWaitRemoteSyn(Hpglpos.SpNum); //需 CAN 同步, CAN 方式等待 远程机同步。 不成功 不返回
//
//				break;
			default:	// 非绝对 同步指令
				//------- 发 送 PL 中 的 样 片 序 号 --------
				PL_X = lx ;	// 发送序号
				PL_Y = ly ;
				break;
			}
			if(bangle) goto nextcmdloop1; // 转 跳过 角度计算
			if( Hpglpos.nCommandID == F_PL) goto FunPl_loop;	// PL 响应
		}
		//----- 在 r 位置 存 hpglvel
		r = Hpglpos.r ;	// 圆弧半径  移出, 因为 r 用作 Axis3Vel 速度
		Hpglpos.vel = 0.0; //HpglCutting_Vel;	// vel   unit: pps/s , 切割 速度 .
		if(Hpglpos.nCommandID != F_CI)	Hpglpos.Axis3Vel = Hpglpos.vel; //r=vel 非 圆 或 圆 弧,  因 为 r 用 作 hpgl 速 度
		//--------------------------
		Hpglpos.acc = 0.0; //HpglCutting_acc;	// acc 加速度, 放在 m_pQ 中 , 只能一条线一个加速度,  取加   unit: pps/s/s
		Hpglpos.angle0 = Hpglpos.anglet; // 上 次 线 的 角 度
		GetTargetAngle(cmd,&Hpglpos,&sxy);//计算值保存在 Hpglpos.anglet 中, 计算目标角 , , fabs(r),Arcangle0 , arcs, 含 F_AA,F_CA
		ChangeAngle = GetChangeAngle(&Hpglpos,Hpglpos1.nCommandID);	// PH=0.0; PU,PD,AA,CI  计算跳变角,返回正值, 含 F_AA,F_CA
nextcmdloop1: // 跳过 角度 计算
		linecnt = GetFengXiangCnt(&Hpglpos,ChangeAngle); //PH = 1; 取分线后的点数 , 分点后防止内存溢出
		Hpglpos.r = r; // 恢复

		//--------------- 圆心角 需 <60 度 , 太大不行, 因为不合格的弧需变化为线 , ---------
		if(Hpglpos.nCommandID == F_AA && fabs(Hpglpos.angle) > 1.0489 )	// 弧 心角 >60.09度 , 45= 0.786
		{
			nRet = CENTERANGLETOOBIG;	// 圆心角> 60 度
			goto nextloop;	// 转下条线, 报警
		}
		//----------------------------------------
		switch(cmd)
		{
		case ENDCODE:  // 此时 Hpglpos.nCommandID = ENDCODE;
			nRet = FileEndDeal(1);	// 处理 下一次切割， 次数 或 等待 射标 信号（有计次）
			if(nRet == ENDCODE){
				//ESTOP0;
				bFinish = 1;//m_bStop = 1;	//停
				return SUCCEED; //割完成,
			}
			break;
			//----------不会返 --------------------
		case F_MUTIPLCOMMAND:   //PU,PD,AA,CI带座标点
		case F_SINGLECOMMAND:	//
		{
			switch(Hpglpos.nCommandID)
			{
			case F_PU:	// PU
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。// 只用到 use pauseP's bAxis6  标志量

				nRet = SPMoveTo(&Hpglpos);		// 空走 移动 到位
				break;
			}
			case F_CI:	//圆
				CurveDeal(&Curve_pQ_v,1);// 送入 本次路径运动，不成功 不 退出。
				nRet = SPCircleTo(&Hpglpos);		//PATH 绘圆
				break;
			case F_PS: // 打标签
				CurveDeal(&Curve_pQ_v,1);// 送入 本次路径运动，不成功 不 退出。
				nRet = TablePrint(); // 标签打印
				break;

			case F_AA:	// 解码,  圆弧
			case F_PD:
			case F_PH: // 位置、功率 不能超出 PW设定值，超出则以PW值为准。  POSITIONANDPOWER_PH,  数据，非命令 ，运动时用
			{
				int Qlen = Curve_pQ_GetQueueLen(&Curve_pQ_v);
				if( Qlen <=0)	Curve_pQ_m_AppendA(&Hpglpos,&Curve_pQ_v,linecnt);//第一点
				else //No 2th or up point
				{
					SpliteAngle = SPLITEANGLE;	// 35 度. 1.22;	// 70 度分

					//-------插入 队列 -------------------
					if(    (!Curve_pQ_m_Append(&Hpglpos,&Curve_pQ_v,linecnt)))  //加入点
					{
						//bNoUpOverCut = 1;	//pMQ->delayMode
						CurveDeal(&Curve_pQ_v,0);		// 送入 本次路径运动，不成功 不 退出。
						Curve_pQ_m_AppendA(&Hpglpos,&Curve_pQ_v,linecnt);
					}
				}
				break;
			}
			case F_SCA:		//改变单位 , change unit
			case F_IP:
				CurveDeal(&Curve_pQ_v,0); // 送入 本次路径运动，不成功 不 退出。
				HpglUnitChange();		//修改长度单位,  Filefactor, Precision
				break;

			case F_IN:		// 不 ?许 有 数 据 ,  Initialize unit,vel and acc
				CurveDeal(&Curve_pQ_v,0);  // 送入 本次路径运动，不成功 不 退出。
				Hpgl_IN_Deal();
				HpglUnitChange();	//修改长度单位,影觳问鼺ilefactor
				break;
			//case F_PL:	break; ////  在上面执行，此处不需

			case F_WD: //触发长度值 2
			{
				F32 distmm = Hpglpos.centerx; // units: file
				distmm *= HpglUnit; //file-->mm
				CutCmdBlock.Distancemm = distmm;	// 保存距离
				//ESTOP0;
				//GetFlyDistancePPs(CutCmdBlock.Distancemm); // test
				Cmd_Execute(WAITFORTRIGGER_WD,distmm,0,0); //调用  ClrFPGAWaitStartFlag(0) ; (x=distmm无用，y=0表示不清0。 //Hpglpos.centery 清除送料脉冲  标志
				break;
			}
			case F_WF: // 等待触发，无数据 WAITFORTRIGGER_WF
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//ESTOP0;
				Cmd_Execute(WAITFORTRIGGER_WF,GetFlyDistancePPs(CutCmdBlock.Distancemm),0,0); //
				//if(nRet != SUCCEED )  return nRet; // 取消则  退出切割
				break;
			}

			case F_WH: // 等待硬件触发，无数据
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//printf(" F_WH ");
				Cmd_Execute(WAITFORTRIGGER_WH,0,0,0); // 清除送料脉冲
				break;
			}
			case F_WSF: // 文件循环 起始点， 带循环次数
			{
				FileTimes = Hpglpos.centerx; // 取 循环次数
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。

				SaveFileloopPoint(); // ResumeFileloopPoint 保存当前 文件指针 FileloopPoint

				//fileloop = 0; // 先清除 文件循环 触发标志
				break;
			}
			case F_WSH: // 文件循环终止点，有触发方式及距离长度 值
			{
				I32 TriggerType = Hpglpos.centerx;
				F32 distmm = Hpglpos.centery; // units: file   wait line diatance
				distmm *= HpglUnit; //file-->mm
				CutCmdBlock.Distancemm = distmm;	// 保存距离

				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。

				// bWaitPC,m_bStop
				bWaitPCforFileLoop = 1; // 下文 等待用，在 WAITFORTRIGGER_WSH 执行结束 时 清除  bWaitPCforFileLoop
				Cmd_Execute(WAITFORTRIGGER_WSH,GetFlyDistancePPs(CutCmdBlock.Distancemm),TriggerType,FileTimes); // 清除送料脉冲

				//ResumeFileloopPoint(); SaveFileloopPoint 恢复指针

				//------- 等待  WAITFORTRIGGER_WSH 结束 时 清除  bWaitPCforFileLoop ---------
				do{
					DELAY_US(2000); // 2MS
				}while(bWaitPCforFileLoop);

				break;
			}

			case F_LM: //激光模式设定 1    LASERMODESET_LM			  // 激光出光模式设定 （命令+参数）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(LASERMODESET_LM,Hpglpos.centerx,Hpglpos.centery,0 ); // 转角延迟时间 ， 执行时存入 参数
				break;
			}
			case F_PY: // 转角延迟时间 1  DELAYCONNER_PY
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(DELAYCONNER_PY,Hpglpos.centerx,Hpglpos.centery,0 ); // 转角延迟时间 ， 执行时存入 参数
				break;
			}
			case F_MK: //标刻延迟 1  MARKDELAY_MK
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(MARKDELAY_MK,Hpglpos.centerx,Hpglpos.centery,0 ); // 标刻延迟 ， 执行时存入 参数
				break;
			}
			case F_JM: //跳转延迟 1        JUMPDELAY_JM			  // 空走（跳转）延迟 （命令+参数）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(JUMPDELAY_JM,Hpglpos.centerx,Hpglpos.centery,0 ); // 跳转延迟， 执行时存入 参数
				break;
			}
			case F_LS: //激光出光延迟 1    LASERONDELAY_LS			  // 激光出光延迟 1（命令+参数）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(LASERONDELAY_LS,Hpglpos.centerx,Hpglpos.centery,0 ); // 开光并延迟， 执行时存入 参数
				break;
			}
			case F_LG: // 启动内置逻辑分析仪, 进行数据捕捉
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(STARTINSIDELOGANALYZER,Hpglpos.centerx,Hpglpos.centery,0 ); // 开光并延迟， 执行时存入 参数
				break;
			}

			case F_LI: // 无用  激光条件出光延迟 2
			{
				//CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//Cmd_Execute(LASERONDELAY_LI,Hpglpos.centerx,Hpglpos.centery,0 ); // 开光并延迟， 执行时存入 参数
				ESTOP0;
				break;
			}
			case F_LF: //激光关光延迟 1    LASEROFFDELAY_LF		  // 激光关光延迟 （命令+参数）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(LASEROFFDELAY_LF,Hpglpos.centerx,Hpglpos.centery,0 ); // 关光并延迟， 执行时存入 参数
				break;
			}
			case F_KT: //保持时间 1        KEEPDELAY_KT			  // 保持延迟 （单纯 命令）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				Cmd_Execute(KEEPDELAY_KT,Hpglpos.centerx,Hpglpos.centery,0 ); // 转角延迟时间 ， 执行时存入 参数
				break;
			}
			case F_VSC: //空走速度
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				MachineUnCutting_Vel = FtoINT(Hpglpos.centerx/Precision); // 空走速度
				MachineUnCutting_Vel = max(MachineUnCutting_Vel,STARTVEL); // if(MachineCutting_Vel < STARTVEL) MachineCutting_Vel = STARTVEL;  // TiDu_Vt.maxVel
				{
					//ESTOP0;
					SetTiDu_Vt_noDis(TiDu_Vt_E.maxVel,&TiDu_Vt_E);
				}
				break;

			case F_VSB: // 速度限止 千分比
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				HpglVel = FtoINT(Hpglpos.centerx/1000 * MachineCutting_Vel); // 千分比--》 小数-->pps
				if(HpglVel < STARTVEL)  HpglVel = 0.0;
				break;
			case F_VR: 	//速度梯度，4  X,Y,TuDu,r    VELOCITYRAMP_VR			  // 速度梯度 （运动参数）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//ESTOP0;
				SetTiDu_Vt(Hpglpos.centerx,Hpglpos.TuDu,Hpglpos.centery,Hpglpos.r,TiDu_Vt.maxVel,&TiDu_Vt); // 计算 TiDu_Vt;
//				{
//					F32 vmax = TiDu_Vt_E.maxVel;
//					TiDu_Vt_E = TiDu_Vt;
//					SetTiDu_Vt_noDis(vmax,&TiDu_Vt_E);
//				}

				break;
			}
			case F_VSA: //最大速度设置 1  SETVELOCITY_VSA 线中速度设置 ， 非FPGA （运动）
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//ESTOP0;
				MachineCutting_Vel = FtoINT(Hpglpos.centerx / Precision); // mm/s --> pps
				MachineCutting_Vel = max(MachineCutting_Vel,STARTVEL); //  // TiDu_Vt.maxVel
				//TiDu_Pwr.maxVel = MachineCutting_Vel; //需在队列中执行， 修改 激光 梯度的 速度, added by wuyujie 2024.5.14
				HpglVel = 0.0;		// 限速 清 0
				SetTiDu_Vt_noDis(TiDu_Vt.maxVel,&TiDu_Vt);
//				{
//					F32 vmax = TiDu_Vt_E.maxVel;
//					TiDu_Vt_E = TiDu_Vt;
//					SetTiDu_Vt_noDis(vmax,&TiDu_Vt_E);
//				}
				//----------- 限速 功率部分 暂时封锁---------
				//TiDu_PwrLimitbyVel(MachineCutting_Vel,&TiDu_Pwr); // 需在队列中执行， 此处 禁止。  激光 速度 跟随 变化
				Cmd_Execute(SETVELOCITY_VSA,TiDu_Vt.maxVel,laserPara.fxHz,0 ); //TiDu_Pwr.maxVel 速度变化 ，激光功率梯度需变化  FPGA。 重新写入 功率频率 ， 执行时存入 参数

				break;
			}
			case F_PW: // 功率、频率 2 SETPOWERANDFREQUENCY_PW, FPGA 命令
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。

				//----Hpglpos.centerx--功率千分比,Hpglpos.centery--频率,---
				Cmd_Execute(SETPOWERANDFREQUENCY_PW,Hpglpos.centerx,Hpglpos.centery ,TiDu_Pwr.maxVel ); // 功率频率 ， 执行时存入 参数
				break;
			}

			case F_PR:	//功率梯度，4 字      POWERRAMP_PR			  // 功率梯度 （激光功率参数）
			{
				//F32 vmax;
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				//ESTOP0;
				SetTiDu_Pwr(Hpglpos.centerx,Hpglpos.TuDu,Hpglpos.centery,Hpglpos.r, MachineCutting_Vel,&TiDu_Pwr); // 计算功率梯度
				//m_Para.ExpandPara[14] = TiDu_Pwr.minPwr;  // 写入 最小功率
				Cmd_Execute(POWERRAMP_PR,TiDu_Pwr.maxVel, TiDu_Pwr.StartPwr,0); // 根据 vmax,startpwr 重设置 laser

				break;
			}
			case F_SCX:	// 扫描终点坐标 1  SCANX_SCX
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				bScanx = 1;  // x 扫描（X 座标不变 ）
				nScanLen = Hpglpos.centerx;
				break;
			}
			case F_SCY: // 1    SCANX_SCY
			{
				CurveDeal(&Curve_pQ_v,1); // 送入 本次路径运动，不成功 不 退出。
				bScanx = 0;  // Y 扫描（Y 座标不变 ）
				nScanLen = Hpglpos.centerx;
				break;
			}
			default:
				break;

			} //end F_MUTICOMMAND
			break;
		}
		//-------------------------------------------------
		default:
			break;
		}  //end CMD read
nextloop:
		//保存
		Hpglpos2 = Hpglpos1;
		Hpglpos1 = Hpglpos;
		//----- 线程 暂停 接口 --------
		if(nRet != SUCCEED)  HaltHpglEncode(&nRet);  // 睡眠自己，传出 nRet 到主程序去显示，直到自己被唤醒。   nRet 会被置 SUCCEED
	}
	ESTOP0;
	return SUCCEED;  //切割完成
}

//------------------------------------------

extern int bExpandPointMove;

int PointMove_A(long x,long y,int bSacc) //abssolution x,y units:0.01mm
{
	//float vel;
	float dx,dy,Xpps,Ypps;
	//int bSacc;
	float xx,yy;
	float maxx,maxy,minx,miny;
	int nRet;
	I32 adx,ady;


	//--------Xpps,Ypps 需移到的 点 ----------------------------
	dx = x;				//0.01mm
	dx /= 100.0;		//mm
	dx /= Precision;	//pps
	dy = y;
	dy /= 100.0;
	dy /= Precision;
	Xpps = FtoINT(dx);
	Ypps = FtoINT(dy);

	//---(xx,yy) 为需移到的目标点, 只能移到最大值, 或最小值 ----------
	xx = Xpps;	//
	yy = Ypps;	//
//	GetMaxXY(&maxx,&maxy); // ppps
//	GetMinXY(&minx,&miny); //pps
//	if(bExpandPointMove)  // Y 轴两边扩展 【244】
//	{
//		F32 expandWidepps = m_Para.ExpandPara[244]; // mm
//		bExpandPointMove = 0;
//		expandWidepps = FtoINT(expandWidepps/Precision); // mm-->pps
//		maxy += expandWidepps;
//		miny -= expandWidepps;
//	}
//	if(xx < minx) xx = minx;
//	if(yy < miny) yy = miny;
//	if(xx > maxx) xx = maxx;
//	if(yy > maxy) yy = maxy;
	//---- 点动 加速度 与 速度, 距离 ---------
	adx = (I32)xx + XHomePos;
	ady = (I32)yy + YHomePos;
	if(adx < 0)  adx = 0;
	if(adx > 65535)  adx = 65535;
	if(ady < 0) ady = 0;
	if(ady > 65535)  ady = 65535;

	dx = adx - Absx - XHomePos;
	dy = ady - Absy - YHomePos;


//	dx = (I32)xx - Absx;
//	dy = (I32)yy - Absy;


	//ESTOP0;
	nRet = LineMoveTo3(XYZ,dx,dy,0.0,bSacc,ENABLEPAUSE,&TiDu_Vt_E); // point move
	return nRet;

}


int PointMove(long x,long y,int bSacc)  //float vel,F32 acc
{
	int nRet,bbk;
	bbk = FunCode;  // 保存
	FunCode = XYPOINTMOVE;	// 
	//---------- -------------
	SetGreenFlash(20,100);	// 绿灯闪
	nRet = PointMove_A( x, y,  bSacc);
	ClrAlarmFlash();	// 不闪

	ErrorChkSave(nRet);
	FunCode = bbk;   // 恢复 / 保存 出错码?
	return nRet;
}




//报警处理
void AlarmDisp(int ErrorCode)
{
	//----根据 返回值允 ----------------
	if(ErrorCode != SUCCEED) 
	{
		AlarmStatus = ErrorCode; //保存报警状态
		m_Pause = 0;		//
		m_bStop = 0;		
	}
	ShowErrorMessage(ErrorCode);
}


void ClearFpgaError()
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	FpgaWriteErrorCnt = 0; //清
	FpgaReadErrorCnt = 0;
	BadFpgaRead = 0;
	BadFpgaWrite = 0;
	EnableInterrupt;

}


int LastErrorCode = 0 ;
int bGlobalHeadReset = 0; // LastErrorCode 全局机头复位标志
extern void DelKeyFunc();
//报警处理
void AlarmDeal(int ErrorCode)
{
	CPU_SR_ALLOC();
	int nRet;
	int bHeadReset;

	//----------仄?振动功能------有障碍物不停-----荒芊旁诒ň碇?-----------

	
	//---电机警报--详解---------------
	bHeadReset = 0;
	nRet = SUCCEED;
	AlarmDisp(ErrorCode);	//允?并保存 ErrorCode 到 AlarmStatus 中

	if(m_bStop == 0)		return;	//无取消键 则返回
	m_bStop = 0;
	DisableInterrupt;
	bInterruptErrSaved = 0;	//清 中断 出错码的保存 , 以保存出错码
	EnableInterrupt;
	switch(AlarmStatus)	//根据返回值显示
	{
		case SUCCEED:	//无警报
			 goto ToIdleloop;	//转正常
		case PAUSE:		//  
		case CANCEL:
			ClearAllBarrier();	//清 障 碍 物
			DELAY_US(20000);	//等 20ms
			if(!bBarrier1)  // DSP status error 
			{
			 	goto ToIdleloop;	//转Ｍ道
			}
			else
			{
				ShowBarrierStopMessage(); //有
				AlarmStatus = DSPBARRIER;			//障碍物
			}
			break;
		//----------请将刀0设为EOT振动刀---------
		case BLADE0MUSTBEEOT:		
			goto ToIdleloop;	//转正常通
		//----------请重新上电-----------------
		case PLEASRESETPOWER:  // 不能请除
			break;
		//------- 队 列 溢 出  ------ 不 能 ?复 -----------
		case QUEUEOVER:	// 队 列 溢 出
			if(GetQueueLength()) // ?列 ?出
			{ 
				SetSvon(ALLMOTOR,0);	//断开
				ShowMessageA("Queue over flow");	//
			}
			else  // 恢复
			{
				MachineRdy = 0;
				goto ToIdleloop;
			}

			break;
	//---------------只保存状态, 不需要显示-----自动切割后已显示 --------------
		case DSPRANGEOVER:	  //超范围 ,
			ClrFpga_RangeOver(); // 清除 FPGA  超范围标志
			goto ToIdleloop;	//转正常通道
		case CRASH_ERR:	// 相卜缦?
		case NEEDREPEATCUTTING:	// 重新切割 先按 cancel 清除错误
		case NEEDREPEATSENDFILE:	//数据已破坏需要重发文件
			goto ToIdleloop;	//转正常通道
		case DSPBARRIER:
		{
			BOOL bError = 0;
			ClearAllBarrier();	//清 障 碍 物 标 志
			DELAY_US(20000);	//等 20ms
			if((MachineModel == SC_MACHINE) || (MachineModel == SC_TMACHINE) || (MachineModel == GLK_MACHINE))
				{bError = !bBarrier1;}
			else
				{bError = bBarrier1;}
			if(!bError)  // DSP status error 
			{
			 	goto ToIdleloop;	//
			}
			else
			{
				ShowBarrierStopMessage(); //有障碍物
				AlarmStatus = DSPBARRIER;			//有障碍物
			}
			break;
		}
	//---------Fpga 读写ǒ----恢复------------------
		case READCRCERR 		:  //读数CRC出错
			DisableInterrupt;
			FpgaReadErrorCnt = 0;
			BadFpgaRead = 0;	// 清 不 能 读 标 志
			EnableInterrupt;
			goto ToIdleloop;	// 转 正 常 通 ?
		case INTERRUPTFPGAERR1	:	//Fpga 不能写
			FpgaWriteErrorCnt = 0;
			BadFpgaWrite = 0;
			goto ToIdleloop;	//Ｍǖ?
	//---------------不能恢 -----------------------------
		//----------报警处理------------------------
		//case ALMOREMEGENCY:	//报警  (分电机与极限 )
		//	if(GetUnClearError() != SUCCEED)  //不能清除
		//	{
		//		ShowMessageA(" DSP alarm " );
		//		break;
		//	}
		//	//------可恢复 -------------------
		//	nRet = MotorAlarmCheck1(); //x,y恢复警报觳
		//	if(nRet == SUCCEED)   goto ToIdleloop;
		//	if((ClrMotorErrorAndSvon(AxisX)) && (ClrMotorErrorAndSvon(AxisY)))
		//		{ MachineRdy = 0; 	goto ToIdleloop;}
		//	break;
			
		case MOTOR1ALM:
			if(ClrDSPErrorAndSvon(AxisX))
				{ MachineRdy = 0; 	goto ToIdleloop;}
			break;	
		case MOTOR2ALM:	
			if(ClrDSPErrorAndSvon(AxisY))
				{ MachineRdy = 0; 	goto ToIdleloop;}
			break;
		case LIMITALM1:	
			ShowMessageA("L limit alarm!");	// 
			break;
		case LIMITALM2:	
			ShowMessageA("Y limit alarm!");	// 
			break;
		case EMGALM:
			if(GetEmg() != SUCCEED)		// 还 有 急 停
			{
				ShowMessageA("EMG alarm!"); // 不 恢 复
			}
			else
			{
				if(bEmgAlarmReset)		// 可 恢 复
				{
					MachineRdy = 0; 	// 需 复 位
					goto ToIdleloop;
				}
				ShowMessageA("EMG alarm!");	// 不 恢 复
			}
			break;
	//------------机头 -----------------------------------------
		case	MOTOR3ALM:		//旋转
			if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))
			{
				if(ClrMotorErrorAndSvon(AxisZ))
					{ bHeadReset = 1; MachineRdy = 0; goto ToIdleloop;}
			}
			else //高度警?
			{
				if(ClrMotorErrorAndSvon(AxisZ)) // 清 除 成 功
					bHeadReset = 1;	//清除?
				goto ToIdleloop;
			}
			break;
		case	MOTOR4ALM:
			if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))
			{
				 goto ToIdleloop;
			}
			else //高度警报
			{
				bHeadReset = 1;	//清除警报
				goto ToIdleloop;
			}
	//---------V AXIS ------------------------
		case MOTOR5ALM:	// EK X2 , BKL2 旋转2
		case MOTOR7ALM:	// 3 机头 旋转
		case MOTOR8ALM: // 3 机头 高度
			bHeadReset = 1;
			goto ToIdleloop;
	//----------W AXIS----------------		
		case MOTOR6ALM:
			if(MachineModel != GLK_MACHINE)	bHeadReset = 1; // 非 GLK 是机头 , 复位机头
			else 			ClrMotorErrorAndSvon(AxisW);  // GLK 不次换 , 是过?
			goto ToIdleloop;
	//--------head ---------------------
		case HIGHRESETERROR:	//high can't reset
		case ROTATERESETERROR:  //Rotate reset error!
			bHeadReset = 1;
			goto ToIdleloop;

	//--------C board alarm----------------------
		case  CBAOARCOMMERROR:	 //c board 蛲ㄐ殴收?
		case  COMMSEND10ERROR:	 //10 times is bad, c board 其它故障,可能畲?或 mcu程序不对或 没铣刀
		//case  WINDINGAREAERROR:	//气域电机坏或电位器坏,蛱电器跳开
		case NOMILLINGFUNCTION:
		//case QIYUMOTORERROR:	// 气 域 ?机 故 障
		//case  QIFAERROR:			// 气 阀 ?误
		//case QIYUMOTORDIRERR:	// 气 域 ??机 方 向 反
			goto ToIdleloop;
		case MILLCANTSTART:		// 铣 刀 不 能 启 动
		case MILLCANTSTOP:		// 铣 刀 ?能 停 止
		case  CBOARDOTHERERROR:	//C ?出错码
		case  MILLINGERROR:		   //铣刀出错
			//ClearMillingError();	//清 铣刀 龃
			DELAY_US(500000);	//0.5s
			goto ToIdleloop;
			//ClrFpga_RangeOver()； // 清除FPGA 的超出切割范围 标志

	//----------- 刀 智 能 报 警 -----------------------
		case  PANNELHAVEERROR:	// 操 作 面 板 警 报  标 志 指 示 有 错 误 存 在
			MachineRdy = 0;		// 需 复 位
		case MANUALPADBREAK:	//  ?操 器 ?线
		case PANNELCOMBREAK: // ?板 操 控 器 传 输 中 断, 刀 智 能, 气 压 检 测 无 法 进 ?, 请 ?测 通 ?线
		case VACPRESSERROR:		// 气 压 太 低
			goto ToIdleloop;	//恢复
		case EOTBREAKSTOP:
		{
			CPU_SR_ALLOC();
			DisableInterrupt;
			bBladeBroakWarring = 0;
			EnableInterrupt;
			goto ToIdleloop;	//恢复
		}
//		case BLADEBROKEERR:
//		{
//			CPU_SR_ALLOC();
//			DisableInterrupt;
//			bBladeBroakWarring = 0;
//			EnableInterrupt;
//			goto ToIdleloop;	//恢复
//		}
	//------------ 显 示 ---------------------
		//case  GLKKIZEROERROR:	// 刀 智 能 传 感 零 点 出 错 , 请 将 零 点 调 ?95~160 之 间
		case  MANUALPADVERERROR:	//  手 操 器 版 本 不 ? 请  成 多 裁 的 手 操 器 版 本
		case GLKFUNSET_ERR:		// ??设 置 不 ?功
		case PRESSSTARTKEY:		//  ?按 下 GLK " 使 能 " 键 , 其 它 : 请 按 " 确 定 " 键
		case PENUNREACHDOWNPOS:
		case PENUNREACHUPPOS:
		case PENUNREACHDOWNPOS1:
		case PENUNREACHUPPOS1:
		case PENUNREACHDOWNPOS2:
		case PENUNREACHUPPOS2:
		case PENUNREACHDOWNPOS3:
		case PENUNREACHUPPOS3:

			goto ToIdleloop1;	//恢复
			
	//----------- 兼 容 ?误 ---------------------------
  		case UNKNOWF_AA:	// 不 能 识 别 弧 指 令
  		case UNKNOWF_CI:	// 不 能 识 别 圆 指 令
			goto ToIdleloop;	// 恢 复


	//---------------- 其 它 报 警 状 态 MOTIONEXCEPTION 恢复正常 ----------------------------------
		case PUNCHFORMATERROR: //冲也格式错误
		default:
			goto ToIdleloop;	// 恢 复
	}
	return;

//转入正常状态 , 3 个正常退出口 有 bErrorSaved 清除, 保证 可以 保存下一次 出错码
ToIdleloop:
	//-------- 清闪烁 灯 ---------
	ClrAlarmFlash();	// 清闪烁 灯
	DelKeyFunc();		// 删除 键响应 功能函数

	//-------报始化---------
	LastErrorCode = SUCCEED; // 清 上 次 出 错  志
	AlarmToIni();
	//------GLK 需检测使能开关----------
	if(MachineModel == GLK_MACHINE) // GLK 需检测使能开关
	{
		nRet = GLKShiNengKeyStatus;	//GLKShiNengCheck();	// 使 能 ?报 警 ?态 位 检 测, GLK 专用 , 非 GLK 时尢跫祷?SUCCEED
		if(nRet != SUCCEED) 
		{
			ShowErrorMessage(nRet); // 显 示 出 错 信 息   to LCD
			nRet = WaitToStartKey(0); //等待 使能 键，无 取 消, 不退出 ,   使能键  等待按 键 ( 使能键)
		}
	}
	// 未复  位 成 功 -------
	BarrierType = 0;		//error type is null
	if(MachineRdy == 0 || bThereEmg) 
	{
		DisableInterrupt;
		bThereEmg = 0;
		EnableInterrupt;
		dspstatus = DSPFINDHOME;		//转 状态
		AlarmStatus = SUCCEED;
		bErrorSaved = 1;	// 清 错误码, 需 清 保存 标志, 以便 保存出错码
		return ;	
	}
	//----------------------------------
	ClearFpgaError();	//清 Fpga error
	//ClearCBoardError();
	//------up pen , stop POT, EOT, MILL, 还需抬压盘 ---------------
	AllPenUp_A(1);	// 关振动刀\吸气,抬 , ?IO 刀,不 需 高 度 电 机 移 动//Ｖ?CurrentDownGrade, POTtrue,Millingtrue 一致性
	//-----机头次  -----------
	if(bHeadReset || bGlobalHeadReset)	// 需 复 位 , 或或全局复位曛?
	{
		bGlobalHeadReset = 0;
		AllHigh_Rotate_Reset();	//自动清除错误, 复位所有机头, 会曰吹鼻盎?
	}
	//-------- 只 显 示 等 待 按 ?出 口 -------------
ToIdleloop1:  // 幌允?
	//SetClrOut(5,1);	 // 机器 运行

	dspstatus = DSPIDLE;		//无错转入正Ｗ?
	AlarmStatus = SUCCEED;
	lastErrCode = 0;	// Clear error code, 错误码清除, 清 错误码, 需 清 保存 标志, 以便 保存出错码
	return;
}


#define XCOOR  1
#define YCOOR  0

extern bool IoBladeUpDown(int CtrIndex,bool bDown); //io控制刀笔抬落
// 调用 前 必须 定好 start_T 及 start_S ; 否则 dt_t 计算 不正确 -------
int GetSaccSxandAccBy_tt(int bYun,F32 tt,F32 Smax,const Saccprofile *pSacc1,const Saccprofile *pSacc2,int bSacc,F32 *otx,F32 *osx,F32 *otyun) // 计算 出 tt 时 刻 对 应 的 位置 Sx, 同 以 恰当 的 Sacc1,Sacc2 来 加 减 速
{
	F32 t1,t2,t3;
	F32 s1max,s2max,syunmax,tyunmax;
	F32 vmax;
	
	if(bYun){
		//----- 匀 速 分 3 段 ---------
		F32 tall = Smax/pSacc1->vt;  // 总时间
		//------ s1 -----------
		if(tt < tall) 	{
			*osx = pSacc2->v0 * tt;  	*otx = tt;	
		}else{
			*osx = Smax; 	   			*otx = tall;	
		}
		//-------------
		*otyun 	= tall;
		return 2;	// 返回 匀 速 段退出
	}

	//--- 非 匀速. 则 计算 出 tt 时 刻 对 应 的 位置 Sx, 同 以 恰当 的 Sacc1,Sacc2 来 加 减 速 -------
	vmax = 0.0;
	//----- 计算 匀 速段 syunmax,tyunmax----pSacc1 加速, pSacc2 减速-------
	s1max 	= 0.0;
	s2max 	= 0.0;
	syunmax	= 0.0;
	if(pSacc1->bUsed) {vmax = pSacc1->vt; s1max = pSacc1->S_arcs; }  //
	if(pSacc2->bUsed) {vmax = pSacc2->v0; s2max = pSacc2->S_arcs;}
	if(vmax < STARTVEL) { ESTOP0; vmax = STARTVEL; }
	syunmax = Smax - s1max - s2max;
	if(syunmax < 0.0) { if(syunmax < -1.5) ESTOP0; syunmax = 0.0; }
	*otyun = tyunmax = syunmax/vmax;
	//-------- 时间 分段 -------------
	if(pSacc1->bUsed)  t1 = pSacc1->Sacc_T; 
	else			   t1 = 0.0;
	t2 = t1 + tyunmax;
	if(pSacc2->bUsed)  t3 = t2 + pSacc2->Sacc_T; 
	else			   t3 = t2;

	//--------------------------
	if(tt < t1) 	// 在加 速 段 退出
	{ *otx = tt; *osx = GetDistance_ByTx(pSacc1,tt,INCVELOCITY,bSacc); return 1; } //1. 在加 速 段 退出
	else if(tt < t2) // 在 匀 速 退出
	{ *otx = tt; *osx = s1max + vmax*(tt-t1) ; return 2; }  //2. 在 匀 速 退出
	else if(tt < t3) 	// 在 减 速段 退出
	{ *otx = tt; *osx = s1max + syunmax + GetDistance_ByTx(pSacc2,tt-t2,DECVELOCITY,bSacc); return 3; } // 3.在 减 速段 退出
	else	// 全 程 运动 完成 后
	{ *otx = t3; *osx = Smax; return 4; } // 4.全 程 运动 完成 后
}


// 根据 退出 点 existno, 时间点 tx, 匀速 时间 tyun 设置 pSacc2, 计算 最高 速度 ov1, 尾 速度 ov2, 时间 单位: s
//F32 GetSacc1_dt_t_SetSacc2(int bSacc,int existno,F32 tx,F32 tyun, const Saccprofile *pSacc1,Saccprofile *pSacc2,F32 *ov1,F32 *ov2) // 根据 退出 点 existno, 时间点 tx, 匀速 时间 tyun 设置 pSacc2, 计算 最高 速度 ov1, 尾 速度 ov2
//{
//	F32 tsacc2;
//	Saccprofile Sacc1 = *pSacc1;
//	F32 dt_t = pSacc1->dt_t;
//	switch(existno)  // p1.start_v0,p2.start_v0, bUsed, dt_t,bNoSetAcc
//	{
//		case 1:	// 从 加速 段   出 来 ,v1 为最大速度 , 尾
//			dt_t = tx - pSacc1->start_T ;
//			pSacc2->bUsed = 0;  //设置 sacc2 , v0,vt,start_v0u
//			pSacc2->bNoSetAcc = NOSETACC;
//			*ov1 = GetVelocity_ByTx(&Sacc1,tx,INCVELOCITY,bSacc);
//			pSacc2->start_v0 = *ov1;  //v1 为最大速度
//			*ov2 = *ov1;
//			break;
//		case 2: // 从 匀 速 段 出来 ,v1 为最大速度 , 尾
//			pSacc2->bUsed = 0;  //设置 sacc2 , v0,vt,start_v0u
//			pSacc2->bNoSetAcc = NOSETACC;
//			*ov1 = pSacc1->vt;
//			*ov2 = *ov1;
//			break;
//		case 3: // 从减 速 段 退出 ,v1 为 小速,  尾 速度
//			*ov1 = pSacc2->start_v0;
//			tsacc2 = tx- tyun - pSacc1->Sacc_T ;
//			if(tsacc2 < 0.0) { ESTOP0; tsacc2 = 0.0; }
//			*ov2 = GetVelocity_ByTx(pSacc2,tsacc2 ,DECVELOCITY,bSacc);
//			pSacc2->dt_t = tsacc2 - pSacc2->start_T;
//			if(pSacc2->dt_t < 0.0) ESTOP0;
//			break;
//		default: // 4 直接到尾
//		//case 4: // 直接到尾
//			pSacc2->dt_t = pSacc2->Sacc_T - pSacc2->start_T;
//			if(pSacc2->dt_t < 0.0) ESTOP0;
//			*ov1 = pSacc2->start_v0;
//			*ov2 = pSacc2->vt;	// 直接尾 速
//			break;
//	}
//	return dt_t;
//}


//---------- bOrg = 1, 表 示 向 原 点 运 动 -------


//------------ 手 动 过 ?程 序 --------------
int Manbite1(void) // 过 窗  向前  移 动,  ??横 ? 0.22m/s
{
	return SUCCEED;
}
//{
//	int nRet;
//	nRet = NormalManbite(0.0,0,ORGDIRECT,0,0);	//向 原 点 运 动
//	return nRet;
//}

int Manbite2(void) // 过 窗 向 尾 部 移 动, 不 联 动 横 梁  0.22m/
{
	return SUCCEED;
}
//{
//	int nRet;
//	nRet = NormalManbite(0.0,0,TAILDIRECT,0,0);	//向 尾 点 运 动
//	return nRet;
//
//}

// 手 动
int Manbite3(void) // 过 窗 向 原 点 移 动, 联 ?横 梁  0.1m/s
{
	return SUCCEED;
}
//{
//	int nRet;
//
//	nRet = SUCCEED;
//
//	DspIOBlock.X017 = 1;//落气缸
//	WriteDspIO();
//	//------- 发 送 收 料 命 令 -------
//	DELAY_US(300000); //0.3S
//	FZ1motorOnOff(1);	//io16 + 通信方式, ????
//	//--------- 过 窗 移 动 ------------------------
//
//	nRet = NormalManbite(0.0,1,ORGDIRECT,0,0);	// 联 动 向 原 点 运 动
//
//	//------ 停 止 收 料 ----------
//	FZ1motorOnOff(0);	//io16 + 通信方式, 停 止  料
//	//---------------------------------
//	DspIOBlock.X017 = 0;//抬气缸
//	WriteDspIO();
//	DELAY_US(200000); //0.2S
//
//	return nRet;
//}

// 未?
int Manbite4(void) // 过 窗 向 尾  移 动, 联 动 横 梁  0.1m/s
{

	return SUCCEED;
}

F32 GetpMotionSmax_Muti(const kMotionCode *pM,F32 Expand)	// 需以 angle==0.0 区分 线与 弧.  不 改 pM ,  计算 pM 的 距离
{
	F32 dx,dy,dz,du,dv,dw;
	F32 Smax;
	ArcPos arc;
	int bOk;
	
	//-------- 取值 ----------
	dx = pM->xe - pM->x0;
	dy = pM->ye - pM->y0;
	dz = pM->Dz; 
	du = 0.0; //pM->Du;	//GetHighCompensate(Absx+dx,Absy+dy);	//非电机落刀返回 0, 取目标点 高度补偿值
	dv = 0.0; //pM->Dv;
	dw = 0.0; //pM->Dw;

	//-------- 写 arc ----------
	bOk = GetArc(&arc,pM->x0,pM->y0,pM->xe,pM->ye,pM->angle); // 弧计算 , 直线时 pM->angle = 0.0;
	if(bOk != TRUE){ // 调用直线处理
		Smax = Get6AxisLineSmax(dx,dy,dz,du,dv,dw,Expand); // 计算最大距离 , arc 中已含 Expandf
	}else{	// 弧
		arc.Expand = Expand;
		Smax = Get6AxisArcSmax(&arc,dz,du,dv,dw,MUTI); // 计算最大距离 , arc 中已含 Expandf
	}
	return Smax;
}



F32 Get6AxisLineSmax(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand) //laser  求 muti 距离 长
{
	F32 Sxyz,Suvw,Smax;
	F32 dz;
	if(Expand != 1.0 &&  Expand != 5.0 && Expand != 2.0) { ESTOP0; Expand = 1.0; } //if(Expand < 1.0 ) { ESTOP0; Expand = 1.0; }
	//if(Expand >5.0 ) { ESTOP0; Expand = 10.0; }
	dz = FtoINT((F32)Dz/KDZ);
	if(dz == 0.0 && Dz != 0L)	dz = 1.0;
	Suvw = GetDistanceXYZ(Du,Dv,Dw);
	Sxyz = GetDistanceXYZ(Dx,Dy,dz);
	Smax = GetSxyzMo(Sxyz,Suvw);	//Smax = (Sxyz > Suvw) ? Sxyz:Suvw ;
	Smax *= Expand;	// 以便 与 以 Smax 计算的 Sacc 时间 同  步
	return Smax;
}

// 注:  若 以 S 计算的 Sacc 时间 4S 模长 时间 是一致的
F32 Get6AxisArcSmax(ArcPos *parc,I32 Dz,I32 Du,I32 Dv,I32 Dw,int bMuti) // 求模长
{
	F32 Sxyz,Suvw,Smax;
	F32 dz;

	if(parc->Expand != 1.0 &&  parc->Expand != 5.0) { ESTOP0; parc->Expand = 1.0; } //if(parc->Expand < 1.0 ) { ESTOP0; parc->Expand = 1.0; }
	//if(parc->Expand > 10.0 ) { ESTOP0; parc->Expand = 10.0; }
	dz = FtoINT((F32)Dz/KDZ);
	Suvw = GetDistanceXYZ(Du,Dv,Dw);
	Sxyz = GetArcDistance(parc,dz);
	Smax = GetSxyzMo(Sxyz,Suvw);	//Smax = (Sxyz > Suvw) ? Sxyz:Suvw ;
	Smax *= parc->Expand;	// 以便 与 以 Smax 计算的 Sacc 时间 同  步
	return Smax;
}

//求 dx,dy,dz, Sxyz用作实际距离检测
// 
F32 Get6AxisLineMolen(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand) //laser  求模长
{
	F32 dmlen,Smax;
	F32 mind = 2.0; //4.0; //8.0;//*INFLATE_K;

	if(Expand < 1.0) { ESTOP0; Expand = 1.0; }

	Smax = Get6AxisLineSmax(Dx,Dy,fabs(Dz)+4,Du,Dv,Dw,Expand); // 计算 模长, Dz+4 防止 模长 约分 后 太 小
	dmlen = Smax*2.0; //4.0; // *INFLATE_K;
	if(dmlen < mind) { dmlen = mind; }
	return FtoINT(dmlen);
}

//
F32 Get6AxisArcMolen(ArcPos *parc,I32 Dz,I32 Du,I32 Dv,I32 Dw,int bMuti) // 求模长
{
	F32 Smax;
	F32 dmlen;
	F32 mind = 4; //8.0; // *INFLATE_K;

	if(parc->Expand < 1.0) { ESTOP0; parc->Expand = 1.0; }
	Smax = Get6AxisArcSmax(parc,Dz,Du,Dv,Dw,bMuti); //计算 模长
	dmlen = Smax*2.0; //4.0; // *INFLATE_K;
	if(dmlen < mind) {  dmlen = mind; }
	return FtoINT(dmlen);
}

struct SaccProfile PauseSacc  = { 10000.0,1000,1000,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0 };

//---------S 加速度  运动--------------------
extern void CalculateVxVy(F32 ds,F32 dx,F32 dy,F32 *vx,F32 *vy,F32 vt); // 相似法计算 分速度
extern F32 GetMachineMaxpauseacc();  // 取最大 撞停加速度
//-------- 暂停时  重置 sacc 为 暂停 特性 --------------
void PauseResetSacc(F32 V0,struct SaccProfile * pSacc,int bSacc,F32 acc,F32 vt) // laser  bMiddle 只对 Sacc 有作用
{ //设置 Sacc,Tacc 的加速度 特征
	F32 pauseAcc,Sdec;
	F32 Acc;

	//---------------------------------
	 pSacc->bNoSetAcc = SETACC;	// 重设 SACC
	 pSacc->bPause = 1;	// 设置暂停标志 , 验证用

	 // --- acc ----限最小 0.4G ------
	pauseAcc = FtoINT(400.0/Precision); // 0.2G  2m/ss 1/10 倍
	acc = max(pauseAcc,acc);
	pSacc->pauseacc = acc;
	if(bSacc)	{ if(vt > STARTVEL) ESTOP0; Acc = GetMaxaccByVtV0_Limit(V0,0); } //laser  Sacc 必须 减 速到 0。 则 取  取 最大 允许 的 Acc
	else		Acc = 1000000.0;		// 1M
	Acc = min(pSacc->pauseacc,Acc);
	//if(Acc > 1000000.0)	{ ESTOP0;	Acc = 1000000.0; }
	if(Acc < 1000.0)	{ printf(" PauseAcc_TooSmall ") ; ESTOP0;}
	pSacc->acc = Acc;	//max(pauseAcc,acc);

	//-----Sarcs- 减倬离 计算 -----------
	if(bSacc)
		Sdec = GetGlobalSaccDistanceByV(pSacc->acc,V0,vt);	//laser 计算加速距离  vx = STARTVEL;
	else
		Sdec = GetGlobalTaccDistanceByV(pSacc->acc,V0,vt); // laser
	if(Sdec < 100.0)	Sdec = 100.0;	// 定最小 S 加减速距离
	//-----设置 v0,vt,S_arcs---- w,Sacc_T 由 p->bNoSetAcc= SETACC 设置 ------
	GetSaccProfile_A(pSacc,V0,vt,Sdec,pSacc->pauseacc,bSacc);	// laser  不能用 GetSaccProfile_Mix. 设置 pauseacc,bNoSetAcc,acc,v0,vt,w,S_arcs,Sacc_T,start_T,dt_t,start_v0

}

void GetYunProfile(Saccprofile *pSacc,F32 Vt,F32 Smax,F32 acc,int bSetSacc) //laser  设置 Sacc 时，acc,v0,vt 需正确 .由匀速 Vt 初始 Sacc
{	// 关键: acc,v0,vt
	if(acc < 200.0 || acc > 1100000000.0)   ESTOP0;	// 有错误
	pSacc->bNoSetAcc = !bSetSacc;	//NOSETACC;
	pSacc->S_all	= Smax;
	pSacc->S_arcs 	= Smax;		  	//虚长度
	pSacc->v0		= Vt;
	pSacc->vt 		= Vt;
	pSacc->start_v0 = Vt;
	pSacc->dt_t 	= Smax/Vt;
	pSacc->start_T 	= 0.0;
	pSacc->start_S 	= 0.0;
	pSacc->pauseacc = acc ;
	pSacc->acc 		= acc;
	pSacc->bUsed 	= 1;
	pSacc->Sacc_T 	= pSacc->dt_t;
	pSacc->end_T 	= pSacc->dt_t; // 检测 时 需使用
	//pSacc->bSaccTacc = 0;	// 非 SaccTacc
}


F32 FillSaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc,int bSacc,F32 Sarcs) //laser  计算 Sacc_T, 并 填充 v0,vt,Sarcs,w,dt_t,n
{
	F32 Sacc_T;

	if(v0 < STARTVEL-1)  	ESTOP0;
	if(Vt < STARTVEL-1)	ESTOP0;
	if(fabs(Vt - v0) < MINGRADESPEED)  ESTOP0;  // Error  参数出错
	//----dt_t,Sacc_T---当有 SETACC 时 , dt_t 不需设置. -Smax 含有 Expand 倍数关系,  ----------
	//当有 SETACC , molen==0 时 , dt_t 不需设置 , Sacc_T = GetSACC_T(pSacc->acc,v0,vt);  //计鉙ACC全程时间
	if(bSacc)
		Sacc_T = GetSACC_T(acc,v0,Vt);   //只需要输入 实际速度的1/2 即可，FPGA内部提升 2倍速度。   laser 计 SACC全程时间
	else
		Sacc_T = GetTACC_T(acc,v0,Vt); //CalCulateDt_Tacc只需要输入 实际速度的1/2 即可，FPGA内部提升 2倍速度。 laser

	//  v0,start_v0,bNoSetAcc,dt_t 需计算 ,必须正确 ,匀速  start_v0 == Vt, bNoSetAcc==NOSETACC 才行
	if(acc < MINACC) ESTOP0;  // ERROR 
	//--------赋值 ----------------
	pSacc->S_all		= Sarcs;
	pSacc->S_arcs 		= Sarcs;		  	//虚长度
	pSacc->acc 			= acc;
	pSacc->v0 			= v0;
	pSacc->vt 			= Vt;
	pSacc->start_v0 	= v0;
	pSacc->start_T 		= 0.0;
	pSacc->start_S 		= 0.0;
	pSacc->Sacc_T 		= Sacc_T;
	pSacc->w 			= PI/Sacc_T;
	pSacc->dt_t 		= Sacc_T;
	if(bSacc)	pSacc->n = 0;	// 0--Sacc , 1-- Tacc
	else		pSacc->n = 1;
	return Sarcs;
}



F32 GetProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc,int bSacc) // laser 计算 加减速 形 状 . 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
{	// 匀速 只需 start_v0 == vt 即可
	F32 Sarcs,vx; //dv,Tx,ds,Sacc_ds;

	//-------- 匀速 -----------------
	if(acc > 1000000000.0)  { ESTOP0; acc = 1000000000.0; }	// 出错
	pSacc->vend = Vt;	// 保存 最终速度

	if( v0 != Vt){
		if(fabs(Vt - v0) < MINGRADESPEED-1)  v0 = Vt;	//  Tacc
	}
	if(v0 == Vt) { // 只需设置 vt,start_v0, dt_t,Acc 即可
		GetYunProfile(pSacc,Vt,0.0,acc,0); //laser 由匀速 Vt 初始 Sacc
		return 0.0;
	}

	//---------- 计算 Sarcs -----------
	vx = Vt;
	if(bSacc){
		Sarcs = GetGlobalSaccDistanceByV(acc,vx,v0);	//laser 计算 到该速度 时的 长度 值
	}else
		Sarcs = GetGlobalTaccDistance(acc,v0,vx);	//laser 计算 到该速度 时的 长 值

	//--------赋值 -------------------
	Sarcs = FtoINT(Sarcs);
	FillSaccProfile(pSacc,v0,vx,acc,bSacc,Sarcs); // laser 计算 Sacc_T, 并 填充 v0,vt,Sarcs,w,dt_t,n
	return pSacc->S_all;	// Sarcs;

}

//--- 由公式 Tacc的 s=(Vt*Vt-V0*v0)/2a 及 Sacc 的 s = (Vt*Vt-V0*V0)/(4/pi*a) 得知---
F32 GetMixAcc_BySx(const Saccprofile *pSacc,F32 Sx)
{
	// 在 vt,v0不变的前提下, s 与 a 成 反 比 所以 SaccTacc 重算 acc 时 可以 以 比例 计算 acc
	// kx = Sall*acc, kx = accx*Sx ==> accx = kx/Sx;
	F32 acc,kx;
	if(Sx < 1.0)	{ ESTOP0; return pSacc->acc; }	// 出错
	kx = pSacc->S_all/Sx;
	acc = kx * pSacc->acc;
	//if(kx > 1.5 || kx <0.6) ESTOP0; // 比例太大 , 可能出错

	return acc;
}


void GetSaccProfile_A(Saccprofile *pSacc,F32 v0,F32 Vt,F32 Smax,F32 PauseAcc,int bSacc) //laser 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 由 v0,Vt,Smax 定 SaccProfile
{
	F32 acc;

	// 由 v0,vt --> acc , 然后比较 Acc
	pSacc->vend = Vt;	// 保存 最终速度
	//pSacc->bSaccTacc = 0;
	pSacc->bUsed = 1;
	if(fabs(Vt - v0) < MINGRADESPEED) v0 = Vt;	//限速
	if(v0 == Vt) { // 只需设置 vt,start_v0, dt_t,Acc 即可
		//ESTOP0;
		GetYunProfile(pSacc,Vt,Smax,PauseAcc,0); //laser 由匀速 Vt 初始 Sacc
		return ;
	}
	//----- v0 != vt ------------
	if(bSacc)
		acc = CalCulateAcc_Sacc(Smax,Vt,v0); // laser 计算 sacc, S 加速度检测 when vel==v0 then acc=0; 可能修改 Vt 求s加 速度,
	else
		acc = CalCulateAcc_Tacc(Smax,Vt,v0); // laser 计算 Tacc
	if(acc < MINACC) acc = MINACC;
	pSacc->pauseacc = acc;	// if(acc > pSacc->pauseacc) pSacc->pauseacc = acc;	// 奈笾档?acc
	//---- 置 bNoSetAcc 标志  ---
	//pSacc->bNoSetAcc = SETACC;

	//----dt_t,Sacc_T---当有 SETACC 时 , dt_t 不需设置. -Smax 含有 Expand 倍数关系,  ----------
	//当有 SETACC , molen==0 时 , dt_t 不需设置 , Sacc_T = GetSACC_T(pSacc->acc,v0,vt);  //计鉙ACC全程时间
	FillSaccProfile(pSacc,v0,Vt,acc,bSacc,Smax); // laser 计算 Sacc_T, 并 填充 v0,vt,Sarcs,w,dt_t,n
	if(PauseAcc > 10.0)	pSacc->pauseacc = PauseAcc; // 设置暂停 值
}
//void GetSaccProfile_A(Saccprofile *pSacc,F32 v0,F32 Vt,F32 Smax,F32 PauseAcc,int bSacc) //laser 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 由 v0,Vt,Smax 定 SaccProfile
F32    GetSaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc) //laser 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
{	// 匀速 只需 start_v0 == vt 即可
	if(fabs(Vt - v0) < 1.0 ) { ESTOP0; return 0.0; }	// 速度 出错
	if(acc < MINACC) { ESTOP0; acc = MINACC; }
	pSacc->bUsed = 1;  // added by wuyj 2022.8.12
	return GetProfile(pSacc,v0,Vt,acc,SACCMODE); //计算 Sarcs,Sacc_T, 并 填充 v0,vt,w,dt_t,n
}

F32 GetTaccProfile(Saccprofile *pSacc,F32 v0,F32 Vt,F32 acc) //laser 加 / 减 速都 行. 由 v0,Vt,Smax 定 SaccProfile
{
	pSacc->n = 1; 	// 设为 Tacc 加速
	pSacc->bUsed = 1;  // added by wuyj 2022.8.12
	return GetProfile(pSacc,v0,Vt,acc,TACCMODE); //计算 Sarcs,Sacc_T, 并 填充 v0,vt,w,dt_t,n
}

// Only 换机头补偿用.
BOOL DYunMove_Line6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause,F32 Expand,int bFiledu,F32 Acc)	// 换机头补偿用.  遇暂停  若 En 则直接退出 , 只有允许 暂停时才 会可能返回 暂停
{ // 换机头补偿用.
	struct SaccProfile YunSacc;
	Arcsacc ArcSaccx;
	F32 Smax;

	//------------------------------
	Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,Expand) ; // Need_Z 运动 长度
	//--- 设置 bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 不设置 FPGA. 由 v0,Vt,Smax 设置 YunSacc 参数 值
	GetYunProfile(&YunSacc,vel,Smax,Acc,0);	//laser 设置 bUsed. bNoSetAcc,acc,S_arcs,v0,vt,start_v0,start_T,Sacc_T,w,dt_t 不设置 FPGA. 由 v0,Vt,Smax 设置 YunSacc 参数 值
	ArcSaccx.arc.xe 	= Dx;
	ArcSaccx.arc.ye 	= Dy;
	ArcSaccx.arc.Expand = Expand;
	ArcSaccx.Sacc 		= &YunSacc;

	return DSaccMove_Muti(&ArcSaccx,Dz,Du,Dv,Dw,vel,bEnPause,bFiledu,TACC,COMPATIBLE,LINEMOVE); // 0L 与 SETACC 可保证 dt_t 正确
}


//----------- 公用 -------------------
//#define PANNELMOTION 1	//平嬖硕? 以 X,Y 轴速度 主导
//#define HIGHUMOTION 0	// 高度运动, 以 U 轴 鞯?速度
//BOOL Darc_path_line6_Muti(struct SaccProfile * pSacc,F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 V0,F32 vel,bool bEnPause,F32 dmlen,int bFiledu,int bSacc) // 遇暂停 若 EN 直接返回. 分段 SACC 加俣?
//BOOL DLineMove6_Muti(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand,int bFiledu,int bMuti)  // BASEMOVE bMuti =0 时， Use old calculature.
BOOL DLineMove6_Muti(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand,int bFiledu)  // BASEMOVE bMuti =0 时， Use old calculature.
{ 
	int nRet;
	U32 molen;
	//---------Change to repeat calculate molen for all , changed 2020.5.22 -------------
	MotionVarBlock.plstrig_en = 1;  // 允许脉冲激发

	if(Expand < 1.0) Expand = 1.0;
	molen = Get6AxisLineMolen(Dx,Dy,Dz,Du,Dv,Dw,Expand); //laser  求距离
	nRet = Axis6LineMove(Dx,Dy,Dz,Du,Dv,Dw,vel,(bool)LOADSPEED,molen,bFiledu);  // DLineMove6 非 arc 的 6
  	// *pv0 = vel;
	return nRet;
}

BOOL DLineMove6(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand,int bFiledu) //只用于 高度 落刀, 复位
{ 
	return DLineMove6_Muti(Dx,Dy,Dz,Du,Dv,Dw,vel,Expand,bFiledu); // BASEMOVE  molen=0L 表示 需 计算 模长,bMuti =0 , Use old calculature, 1 molen
}


// 只用于 抬落刀
int bMove6_u = 0;
extern bool Axis6MoveB(bool bXYZMove,bool bUVWMove,bool bArc,bool bLoad);


//----------------------------------------------------------------
//双圆弧插补移
//鸬?x0,y0), 终(xe,ye),旋转Dz步,半径r
//bPos 正方向
//无暂停,无速度计
//noZ  无Z轴运动
//解决了3问题:  1. Dz过大(大于〕? 2. Z速度过快
//未解决: r,x0,y0,xe,ye过大问题,调用该程序前必须先解决过大问
//(x0,y0),(xe,ye)为同坏闶?插入直线插?
//调必氡Ｖa->angle0,pa->anglet隻Pos的恢滦?否则出错
//条件: r>1.0,angle0 != anglet.否虺龃?
//要求跏冀且欢ㄕ?
// 不 移 动 有 延 迟 动 作
//int bNorbbi = 0;
bool DArcMove6_Muti( ArcPos* pa,F32 Dz,F32 Du,F32 Dv,F32 Dw, F32 Vmax,bool bPos,int bFiledu,int bKua)  // BASEMOVE bMuti =0 时， Use old calculature. 10ms/次. 圆弧单步运动 函?
{
	ArcPos marc,arc;

	F32  dx,dy;
	F32	 R,arcs,RR,Dt;
	F32  allangle; //Sxyz,Suvw;
	int  nRet=SUCCEED;
	int bOk;
	U32 molen; //F32 rbbi;


	//---------Change to repeat calculate molen for all , changed 2020.5.22 -------------
	if(pa->Expand < 1.0)  pa->Expand = 1.0;

	//------提高Z轴速度-----让 平面 ----减小模长提高速度--------
	marc = *pa; 
	if(bPos)  //  错 检 测
	{
		if(marc.angle0 >= marc.anglet) 
		{ ESTOP0;	printf(" angle1 error!");}
	}
	else
	{
		if(marc.angle0 <= marc.anglet) 
		{ ESTOP0;	printf(" angle2 error!");}
	}
	marc.x0 = FtoINT(marc.x0);
	marc.y0 = FtoINT(marc.y0);
	marc.xe = FtoINT(marc.xe);
	marc.ye = FtoINT(marc.ye);
	//ESTOP0;
//----------------定 bxyz,buvw, 不 需 要 运 动 则出错   ----------------------
	//arcs = GetArcs(arc.r,marc.angle0,marc.anglet);	//弧长
	dx = (I32)marc.xe - (I32)marc.x0;  // 截断是正确的, 因为 pa 中不允许 有小数 , 否则调用出错
	dy = (I32)marc.ye - (I32)marc.y0; 
	if(dx == 0.0 && dy == 0.0 && Dz == 0.0 && Du == 0.0 && Dv == 0.0 && Dw == 0.0) // 有错误. 无数据 ,
	{ 
		ESTOP0;
		nRet = SUCCEED;
		Dt = MotionDt * 1000000.0;
		if(Dt > 10000.0) Dt = 10000.0;	// 10ms ,最多 10ms
		FPGA_DELAY(Dt);
		return nRet;	
	}
	//------- 计算  arc 用 的 模长 --------------
	molen =Get6AxisArcMolen(&marc,Dz,Du,Dv,Dw,MUTI); // Dz 模长 ， Dz 使用
	allangle = fabs(marc.anglet - marc.angle0);

	//---------- 弧 重新 计算 ------------
	bOk = GetArc(&arc,marc.x0,marc.y0,marc.xe,marc.ye,marc.anglet - marc.angle0); // 计算 r
	if(!bOk || bKua)  {  goto LineMoveLoop; }  // 非 弧 或 跨 象限 则 转 直线

	if(marc.r < 3.0/Precision)
		R = FtoINT(molen/allangle* 0.98 );			// 弧 快 使用
	else if(marc.r < 6.0/Precision)
		R = FtoINT(molen/allangle* 0.99 );			// 弧 快 使用
	else if(marc.r < 12.0/Precision)
		R = FtoINT(molen/allangle );				// 弧 使用
	else
		R = FtoINT(molen/allangle* 1.005 );			// 弧 慢  弧使用

	//R = FtoINT(R*(1.0 + 1.0/marc.r));		// 弧时间 需 略 大

	RR = R;  // 判断 转为 直线插补 的依据

	//---------------转到同向-----曰∥?----------------------------
	if( IsSameDirectionB(&marc,bPos) != 1) // 非同象限 则出错
	{ ESTOP0; nRet = FUNCCALLERROR; return nRet; }
		
	//-------------距离太短则 转bKua 表示 跨 象限， 需 直线 运动 --------------
	arcs = GetArcs(marc.r,marc.angle0,marc.anglet);   // Dz 使用 用
	// r 太大 或 小. 或 dx,dy 值太小, arc误差太大, 所以转为   转为 直线
	if(bKua || arcs < MINARCS  || (RR>MAXMOTION_R) || marc.r > MAXCIRCLE_r
	   || fabs(dx) <= 2.0 || fabs(dy) <= 2.0) // r 太大/小. 或 dx,dy 值太小, arc误差太大, 所以转为  转为 直线
	{
LineMoveLoop:
		nRet = Axis6LineMove(dx,dy,Dz,Du,Dv,Dw,Vmax,(bool)LOADSPEED,molen,bFiledu);  //  DLineMove6 非 arc 的 6
		// *pv0 = Vmax;
		if(nRet != SUCCEED)  return nRet;	// 
	}
	else
	{
		if(Axis6ArcMove(&marc,R,Dz,Du,Dv,Dw,Vmax,1,molen,arcs,bFiledu) != SUCCEED) goto queueover;  //   arc 的 6 轴运动
		// *pv0 = Vmax;
	}
	return SUCCEED;

queueover:
	//
	MachineRdy = 0;		//机器未准负?
	return 	QUEUEOVER;
}



// 设置 弧 已到 位置
void SetArcSaccPoint(struct arcsacc *p, ArcPos  *parc,int barc0,I32 z,I32 remz,I32 remu,I32 remv,I32 remw,F32 vx,I32 remx,I32 remy) //设置 弧 已到 位置
{
	int bp0 = (barc0 & 0x01);
	int barc = (barc0 & 0x06);
	//----- 恢帽４ ------
	if(bp0 == ARC0)	{// 0 点
		p->xt = parc->x0;
		p->yt = parc->y0;
		p->anglex = parc->angle0;	//当前角
	}else {
		p->xt = parc->xe;
		p->yt = parc->ye;
		p->anglex = parc->anglet;	//当前角
	}
	//-----本体保存 --------
	if(barc == SARCALL) // 只保存 arc
		p->arc = *parc;

	if(barc == SARCE)	// arce
	{
		p->arc.x0 = p->xt;
		p->arc.y0 = p->yt;
		p->arc.angle0 = p->anglex;
	}

	p->zt = z;		//已走过的z
	p->remx = remx;	//p->arc.xe - p->arc.x0;
	p->remy = remy;	//p->arc.ye - p->arc.y0;
	p->remz = remz;	
	p->remu = remu;
	p->remv = remv;
	p->remw = remw;	
}



//-------- 跨象限 校正, 保证不 跨象限 --------
bool DeffQuadrantCorrect(ArcPos *pArc,int bPos) // 计算 angle,anglet,xe,ye,跨象限 校正, 保证不 跨象限,
{
	F32 angle0,anglet;
	F32 px,py;

	angle0 = pArc->angle0;
	anglet = pArc->anglet;
	if( -1 == IsSameDirectionB(pArc,bPos) )	//跨象限
	{
	//----------------计算座标-, 使之 不 跨 象限 --------------------
		GetXianPoint(pArc->x0,pArc->y0,bPos,pArc->r,&px,&py);	// 取  终 点 象限 点
		anglet = GetCutDirectionA(px,py,0);   //  度  , 计算 角度, 行∈ 便于精确 计算
		if(bPos) //保证angle0,anglet与bPos的
		{	while(anglet<angle0) anglet += 2.0*PI;}
		else
		{	while(anglet>angle0) anglet -= 2.0*PI;}
		// 修改 弧终点
		pArc->angle = anglet - angle0; // 圆心角
		pArc->anglet = anglet;
		pArc->xe = FtoINT(px);
		pArc->ye = FtoINT(py);
		// 返回
		return 1;	// 跨 象限
	}
	return 0;	// 同 象限
}

//--------- 计算 起距离 ---------
F32 GetDECorINC_startS(struct SaccProfile * pSacc,int bSacc)	// 取 起点 距离
{
	F32 V0,vel;
	int bDec,bYun=0;
	F32 start_S;
	//------ V0  --------------------
	V0 = pSacc->start_v0;	// 本次起速度 .  pSacc->v0;	// 整段起始速度.  pSacc->start_v0; // 本次起速度
	vel = pSacc->vt;
	//-------- 6 要素: v0,vt, Sacc_T,start_T, dt_t,S_arcs , 渲?start_T 与 Sacc_T 设置辈哦?------
	if(V0 == vel)		  			  { bDec = YUNVELOCITY;bYun = 1; }// 匀速
	else if(V0 > vel )					bDec = DECVELOCITY;	// 1 减速
	else								bDec = INCVELOCITY;  // 0 加速
	//------ Sarc_T, v0,vt,vel,S_arcs  , acc 合法性检测 ------Sacc 有 v0, acc, S_arcs 3 个作用 ------
	if(bYun){	// 均速
		start_S = V0 * pSacc->start_T;
	}else if(bSacc){ // Sacc 检测
		if(pSacc->start_T == 0.0)  
			start_S = 0.0;
		else
			start_S =	GetDistance_Sacc(pSacc,pSacc->start_T); 	// laser  S 加速度   已走 的 虚 轴 长 度
	}else{   // Tacc 检测
		start_S	= GetSx_Tacc(pSacc->acc,pSacc->v0,pSacc->start_T,bDec); // 此时的 Sacc_T 为 ptall  全时
	}
	return start_S;
}

//--------------------------------------
bool DSaccMove_Muti(struct arcsacc *p,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,bool bEnPause ,int bFiledu,int bSacc,int bMuti,int bLine ) // bMuti =0 时， Use old calculature.
{

	struct SaccProfile *pSacc = p->Sacc;
	ArcPos *parc = &p->arc;
	F32 	V0; //= pSacc->start_v0;
	F32		dt,vx,dtall; 
	F32		dz,du,dv,dw,zx,su,sv,sw;
	F32		z0,su0,sv0,sw0,angle0,Smax;
	F32		k,sumdt;
	F64		tt; // tt 只用于计算 速度
	F32     allArcs,dtangle,allangle;
	int 	bPos,n,nRet=SUCCEED;
	int 	bDec,bYun = 0;
	int 	bSetSacc = !p->Sacc->bNoSetAcc;
	F32 	tagT,start_T,start_S,end_S;
	//F32 	sMolen,sMolen0,Molen;	// 模长
	I32 	tagx,tagy,tagz;
	F32 	Dx,Dy,sx0,sy0,sx,sy,ddx,ddy;
	F32		remx,remy;//暂停用
	F32 	rem_real,rem_this;
	ArcPos  arc,arc1;
	int 	bKua;

	//-------------------
	Dx = p->arc.xe - p->arc.x0;
	Dy = p->arc.ye - p->arc.y0;
	if(bLine) {Dx = p->arc.xe; Dy = p->arc.ye; p->arc.x0 = 0.0; p->arc.y0 = 0.0;}
	tagx = Absx+ (I32)Dx;
	tagy = Absy+ (I32)Dy;
	tagz = Absz+ (I32)Dz;
	//--------arc 起始位置, 暂停用 ---- 保存起始位置 ----------------
	p->xt = parc->xt = parc->x0;
	p->yt = parc->yt = parc->y0;
	if(bLine) { p->xt = 0.0; p->yt = 0.0;}
	p->anglex = parc->angle_t = parc->angle0;
	p->zt = 0L;
	p->remx = Dx;
	p->remy = Dy;
	p->remz = Dz;
	p->remu = Du;
	p->remv = Dv;
	p->remw = Dw;
	//------ 轴长计算 , 由于  后面 重新 模长, 此 处 不需要 -----------
	if(bLine)
		Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,parc->Expand); //  缶嗬?
	else
		Smax = Get6AxisArcSmax(parc,Dz,Du,Dv,Dw,bMuti) ; // Ignor_Z 求 总长. Smax 为 总

	if(Smax < 1.0)  { ESTOP0; return FUNCCALLERROR; } 	// 距离为 0 则出错
	//------ V0 合法性检测 --pSacc 中 v0,acc,S_arcs,Sacc_T 4 个量 --------------------
	V0 = pSacc->start_v0;	// 本次起速度 .  pSacc->v0;	// 整段起始速度.  pSacc->start_v0; // 本次起速度
	//if(V0 > STARTVEL+200.0 && fabs(V0 - Mvt) > 1000.0) ESTOP0;	// 必须采用 1000 判断, 因为  ?1000 ?

	//-------- 6 要素: v0,vt, Sacc_T,start_T, dt_t,S_arcs , ?start_T 与 Sacc_T 设置辈哦?------
	if(V0 == vel)		  			  { bDec = YUNVELOCITY;bYun = 1; }// 匀速
	else if(V0 > vel )					bDec = DECVELOCITY;	// 1 减速
	else								bDec = INCVELOCITY;  // 0 加速
	if((parc->anglet - parc->angle0)>0.0)	bPos = POSITIVE;
	else							   		bPos = NEGATIVE;

	//------- 需 先 设置 S 加速度 模型 , 因为需初始化 Sacc 中的一些量 ------------
	if(bSetSacc)  // 不 修改 dt_t  段时间 ,必须 初始 start_v0,dt_t,start_T
	{  // 设置时 设置 start_v0,start_T 的值 , 但不设置 dt_t
		if(laserPara.bDotPwr && laserPara.bLaser_en) { ESTOP0; printf(" Scan_Acc_Err "); }  // 扫描模式 不需要加速度
		if(bSacc)
		{
			if(p->Sacc->bUsed == 2) {
				if( p->Sacc->start_T == 0.0) ESTOP0;	//出错
				SetSaccProfile_A(p->Sacc,SACCMIDDLE);   // 中 间 设置 Sacc  SACCMIDDLE
			}else{
				if( p->Sacc->start_T != 0.0) ESTOP0;	//出错
				SetSaccProfile_A(p->Sacc,SACCSTART); 	//设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型
			}
		}else { //Tacc
			SetTaccProfile(p->Sacc); }	//设置 w,start_T,Sacc_T 值, 并送入FPGA, 需加减速则需要计算S模型

	}
	//----- 检测 Arc 的正确 -----------
	if(!bLine){ // 定  parc->xt,yt .圆弧 当前点 ( 非直线 )
		//-----检测 xe,ye,x0,y0, 并 确定 xt,yt = (x0,y0) 并 检测 -----
		parc->xt = FtoINT((parc->r)*cos(parc->anglet));
		parc->yt = FtoINT((parc->r)*sin(parc->anglet));
		if(labs(parc->xt - parc->xe)>1 || labs(parc->yt - parc->ye)>1) { ESTOP0;   }
		parc->xt = FtoINT((parc->r)*cos(parc->angle0));
		parc->yt = FtoINT((parc->r)*sin(parc->angle0));
		if(labs(parc->xt - parc->x0)>1 || labs(parc->yt - parc->y0)>1) { ESTOP0;   }
		parc->xt = parc->x0;
		parc->yt = parc->y0;	
	}
	//-- 时间检测. 7 要?acc, v0,vt, start_T, Sacc_T, dt_t,S_arcs  , acc,v0,vt,dt_t 先定, start_T , Sacc_T,S_arcs 设置时才定, ------
	if(bYun) {// 匀速pSacc->vt
		tagT = pSacc->dt_t;
		start_T = 0.0;
	}else{ // 非匀 速
		tagT = pSacc->start_T + pSacc->dt_t; // 要到的 时间 , 只 用于检测
		if( tagT > (pSacc->Sacc_T+ 0.0005) ) { ESTOP0; ssprintf(" T_ERR "); }  // 时间 出错 检
		start_T = p->Sacc->start_T;
	}
	//------ Sarc_T, v0,vt,vel,S_arcs  , acc 合法性检测 ------Sacc 有 v0, acc, S_arcs 3 个作用 ------
	if(bYun){	// 均速
		allArcs = V0 * pSacc->dt_t;	// 运动
		start_S = 0.0;
		end_S	= V0 * tagT;
		//vLast 	= V0;
	}else if(bSacc){ // Sacc 检测
		vx = GetVelocity_Sacc(pSacc,tagT,bDec);	//求0-t时刻的速度(0<t<SACC_T)
		if( fabs(vx - vel) > 200.0) { /*ESTOP0;*/ ssprintf(" Vt_ERR ");} // 速度检测
		//---- 模型 距离 计算 -------
		allArcs	= GetDistance_Sacc(pSacc,tagT); 	// S 整段加速 距离. 需 走 的 虚 轴 长 ?
		if(allArcs > pSacc->S_arcs+10.0 ) { ESTOP0; ssprintf(" AS_ERR ");} // 目标距离检测
		if(pSacc->start_T == 0.0)  
			start_S = 0.0;
		else
			start_S =	GetDistance_Sacc(pSacc,start_T); 	// S 加速度   已走 的 虚 轴 长 度
		if(fabs(start_S - pSacc->start_S) > 30.0)  { ESTOP0; }  // 可能 出错
		end_S	= allArcs;	//GetDistance_Sacc(pSacc,(pSacc->start_T+ pSacc->dt_t)); 	// S 加速度 本段 需 走 的 虚 轴 长 度
		allArcs = end_S - start_S;
		//vLast = GetVelocity_Sacc(pSacc,start_T,bDec);	//求0-t时刻的速度(0<t<SACC_T)
	}else{   // Tacc 
		vx = GetVx_Tacc(pSacc->acc,pSacc->v0,tagT,bDec);
		if( fabs(vx - vel) > 10.0) { ESTOP0; ssprintf(" Vt_ERR ");} // 速燃觳?
		//---- 模型 距离 计算 -------
		allArcs	= GetSx_Tacc(pSacc->acc,pSacc->v0,tagT,bDec); // 此时的 Sacc_T 为 ptall  全时
		if(allArcs > pSacc->S_arcs+10.0 ) { ESTOP0; ssprintf(" AS_ERR ");} // 目标距离检测
		start_S	= GetSx_Tacc(pSacc->acc,pSacc->v0,start_T,bDec); // 此时的 Sacc_T 为 ptall  
		end_S	= allArcs;
		allArcs = end_S - start_S;
		//vLast = GetVx_Tacc(pSacc->acc,pSacc->v0,start_T,bDec);
	}
	//------ 距离检测 -------
	if(allArcs <= 0.0)	{ESTOP0;	return FUNCCALLERROR; }// 返回调用参数有错误
	/*if(fabs(Smax - allArcs)> 200.0)  ESTOP0;	*/ // 需 走 的 距 离 ,与 Smax  差 太 大, 表 示 需 ?意

	//-------- 跨 相象 提前 处理 ----------
	allangle = parc->anglet - parc->angle0 ; // 对弧, 直线 时无用  , 只?距离有关, 与 Sacc 脱钩
	if(bYun) dtall = Smax/vel;			//   匀速 计 算 时 间
	else	 dtall = p->Sacc->dt_t;	//Sacc_T;	// S 加速度 或 T 加速度 时间
	p->dtall = 0.0; //旧程序段 , 已用过的时间
	arc  = *parc;	// 初始  arc , 动时要用

	//------ 段数 计算 -------------
	CmdTime = GetCmdTime(dtall,max(V0,vel)); // 返回 s units: s
	n = (int)(dtall/CmdTime);	// 5.988ms
	if(n<1)  n=1;
	dt = dtall/n;		//
	MotionDt = dt;	//
	//--------时间 ? 距离点 初始 --------------
	p->dtall = 0.0; //旧程序段 , 已用过的时间
	angle0 = parc->angle0; //旧程序段
	sumdt = 0.0;	// 本次 已 时间
	sx0 = sy0 = z0 = su0 = sv0 = sw0 = 0.0;
	p->dels = 0.0;	// 暂停后 检测需使用
   //--------- 运 动 -----------------
   for( ;n>0;n--)  // sacc
   {
		TSK_yield_TSK();
		if((nRet = GetAlarm()) != SUCCEED ) goto FailOut;	
		if(MPause && bEnPause) 
		{
			if(bDec == DECVELOCITY)	{// 减速可能不退出 暂停
				if(p->Sacc->acc < 80000.0) // 加速度太小 则出口
		  			goto Pauseloop;   //减速加 	//允许暂停
			}else{
		  		goto Pauseloop;   //减速加 	//允许暂停
			}
		}
		//-------- 求  距 离 ( dels) -------------
		if(n == 1) {// 最后一次
			p->dtall = dtall;	// 已用过的时间
			p->dels = Smax; 
			tagT = p->dtall+start_T;
		}else {
			p->dtall += dt;	// 目标 时间
			tagT = p->dtall+start_T;
			if(bYun)	p->dels = p->dtall * vel;  // 此 dtall 为已 耗时
			else		{
				if(bSacc)  //  距离才正确
					p->dels = GetDistance_Sacc(p->Sacc,tagT)     ;//0-t的距离(t<SACC_T全程时?----------
				else	// Tacc
					p->dels = GetSx_Tacc(p->Sacc->acc,p->Sacc->v0,tagT,bDec)   ;//0-t的距离(t<SACC_T全程时?GetDistance_Tacc----------
			}
			p->dels -= start_S; if(p->dels < 0.0) ESTOP0; // ERROR 
		}
		MotionDt = p->dtall - sumdt;	//运动时间 sumdt 只用于计算 MotionDt
		if(MotionDt < 0.0)	{ ESTOP0; MotionDt = 0.0;}	// 出错
		sumdt = p->dtall;	// 保存目标 时间, sumdt 只扑?MotionDt 而设
		//---------求角 已angle0,anglet --------------------
		if(n == 1)	{// 最后一 段 弧
			k = 1.0;
			if(!bLine) arc.anglet = p->arc.anglet;	//angle0 + dtangle;  // angle0 不变化, 计算终点 xe,ye 用
			//--------  xe,ye-------------------------
			arc.xe = p->arc.xe;	// 直线 与 Arc 同
			arc.ye = p->arc.ye;
		}else{  // 中间段 ( 非最后一段 )
			k = p->dels/Smax;
			if(bLine){ // 直线
				arc.xe = FtoINT(Dx * k);	//取整
				arc.ye = FtoINT(Dy * k);

			}else{ // 弧
				dtangle = k * allangle; //p->dels * k1;	// 移动角
				arc.anglet = angle0 + dtangle;  // angle0 不变化, 计算终点 xe,ye 用
				//--------  xe,ye-------------------------
				arc.xe = (p->arc.r)*cos(arc.anglet);
				arc.ye = (p->arc.r)*sin(arc.anglet);
				arc.xe = FtoINT(arc.xe);	//取整
				arc.ye = FtoINT(arc.ye);
			}
		}
		//--- 不允许 跨象限 -----
		tt = p->dtall+start_T;	// 时刻 , 只 用于计算 速度
		bKua  = 0;	// 跨 象限 标志 清 0
		if(!bLine){  // 圆弧 跨象限处理
			arc1 = arc;	// 初始  arc , 动时要用
			if(DeffQuadrantCorrect(&arc,bPos))	// 计算 angle,anglet,xe,ye,跨象限 校正, 保证不 跨象限,
			{
				F32 dt1,dt2,k1,tx,dels;
				//---- 重算 k, p->dels,tt  值 ----
				k1 = k; tx = tt;dels = p->dels;
				dtangle = arc.anglet - angle0;
				k = dtangle/allangle;  // 重算 k
				if(k < 0.0) ESTOP0;	// 出错
				p->dels = Smax * k; 	// 反算 出 p->dels
				if(bYun){		// 计算 目标时刻 tt, 用于下徊郊扑?速度?
					tt = p->dels/vel;	// 反算 出 tt
				}else if(bSacc)	{ // Sacc
					GetSacc_t_MutibyS(p->Sacc,0.0,(p->dels+start_S),&tt); //p->dtall 节省计闶奔?用, tt 是终点时间, 计算速度用
				}else{ // Tacc
					tt = GetTacc_t_Muti((p->dels+start_S),p->Sacc->v0,p->Sacc->acc,bDec); // 注: 该函数需测试 正确性
				}
				//-------- 判断 ------------
				dt1 = p->dtall+ start_T- tt;
				dt2 = dt - dt1;
				//ESTOP0;	// 出错
				//if(dt1 < 0.0001)	{ if(dt1 < -0.0001)  ESTOP0; bKua = 1; arc = arc1; k = k1; tt = tx;p->dels = dels; } //转为 line
				//if(dt2 < 0.0001)	{ if(dt2 < -0.0001)  ESTOP0; bKua = 1; arc = arc1; k = k1; tt = tx;p->dels = dels; } //转为 line
				if(!bKua){ // 重新 分 段 ，不 再 跨 象限
				//--- 还原 sumdt, p->dtall,n , 在 跨 象限处 重新分段  ----
					sumdt = p->dtall - MotionDt;	// 还原 sumdt, 重新计算 MotionDt 用 , 上次 tt
					p->dtall -= dt; // 时间 还原
					n++;	// 次数还原
					//----- 算 时间 -------------
					tagT = p->dtall+start_T; // 起 始 时 间
					MotionDt = tt - tagT;	//MotionDt = tt - sumdt ;	// 重设 运动时间
					sumdt += MotionDt;	// 保存 时间 实际值
					tagT = tt ; // 保存时刻
					if(MotionDt < 0.0) { ESTOP0; MotionDt = 0.0;} // 出错
				}
			}
		}
		//--------- z,u,v,w 绝?量 --------------------
		sx = arc.xe;	// 已取整  上面已 计算好
		sy = arc.ye;
		zx = FtoINT(k * Dz);
		su = FtoINT(k * Du);
		sv = FtoINT(k * Dv);
		sw = FtoINT(k * Dw);
		//sMolen = FtoINT((F32)molen *k);
		//----------求 速度 Mvt--------------
		if(n==1 ) 			{ vx = vel; if( k!= 1.0)  ESTOP0;} // 最后一次 , 速度 变化 为 vel
		else if(bYun)		{ vx = vel; }
		else{	
			if(bSacc)
				vx = GetVelocity_Sacc(p->Sacc,tt,bDec);	//p->dtall, 不跨象限时 ,dtall==tt. 求0-t时刻的速度(0<t<SACC_T)
			else
				vx = GetVx_Tacc(p->Sacc->acc,p->Sacc->v0,tt,bDec); //p->dtall, 不跨象限时 ,dtall==tt.
			if(bDec )//限速
			{	if(vx < vel) vx = vel;	  }  // ESTOP0;
			else
			{	if(vx > vel) vx = vel;	  } // ESTOP0;
		}
		//----- 相对量 计算 ---------
		ddx = sx - sx0; // 直线要用
		ddy = sy - sy0; // 
		dz = zx - z0;	// 已取整
		du = su - su0;
		dv = sv - sv0;
		dw = sw - sw0;

		//------移 动 ----------------------------
		// 会 处理 arc.xe == arc.x0 && arc.ye == arc.y0 情况, 全 0 情况也能处理
		if(bLine ){	// 直线
			if(DLineMove6_Muti(ddx,ddy,dz,du,dv,dw,vx,arc.Expand,bFiledu) != SUCCEED) goto  queueover;//BASEMOVE  bMuti =0 时， Use old calculature.
		}else{
			if(DArcMove6_Muti(&arc,dz,du,dv,dw,vx,bPos,bFiledu,bKua) != SUCCEED)  goto  queueover;//BASEMOVE 返回
		}
		Marcx0 	= Marcxe;
		Marcy0	= Marcye;
		Mv0  	= vx;
		//---- 弧 保存当前位置 -------
		p->Sacc->start_S 	= p->dels+start_S;
		p->Sacc->start_v0 	= vx;	// 暂停 时需用到 起点 速度
		p->Sacc->start_T 	= tagT;	// 暂停 时需用到 start_T
		parc->xt 			= arc.xe; // 直线也是 正返
		parc->yt 			= arc.ye; // 直线也是 正确的
		parc->angle_t 		= arc.anglet; // 直线不需要
		//--------- 为 下  一 次 准 备 ----------------
		arc.x0 		= arc.xe;	//弧
		arc.y0 		= arc.ye;	// 弧
		arc.angle0 	= arc.anglet;  //弧
		sx0			= sx;
		sy0			= sy;
		z0  		= zx;
		su0 		= su;
		sv0 		= sv;
		sw0 		= sw;
		//sMolen0		= sMolen;
	}


	//--------SUCCEED 测试座标 ----------
	if( tagx != Absx || tagy != Absy) ESTOP0;
	TSK_yield_TSK();
	//---- 乘余 距离 -----
	if(bLine){
		remx = Dx - sx0;
		remy = Dy - sy0;
	}else{
		remx = p->arc.xe-p->arc.xt;
		remy = p->arc.ye-p->arc.yt;
	}
	//---- 总剩余距离 --------
	if(p->Sacc->rem_S < p->dels ) { if( p->Sacc->rem_S - p->dels < -50.0) ESTOP0; p->Sacc->rem_S = p->dels;  }
	p->Sacc->rem_S -= p->dels;	// succeed 计算剩余距离
#define SAVECURRENTPOSITION(VAR)	do{ \
	/*---- 转移当前位置 ----------*/\
	VAR->xt 		= VAR->arc.xt; /* 直线也正确*/ \
	VAR->yt 		= VAR->arc.yt; /* 直线也正确 */ \
	VAR->anglex 	= VAR->arc.angle_t;	/*当前角*/\
	/*--- 将?起点移到 当前位置 ---直线不需 要---*/\
	VAR->arc.x0 	= VAR->xt;\
	VAR->arc.y0 	= VAR->yt;\
	VAR->arc.angle0 = VAR->anglex;\
	/*--- 保存 直线 正确 xe,ye----*/\
	if(bLine) {VAR->arc.xe = remx;\
	VAR->arc.ye = remy;}\
	/*--- 保存剩余距离 ----------*/\
	VAR->zt = z0;		/*已走过的z*/\
	VAR->remx = remx;	\
	VAR->remy = remy;	\
	VAR->remz = Dz-z0;	\
	VAR->remu = Du-su0;\
	VAR->remv = Dv-sv0;\
	VAR->remw = Dw-sw0;\
	\
}while(0)

	SAVECURRENTPOSITION(p); //设置当前位置为起? 并计算保存 Ｓ?距离
	return SUCCEED;
queueover:
	MachineRdy = 0;		//机器未准负
	return QUEUEOVER;

Pauseloop: // 需设 萃５ Sacc 值
	if(bLine){
		remx = Dx - sx0;
		remy = Dy - sy0;
	}else{
		remx = p->arc.xe-p->arc.xt;
		remy = p->arc.ye-p->arc.yt;
	}
	SAVECURRENTPOSITION(p); //设置当前位置鸬? 并计算保存 剩余 距离

	//设置 Sacc,Tacc 的加速度 特征
	if(bLine)
		rem_real = Get6AxisLineSmax(remx,remy,p->remz,p->remu,p->remv,p->remw,p->arc.Expand) ; //  实际 剩余距离. 含 Expand 的乘积
	else
		rem_real = Get6AxisArcSmax(&p->arc,p->remz,p->remu,p->remv,p->remw,bMuti) ; //  实际 剩余距离. 含 Expand 的乘积
	rem_this = Smax - p->dels;
	if(fabs(rem_real - rem_this) >2.0)	ESTOP0;	// 剩余 距离 不等则出错
	if(p->Sacc->rem_S - p->dels < -1.0) ESTOP0;  
	p->Sacc->rem_S -= p->dels;	// Puase 计算剩余距离
	 
	
	if(Dz != p->zt + p->remz) ESTOP0;
	if( tagx != (Absx+ (I32)remx) || tagy != (Absy+ (I32)remy) || tagz != (Absz+p->remz)) ESTOP0;
	return SUCCEED;
FailOut:
	return nRet;	//return ALMOREMEGENCY;

}


//----------------------------------
//void Zcheck(F32 targetZ,F32 remz)  // Z 检测 用
//{	F32 deffz = FtoINT(targetZ - Absz - remz);
//	if(deffz != 0.0)
//	{ ESTOP0;	ssprintf("Deg Err:%3.0f",deffz); }
//}

//------------------ 防止 rem 检测出错---------------------
void IniPx_Rem(struct arcsacc *p,F32 Dz,F32 Du,F32 Dv,F32 Dw,int bLine)  // 防止 rem 检测出错
{
	I32  dx,dy;
	if(bLine){
		dx = p->arc.xe ;
		dy = p->arc.ye ;
	}else{
		dx = p->arc.xe - p->arc.x0;
		dy = p->arc.ye - p->arc.y0;
	}
	p->zt = 0;		//已走过的z
	p->remx = dx;
	p->remy = dy;
	p->remz = Dz;
	p->remu = Du;
	p->remv = Dv;
	p->remw = Dw;
}

//-----  线段 扫描 运动 -------------
bool Line_Yun_Scan_Muti(F32 Dx,F32 Dy,F32 Dz,F32 Vt)
{
	int nRet=SUCCEED;
	F32 Smax;



	//--- 硬件报警 判断 ----------
	nRet = GetAlarm();
	if(nRet != SUCCEED) return nRet;

	//---------------- 同 步 FPGA 速 度 (低速度同步)---------
	SynSpeedMove(Vt);	// SynSpeedMove_6(AxisX,v0); // v0 Mvt 同步 , 速度同步 SynSpeedMove_6

	//------- 运动 arc,line 运动 -------
	Smax = Get6AxisLineSmax(Dx,Dy,Dz,0,0,0,1.0); //
	MotionDt = Smax/Vt;	//

	if(DLineMove6_Muti(Dx,Dy,Dz,0.0,0.0,0.0,Vt,1.0,0) != SUCCEED)   {
		MachineRdy = 0;		//机器未准备好
		return QUEUEOVER;;//BASEMOVE  bMuti =0 时， Use old calculature.
	}
	if(MPause ) 	return PAUSE;
	//---------------------------------

	return SUCCEED;
}

//----- 圆弧运动 -------------
bool Darc_sr_path_A_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 Vt,bool bEnPause,int bFiledu,int bSacc,int bMuti,int bLine)
{
	int nRet=SUCCEED;
	F32 v0;
	I32 tarx,tary,tarz;
	I32 dx,dy;



	//--------- 测试用 ----------
	if(bLine){
		dx = p->arc.xe;
		dy = p->arc.ye;
	}else{
		dx = p->arc.xe - p->arc.x0;
		dy = p->arc.ye - p->arc.y0;
	}
	tarx = Absx_val+ (I32)dx;
	tary = Absy+ (I32)dy;
	tarz = Absz+ (I32)Dz;
	//---------------- 初始化 rem, 防止 检测  rem 出错 ------------
	IniPx_Rem(p,Dz,Du,Dv,Dw,bLine);	// 初始化 rem, 防止 检测  rem 出错

	//----------------速度--合法性判断 -----------------------------16760000---
	v0 = p->Sacc->start_v0;
	if(v0 < MINVEL-1 || Vt < MINVEL-1 ) {ESTOP0; } // 速度 出错


	//--- 硬件报警 判断 ----------
	nRet = GetAlarm();
	if(nRet != SUCCEED) return nRet;

	//---------------- 同 步 FPGA 速 度 (低速度同步)---------
	SynSpeedMove(v0);	// SynSpeedMove_6(AxisX,v0); // v0 Mvt 同步 , 速度同步 SynSpeedMove_6

	//------- 运动 arc,line 运动 -------
	nRet = DSaccMove_Muti(p,Dz,Du,Dv,Dw,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine); //  暂停  重置 p->Sacc

	//---------------------------------
	if(nRet == QUEUEOVER)	MachineRdy = 0;		//机器未准备好

	//---------- 测试 暂停 用 ----------
	if(nRet == SUCCEED && !MPause)
	{
		if( tarx != Absx_val || tary != Absy || tarz != Absz) ESTOP0;
	}

	return nRet;	
}


// 调用前 必须 保证 p, 与 p2 相同， Sacc 指针 除外
void GetPauseMolenAndConvert_Db(Arcsacc *p, F32 *pDz, F32 *pDu, F32 *pDv, F32 *pDw, F32 *vel,int bMuti,int bLine,
								Arcsacc *p2,F32 *pDz2,F32 *pDu2,F32 *pDv2,F32 *pDw2,F32 *vel2
	)// 转换 为 pause 之 Sacc,dx,dy,dz,du,dv,dw.并返回 molen
{
	F32 vt,V0;
	F32 Dx,Dy,Dz,Du,Dv,Dw;
	F32	Smax,start_S,needed_S,needed_s2,Smax2;
	F64 tt,dt_t;
	F32 dtangle;
	F32 bbi;
	int bSacc;	//,bMiddle ;
	F32 pauseacc;

	//----------取 Dx,Dy,Dz,Du,Dv,Dw -----------------
	p2->Sacc->bUsed = 0; // 第 2 段 先清 0
	Dz = *pDz; Du = *pDu; Dv = *pDv; Dw = *pDw;
	Dx = p->arc.xe - p->arc.x0;
	Dy = p->arc.ye - p->arc.y0;
	if(bLine)	{ Dx = p->arc.xe; Dy = p->arc.ye; }
	//----------计算 Smax 距离 -------------------
	if(bLine)	Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,p->arc.Expand);
	else		Smax = Get6AxisArcSmax(&p->arc,Dz,Du,Dv,Dw,bMuti); //Muti
	if( p->Sacc->rem_S - Smax < -2.0)	ESTOP0; // 剩余值 有错误
	//---- sacc 指针 , 改用 Pause Sacc --------
	//bMiddle = 0;  // 只对 Sacc 作用 ， 对 Tacc 无效
	if(!PauseSacc.bPause)	{ 	// 未设置Sacc则返回
		pauseacc = FtoINT(p->Sacc->pauseacc);
		PauseSacc.rem_S = p->Sacc->rem_S;	// 总剩余长度
		if(BarrierType != 0)
			pauseacc = FtoINT(GetMachineMaxpauseacc());  // 取最大  撞停加速度
		// 根据 速度 确定 是否 Tacc 或 Sacc
		if(Mvt > 120000.0)  { // Tacc 降到  50k
			bSacc = 0;  // Tacc
			vt = 50000.0;	// 50k
			PauseResetSacc(Mvt,&PauseSacc,bSacc,pauseacc,vt); //   sr_arc6.  v0,vt,S_arcs,start_T,start_v0 重置 sacc  ,0.0 已走距离
		}else{		// Sacc 降到 0
			V0 = Mvt; //if(bPN_WMove && (xyzMoveSpeed < GetManbiteCurrentVel()) ) {  V0 = xyzMoveSpeed; if(V0 < STARTVEL+200) V0 = STARTVEL+200;  }
PauseAccsetLoop:
			bSacc = 1;  // Sacc
			vt = STARTVEL;
			PauseResetSacc(V0,&PauseSacc,bSacc,pauseacc,vt); //   sr_arc6.  v0,vt,S_arcs,start_T,start_v0 重置 sacc  ,0.0 已走距离
//			if(bMiddle){ // 中点 需设置 起始时间
//				//ESTOP0;
//				PauseSacc.start_v0 = Mvt; // 超始速度
//				PauseSacc.start_T = PauseSacc.Sacc_T/2.0;
//				PauseSacc.start_S = GetDECorINC_startS(p->Sacc,bSacc);	// 起点距离
//				PauseSacc.bUsed = 2;	// 保存  中间 标志
//			}
		}
	}else{//------ v0 ------------
		if( fabs(PauseSacc.rem_S - p->Sacc->rem_S) > 100.0) ESTOP0;	// 剩余值 有错误
		if(PauseSacc.start_v0 < STARTVEL + MINGRADESPEED) ESTOP0;	// 出错
		if(PauseSacc.n == 1 )	bSacc = 0;	// Tacc
		else					bSacc = 1;  // Sacc
		if(bSacc == 0 && Mvt < 70000.0 ) { /*bMiddle = SACCMIDDLE;*/ pauseacc = FtoINT(PauseSacc.acc);	goto PauseAccsetLoop;}	// 小速度则  Tacc 转 Sacc 设置
	}
	//-----Sarcs- 减速距离 计算 -----------
	p->Sacc = &PauseSacc;	// 使用  pause 专用 sacc
	start_S = GetDECorINC_startS(p->Sacc,bSacc);	// 起点距离
	needed_S = p->Sacc->S_arcs - start_S; // 所需 暂停 距离

	//----dt_t----Smax   Expand 倍叵----------
	if(Smax - needed_S > -3.0) { //3 个 脉 冲内  算 走完成
		tt = p->Sacc->Sacc_T;
	}else{
		if(bSacc){	// Sacc
			GetSacc_t_MutibyS(p->Sacc,p->Sacc->start_T,Smax+start_S,&tt); //laser p->start_T 节省计算时间 用, tt 是终点时间
		}else{ // Tacc
			tt =  GetTacc_t_Muti(Smax+start_S,p->Sacc->v0,p->Sacc->acc,DECVELOCITY); //laser  注: 该函数需测试 正确性
		}
	}
	dt_t = tt - p->Sacc->start_T;
	p->Sacc->dt_t = dt_t;
	//------ 计算速度 Sacc----------
	if(bSacc)
		*vel = GetVelocity_Sacc(p->Sacc,tt,DECVELOCITY);	//求0-t时刻的速度(0<t<SACC_T)
	else
		*vel = GetVx_Tacc(p->Sacc->acc,p->Sacc->v0,tt,DECVELOCITY);
	if(*vel < STARTVEL ) *vel = STARTVEL; // 距离 全程,不用计算
	//--------确定 距离 , Smax > needed_S 时 位置已定, 不需计算 -------------
	if(Smax - needed_S >40.0) { 	// 小于 40 的直接全程. 距 离 够 时 ， 需计算 位置
		//---------求角度----已-----------------
		bbi = needed_S/Smax;
		if(bLine){ // 直线
			p->arc.xe = FtoINT(Dx*bbi);
			p->arc.ye = FtoINT(Dy*bbi);
		}else{
			dtangle 		= (p->arc.anglet - p->arc.angle0) * bbi;
			p->arc.anglet 	= p->arc.angle0 + dtangle;
			//--------求 xe,ye-------------------------
			p->arc.xe = FtoINT((p->arc.r)*cos(p->arc.anglet));
			p->arc.ye = FtoINT((p->arc.r)*sin(p->arc.anglet));
		}
		//-------求dz,du,dv,dw----------------------------
		*pDz = FtoINT( Dz * bbi); //z位置
		*pDu = FtoINT( Du * bbi);
		*pDv = FtoINT( Dv * bbi);
		*pDw = FtoINT( Dw * bbi);
		//-------有距离  需  算 设置 p2 ------------
		if(p->Sacc->n == 1 && p->Sacc->vt > STARTVEL ) // Tacc 且  速度 未到停止， 需 计算 p2
		{
			//------ 定 p2->Sacc , v0 从 p->Sacc->vt 开始 算 -----------------
			bSacc = 1;  // Sacc, 速度 降到 0
			V0 = (p->Sacc->vt - STARTVEL)*2.0 + STARTVEL;
			PauseResetSacc(V0, p2->Sacc,bSacc,p->Sacc->acc,STARTVEL); //   sr_arc6.  v0,vt,S_arcs,start_T,start_v0 重置 sacc  ,0.0 已走距离
			p2->Sacc->start_v0 = p->Sacc->vt; // 超始速度
			p2->Sacc->start_T = p2->Sacc->Sacc_T/2.0;
			p2->Sacc->start_S = GetDECorINC_startS(p2->Sacc,bSacc);	// 起点距离
			p2->Sacc->bUsed = 2;	// 保存  中间 标志
			//------- 计算 所需 距离  --------------
			needed_s2 = p2->Sacc->S_arcs - p2->Sacc->start_S; // 所需 暂停 距离
			Smax2 = Smax - needed_S ;
			//----dt_t----Smax   Expand 倍叵----------
			if(Smax2 - needed_s2 > -3.0) { //3 个 脉 冲内  算 走完成
				tt = p2->Sacc->Sacc_T;
			}else{ // 只有  Sacc
				GetSacc_t_MutibyS(p2->Sacc,p2->Sacc->start_T,Smax2+p2->Sacc->start_S,&tt); //laser p->start_T 节省计算时间 用, tt 是终点时间
			}
			dt_t = tt - p2->Sacc->start_T;
			p2->Sacc->dt_t = dt_t;
			//------只有 Sacc, 计算速度 ----------
			*vel2 = GetVelocity_Sacc(p2->Sacc,tt,DECVELOCITY);	//求0-t时刻的速度(0<t<SACC_T)
			if(*vel2 < STARTVEL ) *vel2 = STARTVEL; // 距离 全程,不用计算

			//------- 定 p2 ,arc,z,u,v,w -----------
			if(Smax2 - needed_s2 >40.0)  	// 小于 40 的直接全程. 距 离 够 时 ， 需计算 位置
			{	//---------求角度----已-----------------
				bbi = (needed_S+needed_s2)/Smax;
				if(bLine){ // 直线
					p2->arc.xe = FtoINT(Dx*bbi) - p->arc.xe ;
					p2->arc.ye = FtoINT(Dy*bbi) - p->arc.ye ;
				}else{
					dtangle 		= (p2->arc.anglet - p2->arc.angle0) * bbi;  // 需使用 p2 的起点
					p2->arc.anglet 	= p2->arc.angle0 + dtangle; // 需使用 p2 的起点
					//--------求 xe,ye-------------------------
					p2->arc.xe = FtoINT((p2->arc.r)*cos(p2->arc.anglet));
					p2->arc.ye = FtoINT((p2->arc.r)*sin(p2->arc.anglet));
					p2->arc.x0 		= p->arc.xe;
					p2->arc.y0 		= p->arc.ye;
					p2->arc.angle0 	= p->arc.anglet;  // 修改起点
				}
				//-------求dz,du,dv,dw----------------------------
				*pDz2 = FtoINT( Dz * bbi) - *pDz; //z位置
				*pDu2 = FtoINT( Du * bbi) - *pDu;
				*pDv2 = FtoINT( Dv * bbi) - *pDv;
				*pDw2 = FtoINT( Dw * bbi) - *pDw;
			}else{  // 剩下的全部
				if(bLine){ // 直线
					p2->arc.xe = Dx - p->arc.xe;
					p2->arc.ye = Dy - p->arc.ye;
				}else{
					//----- 终点不变， 不需要 修改 ---------
					//p2->arc.anglet 	= p2->arc.angle0 + dtangle; // 需使用 p2 的起点
					//p2->arc.xe = FtoINT((p2->arc.r)*cos(p2->arc.anglet)); // 终点 不变
					//p2->arc.ye = FtoINT((p2->arc.r)*sin(p2->arc.anglet));
					//----修改 起点 ---------
					p2->arc.x0 		= p->arc.xe;
					p2->arc.y0 		= p->arc.ye;
					p2->arc.angle0 	= p->arc.anglet;  // 修改起点
				}
				//-------求dz,du,dv,dw----------------------------
				*pDz2 =  Dz  - *pDz; //z位置
				*pDu2 =  Du  - *pDu;
				*pDv2 =  Dv  - *pDv;
				*pDw2 =  Dw  - *pDw;
			}

		}else{
			p2->Sacc->bUsed = 0;	//
		}

	}else{//----- 无距离  , 不计算  p2  -------------

		p2->Sacc->bUsed = 0;	//
	}

}


typedef struct _Point6Axis_{
	F32 Dx;
	F32 Dy;
	F32 Dz;
	F32 Du;
	F32 Dv;
	F32 Dw;
}Point6Axis;


typedef struct _SaccTaccTime_{
	F32 t1;
	F32 t2;
	F32 tall;
	F32 s1;
	F32 s2;
	F32 sall;
}SaccTaccTime_Sx;

//F32 GetSaccSxbyTx_Mix(const struct SaccProfile *pSacc,F32 t,SaccTaccTime_Sx *pTimeSx,int *pgrade) // GetDistance_ByTx_Mix,local. sacc.v0,sacc.acc,sacc.w. t 时刻点的 路程点。  acc,v0,t,bDec
//{
//	F32 sx;
//	bool bDec, bSacc;
//	F32 S1,Stacc,S2;
//	F32 Ttacc,tx;
//	Saccprofile Sacc2;
//
//
//	//-----------设置 标志--------------------
//	if(pSacc->n)  	bSacc = 0;	// Tacc
//	else			bSacc = 1;	// Sacc
//	if(pSacc->vt > pSacc->v0 )	bDec = INCVELOCITY;
//	else						bDec = DECVELOCITY;
//	//---------计算 特征 点 ------------------------
//	S1 		= GetDistance_Sacc(pSacc,pSacc->Sacc_T/2.0); //laser  sacc.v0,sacc.acc,sacc.w
//	if(bSacc && pSacc->bSaccTacc) { // Mix
//		Stacc 	= GetGlobalTaccDistance(pSacc->acc,pSacc->Vmid1,pSacc->Vmid2); // Tacc 段的  S
//		Ttacc 	= CalCulateDt_Tacc(pSacc->acc,pSacc->Vmid1,pSacc->Vmid2);	// Tacc 全程时间
//	}else{ // 非  SaccTacc
//		Stacc = 0.0;
//		Ttacc = 0.0;
//	}
//	//---------初始化为 纯 Sacc-------------------------
//	pTimeSx->t1 	= pSacc->Sacc_T/2.0;
//	pTimeSx->t2 	= pTimeSx->t1+Ttacc;
//	pTimeSx->tall 	= pSacc->Sacc_T+Ttacc;
//	pTimeSx->s1 	= S1;
//	pTimeSx->s2		= S1 + Stacc;
//	pTimeSx->sall	= pSacc->S_all;
//	*pgrade = 0;
//	//------ Tacc -----------
//	if(!bSacc){
//		sx = GetSx_Tacc(pSacc->acc,pSacc->v0,t,bDec);  // sacc.v0,sacc.acc
//		return sx;
//	}
//	//----- Only Sacc -----------
//	if((bSacc && !pSacc->bSaccTacc) || t<= pSacc->Sacc_T/2.0) {
//		*pgrade = 1;
//		sx = GetDistance_Sacc(pSacc,t); //laser  sacc.v0,sacc.acc,sacc.w
//		return sx;
//	}
//	//------- Mix Sacc, t > Sacc_T/2.0 -----------
//	*pgrade = 2;
//	if(pTimeSx->t2 >= t) { // 在 Tacc 段
//		tx = t - pSacc->Sacc_T/2.0;
//		Stacc = GetSx_Tacc(pSacc->acc,pSacc->Vmid1,tx,bDec);
//		sx = S1 + Stacc;
//		return sx;
//	}
//	//------- t 在 Sacc2 段  尾 -----------
//	*pgrade = 3;
//	if(t >= pTimeSx->tall)  return pSacc->S_all;	// 返回全程 距离
//
//	//----- t 在 Sacc2 段 中 -----------
//	CreateSacc2profile(pSacc,&Sacc2); //laser  生成 Sacc2 段 的 Sacc，注: p->Sacc2 与 p2->Sacc2 是同一段内存
//	tx = t - Ttacc; // 计算 纯 Sacc 时间 。//tx = t - T2;
//	S2 = GetDistance_Sacc(&Sacc2,tx); // laser sacc.v0,sacc.acc,sacc.w
//	S2 -= Sacc2.start_S;  // 从 Sacc_T/2.0 起 算
//	sx = S1 + Stacc + S2;
//	return sx;
//}

//
//Sacc1_S	= GetDistance_Sacc(&Sacc1,Sacc1.Sacc_T/2.0); 	// S 整段加速 距离. 需 走 的 虚 轴 长 ?
//Tacc_S = GetGlobalTaccDistance(Sacc1.acc,Sacc1.Vmid1,Sacc1.Vmid2); //计算加速度长度
//Ttacc = fabs(Sacc1.Vmid2-Sacc1.Vmid1)/(Sacc1.acc*10); // 需 以 10倍 计算
//Sacc1.start_S = Sacc1_S+Tacc_S;
//Sacc1.start_T = Sacc1.Sacc_T/2.0+Ttacc;
//Sacc1.start_v0 = Sacc1.Vmid2;
//-----------------------------------------------------------------


//void GetPointbybbi(F32 bbi,const ArcPos *pArc,const Point6Axis *pall,F32 dtangle,ArcPos *oarc, Point6Axis *opx) //laser dtangle 总 圆心角。 根据 bbi 拆分 6 偏移量
//{
//	if(bbi == 0.0) { opx->Dx = opx->Dy = opx->Dz = opx->Du = opx->Dv = opx->Dw = 0.0; return; }
//	//ESTOP0;
//	*oarc = *pArc;
//	if( pArc->bLine){ // 直线
//		oarc->xe = FtoINT(pall->Dx*bbi);
//		oarc->ye = FtoINT(pall->Dy*bbi);
//	}else{
//		//--------求 xe,ye-------------------------
//		oarc->anglet= pArc->angle0 + dtangle*bbi;
//		oarc->xe 	= FtoINT((pArc->r)*cos(oarc->anglet));
//		oarc->ye 	= FtoINT((pArc->r)*sin(oarc->anglet));
//	}
//	//-------求dz,du,dv,dw------Dx1,Dy1,只对 Line 作用， 脉 冲个数----------------------
//	opx->Dx	= oarc->xe;	//
//	opx->Dy = oarc->ye;	// 只对 Line 作用， 脉 冲个数
//	opx->Dz = FtoINT( pall->Dz * bbi); //z位置
//	opx->Du = FtoINT( pall->Du * bbi);
//	opx->Dv = FtoINT( pall->Dv * bbi);
//	opx->Dw = FtoINT( pall->Dw * bbi);
//}

void FillEndPointtoPoint(struct arcsacc *p, const struct arcsacc *pSource,F32 ds )	// 累加 zt,start_s,start_T， 转移 start_v0,rem_s,arc.anglet,arc.xe,arc.ye
{
	p->zt 				+= pSource->zt;	// 计计 remz 用
	p->Sacc->start_S 	+= ds;  		// 需加上
	p->Sacc->start_T 	+= pSource->Sacc->dt_t;  // 需 加
	p->Sacc->start_v0 	=  pSource->Sacc->start_v0;	// 不需要 加
	p->Sacc->rem_S		=  pSource->Sacc->rem_S;
	// 重置  arc 起点
	p->xt 				=  pSource->xt;//p->arc.x0 =
	p->yt 				=  pSource->yt;//p->arc.y0 =
	p->anglex 			=  pSource->anglex;	// 检测用
	p->arc.angle0  		=  pSource->arc.anglet;
	p->arc.x0			=  pSource->arc.xe;
	p->arc.y0 			=  pSource->arc.ye;
}

// 遇暂停 直接 返回 剩余 座标   p->Sacc->start_v0  加速 到 Vt
bool   Darc_sr_path_B_Muti(struct arcsacc *p,F32 Dz,F32 Du, F32 Dv, F32 Dw,F32 Vt,bool bEnPause,int bFiledu,int bSacc,int bMuti,int bLine)// 设 v0, 若 暂停 v0-->startvel
{
	//F32   	vx;
	int   	nRet = SUCCEED;
	ArcPos	arc_bak = p->arc;	//ArcPos 		*pa = &p->arc;
	I32 	tarx,tary,tarz,taru,tarv,tarw; 
	F32 	currXunHangPPs_bak,currentDRThighpps_bak;
	F32		remx,remy,Dx,Dy;
	//-----------新增变量 -----------------
	F32 	Smax,Smax1;
	F32 rem_S,rem_S_bak = p->Sacc->rem_S;

	//----------------------------
	if(bLine){    // dx,dy 本段 x,y 距离
		Dx 		= p->arc.xe;
		Dy 		= p->arc.ye;
	}else{
		Dx 		= p->arc.xe - p->arc.x0;
		Dy 		= p->arc.ye - p->arc.y0;
	}
	tarx 	= Absx_val+ (I32)Dx;
	tary 	= Absy+ (I32)Dy;
	tarz 	= Absz+ (I32)Dz;
	taru 	= Absu +(I32)Du;
	tarv 	= Absv +(I32)Dv;
	tarw 	= Absw +(I32)Dw;
	currXunHangPPs_bak= currXunHangPPs;
	currentDRThighpps_bak = currentDRThighpps;
	//--------- 计算 总长度 ------------------
	if(bLine)
		Smax = Get6AxisLineSmax(Dx,Dy,Dz,Du,Dv,Dw,p->arc.Expand); //
	else
		Smax = Get6AxisArcSmax(&p->arc,Dz,Du,Dv,Dw,bMuti) ; // . Smax 为 总

	//----- 无暂停运动 --acc, v0, S_arcs, Sacc_T------------------
	if(p->Sacc->acc < MINACC) { ESTOP0; }
	if(p->arc.Expand < 1.0)  { ESTOP0; p->arc.Expand = 1.0;}
	p->arc.bLine = bLine;

	//----v0,acc,S_arcs 已定, 需定 dt_t, molen, vx,pos ----------------
	if( MPause && bEnPause)  {//定 dt_t , 并 使用 NOPAUSE, 否则无法运动
		goto SaveRemCoor;
	}

	//-------运动 ------此处不能 返回 PAUSE--------------
	nRet = Darc_sr_path_A_Muti(p,Dz,Du,Dv,Dw,Vt,bEnPause,bFiledu,bSacc,bMuti,bLine);  // 定 p->Sacc 之 start_v0,start_T

	//-------- 保存 座标 -------------
SaveRemCoor:
	//恢复 终点座标
	p->arc.xe = arc_bak.xe;	
	p->arc.ye = arc_bak.ye;
	p->arc.anglet = arc_bak.anglet;
	// 重置起点
	p->arc.x0 = p->xt;
	p->arc.y0 = p->yt;
	p->arc.angle0 = p->anglex;
	//--------
	if(bLine){
		remx = (I32)tarx - Absx_val;
		remy = (I32)tary - Absy;
	}else{
		remx = p->arc.xe - p->arc.x0;
		remy = p->arc.ye - p->arc.y0;
	}
	p->remx = remx;
	p->remy = remy;
	p->remz = Dz - p->zt;
	p->remu	= taru - Absu + (currXunHangPPs - currXunHangPPs_bak) + (currentDRThighpps - currentDRThighpps_bak);
	p->remv	= tarv - Absv;
	p->remw	= tarw - Absw;
	//-----------debug------------------
	if(bLine)
		Smax1 = Get6AxisLineSmax(remx,remy,p->remz,p->remu,p->remv,p->remw,p->arc.Expand) ; // Ignor_Z 求 总长. Smax 为 总长
	else
		Smax1 = Get6AxisArcSmax(&p->arc,p->remz,p->remu,p->remv,p->remw,bMuti) ; // Ignor_Z 求 总长. Smax 为 总长
	rem_S = rem_S_bak - Smax + Smax1;
	if(nRet == SUCCEED && fabs(rem_S - p->Sacc->rem_S) > 50.0) ESTOP0;	// 测试 .剩余值 有错误
	//------ DEBUG ---------------------------
	if(nRet == SUCCEED && !MPause)	{	//debug 成功   需 等 2ms , 提高 程序 响应
		if(p->Sacc->end_T != p->Sacc->start_T)
		{ if(fabs(p->Sacc->end_T -p->Sacc->start_T)>0.0001) ESTOP0; p->Sacc->start_T = p->Sacc->end_T; }
	}

	//----------- 验证用 -----------
	if(nRet == SUCCEED && !MPause ) // 无暂停 验证 才正确
	{
		if( tarx != (Absx_val + remx) || tary != (Absy+ remy) || tarz != (Absz+p->remz)) ESTOP0;
	}

	return nRet;
}

extern int bPathEnd;
//int PausePointMove_Muti(struct SaccProfile *pSacc, int bSacc,I32 dx,I32 dy,I32 dz,I32 du,I32 dv,I32 dw, F32 Expand,int bFiledu,F32 molen,int bMuti) // 使用 Mvt 为 v0
// 暂停 需设定 p 中的 v0, arc 其它 dz,u,v,w,acc 等
//int PauseMove_Muti_A(struct arcsacc *p,F32 dz,F32 du,F32 dv,F32 dw,int bFiledu,int bSacc,int bMuti,int bLine) // 只定 p 中的 v0, arc
//{
//	int nRet;
//	F32 dx,dy;
//	F32 vx,vx2;
//	F32 dz2,du2,dv2,dw2;
//	struct SaccProfile pausesacc2;
//	struct arcsacc p2;
//
//
//	//----------速度 太低 则转 暂停退出 -----------------------
//	p2 = *p;
//	p2.Sacc = &pausesacc2; *p2.Sacc = *p->Sacc;
//	pausesacc2.bUsed = 0;	// 使用标志 先清 0
//	if(Mvt < (STARTVEL + MINGRADESPEED)) { PauseSacc.bPause = 0; return PAUSE;}	// 返回萃?
//	if( !bSacc ) ESTOP0;	// TACC 则 出错
//	//-------本级程序 处理, 暂停 时 运动 减速  -------------
//	if(bLine)
//	{
//		dx = p->arc.xe;
//		dy = p->arc.ye;
//	}else{
//		dx = p->arc.xe - p->arc.x0;
//		dy = p->arc.ye - p->arc.y0;
//	}
//	if( !dx && !dy && !dz && !du && !dv && !dw) return SUCCEED;	// 全 0 则返回
//
//	if(!MPause)  ESTOP0;	// 无暂停标志, 出错
//	//---- 转换 为 pause 之 Sacc,dx,dy,dz,du,dv,dw.并返回 molen----
//	GetPauseMolenAndConvert_Db(p,&dz,&du,&dv,&dw,&vx,bMuti,bLine,&p2,&dz2,&du2,&dv2,&dw2,&vx2);  //// 调用前 必须 保证 p, 与 p2 相同， Sacc 指针 除外
//
//	//-------运 ------此处  返回 PAUSE--- 上面会 设置 bUsed ==1, 或  bUsed == 2-----------
//	if(p->Sacc->n == 1 ) bSacc = 0;  // Tacc
//	else				 bSacc = 1;	// Sacc
//	nRet = Darc_sr_path_A_Muti(p,dz,du,dv,dw,vx,NOPAUSE,bFiledu,bSacc,bMuti,bLine);  // 定 p->Sacc 之 start_v0,start_T
//	p->Sacc->bNoSetAcc = NOSETACC;	p->Sacc->bUsed = 1; // 只需设置一次 , 并 bUsed 还 原为 1
//	if(nRet == QUEUEOVER)	MachineRdy = 0;		//机器未准备好
//	if(nRet != SUCCEED)		return nRet;
//	//------- 第 2 段 ------------
//	if(p2.Sacc->bUsed ){ // 有 第 2 段
//		if(p2.Sacc->n == 1 ) ESTOP0;
//		bSacc = 1;	p2.Sacc->rem_S = p->Sacc->rem_S; // 修改 rem_s
//		nRet = Darc_sr_path_A_Muti(&p2,dz2,du2,dv2,dw2,vx2,NOPAUSE,bFiledu,bSacc,bMuti,bLine);  // 定 p->Sacc 之 start_v0,start_T
//		p2.Sacc->bNoSetAcc = NOSETACC;	// 只需设置一次
//		if(nRet == QUEUEOVER)	MachineRdy = 0;		//机器未准备好
//		if(nRet != SUCCEED)		return nRet;
//		//----保存  p2 中的 Sacc 及 arc------------
//		pausesacc2.bUsed = 1; PauseSacc = pausesacc2;  //还原 为 1. 转移 到第一 段 中 ， 因为 下次计算时会清 除
//		*p = p2;
//		p->Sacc = &PauseSacc;	// 指向 全局变量
//	}
//	//----------速度 太低 则转 暂停退出 -----------------------
//	if(Mvt < (STARTVEL + MINGRADESPEED)){ PauseSacc.bPause = 0; return PAUSE;}	// 为下次暂停准备. 返回暂停
//	if(bLine){
//		if( p->arc.xe || p->arc.ye) ESTOP0;
//	}else{
//		if(p->arc.x0 != p->arc.xe || p->arc.y0 != p->arc.ye) ESTOP0;
//	}
//	if(p->remz || p->remu || p->remv || p->remw)	ESTOP0;
//
//	return SUCCEED;
//
//}
// 只有 PauseMove_Muti 才能返回 pause 暂停
//int PauseMove_Muti(struct arcsacc *p,F32 dz,F32 du,F32 dv,F32 dw,int bFiledu,int bSacc,int bMuti,int bLine) // 只定 p 中的 v0, arc
//{
//	int nRet;
//	Saccprofile *pSacc = p->Sacc;	// 保存原来的 Sacc, 因为 会使用 PauseSacc
//	nRet = PauseMove_Muti_A(p,dz,du,dv,dw,bFiledu,SACC,bMuti,bLine);	// Darc_sr_path_arc6 只定 p 中的 v0, arc
//	if(p->Sacc->rem_S < 0.0) { if(p->Sacc->rem_S < -5.0) ESTOP0; p->Sacc->rem_S = 0.0; }
//	pSacc->rem_S = p->Sacc->rem_S;	// 转移 rem_S, 以保证 rem_S 传递正确
//	p->Sacc = pSacc;	// 还原 Sacc, 防止 意外 修改 pauseacc
//	return nRet;
//}



//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
//---------- the end -----------
