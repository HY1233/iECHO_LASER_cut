;
;********************************************************************************************************
;                                     MICIRUM BOARD SUPPORT PACKAGE
;
;                             (c) Copyright 2015; Micrium, Inc.; Weston, FL
;
;                   All rights reserved.  Protected by international copyright laws.
;                  Knowledge of the source code may not be used to write a similar
;                   product.  This file may only be used in accordance with a license
;                   and should not be redistributed in any way.
;********************************************************************************************************
;

;
;********************************************************************************************************
;
;                                         BOARD SUPPORT PACKAGE
;
*                                             Delfino 28335
*                                                on the
*                                             TMDSDOCK28335
*                                            Experimenter Kit
;
; Filename      : bsp_start.asm
; Version       : V1.00
; Programmer(s) : JFT
;********************************************************************************************************
;

;********************************************************************************************************
;                                           PUBLIC FUNCTIONS
;********************************************************************************************************

  ;  .def   _BSP_RAM_StartHere
	.def   _Flashstart
	.def   _OTPSelect

;********************************************************************************************************
;                                       EXTERNAL GLOBAL VARIABLES
;********************************************************************************************************
; extern void OTPBootLoaderChk()
    .ref   _c_int00                                             ; RTS entry point. Ultimately calls main().
	.ref   _OTPBootLoaderChk

;********************************************************************************************************
;                                                EQUATES
;********************************************************************************************************

WDCR             .set                       0x007029
WDKEY            .set                       0x007025
WDCR_WDDIS       .set                       0x0068              ; See Watchdog Control Register Field Descriptions.

;***********************************************************************
    .global  OTPLoaderstart

;***********************************************************************
;* Function: BootLoaderstart section
;*
;* Description: Branch to code starting point
;***********************************************************************

    .sect "OTPLoaderstart"  ; 0x380400

code_otp_start:
	LB _OTPSelect	; _Flashstart      ;  跳到 应用 程序 入口


;***********************************************************************
	;.ref    _CutIO_Ini 
    .global BootLoaderstart

;***********************************************************************
;* Function: BootLoaderstart section
;*
;* Description: Branch to code starting point
;***********************************************************************

    .sect "BootLoaderstart"  ; 0x33fff6

code_start:
	LB _OTPSelect	; _Flashstart      ;  跳到 应用 程序 入口    

;end BootLoaderstart section

	
;********************************************************************************************************
;                                      CODE GENERATION DIRECTIVES
;********************************************************************************************************

    .sect "Flash_start"		;G  0x300000 
_Flashstart:
    ;LB      _BSP_RAM_StartHere ;	; Flash_start,


;********************************************************************************************************
;                                           BSP_RAM_StartHere()
;
; Description : C28x jumps into RAM Start upon RAM loading.
;
; Prototypes  : void  BSP_RAM_StartHere(void);
;********************************************************************************************************
   
; wd_disable:
;    SETC OBJMODE        ;Set OBJMODE for 28x object code
;    EALLOW              ;Enable EALLOW protected register access
;    MOVZ DP, #7029h>>6  ;Set data page for WDCR register
;    MOV @7029h, #0068h  ;Set WDDIS bit in WDCR to disable WD
;    EDIS                ;Disable EALLOW protected register access
;    LB _c_int00         ;Branch to start of boot.asm in RTS library
 
;    .text
;    .asmfunc
;_BSP_RAM_StartHere:
                                                                ; Allow access to protected registers and regions.
	SETC OBJMODE        ;added by wuyj, 设置为 28x 的工作模式, Set OBJMODE for 28x object code
 
    EALLOW
 
    DINT														; Disable interrupts.
                                                                ; Debugger can access registers and memory in real time.
    CLRC    DBGM
                                                                ; Disable Watchdog.
    MOVL    XAR0, #WDCR											; Disable Watchdog.
    MOV     *AR0, #WDCR_WDDIS
    MOVL    XAR0, #WDKEY
    MOV     *AR0, #0x55		; 清除 WDCNTR , WDKEY 是用来清除 WDCNTR 的 
    MOV     *AR0, #0xAA
			; OBJMODE,AMODE,INTM,EALLOW 位在 ST1 中 , 中断发生时自动清除 EALLOW
	EDIS                ; added by wuyujie , Disable EALLOW protected register access
                                                                ; Call c_int00().
    LCR     _c_int00
;    .endasmfunc

;********************************************************************************************************
;                                      OTP Bootloader driver
;********************************************************************************************************
	 ;   .text
	
_OTPSelect:
	LB _OTPBootLoaderChk      ;  跳到  程序 引导 检测   

;********************************************************************************************************
;                                      CODE GENERATION DIRECTIVES
;********************************************************************************************************

    .end

