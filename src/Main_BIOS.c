/**********************************************************************
* File: Main_BIOS.c
* Devices: TMS320F2833x
* Author: wuyj
**********************************************************************/
#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "XintForspi.h"
//#include "include\CommandDataDef.h"
#include "include\Type_def.h"
#include "include\extern_virtual_main.h"
#include "string.h"
#include "ShowMessage.h"
#include "filecom.h" 

#include <math.h>
#include <C28x_FPU_FastRTS.h>

////////////////////////////
#include "CutIOdef.h"
//---------------------------
#include "DSP2833x_Globalprototypes.h"   
#include "kory_COMMAND.h"
#include "EnCodeHPGL.h"
//-----------------------------
//#include "states.h"
#include  <os.h>
#include "Display_cut.h"
#include "KoryComm.h"
#include "mb.h"

//---------------------------
#pragma CODE_SECTION(init_zone7, "internalMemFuncs") 

//-------------------
int bChkWaitCmd = 0;
void LaserPowerUp(); // 激光电离
extern char TableCharsIni();
extern void TransJianShuSet(int VelClass); // 送料 减速调整

//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒
extern int ManbiteWithMoveAdjust();	// 边走边裁 调试
extern int testzip();
extern void IniSigleAxistoContinuePls();	// 打开 单轴 送料 脉冲开关，设置 单轴 送料 以连续 方式工作
extern int SetXY2_Position(long Xpos,long Ypos,long Zpos);	// 使用定位前，请先关闭 飞行切割模式，否则X轴位置不正常
extern void SetTiDu_Vt(F32 StartDis_mm,F32 EndDis_mm,int startPercent,int endPercent,F32 vmaxpps,TiDuVar_vel *pTiDu);
extern int LaserPLSwideSet(U16 plswide); // 设置 脉宽
extern int  WriteLaserFrequency(U32 Freq); // 写光纤激光出光频率
extern int ClrQueueFpgaCmd(); //int CancelQueueFpgaCmd(); int NormQueueFpgaCmd();
extern bool SetMotorDir(bool Motor1,bool Motor2,bool Motor3,bool Motor4,bool Motor5,bool Motor6,bool Motor7,bool Motor8,bool Motor9,bool Motor10);

extern void GetLaserPWM_byTiDu_Pwr( );  // 取 激光功率参数，pwm_T,mint 到 laserPara 中
extern int IsLaserOn();
extern int OnlyLaserEnFlagOn_ini(int bOn); // 开激光使能， 但不出光
extern void OffsetOrginSet();

extern 	int SetGalvoParatoFpga(); // 设置 振镜 默认参数
extern void SigleAxisTest();

extern TiDuVar_vel TiDu_Vt ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;
extern U16 X_dir,Y_dir,Z_dir,W_dir;
extern int bWirte_W_dir ; // W_dir 写 FPGA 标志

//-----------------------
bool IniEEpromShadow(void);
void SetRedGreenFlash(int LightTime,int DarkTime);	//
void SetAlarmFlash(int LightTime,int DarkTime);	//
void ClrAlarmFlash(void);	// 娓呮姤璀 闂儊
void WaitToCancel();
int SetAlarmStatus(int ErrorCodeNo,int lighttime,int darktime);	// 璁剧疆 鎶ヨ
int SetDspstatusClrErr(int statusno); // 璁剧疆 闈
void FlagRepDisp(int bF); 


//--------------------
extern LaserData laserPara; // 激光参数

//------------------------------
extern int GLKShiNengKeyStatus;
extern int ctrbit[];
extern int bCanOpenStart;
extern int bManualSocketUp;
extern int MillType;
extern int bStackDisp;
extern PointLaserMove ManualLaserPoint;

//extern int bCHKSameCoor;

//----------------------------
extern int ColdAirGun();
//extern void DustOpenClose(int bOpen); // 开关 吸 尘器, 喷油
extern 	int IsAkiAdcError(); //AdcVal.ch0
//extern int SetYalaopangPressure(int bDirect,int bUp); // 设置 压料盘压力
extern int ReadGPRSVersion(); // 取 GPRS 版本号
extern  int GetBitValue(U16 *ucByte,U16 bitno);
extern int GetGLKMachineModel();
extern void	LineLifeTestIni();  //
//extern int GetBladebDz(int socketno,int subindex);
//extern int GetCurrentMainSocketbyIndex();  // 鍙 pen,redlight,camera
extern int IsCurrentSocketIOCtr();	//
extern 	F32 GetCutDirection(F32 dx,F32 dy); //杩斿洖z杞
extern  F32	GetMinDz(f32 zt);
extern int  GetBladebDir(int socketno,int subindex); // 鍙栧垁		//---- 鏃嬭浆鏂瑰悜 --------

extern void CreateCanOpenTsk(void);  // 寤 CAN OPEN 閫氫俊绾
extern void ClearAllKeyFunc();
extern void FetchWRPara(int *pbEnR,int *pbEnW);
extern void EnableWRPara(int bEnread,int bEnwrite);	// 鍏佽/绂佹 璇诲啓鍙傛暟
extern void InitialSCICToCom();	// scic 鎵嬫搷鍣ㄥ垵濮嬪寲
extern void SetFileReceiveFlag(int bEnable);
extern void CreateTimeDispatch(void );	// 鍚姩 閿壂鎻
extern void XYChange_handler(void); //
//extern void canOpenStart();	// 鍚姩 canopen
extern void InitialCanCom(void);	// 鍒濆 CAN 閫氫俊
extern void canopeninit(U32 bitrate,unsigned char Setnodeid,unsigned char);
extern int CreateSPICBoard_Tsk(); //  C_Board
extern int ScibStrToScibOut_Tsk(); // scib disp

//--------------------------


//extern int WriteFpgaSyn_Aki(int Aki_flag );
extern int socketUpDown(int bUp,int bWait); //
extern int DualBeamDealFirst();  // 鍙屾í姊佸墠鏈熷
extern int TestSweepBladeUpDown();	// 娴嬭瘯 鍔涚煩
//extern int SetLocalArea_A(int AreaNo);  // 璁剧疆鏈
//extern void FreshOtherSideArea();	// 鍙栧鏂规墍鍦
//extern void printf_Dec(char *str,U16 value);
extern void ShowMainBoardMessage(int);  // str
extern BOOL FetchMainBoardVer(int *pVer);  //
extern BOOL IDLE_armChk(void);  // 闃叉鍏虫満 鏃朵繚瀛樺嚭閿欑爜
//extern void InipHpglCurve();
extern void ErrorChkSave(int nRet); // 淇濆瓨鍑洪
extern void GetDefaultSpecialPara(SPECIALPARA *ps);
extern void DMACH2_DataCpy_ini(void);  // test
extern void DMACH3_DataCpy_ini(void);  // test
extern int FetchSciaRxtoMain(bufferqueue *srcAddr); //
extern int ManEnterSweepBlade();  // 鎵嬪姩鎹㈠垁鍝嶅簲
extern U16 ReadMillTypeFromEEprom();	// 璇
//---------------------
extern int 	bTakeaway;
extern int MutexOut1_sendCount;
//extern int Mutex_Pause,bMutexPauseLock;
extern int MainBoardNo;
extern int bInterruptErrSaved;
extern int FunCode;
extern int bErrorSaved;
//extern int bMutexActive,MutexIn1Good ;
extern int lastErrCode;
extern int bHighAdjustPoint;
//extern 	int bNeedPhotoChk;  //
extern int bFindThick ; //
extern int bManEnterSweep;
//extern int bMutexParaEnter;  // 璁剧

//---------------------------------
//extern int SetLocalArea(int AreaNo);
//extern int GetLocalArea(I32 absx);
//extern void DualBeamTrans_FirstDeal();
//extern void DualBeamTrans_LastDeal();

//------------------------------------------
extern int MapExpand_Read();	// 闇  鍦板舰鍥炬
extern void SetPCDisplayMap(int bMap); // 鍚戠
//extern void IniFpgaPWMBlock();


//extern int SetMutexOut_1(int bOn);  	// use
extern void GetMachineHeadPara(void);  // 鍙栨
extern void SetAlarmGrade(int bAlmQuick); //璁
extern int CutterPlotting(void);  	// -鍒囧壊
extern int Socket4OnOff(int bOn);  // 0 鍗囧帇
//extern 	int AutoHighAdjust(void); //// 鍥哄畾
extern int iniErrorBuffer(void);
extern F32 FtoINT(F32 x);
//extern void MutexSingleINI(void);  // 浜掓枼淇″彿
//extern void MutexAreaINI(void);  // 浜掓枼淇″彿鍒
//extern int SetMutexOut(int bOn);
//extern int MutexScan(); // 浜掓枼淇″彿鎵弿
extern void IdleMutexSignalSet();
//extern int QuestMutexMove(I32 dx); // 
//extern int IsOtherSideAzone();	// 瀵规

//-------------------------------------------
extern void LockSelectHead(int SocketNo,int Tms);
extern void iopenupdown_test(int bDown);
//extern int Arc3To(Cutter2DPos CenterPos,F32 angle0,F32 angle,F32 r,F32 Maxv,F32 acc); //鍦嗗績---pps,璧峰--寮у害,r---pps
extern void ControlWordsToBits(SPECIALPARA *p);
extern void XintfSetChk(int bFlash);  // XINTF
//extern void GLK_OnOffVibration(int downgrade,bool bOn);
//extern bool StartGlk_ki(void); //
extern 	void SendCommandToPannelA(int cmd); //
extern int Glk_FZParaSet(int bkeep);	// 閾哄姪鏉垮弬鏁
extern void ClearAllBarrier_formain(void);
extern void AlarmBitRep(void);  //
//extern int GLKShiNengCheck(void);	//
extern int Manbite1(void); //
extern int Manbite2(void); //
extern int Manbite3(void); //
extern int Manbite4(void); //
extern void OffsetOrginSave(bool bRead); // 淇濆瓨鎴栬
//extern int SlaveReceiveScan();	// 浠庢満鎺ユ敹鏁版嵁
extern int ManualSecondHighMove(int bDown);		// 姣涘埛绉诲姩

//----------------------------------------------
extern int KeyFuncRepScan();	// 閿
extern int ManKeyFuncRepScan();	// 閿
extern BOOL GetCBoardErrMark(U16 cmd,U16 *pmark);
extern void ShowMessageB(char *pc,int value);	//
extern U16 GetPauseCase(void);
extern 	BOOL ClearCBoardError(void);
extern int GetByteStr(char *str,U16 value); //
//extern BOOL  VACWidthAdjust(void);	//
extern BOOL SetCBoardQuickErrorTarget(UINT *targetPos);  //璁惧
extern int QiyuCheck(void);  //
extern BOOL GetCBoardAllInfo(void); //鍙朿鏉挎墍鏈変俊鎭
//extern BOOL CameraAdjust(void);	//鎽勫儚璋冩暣
extern bool OffIOVibration(void);
extern 	void ShowBarrierStopMessage(void);
extern void ShowErrorMessage(int ErrorCode); //
extern bool IniSpicalParaShadow(void);
extern bool InitializeFpgaIO(void);
extern int PenDown( int mainsocketno);
//extern void EnCBoardQuickComm(void);
extern BOOL IniAndReadCBoardInfo();
extern int ChangeSocketA(int SocketNo);
extern void ResetVibration(void);
//extern int ZPointMove(long u,long z); //x,y units:0.01mm
extern bool ClrMotorErrorAndSvon(int nMotornumber);	//澶嶄綅鍑洪敊
extern int	GetPannelVersion();		//
//extern int HighAdjust(void); //楂樺害璋冩暣
//extern void printftopc(int errorcode);	//	
//extern void printftopc_onlypc(int errorcode);	//	
extern bool IsCheckerTakeAway(void);
extern 	void IniMachineHeadModel(int headmodel);
	
//--------------------------------------------
//extern int ParaCheck(int ,BCutterParaInfo *pPara);
extern void ShowMessageA(char *str);
//extern int	WritePenpressureToFPGA(int pennoo,BCutterParaInfo *pPara);
extern int 	PreViewMove(void);
extern bool IsManualMove(void);
//extern I16 	AllPenUp();

extern void AlarmDeal(int ErrorCode);		//鍑洪敊澶勭悊 ,鏍规嵁杩斿洖鍊兼樉绀
extern 	bool SetSvon(int nMotornumber,bool bSVON);
extern void ClearAllBarrier(void);
//extern void SpecialKeyScan(void);
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void printf(const char * str);
//extern I16 MotorAlarmCheck1(void);
extern BOOL NormMachineAlarmChk(void);
extern void ClearControlWords(void); 
extern void ClearFpgaError(void);
extern int ManualResetHead(void);
extern bool IsThereHeadA(void);
extern int PointMove(long x,long y,int bSacc); //x,y units:0.01mm
extern void GetMaxXY(F32 * X,F32 * Y);
extern int MoveTo(float absx,float absy,float vel,float acc,int bZmove);

//--------added by wuyj---------------------
extern void IniHpglPara();	//Initialize Hpgl decode parameters
//extern void WriteErrCodeA(unsigned int ErrCode);  //used in interrupt
extern void InitialMotion(void);
extern void ShowMessage(unsigned char *str);
extern void IniMotionVarByPara(void);	//浠ュ唴瀛樺弬鏁板垵濮嬪寲杩愬姩鍙橀噺鍧
extern void ShowMachineMessageToScib();
extern void IniHpglEncode(void);	//鍒濆鍖栬В鐮佸強鏆傚仠鏁版嵁
extern int FindMachineHome(void); //鎵炬満鍣ㄥ師鐐
extern void ShowDspMessage(char *pS); 

extern int FileCutting(void);
extern int StartHpglEncode();
//extern bool IsThereCutData(void); //妫娴嬫槸鍚﹀瓨鍦ㄥ垏鍓叉暟鎹
extern int movetest(void);
extern void iniManualvel(void);
extern I16 IOPenUp(void);
extern 	void SaveCurrentBlade(void);
//----------------------------------
extern int PenSubIndex;
extern I32  Head1dtz,Head2dtz,Head3dtz;
extern I32  Head1dth,Head2dth,Head3dth;
//extern F32 	PauseAcc;		// 鏆傚仠鍔犻熷害
extern int 	bFileCut;
extern volatile struct DSPIOstatus_var DspIOBlock;
extern int  bUseDefaultPara;
extern int BKMResetCnt;	// BKM 鏈哄ご鑷姩澶嶄綅鐢
//extern  char temp_SCIB[200];
extern int bPNMove; // 鎵嬪姩閫?0
extern Cutter2DPos PNPointData;	// 閫佹枡闀垮害鍙婂す鏂欑偣

//--------------------------------------

extern U16 nvac_set;	//Shouliao_vel_H,Shouliao_vel_L,Zhuankong1_vel_set,Zhuankong2_vel_set,Zhuankong3_vel_set;
extern U16 DSPnvac_set;
extern int  bStartKey, StartMachineKey;
extern int		bThereEmg; // 闇 鎬 鍋 澶 浣
extern int nManbite ;	// 杩 绐
extern F32 fManbiteAcc;
//extern I32 Absxlast;

//------added 2012.06.21----------
//extern int  AutoCutKey;
//extern int bEnAuto;
//extern int FileReceivestart;
//extern int ShowCoordinateTimer;  //搴ф爣鍒锋柊璁℃椂鍣
extern F32 HandlerX_vel,HandlerY_vel,HandlerAcc; //鎵嬪姩浣跨敤
extern F32 HandlerH_vel;	// 楂 搴
extern unsigned int bRealTime;		//瀹炴椂
extern int bManuanPad;
//extern int	bShowCoor, bPrintCoor;
extern volatile I16 HeadGroupValue;	//鏈哄ご
//extern I32 MAXAbsx;
extern int 			PageNo;			//鍒嗛〉鏁
extern unsigned int MachineRdy;	// 鏈 鍣 鍑 澶 濂 鏍 蹇
//extern 	bool bIniEEprom;
//extern int bSendMachineName;
extern BOOL bHighEnable;
extern 	int		BarrierType;
extern SPECIALPARA SpecialPara,SpecialPara_buf; // 纭 浠 鍙 鏁
//extern int GlobalErrorCode;
extern int bThereSensor;	// 褰 鍝 鏂 鍚 涓 鏄 绀 , 鍒 鏅 鑳 浼 鎰 鍣
//extern int bKiSensorBreak;
extern int bShowKiad;
//--------------------------------------
// only use in interrupt 
//extern int FpgaWriteErrorCnt;
//extern int FpgaReadErrorCnt;
extern volatile int BadFpgaRead;
extern volatile int BadFpgaWrite;
extern int bManualResetHead;	//
extern int bDigital;
extern BOOL bPointMove,bZPointMove;
extern 	CBoardInfomation CBoardInfo;		//C 鏉夸俊鎭
extern Cutter2DPos PCPoint;
extern int	bNeedCutData;	// 闇 鍙  浠
extern int ManualPenNo;
extern int bPenDown;
extern int bMillingSpeedSet;	// 閾 鍒 閫 搴 宸 璁 瀹   鏍 蹇
extern int  bXiQitrue,bUPBlade3,XiQiTime; // 鍚 姘 鍙 閲
extern int bChangeSocket;
extern int bEnHeadAlaramCheck;
//--------added by wuyj---------------------
//extern FileHpglData 	HpglVarBlock;   // 瑙 鐮 鐨 鍏 灞 鍙 閲
extern int  bPOTtrue,bMillingtrue;			// 姘 鎸 鍔 鍒 鐘 鎬
extern volatile int TSK_cnt;	//added by wuyj 2012.04.30
//extern int  SCIB_Show_Leng;
extern int bEEPromShadow; // 褰 灏 鏍 蹇
extern int bSpecialParaWrite,bSpecialPCwrite,bResetPowerUp; //
//extern int alarmcnt;	//鎶ヮ嚤鎷?
//extern int bAlarmFlag;	//鎶ヨ鏍囧織
extern int NoFpgaINTtime; // FPGA 涓 鏂 鐪 闂 鐙
extern int 	bManual;	//鎵嬫焺涓
extern int bDigitalExit; //

//extern BOOL bCBoardCommGood;
extern int NeedManualHigh;	// 闇姣涘埛 鎶惤 , 1---钀戒笅, 2---鎶捣

//---------------extern variable---------------
//extern Uint16 RamFuncs_loadstart;
//extern Uint16 RamFuncs_loadsize;
//extern Uint16 RamFuncs_runstart;
//extern Uint16 DELAYUS_loadstart;
//extern Uint16 DELAYUS_loadsize;
//extern Uint16 DELAYUS_runstart;

extern BOOL bFpgaErr, bFpgaResetTest ;
extern int bPreView; 
extern const char VersionNum[10];
extern U16 CBoardMark;
extern int  CBoardSort;			// AREAWINDSTATUS, CBOARDEXPAND1,CBOARDEXPAND3)  3绉
extern int bNeedAutoHigh;
//extern int bEnable_ki; //  鍒 鏅 鑳
extern int Glk_ki_Timer;
extern int bZUChange;
extern int bFastStop;
extern 	F32 QueueTime;
extern int bHighMape;	// 鍏佽楂樺害宸¤埅 鏍囧織
extern int SweepAlarm; 
//-------------extern function----------------
//
//----------------------------------------------
extern bool ClrAllEncoderCounter(void);
extern void MotionInitialize(void);
extern void fpgatest(void);	//
extern 	interrupt void HSensorChk_isr(void);
extern void spi_fifo_init(void);
extern void mcbsp_init_dlb(void);
extern void InitMcbspbGpioTospiB(void);
extern interrupt void cpu_timer0_isr(void);  //
extern interrupt void xint3_isr(void);
extern interrupt void sciaTxFifoIsr(void);
extern interrupt void sciaRxFifoIsr(void);
extern interrupt void scibTxFifoIsr(void);
extern interrupt void scibRxFifoIsr(void);
extern interrupt void scicTxFifoIsr(void);
extern interrupt void scicRxFifoIsr(void);
extern interrupt void notused_isr(void);
extern interrupt void cpu_timer1_isr(void);
extern interrupt void local_DINTCH1_ISR(void);  //  ADC 閲囨牱棰戠巼 鍙婅绠
extern interrupt void local_DINTCH2_ISR(void);  //  璁剧疆 鏁版嵁 浼犻佸畬鎴 鏍囧織
extern interrupt void local_DINTCH3_ISR(void);  //  璁剧疆 鏁版嵁 浼犻佸畬鎴 鏍囧織

//extern int WaitMillingStop(int millindex,int waitMs,int *err,int WaitOff); // 杩斿洖: 0--鎴愬姛, 3-- 鍙栨秷, b3--瓒呮椂, 鍏跺畠鏃犳剰涔. 鑷姩鎹㈠垁 鎵嶇敤, 鎵嬪姩 鎹㈠垁 涓嶄娇鐢 , 绛夐摚鍒 鍏抽棴


//----------------------------------------------------------
//extern void GetCharBufIni(void);
extern int RamCheck(void);	//ram check;
extern void sciram_ini(void);
extern void WritePortSCIA(char *data,int lenx);
extern void WritePortSCIB(char *data,int lenx);
extern void HpglPowerUpIni(void);	//楗磋偡绯荤化璺忚摕?
extern void InitializeXintForspi(void);
extern int MC_InitEEPROM(void);
extern unsigned int MC_ReadStatusEEPROM(void);

extern bool WriteEEPromByte(unsigned int Addr,unsigned int WordLow);
extern unsigned int ReadEEPromByte(unsigned int Addr);
extern void InitFPGAData(void);
extern bool PenUp( int penno);

extern void KoryModemIni(void);
extern void IniMotionAndLoadPara(void);
extern bool FpgaReadable_chk(void);
extern int badfpgachk(void); //0---fail
extern int ManualMove(F32 Acc);	//鎵嬪姩
extern int CaiDuang(F32 Acc);
extern int NoRetAllPenUp();

//---------------------------------------------------------
//
//void ShowPowerUpError(int err);
//-----------------local function----------------------------
int 			main_ini(void);
interrupt void 	spiTxFifoIsr(void);
interrupt void 	spiRxFifoIsr(void);   //

void 			scia_fifo_init(void);
void 			scib_fifo_init(void);
void 			scic_fifo_init(void);
void 			error();
void 			test(void);
void 			InitGpio(void);
BOOL 			XRamErrorCheck() ; //2s/娆
extern  void 	HRPWM_Config();  //f =  150M/preciod
extern  void	PWMandADC_Config();
//void 			EOT_PWM_duty(UINT duty);
//------------------------------------------------------------------
//--------------------local variable--------------------------
//--- ----------Global Variables-----------------------------------
//int DintCnt;	//涓柇鐘舵
//int bEEpromErr;	// eeprom 涓嶆甯告爣蹇
int bValueSet;	// 璁 缃 闈 鏉 鍙 鏁
int bAlarmQuick;
int bInMainprog = 0; // 杩涘叆涓诲惊鐜爣蹇
int CardModel=0;
int noCutMutex = 0;	// 切割 时 无互斥， 双 横梁时 有效

//---------------------
//Uint16 AdcBuf[ADC_BUF_LEN];				// ADC data buffer allocation
Uint32 PwmDuty;							// Measured PWM duty cycle
Uint32 PwmPeriod;
	
//------------------------------
volatile int dspstatus;   //dsp鐘舵
//bool bManbitting;	//閫佹枡鏍囧織 , 浠ヤ究鎵嬪姩閫佹枡
int  AlarmStatus;		//
int  bOrignMove=0,bOffsetOrignMove=0;
//bool bQiYuAdjust,bQiYuSet,bSetQiYuPos;	//姘斿煙璋冩暣鏍囧織(閿搷搴旇缃)
int  bCutterPlot;	//bCameraAdjust鎽勫儚澶
int  bThereHead;
//---------------------------------------------------
//
//--------------------------------------------------


void deadloop1(void)  //green led 鍙仮澶
{
	do{
	US_DELAY(50000);	//0.2S
	GREENSTATUSLEDSET;  // deadloop
	US_DELAY(50000);	//0.2S
	GREENSTATUSLEDCLR;  // deadloop
	}while(1);
}
void deadloop2(void) //绾 red led
{
	do{
	US_DELAY(50000);	//0.2S
	REDSTATUSLEDSET;  //鐘舵佹寚绀虹伅
	US_DELAY(50000);	//0.2S
	REDSTATUSLEDCLR;  //銆鐘舵佹寚绀虹伅
	}while(1);


}


extern float Precision;
extern void IniDRThigh();  // 初始化  轮刀 压刀 参数
extern void IniSpeedPoint();  // 鍒濆鍖栭熷害鐐 , 杩愬姩鏃剁敤
extern F32 	_15cmpls; // _5cmpls; // = 100/Precision;  // 10cm pps
extern F32  Wfactor;
extern U32 CombinData(U16 *pPara,int cnt);	//


//--------------------------------------------------------------
//extern F32 QueueDistance ;
extern struct SaccProfile PauseSacc;
extern void ResumeZhuangkongSpeed(void); //ini zhuangkong vel
int main_ini(void) // TSK_yield_TSK   TSK_cnt=1
{	

	//-----added by wuyj 2012.5.15
	ManualPenNo = 0 ; 	// 鎵 鍔 钀 鍒 鍒 鍙
	bPenDown = 0;		// 鏃 鎵 鍔 钀 鍒
	bChangeSocket = 0;	// 鏃 鎹 鍒 搴

    //--------MainVariable_ini-----------	
			
	m_Table_Sort=TOTALTABLE;		// 缂虹渷涓侯崱?
	//---------KoryModemIni-----------------
	KoryModemIni();  //kory  initialize

	//--------------------------------------
	IniMotionAndLoadPara(); //
	IniMotionVarByPara();	//
	MillType = ReadMillTypeFromEEprom();	// 瀹 1kw 閾ｅ垁 or 3.6kw 閾ｅ垁


	//------TEST---------------------------
	//if(m_Para.ExpandPara[42] == 1)
//	{
//		U16 PlsWide = 200; //CombinData(&m_Para.ExpandPara[43],2); // 返回无符号数
//		DELAY_US(100000);
//		ESTOP0;
//		LaserPLSwideSet(PlsWide); // 设置 脉宽 值
//	}

	//--------
	IniHpglPara(); //(&HpglVarBlock);  // 鍒 濮 鍖, 鍚 鍒 vel, acc 鍑 閿
	bPOTtrue = 0;		// 姘 鎸 鍔 鍒 鐘 鎬 娓 0
	bMillingtrue = 0;
	bXiQitrue = 0;

	Wfactor = WFACTOR;


   	m_Pause = m_bStop = bZreset =  FALSE;  
  	//------------------------------------
	IniSpeedPoint();  // 鍒濆鍖栭熷害鐐 , 杩愬姩鏃剁敤
	_15cmpls = _15CM/Precision;  // 10cm pps
//	_5cmpls = 30/Precision;
	//-------- 鏂 鍔 鍙  ---------
	TSK_cnt = 0;  		// 寮 鍚 閿 鎵 鎻
	
	//-------- ---------
	//QueueDistance = FtoINT(40.0/Precision);	//4cm , 15ms.  鏈闀垮厑璁 3.0cm/1.5m/s=20.0ms
	//------- -----------
	PauseSacc.bPause = 0;	//  0

	//----
	ResumeZhuangkongSpeed();
	//-----------------------------------
	IniDRThigh();  // 初始化  轮刀 压刀 参数

	//-------------------------
	return bEEPromShadow;
}
//-------------------------GPIO initialize----------------------
//IO INITI
void InitGpio(void)
{
   EALLOW;
   
   // Each GPIO pin can be: 
   // a) a GPIO input/output
   // b) peripheral function 1
   // c) peripheral function 2
   // d) peripheral function 3
   // By default, all are GPIO Inputs 
   GpioCtrlRegs.GPAMUX1.all = 0x0000;     // GPIO functionality GPIO0-GPIO15
   //GpioCtrlRegs.GPAMUX1.bit.GPIO9 = 1;     //GPIO9 pwm 

   GpioCtrlRegs.GPAMUX2.bit.GPIO16 = 0x0;
   GpioCtrlRegs.GPAMUX2.bit.GPIO17 = 0x0;
   GpioCtrlRegs.GPAMUX2.bit.GPIO18 = 0x0;
   GpioCtrlRegs.GPAMUX2.bit.GPIO19 = 0x0;
   GpioCtrlRegs.GPAMUX2.bit.GPIO20 = 0x0;
   GpioCtrlRegs.GPAMUX2.bit.GPIO21 = 0x0;   

   GpioCtrlRegs.GPBMUX1.bit.GPIO32 = 0x0;  //
   GpioCtrlRegs.GPBMUX1.bit.GPIO33 = 0x0;  //
   GpioCtrlRegs.GPBMUX1.bit.GPIO34 = 0x0;  //  io 鍙
   GpioCtrlRegs.GPBMUX1.bit.GPIO35 = 0x0;  //  io 鍙
   GpioCtrlRegs.GPBMUX1.bit.GPIO36 = 0x0;  //  io 鍙
//--------------------------GPIO37	----Xram CE 鐗囬変俊鍙
//--------------------------GPIO38   ----Xram WE 鍐欎俊鍙
//--------------------------GPIO39   ----Xram ADDR16
//--------------------------GPIO40   ----Xram ADDR0
//--------------------------GPIO41   ----Xram ADDR1
//--------------------------GPIO42   ----Xram ADDR2
//--------------------------GPIO43   ----Xram ADDR3
//--------------------------GPIO44   ----Xram ADDR4
//--------------------------GPIO45   ----Xram ADDR5
//--------------------------GPIO46   ----Xram ADDR6
//--------------------------GPIO47   ----Xram ADDR7
   GpioCtrlRegs.GPBMUX2.bit.GPIO48 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO49 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO50 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO51 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO52 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO53 = 0x0;     // GPIO functionality GPIO48-GPIO63
   GpioCtrlRegs.GPBMUX2.bit.GPIO61 = 0x0;     // GPIO functionality GPIO48-GPIO63

   //GpioCtrlRegs.GPCMUX1.all = 0x0000;     // GPIO functionality GPIO64-GPIO79
   //GpioCtrlRegs.GPCMUX2.all = 0x0000;     // GPIO functionality GPIO80-GPIO95
	GpioCtrlRegs.GPADIR.bit.GPIO0 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO1 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO2 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO3 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO4 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO5 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO6 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO7 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO8 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO9 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO10 = 0x0; //GPIO0-GPIO11 are inputs
	GpioCtrlRegs.GPADIR.bit.GPIO11 = 0x0; //GPIO0-GPIO11 are inputs
	

	//GpioCtrlRegs.GPADIR.bit.GPIO9  = 0x1;  //GPIO9 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO12 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO13 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO14 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO15 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO16 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO17 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO18 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO19 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO20 = 0x1; //GPIO12-GPIO21 are outputs
	GpioCtrlRegs.GPADIR.bit.GPIO21 = 0x1; //GPIO12-GPIO21 are outputs

	GpioCtrlRegs.GPBDIR.bit.GPIO32 = 0x1;	//output
	GpioCtrlRegs.GPBDIR.bit.GPIO33 = 0x1;	//output

#ifdef _DEBUG  //
	GpioCtrlRegs.GPBDIR.bit.GPIO34 = 0x0;     //GPIO34 are input
#else
	GpioCtrlRegs.GPBDIR.bit.GPIO34 = 0x1;      // , GPIO34,GPIO48-GPIO53,GPIO61 are outputs
#endif    
	GpioCtrlRegs.GPBDIR.bit.GPIO35 = 0x1;	//  XO24 is output ,  ,P148, 换 old xo12
	GpioCtrlRegs.GPBDIR.bit.GPIO36 = 0x1;	//  XO23 is output, SPI_SSB, P145, 换 old XO11
//--------------------------GPIO37	----Xram CE 鐗囬変俊鍙
//--------------------------GPIO38   ----Xram WE 鍐欎俊鍙
//--------------------------GPIO39   ----Xram ADDR16
//--------------------------GPIO40   ----Xram ADDR0
//--------------------------GPIO41   ----Xram ADDR1
//--------------------------GPIO42   ----Xram ADDR2
//--------------------------GPIO43   ----Xram ADDR3
//--------------------------GPIO44   ----Xram ADDR4
//--------------------------GPIO45   ----Xram ADDR5
//--------------------------GPIO46   ----Xram ADDR6
//--------------------------GPIO47   ----Xram ADDR7
	GpioCtrlRegs.GPBDIR.bit.GPIO48 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO49 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO50 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO51 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO52 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO53 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     
	GpioCtrlRegs.GPBDIR.bit.GPIO61 = 0x1;      // GPIO34,GPIO48-GPIO53,GPIO61 are outputs     

	//GpioCtrlRegs.GPBDIR.all = 0x0000;
   //GpioCtrlRegs.GPCDIR.all = 0x0000;      // GPI064-GPIO95 are inputs

   // Each input can have different qualification
   // a) input synchronized to SYSCLKOUT
   // b) input qualified by a sampling window
   // c) input sent asynchronously (valid for peripheral inputs only)
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO0 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO1 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO2 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO3 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO4 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO5 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO6 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO7 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO8 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO9 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO10 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO11 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO12 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO13 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO14 = 0x2;	//6 samples
	 GpioCtrlRegs.GPAQSEL1.bit.GPIO15 = 0x2;	//6 samples

	 GpioCtrlRegs.GPAQSEL2.bit.GPIO16 = 0x2;	//6samples
	 GpioCtrlRegs.GPAQSEL2.bit.GPIO17 = 0x2;	//6samples
	 GpioCtrlRegs.GPAQSEL2.bit.GPIO18 = 0x2;	//6samples
	 GpioCtrlRegs.GPAQSEL2.bit.GPIO19 = 0x2;	//6samples
	 GpioCtrlRegs.GPAQSEL2.bit.GPIO20 = 0x2;	//6samples
	 GpioCtrlRegs.GPAQSEL2.bit.GPIO21 = 0x2;	//6samples

	
	GpioCtrlRegs.GPBQSEL1.bit.GPIO34 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL1.bit.GPIO35 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL1.bit.GPIO36 = 0x2;		//6samples

	GpioCtrlRegs.GPBQSEL2.bit.GPIO48 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO49 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO50 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO51 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO52 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO53 = 0x2;		//6samples
	GpioCtrlRegs.GPBQSEL2.bit.GPIO61 = 0x2;		//6samples

   //GpioCtrlRegs.GPAQSEL1.all = 0x0000;    // GPIO0-GPIO15 Synch to SYSCLKOUT 
   //GpioCtrlRegs.GPAQSEL2.all = 0x0000;    // GPIO16-GPIO31 Synch to SYSCLKOUT
   //GpioCtrlRegs.GPBQSEL1.all = 0x0000;    // GPIO32-GPIO39 Synch to SYSCLKOUT 
   //GpioCtrlRegs.GPBQSEL2.all = 0x0000;    // GPIO48-GPIO63 Synch to SYSCLKOUT 
	
	//
   GpioCtrlRegs.GPACTRL.bit.QUALPRD0 = 0x01;	//GPIO0-7;  //2SYSCLKOUT
   GpioCtrlRegs.GPACTRL.bit.QUALPRD1 = 0x01;	//GPIO8-15; 
   GpioCtrlRegs.GPACTRL.bit.QUALPRD2 = 0x00;	//GPIO16-23;
   GpioCtrlRegs.GPACTRL.bit.QUALPRD3 = 0x00;	//GPIO24-31;

   // Pull-ups can be enabled or disabled. 
   GpioCtrlRegs.GPAPUD.bit.GPIO0 = 0; //Pullup's enabled GPIO0
   GpioCtrlRegs.GPAPUD.bit.GPIO1 = 0; //Pullup's enabled GPIO1
   GpioCtrlRegs.GPAPUD.bit.GPIO2 = 0; //Pullup's enabled GPIO2
   GpioCtrlRegs.GPAPUD.bit.GPIO3 = 0; //Pullup's enabled GPIO3
   GpioCtrlRegs.GPAPUD.bit.GPIO4 = 0; //Pullup's enabled GPIO4
   GpioCtrlRegs.GPAPUD.bit.GPIO5 = 0; //Pullup's enabled GPIO5
   GpioCtrlRegs.GPAPUD.bit.GPIO6 = 0; //Pullup's enabled GPIO6
   GpioCtrlRegs.GPAPUD.bit.GPIO7 = 0; //Pullup's enabled GPIO7
   GpioCtrlRegs.GPAPUD.bit.GPIO8 = 0; //Pullup's enabled GPIO8
   GpioCtrlRegs.GPAPUD.bit.GPIO9 = 0; //Pullup's enabled GPIO9
   GpioCtrlRegs.GPAPUD.bit.GPIO10 = 0; //Pullup's enabled GPIO10
   GpioCtrlRegs.GPAPUD.bit.GPIO11 = 0; //Pullup's enabled GPIO11
 

   //GpioCtrlRegs.GPAPUD.all = 0x0000;      // Pullup's enabled GPIO0-GPIO31
   //GpioCtrlRegs.GPBPUD.all = 0x0000;      // Pullup's enabled GPIO32-GPIO63
   //GpioCtrlRegs.GPCPUD.all = 0x0000;      // Pullup's enabled GPIO64-GPIO79

   //GpioCtrlRegs.GPAPUD.all = 0xFFFF;    // Pullup's disabled GPIO0-GPIO31
   //GpioCtrlRegs.GPBPUD.all = 0xFFFF;    // Pullup's disabled GPIO32-GPIO34
   //GpioCtrlRegs.GPCPUD.all = 0xFFFF     // Pullup's disabled GPIO64-GPIO79

   EDIS;

   GpioDataRegs.GPADAT.all = 0;		//
   XO13SET;//XO13涓 GPIO20  , 鍏冲閮ㄧ數婧  GpioDataRegs.GPADAT.bit.GPIO20 = 1;

   GpioDataRegs.GPBDAT.all = 0;		//
   XO19SET; //

   GpioDataRegs.GPADAT.bit.GPIO17 = 1;  //
   GpioDataRegs.GPBDAT.bit.GPIO52 = 1;  // 轮刀


}

void XIN10IniToOutPWM(void)
{
   	EALLOW;
	GpioCtrlRegs.GPAMUX1.bit.GPIO9 = 1;     //GPIO9 pwm 
	GpioCtrlRegs.GPADIR.bit.GPIO9  = 0x1;  //GPIO9 are outputs
	GpioCtrlRegs.GPAPUD.bit.GPIO9 = 0; 		//Pullup's enabled GPIO9

   	EDIS;
}

/*
void XIN12IniToOutPWM(void) //GPIO11--- XIN12 设为输出 ， OutPut
{
   	EALLOW;
	GpioCtrlRegs.GPAMUX1.bit.GPIO11 = 1;     //0=IO, 1=GPIO11 pwm
	GpioCtrlRegs.GPADIR.bit.GPIO11  = 0x1;  //GPIO11 are outputs
	GpioCtrlRegs.GPAPUD.bit.GPIO11 = 0; 	//Pullup's enabled GPIO11

   	EDIS;
}
*/

void ResetXintf(void)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
    EALLOW;
	XintfRegs.XRESET.bit.XHARDRESET = 1;	//  澶 浣   xintf
    EDIS;
	EnableInterrupt;
}

//------------澶栭儴鍐呭瓨io鍒濆鍖------------
void init_zone7(void)
{
	//int i;

    // Make sure the XINTF clock is enabled
    EALLOW;
	SysCtrlRegs.PCLKCR3.bit.XINTFENCLK = 1;
    EDIS;

   //Force a pipeline flush to ensure that the write to
   //the last register configured occurs before returning.
    asm(" RPT #7 || NOP");
    EALLOW;

    // All Zones---------------------------------
    // Timing for all zones based on XTIMCLK = SYSCLKOUT
    XintfRegs.XINTCNF2.bit.XTIMCLK = 1;  //XTIMCLK = 150Mhz/2= 75Mhz
    // No write buffering
    XintfRegs.XINTCNF2.bit.WRBUFF = 3;	//3;
    // XCLKOUT is enabled
    XintfRegs.XINTCNF2.bit.CLKOFF = 0;
    // XCLKOUT = XTIMCLK/2
    XintfRegs.XINTCNF2.bit.CLKMODE = 1;

    // Zone 7------------------------------------
    // When using ready, ACTIVE must be 1 or greater
    // Lead must always be 1 or greater
    // Zone write timing
    XintfRegs.XTIMING7.bit.XWRLEAD = 1;		//1;		//3
    XintfRegs.XTIMING7.bit.XWRACTIVE =2;	// 2;	//7
    XintfRegs.XTIMING7.bit.XWRTRAIL = 1;	//1;	//3
    // Zone read timing
    XintfRegs.XTIMING7.bit.XRDLEAD = 1;		//1;		//3
    XintfRegs.XTIMING7.bit.XRDACTIVE = 3;	//3;	//7
    XintfRegs.XTIMING7.bit.XRDTRAIL = 0;	//0;	//3

    // don't double all Zone read/write lead/active/trail timing
    XintfRegs.XTIMING7.bit.X2TIMING = 0;	//1;

    // Zone will not sample XREADY signal
    XintfRegs.XTIMING7.bit.USEREADY = 0;	//1;
    XintfRegs.XTIMING7.bit.READYMODE = 1;	//1;

    // 1,1 = x16 data bus
    // 0,1 = x32 data bus
    // other values are reserved
    XintfRegs.XTIMING7.bit.XSIZE = 3;

   // Bank switching
    // Assume Zone 7 is slow, so add additional BCYC cycles
    // when ever switching from Zone 7 to another Zone.
    // This will help avoid bus contention.
    XintfRegs.XBANK.bit.BANK = 7;	// 鎸 鍚 鎵 閫 鍐 瀛 鍖 鍩 7
    //XintfRegs.XBANK.bit.BCYC = 7;	// 杞 鎹 鍖 鍩 鏃 鎻 鍏 3clks; 7;
    EDIS;

   //Force a pipeline flush to ensure that the write to
   //the last register configured occurs before returning.
   asm(" RPT #7 || NOP");

	// Configure the GPIO for XINTF with a 16-bit data bus
	// This function is in DSP2833x_Xintf.c
	InitXintf16Gpio();

    asm(" RPT #7 || NOP");  // 8 nop

 
}
//-------------------------------------------------------------------------------------

//----- 鍙戦 dsp--> PC 鐢
extern int 	SciaSendPtr,SciaWritePtr;

// DspInitialize 鎷嗗垎 涓 BSP_Init 涓 DspInitialize2 2 閮ㄥ垎
void DspInitialize2(void) //  BSP_Init
{
    //DINT;
   //--------------------------
   	NoFpgaINTtime = 0;	// FPGA
	dspstatus = DSPPOWERUP; //
	AlarmStatus = SUCCEED; 	//   
	sciram_ini();  //use before interrupt
	HpglPowerUpIni();  //

	HeadGroupValue = 0;		//
	iniManualvel();	//
	//bManbitting = 0;	//
	//bTransMaterial = 0;	//
	//---- scia pc---
	SciaSendPtr = 0;	
	SciaWritePtr = 0;

	PageNo = 0;		//鍒嗛〉娓0
	bManual = 0;	// 闈 鎵 鍔 锛屽彲 鑳 閿 鍝 搴
	bDigital = 0;	// 闈 鏁 瀛 鍖 浠, 褰 鍝 鎵 鎿 鍣 閿 鍊 杞 鎹
	ClearControlWords();	// 娓 鎺 鍒 瀛
	bXiQitrue = bUPBlade3 = XiQiTime = 0; // 鍚 姘 鍙 閲
	bEnHeadAlaramCheck = 1; // 鏈 澶 鎶 璀 妫 娴
	bThereSensor = 0;		//
//	bKiSensorBreak = 0;		// 鏃 鍒 鏅 鑳 涓 鏂 鏁 闅
	bShowKiad = 0;			// 涓 鏄 绀 Ki_Ad
	bValueSet = 0;		//  涓 闇 閲 鏂 璁 缃
	Glk_ki_Timer = 10;	// GLK  鏂 绾 璁 鏃 鍣 璁 涓 0.1 s

}

void EnterAlarmUntilCancel(int errCode,int lighttime,int darktime ) // 杩涘叆鎶ヨ 鐘舵 鐩存帴 cancel 閿
{
	int status_bak;

	status_bak = SetAlarmStatus(errCode,lighttime,darktime );  // 璁剧疆 鎶ヨ鐘舵, lighttime 浜椂, darktime 鐏椂
	WaitToCancel();	// stop
	SetDspstatusClrErr(status_bak);	//

}

extern volatile int bSaveParaMove;	// 存 参数 时 需 移动
extern void ParaToMotion() ; // 移 动 机 头 到 新 参 数 位 置
void Clear_bSaveParaMove()
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bSaveParaMove = 0;
	EnableInterrupt;
}

//-------------------------------------------------------------------------
//Fpga
BOOL FpgaInitialize() // 0.2s/ 5/s
{
	int nRet;
	//int i;
	//-------------------------
	nRet = SUCCEED;
	do{  //2.2s,FPGA
		bFpgaErr = 0;
		nRet=FpgaReadable_chk();
		if(nRet == SUCCEED) break;
		ErrorHandler(nRet);	//
		bFpgaErr = 1;  //  FPGA
		EnterAlarmUntilCancel(nRet,140,260);// , 400ms

	}while(1);
	return nRet;
}

int SetDspStatus(int newstatus)
{
	CPU_SR_ALLOC();
	int dspstatus_old ;

	DisableInterrupt;
	dspstatus_old = dspstatus;
	dspstatus = newstatus;     // set function 
	EnableInterrupt;

	return dspstatus_old;
}

int SetDspFunCode(int newCode)
{
	CPU_SR_ALLOC();
	int FunCode_old ;

	DisableInterrupt;
	FunCode_old = FunCode;
	FunCode = newCode;     // 
	EnableInterrupt;

	return FunCode_old;
}


//----------------------------------------------
int SetAlarmStatus(int ErrorCodeNo,int lighttime,int darktime)	// 璁剧疆 鎶ヨ 涓 鍑洪敊鐮
{
	int dspstatus_old ;

	dspstatus_old = SetDspStatus(DSPALARM);
	AlarmStatus = ErrorCodeNo;
	SetAlarmFlash(lighttime,darktime);	// 璁剧疆 绾㈢伅闂

	return dspstatus_old;
}
int SetAlarmCode(int ErrorCodeNo)
{
	int nRet = SetAlarmStatus(ErrorCodeNo,500,500);
	return nRet;
}

int SetDspstatusClrErr(int statusno) // 璁剧疆 闈 鎶ヨ 鐘舵 骞 娓呭嚭閿 鐮
{
	CPU_SR_ALLOC();
	int dspstatus_old;

	if(statusno == DSPALARM)	// 璁剧疆 鎶ヨ 鍒 鐩存帴 涓嶅搷搴
		return dspstatus;
	 
	DisableInterrupt;
	dspstatus_old = dspstatus;
	dspstatus = statusno;
	AlarmStatus = SUCCEED; // 娓呰 鎶
	EnableInterrupt;
	ClrAlarmFlash();	// 娓呴棯鐑
	return dspstatus_old;

}

void WaitToCancel()
{
	m_bStop = 0;  //鍙栨秷閿
	do{ //閿壂鎻
		DELAY_US(2000);	// 2ms // 涓嶇敤 OSTimeDly();
		if(m_bStop) break; 
	}while(1);
	m_bStop = 0;
}

int WaitToCancel_Pause(int *pbreak,long DelayTime_ms) // 绛 鏆 鍋 閿 鍙 鍙 娑 閿  , 涓嶈缃 鐏
{
	int nRet = 0;
	int bChk ;
	m_bStop = 0;  //鍙栨秷閿
	m_Pause = 0;
	if(DelayTime_ms == 0L) 	bChk = 0;
	else					bChk = 1;
	do{ //閿壂鎻
		DELAY_US(2000);	//OSTimeDly();
		if(m_bStop || m_Pause ) break;
		if(pbreak) { if(*pbreak) break; }
		if(bChk) {
			DelayTime_ms -= 2L;
			if(	DelayTime_ms <= 0L) break;
		}
	}while(1);
	if(m_bStop) 			nRet = CANCEL;
	else if(m_Pause)		nRet = PAUSE;
	else{					nRet = SUCCEED;
	if(bChk) { if(DelayTime_ms <= 0L) nRet = TIMEOVERFLOW; }
	}
	//if(pbreak && *pbreak)	nRet = SUCCEED;
	m_bStop = 0;
	m_Pause = 0;
	return nRet;
}

int WaitToPuseAndCancelKey(int errCode,int *retIO) //retIO 姝ｅ父閫鍑烘潯浠. 绛 鏆 鍋 閿 鍙 鍙 娑 閿
{
	int status_bak;
	int nRet;
	status_bak = SetAlarmStatus(errCode,500,500 );  // 璁剧疆 鎶ヨ鐘舵, lighttime 浜椂, darktime 鐏椂
	nRet = WaitToCancel_Pause(retIO,0L);	// 绛夊緟 stop 閿
	SetDspstatusClrErr(status_bak);	// 鎭㈠ 鐘舵
	return nRet;
}

//------------------------------------------------------------
//EEprom
BOOL EEpromInitialize() //0.8s/娆 1.25娆/s
{
	int nRet;
	//int i;
	//-------------------------
	nRet = SUCCEED;
	do{  
		nRet=MC_InitEEPROM();
		if(nRet == SUCCEED) 	break;
		ErrorHandler(nRet);	//
		EnterAlarmUntilCancel(nRet,400,400);  // , 400ms
		//WaitToCancel();	// 绛夊緟 stop 閿
		//SetDspstatusClrErr(status_bak);	//
	}while(1);
	return nRet;
}

//------------------------------------------------------------
//XRam 鍒濆鍖 ,涓嶆垚鍔熷垯涓嶉鍑
BOOL XRamErrorCheck() //2s/娆
{
	int nRet;
	//int i; 
	//-------------------------
	nRet = SUCCEED;
	do{
	  
		nRet=RamCheck();
		if(nRet == SUCCEED) break;
		ErrorHandler(nRet);	//鏄剧ず鍑洪敊鍙
		EnterAlarmUntilCancel(nRet,1000,1000);  // 璁剧疆 鎶ヨ鐘舵, 1000ms 闂
		//WaitToCancel();	// 绛夊緟 stop 閿
		//SetDspstatusClrErr(status_bak);	// 鎭㈠ 鐘舵

	}while(1);
	return nRet;
}
extern void LCDShowCoor();
int DispMachineModel()
{
	char *pstr;
	int nRet,bSet = 1;
	int machinemodel = SpecialPara.Machine_model;

	//----- SCIB 涓插彛鍔╂墜 绀  ---------
	switch(machinemodel)
	{
		case PK2_MACHINE:
			pstr = "PK2.";
		 	break;
		case BK_MACHINE:
			pstr = "BK serial.";
		 	break;
		case BKM_MACHINE:
			pstr = "BKM.";
			break;
		case SK_MACHINE:
			pstr = "SK.";
			break;
		case TK_MACHINE:
			pstr = "TK.";
			break;
		case SC_MACHINE:
			pstr = "SC.";
			break;
		case SC_TMACHINE:
			pstr = "SC_T.";
			break;
		case GLK_MACHINE:
		  	 nRet = GetGLKMachineModel();
		  	 if(nRet == 3)		 pstr = "GLSC.";				//{temp_TabChinese="iEcho GLSC Cutter"; }
		  	 else if(nRet == 2)  pstr = "GLSA.";					//{temp_TabChinese="iEcho GLSA Cutter"; }
		  	 else				 pstr = "GLK.";
			break;
		//case EK_MACHINE:
		//	pstr = "EK.";
		//	break;
//		case MANUALMODEL_MACHINE:
//			pstr = "MANULA.";
//			break;
		default:
			bSet = 0;
			pstr = "UNINITIALIZE.";
			break;
	}
	printf(pstr);


	return bSet;
}

//void LCDShowMachinemod()
//{
//	//-------- LCD 鏄剧ず 鏈哄瀷 --------------
//	CLS();	//鍏堟竻灞
//	DELAY_US(100000); // 100ms
//	showMachineName();  // LCD 鍏ㄦ樉绀 鐖辩 鏈哄櫒鍨嬪彿
//	DELAY_US(50000);
//	LCDShowCoor();	// LCD
//}

#define MCHmodel SpecialPara.Machine_model
extern int iniEEpromPara();  //  Only machine set used. 鍒濆 鏄犲皠 涓 m_Para, CutterValue_fix

int MachineModelChk()
{
	if(	(MCHmodel != BK_MACHINE) &&
		(MCHmodel != PK2_MACHINE)&&
		(MCHmodel != BKM_MACHINE)&& 
		(MCHmodel != SK_MACHINE) && 
		(MCHmodel != TK_MACHINE) && 
		(MCHmodel != SC_MACHINE) && 
		(MCHmodel != SC_TMACHINE)&&
		(MCHmodel != GLK_MACHINE))
	{
		return 0; // 鏈缃 鏈哄瀷
	}
	else
		return 1; // 宸茶缃 鏈哄瀷
}

// 鏈哄瀷璁惧畾
void MachineModelSet(void) //鏄剧ず  // 鏈哄櫒鍚嶇О// 鏈哄櫒闀垮害// 鏈哄櫒瀹藉害//---鏈哄ご鍨嬪彿//---鏈哄櫒鎺у埗瀛//--鏈哄櫒鐗堟湰鍙 // 鏈哄櫒 搴忓彿//Fpga  鐗堟湰鍙
{
	//------------------------------
	EnableWRPara(0,0);	//
	if(!MachineModelChk()) //
	{
		unsigned char messstr[]="Please set model";
   		ShowMessage(messstr);	//
		do{
			ssprintf("\n %s \n",messstr);
			//if(MCHmodel != GLK_MACHINE) {FlagRepDisp(MACHINEMODESETERROR);	} // 不 是 GLK 则出错
			//else		FlagRepDisp(UNSETMACHINEMODEL);	//

			FlagRepDisp(UNSETMACHINEMODEL);	//
		}while(!MachineModelChk());	// 绛夌潃璁剧疆
		do{
			FlagRepDisp(PLEASRESETPOWER);	//鍏佽 璇诲啓 鍙傛暟  鏈缃満鍨 , 鐩村埌鎸夊彇娑堥敭
		}while(1);	//
	}
	//---- ------
	while(!iniEEpromPara())	// Only machine set used. 鏄犲皠 eeprom 鍙傛暟鍐呭瓨  m_Para, CutterValue_fix
	{
		FlagRepDisp(EEPROMINIERROR); // 鍏佽 璇诲啓 鍙傛暟,鍙傛暟 鏍￠獙 涓嶆垚鍔 , 閿佷綇 鐩村埌 淇敼姝ｇ‘
	}

	//-------- --------------
	SetRedGreenFlash(100,100);	// 绾 缁 闂 , 1s/娆
	DELAY_US(1000000); //1s
	ClrAlarmFlash();	// 缁跨伅甯镐寒
	m_bStop = 0;
	//-------------------------
   //ShowMachineMessageToScib();	// SCIB 鏄剧ず  // 鏈哄櫒鍚嶇О// 鏈哄櫒闀垮害// 鏈哄櫒瀹藉害//---鏈哄ご鍨嬪彿//---鏈哄櫒鎺у埗瀛//--鏈哄櫒鐗堟湰鍙 // 鏈哄櫒 搴忓彿//Fpga  鐗堟湰鍙
   showMachineName();  // LCD 鍏ㄦ樉绀 鐖憋拷 鏈
   DELAY_US(100000);	//100ms
   ShowMessage((unsigned char*)"DSP ini succeed ");	//鏄剧ず鍒濆鍖栨垚鍔
   DELAY_US(100000);	//100ms 
   EnableWRPara(1,0);	//  鍏佽 璇 浣嗕笉鍏 鍐 鍙傛暟
}

extern U16 GetMachineMotors();	//   鍙  鐢垫満 鎺у埗 鍊
extern eMBErrorCode preSV485Com(int bitFlag); // 鍙敱涓荤▼搴忚皟鐢 , 瀹氭椂璋冪敤 浼氬け璐 锛 鍥犱负鎺ユ敹鏄 瀹氭椂绋嬪簭 , 鎵浠 绛夊緟鏃朵笉浼氭帴鏀
int bEnSV485Com = 0; //  485
void SV485preUsedSet()	// 485
{
	eMBErrorCode errcode = MB_ENOERR;	//
	U16 motorflag = GetMachineMotors(); //
	do{
		errcode = preSV485Com(motorflag);
		if(errcode == MB_ENOERR) break;
		
		FlagRepDisp(SV485PRESETERR); // 485

	}while(1);
	bEnSV485Com = 1;	//  Modbus
}

//------------------------------------------------------------
//涓婄數鎶ヮ垎
void PowerUpWaitToCancel(int errCode)
{
	ssprintf("\n Alarm:0x%hX ",errCode);
	EnterAlarmUntilCancel(errCode,500,500); // 杩涘叆 鎶ヨ鏄剧ず
}

int CheckandWaitShiNeng(int lighttime,int darktime,int bEnCancel ) // 妫娴 骞剁瓑 寰 浣胯兘 閿  , 鍏佽 鍙栨秷
{
	int status_bak;
//	int nRet = SUCCEED;
	int errCode = SUCCEED;
	int j;


	//------- 妫娴 浣胯兘 -----------------
	if(MachineModel == GLK_MACHINE)
	{
		errCode = GLKShiNengKeyStatus;	//GLKShiNengCheck();
		if(errCode == SUCCEED)	return SUCCEED;	//1;
	}
	else
	{
		if(StartMachineKey) return SUCCEED;	//2;	// 鍚 鍔 閿 宸 鎸 涓
		errCode = PRESSSTARTKEY;
	}
	//------ 杩涘叆鎶ヨ --------------
	status_bak = SetAlarmStatus(errCode,lighttime,darktime );  // 璁剧疆 鎶ヨ鐘舵, lighttime 浜椂, darktime 鐏椂
	m_bStop = 0;
	//printf(" DSP alarm ");
	do{ //
		DELAY_US(2000);	//OSTimeDly();
		//------  -----------------
		if(bEnCancel && m_bStop)	break; // 鏈 鍙 娑 閿 鐨 鍝 搴

		if(MachineModel == GLK_MACHINE)
		{	
			errCode = GLKShiNengKeyStatus;
			if(GLKShiNengKeyStatus == SUCCEED) { errCode = SUCCEED; break;}
		}
		else
		{ 
			errCode = PRESSSTARTKEY;
			if(StartMachineKey) {	errCode = SUCCEED; break;    }// 鍚 鍔 閿 宸 鎸 涓
		}
		//-------  ------------
		if(AlarmStatus != errCode)  	//
		{
			AlarmStatus = errCode; 	//
			ShowErrorMessage(errCode);	//   to LCD
		}
		//------B ----------------
		if(AlarmStatus == PRESSSTARTKEY)		//
		{
			if(j++%1000 == 0)  // 2s 涓娆
			{
				if(MachineModel == GLK_MACHINE)	ShowMessageA("Press ENABLE key");
				else							printf("press ENTER key");	
			}
		}
		else{
			if(j++%1000 == 0)  // 2s 涓娆
			{
				ShowMessageA(" DSP alarm ");  //采用 ShowMessageA 显示到 LCD 及 监控口
			}
		}

	}while(1);
	m_bStop = 0;

	//-------- 鎭㈠鐘舵 ----------
	SetDspstatusClrErr(status_bak);	// 鎭㈠ 鐘舵

	return errCode;

}


void PowerUpWaitToStart()  // 
{
	CheckandWaitShiNeng(500,500,0); //等待 使能 键

}




int WaitToStartKey(int bEnCancel) //bRepCancel--鍙栨秷閿搷搴, 鏈夐敊鐮佸垯涓嶇瓑寰, 鐩存帴杩, 鍚﹀垯绛夊緟 浣胯兘閿
{
	int nRet = CheckandWaitShiNeng(500,500,bEnCancel); //等待 使能 键
	return nRet;
}


int CuttingWaitToStart(int err)  //等待 使能 键
{
	int nRet;
	ShowErrorMessage(err);	//  to LCD
	nRet = WaitToStartKey(1); //

	return nRet; 
}


// 鏍囧織鍝嶅簲 涓庢樉绀
void FlagRepDisp(int bF) //
{
	int r,w,bdis;

	bdis = bStackDisp;
	bStackDisp = 0;	//
	ssprintf("\n Alarm:0x%hX ",bF);
	FetchWRPara(&r,&w);
	if(bF)
	{  
		EnableWRPara(1,1);	// 鎵撳紑 鍏佽 璇诲啓 鍙傛暟 鏍囧織
		ErrorChkSave(bF);	//  鍙啓涓娆, 涓婄數 鏃犳満澶 鎴 鍙傛暟 璋冪敤澶辫触, 浠ラ粯璁ゅ弬鏁拌繍
		ErrorHandler(bF);	//鏄剧ず鍑 閿 鐮
		PowerUpWaitToCancel(bF);	//绛夊埌鎸夊彇娑堥敭 鎵嶉鍑
		EnableWRPara(r,w);	//  鎭㈠  璇 涓嶈兘 鍐 鍙傛暟
	}
	bStackDisp = bdis;	//
}

void Waring_Wait_Disp(int bF) //  警告，---等待
{
	int r,w,bdis;

	bdis = bStackDisp;
	bStackDisp = 0;	//
	ssprintf("\n Alarm:0x%hX ",bF);
	FetchWRPara(&r,&w);
	if(bF)
	{
		EnableWRPara(1,1);	//
		PowerUpWaitToCancel(bF);	//
		EnableWRPara(r,w);	//
	}
	bStackDisp = bdis;	//
}

void TrapLock(int errCode,int bWrite) //
{
	EnableWRPara(1,bWrite);	//
	ErrorChkSave(errCode);	//
	ErrorHandler(errCode);	//
	PowerUpWaitToCancel(errCode);	//
}


extern int bdebug ;
void ErrorTrap(int errCode,int bWrite) //
{
	if(errCode != SUCCEED)
		ssprintf("\n TrapLock:0x%hX ",errCode);
	else return;
	do{
		ESTOP0;
		TrapLock(errCode,bWrite);	//
		if(bdebug) break; //
	}while(1);
}

void DebugTrap(int errCode,int bWrite) // 姝ｅ紡鍙戣鍚 ,. 涓嶉渶瑕 , 鍙疆涓虹┖鍑芥暟
{
	TrapLock(errCode,bWrite);	// 杩涘叆闄烽槺
}

extern int LastErrorCode ;
// ShowMessageA
void PowerUpSelfTest_A(void) //--//等待 使能 键--C --Fpga alarm --------X,Y-----
{

}

//{
//	int nRet;
//	int bCchecked = FALSE;  // 闃 C 鏉 鍑 閿
//	//-------------------------
//	nRet = SUCCEED;
//	do{
//		if(bResetDisable)  //  //等待 使能 键
//		{
//			PowerUpWaitToStart(); //等待 使能 键
//			ClearAllBarrier();
//			DELAY_US(50000);	//50MS
//		}
//
//		{
//			ClrMotorErrorAndSvon(AxisX);
//			ClrMotorErrorAndSvon(AxisY);
//		}
//		nRet = NormMachineAlarmChk();		//---Fpga alarm ------鎬ュ仠妫娴----X,Y--鐢垫満妫娴---
//		AlarmStatus = nRet;
//		if(nRet != SUCCEED) goto alarmloop;
//	//--------------
//	//-------
//	if(!bCchecked)
//	{
//		bCchecked = TRUE;
//		if(bEnCBoardComm)	//
//		{
//			 //  bEnMilling
//			U16 qiyuerr;
//			if(bEnQiYuAdjust)
//			{
//				nRet = QiyuCheck(); //bCBoardCommGood
//				if(nRet != SUCCEED) goto alarmloop;
//			}
//			nRet = GetCBoardErrMark(GETCBOARDERRMARK,&qiyuerr); //杩斿洖鍑洪敊鐮
//			if(nRet != SUCCEED) goto alarmloop;
//			else				printf("C Board SPI work SUCCEED!");
//		}
//		else  printf("No C Board!");
//	}
//
//	//----Arm----------
//		if(nRet == SUCCEED) break;
//alarmloop:
//
//		MachineRdy = 0;
//		ShowErrorMessage(nRet);	//鏄 绀 锟 閿 淇 鎭   to LCD
//		PowerUpWaitToCancel(nRet);	// 杩涘叆 鎶ヨ 鐘舵, 绛 鍒 鎸 鍙 娑 閿 鎵 閫 鍑
//
//		LastErrorCode = SUCCEED; // 娓 涓 娆 鍑 閿 鏍 蹇
//
//		ClearAllBarrier();
//		ClearFpgaError();
//		ClearCBoardError();
//		if(nRet == CBAOARCOMMERROR)	//C鏉块氫俊鏁呴殰
//		{
//			ShowMessageA("C COM can't work");
//			break;
//		}
//		if(nRet == PLACEHIGHCHECKER)	break;  // 瀵瑰垁鍣ㄦ嵍钘曪拷
//	}while(1);
//}

void PowerUpSelfTest(void) //--等待 使能 键--C --Fpga alarm --------X,Y----
{

	EnableWRPara(1,1);	//  鍏佽 璇  鍐 鍙傛暟
	lastErrCode = 0;	//
	PowerUpSelfTest_A();	//等待 使能 键
	EnableWRPara(1,0);	//

}
//-----------------------------------------------
extern int SetLockHead(int selectIOval);
//
void PowerUpFindHome(void)
{
	int nRet;

	//-------------------------
	m_Pause = 0;	//  0
	//ResetVibration();	//
	SetLockHead(0);		// OUT24,20,12 ,
	nRet = SUCCEED;
	do{  
		//------find home---------------
		dspstatus = DSPFINDHOME;
		nRet = FindMachineHome(); 		//
        OffsetOrginSave(TORAM);	// OffsetX,OffsetY

		SaveCurrentBlade();	//

		if(nRet == SUCCEED)	break;		//
		SetSvon(ALLMOTOR,0);	//


		//------error loop---------------
alarmloop:
		EnableWRPara(1,1);	//

		MachineRdy = 0;
		
		ShowErrorMessage(nRet);	//
		PowerUpWaitToCancel(nRet);	//
		LastErrorCode = SUCCEED; //
		ClearAllBarrier();
		ClrMotorErrorAndSvon(AxisX);
		ClrMotorErrorAndSvon(AxisY);
		ClrMotorErrorAndSvon(AxisZ);
		ClrMotorErrorAndSvon(AxisU);
		nRet = NormMachineAlarmChk();		//---Fpga alarm -------X,Y----
		if(nRet != SUCCEED) goto alarmloop;
		BadFpgaWrite = 0;	//
		BadFpgaRead = 0;
		EnableWRPara(1,0);	//

	}while(1);
}

//------------------------------------------
extern int YaLiaoOn(int bOn) ; // bOn = 1 鏃, 鍘 鏂 姘 缂 钀 涓
extern int NegPressureAlarm_WiatOnce(void);	//  璐 鍘  楂, 鍒 鎶 璀 骞 绛 鍙 娑 鎴 鏆 鍋 閿偩,  寰 鐜 涓
extern int FZ1ParaSet(void);	// FZ1  TSK_yield_TSK
extern 	int 	bCaiDuang ;  // 瑁佹柇绾跨Щ鍔
extern void	SelHeadProc_A(int); // 鑱 鍔
extern BkmCoor HeadCoor;
extern int ManMaterialThicknessCHK();  //

//--------------------------------------------
F32 GetPlotLengthPPs()
{
	F32 PlotLengthPPs;
	PlotLengthPPs = PlotLength;	// units: 0.01mm
	PlotLengthPPs /= 100;	// 0.01mm --> mm
	PlotLengthPPs /= Precision;	// mm --> pps;
	return PlotLengthPPs;
}

//extern F32 GetMutexPointX();
//extern void SynLocalArea();	// 鍚屾 褰撳墠 Absx 鐨勫尯鍩
//--------  --------
//int ManualTransMaterial_Drag_A(I32 JiaLiaoPosition, I32 len,F32 vel,F32 tms,int bPN)  //
//{
//	//---- length pps ------
//	//F32 MaxPosx;
//	int nRet;
//	int bMutexPauseLock_bak;
//
//
//	nRet = SUCCEED;
//	if(!bPN)	//
//	{
//		if(nRet = QuestMutexMove(labs(len))) // // 鍚憍灏剧Щ鍔
//		{ //  鍙屾í姊佹墠浼氳繘鍏
//			F32 maxpps;
//			if(nRet == MUTEXSINGLEERR)	return nRet;	// 浜掓枼淇″彿 鍧 , 涓嶈兘杩愬姩
//			maxpps = GetMutexPointX();
//			if(labs(len) > maxpps)
//			{
//				if(len < 0)	len = -maxpps;
//				else		len = maxpps;
//				nRet = SUCCEED; //涓嶈兘绉诲姩, 璇峰皢 鍙︿竴鍙版í姊佺Щ鍒板師鐐  // 鍚憍灏剧Щ鍔
//			}
//		}
//		if(nRet != SUCCEED)	return nRet;
//		// 娉: 鑻 JiaLiaoPosition 瓒 闀垮害, TransMaterial_Drag 浼氶噸鏂拌
//		if(nRet = QuestMutexMove(labs(JiaLiaoPosition))) // 閫佹枡, 闈欐佷簰鏂,  缁濆搴ф爣,  妫娴嬫槸鍚︾浉鎾, 浼氳嚜鍔 妫娴 鏄惁鏄弻妯 , 涓嶈兘绉诲姩 // 鍚憍灏剧Щ鍔
//		{ //  鍙屾í姊佹墠浼氳繘鍏
//			F32 maxpps;
//			if(nRet == MUTEXSINGLEERR)	return nRet;	// 浜掓枼淇″彿 鍧 , 涓嶈兘杩愬姩
//			maxpps = GetMutexPointX();
//			if(labs(JiaLiaoPosition) > maxpps)
//			{
//				if(JiaLiaoPosition < 0) JiaLiaoPosition = -maxpps;
//				else					JiaLiaoPosition = maxpps;
//				nRet = SUCCEED; //涓嶈兘绉诲姩, 璇峰皢 鍙︿竴鍙版í姊佺Щ鍒板師鐐  // 鍚憍灏剧Щ鍔
//			}
//		}
//	}
//	//---- PN  ----
//	bMutexPauseLock_bak = bMutexPauseLock;
//	bMutexPauseLock = 1; 	// 璁句负闈欐佷簰鏂,  閿佸畾 ,
//	if(nRet == SUCCEED)		// 閫佹枡鏃堕渶閿佸畾
//	{
//		if(CardModel != 0)	// 鍙屾í姊, 璁句负 0 鍖, 骞 閿佸畾
//			SetLocalArea_A(0); // 璁剧疆 鏈満 涓 3 鍖哄煙 , 骞朵繚瀛樺埌 DualBeamVarBlock.ABeamArea 涓
//
//		nRet = TransMaterial_Drag(JiaLiaoPosition,len ,vel,tms,bPN); //鎵嬪姩閫佹枡 BK
//
//		if(CardModel != 0)	// 鍙屾í姊, 璁句负 0 鍖, 骞 閿佸畾
//		{
//			SynLocalArea();	// 鍚屾褰撳墠 Absx 鎵?鍖哄煙
//		}
//	}
//	bMutexPauseLock = bMutexPauseLock_bak;	// 鎭㈠ 浜掓枼鐘舵
//	return nRet;
//}

//int ManualTransMaterial_Drag(I32 JiaLiaoPosition, I32 len,F32 vel,F32 tms,int bPN)  //
//{
//	int nRet,bbk;
//	bbk = FunCode;  //
//	FunCode = MANUALTRANSMATERIAL;	//
//	nRet = ManualTransMaterial_Drag_A(JiaLiaoPosition, len,vel, tms, bPN);
//
//	ErrorChkSave(nRet);
//	FunCode = bbk;   // 鎭㈠ / 淇濆瓨 鍑洪敊鐮佺敤
//	return nRet;
//}


//extern void GetDuiDaoCoor_01mm(F32 *px,F32 *py); // px,py --units: 0.1mm
extern int bThereFz1;
//extern int ManualMillWashing(); //  鎵嬪姩 閾ｅ垁 娓呮礂

//----------------------------
int FzParaSet()  // Fz1鍙傛暟 璁剧疆
{
	int nRet,bbk;
	bbk = FunCode;  // 淇濆瓨 鍑洪敊鐮佺敤
	FunCode = FZ1DATASET;	// 鍒囧壊 鍔熻兘
	if(MachineModel == GLK_MACHINE)
		nRet = Glk_FZParaSet(1);	// 鍒囧壊姘斿帇 //Glk_FZParaSet(1)鎵嬪姩鐘舵佽瀹氫繚鎸佹皵鍘, 姘 鍘 璁 缃 (涓嶈兘鍦 TSK_yield_TSK 涓皟鐢)
	else
	{
		nRet = FZ1ParaSet(); //  bThereFz1 , bThereFz1
		if(!bThereFz1)	nRet = SUCCEED;	// 鏃 FZ 鏉
	}
	ErrorChkSave(nRet);
	FunCode = bbk;   // 鎭㈠ / 淇濆瓨 鍑洪敊鐮佺敤
	return nRet;
}
//------ 鎵嬪姩杩囩獥 ---------
extern int 	Fun_Pause;
int AllManbite1(int nManbite)  //
{
	int nRet,bbk;
	bbk = FunCode;  // 淇濆瓨 鍑洪敊鐮佺敤
	FunCode = MANULAMANBITE;	// 
	Fun_Pause = 0;	//  过窗 暂停标志 0
	switch(nManbite)
	{
	case 1:		// 0.22m/s
		nRet = Manbite1();
		break;
	case 2:		//   0.22m/s
		nRet = Manbite2();
		break;
	case 3:		//   0.1m/s
		nRet = Manbite3();
		break;
	case 4:		//
		nRet = Manbite4();
		break;
	default:
		nRet = SUCCEED;
		nManbite = 0;	//
		break;
	}
	Fun_Pause = 0;	// 过窗 暂停标志 0
	ErrorChkSave(nRet);
	FunCode = bbk;   //
	return nRet;
}

//--------------------------------
int bNeedManualWash=0 ;	// 璁剧疆 鎵嬪姩 娓呮礂
//------------------------------------------------
extern int bGLK_EOTtoggle;
extern void PK2ReceiveMaterial(int bRevDir); // PK2 鏀舵枡
extern int bPK2ReceiveMaterial;
extern int bDirPointMove;	// 甯︽柟鍚 鐨 鐐瑰埌鐐圭Щ鍔

void Convert01mm_pps(F32 dx,F32 dy,F32 *px,F32 *py) // unit: 0.01mm-->pps
{
	dx /= 100.0;		//mm
	dx /= Precision;	//pps
	dy /= 100.0;
	dy /= Precision;
	*px = FtoINT(dx);
	*py = FtoINT(dy);
}

extern int FLAG_OLSx[3];
int GetLaserError()
{
	int nRet = SUCCEED;
	if(!FLAG_OLSx[1])		nRet = HIGHVOTAGEERROR;       // 激光高压报警//INTERRUPT
	else
		if(!FLAG_OLSx[2])	nRet = HIGHTEMPERATUREERROR;  // 水冷 或  激光温度报警 //IN
	else				nRet = SUCCEED;
	return nRet;
}
extern int LaserOnOff(int bOn); 	// 不开关使能， 只 开关 PWM 的有无
int FixPoint_laserLight() // 点射
{
//	int cnt,i,endtime,
	int nRet = SUCCEED;
//	U32 Tx1;
	//U32 nxms = 5000L;
	U32 Tx = m_Para.ExpandPara[15]; // 无符号，单位：毫秒
	if(Tx < 1.0)  Tx = 1.0;
	Tx *= 1000L;	//化为 us
	//SetXY2_Position(0,0,0);
	//DELAY_US(200000); // 0.2s
	WaitQueueEmpty(1000000);
	GetLaserPWM_byTiDu_Pwr(); // 取激光 参数并 设置 激光功率  取 激光功率参数 到 laserPara 中
	nRet = GetLaserError();
	if(nRet != SUCCEED)  { OnlyLaserEnFlagOn_ini(0); return nRet; }
	nRet = LaserOnOff(1);	// 出光
	if(nRet != SUCCEED){  OnlyLaserEnFlagOn_ini(0); return nRet;}
	DELAY_US(Tx);
	nRet = LaserOnOff(0);	// 关光
	DELAY_US(200000); // 0.2s
	nRet = OnlyLaserEnFlagOn_ini(0); // 关使能
	DELAY_US(100000);
	return nRet;
}

int MovePoint_laserLight(I32 dx,I32 dy) // 移动出光,uint:0.01mm
{
	int nRet = SUCCEED;
//	F32 acc;
//	F32 vel;
	//-------------------------------------
	if(dx == 0L && dy == 0L)  return SUCCEED;
	//------ 准备 ----------------
	WaitQueueEmpty(1000000);
	GetLaserPWM_byTiDu_Pwr(); // 取激光 参数并 设置 激光功率  取 激光功率参数 到 laserPara 中
	nRet = GetLaserError();
	if(nRet != SUCCEED)  { OnlyLaserEnFlagOn_ini(0); return nRet; }
	//------- 出光 ------------------
	nRet = LaserOnOff(1);	// 出光
	if(nRet != SUCCEED){  OnlyLaserEnFlagOn_ini(0); return nRet;}

	//-----------运动-------------------
//	vel = MachineCutting_Vel; //m_Para.ExpandPara[13];		// 激光最大速度 cm/s
//	vel = FtoINT(vel*10.0/Precision);	// cm/s --> pps/s
//	vel = min(MachineUnCutting_Vel,vel);
//	acc = 0.0;
	nRet = PointMove( dx,dy,TACCMODE); // 运动
	LaserOnOff(0); // 关光
	WaitQueueEmpty(1000000);
	DELAY_US(200000); // 0.2s
	OnlyLaserEnFlagOn_ini(0); // 关激光使能
	DELAY_US(100000);
	return nRet;

}

extern int GalvoCompXYtoFpga();
extern int GalvoCompZtoFpga();
extern int bSetLaserParaFresh;
extern void Aki_ResetZero(); 	// 重新设置零点
int bResetAkiZero = 0;
extern 	StartAkiBaseChk(int );	// 重新计算 零点 2a
extern int	bSaveGalvoZpara,bSaveGalvoXYpara ;
extern int freshLaserPara();  // 返回 SUCCEED,QUEUEOVER. 齿轮比,XY2_100_EN,滤波时间，飞行切割允许，内/外选择，编码器AB相选择。 发送 飞行切割 参数
//extern void SetGalvoDirect();
extern int bSetGalvoDirFresh;

int DspIdleExecute(int *pbAlarm)  //鏉ヨ嚜鍛戒护涓庢寜閿
{
	//CPU_SR_ALLOC();
	int nRet = SUCCEED;
	int bDirMove = 0;  // 甯︽柟鍚 绉诲姩
	F32 acc = 0.0; 
	F32 vel = MachineUnCutting_Vel;

	*pbAlarm = SUCCEED;	//
	//-------  --------
	if(AlarmStatus != PAUSE && AlarmStatus != SUCCEED)  //
	{
		nRet = AlarmStatus;
		*pbAlarm = DSPALARM;
		return nRet;
	}
	//------ 写 FPGA GALVO XY_PARA -------
	if(bSaveGalvoXYpara)
	{
		bSaveGalvoXYpara = 0;
		nRet = GalvoCompXYtoFpga();
		if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else					*pbAlarm = DSPALARM; //锟
		return nRet;
	}
	//------ 写 FPGA GALVO Z_PARA -------
	if(bSaveGalvoZpara)
	{
		bSaveGalvoZpara = 0;
		nRet = GalvoCompZtoFpga();
		if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else					*pbAlarm = DSPALARM; //锟
		return nRet;
	}

	//-----设置 送料 相关参数 ， 编码器 送料比例，AB 相， 滤波时间， 是否飞行 --------
	if(bSetLaserParaFresh) {
		bSetLaserParaFresh = 0;
		nRet = freshLaserPara();
		if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else					*pbAlarm = DSPALARM; //
		return nRet;
	}
	//---- 设置 振镜 运动方向，设置 送编码 计数方向 --------------

	if(bSetGalvoDirFresh || bWirte_W_dir) {
		bSetGalvoDirFresh = 0; bWirte_W_dir = 0;
		SetMotorDir(X_dir,Y_dir,Z_dir,0,0,W_dir,0,0,0,0);  //  设定   x,y,z,W  电机方向
		return SUCCEED;
	}

	//-------  --mcu-----
	if(bValueSet)	//
	{
		printf("\n FzParaSet! ");
		bValueSet = 0;	//涓 鍐 璁 缃
		nRet = FzParaSet();  // 浼氭牴鎹 bThereFz1 鏉挎槸鍚﹀瓨鍦 鏉ョ‘瀹 鏄惁鎶ラ敊, bThereFz1 鐢辨帴鏀舵牸寮 纭畾, 榛樿 鏃 FZ1 , Fz1鍙傛暟 璁剧疆
		if(nRet != SUCCEED) { *pbAlarm = DSPALARM; return nRet;}	//鎶ヨ // 杩 鍥 鍑 閿 淇 鎭
	}
	//------- 存 参数 时 的 移动 -------------
	if(bSaveParaMove)
	{
		Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
		//------ 当 前 刀 具  转 到 0 处 , 有 方 向 判 断-----------
		nRet = RotatePluseTo(0); 	// 转 到 0 处 , 有 方 向 判 断
		//------- 使 用  的 偏 移 量 , 移 动 到 位 --------------------
		ParaToMotion();  // 报 警  初 始 化 则 不 会 运 动
		if(nRet != SUCCEED) { *pbAlarm = DSPALARM; return nRet;}
	}
	//----------激光 点射 -------------
	if(ManualLaserPoint.bLaserUsed)
	{
		ManualLaserPoint.bLaserUsed = 0;   // 设出光 标志
		//if(currentBladeNum == LASERBLADE)
		{
			dspstatus = DSPOTHERMOVE; // 修改状态
			if(ManualLaserPoint.bFixPoint == 1)  //位置是否固定
			{
				nRet = FixPoint_laserLight(); // 固定位置点射出光
			}else{
				F32 absx = ManualLaserPoint.Dx + Absx * Precision * 100.0;	//unit: 0.01mm 转换为 绝对座标
				F32 absy = ManualLaserPoint.Dy + Absy * Precision * 100.0;  // unit: 0.01mm 转换为 绝对座标
				nRet = MovePoint_laserLight(absx,absy);
			}
			dspstatus = DSPIDLE;

		}
//		else{
//			nRet = CURRENTBLADEUNSPORTERROR; //当前 刀具 不支持 该功能
//		}
		if(nRet == PAUSE || nRet == CANCEL)  //
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					dspstatus = DSPIDLE;
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		return nRet;
	}

	//----------  -----------
	if(bManualResetHead)  //
	{
		printf("\n Manual reset head!");
		YaLiaoOn(0);//
		dspstatus = MANUALRESETHEAD;	//鎵嬪姩澶嶄綅鏈
		nRet = ManualResetHead();

		bManualResetHead = 0;
		if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else					*pbAlarm = DSPALARM; //锟
		return nRet;
	}
	//--------------------------
	if(	bPreView)//
	{
		//F32 PlotLengthPPs;
		printf("\n Preview move!");
		//YaLiaoOn(0);//
		dspstatus = DSPPREVIEW;
		bPreView = 0; 	
		nRet = PreViewMove(); //
		if(nRet == PAUSE || nRet == CANCEL)  //
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					dspstatus = DSPIDLE;	
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		return nRet;
	}
	//---------------------------------------
	if(IsManualMove())  // ManualMove
	{
		//-------manualmove---------
		bRealTime = 1;
		nRet = ManualMove(HandlerAcc*10);  //
		
		bRealTime = 0;	//
		//--------------------------
		if(nRet == PAUSE || nRet == CANCEL)  //
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					dspstatus = DSPIDLE;	
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		return nRet;
	}
	//-----   Point to Point--------------------------------
	if(bDirPointMove)	//  bPointMove
	{	//F32 dz; int bDir; F32 dx,dy;
		printf(" Point_Move1 ");
		bDirPointMove = 0;
		//------------
//		bDirMove = 1;
		bPointMove = 1; //
		bZPointMove = 0; //
		bHighAdjustPoint = 0;	//
	}

	//-----  Point to Point--------------------------------
	if(bPointMove)	//
	{	
		printf(" Point_Move2 ");
		YaLiaoOn(0);//
		dspstatus = DSPOTHERMOVE;
		nRet = PointMove( PCPoint.LxPos,PCPoint.LyPos,TACCMODE);
		bZPointMove = 0;
		bPointMove = 0;
		bHighAdjustPoint = 0;	// 娓呴櫎 鑷姩瀵瑰垁鐐 绉诲姩
//PointMoveLoop:
		if(nRet == PAUSE || nRet == CANCEL)  // 鏍 鎹 杩 鍥 鍊 纭 瀹 涓 涓 鍔 浣
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					{dspstatus = DSPIDLE; 	 } 
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		return nRet;
	}
	//------------------------------
	if(bOrignMove)	//
	{
		int bbk;
		bbk = FunCode;  // 淇濆瓨 鍑洪敊鐮佺敤
		FunCode = ORIGNMOVE;	// 
		printf("\n To abs ORG!");
		YaLiaoOn(0);//
		dspstatus = DSPOTHERMOVE;
		bOrignMove = 0;
		//
		//Mutex_Pause = 0; 	//
		nRet = MoveTo(OffsetX,OffsetY,MachineUnCutting_Vel,MachineEmpty_acc,1);
		ErrorChkSave(nRet);
		FunCode = bbk;   // 鎭㈠ / 淇濆瓨 鍑洪敊鐮佺敤

		if(nRet == PAUSE || nRet == CANCEL)  //鏍规嵁杩斿洖鍊肩‘瀹氫笅涓鍔ㄤ綔
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					dspstatus = DSPIDLE;	
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		RotatePluseTo(0);	//Z绉诲埌0,鏃犳柟鍚戞椂涓嶈浆鍔

		return nRet;
	}
	//-----------------------------
	if(bOffsetOrignMove) { bOffsetOrignMove = 0 ; }
//	if(bOffsetOrignMove) //
//	{
//		F32 maxx,maxy;
//		int bbk;
//		//---------------
//		bbk = FunCode;  // 淇濆瓨 鍑洪敊鐮佺敤
//		FunCode = ORIGNMOVE;	//
//		//----------------------------
//		YaLiaoOn(0);// 鎶 姘 缂
//		dspstatus = DSPOTHERMOVE;
//		bOffsetOrignMove = 0;
//		GetMaxXY(&maxx,&maxy);
//		maxx = (maxx < OffsetX) ? maxx : (OffsetX);
//		maxy = (maxy < OffsetY) ? maxy : (OffsetY);
//		printf("\n To offset ORG!");
//		nRet = MoveTo(maxx,maxy,MachineUnCutting_Vel,MachineEmpty_acc,1);
//		ErrorChkSave(nRet);
//		FunCode = bbk;   // 鎭㈠ / 淇濆瓨 鍑洪敊鐮佺敤
//		if(nRet == PAUSE || nRet == CANCEL)  //鏍规嵁杩斿洖鍊肩‘瀹氫笅涓鍔ㄤ綔
//		{
//			int nRet1 = GetPauseCase();
//			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
//			else 					dspstatus = DSPIDLE;
//		}
//		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
//		else						*pbAlarm = DSPALARM;
//
//			RotatePluseTo(0);	//Z绉诲埌0,鏃犳柟鍚戞椂涓嶈浆鍔
//		return nRet;
//	}
	//-------------------
	if(bPenDown || bChangeSocket)
	{
		YaLiaoOn(0);//  抬压料

		//----------------
		dspstatus = DSPOTHERMOVE;	  //
		if(bChangeSocket)
		{
			printf("\n Man_Chg Blade!");
			nRet = ChangeSocketA(ManualPenNo);  //
		}
		else
		{
			printf("\n Man_pen updown!");
			nRet = PenDown(ManualPenNo);	 //
		} 	
//		if(MachineModel == GLK_MACHINE && ManualPenNo == 0) 	//
//		{
//			if(CurrentDownGrade < 1) 	GLK_OnOffVibration(CurrentDownGrade,0);	// 鍏 澶 瑁 鎸 鍔 鍒
//		}
		bPenDown = FALSE;
		bChangeSocket = FALSE;
		//----------------------------------------------
		if(nRet == PAUSE || nRet == CANCEL)  //鏍规嵁杩斿洖鍊肩‘瀹氫笅涓鍔ㄤ綔
		{
			int nRet1 = GetPauseCase();
			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
			else 					dspstatus = DSPIDLE;	
		}
		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else						*pbAlarm = DSPALARM;
		return nRet;
	}
	//------- ---------
	if(NeedManualHigh)	//	//  1---钀戒笅, 2---鎶捣 , 3---姣涘埛闄 鍒3cm 澶
	{
		NeedManualHigh = 0;			 
	}
	//------- -------------------------
	//----------------
	if(bNeedManualWash)	//
	{
		//---------------
		bNeedManualWash = 0;
	}
	//------------ -----------
	if(bFindThick)	//
	{
		bFindThick = 0;
	}
	//----------------
//	if(bChkWaitCmd) //
//	{
//		int err;
//		bChkWaitCmd = 0;
//
//		dspstatus = DSPOTHERMOVE;	  //
//
//		nRet = WaitMillingStop(1,9000,&err,1);	// 杩斿洖 0, CANCEL=3, TIMEROVER=B3
//		if(nRet == SUCCEED)
//		{
//			if(err == 0)		nRet = MILLCANTSTOP;	// 閾ｅ垁鏈仠
//			else if(err != 5)	nRet = MILLINGERROR;	// 閾ｅ垁 鍑洪敊
//		}
//		//-----------------------------------------
//		if(nRet == PAUSE || nRet == CANCEL)  //鏍规嵁杩斿洖鍊肩‘瀹氫笅涓鍔ㄤ綔
//		{
//			int nRet1 = GetPauseCase();
//			if(nRet1 != SUCCEED){	*pbAlarm = DSPALARM; nRet = nRet1;	}
//			else 					dspstatus = DSPIDLE;
//		}
//		else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
//		else						*pbAlarm = DSPALARM;
//		return nRet;
//
//	}
	//------- -------
//	if(bManEnterSweep)
//	{
//		bManEnterSweep = 0;
//		nRet = ManEnterSweepBlade();	// 杩涘叆鎵嬪姩 鎹㈠垁
//		if(nRet != SUCCEED)
//			*pbAlarm = DSPALARM;
//		return nRet;
//	}
	//-----------------
	//----------------
	if(bManualSocketUp)
	{
		int iUp = bManualSocketUp;
		bManualSocketUp = 0;
		if(iUp == 1)	// 鎶捣
		{
			nRet = socketUpDown(1,0); // 1 琛ㄧず 妲藉崌璧, 涓嶈兘鐢ㄤ簬 BKM1
		}
		else	// 钀戒笅
		{
			nRet = socketUpDown(0,0); //鍏抽棴, 1 琛ㄧず 妲藉崌璧, 涓嶈兘鐢ㄤ簬 BKM1
		}
		if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
		else					*pbAlarm = DSPALARM;
		return nRet;
	}

	//------- GLK EOT ----------
//	if(bGLK_EOTtoggle)
//	{
//		bGLK_EOTtoggle = 0;
//		if(DspIOBlock.X010 != 0) GLK_OnOffVibration(CurrentDownGrade,1);	//寮 on
//		else					 GLK_OnOffVibration(CurrentDownGrade,0); //  寤惰繜 鍏 off , 鏃堕棿闀
//	}

	//----NoRetAllPenUp() 鐨勮鎶ユ娴 LastErrorCode --------
	nRet = LastErrorCode;	// 璇ユ爣蹇楃敱 绋嬪簭鍑洪敊鏃剁疆涓
	if(nRet != SUCCEED) // 鐢辫皟鐢 绋嬪簭 淇濆瓨鍑洪敊鐮
	{
		*pbAlarm = DSPALARM;
		return nRet;
	}
	

	//--------------------------------------------
	return nRet;
}

//-------------------
void AlarmToIni(void)  // 鎶ヨ鍒濆鍖
{
	//int nRet;
//	Socket4OnOff(0);	// 鍏冲惛姘2,  鎶帇鏂欑洏
//	if(MachineModel == GLK_MACHINE)
//		GLK_OnOffVibration(0,0);	// 鍏 澶 瑁 鎸 鍔 鍒

	//---------- IO鎶垁绗---------------
	IOPenUp();  // 涓嶆 CurrentIndex



}

//----------------------

int AlarmFlashTime = -1;	// 鏃
timeCallback_x AlarmFlashTime_callback;
int FlashStep = 0;	//AlarmToggle = 0;
int darktime = 0;  // 鏆楁椂 鏃堕棿 ms
int lighttime = 0;	// 浜椂 鏃堕棿 ms
//int DspAlarmStatus = 0;
void AlarmFlash()
{
	CPU_SR_ALLOC();

	
	switch(FlashStep)
	{
		case 0:	// 红灯灭，绿灯 亮，
			GREENSTATUSLEDSET;		// 绿灯 亮，
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	// 停止
			REDSTATUSLEDCLR;  	  //Read light 
			break;
		case 1: // 红 灯 亮，绿来灭  // 红灯闪
			GREENSTATUSLEDCLR;  // 绿灯 灭，
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	// 先停止闪
			AlarmFlashTime = MSetAlarm(AlarmFlash,lighttime+10,0,&AlarmFlashTime_callback);	// 计时
			REDSTATUSLEDSET;  	  //Read light 
			DisableInterrupt;
			FlashStep = 2;		// 转 2
			EnableInterrupt;
			break;
		case 2: // 红灯 灭，绿灯灭 // 红灯闪
			GREENSTATUSLEDCLR; // 绿灯灭
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	// 先停止 计时
			AlarmFlashTime = MSetAlarm(AlarmFlash,darktime+10,0,&AlarmFlashTime_callback);	// 启动计时
			REDSTATUSLEDCLR;  	  //Red 灭
			DisableInterrupt;
			FlashStep = 1;		// 转 红灯 亮
			EnableInterrupt;
			break;
		case 3: // 红灯亮，绿灯灭
			GREENSTATUSLEDCLR; // 绿灯灭
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	// 停 闪
			REDSTATUSLEDSET;  	  // 红灯 亮
			break;
		case 4: //红灭灭， 绿 灯 亮  // 绿灯闪
			REDSTATUSLEDCLR;  // 红灯灭
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	//
			AlarmFlashTime = MSetAlarm(AlarmFlash,lighttime+10,0,&AlarmFlashTime_callback);	//
			GREENSTATUSLEDSET;  	  //Green light 
			DisableInterrupt;
			FlashStep = 5;		// 涓嬫鐏
			EnableInterrupt;
			break;
		case 5: //红灯灭， 绿灯 灭  // 绿灯闪
			REDSTATUSLEDCLR;  //
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	//
			AlarmFlashTime = MSetAlarm(AlarmFlash,darktime+10,0,&AlarmFlashTime_callback);	//
			GREENSTATUSLEDCLR;  	  //Green light 
			DisableInterrupt;
			FlashStep = 4;		// 涓嬫 浜
			EnableInterrupt;
			break;
		case 6: // 红灯亮，绿灯亮
			REDSTATUSLEDSET;  // 绾 鐏 鐏
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	// 鍒犻櫎 鎶ヨ  鏃堕挓
			AlarmFlashTime = MSetAlarm(AlarmFlash,lighttime+10,0,&AlarmFlashTime_callback);	// 瀹氭椂 浜椂
			GREENSTATUSLEDSET;  	  //Green light 
			DisableInterrupt;
			FlashStep = 7;		//
			EnableInterrupt;
			break;
		case 7: // 红灯灭，绿灯灭
			REDSTATUSLEDCLR;  // 绾 鐏 浜
			AlarmFlashTime = MDelAlarm(AlarmFlashTime,AlarmFlashTime_callback);	//
			AlarmFlashTime = MSetAlarm(AlarmFlash,darktime+10,0,&AlarmFlashTime_callback);	//
			GREENSTATUSLEDCLR;  //
			DisableInterrupt;
			FlashStep = 6;		//
			EnableInterrupt;
			break;

		default:
			break;
	}
	
}

//----------------------------------------------------
void SetLedFlash(int LightTime,int DarkTime,int step)
{
	 CPU_SR_ALLOC();
	 darktime = DarkTime;  // 鏆楁椂 鏃堕棿 ms
	 lighttime = LightTime;	// 浜椂 鏃堕棿 ms
	 DisableInterrupt;
	 FlashStep = step;		// 杞负闂寒
	 EnableInterrupt;
	 AlarmFlash();	// 鍚姩
}

//------------------------------------------------
void SetRedGreenFlash(int LightTime,int DarkTime)	// 璁剧疆 鎶ヨ 鐏棯
{
#define GREENREDFLASH 	6
	SetLedFlash(LightTime,DarkTime,GREENREDFLASH);
#undef GREENREDFLASH
}


void SetGreenFlash(int LightTime,int DarkTime)	// 璁剧疆 鎶ヨ 鐏棯
{
#define GREENFLASH 	4
	SetLedFlash(LightTime,DarkTime,GREENFLASH);
#undef GREENFLASH
}


void SetAlarmFlash(int LightTime,int DarkTime)	// 璁剧疆 鎶ヨ 鐏棯
{
#define REDFLASH 	1
	SetLedFlash(LightTime,DarkTime,REDFLASH);
#undef REDFLASH
}


void ClrAlarmFlash(void)	// 娓呮姤璀 闂儊
{
	 CPU_SR_ALLOC();

	REDSTATUSLEDCLR;		// 绾 鐏 鐏
	GREENSTATUSLEDSET;		// 浜豢鐏

#define EVEDARK 	0
	 DisableInterrupt;
	 FlashStep = EVEDARK;		// 杞负闂寒
	 EnableInterrupt;
	 AlarmFlash();	// 鍚姩
#undef EVEDARK
}

int bEnIntelligence = 0; //刀智能 硬件 开启，还有刀智能 bAki_En （软件 ） // 刀智能 参数   ExpandPara[57].bit7 允许
//---------------------------
extern int SetZcomPls(I16 dtplsCnts); // 设置 补偿值
extern CPU_INT08U CreateKeyScan(void *pData);
//extern CPU_INT08U CreateRWFpga(); // 璇诲啓 FPGA 绾跨▼
extern CPU_INT08U WakeUpWrFpga();
extern int TuWenPLCPressureSet(BCutterParaInfo *pPara); // 璁剧疆 PLC 鍒鍘, 鑷姩 妫娴 ENPLCPEN
extern int GetPLCVersion();	// 鍙 PLC 鐗 鏈彿
extern void IniMachineAcc();
extern F32 VibrationTimeDriverMint();	// 初始化 最小时间 并 响应 减振 时间 及 机头 加时间
//extern void IniDistanceAccTable();	// 加速度用
extern bool SetClrOut(int Clrno,int bOn);	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)
extern int bUsedScicEEprom_thread;
extern I16 GetAlarm(void);  		//----------报警检测----

/**********************************************************************
* Function: main()
*
* Description: Main function for F2833x 
**********************************************************************/
//extern int InitialAki_val(); // 初始化 AKI
extern int main_x( void );
extern void EnableZcomPls();
extern void iniLaserPara();
extern void SPICLKLOW(void);
extern void SPIUNSELSB(void);


void CutterMainApp(void *pdata)  // 涓荤▼ main
{
	CPU_SR_ALLOC();
	int nRet,EmgTime,bemg;
	int tmp,bSet;

	(void)&pdata;


	//--- Initialize the Flash and OTP ----------
	bErrorSaved = 0; 	// 涓嶅啓鍑洪敊鐮
	bInterruptErrSaved = 0;	//

	 
	//----  DMA,PWM, ADC , , ----------
	TSK_cnt = 2;	// TSK   DMA2 DMA3
	PWMandADC_Config();	// PWM = 150K HZ , ADC=10kHz SOCA ADC
	DMACH2_DataCpy_ini();  //  DMA2  RAM--RAM,
	DMACH3_DataCpy_ini();	//  DMA3  RAM--XRAM,

	//--------------------------------------
	iniErrorBuffer();	//
	scia_fifo_init();	//  ini scia  115200
   //--------------------------------------------------------------------------
   //---control motion card and check read FPGA's data-- ---------
	REDSTATUSLEDCLR;  //
	GREENSTATUSLEDCLR;  // led INI 
	bInMainprog = 0; //
	CurrentDownGrade = 0;

	//-------------Fpga  174ms----------
	OSTimeDly(25);	//  DELAY_US(50000);	//50ms
	printf("\n iEcho cutter control software version: ");
	printf(VersionNum);		//
	OSTimeDly(5);	//DELAY_US(10000);	//10ms
	//------ ----------
	IniKeyData(); //
	RegisterKeyRepFun(SpecialKeyRep,0);	// NormalKeyRep
	CreateKeyScan(0);		//
	CreateTimeDispatch();	//  ,dspScan)
   //------------eeprom initialize--------------
	printf("\n 1. Start EEPROM!");
	OSTimeDly(1);	//DELAY_US(2000);	//2ms
	dspstatus = INIEEPROM; //  eeprom  eeprom
	FunCode = POWERUP;   //
	nRet = EEpromInitialize(); // ,  EEprom

	//------ram test 显示 RAM 检测是否 出错 ---ramcheck1,2,3 不为0 则出错 ---------
	//1,2
	printf("\n 2. Start XRAM! ");
	OSTimeDly(1);	//DELAY_US(3000);	//3ms
	dspstatus = INIXRAM; 
	nRet = XRamErrorCheck();	//   2s, XRam  1s/娆
	OSTimeDly(1);	//DELAY_US(2000); //2ms
	iniErrorBuffer();	//
	
	//------- RAM  --  ---------
	printf("\n 3. Start Shadow!");
	OSTimeDly(1);	//DELAY_US(2000);			//(20000); //2ms
	GetDefaultSpecialPara(&SpecialPara);  // SpecialPara
	for(tmp=0;tmp<2;tmp++)
	{
		nRet = IniSpicalParaShadow(); //  EEpromTemp[600] ,  MachineModel  Special  , read machine model
		if(nRet == TRUE) { printf("SUCCEED"); break; }
	}
	//-----------------
	printf("\n 4. MainBoard "); //
	if(!FetchMainBoardVer(&MainBoardNo)) 
		printf("Unknow mainboard ver, use seted ver."); //
	ShowMainBoardMessage(MainBoardNo); //  , CAN  XIN9 , XIN12, SDO
	 
	//------ SpecialPara ------
	printf("\n 4.1 Machine model:"); //
	bSet = DispMachineModel();		//  0
	OSTimeDly(1);	//DELAY_US(2000);	//(20000); //2ms

	//------  MachineModelSet ---------------
	printf("\n 4.2 HeadModel ");
	if(bSet)	printf("set.");
	else		printf("unset.");
	OSTimeDly(1);	//DELAY_US(2000);	//(20000); //2ms
	GetMachineHeadPara(); //   when pwoer up
	//----------------  ---------------
	printf("\n 4.3 CardModel: ");
	CardModel = ((SpecialPara.funcword2 >> 2) & 0x03);	// 0 --鍗曪拷,1--涓, 2--浠, 3--鏈畾涔
	if(CardModel)	SetS_XBit(22,1);	// 双横梁
	else			SetS_XBit(22,0);	// 单横梁
	noCutMutex = GetBitValue((U16 *)&SpecialPara.funcword2,4);  // 取 无 互斥 标志
	if(noCutMutex)	SetS_XBit(23,1);	// 双横 梁 不 互斥 标志
	else			SetS_XBit(23,0);	// 双横 梁 不 互斥 标志
	if(!bSet)	printf("unset.");
	else
	{
		if(CardModel == 0)		printf("Single card.");
		else if(CardModel == 1)	printf("Main card.");
		else					printf("Slave card.");
	}
	//------- FPGA initialize--------------
	printf("\n 5. Start FPGA! ");
	WakeUpWrFpga();	//  开启 写 FPGA 线程
	dspstatus = STARTFPGA;
	//-----FPGA ------
	OSTimeDly(50);	//DELAY_US(100000);	//100ms,Fpga  174ms
	nRet = FpgaInitialize();	//Fpga 振镜 ini
	//IniFpgaPWMBlock();	// 初始化 FPGA PWM
	printf(" FPGA SUCCEED! ");
	OSTimeDly(1);	//DELAY_US(2000); //2ms
	//-----------
	bRealTime = 1;
	InitializeFpgaIO();	//
	bRealTime = 0;
 	//----------------- ----------------------------
	DisableInterrupt;
	PieCtrlRegs.PIEIER1.bit.INTx7 = 1;		//FPGA, Enable TINT0 in the PIE: Group 1 interrupt 7
    XIntruptRegs.XINT3CR.bit.ENABLE = 1;	//  PLS , 12_1 涓柇, xint1  , FPGA
	XIntruptRegs.XINT2CR.bit.ENABLE = 1;	//1_5   XINT2
	EnableInterrupt;
	//------------------------------------------------
	printf("\n 6.Up all pen! Close laser. ");	//
	FPGA_DELAY(100000); //IOPenUp(); // CurrentIndex by wuyj ---2012.4.11
	//ESTOP0;
	//iniLaserPara();  // 激光 初始化， io口全清 0.
	XIN10IniToOutPWM();// XIN10 GLSA ----振动刀速度控制端(PWM) 改为输出口 ,非GLK且 bit25=1时为SPI_SDO。-高速(变为输出)
	//if(MachineModel == GLK_MACHINE)	XIN12IniToOutPWM();	//GLK XIN12 为 PWM
	printf(" \n 7. ECan INI:");	
	if(MainBoardNo !=0 ) // 2.1
	{
		printf("Initialized.");
		InitECanGpio();		//  CAN
		InitECan();    		//    initialize the eCAN module to a known state
	}
	else 	printf("Uninitialized.");

	//----------------------------------------------
	//
	//------- ------
	//SetClrOut(2,0);	//
	//SetClrOut(3,0); //


	//--------建立 写 参数 线程 ， 为 修改 参数 准备 ---------
	TSK_cnt = 0;	//  TSK  EEPROM
	ScibStrToScibOut_Tsk();	// 建 交互 显示 线程

	//------------- --------------
 	printf("\n 8.Load machine model!\n");	
	IniEEpromShadow();	//  initialize eeprom ram shadow
    bAlarmQuick = 0;
	OffIOVibration();	//
	MachineModelSet();	//  CutterValue_fix, m_Para  2s,    2s
	OSTimeDly(1);	//DELAY_US(3000);	//3ms


	//---------- ---------------------
	printf("\n 9.Load parameters! ");	
	dspstatus = INISYSPARA;
	main_ini();
	OffsetOrginSet();	// 设置 0 点

	//--------设置 所有 梯度 与 激光参数 laserPara ---------
	OSTimeDly(100);	//DELAY_US(200000);	//200ms
	//----------  ----------------
 	printf("\n 10.Initialize hpgl ! ");	
    IniHpglEncode();	//
	ShowMachineMessageToScib();	//显示 序列号. 为 对 接 GPRS 而 用
	OSTimeDly(50);	//DELAY_US(100000);	//100ms
	//OSTimeDly(1000);	//DELAY_US(2000000);  // 等 电机启动 2s
	//---- --------
	printf("\n 11. LCD Show  ");
	SetAlarmGrade(0); //
	InitialSCICToCom();	// scic
	//LCDShowMachinemod(); // LCD
	printf("\n 11.1 PLC Pressure  ");

	//-------  CANopen -------
	printf("\n 12 CanOpen Ini: ");
	if(MainBoardNo !=0 ) // 2.1
	{
		int Nodeid = m_Para.ExpandPara[202];  // CanOpen, 485
		if(Nodeid == 0) Nodeid = 1;
		else 			Nodeid &= 0x7F;
		printf(" Start! ");
		//--- CAN -------
		InitialCanCom();	//  CANA,CANB ,cana,canb
		//-------  canopen  --------
		CreateCanOpenTsk(); // canopen
		//------ canopen ---------
		canopeninit(1000000,Nodeid,Nodeid); //  canb,  1Mhz,id=1 , delta   0x21,0x22,0x23,0x24,0x25,0x26,0x2
		bCanOpenStart = 1;	// 鍚姩 CanOpen
	}
	else printf(" passed ");
	//-------- 485 --------
	printf("\n 12.1 485_CHK: ");
	{ //  485
		if(IS485COMMOD )	// 485
		{
			if(ISSV485CMD)
				SV485preUsedSet(); //  485
		}
	}

	//--------------------------------
	dspstatus = POWERUPSELFCHECK;	
	printf("\n 13.Program check! ");	
	bThereHead = 1;
	//----- -------Fpga alarm ------X,Y ---
	printf("\n 14.1 C Board check! SPI check!");	 // PowerUpSelfTest //等待 使能 键
	CreateSPICBoard_Tsk();	// 建  C 通信// 有 c 板
	CBoardSort = AREAWINDSTATUS;	//
	PowerUpSelfTest();   //等待 使能 键--X,Y-----


	GetPannelVersion();		//
	//--- , GLK sUCCEED -----
	{
		U16 nvacset = DSPnvac_set;
		DSPnvac_set = 10;           //
		nRet = Glk_FZParaSet(1);	// TSK_yield_TSK
		DSPnvac_set = nvacset;
	}
   //--------- ---------------
	SetAlarmGrade((bAlarmQuick || !bThereHead)); //
	printf("\n 15.1 You select  ");	
	if(bAlarmQuick) ShowMessageA(" Test model!");
	else			ShowMessageA(" Normal model!");


   	//--------------- ---------------------
	//IOPenUp();		// 抬 起 所
	OSTimeDly(100);	//DELAY_US(200000);	// 0.2s
	printf("\n 16.Find home !\n");	//
	XO13CLR;	// 24v
	DspIOBlock.X013 = 0;	//
	OSTimeDly(100);	//DELAY_US(200000);	// 200ms
	bManualResetHead = 0;
	dspstatus = DSPFINDHOME;
	printf( " Wait_10s");
	DELAY_US(10000000);  // 等 10s
	PowerUpFindHome();	//
	HPGL_Initialize(); 	//  HpglEncode

	//--------------------------------------------
	DisableInterrupt;
	bThereEmg = 0;		//
	EnableInterrupt;
	dspstatus = DSPIDLE;
	printf("\n 16.1 Read cruise Map! \n");
	OSTimeDly(100);	//DELAY_US(200000);	//200ms
	AlarmStatus = SUCCEED;
	bDigitalExit = 0;	//
	bFileCut = 0;		//
	bInMainprog = 1; 	//
	bUseDefaultPara = 0;	//

	//----  -------
	FunCode = FUNCIDLE;   //
	bErrorSaved = 1;	//
	DisableInterrupt;
	bInterruptErrSaved = 0;	//
	EnableInterrupt;

	//-------1s -------------
	bemg = 0;   //
	EmgTime = 0;	//
	SetClrOut(2,0);	//
	SetClrOut(3,0); //
	bUsedScicEEprom_thread = 1;	// 使用 线程写 EEPROM
	//---------- -------------------
	printf("\n 16.2 Set main keyboard \n");
	OSTimeDly(10);	//DELAY_US(20000);	//100ms
	RegisterKeyRepFun(NormalKeyRep,HandlerRep);	// keyrps_fun    ,Handrps_fun
	SetFileReceiveFlag(1);	// 开启文件接收
	EnableWRPara(1,1);	//
	//------- FPGA 版本检测 -----------
	//printf("\n 16.3 FPGA version chk:");
	ssprintf("\n 16.3 FPGA version chk:%d \n",FpgaVersion); // 序号, 版本号
	OSTimeDly(10);	//DELAY_US(20000);	//100ms


	bEnIntelligence = 0; // 关闭刀智能
	nRet = SUCCEED;
	//-----   PathMotionEnCode  -------
	bStackDisp = 1;	//
	ClearAllKeyFunc(); //
	LineLifeTestIni();  //
	printf("\n 17.Main loop! \n");
	//-----------发智能 传感器检测 ---------------------------
	//IniSigleAxistoContinuePls();	// 不写入FPGA 。 打开 飞行切割 送料 脉冲开关，设置 飞行切割 送料 以连续 方式工作

	//------------  设置 振镜 参数, 并开启 Galvo ， 从 扩展参数 中的值设置  ------------
	SetGalvoParatoFpga(); // 设置 飞行切割参数（振镜 参数）

	//------- 标签字形集字符串清0------------
	TableCharsIni();
	//LaserPowerUp(); // 激光电离
	//printf( " Wait_2s");
	//DELAY_US(2000000);
	//ClrQueueFpgaCmd(); // 清除 队列型指令 使用 0x8b，0x8a 命令
	//----- 激光送料 速度 正常 ----------
	TransJianShuSet(2); //2 表示 正常 送料速度



	//--------------------
	for(;;)   //
	{  
		//----------------------------
		tmp = nRet;
		bemg = IDLE_armChk();  //
		if(dspstatus != DSPALARM) {//
			if(bemg)  {//
				EmgTime++; // 5ms+10ms/
				if(EmgTime >= 67){	// 1s
					nRet = bemg;	//
					ErrorChkSave(nRet);
					LastErrorCode = SUCCEED; //
					SetAlarmCode(nRet);	//  dspstatus = DSPALARM;
					AlarmToIni();
				}
			}else {
				if(EmgTime)	EmgTime = 0;
			}
		}
		else 	//
		{
			if(bUseDefaultPara || bResetPowerUp){	 //
				bUseDefaultPara = 0;
				bResetPowerUp = 0;
				nRet = PLEASRESETPOWER; //
				SetAlarmCode(nRet);	// dspstatus = DSPALARM;
			}
			else nRet = tmp;
		}
		//-------- ---------
	  	switch(dspstatus)
		{
			case DSPFINDHOME:	//
				Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
				if(m_Para.ExpandPara[186]) socketUpDown(0,1); // 1
				nRet = FindMachineHome(); //
				bNeedCutData = TRUE;	//need resend files,
				if(nRet == SUCCEED) 	
				{
					dspstatus = DSPIDLE; 
					ClrAlarmFlash();
				}	//
				else{
					MachineRdy = 0;	//
					bXYreset = 0;
					bZreset = bUreset = 0;
					SetAlarmCode(nRet);	// dspstatus = DSPALARM;	//
				}
				break;
			case DSPIDLE:	//
			{
				int bDspWRN;	//
				FunCode = FUNCIDLE;
				nRet = SUCCEED;
				bManual = 0;
				m_Pause = 0;
				m_bStop = 0;
				bFastStop = 0; // 蹇熷仠娓 0 , 鏆傚仠鐢
				BarrierType = 0; //pause error type is null
				ClearAllBarrier_formain(); //

				TSK_yield_TSK();
				DELAY_US(10000);	//10ms   //璋冪敤閿搷搴 ,  DspIdleExecute 鍓嶉潰
				nRet = DspIdleExecute(&bDspWRN);	// 绌 闂 鐘 鎬  鍝 搴
				if(bDspWRN)  // 鎶ヨ (dspstatus == DSPALARM)
				{ SetAlarmCode(nRet); AlarmToIni(); goto DspAlarmLoop;}	// 鎶ヨ鏃堕渶鍒濆鍖
				nRet = KeyFuncRepScan();	// DSPIDLE 鍔熻兘閿 鍝嶅簲 , 涓嶉渶鍐嶆娴 nRet
				break;
			}
			case MANUALSWEEPBLADE:	//
				Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
				TSK_yield_TSK();
				ClrAlarmFlash();	// 娓 鐏棯
				if(SweepAlarm != SUCCEED)
				{
					SetAlarmCode(SweepAlarm);	// 璁捐鎶 ,dspstatus = DSPALARM;	// 璁句负鎶ヨ
					SweepAlarm = SUCCEED;
				}
				nRet = ManKeyFuncRepScan();	// 鎵嬪姩鐘舵 鍔熻兘閿 鍝嶅簲 , 涓嶉渶鍐嶆娴 nRet
				break;

			case DSPCUTTING:	//
				DisableInterrupt;
				dspstatus = DSPIDLE;
				EnableInterrupt;
				DisableInterrupt;
				dspstatus = DSPCUTTING;
				EnableInterrupt;
				Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
				bManual = 0;
				m_Pause = 0;
				m_bStop = 0;
				bFastStop = 0; //
				//TSK_yield_TSK();
				nRet = FileCutting();
				//-------  0-----------
				PauseSacc.bPause = 0;	// 0
				ClrAlarmFlash();	//
				if(nRet == PAUSE || nRet == CANCEL)  //
				{
					int nRet1;
					//ESTOP0;
					if(nRet == PAUSE) 		AlarmStatus = PAUSE;	//
					nRet1 = GetPauseCase();
					if(nRet1 != SUCCEED){	nRet = nRet1; SetAlarmCode(nRet);} //  AlarmDeal   AlarmStatus
					else 					dspstatus = DSPIDLE; 
				}
				else if(nRet == SUCCEED) 	dspstatus = DSPIDLE;
				else						SetAlarmCode(nRet);	// 璁捐鎶 , dspstatus = DSPALARM;
				//ESTOP0;
				if(dspstatus != DSPALARM) 	break;  //
				//ESTOP0;
				goto 	DspAlarmLoop;	// 转 报警
			default:
				ESTOP0;
				dspstatus = DSPALARM;
				nRet = DSPSTATUSERR;	// DSP 状态出错
				printf("/n dspstatus_ERR /n");
			case DSPALARM:	//  dsp
			{
DspAlarmLoop:
				//ESTOP0;
				Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
				bManual = 0;
				m_Pause = 0;
				bFastStop = 0; // 蹇熷仠娓 0 , 鏆傚仠鐢
				if(bResetPowerUp) 
				{
					nRet = PLEASRESETPOWER; // 璁鹃噸鏂颁笂鐢垫爣蹇
					bResetPowerUp = 0;
				}
			//--------------    ----------------------------
				AlarmDeal(nRet);		// LastErrorCode
				nRet = SUCCEED;
				TSK_yield_TSK();
			//---ALARM LED-------------------
				break;
			}
		}
		//------ 参数 保存 时的 运动 ------------
		if(dspstatus != DSPIDLE && bSaveParaMove){  // 参数 保存 动作 标志 清 0
			Clear_bSaveParaMove(); // 清 bSaveParaMove 标志
		}

		//-----------------------------
		XYChange_handler();	//  CAN
		TSK_yield_TSK();
		OSTimeDly(2);	//DELAY_US(4000);	//5ms
		
  }

}// end of main()

//------------------------main end --------------------------------------
//-----------------------------------------------------------------------
interrupt void spiTxFifoIsr(void)
{
 	//Uint16 i;
   OSIntEnter();
    SpiaRegs.SPIFFTX.bit.TXFFINTCLR=1;// Clear Interrupt flag
	PieCtrlRegs.PIEACK.all|=0x20;  	 //Writing a 1 to the respective interrupt bit clears the bit 
	OSIntExit();					 //and enables the PIE block to drive a pulse into the CPU interrupt 
									 //input if an interrupt is pending for that group. Issue PIE ACK
}
interrupt void spiRxFifoIsr(void)
{
 	OSIntEnter();
	SpiaRegs.SPIFFRX.bit.RXFFOVFCLR=1;  // Clear Overflow flag
	SpiaRegs.SPIFFRX.bit.RXFFINTCLR=1; 	// Clear Interrupt flag
	PieCtrlRegs.PIEACK.all|=0x20;       // Issue PIE ack
	OSIntExit();
}


//#include  <stdlib.h>
//#include  <malloc.h>

//extern unsigned int Timer1;
//unsigned int Timer1=0;  // 闂豢鏈?
//void FindHomeGreenFlash() // use in interrupt; Timer1 use for Green Led
//{
//	Timer1++;
//	if(dspstatus == DSPFINDHOME)	// 鎵惧師鐐
//	{
//		if(Timer1 %20 == 1) GREENSTATUSLEDSET;
//		if(Timer1 %20 == 2) GREENSTATUSLEDCLR;
//	}
//}
//

//int sddsd()  //娴嬭瘯 isqrt 涓 sincos 搴撳嚱鏁
//{
//	float x,y;
//	float sinx,cosx;
//	y = 0.272; // 寮у害
//	x = isqrt(y);
//	sincos(x,&sinx,&cosx);
//	return sinx;
//}
//--- end of file ----------------------------
//--- end of file ----------------------------
//--- end of file ----------------------------
//--- end of file ----------------------------
