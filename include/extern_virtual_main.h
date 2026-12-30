#ifndef extern_virtual_main_H
#define extern_virtual_main_H

#ifdef __cplusplus
extern "C" {
#endif

#include "..\include\Type_def.h"//"include\Type_def.h"
//#include "CommandDataDef.h"


#define  MAXSRAMSIZE  (128*8)//-384) //(128*8)
//typedef struct MsgObj {
 //   int        val[3];            /* message value */
//} MsgObj, *Msg;

////////////////////Main_BIOS.h///////////
extern int  m_Table_Sort;//0--left,1--right,2--total

extern unsigned char 	temp_SCIC[100];
extern int  			Show_Leng_SCIB_Leng;



//extern LINEMOTIONCODEQUE  m_pQ_v, QFlat;
//extern LINEMOTIONCODEQUE m_pQ_v;
//extern BOOL m_pQ_m_Append(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ);
//extern BOOL m_pQ_InsertHead(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ);
//extern BOOL m_pQ_HeadDec(PLINEMOTIONCODEQUE m_pQ);
//extern BOOL m_pQ_Remove(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ);
//extern BOOL m_pQ_RemoveEnd(PLINEMOTIONCODE  pElement,PLINEMOTIONCODEQUE m_pQ);
//extern void m_pQ_Clear(PLINEMOTIONCODEQUE m_pQ);
//extern BOOL m_pQ_IsEmpty(PLINEMOTIONCODEQUE m_pQ);
//extern int  m_pQ_PreMovePos(PLINEMOTIONCODEQUE m_pQ);
//extern int  m_pQ_MovePos(PLINEMOTIONCODEQUE m_pQ);
//extern PLINEMOTIONCODE m_pQ_GetNextID(PLINEMOTIONCODEQUE m_pQ);
//extern PLINEMOTIONCODE m_pQ_GetPreID(PLINEMOTIONCODEQUE m_pQ);
//extern int  m_pQ_SetPos(BOOL bHead,PLINEMOTIONCODEQUE m_pQ);
//extern int  m_pQ_GetQueueLen(PLINEMOTIONCODEQUE m_pQ);	//取已插入的个数
//extern int  m_pQ_GetQueueRemain(PLINEMOTIONCODEQUE m_pQ);
//extern int  m_pQ_GetEndData(PLINEMOTIONCODE dat,PLINEMOTIONCODEQUE m_pQ);
//extern PLINEMOTIONCODE m_pQ_GetEndID(PLINEMOTIONCODEQUE m_pQ);
///////////////oneview.h///////////////
#define READXYLINENO  6
#define SOCKETINFONO  7
#define CURRENTSOCKETINFONO  8
#define DIGITALINENO  0

//extern commanddata m_receivedata;
extern int m_datasort;
extern BOOL Received;
//extern BOOL CuttingIdle;
//extern BOOL Sendfinish;
extern BOOL bPumpOn;
extern BOOL m_bPen,m_bBlade1,m_bRedLight,m_bBlade2,m_bBlade3,m_bBlade4;//记录五种刀具的当前状态
//extern bool bChangeToolZreset; //baiyan zhuandao
//extern unsigned int  ad_qiyu;
//extern float deltqiyu;
extern void OnKeyPress(long *pstrKey);
extern void KoryModemReceive_2(void);
//extern void SRAM_addr_init(void);
extern int  Format(char * dest,I32 source);
//extern void Fill_Command_Show_And_Send(char Attri,int length,char * data);
extern bool Send_ReceiveReady();
extern void ProcessKey(int keyval,long X,long Y);
extern void StartReceiveCutData(bool bPara);
extern void ShowToolNum(int toolnum);
extern BOOL TransMaterial_Drag(I32 AbsX,I32 distance,F32 Maxvel,F32 tms, int bPN);
extern BOOL HMKoryMoveTo(I32 X, I32 Y,float angle);
extern bool MicroAdjustHigh(long microhigh);
extern bool DecideDspCommFail(I32 tempcount);
/////basemotion.h/////////////////////////
extern void CutEndAdjustXY();
extern void OnOffVibration(int BladeNum,BOOL on,int *err);
//extern BOOL GetMotionDir(MotionDir *nDir);
extern BOOL EndEnCode(void);
//extern BOOL ResetAllCounter(void);
extern BOOL ErrorHandler(int nRet);
//extern BOOL InitialAllCounter(I16 vertical );
extern BOOL ServoOn(U16 bOn);
//extern BOOL PathMoveInitial();
//extern BOOL DoZTurnDir(const PLINEMOTIONCODE pM);
extern BOOL TurnDirect(I32 Distance,BOOL bSacc);
//extern BOOL LineReset();
extern void AdjustXY();
extern 	void ShowQiyuOp();
//extern F32  PathRunTime;
extern BOOL bPumpOn,bAREAWIND,bExitAREAWIND,bAREAWINDEbad;
extern int  DecideQiyuelectbad(int lastad_qiyu);
extern void SetS_XBit(int bitno,int bitValue);
extern int GetCurrentDefferent(I32 *px,int bRotate); // 取 当前 差值 , 返回  真假
extern F32 FtoINT(F32 x);


//extern F32  MOTOACKTIME;
//extern BOOL bVibratiOn;
/////////////////korymotion.h////////
#define MOTION_IDLE		0	//空闲
#define MOTION_RESET	1	//复位
#define MOTION_CUTTING	2	//正在切割
#define MOTION_MANUAL	3	//手柄控制
#define MOTION_KORY_TO	4	//复位\换床的快速移动
#define PAUSE_MOTION_LINE 5 //暂停直线切割
#define MOTION_REPLOT   6   //恢复直线切割
#define HOMERESET		1   //复位运动
#define HOMEORG			0	//找原点

#define MINPOINTCOUNT 3		//最小曲线的点数,否则走直线

//KORYMOVTO的运动种类，如果是红光、原点、换床键，还要做结束处理工作
//MOTION_KORY_TO的m_iKoryMotionSort;
#define OTHERKEY        0
#define REDSETKEY       1
#define ORIGKEY         2
#define CHANGETABLEKEY  3
extern void CLS(void);
extern volatile BOOL m_bStop;
extern volatile BOOL m_Pause;	//暂停标志
//extern volatile BOOL m_bManualStop;
extern CutterParaInfo m_Para;	//m_CurrentPara,m_CurrentPara1;  //m_CurrentPara1为Pulse
extern HpglLine  Hpglpos,Hpglpos1,Hpglpos2;	//最近取出的3点
extern void Sleep(unsigned long timer);
extern void DELAY_US(unsigned long us);
extern int RotatePluseTo(I32 Z);
extern void ConvertCutterInfoValueTo(CutterParaInfo *pPara,bool bMillingSpeed,BCutterParaInfo *pOrgVal);
extern void LCDShowOffset();
extern void XYFactorCalculate(CutterParaInfo *pPara,BCutterParaInfo *pOrgVal);
/////////////////paraset.h//////////
extern BCutterParaInfo CutterValue_buff,CutterValue_fix;
//extern CutterParaInfo Para;   //子程序中的临时变量

/////////////////////ENCODE/////////////////////
extern BOOL MC_HPGL_SingleData(long *px);
/////////////////////Csearial.h/////////////////
extern void SccDataScan(void);
extern void KoryComm_ini();
////////////////////korycomm.h/////////////////
extern BOOL DecideZeroGrade(int data2);
extern void Keyresponse(void);
extern void TSK_yield_TSK();
extern int  SendStringToC(unsigned char *pStr, int len);
extern int   Head1No,End1No,Head2No,End2No; //首尾位置
////////////////////MC_NEW.H///////////////////
extern BOOL bHPGLFULL;
extern char *temp_TabChinese;
//extern void ShowSocketInfo();
///////////////////showmessage.h///////////////
extern void ChangeCharToUnicode(char * source,unsigned int * dest);
//extern BOOL bShowKoryName;

//---------------函数名----------------------------------

//extern  void InitializePARAPoint(void);
//extern  bool Parastore(unsigned char cc);
//extern  bool ReadFromBuffer(unsigned int *s8data);
//extern  int  ParaGetLength(void);

////////////////magq_clientServer.c/////////////
//extern  PapperData npapper,npapperRed;	
////extern  BOOL CuttingIdle;
///////////////Motion_function.h////////////////
extern I16  MotionReset(F32 MaxVel,bool bRealt,int bHigh );
extern bool SetFpgaDelay(float DelayUs);
extern bool ClrAllEncoderCounter(void); // FPGA 编码值 
extern void ClrMotionVarPosition(void);
extern bool SetXConnectU(bool bConnect,bool bnotDir);
extern F32 SaccCalculateVelocity(F32 s);
extern BOOL bArcPauseResponse,bArcMoveFistPos;
extern volatile struct Motionvar_block	MotionVarBlock;	 //运动变量块
//extern volatile int bBarrierChk;	//检测障碍物标志
extern I16 IOPenUp(void);
extern I16 IOPenDown(int penno);
//extern BOOL DownPen(int PenNo);
//extern BOOL ResetCutter(void);
extern void MotionInitialize(void);
//extern bool SetMotorPC(int MotorNum,bool bPC);
extern bool SetLinearAcc(U32 Linearacc);
//设定pwm模式
extern bool SetPenModel(int penno,bool bNoPWM);
extern I16  _mnet_m3_start_sr_path_line3(I32 DistX, I32 DistY, I32 DistZ,  F32 MaxVel );
extern I16  _mnet_m3_start_sr_path_line3_b(I32 DistX, I32 DistY, I32 DistZ,  F32 MaxVel );
//extern I16  _mnet_m4_start_sr_line4(I32 DistX1, I32 DistX2, I32 DistZ, I32 DistU, F64 StrVel, F64 MaxVel, F64 Tacc, F64 Tdec);
extern F32 GetSaccVt(F32 sacc,U32 Sadd,F32 v0,bool bDec);
extern bool SingleAxisMove(U16 AxisNo,I16 nSteps,F32 vel,bool bload);
extern I16  m3_start_tr_path_line3 (I32 DistX, I32 DistY, I32 DistZ,F32 MaxVel);
extern bool m3_start_sr_path_arc2(F32 r,F32 angle0,F32 arcx0,F32 arcy0,F32 arcxe,F32 arcye,F32 Vel,bool bPos);
//////////////queueclass///////////////
extern void key_QUE_put(Keyrecqueue * queue,ELEMENT e);
extern ELEMENT  key_QUE_get(Keyrecqueue * queue);
extern bool IsKeyQueueEmpty(Keyrecqueue * queue);
extern void key_QUE_CLS(Keyrecqueue * queue);
extern Keyrecqueue Keyrecqueueba;

//int  MoveQUEDataP(receivebufferqueue * queue);
bool IsQueueEmpty(receivebufferqueue * queue);
void Data_QUE_new(receivebufferqueue * queue);
extern receivebufferqueue  SciaRx_interrupt;

extern int  GetQueueLength();

////////////YHmotion_function//////////
//extern void korymotiontoprocess(I32 X, I32 Y,float angle,int keysort);
extern bool WaitQueueEmpty(U32 waittime);
extern I16  _mnet_m4_start_sr_arc3(F64 OffsetCx, F64 OffsetCy, F64 OffsetEx, F64 OffsetEy, U16 DIR, F64 StrVel, F64 MaxVel, F64 Tacc, F64 Tdec);
extern I16  _mnet_m4_start_sa_circle3(U32 r,I32 Centerx0,I32 Centery0,F32 StartAngle,F32 MaxVel,int sort,I16 penno);
extern F32  GetArcR(F32 r);

extern F32  GetArcs(F32 r,F32 angle0,F32 anglet);
extern I16  _mnet_m3_start_sr_path_arc3_b(int sort,I32 r, I32 arcx0,I32 arcy0, I32 arcxe,I32 arcye,F32 DistZ, I32 X0,I32 Y0,F32 MaxVel);
extern bool preMotion(void);
extern bool endMotion(void);
extern void TenAxisMoveTest(I16 steps);
//extern I32  GetAbsx(void);
//extern I32  GetAbsy(void);
//extern I32  GetAbsz(void);
//extern I32  GetAbsu(void);
//extern void SetAbsz(I32 value);
//extern void SetAbsx(I32 value);
//extern void SetAbsy(I32 value);
//extern void SetAbsu(I32 value);
extern I32  GetEncodez(void);
extern I32  GetEncodex(void);
extern I32  GetEncodey(void);
extern I32  GetEncodeu(void);
extern U32  Getvv0(void);
//extern void SetMa(U32 tempma);
extern U32  GetMa(void);
extern void ClearRemainder();
extern int PumpControl(int On);
extern void OSCON(BOOL ON);
//extern I16  CurrentPen;//ThisCurrentPen;			//当前笔号
//extern BOOL m_bPenDown;			//落下
//extern BOOL m_bOrg,m_bOrg1;
extern BOOL DecideDuidaoON(void);
extern void QiyuCmd_send(unsigned char cmd,unsigned int datano);

extern void ToolSocketsZero();
extern void AxisDadjust();
extern void SaveadjustD(I32 beforez,I32 beforeu);
extern BOOL PauseToolChange; 
//////////////////Motion_function.h/////////
extern volatile int bBarrier;
extern bool AccChange(void);
//extern F32 GetVelocity_SaccA(F64 w, F64 t,F64 v0,F64 acc, bool bDec);
extern void ResetMa(void);
extern void SKChangeMa(U32 acc);
extern bool SK_Z10QuickReset(void);
extern void InitFPGAData(void);
//extern BOOL bInitialRestFlag;
extern F32  CalCulateAcc_Sacc(F32 s,F32 vt,F32 v0);
extern bool ToolSelect(int toolnum,bool bchangetool);

extern bool waitforinpos();
extern bool ToolPauseSocketZero();
/////////////////Motionfunction_sk.h////
extern I32  ChkPointX,ChkPointY,bakChkPointX,bakChkPointY;
extern void initializeHsensor(void);
extern bool SK_MaterialTrans(I32 distance,I32 MachineLen,F32 Maxvel,F32 tms);  //移动脉冲数
extern I16	m4_ta_UpDow(F32 v0,F32 vend,I32 absx,I32 absy,I32 absz,I32 absu,F32 vel,F32 acc, BOOL bPause,int bnAcc); //4
extern void forbidden();
extern int GetSocketnum();
extern void RewriteHigSizePara(int index);
extern void PrepareResumeXIEDAO(bool prepare,I32 *dx,I32 *dy);
//////////////x25650_eeprom//////////
extern bool WriteEEPromByte(unsigned int Addr,unsigned int WordLow);
extern unsigned int ReadEEPromByte(unsigned int Addr);
/////////////Motion_cmd_fpga.c//////////////////////////
extern unsigned int crc_byte(unsigned int lastcrc,unsigned char datax);
extern volatile struct FPGADATA_var  FpgaDataBlock;
/////////////Motion_cmd_fpga.c//////////////////////////
#ifdef __cplusplus
}
#endif /* extern "C" */

#endif 

//------------ the end ------------------
//------------ the end ------------------
