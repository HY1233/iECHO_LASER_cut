#ifndef TYPE_DEF
  #define TYPE_DEF

#include "..\BOOL.H"
#include "ErrorCode.h"
#include "..\include\cutter.h"

#include  <cpu.h>


//-------------------
#define LASERACC  2000000L

//---------------
#define KDZ_CONST 1.0F//GLK,GLSA,GLSC=1.0, 其它= 3.0f // 4.0f  // Z 随动 比
#define MUTI 1
#define NOMUTI 0
#define COMPATIBLE 0	// 兼容方式 
//-----------------
#define CANa                        1	//CANa, CAN1
#define CANb						0
//---------------------------------------
#define ARCMOVE 	0
#define LINEMOVE	1
#define GLSC_MODAO 	0
//--------------------------
#define FILEUZ 		0x11
#define NOFILEUZ 	0
#define NOSETACC	1
#define SETACC		0

//------ 485 电机序号 -------------
// 电机 bit 位定义， 485 总线使用
#define X1M 0
#define XM  1
#define YM	2
#define Z1M 3
#define U1M 4
#define Z2M 5
#define U2M 6
#define Z3M 7
#define U3M 8
#define ZDM 9	// 裁刀 GLK 振动电机
#define GCM 0x0A // 过窗 GLK电机, 或 送料辅助电机 

//--------------------------------
#define PLCPEN (m_Para.ExpandPara[198] & 0x08)	//bit3 =1 , PLC 控制需设为 电平模式 
#define ENPLCPEN ( PLCPEN && IS485COMMOD)

//---------------------------------
#define max(A,B) (A>B) ? A:B
#define min(A,B) (A<B) ? A:B 
#define max3(A,B,C) ((max(A,B)) > C) ? (max(A,B)):C
#define min3(A,B,C) ((min(A,B)) < C) ? (min(A,B)):C

//-----------振镜 XY 补偿参数 -----------
typedef struct _GalvoComp_XY{
	int xcomp;
	int ycomp;
}GalvoCompXY;
//--------------------------------------
#define MAXMANUALBLAECNT 12  // 12 刀座 
#define pcstrSIZE 4
//#define _5mmpls			833	// 5mm 脉冲数 
#define  ZEROPosition    512	//零位标志
//#define _15cmpls  (150/Precision) // 17000			// 10cm 脉冲数 0.006mm
#define MUTEXON  0   /// 0 表示互斥, 断开即互斥 
#define MUTEXCHECKTIME 500	// 互斥信号 检测时间 
#define bMutexReady	(MutexOut1_sendCount > MUTEXCHECKTIME)
#define _15CM		120.0F	//140.0F  // 12CM

#define  SCICRXBUFSIZE 300 // scic 用  注:必需>32 <512否则出错
#define  SCICRXMAINBUFSIZE 120 // scic 主程序取命令 用  注:必需>32 <512否则出错
#define  SCICTXBUFSIZE 300   //发送缓存

#ifdef _DEBUG
	#define HPGLDATASIZE	0x10000
#else
	#define HPGLDATASIZE	((unsigned long)(0x04F000-10))
#endif
//#define	 QSCIARXBUFSIZE 4000
#define  SCIARXBUFSIZE 	6100	//2600	//2500	// 515	//SCIA 接 收 一 帧 数 据 的 的最大长度 300    //(504 * 1)//504  //512
#define  EndAdd1  do{	End1No++;  if(End1No  >= SCICRXBUFSIZE)  End1No=0;  }while(0)
#define  HeadAdd1 do{	Head1No++; if(Head1No >= SCICRXBUFSIZE) Head1No=0; }while(0)

//----- 485 高度巡航 通信 帧 长度 ------------
#define HIGHMAPFORMBYTESIZE 		240
#define HIGHMAPFORMWORDSIZE 		120
#define HIGHMAPBOARDFORMNO			61	// 框架 帧 序号
#define HIGHMAPBLOCKSIZE			62	// 总帧数，含 框架帧， 数据帧 只有  61 帧
#define HIGHMAPPCFORMSIZE 			30	// 由 30 words 表示 60 bytes	// PC 一帧发 60 个字符
#define HIGHMAPBOARDFORMNO_PC		244 // PC 框架帧 序号 61*4 = 244。 即 序号 ==244 时 为框
#define HIGHMAPBLOCKSIZE_PC			244 // PC 框架帧 序号 61*4 = 244。 即 序号 ==244 时 为框

//--------------------
#define SWEEPBLADE 1
#define NORMALMAOSHUA 0
#define DUDAOMAOSHUA 2


//-----------------显示------------------
#define SERIAL_C 1
#define SERIAL_B 2
#define SERIAL_A 3
#define SERIAL_BandC 4
#define CRCENABLE 1
//----------------------------------------
#define ROW1  1
#define ROW2  2
#define ROW3  3
#define ROW4  4
//----------------------------------------
#define SHADOW 1
#define NOSHADOW 0
//----------------------------
#define UINTSPPS 1

//---------------------------
#define HEAD1	1
#define HEAD2	2
#define HEAD3	3
#define HEAD4	4
#define ALLHEAD1234	10
//--- BKM3 联动编号 --------
#define upSelHEAD1_ESC_LIANDONG 1   //抬刀 后 选 托 板 1 并 取 消 联 动 
#define upSelHEAD2_ESC_LIANDONG 2	//抬刀 后 选 托 板 2 并 取 消 联 动 
//#define upSelHEAD3_ESC_LIANDONG 3  	//抬刀 后 选 托 板 3 并 取 消 联 动 
//#define upSelHEAD4_ESC_LIANDONG 4  	//抬刀 后 选 托 板 4 并 取 消 联 动 
#define upPEN_LIANDONG		  	5    //抬刀 后 联 动
#define SelHEAD1_ESC_LIANDONG 	6  	 // 选 托 板 1 并 取 消 联 动 
#define SelHEAD2_ESC_LIANDONG 	7	 // 选 托 板 2 并 取 消 联 动 
//#define SelHEAD3_ESC_LIANDONG  	8  	 // 选 托 板 3 并 取 消 联 动 
//#define SelHEAD4_ESC_LIANDONG  	9	 // 选 托 板 4 并 取 消 联 动 
#define LIANDONG			  	10   // 联 动 
#define		upSelHEAD1_LIANDONG  11 //upPen,select head1, liandong
#define		upSelHEAD2_LIANDONG  12 //upPen,select head2, liandong
//#define		upSelHEAD3_LIANDONG  13 //upPen,select head3, liandong
//#define		upSelHEAD4_LIANDONG  14 //upPen,select head4, liandong
#define		SelHEAD1_LIANDONG  	15 	//select head1, liandong
#define		SelHEAD2_LIANDONG  	16 	//select head1, liandong
//#define		SelHEAD3_LIANDONG  	17 	//select head1, liandong
//#define		SelHEAD4_LIANDONG  	18 	//select head1, liandong
#define		SelHEAD1  19 			//select head1
#define		SelHEAD2  20 			//select head1
//#define		SelHEAD3  21			//select head1
//#define		SelHEAD4  22 			//select head1
#define 	ESC_LIANDONG 23			// Cancel Liandong 
//----------------------------
#define HPGLPARACNT 	17	// 刀具 14 个 HPGL 文件参数 
#define HPGLPARACNT_B	3	// 其它 3  个 HGPL 
#define HPGLBLADECNT 6	// 最多 6 把 刀. 临时参数刀具数 
#define SAVEDEFAULTPARA 1

//-------- 485 通信 ---------
#define IS485COMMOD	(m_Para.ExpandPara[200]&0x0F)
#define ISSV485CMD	(m_Para.ExpandPara[201]&0x01) // bit0, 伺服 485 通信 
#define ENABLEXY485	(m_Para.ExpandPara[201]&0x02) // bit1, X,Y 伺服 485 通信 

//---------------------
#define PENUP 	0
#define PENDOWN 1
//--------------- BKM 3 使 用 --------------
#define GLT_MACHINE				(SpecialPara.Machine_model == GLK_MACHINE && (GLT))
#define BKM3_MACHINE  			(SpecialPara.Machine_model == BKM_MACHINE && (BKM3)) 
#define TK3S_MACHINE  			(SpecialPara.Machine_model == TK_MACHINE && (TK3S)) 
#define SHOW_MESSAGE(A)			ShowMessageA(A)
//#define IFBKM3_SHOW_MESSAGE_BREAK(A) 	if(BKM3_MACHINE)	{SHOW_MESSAGE(A);break;}

//-----------------------------
//曲线速度计算
//单位: 脉冲, hz
#define CURVEHEAD 	1
#define CURVEEND	0

#define ORGDIRECT 	1
#define TAILDIRECT 	0

#define PENDOWNVEL  0
#define PENUPVEL 1
//--------------------------
#define SETMATERIAL 	1
#define RESUMEMATERIAL 	0

//-----------------------
#define _MMUNITS  1  // 单位 mm
#define _PPSUNITS 0	 // 单位 pps
#define _FILEUNITS 2 // 文件单位 


//------------------------
//#define bCurvePath  MotionVarBlock.bCurve  		// 曲 线 运 动 
//#define linebbixy	MotionVarBlock.bbixy		//  线 运 动 比  xy / xyz
//#define bCurvebbixyVerify MotionVarBlock.bbixy_b		// 曲 线 运 动 比 有 效 

//-----脉冲、编码器之比值----------------
//#define XAXISFACTOR			(5915.0f/5904.0f)
//#define YAXISFACTOR			(1.0f)
#define ZAXISFACTOR			(2.0f)	//(3.6f)
//#define UAXISFACTOR			(20.0f/3.0f)
#define ISROTATEENCODER  	0
#define ISHIGHENCODER 		1
#define MINGRADESPEED 		2000.0  //S加速的最小加速等级值
//#define MINDEFERENTSPEED	300.0	// 
#define MAXUPDOWNCOMSIZE 	30	// 最 大 过 切 量 3 cm

//--------------------------------
#define DISPLAYCONTENTSLEN 18	//显示内容长度 
#define DISPLAYSTACKLEN		3	//显示堆栈长度 

//---------- 出 错 类 别 --- 暂 停 显 示 用 -------
#define BARRIERTYPE		1	// 撞 停 或 有 障 碍 物  
#define VIBRATIONTYPE	2	// 振 动 刀 故 障 
#define MILLINGTYPE		3	// 铣 刀 故 障  
#define GLKKITYPE		4   // 传 感 器 输 入 断 线  
#define VACPRESSURETYPE 5   // 气 压 太 低 
//#define PLOTSTOPTYPE	6   // 喷墨停止
#define EOTBLADEBREAK	7	// 刀方向严重不正确, 可能断刀 
#define DRILL1ALARM		8	// 钻孔1警报 
#define DRILL2ALARM		9	// 钻孔1警报 
#define MUTEXPAUSE		10  // 互斥信号暂停 


//-----------自定义时使用------------------------
#define MANUALCTR 	1	//手动
#define STOPCTR 	3	//停止
#define AUTOCTR		2	//自动
#define YLINE 		0	//
#define XLINE		1
//-----------------------------------
#define MAXLONG 0x7fff 
#define MAXKEYSIZE 3 //最大键值数 
#define DATAMAXKEYSIZE 2	// 3	//最大HPGL数据缓存区 
//--------------------------------------------
#define NEEDCBOARDFUNC 	 	1
#define NEEDMILLINGSPEED 	1
#define UNNEEDCBOARDFUNC 	0
#define UNNEEDMILLINGSPEED  0

#define DECFORMAT	10
#define HEXFORMAT	16
#define ISLINEPAUSE 0
#define ISARCPAUSE  1
#define MINABSX -20.0	//-20mm  //最小座标 
#define MINABSY -10.0	// -10mm  // 最小座标 

//////////////////////////////////////////////////////

#define bEnBarrier 				ctrbit[0] //障 碍 物 检 测 开 关 
#define bEnAutoHighFun			ctrbit[1]	//自动对刀功能 
#define DisplayModel 			ctrbit[2] //手柄显示24/16选择, 0--24,1--16
#define bEnQiYuAdjust			ctrbit[3]	//气域调整 
#define bEnMilling				ctrbit[4] //铣刀
#define bEnQiFaAdjust			ctrbit[5]	//气阀 调整
#define bEnVibrationAlarmCheck	ctrbit[6]	//振动刀报警 检测
#define bEnMillingAlarmCheck 	ctrbit[7]	//铣刀报警 检测
#define bNoCBoard				ctrbit[8]	//有无C 板 , 控制 C 板所有功能 无效 
#define bEnCBoardComm 	(!bNoCBoard)	// && (bEnMilling || bEnQiYuAdjust || bEnQiFaAdjust))	//C 板 气域,铣刀,气阀(区域控制) 报警检测 
#define bEnXalarm				ctrbit[9]
#define bEnYalarm				ctrbit[10]
#define bEnRotatealarm			ctrbit[11]	//Z , 旋转轴
#define bEnHighalarm			ctrbit[12]	//U , 高度轴 
#define IsSKRotateFindHome		ctrbit[13]	//SK 方式旋转复位			
#define bXHighLevel				ctrbit[14]	//X 高电平
#define bYHighLevel				ctrbit[15]	//Y 高电平
#define bEnFpgaSny				ctrbit[16]	//Fpga 同步允许
#define bDisplayManualName		ctrbit[17]  //1/0: 是/否 显示自定义名称 (针对已有型号)
#define bDisableHeadCheck		ctrbit[18]  //不需检测机 
#define bPenPWM					ctrbit[19]	// PEN 升 级 为 PWM 电磁控制
#define bEnki_Function			ctrbit[20]	// 允 许 刀 智 能 

#define bResetDisable			ctrbit[21]	// 复 位 禁 止 (由外部键启动复位) 
#define bEmgAlarmReset			ctrbit[22]	// 复位时由外部键控制启动允许/禁止 (影响复位,Glk由使能键,其它为"确定"键)
#define bEnVacCheck				ctrbit[23]	//  正 气 压 检 测   允 许 / 禁 止 (影响上电复位,切割) 0x26 命令才可使用
#define bEnCheckShiNeng			ctrbit[24]	// 切 割 前 检 测 使 能 状 态 位 
//#define bSelBK3					ctrbit[25]	// 1---BK3转换板, 0---以前转换板。BK3以XIN10为SDO, old 以 XIN9 为 SDO;  版本(V2.1.02-********)才有效,*表示无关
#define IsMotorTransMaterials	ctrbit[26]  // 以电机w轴走料 0--拉动走料, 1---电机主动走料(台达双机头时该设置无效)
#define bEnWMotorAlarm			ctrbit[27]	// 允 许 过 窗 报 警 允 许 / 禁 止 (电机走料有效,台达双机头时该设置无效)
#define bEnPenUpDownCheck		ctrbit[28]  // 刀0 抬 落 刀 到 位 检 测 标 志  
//#define bEnCANcommunication		ctrbit[29]	// 允 许 CAN 通 信  
#define DisX2AxisReset			ctrbit[30]	// 禁止X2轴复位(SC,SCT有效), 1---禁止, 0---允许
//#define MutiCutModel			ctrbit[31]	//(未用) 以多裁方式? 1---允许, 0---禁止 (GLK无作用)
//#define bSoftChangeHead			ctrbit[32]	//(未完成) 软件方式切换机头,   1---允许, 0---禁止 ,以BK3转换板为基础 , 为兼容旧板而设


//#define bUnNeededData			m_Para.ExpandPara[10]	//不需要数据切割 //幅宽切割，不需要数据切割 ,单轴有效  (自定义型号才有效)
//#define bMinToMax				m_Para.ExpandPara[11]   //从小向大切割 
//#define bRetCutModel			m_Para.ExpandPara[12]	//来回 
//#define bDownCut1First			m_Para.ExpandPara[13]	//先落刀1  非0---先落,0-不先落 
//#define bDownCut2First			m_Para.ExpandPara[14]	//先落刀2  非0---先落,0-不先落 
//#define bDownCut3First			m_Para.ExpandPara[15]	//先落刀3  非0---先落,0-不先落
//#define bDownCut4First			m_Para.ExpandPara[16]	//先落刀4  非0---先落,0-不先落 
//#define bCutLevelCtr			m_Para.ExpandPara[17]	//控制方式,1--- 电平实时, 0---电平单次, 2--脉冲控制 
//#define bLowAutoCut				m_Para.ExpandPara[18]	//低电平请求切割 
#define bLowFinish				m_Para.ExpandPara[19]	//低电平表示完成 
#define bEnCenterOffset			m_Para.ExpandPara[41]	// 非斜刀,冲孔,平刀的  偏心距启用标志 

#define DSPShouliao_vel_H  		m_Para.ExpandPara[49]
#define DSPShouliao_vel_L  		m_Para.ExpandPara[50]
#define DSPZhuankong1_vel  		m_Para.ExpandPara[51]  // 钻孔1速度 
#define DSPZhuankong2_vel  		m_Para.ExpandPara[52]  // 钻孔2速度 
#define DSPZhuankong3_vel  		m_Para.ExpandPara[84]  // 钻孔3速度 

#define DUIDAOSTARTTIME			m_Para.ExpandPara[58]   // 对刀启动时间 units: 5ms , 以前 智能吸气 为 0.1s 的单位  1s =10
#define YALIAODownTime			m_Para.ExpandPara[59]	//bit0-3,落压料气缸时间,bit4--bit7 反 吹 时 间 
//#define VibrationTime			m_Para.ExpandPara[73]   // 振动刀启动时间 
#define MutiCutModel			m_Para.ExpandPara[76]	// 多裁方式切割曲线, 1---允许, 0---禁止 (GLK无作用)
#define bPCControlModel			m_Para.ExpandPara[77]	// 电脑控制模式 

#define EOTBLADETIME			m_Para.ExpandPara[81]		// 振动刀振动时间 
#define DRTBLADETIME			m_Para.ExpandPara[82]  		// 主动轮刀振动时间

#define bEnAbsOrgSet			(m_Para.ExpandPara[83] & 0x01)		// 允许 设置相对原点 bit0
//#define bEnPeripheralAlarm		(m_Para.ExpandPara[83] & (1<<1))	// 允许外围设备警报 bit2
#define bEnPeripheralAlarm	   ((PeripheralSet == -1) || (PeripheralSet == CurrentSocketNo))  // 允许外围设备警报

#define bEnPNCoordinate			m_Para.ExpandPara[119]		// 允许 PN 使用送料长度 
//#define bEnDoubleArc			m_Para.ExpandPara[145]		//启用双圆弧算法 
#define bDisplayReal			m_Para.ExpandPara[145]		// 1. 显示实际轨迹, 否则 显示 文件 座标, (有去偏心计算)
//-----------------------第2机头的 方向偏移量 --------------------------------------------------
#define Head2B1Rotate			0	//m_Para.ExpandPara[105]		// 机头1 刀座1 旋转 8bit units:0.05 度
#define cHead2B1Rotate			0	//CutterValue_buff.ExpandPara[105]		// 机头1 刀座1 旋转 8bit units:0.05 度

//---------------------- 静 态 对 刀 -----------------------------------
#define bFixedAdjust			CutterValue_fix.ExpandPara[106] // 0---动态方式对刀, 1-------静态方式对刀 
//---------------------- 除 GLK 外 的 方 向 调 整 开 关 ------------------
//#define bANGLEADJUSTCtr			m_Para.ExpandPara[107]

//-------------------- 刀 座 1 m_Para 的值 ----------------------------------------
#define Head1B1Hhigh			m_Para.ExpandPara[123]		//  托 板 1 刀座1 高度 HIGH 8bit units:0.01mm
#define Head1B1Lhigh			m_Para.ExpandPara[124]		//  托 板 1 刀座1 高度 LOW 8bit units:0.01mm
#define Head2B1Hhigh			m_Para.ExpandPara[125]		//  托 板 2 刀座1 高度 HIGH 8bit units:0.01mm
#define Head2B1Lhigh			m_Para.ExpandPara[126]		//  托 板 2 刀座1 高度 LOW 8bit units:0.01mm
#define Head1Rotatez			m_Para.ExpandPara[133]		//  托 板 1 刀 座1 方 向 , 带符号 8 位 
#define Head2Rotatez			m_Para.ExpandPara[134]		//  托 板 2 刀 座1 方 向 , 带符号 8 位  
#define bDualHighAdjust			m_Para.ExpandPara[140]		//  两边对 刀 1. 当BK3动态对刀[106]=0时，该选项无效. 当有效时, 机型=TK3S时, 则强制为两边对刀3．当有效: 0---单边对刀, 1---两边对刀


//----------------- 刀 座 1---CutterValue_fix 的值 ---------------------
#define cHead1B1Hhigh		   CutterValue_fix.ExpandPara[123]		// 机头1 刀座1  HIGH 8bit units:0.01mm
#define cHead1B1Lhigh		   CutterValue_fix.ExpandPara[124]		// 机头1 刀座1 高度 LOW 8bit units:0.01mm
#define cHead2B1Hhigh		   CutterValue_fix.ExpandPara[125]		// 机头2 刀座1 高度 HIGH 8bit units:0.01mm
#define cHead2B1Lhigh		   CutterValue_fix.ExpandPara[126]		// 机头2 刀座1 高度 LOW 8bit units:0.01mm
#define cHead1Rotatez		   CutterValue_fix.ExpandPara[133]		//  托 板 1 刀 座1 方 向 , 带符号 8 位 
#define cHead2Rotatez		   CutterValue_fix.ExpandPara[134]		//  托 板 2 刀 座1 方 向 , 带符号 8 位  

//--------- 防 old CutterServer 崩 溃 --------------------
#define IsCompatibleOld		   m_Para.DesignPara.bENVMODE		// 使用 old CutterServer , 防 old CutterServer 崩 溃  		

//-------- 重定义功能键值 ---------------
#define FuncIODefine			m_Para.ExpandPara[135] 		// XIN7 IO 重定义功能键值
#define FuncIODefine1			m_Para.ExpandPara[152] 		// XIN6 IO 重定义功能键值

//-----------------------------------------------------
//判断2座标是否重合
#define CUT2DPOSEQU(X,ZVAL)  (labs(X.Pos.LyPos-X.lastPos.LyPos)<=ZVAL && labs(X.Pos.LxPos-X.lastPos.LxPos)<=ZVAL)
#define CUTLINECHK(X,ZVAL)  (labs(X.Pos.LyPos-X.lastPos.LyPos)<=ZVAL && labs(X.Pos.LxPos-X.lastPos.LxPos)<=ZVAL)
#define PULSECUTLINECHK(X,ZVAL)  (labs(X.centerx)<=ZVAL && labs(X.centery)<=ZVAL)
#define PCUTLINECHK(X,ZVAL) (labs(X->Pos.LyPos - X->lastPos.LyPos)<=ZVAL && labs(X->Pos.LxPos - X->lastPos.LxPos)<=ZVAL)
#define CUT2DPOSEQU1(X,Y,ZVAL) (labs(X.LyPos-Y.LyPos)<=ZVAL && labs(X.LxPos-Y.LxPos)<=ZVAL)

//#define DisableInterrupt do{ DINT; DintCnt++;}while(0)
//#define EnableInterrupt  do{ if(DintCnt > 0) DintCnt--; else DintCnt = 0; if(DintCnt == 0) EINT; }while(0)

#define DisableInterrupt  do { cpu_sr = CPU_SR_Save(); } while (0) // 保存 cpu_sr= INTM 标志 并关中断  , Save   
#define EnableInterrupt   do { CPU_SR_Restore(cpu_sr); } while (0) // 恢复 上次 INTM  ,Restore CPU status word. 


#define  Ring_St_Disconnected    0x00
#define  Ring_St_Connected       0x01
#define  Ring_St_Slave_Error     0x02
#define  Ring_St_Idle            0x03
#define  Ring_St_Error           0x04

//-----------added by wuyj-------2012.04.10------
#define HPGLUNIT	0	//不能改 Can't change this define
#define PULSEUNIT	1	// Can't change this define
#define MAXVIRTUALBLADESIZE 2 //别修改,否则存eeprom有问题,每个刀座上最多可装的刀具数(同类刀,但落刀深度不同)
//---------------------------
#define InputLineMoveData(VT,XSTEPS,YSTEPS,ZSTEPS,USTEPS,VSTEPS,WSTEPS,MSSTEPS) do{ \
		Mv0 = Mvt;\
		SetMvt(VT);\
		Mdx = XSTEPS;\
		Mdy = YSTEPS;\
		Mdz = ZSTEPS;\
		Mdu = USTEPS;\
		Mdv = VSTEPS;\
		Mdw = WSTEPS;\
		Mxyz = MSSTEPS;\
		Marcs = MSSTEPS;\
	    Absx_val += Mdx;\
	    Absy += Mdy;\
	    Absz += Mdz;\
	    Absu += Mdu;\
		Absv += Mdv;\
		Absw += Mdw;\
		MSxy = sqrt((F32)Mdx*(F32)Mdx + (F32)Mdy *(F32)Mdy);\
		}while(0)

//------------------------------
typedef struct __ManualSocketIndex{
	int mainindex;
	int subindex;
	int bladeindex;
	int spx;
	float offsetX;	// units: 0.01mm
}_ManualSocketIndex;

//---------------------------------------

typedef struct _headparablock{
	float HPtoEncoder;	//high encoder 与 pls 的比值
	float RPtoEncoder;	//rotate encoder 与 pls 的比值
	float ufactor;	//高度电机转一圈的 pls 
	float zfactor;	//旋转机转一圈的 pls 
	float ZRotate;	// 刀具转一圈的 pls
	float HighVel;	// 高度电机 最大 pls 
	float zRotateVel;	//旋转电机 最大速度 pls 
	float MaxHighAcc;	//最大落刀加速度
	//float MaxRollAcc;	//最 旋 转 加 速 度 
}_HeadPara,_pHeadPara;


//-----------------------------------
enum CurveStatus
{
	Curve_Normal  = 1<<0,
	Curve_Up= 1<<1,
	Curve_Down   = 1<<2
};

typedef struct _ELEMENTObj {
	int bType;
	int keyvalue;	//data1;
	int handlex;	//data2;
	int handley;	//data3;
} ELEMENTObj, ELEMENT,*ELEMEN;
//存入键值,最多3个
typedef struct _recqueue {
	int  pHead;
	int  pEnd;
    ELEMENT  value[MAXKEYSIZE];  
} Keyrecqueue;

typedef struct _bufferqueue {
	int cmd;
	int opera;
	int len;
	int Data_l;	//resver;	//保留 ,凑 32 的整 数 
	int bExpand;
    unsigned char *pExtraStr;
    unsigned char  *RecBuf;
    //unsigned char	RecBuf[SCIARXBUFSIZE+4];  //2500
    //unsigned char	RecBuf[200+4];  //2500
} bufferqueue;


typedef struct _receivebufferqueue {
	int  pHead;
	int  pEnd;
    bufferqueue  receiveBuf[DATAMAXKEYSIZE];     
} receivebufferqueue;
//C 板信息
typedef struct _CBoardInformation{
	bool bVerify_ver;
	bool bVerify_range;
	bool bVerify_function;
	unsigned int version;
	unsigned int maxad,minad;
	unsigned int currentad;
	unsigned int functionctr;
}CBoardInfomation;
 
typedef unsigned char   U8,*PU8;
typedef short           I16,*PI16;
typedef unsigned int  U16,*PU16;
typedef long            I32,*PI32;
typedef unsigned long   U32,*PU32;
typedef float           F32,*PF32;
typedef double          F64,*PF64;
typedef char            Boolean,*PBoolean;
typedef unsigned char 		Uint_8;
typedef unsigned char 		uint_8;
typedef int					int_16;
typedef long				int_32;
typedef char				int_8;
typedef unsigned int		uint_16;
typedef unsigned int 		Uint_16;
typedef unsigned long 		uint_32;
typedef unsigned long 		Uint_32;
typedef unsigned long long 	U64;
typedef unsigned long long 	u64;
typedef long long 			i64;
typedef long long 			I64;
typedef int					i16;
typedef long				i32;
typedef unsigned char		u8;
typedef unsigned int		u16;
typedef unsigned long		u32;
typedef long double			f64;
typedef float				f32;

typedef struct command_regs1 Dspcmd;
typedef struct FPGAData_var1 FPGAcmd;


///////////////////////////////////////////
typedef unsigned long   DWORD;
typedef unsigned short  WORD;
typedef unsigned char   BYTE;
typedef unsigned int    UINT;
typedef void*    HANDLE;

typedef struct _COMSTAT {
  int test;
} COMSTAT, *LPCOMSTAT;

typedef struct _DCB {
 int test;
} DCB, *LPDCB;

typedef struct _COMMTIMEOUTS {
    int test;
} COMMTIMEOUTS,*LPCOMMTIMEOUTS;

typedef struct _ParaDcb{
	int bChange;
	int ParaValue;
	float ParaValueOld;
}HPGLPARA,*PHPGLPARA;

typedef struct _ParaDcb_B{
	int bChange;
	U32 ParaValue;
	U32 ParaValueOld;
}HPGLPARA_B,*PHPGLPARA_B;


typedef struct Point
{
   I32  X;
   I32  Y;
}  Point;

typedef struct PointRange
{
   Point MaxRange;
   Point MinRange;
}  PointRange, *pPointRange;


///////////////////////////////////////////////////
//--------------------------------------------------------------------
//U32取位值
#define GETBITNO(valx,bno)	   (((U16)valx>>bno)&(U16)(1))

//取命令位置
//typedef struct _CutterInfo{
//	int penno;          //笔号
//	I32 XPos;			//X基准座标
//	I32 YPos;			//Y基准座标
//	BOOL bDown;			//落下状态
//} CutterInfo, *pCutterInfo;

//取真实位置
//typedef struct _CutterInfoEx{
//	int penno;          //笔号
//	I32 X1Pos;			//X基准座标
//	I32 X2Pos;			//X基准座标
//	I32 YPos;			//Y基准座标
//	I32	ZPos;
//	I32 XoffsetPos;     //X屏?
//	I32 YoffsetPos;     //Y偏移量
//}CutterInfoEx,*pCutterInfoEx;

//union DownSetTimeType
//{
//	I32    DownSetTime;
//	I32    DownHigh;   //台面距离尖高度
//};

//---------------------------
//typedef struct _AllCoor{ //LineMove_Line6_v0vt 暂停合并用 
//	int bUsed;
//	F32 TargetX;
//	F32 TargetY;
//	F32 TargetZ;  //LineMove_Line6_v0vt 暂停合并用 
//	F32 TargetU;
//	F32 TargetV;
//	F32 TargetW;
//	F32 currXunHangPPs_bak;	// 高度巡航 时 深度 
//}GlobalAllCoor;



//---------------------------------------------
//AxisCodePos4结构体内砍序  
typedef struct AxisCodePos4{
	I32	X;
	I32 Y;
	I32 Z;
	I32 U;
}Cutter4DPos,*pCutter4DPos;

//typedef struct Org{
//	F32 X;
//	F32 Y;
//	I32 Z;		//有３角函数计算,所以用F32
//	F32 S;
//	F32 X0;
//	F32 Y0;
//	} _Org ;


//运动速度
//typedef struct _MotionVel{
//	//F32			Tacc;
//	//F32			Tdec;
//	F32			MinVel;	// (曲线运动时使用)
//	F32			MaxVel;
//}MotionVel, *pMotionVel ;

typedef struct KoryCutter2DPos{
	I32 LxPos;
	i32 LyPos;
}Cutter2DPos,*pCutter2DPos;

typedef struct _Code2DPos{
	Cutter2DPos px;
	F32 anglet;		// pps
	F32 dz;			//pps
}Code2DPos,*pCode2DPos;

typedef struct _IechoLinePos{
	//I32 lastx;
	//I32 lasty;
	//I32 thisx;
	//I32	thisy;
	Cutter2DPos p0;
	Cutter2DPos p1;
	float anglet;
	float angle0;
}linePos,*plinePos;

//---------刀槽 数据结构体 ------
typedef struct _BladeID_Info{
	int BladeIDSocketIndex;	// 刀片槽 序号 ,  1~9 有效, 其它 无效 
	int BladeID;			// 刀片 ID 号 
	int bSet;				// 有 放置 刀片
	int BladeSocketInsert;	// 0--未装入刀座, 1,2,3 表示 装入刀座对应的 刀座号. 其它无效 
}BladeID_Info,*pBladeID_Info;


//---------------------------------
//38bytes
//注:1. 直线只有终点,  盏?圆心 方向
//注:2. pos,lastpos 只能为绝对座,当为nCommandID=pr指令时,centerx,centery 为绝对座 (dx,dy) 相对座标.
//---------------------------------
typedef struct kHpglLine{
	int nCommandID;		//hpgl指令
	int SpNum;			//为sp号
	int PenSocket;		//刀座号(由sp得)-------抬落刀,x,y偏移量,及angle,落刀时间
	int BladeIndex;		//刀片索引号(由sp得)---刀直径,xAngle,Downset,upset,upAngle,centeroffset
	//float PenDownDepth;//落刀深度由sp取-->BladeIndex--->深度; 不能由本结构体中的BladeIndex得
	

	Cutter2DPos lastPos;//起点
	Cutter2DPos Pos;	 //终点
	float angle0;		//last angle 上次直线或圆弧的方向
	float anglet;		//target angle 本线最终角
	float dtangle;		//跳变角,(不含圆心角) LINE: dtangle = anglet - angle0,Arcs = Arcangle0-angle0
	I32  TuDu;			//arc's TuDu /  100000后的圆心角(弧度), 计算时为 Z 轴速度
	float centerx;	 //when PR, Centerx is pulse dx, else centerx ,when pw is delaytimes befor pendown
	float centery;   //when PR, Centery is pulse dy, else centery ,when pw is delaytimes after pendown 
	float r;		// 当为线时,计算后保存dtl(插圆弧的边长)use file's unit ,when pw is delaytimes befor penup
	float angle;   	//圆弧时表 圆心角  , 直线时=0. 单位: 弧度
	float arcs;		//弧长,直线时为s use file's unit
	float Arcangle0; //起始角(弧度) 切线角 
	float Pointvel;	// 计算后---终点速度;计算前---弦长/2 ,或s/2,when pw is delaytimes after penup,
	float vel;		//曲线为转角限速或圆弧速度,直线为最高限速(落刀走的速度)unit:pps/s
	float acc;
	bool bSacc;		//Sacc加速方式
	int  laserPwr;	// 功率
	int funpara;	// bit7    等待 100ms      // bit8   开激光          // bit9   关激光       // bit10 设置功率起始梯度 // bit11 设置功率终止梯度
	                // 12--- 未定义
	//int dv;

}HpglLine,*pHpglLine;
// --- 18 * 16bit -该 结 构 可 支 持 圆 弧--------------
//#define Axis6U r
//#define Axis6V angle
//#define Axis6W Arcangle0
//#define Axis6Z arcs
#define Axis3Vel r		// 速度 
typedef struct short_kHpglLine{
	int nCommandID;		//hpgl指令  , =F_INSERT 时 表示 为插入方式(链式)
	int SpNum;			//为sp号,  =F_INSERT 时 , 表示 first save's address	

	Cutter2DPos Pos; //终点 , 送料时 X 的夹料点 (绝对座) units:pps
	float anglet;	//target angle 本线最 终方向 
	float hpglvel;	// 本点 限 速
	float r;		//3-axis hpglv,	6 axis---U, arc--r		当为线时,计算后保存dtl(插圆弧的边长)use file's unit ,when pw is delaytimes befor penup
	float angle;   	//		6-axis---V, arc--angle	圆弧时表示圆心角, 直线时=0. 单位: 弧度
	float arcs;		//when F_INSERT, is insert's len.(插入的个数)	6 axis---Z, arc--arcs	弧长,直线时为s use file's unit , 送料长度---units: pps
	
	int laserPwr; 	//	功率值
	int Fun_V;

}sHpglLine,*psHpglLine;

//typedef struct short_kHpglLineA{
//	psHpglLine *pLine;	//
//	float hpglvel;
//
//}sHpglLineA,*psHpglLineA;


//----------运动类------------------------
//#define MAXMOTIONCODE1 80 //最大指令个数
#define MAXMOTIONCODE0 1120 //1820	//2300 //最大指令个数
#define MaxMotionCodeNo 1110 //1810 // 最大指令个数
typedef struct kArcpos{
	int bLine;
	I32 x0;
	I32 y0;
	I32 xe;
	I32 ye;
	I32 xt;		// 移动到的 点 added 2019.1.14
	I32 yt;		// 移动到的 点 added 2019.1.14 
	F64 angle_t;	// 已到 点的 角度 added 2019.1.14
	F64 angle0;   // 法线角 
	F64 anglet;   //pM计算时, bi为补偿角,圆心计算时,bi 为半弦长
	F64 angle;		// 圆心角 
	F64 r;
	F32 bi;		//bi= arcs/(z/4.0),bi>1起作用.在GetArcDistance中计算,小圆弧用,运动比例(加速度计算用）
	F32 Expand;		//模长的扩大比例,直线时model/(x,y,z合位移),圆弧时为model/弧长
}ArcPos;

typedef struct _StartCmd{
	int bActive; // 有效标志
	int CmdMode; // 0---取消切割，1---立即， 2---等待射标
	int CuttingStatus; // 0---未切割，1---正在切割，2---正在等待
	int times; 		// CmdMode==1时，times为循环切割次数， 当 CmdMode ==2 时，表示等待射标次数（未实现）
	F32 Distancemm; // 等待距离，单位 mm

}StartCmd;

//-----------------------------------------------
//#define PRECISION 		0.01f	//解码精度0.01mm
#define MINDISTANCEDATA 4		//不同点的最小差

//-------路径运动---- 单 线 运 动 指 令,  用 ------------------
#define SINGLELINE 		0 //单线段,已定义
#define MUTILINE		1 //多线段,已定义
#define SINGLEARC 		2 //单圆弧
#define MUTIARC			3	//多圆弧
//#define WAITDELAY		4	//延迟50ms
#define NOLINEARC		5	//无数据(line or arc) , 只用于线型 
#define NODATA			5 // NOLINEARC 
//#define SINGLECIRCLE	6	//单个圆
#define LINEPENUP		7	//线抬刀
#define LINEPENDOWN		8	//线落刀
#define LINEROTATE		9	//线转刀(只转刀) 
#define SPMOVETO		11  // 空走到

//#define ALLPENUP		11  // 抬所有刀
//#define MODAOCMD		12	// 磨刀 指令
//#define SPCHGHEAD		13	// 切换机头
//#define SWEEPBLADEHEAD	14  // 换刀具 (铣刀) AutoSweepBlade
//#define CUTADJUSTHIGH	15	// 正在切割时 HPGL对刀
#define TRANSMATER		16	// 送料 
#define PBPUMPDELAY		17	// PB 开关 气泵 或延迟
//#define PBPUMPOFFDELAY		18	// PB 开气泵 或延迟
//#define WAITHARDTRIGGER  18	// 等待硬触发
//#define WAITSOFTDISTANCE 19	// 等待软触发，（即等待一个长度值）
#define LASERDOTSHOT	   		20	// 激光点射

#define POSITIONANDPOWER_PH 		21  // 位置、功率 （扫描线中功率变化，非单一命令）
#define WAITFORTRIGGER_WF 			22  // 等待信号触发 (FPGA队列）
#define SETPOWERANDFREQUENCY_PW 	23  // 功率、频率 2 （命令 + 参数）
#define DELAYCONNER_PY				24  // 转角延迟	（命令+参数）
#define SCANX_SCX					25	// X行扫描指令，前面紧跟PH指令 （运动+功率）
#define SCANX_SCY					26	// Y行扫描指令，前面紧跟PH指令  （运动+功率）
#define MARKDELAY_MK				27  // 标刻延迟  （命令+参数）
#define SETVELOCITY_VSA				28  // 线中速度设置 ， 非FPGA （运动）
#define JUMPDELAY_JM				29  // 空走（跳转）延迟 （命令+参数）
#define KEEPDELAY_KT				30  // 保持延迟 （单纯 命令）
#define LASERONDELAY_LS				31  // 激光出光延迟 1（命令+参数）
#define LASEROFFDELAY_LF			32  // 激光关光延迟 （命令+参数）
#define LASERMODESET_LM				33  // 激光出光模式设定 （命令+参数）
#define WAITDISTANCE_WD				34  // 设置等待长度 （参数）
#define POWERRAMP_PR				35  // 功率梯度 （激光功率参数）
#define VELOCITYRAMP_VR				36  // 速度梯度 （运动参数）
#define WAITFORTRIGGER_WD			37  // 清除送料脉冲
#define WAITFORTRIGGER_WH			38  // 等待硬件信号触发 (FPGA队列）
#define LASERONDELAY_LI				39  // 激光条件出光延迟 1（命令+参数）， 后面有 图形才会出光
#define STARTINSIDELOGANALYZER		40  // 启动内置逻辑分析仪，进行数据捕捉
#define WAITFORTRIGGER_WSF			41  // 文件循环 起始点
#define WAITFORTRIGGER_WSH			42  // 文件循环，等待触发

//#define SYNAKI_DAOYAN	18  // 刀智能 刀眼 标志

//#define PFPOINT			15	// 一字刀眼点 (PtRotateSplite 使用,方向计算时区分于 MUTILINE) 只奈 MUTILINE
//#define LINETOARC		16	// 线转换来的 圆弧 
//#define MUTICA			17	// 多段圆

//--------- 非 单 线 运 动 指 令,  , 但不能与指令同 -----------------
#define ARCTACC			255
#define ARCSACC			254
#define LINETACC		253
#define LINESACC		252

#define SACCADDSTART		10
#define SACCADDMIDLE		11
#define SACCADDEND			12
#define SACCYUN				13	// 匀速
#define SACCDECSTART		14	// SACC 减速开始
//typedef struct _vRange{
//	F32 vmin;
//	F32 vmax;
//}vRange;
//  ,直线对正方向时需要将使用dir,圆弧使胊ngle0 (计算切线角,需考虑角补偿)
typedef struct _kmotionCode{ // FetchArcSacc
	int SpNum;	//sp号,笔号
	int LineType;	// 0---单直线,1---折线(多线段),2---arc, 3---相切圆弧
	//int bSacc;		// 以后准备 不用 0---Tacc, 1---Sacc , 2---Yun
	int FunFlag;	// bit0---Sacc,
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

	int bVelCtr;	// bit0-- 0:无 1:有效, 总开关 SetBit((U16 *)&pM[i].bVelCtr,0,1)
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


	//---start_t,dt_t,acc,w--v0,dt_t,acc,w 为 sacc 4 要素, molen 模长 , acc 可以 放 MotionCodeQueue 中 ----------------
// 建 Sacc 时 只需 a,v0,vt 。中间时 需 a,w,star_T,dt_t 
	F32 acc;	  // Sacc1.acc 计算速度前为 Dz/Sxy 的值, 计算后  加速度 ACC , sacc 采用 acc,w,v0 表示
	F32 thisVt;	  // Sacc1.vt,  . sacc.dt_t , 整段运动时间. 3or2 段时, dt_t== ds, 加减速所用距离 . 2 段分时有 变变 或 变匀  2 种情况, 3段 只 变匀变
	F32 r;		  // Sacc2.acc. bVelCtr=17 时, r == next acc. pps, 圆弧半径,用于 限速 , 加快运算速度, 无其它作用
	F32 bbi;	  // Sacc2.vt
	F32 start_v0; // 起始速度  , 兼容时 以此为 rem_S
	F32 endVt;	  // 本点尾速度 (Sacc1.vend or Sacc2.vend) and Line endVt 本点尾速度
	F32 v0;		  // Sacc1.Vmid1首段尾速度. Start_v0 , 速度未处理前为 hpglvel
	F32 vmax;	  // 本线段 最高速度 .  最大速度 , 含 hpglvel 中间 最高 速度 用
	F32 vt;		  // Sacc2.Vmid1 尾 端 最大 速度. 计算用
	F32 Sxy;	//  Sxy 
	F32 Dz;		//z步数  多arc时包含补偿角 ,圆弧用,相对值,单arc为圆心角
	F32 Expand; //  rem_S.
	//-----new---------
	F32 x0;	//pps	//  圆用做 r
	F32 y0;	//pps	// 
	F32 xe;	//pps
	F32 ye;	//pps
	F32 anglet;	//pps  圆用做 起始角, 平时为验证 用 
	F32 angle;	//units: 弧度, 圆心角 (计算圆弧用)  圆用做 bPos
	F32 laserPwr;  // 激光 扫描 功率
	I16	FunPara;  // 功能参数
	I16 FunPara2;
//	F32	Dv;
//	F32	Dw;
int Zoffset;	// 角度偏转值
}kMotionCode;


//--------------激光控制 -----------------
typedef struct _Laser_PWM_data{
	F32 vmaxpps;		// 最大运动速度, units:pps
	F32 fxHz;		// 载波 频率		units:hz
	//F32 GearRatio;	// 速度齿轮比，
	//F32 GearRatio1;	// 起始距离齿轮比，
	//F32 GearRatio2;	// 结束距离齿轮比，
	U16 minPwr_start;	// 最小起始功率 百分值
	U16 minPwr_end;		// 最小结束功率 百分值
	U16 maxPwr;		// 最大功率 千分值
	U16 numeric;	// 速度比 分子（最大14bits), 分母固定 8192（2^13)
	U16 numeric1; 	// 起始距离分子
	U16 numeric2;		// 结束距离分子
	U32 pwm_T;		// 载波周期值，以 10ns 为单位, units:10ns
	U32 Power_T;	// 最大出光功率值(最大高电平时间），units:10ns, 当 bFixPower==1 时, Power_T则为激光输出 功率（高电平时间）
	U32 laser_pwr;  // 万分比。点扫描功率,出光万分比(0.01)
//	U32 laserPwr_T; // 点扫描功率,出光时间
	int bFixPower; // io4 恒功率出光
	int bDotPwr;	//io3 点扫描功率选中
	U32 mint_start;		// 最小出光 功率(最小高电平时间），units:10ns
	U32 mint_end;		// 最小出光 功率(最小高电平时间），units:10ns
	int io1;		// 未用
	int io2;		// SCL_SEL
	int bEnPwm; 	// PWM 输出
	int bLaser_en;  // 激光使能
	int pwr_Model;  // 激光控制  模式, 0---PWM, 1--8Bits并口，其它未用
	U16 start_Ds;	// 起始距离
	U16 end_Ds;		// 终止距离
}LaserData;

typedef int (* pHpglFuncx)(kMotionCode *pM);
typedef struct _kMotionCodeQueue{
	kMotionCode  *pMotionCode;		// 运动码 
	int			 MotionCodeNo ;   //  与 PathMove_path3  绑定
	int 		 MotionCodeHead; //  与 PathMove_path3  绑定
	int 		 CmdType;		// 命令类型 
	int 		 bDir;			// 曲线运动方向标志 
	int 		 bCompatible;	// 兼容方式 
	//int   		 delayMode;		// 结尾延迟模式，（标刻、转变）
	int 		 bLine;			// 直线 型 
	int 		 bNoRangerChk;  // 不检测 范围 
	F32			 Expand;		// 加速度 倍数 值, 暂停时用  
	F32 		 pauseacc;		// 暂停加速度 值 
    pHpglFuncx	 HpglFunc;	//int (* pHpglFunc)(kMotionCode *pM);
	LaserData	 LinelaserPara;  // 激光功率梯度
}kMotionCodeQueue;

// 断 点 恢 复 用 
typedef struct pauseMotioncode{
	//int 	 bAxis6;
	int 	 PauseSpNum;		//当前sp号,用于继续切割 
	int 	 PauseDownGrade;		//断点落刀级数
	//--------------
	float absx;
	float absy;
	float absz;
	float absu;
	float absv;
	float absw;
	kMotionCode pausepoint;
	int  PausCMD;	//抬刀或落刀
}kPausePoint;

//------------------------------------
//
//------------------------------------
#define TACC_ENLARGE   1000.0f
#define TDEC_ENLARGE   1000.0f
#define MINVEL_ENLARGE 100.0f
#define MAXVEL_ENLARGE 100.0f
#define S_ENLARGE      100.0f

//typedef struct  
//{
//	int		penno;
//	BOOL	bDown;
//}CUTSTOCK,*PCUTSTOCK;
//
//typedef struct{
//	I32	X1POS;
//	I32 X2POS;
//	I32 YPOS;
//}CUTTERPOS,*PCUTTERPOS;

//运动状态
//typedef struct _mostatus{
//	Cutter3DPos m_CurrentPos;	//当前座标
//	Cutter3DPos m_Point;		//跟踪座标
//	Cutter3DPos pos;			//参数初值
//	BOOL m_bXDir;
//	BOOL m_bYDir;
//	BOOL m_bZDir;
//}Mostatus,*pMostatus;
//
//typedef struct _MotionDir{
//	BOOL xdir;
//	BOOL ydir;
//	BOOL zdir;
//}MotionDir,*pMotionDir;

//#define  TFLAT    1
//#define  ONEFLAT  2
//#define  VFLAT    3
//#define  NFLAT    0
//#define  MAXFLATPOINT            50//0x100
//
//---------------------------------------------------
//------hpgl code curve---------------
typedef struct	_HPGLLINECURVE{
	int          m_pPos;
	int          m_nMaxElements;
	int	         m_pEnd;//CurvePosBuffer_Count;  //写指针
	int     	 m_pHead;//LP_Postion；           //读指针
	float		 Hpglvel;
	float 		 Hpglacc;
	psHpglLine	 m_pElements;
	//float 		 Expand;		//路径运动用,作用:距离降速
} HPGLLINECURVE, *PHPGLLINECURVE;


//----------EnCodeHPGL.h----------------------
//类型:   HPGL 解码类  
//时间:   2007.11.16 wyj 创建
/////////////////////////////////////////////////////////////////////
//-------------------------------------------------
//这些参数由hpgl文件设定
typedef struct _HpglFilePara_{

	F32 	Cutting_Vel;	//切割速度 VS  1/1000 mm/s
	F32		UnCutting_Vel;	//空走速度	VS 1/1000 mm/s
//	F32		Start_Vel;		//抬刀速度	ZS 1/1000 mm/s
//	F32 	End_Vel;	//落刀速度	ZS 1/1000 mm/s
	I32		PenDown_Pos1;	//第1次落刀位置	ZP 1/1000 mm
	I32 	PenDown_Pos2;	//hpgl 的材料厚度 	ZP 1/1000 mm
	F32		Cutting_acc;	//切割加速度	AS mm/s2
	F32		Empting_acc;	//空走加速度(无用)AS	mm/S2
	//F32		PW_t1;			//落刀前延迟	PW  1/1000ms
	//F32		PW_t2;			//落刀后延迟	PW	1/1000ms
	//F32		PW_t3;			//抬刀前延迟	PW	1/1000ms
	//F32		PW_t4;			//抬刀后延迟	PW	1/1000ms
	//F32		Up_angle;		//抬刀角度		AU	1/1000度
	//F32		Downpen_guoqie;	//落刀过切		UC	1/1000mm
	//F32		Uppen_guoqie;	//抬刀过切		UC	1/1000mm
	int 	Dt;
	

}HpglDataPara;
	//HpglLine LinePos;				//解码后的命令与座?
//typedef struct HpglFileData{
//
//	//int		 Fm_pStrHead;   		//这2指针未用,将来可用做断点恢复
//	//int 	 Fm_pStrEnd;
//	unsigned int FLastCharater;		//上一字符(仅解码HPGL文件)
//	I32 	 FLastCommand;			//只为解码Pa而加
//	BOOL	 Fm_bComma;				//
//	I32 	FXScalingNum;
//	I32 	FXScalingDen;
//	I32 	FYScalingNum;
//	I32		FYScalingDen; //Num =IP 值, Den = SC值
//	float 	FHpglUnit;		//hpgl文件的
//	unsigned int FMinDistance;
//	float FPrecision;
//	unsigned int FbPulseCoor;		//脉冲座标系标志
//	HpglDataPara CurrentHpglPara;	//hpgl当前参数(来自hpgl的原始值)
//	HpglDataPara DefaultHpglPara;	//hpgl默认参数(来自m_Para换算后的值,单位与CurrentHpglPara同)
//	HpglDataPara PulseHpglPara;		//经CurrentHpglPara换算成单位:Hz,Pulse的值
//
//	U32		CI_ControlWord;	// 圆控制字
//							//Bit0-bit9 :  	精切割深度(无符号)
//							//Bit10-bit27:	下刀量(无符号)
//							//Bit28-bit29:   00,11内外都要,10要外不要内,01要内不要外
//							//Bit30：			无定?
//							//bit31:   			1---启用控制字,0---禁用控制字(兼容旧版本)
//	int  nCircleRuDaoModel;	//圆入刀方式 : 0,3内? 1--要内, 2---要外
//	int  nJinQieGuo;		// 精切割深度
//	I32  iXiaDaoLiang;		// 下量
//	int  bMultiVerify;		//多次 精切割与下刀量是否生效
//
//}FileHpglData;


//#define HpglPenDownHigh	HpglVarBlock.PulseHpglPara.PenDown_Pos1 //落刀深度 //pps
//#define HpglPenUpHigh	HpglVarBlock.PulseHpglPara.PenDown_Pos2 //抬刀度	//pps
//#define HpglMeterialsHigh HpglVarBlock.CurrentHpglPara.PenDown_Pos2  // hpgl 文件单位, 文件的材料厚度
//#define HpglCircleCtrWord HpglVarBlock.CI_ControlWord  // 圆控制字
//#define nRuDao			  HpglVarBlock.nCircleRuDaoModel // 入刀方式
//#define JinQieGuo		  HpglVarBlock.nJinQieGuo     	// 精切割深度
//#define XiaDaoLiang		  HpglVarBlock.iXiaDaoLiang		// 下刀量
//#define bMultiCircleCut	  HpglVarBlock.bMultiVerify		// 多次切割生效标志

//----- 读 HPGL 文件 时用 --------------
//#define m_pStrHead HpglVarBlock.Fm_pStrHead
//#define m_pStrEnd  HpglVarBlock.Fm_pStrEnd
//#define LastCharater HpglVarBlock.FLastCharater
//#define LastCommand HpglVarBlock.FLastCommand
//#define m_bComma   HpglVarBlock.Fm_bComma

//-------------------
//#define XScalingNum HpglVarBlock.FXScalingNum
//#define XScalingDen HpglVarBlock.FXScalingDen
//#define YScalingNum HpglVarBlock.FYScalingNum
//#define YScalingDen HpglVarBlock.FYScalingDen
//#define HpglUnit	HpglVarBlock.FHpglUnit
//#define MinDistance HpglVarBlock.FMinDistance
//#define Precision   HpglVarBlock.FPrecision
//#define bPulseUnit  HpglVarBlock.FbPulseCoor
//#define HpglUnCutting_Vel 	HpglVarBlock.PulseHpglPara.UnCutting_Vel
//#define HpglCutting_Vel 	HpglVarBlock.PulseHpglPara.Cutting_Vel
//#define HpglUpPen_Vel		HpglVarBlock.PulseHpglPara.StartVel
//#define	HpglDownPen_Vel		HpglVarBlock.PulseHpglPara.EndVel
//#define	HpglCutting_acc		HpglVarBlock.PulseHpglPara.Cutting_acc
//#define	HpglEmpting_acc		HpglVarBlock.PulseHpglPara.Empting_acc





//----------------------------------------------
#define Filefactor 		m_Para.MachinePara.XYfactor  //hpgl文件用步长因子
#define Defaltfactor 	m_Para.MachinePara.Xfactor	
#define Ufactor			Getufactor()	//取 0.01mm 高度的 pps值  m_Para.MachinePara.ufactor
//#define Ufactor2_1KW	(1.6f * Getufactor()) //取 0.01mm 第2 高度的 pps值
//#define Ufactor2_3KW	(0.32f * Getufactor()) //取 0.01mm 第2 高度的 pps值
//#define Vfactor			m_Para.MachinePara.vfactor
#define WFACTOR			7.782101 // Wfactor, units: steps/0.01mm  m_Para.MachinePara.wfactor
//#define Jfactor			m_Para.MachinePara.jfactor
//#define Kfactor			m_Para.MachinePara.kfactor
//#define Lfactor			m_Para.MachinePara.lfactor

///////////////////////////////////////////////////
//参数设置命令定义

typedef union _data_type{
	float     floattype;
	int       inttype;
	long      longtype;
}   datatype;

typedef struct _value{
	datatype   paravalue;         
	datatype   range;
}   ParaValue;

typedef struct _XY_Para{		
    ParaValue  xvalue;
    ParaValue  yvalue;
}   XY_Para,*pXY_Para;


//---------------------------------------------------------
//-------------参数设----------------------------
//----------------------------------------------------------
typedef struct _PenPressureCtr_{
	int bPWM;				//控制方式:PWM
	int HLevelTime;			//落刀高缃时间<128
	int FaillingPressure;	//落刀脉冲宽度<16
	int NormalPressure;		//甭龀蹇砣<32
}Penpressure,*pPenpressure; //刀压

#define NAMEMAXSIZE 15
#define SOCKETMAXSIZE 50
typedef struct _Blade_Socket_Info_
{
	float    BladeSocketOffsetX;			//1\2\3\4距笔的XY轴离,单位0.01mm long
	float    BladeSocketOffsetY;
	float    BladeSocketAngle;			//刀与X轴正方向的夹角(单位: pps) ,界面: 0.01 度
	float	 Revised;					// not used , 保留 
	
	int      BladeIndex[MAXVIRTUALBLADESIZE];		//刀具索引号
	int		 CtrModel;			// 复机头时,有2个控制字, 分为高低4位  根据机 型  确定控制方式, IO or MOTOR
	int 	 SocketbDir;		// 机座需有方 , 解决参数改变 , 机座复位的问题. 
//	int		 HeadGroup;			// 复机头时,有2个控制字, 分为高低4位 ,机头组,内部使用,用户不能修改, IO12||IO24 &IO20 的 组合值,0~3, 超3出错 以前为 Revised ,not used , 保留 

} Blade_Socket_Info_,*pBlade_Socket_Info_;

//单位：标注为m_Para中的单位, CutterValue_fix中 长宽: cm,刀具参数: mm, 俣? m/s
typedef struct _Blade_Info_
{
	unsigned char SP_number;
	float     	downDeep2;    //刀最大宽度, 1\2\3\4本 ,单位0.01mm  int
	float    	BladeAngle;	// 刀具偏转,     ノ:pps) ,界面: 0.01 度
	float    	DownSet;	//落刀过  落刀补偿	单位:PPS
	float    	UpSet;		//抬刀量, 抬刀补偿	单?PPS
	float    	UpAngle;		//单位:pps,? 抬刀角度(斜刀时为刀尖落下角度）
	float    	CenterOffset;	//X偏心距:PPS , Y偏心 在扩展参数中
	//新
	int	    	BladeNum;		//刀具号(具体型号,对应cutter.h中的刀具表)
	float   	vel;		 	//X,Y运动速度 :pps/s
	float		PenDown_vel;	//落刀速度 单位:pps/s,第2级
	float   	PenUp_vel;		//抬刀速度 单位:pps/s
	float   	MotionAcc;		//运动加  单位:pps/s
	float		PenDownAcc;  	//落刀加速度 单位:pps/s
	float		PenDownDepth;	//最大落刀深度 单位:0.01mm
	float 		BeforeDownTime;	//落刀前等待时间,unit:ms
	float		BeforeUpTime;	//抬刀前等待时间,unit:ms
	float		AfterDownTime;	//落刀后等待时间,unit:ms
	float		AfterUpTime;	//抬刀后等待时间,unit:ms
	int 		bDir;			//需转方向
	//---------弦方向需要的参数--------------
	//float 		Pre_cutPPs;		//X1  m_para: pps , 只为加快计算速度 用 
	float 		Pre_cut;		//X1, 前刀锋距转心的距离 units: mm  m_para: mm
	float 		Post_cut;		//X2, 后刀锋距转心的距离 units: mm  m_para: mm
	float 		ChangeAnglePPs; //加快计算速度用,转刀变化率,与刀宽成反比, 求  ppz/pps

} Blade_Info_,*pBlade_Info_;



#define EXPANDSIZE 70 
//---- 减速边界 JianShuBianjie 含 4 个 开关 量 功能 --------------
//10mm 用作 笔 加速 
#define LOWEXPRESS		100.0f	// 化为 mm 单位  
#define EXPRESSPENSPEED	10		// 笔加速 
#define HIGHFIXCOMP		4		// +6MM
#define NHIGHFIXCOMP	5 		// -6MM

typedef struct _CutterParaInfo_{

	float	TransVel;		//送料速度 单位：units: mm/s
	float   TransLen;		//送料速度 units: mm 
	float   TransT;			//完成后压料时间 units: ms
	float	MinLineVel;		//  units: mm/s
	//---enable set parameters-----------
	//added by wuyj------初始化m_Para时需加入初始化
	float 	Cutting_Vel;	//切割速度 VS  单位：mm/s
	float	UnCutting_Vel;	//空走速度	VS 单位：mm/s
	float	Start_Vel; 	// 起始速度  UpPen_Vel;		//抬刀速度	ZS 单位：mm/s
	float 	End_Vel;		// 终止速度  DownPen_Vel;	// 无用 落刀速度	ZS 单位：mm/s
	float	Cutting_acc;	//切割加速度	AS 单位：m/ss
	float 	RotateVel; 	//最大旋转速度, unit: 圈/分钟
	float	Empting_acc;	//空走加速度(或暂停加速度)	单位：mm/ss
	float   racc;	// 梯度 起始长度。 Rotate_acc;		//向心加速度 units: mm/ss
	float 	racc1;	//转动加速度 units: 度/ss
	//--圆弧补偿角----------
	int 		ArcAgle; //arc compensate angle -圆弧补偿角-单位: 度---------
	//---需注意范围,见说明
	float	MaterialDepth;	//>=0; 材料厚度(刀进到材料内的深度),单位 0.01mm
	float	JianShuBianjie;	//>=0; 减速度边界 单位：0.01mm
	float	GaoDu;			//>=30 第一次落刀时落刀深度    单位 0.01mm 

  	//-------------------
	XY_Para    Mach_Org; 	//机器重新定位后的原点	unit:mm
    XY_Para    XY_Factor;	//X\Y步ひ蜃
    //XY_Para    MaxVelocityXYPara;//XY轴最大运动速度  float	
    ParaValue  verticalerror; // 垂直角的 cosa 值
	XY_Para    vert_duijiao_L_W;
	//--------------------
    ParaValue  MachineLen;//机器长度,单位0.01mm  INT    
	ParaValue  MachineWidth;//机器长度,单?.01mm  INT   
	ParaValue  Zrotates;//一旋周长微调值
	ParaValue  FlatUpDownSet;  //平刀交叉量
	I16        Blade_number;//刀具号 , 无用
	//与下拉菜单的  ("18mm轮刀"), ("28mm?), ("40mm轮刀"),("尖刀1"),("尖刀2"),("平刀"),("蹇"),NULL
	int		   SocketCNT;	//刀 具 总数 (以前为刀座种数,为兼容, 还是Ａ袅嗽). SocketCnt
	Blade_Socket_Info_ Socket_Info[SOCKET_TOTAL_NUM+3];
	//Blade_Socket_Info_ Socket_Rang[SOCKET_TOTAL_NUM];	//范围
	Blade_Info_		   Blade_Info[BLADE_TOTAL_NUM+3];
	//Blade_Info_		   Blade_Rang[BLADE_TOTAL_NUM];  //范围

	//--------------------------
    ParaValue  PenNo;				//笔对应的sp号
	XY_Para    PenOffsetXY;			//笔屏?
	ParaValue  PenDownT;
	//float      PenMaxvel;			//笔速
    XY_Para    RedLightOffsetXY;    //红光点距笔X轴的距离,单位0.01mm
	//红光点距笔Y轴的距离,单位0.01mm long
		
	XY_Para    CameraOffsetXY;    // 单位0.01mm
	XY_Para    CameraHigh;    		// 单位0.01mm
	BOOL       bENVMODE;		 //V型刀眼开
	Penpressure penpressure[4];	//笔压控制

	unsigned int ExpandPara[EXPANDSIZE*4];  //扩展参数 70 个 bytes

	//Authorization Authorize;

} BCutterParaInfo, *pBCutterParaInfo;
//---------------------------------------------------------------------------
//********************以上是传送参数********************************************

//--------------para def------------------
//m_Para 定义
//--------------------------------------------------------------

//----------机器参数---------------------------
//----------机器参数---------------------------
typedef struct _MachinePara{
	float   Mach_Org_X;	//单位: 0.01mm
	float   Mach_Org_Y;	//单位: 0.01mm
	float 	XYfactor;		//对应 SC 后的 hpgl文件的 x,y步长因子 
	float   Xfactor;        //对应调整后的 x 0.025mm的比例因子,  (pp/0.025mm)
	float   Yfactor;		//对应调整后的 y 0.025mm的比例因子,  (pp/0.025mm)
//	float	Zfactor;		//Z步长因子,不受ScaleXY影响	(pp/0.025mm)
//	float   ufactor;		//高度比例因子(u轴）
//	float	vfactor;		//v轴
//	float	wfactor;		//w轴
//	float 	jfactor;		//j轴
//	float	kfactor;		//k轴
//	float	lfactor;		//l轴
	long  	MachineLen;		//机器长度,单位0.01mm
	long  	MachineWide;	//机器宽度,单位0.01mm
//    long  	MachineTableSize[2][2];//][20];//记录各分床相应的X值机械坐标的最大和最小范围
//	long  	MachineTableHPGL[2][2];//[20];//记录各分   值HPGL坐标的最大和最小范围
	int  	verticalerror;     //X左右轴的步长差,(保证垂直)
//	long	ZRotate;			//一周步数(单位: pps)
//---------------------------
	int 	PPT3OffsetX;
	int 	PPT3OffsetY;

}MACHINEPARA, PMACHINEPARA;

//----------运动参数-----------------------
typedef struct _MotionPara{

	//---disable set parameters--(与机型相关)--------
	float	MaxLineVel;		//最大空走速度范围,影响空走速度设定 单位：pps
	//float   MaxCuttingVel;	//最大切割速度范围,跋烨懈钏俣壬瓒?单位: pps
	//float   MaxRotateVel;	// 最 大 旋 转 速 度 (转刀速度,步进电机该速度远小于线速度)

	//------------------------------------------------
	float   TransLen;		//送料速度 units: pps
	float	TransVel;		//送料速度 单位：pps 
	float   TransT;			//完成后压料时间 units: ms
	float	MinLineVel;		//起跳速度速度 单位：pps
	float   RotateVel;	// 旋 转 速 度 pps , (转刀速度 步进电机该速度远小于线速度,由 MaxLineVel 限定 

	//---enable set parameters-----------
	//added by wuyj------初始化m_Para时需加入初始化
	float 	Cutting_Vel;	//切割速?VS  单位：pps
	float	UnCutting_Vel;	//空走速度	VS 单位：pps
	float	Start_Vel;		//抬刀速度	ZS 单位：pps
	float 	End_Vel;	// 无用  落刀速度	ZS 单位：pps
	float	Cutting_acc;	//切割加速度	AS 单位：pps/s
	float	Empting_acc;	//空呒佣?或暂停加速度)	单位：pps/s
	float   racc;	// 梯度 起始长度。Rotate_acc;		//向心加速度
	float 	racc1;	//转动加速度 PPS

	//----disable set parameters-(与机型相关)----不需要设置----
	//------added by wuyj------初始化m_Para时需加入初始化
	float	MaxLineAcc;		//最大切割或暂停加速度,影霤utting_acc的设定. 单位：pps/s
	float	MaxabsAcc;		//1G加速 (机器最大加速度),影响Empty_acc的设定.单位：pps/s
	float	MaxRotateAcc;	//最大向心加速度.单位：pps/s
	//-----复位加速度度-----------
	float	ResetAcc;


}MOTIONPARA,*PMOTIONPARA;
//-----------------DesignPara--------------
//---------设计参数-------------------
typedef struct _DesignPara{
	//与下拉菜单的行号有关，("18mm轮刀"), ("28mm轮刀"), ("40mm轮刀"),("獾1"),("尖刀2"),(""),("冲孔"),NULL
	Blade_Socket_Info_  Socket_Info[SOCKET_TOTAL_NUM+3];  //+3硎居?Pen+RedLight+Camera,  0,1,2,3 电机控制,4,5,6,7, io 4 刀,8最后一个为笔
    Blade_Info_         Blade_Info[BLADE_TOTAL_NUM+3];	// +3表示 Pen+RedLight+Camera,Pen1表刀具库未定义刀具. 8,最后为笔
	long  PlotLen;		//幅面长度,单位0.01mm
	long  PlotWide;		//幅面宽,单位0.01mm 
	//----绝对原点--留以后使用---------
	//long  MachineOrgX;		//用于验证座标系的正确性
	//long  MachineOrgY;		//复位时设为0
	//----相对原点-----------
	long  OrgOffsetX;	//相对原点
	long  OrgOffsetY;	//相对原点
	//-----笔,红光,相机--相对位置-----------
//	long  RedLightOffsetX;		//红獾憔啾蔢轴的距离,单位0.01mm
//	long  RedLightOffsetY;		//红光点距笔Y轴的距离,单位0.01mm
//	long  CameraOffsetX;		//视频 ,单位0.01mm
//	long  CameraOffsetY;		//视频 ,单位0.01mm
	long  CameraHigh;			//视, units: 0.01mm
	//----笔及平刀------
	
	long  FlatUpDownSet;  //平刀交叉量
	int   bENVMODE;		 //V型刀劭?无用)
}DESIGNPARA,*PDESIGNPARA;

typedef struct _SpecialPara{
	//---11个特殊锡----------------------
	int		 	Machine_model;		//机
	int			Head_model;			//机头型号
	int 		unusebyte;			// 兼容旧版参数 
	float 	 	MachineMaxWidth; 	//宽度: 单位：cm
	float 	 	MachineMaxLongth; 	//长度: 单位:cm 
	int 		FunControlWord;		//功能模块控制字 (控制 16 龉能模?)
	int 		FunControlWord1;	//功能模控制字 (控制 16 个能模块 )
	int 		FunControlWord2;	//功能模块控制字 (控制 16 个功能模块 )
	//步长因子范围
	float 		XYfactor;		//x,y步长因子
//	float		Zfactor;		//旋转Z ,不受ScaleXY影响	(pp/0.025mm)
//	float 		ufactor;		//高度比例蜃(u轴）
//	float 		ZRotate;		//转一圈的步数
//	float		vfactor;		//v轴
//	float		wfactor;		//w?
//	float 		jfactor;		//j轴
//	float		kfactor;		//k轴
//	float		lfactor;		//l轴
	//----序列号-------------
	char        version[15];		//14位字符串
	//--------自定义用-----
	char 		MachineName[17]; //最多16字符 
	//-------扩展特殊参数----------
	int			funcword1;  //  托 板 数 
	int			funcword2;	// 功能子号 
	int			funcword3;
	//-----------------------------
	int 		socketmodel[7];	// 4 Blade+pen+red+camera 4 机头型号 
	int 		MachineHeadCnt;	// 可配置 机头 

}SPECIALPARA, *PSPECIALPARA;


//------机器总参数-------------------
typedef struct _CutterParaInfo{

	MACHINEPARA  MachinePara; 
	MOTIONPARA	 MotionPara;
	DESIGNPARA	 DesignPara;
	bool 		 bSacc;		//Sacc加速方式
	//---刀座数-------------
	int 		BladeCNT;	// 刀具数, (以前为刀座总数). CutterServer的 BladeCNT 需转换才能到 m_Para 的 BladeCNT   
	//---需注意范围,见说明
	float		 MaterialDepth;	//>=0; 材料厚度(刀进到材料内的深度),单位0.01mm
	float		 JianShuBianjie;	//>=0; 减速度边界 单位：0.01mm
	float		 GaoDu;			//>=30 第一次落刀时离 开料表面的厚度, units: 0.01mm
	//---以下参数用于抬刀------------------------
	int 		 CurrentSpNum;		//当前sp号,用于继续切?
	int 		 CurrentSocket; 	//用于偏角 计算 ,当前刀座(只存刀,不存笔, >= 0)
	int			 CurrentBladeIndex;	//
	int 		 CurrentBladeNum;	//当前刀具,可以是笔
	int 		 CurrentGrade;		//落刀级数,手动落刀用,每次空闲时清0一次
	//---复位标志---------------------------------
	int 		 bFindXYhome;	//平面复位成功标志
	int			 bFindZhome;	//方向复位成功标志
	int			 bFindUhome;	//高度复位成功标志
	//---11个特殊参数----------------------
	int		 	Machine_model;	//机器型号
	//unsigned int	Head_model;		//机头型号
	//float 	 	MachineMaxWidth; //宽度: 单位：0.01mm
	//float 	 	MachineMaxLongth; //长度: 单位:0.01 mm
	//--步长因子范围
	//float 		BaseXYfactor;		//x,y步长因子
	float		BaseZfactor;		//旋转Z步长因子,不受ScaleXY影响	(pp/0.025mm)
//	float 		Baseufactor;		//高度比例因子(u轴）
//	float		Basevfactor;		//v轴
//	float		Basewfactor;		//w轴
//	float 		BaseZRotate;		//转一圈的步数
	//--圆弧补偿角----------
	I16 		ArcAgle; //arc compensate angle -    单位: 嵌---------
	//------------------
	I32			FileMaxX;	//文件 x 值, units: 0.01mm
	I32			FileMaxY;	//文件 y 值, units: 0.01mm
	//----最小值 ----------
	I32 		FileMinX;
	I32			FileMinY;
	//Penpressure penpressure[4];	//笔压控制
	unsigned int ExpandPara[EXPANDSIZE*4];  //扩展参数 70 个 bytes
	int 		SubPenIndex;	//刀座子索引
	//---- 4 座最大落刀深度 --------
	I16 		maxPenDownDepth[4];	// 大落刀深度 0.1mm, 最大深度 -3m ~ 3m

} CutterParaInfo,*pCutterParaInfo;

//typedef struct _MotionPara_{
//	F32 SpeedVel;
//	F32 MoveAcc;
//	F32 V0;
//	F32 Vend;
//}MovePara;
			
//-----------队卸ㄒ?---------------------------------
// wyj queue
//wyj 
// 2010.8.13 日建
//--------------------------------------------------
//---每 ,每 2 条 约 为 4ms, 圆 弧 每 3 条6ms, 队 列 0.2s(40), 0.4s(80) -----------
#define Qsize	  400 //340 //240 //120 //70	// 200	//210	//200	//40	//16	//11	//
#define QUEUELIMITTIME (0.20)	//(0.20)	//(0.2f)	//(0.12f)//120ms (0.15f)
#define GLKQUEUELIMITTIME (0.15)	//(0.25f)	//(0.18f)//120ms (0.15f)

//------------------------------------
struct cmdreg_bit{
	unsigned int value:7;
	unsigned int cmd:1;
	unsigned int reserved:8;
};

struct cmdMotionStart_bit{
	Uint_16		XYZARCON:1;    	//bit0
	Uint_16		XYZLINEON:1;
	Uint_16		UVWLINEON:1;
	Uint_16		JKLMLINEON:1;
	Uint_16		RESTARTSACC:1;
	Uint_16		SELECTSACC:1;
	Uint_16		ReloadVel:1;
	Uint_16		JKLMCLPOFF:1;
	Uint_16		rsvd:8;			//高8位无效
};

union cmdMotionStart_var{
	Uint_16		all;
	struct 		cmdMotionStart_bit BIT;
};
union Highword_com{
	Uint_16						all;
	union cmdMotionStart_var	MotionStart;	//16位
};
//------------------------------------
union dataorcmd_var{
	struct cmdreg_bit bit;
	unsigned int error_code;
	unsigned int version;
	unsigned int all;
};
struct data32_BIT_B{
	Uint_16				LOWWord;		//低16位
	union Highword_com	HighWord;		//高16?
};
union data32{
	Uint_32		all;
	struct data32_BIT_B	bit;
};

//------------命令 8 个int数据，占用16bytes-----

struct command_regs1{
	union dataorcmd_var CmdorOther; //16bit
	union data32 data1;			//32bit
	union data32 data2;			//32bit
	unsigned int savepps;       //16bit , 用做 本指令 最大 脉冲数  
	float dt;					//32bit加入t
};

//-------------128bit,16bytes 占用 22bytes-------

struct FPGAData_var1 {
	struct	command_regs1 Motioncmd1;
	struct	command_regs1 Motioncmd2;
	unsigned int 	  crc;
};

//-----------------------------------------------
struct command_regs{
	Uint_16		data[8];
	float		dt;
};

//------------FPGA数据队列（带crc码）---------
struct queue_vars{
	struct command_regs  com_queue[Qsize];  //28*Qsize 
	struct command_regs  *pHead;
	struct command_regs  *pEnd;
	//int  pHead;
	//int  pEnd;
	int_16  nLength;
};

//----------------每次发送最小单位-----------------------
struct FPGAData_var {
	struct	command_regs Motioncmd1;
	struct	command_regs Motioncmd2;
	unsigned int 	  crc;
};

//----------------每次发送最小单位-----------------------
struct FPGAData_var_P {
	struct	command_regs* pMcmd1;
	struct	command_regs* pMcmd2;
	unsigned int 	  crc;
};

//---------------------------------------------
//2010年8月17 WYJ建
//
//Fpga缁欢ㄒ?


//----------------------------------------------

//出错后的应对
struct Motor12Input_BITS{
	Uint_16 ALM1:1;		//bit0	
	Uint_16 PELS1:1; //Uint_16 OLS1:1;
	Uint_16 NELS1:1;
	Uint_16 OLS1:1;	 //Uint_16 PELS1:1;
	Uint_16 OLS2:1;	 //Uint_16 NSDSP1:1;
	Uint_16 PSDSP1:1;
	Uint_16 RD1:1;//Uint_16 INP1:1;
	Uint_16 INP1:1;//Uint_16 RD1:1;

	Uint_16 INP2:1; //Uint_16 ALM2:1;		
	Uint_16 NSDSP1:1; //Uint_16 OLS2:1;		
	Uint_16 NELS2:1;
	Uint_16 PELS2:1;
	Uint_16 PSDSP2:1;//Uint_16 NSDSP2:1;
	Uint_16 NSDSP2:1;//Uint_16 PSDSP2:1;
	Uint_16 ALM2:1; //Uint_16 INP2:1;
	Uint_16 RD2:1;
};

struct Motor34Input_BITS{
	Uint_16 RD4:1; 		//Uint_16 ALM3:1;		//bit0
	Uint_16 OLS3:1;								//bit1
	Uint_16 PSDSP3:1; 	//Uint_16 NELS3:1;
	Uint_16 PELS3:1;
	Uint_16 NSDSP3:1;
	Uint_16 NELS3:1; 	//Uint_16 PSDSP3:1;
	Uint_16 INP3:1;
	Uint_16 RD3:1;

	Uint_16 ALM4:1;		
	Uint_16 OLS4:1;		
	Uint_16 PELS4:1; //Uint_16 NELS4:1;
	Uint_16 NELS4:1; //Uint_16 PELS4:1;
	Uint_16 NSDSP4:1;
	Uint_16 PSDSP4:1;
	Uint_16 INP4:1;
	Uint_16 ALM3:1; //Uint_16 RD4:1;
};
struct Motor56Input_BITS{
	Uint_16 ALM5:1;		//bit0
	Uint_16 OLS5:1;		//bit1
	Uint_16 NELS5:1;	//bit2 
	Uint_16 PELS5:1;
	Uint_16 NSDSP5:1;
	Uint_16 PSDSP5:1;
	Uint_16 INP5:1;
	Uint_16 RD5:1;

	Uint_16 ALM6:1;		
	Uint_16 OLS6:1;		
	Uint_16 NELS6:1;
	Uint_16 PELS6:1;
	Uint_16 NSDSP6:1;
	Uint_16 PSDSP6:1;
	Uint_16 INP6:1;
	Uint_16 RD6:1;
};

// 位序：EMG,SV1,2,3,4,5,6,7 = EMG,OLS7,8,9,10,DA0A1,2
struct EmgFlagFinish_BITS{   //{emg,delayfinish,ols8,ols9,DistanceFinish,HardtriggerFinish,cmdfinish,siglefinish}; {emg,sv1,sv2,sv3,sv4,sv5,sv6,sv7};
	Uint_16 Unused_la1:1;	// bit0  OLD---Motion_Finish
	Uint_16 Unused_lb1:1;	// bit1 HardWaitFinish  等待硬触发完成  OLD---Pause
	Uint_16 LaserRangeOver:1;	// bit2DistanceFinish  等待软触发完成，距离等待结束（等到时，FPGA减去此长度，soft wait)
	Uint_16 ols10:1; 			// bit3 ols10
	Uint_16 ols9:1;				// bit4 ols9
	Uint_16 ols8:1;				// bit5 ols8
	Uint_16 ols7:1;				// bit6 ols7 电离信号
	Uint_16 Emg:1;				// bit7 Emg
	Uint_16 reserved:8;
};

struct EncoderConfigX2U_BITS{
	Uint_16 X2Udir:1;
	Uint_16 X2Upulse:1;
	Uint_16 Upcount6:1;
	Uint_16 Upcount5:1;
	Uint_16 Upcount4:1;
	Uint_16 Upcount3:1;
	Uint_16 Upcount2:1;
	Uint_16 Upcount1:1;
	Uint_16 Reserved:8;
};

struct Motor12Ctr_BITS{
	Uint_16 RES1:1;
	Uint_16 TL1:1;
	Uint_16 CLR1:1;
	Uint_16 SVON1:1;
	Uint_16 RES2:1;
	Uint_16 TL2:1;
	Uint_16 CLR2:1;
	Uint_16 SVON2:1;
	Uint_16 Reserved:8;
};


struct Motor34Ctr_BITS{
	Uint_16 RES3:1;
	Uint_16 TL3:1;
	Uint_16 CLR3:1;
	Uint_16 SVON3:1;
	Uint_16 RES4:1;
	Uint_16 TL4:1;
	Uint_16 CLR4:1;
	Uint_16 SVON4:1;
	Uint_16 Reserved:8;
};

struct Motor56Ctr_BITS{
	Uint_16 RES5:1;
	Uint_16 TL5:1;
	Uint_16 CLR5:1;
	Uint_16 SVON5:1;
	Uint_16 RES6:1;
	Uint_16 TL6:1;
	Uint_16 CLR6:1;
	Uint_16 SVON6:1;
	Uint_16 Reserved:8;
};


//{emg,sigleaccfinish,interpolationerr,saccerr,accfinish,xyz_finish,WaitStart,saccsel}
struct FpgaError_BITS{
	Uint_16 sacc_sel:1;		//bit0 saccsel
	Uint_16 WaitStart:1; //bit1 WaitStart
	Uint_16 Linear_overflow:1;//bit2 xyz_finish
	Uint_16 Sacc_overflow:1;// bit3 accfinish
	Uint_16 Sacc_ero:1;		// bit4 saccerr
	Uint_16 Pulse_ero:1;	// bit5 interpolationerr
	Uint_16 Dir_ero:1;		// bit6 sigleaccfinish
	Uint_16 Emg:1;			// bit7 emg
	Uint_16 Reserved:8;		// bit8~15
};

//IO输出方式及输出状态
struct FpgaIOstatus_BITS{
	Uint_16 Aki_bit0:1;
	Uint_16 Aki_bit1:1;
	Uint_16 Cutter2Nopwm:1;
	Uint_16 Cutter1Nopwm:1;
	Uint_16 Cutter4OutPut:1;
	Uint_16 Cutter3OutPut:1;
	Uint_16 Cutter2OutPut:1;
	Uint_16 Cutter1OutPut:1;
	Uint_16 Reserved:8;
};
//-----------------------------------------
struct EncodexData_BITS{
	Uint_16 LLword:8;
	Uint_16 LHword:8;
	Uint_16 HLword:8;
	Uint_16 HHword:8;
};
union EncodexData_var{
	Uint_32 all;
	struct EncodexData_BITS bit;
};

//----------------------------------
//struct EnCodeData_var{
//	union EncodexData_var Encode1Value;
//	union EncodexData_var Encode2Value;
//	union EncodexData_var Encode3Value;
//	union EncodexData_var Encode4Value;
//	union EncodexData_var Encode5Value;
//	union EncodexData_var Encode6Value;
//};
struct EnCodeData_var{
	I32 Encode1Value;
	I32 Encode2Value;
	I32 Encode3Value;
	I32 Encode4Value;
	I32 Encode5Value;
	I32 Encode6Value;
};

struct EnCodeRoll_var{
	Uint_16 Encode6Roll;
	Uint_16 Encode5Roll;
	Uint_16 Encode4Roll;
	Uint_16 Encode3Roll;
	Uint_16 Encode2Roll;
	Uint_16 Encode1Roll;
};

union Motor12input_var{
	Uint_16 all;
	struct Motor12Input_BITS bit;
};
union Motor34input_var{
	Uint_16 all;
	struct Motor34Input_BITS bit;
};
union Motor56input_var{
	Uint_16 all;
	struct Motor56Input_BITS bit;
};

struct MotorInput_var{
	union Motor12input_var Motor12;
	union Motor34input_var Motor34;
	union Motor56input_var Motor56;
};


union  EmgFlagFinish_var{
	Uint_16 all;
	struct EmgFlagFinish_BITS bit;
};

union EncoderConfigX2U_var{
	Uint_16 all;
	struct EncoderConfigX2U_BITS bit;
};


union Motor12Ctr_var{
	Uint_16 all;
	struct Motor12Ctr_BITS bit;
};

union Motor34Ctr_var{
	Uint_16 all;
	struct Motor34Ctr_BITS bit;
};

union Motor56Ctr_var{
	Uint_16 all;
	struct Motor56Ctr_BITS bit;
};

union FpgaError_var{
	Uint_16 all;
	struct FpgaError_BITS bit;
};

union FpgaIOstatus_var{
	Uint_16 all;
	struct FpgaIOstatus_BITS bit;
};

//----------------FPGA　数据格式--------------------------------------
struct ConfigAndIOdata_var{
	struct 	MotorInput_var			MotorInput;
	union  	EmgFlagFinish_var		EmgFinishflags;
	union 	EncoderConfigX2U_var	EncoderConfigX2U;
	union 	Motor12Ctr_var			Motor12Ctr;
	union 	Motor34Ctr_var			Motor34Ctr;
	union 	Motor56Ctr_var			Motor56Ctr;
	union 	FpgaIOstatus_var		FpgaIOStatus;		
};

struct FPGADATA_var{
	struct	EnCodeData_var 			Value;
	struct	EnCodeRoll_var 			Roll;
	union 	FpgaError_var			FpgaError;
	Uint_16							Version;
	struct  ConfigAndIOdata_var		ConfigandIO;
	bool    bValid;
	int		ErrX;
	int 	ErrY;
	int 	ErrZ;
	int		ErrU;
	int		ErrV;
	int		ErrW;
};

//------------2个io配置数据格式-------------------------------------

struct PenPressure_BITS{
	Uint_16		HLevelTime:7;	//高电平时间
	Uint_16		FaillingPressure:4;
	Uint_16		NormalPressure:5;
};
union PenPressure_var{
	Uint_16		all;
	struct PenPressure_BITS bit;
};

struct CutPressure_var{
	Uint_16					cmd;	//cmd = 8c;
	union PenPressure_var	pen3pressure;
	union PenPressure_var	pen2pressure;
	union PenPressure_var	pen1pressure;
	//union PenPressure_var	pen4pressure;
};


struct FpgaConfig1_BITS{
	Uint_16		pen1outmode:1;	//1--o,0--pwm
	Uint_16		pen2outmode:1;	//1--o,0--pwm
	Uint_16		pen3outmode:1;	//1--o,0--pwm
	Uint_16		pen4outmode:1;	//1--o,0--pwm
	Uint_16		rsvd:4;
	Uint_16		Enconder1Upcount:1;
	Uint_16		Enconder2Upcount:1;
	Uint_16		Enconder3Upcount:1;
	Uint_16		Enconder4Upcount:1;
	Uint_16		Enconder5Upcount:1;
	Uint_16		Enconder6Upcount:1;
	Uint_16		xtupulse:1;
	Uint_16		xtudir:1;
};

struct FpgaConfig2_BITS{
	Uint_16		rsvd1:8;
	Uint_16		rsvd2:2;
	Uint_16		Motor6Mode:1;	//1---步进,0---?
	Uint_16		Motor5Mode:1;	//1---步进,0---伺服
	Uint_16		Motor4Mode:1;	//1---步进,0---伺服
	Uint_16		Motor3Mode:1;	//1---步进,0---欧?
	Uint_16		Motor2Mode:1;	//1---步进,0---伺服
	Uint_16		Motor1Mode:1;	//1---步进,0---伺服
};

union FpgaConfig1_var{
	Uint_16		all;
	struct	FpgaConfig1_BITS  bit;
};

union FpgaConfig2_var{
	Uint_16		all;
	struct	FpgaConfig2_BITS  bit;
};

struct Pen4AndConfig_var{
	Uint_16		cmd;		//8d
	union PenPressure_var	pen4pressure;  //刀?
	union FpgaConfig1_var	FpgaConfig1;
	union FpgaConfig2_var	FpgaConfig2;
};

//-----------------侗势鹇涫?--------------------------
struct FPGAIOCtrl_BIT{
	Uint_16		pen1:1;		//bit0
	Uint_16		pen2:1;
	Uint_16		pen3:1;
	Uint_16		pen4:1;
	Uint_16		rsvd1:4;
	Uint_16		rsvd2:8;
};
union FPGAIOCtrl_var{
	Uint_16		all;
	struct	FPGAIOCtrl_BIT bit;
};

struct FPGAIOsCtrl_var{
	Uint_16					cmd;		//8d
	union	Motor12Ctr_var 	motr12ctrl;
	union	Motor34Ctr_var 	motr34ctrl;
	union	Motor56Ctr_var 	motr56ctrl;
	union	FPGAIOCtrl_var	pen1234ctrl;	
};



//-----------------------底层运动命令定义-----------------------
//MotionVarBlock 定义
//
//----------------typedef by motion-----------------------------

#define TONGXIANG 1	//同向
#define FANXIANG -1 //反向
#define NODECIDE  0	//不能判?



//------计算最大Sacc-------
typedef struct kSaccf{
	F32 accmax;
	F32 acc0;
	F32 acc;
	F32 v0;
	F32 vx;
	int bFirst;
	int n;		//递归深度
}SaccfVx;

//----------------------Sacc参数-------------
typedef struct SaccProfile
{
	int 	bUsed;	// 在使用 标志 ， 0---unUsed,1---StartUsed, 2---MiddleUsed
	//---- 模型 参数 ---
	F32		pauseacc;
	F32		acc; 
	F32		v0;		// 全段 起始速度 
	F32 	vt;		// 全段 起始速度 
	F64		w;		//w=pi/dtall
	F32 	S_arcs;		//整S模型所走的距离， 为 无 saccTacc时的 纯 Sacc 距离
	F64 	Sacc_T;
	F32		S_all;  // Sacc_s1 + Tacc_s + Sacc_s2 3段 距离 的和
	//--- 运动时间 参数 -----
	F64 	start_T;	//本段  起始时间
	F64 	end_T;		// 节省  计算时间 用 ,本段的最终时间
	F32 	start_S;
	F32		start_v0;	// 相当运动中的 v0 参数.  本段 起始 速度
	F32		vend;		//  保存本段的最终速度
	F64 	dt_t;		//本段 运动 总时间
	F32 	rem_S;		// 剩余 长度 (*Expand 之后的值 ), 暂停用 
	I16		n;		// 当 不递归  时. 0--- Sacc, 1---Tacc
	//---- 暂停 设 acc -----
	int bNoSetAcc; // 不 需 重设 FPGA_ACC
	int bPause; // 暂停标志, （验证 用 )

}Saccprofile;

//-----------------------圆弧插补参数------------------
typedef struct arcsacc {
	ArcPos arc;	  //圆 , 直线时, 只取其中的 Expand , xe,ye 

	Saccprofile * Sacc;  //指针 , Sacc 用 , 只做临时使用 
	Saccprofile	* Sacc2;	// 用于 保存 Sacc 终 半段 的 Sacc, 节省重复计算
	//已用
	f32 dels;			//已走过的 距离
	f32 dtall;	 		//已用过的时间

	//----当是直线时, xt,yt,zt为剩余位置值 ,圆时为 已到的位置 -----
	I32 xt;   // 下一段的 x0
	I32 yt;	  // 下一段的 Y0
	I32 zt;	  // 下一段的 Z0
	f32 anglex;	// 下一段的 angle0	// 当 前 角 

	//------new remu,remv,remw-------
	I32 remx;
	I32 remy;
	I32	remz;	// 暂 停 时 z 剩下的步数
	I32 remu;	// 暂 停 时 u 剩下的步数 
	I32 remv;	// 暂 停 时 v 剩 
	I32 remw;	// 暂 停 时 w 剩下的步数
	
}Arcsacc;


//--------------运动命令结------------------------
//---------------启动命令----------------------
struct Motionstartcmd_BIT {
	Uint_16 	XYZstart:1;		//bit0
	Uint_16		rev1:1;			//bit1
	Uint_16		UVWstart:1;		//bit2
	Uint_16		JKLMstart:1;	//bit3
	Uint_16		ReStartSacc:1;			//bit4
	Uint_16		SelSacc:1;			//bit5
	Uint_16		plstrig_en:1;	//bit6
	Uint_16		acctrig_en:1;	//bit7
	Uint_16		rsvd:8;
};

union Motionstartcmd_var{
	Uint_16		all;
	struct Motionstartcmd_BIT bit;
};
struct Motionstartcmd32{
	Uint_16		rsvd;
	union Motionstartcmd_var	Motioncmdstart;
};
//union Motionstartcmd32_var{
//	Uint_32		all;
//	struct 	Motionstartcmd32	BIT;
//};
//--------------启动命令--------------------
struct StartMotion_var{
	Uint_16							cmd;
	Uint_32							Flag8bitsAndrev16;	//union Motionstartcmd32_var    	Motioncmd;
	Uint_32							arc_r;	// 弧半径
	Uint_16							crc16;
};
//----------------圆弧起点填数-----------------
struct FillArcFirstPoint_var{
	Uint_16						cmd;
	Uint_32						arcx0;
	Uint_32						arcy0;
	Uint_16						crc16;
};

//----------------圆』蛑毕咧盏闾钍?----------------
struct FillArc2thPoint_var{
	Uint_16						cmd;
	Uint_32						arcxe;
	Uint_32						arcye;
	Uint_16						crc16;
};
//-------------------dtx,dty填数-----------------
struct FilldtXYPoint_var{
	Uint_16						cmd;
	Uint_32						dtx;
	Uint_32						dty;
	Uint_16						crc16;
};

////----------------z轴填数-----------------
//struct FillzdtXYZPoint_var{
//	Uint_16						cmd;
//	Uint_32						dtz;
//	Uint_32						XYZLen;
//	Uint_16						crc16;
//};

//----------------圆弧半径及弧长填数-----------------
//struct FillrarcsPoint_var{
//	Uint_16						cmd;
//	Uint_32						arc_r;
//	Uint_32						arcs;
//	Uint_16						crc16;
//};

//----------------dtz 路径长（弧长或线段长）填数-----------------
struct FillzandarcsPoint_var{
	Uint_16						cmd;
	Uint_32						dtz;
	Uint_32						arcs;
	Uint_16						crc16;
};


//----------------s加速填数-----------------
struct FillsaccfmaxaccPoint_var{
	Uint_16						cmd;
	Uint_32						sacc_f;
	Uint_32						saccmaxacc;
	Uint_16						crc16;
};
//----------------Sacc起点填数-----------------
struct Fillsaccx0y0Point_var{
	Uint_16						cmd;
	Uint_32						saccx0;
	Uint_32						saccy0;
	Uint_16						crc16;
};

//----------------加速度上----------------
struct Fillmaxaccminacc_var{
	Uint_16						cmd;
	Uint_32						maxacc;
	Uint_32						a0;
	Uint_16						crc16;
};

//----------------直线加速度----------------
struct Filllineacc_var{
	Uint_16						cmd;
	Uint_32						Lineacc;
	Uint_32						minvel;
	Uint_16						crc16;
};

//----------------速度上下限填数-----------------
struct Filmaxvelminvel_var{
	Uint_16						cmd;
	Uint_32						maxvel;
	Uint_32						minvel;
	Uint_16						crc16;
};

//-------------------U,V填数-----------------
struct FilldtUVPoint_var{
	Uint_16						cmd;
	Uint_32						dtU;
	Uint_32						dtV;
	Uint_16						crc16;
};
//-------------------W,uvwaxislen填数-----------------
struct FilldtWdtUVWLenPoint_var{
	Uint_16						cmd;
	Uint_32						dtW;
	Uint_32						dtUVWLen;
	Uint_16						crc16;
};

//-------------------J,K填数-----------------
struct FilldtJKPoint_var{
	Uint_16						cmd;
	Uint_32						dtJ;
	Uint_32						dtK;
	Uint_16						crc16;
};
//-------------------L,M填数-----------------
struct FilldtLMPoint_var{
	Uint_16						cmd;
	Uint_32						dtL;
	Uint_32						dtM;
	Uint_16						crc16;
};

//-------------------dtJKLMLen填数-----------------
struct FilldtJKLMLenPoint_var{
	Uint_16						cmd;
	Uint_32						dtJKLMLen;
	Uint_32						rsvd;
	Uint_16						crc16;
};
//-------------------U,C com填数-----------------
struct FilldtUCcomPoint_var{
	Uint_16						cmd;
	Uint_32						Ucom;
	Uint_32						Ccom;
	Uint_16						crc16;
};

//-------------------运动 ----------------------
union MotionCommandBlock_var{
	struct FilldtXYPoint_var		 	FilldtXYPoint;
	struct StartMotion_var				StartInterpolation;		//0x11
	struct FillArcFirstPoint_var		FillArc1thPoint;		//1
	struct FillArc2thPoint_var			FillArc2thPoint;		//2
	//struct FillzdtXYZPoint_var			FillzXYZLenPoint;		//3
	//struct FillrarcsPoint_var			FillrarcsPoint;			//4
	struct FillzandarcsPoint_var		FillzarcsPoint;
	struct FillsaccfmaxaccPoint_var		FillsaccfmaxaccPoint;	//5
	struct Fillsaccx0y0Point_var		Fillsaccx0y0Point;		//6
	struct Fillmaxaccminacc_var			Fillmaxaccminacc;		//7
	struct Filllineacc_var				FillLineacc;			//8
	struct Filmaxvelminvel_var			Filmaxvelminvel;		//9
	struct FilldtUVPoint_var			FilldtUVPoint;			//a
	struct FilldtWdtUVWLenPoint_var		FilldtWdtUVWLenPoint;	//b
	struct FilldtJKPoint_var			FilldtJKPoint;			//c
	struct FilldtLMPoint_var			FilldtLMPoint;			//d
	struct FilldtJKLMLenPoint_var		FilldtJKLMLenPoint;		//e
	struct FilldtUCcomPoint_var			FiledtUCcom;			//0x2c
	struct command_regs1				FPGACmd_format;
};																

//------------运动控制数据----------------------------------
//--------------------------
struct Motionvar_block{
	//命令
	Uint_8	cmd ;			//8bit  无符号数		
	Uint_32	maxvel;			//21bit 无攀?2097152
	U32		revervel; //absmaxvel;		//绝对最笏俣?
	//xyz arc co
	int_32	arcx0;			//24bit 带符号数<8388608
	int_32  arcy0;		 	//24bit 带符号?8388608
	
	int_32 	arcxe;			//24bit 带符号数<8388608 
	int_32	arcye;			//24bit 带符号数<8388608 
	int_32	dtx;			//24bit 带符号数<8388608		
	int_32	dty;			//24bit 带符号数<8388608
	int_32  dtz;			//24bit 带符号数<8388608
	Uint_32	arcs;			//24bit 无符号数<16777216 
	//coordinate
	int_32	dtU;			//24bit 带符号数<8388608
	int_32	dtV;			//24bit 带符号?8388608 	
	int_32	dtW;			//24bit 带符号数<8388608 	
	//acc  vel
	int_32	saccfirstPx;	//21bit 带符号数<1048576
	int_32	saccfirstPy; 	//21bit 带符攀?1048576
	F32		sacc_f ;		//24bit 无符号数<16777216
	Uint_32	maxacc;			//21bit	无符号数<2097152
	int_32	acc;		//21bit	带符号数<1048576
	Uint_32	vv0;		//21bit 无符号<2097152
	Uint_32 arc_r ;				//24bit 无符号数<16777216
//	int 	bArcaddx;		// x 加/减  只对弧有效
//	int 	bArcaddy;		// y 加/减  只对弧有效
	int  	plstrig_en;		// 脉冲触发 允许
//	int     acctrig_en;		// 加速度触发 允许
//	Uint_32	maxacc;			//21bit	无符号数<2097152
//	int_32	acc;		//21bit	带符号数<1048576
//	Uint_32	vv0;		//21bit 无符号<2097152
//	Uint_32 arc_r ;				//24bit 无符号数<16777216

	//axis len
	Uint_32	dtXYZLen;
	//-------运动参数-------------------------------
//	U32		CurveAcc;		//
//	U32		CurveVacc;		//圆线速度对应的的向
	F32		bbixy;			// sxy / sxyz 的比值 
	//------以下4参数需重新使用或禁止---易混乱-----
	U16		bbixy_b;		// sxy / sxyz 的比值 有 效 
//	U32		ArcCutVel;		//圆弧切割速度(在使用)
	U32		PathCutVel;		//自由曲线速度(未用)
	U32		LASER_PWR;		// 激光

	
	struct CutPressure_var		CutterPressures;	//刀压123
	struct Pen4AndConfig_var	Pen4AndFPGAConfig;	//刀压4及FPGA配置
	struct FPGAIOsCtrl_var		FPGAIOsCtrl;		//IO口控制
	union  Motionstartcmd_var	InterpolateCtr; 	//插补控制位
	

	//-----------
	//f32		minSacc_T;			//最小sacc时?s)
	//U32		maxSacc_F;			//最大sacc频率
	//U32		minvel;
	//-------当前座标----------
	I32		AbsX;
	I32		AbsY;
	I32		AbsZ;
	I32		AbsU;
	I32		AbsV;
	I32		AbsW;
	//-----  幅宽------------------
	U32		MachineLen;
	U32		MachineWide;
	U32		MachineHigh;

	//------暂停　取消-----------------
	int 	SpNum;	//笔号
//	bool	PauseKey;
//	bool	CancelKey;
//	bool 	PauseStatus;
	//-------俣?---------------
	float   Vel;
//	float   pauseacc;
	

	//------------圆弧及直线,圆线型-----------------
	int	bSelLine;

	//-----------emg反向-pause反向-----------------
	u16		EmgRev;  //bit0---急停方?bit1----
	//-----------方向值,用于FPGA方向信拍祷?----
	u16     Dirrev;	 //bit0-----Motor0, ... bit5----M5,bit9----Motor9,bit10-bit15 空
	//------------方向，反--------------
	//方向值
	I16		DirX;
	I16		DirY;
	I16		DirZ;
	I16		DirU;
	I16		DirV;
	I16		DirW;
	//反向补 
	U16		Sxy;
	U16		BacklashY;
	U16		BacklashZ;
	U16		BacklashU;
	U16		BacklashV;
	U16		BacklashW;
	//机
	bool	bSuppress;		//振动开舯曛
	//float	ReversTime;		//反向时间
	//float	ForwardTime;	//正向时间
};
	
	
//--------------短格式启动命令格式-----------------------------------
//------不能通过 command_reg1结构体-----------------
//------------------------------------
union Fill16H_var{
	Uint_16						arcx0;
	Uint_16						arcy0;
	Uint_16						arcye;
	Uint_16						dtz;
	Uint_16						dtx;
	Uint_16						dty;
	Uint_16						dtu;
	Uint_16						dtv;
};

union Fill16L_var{
	Uint_16						rsvd;
	Uint_16						arcxe;
	Uint_16						r;
	Uint_16						dtz;
	Uint_16						dtw;
};
//-----------------------------------------
struct Fill32d_word{
	union	Fill16L_var			LowWord;
	union 	Fill16H_var			HighWord;
};
union  Fill32d_var{
	Uint_32						all;
	struct Fill32d_word			BIT;
};

//--------------短启动命令--------------------
struct shortStartMotion_var{
	Uint_16						cmd;		//8bit命令
	Uint_32						AxisLenAndMotioncmd;	//20bit轴长
	Uint_32						maxvel;		//20bit最大速度
	Uint_16						crc16;
	F32							dt;
};
//----------------短  -----------------
struct shortFillArc1_var{
	Uint_16						cmd;
	union Fill32d_var			arcx0;
	union Fill32d_var			arcy0xe;
	Uint_16						crc16;
	F32							dt;
};
//----------------短圆弧填数2-----------------
struct shortFillArc2_var{
	Uint_16						cmd;
	union Fill32d_var			arcye;
	union Fill32d_var			dtz_r;
	Uint_16						crc16;
	F32							dt;
};
//----------------XYZ直线插补填数-----------------
struct shortFillxyzLine_var{
	Uint_16						cmd;
	union Fill32d_var			dtx;
	union Fill32d_var			dtyz;
	Uint_16						crc16;
	F32							dt;
};
//----------------UVW直线插补填数-----------------
struct shortFilluvwLine_var{
	Uint_16						cmd;
	union Fill32d_var			dtu;
	union Fill32d_var			dtvw;
	Uint_16						crc16;
	F32							dt;
};
//----------------JKLM直线插补填数1-----------------
struct shortFilljklmLine1_var{
	Uint_16						cmd;
	Uint_32						dtJ;	//24bit
	Uint_32						dtK;	//24bit
	Uint_16						crc16;
	F32							dt;
};
//----------------JKLM直线插补填数2-----------------
struct shortFilljklmLine2_var{
	Uint_16						cmd;
	Uint_32						dtL;	//24bit
	Uint_32						dtM;	//24bit
	Uint_16						crc16;
	F32							dt;
};

//-------------------短运动命令----------------------
union MotionShortCommandBlock_var{
	struct shortStartMotion_var		shortStartMotion;
	struct shortFillArc1_var		shortFillArc1;
	struct shortFillArc2_var		shortFillArc2;
	struct shortFillxyzLine_var		shortFillxyzLine;
	struct shortFilluvwLine_var		shortFilluvwLine;
	struct shortFilljklmLine1_var	shortFilljklmLine1;
	struct shortFilljklmLine2_var	shortFilljklmLine2;
	struct command_regs1			fpgacmd;
};

//--------------------------------------------
typedef struct _Bkmstr{
	long Head1YCoor;
	long Head2YCoor;
	long HeadOffsetYpps;
	int ParkedMainindex; // 旋转方向用 
	int ParkedSubindex;	 // 旋转方向用 
}BkmCoor,*pBkmCoor;

typedef struct _CurveTz{ // 曲线特征 参数 
	int maxStart;
	int maxPvelindex;	// 中间点序号 
	int minPvelindex; 	// 终点序号
	int maxFind;
	int minFind;
	int bFind;  // 0--未找到, 1,2 返回无意义. 3,4  返回 pM 的位置点. 5,6,7,8 返回 无意义, 9 返回 匀速, 其它无意义 
	int bEnd;	// 尾 
	F32 v0;		// 起始速度 
	F32 maxPvel; // 中间速度 
	F32 minPvel; // 终端速度 
	F32 maxPsx;	// 最大加速度距离 
	F32 minPsx;	// 最大跛倬嗬
	F32 sx;

}CurveTz;

//----------- 激光 移动 出 光
typedef struct _PointLaserMove{
	int bLaserUsed; // 需移动 出光
	int bFixPoint;  // 位置固定标志
	I32 Dx;	 //移动距离
	I32 Dy;  // 移动距离
}PointLaserMove;


//typedef struct _waitT{
//	int t1;	// unit: 10ms
//	int t2;
//	int t3;
//	int CtrIOID;
//}waitIO;

//----------- 梯度 定义 ---------
typedef struct _TiDuVt_{
	F32  maxVel    ;		// 梯度的最大速度  pps
	F32  StartDistance ;	// 梯度的起始距离  pps
	F32  StartVel		;	// 梯度的起始速度  pps  百分比
	F32  EndDistance	;	// 梯度的结束距离  pps
	F32  EndVel		;		// 梯度的结束速度  pps  百分比
	F32  acc1;				// 超始加速度
	F32  acc2; 				// 结束加速度
	F32  Scal1;				// 起始比
	F32  Scal2;				// 结束比
	F32	 T1;				//
	F32  T2;				//
	int  bYun;				// 以 StartVel 匀速
} TiDuVar_vel;

typedef struct _TiDuPw_{
	F32  maxPwr    ;		// 最大功率比 千分比
	F32  StartDistance ;	// 梯度的起始距离  pps
	F32  StartPwr		;	// 梯度的起始速度  pps 千分比
	F32  EndDistance	;	// 梯度的结束距离  pps
	F32  EndPwr		;		// 梯度的结束速度  pps 千分比
	//F32  Scal1;				// 起始 比
	//F32  Scal2;				// 结束 比
	U32  fxhz;				// 频率
	F32  maxVel;			// 最大功率对应的速度

	int bDot ;				// 扫描模式
	int bFixmode;			// 功率固定不变
	U16 laserPwr ; 			// 激光扫描功率 , 万分比
	//U16 minPwr;		// 最小起始功率 百分比

} TiDuVar_Pwr;





//-----------------------------------------------------------
//#define MangleK					zRotate
#define zRotate 				GetZRotate() //m_Para.MachinePara.ZRotate 		//蝗Φ?步数
//#define zRotate 				m_Para.MachinePara.ZRotate 		//一Φ?步?
#define zFactor 				GetCurrentZfactor()
#define MachineMaxVel			5000000.0 //m_Para.MotionPara.MaxLineVel	//机器最大速度
//extern F32 MachineCutting_Vel,MachineUnCutting_Vel,MachineCutting_acc,MachineEmpty_acc;
#define MachineUnCutting_Vel 	TiDu_Vt_E.maxVel //m_Para.MotionPara.UnCutting_Vel
#define MachineCutting_Vel 		TiDu_Vt.maxVel // m_Para.MotionPara.Cutting_Vel
//#define MachineStart_Vel		m_Para.MotionPara.Start_Vel
//#define	MachineEnd_Vel			m_Para.MotionPara.End_Vel
#define	MachineCutting_acc		TiDu_Vt.acc1 // 起始加速度， m_Para.MotionPara.Cutting_acc
#define	MachineEmpty_acc		TiDu_Vt_E.acc1  //m_Para.MotionPara.Empting_acc
//#define MachineRotate_acc	    m_Para.MotionPara.racc //向心加速度, 初始化 用 , 由 机型 ， 切割 模式 定
//#define MachineRollacc			m_Para.MotionPara.Rotate_acc1  //旋转加速度
//#define MachineMinVel			m_Para.MotionPara.MinLineVel
#define MachineRollVel			m_Para.MotionPara.RotateVel 	//旋转速
#define MachineMaxAcc			m_Para.MotionPara.MaxLineAcc	//MaxabsAcc	//最大加速度MaxLineAcc
//#define MachinePauseAcc			m_Para.MotionPara.MaxLineAcc // 暂停用的加速度
#define MachineResetAcc			m_Para.MotionPara.ResetAcc
//#define MachineResetDecAcc		m_Para.MotionPara.MaxLineAcc*3.5
#define FileMaxx				m_Para.FileMaxX
#define FileMaxy				m_Para.FileMaxY
#define FileMinx				m_Para.FileMinX
#define FileMiny				m_Para.FileMinY
//#define ManualDecAcc			(m_Para.MotionPara.MaxLineAcc*2.0)
#define MachineModel 			SpecialPara.Machine_model			//机型
//#define STARTVEL	 			MINVEL //m_Para.MotionPara.MinLineVel	//起跳速度
//#define DEFINEMINVEL			m_Para.MotionPara.MinLineVel	//起跳速度
#define RESETVEL				200.0			//复位0.2m/s
#define MachineOrgx				0  //m_Para.MachinePara.Mach_Org_X  //机械原点 0.01mm
#define MachineOrgy				0  //m_Para.MachinePara.Mach_Org_Y
#define MachineHeadModel		SpecialPara.Head_model				//机头型号
#define BladeCnt				m_Para.BladeCNT			//刀 具 数
//------ 1 处保存, PenUpDown_A --------------------
#define CurrentDownGrade		m_Para.CurrentGrade			//落刀级数 , 由 PenUpDown_A 保存
//----- 4 处会保存,ChangeSocketBySocket_A, ChangeSocketBySpx_A,ChangeToRedLightPos,FindMachineHome_A-------------
#define CurrentSPx				m_Para.CurrentSpNum			//当前sp号  切换刀具 ChangeSocketBySocket_A 或 切换成红光 ChangeToRedLightPos 时保存, 与刀具号同步
#define CurrentIndex			m_Para.CurrentBladeIndex	//当前刀索引号  切换刀具 或 切换成红光时保存, 与刀具号同步
#define currentBladeNum			m_Para.CurrentBladeNum		//当前刀具号, 切换刀具 ChangeSocketBySocket_A 或 切换成红 ChangeToRedLightPos 光时保存
#define CurrentSocketNo			m_Para.CurrentSocket		//当前 主 刀座号,切换刀具 ChangeSocketBySocket_A 或 切换成红光 ChangeToRedLightPos时保存,数字化仪 保存 (IOPenDown   验证,出错则保存)
#define CurrentSubIndex			m_Para.SubPenIndex 			// 与 当前刀座号 同时保存

//-------------------------------
#define bZreset				m_Para.bFindZhome
#define bXYreset			m_Para.bFindXYhome
#define bUreset				m_Para.bFindUhome
#define OffsetX				m_Para.DesignPara.OrgOffsetX
#define OffsetY				m_Para.DesignPara.OrgOffsetY
#define PlotLength			m_Para.DesignPara.PlotLen	//机器设定长
#define PlotWidth			m_Para.DesignPara.PlotWide	//机器设定宽
#define Trans_len			m_Para.MotionPara.TransLen
#define Trans_vel			m_Para.MotionPara.TransVel
#define Trans_t				m_Para.MotionPara.TransT
#define PreCut				m_Para.DesignPara.Blade_Info[CurrentIndex].Pre_cut	//mm
#define PosCut				m_Para.DesignPara.Blade_Info[CurrentIndex].Post_cut	//mm
#define UpOverCut			m_Para.DesignPara.Blade_Info[CurrentIndex].UpSet	//pps
#define DownOverCut			m_Para.DesignPara.Blade_Info[CurrentIndex].DownSet	//pps
#define SocketHead(A)		SpecialPara.socketmodel[A]
#define SCZRESETVEL			10000l	//SC 轴
//-------------------------------------------------------------------------------

//------------motion para define------------
#define ABSVEL		5000000L 	// 最大 速度  ABSVEL
#define MAbsMaxvel 	5000000L	//MotionVarBlock.absmaxvel
#define MaxMa   MotionVarBlock.maxacc
#define	Ma 		MotionVarBlock.acc    //line acc
#define Mv0	 	MotionVarBlock.vv0
//#define	Mminv 	MotionVarBlock.minvel
#define	MPause 	(m_Pause || Fun_Pause )                //MotionVarBlock.PauseKey
#define	MCancel	m_bStop                 //MotionVarBlock.CancelKey
#define	Mdx 	MotionVarBlock.dtx
#define	Mdy 	MotionVarBlock.dty
#define	Mdz 	MotionVarBlock.dtz
#define	Mdu 	MotionVarBlock.dtU
#define	Mdv 	MotionVarBlock.dtV
#define	Mdw 	MotionVarBlock.dtW
//#define	Mdj 	MotionVarBlock.dtJ
//#define	Mdk 	MotionVarBlock.dtK
//#define	Mdl 	MotionVarBlock.dtL
//#define	Mdm 	MotionVarBlock.dtM
#define	Mvt 	MotionVarBlock.maxvel
#define Mxyz	MotionVarBlock.dtXYZLen
//#define Muvw	MotionVarBlock.dtUVWLen
//#define Mjklm	MotionVarBlock.dtJKLMLen

//#define MVxy	MotionVarBlock.currentvel_xyz
//#define MVuvw	MotionVarBlock.currentvel_uvw
//#define MVjklm	MotionVarBlock.currentvel_jklm

//#define Absx	ConvertPNAbsXcoorToMachinePoint(MotionVarBlock.AbsX)
#define Absx_val MotionVarBlock.AbsX
#define Absx	Absx_val
#define Absy	MotionVarBlock.AbsY
#define Absz	MotionVarBlock.AbsZ
#define Absu	MotionVarBlock.AbsU
#define Absv	MotionVarBlock.AbsV
#define Absw	MotionVarBlock.AbsW
//#define Absj	MotionVarBlock.AbsJ
//#define Absk	MotionVarBlock.AbsK
//#define Absl	MotionVarBlock.AbsL
//#define Absm	MotionVarBlock.AbsM

//int  	plstrig_en;		// 脉冲触发 允许
//int     acctrig_en;		// 加速度触发 允许
#define SetAccTrigger(A)	MotionVarBlock.acctrig_en = A

//#define Pausex	MotionVarBlock.PausePointX
//#define Pausey	MotionVarBlock.PausePointY
//#define Pausez	MotionVarBlock.PausePointZ
//#define Pauseu	MotionVarBlock.PausePointU
//#define Pausev	MotionVarBlock.PausePointV
//#define Pausew	MotionVarBlock.PausePointW
//#define Pausej	MotionVarBlock.PausePointJ
//#define Pausek	MotionVarBlock.PausePointK
//#define Pausel	MotionVarBlock.PausePointL
//#define Pausem	MotionVarBlock.PausePointM
//#define PauseVel MotionVarBlock.Vel
//#define PauseAcc MotionVarBlock.pauseacc
#define PauseSp MotionVarBlock.SpNum

//#define MaxSacc MotionVarBlock.acc	/*　与Ma同*/
#define Saccx0	MotionVarBlock.saccfirstPx
#define Saccy0	MotionVarBlock.saccfirstPy
#define Sacc_F	MotionVarBlock.sacc_f
//#define Mmaxvel MotionVarBlock.absmaxvel
//间隙
#define MSxy MotionVarBlock.Sxy
//方向
#define Mdirx	   MotionVarBlock.DirX
#define Mdiry	   MotionVarBlock.DirY
#define Mdirz	   MotionVarBlock.DirZ
#define Mdiru	   MotionVarBlock.DirU
#define Mdirv	   MotionVarBlock.DirV
#define Mdirw	   MotionVarBlock.DirW
//#define Mdirj	   MotionVarBlock.DirJ
//#define Mdirk	   MotionVarBlock.DirK
//#define Mdirl	   MotionVarBlock.DirL
//#define Mdirm	   MotionVarBlock.DirM
//一圈的步
//#define MangleK	   MotionVarBlock.AngleK
//#define McurveVacc MotionVarBlock.CurveVacc  	//向心加俣
//#define McurveAcc  MotionVarBlock.CurveAcc		//圆弧加速度
//圆弧
#define Marcx0	   MotionVarBlock.arcx0
#define Marcy0	   MotionVarBlock.arcy0
#define Marcxe	   MotionVarBlock.arcxe
#define Marcye	   MotionVarBlock.arcye
#define Mdz		   MotionVarBlock.dtz
#define Mr	   	   MotionVarBlock.arc_r
#define Marcs	   MotionVarBlock.arcs

//--------------------------------------------------

typedef int (* DataParaExchangeInt)(unsigned int *,unsigned int *,bool wr);   //DataParaExchange
typedef int (* DataParaExchangeFloat)(float *,unsigned int *,bool wr);
typedef void (*keyRPS)(ELEMENT *pKey);

typedef  struct {
  unsigned int  *RefHighChAddr;       // Channel Address For RefHigh
  unsigned int  *RefLowChAddr;        // Channel Address For RefLow
  unsigned int  *Ch0Addr;             // Channel 0 Address
  unsigned int  Avg_RefHighActualCount; // Average Actual RefHigh Count (Q0)
  unsigned int  Avg_RefLowActualCount;  // Average Actual RefLow  Count (Q0)
  unsigned int  RefHighIdealCount;   // Ideal RefHigh Count (Q0)
  unsigned int  RefLowIdealCount;    // Ideal RefLow  Count (Q0)
  unsigned int  CalGain;             // Calibration Gain   (Q12)
  unsigned int  CalOffset;           // Calibration Offset (Q0)
                               // Store Calibrated ADC Data (Q0):
                               // Simultaneous   Sequential
                               // ============  ============
  unsigned int  ch0;                 //      A0            A0
  unsigned int  ch1;                 //      B0            A1
  unsigned int  ch2;                 //      A1            A2
  unsigned int  ch3;                 //      B1            A3
  unsigned int  ch4;                 //      A2            A4
  unsigned int  ch5;                 //      B2            B0
  unsigned int  ch6;                 //      A3            B1
  unsigned int  ch7;                 //      B3            B2
  unsigned int  ch8;                 //      A4            B3
  unsigned int  ch9;                 //      B4            B4
//  unsigned int  ch10;                //      A5            B2
//  unsigned int  ch11;                //      B5            B3
//  unsigned int  ch12;                //      A6            B4
//  unsigned int  ch13;                //      B6            B5
//  unsigned int  ch14;                //      A7            B6
//  unsigned int  ch15;                //      B7            B7
  }ADC_CALIBRATION_DRIVER_VARS;


 //-----------------------------
  typedef struct _ExternalEEprom_Sturct{
    int bUsed;
    int EEpromIndex;
    unsigned int data[8];
  }ExternalEEpromStruct;

#define bSoftWaitFinish (bLaserOn & (1L<<14))
#define bHardWaitFinish (bLaserOn & (1L<<13))
#define SetSoftWaitFinish(A) SetBits(&bLaserOn,14,A,1)
#define SetHardWaitFinish(A) SetBits(&bLaserOn,13,A,1)

  typedef  struct _FilebreakPoint{
  	int LastCharater;
  	int LastCommand;
  	int m_bComma;
  	HpglLine Hpglpos;
  	HpglLine Hpglpos1;
  	int PageNo;
  	unsigned char * dataHead;
  	int bFilehigh;
  }FilePoint;



#endif
//------------------End--------------------------------
//------------------End--------------------------------
//------------------End--------------------------------
//------------------End--------------------------------
//------------------End--------------------------------
//------------------End--------------------------------
//------------------End--------------------------------
//-------------e-----End--------------------------------
//------------------End--------------------------------
