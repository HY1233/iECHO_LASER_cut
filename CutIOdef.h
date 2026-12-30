//机型选择
#include "include\cutter.h"

#ifndef CUTIODEF_H
#define CUTIODEF_H

//------------------------------
#define MAXHIGHPPSERR		12	// 最大高误差
#define MAXROTATEPPSERR		8	// 最大 旋转误差 

//----------- ADC 定义 ------------------
#define ADCA0CH0 AdcBlock[70]				// ada0  KAI
#define ADCB0CH0 AdcBlock[71]				// adb0
#define ADC_REF_HI_CH 	AdcBlock[72]	// ada1   2.475 ==> ADCVAL = 2.475v/3.0v * 4096 = 3379
#define ADCB1CH1 AdcBlock[73]				// adb1
#define ADC_REF_LOW_CH 	AdcBlock[74]	// ada2	  1.2375==> ADCVAL = 1.2375V/3.0V * 4096 = 1689
#define ADCB2CH2 AdcBlock[75]				// adb2
#define ADCA3CH3 AdcBlock[76]				// ada3  3.3v
#define ADCB3CH3 AdcBlock[77]				// adb3
#define ADCA4CH4 AdcBlock[78]				// ada4	 0v
#define ADCB4CH4 AdcBlock[79]				// adb4
//#define AKI_VAL	 AdcVal.ch0					// KAI 采样值
//------------------------------
// bEnIntelligence 定FPGA版本，在旋转时或需操作Z轴时需禁止AKI时使用bSoftAki_en，m_Para.ExpandPara[57] 用户设置的参数
//#define bSOFTAKI_EN ( bEnIntelligence && bSoftAki_en && m_Para.ExpandPara[57]&0x80)	// 刀智能  允许 开关
//#define bSOFTAKI_EN1 ( bEnIntelligence && m_Para.ExpandPara[57]&0x80)	// 刀智能  允许 开关


//---------------------------
#define ANGLE_ERR 0.07		// 4.0 度 
//---------------------------------------------------
#define BKM3 		(SpecialPara.funcword2 & 0x03) != 1  // BKM3 低 2位 
#define TK3S 		((SpecialPara.funcword2 & 0x03) == 1)  // TK3S 低 2位
//#define IsBlade2to2 (m_Para.ExpandPara[152])  			// 第 2 机头 在 第 2 对刀 点对 刀  
#define GLS  		(SpecialPara.funcword2 & 0x03) == 1  // GLS 低 2位
#define GLT  		(SpecialPara.funcword2 & 0x03) == 2  // GLT 低 2位

//CardModel = ((SpecialPara.funcword2 >> 2) & 0x03);	// 0 --单机,1--主, 2--从, 3--未定义
//#define bLianDong 	MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL1
//#define MutexIn  	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.INP1	//GLSC--雷达 限速IO1 低	//OLD: MutexIn 与 MutexOut 反向 互 斥 通信 输 入
//#define MutexIn_1  	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.INP2	//GLSC--雷达 限速IO2 高      //OLD:  互 斥 输 入
//#define MutexOut_1 	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4 // 互 斥 输 出
//#define MutexOut_1IO 	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.TL4 // 互 斥 输 出  
//#define MutexOut 	MotionVarBlock.FPGAIOsCtrl.motr34ctrl.bit.CLR4	//TL6 			// 互 斥 通信 输 出
//-------------------------------------------
//#define _WYJDEBUG_
//#define SIXMOTORS
#define NOBACKLASH  //无间隙补偿

//重启Sacc
#define ReStartSacc()	do{ MotionVarBlock.InterpolateCtr.bit.SelSacc=1; MotionVarBlock.InterpolateCtr.bit.ReStartSacc = 1; }while(0)
//设为Sacc
#define SetSacc(A)		do{ MotionVarBlock.InterpolateCtr.bit.SelSacc=A; if(A) MotionVarBlock.InterpolateCtr.bit.ReStartSacc = 1; }while(0)
//#define SelSacc()		MotionVarBlock.InterpolateCtr.bit.SelSacc=1


//----气域-------------
#define MINQIYU  20
#define MAXQIYU  900

//SK机器用
#define TIMEOVER		21
#define GETHOMEZ		22
#define REGETHOMEZ		23		//已检测到，不需要再检测
#define TRANSPOSITION   24		//要求继续传送指令
#define GETHOME0		25		//找到home0距离
#define	GETHOME1		26		//找到home1距离


#define QUICKRESETMINDISTANCE	1100L
#define QUICKRESETMAXDISTANCE	3000L
#define HOLERSIZE		300		//700		//孔径大小
#define SKBLADEANGLE	0      //-4000	//复位夹角

//#ifdef BK_MACHINE_SELECT
//  #define PathAcc_K	1.2  //1.5
//#else
  #define PathAcc_K	1.5		/*自由曲线加速度比,越大则加速度越小*/
//#endif

//#define QUEUELIMITTIME (0.25f)//(0.15f) //type_def 中有定义

#define TESTDATASIZE 20


#define ZCHANGTOOLACC       (25000)  //0.1g  //找刀原点加速度



#define MINACC		1000.0			//1k 最小加速度
//#define PI 			 3.1415926
//#define REVERSTIME 	 0.005  //5ms
//#define FORWARDTIME  0.020	//20ms
//#define SetMaxAcc     SetMinAcc
//#define SetSacc_acc   SetSacc_f
//#define TOOLUPSPEED1  220000l	//PENMAXV     //190000L	//空走速度
//#define TOOLUPSPEED   220000l	//PENMAXV    //190000L	//抬笔走速度
//#define TOOLDOWNSPEED 200000l	//ROLLMAXV   //160000L   //笔落下速度


//电机运动方向定义
//#define DIRFORX1  	1		//X1轴方向
//#define DIRFORY  	0		//Y轴方向
//#define DIRFORZ  	0		//Z轴方向
//#define DIRFORU	  	0		//U轴方向,联动时U为X2轴，此时U方向=(DIRFORU) ? !((NOTDIRX2)? !DIRFORX:DIRFORX1):((NOTDIRX2)? !DIRFORX:DIRFORX1)
#define NOTDIRX2  	0		//X2轴方向

//编码方向
#define ENCODEDIRX   	1
#define ENCODEDIRY	 	1
#define ENCODEDIRZ	 	0
#define SCENCODEDIRU   	0
#define SKENCODEDIRU   	1

//SK就绪信号
#define ReadyX		(FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.RD1)
#define ReadyY		(FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.RD2)
#define ReadyZ		(FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.RD3)
#define ReadyU		(FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.RD4)


//----added by wuyj 2012.06.22--------------------
#define OUT20	DspIOBlock.X020 // HEAD SELECT 2
#define OUT12	DspIOBlock.X012 // HEAD SELECT 1
#define OUT24	DspIOBlock.X024	// NEW HEAD SELECT 1 , 取代 XO12, XO12 变为 CANTXA 

//-------------------------------------------
#define XO5 GpioDataRegs.GPADAT.bit.GPIO12
#define XO6 GpioDataRegs.GPADAT.bit.GPIO13
#define XO7 GpioDataRegs.GPADAT.bit.GPIO14
#define XO8 GpioDataRegs.GPADAT.bit.GPIO15
#define XO9 GpioDataRegs.GPADAT.bit.GPIO16
#define XO10 GpioDataRegs.GPADAT.bit.GPIO17
#define XO11 GpioDataRegs.GPADAT.bit.GPIO18  // CANRXA 以前 SSB1
#define XO12 GpioDataRegs.GPADAT.bit.GPIO19  // CANTXA 以前 HEAD SELECT 1
#define XO13 GpioDataRegs.GPADAT.bit.GPIO20
#define XO14 GpioDataRegs.GPADAT.bit.GPIO21

#define STATUSLED1 GpioDataRegs.GPBDAT.bit.GPIO32  // 绿灯
#define STATUSLED2 GpioDataRegs.GPBDAT.bit.GPIO33	// 红灯 
#define XO21 GpioDataRegs.GPBDAT.bit.GPIO34    // 做为辅助送料方向
#define XO24 GpioDataRegs.GPBDAT.bit.GPIO35   // P148, 换 XO12 
#define XO23 GpioDataRegs.GPBDAT.bit.GPIO36   // P145, 换 XO11 
//---------------------------------- GPIO37	----Xram CE 片选信号 
//---------------------------------- GPIO38   ----Xram WE 写信号 
//---------------------------------- GPIO39   ----Xram ADDR16
//---------------------------------- GPIO40   ----Xram ADDR0
//---------------------------------- GPIO41   ----Xram ADDR1
//---------------------------------- GPIO42   ----Xram ADDR2
//---------------------------------- GPIO43   ----Xram ADDR3
//---------------------------------- GPIO44   ----Xram ADDR4
//---------------------------------- GPIO45   ----Xram ADDR5
//---------------------------------- GPIO46   ----Xram ADDR6
//---------------------------------- GPIO47   ----Xram ADDR7
#define XO22 GpioDataRegs.GPBDAT.bit.GPIO48  //XO22 走料 毛毡送料纠偏。 SK,BK,TK振动刀降速， GLK---再覆膜 
#define XO15 GpioDataRegs.GPBDAT.bit.GPIO49	 // 吸尘器(手动)  , Glk--->冰枪 
#define XO16 GpioDataRegs.GPBDAT.bit.GPIO50	 //走料辅助电机
#define XO17 GpioDataRegs.GPBDAT.bit.GPIO51  //压料电磁阀 
#define XO18 GpioDataRegs.GPBDAT.bit.GPIO52	 //主动轮转刀,气动振动 ,GLK--钻孔起动
#define XO19 GpioDataRegs.GPBDAT.bit.GPIO53	 //气泵  0--->开气泵  1--->关气泵
								// GPIO54-----EEPROM  SI
								// GPIO55-----EEPROM  SO
								// GPIO56-----EEPROM  CLK
								// GPIO57-----EEPROM  CS
								// GPIO58-----FPGA->INTER 中断 (输入)
								// GPIO59-----FPGA->RESET
								// GPIO60-----FPGA->CHK_ERROR
#define XO20 GpioDataRegs.GPBDAT.bit.GPIO61  //MOTOR_SELECTOR2(4机头准备), 以前SK为红光,SC未用, HEAD SELECT 2


//#define XO5CLR GpioDataRegs.GPACLEAR.bit.GPIO12	= 1
#define XO6CLR GpioDataRegs.GPACLEAR.bit.GPIO13	= 1
//#define XO7CLR GpioDataRegs.GPACLEAR.bit.GPIO14	= 1
#define XO8CLR GpioDataRegs.GPACLEAR.bit.GPIO15	= 1
#define XO9CLR GpioDataRegs.GPACLEAR.bit.GPIO16	= 1
#define XO10CLR GpioDataRegs.GPACLEAR.bit.GPIO17	= 1
#define XO11CLR GpioDataRegs.GPACLEAR.bit.GPIO18	= 1
#define XO12CLR GpioDataRegs.GPACLEAR.bit.GPIO19	= 1
#define XO13CLR GpioDataRegs.GPACLEAR.bit.GPIO20	= 1
#define XO14CLR GpioDataRegs.GPACLEAR.bit.GPIO21	= 1
//#define XO15CLR GpioDataRegs.GPBCLEAR.bit.GPIO49	= 1
#define XO16CLR GpioDataRegs.GPBCLEAR.bit.GPIO50	= 1
#define XO17CLR GpioDataRegs.GPBCLEAR.bit.GPIO51	= 1
#define XO18CLR GpioDataRegs.GPBCLEAR.bit.GPIO52	= 1
#define XO19CLR GpioDataRegs.GPBCLEAR.bit.GPIO53	= 1
#define XO20CLR GpioDataRegs.GPBCLEAR.bit.GPIO61	= 1
//#define XO21CLR GpioDataRegs.GPBCLEAR.bit.GPIO34	= 1
#define XO22CLR GpioDataRegs.GPBCLEAR.bit.GPIO48	= 1

//#define XO5SET GpioDataRegs.GPASET.bit.GPIO12	= 1
#define XO6SET GpioDataRegs.GPASET.bit.GPIO13	= 1
//#define XO7SET GpioDataRegs.GPASET.bit.GPIO14	= 1
#define XO8SET GpioDataRegs.GPASET.bit.GPIO15	= 1
#define XO9SET GpioDataRegs.GPASET.bit.GPIO16	= 1
#define XO10SET GpioDataRegs.GPASET.bit.GPIO17	= 1
#define XO11SET GpioDataRegs.GPASET.bit.GPIO18	= 1
#define XO12SET GpioDataRegs.GPASET.bit.GPIO19	= 1
#define XO13SET GpioDataRegs.GPASET.bit.GPIO20	= 1
#define XO14SET GpioDataRegs.GPASET.bit.GPIO21	= 1
//#define XO15SET GpioDataRegs.GPBSET.bit.GPIO49	= 1
#define XO16SET GpioDataRegs.GPBSET.bit.GPIO50	= 1
#define XO17SET GpioDataRegs.GPBSET.bit.GPIO51	= 1
#define XO18SET GpioDataRegs.GPBSET.bit.GPIO52	= 1
#define XO19SET GpioDataRegs.GPBSET.bit.GPIO53	= 1
#define XO20SET GpioDataRegs.GPBSET.bit.GPIO61	= 1
//#define XO21SET GpioDataRegs.GPBSET.bit.GPIO34	= 1
#define XO22SET GpioDataRegs.GPBSET.bit.GPIO48	= 1



#define XIN1  GpioDataRegs.GPADAT.bit.GPIO1  // 对 刀 器 拿 起  
#define XIN2  GpioDataRegs.GPADAT.bit.GPIO0	 // 振 动 故 障 检 测 
#define XIN3  GpioDataRegs.GPADAT.bit.GPIO2	 // 障 碍 物 检 测 口  
#define XIN4  GpioDataRegs.GPADAT.bit.GPIO3	 // 对 刀  检 测 
#define XIN5  GpioDataRegs.GPADAT.bit.GPIO4	 // 暂 停 键 
#define XIN6  GpioDataRegs.GPADAT.bit.GPIO5	 // 自 动 切 割 启 动 信 号 
#define XIN7  GpioDataRegs.GPADAT.bit.GPIO6	 // 可重定义的 IO 键响应口 , 默认 气缸落下 键  
#define XIN8  GpioDataRegs.GPADAT.bit.GPIO7	 // 机 头 检 测  

#define XIN9   GpioDataRegs.GPADAT.bit.GPIO8   //  CANTXB, // SPI_SDO , 
#define XIN10  GpioDataRegs.GPADAT.bit.GPIO9   //GLK 输 出 PWM , GPIO11 --> 其它输入 SPI_SDO 
#define XIN11  GpioDataRegs.GPADAT.bit.GPIO10  // CANRXB, 高 速  

#define XIN12  GpioDataRegs.GPADAT.bit.GPIO11  //  SPI_SDO (以前为 空 脚 )
#define XIN12TOG GpioDataRegs.GPATOGGLE.bit.GPIO11 = 1  // for test

//---------------QIYU MOTOR COMM----------------------
//#define XO24 GpioDataRegs.GPBDAT.bit.GPIO35		// P148 , 换 XO12 

#define SPI_SSB1A GpioDataRegs.GPBSET.bit.GPIO36   // P145, 换 XO11 
#define SPI_SSB0A GpioDataRegs.GPBCLEAR.bit.GPIO36   // P145, 换 XO11 
#define SPI_SSB1 GpioDataRegs.GPASET.bit.GPIO18
#define SPI_SSB0 GpioDataRegs.GPACLEAR.bit.GPIO18
#define SPI_SDA GpioDataRegs.GPADAT.bit.GPIO16
#define SPI_SDA1 GpioDataRegs.GPASET.bit.GPIO16
#define SPI_SDA0 GpioDataRegs.GPACLEAR.bit.GPIO16

//#define SPI_CLK	GpioDataRegs.GPADAT.bit.GPIO15
#define SPI_CLK1	GpioDataRegs.GPASET.bit.GPIO15
#define SPI_CLK0	GpioDataRegs.GPACLEAR.bit.GPIO15
#define SPI_SDO		GetSDO()
#define SPI_SDO1 	GpioDataRegs.GPADAT.bit.GPIO8
#define SPI_SDO2 	GpioDataRegs.GPADAT.bit.GPIO11 //XIN12--- OLD--EMPTY, now--SPI_SDO


#define GREENSTATUSLEDTOG GpioDataRegs.GPBTOGGLE.bit.GPIO32 = 1
//#define REDSTATUSLEDTOG GpioDataRegs.GPBTOGGLE.bit.GPIO33 = 1

#define GREENSTATUSLEDSET GpioDataRegs.GPBSET.bit.GPIO32 = 1 	//Green light
#define REDSTATUSLEDSET GpioDataRegs.GPBSET.bit.GPIO33 = 1  	//Red light


#define GREENSTATUSLEDCLR GpioDataRegs.GPBCLEAR.bit.GPIO32 = 1
#define REDSTATUSLEDCLR GpioDataRegs.GPBCLEAR.bit.GPIO33 = 1


//报警灯
//#define Warning1 GpioDataRegs.GPBDAT.bit.GPIO32
//#define Warning2 GpioDataRegs.GPBDAT.bit.GPIO33

//#define TL   XO12
//#define ABSR XO12
//#define ABSM XO11
//输入状态
#define Motor1ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.ALM1
#define Motor2ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.ALM2
#define Motor3ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.ALM3
#define Motor4ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.ALM4
#define Motor5ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.ALM5
#define Motor6ALM 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.ALM6
//急停信号
#define MOTOREMG	FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Emg
//准备信号
#define Motor1RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.RD1
#define Motor2RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.RD2
#define Motor3RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.RD3
#define Motor4RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.RD4
#define Motor5RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.RD5
#define Motor6RDY	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.RD6

#define Motor1NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NELS1
#define Motor2NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NELS2
#define Motor3NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NELS3
#define Motor4NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NELS4
#define Motor5NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NELS5
#define Motor6NELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NELS6

#define Motor1PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.PELS1
#define Motor2PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.PELS2
#define Motor3PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.PELS3
#define Motor4PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.PELS4
#define Motor5PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.PELS5
#define Motor6PELS 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.PELS6

#define Motor1INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.INP1
#define Motor2INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.INP2
#define Motor3INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.INP3
#define Motor4INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.INP4
#define Motor5INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.INP5
#define Motor6INP 	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.INP6

#define Motor1PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.PSDSP1
#define Motor2PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.PSDSP2
#define Motor3PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.PSDSP3
#define Motor4PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.PSDSP4
#define Motor5PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.PSDSP5
#define Motor6PSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.PSDSP6

#define Motor1NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NSDSP1  // 1 到位
#define Motor2NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NSDSP2
#define Motor3NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NSDSP3
#define Motor4NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NSDSP4
#define Motor5NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NSDSP5
#define Motor6NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NSDSP6

#define Motor1OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.OLS1
#define Motor2OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.OLS2
#define Motor3OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.OLS3
#define Motor4OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.OLS4
#define Motor5OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.OLS5
#define Motor6OLS	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.OLS6

//#define HARD

//#define Motor7OLS	FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Ols7
//#define Motor8OLS	FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Ols8
//#define Motor9OLS	FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Ols9
//#define Motor10OLS	FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Ols10

//#define Motor1NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NSDSP1
//#define Motor2NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.bit.NSDSP2
//#define Motor3NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NSDSP3
//#define Motor4NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.bit.NSDSP4
//#define Motor5NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NSDSP5
//#define Motor6NSDSP	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.bit.NSDSP6



//控制口状态(复位报警）
#define Motor1RES	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.RES1
#define Motor2RES	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.RES2
#define Motor3RES	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.RES3
#define Motor4RES	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.RES4
#define Motor5RES	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.RES5
#define Motor6RES	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.RES6
//增溢切换脚状态 bCDP1,bCDP2,bCDP3,bCDP4
#define CLROUT1		FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.CLR1
#define CLROUT2		FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.CLR2
#define CLROUT3		FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.CLR3
#define CLROUT4		FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.CLR4
#define CLROUT5		FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.CLR5
#define CLROUT6		FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.CLR6
//力矩切换脚状态
//#define Motor1PC	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.TL1
//#define Motor2PC	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.TL2
//#define Motor3PC	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.TL3
//#define Motor4PC	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.TL4
//#define Motor5PC	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.TL5
//#define Motor6PC	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.TL6
//#define BKM_HeadNum2	(MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2 == 1)
//#define BKM_HeadNum1	(MotionVarBlock.FPGAIOsCtrl.motr12ctrl.bit.TL2 == 0)
//伺服状态
#define Motor1SVON	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.SVON1
#define Motor2SVON	FpgaDataBlock.ConfigandIO.Motor12Ctr.bit.SVON2
//#define Motor3SVON	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.SVON3
#define Motor4SVON	FpgaDataBlock.ConfigandIO.Motor34Ctr.bit.SVON4
#define Motor5SVON	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.SVON5
#define Motor6SVON	FpgaDataBlock.ConfigandIO.Motor56Ctr.bit.SVON6
//编码器数值
#define Encoder1  	FpgaDataBlock.Value.Encode1Value
#define Encoder2  	FpgaDataBlock.Value.Encode2Value
#define Encoder3  	FpgaDataBlock.Value.Encode3Value
#define Encoder4  	FpgaDataBlock.Value.Encode4Value
#define Encoder5  	FpgaDataBlock.Value.Encode5Value
#define Encoder6  	FpgaDataBlock.Value.Encode6Value
//FPGA 状态值
#define FpgaErr 		FpgaDataBlock.FpgaError.all
#define Motor12Status	FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all
#define Motor34Status	FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all
#define Motor56Status	FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all
#define EmgOlsPause		FpgaDataBlock.ConfigandIO.EmgFinishflags.all
#define EncoderSetandX2U FpgaDataBlock.ConfigandIO.EncoderConfigX2U.all
#define FpgaCutIO		FpgaDataBlock.ConfigandIO.FpgaIOStatus.all
#define FpgaVersion	 	FpgaDataBlock.Version
#define Aki_disable		FpgaDataBlock.ConfigandIO.FpgaIOStatus.bit.Aki_bit0 //CoffsetAngle_syn
#define CoffsetAngle_syn	FpgaDataBlock.ConfigandIO.FpgaIOStatus.bit.Aki_bit1
//XtoU连接信号
#define XtoURDY		MotionVarBlock.Pen4AndFPGAConfig.FpgaConfig1.bit.xtupulse
//误差信号
#define Errx		FpgaDataBlock.ErrX
#define Erry		FpgaDataBlock.ErrY
#define Errz		FpgaDataBlock.ErrZ
#define Erru		FpgaDataBlock.ErrU
#define Errv		FpgaDataBlock.ErrV
#define Errw		FpgaDataBlock.ErrW



//AxisNo:
#define AxisX1 	11
#define AxisX2	12

#define AxisX	1
#define AxisY	2
#define AxisZ	3
#define AxisU	4
#define AxisV	5
#define AxisW	6
#define AxisJ	7
#define AxisK	8
#define AxisL	9
#define AxisM	10
#define ALLMOTOR	 10		//
#define ALLSP2O1234	 15

		
//#define HEADA	((int)1)
//#define HEADB	((int)2)



struct DSPIOstatus_var{
	unsigned int X005;
	unsigned int X006;
	unsigned int X007;	
	unsigned int X008;	
	unsigned int X009;	
	unsigned int X010;	
	unsigned int X011;	
	unsigned int X012;	
	unsigned int X013;	
	unsigned int X014;	
	unsigned int X015;	
	unsigned int X016;	
	unsigned int X017;	
	unsigned int X018;	
	unsigned int X019;	
	unsigned int X020;	
	unsigned int X021;	
	unsigned int X022;	
	unsigned int X023;	// 新加 new 
	unsigned int X024;	// 新加 new

};


//-------C 板 命令-------------------------
#define VERSIONNO 			0	
#define QIYURANGE 			1
#define CURRENTQIYUAD 		2
#define CBAORDFUNCTIONCTR	3

//C 板上电时,首先检测 AD 值, 然后将 最大/最小AD值设为 该 AD值 
#define GETCBOARDVERSION		0x10	//取 C 板 软件版本号 , 16位数 
#define GETCBOARDERRMARK		0x11	//取 C 板 出错码(与状态联系,不同状态对应不同的出错码寄存器)
#define SETCBOARDFUNCTIONCTRL	0x12	//设置 C 板 功能模  16bit;  
										//bit0: 1/0 气域的有无
										//bit1: 1/0 铣刀的有无
										//bit2: 1/0 气阀的有无
										//bit3--bit15: 待定 
#define GETCBOARDFUNCTIONCTRL	0x13	//取功能控制码 
#define CLSCBOARDERRORCODE		0x14	//清C板出错码 

//-------气域--命令-------------
#define GetQData  				0x23	//0x23 -------取气域当前位置 
#define ToLarge   				0x32	//0x32 -------扩大气域范围
#define ToSmall   				0x41	//0x41 -------缩小气域范围
#define STOP      				0x52	//0x52 -------停
#define SETAREAWINDINGTARGETAD	0x32	//设气域的目标值 
#define SETAREAWINDINGMINAD		0x53	//设置气域最小AD 值 命令
#define SETAREAWINDINGMAXAD 	0x54	//设置气域最大AD 值 命令 
#define GETAREAWINDINGMINAD		0x55	//取气域最小AD 值 命令 (用于检测范围是对)
#define GETAREAWINDINGMAXAD 	0x56	//取气域最大AD 值 命令 
#define GETAREAWINDINGTARGETAD	0x57	//取气域目标 AD 值 
#define GETQIYUERRMARK			0x58	//取气域出错码 
//------- 块 状 吸 风 命 令 ------------------
#define SETBLOCKVACDATA1		0x59	// 设块状数据1
#define SETBLOCKVACDATA2		0x5a	// 设块状数据2
#define SETBLOCKVACDATA3		0x5b	// 设块状数据3
#define STARTBLOCKVAC			0x5c	// 启动块吸风 
#define QUERYBLOCKDATA1			0x5d	// 查块状数据1
#define QUERYBLOCKDATA2			0x5e	// 查块状数据2
#define QUERYBLOCKDATA3			0x5f	// 查块状数据3
#define QUERYBLOCKVAC			0x60	// 查启动附带数据 

//-----铣刀-------命令-------
#define MILLINGSTART			0x71	//铣刀开始命令(只发命令即可)
#define MILLINGSTOP				0x72	//铣刀停止命令(只发命令即可)
#define SETMILLINGSPEED			0x73	//铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMILLINGSPEED 	 	0x74	//读铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMILLINGERRMARK 	 	0x75	//读错误标志命令(0:没错误	0x5a:错误)
#define RESETMILLINGERR 	 	0x76	//复位命令
#define GETMCUMILLINGSPEED		0x77  	//查询muc的铣刀设置速度 
#define SETCBOARDQUICKERRTARGET	0x78  	// 设定快速查错对象, 铣刀: 2 , 其它：5 ，气域: 3 ,
										//错误码:	//铣刀: 5A, 气域: 2D , 其它：1E
#define SETMILLINGSPEED2		0x79	//铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define SETMILLINGSPEED3		0x7A	//铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMILLINGSPEED2 	 	0x7B	//读铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMILLINGSPEED3 	 	0x7C	//读铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMCUMILLINGSPEED2		0x7D  	//查询muc的铣刀设置速度 
#define GETMCUMILLINGSPEED3		0x7E  	//查询muc的铣刀设置速度 
#define MILLINGSTART2			0x61	//铣刀开始命令(只发命令即可)
#define MILLINGSTART3			0x62	//铣刀开始命令(只发命令即可)
#define MILLINGSTART1			0x63	//铣刀开始命令(只发命令即可)
#define SETMILLINGSPEED1		0x64	//铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMILLINGSPEED1 	 	0x65	//读铣刀速度命令,速度值为unsigned char型,最大值为60000,最小值1000
#define GETMCUMILLINGSPEED1		0x66  	//查询muc的铣刀设置速度 



//------气动振动刀-------
#define OPENWINDVIBRATION 		0x80	//开
#define CLOSEWINDVIBRATION 		0x81	//关
#define GETQIFAERRMARK			0x82	//取气阀出错码 
#define GETWINDVIBRATIONSTATUS  0x83	//查振动刀开启状态 
//------c 板功能块-----------------------
#define AREAWINDSTATUS			0x03	//已有状态 


//---C 板出错码----快速查询用---最多 16 个--------
//#define STATUSERROR				0x01	//C 板设置状态不对 
//#define MILLINGERRORCODE		0x05	//铣刀出错 
//#define AREAWINDINGERROR		0x03	//气域出错 

#define VibrationUnWork			0x1	//气动刀工作异常故障(不起振)
#define MillingError			0x2	//铣刀未接故障
#define QiFaError				0x3 	//气阀故障
#define MillingPressureError	0x4	//铣刀气压故障
#define MillingSpeedError		0x5	//铣刀速度故障
#define UnVibrationError		0x6	//振动刀工作异常故障(不起振)
#define QiYuMotorError			0x7	//气域电机故障
#define PotentionmeterError		0x8	//气域电位器故障
#define QiYuICError				0x9	// 气 域 电 机 方 向 反 
#define QiYuMinRangeError		0x0A//气域范围最小值故障
#define QiYuMaxRangeError		0x0B//气域范围最大值故障
#define MillingIOErroir			0x0C//铣刀警告(信号来自铣刀输出IO口)
#define CBoardNoError			0x00 //无错误 
#define NOMillingFunction		0x0E	//铣刀功能未设置 

#endif


