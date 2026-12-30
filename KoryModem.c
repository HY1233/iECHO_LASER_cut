//----------------------------
//File: korymodem.c
// Devices: TMS320F2833x
// Author: wuyj, iechosoft technology Inc.
//korymodem程序及子程序都不能含有DELAY_US延迟程序,否则会递归出错
//---------------------------------------------

#include "..\include\F28335_cutter.h"				// Main include file
#include "filecom.h"
#include "include\Type_def.h"
//#include "include\CommandDataDef.h"
#include "extern_virtual_main.h"
#include "include\KeyValue.h"
#include "ShowMessage.h"
#include "kory_COMMAND.h"
#include "CutIOdef.h"
#include "ParaSet1.h"
//--------------------------
#include "Display_cut.h"
#include  <ucos_ii.h>   // 有 禁止 调度 的函数 调用
#include "KoryComm.h"
//#include <uCOS_Display.h>

extern void ResetToBootLoad();
//----------------------------------------------------
#pragma CODE_SECTION(KoryDataFillToXram_2,"RamFuncs");	// scia 接收中断子程序
//#pragma CODE_SECTION(ReceiveCutDataCRC_CHK,"RamFuncs");
//#pragma CODE_SECTION(SendDatasToSCIA_2_interrupt,"RamFuncs");
//#pragma CODE_SECTION(GetLongAsicII,"RamFuncs");
#pragma CODE_SECTION(SaveFileChar_Page, "RamFuncs"); //void SaveFileChar_Q(char cc) // 无页码检测与变换
#pragma CODE_SECTION(SaveFileChar_Q, "RamFuncs"); //void SaveFileChar_Q(char cc) // 无页码检测与变换
//#pragma CODE_SECTION(GetFileRamSpace_A, "RamFuncs"); // 取文件指针 距 最大值的 空间值 大小。
//#pragma CODE_SECTION(IsSaveFileChar_Q, "RamFuncs");
//#pragma CODE_SECTION(SameflagRamCopy_Q, "RamFuncs");
//#pragma CODE_SECTION(DefferentflagRamCopy_Q, "RamFuncs");

//-------------------------------------
#pragma DATA_SECTION(Bpcstr,"DisplayDataBlock");
#pragma DATA_SECTION(FileContent,"ExpandConstRam");

char FileContent[300]; // 演示用, 文件段 , 0x3004 段 不能改 deom
extern 	char PLCVerStr[16];
extern int bOscilloscope;
//extern I32 FileBytes_All;

void SaveTempPressureandSpeed(int);
 void SetSaveParaFlag();

 int bExpandPointMove = 0;
 extern U16 LaserPwr,LaserVel,bLaserOn,Fpga_XCoor,Fpga_YCoor;

#pragma DATA_SECTION(LogicData,"LogDataBlock")
#pragma DATA_SECTION(LogicDataXY,"LogDataBlock")
int LogicData[4][256]; //bReadLogicData
long LogicDataXY[3][203];
long GalvoX,GalvoW,GalvoBoth;
//----------------------------------------------
typedef struct _pcstrblock
{
	char pcstr[98];  // 最大 90 字符
	int cnt;		//字符数
}pcstrBlock,*ppcstrBlock;

pcstrBlock Bpcstr[pcstrSIZE]; //GetCoorStr 用,  实 时 发 送 专 用
char pcstrhead = 0;
char pcstrend = 0; 
int bHighAdjustPoint = 0;	// 自动对刀点点动
//int bTemplateParaChg = 0;	// 临时 实时参数修改 标志
int daopanPressure = 0;	// 		= val1[0];  //刀盘压力
int zhenkongPressure = 0; // 	= val1[1];	//真空压
int zhendongSpeed	= 0;  //	= val1[2];	//振动频率
int TempCutSpeed = 0;	// 临时切割速度
//F32 TempCutSpeedPPs = 0L; // 临时切割速度
int bFilehigh = 0,bFilehigh_read = 0;	// 文件高字节
//int fileloop = 0; //文件循环 trigger; 触发
extern int bWaitPC ;

//--------------------------------------------------
#define printf_interrupt(A)		ScibSendDataInInterrupt(A)



//--------------------------
extern void IncDataPoint_Page(unsigned char **p);
//extern int SetYalaopangPressure(int bDirect,int bUp); // 设置 压料盘压力
extern int ColdAirGun(int bOn); // ?/ 关 冷 气 枪 , 1---开, 0---关
extern void EOT_PWM_duty_immidiatly(UINT dutyx);  // 立即写 刀速度 PWM  最 高 3000
extern int IsFpga_PWM1_out();
extern int IsFpga_PWM2_out();
//extern int SetMoDaoPressure(int second,int bDirect);
extern int GetInt16Str(char *str,I16 value,int format);
extern I32 GetModaoJiao(int FaceNo,I16 *pmodaojiao );  // 取磨面 夹角
//extern int SetShaLunSpeed(int bDirect);  //设置砂轮速度
extern int GLK_MoDaoOnOff(int bDown); // 多 裁 磨 刀

//------------------------------------
extern int ctrbit[];
extern U16 SendFrame[300];
extern int bWaitPCSyn ;
extern int FunCode;
extern int CardModel;
extern OS_FLAG_GRP *Sem_Flg;
extern I32 lastFileDu,currFileAbsu;
extern 	F32 BrokeValue ;
extern	int TransIOLevel,bAutoCut;
//extern int bOverMoveEn;	// 超 切割 范围 移动 允许 标志
extern int bManualHighAdjust;	// 手动对刀 标志
extern U16 Glk_ki,Glk_ki_bak;		// 刀 智 能 AD	初--0x00
extern U16 Glk_nvac ;		//  真 空 度 AD 初--0x00
extern U16 Glk_states ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态
extern U16 Glk_limits ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态
extern U16 Glk_pvac ;  //   正 压 值
extern U16	Glk_manbiteKey;	//过 窗 键 值
extern U16	Glk_preKey;		// 预 留 键 值
//extern int bLianDong;
//extern I32 AZone,CZone,PCCZone,AZone1,AZone2,AZonePls,CZonePls,ABZone;	// Azone 为独立区, CZone 为 交汇区 ,units:0.01mm
//extern I32 Absxlast;
extern int BladeMaxno ;
extern int bAutoHigh[] ;		// 需  对刀 找高度 , 自动手动都可以
extern BOOL		bLastFileFinished;	//上次切割完成标志
extern int	bPsdsp[4];

//------------------------------
extern U16 	Glk_nvac_bak ;		// 负 压 值, 真 空 度 AD 初--0x00
extern U16 	Glk_states_bak ;	// 终 端 设 备 工 作 状 态 	0x00 --- 全 关 的 状 态
extern U16 	Glk_limits_bak ;	// 刀 具 位 置 状 态 0x00 --- 未 初 始 状 态
extern U16 	Glk_pvac_bak ;  //   正 压 值
extern U16	Glk_manbiteKey_bak;	//过 窗 键 值
extern U16	Glk_preKey_bak;		// 预 留 键 值
//extern U16  BKM_HeadNum;		// 机头选通号
//-----------------------------------
extern int bHighExpand_500;
extern BOOL bHighEnable;
extern int 	PageNo;			//分页数
extern int bManualPad;		//手操器标志
extern int bDigital;		//数字化仪状态标志 (键转换不同)
extern int bDigitaldisp ; //显示等取点标志
//extern char * SimulatePos; //红光仿真位置
//extern int bSendCoordinateToScia;
//extern int  bQiYuAdjust,bQiYuSet,bSetQiYuPos;

extern U16 CBoardMark;
extern int bCutterPlot;	//bCameraAdjust摄像头
extern int bEnCBoardInfo;  //
extern int PanelSerialNo;
extern int bPannelIni;	//读 手柄 版本号
extern  _ManualSocketIndex ManualSocketIndex[8]; // 手动时
extern int bSpecialParaWrite,bSpecialPCwrite,bResetPowerUp; // 特 殊 参 数 写 标 志

//----------------------------------------
extern char SciaTxMainBuf[SCICTXBUFSIZE];//向A 口 送 数 ,300
extern int bManual;
//extern unsigned int ParaSendBuffer[200];

//----------------------------------------
extern bool SetSP2Out(int sp2no,int bOn);	// 对 FPGA SP2 口操作 (共6个 IO 口)

extern int GetWordsToStr(char * target_str , U16 *pValue,int cnt) ;
extern int FetchGraphMapBoard();
extern INT8U SetSem_Flg(U32 flagbit);

extern void ErrorMessage(const char *str);	// 无完整性 限止, 显示出错 , 最多 25 字符
extern const char* Get_OSErrorStr(int errno);	// 取 errno 对应码的 字符串
extern void ReadAllMotorErrorCode(int);  // MotorsFlags
extern bool PCSetClrBybit(int val);	// 除 CLROUT4, 其它 对 FPGA CLR 口操作 (共6个 IO 口)
extern bool SetClrOut(int Clrno,int bOn);	// CLROUT1 信号 返回 0, 1,  Use in main 对 FPGA CLR 口操作 (共6个 IO 口)
extern 	bool	SelHeadProc(int x);	// 选中机头x
extern void ExternalDataRead_Write(int index,unsigned int *pS,int bRead);
//extern void SetQUEDataLen(receivebufferqueue * queue,int len);	// 设 本帧长度
extern bufferqueue *GetQueueEndPoint(receivebufferqueue * queue) ;
extern void WritePortSCIA_A(char *data,int lenx); // Use in interrupt 
extern void ScibSendDataInInterrupt(const char *data);
extern int GetHeadGroupValue(int socketno,int subindex);  // 取 OUT12,OUT20 的值, 选择IO的值
//extern int BeCanDMA3(char **data,int len);	// 能否使用 DMA3
extern int WriteFiledataToSaram(char *src,char *tar,Uint16 len);
//extern BOOL SetMillingSpeed(U16 *pspeed,int millindex,int bQuick);

//---------------------------------------------
extern int ZFMFunction(int bOn);	// 再覆膜 压下
extern void WritePortSCIB(char *data,int lenx);
extern int GetAsicIIValue(char * buf,unsigned long * pvalue ); //取 AcicII 16 的数值
extern int GetAsicIICharValue(char * buf,char * pvalue ); //取 AcicII 16 的数值
//extern BOOL IsSameSPCheck(pBlade_Socket_Info_ pSocket,pBlade_Info_ pBlade);
extern int ParaCheck(int bSavePara,BCutterParaInfo *pPara);
extern void UseDefaultPara(int opera);
extern 	void printf(const char * str);//向监视口显示信息,1次最多200字符
extern bool WritePenPressure(U16 penno,int HLevelTime,U16 FaillingPressure,U16 NormalPressure);
extern int PushPenpressureTo(int penno,BCutterParaInfo *pSource,unsigned int *pBlock);//将笔压转换成字符串
extern unsigned int ReadPressureFromParaBuffer(int penno,BCutterParaInfo *pSource,unsigned int *pBlock);
extern bool FreshParaFromMpara(BCutterParaInfo *p);
extern void ShowMessageA(char *str);
extern void GetDefferentSocketOffsetPPs(int currentsocket,int currentsub,int targetsocket,int targetsub,F32 *dx,F32 *dy); //ppsextern BOOL GetCurrentAreaWindingPos(F32 *AreaPos);	//返回 units:0.01mm
extern void QiYuADToExpandPara(U16 *ExpandPara); //设QiYuAD值到 ExpandPara中
extern BOOL GetCBoardInfo(int opera,CBoardInfomation *pInfo,BOOL bQuick);	//取 C 板信息
extern int GetByteStr(char *str,U16 value); //取8bytes 字符 symbol
extern void printfB(I16 value);
extern void printf2B(I16 value,int format);
extern void printf2C(I16 value,int format);
extern void QuickSetMillingSpeed(U16 *pspeed,int millingno);  // max 900us
extern int	GetPannelVersion();		//取 手操器版本号
extern F32 Getufactor(void);
extern F32 GetCurrentZfactor(void);
extern void BKMSetHeadSocketHighByExpand(int ); //use for BKM, headno=(1~4),socketno=(0~2), 取机头刀座高度 返回 units:0.01mm
extern void BKM_ManualAdjustHighDeal(U16 headno); // BKM 处理
extern void SetHeadSocketRotateByExpand(int ); //use for BKM,
//-------------added by wuyj 2012.07.24-----------
//extern bufferqueue *GetQueueHeadPoint();
//extern void MoveQueueHeadPoint(receivebufferqueue * queue);
extern char* IntConvertToStr(int crcx);
extern void WritePortSCIA(char *data,int lenx);
//extern void IncDataPoint(char **p);
extern void InsertKeyvalue(ELEMENT e,int Port); //插入键值
extern F32 FtoINT(F32 x);
extern int PushCutterValueTo(int ParaNo,BCutterParaInfo *pSource,unsigned int *pBlock);
extern int GetBytesToStr(char * target_str , U16 *pValue,int cnt); //将一数组转换成以","分隔的字符串

//---------------extern function---------------
extern void crc_byte_fifo(unsigned int);  // 单 字 节 求 CRC
//extern char* GetQUEDataP(receivebufferqueue * queue);
//extern int MoveQUEDataP(receivebufferqueue * queue);

//extern void ShowMessageTip( char* message,int sort);
//extern Incp SelectIncDataPoint(char **data,int len);
//extern  bool Parastore(unsigned char cc);
//extern void InitializePARAPoint(void);
extern void ConvertCutterInfoValueTo(CutterParaInfo *pPara,bool bMillingSpeed,BCutterParaInfo *pOrgVal);
//extern void ShowSocketInfo();
//extern long GetDataBufEmptyLen(void);  // 取 空 闲 空 间 长 度
extern void NewHpglFileRec_ini(void);  // 文 件 空 间 初 始 化
extern void HpglPowerUpIni(void);
extern void StrDisplay(int SCIx,char* str,int LineNo,BOOL bShadow);
//extern int ReadFlush_scia(char **p);

extern 	unsigned int ReadParaFromEEprom(BCutterParaInfo *p);
extern  unsigned int ReadParaFromParaBuffer(int ParaNo,BCutterParaInfo *pTarg,unsigned int *pBlock);


//---------extern variable----------------------
extern int DintCnt;	//interrupt count
//extern char SciaRxBuf[32];	//临时接收区
//Incp IncP = IncDataPoint;	 //only use in Xmodem and Korymodem 函数指针
//char *pPlotFile;	//使用指针,去掉copy过程
//char *lastpPlotFile;
extern unsigned char * DataEnd;
extern unsigned char * DataHead;
extern unsigned char PlotFileBuf[0x200];
//extern int repeatcutable;  //可重新切割标志,内存数据是完整的
extern int GetCharTimer;	//Get char time over timer,only use in xmode
extern int bKeyScanEnable; //key scan enable flag
extern volatile unsigned int crc_fifo;
//extern CutterParaInfo Para;   //子程序中的临时变量
//extern int  SCIB_Show_Leng;
//extern  char temp_SCIB[SCIBTXMAINBUFSIZE];//[200];baiyan0 
//extern BOOL m_bOrg;
//extern unsigned char m_strPassword[NAMEMAXSIZE];
//----------------------------------------------------------
//extern PapperData npapper,npapperRed;
//extern  int  parabytecount;
extern volatile int 	dspstatus;
extern SPECIALPARA 		SpecialPara,SpecialPara_buf; 	//硬件参数
//extern FileHpglData 	HpglVarBlock;   //解码的全局变量
extern volatile I16 	HeadGroupValue;	//当前机头
extern int  			AlarmStatus;	//记录 报警 时的当前哪一种报警
extern const char		VersionNum[10];	//版本号

//-----------loacal function-----------------
//bool readcommdata(char** buf,int *bufsize); 
void 	ResetHpglBuffer(void);
void	maxDepthRead_Write(int bRead);  // 从EEprom中 存入或读出 maxPenDownDepth 值
void	SavemaxDepthToEEprom(void);  // 从EEprom中 存入或读出 maxPenDownDepth 值
bool 	HPGLFull(void);

//---------loacal variable--------------------
int receive_frame_no,last_receive_frame_no;
#pragma DATA_SECTION(SciaRx_interrupt,"ReceiveBufferRam");
#pragma DATA_SECTION(SciaRx_main,"ReceiveBufferRam");
#pragma DATA_SECTION(SciaRxBlock_Expand,"ReceiveBufferRam")
#pragma DATA_SECTION(SciaRx_NotFile_cmd,"ReceiveBufferRam")
#pragma DATA_SECTION(SciaReceiveDataBuf1,"ReceiveBufferRam")
#pragma DATA_SECTION(SciaReceiveDataBuf2,"ReceiveBufferRam")
#pragma DATA_SECTION(SciaReceiveDataBuf3,"ReceiveBufferRam")



unsigned char SciaRxBlock_Expand[10];	//[SCIARX_EXPANDSIZE];	//QSCIARXBUFSIZE QSCIARXBUFSIZE
//unsigned char SciaRxRecData1[SCIARXBUFSIZE+4];  //2500
receivebufferqueue  SciaRx_interrupt ={0,0,{0,0}} ;  // 保 存 从 A 口 来 的 数 据 (中断用)
bufferqueue SciaRx_NotFile_cmd = {0,0,0,0,0};	// 非文件命令
unsigned char	SciaReceiveDataBuf1[SCIARXBUFSIZE+4];  //6100
unsigned char	SciaReceiveDataBuf2[SCIARXBUFSIZE+4];  //6100
unsigned char	SciaReceiveDataBuf3[250+4];  //250 SciaRx_NotFile_cmd

char  SciaRx_main[50]; // 未用  到 SciaRx_main. 因为直接使用了 SicaRx_interrupt. //512, 保 存 从 SciaRx_interrupt 来 的 数 据 , 转存用
//bufferqueue	 
BOOL 	Received;
//int   	Data_l;
//BOOL  	SOH_flag = 0,STX_flag = 0,ETX_flag = 0;
int   	KoryFormstart,receive_l,send_l;
int  	KorymodemStart;		//文件接收开始
int		CurrentSocket_bak=0,CurrentPenSubIndex_bak=0;	//当前刀具备份

//------------------------------------------------

BOOL bPumpOn,bAREAWIND,bExitAREAWIND,bAREAWINDEbad;
//unsigned int  ad_qiyu;
//float deltqiyu;
//char  bLastCmdOrFile;	// F 表示 文件应答, C 表示 命令应答 , 其它无意义
//------------compatible baiyan's communication--------------
BOOL 			bHPGLFULL = FALSE;
int   			bManuanPad=1;
int  			m_Table_Sort;//0--left,1--right,2--total
int 			bParaWrite;		//需要写参数
int				bNeedSavePara=0,bToEEprom=0;	//需要保存参数
//-----------------------------------------------------
Cutter2DPos 	PCPoint;		//点动座标 units: 0.01mm
BOOL 			bPointMove,bZPointMove;		//点动标志
int				CurrentSocket_bak;	//当前刀具备份
BOOL			bSimulate;		//仿真切割
int 			bNeedAutoHigh;  //自动对刀

//--------------------------------------------

//------------------------------------------------------------
//上电初始化
//------------------------------------------------------------
void KoryModemIni(void)	
{
	bHPGLFULL = FALSE;
//	KoryModemStep = 0;  //added by wuyj
	PCPoint.LxPos = 0l;
	PCPoint.LyPos = 0l;
	bZPointMove = bPointMove = 0;		//无点动
	bSimulate = 0;		//非仿真切割
	bNeedAutoHigh = 0;	//不需要自动对刀
	//bLastCmdOrFile = 0;		//无任何应答

	//-------------气域 ------------------------

    bPumpOn = bAREAWIND = bExitAREAWIND = bAREAWINDEbad = FALSE;//
//	deltqiyu = (1800.0/600.0)/0.025; //hpgl geshi 's size
	


	//----------------------------------------
  	last_receive_frame_no = -1;
	//HpglPowerUpIni();  //主程序已调用
	//InitializePARAPoint(); //ini pRead_para, pHPGL_para

	KorymodemStart = 0;  //文件接收开始标志
	bParaWrite = 0;		//写参数未开始
	bToEEprom = 0;	bNeedSavePara = 0;	//不需要保存参 //不需写 eeprom
	bHighEnable = 0;	//禁止调整高度

	ResetHpglBuffer();  //接收地址初始化
}

//----------------------------
//int IsMutexHigh()  // 检测互斥信号是否为 高
//{
//	if(1 == MutexIn)  	return 1;
//	else				return 0;
//}

//--------------仅中断程序调用------------------------------------
//void KoryModeIni_inINT(void)
//{
//	SOH_flag=FALSE;
//	STX_flag=FALSE;
//	ETX_flag=FALSE;
//	//KoryModeTimer = 0;
//}

//------------------
// return file len
long GetFileRemLen()	// 取文件 剩余长度   long GetFileRamSpace_A( const unsigned char *pFile,int bhigh)	// 取文件指针 距 最大值的 空间值 大小。
{
	long ramspace;
	ramspace = DataEnd - DataHead;
	if(ramspace < 0) ramspace += HPGLDATASIZE;
	return ramspace;
}
//-----------------------------------
// return empty length
long GetDataBufEmptyLen(void) // Only use interrupt
{
	long len;
	len = DataEnd - DataHead;
	if(len < 0) len += HPGLDATASIZE;
	len = HPGLDATASIZE - len;	//+lltest;
	return len;
}


bool HPGLFull(void)  // Use in interrupt and main 
{
	I32 len;
	
	len=GetDataBufEmptyLen();

	if(len <= (SCIARXBUFSIZE*2))
	{
         bHPGLFULL = TRUE;	     
	     return true;
	}
	else 
         bHPGLFULL = FALSE;	     

	return bHPGLFULL;

}

//--------------主程序调用-----------------------------
//------------------------------------------------------------


//接收地址初始化
void ResetHpglBuffer(void)
{
	//pPlotFile = PlotFileBuf;		//将DataEnd赋与pPlotFile;
	DataEnd = PlotFileBuf;
	DataHead = PlotFileBuf;		//initialize data point
	bFilehigh = 0;
	//SimulatePos = DataHead;
	//lastpPlotFile = pPlotFile;
	KorymodemStart = 0;      //未开始
}

extern void SciaReset(int x);  //scia reset
//--------------------------------------------
//kory文件接收,命令接收
// use in interrupt 
int sciaffrx = 23;
//int bReceiveError = 0;
//int bDatadeal = 0;
bufferqueue * KoryDataFillToXram_2()	// SCIA   (char *buf,unsigned int leng) // use in interrupt， use in interrupt, buf 为 SciaRxBuf
{
	int   i;
	bufferqueue * pReceive;
	//char* buf_t ;
	//char bufx[32];
	unsigned char RXBuff;
    static int nCount = 0;
	static int start = 0;

	int leng = SciaRegs.SCIFFRX.bit.RXFFST;
	if(0 == leng)	return 0;
	if(leng > 16)	{ ESTOP0;  leng = 16; }
	//for(i=0;i<leng;i++){
	//	bufx[i] = SciaRegs.SCIRXBUF.all;
	//}

	pReceive = GetQueueEndPoint(&SciaRx_interrupt);//取  pEnd 所指的 RecBuf 的地址 (300bytes)
	//针对SCA口的数据进行处理
	for(i=0;i<leng;i++)//while(leng_write != leng) //
	{
		RXBuff = SciaRegs.SCIRXBUF.all;	//bufx[i];	//SciaRegs.SCIRXBUF.all; 	//leng++;	//buf[leng++]; // 取数据 buf 实际为 SciaRxBuf
		// 包 头
		if(SOH == RXBuff )  // 帧刚开始
		{
			start = 1;  // 开始
			pReceive->Data_l = 0; // 数据长度 0
			nCount = 0;	// 无尾
		}
		// 包 尾
		if( start == 1 && ETX == RXBuff  ) // 帧尾 还有 5 bytes
		{
			nCount = 5;
		}
		// 数 据 填 充
		if(start == 1 && pReceive->Data_l < SCIARXBUFSIZE) // 300
		{
			pReceive->RecBuf[pReceive->Data_l++] = RXBuff;  // 已开始,有缓存则保存 , 包括 crc ,ETX
		}
		// 结 束 判 断
		if(nCount && 1 == nCount--)  // 最后一个字符则换另一组存贮, crc 接收
		{
			SciaRx_interrupt.receiveBuf[SciaRx_interrupt.pEnd].len =  pReceive->Data_l;	//保存数据长度
			nCount = 0;
			start = 0;

			//-------- 纠错 处理 --------------
			if(SciaRegs.SCIRXST.bit.RXERROR)  //if scia error ,do clear scia
			{
				SciaReset(0);
				SciaReset(1);
			}

			return pReceive;
		}
	}
	//-------- 纠错 处理 --------------
	if(SciaRegs.SCIRXST.bit.RXERROR)  //if scia error ,do clear scia
	{
		SciaReset(0);
		SciaReset(1);
	}
	return  (bufferqueue*)0;
}

extern void crc_byte_File(unsigned int datax0);
extern	volatile unsigned int crc_file;
//----------数据包检测------------------
//该函数用到了xmode的取数函数,因此在xmodem时,该函数需互斥(不能调用),否则可能出错
//注:未解决sram不够之问题,未解决停止问题及重新开始问题
//未解决时间溢出问题
//禁止korymodem时,不允许初始化内存,需由xmodem控制

//注: 不知道何时接收结束,结束需加入KorymodemStart = 0; 表示本次结束,下次可开始,内存可初始化
bool ReceiveCutDataCRC_CHK(bufferqueue *pReceive)	//(char * buf, int len, int *cmd,int *oper)	// use in interrupt
{
	int readnum;
	//-----------------------------
	unsigned int temp0,temp1,temp2;
	unsigned int receive_crc;

	//----------------------------------------------
	char * buf 	= (char *)pReceive->RecBuf;
	int len 	= pReceive->len;
	int *cmd 	= &pReceive->cmd;
	int *oper 	= &pReceive->opera;

	readnum = 0;
    //------------找发送头SOH---------------------
	readnum = 0;
	temp0=buf[readnum++];	//0
	while ( temp0 != SOH) 
	{
		temp0=buf[readnum++];	
		if(readnum >= len) 		return FALSE;	//无数据
	}
  //--------------get command-----------------------------
	crc_file=0;
	crc_byte_File(temp0);	 //纸谇骳rc,放入crc_fifo中
	temp0=buf[readnum++]; crc_byte_File(temp0); //1
	temp1=buf[readnum++]; crc_byte_File(temp1); //2
	if(temp0 > '9')	temp0 -= '7';
	else			temp0 -= '0';
	if(temp1 > '9') temp1 -= '7';
	else			temp1 -= '0';
	*cmd =(temp0<<4) + temp1; 
  //-------------find STX-----------------------------------
	temp0=buf[readnum++]; crc_byte_File(temp0); //3
	if(temp0 != STX) 			return FALSE;	//返回无数据

   //--------------读取帧号---操作码---------------------------
	temp0=buf[readnum++];  crc_byte_File(temp0); //4
 	temp1=buf[readnum++];  crc_byte_File(temp1); //5
	if(temp0 > '9')	temp0 -= '7';
	else			temp0 -= '0';
	if(temp1 > '9') temp1 -= '7';
	else			temp1 -= '0';
	*oper =(temp0<<4) + temp1; //取帧号

	//-----------crc calculate-------------------
	do{
		if(buf[readnum]== ETX || readnum >= len)	break;
		temp0 = pReceive->RecBuf[readnum++];
//		if(readnum < QSCIARXBUFSIZE)		temp0 = pReceive->RecBuf[readnum];
//		else								temp0 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//		if(temp0 == ETX || readnum >= len)	break;
//		readnum++;
		crc_byte_File(temp0);
	}while(readnum < len);
	temp0 = pReceive->RecBuf[readnum++];
//	if(readnum < QSCIARXBUFSIZE)		temp0 = pReceive->RecBuf[readnum];
//	else								temp0 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//	readnum++;
	crc_byte_File(temp0);
	//----------crc compare----------------------
	receive_crc = 0;
	temp2 = pReceive->RecBuf[readnum++];
//	if(readnum < QSCIARXBUFSIZE)		temp2 = pReceive->RecBuf[readnum];
//	else								temp2 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//	readnum++;
	if(temp2 > '9') temp0 = temp2 - '7';
	else			temp0 = temp2 - '0';
	receive_crc <<= 4;
	receive_crc += temp0;

	temp2 = pReceive->RecBuf[readnum++];
//	if(readnum < QSCIARXBUFSIZE)		temp2 = pReceive->RecBuf[readnum];
//	else								temp2 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//	readnum++;
	if(temp2 > '9') temp0 = temp2 - '7';
	else			temp0 = temp2 - '0';
	receive_crc <<= 4;
	receive_crc += temp0;

	temp2 = pReceive->RecBuf[readnum++];
//	if(readnum < QSCIARXBUFSIZE)		temp2 = pReceive->RecBuf[readnum];
//	else								temp2 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//	readnum++;
	if(temp2 > '9') temp0 = temp2 - '7';
	else			temp0 = temp2 - '0';
	receive_crc <<= 4;
	receive_crc += temp0;

	temp2 = pReceive->RecBuf[readnum++];
//	if(readnum < QSCIARXBUFSIZE)		temp2 = pReceive->RecBuf[readnum];
//	else								temp2 = pReceive->pExtraStr[readnum - QSCIARXBUFSIZE];
//	readnum++;
	if(temp2 > '9') temp0 = temp2 - '7';
	else			temp0 = temp2 - '0';
	receive_crc <<= 4;
	receive_crc += temp0;
	
	if(crc_file != receive_crc)	return FALSE;

	return TRUE;
}
//向A口发送
//length 为 data需送的长度
void SendDatasToSCIA_2(int cmd,int opera,int length,const char * data)  // 有锁 调度 ，
{//应答数据放在DSP缓存中发送参数读取则放在外部
	unsigned char *sendBuf;
	int j,L;
	unsigned char cc;
	char* px;


	//----------------------------------------
	OSSchedLock();	// 禁止调度
	sendBuf = (unsigned char *)SciaTxMainBuf;
	crc_fifo=0;
	L = 0;
	//-------首--------------------------------------
	cc=SOH; 	sendBuf[L++] = cc; crc_byte_fifo(cc);
	//------ 命 令 -------------------------------------
	cc = ((cmd>>4) & 0x0F);	//高 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_fifo(cc);
	cc = (cmd & 0x0F);		// 低 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_fifo(cc);
	//-------报文--------------------------
	cc=STX;		sendBuf[L++] = cc; crc_byte_fifo(cc);
	//-------操作码------------------------
	cc = ((opera>>4) & 0x0F);	// 高 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_fifo(cc);
	cc = (opera & 0x0F);		// 低 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_fifo(cc);
	//------内容-----//插入需保存的数据，并分批发送-----------------
 	for(j=0;j<length;j++)
	{
        cc = *data;
		data++;
		sendBuf[L++] = cc; crc_byte_fifo(cc);
		if(L== SCICTXBUFSIZE)
	    {
		   	WritePortSCIA((char*)sendBuf,L);
			L= 0;
	    }
	}
  	cc = sendBuf[L++] = ETX;  crc_byte_fifo(cc);
	if( L > SCICTXBUFSIZE-14)
	{
	    WritePortSCIA((char*)sendBuf,L);
	    L=0;
	}

	//---------crc----------------
	px = IntConvertToStr(crc_fifo);	//转换为`16进制ASCII
	for(j=0;j<4;j++) // 4 位
	{
		sendBuf[L++] = *px++; // 保存
	}

	//-------------------------------------------
	WritePortSCIA((char*)sendBuf,L);

	//-------- 开调度 -----------
	OSSchedUnlock();	// 开调度

}


//注: SCICTXBUFSIZE > SCIATXBUFINTERRUPTSIZE , 否则出错
#define SCIATXBUFINTERRUPTSIZE	200	//中断的缓存
void SendDatasToSCIA_2_interrupt(int cmd,int opera,int length,char * data) // Only use in interrupt
{//应答数据放在DSP缓存中发送参数读取则放在外部
	unsigned char *sendBuf;
	int j,L;
	unsigned char cc;
	char* px;
	unsigned char TxInterruptBuf[SCIATXBUFINTERRUPTSIZE+10];


	//----------------------------------------
	if(length > SCIATXBUFINTERRUPTSIZE)	return;	// 超长不能发送
	sendBuf=TxInterruptBuf;
	crc_file=0;
	L = 0;
	//-------首--------------------------------------
	cc=SOH; 	sendBuf[L++] = cc; crc_byte_File(cc);
	//------ 命 令 -------------------------------------
	cc = ((cmd>>4) & 0x0F);	//高 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_File(cc);
	cc = (cmd & 0x0F);		// 低 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_File(cc);
	//-------报文--------------------------
	cc=STX;		sendBuf[L++] = cc; crc_byte_File(cc);
	//-------操作码------------------------
	cc = ((opera>>4) & 0x0F);	// 高 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_File(cc);
	cc = (opera & 0x0F);		// 低 4 位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	sendBuf[L++] = cc; crc_byte_File(cc);
	//------内容-----//插入需保存的数据，-----------------
 	for(j=0;j<length;j++)
	{
        cc = *data; 
		data++;
		sendBuf[L++] = cc; crc_byte_File(cc);
	}
  	cc = sendBuf[L++] = ETX;  crc_byte_File(cc); 

	//---------crc----------------     
	px = IntConvertToStr(crc_file);	//转换为`16进制ASCII
	for(j=0;j<4;j++) // 4 位
	{
		sendBuf[L++] = *px++; // 保存
	}
	//-------------------------------------------
	WritePortSCIA_A((char*)sendBuf,L); 
}



char * GetCharAsicII(unsigned int opera) // 2 位 16 进 制 的 Asic
{
	static char tmpc[3];
	char cc;

	cc = ((opera>>4) & 0x0F);	//高4位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	tmpc[0] = cc;
	cc = (opera & 0x0F);		//低4位
	if(cc > 9)	cc += '7';
	else		cc += '0';
	tmpc[1] = cc; 
	tmpc[2] = 0;
	return tmpc;
}

//生成 AcicII 16 字符串
//char * GetLongAsicII(unsigned long opera) // 8 位 16 进 制 的 Asic
//{
//	static char tmpc[9];
//	char cc;
//	int i;
//	int bao;
//	
//	bao = 0;
//	i = 0;
//	cc = ((opera>>28) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>24) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>20) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>16) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>12) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>8) & 0x0F);	//高4位
//	if(bao || (cc != 0))
//	{
//		bao = 1;
//		if(cc > 9)	cc += '7';
//		else		cc += '0';
//		tmpc[i++] = cc;
//	}
//	cc = ((opera>>4) & 0x0F);	//高4位
//	if(cc > 9)	cc += '7';
//	else		cc += '0';
//	tmpc[i++] = cc;
//	cc = ((opera>>0) & 0x0F);	//高4位
//	if(cc > 9)	cc += '7';
//	else		cc += '0';
//	tmpc[i++] = cc;
//	tmpc[i] = 0;
//	return tmpc;
//}
//--------------------------------------------------

int GetLongStr(long xl, char *tmc) // tmc 需 10 位, 否则出错
{
	int i = sprintf(tmc,"%d",xl);
	return i;
}

//读编码器值, 操作码 1-x,2-y,3-z,4-u,5-v,6-w,7--x,y,z,u.8--x,y,z,u,v,w
char * GetEncoderStr(int opera,int *len)
{
	static char pc[60];
	I32	x,y,z,u,v,w;
	int j; 
	//char *p;

	 x = Encoder1;
	 y = Encoder2;
	 z = Encoder3;
	 u = Encoder4;
	 v = Encoder5;
	 w = Encoder6;

	//--------------------------------
	j = 0;
	switch(opera)
	{
		case 1:	//x
			//--------x----------
			j += sprintf(&pc[j],"%X,",x);
			//i= 0; p = GetLongAsicII(x);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 2:	//y
			//--------y----------
			j += sprintf(&pc[j],"%X,",y);
			//i= 0; p = GetLongAsicII(y);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 3:	//z
			//--------z----------
			j += sprintf(&pc[j],"%X,",z);
			//i= 0; p = GetLongAsicII(z);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 4:	//u
			//--------u----------
			j += sprintf(&pc[j],"%X,",u);
			//i= 0; p = GetLongAsicII(u);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 5:	//v
			//--------v----------
			j += sprintf(&pc[j],"%X,",v);
			//i= 0; p = GetLongAsicII(v);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 6:	//w
			//--------w----------
			j += sprintf(&pc[j],"%X,",w);
			//i= 0; p = GetLongAsicII(w);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;

		case 7:	//x,y,z,u
			//--------x----------
			j += sprintf(&pc[j],"%X,%X,%X,%X,",x,y,z,u);
			//i= 0; p = GetLongAsicII(x);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------y----------
			//i= 0; p = GetLongAsicII(y);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------z----------
			//i= 0; p = GetLongAsicII(z);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------u----------
			//i= 0; p = GetLongAsicII(u);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;

		default:
		case 8:	//x,y,z,u,v,w
			//--------x----------
			j += sprintf(&pc[j],"%X,%X,%X,%X,%X,%X,",x,y,z,u,v,w);
			//i= 0; p = GetLongAsicII(x);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------y----------
			//i= 0; p = GetLongAsicII(y);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------z----------
			//i= 0; p = GetLongAsicII(z);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------u----------
			//i= 0; p = GetLongAsicII(u);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------v----------
			//i= 0; p = GetLongAsicII(v);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------w----------
			//i= 0; p = GetLongAsicII(w);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
	}
	//pc[j++] = ',';
	//pc[j] = 0;
	*len = j;
	return pc;
}

// FPGA 状态 值
// opera 1-FpgaErr,2-Motor12,34,56,3-EmgOlsPaus,4-EndoerConfigX2U,5-FpgaIOStatus  
char * GetFpgaStr(int opera,int *len)
{
	static char pc[30];
	int j;
	//char *p;

	//--------------------------------
	j = 0;
	switch(opera)
	{
		case 6:	//Fpga version
			//--------FpgaVersion ----------
			j += sprintf(&pc[j],"%hX,",FpgaVersion);
			//i= 0; p = GetLongAsicII(FpgaVersion);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 1:	//FpgaErr
			//--------FpgaErr----------
			j += sprintf(&pc[j],"%hX,",FpgaErr);
			//i= 0; p = GetLongAsicII(FpgaErr);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 2:	//Motor123456
			//--------Motor12----------
			j += sprintf(&pc[j],"%hX,%hX,%hX,",Motor12Status,Motor34Status,Motor56Status);
			//i= 0; p = GetLongAsicII(Motor12Status);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------Motor34----------
			//i= 0; p = GetLongAsicII(Motor34Status);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			////--------Motor56----------
			//i= 0; p = GetLongAsicII(Motor56Status);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 3:	//EmgOlsPause
			//--------EmgOlsPause----------
			j += sprintf(&pc[j],"%hX,",EmgOlsPause);
			//i= 0; p = GetLongAsicII(EmgOlsPause);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		case 4:	//EncoderSetandX2U
			//--------EncoderSetandX2U----------
			j += sprintf(&pc[j],"%hX,",EncoderSetandX2U);
			//i= 0; p = GetLongAsicII(EncoderSetandX2U);
			//while(p[i] != 0)
			//{
			//	pc[j++] = p[i++];	
			//}
			break;
		default:
		case 5:	//FpgaCutIO
			//--------FpgaCutIO----------
			j += sprintf(&pc[j],"%hX,",FpgaCutIO);

			break;
	}
	//pc[j++] = ',';
	//pc[j] = 0;
	*len = j;
	return pc;
}
//------取 x 字符串------数值------------------------------
int GetAsicIIStr_A(unsigned long x,unsigned int *pTarg)  // 8 bytes
{
	int i;
	//unsigned int *ps;

	i = sprintf((char *)pTarg,"%hX,",x);
	//i = 0;
	//ps = (unsigned int *)GetLongAsicII(x);
	//while(ps[i] != 0)
	//{
	//	pTarg[i] = ps[i];	
	//	i++;
	//}
	//pTarg[i++] = ',';
	return i;
}

extern unsigned int GetErrorLength(void);
extern unsigned int ReadLastErrCode(void);
extern int InsertErrCodeToStr(unsigned int *pc,unsigned int errcode);
extern unsigned int ReadFirstErrCode(void);
extern unsigned int EEpromBuffer[2000];
//extern void CheckDataPoint(char **p);
//	volatile struct Motionvar_block
//取 MotionVarBlock 及 HpglFile 的内容
int PushDspFileTo(int opera,int Address,unsigned int * pTarg)
{
	int i;
	unsigned char *ps =  PlotFileBuf;


	//----------------------------------
	ps += Address;  // 起 始 地 址

	//-------------------------------------
	i = 0;
	switch(opera)
	{
		//-------MotionVarBlock-------------
		case 0:  // 128 
			i += GetAsicIIStr_A(MotionVarBlock.cmd,		&pTarg[i]);	//1  ,8bytes
			i += GetAsicIIStr_A(MotionVarBlock.maxvel,	&pTarg[i]);	//2
			i += GetAsicIIStr_A(MotionVarBlock.revervel,	&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.arcx0,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.arcy0,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.arcxe,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.arcye,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dtx,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dty,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dtz,		&pTarg[i]);	//10
			i += GetAsicIIStr_A(MotionVarBlock.arcs,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dtU,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dtV,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.dtW,		&pTarg[i]);	//14
			i += GetAsicIIStr_A(MotionVarBlock.dtXYZLen,	&pTarg[i]);	//15
			//i += GetAsicIIStr_A(MotionVarBlock.dtUVWLen,	&pTarg[i]);	//16
			break;
		case 1: // 120
			i += GetAsicIIStr_A(MotionVarBlock.AbsX,		&pTarg[i]);	//1
			i += GetAsicIIStr_A(MotionVarBlock.AbsY,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.AbsZ,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.AbsU,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.AbsV,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.AbsW,		&pTarg[i]);	//6
			i += GetAsicIIStr_A(dspstatus,				&pTarg[i]);	//当前状态
			i += GetAsicIIStr_A(AlarmStatus,					&pTarg[i]);	//报警内容
			//i += GetAsicIIStr_A(MotionVarBlock.saccfirstPx,	&pTarg[i]);
			//i += GetAsicIIStr_A(MotionVarBlock.saccfirstPy,	&pTarg[i]); //10
			//i += GetAsicIIStr_A(MotionVarBlock.sacc_f,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.maxacc,	&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.acc,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.vv0,		&pTarg[i]);
			i += GetAsicIIStr_A(MotionVarBlock.arc_r,	&pTarg[i]);	//15
			break;
		case 2:
		case 3:
		case 4:
		case 5:
			break;
		//------断点附近数据--200--------------
		
		case 6:	//前 400--200 , pps 文件头 指针
			break;
		case 7:		//200--0
			break;
		case 8:	//后 0--200
			break;
		//------ 读取 所有 出错码, 2 进制 发送 -----------
		case 9:
		case 10:
		case 11:
		case 12:
		case 13:
		case 14:
		case 15:
		case 16:
		case 17:
		case 18:
			break;
		//------ 读 最 50 出错码, ASsIC 进制 发送 -----------
		case 19:
		{
			int len,cnt,j;
			unsigned int cc;
			len = GetErrorLength()/3; // 取出错码的个数
			if(len > 42)	cnt = 42; // 不能超, 否则出错, 字符串最大 300
			else			cnt = len; 
			cc = ReadFirstErrCode();
			i = 0;
			for(j=0;j<cnt;j++) // 42 个 码
			{
				i += InsertErrCodeToStr(&pTarg[i],cc); //状态码 无 逗号
				cc = ReadLastErrCode(); // 功能码
				i += InsertErrCodeToStr(&pTarg[i],cc); //功能码 无 逗号
				cc = ReadLastErrCode(); // 出错码
				i += InsertErrCodeToStr(&pTarg[i],cc); //出错 码 无 逗号
				pTarg[i++] = ',';	// 加入逗号
				cc = ReadLastErrCode(); // 状态码
			}
			break;	
		}
		//------按地读数据 200 -----Address--,ps 为 文件起始地址 --
		default:
			break;
	}
	return i;
}


char * GetIntStr(int x,int *cnt)
{
	int i;
	static char pc[10];
	long xx = x;

	i = sprintf(&pc[0],"%X,",xx);  //		j += sprintf(&pc[j],"%hX,%hX,%hX,",Motor12Status,Motor34Status,Motor56Status);
	//char *px = GetLongAsicII(xx); 
	//for(i=0;i<9;i++)
	//{
	//	pc[i]  = px[i];
	//	if(px[i] == 0) break;
	//}
	//pc[i++] = ',';
	*cnt = i;
	return pc;
}
//--------------------------------------------------
extern int GetMainSocketCnt();	// 取 主机座数 , 非刀具数
extern void GetBladeStartPos_Absxy(pCutter2DPos pp0,int bFile);  //  bFile 以文件系统座标为座标系,需要去平移,去偏心 , bFile=0表示不去偏心


U32 PL_X=0l;  // PL 之 X 座标
U32 PL_Y=0l;	// PL 之 Y 座标
U32 S_X=0L;		// 标志  扩展位 , 用于与 PC 通信
U32 S_Y=0L;		// 标志  扩展位 , 用于与 PC 通信

void SetS_XBit(int bitno,int bitValue)
{
	//SetBit(&S_X,bitno,bitValue);
	S_X &= (U32)( ~(1L<<bitno)); // 先清 0
	if(bitValue)	S_X |= (U32)(1L<<bitno);  // 置 1
}

void SetBits_32(U32 *ucByte,U16 bitno,int Value,int bitcnt)
{
	unsigned long maskval;
	switch(bitcnt)	// 位数
	{
		case 0:	maskval = 0; break;
		case 1: maskval = 1; break;
		case 2: maskval = 3; break;
		case 3: maskval = 7; break;
		case 4: maskval = 0x0F; break;
		case 5: maskval = 0x1F; break;
		case 6: maskval = 0x3F; break;
		case 7: maskval = 0x7F; break;
		case 8: maskval = 0xFF; break;
		default: maskval = 0x0F; break;
	}
	*ucByte &= (U32)( ~(maskval<<bitno)); // 先清 0
	*ucByte |= (U32)((Value&maskval)<<bitno);  // 置 1
}

void SetBits(U16 *ucByte,U16 bitno,int Value,int bitcnt)
{
	U32 data = *ucByte;
	SetBits_32(&data,bitno,Value,bitcnt);
	*ucByte = data;
}
void SetS_XBits(int bitno,int Value,int x) // x 最多 4 位个
{
	SetBits_32(&S_X,bitno,Value,x);
}

void SetPCDisplayMap(int bMap) // 向电脑显示 是否高度巡航
{
	SetS_XBit(0,bMap);	// 将 S_X 的 bit0 设置为 bMap
}
void SetParaFresh()	// PC 同步 DSP 参数用, 设置 参数刷新标志
{
	SetS_XBit(1,1);	// 设置 参数刷新 标志
}

void ClrParaFresh()	// PC 同步 DSP 参数用, 清除 参数刷新 标志
{
	SetS_XBit(1,0);	// 清除 参数刷新 标志
} 
void DisplayDataMove(int bhead)
{
	if(bhead)
	{
		pcstrhead++;
		if(pcstrhead >= pcstrSIZE) pcstrhead = 0;
	}
	else
	{
		pcstrend++;
		if(pcstrend >= pcstrSIZE) pcstrend = 0;
	}
}

void DbZoneRepSet(int no)	// 设置交汇区 应答确认 函数, 只设置 2bits
{
	if((no&0x01) != 0)	SetS_XBit(4,1);	// 低位
	else				SetS_XBit(4,0);
	if((no&0x02) != 0)	SetS_XBit(5,1);
	else				SetS_XBit(5,0);
}
extern U32 FPGA_Move_Speed;
extern float Precision;
int GetCurrentMoveSpeed() // unit: 5mm/s
{
	U16 speedx;
	F32 speed = (F32)FPGA_Move_Speed * Precision; //Mvt pps->mm
	U16 speed_int = speed;  // unit: mm
	if(speed_int < 5) 	speed_int = 5;	// 减起跳速度
	//else				speed_int = 0;
	speedx = speed_int/5-1; //mm/s--> 5mm/s unit: 5mm/s
	return speedx;
}

//-----------------------------
extern volatile struct DSPIOstatus_var DspIOBlock;
U32 llastAbsx = 0L;
U32 llastAbsy = 0L;
int MillType = 0;	// 1Kw铣刀
extern int GetAki_val();
//extern int GetZcomAngle();
//------ 填充Glk_ki,Glk_nvac,Glk_pvac,Glk_states,Glk_limits, PLx,PLy,Sx,Sy.
int InsertPLxySxy(char *pc)  // 最多 51 位
{
	char *p;
	int i,j;
	
	//---刀 智 能  2位  AD 扭力 ------------
	j=0;
	pc[j++] = ',';
	p = GetCharAsicII(GetAki_val()/16);  // 刀 智 能  2位  AD
	i= 0;
	while(p[i] != 0)
	{
		pc[j++] = p[i++];
	}
	//----- 刀智角度 -----------------------
	if(bOscilloscope == OSCGLSCREALDATA){
		pc[j++] = ',';
		p = GetCharAsicII(0);	//(GetZcomAngle());  // 补偿角， 2 位， unit: 0.1度
		i= 0;
		while(p[i] != 0)
		{
			pc[j++] = p[i++];
		}
	}
	//-------真 空 压, 负 压-------
	pc[j++] = ',';
	p = GetCharAsicII(Glk_nvac);  // 真 空 压, 负 压
	i= 0; 
	while(p[i] != 0)
	{
		pc[j++] = p[i++];	
	}
	//---- 裁 速度 , (正压)-------
	pc[j++] = ',';

	if(bOscilloscope == OSCGLSCREALDATA) p = GetCharAsicII(GetCurrentMoveSpeed());  // 5mm/s 裁 速度
	else								 p = GetCharAsicII(Glk_pvac);  // 正气压
	i= 0; 
	while(p[i] != 0)
	{
		pc[j++] = p[i++];	
	}
	//----10---
	pc[j++] = ',';
	p = GetCharAsicII(Glk_states);  // 面 板 状 态
	i= 0; 
	while(p[i] != 0)
	{
		pc[j++] = p[i++];	
	}
	//---11----
	pc[j++] = ',';
	p = GetCharAsicII(Glk_limits);  // 刀 具 到 位 状 态
	i= 0; 
	while(p[i] != 0)
	{
		pc[j++] = p[i++];	
	}
	//--------

//-------max 36 -- PL 指令值  总 DSP 总移动长度+空走长度--------
	//--12-- PL_X ----15+9 = 24-----
	if(j>36) j= 36; 	// 最少 保证 8bit
	j += sprintf(&pc[j],",%X",PL_X);
	//pc[j++] = ',';
	//i= 0; p = GetLongAsicII(PL_X);  // 2~8 位
	//while(p[i] != 0)
	//{
	//	pc[j++] = p[i++];	
	//}
	//--13---PL_Y----24+9=33 ------
	j += sprintf(&pc[j],",%X",PL_Y);
	//pc[j++] = ',';
	//i= 0; p = GetLongAsicII(PL_Y);
	//while(p[i] != 0)
	//{
	//	pc[j++] = p[i++];	
	//}
	//---14--S_X------ 扩展位 32 位  33+9=42 ----
	// bit0 ---- 高度巡航 标志
	// bit1 ---- 参数需刷新 (读参数或保存参数后 会自动清 0)
	// bit2---- 切割暂停状态。切割未完成
	// bit3---- 由"取消"进入的"切割完成"

	if((dspstatus == DSPIDLE) && (bLastFileFinished == 0 ))	SetS_XBit(2,1);	// 有暂停 bit2=1
	else	                                               	SetS_XBit(2,0);	// bit2 = 0 
	//---- expand in1,in2,in3 外部输入信号 -------
	SetS_XBits(12,MillType,3);	// 插入 MillType 3 位 到 bit12 处
	if(bPsdsp[1])		SetS_XBit(16,1);
	else				SetS_XBit(16,0);		
	if(bPsdsp[2])		SetS_XBit(17,1);
	else				SetS_XBit(17,0);		
	if(bPsdsp[3])		SetS_XBit(18,1);
	else				SetS_XBit(18,0);	
	if(bAutoCut)		SetS_XBit(19,1);// XIN6 = bAutoCut	
	else				SetS_XBit(19,0);
	if(TransIOLevel)	SetS_XBit(20,1);// XIN7 = TransIOLevel
	else				SetS_XBit(20,0);
	if(DspIOBlock.X017) SetS_XBit(21,1); // XOUT17 压料电磁阀, 落下
	else				SetS_XBit(21,0); // 压料电磁阀 抬起
	if(CardModel) 		SetS_XBit(22,1); // 双横梁
	else				SetS_XBit(22,0); // 
	j += sprintf(&pc[j],",%X",S_X);

	//pc[j++] = ',';	
	//i= 0; p = GetLongAsicII(S_X); // 
	//while(p[i] != 0)
	//{
	//	pc[j++] = p[i++];	
	//}
	//--15---S_Y---42+9=51 ---  扩展位  32 位 , 最小保证 12bit ----
	j += sprintf(&pc[j],",%X",S_Y);
	//pc[j++] = ',';
	//i= 0; p = GetLongAsicII(S_Y); //
	//while(p[i] != 0)
	//{
	//	pc[j++] = p[i++];
	//	if(j>=51)	break;	// 不能溢出
	//}	
	return j;
}

int SocketToManualIndex(int socketno,int subindex)  // 刀座号+子号 转换为 人工刀具 索引
{
	int sno,subno;
	int i;
	if(subindex != 1) subindex = 0;
	for(i=0;i<BladeMaxno;i++) // 
	{
		sno = ManualSocketIndex[i].mainindex;	//CurrentSocketNo;
		subno = ManualSocketIndex[i].subindex;	//CurrentSubIndex;
		if(sno == socketno && subno == subindex) break;
	}
	return i;	// 返回 对应 CutterServer 的 刀具 座号
}
//---------查找 mainsocket 对应的刀座, 可能不唯一---------
int FindBladesocketBymainsocket(int mainsocket) // 查找 mainsocket 对应的刀座, 可能不唯一
{
	int sno;
	int i;
	for(i=0;i<BladeMaxno;i++) // 
	{
		sno = ManualSocketIndex[i].mainindex;	
		if(sno == mainsocket) break;
	}
	return i;	// 返回 对应 CutterServer 的 刀具 座号
}

int GetManualSocketByIOvalue(int iovalue)  // 根据 io 选择 找到  人工刀具 CutterServer 对应 刀具 索引
{
	int sno,subno,groupio;
	int i;
	for(i=0;i<BladeMaxno;i++) // 
	{
		sno = ManualSocketIndex[i].mainindex;	//CurrentSocketNo;
		subno = ManualSocketIndex[i].subindex;	//CurrentSubIndex;
		groupio =  GetHeadGroupValue(sno,subno); //GetCtrIOIndex 只能在主刀座中找  取 控制IO序号
		if(groupio == iovalue) break;
	}
	return i;	// 返回 对应 CutterServer 的 刀具 座号
}

//extern int 			bStarRealPause;
//座标  PL_X,PL_Y
//opera: 1--(x,y),2--Rotate,3--High,4--x,y,z,u ,其它= (x,y)
//char * GetCoorStr(int opera,int *len)	//取座标字符串 , 实时显示用
//U32 FileCutTime = 0; // 统计切割时间
U32 CutTimesCount = 0; //统计次数
U32 CutTimerCnt = 0; // 统计切割 时间 units:5ms
char * GetRealTimeInfomationStr_A(char *pc,int opera,int *len,int bPl)	// Coor Str 取实时座标及状态信息 , 取座标字符串 , 实时显示用
{
	//char *p;
	int j,j1;
	int socketno;
	F32 x1,y1,z1,u1;
	I32 x,y,z,u;
	I32 downgrade;
	//Cutter2DPos pxy;
	

	//----------------------
	j1 = 0;
	if(bOscilloscope == OSCGLSCREALDATA)	{
		j1 = sprintf(pc,"%s,","RST");  // OSCILLOSCOPE
		pc += j1;
	}
	//-----------显示座标用---------------------
	llastAbsx = Absx;
	llastAbsy = Absy;
	//--------------------------
	 {
		 x1 = Absx;
		 y1 = Absy;
	 }
	 z1 = Absz;
	 u1 = CutTimesCount; 	// 切割次数统计。  Absu;
	 x1 *= Precision;  		//化为mm
	 y1 *= Precision;
	 x1 *= 100.0;		//units: 0.01mm
	 y1 *= 100.0;

	 x = FtoINT(x1);
	 y = FtoINT(y1);
	 z = FtoINT(z1);
	 u = FtoINT(u1);
	 //-----------bit 24--31---事件码, 报警码 ----------
	 downgrade = (((U32)(AlarmStatus & 0x0FF))<<24); //BIT24-31 报警码 , 向 PC 实时显示
	 //downgrade &= 0xFF000000; // BIT24-31
	 //-----------bit 19~23----dsp状态值------
	 downgrade |= ((long)(dspstatus&0x1F)<<19);// dsp 状态
	 //------bit2~18 的功能-------
	 downgrade |= ((CutTimerCnt & 0x1FFFF) << 2); //统计切割 时间 units:5ms
//	 if(bManualPad)	downgrade |= (1L<<18);  //
//	 if(bDigital)	downgrade |= (1L<<17);
//	 if(bPumpOn)	downgrade |= (1L<<16);
//	 //-----------bit8~15     页码  -----------------
//	 downgrade |= ((long)(PageNo&0xFF)<<8); // 8 位
//
//	 //--------- 当前 刀座号  bit4，5，6，7-------------------
//	 socketno = CurrentSocketNo; // 4 位 。 红光 -2, 摄像头 -5 , 笔座 4
//	 downgrade |= ((long)(socketno & 0x0F)<<4); // 当前 刀座号

	//----------- bit0,1, ------
	 if(!bSoftWaitFinish)	downgrade |= (1L<<1);  // 软触发
	 if(!bHardWaitFinish)	downgrade |= (1L<<0);  //

	//---------------将 座标值 及 downgrade 变字符串 -----------------
	j = 0;
	//x,y,z,u ---- max 45 bytes hex asicii
	//--------x----------
	j += sprintf(&pc[j],"%X,",x);
	//--------y----------
	j += sprintf(&pc[j],"%X,",y);
	//--------z----------
	j += sprintf(&pc[j],"%X,",z);
	//--------u----------
	j += sprintf(&pc[j],"%X,",u);
	//--------dwon grade----------
	j += sprintf(&pc[j],"%X",downgrade);


	//if(IsCompatibleOld)	goto outloop;	// 转出口
	//-------------GLK 多裁 用的 气压及显示 max 15-----------------
	if(bPl) //100ms/次 ,  需 要 送  气 压, PL_X,PL_Y,S_X,S_Y
		j += InsertPLxySxy(&pc[j]); // 最多 51 bytes

	//----max = 45+15+36+2=98-----最大 96 , 超出则出错 --------------

//outloop:
	if(j>96)	j=96;	// 限长度
	pc[j++] = ',';
	pc[j] = 0;
	*len = j+j1;
	return pc;
}

char * GetRealTimeInfomationStr_u(int opera,int *len,int bPl)	// GetADCRealTimeInfomationStr_KAI 取实时座标及状态信息 , 取座标字符串 , 实时显示用
{
	pcstrBlock *ppc;
	//------------- 有数据 --------
	ppc = &Bpcstr[pcstrhead];	// 取地址
	if(pcstrend != pcstrhead) // 有数
	{
		DisplayDataMove(1);	// 指针头 移动 1 位
		// 加入 PLx,PLy,Sx,Sy
		if(bPl) // 加入 PLx,PLy,Sx,Sy
		{
			int j = ppc->cnt-1;  // 去掉尾逗号, 因为 InsertPLxySxy 会加入 逗号
			j += InsertPLxySxy(&ppc->pcstr[j]);
			ppc->pcstr[j++] = ',';
			ppc->pcstr[j] = 0;
			ppc->cnt = j;
		}
		*len = ppc->cnt;	// 字符个数
		return ppc->pcstr;	// 地址
	}

	//----------无数据 取新座标 -----------
	GetRealTimeInfomationStr_A(ppc->pcstr,opera,len,bPl);
	ppc->cnt = *len;
	return ppc->pcstr;	// 返回数据地址
}

char * GetRealTimeInfomationStr(int opera,int *len,int bPl)	// coor str  取实时座标及状态信息 , 取座标字符串 , 实时显示用
{
	char *ps;
	OSSchedLock();
	ps = GetRealTimeInfomationStr_u(opera,len,bPl);
	OSSchedUnlock();
	return ps;
}


void InsertCurrentCoor() // 无 PLx,PLy,Sx,Sy. 添加显示座标组
{
	pcstrBlock *ppc;

	if(bOscilloscope == OSCILLOSCOPE)  return;	// 波形显示则返回
	OSSchedLock();
	//--------------------
	ppc = &Bpcstr[pcstrend];	// 取地址
	//----------无数据 取新座标 到队列 -----------
	DisplayDataMove(0);	// 指针尾 移动 1 位
	if(pcstrend == pcstrhead) // 数据满 , 则去最后一组
	{
		DisplayDataMove(1);	// 指针头 移动 1 位, 队列减少一位
	}
	GetRealTimeInfomationStr_A(ppc->pcstr,4,&ppc->cnt,0);  // 无 PLx,PLy,Sx,Sy.
	//-----------------
	OSSchedUnlock();

}

int GetDisplayQueueLen()
{
	int len = pcstrend - pcstrhead;
	if(len < 0) len += pcstrSIZE;
	if(len < 0) 
	{
		pcstrend = pcstrhead = 0;
		len = 0;
	}
	return len;
}

//取文件范围
char * GetCutFileRange(char *buff,I32 *x, I32 *y)
{
	I32 data;
	int temp2,temp0;
	int readno;
	readno = 6;
	*x = *y = 5000000l;	//超范围值
	//------x-------------------------
	data = 0;
	while(buff[readno] != ETX)
	{
		temp2 = buff[readno++]; 	//以16bit存盘
		if(temp2 == ',')	break;
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		data <<= 4;
		data += temp0;
	}
	*x = data;
	//-----y-----------------------------
	data = 0;
	while(buff[readno] != ETX)
	{
		temp2 = buff[readno++]; 	//以16bit存盘
		if(temp2 == ',')	break;
		if(temp2 > '9') temp0 = temp2 - '7';
		else			temp0 = temp2 - '0';
		data <<= 4;
		data += temp0;
	}
	*y = data;
	return &buff[readno-6];
}

//X,Y  units:mm
// 是 否 超 出 切 割 范 围
int CutRangeOverChk(I32 X,I32 Y) // 与 幅 宽 比 较.  x,y units: 0.01mm
{
	//X *= 100;	//0.01mm
	//Y *= 100;
	if(X > PlotLength)  return TRUE;
	if(Y > PlotWidth)	return TRUE;
	if(X < -PlotLength)			return TRUE;
	if(Y < -PlotWidth)			return TRUE;
	return FALSE;
}	

// PCHIGHUPKEY		0x24			//微调抬高
// PCHIGHDOWNKEY		0x25			//微调落低
void PCHighAdjustRep(int opera)
{
	int handlery;
	ELEMENT e;
		
	//----------------------------------
	handlery = ((opera>>0) & 0x0F);

	e.keyvalue= 0x0FF;	//保存键值
	switch(handlery)   //上下键
	{
		case STOPARROW		:
			e.handley = 0x80;
			break;
		case SLOWUPARROW	:
			e.handley = PCHIGHSLOWUPKEY;	//0x24;	0xE0;	//0xA0;
			break;
		case SLOWDOWNARROW	:
			e.handley = PCHIGHSLOWDOWNKEY;	//0x26; 0x01;	//0x60;
			break;		
		case HIGHUPARROW	:
			e.handley = PCHIGHSPEEDUPKEY;	//0x25; xA0;	//0xE0;
			break;
		case HIGHDOWNARROW	:
			e.handley = PCHIGHSPEEDDOWNKEY;	//0x27 ; 0x60;	//0x01;
			break;
		case PCGUAOCHUANGKEY:	//0x28  过 窗 值
			e.handlex = PCGUAOCHUANGKEY;	// 0x28
			e.handley = 0x80;
		default: 
			e.handley = 0x80;
			break;
	}
	//插入键值
	InsertKeyvalue(e,SERIAL_A); // 相同键不会插入   bShowKey 显示 键值
}

void PCHandlerRep(int opera)
{
	int handlerx,handlery;
	ELEMENT e;

	ssprintf(" PC_ARROW:%hX ",opera); // PC KEY
	//----------------------------------
	handlerx = ((opera>>4) & 0x0F);
	handlery = ((opera>>0) & 0x0F);


	e.keyvalue= 0x0FF;	//保存键值
	switch(handlerx)
	{
		case STOPARROW		:  //00
			e.handlex = 0x80;
			break;
		case SLOWLEFTARROW	: 	//01 X正向慢速移动
			e.handlex = 0x01;
			break;
		case SLOWRIGHTARROW	: 	//02 X反向慢速移动
			e.handlex = 0xE0;
			break;
		case HIGHLEFTARROW	:	//05 X正向快速移动
			e.handlex = 0x60;	
			break;
		case HIGHRIGHTARROW	:	//06 X反向快速移动
			e.handlex = 0xA0;	
			break;
		case CAIDUANLINE:		//09  裁 断 线
			e.handlex = 0x80;
			break; 
		case RANGELEFTARROW:	//0A X正向慢速,  超 切割 范围 移动机头, 只做机头对刀定位用
			e.handlex = 0x2D;
			break;
		case RANGERIGHTARROW: 	//0B X反向慢速移动
			//bOverMoveEn = 1;	// 设定 移动机头 可超出切割范围
			e.handlex = 0x2E;
			break;
		default: 
			e.handlex = 0x80;
			break;
	}
	switch(handlery)
	{
		case STOPARROW		:	//00
			e.handley = 0x80;
			break;
		case SLOWUPARROW	:	//03 Y正向慢速移动
			e.handley = 0xE0;  
			break;
		case SLOWDOWNARROW	:	//04 Y反向慢速移动
			e.handley = 0x01;  
			break;		
		case HIGHUPARROW	:	//07 Y正向快速移动
			e.handley = 0xA0;  
			break;
		case HIGHDOWNARROW	:	//08 Y反向快速移动
			e.handley = 0x60;  
			break;
		case CAIDUANLINE:		//09  裁 断 线
			e.handley = 0xc1;	// Y 向移动
			break; 
		case RANGEDOWNARROW :	//0D Y 值变小, 向原点, 反向慢速,  超 切割 范围 移动机头, 只做机头对刀定位用
			//bOverMoveEn = 1;	// 设定 移动机头 可超出切割范围
			e.handley = 0x2D;
			break;
		case RANGEUPARROW	:	//0C Y 值 变大
			//bOverMoveEn = 1;	// 设定 移动机头 可超出切割范围
			e.handley = 0x2E;
			break;

		default: 
			e.handley = 0x80;
			break;
	}
	//插入键值
	InsertKeyvalue(e,SERIAL_A); // 相同键不会插入  bShowKey 显示 键值
}

//PC 键响应
void PCKeyRep(int opera)
{
	ELEMENT e;
	//----------------------------------
	ssprintf(" PC_KEY:%d ",opera); // PC KEY
	e.keyvalue= opera;	//保存键值
	e.handlex = 0x80;
	e.handley = 0x80;
	//插入键
	InsertKeyvalue(e,SERIAL_A);  // 相同键不会插入   bShowKey 显示 键值
}

//
//BOOL QiYuAdjustRep(int opera)
//{
//	if(opera == 1)	//进入气域调整
//	{
//		if(!bQiYuAdjust)
//		{
//			bQiYuAdjust = TRUE;
//			bQiYuSet = FALSE;
//		}
//	}
//	else if(opera == 2) //气域范围设置
//	{
//		if(!bQiYuAdjust)
//		{
//			bQiYuAdjust = TRUE;
//			bQiYuSet = TRUE;
//		}
//
//	}
//	else if(opera == 3) //直接移动
//	{
//		if(!bQiYuAdjust)
//		{
//			bQiYuAdjust = TRUE;
//			bSetQiYuPos = TRUE;		 //设置气域位置
//		}		
//	}
//	else
//	{
//		if(bQiYuAdjust)	//退出
//		{
//			bQiYuAdjust = FALSE;
//			bQiYuSet = FALSE;
//		}
//
//	}
//	return SUCCEED;
//}

int MillBlade = 0;
//PC 红光 铣刀 气动振动刀 电振动刀
void FunPCKeyRep(int opera)
{
	int keyvalue = 0;
	char * start = "\n Start ";
	char * stop = "\n Stop ";
	char * str1 = start;
	char * pot = "POT";
	char * eot = "EOT";
	char * red = "REDLIGHT";
	char * mil = "MILLING";
	char * str2;
	
	switch(opera)
	{
	case 1:				//开启 , 操作码: 1--start POT
		keyvalue = STARTPOTKEY;
		str1 = start;
		str2 = pot;
		break;
	case 2:				//2---stop POT
		keyvalue = STOPPOTKEY;
		str1 = stop;
		str2 = pot;
		break;
	case 3:				//3---start MILLING 
	{
		MillBlade = MILLING;
MIllingloop:
		keyvalue = STARTMILLINGKEY;
		str1 = start;
		str2 = mil;
		break;
	}
	case 4:				//4---stop MILLING
		keyvalue = STOPMILLINGKEY;
		str1 = stop;
		str2 = mil;
		break;
	case 5:				//5---start REDLIGHT 
		keyvalue = STARTREDLIGHTKEY;
		str1 = start;
		str2 = red;
		break;
	case 6:				//6---stop REDLIGHT 红光
		keyvalue = STOPREDLIGHTKEY;
		str1 = stop;
		str2 = red;
		break;
	case 7:				//7---start EOT	
		keyvalue = STARTEOTKEY;
		str1 = start;
		str2 = eot;
		break;
	case 8:				//8---stop EOT
		keyvalue = STOPEOTKEY;
		str1 = stop;
		str2 = eot;
		break;
	case 9:				// 9---start DRT
		keyvalue = STARTDRTKEY;
		str1 = start;
		str2 = "DRT";
		break;
	case 10:			// 10---stop DRT
		keyvalue = STOPDRTKEY;
		str1 = stop;
		str2 = "DRT";
		break;
	case 11:  //11---start MILLING 
		MillBlade = MILLING1; 
		goto MIllingloop;
	case 12: //12---start MILLING 
		MillBlade = MILLING2;
		goto MIllingloop;
	case 13: //13---start MILLING 
		MillBlade = MILLING3;
		goto MIllingloop;
	case 14:	// 断刀 基准清 0 BrokeValue=0
		BrokeValue = 0.0;	// 清 0 则 基准 需重设
		break;

	default:
		return;
	}
	printf(str1);
	printf(str2);
	PCKeyRep(keyvalue);
}


//取 16 进制 AsicII 的座标值
int GetAsicIICoordinate(char * buf, long * x ,long * y)
{
	int i;
	i = 0;
	i += GetAsicIIValue(&buf[i],(unsigned long *)x); //返回长度
	i += GetAsicIIValue(&buf[i],(unsigned long *)y); //返回长度
	return i;
}
int GetAsicII8bytes(char * buf_source,char *spTarget,int cnt)
{
	int i,j;
	i= 0;
	for(j=0;j<cnt;j++)
	{
		i += GetAsicIICharValue(&buf_source[i],&spTarget[j]); //返回长度
	}
	return i;
}

extern U16 *GetGragphMapAddr();
//int GetAsicIIHighMapbytes(char * buf_source,int recoderno,int len,int *onRet)
//{
//	int i,j;
//	char val1,val2;
//	int OffsetAddr;
//	U16 *pStr;
//
//	//-------------------------------
//	*onRet = 0;
//	pStr = GetGragphMapAddr(); //  &GraphMap.SourceHigh[0];
//	if(recoderno > HIGHMAPBLOCKSIZE_PC)  { ESTOP0; recoderno = HIGHMAPBLOCKSIZE_PC; *onRet = OVERMAXFORMVALUE; return 0; } // 帧 号超 出最大 帧号
//	OffsetAddr = recoderno * HIGHMAPPCFORMSIZE;
//	pStr += OffsetAddr;	// 找到首地址
//	//------------------------------------
//	i = 0;j = 0;
//	do{
//		i += GetAsicIICharValue(&buf_source[i],&val1); //返回长度
//		i += GetAsicIICharValue(&buf_source[i],&val2); //返回长度
//		pStr[j++] = (((val1 << 8) & 0xFF00) | (val2 & 0x0FF)); // 合并
//	}while( i < len);
//	if(j != HIGHMAPPCFORMSIZE && recoderno != HIGHMAPBOARDFORMNO_PC )  //  帧 长度 不是 60 个 数，出错
//		{ ESTOP0;*onRet = HIGHMAPFORMLENERROR;  printf(" HighData_!=60_Err "); }
//	return i;
//}

//#define GetAsicIIPos GetAsicIIXRamAddress
//取 16 进制 AsicII 的内存地址值
int GetAsicIIXRamAddress(char * buf,long *Address)
{
	int i;
	i = 0;
	i += GetAsicIIValue(&buf[i],(unsigned long *)Address); //返回长度
	return i;
}
	
void PenPressureAdjust(U16 penno,BCutterParaInfo *pPara)
{
	int i;

	if(penno > 5)   penno = 5;
	if(penno < 1)	penno = 1;
	if(penno == 5) //所有笔压
	{
		for(i=0;i<4;i++)
		{
			if(pPara->penpressure[i].HLevelTime > 128)		pPara->penpressure[i].HLevelTime = 128;
			if(pPara->penpressure[i].FaillingPressure>16)	pPara->penpressure[i].FaillingPressure  = 16;
			if(pPara->penpressure[i].NormalPressure>32)		pPara->penpressure[i].NormalPressure = 32;
		}
	}
	else	//单支笔压
	{
		i = penno-1;
		if(pPara->penpressure[i].HLevelTime > 128)		pPara->penpressure[i].HLevelTime = 128;
		if(pPara->penpressure[i].FaillingPressure>16)	pPara->penpressure[i].FaillingPressure  = 16;
		if(pPara->penpressure[i].NormalPressure>32)		pPara->penpressure[i].NormalPressure = 32;
	}
}

//-----------------------------
extern int WritePLCPressure(int Penno,int HLevelTime,U16 FaillingPressure,U16 NormalPressure);	// 写 PLC 刀压, FaillingPressure 暂时不写
//------------------------------
int TuWenPLCPressureSet(BCutterParaInfo *pPara) // 设置 PLC 刀压, 自动 检测 ENPLCPEN
{
	int p1,p2,p3;
	int nRet = SUCCEED;

	if(ENPLCPEN) {//PLC 笔, 图文刀1, 图文刀 2
		PenPressureAdjust(5,pPara);	//校正笔压 5 --- allpen
		//------- 先写图文刀 1 刀压 --------
		p1 = pPara->penpressure[3].HLevelTime;
		p2 = pPara->penpressure[3].FaillingPressure;
		p3 = pPara->penpressure[3].NormalPressure;
		nRet = WritePLCPressure(1,p1,p2,p3);  // 未初始化 则不动作
		if(nRet != SUCCEED) return nRet;
		p1 = pPara->penpressure[0].HLevelTime;
		p2 = pPara->penpressure[0].FaillingPressure;
		p3 = pPara->penpressure[0].NormalPressure;
		nRet = WritePLCPressure(2,p1,p2,p3);  // 未初始化 则不动作
	}
	return nRet;
}

//---------写入相应笔号的笔压---------------------
//int	WritePenpressureToFPGA(int penno,BCutterParaInfo *pPara)  // 内含 PLC 485 通信
//{
//	int i;
//	int p1,p2,p3;
//	int nRet ;
//
//	nRet = SUCCEED;
//	if(penno > 5)   penno = 5;
//	if(penno < 1)	penno = 1;
//	#define NOPWM 1
//	if(penno == 5) //所有笔压
//	{
//		for(i=0;i<4;i++){
//			if(ENPLCPEN) // PLC PEN 无 PWM 设控制方式
//				nRet = SetPenModel(i+1,NOPWM);
//			else
//				nRet = SetPenModel(i+1,!pPara->penpressure[i].bPWM);	//设控制方式
//			p1 = pPara->penpressure[i].HLevelTime;
//			p2 = pPara->penpressure[i].FaillingPressure;
//			p3 = pPara->penpressure[i].NormalPressure;
//			nRet = WritePenPressure(i+1,p1,p2,p3); //写入
//		}
//	}
//	else	//单支笔压
//	{
//		i = penno-1;
//		if(ENPLCPEN) // PLC PEN 无 PWM 设控制方式
//			nRet = SetPenModel(penno,NOPWM );	//设控制方式
//		else
//			nRet = SetPenModel(penno,!pPara->penpressure[i].bPWM);	//设控制方式
//		p1 = pPara->penpressure[i].HLevelTime;
//		p2 = pPara->penpressure[i].FaillingPressure;
//		p3 = pPara->penpressure[i].NormalPressure;
//		nRet = WritePenPressure(penno,p1,p2,p3); //写入
//	}
//	if(nRet != SUCCEED)	return nRet;
//	nRet = TuWenPLCPressureSet(pPara);	// 设置 PLC 刀压, 自动 检测 ENPLCPEN
//
//	return nRet;
//}


//---------------------------------------
void SetCurrentHeadHigh(F32 value) //设置落刀深度及最大深度,(含自动与手动方式对刀), 设当前落刀深度
{  // 以 HeadGroupValue 表示 机头 主刀座
	int BladeIndex;
	if(CurrentSubIndex != 1) CurrentSubIndex = 0;
	BladeIndex = m_Para.DesignPara.Socket_Info[HeadGroupValue].BladeIndex[CurrentSubIndex];
	m_Para.DesignPara.Blade_Info[BladeIndex].PenDownDepth = value;  // value's units: 0.01mm 
	CutterValue_fix.Blade_Info[BladeIndex].PenDownDepth = value;   // value's units: 0.01mm 
	CutterValue_buff.Blade_Info[BladeIndex].PenDownDepth = value;   // 保持 一 致  value's units: 0.01mm
	//-- 设 最大深度 -----
	m_Para.maxPenDownDepth[HeadGroupValue] = value/10.0 + 11.0;	// units: 0.1mm, 设最大落刀深度
	//-- 保存 最大深度到 eeprom 中 -----
	SavemaxDepthToEEprom();


}

extern int GetOffsetHighPPs(F32 absXpps,F32 absYpps); // 取 x,y 对应的 高度相对值
//---------保存高度等参数------------------
int SaveAdjustHigh_PC(int opera)  // 调整 高度 专用   ManualHighAdjust 手动对刀
{
	int nRet;
	float maxdeepth;

	//--------------------------------------
	nRet = UNADJUSTED;
	switch(opera)
	{
		case 1:	//高度调整
			if(dspstatus != DSPIDLE) 	//非空闲态
			{
				nRet = DSPBUSY;
			    printf(" Save high false");
			    SendDatasToSCIA_2(CASE_NAK,nRet,0,0);	//返回拒绝	原因
				break;
			}
			if(bHighEnable)	//设置落刀深度, 保存高度 ,
			{
				F32 Deepth,Offsetpps;
				int BladeNum = m_Para.DesignPara.Blade_Info[CurrentIndex].BladeNum;  // 当前 刀具号
				printf(" Save high succeed");
				SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);	//返回
				bHighEnable = 0;
				Deepth = Absu; 
				Offsetpps = 0.0;	//GetOffsetHighPPs(Absx,Absy); // 返回: pps
				if(BladeNum == XIEDAO && m_Para.ExpandPara[147]==0) // 禁 斜刀 高度巡航
					Offsetpps = 0.0;
				maxdeepth = (float)(Deepth - Offsetpps)/Ufactor; //units: 0.01mm , 落刀时会 加入 offsetpps
				SetCurrentHeadHigh(maxdeepth); //设当前落刀深度  units: 0.01mm
				bToEEprom = 1;	SetSaveParaFlag();	//bNeedSavePara = 1;	//保存
				nRet = SUCCEED;
			}
			break;
		default:
			break;
	}

	return nRet;
}

/*
#define VERSIONNO 			0
#define QIYURANGE 			1
#define CURRENTQIYUAD 		2
#define CBAORDFUNCTIONCTR	3
*/
//查询C板信息 操作码: 0-版本号, 1-气域范围 AD ,2-气域当前值 AD, 3-C板功能控制字, 值放在 内容中,以"QIYU"为标志
char * GetCBoardStr(int opera,int *len,CBoardInfomation *pInfo)	//取C板信息字符串
{
	static char pc[30];
	//char *p;
	U32 value;
	int j;

	//--------------------------------------------
	j = 0;
	pc[j++] = 'Q';
	pc[j++] = 'I';
	pc[j++] = 'Y';
	pc[j++] = 'U';
	pc[j++] = 'R';
	pc[j++] = 'E';
	pc[j++] = 'A';
	pc[j++] = 'D';
	switch(opera)
	{
		case VERSIONNO:	   	//取 C板 程序版本号
			//--------version-----
			value = pInfo->version;
			j += sprintf(&pc[j],"%X,",value);
			//p = GetLongAsicII(value);  
			break;
		case QIYURANGE:	  	//取气域范围--
			//------maxad---------
			value = pInfo->maxad ;
			j += sprintf(&pc[j],"%X,",value);
			//p = GetLongAsicII(value);  
			//i = 0;
			//while(p[i] != 0)	//转化
			//{
			//	pc[j++] = p[i++];	
			//}
			//pc[j++] = ',';
			//-------minad--------
			value = pInfo->maxad ;
			j += sprintf(&pc[j],"%X,",value);
			//p = GetLongAsicII(value);  
			break;
		case CURRENTQIYUAD:		//取气域当前值
			//------current ad-------
			value = pInfo->currentad;
			j += sprintf(&pc[j],"%X,",value);
			//p = GetLongAsicII(value);  
			break;
		case CBAORDFUNCTIONCTR:	 	//取 C板 功能控制字
		default:
			//------c function control----
			value = pInfo->functionctr;
			j += sprintf(&pc[j],"%X,",value);
			//p = GetLongAsicII(value);  
			break;
	}
	//i = 0;
	//while(p[i] != 0)	//转化
	//{
	//	pc[j++] = p[i++];	
	//}
	//pc[j++] = ',';
	//pc[j] = 0;
	*len = j;
	return pc;

}

// 将 opera 转为字符串, 存入 pc 中, 以 0 结速
int sprintf_asiic(int opera,int bcase,char *pc)
{		
	int j;
    //char *p;
	
	//----- 加入操做码 -----------
	j= 0;
	j += sprintf(&pc[j],"%hX,",opera);
    //p = GetLongAsicII(opera);
	//for(i=0;i<8;i++)
	//{ 
	//	if(p[i] == 0) break;
	//	pc[j++] = p[i];	
	//}
	//pc[j++] = ',';
	//---- 加入原因码 --------
	j += sprintf(&pc[j],"%hX,",bcase);
    //p = GetLongAsicII(bcase);
	//for(i=0;i<8;i++)
	//{
	//	if(p[i] == 0) break;
	//	pc[j++] = p[i];	
	//}
	//---- 加入尾 ----------
	//pc[j++] = 0;
	return j;
				
}


//------PC 参数存入----------
extern int SetAlarmStatus(int ErrorCodeNo,int lighttime,int darktime);	// 设置 报警 与 出错码
extern int Save_ReadDefaultToE2PROM(int bSave,int num); // 保 存 默 认 参 数  use in main       //
#define PCTOEEPROM 		1
#define ONLYUSE 		0	
void SetDSPAlarm(int errCode)
{
	SetAlarmStatus(errCode,500,500);
}	
#define BSAVEPARA 1
void SetSaveParaFlag()
{
	bNeedSavePara = 1;	//保存参数
	SetSem_Flg(0X8000);  //设置 Set_Flg 标志位, 写 para 到 eeprom
}

void PCSaveParameters(BOOL beeprom)
{
	int nRet;
	//------参数量检测---------------------
	bParaWrite = 0;

	if(!bSpecialPCwrite) //  特殊参数不 检测 , 通信 参数 需检测 ,.
	{
		nRet = ParaCheck(BSAVEPARA,&CutterValue_buff);  // 键响应调用 .  PC 保 存 所 有 参 数 ( 无 特 殊 参 数 )
		if(nRet != SUCCEED)
		{
			printf(" Set para failed. ");
			SendDatasToSCIA_2(CASE_NAK,nRet,0,0);	//通知主机
			ErrorHandler(nRet);	// //显示
			CutterValue_buff = CutterValue_fix;	// 还原  , 恢复已有参数
			SetDSPAlarm(nRet);  // 进入报警状态
			return ;
		}
	}
	//---------- 特 殊 参 数 -------------------
	if(bSpecialPCwrite && (dspstatus == DSPALARM  || dspstatus == POWERUPSELFCHECK || dspstatus == DSPMACHINEMODELSET))
		bSpecialParaWrite = 1; //报警状态下可以 写特殊参数
	
	//--------- 普 通 参 数 ----------------
	bToEEprom = beeprom; 
	if(bToEEprom) printf("New para save to eeprom");  // 只作显示
	else		  printf("New para only use");
	SendDatasToSCIA_2(RECEIVE_ACK,0,8,"SAVEPARA");
	SetSaveParaFlag(); // 设置 保存参数

}

//--------------------------------------------
//extern int GetCtrIOIndex(int socketno,int subindex);  // 取控制 io或motor 序号
extern int IsIOCtr(int PenSocket,int SubIndex);  //电机控制  GetCtrModel_A, 取电机控制

// 查当前刀具是否是 IO 控制
BOOL IsCurrentBladeIOctr(void)
{
	int bIOCtr = IsIOCtr(CurrentSocketNo,CurrentSubIndex);
	return bIOCtr;
}

//---命令 0x09 的响应 -----------
U16 ExpandCmdRep = 255;	// 外扩命令 回应 , 255 表示 无效
void ExpandCmd_Deal(int opera,char *buff,int len)	// DSP向 PC发送命令后, PC 的响应,  外扩命令 回应, PC 响应
{
	int i;
	int iRet=0;	// 0 表示成功
	
	if(len < 3)	return;	// 无法判断 正确
	if(buff[0] == 'N' && buff[1] == 'A'	&& buff[2] == 'K')	// 失败
	{
		if(buff[3]>'0' && buff[3]<='9')  	iRet = (buff[3]-'0');
		else								iRet = 255;	// 失败 , 但格式 无效
		for(i=4;i<len;i++)
		{
			if(buff[i]>='0' && buff[i]<='9') 
			{
				iRet *= 10;
				iRet += (buff[i]-'0');
			}
			else	break;	// 非数字
		}
	}
	else if(buff[0] == 'A' && buff[1] == 'C'	&& buff[2] == 'K') // 成功
	{
		iRet = 0;	// 成功
	}
	else return;	// 无效
	if(iRet == 255)	 return; // 失败 , 但格式 无效

	//---- 保存返回 值, 高 8 位为 操作码  --------
	ExpandCmdRep = ((opera<<8) | (iRet));

	switch(opera)	// 操作码 , 对应功能 是否 成功
	{
		case 1:		// 开铣刀1回应
			break;
		case 2:		// 关铣刀1回应
			break;
		case 3:		// 开铣刀2回应
			break;
		case 4:		// 关铣刀2回应
			break;
		case 5:		// 开铣刀3回应
			break;
		case 6:		// 关铣刀3回应
			break;
		case 7:		// 开铣刀回应
			break;
		case 8:		// 关铣刀回应
			break;
		case 9:		//设置铣刀1速度回应
			break;
		case 10:	//设置铣刀2速度回应
			break;
		case 11:	//设置铣刀3速度回应
			break;
		case 12:	//设置铣刀速度回应
			break;
		case 13:	// 换刀之 卸刀
			break;
		case 14:	// 换刀之 装刀
			break;
		case 15:	// 换刀之 先 卸刀 , 再 装刀
			break;
		default:
			break;

	}
}




//---------A 口 kory comm 响应---------------------
int bHighExpand = 0;	// 高度巡航数据需扩展
int bReceiveDstart = 0;	// 接  标志
int bEnableSetHighDepth = 0;	// 禁止设置高度 指令
int bPNMove = 0; // 手动送料 0
Cutter2DPos PNPointData;	// 送料长度及夹料点
//extern 	bool 	bTransMaterial,bManbitting;
//extern int bSlaveSYN,bMainSYN ;	// 同步成功标志

 int bEnWritePara = 0;	// 参数不允许写
 int bEnReadPara = 0;	// 参数允许读

void EnableWRPara(int bEnread,int bEnwrite)  // 无互斥功能, 只用于 上电时 防止过早读写参数。
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	bEnReadPara = bEnread;
	bEnWritePara = bEnwrite;
	EnableInterrupt;
}
void FetchWRPara(int *pbEnR,int *pbEnW)
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	*pbEnR = bEnReadPara ;
	*pbEnW = bEnWritePara;
	EnableInterrupt;
}

const long ComBaud[] = {115200,256000,460800,921600};
void scia_fifo_init(void);
extern I32 SCIA_FREQ;
int GetComBaud(int baudx) // 波特率查询
{
	if(baudx >= 1 && baudx <= 5)
	{
		SCIA_FREQ = ComBaud[baudx-1];
		return 1;
	}
	return 0;
}
//extern I32	   TuWen1Dir ;	// 图文 刀 1 方向
//extern I32	   TuWen2Dir ;	// 图文 刀 2 方向
extern int bUpdate_Enable;
extern int noCutMutex;
extern int bHighMape;	// 允许高度巡航 标志

PointLaserMove ManualLaserPoint = {0,0,0L,0L};

int bDirPointMove = 0;	// 带方向 的 点到点移动
U16 UserReadBit = 0;
int SendMerrToPC(int Sendbit); //送 到 PC
//#define FILECMD  21



void SaveFileChar_Q(char cc) // 无页码检测与变换
{
	//char *pFile = PlotFileBuf
	if(bFilehigh){
		bFilehigh = 0;
		// *DataEnd &= 0x00FF;	// 清 高 8 位
		*DataEnd |= (cc<<8);
		DataEnd++;
	}else{
		bFilehigh = 1;
		*DataEnd = cc;
	}
	//ESTOP0;
}

void SaveFileByByte(char cc)
{
	*DataEnd++ = cc;
}
long  Maxcharaddr = ((long)PlotFileBuf + HPGLDATASIZE);
void SaveFileChar_Page(char cc) // 有页码检测与变换
{
	//ESTOP0;
	if(bFilehigh){
		bFilehigh = 0;
		*DataEnd &= 0x00FF;	// 清 高 8 位
		*DataEnd |= (cc<<8);
		if((long)DataEnd != Maxcharaddr )	DataEnd++;
		else								DataEnd = PlotFileBuf;
	}else{
		bFilehigh = 1;
		*DataEnd = cc;
	}
	// ESTOP0;
}


long GetFileRamSpace_A( const unsigned char *pFile,int bhigh)	// 取文件指针 距 最大值的 空间值 大小。
{
	long ramspace;
	ramspace 		= (Maxcharaddr - (long)pFile);
	ramspace 		*=  2;
	if(bhigh)	  	ramspace--;
	return ramspace;
}



int IsSaveFileChar_Q()
{
	if((Maxcharaddr - (long)DataEnd) > SCIARXBUFSIZE/2 ) 	return 1; //SCIARXBUFSIZE
	else												return 0;
}



int SameflagRamCopy_Q(const unsigned char *pchar,int wide)	//ZIP Used 同标志位 拷贝，高低位相同，不交叉，无换页
{
	int i = 0,j = 0;
	int wide_w;
	int cc;

	ESTOP0;
	if(bFilehigh)	// 高位补齐
	{
		cc = *DataEnd;
		cc &= 0x0FF;	// 低位
		*DataEnd  = (cc | (pchar[j++]&0xFF00) );
		i++;
	}
	//-----------------------
	wide_w = (wide-i)/2;
	if(wide_w != 0){
		memcpy(&DataEnd[j],&pchar[j],wide_w); // 此时 bFilehigh 一定为 0
		j += wide_w;
		i += wide*2;
	}
	//-------------------------
	if(i != wide)	// 还有最后一个,放入 低位
	{
		DataEnd[j] = (pchar[j] & 0xFF);
		bFilehigh = 1;
	}else{
		bFilehigh = 0;
	}
	//------ 换页 --------------------
	DataEnd += j;
	if(Maxcharaddr <= (long)DataEnd) 	// 换页
	{
		if(Maxcharaddr < (long)DataEnd) ESTOP0;
		DataEnd = PlotFileBuf;
	}

	return j;
}


int DefferentflagRamCopy_Q(const unsigned char *pchar,int wide)	//  ZIP Used 同标志位 拷贝，高低位相同，不交叉，无换页
{
	int i = 0,j = 0,k=0;
	int wide_w;
	int cc;

	if(bFilehigh)	// 高位补齐
	{
		cc = *DataEnd;
		cc &= 0x0FF;	// 低位
		DataEnd[k++]  = (cc | ((pchar[j]<<8)&0x0FF00) ); //  取低8位 到 高8
		i++;
	}
	//-----------------------
	wide_w = (wide-k)/2;
	while(wide_w != k){
		cc 		 	 = ((pchar[j++]>>8)&0x0FF);			// 取高 8 位 到 低 8
		DataEnd[k++] = (cc | ((pchar[j]<<8)&0x0FF00) );	// 取低8位 到 高8
		i += 2;
	}
	//-------------------------
	if(i != wide)	// 还有最后一个,放入 低位
	{
		DataEnd[k] = ((pchar[j++]>>8)&0x0FF);			// 取高 8 位 到 低 8
		bFilehigh = 1;
	}else{
		bFilehigh = 0;
	}
	//------ 换页 --------------------
	DataEnd += k;
	if(Maxcharaddr <= (long)DataEnd) 	// 换页
	{
		if(Maxcharaddr < (long)DataEnd) ESTOP0;
		DataEnd = PlotFileBuf;
	}

	return j;
}
//#pragma CODE_SECTION(CopyFileString_ByByte, "RamFuncs")

void CopyFileString_ByByte(int dist,int wide)	// test ZIP Used 从串拷贝 字符串, wide 为字节数
{
	memcpy(DataEnd,(DataEnd-dist),wide);
	DataEnd += wide;
}

//#pragma CODE_SECTION(CopyFileString_Page, "RamFuncs")
void CopyFileString_Page(int dist,int wide)	// ZIP Used 从串拷贝 字符串, wide 为字节数
{
	int bscr_high,scr_empty_s,targ_empty_s;	// 距离 换页的距离
	int dist_w;
	unsigned char *pchar; // 源
	int i;

	//----- 计算 源 指 针 -------------------
	ESTOP0;
	if(wide < 3)  		ESTOP0; // 可能出错
	if(bFilehigh) 		dist_w = (dist)/2 ;
	else				dist_w = (dist+1)/2;
	if((dist%2) == 1)  	bscr_high = !bFilehigh; //  奇数
	else				bscr_high = bFilehigh;
	pchar 				= (DataEnd - dist_w); // 计算 源 指针
	if(pchar < PlotFileBuf)	pchar = (unsigned char *)((long)pchar + HPGLDATASIZE);	// 指向 需取 字符位置

	//--------------保存 ---------------------------
	scr_empty_s 	= GetFileRamSpace_A(pchar,bscr_high);	// 计算 距离 最大值 的字节数
	targ_empty_s 	= GetFileRamSpace_A(DataEnd,bFilehigh);	// 计算 距离 最大值 的字节数

	if(bFilehigh == bscr_high)	// 不需要交叉
	{
		if(targ_empty_s >= wide && scr_empty_s >= wide )
		{
			SameflagRamCopy_Q(pchar,wide); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}
		else if(targ_empty_s < wide)	// 源 与 目标 不存 同时 换页 或 相等
		{
			i = SameflagRamCopy_Q(pchar,targ_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
			if(DataEnd != PlotFileBuf) { ESTOP0; DataEnd = PlotFileBuf; }
			SameflagRamCopy_Q(&pchar[i],wide-targ_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}else { // 源 需 换页
			i = SameflagRamCopy_Q(pchar,scr_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
			pchar = PlotFileBuf;
			SameflagRamCopy_Q(&pchar[i],wide-scr_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}
	}
	else	// 要交叉
	{
		if(targ_empty_s >= wide && scr_empty_s >= wide ) //无换页
		{
			DefferentflagRamCopy_Q(pchar,wide); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}
		else if(targ_empty_s < wide)	//目标换页。  源 与 目标 不存 同时 换页 或 相等
		{
			i = DefferentflagRamCopy_Q(pchar,targ_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
			if(DataEnd != PlotFileBuf) { ESTOP0; DataEnd = PlotFileBuf; }
			DefferentflagRamCopy_Q(&pchar[i],wide-targ_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}else { // 源 需 换页
			i = DefferentflagRamCopy_Q(pchar,scr_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
			pchar = PlotFileBuf;
			DefferentflagRamCopy_Q(&pchar[i],wide-scr_empty_s); // 同标志位 拷贝，高低位相同，不交叉，无换页
		}
	}
}

//#pragma CODE_SECTION(CopyFileString_Q, "RamFuncs")
void CopyFileString_Q(int dist,int wide)	// ZIP Used 无换页 检测。 从串拷贝 字符串, wide 为字节数
{
	int bscr_high;	// 距离 换页的距离
	int dist_w;
	unsigned char *pchar; // 源

	//----- 计算 源 指 针 -------------------
	//ESTOP0;
	if(wide < 3)  		ESTOP0; // 可能出错
	if(bFilehigh) 		dist_w = (dist)/2 ;
	else				dist_w = (dist+1)/2;
	if((dist%2) == 1)  	bscr_high = !bFilehigh; //  奇数
	else				bscr_high = bFilehigh;
	pchar 				= (DataEnd - dist_w); // 计算 源 指针
	if(pchar < PlotFileBuf)	pchar = (unsigned char *)((long)pchar + HPGLDATASIZE);	// 指向 需取 字符位置

//	//--------------保存 ---------------------------
	if(bFilehigh == bscr_high)	// 不需要交叉
	{
		SameflagRamCopy_Q(pchar,wide); // 同标志位 拷贝，高低位相同，不交叉，无换页
	}
	else	// 要交叉
	{
		DefferentflagRamCopy_Q(pchar,wide); // 交叉位 拷贝，高低位相同，交叉，无换页
	}
}



//----------------------------------------------------------
I32 FileBytes_All = 0L;
void SaveFileStrtoRam_Q(const unsigned char *strx,int datalen) //  ZIP USED 从接收缓存 向 文件内存 存入数据
{
	int i; unsigned char cc;

	long len;
	//ESTOP0;
	//-------空间 不够  则等待 ---------
	len = GetDataBufEmptyLen()-1;
	while(len < datalen) {
		ESTOP0; DELAY_US(10000);
		len = GetDataBufEmptyLen()-1;
	} // 空间不够  等 10ms
	//---------------------------
	i = 0;
	if(bFilehigh)	// 需 填充 高位
	{
		//ESTOP0;
		cc = (*DataEnd & 0x7F);
		*DataEnd  = (cc | ((strx[i++]&0x7F) << 8));
		DataEnd++;
	}
	while(i < datalen)
	{
		cc = (strx[i++] & 0x7F);
		*DataEnd  = (cc | ((strx[i++]&0x7F) << 8));
		//ESTOP0;
		DataEnd++;
	}
	if(datalen%2 == 1)  bFilehigh = !bFilehigh; // 高字节 标志 取反
	if(i > datalen)	{
		//ESTOP0;
		if(!bFilehigh)	ESTOP0;	// 出错
		DataEnd--;
	}
	if((long)DataEnd >= Maxcharaddr )  {
		//ESTOP0;
		if((long)DataEnd > Maxcharaddr || ((long)DataEnd == Maxcharaddr && bFilehigh)  )	ESTOP0;	// 出错
		DataEnd = PlotFileBuf;
	}
}


void SaveFileStrtoRam_Page(const unsigned char *strx,int datalen) // 从接收缓存 向 文件内存 存入数据
{
	int i;

	long len;
	//ESTOP0;
	//-------空间 不够  则等待 ---------
	len = GetDataBufEmptyLen()-1;
	while(len < datalen) {
		ESTOP0;
		DELAY_US(10000);
		len = GetDataBufEmptyLen()-1;
	} // 空间不够  等 10ms
	//---------------------------
	for(i=0;i<datalen;i++)
	{
		if(bFilehigh){
			bFilehigh = 0;
			*DataEnd &= 0x00FF;	// 清 高 8 位
			*DataEnd |= (strx[i]<<8);
			if((long)DataEnd != Maxcharaddr )	DataEnd++;
			else								DataEnd = PlotFileBuf;
		}else{
			bFilehigh = 1;
			*DataEnd = strx[i];
		}
	}
}


void SaveFiletoRam(const unsigned char *strx, int datalen)	// 向 PlotFile 区存 文件字符
{
	long len2;


	//----- 长度 无 ，函数调用 出错 -----------
	if(datalen <= 0){
		ESTOP0;
		printf("\n Error,Frame no data. ");
		return;
	}
	//----- 到顶 的  空间计算 --------------
	len2 = GetFileRamSpace_A(DataEnd,bFilehigh);
	if(len2 <= 0) { ESTOP0;	len2 = 0; } // 出错

	//---------------------------------------
	//ESTOP0;
	if(datalen <= len2 ) // 空间够 则  直接保存
	{
		SaveFileStrtoRam_Q(strx,datalen);	// 快速 无分页保存
	}
	else
	{
		SaveFileStrtoRam_Page(strx,datalen);
		//repeatcutable = 0;  //clear repeat cut able flag
	}
	FileBytes_All += datalen;
}

int	bSaveGalvoZpara = 0,bSaveGalvoXYpara = 0;
int GalvoCompHead = 0;
extern int GetAsicIICompValue(char * buf, char * px,char *py, int *errorx ); //取 AcicII HEX 的数 补偿值 X,Y, 出错码在 errorx 中
extern GalvoCompXY GalvoCompData[];
extern int GalvoCompZData[];
extern int GetAsicIICompZValue(char * buf, char * pz, int *errorx ); //取 AcicII HEX 的数 补偿值 Z, 出错码在 errorx 中

int Galvo_read_save(unsigned char *strx,int opera,int *pdatalen)
{
	int errorx = SUCCEED;
	int i = 0,zhead=0,j=0;
	int datalen = *pdatalen;
	static int operax;
	//----- 长度 无 ，函数调用 出错 -----------
	switch(opera)
	{
	case 1:
		GalvoCompHead = 0;	//补偿数据首索引
		operax = opera;
	case 2:
	case 3:
	case 4:
	case 5:
	case 6:
	case 7:
	case 8:
	case 9:
		if(datalen <= 0){
			ESTOP0;
			printf("\n Error,Frame no data. ");
			return  SUCCEED;
		}
		if(opera != 1){ // 防止 重复写
			if(opera == operax)  { ssprintf(" CompData_Rep%d ",opera); break; }
			else				 operax = opera;	// 保存
		}
		while(datalen > (i+4))  // 写入缓存
		{
			if(GalvoCompHead < 4225) {
				i += GetAsicIICompValue((char *)&strx[i],(char *)&GalvoCompData[GalvoCompHead].xcomp,(char *)&GalvoCompData[GalvoCompHead].ycomp,&errorx);
				if(errorx)  return errorx;	// 返回出错 码
				GalvoCompHead += 1;
			}
			else { ESTOP0; } // 出错
		}
		break;
	case 10:	// 应用
		//ESTOP0;
		bSaveGalvoXYpara = 1; // 使用 XY 补偿参数， 会被主程序 扫描到并保存
		break;
	case 11:	// Z轴数据，马上使用
		if(datalen <= 0){
			ESTOP0;
			printf("\n Error,Frame no data. ");
			return  SUCCEED;
		}
		zhead = 0;
		while(datalen > (i+3))  // 写入缓存
		{
			if(zhead >= 289)	{ ESTOP0; break; }
			i += GetAsicIICompZValue((char *)&strx[i],(char *)&GalvoCompZData[zhead],&errorx);
			if(errorx)  return errorx;	// 返回出错 码
			zhead++;
		}
		bSaveGalvoZpara = 1; // 保存到 FPGA, 会被主程序 扫描到并保存
		break;
	case 21:	// 读取 GALVO_XY 补偿参数
	case 22:
	case 23:
	case 24:
	case 25:
	case 26:
	case 27:
	case 28:
	case 29:
	{
		int len = 470;
		ESTOP0;
		if(opera == 29) len = 465;
		i = (opera-21) * 65;
		zhead = 0;
		for(j=0;j<len;j++)
		{
			zhead += sprintf((char *)&strx[zhead],"%X,%X;",GalvoCompData[i+j].xcomp,GalvoCompData[i+j].ycomp );
		}
		*pdatalen = zhead;
		break;
	}
	case 31:
	{
		int len = 289;
		ESTOP0;
		for(j=0;j<len;j++)
		{
			zhead += sprintf((char *)&strx[zhead],"%X;",GalvoCompZData[j] );
		}
		*pdatalen = zhead;
		break;
	}
	case 41:  // 逻辑分析仪 数据  LogicData1
	{
		int len = 256;
		//ESTOP0;
		for(j=0;j<len;j++)
		{
			zhead += sprintf((char *)&strx[zhead],"%hX,%hX,%hX,%hX;",LogicData[0][j],LogicData[1][j],LogicData[2][j],LogicData[3][j] );
		}
		*pdatalen = zhead;
		break;
	}
//	case 42:  // 逻辑分析仪 数据  LogicData2
//	{
//		int len = 128;
//		int k;
//		for(j=0;j<len;j++)
//		{
//			k = j+128;
//			zhead += sprintf((char *)&strx[zhead],"%hX,%hX,%hX,%hX;",LogicData[0][k],LogicData[1][k],LogicData[2][k],LogicData[3][k] );
//		}
//		*pdatalen = zhead;
//		break;
//	}
	default:
		break;

	}
	return errorx;
}

extern int SetGalvoXY_CompBase(U16 posxy,int comx,int comy,int bXzero); // 边框补偿值(位置 X==0 或 Y==0 时的补偿），X为高128
extern int SetGalvoXY_CompData(U16 posx,U16 posy,int comx,int comy);	// 中间数据补偿
extern int SetGalvoZ_CompData(U16 posxy,U16 comz); // Z轴焦平面补偿数据， 128 点
extern void GetGalvoComPara_pps(U16 *ppsX,U16 *ppsY);  //取 标定 范围 的补偿值 pps

//------振镜XY 补偿参数 写入 FPGA ---------
int GalvoCompXYtoFpga()
{
	int nRet = SUCCEED;
	int i = 0,k,j;
	int thiscomx,thiscomy; // 先平移 一段距离
	U16 ppsX,ppsY;
	F32 ppsValX,ppsValY;
	F32 comppsX,comppsY;

	F32 comx,comy;
	F32 complsx,complsy;
#define COMCONST 10
#define H32COM  COMCONST*32

	//----------256  基准行 rsm 清0 -----------------
	for(i=0;i<256;i++)
	{
		nRet = SetGalvoXY_CompBase(i,0,0,0 ); // 256  基准行
		if(nRet != SUCCEED)  return nRet;
	}
	//----------------------------
	//ESTOP0;
	GetGalvoComPara_pps(&ppsX,&ppsY); // 取标定宽度差值 units:pps
	//ESTOP0; //ppsX = ppsY = 0.0;
	ppsValX = ppsX;  	ppsValY = ppsY;
	ppsValX /= 64;  	ppsValY /= 64;
	ppsValX = 0.0;		ppsValY = 0.0;  // 取消缩小
	//--- 先写基准值 base ----GalvoCompData 源数据是按x=0,1,...65 行的顺序排列 -----------
	comppsX = FtoINT(ppsX/2); // 取一半
	comppsY = FtoINT(ppsY/2); // 取一半
	thiscomx = H32COM; // 30*32 = 960
	comx = comppsX ;
	complsx = 0.0; //FtoINT((thiscomx) + (comx));
	for(i=0;i<65;i++)    // X=0 行, Y 变
	{
		thiscomy = H32COM -i*COMCONST ;
		comy = comppsY - i*ppsValY;
		complsy = 0.0; //FtoINT((thiscomy) + (comy));
		nRet = SetGalvoXY_CompBase(i,GalvoCompData[i].xcomp+complsx,GalvoCompData[i].ycomp+complsy,1 ); // X==0 基准行
		if(i== 64) nRet = SetGalvoXY_CompBase(i+1,GalvoCompData[i].xcomp+complsx,GalvoCompData[i].ycomp+complsy,1 ); // X==0 基准行

		if(nRet != SUCCEED)  return nRet;
	}
	thiscomy = H32COM; // COMCONST*32 = 960
	comy = comppsY ;
	complsy = 0.0; //FtoINT((thiscomy) + (comy));
	for(i=0;i<65;i++)    // Y=0 列， X 变
	{
		thiscomx = H32COM -i*COMCONST ;
		comx = comppsX - i*ppsValX;
		complsx = 0.0; //FtoINT((thiscomx) + (comx));
		k = i*65;
		nRet = SetGalvoXY_CompBase(i,GalvoCompData[k].xcomp+complsx,GalvoCompData[k].ycomp+complsy,0 ); // Y==0 基准行
		if(i== 64) nRet = SetGalvoXY_CompBase(i+1,GalvoCompData[k].xcomp+complsx,GalvoCompData[k].ycomp+complsy,0 ); // Y==0 基准行

		if(nRet != SUCCEED)  return nRet;
	}
	//--- 再写X,Y非0 的补偿值  ----GalvoCompData 源数据是按x=0,1,...65 行的顺序排列 -----------
	for(i=1;i<65;i++)    // X 非 0 行
	{
		thiscomx = H32COM -i*COMCONST ;
		comx = comppsX - i*ppsValX;
		complsx = 0.0; //FtoINT((thiscomx) + (comx));
		for(k=1;k<65;k++) // Y 非 0 列
		{
			thiscomy = H32COM -k*COMCONST ;
			comy = comppsY - k*ppsValY;
			complsy = 0.0; //FtoINT((thiscomy) + (comy));
			j = 65*i + k;
			nRet = SetGalvoXY_CompData( i-1, k-1,GalvoCompData[j].xcomp+complsx,GalvoCompData[j].ycomp+complsy);

			if(nRet != SUCCEED)  return nRet;
		}
	}
	return nRet;
}



//------振镜Z 聚焦补偿参数 写入 FPGA， 需加入 Z 基准值 ---------
int GalvoCompZtoFpga()
{
	int nRet = SUCCEED;
	int i ,j,k,n=0;

	//--------------- 只写 289 -------------------
	for(i=0;i<16;i++)    // X  行
	{
		for(k=0;k<16;k++) // Y  列
		{
			j = 16*i + k;
			nRet = SetGalvoZ_CompData(j,GalvoCompZData[j+n] ) ; // GalvoCompZData
			if(nRet != SUCCEED)  return nRet;
		}
		n++;
	}
//	for(i=0;i<256;i++)	// 只写 128
//	{
//		nRet = SetGalvoZ_CompData(i,GalvoCompZData[i] ) ; // GalvoCompZData
//		if(nRet != SUCCEED)  return nRet;
//	}
	return nRet;
}


extern int bZipFileReceive ;
extern void ( * Savefilechar)(char cc);
extern int ReceiveIni_File(const unsigned char *Recbuf,int len,int bExpand); // bExpand 影响 指针 移动
extern void UncodeZipfile_Frame(unsigned char *str_buf,U16 strlenx,int bExpand);	// bExpand 影响指针移动。  文件解码， 根据 Zip_CL1解码文件到 File 中
extern void	SetFlyCutPara(U32 Flynumeric,U16 bFly);
extern void	SetEncoderPara(U32 FilterTime,U16 ABsel);
extern void SetGalvoEncoderDirect(U16 direct);
extern void SetGalvoXYChange(int bChg); // 振镜，电机 x,y,z,u 方向设定

StartCmd CutCmdBlock = {0,0,0,0,100.0f};	// 切割命令 块 CutCmdBlock
int bSetLaserParaFresh = 0;
int bSetGalvoDirFresh = 0;

bool OnDealProtocol(bufferqueue *pReceive)	//(char *buff,int len,int cmd,int opera)  //in main,  buf 实际为  RecBuf[SCIARXBUFSIZE+4]
{
	int bOver;
	int nRet1;
	int i,cnt;
	char *pc;	//最多4座标 x,y,z,u
	long address;
	char bufx[20];
	CPU_SR_ALLOC();
	int nRet;
	int UseModel;

	//----------------------------------------------
	char * buff 	= (char *)pReceive->RecBuf;
	int len 		= pReceive->len;
	int cmd 		= pReceive->cmd;
	int opera 		= pReceive->opera;

	//--------------------------
	if(len > SCIARXBUFSIZE+1 ) len = SCIARXBUFSIZE+1;	// 最多 6010 个
	nRet = FALSE;	// 不 需 要 再 取 命 令
	switch(cmd)
	{
		case EXPAND_CMD_PC:		//一般用于发送，不会在此响应。PC不会向DSP发送，是由 DSP 外PC 发送命令。 扩命令 的响应
			ExpandCmd_Deal(opera,&buff[6],len-10);	//  前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt, 外扩命令 回应 处理
			break;
	//--------文件传输---------------------------------
		case RECEIVER_INIT : //	需 main 响应 	0x02 //初始化接收端 ( 宽)

		//	ZFMFunction(0);	// 再覆膜抬起

			NewHpglFileRec_ini();		//内存初始化
			DisableInterrupt;
			FileBytes_All = 0;
			EnableInterrupt;
			//----- 加密处理，解压 --- 设置 bReceiveDstart---------
//			if(opera == 1)  // UnZip
//			{
//				ESTOP0;
//				nRet = ReceiveIni_File((unsigned char *)&buff[6],len-11,pReceive->bExpand); //pReceive->bExpand 影响指针移动 。 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
//				if(nRet != SUCCEED) //  解码出错
//				{
//					KorymodemStart = 0;  // 清除 文件 接收
//					bZipFileReceive = 0; // 清除 解码 标志
//					SendDatasToSCIA_2(CASE_NAK,nRet,1,"F");
//					printf(" ZIP_INI_ERROR !\n"); // ZIP 初始化出错
//					break;
//				}else{ // ZIP 解码成功
//					SendDatasToSCIA_2(cmd,SUCCEED,1,"F");  //成功
//					bZipFileReceive = 1; // 设置 解码 标志
//				}
//			}

			break;
		case RECV_FILE : //		    0x03 //传输文件 , save file to sram

        	//---保存数据 --- save data block//save -----
			if(bZipFileReceive == 0)	// 非压缩状态
			{
				int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
				unsigned char *scraddr = (unsigned char *)&buff[6];
				SaveFiletoRam(scraddr,datalen);	// 保存 数据
			}
			else{	// 压缩状态
				ESTOP0;
				UncodeZipfile_Frame((unsigned char *)&buff[6],len-11,pReceive->bExpand); //pReceive->bExpand 影响指针移动 。 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
			}
			break;
		case TRANS_COMPLETE  : //    0x04 //文件传输完毕
		case SENDER_CANCEL  : //     0x05  //文件发送者取消
			// 双横梁  插入 PG 指令
			//--- 加 3 个 结束符 ---------
			for( i = 0; i < 3; i++)	//加结束符
			{
				SaveFileChar_Page(ENDCODE);
			}
			break;
		case RECEIVER_CONTINUE : //  0x08  //请求继续
			//nRet = FILECMD;	//  需 要 再 取 命 令
			break;
		//------ 写 	激光振镜补偿参数 -------------
		case GALVO_PARA:		// 激光振镜补偿参数  			j += sprintf(&pc[j],"%hX,%hX,%hX,",Motor12Status,Motor34Status,Motor56Status);
			if(dspstatus != DSPIDLE ) 	//空 闲
			{
				SendDatasToSCIA_2((0x80|GALVO_PARA),DSPBUSY,0,0); //dsp 忙 FRAMENOERR
				break;
			}
			if(opera <= 11 && opera >0 ) // XY
			{
				int nRet = SUCCEED;
				int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
				unsigned char *scraddr = (unsigned char *)&buff[6];
				nRet = Galvo_read_save(scraddr,opera,&datalen);	// 保存 数据
				if(nRet == SUCCEED)	SendDatasToSCIA_2(GALVO_PARA,opera,0,0); //返回 正常接收
				else				SendDatasToSCIA_2((0x80|GALVO_PARA),nRet,0,0); // 格式出错
			}else if((opera <30 && opera >20) || opera == 31)	// 读参数
			{
				int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
				unsigned char *scraddr = (unsigned char *)&buff[6];
				nRet = Galvo_read_save(scraddr,opera,&datalen);	// 读出  数据
				SendDatasToSCIA_2(GALVO_PARA,opera,datalen,&buff[6]);	// 发送读出参数

			}else if(opera == 40) { // 飞行切割参数

				int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
				unsigned char *scraddr = (unsigned char *)&buff[6];
				nRet = Galvo_read_save(scraddr,opera,&datalen);	// 读出  数据
				SendDatasToSCIA_2(GALVO_PARA,opera,datalen,&buff[6]);	// 发送读出参数

			}else if(opera == 41) { //读取 内置 逻辑分析仪 数据  LogicData

				int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
				unsigned char *scraddr = (unsigned char *)&buff[6];
				nRet = Galvo_read_save(scraddr,opera,&datalen);	// 读出  数据
				SendDatasToSCIA_2(GALVO_PARA,opera,datalen,&buff[6]);	// 发送读出参数

			}else{  //帧号 不正确
				SendDatasToSCIA_2((0x80|GALVO_PARA),FRAMENOERR,0,0); // 帧号 不正确
			}
			break;
		case  GALVO_CUT: //	 激光切割命令
		{
			int datalen = len-6-5; // 前面 6 个不是plt, ETX+ETX+CRC 有 5 位 非 plt
			//ESTOP0;
			if(dspstatus == DSPCUTTING) // 切割 状态时需 取消
			{
				switch(opera) {
				case 0: { m_bStop = 1; break; } // 设置 取消 键
				case 13: { bWaitPC = 0;  break; } // PC 触发 循环  F_WSH  		bWaitPC = 1;
				case 14: { bWaitPC = 0; m_bStop = 1; break; } // 取消 F_WSH
				default: break;
				}
				//if(opera == 0) { m_bStop = 1; } // 设置 取消 键
				SendDatasToSCIA_2(GALVO_CUT,opera,datalen,&buff[6]);	// 发送成功
				break;

			}else if(dspstatus == DSPIDLE)
			{
				U32 ccnt = CutCmdBlock.times;
				U32 ABSel,FlySel;
				switch(opera)
				{
				case 0:  // 无反应， 直接退出
					//SendDatasToSCIA_2(GALVO_CUT,opera,datalen,&buff[6]);	// 发送成功
					break;
				case 1:  	// 立即切割
				case 2:		// 等待射标
					CutCmdBlock.CmdMode = opera;
					CutCmdBlock.Distancemm = 0.0; // 长度 先清 0
					//if(CutCmdBlock.CmdMode > 2) CutCmdBlock.CmdMode = 2;
					//if(CutCmdBlock.CmdMode < 0) CutCmdBlock.CmdMode = 0;
					CutCmdBlock.CuttingStatus = 1; // 0 ---未切割  ，1---正在切割，2---正在等待，
					CutCmdBlock.bActive = 1; // 启用
					GetAsicIIValue(&buff[6],&ccnt); // 取切割次数
					CutCmdBlock.times = ccnt;
					//--------- 回复 -------------------
					printf("\n Start GALVO_cut! ");
					dspstatus = DSPCUTTING;	//切割
					break;
				case 3:		// 编码器选项参数设定
					printf("\n Encoder Set! ");
					i = 6;
					i += GetAsicIIValue(&buff[i],&ccnt); // 取滤波时间
					//ESTOP0;
					if(ccnt > 8100) { ESTOP0; ccnt = 8100; }
					i += GetAsicIIValue(&buff[i],&ABSel); // AB 相选择
					SetEncoderPara(ccnt,ABSel); // 写入  m_Para.ExpandPara
					bSetLaserParaFresh = 1;	// 写入 FPGA, 参数刷新 置 1
					break;
				case 4:		// 飞行切割参数设定
					printf("\n Flycut Set! ");
					i = 6;
					i += GetAsicIIValue(&buff[i],&ccnt); // 取飞行切割 齿轮比
					//ESTOP0;
					if(ccnt > 65535)  ccnt = 65535;
					i += GetAsicIIValue(&buff[i],&FlySel); // 是否开启飞行切割
					SetFlyCutPara(ccnt,FlySel); 			// 写 入 m_Para ,FlyCutPara
					//ESTOP0;
					bSetLaserParaFresh = 1;	// 写入 FPGA 参数刷新 置 1
					break;
				case 5:		//---振镜，电机 x,y,z,W 方向设定---
					printf("\n XYZV Dir Set! ");
					i = 6;
					i += GetAsicIIValue(&buff[i],&ccnt); // 取飞行切割 齿轮比

					//ESTOP0;
					SetGalvoEncoderDirect(ccnt); // 设置 方向
					SetGalvoXYChange(ccnt&(1<<4)); // 设置 XY 交换 标志

					bSetLaserParaFresh = 1;	// 写入 FPGA 参数刷新 置 1, XY 交换
					bSetGalvoDirFresh = 1;	// 方向 写入 FPGA 参数刷新 置 1
					break;
				case 6:		//---振镜，电机 x,y,z,u 方向设定---
					printf("\n Clr_Count ! ");
					CutTimesCount = 0L; // 统计次数清 0
					break;


				default:
					break;
				}
				SendDatasToSCIA_2(GALVO_CUT,opera,datalen,&buff[6]);	// 发送成功
			}
			else{
				SendDatasToSCIA_2((0x80|GALVO_CUT),DSPBUSY,0,0); // 其它状态 拒绝接收
			}
			break;
		}
	//--------- 写 笔 压 -------- 未 保 存 到  eeprom 中 -----------------------
		case WRITE_PENPRESSURE:
//			if(dspstatus != DSPIDLE || bManual) 	//空 闲
//			{
//				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0); //dsp 忙
//				break;
//			}
//			printf(" Write pen pressure!");
//			i = ReadPressureFromParaBuffer(opera,&CutterValue_fix,(unsigned int*)buff); // 将 pc 值 加 到 笔 压 中
//			PenPressureAdjust(opera,&CutterValue_fix);	// 校 正 笔 压
//			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
//			WritePenpressureToFPGA(opera,&CutterValue_fix);// 写 入 FPGA
//			bToEEprom = PCTOEEPROM;
//			SetSaveParaFlag();	//bNeedSavePara = 1;	//保存参数	写入 EEPROM
			break;
	//------------------读 参 数--------------------------------------
		case QUERYREADPARA  :	//请求读参数
			if(!bEnReadPara)	// 参数不允读
			{	printf(" Refused read ");
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);
				break;
			}
			printf(" Read para");
			pc = GetIntStr(opera,&len);  		//j += sprintf(&pc[j],"%hX,%hX,%hX,",Motor12Status,Motor34Status,Motor56Status);
			ClrParaFresh();	// 清除  参数刷新 标志
			pc[2] = 0;
			printf(pc);  //  参数 帧号
			i = PushCutterValueTo(opera,&CutterValue_buff,(unsigned int*)buff);	// &ParaSendBuffer[0]);
			SendDatasToSCIA_2(CASE_ACK,opera,i,buff);	// (char *)&ParaSendBuffer[0]); 	//请求读参数
			break;
	//------------------写 参 数--------------------------------------
		case QUERYWRITEPARA	:	//请求写 request write buffer
			if(dspstatus == DSPCUTTING || !bEnWritePara) 	// 切割 或 不允许写 则  dsp 忙
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);
				break;
			}
			if(bNeedSavePara)	//上次参数未保存
			{
				SendDatasToSCIA_2(CASE_NAK,PARAUNSAVE,0,0);
				break;
			}
			printf(" Request write para!");
			bParaWrite = 1;
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
			break;
		case WRITEPARA 		:	//写 write parameters to buffer
			if(bNeedSavePara)	//上次参数未保存
			{
				SendDatasToSCIA_2(CASE_NAK,PARAUNSAVE,0,0); 	//上次参数未保存
				break;
			}
//			if(opera == 81)	// 铣刀 头型号, 1Kw, 3.6Kw
//			{
//				unsigned long millno,daochen; int i;
//				i = 6;
//				i += GetAsicIIValue(&buff[i],&millno);
//				i += GetAsicIIValue(&buff[i],&daochen);
//
//				MillType = (millno & 0x0F);	// 取低 4 位 , 0--1kw,1---3.6kw, 2--1kw,10mm导程
//				SaveMillTypeToEEprom(MillType,daochen);	// 保存 铣刀类型参数
//
//				break;
//			}
			if(!bParaWrite)	 // 写 需 要 初 始 化
			{
				SendDatasToSCIA_2(CASE_NAK,WRITEPARANEEDINI,0,0); // 写 需 要 初 始 化
				break;
			}
			// 读 来 自  PC 的 参 数 到  CutterValue_buff 或 SpecialPara_buf 中
			ReadParaFromParaBuffer(opera,&CutterValue_buff,(unsigned int *)&buff[6]); //save to CutterValue_buff
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
			buff[140] = 0;
			ssprintf(" Wpara%-hd,",opera,&buff[6]);	//printf(" Write para!");
			break;
		case WRITEPARAFINISH:	//写完成,交换数据,存盘(查状态)
			if(!bParaWrite)		//写
			{
				SendDatasToSCIA_2(CASE_NAK,WRITEPARANEEDINI,0,0); //写需要初始化
				break;
			} 
			ClrParaFresh();	// 清除  参数刷新 标志
			//此处不能有 break; WRITEPARAFINISH 与 SAVE_ALLPARA 同
	//----------- 保 存 所 有 参 数-------save to eeprom-------
		case SAVE_BUFFERPARA:	//33	use buffer parameters and save to eeprom .
			UseModel = PCTOEEPROM;
			goto ErrChkLoop;
		case ONLYUSEPARA:		//39 use buffer parameters,but not to eeprom
			UseModel = ONLYUSE;
ErrChkLoop:
			if(dspstatus == DSPCUTTING || !bEnWritePara) 	// 切割 或 不允许写 则  dsp 忙
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);
				break;
			}
			PCSaveParameters(UseModel);
			break;
		case LOADEEPROMTOBUFFER: //load buffer contents to buffer
			if(bNeedSavePara)
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);
				break;
			}
			ClrParaFresh();	// 清除  参数刷新 标志
			SendDatasToSCIA_2(CASE_ACK,opera,11,"LOADETOBUFF");
			CutterValue_buff = CutterValue_fix;	//ReadParaFromEEprom(&CutterValue_buff);	// 调 用 eeprom 参 数
			break;
		case WRITEPARACANCEL:	// 写 参 数 取 消, 写 取 消
			printf(" write para cancel!");
			bToEEprom = 0;	bNeedSavePara = 0;
			bParaWrite = 0;		//取消写
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
			break;
	//-------------------键值响应--------------------------------------
		case ARROWKEY:	//手柄移动
			PCHandlerRep(opera);	//pc手
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);	//确认成功
			break;
		case OTHERPCKEY:			//电脑键值响应
			PCKeyRep(opera);		
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);	//确认成功
			break;
	//--------------------命令查询--状态-------------------------------------
		case QUERY_STATUS:		//0x10	//
		{	int len;
			pc = GetIntStr(AlarmStatus,&len); //AlarmStatus , 查询报警刺?
			for(i=0;i<len;i++) {bufx[i] = pc[i]; }
			GetByteStr(&bufx[i],CBoardMark);  // 最多 15bytes
			len += 2;
			bufx[len++] = ',';
			if(bManual)	 SendDatasToSCIA_2(CASE_ACK,DSPMANUALMOVE,len,bufx);	//查询状态 手动
			else		 SendDatasToSCIA_2(CASE_ACK,dspstatus,len,bufx);	//查询状态
			break;
		}
		//------- 实时数据 转换 ----------------
		case REALDATACONVERT:	//	0x11	// 转换 实时数据内容
			  SendDatasToSCIA_2(REALDATACONVERT,opera,0,0); // 成功
			  bOscilloscope = opera;	// 设置 实时数据 显示 方式
			break;
	//----------------读 当  座 标----------------------------------
		case READ_COOR	:	// 读 当 前 座 标
			pc = GetRealTimeInfomationStr(opera,&i,1);	//取实时座标及状态信息 取座标址
			SendDatasToSCIA_2(CASE_ACK,opera,i,pc);	//返回座标
			break;
		case READ_ENCODER:	// 读 编 码 器 值 , 操 作 码 1-x,2-y,3-z,4-u,5-v,6-w,7--x,y,z,u.8--x,y,z,u,v,w ,座标放在内容中
			printf(" Rd_Fpga_Encoder!");
			pc = GetEncoderStr(opera,&i);	//取 编 码 器 值 字 符 串, 返回 长度 i
			SendDatasToSCIA_2(CASE_ACK,opera,i,pc);	//返回编 码 器
			break;
	//------- 读 伺服 电机 出错 码 -------------
		case READSVSTATE:  //读 伺服 电机 出错 码
			printf(" Rd_SVON_State! ");
			if(dspstatus == DSPCUTTING)
			{ SendDatasToSCIA_2(UNREADSVSTATE,DSPBUSY,0,0);  break;} // DSP 忙, 拒绝 读
			if(opera)	{ // 设置 读 出错码 事件
				INT8U err;
				UserReadBit = opera;
				err = SetSem_Flg(0x0200);	// Sem_Flg 0x0200 设置 读 485出错码 OSFlagPost( Sem_Flg, (OS_FLAGS)0x0200, OS_FLAG_SET,  &err ); //
				if(err != OS_ERR_NONE){
					//const char *ps = Get_OSErrorStr(err);
					ErrorMessage("\n FLG_ER:");  // 应急发 送, 无完整性 限止
					//ErrorMessage(ps);  // 应急发 送, 无完整性 限止
				}
			}
			break;
	//-------- 设置 波特 率 ---------------
		case SETBAUD:	// 设置 波特 率
			if(dspstatus == DSPCUTTING || KorymodemStart) // 或接收文件
			{ SendDatasToSCIA_2(UNSETBAUD,DSPBUSY,0,0);  break;} // DSP 忙, 拒绝 读
			else{ // 设置 波特率
			  SendDatasToSCIA_2(SETBAUD,opera,0,0); // 成功
			  if(GetComBaud(opera))	// #warn "波特率 未完成"
			  {
				  OSTimeDly(100); // 等 200ms
				  scia_fifo_init();	// 重新 ini scia  512000
			  }

			}
			break;
	//-------- 读 FPGA 数据 ----------
		case READ_FPGADATABLOCK:	// 读 FPGA状态值(所有电机状态及报警) 6 读 FPGA 版本号
			printf(" Rd_Fpga_Data!");
			pc = GetFpgaStr(opera,&i);	//取座标字符串
			SendDatasToSCIA_2(CASE_ACK,opera,i,pc);	//返回FPGA状态
			break;
		case READ_DSPFILE: //--读DSP的文件-------MotionVarBlock + HpglFile---未完成------------
			printf(" Rd_dsp_file!");
			if(buff[6] != ETX ) GetAsicIIXRamAddress(&buff[6],&address); else address=0L;// 取 地 址
			i=PushDspFileTo(opera,address,(unsigned int *)buff);	// 不会从 EEPROM 中读数，只从内存读取。  &ParaSendBuffer[0]); // 将 内 容 加 入 内 容 中
			SendDatasToSCIA_2(CASE_ACK,opera,i,buff);	// (char *)&ParaSendBuffer[0]);	//返回文件内容
			break;
	//------------READ_SERIAL-----------------------------------------
		case READ_SERIAL:	//读序号
			if(opera == 1)		SendDatasToSCIA_2(CASE_ACK,opera,14,SpecialPara.version);// 序 列 号
			else if(opera == 2)	SendDatasToSCIA_2(CASE_ACK,opera,15,VersionNum);//dsp 版 本 号
			else if(opera == 5)	SendDatasToSCIA_2(CASE_ACK,opera,16,PLCVerStr);// PLC 板本号
			else if(opera == 3)	   // 手 操 器 版 本 号
			{	
				if(dspstatus != DSPCUTTING)  // 非切割状态
				{	
					if(!bPannelIni && bManualPad)	GetPannelVersion();		//取 手操器版本号 ,0--- 断 线 , 1--- 读 正 常
					pc = GetIntStr(PanelSerialNo,&len); 
					SendDatasToSCIA_2(CASE_ACK,opera,len,pc); 
				}
				else //切割不允许查 MANUAL PAD 板状态
					SendDatasToSCIA_2(CASE_NAK,DSPBUSY,8,"QIYUREAD"); //出错

			} 
//			else if(opera == 4)   // c 板 版 本 号
//			{
//				cmd = READCBOARDINFO;	// 读 C 板 信 息
//				opera = 0;				// 版 本 号
//				goto CBoardInfoLoop;
//			}
			break;
	//---------读笔压---------------------------
		case READ_PENPRESSURE: //读笔压--
			printf(" Read pen pressure!");
			i=PushPenpressureTo(opera,&CutterValue_fix,(unsigned int*)buff);	//&ParaSendBuffer[0]); //读  入内容中
			SendDatasToSCIA_2(CASE_ACK,opera,i,buff);	// (char *)&ParaSendBuffer[0]);	// 返 回 参 数 内 容
			break;

	//--------------------在 TSK 中 响 应 -------------------------------------
		case WRITE_TO_EEPROM: // 向 eeprom 写入 8bytes 字节
		{
			char exdata[9]; 
			unsigned int exdata1[9],i;
			GetAsicII8bytes(&buff[6],exdata,8);	//取 8 数 值
			for(i=0;i<8;i++) exdata1[i] = exdata[i];

			if(dspstatus == DSPCUTTING)  // 切割状态
				SendDatasToSCIA_2(cmd,DSPBUSY,3,"NAK");
			else
			{
				if( opera > 100 && opera <= 145) // 100~145 DSP 专用, 保护区
					SendDatasToSCIA_2(cmd,DSPREFUSEWRITE,3,"NAK"); // 应答  DSPREFUSEWRITE
				else		// 1~100, 146~269	
				{
					#define WRITEEEPROM 0
					SendDatasToSCIA_2(cmd,opera,3,"ACK"); // 应答成功
					ExternalDataRead_Write(opera,exdata1,WRITEEEPROM); // 写数据到 exdata 中
					if(opera == 65)	bHighExpand_500 = 1;// 高度巡航数据写完 , 需启动扩展
				}
			}	
			break;
		}
		case READ_FROM_EEPROM: // 从 eeprom 读取 8bytes 字节
		{
			if(opera > 269) // >269 奘?
				SendDatasToSCIA_2(cmd,DSPREFUSEWRITE,3,"NAK"); // 应答  DSPREFUSEWRITE
			else
			{
				unsigned int exdata[9],i;
				char datastr[50];
				#define READEEPROM 1
				ExternalDataRead_Write(opera,exdata,READEEPROM); // 读  External data 中
				i = GetBytesToStr(datastr,exdata,8);	// 将 8 bytes ?为 str
				SendDatasToSCIA_2(cmd,opera,i,datastr);	// 送回到 PC 机
			}
			break;
		}

		//----- 写 高度巡航 数据 -----------------
		case WRITE_HIGHMAP: // 485 方式的 高度巡航数据 15k
			break;
		case READ_HIGHMAP:  // 读 高度 巡航数据
		{
			break;
		}
		case READ_MEMVAR:	//Read opera index's var, 读 opera 对应的 变量值
		{
			U16 var;
			printf(" Rd_MoDao_Var!");

			switch(opera)
			{
			case 1: // 磨刀量
				var = 0;
				if(MotionVarBlock.FPGAIOsCtrl.pen1234ctrl.bit.pen1)		var |= 0x01; //Bit7:IOOUT1, 笔， 砂轮靠近
				var <<= 1;
				if(MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR6)  	var |= 0x01;  //Bit6:CLROUT6砂轮  bit6 Bit6:CLROUT6砂轮
				var <<= 1;
				if(DspIOBlock.X005)										var |= 0x01; //压料盘Bit5:IOOUT5 压料盘，0-抬，1-落
				var <<= 1;
				if(DspIOBlock.X010)										var |= 0x01; // EOTBit4:IOOUT10裁刀振动，1振，0关
				var <<= 1;
				if(MotionVarBlock.FPGAIOsCtrl.motr56ctrl.bit.CLR5)		var |= 0x01; //磨振动刀上/下。0-上Bit3:CLROUT5,磨振动刀上/下。0-上
				var <<= 1;
				if(IsFpga_PWM2_out())									var |= 0x01; //pwm2 输出，砂轮速度Bit2:SP2OUT6-PWM输出，砂轮转
				var <<= 1;
				if(MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4)		var |= 0x01; //SP2OUT4 输出，砂轮开启速Bit1:SP2OUT4值，砂轮旋转.0-
				var <<= 1;
				if(IsFpga_PWM1_out())									var |= 0x01; //pwm1 输出，砂轮压力关Bit0:CLROUT4-PWM输出,砂轮压力
				i = GetInt16Str((char *)SendFrame,var,HEXFORMAT);		// 将 30 words  为 str  SendFrame
				SendDatasToSCIA_2(cmd,opera,i,(const char *)SendFrame);	// 送回到 PC 机
				break;
			case 2:
			{
				I16 jiao; // 0.1度
				GetModaoJiao(1,&jiao);
				i = GetInt16Str((char *)SendFrame,jiao,HEXFORMAT);	// 将 30 words  为 str  SendFrame
				SendDatasToSCIA_2(cmd,opera,i,(const char *)SendFrame);	// 送回到 PC 机
			}
				break;
			case 3:
			{
				I16 jiao; // 0.1度
				GetModaoJiao(2,&jiao);
				i = GetInt16Str((char *)SendFrame,jiao,HEXFORMAT);	// 将 30 words  为 str  SendFrame
				SendDatasToSCIA_2(cmd,opera,i,(const char *)SendFrame);	// 送回到 PC 机
			}
				break;
			default:
				break;

			}
			break;
		}
	//------------- 将 当 前 参 数 保 存 为 默 认 参 数 , 操 作 码 无 效 --------------------
		case SAVEASDEFAULT:	// 保存为默认参数
			if(dspstatus != DSPCUTTING)	// 非 切割状态
			{
				SendDatasToSCIA_2(cmd,opera,3,"ACK"); 		// 应答成功
				Save_ReadDefaultToE2PROM(SAVEDEFAULTPARA,0); // user save 保 存 , 0 表示次数需加 1
			}
			else
			{
				SendDatasToSCIA_2(cmd,DSPBUSY,3,"NAK");
			}
			break;
	//-------- 设置 双机 模式 ---------------
		case SETDOBULM:	//设置 双机 模式
			if(dspstatus == DSPCUTTING || KorymodemStart) // 或接收文件
			{ SendDatasToSCIA_2( cmd|0x80 ,DSPBUSY,0,0);  break;} // DSP 忙, 拒绝
			else{ // 设置
			  if(!opera)	// 设置为单
			  {
				CardModel = 0;  // 设置为单
			  	SendDatasToSCIA_2(cmd,opera,0,0); // 成功
			  }else{ // 设置为 双
					if(opera == ((SpecialPara.funcword2 >> 2) & 0x03))	// 与特殊参数同
					{
						CardModel = opera;
						SendDatasToSCIA_2(cmd,opera,0,0); // 成功
					}
					else
					{ 	SendDatasToSCIA_2( cmd|0x80 ,opera,0,0); } // 拒绝
			  }
			}
			break;
	//------------- 图文刀 方向 清 0 ---------------
		case RESETTUWENDIR: //图文刀 方向 清 0
			if(dspstatus == DSPCUTTING)	{ // 只有空闲才能 清0 图文刀方向
//				if(opera)	TuWen2Dir = 0L;
//				else		TuWen1Dir = 0L;
				SendDatasToSCIA_2(cmd,opera,0,0); // 成功
			}else{
				SendDatasToSCIA_2( cmd|0x80 ,DSPBUSY,0,0); // DSP 忙, 拒绝
			}
			break;
	//------------- 退出 DSP PL 同步 等待 状态  ---------------
		case EXITSYNWAIT: //退出 DSP PL 同步 等待 状态
			SendDatasToSCIA_2(cmd,opera,0,0); // 成功
			DisableInterrupt;
			bWaitPCSyn = 0;	//清 0 等 待标志
			EnableInterrupt;
			break;

			//-------------使用默认参数, 操作码无效--------------------
		case LOADDEFAULTPARA:	//	0x21	//使用默认参数, 操作码无效
			if(dspstatus == DSPCUTTING || bManual) 	//dsp 忙
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);
				break;
			}
			if(bNeedSavePara)	//上次参数未保存
			{
				SendDatasToSCIA_2(CASE_NAK,PARAUNSAVE,0,0);
				break;
			}
			printf(" Load default para!");
			UseDefaultPara(opera);	//执 默认参数
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
			break;
	//----------------关 闭手 操 器----------------------------------
		case CLOSEMANUALPAD: //关 闭手 操 器
			bManuanPad = opera;
			if(!bManuanPad)	printf(" Close ManualPad!");	//关闭手操器
			else			printf(" Open ManualPad!");		//打开手操器
			SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
			break;
	//---------------点 动 移 动---------------------------------------
	//-点动移动.操作码无效,移动距离 内容中,无小数,分正负(不鱿�'+'或'-')., (x,y)头号分隔.units: 0.01mm------
	//正负以32位的机内示为准
		case POINTTOPOINT:  //  Is abs coor
			if(dspstatus == DSPIDLE && !bManual ) //可移动
			{	
				long dx,dy;	 //运动
				printf(" Point Move!");
				SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
				GetAsicIICoordinate(&buff[6],&dx,&dy);	//取座标值
				if(opera == 4)	bHighAdjustPoint = 1;	// 自动对刀点 , 可移动到切割范围外
				else			bHighAdjustPoint = 0;	// 非 对刀 点
				bPointMove = 1;		 //点动移动
				bZPointMove = 0;
				PCPoint.LxPos = dx;
				PCPoint.LyPos = dy;
			}
			else
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);	//dsp 忙
				break;
			}
			break;
		case DIRPOINTTO:	// 带方向 的点到点运动
			if(opera == 1) { // 停止移动
			  	SendDatasToSCIA_2(cmd,opera,0,0); // 停止 永远 成功 , 但 不一定执行
				if(dspstatus == DSPOTHERMOVE )	{ // 其它 运动 状态 才 响应  && FunCode == XYPOINTMOVE// XYPOINTMOVE  运动状态
					m_Pause = 1;	//设置暂停标志
				}
			}else{  // 其它 操作码
				if(dspstatus == DSPIDLE && !bManual)	// 空闲
				{
					long dx,dy;	 //运
					printf(" DirPoint Move!");
				  	SendDatasToSCIA_2(cmd,opera,0,0); // 成功
					GetAsicIICoordinate(&buff[6],&dx,&dy);	//取座标值
					bDirPointMove = 1;	// 带方向 点的移动
					PCPoint.LxPos = dx;	// x绝对座标
					PCPoint.LyPos = dy;	// y绝对座标
				}else{
					SendDatasToSCIA_2(cmd|0x80,DSPBUSY,0,0);   // DSP 忙, 拒绝 带方向 运动
				}
			}
			break;

		case LASERPOINTTO:  // 激光 出 光 移动
			if(dspstatus != DSPIDLE || bManual)  { SendDatasToSCIA_2(cmd|0x80,DSPBUSY,0,0); break; }  // DSP 忙, 拒绝  激光 出光 移动
			ManualLaserPoint.bFixPoint = opera; //位置是否固定
			ManualLaserPoint.bLaserUsed = 1;   // 设出光 标志
			if(opera)	printf(" laser Move!");	// 移动
			else		printf(" laser point!"); // 点射
			SendDatasToSCIA_2(cmd,opera,0,0); // 成功
			GetAsicIICoordinate(&buff[6],&ManualLaserPoint.Dx,&ManualLaserPoint.Dy);	//取座标值
			break;

		case UPOINTTOPOINT:	//Is abs coor  U , 高度 移动
			if(dspstatus != DSPCUTTING)
			{
				long dx,dy;	 //运
				printf(" Uaxis Move!");
				SendDatasToSCIA_2(RECEIVE_ACK,0,0,0);
				GetAsicIICoordinate(&buff[6],&dx,&dy);	//取座标值
				bPointMove = 1;		 //点动移动
				bZPointMove = 1;
				PCPoint.LxPos = dx;	// Z 轴
				PCPoint.LyPos = dy;	// U 轴
			}
			else
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0);	//dsp 忙
				break;
			}
			break;
	//--------查当前刀座号--------------------
		case QUERYSOCKETNO: //查当前刀座号
			SendDatasToSCIA_2(CASE_ACK,CurrentSocketNo,0,0);//返回高值
			break;
	//-------------------高 度 微 调------------------------------------
		case ADJUSTKEY	:	//0x14 高度微调 , 手动
			if(dspstatus != DSPIDLE ) 	//非空闲
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0); //dsp 忙
				break;
			}
			if(opera == PCGUAOCHUANGKEY) //0x28  过 窗 键
			{
				PCHighAdjustRep(opera);		//过 窗 键 响 应
			}
			else
			{
				if(IsCurrentBladeIOctr())	//当前刀具是 IO 控制
				{
					ShowMessageA("Unadjust high!");
					SendDatasToSCIA_2(CASE_NAK,BLADEISNOTMOTORCTR,0,0); //当前刀具不是电机控制,不能调整高度
					break;
				}
				//先调整
				PCHighAdjustRep(opera);		//高度键响应
				bEnableSetHighDepth = 1;	// 充许设置深度
			}
			break;
	//-- 分  保  操 作 码 为 分 类 号, 1--高度(当前高度为落刀深度) , 2--保存扩数--------
		case PARASAVE:	// 设置落刀深度及最大及最大深度,  35 无气域４?
			if(dspstatus != DSPCUTTING && (1== bEnableSetHighDepth)) // 切割刺
			{ // 设 置 落 刀 深 度 及 最 大 及 最 大 深 度
				printf("\n\rPC request save High deep");
				SaveAdjustHigh_PC(opera);	// / 调整 高度 专用  , 保存各种参数 , 1--高度(当前高度为落刀深度)
				bAutoHigh[CurrentSocketNo] = 0;	// 清除 自动对刀 , 因为手动时, 自动则不需要
			}
			bEnableSetHighDepth = 0;	// 禁止设置深度
			break;

	//----------进 / 退出 数字化仪状态--------------------
		case ENTERANCE_DIGITAL: //退出数字化仪状态
			if(opera == 0) //退出数字化仪状态
			{
				F32 dx,dy;
				ShowMessageA("Exit digital!");
				if(bDigital)  //
				{
					GetDefferentSocketOffsetPPs(CurrentSocketNo,CurrentSubIndex,CurrentSocket_bak,CurrentPenSubIndex_bak,&dx,&dy);
					printf("\n Host PC cancel digital,Change Absx and Absy! \n");
					CurrentSocketNo = CurrentSocket_bak; CurrentSubIndex = CurrentPenSubIndex_bak;
					Absx_val -= (I32)dx;	//变换座标
					Absy -= (I32)dy;
				}
				bDigital = 0; //退出数字化仪状态
    			SendDatasToSCIA_2(CASE_ACK,ENTERANCE_DIGITAL,4,"EXIT");//返回退出成功
			}
			else // 进 入 数字化仪状态
			{
				F32 dx,dy;
				ShowMessageA("Enterance digital!");
				GetDefferentSocketOffsetPPs(CurrentSocketNo,CurrentSubIndex,REDLIGHTSOCKETNO,0,&dx,&dy);
				if(!bDigital)	
				{
					CurrentSocket_bak = CurrentSocketNo; CurrentPenSubIndex_bak = CurrentSubIndex;
					printf("\n Host PC into digital,Change Absx and Absy! \n");
				}
				CurrentSocketNo = REDLIGHTSOCKETNO; CurrentSubIndex = 0;
				Absx_val -= (I32)dx;	//变换座标
				Absy -= (I32)dy;
				bDigital = 1;
				bDigitaldisp = 1; //显示等取点
    			SendDatasToSCIA_2(CASE_ACK,ENTERANCE_DIGITAL,4,"INTO");//返回退出成功
			}
			break;
		//-----------C Board information check--------------
		//查询C板信息 操作码: 0-版本号, 1-气域范围 AD ,2-气域当前值 AD, 3-C板功能控制字, 值放在 谌葜?以"QIYUREAD"为标志
		case READCBOARDINFO:	//查询C板信号
		{
//CBoardInfoLoop:
//			printf("\n\rPC request CBoard Info!");
//			if(dspstatus != DSPCUTTING)  // 非切割状态
//			{
//				CBoardInfomation cinfo;
//				int len; //NOCBOARD
//				if(bNoCBoard) // C 板
//				{
//					printf("\n\rThere is no CBoard");
//					SendDatasToSCIA_2(CASE_NAK,NOCBOARD,8,"QIYUREAD"); //出错
//					break;
//				}
//				if(!bEnCBoardInfo)	//C 逍畔 ,
//				{
//					printf("\n\rThere is no CBoard's Info,Need power up!");
//					SendDatasToSCIA_2(CASE_NAK,CBOARDINIFOERROR,8,"QIYUREAD"); //出错
//					break;
//				}
//				nRet1 = GetCBoardInfo(opera,&cinfo,TRUE);	// TRUE 表
//				if(nRet == SUCCEED)
//				{
//					pc = GetCBoardStr(opera,&len,&cinfo);	//取C板信息字符串
//					SendDatasToSCIA_2(CASE_ACK,opera,len,pc);	//送回主机 pc
//				}
//				else
//					SendDatasToSCIA_2(CASE_NAK,nRet1,8,"QIYUREAD"); //出错
//				break;
//			}
//			else //切割不  , C 板状态
//				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,8,"QIYUREAD"); //出错
			break;
		}
		//-----------铣刀速度调整-------------------------------
		case	MILLINGSPEEDADJUST: //铣刀速度调整-
//			printf("\n\rQuick set mill vel =");
//			if(bEnMilling)
//			{
//				int MillingNo = 0;
//				char cc = buff[6];
//				U16 speed = opera * 1000.0; //rpm
//				//if(IsPCMill())	break;	// PC 调铣刀 时, 不能 通过 C 板, 需返回
//				SendDatasToSCIA_2(CASE_ACK,opera,7,"MILLING");	//送回主机 pc
//				if(cc <'1' || cc >'3') MillingNo = cc - '0';	// 铣 刀 号
//				QuickSetMillingSpeed(&speed,MillingNo);  // max 900us				 //时间?
//				printf2B(speed,HEXFORMAT);
//			}
//			else	//无铣刀功能
//			{
//				SendDatasToSCIA_2(CASE_NAK,NOMILLINGFUNCTION,7,"MILLING"); //出错
//			}
			break;

		//------------开启, 关闭 红光, 气振动,电振动,铣 刀 ---------------------------------------
		case OPENADDITIONALFUN: //开启, 关闭 红光, 气振动,电振动,铣 刀
			FunPCKeyRep(opera);		
			SendDatasToSCIA_2(CASE_ACK,opera,13,"ADDITIONALFUN");	//确认成功
			break;
		//---------预览范围-----------------------
		case FILERANGECOOR: //预览范围
			if(dspstatus == DSPCUTTING)
			{
				printf("\n RANGECOOR is refused!");
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,9,"RANGECOOR"); //出错
				break;
			}
			else
			{
				char * px = GetCutFileRange(buff,&FileMinx, &FileMiny);	//取文件范围
				bOver = CutRangeOverChk(FileMinx,FileMiny);	//与 幅 宽 比 较. 切割段Ъ觳?
				if(bOver) {SendDatasToSCIA_2(CASE_NAK,DSPRANGEOVER,9,"RANGECOOR"); break;} //超了切割范围
				GetCutFileRange(px,&FileMaxx, &FileMaxy);	//取文件范围
				bOver = CutRangeOverChk(FileMaxx, FileMaxy);	//与 幅 宽 比 较. 切割范围检测
				if(bOver) {SendDatasToSCIA_2(CASE_NAK,DSPRANGEOVER,9,"RANGECOOR"); break;} //超了切割范围
				SendDatasToSCIA_2(CASE_ACK,opera,9,"RANGECOOR");  //成功
			}
			break;
		//-----------仿真切割------激光切割--------------------
		case SIMULATECUT:	//以红光方式切割
			if(dspstatus != DSPIDLE ) 	//非空闲
			{
				SendDatasToSCIA_2(CASE_NAK,DSPBUSY,0,0); //dsp 忙
				break;
			}
			SendDatasToSCIA_2(CASE_ACK,0,0,0);	//返回成功
			bSimulate = 1;	//模拟切割
			//保存databuf, 解码断点
		//--------dsp 升级命令 -----------
		case DSP_UPDATE: //dsp 升级命令
			if(dspstatus != DSPCUTTING)
			{
				SendDatasToSCIA_2( cmd,opera,0,0); // enable
				bUpdate_Enable = 1;

			}else{
				SendDatasToSCIA_2( cmd|0x80 ,DSPBUSY,0,0); // DSP 忙, 拒绝
				break;
			}
			break;
		//---------------- 功能码 ----------------
		case OPENADDITIONALFUN1: //功能码
		{
			char val1[4];
			printf(" FUN_1 ");
			switch(opera)
			{
			case 2:	{
//				GetAsicII8bytes(&buff[6],val1,1);	// 刀盘压力
//				if(daopanPressure 	!= val1[0]){
//					daopanPressure 	= val1[0];	//
//					SaveTempPressureandSpeed(opera);
//					if(currentBladeNum == EOTBLADE && CurrentDownGrade == 2) // 2级 EOT落刀 则 设置 压盘压力
//					{
//						printf(" DAOPAN_P ");
//						SetYalaopangPressure(1,0); // 键响应采用 直接写方式 。 写入压盘压力 值 bTemplateParaChg = 1;  // 临时 实时参数修改 标志
//					}
//				}
				break;
			}
			case 3:	{
				GetAsicII8bytes(&buff[6],val1,1);	// 真空压  NVA PRESSURE
				if(zhenkongPressure 	!= val1[0]) {
					zhenkongPressure 	= val1[0];	//真空压
					SaveTempPressureandSpeed(opera);
					printf(" SET_NVA ");
					SetSem_Flg(0x80000); // 设置 写气压 信标
					//bTemplateParaChg = 1;  // 临时 实时参数修改 标志
				}
				break;
			}
			case 4:	{
				GetAsicII8bytes(&buff[6],val1,1);	// 振动频率， EOT_SPEED
				if(zhendongSpeed		!= val1[0]) {
					zhendongSpeed		= val1[0];	//振动频率
					SaveTempPressureandSpeed(opera);
					printf(" EOT_SPEED ");
					EOT_PWM_duty_immidiatly(m_Para.ExpandPara[47]);  // 立即写 刀速度 PWM  最 高 3000
					//bTemplateParaChg = 1;  // 临时 实时参数修改 标志
				}
				break;
			}
			case 5:	{
				GetAsicII8bytes(&buff[6],val1,1);	//取 4 数 值
				TempCutSpeed 		= val1[0];	//切割 速度
				SaveTempPressureandSpeed(opera);
				printf(" SPEED_SET ");
				break;
			}
			case 10:  // 开冷气枪
				 ColdAirGun(1);
				 break;
			case 11: // 关冷气枪
				 ColdAirGun(0);
				 break;
			default:
				break;

			}
			SendDatasToSCIA_2( cmd,opera,0,0); // enable
			break;
		}
		//-------- 送料命令 -----------------------
		case PCTRANSFERMATERIAL:	//多功能送料命令  opera=1:实现双横梁协同送料, pc送料命令 , 有长度,夹料点
									//opera=2:双横梁发送A区长度、C区长度,长度单位:0.01mm, 各数据间以逗号分隔
			if(dspstatus != DSPCUTTING)
			{
				long dx1,dx2;	 //运动
				int i = 6;
				cnt = sprintf_asiic(opera,0,bufx);	// 取 肯 定 应 答 值
				SendDatasToSCIA_2(cmd,CASE_ACK,cnt,bufx);
				i += GetAsicIICoordinate(&buff[i],&dx1,&dx2);	//取座 标
				switch(opera)
				{
					case 1:
					case 6:
					case 7:
					case 8: // 送/收 料 ,送料, 收料 , 无 送/收 信号
						if(dspstatus != DSPTRANSMATERIAL)	// 非送料 状态
						{
							bPNMove = opera;
							PNPointData.LxPos = dx1;	// 长度
							PNPointData.LyPos = dx2;	// 夹料点
						}
						break;
					case 2:			// A 区及 C 区 数据
						break;
					case 9:		// CLROUT6  IO 控制
						if(dx1)			SetClrOut(6,1);
						else			SetClrOut(6,0);
						break;
					case 10:	//CLROUT1, 换刀槽IO
						if(dx1)			SetClrOut(1,1);
						else			SetClrOut(1,0);
						break;
					case 11:	//CLROUT2, 送料开始IO
						if(dx1)			SetClrOut(2,1);
						else			SetClrOut(2,0);
						break;
					case 12:	//CLROUT3,收料请求IO
						if(dx1)			SetClrOut(3,1);
						else			SetClrOut(3,0);
						break;
					case 13:	//CLROUT4, 同步通信输出,
						if(dx1)			SetClrOut(4,1);
						else			SetClrOut(4,0);
						break;	// 不响应
					case 14:   //CLROUT5,切割机就绪IO
						if(dx1)			SetClrOut(5,1);
						else			SetClrOut(5,0);
						break;
					case 15:	//CLROUT1,2,3,4,5,6 IO位控制
						PCSetClrBybit(dx1);	// 按位设置
						break;
					case 16:	//SP2OUT1
						if(dx1)			SetSP2Out(1,1);
						else			SetSP2Out(1,0);
						break;
					case 17:	//SP2OUT2
						if(dx1)			SetSP2Out(2,1);
						else			SetSP2Out(2,0);
						break;
					case 18:	//SP2OUT3
						if(dx1)			SetSP2Out(3,1);
						else			SetSP2Out(3,0);
						break;
					case 19:	//SP2OUT4
						if(dx1)			SetSP2Out(4,1);
						else			SetSP2Out(4,0);
						break;
					case 20:	//SP2OUT5
						if(dx1)			SetSP2Out(5,1);
						else			SetSP2Out(5,0);
						break;
					case 21:	//SP2OUT6
						if(dx1)			SetSP2Out(6,1);
						else			SetSP2Out(6,0);
						break;
					case 22:	//IOOUT1
						if(dx1)			GLK_MoDaoOnOff(PENDOWN);  //笔： 砂轮靠近 刀锋
						else			GLK_MoDaoOnOff(PENUP);  //笔： 砂轮远离 刀锋
						break;
					case 23:
						//SetMoDaoPressure(0,1); //第1面 磨刀压， 键响应， 直接方式写。 PWM1 intput FPGA
						//SetShaLunSpeed(1);  // 键响应，直接方式写 FPGA. PWM2
						break;
					case 24:
						//SetMoDaoPressure(1,1); // 第2面 磨刀压 。 PWM1 intput FPGA
						//SetShaLunSpeed(1);  // 键响应，直接方式写 FPGA. PWM2
						break;
					default:
						break;
				}
			}
			else  // 不能响应
			{
				cnt = sprintf_asiic(opera,DSPBUSY,bufx);	// 取 否 定 应 答 值
				SendDatasToSCIA_2(cmd,CASE_NAK,cnt,bufx);	//dsp 忙 DSPBUSY
				break;
			}
			break;

	//------------------------------------------------------------------
		default:
			break;		
	}

	return nRet;

}	

extern I32 PenDu;	// 文件高度值


bool OnDealProtocol_file(char *buff,int len,int cmd,int opera)  // use in main
{
	int bOver;
	int nRet = TRUE; // 需 main 响应 , TRUE 可 保证其它命令得到 主程序响应
	char *pc;	//最多4座标 x,y,z,u
	char bufx[15];
	I32 xlen,ylen;



	//--------------------------
	if(len < 7)	return FALSE; 	// 长 度 不 够 , 不需 main 响应
	//nRet = TRUE; // 需 main 响应 , TRUE 可 保证其它命令得到 主程序响应
	switch(cmd)
	{
	//--------文件传输---------------------------------
	case RECEIVER_INIT : //		0x02 //初始化接收端 (文件长,宽)
		printf("\n PC request file ini\n\r");
		if(dspstatus != DSPIDLE) // 非空闲 不能初始化
		{
			int x = FILECANTINI;
			if(dspstatus == DSPALARM) {x = FILECANTINI2; printf("Alarm,Can't ini\n");}
			else if(dspstatus == DSPCUTTING )	printf("Cutting,Can't ini\n");
			else							printf("Other,Can't ini\n");
			nRet = FALSE; // 不需主程序响应
			SendDatasToSCIA_2(CASE_NAK,x,1,"F"); 
			break;
		}
		if(!KorymodemStart || !bReceiveDstart)	// 未开始
		{
			currFileAbsu = 0L;	// lastFileDu = 0L;	// 新 文件 高度 值 清 0
			bReceiveDstart = 0;	// 接收开始标志 清0 , 用于可重新初始化
			//-------ZIPFIRSTFRAMESHORT----ZIP 首帧长度检测，不能少于 500 字符 ----------
			if(opera == 1 && len < 500)  // ZIP 首帧初始化, 字符太少
			{
				SendDatasToSCIA_2(CASE_NAK,ZIPFIRSTFRAMESHORT,1,"F");
				printf(" ZIP_INI too short \n");
				break;
			}
			//------- 范围检测 -----------------------------
			GetCutFileRange(buff,&xlen,&ylen);	//(buff,&FileMaxx, &FileMaxy);	//取文件范围
			bOver = CutRangeOverChk(xlen,ylen);	//(FileMaxx,FileMaxy);	//切割范围检测
			if(bOver) // 超 了 切 割 范 围
			{
				SendDatasToSCIA_2(CASE_NAK,DSPRANGEOVER,1,"F"); 
				printf(" Range over !\n");
				break;
			} 	
			if(opera == 0)	SendDatasToSCIA_2(cmd,SUCCEED,1,"F");  //非 zip 则 发  成功
			printf(" Ready to receive  !\n");
			KorymodemStart = 1;  //文件接收开始
			last_receive_frame_no = receive_frame_no = -1;	//帧号
		}
		else  // 已开始
		{
			nRet = FALSE; // 不需 main 程序响应
			SendDatasToSCIA_2(CASE_NAK,LASTFILEUNCOMP,1,"F");  //上次文件发送未完成
			printf(" dsp lastfile didn't finished\n\r");
		}
		break;
	case RECV_FILE : //		    0x03 //传输
		if(!KorymodemStart)	
		{ 
			nRet = FALSE; // 不需要 main 响应
			SendDatasToSCIA_2(CASE_NAK,FILENEEDINIFIRST,1,"F");   // 未初始化
			printf("\n File uninitialized \n");
			break;	
		}
		if(!bReceiveDstart)	printf("\n Receiving... "); // 显示 开始接收
		bReceiveDstart = 1;	// 设 接 收 开 始 志
		 
		if(opera == last_receive_frame_no)  
		{
			nRet = FALSE; // 不需要 main 响应
			if(bHPGLFULL)	SendDatasToSCIA_2(RECEIVER_PAUSE,opera,1,"F");  // 内 存 满 , 暂 停	// 内 存 满
			else			SendDatasToSCIA_2(RECEIVE_ACK,opera,1,"F"); 	// 直 接 通 ?
			break;
		}	// 帧 号 同 则 跳
		receive_frame_no = (last_receive_frame_no+1)%0x100; 
	    if(opera == receive_frame_no ) //保存数据  save data block//save
		{
	    	HPGLFull();		// 检测内存是否满
			if(bHPGLFULL)		// 已 经 内 存 满 , 不 存
			{
				nRet = FALSE; // 不需要 main 响应
				SendDatasToSCIA_2(CASE_NAK,RAMFULL,1,"F");  // 内 存 满 , 拒 绝 请 求
				break;
			} 
			else
			{
				nRet = TRUE; // 需 main 响应 , 不恢复指针
				printf("File");
				printfB(receive_frame_no);
				printf(" ");
		    	last_receive_frame_no=receive_frame_no;  // 保 存 帧 号
		    	SendDatasToSCIA_2(RECEIVE_ACK,opera,1,"F"); 	// 直 接 通 过
				break;
			}
		}
		// 帧 号 错
		nRet = FALSE; // 不需要 main 响应
		pc = GetCharAsicII(last_receive_frame_no);
		bufx[0] = 'F';  // bufx 最多15 bytes
		bufx[1] = pc[0];
		bufx[2] = pc[1];
		bufx[3] = 0;
		SendDatasToSCIA_2(CASE_NAK,FRAMENOERR,3,bufx); //帧号错
		printf(" File frame error \n");
		break;

		case TRANS_COMPLETE  : //    0x04 //文件传输完毕
			printf(" \n\rReceive finished!\n");
			goto completeloop;
		case SENDER_CANCEL  : //     0x05  //文件发送者取消
			printf(" \n\rReceive cancel!\n");
completeloop:
			if(bReceiveDstart || KorymodemStart)		nRet = TRUE; // 需 main 响应 ,加入结尾到 file,需主程序响应, 不恢复指针
			bReceiveDstart = 0;	// 接收开始标志 �0, 用于可重新初始化
            KorymodemStart = 0;
			SendDatasToSCIA_2(cmd,opera,1,"F");
			break;
		case RECEIVER_CONTINUE : //  0x08  //请求继续
			nRet = FALSE; // 不需要 main 响应
			if(bHPGLFULL)	SendDatasToSCIA_2(CASE_NAK,RAMFULL,1,"F");  //诖媛?拒绝请求
			else			SendDatasToSCIA_2(RECEIVER_CONTINUE,0,0,0);	//请求继续发送文件 SendDatasToSCIA_2(RECEIVE_ACK,opera,1,"F"); 	//成功
			break;
		default:
			nRet = TRUE; // 需 main  , 不恢复指针
			break;
	}

	return nRet;
}


void	maxDepthRead_Write(int bRead)  // 从EEprom中 存入或读出 maxPenDownDepth 值
{ // maxPenDownDepth[4]
	U16 maxDepth[8],i,j,Crc;
	int data[4];
	int cx;

	j = 0;
	for(i=0;i<3;i++) // 初始化 maxDepth , 最多 3 把刀
	{
		cx =  m_Para.maxPenDownDepth[i];
		maxDepth[j++] =  ((cx>>8) & 0x0FF) ;
		maxDepth[j++] =  ((cx>>0) & 0x0FF) ;
	}
	Crc = 0;
	for(i=0;i<6;i++)  // 计算crc
	{
		Crc = crc_byte(Crc,maxDepth[i]);   // ?据 crc
	}
	maxDepth[j++] =  ((Crc>>8) & 0x0FF) ;
	maxDepth[j++] =  ((Crc>>0) & 0x0FF) ;
	ExternalDataRead_Write(101,maxDepth, bRead); //  101 才对
	if(bRead)	// 读出 , 需组合
	{
		unsigned int cn1,cn2,crcx;
		j = 0;
		//--- 取数 -----------
		for(i=0;i<4;i++) // 初始化 maxDepth
		{ 
			cn1 =  (maxDepth[j++] & 0x0FF);
			cn1 <<= 8;
			cn2 =  (maxDepth[j++] & 0x0FF);
			data[i] = (cn1 | cn2);
		}
		crcx = data[3];  // 以前保存的 crc值
		//--------计算crc-------------
		Crc = 0;
		for(i=0;i<6;i++)  // 计算crc
		{
			Crc = crc_byte(Crc,maxDepth[i]);   // 数 据 crc
		}
		//----- 值 验 证 是 正 确 的 则 送 入 ---------
		if(crcx == Crc)	// Crc 值相等
		{
			for(i=0;i<3;i++)
			{
				if(data[i] < 60)  m_Para.maxPenDownDepth[i] = 60;	// 最小 6mm
				else			  m_Para.maxPenDownDepth[i] = data[i];	// 最小 6mm
			}
		}					
	}
}

//---------added by wuyj 2012.07.24-----------------
extern int  FetchSciaRxtoMain(bufferqueue *srcAddr);
// use 
//bufferqueue *GetQueueHeadPoint()	// 一定有数据 (receivebufferqueue * queue = &SciaRx_interrupt)
//{
//	CPU_SR_ALLOC();
//
//	bufferqueue *addr ;
//
//	receivebufferqueue * queue = &SciaRx_interrupt;
//	// 注: 不能在关中断中调用, 因为 要用到 中断 服务程序 标志
//	//addr = FetchSciaRxtoMain(&queue->receiveBuf[queue->pHead]); // DMA 取数据 到  SciaRx_main 中
//	addr = &queue->receiveBuf[queue->pHead];
//	DisableInterrupt;
//	//SciaRx_main = queue->receiveBuf[queue->pHead]; // 不需要, 采取 DMA 取数据--FetchSciaRxtoMain ( 块拷贝)
//	queue->pHead++;
//	queue->pHead=queue->pHead%DATAMAXKEYSIZE; // 0~5
//	EnableInterrupt;
//
//
//   return addr;
//}


//--------------------------------------------------
void SavemaxDepthToEEprom()
{
	maxDepthRead_Write(WRITEEEPROM);
}
void ReadmaxDepthFromEEprom()
{
	maxDepthRead_Write(READEEPROM);
}

extern int bNoResponsePc;
int bFileReceived = 0;	// 不接收文件, 不对 Sram 处理

void SetFileReceiveFlag(int bEnable)
{
	CPU_SR_ALLOC();
	CPU_CRITICAL_ENTER();
	bFileReceived = bEnable;
	bReceiveDstart = 0;	// 接收开始标志 清0, 用于可重新初始化
    KorymodemStart = 0;
	NewHpglFileRec_ini();	//内存初始化
	CPU_CRITICAL_EXIT();
}

void MoveQueueHead(receivebufferqueue * queue)
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	queue->pHead++;
	queue->pHead=queue->pHead%DATAMAXKEYSIZE; // 0~5
	EnableInterrupt;
}

void ClearDataAndMoveZipQueue(int bExpand)
{
	if(bExpand)	{
		ESTOP0;	// 到此，程序可能有问题
		SciaRx_NotFile_cmd.pExtraStr = 0; // 清除数据
	}
	else{
		SciaRx_interrupt.receiveBuf[SciaRx_interrupt.pHead].pExtraStr = 0;	// 清除数据
		MoveQueueHead(&SciaRx_interrupt);	// SciaRx_NotFile_cmd 删除 该 帧数据
	}
}

//----------------------------------------------------------------
extern bufferqueue * GetDataFrame(receivebufferqueue * queue);  // 不指针
//-------------	串口通信 ------------------------------------------
// 入口: SciaRx_interrupt
void ScaCmdRepandGetKey(void)	//  线程 SciaAndKeyRep_thread 调用。与 ReadSicaToIntBuff ( 中断调用）对应
{
  	
    bufferqueue   *pReceive;
    //int bexpand = 0;
	
	//----------------SciaRx_NotFile_cmd----------------------
	
	//---------- 取 数 据地址---------
	pReceive = GetDataFrame(&SciaRx_interrupt);	//取数据地址  SciaRx_NotFile_cmd
	//SciaRx_NotFile_cmd.pExtraStr = (unsigned char *)0;	// 表示 无数据

//	//--------- 无数据 则 退出 ------------------
	if(pReceive == (bufferqueue *)0 )
	{ // 无数据
		ESTOP0;
		pReceive->pExtraStr = (unsigned char *)0;	// 表示 无数据
		pReceive->Data_l = 0;	// 长度清 0
		if(!pReceive->bExpand )
			MoveQueueHead(&SciaRx_interrupt);	// 删除 该 帧数据
		return;
	}
	//-------- 有 数据 但 长度 太短  --------
 	if(pReceive->len < 7) //有 数据 但 长度 太短
	{
 		pReceive->pExtraStr = (unsigned char *)0;	// 表示 无数据
		pReceive->Data_l = 0;	// 长度清 0
		if(!pReceive->bExpand )
			MoveQueueHead(&SciaRx_interrupt);	// 删除 该 帧数据
		return ; //FALSE; 	// 长 度 不 够
	}

	//---------------若接收成功则响应---------------------------
	if(!bNoResponsePc)  // 未锁住响应 则响应
	{
		if(ReceiveCutDataCRC_CHK(pReceive))	// CRC 验证
		{
			if( OnDealProtocol_file((char *)pReceive->RecBuf,pReceive->len,pReceive->cmd,pReceive->opera)) // 文件应答 响应， 文件内容 不在此存
			{	// 需响应 , 响应前可过滤
				if(pReceive->cmd != RECV_FILE && pReceive->cmd != RECEIVER_INIT)  //
				{
					OnDealProtocol(pReceive);	// 非文件 接收处理， （命令）
				}
				else  // 文件接收需 文件允许 标志
				{
					if(bFileReceived) { // 文件接收需 文件允许 标志
						OnDealProtocol(pReceive);// 文件接收处理则需 允许 标志（内存准备好） 可以正常接收文件， 含  RECV_FILE 指令
						if(	(pReceive->cmd == RECEIVER_INIT && pReceive->opera == 1) || /* ZIP 文件初始化*/
							(pReceive->cmd == RECV_FILE && bZipFileReceive))
						{
							return;	// ZIP 的 文件接收 帧  或初始化帧  则由 解码程序 移动指针，并清除数据
						}
					}
				}
			}
		}
		else // 不正确
		{
			SendDatasToSCIA_2(RECEIVE_NAK,pReceive->opera,0,(char *)pReceive->RecBuf); //crc 出错 , 没必要分新旧协议,因为 数据汛?无法判断是 8F 通信
		}
	}else{  // 拒绝 响应

		SendDatasToSCIA_2(UNRESPON_PC,pReceive->opera,0,(char *)pReceive->RecBuf); //状态被锁，不能响应 PC任何数据与命令
	}

	//----- 本帧 响应 结束 , 删除 该 帧 -------
	pReceive->pExtraStr = (unsigned char *)0;	// SciaRx_NotFile_cmd 表示 无数据
	pReceive->Data_l = 0;	// 长度清 0
	if(!pReceive->bExpand )
		MoveQueueHead(&SciaRx_interrupt);	// SciaRx_NotFile_cmd 删除 该 帧数据

}


//----------- AD值显示 ---------------------
extern int AKI_disp_block[];
char * GetADCRealTimeInfomationStr_KAI(char *pc,int *len)	//取实时座标及状态信息 , 取座标字符串 , 实时显示用
{
	//char *p;
	int i,j;

	//----------头 OSC,-----------------
	j = 0;
	j += sprintf(&pc[j],"%s,","OSC");
	//--------x----------
	for(i=0;i<10;i++){
		j += sprintf(&pc[j],"%hX,",AKI_disp_block[i]);  //最大 4*10+4= 44个
	}
	//----max = 4*10+4=44-----最大 96 , 超出则出错 --------------
	if(j>96)	j=96;	// 限长度
	//pc[j++] = ',';
	pc[j] = 0;
	*len = j;
	return pc;
}

char * GetRealTimeInfomationStr_KAI(int *len)	// GetADCRealTimeInfomationStr_KAI 取实时座标及状态信息 , 取座标字符串 , 实时显示用
{
	pcstrBlock *ppc;
	//------------- 有数据 --------
	ppc = &Bpcstr[pcstrhead];	// 取地址
	if(pcstrend != pcstrhead) // 有数
	{
		DisplayDataMove(1);	// 指针头 移动 1 位
		*len = ppc->cnt;	// 字符个数
		return ppc->pcstr;	// 地址
	}

	//----------无数据 取新座标 -----------
	GetADCRealTimeInfomationStr_KAI(ppc->pcstr,len);
	ppc->cnt = *len;
	return ppc->pcstr;	// 返回数据地址
}

void SendCoorToScia_KAI() //与 SendCoorToScia_A 互斥，若同时使用则出错    发送座标到 SCIA
{
	int i;
	char *pc;
	if(!bOscilloscope == OSCILLOSCOPE)	return;  // 示波器 显示 AD 时，不显示 座标数据
	pc = GetRealTimeInfomationStr_KAI(&i); // 10 个 AD 值
	SendDatasToSCIA_2(SHOW_CONTENT1,SENDSTATUSANDCOOR,i,pc);  //通知主机
}

extern void EOT_PWM_duty(UINT dutyx);  //  最 高 3000
//extern int daopanPressure ;	// 		= val1[0];  //刀盘压力
//extern int zhenkongPressure ; // 	= val1[1];	//真空压
//extern int zhendongSpeed	;  //	= val1[2];	//振动频率
//extern int TempCutSpeed ;	// 临时切割速度
//extern int bTemplateParaChg;	// 临时 实时参数修改 标志
int RealFunOpera = 0;
void SaveTempPressureandSpeed(int opera)  // FPGA 调用， 最高优先级   bTemplateParaChg
{
	//CPU_SR_ALLOC();
	// 设置 压料盘压力 m_Para.ExpandPara[17]
	// 真空压  ExpandPara[48], 范围：1 ---- 25.5Kpa
	// 振动频率 ExpandPara[47]
	// 实时速度参数  TempCutSpeed 临时切割速度
	RealFunOpera = opera;
	switch(opera)
	{
	case 2: //only daopanPressure; //设置 压料盘压力
		m_Para.ExpandPara[17] 				= daopanPressure; //设置 压料盘压力
		CutterValue_fix.ExpandPara[17] 		= daopanPressure; //设置 压料盘压力
		break;
	case 3: //only daopanPressure; //设置 真空压
		m_Para.ExpandPara[48] 				= zhenkongPressure; // 	= val1[1];	//真空压
		CutterValue_fix.ExpandPara[48] 		= zhenkongPressure; // 	= val1[1];	//真空压
		break;
	case 4: //only daopanPressure; //设置 振动频率
		m_Para.ExpandPara[47] 				= zhendongSpeed;	//		= val1[2];	//振动频率
		CutterValue_fix.ExpandPara[47] 		= zhendongSpeed;	//		= val1[2];	//振动频率
		break;
	//case 5: //only daopanPressure; //设置 速度
	//	TempCutSpeedPPs = FtoINT((F32)(TempCutSpeed * 5)/Precision);	// 5mm-->pps
	//	break;
	default:
		break;
	}
}


FilePoint FileloopPoint; // 文件指针，文件循环时用
extern int LastCharater ;
extern int LastCommand ;
extern int m_bComma ;
//-----------------------
void SaveFileloopPoint() // 保存文件循环指针
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	FileloopPoint.LastCharater = LastCharater;
	FileloopPoint.LastCommand = LastCommand;
	FileloopPoint.m_bComma = m_bComma;
	FileloopPoint.Hpglpos = Hpglpos;
	FileloopPoint.Hpglpos1 = Hpglpos1;
	FileloopPoint.PageNo  = PageNo;
	FileloopPoint.dataHead = DataHead;
	FileloopPoint.bFilehigh = bFilehigh;
	EnableInterrupt;
}

void ResumeFileloopPoint() // 恢复文件循环指针
{
	CPU_SR_ALLOC();
	DisableInterrupt;
	LastCharater	= FileloopPoint.LastCharater 	 ;
	LastCommand		= FileloopPoint.LastCommand 	 ;
	m_bComma		= FileloopPoint.m_bComma 		 ;
	Hpglpos			= FileloopPoint.Hpglpos 		 ;
	Hpglpos1		= FileloopPoint.Hpglpos1 		 ;
	PageNo			= FileloopPoint.PageNo  		 ;
	DataHead		= FileloopPoint.dataHead 		 ;
	bFilehigh		= FileloopPoint.bFilehigh 		 ;
	EnableInterrupt;
}


//void ExcuteRealParaChg() // 执行 实时参数
//{
//	CPU_SR_ALLOC();
//	if(bTemplateParaChg){
//		DisableInterrupt;
//		bTemplateParaChg = 0;
//		EnableInterrupt;
//		//------ 写入 -------------------
//		switch(RealFunOpera)
//		{
//		//case 2:  //刀盘压力
//		//	printf(" DAOPAN_P ");
//		//	SetYalaopangPressure(1); // 直接写 。 写入压盘压力 值
//		//	break;
////		case 3:  // 真空压
////			printf(" SET_NVA ");
////			WriteNvaPressure(); // 0x36 设 定 裁 床 负 压 值 + 收料速度 +钻孔速度1+ 钻孔速度2 + 预留1+预留2+预留3+预留4
////			break;
////		case 4: // 振动刀频率
////			printf(" EOT_SPEED ");
////			EOT_PWM_duty(m_Para.ExpandPara[47] );  // 调到 所需要的速度
////			break;
//		case 5:
//		default:
//			break;
//
//		}
//	}
//
//
//}



//MSetAlarm(AKI_Data_Display,0,0);	// 退出后马上响应 AKI_Data_Display。 定时


//------------------------ the end -------------
//------------------------ the end -------------
//------------------------ the end -------------
//------------------------ the end -------------
//------------------------ the end -------------
//------------------------ the end -------------
