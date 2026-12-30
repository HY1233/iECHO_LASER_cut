/*
*********************************************************************************************************
*                                     MICIRUM BOARD SUPPORT PACKAGE
*
*                             (c) Copyright 2014; Micrium, Inc.; Weston, FL
*
*               All rights reserved.  Protected by international copyright laws.
*               Knowledge of the source code may NOT be used to develop a similar product.
*               Please help us continue to provide the Embedded community with the finest
*               software available.  Your honesty is greatly appreciated.
*********************************************************************************************************
*/

/*
*********************************************************************************************************
*
*                                         BOARD SUPPORT PACKAGE
*
*                                             Delfino 28335
*                                                on the
*                                             TMDSDOCK28335
*                                            Experimenter Kit
*
* Filename      : bsp.c
* Version       : V1.00
* Programmer(s) : JFT
*********************************************************************************************************
*/

/*
*********************************************************************************************************
*                                             INCLUDE FILES
*********************************************************************************************************
*/

#define    BSP_MODULE
#include  <bsp.h> 
#include  <bsp_os.h>

#include  <os.h>

#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "DSP2833x_Globalprototypes.h" 
	//#include "XintForspi.h"
	//#include "Motion_cmd_fpga.h"
	#include "kory_COMMAND.h"  // 命令字符
	//#include "CutIOdef.h"
	//#include "KoryComm.h"
	//#include "EnCodeHPGL.h"
	//#include "ParaSet1.h"

//-----------------------------------
extern void iniManualvel(void);  // 手柄速度初始化 
extern void KoryModemIni(void);
extern void InitialDspIO(void);  //InitialSKdata
extern void InitFPGAData(void);
extern void ClrT1funtimer(void);	//T1 清 0 通用 定时器
extern void KoryComm_ini();
/*
*********************************************************************************************************
*                                            LOCAL DEFINES
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                           LOCAL CONSTANTS
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                          LOCAL DATA TYPES
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                            LOCAL TABLES
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                       LOCAL GLOBAL VARIABLES
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                      LOCAL FUNCTION PROTOTYPES
*********************************************************************************************************
*/

static  void  BSP_Int_Init(void);

//static  void  BSP_LED_Init(void);

static  void  BSP_PLL_Init(void);


/*
*********************************************************************************************************
*                                             REGISTERS
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                            REGISTER BITS
*********************************************************************************************************
*/


/*
*********************************************************************************************************
*                                     LOCAL CONFIGURATION ERRORS
*********************************************************************************************************
*/

#if ((CPU_CFG_TS_TMR_EN          != DEF_ENABLED) && \
     (APP_CFG_PROBE_OS_PLUGIN_EN == DEF_ENABLED) && \
     (OS_PROBE_HOOKS_EN          == 1))
#error  "CPU_CFG_TS_EN                  illegally #define'd in 'cpu.h'"
#error  "                              [MUST be  DEF_ENABLED] when    "
#error  "                               using uC/Probe COM modules    "
#endif

/*----------------------------------------------------------*/
extern Uint16 RamFuncs_loadstart;
extern Uint16 RamFuncs_loadsize;
extern Uint16 RamFuncs_runstart;

extern Uint16 DELAYUS_runstart;
extern Uint16 DELAYUS_loadsize;
extern Uint16 DELAYUS_loadstart;

extern Uint16 CRC16_Table_loadstart;
extern Uint16 CRC16_Table_loadsize;
extern Uint16 CRC16_Table_runstart;

extern Uint16 FPUTABLES_loadstart;
extern Uint16 FPUTABLES_loadsize;
extern Uint16 FPUTABLES_runstart;

extern Uint16 FastFPU_API_loadstart;
extern Uint16 FastFPU_API_loadsize;
extern Uint16 FastFPU_API_runstart;

#include <math.h>
#include <float.h>

#if DBL_MANT_DIG == FLT_MANT_DIG
float cosf(float x) { return cos(x); }
float sinf(float x) { return sin(x); }
float sqrtf(float x) { return sqrt(x); }
#endif

extern int 			NoFpgaINTtime; 
extern volatile int dspstatus;   //dsp状态
//extern int  		AlarmStatus;	//报警记录 

//--------------------------------------
extern void init_zone7(void);
extern void InitGpio(void);
/*
*********************************************************************************************************
*                                               BSP_Init()
*
* Description : Initialize the Board Support Package (BSP).
*
* Argument(s) : none.
*
* Return(s)   : none.
*
* Caller(s)   : Application.
*
* Note(s)     : (1) This function SHOULD be called before any other BSP function is called.
*********************************************************************************************************
*/
extern void initializeHsensor(void);
extern void InitializeXintForspi(void);
//extern void InitAdc_iecho(void);
//extern void InitMcbspbGpioTospiB(void);
//int bErrorSaved = 0;	//出错 标志已保存标志 
//int bInterruptErrSaved = 0;	// 中 出错 码 保存用 

extern void DspInitialize2(void); // 由 BSP_Init 调用 
extern void ADCcalibrationDriverInit();	// ADC 校正 初始化

int test;
void  BSP_Init (void)  /* 开启 PIE, 1~128 中断 指向 BSP_IntHandlerDummy, INT14--TIMER2, RTOSINT-->CPU_RTOS , 时钟 150Mhz,IO 口初始化, LED */
{
                                                                /* Allow access to protected registers and regions.     */
    asm(" EALLOW");
                                                                /* Disable interrupts.                                  */
    CPU_IntDis();	/* 关中断, 仅仅 上电用一次,   */ 
                                                                /* Debugger can access registers and memory.            */
    asm(" CLRC DBGM");

	//--- Copy all Flash se ctions that need to run from RAM (use memcpy() from RTS library)
	// Section RamFuncs contains user defined code that runs from CSM secured RAM
	memcpy(&RamFuncs_runstart, &RamFuncs_loadstart, (Uint32)&RamFuncs_loadsize);
	memcpy(&DELAYUS_runstart, &DELAYUS_loadstart, (Uint32)&DELAYUS_loadsize);
	memcpy(&CRC16_Table_runstart, &CRC16_Table_loadstart, (Uint32)&CRC16_Table_loadsize);

	memcpy(&FPUTABLES_runstart, &FPUTABLES_loadstart, (Uint32)&FPUTABLES_loadsize);
	memcpy(&FastFPU_API_runstart, &FastFPU_API_loadstart, (Uint32)&FastFPU_API_loadsize);


	//--------------------------------------------
	InitPieCtrl(); //PIEIER 全清0 , 由 BSP_Int_Init 初始化 向量地址 
                                                                /* Configure interrupts.                                */
					/* INT14 -->BSP_OS_TIMER2_TickHandler ,RTOSINT-->OS_CPU_RTOSINT_Handler */
    BSP_Int_Init();	/*  开启 PIE,1~128 中断 指向 BSP_IntHandlerDummy, INT14--TIMER2, RTOSINT-->CPU_RTOS */
                                                                /* Configure system clock.                              */

    BSP_PLL_Init(); /* 初始化 时钟 150Mhz */
       

	//--- Initialize the Flash and OTP , 会关掉 EALLOW, 会调用 EDIS ----------
	InitFlash();			// 与 2.2.6 without OS 同	// Initialize the Flash



	//-------初始化 周边 设备 时钟 --------------------------
	InitPeripheralClocks();  // 与 BSP_PLL_Init 合并 才完成 InitSysCtrl 的功能 

  //---- Initialize DMA, ADC, 中断 未开 ------
	DMAInitialize(); 	// 只 reset DMA, 
    InitAdc_iecho();	// 只 reset ADC , 未配
    ADCcalibrationDriverInit(); // 初始化 ADC校正 程序

	//---------初 始 IO 口 --------------
	InitGpio();
    InitSpiaGpio();			// FPGA 读写口--SPIA,------GPIO54,55,56,57
    InitMcbspbGpioTospiB();	// EEprom,   mcbsp_spi_b  eeprom
    InitSciGpio();			// communication by scia scib scic   
	InitializeXintForspi();  //FPGA---INT ,RESET,SUCCEED 口, SPIA 辅助 IO 口
	spi_fifo_init();	  	 //FPGA READ/WRITE---SPIA 读写 GPIO54,55,56,57

	// for high check  interrupt, Auto adjust high  
    initializeHsensor();		//Initialize Hsensor for Hight 


	//--- 关所有 中断 -----------
    IER = 0x0000;
    IFR = 0x0000;  // 清中断标志 
 	
	//InitPieCtrl(); // 前面已有 , PIEIER 全清0 
	//InitPieVectTable(); //由 前面的 BSP_Int_Init 取代 

	//------ 3 串口 中断向量 初始化 , 所有中断都 不开 , 由 PIE_Interrupt_Start 统一 开启 ---------------------
	EALLOW;
	// spiRx,spiTx;( fiforx,fifotx, 未用 )
	BSP_IntVectSet(BSP_INT_ID_INT6_1,&spiRxFifoIsr); 	// 未用 6.1 FPGA 接收 中断 
	BSP_IntVectSet(BSP_INT_ID_INT6_2,&spiTxFifoIsr); 	// 未用 6.2 FPGA 发送 中断 
	// timer0, timer1 
	BSP_IntVectSet(BSP_INT_ID_INT1_7,&cpu_timer0_isr);	// 1.7-->38 Timer0 中断 5ms 
	BSP_IntVectSet(BSP_INT_ID_INT13, &cpu_timer1_isr);	// xint13 Timer1 定时 中断  
	// scia,scib,scic  
	BSP_IntVectSet(BSP_INT_ID_INT9_1,sciaRxFifoIsr);  // 数据 Rx scia
	BSP_IntVectSet(BSP_INT_ID_INT9_2,sciaTxFifoIsr);  // 数据 Tx scia
	BSP_IntVectSet(BSP_INT_ID_INT9_3,scibRxFifoIsr);  // 监控 Rx scib
	BSP_IntVectSet(BSP_INT_ID_INT9_4,scibTxFifoIsr);  // 监控 Tx scib
	BSP_IntVectSet(BSP_INT_ID_INT8_5,scicRxFifoIsr);  // FZ1 scic Rx
	BSP_IntVectSet(BSP_INT_ID_INT8_6,scicTxFifoIsr);  // FZ1 scic Tx
	// xint,highchk, 脉冲发送中断 与 高度检测 中 断 
	BSP_IntVectSet(BSP_INT_ID_INT12_1,&xint3_isr);		// 12_1 FPGA 读数请求 中断, 外部中断  
	BSP_IntVectSet(BSP_INT_ID_INT1_5 ,&HSensorChk_isr);	// 1_5 高度检测 中断  
	// ADC, DMA2,DMA3
	BSP_IntVectSet(BSP_INT_ID_INT7_1,&local_DINTCH1_ISR);  //7.1  Calculate ADC value	// Point to DMA CH1 ISR
	BSP_IntVectSet(BSP_INT_ID_INT7_2,&local_DINTCH2_ISR);  //7.2 Set DMA2 data  finish	// Point to DMA CH2 ISR
	BSP_IntVectSet(BSP_INT_ID_INT7_3,&local_DINTCH3_ISR);  //7.3 Set DMA3 data  finish	// Point to DMA CH3 ISR

	//------CANa,b 中断向量 --------------
	BSP_IntVectSet(BSP_INT_ID_INT9_5,&ECanaINT0_Isr);  //9.5 ECAN0INTA
	BSP_IntVectSet(BSP_INT_ID_INT9_6,&ECanaINT1_Isr);  //9.6 ECAN1INTA
	BSP_IntVectSet(BSP_INT_ID_INT9_7,&ECanbINT0_Isr);  //9.7 ECAN0INTB
	BSP_IntVectSet(BSP_INT_ID_INT9_8,&ECanbINT1_Isr);  //9.8 ECAN1INTB

	EDIS;	

	//------RAM  初始化 外存 设备----------------
	init_zone7();		//Set XINTF   Read XRam   
	//------- ram 成功 检测 -------------------
    XintfSetChk(0);  // XINTF 设 置 是 否 成 功 检 测 , 不 成 功 则 复 位 

   //spi_fifo_init();	  // 前面 已有 , Read FPGA , Initialize the SPI only 
   mcbsp_init_dlb();  	  // Read EEprom, only initialize the Mcbsp

	//-------- SCIA,B,C 3 串口 初始化 ----------------
	scia_fifo_init();  // Init SCI-A
	scib_fifo_init();  // Init SCI-B // 监控 
	//scic_fifo_init();	//init SCI-C

	//------只初始化FPGA所需数 --------------------
    InitFPGAData();	 //只初始化FPGA所需数  , 但 不 送 入 FPGA , bTakeaway(旧的自动对刀) 清 0 (表示刀具未放好
 
	//------- timer0,timer1 时钟 中断 -----------------
   InitCpuTimers();   //timer0,1, timer2 系统 时钟  

   //-------- TIME0 5MS ---------
   ConfigCpuTimer(&CpuTimer0, 150, 5000); //5ms
   StartTimer0();
	// 时钟设置 
   ConfigTimer_clock(&CpuTimer1);	//28 S  实为 real: 0xFFFFFFFF  //65535 ms  
   ClrT1funtimer();	// 请所有 T1 计时区
   StartTimer1();

   //CpuTimer0Regs.TCR.all = 0x4001; //TIE = 1,TSS = 0 start timer, Use write-only instruction to set TSS bit = 0
   //CpuTimer1Regs.TCR.all = 0x4001; //TIE = 1,TSS = 0 start timer, Use write-only instruction to set TSS bit = 0
	//setTimer1(200000); // 测试用 
	//-------xint interrupt  FPGA------------
   	XIntruptRegs.XINT3CR.bit.POLARITY = 1;  	//rising edge interrupt
   	XIntruptRegs.XINT3CR.bit.ENABLE = 0;		//12_1 中断 禁止 脉冲发 送中断 //xint3

	// ------BK3 对刀方式 HighChk 中断用 , 高度检测用--------- 
	XIntruptRegs.XINT2CR.bit.ENABLE = 0;	// 1_5 禁止 高度 中断		// 允 许 XINT2 中 断 , 高 度 自 动 检 测  用 
	XIntruptRegs.XINT2CR.bit.POLARITY =1;	//rising edge interrupt

	//------------ RAM 检测时会清除 ， 需重新初始化 --------------------
	KoryComm_ini();			// 变量初始化, 开中断前使用

// ----------开 对应 局部 中断 及 PIE 中断, 由 PIE_Interrupt_Start 统一 开----------------------
	// 	PIE_Interrupt_Start 统一 开启 组中断 
   PieCtrlRegs.PIECTRL.bit.ENPIE = 1;   // Enable the PIE block
//-------------------------------------------------------------
										 
//----------MotionVarBlock ------//初 始 化 运 动 命 令 ,fpga未启 -------------------------------------------------
   InitialMotion();  	//初 始 化 运 动 命 令 ,fpga未启

	//----- 非 DspInitialize 中的 程序, 原主程序 用 ------
	//MutexSingleINI();	// 互斥信号 初始化 	, 未开中断
	
	DspInitialize2();
 	//-------------Initialize the DSP-, 完成后 中断可用 ----------------------------

    CPU_IntEn();  /* 开中断, 仅仅 上电用一次,   */ 
}


/*
*********************************************************************************************************
*                                            BSP_Tick_Init()
*
* Description : Initialize all the peripherals that required OS Tick services (OS initialized)
*
* Argument(s) : none.
*
* Return(s)   : none.
*
* Caller(s)   : Application.
*
* Note(s)     : none.
*********************************************************************************************************
*/

void BSP_Tick_Init (void) /* 配置 Timer2 的 tick 次数 为 OS_TICKS_PER_SEC/秒, 并开 timer2 中断 INT14 */
{
#if (!defined(OS_CFG_DYN_TICK_EN) || (OS_CFG_DYN_TICK_EN != DEF_ENABLED)) /* 时间 tick 不动态改变 */
    CPU_INT32U  cpu_clk_freq;   /* 有效 */
    CPU_INT32U  cnts;
#endif


#if (defined(OS_CFG_DYN_TICK_EN) && (OS_CFG_DYN_TICK_EN == DEF_ENABLED)) /* 无效 */
    BSP_OS_Dyn_TickInit();                                      /* Init uC/OS dynamic time source.                      */
#else
    cpu_clk_freq = BSP_CPU_ClkFreq();     /* 有效, 150000000hz */            /* Determine TIMER2 reference freq.                     */

#if (OS_VERSION >= 30000u) 
    cnts = cpu_clk_freq / (CPU_INT32U)OSCfg_TickRate_Hz;   /* 无效 */  /* Determine nbr TIMER2 increments.                     */
#else
    cnts = cpu_clk_freq / (CPU_INT32U)OS_TICKS_PER_SEC; /*  有效 */  /* Determine nbr TIMER2 increments.                     */
#endif
    BSP_OS_TIMER2_TickInit(cnts);  /*配置 Timer2 的 tick 次数 为 OS_TICKS_PER_SEC/秒, 并开 中断 INT14*/     /* Init uC/OS periodic time src (TIMER2).               */
#endif
}


/*
*********************************************************************************************************
*                                            BSP_CPU_ClkFreq()
*
* Description : Read CPU registers to determine the CPU clock frequency of the chip.
*
* Argument(s) : none.
*
* Return(s)   : The CPU clock frequency, in Hz.
*
* Caller(s)   : Application, BSP_Tick_Init().
*
* Note(s)     : none.
*********************************************************************************************************
*/

CPU_INT32U  BSP_CPU_ClkFreq (void)
{
  return ((CPU_INT32U)150000000UL);                             /* The board runs the CPU at 150 MHz.                   */
}


/*
*********************************************************************************************************
*                                             BSP_Int_Init()
*
* Description : Initializes the default vector table and moves it to PIE Vector RAM.
*
* Argument(s) : none.
*
* Return(s)   : none.
*
* Caller(s)   : BSP_Init().
*
* Note(s)     : none.
*********************************************************************************************************
*/

void  BSP_Int_Init (void)  /*开启 PIE,1~128 中断 指向 BSP_IntHandlerDummy, INT14--TIMER2, RTOSINT-->CPU_RTOS */  
{
    CPU_DATA  intid;		// unsigned short

                                                                /* Enable PIE. */
    BSP_PIE_CTRL |= BSP_PIE_CTRL_ENPIE;		/* 开启 PIE, PIE_CTR(R0xce0) = 1 */
                                                                /* Build vector table in PIE RAM.                       */
    /* 所有中断 除 0 外, 都指向 BSP_IntHandlerDummy  */                                                      /*   Set Dummy Handler for all interrupts.              */
    for (intid = 1; intid < BSP_INT_SRC_NBR; ++intid) { 
        BSP_IntVectSet(intid, BSP_IntHandlerDummy);		/* BSP_IntHandlerDummy中断 嵌套 计数,清 PIE  应答,任务切换, 将 中断 向量地址 送入 __BSP_VectorTable 中 */
    }
                                                                /*   Set TIMER2 (Tick) Interrupt handler.               */
    BSP_IntVectSet(BSP_INT_ID_INT14  , BSP_OS_TIMER2_TickHandler);  /* 时基 中断 */
                                                                /*   Set RTOSINT (Context Switch) Interrupt handler.    */
    BSP_IntVectSet(BSP_INT_ID_RTOSINT, OS_CPU_RTOSINT_Handler); /* 汇编实 时 上下文 切换 */

	BSP_IntVectSet(BSP_INT_ID_ILLEGAL,ILLEGAL_ISR);	// 非法指令 陷阱 
}


/*
*********************************************************************************************************
*                                             BSP_LED_Init()
*
* Description : Initializes GPIO-A and GPIO-B to drive the four LEDs.
*
* Argument(s) : none.
*
* Return(s)   : none.
*
* Caller(s)   : BSP_Init().
*
* Note(s)     : none.
*********************************************************************************************************
*/


//void  BSP_LED_Init (void)  /* IO 口初始化 */
//{
//                                                                /* Set pins as GPIO. MUX = 00, GMUX = 00.               */
//                                                                /*   LD2 (GPIO-A, 31)                                   */
//    BSP_GPIO_GPAMUX2  &= ~(BSP_GPIO_GPAMUX2_MASK  << ((BSP_GPIO_31_SHIFT-16) << 1));
//                                                                /*   LD3 (GPIO-B, 34)                                   */
//    BSP_GPIO_GPBMUX1  &= ~(BSP_GPIO_GPBMUX1_MASK  << (BSP_GPIO_34_SHIFT << 1));
//
//                                                                /* Set pins as outputs.                                 */
//                                                                /*   LD2 (GPIO-A, 31)                                   */
//    BSP_GPIO_GPADIR |= (BSP_GPIO_GPADIR_OUT << BSP_GPIO_31_SHIFT);
//                                                                /*   LD3 (GPIO-B, 34)                                   */
//    BSP_GPIO_GPBDIR |= (BSP_GPIO_GPBDIR_OUT << BSP_GPIO_34_SHIFT);
//
//                                                                /* Turn off internal pull-up resistor.                  */
//                                                                /*   LD2 (GPIO-A, 31)                                   */
//    BSP_GPIO_GPAPUD |= (BSP_GPIO_GPAPUD_DIS << BSP_GPIO_31_SHIFT);
//                                                                /*   LD3 (GPIO-B, 34)                                   */
//    BSP_GPIO_GPBPUD |= (BSP_GPIO_GPBPUD_DIS << BSP_GPIO_34_SHIFT);
//}


/*
*********************************************************************************************************
*                                             BSP_PLL_Init()
*
* Description : Sets the core's operating frequency at (30 MHz*10)/2 = 150 MHz.
*
* Argument(s) : none.
*
* Return(s)   : none.
*
* Caller(s)   : BSP_Init().
*
* Note(s)     : none.
*********************************************************************************************************
*/

void  BSP_PLL_Init (void)   // 设定 时钟 150Mhz
{
                                                                /* Check if OSCCLK is missing.                          */
    while ((BSP_PLL_STS & BSP_PLL_STS_MCLKSTS) > 0u) {  /* 无晶振, 死锁, if(SysCtrlRegs.PLLSTS.bit.MCLKSTS != 0) */
        ;
    }
	/*  DIVSEL MUST be 0 before PLLCR can be changed from 0000, 调用 前已使用 EALLOW  */
     /* 先使 DIVSEL=0, 即为 4 分频. 不为0 前 PLLCR 不能修改 */         /* Set CLKIN divider to 4.                              */
    BSP_PLL_STS = (BSP_PLL_STS & ~BSP_PLL_STS_DIVSEL_MASK) | BSP_PLL_STS_DIVSEL_DIV4;

                                                                /* Disable OSCCLK failure detection.                    */
    BSP_PLL_STS |= BSP_PLL_STS_MCLKOFF;  /* 关闭检测标志 */
                                                                /* Set multiplier to 6.                                */
    BSP_PLL_CR = (BSP_PLL_CR & ~BSP_PLL_CR_DIV_MASK) | BSP_PLL_CR_DIV_SIX;
                                                                /* Wait until PLL locks.                                */
    while ((BSP_PLL_STS & BSP_PLL_STS_PLLLOCKS) == 0u) {
        ;
    }
                                                                /* Set CLKIN divider to 2.                              */
    BSP_PLL_STS = (BSP_PLL_STS & ~BSP_PLL_STS_DIVSEL_MASK) | BSP_PLL_STS_DIVSEL_DIV2;

                                                                /* Enable OSCCLK failure detection.                     */
    BSP_PLL_STS &= ~BSP_PLL_STS_MCLKOFF; /* 打开检测标志 */
                                                                /* Wait until PLL locks.                                */
    while ((BSP_PLL_STS & BSP_PLL_STS_PLLLOCKS) == 0u) {
        ;
    }
                                                                /* C28x CLKIN = OSCCLK*6/2 = 50 MHz*10/2 = 150 MHz.    */
}

void PIE_Interrupt_Start()
{
	// FPGA 发送 接收 中断 
	//BSP_IntEn(BSP_INT_ID_INT6_1);	// 接收 中断
	//BSP_IntEn(BSP_INT_ID_INT6_2);	// 发送 中断
	// timer0 , 5ms, 中断, 由 使用则打开 CutterMain 打开 
	//BSP_IntEn(BSP_INT_ID_INT1_7);	// timer0 , 5ms 中断 , FPGA 读数中断,
	// timer1  定时 中断  
	BSP_IntEn(BSP_INT_ID_INT13);	// timer1 , 定时 中断 
	// scia,scib,scic
	BSP_IntEn(BSP_INT_ID_INT9_1); // SCIA	RX
	BSP_IntEn(BSP_INT_ID_INT9_2); // SCIA	TX
	BSP_IntEn(BSP_INT_ID_INT9_3); // SCIB 	RX
	BSP_IntEn(BSP_INT_ID_INT9_4); // SCIB	 TX
	BSP_IntEn(BSP_INT_ID_INT8_5); // SCIC	FZ1	RX
	BSP_IntEn(BSP_INT_ID_INT8_6); // SCIC	FZ1	TX
	// xint,highchk, 脉冲发送中断 与 高度检测 中 断 
	BSP_IntEn(BSP_INT_ID_INT12_1);	// FPGA 发送 请求 中断,  xint3  
	// 高度检测 
	//BSP_IntEn(BSP_INT_ID_INT1_5);	//不需开启, 由 调用 程序 开启  1.5 高度检测 中断
	// ADC, DMA 中 断  
	BSP_IntEn(BSP_INT_ID_INT7_1);	//7.1 Calculate ADC value	// Point to DMA CH1 ISR
	BSP_IntEn(BSP_INT_ID_INT7_2);	//7.2 Set DMA2 data  finish	// Point to DMA CH2 ISR
	BSP_IntEn(BSP_INT_ID_INT7_3);	//7.3 Set DMA3 data  finish	// Point to DMA CH3 ISR
	// CANa,b 中断向量 , 不需要 在此开启 , 初始化才 由初如程序 开启 
	//BSP_IntEn(BSP_INT_ID_INT9_5);	 //9.5 ECAN0INTA
	//BSP_IntEn(BSP_INT_ID_INT9_6);	 //9.6 ECAN1INTA
	//BSP_IntEn(BSP_INT_ID_INT9_7);	 //9.7 ECAN0INTB
	//BSP_IntEn(BSP_INT_ID_INT9_8);	 //9.8 ECAN1INTB

	//------- 以上 组中断 --6,1,9,8,12,7,9------
	//BSP_IntEn(BSP_INT_ID_INT6);  // IER6	
	BSP_IntEn(BSP_INT_ID_INT1);  // IER1
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9
	BSP_IntEn(BSP_INT_ID_INT8);  // IER8
	BSP_IntEn(BSP_INT_ID_INT12); // IER12
	BSP_IntEn(BSP_INT_ID_INT7);  // IER7
	BSP_IntEn(BSP_INT_ID_INT9);  // IER9

}




//-------------- The End----------------------
//-------------- The End----------------------
//-------------- The End----------------------
//-------------- The End----------------------
//-------------- The End----------------------
//-------------- The End----------------------
//-------------- The End----------------------
