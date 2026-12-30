// ParaSet1.cpp : implementation file
//
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "MC_NEW.H"
#include "math.h"
#include "include\extern_virtual_main.h"
#include "ShowMessage.h"
#include "filecom.h"
#include "ParaSet1.h"
#include "kory_COMMAND.h"
#include "CutIOdef.h"
#include "string.h"
//-----------------------------
#include  <ucos_ii.h>   // 有 禁止 调度 的函数 调用  
//------------------------------------------
//#define DSPSTR	"L"
#define DSPSTR  "O"
//--------------------------------------
#pragma DATA_SECTION(VersionNum,"DspSerial_no");
//#define VersionNumStr(STR_PREFIX) "iMC5.2" ## STR_PREFIX ## "200513A"
const char VersionNum[]= {"LASER2.1"DSPSTR"250901"}; // VersionNumStr(DSPSTR) ; // 版 本 号
ErrorCodeSturct ErrorCodeBuf[] = {{-1,0,0,0},{-1,0,0,0},{-1,0,0,0},{-1,0,0,0},{-1,0,0,0}};
int ErrorBufEnd = 0,ErrorBufHead = 0;



//#pragma DATA_SECTION(ExternalEEpromBuf,"ZIP_dataRam");	//
ExternalEEpromStruct ExternalEEpromBuf[5];
int ExternalEEpromEnd = 0;
int ExternalEEpromHead = 0;

#pragma DATA_SECTION(GalvoCompData,"GalVoCompBlock");
#pragma DATA_SECTION(GalvoCompZData,"GalVoCompBlock");

GalvoCompXY GalvoCompData[4225];	// 振镜4225个补偿点数据
U16 GalvoCompZData[289];    // Z轴补偿数据

 //---------------------------
 #define TOWRITEEEPROMTEMP 3     // TEMP ---> EEPROM 写 到 临 时 参 数 区
 #define TOREADEEPROMTEMP  2		// TEMP ---> EEPROM 从 临 时 参 数 区 取 参 数
 #define TOCUTTERVALUE 1			// CUTTERVALUE <---- EEPROM
 #define TOEEPROMPARA  0			// CUTTERVALUE ----> EEPROM
 #define TOXRAMPARA	  0
 #define	TOSENDPARA	  0

//------------------------------------------------
int  temp_parabytecount,write_para_byte_count;
 _ManualSocketIndex ManualSocketIndex[MAXMANUALBLAECNT]; // 最多 12 把 刀 , 手动时 刀笔序号 , 
 int BladeMaxno = 0;						// 刀具最大 配置数

void GetSocketOffset(int socketno,int subindex,F32 *X,F32 *Y);	//	//units:0.01mm
void IniDefaultBladeByHead(Blade_Socket_Info_ *pSocket);	// 根据机 头初始化 默认刀具参数 
//F32 GetXYDefaultFactor(int machinemodel); // 取 X,Y 的 步长因子

//------------------------------------------
extern int selectIO;
extern I32 SumComDu;
extern F32 Wfactor;
extern float Precision;
//---- 梯度 定义 -----------
extern TiDuVar_vel TiDu_Vt  ,TiDu_Vt_E;
extern TiDuVar_Pwr TiDu_Pwr;


//------------------------------------------
//extern F32 VibrationTimeDriverMint();	// 初始化 最小时间 并 响应 减振 时间 及 机头 加时间
extern unsigned int ReadParaFromEEprom(BCutterParaInfo *p);
extern void SetDSPAlarm(int errCode);
extern void EnableWRPara(int bEnread,int bEnwrite);	// 允许/禁止 读写参数 
extern void FlagRepDisp(int bF); 
extern unsigned int CRC16_calculata_q(unsigned int *pstr,int len);
extern F32 GetCurrentDepthPPs(); // 取当前深度 基准值 
extern int GetRovelParaNo(int BladeNo);	// 根据刀具号 取 旋转 速度 功能号 
extern int GetSocketBladeIndex(int socketno,int subindex);  // 由刀座取刀具序号 , 
extern void ErrorChkSave(int nRet); // 保存出错码 
extern int SocketToManualIndex(int socketno,int subindex);  // 刀座号+子号 转换为 人工刀具 索引
extern int FindBladesocketBymainsocket(int mainsocket); // 查找 mainsocket 对应的刀座, 可能不唯一
extern int GetHeadGroupValue(int socketno,int subindex);  //HeadGroupValue 取 OUT12,OUT20 的值, 选择IO的值
extern int GetManualSocketByIOvalue(int iovalue);  // 根据 io 选择 找到  人工刀具 CutterServer 对应 刀具 索引
extern INT8U SetSem_Flg(U32 flagbit);

//------------------------------------------
extern void SetFinish(int bFinish);
//extern void printftopc(int errorcode);			//	
//extern void printftopc_onlypc(int errorcode);	//	
extern BOOL AllHigh_Rotate_Reset(void);  				//自动清除警报 
extern void printf(const char * str);
extern void GetSubBladeOffset(int Sub,int Soc,int *pXX,int *pYY);
extern int  GetBladebDir(int socketno,int subindex); // 取刀
extern int  RotatePluseTo(I32 Z);
extern void ResumeResetErrorCoor(void);  // 将误差补偿到 当前座标中
extern void ChangeBladeTo(int socketno,I32 *zCom,I32 *hCom);  // zCom 切换后 z变化值,
extern int  BladeOnlyChange(int socketno);  //只有 机头切换动作, BK,SK,TK,MANUALMODEL 
extern int BladeRotateResetA(int socketno);  // 无方向检测 socketno 只是刀座,不是机座 
extern void	GetSpxBlade(void); //sp 对应的 刀序号 为加快速度 
extern F32 PreAndPosRangeLimit(F32 *Precut,F32 *Poscut);
extern int GetBladeNumBySocket(int socketno);
extern BOOL SetAllMillingSpeed(int bQuick);
extern void BKMSetHeadSocketHighByExpand(int );
extern int GetBladeNumBySocketA(int socketno,int subindex);
extern int GetHeadSocketHigh(int headno,int Socketno,int *phigh); //use for BKM, headno=(1~4),socketno=(0~2), 取机头刀座高度 返回 units:0.01mm
extern void SetHeadSocketRotateByExpand(int ); //use for BKM,
extern int GetHeadSocketRotatez(int headno,int Socketno); //use for BKM, units:pps
extern int BkmSingleRotateMove(I32 dz1,I32 dz2);  // 托 板 方 向 移 动  
extern int NoRetAllPenUp();
extern int ManualSocketToBladeIndex(int UserManualSocket); //// 查找 人工排序 的座号 所装刀的 刀具序号

//------------added by wuyj----------------
extern int EEpromSPIOut(unsigned int SPIByte,bool bE2promContinueWrite);
extern int EEpromWriteOrRead(unsigned int *p,unsigned int Addr,bool bRead); //按地址写或读
extern unsigned int IE_SPIIn(void);
extern void IE_SPIOut(unsigned int SPIByte);
extern unsigned int crc_byte(unsigned int lastcrc,unsigned char datax);  //在 eeprom 中存入crc值
extern void KoryMotion_ini(void);  //KoryMotion_KoryMotion
extern void ShowMessage(unsigned char *str);
//extern void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data);
extern void ShowMessageA(char *str);
extern void printLONG(char *str,long data);
extern void PenPressureAdjust(U16 penno,BCutterParaInfo *pPara);
extern int	WritePenpressureToFPGA(int pennoo,BCutterParaInfo *pPara);
//extern void GetMaxSocketOffset(F32 *X,F32 *Y);
extern F32 GetCurrentAllAngle(void); //pps //取当前 刀座+刀具的偏角和 
extern I16 HeadAlarmCheck(void);
extern int ManualHeadReset(int _mmStep);
extern BOOL LineMove_Line3_DealBarrier(I32 dx,I32 dy,F32 dz,F32 v0,F32 Vt,bool bSacc,bool bEnPause,float acc,bool bEnCancel);

//extern BOOL CBoardMoveSend_A(int cmd,UINT *targetPos); //可读可写 
extern BOOL SetCBoardFunction(void); //----设置气域,铣刀,气阀 的有无-----用于快速报错用 -----
//extern BOOL SetQiYuRange(U16 min,U16 max); //设置气域范围 
extern 	U16 GetCBoardFunctionCtr(void);	//从特殊参数取C板功能控制字
extern BOOL SetMillingSpeed(U16 *pspeed,int millingno,int bQuick);

//------------------

extern void 	DisableEEPROM(void);
extern void 	EnableEEPROM(void);
extern void 	MC_EnWriteEEPROM(void);
extern void GetPenOffset(int SPx,F32 * X, F32 *Y);
extern F32 FtoINT(F32 x);
extern int GetbDir(int SPx);	//取是否需要方向
//extern I16 AllPenUp();
extern bool OffIOVibration(void); //关 IO 型 振动刀 

//----------------------------------------------------------------
//extern volatile BOOL m_bManLock;		//手动
//extern BOOL      	m_bMoInitial;
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern int DintCnt;	//interrupt count
//extern int bEEpromErr;	// eeprom 不正常标志
extern unsigned int MachineRdy;	//机器准备好标志
extern volatile I16 HeadGroupValue;	//当前机头
extern 	int	RotateIsbRdy ,	HighIsbRdy;
extern U16 DSPnvac_set; // dsp 设 定 值 
extern int bValueSet;	// 设 置 面 板 参 数 
extern int bEnAlarmZ,bEnAlarmU	,bEnAlarmV,bEnAlarmW,bEnInp3,bEnInp4; // 机头报警设定 , 机头使用 
extern volatile int dspstatus;   //dsp状态
//------------added by wuyj----------------
//int  	EEpromSPIOutInt(unsigned int data,bool bE2promContinueWrite);
int		EEpromWriteOrReadInt(unsigned int *data,unsigned int *pEEprom,bool bRead);
int 	EEpromWriteOrReadChar(unsigned int *data,unsigned int *pEEprom,bool bRead);
BOOL 	LoadDefaultPara(void);
int 	ReadSpicalParaFromEEprom(SPECIALPARA *p);
//int 	GetMachineModel(void);
void 	GetSpecialPara(SPECIALPARA *p); //读特殊参数
//void 	ConvertTom_Para(SPECIALPARA *ps); //将长宽参数转移到m_Para
//void 	FetchBladeName_CutterValue(void);
void 	FetchDefaultBladeName_CutterValue(void);	//取默认刀具名
void 	IniErrCodePoint(void); //------故障码块初始化----------
int 	ParaCheck(int bSavePara,BCutterParaInfo *pPara);
void ControlWordsToBits(SPECIALPARA *p);
unsigned int MachDataDrage(SPECIALPARA *pM,unsigned int *pData,bool b2Ram,bool bPC);
unsigned int GetHeadData(int headno1,int headno2,int headno3,int headno4);  // 合成数据 
//void ExpandParaCorrectly(unsigned int *pExpandPara); // 对所有ExpandPara 参数纠正范围
//void WriteErrCode(unsigned int ErrCode);
void ExternalDataRead_Write(int index,unsigned int *pS,int bRead);  // External Data
unsigned int *GetExternalDataAddr(int index); // 取外部数据块的起始地址
//void STARTVEL_limit(void);
int IsSavedDefaultPara(void);
unsigned int GetParaSaveNum(int bDefaultPara);  // 取参数保存次数

//---------------LOCAL FUNCTION--------------------------------------

int  bUseDefaultPara=0;

//---------------local variable------------------------
#define PARAMAXSRAMSIZE     2000	//0x1000  
#define EEPROMSHADOWSIZE 	0x2000

#pragma DATA_SECTION(CutterValue_buff,"ExpandConstRam");
#pragma DATA_SECTION(CutterValue_fix,"ExpandConstRam");  // CutterValue 即 CutterValue_fix
#pragma DATA_SECTION(HeadParaBlock,"ExpandConstRam");
#pragma DATA_SECTION(EEpromBuffer,"EEpromShadow");	//EEPROM影区 
#pragma DATA_SECTION(SpecialPara,"ExpandConstRam");	//EEPROM影区
#pragma DATA_SECTION(SpecialPara_buf,"ExpandConstRam");	//EEPROM影区

BCutterParaInfo CutterValue_buff,CutterValue_fix;  //CutterValue 即 CutterValue_fix, 参数<--->eeprom或串口<--->参数的桥梁
_HeadPara HeadParaBlock[4];  // 4 机 座  
unsigned int EEpromBuffer[EEPROMSHADOWSIZE];// -para block-----参数区-
int bEEPromPara = 0;	// eeprom 参数准备 好 
int bEEPromShadow=0;  //eeprom影射标志
SPECIALPARA SpecialPara,SpecialPara_buf; //硬件参数 


//-------------------------
extern unsigned int *pEEpromTemp; //EEPROM影射区


//-------------------------------
extern int DSPZhuankong_vel1,DSPZhuankong_vel2,DSPZhuankong_vel3;

//--------------------------------------------

int DefaultBladeNum[] 	= {ROLL18MM,  TINE2	  ,	 TINE1,  EOTBLADE,  POTBLADE,  FLAT,  PUNCH1, PUNCH2,PENNO,REDLIGHTNO,CAMERANO }; //需与以上常量同步
int    DefaultSPnum[] 	= {ROLL18MMSP,TINE2SP ,TINE1SP,EOTBLADESP,POTBLADESP,FLATSP,PUNCH1SP,PUNCH2SP,PENSP,REDLIGHTSP,CAMERASP }; //需与以上常量同步
int	DefaultDirNum[] 	= {1		  ,1	  ,1	  ,1		 ,1		    ,1	   ,0		,0  	 ,0	 ,	0	, 0};//需与以上常量同步
const int  MillBladeNum[] 	= { MILLING,  MILLING1,  MILLING2,  MILLING3   };
const int     MillSPnum[] 	= { MILLINGSP,MILLING1SP,MILLING2SP,MILLING3SP };



// 4 刀 座 控 制  
 																									// 0,1,2,3 有IO 动作,其它无 
const int SCPenCtr[]   = {IOSOCKET1,IOSOCKET2,IOSOCKET3,IOSOCKET2,PENSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // Pen+RedLight+Camera, OUT20 切换 ,5 表示不变,0~3表 HeadGroupValue值 
const int SC_TPenCtr[] = {IOSOCKET1,IOSOCKET2,IOSOCKET3,IOSOCKET2,PENSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // OUT20 切换 ,5 表示不变,0~3表 HeadGroupValue值
const int GLK_PenCtr[] = {IOSOCKET1,IOSOCKET2,IOSOCKET3,IOSOCKET2,REDLIGHTSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO }; // OUT20 切换 ,5 表示不变,0~3表 HeadGroupValue值
// BK_MACHINE,MANUALMODEL_MACHINE, BKM_MACHINE,TK_MACHINE 为同一控制方式 
const int BKPenCtr[]   = {MOTORSOCKET1,MOTORSOCKET2,MOTORSOCKET3,MOTORSOCKET4,PENSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // 需切换 ,5 表示不变,0~3表 HeadGroupValue值
const int SKPenCtr[]   = {MOTORSOCKET1,MOTORSOCKET2,MOTORSOCKET3,MOTORSOCKET4,PENSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // 需切换 ,5 表示不变,0~3表 HeadGroupValue值
const int BKM3PenCtr[] = {IOSOCKET1,IOSOCKET2,IOSOCKET1,IOSOCKET2,PENSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // 需切换 ,5 表示不变,0~3表 HeadGroupValue值
const int PK2PenCtr[]  = {PENSOCKETIO,IOSOCKET1,IOSOCKET2,IOSOCKET3,REDLIGHTSOCKETIO,REDLIGHTSOCKETIO,CAMERASOCKETIO}; // 需切换 ,5 表示不变,0~3表 HeadGroupValue值

//----- PK2 默认刀具库 ------------
const int PK2DefaultBladeNum[] = {TUWEN1BLADE	,EOTBLADE	,CREASE		,TUWEN2BLADE  , POTBLADE  ,FLAT  ,TINE1	  ,TINE2  ,PENNO,REDLIGHTNO,CAMERANO }; //需与以上常量同步
const int    PK2DefaultSPnum[] = {TUWEN1BLADESP ,EOTBLADESP	,CREASESP	,TUWEN2BLADESP, POTBLADESP,FLATSP,TINE1SP ,TINE2SP,PENSP,REDLIGHTSP,CAMERASP }; //需与以上常量同步
const int	PK2DefaultDirNum[] = {1		   		,1	  		,1	 		,1		 	  , 1		  ,1	 ,1		  ,1  	  ,0	 ,0		   , 0};//需与以上常量同步


//4刀座偏移量 
const int zSocketOffset[][2] 	= {{1400,450},{1400,2450},{1400,4450},{1400,6450},{0,0},{2850,3000},{2850,4000} }; // 4blade+pen+red+camera
const int PK2zSocketOffset[][2] = {{0,0},{0,-200},{500,0},{0,500},{0,0},{500,600},{300,200} }; // 4blade+pen+red+camera
unsigned int ErrNewPoint = 6012, ErrFirstPoint = 6012;	//故障块指针
unsigned int ErrPageNo = 1; 
unsigned int ErrReadPoint;
//U16 	MaxQiYuAD;	//最大范围的气域
//U16		MinQiYuAD;	//最小范围的气域 
//int		bMillingSpeedSet;	//铣刀速度已设定 标志 
//int bSendMachineName;
//----------------功能模块控制位----SecureCRT 人工交互式输入------------------------
int ctrbit[48] ;

//--------------参数扩展------参数 ArcAngle 变量输入----------------------------
//int CutPrecisionCtr;	// ArcAngle bit0,bit1 .   bit2---bit15 未用
int bSpecialPCwrite=0,bResetPowerUp=0;	// PC write specialpara 







//--------------------------------------------

//---------------------------
//取机 座 控 制 参 数 
void GetSocketCtrl(int model,pBlade_Socket_Info_ pm)	//取机座控制参数
{
	const int *ps;
	int i,hx;
	//----------------------------
	switch(model)
	{
		case SC_MACHINE:
			ps = SCPenCtr;
			break;
 		case GLK_MACHINE:
			ps = GLK_PenCtr;
			break;
		case SC_TMACHINE: //SC_T
			ps = SC_TPenCtr;
			break;
		case SK_MACHINE:
			ps = SKPenCtr;
			break;
//		case MANUALMODEL_MACHINE:
		case PK2_MACHINE:
			ps = PK2PenCtr;
			break;
		case BK_MACHINE:
		case BKM_MACHINE:
		case TK_MACHINE:
			if(BKM3_MACHINE) 
				ps = BKM3PenCtr;
			else
				ps = BKPenCtr;
			break;
		default:
			ps = SCPenCtr;
			break;
	}
	//-----------------------------------
	for(i = 0;i<(SOCKET_TOTAL_NUM+3);i++) // 4 blade + pen + red + camera
	{
		hx = pm[i].CtrModel = ps[i];  // 
		hx <<= 4;
		pm[i].CtrModel |= hx;
	}
}
// || pm[no].SocketModel == PTMHEAD
void PPT_PTMS_MAM_DSetSocketCtrl(pBlade_Socket_Info_ pm,int no)	//PPT,PTMS,MAM  机头　IO控制参数
{
	if(PPTHEAD == SocketHead(no) || PTMSHEAD == SocketHead(no)  || MAM_DHEAD == SocketHead(no) ) //PPT,PTMS 有 两 个 工 具 头
	{
		pm[no].CtrModel = IOSOCKET2 ;
		pm[no].CtrModel <<= 4;
		pm[no].CtrModel |= IOSOCKET1 ;
		//pm[no].HeadGroup // IO 切换信号 不变 
	}
}

void PTMSetSocketCtrl(pCutterParaInfo pPara,int no)	//　PPT 机头　IO控制参数 , 电机高度 
{
	int	BladeIndex1 = pPara->DesignPara.Socket_Info[no].BladeIndex[0];	//  PTM 
	int	BladeIndex2 = pPara->DesignPara.Socket_Info[no].BladeIndex[1];	//  PTM
	int BladeNum1,BladeNum2,BladeCtrModel;
	int ctrmodel1,ctrmodel2;
	//int bset = 0;
	 
	if(BladeIndex1 > BLADE_TOTAL_NUM)	BladeIndex1 = BLADE_TOTAL_NUM;  // PTM
	if(BladeIndex2 > BLADE_TOTAL_NUM)	BladeIndex2 = BLADE_TOTAL_NUM;	// PTM
	BladeNum1  =  pPara->DesignPara.Blade_Info[BladeIndex1].BladeNum;
	BladeNum2  =  pPara->DesignPara.Blade_Info[BladeIndex2].BladeNum;
	BladeCtrModel = (pPara->DesignPara.Socket_Info[no].CtrModel & 0x0F);

	if(SocketHead(no) == PTMHEAD ) //PTM 有 两 个 工 具 头
	{
		switch(BladeNum1) // 设 为 IO 控 制 的 刀 
		{
			case FLAT:   		//FLAT	//5
			case RUSH:     		//SC--冲头,PEN6	//10
			case PUNCH1:		//冲孔1  BK,SK
			case PUNCH2:   		//冲孔2  BK,SK
			case GLKDRILL:		// GLK 钻孔 DRILL1,2,3  , 钻孔 刀 无方向 
			case PT3_1:			// 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
			case PT3_2:  		// 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
			case PENNO:			// 笔      
			//case REDLIGHTNO:	// 红光 
				ctrmodel1 = IOSOCKET1; // IO1 控制 
				break;
			default:			// 其它刀具为 电机控制 
				//bset = 1;
				ctrmodel1 = BladeCtrModel;
				break;
		}

		switch(BladeNum2) // 设 为 IO 控 制 的 刀 
		{
			case FLAT:   		//FLAT	//5
			case RUSH:     		//SC--冲头,PEN6	//10
			case PUNCH1:		//冲孔1  BK,SK
			case PUNCH2:   		//冲孔2  BK,SK
			case GLKDRILL:		// GLK 钻孔 DRILL1,2,3  , 钻孔 刀 无方向 
			case PT3_1:			// 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
			case PT3_2:  		// 冲 孔 且 能 旋 转 工 具 , 采 用 方 向 带 动 旋 转！
			case PENNO:			// 笔      
			//case REDLIGHTNO:	// 红光 
				//if(!bset)	ctrmodel2 = BladeCtrModel; // 未 设 电 机 则 设 为 电 机  
				ctrmodel2 = IOSOCKET2;
				break;
			default:
				ctrmodel2 = BladeCtrModel;
				break;
		}

		pPara->DesignPara.Socket_Info[no].CtrModel = ctrmodel2 ;
		pPara->DesignPara.Socket_Info[no].CtrModel <<= 4;
		pPara->DesignPara.Socket_Info[no].CtrModel |= ctrmodel1 ; 

	}
}


void CalculateSocketModel(int Head_model,SPECIALPARA *pSpecial)	//int *ps
{
	int headcnt,i;	// = 0;
	int *ps = pSpecial->socketmodel;
	ps[0] = (Head_model & 0x000f);
	ps[1] = ((Head_model>>4) & 0x000f);
	ps[2] = ((Head_model>>8) & 0x000f);
	ps[3] = ((Head_model>>12) & 0x0007);
	headcnt = 0;
	for(i=0;i<4;i++)
	{
		if(ps[i] == NOHEAD)	continue;
		headcnt++;
	}
	pSpecial->MachineHeadCnt = headcnt; // 统 已配置的机头?
}

int GetSocketheadModel(int socketno)
{
	if(socketno > 6 || socketno < 0) return NOHEAD;
	return SocketHead(socketno);
}
//----------- ADC 定义 ------------------
//#define ADCA0CH0 AdcBlock[60]				// ada0
//#define ADCA1_REF_HI_CH 	AdcBlock[61]	// ada1   2.475 ==> ADCVAL = 2.475v/3.0v * 4096 = 3379
//#define ADCA2_REF_LOW_CH 	AdcBlock[62]	// ada2	  1.2375==> ADCVAL = 1.2375V/3.0V * 4096 = 1689
//#define ADCA3CH3 AdcBlock[63]				// ada3
//#define ADCA4CH4 AdcBlock[64]				// ada4
//#define ADCB0CH0 AdcBlock[65]				// adb0
//#define ADCB1CH1 AdcBlock[66]				// adb1
//#define ADCB2CH2 AdcBlock[67]				// adb2
//#define ADCB3CH3 AdcBlock[68]				// adb3
//#define ADCB4CH4 AdcBlock[69]				// adb4
extern volatile  U16 AdcBlock[80];
BOOL FetchMainBoardVer(int *pVer)  // 采用 ADC 值 检测 , 检测不能确定时, 使用 设置 型号 
{
	int no,tmp;
	int bit0,bit1;

	//-----ADCA3CH3 = 3.3v ------------
	if(ADCA3CH3 >= 3500)		bit0 = 1;
	else if(ADCA3CH3 <= 300) 	bit0 = 0;
	else						bit0 = 100;	// 不能识别 
	//----ADCA4CH4 = 0v -----------------
	if(ADCA4CH4 >= 3500)		bit1 = 1;
	else if(ADCA4CH4 <= 300) 	bit1 = 0;
	else						bit1 = 100;	// 不 

	if(bit0 == 100 || bit1 == 100 )	// 不能 自动 识别 主板型号, 从特殊参数中取  
		no = (SpecialPara.FunControlWord2 & 0x07);	// 取 bit2,bit1,bit0 的值 
	else
	{
		//---- 取 主 板 版本号 ---------
		no = 0;
		//if(bit2) no |= 0x01;
		//no <<= 1;
		if(bit1) no |= 0x01;
		no <<= 1;
		if(bit0) no |= 0x01;
		//--- 送 入 到特殊参数 -----------
		tmp = (SpecialPara.FunControlWord2 & 0xF8); // 低 3 位 清 0 
		SpecialPara.FunControlWord2 = (tmp | no);
	}
	*pVer = no;
	return TRUE;
}

//---------------------------------
void SpecialParaHeadCheck(void) // 可保证 SCT,EK,SC, BK,SK,TK 机头设置正确  机头参数 纠正 , Maxon 与 Delta 不能混用 
{
	int headmodel;	//bMaxon;
	int socket[4];
	int i,bChange;


	//----------机型限制机头--EK,SC,SCT,GLK 不 可 设 置 --------------------	
	if(SpecialPara.Machine_model == SC_MACHINE || SpecialPara.Machine_model == SC_TMACHINE) 
		{SpecialPara.Head_model 		 = GetHeadData(SCTHEAD,SCTHEAD,SCTHEAD,SCTHEAD);   }//SC,SCT 机头不可设置  DELTAMOTOR1;  
	else if(SpecialPara.Machine_model == GLK_MACHINE ) 
		{SpecialPara.Head_model 		 = GetHeadData(GLKHEAD,GLKHEAD,GLKHEAD,GLKHEAD);   }//GLK 机头不可设置    
	else if(BKM3_MACHINE)		// BKM3 机头 
		{SpecialPara.Head_model 		 = GetHeadData(PTMSHEAD,NOHEAD,NOHEAD,NOHEAD);   }//BKM3 机头不可设置  DELTAMOTOR1;  
	else if(SpecialPara.Machine_model == PK2_MACHINE)		// PK2
		{SpecialPara.Head_model 		 = GetHeadData(BYMACHINEHEAD,BYMACHINEHEAD,BYMACHINEHEAD,BYMACHINEHEAD);   }//BKM3 机头不可设置  DELTAMOTOR1;  
	//-------------------BK,SK,TK-------------------------------------
	else // BK,SK,TK ,BKM, BK3,TK3S
	{
		//-----  旧机头型号 处理 -----------------------
		unsigned int headmodel = MachineHeadModel;
		if(headmodel < 0x8000 ) // 旧机头型号转换。 机头型号太低,需要使用新CutterSever重设机头型号
		{
			socket[0] = socket[1] = socket[2] = socket[3] = NOHEAD;
			switch(headmodel) // 旧机头型号
			{
				//case	STEPMOTOR1	:	//  现阶蚊挥?bk 的 STEPMOTOR 
				//	socket[0] = STEPHEAD; // MAXON
				//	break;
				case	DELTAMOTOR1	:
					socket[0] = DELTAHEAD; // DELTA
					break;
				case	DELTAMOTOR2	:
					socket[0] = DELTAHEAD;
					socket[1] = DELTAHEAD;
					break;
				case	MAXONMOTOR1 :
				case	MAXONMOTOR2 :
					socket[0] = MAXONHEAD;
					socket[1] = MAXONHEAD;
					break;
				case	MAXONMOTOR3 :
					socket[0] = MAXONHEAD;
					socket[1] = MAXONHEAD;
					socket[2] = MAXONHEAD;
					break;
				case	MAXONMOTOR4 :
					socket[0] = MAXONHEAD;
					socket[1] = MAXONHEAD;
					socket[2] = MAXONHEAD;
					socket[3] = MAXONHEAD;
					break;

				case	OTHERMOTOR	:
				default:
					socket[0] = MAXONHEAD; // MAXON
					break;
			}
			SpecialPara.Head_model = GetHeadData(socket[0],socket[1],socket[2],socket[3]);
		}		
	}
	//--------机头型号  互斥代码 -----------
	bChange = 0;
	headmodel = GetSocketheadModel(0);
	for(i=1;i<4;i++)  // 判断 MAXON 与 DELTA
	{
		socket[i] = GetSocketheadModel(i);
		if(headmodel == DELTAHEAD || headmodel == DELTAMILLHEAD || headmodel == DBLHMILLHEAD || headmodel == ZRESETHEAD) // delta
		{
			if(socket[i] == MAXONHEAD   ) { bChange = 1; socket[i] = DELTAHEAD;} // 混有 MaxonHead 则改为 DELTAHEAD
		}
		else if(headmodel == MAXONHEAD ) // maxon
		{
			if(socket[i] == DELTAHEAD  || socket[i] == DELTAMILLHEAD || socket[i] == DBLHMILLHEAD || socket[i] == ZRESETHEAD)
			{	bChange = 1; 	socket[i] = MAXONHEAD; }
		}
		else	headmodel = socket[i];
	}
	//-------------------------
	if(bChange)  // 需纠正 机头参数 
	{
		MachineHeadModel = GetHeadData(socket[0],socket[1],socket[2],socket[3]);
	}
	CalculateSocketModel(MachineHeadModel,&SpecialPara); //将 机头型号分发到 socketmodel 中 
}

//-----------------确定铣刀控制字 MillingErrCtrWord----
int GetMillingCtrWord(int socketno)	// 确定铣刀控制字 MillingErrCtrWord
{
	int BladeNo;
	int cnt = BladeCnt;	// SocketCnt;  // 刀 具 数 
	int Milling123ErrCtrWord = 0;

	if(socketno > BladeMaxno-3 ) 	return Milling123ErrCtrWord;//除去 pen,redlight,camera, SOCKET_TOTAL_NUM
	if(socketno < 0) 				return Milling123ErrCtrWord;
	if(socketno > cnt) 				return Milling123ErrCtrWord;

	BladeNo = GetBladeNumBySocket(socketno);  // 铣 刀 ManualSocketToBladeIndex
	if(BladeNo == MILLING1) 		Milling123ErrCtrWord = 0x0F;	//Milling123ErrCtrWord |= (1<<0); // milling1 485
	else if(BladeNo == MILLING) 	Milling123ErrCtrWord = 0x0F;	//Milling123ErrCtrWord |= (1<<1); // milling  并 口
	else if(BladeNo == MILLING2) 	Milling123ErrCtrWord = 0x0F;	//Milling123ErrCtrWord |= (1<<2); // milling2 485
	else if(BladeNo == MILLING3) 	Milling123ErrCtrWord = 0x0F;	//Milling123ErrCtrWord |= (1<<3); // milling3 并 口

	return Milling123ErrCtrWord;
}

int GetSetBladeCntBySocket(int socketcnt)
{
	int i,j,sockethead;

	if(socketcnt > 7) socketcnt = 7;
	j = 0;
	for(i=0;i<socketcnt;i++) //初始化 Manualsocket 中的 mainindex,subindex, bladeindex, spx, 可配置 刀具 数 + pen + redlight+camera
	{ // 根据实际 设置 ManualSocketIndex 的刀座 
		sockethead = GetSocketheadModel(i);  // 从 SpecailPara 中取值 
		if(sockethead == NOHEAD)	continue;	// 无机头 
		j++;
		if(PPTHEAD == sockethead || PTMHEAD == sockethead || PTMSHEAD == sockethead || MAM_DHEAD == sockethead) //扩展 
		{
			j++;
		}
	}
	return j;
}

//--------------------------------------------
//取机座头所有控制参数
	//1. 根据specialPara的Machinemodel初始m_Para中 CtrModel
	//2.  SpecialPara中 Head_model 与 socketmodel 的同步
	//3. 根据specialPara 初始 ManualSocketIndex
	//4. 根据specialpara初始化DesignPara.Socket_Info
void MachineHeadSet(CutterParaInfo *pPara,int bDefault) // 将 SpecialPara 的参数加到 pPara 中 
{
	int i;
	int sockethead;
	int j;
	// Maxon 与 Delat 不能混装 1== Maxon, 2==Delta
	//-----------取机型控制的 IO 参数---------
	//bMaxon = 0;
	SpecialParaHeadCheck();	 // 调整特殊参数,. 保证GLK时不会设置成 PPT, 可保证 SCT,EK,SC, BK,SK,TK 机头设置正确   机头参数 纠正 , Maxon 与 Delta 不能混用 
	if(!bDefault)	GetSocketCtrl(SpecialPara.Machine_model,pPara->DesignPara.Socket_Info); // 根据机型 初始化 CtrModel
	//-------控制方式---只对 BK,SK,TK 设置 PPT的IO 扩展 有效--台达,MAXON电机不需设置 -------
	//---- 初始 ManualSocketIndex ---------
	j = 0;  // 前 5 个 初始化 
	for(i=0;i<5;i++)	// 初始化 子刀座不扩展 ,设为0
	{ // 初始 ManualSocketIndex  12 个刀座 
		ManualSocketIndex[j].mainindex = i;
		ManualSocketIndex[j].subindex = 0;
		ManualSocketIndex[j].bladeindex = 8; // 笔 
		ManualSocketIndex[j++].spx = 1;
	}	// 后 7 个 初始 
	for(;i<MAXMANUALBLAECNT;i++)	// 初始化 子刀座不扩展 ,设为0
	{ // 初始 ManualSocketIndex  12 个刀座 
		ManualSocketIndex[j].mainindex = 4;
		ManualSocketIndex[j].subindex = 0;
		ManualSocketIndex[j].bladeindex = 8; // 笔 
		ManualSocketIndex[j++].spx = 1;
	}
	j = 0; // 复用机头判 
	for(i=0;i<7;i++) //初始化 Manualsocket  mainindex,subindex, bladeindex, spx, 可配置 刀具 数 + pen + redlight+camera
	{ // 根据实际 设置 ManualSocketIndex 的刀座 
		sockethead = GetSocketheadModel(i);  // 从 SpecailPara 中取值 
		if(sockethead == NOHEAD)	continue;	// 无机头 
		ManualSocketIndex[j].mainindex = i;
		ManualSocketIndex[j++].subindex = 0;
		if(PPTHEAD == sockethead || PTMHEAD == sockethead || PTMSHEAD == sockethead || MAM_DHEAD == sockethead) //扩展 
		{
			ManualSocketIndex[j].mainindex = i;
			ManualSocketIndex[j++].subindex = 1; // 1. 表示子刀座 0--表示 主刀座 
		}
	}
	BladeMaxno = j;  // 最大刀 具 个 数 
	//------PPT,PTMS,MAM_D 作用------设置控制方式----------------------
	PPT_PTMS_MAM_DSetSocketCtrl(pPara->DesignPara.Socket_Info,0);	// 设置socket no 控制参数 , 采用了高低位合并方式 
	PPT_PTMS_MAM_DSetSocketCtrl(pPara->DesignPara.Socket_Info,1);	// 设置socket no 控制?, 采用了高低位合并方式 
	PPT_PTMS_MAM_DSetSocketCtrl(pPara->DesignPara.Socket_Info,2);	// 设置socket no 控制参数 , 采用了高低位合并方式 
	PPT_PTMS_MAM_DSetSocketCtrl(pPara->DesignPara.Socket_Info,3);	// 设置socket no 控制参数 , 采用了高低位合并方式 
	//------只 对 PTM 作 用 ------ 设 置 控 制 方 式 ----------------------
	if(!bDefault)
	{
		PTMSetSocketCtrl(pPara,0);	// 设置socket no 控制参数 , 采用了高低位合并方式 
		PTMSetSocketCtrl(pPara,1);	// 设置socket no 控制参数 , 采用了高低位合并方式 
		PTMSetSocketCtrl(pPara,2);	// 设置socket no 控制参数 , 采用了高低位合并方式 
		PTMSetSocketCtrl(pPara,3);	// 设置socket no 控制参数 , 采用了高低位合并方式 
	}
	//------- 初始化 Manualsocket 中的 bladeindex, spx-----
}

void IniManualsocketByBladeInfo(CutterParaInfo *pPara) // 根据刀具信息 
{
	int i,bladeindex,subno,mainno;
	F32 offsetY,maxX,setx;
	for(i=0;i<MAXMANUALBLAECNT;i++) {ManualSocketIndex[i].offsetX = 0.0; } // 初始化 偏移量, 双横梁用 
	for(i=0;i<BladeMaxno;i++)
	{
		subno 	= ManualSocketIndex[i].subindex;
		mainno 	= ManualSocketIndex[i].mainindex;
		bladeindex = pPara->DesignPara.Socket_Info[mainno].BladeIndex[subno];
		ManualSocketIndex[i].bladeindex = bladeindex; //
		ManualSocketIndex[i].spx 		= pPara->DesignPara.Blade_Info[bladeindex].SP_number;
		GetSocketOffset(mainno,subno,&ManualSocketIndex[i].offsetX,&offsetY);
	}
	//------ 取最大值 offsetX -------------
	maxX = ManualSocketIndex[0].offsetX;
	for(i=0;i<BladeMaxno;i++) {if(maxX<ManualSocketIndex[i].offsetX) maxX = ManualSocketIndex[i].offsetX; }
	//--- 化为 统一 偏移量 , change to PPS -----------
	for(i=0;i<BladeMaxno;i++)
	{
		setx = maxX - ManualSocketIndex[i].offsetX;
		ManualSocketIndex[i].offsetX = FtoINT(setx*0.01/Precision);	// 化为 pps , 一定为正 
	}
}

F32 GetCurrentOffsetXpps()	// 刀具偏移量,  双横梁用, 互 斥 用 ,units:pps
{
	int bladesocket;
	F32 offsetx;	
	bladesocket = SocketToManualIndex(CurrentSocketNo,CurrentSubIndex); // 刀座号转换为 对应 CutterServer
	offsetx = ManualSocketIndex[bladesocket].offsetX;
	return offsetx;
}

F32 GetMaxOffsetXpps()	// 取最大 刀具偏移量,  双横梁用, 互 斥 用 ,units:pps
{
	F32 maxX; int i;
	maxX = ManualSocketIndex[0].offsetX;
	for(i=0;i<BladeMaxno;i++) {if(maxX<ManualSocketIndex[i].offsetX) maxX = ManualSocketIndex[i].offsetX; }

	return maxX;
}
extern int GetGLKMachineModel();
F32 Z_XYBBi = 1.0;	// Z 与 xy 运动轴的 数比 
void GetMachineHeadPara(void)  // 取 有 , 报警信号 
{
	int sockethead;
	int i;
	//F32 xyfactor;

	//---------- 机头  先初始化-----------------
	HeadGroupValue = 0;
	RotateIsbRdy = 0;
	HighIsbRdy	 = 0;
	bEnAlarmZ=bEnAlarmU	=bEnAlarmV=bEnAlarmW=bEnInp3=bEnInp4 = 0;
	SpecialParaHeadCheck();	 //保证GLK时不会设置成 PPT,   先 兼容  旧机头型号, 可保证 SCT,EK,SC, BK,SK,TK 机头设置正确   机头参数 修正 , Maxon 与 Delta 不能混用 
	//--------------------------
	//	PPTHEAD,DELTAHEAD,default 默认参数 
	for(i=0;i<4;i++) // PPT ,DELTA ,PTM,PTMS 为 默 认 值 , 旋转 为 20000
	{
		HeadParaBlock[i].HPtoEncoder = 1.0;
		HeadParaBlock[i].RPtoEncoder = 1.0;
		HeadParaBlock[i].ufactor	 = DELTAHIGHONEPPS1;	//2500;		// 高度电机转一圈的 pls
		HeadParaBlock[i].ZRotate 	 = 	3600.0;	//6000.0;	//20000.0;	//刀具转一圈的 pls
		HeadParaBlock[i].zfactor	 = DELTAROLLONEPPS1;	//4000.0;		//旋转电机转一圈的 pls 
		HeadParaBlock[i].HighVel	 = 80.0*DELTAHIGHONEPPS1; //200000.0;	// 高度电机 最大 pls 
		HeadParaBlock[i].zRotateVel  = 80.0*DELTAROLLONEPPS1; //200000.0;	//旋转电机 最大速度 pls 
		HeadParaBlock[i].MaxHighAcc  = 700000.0;	//250000.0;	//
	}
	//--------  机 型 限 止 旋 转 速 度------------
		//bEnAlarmZ=bEnAlarmU	=bEnAlarmV=bEnAlarmW=bEnInp3=bEnInp4 = 0;
	bEnAlarmZ = 1;	//  需 旋 转 Z 报 警 
	//  机 型 限 止 旋 转 速 度

	if(SpecialPara.Machine_model == SC_MACHINE ) // GLK 与 SCT 相同, 需 SpecialParaHeadCheck保证了所有机头的正
	{
		for(i=0;i<4;i++)
		{
			HeadParaBlock[i].zfactor	 = 8000 ; 		//旋转电机转一圈的 pls 
			HeadParaBlock[i].zRotateVel  = 50.0*8000.0;	//pps  	//旋转电机 最大速度 pls 
		    HeadParaBlock[i].ZRotate 	 = 8000.0 ; 	// 刀具转一圈的 pls
		}
	}
	else //-BK,SK,TK,SCT,EK,GLK- ( SCT,EK,GLK 由于 SpecialParaHeadCheck保证了所有机头 正确, 所以与 BK,SK,TK 合用代码 )
	{	//-----机头参数设定? 先 兼容  旧机头型号 , 由 SpecialParaHeadCheck 保证 -----------------------			
	//----------------BK,SK,TK----机  -------------------------
		bEnAlarmZ = 0;	// 不  需旋转 Z 报警 
		for(i=0;i<4;i++)
		{
			sockethead = GetSocketheadModel(i);  // 从 SpecialPara中取 
			switch(sockethead)
			{
				case BYMACHINEHEAD:	// 报警信号 由机型决定
					if(MachineModel == PK2_MACHINE)	// PK2
						bEnAlarmZ = 1;	// 需旋转 Z 报警 
					break;
				case GLKHEAD:
				{
					int nRet = GetGLKMachineModel();
					bEnAlarmZ = 1;	// 需旋转 Z 报警 
					HeadParaBlock[i].zfactor	 = 2000.0 ; 	//旋转电机转一圈的 pls 
					HeadParaBlock[i].zRotateVel  = 80.0 * 2000.0;	//pps  	//旋转电机 最大速度 pls 4800
					if(nRet == 3) HeadParaBlock[i].ZRotate 	 = 3600.0;	//GLSC .12000.0 ; 	// 刀具转一圈的 pls
					else		  HeadParaBlock[i].ZRotate 	 = 12000.0; // GLSA,GLK
					break;
				}
				case SCTHEAD:  // sct 机头
					bEnAlarmZ = 1;	// 需旋转 Z 报警 
					HeadParaBlock[i].zfactor	 = 2000.0 ; 	//旋转电机转一圈的 pls 
					HeadParaBlock[i].zRotateVel  = 80.0 * 2000.0;	//pps  	//旋转电机 最大速度 pls 4800
                    HeadParaBlock[i].ZRotate 	 = 8000.0 ; 	// 刀具转一圈的 pls 
					break;
				case NOHEAD:	//无机头
					break;
				// case MAXONMILLHEAD:	// 无 MAXON 铣刀头
				case MAXONHEAD:
					//if(sockethead != MAXONMILLHEAD ) bEnAlarmZ = 1;	// 需旋转 Z 报警 
					bEnAlarmU 		= 1;	//高度 U 报警
					RotateIsbRdy 	= 1;	//报警信号是 Rdy 信号
					HighIsbRdy	 	= 1;	//报警信号是 Rdy 信号
					HeadParaBlock[i].HPtoEncoder  = HFACTOR;  				//high encoder 与 pls 的比值 -0.15
					HeadParaBlock[i].RPtoEncoder  = ZAXISFACTOR;			// rotate encoder 与 pls 的比值 2.0
					HeadParaBlock[i].ufactor	  = MOXONHIGHONEPPS1;		//高度电机转一圈的 pls
					HeadParaBlock[i].zfactor	  = MOXONROLLONEPPS1 ; 		//4000.0;	//旋转电机转一圈的 pls
					HeadParaBlock[i].HighVel	  = 75.0*MOXONHIGHONEPPS1; 	//4500rpm  pps  214000.0;	// 高度电机 最大速度 pls  100转/s=6000rms
					HeadParaBlock[i].zRotateVel   = 50.0*MOXONROLLONEPPS1;	//pps  214000.0;	//旋转电机 最大速度 pls 
					break;
				case ZRESETHEAD: // 高频 振动 机头
					HeadParaBlock[i].zfactor	 = DELTAROLLONEPPS1 ; 	// 1200 旋转电机转一圈的 pls
					HeadParaBlock[i].zRotateVel  = 80.0 * DELTAROLLONEPPS1;	//pps  	1200 //旋转电机 最大速度 pls 4800
                    HeadParaBlock[i].ZRotate 	 = DELTAROLLONEPPS1 ; 	//1200 刀具转一圈的 pls
				case DELTAHEAD:  // 只设报警信号 
				case PTMHEAD:	//PTM  有 高 度 及 旋 转  
					if(i == 0)	{bEnAlarmZ = 1; bEnAlarmU = 1;}	//旋转 高度 报警 
					if(i == 1) 	{bEnAlarmV = 1; bEnAlarmW = 1;}
					if(i == 2)	{bEnInp3   = 1; bEnInp4   = 1;}
					break;
				case MAM_DHEAD:		// MAM_D 无高度, 无旋转 
					break;
				case PTMSHEAD:  // PTMS 无 高 度 有 旋 转
				case PPTHEAD:  // 只旋转, 没高度 PTM 在上 
					if(i == 0)	{bEnAlarmZ = 1;}	// 旋 转  报 警 
					if(i == 1) 	{bEnAlarmV = 1;}
					if(i == 2)	{bEnInp3   = 1;}
					break;
				case DBLHMILLHEAD:	// 双高度 delta 铣刀机头 
					if(i == 0)	{bEnAlarmZ = 1;}	// 第 2 高度, 以前的 旋 转  报 警 
					if(i == 1) 	{bEnAlarmV = 1;}	// 第 2 高度, 以前的 旋 转  报 警
					if(i == 2)	{bEnInp3   = 1;}	// 第 2 高度, 以前的 旋 转  报 警
				case DELTAMILLHEAD:	// 只高度, 高?  大铣刀 机头 
					if(i == 0)	{ bEnAlarmU = 1;}	// 高度 报警 
					if(i == 1) 	{ bEnAlarmW = 1;}
					if(i == 2)	{ bEnInp4   = 1;}
					break;
				default:
					break;
			}
		}
	}
	//------ 计算 Z_xybbi ---------
	//xyfactor = GetXYDefaultFactor(MachineModel);	// 0.025 对应的 pps. 根据 根据 取 xyfactor;  unit:pps/0.025mm
	//xyfactor *= 40.0;	// unit: pps/1mm
	//xyfactor *= 1000.0;	// unti: pps/1m
	// GetMaxvel(MachineModel); // unit: mm/s
	//HeadParaBlock[0].zfactor  // 电机 旋 转一圈的 pls
}

extern  int GetBitValue(U16 *ucByte,U16 bitno);
F32 Getufactor(void) // 取 0.01mm 的 pps
{
	F32 highpps;  // 一圈的 pls
	F32 highmm;		// 一圈的 mm 值
	F32 uufactor;
	int b5mm ;

	highpps = HeadParaBlock[selectIO].ufactor;  // 高度电机转一圈的 pls
	b5mm = GetBitValue(&m_Para.ExpandPara[204],selectIO);
	if(b5mm)	highmm = 5.0;
	else		highmm = 2.0;
	uufactor = highpps/highmm*0.01;	// 0.01mm 的 pps 值
	return uufactor;
}

F32 GetZRotate(void)			{return HeadParaBlock[selectIO].ZRotate; } //取 刀具旋转一圈的 pls pass
F32 GetMaxHighVel(void) 		{return HeadParaBlock[selectIO].HighVel; }  // PPS
F32 GetHighMaxAcc(void) 		{return HeadParaBlock[selectIO].MaxHighAcc;} // PPS
F32 GetCurrentZfactor(void) 	{F32 Zfactor = HeadParaBlock[selectIO].ZRotate/2.0/PI; return Zfactor;} // 旋转步长因子 // PASS
F32 GetZfactor(int socketno) 	{F32 Zfactor = HeadParaBlock[socketno].ZRotate/2.0/PI; return Zfactor;} // 1 冲数 
F32 GetMaxHeadZRotateVel(int socketno) {F32 Zvel = HeadParaBlock[socketno].zRotateVel; return Zvel;} // units:pps/s
//F32 GetMaxHeadZRotateAcc(int socketno) {F32 ZAcc = HeadParaBlock[socketno].MaxRollAcc; return ZAcc;} // units:pps/s/s
//F32 GetMaxMachineZRotateVel(void){ return GetMaxHeadZRotateVel(0);} // units:pps/s 	MachMaxzRotateVel = 800000; ,4机头中最小值
//F32 GetMaxMachineZRotateAcc(void){ return MachMaxRollAcc   ;} // units:pps/s/s	MachMaxRollAcc = 800000;  4机头中最小值 


// 取旋转一圈的高度 单位 mm
//F32 GetOnesHigh(int socketno) { if(SocketHead(socketno) == EKHEAD) return (4.0*3.0); else return 2.0; }
//取默认步长因子
//F32 GetXYDefaultFactor(int machinemodel) // 取 X,Y 的 步长因子
//{
//	F32 XYfactor;
//	switch(machinemodel)
//	{
// 		case GLK_MACHINE:	// 多 裁
//			XYfactor = 2.5 * 10.0f/6.0 ;  // unit:steps/0.025mm
//			break;
//		case SC_MACHINE:
//		case SC_TMACHINE:
//			XYfactor = 2.5 ;  // unit:steps/0.025mm
//			break;
//		//case EK_MACHINE:
//		//	XYfactor = 2.5 * 10.0f/5.890486f;	//
//		//	break;
//		case PK2_MACHINE:
//		case BK_MACHINE:
//		case BKM_MACHINE:
//		case TK_MACHINE:
////		case MANUALMODEL_MACHINE:
//			XYfactor  = 2.5 * 10.0f/6.000456f;
//			break;
//		case SK_MACHINE:
//			XYfactor  = 2.5 * 10.0f/4.25f;
//			break;
//		default:
//			XYfactor = 2.5 ;
//			break;
//	}
//	return XYfactor;
//
//}


// 取旋转一圈的高度 单位 mm
//F32 GetOnesHigh(void) { if(SpecialPara.Head_model == STEPMOTOR1 || SpecialPara.Head_model == STEPMOTOR2 || SpecialPara.Head_model == STEPMOTOR3 || SpecialPara.Head_model == STEPMOTOR4 ) return (4.0*3.0); else return 2.0; }
//取默认步长因子
//---------------------------------------------
extern int GetGLKMachineModel();

// 取 x,y,z,u 电机一转的脉冲数 , Acc 度/s
void GetXYZUMotorOneTimesPLS(U16 *x,U16 *y,U16 *z,F32 *maxAcc)
{
	int ret;
//	bkmode = GetBKMachineModel();// 取 BK 分 型 号
//	if(bkmode == 3)			{DriverMinT = BK3MINT; AccAcc_k = BK3ACCACCK;}  // BK3 机器 重
//	else if(bkmode == 4)	{DriverMinT = BK4MINT; AccAcc_k = BK4ACCACCK;} // BK4
//	else if(bkmode == 5)	{DriverMinT = BKLMINT; AccAcc_k = BKLACCACCK;} // BKL
//	else if(bkmode == 2)	{DriverMinT = BK2MINT; AccAcc_k = BK2ACCACCK;}
	#define MAXROLLACC	1000.0f	// 1s 加 速 到 到 500  最大 电机 旋转加速度 500圈/ss, 即 0.1s 加到 50 圈/s
	switch(SpecialPara.Machine_model) 
	{		
		case SC_MACHINE:
			*x = 8103;	//9/26
			*y = 8180;	//2/5
			*z = 8000;	//1/4
			break;
 		case GLK_MACHINE:	// 多 裁 
 			*x = 3333;	// 180k ---3850
			*y = 3333;	//180k ---3300
			ret = GetGLKMachineModel();
 			if(ret != 3)	*z = 2000;	// GLK,GLSA. 100k ----3000
 			else			*z = 4800;	// GLSC
			break;
		case SC_TMACHINE:
			*x = 2805;	// 180k ---3850
			*y = 3272;	//180k ---3300
			*z = 2000;	//100k ----3000
			break;
		case PK2_MACHINE:	//now:4000/1m  OLD: 3000/1m
			*x = 3119;	
			*y = 2840;	
			*z = 4761;	
			break;
		case BK_MACHINE:
		case BKM_MACHINE:
			*x = 5000;	
			*y = 5022;	
			*z = DELTAROLLONEPPS1;	//4000;
			break;
		case TK_MACHINE:
			*x = 5232;	
			*y = 5022;	
			*z = DELTAROLLONEPPS1;	//4000;
			break;
		case SK_MACHINE:
			*x = 4073;	
			*y = 2000;	
			*z = DELTAROLLONEPPS1;	//4000;
			break;
		default:
			*x = 2805;	// 180k ---3850
			*y = 3272;	//180k ---3300
			*z = DELTAROLLONEPPS1;	//2000;	//100k ----3000
			break;
	}
	*maxAcc = MAXROLLACC*(*z)/10.0;	// 500 转/ss ,acc 采用 1/10 表示. 最大 500 转/ss
	if(*maxAcc > ABSACC) *maxAcc = ABSACC;
}

// 取 Z 轴一圈的 pls 
U16 GetZMotorOneTimesPls(void)// 取 Z 轴一圈的 pls 
{
	U16 x,y,z;
	F32 maxAcc;
	GetXYZUMotorOneTimesPLS(&x,&y,&z,&maxAcc);
	return z;
}

F32 GetZMotorMaxAcc(void)
{
	U16 x,y,z;
	F32 maxAcc;
	GetXYZUMotorOneTimesPLS(&x,&y,&z,&maxAcc);
	return maxAcc;
}


void ClearControlWords(void)
{
	int i;
	for(i=0;i<48;i++)
	{
		ctrbit[i]= 0;
	}
	ctrbit[8] = 1;	//无c 板 
}

//默认特殊参数
void GetDefaultSpecialPara(SPECIALPARA *ps)
{
	ps->XYfactor = 1.0;	//GetXYDefaultFactor(UNINITIALIZE);
	ps->Machine_model = UNINITIALIZE;
	ps->MachineMaxLongth = 100000.0 ;  //1.0m 单? 0.01mm
	ps->MachineMaxWidth = 90000.0 ;	//0.9m  单位: 0.01mm
	ps->Head_model = 0x8444;	//随 机型 的机头
	ClearControlWords();
	ps->FunControlWord = 0x100;			//功 能 模 块 控 制 字  //无c 板 
	ps->FunControlWord1 = 0;			//功 能 模 块 控 制 字  
	ps->FunControlWord2 = 0;			//功 能 模 块 控 制 字  
	ps->funcword1 = 0;
	ps->funcword2 = 0;
	ps->funcword3 = 0;
	ps->socketmodel[0] = NOHEAD;
	ps->socketmodel[1] = NOHEAD;
	ps->socketmodel[2] = NOHEAD;
	ps->socketmodel[3] = NOHEAD;
	ps->socketmodel[4] = PENHEAD;	// 笔
	ps->socketmodel[5] = REDLIGHTHEAD;	// 红光
	ps->socketmodel[6] = CAMERAHEAD;	// 摄像头 
	ps->MachineHeadCnt = 0;		// 无配置机头 
}

//-------取对应原阒---------
//long GetMachOrg(int machinemodel,int bX) //units: mm
//{
//	long X,Y;
//
//	X = 0;
//	Y = 0;
//	if(bX) 	return X;
//	else	return Y;
//}
#define ISXORG 1
#define ISYORG 0
long GetMachOrgX(int machinemodel)
{
	return 0L;
}
long GetMachOrgY(int machinemodel)
{
	return 0L;
}

//F32 AngleBrustVel = 2000.0;	//  突变速度 , units:pps
extern int GetBKMachineModel(); // 取 BK 分 型 号
extern F32 STARTVEL;
//--------------------------------------
//取速度的默认参数 
void GetDefaultMotionPara(int machinemodel,MOTIONPARA *pm)  // GetMachineMaxpauseacc
{
	//速度范围
	pm->MaxLineVel  	= LASER_MAXVEL; //BK_MAXVEL ;		//空走速度范围
	pm->TransVel		= TRANSVEL;
	pm->MinLineVel		= STARTVEL;
	//速度,加速度值
	pm->Cutting_acc		= LASER_ACC_N; //*0.4;	//0.2G
	pm->Empting_acc		= LASER_ACC_N; //*0.5;	//0.3G
	//pm->racc		= LASER_ACC_N; //*0.3;  //向心加速度
	//最大加速度范围
	pm->MaxLineAcc		= LASER_ACC_N*50.0; //50G	//切割加速度范围
	pm->MaxRotateAcc	= LASER_ACC_N*50.0; //50G	//BKL,BK3,TK. 最大向心加速度
	pm->ResetAcc		= BK_RESETACC;

	pm->MaxabsAcc 		= 1000000000.0; // 1000M, ABS_ACC;		//卡的最大加速度
	pm->RotateVel		= ABSVEL;	// 	//pps/s , head中最小值, HeadPara已初始化,否则出错. 取 刀座0 的最大旋转速度 pm->MaxRotateVel; // 初始化 最 大 旋转速度 (调默认参数用)
	pm->Cutting_Vel 	= pm->MaxLineVel/4;	//MaxCuttingVel/4;	//切割速度
	pm->UnCutting_Vel 	= pm->MaxLineVel/3;
	pm->Start_Vel 		= 0.0;	// 默认值, 无用 pm->MaxLineVel/2;
	pm->End_Vel 	= 0.0;	//  默认值, 无用 pm->MaxLineVel/2;
	pm->racc1		= LASER_ACC_N; //GetZMotorMaxAcc();	// 由机器 型号 定 600000.0;	//800k, ;	//pps/s/s,head中最小值, HeadPara已初始化,否则出错.	//最大旋转加速度
	pm->TransLen		= TRANSLEN;				//送料长度
	pm->TransT			= TRANSTIME;			//压料时间
}

F32 GetMachineMaxpauseacc()  // 取最大 撞停加速度
{
//	int bkmode = 0; // 设 为 0 号
//	int machinemodel = SpecialPara.Machine_model;
	F32 pauseacc = 500000.0;
//	switch(machinemodel)   // MaxRotateAcc 在 设置 向心加速度时 起作用。 限止最大向心加速度
//	{
//		case SC_MACHINE:
//			pauseacc = FtoINT(SC_ACC_1G*2.5);
//			break;
// 		case GLK_MACHINE:	// 多 裁
//			pauseacc = FtoINT(GLK_ACC_1G*2.5);
//			break;
//		case SC_TMACHINE: //SC_T
//			pauseacc = FtoINT(SC_T_ACC_1G*3.5);
//			break;
//		case SK_MACHINE:
//			pauseacc = FtoINT(SK_ACC_1G*2.5);
//			break;
//		case PK2_MACHINE:  // 200K / 1m/s
//			pauseacc = FtoINT(PK2_ACC_1G*4.0);
//			break;
//		case BK_MACHINE:
//			bkmode = GetBKMachineModel();// 取 BK 分 型 号
//		case BKM_MACHINE:
//		case TK_MACHINE:
////		case MANUALMODEL_MACHINE:
//		default:
//			if(bkmode == 4)	{ // BK4
//				pauseacc = FtoINT(BK_ACC_1G*4.2);
//
//			}else if(bkmode == 2)		{
//				pauseacc = FtoINT(BK_ACC_1G*3.5);
//
//			}else{  // BKL,BK3,TK
//				pauseacc = FtoINT(BK_ACC_1G*3.5);
//			}
//			break;
//	}
	return pauseacc;
}



//取刀具号及sp的默认值到m_Para中
void GetDefaultBladeNumAndSP(Blade_Info_* pBlade,Blade_Socket_Info_ *pSocket)  // 初始 刀具库 所 有刀具 初始化 
{
	int i;	
	const int *defaultBlade,*defaultSp,*defaultDir;

	IniDefaultBladeByHead(pSocket);	// 刀具序同时初始化.  由机 头初始 DefaultBladeNum,sp,dir 

//	if(MachineModel == PK2_MACHINE){
//		defaultBlade = &PK2DefaultBladeNum[0];
//		defaultSp	 = &PK2DefaultSPnum[0];
//		defaultDir	 = &PK2DefaultDirNum[0];	//转方向标志
//	}else{
		defaultBlade = &DefaultBladeNum[0];
		defaultSp	 = &DefaultSPnum[0];
		defaultDir	 = &DefaultDirNum[0];	//转方向标志
//	}
	// 配置 刀具库 8 种刀 ,socket0--0,1; socket1--2,3; socket2--4,5; socket3--6,7;
	for(i=0;i<BLADE_TOTAL_NUM+3;i++)  // INI  sp,bladeno,bdir, pen+redlight+camera
	{
		pBlade[i].BladeNum 	= defaultBlade[i];
		pBlade[i].SP_number = defaultSp[i];
		pBlade[i].bDir		= defaultDir[i];	//转方向标志
	}
}

//-------------------------------------------------
//QiYuAD值到 ExpandPara中 
//void QiYuADToExpandPara(U16 *ExpandPara) //设QiYuAD值到 ExpandPara中
//{
//	ExpandPara[0] = ((MaxQiYuAD >> 8)&0x0FF); // high 8 bits
//	ExpandPara[1] = ((MaxQiYuAD >> 0)&0x0FF); // low 8 bits
//	ExpandPara[2] = ((MinQiYuAD >> 8)&0x0FF); // high 8 bits
//	ExpandPara[3] = ((MinQiYuAD >> 0)&0x0FF); // low 8 bits
//}
//
//-------------------------------------------------------
extern void CalculateDefaultXYFactor(CutterParaInfo *pPara); 
//装载默认参数
//机器参数以笔为参考点
//初始化m_Para,m_CurrentPara,m_CurrentPara1
BOOL LoadDefaultPara(void)
{
	int i,j;
    int BladeNum;
	int machinemodel;
	F32 DefaultXYfactor;
	//int *po = GLK_SocketOffset[0];
	//--------------------------------------
	m_Para.BladeCNT  = 4;	// 4 刀 
	m_Para.FileMaxX = 0l;	// 文 件 长 宽
	m_Para.FileMaxY = 0l;
	m_Para.FileMinX = 0l;	//文件长宽
	m_Para.FileMinY = 0l;
	
	m_Para.ArcAgle = 0L;	//功能扩展. bit0--切割质量控制  圆弧补偿角 3度 unit: 度
//	CutPrecisionCtr = 0;
	//GetSpecialPara(&ms);	//取默认参数,与机型相?
	DefaultXYfactor = 2.5;	// 精度 0.01	//GetXYDefaultFactor(SpecialPara.Machine_model);
	//---机器步长因子及幅宽--------------------
	//ESTOP0;
	m_Para.MachinePara.XYfactor 	= DefaultXYfactor;
	m_Para.MachinePara.Xfactor 		= DefaultXYfactor;   //X步长因子
	m_Para.MachinePara.Yfactor 		= DefaultXYfactor;	//Y步长因子
//	m_Para.MachinePara.ZRotate 		= ms.ZRotate;	//最小pulse
//	m_Para.MachinePara.Zfactor 		= ms.Zfactor;	//Z步长因子 , 1弧度的脉冲
//	m_Para.MachinePara.ufactor 		= ms.ufactor;	//高度, 0.01mm 的 pps
//	m_Para.MachinePara.vfactor 		= ms.vfactor;
//	m_Para.MachinePara.wfactor 		= ms.wfactor;
//	m_Para.MachinePara.jfactor 		= ms.jfactor;
//	m_Para.MachinePara.kfactor 		= ms.kfactor;
//	m_Para.MachinePara.lfactor 		= ms.lfactor;
	m_Para.MachinePara.MachineLen	= 100000;		//1m  机器长度,单位0.01mm
	m_Para.MachinePara.MachineWide	= 90000;		//0.9m //机器宽度,单位0.01mm
	m_Para.DesignPara.PlotLen		= 80000;
	m_Para.DesignPara.PlotWide		= 70000;
	m_Para.MachinePara.PPT3OffsetX	= 0.0;		// default
	m_Para.MachinePara.PPT3OffsetY  = 0.0;		// default 

	//------定默认精度-------------------------------
	//m_Para.BaseXYfactor 		= DefaultXYfactor;		//x,y步
	m_Para.MachinePara.XYfactor = DefaultXYfactor;  // Filefactor 一个文件单位对应的脉 冲数
	m_Para.MachinePara.Yfactor 	= DefaultXYfactor; //x,y步长同


	//-------取机械原点-------------------------
	machinemodel = SpecialPara.Machine_model;	//GetMachineModel();
	m_Para.MachinePara.Mach_Org_X = GetMachOrgX(machinemodel);	//单位: 0.01mm
	m_Para.MachinePara.Mach_Org_Y = GetMachOrgY(machinemodel);
	m_Para.MachinePara.verticalerror=0;     ////圆补偿角  X左右轴的步长差,
	
	//-------------运动参数	----------------------------
	GetDefaultMotionPara(machinemodel,&m_Para.MotionPara);  //acc,maxvel, 速度及加速度,最大旋units: pps/s
	
	//-------------设计参数-------------------------
	//1. 根据specialPara的Machinemodel初始m_Para中 CtrModel
	//2.  SpecialPara中 Head_model 与 socketmodel 的同步
	//3. 根据specialPara 初始 ManualSocketIndex
	//4. 根据specialpara初始化DesignPara.Socket_Info
	MachineHeadSet(&m_Para,1); //load default parameters, IO 及复用机头 
	// 已考虑了 铣刀机头的 配置, 铣刀机头要求 一定配铣刀 
	GetDefaultBladeNumAndSP(m_Para.DesignPara.Blade_Info,m_Para.DesignPara.Socket_Info); // 初始化 刀具  所有刀具 sp,bladenum,bDir,  8种默认刀具的num及SP号 + 笔 
	//默认刀具初始化(最后一个为笔,9由 DefaultBladeNum 决定,不能由外面参数设定),不需要 Don't save to eeprom
	for (i=0;i<BLADE_TOTAL_NUM+3;i++) // 初始化刀具库所有刀具 , 含 pen+redlight+camera
	{	
		BladeNum=m_Para.DesignPara.Blade_Info[i].BladeNum;
		m_Para.DesignPara.Blade_Info[i].downDeep2	= 0.0;    //轮刀直径,units: pps 改为 落刀深度补偿2
	    m_Para.DesignPara.Blade_Info[i].DownSet			= 0.0;	//落刀补偿 unit:pps
		m_Para.DesignPara.Blade_Info[i].UpSet			= 0.0;	//抬刀补偿 unit:pps
		m_Para.DesignPara.Blade_Info[i].BladeAngle		= 0.0;	//刀具角 unit:pps
		m_Para.DesignPara.Blade_Info[i].CenterOffset	= 0.0;	//偏心距 unit:pps , 未用
		m_Para.DesignPara.Blade_Info[i].PenDownDepth	= 1000;	//  1cm, unit:0.01mm
		//--------------------
		if(i!= PENINDEX && i!=REDLIGHTINDEX && i!=CAMERAINDEX )	m_Para.DesignPara.Blade_Info[i].UpAngle	= ROLLUPANGLE;	//0.01度 // *0.01*PI/180.0* zFactor;	//抬刀角度unit:pps
		else				m_Para.DesignPara.Blade_Info[i].UpAngle = 200.0;	//度   200.0*PI/180.0*zFactor;	//不抬笔 
		m_Para.DesignPara.Blade_Info[i].vel 		= m_Para.MotionPara.Cutting_Vel;
		m_Para.DesignPara.Blade_Info[i].PenUp_vel	= 5000.0;	// pps 默认值,  default 
		m_Para.DesignPara.Blade_Info[i].PenDown_vel	= 5000.0;	// pps 默认值,  default.	
		m_Para.DesignPara.Blade_Info[i].MotionAcc 	= m_Para.MotionPara.Cutting_acc;
		m_Para.DesignPara.Blade_Info[i].PenDownAcc  = m_Para.MotionPara.Cutting_acc; //落刀加速度
		m_Para.DesignPara.Blade_Info[i].BeforeDownTime 	= 10.0;	//units: ms
		m_Para.DesignPara.Blade_Info[i].BeforeUpTime 	= 10.0;	//units:ms
		if(i == PENINDEX) m_Para.DesignPara.Blade_Info[i].AfterDownTime 	= PENDOWNT; //50ms, 笔等 50ms 
		else			  m_Para.DesignPara.Blade_Info[i].AfterDownTime 	= 10.0;
		m_Para.DesignPara.Blade_Info[i].AfterUpTime		= 10.0;
		m_Para.DesignPara.Blade_Info[i].Pre_cut			= 0.0;	//1.0;	//1 mm
		//m_Para.DesignPara.Blade_Info[i].Pre_cutPPs = m_Para.DesignPara.Blade_Info[i].Pre_cut/Precision;	//mm --> pps
		m_Para.DesignPara.Blade_Info[i].Post_cut		= 0.0;	//1.0;	//1 mm
		m_Para.DesignPara.Blade_Info[i].ChangeAnglePPs = PreAndPosRangeLimit(&m_Para.DesignPara.Blade_Info[i].Pre_cut,&m_Para.DesignPara.Blade_Info[i].Post_cut); //返回转动变化率

		switch(BladeNum)
		{
		case REDLIGHTNO:	// 红光
		case CAMERANO:		//摄像头
		case PENNO:
			m_Para.DesignPara.Blade_Info[i].vel  = m_Para.MotionPara.MaxLineVel; //最高速度运动
			m_Para.DesignPara.Blade_Info[i].Pre_cut			= 0.0;	//1 mm
			//m_Para.DesignPara.Blade_Info[i].Pre_cutPPs = m_Para.DesignPara.Blade_Info[i].Pre_cut/Precision;	//mm --> pps
			m_Para.DesignPara.Blade_Info[i].Post_cut		= 0.0;	//1 mm
			break;		//笔
		case ROLL18MM:	//轮刀
		case ROLL40MM:
		case XIEDAO:
			break;

		case DRTBLADE:
		case EOTBLADE:
		case EOTDRILL:
		case POTBLADE:
		case TINE1:
		case TINE2:
			m_Para.DesignPara.Blade_Info[i].UpAngle		= TINEUPANGLE;	//units: 度 *0.01*PI/180.0*3000.0;	//zFactor;	//pc: 0.01度 抬刀角 units:pps
			m_Para.DesignPara.Blade_Info[i].vel 		= m_Para.MotionPara.Cutting_Vel*0.7;
			break;
		case FLAT:
			break;
		case RUSH:
		case PUNCH1:
		case PUNCH2:
			break;
		case MILLING:	//铣刀
		case MILLING1:	//铣刀
		case MILLING2:	//铣刀
		case MILLING3:	//铣刀
			m_Para.DesignPara.Blade_Info[i].UpAngle		= MILLINGUPANGLE;	//units:度 *0.01*PI/180.0*3000.0;	//zFactor;	//抬刀角度 units:pps
			m_Para.DesignPara.Blade_Info[i].vel 		= MILLINGXYVEL*0.01/0.025*Filefactor;  //pps/s
			m_Para.DesignPara.Blade_Info[i].PenUp_vel	= 2000;	// pps
			m_Para.DesignPara.Blade_Info[i].PenDown_vel	= 2000;	// pps		
			break;
		default:
			break;
		}					
	}
	//---------刀座参数------------------------------
	//最后一个为笔,9由 DefaultBladeNum 决定,不能由外面问 ,不需要 Don't save to eeprom
	//socket0--0,1; socket1--2,3; socket2--4,5; socket3--6,7;
	for (i=0;i<SOCKET_TOTAL_NUM+3;i++)  //刀座号 初始化   默认参数
	{	
		//-------偏移量 --------------------------
		if(MachineModel == PK2_MACHINE){
			m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetX= PK2zSocketOffset[i][0];	// SOCKET1OFFSETX;
			m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetY= PK2zSocketOffset[i][1];
		}else{
			m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetX= zSocketOffset[i][0];	// SOCKET1OFFSETX;
			m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetY= zSocketOffset[i][1];
		}
		// 防止子刀座相同 
		switch(i) // default parameters  ( 机头参数 由 MachineHeadSet 已设好 
		{
		case 0:
			//m_Para.DesignPara.Socket_Info[i].BladeIndex[0]=0;
			//m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=0;
			//if(SocketHead(0) == PPTHEAD || SocketHead(0) == PTMHEAD || PTMSHEAD == SocketHead(0)|| MAM_DHEAD == SocketHead(0) ) 
			//	m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=1;
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=SOCKET1ANGLE;
			break;
		case 1:  // 
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[0]=2;
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=2;
		//	if(SocketHead(1) == PPTHEAD || SocketHead(1) == PTMHEAD || SocketHead(1) == PTMSHEAD || MAM_DHEAD == SocketHead(1) ) 
		//		m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=3;
           m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=SOCKET2ANGLE;
			break;
		case 2:   // 拆分 
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[0]=4;
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=4;
		//	if(SocketHead(2) == PPTHEAD || SocketHead(2) == PTMHEAD || SocketHead(2) == PTMSHEAD || MAM_DHEAD == SocketHead(2) ) 
		//		m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=5;
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=SOCKET3ANGLE;
			break;
		case 3:
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[0]=6;
		//	m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=6;
		//	if(SocketHead(3) == PPTHEAD || SocketHead(3) == PTMHEAD || SocketHead(3) == PTMSHEAD || MAM_DHEAD == SocketHead(3) ) 
		//		m_Para.DesignPara.Socket_Info[i].BladeIndex[1]=7;
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=SOCKET4ANGLE;
			break;
		case 4:	// 笔
			for(j=0;j<MAXVIRTUALBLADESIZE;j++)
				m_Para.DesignPara.Socket_Info[i].BladeIndex[j]=PENINDEX; 
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=0.0;
			break;
		case REDLIGHTSOCKETNO: //红光座
			for(j=0;j<MAXVIRTUALBLADESIZE;j++)
				m_Para.DesignPara.Socket_Info[i].BladeIndex[j]= REDLIGHTINDEX; // 其它未定义 的 刀具, 如 " 红光 摄像头 "
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=0.0;
			break;				
		case CAMERASOCKETNO: // 摄像头 
			for(j=0;j<MAXVIRTUALBLADESIZE;j++)
				m_Para.DesignPara.Socket_Info[i].BladeIndex[j]= CAMERAINDEX; // 其它未定义 的 刀具, 如 " 红光 摄像头 "
            m_Para.DesignPara.Socket_Info[i].BladeSocketAngle=0.0;
			break;	
		default: break;			
		}
	}
	//----- 刀 座 最 大 落 刀 深 度 -------------
	for(i = 0;i<4;i++)  // 4 blade deepth 
	{
		m_Para.maxPenDownDepth[i] = 100; // units:0.1mm , 10mm
	}
	//---------designepara 其它参数-------------------
//	m_Para.DesignPara.OrgOffsetX=0;			//相 ,单位0.01mm
//	m_Para.DesignPara.OrgOffsetY=0;			//原点,单位0.01mm

	m_Para.DesignPara.CameraHigh = CAMERAHIGH;		//units: 0.01mm

	m_Para.DesignPara.FlatUpDownSet=FLATUPDOWNSET; 		//平刀交叉量 unit:0.01mm
	m_Para.DesignPara.bENVMODE= FALSE;	//TRUE;					//V型刀眼开关
	//--------m_Para其它主参数--------------------------------
	//将长宽问移到m_Para
	m_Para.bSacc = 1;		//s加速		
	m_Para.MaterialDepth 	= 100.0; //1mm//>=0; 材料厚度(刀进到材料内的深度),ノ?.01mm
	m_Para.JianShuBianjie	= 5000.0;//5cm	//>=0; 减速度边界 单位?.01mm
	m_Para.GaoDu 			= 300.0; //3mm //>=30 第一次落刀时离材料的高度 单位：0.01mm
		 //用于抬刀------------------------
	m_Para.CurrentSocket = 0; 	//用于偏角计算及抬刀,当前刀座(只存刀,不存笔, >= 0)
	m_Para.CurrentBladeIndex = m_Para.DesignPara.Socket_Info[0].BladeIndex[0];	//当前刀具索引号	
	m_Para.CurrentBladeNum	 = m_Para.DesignPara.Blade_Info[m_Para.CurrentBladeIndex].BladeNum ;	//当前刀具,可以是笔
	m_Para.CurrentGrade		 = 0;		//落都妒?手动落刀?看鼻?一次
		 
	m_Para.bFindXYhome = 0;	//平面复位成功标志
	m_Para.bFindZhome  = 0;	//方向复位成功标志
	m_Para.bFindUhome  = 0;	//高度复位成功标志
		 //
	m_Para.Machine_model 	= machinemodel;	//机器型号 // 
	//m_Para.Head_model 		= ms.Head_model;  // 默认 
	m_Para.MachinePara.MachineLen	= SpecialPara.MachineMaxLongth*1000;	//长度: 单位:0.01 mm	
	m_Para.MachinePara.MachineWide	= SpecialPara.MachineMaxWidth*1000;  //宽度: 单位：0.01mm		
	//------- ManualSocket 的 bladeindex 及 spx ----------
	IniManualsocketByBladeInfo(&m_Para); // 以 参数 socket_info及 blade_info 的信息 初始化 manualsocket中的 bladeindex, spx


	//-------扩展参数-------------------------
	for(i=0; i< EXPANDSIZE*4; i++)  // 所有扩展参清 0 
		m_Para.ExpandPara[i] = 0;
//	//m_Para.ExpandPara[9] = 0xFF;	//全局落刀速度最大
//	m_Para.ExpandPara[20] = 0x9;	//252mm,212.5mm
//	m_Para.ExpandPara[21] = 0xD8;	// 对刀座标
//	m_Para.ExpandPara[22] = 0x8;
//	m_Para.ExpandPara[23] = 0x39;
//	m_Para.ExpandPara[24] = 83;		//2.49mm , 再落深度
//
//	m_Para.ExpandPara[47] = 10; //47  GLK 落刀时的振动速度
//	//------------------------------------
//	m_Para.ExpandPara[53] = 155; // GLK 磨刀的振动速度
//	m_Para.ExpandPara[55] = 10; // GLK 过窗速度 1
//	m_Para.ExpandPara[56] = 10; // GLK 过窗速度 2
//	//-------------------------------------------
//	m_Para.ExpandPara[74] = 1; // GLK 磨刀的转动速度 0.1
//	m_Para.ExpandPara[78] = 6; // 铣刀 1 速度 units;1000rmp
//	m_Para.ExpandPara[79] = 6; // 铣刀 2 速度 units;1000rmp
//	m_Para.ExpandPara[80] = 6; // 铣刀 3 速度 units;1000rmp


//	ExpandParaCorrectly(m_Para.ExpandPara); // 纠不能为0的数

	//-----------------------------------
	//步长因子比例 这为1.0
	CalculateDefaultXYFactor(&m_Para); //计算出 Precision


	//------------------子索引-------------------------------
	m_Para.SubPenIndex = 0;
	return TRUE;

}


//------------------------------------
unsigned int GetHeadData(int headno1,int headno2,int headno3,int headno4)
{
	unsigned int headm;

	headm = 1;
	headm <<= 3;
	headm |= headno4;
	headm <<= 4;
	headm |= headno3;
	headm <<= 4;
	headm |= headno2;
	headm <<= 4;
	headm |= headno1;

	return headm;
}

//------------------added by wuyj--------------------------------------
#define EEPROMREAD 1

	//TargetAddr  参数内容如下:
    //3  Ram(SpecialPara) --->Ram(EEpromRam)  非 eeprom 
	//2  Ram(EEpromRam) --->Ram(SpecialPara)   非 eeprom
	//1  Ram(EEpromBuffer) ---- Ram(SpecialPara)
	//0  Ram(SpecialPara) ----> EEprom + ram(EEpromBuffer) 

//------------------------------------
//TargetAddr = 1,2时, 只能读 , 当=3时可以写入pBuf区,当 = 0时可以写入pBuf及 eeprom中 
int ReadSpicalParaFrom(SPECIALPARA *p,U16 *pBuf,int TargetAddr) //   EEPROM ---> SpecialPara // 启 动 时 用 
{
	unsigned int len;
	unsigned int Crc,Crc1; 
	int i;

	//----------Read command from eeprom---------
	//MachDataDrage  b2Ram 参数内容如下:
    //3  Ram(SpecialPara) --->Ram(EEpromRam)  非 eeprom 
	//2  Ram(EEpromRam) --->Ram(SpecialPara)   非 eeprom
	//1  ram(EEpromBuffer) ---- Ram(SpecialPara)
	//0  Ram(SpecialPara) ----> EEprom + ram(EEpromBuffer) 
	//2/3 读写 影射区,但一定不写eeprom
	//1/0 读写 固定影射区,写时若是固定影射区则一定会写eeprom,非固定影射区则只写影射区	 
	len = (int)MachDataDrage(p,pBuf,TargetAddr,FALSE); // 1,2; TargetAddr=1,2  EEpromBuffer--->SpecialPara
	ControlWordsToBits(p);	// 取 控 制 字  
	p->XYfactor = 1.0;	//GetXYDefaultFactor(p->Machine_model);	// 取 默 认 步 因
	//-----兼容 compatible old 2013.12.09 add--------
	//Crc = 0;
	//for(i = 0 ; i< (len-8); i++)		// crc 检 测 
	//{
	//	Crc = crc_byte(Crc,pBuf[i]);
	//}
	Crc = CRC16_calculata_q(pBuf,len-8);
	i = len-8;
	Crc1  =  pBuf[i];  	//read from eeprom 
	Crc1 <<= 8;
	Crc1 |=  pBuf[i+1];	//read from eeprom
	if(Crc1 == Crc) 	// 将旧机头型转换为新机头型号
	{
		int socket[4];
		socket[0] = socket[1] = socket[2] = socket[3] = NOHEAD;
		switch(p->unusebyte) // 旧机头型号
		{
			//case	STEPMOTOR1	:	//  现阶段没有 bk 的 STEPMOTOR 
			//	socket[0] = STEPHEAD; // MAXON
			//	break;
			case	DELTAMOTOR1	:
				socket[0] = DELTAHEAD; // DELTA
				break;
			case	DELTAMOTOR2	:
				socket[0] = DELTAHEAD;
				socket[1] = DELTAHEAD;
				break;
			case	MAXONMOTOR1 :
			case	MAXONMOTOR2 :
				socket[0] = MAXONHEAD;
				socket[1] = MAXONHEAD;
				break;
			case	MAXONMOTOR3 :
				socket[0] = MAXONHEAD;
				socket[1] = MAXONHEAD;
				socket[2] = MAXONHEAD;
				break;
			case	MAXONMOTOR4 :
				socket[0] = MAXONHEAD;
				socket[1] = MAXONHEAD;
				socket[2] = MAXONHEAD;
				socket[3] = MAXONHEAD;
				break;

			case	OTHERMOTOR	:
			default:
				socket[0] = MAXONHEAD; // MAXON
				break;
		}
		p->Head_model = GetHeadData(socket[0],socket[1],socket[2],socket[3]);
		return len;
	}
	//-------新----New 2013.12.09 add-----------
	for( ; i< len; i++)		//crc检测
	{
		Crc = crc_byte(Crc,pBuf[i]);
	}
	//Crc = CRC16_calculata_q(&pBuf[i],len-i); // 不能用, 因为 需用 crc 初值 
	//i = len;
	Crc1  =  pBuf[i];  	//read from eeprom 
	Crc1 <<= 8;
	Crc1 |=  pBuf[i+1];	//read from eeprom
	if(Crc1 != Crc) len = 0;
	//----------机头  分离  -------------------------------
	CalculateSocketModel(p->Head_model,p);

	return len;
}

//-----------------------------
bool IniSpicalParaShadow(void)  // 上电复位用 
{	//long TT;
	unsigned int i;
	unsigned int Byte1,Byte2;
	int bParaBad3;
	unsigned int Crc1;
	int bSecond;
	
	//--------影射特殊 , 第 1 块 ---------------
	bSecond = 0;
	EnableEEPROM();
	IE_SPIOut(0x0003);  // 读 
	IE_SPIOut(((4002>>8) & 0x0ff));	//addr
	IE_SPIOut(((4002>>0) & 0x0ff));
	for(i=0;i<500;i++) //4002---4502  500
	{
		pEEpromTemp[i] = IE_SPIIn();
	}
	DisableEEPROM();

	//-----------------------------------
SpecialCheckloop:
	//1.   只读型参数块) 500
	bParaBad3  = 0; //特殊参数块1 
	
	//Crc1 = 0;
	//for(i = 0; i< 498; i++)
	//{
	//	Crc1 = crc_byte(Crc1,pEEpromTemp[i]);
	//}	
	Crc1 = CRC16_calculata_q(pEEpromTemp,498);
	Byte1 = (Crc1 >> 8) & 0x0ff;
	Byte2 = (Crc1 >> 0) & 0x0ff;
	if(Byte1 != pEEpromTemp[498] || Byte2 != pEEpromTemp[499])	bParaBad3 = 1;

	//-------参数块--------------------
	if(Crc1 == 0)
	{
		for(i = 0; i< 498; i++)	//全0则报错
		{
			if(pEEpromTemp[i] != 0) break;
		}
		if(i>=498) bParaBad3 = 1; //全0则报错
	}
	//-----------  , 第 2 块 --------------
	if(bParaBad3 && bSecond == 0)	// 第 1 块 不 行
	{
		bParaBad3 = 0;
		bSecond = 1;		// 防第 2 次  入  
		//--------影射特殊 --------读第 2 个 500-------
		EnableEEPROM();
		IE_SPIOut(0x0003);  //读
		IE_SPIOut(((4502>>8) & 0x0ff));	//addr
		IE_SPIOut(((4502>>0) & 0x0ff));
		for(i=0;i<500;i++) //4002---4502  500
		{
			pEEpromTemp[i] = IE_SPIIn();
		}
		DisableEEPROM();
		goto SpecialCheckloop;  // 回 CRC 检测 
	} 

	//-----取参数变量---------------
	if(bParaBad3 ) // 特殊参数 不行 
	{
		GetDefaultSpecialPara(&SpecialPara);  //取默认
		MachineModel = UNINITIALIZE;	// 机 型 未 设 置 
	}
	else  // 有 特殊参数 
	{
		if(ReadSpicalParaFrom(&SpecialPara,pEEpromTemp,TOREADEEPROMTEMP) == 0)//2. EEpromTemp--->SpecialPara  从 pTemp 中  特 殊 参 数 
		{
			GetDefaultSpecialPara(&SpecialPara);  // 取 默 认 
			MachineModel = UNINITIALIZE;	// 机 型 未 设 置 
		}
		else
			m_Para.Machine_model = SpecialPara.Machine_model;
	}
	//-------成-------------------
	SpecialPara_buf = SpecialPara;
	if(bParaBad3 ) return FALSE;	//返回失败 
	return TRUE;		  //返回成功 

}



bool IniEEpromShadow(void)
{
	unsigned int i;
	unsigned int Byte1,Byte2;
	//unsigned int cnt;
	int bParaBad1,bParaBad2,bParaBad3,bParaBad4,bParaBad5,bParaBad6;
	unsigned int Crc1,Crc2;
	//int j;
	//------------8k eeprom 影射-----------
	EnableEEPROM();
	IE_SPIOut(0x0003);  //读
	IE_SPIOut(0x0000);	//addr
	IE_SPIOut(0x0000);
	for(i=0;i<0x2000;i++) //8k
	{
		EEpromBuffer[i] = IE_SPIIn();
	}
	DisableEEPROM();
//------------------------------------	
	//---参数块1--crc 检测----------
	bParaBad1 = bParaBad2 = 0;

	//Crc1 = 0;
	//for(i = 0; i< 1998; i++)
	//{
	//	Crc1 = crc_byte(Crc1,EEpromBuffer[i]);
	//}
	Crc1 = CRC16_calculata_q(&EEpromBuffer[0],1998);	
	Byte1 = (Crc1 >> 8) & 0x0ff;
	Byte2 = (Crc1 >> 0) & 0x0ff;
	if(Byte1 != EEpromBuffer[1998] || Byte2 != EEpromBuffer[1999])	bParaBad1 = 1;
	//---参数块2--crc 检测----------
	//Crc2 = 0;
	//for(i = 2000; i< 3998; i++)
	//{
	//	Crc2 = crc_byte(Crc2,EEpromBuffer[i]);
	//}
	Crc2 = CRC16_calculata_q(&EEpromBuffer[2000],1998);	
	Byte1 = (Crc2 >> 8) & 0x0ff;
	Byte2 = (Crc2 >> 0) & 0x0ff;
	if(Byte1 != EEpromBuffer[3998] || Byte2 != EEpromBuffer[3999]) bParaBad2 = 1;	//

	//-------两参数块纠错--------------------
	if(Crc1 == 0)
	{
		for(i = 0; i< 1998; i++)	//检测是否有 0 
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=1998) bParaBad1 = 1; //全0则报错
	}
	if(Crc2 == 0)
	{
		for(i = 2000; i< 3998; i++)	//检测是否有 0
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=3998) bParaBad2 = 1; //全0则报错
	}

	if(bParaBad1 != bParaBad2) // 交 叉 纠 错  
	{
		unsigned int *p1,*p2;
		if(!bParaBad1) {p1 = &EEpromBuffer[0]; 		p2 = &EEpromBuffer[2000];}
		else		   {p1 = &EEpromBuffer[2000];	p2 = &EEpromBuffer[0];	 }
		for(i = 0; i< 2000; i++)  //使用正确块
		{
			EEpromWriteOrReadChar(&p1[i],&p2[i] ,TOEEPROM); 	// 写 eeprom
		}
		bParaBad1 = bParaBad2 = 0;
	}
	//--------------------特殊参数区域校验-------------------
	//1. 机型设置(只读型参数块) 500
	bParaBad3 = bParaBad4 = 0; //特殊参数块1 

		//Crc1 = 0;
		//for(i = 4002; i< 4500; i++)
		//{
		//	Crc1 = crc_byte(Crc1,EEpromBuffer[i]);
		//}	
		//i = 4002;
		Crc1 = CRC16_calculata_q(&EEpromBuffer[4002],498);	
		Byte1 = (Crc1 >> 8) & 0x0ff;
		Byte2 = (Crc1 >> 0) & 0x0ff;
		if(Byte1 != EEpromBuffer[4500] || Byte2 != EEpromBuffer[4501]) bParaBad3 = 1;	//再读
	//---特殊参数块2--crc 检测-----500-----
		//Crc2 = 0;
		//for(i = 4502; i< 5000; i++)
		//{
		//	Crc2 = crc_byte(Crc2,EEpromBuffer[i]);
		//}	
		Crc2 = CRC16_calculata_q(&EEpromBuffer[4502],498);	
		Byte1 = (Crc2 >> 8) & 0x0ff;
		Byte2 = (Crc2 >> 0) & 0x0ff;
		if(Byte1 != EEpromBuffer[5000] || Byte2 != EEpromBuffer[5001]) bParaBad4 = 1;	//再读

	//-------两特殊参数块纠错--------------------
	if(Crc1 == 0)
	{
		for(i = 4002; i< 4500; i++)	//全0则报错
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=4500) bParaBad3 = 1; //全0则报错
	}
	if(Crc2 == 0)
	{
		for(i = 4502; i< 5000; i++)	//全0则报错
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=5000) bParaBad4 = 1; //全0则报错
	}

	if(bParaBad3 != bParaBad4)
	{
		unsigned int *p1,*p2;
		if(!bParaBad3) {p1 = &EEpromBuffer[4002]; 	p2 = &EEpromBuffer[4502];}
		else		   {p1 = &EEpromBuffer[4502];	p2 = &EEpromBuffer[4002];}
		for(i = 0; i< 500; i++)  //使用正确块
		{
			EEpromWriteOrReadChar(&p1[i],&p2[i] ,TOEEPROM); 	//写eeprom
		}
		bParaBad3 = bParaBad4 = 0;
	}

	//---------------- 故障码的保存----------------------------------------
	//2. 故障码的保存
	//---初始化故障码块起始地址6000--
	bParaBad5 = bParaBad6 = 0;
	//Crc1 = 0; 
	//for(i=6000;i<6004;i++) //crc  首尾指针 的 CRC
	//{
	//	Crc1 = crc_byte(Crc1,EEpromBuffer[i]);
	//}
	Crc1 = CRC16_calculata_q(&EEpromBuffer[6000],4);	
	Byte1 = (Crc1 >> 8) & 0x0ff;
	Byte2 = (Crc1 >> 0) & 0x0ff;
	if(Byte1 != EEpromBuffer[6004] || Byte2 != EEpromBuffer[6005])	//
	{
		bParaBad5 = 1;
	}
	//Crc2 = 0;
	//for(i=6006;i<6010;i++) //crc
	//{
	//	Crc2 = crc_byte(Crc2,EEpromBuffer[i]);
	//}
	Crc2 = CRC16_calculata_q(&EEpromBuffer[6006],4);	
	Byte1 = (Crc2 >> 8) & 0x0ff;
	Byte2 = (Crc2 >> 0) & 0x0ff;
	if(Byte1 != EEpromBuffer[6010] || Byte2 != EEpromBuffer[6011])	//
	{
		bParaBad6 = 1;
	}
	if(Crc1 == 0)
	{
		for(i = 6000; i< 6004; i++)	//全0则报错
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=6004) bParaBad5 = 1; //全0则报错
	}
	if(Crc2 == 0)
	{
		for(i = 6006; i< 6010; i++)	//全0则报错
		{
			if(EEpromBuffer[i] != 0) break;
		}
		if(i>=6010) bParaBad6 = 1; //全0则报错
	}

	if(bParaBad5 != bParaBad6) //使用正确块  , 出错码 
	{
		unsigned int *p1,*p2;
		if(!bParaBad5) {p1 = &EEpromBuffer[6000]; 	p2 = &EEpromBuffer[6006];}
		else		   {p1 = &EEpromBuffer[6006];	p2 = &EEpromBuffer[6000];	 }
		for(i = 0; i< 6; i++)  //使用正确?
		{
			EEpromWriteOrReadChar(&p1[i],&p2[i] ,TOEEPROM); 	//写eeprom
		}
		bParaBad5 = bParaBad6 = 0;
	}
	else //相等(无错或全错)
	{
		if(bParaBad5 == 1 )  // 初始化 故障码区 
		{
			IniErrCodePoint();	//初始化 有	ErrNewPoint = ErrFirstPoint = 6012; //故障码起始地址
			bParaBad5 = bParaBad6 = 0;
		}
		else
		{
			bEEPromShadow = 1;
			EEpromWriteOrReadInt(&ErrNewPoint,&EEpromBuffer[6000] ,TORAM); 	//读入指针
			EEpromWriteOrReadInt(&ErrFirstPoint,&EEpromBuffer[6002] ,TORAM); 	//读入指针
		}
	}
	//不能读, 防写不了 eeprom 
	if(ErrNewPoint != ErrFirstPoint)	ErrReadPoint = ErrNewPoint-1;
	else								ErrReadPoint = ErrNewPoint;
	//-------成-------------------
	bEEPromShadow = 1; 
	if(bParaBad1 || bParaBad2 )  return FALSE; 	//返回失败  bEEPromPara
	else						bEEPromPara = 1; // 有参数 
	return TRUE;		  //返回成功 
}



//------------------added by wuyj--------------------------------------
int EEpromWriteOrReadChar(unsigned int *data,unsigned int *pEEprom,bool bRead)
{
	unsigned int addr;

	*data = *data & 0x00FF;
	addr = pEEprom - EEpromBuffer;
	
	if(bEEPromShadow)	//已影射
	{
		if(*data != *pEEprom) 
		{
			if(bRead) *data = *pEEprom;  // 读出 加速
			else  // 写入 
			{
		    	EEpromWriteOrRead(data,addr,bRead);      //写或读出
				pEEprom[0] = *data;
			}
		}
	}
	else // 未 初 始
	{
    	EEpromWriteOrRead(data,addr,bRead);      //写或读出
		pEEprom[0] = *data;
	}
	return 1;
}

int EEpromWriteOrReadChar_Temp(unsigned int *data,unsigned int *pEEprom,bool bRead)
{
	if(bRead) *data = *pEEprom;  //读
	else	  *pEEprom = *data;	 //写
	return 1;
}

int  EEpromWriteOrReadInt_Temp(unsigned int *data,unsigned int *pEEprom,bool bRead)
{
	unsigned int  Byte1,Byte2,tmp;

	if(bRead)
	{
		Byte1 = pEEprom[0];
		Byte2 = pEEprom[1];
		tmp = Byte1;
		tmp <<= 8;
		tmp |= Byte2;
		*data = tmp;
	}
	else
	{
		Byte1=(*data>>8)&0x00ff; 
		Byte2= *data&0x00ff;
		pEEprom[0] = Byte1;	//save to eepromshadow
		pEEprom[1] = Byte2;
	}
	return 2;	//return 2bytes
}
//存浮点
int EEpromWriteOrReadFloat_Temp( float *data1,unsigned int *pEEprom,bool bRead)
{
	unsigned int  Byte1,Byte2,Byte3,Byte4;
	unsigned long tmp;
	unsigned long *data;
	
	data = (unsigned long*)data1;
	if(bRead)
	{
		Byte1 = pEEprom[0];
		Byte2 = pEEprom[1];
		Byte3 = pEEprom[2];
		Byte4 = pEEprom[3];
		tmp = Byte1;
		tmp <<= 8;
		tmp |= Byte2;
		tmp <<= 8;
		tmp |= Byte3;
		tmp <<= 8;
		tmp |= Byte4;
		*data = tmp;
	}
	else
	{
		Byte1=(*data>>24) & 0x00ff;  
		Byte2=(*data>>16) & 0x00ff; 
		Byte3=(*data>>8) & 0x00ff; 
		Byte4=*data & 0x00ff;
		pEEprom[0] = Byte1;	//save to eepromshadow
		pEEprom[1] = Byte2;
		pEEprom[2] = Byte3;
		pEEprom[3] = Byte4;
	}
	return 4; //return 4bytes
}



int  EEpromWriteOrReadInt(unsigned int *data,unsigned int *pEEprom,bool bRead)
{
	unsigned int  Byte1,Byte2,tmp;
	unsigned int addr;

	addr = pEEprom - EEpromBuffer;
	Byte1=(*data>>8)&0x00ff; 
	Byte2= *data&0x00ff;
	
	if(bEEPromShadow)	//
    {
		if(bRead)
		{
			Byte1 = pEEprom[0];
			Byte2 = pEEprom[1];
		}
		else
		{
	    	if(Byte1 != pEEprom[0]) EEpromWriteOrRead(&Byte1,addr,bRead);      
	    	if(Byte2 != pEEprom[1]) EEpromWriteOrRead(&Byte2,addr+1,bRead);
			pEEprom[0] = Byte1;	//save to eepromshadow
			pEEprom[1] = Byte2;
		}
	}
	else //未初始化   向  EEprom 读 或 写
	{
    	EEpromWriteOrRead(&Byte1,addr,bRead); //
    	EEpromWriteOrRead(&Byte2,addr+1,bRead);
		pEEprom[0] = Byte1;	//save to eepromshadow
		pEEprom[1] = Byte2;
	}
	if(bRead)	//
	{
		tmp = Byte1;
		tmp <<= 8;
		tmp |= Byte2;
		*data = tmp;
	}
	return 2;	//return 2bytes
}

//
int EEpromWriteOrReadFloat( float *data1,unsigned int *pEEprom,bool bRead)
{
	unsigned int  Byte1,Byte2,Byte3,Byte4;
	unsigned long tmp;
	unsigned int addr;

	unsigned long *data;
	
	data = (unsigned long*)data1;
	
	addr = pEEprom - EEpromBuffer;
	Byte1=(*data>>24) & 0x00ff;  
	Byte2=(*data>>16) & 0x00ff; 
	Byte3=(*data>>8) & 0x00ff; 
	Byte4=*data & 0x00ff;

	if(bEEPromShadow)	//已影?
	{
		if(bRead)
		{
			Byte1 = pEEprom[0];
			Byte2 = pEEprom[1];
			Byte3 = pEEprom[2];
			Byte4 = pEEprom[3];
		}
		else
		{
		    if(Byte1 != pEEprom[0]) EEpromWriteOrRead(&Byte1,addr,bRead);      
		    if(Byte2 != pEEprom[1]) EEpromWriteOrRead(&Byte2,addr+1,bRead);  
		    if(Byte3 != pEEprom[2]) EEpromWriteOrRead(&Byte3,addr+2,bRead);  
		    if(Byte4 != pEEprom[3]) EEpromWriteOrRead(&Byte4,addr+3,bRead);
			pEEprom[0] = Byte1;	//save to eepromshadow
			pEEprom[1] = Byte2;
			pEEprom[2] = Byte3;
			pEEprom[3] = Byte4;
		}
	}
	else	//未初始化
	{
	    EEpromWriteOrRead(&Byte1,addr,bRead);      
	    EEpromWriteOrRead(&Byte2,addr+1,bRead);  
	    EEpromWriteOrRead(&Byte3,addr+2,bRead);  
	    EEpromWriteOrRead(&Byte4,addr+3,bRead);
		pEEprom[0] = Byte1;	//save to eepromshadow
		pEEprom[1] = Byte2;
		pEEprom[2] = Byte3;
		pEEprom[3] = Byte4;
	}

	if(bRead)	//合并
	{
		tmp = Byte1;
		tmp <<= 8;
		tmp |= Byte2;
		tmp <<= 8;
		tmp |= Byte3;
		tmp <<= 8;
		tmp |= Byte4;
		*data = tmp;
	}
	return 4; //return 4bytes
}

//返回长度
//取 AcicII 16 HEX 的数值
int GetAsicIIValue(char * buf,unsigned long * pvalue ) //取 AcicII 16 HEX
{
	int i;
	unsigned int temp2,temp0;

	i = 0;
	*pvalue = 0;
	if(buf[0] == ',') i++;
	while(buf[i] != ',')
	{
		temp2 = buf[i]; i++;
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		*pvalue <<= 4;
		*pvalue += temp0;
		if(i >= 9) break;
	}
	return i;
}

//取 AcicII HEX 的数值
int GetAsicIICharValue(char * buf, char * pvalue ) //取 AcicII HEX 的数
{
	int i;
	unsigned int temp2,temp0,val = 0;

	i = 0;
	*pvalue = 0;
	if(buf[0] == ',') i++;
	while(buf[i] != ',')  // HEX  无符号 符。 所以最多 3位。负数 采用 >128 表示
	{
		if(buf[i] == 0 ) break; // 字符尾
		temp2 = buf[i++];
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		val <<= 4;
		val += temp0;
		if(i >= 4) break;
	}
	*pvalue = val;
	return i;
}

int GetAsicIICompValue(char * buf, char * px,char *py, int *errorx ) //取 AcicII HEX 的数 补偿值 X,Y, 出错码在 errorx 中
{
	int i;
	unsigned int temp2,temp0,val;

	//-----------------------------------------
	*errorx = 0;
	i = 0;
	//---------------COMX -----------------
	//ESTOP0;
	val = 0;
	if(buf[0] == ',' || buf[0] == ';') i++;
	while((buf[i] != ',') && (buf[i] != ';'))  // HEX  无符号 符。 所以最多 4位。
	{
		if(buf[i] == 0 ) break; // 字符尾
		temp2 = buf[i++];
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		val <<= 4;
		val += temp0;
	}
	if(buf[i] != ',')  { ESTOP0; printf("GALVO_COMMA_ERR "); *errorx = GALVOFORMATECOMMAERR; return i; } // GALVOFORMATESIMCOLONERR
	*px = val;
	//---------------COMY--------------------
	val = 0;
	if(buf[i] == ',' || buf[i] == ';') i++;
	while((buf[i] != ',') && (buf[i] != ';'))  // HEX  无符号 符。 所以最多 4位。
	{
		if(buf[i] == 0 ) break; // 字符尾
		temp2 = buf[i++];
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		val <<= 4;
		val += temp0;
	}
	if(buf[i] != ';')  { ESTOP0; printf("GALVO_SIMCOLON_ERR "); *errorx = GALVOFORMATESIMCOLONERR; return i; } // GALVOFORMATESIMCOLONERR
	*py = val;

	return i;
}

int GetAsicIICompZValue(char * buf, char * pz, int *errorx ) //取 AcicII HEX 的数 补偿值 Z, 出错码在 errorx 中
{
	int i;
	unsigned int temp2,temp0,val;

	//-----------------------------------------
	*errorx = 0;
	i = 0;
	//---------------COMZ -----------------
	val = 0;
	if(buf[0] == ',' || buf[0] == ';') i++;
	while((buf[i] != ',') && (buf[i] != ';'))  // HEX  无符号 符。 所以最多 4位。
	{
		if(buf[i] == 0 ) break; // 字符尾
		temp2 = buf[i++];
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		val <<= 4;
		val += temp0;
	}
	if(buf[i] != ';')  { ESTOP0; printf("GALVO_Z_COMMA_ERR "); *errorx = GALVOFORMATESIMCOLONERR; return i; } // GALVOFORMATESIMCOLONERR
	*pz = val;

	return i;
}

int GetAsicIIFlyCutValue(char * buf, char * pz, int *errorx ) //取 AcicII HEX 的数 补偿值 Z, 出错码在 errorx 中
{
	int i;
	unsigned int temp2,temp0,val;

	//-----------------------------------------
	*errorx = 0;
	i = 0;
	//---------------FlyCut -----------------
	val = 0;
	if(buf[0] == ',' || buf[0] == ';') i++;
	while((buf[i] != ',') && (buf[i] != ';'))  // HEX  无符号 符。 所以最多 4位。
	{
		if(buf[i] == 0 ) break; // 字符尾
		temp2 = buf[i++];
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		val <<= 4;
		val += temp0;
	}
	if(buf[0] != ',' && buf[i] != ';'  )  { ESTOP0; printf("FlyCutPara_ERR "); *errorx = FLYCUTPARAERROR; return i; } // FLYCUTPARAERROR
	*pz = val;

	return i;
}


//生成 AcicII 16 字符串
int  GetAsicIIStr(char *tmpc,float oper)
{
	char cc;
	int i;
	int bao;
	unsigned long opera;
	unsigned long *p1;
	
	p1 = (unsigned long *)(&oper);
	opera = *p1;
	bao = 0;
	i = 0;
	cc = ((opera>>28) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>24) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>20) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>16) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>12) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>8) & 0x0F);	//高4位
	if(bao || (cc != 0))
	{
		bao = 1;
		if(cc > 9)	cc += '7';
		else		cc += '0';
		tmpc[i++] = cc;
	}
	cc = ((opera>>4) & 0x0F);	//高4位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	tmpc[i++] = cc;
	cc = ((opera>>0) & 0x0F);	//高4位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	tmpc[i++] = cc;
	tmpc[i++] = ',';
	return i;
}

//------------------------------------------------------------------
//只用于 序号, 机器名称 的读取
int StrDrag(unsigned int *pCutval,unsigned int *pPara,bool bRead,int len)
{
	int i;
	char *buf = (char *)pPara;

	if(!bRead)  //写向参数发送区 to buff
	{
		for(i = 0;i< len; i++)
		{
			buf[i] = pCutval[i];
		}
	}
	else	//读到 区 from buff
	{
		for(i = 0;i< len; i++)
		{
			pCutval[i] = buf[i];
		}
	}
	return i;
}

//仅发送参数用,先高，后低
//Cuttervalut <---> ParaBuffer,ParaSendBuffer
int CharDrag(unsigned int *pCutval,unsigned int *pPara,bool bRead)
{
	char *buf = (char *)pPara;
	int  i;
	unsigned long value;
	long oper;
	float *pf = (float *)&oper;  //传送long 结构


	if(!bRead)  //写向参数发送区 to buff
	{
		
		oper = (*pCutval & 0x0FF);
		i = GetAsicIIStr(buf, *pf);  //传送结构,返回长度
	}
	else	//读到 区 from buff
	{
		i = GetAsicIIValue(buf,&value); //返回长度
		*pCutval = (value & 0x0FF) ;	
	}
	return i;
}
// 数据交换
int IntDrag(unsigned int *pCutval,unsigned int *pPara,bool bRead)
{
	char *buf = (char *)pPara;
	int  i;
	unsigned long value;
	//float opera;
	long oper;
	float *pf = (float *)&oper;  //传送long 结构


	if(!bRead)  //写向参数发送区 to buff
	{
		oper = (*pCutval & 0x0FFFF);
		i = GetAsicIIStr(buf, *pf);  //
	}
	else	//读到  from buff
	{
		i = GetAsicIIValue(buf,&value); //返回长度
		*pCutval = (value & 0x0FFFF) ;	
	}
	return i;
}

int FloatDrag(float *pCutval,unsigned int *pPara,bool bRead)
{
	char *buf = (char *)pPara;
	int  i;
	unsigned long value;
	float *pf;

	if(!bRead)  //写向参数发送区 to buff
	{
		i = GetAsicIIStr(buf, *pCutval);  //返回长度
	}
	else	//读到  区 from buff
	{
		i = GetAsicIIValue(buf,&value); //返回长度
		pf = (float *)(&value);  //
		*pCutval = *pf;	
	}
	return i;
}


//----------------------------------------------------------
//实现 pCutterValue <---> ParaSendBuffer,ParaBuffer,EEpromBuffer数据转移
//no 为实时而加的
unsigned int ParaDataDrage_Base(int no,BCutterParaInfo *pCutterValue,unsigned int *pData,bool b2CutVal)
{
	int len,i,j;
	//unsigned int Crc,b1,b2;
	//float tmp;
	BCutterParaInfo *pSource = pCutterValue;
	unsigned int *p = pData;
	DataParaExchangeInt Fun1;
	DataParaExchangeInt Fun2;
	DataParaExchangeFloat Fun4;


	if( (p - EEpromBuffer) > 0 &&  (p - &EEpromBuffer[EEPROMSHADOWSIZE]) <0)	//对EEprom操作
	{
		Fun1 = EEpromWriteOrReadChar;
		Fun2 = EEpromWriteOrReadInt;
		Fun4 = EEpromWriteOrReadFloat;
	}
	else
	{
		Fun1 = CharDrag;
		Fun2 = IntDrag;
		Fun4 = FloatDrag;
	}
	//if(no == 1)	//第一
	switch(no)
	{
	case 1:  // 80bytes
		//-------------------将 pSource 与其它内存参数块转换---------------------
		p += Fun1((unsigned int*)&pSource->PenNo.paravalue.inttype,p,b2CutVal);	// 笔 的  sp 			 
		p += Fun1((unsigned int*)&pSource->PenNo.range.inttype,p,b2CutVal);	 // 无用 				 
	  	p += Fun4(&pSource->Mach_Org.xvalue.paravalue.floattype,p,b2CutVal); 		  //
	    p += Fun4(&pSource->Mach_Org.yvalue.paravalue.floattype,p,b2CutVal); 		  //转换
	  	p += Fun4(&pSource->XY_Factor.xvalue.paravalue.floattype ,p,b2CutVal); 											 
	  	p += Fun4(&pSource->XY_Factor.xvalue.range.floattype,p,b2CutVal); 												   
	  	p += Fun4(&pSource->vert_duijiao_L_W.xvalue.paravalue.floattype ,p,b2CutVal); // 未用 实测对角角											 
	  	p += Fun4(&pSource->vert_duijiao_L_W.xvalue.range.floattype ,p,b2CutVal); 		//PPT3 X 预定长度											 
	  	p += Fun4(&pSource->vert_duijiao_L_W.yvalue.paravalue.floattype ,p,b2CutVal); 	// 精度  									 
	  	p += Fun4(&pSource->vert_duijiao_L_W.yvalue.range.floattype ,p,b2CutVal); 		//PPT3 Y 预定宽度										 
	  	p += Fun2((unsigned int*)&pSource->verticalerror.paravalue.inttype,p,b2CutVal); //圆补偿角 		 
	  	p += Fun4(&pSource->MachineLen.paravalue.floattype,p,b2CutVal); 											 
	  	p += Fun4(&pSource->MachineWidth.paravalue.floattype,p,b2CutVal); 											 
	  	p += Fun4(&pSource->PenOffsetXY.xvalue.paravalue.floattype ,p,b2CutVal); 											 
	 	p += Fun4(&pSource->PenOffsetXY.yvalue.paravalue.floattype ,p,b2CutVal); 											 
	  	p += Fun2((unsigned int*)&pSource->PenDownT.paravalue.inttype,p,b2CutVal);				 
	  	p += Fun4(&pSource->RedLightOffsetXY.xvalue.paravalue.floattype ,p,b2CutVal); 											 
	  	p += Fun4(&pSource->RedLightOffsetXY.yvalue.paravalue.floattype ,p,b2CutVal); 											 
	  	p += Fun4(&pSource->Zrotates.paravalue.floattype ,p,b2CutVal);  //一旋周长微调值 											 
	 	p += Fun4(&pSource->FlatUpDownSet.paravalue.floattype ,p,b2CutVal);//平刀交叉量 											 
	  	p += Fun1((unsigned int*)&pSource->bENVMODE,p,b2CutVal); //V型刀眼开关
	  	p += Fun1((unsigned int *)&pSource->Blade_number,p,b2CutVal); //无用							 
		//圆弧补偿角 3? 新哟码
	   	p += Fun2((unsigned int*)&pSource->ArcAgle	 ,p,b2CutVal); 	//抬刀后等待时间,unit:ms										 
	   	p += Fun4(&pSource->RotateVel	 ,p,b2CutVal); 			//最大转刀速度,unit:pps/s										 
		p += Fun2((unsigned int*)&pSource->SocketCNT, p,b2CutVal);	//实际用刀座数
		break;
	case 2:	// 60 bytes
		//新加
	  	p += Fun4(&pSource->TransVel 	,p,b2CutVal); 	//送料速度 单位：units: mm/s										 
		p += Fun4(&pSource->MinLineVel 	,p,b2CutVal); 	//起跳速度速度 units: mm/s
		p += Fun4(&pSource->Cutting_Vel ,p,b2CutVal); 	//切割速度 VS  单位：mm/s
		p += Fun4(&pSource->UnCutting_Vel ,p,b2CutVal); //空走速度	VS 单位簃m/s
		p += Fun4(&pSource->Start_Vel 	,p,b2CutVal); 	// 未用. 保存与读取,  抬刀速度	ZS 单位：mm/s
		p += Fun4(&pSource->End_Vel ,p,b2CutVal); 	// 未用	保存与读取, ZS 单位：mm/s
		p += Fun4(&pSource->Cutting_acc ,p,b2CutVal); 	//切割速?AS 单位：m/ss
		p += Fun4(&pSource->Empting_acc ,p,b2CutVal); 	//空走加速度(或铀俣?	单位：mm/ss
		p += Fun4(&pSource->racc 	,p,b2CutVal); 	//向心加速度 units: mm/ss
		p += Fun4(&pSource->racc1 ,p,b2CutVal); 	//加速度 units: mm/ss

		p += Fun4(&pSource->MaterialDepth	,p,b2CutVal); //>=0; 材料厚度(刀进到材料内的深度), 0.01mm
		p += Fun4(&pSource->JianShuBianjie	,p,b2CutVal); //>=0; 减速度边界 单位：0.01mm
		p += Fun4(&pSource->GaoDu			,p,b2CutVal); //>=30 第一次落刀时落刀深度    单?0.01mm 
		p += Fun4(&pSource->TransLen		,p,b2CutVal);	// 送料长度			units: mm
		p += Fun4(&pSource->TransT			,p,b2CutVal);	//继续再压料时间 units: ms
		break;
	case 3:	//88 bytes //刀座
	  	//----------up Total 172 bytes-----------------------		 						 
	    for(i=0;i<SOCKET_TOTAL_NUM;i++)// Save 19*4 = 76bytes   164 bytes  SOCKET INFO 刀座信息 
	    {	
	  	  	p += Fun4(&pSource->Socket_Info[i].BladeSocketOffsetX ,p,b2CutVal); 										 
	  	  	p += Fun4(&pSource->Socket_Info[i].BladeSocketOffsetY ,p,b2CutVal); 										 
	  	  	p += Fun4(&pSource->Socket_Info[i].BladeSocketAngle   ,p,b2CutVal); 										 
	  		p += Fun4(&pSource->Socket_Info[i].Revised,p,b2CutVal);  // headmodel , not used, 机头型号, 不用 	 
	  		p += Fun1((unsigned int*)&pSource->Socket_Info[i].BladeIndex[0],p,b2CutVal); 		  //刀座的刀具
			//追加1个索引号,实现同刀不同深度的保存
	  		p += Fun1((unsigned int*)&pSource->Socket_Info[i].BladeIndex[1],p,b2CutVal); 		  //刀座的刀具号，			
			p += Fun1((unsigned int*)&pSource->Socket_Info[i].CtrModel,		p,b2CutVal); 	// 机  型决定 io or motor
	    }
		//视频偏移?(新加) 
		p += Fun4(&pSource->CameraOffsetXY.xvalue.paravalue.floattype ,p,b2CutVal);		//轴的距离,  0.01mm
		p += Fun4(&pSource->CameraOffsetXY.yvalue.paravalue.floattype ,p,b2CutVal);		//轴的距离,  0.01mm
		p += Fun4(&pSource->CameraHigh.xvalue.paravalue.floattype     ,p,b2CutVal);		//轴的距?  0.01mm
		break;
	//--------------------------------------------------
	case 9:	//64bytes  //刀具新参数 , pre_cut, post_cut , 读数号 9 
	  	for(i=0;i<BLADE_TOTAL_NUM;i++)  //ParaDataDrage_Base save or read.  64bytes   BLADE INFO
	  	{ 
			p += Fun4(&pSource->Blade_Info[i].Pre_cut ,  p,b2CutVal);
			p += Fun4(&pSource->Blade_Info[i].Post_cut ,  p,b2CutVal);
	  	}
		break;
	case 10: 	//70bytes 
		for(i=0; i< EXPANDSIZE; i++)
		{
	  		p += Fun1(&pSource->ExpandPara[i],p,b2CutVal); 		  //70 bytes expand parameters
		}
		break;
	case 11:	//70bytes  // 11 
		j = EXPANDSIZE;
		for(i=0; i< EXPANDSIZE; i++,j++)
		{
	  		p += Fun1(&pSource->ExpandPara[j],p,b2CutVal); 		  //70 bytes expand parameters
		}
		break;
	case 12: // 70bytes
		j = 2*EXPANDSIZE;
		for(i=0; i< EXPANDSIZE; i++,j++)
		{
	  		p += Fun1(&pSource->ExpandPara[j],p,b2CutVal); 		  //70 bytes expand parameters
		}
		break;
   default:  // 13 //70bytes
		j = 3*EXPANDSIZE;
		for(i=0; i< EXPANDSIZE; i++,j++)
		{
	  		p += Fun1(&pSource->ExpandPara[j],p,b2CutVal); 		  //70 bytes expand parameters
		}
		break;
	}
	len = p - pData;  //返回长度

	return len;
}

unsigned int ParaDataDrage_Blade(int BladeNo,BCutterParaInfo *pCutterValue,unsigned int *pData,bool b2CutVal)
{
	int len;
	BCutterParaInfo *pSource = pCutterValue;
	unsigned int *p = pData;
	DataParaExchangeInt Fun1;
	DataParaExchangeFloat Fun4;
	int i = BladeNo;


	if( (p - EEpromBuffer) > 0 &&  (p - &EEpromBuffer[EEPROMSHADOWSIZE]) <0)	//对EEprom操作
	{
		Fun1 = EEpromWriteOrReadChar;
		//Fun2 = EEpromWriteOrReadInt;
		Fun4 = EEpromWriteOrReadFloat;
	}
	else
	{
		Fun1 = CharDrag;
		//Fun2 = IntDrag;
		Fun4 = FloatDrag;
	}
	
  	if(i<BLADE_TOTAL_NUM)  //ParaDataDrage_Blade save or read. 67*8 = 536 bytes BLADE INFO
  	{ 
  		p += Fun1((unsigned int *)&pSource->Blade_Info[i].SP_number,p,b2CutVal);				 
  	  	p += Fun4(&pSource->Blade_Info[i].downDeep2 ,p,b2CutVal); 	//0.01mm 改为 落刀深度补偿2
   		p += Fun4(&pSource->Blade_Info[i].BladeAngle ,p,b2CutVal); 											 
  	  	p += Fun4(&pSource->Blade_Info[i].UpSet ,p,b2CutVal); 											 
  	  	p += Fun4(&pSource->Blade_Info[i].DownSet ,p,b2CutVal); 											 
  	  	p += Fun4(&pSource->Blade_Info[i].UpAngle ,p,b2CutVal); 											 
  	  	p += Fun4(&pSource->Blade_Info[i].CenterOffset ,p,b2CutVal); 	 //, 未用										 
		//新加
  		p += Fun1((unsigned int *)&pSource->Blade_Info[i].BladeNum,p,b2CutVal);	//刀具号(具体型号,对cutter.h中的刀具表)			 
  	  	p += Fun4(&pSource->Blade_Info[i].vel 		   ,p,b2CutVal); 	//X,Y运动速度 单位:pps/s								 
  	  	p += Fun4(&pSource->Blade_Info[i].PenDown_vel  ,p,b2CutVal); 	//涞顿?ノ?pps/s,第2级								 
  	  	p += Fun4(&pSource->Blade_Info[i].PenUp_vel    ,p,b2CutVal); 	//抬刀速度 单位:pps/s								 
  	  	p += Fun4(&pSource->Blade_Info[i].MotionAcc    ,p,b2CutVal); 	//运动铀俣?单位:pps/s								 
  	  	p += Fun4(&pSource->Blade_Info[i].PenDownAcc   ,p,b2CutVal); 	//落刀加速度  ノ?pps/s								 
  	  	p += Fun4(&pSource->Blade_Info[i].PenDownDepth ,p,b2CutVal); 	//最大落刀深度 单位:0.01mm								 

  	  	p += Fun4(&pSource->Blade_Info[i].BeforeDownTime ,p,b2CutVal); 	//落刀前等待时间,unit:ms										 
  	  	p += Fun4(&pSource->Blade_Info[i].BeforeUpTime	 ,p,b2CutVal); 	//抬刀前等待时间,unit:ms										 
  	  	p += Fun4(&pSource->Blade_Info[i].AfterDownTime	 ,p,b2CutVal); 	//落逗等待时间,unit:ms										 
  	  	p += Fun4(&pSource->Blade_Info[i].AfterUpTime	 ,p,b2CutVal); 	//抬刀后等待时间,unit:ms		
  		p += Fun1((unsigned int *)&pSource->Blade_Info[i].bDir	,p,b2CutVal);	//是需要转刀								 
  	}

	//--------------------------------------------------
    
	len = p - pData;  //返回长度


	return len;

}

//-------------笔pwm,笔压参数-的读写--------------------------
unsigned int ParaDataDrage_Penpressure(int penno,BCutterParaInfo *pCutterValue,unsigned int *pData,bool b2CutVal)
{
	int len;
	BCutterParaInfo *pSource = pCutterValue;
	unsigned int *p = pData;
	DataParaExchangeInt Fun1;
	//DataParaExchangeFloat Fun4;
	int i;


	if( (p - EEpromBuffer) > 0 &&  (p - &EEpromBuffer[EEPROMSHADOWSIZE]) <0)	//对EEprom操作
	{
		Fun1 = EEpromWriteOrReadChar;
		//Fun2 = EEpromWriteOrReadInt;
		//Fun4 = EEpromWriteOrReadFloat;
	}
	else
	{
		Fun1 = CharDrag;
		//Fun2 = IntDrag;
		//Fun4 = FloatDrag;
	}
	if(penno > 5)   penno = 5;
	if(penno < 1)	penno = 1;
	if(penno == 5) //所有笔压
	{
		for(i=0;i<4;i++)  // 5*4 = 20bytes
		{
	  		p += Fun1((unsigned int *)&pSource->penpressure[i].bPWM				,p,b2CutVal);	//是否是PWM方式
	  		p += Fun1((unsigned int *)&pSource->penpressure[i].HLevelTime		,p,b2CutVal);	//高电平时间
	  		p += Fun1((unsigned int *)&pSource->penpressure[i].FaillingPressure	,p,b2CutVal);	//高电平脉宽
	  		p += Fun1((unsigned int *)&pSource->penpressure[i].NormalPressure	,p,b2CutVal);	//保持电平脉宽
		}
	}
	else	//单支笔压
	{
		i = penno-1;
  		p += Fun1((unsigned int *)&pSource->penpressure[i].bPWM				,p,b2CutVal);	//是否是PWM方式
  		p += Fun1((unsigned int *)&pSource->penpressure[i].HLevelTime		,p,b2CutVal);	//高电平时间
  		p += Fun1((unsigned int *)&pSource->penpressure[i].FaillingPressure	,p,b2CutVal);	//高电平脉宽
  		p += Fun1((unsigned int *)&pSource->penpressure[i].NormalPressure	,p,b2CutVal);	//保持电平脉宽

	}
	//--------------------------------------------------
    
	len = p - pData;  //返 


	return len;

}


//实现pCutterValue <---> pData; 即 CutterValue_fix<--> ParaSendBuffer,ParaBuffer,EEpromBuffer数据转移
unsigned int ParaDataDrage(BCutterParaInfo *pCutterValue,unsigned int *pData,bool b2CutVal)
{ // 1128 bytes
	int len,i;
	unsigned int *p = pData;
	//--------基本参数----------362bytes---------------------------------
	p += ParaDataDrage_Base(1,pCutterValue,p,b2CutVal);	//80bytes 基本参数1
	p += ParaDataDrage_Base(2,pCutterValue,p,b2CutVal);	//60bytes 基本参数2
	p += ParaDataDrage_Base(3,pCutterValue,p,b2CutVal);	//88bytes 基本参数3
	p += ParaDataDrage_Base(9,pCutterValue,p,b2CutVal);	//64bytes 基本参数9 , pre_cut , post_cut
	p += ParaDataDrage_Base(10,pCutterValue,p,b2CutVal); //70bytes 基本参数 扩展
  	//--------------up total 536---------------------------------
  	for(i=0;i<BLADE_TOTAL_NUM;i++) // 调用 Base 及 Blade save or read, 67bytes*8 = 536bytes //1224bytes BLADE INFO
  	{ 
		p += ParaDataDrage_Blade(i,pCutterValue,p,b2CutVal);	//刀具参数
  	}
	//-------------笔pwm,笔压参数---5*4bytes = 20bytes------------------------
	p += ParaDataDrage_Penpressure(5,pCutterValue,p,b2CutVal);	//5---all penpressure

	//-----------------------扩展参数--210 bytes -------------------------
	p += ParaDataDrage_Base(11,pCutterValue,p,b2CutVal);	//70bytes 基本参数 扩展
	p += ParaDataDrage_Base(12,pCutterValue,p,b2CutVal);	//70bytes 基本参数 扩展
	p += ParaDataDrage_Base(13,pCutterValue,p,b2CutVal);	//70bytes 基本参数 扩展
    
	len = p - pData;  //返回长度
    
	// total 362+536+20+210 = 1128

	return len;
}
//-------------------------------------
void ClearParaFlag(void)  // 清除 参数区 首的 5AA5
{
	DataParaExchangeInt Fun1 = EEpromWriteOrReadChar;
	unsigned int *p = &EEpromBuffer[0];	// pData;
	int i;
	//--------------------------------------
	U16 data[2];
	data[0] = 0;
	data[1] = 0;
	for(i=0;i<2;i++)
	{
		p += Fun1(&data[i],p,TOEEPROM); 		  	//写入或读出 
	}
	p = &EEpromBuffer[2000];
	for(i=0;i<2;i++)
	{
		p += Fun1(&data[i],p,TOEEPROM); 		  	//写入或读出 
	}
}
void SaveMillTypeToEEprom(int milno,int lenmm)	// 保存 
{
	U16 data[8];
	// 清 默认参数标志 , 导致重写默认参数 
	data[0] = milno;
	data[1] = lenmm;  
	data[2] = 0;
	data[3] = 0;  // 存贮次数 清 0 , 会 导 致 重 新 保 存 默 认 参 数 
	data[4] = 0;  // 存贮次数 清 0 , 会 导 致 重 新 保 存 默 认 参 数 
	data[5] = 0;
	data[6] = 0;
	data[7] = 0x5A;
	//----------  本次 以  10 为 起 点 
	ExternalDataRead_Write(139,data, TOEEPROM); // 写入 到 i=139 指定的 块中, 每块 8 个 才对
}

U16 ReadMillTypeFromEEprom()	// 读铣刀型号  
{
	U16 data[8];
	// 清 默认参数标志 , 导致重写默认参数 
	data[0] = 0;
	data[1] = 0;  
	data[2] = 0;
	data[3] = 0;  // 存贮次数 清 0 , 会 导 致 重 新 保 存 默 认 参 数 
	data[4] = 0;  // 存问?清 0 , 会 导 致 重 新 保 存 默 认 参 数 
	data[5] = 0;
	data[6] = 0;
	data[7] = 0;
	//----------  本次 以  10 为 起 点 
	ExternalDataRead_Write(139,data, TORAM); // 写入 到 i=139 指定的 块中, 每块 8 个 才对
	//if(data[7] != 0x5A) return 0;
	return (data[0]&0x0F); // 取低 4 位 

}


void ClearAllPara(void)  // 不 清 特 殊 参 数,  重 设 机 型 时 需 清 除 所 有 参 数  
{
	U16 data[8];
	// 清 默认参数标志 , 导致重写默认参数 
	data[0] = 0;
	data[1] = 0;  
	data[2] = 0;
	data[3] = 0;  // 存贮次数 ?0 , ?导 致 重 新 ?存 默 认 参 数 
	data[4] = 0;  // 存贮次数 清 0 , 会 导 致 重 新 保 存 默 认 参 数 
	data[5] = 0;
	data[6] = 0;
	data[7] = 0;
	//---------- ,  以  10 为 起 点 
	if(IsSavedDefaultPara())	// 有默认参数 
	{
		if(GetParaSaveNum(0) > 15) data[4] = 10; // 以 10 ?自 动 保 存 参 数 的 起 点  
	}
	ExternalDataRead_Write(138,data, TOEEPROM); // 写入 到 i=138 指定的 块中, 每块 8 个 才对

	//----- 刀 座 最 大 落 刀 深 度 -------------
	data[6] = 11;
	data[7] = 11;
	ExternalDataRead_Write(101,data, TOEEPROM); // 写入 到 i=101 指定的 块中, 每块 8 个 才对

	//----- 清除 参数区 首的 5AA5, 导致写参数 ---
	ClearParaFlag();
	
	

}
//-------------------------------------
void NormalParaNumInc()
{
	U16 data[8];
	U16 cnt;
	ExternalDataRead_Write(138,data, TORAM); //初始化 datacrc 读入 138 ??datacrc 中 
	//  138 区块 保存 crc 与 有默认参志
	if(0x5a != data[0]) return;  // 无 数 则 返 回  
	cnt = data[3];
	cnt <<= 8;
	cnt |= (data[4] & 0x0FF);  // 16 位 数 
	cnt++;
	if(!cnt)	cnt = 19;	// 若 已 到 最 大 值, 则  从 19 开始 , 
	data[3] = ((cnt>>8) & 0x0FF);
	data[4] = ((cnt>>0) & 0x0FF);
	ExternalDataRead_Write(138,data, TOEEPROM); // 写入 到 i=138 指定的 块中, 每块 8 ?才对
}

unsigned int GetParaSaveNum(int bDefaultPara)  // 取参数保存次数 
{
	U16 data[8];
	U16 cnt,cnt1;
	ExternalDataRead_Write(138,data, TORAM); //初始化 datacrc 读入 138 块 到 datacrc 中 
	// 在 138 区块 保存 crc 与 有默认参数?
	if(0x5a != data[0]) return 0;  // 无 数 则 返 回  
	cnt1 = data[2];	// 默认参数 次数 
	cnt = data[3];
	cnt <<= 8;
	cnt |= (data[4] & 0x0FF);
	if(bDefaultPara) return cnt1;
	else			 return cnt;
}

//------ 计算 默认参数 crc ---------
unsigned int  GetDefaultParaCrc(void)
{		
	unsigned int Crc;
	unsigned int *pS;
	//unsigned int *pAddr;	
	int j;			
	unsigned int datacrc[8];

	pS = &EEpromBuffer[1140];
	//Crc = 0;		// 第 3 参数块用 
	//for(i=0;i<858;i++) // j=858 为 已存入的个数
	//{
	//	Crc = crc_byte(Crc,pS[i]);   // 数 据(1140~1198)的 crc , 参数块 3 用 
	//}
	Crc = CRC16_calculata_q(&pS[0],858);
	for(j=102;j<138;j++) // 36 单元 
	{
		ExternalDataRead_Write(j,datacrc, TORAM); // 读入 138 块 到 datacrc 中 
		//Crc = CRC16_calculata_q(datacrc,8); // 不能用, 因为 crc 需做下一次计算的起点 
		Crc = crc_byte(Crc,datacrc[0]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[1]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[2]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[3]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[4]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[5]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[6]);   // 参数块 3 用 
		Crc = crc_byte(Crc,datacrc[7]);   // 参数块 3 用 
	}
	return Crc;
}

//----- 检测是否有默认数据 -----------------
int IsSavedDefaultPara(void)
{
	unsigned int datacrc[8];
	ExternalDataRead_Write(138,datacrc, TORAM); //  138 块 到 datacrc 中 
	if(datacrc[0] != 0x5a)	return FALSE;	// 无数据
	if(datacrc[1] != 0x0a5) return FALSE;	// 无数据 
	return TRUE;
}
// --- 取 CRC 值 --------------------------
unsigned int GetSavedDefaultParaCRC(void)
{
	unsigned int Crcx;
	unsigned int datacrc[8];
	ExternalDataRead_Write(138,datacrc, TORAM); // 读入 138 块 到 datacrc 中 
	Crcx = datacrc[6];
	Crcx <<= 8;
	Crcx |= (datacrc[7] & 0x0FF);
	return Crcx;
}

//------ 计算 默认参数 crc 并比较 ---------
int IsThereDefaultPara(void)
{
	U16 Crcx,Crc;
	if(!IsSavedDefaultPara()) 	return FALSE;
	Crcx = GetSavedDefaultParaCRC(); // 取已保存的 CRC
	Crc = GetDefaultParaCrc();
	if(Crcx != Crc)	return FALSE;	// 数据不成功 
	return TRUE;
}

//-------------------将所有参数写入内存参数块---或EEPROM---------------------
//int bSaveDefaultPara = 0;
int Save_ReadDefaultToE2PROM(int bSave,int num) // 保 存 默 认 参 数  use in main       //
{
	CPU_SR_ALLOC();
	unsigned int Crc;  //0,1由0x5aa5占用
	unsigned int i,j;

	DataParaExchangeInt Fun1=EEpromWriteOrReadChar;
	unsigned int *pS = &EEpromBuffer[2];	// 以 参数为数据源 ;
	unsigned int *pp = &EEpromBuffer[0];	// 以 参数为数据源 ;
	unsigned int datacrc[8];
	//unsigned int *pAddr;				

	//----------0~1139 单元----------------------------
	if(bSave)  // 写入到 EEProm
 	{
	//--------第1参数块--1140~1997------------------------
		DisableInterrupt;
		j = 0;
		for(i=1140;i<1998;i++,j++)  // 填充默认参数 
		{
			Fun1(&pS[j],&pp[i],TOEEPROM);	//bRead; 		  	//写入或读出 
		}
		//--- 计 算 crc 并 写 入 ------
		//Crc = 0;
		//for(i=0;i<1998;i++)
		//{
		//	Crc = crc_byte(Crc,pp[i]);   // 数 据 crc
		//}
		Crc = CRC16_calculata_q(&pp[0],1998);	i=1998;
		EEpromWriteOrReadInt(&Crc,&pp[i],TOEEPROM);	// 写入eeprom 块 crc//写入
		EnableInterrupt;
	//-------剩 余 的 默认参数块, 102~134 ----------
		pS = &EEpromBuffer[2];
		j=858;
		DisableInterrupt;
		for(i=102;i<138;i++)	// 138-102 = 36 块 288 ExternalData
		{
			ExternalDataRead_Write(i,&pS[j], TOEEPROM); // 写入 到 i 指定的 块中, 每块 8 个 才对
			j += 8;
		}
		//------ 计算 默认参数 crc ---------
		Crc = GetDefaultParaCrc();
		ExternalDataRead_Write(i,datacrc, TORAM); //初始化 datacrc 读入 138 块 到 datacrc 中 
		// 在 138 区块 保存 crc 与 有默认参数标志 
		datacrc[0] = 0x05a;
		datacrc[1] = 0x0a5;
		if(0 != num)	datacrc[2] = num;  //第1次保存, 默认保存次数计数 
		else		 	datacrc[2]++; 		 
		if(0 != num)  // 第 1 次保存则 清 0
		{
			datacrc[3] = 0;  // 通用参数存贮的 次数
			datacrc[4] = 0;
		}
		else  // num =0;
		{
			U16 cx = GetParaSaveNum(0); // 取正常参数的保存次数 
			if(cx < 18)	datacrc[4] = 19;	// 设 >8 防止自动写入
		}
		datacrc[5] = 0;
		datacrc[6] = ((Crc>>8) & 0x0FF);
		datacrc[7] = ((Crc>>0) & 0x0FF);
		ExternalDataRead_Write(i,datacrc, TOEEPROM); // 写入 到 i=138 指定的 块中, 每块 8 个 才对
		EnableInterrupt;

	//--------第2参数块 ( 对称区 )----------
		DisableInterrupt;
		pS = &EEpromBuffer[0];	
		pp = &EEpromBuffer[2000];	
		for(i=0;i<2000;i++)   // 拷贝 含 数据 crc, 区域 crc
		{
			Fun1(&pS[i],&pp[i],TOEEPROM);	//bRead; 		  	//入蚨脸?
		}
		EnableInterrupt;

		return  TRUE;
	}	
//---------- 恢 复 默 认 参 数 --------------------------
//	
//----- 取 数 据 -----------------------------------
		if(!IsThereDefaultPara())	return FALSE;	// 无默认数据或不正确则返回 FALSE

		DisableInterrupt;
		pS = &EEpromBuffer[0];	
		pp = &EEpromBuffer[0];	
		j = 0;
		i = 2;
		//------  1140~1998 共 858bytes 填到 2~860,---------
		for(j=1140;j<1998;j++,i++)  //  1140~1998 共 858bytes 填到 2~860, 
		{
			Fun1(&pS[j],&pp[i],TOEEPROM);	//bRead; 		  	//写入或读出 
		}
		//------- 外部数据 到 参数区, 到 1140 处 --------------	
		for(j=102;j<138;j++) // 36 块, 288 个数据 
		{	int k;
			ExternalDataRead_Write(j,datacrc, TORAM); // 写入 到 i=138 指定的 块中, 每块 8 个 才对
			for(k=0;k<8;k++)
			{
				Fun1(&datacrc[k],&pp[i++],TOEEPROM);	//写入 
				if(i>=1140)	break;	// 数据恢复完成 (包括 数据 crc , 非 区域 crc)
			}
			if(i>=1140)	break;	// 数据恢复完成 (包括 数据 crc , 非 区域 crc)
		}
		EnableInterrupt;
		//------- 计算数据 crc -------------
		//Crc = 0;
		//for(i=0;i<1998;i++) // 5aa5
		//{
		//	Crc = crc_byte(Crc,pp[i]);   // 数 据 crc
		//}
		Crc = CRC16_calculata_q(&pp[0],1998);	i=1998;
		//----- 写入 crc --------
		DisableInterrupt;
		EEpromWriteOrReadInt(&Crc,&pp[i],TOEEPROM);	// 写入eeprom 块 crc//写入
		EnableInterrupt;

	//--------第2参数块----------
		DisableInterrupt;
		pS = &EEpromBuffer[0];	
		pp = &EEpromBuffer[2000];	
		for(i=0;i<2000;i++)   // 拷贝 
		{
			Fun1(&pS[i],&pp[i],TOEEPROM);	//bRead; 		  	//写入或读?
		}
		EnableInterrupt;
		return TRUE;
}

//save CutterValue_fix to EEprom
//CutterValue_fix-----> EEprom 
unsigned int SaveFixToE2PROM() // 只保存 CutterValue_fix, use in main       //SaveParaToE2PROM(bool bToXram)
{
	unsigned int len,Crc,tmp;  //0,1由0x5aa5占用
	unsigned int i;
	//CPU_SR_ALLOC();
	BCutterParaInfo *p = &CutterValue_fix;


	//--------第1参数块----len = 1128 ------

	//DisableInterrupt;
	tmp = 0x5aa5;
	len = EEpromWriteOrReadInt(&tmp,&EEpromBuffer[0],TOEEPROM);	//写入
	len += (int)ParaDataDrage(p,&EEpromBuffer[len],TOEEPROMPARA); //转移参数-->EEpromBuffer
	//0-1128为参数区, 1129~1299 , 0--2000为第一个eeprom参数块
	Crc = CRC16_calculata_q(&EEpromBuffer[0],len);
	i = len;	
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	// 慈参 crc//慈?
	//---- 至此 问  块全(含 crc) 赐? 以下为填充区, 若 i>1300则出错  --------------
	for( ; i<1998 ; i++) // 隔离区, 若 i>1288 则出错
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);    // 区 域 crc 
	}	
	//Crc = CRC16_calculata_q(&EEpromBuffer[i],1998-i);	 // 不能用 , 因为 需用 上次 crc 初值 
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	// 写入eeprom 块 crc//慈		

	//--------第2参数块----------
	tmp = 0x5aa5;
	len = EEpromWriteOrReadInt(&tmp,&EEpromBuffer[2000],TOEEPROM);	//写入
	len += ParaDataDrage(p,&EEpromBuffer[(len+2000)],TOEEPROMPARA); //转移参数-->EEpromBuffer		
	Crc = 0;
	len += 2000;
	for(i = 2000; i< len; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入参数 crc//写?	
	for( ; i< 3998; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入块crc		

	//EnableInterrupt;

	len -= 2000;
	NormalParaNumInc();	// 保存次数加 1 , 为自动 Auto save 默认参数?
	//--------------判断是否需要存贮默认参数(第一存贮)---------------------
	 // 取正常参数的保存次数 
	if(15== GetParaSaveNum(0))	Save_ReadDefaultToE2PROM(SAVEDEFAULTPARA,0); // 18 次 自 动 保 存 , Auto save 保 存 , 0 表示次数需加 1  

	return len;
}
//-----------------------------bNeedAutoHigh----
// 只对 CutterValue_fix 设置 CtrModel 
void CompatibleHighAdjust(BCutterParaInfo *pPara)	// 兼容 old cutterserver highadjust, 旧 CutterServer 判断 CtrModel 来确定 是否能对刀.
{
	int i;
	int headmodel;
	for(i=0;i<4;i++)
	{
		headmodel = SocketHead(i);
		// --- 复用机头 ---------
		if( MAM_DHEAD == headmodel || \
			PPTHEAD   == headmodel || \
			PTMHEAD   == headmodel || \
			PTMSHEAD  == headmodel )
		{
			if((pPara->Socket_Info[i].CtrModel & 0x0F0) != 0) 
				pPara->Socket_Info[i].CtrModel += 0x90;	//非复用  改为复用 
		}
		else  // 单用机头 
		{
			pPara->Socket_Info[i].CtrModel &= 0x0F;	// 只取低 4 位 
		}
	}
}

//----------读参参数--------------------------
//注:调用该函数前必须先影射EEPROM,否则出错
//若返回0表示读参不成功
unsigned int ReadParaFromEEprom(BCutterParaInfo *p)
{
	//unsigned int Byte1,Byte2;
	unsigned int Crc,len,Crc1;
	int i;
	int len1;

	len = 0;
	if(!bEEPromShadow)  return len;	    //若eeprom参数错,则直接返回
	len = 2;	//前2bytes不读
    len += ParaDataDrage(p, &EEpromBuffer[2],TOCUTTERVALUE);  //read para from eeprom // ReadParaFromE2PROM 直接读参数到CutterValue_fix中,(读中有写eeprom
	//parabytecount = len-2;

	Crc = 0;
	len1 = len - 210;
	for(i = 0; i< len1; i++)		//crc检测
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	Crc1  =  EEpromBuffer[i];  	//read from eeprom 
	Crc1 <<= 8;
	Crc1 |=  EEpromBuffer[i+1];	//read from eeprom
	if(Crc1 == Crc) // 未扩展前的 
	{
		for(i=EXPANDSIZE; i< (EXPANDSIZE*4); i++)
			p->ExpandPara[i] = 0;
	}
	else  // 扩展后参数 
	{
		for( ; i< len; i++)		//crc检测
		{
			Crc = crc_byte(Crc,EEpromBuffer[i]);
		}
		Crc1  =  EEpromBuffer[i];  	//read from eeprom 
		Crc1 <<= 8;
		Crc1 |=  EEpromBuffer[i+1];	//read from eeprom
	}
	if(Crc1 != Crc) len = 0;
	//--------- SocketModel 在 SpecialPara 中----
	//p->Socket_Info[0].SocketModel = SocketHead(0);
	//p->Socket_Info[1].SocketModel = SocketHead(1);
	//p->Socket_Info[2].SocketModel = SocketHead(2);
	//p->Socket_Info[3].SocketModel = SocketHead(3);
	//-------------设计参数-------------------------
	//1. 根据specialPara的Machinemodel初始m_Para中 CtrModel
	//2.  SpecialPara中 Head_model 与 socketmodel 的同步
	//3. 根据specialPara 初始 ManualSocketIndex
	//4. 根据specialpara初始化DesignPara.Socket_Info
	//MachineHeadSet(&m_Para,1); //load default parameters
	return len;
}

///////////////////////////////////////////////
//实现m_Para的Machine_Model,MachineMaxWidth,MachineMaxLonth数据到eeprom的转移 
	// b2Ram 参数内容如:
    //3   Ram(SpecialPara) --->Ram(EEpromRam)  非 eeprom 
	//2   Ram(EEpromRam) --->Ram(SpecialPara)   非 eeprom 读影射区的内容(1,2 相同)
	//1 ram(EEpromBuffer) ----> Ram(SpecialPara)   读影射区的内容
	//0 Ram(SpecialPara) ----> EEprom + ram(EEpromBuffer) 
	//2/3 读写 影射区,但一定不写eeprom
	//1/0 读写 固定影射区,写时若是固定影射区则一定会写eeprom,非固定影射区则只写影射区
unsigned int MachDataDrage(SPECIALPARA *pM,unsigned int *pData,bool b2Ram,bool bPC)  //  SpecialPara <--->EEPROM OR RAM
{
	int len;
	SPECIALPARA *pSource = pM;
	unsigned int *p = pData;
	DataParaExchangeInt Fun1;
	DataParaExchangeInt Fun2;
	DataParaExchangeFloat Fun4;
	int i;
	int bRam;  // 用于字符串 , b2Ram 用于非字符串 
	// TOREADEEPROMTEMP = 2, TOWRITEEEPROMTEMP = 3;
    //3   Ram(SpecialPara) --->Ram(EEpromRam)  非 eeprom
	//2   Ram(EEpromRam) --->Ram(SpecialPara)   非 eeprom
	//1 ram(EEpromBuffer) ---- Ram(SpecialPara)
	//0 Ram(SpecialPara) ----> EEprom + ram(EEpromBuffer)
	//2/3 读写 影射区,但一定不写eeprom
	//1/0 读写 固定影射区,写时若是固定影射区则一定会写eeprom,非固定影射区则只写影射区
	if(b2Ram == TOREADEEPROMTEMP || b2Ram == TOWRITEEEPROMTEMP) //2||3 Ram(SpecialPara)<--->Ram(EEpromRam), 由于 TOEEPROMTEMP = 2, 所 以 只 能 读 不 能 写 
	{	// SpecialPara <--> 临时影射区  
		Fun1 = EEpromWriteOrReadChar_Temp;
		Fun2 = EEpromWriteOrReadInt_Temp;
		Fun4 = EEpromWriteOrReadFloat_Temp;
		if(b2Ram == TOWRITEEEPROMTEMP)  b2Ram = 0; 	//3 为写, 但不能写eeprom  
		bRam = 0;  //0---表示遇字符串 时使用 Fun1, 1--->StrDrag
	}
	else  // 1,0  Maybe write eeprom
	{
		if( (p - EEpromBuffer) > 0 &&  (p - &EEpromBuffer[EEPROMSHADOWSIZE]) <0)	//在eeprom 影射区中间, 对EEprom操
		{	// SpecialPara 到 影射区 及 EEprom 
			Fun1 = EEpromWriteOrReadChar;
			Fun2 = EEpromWriteOrReadInt;
			Fun4 = EEpromWriteOrReadFloat;
			bRam = 0;   //0---字符串 时使用 Fun1, 1--->StrDrag 
		}
		else  // Only read/write in ram ,not eeprom
		{
			Fun1 = CharDrag;
			Fun2 = IntDrag;
			Fun4 = FloatDrag;
			bRam = 1; //0---表示遇字符串 时使用 Fun1, 1--->StrDrag
		}
	}

	//-------------------将m_Para的Machine_Model,MachineMaxWidth,MachineMaxLongth 与内存参数块转换---------------------
	p += Fun1((unsigned int*)&pSource->Machine_model,p,b2Ram);				 
  	p += Fun4(&pSource->MachineMaxWidth ,p,b2Ram); 											 
  	p += Fun4(&pSource->MachineMaxLongth ,p,b2Ram); 	
	p += Fun1((unsigned int*)&pSource->unusebyte,p,b2Ram);  //机头?, 无 
	//---version---14-------------------------------------
	if(!bRam) //Fun1  1 , value -->str
	{
		for(i = 0; i< 14; i++)
		{
			p += Fun1((unsigned int*)&pSource->version[i],p,b2Ram);
		}
	}
	else  //bram = 0; str --> str , use StrDrag 
	{	
		if(bPC)	p++; // 数 据 来 自 PC,  跳 过 逗 号 
		p += StrDrag((unsigned int*)&pSource->version[0]  ,p,b2Ram,14); //序号
	}
	//--------新加---------------------------------------
	p += Fun2((unsigned int*)&pSource->FunControlWord ,p,b2Ram);  // 

	//--------自定义机型号的机器名称 (字符串)--name------------
	if(!bRam) //ram <--> 影射区 
	{
		for(i = 0; i< 15; i++)
		{
			p += Fun1((unsigned int*)&pSource->MachineName[i],p,b2Ram);
		}
	}
	else  //ram <---> ram
	{   if(bPC)	p++; // 数 据 来 自 PC,  跳 过 逗 号 
		p += StrDrag((unsigned int*)&pSource->MachineName[0]  ,p,b2Ram,15); //机器名称 machine name
	}
	//--------新加---------------------------------------
	p += Fun2((unsigned int*)&pSource->FunControlWord1 ,p,b2Ram);  //功能模块控制字 2
	p += Fun2((unsigned int*)&pSource->FunControlWord2 ,p,b2Ram);  //功能模块控制字 3
	if(!bRam)  // 采用 Fun1
		p += Fun1((unsigned int*)&pSource->MachineName[15],p,b2Ram); //机器名称 machine name
	else		//StrDrag 
	{
		if(bPC)	p++; // 数 据 来 自 PC,  跳 过 逗 号
		p += StrDrag((unsigned int*)&pSource->MachineName[15]  ,p,b2Ram,1); //机器名称 machine name 
	}
	//--------------------------新加机头型号----------------------
	p += Fun2((unsigned int*)&pSource->Head_model ,p,b2Ram);  //新加机头型号-
	p += Fun2((unsigned int*)&pSource->funcword1 ,p,b2Ram);  //  托 板 扩 展 , 未 定 义 - 
	p += Fun2((unsigned int*)&pSource->funcword2 ,p,b2Ram);  // ?展 , 未 定 义 -
	p += Fun2((unsigned int*)&pSource->funcword3 ,p,b2Ram);  // 扩 ?, 未 定 义 -
	//--------------------------
	len = p - pData;  //返回长度 

	return len;
}

//-------------------------------------------------------------------------------------------
//b2CutVal = 2/3 读写 影射区,但一定不写eeprom
//b2CutVal = 1/0 读写 固定影射区,写时若枪潭ㄓ吧淝蛞欢ɑ嵝磂eprom,非固定影射区则只写影射区	 
unsigned int SpecialParaDrage(PSPECIALPARA pCutterValue,unsigned int *pData,bool b2CutVal,bool bPC)
{
	int len;

	len = (int)MachDataDrage(pCutterValue,pData,b2CutVal,bPC);  // 0, SpecialPara ---> EEPROM 转移参数-->EEpromBuffer 
	return len;
}


//ParaNo 1--除刀具外的所有参数值, 2--刀12, 3--刀34, 4--刀56,5-刀78, 6-特殊参数,7,8-,其它无效
//将CutterValue_buff存入发送参数区  PushCutterValueTo(int *pBlock)
//pSource ----> pBlock 中   
int PushCutterValueTo(int ParaNo,BCutterParaInfo *pSource,unsigned int *pBlock) //将 pSoure 存入发送参数区 
{
	int len;
	unsigned int *p = pBlock;

	switch(ParaNo)		//转移问-->pBlock
	{
		case 1:	//基本参数1
			pSource->vert_duijiao_L_W.yvalue.paravalue.floattype = Precision;	//精度
			p += ParaDataDrage_Base(1,pSource,p,TOSENDPARA);	//基本问
			break;
		case 2:	//2
			p += ParaDataDrage_Base(2,pSource,p,TOSENDPARA);	//基静
			break;
		case 3:	//基本参数3
			p += ParaDataDrage_Base(3,pSource,p,TOSENDPARA);	//参数
			break;
		case 4: //刀12
			p += ParaDataDrage_Blade(0,pSource,p,TOSENDPARA);	//刀具参数
			p += ParaDataDrage_Blade(1,pSource,p,TOSENDPARA);	//刀具参数
			break;
		case 5: //刀34
			p += ParaDataDrage_Blade(2,pSource,p,TOSENDPARA);	//刀具参数
			p += ParaDataDrage_Blade(3,pSource,p,TOSENDPARA);	//刀具参数
			break;
		case 6: //刀56
			p += ParaDataDrage_Blade(4,pSource,p,TOSENDPARA);	//刀具参数
			p += ParaDataDrage_Blade(5,pSource,p,TOSENDPARA);	//刀具参数
			break;
		case 7: //刀78
			p += ParaDataDrage_Blade(6,pSource,p,TOSENDPARA);	//刀具问
			p += ParaDataDrage_Blade(7,pSource,p,TOSENDPARA);	//刀具参数
			break;
		case 8: // 读取,  写特殊参数,由于不是固定影射区,所以只写入目标区,但不写入EEPROM
			p += SpecialParaDrage( &SpecialPara,p,TOSENDPARA,FALSE);	//0 写 特殊参数 ,由于不是固定影射区,所以只写入目标区,但不写入EEPROM
			break;
		case 9:	 //基本参数4
			p += ParaDataDrage_Base(9,pSource,p,TOSENDPARA);	//基本参数 , 刀具 pre_cut,post_cut
			break;
		case 10:	 //基本参数(扩展参?
		case 11:	 //基本参数(扩展参数)
		case 12:	 //基本参数(扩展参数)
		case 13:	 //基本参数(扩展参数)
			p += ParaDataDrage_Base(ParaNo,pSource,p,TOSENDPARA);	//基本参数 , 刀具 pre_cut,post_cut
			break;
		default:
			break;
	}
	len = p - pBlock;
	return len;
}

//从 pBlock 读参数到  pTarg 中
unsigned int ReadParaFromParaBuffer(int ParaNo,BCutterParaInfo *pTarg,unsigned int *pBlock) //(BCutterParaInfo *p)
{	 
	int len;

	unsigned int *p = pBlock;

	switch(ParaNo)		//转移参数-->pBlock
	{
		case 1:	//基本参数1
			p += ParaDataDrage_Base(1,pTarg,p,TOCUTTERVALUE);	//基本参数 
			break;
		case 2:	//基本参数2
			p += ParaDataDrage_Base(2,pTarg,p,TOCUTTERVALUE);	//基本参数
			break;
		case 3:	//基本参数3
			p += ParaDataDrage_Base(3,pTarg,p,TOCUTTERVALUE);	//基本参数
			break;
		case 4: //刀12
			p += ParaDataDrage_Blade(0,pTarg,p,TOCUTTERVALUE);	//刀具参数
			p += ParaDataDrage_Blade(1,pTarg,p,TOCUTTERVALUE);	//刀具参数
			break;
		case 5: //刀34
			p += ParaDataDrage_Blade(2,pTarg,p,TOCUTTERVALUE);	//刀具参数
			p += ParaDataDrage_Blade(3,pTarg,p,TOCUTTERVALUE);	//刀具参数
			break;
		case 6: //刀56
			p += ParaDataDrage_Blade(4,pTarg,p,TOCUTTERVALUE);	//刀具参数
			p += ParaDataDrage_Blade(5,pTarg,p,TOCUTTERVALUE);	//刀具参数
			break;
		case 7: //刀78
			p += ParaDataDrage_Blade(6,pTarg,p,TOCUTTERVALUE);	//刀具参数
			p += ParaDataDrage_Blade(7,pTarg,p,TOCUTTERVALUE);	//刀具参数
			break;
		case 8:	//写 SpecialPara_buf, 1 特殊参数, 不需要存盘, 由于不是固定影射区,灾恍慈肽勘昵?但不写入EEPROM
			p += SpecialParaDrage( &SpecialPara_buf,p,TOCUTTERVALUE,1);	//1 读特殊参数到SpecialPara_buf中 ,由于不是固定影射区,所以只写入目标区,但不写入EEPROM
			bSpecialPCwrite = 1;	// 通过该标志写入 EEPROM 中, pc specialpara 有数据 
			break;
		case 9:	 //基本参数4
			p += ParaDataDrage_Base(9,pTarg,p,TOCUTTERVALUE);	//基本参数 , 刀具 pre_cut,post_cut
			break;
		case 10:	 //基本参数5 (扩展锡)
		case 11:	 //基本参数5 (扩展参数)
		case 12:	 //基本参数5 (扩展参  )
		case 13:	 //基本参数5 (扩展参数)
			p += ParaDataDrage_Base(ParaNo,pTarg,p,TOCUTTERVALUE);	//基本参数 , 刀具 pre_cut,post_cut
			break;
		default:
			break;
	}
	len = p - pBlock;
	return len;	
}


//-----------------------------------------------------------


//------故障码块初始化----------
void IniErrCodePoint(void)
{
	unsigned int len1;
	unsigned int Crc;
	int i;
	unsigned int cc;

	//---初始化故障码块起始地址6000--
	printf("\n Ini ErrCode block ");
	ErrPageNo = 1;
	ErrNewPoint = ErrFirstPoint = 6012; //故障码起始地址
	len1 = 6000;
	len1 += EEpromWriteOrReadInt(&ErrNewPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrNewPoint		
	len1 += EEpromWriteOrReadInt(&ErrFirstPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrFirstPoint
	Crc = 0;
	for(i=6000;i<len1;i++) //crc
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	len1 += EEpromWriteOrReadInt(&Crc,&EEpromBuffer[len1],TOEEPROM);	//写入crc
	//第2  crc
	len1 += EEpromWriteOrReadInt(&ErrNewPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrNewPoint		
	len1 += EEpromWriteOrReadInt(&ErrFirstPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrFirstPoint
	len1 += EEpromWriteOrReadInt(&Crc,&EEpromBuffer[len1],TOEEPROM);	//写入crc
	cc = 0;
	EEpromWriteOrReadChar(&cc,&EEpromBuffer[len1],TOEEPROM); //内容写0

}

//-------------------将所有特殊参数写入内存参数块 及 EEPROM---------------------
//m_Para.Machine_model, m_Para.MachineMaxWidth,m_Para.MachineMaxLongth
unsigned int SpecialPara2EEPROM(SPECIALPARA *p)     // SpecialPara ---> EEPROM   //SaveParaToE2PROM(bool bToXram)
{
	CPU_SR_ALLOC();
	unsigned int len,Crc;  //
	unsigned int i;
	U16 Functr1,Functr2;

	DisableInterrupt;
	//--------第1特殊参数块----------
	len = (int)MachDataDrage(p,&EEpromBuffer[4002],TOEEPROMPARA,FALSE); //0, SpecialPara ---> EEPROM 转移参数-->EEpromBuffer
	//4002-->4200为第一个eeprom参数块
	Crc = 0;
	len += 4002;
	for(i = 4002; i< len; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}	
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入eeprom 的 crc//写入		
	for( ; i< 4500; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}	
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入eeprom 的 crc//写入		

	//--------第2特殊参数块----------
	len = (int) MachDataDrage(p,&EEpromBuffer[4502],TOEEPROMPARA,FALSE); //0, SpecialPara ---> EEPROM //转移参数-->EEpromBuffer		
	Crc = 0;
	len += 4502;
	for(i = 4502; i< len; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入crc		
	for( ; i< 5000; i++)
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	EEpromWriteOrReadInt(&Crc,&EEpromBuffer[i],TOEEPROM);	//写入crc		
	len -= 4502;
	//------故障码块指初始化----------
	IniErrCodePoint();  // 重设 特殊参数, 重新初始化 故障码 区 

	EnableInterrupt;
	//-------功能码处理------------------------------
//	Functr1 = GetCBoardFunctionCtr();	//取C板控谱
//	ControlWordsToBits(p); //取驴谱?
//	Functr2 = GetCBoardFunctionCtr();  //取C板控制字
//	if(!bNoCBoard)
//	{
//		if(Functr1 != Functr2)
//			SetCBoardFunction();	//设置C板功能
//	}
	//---------机头型号----------------------------------------
	CalculateSocketModel(p->Head_model,p); // 分布机头型号 

	return len;
}

//-----将控制字分配到控制位中--------
void GetWordsbitToBuf(int ctrlwords,int *pbuf)
{
	pbuf[0] = ((ctrlwords & (1<<0)) != 0) ? 1:0;  //Barrier enable
	pbuf[1] = ((ctrlwords & (1<<1)) != 0) ? 1:0;	//Fpga Syn enable
	pbuf[2] = ((ctrlwords & (1<<2)) != 0) ? 1:0;  // 0--24bit, 1---16bit 
	pbuf[3] = ((ctrlwords & (1<<3)) != 0) ? 1:0;
	pbuf[4] = ((ctrlwords & (1<<4)) != 0) ? 1:0; 
	pbuf[5] = ((ctrlwords & (1<<5)) != 0) ? 1:0;
	pbuf[6] = ((ctrlwords & (1<<6)) != 0) ? 1:0;
	pbuf[7] = ((ctrlwords & (1<<7)) != 0) ? 1:0;
	pbuf[8] = ((ctrlwords & (1<<8)) != 0) ? 1:0;
	pbuf[9] = ((ctrlwords & (1<<9)) != 0) ? 1:0;
	pbuf[10] = ((ctrlwords & (1<<10)) != 0) ? 1:0;
	pbuf[11] = ((ctrlwords & (1<<11)) != 0) ? 1:0;
	pbuf[12] = ((ctrlwords & (1<<12)) != 0) ? 1:0;
	pbuf[13] = ((ctrlwords & (1<<13)) != 0) ? 1:0;
	pbuf[14] = ((ctrlwords & (1<<14)) != 0) ? 1:0;
	pbuf[15] = ((ctrlwords & (1<<15)) != 0) ? 1:0;
}

void ControlWordsToBits(SPECIALPARA *p)	//(int ctrlwords)
{
	GetWordsbitToBuf(p->FunControlWord,&ctrbit[0]);
	GetWordsbitToBuf(p->FunControlWord1,&ctrbit[16]);
	GetWordsbitToBuf(p->FunControlWord2,&ctrbit[32]);
	if(p->Machine_model != GLK_MACHINE )  
	{
		IsMotorTransMaterials = 0; //ctrbit[26] 只有多裁才有过窗功能, 以电机w轴走?0--拉动走料, 1---电机主动走料
		bEnWMotorAlarm = 0;		// 送 料 电 机 警 报 检 测  
	}
}


//----------------------------
//void	ConvertExpandFunc(int varx) 	//
//{
//	int bitsno,mode;
//	mode = ((varx & (1<<1)) != 0) ? 1:0;  //cutter Precision 0---普通, 1---精细
//	bitsno = ((varx & (1<<0)) != 0) ? 1:0;  //cutter Precision 0---普通, 1---精细
//	mode <<= 1;
//	if(bitsno)	mode += 1;			//bit0,bit1 is cutter precision; 0--快速,1--亚快速, 2--普通, 3--精细
////	CutPrecisionCtr = mode;
//}

//--- 保存 到扩展问中 ---------
void intDataToExpand(U16 *pPara,U16 data)  // int 存入 Expand  高位在前 
{
	pPara[0] = ((data>>8)&0x0FF);	// 保存高 8 位
	pPara[1] = ((data>>0)&0x0FF);	// 保存低 8 位 
}

// 扩展参数的数据组合
U32 CombinData(U16 *pPara,int cnt)
{	
	U32 tmp;
	int i;

	if(cnt > 4) cnt = 4;
	tmp = (pPara[0] & 0x0FF);
	cnt--;
	i = 1;
	while(cnt-- > 0)
	{
		tmp <<= 8;
		tmp |= (pPara[i++] & 0x0FF);
	}
	return tmp;
}
F32 FloatCombinData(U16 *pPara)
{
	F32 value = 0.0;
	U32 tmp = CombinData(pPara,4);
	U32 *px = (U32 *)&value;
	*px = tmp;
	return value;
}

// 取参数中铣刀速度 
U16 GetMillingSpeedParaA(U16 *pPara,int MillingNo)  // return Uint: rpm 
{
	U16 tmp = 1000.0;
	if(MillingNo == 0) MillingNo = 4;
	switch(MillingNo)
	{
		//case 0:		// 
		//	tmp = CombinData(pPara+4,2); //4,5
		//	break;
		case 1:
			tmp = 1000 * (pPara[78] & 0x0FF);
			break;
		case 2:
			tmp = 1000 * (pPara[79] & 0x0FF);
			break;
		case 3:
			tmp = 1000 * (pPara[80] & 0x0FF);
			break;
		case 4:		// 铣刀 
			tmp = CombinData(pPara+4,2); //4,5  rpm 
			break;
		default:
			break;	
				 
	}
	if(tmp < 1000.0) tmp = 1000.0;
	return tmp;
}
extern int CombinDataInt(U16 *pPara);
extern 	I32 CombinData24(U16 *pPara);

// 消除 MachineOrgx,MachineOrgy 的影响, 因为 保存值时 已消除 MachineOrgx,MachineOrgy 影响 
void GetDuiDaoCoorXY(F32 *X, F32 *Y,U16 *pPara)	// units: 0.1mm
{
	float x,y;
	x = CombinDataInt(pPara); //20,21,22,23
	y = CombinDataInt(pPara+2); //20,21,22,23
	x *= 10.0;	//mm--> 0.1mm
	y *= 10.0;
	*X = x;
	*Y = y;
}
//void GetDuiDaoCoorXY1(F32 *X, F32 *Y,U16 *pPara)  // units: 0.1mm
//{
//	float x,y;
//
//	x = CombinDataInt(pPara); //136,137,138,139 // mm
//	y = CombinDataInt(pPara+2); //136,137,138,139 // mm
//	x *= 10.0;	//mm--> 0.1mm
//	y *= 10.0;
//	*X = x;
//	*Y = y;
//}

static void InsertBladeInfo(BladeID_Info *pInfo,int socketindex,U16 BladeIDx) // 将 socketindex, BladeIDx 放入结构体 
{
	//---- 放入结构体 ----------
	pInfo->BladeIDSocketIndex = socketindex;
	pInfo->bSet		= (BladeIDx & 0x01);		// 只取 最低位 
	pInfo->BladeID 	= ((BladeIDx>>4)&0x0FFF);	// 12 位数 
	//--- 刀片槽 中的刀 是否 装在 刀具上, 未装为0  , 装好为 对应 的刀具 座号 
	if(!pInfo->bSet)	pInfo->BladeSocketInsert = 0;	// 未安装,   槽未设置, 则设 刀 座无 
	else		// 得到 安装的刀 座号 
	{
		if( (BladeIDx & (1<<1)) )	
			pInfo->BladeSocketInsert = 1;
		else if( (BladeIDx & (1<<2)) )
			pInfo->BladeSocketInsert = 2;
		else if( (BladeIDx & (1<<3)) )
			pInfo->BladeSocketInsert = 3;
		else 
			pInfo->BladeSocketInsert = 0;	// 未安装 
	} 	
}

//BladeID_Info	BladeSocketID;
int GetBladeID_info(BladeID_Info *pInfo,int socketindex)  // 从扩展 参数 【156】~【185】 中 取数据到 pInfo 中. 注 socketindex 只能是 1,2,3~9 . 其它 出错 
{
	//int socketx;  // BladeSocketInsert
	U16 Bladeidx;
	U16 *pPara = (U16 *)&m_Para.ExpandPara[156];
	if(socketindex <1 || socketindex > 9)	return FALSE;	//
	pPara += ((socketindex-1)*2);
	Bladeidx =  CombinData(pPara,2); // 取刀具信息,  返回 无符号数
	InsertBladeInfo(pInfo,socketindex,Bladeidx);  // 插入到结构体 

	return TRUE;	// 返回 成功 
}
int ManualBladeID = 0;	// 手动 换刀 虚拟 刀槽 
void GetBladeID_info_Manual(BladeID_Info *pInfo) // 取 虚拟 刀槽 数据到结构体 
{
	//---- 放入结构体 ----------
	InsertBladeInfo(pInfo,10,ManualBladeID);  // 10 表示 虚拟 刀槽,  插入到结构体 
}
void ClrManualSocket()	// 清除 虚拟 换刀 槽
{
	ManualBladeID = 0;
}
void SetManualSocket(U16 bladeid,int socket)  // socket 为 0,1,2
{
	ManualBladeID = (bladeid<<4);
	ManualBladeID |= 0x01;	// 设置为 有 刀片
	if(socket == 0)			ManualBladeID |= (1<<1);
	else if(socket == 1)	ManualBladeID |= (1<<2);
	else 					ManualBladeID |= (1<<3);
	
}

void BladeIDInfoUpdate(int socketindex,int bUpdate) // socketindex槽号(1--9) , bUpdate=0 表示  卸 , bUpdate 非 0  表示 装
{
	U16 data;
	U16 *pPara1		= (U16 *)&CutterValue_buff.ExpandPara[156]; // CutterValue_buf 为 缓存
	U16 *pPara 		= (U16 *)&m_Para.ExpandPara[156];
	U16 *pPara2		= (U16 *)&CutterValue_fix.ExpandPara[156];  // CutterValue_fix 为 PC 正式 参 
	if(socketindex <1 || socketindex > 9)	return ;	//
	pPara  += ((socketindex-1)*2);	// m_Para 中 
	pPara1 += ((socketindex-1)*2);	// CutterValue_buf 中, 缓存 
	pPara2 += ((socketindex-1)*2);	// CutterValue_fix 中， 正式 PC 参数 

	pPara++;	// 指向低 8 位 
	pPara1++;
	pPara2++;

	data = *pPara;
	data &= ~(7<<1); // 清 bit3,2,1
	switch(bUpdate)
	{
		case 0:		//   卸 刀 , 已清 0 
			*pPara = data;
			break;
		case 1:		// 装 工具 头 1 上 
			data |= (1<<1);
			*pPara = data;
			break;	
		case 2:		// 装 工具 头 2 上 
			data |= (1<<2);
			*pPara = data;
			break;	
		case 3:		// 装 工具 头 3 上 
			data |= (1<<3);
			*pPara = data;
			break;	
		default:	// 其它 无效 
			return;
	}
	//-----还要修改 CutterValue_fix 中的值 -------
	*pPara1 = *pPara;
	*pPara2 = *pPara;
}

// bFindCurr --- 找到 当前刀片信号 与位置(槽位),  bFindNew---找到 需更换到的 刀片信息与 位置 ( 槽位)
//int BladeIDInfoSweep(BladeID_Info *pCurrInfo,BladeID_Info *pNewInfo,int bFindCurr,int bFindNew) // 换刀 片, bFindCurr --- 找到 当前刀片信号 与位置(槽位),  bFindNew---找到 需更换到的 


//void GetHuanDaoFixXY(F32 *X,F32 *Y,U16 *pSource) // units: 0.01mm
//{
//	float x,y;
//	U16 *pPara = pSource;
//	x = CombinData24(&pPara[174]); //ExpandPara[174]  174,5,6 , units: 0.01mm
//	y = CombinData24(&pPara[177]); // 177,8,9 , units: 0.01mm
//	*X = x;
//	*Y = y;
//}
//void GetHuanDaoFixXY1(F32 *X,F32 *Y,U16 *pSource) // units: 0.01mm
//{
//	float x,y;
//	U16 *pPara = pSource;
//
//	x = CombinData24(&pPara[180]); //ExpandPara[180]  180,1,2 , units: 0.01mm
//	y = CombinData24(&pPara[183]); // 183,4,5 , units: 0.01mm
//	*X = x;
//	*Y = y;
//}

// 取旋转数 units: pls
//I32  GetRushRotatePls(void) //pls // 取旋转数 units: pls
//{
//	I32 pls;
//	F32 tmp;
//	I16 tz;
//
//	tz = CombinData(&m_Para.ExpandPara[6],2); //6,7  0.5度
//	tmp = tz;
//	tmp /= 720;
//	if(tmp > 10.0) tmp = 10.0;	//最多10
//	if(tmp < -10.0) tmp = -10.0;
//	tmp *= zRotate;
//	pls = tmp;
//
//	return pls;
//}


// 找不同的的刀 具 
// Only use for PPT
BOOL IsSameNo(int bladeindex,pBlade_Socket_Info_  pSocket)
{	
	//pBlade_Info_       	 pBlade; 
	int i;
	int cnt = 3;	// CutterValue_fix.SocketCNT;
	for(i=0;i<cnt;i++)
	{
		if(	bladeindex == pSocket[i].BladeIndex[0] ) return TRUE;
		if(	bladeindex == pSocket[i].BladeIndex[1] ) return TRUE;
		//if(	bladeindex == m_Para.DesignPara.Socket_Info[i].BladeIndex[0] ) return TRUE;
		//if(	bladeindex == m_Para.DesignPara.Socket_Info[i].BladeIndex[1] ) return TRUE;
	}
	return FALSE;
}
// Only use for PPT , PTM,PTMS 
int GetDefferentBladeindex(int bladeindex,pBlade_Socket_Info_  pSocket)
{
	int cnt;
	for(cnt = 0; cnt < 8 ;cnt++)
	{
		if(!IsSameNo(cnt,pSocket)) break; // cnt 该序号 socket1~socket4 中有没有,有返回 true,
	}
	if(cnt != 8) return cnt;
	cnt = bladeindex + 1;
	return cnt;
}


//--------使 用 新 的 面 板 值 --------------
void	UseNewManualPadValue(void)
{
	//U16 vel;

	DSPnvac_set = m_Para.ExpandPara[48];
	bValueSet = 1;	// 需 重 新 设 置 
}

//--------PPT,PTM,PTMS,MAM_D 刀具饕判Ｕ?-----------
void CorrectlyMutiHeadIndex(pBlade_Socket_Info_  pSocket) //--PPT,PTM,PTMS 刀具索引号校正----
{
	int i;
	for(i=0;i<4;i++)  //  PPT,PTM,PTMS, BladeIndex 一定 不同,其它则一定相同 
	{
		if(SocketHead(i) == PPTHEAD  || SocketHead(i) == PTMHEAD   || PTMSHEAD == SocketHead(i) || MAM_DHEAD == SocketHead(i) )
		{
			if(pSocket[i].BladeIndex[0] == pSocket[i].BladeIndex[1] )
			{
				pSocket[i].BladeIndex[1] = GetDefferentBladeindex(pSocket[i].BladeIndex[0],pSocket);	
			}
		}
		else
		{
			pSocket[i].BladeIndex[1] = pSocket[i].BladeIndex[0];		
		}
	}
}



////////////////////////////////////////////////////////////////////////
extern void IniDRThigh();  // 初始化  轮刀 压刀 参数
extern void	refreshLaserPara(); // laser 刷新 使用 激光参数


//注: 笔不需要 CutterValue_buff 中的数据
void ConvertCutterInfoValueTo(CutterParaInfo *pPara,bool bMillingSpeed,BCutterParaInfo *pOrgVal) // 该 函数 内 铣刀 有 pend 操作 , 会 出错 , 不能在 函数 外 采用 lock 操作 
{
	int i;
	F32 Temp1,Temp2;
	F32 temp1,temp2;
	float Acc;
	float vel;
	float maxdepth;

	OSSchedLock();
	//--------------- 修 改 落 刀 深 度 , 让 maxPenDownDepth(0.1mm) 作用 --------------
	for(i=0;i<4;i++)  //  4 刀具 信 信息 深度 
	{	float depth1,depth2;
		int index1,index2;
		index1 = pOrgVal->Socket_Info[i].BladeIndex[0] ;
		index2 = pOrgVal->Socket_Info[i].BladeIndex[1] ;
		if(index1 > 7) {index1 = 7; pOrgVal->Socket_Info[i].BladeIndex[0] = 7;}
		if(index2 > 7) {index2 = 7; pOrgVal->Socket_Info[i].BladeIndex[1] = 7;}
		depth1 = pOrgVal->Blade_Info[index1].PenDownDepth;  //units: 0.01mm
		depth2 = pOrgVal->Blade_Info[index2].PenDownDepth;  //units: 0.01mm
		maxdepth = m_Para.maxPenDownDepth[i]; // units: 0.1mm
		maxdepth *= 10.0;						// units: 0.01mm
		if(depth1 > maxdepth)  depth1 = maxdepth;
		if(depth2 > maxdepth)  depth2 = maxdepth;
		// 写回
		pOrgVal->Blade_Info[index1].PenDownDepth = depth1 ;  //units: 0.01mm
		pOrgVal->Blade_Info[index2].PenDownDepth = depth2 ;  //units: 0.01mm		
	}
	//--------------------------------------------------------	
	
	//1. 根据specialPara的Machinemodel初始m_Para中 CtrModel
	//2.  SpecialPara中 Head_model 与 socketmodel 的同步
	//3. 根据specialPara 初始 ManualSocketIndex
	//4. 根据specialpara初始化DesignPara.Socket_Info
	MachineHeadSet(pPara,0); // ConvertCutterInfoValueTo 调用 
	pPara->ArcAgle = pOrgVal->ArcAgle; //功能扩展, bit0 切割精 ---
	//--- 两对刀点的 定值, 连带 修改 20,21,22,23 , 136,137,138,139 , 再落深度 ,由CutterServer 保证 与 原点联 动-------------

	//原点
	//ESTOP0;
	pPara->MachinePara.Mach_Org_X= pOrgVal->Mach_Org.xvalue.paravalue.floattype;
	pPara->MachinePara.Mach_Org_Y= pOrgVal->Mach_Org.yvalue.paravalue.floattype;

	//用到 pOrgVal->XY_Factor.xvalue.paravalue.floattype;	 //实测值
	//用到 pOrgVal->XY_Factor.xvalue.range.floattype;		 //预定值
	//计鉿,y,xy步长因子,刀具参数计算需要用?
	XYFactorCalculate(pPara,pOrgVal);  			//计算x,y,xy步长因子,用到 pOrgVal->XY_Factor

	//机器长度,单位0.01mm  
	pPara->DesignPara.PlotLen = pOrgVal->MachineLen.paravalue.floattype;
	pPara->DesignPara.PlotWide= pOrgVal->MachineWidth.paravalue.floattype;		// 机 器  单 位 0.01mm
	Temp1 = pPara->MachinePara.MachineLen;	//0.01mm
	Temp2 = pPara->MachinePara.MachineWide;	//0.01mm
	if( pPara->DesignPara.PlotLen  > Temp1) pPara->DesignPara.PlotLen  = Temp1;   
	if( pPara->DesignPara.PlotWide > Temp2) pPara->DesignPara.PlotWide = Temp2;


	//-----------PPT3 偏移量 ---------------------------------
	Temp1= pOrgVal->vert_duijiao_L_W.xvalue.range.floattype;  // PPT3 X
	if(Temp1 > 32000.0)		Temp1 = pOrgVal->vert_duijiao_L_W.xvalue.range.floattype = 32000.0;
	if(Temp1 < -32000.0)	Temp1 = pOrgVal->vert_duijiao_L_W.xvalue.range.floattype = -32000.0;
	pPara->MachinePara.PPT3OffsetX = Temp1; 
	Temp2= pOrgVal->vert_duijiao_L_W.yvalue.range.floattype;  //PPT3 Y
	if(Temp2 > 32000.0) 	Temp2 = pOrgVal->vert_duijiao_L_W.yvalue.range.floattype = 32000.0;
	if(Temp2 < -32000.0) 	Temp2 = pOrgVal->vert_duijiao_L_W.yvalue.range.floattype = -32000.0;
	pPara->MachinePara.PPT3OffsetY = Temp2; 

	//----怪 (海伦公式)cosa = (a*a+b*b-c*c)/2ab -----未用 -------
	pPara->MachinePara.verticalerror= pOrgVal->verticalerror.paravalue.inttype;  //圆补偿角 	
	//----送料 长 度-----压料时间------------------
	Temp2 = pOrgVal->TransLen;				//units: mm
	pPara->MotionPara.TransLen = FtoINT(Temp2/Precision);	//mm --> pps
	//
	Temp2 = pOrgVal->TransT;	//units: ms
	if(Temp2 < 1000.0)		Temp2 = 1000.0;	//1s
	if(Temp2 > 15000.0)		Temp2 = 15000.0;	//15s
	pPara->MotionPara.TransT = Temp2;
	//速度
	//------xy empty vel------------------
	vel = m_Para.MotionPara.MaxLineVel;				//最大空走速度
	temp1 = pOrgVal->UnCutting_Vel/Precision;	//空走速度mm/s --> pps// 			
	if(temp1 > vel) temp1 = vel;								 
	if(temp1 < STARTVEL*2) temp1 = STARTVEL*2;
	pPara->MotionPara.UnCutting_Vel = temp1;								 
	//--- xy cutting and trans vel---------------
	vel = m_Para.MotionPara.MaxLineVel;	//MaxCuttingVel;			//最大切割速度
	temp1 = pOrgVal->TransVel/Precision;			//	送料速度mm/s --> pps	
	if(temp1 > vel) temp1 = vel;
	if(temp1 < STARTVEL) temp1 = STARTVEL;
	pPara->MotionPara.TransVel = temp1;		//  定 送 料 速 度 mm/s 
	temp2 = pOrgVal->Cutting_Vel;  // mm/s
	temp1 = temp2/Precision;		// 切 割 速 度 mm/s --> pps 
	if(temp1 > vel) temp1 = vel;
	if(temp1 < STARTVEL*2) temp1 = STARTVEL*2;
	pPara->MotionPara.Cutting_Vel = temp1;
	//-------xy min vel-----------------
	pPara->MotionPara.MinLineVel = STARTVEL;	//temp2;

	//------转动--rotate vel-------- 
	temp2 = GetZMotorOneTimesPls();	// pps/one  自动定义时 电机一旋 2000 pps
	temp1 = pOrgVal->RotateVel/60.0* temp2 ;  //圈/分钟 -->unit: pps/s,
	vel	= GetMaxHeadZRotateVel(0);		//pps/s, HeadPara已初始化,否则出错. ?刀座 的最大旋转速度 pm->MaxRotateVel; // 初始化 最 大 旋转速度 (调默认参数用)
	if(temp1 > vel) temp1 = vel;								  
	pPara->MotionPara.RotateVel = temp1;	

//------加--------CUT ACC -------------------
	//------cut acc-------------
	Acc = m_Para.MotionPara.MaxLineAcc;	//大切割加速度
	temp1 = pOrgVal->Cutting_acc/Precision;	//mm/ss --> pps/s  1/10倍 切割加速度
	if(temp1 < LASER_ACC_N)	temp1 = LASER_ACC_N;
	if(temp1 > Acc ) temp1 = Acc;
	pPara->MotionPara.Cutting_acc = temp1;
	//-------empty acc------------
	Acc = m_Para.MotionPara.MaxLineAcc;	//最大切割加速度 m_Para.MotionPara.MaxabsAcc;	//
	temp1 = pOrgVal->Empting_acc/Precision;	//mm/ss --> pps/s  空走加速度(或暂停加速度)
	if(temp1 < LASER_ACC_N)	temp1 = LASER_ACC_N;
	if(temp1 > Acc ) temp1 = Acc;
	pPara->MotionPara.Empting_acc = temp1;
	//-------向心 acc ------------------
	Acc = m_Para.MotionPara.MaxRotateAcc;	//最大向心加速度
	temp1 = pOrgVal->racc/Precision;	//mm/ss --> pps/s  1/10倍 向心加速度
	if(temp1 < LASER_ACC_N)	temp1 = LASER_ACC_N;
	if(temp1 > Acc ) temp1 = Acc;
	pPara->MotionPara.racc = temp1;
	//------转动 acc-------------------
	Acc = LASER_ACC_N;	//GetZMotorMaxAcc();	//	//pps/ss 最大旋转加速度 	 m_Para.MotionPara.MaxLineAcc;	//最转动加速度
	temp2 = GetZMotorOneTimesPls();	// pps/one
	temp1 = pOrgVal->racc1/360.0 * temp2;	//  度/ss --> pps/s  1/10倍 转动加速度
	if(temp1 < LASER_ACC_N)	temp1 = LASER_ACC_N;
	if(temp1 > Acc ) temp1 = Acc;
	pPara->MotionPara.racc1 = temp1;

	///////////////////////////////////////////////////////////////////////////////
	if(pOrgVal->FlatUpDownSet.paravalue.floattype > 2000.0 ) pOrgVal->FlatUpDownSet.paravalue.floattype = 2000.0;
	if(pOrgVal->FlatUpDownSet.paravalue.floattype < -2000.0) pOrgVal->FlatUpDownSet.paravalue.floattype = -2000.0;
	pPara->DesignPara.FlatUpDownSet= pOrgVal->FlatUpDownSet.paravalue.floattype;  //平刀交叉量 max = 2cm;
	pPara->DesignPara.bENVMODE= pOrgVal->bENVMODE;		 //

	if(pOrgVal->SocketCNT > 4) pOrgVal->SocketCNT = 4;	//SocketCNT = 8; // 2016.12.11 change 4 to 8 
	if(pOrgVal->SocketCNT < 0) pOrgVal->SocketCNT = 0;	//SocketCNT = 0;
	pPara->BladeCNT = GetSetBladeCntBySocket(pOrgVal->SocketCNT); //取可设置的 刀具数;
	//刀座信息
	for(i=0;i<SOCKET_TOTAL_NUM;i++)  // 发布  所有, 包含从 
	{
		//pPara->DesignPara.Socket_Info[i].SocketbDir 		= pOrgVal->Socket_Info[i].SocketbDir ;  // Only use in change parameters	 
		//pPara->DesignPara.Socket_Info[i].SocketbReset 		= pOrgVal->Socket_Info[i].SocketReset ;	// Only use in change parameters 
		//pPara->DesignPara.Socket_Info[i] = pOrgVal->Socket_Info[i]; // 控 
		pPara->DesignPara.Socket_Info[i].BladeIndex[0] 		= pOrgVal->Socket_Info[i].BladeIndex[0];		    
		pPara->DesignPara.Socket_Info[i].BladeIndex[1] 		= pOrgVal->Socket_Info[i].BladeIndex[1];		    
		pPara->DesignPara.Socket_Info[i].BladeSocketOffsetX	= pOrgVal->Socket_Info[i].BladeSocketOffsetX;	 //unit:0.01mm				
	    pPara->DesignPara.Socket_Info[i].BladeSocketOffsetY	= pOrgVal->Socket_Info[i].BladeSocketOffsetY;	//unit: 0.01mm
		pPara->DesignPara.Socket_Info[i].BladeSocketAngle	= pOrgVal->Socket_Info[i].BladeSocketAngle*0.01 /360 *  HeadParaBlock[i].ZRotate ;// zFactor ;  //0.01度-->pps
		pPara->DesignPara.Socket_Info[i].Revised			= pOrgVal->Socket_Info[i].Revised; // not used ,  
		//pPara->DesignPara.Socket_Info[i].CtrModel	= pOrgVal->.Socket_Info[i].CtrModel ;  // 不 能 有 
	}

	//--------------------------------------
		//刀具信息
	for (i=0;i<BLADE_TOTAL_NUM;i++) // 发布 ConvertCutterInfoValueTo  m_Para,  pre_cut,post_cut 需计算转刀变化率 及限定范围 , 
	{   // 先初始化自己, 然后赋值到 m_Para 中 
		pOrgVal->Blade_Info[i].ChangeAnglePPs = PreAndPosRangeLimit(&pOrgVal->Blade_Info[i].Pre_cut,&pOrgVal->Blade_Info[i].Post_cut); //返回转动变化率
		//pOrgVal->Blade_Info[i].Pre_cutPPs = pOrgVal->Blade_Info[i].Pre_cut/Precision;	//mm --> pps
		pPara->DesignPara.Blade_Info[i]  = pOrgVal->Blade_Info[i];
		pPara->DesignPara.Blade_Info[i].downDeep2	= pOrgVal->Blade_Info[i].downDeep2;	// 改为 落刀深度补偿2 *0.01/Precision; //刀1\2\3\4直径,单位0.01mm ---> pps
		pPara->DesignPara.Blade_Info[i].BladeAngle		= pOrgVal->Blade_Info[i].BladeAngle;	// *0.01 * PI/180 * zFactor ;	  //界面unit:0.01度 值队隭轴正方向的夹角(单位:pps)			
		pPara->DesignPara.Blade_Info[i].UpSet			= pOrgVal->Blade_Info[i].UpSet /Precision;		  //unit:mm 落刀补偿	单位:PPS		
		pPara->DesignPara.Blade_Info[i].DownSet			= pOrgVal->Blade_Info[i].DownSet/Precision;		  //抬刀补偿mm	单位:PPS						
		pPara->DesignPara.Blade_Info[i].UpAngle			= pOrgVal->Blade_Info[i].UpAngle;	// * PI/180 * zFactor;		  //unit:度 单位:pps,步, 抬刀角度(斜刀时为
		pPara->DesignPara.Blade_Info[i].CenterOffset	= pOrgVal->Blade_Info[i].CenterOffset/Precision;  //  , 未用unit:mm 偏心?PPS			
		pPara->DesignPara.Blade_Info[i].bDir			= pOrgVal->Blade_Info[i].bDir;  // 是 否 需 要 转 ?		
		pPara->DesignPara.Blade_Info[i].PenDownAcc		= pOrgVal->Blade_Info[i].PenDownAcc/10.0;
		if(pPara->DesignPara.Blade_Info[i].PenDownAcc < LASER_ACC_N) pPara->DesignPara.Blade_Info[i].PenDownAcc = LASER_ACC_N;
		if(pPara->DesignPara.Blade_Info[i].MotionAcc < LASER_ACC_N) 	pPara->DesignPara.Blade_Info[i].MotionAcc = LASER_ACC_N;
		if(pPara->DesignPara.Blade_Info[i].MotionAcc > m_Para.MotionPara.MaxLineAcc	) pPara->DesignPara.Blade_Info[i].MotionAcc = m_Para.MotionPara.MaxLineAcc;

	}

	//--------扩展参数---------------------
	for(i=0; i< EXPANDSIZE*4; i++)
		pPara->ExpandPara[i] = pOrgVal->ExpandPara[i];
	//if(pPara->ExpandPara[9]<10) pPara->ExpandPara[9]= 0xFF;	// 全局落刀速度 <1cm/s 则设置 25.5cm/s 全局落刀速度最大

	//---------------笔座--红光--摄像头--参数--------------------------
	//pPara->DesignPara.Socket_Info[PENSOCKETNO].BladeIndex[0] = PENINDEX;
	//pPara->DesignPara.Socket_Info[PENSOCKETNO].BladeIndex[1] = PENINDEX;
	pPara->DesignPara.Socket_Info[PENSOCKETNO].BladeSocketOffsetX= pOrgVal->PenOffsetXY.xvalue.paravalue.floattype;		//笔距离笔座1的X轴的距离,单位0.01mm
	pPara->DesignPara.Socket_Info[PENSOCKETNO].BladeSocketOffsetY= pOrgVal->PenOffsetXY.yvalue.paravalue.floattype;		//笔距离笔座1的Y轴的距,ノ?.01mm
	//pPara->DesignPara.Blade_Info[i].UpAngle = 200.0*PI/180.0*zFactor;	//不抬笔 不用 已有
	pPara->DesignPara.Blade_Info[PENINDEX].MotionAcc = MachineCutting_acc; //画的加速 
	if(pPara->ExpandPara[70] != 0)  temp1 = pPara->ExpandPara[70]*8.0/Precision;	// units: 8mm ---> pps
	else							temp1 = MachineCutting_Vel;	// 0 为最大速度 
	if(temp1 > MachineCutting_Vel)  temp1 = MachineCutting_Vel;
	pPara->DesignPara.Blade_Info[PENINDEX].vel = temp1;	//画的速度 
	pPara->DesignPara.Blade_Info[PENINDEX].BeforeUpTime = 	(pOrgVal->ExpandPara[42]&0x0FF)*8;				//抬笔前等待时间,ms 
	pPara->DesignPara.Blade_Info[PENINDEX].AfterUpTime = 	(pOrgVal->ExpandPara[43]&0x0FF)*8;				//抬笔后等待时间,ms 
	pPara->DesignPara.Blade_Info[PENINDEX].BeforeDownTime = (pOrgVal->ExpandPara[44]&0x0FF)*8;			//落笔暗却?ms 
	pPara->DesignPara.Blade_Info[PENINDEX].AfterDownTime = 	pOrgVal->PenDownT.paravalue.inttype;		//落笔后等待时,ms 

	//红光偏移量 
	pPara->DesignPara.Socket_Info[REDLIGHTSOCKETNO].BladeSocketOffsetX= pOrgVal->RedLightOffsetXY.xvalue.paravalue.floattype;		//红光点距笔X轴的距离,单位0.01mm
	pPara->DesignPara.Socket_Info[REDLIGHTSOCKETNO].BladeSocketOffsetY= pOrgVal->RedLightOffsetXY.yvalue.paravalue.floattype;		//红光点距蔣轴的距离,单位0.01mm

	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].MotionAcc 		= pPara->DesignPara.Blade_Info[PENINDEX].MotionAcc 	;	
	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].vel 			= pPara->DesignPara.Blade_Info[PENINDEX].vel 		;		
	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].BeforeUpTime 	= pPara->DesignPara.Blade_Info[PENINDEX].BeforeUpTime; 			//抬笔前等待时间,ms 
	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].AfterUpTime 	= pPara->DesignPara.Blade_Info[PENINDEX].AfterUpTime ;				//抬笔后等待时间,ms 
	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].BeforeDownTime 	= pPara->DesignPara.Blade_Info[PENINDEX].BeforeDownTime ;	//浔是等奔?ms 
	pPara->DesignPara.Blade_Info[REDLIGHTINDEX].AfterDownTime 	= pPara->DesignPara.Blade_Info[PENINDEX].AfterDownTime 	;	//落笔后等待时间,ms 
	//视频偏移量 
	pPara->DesignPara.Socket_Info[CAMERASOCKETNO].BladeSocketOffsetX= pOrgVal->CameraOffsetXY.xvalue.paravalue.floattype;		//轴的距离,  0.01mm
	pPara->DesignPara.Socket_Info[CAMERASOCKETNO].BladeSocketOffsetY= pOrgVal->CameraOffsetXY.yvalue.paravalue.floattype;		//轴的距离,单 0.01mm
	pPara->DesignPara.CameraHigh   = pOrgVal->CameraHigh.xvalue.paravalue.floattype;

	pPara->DesignPara.Blade_Info[CAMERAINDEX].MotionAcc 	= pPara->DesignPara.Blade_Info[PENINDEX].MotionAcc 		;
	pPara->DesignPara.Blade_Info[CAMERAINDEX].vel 			= pPara->DesignPara.Blade_Info[PENINDEX].vel 			;	
	pPara->DesignPara.Blade_Info[CAMERAINDEX].BeforeUpTime 	= pPara->DesignPara.Blade_Info[PENINDEX].BeforeUpTime 	;		//抬笔前等待时间,ms 
	pPara->DesignPara.Blade_Info[CAMERAINDEX].AfterUpTime 	= pPara->DesignPara.Blade_Info[PENINDEX].AfterUpTime 	;			//抬笔后等待时间,ms 
	pPara->DesignPara.Blade_Info[CAMERAINDEX].BeforeDownTime= pPara->DesignPara.Blade_Info[PENINDEX].BeforeDownTime ;	//落笔前等待时间,ms 
	pPara->DesignPara.Blade_Info[CAMERAINDEX].AfterDownTime = pPara->DesignPara.Blade_Info[PENINDEX].AfterDownTime 	;	//落笔后等待时间,ms 

	// pOrgVal->.PenMaxvel; 最大笔速度,无用
	//-----------改变 SocketbDir-----SocketbReset--------
	{  // Only use int SaveAllParametets 
		int Index,bDir,headmodel;
		pPara->DesignPara.Socket_Info[4].SocketbDir = 0;	// 笔座不需要方向
		for(i=0;i<4;i++)
		{	// 复刀座时, 主 子 刀座只需一个刀座有方向则将 刀座定为有方向 
			headmodel = SocketHead(i);
			if(MAM_DHEAD == headmodel || NOHEAD == headmodel) { bDir = 0; }//NOHEAD, MAM_DHEAD 无方向, 无高度 
			else  // 有机头 , 非 MAM_HEAD 机头 的方向判 定 
			{
				Index = pPara->DesignPara.Socket_Info[i].BladeIndex[0];
				bDir = pPara->DesignPara.Blade_Info[Index].bDir ;
				if(!bDir)  // 无 方 向 
				{ 
					if(headmodel == PPTHEAD || headmodel == PTMHEAD || headmodel == PTMSHEAD) // MAM_DHEAD 无较, 无高度 
					{ // 复 刀 座  
						Index = pPara->DesignPara.Socket_Info[i].BladeIndex[1];
						bDir = pPara->DesignPara.Blade_Info[Index].bDir ; // 子刀座有方向 
					}
				}
			}
			pPara->DesignPara.Socket_Info[i].SocketbDir = bDir;
			pOrgVal->Socket_Info[i].CtrModel = pPara->DesignPara.Socket_Info[i].CtrModel	;  //use for pc manual pen high adjust.
		}
	}


	//----------new-----------------------
	pPara->MaterialDepth = pOrgVal->MaterialDepth ; 	//>=0; 材料厚度(刀),单 0.01mm
	pPara->JianShuBianjie= pOrgVal->JianShuBianjie;	//>=0; 减速度边界 单位：0.01mm
	pPara->GaoDu 		 = pOrgVal->GaoDu 		 ;	//>=30 第淮落刀时落刀深度    单位 0.01mm 
	//-----根据socket_info及 blade_info 的信息 初始化  ManualSocket 中的 bladeindex, spx-------
	IniManualsocketByBladeInfo(&m_Para); // 以 参数 socket_info及 blade_info 的信息 初始化 manualsocket中的 bladeindex, spx



	//-----function model control words------------
	ControlWordsToBits(&SpecialPara);	//将控制字分配到控制位中 
	//ConvertExpandFunc(pPara->ArcAgle);	//精度 将扩展功能变量送到控制位子中 ( 不能放在前面)
	//VibrationTimeDriverMint();		// laser  初始化 最小时间 并 响应 减振 时间 及 机头 加时间



	//--------兼容 old cutterserver highadjust-- 只 修改 pOrgVal-> 的 CtrModel --------
	CompatibleHighAdjust(pOrgVal);	// 兼容 old cutterserver highadjust, 旧 CutterServer 判断 CtrModel 来确定 是否能对刀.
	OSSchedUnlock();  // 
	//ESTOP0;
	DELAY_US(200000);
	refreshLaserPara();  // can't disable interrupt 初始化激光参数，初始化 飞行切割 参数


}

extern int GetMainSocketCnt(void);
//调用此函数前必须先初始化m_Para 
//该函数是  p 的默认参数
bool ReadParaFromMpara(BCutterParaInfo *p)
{
    int i;
	//float vel,Acc_1G;
	float Temp2;

	//-----added new----------
	//
	p->ArcAgle 		=   m_Para.ArcAgle;  //功能扩展, bit0 切割精度控制----
	p->SocketCNT 	= 	GetMainSocketCnt();	// 机头数 	//SocketCNT;
	//---------------------------------------------------
	p->PenNo.paravalue.inttype						= 1;	// SP 值 		
	p->PenNo.range.inttype							= 1;    //无 用	
	p->Mach_Org.xvalue.paravalue.floattype			= m_Para.MachinePara.Mach_Org_X;	// 0.01mm
	p->Mach_Org.yvalue.paravalue.floattype			= m_Para.MachinePara.Mach_Org_Y;	// 0;
	//步长因子
	p->XY_Factor.xvalue.paravalue.floattype			= 1000;     //实测值
	p->XY_Factor.xvalue.range.floattype				= 1000.0;	//预定值 比例计算
	//无用
	p->XY_Factor.yvalue.paravalue.floattype			= 1000;		//Y实测值
	p->XY_Factor.yvalue.range.floattype				= 1000.0;	//预定值
	//重新计算 步长因?
	XYFactorCalculate(&m_Para,p);

	//--------送料长度及压料时间---------------
	p->TransLen = m_Para.DesignPara.PlotLen/100.0;	//0.01mm --> mm
	p->TransT	= 3000.0;							//3s

	//----------速度----vel---------------
	//------xy empty vel------------------
	p->UnCutting_Vel = m_Para.MotionPara.UnCutting_Vel* Precision ;	   //空走速度mm/s <-- pps// 						 
	//--- xy cutting and trans vel---------------
	p->TransVel = m_Para.MotionPara.TransVel* Precision;
	p->Cutting_Vel = m_Para.MotionPara.Cutting_Vel* Precision; // pps/s -> mm/s
	//-------xy min vel-----------------
	p->MinLineVel = m_Para.MotionPara.MinLineVel* Precision; //pps/s -> mm/s
	//------转动--rotate vel-------- 
	Temp2 = GetZMotorOneTimesPls();	// pps/one
	p->RotateVel = m_Para.MotionPara.RotateVel/Temp2 * 60 ; //圈/分钟 <-- pps/s, 弧度脉冲数


//------加速度---------------------------
	//------cut acc-------------
	p->Cutting_acc = m_Para.MotionPara.Cutting_acc*  Precision ; //pps/ss --> mm/ss
	//-------empty acc------------
	p->Empting_acc = m_Para.MotionPara.Empting_acc*  Precision ; //pps/ss --> mm/ss
	//-------蛐?acc ------------------
	p->racc = m_Para.MotionPara.racc*  Precision ; //pps/ss --> mm/ss
	//------转动acc-------------------
	Temp2 = GetZMotorOneTimesPls();	// pps/one
	p->racc1 = m_Para.MotionPara.racc1/Temp2 * 360.0; // pps/ss   1/10倍

//-----------------------------------------------------------
	//计算对角线(垂直度)
	p->vert_duijiao_L_W.xvalue.range.floattype = m_Para.MachinePara.PPT3OffsetX ; //PPT3 //Temp1=1000.0f;//long
	p->vert_duijiao_L_W.yvalue.range.floattype = m_Para.MachinePara.PPT3OffsetY ; //PPT3 //Temp2=1000.0f;//width
	p->vert_duijiao_L_W.xvalue.paravalue.floattype= 0;	// 未用 (float)sqrt((Temp1*Temp1+Temp2*Temp2)); //待测对角线
	p->vert_duijiao_L_W.yvalue.paravalue.floattype=	Precision; // 精度 	(float)sqrt((Temp1*Temp1+Temp2*Temp2));
	p->verticalerror.paravalue.inttype=m_Para.MachinePara.verticalerror;     //圆补偿角  X轴的步长差,(保证垂直)
	p->verticalerror.range.floattype=1230; // 未用, 未保存 

	/*
	//间隙补偿   
	p->ClearanceXY1.xvalue.paravalue.inttype = 0;
	p->ClearanceXY1.xvalue.range.inttype=100;
	p->ClearanceXY1.yvalue.paravalue.inttype=2;//150;
	p->ClearanceXY1.yvalue.range.inttype=100;
	p->ClearanceXY2.xvalue.paravalue.inttype = 0;
	p->ClearanceXY2.xvalue.range.inttype=100;
	p->ClearanceXY2.yvalue.paravalue.inttype=2;//150;
	p->ClearanceXY2.yvalue.range.inttype=100;
	p->ClearanceZ1.xvalue.paravalue.inttype = 0;
	p->ClearanceZ1.xvalue.range.inttype=100;
	p->ClearanceZ2.xvalue.range.inttype=100;
	p->ClearanceZ3.xvalue.range.inttype=100;
	*/
	//以 m_Para  初化 p	
	p->MachineLen.paravalue.floattype				= m_Para.DesignPara.PlotLen;	
	p->MachineLen.range.floattype					= m_Para.DesignPara.PlotLen;	
	p->MachineWidth.paravalue.floattype				= m_Para.DesignPara.PlotWide;		
	p->MachineWidth.range.floattype					= m_Para.DesignPara.PlotWide;
	p->PenNo.paravalue.inttype						= m_Para.DesignPara.Blade_Info[PENINDEX].SP_number ;	//笔SP号
	p->PenOffsetXY.xvalue.range.floattype			= 5000; //5cm 范围
	p->PenOffsetXY.yvalue.range.floattype			= 6000; //6cm
	p->PenOffsetXY.xvalue.paravalue.floattype		= m_Para.DesignPara.Socket_Info[PENSOCKETNO].BladeSocketOffsetX; //m_Para.DesignPara.PenOffsetX/(100.0f);
	p->PenOffsetXY.yvalue.paravalue.floattype		= m_Para.DesignPara.Socket_Info[PENSOCKETNO].BladeSocketOffsetY;//m_Para.DesignPara.PenOffsetY/(100.0f);
	p->PenDownT.paravalue.inttype					= m_Para.DesignPara.Blade_Info[PENINDEX].AfterDownTime;	
	p->PenDownT.range.inttype 						= m_Para.DesignPara.Blade_Info[PENINDEX].AfterDownTime;	
	p->RedLightOffsetXY.xvalue.paravalue.floattype	= m_Para.DesignPara.Socket_Info[REDLIGHTSOCKETNO].BladeSocketOffsetX;	//光点距笔X轴的距离,单位0.01mm
	p->RedLightOffsetXY.yvalue.paravalue.floattype	= m_Para.DesignPara.Socket_Info[REDLIGHTSOCKETNO].BladeSocketOffsetY;	//红光点距蔣岬木嗬?单位0.01mm	
    p->RedLightOffsetXY.xvalue.range.floattype		= 5000;
	p->RedLightOffsetXY.yvalue.range.floattype		= 6000;
	p->Zrotates.paravalue.floattype					= GetZRotate();	// m_Para.MachinePara.ZRotate;			//周长值(STEP)
	p->Zrotates.range.floattype						= 1.0;
	p->CameraOffsetXY.xvalue.paravalue.floattype	= m_Para.DesignPara.Socket_Info[CAMERASOCKETNO].BladeSocketOffsetX;		// 单位0.01mm
	p->CameraOffsetXY.yvalue.paravalue.floattype	= m_Para.DesignPara.Socket_Info[CAMERASOCKETNO].BladeSocketOffsetY;		// 单位0.01mm
	p->CameraOffsetXY.xvalue.range.floattype		= 0 ;
	p->CameraOffsetXY.yvalue.range.floattype		= 0 ;

	p->CameraHigh.xvalue.paravalue.floattype	= m_Para.DesignPara.CameraHigh ;		// 单位0.01mm
	p->CameraHigh.yvalue.paravalue.floattype	= 0.0;		// 单位0.01mm
	p->CameraHigh.xvalue.range.floattype		= 0 ;
	p->CameraHigh.yvalue.range.floattype		= 0 ;

	
	p->FlatUpDownSet.paravalue.floattype			= m_Para.DesignPara.FlatUpDownSet;  //平刀交叉量
	p->FlatUpDownSet.range.floattype				= 100.0f;  //平刀交叉量
	p->bENVMODE										= m_Para.DesignPara.bENVMODE;	// 0;		 //V型刀眼开关	

	//-------刀座信息-----------
	for(i=0;i<SOCKET_TOTAL_NUM;i++)  // 读取 m_Para 
	{		
		p->Socket_Info[i] = m_Para.DesignPara.Socket_Info[i];	
		//p->Socket_Rang[i] = m_Para.DesignPara.Socket_Info[i];	
	}
	//刀具 		
	for (i=0;i<BLADE_TOTAL_NUM;i++) // ReadParaFromMpara 取数到 p
	{ 		
		p->Blade_Info[i] = 	m_Para.DesignPara.Blade_Info[i];  //是否需要转向	
		p->Blade_Info[i].PenDownAcc = m_Para.DesignPara.Blade_Info[i].PenDownAcc * 10;
		//p->Blade_Rang[i] = 	m_Para.DesignPara.Blade_Info[i];
	}
	//变换刀座及刀具的单位
	for(i=0;i<SOCKET_TOTAL_NUM;i++) // 读取 m_Para  SocketCnt 
	{
		//p->Socket_Info[i].BladeIndex[0]		= m_Para.DesignPara.Socket_Info[i].BladeIndex[0];		    
		//p->Socket_Info[i].BladeIndex[1]		= m_Para.DesignPara.Socket_Info[i].BladeIndex[1];		    
		p->Socket_Info[i].BladeSocketOffsetX	= m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetX;	 //unit:0.01mm				
		p->Socket_Info[i].BladeSocketOffsetY   = m_Para.DesignPara.Socket_Info[i].BladeSocketOffsetY;	//unit: 0.01mm
		p->Socket_Info[i].BladeSocketAngle		= m_Para.DesignPara.Socket_Info[i].BladeSocketAngle *  36000.0 / HeadParaBlock[i].ZRotate   ; // zFactor  pps-->0.01 度 
		//p->Socket_Info[i].DuiDaoGaoDu			= m_Para.DesignPara.Socket_Info[i].DuiDaoGaoDu;
	}

	for (i=0;i<BLADE_TOTAL_NUM;i++)  //ReadParaFromMpara 取数到 p 中 
	{ 
		p->Blade_Info[i].downDeep2	= m_Para.DesignPara.Blade_Info[i].downDeep2 ;	//改为 落刀深度补偿2 * Precision*100.0; //刀1\2\3\4直径,单位0.01mm  pps-->0.01mm
		p->Blade_Info[i].BladeAngle 	= m_Para.DesignPara.Blade_Info[i].BladeAngle;	//0.01度  /zFactor * 180/PI*100.0 ;	  //pps ->unit:0.01度 轮刀与X轴正方向的夹角(单位:pps)			
		p->Blade_Info[i].UpSet  		= m_Para.DesignPara.Blade_Info[i].UpSet*Precision;		  //pps-->unit:mm 落刀补偿	单位:PPS		
		p->Blade_Info[i].DownSet		= m_Para.DesignPara.Blade_Info[i].DownSet*Precision;		  //抬刀补偿mm	单位:PPS						
		p->Blade_Info[i].UpAngle 		= m_Para.DesignPara.Blade_Info[i].UpAngle;		//度  /PI * 180/zFactor;		  //unit:度 单位:pps,步, 抬刀角度(斜刀时为
		p->Blade_Info[i].CenterOffset	= m_Para.DesignPara.Blade_Info[i].CenterOffset * Precision;  // , 未用 unit:mm 偏心距:PPS			
		 //是否需要转向			
	}
	//----------默认笔压值---------------------------------
	for(i=0;i<4;i++)
	{
		if(i==0) 	
			p->penpressure[i].bPWM  	= 1;  //设控制方式
		else	
			p->penpressure[i].bPWM  	= 0;  //设控制方式
		p->penpressure[i].HLevelTime 			= 80;
		p->penpressure[i].FaillingPressure 		= 12;
		p->penpressure[i].NormalPressure		= 22;
	}	    

	//----------new-----------------------
	p->MaterialDepth = m_Para.MaterialDepth ; 	//>=0; 材料厚度(刀进到材料内的深度),单位 0.01mm
	p->JianShuBianjie= m_Para.JianShuBianjie;	//>=0; 减速度边界 单位：0.01mm
	p->GaoDu 		 = m_Para.GaoDu 	;	 	//>=30 第一次落刀时落刀深度    单位 0.01mm 


	//-----扩展参数------------------
	for(i=0; i<EXPANDSIZE*4 ; i++)
		p->ExpandPara[i] = m_Para.ExpandPara[i];	

	//----------------------

	return true;

}

// 初次写入参数到 eeprom 中 
void FirstWriteParaToEEprom(void) // 仅仅 EEprom 中无参数时才使用 , 有则覆盖原有参数 
{
	LoadDefaultPara();	//初始化m_Para,一定返回TRUE
	ReadParaFromMpara(&CutterValue_fix);	//以 m_Para 初 始 化 CutterValue_fix
	//bEEPromPara = 1; // 有参数 
	SaveFixToE2PROM();  // 仅仅 EEprom 中无参数时, 存 入 eeprom, 将 CutterValue_fix 参数写 入 EEPROm ParaSetValue_SavePara
}


extern void LCDShowCoor();
extern void ReadmaxDepthFromEEprom();	// 读入 ExternalData[101] 中 的 值 到 m_Para.maxPenDownDepth 中 
//extern void IniAngleKa();  // 初始角度限速系数
extern F32 Max14Vel;
extern F32 GetMachineMaxAcc_max15vel();

//F32 XBurstVel_vmax = 30000.0,YBurstVel_vmax = 30000.0, ZBurstVel_vmax = 50000.0;
//void GetMachineXYBurstVel(F32 *xpburstvel,F32 *ypburstvel,F32 *zpburstvel)
//{
//	//bk,sc-250k,sk-235k
//	//F32 tmp,tmp1;
//	int bkmode = 0; // 设 为 0 号
//	*xpburstvel = 3000.0;
//	*ypburstvel = 4000.0;
//	*zpburstvel = 10000.0;
//	switch(MachineModel)   // MaxRotateAcc 在 设置 向心加速度时 起作用。 限止最大向心加速度
//	{
//		case SC_MACHINE:
//		case GLK_MACHINE:	// 多 裁
//		case SC_TMACHINE: //SC_T
// 		case SK_MACHINE:
//		case PK2_MACHINE:  // 200K / 1m/s
//			*xpburstvel = 2500.0;
//			*ypburstvel = 3000.0;
//			*zpburstvel = 7000.0;
//			break;
//		case BK_MACHINE:
//			bkmode = GetBKMachineModel();// 取 BK 分 型 号
//		case BKM_MACHINE:
//		case TK_MACHINE:
//		default:
//			if(bkmode == 4)	{ // BK4
//				*xpburstvel = 3500.0;
//				*ypburstvel = 4200.0;
//				*zpburstvel = 12000.0;
//			}else if(bkmode == 2)		{
//				*xpburstvel = 3000.0;
//				*ypburstvel = 4000.0;
//				*zpburstvel = 9000.0;
//			}else{  // BKL,BK3,TK
//				//速度范围
//				*xpburstvel = 3000.0;
//				*ypburstvel = 4000.0;
//				*zpburstvel = 9000.0;
//			}
//			break;
//	}
//}
extern void iniLaser_PWM_para();
extern void SetTiDu_Vt(F32 StartDis_mm,F32 EndDis_mm,int startPercent,int endPercent,F32 vmaxpps,TiDuVar_vel *pTiDu);
extern void SetTiDu_Pwr(F32 StartDis_mm,F32 EndDis_mm,int startPermillage,int endPermillage,F32 vmaxpps,TiDuVar_Pwr *pTiDu);
extern int	bSaveGalvoZpara,bSaveGalvoXYpara ;

void IniMotionAndLoadPara(void) //KoryMotion_InitialMotion
{
	int nRet;

	//-------------------------------------
	KoryMotion_ini();  // m_stop, m_pause
    MotionInitialize();			// 初 始 化 运 动 控 制 卡 

    //------- 振镜 补偿点清 0
	memset(GalvoCompData,0,sizeof(GalvoCompXY)*4225 );	//振镜XY 4225个补偿点数据
	//ESTOP0;
	memset(GalvoCompZData,0,sizeof(U16)*289); // 振镜Z 289个补偿点数据
	//ESTOP0;
	//---------- 读 参 数, 参 数  内 存 映 射 一 定 会 成 ------------------
	OffIOVibration();   // 振 动 刀 关 (  到 铣 刀 ) 

	//--------------- 读 入 映 射 参 数 到 到 CutterValue_fix 中-------------------------
	EnableWRPara(0,0);	// 禁止 读写 参数  
    LoadDefaultPara();	// _Para,一定返回TRUE

    //------- 调入 3 梯度 的 初始 默认值 --TiDu_Vt,TiDu_Vt_E,TiDu_Pwr--------------
	iniLaser_PWM_para(); // 初始默认  laserPara,并 复制 fxhz,maxPwr,bDot,bFixmode,laserpwr 到 TiDu_Pwr 不写入 FPGA
	SetTiDu_Vt(10.0,10.0,10,10,200000.0,&TiDu_Vt); // 计算 TiDu_Vt;
	SetTiDu_Vt(10.0,10.0,10,10,1000000.0,&TiDu_Vt_E); // 计算 TiDu_Vt_E;
	SetTiDu_Pwr(50.0,50.0,200,200, MachineCutting_Vel,&TiDu_Pwr); // 计算 laser TiDu_Pwr

	//--------- 读入 eeprom 参数 ------------------
	ReadParaFromEEprom(&CutterValue_fix);	//若 bIniEEprom=0 则 nRet=0; initial cuttervalue from eeprom 读参数
	//--------读入 ExternalData[101]  深度 极 限值 ----------------------------
	ReadmaxDepthFromEEprom();	// 读入 ExternalData[101] 中 的 值 到 m_Para.maxPenDownDepth 中 
	//------参数量检测, 复用机头不能 装铣刀 ---------------------
	// 校正复刀座. 剐翫SP 程序 重 写 参数 , 防复原为 初始化数据 
	CorrectlyMutiHeadIndex(CutterValue_fix.Socket_Info); //Ｕ--PPT,PTM,PTMS 刀具索引号校正----

	//--- 其它参数检测 --------
	#define BINIPARA 0
	if((nRet=ParaCheck(BINIPARA,&CutterValue_fix)) != SUCCEED)  // 只锁住一次。 主程序 .  校验不成功 
	{
		ErrorChkSave(nRet);  // 保存出错码 
		ShowMessageA("Para CHK_ERR ");
		printf("\n Para CHK_ERR! ");
		DELAY_US(100000);	//100ms
		FlagRepDisp(nRet); // 参数 校验 不成功 , 锁住 直到 修改正确 
	}
	//------ PK2 检测 使用 485 通信, 强制 ExpandPara[200] = 6 --------

	//---------------------------------
	// 该 函数 有 pend 操作 , 会 出错 , 不能在 函数 外 采用 lock 操作 
	ConvertCutterInfoValueTo(&m_Para,UNNEEDMILLINGSPEED,&CutterValue_fix);	//Power up initional.  以CutterValue_fix 初始化 m_Para杏?并转为m_Para, 需初始 ,铣刀速度
	bSaveGalvoXYpara = 1; // 刷新FPGA 补偿参数
	SaveFixToE2PROM();  //fix-->eeprom. Power up initiional 存为一致,  存 入 eeprom, 将 CutterValue_fix 参数写 入 EEPROm ParaSetValue_SavePara

		Wfactor = WFACTOR;
	
	EnableWRPara(1,0);	// 可 读 禁止 写 参数  

	//-------ExternalData 参数 -----------------------
	if(!IsSavedDefaultPara()) Save_ReadDefaultToE2PROM(SAVEDEFAULTPARA,1); //第 1 次 无 参 数 时 的 保存,  第一次保存, 1表 第1次, 次需清0 
//	PenPressureAdjust(5,&CutterValue_fix);	//校正笔压 5 --- allpen
//	WritePenpressureToFPGA(5,&CutterValue_fix);//写入FPGA 5--allpen
	
	//---------------------------------
	CutterValue_buff = CutterValue_fix;  //  写入 CutterValue_buff 缓存， 以保 证 PC 同步 
	
	//GetAxisWdirection(); //  不需要，ConvertCutterInfoValueTo  call refreshLaserPara then call GetAxisWdirection 时会调用   根据 乘数值 确定 W_dir 的值
	//------------- 角 度 限 速 初 始 化 ----------- 
	//IniAngleKa();  // 角 度 限 速 初 始 化
	//GetMachineXYBurstVel(&XBurstVel_vmax,&YBurstVel_vmax,&ZBurstVel_vmax);
	
}



int bdebug=0;
int iniEEpromPara()  // Only machine set used. 初始 映射 与 m_Para, CutterValue_fix 
{
	//if(!bEEPromShadow) // 未映射 则 映射
	//	IniEEpromShadow();	//initialize eeprom ram shadow
    LoadDefaultPara();	// _Para,一定返回TRUE 
	if(!bEEPromShadow || !bEEPromPara){	// 映射 未成功 或无参数. 则写入 m_Para 默认参数 到 CutterValue_fix 中 
		ReadParaFromMpara(&CutterValue_fix);	//以 m_Para 初 始 化 CutterValue_fix  转换 CutterValue_fix 的单位
	}else 
		ReadParaFromEEprom(&CutterValue_fix);	// 从 eeprom 读到 CutterValue_fix 中 若 bIniEEprom=0 则 nRet=0; initial cuttervalue from eeprom 读参数

	//-- 不主动写 -----
	if(bdebug || !bEEPromPara)	{// 未存入参数. 仿真 修改参数时 使用. 强制 cpu 去写 CutterValue_fix. 映射 未成功 则写 eeprom 中 
		SaveFixToE2PROM();  //First one, Machine set used. 存 入 eeprom, 将 CutterValue_fix 参数写 入 EEPROm ParaSetValue_SavePara
		bEEPromPara = 1; // 有参数 
	}
	//以CutterValue_fix 初始化 m_Para中有 并转为m_Para
	ReadmaxDepthFromEEprom();	// 读入 ExternalData[101] 中 的 值 到 m_Para.maxPenDownDepth 中 
	//----校正复刀座. 防止新DSP 程序 重 写 参数 , 防复原为 初始化数据--参数量检测, 复用机头不能 装铣刀 ----
	//CorrectlyMutiHeadIndex(CutterValue_fix.Socket_Info); //Ｕ--PPT,PTM,PTMS 刀具索引号校正----
	//-该 函数 有 pend 操作 , 会 出错 , 不能在 函数 外 采用 lock 操作 以 CutterValue_fix 初始 m_Para --------
	//ConvertCutterInfoValueTo(&m_Para,UNNEEDMILLINGSPEED,&CutterValue_fix);	//  Machine mode set used 写入到 m_Para 中
	
	
	return bEEPromShadow;	// 1 成功. 0 ---失败 
}

//-----------故障码的读写-------------------------------------
//实现故障码的保存,6000为起始位置
//------------------------------------------------------------
unsigned int ErrorCodeDrage(unsigned int *pCutterValue,unsigned int *pData,bool b2CutVal)
{
	int len;
	unsigned int *pSource = pCutterValue;
	unsigned int *p = pData;
	//DataParaExchangeInt Fun1;


	//Fun1 = EEpromWriteOrReadChar;
	len = EEpromWriteOrReadChar(pSource,p,b2CutVal);
	return len;
}

//写指针及crc
void WriteErrCodePoint(void) // 将 出错码的 首尾指针 的 2 个影射区 写入 EEPROM 
{
	unsigned int len1;
	unsigned int Crc;
	int i;

	//写第1块指针及crc
	len1 = 6000;
	len1 += EEpromWriteOrReadInt(&ErrNewPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrNewPoint		
	len1 += EEpromWriteOrReadInt(&ErrFirstPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrFirstPoint
	Crc = 0;
	for(i=6000;i<len1;i++) //crc
	{
		Crc = crc_byte(Crc,EEpromBuffer[i]);
	}
	len1 += EEpromWriteOrReadInt(&Crc,&EEpromBuffer[len1],TOEEPROM);	//写入crc
	//写第2块指针及crc
	len1 += EEpromWriteOrReadInt(&ErrNewPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrNewPoint		
	len1 += EEpromWriteOrReadInt(&ErrFirstPoint,&EEpromBuffer[len1],TOEEPROM);	//写入ErrFirstPoint
	len1 += EEpromWriteOrReadInt(&Crc,&EEpromBuffer[len1],TOEEPROM);	//写入crc

}
//---------------------------------------
//读刚过去的一次出错码
//6012 --- 7000
unsigned int ReadLastErrCode(void) // 读上一次出错码 
{
	unsigned int err;
	if(ErrFirstPoint == ErrNewPoint) return 0;	//无错
	ErrorCodeDrage(&err,&EEpromBuffer[ErrReadPoint],TORAM);	//读入
	if(ErrReadPoint == ErrFirstPoint) return err;
	ErrReadPoint--;
	if(ErrReadPoint < 6012) ErrReadPoint = 7000;
	return err;
}
//读最近一次 error code
unsigned int ReadFirstErrCode(void) //读最近一次 error code
{
	unsigned int err;
	if(ErrFirstPoint == ErrNewPoint) return 0;	//无错
	ErrReadPoint = ErrNewPoint-1;
	ErrPageNo = 1;
	err = ReadLastErrCode();
	return err;
}
unsigned int GetErrorLength(void)
{
	int len;
	len = ErrNewPoint - ErrFirstPoint;
	if(len < 0) len += 1989;
	return len;
}

// 增加 出错码指针
void AddErrPoint() // 增加 出错码指针 
{
	ErrReadPoint = ErrNewPoint;	//向刚写入的误码 
	ErrNewPoint++;
	if(ErrNewPoint > 7000) ErrNewPoint = 6012;
	if(ErrFirstPoint == ErrNewPoint) ErrFirstPoint++;
	if(ErrFirstPoint > 7000) ErrFirstPoint = 6012;
}

//写入故障代码
//由主程序调用
int bMainErrWrite = 0;
unsigned int FunCode = 0;	// 功能码 , 0 表示无 
//unsigned int ErrCodebak=0;
//unsigned int FunCodebak=0;
//unsigned int ncodebak=0;
unsigned int bErrSave = 0;



void WriteErrorcodeBuftoEEropm() // WriteErrCodeA used in interrupt
{
	CPU_SR_ALLOC();
	int i;
//	unsigned int ncode;
//	if(!bEEPromShadow)		return;	// eeprom 不
//	if(bMainErrWrite)		return;	// 主程序 , 则暂时 不写 中断出错码
//	if(bInterruptErrSaved)	return;	//  则不
//	bInterruptErrSaved = 1;

	for(i=0;i<5;i++)
	{
		if(ErrorCodeBuf[ErrorBufHead].bUsed == 1 )
		{
			//--- 出错码 ----
			ErrorCodeDrage(&ErrorCodeBuf[ErrorBufHead].ErrCode,&EEpromBuffer[ErrNewPoint],TOEEPROM);	//写入
			AddErrPoint();	// 增加 出错码指针
			//---- 功能码 -----
			ErrorCodeDrage(&ErrorCodeBuf[ErrorBufHead].FunCode,&EEpromBuffer[ErrNewPoint],TOEEPROM);	//写入
			AddErrPoint();	// 增加 出错码指针
			//----状态码 ---
			ErrorCodeDrage(&ErrorCodeBuf[ErrorBufHead].ncode,&EEpromBuffer[ErrNewPoint],TOEEPROM);	//写入
			AddErrPoint();	// 增加 出错码指针
			//2.写入指针 与 crc
			WriteErrCodePoint();
			DisableInterrupt;
			ErrorCodeBuf[ErrorBufHead].bUsed = -1;
			EnableInterrupt;
		}
		ErrorBufHead++;
		ErrorBufHead %= 5;
		if(ErrorBufEnd == ErrorBufHead)	break;	// 已完成
	}

}

//写入 故障码
//由中断程序调用
int bUsedScicEEprom_thread = 0;
void WriteErrorcodeBuftoBuf(int errorcode)  // 中断程序 可以 调用
{
	ErrorCodeBuf[ErrorBufEnd].bUsed = 1;
	ErrorCodeBuf[ErrorBufEnd].ErrCode = errorcode;
	ErrorCodeBuf[ErrorBufEnd].FunCode = FunCode;
	ErrorCodeBuf[ErrorBufEnd++].ncode  = (dspstatus | 0x80);
	ErrorBufEnd %= 5;
	if(!bUsedScicEEprom_thread)
	{
		//ESTOP0;
		WriteErrorcodeBuftoEEropm();	// 不能调用 scic 线程前 则直接写
		return;
	}

	SetSem_Flg(1L<<27);	// 设置 写 缓存中的 出错 码
}


extern int 	bManual;	//手柄中


int GetMaxErrorPageNo() // 取最大出错码页码 
{
	int maxpageno;
	int len = GetErrorLength();
	maxpageno = len/30+1;  // 10出错码, 占用 30bytes
	return maxpageno;
}

int GetCurrentErrPageNo() // 取当前龃砺胍陈?
{
	int pointno;
	int maxpageno = GetMaxErrorPageNo();
	if(ErrPageNo > maxpageno) ErrPageNo = maxpageno;
	pointno = ErrNewPoint - (ErrPageNo-1)*30-1;
	if(pointno < 6012) pointno += 989;	// 定位 读 指 针 6011-->7000
	ErrReadPoint = pointno;
	return ErrPageNo;	// 返回 出错码页 
}

// 由 ,非中断程序 8004 + X4,Y4,Xbak4,Ybak4
//void OffsetOrginSave_A(bool bRead) // 保存相对原点 使用
//{
//	DataParaExchangeFloat Fun4;
//	F32 Xn,Yn,Xbak,Ybak;
//	unsigned int *p = &EEpromBuffer[8004];	// pData;
//
//	Xn = OffsetX;
//	Yn = OffsetY;
//	Xbak = -Xn;
//	Ybak = -Yn;
//	Fun4 = EEpromWriteOrReadFloat; //对EEprom僮?EEprom <--->ram
//	p += Fun4(&Xn,p,bRead); 		  	//转换
//	p += Fun4(&Yn,p,bRead); 		  	//转换
//	p += Fun4(&Xbak,p,bRead); 		 //转换
//	p += Fun4(&Ybak,p,bRead); 		 //转换
//	if(bRead == TORAM)	//读取相对原?
//	{
//		if(Xbak == -Xn && Ybak == -Yn)
//		{
//			OffsetX = Xn;
//			OffsetY = Yn;
//		}
//		else
//		{
//			OffsetX = 0l;
//			OffsetY = 0l;
//		}
//	}
//}

void OffsetOrginSave_Write() // 保存相对原点 使用
{
//#define WRITEEEPROM 0
//	OffsetOrginSave_A(WRITEEEPROM);
//#undef WRITEEEPROM
}

void OffsetOrginSave(bool bRead) // 保存相对原点 使用
{
//	if(bRead) {
//		OffsetOrginSave_A(bRead);
//	}else{
//		SetSem_Flg(1LL<28);	// 设 OFFSET EEPROM  写 标志
//	}
}

// 外部数据的存取 , index= 1~269, 0 无意议 
void ExternalDataRead_Write_A(int index,unsigned int *pS,int bRead)  // ExternalDataRead_Write 命令: WRITE_TO_EEPROM  向 eeprom 写入 读出 8bytes 字节 External Data
{
	DataParaExchangeInt Fun1;
	unsigned int *p ;	// < 22 单元时, 为 8021 地址 
	int addr;
	int i;
	//--------------------------------
	addr =  index;
	if(index <= 0)	return;	//
	if(index >= 145) 		{p = &EEpromBuffer[7002]; addr -= 145;}  // 修改地址
	else if(index >= 22)	{p = &EEpromBuffer[5004]; addr -= 22;}  // 145 < index > 22 单元时, 为 5004 地址
	else					{p = &EEpromBuffer[8021]; addr -= 1;} // index < 22 单元时, 为 8021 地址
	addr *= 8; // 每单元 8 bytes
	p += addr;	// 起始地址 
	Fun1 = EEpromWriteOrReadChar;
	if(index > 269)	return;	// 太大, 无 则返回  
	//--------------------------------------
	for(i=0;i<8;i++)
	{
		p += Fun1(&pS[i],p,bRead); 		  	//写入或读出
	}
}

void ExternalDataWrite(int index,unsigned int *pS)  //命令: WRITE_TO_EEPROM  向 eeprom 写入 读出 8bytes 字节 External Data
{
	int i;

	if(!bUsedScicEEprom_thread)
	{
#define WRITEEEPROMBUF	0
		//ESTOP0;
		ExternalDataRead_Write_A(index,pS, WRITEEEPROMBUF);	//  (ExternalEEpromBuf[ExternalEEpromHead].EEpromIndex ,ExternalEEpromBuf[ExternalEEpromHead].data ,WRITEEEPROMBUF);
		return;
	}
	//------ 初始成功 之后 的写 EEPROM
	ExternalEEpromBuf[ExternalEEpromEnd].bUsed = 1;
	ExternalEEpromBuf[ExternalEEpromEnd].EEpromIndex = index;
	for(i=0;i<8;i++)
	{
		ExternalEEpromBuf[ExternalEEpromEnd].data[i] = *(pS+i);	// 写入块数据
	}
	//------------------------
	ExternalEEpromEnd++;
	ExternalEEpromEnd %= 5;
	SetSem_Flg(1L<<26);	// 设置 写标志
}

void ExternalDataRead(int index,unsigned int *pS)  // 读 ，  命令: WRITE_TO_EEPROM  向 eeprom 写入 读出 8bytes 字节 External Data
{

#define READEEPROMBUF	1
	ExternalDataRead_Write_A(index,pS, READEEPROMBUF);	//  (ExternalEEpromBuf[ExternalEEpromHead].EEpromIndex ,ExternalEEpromBuf[ExternalEEpromHead].data ,WRITEEEPROMBUF);
#undef  READEEPROMBUF

}

void ExternalDataRead_Write(int index,unsigned int *pS,int bRead)  // ExternalDataRead_Write_A 命令: WRITE_TO_EEPROM  向 eeprom 写入 读出 8bytes 字节 External Data
{
	if(bRead)  	ExternalDataRead(index,pS);	// 读 eeprom extral
	else		ExternalDataWrite(index,pS);	// 写 eeprom extral
}

void ExternalDataBufToEEprom()  // ScibStrToScibOut 线程调用
{
	int i;
	for(i= 0; i< 5; i++)
	{
		if(ExternalEEpromHead == ExternalEEpromEnd) break;	//无数据
		if(ExternalEEpromBuf[ExternalEEpromHead].bUsed == 1) // 写入
		{
			ExternalDataRead_Write_A(ExternalEEpromBuf[ExternalEEpromHead].EEpromIndex ,ExternalEEpromBuf[ExternalEEpromHead].data ,WRITEEEPROMBUF);
			ExternalEEpromBuf[ExternalEEpromHead].bUsed = -1;
#undef  WRITEEEPROMBUF
		}
		ExternalEEpromHead++;
		ExternalEEpromHead %= 5;
	}

}




int bInterruptErrSaved = 0;	// 中 出错 码 保存用 
//------------------------------

//取所有刀座所配刀具序号
//返
int GetAllSocketBladeIndex(pBlade_Socket_Info_ pSocket,int *pBladeindex,int socketcnt) // 校验用 
{
	int i,cnt;
	int Bladeindex1,Bladeindex2;

	cnt = 0;
	//所有刀
	if(socketcnt > SOCKET_TOTAL_NUM)  socketcnt = SOCKET_TOTAL_NUM;
	if(socketcnt < 0)  				  socketcnt = 0;  // 只少 0 个 
	for (i=0; i<socketcnt ;i++)  //刀 座 , 最多 4 刀座 
	{	
		Bladeindex1 =  pSocket[i].BladeIndex[0];
		Bladeindex2 =  pSocket[i].BladeIndex[1];
		pBladeindex[cnt++] = Bladeindex1;
		if(Bladeindex2 != Bladeindex1) pBladeindex[cnt++] = Bladeindex2;
	}
	return cnt;
}

//序号相同检测使用
int SameCheck(pBlade_Info_ pBlade, int cnt,int *pBladeindex,int pensp)
{
	int i,j;
	int bladeindex,tmp1;
	int nRet;
	int spno;
	//----------------------------
	nRet = NO_SAME;
	if(cnt > BLADE_TOTAL_NUM)  	cnt = BLADE_TOTAL_NUM;
	if(cnt < 0)  				cnt = 0;  // 只少 1 个 
	for(i=0;i<cnt;i++)  // 用到的 刀具?
	{
		j = i+1;
		if(j >= cnt) break;
		bladeindex = pBladeindex[i];
		spno = pBlade[bladeindex].SP_number;
		if(spno == PENSP || spno == REDLIGHTSP || spno == CAMERASP) return SP_SAME; //刀不能使用笔 红光, 摄像头, 的SP 号 = 0
		if(spno == pensp) return SP_SAME; // 笔的SP号 = 0
	//------pen index check----------
		for(;j<cnt;j++) //
		{
			if(bladeindex == pBladeindex[j])	//index 相 同 
			{
				nRet = INDEX_SAME;
				return nRet;
			}
			tmp1 = pBladeindex[j];
			if(spno == pBlade[tmp1].SP_number) // sp 相 同  
			{
				nRet = SP_SAME;
				return nRet;
			}
		}	
	}
	return nRet;
}



#define NOTUSEDSP 248
//相同SP值检测
int IsSameSPCheck(pBlade_Socket_Info_ pSocket,pBlade_Info_ pBlade,int pensp,int socketcnt)
{
	int nRet;
	int *pBladeindex;
	int BladeIndex[10];
	int cnt,headcnt;

	//-----------只检测 0~3的 4个刀座 --------------------------
	// socketcnt 为已设置的刀 具个 数  
	headcnt = GetMainSocketCnt();	// 取 已设置 机头 个数 值 
	pBladeindex = BladeIndex;
	cnt = GetAllSocketBladeIndex(pSocket,pBladeindex,headcnt);	//socketcnt  // 校验 机头 换成刀具数 
	if(cnt > socketcnt)	cnt = socketcnt;	// 取小值 

	//-----------sp 与 序 号 相 同 检 测 -----------------
	nRet = SameCheck(pBlade,cnt,pBladeindex,pensp);

	if(nRet != NO_SAME)	//SAVE error
	{
		ErrorChkSave(nRet);	//save error
	}

	return nRet;
}

//--------------------------------
#define MAXOFFSETDISTANCE  50000.0	//units: 0.01mm 最大偏移量 50cm
#define MINOFFSETDISTANCE -20000.0	//units: 0.01mm 最小 20cm
//return SUCCEED, OVERMAXOFFSET	 OVERMINOFFSET			  
//-----所有刀座的偏移量检测-----------------
int BladeOffsetCheck(pBlade_Socket_Info_ pSocket,int setcnt)
{
	int i;
	int nRet;
	int cnt;

	nRet = SUCCEED;
	cnt = BladeMaxno-3;	
	if(cnt < 0)	cnt = 0;
	if(cnt > setcnt) cnt = setcnt;
	if(cnt > 4) cnt = 4;
	for(i=0;i<cnt;i++) //刀
	{
	//-------------x offset-------------------------------------
		if(pSocket[i].BladeSocketOffsetX > MAXOFFSETDISTANCE)
		{
			//printLONG("maxx:",(long)pSocket[i].BladeSocketOffsetX);			
			nRet = OVERMAXOFFSET;
			break;
		}
		if(pSocket[i].BladeSocketOffsetX < MINOFFSETDISTANCE)
		{
			//printLONG("minx:",(long)pSocket[i].BladeSocketOffsetX);			
			nRet = OVERMINOFFSET;
			break;
		}
	//-------------y offset-------------------------------------
		if(pSocket[i].BladeSocketOffsetY > MAXOFFSETDISTANCE)
		{
			//printLONG("maxy:",(long)pSocket[i].BladeSocketOffsetY);			
			nRet = OVERMAXOFFSET;
			break;
		}
		if(pSocket[i].BladeSocketOffsetY < MINOFFSETDISTANCE)
		{
			//printLONG("miny:",(long)pSocket[i].BladeSocketOffsetY);			
			nRet = OVERMINOFFSET;
			break;
		}
	}

	//-------------------------------------------------------------
	ErrorChkSave(nRet);	//save error
	return nRet;
}

//---斜切刀 一定为电机控制--------刀具 抬刀,落刀补偿量--------------------------
void VcutCtrModelCheck(BCutterParaInfo *pPara)	//  检测用 
{
	int i;
	int cnt,setcnt;
	U16 BladeIndex;
	U16 BladeNum;
	pBlade_Socket_Info_ pSocket = pPara->Socket_Info;
	pBlade_Info_		pBlade = pPara->Blade_Info;

	//--------------------------------------------------
	cnt = BladeMaxno-3;	
	if(cnt < 0)	cnt = 0;
	setcnt = pPara->SocketCNT;	// BladeCNT 取可设置的 刀具数;
	if(cnt > setcnt) cnt = setcnt;
	if(cnt > 4) cnt = 4;
	for(i=0;i<cnt;i++) //刀 最多 8 
	{
		BladeIndex = pSocket[i].BladeIndex[0];
		if(BladeIndex > MAXBLADEINDEX) BladeIndex = MAXBLADEINDEX;	//PENINDEX; 	// 设为笔, 最大刀具序号 索引号  
		BladeNum = pBlade[BladeIndex].BladeNum;
		//---斜切刀 一定为电机控制----有方向---------
		if(BladeNum == XIEDAO)	
		{
			if(pSocket[i].CtrModel != i) pSocket[i].CtrModel = i;
			pBlade[BladeIndex].bDir = 1; // 有方向 
			if(pBlade[BladeIndex].UpAngle > 30.0)	pBlade[BladeIndex].UpAngle = 30.0;
		}
		//-------刀具偏心, 抬刀,落刀补偿量---2016.5.18 CenterOffset 被禁用 -----------
		if(pBlade[BladeIndex].DownSet > MAXUPDOWNCOMSIZE) pBlade[BladeIndex].DownSet = MAXUPDOWNCOMSIZE;  //units: mm
		if(pBlade[BladeIndex].DownSet < -MAXUPDOWNCOMSIZE) pBlade[BladeIndex].DownSet = -MAXUPDOWNCOMSIZE; 
		if(pBlade[BladeIndex].UpSet > MAXUPDOWNCOMSIZE) pBlade[BladeIndex].UpSet = MAXUPDOWNCOMSIZE; 	//units:mm
		if(pBlade[BladeIndex].UpSet < -MAXUPDOWNCOMSIZE) pBlade[BladeIndex].UpSet = -MAXUPDOWNCOMSIZE; 
	}

}

int PenOffsetCheck(float offsetx,float offsety)
{
	int nRet;


	nRet = SUCCEED;
	//---------------笔 offset----------------------------
	//-------------x offset-------------------------------------
	if(offsetx > MAXOFFSETDISTANCE)
	{
		//printLONG("penmaxx:",(long)pSocket[PENSOCKETNO].BladeSocketOffsetX);			
		nRet = OVERMAXOFFSET;
	}
	if(offsetx < MINOFFSETDISTANCE)
	{
		//printLONG("penminx:",(long)pSocket[PENSOCKETNO].BladeSocketOffsetX);			
		nRet = OVERMINOFFSET;
	}
	//-------------y offset-------------------------------------
	if(offsety > MAXOFFSETDISTANCE)
	{
		//printLONG("penmaxy:",(long)pSocket[PENSOCKETNO].BladeSocketOffsetY);			
		nRet = OVERMAXOFFSET;
	}
	if(offsety < MINOFFSETDISTANCE)
	{
		//printLONG("penminy:",(long)pSocket[PENSOCKETNO].BladeSocketOffsetY);			
		nRet = OVERMINOFFSET;
	}
	ErrorChkSave(nRet);	//SAVE error
	return nRet;
}

//☆大深度，
F32 GetMaxHigh(int model) //units: 0.01mm
{
	float maxdepth;
	maxdepth = 60000.0;	//60cm, 18cm, units: 0.01mm
	return maxdepth;
}


//抬落高
int PenDownUpCheck(pBlade_Info_ pBlade,F32 MaterialDepth, F32 *GaoDu )
{
	int i;
	float maxdepth;
	//GaoDu //第一次落到离面高度
	if(MaterialDepth < 0.0 || *GaoDu<0.0 ) return OVERHIGH; //材料厚度有问题
	if(*GaoDu < 100.0)  *GaoDu = 100.0;		//最低 1mm
	maxdepth = GetMaxHigh(MachineModel);
	for(i=0;i<BLADE_TOTAL_NUM; i++)  // 4blade+pen 高度检测 
	{
		if(pBlade[i].PenDownDepth < 10.0) pBlade[i].PenDownDepth = 10.0;	//最小 落0.1mm
		if(pBlade[i].PenDownDepth > maxdepth) return OVERHIGH1;	//高度最大深度有问题
	}
	return SUCCEED;
}
//---------------------------
//Mach_Org.xvalue.paravalue.floattype
//MachineWidth.paravalue.floattype
//m_Para.MachinePara.MachineLen	
//m_Para.MachinePara.MachineWide	
//机械原点检测
int	MachineOrg_Check(BCutterParaInfo *pPara)	//F32 orgx,F32 orgy
{
	//F32 lenx,leny;

	
	if(fabs(pPara->Mach_Org.xvalue.paravalue.floattype) > m_Para.MachinePara.MachineLen ) 	return Mach_OrgOrMachineLenOVER;	//超出总长度
	if(fabs(pPara->Mach_Org.yvalue.paravalue.floattype) > m_Para.MachinePara.MachineWide) 	return Mach_OrgOrMachineLenOVER;	//超出总宽度
	if(pPara->Mach_Org.xvalue.paravalue.floattype < -40000.0) return Mach_OrgOVER;	//太小 40cm
	if(pPara->Mach_Org.yvalue.paravalue.floattype < -40000.0) return Mach_OrgOVER;	//太小 40cm
	 

	//lenx = pPara->Mach_Org.xvalue.paravalue.floattype + pPara->MachineLen.paravalue.floattype - 20000.0; //20cm
	//leny = pPara->Mach_Org.yvalue.paravalue.floattype + pPara->MachineWidth.paravalue.floattype - 20000.0; //20cm

	//if(lenx > m_Para.MachinePara.MachineLen) 	return Mach_OrgOrMachineLenOVER;	//超出总长度
	//if(leny > m_Para.MachinePara.MachineWide) 	return Mach_OrgOrMachineLenOVER;	//超出总宽度
	//if(pPara->Mach_Org.xvalue.paravalue.floattype < -30000.0) return Mach_OrgOVER;	//太小 30cm
	//if(pPara->Mach_Org.yvalue.paravalue.floattype < -30000.0) return Mach_OrgOVER;	//太小 30cm

	return SUCCEED;

}

// 清 RUSH GLKDRILL ?MILLING 冲孔的方向 
void CorrectlyBladeDir(BCutterParaInfo *p)  // PT3 一定有方向 , 否则方向不 正确  
{
	int i;
	//int bPT3Dir;

	//if(m_Para.ExpandPara[121] == 1)  bPT3Dir = 1; // 有 旋 转  则 有 方 向 
	//else							 bPT3Dir = 0;
	for (i=0;i<BLADE_TOTAL_NUM;i++)  // 刀具方向检测 
	{ 		
		if(p->Blade_Info[i].BladeNum == RUSH)		
		{
			p->Blade_Info[i].bDir = 0; //无转向 (旋转一)
			p->Blade_Info[i].UpAngle = 0.0;	//抬刀角 
		}
		if(p->Blade_Info[i].BladeNum == MILLING || p->Blade_Info[i].BladeNum == MILLING1 || p->Blade_Info[i].BladeNum == MILLING2 || p->Blade_Info[i].BladeNum == MILLING3)	p->Blade_Info[i].bDir = 0; //无转向 
		if(p->Blade_Info[i].BladeNum == GLKDRILL)	p->Blade_Info[i].bDir = 0; //钻孔无转向 
		if(p->Blade_Info[i].BladeNum == PT3_1 || p->Blade_Info[i].BladeNum == PT3_2 )	// 若 需 旋 转, 则 一 定 有 方 向  	
		{
			//if(bPT3Dir)	//PT3 需 设 方 向  
				p->Blade_Info[i].bDir = 1; // 则 设 有 方 向 
		}
	}
}


//void ExpandParaCorrectly(unsigned int *pExpandPara) // 对所有ExpandPara 参数纠正范围
//{
//	U16 vel;
//
//	if(pExpandPara[9]==0)  pExpandPara[9] = 10;	//全局落刀速度
//	if(pExpandPara[9] < 2) pExpandPara[9] = 2;	//-空落刀速度 vel > 2mm/s  units: mm/s
//	//if(pExpandPara[25] > 200) pExpandPara[25] = 200;	//units:0.3度 最大60度
//	//if(pExpandPara[26] > 200) pExpandPara[26] = 200;	//units:0.3度 最大60度
//	//if(pExpandPara[27] > 200) pExpandPara[27] = 200;	//units:0.3度 最大60度
//	//if(pExpandPara[28] > 200) pExpandPara[28] = 200;	//units:0.3度 最大60度
//	if(pExpandPara[47] == 0)	pExpandPara[47] = 1; //47  GLK 落刀时的振动速度
//	//if(pExpandPara[48] == 0)  pExpandPara[48] = 1;//48  ---255 // 真 空 压
//	//49  ---3	// 送料速度高位 ( 1 <= vel <= 1000)
//	//50  --- // 送料速度低位
//	vel = (pExpandPara[49]&0x0FF);
//	vel <<= 8;
//	vel |= (pExpandPara[50]&0x0FF);
//	if(vel < 1) vel = 1;
//	if(vel > 1000) vel = 1000;
//	pExpandPara[49] = ((vel>>8)&0x0FF);
//	pExpandPara[50] = (vel & 0x0FF);
//	//51  --- 1 --- 200 ---
//	if(pExpandPara[51] < 1) 	pExpandPara[51] = 1; 	// GLK 钻孔速度 1
//	if(pExpandPara[51] > 200) 	pExpandPara[51] = 200;
//	// 52 --- 1 --- 200 ---
//	if(pExpandPara[52] < 1) 	pExpandPara[52] = 1;	// GLK 钻孔速度 2
//	if(pExpandPara[52] > 200) 	pExpandPara[52] = 200;
//	//------------------------------------
//	if(pExpandPara[53] == 0)	pExpandPara[53] = 1; // GLK 磨刀的转动速度
//	if(pExpandPara[55] == 0)	pExpandPara[55] = 1; // GLK 过窗速度 1
//	if(pExpandPara[56] == 0)	pExpandPara[56] = 1; // GLK 过窗速度 2
//	// 57 --- 刀 智 能 灵 敏 度 0--- 31 -------
//	//if(pExpandPara[57] > 31)  pExpandPara[57] = 31;
//	if(pExpandPara[84] == 0)	pExpandPara[84] = 1; // GLK 钻孔速度 3
//
//
//}


//------ 交换 2 刀具位置 -----------
static void SwapBladeInfo(int index1,int index2,BCutterParaInfo *pPara)
{
	int i;
	Blade_Info_ BladeCarry; // 将 刀具值移到固定的位置
	// 实现交换
	BladeCarry 				  = pPara->Blade_Info[index2];
	pPara->Blade_Info[index2] = pPara->Blade_Info[index1];
	pPara->Blade_Info[index1] = BladeCarry;
	// 指针交换( 索引交换)
	for(i=0;i<4;i++)
	{
		if(pPara->Socket_Info[i].BladeIndex[0] == index1)		pPara->Socket_Info[i].BladeIndex[0] = index2;
		else if(pPara->Socket_Info[i].BladeIndex[0] == index2)	pPara->Socket_Info[i].BladeIndex[0] = index1;
		if(pPara->Socket_Info[i].BladeIndex[1] == index1)		pPara->Socket_Info[i].BladeIndex[1] = index2;
		else if(pPara->Socket_Info[i].BladeIndex[1] == index2)	pPara->Socket_Info[i].BladeIndex[1] = index1;
	}

}

//static int findBlade(int *Target,int Bladeno) // 找到 返回 1, 否则返回 0
//{
//	int i;
//	for(i=0;i<100;i++)
//	{
//		if(Target[i] == -20)		return 0;	// 未找到
//		if(Target[i] == Bladeno)	return 1;	// 找到
//	}
//	return 0; // 未找到
//}
#define MARKER_1 TINE1
#define MARKER_2 TINE1
#define UDT1	 TINE1
#define UDT2	 TINE1
/*
// 所有刀具 
static const int AllBlade[] = { 
	ROLL18MM	,TINE1		,ROLL40MM	,EOTBLADE	,TINE2,
	FLAT		,RUSH		,XIEDAO		,POTBLADE	,PENNO,
	DRILL		,DRTBLADE	,PUNCH1		,PUNCH2		,MILLING,
	CREASE		,MILLING1	,MILLING2	,MILLING3	,GLKDRILL,
	PT3_1		,REDLIGHTNO	,CAMERANO	,PT3_2		,TUWEN1BLADE,
	TUWEN2BLADE
	};
*/
//int DefaultBladeNum[] 	= {ROLL18MM,  TINE2	  ,	 TINE1,  EOTBLADE,  POTBLADE,  FLAT,  PUNCH1, PUNCH2,PENNO,REDLIGHTNO,CAMERANO }; //需与以上常量同步

static const int MAXON_DELTAUsedBlade[] =  { 
	TINE1		,TINE2		,EOTBLADE	,XIEDAO		,POTBLADE	,
	CREASE		,ROLL18MM	,ROLL40MM	,
	DRILL		,DRTBLADE	,PUNCH1		,PUNCH2		,MILLING,
	MILLING1	,MILLING2	,MILLING3	,GLKDRILL,
	TUWEN1BLADE	,TUWEN2BLADE,-20
	};
static const int PTMUsedBlade[] = { 
	PUNCH1		,PUNCH2		,PT3_1		,PT3_2		,FLAT,
	GLKDRILL	,DRILL		,CREASE		,TINE1		,EOTBLADE,	
	TINE2		,POTBLADE	,DRTBLADE	,
	TUWEN1BLADE ,TUWEN2BLADE,-20
	};
static const int PPTUsedBlade[] = {
	PUNCH1		,PUNCH2		,PT3_1		,PT3_2		,FLAT,
	GLKDRILL	,DRILL		,CREASE		,TINE1		,EOTBLADE, EOTDRILL,	-20
	}; //-20 终止符 
static const int SCTUsedBlade[] = {
	ROLL18MM	,ROLL40MM	,RUSH		,FLAT		,DRILL,
	GLKDRILL	,GLKDRILL	,PUNCH1		,PUNCH2		,PT3_1,
	PT3_2		,-20
	};
static const int GLKUsedBlade[] = {
	EOTBLADE	,POTBLADE	,DRILL		,GLKDRILL	,PUNCH1	,PUNCH2,-20
	};
//static const int PK2UsedBlade[] = {
//	TUWEN1BLADE	,EOTBLADE	,CREASE		,TUWEN2BLADE , POTBLADE  ,FLAT  ,TINE1	  ,TINE2  ,-20
//	};
static const int MillUsedBlade[]={
	MILLING		,MILLING1	,MILLING2	,MILLING3	 ,UDT1,	-20
	};
static const int MAM_DUsedBlade[]={
	MARKER_1	,MARKER_2	,UDT1,PENNO	,CAMERANO	,-20
	};

//---------- 8 SP 值, 根据 机头组默认值  ---------
static const int MAXON_DELTAUsedBladeSP[] =  { 
	TINE1SP		,TINE2SP	,EOTBLADESP	,XIEDAOSP
	};

static const int PPT_PTMUsedBladeSP[] = { 
	PUNCH1SP	,PUNCH2SP	,PT3_1SP	,PT3_2SP		,FLATSP,
	GLKDRILLSP	,DRILLSP	,CREASESP	,EOTDRILLSP
	};
static const int SCTUsedBladeSP[] = {
	ROLL18MM	,ROLL40MM	,RUSH		,FLAT	
	};
static const int GLKUsedBladeSP[] = {
	EOTBLADESP	,POTBLADESP	,DRILLSP	,GLKDRILLSP
	};
//static const int PK2UsedBladeSP[] = {
//	TUWEN1BLADESP,EOTBLADESP,CREASESP	,TUWEN2BLADESP  
//	}; 
static const int MillUsedBladeSP[]={
	MILLINGSP	,MILLING1SP	,MILLING2SP	,MILLING3SP
	};
static const int MAM_DUsedBladeSP[]={
	MARKER_1SP	,MARKER_2SP	,UDT1SP		,UDT2SP,
	UDTSP		,KISSCUT1SP	,KISSCUT2SP	,KISSCUT3SP
	};
//---------- dir 方向   ---------
static const int MAXON_DELTAUsedBladeDir[] =  { 
	1	,1	,1	,1
	};
static const int PPT_PTMUsedBladeDir[] = { 
	0	,0	,0	,0		,1,	0	,0	,1		
	};
static const int SCTUsedBladeDir[] = {
	1	,1	,0		,1	
	};
static const int GLKUsedBladeDir[] = {
	1	,1	,0	,0
	};
//static const int PK2UsedBladeDir[] = {
//	1,1,1	,1  
//	}; 
static const int MillUsedBladeDir[]={
	0	,0	,0	,0
	};
static const int MAM_DUsedBladeDir[]={
	0	,0	,0		,0,	0	,0	,0	,0
	};

void IniDefaultBladeByHead(Blade_Socket_Info_ *pSocket)	// 根据机 头初始化 默认刀具参数 , 序号同时初始化 
{
	int i,j,k;	
	int *defaultBlade,*defaultSp,*defaultDir;
	int headmodel;

	defaultBlade = &DefaultBladeNum[0];
	defaultSp	 = &DefaultSPnum[0];
	defaultDir	 = &DefaultDirNum[0];	//转方向标志
	
	//------ 初始前 4 刀  -------
	j = 0;
	for(i=0;i<4;i++)	// 铣刀座时, 必须配为 铣刀, socket0--0,1; socket1--2,3; socket2--4,5; socket3--6,7;
	{
		headmodel = SocketHead(i);
		switch(headmodel) // 机头对应 的 刀具
		{
		case MAXONHEAD:
		case DELTAHEAD: // 不符合要求的 以 CUT1 刀具号 取代 
		case ZRESETHEAD:
			k = i;
			defaultBlade[j] = MAXON_DELTAUsedBlade[k];
			defaultSp[j]	= MAXON_DELTAUsedBladeSP[k];
			defaultDir[j]	= MAXON_DELTAUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case PPTHEAD:  // 复
			k = i*2;
			defaultBlade[j] = PPTUsedBlade[k];
			defaultSp[j]	= PPT_PTMUsedBladeSP[k];
			defaultDir[j]	= PPT_PTMUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			j++; k++;	
			defaultBlade[j] = PPTUsedBlade[k];
			defaultSp[j]	= PPT_PTMUsedBladeSP[k];
			defaultDir[j]	= PPT_PTMUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case SCTHEAD:
			k = i;
			defaultBlade[j] = SCTUsedBlade[k];
			defaultSp[j]	= SCTUsedBladeSP[k];
			defaultDir[j]	= SCTUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case GLKHEAD: //GLKUsedBlade
			k = i;
			defaultBlade[j] = GLKUsedBlade[k];
			defaultSp[j]	= GLKUsedBladeSP[k];
			defaultDir[j]	= GLKUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case DELTAMILLHEAD:
		case DBLHMILLHEAD:  // MillUsedBlade
			k = i;
			defaultBlade[j] = MillUsedBlade[k];
			defaultSp[j]	= MillUsedBladeSP[k];
			defaultDir[j]	= MillUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case PTMHEAD:  //PTMNotUsedBlade
		case PTMSHEAD:
			k = i*2;
			defaultBlade[j] = PTMUsedBlade[k];
			defaultSp[j]	= PPT_PTMUsedBladeSP[k];
			defaultDir[j]	= PPT_PTMUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			j++; k++;	
			defaultBlade[j] = PTMUsedBlade[k];
			defaultSp[j]	= PPT_PTMUsedBladeSP[k];
			defaultDir[j]	= PPT_PTMUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case MAM_DHEAD: // MAM_DUsedBlade
			k = i;
			defaultBlade[j] = MAM_DUsedBlade[k];
			defaultSp[j]	= MAM_DUsedBladeSP[k];
			defaultDir[j]	= MAM_DUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		case BYMACHINEHEAD:	// 由机型指 定的机?
		default:
			k = i;
			defaultBlade[j] = MAXON_DELTAUsedBlade[k];
			defaultSp[j]	= MAXON_DELTAUsedBladeSP[k];
			defaultDir[j]	= MAXON_DELTAUsedBladeDir[k];	//转方向标志
			pSocket[i].BladeIndex[0] = j;
			pSocket[i].BladeIndex[1] = j;
			j++;	
			break;
		}
	}
}




// 取机头校验 工具地址 
//int * GetHeadRestricAddr(int Headmodel,int bSp) //返回 0 则失败 .  表非法(推荐刀具号), 0 表 无冲突.  机头约束 刀具号, 返回 约束号, 返回 0 表示不需修改
//{
//	switch(Headmodel)
//	{
//		// 0--RedLight;  1--PENNO; 7-FLAT; 8-RUSH; 41,43--PT3_1,2;   46--REDLIGHTNO; 47--CAMERANO 不能用
//		case MAXONHEAD:
//		case DELTAHEAD: // 不符合要求的 以 CUT1 刀具号 取代
//		case ZRESETHEAD:
//			return (int *)MAXON_DELTAUsedBlade;	// 在 非法 刀具 号 中找到. 1
//		case PPTHEAD:
//
//			return (int *)PPTUsedBlade;	// 找 则 合 刀  则返回 0
//		case SCTHEAD:
//
//			return (int *)SCTUsedBlade;	// 找到 则为 合法 刀具号 则返回 0
//		case GLKHEAD: //GLKUsedBlade
//
//			return (int *)GLKUsedBlade;	// 找到 则为 合法 刀具号 则返回 0
//		case DELTAMILLHEAD:
//		case DBLHMILLHEAD:  // MillUsedBlade
//
//			return (int *)MillUsedBlade;	// 找到 则为 合法 刀具号 则返回 0
//		case PTMHEAD:  //PTMNotUsedBlade
//		case PTMSHEAD:
//
//			return (int *)PTMUsedBlade;	// 是非法 刀具号 蚍祷?1
//		case MAM_DHEAD: // MAM_DUsedBlade
//
//			return (int *)MAM_DUsedBlade;	// 找到 则为 合法 刀具号 则返回 0
//		case BYMACHINEHEAD:	// 由机型指 定的机?
//			if(MachineModel == PK2_MACHINE)	// PK2
//			{
//
//				return (int *)PK2UsedBlade;
//			}else{	// 未知机型 出错
//			    ESTOP0;
//
//			    return (int *)MAXON_DELTAUsedBlade;
//			}
//		default:
//
//			return (int *)MAXON_DELTAUsedBlade;
//	}
////	return 0;
//}

// 根据 机头 限刀具 , 机头
//static bool HeadRestric(int Headmodel,int Bladeno) //返回 1 表非法(推荐刀具号), 0 表 无冲突.  机头约束 刀具号, 返回 约束号, 返回 0 表示不需修改
//{
//	int *pBlade = GetHeadRestricAddr(Headmodel,0);
//	if(!pBlade)	return 0;
//
//	if(findBlade(pBlade,Bladeno))	return 0;	// 找到 返回 0 , 成功, 否则返回 非法
//	return 1;	// 返回 失败 , 非法刀具
//}





//----------复用机头 子号 检测---------------
int MutiHeadCheck(BCutterParaInfo *pPara )  // 复用机头检测 
{
	//------ 复刀座判断 ----------
	int i;
	//int socketcnt = GetMainSocketCnt(); //   取 已设置 可配 机座数, 非刀具数
	for(i=0;i<4;i++)  // 主刀座 复用  PPT,PTM,PTMS, BladeIndex 一定 ,其它则一定相同 
	{
		if(SocketHead(i) == PPTHEAD  || SocketHead(i) == PTMHEAD   || SocketHead(i) == PTMSHEAD || MAM_DHEAD == SocketHead(i) )
		{
			if(pPara->Socket_Info[i].BladeIndex[0] == pPara->Socket_Info[i].BladeIndex[1] )  
				return INDEX_SAME;
		}
		else   // 非复用, 子号必须相等 
		{ pPara->Socket_Info[i].BladeIndex[1] = pPara->Socket_Info[i].BladeIndex[0]; }
	}
	return SUCCEED;
}

//---- 将刀具移到 与 socket 有固ü氐诘奈恢?socket0--0,1;socket1-2,3;socket2-4,5;socket3-6,7 ------
// 并以保留SP 填充 不需要的位置
//调用前必须 保证 复用机? 子座一定不等, 非复用, 子座一定相等--由 MutiHeadCheck() 保证, 否则出错--
void  CorrectlyToos(BCutterParaInfo *pPara)	//限止 铣刀 机头 一定只能 配置 成 铣刀,--- 校正 Tools 的索引, 根据机头 限止 刀具 号
{

	int i,BladeIndex1,BladeIndex2,no;
	//int HeadModel,nRet;
	int NoUsedSP = NOTUSEDSP;	// 皇用的 SP 值 

	//nRet = 0;
	for(i=0;i<4;i++) //1. 先 移 TOOLS 到 固定位?socket0--0,1;socket1-2,3;socket2-4,5;socket3-6,7  只支持 4 刀座 NOHEAD
	{
		//---1. 先 移 TOOLS 到 固定位置,socket0--0,1;socket1-2,3;socket2-4,5;socket3-6,7---
		BladeIndex1 = pPara->Socket_Info[i].BladeIndex[0];
		BladeIndex2 = pPara->Socket_Info[i].BladeIndex[1];
		// 主刀座 
		no = i*2; //主刀座 固 定位置 
		if(BladeIndex1 != no)	{ // 交换 刀具 移动 , 索引 会跟着修改
			ESTOP0;
			SwapBladeInfo(BladeIndex1,no,pPara);
			//if(BladeIndex1 == BladeIndex2) pPara->Socket_Info[i].BladeIndex[1] = pPara->Socket_Info[i].BladeIndex[0];
		}
		// 子刀座 
		if(BladeIndex1 != BladeIndex2)	// 有  子刀座 
		{
			no++;	// 子刀座 固 定位置 
			if(BladeIndex2 != no)	{ ESTOP0; SwapBladeInfo(BladeIndex2,no,pPara);}	// 刀 2 交换  移动 	,索引 会跟着修改
		} 
	}
	//------- 2. 将 子刀座 不用的 刀具以 保留 SP 填充 -------
	for(i=0;i<4;i++) // 只支持 4 刀座 NOHEAD , 设为 不使用 SP 值 
	{
		BladeIndex1 = pPara->Socket_Info[i].BladeIndex[0];
		BladeIndex2 = pPara->Socket_Info[i].BladeIndex[1];
		no = 2*i+1;
		if(BladeIndex1 == BladeIndex2)	// 非从 , 子刀座不需使用
			pPara->Blade_Info[no].SP_number = NoUsedSP++;

	}


	//return 1;  // 正确

}

//ret SUCCEED or other
int ParaCheck(int bSavePara,BCutterParaInfo *pPara ) //  只 检测  
{
	return SUCCEED;
//	int nRet;
//
//	nRet = SUCCEED;
//
//	//--- 复用机头 子  刀号 检测 ---------
//	nRet = MutiHeadCheck(pPara);
//	if(nRet != SUCCEED)		return nRet;
//
//	//---- 将刀具移到 与 socket 有固定关第的位置,socket0--0,1;socket1-2,3;socket2-4,5;socket3-6,7 ------
//	CorrectlyToos(pPara);
//
//	//------偏 移 检测---------------------
//	nRet = BladeOffsetCheck(pPara->Socket_Info,pPara->SocketCNT);
//	if(nRet != SUCCEED)		return nRet;
//	nRet = PenOffsetCheck(pPara->PenOffsetXY.xvalue.paravalue.floattype ,pPara->PenOffsetXY.yvalue.paravalue.floattype);
//	if(nRet != SUCCEED)		return nRet;
//	nRet = PenOffsetCheck(pPara->CameraOffsetXY.xvalue.paravalue.floattype ,pPara->CameraOffsetXY.yvalue.paravalue.floattype);
//	if(nRet != SUCCEED)		return nRet;
//
//	//---检测--配置的刀座中是否有sp值相等----pPara->SocketCNT  表示 刀具数 ------
//	nRet = IsSameSPCheck(pPara->Socket_Info,pPara->Blade_Info,pPara->PenNo.paravalue.inttype,pPara->SocketCNT);	//SocketCNT
//	if(nRet != SUCCEED)		return nRet;
//	if(!(bSpecialPCwrite && (dspstatus == DSPALARM || dspstatus == POWERUPSELFCHECK)))	// 不需写特殊参?
//	{
//		//----高度有效检测----------------------------
//		nRet = PenDownUpCheck(pPara->Blade_Info,pPara->MaterialDepth,&pPara->GaoDu ); // 只  检测
//		if(nRet != SUCCEED)		return nRet;
//		//----------幅度检测---------------------
//		nRet = MachineOrg_Check(pPara); // 只 检测
//	}
//	//------ 确保 RUSH , MILLING1 ,MILLING2 ,MILLING3 , GLKDRILL PT3 刀的方向标志----------------
//	CorrectlyBladeDir(pPara); // 只 检测
//	//-------刀具偏心距纠错----CenterOffset 2016.5.18 被禁用 ---------------
//	//BladeCenterOffsetCorrectly(pPara->Blade_Info);
//	//-------扩展参数限止-------------------
//	//ExpandParaCorrectly(pPara->ExpandPara);
//	//-------斜切刀--一定为电机控制------刀具偏心, 抬刀,落刀补偿量 限止------------
//	VcutCtrModelCheck(pPara); // 只 检测
//	//--------------------------------
//
//	return nRet;

}


//----------取刀具最大偏移量
void GetMaxSocketOffset(F32 *X,F32 *Y)  // units: 0.01mm
{
	*X = 0.0;
	*Y = 0.0;
}
//{
//	if(MachineModel == PK2_MACHINE){
//		*X = 500.0; // 5mm
//		*Y = 500;  // 5mm
//	}else{
//		*X = 15000.0; // 15cm
//		*Y = 15000.0; // 15cm
//	}
//}

// 刀座最大偏移值
void GetOrgAndSocketMaxOffset(F32 *x,F32 *y) //units: 0.01mm
{
	F32 dx,dy;
	//--------1. 移到原点---------------------------
	GetMaxSocketOffset(&dx,&dy);	//取最大刀座偏移量 units: 0.01mm
	// 参 数 设 置 的 原 点 
	*x =dx + MachineOrgx;	//units: 0.01mm
	*y =dy + MachineOrgy;
}
// 取 相对值, 参数使用 
void GetSocketOffset(int socketno,int subindex,F32 *X,F32 *Y)	//,F32 *Z)	//units:0.01mm
{

	F32 dx,dy;
	int Headmodel;

	//--------------------------
	if(socketno > MAXSOCKETINDEX)		socketno = MAXSOCKETINDEX;

	if(socketno < 0) 				socketno = PENSOCKETNO; 	// 笔座 
	dx = m_Para.DesignPara.Socket_Info[socketno].BladeSocketOffsetX;	//0.01mm
	dy = m_Para.DesignPara.Socket_Info[socketno].BladeSocketOffsetY;	//0.01mm
	Headmodel = SocketHead(socketno);	// m_Para.DesignPara.Socket_Info[socketno].SocketModel;
	if( Headmodel == PPTHEAD ||  Headmodel == PTMHEAD ||  Headmodel == PTMSHEAD || MAM_DHEAD == Headmodel)	//扩展 距离 ,含笔  
	{
		int xx,yy;
       	GetSubBladeOffset(subindex,socketno,&xx,&yy);	// Units: 0.005mm	
		dx += (xx/2.0);		// units:0.01mm
		dy += (yy/2.0);		// units:0.01mm
	}
	//----save------------
	*X = FtoINT(dx);
	*Y = FtoINT(dy);

	return;
}
extern int PenSubIndex;
// 距 离 光 电 的 位 置  取 当 前 原 点 偏 移 量 units: 0.01mm
void GetCurrentOrgOffset(F32 *px,F32 *py)  // 取当前原点偏移量 units: 0.01mm
{
	F32 dx,dy,dx1,dy1;
	F32 ddx,ddy;

	//--------1.先 移 最 大 偏 ?? --------------------------
	GetMaxSocketOffset(&dx,&dy);	// 定值 ( 不含 参数 偏移量) , units: 0.01mm 
	//----------2. 再 移 到 红 光  位 置   需减 ----------------------
	if(CurrentSubIndex != 1) CurrentSubIndex = 0;  // GetSocketOffset 会 自 动 判 断 是 否 是 PPT,PTM
	GetSocketOffset(CurrentSocketNo,CurrentSubIndex,&dx1,&dy1); // 刀具偏移量. 子索引为0, 取笔偏移量 //units: 0.01mm ,注: dz 不能用
	ddx = dx - dx1;
	ddy = dy - dy1;
	//---------3. 走 直 接 偏 移 量 ------------
	dx = ddx + MachineOrgx;	 // 全局 参数偏移量.
	dy = ddy + MachineOrgy;
	*px = dx;
	*py = dy;
}
void GetCurrentAbsPos(F32 *px,F32 *py)	// 取 当前笔 绝对 Absx 与 复位时 平移距离 dx 的和.   unit:0.01mm
{
	F32 dx,dy,absx,absy;
	GetCurrentOrgOffset(&dx,&dy);	// 取平移 距离 unit:0.01mm
	absx = Absx;	// pps 
	absx = absx * Precision * 100.0;	// pps-->0.01mm
	absy = Absy;
	absy = absy * Precision * 100.0;	// pps-->0.01mm
	*px = absx + dx;	// 化为绝对座标 
	*py = absy + dy;	// 化为绝对座标 
}

F32 ConvertParkXtoOffsetPPs(F32 ParkAbsX_01mm)	// 将 park 点绝对位置 换算成 相对值, 单位从 0.01mm->pps
{
	F32 curX,curY;
	F32 offsetX,xpps;
	GetCurrentAbsPos(&curX,&curY);	// 取 当前笔 绝对 Absx 与 复位时 平移距离 dx 的和 unit:0.01mm
	offsetX = ParkAbsX_01mm - curX;
	xpps = FtoINT(offsetX*0.01 /Precision); // 0.01mm-->PPS
	return xpps;
}
//----------------------------------------------------
extern void LockSelectHead(int SocketNo,int Tms);
extern BOOL SCRotateReset(void); 
extern int bInMainprog; // 进入主循环标志 
extern void	SaveLianDong(void);	// 保存联动标志 , 暂停用
extern void	SelHeadProc_A(int); // 联 动 	
extern bool BKM_LianDong(int bOn); // 设 BKM 联动信号
extern BkmCoor ResumLianDong(void);	// 还原联动 
extern U16 GetHighOrg(U8 no); //uints:0.01mm 取 机 头 高 度 原 点
extern int BladeHighMove(int manualsocketno,I32 du);  // 机 头 高 移 动  根 据 机 头 型 号 移动 ,  

// 参数４ use in save parameters 
// 移动到对应刀的相对位置 , 联动 ,且为 拖板 1, 2 的共同参数 
void ResumOrgPoint(F32 offsetx,F32 offsety,F32 offsetz)	//0.01mm z = pps , 一 定 联 动, 否 则 BKM 可 能 出 错 
{
	F32 newdx,newdy,newdz;
	//F32 dx1,dy1,dx2,dy2;
	F32 ddx,ddy,ddz;
	I32 X,Y,Z;
	int bDir;
	//int nRet = SUCCEED;

	//-------------------------------------------
	X = Absx;
	Y = Absy;
	Z = Absz;
	//-------------------------------------------
	GetCurrentOrgOffset(&newdx,&newdy);
	bDir = GetBladebDir(CurrentSocketNo,CurrentSubIndex); //  含笔座,红光,视频头等 
	newdz = GetCurrentAllAngle(); // 当 前  pps
	if(!bDir)	newdz = 0.0;  // 无方向即为 0 ,到 复位点 
	ddx = newdx - offsetx;	// 0.01mm
	ddy = newdy - offsety;	// 0.01mm
	ddz = newdz - offsetz;		//pps
	ddx = ddx/100.0/Precision;	//pps
	ddy = ddy/100.0/Precision;	//pps
	ddx = FtoINT(ddx);	// 	//pps
	ddy = FtoINT(ddy);	// 	//pps
	ddz = FtoINT(ddz);	// 
	if(ddx == 0.0 && ddy == 0.0 && ddz == 0.0) return ;	// 直 接 返 回 
	if((ddx != 0.0 || ddy != 0.0 ) && Absu != 0)  // 有移动需先У?
	{
		NoRetAllPenUp();	// 无地 ?, 报警标志入在LastErrorCode 中 
	}
		
	//------------- 移 动 到 对 应 刀 的 相 对 位 置 -------------------------------
//	if(HeadAlarmCheck() == SUCCEED)  //无警报
//	{
//	//-------------防运动时有障碍物---自动  ---------
//		if(ddx != 0.0 || ddy != 0.0 || ddz != 0.0)
//		{
//			F32 s;
//			F32 vel;
//			F32 acc = 200/Precision;	//0.2g
//			s = ddx * ddx;
//			s += ddy * ddy;
//			s += ddz * ddz;
//			//-------------限速-------防特定线长振动-------------------------
//			vel = s/0.1;	//0.1s
//			if(vel < STARTVEL) vel = STARTVEL;
//			if(vel > MachineUnCutting_Vel) vel = MachineUnCutting_Vel;
//			LineMove_Line3_DealBarrier(ddx,ddy,ddz,STARTVEL,vel,m_Para.bSacc,NOPAUSE,acc,NOCANCEL);
//		}
//		//-------恢复原座标---------------
//		Absx_val = X;
//		Absy = Y;
//		Absz = Z;
//	}
	else  // 有警报, 不 改座标 
	{
		Absx_val = X-(I32)ddx;
		Absy = Y-(I32)ddy;
		Absz = Z-(I32)ddz;
	}
	//ResumLianDong();	// 成对出现 , 还原联动 

}

//----------------------------------------------------
typedef struct short_ParaSave{
	F32 offsetx;	// 当 前 机 头 偏 移 量 
	F32 offsety;
	F32 offsetz;
	int bDir10;
	int bDir11;
	int bDir12;
	int bDir13;
	int bDir20;
	int bDir21;
	int bDir22;
	int bDir23;
	int bZChange[4];	// 机座 BladeSocketAngle  
	//int ExpandPara204;	// 检测 204 刀高度修改 
	//F32 Head1OffsetHigh[2];		// 2 托 板 机 头 1 高 度 
	//F32 Head1OffsetRotate[2];   // 2 托 板 机 头 1 方 向 units: 0.1度 

}PARASAVEMOTION,*PPARASAVEMOTION;  //  参数保存后, 需运动到位的值  

extern int BkmSingleHighMove(I32 du1,I32 du2) ; // BKM 单 托 板 高 度 移 动  


//-------------------------------------
PARASAVEMOTION lp;
void ParaToMotion()  // 移 动 机 头 到 新 参 数 位 置
{
	int bRst[4],bChangeDirx[4],headcnt;
	int CurrentHead_bak;
	int bDir1,bladesocket,i;
	PARASAVEMOTION lpx = lp;

	if(dspstatus == DSPALARM || !bInMainprog) return;	// 报 警 或 未 初 始 化 则 退 出 
	//------- 使 用 新 的 偏 移 量 x,y,z--------------------
	bRst[0] = bRst[1] = bRst[2] = bRst[3] = 0;
	ResumOrgPoint(lpx.offsetx,lpx.offsety,lpx.offsetz);  //x,y,z, z 刀具方向偏移量, 有 抬 刀 动 作
	DELAY_US(100000);	// 0.1S 
	//---------BKM 才 移 动 机 头 -----------------
	//if(!(BKM3))	HeadHighOrgChange(lp); // 移 动 到 高 度 原 点 
	//----------- BKM 托 板 方 向 移 动, BKM3 可 能 需 要   --------
	//HeadRotateOrgChange(lp);
	//--------------旋转方向 的改变与复位 , 会导致 SelectIOValue 与 CurrentSocketNo 不一致 --------
	headcnt = GetMainSocketCnt();    // 无 设置 机座 // 刀 座 数 , 非 刀 具 数 
	CurrentHead_bak = HeadGroupValue;		
	switch(MachineModel)
	{
//		case MANUALMODEL_MACHINE:
//			if(IsSKRotateFindHome)  goto SKRotateLoop;
//			else					goto SCRotateLoop;		
		case GLK_MACHINE:	// 多 裁 GLK 
		case SC_MACHINE:
		case SC_TMACHINE:	// 
//		case EK_MACHINE:	// SC,SCT,EK
//SCRotateLoop:  // -----不 可 配 置 机 头 的 复 位 -------   
		if((lpx.bDir20 || (MachineModel==GLK_MACHINE))  &&  lpx.bZChange[0] ) // GLK 机 座 标 0 偏 角 改 变
		{
			//bladesocket = FindBladesocketBymainsocket(MOTORSOCKET1);
			//groupio = GetHeadGroupValue(0,0);//选第一个机头 // 选择 IO 的值 	
			LockSelectHead(0,100);	//选第一个机头 , 自 动 同 步 运 动 
			//bDir = GetSocketbDir(mainsocket); 
			//if(bDir)	// GLK 一定 有方向 
			{	//-----Z轴复位---SC一定转------  
				printf("\n SC式 方向复位");
				if((SCRotateReset()) != SUCCEED)  // 刀 座 方 向 只 在 socket0 上, 并 复 位 后 直 接 转 到 位 
					printf("\n 方向失败!");
				else
					printf("\n 方向成功!");
			}
			break;
		}
		default:  // 设 置机头	
//SKRotateLoop:// --------可 配 置 机 头  的 复 位------- 		 		
		if(SocketHead(0) == MAXONHEAD) //  MAXON HEAD , 只需复位当前机头 
		{
			int bChangeDir = 0;
			switch(selectIO)
			{
				case 0:
				bChangeDir = (lpx.bDir20 && (!lpx.bDir10|| lpx.bZChange[0]));
				break;
				case 1:
				bChangeDir = (lpx.bDir21 && (!lpx.bDir11|| lpx.bZChange[1]));
				break;
				case 2:
				bChangeDir = (lpx.bDir22 && (!lpx.bDir12|| lpx.bZChange[2]));
				break;
				case 3:
				bChangeDir = (lpx.bDir23 && (!lpx.bDir13|| lpx.bZChange[3]));
				break;
				default:
				break;
			}
			if(bChangeDir)	// //从无方向改为需方向 需复位方向
			{
				bladesocket = GetManualSocketByIOvalue(selectIO);	// 根据 当前 IO 值  找到 对应的 manualsocketno
				BladeRotateResetA(bladesocket); // 保存 z,h 的0位偏差值  ,保证下次复位补偿时正确
			}
		}
		else  // 非 MAXON  , BKM3 时 只有 0 机头, 1,2,3设 
		{
			if(lpx.bDir20 && (!lpx.bDir10 || lpx.bZChange[0])) 	bChangeDirx[0] = 1;	// //从无方向改为需方向 需复位方向
			else												bChangeDirx[0] = 0;
			if(lpx.bDir21 && (!lpx.bDir11|| lpx.bZChange[1]))	bChangeDirx[1] = 1;	// // 从无方向改为需方向 需复位方向
			else												bChangeDirx[1] = 0;
			if(lpx.bDir22 && (!lpx.bDir12|| lpx.bZChange[2]))	bChangeDirx[2] = 1;	// //从无方向改为需方向 需复位方向
			else												bChangeDirx[2] = 0;
			if(lpx.bDir23 && (!lpx.bDir13|| lpx.bZChange[3]))	bChangeDirx[3] = 1;	// //从无方向改为需方向 需复位方向
			else												bChangeDirx[3] = 0;

			for(i=0;i<headcnt;i++)	// 最多 4 机头 复位 
			{
				if(bChangeDirx[i])
				{
					bRst[i] = 1;  // BKM 联 动 时 有 问 题  
					bladesocket = GetManualSocketByIOvalue(i);	// 根据 当前 IO 值  找到 对应的 manualsocketno
					BladeRotateResetA(bladesocket); //含机头有无检测及切换动作, 保存 z,h 的0位偏差值  ,保证下次复位补偿时正确
				}
			} 
			
		}
	}
	//---------- CurrentSocketNo 若 为 当 前 主 刀 座 需 要 需 移 动 偏 角,及 Absz 及 Absu 的 补偿-----------
	//groupio = GetHeadGroupValue(CurrentSocketNo,CurrentSubIndex);  // 查找 就为 IO 
	if(CurrentSocketNo < 4 && CurrentSocketNo != selectIO)	  // 在 设置 的 刀 具 栏  , 需 移 动 偏 角 
	{  // 当 前 机 头 锁 定 位 不 对    
		//bladesocket = FindBladesocketBymainsocket(CurrentSocketNo);
		if(HeadGroupValue != CurrentSocketNo) // 当 前 锁 定 机 头 变 化 了 则 纠 正  
		{	I32 zCom,hCom; // 此 处 变 化 量 zCom,hCom 无 用 .
			bladesocket = SocketToManualIndex(CurrentSocketNo,CurrentSubIndex); // 刀座号转换为 对应 CutterServer 的 刀具
			ChangeBladeTo(bladesocket,&zCom,&hCom); // zCom,hCom 无 用 .只切换不复位
		}
		//-------------- bRst 由 selectIO 定,  复 位 过, 旋 转 到 偏 角, Maxon 除外 ----------------
		if(bRst[CurrentSocketNo])	// 复位过 , 需 要 设 偏 角, 设置  偏 角 与 补 偿  
		{
			lpx.offsetz = GetCurrentAllAngle();	 // pps	//z 偏移 , 恢复用
			bDir1 = GetBladebDir(CurrentSocketNo,CurrentSubIndex);
			if(!bDir1) lpx.offsetz = 0.0; // 无方向
			lpx.offsetz -= Absz;	// Absz 中
			if(lpx.offsetz != 0.0) // 旋转
			{
				RotatePluseTo(lpx.offsetz); // 有 方 向 判 断, 转到 dz 处
				Absz = 0l;	// 已是 0点 
			}
		}		
	}
	else	// 非 刀 具 栏 , 不 需 移 动 偏 角 
	{	//----------SelectIOValue 已改动---------
		if(CurrentHead_bak != HeadGroupValue)
		{
			I32 zCom,hCom; // 此 处 变 化 量 zCom,hCom 无 用 .
			bladesocket = SocketToManualIndex(CurrentSocketNo,CurrentSubIndex); // 刀座号转换为 对应 CutterServer 的 刀具
			ChangeBladeTo(bladesocket,&zCom,&hCom);  // zCom,hCom 无 用 .只切换不复位
		}

	}
}

//------- 根据 penchg 标志 设最小深度 --------
void LeadHeadChg(U16 penchg,BCutterParaInfo *pPara) //根据 penchg 标志 设最小深度 -
{
	int i;
	U16 bladeindex = 0;
	for(i=0;i<4;i++)
	{
		if(penchg & (1<<i)) // 第 i 机头
		{
			bladeindex = pPara->Socket_Info[i].BladeIndex[0];
			if(bladeindex > 8) bladeindex = 8;
			pPara->Blade_Info[bladeindex].PenDownDepth = 1000.0;	// 改为 10ms
		}
	}
}

// PC 保 存 参 数 
volatile int bSaveParaMove = 0;	// 存 参数 时 需 移动

void SaveAllPara(BOOL ToEE,BCutterParaInfo *pOrgVal)	// Only used in normal para set PC 保存参数用. TSK 调用 . use in main, PPARASAVEMOTION lp  // 该程序若从运动程序中调用则出错 
{
	//int nRet;
	int bDir1; //bDir2;
	int bNeedMillingSpeed;
	int i;
	
	//--------- 参数  保存段, 在内存段  --------
	OSSchedLock();
	//---------------- 是 否 需 要 改 为 铣 刀 速 ?------------------------
	bNeedMillingSpeed = 0;
	if(bEnMilling && !bNoCBoard) // 改  铣 刀 速 度 
	{	
		U16 MillingSpeed1,MillingSpeed2,i,Bladeindex,millingindex;
		for(i=0;i<4;i++) // 1~4 , 共 4 把 铣刀 
		{
			Bladeindex = GetSocketBladeIndex(i,0);	// m_Para.Socket_Info[i].BladeIndex[0][0];
			millingindex = GetRovelParaNo(m_Para.DesignPara.Blade_Info[Bladeindex].BladeNum);	// 根据刀具号 取 旋转 功能号 
			if(millingindex == 5) 
				continue;
			MillingSpeed1 = GetMillingSpeedParaA(m_Para.ExpandPara,millingindex); // 取 铣 刀 速 度 值 
			MillingSpeed2 = GetMillingSpeedParaA(pOrgVal->ExpandPara,millingindex); // 取 铣 刀 速 度 值 
			if(MillingSpeed1 != MillingSpeed2)
			{
				bNeedMillingSpeed = 1;
				break;
			}
		}
	}
	//-------- 机 座 Z 偏 移 量, ( 机 器 最 多 4 个) 移 动 到 位 ------机座的方向偏移 需马上到位, 即使不是当前机座----------
	for(i=0;i<4;i++) // 机 . 机头偏移 Z 在 复位时会用 
	{ 
		F32 oldSocketAnglePPs,newSocketAnglePPs,DefferentZ;
		// 角度 偏转 值
		oldSocketAnglePPs = m_Para.DesignPara.Socket_Info[i].BladeSocketAngle; // pps
		// 机头 新 角度 偏转 值 
	 	newSocketAnglePPs = pOrgVal->Socket_Info[i].BladeSocketAngle*0.01 /360 *  HeadParaBlock[i].ZRotate ;
		DefferentZ = fabs(FtoINT(oldSocketAnglePPs-newSocketAnglePPs)) ; // 计算差值 
		lp.bZChange[i] = (DefferentZ >= 1.0) ? 1:0 ; // 保存是否改动 
	 }

	//-----当前机头 x,y,z 偏移量 -----------------
	GetCurrentOrgOffset(&lp.offsetx,&lp.offsety);  // x,y 偏 移 量 
	lp.offsetz = GetCurrentAllAngle();	 // 当 前 刀 具 方 向 偏 移 量,  pps	//z 偏移量 , 恢复用 , 红光返回 0 
	bDir1 = GetBladebDir(CurrentSocketNo,CurrentSubIndex);
	if(!bDir1) lp.offsetz = 0.0; // 无方向 , 无方向则清 0 

	//----  机 座 方 向 ---------------
	lp.bDir10 = m_Para.DesignPara.Socket_Info[0].SocketbDir;
	lp.bDir11 = m_Para.DesignPara.Socket_Info[1].SocketbDir;
	lp.bDir12 = m_Para.DesignPara.Socket_Info[2].SocketbDir;
	lp.bDir13 = m_Para.DesignPara.Socket_Info[3].SocketbDir;
	//lp.ExpandPara204 = m_Para.ExpandPara[204];	// 刀 导程 指定 
	//---- 导程 由 1-->0 , 修改对应深度 并提示 对刀, 0-->1 只提示对刀 -----
	if(m_Para.ExpandPara[204]  != pOrgVal->ExpandPara[204]) // 修改并提示 
	{
		U16 penv = (m_Para.ExpandPara[204] ^ pOrgVal->ExpandPara[204]);
		LeadHeadChg(penv,pOrgVal);	// 根据 penv 修改 落刀深度
		printf("\n Ufactor Chg! ");
		OSSchedUnlock();
		SetDSPAlarm(HEADLEADCHGWARN);  // 进入报警状态 
	}else{
		OSSchedUnlock();
	}
	//--------将新参数 发分到 m_Para 中----------------

	// 该 函数 有 pend 操作 , 会 出错 , 不能在 函数 外 采用 lock 操作 -----
	//if(m_Para.ExpandPara[2] != pOrgVal->ExpandPara[2] || m_Para.ExpandPara[3] != pOrgVal->ExpandPara[3])  // 比例不等 则 重写 补偿参数我
	//	bSaveGalvoXYpara = 1;// 需 刷新  FPGA 振镜参数

	ConvertCutterInfoValueTo(&m_Para,bNeedMillingSpeed,pOrgVal);	// Normal para set. 中间 有 pend 操作 , 会 出错 ，不能 全 锁 。 CutterValue_buff ---> m_Para中
	CutterValue_fix = *pOrgVal;

	//----------存入 EEPROM ------------
	//OSSchedLock();
	if(ToEE) SaveFixToE2PROM(); //Normal para set, Save to EEprom 
	//OSSchedUnlock();

	//------ 根据 参数移动段 -----------
	//------ 新 机座标方向 , 移动时不能 锁任务 -------------
	lp.bDir20 = m_Para.DesignPara.Socket_Info[0].SocketbDir;	// 从无方向转为有方向需复位
	lp.bDir21 = m_Para.DesignPara.Socket_Info[1].SocketbDir;
	lp.bDir22 = m_Para.DesignPara.Socket_Info[2].SocketbDir;
	lp.bDir23 = m_Para.DesignPara.Socket_Info[3].SocketbDir;

/*
	//------- 使 用  的 偏 移 量 , 移 动 到 位 --------------------
	ParaToMotion(&lp);  // 报 警  初 始 化 则 不 会 运 动
*/
	if(dspstatus == DSPIDLE)	bSaveParaMove = 1;  // 移动

	//------ 校正 CurrentIndex, CurrentBladeNum --------
	CurrentIndex = m_Para.DesignPara.Socket_Info[CurrentSocketNo].BladeIndex[CurrentSubIndex];
	currentBladeNum = m_Para.DesignPara.Blade_Info[CurrentIndex].BladeNum;

	//--------- 表 示 完 成 ---------------------
	SetFinish(1);	//设已完成 	
}

// 应 用 默 认 参 数 
void UseDefaultPara(int opera)
{
	int nRet;
	//--------------------------------------------------
	NoRetAllPenUp();	// 无返回 抬刀 , 报警标志入在LastErrorCode 中 
	ShowMessageA("Load default para");
	#define RESUMEDEFAULTPARA  0	// 恢 复 默 认 参 数  
	if(!opera)	// 0-- 调用 出厂参数, 1 -- 调用 默认参数 
	{
		nRet = Save_ReadDefaultToE2PROM(RESUMEDEFAULTPARA,0); // 恢 复 出厂 参 数  , 0 无用  
		if(nRet == TRUE)	goto OUTLoop; 	// 恢复默认参数成?, 则转出口 
	}
	//--------写 入 默 认 参 数 ---------------

    FirstWriteParaToEEprom(); // 写 入 默 认 参 数, 仅仅 EEprom 中无参数时才使?, 有则覆盖原有参数 


	XYFactorCalculate(&m_Para,&CutterValue_fix);  			// 计 算 x,y,xy 步 长   
	//-------笔压------
//	PenPressureAdjust(5,&CutterValue_fix);	// 校 正 笔 压  5 --- allpen
//	WritePenpressureToFPGA(5,&CutterValue_fix);// 写 入 FPGA 5--allpen
	
	//----使用新的偏移量--最大偏移量--maxxy--当前偏移?x,y,z------------------
OUTLoop:
//	STARTVEL_limit();	// 限定最小速度 
	bUseDefaultPara = 1; // 需 重 新 上 电  

}





//将笔压转  
int PushPenpressureTo(int penno,BCutterParaInfo *pSource,unsigned int *pBlock)//将笔压转换成字符串
{
	int len;
	unsigned int *p = pBlock;

	len = ParaDataDrage_Penpressure(penno,pSource,p,TOSENDPARA);
	return len;
}
//从 buf 数到 CutterValue_fix 中的 penpressure 中
unsigned int ReadPressureFromParaBuffer(int penno,BCutterParaInfo *pSource,unsigned int *pBlock)	//读pc的笔压到 CutterValue_fix中
{
	int len;
	unsigned int *p = pBlock;

	len = ParaDataDrage_Penpressure(penno,pSource,p,TOCUTTERVALUE);
	return len;
}

//-----------the end ------
//-----------the end ------
//-----------the end ------
//-----------the end ------
