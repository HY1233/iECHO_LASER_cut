/*
*********************************************************************************************************
*                                            EXAMPLE CODE
*
*                          (c) Copyright 2009-2015; Micrium, Inc.; Weston, FL
*
*               All rights reserved.  Protected by international copyright laws.
*
*               Please feel free to use any application code labeled as 'EXAMPLE CODE' in
*               your application products.  Example code may be used as is, in whole or in
*               part, or may be used as a reference only.
*
*               Please help us continue to provide the Embedded community with the finest
*               software available.  Your honesty is greatly appreciated.
*
*               You can contact us at www.micrium.com.
*********************************************************************************************************
*/

/*
*********************************************************************************************************
*                                           APPLICATION CODE
*
*                                             Delfino 28335
*                                                on the
*                                             TMDSDOCK28335
*                                            Experimenter Kit
*
* Filename      : app.c
* Version       : V1.00
*********************************************************************************************************
*/

/*
*********************************************************************************************************
*                                             INCLUDE FILES
*********************************************************************************************************
*/

#include  <app_cfg.h>

#include  <ucos_ii.h>
#include  <cpu_core.h>
#include  <lib_def.h>

#include  <bsp.h>

//------------------------
#include "type_def.h"
#include "DSP2833x_Device.h"   // DSP2833x Headerfile Include File
//#include "Cutter_str.h"
#include "CutIOdef.h"
//#include "DSP_SCI_ctr.h"
//#include "Kory_Model.h"
#include "KoryComm.h"
//#include "Fz1Comm.h"
//---------------------------
#include "kory_COMMAND.h"
#include "ParaSet1.h"
//#include "User_Motion.h"
//-------------------------
#include "Display_cut.h"
#include "KoryComm.h"
#include "ModBusEncode.h"
#include "uCosPrio.h"

/*
*********************************************************************************************************
*                                         LOCAL DEFINES
*********************************************************************************************************
*/
extern int dspstatus;
extern int bInMainprog; // 杩涘叆涓诲惊鐜爣蹇
extern int bToEEprom;
extern SPECIALPARA SpecialPara,SpecialPara_buf; //纭欢鍙傛暟
extern int bSpecialParaWrite,bSpecialPCwrite,bResetPowerUp; //
extern int bNoResponsePc;
extern int bPowerUp ;	// )
extern int bCanOpenStart;
extern int ctrbit[];


//-----------------
extern void CalculateStkUsed();
extern void KeyResponse(void); // 閿搷
extern int DspKeyRep(void);
extern void DebugTrap(int errCode,int bwr); // 姝ｅ紡鍙戣暟
extern void printf(const char * str);//向监视口显示信息,1次最多200字符

//------------------------------------
void  DisplayTaskStack (void); // // MiscellaneApp 鏄剧ず ,鍫嗘爤
void WR485Bus(void *pdata); // 湇 鐢垫満 鍑洪敊
// 针对 SciaRx_interrupt 接收的函数 ----------------------
void ScaCmdRepandGetKey(void);	//
static void SciaAndKeyRep_thread(void *pdata); // 閫氫俊 涓庨敭鎵
void WR_CBoard(void *pdata); // SPI C Board 鍙傛暟
void CanOpen_TSK(void *pdata); // canopen 绾跨
//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒

/*
*********************************************************************************************************
*                                            LOCAL DATA TYPES
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                         LOCAL GLOBAL VARIABLES
*********************************************************************************************************
*/
/* Start,Ping,Pong 3 浠诲姟 鍫嗘爤 */
//#pragma DATA_SECTION(SystemMem150,"Mem150_Buf"); //Sprintf_Buf 鏄剧ず缂撳瓨 
//#pragma DATA_SECTION(pMem150,"Mem150_Buf"); 	 // 鏁板瓧杞崲 缂撳瓨 
//#pragma DATA_SECTION(SystemMem30,"Mem30_Buf"); 	 // 鏄剧ず缂撳瓨  , 杞崲 缂撳瓨 
//#pragma DATA_SECTION(pMem30,"Mem30_Buf"); 	 // 鏁板瓧杞崲 缂撳瓨 
//----------------------------------------------
#pragma DATA_SECTION(MainAppStack,"OS_Stack");
#pragma DATA_SECTION(PathMotionStack,"OS_Stack");		// PATH  
#pragma DATA_SECTION(TimeDispatchStack,"OS_Stack"); 	// 瀹氭椂鍒嗗彂 "KEY_Stack"
#pragma DATA_SECTION(WR485Stack,"OS_Stack"); 			//"485 Stack"
#pragma DATA_SECTION(HpglEncodeStack,"OS_Stack"); 		//"HpglEncode_TSK Stack"
#pragma DATA_SECTION(SCIAScnKeyrepStack,"OS_Stack"); 	// sica keyrep 
#pragma DATA_SECTION(ReadSPIStack,"OS_Stack"); 	// CBo. SPI C Board  
#pragma DATA_SECTION(Start_WRFPGAStack,"OS_Stack"); 	//AppStart_WrFpga
#pragma DATA_SECTION(CanOPenStack,"OS_Stack"); 	//
#pragma DATA_SECTION(ScibStrToScibOutStack,"OS_Stack"); 	//


// CPU_STK_SIZE  32bit,  --------
#define START_WRFPGA_SIZE 			768
#define MainApp_SIZE				2248	//2048 CutterMainApp //8*256   // 3k stack
#define PATH_TSK_SIZE				2304	//PathMotionEnCode //9*256	// hpgl TSK
#define HpglEncode_SIZE				1024	//HpglEncode_TSK   //4*256 //  tsk
#define TIMEDISPATCH_SIZE 			1024 	//TimeDispatch_TSK //4*256   //
#define WR485_TSK_SIZE				868		//512WRSCIAand485Bus  SCIA  SIC 485 绾
#define SCIA_KEYREP_SIZE			868		// SCIA
#define SPI_READ_SIZE				1024	// OTHERTSK  //768 CBo. CBoard chg to OTHERTSK
#define CANOPEN_SIZE				1536	// 1536 canopen
#define SCIBInavtive_SIZE			900		// iNactive, ScibStrToScibOut
		OS_STK 	Start_WRFPGAStack[START_WRFPGA_SIZE]; //CPU_STK_SIZE Copen, 384*2 cpu.h 鎸囨槑 unsigned long , 128  ,app_cfg.h 鏈夎
		OS_STK  MainAppStack[MainApp_SIZE];				// cutter_main
	  	OS_STK	PathMotionStack[PATH_TSK_SIZE];  		// hpgl
		OS_STK  TimeDispatchStack[TIMEDISPATCH_SIZE];   // TimeDisp
		OS_STK  WR485Stack[WR485_TSK_SIZE];				//  485
		OS_STK  HpglEncodeStack[HpglEncode_SIZE];		// HPGLENCODE 
		OS_STK  SCIAScnKeyrepStack[SCIA_KEYREP_SIZE];	// SCIA
		OS_STK  ReadSPIStack[SPI_READ_SIZE];	// CBo. ReadFpgaStack 
		OS_STK  CanOPenStack[CANOPEN_SIZE];	// CanOpenStack 
		OS_STK  ScibStrToScibOutStack[SCIBInavtive_SIZE];  //ScibStrToScibOut

// 		OS_STK	OS_TASK_IDLE_STK_SIZE 512  绌洪棽浠诲姟 鍫嗘爤,
//      OS_STK	OSTaskStatStk[OS_TASK_STAT_STK_SIZE];	// stat

//-----------------------------------------------
OS_EVENT    *AppTaskObjSem;						// 渚嬪瓙淇″彿 

//-------------------------
//extern void MotionApp(void *pdata);		// 杩愬姩  浠诲姟 
//extern void SaveHpglParaToOld(void) ; // 淇濆瓨

extern void CutterMainApp(void *pdata)	;	//  鍒囧壊涓荤 main
extern void App_CanOPenRep(OS_FLAGS flag);  // 鎺ユ敹 涓庤秴鏃澶勭悊 绾,   5
extern void PathMotionEnCode(void *pdata);		// 瑙ｇ爜绾, 灏嗘潵 鎻杩愬姩瑙ｇ爜 閫熷害
extern void HpglEncode_TSK(void *pdata);			// 鏂囦欢 瑙ｇ爜  绾跨
extern void ScibStrToScibOut(void *pdata);	//scib
/*
*********************************************************************************************************
*                                          FUNCTION PROTOTYPES
*********************************************************************************************************
*/
                                                                /* Start Task.*/
static  void  AppStart_WrFpga(void  *p_arg);
                                                                /* Ping Task. */


/*
*********************************************************************************************************
*                                                main()
*
* Description : This is the standard entry point for C code.  It is assumed that your code will call
*               main() once you have performed all necessary initialization.
*
* Arguments   : none.
*
* Returns     : none.
*
* Note(s)     : (1) This main is called by c_int00 which is itself called by BSP_RAM_StartHere when
*                   loading from the debugger.
*********************************************************************************************************
*/

//extern F32 GetMinDzA(F32 zt,F32 z0);
extern unsigned long* ramchk(void);
extern void KoryComm_ini();
int  main (void)
{
    CPU_INT08U os_err;             /* Initialize the CPU and Board.                       */


    //CPU_Init();		/* 鏍规嵁 cpu_cfg.h,cpu_core.c瀹氫箟, CPU_Init  */
    BSP_Init();		/*  PIE, 1~128   BSP_IntHandlerDummy, INT14--TIMER2, RTOSINT-->CPU_RTOS , 鏃堕挓 150Mhz,LED  */
                                                                /* Initialize "uC/OS-II, The Real-Time Kernel".         */
	ramchk();  // 通过检测 ramcheck 是否为来判断 是 否 ram 出错
	//------------ RAM 检测时会清除 ， 需重新初始化 --------------------
	KoryComm_ini();			// 变量初始化, 开中断前使用

    OSInit();		/*   OS_TaskStat, OS_TaskIdle  uC/OS  OSRdyTbl[],OSTCBTbl[],OSTCBProTbl[],OSEventTbl[],OSFlagTbl[],OSMemTbl[],OSQTbl[]， OS_TaskIdle,OS_TaskStat 浠诲姟*/
    
                                                                       
	/* ---------2---- CanOpen -- AppStart_WrFpga 浼樺厛2 ,  閰嶇疆 OS_TICKS_PER_SEC/s tick,寤虹珛 AppTaskObjSem,App_TaskPing  App_TaskPong 浠诲姟, AppTaskObjSem */
   OSTaskCreateExt(AppStart_WrFpga,	 /*  Create the Start task.   */ 
                    (void    *)0,												 /* 浠诲姟鍙傛暟 鎸囬拡 */
                    (CPU_STK *)&Start_WRFPGAStack[0],							 /*  鍫嗘爤 浣嶇疆 */
                    (INT8U    )START_WFPGA_PRIO,							 /* APP_CFG_TASK_START_PRIO浼樺厛绾 2 , 鍏跺疄鍗犵敤 OSTCBPrioTbl[2]*/
                    (INT16U   )START_WFPGA_PRIO,							 /* APP_CFG_TASK_START_PRIO 浠诲姟搴忓彿 2*/
                    (CPU_STK *)&Start_WRFPGAStack[START_WRFPGA_SIZE - 1u],	 /* 鏍堝簳鎸囬拡 127 */
                    (INT32U   )START_WRFPGA_SIZE,							 /* 鍫嗘爤灏哄 128*/
                    (void    *)0,												 /*  TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	 /* OPTION */
//	//-------  -----------------
    OSTaskNameSet(START_WFPGA_PRIO, (INT8U *)(void *)"FGA", &os_err);  //APP_CFG_TASK_START_PRIO : 5

    
    //--------------------------------------    /* Start multitasking (i.e. give control to uC/OS-II).  */
    OSStart();


                                                                /* Should never get here.                               */
	while (DEF_TRUE) {
		;
	}
}


/*
*********************************************************************************************************
*                                            AppStart_WrFpga()
*
* Description : First task to be scheduled. Creates the application tasks.
*
* Argument(s) : p_arg       the argument passed by 'OSTaskCreateExt()'.
*
* Return(s)   : none.
*
* Caller(s)   : This is a task.
*
* Note(s)     : (1) This task creates the application task. The application is a simple LED blinking
*                   demo where LD1 and LD4 blink at a 4:3 polyrhythm.
*********************************************************************************************************
*/
//#include <math.h>
#include <stdlib.h>   // NULL, atoi ,itoa ,labs,fabs
//#include <stdio.h>
//#include <ctype.h>	// 澶у皬鍐欒浆鎹
//#include  <lib_def.h>

//-----------MEM  functions ---------------
//#include <lib_mem.h>


//---------------------------------------------
//OS_EVENT *pMsgBox;		// 鏂囦欢鎺ユ敹 鍑洪敊(crc 閿) 搴旂
OS_EVENT *PCCmdBox;		// PC 鍛戒护 閭  
OS_EVENT *CBoard_Box;	// c 鏉块偖
OS_EVENT *_485RevSem;				// 
OS_EVENT *CcomFinishSem;				// C 鏉俊 瀹屾垚 淇″彿


//SetSem_flg
OS_FLAG_GRP *Sem_Flg = 0;	//bit0~7 canopen,
							//bit8: t1定时分发0x100,
							//bit9  (0x200)读 485,
							//bit10: (0x400),
							//bit11:存入键值 0x800,
							//bit12 有键 (0x1000)
							//bit13 0x2000  设置 读 FPGA 信号. 无 报警 信号 扫描.
							//bit14 0x4000 写 FPGA,
							//bit15 0x8000 显示 SCIB
							//bit16 0x10000 写补偿脉冲
							//bit17 0x20000 写 PWM,2 值
							//bit18 0x40000 write PWM3,4
							//bit19 0x80000 写负 气压
							//bit20 读内置逻辑分析仪数据
							//bit21~bit31 未用


extern int bStackDisp;
extern CutterParaInfo m_Para;
extern int bSetFpga;
extern void EventReadFpga(); // 鎴栨渶楂樹紭鍏堢骇璋冪敤 涓柇涓, 璋冪敤鏃朵笉
extern void EventWriteFpga(); //  FPGA
extern int WriteFpgaPWM_Dirc(); // PWM1,PWM2 写入 FPGA
//int bFpgaRead = 0;  // 材料厚度检测 用
//extern int WriteFpgaComPls(int Sel_U ); // 补偿脉冲 直接  写入 FPGA
extern int ReadFpga_LogicData(); // 读内置逻辑分析仪 数据
//int bSelU = 0;
/* 任务 从这 开始 执行, 运行时, 任务 切换 已开始 */
static  void  AppStart_WrFpga (void *p_arg)  /* 运行时, 任务 切换 已开始,优先级2, 配置 OS_TICKS_PER_SEC/s tick,建立信号量 AppTaskObjSem,App_TaskPing  任务,发 AppTaskObjSem 信号  */
{
 	CPU_INT08U os_err;
	OS_FLAGS Flags_rdy;
	int dlytime ;
                                                                /* Prevent compiler warning for not using 'p_arg'       */
   (void)&p_arg;


   //-----建内存分区表  ------1,2-------------------
     //pMem150  = 			OSMemCreate((void *)&SystemMem150[0],4,150,&os_err); // 4 块
     //pMem30 	= 			OSMemCreate((void *)SystemMem30,10,30,&os_err);  //10 块
 	//OSMemNameSet(pMem30, (INT8U *)(void *)"Mem30", &os_err);   // 名 5 位

    //------ 队列 ---最多 5------3,3---------
     //Key_Q  =			OSQCreate(&Key_Group[0],5);    // 5 键值
 
 	//--------閭 ------5,6,7,8-------------
	PCCmdBox 	= 	OSMboxCreate((void *)0);//
	CBoard_Box	= 	OSMboxCreate((void *)0); // C 

	//------  --4,10,11,12,13,14,15,16,17,18--------------
//	FpgaMutex =			OSMutexCreate(4,&os_err); /* FPGA 鍐欐暟 淇濊瘉 MotionTime, MotionDistance 瀹屾暣 */
	// 5 绾т负 FpgaDealApp()  // 5
	//FpgaDataMutex	 = 	OSMutexCreate(12,&os_err); /*   FpgaDataBlock    */

	//------ 信号 量 --------15,16,17,18,19,20,21 ---------
    _485RevSem 		=	OSSemCreate(0); /*   =0,  eeprom     */
	AppTaskObjSem 	= 	OSSemCreate(0); /* =0, AppTaskObjSem,    */
	CcomFinishSem  	= 	OSSemCreate(0); //

	//---------事件 组 标志 -----------------
    Sem_Flg 	= OSFlagCreate(0, &os_err);  // SCIA,SCIB,SCIC = 0;
    //Sem_Flg_1 	= OSFlagCreate(0, &os_err);  //


    //--------以上 需在 开中断前 初始化 ---------------------------                                                                /* Start the Ticker.                                    */
    BSP_Tick_Init(); /*  tick/s  OS_TICKS_PER_SEC, 鈷栵拷 timer2 涓柇 INT14-->BSP_OS_TIMER2_TickHandler */
	//----------------------------------------------
	PIE_Interrupt_Start();	//

	//----------------- 切割主程序   级, 解码 -------------------------
	OSTaskCreateExt(CutterMainApp,												/* 测试 用 */
					(void	 *)0,												/* 参数 */
					(CPU_STK *)&MainAppStack[0], 								/* 堆栈 */
					(INT8U	  )MAINAPPPRIO,										/* 优先级  */
					(INT16U	  )MAINAPPPRIO,										/* 任务  */
					(CPU_STK *)&MainAppStack[MainApp_SIZE-1], 					/*  栈底指针 */
					(INT32U   )MainApp_SIZE,				 					/* 堆栈尺寸 */
					(void 	 *)0,							 					/* 用户提供的内存位置, 可保存 TCB */
					(INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* 堆栈 测试 用 */
	//-------命 名-----------------
    OSTaskNameSet(MAINAPPPRIO, (INT8U *)(void *)"Main", &os_err);  //

    //------------------读取 伺服电机 出错码 ----8 为键扫描 CreateTimeDispatch------------------
    OSTaskCreateExt(WR485Bus ,  /* 优先级  , 等待 AppTaskObjSem 信号量 */
                    (void    *)0,  /* 任务参数 指针 */
                    (CPU_STK *)&WR485Stack[0],		/* 任务 堆栈 位置 */
                    (INT8U    )WR485BUSPRIO, /* 优先级  */
                    (INT16U   )WR485BUSPRIO,
                    (CPU_STK *)&WR485Stack[WR485_TSK_SIZE - 1u], 	/* 栈底指针 512  */
                    (INT32U   )WR485_TSK_SIZE,						/* 堆栈尺寸 512 */
                    (void    *)0,												/* 用户提供的内存位置, 可保存 TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//------- 命令-----------------
    OSTaskNameSet(WR485BUSPRIO, (INT8U *)(void *)"Mb", &os_err);  //


	//------------ 启动 任务 检测 与 堆栈检测 -------------------------------

	OSStatInit(); // 杩欐湁 2ms 闃诲 .  鍚姩 state -


	//---- ready for calculate stack used size  -----------------
    OSIdleCtrMax /= 100;	// 1ms 娆℃暟 ;            /* Set initial CPU usage as 0%                        */
    MSetAlarm(CalculateStkUsed,5,100,0); // 0.1s/ stack size

    //------------- 挂起 自己 -AppStart_WrFpga-------------------
	os_err = OSTaskSuspend(OS_PRIO_SELF); // 挂起 自己 , wake up by  CutterMainApp 唤醒
	if(os_err != OS_ERR_NONE)	//
		OSprintf("\nSupFPGA:",os_err);
	bSetFpga = 1; 
	dlytime = 2000;	// 4s
	//------- 读写 FPGA -----------------
    while (DEF_TRUE) {  //写 FPGA 指令

	    Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)((1L<<13)|(1L<<14)|(1L<<20)), 	/*bit20 rdlog, 0x76000 0x2000, 0x4000,0x10000,0x20000,0x40000 */
	    						OS_FLAG_WAIT_SET_ANY
								| OS_FLAG_CONSUME,
	    						dlytime,  &os_err				/* 100ms */
	              			   ); 
		dlytime = 50;	// 0.1s  , 100ms
		if(os_err != OS_ERR_NONE  ) //  os_err != OS_ERR_TIMEOUT
			OSprintf("\nRd_FPGA:",os_err); //
		else
		{
			//--- write FPGA ----------
			if(Flags_rdy&(1L<<14)) // FPGA  写  0x4000
			{
				EventWriteFpga(); // FPGA  写
				//EventWriteFpga(); // FPGA  写
			}
			//-- read FPGA  --------
			if(Flags_rdy&(1L<<13)) //  FPGA 读0x2000
			{
				EventReadFpga(); //  FPGA 读

			}
			if(Flags_rdy&(1L<<20)) //  FPGA 读 logic data
			{
				ReadFpga_LogicData(); // 读内置逻辑分析仪 数据
				//ESTOP0;
			}
		}
	}
}

//------------------------------
int keypara = 0x005A;
extern void TimeDispatch_TSK(void *pdata); // 閿鍝嶅簲绋嬪簭
//---------------------------------
int canopendata = 0x005A; //CanOpen_TSK
void CreateCanOpenTsk(void)  // 建 CAN OPEN 通信线程
{
 	CPU_INT08U os_err;

	OSSchedLock(); //
	//-------------CanOpen -------------CanOPenStack[CANOPEN_SIZE]------
	OSTaskCreateExt(CanOpen_TSK,				
					(void	 *)&canopendata,                                   /* 参数 */
					(CPU_STK *)&CanOPenStack[0],                               /* 堆栈 */
					(INT8U	  )CANOPENPRIO,                                    /* 优先级  */
					(INT16U	  )CANOPENPRIO,                                    /* ID */
					(CPU_STK *)&CanOPenStack[CANOPEN_SIZE-1],                  /*  栈底指针 */
					(INT32U   )CANOPEN_SIZE,                                   /* 堆栈尺寸 */
					(void 	 *)0,                                              /* 用户提供的内存位置, 可保存 TCB */
					(INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));   /* 堆栈 测试 用 */
	//------- 命名  -------------CreateTimeDispatch------
    OSTaskNameSet(CANOPENPRIO, (INT8U *)(void *)"CAN", &os_err);   //
	OSSchedUnlock();
}

//-----------------------------------
void CreateTimeDispatch(void )	// 启动  分时分发程序, 键扫描 与 响应程序 线程
{
 	CPU_INT08U os_err;

	OSSchedLock(); // 笂鍒囨崲
	//------------------------------
	OSTaskCreateExt(TimeDispatch_TSK,                                          /*  分时分发程序, 键扫描 与 响应程序  */
					(void	 *)&keypara,                                       /* 参数 */
					(CPU_STK *)&TimeDispatchStack[0],                          /* 堆栈 */
					(INT8U	  )KSCN_TIMEDISPATCH_PRIO,                         /* 优先级  */
					(INT16U	  )KSCN_TIMEDISPATCH_PRIO,                         /* ID */
					(CPU_STK *)&TimeDispatchStack[TIMEDISPATCH_SIZE-1],        /*  栈底指针 */
					(INT32U   )TIMEDISPATCH_SIZE,                              /* 堆栈尺寸 */
					(void 	 *)0,                                              /* 用户提供的内存位置, 可保存 TCB */
					(INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));   /* 堆栈 测试 用 */
	//------- -------------CreateTimeDispatch------
    OSTaskNameSet(KSCN_TIMEDISPATCH_PRIO, (INT8U *)(void *)"Tim", &os_err);   //
	OSSchedUnlock();
}

//-----------文件 解码 线程, 解决暂停 用 ----------------------------
CPU_INT08U CreateHpglEncode(void *pData)
{
	CPU_INT08U os_err;

	OSSchedLock();																// 不切换
    OSTaskCreateExt(HpglEncode_TSK ,  											/* 优先级 10 , 等待 AppTaskObjSem 信号量 */
                    (void    *)pData,  											/*&cutFile_ret 任务参数 指针 */
                    (CPU_STK *)&HpglEncodeStack[0],								/* 任务 堆栈 位置 */
                    (INT8U    )HPGLENCODEPRIO,  								/* 优先级 10 */
                    (INT16U   )HPGLENCODEPRIO,
                    (CPU_STK *)&HpglEncodeStack[HpglEncode_SIZE - 1u], 			/* 栈底指针 1024  */
                    (INT32U   )HpglEncode_SIZE,									/* 堆栈尺寸 1024*/
                    (void    *)0,												/* 用户提供的内存位置, 可保存 TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//------- 命名 -----------------
    OSTaskNameSet(HPGLENCODEPRIO, (INT8U *)(void *)"Hpg", &os_err);  //
	//-------- 挂起 HPGLENCODEPRIO 线程 ----------
	if(os_err == OS_ERR_NONE) //
	{
		os_err = OSTaskSuspend(HPGLENCODEPRIO); // 鎸傝捣 
		if(os_err != OS_ERR_NONE)	// 鏄剧ず
			OSprintf("\nSupHpgl:",os_err);
	}	
	OSSchedUnlock();
	return os_err;
}
//--------------------------------------------
CPU_INT08U CreatePathMove(void *pData,INT8U prioNo) // LINMOVEPRIO
{
	CPU_INT08U os_err;

	OSSchedLock();	// 涓嶅
   //-----------HPGL 杩愬姩 -- 涓鸿В鐮佹彁閫熺敤 ----------------------------
    OSTaskCreateExt(PathMotionEnCode ,  /* 浼樺厛 10 , 绛夊緟 AppTaskObjSem 淇″彿閲 */
                    (void    *)pData,  /* 浠诲姟鍙傛暟 鎸囬拡 */				
                    (CPU_STK *)&PathMotionStack[0],		/* 浠诲姟 鍫嗘爤 浣嶇疆 */
                    (INT8U    )prioNo,  		/*PATHMOTIONPRIO 浼樺厛绾 10 */
                    (INT16U   )prioNo,			//PATHMOTIONPRIO
                    (CPU_STK *)&PathMotionStack[PATH_TSK_SIZE - 1u], 	/* 鏍堝簳鎸囬拡 1024  */
                    (INT32U   )PATH_TSK_SIZE,						/* 鍫嗘爤灏哄 1024*/
                    (void    *)0,												/* 鐢ㄦ埛鎻愪緵鐨勫唴瀛樹綅, 鍙 TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//-------命名 -----------------
    OSTaskNameSet(prioNo, (INT8U *)(void *)"Path", &os_err);  //
	OSSchedUnlock();
	return os_err;
}
//---------------------------------------
CPU_INT08U CreateKeyScan(void *pData)
{
	CPU_INT08U os_err;

   //-----------------------------------
    OSTaskCreateExt(SciaAndKeyRep_thread ,
                    (void    *)0, 			
                    (CPU_STK *)&SCIAScnKeyrepStack[0],		/* 浠诲姟 鍫嗘爤 浣嶇疆 */
                    (INT8U    )SCIAANDKEYREPPRIO,  /* 浼樺厛  */
                    (INT16U   )SCIAANDKEYREPPRIO,
                    (CPU_STK *)&SCIAScnKeyrepStack[SCIA_KEYREP_SIZE - 1u], 	/* 鏍堝簳鎸囬拡 512  */
                    (INT32U   )SCIA_KEYREP_SIZE,						/* 鍫嗘爤灏哄 512 */
                    (void    *)0,												/* 鐢ㄦ埛鎻愪緵 TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//----------------------
    OSTaskNameSet(SCIAANDKEYREPPRIO, (INT8U *)(void *)"Key", &os_err);  //
	return os_err;
}

//---------- WrFpga ----------------------
CPU_INT08U WakeUpWrFpga()
{
	INT8U os_err = OSTaskResume(START_WFPGA_PRIO); //START_WFPGA_PRIO  FPGA
	if(os_err != OS_ERR_NONE ) 
	{
		OSprintf("\nResumFpga:",os_err);
		DebugTrap(FUNCCALLERROR,0); //
	} 
	return os_err;
}

int ScibStrToScibOut_Tsk() // sicb cmd disp
{
	CPU_INT08U os_err;

   //-----------------------------------
    OSTaskCreateExt(ScibStrToScibOut ,
                    (void    *)0,
                    (CPU_STK *)&ScibStrToScibOutStack[0],
                    (INT8U    )SCIBDISPPRIO,
                    (INT16U   )SCIBDISPPRIO,
                    (CPU_STK *)&ScibStrToScibOutStack[SCIBInavtive_SIZE - 1u],
                    (INT32U   )SCIBInavtive_SIZE,
                    (void    *)0,												/*  TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//------- 命名 -----------------
    OSTaskNameSet(SCIBDISPPRIO, (INT8U *)(void *)"SCb", &os_err);  //
	return os_err;
}
extern int bThereAssistantThread;
int CreateSPICBoard_Tsk() //  C_Board
{
	CPU_INT08U os_err;

   //-----------------------------------
	bThereAssistantThread = 1; // 设置 辅助线程存在标志
    OSTaskCreateExt(WR_CBoard ,  
                    (void    *)0, 			
                    (CPU_STK *)&ReadSPIStack[0],		/*  */
                    (INT8U    )READCBOARDPRIO,
                    (INT16U   )READCBOARDPRIO,
                    (CPU_STK *)&ReadSPIStack[SPI_READ_SIZE - 1u], 	/* 512  */
                    (INT32U   )SPI_READ_SIZE,						/*  512 */
                    (void    *)0,												/*  TCB */
                    (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR));	/* OPTION */
	//------- ----------------
    OSTaskNameSet(READCBOARDPRIO, (INT8U *)(void *)"CBo", &os_err);  //
	return os_err;
}


//-----   3s  -------
void ShowStack(void) //
{
	CPU_SR_ALLOC();

	if(bStackDisp){
	DisplayTaskStack ();  
	OS_ENTER_CRITICAL();
	
	OSCPUUsage = 0;	//  0
	OS_EXIT_CRITICAL();
	}
}


extern void ResetToBootLoad();
int bUpdate_Enable = 0;
//-------- ----------
////extern int  KeyScanTimer;	// 瀹氭椂鍝嶅簲 
//extern char ScibRxBuf1[];
//extern int bSpecialParaWrite;

//
void  DisplayTaskStack (void) // // MiscellaneApp
{
    OS_TCB      *ptcb;
    INT8U        prio;
	int 		i = 0;
	CPU_SR_ALLOC();


    for (prio = 0u; prio <= OS_TASK_IDLE_PRIO; prio++) {
        ptcb = OSTCBPrioTbl[prio];
        if (ptcb != (OS_TCB *)0) {                               /* Make sure task 'ptcb' is ...   */
            if (ptcb != OS_TCB_RESERVED) {                       /* ... still valid.               */
				//if(pStr)	// 鏈夊唴瀛 鏄剧ず
				//{
					long FreeStk;
					//long used;
					CPU_CRITICAL_ENTER();
					FreeStk = ptcb->OSTCBStkSize-ptcb->OSTCBStkUsed;
					//used = ptcb->OSTCBStkUsed;
					CPU_CRITICAL_EXIT();
					 					
					if(++i %9 == 1)
						ssprintf("\n%s%-5ld",(char *)ptcb->OSTCBTaskName,FreeStk);
					else
						ssprintf("%s%-5ld",(char *)ptcb->OSTCBTaskName,FreeStk);
				//} 
            }

        }
    }
	ssprintf(" P:%-5d",OSCPUUsage);
	
}
//----------------- canopen -----------------------
void CanOpen_TSK(void *pdata) // canopen
{
	INT8U os_err;
	OS_FLAGS Flags_rdy;

	while(1)
	{
	    Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x00FF, 	/* 0,1,2,3 ,8*/
	    						OS_FLAG_WAIT_SET_ANY 		/* 任意位 */
								| OS_FLAG_CONSUME,   		/* 清除指定事件标志位 */
	    						0,  &os_err					/* 无限 等待，或 收到信号  */
	              			   ); 
		if(os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NONE ) // 闈炶秴鏃
			OSprintf("\nCanOpen:",os_err); // 鏄剧ず鍑洪

		//----- canopen 响应 ----------
		if(bCanOpenStart && (Flags_rdy)) // 0x00FF Sem_Flg
			App_CanOPenRep(Flags_rdy);	// canopen  , 8ms
	}

}
//------------------------------------------
void TimeDispatch_TSK(void *pdata) //分时分发程序 IniSetAlarm , MSetAlarm , 键扫描 与 响应程序
{
	INT8U os_err;
	OS_FLAGS Flags_rdy;

    while (1) { 
	    Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x0100,    /* 0,1,2,3 ,8*/
	    						OS_FLAG_WAIT_SET_ANY          /* 任意位 */
								| OS_FLAG_CONSUME,   	      /* 清除指定事件标志位 */
	    						1500,  &os_err			      /* 3s  等待，或 收到信号  */
	              			   ); 

		if(os_err != OS_ERR_NONE )// 非超时
			OSprintf("\nMtime:",os_err); // 显示出错码
		else
		{
			//----- 定时 分发  响应 , 非 10ms ----------
			if(Flags_rdy&0x0100) // Sem_Flg 0x0100
				MtimeDispatch();	//  定时 分发 , 含 键扫描 与 键响应
		}

	}	
}

//-------- 485 鎬荤嚎 ---------
extern U16 MotorsFlags;	// 鐢垫満鎺у埗 浣
extern U16 UserReadBit;
extern void ReadAllMotorErrorCode(int);  // MotorsFlags
extern void WriteNvaPressure(); // 0x36 设 定 裁 床 负 压 值 + 收料速度 +钻孔速度1+ 钻孔速度2 + 预留1+预留2+预留3+预留4
extern int UncodeZipfile_Frame_Thread();	// bExpand 影响指针移动。 文件解码， 根据 Zip_CL1解码文件到 File 中

void WR485Bus(void *pdata) // C 口 485 通信
{
	INT8U os_err;
	OS_FLAGS Flags_rdy;

    while (1) { 
	    Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)(0x81A00 | (1L<<26 | 1L<<21 | 1L<<22 | 1L<< 23 | 1L << 24 | 1L << 25 )), 	/*0x80200 0x200,0x400*/
	    						OS_FLAG_WAIT_SET_ANY 		/*  */
								| OS_FLAG_CONSUME,   		/*  */
	    						500,  &os_err				/* 1s  等待 */
	              			   ); 

		if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) //
			OSprintf("\nWr485:",os_err); //
		else
		{
			//----- SCIC 485  ----------
			if(Flags_rdy&0x0200 || (os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NONE) ) // 485 或  警报。 超时不响应 Sem_Flg 0x0200 ,  MotorsFlags
			{
				if(Flags_rdy&0x0200) // Sem_Flg 0x0200,  MotorsFlags
				{	ReadAllMotorErrorCode(UserReadBit);	}//
				else if(dspstatus == DSPALARM && MotorsFlags)  //  0.5s
				{	ReadAllMotorErrorCode(MotorsFlags);	}//   MotorsFlags
			}
			if(Flags_rdy&0x80000) // 向C口FZ1板写压力
			{
				WriteNvaPressure(); //向C口FZ1板写压力
			}
			//---- Scia,scic -------SCIA,SCIC 键值 响应 ---------
			if(Flags_rdy&0x0800) //  Sem_Flg 0x0800
			{
				KeyResponse();	//SCIA,SCIC 键值 响应
			}
			//--dsp io  XIN6Key,dspkey,Transkey, DSP 键响应 --------
			if(Flags_rdy&0x1000) // dsp  Sem_Flg 0x1000
			{
				DspKeyRep();	// dsp IO  dsp IO
			}
			//------- 功能扩展----由 SetSem_Flg 设置------------------
			if(Flags_rdy&(1L<<26)){
				UncodeZipfile_Frame_Thread();	// 解压一帧数据
			}
			if(Flags_rdy&(1L<<21)){

			}
			if(Flags_rdy&(1L<<22)){

			}
			if(Flags_rdy&(1L<<23)){

			}
			if(Flags_rdy&(1L<<24)){

			}
			if(Flags_rdy&(1L<<25)){

			}
		}
	}	
}


void SciaAndKeyRep_thread(void *pdata) // 键扫描 线程
{
	INT8U os_err;
	OS_FLAGS Flags_rdy;

    while (1) { 
	    Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x400, 	/* 0x400,0x800*/
	    						OS_FLAG_WAIT_SET_ANY
								| OS_FLAG_CONSUME,   		/*  */
	    						1000,  &os_err				/* 2s  超时溢出  */
	              			   ); 

	    if(bUpdate_Enable) { bUpdate_Enable = 0; ResetToBootLoad();}
		if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) //
			OSprintf("\nScia_Key:",os_err); // 非超时 出错
		else
		{
			//----- SCIA   -----数据读取 与响应   -----
			if(Flags_rdy&0x0400) // Sem_Flg 0x0400 , SCIA ，
			{
				ScaCmdRepandGetKey();	// 数据处理。由  ReadSicaToIntBuff 激活 。
			}
		}

	}	
}


//----------璇 SPI C Board 鍙傛暟   -----------------
extern U32 CBoardData;
int bEnSpiErrRead = 0;
extern int CBoardErrorCode;	//c 鏉 鍑洪敊鐮
extern BOOL CBoardMoveSend_A_tsk(int cmd,UINT *targetPos); //
extern unsigned int GetCBoardData_tsk(int cmd, unsigned int *data);
extern void StoporOnFZ1motor_BianZhouBianChai(int );	// 边走边裁 之 关闭 收料 电机，bPN_WMove = 0;	// 清除 边走边裁 的 PN 指令
extern void TSK_yield_TSK_RUN(); // 参数保存, 关吸气 2 功能.

void WR_CBoard(void *pdatax) //   SPI C Board    CcomFinishSem , PCCmdBox , 同时  做 一些 同步 实时任务
{
	INT8U os_err;
	U32 MSGdata;
	UINT data;
	int nRet,cmd;
	void *pData;
	INT8U Funno = 0;	// 功能号
	int dlyT = 2000;	// 4s 

	//------- C  SPI -----------------
	while (1) {  //

		pData = OSMboxPend(CBoard_Box,dlyT,&os_err);  // 100ms  扫描一次 OSMboxPost
		dlyT = 100;	// 200ms

		if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) // 非 超时
		{
			OSprintf("\nWr_CBoard:",os_err);
		}
		else
		{
			MSGdata = (U32)pData;

			if(os_err == OS_ERR_TIMEOUT) //  定时 溢出
			{
				if(bEnSpiErrRead)
				{
					if(GetCBoardData_tsk(GETCBOARDERRMARK,&data)) 	CBoardErrorCode = data;	//
				}
			}else{ //非 定时 溢出

				Funno 	= ((MSGdata>>24)&0x0FF);	// 取 最高 8 位
				data 	= (MSGdata & 0x0FFFF);  //
				switch(Funno)
				{
				//---  Cboard TSK ----------
				case 0:	// C 板 信息处理, 读C板数据
				{
//					if(!bNoCBoard) //  有 C 板 时的处理
//					{
//						cmd 	= ((MSGdata>>16) & 0x0FF); 	// cmd
//						nRet 	= CBoardMoveSend_A_tsk(cmd,&data); // 发送
//						//------ -----------
//						MSGdata = nRet;	//
//						MSGdata <<= 8;
//						MSGdata |= cmd; //
//						MSGdata <<= 16;
//						MSGdata |= data  ; // 鍙彇 8
//						CBoardData = MSGdata;	// 回传
//					}
					break;
				}
				//--------Fz1 板  边走边裁 关 收料 功能 ----------------
				case 1: //
					//ESTOP0;
					//StoporOnFZ1motor_BianZhouBianChai(data);	// 关闭 /开启 收料 GLSC
					break;

				//------ 执行 TSK_yield_TSK -----------
				case 2: // 执行
					//ESTOP0;
					TSK_yield_TSK_RUN();// 参数保存, 关吸气 2 功能.
					break;
				//------ 其它任务 --------------------------------
				default:
					break;
				}
			}


		}

	}
}


extern void ParaWriteWithEEprom();
extern void display_scib();
extern int bStackshow;
extern int bShowInfo,bSpecialParaWrite,bErrSave,bNeedSavePara;
extern void WriteErrorcodeBuftoEEropm();
extern void ExternalDataBufToEEprom();
extern void OffsetOrginSave_Write(); // 保存相对原点 使用

//command deal
void ScibStrToScibOut(void *pdata)  // 1。监控口命令显示。2。堆栈值显示，3。参数写入。  人机互动 信息 , 设置 或 读取
{

	CPU_INT08U os_err;
	OS_FLAGS Flags_rdy;
	//int dlytime =0;

	while (1)
	{
	    Flags_rdy =	OSFlagPend( Sem_Flg, (OS_FLAGS)(0x8000 |(1L<<26 |1L<<27 | 1L<<28 | 1L<<29 | 1L<< 30 | 1L << 31)) , 	/* 0x8000 */
	    						OS_FLAG_WAIT_SET_ANY
								| OS_FLAG_CONSUME,
	    						50,  &os_err				/* 100ms */
	              			   );
		//dlytime = 0;	// 0.1s  , 100ms
		if(os_err != OS_ERR_NONE  &&  os_err != OS_ERR_TIMEOUT)
			OSprintf("\nSCIB_:",os_err); //
		else
		{
			if(Flags_rdy& 0x8000){
				if(bShowInfo) 						display_scib();  // 由 bShowInfo 控制 显示  设置 bStackshow 标志。 受 bShowInfo 影响 显示, Interactive 交 互 响 应 的 显 示，
				if(bStackshow) { bStackshow = 0;	DisplayTaskStack (); }//显示 堆栈//
				if(bSpecialParaWrite || bErrSave || bNeedSavePara) ParaWriteWithEEprom();  // 写参数。  受 bSpecialParaWrite， bNeedSavePara-，dspstatus  影响
			}
			//------- 功能扩展----由 SetSem_Flg 设置  Sem_Flg 设置------------------
			if(Flags_rdy&(1L<<26)){ // 写 External 参数
				ExternalDataBufToEEprom();
			}
			if(Flags_rdy&(1L<<27)){ // 写缓存中的出错码
				WriteErrorcodeBuftoEEropm();	// 写缓存中的出错码
			}
			if(Flags_rdy&(1L<<28)){	// 写相对原点
				OffsetOrginSave_Write(); // 保存相对原点 使用
			}

			if(bNeedSavePara) { ParaWriteWithEEprom(); bNeedSavePara = 0; } // 写参数。补漏

			if(Flags_rdy&(1L<<29)){

			}
			if(Flags_rdy&(1L<<30)){

			}
			if(Flags_rdy&(0x80000000)){

			}

		}
	}
}


//---- The End --------------------------------
