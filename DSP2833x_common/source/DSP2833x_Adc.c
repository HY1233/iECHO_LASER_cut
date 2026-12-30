// TI File $Revision: /main/5 $
// Checkin $Date: October 23, 2007   13:34:09 $
//###########################################################################
//
// FILE:	DSP2833x_Adc.c
//
// TITLE:	DSP2833x ADC Initialization & Support Functions.
//
//###########################################################################
// $TI Release: DSP2833x/DSP2823x C/C++ Header Files V1.31 $
// $Release Date: August 4, 2009 $
//###########################################################################


#include "..\include\F28335_cutter.h"				// Main include file
#include "DSP28x_Project.h"     // Device Headerfile and Include File
#include "include\Type_def.h"
#include "CutIOdef.h"
#include "KoryComm.h"
#include "kory_COMMAND.h"
//--------------------------------
#include "Display_cut.h"

#include <bsp.h>

//---------------------------------------------------------------------------
extern I16 MSetAlarm( timeCallback_x callback, U32 msvalue, U32 msperiod,timeCallback_x *callback_o); // T1  TimeDispatch_TSK
extern I16 MDelAlarm(I16 handle,timeCallback_x callback); // T1, handle 句柄 ,清除 警报 提醒


//---------------------------------
#define ADC_usDELAY  5000L

#pragma DATA_SECTION(AdcBlock,"ADC_Block");	//EEPROM影射区 ADC_Block
//#pragma DATA_SECTION(AdcVal,"ADC_Block");	//EEPROM影射区 ADC_Block

volatile  U16 AdcBlock[ADC_BUF_LEN];	// [ADC_BUF_LEN];  //60  ADC_BUF_LEN
ADC_CALIBRATION_DRIVER_VARS AdcVal;     // AdcBlock
int	DisplayAdcVal[20];	//
int AKI_disp_block[10];	// AKI 显示
int Aki_Cal_Base_bak1[10];
int Aki_Cal_Base_bak2[10];
int Aki_Base_bak;
int Base_Aki=0;
int BaseAkiCal_cnt1 = 0, BaseAkiCal_cnt2 = 0;// Aki_Cal_Base

#define REF_HIGH_IDEAL_COUNT	4095	// 2.475==3。0 ==> ADCVAL = 2.475v/3.0v * 4096 = 4095 , 最高
#define REF_LOW_IDEAL_COUNT		2048	// 1.2375==> ADCVAL =  REF_HIGH_IDEAL_COUNT/2.0

//--------------------------------------
void ADCcalibrationDriverInit()
{


	ADC_CALIBRATION_DRIVER_VARS *v = &AdcVal;
    //----------------------------------------------------------------------
	// Initialize structure variables:
	//
    v->RefHighChAddr     = (void *)&ADC_REF_HI_CH;
    v->RefLowChAddr      = (void *)&ADC_REF_LOW_CH;
    v->Ch0Addr           = (void *)&ADCA0CH0;
    v->RefHighIdealCount = REF_HIGH_IDEAL_COUNT;
    v->RefLowIdealCount  = REF_LOW_IDEAL_COUNT;
    v->Avg_RefLowActualCount  = 0;
    v->Avg_RefHighActualCount = 0;
    v->CalGain   = 0;
    v->CalOffset = 0;
    v->ch0  = 0;
    v->ch1  = 0;
    v->ch2  = 0;
    v->ch3  = 0;
    v->ch4  = 0;
    v->ch5  = 0;
    v->ch6  = 0;
    v->ch7  = 0;
    v->ch8  = 0;
    v->ch9  = 0;
//    v->ch10 = 0;
//    v->ch11 = 0;
//    v->ch12 = 0;
//    v->ch13 = 0;
//    v->ch14 = 0;
//    v->ch15 = 0;

    //----------------------------------------------------------------------
	// Pre-initialize ADC reference values:
	//
	//v->Avg_RefHighActualCount=*(v->RefHighChAddr);
	//v->Avg_RefLowActualCount=*(v->RefLowChAddr);
}

//---------------------------------------------------------------------------
// InitAdc:
//---------------------------------------------------------------------------
// This function initializes ADC to a known state.
//
void InitAdc_iecho(void)
{
    extern void DSP28x_usDelay(Uint32 Count);


    // *IMPORTANT*
	// The ADC_cal function, which  copies the ADC calibration values from TI reserved
	// OTP into the ADCREFSEL and ADCOFFTRIM registers, occurs automatically in the
	// Boot ROM. If the boot ROM code is bypassed during the debug process, the
	// following function MUST be called for the ADC to function according
	// to specification. The clocks to the ADC MUST be enabled before calling this
	// function.
	// See the device data manual and/or the ADC Reference
	// Manual for more information.

	    EALLOW;
		SysCtrlRegs.PCLKCR0.bit.ADCENCLK = 1;
		ADC_cal();
		EDIS;


    // To powerup the ADC the ADCENCLK bit should be set first to enable
    // clocks, followed by powering up the bandgap, reference circuitry, and ADC core.
    // Before the first conversion is performed a 5ms delay must be observed
	// after power up to give all analog circuits time to power up and settle

    // Please note that for the delay function below to operate correctly the
	// CPU_RATE define statement in the DSP2833x_Examples.h file must
	// contain the correct CPU clock period in nanoseconds.
	// HSPCLK = 75Mhz
    AdcRegs.ADCTRL3.all = 0x00E0;  // 内部上电, 内部电源, 单路采样, Power up bandgap/reference/ADC circuits
	// bit 15-8      0's:    reserved
	// bit 7-6       11:     ADCBGRFDN, reference power, 00=off, 11=on
	// bit 5         1:      ADCPWDN, main ADC power, 0=off, 1=on
	// bit 4-1       0000:   ADCCLKPS, clock prescaler, 0 表示 FCLK= HSPCLK/(ADCTRL1[7] + 1)
	// bit 0         0:      SMODE_SEL, 0=sequential sampling, 1=simultaneous sampling

    US_DELAY(ADC_usDELAY);         // Delay before converting ADC channels
}

/*
// InitEPwm for SOC 10kHz
void HRPWM_Config()	//InitEPwm  //f =  150M/preciod  测试时使用 10K/16 = 625Hz
{
//---------------------------------------------------------------------
//--- Must disable the clock to the ePWM modules if you       
//--- want all ePWM modules synchronized.
//---------------------------------------------------------------------
	EALLOW;	//asm(" EALLOW");						// Enable EALLOW protected register access
	SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 0;
	EDIS;	//asm(" EDIS");		
					// Disable EALLOW protected register access
//----- EPwm5 ----150K PWM 振动刀 速度 ---------------
	EPwm5Regs.TBCTL.bit.PRDLD = TB_IMMEDIATE;	        // set Immediate load
	EPwm5Regs.TBPRD = PWM_PERIOD; 					// 150kHz,  period-1;		                    // PWM frequency = 1 / period
	EPwm5Regs.CMPB = 100;	//period / 2;	                    // set duty 50% initially
	EPwm5Regs.TBPHS.all = 0;
	EPwm5Regs.TBCTR = 0;

	EPwm5Regs.TBCTL.bit.CTRMODE 		= TB_COUNT_UP;
	EPwm5Regs.TBCTL.bit.PHSEN 			= TB_DISABLE;		        //
	EPwm5Regs.TBCTL.bit.SYNCOSEL 		= TB_SYNC_DISABLE;
	EPwm5Regs.TBCTL.bit.HSPCLKDIV 		= TB_DIV1;
	EPwm5Regs.TBCTL.bit.CLKDIV 			= TB_DIV1;			// 分 频

	EPwm5Regs.CMPCTL.bit.LOADBMODE 		= CC_CTR_ZERO;
	EPwm5Regs.CMPCTL.bit.SHDWBMODE 		= CC_SHADOW;

	EPwm5Regs.AQCTLB.bit.ZRO 			= AQ_CLEAR;	//AQ_SET;
	EPwm5Regs.AQCTLB.bit.CBU 			= AQ_SET;	//AQ_CLEAR;


//----- EPwm6 ----10kHz  ADC 用-----XIN12 测试验证 频率 值 CN1-92----------
	EPwm6Regs.TBCTL.bit.PRDLD = TB_IMMEDIATE;	        // set Immediate load
	EPwm6Regs.TBPRD = ADC_SAMPLE_PERIOD;		//15000= 10kHz, Setup period (one off so DMA transfer will be obvious)
	EPwm6Regs.CMPB =  ADC_SAMPLE_PERIOD/3;		//period / 3;	                    // set duty 50% initially
	EPwm6Regs.TBPHS.all = 0;
	EPwm6Regs.TBCTR = 0;
	EPwm6Regs.TBCTL.bit.CTRMODE 	= TB_COUNT_UP;
	EPwm6Regs.TBCTL.bit.PHSEN 		= TB_DISABLE;		        //
	EPwm6Regs.TBCTL.bit.SYNCOSEL 	= TB_SYNC_DISABLE;
	EPwm6Regs.TBCTL.bit.HSPCLKDIV 	= TB_DIV1;			// 分频 1
	EPwm6Regs.TBCTL.bit.CLKDIV 		= TB_DIV1;			// 分 频 1
	EPwm6Regs.CMPCTL.bit.LOADBMODE 	= CC_CTR_ZERO;
	EPwm6Regs.CMPCTL.bit.SHDWBMODE 	= CC_SHADOW;
	EPwm6Regs.AQCTLB.bit.ZRO 		= AQ_CLEAR;	//AQ_SET;  // PWM toggle high/low
	EPwm6Regs.AQCTLB.bit.CBU 		= AQ_SET;	//AQ_CLEAR;


	//--------SOCA , 允许 产生 10kHz SOCA ADC 转换脉冲 -----------
	EPwm6Regs.ETPS.all = 0x0100;			// 1 个周期 启动 ADC, Configure SOCA  , 100us
// bit 15-14     00:     EPWMxSOCB, read-only
// bit 13-12     00:     SOCBPRD, don't care
// bit 11-10     00:     EPWMxSOCA, read-only
// bit 9-8       01:     SOCAPRD, 01 = generate SOCA on first event
// bit 7-4       0000:   reserved
// bit 3-2       00:     INTCNT, don't care
// bit 1-0       00:     INTPRD, don't care

//--------- 未启动 SOCA to ADC ----------
	EPwm6Regs.ETSEL.all = 0x0000;			// Enable SOCA to ADC 0x0A00
// bit 15        0:      SOCBEN, 0 = disable SOCB
// bit 14-12     000:    SOCBSEL, don't care
// bit 11        1:      SOCAEN, 1 = enable SOCA
// bit 10-8      010:    SOCASEL, 010 = SOCA on PRD event
// bit 7-4       0000:   reserved
// bit 3         0:      INTEN, 0 = disable interrupt
// bit 2-0       000:    INTSEL, don't care

//---------------------------------------------------------------------
//--- Enable the clocks to the ePWM module.                   
//--- Note: this should be done after all ePWM modules are configured
//--- to ensure synchronization between the ePWM modules.
//---------------------------------------------------------------------
	EALLOW;	// asm(" EALLOW");							// Enable EALLOW protected register access
	SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 1;	// HSPCLK to ePWM modules enabled
	EDIS;	//asm(" EDIS");							// Disable EALLOW protected register access

}
*/

// InitEPwm for SOC 10kHz
void HRPWM_Config()	//InitEPwm  //f =  150M/preciod  测试时使用 10K/16 = 625Hz
{
//---------------------------------------------------------------------
//--- Must disable the clock to the ePWM modules if you
//--- want all ePWM modules synchronized.
//---------------------------------------------------------------------
	EALLOW;	//asm(" EALLOW");						// Enable EALLOW protected register access
	SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 0;
	EDIS;	//asm(" EDIS");
					// Disable EALLOW protected register access
//----- EPwm5 ----150K PWM 振动刀 速度 ---------------
	EPwm5Regs.TBCTL.bit.PRDLD 		= TB_IMMEDIATE;	        // set Immediate load
	EPwm5Regs.TBPRD 				= PWM_EOT_PERIOD; 		// 150kHz,  period-1;		                    // PWM frequency = 1 / period
	EPwm5Regs.CMPB 					= 100;	//period / 2;	                    // set duty 50% initially
	EPwm5Regs.TBPHS.all = 0;
	EPwm5Regs.TBCTR = 0;

	EPwm5Regs.TBCTL.bit.CTRMODE 		= TB_COUNT_UP;
	EPwm5Regs.TBCTL.bit.PHSEN 			= TB_DISABLE;		        //
	EPwm5Regs.TBCTL.bit.SYNCOSEL 		= TB_SYNC_DISABLE;
	EPwm5Regs.TBCTL.bit.HSPCLKDIV 		= TB_DIV1;
	EPwm5Regs.TBCTL.bit.CLKDIV 			= TB_DIV1;			// 分 频

	EPwm5Regs.CMPCTL.bit.LOADBMODE 		= CC_CTR_ZERO;
	EPwm5Regs.CMPCTL.bit.SHDWBMODE 		= CC_SHADOW;

	EPwm5Regs.AQCTLB.bit.ZRO 			= AQ_CLEAR;	//AQ_SET;
	EPwm5Regs.AQCTLB.bit.CBU 			= AQ_SET;	//AQ_CLEAR;


//----- EPwm6 ----10kHz  ADC 用-----XIN12 测试验证 频率 值 CN1-92----------
	EPwm6Regs.TBCTL.bit.PRDLD 	= TB_IMMEDIATE;	        // set Immediate load
	EPwm6Regs.TBPRD 			= ADC_SAMPLE_PERIOD;		//15000= 10kHz, Setup period (one off so DMA transfer will be obvious)
	EPwm6Regs.CMPB 				=  ADC_SAMPLE_PERIOD/3;		//period / 3;	                    // set duty 50% initially
	EPwm6Regs.TBPHS.all 		= 0;
	EPwm6Regs.TBCTR 			= 0;
	EPwm6Regs.TBCTL.bit.CTRMODE 	= TB_COUNT_UP;
	EPwm6Regs.TBCTL.bit.PHSEN 		= TB_DISABLE;		        //
	EPwm6Regs.TBCTL.bit.SYNCOSEL 	= TB_SYNC_DISABLE;
	EPwm6Regs.TBCTL.bit.HSPCLKDIV 	= TB_DIV1;			// 分频 1
	EPwm6Regs.TBCTL.bit.CLKDIV 		= TB_DIV1;			// 分 频 1
	EPwm6Regs.CMPCTL.bit.LOADBMODE 	= CC_CTR_ZERO;
	EPwm6Regs.CMPCTL.bit.SHDWBMODE 	= CC_SHADOW;
	EPwm6Regs.AQCTLB.bit.ZRO 		= AQ_CLEAR;	//AQ_SET;  // PWM toggle high/low
	EPwm6Regs.AQCTLB.bit.CBU 		= AQ_SET;	//AQ_CLEAR;


	//--------SOCA , 允许 产生 10kHz SOCA ADC 转换脉冲 -----------
	EPwm6Regs.ETPS.all = 0x0100;			// 1 个周期 启动 ADC, Configure SOCA  , 100us
// bit 15-14     00:     EPWMxSOCB, read-only
// bit 13-12     00:     SOCBPRD, don't care
// bit 11-10     00:     EPWMxSOCA, read-only
// bit 9-8       01:     SOCAPRD, 01 = generate SOCA on first event
// bit 7-4       0000:   reserved
// bit 3-2       00:     INTCNT, don't care
// bit 1-0       00:     INTPRD, don't care

//--------- 未启动 SOCA to ADC ----------
	EPwm6Regs.ETSEL.all = 0x0000;			// Enable SOCA to ADC 0x0A00
// bit 15        0:      SOCBEN, 0 = disable SOCB
// bit 14-12     000:    SOCBSEL, don't care
// bit 11        1:      SOCAEN, 1 = enable SOCA
// bit 10-8      010:    SOCASEL, 010 = SOCA on PRD event
// bit 7-4       0000:   reserved
// bit 3         0:      INTEN, 0 = disable interrupt
// bit 2-0       000:    INTSEL, don't care

//---------------------------------------------------------------------
//--- Enable the clocks to the ePWM module.
//--- Note: this should be done after all ePWM modules are configured
//--- to ensure synchronization between the ePWM modules.
//---------------------------------------------------------------------
	EALLOW;	// asm(" EALLOW");							// Enable EALLOW protected register access
	SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 1;	// HSPCLK to ePWM modules enabled
	EDIS;	//asm(" EDIS");							// Disable EALLOW protected register access
}

void StartAdc()  // 以 pwm 启动 ADC , 5K
{
	EPwm6Regs.ETSEL.all = 0x0A00;			// Enable SOCA to ADC, 以 PRD 为周期
// bit 15        0:      SOCBEN, 0 = disable SOCB
// bit 14-12     000:    SOCBSEL, don't care
// bit 11        1:      SOCAEN, 1 = enable SOCA
// bit 10-8      010:    SOCASEL, 010 = SOCA on PRD event
// bit 7-4       0000:   reserved
// bit 3         0:      INTEN, 0 = disable interrupt
// bit 2-0       000:    INTSEL, don't care

}


void DMACH1Config_ADC(void)  // 配置 DMA1 为 ADC 值传送 , 每次 传送 8 个 16bit
{
	volatile Uint16 *DMADest;
	volatile Uint16 *DMASource;
	int i;
	
	for(i=0;i<ADC_BUF_LEN;i++) // ADC 缓冲内存清0
		AdcBlock[i] = 0;

// Configure DMA Channel
    DMADest   = &AdcBlock[0];              //Point DMA destination to the beginning of the array
	DMASource = &AdcMirror.ADCRESULT0;    //Point DMA source to ADC result register base
	DMACH1AddrConfig(DMADest,DMASource);
	DMACH1BurstConfig(9,1,1); // burst 是 10 个(0~9) 16bit,每个 burst  srcaddr+=1, desaddr+=1, 一个 burst 一个 触发
	DMACH1TransferConfig(5,1,1); // 6 个 burst 产生中断 , 每次 srcaddr+=1  desaddr+=1, local_DINTCH1_ISR
	DMACH1WrapConfig(0,0,5,0);  //  每 1 burst ,srcaddr_beg 源  地址回启始点.
								//  每 6 burst ,desaddr_beg 目标地址回启始点.
	// 采用 DMA_SEQ1INT 触发, 允许中断, 非单脉冲, 连续, 禁止同步,源同步,禁止溢出中断, 16 位数,尾 CPU 中断, CPU 中断允许 .
	// 非: 一个脉冲只传送 burst的字节数, 下一次需另一次触发, 表 示 每个 burst 需要 一次 触发动作
	// 单脉冲: 一个脉冲   传送 burst * Transfer 的字节数
	DMACH1ModeConfig(DMA_SEQ1INT,PERINT_ENABLE,ONESHOT_DISABLE,CONT_ENABLE,SYNC_DISABLE,SYNC_SRC,OVRFLOW_DISABLE,SIXTEEN_BIT,CHINT_END,CHINT_ENABLE); 
	// 以下 用于 验证 AD 采样 频率 , DMACH1Transfer tsize 次后中断
	//PieCtrlRegs.PIEIER7.bit.INTx1 = 1;       //  不需要 中断  For test       //  Enable DMA CH1 interrupt in PIE

	//---- start DMA -----------
	StartDMACH1();		// 启动 DMA

}


void ConfigAdc(void)  // 配置 AD 采样
{
//--- Select the ADC reference------
	//AdcRegs.ADCREFSEL.bit.REF_SEL = 0;	// 0=internal, 1=external, 上电时 为 0 , 不需要设置

   AdcRegs.ADCMAXCONV.all = 0x0007;		//  		// 一次 8 路 , 共 16 个
   AdcRegs.ADCCHSELSEQ1.bit.CONV00 = 0;			// ADCINA0/B0
   AdcRegs.ADCCHSELSEQ1.bit.CONV01 = 1;			// ADCINA1/B1
   AdcRegs.ADCCHSELSEQ1.bit.CONV02 = 2;			// ADCINA2/B2
   AdcRegs.ADCCHSELSEQ1.bit.CONV03 = 3;			// ADCINA3/B3
   AdcRegs.ADCCHSELSEQ2.bit.CONV04 = 4;			// ADCINA4/B4
   AdcRegs.ADCCHSELSEQ2.bit.CONV05 = 5;			// ADCINA5/B5
   AdcRegs.ADCCHSELSEQ2.bit.CONV06 = 6;			// ADCINA6/B6
   AdcRegs.ADCCHSELSEQ2.bit.CONV07 = 7;			// ADCINA7/B7
   // 由于是 双路 采样, 级联方式, 所以 SEQ3,SEQ4 不需要
   //AdcRegs.ADCCHSELSEQ3.bit.CONV08 = 0;			// ADCINA0/B0
   //AdcRegs.ADCCHSELSEQ3.bit.CONV09 = 1;			// ADCINA1/B1
   //AdcRegs.ADCCHSELSEQ3.bit.CONV10 = 2;			// ADCINA2/B2
   //AdcRegs.ADCCHSELSEQ3.bit.CONV11 = 3;			// ADCINA3/B3
   //AdcRegs.ADCCHSELSEQ4.bit.CONV12 = 0;			// ADCINA0/B0
   //AdcRegs.ADCCHSELSEQ4.bit.CONV13 = 1;			// ADCINA1/B1
   //AdcRegs.ADCCHSELSEQ4.bit.CONV14 = 2;			// ADCINA2/B2
   //AdcRegs.ADCCHSELSEQ4.bit.CONV15 = 3;			// ADCINA3/B3
	
   AdcRegs.ADCTRL2.bit.EPWM_SOCA_SEQ1 = 1;		// Enable ADC to accept ePWM_SOCA trigger


   AdcRegs.ADCTRL3.bit.ADCCLKPS = 1;  // 采样频率: ADCLK = HSPCLK/(2*(ADCTRL1.CPS + 1))  =75/2(1+1) = 18.75Mhz
   AdcRegs.ADCTRL1.bit.CPS = 1;        // CPS =ADCTRL1[7],  FCLK= HSPCLK/(ADCTRL1[7] + 1)
   AdcRegs.ADCTRL1.bit.ACQ_PS = 10;  	// 每次采样的时间宽度 10
   AdcRegs.ADCTRL3.bit.SMODE_SEL = 1;	// 同 时 采样
   AdcRegs.ADCTRL1.bit.SEQ_CASC = 1;    // SMODE_SEL=1 同时采样, 级联   0 Non-Cascaded Mode
   AdcRegs.ADCTRL1.bit.CONT_RUN = 0;     // 连续 Setup continuous run
   AdcRegs.ADCTRL1.bit.SEQ_OVRD = 0;     // 需复位, Disable Sequencer override feature, 每次 转换都从 首开始


   AdcRegs.ADCTRL2.bit.RST_SEQ1 = 1;		// 是否 影响设置
   AdcRegs.ADCST.bit.INT_SEQ1_CLR = 1;		// Clear interrupt flag
   AdcRegs.ADCTRL2.bit.INT_ENA_SEQ1 = 1;	// Enable SEQ1 interrupt

}

void PWMandADC_Config()	// 配置 GLK_PWM, ADC, DMA1 for Adc
{
	HRPWM_Config();		// 配置 GLK_PWM=150K, pwm6=10k for SOC, 未启动
	DMACH1Config_ADC();	// 配置 DMA1 为 ADC 值传送 并启动, 每次 传送 8 个 16bit
	ConfigAdc();		// 配置 ADC , 接收 EPWM_SOCA_SEQ1 的触发 方式 , 采样频 率,
	StartAdc();			// 启动 ADC
}

extern void ADCcalibrationDriverUpdate(ADC_CALIBRATION_DRIVER_VARS *);
extern U16 Ki_timer;
int adccnt = 0,bAdcPreInd = 0;
extern F32 FtoINT(F32 x);
#define LASTADCVAL AdcBlock[60]				// ada0  KAI
int bCalBase_Aki = 1;
void ADC_calculate()  // Only in  interrupt
{
	int i;
	volatile U16 *pAdc,*px,*lastpAdc;
	volatile U16 maxval,minval,Adcsum,thisval;
	F32 tmp;
	// A0,A1,A2,A3,A4. A0=ki, A1,A2为 校正,A3,A4 为板的 版本号

	memcpy((void *)&LASTADCVAL,(const void *)&ADCA0CH0,10);	// 写入 上次 值
	lastpAdc = &LASTADCVAL;
	pAdc = &ADCA0CH0;
	for(i=0;i<10;i++)
	{	// 1,3,5,7,9---为 B-ADC -----

		px = &AdcBlock[i];
		//-------index 1 ---单：-A---双：B-----
		maxval = *px;	//AdcBlock[rowx]; // 取首 ADC
		minval = *px;	//AdcBlock[rowx]; // 取首 ADC
		Adcsum = *px;	px += 10; //AdcBlock[rowx++]; // point to rowx+1
		//------index 2 ------------
		maxval = max(maxval,*px); //AdcBlock[rowx]
		minval = min(minval,*px); //AdcBlock[rowx]
		Adcsum += *px;	px += 10;	//AdcBlock[rowx++];
		//------index 3 ------------
		maxval = max(maxval,*px); //AdcBlock[rowx]
		minval = min(minval,*px); //AdcBlock[rowx]
		Adcsum += *px;	px += 10;	//AdcBlock[rowx++];
		//------index 4 ------------
		maxval = max(maxval,*px); //AdcBlock[rowx]
		minval = min(minval,*px); //AdcBlock[rowx]
		Adcsum += *px;	px += 10;	//AdcBlock[rowx++];
		//------index 5 ------------
		maxval = max(maxval,*px); //AdcBlock[rowx]
		minval = min(minval,*px); //AdcBlock[rowx]
		Adcsum += *px;	px += 10;	//AdcBlock[rowx++];
		//------index 6 ------------
		maxval = max(maxval,*px); //AdcBlock[rowx]
		minval = min(minval,*px); //AdcBlock[rowx]
		Adcsum += *px;	px += 10;	//AdcBlock[rowx++];

		//----- calculate val -----------
		Adcsum -= maxval;
		Adcsum -= minval;
		if(bAdcPreInd && (pAdc !=&ADC_REF_HI_CH) && (pAdc != &ADC_REF_LOW_CH) ){ // 已初始始 lastpAdc, 需 (last * 23 + this)/24
			//ESTOP0;
			thisval = (Adcsum>>2);  // 本次 this AD值, A0  Adcsum/4.0
			tmp = *lastpAdc;
			tmp *= 1;
			tmp += thisval;
			tmp /= 2;
			tmp += 0.5;//4舍5入
			*pAdc = tmp;	// 取整
		}else{  //首次 值
			Adcsum += 2;	//4舍5入
			*pAdc = (Adcsum>>2);  // 除以 4
		}
		pAdc++; lastpAdc++;
	}
    //--------------初始化 参考电压ADC， 只需初始化一次------------------------------------
	// Pre-initialize ADC reference values:
	if(!bAdcPreInd){  // ADCcalibrationDriverUpdate 需用到， 初始后可以减少误差
		AdcVal.Avg_RefHighActualCount=*(AdcVal.RefHighChAddr);
		AdcVal.Avg_RefLowActualCount=*(AdcVal.RefLowChAddr);
	}

	//--------- 校正 ADC 值 ---------------------
	ADCcalibrationDriverUpdate(&AdcVal); //Only in  interrupt
	if(AdcVal.ch0 > 0x7FFF ) AdcVal.ch0 = 0;  //KAI. #define ADCA0CH0 AdcBlock[70]				// ada0  KAI
	if(AdcVal.ch1 > 0x7FFF ) AdcVal.ch1 = 0;
	if(AdcVal.ch2 > 0x7FFF ) AdcVal.ch2 = 0;
	if(AdcVal.ch3 > 0x7FFF ) AdcVal.ch3 = 0;
	if(AdcVal.ch4 > 0x7FFF ) AdcVal.ch4 = 0;
	if(AdcVal.ch5 > 0x7FFF ) AdcVal.ch5 = 0;
	if(AdcVal.ch6 > 0x7FFF ) AdcVal.ch6 = 0;
	if(AdcVal.ch7 > 0x7FFF ) AdcVal.ch7 = 0;
	if(AdcVal.ch8 > 0x7FFF ) AdcVal.ch8 = 0;
	if(AdcVal.ch9 > 0x7FFF ) AdcVal.ch9 = 0;
	//---------
	if(!bAdcPreInd){  // 计算 Base_Aki用
		bAdcPreInd = 1;
		//Max_Aki = AdcVal.ch0;
		//Min_Aki = AdcVal.ch0;
	}
	//else{
	//	Max_Aki =  max(Max_Aki,AdcVal.ch0);
	//	Min_Aki =  min(Min_Aki,AdcVal.ch0);
	//}
}
U32 AKI_Move_Speed = 1000;   // 移动速度
int last_Aki_10ms = 0;  // 上升 或 下降 判断 用
int dtAdc_Aki_10ms = 0;	// 上升或 下降 的值
int bAKISet = 0;
int bFastBase = 0;
int dtAdc_org = 0;
U16 ADC_Time	= 0;	// AKI time ，刀智能时钟
I16 lastZcomSum = 0;

extern int lastdtpls_10ms;	// 变化率

void StartAkiBaseChk(int bFast) //启动基准计算  times 一个 1 表示 200ms, 最大 10
{
	CPU_SR_ALLOC();

	DisableInterrupt;

	Base_Aki  	= AdcVal.ch0;
	last_Aki_10ms =  AdcVal.ch0;
	ADC_Time = 0;
	dtAdc_Aki_10ms = 0;
	lastZcomSum = 0;
	lastdtpls_10ms = 0;
	bAKISet = 0;
	BaseAkiCal_cnt1 = 0;
	BaseAkiCal_cnt2 = 0;
	bCalBase_Aki = 1;	// 启动基准计算
	bFastBase = bFast;	// 慢速 2s 平均

	EnableInterrupt;
}


//int tstdata[41] = { 220,80,-80,-240,-40,170,80,-30,20,-100  ,80,-80,-240,-40,170,80,-30,20,-100,50 ,-240,-40,170,80,-30,20,-100,170,80,0 ,0 ,0,0,0,0,0,0,0,0,0,0};
extern U32 FPGA_Move_Speed;
#define AKI_TMS  4	// 4ms
U16 AKI_len = 0;	//417;	// 2.5mm
int AKI_times = AKI_TMS;
U32 lastAKI_len = 0;
U32 PenDown_AKIDistance = 0L;
int bDisplayADc = 0;
//void ADC_Aki_UpDown_Cal()	// 中断 调用， 否则出错 2ms/ 5ms/10ms
//{
//	F32 distance;
//	ADC_Time += 2;	// 2ms / 次
//	AKI_Move_Speed = FPGA_Move_Speed; // 正常工作时，不能注释
//	distance = (F32)AKI_Move_Speed*2.0/1000.0 ; // 2ms 距离
//	AKI_len += distance;
//	PenDown_AKIDistance += distance;
//	bDisplayADc++;	// 显示用
//	if(ADC_Time < AKI_times   )	return;		//417=2.5mm,166=1mm, 333=2mm. 500=3mm, 833=5mm 小于 1.8mm=300 则 不动作,0.3M/S 需 6ms
//	dtAdc_Aki_10ms = AdcVal.ch0 - last_Aki_10ms;
//	if(AKI_len >= 1000 || abs(dtAdc_Aki_10ms) > ADC_GATE ) // 1000=6mm 30AD/6mm=5度。 6mm/6AD=1度。 6mm=1000, 4/4mm = 1 度 10AD/2mm=5度。 333=2mm, 417=2.5mm. 500= 3mm. >3mm 或 AD>5 则 采样 一次并 纠 刀方向
//	{
//		dtAdc_org 	= AdcVal.ch0 - Base_Aki;	// 与基准值比较
//		ADC_Time 	= 0; 	// AKI周期时钟 清 0
//		lastAKI_len += AKI_len;
//		AKI_len 	= 0;
//		bAKISet 	= 1;
//		AKI_times	= AKI_TMS;
//		last_Aki_10ms =  AdcVal.ch0;
//		//bDisplayADc = 10;
//	}
//
//
//}

int GetdtAki_val()
{
	int dtval;

	dtval = AdcVal.ch0 - Base_Aki;
	return dtval;
}

int GetAki_val()
{
	return AdcVal.ch0 ;
}
extern int lastAKI_AD;
void SetBase_Aki_Direct()
{
	CPU_SR_ALLOC();
	char strx[20];
	DisableInterrupt;
	Base_Aki = AdcVal.ch0 ;	// (Max_Aki +  Min_Aki)/2.0;
	last_Aki_10ms =  AdcVal.ch0;
	lastZcomSum = 0;
	lastdtpls_10ms = 0;
	ADC_Time = 0;
	dtAdc_Aki_10ms = 0;
	bAKISet = 0;
	lastAKI_AD = 0;
	EnableInterrupt;
	sprintf(strx," Base_Aki:%hd, ",Base_Aki);
	printf(strx);


}



extern void SendCoorToScia_KAI(); //与 SendCoorToScia_A 互斥，若同时使用则出错    发送座标到 SCIA
void AKI_Data_Display( void )
{
	SendCoorToScia_KAI();
}
extern int bEnIntelligence,bSoftAki_en,bUser_EN;

int CalAverage(int *pData,int cnt)	   // 计算 平均值 cnt <=2 则出错
{
	I32 tmp;
	int nRet;
	int maxval,minval;
	int i;

	if(cnt <= 2) 	{ ESTOP0; return pData[0];}
	tmp = maxval = minval = pData[0];
	for(i=1;i<cnt;i++){
		maxval = max(maxval,pData[i]);
		minval = min(minval,pData[i]);
		tmp += pData[i];
	}
	tmp -= maxval;
	tmp -= minval;
	tmp /= (cnt-2);
	nRet = tmp;
	return nRet;
}

extern int dspstatus;
extern int bOscilloscope;
extern int GetDownGrade();

// INT7.1  , DMA 中断 ADC 计算平均值 用 , 采样 5kHz, 计算中断: 1kHz
interrupt void local_DINTCH1_ISR(void)     // 1.19ms/次。  Calculate ADC value, DMA Channel 1
{
   // XIN12 以 685/2Hz 变化 , 现已未用
	//int timex;
	//int maxval,minval;
	int cnt1,cnt2;

   BSP_IntEn(BSP_INT_ID_INT7);

   //------- AD 计算 --------------
   ADC_calculate();	//计算值

	//------AKI ADC 数据显示 用 --MSetAlarm------
   DisplayAdcVal[adccnt] = AdcVal.ch0 ; // AKI 显示用
   adccnt++;
   if(adccnt%20 == 0)	{
	   int i= 0;
	   adccnt = 0;
	   for(i=0;i<10;i++){  // 转移数据
		  AKI_disp_block[i] = DisplayAdcVal[i*2];
	   }
	   //-------- 计算 2s 平均 值 ------------
	   if(bFastBase) { // 快速
		   cnt1 = cnt2 = 3;
	   }else{	// 慢速
		   cnt1 = cnt2 = 10;
	   }
	   Aki_Cal_Base_bak1[BaseAkiCal_cnt1++] = CalAverage(AKI_disp_block,10); // 计算 22ms 的平均值
	   if(BaseAkiCal_cnt1 >= cnt1) { // 200ms 平均值
		   BaseAkiCal_cnt1 = 0;
		   Aki_Cal_Base_bak2[BaseAkiCal_cnt2++] = CalAverage(Aki_Cal_Base_bak1,cnt1); // 计算 22ms 的平均值
	   }
	   if(BaseAkiCal_cnt2 >= cnt2) { // 2000ms 平均值 //BaseAkiCal_cnt = 0; // Aki_Cal_Base
		   BaseAkiCal_cnt2 = 0;
		   Aki_Base_bak = CalAverage(Aki_Cal_Base_bak2,cnt2); // 计算 22ms 的平均值
		   bFastBase = 0;	// 清除 快速度 基准
		   if(bCalBase_Aki)	//取 基准 值 5ms*100 = 500ms = 1s , 统计 1s 内 计算的 次数， ADC为 1.19ms/次 ， 所以 adccnt 应为 833~835  才对
			{
				   bCalBase_Aki = 0;
				   Base_Aki = Aki_Base_bak;	// (Max_Aki +  Min_Aki)/2.0;
				   last_Aki_10ms =  AdcVal.ch0;
				   ADC_Time = 0;
				   dtAdc_Aki_10ms = 0;
				   bAKISet = 0;
				   lastZcomSum = 0;
				   lastdtpls_10ms = 0;
			}
	   }

	  //--------------------- 显示 ---------------
	  if(bOscilloscope == OSCILLOSCOPE)	MSetAlarm(AKI_Data_Display,0,0,0);	// 退出后马上响应 AKI_Data_Display。 定时
   }


   PieCtrlRegs.PIEACK.all = PIEACK_GROUP7;
 	// 需检测 SYNCERR, 是否失步
}

int bIntelligenceBad = 0;
int IsAkiError()
{
	int ADCval;
	if(bCalBase_Aki)	ADCval = AdcVal.ch0; //  return SUCCEED;
	else				ADCval = Base_Aki;
	if(ADCval < 500 || ADCval > 3200) {  bIntelligenceBad = 1;	return INTELLIGENCEBAD;}
	 bIntelligenceBad = 0;
	return SUCCEED;
}

int IsAkiSensorBad()
{
	if(AdcVal.ch0 > 3200  || AdcVal.ch0 < 500)  { ESTOP0;bIntelligenceBad = 1;	return INTELLIGENCEBAD;}
	else								{ bIntelligenceBad = 0;}	return SUCCEED;
}

//int IsAkiAdcError() // power up
//{
//	if(AdcVal.ch0 < 600 || AdcVal.ch0 > 3000)	{ bIntelligenceBad = 1;	return INTELLIGENCEBAD;}
//	 bIntelligenceBad = 0;
//	return SUCCEED;
//}

//===========================================================================
// End of file.
//===========================================================================
//===========================================================================
//===========================================================================
//===========================================================================
//===========================================================================
