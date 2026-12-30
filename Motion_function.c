
//2010年8月19 WYJ建
//#include "temp.h"
//#include "typedef_file.h"
#include "DSP2833x_Device.h"     // DSP2833x Headerfile Include File
#include "DSP2833x_OSC.h"   // DSP2833x Examples Include File

//-------------------------------
#include <C28x_FPU_FastRTS.h>
#include <math.h>


#include "wyj_queue.h"
#include "Fpga_data.h"
#include "Motion_function.h"
#include "include\extern_virtual_main.h"
#include "Motion_cmd_fpga.h"
#include "ShowMessage.h"

#include "XintForspi.h"
#include "CutIOdef.h"
#include "motion_darc.h"
#include "type_def.h"
#include "kory_COMMAND.h"
#include "filecom.h"
//----------------------------
#include "Display_cut.h"
#include  <ucos_ii.h>
#include <bsp.h>


#include "ModBusEncode.h"
#include "KoryComm.h"


//-------------------------------------------------
#pragma CODE_SECTION(GetDistance_Sacc,"RamFuncs");
#pragma CODE_SECTION(GetCutDirectionA,"RamFuncs");
//#pragma CODE_SECTION(WriteFpgaCmd,"RamFuncs");
#pragma CODE_SECTION(GetSaccVt,"RamFuncs");
//#pragma CODE_SECTION(Axis6MoveA,"RamFuncs");
//#pragma CODE_SECTION(Axis6Move,"RamFuncs");
//#pragma CODE_SECTION(minMoveXYZLine,"RamFuncs");
//#pragma CODE_SECTION(minMoveUVWLine,"RamFuncs");
//#pragma CODE_SECTION(SetMutexOut1_A,"RamFuncs"); //use in interrupt
//#pragma CODE_SECTION(WriteSP2OUT_A,"RamFuncs"); //Only use in interrupt
#pragma CODE_SECTION(AlarmScan3,"RamFuncs");
#pragma CODE_SECTION(BarrierScan,"RamFuncs");
//#pragma CODE_SECTION(WriteFpgaCmdA,"RamFuncs"); // 只能用于写 Only use for write IO 口, 否则可能出错 ,Use in interrupt
//#pragma CODE_SECTION(Write4IOCtrlToFPGA_A,"RamFuncs");


//--------------------------------------
extern int LaserPLSwideSet(U16 plswide); // 设置 脉宽
extern U32 CombinData(U16 *pPara,int cnt);	//
extern F32 FloatCombinData(U16 *pPara);

extern float Precision;


int freshLaserPara();  // 参数刷新
void GetFlyCutParaFrom();  // 取 扩展参中关于FlyCut的参数到FlyCutPara 中, 不写 FPGA
F64 ConvertVeltoPara(F64 Vx); //真实速度  到速度参数值的转换

 //---- 梯度 定义 -----------
extern TiDuVar_vel TiDu_Vt  ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;
//extern F32 MachineUnCutting_Vel,MachineEmpty_acc;

//------------------------------
//I32 GetAxisWFactor(); // 取	送料电子齿轮比分子
int XY2PosToFpga(U16 posx,U16 posy,U16 posz); // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0
int XY2PosXToFpga(U16 posx); // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0

F32 GetDistance_Sacc(const struct SaccProfile *pSacc,F64 t); //laser  local.  sacc.v0,sacc.acc,sacc.w
//F32 VarRangeSmallThan(F32 datax,I16 maxAdc); // 绝对值 < maxAdc
//I32 GetManbite_W(F32 dt); // 取 W 的值
//bool  BianZhouBianCaiSet(int bBianZhouBianCai); // 写 入 FPGA
F32 GetManbiteCurrentVel();
//int IsManbiteWithMove();
void StoporOnFZ1motor_BianZhouBianChai(int bOn);	// 边走边裁 之 关闭 收料 电机，bPN_WMove = 0;	// 清除 边走边裁 的 PN 指令
int OnOffFlayCutting(int bOnFly,int *boldFly); // 开关 飞行切割， 进入主程序前 调用
int ClrQueueFpgaCmd(); //int CancelQueueFpgaCmd(); int NormQueueFpgaCmd();
int StartXY2_100(); // 开启 XY2_100 振镜控制
int SetXY2_Position(long Xpos,long Ypos,long Zpos);	// 使用定位前，请先关闭 飞行切割模式，否则X轴位置不正常
int ReSetXY2_HomePos();  //Can't disable interrupt
bool Laser_Power_SET(LaserData *pLaserpara,I32 delayus);  // 写入激光的最大功率值，输出模式值（恒功率/变功率）,3 个io 口值。//  (U32 power_T) // power_T 写 入 FPGA

//----------------------------
int bErrorSaved = 0;	//出错 标志已保存标志 
int lastErrCode = 0;	// 上次出错码 
int bAkiDebug = 0;	// AKI 调试时 才显示
int bBladeBroakWarring = 0;	// 断刀报警标志
//int bPN_WMove = 0;	// 联动 送料标志
int bPathMove = 0;	// 路径运动
int bLaserOnSyn = 0; // 在写运动码时 先写入 开激光指令


typedef struct _LinkadeTransfer{
	int bIni;				//已料始化标志
	int bYun;				// 匀速标志
	int bFinish;			// 送料完成标志
	int bPause;				// 暂停标志
	I32 TransferLen_PPS;	//送料总长度
	//I32 W_Transfer_PPS;		//已送的长度
	F32 vel;				// 送料速度 pps
	F32 RealSpeed_pps;		// 实际送料速度
	F32 acc;				// 送料加速度
	I32 AccDistance_pps;	// 加速度距离
	I32 Rdy_TransferLen_PPS;// 实际已送料距离，计算下一段用
	I32 Yun_Len_PPs;		// 匀速长度
	F32 Transfer_tx;		// 送料已用时间
	F32 TransferAcc_t;		// 加速度时间
	F32 TransferDec_tp;		// 减速时间点
	I32 thisPN_RdyTransferLen_pps; // 这次 PN送料 已送长度值， 计算用
	int bFZ1MotorStart;		// 收料电机开
	int bTransferStart;		// 送料开始


}LinkageTransfer;

LinkageTransfer  TransferCoor_W = {0,0,0,0,0L,0L,1000.0,0.0,1000.0,0};	// 初始化边走边裁　变量
//LinkageTransfer  TransferCoor_W_bak = {0,0,0,0,0L,0L,1000.0,0.0,1000.0,0};

//------------------------------
extern int bEnSV485Com;
extern I32 SumAbsuByFunDu; // 无高度 巡航 的 U 值 
extern int ctrbit[];
extern I32 PenDown_Distance;
extern int CombinDataInt(U16 *pPara);

//extern F32 PauseS;
extern int bInterruptErrSaved;
extern int FunCode;
extern int BladeMaxno ;
extern  _ManualSocketIndex ManualSocketIndex[8]; 
extern int selectIO;
extern  long Absu2;
extern int MillType;
extern I32 lastFileDu,currFileAbsu;

//------------------------------------

extern INT8U SetSem_Flg(U32 flagbit);
extern F32	GetSaccVt_byAcc(F32 acc,F32 v0,int bDec);
extern void CBoard_Cmd_send(unsigned char cmd,unsigned int datano);
extern F32 GetTaccVt(F32 acc,F32 s,F32 v0,bool bDec);
extern void ErrorTrap(int errCode,int bwr); // 出错陷阱
extern void ReadAllMotorErrorCode(int);  // MotorsFlags
extern bool WaitMotionIdle(U32 waittime);
extern int SetModbusZOrg();
extern int SetModbusUOrg();
extern int SetModbusXYOrg();
extern void SetMvt(F32 vel);
extern F32 GetDistanceXY(F32 dx,F32 dy); // 求 Sxy 合 位 移
extern void SetParaFresh();	// 设置 参数刷新标志, PC 同步参数用
extern F32 GetBladeWidth(int bPPs); // bpps = 0时, 返回 mm 
extern void SetCurrentHeadHigh(F32 value); // 设当前落刀深度
extern int GetHeadSocketRotatez(int headno,int Socketno); //use for BKM, units:pps
extern int NoRetAllPenUp();
extern int GetBKM_HeadNum();	// 取当前工作机头号 
extern int IsYaLiaoOn();
extern int GetHeadGroupValue(int socketno,int subindex);  // 取 OUT12,OUT20 的值, 选择IO的值 
extern int SocketToManualIndex(int socketno,int subindex);  // 刀座号+子号 转换为 人工刀具 索引
extern int IsMotorCtr(int PenSocket,int SubIndex); // 查 询 当 前 是 否 为 电 机 升 降 方 式 
extern int GetManualSocketByIOvalue(int iovalue);  // 根据 io 选择 找到  人工刀具 CutterServer 对应 刀具 索引
extern int FindBladesocketBymainsocket(int mainsocket); // 查找 mainsocket 对应的刀座, 可能不唯一
extern int GetInt16Str(char *str,I16 value,int format);
extern bool WaitQueueEmpty(U32 waittime);
extern unsigned char SpiComm_receive(void);

//------------ 刀 智 能 -------------
//extern int bEnKiReal,bEnKi_pre; // 刀智能用 
//extern U16	Glk_ki_ZeroValue,lastGlk_Ki;	// 刀 智 能 中 点 值 ,,lastGlk_Ki差分计算用 
//extern int	Glk_ki_Timer;   	// 传 送 计 时
//extern int 	bKiSensorBreak; 	// 传 感 器 中 断
//extern int 	bEnable_ki; 		// 刀 智 能 
extern U16 	Glk_ki,Glk_ki_bak;	 	// 刀 智 能 AD	初--0x00
//extern int	Ki_Z;				// Z 变 化 后 的 累 积 值  < 30000
extern int BKMResetCnt;	// BKM 机头自动复位用 
extern int CardModel;
extern int noCutMutex;

//------------------------------------
//extern int	Ki_Dz;				// Z 每 次 变 化 值 
extern struct command_regs* QueueP;
extern U16 Glk_pvac ;  //   正 压 值
extern U16	Glk_manbiteKey;	//过 窗 键 值 
extern U16	Glk_preKey;		// 预 留 键 值
extern int		bThereEmg; // 需 急 停 复 位 
extern int nManbite ;	// 过 窗 
extern int bZUChange;

//-------------------------------------
extern U16 	Glk_nvac_bak ;		// 负 压 值, 真 空 度 AD 初--0x00
extern U16 	Glk_states_bak ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态 
extern U16 	Glk_limits_bak ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态 
extern U16 	Glk_pvac_bak ;  //   正 压 值  
extern U16	Glk_manbiteKey_bak;	//过 窗 键 值 
extern U16	Glk_preKey_bak;		// 预 留 键 值

//---------------------------------
extern Cutter2DPos PCPoint;
extern int BadFpgaRead;
extern volatile int BadFpgaWrite;
//extern int bCheckCBoard;	//c 板 快速查错标志
//extern int CBoardErrorCode;	//c 板 出错码
extern int CBoardErrorCodeCnt;
//extern U16 	MaxQiYuAD;	//最大范围的气域
//extern U16	MinQiYuAD;	//最小范围的气域 
//extern int  bQiYuAdjust,bQiYuSet;
extern int bCutterPlot;	//bCameraAdjust摄像头 
//extern int  bQiYuAdjust,bQiYuSet,bSetQiYuPos; //气域 
extern volatile struct DSPIOstatus_var DspIOBlock;
extern SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数 
extern _HeadPara HeadParaBlock[4];
extern int bManualResetHead;

extern int PenSubIndex;
extern I32  Head1dtz,Head2dtz,Head3dtz;
extern I32  Head1dth,Head2dth,Head3dth;
//-------------added 2012.07.21------------------------
//extern FileHpglData 	HpglVarBlock ;   //解码的全局变量
//extern ELEMENT lastKeyValue;   //当前键值,已处理
extern int bManuanPad;

extern int bNeedSavePara,bToEEprom;
//extern int FpgaWriteErrorCnt;
//extern int FpgaReadErrorCnt;
//--------------------------------------
extern BOOL SCRotateResetA(void); 
extern F32 Getufactor(void);
extern F32 GetZRotate(void);
extern void SaveResetAbszuCoor(void); // 保存 z,h 的0位偏差值 
extern int GetSocketbDir(int socketno); // 一个刀座上可能是 PPT ,PTM, 有两种刀具
extern void WaitZReach(I32 *pz1,I32 *pz2,I32 *pz3,I32 *ph1,I32 *ph2,I32 *ph3,int tms);	// X,Y 不在等待之列   Only for Delta2 and PPT1 PPT2
extern void GetZZEncoderValue(I32 *z1,I32 *z2,I32 *z3);
extern void GetHHEncoderValue(I32 *h1,I32 *h2,I32 *h3);
extern 	void LockHead_HSvon(int bLock);  //台达2 非 EK 
extern void LockHead_RSvon(int bLock);  //台达2 , 非 EK  
extern void CorrectlyAbszuCoor(I32 *dz,I32 dz2,I32 dz3,I32 *dh,I32 dh2,I32 dh3); // dz ,dh 返回当前 z,h的总差值 
extern F32 GetCurrentZfactor(void);
//extern BOOL SetAllMillingSpeed(void);
extern int GetBladeNumBySocket(int socketno);
extern void ScibSendDataInInterrupt(const char *data);
//extern void StatusSendToPC(void);
//extern bool SetSP2Out(int sp2no,int bOn);	// 对 FPGA SP2 口操作 (共6个 IO 口)
extern int GetHeadSocketHigh(int headno,int Socketno,int *phigh); //use for BKM, headno=(1~4),socketno=(0~2), 取机头刀座高度 返回 units:0.01mm

//------------------------------------------------------
extern bool GetMachineOls_real(i16 AxisNo);
//extern void printftopc(int errorcode);	//	
extern void printftopc_onlypc(int errorcode);	//	
extern void GetMachineHeadPara(void);  // 取机头参数 
extern 	F32 GetMaxHighVel(void);
//extern 	void LockHead_HSvon(int socketno,int bLock);  //台达2 非 EK 

//--------------------------------------
//extern struct command_regs*  GetQueueHead(void);
extern bool MoveQueueP(void); //  移 动 指 针 
extern bool WriteIn_Muti(struct command_regs1* word1);
extern void ScibSendStrInInterruptA(int enter,int glk_ki,int ki_z,int Ki_Dz,I32 d0,int d1,int len);		// 刀 智 能 专 用 显 示

//---------------added by wuyj 2012.06.15------------------------------------
extern F32 GetSx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);
extern F32 GetVx_Tacc(F32 acc,F32 v0,F32 dt,bool bDec);
extern F32 CalCulateDt_Tacc(F32 acc,F32 v0,F32 vt);
extern I16  Darc_tr_path_line3(bool bUVW,I32 DistX, I32 DistY, F32 DistZ,F32 v0, F32 Vt,F32 Expand,bool bEnPause,int bFiledu,F32 acc );
//extern BOOL LineMove_Line3_UVW(F32 Du,F32 Dv,F32 Dw,F32 Vt,bool bSacc,bool bEnPause,float acc);
extern void ShowMessageA(char * ps);
extern F32 GetGlobalTaccDistance(F32 acc,F32 v0,F32 vt);	//整段s加速距离
extern void LockSelectHead(int SocketNo,int Tms);
extern void printf(const char * str);//向监视口显示信息,1次最多200字符
extern F32 GetMaxHigh(int model); //units: 0.01mm
//extern bool FreshParaFromMpara(BCutterParaInfo *p);
extern 	int SaveFixToE2PROM() ;
extern void InitialSKdata(void); //s数据初始化
extern I16 SK_LockMotor(void); //锁定电机 
//extern I16 EK_LockMotor(void); //锁定电机 
extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern bool IsThereHead(void);
extern F32 GetCurrentAllAngle(void); //pps //取当前 刀座+刀具的偏角和 
extern void printfB(I16 value);
extern void printf2B(I16 value,int format);
extern void printf2C(I16 value,int format);
//extern I16 	AllPenUp();
extern U16 GetMillingSpeedParaA(U16 *pPara,int millingindex);

//---------------------------------------------------
//1. 设最大速度v　　2m/s ，脉冲当量p: 0.01mm/步  脉冲频率：f=v/p= 2m/0.01mm=2000/0.01 =200kHz
//2. 加速度的时间单位: 0.1s, 所以实际加速度的值是数值显示的10倍。
//3. 设S加速度最大加速度:SACCMAXACC=0.5g=5m/ss/10=0.5m*1步/0.01mm=500_00=50K
//3. s加速度时间计算: SACC_T= pi*MAXACC (单位：1.34217728/sacc_f 秒)=pi*MAXACC*1341.27728/SACC_F 毫秒
//                    SACC_T= 4213.7467774 *MAXACC/sacc_f ms
//-------------------函数------------------------------------------

//extern void CreateSacc2profile(const Saccprofile *pSource,Saccprofile *pTarget ); // 生成 Sacc2 段 的 Sacc
extern void Queue_init(void);
//extern unsigned int Calculatecommand1_crc(struct command_regs1 *pcmd);
extern bool WriteIn_Fpga_Direct(struct command_regs1 *word1); //in main
extern bool WriteIn_Fpga_DirectA(struct command_regs1 *word1); //only use in interrupt or unenable interrupt
//直接命令
extern bool DirectionCommand(unsigned int *data);
// 编码器
extern bool Readencoder_Direct(void);
extern void WriteDspIO(void);
extern void StringDisplay(void);  //显示测试程序 
extern void CharDisplay(void);
extern void MC_Delay_us(unsigned long us);
extern void ShowError(unsigned int Sort,unsigned int no);
extern F32 FtoINT(F32 x);
//extern I16  Iecho_m4_start_sr_line4(I32 DistX, I32 DistY, I32 DistZ, I32 DistU, F32 MaxVel);
extern void WriteErrorcodeBuftoBuf(unsigned int ErrCode);//WriteErrCode
extern 	bool SetSvon(int nMotornumber,bool bSVON);
extern bool Readencoder_Direct_W(void);

//--------added 2012.06.21-----------------------
extern int DintCnt;	//interrupt count
extern int 	Fun_Pause;

//----sk---------------------------------------------------------------
//extern unsigned int HeadSelect;
//extern I32 	HStartPoint;	//高度起点
//extern I32     SKActualHight[SOCKET_TOTAL_NUM];	//sk实际高度
extern volatile I16 HeadGroupValue;	//当前机头
//extern volatile int bBarrierChk;	//检测障碍物标志
extern volatile int bBarrier,bFastStop;		//被遮挡标志 
extern volatile int bIr;

//extern int MotionCodeNo; //测试用 
//------------------------数据--------------------------------------
extern volatile struct FPGADATA_var FpgaDataBlock;  //编码器数癋PGA出错码,FPGA送回的数据
extern volatile struct queue_vars 	QueueBlock;		 //发向FPGA的运动控制指令
extern F32 MotionTime;
//extern unsigned int FpgaIni; //Fpga数据初始化
extern volatile I32 Encoder1_last,Encoder2_last,Encoder3_last;
extern volatile I32 Encoder4_last,Encoder5_last,Encoder6_last;
extern volatile bool bFpgaFull; 	//用于无队列发送时与FPGA同步
//extern volatile U16 timex,timey,timez,timeu,timev,timew; //用于脉冲插入
extern HPGLLINECURVE Curve_pQ_v;		//hpgl queue
extern volatile int dspstatus;
//-------------------------------------------------
//int bCheckCBoard;	//c 板 快速查错标志
int CBoardErrorCode;	//c 板 出错码
//int CBoardErrorCode1;	//c 板 出错码
int CBoardErrorCodeCnt;	//计次
//int QuickErrorNo;

//F32 HeadOffsetY=7500.0; 	// 15cm units:0.02mm
//long HeadOffsetYpps=0l;		// 偏移量 units: pps
//long Head1YCoor=0l;			//units: pps 托板座标 
//long Head2YCoor=0l;			//units: pps 
BkmCoor HeadCoor = {0,0,0,0,0};
BkmCoor HeadCoorlast = {0,0,0,0,0};
BkmCoor HeadCoorlastlast = {0,0,0,0,0}; //只做缓存, 无其它用 
//BkmCoor HeadCoorlastlastlast = {0,0,0,0,0}; //只做缓存, 无其它用 
int MainBoardNo=0;	// 主板型号 
//-------------------------------------------------
BOOL bFpgaErr, bFpgaResetTest ;
BOOL bHighEnable ;
//BOOL bCBoardCommGood;
//BOOL CBoardError;	//C板出错码 
CBoardInfomation CBoardInfo;		//C 板信息  
U16 CBoardMark;
int  CBoardSort;			//C板功能 (分 AREAWINDSTATUS=3, CBOARDEXPAND1,CBOARDEXPAND3)  3种 
int bEnCBoardInfo;  //
int bEnHeadAlaramCheck;
//int bEnHighalarm,bEnRotatealarm,bEnXalarm,bEnYalarm;
int	RotateIsbRdy ,	HighIsbRdy;
//int GlobalErrorCode;
int bEnAlarmZ=0,bEnAlarmU=0	,bEnAlarmV=0,bEnAlarmW=0,bEnInp3=0,bEnInp4=0; // 机头报警设定 , 机头使用 			
int ALARMTIME 	=2	; //	2	//(3+1)*5 = 20ms 
int ALARMTIME_QUICK	=9; //	9	// 50ms 3	//快速反应信号 , 极限 响应
int ALARMTIME_EMG =9	; //	9	  	// (9+1)*5 = 50ms
int ALARMTIME_OTHER=8	; //	8	//其它信号扫描 40ms ,对刀器检测, 振 动 刀 出 错 检 测 

//------------------------------------------------------
int CurrentCutRotateReset(void);
void ChangeBladeTo(int socketno,I32 *zCom,I32 *hCom);
BOOL SCRotateReset(void);
int SendAxisY_Numic();  // 返回 SUCCEED,QUEUEOVER. 齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。 发送 飞行切割 参数

//------写dsp IO-------------
//BOOL bZreset;
bool GetMachineOls_real(i16 AxisNo);
bool WaitQueueEmpty(U32 waittime);	//等队列空,等待最长时间waittime
bool SVAxisResetStart(int AxisNo,bool bXtoU);
void convert(struct command_regs1* pSource,struct command_regs* pTarget);
f32 SaccCaluclateMinDist(void);
f32 GetDistance_SaccA(f32 w, f32 t,F32 v0,F32 acc, bool bDec);  // Only SingleAxisReset used
f32 GetVelocity_SaccA(F64 w, F64 t,F64 v0,F64 acc, bool bDec);  // Only SingleAxisReset used
void ClrMotionVarPosition(void);  	//清座标位置
//10轴运动
bool TenAxisMove(i16 nStepx, i16 nStepy, i16 nStepz, \
				 i16 nStepu, i16 nStepv, i16 nStepw, \
				 i16 nStepj, i16 nStepk, i16 nStepl, i16 nStepm, \
				 F32 vel,bool bload);
//f32 CalAccAcordingToSandT(F32 t,F32 s);
f32 CalLineAccAcordingToSandT(F32 t,F32 s);
//F32 GetDz(F32 angle0,F32 anglet,bool bPos);
F32 GetAngle(F32 dx,F32 dy,F32 r);

F64 GetSACC_T(F64 acc,F32 v0,F32 vt);
//BOOL ToAreaWindingLimitPos(U16 bMax);	//到最大/最小 气域位置 
//BOOL SetAreaWindingPos(I32 posPPS);		//pps // 将 pps 换算成 AD 值 , pps 从 0开始 

//---------------------------------------------------------
volatile struct Motionvar_block		MotionVarBlock; //MotionVarBlock_bak,MotionVarBlock_bak1,MotionVarBlock_bak2,MotionVarBlock_bak3,MotionVarBlock_bak4,MotionVarBlock_bak5,MotionVarBlock_bak6,MotionVarBlock_bak7;	 //运动量块
//union	MotionCommandBlock_var	    MotionCmdTemplate;	 //运动命令结构体(不包括短格式命令)
//volatile union	MotionShortCommandBlock_var sMotionCmdTemplate; //短命令结构体

//float   toolupspeed;
//float   tooldownspeed;
unsigned int MachineRdy;	//机器准备好标志
unsigned int bTest;			//测试
unsigned int bRealTime;		//实时
F32 	MotionDt;
int 	bManual;
//-----------------------
F32 HandlerX_vel,HandlerY_vel,HandlerAcc; //手动使用
F32 HandlerH_vel;	//高度
int bOverMoveEn=0;	// 超 切割 范围 移动 允许 标志   
//---初始化FPGA使用


//---------------added by wuyj 2012.5.16-------

//int		XYAlarm;		//x,y电机报警,或极限报警 
int 	bBarrier1;
int		bVibrationBad,bVibrationBad1;		//电振动,主动转轮刀,气动振动报警信号 
int		VibrationCnt;		//振动刀警报滤波 
int 	bMillingBad;		//铣刀故障 
int 	bMillingBad1;		//铣刀故障 
int		bVibrationNeed;		//需检测振动刀故障
int		bMillingNeed;		//需检测故障 
int 	bPvactoolowCnt;
int 	bPvactoolow;
//-----------SDSP 信号---------------
int		bPsdsp[4];
int 	bNsdsp[4];
int 	bPsdspCnt[4];
int		bNsdspCnt[4];

//---------报警信号----------------
int 	bAlarm[6];
int 	bRdy[4];
int     bEmg;
int 	bNes1;
int		bNes2;
//int		bXin7;	//取消 (自定义用)
//int		bXin7Cnt;
int 	bAutoCut=0;	//自懈钚藕
int		bAutoCutCnt=0;
//int		bTakeawayCnt;	//对刀器拿走信号 
int 	bTakeaway;
int bXin1,bXin5,bXin6; //bXin7;
int bXin1Cnt,bXin5Cnt,bXin6Cnt,bXin7Cnt;
int nPlotStatus,nNextPlotStatus;	// 喷墨设置停止的IO 口 
//-----------------------
//int 	blAlarm[4];
//int 	blRdy[4];
//int 	blEmg;
//int 	blNes1;
//int	blNes2;
//-------滤波用-------------------
int 	bAlarmCnt[6];
int 	bRdyCnt[4];
int     bEmgCnt;
int 	bNes1Cnt;
int		bNes2Cnt;
int		bInp3;
int 	bInp3Cnt;
int		bInp4;
int 	bInp4Cnt;

//-----------------------
F32 	INTREALTIME;
int		BarrierType = 0;
int 	bBladeBreak = 0; // 刀方向严重不正确 标志 
//  可以 设 一 个 报 警 响 应 时 间 
//#define ALARMTIME 2	//(3+1)*5 = 20ms 
//#define ALARMTIME_QUICK	9	// 50ms 3	//快速反应信号 , 极限 响应
//#define ALARMTIME_EMG 9	  	// (9+1)*5 = 50ms
//#define ALARMTIME_OTHER	8	//其它信号扫描 40ms ,对刀器检测, 振 动 刀 出 错 检 测 
#define ALARMTIME_PVAC	15	// (15+1)*5 = 80 ms 



//----------振动刀检测---------------------------------
void VibrationScan(void)
{
	int bFlag;
//------- 振 动 刀 报 警 扫 描 --------------
	if(bEnVibrationAlarmCheck && bVibrationNeed && IsThereHead()) //允许 // 无 机 头 不 检 测  
	{
		bFlag = XIN2;	// 振  刀 报 警 
		if(bVibrationBad1 == bFlag) 	// 一 致  
			VibrationCnt = 0;
		else
		{
			VibrationCnt++;
			if(VibrationCnt > ALARMTIME_EMG)	//第 10 + 1 次 检 测 到 则 报 警  
				bVibrationBad1 = bFlag;
		}
		bVibrationBad = !bVibrationBad1;
	}	
	else
	{
		bVibrationBad = 0;
		VibrationCnt = 0;
	}
}

//--------------------------------
void ErrorChkSave(int nRet) // 保存出错码 
{
	if((nRet != SUCCEED && nRet != PAUSE && nRet != CANCEL) && bErrorSaved) // 允许 存取 
	{ 
		if(lastErrCode != nRet )  // 只保存一次 
		{
			WriteErrorcodeBuftoBuf(nRet);  //WriteErrCode
			lastErrCode = nRet;
		}
	} // 保存只保存一次
}

//---- 气 压 检 测 ----------

void VacPressureScan(void)  // Glk_pvac  ExpandPara[54] bEnVacCheck
{
	U16 vacset;
	int bFlag;

//------- 振 动 刀  警 扫 描 --------------
	if(bEnVacCheck) //允 许  
	{
		vacset = m_Para.ExpandPara[54];	//  正 常 气 压 值 
		if( Glk_pvac < vacset )	bFlag = 1;
		else					bFlag = 0;

		if(bPvactoolow == bFlag) 	// 气 压 过 低  
			bPvactoolowCnt = 0;
		else
		{
			bPvactoolowCnt++;
			if(bPvactoolowCnt > ALARMTIME_PVAC)	//第 15 + 1 次 检 测 到 则 报 警  
				bPvactoolow = bFlag;
		}
	}	
	else
	{
		bPvactoolow = 0;
		bPvactoolowCnt = 0;
	}
}

int MillingErrCtrWord = 0;

//--------- 铣 刀 ----------------
void MillingErrScan(void) // 铣刀出错 扫描 
{
	if(bEnMillingAlarmCheck && bMillingNeed) //允许 且为当前刀 
	{
		bMillingBad1 = (CBoardErrorCode & MillingErrCtrWord);	// CBoardErrorCode 是快速报警 0x02 	//取bit1
		if(IsThereHead() && bMillingBad1)	//无机头不检测 
		{
			bMillingBad = bMillingBad1;	// 报 警 
		}
		else 	bMillingBad = 0;	// 清 铣 刀 报 警 

	}	
	else
	{
		bMillingBad = 0;
		bMillingBad1 = 0;
	}
}
//----------- 障碍物检测---置 bBarrier 标志-----由 GetAlarm 调用-------------
	//------障碍物检测------受控制  ---------
int BarrierScan(void)
{
	int bFlag;
	if(bEnBarrier)
	{
		bFlag = XIN3;	//障碍物检测口 XIN3 ==1 有障碍 
		if(bIr == bFlag)  //bBarrier
		{
			bBarrier1 = bIr;	//if(bIr == 1) bBarrier1 = 1;	//有障碍物
			//else		 bBarrier1 = 0;	//无障碍物
		}
		else  bIr = bFlag;		//保存值

		if((MachineModel == SC_MACHINE) || (MachineModel == SC_TMACHINE) || (MachineModel == GLK_MACHINE))
				bBarrier = !bBarrier1;  //撞停 
		else	bBarrier = bBarrier1;
	}
	else
	{
		bBarrier1 = 0;
		bBarrier = 0;
	}
	
	return bBarrier;	//返回 标志
}
//---查暂停原因-------------
U16 GetPauseCase(void)
{
	if(BarrierType)	ESTOP0;
	switch(BarrierType)
	{
		case BARRIERTYPE:
			return	DSPBARRIER;	// 有  碍 物  
		case VIBRATIONTYPE:
			return 	VIBRATIONERROR; // 振 动 刀 出 错 
		case MILLINGTYPE:
			return 	MILLINGERROR; // 铣 刀 出 错 
		case GLKKITYPE:
			return PANNELCOMBREAK;	//  面 板 操 控 器 传 输 中 断, 刀 智 能, 气 压 检 测 无 法 进 行 , 请 检 测 通 信 线 GLK ki 刀 智 ?传 输 中 断 
		case VACPRESSURETYPE:	// 气 压 不 够 
			return VACPRESSERROR;
		//case PLOTSTOPTYPE:
		//	return PLOTTINGSTOP;	// 喷墨停止
		case 	EOTBLADEBREAK:	// 刀方向严重不正确, 可能断刀 
			return EOTBREAKSTOP;	// 刀方向严重不正确 终止切割 
		case 	DRILL1ALARM:
			return DRILL1ALARMBREAK;
		case 	DRILL2ALARM:
			return DRILL2ALARMBREAK;
		default:
			//ESTOP0;
			return SUCCEED;
	}
	//return SUCCEED;	//暂停
}
// 根 据 刀 座 设 定 是 否 需 要 检 测 振 动 刀 ?铣 刀  
extern int GetMainSocketCnt();	// 取主机座数 , 非刀具数 
void SetHeadAlarm(int socket,int subindex) //根 据 刀 座 设 定 是 否 需 要 检 测 振 动 刀 或 铣 刀 故 障 
{
	int BladeNo;
	int BladeIndex;


	if(MachineModel == GLK_MACHINE) // 多 裁 
	{
		bVibrationNeed = TRUE;
		return;
	}
	if(socket < 0 || socket > BladeMaxno-3)	// 非刀具
	{
		bVibrationNeed = FALSE;
		bMillingNeed = FALSE;
	}
	else
	{
		BladeIndex = m_Para.DesignPara.Socket_Info[socket].BladeIndex[subindex];
		BladeNo = m_Para.DesignPara.Blade_Info[BladeIndex].BladeNum;
		if(BladeNo == MILLING || BladeNo == MILLING1 || BladeNo == MILLING2 || BladeNo == MILLING3)
		{
			bVibrationNeed = FALSE;
			bMillingNeed = TRUE;
		}
		else if(BladeNo == POTBLADE || BladeNo == EOTBLADE  || BladeNo == EOTDRILL)
		{
			bVibrationNeed = TRUE;
			bMillingNeed = FALSE;
		}
	}
}
// 清 障 碍 标 志 , 清所有需暂停的故障 
void ClearAllBarrier(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bBarrier = 0;
	bMillingBad = 0;
	bVibrationBad = 0;
	bPvactoolow = 0;
	EnableInterrupt;
	BarrierType = 0;	 // 清 上 次 出 错 属性  

}

void ClearAllBarrier_formain(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bBarrier = 0;
	bMillingBad = 0;
	EnableInterrupt;
}

void ClearMillingErrFlag(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bMillingBad = 0;
	EnableInterrupt;		
}

//设 C 板查错标志 
//void EnCBoardQuickComm(void)
//{
//	CPU_SR_ALLOC();
//	
//	DisableInterrupt;
//	bCheckCBoard = 1;
//	EnableInterrupt;			
//}
//清 C 板查错标志 
//void ClrCBoardInterrupt(int *bCheckCBoard_bak)
//{
//	CPU_SR_ALLOC();
//	*bCheckCBoard_bak = bCheckCBoard;
//	DisableInterrupt;
//	bCheckCBoard = 0;
//	EnableInterrupt;			
//}

//void ResumCBoardInterrupt(int bCheckCBoard_bak)
//{
//	CPU_SR_ALLOC();
//	DisableInterrupt;
//	bCheckCBoard = bCheckCBoard_bak;
//	EnableInterrupt;			
//
//}

//-----清除所有电机警报 标志------------
void ClearAllMotorAlarm(void)  //未开中断前调用 
{
	//int i;
	//-----C board error initialize------
//	bCheckCBoard = 0;	
	CBoardErrorCode = 0;	
	CBoardErrorCodeCnt = 0;
	bPvactoolowCnt = 0;	// 气 压 检 测 
	bPvactoolow = 0;
	//------振动刀 警报初始化----------
	bVibrationBad = 0;
	VibrationCnt  = 0;

	//---------SDSP 信号 --------------------
	bNsdsp[0] =  1;	//
	bNsdsp[1] =  1;	//
	bNsdsp[2] =  1;	//
	bNsdsp[3] =  1;	//
	bPsdsp[0] =  1;	//
	bPsdsp[1] =  1;	//
	bPsdsp[2] =  1;	//
	bPsdsp[3] =  1;	//

	bNsdspCnt[0] =  0;	//
	bNsdspCnt[1] =  0;	//
	bNsdspCnt[2] =  0;	//
	bNsdspCnt[3] =  0;	//
	bPsdspCnt[0] =  0;	//
	bPsdspCnt[1] =  0;	//
	bPsdspCnt[2] =  0;	//
	bPsdspCnt[3] =  0;	//


	//------4 --motors-----------------
	bAlarm[0] =  1;	//no alarm
	bAlarm[1] =  1;	//no alarm
	bAlarm[2] =  1;	//no alarm
	bAlarm[3] =  1;	//no alarm 

	bRdy[0] = 0;		//no ready
	bRdy[1] = 0;		//no ready
	bRdy[2] = 0;		//no ready
	bRdy[3] = 0;		//no ready
	//--------5,6 motors------
	bAlarm[4] =  1;	//no alarm
	bAlarm[5] =  1;	//no alarm 
	//-----nes1,nes2-------------------
	bNes1 = 1;		//极限正常
	bNes2 = 1;		//极限正常 
	bInp3 = 1;
	bInp4 = 1;
	//-----EMG 急停--------------------
	bEmg = 1;		//急停正常 
	//--------cnt 清 0-----------
	bAlarmCnt[0] = 0;
	bAlarmCnt[1] = 0;
	bAlarmCnt[2] = 0;
	bAlarmCnt[3] = 0;
	bAlarmCnt[4] = 0;
	bAlarmCnt[5] = 0;

	bRdyCnt[0] =   0;
	bRdyCnt[1] =   0;
	bRdyCnt[2] =   0;
	bRdyCnt[3] =   0;
	bEmgCnt		=	0;
	bNes1Cnt	=	0;
	bNes2Cnt	=	0;


	//--------------外部信号------------------
	bXin1 = 0;
	bXin5 = 0;
	bXin6 = 0;
	//bXin7 = 0;
	bXin1Cnt = 0;
	bXin5Cnt = 0;
	bXin6Cnt = 0;
	bXin7Cnt = 0;
	

	//------Fpga 不能写-读----------
	BadFpgaWrite = 0;	//清
	BadFpgaRead = 0;

	//--------其它 ------------------
//	if(bLowAutoCut) bAutoCut = 1;	//电平切割
//	else			
	bAutoCut = 0;	//高电平切割 
	bAutoCutCnt = 0;
	bTakeaway	 = 0;

	//-----------------------------

}

int AutoCutScan(void)  // XIN6 电平检测 , 可根据 参数 实现 电平反向 
{
	int bFlag;
//-------自动切割信号扫描--------------
	bFlag = XIN6;
	if(bAutoCut == bFlag) 	//一致 
		bAutoCutCnt = 0;
	else
	{
		bAutoCutCnt++; // = *palmcnt + 1;
		if(bAutoCutCnt > 3)	//第 2+1次检测到则报警 
			bAutoCut = bFlag;
	}

//	if(bLowAutoCut) return !bAutoCut;  //低电平切割
//	else		 	
	return bAutoCut;	//高电平切割 
}
//  可以 设 一 个 报 警 响 应 时 间 
void SetAlarmGrade(int bAlmQuick) //设定机器报警灵敏 
{
	if(bAlmQuick)
	{
		ALARMTIME 		=	1;	//(2+1)*5  (3+1)*5 = 20ms 
		ALARMTIME_QUICK	=	2;	// 50ms 3	//快速反应信号 , 极限 响应
		ALARMTIME_EMG 	=	2;	  	// (9+1)*5 = 50ms
		ALARMTIME_OTHER	=	2;	//其它信号扫描 40ms ,对刀器检测, 振 动 刀 出 错 检 测 
	}
	else
	{
		ALARMTIME 		=	3;	//(2+1)*5  (3+1)*5 = 20ms 
		ALARMTIME_QUICK	=	4;	// 50ms 3	//快速反应信号 , 极限 响应
		ALARMTIME_EMG 	=	9;	  	// (9+1)*5 = 50ms
		ALARMTIME_OTHER	=	8;	//其它信号扫描 40ms ,对刀器检测, 振 动 刀 出 错 检 测 
	}
}

//---------------------------------
//---与刀智能联用, 无刀智能时, 则扫描断刀--5ms/次 100ms定 --------
U16 bKi_Hi = 0;
U16 BladeBreakCnt = 0;
void BladeBreakScan(void)	// 断刀扫描 Only use in interrupt 
{
	if(!bEnki_Function) 
	{
		BladeBreakCnt = 0; // 正常 
		bBladeBreak=0;	// 清断刀标志 
		return;
	}
	//------暂时封锁断刀检测 ------------
	BladeBreakCnt = 0; // 正常 
	return ;
}


//---------------------------------
// only use in interrupt 
void AlarmScan1(void) //all Motor alarm + rdy   // 带 障 碍 物 检 测
{
	int bFlag;
	int * palm;
	int * palmcnt;
//----------电机报号------------------------
	palm = bAlarm;
	palmcnt = bAlarmCnt;
	//----------Alarm1-----------------
	bFlag = Motor1ALM;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次到则报警 
			*palm = bFlag;
	}
	
	//----------Alarm2-----------------
	bFlag = Motor2ALM;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到 
			*palm = bFlag;
	}
	//-----------Alarm3----------------
	bFlag = Motor3ALM;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//-----------Alarm4----------------
	bFlag = Motor4ALM;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//-----------Alarm5----------------
	bFlag = Motor5ALM;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//-----------Alarm6----------------
	bFlag = Motor6ALM;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
//---------------RD CHECK---准备信号--------------------------
	palm = bRdy;
	palmcnt = bRdyCnt;
	//----------RD1-----------------
	bFlag = Motor1RDY;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//----------RD2-----------------
	bFlag = Motor2RDY;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//----------RD3-----------------
	bFlag = Motor3RDY;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	// 2+1次检测到则报警 
			*palm = bFlag;
	}
	//----------RD4-----------------
	bFlag = Motor4RDY;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME)	//第 2+1次检测到则报警 
			*palm = bFlag;
	}
	//------障碍物检测-扫描-置 bBarrier 标志 ---------------------
	bBarrier = BarrierScan();

}
// only use in interrupt 
void AlarmScan2(void) //-对刀器 拿起 + 刀槽到位 -振动刀 + 急停 
{
	int bFlag;
	int * palm;
	int * palmcnt;
//----------PSDSP 信号------------------------
	palm = bPsdsp;
	palmcnt = bPsdspCnt;
	//----------PSDSP1--------喷墨 信号 1---------
	bFlag = Motor1PSDSP;
	if(*palm == bFlag) 	// 一 致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > 1)	//第 4+1次到则报警 
			*palm = bFlag;
	}
	//----------PSDSP2-------喷 墨 信号 2-----------
	bFlag = Motor2PSDSP;  // in1
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > 1)	//第 4+1次到则报警 
			*palm = bFlag;
	}
	//----------PSDSP3-------喷墨 信号 3----------
	bFlag = Motor3PSDSP;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > 2)	//第 4+1次到则报警 
			*palm = bFlag;
	}
	//----------PSDSP4--------喷墨 信号 4---------
	bFlag = Motor4PSDSP;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > 2)	//第 4+1次到则报警 
			*palm = bFlag;
	}

//-----XIN1--对刀器拿走信号扫描--------------
	bFlag = XIN1;
	if(bXin1 == bFlag) 	//一致 
		bXin1Cnt = 0;
	else
	{
		bXin1Cnt++; // = *palmcnt + 1;
		if(bXin1Cnt > ALARMTIME_OTHER)	//第 2+1次检测到则报警 
			bXin1 = bFlag;
	}
	bTakeaway = bXin1;
//------MOTOREMG --- 急 停 信 号 ----------------
	bFlag = MOTOREMG;
	if(bEmg == bFlag) 	//一致 
		bEmgCnt = 0;
	else
	{
		bEmgCnt++;
		if(bEmgCnt > ALARMTIME_EMG)	//第 2+1次检测到则报警 
			bEmg = bFlag;
		if(!bEmg)	bThereEmg = 1;	//急停,表 示 需 复 位 
	}
	//--------------------------
	VibrationScan();	//振动警报扫描
	//----------------------------------
	MillingErrScan();	//铣刀故障扫描 
	//---------------------------------
	BladeBreakScan(); // 断刀扫描 Only use in interrupt

}

//only use in interrupt
void AlarmScan3(void) //极限信号-- Motor1NELS--Motor2NELS-
{
	int bFlag;
	int * palm;
	int * palmcnt;

	//--------- 气 压 检 测 报 警 -------
	VacPressureScan();

	//----------PSDSP 信号------------------------
	palm = bNsdsp;
	palmcnt = bNsdspCnt;
	//----------NSDSP1-----未用 ------------
	bFlag = Motor1NSDSP;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME_QUICK)	//第 4+1次到则报警 
			*palm = bFlag;
	}
	//----------NSDSP2----未用 -------------
	bFlag = Motor2NSDSP;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME_QUICK)	//第 4+1次到则报警 
			*palm = bFlag;
	}
	//----------NSDSP3-----未用 ------------
	bFlag = Motor3NSDSP;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > 1)	//第 1+1次到虮警 
			*palm = bFlag;
	}
	//----------NSDSP4----未用 -------------
	bFlag = Motor4NSDSP;
	palm++;
	palmcnt++;
	if(*palm == bFlag) 	//一致 
		*palmcnt = 0;
	else
	{
		*palmcnt = *palmcnt + 1;
		if(*palmcnt > ALARMTIME_QUICK)	//第 4+1次到则报警 
			*palm = bFlag;
	}

	//------INP3-----在用 -----
	bFlag = Motor3INP;
	if(bInp3 == bFlag) 	//一致 
		bInp3Cnt = 0;
	else
	{
		bInp3Cnt++;
		if(bInp3Cnt > ALARMTIME)	//第 3+1次检测到则报警 
			bInp3 = bFlag;
	}
	//------INP4----在用------
	bFlag = Motor4INP;
	if(bInp4 == bFlag) 	//一致 
		bInp4Cnt = 0;
	else
	{
		bInp4Cnt++;
		if(bInp4Cnt > ALARMTIME)	//第 3+1次检测到则报警 
			bInp4 = bFlag;
	}
//-----极限信号--------- Motor1NELS--Motor2NELS---------------------
	//-------Nes1----在用--------
	bFlag = Motor1NELS;
	if(bNes1 == bFlag) 	//一致 
		bNes1Cnt = 0;
	else
	{
		bNes1Cnt++;
		if(bNes1Cnt > ALARMTIME_OTHER)	//第 3+1次检测到则报警 
			bNes1 = bFlag;
	}
	//-----Nes2---在用------------
	bFlag = Motor2NELS;
	if(bNes2 == bFlag) 	//一致 
		bNes2Cnt = 0;
	else
	{
		bNes2Cnt++;
		if(bNes2Cnt > ALARMTIME_OTHER)	//第 3+1次检测到则报警 
			bNes2 = bFlag;
	}


}

//----------------------------
// 5ms/times
void AlarmScan(void)	//电机报警扫描 
{
//---------电机报警信号-+-----RD CHECK---准备信号--------------------------
	AlarmScan1();  // 障碍物 
//-------对刀器拿走信号扫描----+--自动信号扫描----
	AlarmScan2();
//----- 振 动 警 报 扫 描  + 铣 刀 故 障 扫 描 ---------
	AlarmScan3();
//------------------------------------------						  
}


//-----电机检测--不可恢复的警报检测-------
//I16 MotorAlarmCheck1(void) //检测 X,Y, Nes1,Nes2,Emg 信号,电机检测--不可恢复的警报检测-------
//{
//	int bBad;
//	//-------------------------
//	bBad = SUCCEED;
//	//------X,Y 警报-------------
//	if(MachineModel == SK_MACHINE)
//	{
//		if(!bRdy[0])	bBad = MOTOR1ALM;	//x
//		if(!bRdy[1])	bBad = MOTOR2ALM;	//y
//	}
//	else
//	{
//		if(!bAlarm[0])	bBad = MOTOR1ALM;	//x
//		if(!bAlarm[1])	bBad = MOTOR2ALM;	//y
//	}
//
//	if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE ) // GLK x2, SC SCT x2
//	{
//		if(!bAlarm[3]  && !DisX2AxisReset )	bBad = MOTOR4ALM;	//x2 报警  DisX2AxisReset
//	}
//	//if( (MachineModel == GLK_MACHINE)) // GLK x2
//	//{
//	//	if(!bAlarm[3] && !DisX2AxisReset )	bBad = MOTOR4ALM;	//x2 报警  DisX2AxisReset
//	//}
//
//	if(!bNes1)		bBad = LIMITALM1;	//limit1
//	if(!bNes2)		bBad = LIMITALM2;	//limit2 极限
//	if(!bEmg)		bBad = EMGALM; 		// MachineRdy = 0; 	// 需 复 位  //急停
//
//	//------ 出错码保存 ----------------
//	//if(bBad)
//	//	ReadAllMotorErrorCode();	// 读出错码
//
//	ErrorChkSave(bBad);
//
//	return bBad;
//}

I16 IDLE_AlarmCheck1(void) // 不保存, 防止 关机产生 警报  空闲 时 检测 Emg 信号,电机检测--不可恢复的警报检测-------
{
	int bBad;
	//-------------------------
	bBad = SUCCEED;
	//-------------------
	if(!bEmg)		bBad = EMGALM; 		// MachineRdy = 0; 	// 需 复 位  //急停

	 	
	return bBad;
}

//------use for alarm single select -------

void HighAlarm_A(int *bBad) // SC, SCT 无高 
{
	*bBad = 0;
}
//{
//	if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))  //无高度
//		return;
//	if(BKM3_MACHINE)	return;	// BKM3 不 检 测
//
//	//-----------------Socket 1 ------------
//	if(bEnAlarmU) // 高度轴 U , 高度 1
//	{
//		if(HighIsbRdy)//u
//			{if(!bRdy[3])	*bBad = MOTOR4ALM; } // 高度 1
//		else
//			{if(!bAlarm[3])	*bBad = MOTOR4ALM; }
//	}
//	if(MachineModel == BKM_MACHINE) // BKM1 一定有 高度 2
//	{
//		if(!bAlarm[5])	*bBad = MOTOR6ALM;	//w 高度  台达2电机机头
//	}
//	else
//	{
//	if(bEnAlarmW) // 高度 2
//		{if(!bAlarm[5])	*bBad = MOTOR6ALM;	}	//w 高度  台达2电机机头
//	}
//	if(bEnInp4)		// 高度 3
//		{if(!bInp4) *bBad = MOTOR8ALM; }  //扩展 高度 台达3电机机头 , 使用 Wsvon 口锁定电机 ,Yencoder 读编码器
//}
void HighAlarm(int *bBad) // SC, SCT 无高 
{
	HighAlarm_A(bBad);
	ErrorChkSave(*bBad);
}
int	GetAxisZAlarm(int headno)
{
	return SUCCEED;
}
//{
//	int bad = 0;
//	switch(headno)
//	{
//		case 0:
//			if(RotateIsbRdy)// Maxon Rotate 电机报警 Z 轴电机
//				{if(!bRdy[2])	bad = MOTOR3ALM;	}
//			else
//				{if(!bAlarm[2])	bad = MOTOR3ALM;	}
//			break;
//		case 1:
//			if(!bAlarm[4])	bad = MOTOR5ALM;		//v 旋转 	台达2电机机头
//			break;
//		case 2:
//			if(!bInp3)	bad = MOTOR7ALM;		// 旋转 台达3电机机头 , 使用 Vsvon 口锁定电机 ,Xencoder 读编码器
//			break;
//		default:
//		break;
//	}
//	return bad;
//}

void RotateAlarm_A(int *bBad)  //4机头同时报, 无故障时 bBad值不变, SC, SCT 一定为台达单电机机头 
{
	*bBad = 0;
}
//{
//	if(bEnAlarmZ) // Rotate 轴 Z 旋转
//	{
//		if(RotateIsbRdy)// Maxon Rotate 电机报警 Z 轴电机
//			{if(!bRdy[2])	*bBad = MOTOR3ALM;	}
//		else
//			{if(!bAlarm[2])	*bBad = MOTOR3ALM;	}
//	}
//	if(MachineModel == BKM_MACHINE) // BKM1, BKM3, 一定有 旋转 2
//	{
//		if(!bAlarm[4])	*bBad = MOTOR5ALM;		//v 旋转 	台达2电机机头
//	}
//	else
//	{
//	if(bEnAlarmV)
//		{if(!bAlarm[4])	*bBad = MOTOR5ALM;	}	//v 旋转 	台达2电机机头
//	}
//	if(bEnInp3)
//		{if(!bInp3)	*bBad = MOTOR7ALM;	}	// 旋转 台达3电机机头 , 使用 Vsvon 口锁定电机 ,Xencoder 读编码器
//}

void RotateAlarm(int *bBad)  //4机头同时报, 无故障时 bBad值不变, SC, SCT 一定为台达单电机机头 
{
	RotateAlarm_A(bBad);
	ErrorChkSave(*bBad);
}

//-----------W 轴 报 警 检 测 ---GLK use----------
int GetWAxisAlarm(void) //use in glk   过窗报警
{
	if(bEnWMotorAlarm )	
	{
		if(!bAlarm[5])	
		{
			ErrorChkSave(MOTOR6ALM);
			return MOTOR6ALM; // GLK 过 窗 电 机 出 错 
		}
	}
	return SUCCEED;
}

// 机 头 警 报 检 测 
I16 HeadAlarmCheck(void)
{
	int  bBad;
	bBad = SUCCEED;

	if(IsThereHead())	// 无 机 头 不 报 警 
	{
		RotateAlarm(&bBad);  //Z
		HighAlarm(&bBad);		//U  , SC,SCT 会自动不检测高度 
	}
	//if(bBad)	
	//	ReadAllMotorErrorCode();	// 读出错码 , 只能主程序 调用 

	return bBad;
}

// 高 度 警 报 检 测 
I16 GetHighAlarm(void)  //EK 不调 用 
{
	int  bBad;
	bBad = SUCCEED;
//	if(MachineModel == MANUALMODEL_MACHINE)	// 自 动  
//	{
//		if(bEnHighalarm) 	HighAlarm(&bBad);
//	}
//	else
	{
		if(IsThereHead())	HighAlarm(&bBad);		//U  , SC,SCT 会自动不检测高度 
	}
	return bBad;
}

// 旋 转 警 报 检 测 
I16 GetRotateAlarm(void)  //EK 不调用 
{
	int  bBad;
	bBad = SUCCEED;
//	if(MachineModel == MANUALMODEL_MACHINE)	//自动定义机型
//	{
//		if(bEnRotatealarm)    //Z 
//		{
//			RotateAlarm(&bBad);
//		}
//	}
//	else
	{
		if(IsThereHead())	//需要检测复位是否成功
		{
			RotateAlarm(&bBad);
		}
	}
	return bBad;
}

//int GetUnClearError(void)
//{
//	int bBad = SUCCEED;
//	if(BadFpgaWrite) 	bBad = INTERRUPTFPGAERR1;
//	if(!bNes1)			bBad = LIMITALM1;	//limit1
//	if(!bNes2)			bBad = LIMITALM2;	//limit2 极限 
//	if(!bEmg)			bBad = EMGALM;	// 急 停  
//	return bBad;
//}
//
int GetEmg(void)
{
	if(!bEmg)			return EMGALM;	// 急 停  
	else				return SUCCEED;
}

//----------报警检测-- 障碍物检测---------------------
//返回0表示无错误
//1. 可恢复的只设 PAUSE， 返回 0 即 SUCCEED 
//2. 不可恢复的 直接返回 非0值 ,快速停机 
//3. X,Y 出错, 极限, ,-----不可恢复   急 停 ----可 设 置 恢 复 
//4. u,h 出错, 障碍物, 其它错误---------可恢复 
// 5. 只有运动才有可能的报警 ---
extern U16 Glk_states ;	// 终 端 设 备 工 作 状 态 
extern int LastErrorCode ;
extern int bGlobalHeadReset; // LastErrorCode 全局机头复位标志 
extern int bRangeOver;
//int Mutex_Pause = 0;
//int bEnMutex_Pause = 0;
extern int FLAG_OLSx[3];

I16 GetAlarm_B(void) // 只保存 导致暂停的一些 原因. 只 能 由 运 动 调 用 ,  否 则 可 能 出 错
{
	int nRet = SUCCEED;
	//-------- --气 域 警 ----铣 刀 报-------
	if(bBarrier)
	{
		if(!m_Pause){ErrorChkSave(DSPBARRIER); 	BarrierType = BARRIERTYPE;	}//1
		m_Pause = 1;	//设暂停标志
		bFastStop = 1;	// 快速停标志
	}
	if(bRangeOver && dspstatus == DSPCUTTING && FpgaVersion >= 215)	{	printf("\n Chk_Range_Over");	return ZHUGUANG_ERROR; } // 超出切割范围


	//------ 上 次 出 错 标 志 检测----------
	nRet = LastErrorCode;	// 该标志由 程序
	if(nRet != SUCCEED) // 由调用 程序 保存出错码
	{
		return nRet;
	}

	//------Fpga 写 检测----------
	if(BadFpgaWrite)
	{
		nRet = INTERRUPTFPGAERR1; //Fpga 不能写
		return nRet;
	}

	//--------激光刀 报警 -------------------
	if(/*currentBladeNum == LASERBLADE && */ CurrentDownGrade >= 1) //激光刀
	{
		int err = SUCCEED;
		if(!FLAG_OLSx[1])		{ ESTOP0;	err = HIGHVOTAGEERROR; }      // 激光高压报警//INTERRUPT
		else
			if(!FLAG_OLSx[2])	{ ESTOP0; 	err = HIGHTEMPERATUREERROR;}  // 水冷 或  激光温度报警 //IN
		else					err = SUCCEED;
		if(err != SUCCEED) {
			if(!m_Pause){ ErrorChkSave(err );	BarrierType = err;}	// 振 动 刀 出 错
			m_Pause = 1;
		}
	}
	//------------------------------------------
	return SUCCEED;
}


I16 GetAlarm_A(void) // 只保存 导致暂停的一些 原因. 只 能 由 运 动 调 用 ,  否 则 可 能 出 错  
{
	//------- 本地址 警报 -----------
	int bLocalAlarm = GetAlarm_B();	//
	if(bLocalAlarm != SUCCEED) 	return bLocalAlarm;

	return SUCCEED;

}


I16 GetAlarm(void) //只 能 由 运 动 调 用 ,  否 则 可 能 出 错  
{
	int nRet;
	nRet = GetAlarm_A();
	ErrorChkSave(nRet);
	return nRet;
}

//------Fpga alarm check ------------
BOOL FpgaAlarmCheck(void)
{
	int nRet;
	nRet = SUCCEED;
	if(BadFpgaRead)	 		nRet = READCRCERR;//Fpga 不能读
	else if(BadFpgaWrite) 	nRet = INTERRUPTFPGAERR1; //Fpga 不能写	 

	ErrorChkSave(nRet);
	
	return nRet;
}
//------Fpga alarm ----极限检测---急停检测----X,Y--电机检测---
//报 警 检 测 
BOOL NormMachineAlarmChk(void)
{
	int nRet;
	
	//------Fpga alarm check ------------
	nRet = FpgaAlarmCheck();	//Fpga 警报检测 
	if(nRet != SUCCEED ) 	return nRet;
	//-------- 极 限 检 测 --- 急 停 检 测 ---- X,Y--- 电 机 检 测 ---------
	//nRet = MotorAlarmCheck1();
	//if(nRet != SUCCEED ) 	return nRet;

	//------ 上 次 出 错 标 志 检测----------
	nRet = LastErrorCode;	// 该标志由 程序出错时置上 

	return nRet;
}

//报 警 检 测 
BOOL IDLE_armChk(void)
{
	int nRet;
	
	//------Fpga alarm check ------------
	//nRet = FpgaAlarmCheck();	//Fpga 警报检测 
	//if(nRet != SUCCEED ) 	return nRet;
	//-------- 极 限 检 测 --- 急 停 检 测 ----无 X,Y--- 电 机 检 测 ---------
	nRet = IDLE_AlarmCheck1(); //   空闲 时 检测  Nes1,Nes2,Emg 信号,电机检测--不可恢复的警报检测-------
	if(nRet != SUCCEED ) 	return nRet;

	//------ 上 次 出 错 标 志 检测----------
	nRet = LastErrorCode;	// 该标志由 程序出错时置上 

	return nRet;
}

//----------------------------------------------------------
//void Sleep(unsigned long timer)
//{
//	MC_Delay_us(timer);
//}
extern kMotionCode  MMotionCode[];
extern kMotionCode  HMotionCode[];
void KoryMotion_ini(void)  //KoryMotion_KoryMotion
{
 	MMotionCode[0].LineType = NODATA; //无数据
 	HMotionCode[0].LineType = NODATA; //无数据
	m_bStop=FALSE;
	m_Pause=FALSE;
}

//手柄初始化
void iniManualvel(void)
{
	bOverMoveEn = 0;	// 超 切割 范围 移动 允许 标志   
	HandlerX_vel = 0.0;
	HandlerY_vel = 0.0;
	HandlerH_vel = 0.0;	//高度
	HandlerAcc  = 200.0/Precision/10.0; //0.2m/ss, 0.125m/ss 值/10
	//lastKeyValue.handley = lastKeyValue.handlex = 0x80;	//无手柄
	bManuanPad = 1; //打开手操器 
	if(dspstatus == DSPMANBITE) // 
	{
		Fun_Pause = 1;	//m_Pause = 1;	//停 止 过 窗  设 停 止 标 志 
	}
	nManbite = 0; // 清 手  过 窗

}

//void SKChangeMa(U32 acc)
//{
// 	int i = 0;
//     Ma=acc;
//
//   	while(i<4)
//   	{
//	 if(AccChange()) break;
//   	 i++;
//	}
//
//}

//void ResetMa(void)
//{
//    int i = 0;
//
//    Ma= m_Para.MotionPara.Cutting_acc;	//  LINEACC;
//   	while(i<4)
//   	{
//	 if(AccChange()) break;
//   	 i++;
//	}
//
//}



//--------------------------------------------------------------------------
F32 MotionDistance;
//初始化需关中断，否则可能出错
//关中断 
void InitialMotion(void)  // 关轮转刀, 电振动刀
{
	//unsigned long temp;
	struct command_regs1 fpgacmd;


	//------------------------------------------
 	bFpgaErr = 0;
	bFpgaResetTest = 0;
 	DisplayModel = 0;	//LINECNT24;	//行 24 
	BarrierType = 0;	// 无 暂 停  错 误 
	bVibrationNeed = FALSE;

	//------C 板始化 --------------
	CBoardInfo.bVerify_ver = FALSE;
	CBoardInfo.bVerify_range = FALSE;
	CBoardInfo.bVerify_function = FALSE;
	bMillingBad = 0;	//?
	bMillingBad1 = 0;
	bMillingNeed = 0;	//	MachineErrorCode = SUCCEED;
	//----------高度检测,io控制(?对刀,等)初始化--InitialSKdata();--------------------------
	bBarrier = 0;	//-----障碍物扫描初始化-------
	bBarrier1 = 0;
	bIr = 0;			//障碍物
	//InitialSKdata();
	bPumpOn = 0;		//气泵关 
	//-------------FPGA 使用------------------------
 	m_Pause=m_bStop=0;

 	MachineRdy = 0;
	bTest = 0;		//始化?
	bRealTime = 0;	//默认为有队列发送
	bFpgaFull = 0;  //用于无队列发送时与FPGA同步

	//FPGA控制IO初始化------------add 2011.2.1 by wuyj
	MotionVarBlock.FPGAIOsCtrl.cmd = 0;  //p->CmdorOther.all = 0x00;
	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.all = 0;
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.all = 0;
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.all = 0;
	MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.all = 0;
	MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = 0; //笔跳起

	MotionDistance = 0.0;		// 运嗬?
	MotionTime = 0.0;
	MotionDt	= 0.0;
	MotionVarBlock.maxacc = ABSACC;		//最大允许加速度
//	MotionVarBlock.maxSacc_F = SACC_F;
	MotionVarBlock.maxvel = STARTV;		//当前需到的速度
	MotionVarBlock.vv0 = STARTV;
	MotionVarBlock.arcx0 = 0l;
	MotionVarBlock.arcy0 = 80l;
	MotionVarBlock.arcxe = 80l;
	MotionVarBlock.arcye = 0l;
	MotionVarBlock.dtx 	 = 0l;
	MotionVarBlock.dty	 = 0l;
	MotionVarBlock.dtz 	 = 0l;
	MotionVarBlock.dtU	 = 0l;
	MotionVarBlock.dtV	 = 0l;
	MotionVarBlock.dtW	 = 0l;
	MotionVarBlock.acc		= LINEACC;
	MotionVarBlock.arc_r		= 1L;
	//
	ClrMotionVarPosition();  // InitialMotion 上电 复位前

	//运动参数
	MotionVarBlock.bSelLine			= SINGLELINE;		//选直线(暂停后恢复运动用)
	MotionVarBlock.bbixy_b			= 0;	// sxy / sxyz 的比值 有 效 
//	MotionVarBlock.bCurve			= 0;	// 曲 线 切 ? 
	MotionVarBlock.LASER_PWR		= 10;	//圆弧切割速度
	MotionVarBlock.PathCutVel		= PATHSPEED;	//自由曲线速度	
	MotionVarBlock.revervel		= ABSVEL;	//最大绝对速度
	MotionVarBlock.bbixy			= 1;		// sxy / sxyz 的比值 
//	MotionVarBlock.PauseKey			= 0;		//暂停键
//	MotionVarBlock.CancelKey		= 0;		//取消键
//	MotionVarBlock.CurveAcc			= SACCMAXACC ;	// 曲 线 铀 	//圆弧加速度
//	MotionVarBlock.CurveVacc		= MAXVACC;	//向心加速度
	//sacc计算
	//SaccCaluclateMinDist();	//计算minSacc_T,minSacc_S;
	MotionVarBlock.EmgRev 	= 0;	//bit0急停，bit1暂停,不反向
	MotionVarBlock.Dirrev   = 0;	//bit0-motor1,...bit9-motor10,FPGA方向信号不反向,bit10-bit15空
	//补偿脉冲
	//MotionVarBlock.BacklashX = 10;
	MotionVarBlock.BacklashY = 10;
	MotionVarBlock.BacklashZ = 10;
	MotionVarBlock.BacklashU = 10;
	MotionVarBlock.BacklashV = 10;
	MotionVarBlock.BacklashW = 10;
//	MotionVarBlock.BacklashJ = 10;
//	MotionVarBlock.BacklashK = 10;
//	MotionVarBlock.BacklashL = 10;
//	MotionVarBlock.BacklashM = 10;
	//防振动开
	MotionVarBlock.bSuppress = 1;
	//MotionVarBlock.ReversTime 	= REVERSTIME;	//10ms
	//MotionVarBlock.ForwardTime 	= FORWARDTIME;	//40ms

	ClearCmd2(&fpgacmd);  //清0
    Queue_init();	 //初始化命令队列

}

extern F32 STARTVEL;
//根
void IniMotionVarByPara(void)
{
	MotionVarBlock.maxvel 		= STARTVEL;		//当前需到的速度
	MotionVarBlock.vv0 			= STARTVEL;

	MotionVarBlock.acc			= MachineEmpty_acc;  //T形加速度
//	MotionVarBlock.saccfirstPx 	= 0l;
//	MotionVarBlock.saccfirstPy	= (U32)(-Ma);

	//运动参?
	MotionVarBlock.bSelLine			= SINGLELINE;		//选直线(暂停后恢复运动用)
	MotionVarBlock.bbixy_b			= 0;	// sxy / sxyz 的比值 有 效 
//	MotionVarBlock.bCurve			= 0;	// 曲 线 切 割  
	MotionVarBlock.LASER_PWR		= 10;	// 激光功率
	MotionVarBlock.PathCutVel		= MachineCutting_Vel;	//自由曲线速度	
	MotionVarBlock.revervel		= ABSVEL;	//最大绝对速度
	MotionVarBlock.bbixy			= 1;		// sxy / sxyz 比值 
//	MotionVarBlock.PauseKey			= 0;		//暂停
//	MotionVarBlock.CancelKey		= 0;		//取消键
//	MotionVarBlock.CurveAcc			= MachineCutting_acc ;	//曲线加速度		//圆弧加?
//	MotionVarBlock.CurveVacc		= m_Para.MotionPara.racc;	// MachineRotate_acc;	//向
}

// 运动时改变加速度
//bool AccChange(void)
//{
//	return SetLinearAcc(Ma);
//}

//-----------------------清值----------------------------------
void ClrMotionVarPosition(void)
{
	MotionVarBlock.AbsX	 	= 0;
	MotionVarBlock.AbsY	 	= 0;
	MotionVarBlock.AbsZ	 	= 0;
	MotionVarBlock.AbsU	 	= 0;
	MotionVarBlock.AbsV	 	= 0;
	MotionVarBlock.AbsW	 	= 0;
//	MotionVarBlock.AbsJ	 	= 0;
//	MotionVarBlock.AbsK	 	= 0;
//	MotionVarBlock.AbsL	 	= 0;
//	MotionVarBlock.AbsM	 	= 0;
	//方向
	MotionVarBlock.DirX		= 1;	//正方向
	MotionVarBlock.DirY		= 1;
	MotionVarBlock.DirZ		= 1;
	MotionVarBlock.DirU		= 1;
	MotionVarBlock.DirV		= 1;
	MotionVarBlock.DirW		= 1;
//	MotionVarBlock.DirJ		= 1;
//	MotionVarBlock.DirK		= 1;
//	MotionVarBlock.DirL		= 1;
//	MotionVarBlock.DirM		= 1;
}

struct command_regs1 FpgaCmdA;
int bCmdAtoCmd = 0;	// 中断不能写转主程序写
int bCmdWritting = 0; // 正在写 标志, 主程序设的 
void WriteFpgaCmdA(struct command_regs1 *p) // 在 bTest || bRealTime 状态下造成 指令丢失。 Use in interrupt; 只能用于写 Only use for write IO 口, 否则可能出错  只 写 入 互 斥 Mutex, 其它未使用  
{
	
	if(bTest || bRealTime) return ; // 命 令 丢 掉 
	if(bFpgaErr)  return ;		// 出 错 直 接 返 回 ,命 令 丢 掉 
	p->dt = 0.0;

	//-------- WriteInA 写则 主程序 Axis6MoveB 中 写 入 -------------
	
	if(bCmdWritting || !WriteInA(p)) // FPGA <1.3.9 则 振动不明显,但不能杜绝, 主程序在写 或 写 不 进, 上 次 未 写 则 覆 盖 
	{
		ScibSendDataInInterrupt("_D");  // _D 表 延 迟 写, Only use in interrupt  一次最多 传 30 字节
		if(bCmdAtoCmd)	ScibSendDataInInterrupt("_FG");	// 覆 盖 提 醒
		FpgaCmdA = *p;
		bCmdAtoCmd = 1; // 设写标志 , 中断设的
		return ;  // 1 表示成功, 返 回 成 功  
	}
	bCmdAtoCmd = 0;	// 不需要 转主程序写
	return ; 	// 1 表示成功, 返 回 成 功 
	
}

extern int 			NoFpgaINTtime;
//向FPGA写朐硕刂浦钢噶?Direct=1则直接写入FPGA
//直接写, 命令多用于调试,手柄.
//F32 QueueDistance = 12000.0;	//6000.0;
int Debugbeak = 0; 
F32 QueueTime = 0.1;	// 50ms //0.001;	// 1ms QUEUELIMITTIME;	// 200ms
//extern int bMotionIdle35ms;	// 运动 队列 空闲 35ms 标志
extern int nT35mstimer;
extern timeCallback_x nT35mstimer_callback;
//extern I16 MDelAlarm_Fun(I16 handlex,timeCallback_x callback); // 调用前需关中断.  T1, handle 句柄 ,清除 警报 提醒
extern void T35msIdleRep(void);
extern int bMove6_u, bMovez; // 测试 For debug 
//volatile int bDebugMove = 0;
bool WriteFpgaCmd(struct command_regs1 *p,bool bDirect) //返回 0, 1,
{
	volatile bool uReturn;
	unsigned int i;
	//CPU_SR_ALLOC();

	//DELAY_US(100000); //DEBUG
	//ESTOP0;
	if(bDirect || bTest || bRealTime)
	{
		i=0;	
		uReturn = WriteIn_Fpga_Direct(p); // 返回 0, 1, pass  // 会关中断 
		while(!uReturn)
		{
			ESTOP0;
			OSTimeDly(1);	// 2ms //DELAY_US(1000);	//等 1 ms
			uReturn = WriteIn_Fpga_Direct(p); //返回 0, 1,pass // 会关中断 
			if(i++ > 4) break;	//4次
		}
	}
	else	//队列方式
	{
		if(bFpgaErr)  { ESTOP0; return 1;}	//出错直接返回,命令丢掉

		//-------------------
		i=0;
		while(MotionTime > QueueTime )	// 限低速,  时间	//0.15s
		{ 
		   if(p->dt == 0.0) break;
		   OSTimeDly(1);	// 2ms DELAY_US(2000);	//等 2ms
			if(i++ > 500) break;	//1s ,队列不空则返回失败	
			if(i > 200) { // 0.2s 
				Debugbeak = 1;//Only for debug 正确性, 仿真用  
				OSTimeDly(1);	// 2ms DELAY_US(2000);	//等1ms
			}
		}	
		//------写 入------------
		uReturn = WriteIn(p);  // 返回 0, 1, 时间 dt , 距离 savepps 存 到 MotionTime, MotionDistance  
		
		while(!uReturn)
		{   
			if(NoFpgaINTtime >= 100) ESTOP0;  //0.5S
			OSTimeDly(1);	// 2ms DELAY_US(2000);　	// 等2ms
			uReturn = WriteIn(p); //返回 0, 1,  间 dt , 距?savepps 自动保存 到 MotionTime, MotionDistance 中
			if(i++ > 2000) { ESTOP0; break;	} //4s, 200 = 0.2s,队列不空则
		}
	}

	if(uReturn == 0 )	//|| bFpgaResetTest) 
	{
		if(dspstatus == STARTFPGA) return uReturn;	//还未启动fpga返回  
		if(!(bDirect || bTest || bRealTime)) //直接写命令报警码不在此处
		{ ESTOP0;	ErrorChkSave(QUEUEOVER);  }//
		uReturn = 0;	//不可恢 复 
	}
	return uReturn;
	
}

//-----------save cmd for check--------------

void savecmd(void)
{
  //if(bTest || bRealTime) {MotionVarBlock_bak7 = MotionVarBlock_bak6;MotionVarBlock_bak6 = MotionVarBlock_bak5;MotionVarBlock_bak5 = MotionVarBlock_bak4;
  //MotionVarBlock_bak4 = MotionVarBlock_bak3; MotionVarBlock_bak3 = MotionVarBlock_bak2;MotionVarBlock_bak2 = MotionVarBlock_bak1;
  // MotionVarBlock_bak1 = MotionVarBlock_bak; MotionVarBlock_bak = MotionVarBlock; } //test
}



// 新加速度的算法如下
// 积分速度（频率） 100M/5/10 = 2Mhz  acc = 2Mhz*stepsin*ri/denom;(denom>=r),
// 时间：	T=ri/(ri*2M)/denom)=ri*denom/(2M*ri)=denom/2M(s)(denom>=ri), （sacc时，r为半径，Tacc时，r为max(x,y)的值或 xy合成值。denom为加速度模长，denom>=ri;
// 速度：	vel = v0+ri*stepsin; dtvel = vel-v0= ri*stepsin;
// 加速度：	acc = dtvel/T= stepsin*ri/(denom/2M) = 2M*stepsin*ri/denom;(denom>=ri)
// 当rin<10 时，只设初速度
// 需设置:  halfdtvel(ri),accdenom,steps,v0,bsacc
// 当 steps==1. maxacc= 2M*1*500k/500k = 2M, 0.006mm/pps 2Mpps/ss=12000mm/ss=12m/ss=1.2G;
U16 GetAccSteps(F32 accpps)
{
	U16 steps;
	U32 maxacc = fabs(accpps);
	ESTOP0;
	steps = maxacc/2000000L;
	steps += 1;
	if(steps >15)  steps = 15;
	return steps;
}





extern bool IsSocketBodyUp(void);	// 刀槽
extern bool IsSocketLipUp(void);	// 刀 盖 抬起是否到位
#define UPBLADEIOLEVEL		1
#define DOWNBLADEIOLEVEL	0





extern int  F_OU_CoorResponse(int headno,int bliandong);	//机头,  联 动 响 应  , 只对 F_OU 响应  
extern int Y2MoveTo_A(F32 ofppsy);  // 只能移动到正位置, Head2 单独工作时, Absy 可 能 改 变 ,其它这会改
extern void ToLianDongandCoor(void ); //刺谢?, 选 刀 1 联动 
extern void GetRangeY(F32 *pmax,F32 * pmin);
extern void GetRangeX(F32 *pmax,F32 * pmin);
extern void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub,F32 *dx,F32 *dy); //pps 
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);

int RangeLimitx(int dthigh,int rang)
{
	int xx = abs(rang);
	if(abs(dthigh) > xx)
	{
		if(dthigh > 0) 	dthigh = xx;
		else			dthigh = -xx;
	}
	return dthigh;
}




//  开关红 
BOOL RedlightOnOff(int bOn)
{
	DspIOBlock.X006 = !bOn;
	WriteDspIO();
	return SUCCEED;
}






LaserData laserPara; // 激光参数


void WaitbFpgaFull()
{
	long i=0;
	while(bFpgaFull)
	{
		i++;
		if(i== 100000) {ESTOP0; i= 0;}
	}
}

extern 	I32 CombinData24(U16 *pPara);
I32 GetLS_LF_delayus(int bOn)
{
	I32 tmp;
	//--------------------------------------
	if(bOn )	{ // 开光 延迟
		tmp = CombinData24(&m_Para.ExpandPara[35]);
		if(tmp < 0)  tmp = 0;  // 负数则清 0
	}else { // 关光 延迟
		tmp = CombinData24(&m_Para.ExpandPara[38]);
		if(tmp < 0)  tmp = 0;  // 负数则清 0
	}
	return tmp;
}

//------6 轴函 数 ----若不需 Z,U 到 V,W 的切换时,实际为 6 轴 插补运动函数-----------
int clrfpgabug = 0;  //CancelQueueFpgaCmd
extern F32 Get6AxisLineMolen(I32 Dx,I32 Dy,I32 Dz,I32 Du,I32 Dv,I32 Dw,F32 Expand); // 求 muti 距离 长
// 	if(CardModel == 0)	return ;  //

U32 	FpgaLast_LASER_PWR = 0L ,FpgaLast_Mvt = 0L ;

bool Axis6MoveB(bool bXYZMove,bool bUVWMove,bool bArc,bool bLoad) //4轴,若不需 Z,U-->V,W   ,为 6 轴 插补
{

	int revpls;
	union	MotionCommandBlock_var	    MotionCmdTemplate;	 //运动命令结构体(不包括短格式命令)
	struct command_regs1 *p = &MotionCmdTemplate.FPGACmd_format;
	long v0 ; //= Mv0*2/10; // v0 在 FPGA 扩大 5倍
	int bNox11 = 0;
	
	//------------------------------------------
	p->dt = 0.0; p->savepps = 0.0; revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0

	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd

	if(bArc)
	{		// 圆 弧  ,  arcx0,arcy0,arcxe,arcye 方向 已定，无需再重定方向, 需加入 arc_r

		p->CmdorOther.all = 0x01;
		p->data1.all = (MotionVarBlock.arcx0 & 0xFFFFFF);  // 圆弧才有起点
		p->data2.all = (MotionVarBlock.arcy0 & 0xFFFFFF);
		//---- 发送 --------------------
		if(! WriteFpgaCmd(p,0)) return 0;	//写入FPGA,不成功则返回0


		p->CmdorOther.all = 0x02;
		p->data1.all = (MotionVarBlock.arcxe & 0xfFFFFF);  // 圆弧才有起点
		p->data2.all = (MotionVarBlock.arcye & 0xfFFFFF);
		//---- 发送 --------------------
		if(! WriteFpgaCmd(p,0)) return 0;	//写入FPGA,不成功则返回0
		//-------- dtz , arcs ， arcs 为模长  ----------
		p->CmdorOther.all = 0x03;
		p->data1.all = (MotionVarBlock.dtz & 0x0FFFFFF); //  dtz
		p->data2.all = (MotionVarBlock.arcs  & 0x0FFFFFF); // z 模长 使用 。  线段长 （圆弧时 arcs , 直线时 的 xyzlen）
		//---- 发送 --------------------
		if(! WriteFpgaCmd(p,0)) return 0;	//写入FPGA,不成功则返回0

		//-------- 圆 弧 r,arcs      4-------------------
		//r,arcs      4
		p->CmdorOther.all = 0x04;
		if(!bArc)	MotionVarBlock.arc_r = MotionVarBlock.arcs; //  非 圆 弧  r = arcs
		p->data1.all = (MotionVarBlock.arc_r & 0x0FFFFFF); // 弧 模 长
		p->data2.all = (MotionVarBlock.arcs  & 0x0FFFFFF); // 模长。  线段长 （圆弧时 arcs , 直线时 的 xyzlen）
		//---- 发送 --------------------
		if(! WriteFpgaCmd(p,0)) return 0;	//写入FPGA,不成功则返回0

	}else{ // 线段 dx,dy,dz,arcs
		if(FpgaVersion < 216)
		{
			//------- dx,dy ------------
			p->CmdorOther.all = 0x02;
			p->data1.all = (MotionVarBlock.dtx & 0x0FFFFFF);  // 圆弧才有起点
			p->data2.all = (MotionVarBlock.dty & 0x0FFFFFF);
			if(! WriteFpgaCmd(p,0)) { ESTOP0; return 0; }	//写入FPGA,不成功则返回0
			//-------- dtz , arcs ， arcs 为模长  ----------
			p->CmdorOther.all = 0x03;
			p->data1.all = (MotionVarBlock.dtz & 0x0FFFFFF); //  dtz
			p->data2.all = (MotionVarBlock.arcs  & 0x0FFFFFF); // z 模长 使用 。  线段长 （圆弧时 arcs , 直线时 的 xyzlen）
			//---- 发送 --------------------
			if(! WriteFpgaCmd(p,0)) return 0;	//写入FPGA,不成功则返回0

		}else{ //高版本 FPGA >= 216
//			if(	FpgaLast_LASER_PWR == MotionVarBlock.LASER_PWR &&	FpgaLast_Mvt == Mvt && !laserPara.bDotPwr)
//			{
//				//-------- 同步写 开 激光 --------------
//				if(bLaserOnSyn) // 需先开激光
//				{
//					printf(" SYNR"); // 等待写
//					bFpgaFull = 0;  // 先清除忙标志 , 否则可能死锁
//					bLaserOnSyn = 0; // 同步写标志清 0
//					laserPara.bEnPwm = 1; //开 激光 PWM
//					//delayus = GetLS_LF_delayus(laserPara.bEnPwm);
//					if(!Laser_Power_SET(&laserPara,GetLS_LF_delayus(laserPara.bEnPwm)) )	return 0;  // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm
//					bFpgaFull = 1;  // 恢复
//				}
//
//				ESTOP0;
//				bNox11  = 1; // 无需 0x11
//				p->CmdorOther.all = 0x15; // 无0x11 自己启动
//				p->dt = MotionDt;
//			}else
			{
				//ESTOP0;
				p->CmdorOther.all = 0x14;
			}
			//------dx,dy,dz,arcs--------------
			p->data1.all = (((MotionVarBlock.dtx & 0x00000FFF)<<12) |((MotionVarBlock.dty & 0x00000FFF)<<0)); // x,y 移动值
			p->data2.all = (((MotionVarBlock.dtz & 0x00000FFF)<<12) |((MotionVarBlock.arcs & 0x00000FFF)<<0));// z 移动值，z 模长 直线 xyzlen
			//---- 发送 --------------------
			if(! WriteFpgaCmd(p,0)) { ESTOP0; return 0; }	//写入FPGA,不成功则返回0
		}

	}
	//-------------------------
	if(!(bTest || bRealTime)){
		revpls = MotionVarBlock.arcs; //
		if(MSxy > 1.0) { if(MSxy < revpls) revpls = MSxy; }//if(fabs(revpls - MSxy) > 20 && fabs(MotionVarBlock.dtz) > 20)  { ESTOP0; printf(" Distance_ERR ") ; } //MSxy;	// 取脉冲值
	}

	if(!bNox11){
		//-------- 同步写 开 激光 --------------
		if(bLaserOnSyn)
		{
			//F32 delayus;
			printf(" SYNR"); // 等待写
			bFpgaFull = 0;  // 先清除忙标志 , 否则可能死锁
			bLaserOnSyn = 0; // 同步写标志清 0
			laserPara.bEnPwm = 1; //开 激光 PWM
			ESTOP0; //delayus = GetLS_LF_delayus(laserPara.bEnPwm);
			if(!Laser_Power_SET(&laserPara,GetLS_LF_delayus(laserPara.bEnPwm)) )	return 0;  // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm
			bFpgaFull = 1;  // 恢复
		}
	//--------------- 插补标志 Mvt,PWR-------------------------
		//ESTOP0;
		//取数并调
		p->dt = MotionDt;
		p->CmdorOther.all = 0x11;
		//---高 24  位 -------bit19~4 ----------
		FpgaLast_LASER_PWR = MotionVarBlock.LASER_PWR;
		FpgaLast_Mvt = Mvt;
		p->data1.all = ((MotionVarBlock.LASER_PWR >> 2) & 0x00FFFF);	// 激光功率的高18位。 bit17~bit2
		if(bArc)											p->data1.all |= (1L<<16); // arc  弧插补
		else												p->data1.all |= (1L<<17); // line 线插补
		// bit18,19 未用
		if(MotionVarBlock.InterpolateCtr.bit.ReStartSacc) 	{ p->data1.all |= (1L<<20);	 MotionVarBlock.InterpolateCtr.bit.ReStartSacc = 0; }//重启动S加速度
		if(MotionVarBlock.InterpolateCtr.bit.SelSacc)		p->data1.all |= (1L<<21);	//选 S 加速度
		if(bLoad) 											p->data1.all |= (1L<<22);	//使用当前速度做为初速度
		if(laserPara.bDotPwr)								p->data1.all |= (1L<<23); // 激光 扫描模式
		//-----data2 低 24 位 ----------------
		{
			U32 vv = ConvertVeltoPara(Mvt);
			p->data2.all = ( vv & 0x0FFFFF);	//data2 低 24 位,  v0 初速度  bit0~19; //20BITS
		}
		//---- 发送 --------------------
		if(! WriteFpgaCmd(p,0)) { ESTOP0; return 0; }	//写入FPGA,不成功则返回0
	}


	//---------------------------------------------
	if( clrfpgabug)  {  // 死机后的 重启测试用
		ESTOP0;
		ClrQueueFpgaCmd(); // 清除 队列型指令
		ESTOP0;
	}

	return 1;
}

bool SynByAxisL(I32 v0) // 只同步速度
{

	//int revpls;
	union	MotionCommandBlock_var	    MotionCmdTemplate;	 //运动命令结构体(不包括短格式命令)
	struct command_regs1 *p = &MotionCmdTemplate.FPGACmd_format;
	//long v0 ; //= Mv0*2/10; // v0 在 FPGA 扩大 5倍
	//U32 arc_r,arcs;

	//ESTOP0;
	//return 1;

	p->dt = 0.0; p->savepps = 0.0;// revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0

	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd

	//ESTOP0;
	//--------------- 插补标志及  arc_r -------------------------
	//取数并调
	p->dt = 0.00001;
	p->CmdorOther.all = 0x11;  // 调整 初速度
	//---高 24  位 -------bit19~4 ----------
	FpgaLast_LASER_PWR = MotionVarBlock.LASER_PWR;
	FpgaLast_Mvt = v0;

	p->data1.all = ((MotionVarBlock.LASER_PWR >> 2) & 0x00FFFF);	// 激光功率的高18位。 bit17~bit2
	//if(bArc)											p->data1.all |= (1L<<16); // arc  弧插补
	//else												p->data1.all |= (1L<<17); // line 线插补
														// bit18,19 未用
	//if(MotionVarBlock.InterpolateCtr.bit.ReStartSacc) 	p->data1.all |= (1L<<20);	//重启动S加速度
	if(MotionVarBlock.InterpolateCtr.bit.SelSacc)		p->data1.all |= (1L<<21);	//选 S 加速度
	p->data1.all |= (1L<<22);	//load 使用当前速度做为初速度
	if(laserPara.bDotPwr)								p->data1.all |= (1L<<23); // 激光 扫描模式
	//-----data2 低 24 位 ----------------
	{
		U32 vv0 = ConvertVeltoPara(v0);
		p->data2.all = ( vv0 & 0x0FFFFF);	//data2 低 24 位,  v0 初速度  bit0~19; //20BITS
	}
	//---- 发送 --------------------
	if(! WriteFpgaCmd(p,0)) { ESTOP0; return 0; }	//写入FPGA,不成功则返回0

	//---------------------------------------------
	if( clrfpgabug)  {  // 死机后的 重启测试用
		ESTOP0;
		ClrQueueFpgaCmd(); // 清除 队列型指令
//		CancelQueueFpgaCmd();
//		DELAY_US(10000);
//		NormQueueFpgaCmd();  // 恢复正常
		ESTOP0;
	}

	return 1;
}





 bool SetSacc_Aadd_Dadd(I32 acc,F64 sacc_fx,int bSaccfirst)  //acc是加速度参数值，实际加速度Acc转换为参数值acc需要调用 ConvertAcctoPara函数。 加 加 速 或 减 加 速
 {
 	struct command_regs1	fpgacmd;
 	U32 steps = 1;
 	U32 cnt1=1,cnt2=1;
 	U32 sacc_f = sacc_fx;

	if( sacc_fx > SACC_F || acc > ABSACC ){
		//ESTOP0;
		cnt1 = sacc_fx/(f32)(SACC_F) + 1;
		cnt2 = acc/ABSACC + 1;
		steps = max(cnt1,cnt2);
		if(steps > 65535) steps = 65535;
		sacc_f = sacc_fx/steps;
		acc	   /= steps;
	}
	ESTOP0;
  	//s加速度, sacc_f,acc
 	fpgacmd.CmdorOther.all = 0x05;	//s加速度
 	fpgacmd.data1.all = sacc_f;	//MotionVarBlock.sacc_f;		//默认设为0.1s,S加速度的积分节（决定整个s段时间的长短)
 	fpgacmd.data2.all = acc;		//SACCMAXACC最大加速度
 	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;

 	if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//写入FPGA

 	// s加速度 ， p0(x,y)
 	fpgacmd.CmdorOther.all = 0x06;	//s加速度起点
 	if(bSaccfirst){ // 加加速度
 		fpgacmd.data1.all = 0L;		//MotionVarBlock.saccfirstPx;	//x = 0
 		fpgacmd.data2.all = -(acc);	//MotionVarBlock.saccfirstPy;	//y = -Ma
 	}
 	else	{  // 减 加速度
 		fpgacmd.data1.all = acc;		//MotionVarBlock.saccfirstPx;	//x = 0
 		fpgacmd.data2.all = 0;	//MotionVarBlock.saccfirstPy;	//y = -Ma
 	}
 	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
 	if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//写入FPGA

 	//------------ STEPS -----------------
	fpgacmd.CmdorOther.all = 0x07;	//加速度限止  AccStep
	fpgacmd.data1.all = ABSACC;		//最大加速度(未用）
	fpgacmd.data2.all = steps;			// 加速步长
	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
 	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
 	if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//写入FPGA

 	return 1;

 }


extern BOOL DLineMove6_Muti(F32 Dx,F32 Dy,F32 Dz,F32 Du,F32 Dv,F32 Dw,F32 vel,F32 Expand,int bFiledu);  // BASEMOVE bMuti =0 时， Use old calculature.

//int FpgaInterpretationTest(int desx,int desy) // FPGA 插补测试
//{
//	int nRet= SUCCEED;
//	//I32 desx = 3,desy = 158;
//
//	//ESTOP0;
//	nRet = SetAccVelProfile(10000,50,1,500000); // 500k/ss, 50-->10.05k, T= pi*(10k/2)/500k = 0.0314s=31.4ms
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,10050,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,10050,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//
//	nRet = SetAccVelProfile(-10000,10050,1,500000); // 500k/ss, 50-->10.05k, T= pi*10k/500k = 0.0628s=62.8ms
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,50,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	DELAY_US(1000000);
//	//ESTOP0;
//
//	desx = -desx; desy = -desy;
//	nRet = SetAccVelProfile(10000,50,1,500000); // 500k/ss, 50-->10.05k, T= pi*10k/500k = 0.0628s=62.8ms
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,10050,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,10050,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//
//	nRet = SetAccVelProfile(-10000,10050,1,500000); // 500k/ss, 50-->10.05k, T= pi*10k/500k = 0.0628s=62.8ms
//	if(nRet != SUCCEED) ESTOP0;
//	//DELAY_US(100000);
//	//ESTOP0;
//	nRet = DLineMove6_Muti(desx,desy,0,0,0,0,50,1.0,0);  // s= (vt*vt -v0 *v0)/(2* a/(2/pi)) = (10.05k*10.05k-50*50)/(4/pi*500k)=158.65=159
//	if(nRet != SUCCEED) ESTOP0;
//	DELAY_US(1000000);
//	//ESTOP0;
//	return nRet;
//
//}

typedef  struct _LaserFlyCutPara_{
	int bIni;		// 是否初始化
	I32 nGearRatio; 	// 飞行切割 送料轴齿轮比分子, 分母固定为 0x8000(32768), 送料速度与 激光速度匹配用 。
	int bXY2_100_en; 	// XY2_100 允许标志
	U16 FlyIO_FiltTime; // 飞行切割  IO 滤波时间，units:2.56us
	int bFlyCut; 		// 飞行切割是否开启
	int bSelinside;		// 飞行切割马达驱动 是否选内部驱动
	int bABphaseSel;    // 飞行切割外部编码器输入是否选 AB 相方式
	int bXChange;		// X,Y轴交换

}laserFlycutpara;

laserFlycutpara FlyCutPara = {0,0,0,0,0,0,0};

int IsFlyCutOn()
{
	return FlyCutPara.bFlyCut;
}

//---------生成 飞行切割 data1,data2 的控制字 -------------------
void GenerateFlycutWord(laserFlycutpara *px,U32 *pdata1,U32 *pdata2,int bPCTrigger)
{
	U32 data1,data2;

	//--- out frequency = 4*orgpls*din/65536
	//------- data1 --------------
	data1 = ((*px).nGearRatio & 0x0FFFF);		// 15~0, FPGA飞行切割分子(16bits)=32768,分母固定为 32768
	//ESTOP0;
	if((*px).bXY2_100_en)  		data1 |= (1L<<16);	// bit16 , XY2_100 允许标志
	//if((*px).bXChange)			data1 |= (1L<<17);	// bit17 , XY2 的 x,y 交换标志
	if(m_Para.ExpandPara[45]) { FlyCutPara.bXChange = 1; data1 |= (1L<<17);	}// bit17 , XY2 的 x,y 交换标志
	else					  { FlyCutPara.bXChange = 0; } // FlyCutPara.bXChange 只用作查看同步， 实际作用是 ExpandPara[45]

	//--------data2 ------------
	data2 = ((*px).FlyIO_FiltTime & 0x1FFF);	// bit12~0 滤波时间13bits. 设置为 10个单位时间，单位:2.56us
	if(data2 < 1)  data2 = 1;
	if((*px).bFlyCut)  			data2 |= (1L<<13); // 飞行切割标志
	if((*px).bSelinside)  		data2 |= (1L<<14); // 选内部马达驱动
	if((*px).bABphaseSel)  		data2 |= (1L<<15); // 编码器输入方式 选 AB 相
	if( bPCTrigger)				data2 |= (1L<<16); // PC Trigger
	//-----------------------
	*pdata1 = data1;
	*pdata2 = data2;
}







//---------------飞行 单轴 结构体 ------------
///
//TransAxispara TransPara = { 0,0,10,1,0,1,1,0,0,10,20,1,50};	// 飞行切割 轴（送料轴）参数初始化
F32 SigleAxisAccdenom_factor = 1.0;	// 单轴运动速度系数，默认为 1.0
int SigleSteps = 1;

//---------生成 飞行切割 送料轴 控制字 data1,data2  -------------------
//void GenerateTransMaterialWord(TransAxispara *px,U32 *pdata1,U32 *pdata2,int bcmd0A)
//{
//	U32 data1,data2;
//	//------- data1 cmd == 0x0A --------------
//	if(bcmd0A){
//		//ESTOP0;
//		data1 = ((*px).dtzpls & 0x0FFFF) ;				// FPGA飞行切割分子(16bits)=32768,分母固定为 32768
//		if((*px).PlsModel )  		data1 |= (1L<<16);	// bit16 , continue 允许标志
//		if((*px).plstrigger_en )  	data1 |= (1L<<17);	// 脉冲触发 允许标志
//		if((*px).SaccfinishStoppls) data1 |= (1L<<18);	// Sacc 结束时 ，停止脉冲输出 标志，用于停机 操作
//		if((*px).acctrigger_en )  	data1 |= (1L<<19);	// 加速度触发 允许标志
//		if((*px).bSpeedInc )  		data1 |= (1L<<20);	// 速度递增 标志
//		if((*px).bPls_en )  		data1 |= (1L<<21);	// 脉冲输出允许标志
//
//		//--------data2 cmd == 0x0A------------
//		data2 = ((*px).halfdtVel & 0x7FFFF);	// 速度变化半值，无符号数 19bits
//		data2 |= (((*px).Accdenom & (0x1FL << 24)) >> 5); // 24-5=19
//
//	}else{
//		//ESTOP0;
//		//------- data3 cmd == 0x0B --------------
//		data1 = ((*px).vt & 0x0FFFFF) ;			//20bits, v0
//		data1 |= ((long)((*px).steps & 0x0F) << 20); //步长4bits， 移到 bit20
//
//		//--------data4 cmd == 0x0B------------
//		data2 = ((*px).Accdenom & 0x0FFFFFF);	// 取 bit0~23.  24bits
//	}
//	//-----------------------
//	*pdata1 = data1;
//	*pdata2 = data2;
//
//}
U16 NumericY = 32767; // Y 轴电子齿轮比分子，
int ReIniFpga(void)
{
	unsigned long temp;
	struct command_regs1 fpgacmd;
	int nRet;
	U32 vel = MINVEL;

   FPGA_RESET();
   US_DELAY(1000);
   FPGA_BEGIN();
   US_DELAY(1000);

	fpgacmd.CmdorOther.all = 0x029;	//初始化
	temp = MINVEL;
	fpgacmd.data1.all = (temp>>4);	//目标速度1000
	fpgacmd.data2.all = temp; 		//起始速度1000
	fpgacmd.data2.all |= (temp<<20);
	//Calculatecommand1_crc(&fpgacmd);	//
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;


	//加速度
	fpgacmd.CmdorOther.all = 0x05;	//s加速度
	fpgacmd.data1.all = SACC_F;		//默认设为0.1s,S加速度的积分节拍（决定整个s段时间的长短)
	fpgacmd.data2.all = SACCMAXACC;		//SACCMAXACC最大加速 + LINEACC
	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;

	fpgacmd.CmdorOther.all = 0x06;	//s加速度起点
	fpgacmd.data1.all = 0L;				//x
	fpgacmd.data2.all =(Uint_32)(-SACCMAXACC);	//y
	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;
	ESTOP0;
	fpgacmd.CmdorOther.all = 0x07;	//加速度限止  AccStep = minacc
	fpgacmd.data1.all = ABSACC;		//最大加速度
	fpgacmd.data2.all = 1;			// 加速步长  AccStep = minacc
	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;

	fpgacmd.CmdorOther.all = 0x08;	//直线加速度
	fpgacmd.data1.all = LINEACC;		//加速度
	fpgacmd.data2.all = 0;				//空
	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;


	fpgacmd.CmdorOther.all = 0x0A;	//设定分子 ,距离
	fpgacmd.data1.all = ( 0x0FFFFFF);	// 分子设置为最大, bit15~0 有效
	fpgacmd.data2.all = ( 0x0FF8421);	// 距离设置为最大,设置为首，bit15~0 有效，bit16--加标志
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;

	//设定最小速度
	//ESTOP0;
	fpgacmd.CmdorOther.all = 0x0f;	//设定最小速度
	fpgacmd.data1.all = 100000; //1000000;			// 0F 设置的值，可传回 DSP , 可测试用
	fpgacmd.data2.all = vel;  //MINVEL;		//FPGA最小速度
	//Calculatecommand1_crc(&fpgacmd);	//计算crc?
	nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass
	if(nRet ==0) return nRet;



		//ESTOP0;
	   //------- 激光振镜 初始化 LASER 专用, 初始FPGA飞行切割分子，开关，滤波时间，外部编码器或PLS直接驱动，编码器模式选择（AB相或脉冲+方向）-------------
		FlyCutPara.nGearRatio 		= 0x8000; 	// 比例为 1, 因为分母固定 为 0x10000, FPGA 4 倍频
		FlyCutPara.bXY2_100_en  	= 0;		//	禁止 XY2_100
		FlyCutPara.FlyIO_FiltTime 	= 0x00A;	// 滤波时间13bits. 设置为 10个单位时间，单位:2.56us
		//----- 默认 选 外部 encoder------------
	//	FlyCutPara.bFlyCut			= 0;		// 飞行切割 开启
	//	FlyCutPara.bSelinside		= 0;		// 飞行切割 选择外部驱动
	//	FlyCutPara.bABphaseSel		= 1;		// 飞行切割外部编码器输入选 AB 相模式
		//----- 默认选 内部 plsgenerate-------------
		FlyCutPara.bFlyCut			= 0;		// 飞行切割 关闭
		FlyCutPara.bSelinside		= 1;		// 飞行切割 选择内部驱动
		FlyCutPara.bABphaseSel		= 1;		// 飞行切割外部编码器输入选 AB 相模式
		FlyCutPara.bXChange 		= 0;
		//	if(m_Para.ExpandPara[45]) FlyCutPara.bXChange = 1;
		//	else					  FlyCutPara.bXChange = 0;


		FlyCutPara.bIni 			= 1;		// 初始化置 1

		//--------初始化FPGA飞行切割分子，飞行切割开关，飞行切割IO滤波时间-------------
		fpgacmd.CmdorOther.all = 0x95;						//初始化FPGA飞行切割分子，飞行切割开关，飞行切割IO滤波时间，飞行切割送料选择（外部编码器或PLS直接驱动），外部编码器模式选择（AB相或脉冲+方向）
		GenerateFlycutWord(&FlyCutPara,&fpgacmd.data1.all,&fpgacmd.data2.all,1);	// 生成 飞行切割 data1,data2 控制字
		nRet = WriteIn_Fpga_DirectA(&fpgacmd); //pass,0---FAIL
		if(nRet ==0) return nRet;//,0---FAIL

		//-------发送 --------------
		//fpgacmd.data1.all = 0L;
		fpgacmd.CmdorOther.all = 0x94;	// 齿轮比,XY2_100_EN,滤波时间
		fpgacmd.data2.all = (NumericY & 0x0FFFF); // 齿轮 比 分子
		fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
		if(!WriteFpgaCmd(&fpgacmd,0))  return QUEUEOVER;	// 0x07 失败 返回 QUEUEOVER  写入 XY2-100PARA

		//SendAxisY_Numic();	// 设置 Y 电子齿轮比

	return nRet;
}

//------- 写 FlyCutPara -----------------
void	SetEncoderPara(U32 FilterTime,U16 ABsel)
{
	FlyCutPara.FlyIO_FiltTime =  FilterTime;  // 滤波时间
	m_Para.ExpandPara[23] = ((FilterTime>>8) & 0x0FF);
	m_Para.ExpandPara[24] = ((FilterTime>>0) & 0x0FF);
	CutterValue_fix.ExpandPara[23] = m_Para.ExpandPara[23];
	CutterValue_fix.ExpandPara[24] = m_Para.ExpandPara[24];
	CutterValue_buff.ExpandPara[23] = m_Para.ExpandPara[23];
	CutterValue_buff.ExpandPara[24] = m_Para.ExpandPara[24];

	if(ABsel)	FlyCutPara.bABphaseSel = 1;		 // AB 相选择
	else		FlyCutPara.bABphaseSel = 0;
	m_Para.ExpandPara[26] = FlyCutPara.bABphaseSel;
	CutterValue_fix.ExpandPara[26] = m_Para.ExpandPara[26];
	CutterValue_buff.ExpandPara[26] = m_Para.ExpandPara[26];
}
//void GetFlyCutParaFrom()  // 取 扩展参中关于FlyCut的参数到FlyCutPara 中, 不写 FPGA
void	SetFlyCutPara(U32 Flynumeric,U16 bFly)
{
	//FlyCutPara.nGearRatio = GetAxisWFactor(); // 取	送料电子齿轮比分子   CombinData(&m_Para.ExpandPara[20],2); // 返回 无符号数//FlyCutPara.nGearRatio =  Flynumeric; //  2024.8.12 不做为  飞行切割 齿轮比
	m_Para.ExpandPara[20] = ((Flynumeric>>8) & 0x0FF);
	m_Para.ExpandPara[21] = ((Flynumeric>>0) & 0x0FF);
	CutterValue_fix.ExpandPara[20] = m_Para.ExpandPara[20];
	CutterValue_fix.ExpandPara[21] = m_Para.ExpandPara[21];
	CutterValue_buff.ExpandPara[20] = m_Para.ExpandPara[20];
	CutterValue_buff.ExpandPara[21] = m_Para.ExpandPara[21];
	if(bFly)	FlyCutPara.bFlyCut = 1;		 // 是否开启飞行切割
	else		FlyCutPara.bFlyCut = 0;
	m_Para.ExpandPara[22] = FlyCutPara.bFlyCut;
	CutterValue_fix.ExpandPara[22] = m_Para.ExpandPara[22];
	CutterValue_buff.ExpandPara[22] = m_Para.ExpandPara[22];
	GetFlyCutParaFrom();  // 取 扩展参中关于FlyCut的参数到FlyCutPara 中, 不写 FPGA
}

int GetAxisWdirection() // 取 AxisW 送料轴 的方向， 1 表示正向， 0---表示反向
{
	int w_dir;
	F32 fw;
	//ESTOP0;
	fw= FloatCombinData(&m_Para.ExpandPara[46]); // 取 乘数值
	if(fw > 0.0) 	w_dir = 1; //正向
	else			w_dir = 0;
	return w_dir;
}

//U16 X_dir=1,Y_dir=0,Z_dir=0,W_dir=0;
U16 X_dir=1,Y_dir=0,Z_dir=0,W_dir=0;
void SetGalvoEncoderDirect(U16 direct) // 振镜，电机 x,y,z,u 方向设定
{
	m_Para.ExpandPara[6] = direct;
	X_dir = ((m_Para.ExpandPara[6]>>0)&0x01); // bit0 X  1 表示正 向
	Y_dir = ((m_Para.ExpandPara[6]>>1)&0x01); // bit1 Y
	Z_dir = ((m_Para.ExpandPara[6]>>2)&0x01); // bit2 Z
	W_dir = GetAxisWdirection(); // ((m_Para.ExpandPara[6]>>3)&0x01); // bit3 W
	//if(m_Para.ExpandPara[6] & (1<<4)) 	m_Para.ExpandPara[45] = 1;
	//else								m_Para.ExpandPara[45] = 0;
	CutterValue_fix.ExpandPara[6]  = m_Para.ExpandPara[6];
	CutterValue_buff.ExpandPara[6] = m_Para.ExpandPara[6];
	//CutterValue_buff.ExpandPara[45] = m_Para.ExpandPara[45];
}

int Debugcnt = 0;
U16 XHomePos = 32768,YHomePos = 32768; U16 ZHomePos = 0; //ZHomePos = 6000;
extern long GalvoX,GalvoW,GalvoBoth;
I32 GalvoXs=0,GalvoWs=0,GalvoBoths=0;
int ClrGalvoPlsW()
{

	I32 absx;

	if(FpgaVersion < 210)  return  1; // FPGA  版本太低， 无该条指令
	//Debugcnt++;
	//if(Debugcnt > 3)  ESTOP0;
	//ESTOP0;
	if(X_dir)  	absx = XHomePos + Absx;
	else		absx = XHomePos - Absx;
	if(absx != GalvoX)  ESTOP0;  // 一定 相等才对

	//GalvoX_bak = GalvoX;
	//GalvoW_bak = GalvoW;
	//GalvoBoth_bak = GalvoBoth;
	if(GalvoBoth > 65536)  ESTOP0;
	XY2PosXToFpga(GalvoBoth); // X= GalvoBoth, W = 0; GalvoW, GalvoX
	DELAY_US(10000); //10ms
	GalvoXs = GalvoX;
	GalvoWs = GalvoW;
	GalvoBoths = GalvoBoth;
	//if(GalvoX_bak != GalvoX)  ESTOP0;
	//if(GalvoW_bak != GalvoW)  ESTOP0;
	//if(GalvoBoth_bak != GalvoBoth)  ESTOP0;



	// X_dir  GalvoX == XHomePos + Absx; or  GalvoX == XHomePos - Absx
	//ESTOP0;
	if(X_dir) {
		Absx = GalvoX - XHomePos;
	}else{
		Absx = XHomePos - GalvoX ;
	}
	return 0;

}

void SetGalvoXYChange(int bChg) // 振镜，电机 x,y,z,u 方向设定
{
	if(bChg) 	m_Para.ExpandPara[45] = 1;
	else		m_Para.ExpandPara[45] = 0;
	CutterValue_fix.ExpandPara[45]  = m_Para.ExpandPara[45];
	CutterValue_buff.ExpandPara[45] = m_Para.ExpandPara[45];
	//CutterValue_buff.ExpandPara[45] = m_Para.ExpandPara[45];
}


//--------------------设定Linear加速?--------------------
bool SetLinearAcc(U32 Linearacc)// Linearacc 为加速度参数值，实际加速度值Acc需要调用ConvertAcctoPara函数转为 加速度参数值。设置Tacc--
{
	bool uReturn;
	struct command_regs1	fpgacmd;

	if(Linearacc < 2L) Linearacc = 2L;
	fpgacmd.CmdorOther.all = 0x08;	//直线加速度
	fpgacmd.data1.all = Linearacc;		//最大加速度
	fpgacmd.data2.all = Linearacc;		//	最大加速度
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	//Calculatecommand1_crc(&cmdf);	//计算crc值
	uReturn = WriteFpgaCmd(&fpgacmd,0);	//写入FPGA
	Ma = Linearacc;	//保 存,计算用
	return uReturn;
}


// 清除 FPGA的 WaitStart 标志。 返回 SUCCEED,QUEUEOVER
int  ClrFPGAWaitStartFlag(int bClrPls) // 清除 FPGA的 WaitStart 标志。 返回 SUCCEED,QUEUEOVER
{

	struct command_regs1 fpgacmd;


	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0; //revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0
	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd

	//--------------------------------------
	fpgacmd.CmdorOther.all = 0x09; //清除 FPGA的 WaitStart 标志
	fpgacmd.data1.all = 0L;
	if(bClrPls)  	fpgacmd.data2.all = 1L; // 清除送料脉冲
	else			fpgacmd.data2.all = 0L; // 保持送料脉冲

	if(FpgaVersion < 210) {
		if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x04 WaitforTrigger
		if(bClrPls )	DELAY_US(300000); // 300ms 瞬时 改变座标，振镜会 抖动， 需等待
	}else{
		if(bClrPls ){
			//ESTOP0;
			ClrGalvoPlsW(); // 以当前 振镜值送入 X， W 清0 ，并更新 Absx为当前振镜 相对应值，从而保证 振镜不动。  瞬时 改变座标，振镜会 抖动
			//DELAY_US(100000);
			//ESTOP0;
		}
		fpgacmd.data2.all = 0L; 		//上面已清0,并振镜不动，so  保持送料脉冲
		if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//清除 FPGA的 WaitStart 标志,  0x04 WaitforTrigger
		//DELAY_US(100000);
		//ESTOP0;
	}

	return SUCCEED;
}

int  Laser_Ds_Set(U16 scalRatio,U16 distance,U16 bStartDistance) // 写激光 功率梯度
{
	//U32 Freq;
	struct command_regs1 fpgacmd;
	//ESTOP0;


	//if(Freq < 1000)  { ESTOP0; Freq = 1000; } // 最小 1k
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0; //revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0
	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd


	fpgacmd.CmdorOther.all = 0x0A;	//设定 距离分子, 距离
	fpgacmd.data1.all = scalRatio;	// 分子
	fpgacmd.data2.all = distance;	// 距离
	if(bStartDistance)  fpgacmd.data2.all |= (1L<<16); // bit16 设置 1, 起始为 add, or dec

	if(! WriteFpgaCmd(&fpgacmd,0)) { ESTOP0; return QUEUEOVER;}	//  0x04 WaitforTrigger


	return SUCCEED;
}



//---------- 根据加速度计算 单轴 的  steps 及 模长系数 ---------------
F32 SetSigleAccandSteps(F32 acc) // 根据加速度计算 单轴 的  steps 及 模长系数
{
	//F32 tmp;
	// 计算 steps; // 累加频率 100M, speed = 100M*steps/128 , acc = speed/T, T=1 所以 acc = speed=100M*steps/128
	// steps = 128*acc/100M;
	//ESTOP0;
	acc = fabs(acc);
	SigleSteps = 128.0*acc/100000000.0 + 1;

	// 计算 加速度 比例
	//tmp = SigleSteps;
	SigleAxisAccdenom_factor = acc; // 单轴Accdenom 无用。 2000000.0 * tmp/acc;
	//if(SigleAxisAccdenom_factor < 1.0)	{ ESTOP0; SigleAxisAccdenom_factor = 1.0;} // <1.0 则出错
	return SigleAxisAccdenom_factor;

}


//----------- 设置 激光 扫描 功率 ----------------
void SetLaserScanPwr(U16 laserPwr) // 设置 激光扫描 功率， laserPwr 万分比。 不写 FPGA
{
	F32 Power_T; // 14bits
	F32 tmp ;

	//-------fxHz  载波 频率 计算  载波周期 pwm_T = 1/f	，  17 位最大值131k，极限小频率=763hz PWM -------------------------
	Power_T = laserPara.Power_T	;		// 最大出光时间, 最大功率

	//------ laserPwr_T ---万分比功率值--》  换算成 脉冲值 ---------
	if(laserPwr > 99) { ESTOP0; laserPwr = 99; } // laserPwr 100分比
	tmp = laserPwr;
	MotionVarBlock.LASER_PWR = Power_T * tmp / 99.0 ; // 最大 18位=262k， 换算成 脉冲值 ， 扫描功率放在 MotionVarBlock。LASER_PWR 中
	laserPara.laser_pwr = laserPwr;
	TiDu_Pwr.laserPwr = laserPwr; //保存到 功率 梯度中
}

//------- 计算 激光功率的 公式 -------------------------------------
// 调制频率计算公式： f= 1/(pwm_T*10ns)Ghz, 例：pwm_T= 20k, f=1/(20k*10)Ghz= 5khz, pwm_T=40k,f=2.5k
// vmax: pps/s , maxPwr 千分比，minPwr 百分比，  不写 FPGA
void Setpwm_TbymaxVel(F32 vmaxpps,F32 fxHz,U16 maxPwr,U16 minPwr_start,U16 minPwr_end,int fixmode,U16 startDs,U16 endDs )  //vmax: pps/s , maxPwr 千分值，minPwr 百分值， 不写 FPGA
{
	F32 pwm_T,GearRatio,GearRatio1,GearRatio2;
	U32 numeric,Power_T,mint1,mint2,numeric1,numeric2; // 14bits
//	U16 laserPwr_T;
	F32 tmp ;


	//--------vmax 速度单位 换算  m/s --> pps/s ----------------------------------
	//ESTOP0;
	if(vmaxpps < MINVEL) { ESTOP0;	vmaxpps = MINVEL;	} //  限止 最小 1k/s，
	//inputvx = vmaxpps; // vmaxpps *2.0/10.0; // 输入的 速度值为  1/5

	//-------fxHz  载波 频率 计算  载波周期 pwm_T = 1/f	，  17 位最大值131k，极限小频率=763hz PWM -------------------------
	if(fxHz < 400.0)  { ESTOP0; fxHz = 400.0;	} // 载波频率 最小 1khz 时 pwm_T = 100k ，  17 位最大值131k, 超出则溢出。
	pwm_T = 1.0/fxHz ; // hz-->s
	pwm_T = FtoINT(pwm_T*50000000.0);	//时间（units:20ns） 秒--》20ns , pwm_T 最大  131k,限止在 100k(1khz),最小1k(100khz)
	//------ ------------最大输出 pwm_T (100%), pwm_T 高8位------------------
	// 并行  p = maxpWr/1000 * 256*256 = pwm_T*maxPwr/1000; ==》 pwm_T = 256*256; //扩大 8位，256倍
	if(m_Para.ExpandPara[42] == 1) pwm_T = 65535.0;  // 并口方式， FPGA 输出时 自动 左移 8位，缩小 256 倍 (762hz)

	//------- 速度小于 0.1m/s 时,恒功率 ------------
	if(vmaxpps < 1000.0) // 速度 太低 则 设为恒功率
	{
		if(!fixmode)	{fixmode = 1;	 printf("\n LASER_Model_Chg_Fix \n ");}  // 显示 改变工作 模式
	}

	//------ maxPwr 功率百分比  计算 速度齿轮比  GearRatio ------------------
	// 计算公式： GearRatio * vmaxpps = pwm_T*maxPwr/1000;  // maxPwr 为最大功率百分比， 最小为 2%, 最大为 100%
	if(maxPwr < 2) { ESTOP0; maxPwr = 2; }  // 千分值
	if(maxPwr < minPwr_start*10) {  maxPwr = minPwr_start*10; } // 千分值
	if(maxPwr < minPwr_end*10) {  maxPwr = minPwr_end*10; } // 千分值
	GearRatio = (pwm_T*maxPwr)/ConvertVeltoPara(vmaxpps)/1000.0;  //转换速度，maxPwr/1000 功率千分比，pwm_T 周期时间
	if(GearRatio >15.999 )  { //15.999
		ESTOP0; // debug //GearRatio = 15.999;	//15.999;
		if(!fixmode)	{ ESTOP0; printf("\n LASER_Ratio_Err \n "); fixmode = 1; }  // 太慢 则  改为 恒功率模式
	} // 最大 16 倍
	//-------激光 （cmd=0x0C) GearRatio 量化 速度 功率 比 分子 numeric （最大14bits), 分母固定 1024（2^10)  -----------------
	//  GearRatio = pwm_T*maxPwr/1000/vmaxpps; numeric =  GearRatio*1024= pwm_T*maxPwr/vmaxpps;
	numeric = FtoINT(GearRatio * 1024.0 );	// 变为 1024, 同乘 1024
	if(numeric < 1)  {  numeric = 1; }
	if(numeric > 16383) { ESTOP0; numeric = 16383; } // 2^14=16384 最大

	//----------maxPwr 功率百分比  计算 最大功率 出光时间 Power_T -----------------------
	Power_T = FtoINT((pwm_T * maxPwr)/1000.0);	//时间（units:20ns) 最大功率 脉冲值

	//-----------距离 用的（激光功率梯度） 分子 ----------------
	if(startDs < 1.0)	GearRatio1 = pwm_T*  (maxPwr/1000.0);
	else				GearRatio1 = pwm_T*  (maxPwr/1000.0)/startDs;  // maxPwr 千分值
	if(endDs < 1.0)		GearRatio2 = pwm_T*  (maxPwr/1000.0);
	else				GearRatio2 = pwm_T*  (maxPwr/1000.0)/endDs;  //
	if(GearRatio1 > 63.0)	{ GearRatio1 = 63.0; startDs = pwm_T*  (maxPwr/1000.0)/GearRatio1; }
	if(GearRatio2 > 63.0)	{ GearRatio2 = 63.0; endDs 	= pwm_T*  (maxPwr/1000.0)/GearRatio2; }

	numeric1 = FtoINT(GearRatio1 * 1024.0 );	// 变为 1024, 同乘 1024
	numeric2 = FtoINT(GearRatio2 * 1024.0 );	// 变为 1024, 同乘 1024
	if(numeric1 < 1)  {  numeric1 = 1; }
	if(numeric2 < 1)  {  numeric2 = 1; }

	//-------minPwr 功率百分比  计算 最小功率 出光时间 mint, units:10ns -----------
	mint1	= FtoINT((pwm_T * minPwr_start)/100.0);   // 最小 功率 脉冲值
	mint2 	= FtoINT((pwm_T * minPwr_end)/100.0);   // 最小 功率 脉冲值

	//--------- 保存 --------------------
	laserPara.vmaxpps 	= vmaxpps; 		// 对应最大 功率的 最大速度 pps/s
	laserPara.fxHz 		= fxHz;		// 主频 hz，保存 载波频率 值,并行（光纤） 采用固定 40k 计算
	//laserPara.GearRatio = GearRatio;	// 速度 齿轮比
	//laserPara.GearRatio1 = GearRatio1;	// 起始距离 齿轮比
	//laserPara.GearRatio2 = GearRatio2;	// 终止距离 齿轮比
	laserPara.minPwr_start	= minPwr_start;		// 起始最小功率百分比
	laserPara.minPwr_end	= minPwr_end;		// 终止最小功率百分比
	laserPara.maxPwr	= maxPwr;		// 最大功率千分比
	laserPara.numeric	= numeric;		// 速度齿轮比分子
	laserPara.numeric1 	= numeric1;		// 起始距离齿轮比分子
	laserPara.numeric2 	= numeric2 ;	// 终止距离齿轮比分子
	laserPara.pwm_T		= pwm_T;		// 载波周期 时间，单位 units:10ns
	laserPara.Power_T	= Power_T;		// 最大出光时间
//	laserPara.laser_pwr = laserPwr;		// 100分比
//	laserPara.laserPwr_T = laserPwr_T;
	laserPara.bFixPower	= fixmode;	// 功作模式。（出光 模式）
//	laserPara.bDotPwr   = bDot;	// 无作用
	laserPara.mint_start = mint1;			// 起始最小 出光 时间
	laserPara.mint_end = mint2;				// 终止 最小 出光 时间
	laserPara.pwr_Model = m_Para.ExpandPara[42]; // 激光控制  模式, 0---PWM, 1--8Bits并口，其它未用
	laserPara.start_Ds  = startDs;
	laserPara.end_Ds	= endDs;
	//ESTOP0;
}

extern void CopylaserBaseParatoTiDu_Pwr(TiDuVar_Pwr *pTiDu);
void iniLaser_PWM_para()
{
	laserPara.vmaxpps	= 50000.0;	// 50k pps,
	laserPara.fxHz 		= 2500.0;	// 2.5k ， T=0.4ms=400 000ns = 400 00(10ns)
	//laserPara.GearRatio	= 1.0;
	//laserPara.GearRatio1	= 1.0;
	//laserPara.GearRatio2	= 1.0;
	laserPara.minPwr_start	= 1; 		// 单位 百分比， 最小0, 最大 0
	laserPara.minPwr_end	= 1; 		// 单位 百分比， 最小0, 最大 0
	laserPara.maxPwr	= 500;		// 最大功率千分比
	laserPara.numeric	= 1024;
	laserPara.numeric1 	= 1024; // 距离 比 分子 （1：1）
	laserPara.numeric2	= 1024;
	laserPara.pwm_T 	= 40000L; 	// 40000(10ns) 即 2.5khz
	laserPara.Power_T 	= 40000L;	// 最大功率40k,即 100%
	laserPara.laser_pwr	= 10;		// 点扫描 功率  100分比
//	laserPara.laserPwr_T = 10;
	laserPara.bFixPower	= 0;		// 变功率 输出，跟随速度变化而变化
	laserPara.bDotPwr	= 0;		//  无作用 点扫描功率不选中，选中 速度功率模式
	laserPara.mint_start 	= 400;		// 最小功率为 1%, 即 400(10ns)=4us
	laserPara.mint_end 		= 400;		// 最小功率为 1%, 即 400(10ns)=4us
	laserPara.start_Ds	= 0x0FFFF;
	laserPara.end_Ds	= 0x0FFFF;
	laserPara.io1  		= 0;		// 只有 io1,io2,无 io3, 因为 bEnPwm 就是 IO4
	laserPara.io2  		= 0;		// 只有 io1,io2,无 io4, 因为 bEnPwm 就是 IO4
	laserPara.bEnPwm 	= 0; 		// 不输出  pwm,即恒输出0, 与 ios4 相同
	laserPara.bLaser_en = 0;		// 禁止激光输出
	laserPara.pwr_Model = 0; 		// 激光控制  模式, 0---PWM, 1--8Bits并口，其它未用
	CopylaserBaseParatoTiDu_Pwr(&TiDu_Pwr); // 复制 fxhz,maxPwr,bDot,bFixmode,laserpwr 到 TiDu_Pwr
}


bool Laser_PWM_SET(LaserData *pLaserpara,int bStart) // Write mintPwr,vel_numeric,pwm_T. 写 入 激光功率，速度功率比的分子（14bits)，载波宽度（units:10ns),pwm输出允许标志
{  // 调制频率计算公式： f= 1/(pwm_T*10ns)Ghz, 例：pwm_T= 20k, f=1/(20k*10)Ghz= 5khz, pwm_T=40k,f=2.5k

	struct command_regs1 fpgacmd;
	U32 data1,data2 ;

	fpgacmd.dt = 0.0; fpgacmd.savepps = 0;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;
	//-------------------mintPwr,速度比 numeric -------------------
	if(bStart)	data1 = ((*pLaserpara).mint_start & 0x0FFFF); // 起始功率 ( 最小功率）
	else		data1 = ((*pLaserpara).mint_end & 0x0FFFF);	// 终止  ( 最小功率）
	data1 |= ((U32)(((U32)(*pLaserpara).numeric>>6) & 0x0FF) << 16  ) ; // 从 6 位取 8bits. 齿轮比分子高8位。 取 bit6,7..13共 8位,然后左移 10位，到 bit16处

	//-----------载波 pwm_T,速度比 numeric ---------------------------
	data2 = ((*pLaserpara).pwm_T & 0x1FFFF);  // 10ns,  裁波宽度 17bits.
	data2 |= ((U32)((*pLaserpara).numeric & 0x03F) << 17) ; //齿轮比分子低6位。 取 bit0,1..5 共 6位,然后左移 17位，到 bit17处
	data2 |= (1L<<23);	// bit23 置 1 , pwm 输出 由 指令 0x0D 指令 控制

	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x0C;  // Laser PWM
	fpgacmd.data1.all = data1;
	fpgacmd.data2.all = data2;
	if(! WriteFpgaCmd(&fpgacmd,0)) return 0;	//0x0C 返回 0，1  写入FPGA,不成功则返回0

	//DELAY_US(10000);
	//ESTOP0;

	return 1;
}

extern 	I32 CombinData24(U16 *pPara);
I32 lastDelayus = 0L;
// pressure
bool Laser_Power_SET(LaserData *pLaserpara, I32 delayUs) // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm。//  (U32 power_T) // power_T 写 入 FPGA
{
	struct command_regs1 fpgacmd;
	U32 data1,data2 ;
	I32 tmp;

	fpgacmd.dt = 0.0; fpgacmd.savepps = 0;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	//--------------------------------------
	data1 = ((*pLaserpara).Power_T & 0x3FFFF);			//PWR 最大 激光功率
	if((*pLaserpara).bLaser_en )  	data1 |= (1L<<19 );	// bit19为激光使能标志, bit18 未用
	if((*pLaserpara).io1 )			data1 |= (1L<<20);	// io1 未用
	if((*pLaserpara).io2 )			data1 |= (1L<<21);	// io2 --SVON3, 未用
	if((*pLaserpara).bDotPwr)	 data1 |= (1L<<22);		// io3, 无作用。 laserPwr bDotPwr, bDot 在0x11命令中 Data1的 bit23 位中
	if((*pLaserpara).bFixPower)  data1 |= (1L<<23 );	// io4, bit23, 恒功率模式

	//--------------------------------------
//#define DELAYUSX 1.0
//	if(labs(lastDelayus - delayUs) < DELAYUSX) delayUs += DELAYUSX;
	lastDelayus = delayUs;
	tmp = delayUs * 100; // units:us-->10ns
	data2 = ((tmp+2) & 0x07FFFFF);  // 23, Bit22~0  laser on delay   , Bit20，21，22 未用
	if((*pLaserpara).bEnPwm )	data2 |= (1L<<23);	// bit23 置 1,  bLaserOn 由 0x0D 命令送出

	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x0D;  // LaserPwr
	fpgacmd.data1.all = data1;
	fpgacmd.data2.all = data2;
	if(! WriteFpgaCmd(&fpgacmd,0)) return 0;	//0x0C 返回 0，1  写入FPGA,不成功则返回0

	//DELAY_US(10000);
	//ESTOP0;

	return 1;

}


// 注： 只有硬触发时, bSoftTrigger及SoftLenpps ==0。 若只有 软触发时，bHardTrigger需 ==0 。
int  FPGAWaitForTrigger(int bHardTrigger,int bSoftTrigger,U32 SoftLenpps) // 返回 SUCCEED,QUEUEOVER
{

	struct command_regs1 fpgacmd;


	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0; //revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0
	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd

	//--------------------------------------
	fpgacmd.CmdorOther.all = 0x0E; // FPGA Trigger
	fpgacmd.data1.all = 0;  // data1 未用
	fpgacmd.data2.all = (SoftLenpps & 0x0FFFFF); // 取 低 20bits,等待的长度值(pps)
	if(bSoftTrigger)	fpgacmd.data2.all |= (1L<<20); // bit19  软件 触发
	if(bHardTrigger)	fpgacmd.data2.all |= (1L<<21); // bit20 , 硬件触发

	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x04 WaitforTrigger

	//DELAY_US(10000);
	//ESTOP0;

	return SUCCEED;
}

int  WriteLaserFrequency(U32 Freqin) // 写光纤激光出光频率
{
	U32 Freq;
	struct command_regs1 fpgacmd;
//ESTOP0;
	Freq = Freqin*2; // 因为测试时发现，频率小一倍，所以乘 2

	if(Freq < 1000)  { ESTOP0; Freq = 1000; } // 最小 1k
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0; //revpls = 0;	// dt,savepps 为 超 16+2*32+16 空间, 需单独清0
	if(bTest || bRealTime)	WaitbFpgaFull();	//可能死循环
	bFpgaFull = 1;
	savecmd();	//save cmd

	ESTOP0;
	fpgacmd.CmdorOther.all = 0x0F;	// 最小速度，激光频率值
	fpgacmd.data1.all = (Freq& 0x0FFFFFF);	// 24 位  频率
	fpgacmd.data2.all = ConvertVeltoPara(MINVEL);	// 24 位  频率

	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x04 WaitforTrigger


	return SUCCEED;
}



//------------------FPGA IO控制数写入FPGA(返回0表示写入失败)----------------
bool Write4IOCtrlToFPGA()  //返回 0, 1, Only use in main
{
	bool uReturn;
	struct command_regs1 cmdf;


	//Get4IOCtrlWord(&cmdf);
	(cmdf).CmdorOther.all 			= 0x12;	//IO控制命令
	(cmdf).data1.bit.HighWord.all 	= (MotionVarBlock.FPGAIOsCtrl.motr12ctrl.all );
	(cmdf).data1.bit.LOWWord 		= (MotionVarBlock.FPGAIOsCtrl.motr34ctrl.all <<8);
	(cmdf).data1.bit.LOWWord 	   |= (MotionVarBlock.FPGAIOsCtrl.motr56ctrl.all & 0x00ff);
	(cmdf).data2.bit.HighWord.all = (MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.all );
	(cmdf).data2.bit.LOWWord 		=  0 ;
	(cmdf).dt 					= 0.0;
	(cmdf).savepps 				= 0.0;

	uReturn = WriteFpgaCmd(&cmdf,0);	//0x12 返回 0, 1, 写入FPGA
	return uReturn;
}

//FPGA延迟,单位us.一次最长延迟一秒,最小延迟100us,小于100us则不延迟
//DelayUs <1000000.0,最长10s
bool SetFpgaDelay(float DelayUs) // 返回 0，1
{
	struct command_regs1	fpgacmd;
	u16 n;
	U32 T;
	//f32 cnt;
	int i,j;
	if(DelayUs >10000000.0) DelayUs =10000000.0;
	if(DelayUs <10.0)		return 1;	//小于100us则返回
	j = 0;
	T = DelayUs; // units: us
	n = T/(2000);  // 指令: 2ms 每  条延迟指令,需乘以8 为一次中断时间 即 16ms
	//n /= 2;			// 延时 以 4ms 计算, 以保证 后期 曲线计算时间允足够 , 8次 即 80ms
	if(n<1) 	n=1;
	//ESTOP0;
	T /= n;  // units: us
	T = FtoINT((f32)T/3.4133);  // us-->3.4133
	fpgacmd.CmdorOther.all = 0x13;	//延时指令 56bit(可产生pwm信号,用于控制电磁铁信号),用作顺序控制
	fpgacmd.data1.all = T;		//默认设为0.1s,S加速度的积分节拍（决定整鰏段时间的长短)
	fpgacmd.data2.all = 0;		//SACCMAXACC最大加速度
	fpgacmd.dt = DelayUs/1000000.0/n;				//us-->s 算 dt
	MotionDt = fpgacmd.dt;
	fpgacmd.savepps = 0.0;		//  延时指令 总 计时 为其它 指令 总计时的 2 倍 , 以提高曲线响应

	//ESTOP0;
	for(i=0;i<n;i++)
	{
		if((i%8) ==7)	TSK_yield_TSK();	// 键响应 , added by wuyj 2014.9.16
		if(bTest || bRealTime)	// 显示
		{	if(j++ %10 == 0)
			{if(bFpgaFull) printf(" Waitting FPGA!");}
		}
		if(bTest || bRealTime)	WaitbFpgaFull();	//
		bFpgaFull = 1;
		// FPGA 延迟
		if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//0x13 返回 0，1  写入FPGA
	}

	//DELAY_US(10000);
	//ESTOP0;


	return 1;
}



//fpga读取检测, 1s
int FpgaReadable_chk(void)
{
	CPU_SR_ALLOC();
	int nRet;
    int i=0;

	DisableInterrupt;
	nRet = ReIniFpga();//,0---FAIL
	EnableInterrupt;
	if(nRet ==0) return FPGAINIERROR; //初始化出错



	DELAY_US(10000);	//10ms
	while(!Readencoder_Direct()) //pass //若初始不成功,控制卡不能运行
	{
		i++;
		if(i>=500) return FPGAREADERROR;	//FPGA 读数出错
		DisableInterrupt;
		nRet = ReIniFpga(); //2.2ms,0---FAIL
		EnableInterrupt;
		if(nRet ==0) return FPGAINIERROR; //初始化出错,0---FAIL

		DELAY_US(100);	//0.1ms
	}
	return SUCCEED;
}


//int WaitFPGAHardTrigger()
//{
//	int nRet = FPGAWaitForTrigger(1,0,0L);
//	if(!nRet)	return QUEUEOVER;
//	WaitQueueEmpty(1000000);	// 等队列空
//	DELAY_US(20000); // WAIT 20ms  等待 HardWaitFinish，SoftWaitFinish ，MotionCmdFinish 3 标志
//
//	return SUCCEED;
//}

I32 GetAxis6Move_dx(bool bXYZMove,bool bUVWMove,bool bArc) // 取 dx 的移动值 
{
	I32 dx = 0L;

	//x,y 座    1
	if(bXYZMove)
	{
		if(!bArc)	//  非 圆 弧 
		{	// x,y 
			dx = MotionVarBlock.dtx;
		}	
		else	// 圆 弧 
		{
			dx = MotionVarBlock.arcxe - MotionVarBlock.arcx0;
		}
	}
	return dx;
}

//------------------------------------------------------
F32 lastMotionTime = 0.0;
extern I32 llastAbsx,llastAbsy;
//extern U16 SendCoordinateTimer;
extern int GetDisplayQueueLen();
extern void InsertCurrentCoor(); // 添加显示座标组
void QueueCoorInsert() // 根据时间长短 添加 显示队列的座标 
{
	//--- 是否需向 显示队列添加 座标 ----
	//U16 Tt;
	//int bPl;
	F32 ErrorTime;
	int TimeData = MotionTime * 1000;
	int TimeCnt = TimeData/30;
	int cnt  = GetDisplayQueueLen();
	if(TimeCnt > pcstrSIZE-1)	TimeCnt = pcstrSIZE-1;

	//--------取 时 间 ,判 断 时 间 及 发 送 标 志 ----------------
 	if(cnt > TimeCnt)  	return;	// 次数足够, 不添加 
	ErrorTime = fabs(MotionTime - lastMotionTime) * 1000;	// 
	if(ErrorTime < 20)	return;		// 时间未到, 不添加 
	if(llastAbsx == Absx && llastAbsy == Absy)  return;	// 座标未变,  不需要 添加  

	//-----------------------------------------------
	InsertCurrentCoor(); //无 PL 节 添加显示座标组

}

//----------------------------------

//int bAdd_W = 0;	// 允许 在 命令中加 w 值
//-------------------------------------
bool Axis6MoveA(bool bXYZMove,bool bUVWMove,bool bArc,bool bLoad) //4轴,若不需 Z,U-->V,W   ,为 6 轴 
{
	int nRet;
	//I32 molen;
	//CPU_SR_ALLOC();
	//-----------------------------------

	QueueCoorInsert(); // 根据时间长短 添加 显示队列的座标
	//------------------------------
//DirectMoveLoop:
	bCmdWritting = 1;	// 设正在写 CMD 标志 
	nRet = Axis6MoveB( bXYZMove,bUVWMove,bArc,bLoad);
	bCmdWritting = 0;	// 清 正在写 CMD 标志 


	return nRet;
}

//------------启动6 轴 插 补, 圆弧或毕?------------------------------
extern int LogicData[6][256];

extern void XYChange_handler(void);

//U16 XHomePos = 32768,YHomePos = 32768; U16 ZHomePos = 0; //ZHomePos = 6000;
//当 ExpandPara[77] = 1----由电脑控制时, bZUChange = 0 ,  ?6 轴运动 
bool Axis6Move(bool bXYZMove,bool bUVWMove,bool bArc,bool bLoad)  // 强制 6 轴运动 
{
	int nRet;
	// 在 InputLineMoveData 有计算 MSxy 
	if(!bXYZMove ) MSxy = 0;
	//if((Absx + XHomePos) > 65534 || (Absy+XHomePos) > 65534 || (Absx + XHomePos) < 0 || (Absy + XHomePos) < 0)  ESTOP0;
	nRet = Axis6MoveA(bXYZMove, bUVWMove,bArc,bLoad); //有 Sxy, 4轴,若不需 Z,U-->V,W 的切换时,为 6 轴 插补

	return nRet;
}


int LaserParaSet(int bStart)	//Wirte laser maxPwr，model,3io ,on/off_delayUs,bEnPwm, mintPwr,vel_numeric,pwm_T.   将 激光参数块写 入 FPGA
{
	//ESTOP0;
	if(m_Para.ExpandPara[42] == 1) {  // 光纤 8bit并行
		int nRet ;
		nRet = WriteLaserFrequency(laserPara.fxHz ); // 写光纤激光出光频率
		DELAY_US(4000);
		if(nRet != SUCCEED) return nRet;
	}
	//ESTOP0;
	//if(!Laser_Power_SET(&laserPara,GetLS_LF_delayus(laserPara.bEnPwm)) )	由开关激光 设置， 此处不用 ，影响 延迟 	{ ESTOP0; return QUEUEOVER; }// Wirte laser maxPwr，model,3io , LI/LF delayUs,bEnPwm
	if(!Laser_PWM_SET(&laserPara,bStart) )	{ ESTOP0; return QUEUEOVER; }// Write mintPwr,vel_numeric,pwm_T.
	if(bStart) { if(Laser_Ds_Set(laserPara.numeric1,laserPara.start_Ds,1) != SUCCEED) { ESTOP0; return QUEUEOVER;} }// Write Ds,Sxy_numeric// 起始
	else{		 if(Laser_Ds_Set(laserPara.numeric2,laserPara.end_Ds,0) != SUCCEED )   { ESTOP0; return QUEUEOVER;} } // Write Ds,Sxy_numeric

	return SUCCEED;
}


//------- 激光 控制 --------------------
//void InitalizeAllTiDu_LaserPara()  // 初始 默认梯度，设置激光laserPara 参数。  扩展参数 需 提前 完成

void GetLaserPWM_byTiDu_Pwr()  // 取 激光功率参数 到 laserPara 中, 不写 FPGA
{
	//int allpower; // 全功率出光 标志
	F32 vmax;
	U32 fxhz;
	int bDot = 0;
	U16 maxPwr;
	int bFixmode;
	U16 laserPwr = 10; // 激光扫描功率
	U16 minPwr_start,minPwr_end;

//	//-------- 原始 参数  保存 到 TiDu_Pwr 中 , 保存到梯度 中 -----------

	vmax 		= TiDu_Pwr.maxVel;
	fxhz 		= TiDu_Pwr.fxhz;
	maxPwr 		= TiDu_Pwr.maxPwr;  // 千分值

	//minPwr 	= min(100,m_Para.ExpandPara[14]);
	minPwr_start = FtoINT(TiDu_Pwr.StartPwr/10.0); //max(TiDu_Pwr.StartPwr/10,minPwr);  // 起始百分比  ， 千分值需除以 10
	minPwr_end = FtoINT(TiDu_Pwr.EndPwr/10.0); //max(TiDu_Pwr.EndPwr/10,minPwr);	//终止百分比  ， 千分值需除以 10


	bFixmode 	= TiDu_Pwr.bFixmode;
	//bDot 		= TiDu_Pwr.bDot;
	//laserPwr 	= TiDu_Pwr.laserPwr;

	//---- 写入 参数块 ，未写 FPGA -----帧频 固定为 2.5k ----
	Setpwm_TbymaxVel(vmax,fxhz,maxPwr,minPwr_start,minPwr_end,bFixmode,TiDu_Pwr.StartDistance,TiDu_Pwr.EndDistance ); //写 入 laserPara 中，不写入 FPGA, vmaxpps,fxHz=2.5k,maxPwr,minPwr, 变功率 输出
}

void EEpromParaToLaserPWM()  // EEProm 激光功率参数 存入 到 laserPara，TiDu_Pwr 中,  不写 FPGA（TiDu_Vt需先初始化）
{
	//int allpower; // 全功率出光 标志
	F32 vmax;
	U32 fxhz;
	int bDot = 0;
	U16 maxPwr,minPwr,minPwr_start,minPwr_end;
	int bFixmode;
	U16 laserPwr = 10; // 激光扫描功率

	//------ 最大出光功率 百分比 ---------------
	//ESTOP0;
	maxPwr = CombinData(&m_Para.ExpandPara[10],2); //  最大出光功率 百分比（相对额定功率来定的）
	if(maxPwr < 10)  	maxPwr = 10;
	if(maxPwr > 1000)  	maxPwr = 1000;// 最大 1.0, 百分之百
	//----- 频率 --------------
	fxhz = CombinData(&m_Para.ExpandPara[16],2); // 返回 无符号数
	if(m_Para.ExpandPara[42] == 1)	{
		fxhz = fxhz * 60;
		if(fxhz < 1000)     fxhz = 1000;
	}else{
		fxhz &= ~(1L << 15);  // 只需要 15bits
		fxhz *= 3;
	if(fxhz < 400)     fxhz = 400;
	}

	//------ 最大运动速度 --------------
	vmax =  MachineCutting_Vel; // pps  m_Para.ExpandPara[13];	//cm/s

	//----- 最小 出光 功率 ----------
	minPwr = m_Para.ExpandPara[14]; // 最小出光 百分比
	if(minPwr > 100)  minPwr = 100;
	minPwr_start = minPwr_end = minPwr;
	//----- 恒功率模式 -- bDot,bFixmode---------
	bDot = bFixmode = 0;
	if(m_Para.ExpandPara[12] == 2)  { bDot = 1; } // 无作用
	else if(m_Para.ExpandPara[12] == 1) { bFixmode = 1; }

	//ESTOP0;
	//---- 写入 参数块 ，未写 FPGA -----帧频 固定为 2.5k ----
	Setpwm_TbymaxVel(vmax,fxhz,maxPwr,minPwr_start,minPwr_end,bFixmode,TiDu_Pwr.StartDistance,TiDu_Pwr.EndDistance ); //不写入 FPGA, vmaxpps,fxHz=2.5k,maxPwr,minPwr, 变功率 输出

	//---- 点扫描功率功率， 万分比。（bDot)--------
	laserPwr = CombinData(&m_Para.ExpandPara[18],2); // 返回 无符号数
	SetLaserScanPwr(laserPwr/100); // 设置 扫描功率(百分比）
	if(bDot)   // 激光 扫描模式 时  需 匀速 运动
	{
		TiDu_Vt.EndDistance = TiDu_Vt.StartDistance = 0.0;
		TiDu_Vt.bYun = 1; // 匀速
	}

	//ESTOP0;
	//-------- 原始 参数  保存 到 TiDu_Pwr 中 , 保存到梯度 中 -----------
	CopylaserBaseParatoTiDu_Pwr(&TiDu_Pwr); //从 laserPara 中  复制 fxhz,maxPwr,bDot,bFixmode,laserpwr 到 TiDu_Pwr
}

I32 GetAxisWFactor() // XYFactorCalculate_ByLen 取	送料电子齿轮比分子
{
	//-------- 乘数 ==》 齿轮比分子 公式 推导 ----fw 为负时表示 反向， ExpandPara[6].bit3--W_dir----void SetGalvoDirect()-----
//	 Output frequency = 4*orgpls*din/65536， 因为 FPGA 4 倍频
//	 fxhz = vel/precision; // Precision: units: mm/pps  vel unit: mm/s , fxhz units: pps/s
//	 fz   = 4*orgpls*din/65536;  //w   orgpls units: pps/s   fz units: pps/s
//	 fz == fxhz;
//	 orgpls = vel/(fw/1000)  ;  vel: mm/s fw: um/pps  vel/fw : pps*(1000um)/(um*s) ==>pps*1000/s
//	 vel/precision = 4*orgpls*din/65536 = 4* vel/(fw/1000) * din /65536;
//	 vel/precision = 4* vel/(fw/1000) * din /65536;
//	 1/precision = 4000/fw * din /65536;
//	 1/precision = (4000*din)/(fw*65536);
//	 (4000*din)*precision = (fw*65536);
//	 din = fw*65536/4000/precision;
//	 din = fw*16.384/precision;

//   vel = orgpls *fw /1000;  vel = 4*orgpls*din/65536 * precision;  vel == vel
//  fw / 1000 = 4din/65536 * precision ==>
//	fw = 4din/65.536 * Precision;
//  4din/65.536 = fw/Precision  ==> din = fw/Precision * 65.536/4 = fw/Precision * 16.384

	// fw = 4.828   fw_old = 3.616   4.828/3.616 = 1.33517
	//  Factorw = 16.384*fw/Precision;
	I32 Factorw;
	F32 fw = FloatCombinData(&m_Para.ExpandPara[46]); // 取 乘数值 units: um/wpps  一个 w 脉冲当量 um.
	fw = fabs(fw); // um
	//if(FpgaVersion >= 210)	fw *= 4.828/3.616;// 为保证 新旧比例一致 ， new4.828 = old 3.616
	if(FpgaVersion >= 210)	{  Factorw = fw/Precision*16.384f;}
	else					{  Factorw = fw/Precision*32.768f;}
	//ESTOP0;
	return Factorw;
}


int bWirte_W_dir = 0; // W_dir 写 FPGA 标志
void GetFlyCutParaFrom()  // 取 扩展参中关于FlyCut的参数到FlyCutPara 中, 不写 FPGA
{

	//F32 gearratio = FlyCutPara.nGearRatio;
	int w_dir = W_dir;
	W_dir = GetAxisWdirection(); // 设置 W_dir , 未到 FPGA
	if(w_dir != W_dir)  bWirte_W_dir = 1; // 设置 需写入 FPGA 标志

	//ESTOP0;
	//------ 飞行切割 送料电子齿轮比分子 ------ Output frequency = 4*orgpls*din/65536---------
	FlyCutPara.nGearRatio = GetAxisWFactor(); // 取	送料电子齿轮比分子   CombinData(&m_Para.ExpandPara[20],2); // 返回 无符号数

	//if(FlyCutPara.nGearRatio == 0)	{ FlyCutPara.nGearRatio = 32768L; } // 设为 1：1
	if(FlyCutPara.nGearRatio < 200L)	{ ESTOP0; FlyCutPara.nGearRatio = 200L; } // 200/32768, 最大缩小 163倍

	FlyCutPara.bFlyCut = m_Para.ExpandPara[22];

	FlyCutPara.FlyIO_FiltTime = CombinData(&m_Para.ExpandPara[23],2); // 单位 2.56us

	FlyCutPara.bSelinside = m_Para.ExpandPara[25]; // 选择内部驱动 送料电机

	FlyCutPara.bABphaseSel = m_Para.ExpandPara[26]; // AB相选择

	FlyCutPara.bXChange = m_Para.ExpandPara[45]; // XY轴交换 标志
	FlyCutPara.bIni = 1;// 设置已初始化

	//FlyCutPara.bXY2_100_en = 0; // 关闭XY2

}


int SetLaserPower_byTiDu(int bStart) //Wirte laser maxPwr，model,3io ,on/off_delayUs,bEnPwm, mintPwr,vel_numeric,pwm_T. 设置激光出光轴功率 与频率  参数, bDot 表示点扫描模式
{
	int nRet = SUCCEED;
	//ESTOP0; //debug
	GetLaserPWM_byTiDu_Pwr(); // 起始, 不写 FPGA  取 激光功率参数 到 laserPara 中
	nRet = LaserParaSet(bStart);	//Wirte laser maxPwr，model,3io ,on/off_delayUs,bEnPwm, mintPwr,vel_numeric,pwm_T. 将 激光对数块写 入 FPGA
	return nRet;
}

int IsLaserOn(){
	return (laserPara.bEnPwm);
}

void refreshLaserPara() //  can't disable interrupt 初始化激光参数，初始化 飞行切割 参数
{
	if(dspstatus == INISYSPARA) {
		TiDu_Pwr.StartDistance = 400;
		TiDu_Pwr.EndDistance = 400;
	}
	EEpromParaToLaserPWM();  // EEProm 激光功率参数 存入 到 laserPara，TiDu_Pwr 中,  不写 FPGA（TiDu_Vt需先初始化）
	LaserParaSet(1);	// 初始为激光 起始 梯度  将 激光对数块写 入 FPGA
	if(m_Para.ExpandPara[42] == 1) {
		U16 PlsWide = CombinData(&m_Para.ExpandPara[43],2); // 返回无符号数
		LaserPLSwideSet(PlsWide); // 设置 脉宽 值
	}
	ReSetXY2_HomePos(); // 移动座标到 home 点，需要等 0.15s ,写FPGA
	GetFlyCutParaFrom(); // CALLED by refreshLaserPara    初始化 飞行切割 参数 不写 FPGA
	//----- 初始化 电机，编码器方向 ----------
	SetGalvoEncoderDirect(m_Para.ExpandPara[6]);  // 振镜，电机 x,y,z,u 方向设定, 不写 FPGA
}

int LaserPwmOnOff(int bOn,int bDirect)  // 激光 PWM 开/关,  bDirect 直接/间接
{
	if(bDirect) { // 直接 控制
		laserPara.bEnPwm = bOn; //开/关  激光 PWM
		//ESTOP0;
		if(!Laser_Power_SET(&laserPara,GetLS_LF_delayus(laserPara.bEnPwm)) )	return QUEUEOVER; // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm

	}else { // 间接 同步 控制
		if(!bOn)	ESTOP0; // 只有 开激光 才需要 间接  同步写指令， 否则 出错
		bLaserOnSyn = 1;  // 需激光同步写
		printf(" L_WSYN"); // 等待写

	}

	return SUCCEED;
}

int LaserPwmOnOff_A(int bOn,I32 delayus)  // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm  激光 PWM 开/关,  delayus 延迟时间
{
	//--------- 保存到 参数 --------------
	if(bOn){
		m_Para.ExpandPara[35] = ((delayus >> 16)& 0x0FF);  // 最高位符号位， 有正负区分
		m_Para.ExpandPara[36] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[37] = ((delayus >> 0)& 0x0FF);
	}else{
		m_Para.ExpandPara[38] = ((delayus >> 16)& 0x0FF); //激光关光延迟
		m_Para.ExpandPara[39] = ((delayus >> 8)& 0x0FF);
		m_Para.ExpandPara[40] = ((delayus >> 0)& 0x0FF);
	}
	//ESTOP0;
	laserPara.bEnPwm = bOn; //开/关  激光 PWM
	if(!Laser_Power_SET(&laserPara,delayus) )	return QUEUEOVER; // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm

	return SUCCEED;
}



int LaserEnFlagOnOff(int bOn)  // 激光使能信号 开/关  IO
{
	int bWaitDL = 0;
	//I32 i;
	long waittime = m_Para.ExpandPara[41];

	if(bOn){ if(!laserPara.bLaser_en )  bWaitDL = 1; }  // 需等待 判断， 是否需要  激光电离时间
	//ESTOP0;
	//------ Enable IO Open--------
	laserPara.bLaser_en = bOn; //开/关  激光  Enable IO
	if(!Laser_Power_SET(&laserPara,0) )	return QUEUEOVER; //GetLS_LF_delayus(laserPara.bEnPwm) Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm

	//------- 等待 电离时间 -----------
	if(bWaitDL) {		// 激光电离时间
		waittime *= 20000;	// 1 表示 20ms
		if(waittime != 0L) {
			WaitQueueEmpty(1000000);
			DELAY_US(waittime);
		}
	}
	return SUCCEED;
} 	// 激光使能信号 开/关

extern int bLaserDelayOn ; // 激光 延迟开启


int LaserOnOff(int bOn) 	// bDirect 只对开激光有效。  不开关使能， 只 开关 PWM 的有无
{
	I32 tmp;
	I16 nRet = SUCCEED;


	if(bOn)  // 开激光 ， 出光
	{
		//------- 先开使 能 -------------
		if(!laserPara.bLaser_en )	// 未使能
		{
			printf(" L_EN_ON ");
			laserPara.bEnPwm = 0; // 关闭 PWM
			nRet = LaserEnFlagOnOff(bOn); // 开启 使能
			if(nRet != SUCCEED)  return nRet;
		}
		//------有 出光 延迟 控制, 负延迟时在 此延迟  -----------------
		if(!laserPara.bEnPwm)
		{
			int bDirect = 1;
			tmp = CombinData24(&m_Para.ExpandPara[35]);  //units: us 自定义 的 绝对值 负数格式
			if(tmp >= 0 && bLaserDelayOn)	bDirect = 0; // 需间接 控制 激光，以便使 运动/激光同步 。
			printf(" L_ON");
			nRet = LaserPwmOnOff(bOn,bDirect); // 出光 控制， 只响应 出光 正 延迟
			if(tmp < 0)  { /*ESTOP0;*/		FPGA_DELAY(-tmp); } // 负数需  出光后等待,  正表示 延迟出光， 由 FPGA 实现
		}
	}else{ // 关出 光
		//------ 有关光 延迟 控制 -----------------
		if(laserPara.bEnPwm)  //只响应 关光 正 延迟
		{
			nRet = LaserPwmOnOff(bOn,1); // 关激光需直接写。 关光 延迟控制 由 FPGA 实现
			printf(" L_OFF");
		}

	}
	return nRet;
}

int MutiLaserOnOff(int bOn,I16 x_10us) 	//  运动时开关使能， 只 开关 PWM 的有无
{
	I32 tmp;
	I16 nRet = SUCCEED;
	tmp = (I32)x_10us*10L; //10us-->us  CombinData24(&m_Para.ExpandPara[35]);  //units: us 自定义 的 绝对值 负数格式

	//ESTOP0;
	if(bOn)  // 开激光 ， 出光
	{
		//freshLaserPara();  // 防止激光抖动
		//ReSetXY2_HomePos(); // 移动座标到 home 点，需要等 0.15s ,写FPGA

		//------- 先开使 能 -------------
		if(!laserPara.bLaser_en )	// 未使能
		{
			printf(" L_EN_ON ");
			laserPara.bEnPwm = 0; // 关闭 PWM
			nRet = LaserEnFlagOnOff(bOn); // 开启 使能
			if(nRet != SUCCEED)  return nRet;
		}
		//------有 出光 延迟 控制, 负延迟时在 此延迟  -----------------
		if(!laserPara.bEnPwm)
		{
			printf(" L_ON");
			if(tmp < 0)  { 	FPGA_DELAY(-tmp);  tmp = 0L; } // 负数需  出光后等待,  正表示 延迟出光， 由 FPGA 实现
			nRet = LaserPwmOnOff_A(bOn,tmp); // Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm 出光 控制， 只响应 出光 正 延迟
		}
	}else{ // 关出 光
		//------ 有关光 延迟 控制 -----------------
		if(laserPara.bEnPwm)  //只响应 关光 正 延迟
		{
			if(tmp < 0)  { 	 tmp = 0L; } // 负数需  出光后等待,  正表示 延迟出光， 由 FPGA 实现
			nRet = LaserPwmOnOff_A(bOn,tmp);// Wirte laser maxPwr，model,3 io , LI/LF delayUs,bEnPwm 关激光需直接写。 关光 延迟控制 由 FPGA 实现
			printf(" L_OFF");
		}

	}
	return nRet;
}


int CloseLaser() {	return LaserOnOff(0); }// 关 闭 激光


int OnlyLaserEnFlagOn_ini(int bOn) // 开激光使能， 但不出光
{
	int nRet = SUCCEED;

//	if(bOn){
//		LaserPreWorkOn(); // 激光工作准备
//		return nRet;
//	}
	// 关激光
	laserPara.bEnPwm = 0; // 关闭 PWM
	nRet = LaserEnFlagOnOff(bOn); // 开启 使能
	return nRet;
}


//------ PWM IO 输出 ---------------------
typedef struct _PWM_BLOCK_{
	U32 frequency;	// PWM 频率
	U16	percentage; // 百分比
	int	bDisablePWM; // PWM 禁止输出标志
	U32 PWM_Ctr_word;
}FPGA_PWM;

FPGA_PWM	Fpga_PWM1 = { 2000L,50,1,0L};
FPGA_PWM	Fpga_PWM2 = { 2000L,50,1,0L};
FPGA_PWM	Fpga_PWM3 = { 2000L,50,1,0L};
FPGA_PWM	Fpga_PWM4 = { 2000L,50,1,0L};

int IsFpga_PWM1_out() { return !Fpga_PWM1.bDisablePWM; }
int IsFpga_PWM2_out() { return !Fpga_PWM2.bDisablePWM; }

//int WriteFpgaPWM(int bDirc) //返回 0，1   直接 写， PWM1,PWM2 写入 FPGA
//{
//	struct command_regs1 fpgacmd;
//
//	fpgacmd.dt = 0.0; fpgacmd.savepps = 0;
//	//if(FpgaVersion < 141)  return 1; // 低版本需要
//
//	//-------送出 --------只有 2A , 没有 2B --------------------------
//	//if(!bPWM34)
//		fpgacmd.CmdorOther.all = 0x2A;	//PWM1,PWM2 写入 FPGA
//	//else
//	//	fpgacmd.CmdorOther.all = 0x2B;	//PWM填数
//	//if(bPWM34){
//		fpgacmd.data1.all = Fpga_PWM4.PWM_Ctr_word;
//		fpgacmd.data2.all = Fpga_PWM3.PWM_Ctr_word;
//		//MotionCmdTemplate.FilldtLMPoint.cmd = 0x2B;	//PWM填数
//	//}else{
//	//	fpgacmd.data1.all = Fpga_PWM2.PWM_Ctr_word;
//	//	fpgacmd.data2.all = Fpga_PWM1.PWM_Ctr_word;
//	//	//MotionCmdTemplate.FilldtLMPoint.cmd = 0x2A;	//PWM填数
//	//}
//	if(! WriteFpgaCmd(&fpgacmd,bDirc)) return 0;	//0x2A,0x2B 返回 0，1   直接 写入 FPGA,不成功则返回0
//	return 1;
//
//}
U16 LaserPwr=0,LaserVel=0,bLaserOn=0,Fpga_XCoor=0,Fpga_YCoor=0;// From FPGA , For debug
int XY2CoorChk(U16 posx,U16 posy)
{
	if(abs(Fpga_XCoor - posx) > 20 || abs(Fpga_YCoor - posy) > 20   ) {
		//ESTOP0;
		return 1;
	}
	return 0;
}

//----队列型：写入 XY2-100位置初始位置XYZ(0,0,0), 自带触发装载功能----
int XY2PosToFpga(U16 posx,U16 posy,U16 posz) // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0
{
	U32 data1,data2;
	struct command_regs1 fpgacmd;

	//return SUCCEED;
	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	fpgacmd.dt = 0.0;
	fpgacmd.savepps = 0;
	savecmd();	//save cmd
	//--------------------------------------------
	data1 = (posx & 0x0FFFF); // 低 16bits 为 xpos
	data1 |= ((U32)(posz & 0x0FF) << 16); // zpos 低 8 位

	data2 = (posy & 0x0FFFF); // ypos
	data2 |= ((U32)((posz>>8) & 0x0FF) << 16); // zpos 高8 位

	//------------------------------------------------
	ssprintf("FPGAxyz=%hX %hX %hX ",posx,posy,posz ); //


	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x2C; //队列型：写入 XY2-100位置初始位置XYZ(0,0,0), 自带触发装载功能
	fpgacmd.data1.all = data1;
	fpgacmd.data2.all = data2;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//0x2C  返回 SUCCEED/QUEUEOVER
	return SUCCEED;
}

int XY2PosXToFpga(U16 posx) // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0
{
	U32 data1,data2;
	struct command_regs1 fpgacmd;

	//return SUCCEED;
	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	fpgacmd.dt = 0.0;
	fpgacmd.savepps = 0;
	savecmd();	//save cmd
	//--------------------------------------------
	data1 = (posx & 0x0FFFF); // 低 16bits 为 xpos
	//data1 |= ((U32)(posz & 0x0FF) << 16); // zpos 低 8 位

	data2 = 0L; //(posy & 0x0FFFF); // ypos
	//data2 |= ((U32)((posz>>8) & 0x0FF) << 16); // zpos 高8 位

	//------------------------------------------------
	//ssprintf("FPGAxyz=%hX ",posx ); //


	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x2D; //队列型：写入 XY2-100位置初始位置XYZ(0,0,0), 自带触发装载功能
	fpgacmd.data1.all = data1;
	fpgacmd.data2.all = data2;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//0x2C  返回 SUCCEED/QUEUEOVER
	return SUCCEED;
}

//----取消上条 死锁 的指令 -------------------------
int NormQueueFpgaCmd() // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0
{
	struct command_regs1 fpgacmd;

	//if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	//bFpgaFull = 1;

	fpgacmd.dt = 0.0;
	fpgacmd.savepps = 0;
	savecmd();	//save cmd
	//--------------------------------------------

	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x8a; // 正常 执行队列指令 , 无需触发，立即执行。
	fpgacmd.data1.all = 0;
	fpgacmd.data2.all = 0;
	if(! WriteFpgaCmd(&fpgacmd,1)) return QUEUEOVER;	//0x8B  返回 SUCCEED/QUEUEOVER
	return SUCCEED;
}

int CancelQueueFpgaCmd() // 返回 SUCCEED/QUEUEOVER. 设置 XY2-100 的原点位置，通常为 0
{
	struct command_regs1 fpgacmd;

	//if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	//bFpgaFull = 1;

	fpgacmd.dt = 0.0;
	fpgacmd.savepps = 0;
	savecmd();	//save cmd
	//--------------------------------------------

	//-------送出 ----------------------------------
	fpgacmd.CmdorOther.all = 0x8b; //取消 所有队列  的指令 , 无需触发，立即执行。
	fpgacmd.data1.all = 0;
	fpgacmd.data2.all = 0;
	if(! WriteFpgaCmd(&fpgacmd,1)) return QUEUEOVER;	//0x8B  返回 SUCCEED/QUEUEOVER
	return SUCCEED;
}

int ClrQueueFpgaCmd() // 清除 所有 队列 型 FPGA指令
{
	int nRet;
	//ESTOP0;
	nRet = CancelQueueFpgaCmd();
	DELAY_US(10000);
	nRet = NormQueueFpgaCmd(); // 恢复正常
	return nRet;
}

//------------------将刀4及渲存隖PGA(返回0表 ----------------
bool Write4PenAndConfigToFPGA(bool bDirect)
{
	bool uReturn;
	struct command_regs1 cmdf;

	//return 1; // 测试 不需要
	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	//ESTOP0;
	cmdf.CmdorOther.all = 0x8d;	//配置命

	cmdf.data1.bit.HighWord.all = (MotionVarBlock.Pen4AndFPGAConfig.pen4pressure.all >>8);
	cmdf.data1.bit.LOWWord 		= (MotionVarBlock.Pen4AndFPGAConfig.pen4pressure.all <<8);
	cmdf.data1.bit.LOWWord 	   |= (MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.all >>8);
	cmdf.data2.bit.HighWord.all = (MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.all &0x00ff);
	cmdf.data2.bit.LOWWord 		=  MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.all;
	cmdf.dt = 0.0;cmdf.savepps = 0.0;

	//Calculatecommand1_crc(&cmdf);	//计算crc值
	uReturn = WriteFpgaCmd(&cmdf,bDirect);	//0x8D 写入FPGA
	return uReturn;

}

//-------------------- 清 所 有 编  ---------------------
bool ClrAllEncoderCounter(void) //返回 0，1
{
	CPU_SR_ALLOC();
	bool uReturn;
	struct command_regs1	cmdf;
	//int count;

	//ClrSvEncoder();		//清滞留脉冲
	cmdf.CmdorOther.all = 0x8e;	// 编 码 器 清 0
	cmdf.data1.all = 0;		//空
	cmdf.data2.all = 0;				//最小速度
	cmdf.dt = 0.0; cmdf.savepps = 0.0;
	//Calculatecommand1_crc(&cmdf);	//计算crc值
	uReturn = WriteFpgaCmd(&cmdf,0);	//0x8E 写入FPGA
	cmdf.CmdorOther.all = 0x8f;	// 启 动 编 码 器 计 数
	cmdf.dt = 0.0;cmdf.savepps = 0.0;
	//Calculatecommand1_crc(&cmdf);	//计算crc值
	uReturn = WriteFpgaCmd(&cmdf,0);	//0x8F 写入FPGA
	US_DELAY(10000);  //10ms

	//count = 0;

	DisableInterrupt;
	Encoder1_last = 0L;
	Encoder2_last = 0L;
	Encoder3_last = 0L;
	Encoder4_last = 0L;
	Encoder5_last = 0L;
	Encoder6_last = 0L;
	Encoder1 = 0L;
	Encoder2 = 0L;
	Encoder3 = 0L;
	Encoder4 = 0L;
	Encoder5 = 0L;
	Encoder6 = 0L;
	FpgaDataBlock.bValid = 0;
	Errx = 0;
	Erry = 0;
	Errz = 0;
	Erru = 0;
	Errv = 0;
	Errw = 0;
	EnableInterrupt;
	return uReturn;

}


//设置暂停信号及急停信号反向 fpga
bool SetEmgAndPauseRev(bool bPauseRev,bool bEmgRev)
{
	struct command_regs1	fpgacmd;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;


	if(bEmgRev) MotionVarBlock.EmgRev  	= 0x0001;		//bit0 = 1;
	if(bPauseRev)	MotionVarBlock.EmgRev |= 0x0002;	//bit1 = 1;
	//组命令
	fpgacmd.CmdorOther.all = 0x93;	//方向信号的反向控制
	fpgacmd.data1.all = MotionVarBlock.Dirrev;		//
	fpgacmd.data2.all = MotionVarBlock.EmgRev;		//

	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;

	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//0x93 写入FPGA
	return 1;
}


//设置电机方向的反向信号
bool SetMotorDir(bool Motor1,bool Motor2,bool Motor3,bool Motor4,bool Motor5,bool Motor6,bool Motor7,bool Motor8,bool Motor9,bool Motor10)
{
	struct command_regs1	fpgacmd;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	//保存
	MotionVarBlock.Dirrev = 0x0000;
	if(Motor1) MotionVarBlock.Dirrev  	|= 0x0001;		//bit0 = 1;
	if(Motor2) MotionVarBlock.Dirrev  	|= 0x0002;		//bit1 = 1;
	if(Motor3) MotionVarBlock.Dirrev  	|= 0x0004;		//bit2 = 1;
	if(Motor4) MotionVarBlock.Dirrev  	|= 0x0008;		//bit3 = 1;
	if(Motor5) MotionVarBlock.Dirrev  	|= 0x0010;		//bit4 = 1;
	if(Motor6) MotionVarBlock.Dirrev  	|= 0x0020;		//bit5 = 1;
	if(Motor7) MotionVarBlock.Dirrev  	|= 0x0040;		//bit6 = 1;
	if(Motor8) MotionVarBlock.Dirrev  	|= 0x0080;		//bit7 = 1;
	if(Motor9) MotionVarBlock.Dirrev  	|= 0x0100;		//bit8 = 1;
	if(Motor10) MotionVarBlock.Dirrev  	|= 0x0200;		//bit9 = 1;
	//组命
	fpgacmd.CmdorOther.all = 0x93;	//方向信号的反向控制
	fpgacmd.data1.all = MotionVarBlock.Dirrev;		//
	fpgacmd.data2.all = MotionVarBlock.EmgRev;		//
	fpgacmd.dt = 0.0;fpgacmd.savepps = 0.0;

	//Calculatecommand1_crc(&fpgacmd);	//计算crc值
	if(! WriteFpgaCmd(&fpgacmd,0))  return 0;	//0x00 写入FPGA
	return 1;
}

int SendAxisY_Numic()  // 返回 SUCCEED,QUEUEOVER. 齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。 发送 飞行切割 参数
{
	struct command_regs1	fpgacmd;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;

	//-------发送 --------------
	fpgacmd.data1.all = 0L;
	fpgacmd.CmdorOther.all = 0x94;	// 齿轮比,XY2_100_EN,滤波时间
	fpgacmd.data2.all = (NumericY & 0x0FFFF); // Y 齿轮 比 分子
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(!WriteFpgaCmd(&fpgacmd,0))  return QUEUEOVER;	// 0x07 失败 返回 QUEUEOVER  写入 XY2-100PARA


	//DELAY_US(10000);
	//ESTOP0;
	return SUCCEED;	// 返回 成功 SUCCEED
}


int SendSigleAxisPara_XY2_100(laserFlycutpara *px,int bPCTrigger)  // 返回 SUCCEED,QUEUEOVER. 齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。 发送 飞行切割 参数
{
	struct command_regs1	fpgacmd;

	if(bTest || bRealTime)	WaitbFpgaFull();	//2023.3.15 可能死循环
	bFpgaFull = 1;
	//ESTOP0;
	//-------发送 --------------
	if(! (*px).bIni )	{ ESTOP0; return SUCCEED; } // 未初始化，表示调用顺序出错，
	//ESTOP0;
	fpgacmd.CmdorOther.all = 0x95;	// 齿轮比,XY2_100_EN,滤波时间
	GenerateFlycutWord(px,&fpgacmd.data1.all,&fpgacmd.data2.all,bPCTrigger);	// 生成 飞行切割 data1,data2 控制字，GetFlyCutParaFrom
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(!WriteFpgaCmd(&fpgacmd,0))  return QUEUEOVER;	// 0x07 失败 返回 QUEUEOVER  写入 XY2-100PARA


	//DELAY_US(10000);
	//ESTOP0;
	return SUCCEED;	// 返回 成功 SUCCEED
}


int SetGalvoXY_CompData(U16 posx,U16 posy,int comx,int comy)	// 中间数据补偿
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;


	fpgacmd.dt = 0.0;
	if(posx > 0x03F)  { ESTOP0; printf("GalvoX_addr_OV "); posx = 0x03F; } // 6bits
	if(posy > 0x03F)  { ESTOP0; printf("GalvoY_addr_OV "); posy = 0x03F; } // 6bits
//	if(abs(comx)>8191) { ESTOP0; printf("Galvo_compX_OV "); if(comx > 0) comx = 8191;  else comx = -8191; }
//	if(abs(comy)>8191) { ESTOP0; printf("Galvo_compY_OV "); if(comy > 0) comy = 8191;  else comy = -8191; }
//	if(abs(comx)>2047) { ESTOP0; printf("Galvo_compX_OV "); if(comx > 0) comx = 2047;  else comx = -2047; }
//	if(abs(comy)>2047) { ESTOP0; printf("Galvo_compY_OV "); if(comy > 0) comy = 2047;  else comy = -2047; }
	comy &= 0x3FFF;
	comx &= 0x3FFF;

	addrxy = ((posx << 6)| posy ) ;  		//点地址(由X高6位Y低6位组成）,
	compxy = (comx>>2); //先缩小 4 倍，因为FPGA会自动放大 4倍。 补偿数据是由X高12位Y低12位组成
	compxy <<= 12; //
	compxy |= (comy>>2); //先缩小 4 倍，因为FPGA会自动放大 4倍。 补偿数据是由X高12位Y低12位组成
	//compxy = (((long)(comx>>2) << 12)|(comy>>2)); //先缩小 4 倍，因为FPGA会自动放大 4倍。 补偿数据是由X高12位Y低12位组成

	fpgacmd.CmdorOther.all = 0x96; //激光XY补偿值, +-8192
	fpgacmd.data1.all = addrxy;
	fpgacmd.data2.all = compxy;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x96
	return SUCCEED;

}

int SetGalvoZ_CompData(U16 posxy,U16 comz) // Z轴焦平面补偿数据， 256 点
{
	U32 addrz,compz;
	struct command_regs1  fpgacmd;


	fpgacmd.dt = 0.0;
	if(posxy > 289)  { ESTOP0; printf("Galvo_Baseaddr_OV "); posxy = 289; } // 7bits, 因为会出现 127
	//if(abs(comz)>32767) { ESTOP0; printf("Galvo_BaseX_OV "); if(comz > 0) comz = 4095;  else comz = -4095; }
	//if(abs(comz)>2047) { ESTOP0; printf("Galvo_BaseX_OV "); if(comz > 0) comz = 2047;  else comz = -2047; }


	addrz = posxy&0x0FF;				// Z 地址， 8 位地址
	compz = ((U32)((comz>>4)&0x0FFF) << 12); // 先缩小 16 倍，因为FPGA会自动放大 16倍。 补偿数据是由高12位

	fpgacmd.CmdorOther.all = 0x97; //激光Z补偿值
	fpgacmd.data1.all = addrz;
	fpgacmd.data2.all = compz;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	return SUCCEED;

}


int SetGalvoXY_CompBase(U16 posxy,int comx,int comy,int bXzero) // 边框补偿值(位置 X==0 或 Y==0 时的补偿），X为高128
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;
	fpgacmd.dt = 0.0;
	if(posxy > 0x0FF)  { ESTOP0; printf("Galvo_Baseaddr_OV "); posxy = 0x07F; } // 7bits, 因为会出现 127
	//if(abs(comx)>8191) { ESTOP0; printf("Galvo_BaseX_OV "); if(comx > 0) comx = 8191;  else comx = -8191; }
	//if(abs(comy)>8191) { ESTOP0; printf("Galvo_BaseY_OV "); if(comy > 0) comy = 8191;  else comy = -8191; }
	//if(abs(comx)>2047) { ESTOP0; printf("Galvo_BaseX_OV "); if(comx > 0) comx = 2047;  else comx = -2047; }
	//if(abs(comy)>2047) { ESTOP0; printf("Galvo_BaseY_OV "); if(comy > 0) comy = 2047;  else comy = -2047; }
	comy &= 0x3FFF;
	comx &= 0x3FFF;

	if(bXzero)  addrxy = (0x80 | posxy); 	// X==0 基准边，放在高 128位。地址由Y 指示
	else 		addrxy = posxy;				// Y==0 基准边，放在低 128位
	compxy = (((long)(comx>>2) << 12)|(comy>>2)); 	//先缩小 4 倍，因为FPGA会自动放大 4倍。 补偿数据是由X高12位Y低12位组成

	fpgacmd.CmdorOther.all = 0x98;	//激光XY补偿基带值（0边值）+-8192
	fpgacmd.data1.all = addrxy;
	fpgacmd.data2.all = compxy;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	return SUCCEED;

}

//STARTINSIDELOGANALYZER
int StartLogAnalyzer() // 启动逻辑分析仪
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;
	//fpgacmd.dt = 0.0;

	fpgacmd.CmdorOther.all = 0x9B;	// 启动 FPGA 内置 逻辑分析仪，进行数据捕捉
	fpgacmd.data1.all = 0L;
	fpgacmd.data2.all = 0L;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	return SUCCEED;

}

//--------- 读取 内置 逻辑分析仪 数据 ----------------
// 0x9c
int StartReadLogData() // 启动 读取逻辑分析仪 的数据
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;
	//fpgacmd.dt = 0.0;

	fpgacmd.CmdorOther.all = 0x9C;	// 启动 读取逻辑分析仪 的数据
	fpgacmd.data1.all = 0L;
	fpgacmd.data2.all = 0L;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	return SUCCEED;
}

int ClrFpga_RangeOver() // 清除FPGA 的超出切割范围 标志
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;
	//fpgacmd.dt = 0.0;

	fpgacmd.CmdorOther.all = 0x9D;	// 清除FPGA 的超出切割范围 标志
	fpgacmd.data1.all = 0L;
	fpgacmd.data2.all = 0L;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	return SUCCEED;
}

int SetWangZhenFlag() // 设置需完整性， 其实是 清除完整标志
{
	U32 addrxy,compxy;
	struct command_regs1  fpgacmd;
	//fpgacmd.dt = 0.0;
	//ESTOP0;
	fpgacmd.CmdorOther.all = 0xFF;	// 清除DSP 完整标志 , FPGA 无动作
	fpgacmd.data1.all = 0L;
	fpgacmd.data2.all = 0L;
	fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98
	fpgacmd.CmdorOther.all = 0xFE;	// 占位 FPGA 无动作
	//fpgacmd.data1.all = 0L;
	//fpgacmd.data2.all = 0L;
	//fpgacmd.dt = 0.0; fpgacmd.savepps = 0.0;
	if(! WriteFpgaCmd(&fpgacmd,0)) return QUEUEOVER;	//  0x98

	return SUCCEED;
}


int GetDownGrade()
{
	return CurrentDownGrade;
}
extern U32 FPGA_Move_Speed;
extern int GetdtAki_val();
// 偏转1mm, 电平AD 30, 若 刀偏 Xmm,刀宽 7mm, 需按  X/5 旋转长度来计算 偏转角
//1。 AD-->mm  dmm = dtAdc/30  2。 mm--Hmm  上端位移： dmm/(4.5,5,6...8)
//3. 上端位置转变为角度： Hmm-->Rad. 刀宽dw=7mm   Rad = Hmm/dw

//#define GRADEADVALUE	80	//100  // 值越小越灵敏。 140 对应 100mv  以前为  200, 对应  kiSenSor_Class 的 倍角值
//#define MINDTPLS		5 // 5 //4 	// 上下 浮动幅值

//const int AkiSenSor_Class[8] 	= { 12, 9, 10, 11, 13, 14, 15, 16 };  //3倍角值 { 15,26,23,20,18,16,14,12}; // { 15,26,23,20,18,16,14,12}; // { 11,21,18,16,14,12,10,8}; // { 13,24,21,18,16,14,12,10}; //灵敏度等级
//const int AkiSenSorGradeAD[8] 	= { 9 ,11,11, 10,  8,  8,  7,  6 };   //{ 16,19,18, 17, 15, 14, 13, 12 };  // 2 倍 等级 值
//const int AkiSenSorGradeAD[8] 	= { 11 ,14,13, 12, 11, 10,  9,  8 };   //{ 16,19,18, 17, 15, 14, 13, 12 };  // 2 倍 等级 值
//		--------------------------- 8mm~3.3mm,  111 = 0.67ms ------------------
//const int AkiSenSorGradeMM[8]   = { 883,1328,1216,1105,994,772,661,550 }; // unit:pps ， 计算 速度 等级用
//const F32 AkiSenSorGradeMM[8]   = { 5.3,6.8,6.3,5.8,4.8,4.3,3.8,3.3 }; // unit:pps ， 计算 速度 等级用
//const F32 AkiSenSorGrade_K[8]	 = { 0.6,0.7,0.8,0.9,1.0,1.1,1.2,1.3};

//int GetZcomAngle() // 取 补偿角值， unit: 0.1度
//{
//	int deg;
//	F32 fdeg = Fpga_com_Z.SumPls ; // pps   // pps = 度*zRotate/360 , 度= 360*pps/zRotate
//	deg = fdeg* 3600.0/zRotate;	// zRotate为一圈脉冲数。 3600 表示 3600(0.1度)/圈  unit:0.1度，  pps-->0.1度
//	return deg;
//}

int bZcomDir  = 0;	// 刀智能补偿 同相 标志
int lastdtAdc = 0;
int bPenDown_100ms = 1;	// 用于 落刀 后 100ms内不动作
extern int bIntelligenceBad;	// 刀智能传感器 坏
extern U32 AKI_Move_Speed; // = 1000;   // 移动速度
extern int dtAdc_Aki_10ms,bAKISet; // = 0;	// 上升或 下降 的值




extern int AKI_times;
extern void ShowMessageInterrupt(char * str);
extern int dtAdc_org;
int dtpls_10ms = 0,lastdtpls_10ms = 0;
int fdps_10ms = 0, fdps_10ms1 = 0, last_fdps = 0;
extern int lastZcomSum ;
extern U32 PenDown_AKIDistance; // 抬落刀后 ，长度清 0
extern U32 lastAKI_len;
//int AKI_count = 0;  //
//int AKI_COUNTINUE_cnt = 0;
int lastAKI_AD = 0;
//int lastAKI_fdps = 0;
extern int bDisplayADc;


void Aki_Zcom() //调试工具 显示。  中断调用 2ms/次  _2ms,  _AKI , AKI
{
	static char strx[40];
#define DISPLAYTIMECNT 3 //5

	//-------- 4ms 显示 -----------
	if(bDisplayADc >= DISPLAYTIMECNT) // T = 5*2ms 显示
	{
//DisplayAKiLoop:
		bDisplayADc -= DISPLAYTIMECNT; // 清 0
		if(bAkiDebug) // SCIB 监控口 显示
		{
			//I16 xcoor = Absx/17, ycoor = Absy/17;  //zcoor = Absz%3600; // 0.1度/pps.  units: 0.102mm  zRotate
			int blaseron = bLaserOn; //bit15--laseron,bit14--finish,bit13--delayfinish,bit12-0: DsStart/Dsend
			//if(bLaserOn != 0)  ESTOP0;
			sprintf(strx,"%4hX,%4hX,%4hX,%4hX,%4hX\n",Fpga_XCoor,Fpga_YCoor,LaserPwr,LaserVel,blaseron);
			ShowMessageInterrupt(strx);
		}
	}
}




extern int IsAkiError();
extern int Base_Aki;


//-----------2ms 周期任务 中断, Only use in interrupt, Or error------------
extern void ADC_Aki_UpDown_Cal();
void _2msTick_tsk(void)  //_2ms,  2ms 周期任务, Only use in interrupt, Or error
{
	//------ 刀智 能 ADC 上升可 下降 计算, 2ms 一次  -------
	//ADC_Aki_UpDown_Cal();  // 计算 	dtAdc_Aki_10ms ， last_Aki_10ms

	bDisplayADc++;	// 显示用
	//-----Z 偏 转 与 补偿 --------------
//	if(bSetZeroClearance_Z)				ZeroClearance_Zcom();	// 零间隙 设置
	Aki_Zcom();				//  显示 开关 标志  开/关 旋转补偿
}


//---------------LinearAcc计算----------------------------------------------
//计算Line加速时间
// vt单位: /s  返回时间 秒
f32 CalculateLinearacc_time(f32 vt,f32 v0,F32 acc)  //laser
{
	// t=(vt-v0)/a
	// 2/pi = 0.6366198
	f32 t;
	t = fabs(vt -v0);
	t /= acc;
	t /= 10.0;	//加速度需要以10倍计算
	return t;
}
//估算s距离通过Line加速度时能达到的最大速度
//注: 实际铀俣戎凳窍允局档?0倍，所以计算距胧毙枰?0逗蟮加速度值计算，否则出错
//起始速葀0为当前速度
//只能加速
f32 LinearCalculateVelocity(F32 acc,f32 s,f32 v0)	// laser
{
	//vt*vt -v0*v0 = 2as; vt =sqrt(2as + v0*v0);
	f32 s1;
	f32 temp;
	f32	vt;
	s1= s;
	
	temp = acc * 20 ; // 10倍后的值
	temp *= s1;
	temp += (f32)v0*(f32)v0;
	vt = sqrt(temp);
	if(vt>MAbsMaxvel) vt = MAbsMaxvel;  //限速度
	return vt;
}

//计算Linear加速度到vt时枰
//起始速度v0为前速度
//返回:距离
f32 LinearCalculateDecDist(f32 vel,f32 v0,F32 acc)	// laser
{

	f32 s1;
	f32 temp;
	if(vel < v0) {s1 = vel; vel = v0; v0 = s1;   }
	temp = (f32)(vel*vel -v0*v0);
	temp /= (20.0 * acc ); // 10倍后的值
	s1 = temp;
	return s1;
}


//---------------------Sacc计算-------------------------
//计鉙acc加速时
// vt单位: 步/s
//起始速度v0为最小速度
//式 6 t=sacc的全积分周期SACC_T
// 已改成 单倍 acc 计算
f32 CalculateSacc_time(f32 vt,f32 v0,f32 acc)  //laser   acc 以 单倍计算
{
	// t=(vt-v0)/(2/pi*a)
	// 2/pi = 0.6366198
	f32 t;
	t = (f32)vt - v0;	//(f32)MotionVarBlock.minvel;
	t /= (0.6366198 * acc);	// (f32)MotionVarBlock.acc
	t /= 10.0;	//加速度需要10倍计算
	return t;
}

//已验证
F64 Get_SACC_T2SACC_Fa(F32 acc,F32 nSACC_T)	//laser  SaccConvertTtoFA(f32 acc,F32 t)
{
	// SACC_F =pi*MAXACC*1.34127728/SACC_T Hz =4.2137468 * MAXACC/SACC_T
	// pi*1.34127728 = 4.2137468
	f64 temp;
	long long temp1 = 0x0F4230BDC00L ;  //1,048,560,000,000 = 16M * 65535

	//ESTOP0;
	temp = 4.2137468*acc;  // 不需要  * 10
	temp /= nSACC_T;
	if( temp > temp1 ) { /*ESTOP0;*/ temp = temp1; }	//溢出
	//sacc_f = (U32)temp;

	//return sacc_f;
	return temp;
}
//

//--------------间隙及防振动函数-------------------------------------------------------------
//防振动
//x,y,z,u,v,w,j,k,l,m取值范围(-1,0,1),否则出?
//注：脉输出最大时间<0.1s,否则出错
bool suppress(I16 x,I16 y,I16 z,I16 u,I16 v,I16 w,I16 j,I16 k,I16 l,I16 m)
{
	x = x;
	y = y;
	z = z;
	u = u;
	v = v;
	w = w;
	j = j;
	k = k;
	l = l;
	m = m;
	return SUCCEED;	//测试用

}
//反向间隙  
bool backlash(I16 dx,I16 dy,I16 dz,I16 du,I16 dv,I16 dw,I16 dj,I16 dk,I16 dl,I16 dm)
{
    return SUCCEED; //by baiyan
}

bool Setbacklash(U16 AxisNo, I16 BcompPulse, I16 Mode)
{	
	return SUCCEED; //by baiyan
}

// 间隙移动函
bool	BacklashMove(I32 DistX, I32 DistY, I32 DistZ,F32 MaxVe)
{
	return SUCCEED; //by baiyan
}

// 间隙移动函数
bool	GetMovingLineBacklash(I32 *dx, I32 *dy, I32 *dz)
{
	return 1; //by baiyan
}
//运动路径反向间隙补偿---------------------------------
bool Pathbacklash(I16 dx,I16 dy,I16 dz)
{
	return SUCCEED; //by baiyan
}

// 间隙移数
//运动过程中的换向,x,y轴只能有一轴换向，否则出错
//z轴可以任意时间换向
bool	LineBacklashMoving(I32 *dx, I32 *dy, I32 *dz)
{
	return SUCCEED; //by baiyan
}

//》聪?-------------------------------
bool Arcbacklash(I16 dx,I16 dy,I16 dz)
{
	return SUCCEED; //by baiyan
}

//取间隙(运圆弧 
bool	GetBacklash(I32 *DistX, I32 *DistY)
{
	return SUCCEED; //by baiyan

}
// 间隙修正函数  
//圆弧间隙补
//注１：,y同时换向则出错
//当间隙超出一个象限时，绦虺龃?
bool ArcBacklashMoving(F32 dx,F32 dy,F32 r,bool bPos,F32 *x0,F32 *y0,F32 *z0)  //运中间隙补偿,x,y只能一轴换向
{
	return SUCCEED; //by baiyan
}


//6  插补----------sacc
//DistX< 4M	X1轴移动步数 	24bit
//DistY< 4M	Y轴移动步数	 	24bit
//DistZ< 8M	转角轴移动步数	24bit
//MaxVel<1M	最高速度	  	21bit
//--------从Mv0加速到MaxVel(用于杂曲线)---------------------------
//注：调用该函数用于自由曲线时，需将加速度值设为原值的1/Path_k更小
//无湎恫钩?



//allt---整个s加速时间
//dt---在t0的基础上  间
//s0---表示已走过的距
//t0---表示已走过的时间
//v0---起始  
F32 GetSaccTSteps(F32 s0,f32 t0,F32 v0,f32 allt,f32 dt,F32 acc,bool bDec) // Only SingleAxisReset used
{
	F32 s1;
	f32 w;
	f32 tx;
	F32 ds;
	
	w = PI/allt;
	tx = (t0+dt);
	if(tx > allt)  tx = allt;
	s1 = GetDistance_SaccA(w,tx,v0,acc,bDec);  //v0 为sacc最起始  ,  // Only SingleAxisReset used
	if(s1<s0) 	ds = 0;
	else		ds = s1-s0;
	return ds;
}

//------changed by wuyj 2012.6.15---------
//high sensor  XIN4  采用中断法 , AxisU 
//取光电开值
bool GetMachineOls(i16 AxisNo)
{
	volatile bool val = 0;
	int headmodel;
	int bOther = 1;		//需继续响应 

	//-------- TK3S 专用 --------------
	if(TK3S_MACHINE)  // TK3S 即 TK 子号 1
	{
		bOther = 0;	// 不需继续响应
		switch(AxisNo)
		{
			case AxisX1: //X1 
				val = !(Motor1PELS);	// 
				break;
			case AxisX2:
				val = !(Motor4NELS);	//  X2 
				break;
			case AxisX:  //X1,X2 连动时使用 
				val = !(Motor1PELS);	// 
				if(val != 0)	//未挡住  
					val = !(Motor4NELS);	// 查看 X2 
				break;
			case AxisY:
				val = !(Motor2PELS);
				break;
			case AxisZ:	 // z 由 TK 响应 
				bOther = 1;	// 需继续响应 		 //OTHERMOTOR:	DELTAMOTOR2:
				break;
			default: 
				val = 0;
				break;
		}
	}
	if(!bOther)	return val;
	//------ 以下为 TK3S 以外的其它机型 , 或 TK3S 的 Z 响应 ----------------

	if(MachineModel == SK_MACHINE || MachineModel == BK_MACHINE || MachineModel == PK2_MACHINE || MachineModel == TK_MACHINE || MachineModel == BKM_MACHINE  )
	{ // BK,BK3,TK,BKM, 及 TK3S(子号与TK不同) 的 Z 轴 
		switch(AxisNo)
		{
			case AxisX:
				val = !(Motor1PELS);	//Motor1OLS;
				break;
			case AxisY:
				val = !(Motor2PELS);
				break;
			case AxisZ:						 //OTHERMOTOR:	DELTAMOTOR2:
			{	
				headmodel = SocketHead(selectIO);
				if(headmodel == ZRESETHEAD) //OCZ 信号复位
				{
					if(selectIO == 0) 		val = Motor1OLS;
					else if(selectIO == 1) 	val = Motor2OLS;
					else if(selectIO == 2) 	val = Motor3OLS;
					else					val = Motor3OLS;

				}else{	// 非 OCZ 信号复位
					if(selectIO == 0 || selectIO == 2) //1,3:  Motor3OLS  PPT1/PPT2 机头 0 (SC式复位)
						val = Motor3PELS;	// maxon1,maxon2,delta1,delta2 , PTMHEAD
					else  // 机头 2 , 4  固定 Motor3PELS
						val = Motor4OLS;	// maxon1,maxon2,delta1,delta2 , PTMHEAD
					// 光电需倒相机头
					if(headmodel == PPTHEAD || headmodel == SCTHEAD || headmodel == GLKHEAD )  val = !val; // PPT,SCT,EK 需倒向 ,PTM 不 需 倒 向  // PPT ,SCT,EK
				}
				break;
			}
			default: 
				val = 0;
				break;
		}
	}
	else if(MachineModel == GLK_MACHINE)	//GLK 
	{
		switch(AxisNo)
		{
			case AxisX1: //X1 
				val = Motor1PELS;	//Motor1OLS;
				break;
			case AxisX2:
				val = Motor2PELS;  // X2 ,AxisU
				break;
			case AxisX:  // X1,X2
				val = Motor1PELS;	//Motor1OLS;
				if(val != 0)	// 未 挡 ?  
					val = Motor2PELS;  // X2 ,AxisU
				break;
			case AxisY:  // Y
				val = Motor3PELS;
				break;
			case AxisZ:  // 旋转 
				val = !Motor4OLS;	
				break;
			case AxisU:		//X2 轴 
				val = Motor2PELS;
				break;
			default: 
				val = 0;
				break;
		}
	}
	else  //sc,sc_t
	{
		switch(AxisNo)
		{
			case AxisX:  // X1
				val = Motor1PELS;	//Motor1OLS;
				break;
			case AxisY:  // Y
				val = Motor3PELS;
				break;
			case AxisZ:  // 旋转 
				val = !Motor4OLS;	
				break;
			case AxisU:		//X2 轴 
				val = Motor2PELS;
				break;
			default: 
				val = 0;
				break;
		}
	}
	return val;
}

//取光电开关值
bool GetMachineOls_real(i16 AxisNo)  // 返回  光电值 
{
	bool ret;

	Readencoder_Direct_W(); //返回成功1,失败0
	if(AxisNo == AxisX) AxisNo = AxisX1;	//换为X1 不绞?
	ret = GetMachineOls(AxisNo);	//检测到

	return ret;
}

//void GetMachineOls_X1X2Y(int *olsx1,int *olsx2,int *olsy)  // 返回  光缰?
//{
//	Readencoder_Direct_W(); //返回成功1,失败0
//	*olsx1 = GetMachineOls(AxisX1);	//检测到
//	*olsx2 = GetMachineOls(AxisX2);	//检测到
//	*olsy = GetMachineOls(AxisY);	
//}
//
//-----added by wuyj 2012.06.15--------

//取x,y ,x2
int GetXYols(int *olsx,int *olsy)
{
	int olsv;
	Readencoder_Direct_W(); //返回成功1,失败0
	*olsx = GetMachineOls(AxisX);
	*olsy = GetMachineOls(AxisY);
	olsv = GetMachineOls(AxisV);
	return olsv;
}

bool IsManualMove(void)
{
	//F32 tmp1,tmp2,tmp3;
	//F32 Vset;
	if(fabs(HandlerX_vel) >= STARTVEL) return TRUE;
	if(fabs(HandlerY_vel) >= STARTVEL) return TRUE;
	if(fabs(HandlerH_vel) >= STARTVEL) return TRUE;
	return 	FALSE;	
}
//--------------------------------------------------
extern void BeforeManualMove(void);	// 手动移前的联动处理
//extern int QuestMutexMove(I32 absx); //与 IsOtherSideAzone类似,
#define INTREALTIME_SK 0.003111	//0.002851	//0.002731	//与fpga计时同步
#define INTREALTIME_BK 0.003251	//0.002831
#define INTREALTIME_SC 0.003101 //0.002931
extern 	int bManualAlarm;
//extern int repeatcutable;

//计算 x,y手柄 乃?度
//ds 有较
//  在 实 时 状 态 下 运 动 
int ManualMove_A(F32 Acc)	// Acc 未用 int bDecx,int bDecy,F32 *dx,F32 *dy,F32 *vtx,F32 *vty,F32 v0x,F32 v0y,F32 vt,F32 dt,F32 ds)
{
	int nRet,bbk,bNoRange;

	F32 Expand;
	F32 ds,vt,v0,dt,v0x,v0y,vtx,vty;
	F32 tmp1,tmp2,tmp,tmp3,acc;
	F32 ppsLen,ppsWide,dx,dy;
	//F32 minx,miny,maxx,maxy;
	F32 bHighSet,du=0.0,vel;	//高度用
	int bBarriered = 0;	// 无 障碍物 
	float maxSetvel,currentvel,dirchk,DecDistance,ToTailMaxx,ToOrgMaxx,ToTailMaxy,ToOrgMaxy,MaxMoveDis;

	//--------------准备-------------------------
	bbk = FunCode;  // 保存 出错码用 
	FunCode = MANUALMOVE;	// 手柄移动 

	//--------------------------------------
	//bEndx = bEndy = 0;
	if(MachineModel == SK_MACHINE)											INTREALTIME = INTREALTIME_SK;
	else if(MachineModel == SC_MACHINE ||   MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE) )  	INTREALTIME = INTREALTIME_SC;
	else																										INTREALTIME = INTREALTIME_BK;
	bHighSet = 0;	//高度 设置	
	if(!IsManualMove())		return SUCCEED;

	//---------------无条件速-----------------------
	bNoRange = 0;	// 无边界移动 
	printf("Manual moving start!");	//向监视口显 示 ---手动 ---
	if(bBarrier && (HandlerH_vel == 0.0))	return DSPBARRIER;	//返回有障碍 ,非高度移动 
	bManual = 1;
	ppsLen = 65535.0; //PlotLength/100.0/Precision;	//GetMaxXY  ManualMove, units:pps	 //超界检测
	ppsWide = 65535.0; //PlotWidth/100.0/Precision;	//units:pps
	Expand = 5.0;	
	v0x = v0y = v0 = STARTVEL;  // 
	dt = INTREALTIME;  //与fpga计时同步
	ds   = 	 GetSx_Tacc(0.0,v0,dt,INCVELOCITY);  // 长 度 
	if(ds < 1.0) ds = 1.0;	// added by wuyj 2014.12.01
	vt = v0;
	vtx = vty = 0.0;
	dx = dy = 0.0;

	//------- 范 围 ------0~65535 -----------------
	ToOrgMaxx 	= Absx - (0-XHomePos);  // 向原点 移
	ToTailMaxx 	= (I32)(ppsLen-XHomePos) - Absx; // 向 尾 移
	ToOrgMaxy 	= Absy- (0-YHomePos); // 向原点 移
	ToTailMaxy 	= (I32)(ppsWide-YHomePos) - Absy; // 向 尾 移
	if(ToOrgMaxx  < 0.0) ToOrgMaxx  =0.0;
	if(ToTailMaxx < 0.0) ToTailMaxx =0.0;
	if(ToOrgMaxy  < 0.0) ToOrgMaxy  =0.0;
	if(ToTailMaxy < 0.0) ToTailMaxy =0.0;
//----------- 无边界 判断 -------------
	bNoRange = (bOverMoveEn && (HandlerH_vel == 0.0) ); // 允许, 非 高度 , 非 拖 料

//-------------------x----最大移动距离------------------
	if( fabs(HandlerX_vel) >= STARTVEL) {dx = FtoINT(ds); vtx = STARTVEL;}
	if(HandlerX_vel < 0.0)  MaxMoveDis = ToOrgMaxx; 
	else 					MaxMoveDis = ToTailMaxx;
	if(dx > MaxMoveDis) dx = FtoINT(MaxMoveDis);  // 有边界判断
	if(HandlerX_vel < 0.0)  {dx = -dx; vtx = -vtx; } 
//------------------y----最大移动距离---------------------
	if( fabs(HandlerY_vel) >= STARTVEL) {dy = FtoINT(ds); vty = STARTVEL;}
	if(HandlerY_vel < 0.0)  MaxMoveDis = ToOrgMaxy  ;
	else 					MaxMoveDis = ToTailMaxy ;
	if(!bNoRange)	{if(dy > MaxMoveDis) dy = FtoINT(MaxMoveDis);}	// 有边界判断 
	if(HandlerY_vel < 0.0)  {dy = -dy; vty = -vty; }

//-----------------U , first run -----------------------
	if(HandlerH_vel != 0.0)  // 高度调整 Manual_High_Adjust
	{
		printf(" High Set begin!");
		bHighSet = 1; FunCode = MANUALHIGHSET;	// 手动 调刀 
		bHighEnable = 1;
		vel = fabs(HandlerH_vel * Expand);
		du = FtoINT(dt * HandlerH_vel);
		tmp3 = fabs(FtoINT(Ufactor));
		if(fabs(du) < tmp3) 
		{
			if(HandlerH_vel < 0)	du = -tmp3;
			else					du = tmp3;
		}
		tmp1 = Absu + du;
		if(tmp1 < 0)  	du = -Absu; 
		tmp2 = GetMaxHigh(MachineModel)*Ufactor;	//最 
		if(tmp1 > tmp2) du = tmp2-Absu;
	}
//	else // 手动 空走 或 手动 拖料
//	{
//		if(IsYaLiaoOn()) FunCode = MANUALMOVEMATERIAL;	// 手动 拖料
//	}
	//-------- 第一 次 移动 -----注: 无界移动, 必须 是 非 高度 , 非 拖动 ----------------------
	if(bHighSet)		nRet = Darc_tr_path_line3(UVW,du,0.0,0.0,vel,vel,Expand,NOPAUSE,NOFILEUZ,Acc);	//ManualMove_A 高度移动 
	else				nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,Expand,NOPAUSE,NOFILEUZ,Acc);	 //ManualMove_A x,y 移动 
	if(nRet != SUCCEED) goto ErrorExit; // 不成功 则返回 
	v0x = vtx;
	v0y = vty;
	DELAY_US(120000);	//延迟120ms 
	if(bBarrier && !bHighSet)	// 非高度 有 障碍物 
	{
		nRet = DSPBARRIER; //返回有障 碍物 , 高度检测 不响应 障碍物检测
		goto ErrorExit;		// 等待 时 有障碍物 
	}
	//-------120ms 以后的移动 --加-------- 减 速 ------------------------
	do{
		int bDecx,bDecy;

		//-----------dir------------------------
		bDecx = bDecy = YUNVELOCITY;	//匀速
		//------- 范 围 -----------------------
		ToOrgMaxx 	= Absx - (0-XHomePos);  // 向原点 移
		ToTailMaxx 	= (I32)(ppsLen-XHomePos) - Absx; // 向 尾 移
		ToOrgMaxy 	= Absy- (0-YHomePos); // 向原点 移
		ToTailMaxy 	= (I32)(ppsWide-YHomePos) - Absy; // 向 尾 移
		if(ToOrgMaxx  < 0.0) ToOrgMaxx =0.0;
		if(ToTailMaxx < 0.0) ToTailMaxx=0.0;
		if(ToOrgMaxy  < 0.0) ToOrgMaxy =0.0;
		if(ToTailMaxy < 0.0) ToTailMaxy=0.0;
		//--------- 重 新 启 动 --------
		if(vtx == 0.0 && HandlerX_vel != 0.0) // 第 1 次 才计算, 否则跳过   degbugVx 即 HandlerX_vel
		{
			vtx = STARTVEL;
			if( HandlerX_vel < 0.0)	vtx = -vtx; //HandlerX_vel
			v0x = vtx;
		}
		if(vty == 0.0 && HandlerY_vel != 0.0) // 第 1 次 才计算,  否则跳过 
		{
			vty = STARTVEL;
			if(HandlerY_vel < 0.0)	vty = -vty;
			v0y = vty;
		}
		//------X---速度 ------------	
		maxSetvel 	= fabs(HandlerX_vel)*Expand; //HandlerX_vel
		currentvel 	= fabs(vtx);
		dirchk 		= HandlerX_vel * vtx;	//HandlerX_vel判方向是否相同
		acc = Acc; //if( maxSetvel > STARTVEL) 			acc = HandlerAcc; //Acc  开始
		//else								acc = ManualDecAcc;	// 停止
		// 无边界 移动 限速 
//		if(bNoRange && (Absx < 0L || Absx >ppsLen))	// 无边?动, 超出边界后改 为 vel=8cm/s ,acc=ManualDecAcc
//		{ // 超 切割 边界, 1cm/s
//			F32 vvel = 10.0/Precision*Expand;
//			acc = ManualDecAcc;
//		  	if(maxSetvel>vvel) maxSetvel = vvel;
//		}

		if(dirchk < 0.0)					bDecx = DECVELOCITY;	// 反 向 
		else if( maxSetvel >  currentvel)	bDecx = INCVELOCITY;	// 超设置速度
		else if( maxSetvel == currentvel)	bDecx = YUNVELOCITY;	//  等于 设定速度 
		else					bDecx = DECVELOCITY;
		if(bBarrier || bManualAlarm) bBarriered = 1;	//手动 暂停报警 bManualAlarm,  bBarrier; //manualmove
		if((bBarriered && !bHighSet) || bManualAlarm /*|| (CardModel && Mutex_Pause)*/ ) // 障碍物 , 需 减速停
		{ 
			bDecx = DECVELOCITY; 
			acc = Acc; //ManualDecAcc;
		}	//减速
		// 路程限止加减速及加速度 ,  
		DecDistance = GetGlobalTaccDistance(Acc,0.0,fabs(vtx)/Expand)*2.0;//计算减速度距离, *2.0算余量,保证停稳
		if(vtx < 0.0)	//原点方向移动
		{
			MaxMoveDis = ToOrgMaxx; 
		}
		else if(vtx > 0.0) //机器尾部移动
		{	 
			MaxMoveDis = ToTailMaxx;
		}
		else MaxMoveDis = 0.0; // 不 动
		//------- X 移动 距离 拗 ------------------------------------------------
		if(DecDistance >= MaxMoveDis && !bNoRange) { acc = Acc; bDecx = DECVELOCITY; } // 减速度距离不够

		dx  = FtoINT(GetSx_Tacc(acc*Expand,fabs(v0x),dt,bDecx)/Expand); 
		if(dx < 1.0 && ((bDecx== INCVELOCITY) || (bDecx == YUNVELOCITY && v0x > 500.0))) dx = 1.0;
		if(!bNoRange)	{if(dx > MaxMoveDis) dx = FtoINT(MaxMoveDis);}
		if(v0x < 0.0)  dx = -dx;
		vtx = GetVx_Tacc(acc*Expand,fabs(v0x),dt,bDecx);
		if(v0x < 0.0) vtx = -vtx;
		
		//------y---------------
		maxSetvel 	=tmp = fabs(HandlerY_vel)*Expand;
		currentvel 	=tmp1 = fabs(vty);
		dirchk 		=tmp2 = HandlerY_vel * vty;	//判向是否 
		acc = Acc; //if( maxSetvel > STARTVEL) 			acc = HandlerAcc; //Acc  开始
		//else								acc = ManualDecAcc;	// 停止 , 需加速
		// 无边界 移动 限速 
//		if(bNoRange && (Absy < 0L || Absy >ppsWide))	// 无边界 移动, 超出边界后改 为 vel=8cm/s ,acc=ManualDecAcc
//		{ // 超 切割 边界, 1cm/s
//			F32 vvel = 10.0/Precision*Expand;
//			acc = ManualDecAcc;
//		  	if(maxSetvel>vvel) maxSetvel = vvel;
//		}

		if(dirchk < 0.0)					bDecy = DECVELOCITY;	//反向
		else if(maxSetvel > currentvel)		bDecy = INCVELOCITY;
		else if(maxSetvel == currentvel)	bDecy = YUNVELOCITY;
		else								bDecy = DECVELOCITY;
		if((bBarriered && !bHighSet) || bManualAlarm)  // manualmove	//减速		
		{ 
			bDecy = DECVELOCITY; 
			acc = Acc; //ManualDecAcc;
		}
		//路程  
		DecDistance = GetGlobalTaccDistance(Acc,0.0,fabs(vty)/Expand)*2.0;//减速度距离, 扑? , *2.0算余量,ＶねＮ?
		if(vty < 0.0)	//原点方向移动
		{	
			MaxMoveDis = ToOrgMaxy;
		}
		else if(vty > 0.0) //机器尾部移动
		{	
			MaxMoveDis = ToTailMaxy;
		}
		else MaxMoveDis = 0.0; //不动
		//------- Y 移动 距离 限止 ------------------------------------------------
		if(DecDistance >= MaxMoveDis && !bNoRange) { acc = Acc; bDecy = DECVELOCITY;  } // 减速度距离不够

		dy  = FtoINT(GetSx_Tacc(acc*Expand,fabs(v0y),dt,bDecy)/Expand); 
		if(dy < 1.0 && ((bDecy== INCVELOCITY) || (bDecy == YUNVELOCITY && v0y > 500.0))) dy = 1.0;
		if(!bNoRange)	{if(dy > MaxMoveDis) dy = FtoINT(MaxMoveDis);}	// 有边界才限止 移动 
		if(v0y < 0.0)  dy = -dy;
		vty = GetVx_Tacc(acc*Expand,fabs(v0y),dt,bDecy);
		if(v0y < 0.0) vty = -vty;

		//----------------x,y 合并 vt----------------------------
		tmp1 = vtx * vtx;
		tmp2 = vty * vty;
		tmp = tmp1 + tmp2;
		vt = sqrt(tmp);
		if(vt < STARTVEL) vt = STARTVEL;
		//----u轴 计算---------高度轴----------------------------
		if(bHighSet)
		{
			vel = fabs(HandlerH_vel * Expand);
			du = FtoINT(dt * HandlerH_vel);
			if(fabs(du) < 1.0) 
			{
				if(HandlerH_vel < 0)	du = -1.0;
				else					du = 1.0;
			}
			tmp1 = Absu + du;
			if(tmp1 < 0)  		du = -Absu; 
			tmp2 = GetMaxHigh(MachineModel)*Ufactor;	//最大  pps
			if(tmp1 > tmp2)  	du = tmp2-Absu;
			if(vel == 0.0) du = 0.0;

		}
		//---- 运动  z轴 暂时 ---------手柄断流测试时需要封以下3行-----------------------------
		if(bHighSet) //高度
		{
			if(du !=0.0)  	nRet = Darc_tr_path_line3(UVW,du,0.0,0.0,vel,vel,Expand,NOPAUSE,NOFILEUZ,acc);	 //ManualMove_A T形加速
			else		  	nRet = SUCCEED;
		}
		else  // x,y轴
		{

			if(dx != 0.0 || dy != 0.0)	nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,Expand,NOPAUSE,NOFILEUZ,acc);	 //ManualMove_A T形加?
			else					    nRet = SUCCEED;
		}
		if(nRet != SUCCEED) 	
		{	
			tmp1 = vt;
			printf("\n Moving alarm!");
			goto ErrorExit;	//出错检测
 		}
		//-----------for next time----------------------------------
		if(fabs(vtx) <= STARTVEL) vtx = 0.0;
		if(fabs(vty) <= STARTVEL) vty = 0.0;
		if(((bBarriered && !bHighSet) || bManualAlarm /*|| (CardModel && Mutex_Pause)*/) && (vtx == 0.0 && vty == 0.0)) //manual move	// 障 碍 物 则 退 出
		{
			if(bManualAlarm) // 手动时 遇到异常, 导致用户按下了 暂停键
			{
				printf(" ManMove Exception !");	//手柄移 动异常 
				nRet = MOTIONEXCEPTION;  //
			}
//			else if((CardModel && Mutex_Pause)) // 双横梁, 互斥暂停
//			{
//				Mutex_Pause = 0;	// 互斥暂停清 0
//				printf(" Mutex Stop. ");
//				nRet = MUTEXOTHERMACHINE;	//	0xA2	// 另一台横梁 靠得太近 互斥错误
//			}
			else
			{
				printf(" Breaked by barrier !");	//手柄移 
				nRet = DSPBARRIER;
			}
			goto ErrorExit;  // 转出错 返回 
		}
		v0x = vtx;
		v0y = vty;
		v0 = vt;
		if(fabs(vtx) <= STARTVEL && fabs(vty) <= STARTVEL && HandlerX_vel == 0.0 && HandlerY_vel == 0.0 && HandlerH_vel == 0.0) // HandlerX_vel 
		{
			if(bHighSet)	//  可以为 
			{
				bHighSet = 0;
			 	printf(" High Set End!");
			}
			printf("Man moving end !");	//向监视口显示---手柄移动
			bManuanPad = 1;	//打开手倨
			break;		//手动移  退出 
		}
		//检测手
		TSK_yield_TSK();

	}while(1);

	return SUCCEED;

//--------------------------
ErrorExit:	// 出错返回 
	ErrorChkSave(nRet);
	FunCode = bbk;	// 恢复 
	return nRet;
}

//extern int Mutex_Pause,bMutexPauseLock;
extern void SetGreenFlash(int LightTime,int DarkTime);
extern void ClrAlarmFlash(void);	// 清报警 闪烁 
int ManualMove(F32 Acc) // 应用在 实时模式下 才能有效工作	//int bDecx,int bDecy,F32 *dx,F32 *dy,F32 *vtx,F32 *vty,F32 v0x,F32 v0y,F32 vt,F32 dt,F32 ds)
{
	int nRet;
	//int bMutexPauseLock_bak;
	bManual = 1;
	bManualAlarm = 0; // 手动异常清0 , 在手动移动时, 若有 pause 键按下, 则 bManualAlarm = 1
	//bMutexPauseLock_bak = bMutexPauseLock;
	//bMutexPauseLock = 0;	// 需动  互 斥
	SetGreenFlash(20,100);// 绿灯闪 
	nRet = ManualMove_A(Acc);
	ClrAlarmFlash(); // 绿灯常亮 
	//bMutexPauseLock = bMutexPauseLock_bak;	// 恢复静态互斥
	bManual = 0;
	bManualAlarm = 0;   // 手动异常清0
	return nRet;
}

extern F32  CalCulateAcc_Tacc(F32 s,F32 vt,F32 v0);
//---------------------
extern F32 GetAcc_Tacc_byS(F32 s,F32 v0,F32 t);
extern F32 GetVx_Tacc_byT(F32 v0,F32 acc,F32 tx);
//-----------------------------------------------
/*
void CalAccandVt(F32 dx,F32 dy,F32 v0,F32 dt,F32 *pacc,F32 *pvt) // 计算 acc,vt , Tacc 复位用 
{
	F32 ds,accxy,vt;
	ds = GetDistanceXY(dx,dy);
	if(ds < 1.0)	{
		accxy = *pacc;
		vt = *pvt;	
	}else{
		accxy = GetAcc_Tacc_byS(ds,v0,dt);	// 计算 acc, 可能为负 
		vt	= GetVx_Tacc_byT(v0,accxy,dt);
		//if( vt < 200.0)	ESTOP0;  // vt 可以为负 
	}
	*pacc = accxy;
	*pvt = vt;
}
*/
//------x,y----------
extern F32 GetAccBy_VoVt(F32 vt,F32 v0,int bLarge,F32 expand,int bXYmove); // 取 由 v0,vt 确定 的 acc 
// Tacc, MaxVel, 
//注: MaxVel >= STARTVEL, or wrong
//必须实时 
bool XYAxisReset(F32 MaxVel1,F32 accreset)
{
	F32 dx,dy,v0,vt;
	F32 v0x,v0y,vtx,vty;
	BOOL nRet;
	F32  tall;
	F32  ds;
	F32 dt;
	int olsx,olsy,ols1,ols2;
	int countx,county;
	//F32 midvel;
	int cnt;
	int bDecx,bDecy;
	F32 accx = accreset,accy = accreset,accxy=accreset;
	int bBarriered = 0;
	F32 Expand ;
	F32 MaxVel = 23000.0;	// 0.2m/s

	//return SUCCEED;	// 不复位 XY 轴
	//--------------准备-------------------------
	printf("\n XYAxisReset start!");
	if(MachineModel == SK_MACHINE /*|| MachineModel == EK_MACHINE*/)												INTREALTIME = INTREALTIME_SK;
	else if(MachineModel == SC_MACHINE ||   MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE) )  	INTREALTIME = INTREALTIME_SC;
	else																										INTREALTIME = INTREALTIME_BK;


	nRet = SUCCEED;
	if((nRet = GetAlarm()) != 0) return nRet;	//return ALMOREMEGENCY;

	v0x = v0y = v0 = STARTVEL;  //最小起跳速度
	if(bBarrier)		return DSPBARRIER;	//障 碍 物 
	//--------------------------------------------
	tall =  0.18;	// 0.18s CalCulateDt_Tacc(acc,v0,MaxVel);	//0.18;	// 0.18s  计算总加速时间
	ds = 0.0;
	//------第一个10ms----------------------------------
	dt = 0.01;
	//if(tall != 0.0)
	ds   =  -GetSx_Tacc(accreset,v0,dt,INCVELOCITY);   //加速10ms的距离
	//else			 ds   =  -GetSx_Tacc(0.0,v0,dt,INCVELOCITY);  //匀速度
	//if(tall != 0.0)
	vt   =  GetVx_Tacc(accreset,v0,dt,INCVELOCITY);
	//else			 vt   =  GetVx_Tacc(0.0,v0,dt,INCVELOCITY);
	GetXYols(&olsx,&olsy);
	countx = county = 0;
	//--------快速负方向--------第一个10ms-------------------------------------------------
	if(olsx==0 && olsy == 0) goto SlowSpeed;
	if(olsx == 1 && olsy == 1)
	{
		dx = FtoINT(ds*0.707);
		dy = dx;
		vtx = vt*0.707;
		vty = vtx;	
		printf("\n   X,Y Neg,vtxy=");
	}
	else if(olsx == 1) //只x
	{
		dx = FtoINT(ds);
		dy = 0.0;
		vtx = vt;
		vty = 0.0;	
		printf("\n   Y=0, X Neg,vtx=");
	}
	else	//只y
	{
		dx  = 0.0;
		dy  = FtoINT(ds);
		vtx = 0.0;
		vty = vt;	
		printf("\n   X=0, Y Neg,vty=");
	}
	printf2B((U16)vt,DECFORMAT);
	//----------运动---- 初 acc=accx = accy ------------
//dx,dy,v0(startvel), dt=10ms,需计算 vt,accxy
	if(vt < STARTVEL) vt = STARTVEL;
	v0 = STARTVEL;
	ds = GetDistanceXY(dx,dy);	// sqrt(dx*dx + dy*dy);
	vt = GetDistanceXY(vty,vtx);	//sqrt(v0x*v0x + v0y*v0y);
	accxy = CalCulateAcc_Tacc(ds,vt,v0);
//	CalAccandVt(dx,dy,0.0,dt,&accxy,&vt); // 计算 vt,accxy
	if(accxy < 0.0 || vt < 200.0)	ESTOP0;
	nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,1.0,NOPAUSE,NOFILEUZ,fabs(accxy));	 // XYAxisReset
	if(nRet != SUCCEED) goto OutLoop;
	//US_DELAY(1000);	//1ms
	GetXYols(&ols1,&ols2);  //读光电值
	if(ols1 != olsx) countx++;
	else			 countx=0;
	if(ols2 != olsy) county++;
	else			 county=0;
	v0 = vt;
	v0x = vtx; v0y = vty;
	//--------------------加 速 度 运 动 -----x,y 单 轴 可 能 不 ------------------------
	if(tall != 0.0)
	{
		int n,i;
		dt = INTREALTIME;  //与fpga计时同步
		n = (I32)(tall/dt);

		for(i=0; i< n; i++)
		{
			if(bBarrier) {bBarriered = 1;goto DecSpeed; } //障 碍 物 
			//--------x axis--------------------
			accx = GetAccBy_VoVt(v0x,0.0,1,1.0,1);	//MachineResetDecAcc;
			if(olsx == 1)	
			{
				bDecx = 0;
			}
			else
			{
				bDecx = 1;
			}
			dx   = 	-FtoINT(GetSx_Tacc(accx,v0x,dt,bDecx));  //加速度
			vtx  =  GetVx_Tacc(accx,v0x,dt,bDecx);
			if(vtx > MaxVel) vtx = MaxVel;
			if(bDecx && (v0x <= (STARTVEL+10))) //减到最小速
				{ dx = 0.0; vtx = 0.0; } 
			//-------y axis----------------------
			accy = GetAccBy_VoVt(v0y,0.0,1,1.0,1);	//MachineResetDecAcc;
			if(olsy == 1) 
			{
				bDecy = 0;
				//accy = acc;
			}
			else
			{
				bDecy = 1;
			}
			dy   = 	-FtoINT(GetSx_Tacc(accy,v0y,dt,bDecy));  //加速度
			vty  =  GetVx_Tacc(accy,v0y,dt,bDecy);
			if(vty > MaxVel) vty = MaxVel;
			if(bDecy && (v0y <= (STARTVEL+10))) //
				{ dy = 0.0; vty = 0.0; } 
			//----合 ------向原点运-----------------------
			ds = GetDistanceXY(dx,dy);	// sqrt(dx*dx + dy*dy);
			vt = GetDistanceXY(vty,vtx);	//sqrt(v0x*v0x + v0y*v0y);
			accxy = CalCulateAcc_Tacc(ds,vt,v0);
			if(vt == v0)	accxy = max(accx,accy);//CalAccandVt(dx,dy,v0,dt,&accxy,&vt); // 计算 vt,accxy
			if( vt < 200.0)	ESTOP0;
			if(vt < STARTVEL) vt = STARTVEL;

			//计算 x,y复位时的速度及距离
			nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,1.0,NOPAUSE,NOFILEUZ,fabs(accxy));	 // 
			if(nRet != SUCCEED) goto OutLoop;

			v0 = vt;
			v0x = vtx; v0y = vty;
			//----------检测----------------
			//US_DELAY(200);	//200us
			GetXYols(&ols1,&ols2);  //读光电值
			if(ols1 != olsx) countx++;
			else			 countx=0;
			if(ols2 != olsy) county++;
			else			 county=0;
			if(countx > 1) 	{countx = 0;	olsx = ols1;}
			if(county > 1) 	{county = 0;	olsy = ols2;}
			if(olsx==0 && olsy == 0) goto DecSpeed;
		}	
	}

	//-vx,vy,dx,dy 已定-------------------匀 ------x,y单轴可能减速 -------------------
	printf("\n   Yun,vtx=");
	printf2B((U16)vtx,DECFORMAT);
	printf(",vtY=");
	printf2B((U16)vty,DECFORMAT);
	dt = INTREALTIME;  //与fpga计时同步
	ds   = 	 GetSx_Tacc(0.0,v0,dt,INCVELOCITY);  //匀速度
	vt = v0;
	bDecx = 0;
	bDecy = 0;
	do{

		if(bBarrier) 	{bBarriered = 1;	goto DecSpeed; } //障 碍 物 

			//--------x axis-------dec-------------
			if(olsx != 1)	bDecx = 1; 	//只置不清 ,防光电传感器再次打开 
			if(bDecx ) //减到最小速
			{ 
				accx = GetAccBy_VoVt(v0x,0.0,1,1.0,1);	//MachineResetDecAcc;
				dx   = 	-FtoINT(GetSx_Tacc(accx,v0x,dt,bDecx));  //铀俣?
				vtx  =  GetVx_Tacc(accx,v0x,dt,bDecx);
				if(v0x <= STARTVEL)
					{dx = 0.0; vtx = 0.0; }
			} 
			//-------y axis----------------------
			if(olsy != 1) 	bDecy = 1;	//恢 ,防光电传感器再次打开 
			if(bDecy)
			{
				accy = GetAccBy_VoVt(v0y,0.0,1,1.0,1);	//MachineResetDecAcc;
				dy   = 	-FtoINT(GetSx_Tacc(accy,v0y,dt,bDecy));  //加俣
				vty  =  GetVx_Tacc(accy,v0y,dt,bDecy);
			 	if(v0y <= STARTVEL) //减到最小速
					{dy = 0.0; vty = 0.0; } 
			}
			//----合 ------向原点运动-----------------------
			ds = GetDistanceXY(dx,dy);	// sqrt(dx*dx + dy*dy);
			vt = GetDistanceXY(vty,vtx);	//sqrt(v0x*v0x + v0y*v0y);
			accxy = CalCulateAcc_Tacc(ds,vt,v0);
			if(vt < STARTVEL) vt = STARTVEL;
		//计算 x,y复位时的速度及距离
		if(vt == v0) accxy = accreset; // 匀速 采用 参数 acc , 防止 警报
		nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,1.0,NOPAUSE,NOFILEUZ,accxy);	 //T形加速
		if(nRet != SUCCEED) goto OutLoop;

		v0 = vt;
		v0x = vtx; v0y = vty;
		//----------检测----------------
		//US_DELAY(200);	//200us
		GetXYols(&ols1,&ols2);  //读光电
		if(ols1 != olsx) countx++;
		else			 countx=0;
		if(ols2 != olsy) county++;
		else			 county=0;
		if(countx > 2) 	{countx = 0;	olsx = ols1;} //4次 12ms
		if(county > 2) 	{county = 0;	olsy = ols2;}
		if(olsx==0 && olsy == 0) goto DecSpeed; //检测到 或
		if(vtx <=(STARTVEL+10) && vty <= (STARTVEL+10))	goto DecSpeed;	//added by wuyj 2012.11.1 防止速度为0死锁 

	}while(1);

	//---------------------减速-运动--x,y减速到0-----------------------------
DecSpeed:
	printf("\n   DEC,vtx=");
	printf2B((U16)vtx,DECFORMAT);
	printf(",vtY=");
	printf2B((U16)vty,DECFORMAT);
	v0 = GetDistanceXY(vty,vtx);
	dt = INTREALTIME;  //与fpga计时同步
	while(vt > STARTVEL*1.5)
	{
			//--------x axis-------dec-------------
			bDecx = DECVELOCITY;
			accx = GetAccBy_VoVt(v0x,0.0,1,1.0,1);	//MachineResetDecAcc;
			//accx = accreset;	//GetAccBy_VoVt(v0x,0.0,1,1.0,1);	//MachineResetDecAcc;
			dx   = 	-FtoINT(GetSx_Tacc(accx,v0x,dt,bDecx));  //加速度
			//dx = -FtoINT(GetGlobalTaccDistance(accX,0.0,v0x)); // 以短  距离 计算
			vtx  =  GetVx_Tacc(accx,v0x,dt,bDecx);
			//vtx  =  0.0;	//GetVx_Tacc(accx,v0x,dt,bDecx);
			if(v0x <= STARTVEL)
				{dx = 0.0; vtx = 0.0; }
			//-------y axis----------------------
			bDecy = DECVELOCITY;
			accy =  GetAccBy_VoVt(v0y,0.0,1,1.0,1);	//MachineResetDecAcc;
			//accy =  accreset;	//GetAccBy_VoVt(v0y,0.0,1,1.0,1);	//MachineResetDecAcc;
			dy   = 	-FtoINT(GetSx_Tacc(accy,v0y,dt,bDecy));  //加速度
			//dy = = -FtoINT(GetGlobalTaccDistance(accy,0.0,v0y)); // 以短  距离 计算
			vty  =  GetVx_Tacc(accy,v0y,dt,bDecy);
			//vty  =  0.0;	//GetVx_Tacc(accy,v0y,dt,bDecy);
		 	if(v0y <= STARTVEL) //减到最小速
				{dy = 0.0; vty = 0.0; } 
			//----合 ------向原点运动-----------------------
			ds = GetDistanceXY(dx,dy);	// sqrt(dx*dx + dy*dy);
			vt = GetDistanceXY(vty,vtx);	//sqrt(v0x*v0x + v0y*v0y);
			accxy = CalCulateAcc_Tacc(ds,vt,v0);
		//---------------------------------
		if (fabs(dx)>=1.0 || fabs(dy)>1.0) {
			if(accxy < 200.0)	accxy = 200.0;
			if(vt < STARTVEL)  	vt = STARTVEL;
			nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,1.0,NOPAUSE,NOFILEUZ,accxy);	 //T形减速
			if(nRet != SUCCEED) goto OutLoop;
		}
		v0 = vt;
		v0x = vtx; v0y = vty;
		//------下一次-----------------
		if(vt < STARTVEL || (fabs(dx)<1.0 && fabs(dy)<1.0) ) goto SlowSpeed;
	}

	//---------------------------------------------------------------------
	//---------------全匀速-------0.1mm精度-----------------------------
SlowSpeed:
	printf("\n   Lowspeed start.");

	DELAY_US(100000);	//100ms
	dt = 0.00270;  //与fpga计时同步(稍小点)
	cnt = 0;
	Expand = 1.0;
	do{
		if(bBarrier || bBarriered)		return DSPBARRIER;	//?碍 ??返 回
		if(olsx==1 && olsy == 1) break;
		//计算 x,y次 
		if(olsx == 1) dx = 0.0;
		else		  dx = 2.0;
		if(olsy == 1) dy = 0.0;
		else		  dy = 2.0;
		ds = dx*dx +dy*dy;
		ds = sqrt(ds);
		v0 = ds/dt;
		vt = v0;
		if(v0 < STARTVEL) { v0 = STARTVEL; Expand = 2.0; }
		if(vt < STARTVEL) { vt = STARTVEL; Expand = 2.0; }
		nRet = Darc_tr_path_line3(XYZ,dx,dy,0.0,v0,vt,Expand,NOPAUSE,NOFILEUZ,MachineMaxAcc);	 //T形加速
		if(nRet != SUCCEED) goto OutLoop;
		v0 = vt;
		v0x = vtx; v0y = vty;
		//----------显示计次----------------
		cnt++;  
		//----------检测----------------
		//US_DELAY(200);	//200us
		GetXYols(&ols1,&ols2);  //读光电值
		if(ols1 != olsx) countx++;
		else			 countx=0;
		if(ols2 != olsy) county++;
		else			 county=0;
		if(countx > 2) 	{countx = 0;	olsx = ols1;} //4次 12ms
		if(county > 2) 	{county = 0;	olsy = ols2;}
		if(olsx==1 && olsy == 1) break;

	}while(1);
	printf("\n   Revcnt=");
	printf2B((U16)cnt,DECFORMAT);

OutLoop:
	printf("\n XYAxisReset end.");
	
	return nRet;

}

//单轴复 位 
#define RESETLOWSPEED 400	//注: 必须小于Mminv,裨虺龃?
//retmodel: 复位方式, 1---回退,0---不回退
//SC,SC_T  专用 
bool SingleAxisReset(i16 AxisNo,F32 MaxVel,F32 MinVel,bool retmodel)  // 复位专用, 不使用 u,z 累加, NOFILE 
{
	return SUCCEED;
}


//--------------------------------Sacc加速度整段计算-----------------------------------------------
//sacc时，为减化计算,a0取为0
// s= (vt*vt - v0*v0)/(4/pi*acc +2*a0)		//根acc,vt,v0  计算最 终距离 
// vt = sqrt((4/pi*acc + 2*a0)*s +v0*v0)	//根据acc,s, v0 计算最终速度
// acc = ((vt*vt - v0*v0)/s -2*a0)/(4/pi)	//根据vt, s, v0 计算加速度
// vt = v0 + a0*t + 2*a*t/pi				//根据acc,t, v0 计算 中间 速 度
// s = (v0 + a0*t/2 +a*t/pi)*t				//acc,t, v0 计算最终 距离 
// s = v0*t + a*(t-sin(wt)/w)/w = v0*t + a/w * (t-sin(wt)w)
// S= v0*t + a/w(t-1/w*sin(wt))
// T = (vt - v0)/(a0 +2*a/pi)				// 根据acc,vt,v0计算全程时间
// T = (-v0+sqrt(v0*v0+4(a0/2+a/pi)*s))/(2(a0/2+a/pi)); //acc,s,v0
// sacc_f = pi*a*1.34127728/t				//根据 t 计算加  
//---------------------------------
//tx = 	近似值 	GetSacc_t_MutibyV(Saccprofile *pSacc,f32 Vx) //Used:v0,vt,Sacc_T,acc,w. 返回 Sacc 过程中的 S 点 时刻
//T = (vt-v0)/(2/pi*a)  			GetSACC_T
//vt = sqrt(4*a*s/pi +v0*v0)		GetSaccVt , 全程
//vt = v0 + 2*a*t/pi				GetSaccVt_A
//S = (Vt*Vt-V0*V0)/((4/pi)*a)  	GetGlobalSaccDistanceByV
//S = v0*t + a*t*t/PI				GetGlobalSaccDistanceByT
//s = v0*t + (a*t-a*sin(wt)/w)/w 	GetDistance_Sacc(Saccprofile *pSacc,F64 t,bool bDec)
//s = v0*t + a*(t-sin(wt)/w)/w  	GetDistance_SaccA(f32 w, f32 t,F32 v0,F32 acc, bool bDec)  // Only SingleAxisReset used
//a = (s*pi)/(t*t) -(v0*pi)/t     	GetSaccAccByS (S为全程) 未用
//a = (vt-v0)*pi/T/2 = (vt-v0)*w/2	GetSaccAccByV 注: w = PI/T
//a = (vt*vt - v0*v0)/s/(4/pi)		CalCulateAcc_Sacc (全程)
//vt = v0 + a*(1-cos(wt))/w     	GetVelocity_Sacc (需 4 个量 )
// fx(Sacc,t0,ds,bDec,*dt_t) 	GetSacc_t_MutibyS(Saccprofile *pSacc,F64 t0,f32 st,F64 *p_tx) // Sacc: star_T,Sacc_T,v0,acc,w,n

//-------------注以加速度为模型, 减速度时需以 Sarcs 减 ------------------------------
// s 		= (k*pi - sin(k*pi))/pi*Sall		// k为 t/T 的比例<=1.0, 注 : v0=0
// s/Sall 	= sbi = (k*pi - sin(k*pi)/pi  sbi = k-sin(k*pi)/pi=bi //   bi <= 1.0
// vt 		= v0+a*(1-cos(k*pi))/w  			vbi = (1-cos(k*pi))/2	// 速度 比 
// 加速模型, 减速时 需 以 remS 为已走距离, 翻转为 加速模型 

//------------------------------
//F32 GetSaccRdySxByvel(Saccprofile *pSacc,F32 tagVx) // 从 v0 开始 以 Sacc 变速到 tagVx 所需距离 
//{
//	F32 vbi,sbi,sx;
//	F32 vmax = max(pSacc->v0,pSacc->vt);
//	F32 vmin = min(pSacc->v0,pSacc->vt);
//
//	//------- 出错判断 -------
//	if(tagVx > vmax+1.0 || tagVx < vmin) ESTOP0;	// 超出最大值 
//
//	vbi = tagVx/vmax;
//	sbi = GetSbibyVbi(vbi);
//	sx = pSacc->S_arcs * sbi;
//	if(pSacc->vt < pSacc->v0)	// 减速
//		sx = pSacc->S_arcs - sx;
//	return sx;
//}
//
//---------------------------------------------------------------------------------------------------
//计算sacc最终走过的距离
// v0 加减 到 vend 时间 t. 
// pTx 允许加减 时间 
// 1. 当 pTx > t 时只允许 t 加减时间. 2. 当 pTx < t 时, 取 pTx , 此时 加减不到 vend 
F32 GetGlobalSaccDistanceByT(F32 acc,F32 *pTx,F32 v0,F32 vend)	//laser  local.  v0-->vend 实际加速度时间 t<=pTx 内 移动距离. 只减速时用, acc 必须为正.   Tx 为 Sacc 全程时间
{

	// S = v0*t + a*t*t/PI
	F64 tt,Tx;
	F32 temp1,temp2,Acc,sall,t;

	Tx = *pTx;
	if(vend < v0) acc = -acc;	// 减速
	t = GetSACC_T(fabs(acc),v0,vend); // 必须 acc>0 否则出错.
	if(Tx > t)	Tx = t;	// 防止减速 时间 过长, 距离为负
	tt = Tx *Tx;
	temp1 = v0*Tx;
	Acc = acc*10.0;	//10 倍
	temp2 = Acc*tt/PI;
	sall = temp1 + temp2;
	if(sall < 1.0) { ESTOP0; sall = 0.0; }
	*pTx = Tx;
	return sall;
}


//式 13  已验证
F32 GetGlobalSaccDistanceByV(F32 acc,F32 vt,F32 v0)	//laser Global. CalculateEndDist_Sacc(F32 acc,F32 vt,F32 v0)
{
	// s= (vt*vt - v0*v0)/(4/pi*acc +2*a0)
	//4/pi = 1.2732396
	F64 s1;
	F64 temp,temp1,temp2;
	temp1 = vt;
	temp1 *= temp1; // vt*vt
	temp2 = v0;
	temp2 *= temp2;	// v0*v0;
	temp = temp1 - temp2 ;
	temp /= (12.732396 * acc ); //10 倍的值
	s1 = fabs(temp);
	s1 = FtoINT(s1);
	return s1;
}

F32 GetGlobalTaccDistanceByV(F32 acc,F32 vt,F32 v0)	//laser Global. CalculateEndDist_Sacc(F32 acc,F32 vt,F32 v0)
{
	// s= (vt*vt - v0*v0)/(2*acc +2*a0)
	//4/pi = 1.2732396
	F64 s1;
	F64 temp,temp1,temp2;
	temp1 = vt;
	temp1 *= temp1; // vt*vt
	temp2 = v0;
	temp2 *= temp2;	// v0*v0;
	temp = temp1 - temp2 ;
	temp /= (20.0 * acc ); //10 倍的值
	s1 = fabs(temp);
	s1 = FtoINT(s1);
	return s1;
}

F64 GetSaccAccByV(F64 T,F32 v0,F32 vt)	//laser  Global. pps
{
	// a = (vt-v0)*pi/T/2 由 T = (vt-v0)/(2/pi*a) 推出
	F32 dv,acc;
	dv = fabs(vt - v0);
	acc = dv * PI/T/2.0;
	acc /= 10.0;	// 10 倍关系
	if(acc < MINACC) ESTOP0;	// 出错 
	return acc;
}

F64 GetSaccAccByV_A(F64 T,F32 v0,F32 vt)	//laser  Global. Units:s,m/s,m/s
{
	// a = (vt-v0)*pi/T/2 由 T = (vt-v0)/(2/pi*a) 推出
	F32 dv,acc;
	dv = fabs(vt - v0);
	acc = dv * PI/T/2.0;
	//acc /= 10.0;	// 10 倍关系 
	//if(acc < MINACC) ESTOP0;	// 出错 
	return acc;
}

F32 GetSaccVt_A(F32 v0,F32 a,F32 sacc_T,int bDec) // laser Global.  a为负时为减速, 由 v0,a,sacc_T 计算 最终 vt
{	//vt = v0 + 2*a*t/pi
	F32 acc,dv,vt;
    acc = a*10.0;	// 10 倍
    if(bDec)	acc = -acc;	// 减速 是 相减
    dv = 2.0*acc*sacc_T/PI;
    vt = v0 + dv;
	return vt;
}

// 整段 s 加速度  最后速度(Sacc方式)
//注: a0 = 0.
//式 13 已验证
F32 GetSaccVt(F32 acc,U32 Sadd,F32 v0,bool bDec)	// laser  Global. CalculateEndVelocity_Sacc(F32 sacc,U32 Sadd,F32 v0,bool bDec)
{
	// vt = sqrt((4/pi*acc + 2*a0)*s +v0*v0)
	//4/pi = 1.2732396
	f32 temp;
	f32 tmp1;
	F32	vt;
	temp = 12.732396 * acc ;  //10 倍后的值,Ma0 = 0;
	temp *= Sadd;
	tmp1 = (f32)v0 * (f32)v0;
	if(bDec)	temp = 	tmp1 - temp;
	else		temp += tmp1 ;
	if(temp <= 0 )	vt = 0.0;
	else			vt = sqrt(temp);
	if(vt>MAbsMaxvel) vt = MAbsMaxvel;  //1M
	//if(vt < 20.0)	vt = 20.0; //changed by wuyj,2012.06.07
	if(vt < STARTVEL) { ESTOP0; vt = STARTVEL;}
	
	return FtoINT(vt);
}


//------------------------
// s = Sacc_s   vt = GetSaccVt_byAcc(acc,v0,bDec);   Sarcs = GetGlobalSaccDistanceByV(acc,Vt,v0);	// 计算 到该速度 时的 长度 值

//计算Sacc的加速?
//a0 = 0;
//由于FPGA的积分原因,speed=v0+10preAcc*t;  单位(pulse)
//式 13  vt= 
//已 验 证 
//- 由公式 Tacc的 s=(Vt*Vt-V0*v0)/2a 及 Sacc 的 s = (Vt*Vt-V0*V0)/(4/pi*a) 得知---
// 在 vt,v0不变时 , s 与 a 成正比 所以 SaccTacc 重算 acc 时 可以 以 比例 计算 acc

F32 CalCulateAcc_Sacc(F32 s,F32 vt,F32 v0)  //laser chg. Global. 计算 acc. 可 改 vt
{
	// acc = (vt*vt - v0*v0)/(4/pi*s)
	// 4/pi*acc*s= vt*vt -v0*v0
	F64 tmp1, tmp2,acc;
	//F32 Acc;

	tmp1 = (f32)vt*(f32)vt;
	tmp2 = (f32)v0*(f32)v0;
	tmp1 -= tmp2;
	//4/pi = 1.2732396
	tmp2 =  1.2732396 * s; // 4/pi *s
	
	//--- r=5mm 圆可以按  1M 速度 运动 -----
	// spps = 5/0.005= 1000  acc = (vt*vt)/(4/pi*spps)=1MM/1.27/spps,  Acc=acc/10
	//Acc = 78000000; // 78M=1000000000000.0/1.27/1000/10
	if(s == 0.0 || fabs(vt-v0) < 100 )  //0.1mm  0.3/0.0054=55
	{
		acc = 1000000000.0; //1000M  默认加速度  1048575.0; // 最大 SACC
	}
	else
	{
		acc =fabs( tmp1/tmp2);
	}
	acc /= 10;		//10倍
	acc = FtoINT(acc); // 取整
	if(acc > 1000000000L)  ESTOP0;
	if(acc < MINACC) { ESTOP0; acc = acc < MINACC;}
	return acc;
}



//计算全
//a0 = 0; 已 
F64 GetSACC_T(F64 acc,F32 v0,F32 vt)	//acc,v0,vt 为真实加速度及 速度。  laser 单倍速。 Global. a > 0
{
	// t=(vt-v0)/(2/pi*a)
	// 2/pi = 0.6366198
	F64 t;
	//t = vt/2.0 - v0/2.0; //因为 输出 速度 只要是 实际速度 1/2 即可，FPGA内部提升 2倍速度。
	t = vt - v0; //
	if(fabs(t) < 1.0) t = 1.0;	//小于 1pps 则 为 1pps
	t /= (6.366198 * acc);	 //Ma0 = 0; 加 10倍计?
	return fabs(t);
}

F64 GetTACC_T(F64 acc,F32 v0,F32 vt)	//acc,v0,vt 为真实加速度及 速度。  laser 单倍速。 Global. a > 0
{
	// t=(vt-v0)/(a)

	F64 t,dv;
	//t = vt/2.0 - v0/2.0; //因为 输出 速度 只要是 实际速度 1/2 即可，FPGA内部提升 2倍速度。
	dv = fabs(vt - v0); //
	if(dv < 1.0) dv = 1.0;	//小于 1pps 则 为 1pps
	t =  dv/(10.0 * acc); // (6.366198 * acc);	 //Ma0 = 0; 加 10倍计?
	return t;
}

//------ 真实加速度  到加速度参数值的转换公式 推导 para_acc = a/2 -----------
// t=(vt-v0)/(2/pi*a)  			// t, a 为实际时间及加速度， vt,v0 为实际速度
// tc = (vt/2-v0/2)/(2/pi*acc) 	// tc为 s时间, acc 为加速度参数值， vt/2,v0/2 为速度参数
// t == tc =>  (vt-v0)/(2/pi*a) = (vt-v0)/2/(2/pi*acc)
// => 2/pi*a = 2*2/pi*acc  => acc = a/2
F64 ConvertAcctoPara(F64 Ax) //真实加速度  到加速度参数值的转换
{
	F64 acc = Ax/2.0;  //
	return acc;
}

F64 ConvertVeltoPara(F64 Vx) //真实速度  到速度参数值的转换
{
	F64 vx = Vx/2.0;  //
	return vx;
}


//---计算 出 最小 Tx , 由 s = v0*Tx+ a/pi*Tx*Tx 求根: T = (-V0+sqrt(v0*v0 + 4/pi*a*s)*pi/2a-------------
// 由于 需 10a 计算 ，所以  T = (-v0+sart(v0*v0+40/pi*a*s)*pi/(20*a)
//F32 GetSacc_TbyAVS(F32 accx,F32 V0,F32 s)  // global
//{
//	F32 tmp1,tmp2,tmp3;
//	volatile F32 Tx;
//	// T = (-v0+sart(v0*v0+40/pi*a*s)*pi/(20*a)  // a 不需要 再 *10
//	tmp1 = V0*V0;
//	tmp2 = 40.0/PI*accx*s;
//	tmp3 = tmp1+tmp2;
//	tmp3 = sqrt(tmp3);  // tmp3 一定  > v0
//	Tx = tmp3 - V0;
//	Tx = Tx*(PI/(20.0*accx)); // 取 s,accx,v0 所 允许 的最小时间 Tt
//	return Tx;
//}

//----------------------Sacc加速度过程计算--------------------------

//取 Sacc 对 应 时  文 ?程 , 分 为 加 速 度 与 减 速 2 种 情 况
//注: t>0 且 t<dtall(全程时间)，超 
// a0 = 0;
//式 5 ,验证
//0-t的离(t<dtall全程时间)
F32 GetDistance_Sacc(const struct SaccProfile *pSacc,F64 t) //laser    local.  sacc.v0,sacc.acc,sacc.w
{ //CalculateEndDist_SaccA(F32 acc,F32 v0,f32 t,bool bDec)
	F64 tmp1,tmp2,tmp3;
	F64 dels;
	int bDec;

	//求dels = v0*t + (a*t-a*sin(wt)/w)/w ;
	if(pSacc->v0 > pSacc->vt)  	bDec = DECVELOCITY;
	else						bDec = INCVELOCITY;
	tmp1 = pSacc->v0*t;
	//a*sin(wt)/w
	tmp2 = pSacc->w*t;
	if(tmp2 > PI) tmp2 = PI;
	tmp2 = sin(tmp2);
	tmp2 *= pSacc->acc * 10.0;	//10倍
	tmp2 /= pSacc->w;
	//(a*t-tmp2)/w
	tmp3 = pSacc->acc*t*10.0;	//10倍
	tmp3 -= tmp2;
	tmp3 /= pSacc->w;
	//dels = tmp1 + tmp3
	if(!bDec)	dels = tmp1 + tmp3;
	else		dels = tmp1 - tmp3;
	return dels;
}



//取Sacc对应时间段的路程,分为加速度与减速2种情况
//注: t>0 ?t<dtall 
// a0 = 0;
//t 为时刻
//功能: 求t时 Sacc已走的 
// Only SingleAxisReset used 
F32 GetDistance_SaccA(f32 w, f32 t,F32 v0,F32 acc, bool bDec)  //laser  local. Only SingleAxisReset used
{
	F64 tmp1,tmp2,tmp3;
	F64 dels;
	//求距离dels = v0*t + a*(t-sin(wt)/w)/w ;
	tmp1 = v0*t;
	//a*sin(wt)/w
	tmp2 = w*t;
	tmp2 = sin(tmp2);
	tmp2 *= acc * 10.0;	//10倍
	tmp2 /= w;
	//(a*t-tmp2)/w
	tmp3 = acc*t*10.0;	//10倍
	tmp3 -= tmp2;
	tmp3 /= w;
	//dels = tmp1 + tmp3
	if(!bDec)	dels = tmp1 + tmp3;
	else		dels = tmp1 - tmp3;
	return dels;
}
//取Sacc对   速度,分为加速度与减速2种 
//注: t>0 且 t<dtall(全程间)，超 
// a0 = 0;
//t 为时刻
//功能: 求t刻的Sacc 
// Only SingleAxisReset used
F32 GetVelocity_SaccA(F64 w, F64 t,F64 v0,F64 acc, bool bDec) //laser local.  Only SingleAxisReset used
{
	F64 tmp1,tmp2;
	F64 vt;
	//---求速度 Mvt--------------
	//vt = v0 + a*(1-cos(wt))/w
	tmp1 =v0;
	//a*(1-cos(wt))/w
	tmp2 = w*t;
	tmp2 = cos(tmp2);
	tmp2 = 1.0-tmp2;
	tmp2 *= acc * 10.0;	//10倍
	tmp2 /= w;
	//vt = tmp1 +tmp2;
	if(!bDec) vt  = tmp1 + tmp2;
	else	  vt  = tmp1 - tmp2;
	return  vt;
}


//取Sacc对  ,分为加速度与减速2种榭?
//注: t>0 且 t<SACC_T(全程时间)，>SACC_T 灰庖澹祷氐闹党龃
// a0 = 0;
//式 4 , 已验证
//求0-t时刻的速度(0<t<SACC_T)
F32 GetVelocity_Sacc(struct SaccProfile *pSacc,F64 t,bool bDec) //laser  local.
{
	F64 tmp1,tmp2;
	F64 vt;

	if(t >= pSacc->Sacc_T) return pSacc->vt;
	//---度 Mvt--------------
	//vt = v0 + a*(1-cos(wt))/w
	tmp1 = pSacc->v0;
	//a*(1-cos(wt))/w
	tmp2 = pSacc->w*t;
	tmp2 = cos(tmp2);
	tmp2 = 1.0-tmp2;
	tmp2 *= pSacc->acc * 10.0;	//10?
	tmp2 /= pSacc->w;
	//vt = tmp1 +tmp2;
	if(!bDec) vt  = tmp1 + tmp2;
	else	  vt  = tmp1 - tmp2;
	return  vt;
}

F32 GetDistance_ByTx(const struct SaccProfile *pSacc,F64 t,bool bDec,int bSacc) //laser  local. sacc.v0,sacc.acc,sacc.w. t 时刻点的 路程点。  acc,v0,t,bDec
{ 
	F32 sx;
	//Saccprofile sacc;
	//sacc = *pSacc;
	if(bSacc)	sx = GetDistance_Sacc(pSacc,t); // sacc.v0,sacc.acc,sacc.w
	else		sx = GetSx_Tacc(pSacc->acc,pSacc->v0,t,bDec);  // sacc.v0,sacc.acc
	return sx;
}


F32 GetVelocity_ByTx(struct SaccProfile *pSacc,F64 t,bool bDec,int bSacc) //local.  t 时刻点的 速度 
{
	F32 vx;
	if(bSacc) 	vx = GetVelocity_Sacc(pSacc,t,bDec);//local.
	else		vx = GetVx_Tacc(pSacc->acc,pSacc->v0,t,bDec);
	return vx;
}


//计算刀方向
//当dx,dy全为0时,返回出错
//dx,dy对  
//返回弧度 0 ~ 2pi
f32 GetCutDirectionA(F32 dx,F32 dy,F32 *pSxy) //返回弧度 0 ~ 2pi
{
	//求方向
	float s;
	float sina,cosa;
	F32 angle;
	//F32 Dta=0.0f;
	
	s=(float)dx*dx +(float)dy*dy;
	if(s<1.0)		//
	{
		printf("dx=dy=0,Calculate angle error!");
		return 0.0;		//出错返回0
	}
	s = (float)sqrt(s);
	if(pSxy)	*pSxy = s;
	sina = dy/s;
	cosa = dx/s;
	
	//求角度
	if(fabs(sina)<0.707)  //以sin求 , cosa 不可能为0
	{
		angle = (F32)asin(sina); // -PI/2 ~ PI/2
		if(cosa > 0)
		{
			if(sina < 0) angle += (2.0*PI);	 //4相象		
		}
		else
		{
			angle = PI - angle;		// 2,3 象 限
		}

	}
	else		//cos求  , sina 不可能为 0
	{
		angle = (F32)acos(cosa); // 0 ~ 180
		if(sina<0)	// 在 180 ~ 360 间		
		{
			angle=(2.0*PI-angle);
		}
	}
	return angle;
}

//计算刀方向
//当dx,dy全为0时,返回 
//dx,dy为
//
F32 GetCutDirection(F32 dx,F32 dy) //返回z轴座标值
{
	//求方向
	F32 angle;
	F32 arcz;

	angle = GetCutDirectionA(dx,dy,&arcz);	// 弧度 
	arcz = angle * (f32)zRotate/(2.0f*PI); //化为脉冲
	return arcz;
}


//∠笙拮
//x0,y0,不能同时为
void GetXianPoint(F32 x0,F32 y0,bool bPos,F32 r,F32 *px, F32 *py)
{
	if(bPos) //正方向
	{
		if(x0 > 0)
		{
			if(y0 >= 0) { *px = 0, *py = r;  }
			else		{ *px = r, *py = 0;  }
		}
		else if(x0 == 0)
		{
			if(y0 > 0)  { *px = -r, *py = 0;  }
			else		{ *px = r, *py = 0;  }			
		}
		else
		{
			if(y0 > 0) { *px = -r, *py = 0;  }
			else		{ *px = 0 , *py = -r;  }
		}
		
	}
	else //负方向
	{
		if(x0 > 0)
		{
			if(y0 > 0) { *px = r, *py = 0;  }
			else		{ *px = 0, *py = -r;  }
		}
		else if(x0 == 0)
		{
			if(y0 > 0)  { *px = r, *py = 0;  }
			else		{ *px = -r, *py = 0;  }			
		}
		else
		{
			if(y0 >= 0) { *px = 0, *py = r;  }
			else	   { *px = -r , *py = 0;  }
		}
	}
}

//同象判断
bool IsSameXian(F32 x0,F32 y0,F32 xe,F32 ye)
{
	float tmp1,tmp2;
	tmp1 = (f32)x0 * (f32)xe;
	tmp2 = (f32)y0 * (f32)ye;
	if(tmp1 <0.0 || tmp2 <0.0)			return FANXIANG;	//-1;	//不同象
	else if(tmp1 == 0 && tmp2 == 0)	return NODECIDE;	//不能判断
	else							return TONGXIANG;	//同象
}



//计  (first: change angle0,anglet =(0 ~ 2PI),then anglet-angle0
F32 GetdAngle(F32 angle0,F32 anglet,bool bPos)
{
	F32 angle;
	angle = anglet - angle0;
	return angle;

}

f32 GetArcs(f32 r,f32 angle0,f32 anglet)	//求取不
{
	f32 angle;
	f32 arcs;

	angle = anglet - angle0;

	arcs = r * angle;
	arcs = fabs(arcs);
	return arcs;
}


//----------------------运动检测----------------------------------

#define MAXCOMPENSATE  10  //
#define COMPENSATEGATE 5   //启动补偿的门槛值


extern OS_FLAG_GRP *Sem_Flg;
//extern void DELAY_US_Queue(unsigned long us); // 等队列 空的延迟

bool WaitQueueEmpty_A(U32 waittime)
{
   	int count;
	int cnt=waittime/3000+1;

	for(count=0;count<cnt;count++)
	{
	   if(GetQueueLength()) 
	   {
		   OSTimeDly(1);	//DELAY_US_Queue(2000); //2ms, 无边走边裁 向 队列 加入W移动指令的动作
	   }
		else {
			//if(bPN_WMove && IsManbiteWithMove() && !bWriteFpga ) 	DLineMove6_W(0.010);  //10ms W 过窗，防止断流
			return 1;
		}
	}
	return 0;
}

bool WaitMotionIdle(U32 waittime) // 等运动 空闲
{
	int nRet;
	nRet = WaitQueueEmpty_A(waittime);
	//if(!bMotionIdle35ms)
		DELAY_US(35000);	// 35ms
	return nRet;
}

bool WaitQueueEmpty(U32 waittime)
{
	return WaitQueueEmpty_A(waittime);
}





//--------高度复位程序----------------
//extern F32 FetchMaoshuaFactor(int milltype);	// 根据 型号 取 铣刀 步长 因子

int DblHighReset_A(int bUp)	//  第 2 高度 复位 伺  服 方 式 复 位 当 前 机 头
{
	return SUCCEED;
}

//clear motor error and svon------------
bool SetRes(int nMotornumber,int bOn)  // 清除驱动错误用
{
	int iRet;
	switch(nMotornumber)
	{
		case 1:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES1 = bOn;
			break;
		case 2:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES2 = bOn;
			break;
		case 3:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES3 = bOn;
			break;
		case 4:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES4 = bOn;
			break;
		case 5:
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES5 = bOn;
			break;
		case 6:
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES6 = bOn;
			break;
		case ALLMOTOR:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES1 = bOn;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES2 = bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES3 = bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES4 = bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES5 = bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES6 = bOn;
			break;
		default: return TRUE;
	}
	iRet = Write4IOCtrlToFPGA(); //直接写入
	return iRet;
}

//clear motor error and svon------------
bool ClrMotorErrorAndSvon(int nMotornumber)
{
	int iRet;
	iRet = 0;

	iRet = SetSvon(nMotornumber,0);
	if(iRet != TRUE)	return iRet;
	DELAY_US(100000);
	iRet = SetRes(nMotornumber,1);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(300000);	//300ms
	iRet = SetRes(nMotornumber,0);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(100000);	//100ms
	iRet = SetSvon(nMotornumber,1);
	DELAY_US(20000);	//20ms

	return iRet;
}

bool ClearHeadMotorError(void)
{	
	//清 机头 旋转 报警 
	if((MachineModel == SC_MACHINE) || (MachineModel == SC_TMACHINE) || (MachineModel == GLK_MACHINE))
	{
		ClrMotorErrorAndSvon(AxisZ);
		bZreset = FALSE;
	}
	else //  EK ,BK,SK,TK, BKM  
	{
		ClrMotorErrorAndSvon(AxisZ);
		ClrMotorErrorAndSvon(AxisU);
		//if(MachineHeadModel == DELTAMOTOR2 || (MachineHeadModel>33 && MachineHeadModel <= 40 )) // Delta2 and PPT (不含PPT1)
		{
			ClrMotorErrorAndSvon(AxisV);
			ClrMotorErrorAndSvon(AxisW);
		}
		bZreset = FALSE;
		bUreset = FALSE;
	}
	Absu = 0;		//防抬刀 过载 
	return TRUE;

}

// PrincipalSweepDown_A
//#warn "PrincipalSweepDown_A 未完成"
int Sweep_ta_Down(I32 absU,I32 absZ,F32 vmax,F32 acc)	// 主轴下 降 力矩检测 , 只有 3 
{
	return SUCCEED;
}


//#warn "调用该函数前,需确认是双高度铣刀"
int DblHighReset()	//  第 2 高度 复位 伺  服 方 式 复 位 当 前 机 头 
{
	int nRet;
	U32 Absz_bak = Absz;
	Absu2 = 0L;
	nRet = DblHighReset_A(1); //第 2 高度, 原点复位, 以上升的方式检测 
	Absz = Absz_bak;
	Absu2 = 0L;
	return nRet;
	
}

void	SaveU16ToExpandPara(unsigned int source,unsigned int *pTarg)	// 将 deep 值保存 到 2 个 eeprom 中
{
	pTarg[0] = ((source>>8) & 0x0FF);	// 高 8 位 
	pTarg[1] = ((source>>0) & 0x0FF);	// 低 8 位 
}

extern int	U8toInt16(U16 xx);



int SvCurrentHighReset()	//  伺  服 方 式 复 位 当 前 机 ?
{
	return SUCCEED;
}



//-----------机头复 位 -------------

//含机头有无检测+机头切换动作 无机型判断,所以只是  BK,SK,TK,MANUALMODEL 
int BladeHighReset(int manualsocketno)  // 切换 到 刀 具, 对应 CutterServer 的 刀具 ,根 据 机 头 型 号 复 位 , 
{  // 一个主机头 , 只能有一种复位 , 直接采用 0 子 座 
	int headmodel;
	I32 zCom,hCom; // 此 处 化 量 zCom,hCom 无 用 .
	int mainsocketno;
	int nRet = SUCCEED;

	//---------------------------------------
	if(manualsocketno > BladeMaxno-1)	return SUCCEED;	// 无此 刀 
	mainsocketno =  ManualSocketIndex[manualsocketno].mainindex;
	headmodel = SocketHead(mainsocketno);
	if(headmodel == NOHEAD) return SUCCEED;	//无机头则不复位 

	//  切换 到 刀 具, 对应 CutterServer 的 刀具 
	ChangeBladeTo(manualsocketno,&zCom,&hCom); // 切换, 得 zCom 的 z变化值,hCom 切换后 u变化值
		//NOHEAD
		//MAXONHEAD	
		//DELTAHEAD	
		//PPTHEAD		
		//STEPHEAD	
		//SCTHEAD		
		//EKHEAD		
		//GLKHEAD		
	if(headmodel == MAXONHEAD ||
	   headmodel == DELTAHEAD ||
	   headmodel == DBLHMILLHEAD ||
	   headmodel == DELTAMILLHEAD ||
	   headmodel == PTMHEAD		||
	   headmodel == ZRESETHEAD
	   ) // delta or maxon
		nRet = SvCurrentHighReset(); // 只对已   铣刀 只复位高度 
	else // PPTHEAD,PTMSHEAD,MAM_DHEAD 及 SCT 
	{
		nRet = -1;	 // 表示 不需要复位 
		Absu = hCom; // 补偿高度值 H  ,需验证
	}
	Absz = zCom; // 补偿 Z 座标 
	
	return nRet;
}

//extern void Bak_LastPausPoint(void);
//extern F32  GetGlobalPenVel(void);	 // 取全局抬落刀速度 -
extern 	F32 GetHighAcc(int BladeIndex); // 取高度铀俣?pps
//extern void Resum_LastPausPoint(void);

int BladeOnlyChange(int manualsocketno)  //只有 机头切换动作, BK,SK,TK,MANUALMODEL 
{
	I32 zCom,hCom; // 此 处 变 化 量 zCom,hCom 无 用 .
	ChangeBladeTo(manualsocketno,&zCom,&hCom); // 切换, 得 zCom ?z变化值,hCom 切换后 u变化值
	Absz = zCom; // 补偿Z 值 R ,需验证
	Absu = hCom; // 补偿 H 座标 
	return SUCCEED;
}

//--------------------------------

int AllHighReset()  //上电复位, 所有高度电复?
{
	int nRet,nRetx[10] ;
	int currentmanualsocket1,currentmanualsocket2;
	int bladecnt,i,j,mainsocket,lastmainsocket,lastcurrentsocket;

	//---------------------------
	Head1dth = 0l;
	Head2dth = 0l;
	Head3dth = 0l;


	nRet = SUCCEED;

	//-----SocketToManualIndex 找不到时, 返回 BladeMaxno 值 ----------
	lastcurrentsocket = CurrentSocketNo;
	currentmanualsocket1 = SocketToManualIndex(CurrentSocketNo,0);  // 刀座号转换为 对应 CutterServer 的 刀具 
	currentmanualsocket2 = SocketToManualIndex(CurrentSocketNo,1);  // 刀座转换为 杂?CutterServer 的 毒?
	//---------高 度 复 位 ,BKM3,SC,SCT,GLK 3 机 无高度 -----------------
	bladecnt = BladeMaxno-3;	// 刀 具 数 
	if(bladecnt < 0) bladecnt = 0;
	if(bladecnt == 0)			 return SUCCEED;	// 无 配置 刀具 则返回 
	switch(MachineModel)
	{
		case SC_MACHINE:
		case SC_TMACHINE:	// 无高度 
		case GLK_MACHINE:	// GLK 无高度
		case PK2_MACHINE:	// 无高度 
			break;
		//----------机头可配没?---根据机头复位-高度复位只一种 ---
		case BK_MACHINE:
		case BKM_MACHINE:
			if(BKM3_MACHINE)	break; // BKM3 无 度  
		case SK_MACHINE:
		case TK_MACHINE: 
			if(GetMainSocketCnt() == 0)  return SUCCEED;    // 无 设置 机座 // 刀 座 数 , 非 刀 具 数 
			//-----清高度警报 ,并锁住 ---------
			if(GetAxisZAlarm(selectIO)) 	ClrMotorErrorAndSvon(AxisZ);  //Z 电机 , 第 2 高度 电机 (双高度机头)
			ClrMotorErrorAndSvon(AxisU);  //U 电机 
			ClrMotorErrorAndSvon(AxisW);  //W 电机
			//------------------------
			 // 需要将高度电机上抬 
			lastmainsocket = 100;  // 表?第 一 次一 需要 复?
			j = 0;
			for(i=0;i<bladecnt;i++) // 每 把 刀具 复位 
			{
				mainsocket = ManualSocketIndex[i].mainindex;
				if(lastcurrentsocket != mainsocket && lastmainsocket != mainsocket)	// 一主刀座, 只复位一次高度 
				{
					nRet = BladeHighReset(i);
					if(nRet == -1)  { nRet = SUCCEED; }		// 表示 该刀具 无高度 
					else 			{ lastmainsocket = mainsocket; nRetx[j++] = nRet; } // 表示 已复位 
					SaveResetAbszuCoor(); //Clear Absz, Absu, 保存 z,h 的0位钪 ,保证下次复位补偿时正确
					DELAY_US(50000);
				}
			}

			//------- 提高 当前 主刀座 ---------------
			nRet = -1;
			if(currentmanualsocket1 < bladecnt) 
			{
				nRet = BladeHighReset(currentmanualsocket1); // 复位 不存在 的刀 会自动 返回 SUCCEED 
				SaveResetAbszuCoor(); //Clear Absz, Absu, 保 存 z,h 的0位偏差值  ,保证下次复位补偿时正确 
			}
			if(nRet == -1)	// 无动作 , 则 复位 座上的 从 刀具 
			{
				nRet = BladeHighReset(currentmanualsocket2); // 复位 不存在 的刀 会自动 返回 SUCCEED 
				SaveResetAbszuCoor(); //Clear Absz, Absu, 保 存 z,h 的0位偏差值  ,保证下次复位补偿时正确 
				if(nRet == -1) nRet = SUCCEED;
			}
			//-----------------------------------------

			if(nRet == SUCCEED)
			{
				for(i = 0;i<j;i++)
				{
					if(nRetx[i] != SUCCEED) { nRet = nRetx[i]; break; }
				}
			}
			break;
		default:
			break;

	}
	return nRet;
}
//----------机头旋转复 位 -----------
// 复 位 z,u 必须到0   
int BladeRotateReset(int manualsocketno)  // 有铣刀检测, 但无方向检测,  含机头有无检测+切换动? 非谢欢? BK,SK,TK,MANUALMODEL 旋转 复位 
{
	int headmodel,mainsocket,subindex,bladeindex,bladeno;
	I32 zCom,hCom; // 此 处 变 化 量 zCom,hCom 无 用 .
	int nRet ;

	//-------------------------------------------------------
	nRet = SUCCEED;
	mainsocket = ManualSocketIndex[manualsocketno].mainindex;
	subindex  = ManualSocketIndex[manualsocketno].subindex;

	headmodel = SocketHead(mainsocket);
	if(headmodel == NOHEAD ) return SUCCEED;
	ChangeBladeTo(manualsocketno,&zCom,&hCom); // 切换, 得 zCom 的 z变化值,hCom 切换后 u变化值
	bladeindex = m_Para.DesignPara.Socket_Info[mainsocket].BladeIndex[subindex];
	if(bladeindex > MAXBLADEINDEX)	{ printf("\n blade para error!"); bladeindex = MAXBLADEINDEX;}
	//  铣刀 不需要 旋转复位  
	bladeno = m_Para.DesignPara.Blade_Info[bladeindex].BladeNum;
	if(bladeno != MILLING  &&
	   bladeno != MILLING1 &&
	   bladeno != MILLING2 &&
	   bladeno != MILLING3 )  //  铣刀 不需要 旋转复位  
	{
		nRet = CurrentCutRotateReset(); //有 PPTHEAD,PTMHEAD,PTMSHEAD,MAM_DHEAD,MAXONMILL, DELTAMILL 判断 , 位
										//CurrentCutRotateReset 无 Z 偏移位置, 其实 该函数会复位 MAM_DHEAD, MAXONMILL, DELTAMILL 
		Absu = hCom; // 补偿 H 座标 
	}
	return nRet;
}

int BladeRotateResetA(int manualsocketno)  // 无方向  socketno 只是刀座, 
{ // 在 BladeRotateReset 基 础 上 使 用  
	int nRet;
	nRet = BladeRotateReset(manualsocketno);  // 当 机头是 DBLHMILLHEAD || DELTAMILLHEAD 时 不需要复位 
	SaveResetAbszuCoor(); //Clear Absz, Absu, 保存 z,h 的0位  ,保证下次复位补偿时正确
	DELAY_US(50000); // 50ms
	return nRet;
}


int AllRotate_No_High_Reset()  //含 SC,SCT,EK,BK,SK,TK 所 有机型, 无机放卸,  根据机型  复位所有旋转电机 // 
{
	int nRet,nRetx[10] ;
	int bladesocket,bladecnt;
	int bDir,currentmanualsocket1,currentmanualsocket2;
	int mainsocket,i,j,lastmainsocket,lastcurrentsocket;

	//---------------------------
	Head1dtz = 0l;
	Head2dtz = 0l;
	Head3dtz = 0l;
	nRet = SUCCEED;

	//---------同 步 CurrentSocketNo -------------
	LockSelectHead(CurrentSocketNo,50);	//同步到当前刀具上

	//-----SocketToManualIndex 找不到时, 返回 BladeMaxno 值 ----------
	lastcurrentsocket = CurrentSocketNo;
	currentmanualsocket1 = SocketToManualIndex(CurrentSocketNo,0);  // 刀座号转换为 对应 CutterServer 的 刀具 
	currentmanualsocket2 = SocketToManualIndex(CurrentSocketNo,1);  // 刀座号转换为 对应 CutterServer 的 刀具 
	bladecnt 	= BladeMaxno-3;	// 刀 具 数 
	if(bladecnt < 0) bladecnt = 0;
	if(bladecnt == 0)			 { printf("\n No blades! ");	return SUCCEED;}	//  表 示 出 错  
	//---------旋 转 方 式-----------------
	switch(MachineModel)
	{
		case GLK_MACHINE:	// 多 
		case SC_MACHINE:
		case SC_TMACHINE:	//
			if(GetMainSocketCnt() == 0)  { 	return SUCCEED;} // 无 设置 机座 表示 出错 
			LockSelectHead(0,100);	//选第一个机头 //   ,自动同步运动
			//-----Z轴复位---SC一定转------
			printf("\n SC Reset");
			if((nRet = SCRotateReset()) != SUCCEED)  // 刀 座 方 向 只 在 socket0 上, 并 复 位 后 直 接 转 到 位 
				printf("\n Fail!");
			else
				printf("\n Succeed");
			break;
		//----------机头可配置机型----根据机头复位-高度复位只一种 ---
		case PK2_MACHINE:
			if(!IsThereHead()) break;	// 无机头, 返回 成功 
			//-----清旋转警报 ,并锁住 --BladeRotateResetA 当 为 MAXONMILL 或 DELTAMILL时会  -------
			if(GetAxisZAlarm(0))	ClrMotorErrorAndSvon(AxisZ);  //铣刀无方向 z 电机 
			ClrMotorErrorAndSvon(AxisV);  //v 电机
			for(i=0;i<4;i++) // 每 把 刀具 复位 
			{
				mainsocket = ManualSocketIndex[i].mainindex;
				if(m_Para.DesignPara.Socket_Info[i].CtrModel == 119 || m_Para.DesignPara.Socket_Info[i].CtrModel == 102) // io0,io3 图文刀控制, 无旋转 
				{	continue;}
				bDir = GetSocketbDir(mainsocket); // 铣刀座无方向,  取 ?座 方向, 复刀座 只要一个有 则全? 
				if(!bDir)	continue;
				nRet = BladeRotateResetA(i); // 有存座标与等待, 保存 z,h 的0位偏差值  ,保证下次复位补偿时正确
				break;	// PK2 旋转 只复位一次 
			}
			break;
		case BK_MACHINE:
		case SK_MACHINE:
		case TK_MACHINE:
			if(GetMainSocketCnt() == 0)  return SUCCEED;    // 无设置  机座 
		case BKM_MACHINE:
			//-----清旋转警报 ,并锁住 --BladeRotateResetA 当 为 MAXONMILL 或 DELTAMILL时会  -------
			if(GetAxisZAlarm(0))	ClrMotorErrorAndSvon(AxisZ);  //铣刀无方向 z 电机 
			ClrMotorErrorAndSvon(AxisV);  //v 电机
			//---------------------------
			if(SocketHead(0) == MAXONHEAD) //  MAXON HEAD , 只需复位当前机头 
			{
				i=0;j=0;nRetx[0]=0;
				bladesocket = GetManualSocketByIOvalue(selectIO);	// 根据 当前 IO 值  找到 对应的 manualsocketno
				mainsocket = ManualSocketIndex[bladesocket].mainindex ; // 当前 IO 值 的主刀座 , 可能不唯一, 但 MaxOn 唯?
				bDir = GetSocketbDir(mainsocket); 
				if(bDir)	// 有方向
				{
					nRet = BladeRotateResetA(bladesocket); // 存 z,h 的0位偏差值  ,保证下次复位补偿时正确
				}
			}
			else  // 非 MAXON  , BKM3 时 只有 0 机头, 1,2,3设 
			{
				if(GetMainSocketCnt() == 0)  return SUCCEED;    // 无 设置  // 刀 座 数 , 非 刀 具 ?
				lastmainsocket = 100;  //  次定 需要 复位 
				j = 0;
				for(i=0;i<bladecnt;i++) // 每 把 刀具 复位 
				{
					mainsocket = ManualSocketIndex[i].mainindex;
					if(lastcurrentsocket != mainsocket && lastmainsocket != mainsocket)	// 一主刀座, 只复位一次叨?
					{
						bDir = GetSocketbDir(mainsocket); // 铣刀座无方向,  取 ?座 方向, 复刀座 只要一个有 则全? 
						if(bDir)	// 有方向  , 则电机 复位 , 对图文刀 有问题 
						{
							nRet = BladeRotateResetA(i); // 有存座标与等待, 保存 z,h 的0位偏差值  ,保证下次复位补偿时正确
							lastmainsocket = mainsocket; 
							nRetx[j++] = nRet; 
						}
					}
				}
				//------- 旋转 复位 当前 主刀座 ---------------
				nRet = -1;
				if(currentmanualsocket1 < bladecnt) 
				{
					mainsocket = ManualSocketIndex[currentmanualsocket1].mainindex;	
					bDir = GetSocketbDir(mainsocket); // 铣刀座薹较?
					if(!bDir)	nRet = BladeOnlyChange(currentmanualsocket1); //切换后的座标补偿 在Absz,Absu中, 只切换桓次
					else		nRet = BladeRotateReset(currentmanualsocket1);
				}
				if(nRet == -1)	// 无动作 , 则 复位 座上的 从 刀具 
				{
					mainsocket = ManualSocketIndex[currentmanualsocket2].mainindex;	
					bDir = GetSocketbDir(mainsocket); // 铣刀座无方向,
					if(!bDir)	nRet = BladeOnlyChange(currentmanualsocket2); //切换后的座标补偿 在Absz,Absu中, 只切换不复位 
					else		nRet = BladeRotateReset(currentmanualsocket2);
				}
				SaveResetAbszuCoor(); //Clear Absz, Absu, 保存 z,h 的0位偏差值  ,保证下次复位补偿饼确
			}

			//-----------------------------------------
			if(nRet == SUCCEED  && SocketHead(0) != MAXONHEAD)
			{
				for(i = 0;i<j;i++)
				{
					if(nRetx[i] != SUCCEED) { nRet = nRetx[i]; break; }
				}
			}

			break;
		default:
			break;
	}
	return nRet;
}

//------------------------------

int PowerUpHighReset(void)	// 上电高度复位 
{
	return SUCCEED;
	
//	int bEnHeadAlaramCheck_bak = bEnHeadAlaramCheck; // 启动 机 头 警 报 检 测
//	int nRet;
//
//	bEnHeadAlaramCheck = 1; // 启动 机 头 警 报 检 测
//	nRet = AllHighReset();
//	bEnHeadAlaramCheck = bEnHeadAlaramCheck_bak;
//	WaitMotionIdle(2000000);	// 等运动 结束 WaitQueueEmpty(1000000);	//等队列空
//	if(!IsThereHead())  { printf(" No Head,HReset Ignor!");	return SUCCEED;}
//	return nRet;
}

void CheckPPTHeadandSetZAlarm()  // 设置 PPT 是 否检测  Z 报警
{
	int i;
	int bDir;
	for (i=0;i<3;i++)
	{
		if(SocketHead(i) == PPTHEAD) // PPT 机头 由 刀具方向 定 是否 旋转
		{
			bDir = GetSocketbDir(i);
			if(!bDir){
				if(i == 0)	{bEnAlarmZ = 0; }	//旋转 报警
				if(i == 1) 	{bEnAlarmV = 0; }
				if(i == 2)	{bEnInp3   = 0; }
			}
		}
	}
}

int PowerUpRotateReset(void)  //SC,SCT,EK,BK,SK,TK  上电旋转复位 
{
	return SUCCEED;

//	int nRet;
//	int bEnHeadAlaramCheck_bak = bEnHeadAlaramCheck; // 启动 机 头 警 报 检 测
//
//	CheckPPTHeadandSetZAlarm();  // 设置 PPT 是 否检测  Z 报警
//	bEnHeadAlaramCheck = 1; // 启动 机 头 警 报 检 测
//	nRet = AllRotate_No_High_Reset();
//	bEnHeadAlaramCheck = bEnHeadAlaramCheck_bak;
//	WaitMotionIdle(2000000);	// 等运动 结束 WaitQueueEmpty(1000000);    //等队列空
//	if(!IsThereHead())  { printf(" No Head,RReset Ignor!");	return SUCCEED;}
//	return nRet;
}
// 功能 性 或手动 强制复位当前机头 
//  复位 HeadGroupValue  机头高度, 可 能 CurrentSocket可能不一? 
int HighReset_A(int _mmStep)  //无切换动作   有, 下 0.75mm , SC,SCT 无 高度 
{    
	int nRet;
	int sockehead;

	//-----------sc sc_t 无度 --------------
	nRet = SUCCEED;
	sockehead = SocketHead(HeadGroupValue);
	switch(MachineModel)  // SC,SCT,EK 一定有机型 
	{
		case SC_MACHINE:
		case SC_TMACHINE:	// 无 高度 
		case GLK_MACHINE: 	// 多裁 
		case PK2_MACHINE:	// 无高度 
			break;
		//----------机头可 配置---根据机头复位-高度复恢灰恢?---
		//-----只对 MAXONHEAD,DELTAHEAD DELTAMILLHEAD 机头高度复位----------
		// 只对 已锁定的机头复位 
		case BK_MACHINE:
		case BKM_MACHINE:
			if(BKM3_MACHINE) break;	// BKM3 无高度 
		case SK_MACHINE:
		case TK_MACHINE:
//		case MANUALMODEL_MACHINE:
			if(GetMainSocketCnt() == 0)  return SUCCEED;    // 无设置  机座 
			//----- 清 高 度 警 报 , 并  ?---------
			if(sockehead == MAXONHEAD)	// || sockehead == MAXONMILLHEAD  // Maxon 机头 
				ClrMotorErrorAndSvon(AxisU);   // 清除 U 警报 , 开svon 
			if(sockehead == MAXONHEAD || sockehead == DELTAHEAD || sockehead == DBLHMILLHEAD || sockehead == DELTAMILLHEAD || sockehead == ZRESETHEAD) // delta or maxon
				nRet = SvCurrentHighReset(); // 复位叨? 伺 服 方 式 复 位 当 前  头 			
			while(nRet != SUCCEED)
			{	// 多 次  
				if(dspstatus != DSPCUTTING)  break;	// 非切割则不再复位 
				if(!IsThereHead()) break;	//有 sc,sct 
				DELAY_US(200000);	//0.2S
				if(sockehead == MAXONHEAD) // || sockehead == MAXONMILLHEAD  //
					ClrMotorErrorAndSvon(AxisU);  // 清除 U 警报 , 开svon 
				if(sockehead == MAXONHEAD || sockehead == DELTAHEAD || sockehead == DBLHMILLHEAD || sockehead == DELTAMILLHEAD || sockehead == ZRESETHEAD) // delta or maxon
					nRet = SvCurrentHighReset(); // 复位高度, 伺 服 方 式 复 位 当 前 机 头 			
				break;
			}

			break;
		default:
			break;

	}
	if(!IsThereHead())  { printf(" No Head,HReset Ignor!");	return SUCCEED;}
	return nRet;
}

int HighReset(int _mmStep)  //  有, 下 0.75mm , SC,SCT 无 高度 
{
	int nRet,bbk;
	bbk = FunCode;  // 保 存 出错码用 
	FunCode = FUNCHIGHRESET;	// 
	nRet = HighReset_A(_mmStep);

	ErrorChkSave(nRet);
	FunCode = bbk;   // 恢复 / 保存 出砺胗?
	return nRet;
}


int RotateReset_A(void)  //无 Z 偏移位置, 无切换动作, 有机型与有无机头检测
{    
	int nRet;
	int sockehead;


	//-----------sc sc_t 无高度 --------------
	nRet = SUCCEED;
	sockehead = SocketHead(HeadGroupValue);
	switch(MachineModel)
	{
		case SC_MACHINE:
		case SC_TMACHINE:	// 
		//case EK_MACHINE:	// SC,SCT,EK 旋转 
		case GLK_MACHINE:	// 多?
			nRet = SCRotateReset();
			break;
		//----------机头可 配置---根据-高度复位只一种 ---
		case BK_MACHINE:
		case PK2_MACHINE:
		case BKM_MACHINE:
		case SK_MACHINE:
		case TK_MACHINE:
//		case MANUALMODEL_MACHINE:
			if(GetMainSocketCnt() == 0)  return SUCCEED;    //无设置  机座 
			//-----清旋转警报 ,并锁住 ---------
			if(sockehead == MAXONHEAD ) // 
				ClrMotorErrorAndSvon(AxisZ);  
	 		nRet = CurrentCutRotateReset(); //无 Z 偏移位置,
			while(nRet != SUCCEED)
			{	//多次复位
				if(dspstatus != DSPCUTTING)  break;	// 非切割则不再复位 
				if(!IsThereHead()) break;	//有 sc,sct 
				DELAY_US(200000);	//0.2S
				if(sockehead == MAXONHEAD ) // 
					ClrMotorErrorAndSvon(AxisZ);  
	 			nRet = CurrentCutRotateReset(); //无 Z 偏移恢,
				break;
			}
			break;
		default:
			break;
	}
	if(!IsThereHead())  { printf(" No Head,RReset Ignor!");	return SUCCEED;}
	return nRet;

}

int RotateReset(void)  //无 Z 偏移位置, 无切换动作, 有机陀胗形藁芳觳
{
	int nRet,bbk;
	bbk = FunCode;  // 保存 出错码用 
	FunCode = FUNCROTATERESET;	// 
	nRet = RotateReset_A();

	ErrorChkSave(nRet);
	FunCode = bbk;   // 恢复 / 保存 出错码用 
	return nRet;
}


//--------------------------------------------------------------------------
//int scRotate_SCT()  // SCT, GLK z轴慢复位专用
//{
//	int nRet;
//   while(GetMachineOls_real(AxisZ))
//   {
//		if((nRet = GetAlarm()) != SUCCEED) return nRet; //return ALMOREMEGENCY; //return Alarm_Deal();
//		if(SingleAxisMove(AxisZ,-1,200,1) != SUCCEED) goto  queueover  ;//返回　"队列满";
//		DELAY_US(5000); // 5ms ?个 脉 冲
//   }
//	return SUCCEED;
//queueover: //队列满
//	MachineRdy = 0;		//机器未准备好
//	return QUEUEOVER;
//}


// SC SC_T 的 Z轴复位 
//BOOL SCModelRotateReset(F32 MaxVel)
//{
//	F32 vel;
//	int nRet;
//	int i;
//	int cnt;
//	char *str = "\n    SC Reset";
//
//	printf(str);
//	printf("?");
//
//	if((nRet = SingleAxisReset(AxisZ,MaxVel/2,RESETLOWSPEED,1)) != SUCCEED)
//		return nRet;
//	printf(str);
//	printf("retStep 600");
//	vel = 10000;
//	cnt = 20;
//	if(MachineModel == GLK_MACHINE){
//		cnt = 9.0*zRotate/360.0/30.0;
//		//cnt = 3; //0.03/pps   0.1度/pps160*3=480 = 100*0.1 度= 10度
//	}
//	else if(!(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE )) cnt = 40;
//	if(MachineModel == PK2_MACHINE) cnt = 80;	//回退  角度 需大点
//	for(i = 0; i< cnt; i++) { SingleAxisMove(AxisZ,30,vel,1); }  //回退
//	printf(" Second 2");
//	DELAY_US(200000);	//100ms
//	if(MachineModel == SC_TMACHINE)
//	{
//		SingleAxisMove(AxisZ,-210,vel,1);  // 加快复位速度
//		nRet = scRotate_SCT(); // SCT, GLK z崧复位专
//		if(nRet != SUCCEED) return nRet;
//	}
//	else if(MachineModel == GLK_MACHINE) // 多裁
//	{
//		//SingleAxisMove(AxisZ,-150,vel,1);   // 加快次凰俣
//		nRet = scRotate_SCT(); // SCT,GLK  z轴慢复位专用
//		if(nRet != SUCCEED) return nRet;
//	}
//	else  // BK2,BK3,BKL,BK4,TK3,TK3S,TK4S
//	{
//		if((nRet = SingleAxisReset(AxisZ,MaxVel/4,RESETLOWSPEED,0)) != SUCCEED)
//			return nRet;
//	}
//
//	printf(str);
//	printf("SUCCEED");
//	return SUCCEED;
//
//}

//-------多裁的 SKRotateResetA 单裁的 SKRotateReset------------------------------
BOOL SKRotateResetA(void) // dz 偏角 pps
{
	return SUCCEED;
}
//{
//	int nRet;
//
//	WaitMotionIdle(2000000);	// 等运动 结束 WaitQueueEmpty(2000000);	//2s
//	printf("\n   SK_R_reset! ");
//	SKChangeMa((U32)ZRESETACC);    //SET Ma
//	nRet = SK_Z10QuickReset();
//	if(nRet == 0x0a) nRet = ROTATERESETERROR;  //z 复位失败  FAILD
//	WaitMotionIdle(2000000);	// 等运动 结束  WaitQueueEmpty(2000000);
//	ResetMa();	//指
//	if(nRet == SUCCEED)
//	{
//		//bZreset = TRUE;
//		printf("   succeed!");
//	}
//	else    printf("   fail!");
//	return nRet;
//
//}

//----------多裁版 的 SKRotateReset 在 单裁时 不存在 ---------------------------
BOOL SKRotateReset(void)  // 自 动 移 动 机 座 到 偏 角 方 向,  不 ?有 无 方 向, 都 会 复 位  
{// 不能与 CurrentSocketNo, CurrentSubIndex 相 关 联, 否 则 可 能 乱 
	int nRet;
	I32 tmp;

	//-----------------------------


	//------------------------
	nRet = SKRotateResetA(); // 不 管 有 无  向, 都 会 复 位  
	
	//-----方 向, 成 功, 自 动  移 动 机 座 偏 角 方 向 ---------
	if(nRet == SUCCEED)  // 复 位 后 自 动 移 到 到 BladeSocketAngle
	{	
		tmp = FtoINT(m_Para.DesignPara.Socket_Info[HeadGroupValue].BladeSocketAngle); //pps  // 机 座 偏 
		//----------------------------------------
		nRet = TurnDirect(tmp,TACCMODE);	// 旋转 
		DELAY_US(10000);	//  10ms 
		Absz = 0l;	// 原 点 清 0
	}
	//-------485 原点 ---------
	if(bEnSV485Com && nRet == SUCCEED)	
	{
		WaitMotionIdle(2000000);
		DELAY_US(100000);	// 100ms 等待 
		SetModbusZOrg();	// 设置 485 modbus 原点 
	}
	return nRet;

}


//------------------------------------
// SC SC_T 的 Z轴复位 
// SCRotateResetA 实际是 ゲ玫?SCRotateReset
// 此处的 SCRotateReset 包括的多裁的东西 
extern int WaitShaLunOpen(int bPenDown); // 等待 Motor1NSDSP 与 bPenDown 同相。等待 PENDOWN 靠近，PENUP 远离
//-------------------------------------
BOOL SCRotateReset(void)// IsThereSVMotor 自 动 移 动 机 座 到 偏 角 方 向, ?管 有 无 方 向, 都 会 复 位 
{// 不能与 CurrentSocketNo, CurrentSubIndex 相 关 联, 否 则 可 能 乱 
	int nRet;
	I32 tmp;
	int socketmodel;

	//-----------------轮刀 安全检测 -----------
	if(SocketHead(HeadGroupValue) == MAM_DHEAD) return SUCCEED;	// 标记机座 
//	if((m_Para.ExpandPara[149] == GLSC_MODAO ) )  // GLSC 磨刀且  砂轮靠近 刀锋。	// 电机主动磨刀
//	{
//		if(IsMoDaoOnOff(PENDOWN)){
//			GLK_MoDaoOnOff(PENUP); //砂轮 远离
//			if(!WaitShaLunOpen(PENUP)) return SHALUNKAOJINGERROR; //砂轮靠在刀锋上
//		}
//	}
	//------------------------------
	nRet = SCRotateResetA(); // 不  有 无 方 向, 都 会 复 位 

	//---偏转角。 方 向, 成 功 , 移 动 机  旋 转 偏 移 量  ---
	tmp = 0l;
	socketmodel = SocketHead(HeadGroupValue);
	switch(socketmodel ) //根据刀座复位 ,// 复 位 后 自 动 移 到 到 BladeSocketAngle
	{
		case PTMHEAD: // 旋转组件 
		case PPTHEAD: // 冲孔组件 , 取 Socket[HeadGroupValue] 的值  
		case PTMSHEAD: // 无高度 旋转组件, MAM_DHEAD 无复位 
			tmp = FtoINT(m_Para.DesignPara.Socket_Info[HeadGroupValue].BladeSocketAngle); //pps
			break;
		case DBLHMILLHEAD:	// 铣 刀  直 接 设 为 0 
		case DELTAMILLHEAD:
			tmp = 0l;
			break;
		default:	// 只取 socket0 偏移量  // 复 位 后 自 动 移 到 到 BladeSocketAngle
			tmp = FtoINT(m_Para.DesignPara.Socket_Info[0].BladeSocketAngle); //pps
			break;
	}
	//----- 移 动 机 座 偏 角 方 向 ---------
	if(nRet == SUCCEED)  //// 复 位 后 自 动 移 到 到 BladeSocketAngle,  SC 式 只 有 一 个 刀 座, 刀方向由刀夹角控制 
	{	
		//----------------------------------------
		nRet = TurnDirect(tmp,TACCMODE);	// 旋转 
		Absz = 0l;	// 原 点 清 0
	}
	//-------485 原点 ---------
	if(bEnSV485Com && nRet == SUCCEED)	
	{
		WaitMotionIdle(2000000);
		DELAY_US(100000);	// 100ms 等待 
		SetModbusZOrg();	// 设?485 modbus 原点 
	}

	return nRet;
}


int CurrentCutRotateReset(void)  //因为 ChangeBladeTo 后不改变 CurrentSocketNo, 须用 selectIO, 无?Z,  SKRotate,SCRotate 懈次患速壬瓒?  复位当前机头 
{ // 不能与 CurrentSocketNo, CurrentSubIndex 相 关 联, 否 则 可 能 乱 
	int nRet;
	int socketmodel;
	//int bEnbak;

	//--- 关刀智能，清刀智能补偿 -----------
	//bEnbak = bSoftAki_en; // 禁止刀智再 补偿
	//bSoftAki_en = 0;	// 禁止 刀智能
	//ClearZcomPls();		//清空 旋转能补偿

	// 若 CurrentSocketNo != HeadGroupValue 虺错 
	nRet = SUCCEED;
	socketmodel = SocketHead(selectIO);	//(CurrentSocketNo); //因为 ChangeBladeTo 后不改变 CurrentSocketNo, 须用 selectIO 	// 主刀座的型号  (HeadGroupValue);
	switch(socketmodel ) //根据 主 刀座 型号 复位 
	{
		case BYMACHINEHEAD:	// 由机型定
		{
			if(MachineModel == PK2_MACHINE)
			{
				if(m_Para.DesignPara.Socket_Info[selectIO].CtrModel == 119 || m_Para.DesignPara.Socket_Info[selectIO].CtrModel == 102) // io0,io3 图文刀控制, 无旋转 
					break;
				else 
					nRet = SCRotateReset();  // PK2 振动刀复位 
			}else
				nRet = ILLEGALHEADPARA;	// 非法机头参数 
			break;
		}
		//case STEPHEAD:  // 步进电机 //
		case MAM_DHEAD:	// 标记机座无复位 
			break;
		case ZRESETHEAD:
			nRet = SCRotateReset();
			break;
		case MAXONHEAD: // MAXON 电?/
		case DELTAHEAD: // 台锏缁?/
		case PTMHEAD:	// 冲 孔 旋 转 ?件 , 有 高 度
		case PTMSHEAD:  // 冲 孔 旋 转 组 件 , 无 高 度
			nRet = SKRotateReset(); // 不 管 有 无 方 向, 都  复 位  
			break;
		//case EKHEAD:
		case SCTHEAD:
		case GLKHEAD:
			nRet = SCRotateReset();
			break;
		case PPTHEAD: // 冲孔组件 //
			nRet = SCRotateReset();
			break;
		case DBLHMILLHEAD:	// 不需复位
		case DELTAMILLHEAD:
			break;
		case PENHEAD:	// 笔			
		case REDLIGHTHEAD: //红光
		case CAMERAHEAD:  // 摄像头 
			break;	// 不需复位
		default:
			nRet = UNKNOWHEAD;	// 不认识的机头
			break;
	}

	//bSoftAki_en = bEnbak; // 恢复
	return nRet;
}

extern int GetBladebDir(int socketno,int subindex); // 取 刀 方 向
int GetCurrentbDir(void)  // 当 前 刀 座 方 向 
{
	int bDir;
	//----------- 当 前 刀 座 方 向 即 当 前 ?方 向  ---------------------------
	if(CurrentSocketNo < 0) return 0;	//无方向
	if(CurrentSocketNo > 3) return 0;	//无方向

	//BladeIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
	//bDir = m_Para.DesignPara.Blade_Info[BladeIndex].bDir ;
	bDir = GetBladebDir(CurrentSocketNo,CurrentSubIndex);	// 取刀方向
	return bDir;
}

// --- 机头切换误差计---受软件切 --------
void ChangeBladeTo(int manualsocketno,I32 *zCom,I32 *hCom)  //因为 ChangeBladeTo 后不改变 CurrentSocketNo, 须用 selectIO, 只设置 SelectIO , zCom 切换后 z变化值, hCom 切换后 u变化值
{
	I32 z1,z2,z3,z4;
	I32 dz1,dz2;
	I32 h1,h2,h3,h4;
	I32 dh1,dh2;
	I32 x1,x2;
	I32 y1,y2;
	I32 dz3,dh3;
	int mainsocket;

	//-----------SelectIO 的变换,  检 测 机 头 是 否 需 切  ------bEnSV485Com------------
	if(manualsocketno > BladeMaxno-1) 	manualsocketno = BladeMaxno-1; 
	if(manualsocketno < 0)				manualsocketno = 0;
	mainsocket = ManualSocketIndex[manualsocketno].mainindex;
	//subsocket  = ManualSocketIndex[manualsocketno].subindex;
	//groupio = GetHeadGroupValue(mainsocket,subsocket);
	//----------------------------------
	if(mainsocket == HeadGroupValue) {// 已 是 IOValue 或切换 到 非 则返回 
		*zCom = 0l;
		*hCom = 0l;
		return ;
	}
	//------ 主刀座切换 -------
	if(mainsocket >0 && mainsocket <4){
		WaitMotionIdle(2000000);	// 2s 等运动完  成 
		//------- PK2 ----------
		if(MachineModel == PK2_MACHINE)	{// pk2 机头切换 需特殊 
			LockSelectHead(mainsocket,0);	// 有范围判断. 当 iogroup >=4,则不锁定, 50ms  非电机切换则不改变 ,自动同步运动
			DELAY_US(50000);	//50 ms 滤毛刺
			*zCom = 0l;
			*hCom = 0l;
			return ;	
		}
		//-------- 其它 机型 ---------
		if(bEnSV485Com) //启用了 485 通信
		{
			LockSelectHead(mainsocket,0);	// 当 iogroup >=4,则不锁定, 50ms  非电机切换则不改变 ,自动同步运动
			//DELAY_US(50000);	//50 ms 滤毛刺
			*zCom = 100L; // 强制 读 值 
			*hCom = 100L; // 强制 读 值 
			
		}else{
			//WaitZReach(&z1,&z2,&x1,&h1,&h2,&y1,2000);	// 2000ms 等 z ,h , x,y
			//-------切换并取偏码值-----------------
			// 取当前 Z H  ---encoder (Z,U,V,W)
			LockSelectHead(mainsocket,0);	//50ms  非电机切换则不改变 ,自动同步运动
			DELAY_US(50000);	//50ms 滤 毛 刺
			//WaitZReach(&z3,&z4,&x2,&h3,&h4,&y2,300); // 300ms
			//---------
			//dz1 = z3 - z1;
			//dz2 = z4 - z2;
			//dh1 = h3 - h1;
			//dh2 = h4 - h2;
			//dz3  = x2 - x1;	 // z3
			//dh3  = y2 - y1;  // h3
			// 返 回 值 在 zCom, hCom 中
			*zCom = 0 ; //dz1;
			*hCom = 0 ; //dh1;
			CorrectlyAbszuCoor(zCom,0,0,hCom,0,0); //		CorrectlyAbsz(dz1,dz2,dh2);	//(dz1,dz2); //纠 旋转
			// 返 值 在 zCom, hCom 中
		}
	}else{  // 笔座与红光  切换 
		LockSelectHead(mainsocket,0);	// 当 iogroup >=4,则不锁定, 50ms  非电机谢辉蚧改变 ,自动同步运
		DELAY_US(50000);	//50 ms 滤毛刺
		*zCom = 0l;
		*hCom = 0l;
	}
}
//extern void FreshBase_Aki_Start(); // 重新开始计算 Base_Aki
BOOL AllHigh_Rotate_Reset(void)  //自动清除警报 , 不改变鼻暗蹲?
{
	Absu = 0;
	bUreset = TRUE;
	bZreset = TRUE; // 当 SUCCEED 或 UNKNOWHEAD 时 bZreset = 1;
	Absz = 0;
	return  SUCCEED;
}
//{
//	int nRet;
//	F32 dz;
//	//int bEnbak;
//	//---------------------------------
//	ClearHeadMotorError();		//先 清 ?报
//	nRet = SUCCEED;
//	dz = GetCurrentAllAngle();	//非刀座则 dz = 0, PPS	//units: pps
//
//
//	//--------选机头--高度---自动选中第1?-------------------------
//	bUreset = FALSE;
//	nRet = PowerUpHighReset(); // maxon or steps 电 , 清除警报
//	Absu = 0;
//	if(nRet != SUCCEED) 		goto FailOut;
//	bUreset = TRUE;
//	//-------------Z轴次 ----------------
//	bZreset = FALSE;
//	nRet = PowerUpRotateReset();	// SC,SCT,BK,SK,TK 有方向检测
//	if(nRet != SUCCEED && nRet != UNKNOWHEAD)			goto FailOut;
//	bZreset = TRUE; // 当 SUCCEED 或 UNKNOWHEAD 时 bZreset = 1;
//	//-------------移动到当前, BKM , BKM3 会联动 ---------
//	if(nRet == SUCCEED)
//	{
//		RotatePluseTo(dz); // 会 自动 判断 是否有 方向,  转?dz 处 , 因为 铣刀方? 所以 不会转 动
//		Absz = 0;
//	}
//
//FailOut:
//	return nRet;
//}

//----------------------------------------------
F32 Y2mmToPPs(F32 revpps) // Y2 mm to pps
{
	revpps *= 120000; //Head1OffsetScal;	// 化为 pps
	revpps /= 17;
	return revpps;
}

//F32 PPsToY2mm(F32 revy2mm) // pps to mm Y2 
//{
//	revy2mm *= 17;
//	revy2mm /= 120000; //Head1OffsetScal;	// 化为 pps
//	return revy2mm;
//}




//
//
//
//
//
//



//void QiyuStr_send(unsigned char *str)
//{
//	unsigned char *p = str;
//	unsigned char cc;
//
//	while((cc = *p) != 0)
//	{
//		SpiComm_send(&cc);
//		p++;
//	}
//}
//
//#define SOH 1
//#define STX 2
//#define ETX 3
//#define EOT 4


//-----------------crcchk-----------------------------
//字符串的crc值计 
unsigned int strcrc(unsigned char *str)
{
	unsigned int crcx;
	unsigned char *pc=str;
	crcx = 0;
	while(*pc != 0)
	{
		crcx = crc_byte(crcx,*pc);	//crc值
		pc++;
	}
	return (unsigned int)crcx;
}
//--------------------------
//成功则返回1,否则返回0
unsigned char crcchk(unsigned char *str)
{
	unsigned int crc1,crc2;
	unsigned char i;
	unsigned char *pc;
	//------------取crc值-------------
	i = 0;
	do
	{
		if(str[i] == 0)  return 0;	//返回失败
	}
	while(str[i++] != ETX);

	crc2 = 0;
	pc = &str[i];
	for(i=0;i<4;i++)
	{
		if(pc[i] == 0) break;
		crc2 <<= 4;
		if((pc[i] >= '0') && (pc[i] <= '9')) 
		{
			crc2 += (pc[i]- '0');
		}
		else if(pc[i] == 'A')
		{
			crc2 += 0x0a;
		} 
		else if(pc[i] == 'B')
		{
			crc2 += 0x0b;
		} 
		else if(pc[i] == 'C')
		{
			crc2 += 0x0c;
		} 
		else if(pc[i] == 'D')
		{
			crc2 += 0x0d;
		} 
		else if(pc[i] == 'E')
		{
			crc2 += 0x0e;
		} 
		else if(pc[i] == 'F')
		{
			crc2 += 0x0f;
		} 
	}
	//--------------计算CRC值--------------
	*pc = 0;	//去掉crc 
	pc = &str[1];	//去掉SOH, SOH不在CRC中
	crc1 = strcrc((unsigned char *)pc);	

	if(crc1 == crc2)  return 1;	//?
	else			  {	return 0;} //出错


}
//-----------------------------
int CBoardStrToInt(unsigned char *str)  // 将 CBoard 收到的 字符 转换 为 int
{
	int i=0;
	int cd = 0;
	while(str[i++] != 0)
	{
		if(str[i] == STX) { continue; }
		else if(str[i] == ETX) { break; }
		else
		{
			if(str[i] >= '0' && str[i] <= '9')
			{
				cd <<= 4;
				cd += (str[i] - '0');
			}
			else if(str[i] == 'A')
			{
				cd <<= 4;
				cd += 10;
			}
			else if(str[i] == 'B')
			{
				cd <<= 4;
				cd += 11;
			}
			else if(str[i] == 'C')
			{
				cd <<= 4;
				cd += 12;
			}
			else if(str[i] == 'D')
			{
				cd <<= 4;
				cd += 13;
			}
			else if(str[i] == 'E')
			{
				cd <<= 4;
				cd += 14;
			}
			else if(str[i] == 'F')
			{
				cd <<= 4;
				cd += 15;
			}
		}
	}
	return cd;
}

//返回成功与失败
//取数据 
//U16 CBoarddlytime = 10;	//20000; // 20ms
//unsigned int GetCBoardData0(int cmd, unsigned int *data)
//{
//	unsigned char str[16];
//	unsigned char i;
//	unsigned int j;
//
//	ESTOP0;
//	CBoard_Cmd_send(cmd,0); //GetQData
//	OSTimeDly(CBoarddlytime); //DELAY_US(CBoarddlytime);  //等20ms
//	for(i=0;i<16;i++)
//	{
//		str[i] = 0;
//	}
//	//--------head end check------------
//	str[0] = SpiComm_receive();
//	j = 0;
//	while((str[0] != STX))	// && (str[0] != SOH))
//	{
//		j++;
//		if(j > 5)
//		{
//			ssprintf("\n CBoard STX(2):%-2hX",str[0]);
//			return FALSE;
//		}
//		str[0] = SpiComm_receive();
//		OSTimeDly(1);	// 2ms US_DELAY(1000);	//1ms
//	}
//	for(i=1;i<11;i++)
//	{
//		//DELAY_US(100);	//100US
//		str[i] = SpiComm_receive();
//	}
//	str[i] = 0;
//
//	//----------------crc ---------------
//	if(!crcchk(str))
//	{
//	//	ESTOP0;
//		printf("\n\rC Board crc error! ");
//		return FALSE;	//crc失败返回失败
//	}
//	*data = CBoardStrToInt(str);
//	return TRUE;
//}

// 接收结束 , only use in tsk
//int CBoardErrorChk(unsigned char *cx) // 快速 报警检测 
//{
//	char h4bit,l4bit;
//
//	h4bit = ((~((*cx)>>4))&0x0F);
//	l4bit = ((*cx) & 0x0F);
//	if( h4bit == l4bit) 
//	{
//		if(CBoardErrorCode1 == h4bit)
//			CBoardErrorCodeCnt = 0;
//		else
//		{
//			CBoardErrorCodeCnt++;
//			if(CBoardErrorCodeCnt > 2)	//2+1 次
//			{
//				CBoardErrorCode1 = h4bit;	//出错码 
//				if(CBoardErrorCode1 != 0)
//				{
//					//ESTOP0;
//					ssprintf("\n Quickerr:%-2hX",CBoardErrorCode1);
//				}
//				return 1;
//			}
//		}
//	}
//
//	return 0;
//
//}
//



//// 取数 , 最多 10 次 , 最长 20ms
//BOOL GetCBoardData(int cmd, unsigned int *data)
//{
//    unsigned int i,tempqi_yu,j;
//	char *str1 = "\n\rC Comm break,cmd=" ;
//	char str[30];
//  //	int tmp;
//
//	for(i = 0; i< 10; i++)
//	{
//	    if(GetCBoardData0(cmd,&tempqi_yu))
//	    {
//	      *data = tempqi_yu;
//	      return TRUE;
//	    }
//	}
//	//-------出错则显示-----------------
//	tempqi_yu = ((cmd>>4)&0x0F);
//	i = cmd & 0x0f;
//	if(tempqi_yu <= 9)  tempqi_yu += '0';
//	else				tempqi_yu += '7';
//	if(i <= 9)  		i += '0';
//	else				i += '7';
//	j = 0;
//	while(str1[j] != 0)
//		str[j] = str1[j++];
//	str[j++] = tempqi_yu;
//	str[j++] = i;
//	str[j++] = 0;
//	printf(str);
//	//----------------------------------
//	return FALSE;
//}
//

//-------------------------------------------
//int IsCReadCmd(int cmd) // 判断 CBoard 命令 是否是读 或写
//{
//	//-------读---------------------------
//	switch(cmd)		//读命令
//	{
//		case GETMILLINGSPEED1: 	   //读铣刀1速度命令,速度滴猽nsigned ch
//		case GETMILLINGSPEED2: 	   //料车?速度命令,速度值为unsigned ch
//		case GETMILLINGSPEED3: 	   //读铣刀3速度命令,速度值为unsigned ch
//		case GETMCUMILLINGSPEED1:	   //查询muc的铣刀1设置速度
//		case GETMCUMILLINGSPEED2:	   //查询muc的铣刀2设置速度
//		case GETMCUMILLINGSPEED3:	   // muc 的铣刀3设
//		case GETMILLINGSPEED 	:	//查铣刀  速度
//		case GETMCUMILLINGSPEED	:	//取铣刀设置速度
//		case GETAREAWINDINGMINAD:	//取气域最小AD 值 命令 (用于检测范欠耔对)
//		case GETAREAWINDINGMAXAD: 	//取气域最大AD 值 命令
//		case GETCBOARDVERSION:		//取 C 板 软件版本号
//		case GETCBOARDERRMARK:		//取 C 板 出错码 (与态联系,不同
//		case GETCBOARDFUNCTIONCTRL: //取 C 板 功能  (报错?
//		case GETAREAWINDINGTARGETAD: //取气域目标 AD 值
//		case GETQIYUERRMARK:		//取气域出错码
//		case GETQIFAERRMARK:		//取气阀出错码
//		case GETMILLINGERRMARK 	:	//取铣刀出错码
//		case GETWINDVIBRATIONSTATUS: //檎动刀启刺
//		case GetQData:				//取 AD 值
//			return 1;
//		default:	//写命令
//			break;
//	}
//	return 0;
//}

//----------------------------------------------
//sdo : 1 错误, 0 正确
//铣刀命令发送
//最长1s
extern OS_EVENT *CBoard_Box;	// c 板邮箱
//U32 CBoardData = 0;
//BOOL CBoardMoveSend_A(int cmd,UINT *targetPos) //可读
//{
//	unsigned long MSGdata; // 最高8 位 无用, 次高 8 的 bit1 表 读, 低高 8 位 cmd, 低 8 位 数据
//	UINT data ; // = *xdata;
//	//void *pData;
//	int bSucceed;
//	CPU_INT08U os_err;
//	U16 revcmd; // 接收命令
//	int cnt ;
//
//	//------------------------------------------
//	if(targetPos == (UINT *)0) { ESTOP0; data = 0; }
//	else  						data = *targetPos;
//
//	// -----最高 8 位 功能码， 0--C 板,1-- 辅助板通信,  低高 8 位 cmd, 低 8 位 data----
//	//if(data > 0x0FFFF) ESTOP0;
//	MSGdata = cmd;
//	MSGdata <<= 16;
//	MSGdata |= data; // 只取 16 位
//	CBoardData = 0L;
//	os_err = OSMboxPost(CBoard_Box,(void *)MSGdata); // 发出读请求
//	if(os_err != OS_ERR_NONE)	// 出错
//	{
//		OSprintf("\n CSendBox ERR:",os_err);
//		return CBAOARCOMMERROR; //通信故障
//	}
//
//	//--------- 等 写 结果  --------------------
//	OSTimeDly(5);	// 等 10ms
//	cnt = 0;
//	do{
//		cnt++;
//		OSTimeDly(2);	// 等 4ms
//		if(cnt >= 250)  // 超时 250*4 = 1000MS = 1S
//		{
//			printf("\n CRevBox_ERR:TIMER_OVER");
//			return CBAOARCOMMERROR; //通信故障
//		}
//
//	}while(CBoardData == 0L);
//
//	//------- 解读数据 , 有结果 ---------------
//	// 次高 8 位 nRet, 低高 8 位 cmd,   低 8 位 data
//	MSGdata = CBoardData;
//	data = (MSGdata & 0x0FFFF);  // 低 8 位
//	revcmd = ((MSGdata>>16) & 0x0FF); 	// 低高 8 位
//	bSucceed = ((MSGdata>>24) & 0x0FF);  //  次高 8 位
//	if(bSucceed != SUCCEED)	return bSucceed; //通信故障
//	//---- 正确 ----------------------
//	if(revcmd != cmd)	// 不相等 , 出错
//	{
//		ESTOP0;
//		ssprintf("cmdNEQU:0x%hX,0x%hY",cmd,revcmd);
//	}
//	*targetPos = data;
//	return SUCCEED;
//
//}

int bThereAssistantThread = 0;	// 辅助线 程存在标志
int SetAssistantThread(int funno,int normaldata,int low16data)
{
	U32 MSGdata; // 最高8 位 无用, 次高 8 的 bit1 表 读, 低高 8 位 cmd, 低 8 位 数据
	CPU_INT08U os_err;

	if(!bThereAssistantThread)	return SUCCEED;	// 辅助线程不存在则 直接退出
	MSGdata = funno;	// 启动/停止 FZ1板收料 功能码, 高高 8 位为 功能码
	MSGdata <<= 8;
	MSGdata |= (normaldata & 0x0FF);
	MSGdata <<= 16;
	MSGdata |= low16data; // 只取 16 位
	os_err = OSMboxPost(CBoard_Box,(void *)MSGdata); // 发出读请求
	if(os_err != OS_ERR_NONE && os_err != OS_ERR_MBOX_FULL)	// 出错
	{
		ESTOP0;
		OSprintf("\n CSendBox ERR:",os_err);
		return CBAOARCOMMERROR; //通信故障
	}
	return SUCCEED;

}

int StoporOnFZ1motor_ByAssistant(int bOn)	//不堵塞 线程， 辅助线程 关闭 收料 电机，bPN_WMove = 0;	// 清除 边走边裁 的 PN 指令
{
	int nRet;
#define FZ1MOTORONOFF	1
	nRet = SetAssistantThread(FZ1MOTORONOFF,0,bOn);
	return nRet;
}

int StartTSK_yield()	//不堵塞 线程，  执行 TSK_yield_TSK 程序
{
	int nRet;
#define TSKYIELD	2
	nRet = SetAssistantThread(TSKYIELD,0,0);
	return nRet;
}


//BOOL CBoardMoveSend_A_tsk(int cmd,UINT *targetPos) //可读 写
//{
//	UINT data0,data1;
//	int i;
//	UINT targetvalue = *targetPos;
//
//	if(IsCReadCmd(cmd))
//	{
//		if(!GetCBoardData(cmd,targetPos)) return CBAOARCOMMERROR; //通信故障
//		return SUCCEED;
//	}
//	//-----控制命令--写命令 ----------------
//	//发送命令
//	data0 = 0;		//设?速度
//	for(i=0; i<10; i++)
//	{
//		CBoard_Cmd_send(cmd,targetvalue);
//		DELAY_US(10000);	//10ms
//		switch(cmd)
//		{
//			case	MILLINGSTART1:		   //铣刀1开始命令(只发命令即可)
//				DELAY_US(90000);	//90ms
//				if(!GetCBoardData(GETMILLINGSPEED1,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 >= 800)
//					return SUCCEED;
//				break;
//			case	MILLINGSTART2:		   //铣刀2开始命令(只发命令即可)
//				DELAY_US(90000);	//90ms
//				if(!GetCBoardData(GETMILLINGSPEED2,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 >= 800)
//					return SUCCEED;
//				break;
//			case	MILLINGSTART3:		   //铣刀3开键?只发命罴纯?
//				DELAY_US(90000);	//90ms
//				if(!GetCBoardData(GETMILLINGSPEED3,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 >= 800)
//					return SUCCEED;
//				break;
//			case MILLINGSTART		:	//启动铣刀
//				DELAY_US(90000);	//90ms
//				if(!GetCBoardData(GETMILLINGSPEED,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 >= 800)
//					return SUCCEED;
//				break;
//			case MILLINGSTOP		:	//停止铣?
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETMILLINGSPEED,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 <= 800) return SUCCEED;
//				else if(i != 0 && (data1 != data0)) return SUCCEED;
//				data0 = data1;
//				break;
//			case	SETMILLINGSPEED1:	   //铣?速度命令,速度值为unsigned char
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETMCUMILLINGSPEED1,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case	SETMILLINGSPEED2:	   //铣刀2速度命令,速度值为unsigned char
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETMCUMILLINGSPEED2,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case	SETMILLINGSPEED3:	   //铣刀3速度命令,速度值为unsigned char
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETMCUMILLINGSPEED3,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case SETMILLINGSPEED:	//设置铣刀速度
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETMCUMILLINGSPEED,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //
//				break;
//			case RESETMILLINGERR 	:	//清除铣刀错误
//			case CLSCBOARDERRORCODE:	//清 C 板 错误 clear c board error.
//				//CBoard_Cmd_send(cmd,targetvalue);
//				//DELAY_US(10000);	//10ms
//				return SUCCEED;	//返回 ?
//			case SETAREAWINDINGMINAD:	//设置气域最小AD 值 命令
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETAREAWINDINGMINAD,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case SETAREAWINDINGMAXAD: 	//设置气域最大AD 值 命令
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETAREAWINDINGMAXAD,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case SETCBOARDFUNCTIONCTRL: //设置 C 板 功能控制码 (报错用)
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETCBOARDFUNCTIONCTRL,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue || i== 5) return SUCCEED; //设置 不 成功 则 不报错退出
//				break;
//			case ToLarge : //0x32 -------扩大气域范围
//			case ToSmall : //0x41 -------缩小气域范围
//				DELAY_US(4000);	//1ms
//				if(!GetCBoardData(GETAREAWINDINGTARGETAD,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == targetvalue) return SUCCEED; //设置成功
//				break;
//			case OPENWINDVIBRATION:		//开振动刀
//				if(!GetCBoardData(GETWINDVIBRATIONSTATUS,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == 0x12) return SUCCEED; //设置成功
//				break;
//			case CLOSEWINDVIBRATION:	//关振动刀
//				if(!GetCBoardData(GETWINDVIBRATIONSTATUS,(UINT *)&data1)) return CBAOARCOMMERROR;
//				if(data1 == 0x21) return SUCCEED; //设置成功
//				break;
//			default:
//				return SUCCEED;
//		}
//	}
//	ESTOP0;	// 仿真
//	ssprintf("\n C_CMD_10ERR cmd=%hX",cmd); //printf("\n C CMD 10 false:cmd=");
//	//printfB(cmd);
//	return COMMSEND10ERROR;
//}

//---------------------------------------------------
//int QiyuCheck(void)  //气域通信检?
//{
//	int data0 = 0;
//	int nRet;
//
//	nRet = CBoardMoveSend_A(GetQData,(UINT *)&data0);	//不能在 lock 中调用, 因为 有 pend 操作  != SUCCEED) return CBAOARCOMMERROR;
//	return nRet;
//}


// 设 定 快 速 查 错 对 象 
//BOOL SetCBoardQuickErrorTarget(UINT *targetPos) // 设 定 快 速 查 错 对 象  
//{
//	int nRet = CBoardMoveSend_A(SETCBOARDQUICKERRTARGET,targetPos);
//	return nRet;
//}
//BOOL ClearMillingError(void)
//{
//	U16 data0 = 0;
//	int nRet = CBoardMoveSend_A(RESETMILLINGERR,&data0); // 不能在 lock 中调用, 因为 有 pend 操作
//	if(nRet == SUCCEED) DELAY_US(500000);	//0.5S
//	return nRet;
//}

extern void SPISELSB(void) ; // OLD XO11, NEW XO23
extern void SPIUNSELSB(void); // OLD XO11, NEW XO23

// 开 关 气 动 振 动 刀   
//BOOL OpenWindVibration(bool bOn)
//{
//	//int nRet;
//	//unsigned int tmp = 0;
////	int cmd;
//
////	if(bNoCBoard)	//无c板  XO11 ---POT
////	{
//		WaitQueueEmpty(2000000);	// 等结束
//		if(bOn)	SPIUNSELSB();		// 开 POT
//		else	SPISELSB();		// 关 POT
//		DELAY_US(100000);	//100ms
//		return SUCCEED;
////	}else{
////		if(bOn) cmd = OPENWINDVIBRATION;
////		else	cmd = CLOSEWINDVIBRATION;
////		nRet = CBoardMoveSend_A(cmd,&tmp); //不能在 lock 中调用, 因为 有 pend 操作
////		if(nRet != SUCCEED)	return nRet;
////		DELAY_US(100000);	//100ms
////		if(bOn && bVibrationBad)	//振动冻龃?
////			return  VIBRATIONERROR;		//振动刀出错
////		return nRet;
////	}
//}

//----  板 功能 有无-----糜焖俦ù碛?-----
//U16 GetCBoardFunctionCtr(void)	//从特 板功能控制字
//{
//	U16 FunCtr;
//	FunCtr = 1;		//bit3 振动刀  bit3
//	FunCtr <<= 1;
//	if(bEnQiFaAdjust) FunCtr |= 0x01; //气阀 调整 bit2
//	FunCtr <<= 1;
//	if(bEnMilling)	  FunCtr |= 0x01; //铣刀 bit1
//	FunCtr <<= 1;
//	if(bEnQiYuAdjust) FunCtr |= 0x01; //气域调整 bit0
//
//
//	return FunCtr;
//}
//--------------------------------------------------------
// 读参数 时 
//BOOL SetCBoardFunction(void) //----设置 气 铣刀,气阀 的有无-----用于-----
//{
//	int nRet = SUCCEED;
//	U16 FunCtr =  GetCBoardFunctionCtr(); //从特殊参数取C板功能控制字
//	printf("\n\r C board fun=");
//	printf2B(FunCtr,HEXFORMAT);
//	nRet = CBoardMoveSend_A(SETCBOARDFUNCTIONCTRL,&FunCtr); // 不能在 lock 中调用, 因为 有 pend 操作 设控制字
//	return nRet;
//}

//------ PC 开关 铣刀 --最多 等 3s---------------------
extern U16 ExpandCmdRep;	// 外扩命令 赜?, 255 表示 无?
int PCMillOpenClose(int millx,int bOn,int bwait) // 开/关 铣刀 , 最多 等 3s
{
	int opera,i,cnt;
	if(millx > 3 || millx < 0)
	{
		ESTOP0;		return FUNCCALLERROR;	//	  	0x26	//函数调错误(调用不当函数 或 调用参数未正确)
	}	
	if(millx == 0)	millx = 4;	// 序号为 4 的铣刀 
	opera = millx * 2;	// 关铣刀 2,4,6,8
	if(bOn) opera -= 1;	// 开 1,3,5,7

	WaitQueueEmpty(2000000);	// 等运动 结束 WaitQueueEmpty(1000000);	// 等队列 空 
	ExpandCmdRep = 255;	// 用于 查看 命令 是否成功
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,0,0);  // 发送 开关 铣刀命令
	//--- 无确认 返回 --------
	if(!bwait) { printf("No confirmed. ");	return SUCCEED; }	// 无 确认 
	DELAY_US(200000);	// 100ms, 2s
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,0,0);  // 发送 开关 铣刀命令
	cnt = 45; 
	for(i=0;i<cnt;i++)	// 最嗟 3s
	{
		//SendDatasToSCIA_2(EXPAND_CMD_PC,opera,0,0);  // 发送 开关 铣刀命令
		DELAY_US(200000);	// 100ms, 2s
		if(ExpandCmdRep != 255)
		{
			int revOpera = ((ExpandCmdRep & 0xFF00)>>8);	// 接收到的操作码 
			int errCode =  ((ExpandCmdRep & 0x00FF));		// 接收到的 出错码 
			if(revOpera == opera)	// 操作码相同
			{
				if(errCode == 0)		return SUCCEED;	// 返回成功 
				else if(errCode == 2)	return MILLINGERROR; //		0x53	//铣刀 泄收
				else
				{
					if(bOn)	return 	MILLCANTSTART;	//		0x74	// 铣 刀 不 能 启 动 
					else	return  MILLCANTSTOP;	//		0x75	// 铣 刀 不 能 停 止 
				}
			}
			else
				ExpandCmdRep = 255;	// 非 所需应答 , 清除 
		}
		//--- 无确认 返回 --------
		//if(!bwait) { printf("No confirmed. ");	return SUCCEED; }	// 无 确认 

	}
	if(bOn)	return 	MILLCANTSTART;	//		0x74	// 铣 刀 不 能 启 动 
	else	return  MILLCANTSTOP;	//		0x75	// 铣 刀 不 能 停 止 
}

//--- PC 铣刀 速度设置 ----------
int PCMillSpeedSet(int millx,I32 speed,int bQuick) // speed--unit:rpm  铣刀 速度设置, 最多 等 3s
{
	//#warn "速度设置 未完成"
	char strx[10];	// 串 
	int opera,i,len,cnt;


	if(millx > 3 || millx < 0){
	ESTOP0;		return FUNCCALLERROR; //	  	0x26	//函数调错误(调用不当函数 或 调用参数未正确)	
	}	
	if(millx == 0)	millx = 4;	// 序号为 4 的铣刀 
	opera = 8+millx;	// 铣刀 操作 码, 设置 速度  

	//#warn "未完成"
	//------- 准备 --------------
	WaitQueueEmpty(1000000);	// 等队列 空 
	ExpandCmdRep = 255;	// 用于 查看 命令 是癯晒
	len = GetInt16Str(strx,speed,DECFORMAT);  //16bit方式发送 8bit 负 压 DEC
	cnt = 45;
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,len,strx);  // 设置 铣刀 速度
	if(bQuick) { DELAY_US(50000);	return SUCCEED;	}// 快速 50ms 则不检测  是否成功 cnt = 2;
	DELAY_US(200000);	// 100ms, 2s
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,len,strx);  // 设置 铣刀 速度
	for(i=0;i<cnt;i++)	// 最多等 9s 
	{
		//SendDatasToSCIA_2(EXPAND_CMD_PC,opera,len,strx);  // 设置 铣刀 俣?
		DELAY_US(200000);	// 100ms, 2s
		if(ExpandCmdRep != 255)
		{
			int revOpera = ((ExpandCmdRep & 0xFF00)>>8);	// 接收到的操作码 
			int errCode =  ((ExpandCmdRep & 0x00FF));		// 接收到的 出错码 
			if(revOpera == opera)	// 操作码相同
			{
				if(errCode == 0)		return SUCCEED;	// 返回成功 
				else if(errCode == 2)	return MILLINGERROR; //		0x53	//铣刀 有故障 
				else
				{
					return 	MILLINGSPEEDERROR;	//	 铣 刀 转速 出错 
				}
			}
			else
				ExpandCmdRep = 255;	// 非 所需应答 , 清除 
		}
	}
	//---- 超时, 返回 出?------------
	return 	MILLINGSPEEDERROR;	//	 铣 刀 转速 出错 
}

int PCMillSpeedSetOpen_A(int millx,I32 speed,int bOn,int bQuick) // 带速度的 开关 铣刀 
{
	char strx[20];	// 串 
	int i,len,cnt;
	
	if(millx > 3 || millx < 0)	
	{
		ESTOP0;		
		return FUNCCALLERROR;	//	  	0x26	//函数调错误(调用不当函数 或 调用参数未正确)	
	}
	if(millx == 0)	millx = 4;	// 序号为 4 的铣刀 

	//------ 开/ 关 标志 --------
	strx[19] = 0;
	i = 0;
	if(bOn)		strx[i] = 'S';
	else		strx[i] = 'T';
	i++;
	strx[i++] = ',';
	//------- 速度 ---------
	i += GetInt16Str(&strx[i],speed,DECFORMAT);  //  最大 7 位  16bit方式发送 8bit 负 压 DEC
	strx[i++] = ',';

	//----- 铣刀序号 -----
	switch(millx)
	{
		case 1:
			strx[i++] = '1';
			break;
		case 2:
			strx[i++] = '2';
			break;
		case 3:
			strx[i++] = '3';
			break;
		default:
			strx[i++] = '4';
			break;
	}
	strx[i++] = ',';
	strx[i] = 0;   // 尾 
	//------- 准备 --------------
	WaitQueueEmpty(1000000);	// 等队列 空 
	ExpandCmdRep = 255;	// 用于 查看 命令 是否成功 

	//---------- 发送 -----------	
	len = i;
	SendDatasToSCIA_2(EXPAND_CMD_PC,18,len,strx);  // 设置 铣刀 速度 并 开 / 关 
	if(bQuick) { printf("No confirmed. "); DELAY_US(50000);	return SUCCEED;	}// 快速 50ms 则不检测  是否成功 cnt = 2;
	DELAY_US(200000);	// 200ms
	SendDatasToSCIA_2(EXPAND_CMD_PC,18,len,strx);  // 设置 铣刀 速度

	cnt = 45;
	for(i=0;i<cnt;i++)	// 最多等 9s 
	{
		DELAY_US(200000);	// 200ms, 2s
		if(ExpandCmdRep != 255)
		{
			int revOpera = ((ExpandCmdRep & 0xFF00)>>8);	// 接收到的操作码 
			int errCode =  ((ExpandCmdRep & 0x00FF));		// 接收到的 出错码 
			if(revOpera == 18)	// 操作码相同
			{
				if(errCode == 0)		return SUCCEED;	// 返回成功 
				else if(errCode == 2)	return MILLINGERROR; //		0x53	//铣刀 有故障 
				else
				{
					if(bOn)	return 	MILLCANTSTART;	//		0x74	// 铣 刀 不 能 启 动 
					else	return  MILLCANTSTOP;	//		0x75	// 铣 刀 不 能 停 止 
				}
			}
			else
				ExpandCmdRep = 255;	// 非 所需应答 , 清除 
		}
	}
	if(bOn)	return 	MILLCANTSTART;	//		0x74	// 铣 刀 不 能 启 ?
	else	return  MILLCANTSTOP;	//		0x75	// 铣 刀 不 能 停 止 
	

}
extern int MillOn ;	// 铣刀开 , 提速用 

int PCMillSpeedSetOpen(int millx,I32 speed,int bOn,int bQuick) // 带速度的 开关 铣刀 
{
	int nRet;
	//------------------------------
	if(bOn)	printf("\n Set speed,open mill!");
	else	printf("\n Set speed,stop mill!");
	
	nRet = PCMillSpeedSetOpen_A(millx,speed,bOn,bQuick);

	if(nRet == SUCCEED)	{ 	MillOn = 1;	printf(" SUCCEED. ");}	// 成功 
	else				{   printf(" FAILURE. ");}	// О?
	return nRet;
}

void SendPCMillQueryCmd(int millindex) // 发送 铣刀 状态查 询命令 
{
	//#warn "速度设置 未完成"
	char strx[5];	// 串 
	int opera;


	switch(millindex)
	{
		case 1:
			strx[0] = '1';
			break;
		case 2:
			strx[0] = '2';
			break;
		case 3:
			strx[0] = '3';
			break;
		default:
			strx[0] = '4';
			break;
	}
	strx[1]=',';
	strx[2]= 0;
	opera = 19;	//  ?铣刀 是否Ｖ?
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,2,strx);  // 设置 铣刀 速度
}

//--- PC 手动 ? 不能在键响应中 调用 ----------
// 通知 PC 手动换刀 
int ManSweepBladeToPC(int funno,int oldBladeID,int newBladeID) //通知 PC 手动换刀, 界面做相应提示 , funno: 0--卸刀, 1---手动装刀, 2---先卸刀,笞暗, 手动 换刀 最多 等 3s
{
	char strx1[20];	// 串 
	char strx2[10];
	int opera,i,len1,len2;

	// funno: 0--卸刀, 1---手动装刀, 2---先卸刀,后暗, 3--- 手动换刀 完成
	if(funno > 3 || funno < 0)	
	{
		ESTOP0;	
		return FUNCCALLERROR;	//	  	0x26	//函数调错误(调用不当函数 或 调用参数未正确)	
	}
	opera = 13+funno;	// 功能码   

	
	//------- 准备 --------------
	WaitQueueEmpty(1000000);	// 等队列 空 
	switch(funno)
	{
		case 0: //卸刀
			len1 = GetInt16Str(strx1,oldBladeID,DECFORMAT);  //16bit方式发送 8bit 负 压 DEC
			break;
		case 1:	// 装刀
			len1 = GetInt16Str(strx1,newBladeID,DECFORMAT);  //16bit方式发送 8bit 负 压 DEC
			break;
		case 2: //刃兜?后装刀
			len1 = GetInt16Str(strx1,oldBladeID,DECFORMAT);  //16bit方椒⑺ 8bit 负 压 DEC
			len2 = GetInt16Str(strx2,newBladeID,DECFORMAT);  //16bit方式发送 8bit ?压 DEC
			strx1[len1++] = ',';
			for(i=0;i<len2;i++)
				{strx1[len1++] = strx2[i]; }
			break;
		case 3:		// 新刀片换刀 完成
			len1 = GetInt16Str(strx1,newBladeID,DECFORMAT);  //16bit方式发送 8bit 负 压 DEC
			break;
	}
	SendDatasToSCIA_2(EXPAND_CMD_PC,opera,len1,strx1);  // 设置 铣刀 速度
	return SUCCEED;
}

int IsPCMill() // 铣刀 是否 是 PC 控制 检测 
{
	int bPCctr;
	if(CurrentSocketNo < 0 || CurrentSocketNo >=4)	
		return 0;
	bPCctr = ((m_Para.ExpandPara[190] & (1<<(CurrentSocketNo))));  // PC 铣刀控制 
	return bPCctr;
}
//----------------------------------------
//开关铣?
//BOOL OpenMillingBlade(bool bOn,int MillingNo,int bwait) //开关铣刀 , 开铣刀 确认 用
//{
//	int nRet;
//	unsigned int tmp = 0;
//	int cmd;
//
//	//#warn "禁止铣刀"
//	//return SUCCEED;
//	nRet = SUCCEED;
//	//--------------------------------
//	if(bOn)	printf("\n Open mill!");
//	else	printf("\nClose mill!");
//
//
//	//------ PC 控制 铣刀 --------------
//	//#warn "调用铣刀, PC 开关 铣刀 在此分开 "
//	if(IsPCMill()) // PC 铣刀控制
//	{
//		nRet = PCMillOpenClose(MillingNo,bOn,bwait);	// PC 控制 铣刀 开关
//		if(nRet != SUCCEED)	goto MillingEnd;	//return nRet;
//	}
//	//-----------C 板控制 铣刀-----------
//	else	// C 板控制 铣刀
//	{
//		if(bOn)
//		{
//			cmd = MILLINGSTART;	// 开 启 铣 刀
//			if(MillingNo == 1) cmd = MILLINGSTART1;	// 开 启 铣 刀
//			if(MillingNo == 2) cmd = MILLINGSTART2;	// 开 启 铣 刀
//			if(MillingNo == 3) cmd = MILLINGSTART3;	// 开 启 铣 刀
//		}
//		else	cmd = MILLINGSTOP; // 停 止 铣 刀
//
//		nRet = CBoardMoveSend_A(cmd,&tmp); //不能在 lock 中调用, 因为 有 pend 操作
//		if(nRet != SUCCEED)			goto MillingEnd;	//return nRet;
//		DELAY_US(100000);	//100ms
//
//		//---------- 查 错 ------- 可  用 -----------------
//		nRet = CBoardMoveSend_A(GETMILLINGERRMARK,&tmp);	//不能在 lock 中调用, 因为 有 pend 操作 , 取错误标志
//		if(nRet != SUCCEED)			goto MillingEnd;	//return nRet;
//		if(tmp == NOMillingFunction) //无铣刀功能,设置使能
//		{
//			SetCBoardFunction(); //设置  铣刀,气阀 的有无   C 板
//			nRet = CBoardMoveSend_A(cmd,&tmp);  // 不能在 lock 中调用, 因为 有 pend 操作
//			if(nRet != SUCCEED)	goto MillingEnd;	//return nRet;
//		}
//	}
//	//-----------成功-------------------------
//	ClearMillingErrFlag();	//清出错标志
//
//
//MillingEnd:
//
//	return nRet;
//}




//// 取 铣 刀 设 置
//BOOL GetMillingTargetSpeed(U16 *pspeed,int MillingNo)
//{
//	int cmd;
//	int nRet;
//	*pspeed = 0;
//	if(IsPCMill())		//PC 控制
//	{
//		return SUCCEED;
//	}
//	//---- c 板控制 ------------
//	cmd = GETMCUMILLINGSPEED;
//	if(MillingNo == 1) cmd = GETMCUMILLINGSPEED1;
//	else if(MillingNo == 2) cmd = GETMCUMILLINGSPEED2;
//	else if(MillingNo == 3) cmd = GETMCUMILLINGSPEED3;
//	nRet = CBoardMoveSend_A(cmd,pspeed); // 不能在 lock 中调用, 因为 有 pend 操作 ,取铣设置速度
//	return nRet;
//}
////取铣刀速度
//BOOL GetMillingSpeed(U16 *pspeed,int MillingNo)
//{
//	//U16 speed;
//	int cmd;
//	int nRet;
//	*pspeed = 0; printf("\n\rGet mill speed=");
//	if(IsPCMill())		//PC 控制
//	{
//		*pspeed = GetMillingSpeedParaA(m_Para.ExpandPara,MillingNo); //SP铣刀速度值
//		nRet = SUCCEED;
//	}
//	else // C 控制
//	{
//		cmd = GETMILLINGSPEED;
//		if(MillingNo == 1) cmd = GETMILLINGSPEED1;
//		else if(MillingNo == 2) cmd = GETMILLINGSPEED2;
//		else if(MillingNo == 3) cmd = GETMILLINGSPEED3;
//		nRet = CBoardMoveSend_A(cmd,pspeed); // 不能在 lock 中调用, 因为 有 pend 操作  取铣刀设置速度
//
//	}
//	if(nRet == SUCCEED)	printf2B(*pspeed,DECFORMAT);
//	return nRet;
//}
////设置铣刀
//BOOL SetMillingSpeed(U16 *pspeed,int MillingNo,int bQuick)  //不能在 lock 中调用, 因为 有 pend 操作  pspeed: unit:rpm , MillingNo--0,1,2,3
//{
//	//U16 speed;  //#warn "需修改 适应能力 PC 设置铣刀速度 "
//	int cmd;
//	int nRet;
//	if(*pspeed < 1000) *pspeed = 1000;
//	//speed = *pspeed / 1000;
//	printf("\n\rSet mill speed=");
//	printf2B(*pspeed,DECFORMAT);
//	if(IsPCMill())	// PC 铣刀速度
//	{
//		//#warn "禁止铣刀速度 "
//		//return SUCCEED;
//		nRet = PCMillSpeedSet(MillingNo,*pspeed,bQuick); // 非 快速
//		//if(nRet != SUCCEED)	return nRet;	//return nRet;
//		//nRet = PCMillErrorChk(0);			// 出错 查询
//		return nRet;
//	}
//	//------ C 板 铣刀速度 控制 --------
//	cmd = SETMILLINGSPEED;
//	if(MillingNo == 1) cmd = SETMILLINGSPEED1;
//	else if(MillingNo == 2) cmd = SETMILLINGSPEED2;
//	else if(MillingNo == 3) cmd = SETMILLINGSPEED3;
//	nRet = CBoardMoveSend_A(cmd,pspeed); // 不能在 lock 中调用, 因为 有 pend 操作 , 设置铣刀设置
//	return nRet;
//}

//----------------------------------
int GetRovelParaNo(int BladeNo)	// 根据刀具号 取 旋转 速度 功能号
{
	int bladeindex ;
	if(BladeNo == MILLING1) 		bladeindex = 1; 	//1  milling1 485
	else if(BladeNo == MILLING2) 	bladeindex = 2; 	//2  milling2 485
	else if(BladeNo == MILLING3) 	bladeindex = 3; 	//3  milling3 并 口
	else if(BladeNo == MILLING)		bladeindex = 0;
	else							bladeindex = 5;
	return bladeindex;
}

////柚盟邢车端?
//BOOL SetAllMillingSpeed(int bQuick)  // 不能在 lock 中调用, 因为 有 pend
//{
//
//	int BladeNo,i;
//	int cnt = BladeCnt;	//SocketCnt;  // 刀座 设定 值  数
//	int bladeindex,nRet;
//	U16 speed;
//
//	if(cnt > BladeMaxno-3) 	cnt = BladeMaxno -3;	// 除 pen,redlight,camera, 已设置刀具最大值 SOCKET_TOTAL_NUM
//	if(cnt < 0)				cnt = 0;
//	//#warn "需修改 适应能力 PC 设置铣刀速度 "
//
//	for(i=0;i<cnt;i++)  // 铣 刀 只在 0 ~  BladeMaxno -1 中
//	{
//		BladeNo = GetBladeNumBySocket(i); // 铣 ? 刀吆?
//		//if(BladeNo == MILLING)			bladeindex = 0;
//		bladeindex = GetRovelParaNo(BladeNo);	// 根据刀具号 取 旋转 功能号
//		if(bladeindex != 5) // 设铣刀速度
//		{
//			speed = GetMillingSpeedParaA(m_Para.ExpandPara,bladeindex); //取铣刀速度值
//			nRet = SetMillingSpeed(&speed,bladeindex,bQuick);  // 不能在 lock 中调用, 因为 有 pend 含 PC 控制 速度
//			if(nRet != SUCCEED)	break;	// 设置不成功 则不再设置
//		}
//	}
//	return 1;
//
//}
//
// 快速设置 车?
//void QuickSetMillingSpeed(U16 *pspeed,int MillingNo)  // max 900us
//{
//  //	int tmp;
//	unsigned char cmd;
//	if(IsPCMill())		// 设置速度,  PC 调铣刀 时, 不能 通过 C 板, 需返回
//	{
//		PCMillSpeedSet(MillingNo,*pspeed,1); // 设置铣刀速度
//		//
//	}
//	else
//	{
//		if(*pspeed < 1000) *pspeed = 1000;
////
//		cmd = SETMILLINGSPEED;
//		if(MillingNo == 1) cmd = SETMILLINGSPEED1;
//		else if(MillingNo == 2) cmd = SETMILLINGSPEED2;
//		else if(MillingNo == 3) cmd = SETMILLINGSPEED3;
//		CBoard_Cmd_send(cmd,*pspeed);
////
//	}
//}
//
//取 C板 程序版本号
//BOOL GetCBoardVersion(U16 *verno)	//取 C板 程序版本号
//{
//	int nRet;
//	*verno = 0; nRet = CBoardMoveSend_A(GETCBOARDVERSION,verno);  // 不能在 lock 中调用, 因为 有 pend 操作
//	if(nRet == SUCCEED)
//	{
//		printf("\n C board's version=");
//		printf2B(*verno,DECFORMAT);
//	}
//	return nRet;
//}
//
////取 C板 功能控
//BOOL GetCBoardFunction(U16 *Function)	//取 C板 功能控谱?
//{
//	int nRet;
//	*Function = 0; nRet = CBoardMoveSend_A(GETCBOARDFUNCTIONCTRL,Function);  //不能在 lock 中调用, 因为 有 pend 操作
//	return nRet;
//}
//
////-----------C Board information check--------------
////查询C  0-版竞? 1-气域范围 AD ,2-气虻鼻爸?AD, 3-C板功能控制字, 值放在 内容中,以"QIYUREAD"为标志
//BOOL GetCBoardInfo(int opera,CBoardInfomation *pInfo,BOOL bQuick) //VERSIONNO QIYURANGE CURRENTQIYUAD  CBAORDFUNCTIONCTR
//{
//	int nRet;
//	nRet = SUCCEED;
//	switch(opera)
//	{
//		case VERSIONNO:	   	//取 C板 程序版本号
//			if(!CBoardInfo.bVerify_ver || !bQuick) 		nRet = GetCBoardVersion(&CBoardInfo.version); //读 C 板
//			if(nRet == SUCCEED)  CBoardInfo.bVerify_ver = TRUE;
//			break;
//		case QIYURANGE:	  	//取气域范围--
//			//if(!CBoardInfo.bVerify_range || !bQuick) 	nRet = GetQiYuRange(&CBoardInfo.minad,&CBoardInfo.maxad);
//			//if(nRet == SUCCEED)  CBoardInfo.bVerify_range = TRUE;
//			break;
//		case CURRENTQIYUAD:		//取气域当前值
//			//if(!bQuick)	 nRet = GetCurrentQiYuAD(&pInfo->currentad);
//			break;
//		case CBAORDFUNCTIONCTR:	 	//取 C板 功能控制字
//		default:
//			if(!CBoardInfo.bVerify_function || !bQuick) nRet = GetCBoardFunction(&CBoardInfo.functionctr);
//			if(nRet == SUCCEED)  CBoardInfo.bVerify_function = TRUE;
//			break;
//	}
//	*pInfo = CBoardInfo;
//	return nRet;
//}

////取 C 板所有信
//BOOL GetCBoardAllInfo(void)
//{
//	int nRet1,nRet2,nRet3,nRet4;
//	printf("\n\rGet C board informession!");
//	nRet1 = GetCBoardInfo(VERSIONNO,&CBoardInfo,FALSE); 		//VERSIONNO QIYURANGE CURRENTQIYUAD  CBAORDFUNCTIONCTR , FASLE 表示需从C板读值
//	if(bEnQiYuAdjust) nRet2 = GetCBoardInfo(QIYURANGE,&CBoardInfo,FALSE); 		//VERSIONNO QIYURANGE CURRENTQIYUAD  CBAORDFUNCTIONCTR , FASLE 硎拘璐覥板读值
//	else			  nRet2 = SUCCEED;
//	if(bEnQiYuAdjust) nRet3 = GetCBoardInfo(CURRENTQIYUAD,&CBoardInfo,FALSE); 	//VERSIONNO QIYURANGE CURRENTQIYUAD  CBAORDFUNCTIONCTR , FASLE 表拘璐覥板读
//	else			  nRet2 = SUCCEED;
//	nRet4 = GetCBoardInfo(CBAORDFUNCTIONCTR,&CBoardInfo,FALSE); //VERSIONNO QIYURANGE CURRENTQIYUAD  CBAORDFUNCTIONCTR , FASLE 表示需从C板读值
//
//	if(nRet1 != SUCCEED) return nRet1;
//	if(nRet2 != SUCCEED) return nRet2;
//	if(nRet3 != SUCCEED) return nRet3;
//	if(nRet4 != SUCCEED) return nRet4;
//	return SUCCEED;
//}

////-----------取C 板出错信息检测-------------------------
//BOOL GetCBoardErrMark(U16 cmd,U16 *pmark)
//{
//	int nRet;
//	U16 mark;
//	*pmark = 0; nRet = CBoardMoveSend_A(cmd,&mark); //不能在 lock 中调用, 因为 有 pend 操作
//	if(nRet != SUCCEED)
//		return nRet;
//	CBoardMark = mark;	//保存出错?
//	switch(mark)	//C 板  与Dsp 出错统一
//	{
//		case CBoardNoError:  //无错
//			*pmark = SUCCEED;
//			break;
//		case MillingPressureError://	0x4	//铣刀气构收?
//			printf("\n\rMilling error:");
//			printfB(MillingPressureError);
//			*pmark = MILLINGERROR; 		//铣刀气压故障
//			break;
//		//case PotentionmeterError: //		0x8	//气域电位器故障
//		//	*pmark = WINDINGAREAERROR;
//		//	break;
//		//case QiYuMotorError: //气 ?电 机 故 障
//		//	*pmark = QIYUMOTORERROR; // 气 域 电 机 故 障
//		//	break;
//		//case QiYuICError:	//气 域 电 机 方  反
//		//	*pmark = QIYUMOTORDIRERR; // 气 域 电 机 方 向 反
//		//	break;
//
// 		default:
//			*pmark =  CBOARDOTHERERROR;	//渌砦
//			break;
//	}
//	return SUCCEED;
//}
//BOOL ClearCBoardError(void)
//{
//
//	int nRet;
//	U16 tmp = 0;
//	int i;
//	// 无 c 板 不 需 清 错
//	if(bNoCBoard)	return SUCCEED; // 无 c 板 不 需 清 错
//
//	for(i=0;i<10;i++)
//	{
//		CBoardMoveSend_A(CLSCBOARDERRORCODE,&tmp);  //不能在 lock 中调用, 因为 有 pend 操作
//		nRet = GetCBoardErrMark(GETCBOARDERRMARK,&tmp); //返回出错码
//		if(nRet == SUCCEED)
//		{
//			if(tmp == 0)
//			{
//				nRet = tmp;
//				return SUCCEED;
//			}
//		}
//	}
//	//------- 返 回 出  ---------------
//	printf("\n\rC Error 10 :cmd=");
//	printfB(CLSCBOARDERRORCODE);
//	return COMMSEND10ERROR;
//}

//---------/初始化 C 板, 并读 C 板信息-------------------------------------------
// C 板, 并读 C板信息 ,并清除 C 板出错
//BOOL IniAndReadCBoardInfo()  // 不能在 lock 中调用, 因为 有 pend
//{
//	int nRet;
//
//	//-----需设置功能号---------------
//	if(!bNoCBoard)
//		SetCBoardFunction(); //设置  铣刀,气阀 的有无   C 板
//
//	//---------C 板 信息---------------------------------------
//	bEnCBoardInfo = FALSE;
//	CBoardSort = AREAWINDSTATUS;	//设为第一功能状态 (非扩展态)
//	if(bNoCBoard)	nRet = NOCBOARD;	//无 C 板
//	else
//	{
//		nRet = GetCBoardAllInfo();	//  C 板 所 有 参数
//	}
//	//bSetQiYuPos = bQiYuAdjust = bQiYuSet = FALSE;	//设置为气域不调整
//	bCutterPlot = FALSE;
//	if(nRet == SUCCEED)
//		bEnCBoardInfo = TRUE;
//	//----------------------------------
//	if(!bNoCBoard)
//	{
//		if(bEnMilling)
//		{
//			SetAllMillingSpeed(1);  // 不能在 lock 中调用, 因为 有 pend 操作
//		}
//		ClearCBoardError();			//清 C 板 错误
//	}
//
//	//-------C 板--快速通信-----------------------------------
//	return nRet;
//}

//---------------------------------------------------
//--------------------io控制函数------------------------------------------
//FPGA IO 控制刀笔起落 , GLK 的笔为磨刀, 红光为 笔 , 刀4 ---XO5 用作压料盘, 其它为 PUNCH2 吸气
bool IopenUpDown(int CtrIndex,bool bDown,int bInsert)  // 5 路 IO 控制 , 有 GLK 笔的判?, 该函数后 GLK,SC,SCT 归为一类
{											// 有 IOSOCKET3 的判断, 只有 SC,SCT,GLK 才有 IOSOCKET3 的抬落刀
	switch(CtrIndex) //
	{
		//刀1  4
		case IOSOCKET1:		MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen2 = bDown; break; //IO2
		//刀2  5
		case IOSOCKET2:		MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen3 = bDown; break; //IO3
		//刀3  6
		case IOSOCKET3:		MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen4 = bDown; break; //SC,SCT,GLK为刀,其它为 冲孔吸气 IO4
		//笔
		case PENSOCKETIO: 	// 笔座 7	IO1, GLK 用作磨刀
		{
			if(MachineModel == GLK_MACHINE) { ESTOP0; RedlightOnOff(bDown); return SUCCEED;} // GLK 则出错
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;  // 非 GLK
			if(!bPenPWM)	// 笔兼容
			{
				if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE )
								MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;
				else			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = !bDown;
			}
			if(ENPLCPEN) 			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;  // PLC 为电平控制

			break;
		}
		//红光
		case REDLIGHTSOCKETIO:   //bk,sk无红光控制   	IO5
			RedlightOnOff(bDown); //红光
			return SUCCEED;
		//所有刀笔及红光
		case ALLSOCKET:		//
			if(MachineModel != GLK_MACHINE)	// 非 GLK 才处理 , GLK 的笔用做磨刀
			{
				MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;
				if(!bPenPWM) // 笔 兼 容 模 式
				{
					if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE )
									MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;
					else			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = !bDown;
				}
			}
			if(ENPLCPEN) 	MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;  // PLC 为电平控制
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen2 = bDown;
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen3 = bDown;
			// SC,SCT,GLK 3 机型为 IOSOCKET3, 其它为 PUNCH1 
			if(MachineModel == GLK_MACHINE || MachineModel == SC_MACHINE || MachineModel == PK2_MACHINE || MachineModel == SC_TMACHINE)
				MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen4 = bDown; // IOSOCKET3 Pen up
			RedlightOnOff(bDown); //红光
			break;
		default:
			return SUCCEED;
	}
//	if(bInsert){	// 插入式
//		CPU_SR_ALLOC();
//		DisableInterrupt;
//		Write4IOCtrlToFPGA_A(); //一定成功. 不成功 便插入队列, 若报警  由队列报警。
//		EnableInterrupt;
//
//	}else{ // 独占式
		if(!Write4IOCtrlToFPGA())		return QUEUEOVER;
//	}
	return SUCCEED;
}

bool WriteSP2OUT(int bQuick) //返回 0, 1, Only use in main 向 FPGA 写入 SP2 输出?
{
	int nRet;
	if(!bQuick)	FPGA_DELAY(50000);	// 50ms
	nRet = Write4IOCtrlToFPGA(); //返回 0, 1, 写 入 FPGA
	if(!bQuick)	FPGA_DELAY(100000);	// 100ms
	return nRet;
}

bool WriteCLROUT(int bQuick) // CLROUT 信号, 与 SP2OUT 同,  返回 0, 1, Only use in main 向 FPGA 写入 SP2 输出?
{
	
	int nRet;
	nRet = WriteSP2OUT(bQuick);
	return nRet;
}


bool WriteSP2OUT_Real() //Only use in main 向 FPGA 立即 写入 SP2 输出信号
{
	int nRet;
	int bReal = bRealTime;
	bRealTime = 1;
	nRet = Write4IOCtrlToFPGA(); //写 入 FPGA
	bRealTime = bReal;
	return nRet;
}


// 用于 BKM 的联动控制 (机头联动)
#define NEEDDELAY 	0
#define NODELAY  1
#define ALLSP2OUT  10
bool SetSP2Out(int sp2no,int bOn)	//返回 0, 1,  Use in main 对 FPGA SP2 口操作 (共6个 IO 口)
{
	switch(sp2no)
	{
		case 1:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= bOn;
			break;
		case 2:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= bOn;
			break;
		case 3:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= bOn;
			break;
		case 4:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4	= bOn;
			break;
		case 5: //  Y2, BKM1 使用
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5	= bOn;
			break;
		case 6:
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL6	= bOn;
			break;
		case ALLSP2OUT:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL6	= bOn;
			break;
		default: return 1; // 直接返回 真
	}
	return(WriteSP2OUT(NODELAY));	//返回 0, 1,  Write4IOCtrlToFPGA(); //写 入 FPGA
}
int bPwrUpFpgaW = 1; // 上电 写 fpga
bool SetClrOut(int Clrno,int bOn)	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)
{
	switch(Clrno)
	{
		case 1:
			if(	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	!= bOn)
			{
				SetS_XBit(6,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case 2:
			if(	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	!= bOn)
			{
				SetS_XBit(7,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case 3:
			if(	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	!= bOn)
			{
				SetS_XBit(8,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case 4:
			if(	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	!= bOn)
			{
				SetS_XBit(9,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case 5: //  Y2, BKM1 使用
			if(	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	!= bOn)
			{
				SetS_XBit(10,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case 6:
			if(	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	!= bOn)
			{
				SetS_XBit(11,bOn);
				MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= bOn;
				bPwrUpFpgaW = 1;
			}
			break;
		case ALLSP2OUT:
			SetS_XBit(6,bOn);
			SetS_XBit(7,bOn);
			SetS_XBit(8,bOn);
			SetS_XBit(9,bOn);
			SetS_XBit(10,bOn);
			SetS_XBit(11,bOn);
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= bOn;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= bOn;
			bPwrUpFpgaW = 1;
			break;
		default: return 1; // 直接返回 真
	}
	if(bPwrUpFpgaW)
	{
		bPwrUpFpgaW = 0;
		return(WriteCLROUT(NEEDDELAY));	//返回 0, 1,  Write4IOCtrlToFPGA(); //写 入 FPGA
	}
	else  // 不需写
		return 1;
}
extern void SetS_XBits(int bitno,int Value,int x); // x 最多 4 位个
bool PCSetClrBybit(int val)	// 除 CLROUT4, 其它 对 FPGA CLR 口操作 (共6个 IO 口)
{
	//------ 先 清 0---------------
	SetS_XBits(6,0,6);
	//if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4)  SetS_XBit(9,1); // bit9 显示 clrout4 的原值
	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= 0;
	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= 0;
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= 0;
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= 0; // clrout4 不改变
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= 0;
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= 0;
	//------------------------------
	if(val&0x01){
		SetS_XBit(6,1);
		MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= 1;
	}
	if(val&0x02){
		SetS_XBit(7,1);
		MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= 1;
	}
	if(val&0x04){
		SetS_XBit(8,1);
		MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= 1;
	}
	if(val&0x08){ // CLROUT4 不改变
		SetS_XBit(9,1);
		MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= 1;
	}

	if(val&0x10){
		SetS_XBit(10,1);
		MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= 1;
	}
	if(val&0x20){
		SetS_XBit(11,1);
		MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= 1;
	}

	return(WriteCLROUT(NEEDDELAY));	//返回 0, 1,  Write4IOCtrlToFPGA(); //写 入 FPGA
}


//---------------------------------

//设定伺服电控制信号
//MotorNum == 10时，对所有电机有效 , TL 不作用
bool SetMotorCtrl(int MotorNum,bool bSVON,bool bCDP, bool bPC,bool bRES) // bCDP ---双增? bPc-- SP2OUT 未用, 不作用
{
	//if(MachineModel == EK_MACHINE) bSVON = !bSVON; //EK 反信号
	//TL = 0; // 机头切换 信号
	switch(MotorNum)
	{
		case 1:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON1 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES1	= bRES;
			break;
		case 2:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON2 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES2	= bRES;
			break;
		case 3:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON3 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES3	= bRES;
			break;
		case 4:
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON4 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES4	= bRES;
			break;
		case 5:
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES5	= bRES;
			break;
		case 6:
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON6 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL6	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES6	= bRES;
			break;
		case ALLMOTOR:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON1 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES1	= bRES;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON2 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR2	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.RES2	= bRES;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON3 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR3	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES3	= bRES;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON4 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.RES4	= bRES;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES5	= bRES;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON6 = bSVON;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6	= bCDP;
			//MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL6	= bPC;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.RES6	= bRES;
			break;
		default: break;
	}
	return( Write4IOCtrlToFPGA()); //写 入 FPGA
}


bool ClrDSPErrorAndSvon(int nMotornumber)
{
	int iRet;
	iRet = 0;

	iRet = SetSvon(ALLMOTOR,0);
	if(iRet != TRUE)	return iRet;
	DELAY_US(100000); //100ms
	iRet = SetRes(ALLMOTOR,1);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(300000);	//300ms
	iRet = SetRes(ALLMOTOR,0);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(300000);	//300ms
	iRet = SetRes(ALLMOTOR,1);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(300000);	//300ms
	iRet = SetRes(ALLMOTOR,0);//全清 nMotornumber
	if(iRet != TRUE)	return iRet;
	DELAY_US(100000);	//100ms
	iRet = SetSvon(ALLMOTOR,1);
	DELAY_US(20000);	//20ms

	return iRet;
}

//
//nMotornumber == 10时，对所有电机有效
//最多写3次
bool SetSvon(int nMotornumber,bool bSVON)
{
	int iRet;
	iRet = 0;
	//if(MachineModel == EK_MACHINE) bSVON = !bSVON; //EK 藕趴刂?
	//TL = 0;	//ABSR 即 TL 力需切换为小力矩
	switch(nMotornumber)
	{
		case 1:	//x1
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON1 = bSVON;
			//if(MachineModel == EK_MACHINE) MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bSVON; //v
			break;
		case 2: //y
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON2 = bSVON;
			break;
		case 3: //z
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON3 = bSVON;
			break;
		case 4: //u
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON4 = bSVON; //u
			break;
		case 5: //v
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bSVON; //v
			break;
		case 6: //w
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON6 = bSVON;
			break;
		case ALLMOTOR:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON1 = bSVON;
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.SVON2 = bSVON;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON3 = bSVON;
			MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.SVON4 = bSVON;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON5 = bSVON;
			MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.SVON6 = bSVON;
			break;
		default: break;
	}
	iRet = Write4IOCtrlToFPGA(); //直接写入
	return iRet;
}

//设定x 轴 为同一轴或分离

bool SetXConnectU(bool bConnect,bool bnotDir)
{
	if(bConnect)
	{
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtupulse = 1;		//联动
	}
	else
	{
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtupulse = 0;		//不联动
	}
	if(bnotDir)
	{
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtudir	  = 1;	 //方向反向
	}
	else
	{
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtudir	  = 0;	 //方向正向
	}
	return( Write4PenAndConfigToFPGA(0));
}

//设定encoder计数模式Ｊ
//bool SetEncoderModel(int EncoderNo,bool bUP)
//{
//	switch(EncoderNo)
//	{
//	case AxisX:
//		if(bUP)		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount = 0;
//		break;
//	case AxisY:
//		if(bUP)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount = 0;
//		break;
//	case AxisZ:
//		if(bUP)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount = 0;
//		break;
//	case AxisU:
//		if(bUP)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount = 0;
//		break;
//	case AxisV:
//		if(bUP)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount = 0;
//		break;
//	case AxisW:
//		if(bUP)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount = 1;
//		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount = 0;
//		break;
//
//	case ALLMOTOR:
//		if(bUP){	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount = 1;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount = 1;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount = 1;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount = 1;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount = 1;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount = 1; }
//		else	{	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount = 0;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount = 0;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount = 0;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount = 0;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount = 0;
//					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount = 0;}
//		break;
//	default:
//		break;
//	}
//
//	return( Write4PenAndConfigToFPGA(0));
//
//}
//设置编码器工作方式
bool SetEncoderModelA(bool bEnc1UP,bool bEnc2UP,bool bEnc3UP,bool bEnc4UP,bool bEnc5UP,bool bEnc6UP)
{

		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount = bEnc1UP;
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount = bEnc2UP;
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount = bEnc3UP;
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount = bEnc4UP;
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount = bEnc5UP;
		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount = bEnc6UP;

	return( Write4PenAndConfigToFPGA(0));

}

//设定pwm模式
bool SetPenModel(int penno,bool bNoPWM)
{
	switch(penno)
	{
	case 1:
		if(bNoPWM)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen1outmode = 1;
		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen1outmode = 0;
		break;
	case 2:
		if(bNoPWM)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen2outmode = 1;
		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen2outmode = 0;
		break;
	case 3:
		if(bNoPWM)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen3outmode = 1;
		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen3outmode = 0;
		break;
	case 4:
		if(bNoPWM)	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen4outmode = 1;
		else		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen4outmode = 0;
		break;
	case ALLSOCKET:
		if(bNoPWM){	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen1outmode = 1;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen2outmode = 1;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen3outmode = 1;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen4outmode = 1; }
		else	{	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen1outmode = 0;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen2outmode = 0;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen3outmode = 0;
					MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen4outmode = 0;}
		break;
	default:
		break;
	}

	return( Write4PenAndConfigToFPGA(0));
}

//------刀压的写入------------
//penno = 1,2,3, 若 penno > 3 无效
//bool WritePenPressure(U16 penno,int HLevelTime,U16 FaillingPressure,U16 NormalPressure)
//{
//	if(HLevelTime > 128) 		HLevelTime = 128;
//	if(FaillingPressure > 16) 	FaillingPressure = 16;
//	if(NormalPressure > 32)		NormalPressure = 32;
//	switch(penno)
//	{
//		case 1:
//			MotionVarBlock.CutterPressures.pen1pressure.bit.HLevelTime	= HLevelTime;			//<128
//			MotionVarBlock.CutterPressures.pen1pressure.bit.FaillingPressure = FaillingPressure;		//<16
//			MotionVarBlock.CutterPressures.pen1pressure.bit.NormalPressure = NormalPressure;		//<32
//			break;
//		case 2:
//			MotionVarBlock.CutterPressures.pen2pressure.bit.HLevelTime	= HLevelTime;			//<128
//			MotionVarBlock.CutterPressures.pen2pressure.bit.FaillingPressure = FaillingPressure;		//<16
//			MotionVarBlock.CutterPressures.pen2pressure.bit.NormalPressure = NormalPressure;		//<32
//			break;
//		case 3:
//			MotionVarBlock.CutterPressures.pen3pressure.bit.HLevelTime	= HLevelTime;			//<128
//			MotionVarBlock.CutterPressures.pen3pressure.bit.FaillingPressure = FaillingPressure;		//<16
//			MotionVarBlock.CutterPressures.pen3pressure.bit.NormalPressure = NormalPressure;		//<32
//			break;
//		default:
//			return SUCCEED;
//
//	}
//	if(!Write123PressureToFPGA())  	return QUEUEOVER;
//	return SUCCEED;
//}
//. 该 程 序 不 能 中 断 调 用 ， 否 则 出 错 ?
//2. 该 程
bool InitializeFpgaIO(void)
{
	// 不需要  MotionVarBlock.FPGAIOsCtrl.cmd  = 0x12;	 //控 制 刀 笔 起 落 机 开 启 等
	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.all = 0x0;	//0;
	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.all = 0x0;	//0;
	MotionVarBlock.FPGAIOsCtrl.motr56ctrl.all = 0x0;	//0;
	MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.all= 0x0;	//0;
	if(MachineModel == SC_MACHINE || MachineModel == PK2_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE))
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = 0;	//抬笔, 或 松 磨 刀
	else	// 未知机型 以此初始化
	{
		if(bPenPWM)	// PWM 需反向
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = 0;	//抬笔
		else
			MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = 1;	//抬笔
	}

	// 不需要  MotionVarBlock.CutterPressures.cmd = 0x8c;
	MotionVarBlock.CutterPressures.pen1pressure.bit.HLevelTime	= 80;			//<128
	MotionVarBlock.CutterPressures.pen1pressure.bit.FaillingPressure = 12;		//<16
	MotionVarBlock.CutterPressures.pen1pressure.bit.NormalPressure = 22;		//<32
	MotionVarBlock.CutterPressures.pen2pressure.bit.HLevelTime	= 80;			//<128
	MotionVarBlock.CutterPressures.pen2pressure.bit.FaillingPressure = 12;		//<16
	MotionVarBlock.CutterPressures.pen2pressure.bit.NormalPressure = 22;		//<32
	MotionVarBlock.CutterPressures.pen3pressure.bit.HLevelTime	= 80;			//<128
	MotionVarBlock.CutterPressures.pen3pressure.bit.FaillingPressure = 12;		//<16
	MotionVarBlock.CutterPressures.pen3pressure.bit.NormalPressure = 22;		//<32

	// 不需要  MotionVarBlock.Pen4AndFPGAConfig.cmd = 0x8d;
	MotionVarBlock.Pen4AndFPGAConfig.pen4pressure.bit.HLevelTime = 80;
	MotionVarBlock.Pen4AndFPGAConfig.pen4pressure.bit.FaillingPressure = 12;
	MotionVarBlock.Pen4AndFPGAConfig.pen4pressure.bit.NormalPressure = 22;

	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder1Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder2Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder3Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder4Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder5Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.Enconder6Upcount =0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen1outmode = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen2outmode = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen3outmode = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.pen4outmode = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.rsvd 		  = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtudir	  = 0;		//不联动
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtupulse	  = 0;

	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor1Mode  = 0;		//伺服
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor2Mode  = 0;		//伺服
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor3Mode  = 0;		//伺服
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor4Mode  = 0;		//伺服
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor5Mode  = 0;		//伺服
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.Motor6Mode  = 0;		//伺服

	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.rsvd1       = 0;
	MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig2.bit.rsvd2		  = 0;

	//if(!Write123PressureToFPGA())  		return 0;  // 0x8c
	if(!Write4PenAndConfigToFPGA(0))	return 0;  // 0x8d
	if(!Write4IOCtrlToFPGA())			return 0;  // 0x12
	return 1;
}

//-----------------运------------------
void MotionInitialize(void)  // 初始化
{
	//#define DIRFORX1  	1		//X1轴方向
	//#define DIRFORY  	0		//Y轴方向
	//#define DIRFORZ  	0		//Z轴方向
	//#define DIRFORU	  	0		//U轴方向,联动时U为X2轴，此时U方向=(DIRFORU) ? !((NOTDIRX2)? !DIRFORX:DIRFORX1):((NOTDIRX2)? !DIRFORX:DIRFORX1)
	//-------------------

	SetEmgAndPauseRev(0,0);	//暂停

	//ESTOP0;
	SetFpgaDelay(200000.0);	//200ms
	//SetFpgaDelay(10000000.0);	//200ms
	//ESTOP0;
	//-------初蓟刂信?----------
	InitializeFpgaIO();	//初始化
//编码方向
	//if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (MachineModel == GLK_MACHINE)) //sc
	//	SetEncoderModelA(ENCODEDIRX,ENCODEDIRY,ENCODEDIRZ,SCENCODEDIRU,0,0);
	//else	//sk,bk
		SetEncoderModelA(ENCODEDIRX,ENCODEDIRY,ENCODEDIRZ,SKENCODEDIRU,0,0);
	SetFpgaDelay(200000); //200ms
	SetMotorCtrl(ALLMOTOR,0,0,0,0); //motion ini  // 关伺服
#define	LEVELPENMODE	1  // 不能修改
	SetPenModel(ALLSOCKET,LEVELPENMODE);	//设为电平控制,0---PWM方?1----level  ,
	SetXConnectU(0,NOTDIRX2);	//x,u不联?4轴运动
	//IOPenUp(); // 不检测 CurrentIndex by wuyj ---2012.4.11抬起所有笔
	//ESTOP0;
	ClrAllEncoderCounter();		//  MotionInitialize 清 FPGA 编码器
	ClrMotionVarPosition();	 	// 清 伺服电机 向内存调入 参数前 调用,  MotionInitialize(void)  // 初始化

}


//--------------------io控制函数------------------------------------------
bool IoBladeUpDown(int CtrIndex,bool bDown)  // 5 路 IO 控制 (串行), 有 GLK 笔的判?, 该函数后 GLK,SC,SCT 归为一类
{
	return IopenUpDown(CtrIndex,bDown,0);
}
bool IoBladeUpDown_A(int CtrIndex,bool bDown)  // 插入式调用. (并行) 5 路 IO 控制 , 有 GLK 笔的判?, 该函数后 GLK,SC,SCT 归为一类
{
	return IopenUpDown(CtrIndex,bDown,1);
}

//--------------------------------------------
extern 	int 	bCaiDuang ;  // 裁断线移动
//extern void GLK_OnOffVibration(int downgrade,bool bOn);
extern F32 GetBladeAngle(int socketno,int subindex); // 取刀具偏转?pps
//int CaiDuang(F32 Acc)  //Only use in GLK 只控制 IO 刀 1
//{
//	int nRet,nRet1;
//	F32 maxy;
//	F32 ppsWide;
//	F32 dz;
//	//F32 width_bak;
//	F32 WaitTime;
//	int BladeIndex;
//
//	//------------------------------------------------
//	nRet1 = SUCCEED;
//	if(MachineModel != GLK_MACHINE) return SUCCEED;
//	ppsWide = FtoINT(m_Para.MachinePara.MachineWide)/100.0/Precision; //0.01mm--->units:pps
//	maxy = (I32)ppsWide - Absy;
//	if(maxy <= 0.0)  return SUCCEED;  // 已到头则不移动
//
//	// ------ 转 向 ---------------------
//	dz = FtoINT(zRotate/4);
//	if(CurrentSocketNo != 0 )
//		dz += GetBladeAngle(0,0);	//(CurrentSocketNo,CurrentSubIndex);	// PPS	//units: pps
//
//	nRet = TurnDirect((I32)dz,TACCMODE);
//	if(nRet != SUCCEED) return nRet;
//
//	//---------- 开 振 动 -----------------
//	GLK_OnOffVibration(2,1);	//开 on
//	//----- 落 刀 --------------------------
//	DspIOBlock.X005 = 0;		// 落刀压料盘
//	WriteDspIO();	//写入
//	IoBladeUpDown(IOSOCKET1,1); // 落 刀
//	DELAY_US(200000);	// 200ms
//
//	//-------- 落 刀 后 等 待 --------------
//	BladeIndex = m_Para.DesignPara.Socket_Info[0].BladeIndex[0];
//	//-----落刀后等待 wait for afterdowntime----------------
//	WaitTime = m_Para.DesignPara.Blade_Info[BladeIndex].AfterDownTime;	//落刀后等待时间ms
//	WaitTime *= 1000.0;	//us
//	DELAY_US(WaitTime);
//
//
//	//-------- 移 动 -----以最大范围 裁断-------
//	//width_bak = PlotWidth;
//	//PlotWidth = FtoINT(m_Para.MachinePara.MachineWide);
//	if(bCaiDuang)	nRet = ManualMove(Acc);
//	//PlotWidth = width_bak; // 恢 复 宽 度
//
//	//--------- 抬刀前等待----------------
//	WaitTime = m_Para.DesignPara.Blade_Info[BladeIndex].BeforeUpTime;	//抬刀前等待时间ms
//	WaitTime *= 1000.0;	//us
//	DELAY_US(WaitTime);
//
//	//----- 抬 刀 --------------------------
//	DspIOBlock.X005 = 1;		// 抬刀压料盘
//	WriteDspIO();	//写入
//	IoBladeUpDown(IOSOCKET1,0); // 抬 刀
//	DELAY_US(200000);	// 200ms
//	//--------- 抬刀后等待-----------------
//	WaitTime = m_Para.DesignPara.Blade_Info[BladeIndex].AfterUpTime;	//抬刀后等待时间ms
//	WaitTime *= 1000.0;	//us
//	DELAY_US(WaitTime);
//
//	//----------- 转 向 -------------------
//	nRet1 = TurnDirect(-dz,TACCMODE);
//	//---------- 关 振 动 -----------------
//	GLK_OnOffVibration(0,0);	// 关 off , 时间长
//
//
//	if(nRet != SUCCEED) 	return nRet;
//	return 	nRet1;
//}


int GLK_MoDaoOnOff(int bDown) // 多 裁 磨 刀
{
	MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 = bDown;
	if(!Write4IOCtrlToFPGA())		return QUEUEOVER;
	return SUCCEED;
}

int IsMoDaoOnOff(int bDown)  //GLK_MoDaoOnOff
{
	if(MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1 == bDown)  return 1;
	return 0;
}

//int Socket4OnOff(int bOn)  // 0 升压料, 锁紧钻头, 1 落压料, 松开钻头 ,
//{
//	DspIOBlock.X005 = !bOn;
//	WriteDspIO();	//写入
//	return SUCCEED;
//}
//int LockDrill(int bOn)	//XO5,  1---锁紧钻头 , 0--松开 钻头 , 与 X005 电平相同
//{
//	DspIOBlock.X005 = bOn;		//
//	WriteDspIO();			//写入
//	return SUCCEED;
//}
//int LockDrillSyn(int bOn)	// 带同步的 紧/松 钻头
//{
//	if(DspIOBlock.X005 != bOn)
//	{
//		//WaitQueueEmpty(2000000);	// 2s
//		//DELAY_US(20000);  // 20ms  与 刀同步 , 等 FPGA 中的  等 驱动  滞留脉
//		WaitMotionIdle(2000000);	// 等运动 结束
//		LockDrill(bOn);		// 写入
//		FPGA_DELAY(100000);  // 100ms  与 刀同步 , 等 FPGA 中的  等 驱动  滞留脉
//	}
//	return SUCCEED;
//}

//----冲 孔 吸 气 开 关------------
BOOL XiQiOnOff(int bOn) //----冲 孔 吸 气 开 关--
{
	int nRet ;

	if(MachineModel == GLK_MACHINE) return SUCCEED; // GLK 时 IO 口另有他用
	nRet = IoBladeUpDown(IOSOCKET3,bOn); // punch1,pt3_1 吸气 /关气
	return nRet;
}



int socketLipUpDown_A(int bUp)  // 盖子的上升与落下
{
	int nRet = TRUE;   // 槽升起 SetClrOut(CLROUT1,ON); 检测:
	if(bUp)
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5 != UPBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运?结束
			nRet = SetSP2Out(5,UPBLADEIOLEVEL); // 返 0, 1, 槽升起, 不能用于 BKM1
			FPGA_DELAY(300000);	// 0.3S
		}
	}
	else
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.TL5 != DOWNBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运动 结束
			nRet = SetSP2Out(5,DOWNBLADEIOLEVEL);	//返回 0, 1, 槽 落下
			FPGA_DELAY(300000);	// 0.3S
		}
	}
	return nRet;
}

int socketBodyUpDown_A(int bUp)  // 槽身 的上升与落下
{
	int nRet = TRUE;   // 升起 SetClrOut(CLROUT1,ON); 检测:
	if(bUp)
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1 != UPBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运动 结束
			nRet = SetClrOut(1,UPBLADEIOLEVEL); // 返回 0, 1, 槽 身 升起, 不能用于 BKM1
			FPGA_DELAY(300000);	// 0.3S
		}
	}
	else
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.CLR1 != DOWNBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运动 结束
			nRet = SetClrOut(1,DOWNBLADEIOLEVEL);	//返回 0, 1, 槽 身 落下
			FPGA_DELAY(300000);	// 0.3S
		}
	}
	return nRet;
}
//---------------------------------------------
int socketLipUpDown(int bUp,int bWait) // 刀槽 盖  抬起 / 落下 , 用 on 为
{
	int i,cnt;
	int nRet;   // 槽升起 SetClrOut(CLROUT1,ON); 检测:


	//-------------------------------
	nRet = socketLipUpDown_A(bUp);	//
	if(!nRet)	return QUEUEOVER;	// 返回 队列 满

	//-------- 到位传感器检测 -----------
	cnt = 30;
	if(!bWait)	cnt = 10;	// 3.0s
	for(i=0;i<cnt;i++)	// 最多 9s
	{
		DELAY_US(300000);	// 等 300ms
		if(bUp)
		{
			if(IsSocketLipUp())	return SUCCEED;	// 盖子  返回 成功
		}
		else
		{
			if(!IsSocketLipUp())   return SUCCEED; // 盖子 返回 成功
		}
		//if(!bWait)		break;
	}
	if(bUp)
		return SOCKETLIPUNREACH;	// 换刀槽 抬起未到位
	else
		return SOCKETLIPUNCLOSED; 	// 换刀槽 不能关闭

}

int socketBodyUpDown(int bUp,int bWait) // 刀槽 盖  抬起 / 落下 , 用 on 为抬起
{
	int i,cnt;
	int nRet;   // 槽升起 SetClrOut(CLROUT1,ON); 检测:


	//-------------------------------
	nRet = socketBodyUpDown_A(bUp);	//
	if(!nRet)	return QUEUEOVER;	// 返回 队列 满
	//-------- 到位传感器检测 -----------
	cnt = 30;
	if(!bWait)	cnt = 10;	// 3.0s
	for(i=0;i<cnt;i++)	// 最多 9s
	{
		DELAY_US(300000);	// 等 300ms
		if(bUp)
		{
			if(IsSocketBodyUp())	return SUCCEED;	// 盖子  返回 成功
		}
		else
		{
			if(!IsSocketBodyUp())   return SUCCEED; // 盖子 返回 成功
		}
		//if(!bWait)		break;
	}
	if(bUp)
		return SOCKETBODYUNREACH;	// 换刀槽 抬起未到位
	else
		return SOCKETBODYUNCLOSED; 	// 换刀槽 不能关闭
}


int socketUpDown(int bUp,int bWait) // 刀槽 盖  抬起 / 落下 , 用 on 为抬起
{
	int nRet,nRet1;   // 槽升起 SetClrOut(CLROUT1,ON); 检测:

	//-------------------------------
	if(bUp)
	{
		nRet = socketLipUpDown(bUp,bWait);	//
		if((nRet != SUCCEED))	return nRet;	// 返回 队列 满
		nRet1 = socketBodyUpDown(bUp,bWait);	//
		return nRet1;
	}
	else
	{
		nRet = socketBodyUpDown(bUp,bWait);	//
		if(nRet != SUCCEED)	return nRet;	// 返回 队列 满
		nRet1 = socketLipUpDown(bUp,bWait);	//
		return nRet1;
	}

}

int WashIOOpenClose(int bOn) // 清洗 刀头 开/关
{
	//int i;
	int nRet = TRUE;
	if(MachineModel == GLK_MACHINE)	return SUCCEED;	// GLK 则 无操作
	if(bOn)
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3 != UPBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运动 结束
			nRet = SetSP2Out(3,UPBLADEIOLEVEL); // 返回 0, 1, 槽升起, 不能用于 BKM1
			FPGA_DELAY(100000);	// 0.1S
		}
	}
	else
	{
		if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3 != DOWNBLADEIOLEVEL)
		{
			WaitQueueEmpty(2000000);	// 等运动 结束
			nRet = SetSP2Out(3,DOWNBLADEIOLEVEL);	//返回 0, 1, 槽 落下
			FPGA_DELAY(100000);	// 0.1S
		}
	}
	if(!nRet)	return QUEUEOVER;	// 返回 队列 满
	return SUCCEED;
}

//#define BKMTEST
//U16  BKM_HeadNum=0;		// 机头选通号
//U16  BKM_HeadNumlast=0; // 用于暂停 状态保存
//U16  BKM_HeadNumlastlast=0;
bool GetSelectMHeadData(int HeadNum) // 在SP2OUT1,2,3,4中,将 HeadNum 设为 1 其它设为 0
{
	switch(HeadNum) // 托板号
	{
		case 1:

			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= 0;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= 0;
			break;
		case 2:

			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= 1;
			//MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL3	= 0;
			break;
		default:
			return 0;
	}
	return 1;
}
#define SELECT_X1 1
#define SELECT_X2 2
#define SELECT_X1_X2 3
bool TK3SSelect(int x) //SetSP2Out(1) , SetSP2Out(2)返回真假 TK3S MotionReset 用
{
	int nRet;
	switch(x)
	{  // 0 表示开连动
		// 注: 送 1 表示 连通 , 输出 电压 为 0 ,
		// 需 电压开通则需要 DSP 输出 0 ,
		case SELECT_X1:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= 1;	//0; // 关 连动
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= 1;	//0; // 选 x1
			break;
		case SELECT_X2:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= 1;	//0; // 关 连动
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= 0;	//1; // 选 x2
			break;
		case SELECT_X1_X2:
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1	= 0;	//1; // 开 连动
			MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2	= 1;	//0; // 选 x1
			break;
		default:
			break;
	}
	nRet = WriteSP2OUT(NEEDDELAY);
	return nRet;
}

bool SelectMHead(int HeadNum) // 在SP2OUT1,2,3,4中,将 HeadNum 设为 1 其它设为 0
{
	int nRet;
	if(GetSelectMHeadData(HeadNum)) // 有数据
	{
		nRet = WriteSP2OUT(NEEDDELAY);
		return nRet;
	}
		return 1;
}



#define  GALVO_OffsetX  32768 //32767  //HOMEX OFFSET
#define  GALVO_OffsetY  32768 //32767  //HOMEY OFFSET
int SetXY2_HomePos( int times_ms,int bIni) // can't disable interrupt  (int Xpos,int Ypos) // 设置振镜XY2 基准点
{

	int nRet = SUCCEED;
	int cnt = times_ms/50;
	int bset = 0;
	//U16 lastZhome = ZHomePos;
	//U16 ZHomePos1; // = ZHomePos;
	XHomePos = GALVO_OffsetX; //Xpos;
	YHomePos = GALVO_OffsetY; //Ypos;
	ZHomePos = CombinData(&m_Para.ExpandPara[27],2); //UNITS:US 返回 无符号数  CombinDataInt

	nRet = XY2PosToFpga(XHomePos,YHomePos,ZHomePos);	// 写入 FPGA

	//-------- 重写 -----------
	if( bIni ){
		DELAY_US(50000);
		while(XY2CoorChk(XHomePos,YHomePos))
		{
			bset = 1;
			if(cnt-- <= 0)  break;
			nRet = XY2PosToFpga(XHomePos,YHomePos,ZHomePos);	// 写入 FPGA
			if(!bIni) break;
			DELAY_US(50000);
		}
		if(bset)  printf(" Correct ");
		if(!XY2CoorChk(XHomePos,YHomePos))  printf(" LaserOrg_Succ ");
		else								{ ESTOP0; printf(" LaserOrg_Fail "); }
	}else{
		if(dspstatus == DSPIDLE)  // 重写
		{
			DELAY_US(50000);
			while(XY2CoorChk(XHomePos,YHomePos))
			{
				bset = 1;
				if(cnt-- <= 0)  break;
				nRet = XY2PosToFpga(XHomePos,YHomePos,ZHomePos);	// 写入 FPGA
				if(!bIni) break;
				DELAY_US(50000);
			}
			if(bset)  printf(" Correct ");
			if(!XY2CoorChk(XHomePos,YHomePos))  printf(" LaserOrg_Succ ");
			else								{ ESTOP0; printf(" LaserOrg_Fail "); }
		}
	}

	Absx = 0L;
	Absy = 0L;
	Absz = 0L;
	Absu = 0L;
	Absv = 0L;
	Absw = 0L;

	return nRet;
}


int ReSetXY2_HomePos() //  can't disable interrupt  (int Xpos,int Ypos) // 设置振镜XY2 基准点
{
	int nRet = SUCCEED;
	//U16 zhome = CombinData(&m_Para.ExpandPara[27],2); //UNITS:US 返回 无符号数  CombinDataInt
	//if(zhome != ZHomePos )
	{
		nRet = SetXY2_HomePos(1000,0); // 2s
	}
	return nRet;
}
//{
//	int nRet = SUCCEED;
//	XHomePos = GALVO_OffsetX; //Xpos;
//	YHomePos = GALVO_OffsetY; //Ypos;
//	ZHomePos = CombinData(&m_Para.ExpandPara[27],2); //UNITS:US 返回 无符号数  CombinDataInt
//	//ClrQueueFpgaCmd(); // 清除 队列型指令
//	//SetClrOut(2,0);  // 送料清 0
//	SynByAxisL(Mv0);
//	DELAY_US(100000); // 等待  0.5S
//	nRet = XY2PosToFpga(XHomePos,YHomePos,ZHomePos);	// 写入 FPGA
//
//	//XY2CoorChk
//	Absx = 0L;
//	Absy = 0L;
//	Absz = 0L;
//	Absu = 0L;
//	Absv = 0L;
//	Absw = 0L;
//
//	return nRet;
//}

//int W_Dir = 0;
//void SetAxisWDir(int bReverse)
//{
//	if(bReverse)  	TransPara.dtzpls = -10;	// 设置反方向
//	else			TransPara.dtzpls = 10;	// 设置正方向
//}

//------------------------复位运---------------------------------
//复位运动
I16  MotionReset(F32 MaxVel,bool bRealt,int bHigh ) // bHigh 表示只复位到 高度 再返回
{
	bool bReal;
	int nRet;
	CPU_SR_ALLOC();

	//-----------------------------------
	bZreset = bXYreset = bUreset = FALSE;
	MachineRdy = 0;		//机器未准备好
	//----报警 检测电机 --------------
	if((nRet = GetAlarm()) != SUCCEED) //清警报 z,u 警报
	{
		ClearHeadMotorError();	// 清 机 头 警 报
	}
	if(bBarrier)		return DSPBARRIER;		//障 碍 物
	bErrorSaved = 1;	// 复位时需 允许 保存出错码
	DisableInterrupt;
	bInterruptErrSaved = 0;	//位时, 清 中断 出错码的保存 , 以保存出错码
	EnableInterrupt;
	//-------------------------------------
	bReal = bRealTime;
	bRealTime = bRealt;		//
	DELAY_US(200000);	//0.2S

	if(MaxVel > MAbsMaxvel) MaxVel = MAbsMaxvel;
	IOPenUp();		// 抬 起 所
	//----------------------------------------------
	//added by wuyj 2011.2.1
	SetMotorDir(X_dir,Y_dir,Z_dir,0,0,W_dir,0,0,0,0);  // MotionReset 运动复位 时 方向  设定   x1,y,z,x2
	//------------锁电机 与 XConnectU 联动信号 的 设定----------------------------
	SetMotorCtrl(ALLMOTOR,1,0,0,0); //次 reset,   preMotion	//锁所有 电机
	SetFpgaDelay(200000); //200ms
	SetXConnectU(0,NOTDIRX2);	//不联动
	Mv0 = MINVEL;
	DELAY_US(500000);	//0.5S

	//----锁电电后检测电机 --------------
	nRet = GetAlarm();
	if(nRet != SUCCEED)	goto FailOut;//报 警 则 返 回

//	//------x,y,z,u轴复 位------------v,w无---------------------
	{
		int bFly;
		OnOffFlayCutting(0,&bFly); // 关飞行切割， 清除 送料脉冲
		StartXY2_100(); // 开启 XY2_100 振镜控制

		//-------x,y,z复位 0 ---- uvw 直接清 0 -------------
		DELAY_US(200000); // 等待  0.2S
		SetXY2_HomePos(1000,1); //(0,0); // 设置振镜XY2 基准点(0,0,6000)
		OnOffFlayCutting(bFly,&bFly); // 恢复飞行切割

//		Absx = 0L;
//		Absy = 0L;
//		Absz = 0L;
//		Absu = 0L;
//		Absv = 0L;
//		Absw = 0L;

		// --------------------------
		if(nRet != SUCCEED)		goto	FailOut;
		bXYreset = TRUE;
		bZreset = TRUE;
		bUreset = TRUE;
	}

	ClrAllEncoderCounter();		// MotionReset 清编码器 伺服 电机
	ClrMotionVarPosition();		//复位后,  MotionReset 清座标值
	if(bBarrier)		// 障 碍 物
	{
		nRet = DSPBARRIER;
		goto FailOut;
	}
//succeed:
	MachineRdy = 1;		//机器准备好
	WaitQueueEmpty(2000000);
	DELAY_US(10000);
	bRealTime = bReal;	//恢复

	return SUCCEED;

FailOut:
	printf("\n Reset False!");
	MachineRdy = 0;		//机器未急
	WaitQueueEmpty(2000000);
	DELAY_US(10000);
	bRealTime = bReal;	//恢复

	return nRet;	//ALMOREMEGENCY; //return Alarm_Deal();
}


//------------ 初始化 边走边裁 时 送料 变量 --------------
void IniTransferWithCut_ini(I32 distance_pps)  // 边走边裁初始化  distance TransferCoor_W
{
	F32 tmp;
	F32 vel,acc;
	F32 acc_distance,Yun_Sx;
	F32 vmax,yun_t,acc_t;
	int bYun;

	//------- 取 联 动 移 ?速 度 ---------------
	tmp = m_Para.ExpandPara[56]; //鬃毛毡 横梁联动移动速度 units: mm
	if(tmp > 150)	tmp = 150;
	vel = FtoINT(tmp/Precision);// 边走边裁
	if(vel < STARTVEL) vel = STARTVEL;

	//-------加速度 acc 的计算-------------------
	acc = FtoINT(vel/10.0);	// 2s 加速到最高
	if(acc < 100) acc = 100;

	//----- 距离限止 速度 vel -------------------
	distance_pps = labs(distance_pps);	// 只能为正
	acc_distance = distance_pps/3.0;
	vmax = sqrt(20.0*acc*acc_distance);	// 需 以 10倍加速度 计算，结束才正确
	vel = min(vmax,vel);
	if(vel < STARTVEL) vel = STARTVEL;

	//-------- 计算加速度 距离 --------------
	bYun = 0;	// 匀速标志
	if(vel < (STARTVEL+500)){
		bYun 			= 1;
		acc_distance 	= 0.0; // 加速　距离设为0
		Yun_Sx 			= distance_pps;
		yun_t 			= distance_pps/vel;
		acc_t 			= 0.0;
	}else{
		acc_distance 	= FtoINT(vel*vel/(acc*10*2.0)); // vel*vel/2as , a 需 10 倍计算
		bYun 			= 0;
		Yun_Sx 			= (distance_pps - acc_distance*2);
		yun_t 			= Yun_Sx/vel;	// 匀速时间
		acc_t 			= vel/(acc*10);	// 加速度时间
	}
	//-------------保存 变量 值--------------------
	TransferCoor_W.TransferLen_PPS	 	= distance_pps;	// 送料长度
	//TransferCoor_W.W_Transfer_PPS  		= 0L;			// 已走长度，联动用
	TransferCoor_W.RealSpeed_pps		= 0.0;			// 实际速度
	TransferCoor_W.Rdy_TransferLen_PPS	= 0L;			// 实际已送料距离，计算下一段用
	TransferCoor_W.vel				 	= vel;			// 最终速度
	TransferCoor_W.acc					= acc;			// 加速度
	TransferCoor_W.AccDistance_pps		= acc_distance;	// 加速距离
	TransferCoor_W.bYun					= bYun;			// 匀速标志
	TransferCoor_W.Yun_Len_PPs  		= Yun_Sx;	// 匀速距离
	TransferCoor_W.Transfer_tx			= 0.0;			// 送料已用时间
	TransferCoor_W.TransferAcc_t		= acc_t;		// 加速度时间
	TransferCoor_W.TransferDec_tp		= acc_t+yun_t;
	TransferCoor_W.bIni 				= 1; 			// 已初始化
	TransferCoor_W.bFinish				= 0;			//完成标志清 0
	TransferCoor_W.bPause				= 0;			// 暂停标志清0
	TransferCoor_W.thisPN_RdyTransferLen_pps = 0L;		// 本次送料 已走长度值
	TransferCoor_W.bFZ1MotorStart		= 0;
	TransferCoor_W.bTransferStart		= 0;

}




I32 GetManbite_W_A(F32 dt) // 取 W 的值
{
	F32 distance;
	I32 dw = 0L;
	F32 acc,vel,tx,vx,ddt,tall;
	F32 AccSx,YunSx,DecSx;
	// vel = v0 + a*dt  ds= v0*dt + a*dt*dt/2 // 加速段
	// vel = vel		ds= vel*dt
	if(!TransferCoor_W.bIni)	{ ESTOP0; return 0L; }
	if(dt <= 0.0)  { ESTOP0; return 0; }
	if(TransferCoor_W.bPause)	return 0;	// 已暂停
	if(!TransferCoor_W.bTransferStart) return 0;	// 边走边裁 未启动 则 返回 0
	if(TransferCoor_W.Rdy_TransferLen_PPS >= TransferCoor_W.TransferLen_PPS ) 	{ TransferCoor_W.bFinish = 1;  }	// 设已完成标志
	if(m_Pause && TransferCoor_W.RealSpeed_pps <= STARTVEL) 					{ TransferCoor_W.bPause = 1; 	return 0; }
	if(TransferCoor_W.bFinish == 1)	{ return 0L;	} // 已完成


	//--------- 计算 时间 ---------
	TransferCoor_W.Transfer_tx += dt;
	tx 	= TransferCoor_W.Transfer_tx;	// 时间点
	acc = TransferCoor_W.acc*10.0;
	if(m_Pause)	acc = 400000;	// 400K *= 10;	// 暂停，10 倍 减 加速度
	vel = TransferCoor_W.vel;	// 预定 送料速度

	//-------- 计算 距离 ---------------------
	vx = vel;
	if(TransferCoor_W.bYun ){	// 匀速
		if(m_Pause)  TransferCoor_W.bPause = 1;	// 下一周期 结束
		distance = FtoINT(vel * tx);
		if(distance >= TransferCoor_W.TransferLen_PPS ) {
			distance = TransferCoor_W.TransferLen_PPS;
			TransferCoor_W.bFinish = 1;	// 设已完成标志
		}
		dw = distance - TransferCoor_W.Rdy_TransferLen_PPS;
		vx = vel;
	}else{ // 有 加减速

		if(m_Pause){ // 暂停 时距离 计算
			vx = TransferCoor_W.RealSpeed_pps;	ddt = vx/acc; if(dt > ddt) dt = ddt; // 实际速度
			dw = FtoINT(vx*dt - acc*dt*dt/2.0) ;
			if(dw < 0.0)  dw = 0.0;
			vx = vx - acc*dt;
		}
		else if(tx < TransferCoor_W.TransferAcc_t)	// 加速度
		{
			YunSx = 0.0;
			AccSx = FtoINT(acc*tx*tx/2.0);	// 加速距离
			DecSx = 0.0;
			vx 	=  acc*tx;
			distance = AccSx + YunSx + DecSx;
			dw = distance - TransferCoor_W.Rdy_TransferLen_PPS;
		}else{ // 超出 加速段
			if(tx < TransferCoor_W.TransferDec_tp) // 在匀速段
			{
				YunSx = FtoINT((tx - TransferCoor_W.TransferAcc_t) * vel);
				AccSx = TransferCoor_W.AccDistance_pps;
				DecSx = 0.0;
				vx = vel;
				distance = AccSx + YunSx + DecSx;
				dw = distance - TransferCoor_W.Rdy_TransferLen_PPS;
			}else{	// 减速段
				tall = TransferCoor_W.TransferDec_tp + TransferCoor_W.TransferAcc_t*2.0;
				YunSx = TransferCoor_W.Yun_Len_PPs ;
				AccSx = TransferCoor_W.AccDistance_pps;
				if(tx <= tall){
					ddt = tx - TransferCoor_W.TransferDec_tp;
					DecSx = FtoINT(vel*ddt - acc*ddt*ddt/2.0) ;
					vx = vel - acc*ddt;
				}else{
					DecSx = TransferCoor_W.AccDistance_pps;
					vx = 0.0;
				}
				distance = AccSx + YunSx + DecSx;
				dw = distance - TransferCoor_W.Rdy_TransferLen_PPS;
				if(distance >= TransferCoor_W.TransferLen_PPS )  TransferCoor_W.bFinish = 1;	// 设已完成标志
			}
		}
	}
	//--------为下一次计算准备 ------------------------------
	TransferCoor_W.thisPN_RdyTransferLen_pps += dw;		// 本次送料已走长度
	//TransferCoor_W.W_Transfer_PPS  		+= dw;			// 已走长度，联动用
	TransferCoor_W.Rdy_TransferLen_PPS	+= dw;			// 实际已送料距离，计算下一段用
	TransferCoor_W.RealSpeed_pps		= vx;			// 实际速度
	if(TransferCoor_W.Rdy_TransferLen_PPS >= TransferCoor_W.TransferLen_PPS ) 		{ TransferCoor_W.bFinish = 1; 	}	// 设已完成标志
	if(m_Pause && TransferCoor_W.RealSpeed_pps <= STARTVEL) 						{ TransferCoor_W.bPause = 1; 	}

	return -dw;
}


F32 GetManbiteCurrentVel()
{
	I32 Speed = TransferCoor_W.RealSpeed_pps;
	if(Speed < STARTVEL)  Speed = STARTVEL;
	return Speed;
}

//int IsManbiteWithMove()
//{
//	if(!TransferCoor_W.bIni )	return 0;
//	if(TransferCoor_W.bFinish)	return 0;
//	if(TransferCoor_W.bPause)	return 0;	// 已暂停，不能送料
//	if(TransferCoor_W.TransferLen_PPS <= TransferCoor_W.Rdy_TransferLen_PPS )	return 0;
//	return 1;
//}


long GetManbiteWithMove_remdistance()
{
	long dw;
	if(!TransferCoor_W.bIni )	return 0;
	if(TransferCoor_W.bFinish)	return 0;
	if(TransferCoor_W.TransferLen_PPS <= TransferCoor_W.Rdy_TransferLen_PPS ) { ESTOP0; TransferCoor_W.bFinish = 1;	return 0; }

	dw = TransferCoor_W.TransferLen_PPS - TransferCoor_W.Rdy_TransferLen_PPS;
	if(dw < 0L)   { ESTOP0; dw = 0L; }
	return dw;

}


//void StopandCombinAbsxandCoorW()	// 切割退出时使用。  关闭边走裁，合并 X 与 W 的座标
//{
//	CPU_SR_ALLOC();
//
//	BianZhouBianCaiSet(0);			// 关闭边走边裁
//	//TransferCoor_W_bak = TransferCoor_W;	// 备份
//	//TransferCoor_W_bak.bPause = 0;
//
//	DisableInterrupt;
//	Absx_val -= TransferCoor_W.Rdy_TransferLen_PPS;	// 还原 X 在裁床上的座标值
////	TransferCoor_W.Rdy_TransferLen_PPS = 0L;
//	EnableInterrupt;
//	StoporOnFZ1motor_BianZhouBianChai(0);	//切割退出时使用。 关闭 收料
//}
//
//void StartBianZhouBianChai() 		// 再次切割时使用。  开始 边走边裁
//{
//	//TransferCoor_W = TransferCoor_W_bak;	// 恢复
//	if(!IsManbiteWithMove())	{ ESTOP0; }
//	StoporOnFZ1motor_BianZhouBianChai(1);	//再次切割时使用。 开启收料
//	BianZhouBianCaiSet(1);			// 开始边走边裁
//}

I32 ConvertMachineRangeToAbsx(I32 rangepps)	// 裁床 范围 座标 转换为 Absx (边走边裁的)
{
	return rangepps;
}
//{
//	if(TransferCoor_W.bIni ){
//		I32 dw 		= TransferCoor_W.Rdy_TransferLen_PPS; // 已送料  W 长度值 pps
//		I32 PNxe 	= rangepps + dw;	// 将 xe 换算为 PN 后的座标
//		return PNxe;
//	}else{
//		return rangepps;
//	}
//}


I32 ConvertFilecoorToAbsx(I32 xepps)	// 将 文件座标 转换 为 absx 座标
{
	return xepps;
}
//{
//	if(TransferCoor_W.bIni ){
//		I32 dw = TransferCoor_W.TransferLen_PPS ; // 未到位 的 W 长度值 pps
//		I32 PNxe = xepps + dw;	// 将 xe 换算为 PN 后的座标
//		return PNxe;
//	}else{
//		return xepps;
//	}
//}

I32 ConvertAbsxToFilecoor(I32 abspps)	// 将 Absx 转换为 文件座标
{
	return abspps;
}
//{
//	if(TransferCoor_W.bIni ){
//		I32 dw = TransferCoor_W.TransferLen_PPS ; // 未到位 的 W 长度值 pps
//		I32 PNxe = abspps - dw;	// 将 xe 换算为 PN 后的座标
//		return PNxe;
//	}else{
//		return abspps;
//	}
//}


I32 ConvertAbsxToMachinePoint(I32 absx) // 还原 Absx 为 裁床的位置值，返回还原前的值
{
	return absx;
}
//{
//	if(TransferCoor_W.bIni ){
//		absx -= TransferCoor_W.Rdy_TransferLen_PPS;	// 还原 X 在裁床上的座标值(位置值）
//	}
//	return absx;
//}
//
//
//int IsPNWithCuttingFinish()
//{
//	int nRet =(TransferCoor_W.bFinish && TransferCoor_W.bIni);
//	return nRet;
//}

int IsFz1MotorOn()
{
	return TransferCoor_W.bFZ1MotorStart;
}

extern int FZ1motorOnOff(int bOn); //io16 + 通信, FZ1 收料信号. 开 /关 辅助送料电机
//void StoporOnFZ1motor_BianZhouBianChai(int bOn)	// StoporOnFZ1motor_ByAssistant 边走边裁 之 关闭 收料 电机，bPN_WMove = 0;	// 清除 边走边裁 的 PN 指令
//{
//
//	if( TransferCoor_W.bFZ1MotorStart != bOn )	FZ1motorOnOff(bOn); //边走边裁只 关闭 收料
//	TransferCoor_W.bFZ1MotorStart = bOn;
//
//}



#define ENABLEXY2_100 1
#define WRITEFPGA 1
int freshLaserPara()  // 参数刷新
{
	int nRet;
	if(m_Para.ExpandPara[45]) FlyCutPara.bXChange = 1;
	else					  FlyCutPara.bXChange = 0;
	nRet = SendSigleAxisPara_XY2_100(&FlyCutPara,0); //齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。
	return nRet;
}
int StartXY2_100() // 开启 XY2_100 振镜控制, 复位
{
	int nRet = SUCCEED;
	//if(m_Para.ExpandPara[45]) FlyCutPara.bXChange = 1;
	//else					  FlyCutPara.bXChange = 0;
	FlyCutPara.bXY2_100_en = ENABLEXY2_100; // 允许 XY2_100
	nRet = SendSigleAxisPara_XY2_100(&FlyCutPara,0); //齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。
	return nRet;
}
int OnOffFlayCutting(int bOnFly,int *boldFly) // 开关 飞行切割， 进入主程序前 调用
{
	int nRet = SUCCEED;
	if(boldFly)	*boldFly = FlyCutPara.bFlyCut;
	//if(m_Para.ExpandPara[45]) FlyCutPara.bXChange = 1;
	//else					  FlyCutPara.bXChange = 0;
	FlyCutPara.bFlyCut = bOnFly; // 飞行切割
	nRet = SendSigleAxisPara_XY2_100(&FlyCutPara,0); //齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。
	return nRet;
}

int OnFlyingFileTrigger() // File Trigger
{
	int nRet = SUCCEED;
	nRet = SendSigleAxisPara_XY2_100(&FlyCutPara,1); //File Trigger
	return nRet;
}

int bSignWait = 0;	// 信号等待状态
//int bSoftWait = 0, bHardWait = 0;
extern void SetBits(U16 *ucByte,U16 bitno,int Value,int bitcnt);
extern int logicXYcnt;
extern long LogicDataXY[3][203];
int waitsigncnt = 0;
I32 WaitPos = 0L;

I32 GetCurrentFpgaAbsx()
{
	I32 absx = Absx;
	if(FpgaVersion >= 211  )
	{
		if(X_dir) {  // 硬触发， 软触发 都需要董切换软件
			absx = GalvoX - XHomePos;
		}else{
			absx = XHomePos - GalvoX ;
		}
	}
	return absx;
}

int WaitForSign(int bSoft,I32 Softpps)	// 等待信号触发
{
	int bWait = 1;
	int nRet = SUCCEED;
	int signal = bSoft;
	int i;
	//int bFinishflag;
	CPU_SR_ALLOC();


	logicXYcnt = 0;
	bSignWait = 1;// for debug
	//---------------------------------
	//printf(" W_0 ");
	if(!FlyCutPara.bFlyCut) {
		bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
		return SUCCEED; // 未开飞行 模式 则忽略 等待
	}

	//----- 等队列 空 ------------------------
	//printf(" W_1 ");
	WaitQueueEmpty(1000000);  // 等队列 空
	if(m_bStop) {
		bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
		return CANCEL;
	}// 取消 则返回

	//----- 检测 等待信号 是否正常 ------------------------
	if(FpgaDataBlock.FpgaError.bit.WaitStart) {
		ESTOP0;
		printf(" Wait_ERR ");
		DELAY_US(100000); // 100ms
		ClrFPGAWaitStartFlag(0); // 先 清除 FPGA的 WaitStart 标志。 返回 SUCCEED,QUEUEOVER
	}

//	//------- 文件 等待 分支 -----------------
//	if(bOpera != 0 && bOpera != 2) {
//		nRet = WaitForFileSign(bOpera); // 0表示 非文件， 2 表示 文件 等长度
//		bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
//		return nRet;
//	}

	//------- 设置 等待信号 -------------------
	if(bSoft)	printf(" W_S1 ");
	else 		printf(" W_H1 ");
	nRet = FPGAWaitForTrigger(!signal,signal,Softpps);	// 发送等待信号
	if(nRet != SUCCEED) {
		bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
		return nRet;
	}

	//------- 等待 Wait signal 指令执行 ，查找 WaitStart 信号---------------
	i = 0;
	do{
		OSTimeDly(1);	 // 等待 2ms  DELAY_US(2000);
		i++;
		//if(i == 2) TransJianShuSet(2); //2 表示 正常 送料速度
		if(i%1000 == 10)	printf(" Wait_WHStart_Mess") ; //等 “等待”信号 标志
		if(m_bStop){   // 需终止命令 ，使用 0x8b 命令
			ClrQueueFpgaCmd(); // 清除 队列型指令 使用 0x8b，0x8a 命令
			bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
			return CANCEL; // 返回 取消
		}
	}while(!FpgaDataBlock.FpgaError.bit.WaitStart);  // 只要正在执行命令则退出，不需要等到信号

	//-----------------------------------
	if(bSoft)	printf(" W_S2 ");
	else 		printf(" W_H2 ");

	//------- 清 除 WaitStart 信号  0x09 命令 ---------------
	nRet = ClrFPGAWaitStartFlag(0); // 清除 FPGA的 WaitStart 标志。 返回 SUCCEED,QUEUEOVER
	if(nRet != SUCCEED) {
		bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
		return nRet;
	}
	//--- 标志  先清 0 ------
	DisableInterrupt;
		if(bSoft)  	SetSoftWaitFinish(0); //FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.SoftWaitFinish = 0;  //(bLaserOn & (1L<<8))
		else		SetHardWaitFinish(0); //FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.HardWaitFinish = 0;
	EnableInterrupt;
	//OSTimeDly(3);	 // 等待 6ms, 数据刷新时间

	//-------- 等待 Wait 完成 ----------------
	i = 0;
	if(bSoft)  	bWait = !bSoftWaitFinish; // !FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.SoftWaitFinish ;
	else		bWait = !bHardWaitFinish; // !FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.HardWaitFinish;
	while(bWait)
	{
		if(m_bStop){   // 需终止命令 ，使用 0x8b 命令
			//ESTOP0;
			ClrQueueFpgaCmd(); // 清除 队列型指令 使用 0x8b，0x8a 命令
			bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
			return CANCEL; // 返回 取消
		}
		//ESTOP0;
		OSTimeDly(1);	 // 等待 2ms  DELAY_US(2000);
		if(bSoft)  	bWait = !bSoftWaitFinish; //!FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.SoftWaitFinish ;
		else		bWait = !bHardWaitFinish; //!FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.HardWaitFinish;
		i++;
		if(i%1000 == 10)	printf(" Waitting_Flag ") ; //等 “等待”信号 标志
	}
	if(signal)	printf(" W_S_end ");
	else 		printf(" W_H_end ");

	//----- 座标变换 ---等待时，W 座标只转移到 X 上，所以需要 变换 ----------
	//DELAY_US(10000);
	//ESTOP0;
	// X_dir  GalvoX == XHomePos + Absx; or  GalvoX == XHomePos - Absx
	if(waitsigncnt == 0)	{ WaitPos = GalvoX; } waitsigncnt++ ; //for debug
	if(GalvoX != WaitPos)  ESTOP0;//for debug
	WaitPos = GalvoX;//for debug
	Absx = GetCurrentFpgaAbsx();

	//------- 返回 成功 ----------------
	bSignWait = 0; /*bSoftWait = 0; bHardWait = 0; */ // 清除信号等待状态标志， 解码程序 使用
	return SUCCEED;
}

int bWaitPC = 0;
//I32 GalvoBoth_bak,GalvoX_bak,GalvoW_bak;
int WaitForFileSign(I32 Softpps,int bOpera)	// 等待信号触发
{
	int nRet = SUCCEED;
	//int bFinishflag;
	CPU_SR_ALLOC();


	switch(bOpera)
	{
	case 1:
		bSignWait = 1;// for debug
		DisableInterrupt;
		bWaitPC = 1;
		EnableInterrupt;
		do{
			OSTimeDly(1);	 // 等待 2ms  DELAY_US(2000);
		}while(bWaitPC);  // GALVO_CUT 命令 会 清除  bWaitPC，

		nRet = OnFlyingFileTrigger();
		bSignWait = 0; //for debug  等待时做互斥
		break;  //等待PC 触发
	case 2: nRet = WaitForSign(1,Softpps); 	return nRet;  //等待长度
	case 3: nRet = WaitForSign(0,0); 		return nRet;	//等待硬件触发
	case 4: nRet = OnFlyingFileTrigger(); 	break;	//立即散发
	default:  return FALSE; // 直接返回 成功
	}

	//----- 座标变换 ---等待时，W 座标只转移到 X 上，所以需要 变换 ----------
	DELAY_US(10000); // wait 10ms
	//ESTOP0;
	// X_dir  GalvoX == XHomePos + Absx; or  GalvoX == XHomePos - Absx
	if(waitsigncnt == 0)	{ WaitPos = GalvoX; } waitsigncnt++ ; //for debug
	if(GalvoX != WaitPos)  ESTOP0;//for debug
	WaitPos = GalvoX;//for debug
	Absx = GetCurrentFpgaAbsx();

	return nRet;
}
//int bWaitPCforFileLoop = 0;
//int WaitForFileSign(I32 Softpps,int bOpera)	// 等待信号触发
//{
//	int nRet = SUCCEED;
//	nRet =  WaitForFileSign_A( Softpps, bOpera);
//	bWaitPCforFileLoop = 0;
//	return nRet;
//}

// 设置 振镜 默认参数
int SetGalvoParatoFpga() // 设置 振镜 默认参数
{
	int nRet = OnOffFlayCutting( FlyCutPara.bFlyCut ,0); 	//FLYCUT_ON 开 启 飞行切割

	return nRet;
}

I32 GetFlyDistancePPs(F32 xmm) // mm-->fly_pps
{
	I32 flypps;
	if(FpgaVersion < 210)
	{
		// sxypps = flypps * nGearRatio /32768
		// flypps = sxypps * 32768/nGearRatio
		F32 sxypps = fabs(xmm/Precision);
		F32 bbi = FlyCutPara.nGearRatio;
		ESTOP0;
		if(bbi < 100.0) { ESTOP0; bbi = 100.0; }
		flypps = FtoINT(sxypps * 32768.0/bbi);
	}
	else
	{
		//F32 fw = 4.828/3.616;// 为保证 新旧比例一致 ， new4.828 = old 3.616
		//flypps = xmm/Precision *fw ;  // mm->pps
		flypps = xmm/Precision  ;  // mm->pps
	}
	return flypps;
}

//extern int PointMove(long x,long y,float vel,F32 acc,int bSacc); //x,y units:0.01mm
//extern int SetGalvoPositionCompData(U16 Xpls,U16 Ypls,U16 Zpls,int compx,int compy,int compz ); // Xpls,Ypls,Zpls 点的补偿量，需是 1024 的整数倍
int bdebugpwm = 1;



//-------- the end ----------
//-------- the end ----------
//-------- the end ----------
//-------- the end ----------
//-------- the end ----------
