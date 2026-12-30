;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:10 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
$C$DW$1	.dwtag  DW_TAG_variable
	.dwattr $C$DW$1, DW_AT_name("last_PRD_val")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_last_PRD_val")
	.dwattr $C$DW$1, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external

$C$DW$2	.dwtag  DW_TAG_variable
	.dwattr $C$DW$2, DW_AT_name("elapsed_time")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_elapsed_time")
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external

	.global	_CpuTimer1
_CpuTimer1:	.usect	".ebss",8,1,1
$C$DW$3	.dwtag  DW_TAG_variable
	.dwattr $C$DW$3, DW_AT_name("CpuTimer1")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CpuTimer1")
	.dwattr $C$DW$3, DW_AT_location[DW_OP_addr _CpuTimer1]
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$3, DW_AT_external

$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("CpuTimer1Regs")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_CpuTimer1Regs")
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external

	.global	_CpuTimer0
_CpuTimer0:	.usect	".ebss",8,1,1
$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("CpuTimer0")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_CpuTimer0")
	.dwattr $C$DW$5, DW_AT_location[DW_OP_addr _CpuTimer0]
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$5, DW_AT_external

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("CpuTimer0Regs")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_CpuTimer0Regs")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/DSP2833x_CpuTimers.if F:/iECHO_LASER_cut/realease/DSP2833x_CpuTimers.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\301802 
	.sect	".text"
	.clink
	.global	_InitCpuTimers

$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("InitCpuTimers")
	.dwattr $C$DW$7, DW_AT_low_pc(_InitCpuTimers)
	.dwattr $C$DW$7, DW_AT_high_pc(0x00)
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_InitCpuTimers")
	.dwattr $C$DW$7, DW_AT_external
	.dwattr $C$DW$7, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$7, DW_AT_TI_begin_line(0x22)
	.dwattr $C$DW$7, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$7, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 35,column 1,is_stmt,address _InitCpuTimers,isa 0

	.dwfde $C$DW$CIE, _InitCpuTimers
;----------------------------------------------------------------------
;  34 | void InitCpuTimers(void)                                               
;  36 | // CPU Timer 0                                                         
;  37 | // Initialize address pointers to respective timer registers:          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitCpuTimers                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitCpuTimers:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 38,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  38 | CpuTimer0.RegsAddr = &CpuTimer0Regs;                                   
;  39 | // Initialize timer period to maximum:                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_CpuTimer0Regs  ; [CPU_U] |38| 
        MOVW      DP,#_CpuTimer0        ; [CPU_U] 
        MOVL      @_CpuTimer0,XAR4      ; [CPU_] |38| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 40,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  40 | CpuTimer0Regs.PRD.all  = 0xFFFFFFFF;                                   
;  41 | // Initialize pre-scale counter to divide by 1 (SYSCLKOUT):            
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |40| 
        MOVW      DP,#_CpuTimer0Regs+2  ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |40| 
        MOVL      @_CpuTimer0Regs+2,ACC ; [CPU_] |40| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 42,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  42 | CpuTimer0Regs.TPR.all  = 0;                                            
;----------------------------------------------------------------------
        MOV       @_CpuTimer0Regs+6,#0  ; [CPU_] |42| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 43,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  43 | CpuTimer0Regs.TPRH.all = 0;                                            
;  44 | // Make sure timer is stopped:                                         
;----------------------------------------------------------------------
        MOV       @_CpuTimer0Regs+7,#0  ; [CPU_] |43| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 45,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  45 | CpuTimer0Regs.TCR.bit.TSS = 1;                                         
;  46 | // Reload all counter register with period value:                      
;----------------------------------------------------------------------
        OR        @_CpuTimer0Regs+4,#0x0010 ; [CPU_] |45| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 47,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  47 | CpuTimer0Regs.TCR.bit.TRB = 1;                                         
;  48 | // Reset interrupt counters:                                           
;----------------------------------------------------------------------
        OR        @_CpuTimer0Regs+4,#0x0020 ; [CPU_] |47| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 49,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  49 | CpuTimer0.InterruptCount = 0;                                          
;  52 | // CpuTimer2 is reserved for DSP BIOS & other RTOS                     
;  53 | // Do not use this timer if you ever plan on integrating               
;  54 | // DSP-BIOS or another realtime OS.                                    
;  56 | // Initialize address pointers to respective timer registers:          
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |49| 
        MOVW      DP,#_CpuTimer0+2      ; [CPU_U] 
        MOVL      @_CpuTimer0+2,ACC     ; [CPU_] |49| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 57,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  57 | CpuTimer1.RegsAddr = &CpuTimer1Regs;                                   
;  58 | //CpuTimer2.RegsAddr = &CpuTimer2Regs;                                 
;  59 | // Initialize timer period to maximum:                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_CpuTimer1Regs  ; [CPU_U] |57| 
        MOVL      @_CpuTimer1,XAR4      ; [CPU_] |57| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 60,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | CpuTimer1Regs.PRD.all  = 0xFFFFFFFF;                                   
;  61 | // CpuTimer2Regs.PRD.all  = 0xFFFFFFFF;                                
;  62 | // Make sure timers are stopped:                                       
;----------------------------------------------------------------------
        MOVW      DP,#_CpuTimer1Regs+2  ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |60| 
        MOVL      @_CpuTimer1Regs+2,ACC ; [CPU_] |60| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 63,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | CpuTimer1Regs.TCR.bit.TSS = 1;                                         
;  64 | // CpuTimer2Regs.TCR.bit.TSS = 1;                                      
;  65 | // Reload all counter register with period value:                      
;----------------------------------------------------------------------
        OR        @_CpuTimer1Regs+4,#0x0010 ; [CPU_] |63| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 66,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | CpuTimer1Regs.TCR.bit.TRB = 1;                                         
;  67 | //CpuTimer2Regs.TCR.bit.TRB = 1;                                       
;  68 | // Reset interrupt counters:                                           
;----------------------------------------------------------------------
        OR        @_CpuTimer1Regs+4,#0x0020 ; [CPU_] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 69,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  69 | CpuTimer1.InterruptCount = 0;                                          
;  70 | //CpuTimer2.InterruptCount = 0;                                        
;----------------------------------------------------------------------
        MOVW      DP,#_CpuTimer1+2      ; [CPU_U] 
        MOVB      ACC,#0                ; [CPU_] |69| 
        MOVL      @_CpuTimer1+2,ACC     ; [CPU_] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 72,column 1,is_stmt,isa 0
$C$DW$8	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$8, DW_AT_low_pc(0x00)
	.dwattr $C$DW$8, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$7, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$7, DW_AT_TI_end_line(0x48)
	.dwattr $C$DW$7, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$7

	.sect	".text"
	.clink
	.global	_ConfigCpuTimer

$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("ConfigCpuTimer")
	.dwattr $C$DW$9, DW_AT_low_pc(_ConfigCpuTimer)
	.dwattr $C$DW$9, DW_AT_high_pc(0x00)
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ConfigCpuTimer")
	.dwattr $C$DW$9, DW_AT_external
	.dwattr $C$DW$9, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$9, DW_AT_TI_begin_line(0x52)
	.dwattr $C$DW$9, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$9, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 83,column 1,is_stmt,address _ConfigCpuTimer,isa 0

	.dwfde $C$DW$CIE, _ConfigCpuTimer
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_name("Timer")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_Timer")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$10, DW_AT_location[DW_OP_reg12]

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_name("Freq")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_Freq")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$11, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_name("Period")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_Period")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$12, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  82 | void ConfigCpuTimer(struct CPUTIMER_VARS *Timer, float Freq, unsigned l
;     | ong Period)                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ConfigCpuTimer               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ConfigCpuTimer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _Timer
$C$DW$13	.dwtag  DW_TAG_variable
	.dwattr $C$DW$13, DW_AT_name("Timer")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_Timer")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$13, DW_AT_location[DW_OP_reg12]

;* R0HL  assigned to _Freq
$C$DW$14	.dwtag  DW_TAG_variable
	.dwattr $C$DW$14, DW_AT_name("Freq")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_Freq")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$14, DW_AT_location[DW_OP_regx 0x2b]

;* R1HL  assigned to _Period
$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("Period")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_Period")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_regx 0x2f]

;----------------------------------------------------------------------
;  84 | Uint32  temp;                                                          
;  86 | // Initialize timer period:                                            
;----------------------------------------------------------------------
        MOV32     R1H,ACC               ; [CPU_] |83| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 87,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  87 | Timer->CPUFreqInMHz = Freq;                                            
;----------------------------------------------------------------------
        MOV32     *+XAR4[4],R0H         ; [CPU_] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 88,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  88 | Timer->PeriodInUSec = Period;                                          
;----------------------------------------------------------------------
        UI32TOF32 R2H,R1H               ; [CPU_] |88| 
        NOP       ; [CPU_] 
        MOV32     *+XAR4[6],R2H         ; [CPU_] |88| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 89,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | temp = (long) (Freq * Period);                                         
;----------------------------------------------------------------------
        UI32TOF32 R1H,R1H               ; [CPU_] |89| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R0H,R1H           ; [CPU_] |89| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 90,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  90 | Timer->RegsAddr->PRD.all = temp;                                       
;  92 | // Set pre-scale counter to divide by 1 (SYSCLKOUT):                   
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |90| 
        MOV32     *+XAR5[2],R0H         ; [CPU_] |90| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 93,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | Timer->RegsAddr->TPR.all  = 0;                                         
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |93| 
        MOV       *+XAR5[6],#0          ; [CPU_] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 94,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  94 | Timer->RegsAddr->TPRH.all  = 0;                                        
;  96 | // Initialize timer control register:                                  
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |94| 
        MOV       *+XAR5[7],#0          ; [CPU_] |94| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 97,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  97 | Timer->RegsAddr->TCR.bit.TSS = 1;      // 1 = Stop timer, 0 = Start/Res
;     | tart Timer                                                             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |97| 
        OR        *+XAR5[4],#0x0010     ; [CPU_] |97| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 98,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | Timer->RegsAddr->TCR.bit.TRB = 1;      // 1 = reload timer             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |98| 
        OR        *+XAR5[4],#0x0020     ; [CPU_] |98| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 99,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  99 | Timer->RegsAddr->TCR.bit.SOFT = 0;  // 0 仿真时立即 停止, 1-- 运行 到 0
;     |  停                                                                    
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |99| 
        AND       *+XAR5[4],#0xfbff     ; [CPU_] |99| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 100,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 100 | Timer->RegsAddr->TCR.bit.FREE = 0;  //1 不停;  0--停止, 什么时候停 由 s
;     | oft 定   // Timer Free Run                                             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |100| 
        AND       *+XAR5[4],#0xf7ff     ; [CPU_] |100| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 101,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | Timer->RegsAddr->TCR.bit.TIE = 1;      // 0 = Disable/ 1 = Enable Timer
;     |  Interrupt                                                             
; 103 | // Reset interrupt counter:                                            
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |101| 
        OR        *+XAR5[4],#0x4000     ; [CPU_] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 104,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | Timer->InterruptCount = 0;                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |104| 
        MOVL      *+XAR4[2],ACC         ; [CPU_] |104| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 105,column 1,is_stmt,isa 0
$C$DW$16	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$16, DW_AT_low_pc(0x00)
	.dwattr $C$DW$16, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$9, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$9, DW_AT_TI_end_line(0x69)
	.dwattr $C$DW$9, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$9

	.sect	".text"
	.clink
	.global	_ConfigTimer_clock

$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("ConfigTimer_clock")
	.dwattr $C$DW$17, DW_AT_low_pc(_ConfigTimer_clock)
	.dwattr $C$DW$17, DW_AT_high_pc(0x00)
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_ConfigTimer_clock")
	.dwattr $C$DW$17, DW_AT_external
	.dwattr $C$DW$17, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$17, DW_AT_TI_begin_line(0x6c)
	.dwattr $C$DW$17, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$17, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 109,column 1,is_stmt,address _ConfigTimer_clock,isa 0

	.dwfde $C$DW$CIE, _ConfigTimer_clock
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_name("Timer")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_Timer")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 108 | void ConfigTimer_clock(struct CPUTIMER_VARS *Timer) //  配置 时钟 US 定
;     | 时器 秒表                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ConfigTimer_clock            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ConfigTimer_clock:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _Timer
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("Timer")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_Timer")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 110 | //Uint32  temp;                                                        
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 112,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | Timer->RegsAddr->PRD.all = 0xFFFFFFFF; // 最大值                       
; 114 | // Set pre-scale counter to divide by 150 (SYSCLKOUT):                 
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |112| 
        MOVB      ACC,#0                ; [CPU_] |112| 
        SUBB      ACC,#1                ; [CPU_] |112| 
        MOVL      *+XAR5[2],ACC         ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 115,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | Timer->RegsAddr->TPR.all  = 149;                                       
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |115| 
        MOVB      *+XAR5[6],#149,UNC    ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 116,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | Timer->RegsAddr->TPRH.all  = 0;                                        
; 118 | // Initialize timer control register:                                  
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |116| 
        MOV       *+XAR5[7],#0          ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 119,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | Timer->RegsAddr->TCR.bit.TSS = 1;      // 1 = Stop timer, 0 = Start/Res
;     | tart Timer                                                             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |119| 
        OR        *+XAR5[4],#0x0010     ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 120,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | Timer->RegsAddr->TCR.bit.TRB = 1;      // 1 = reload timer             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |120| 
        OR        *+XAR5[4],#0x0020     ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 121,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | Timer->RegsAddr->TCR.bit.SOFT = 0;  // 0 仿真时立即 停止, 1-- 运行 到 0
;     |  停                                                                    
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |121| 
        AND       *+XAR5[4],#0xfbff     ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 122,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | Timer->RegsAddr->TCR.bit.FREE = 0;  //1 不停;  0--停止, 什么时候停 由 s
;     | oft 定   // Timer Free Run                                             
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |122| 
        AND       *+XAR5[4],#0xf7ff     ; [CPU_] |122| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 123,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | Timer->RegsAddr->TCR.bit.TIE = 1;      // 0 = Disable/ 1 = Enable Timer
;     |  Interrupt                                                             
; 125 | // Reset interrupt counter:                                            
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |123| 
        OR        *+XAR5[4],#0x4000     ; [CPU_] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 126,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 126 | Timer->InterruptCount = 0;                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |126| 
        MOVL      *+XAR4[2],ACC         ; [CPU_] |126| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 127,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | last_PRD_val = 0xFFFFFFFF;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_last_PRD_val     ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |127| 
        MOVL      @_last_PRD_val,ACC    ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 128,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | elapsed_time = 0L;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_elapsed_time     ; [CPU_U] 
        MOVB      ACC,#0                ; [CPU_] |128| 
        MOVL      @_elapsed_time,ACC    ; [CPU_] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 129,column 1,is_stmt,isa 0
$C$DW$20	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$20, DW_AT_low_pc(0x00)
	.dwattr $C$DW$20, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$17, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$17, DW_AT_TI_end_line(0x81)
	.dwattr $C$DW$17, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$17

	.sect	".text"
	.clink
	.global	_StartTimer0

$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("StartTimer0")
	.dwattr $C$DW$21, DW_AT_low_pc(_StartTimer0)
	.dwattr $C$DW$21, DW_AT_high_pc(0x00)
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_StartTimer0")
	.dwattr $C$DW$21, DW_AT_external
	.dwattr $C$DW$21, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$21, DW_AT_TI_begin_line(0x84)
	.dwattr $C$DW$21, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$21, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 133,column 1,is_stmt,address _StartTimer0,isa 0

	.dwfde $C$DW$CIE, _StartTimer0
;----------------------------------------------------------------------
; 132 | void StartTimer0(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartTimer0                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartTimer0:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | CpuTimer0.RegsAddr->TCR.bit.TSS = 0;    // start time0 10ms            
;----------------------------------------------------------------------
        MOVW      DP,#_CpuTimer0        ; [CPU_U] 
        MOVL      XAR4,@_CpuTimer0      ; [CPU_] |134| 
        AND       *+XAR4[4],#0xffef     ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 135,column 1,is_stmt,isa 0
$C$DW$22	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$22, DW_AT_low_pc(0x00)
	.dwattr $C$DW$22, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$21, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$21, DW_AT_TI_end_line(0x87)
	.dwattr $C$DW$21, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$21

	.sect	".text"
	.clink
	.global	_StartTimer1

$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("StartTimer1")
	.dwattr $C$DW$23, DW_AT_low_pc(_StartTimer1)
	.dwattr $C$DW$23, DW_AT_high_pc(0x00)
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_StartTimer1")
	.dwattr $C$DW$23, DW_AT_external
	.dwattr $C$DW$23, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$23, DW_AT_TI_begin_line(0x88)
	.dwattr $C$DW$23, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$23, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 137,column 1,is_stmt,address _StartTimer1,isa 0

	.dwfde $C$DW$CIE, _StartTimer1
;----------------------------------------------------------------------
; 136 | void StartTimer1(void) // 10ms                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartTimer1                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartTimer1:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | CpuTimer1.RegsAddr->TCR.bit.TSS = 0;    // start time0                 
;----------------------------------------------------------------------
        MOVW      DP,#_CpuTimer1        ; [CPU_U] 
        MOVL      XAR4,@_CpuTimer1      ; [CPU_] |138| 
        AND       *+XAR4[4],#0xffef     ; [CPU_] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c",line 139,column 1,is_stmt,isa 0
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$23, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_CpuTimers.c")
	.dwattr $C$DW$23, DW_AT_TI_end_line(0x8b)
	.dwattr $C$DW$23, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$23

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_last_PRD_val
	.global	_elapsed_time
	.global	_CpuTimer1Regs
	.global	_CpuTimer0Regs

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("CPUTIMER_REGS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x08)
$C$DW$25	.dwtag  DW_TAG_member
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$25, DW_AT_name("TIM")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_TIM")
	.dwattr $C$DW$25, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$25, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$26	.dwtag  DW_TAG_member
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$26, DW_AT_name("PRD")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_PRD")
	.dwattr $C$DW$26, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$26, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$27	.dwtag  DW_TAG_member
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$27, DW_AT_name("TCR")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_TCR")
	.dwattr $C$DW$27, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$27, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$28	.dwtag  DW_TAG_member
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$28, DW_AT_name("rsvd1")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$28, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$28, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$29	.dwtag  DW_TAG_member
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$29, DW_AT_name("TPR")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_TPR")
	.dwattr $C$DW$29, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$29, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$30	.dwtag  DW_TAG_member
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$30, DW_AT_name("TPRH")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_TPRH")
	.dwattr $C$DW$30, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$30, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$31	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$20)

$C$DW$T$21	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$31)

$C$DW$T$22	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_address_class(0x20)


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("CPUTIMER_VARS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x08)
$C$DW$32	.dwtag  DW_TAG_member
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$32, DW_AT_name("RegsAddr")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_RegsAddr")
	.dwattr $C$DW$32, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$32, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$33	.dwtag  DW_TAG_member
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$33, DW_AT_name("InterruptCount")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_InterruptCount")
	.dwattr $C$DW$33, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$33, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$34	.dwtag  DW_TAG_member
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$34, DW_AT_name("CPUFreqInMHz")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_CPUFreqInMHz")
	.dwattr $C$DW$34, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$34, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$35	.dwtag  DW_TAG_member
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$35, DW_AT_name("PeriodInUSec")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_PeriodInUSec")
	.dwattr $C$DW$35, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$35, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("PRD_GROUP")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x02)
$C$DW$36	.dwtag  DW_TAG_member
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$36, DW_AT_name("all")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$36, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$36, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$37	.dwtag  DW_TAG_member
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$37, DW_AT_name("half")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$37, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$37, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("PRD_REG")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x02)
$C$DW$38	.dwtag  DW_TAG_member
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$38, DW_AT_name("LSW")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_LSW")
	.dwattr $C$DW$38, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$38, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$39	.dwtag  DW_TAG_member
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$39, DW_AT_name("MSW")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_MSW")
	.dwattr $C$DW$39, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$39, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("TCR_BITS")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$40	.dwtag  DW_TAG_member
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$40, DW_AT_name("rsvd1")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$40, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$40, DW_AT_bit_size(0x04)
	.dwattr $C$DW$40, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$40, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$41	.dwtag  DW_TAG_member
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$41, DW_AT_name("TSS")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_TSS")
	.dwattr $C$DW$41, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$41, DW_AT_bit_size(0x01)
	.dwattr $C$DW$41, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$41, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$42	.dwtag  DW_TAG_member
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$42, DW_AT_name("TRB")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_TRB")
	.dwattr $C$DW$42, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$42, DW_AT_bit_size(0x01)
	.dwattr $C$DW$42, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$42, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$43	.dwtag  DW_TAG_member
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$43, DW_AT_name("rsvd2")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$43, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$43, DW_AT_bit_size(0x04)
	.dwattr $C$DW$43, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$43, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$44	.dwtag  DW_TAG_member
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$44, DW_AT_name("SOFT")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$44, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$44, DW_AT_bit_size(0x01)
	.dwattr $C$DW$44, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$44, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$45	.dwtag  DW_TAG_member
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$45, DW_AT_name("FREE")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$45, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$45, DW_AT_bit_size(0x01)
	.dwattr $C$DW$45, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$45, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$46	.dwtag  DW_TAG_member
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$46, DW_AT_name("rsvd3")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$46, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$46, DW_AT_bit_size(0x02)
	.dwattr $C$DW$46, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$46, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$47	.dwtag  DW_TAG_member
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$47, DW_AT_name("TIE")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_TIE")
	.dwattr $C$DW$47, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$47, DW_AT_bit_size(0x01)
	.dwattr $C$DW$47, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$47, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$48	.dwtag  DW_TAG_member
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$48, DW_AT_name("TIF")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_TIF")
	.dwattr $C$DW$48, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$48, DW_AT_bit_size(0x01)
	.dwattr $C$DW$48, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$48, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$28, DW_AT_name("TCR_REG")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$49	.dwtag  DW_TAG_member
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$49, DW_AT_name("all")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$49, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$49, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$50	.dwtag  DW_TAG_member
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$50, DW_AT_name("bit")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$50, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$50, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$29, DW_AT_name("TIM_GROUP")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x02)
$C$DW$51	.dwtag  DW_TAG_member
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$51, DW_AT_name("all")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$51, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$51, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$52, DW_AT_name("half")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("TIM_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x02)
$C$DW$53	.dwtag  DW_TAG_member
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$53, DW_AT_name("LSW")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_LSW")
	.dwattr $C$DW$53, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$53, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$54	.dwtag  DW_TAG_member
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$54, DW_AT_name("MSW")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_MSW")
	.dwattr $C$DW$54, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$54, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("TPRH_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$55	.dwtag  DW_TAG_member
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$55, DW_AT_name("TDDRH")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_TDDRH")
	.dwattr $C$DW$55, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$55, DW_AT_bit_size(0x08)
	.dwattr $C$DW$55, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$55, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$56	.dwtag  DW_TAG_member
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$56, DW_AT_name("PSCH")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_PSCH")
	.dwattr $C$DW$56, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$56, DW_AT_bit_size(0x08)
	.dwattr $C$DW$56, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$56, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("TPRH_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$57	.dwtag  DW_TAG_member
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$57, DW_AT_name("all")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$57, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$57, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$58	.dwtag  DW_TAG_member
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$58, DW_AT_name("bit")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$58, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$58, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("TPR_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$59	.dwtag  DW_TAG_member
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$59, DW_AT_name("TDDR")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_TDDR")
	.dwattr $C$DW$59, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$59, DW_AT_bit_size(0x08)
	.dwattr $C$DW$59, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$59, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$60, DW_AT_name("PSC")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_PSC")
	.dwattr $C$DW$60, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$60, DW_AT_bit_size(0x08)
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("TPR_REG")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$61	.dwtag  DW_TAG_member
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$61, DW_AT_name("all")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$61, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$61, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$62, DW_AT_name("bit")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$4	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$4, DW_AT_encoding(DW_ATE_boolean)
	.dwattr $C$DW$T$4, DW_AT_name("bool")
	.dwattr $C$DW$T$4, DW_AT_byte_size(0x01)

$C$DW$T$5	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$5, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$5, DW_AT_name("signed char")
	.dwattr $C$DW$T$5, DW_AT_byte_size(0x01)

$C$DW$T$6	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$6, DW_AT_encoding(DW_ATE_unsigned_char)
	.dwattr $C$DW$T$6, DW_AT_name("unsigned char")
	.dwattr $C$DW$T$6, DW_AT_byte_size(0x01)

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$23	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$23, DW_AT_name("Uint32")
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$23, DW_AT_language(DW_LANG_C)

$C$DW$T$14	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$14, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$14, DW_AT_name("long long")
	.dwattr $C$DW$T$14, DW_AT_byte_size(0x04)

$C$DW$T$15	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$15, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$15, DW_AT_name("unsigned long long")
	.dwattr $C$DW$T$15, DW_AT_byte_size(0x04)

$C$DW$T$16	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$16, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$16, DW_AT_name("float")
	.dwattr $C$DW$T$16, DW_AT_byte_size(0x02)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

	.dwattr $C$DW$CU, DW_AT_language(DW_LANG_C)

;***************************************************************
;* DWARF CIE ENTRIES                                           *
;***************************************************************

$C$DW$CIE	.dwcie 26
	.dwcfi	cfa_register, 20
	.dwcfi	cfa_offset, 0
	.dwcfi	undefined, 0
	.dwcfi	undefined, 1
	.dwcfi	undefined, 2
	.dwcfi	undefined, 3
	.dwcfi	undefined, 20
	.dwcfi	undefined, 21
	.dwcfi	undefined, 22
	.dwcfi	undefined, 23
	.dwcfi	undefined, 24
	.dwcfi	undefined, 25
	.dwcfi	undefined, 26
	.dwcfi	same_value, 28
	.dwcfi	undefined, 29
	.dwcfi	undefined, 30
	.dwcfi	undefined, 31
	.dwcfi	undefined, 32
	.dwcfi	undefined, 33
	.dwcfi	undefined, 34
	.dwcfi	undefined, 35
	.dwcfi	undefined, 36
	.dwcfi	undefined, 37
	.dwcfi	undefined, 38
	.dwcfi	undefined, 75
	.dwcfi	undefined, 76
	.dwcfi	undefined, 77
	.dwcfi	undefined, 4
	.dwcfi	undefined, 5
	.dwcfi	same_value, 6
	.dwcfi	same_value, 7
	.dwcfi	same_value, 8
	.dwcfi	same_value, 9
	.dwcfi	same_value, 10
	.dwcfi	same_value, 11
	.dwcfi	undefined, 12
	.dwcfi	undefined, 13
	.dwcfi	undefined, 14
	.dwcfi	undefined, 15
	.dwcfi	undefined, 16
	.dwcfi	undefined, 17
	.dwcfi	undefined, 18
	.dwcfi	undefined, 19
	.dwcfi	undefined, 43
	.dwcfi	undefined, 44
	.dwcfi	undefined, 47
	.dwcfi	undefined, 48
	.dwcfi	undefined, 51
	.dwcfi	undefined, 52
	.dwcfi	undefined, 55
	.dwcfi	undefined, 56
	.dwcfi	same_value, 59
	.dwcfi	same_value, 60
	.dwcfi	same_value, 63
	.dwcfi	same_value, 64
	.dwcfi	same_value, 67
	.dwcfi	same_value, 68
	.dwcfi	same_value, 71
	.dwcfi	same_value, 72
	.dwcfi	undefined, 73
	.dwcfi	undefined, 74
	.dwcfi	undefined, 39
	.dwcfi	undefined, 40
	.dwcfi	undefined, 27
	.dwendentry

;***************************************************************
;* DWARF REGISTER MAP                                          *
;***************************************************************

$C$DW$63	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$63, DW_AT_name("AL")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg0]

$C$DW$64	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$64, DW_AT_name("AH")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg1]

$C$DW$65	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$65, DW_AT_name("PL")
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg2]

$C$DW$66	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$66, DW_AT_name("PH")
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg3]

$C$DW$67	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$67, DW_AT_name("SP")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg20]

$C$DW$68	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$68, DW_AT_name("XT")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg21]

$C$DW$69	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$69, DW_AT_name("T")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg22]

$C$DW$70	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$70, DW_AT_name("ST0")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg23]

$C$DW$71	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$71, DW_AT_name("ST1")
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg24]

$C$DW$72	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$72, DW_AT_name("PC")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg25]

$C$DW$73	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$73, DW_AT_name("RPC")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg26]

$C$DW$74	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$74, DW_AT_name("FP")
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg28]

$C$DW$75	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$75, DW_AT_name("DP")
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg29]

$C$DW$76	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$76, DW_AT_name("SXM")
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg30]

$C$DW$77	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$77, DW_AT_name("PM")
	.dwattr $C$DW$77, DW_AT_location[DW_OP_reg31]

$C$DW$78	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$78, DW_AT_name("OVM")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_regx 0x20]

$C$DW$79	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$79, DW_AT_name("PAGE0")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_regx 0x21]

$C$DW$80	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$80, DW_AT_name("AMODE")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_regx 0x22]

$C$DW$81	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$81, DW_AT_name("INTM")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_regx 0x23]

$C$DW$82	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$82, DW_AT_name("IFR")
	.dwattr $C$DW$82, DW_AT_location[DW_OP_regx 0x24]

$C$DW$83	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$83, DW_AT_name("IER")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_regx 0x25]

$C$DW$84	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$84, DW_AT_name("V")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_regx 0x26]

$C$DW$85	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$85, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$85, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$86	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$86, DW_AT_name("VOL")
	.dwattr $C$DW$86, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$87	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$87, DW_AT_name("AR0")
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg4]

$C$DW$88	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$88, DW_AT_name("XAR0")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_reg5]

$C$DW$89	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$89, DW_AT_name("AR1")
	.dwattr $C$DW$89, DW_AT_location[DW_OP_reg6]

$C$DW$90	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$90, DW_AT_name("XAR1")
	.dwattr $C$DW$90, DW_AT_location[DW_OP_reg7]

$C$DW$91	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$91, DW_AT_name("AR2")
	.dwattr $C$DW$91, DW_AT_location[DW_OP_reg8]

$C$DW$92	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$92, DW_AT_name("XAR2")
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg9]

$C$DW$93	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$93, DW_AT_name("AR3")
	.dwattr $C$DW$93, DW_AT_location[DW_OP_reg10]

$C$DW$94	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$94, DW_AT_name("XAR3")
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg11]

$C$DW$95	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$95, DW_AT_name("AR4")
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg12]

$C$DW$96	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$96, DW_AT_name("XAR4")
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg13]

$C$DW$97	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$97, DW_AT_name("AR5")
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg14]

$C$DW$98	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$98, DW_AT_name("XAR5")
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg15]

$C$DW$99	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$99, DW_AT_name("AR6")
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg16]

$C$DW$100	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$100, DW_AT_name("XAR6")
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg17]

$C$DW$101	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$101, DW_AT_name("AR7")
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg18]

$C$DW$102	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$102, DW_AT_name("XAR7")
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg19]

$C$DW$103	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$103, DW_AT_name("R0HL")
	.dwattr $C$DW$103, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$104	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$104, DW_AT_name("R0H")
	.dwattr $C$DW$104, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$105	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$105, DW_AT_name("R1HL")
	.dwattr $C$DW$105, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$106	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$106, DW_AT_name("R1H")
	.dwattr $C$DW$106, DW_AT_location[DW_OP_regx 0x30]

$C$DW$107	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$107, DW_AT_name("R2HL")
	.dwattr $C$DW$107, DW_AT_location[DW_OP_regx 0x33]

$C$DW$108	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$108, DW_AT_name("R2H")
	.dwattr $C$DW$108, DW_AT_location[DW_OP_regx 0x34]

$C$DW$109	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$109, DW_AT_name("R3HL")
	.dwattr $C$DW$109, DW_AT_location[DW_OP_regx 0x37]

$C$DW$110	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$110, DW_AT_name("R3H")
	.dwattr $C$DW$110, DW_AT_location[DW_OP_regx 0x38]

$C$DW$111	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$111, DW_AT_name("R4HL")
	.dwattr $C$DW$111, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$112	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$112, DW_AT_name("R4H")
	.dwattr $C$DW$112, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$113	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$113, DW_AT_name("R5HL")
	.dwattr $C$DW$113, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$114	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$114, DW_AT_name("R5H")
	.dwattr $C$DW$114, DW_AT_location[DW_OP_regx 0x40]

$C$DW$115	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$115, DW_AT_name("R6HL")
	.dwattr $C$DW$115, DW_AT_location[DW_OP_regx 0x43]

$C$DW$116	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$116, DW_AT_name("R6H")
	.dwattr $C$DW$116, DW_AT_location[DW_OP_regx 0x44]

$C$DW$117	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$117, DW_AT_name("R7HL")
	.dwattr $C$DW$117, DW_AT_location[DW_OP_regx 0x47]

$C$DW$118	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$118, DW_AT_name("R7H")
	.dwattr $C$DW$118, DW_AT_location[DW_OP_regx 0x48]

$C$DW$119	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$119, DW_AT_name("RBL")
	.dwattr $C$DW$119, DW_AT_location[DW_OP_regx 0x49]

$C$DW$120	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$120, DW_AT_name("RB")
	.dwattr $C$DW$120, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$121	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$121, DW_AT_name("STFL")
	.dwattr $C$DW$121, DW_AT_location[DW_OP_regx 0x27]

$C$DW$122	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$122, DW_AT_name("STF")
	.dwattr $C$DW$122, DW_AT_location[DW_OP_regx 0x28]

$C$DW$123	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$123, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

