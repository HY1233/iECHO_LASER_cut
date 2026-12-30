/**********************************************************************
* File: f28335_BIOS_flash.cmd -- Linker command file for DSP/BIOS code
* with DSP in jump-to-flash boot mode.
* History:
*   09/29/08 - Corrected linkage of internalMemFuncs (D. Alter)
*   12/13/07 - original (D. Alter)
**********************************************************************/


/**************************************************************/
/* Link all user defined sections                             */
/**************************************************************/

/* -stack 5100 */
/* -heap 10000 */
-stack	128
-heap 10	/*10000*/   /* 对应 .esysmem 长堆, .sysmem 堆 */
MEMORY
{
PAGE 0:    /* Program Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE1 for data allocation */
   BOOTLOADER_BEGIN : origin = 0x33fff6, length = 0x000002  /* 到 BootLoader */
   
   /*FLASH_START	   	: origin = 0x300000,  length = 0x000020 */ /* H--FLASHA START */
   /* FLASHH      		: origin = 0x300020, length = 0x3FEF0 */	/* 0x03FC00  on-chip FLASH */
   /* FLASH      		: origin = 0x300000, length = 0x008000 */	/* 0x03FC00  on-chip FLASH */
   FLASH_START	   	: origin = 0x300000, length = 0x000020  /* H--FLASHA START */
   FLASHH      		: origin = 0x300020, length = 0x02FFE0 /* 0x037FE0	/*0x037EF0 0x03FC00  on-chip FLASH */
   FLASHA      		: origin = 0x330000, length = 0x00FF10 	/*   */
   DSP_SERNO  		: origin = 0x33FF10, length = 0x000010   /* DSP 版本号  */
   DSP_RSVD    		: origin = 0x33FF20, length = 0x000060   /* DSP 升级专用  */
   CSM_RSVD    		: origin = 0x33FF80, length = 0x000076     /* Part of FLASHA.  Program with all 0x0000 when CSM is in use. */
   PASSWORDS       : origin =  0x33FFF8, length = 0x000008

   /*BEGIN_M0        : origin =  0x000000, length = 0x000002  */
   M1SARAMH        : origin =  0x000150 , length =   0x0006B0   /* 7B0 */

   L0SARAM         : origin =  0x008000, length = 0x0011F3
   CRC_RSVD		   : origin =  0x0091f3, length = 0x000200
   L0RAMH          : origin =  0x3F8000, length = 0x0011F3
   DELAY_RAM       : origin =  0x3F93F3, length = 0x00000D

   ADC_CAL         : origin =  0x380080, length = 0x000009  
   OTP_START	   : origin =  0x380400, length = 0x000002
   OTP             : origin =  0x380402, length = 0x000200
   OTP1            : origin =  0x380602, length = 0x000119
   OTP2            : origin =  0x38071B, length = 0x000010
   OTP3			   : origin =  0x38072B, length = 0x0000D5
   IQTABLES        : origin =  0x3FE000, length = 0x000B50  
   IQTABLES2       : origin =  0x3FEB50, length = 0x00008C  
   FPUTABLES       : origin =  0x3FEBDC, length = 0x0006A0  
   BOOTROM         : origin =  0x3FF27C, length = 0x000d44  /* boot rom */
   RESET       : origin = 0x3FFFC0, length = 0x000002  		/* part of rom */   
   VECTORS     : origin = 0x3FFFC2, length = 0x00003E  		/* part of rom */ 
   /*FLASP_API   : origin = 0x237000 , length =   0x001000 */  /* HPGL 文件保存 */

PAGE 1 :   /* Data Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE0 for program allocation */
           /* Registers remain on PAGE1                                                  */
   BOOT_RSVD   	   : origin = 		0x000000 , length =   0x000050     /* Part of M0, BOOT rom will use this for stack */
   M1SARAM         : origin =       0x000050 , length =   0x000100   /* 7B0 */
   /* PIEVECT 行 在 OS 时 需 删除, 因为 headers_nonBios.cmd 中已有定义 */
   /*PIEVECT         : origin =     0x000d00 , length =   0x000100*/  /* 在 headers_nonBios.cmd 中已有定义 */
   /*L0BUFF          : origin =  	0x008FC0,  length =   0x000340 */ /* EnCode_plt stack, hpgl 堆栈  */
   L123SARAM       : origin =  		0x009400 , length =   0x002100  /* 10.75k 全局及静态变量区 */
   L4SARAM         : origin =       0x00B500 , length =   0x001000  /* 运动码内存 9A0 */
   L5SARAM         : origin =       0x00C500 , length =   0x003440  /* stack 14.33k */
   L7SARAM         : origin =       0x00fa00 , length =   0x000560 /* SciaBuffer，ScibTxBuffer  DMA, 300*6 ReceiveBufferRam */
   L8SARAM         : origin =       0x00ff80 , length =   0x000080 /* ScicBuffer  DMA, 300*6 ReceiveBufferRam */


   SRAM5		   : origin = 		0x200000 , length =   0x002000  /* 8k, EEPROM影射区8K */
   SRAM362		   : origin = 		0x202000 , length =   0x020000  /*131k. 3: Motion Code Block. 80k, 运动指令区, HpglCurve 解 HPGL 文件队列  */
 /*  SRAM6		   : origin = 		0x21A900 , length =   0x000F00*/	/*6: B 3.5k 地形图 , 只用了 550Bytes  */
 /*  SRAM2		   : origin = 		0x22D800 , length =   0x002100*/	/*2: HpglVarBlock_bak,HpglCommandCode2, 保 存 速 度 及 指 , 8.4k ,已用 3188 */
   SRAM7		   : origin = 		0x222000 , length =   0x009000	/*  heap. 27k CanOpen OD */
 /*  ERRORBUF		   : origin =		0x237C00 , length =   0x000400 */ /* 出错缓存 */
   SRAM1		   : origin = 	    0x22b000 , length =   0x04F000  /* HPGL 文件保存 */

   SRAM9 		   : origin = 		0x27a000 , length =   0x002300  /* Galvo compensate 振镜扫描补偿 4225  */
   /*SRAM10		   : origin = 		0x27B000 , length =   0x001000 */ /* 未用 */
   SRAM8		   : origin = 		0x27c300 , length =   0x003c00	/*2: HpglVarBlock_bak,HpglCommandCode2, 保 存 速 度 及 指 , 8.4k ,已用 3188 */


}

SECTIONS
{ 
   DspSerial_no		   : > DSP_SERNO,  PAGE = 0  /* SERIAL NO */
   BootLoaderstart     : > BOOTLOADER_BEGIN,   PAGE = 0      /* Used by file CodeStartBranch.asm */
   Flash_start         : > FLASH_START,   	PAGE = 0       /* Used by file CodeStartBranch.asm */
   FpgaIO_DspIOini     : > FLASHH      	PAGE = 0     /* 初始化 FPFAIO, DSPIO, 防止刀乱动 */ 
   .cinit              : > FLASHH      	PAGE = 0 /* 全局和静态变量的 初始化 常数值 */
   .pinit              : > FLASHH     	PAGE = 0 /* Tables for global constructors (C++) C语言函数初始化表*/
   .text               : > FLASHH      	PAGE = 0 /* 文本段*/
   .stack              : > L5SARAM     	PAGE = 1 /* L5SARAM stack 主栈 */
	//UserFuncs		   : > FLASHA		PAGE = 0 /*  */
   .text:{EncodeHPGL.obj(.text)} > FLASHA PAGE = 0 /* */
   .text:{QueueClass.obj(.text)} > FLASHA PAGE = 0 /* */
   .text:{UserMotion.obj(.text)} > FLASHA PAGE = 0 /* */

    /*Mem30_Buf          : > M1SARAM 		PAGE = 1 */ /* M1SARAM  SystemMem30 , 数字 转换内存 */
    Mem150_Buf         : > L123SARAM 	PAGE = 1 /*   SystemMem150 , 数字 转换内存 */
    OS_Stack		   : > L5SARAM     	PAGE = 1 /*L5SARAM OS_stack  所有任务栈*/	
 	
   .ebss               : > L123SARAM   	PAGE = 1	/* L123SARAM 全局和动态变量 */
   .esysmem            : > L123SARAM   	PAGE = 1  /*  动态存贮 长堆 heap ,maclloc 才有 */
   .sysmem             : > L123SARAM   	PAGE = 1  /*  动态存贮 堆 heap*/
   ExpandConstRam	   : > SRAM7	    PAGE = 1  /* HpglPara,HpglPara_B,CutterValue_fix,HeadParaBlock,CanRx,   全局变量 使用 */
   .econst             : > FLASHH      	PAGE = 0  /* 开关语句跳转表*/
   .switch             : > FLASHH      	PAGE = 0  /* switch 产生的数据表格 */
   IQmath              : > FLASHH      	PAGE = 0                  /* Math Code */
   IQmathTables        : > IQTABLES,   	PAGE = 0, TYPE = NOLOAD   /* 需要, 但不需要写入.out 中 */ 
   /*FPUmathTables       : > FPUTABLES,  	PAGE = 0, TYPE = NOLOAD */
	/*.reset 段包含一个指向C代码的入口_C_int00的向量，但我们不使用，使用 DSP281x_CodeStartBranch.asm，因此我们把.reset 段DSECT掉。 */
   .reset              : > RESET,      	PAGE = 0, TYPE = DSECT  /* DSECT 表示 不使用 */
   vectors             : > VECTORS     	PAGE = 0, TYPE = DSECT  /* DSECT 表示 不使用  */

   /* Allocate ADC_cal function (pre-programmed by factory into TI reserved memory) */
   .adc_cal     	 : load = ADC_CAL, 	PAGE = 0, TYPE = NOLOAD 
   passwords         : > PASSWORDS,     PAGE = 0           /* Used by file passwords.asm */
   csm_rsvd          : > CSM_RSVD,      PAGE = 0           /* Used by file passwords.asm */
   /*APIcode_OTP		 : > OTP,  			PAGE = 0 */
   .data			 : > FLASHH,		PAGE = 0
  /* OTP use */
   /*OTPData_block     : > FLASHH,		PAGE = 0 */  /* 表格数据 */
   /*OTPData_block     : > OTP,			PAGE = 0  */ /* 表格数据 */

   /* 临时使用, OS 后删除此行 */
  /* BootLoaderstart    : > BOOTLOADER_BEGIN,   PAGE = 0*/

/*** User Defined Sections ***/
   internalMemFuncs  : > FLASHH,        PAGE = 0           /* Used by file Xintf.c.  Link to internal memory */
   ReceiveBufferRam  : > SRAM8,       	PAGE = 1		/* scia 接收 主缓存  */
   ScibTxBuffer	 	 : > L7SARAM,       PAGE = 1		/* scib 发送 区 , 采用 DMA */	
   SciaBuffer	 	 : > L7SARAM,       PAGE = 1		/*  scia,scib,scic 发送接收区 */
   ScibRxBuffer	 	 : > M1SARAM,       PAGE = 1
   ScicBuffer	 	 : > SRAM8,       PAGE = 1				/*L8SARAM */
  RamFuncs    		 :   LOAD = FLASHH, PAGE = 0           /* Used by file Flash.c */
                         RUN = L0SARAM, PAGE = 0           /* Load to flash, run from CSM secure RAM */
                         LOAD_START(_RamFuncs_loadstart),
                         LOAD_SIZE(_RamFuncs_loadsize),
                         RUN_START(_RamFuncs_runstart)

  /* -------- rts2800_fpu32_fast_supplement.lib 快速 库 -----------------*/
   FPUmathTables    : LOAD = FPUTABLES,PAGE = 0 ,  TYPE = NOLOAD
                       RUN = M1SARAMH, 	PAGE = 0           /* Load to flash, run from CSM secure RAM */
                       LOAD_START(_FPUTABLES_loadstart),
                       LOAD_SIZE(_FPUTABLES_loadsize),
                       RUN_START(_FPUTABLES_runstart)
   FastFPU_API:
   {
       /* -lrts2800_fpu32_fast_supplement.lib(.econst) */
        -lrts2800_fpu32_fast_supplement.lib(.text)
    }                  LOAD = FLASHH,
                       RUN = L0SARAM,
                       LOAD_START(_FastFPU_API_loadstart),
                       LOAD_SIZE(_FastFPU_API_loadsize),
                       RUN_START(_FastFPU_API_runstart),
                       PAGE = 0

 /*--------------------------------------------*/
    Delayus_Sect 	 :	 LOAD = FLASHH, PAGE = 0           /* Used by file Flash.c */
                         RUN = DELAY_RAM, PAGE = 0           /* Load to flash, run from CSM secure RAM */
                         LOAD_START(_DELAYUS_loadstart),
                         LOAD_SIZE(_DELAYUS_loadsize),
                         RUN_START(_DELAYUS_runstart)

/* ---------------------------OTP UpDate ----------------------------------*/
	OTPLoaderstart     	: > OTP_START,  PAGE = 0

   Table_data 		 	:   LOAD = OTP, PAGE = 0
                         RUN = CRC_RSVD, PAGE = 0
                         LOAD_START(_CRC16_Table_loadstart),
                         LOAD_SIZE(_CRC16_Table_loadsize),
                         RUN_START(_CRC16_Table_runstart)

	/*OPT_DATA		 	: > OTP, 		PAGE = 0*/
	OPT_DATA1		 	: > OTP1, 		PAGE = 0
	OPT_DATA2		 	: > OTP2, 		PAGE = 0
/*	OPT_DATA3		 	: > OTP3, 		PAGE = 0 */

  /* ---------------------------Flash UpDate 2-----------------------------------*/
   Flash28_API:
   {
        -lFlash28335_API_V210.lib(.econst)
        -lFlash28335_API_V210.lib(.text)
    }                  LOAD = FLASHH,
                       RUN = L0RAMH,
                       LOAD_START(_Flash28_API_LoadStart),
                       LOAD_SIZE(_Flash28_API_LoadSize),
                       RUN_START(_Flash28_API_RunStart),
                       PAGE = 0


  FlashAPIcode		 :   LOAD = FLASHH, PAGE = 0           /* In Flash */
                         RUN = L0RAMH, PAGE = 0           /* Load to flash, run from CSM secure RAM */
                         LOAD_START(_API_loadstart),
                         LOAD_SIZE(_API_loadsize),
                         RUN_START(_API_runstart)



   Update_Ram		 : > L0RAMH,		PAGE = 0


   HpglFile			 : > SRAM1, 			 PAGE = 1	/* HPGL 文件 保存处, 不能与其它 变量共用 该段  */
   QueueBlock_Ram	 : > L4SARAM,			 PAGE = 1 /* SRAM8 L4SARAM 运动码内存 L4SARAM*/
   /*HpglCommandCode2  : > SRAM362,			 PAGE = 1 */ /* HpglCommandCode2, 保 存 速 度 及 指 针  */
   /*FileEncodeVar	 : > SRAM362,			 PAGE = 1 */ /* HpglVarBlock_bak */
   DisplayDataBlock  : > SRAM362,			 PAGE = 1 /* Bpcstr , 实 时 发 送 专 用, 显示座标,状态用 */
   HpglCommandCode   : > SRAM362,			 PAGE = 1  /*  解 HPGL 文件队列 */
   MotionCodeBlock	 : > SRAM362,			 PAGE = 1	/* 运动  */
   LibsRam			 : > SRAM362,			 PAGE = 1  /* 0-9 字符库 */
   LogDataBlock		 : > SRAM362,			 PAGE = 1
   EEpromShadow		 : > SRAM5,				 PAGE = 1	/*EEPROM 影射区*/
  /* ScibErrbuff		 : > SRAM7,			 	 PAGE = 1 */  /* 发 向 SCIB 数据投影, 可用于传向CutterServer, Debug 用  */
  /* GragphyBlock		 : > SRAM8,			 	 PAGE = 1 */  /* 高度 跟踪用 */
   MODBUSRAMBLOCK	 : > SRAM8,				 PAGE = 1   /* RTU 发送 缓存 */
   ADC_Block		 : > L7SARAM,			 PAGE = 1   /* ADC DMA1 存 块 L7SARAM */
  /* Sxy_Acc 			 : > SRAM362,			 PAGE = 1 */
   GalVoCompBlock	 : > SRAM9,				 PAGE = 1   /* 振镜 补偿点数据 */

   /*ZIP_dataRam		 : > SRAM8,				 PAGE = 1 */  /* 解压 空间 */

}

/******************* end of file ************************/