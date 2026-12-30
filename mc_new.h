#ifndef MC_NEW_H
#define MC_NEW_H

#ifdef __cplusplus
extern "C" {
#endif

//#include "XRamReadWrite.h"

#define	   CUTTEROFFSET		-20.0          //2009.08,baiyantest//28.8f		//单刀笔距离
#define    PEN_TOOL_DIS1	-33.0		//双刀笔距离(双刀头)
#define    CUTTEROFFSET2	-67.0		//双刀头半刀与笔的距离

//*******************************************************************************
//			常量定义
//*******************************************************************************		
#define NEXTPAGE 						0x0023		//#:换页符
#define ENDCODE 						30	//0x001E		//0x0040		//@:结束符

//****************************************************************************
//工作方式
#define MODE2_A				0.7				//模式2加速度(倍)
//*******************************************************************************

//#define _DisableInterrupt() asm(" SETC INTM")//关闭所有可屏蔽中断
//#define _EnableInterrupt()  asm(" CLRC INTM")//开中断


#define DISPLAYDELAY  					100 //80			//显示时延迟50ms
//**********************************************************************************
//			定时器1处理状态值uTimer
//**********************************************************************************
#define KEY_QUERY   					0	//可以查询按键
#define KEY_ACCESS  					1	//正在给按键赋值
#define KEY_PROCESS 					2	//可以响应按键 

//*****************************************************************************

#define  RESETLENGTHLEFT	29//66	//幅宽左移距离，baiyantest
#define  RESETLENGTHBOTTOM	10//10	//幅宽下移距离，baiyantest
#define  CUTTERMODE1		200 //模式3
#define  CUTTERMODE2		100  //模式2
#define  CUTTERMODE3		154  //模式1,修改代码

//*********************************************************************************    
//					函数返回值定义*
//***********************************************************************************
//#define F_SUCCESS   					0	//函数成功返回
//#define F_CANCEL						1
//#define F_PAUSE							2	//暂停
//#define F_FAILURE   					3	//函数执行失败
//#define F_ONLINE    					4	//联机状态
//#define F_OFFLINE   					5	//脱机状态

//#define F_PU							10	//返回PU指令
//#define F_PD							11	//返回PD指令
//#define F_SP							12  //返回SP指令
//#define F_PA							13	//返回PA指令
//#define F_PG							14	//返回PG指令
//#define F_OUTRANGE  					15	//返回切割越界
#define F_OO							16  //原点重定位
#define H_INITIAL 						0	//初始
#define F_VL1							17
#define F_VL2							18
#define F_CONTINUE                      19  //EPP、串口、批打印连续切割标志
///////////////////////////////////////////////////////////
//手动表(要)
//#define POSITIVE 		1
//#define NEGATIVE 		2
#define RIGHT			1
#define LEFT			2
#define UP				1
#define DOWN			2


//队列缓存区函数***************************************************************
//#define 	 MC_RotateUpCut();    IsCom_c=1;/*命令标志*/ComNo_c=cutterpressure;/*刀压命令字(非电动落刀,无刀压)*/PenPressure_c=uCutterPressu/2;/*笔压等到级*/while(!WriteIn(&WriteData))	/*写入*/ //转刀减压
//#define 	 MC_RotateDownCut();  IsCom_c=1;/*命令标志*/ComNo_c=cutterpressure;/*刀压命令字(非电动落刀,无刀压)*/PenPressure_c=uCutterPressu;/*笔压等到级*/while(!WriteIn(&WriteData);)	/*写入*/ //转刀减压 //转刀恢复
#define  	 MC_CutterPressure(); 	IsCom_c=1;  ComNo_c=penpressure; PenPressure_c=(uCutterPressure-1);while(!WriteIn(&WriteData));

//****************************************************************************
//			曲线数据缓冲区
//*****************************************************************************
//#ifndef		_DEBUG
//#define  	_MAX_				25
//#define 	_MAXCURVENUM_		80//定义最大曲线拐点数 
//#define		CURVEPOSADDR		(long *)0x200000   //+6*_MAX_+9*_MAXCURVENUM_ //
//#define 	CURVE_V3			(long *)0x8000+6*_MAX_+5*_MAXCURVENUM_ //最多320个点的速度
//#endif
//******************************************************************************
//0x0d命令下的分类命令
#define C_WAITFOR		0x01	//显示等待通信
#define C_COMMUNICATING 0x02	//正在通信
#define C_CUTTING		0x04    //正在切割
#define C_OUTRANGE		0x05	//超出切割范围
#define C_ORIGIN		0x06	//原点重定位
#define C_PAPER			0x08	//送纸张幅面
#define C_DATA_RECEIVED 0X09    //DSP已经接收数据

#ifdef __cplusplus
}
#endif // extern "C" 
#endif
