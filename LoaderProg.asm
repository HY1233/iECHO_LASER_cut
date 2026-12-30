
;********************************************************************************************************
;                                       EXTERNAL GLOBAL VARIABLES
;********************************************************************************************************
	.ref _GetOTPBootEntryAddr
	.ref _BootLoader_ver

;********************************************************************************************************
;                                                EQUATES
;********************************************************************************************************

WDCR             .set                       0x007029
WDKEY            .set                       0x007025
WDCR_WDDIS       .set                       0x0068              ; See Watchdog Control Register Field Descriptions.
WDCR_WDEN        .set                       0x0028              ; See Watchdog Control Register Field Descriptions.
WDCR_RESET		 .set						0x0020
VERSIONx   		 .set						0x3807BA
CHECKSUMx  		 .set                       0x3807BC

;***********************************************************************
;* Function: FpgaIO_DspIOini section
;*  初始 FPGA , DSP IO 状态 , 防止 落刀等 非常规 动作 , 然后跳转到 引导程序 
;* void SoftwareReset() 软件复位
;***********************************************************************
	.def _OTPBootLoaderChk
	.def _SoftwareReset


	.text
	.asmfunc
_SoftwareReset: 
    EALLOW
 
    DINT														; Disable interrupts.
                                                                ; Debugger can access registers and memory in real time.
    ;MOVZ DP, #7029h>>6  ;Set data page for WDCR register   
    MOVL    XAR0, #WDCR											; Disable Watchdog.
    MOV     *AR0, #WDCR_WDEN	; 开看门狗 , 可能 时间溢出 复位 
    MOVL    XAR0, #WDKEY
    MOV     *AR0, #0x55		; 清除 WDCNTR , WDKEY 是用来清除 WDCNTR 的 
    MOV     *AR0, #0xAA
    MOVL    XAR0, #WDCR											; Disable Watchdog.
    MOV     *AR0, #WDCR_RESET	; 看门狗 立即 复位 
			; OBJMODE,AMODE,INTM,EALLOW 位在 ST1 中 , 中断发生时自动清除 EALLOW
	EDIS                ; added by wuyujie , Disable EALLOW protected register access

	LRETR  
	.endasmfunc
;***********************************
; void OTPBootLoaderChk()  上电时 或 复位 时 会 调用 

;**********************************************
_OTPBootLoaderChk:

; Initalize the stack pointer.

__stack:    .usect ".stack",0   ; 保留空间 ,** Reserve 0 word in .stack **
    MOV SP, #__stack ; Initalize the stack pointer

; Initalize the device for running in C28x mode.

    SETC OBJMODE        ;Set OBJMODE for 28x object code
    EALLOW              ;Enable EALLOW protected register access
	DINT;				; 禁止 中断 
    MOVZ DP, #7029h>>6  ;Set data page for WDCR register
    MOV @7029h, #0068h  ;Set WDDIS bit in WDCR to disable WD
    EDIS                ;Disable EALLOW protected register access
	; rem by wuyj 2020.4.14 取版本号到 BottLoader_ver 变量中
	;MOVZ 	DP,   #_BootLoader_ver   ; 版本号 page，变量地址
    ;MOVL    XAR0, #VERSIONx	   ; 取 0x3807BA
	;MOVL 	ACC,*XAR0		; 取  VERSIONx 地址中的  版本号 到 ACC
    ;MOVL    @_BootLoader_ver ,ACC  ; 将  ACC(版本号) 放入 _BootLoader_ver 中

  ; 以下 注释部分 不需要
   ; CLRC PAGE0   ; Always use stack addressing mode
   ; MOVW DP,#0   ; Initialize DP to point to the low 64 K
   ; CLRC OVM

   ; Set PM shift of 0
   ; SPM 0


; Branch to cutIO ini code ;
    LCR  _GetOTPBootEntryAddr  ; 调用 地址入口 函数.  GetOTPBootEntryAddr() ; 取 OTP Boot loader  程序 入口 地址
    
; Cleanup and exit.  At this point the EntryAddr
; is located in the ACC register, Acc 中是 返回的 地址
    BF  _ExitBoot,UNC
	


;-----------------------------------------------
; _ExitBoot
;-----------------------------------------------
;-----------------------------------------------
;This module cleans up after the boot loader
;
; 1) Make sure the stack is deallocated.
;    SP = 0x400 after exiting the boot
;    loader
; 2) Push 0 onto the stack so RPC will be
;    0 after using LRETR to jump to the
;    entry point
; 2) Load RPC with the entry point
; 3) Clear all XARn registers
; 4) Clear ACC, P and XT registers
; 5) LRETR - this will also clear the RPC
;    register since 0 was on the stack
;-----------------------------------------------

_ExitBoot:

;-----------------------------------------------
;   Insure that the stack is deallocated
;-----------------------------------------------

    MOV SP,#__stack

;-----------------------------------------------
; Clear the bottom of the stack.  This will endup
; in RPC when we are finished
;-----------------------------------------------

    MOV  *SP++,#0
    MOV  *SP++,#0

;-----------------------------------------------
; Load RPC with the entry point as determined
; by the boot mode.  This address will be returned
; in the ACC register.
;-----------------------------------------------

    PUSH ACC
    POP  RPC

;-----------------------------------------------
; Put registers back in their reset state.
;
; Clear all the XARn, ACC, XT, and P and DP
; registers
;
; NOTE: Leave the device in C28x operating mode
;       (OBJMODE = 1, AMODE = 0)
;-----------------------------------------------
    ZAPA
    MOVL  XT,ACC
    MOVZ  AR0,AL
    MOVZ  AR1,AL
    MOVZ  AR2,AL
    MOVZ  AR3,AL
    MOVZ  AR4,AL
    MOVZ  AR5,AL
    MOVZ  AR6,AL
    MOVZ  AR7,AL
    MOVW  DP, #0

;------------------------------------------------
;   Restore ST0 and ST1.  Note OBJMODE is
;   the only bit not restored to its reset state.
;   OBJMODE is left set for C28x object operating
;   mode.
;
;  ST0 = 0x0000     ST1 = 0x0A0B
;  15:10 OVC = 0    15:13      ARP = 0
;   9: 7  PM = 0       12       XF = 0
;      6   V = 0       11  M0M1MAP = 1
;      5   N = 0       10  reserved
;      4   Z = 0        9  OBJMODE = 1
;      3   C = 0        8    AMODE = 0
;      2  TC = 0        7 IDLESTAT = 0
;      1 OVM = 0        6   EALLOW = 0
;      0 SXM = 0        5     LOOP = 0
;                       4      SPA = 0
;                       3     VMAP = 1
;                       2    PAGE0 = 0
;                       1     DBGM = 1
;                       0     INTM = 1
;-----------------------------------------------

    MOV  *SP++,#0
    MOV  *SP++,#0x0A0B
    POP  ST1
    POP  ST0

;------------------------------------------------
;   Jump to the EntryAddr as defined by the
;   boot mode selected and continue execution
;-----------------------------------------------

    LRETR

	.end


;eof ----------

