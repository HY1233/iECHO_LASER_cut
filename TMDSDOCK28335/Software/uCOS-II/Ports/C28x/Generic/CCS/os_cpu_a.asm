;
;********************************************************************************************************
;                                                uC/OS-II
;                                          The Real-Time Kernel
;
;
;                         (c) Copyright 2009-2015; Micrium, Inc.; Weston, FL
;                    All rights reserved.  Protected by international copyright laws.
;
;                                             TI C28x Port
;
; File      : OS_CPU_A.ASM
; Version   : V2.92.11
; By        : JFT
;
; LICENSING TERMS:
; ---------------
;           uC/OS-II is provided in source form for FREE short-term evaluation, for educational use or
;           for peaceful research.  If you plan or intend to use uC/OS-II in a commercial application/
;           product then, you need to contact Micrium to properly license uC/OS-II for its use in your
;           application/product.   We provide ALL the source code for your convenience and to help you
;           experience uC/OS-II.  The fact that the source is provided does NOT mean that you can use
;           it commercially without paying a licensing fee.
;
;           Knowledge of the source code may NOT be used to develop a similar product.
;
;           Please help us continue to provide the embedded community with the finest software available.
;           Your honesty is greatly appreciated.
;
;           You can contact us at www.micrium.com, or by phone at +1 (954) 217-2036.
;
; For       : TI C28x
; Mode      : C28 Object mode
; Toolchain : TI C/C++ Compiler
;********************************************************************************************************
;

;********************************************************************************************************
;                                             INCLUDE FILES
;********************************************************************************************************

    .include "os_cpu_i.asm"


;********************************************************************************************************
;                                       EXTERNAL GLOBAL VARIABLES
;********************************************************************************************************
                                                                ; External references
    .ref   _OSRunning
    .ref   _OSPrioCur
    .ref   _OSPrioHighRdy
    .ref   _OSTCBCur
    .ref   _OSTCBHighRdy
    .ref   _OSIntExit
    .ref   _OSTaskSwHook


;********************************************************************************************************
;                                          PUBLIC FUNCTIONS
;********************************************************************************************************
                                                                ; Functions declared in this file
    .def   _OS_CPU_GetST0
    .def   _OS_CPU_GetST1
    .def   _OS_CPU_SR_Save
    .def   _OS_CPU_SR_Restore
    .def   _OSStartHighRdy
    .def   _OS_CPU_RTOSINT_Handler


;********************************************************************************************************
;                                               EQUATES
;********************************************************************************************************


;********************************************************************************************************
;                                     CODE GENERATION DIRECTIVES
;********************************************************************************************************
                                                                ; Set text section and reset local labels.
    .text
    .newblock
	.sect "RamFuncs"

;********************************************************************************************************
;                                            GET ST0 and ST1
;
; Description : Wrapper function to get ST0 and ST1 registers from a C function.
;
; Prototypes  : INT16U  OS_CPU_GetST0(void);
;               INT16U  OS_CPU_GetST1(void);
;********************************************************************************************************

    .asmfunc
_OS_CPU_GetST0:
    PUSH    ST0
    POP     AL
    LRETR
    .endasmfunc

    .asmfunc
_OS_CPU_GetST1:
    PUSH    ST1
    POP     AL
    LRETR
    .endasmfunc


;********************************************************************************************************
;                                   CRITICAL SECTION METHOD 3 FUNCTIONS
;
; Description: Disable/Enable interrupts by preserving the state of interrupts.  Generally speaking you
;              would store the state of the interrupt disable flag in the local variable 'cpu_sr' and then
;              disable interrupts.  'cpu_sr' is allocated in all of uC/OS-II's functions that need to
;              disable interrupts.  You would restore the interrupt disable state by copying back 'cpu_sr'
;              into the CPU's status register.
;
; Prototypes :     OS_CPU_SR  OS_CPU_SR_Save(void);  /* 中断 预处理 程序用,关/开 中断用  */
;                  void       OS_CPU_SR_Restore(OS_CPU_SR cpu_sr);
;
;
; Note(s)    : 1) These functions are used in general like this:
;
;                 void Task (void *p_arg)
;                 {
;                 #if OS_CRITICAL_METHOD == 3          /* Allocate storage for CPU status register */
;                     OS_CPU_SR  cpu_sr;
;                 #endif
;
;                          :
;                          :
;                     OS_ENTER_CRITICAL();             /* cpu_sr = OS_CPU_SaveSR();                */
;                          :
;                          :
;                     OS_EXIT_CRITICAL();              /* OS_CPU_RestoreSR(cpu_sr);                */
;                          :
;                          :
;                 }
;********************************************************************************************************
;  保存 CPU 状态 寄存器 , 并关中断
    .asmfunc
_OS_CPU_SR_Save:
    PUSH    ST1		;保存 状态寄器, 含OBJMODE,AMODE,EALLOW,INTM
    DINT			; 关中断 
    POP    @AL		; ST1 值 弹出 到 AL 中 , 累加器中 
    AND     AL, #1	; 只取最尾一位, INTM 
    LRETR			; 返回 , 该返回 指令不影响 中断标志, 返回值在 AL 中 
    .endasmfunc

; 恢复 CPU 状态 寄存器 .OBJMODE,AMODE,EALLOW,INTM 位在 ST1 中 , 中断发生时自动清除 EALLOW
    .asmfunc
_OS_CPU_SR_Restore:
    PUSH    ST1
    POP     AR0
    AND     AR0, #0xFFFE	; 清除ST1 最尾一位 INTM, 开中断 
    OR      AL, AR0			; AL=000INTM, 最尾一位为 上次 INTM,其它位为 0 
    PUSH    AL
    POP     ST1				; 开中断 ( 恢复 上次 中断 INTM) 
    LRETR					; 返回 , 该返回 指令不影响 中断标志  
    .endasmfunc


;********************************************************************************************************
;                                         START MULTITASKING
;                                      void OSStartHighRdy(void)
; Note(s) : 1) This function triggers a PendSV exception (essentially, causes a context switch) to cause
;              the first task to start.
;
;           2) OSStartHighRdy() MUST:
;              a) Call OSTaskSwHook().
;              b) Set OSRunning to TRUE;
;              c) Restore context for OSTCBCurPtr.
;              d) IRET into highest ready task.
;********************************************************************************************************
    .asmfunc
_OSStartHighRdy:  ; 调用 OSTaskSwHook, 设置 OSRunning = 1, 取 OSTCBCur 指针所指内容 到 SP 中, 返回到 任务入口 
                                                                ; Call OSTaskSwHook()
    ;LCR     #_OSTaskSwHook	; call OSTaskSwHook 钩子函数( 空函数) 
                                                                ; Set OSRunning to TRUE.
    MOVL    XAR0, #_OSRunning  ; 汇编 设置 OSRunning = 1 , 表示任务 已开始运行 
    MOV     *AR0, #1
                                                                ; Restore context.
    MOVL    XAR0, #_OSTCBCur  ;取 OSTCBCur 指向 OSTCBTbl[x], 指针所指内容(TCB地址) 到 SP 中  (该值为上次  保存的 SP 值 )  ; Get the process's SP.
    MOVL    XAR1, *XAR0
    MOV     AL  , *AR1		; 取 OSTCBTbl[x]的第一个字送入 SP, (实为 OSTCBStkPtr,即 堆栈地址)
    MOV    @SP  ,  AL
    ; 返回  OSTCBCur 所指 堆栈 中 的返回 地址(任务入口地址) 并运行                             ; Restore registers.
    OS_CTX_RESTORE
                                                                ; IRET into task.
    IRET
    .endasmfunc
                                                                ; Catch start high failure.
OSStartHang:
    SB      OSStartHang, UNC


;********************************************************************************************************
;                                       HANDLE RTOSINT INTERRUPT
;                                   void OS_CPU_RTOSINT_Handler(void)
;
; Note(s) : 1) The RTOSINT interrupt is used to perform a context switch. The C28x core saves the
;              ST0, T, ACC, P, AR0, AR1, ST1, DP, IER, DBGSTAT (shadow) registers and the Return
;              Address.
;              The remaining registers AR1H, AR0H, XAR2..XAR7, XT and RPC are saved by the handler.
;              Using RTOSINT means that the switching mechanism is the same for a task or an ISR.

;           2) The context switching RTOSINT handler pseudo-code is:
;              a) Save remaining registers on the process stack;
;              b) Save the process SP in its TCB, OSTCBCurPtr->OSTCBStkPtr = SP;
;              c) Call OSTaskSwHook();
;              d) Get current high priority, OSPrioCur = OSPrioHighRdy;
;              e) Get current ready thread TCB, OSTCBCur = OSTCBHighRdy;
;              f) Get new process SP from TCB, SP = OSTCBHighRdy->OSTCBStkPtr;
;              g) Restore AR1H, AR0H, XAR2..XAR7, XT and RPC registers from the new process stack;
;              h) Overwrite the previously saved (at context switch out) IER register with current IER.
;              i) Perform exception return which will restore remaining context.
;
;           3) On entry into RTOSINT handler:
;              a) The following have been saved on the process stack (by processor):
;                 ST0, T, ACC, P, AR0, AR1, ST1, DP, IER, DBGSTAT (shadow) registers and the Return
;                 Address.
;              b) OSTCBCurPtr      points to the OS_TCB of the task to suspend
;                 OSTCBHighRdyPtr  points to the OS_TCB of the task to resume
;
;           4) This function MUST be placed in entry 16 (for RTOSINT) of the C28x interrupt table.
;********************************************************************************************************
	
    .asmfunc
_OS_CPU_RTOSINT_Handler:				; 上下文切换, OSTCBCur 为 SP 值保存指针, OSPrioCur 为 任务 地址 
                                                                 ; Save registers.
    OS_CTX_SAVE			;将 当前 registers 保存到当前 任务 栈上

    ;保存 SP 值 到 OSTCBCur 指向 的单元中 				         ; Save SP to current process.
    MOVL    XAR0, #_OSTCBCur     ; 保存 SP 值 到 OSTCBCur 指向 的单元中    ; Get the process's SP.
    MOVL    XAR1, *XAR0   		; 
    MOV     AL  , @SP			; 
    MOV     *AR1,  AL			; 

    ;ASP                                                         ; Align the stack pointer.
    ;                                                            ; Call OSTaskSwHook.
    ;LCR     #_OSTaskSwHook		; 调用 OSTaskSwHook 函数 ,( 空函数 )
    ;NASP                                                        ; Restore alignement of the stack pointer.
    
	; 将 OSPrioHighRdy 送到 OSPrioCur , OSTCBHighRdy 送到 OSTCBCur 中, 为切换准备
                                                                ; OSPrioCur = OSPrioHighRdy
    MOVL    XAR0, #_OSPrioHighRdy	;    
    MOVL    XAR1, #_OSPrioCur		; 
    MOV     ACC, *XAR0				; OSPrioCur = OSPrioHighRdy
    MOV     *XAR1, ACC
                                                                ; OSTCBCur = OSTCBHighRdy
    MOVL    XAR0, #_OSTCBHighRdy ;
    MOVL    XAR1, #_OSTCBCur	 ;
    MOVL    ACC, *XAR0			 ; OSTCBCur = OSTCBHighRdy
    MOVL    *XAR1, ACC
   
   ; 恢复 OSTCBCur 指针所指内容 到 SP 中  (该值为上次 任务切换时 保存的 SP 值 )  
                                                                ; Get SP from new process.
    MOVL    XAR0, *XAR1			; 恢复 OSTCBCur 指针所指内容 到 SP 中 ,  XAR1 的值就是 OSTCBCur 指针 
    MOV     AL  , *AR0			; 以 OSTCBHighRdy 的值 为地址, 取该地址中的值 送 入 SP 
    MOV     @SP , AL			;  堆栈指针 指向 新的 堆栈

    OS_CTX_RESTORE		; 恢复 寄存器 
                                                                ; Return from interrupt to restore remaining registers.
    IRET				; 退栈 开中断 
    .endasmfunc


;********************************************************************************************************
;                                     OS-II ASSEMBLY PORT FILE END
;********************************************************************************************************

    .end
