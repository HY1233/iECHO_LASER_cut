// EnCodeHPGL.cpp: implementation of the EnCodeHPGL class.
// HPGL文件解码类
// 2007.10.26  wyj 创建
//////////////////////////////////////////////////////////////////////
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "EnCodeHPGL.h"
#include "include\cutter.h"
//#include <math.h>
//#include <stdlib.h>  /*  atoi labs,abs 函数 */
#include <string.h>

//----------圆弧点定义----------
//#define MAXARC_R (2147483640l)  //最大圆弧半径
#define SAMEPOINT	   1
#define DEFERENTPOINT  0
#define ISLINEPOINT	   2


//#pragma CODE_SECTION(GetChar, "RamFuncs")

extern int bScanx;
//---------------extern functiion-------------------------------
extern F32 GetLineDirection(F32 x0,F32 y0,F32 xe,F32 ye);
extern U16 GetBitValues(U32 *ucWord,int bitno,int cnt); // 0<=bitno< 31, 1<= cnt <8
extern int 		IsNextF_PD(); // 下一条 还是 PD 吗
extern	void 	DelHpglEncode();// 删除 解码 线程.
extern void 	ClearLastCutFile();// 删除 解码 线程. 设 切割完成标志
extern int 		GetManualSocketbySpx(int  spx) ; 
extern int 		GetRovelParaNo(int BladeNo);
extern void 	Curve_pQ_ini(PHPGLLINECURVE m_pQ);
extern int 		GetCharFromBuff(unsigned char *p);
extern int 		GetCharFromBuff_Q(unsigned char *p);
//extern void 	MachinePenNoSelect(HpglLine *LinePos1);
//extern void 	GetCharBufIni(void);
extern void 	FilePointToPulse(I32 *X,I32 *Y);	//当前文件单位点与脉冲数转换
extern void 	PulseToFilePoint(I32 *X,I32 *Y);	//当前脉冲数与文件单位点转换
extern void 	IniFileSpace(void);
extern void 	ClearPausePointA(void);
extern void 	ClrAllPausline(void);	//清所有断点
extern void 	ClrAllMotionCode();
extern F32 		Getufactor(void);
extern int ManualSocketToBladeIndex(int UserManualSocket); //// 查找 人工排序 的座号 所装刀的 刀具序号
extern int IsNeedDistanceFilter(int spx);// 用于 EnCodeHPGL_MC_ReadHPGL 解码 长度过滤 	//use for EnCodeHPGL_MC_ReadHPGL distance filter
extern void intDataToExpand(U16 *pPara,U16 data);  // int 存入 Expand  高位在前
extern void printf(const char * str);
extern int IsNextF_PH();  // 下一条 还是 PH 吗

//-----extern variable--------------------------------------
extern SPECIALPARA SpecialPara,SpecialPara_buf; // 硬 件 参 数
extern char endcc ;	// 最尾 字符 标志, use FileEmpty, No other using
extern HPGLLINECURVE Curve_pQ_v;  //HPGL命令缓存
extern volatile BOOL m_bStop; //切割状态
//extern int repeatcutable;  //可重新切割标志,内存数据是完整的
extern CutterParaInfo m_Para;	//m_CurrentPara,m_CurrentPara1;  //m_CurrentPara1为Pulse
//曲线运动首尾指针
//extern int		 MotionCodeNo;  //存入的指令数
extern int 		 MotionCodeHead;
extern int 	bHpgl_ZcomSet;	// 正在偏 方向 标志， 为 下一段 继续 偏方向 准备。
//extern unsigned int 	DataReadBufLen; //数据缓存长度
//hpgl解码成线时使用
extern HpglLine  Hpglpos,Hpglpos1;	//最近取出的3点
//extern HpglLine  PauseHpglPos;		//暂停恢复用
//extern I32 MAXAbsx;
extern int 	bFileCut;
extern HPGLPARA    HpglPara[HPGLBLADECNT][14];	// Hpgl可设置20 个参数 	, 5为刀座号, 20 为参数号
extern HPGLPARA_B  HpglPara_B[4][HPGLPARACNT_B+1];	// Hpgl可设置20 个参数 	, 5为刀座号, 20 为参数号
//extern int CardModel;
extern int noCutMutex;
extern int bAutoHigh[] ;		// 需  对刀 找高度 , 自动手动都可以
extern F32 VzClass;			// 调 速
//-------------------local function---------------------------
//unsigned int 	GetHpglLine(HpglLine *hpos);
//unsigned int 	MC_ReadCommand(void);

//unsigned int 	MC_HPGL_SP(unsigned int *BladeID);
BOOL 			MC_HPGL_SingleData(long* px);
BOOL  			GetChar(char *cc);
//BOOL  			GetPosData(int nCommandID,Cutter3DPos *pos); //取座标位置
int GetCoordinate(int cnt,Cutter4DPos *pos );
//------add by wuyj 2011.9.22-----------
int 			MC_HPGL_Arc_dir(int *dir);
int 			MC_HPGL_Arc_TuDu(I32 *TuDu);
unsigned int  	CalculateMinDistance(void);
void 			IniHpglPara(); //(FileHpglData* pHpgl); //初始化解码参数的速度及加速度
void 			Hpgl_IN_Deal(void);
//--------------------------------------------------
//
U32 Hpgl_PLX = 0L;	// hpgl 中 pl 指令中 的 x
U32	Hpgl_PLY = 0L; // hpgl 中 pl 指令中 的 y

//#pragma DATA_SECTION(HpglVarBlock_bak,"FileEncodeVar");
//-----------local variable--------------------------------------------
//BOOL	m_bOpened;
//HpglLine 		LinePos;		//用于恢复座标
//FileHpglData 	HpglVarBlock;   //解码的全局变量
//FileHpglData 	HpglVarBlock_bak;   //解码的全局变量
BOOL            ChgUnitEnable;	//允许修改单位(脉冲或hpgl单位)
BOOL			bLastFileFinished;
int 			PageNo;			//分页数
int 			bNeedCutData;	//需发文件
//I32 			HpglPenDownHigh_bak;
//-------------loacl function------------------------------------------
//初始化解码文件起始线
void ClrHpglPos_A(HpglLine *LinePos)
{
	(*LinePos).nCommandID = F_PU;	 //F_START;		//重置开始标志
	(*LinePos).Pos.LyPos=0;			//重置座标
	(*LinePos).Pos.LxPos=0;
	(*LinePos).SpNum=0;
	(*LinePos).lastPos = (*LinePos).Pos;
	(*LinePos).centerx = 0.0;
	(*LinePos).centery = 0.0;
	(*LinePos).TuDu = 0;
	(*LinePos).Arcangle0 = 0.0;
	(*LinePos).arcs = 0.0;
	(*LinePos).angle0 = 0.0;
	(*LinePos).anglet = 0.0;
	(*LinePos).angle = 0.0;
	(*LinePos).Pointvel = 0.0;  //终点速度,计算速度前的值为len
	(*LinePos).r = 0.0;
	(*LinePos).vel = 0.0;
	(*LinePos).laserPwr = 0;
	(*LinePos).bSacc = 0;
}
void ClrHpglPos(void) //初始化解码文件起始线
{
	ClrHpglPos_A(&Hpglpos);
	ClrHpglPos_A(&Hpglpos1);
}

//extern float nfactor;
extern F32 Precision;
I32 XScalingNum = 40l;
I32 XScalingDen = 40l;
I32 YScalingNum = 40l;
I32 YScalingDen = 40l;
int MinDistance = 4;
F32 HpglUnit 	= DEFAULTFILEPRECISION;
int LastCharater = 0;
int LastCommand = 0;
int m_bComma = 0;
I32 HpglCircleCtrWord = 0;
//---------hpgl 上 电 初 始 化 ----------------
//#pragma CODE_SECTION(HpglPowerUpIni,"UserFuncs")
int GetCharTimer = 0;
void HpglPowerUpIni(void) // 上电初始
{
	int i;
	IniFileSpace();		//文件空间初始化
	//--------初始化hpgl文件单位--------------------
	XScalingNum = 40l;  //分子
	YScalingNum = 40l;
	XScalingDen = 40l;  //分母
	YScalingDen = 40l;
	HpglUnit = DEFAULTFILEPRECISION;	//文件精度 0.025
	//Precision   = MACHINEPRECISION;  //机器精度 0.01,在Filefactor未知时才使用,一个大概值
	MinDistance = CalculateMinDistance(); //必须初始化HpglUnit Precision后用
	//nfactor = 3.0;	// 3个 文件精度 0.075mm
	//Filed2mm = 80;	// 80 个 0.025, 即 2mm
	//ESTOP0;
	//------------------------------------------------
	GetCharTimer = 0;  //hpgl解码时无数据时间
	Curve_pQ_ini(&Curve_pQ_v); //上电初始化解码队列
	//-----字符号-----解码用--------
	LastCharater=0;
	LastCommand=F_PU;
	m_bComma=0;		 //逗号标志
	//------------------------
	//bPulseUnit = 0;		//初始为hpgl单位
	ChgUnitEnable = 1;
//	repeatcutable=0;
	//曲线运动清0
	//HpglVarBlock.DefaultHpglPara.Dt = ';';
	//HpglVarBlock.CurrentHpglPara = HpglVarBlock.DefaultHpglPara;
	bNeedCutData = TRUE;	//设需发送文件 标志

	//-------- 自动 对刀 功能 ---------
	for(i=0;i<12;i++)
	{
		bAutoHigh[i] = 1;	// 需对刀
	}

}

//--初始化解码及暂停数据-------
//#pragma CODE_SECTION(IniHpglEncode,"UserFuncs")
void IniHpglEncode(void)	//初始化解码及暂停数据
{
	//----added by wuyj 2012.6.14------
	IniHpglPara(); //(&HpglVarBlock);		//初始化所有速度指令及加速度指令
	ClrHpglPos(); 					//初始化解码文件起始线
	ClrAllPausline();		// 接收文件 时 清所有暂停数据
	ClrAllMotionCode();
	//Curve_pQ_ini(&Curve_pQ_v); //2016.3.26 初 始 化 解 码 队 列
}

extern void ResumeHpglParaNew(void);
//extern  _ManualSocketIndex ManualSocketIndex[8]; // 手动时
extern int GetSocketBladeIndex(int socketno,int subindex);  // 由刀座取刀具序号 ,
extern F32 FVarRangeSmallThan(F32 datax,F32 maxval); // 绝对值 < maxAdc


//-----------------------------------------
#define 	MAXZOFFSETANGLE 	1000	//
#define 	JIANSHUBIANJIEFLAG			0x1000	// 减速边界标志
//#pragma CODE_SECTION(GetZoffsetAngle,"UserFuncs")
int GetZoffsetAngle(int zvalue)	// 取 方向偏转值
{
	int data;
	if(zvalue == 0)  { ESTOP0; return 0; }	// 无标志位 ，表示 出错
	data = (zvalue & ~JIANSHUBIANJIEFLAG); //清减速边界标志
	data = data - MAXZOFFSETANGLE;
	return data;
}
//#pragma CODE_SECTION(GetJianShuBianJieFlag,"UserFuncs")
int GetJianShuBianJieFlag(int zvalue)	// 取 方向偏转值
{
	int data;
	data = (zvalue & JIANSHUBIANJIEFLAG); //取速边界标志
	if(data)	return 1; // 有减速标志
	else		return 0;	// 无减速标志
}


//-------------------------------------------
extern U32 PL_X,PL_Y; // PL 指令
//#pragma CODE_SECTION(ClearHpglPara,"UserFuncs")
void ClearHpglPara(void)
{
	//int i,j;
	//------- 刀具 临时 参数 --------
	//memset(&HpglPara[0][0], 0, (14*HPGLBLADECNT)*sizeof(HPGLPARA)); // HpglPara 清 0
	//memset(&HpglPara_B[0][0], 0, (4*(HPGLPARACNT_B+1))*sizeof(HPGLPARA_B)); // HpglPara 清 0
	/*
	for(i=0;i<HPGLBLADECNT;i++) // 刀 具 数
	{
		for(j=0;j<HPGLPARACNT;j++) // 参数 种 类
		{
			HpglPara[i][j].bChange = 0;
		}	
	}
	//----- 扩展 临时 参数 ---------
	for(i=0;i<4;i++)		// 4 刀座
	{
		for(j=0;j<HPGLPARACNT_B+1;j++) // 参数 种 类
		{
			HpglPara_B[i][j].bChange = 0;
		}	
	}
	*/
}
//接收新hpgl文件需初始化
// 只能在关中断中使用
extern int bZipFileReceive;
//#pragma CODE_SECTION(NewHpglFileRec_ini,"UserFuncs")
void NewHpglFileRec_ini(void)  // use in main program 
{
	CPU_SR_ALLOC();

	DisableInterrupt;
	IniFileSpace();		//文件空间初始化 , 有问题
	Hpgl_IN_Deal();		//初始化hpgl文件单位
	GetCharTimer = 0;	//hpgl解码时无数据时间
	//Curve_pQ_ini(&Curve_pQ_v);

	//HPGL_Initialize(); // HpglEncode_TSK 切割 完成 bLastFileFinished = 1
	//ResumFileSpace();	 //恢复数据区

	ChgUnitEnable = 1;
//	repeatcutable=1;
	PageNo = 0;
	bNeedCutData = FALSE;	//清需发送文件
	PL_X = 0l;
	PL_Y = 0l;
	ClearHpglPara();	//HpglPara[5][20];
	
	//----added by wuyj 2012.6.14------
	DelHpglEncode();	// 删除解码线程
	IniHpglEncode(); 	//初始化解码及暂停数据
	ClearLastCutFile(bLastFileFinished);	//发新文件时 需要  bLastFileFinished = 1; //无条件上次切割完成
	bFileCut = 1;	// 允许切割 // NEEDREPEATSENDFILE
	bZipFileReceive = 0;	// 清 zip 解码
	EnableInterrupt;

}

//步长因需改变(需配合m_Para参数变化)
//#pragma CODE_SECTION(IniHpglUnit_IN,"UserFuncs")
void IniHpglUnit_IN(void)	//Hpgl 文件IN指令用
{
	XScalingNum = 40l;  //分子
	YScalingNum = 40l;
	XScalingDen = 40l;  //分母
	YScalingDen = 40l;
	HpglUnit = DEFAULTFILEPRECISION;	//文件精度 0.025
	MinDistance = CalculateMinDistance(); //必须初始化HpglUnit Precision后用

}

//将Hpgl募ノ换凰愠蒔ulse单位
//bToPulse=1时, HpglUnit->Pulse else Pulse->HpglUnit
//#pragma CODE_SECTION(ConvertHpglPara,"UserFuncs")
//void ConvertHpglPara(FileHpglData* pHpgl,bool bToPulse) // hpgl-->pls
//{
//	F32 temp1,temp2;
//	HpglDataPara *p1, *p2;
//
//	if(bToPulse)	//HpglUnit--->Pulse
//	{
//		p1 = &pHpgl->CurrentHpglPara;
//		p2 = &pHpgl->PulseHpglPara;
//		//xy velocity
//		temp1 = p1->Cutting_Vel/1000.0;  //0.001mm/s ---> mm/s
//		temp2 = p1->UnCutting_Vel/1000.0; //0.001mm/s ---> mm/s
//		temp1 /= pHpgl->FHpglUnit ; // 化为 文件 单位
//		temp2 /= pHpgl->FHpglUnit;
//		temp1 *= Filefactor;		//化为Hz
//		temp2 *= Filefactor;
//		p2->Cutting_Vel = temp1;
//		p2->UnCutting_Vel = temp2;
//
//		//u pos		高度轴
//		temp1 = p1->PenDown_Pos1 * pHpgl->FHpglUnit * 100.0 ; //转为 0.01mm;	// Filefactor /10.0;	//0.001mm --> 0.01mm
//		temp2 = p1->PenDown_Pos2 * pHpgl->FHpglUnit * 100.0 ; //转为 0.01mm;	//Filefactor /10.0;
//		temp1 *= Ufactor;		//化为Pulse
//		temp2 *= Ufactor;		//Ufactor = 0.01mm 的脉冲数
//		p2->PenDown_Pos1 = temp1;
//		p2->PenDown_Pos2 = temp2;
//		//acc
//		temp1 = p1->Cutting_acc;	// *1000.0; //units: m/ss--->mm/ss
//		temp2 = p1->Empting_acc;	// *1000.0;
//		temp1 /= Precision;	// pHpgl->FHpglUnit ;  HpglVarBlock.FPrecision
//		temp2 /= Precision;	//pHpgl->FHpglUnit;
//		//temp1 *= Filefactor;		//化为 pps/ss
//		//temp2 *= Filefactor;
//		p2->Cutting_acc = temp1;	//加速度只能取1/10,由Fpga决定
//		p2->Empting_acc = temp2;
//		//time
//		//p2->PW_t1 = p1->PW_t1;
//		//p2->PW_t2 = p1->PW_t2;
//		//p2->PW_t3 = p1->PW_t3;
//		//p2->PW_t4 = p1->PW_t4;
//		//Up_angle ---变弧度
//		//p2->Up_angle = p1->Up_angle*PI/180.0;
//		//guo qie
//		//temp1 = p1->Downpen_guoqie/1000.0; //0.001mm--> mm
//		//temp2 = p1->Uppen_guoqie/1000.0;
//		//temp1 /= pHpgl->FHpglUnit ;
//		//temp2 /= pHpgl->FHpglUnit;
//		//temp1 *= Filefactor;		//化为Pulse
//		//temp2 *= Filefactor;
//		//p2->Downpen_guoqie = temp1;
//		//p2->Uppen_guoqie = temp2;
//		//Dt
//		p2->Dt = p1->Dt;
//	}
//	else	//Pulse--->HpglUnit (脉冲转为标称值)
//	{
//		p1 = &pHpgl->PulseHpglPara;
//		p2 = &pHpgl->DefaultHpglPara;
//		//xy velocity
//		temp1 = p1->Cutting_Vel/Filefactor;	//  *1000.0;  pps转为文件单位
//		temp2 = p1->UnCutting_Vel/Filefactor;	// *1000.0;
//		temp1 *= pHpgl->FHpglUnit ; //转为 mm/s
//		temp2 *= pHpgl->FHpglUnit;
//		temp1 *= 1000.0;		//mm/s --> 0.001mm/s
//		temp2 *= 1000.0;
//		p2->Cutting_Vel = temp1;
//		p2->UnCutting_Vel = temp2;
//
//		//u pos		高度轴
//		temp1 = p1->PenDown_Pos1/Ufactor; //pps-->0.01mm	// *1000.0;	//Ufactor = 0.01mm 的脉冲数
//		temp2 = p1->PenDown_Pos2/Ufactor;	// *1000.0;
//		temp1 /= (pHpgl->FHpglUnit * 100.0);	//化为 fileunit 的值
//		temp2 /= (pHpgl->FHpglUnit * 100.0);
//		p2->PenDown_Pos1 = temp1;
//		p2->PenDown_Pos2 = temp2;
//		//acc
//		temp1 = p1->Cutting_acc;	// /Filefactor ; ////加速度只能取1/10,由Fpga决定, pps/ss --> 文件单位/ss
//		temp2 = p1->Empting_acc;	// /Filefactor ; //pps/ss --> 文件单位/ss
//		temp1 *= Precision;	// pHpgl->FHpglUnit ; //化为 mm/ss
//		temp2 *= Precision;	//pHpgl->FHpglUnit;
//		//temp1 /= 1000.0;		//化为 m/ss
//		//temp2 /= 1000.0;
//		p2->Cutting_acc = temp1;
//		p2->Empting_acc = temp2;
//		//time
//		//p2->PW_t1 = p1->PW_t1;
//		//p2->PW_t2 = p1->PW_t2;
//		//p2->PW_t3 = p1->PW_t3;
//		//p2->PW_t4 = p1->PW_t4;
//		//Up_angle ---变弧度
//		//p2->Up_angle = p1->Up_angle/PI*180.0;
//		//guo qie
//		//temp1 = p1->Downpen_guoqie*1000.0;
//		//temp2 = p1->Uppen_guoqie*1000.0;
//		//temp1 *= pHpgl->FHpglUnit ;
//		//temp2 *= pHpgl->FHpglUnit;
//		//temp1 /= Filefactor;		//化为
//		//temp2 /= Filefactor;
//		//p2->Downpen_guoqie = temp1;
//		//p2->Uppen_guoqie = temp2;
//		//Dt
//		p2->Dt = p1->Dt;
//
//	}
//}

//初始化解码参数的速度及加速度
//#pragma CODE_SECTION(IniHpglPara,"UserFuncs")
void IniHpglPara() // 初始为默认值。  FileHpglData* pHpgl //初始化解码参数的速度及加速度
{
	 XScalingNum = 40l;
	 XScalingDen = 40l;
	 YScalingNum = 40l;
	 YScalingDen = 40l;
	 MinDistance = 4;
	 HpglUnit 	= DEFAULTFILEPRECISION;
	 LastCharater = 0;
	 LastCommand = 0;
	 m_bComma = 0;
	 HpglCircleCtrWord = 0;
}


//IN指令处理
//#pragma CODE_SECTION(Hpgl_IN_Deal,"UserFuncs")
void Hpgl_IN_Deal(void)
{
	//HpglVarBlock.CurrentHpglPara = HpglVarBlock.DefaultHpglPara; //参数还原
	IniHpglUnit_IN();	//初始化单位(hpgl的vel,acc不需要重新初始化)
	IniHpglPara(); //(&HpglVarBlock);	//初始化所有速度指令及加速度指令
}
///////////////////////////////////////////////////////////////////
//初始化切割文件
//设文件始点为0,0
///////////////////////////////////////////////////////////////////
//#define m_pStrHead HpglVarBlock.Fm_pStrHead
//#define m_pStrEnd  HpglVarBlock.Fm_pStrEnd
//#define LastCharater HpglVarBlock.FLastCharater
//#define LastCommand HpglVarBlock.FLastCommand
//#define m_bComma   HpglVarBlock.Fm_bComma
//#define XScalingNum HpglVarBlock.FXScalingNum
//#define XScalingDen HpglVarBlock.FXScalingDen
//#define YScalingNum HpglVarBlock.FYScalingNum
//#define YScalingDen HpglVarBlock.FYScalingDen
//#define HpglUnit	HpglVarBlock.FHpglUnit
//#define MinDistance HpglVarBlock.FMinDistance
//#define Precision   HpglVarBlock.FPrecision



//#pragma CODE_SECTION(HPGL_Initialize,"UserFuncs")
BOOL HPGL_Initialize(void)  // 文件 解码初始化
{
	LastCharater=0;
	LastCommand=F_PU;
	m_bComma=0;		 //逗号标志

	ClrHpglPos(); // 清   Hpglpos1 , Hpglpos,抬刀
	ClearPausePointA();					//无暂停单点数据
	PageNo = 0;		//分页清0

	//-----------------------
	return 1;
}


//must initialize HpglUnit and Precision before use this function
//初始化计算
//#pragma CODE_SECTION(CalculateMinDistance,"UserFuncs")
unsigned int  CalculateMinDistance(void)
{	
	unsigned int temp;
//	if(bPulseUnit) temp = MINDISTANCEDATA;
//	else
	{
		temp = (unsigned int)(Precision/HpglUnit * 4.0);  //atleast 4 pulses
		temp = (temp < MINDISTANCEDATA) ? MINDISTANCEDATA : temp;
	}
	return temp;
}
//---初始化完成后的计算最小解码距离-----------------
//需先初始化Xfactor

//unsigned int  ReCalculateMinDistance(void)
//{
//	//unsigned int temp;
//	if(Filefactor < 1.0)  MinDistance =(unsigned int)((float)MINDISTANCEDATA/Filefactor);
//	else 				  MinDistance = MINDISTANCEDATA;
//	return MinDistance;
//}

//extern F32 GetSpliteWidth(F32 *pErrorLen,int nUnits) ;
//int BladeWidthfileCnt = 200;	//文件单位表示的刀宽值
//计算Hpgl单位, 解码过程中计算
//void CalculateHpglUnit(void)
//{
//	//F32 xx;
//	HpglUnit = (float)XScalingNum/(float)XScalingDen*DEFAULTFILEPRECISION;  //mm DEFAULTFILEPRECISION= 0.025
//	//nfactor = 0.075f/HpglUnit; // 0.075mm 是多少个 文件单位
//	//Filed2mm = (int)(2.0/HpglUnit);	// 2mm 是多少个 文件单位
//	//BladeWidthfileCnt = GetSpliteWidth(&xx,_FILEUNITS); // 计算 文件单位表示的刀宽值
//	//需计算Xfactor后再计算MinDistance
//	//MinDistance = ReCalculateMinDistance(); //必须初始化HpglUnit Precision后用
//}
///////////////
//向文件取一个字符
BOOL GetChar(char *cc)  // 只要 endcc 未发完, 标志一定正确
{
    if( GetCharFromBuff_Q((unsigned char *)cc)!= FILECHAR) // 快速取数 ,
    {
    	if( GetCharFromBuff((unsigned char *)cc)!= FILECHAR) // 先 等待 再 取数
    		return FALSE;  // //数据取完终止取数 , 返回失败
	}
	if(*cc==ENDCODE) 
	{
		endcc = 0;		// 非 文件 未发完 , 清未发完标志
		return FALSE;  //终止符终止取数, 文件结束,  返回失败
	}
    LastCharater=*cc;
	return TRUE;
}

long GetFileRemLen();	// 取文件 剩余长度
int GetFileSizeClass()
{
	long len = GetFileRemLen();
	if(len <= 15)   		return 1;
	//else if(len < 15)		return 1;
	else					return 2;


}

extern void SetTransmaterialVel(int nClass);
extern int KorymodemStart;
void TransJianShuSet(int VelClass) // 送料 减速调整
{
	int nClass = VelClass;
	if(VelClass <= 2) { // 0 表示 1/4， 1 表示 1/2  ， 2 表示 正常, 3,4,5其它值 表示 由文件 长短 设定
		SetTransmaterialVel(nClass);
	}else {
		//if( KorymodemStart == 1) // 还 在 接 收
		{
			nClass = GetFileSizeClass(); // 只返回 1，2。  0 表示 空， 1 表示少  ， 2 表示 有
			SetTransmaterialVel(nClass);
		}
	}
}


//读HPGL命令,返回命令值
unsigned int MC_ReadCommand()
{	
	char	aCode;
	BOOL	bOk=TRUE;
	
	switch(LastCharater)
	{
	   case 'A':  // AA
	   case 'C':  // CI
	   case 'P':  // PU,PD,PH,PW,PY,PR
	   case 'S':  // SCA,SCX,SCY
	   case 'M':  // MK
	   case 'V':  // VS,VR
	   case 'J':  // JM
	   case 'K':  // KT
	   case 'L':  // LS,LF,LM
	   case 'W':  // WD,WF
	   case 'I':  // IP，IN
	   case 'T':  // TS
	        aCode=LastCharater;
			break;
	   default:
	     	bOk=GetChar(&aCode);			//读一个数据
			break;
	}
	
	if(!bOk)	return ENDCODE;				//结束

	while(1)
	{
		switch(aCode)
		{
		case 'A':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='A')			return F_AA;		// 弧
			break;
		case 'C':
			if(!GetChar(&aCode)) 	return ENDCODE;
			if(aCode == 'I')		return F_CI;		// 圆
			break;
		case 'P': // PU,PD,PH,PW,PY,PR
			if(!GetChar(&aCode))	return ENDCODE;		//读一个�
			if(aCode=='U')			return F_PU; 	// 空走到，（跳转）
			else if(aCode=='D')		return F_PD;	// 标刻 到
			else if(aCode=='H')		return F_PH;	// 行扫描功率 陈列
			else if(aCode=='W')     return F_PW;	// 激光功率/频率 设定
			else if(aCode=='Y')		return F_PY;	// 转角延迟
			else if(aCode=='R')		return F_PR; 	// 功率梯度
			else if(aCode=='S')		return F_PS;
			else if(aCode=='O')		return F_PO;
			else if(aCode=='L')		return F_PL;
			break;
		case 'S':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode == 'C')   		{
				if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
				if(aCode == 'A')	return F_SCA;		// 单位设定
				else if(aCode == 'X')	return F_SCX;	// X 行扫描（自动设激光为扫描模式）
				else if(aCode == 'Y')	return F_SCY;	// Y 列扫描（自动设激光为扫描模式）
			}
			break;
		case 'M': // MK
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='K')			return F_MK;		// 标刻延迟
			break;
		case 'V':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='S')	{
				if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
				if(aCode=='A')			return F_VSA;
				if(aCode=='B')			return F_VSB;
				if(aCode=='C')			return F_VSC;
			}
			else if(aCode=='R')			return F_VR;
			break;
		case 'J':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='M')			return F_JM;
			break;
		case 'K':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='T')			return F_KT;
			break;
		case 'L':
			if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
			if(aCode=='S')			return F_LS;		// 开激光并延迟
			else if(aCode=='F')		return F_LF;	// 关激光并延迟
			else if(aCode=='M')		return F_LM;	// 激光模式设定
			else if(aCode=='I')		return F_LI;	// 激光条件出光
			else if(aCode=='G')		return F_LG;	// 启动逻辑分析仪，数据捕捉
			break;
		case 'W':
			if(!GetChar(&aCode)) 	return ENDCODE;
			if(aCode == 'D')		return F_WD;	// 设置等待长度
			else if(aCode == 'F')	return F_WF;	// 等待触发条件成立
			else if(aCode == 'H')	return F_WH;	// 等待触发条件成立
			else if(aCode=='S')	{
				if(!GetChar(&aCode))	return ENDCODE;		//读一个数据
				if(aCode=='F')			return F_WSF;
				if(aCode=='H')			return F_WSH;
			}

			break;
		case 'I':
			if(!GetChar(&aCode)) 	return ENDCODE;
			if(aCode == 'P')		return F_IP;
			else if(aCode == 'N')	return F_IN;
			break;
		case 'T':
			if(!GetChar(&aCode)) 	return ENDCODE;
			if(aCode == 'S')		return F_TS;
			break;

			default:
				break;
		}

		if(!GetChar(&aCode))		return ENDCODE;		//读一�
	}

}									


//Only return F_SUCCEESS  F_FAILURE F_FORMATERR F_NOCOOR,F_NEWCOMMAND
//F_FAILURE文件结束，F_FORMATERR格式错误,F_NOCOOR无座标,F_SUCCEESS正常读出座标
BOOL GetCmdData(int nCommandID,Cutter4DPos *pos) //Cutter4DPos *pos // 读座标 GetPosData
{
	BOOL nRet=F_SUCCESS;
	Cutter4DPos mpos;


	LastCommand = nCommandID;	//保存命令

	switch(nCommandID)
	{
	case F_AA:
		nRet=GetCoordinate(3,&mpos);
		break;
	case F_PS:
		nRet=GetCoordinate(3,&mpos); //
		break;
	case F_PU:
	case F_PD:
	case F_PH: // 相对位置、功率
	case F_PW: // 功率、频率
	case F_WD: //触发长度值 2
	case F_WSH: //文件循环 终止点，等待触发
		nRet=GetCoordinate(2,&mpos);
		break;

	case F_PL:	// 样 片 序 号
		nRet=GetCoordinate(2,&mpos);
		break;

	case F_PY: // 转角延迟时间
		nRet=GetCoordinate(1,&mpos);
		break;
	case F_PR:	//功率梯度，4 字
	case F_VR: 	//速度梯度，4
	case F_CI: // 4
	case F_PO: // 打标基线
		nRet=GetCoordinate(4,&mpos);
		break;
	case F_SCX:	// 扫描终点坐标 1
	case F_SCY: // 1
    case F_MK: //标刻延迟 1
	case F_VSA: //最大速度设置 1
	case F_VSB: //限速行千分比
	case F_VSC: //空走速度
	case F_JM: //跳转延迟 1
	case F_KT: //保持时间 1
	case F_LS: //激光出光延迟 1
	case F_LF: //激光关光延迟 1
	case F_LI: // 激光条件出光延迟 1
	case F_LM: //激光模式设定 1
	case F_LG: //// 启动内置逻辑分析仪, 进行数据捕捉
	case F_WSF: // 文件循环 起始点
		nRet=GetCoordinate(1,&mpos);
		break;

	case F_TS: // 时间打标码
	case F_WF: // 等待触发，无数据
	case F_WH: // 等待硬件触发，无数据
	case F_IN:
		return nRet;  // 直接返回

	case F_IP:  //单位设置，4
	case F_SCA:	//单位设置，4
		nRet=GetCoordinate(4,&mpos);
		break;
		
	default:

		return F_NEWCOMMAND;	//新命令，不认识
	}
	*pos = mpos;
	return nRet;	//F_SUCCESS;
}

//计算圆起刀位置,起点角度为0.0度(CIRCLEANGLE0)
void	GetCircleEndPoint(pHpglLine pline,float rx,float angle0)	//计算起刀位置,起点角度为0.0度(CIRCLEANGLE0)
{
	float r;
	r = fabs(rx);
	pline->Pos.LxPos = pline->centerx + r*cos(angle0);	//设终点,起点角度为0.0度
	pline->Pos.LyPos = pline->centery + r*sin(angle0);
}

void CircleCtrWordDeal(void)  // nRuDao
{
}
//{
//	if(HpglCircleCtrWord & 0x80000000) // 有效
//	{
//
//		bMultiCircleCut = 1;
//		JinQieGuo = (HpglCircleCtrWord & 0x3FF);	// 精切割深度 10 位
//		XiaDaoLiang	= ((HpglCircleCtrWord >> 10) & 0x3FFFF); // 18 位
//		nRuDao = ((HpglCircleCtrWord>>28) & 0x03); // 取入刀模式
//		if(XiaDaoLiang == 0l)  bMultiCircleCut = 0;	//无效
//	}
//	else	// 无效 弦
//	{
//		bMultiCircleCut = 0;	// 无效
//		JinQieGuo =  0;	// 精切割深度 10 位
//		XiaDaoLiang	=0l; // 18 位
//		nRuDao = 0;
//	}
//}
int bCharscan = 0; // 打标已开始
F32 charscanf = 1.0;  //字符比例
U16 SerNum = 0,NumDispps= 100,NumCnt = 5; //  可变序号打标， SerNum 序号，NumDispps 间距离， NumCnt 每次打标字符数
F32 TableDirect = 0.0; //弧度， 标签方向
I32 TableOffsetx = 0L,TableOffsety = 0L; // PPS  标签位置
extern int IsSpxIOCtr(int SpNum);
extern unsigned char * DataHead;
extern int bFilehigh;
//取hpgl的命令与点(pu,pd)
//返回命令与座标.
//只返回 F_SINGLECOMMAND--不带座标,ENDCODE--文件尾,F_MUTIPLCOMMAND--带座标,F_UNKNOW等4个命令
//int HPGLCoffsetAnglet = 0;
unsigned int GetHpglLine(HpglLine *hpos)
{
	unsigned int aRet;	
	int nRet;
	HpglLine oldpos = *hpos;
	I32 x1,y1;
	Cutter4DPos temp;
	unsigned char * dataaddr;
	int bFilehigh_bak;



	//---- 保存 DataHead , HpglVarBlock 为中断恢复用 ------------
//	hpos->Hpgl_Zcom = HPGLCoffsetAnglet;	// 合并 zcom. 取 HPGL 设定的 方向偏转值
	//HpglVarBlock_bak = HpglVarBlock;
	dataaddr = DataHead;
	bFilehigh_bak = bFilehigh;
	
	//--------------------------------------
	if(!m_bComma) 		aRet = MC_ReadCommand(); 	//非逗号结尾,可读: PU,PD,PA,PG等命令
	else				
	{
		aRet=LastCommand;
	}

	//---------------------normal--instruct--------------------------------------
	//hpos->du = 0 ;
	//hpos->dv = 0 ;
	hpos->nCommandID = aRet;
	switch(aRet)  //GetCmdData
	{
	case F_PS:
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{
			if(!bCharscan)	{ SerNum = temp.X; bCharscan = 1; }// 标号内容
			else			{ SerNum++;  }
			NumDispps 	= temp.Y*Filefactor; // 间距
			NumCnt		= temp.Z;	// 每打标的字符值
			hpos->centerx 	= temp.X;
			hpos->centery 	= temp.Y;
			hpos->TuDu		= temp.Z;
			return F_SINGLECOMMAND; // 转打标
		}
		break;
	case F_PO:  // 标签位置及方向
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{
			TableOffsetx = temp.X * Filefactor; // 标签位置， 文件单位换算为 pps
			TableOffsety = temp.Y * Filefactor; // 标签位置， 文件单位换算为 pps
			TableDirect = GetLineDirection(temp.X,temp.Y,temp.Z,temp.U);
		}
		break;
	case F_TS:
		break;
	//-------- 后面必须跟随坐标 ， 否则 忽略 -------------
	case F_PH:	// 扫描点功率值， x--位置、y--功率
	case F_PD: // 线 条 2
	case F_PU:  // pu 跳转 2
		hpos->lastPos = hpos->Pos; //终点改为起点
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{	//取座标点
			if(aRet == F_PH) {
				hpos->centerx 	= temp.X;  // 座标
				hpos->centery 	= temp.Y;  // 功率
			}else{
				hpos->Pos.LxPos = temp.X;
				hpos->Pos.LyPos = temp.Y;
			}
			return F_MUTIPLCOMMAND;		//返回带座标命令
		}
		break;

	case F_AA: //圆弧
		hpos->lastPos = hpos->Pos; //终点改为起点
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{	//取座标点
			hpos->Pos.LxPos = temp.X;
			hpos->Pos.LyPos = temp.Y;
			hpos->TuDu 		= temp.Z;  //取突度
			hpos->r 		= hpos->TuDu; //半径
			return F_MUTIPLCOMMAND;		//返回带座标命令
		}
		break;

	//----------------取圆数据-------------------
	case F_CI:	//圆,圆起点角不可变, 固定 0.0度
		hpos->lastPos = hpos->Pos; // 圆心
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{	//取座标点
			hpos->centerx 	= temp.X;
			hpos->centery 	= temp.Y;
			hpos->TuDu 		= temp.Z;  //取突度
			HpglCircleCtrWord = temp.U;	// 圆 控 制 字，暂时无用 （无作用）
			hpos->r = hpos->TuDu; //半径
			// 计算 pos 位置
			hpos->angle0 = 0.0;  hpos->anglet = 0.0; // 初始化 角度值
			GetCircleEndPoint(hpos,fabs(hpos->r),CIRCLEANGLE0);	//pos 起点与终点 计算起刀位置,起点角度为0.0度(CIRCLEANGLE0)
			//------计算到其它变量中----------------
			CircleCtrWordDeal();	// 暂时无用 。  处 理 圆 控 制 字
			return F_MUTIPLCOMMAND;		//返回带座标命令
		}

	case F_IN:	//初始 (由调用程序处理)
	case F_WF: // 等待触发，无数据
	case F_WH: // 等待硬件触发，无数据
		return	   F_SINGLECOMMAND;		//不带座标命令

	case F_PL:// 序 号 , 只 向 PC 传 送, 不 解 析 ---------------------
		//------ added by wuyj 2015.5.12 ---
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {		//取
			hpos->centerx = temp.X ;
			hpos->centery = (temp.Y & 0x0FFFFFFF);
			hpos->bSacc = ((temp.X >> 28)  & 0x0F);
			Hpgl_PLX = temp.X;	// 保 存 座 标
			Hpgl_PLY = temp.Y;
			return	   F_SINGLECOMMAND;		//不带座标命令
		}
	case F_PW: // 功率、频率 2
	case F_PY: // 转角延迟时间 1
	case F_SCX:	// 扫描终点坐标 1
	case F_SCY: // 1
	case F_MK: //标刻延迟 1
	case F_VSA: //最大速度设置 1
	case F_VSB: //限速行千分比
	case F_VSC: //空走速度
	case F_JM: //跳转延迟 1
	case F_KT: //保持时间 1
	case F_LS: //激光出光延迟 1
	case F_LF: //激光关光延迟 1
	case F_LI: // 激光条件出光延迟 1
	case F_LM: //激光模式设定 1
	case F_WD: //触发长度值 2
	case F_LG: // 启动内置逻辑分析仪, 进行数据捕捉
	case F_WSF: // 文件循环 起始点， 带循环次数
	case F_WSH: // 文件循环终止点，有触发方式及距离长度 值
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{
			hpos->centerx 	= temp.X;
			hpos->centery 	= temp.Y;
			return F_SINGLECOMMAND; // 不带坐标点
		}
		break;
	case F_PR:	//功率梯度，4 字
	case F_VR: 	//速度梯度，4
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{
			//ESTOP0;
			hpos->centerx 	= temp.X;
			hpos->centery 	= temp.Y;
			hpos->TuDu		= temp.Z;
			hpos->r			= temp.U;
			return F_SINGLECOMMAND; // 不带坐标点
		}
		break;
		//-----------------scale size---------------------------------------
	case F_SCA:	//分母
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{
			//x unit
			x1 = labs(temp.X - temp.Y);//重新计算终点
			if(x1 !=0){ // 换成新单位
				hpos->lastPos.LxPos = (I32)( (float)hpos->lastPos.LxPos/(float)x1 *(float)XScalingDen);
				hpos->lastPos.LyPos = (I32)( (float)hpos->lastPos.LyPos/(float)x1 *(float)XScalingDen);
				hpos->Pos.LxPos = (I32)( (float)hpos->Pos.LxPos/(float)x1 *(float)XScalingDen);
				hpos->Pos.LyPos = (I32)( (float)hpos->Pos.LyPos/(float)x1 *(float)XScalingDen);
			}
			XScalingDen = x1; // 使用新单位
			//y unit (不使用）
			//ESTOP0;
			YScalingDen = labs(temp.Z - temp.U);  //calculate new unit
			// 计算 新单位
			HpglUnit = (float)XScalingNum/(float)XScalingDen*DEFAULTFILEPRECISION;  //mm DEFAULTFILEPRECISION= 0.025

			//CalculateHpglUnit();	//re calculate x,y unit;
			return 	   F_SINGLECOMMAND;		//不带座标命令 	//需上层程序处理完已有的点

		}
		//if(nRet == F_FAILURE) return ENDCODE;
		//else				return F_UNKNOW;
		break;

		//--------------------IP------------------------------------------------
	case F_IP: 			//分子
		if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS)	{

			x1 = temp.X;
			y1 = temp.Y;
			//y unit
			x1 = labs(temp.Z - x1);	//重新计算终点
			if(x1 !=0){
				hpos->lastPos.LxPos = (I32)( (float)hpos->lastPos.LxPos/(float)XScalingNum * (float)x1 );
				hpos->lastPos.LyPos = (I32)( (float)hpos->lastPos.LyPos/(float)XScalingNum * (float)x1 );
				hpos->Pos.LxPos = (I32)( (float)hpos->Pos.LxPos/(float)XScalingNum * (float)x1 );
				hpos->Pos.LyPos = (I32)( (float)hpos->Pos.LyPos/(float)XScalingNum * (float)x1 );
			}

			//calculate new unit
			XScalingNum = x1;	//labs(oldpos.Pos.LxPos - x1);
			YScalingNum = labs(temp.U - y1);
			// 计算 新单位
			//ESTOP0;
			HpglUnit = (float)XScalingNum/(float)XScalingDen*DEFAULTFILEPRECISION;  //mm DEFAULTFILEPRECISION= 0.025
			return	   F_SINGLECOMMAND;		//不带座标命令//需上层程序处理完已有的点

		}
		break;
		//if(nRet == F_FAILURE) return ENDCODE;
		//else				return F_UNKNOW;

	//---------------------file end check-----------------------------------
	case ENDCODE:
		if(endcc == FILEEMPTY)	// 文件中断 , 恢复现场
		{ 
			IniHpglPara(); // 恢复默认值 //HpglVarBlock = HpglVarBlock_bak;
			DataHead =	dataaddr ;
			bFilehigh = bFilehigh_bak;
		}
		return 		ENDCODE;	//不认识字符或
	default:
		return		F_UNKNOW; //不需上层程序处理
	}

//nRetloop:  // 恢复 , 失败 则返回 ENDCODE
	switch(nRet)
	{
		case F_SUCCESS:
			return F_MUTIPLCOMMAND;
		case F_FAILURE:				//file`s end 
			if(endcc == FILEEMPTY)	// 文件中断 , 恢复现场
			{ 
				IniHpglPara(); // 恢复默认值HpglVarBlock = HpglVarBlock_bak;
				DataHead =	dataaddr ;
				bFilehigh = bFilehigh_bak;
			}
			return ENDCODE;
		case F_FORMATERR:  //当PU;PD;时会返回F_FORMATERR
			*hpos = oldpos;	//还原
			return F_UNKNOW;  //不需上层程序处理
		default:  //F_NOCOOR,F_NEWCOMMAND无座标或其它
			*hpos = oldpos;	//还原
			return F_UNKNOW;
	}
}

//----------点预处理----------------------------
//需放在不是同一点后才能调用,否则出错
void LinePreDeal(HpglLine *pPos)
{
	float s;
	long temp1,temp2;
	//float sina1,cosa1;

	temp1=pPos->Pos.LxPos - pPos->lastPos.LxPos;		
	temp2=pPos->Pos.LyPos - pPos->lastPos.LyPos;
	s=(float)temp1*(float)temp1+(float)temp2*(float)temp2;
	s=(float)sqrt(s);
	if(s < 4.0) ESTOP0;	//sina1=temp2/s; cosa1=temp1/s; 
	//pPos->m = sina1;  //保存方向
	//pPos->n = cosa1;
	pPos->angle = 0.0;	//圆心角
	pPos->arcs = s;		//save len
	pPos->Pointvel = s/2.0;
}

void MutiCaPreDeal(HpglLine *pPos) // 计算 r, arcs, 转移 pos-->center, pos=lastpos; 多段 弧圆 预处理
{
	float s;
	long temp1,temp2;
	//float sina1,cosa1;

	temp1=pPos->Pos.LxPos - pPos->lastPos.LxPos;		
	temp2=pPos->Pos.LyPos - pPos->lastPos.LyPos;
	s=(float)temp1*(float)temp1+(float)temp2*(float)temp2;
	s=(float)sqrt(s);

	//--- 圆半径 -----------
	pPos->r = s/2.0;   // 半径
	pPos->angle = 2.0*PI;	//圆心角
	pPos->arcs = pPos->angle * pPos->r;		// 圆 周长
	pPos->Pointvel = s/2.0; //计算后---终点速度;计算前---弦长/2 ,或s/2,when pw is delaytimes after penup
	//------ 转移 终点 到 圆心 --------------
	pPos->centerx = pPos->Pos.LxPos;
	pPos->centery = pPos->Pos.LyPos;
	//------ 恢复 终点 与 起点 相等 ---------
	pPos->Pos.LxPos = pPos->lastPos.LxPos;	
	pPos->Pos.LyPos = pPos->lastPos.LyPos;
	//----- 保存 angle , 运动 方向 ------
	if(pPos->TuDu <= 0)		// 圆心角 反向
		pPos->angle = - pPos->angle;
}

//---------ARC EQU CHECK------------------------
//注:凸度=0时为直线
//若是圆弧表示的直线段一定保留
//求圆心
int ARCCUT2DPOSEQU(HpglLine *pPos1)
{
	float m,n,pp,qq,p,q;		//m,n,p,q means see 《求圆心.doc》
	float lenlen;
	float temp,temp1;
	float u,absu;
	float bu;
	float tanb;
	//---------------------------------------------
	if(PCUTLINECHK(pPos1,1))  return SAMEPOINT;   //两点相同
	
	//弦长/2
	m  = (float)(pPos1->Pos.LxPos + pPos1->lastPos.LxPos)/2.0;
	n  = (float)(pPos1->Pos.LyPos + pPos1->lastPos.LyPos)/2.0;
	p = (pPos1->Pos.LxPos - pPos1->lastPos.LxPos)/2.0;
	q = (pPos1->Pos.LyPos - pPos1->lastPos.LyPos)/2.0;
	pp = p*p;
	qq = q*q;
	lenlen = pp + qq; //len平方
	pPos1->Pointvel = sqrt(lenlen);  //弦长/2

	//圆心角
	u = pPos1->TuDu; //(0~2PI)*100000.0
	absu = fabs(u)/100000.0;
	while(absu > (2.0*PI)) absu -= 2.0*PI;  //Tudu<2PI,保证不超范围<2PI
	if(u > 0.0) 	pPos1->angle = absu;
	else			pPos1->angle = -absu;
	
	if(labs(pPos1->TuDu) < 100L) // 0.057 度 , 1度 55.5pps , 0.057*55.5=3.15pps
	{
		pPos1->angle = 0.0;	//圆心角为0表示直线
		pPos1->arcs = pPos1->Pointvel*2.0;
		return ISLINEPOINT;	//返回直线点
	}
	//
	//get r, 半径
	bu = pPos1->angle/2.0;	// bu = angle/2.0 
	pPos1->r = fabs((pPos1->Pointvel)/sin(bu)); //借用了Pointvel内存
	//--------判断1---太大---不需要处理---------------
	if(pPos1->r > MAXARC_R) pPos1->r = MAXARC_R;	//2^31

	//--------判断2---太小------------------
	// r,arc <MinDistance 则取消该圆弧
	if(pPos1->r < 5.0 ) 	return SAMEPOINT;	//R 太小返回是同一点
	pPos1->arcs = fabs(pPos1->angle) * pPos1->r;
	if(pPos1->arcs < 5.0) 	return SAMEPOINT;	//arcs太小,返回同一点

	//----Get circle center point 圆心---------------
	//计算方法见《求圆心.doc》len*len= p*p+q*q; r*r/(len*len) = 1/(sinb*sinb)
	//temp = ctg(a)
	if((pPos1->r) > MAXARC_R) 	//计算bu = 0或 PI 情况.圆心角太小
	{
		temp = (pPos1->r)*(pPos1->r)/lenlen -1.0;
		temp = sqrt(temp);
		temp1 = tan(bu);
		if(temp1>0)	tanb = 1.0/temp;  //根据 tan 定正负
		else		tanb = -1.0/temp;
	}
	else
	{
		tanb = tan(bu);  //bu ==0或 PI 有问题,当bu= +-PI/2.0时无问题, bu = angle/2.0
	}
	pPos1->centerx = m - q/tanb; //圆心
	pPos1->centery = n + p/tanb;

	

	return DEFERENTPOINT;  //0
}
//------------- 将 刀座与子刀座转成虚拟刀座 ----------------
// 只用于  临时设置 up,down 的过切量,   将 CutterServer 的刀座值(0~6) 转 换 成 对应 的 刀座号 0~3
//int GetVirtualSocket(int socketno,int SubIndex)  //Hpgl 设置 临时参数用, 将 CutterServer 的刀座值(0~6) 转 换 成 杂� 的 刀座号 0~3
//{
//	int i;
//	int socketx = -1;	// 表示未找到
//	for(i=0;i<4;i++)
//	{
//		if(socketno == ManualSocketIndex[i].mainindex &&  /* 主刀座号 */
//		   SubIndex == ManualSocketIndex[i].subindex )// 转为固定刀座值(0~3)   // 可 兼 容 PPTHEAD,PTMHEAD,PTMSHEAD,MAM_DHEAD 及 普通机头
//		{
//			socketx = i;
//			break;
//		}
//	}
//	return socketx;
//}
// val 只能 8 位
//static U16 SaveValHpglPara_B(int sockety,int nno,int val)  // 返回 旧参数值, 保存 hpglpara 数据 到 B 参数
//{
//	U16 oldval ;
//	int cnt;
//
//	if(nno < 0) 					nno = 0;
//	else if(nno > HPGLPARACNT_B)	nno = HPGLPARACNT_B;	// 参 数个数
//	if(sockety<0)					sockety = 0;
//	else if(sockety>3)				sockety = 3;			// 刀座 个数
//
//	cnt = sockety*8;
//	oldval = ((HpglPara_B[sockety][nno].ParaValueOld & (0xFFL << cnt))>>cnt);
//	if(val != 0)	// 设置 新数
//	{
//		//------ 保存新值 -------------val unit:mill 1000rpm  , eot 200rpm, 材料补偿 0.05mm ----
//		HpglPara_B[sockety][nno].ParaValue &= (~(0xFFL << cnt));	// 先清 0
//		HpglPara_B[sockety][nno].ParaValue |= ((U32)(val&0x0FF)<< cnt); // 保存值
//		//-------修改 标志 ------------------
//		HpglPara_B[sockety][nno].bChange   |= (0x01 << sockety);	// 置 标志
//	}
//	else	// 还原
//	{
//		//----- 标志清 0 ------------
//		HpglPara_B[sockety][nno].bChange   &= (~(0x01 << sockety));	// 标志 清 0
//
//	}
//	return oldval;
//}
// 不需要
//static U16 HpgUnitToParaUnit(int funno,int parano,U16 valx)	// 使用新参数,  Hpgl临时参数单位转换 为 内存 参数单位, 返回值 为 变换后的值
//{
//	F32 tmp;
//	if(parano<0)					parano = 0;
//	else if(parano>3)				parano = 3;			// 刀座 个数
//	switch(funno)
//	{
//		case 14:  // 铣刀旋转速度 还原
//			valx /= 1;	// 1000rpm-->1000rpm
//			break;
//		case 15: // 还原  EOT,DRT,PRT,SRPT1速度 , PRT,SPRT,EOT 刀具号相同
//		{
//			switch(parano)
//			{
//				case 0:	//200rmp	// PRT,SPRT, EOT [191] 刀速度
//					//valx /= 20;	// 10rmp-->UnitChangeAnglePPs:200rmp
//					//break;
//				case 1:	//200rmp
//					//valx /= 20; //DRT, 速度 ExapandPara[196], unit:200rmp
//					//break;
//				case 2: // 200rmp
//					valx = valx; 	// unit: 圈/s
//					break;
//				case 3:	//200rmp
//					//tmp = valx;
//					//tmp /= 1.17;	// 10rpm --> 11.7rpm
//					//valx = tmp;
//					break;
//				default:
//					break;
//			}
//			break;
//		}
//		case 16:	// 0.05mm 刀座 对刀 高度 补偿
//			//valx /= 5;	// unit:0.05mm
//			break;
//		default:
//			break;
//	}
//
//	return valx;
//}

// bOld =0, 使用新 参数
void	SetValueToPara(int funno,int parano,U16 valx,int bOld)  //  还原, valx 为 参数 规定的 单位, 无 单位 变换
{
	//U16 val;
	if(parano<0)					parano = 0;
	else if(parano>3)				parano = 3;			// 刀座 个数

	//if(!bOld)	valx = HpgUnitToParaUnit(funno,parano,valx);	// 单位变换 不需要  bOld =0; 使用 新参数,  非原参数, 需 单位变换
	switch(funno)
	{
		case 14:  // 铣刀旋转速度 还原 0
			if(parano == 0)	// 1000rpm //还原,  参数号,  ExpandPara[4,5]
			{
				valx *= 1000;	// unit: 1000rmp -->rmp	
				intDataToExpand(&m_Para.ExpandPara[4],valx); // rmp/分 ExpandPara[4,5] 扩展到 原参数
			}
			else // 还原, 1000rpm --> 1000rpm
			{
				m_Para.ExpandPara[77+parano] = valx;	// 1000rmp-->1000rmp 还原  ExpandPara[78],[79],[80]
			}
			break;
		case 15: // 1, 200rpm , 还原  EOT,DRT,PRT,SRPT1速度 , PRT,SPRT,EOT 刀具号相同
		{
			switch(parano)
			{
				case 0:		// PRT,SPRT, EOT [191] 刀速度
					m_Para.ExpandPara[191] = valx;	// 10rmp-->UnitChangeAnglePPs:200rmp
					break;
				case 1:
					m_Para.ExpandPara[196] = valx; //DRT, 速度 ExapandPara[196], unit:200rmp
					break;
				case 2:
					m_Para.ExpandPara[122] = valx; 	// unit: 圈/s  200rmp
					break;
				case 3:
					m_Para.ExpandPara[47] = valx; // GLK EOT , unit:11.7rmp
					break;
				default:
					break;
			}
			break;
		}
		case 16:// 2,  unit:0.05mm	//  刀座 对刀 高度 补偿
			m_Para.ExpandPara[192+parano] = valx;	// unit:0.05mm
			break;
		default:
			break;
	}
}


//----- 将 hpgl 文件中的参数设置到 HpglPara 中 -----
extern CutterParaInfo m_Para;	//m_CurrentPara,m_CurrentPara1;
extern int GetMainSocketbySpx(int  SPx,int *SubIndex);
//int SetHpglPara(int no,int sp,int value) // 速度时, value unit:10rpm, value==0 表示还原,  设置 临时 hpgl 参数用
//{
//	U16 oldval;
//	int parano;			// 对应的参数号 --- 与刀具 相关
//	int index,subindex;
//	int BladeNum;		// 刀具号
//	int nRet = 0;
//	int socketx = GetManualSocketbySpx(sp); // 取 人 工 刀座 号,  返回 刀座序号  取对应的 主 刀座号 及 子 号
//	if(socketx >= PENSOCKETNO)	 return nRet;		// 4  笔,红光,摄像头 返回 失败
//	if(socketx < 0)	return nRet;					// <0 则出错
//	if(no >= HPGLPARACNT)	return nRet;	// 超出 已定义 参数
//
//
//	//------ 保存 save hpgl para --------
//	nRet = true;
//	index =  ManualSocketToBladeIndex(socketx);  // 刀具序号
//	BladeNum = m_Para.DesignPara.Blade_Info[index].BladeNum;	// 刀具号
//	if(no < 14)	// 单一 参数保存
//	{
//		if(value != 0)	// 设置
//		{
//			HpglPara[socketx][no].ParaValue = value;	// 设值
//			HpglPara[socketx][no].bChange = 1;
//		}
//		else // 还原
//		{
//			HpglPara[socketx][no].ParaValue = value;	// 设值
//			HpglPara[socketx][no].bChange = 0;
//		}
//		if(value != 0)	return nRet; // 不需还原 则返回 真
//	}
//
//	//----- 还原 具体 参数项 , 1--13, >13 的 no 经 switch 跳过 , <=13 的表示需还原  ---------
//	socketx = GetMainSocketbySpx(sp,&subindex); // 取 主 刀座 号,
//	switch(no)  // 临时参数序号
//	{
//		case 0:	// 抬刀角
//			m_Para.DesignPara.Blade_Info[index].UpAngle =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 1:	// 落刀过切量
//			m_Para.DesignPara.Blade_Info[index].DownSet =  HpglPara[socketx][no].ParaValueOld;// 还原
//		break;
//		case 2: // 抬刀过切量
//			m_Para.DesignPara.Blade_Info[index].UpSet =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 3:	// 落刀速度
//			m_Para.DesignPara.Blade_Info[index].PenDown_vel =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 4:	// 抬刀速度
//			m_Para.DesignPara.Blade_Info[index].PenUp_vel =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 5:	// 落刀加速度
//			m_Para.DesignPara.Blade_Info[index].PenDownAcc =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 6:	// 落刀前等待时间
//			m_Para.DesignPara.Blade_Info[index].BeforeDownTime =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 7:	// 抬刀前等待时间
//			m_Para.DesignPara.Blade_Info[index].BeforeUpTime =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 8: // 落刀后等待时间
//			m_Para.DesignPara.Blade_Info[index].AfterDownTime =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 9: // 抬刀后等待时间
//			m_Para.DesignPara.Blade_Info[index].AfterUpTime =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 10: // 前锋距转心距离
//			m_Para.DesignPara.Blade_Info[index].Pre_cut =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 11: // 后锋距转心距离
//			m_Para.DesignPara.Blade_Info[index].Post_cut =  HpglPara[socketx][no].ParaValueOld;// 还原
//			break;
//		case 12: // 斜切刀角度
//			if(BladeNum == XIEDAO)	// 斜刀 的 斜面角
//			{
//				m_Para.ExpandPara[(25+socketx)] =   HpglPara[socketx][no].ParaValueOld;// 还原
//			}
//			else nRet = 0; 	// 非斜刀 , 不需处理
//			break;
//		case 13: // 旋转圈数
//			if(BladeNum == RUSH)	// 被动轮刀
//			{
//				m_Para.ExpandPara[6] =   HpglPara[socketx][no].ParaValueOld;// 还原
//			}
//			break;
//
//	//------ 第 2 部分, 针对 扩展参数,  最多 4 个 14,15,16.  同时保存 4 个参数-----
//		case 14: // 铣刀旋转速度
//		{
//			//--------- 是 否 需要 处理 判断 ---------
//			parano = GetRovelParaNo(BladeNum);	// 根据刀具号 取 旋转 速度 功能号
//
//			if(parano == 5)	// 不需处理
//			{
//				nRet = 0;
//				return nRet;
//			}
//			//---- 处理参数, 压缩到 HpglPara_B 参数中  ----------------------
//			oldval = SaveValHpglPara_B(socketx,no-14,value/100); // 铣刀 速度 , value unit:10rpm-->1000rpm 保存 新值 并 返回 旧参数值, 并设置标志
//
//			//---- 还原 具体 参数 值 -------------
//			if(value == 0)
//				SetValueToPara(no,parano,oldval,1);	// 还原
//
//			break;
//		}
//		case 15: // EOT,DRT,PRT,SRPT1速度 , PRT,SPRT,EOT 刀具号相同
//		{
//			if(BladeNum == EOTBLADE)   // PRT,SPRT, EOT [191] 刀速度 ExapandPara[191]
//			{
//				if(MachineModel == GLK_MACHINE) 			parano = 3;		/* GLK EOT, [47] */
//				else										parano = 0;
//			}
//			else if(BladeNum == DRTBLADE)					parano = 1;		// DRT, 速度 ExapandPara[196]
//			else if(BladeNum == PT3_1 || BladeNum == PT3_2) parano = 2;		// PT3 旋转速度 [122]
//			else	// 不
//			{
//				nRet = 0;
//				return nRet;
//			}
//			//---- 处理参数 , 压缩到 HpglPara_B 参数中 ----------------------
//			oldval = SaveValHpglPara_B(socketx,no-14,value); // 振动 刀速度, value 与参数单位相同.  保存 新值 并 返回 旧参数值, 并设置标志
//
//			//---- 还原 具体 参数 值 -------------
//			if(value == 0)
//				SetValueToPara(no,parano,oldval,1);	// 还原
//			break;
//		}
//		case 16: // 对刀 材料 补偿
//		{
//			parano = socketx;
//			//---- 处理参数 , 压缩到 HpglPara_B 参数中 ----------------------
//			oldval = SaveValHpglPara_B(socketx,no-14,value); //value unit:0.05mm 保存 新值 并 返回 旧参数值, 并设置标志
//
//			//---- 还原 具体 参数 值 -------------
//			if(value == 0)
//				SetValueToPara(no,parano,oldval,1);	// 还原 oldval 到 参数
//			break;
//		}
//		default:
//		   nRet = 0;
//		break;
//	}
//	return nRet;
//}

////////////////////////////////////////////////////////////////
//HPGL文件取命令与座标函数,并判断是裰馗�,具有以下功能
		//1. 境嗤�
		//2. 线则计算sina,cosa,s;
		//3.弧则计算圆心,m,n,p,q;
		//4.PR与其它已知指令则直接返回,未知噶畋簧境�
		//5.命令与座标全放入lPos中
		//6.只返回 F_SINGLECOMMAND---不带座标 ,ENDCODE--文件尾,F_MUTIPLCOMMAND--带座标等3个命令
		//7.设定是脉冲还是hpgl单位需在Hpgl文件最前设定,加入PR指令为pulse,否则为单位！文件中间忽略PR.
		//8.当为PulseUnit时,取出的数据不需要乘步长因子

//F_DT未使用
HpglLine F_PFPos;	// 刀眼座标
/////////////////////////////////////////////////////////////////
//F32 HpglCoffsetAngle = 0.0;  // 来自 HPGL 的 偏转角
unsigned int EnCodeHPGL_MC_ReadHPGL(HpglLine *lPos)
{
	unsigned int aRet;
	//int bPF = 0;

	HpglLine LinePos1 = *lPos;
	LinePos1.angle = 0;	// 圆心角清0
	LinePos1.funpara = 0; // 功能清 0

	do{
	//--------取文件指令------------------------
		if(LinePos1.nCommandID==ENDCODE)	return ENDCODE;	//已结束则直接返回
		aRet=GetHpglLine(&LinePos1);		// 取命令与座标


	//--------过滤----长度 值 -----------------------------------------------------
		switch(aRet)
		{
		case ENDCODE:	//文件尾
			lPos->nCommandID = LinePos1.nCommandID; //只保存命令,不计算座标
			return ENDCODE;	// 是 结 尾 则 直 接 返 回

		//-----------------------带座标命令--------------------------------
		case F_MUTIPLCOMMAND: //带座标命令
		case F_SINGLECOMMAND: //不带座标命令
			switch(LinePos1.nCommandID)  //pa命令炎猵u或pd命令
			{
			case F_PU:  // 跳转
				ChgUnitEnable = 0;      //禁止改变单位
				if(CUT2DPOSEQU(LinePos1,0))	{  break;	} //同一点,则忽略。 不重新调  ,使用上次的
				else {  LinePreDeal(&LinePos1);	}//预处理(计算长度)
				*lPos=LinePos1;			//送出
				return F_MUTIPLCOMMAND;

			case F_CI: //圆
				ChgUnitEnable = 0;    //禁止改变单位
				if(fabs(LinePos1.r) <= MinDistance) {
					LinePos1 = *lPos;  //恢复座标 , 不恢复会出错
					break;
				}
				*lPos=LinePos1;			//送出
				return F_MUTIPLCOMMAND;

			case F_AA:	//圆弧
				ChgUnitEnable = 0;    //禁止改变单位
				aRet = ARCCUT2DPOSEQU(&LinePos1);  //圆弧处理 , 将 TUDU 转换为 angle
				switch(aRet)
				{
					case ISLINEPOINT:			//是线段
						LinePos1.nCommandID = F_PD;	//修改 类型
						*lPos=LinePos1;			//送出
						return F_MUTIPLCOMMAND;
					case DEFERENTPOINT:		//圆弧段 defferentpoint
						*lPos=LinePos1;			//送出
						return F_MUTIPLCOMMAND;
					case SAMEPOINT:	// 同一点
						LinePos1 = *lPos;  //恢复座标 , 不恢复会出错
						break;
					default:		//不存在
						break;
				}
				break;

			case F_PH: // 恢复座标 、 x--位置、y--功率
				//----------- 修改 为 新座标 ---------------
				LinePos1.laserPwr = LinePos1.centery;  // Y --- 功率
				if(bScanx) {  // x 不变
					LinePos1.Pos.LyPos = LinePos1.centerx; // 位置
				}else { // y 不变
					LinePos1.Pos.LxPos = LinePos1.centerx; // 位置
				}
				// ;break; 绝对 不能有
			case F_PD:
				ChgUnitEnable = 0;      //禁止改变单位
				if(CUT2DPOSEQU(LinePos1,0))	{  break;	} //同一点,则忽略。 不重新调  ,使用上次的
				else {  LinePreDeal(&LinePos1);	}//预处理(计算长度)

				if(CUT2DPOSEQU(LinePos1,MinDistance)) //range 座标相同,范围 ,需恢复座标
				{
					if(LinePos1.nCommandID == F_PH) { // ph
						if(m_bComma || IsNextF_PH() ) // 还有线点 ，太近则忽略 该点
						{
							LinePos1 = *lPos;  //恢复座标 , 不恢复会出错
							break;
						}
					}else{ // pd
						if(m_bComma || IsNextF_PD() ) // 还有线点 ，太近则忽略 该点
						{
							LinePos1 = *lPos;  //恢复座标 , 不恢复会出错
							break;
						}
					}
				}
				*lPos=LinePos1;			//送出
				return F_MUTIPLCOMMAND;

			case F_SCA:		//改变单位,精度
			case F_IP:
				*lPos = LinePos1;			//需要送出--但单位已改变,只能用命令
				return F_SINGLECOMMAND;

			case F_PL: // 样 片 序 号 , 只 传 递不 解 析
			{
//				Hpgl_PLX = LinePos1.centerx;	//前面已 保 存 座 标
//				Hpgl_PLY = LinePos1.centery;
				LinePos1.Pos = (*lPos).Pos;	//  恢复座标 , 不恢复会出错
				*lPos=LinePos1;			// 送 出
				return F_SINGLECOMMAND; // PC 同步 等待 指令
			}

			case F_IN: //参数初始化(由调用程序计算相应的Filefactor
			//直接取用
				*lPos=LinePos1;			//送出
				return F_SINGLECOMMAND;
			case F_LG: // 启动内置逻辑分析仪, 进行数据捕捉
				*lPos=LinePos1;			//送出
				return F_SINGLECOMMAND; //
			case F_LI: // 激光条件出光延迟
			{
				//if(IsNextF_PD())  // 下一指令 是 PD 则转换为 线条属性， 运动时开光
				{
					U32 fun = LinePos1.centerx; // 功能
					fun /= 10; // units: us-->10us
					LinePos1 = *lPos;  //恢复座标 , 不恢复会出错，centerx,centery 还原
					LinePos1.funpara = ((fun&0x1FFF) | (1L<<13)); // bit15,14,13 功能码：1---出光 延迟， bit12~0 值。
					break;
				}
			}
			case F_LF: //激光关光延迟 1
			{
				if(LinePos1.nCommandID == F_LF) { // 关激光
					if(IsNextF_PD())  // 下一指令 是 PD 则转换为 线条属性， 运动时关光
					{
						U32 fun = LinePos1.centerx; // 功能
						fun /= 10; // units: us-->10us
						LinePos1 = *lPos;  //恢复座标 , 不恢复会出错，centerx,centery 还原
						LinePos1.funpara = ((fun&0x1FFF) | (2L<<13)); // bit15,14,13 功能码：2---关光 延迟， bit12~0 值。
						break;
					}
				}
			}
			*lPos=LinePos1;			//送出
			return F_SINGLECOMMAND;

			case F_PO: break;	//前面已处理
			case F_TS: break;
			case F_PS:	// 打标签, 在全局变量中，不需要再送
				// *lPos=LinePos1;			//送出
				return F_SINGLECOMMAND; //
			case F_WF: // 等待触发，无数据
			case F_WH: // 等待硬件触发，无数据
			case F_PW: // 功率、频率 2
			case F_PY: // 转角延迟时间 1
			case F_SCX:	// 扫描终点坐标 1
			case F_SCY: // 1
			case F_MK: //标刻延迟 1
			case F_VSA: //最大速度设置 1
			case F_VSB: //限速行千分比
			case F_VSC: //空走速度
			case F_JM: //跳转延迟 1
			case F_KT: //保持时间 1
			case F_LS: //激光出光延迟 1
			case F_LM: //激光模式设定 1
			case F_WD: //触发长度值 2
			case F_PR:	//功率梯度，4 字
			case F_VR: 	//速度梯度，4
			case F_WSF: // 文件循环 起始点， 带循环次数
			case F_WSH: // 文件循环终止点，有触发方式及距离长度 值
			case ENDCODE:
				*lPos=LinePos1;			//送出
				return F_SINGLECOMMAND;

			default:
				break;
			}
			break;
		//-----------其它----------------------------------------
		case F_UNKNOW:  //UNKNOW 命令及FORMATERR
			break;
		default:		//UNKNOW 命令
			break;
		}
		
	}while(1);
}

//////////////////////////////////////////////////////////////////
//读命令座标 ,返回真时,pos值为新座标值
//return F_FAILURE when file is the end
//Only return F_FAILURE,F_FORMATERR,F_NOCOOR,F_SUCCESS four datas;
// 只有返回F_SUCCESS时,才会跟据逗号来设定m_bComma标志,否则m_bComma = 0;
//////////////////////////////////////////////////////////////////
BOOL GetCoordinate_Double(I32 *plx,I32 *ply)
{
	char cCode;
	I32 lX,lY;
	BOOL bPositive;

	m_bComma=0;				//清逗号结尾标志
	//LastCommand=CommandID;	//保存命令
	//忽略空格
	if(!GetChar(&cCode))			return F_FAILURE;		//读一个
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据
	}
	//读符号
	if((cCode==';'))  //分号则返回无座标
	{
		return F_NOCOOR;	//return no coordinate //F_FORMATERR; 
	}		
	//读符号值
	bPositive=TRUE;
	if(cCode=='-')
	{
		bPositive=false;
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
	}
	else if(cCode=='+')
	{		
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
	}		
	else if(!((cCode<='9')&&(cCode>='0')))  //非数据
	{
		return F_FORMATERR;  //返回格式错误
	}

	lX=0;
	while(1)
	{
		if((cCode<='9')&&(cCode>='0'))
		{
			lX=lX*10+cCode-'0';
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else if((cCode==0x0a)||(cCode==0x0d))	
		{
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else
		{
			break;
		}		
	}
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据
	}
	//忽孕∈�
	if(cCode=='.')
	{
		do{
			if(!GetChar(&cCode))			return F_FAILURE;	//读一个数据
		}while((cCode<='9')&&(cCode>='0'));		
	}	
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据
	}
	//读分隔符’，‘
	if(cCode!=',')		return F_NOCOOR;			//return no coordinate //	return F_FORMATERR;  //format error

	if(!bPositive)		lX=-lX;		//加入负号

	//////////////////////
	//读Y坐标	BEGIN HERE
	//////////////////////
	//忽略空格
	if(!GetChar(&cCode))				return F_FAILURE;		//读一个数据
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据
	}
	//读符号
	bPositive=TRUE;
	if(cCode=='-')
	{
		bPositive=FALSE;
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
	}
	else if(cCode=='+')
	{
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个数�
	}		
	//读Y坐标值
	lY=0;
	while(1)
	{
		if((cCode<='9')&&(cCode>='0'))
		{
			lY=lY*10+cCode-'0';
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else if((cCode==0x0a)||(cCode==0x0d))	
		{
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else
		{
			break;
		}
	}
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		break;		//读一个数据 ,未取成功则返回结束符
	}
	//忽略小数
	if(cCode=='.')
	{
		do{
			if(!GetChar(&cCode))		break;		//读一个数
		}while((cCode<='9')&&(cCode>='0'));		
	}
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		break;		//读一个数据 ,未取成功则返回结束符
	}

	//读分隔符';'与逗号为下次准备(可以连读
	//if((cCode!=';')&&(cCode!=0x0a)&&(cCode!=0x0d))
	//{
	  if(cCode==',')    m_bComma=1;
	  else				m_bComma=0;
	//}
	//else				m_bComma=0;	

	if(!bPositive)		lY=-lY;	

	*plx = lX;
	*ply = lY;
	return			F_SUCCESS;			// 返 回
}	


BOOL GetCoordinate_single(long *px) // MC_HPGL_SingleData(long *px)
{
	char cCode;
	I32 lvalue;
	BOOL bPositive;

	m_bComma=0;
	//忽略空格
	if(!GetChar(&cCode))				return F_FAILURE;		//读
	//忽略崭�
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据 ,未取成功则返回结束符
	}
	//读符号
	if((cCode==';') )  //分号 则祷匚拮�
	{
		return F_NOCOOR;	//return no coordinate //F_FORMATERR; 
	}		
	bPositive=TRUE;
	if(cCode=='-')
	{
		bPositive=FALSE;
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个数
	}
	else if(cCode=='+')
	{
		if(!GetChar(&cCode))			return F_FAILURE;		//读一个�
	}	
	//取数
	lvalue=0;
	while(1)
	{
		if((cCode<='9')&&(cCode>='0'))
		{
			lvalue=lvalue*10+cCode-'0';
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else if((cCode==0x0a)||(cCode==0x0d))	// 忽略回车,换行
		{
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else	// 其它 值 则直接 退出 循环
		{
			break;
		}
	}
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略 空格 回车,换行
	{
		if(!GetChar(&cCode))		break;		//读一个数据 ,未取成功则返回结束符
	}
	//忽略小数
	if(cCode=='.')
	{
		do{
			if(!GetChar(&cCode))		break;		//读一个数据
		}while((cCode<='9')&&(cCode>='0'));		
	}

	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		break;		//读一个数据 ,未取成功则返回结束符
	}

	if(!bPositive)		lvalue=-lvalue;	

	m_bComma=0;
	*px = lvalue;

	return F_SUCCESS;
}
// GetCoordinate
int GetCoordinate(int cnt,Cutter4DPos *pos )
{
	int nRet = F_SUCCESS;
	//I32 *px = (I32 *)pos;

	switch(cnt)
	{
	case 0: return F_SUCCESS;
	case 1:
		nRet = GetCoordinate_single(&pos->X);
		break;
	case 2:
		nRet = GetCoordinate_Double(&pos->X,&pos->Y);
		break;
	case 3:
		nRet = GetCoordinate_Double(&pos->X,&pos->Y);
		if(nRet == F_SUCCESS) 	nRet = GetCoordinate_single(&pos->Z);
		break;
	case 4:
	default:
		nRet = GetCoordinate_Double(&pos->X,&pos->Y);
		if(nRet == F_SUCCESS) 	nRet = GetCoordinate_Double(&pos->Z,&pos->U);
		break;
	}
	return nRet;
}



//add by wuyj 2011.10.3
//取突度
int MC_HPGL_Arc_TuDu(I32 *TuDu)
{
	char cCode;
	I32 lX;
	BOOL bPositive;

	*TuDu = 0;
	m_bComma=0;				//清逗号结尾标志
	//忽略空格
	if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据 ,未取成功则返回结束符
	}
	//读符号
	if((cCode==';'))
	{		
		return TRUE;		//遇到PU；则修改上次值并返回
	}		
	//读符号值
	bPositive=TRUE;
	if(cCode=='-')
	{
		bPositive=false;
		if(!GetChar(&cCode))			return F_FAILURE;		//烈桓鍪�
	}
	else if(cCode=='+')
	{		
		if(!GetChar(&cCode))			return F_FAILURE;		//读
	}		

	lX=0;
	while(1)
	{
		if((cCode<='9')&&(cCode>='0'))
		{
			lX=lX*10+cCode-'0';
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else if((cCode==0x0a)||(cCode==0x0d))	
		{
			if(!GetChar(&cCode))			return F_FAILURE;		//读一个数据
		}
		else
		{
			break;
		}		
	}
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //忽略回车,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据 ,未取成功则返回结束符
	}
	//忽略小 数点
	if(cCode=='.')
	{
		do{
			if(!GetChar(&cCode))			return F_FAILURE;	//读一个数据
		}while((cCode<='9')&&(cCode>='0'));		
	}	
	//忽略空格
	while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)	 //雎曰爻�,换行
	{
		if(!GetChar(&cCode))		return F_FAILURE;		//读一个数据 ,未取成功祷亟崾�
	}

	if(!bPositive)		lX=-lX;		//加入负号

	*TuDu = lX;
	//读分隔符';'与逗号为下次准备(可以连读
	if(cCode==',')    m_bComma=1;
	else			  m_bComma=0;

	return TRUE;

}


//结束解码
BOOL EndEnCode()
{
//	m_pStrEnd=m_pStrHead=0;
	LastCharater=0;
	LastCommand=F_PU;
	m_bComma=0;		 //逗号标志
	return TRUE;
}

//----------------The End -------------------------
//----------------The End -------------------------
//----------------The End -------------------------
//----------------The End -------------------------
//----------------The End -------------------------
//----------------The End -------------------------
