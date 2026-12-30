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

-stack 5100
-heap 100
MEMORY
{
PAGE 0:    /* Program Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE1 for data allocation */
   BEGIN_M0        : origin =  0x000000, length = 0x000002  
   L0SARAM         : origin =  0x008000, length = 0x001600
   /*L0123SARAM      : origin =  0x008000, length = 0x004000*/
   FLASHH          : origin =  0x300000, length = 0x03FC00 
   CSM_RSVD        : origin =  0x33ff80, length = 0x000076 
   BEGIN_FLASH     : origin =  0x33fff6, length = 0x000002  
   PASSWORDS       : origin =  0x33fff8, length = 0x000008  
   ADC_CAL         : origin =  0x380080, length = 0x000009  
   OTP             : origin =  0x380400, length = 0x000400  
   IQTABLES        : origin =  0x3FE000, length = 0x000B50  
   IQTABLES2       : origin =  0x3FEB50, length = 0x00008C  
   FPUTABLES       : origin =  0x3FEBDC, length = 0x0006A0  
   BOOTROM         : origin =  0x3FF27C, length = 0x000d44  /* boot rom */
   RESET       : origin = 0x3FFFC0, length = 0x000002  		/* part of rom */   
   VECTORS     : origin = 0x3FFFC2, length = 0x00003E  		/* part of rom */ 


PAGE 1 :   /* Data Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE0 for program allocation */
           /* Registers remain on PAGE1                                                  */
   BOOT_RSVD   	   : origin = 		0x000000 , length =   0x000050     /* Part of M0, BOOT rom will use this for stack */
   M1SARAM         : origin =       0x000050 , length =   0x0007B0 
   PIEVECT         : origin =       0x000d00 , length =   0x000100
   L123SARAM       : origin =  		0x009600 , length =   0x002600  /* 全局及静态变量区 */
   L4SARAM         : origin =       0x00BC00 , length =   0x000800  /* 运动码内存 9A0 */ 
   L5SARAM         : origin =       0x00C400 , length =   0x001400  /* stack 5.3k */
   /* L6SARAMA        : origin =       0x00D800 , length =   0x000100 */ /* 256 , 空 */
   L6SARAM         : origin =       0x00D900 , length =   0x001E00  /* HpglCurve 解码队列 */
   L7SARAM         : origin =       0x00f700 , length =   0x000900 /* 300*6 ReceiveBufferRam */
  
   SRAM5		   : origin = 		0x200000 , length =   0x002000  /* 8k, EEPROM影射区8K */
   SRAM3		   : origin = 		0x202000 , length =   0x018700  /* 96k, 运动指令区 96k*/
   SRAM6		   : origin = 		0x21A900 , length =   0x000F00	/* B 3.5k 地形图 , 只用了 550Bytes  */
  /* SRAM8		   : origin = 		0x21B400 , length =   0x000400 */	/* 0.5k ADC ,   */
   SRAM7		   : origin = 		0x21B800 , length =   0x012000	/* heap. 73k CanOpen OD  */
   SRAM2		   : origin = 		0x22D800 , length =   0x002100	/* 8.4k ,已用 3188 */
   ERRORBUF		   : origin =		0x22FA00 , length =   0x000400  /* 出错缓存 */
   SRAM1		   : origin = 	    0x230000 , length =   0x050000  /* 文件保存 */
   /*SRAM            : origin =       0x270000 , length =   0x010000 */
}

SECTIONS
{ 
   .cinit              : > FLASHH      PAGE = 0 /* 全局和静态变量的 初始化 常数值 */
   .pinit              : > FLASHH      PAGE = 0 /* Tables for global constructors (C++) C语言函数初始化表*/
   .text               : > FLASHH      PAGE = 0 /* 文本段*/
   .stack              : > L5SARAM     PAGE = 1 /* stack */
   .ebss               : > L123SARAM   PAGE = 1	/*全局和动态变量 */
   .esysmem            : > SRAM7       PAGE = 1  /*动态存贮 长堆 heap */
   .sysmem             : > SRAM7       PAGE = 1  /*动态存贮 堆 heap*/
   .econst             : > FLASHH      PAGE = 0 /* 开关语句跳转表*/
   .switch             : > FLASHH      PAGE = 0  /* switch 产生的数据表格 */
   IQmath              : > FLASHH      PAGE = 0                  /* Math Code */
   IQmathTables        : > IQTABLES,   PAGE = 0, TYPE = NOLOAD   /* 需要, 但不需要写入.out 中 */ 
   FPUmathTables       : > FPUTABLES,  PAGE = 0, TYPE = NOLOAD 
	/*.reset 段包含一个指向C代码的入口_C_int00的向量，但我们不使用，使用 DSP281x_CodeStartBranch.asm，因此我们把.reset 段DSECT掉。 */
   .reset              : > RESET,      PAGE = 0, TYPE = DSECT  /* 表示 DSECT 不需要 */
   vectors             : > VECTORS     PAGE = 0, TYPE = DSECT  /* DSECT 表示 不使用  */
   
   /* Allocate ADC_cal function (pre-programmed by factory into TI reserved memory) */
   .adc_cal     	 : load = ADC_CAL, 	PAGE = 0, TYPE = NOLOAD 
   passwords         : > PASSWORDS,     PAGE = 0           /* Used by file passwords.asm */
   csm_rsvd          : > CSM_RSVD,      PAGE = 0           /* Used by file passwords.asm */
  /* OTP use */
   OTPData_block     : > FLASHH,		PAGE = 0   /* 表格数据 */
   /*OTPData_block     : > OTP,			PAGE = 0  */ /* 表格数据 */

/*** User Defined Sections ***/
   BootLoaderstart    : > BEGIN_FLASH,   PAGE = 0           /*BEGIN_M0, PAGE = 0 */          /* Used by file CodeStartBranch.asm */
   internalMemFuncs  : > FLASHH,        PAGE = 0           /* Used by file Xintf.c.  Link to internal memory */
   ReceiveBufferRam  : > L7SARAM,       PAGE = 1		/* scia 接收 主缓存 */
   SciaBuffer	 	 : > M1SARAM,       PAGE = 1		/* scia Tx 400, + scia 接收 42 */
   ScibBuffer	 	 : > M1SARAM,       PAGE = 1		/* scib Tx 210, scib 接收缓存 74*2 bytes */
   ScicBuffer	 	 : > M1SARAM,       PAGE = 1		/* scic Tx 310, scic Rx 310 */
  RamFuncs    		 :   LOAD = FLASHH, PAGE = 0           /* Used by file Flash.c */
                         RUN = L0SARAM, PAGE = 0           /* Load to flash, run from CSM secure RAM */
                         LOAD_START(_RamFuncs_loadstart),
                         LOAD_SIZE(_RamFuncs_loadsize),
                         RUN_START(_RamFuncs_runstart)

   HpglFile			 : > SRAM1, 			 PAGE = 1
   /*ParaBlockReceive	 : > SRAM0,			 PAGE = 1 */
   /*ParaBlockSend	 : > SRAM4,				 PAGE = 1 */ /* 发送区, 未用 */
   QueueBlock_Ram	 : > L4SARAM,			 PAGE = 1 /* 运动码内存 L4SARAM*/
   HpglCommandCode2  : > SRAM2,			 	 PAGE = 1 /*  保 存 速 度 及 指 针  */
   FileEncodeVar	 : > SRAM2,				 PAGE = 1 
   DisplayDataBlock  : > SRAM2,				 PAGE = 1 /* 显示座标,状态用 */
   HpglCommandCode   : > L6SARAM,			 PAGE = 1  /*  解 HPGL 文件队列 */
   MotionCodeBlock	 : > SRAM3,				 PAGE = 1	/* 运动 点 */
   EEpromShadow		 : > SRAM5,				 PAGE = 1	/*EEPROM 影射区*/
   //EEpromTemp		 : > L123SARAM,			 PAGE = 1	/*临 时 影射区*/
   ScibErrbuff		 : > ERRORBUF,			 PAGE = 1   /* 发 向 SCIB 数据投影, 可用于传向CutterServer, Debug 用  */
   GragphyBlock		 : > SRAM6,				 PAGE = 1   /* 高度 跟踪用 */
   ADC_Block		 : > L7SARAM,			 PAGE = 1   /* ADC DMA1 内存 块 L7SARAM */
  /* Undef_Ram	 	 : > L7SARAM, 			 PAGE = 1 */ /* 保留 内存, 将来用  */
   	
}

/******************* end of file ************************/
