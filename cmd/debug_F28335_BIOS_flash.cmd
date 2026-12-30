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

MEMORY
{
PAGE 0:    /* Program Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE1 for data allocation */
   BEGIN_M0        : origin =  0x000000, length = 0x000002  
   L0SARAM		   : origin =  0x008000, length = 0x001600 
   /*L0123SARAM      : origin =  0x008000, length = 0x004000*/
   FLASHH          : origin =  0x240000, length = 0x03fc00  /* max = 280000 */
   /*PASSWORDS       : origin =  0x33fff8, length = 0x000008  */
   /*CSM_RSVD        : origin =  0x33ff80, length = 0x000076 */ 
   ADC_CAL         : origin =  0x380080, length = 0x000009  
   RESET       	   : origin =  0x3FFFC0,  length = 0x000002     

/*   FLASHH          : origin =  0x320000, length = 0x01fc00 
   BEGIN_FLASH     : origin =  0x33fff6, length = 0x000002  
   OTP             : origin =  0x380400, length = 0x000400  
   IQTABLES        : origin =  0x3fe000, length = 0x000b50  
   IQTABLES2       : origin =  0x3feb50, length = 0x00008c  
   FPUTABLES       : origin =  0x3febdc, length = 0x0006a0  
   BOOTROM         : origin =  0x3ff27c, length = 0x000d44  


   VECTORS     : origin = 0x3FFFC2, length = 0x00003E   
*/

PAGE 1 :   /* Data Memory */
           /* Memory (RAM/FLASH/OTP) blocks can be moved to PAGE0 for program allocation */
           /* Registers remain on PAGE1                                                  */
   BOOT_RSVD   	   : origin = 		0x000000 , length =   0x000050     /* Part of M0, BOOT rom will use this for stack */
   M1SARAM         : origin =       0x000050 , length =   0x0007B0 
   PIEVECT         : origin =       0x000d00 , length =   0x000100

   L123SARAM       : origin =  		0x009600 , length =   0x002600  /* 全局及静态变量区 */
   L4SARAM         : origin =       0x00BC00 , length =   0x000800  /* 300*6 ReceiveBufferRam */
   L5SARAM         : origin =       0x00c400 , length =   0x001400  /* stack 5k */
   L6SARAMA        : origin =       0x00d800 , length =   0x000100  /* 曲线解码内存256, 空 */
   L6SARAM         : origin =       0x00D900 , length =   0x001E00  /* 曲线解码内存1 */
   L7SARAM         : origin =       0x00f700 , length =   0x000900 


   SRAM0		   : origin = 		0x200000 , length =   0x001000  /* 接收参数区4k, 未用 */
   SRAM4		   : origin = 		0x201000 , length =   0x001000  /*发送参数区4k,只用 2k*/
   SRAM5		   : origin = 		0x202000 , length =   0x002000  /*EEPROM影射区8K*/
   SRAM3		   : origin = 		0x204000 , length =   0x018700  /* 运动指令区 96k*/
   SRAM6		   : origin = 		0x21C700 , length =   0x003700	/* HpglCurve 解码队列 */
   SRAM2		   : origin = 		0x21FE00 , length =   0x001A00	/* 插点用, 队列指针 */
   ERRORBUF		   : origin =		0x221800 , length =   0x000400  /* 出错缓存 */
   SRAM1		   : origin = 	    0x222000 , length =   0x01E000  /* 文件保存 */
}

SECTIONS
{ 
   .cinit              : > FLASHH      PAGE = 0
   .pinit              : > FLASHH      PAGE = 0
   .text               : > FLASHH      PAGE = 0
   .stack              : > L5SARAM     PAGE = 1 /*临时变量*/
   .ebss               : > L123SARAM   PAGE = 1	/*全局和静态变量 */
   .esysmem            : > L5SARAM     PAGE = 1  /*动态存贮 */
   .econst             : > FLASHH      PAGE = 0
   .switch             : > FLASHH      PAGE = 0  
/*   IQmath              : > FLASHH      PAGE = 0                  
   IQmathTables        : > IQTABLES,   PAGE = 0, TYPE = NOLOAD    
   FPUmathTables       : > FPUTABLES,  PAGE = 0, TYPE = NOLOAD 

   vectors             : > VECTORS     PAGE = 0, TYPE = DSECT
 */    
   .reset            : > RESET,      	PAGE = 0, TYPE = DSECT
   .adc_cal     	 : load = ADC_CAL,  PAGE = 0, TYPE = NOLOAD 
  /*passwords         : > PASSWORDS,             PAGE = 0  */         /* Used by file passwords.asm */
  /* csm_rsvd          : > CSM_RSVD,              PAGE = 0  */         /* Used by file passwords.asm */

/*** User Defined Sections ***/
   codestart         : > BEGIN_M0,           	PAGE = 0           /* Used by file CodeStartBranch.asm */
   internalMemFuncs  : > FLASHH,                PAGE = 0           /* Used by file Xintf.c.  Link to internal memory */
   ReceiveBufferRam  : > L4SARAM,            	PAGE = 1
   SciaBuffer	 	 : > M1SARAM,               PAGE = 1
   ScibBuffer	 	 : > M1SARAM,               PAGE = 1
   ScicBuffer	 	 : > M1SARAM,               PAGE = 1
   RamFuncs    		 :   LOAD = FLASHH,         PAGE = 0           /* Used by file Flash.c */
                         RUN = L0SARAM,      	PAGE = 0           /* Load to flash, run from CSM secure RAM */
                        LOAD_START(_RamFuncs_loadstart),
                         LOAD_SIZE(_RamFuncs_loadsize),
                         RUN_START(_RamFuncs_runstart)

   HpglFile			 : > SRAM1, 			 PAGE = 1
   ParaBlockReceive	 : > SRAM0,				 PAGE = 1
   ParaBlockSend	 : > SRAM4,				 PAGE = 1
   QueueBlock_Ram	 : > L7SARAM,			 PAGE = 1 /* 运动码内存 */
   HpglCommandCode2  : > SRAM6,			 	 PAGE = 1 /*  保 存 速 度 */
   HpglCommandCode   : > L6SARAM,			 PAGE = 1  /* SRAM6 解 HPGL 文件队列 */
 

   MotionCodeBlock	 : > SRAM3,				 PAGE = 1	/* 运动 点 */
   EEpromShadow		 : > SRAM5,				 PAGE = 1	/*EEPROM 影射区*/
   EEpromTemp		 : > L123SARAM,			 PAGE = 1	/*临 时 影射区*/
   ScibErrbuff		 : > ERRORBUF,			 PAGE = 1   /* 发 向 SCIB 数据投影, 可用于传向CutterServer, Debug 用  */

}

/******************* end of file ************************/
