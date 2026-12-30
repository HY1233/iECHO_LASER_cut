;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:08 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_tdcount+0,32
	.bits	0,16			; _tdcount @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_last_timer_raw_A+0,32
	.bits	-1,16			; _last_timer_raw_A @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_last_timer_raw_B+0,32
	.bits	-1,16			; _last_timer_raw_B @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_total_sleep_time_B+0,32
	.bits	-1,32			; _total_sleep_time_B @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_total_sleep_time_A+0,32
	.bits	-1,32			; _total_sleep_time_A @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("setTimer")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_setTimer")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$13)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$1

	.global	_tdcount
_tdcount:	.usect	".ebss",1,1,0
$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("tdcount")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_tdcount")
	.dwattr $C$DW$4, DW_AT_location[DW_OP_addr _tdcount]
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$4, DW_AT_external

	.global	_last_timer_raw_A
_last_timer_raw_A:	.usect	".ebss",1,1,0
$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("last_timer_raw_A")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_last_timer_raw_A")
	.dwattr $C$DW$5, DW_AT_location[DW_OP_addr _last_timer_raw_A]
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$5, DW_AT_external

	.global	_last_timer_raw_B
_last_timer_raw_B:	.usect	".ebss",1,1,0
$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("last_timer_raw_B")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_last_timer_raw_B")
	.dwattr $C$DW$6, DW_AT_location[DW_OP_addr _last_timer_raw_B]
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$6, DW_AT_external

	.global	_total_sleep_time_B
_total_sleep_time_B:	.usect	".ebss",2,1,1
$C$DW$7	.dwtag  DW_TAG_variable
	.dwattr $C$DW$7, DW_AT_name("total_sleep_time_B")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_total_sleep_time_B")
	.dwattr $C$DW$7, DW_AT_location[DW_OP_addr _total_sleep_time_B]
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$7, DW_AT_external

	.global	_total_sleep_time_A
_total_sleep_time_A:	.usect	".ebss",2,1,1
$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("total_sleep_time_A")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_total_sleep_time_A")
	.dwattr $C$DW$8, DW_AT_location[DW_OP_addr _total_sleep_time_A]
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("getTimer")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_getTimer")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$9

	.global	_timers_a
_timers_a:	.usect	"ExpandConstRam",192,1,1
$C$DW$11	.dwtag  DW_TAG_variable
	.dwattr $C$DW$11, DW_AT_name("timers_a")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_timers_a")
	.dwattr $C$DW$11, DW_AT_location[DW_OP_addr _timers_a]
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$11, DW_AT_external

	.global	_timers_b
_timers_b:	.usect	"ExpandConstRam",192,1,1
$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("timers_b")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_timers_b")
	.dwattr $C$DW$12, DW_AT_location[DW_OP_addr _timers_b]
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$12, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/timer.if F:/iECHO_LASER_cut/realease/timer.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\189482 
	.sect	".text"
	.clink
	.global	_SetAlarm

$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("SetAlarm")
	.dwattr $C$DW$13, DW_AT_low_pc(_SetAlarm)
	.dwattr $C$DW$13, DW_AT_high_pc(0x00)
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_SetAlarm")
	.dwattr $C$DW$13, DW_AT_external
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$13, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$13, DW_AT_TI_begin_line(0x4f)
	.dwattr $C$DW$13, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$13, DW_AT_TI_max_frame_size(-20)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 80,column 1,is_stmt,address _SetAlarm,isa 0

	.dwfde $C$DW$CIE, _SetAlarm
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_name("d")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$14, DW_AT_location[DW_OP_reg12]

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_name("id")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg0]

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_name("callback")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_callback")
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$16, DW_AT_location[DW_OP_reg14]

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_name("value")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$17, DW_AT_location[DW_OP_breg20 -22]

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_name("period")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_period")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$18, DW_AT_location[DW_OP_breg20 -24]

;----------------------------------------------------------------------
;  79 | TIMER_HANDLE SetAlarm(CO_Data* d, UNS32 id, TimerCallback_t callback, T
;     | IMEVAL value, TIMEVAL period) //  Èô timers ÖÐ ÓÐÔòÐÞ¸Ä, ÎÞÔò Ìí¼Ó, ÉèÖ
;     | Ã ±¨¾¯ »Øµ÷º¯Êý, Ê±¼ä, ÖÜÆÚ                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetAlarm                     FR SIZE:  18           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto, 14 SOE     *
;***************************************************************

_SetAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 6
	.dwcfi	cfa_offset, -8
        MOV32     *SP++,R4H             ; [CPU_] 
        MOV32     *SP++,R5H             ; [CPU_] 
        MOV32     *SP++,R6H             ; [CPU_] 
        MOV32     *SP++,R7H             ; [CPU_] 
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -20
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("callback")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_callback")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$19, DW_AT_location[DW_OP_breg20 -2]

;* AR1   assigned to _row_number
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("row_number")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_row_number")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _row
$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("row")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_row")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _last_timer_raw
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("last_timer_raw")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_last_timer_raw")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg16]

;* AR3   assigned to _CANtotal_sleep_time
$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("CANtotal_sleep_time")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_CANtotal_sleep_time")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg10]

$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("real_timer_value")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_real_timer_value")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$24, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
;  81 | TIMER_HANDLE row_number;                                               
;  82 | s_timer_entry *row; // ½á¹¹ÌåÓÐ 6 ³ÉÔ±                                 
;  83 | TIMER_HANDLE last_timer_raw = -1;               // ×îºó Ò»ÐÐ µÄ ³¬Ê± ¾¯
;     | ±¨ ÐòºÅ                                                                
;  84 | TIMEVAL CANtotal_sleep_time;                                           
;----------------------------------------------------------------------
        MOV32     R4H,XAR4              ; [CPU_] |80| 
        NOP       ; [CPU_] 
        MOV32     R7H,ACC               ; [CPU_] |80| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |80| 
        MOV32     R6H,*-SP[24]          ; [CPU_] |80| 
        MOV32     R5H,*-SP[22]          ; [CPU_] |80| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 86,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  86 | if(d->canHandle)        // cana                                        
;  87 | {       row = timers_a; last_timer_raw = last_timer_raw_A; CANtotal_sle
;     | ep_time = total_sleep_time_A; }                                        
;  88 | else                                                                   
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |86| 
        ADD       ACC,#5921 << 0        ; [CPU_] |86| 
        MOVL      XAR4,ACC              ; [CPU_] |86| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |86| 
        B         $C$L1,NEQ             ; [CPU_] |86| 
        ; branchcc occurs ; [] |86| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 89,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  89 | {       row = timers_b; last_timer_raw = last_timer_raw_B; CANtotal_sle
;     | ep_time = total_sleep_time_B; }                                        
;----------------------------------------------------------------------
        MOVL      XAR2,#_timers_b       ; [CPU_U] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 89,column 20,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_B ; [CPU_U] 
        MOVZ      AR6,@_last_timer_raw_B ; [CPU_] |89| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 89,column 55,is_stmt,isa 0
        MOVL      XAR3,@_total_sleep_time_B ; [CPU_] |89| 
        B         $C$L2,UNC             ; [CPU_] |89| 
        ; branch occurs ; [] |89| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 87,column 4,is_stmt,isa 0
        MOVL      XAR2,#_timers_a       ; [CPU_U] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 87,column 20,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_A ; [CPU_U] 
        MOVZ      AR6,@_last_timer_raw_A ; [CPU_] |87| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 87,column 55,is_stmt,isa 0
        MOVL      XAR3,@_total_sleep_time_A ; [CPU_] |87| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 91,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  91 | for(row_number=0; row_number <= last_timer_raw + 1 && row_number < MAX_
;     | NB_TIMER; row_number++, row++)                                         
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |91| 
        B         $C$L4,UNC             ; [CPU_] |91| 
        ; branch occurs ; [] |91| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 91,column 83,is_stmt,isa 0
;----------------------------------------------------------------------
;  93 | if (callback &&         /* if something to store */                    
;  94 |    row->state == TIMER_FREE) /* Ðè´¦Àí ÇÒ ¸ÃÐÐ ÊÇ¿ÕµÄ ÔòÌí¼Ó.  and empt
;     | y row */                                                               
;  96 |         TIMEVAL real_timer_value;                                      
;  97 |         //TIMEVAL elapsed_time;                                        
;  98 |         // Èô ¼ì²âµ½µÄÐÐºÅ row_number ÒÑ¾­ÊÇ ×îºóÒ»ÐÐ, Ôò ÉÏ´Î ÐÐ ×ÔÐÐ
;     | ¼Ó 1.                                                                  
;  99 |         // last_timer_raw ¼ÇÂ¼ ¾¯±¨ ×îºóÎ»ÖÃ Öµ.                       
; 100 |         if (row_number == last_timer_raw + 1)   // ÌáÉý ²éÑ¯ËÙ¶È       
; 101 |         {       last_timer_raw++;                                      
; 102 |                 if(d->canHandle)        last_timer_raw_A++;            
; 103 |                 else                            last_timer_raw_B++;    
; 106 |         real_timer_value = getTimer(d->canHandle) + value; // ¼ÆËã ÖÕÖ¹
;     | Ê±¼ä                                                                   
; 107 |         //real_timer_value = min_val(real_timer_value, TIMEVAL_MAX); //
;     |  32 Î», ²»Ðè±È½Ï, ÏÂ´Î»½ÐÑÊ±¼ä                                         
; 109 |         if (CANtotal_sleep_time > real_timer_value)     // Ð¡ÓÚ ÐèÖØ¶¨Ê
;     | ±                                                                      
; 111 |                 if(d->canHandle)        total_sleep_time_A = real_timer
;     | _value; // ÖØÉè×î´óË¯Ãß Ê±¼ä                                           
; 112 |                 else                            total_sleep_time_B = re
;     | al_timer_value; // ÖØÉè×î´óË¯Ãß Ê±¼ä                                   
; 113 |                 setTimer(real_timer_value,d->canHandle); // ÖØÉè ³¬Ê±Ê±
;     | ¼ä                                                                     
; 115 |         row->callback = callback; // ±£´æ »Øµ÷º¯Êý                     
; 116 |         row->d = d;                                                    
; 117 |         row->id = id;                                                  
; 118 |         row->val = real_timer_value;                                   
; 119 |         row->interval = period; // Èô ²»Îª 0 , Ôò±íÊ¾ ÖÜÆÚ ±¨¾¯        
; 120 |         row->state = TIMER_ARMED; // ¸ÄÎª Éè¶¨×´Ì¬, ´¥·¢ºó ×Ô¶¯Çå³ý(per
;     | iod !=0 ³ýÍâ)                                                          
; 121 |         return row_number; // ·µ»Ø ¾ä±ú (ÐÐºÅ), ÓÃÓÚÉ¾³ý               
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |91| 
        ADDB      XAR2,#12              ; [CPU_] |91| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 91,column 20,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |91| 
        ADD       AL,AR6                ; [CPU_] |91| 
        CMP       AL,AR1                ; [CPU_] |91| 
        B         $C$L5,LT              ; [CPU_] |91| 
        ; branchcc occurs ; [] |91| 
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#16                ; [CPU_] |91| 
        B         $C$L6,LT              ; [CPU_] |91| 
        ; branchcc occurs ; [] |91| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 125,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 125 | return TIMER_NONE;                                                     
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |125| 
        B         $C$L12,UNC            ; [CPU_] |125| 
        ; branch occurs ; [] |125| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 93,column 3,is_stmt,isa 0
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        B         $C$L3,EQ              ; [CPU_] |93| 
        ; branchcc occurs ; [] |93| 
        MOV       AL,*+XAR2[0]          ; [CPU_] |93| 
        B         $C$L3,NEQ             ; [CPU_] |93| 
        ; branchcc occurs ; [] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 100,column 4,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        SUB       AL,AR6                ; [CPU_] |100| 
        CMPB      AL,#1                 ; [CPU_] |100| 
        B         $C$L8,NEQ             ; [CPU_] |100| 
        ; branchcc occurs ; [] |100| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 102,column 5,is_stmt,isa 0
        MOV32     ACC,R4H               ; [CPU_] |102| 
        ADD       ACC,#5921 << 0        ; [CPU_] |102| 
        MOVL      XAR4,ACC              ; [CPU_] |102| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |102| 
        B         $C$L7,NEQ             ; [CPU_] |102| 
        ; branchcc occurs ; [] |102| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 103,column 15,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_B ; [CPU_U] 
        INC       @_last_timer_raw_B    ; [CPU_] |103| 
        B         $C$L8,UNC             ; [CPU_] |103| 
        ; branch occurs ; [] |103| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 102,column 23,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_A ; [CPU_U] 
        INC       @_last_timer_raw_A    ; [CPU_] |102| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 106,column 4,is_stmt,isa 0
        MOV32     ACC,R4H               ; [CPU_] |106| 
        ADD       ACC,#5921 << 0        ; [CPU_] |106| 
        MOVL      XAR4,ACC              ; [CPU_] |106| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |106| 
$C$DW$25	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$25, DW_AT_low_pc(0x00)
	.dwattr $C$DW$25, DW_AT_name("_getTimer")
	.dwattr $C$DW$25, DW_AT_TI_call

        LCR       #_getTimer            ; [CPU_] |106| 
        ; call occurs [#_getTimer] ; [] |106| 
        MOVL      XAR6,ACC              ; [CPU_] |106| 
        MOV32     ACC,R5H               ; [CPU_] |106| 
        ADDL      ACC,XAR6              ; [CPU_] |106| 
        MOVL      *-SP[4],ACC           ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 109,column 4,is_stmt,isa 0
        CMPL      ACC,XAR3              ; [CPU_] |109| 
        B         $C$L11,HIS            ; [CPU_] |109| 
        ; branchcc occurs ; [] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 111,column 5,is_stmt,isa 0
        MOV32     ACC,R4H               ; [CPU_] |111| 
        ADD       ACC,#5921 << 0        ; [CPU_] |111| 
        MOVL      XAR4,ACC              ; [CPU_] |111| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |111| 
        B         $C$L9,NEQ             ; [CPU_] |111| 
        ; branchcc occurs ; [] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 112,column 15,is_stmt,isa 0
        MOVL      ACC,*-SP[4]           ; [CPU_] 
        MOVW      DP,#_total_sleep_time_B ; [CPU_U] 
        MOVL      @_total_sleep_time_B,ACC ; [CPU_] |112| 
        B         $C$L10,UNC            ; [CPU_] |112| 
        ; branch occurs ; [] |112| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 111,column 23,is_stmt,isa 0
        MOVL      ACC,*-SP[4]           ; [CPU_] 
        MOVW      DP,#_total_sleep_time_A ; [CPU_U] 
        MOVL      @_total_sleep_time_A,ACC ; [CPU_] |111| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 113,column 5,is_stmt,isa 0
        MOV32     ACC,R4H               ; [CPU_] |113| 
        ADD       ACC,#5921 << 0        ; [CPU_] |113| 
        MOVL      XAR4,ACC              ; [CPU_] |113| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |113| 
        MOVZ      AR4,*+XAR4[0]         ; [CPU_] |113| 
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_name("_setTimer")
	.dwattr $C$DW$26, DW_AT_TI_call

        LCR       #_setTimer            ; [CPU_] |113| 
        ; call occurs [#_setTimer] ; [] |113| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 115,column 4,is_stmt,isa 0
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        MOVL      *+XAR2[4],ACC         ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 116,column 4,is_stmt,isa 0
        MOV32     *+XAR2[2],R4H         ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 117,column 4,is_stmt,isa 0
        MOV32     *+XAR2[6],R7H         ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 118,column 4,is_stmt,isa 0
        MOVB      XAR0,#8               ; [CPU_] |118| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |118| 
        MOVL      *+XAR2[AR0],ACC       ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 119,column 4,is_stmt,isa 0
        MOVB      XAR0,#10              ; [CPU_] |119| 
        MOV32     *+XAR2[AR0],R6H       ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 120,column 4,is_stmt,isa 0
        MOVB      *+XAR2[0],#1,UNC      ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 121,column 4,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 126,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -16
        MOV32     R7H,*--SP             ; [CPU_] 
        MOV32     R6H,*--SP             ; [CPU_] 
        MOV32     R5H,*--SP             ; [CPU_] 
        MOV32     R4H,*--SP             ; [CPU_] 
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$27	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$27, DW_AT_low_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$13, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$13, DW_AT_TI_end_line(0x7e)
	.dwattr $C$DW$13, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$13

	.sect	".text"
	.clink
	.global	_DelAlarm

$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("DelAlarm")
	.dwattr $C$DW$28, DW_AT_low_pc(_DelAlarm)
	.dwattr $C$DW$28, DW_AT_high_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_DelAlarm")
	.dwattr $C$DW$28, DW_AT_external
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$28, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$28, DW_AT_TI_begin_line(0x87)
	.dwattr $C$DW$28, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$28, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 136,column 1,is_stmt,address _DelAlarm,isa 0

	.dwfde $C$DW$CIE, _DelAlarm
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_name("handle")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_handle")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg0]

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_name("bCana")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 135 | TIMER_HANDLE DelAlarm(TIMER_HANDLE handle,int bCana) // handle ¾ä±ú ,Çå
;     | ³ý ¾¯±¨ ÌáÐÑ                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DelAlarm                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DelAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* T     assigned to _handle
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("handle")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_handle")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_location[DW_OP_reg22]

;* AH    assigned to _bCana
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("bCana")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 138 | MSG_WAR(0x3320, "DelAlarm. handle = ", handle);                        
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | if(handle != TIMER_NONE)                                               
;----------------------------------------------------------------------
        CMP       T,#-1                 ; [CPU_] |139| 
        B         $C$L16,EQ             ; [CPU_] |139| 
        ; branchcc occurs ; [] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 141,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | if(bCana){                                                             
; 142 |         if(handle == last_timer_raw_A) // ÈôÉ¾³ýµÄ³¬Ê± Ê±ÖÓÎª ×îºóÒ»¸ö,
;     |  Ôò last_timer_raw ¼õ 1, ¼Ó¿ì²éÑ¯ËÙ¶È                                  
; 143 |                 last_timer_raw_A--;                                    
; 144 |         timers_a[handle].state = TIMER_FREE; // É¾³ý ¼´ ÉèÎª ¿ÕÏÐ      
; 146 | }else{                                                                 
;----------------------------------------------------------------------
        CMPB      AH,#0                 ; [CPU_] |141| 
        B         $C$L14,NEQ            ; [CPU_] |141| 
        ; branchcc occurs ; [] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 147,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | if(handle == last_timer_raw_B) // ÈôÉ¾³ýµÄ³¬Ê± Ê±ÖÓÎª ×îºóÒ»¸ö, Ôò last
;     | _timer_raw ¼õ 1, ¼Ó¿ì²éÑ¯ËÙ¶È                                          
;----------------------------------------------------------------------
        MOVW      DP,#_last_timer_raw_B ; [CPU_U] 
        CMP       AL,@_last_timer_raw_B ; [CPU_] |147| 
        B         $C$L13,NEQ            ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 148,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | last_timer_raw_B--;                                                    
;----------------------------------------------------------------------
        DEC       @_last_timer_raw_B    ; [CPU_] |148| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 149,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | timers_b[handle].state = TIMER_FREE; // É¾³ý ¼´ ÉèÎª ¿ÕÏÐ              
;----------------------------------------------------------------------
        MPYB      ACC,T,#12             ; [CPU_] |149| 
        MOVL      XAR4,#_timers_b       ; [CPU_U] |149| 
        ADDL      XAR4,ACC              ; [CPU_] |149| 
        MOV       *+XAR4[0],#0          ; [CPU_] |149| 
        B         $C$L16,UNC            ; [CPU_] |149| 
        ; branch occurs ; [] |149| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 142,column 4,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_A ; [CPU_U] 
        CMP       AL,@_last_timer_raw_A ; [CPU_] |142| 
        B         $C$L15,NEQ            ; [CPU_] |142| 
        ; branchcc occurs ; [] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 143,column 5,is_stmt,isa 0
        DEC       @_last_timer_raw_A    ; [CPU_] |143| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 144,column 4,is_stmt,isa 0
        MPYB      ACC,T,#12             ; [CPU_] |144| 
        MOVL      XAR4,#_timers_a       ; [CPU_U] |144| 
        ADDL      XAR4,ACC              ; [CPU_] |144| 
        MOV       *+XAR4[0],#0          ; [CPU_] |144| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | return TIMER_NONE;                                                     
;----------------------------------------------------------------------
        MOV       AL,#-1                ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 154,column 1,is_stmt,isa 0
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$28, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$28, DW_AT_TI_end_line(0x9a)
	.dwattr $C$DW$28, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$28

	.sect	".text"
	.clink
	.global	_timeDispatch

$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("timeDispatch")
	.dwattr $C$DW$34, DW_AT_low_pc(_timeDispatch)
	.dwattr $C$DW$34, DW_AT_high_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_timeDispatch")
	.dwattr $C$DW$34, DW_AT_external
	.dwattr $C$DW$34, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$34, DW_AT_TI_begin_line(0xa3)
	.dwattr $C$DW$34, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$34, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 164,column 1,is_stmt,address _timeDispatch,isa 0

	.dwfde $C$DW$CIE, _timeDispatch
$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_name("bCana")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg0]

$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_name("bTimeChg")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_bTimeChg")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 163 | void timeDispatch(int bCana,int bTimeChg) /*  Ê±¼ä ¾¯±¨ ·¢²¼ */        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _timeDispatch                 FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  6 SOE     *
;***************************************************************

_timeDispatch:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 6
	.dwcfi	cfa_offset, -8
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("bCana")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_bCana")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_breg20 -1]

;* AH    assigned to _bTimeChg
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("bTimeChg")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_bTimeChg")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg1]

;* AR3   assigned to _i
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("i")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _row
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("row")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_row")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg8]

$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("next_wakeup")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_next_wakeup")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_breg20 -4]

$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("overrun")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_overrun")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_breg20 -6]

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("last_timer_raw")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_last_timer_raw")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_breg20 -2]

;* AR6   assigned to _CANtotal_sleep_time
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("CANtotal_sleep_time")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_CANtotal_sleep_time")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 165 | TIMER_HANDLE i;                                                        
; 166 | s_timer_entry *row;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 167,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | TIMEVAL next_wakeup = TIMEVAL_MAX; /* used to compute when should norma
;     | ly occur next wakeup */                                                
; 170 | TIMEVAL overrun;                                                       
; 171 | int bAlarmed;                                                          
; 172 | TIMER_HANDLE last_timer_raw = -1;               // ×îºó Ò»ÐÐ µÄ ³¬Ê± ¾¯
;     | ±¨ ÐòºÅ                                                                
; 173 | TIMEVAL CANtotal_sleep_time;                                           
; 176 | //------- È·¶¨ Ê±ÖÓ ÐòÁÐ ---------                                     
;----------------------------------------------------------------------
        MOV       PL,#65535             ; [CPU_] |167| 
        MOV       PH,#65535             ; [CPU_] |167| 
        MOVL      *-SP[4],P             ; [CPU_] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 177,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | if(bCana)       // cana                                                
; 178 | {       row = timers_a; last_timer_raw = last_timer_raw_A; CANtotal_sle
;     | ep_time = total_sleep_time_A; }                                        
; 179 | else                                                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |177| 
        B         $C$L17,NEQ            ; [CPU_] |177| 
        ; branchcc occurs ; [] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 180,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | {       row = timers_b; last_timer_raw = last_timer_raw_B; CANtotal_sle
;     | ep_time = total_sleep_time_B; }                                        
;----------------------------------------------------------------------
        MOVL      XAR2,#_timers_b       ; [CPU_U] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 180,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | //------------------------------------                                 
;----------------------------------------------------------------------
        MOVW      DP,#_last_timer_raw_B ; [CPU_U] 
        MOV       AL,@_last_timer_raw_B ; [CPU_] |180| 
        MOV       *-SP[2],AL            ; [CPU_] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 180,column 55,is_stmt,isa 0
        MOVL      XAR6,@_total_sleep_time_B ; [CPU_] |180| 
        B         $C$L18,UNC            ; [CPU_] |180| 
        ; branch occurs ; [] |180| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 178,column 4,is_stmt,isa 0
        MOVL      XAR2,#_timers_a       ; [CPU_U] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 178,column 20,is_stmt,isa 0
        MOVW      DP,#_last_timer_raw_A ; [CPU_U] 
        MOV       AL,@_last_timer_raw_A ; [CPU_] |178| 
        MOV       *-SP[2],AL            ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 178,column 55,is_stmt,isa 0
        MOVL      XAR6,@_total_sleep_time_A ; [CPU_] |178| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | if(bTimeChg)    // Ê±¼äÒç³ö, ÐÞ¸ÄÊ±¼ä                                  
; 185 |         for(i=0;  i <= last_timer_raw; i++, row++)  // ²éÑ¯ Ê±¼ä »Øµ÷º¯
;     | Êý                                                                     
; 187 |                 if (row->state & TIMER_ARMED) /* ÐÞ¸ÄÊ±ÖÓ */           
; 190 |                         bAlarmed = 1;                                  
; 191 |                         row->val -= (TIMEVAL)0x80000000; // ¼õ  ÖÜÆÚ Ê±
;     | ¼ä                                                                     
; 194 |         if(bAlarmed) // ÓÐ¾¯±¨, Ôò ÉèÖÃ ¾¯±¨ Öµ                        
; 195 |                 next_wakeup = (CANtotal_sleep_time - (TIMEVAL)0x8000000
;     | 0); // ¼õ  ÖÜÆÚ Ê±¼ä                                                   
; 197 | else    // ³¬Ê±                                                        
;----------------------------------------------------------------------
        CMPB      AH,#0                 ; [CPU_] |183| 
        B         $C$L23,NEQ            ; [CPU_] |183| 
        ; branchcc occurs ; [] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 199,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | overrun = CANtotal_sleep_time;  // Ê±ÏÞÖµ                              
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR6          ; [CPU_] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 200,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | for(i=0; i <= last_timer_raw; i++, row++)  // ²éÑ¯ Ê±¼ä »Øµ÷º¯Êý       
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |200| 
        CMP       AL,AR3                ; [CPU_] |200| 
        B         $C$L27,LT             ; [CPU_] |200| 
        ; branchcc occurs ; [] |200| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 202,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | if (row->state & TIMER_ARMED) /* if row is active , Ê±ÖÓ ÒÑÉèÖÃ */     
;----------------------------------------------------------------------
        TBIT      *+XAR2[0],#0          ; [CPU_] |202| 
        B         $C$L22,NTC            ; [CPU_] |202| 
        ; branchcc occurs ; [] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 204,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | if (row->val <= overrun) /* ³¬Ê± , to be trigged */                    
; 206 |         if (!row->interval) /* ·ÇÖÜÆÚ, ÎÞÊ±¼ä ¼ä¸ô, µ¥´Î if simply outd
;     | ated */                                                                
; 208 |                 row->state = TIMER_TRIG; /* Éè´¥·¢ , ask for trig */   
; 210 |         else /* ÖÜÆÚÐÔ,  ÓÐÊ±¼ä¼ä¸ô , or period have expired */        
; 214 |                 row->val = row->interval + getTimer(bCana);     // ¼ÆËã
;     |  ÏÂ´Î ÖÕÖ¹Ê±¼ä  - (overrun % (UNS32)row->interval); // ÖØÉè ±¨¾¯ Ê±¼ä  
; 215 |                 row->state = TIMER_TRIG_PERIOD; /* ´¥·¢ ³¬Ê± , ask for
;     | trig, periodic */                                                      
; 217 |                 if(row->val < next_wakeup) // ²ÉÓÃ 32bit ¼ÆÊ±, ´ËÐÐ²»Ðè
;     | Òª                                                                     
; 218 |                         next_wakeup = row->val;  // Éè »½ÐÑ Ê±¼ä       
; 221 | else // Ê±¼äÎ´µ½ Ôò  ÕÒ×î¶ÌµÄ ±¨¾¯ Ê±¼äÖµ                              
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |204| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |204| 
        CMPL      ACC,*+XAR2[AR0]       ; [CPU_] |204| 
        B         $C$L20,HIS            ; [CPU_] |204| 
        ; branchcc occurs ; [] |204| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 224,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | if(row->val < next_wakeup) // ²ÉÓÃ 32bit ¼ÆÊ±, ´ËÐÐ²»ÐèÒª              
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |224| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |224| 
        CMPL      ACC,*+XAR2[AR0]       ; [CPU_] |224| 
        B         $C$L22,LOS            ; [CPU_] |224| 
        ; branchcc occurs ; [] |224| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 225,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | next_wakeup = row->val; // Éè »½ÐÑ Ê±¼ä                                
; 227 | }//end if TIMER_ARMED                                                  
; 228 | }//end for                                                             
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |225| 
        MOVL      ACC,*+XAR2[AR0]       ; [CPU_] |225| 
        MOVL      *-SP[4],ACC           ; [CPU_] |225| 
        B         $C$L22,UNC            ; [CPU_] |225| 
        ; branch occurs ; [] |225| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 206,column 6,is_stmt,isa 0
        MOVB      XAR0,#10              ; [CPU_] |206| 
        MOVL      ACC,*+XAR2[AR0]       ; [CPU_] |206| 
        B         $C$L21,EQ             ; [CPU_] |206| 
        ; branchcc occurs ; [] |206| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 214,column 7,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] 
$C$DW$45	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$45, DW_AT_low_pc(0x00)
	.dwattr $C$DW$45, DW_AT_name("_getTimer")
	.dwattr $C$DW$45, DW_AT_TI_call

        LCR       #_getTimer            ; [CPU_] |214| 
        ; call occurs [#_getTimer] ; [] |214| 
        MOVB      XAR1,#8               ; [CPU_] |214| 
        MOVB      XAR0,#10              ; [CPU_] |214| 
        ADDL      ACC,*+XAR2[AR0]       ; [CPU_] |214| 
        MOVL      *+XAR2[AR1],ACC       ; [CPU_] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 215,column 7,is_stmt,isa 0
        MOVB      *+XAR2[0],#3,UNC      ; [CPU_] |215| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 217,column 7,is_stmt,isa 0
        MOVB      XAR0,#8               ; [CPU_] |217| 
        MOVL      ACC,*-SP[4]           ; [CPU_] |217| 
        CMPL      ACC,*+XAR2[AR0]       ; [CPU_] |217| 
        B         $C$L22,LOS            ; [CPU_] |217| 
        ; branchcc occurs ; [] |217| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 218,column 8,is_stmt,isa 0
        MOVB      XAR0,#8               ; [CPU_] |218| 
        MOVL      ACC,*+XAR2[AR0]       ; [CPU_] |218| 
        MOVL      *-SP[4],ACC           ; [CPU_] |218| 
        B         $C$L22,UNC            ; [CPU_] |218| 
        ; branch occurs ; [] |218| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 208,column 7,is_stmt,isa 0
        MOVB      *+XAR2[0],#2,UNC      ; [CPU_] |208| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 200,column 33,is_stmt,isa 0
        ADDB      XAR2,#12              ; [CPU_] |200| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 200,column 12,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |200| 
        MOV       AL,*-SP[2]            ; [CPU_] |200| 
        CMP       AL,AR3                ; [CPU_] |200| 
        B         $C$L19,GEQ            ; [CPU_] |200| 
        ; branchcc occurs ; [] |200| 
        B         $C$L27,UNC            ; [CPU_] |200| 
        ; branch occurs ; [] |200| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 185,column 13,is_stmt,isa 0
        MOVB      XAR3,#0               ; [CPU_] |185| 
        CMP       AL,AR3                ; [CPU_] |185| 
        B         $C$L26,LT             ; [CPU_] |185| 
        ; branchcc occurs ; [] |185| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 187,column 4,is_stmt,isa 0
        TBIT      *+XAR2[0],#0          ; [CPU_] |187| 
        B         $C$L25,NTC            ; [CPU_] |187| 
        ; branchcc occurs ; [] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 190,column 5,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 191,column 5,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |191| 
        MOV       AL,#0                 ; [CPU_] |191| 
        MOV       AH,#32768             ; [CPU_] |191| 
        ADDB      XAR4,#8               ; [CPU_] |191| 
        ADDL      *+XAR4[0],ACC         ; [CPU_] |191| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 185,column 34,is_stmt,isa 0
        ADDB      XAR2,#12              ; [CPU_] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 185,column 13,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |185| 
        MOV       AL,*-SP[2]            ; [CPU_] |185| 
        CMP       AL,AR3                ; [CPU_] |185| 
        B         $C$L24,GEQ            ; [CPU_] |185| 
        ; branchcc occurs ; [] |185| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 194,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |190| 
        B         $C$L27,EQ             ; [CPU_] |194| 
        ; branchcc occurs ; [] |194| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 195,column 4,is_stmt,isa 0
        MOV       AL,#0                 ; [CPU_] |195| 
        MOV       AH,#32768             ; [CPU_] |195| 
        ADDL      ACC,XAR6              ; [CPU_] |195| 
        MOVL      *-SP[4],ACC           ; [CPU_] |195| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 231,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | CANtotal_sleep_time = next_wakeup; // ±¾´Î ³¬Ê± ÏìÓ¦ Ê±¼ä¼ä¸ô          
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[4]          ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 232,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 232 | if(bCana)                                                              
; 233 |         total_sleep_time_A = CANtotal_sleep_time;                      
; 234 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        B         $C$L28,NEQ            ; [CPU_] |232| 
        ; branchcc occurs ; [] |232| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 235,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | total_sleep_time_B = CANtotal_sleep_time;                              
;----------------------------------------------------------------------
        MOVW      DP,#_total_sleep_time_B ; [CPU_U] 
        MOVL      @_total_sleep_time_B,XAR6 ; [CPU_] |235| 
        B         $C$L29,UNC            ; [CPU_] |235| 
        ; branch occurs ; [] |235| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 233,column 3,is_stmt,isa 0
        MOVW      DP,#_total_sleep_time_A ; [CPU_U] 
        MOVL      @_total_sleep_time_A,XAR6 ; [CPU_] |233| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 238,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | setTimer(next_wakeup,bCana); // 32bit, // ¶¨Ê±É¨Ãè, ´ËÐÐ ²»ÐèÒª ÉèÖÃ Ê±
;     | ÖÓ ÖÜÆÚ                                                                
; 242 | //------- È·¶¨ Ê±ÖÓ ÐòÁÐ ---------                                     
; 243 | if(bCana)       // cana                                                
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[4]           ; [CPU_] 
        MOVZ      AR4,*-SP[1]           ; [CPU_] |238| 
$C$DW$46	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$46, DW_AT_low_pc(0x00)
	.dwattr $C$DW$46, DW_AT_name("_setTimer")
	.dwattr $C$DW$46, DW_AT_TI_call

        LCR       #_setTimer            ; [CPU_] |238| 
        ; call occurs [#_setTimer] ; [] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 244,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | row = timers_a;                                                        
; 245 | else                                                                   
; 246 | row = timers_b;                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] 
        B         $C$L30,EQ             ; [CPU_] |244| 
        ; branchcc occurs ; [] |244| 
        MOVL      XAR2,#_timers_a       ; [CPU_U] |244| 
        B         $C$L31,UNC            ; [CPU_] |244| 
        ; branch occurs ; [] |244| 
$C$L30:    
        MOVL      XAR2,#_timers_b       ; [CPU_U] |244| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 247,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | for(i=0; i<=last_timer_raw; i++, row++)  // µ÷ÓÃ »Øµ÷º¯Êý              
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |247| 
        MOV       AL,*-SP[2]            ; [CPU_] |247| 
        CMP       AL,AR3                ; [CPU_] |247| 
        B         $C$L34,LT             ; [CPU_] |247| 
        ; branchcc occurs ; [] |247| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 249,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | if (row->state & TIMER_TRIG) // ÒÑ´¥·¢ Ê±¼ä ¾¯                         
;----------------------------------------------------------------------
        TBIT      *+XAR2[0],#1          ; [CPU_] |249| 
        B         $C$L33,NTC            ; [CPU_] |249| 
        ; branchcc occurs ; [] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 251,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | row->state &= ~TIMER_TRIG; /* TIMER_TRIG_PERIOD Çå³ýºóÎª TIMER_ARMED, ¶
;     | ø TIMER_TRIG Çå³ýºó Ôò²»ÔÙ¼ÌÐø.   (bit1), reset trig state (will be fre
;     | e if not periodic) */                                                  
;----------------------------------------------------------------------
        AND       *+XAR2[0],#0xfffd     ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 252,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | if(row->callback)                                                      
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR2[4]         ; [CPU_] |252| 
        B         $C$L33,EQ             ; [CPU_] |252| 
        ; branchcc occurs ; [] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 253,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | (*row->callback)(row->d, row->id); //µ÷ÓÃ »Øµ÷ º¯Êý                    
;----------------------------------------------------------------------
        MOVL      XAR7,*+XAR2[4]        ; [CPU_] |253| 
        MOVL      XAR4,*+XAR2[2]        ; [CPU_] |253| 
        MOVL      ACC,*+XAR2[6]         ; [CPU_] |253| 
$C$DW$47	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$47, DW_AT_low_pc(0x00)
	.dwattr $C$DW$47, DW_AT_TI_call
	.dwattr $C$DW$47, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |253| 
        ; call occurs [XAR7] ; [] |253| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 247,column 30,is_stmt,isa 0
        ADDB      XAR2,#12              ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 247,column 11,is_stmt,isa 0
        ADDB      XAR3,#1               ; [CPU_] |247| 
        MOV       AL,*-SP[2]            ; [CPU_] |247| 
        CMP       AL,AR3                ; [CPU_] |247| 
        B         $C$L32,GEQ            ; [CPU_] |247| 
        ; branchcc occurs ; [] |247| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/timer.c",line 256,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$48	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$48, DW_AT_low_pc(0x00)
	.dwattr $C$DW$48, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$34, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/timer.c")
	.dwattr $C$DW$34, DW_AT_TI_end_line(0x100)
	.dwattr $C$DW$34, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$34

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_setTimer
	.global	_getTimer

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$96	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x01)
$C$DW$49	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$49, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$49, DW_AT_const_value(0x00)

$C$DW$50	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$50, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$50, DW_AT_const_value(0x01)

$C$DW$51	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$51, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$51, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$96

$C$DW$T$97	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$97, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$97, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$T$97, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$52, DW_AT_name("cob_id")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$53	.dwtag  DW_TAG_member
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$53, DW_AT_name("rtr")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$53, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$53, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$54	.dwtag  DW_TAG_member
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$54, DW_AT_name("len")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$54, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$54, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$55	.dwtag  DW_TAG_member
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$55, DW_AT_name("data")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$55, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$55, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("Message")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$56	.dwtag  DW_TAG_member
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$56, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$56, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$56, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$57	.dwtag  DW_TAG_member
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$57, DW_AT_name("csSDO")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$57, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$57, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$58	.dwtag  DW_TAG_member
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$58, DW_AT_name("csEmergency")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$58, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$58, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$59	.dwtag  DW_TAG_member
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$59, DW_AT_name("csSYNC")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$59, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$59, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$60, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$61	.dwtag  DW_TAG_member
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$61, DW_AT_name("csPDO")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$61, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$61, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$62, DW_AT_name("csLSS")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$63	.dwtag  DW_TAG_member
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$63, DW_AT_name("errCode")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$63, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$63, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$64	.dwtag  DW_TAG_member
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$64, DW_AT_name("errRegMask")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$64, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$64, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$65	.dwtag  DW_TAG_member
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$65, DW_AT_name("active")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$65, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$65, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("s_errors")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$86	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x18)
$C$DW$66	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$66, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$86

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$34	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$33)

$C$DW$68	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$34

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)

$C$DW$T$93	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$93, DW_AT_name("TimerCallback_t")
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
$C$DW$69	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$33)

	.dwendtag $C$DW$T$51

$C$DW$T$52	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$T$52, DW_AT_address_class(0x20)

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("operational_t")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

$C$DW$T$66	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$66, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$66, DW_AT_language(DW_LANG_C)

$C$DW$T$65	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$65, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$65, DW_AT_language(DW_LANG_C)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)


$C$DW$T$59	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$33)

$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$59

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)

$C$DW$T$98	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$98, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$98, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$98, DW_AT_language(DW_LANG_C)

$C$DW$T$61	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$61, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$61, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$64, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)

$C$DW$T$67	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$67, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)


$C$DW$T$68	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$33)

$C$DW$73	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$6)

$C$DW$74	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$49)

	.dwendtag $C$DW$T$68

$C$DW$T$69	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$69, DW_AT_address_class(0x20)

$C$DW$T$70	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$70, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$70, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$70, DW_AT_language(DW_LANG_C)


$C$DW$T$80	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)
$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$33)

$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$11)

$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$80

$C$DW$T$81	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$81, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$T$81, DW_AT_address_class(0x20)

$C$DW$T$82	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$82, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$T$82, DW_AT_language(DW_LANG_C)


$C$DW$T$87	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$87, DW_AT_language(DW_LANG_C)
$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$33)

$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$6)

$C$DW$80	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$11)

$C$DW$81	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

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


$C$DW$T$19	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x08)
$C$DW$82	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$82, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

$C$DW$83	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$6)

$C$DW$T$41	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$83)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x80)
$C$DW$84	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$84, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$63


$C$DW$T$95	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x200)
$C$DW$85	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$85, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$95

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

$C$DW$T$31	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$31, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$71	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$71, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)

$C$DW$86	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$11)

$C$DW$T$39	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$86)

$C$DW$T$40	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$T$40, DW_AT_address_class(0x20)

$C$DW$T$58	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$58, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)


$C$DW$T$43	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)
$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$6)

$C$DW$88	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$43

$C$DW$T$44	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$T$44, DW_AT_address_class(0x20)

$C$DW$T$45	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$45, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)

$C$DW$T$57	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$57, DW_AT_address_class(0x20)


$C$DW$T$72	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)
$C$DW$89	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$33)

$C$DW$90	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$28)

$C$DW$91	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$72

$C$DW$T$73	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$T$73, DW_AT_address_class(0x20)

$C$DW$T$74	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$74, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$T$74, DW_AT_language(DW_LANG_C)

$C$DW$T$75	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$T$75, DW_AT_address_class(0x20)

$C$DW$T$76	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$T$76, DW_AT_address_class(0x20)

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


$C$DW$T$83	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$83, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$92	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$92, DW_AT_name("Error_free")
	.dwattr $C$DW$92, DW_AT_const_value(0x00)

$C$DW$93	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$93, DW_AT_name("Error_occurred")
	.dwattr $C$DW$93, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$83

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)


$C$DW$T$48	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$48, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$94	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$94, DW_AT_name("Initialisation")
	.dwattr $C$DW$94, DW_AT_const_value(0x00)

$C$DW$95	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$95, DW_AT_name("Disconnected")
	.dwattr $C$DW$95, DW_AT_const_value(0x01)

$C$DW$96	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$96, DW_AT_name("Connecting")
	.dwattr $C$DW$96, DW_AT_const_value(0x02)

$C$DW$97	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$97, DW_AT_name("Preparing")
	.dwattr $C$DW$97, DW_AT_const_value(0x02)

$C$DW$98	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$98, DW_AT_name("Stopped")
	.dwattr $C$DW$98, DW_AT_const_value(0x04)

$C$DW$99	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$99, DW_AT_name("Operational")
	.dwattr $C$DW$99, DW_AT_const_value(0x05)

$C$DW$100	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$100, DW_AT_name("Pre_operational")
	.dwattr $C$DW$100, DW_AT_const_value(0x7f)

$C$DW$101	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$101, DW_AT_name("Unknown_state")
	.dwattr $C$DW$101, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$62	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x80)
$C$DW$102	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$102, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$62


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x06)
$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$103, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$104, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$105, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$106, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$107, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$108, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("quick_index")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

$C$DW$109	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$36)

$C$DW$T$37	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$109)

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x1756)
$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$110, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$111, DW_AT_name("objdict")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$112, DW_AT_name("PDO_status")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$113, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$114, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$115, DW_AT_name("sendTimer")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$116, DW_AT_name("firstIndex")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$117, DW_AT_name("lastIndex")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$118, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$119, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$120, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$121, DW_AT_name("transfers")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$122, DW_AT_name("nodeState")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$123, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$124, DW_AT_name("initialisation")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$125, DW_AT_name("preOperational")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$126, DW_AT_name("operational")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$127, DW_AT_name("stopped")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$128, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$129, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$130, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$131, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$132, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$133, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$134, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$135, DW_AT_name("heartbeatError")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$136, DW_AT_name("NMTable")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$137, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$138, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$139, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$140, DW_AT_name("nodeguardError")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$141, DW_AT_name("GuardTime")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$142, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$143, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$144	.dwtag  DW_TAG_member
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$144, DW_AT_name("syncTimer")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$144, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$144, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$145, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$146, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$147, DW_AT_name("post_sync")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$148, DW_AT_name("post_TPDO")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$149, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$150, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$151, DW_AT_name("toggle")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$152, DW_AT_name("canHandle")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$153, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$154, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$155, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$156, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$157, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$158, DW_AT_name("dcf_status")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$159, DW_AT_name("dcf_size")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$160, DW_AT_name("dcf_data")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$161, DW_AT_name("error_state")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$162, DW_AT_name("error_history_size")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$163, DW_AT_name("error_number")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$164, DW_AT_name("error_first_element")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$165, DW_AT_name("error_register")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$166, DW_AT_name("error_cobid")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$167, DW_AT_name("error_data")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$168, DW_AT_name("post_emcy")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90

$C$DW$T$32	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$32, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$32, DW_AT_language(DW_LANG_C)

$C$DW$T$33	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$T$33, DW_AT_address_class(0x20)


$C$DW$T$92	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$92, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x0e)
$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$169, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$170, DW_AT_name("event_timer")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$171, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$172, DW_AT_name("last_message")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)

$C$DW$T$30	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$30, DW_AT_address_class(0x20)


$C$DW$T$94	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$94, DW_AT_name("struct_s_timer_entry")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x0c)
$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$173, DW_AT_name("state")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$174, DW_AT_name("d")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$175, DW_AT_name("callback")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_callback")
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$176, DW_AT_name("id")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_id")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$177, DW_AT_name("val")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$178, DW_AT_name("interval")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_interval")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94

$C$DW$T$114	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$114, DW_AT_name("s_timer_entry")
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)


$C$DW$T$115	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$115, DW_AT_byte_size(0xc0)
$C$DW$179	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$179, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$115

$C$DW$T$116	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$T$116, DW_AT_address_class(0x20)


$C$DW$T$99	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$99, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x222)
$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$180, DW_AT_name("CliServNbr")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$181, DW_AT_name("whoami")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$182, DW_AT_name("state")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$183, DW_AT_name("toggle")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$184, DW_AT_name("abortCode")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$185, DW_AT_name("index")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$186, DW_AT_name("subIndex")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$187, DW_AT_name("count")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$188, DW_AT_name("offset")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$189, DW_AT_name("data")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$190, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$191, DW_AT_name("blksize")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$192, DW_AT_name("ackseq")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$193, DW_AT_name("objsize")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$194, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$195, DW_AT_name("seqno")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$196, DW_AT_name("endfield")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$197, DW_AT_name("rxstep")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$198, DW_AT_name("tmpData")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$199, DW_AT_name("dataType")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$200, DW_AT_name("timer")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$201, DW_AT_name("Callback")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1554)
$C$DW$202	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$202, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$47


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x04)
$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$203, DW_AT_name("pSubindex")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$204, DW_AT_name("bSubCount")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$205, DW_AT_name("index")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("indextable")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)

$C$DW$206	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$26)

$C$DW$T$27	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$206)

$C$DW$T$28	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$28, DW_AT_address_class(0x20)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$207	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$11)

$C$DW$208	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$57)

$C$DW$209	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$76)

	.dwendtag $C$DW$T$77

$C$DW$T$78	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$T$78, DW_AT_address_class(0x20)

$C$DW$T$79	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$79, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$79, DW_AT_language(DW_LANG_C)


$C$DW$T$103	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$103, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x06)
$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$210, DW_AT_name("bAccessType")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$211, DW_AT_name("bDataType")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$212, DW_AT_name("size")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$213, DW_AT_name("pObject")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103

$C$DW$T$100	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$100, DW_AT_name("subindex")
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$T$100, DW_AT_language(DW_LANG_C)

$C$DW$T$101	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$101, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$101, DW_AT_address_class(0x20)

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

$C$DW$214	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$214, DW_AT_name("AL")
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg0]

$C$DW$215	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$215, DW_AT_name("AH")
	.dwattr $C$DW$215, DW_AT_location[DW_OP_reg1]

$C$DW$216	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$216, DW_AT_name("PL")
	.dwattr $C$DW$216, DW_AT_location[DW_OP_reg2]

$C$DW$217	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$217, DW_AT_name("PH")
	.dwattr $C$DW$217, DW_AT_location[DW_OP_reg3]

$C$DW$218	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$218, DW_AT_name("SP")
	.dwattr $C$DW$218, DW_AT_location[DW_OP_reg20]

$C$DW$219	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$219, DW_AT_name("XT")
	.dwattr $C$DW$219, DW_AT_location[DW_OP_reg21]

$C$DW$220	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$220, DW_AT_name("T")
	.dwattr $C$DW$220, DW_AT_location[DW_OP_reg22]

$C$DW$221	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$221, DW_AT_name("ST0")
	.dwattr $C$DW$221, DW_AT_location[DW_OP_reg23]

$C$DW$222	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$222, DW_AT_name("ST1")
	.dwattr $C$DW$222, DW_AT_location[DW_OP_reg24]

$C$DW$223	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$223, DW_AT_name("PC")
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg25]

$C$DW$224	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$224, DW_AT_name("RPC")
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg26]

$C$DW$225	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$225, DW_AT_name("FP")
	.dwattr $C$DW$225, DW_AT_location[DW_OP_reg28]

$C$DW$226	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$226, DW_AT_name("DP")
	.dwattr $C$DW$226, DW_AT_location[DW_OP_reg29]

$C$DW$227	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$227, DW_AT_name("SXM")
	.dwattr $C$DW$227, DW_AT_location[DW_OP_reg30]

$C$DW$228	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$228, DW_AT_name("PM")
	.dwattr $C$DW$228, DW_AT_location[DW_OP_reg31]

$C$DW$229	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$229, DW_AT_name("OVM")
	.dwattr $C$DW$229, DW_AT_location[DW_OP_regx 0x20]

$C$DW$230	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$230, DW_AT_name("PAGE0")
	.dwattr $C$DW$230, DW_AT_location[DW_OP_regx 0x21]

$C$DW$231	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$231, DW_AT_name("AMODE")
	.dwattr $C$DW$231, DW_AT_location[DW_OP_regx 0x22]

$C$DW$232	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$232, DW_AT_name("INTM")
	.dwattr $C$DW$232, DW_AT_location[DW_OP_regx 0x23]

$C$DW$233	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$233, DW_AT_name("IFR")
	.dwattr $C$DW$233, DW_AT_location[DW_OP_regx 0x24]

$C$DW$234	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$234, DW_AT_name("IER")
	.dwattr $C$DW$234, DW_AT_location[DW_OP_regx 0x25]

$C$DW$235	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$235, DW_AT_name("V")
	.dwattr $C$DW$235, DW_AT_location[DW_OP_regx 0x26]

$C$DW$236	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$236, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$236, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$237	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$237, DW_AT_name("VOL")
	.dwattr $C$DW$237, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$238	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$238, DW_AT_name("AR0")
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg4]

$C$DW$239	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$239, DW_AT_name("XAR0")
	.dwattr $C$DW$239, DW_AT_location[DW_OP_reg5]

$C$DW$240	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$240, DW_AT_name("AR1")
	.dwattr $C$DW$240, DW_AT_location[DW_OP_reg6]

$C$DW$241	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$241, DW_AT_name("XAR1")
	.dwattr $C$DW$241, DW_AT_location[DW_OP_reg7]

$C$DW$242	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$242, DW_AT_name("AR2")
	.dwattr $C$DW$242, DW_AT_location[DW_OP_reg8]

$C$DW$243	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$243, DW_AT_name("XAR2")
	.dwattr $C$DW$243, DW_AT_location[DW_OP_reg9]

$C$DW$244	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$244, DW_AT_name("AR3")
	.dwattr $C$DW$244, DW_AT_location[DW_OP_reg10]

$C$DW$245	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$245, DW_AT_name("XAR3")
	.dwattr $C$DW$245, DW_AT_location[DW_OP_reg11]

$C$DW$246	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$246, DW_AT_name("AR4")
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg12]

$C$DW$247	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$247, DW_AT_name("XAR4")
	.dwattr $C$DW$247, DW_AT_location[DW_OP_reg13]

$C$DW$248	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$248, DW_AT_name("AR5")
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg14]

$C$DW$249	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$249, DW_AT_name("XAR5")
	.dwattr $C$DW$249, DW_AT_location[DW_OP_reg15]

$C$DW$250	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$250, DW_AT_name("AR6")
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg16]

$C$DW$251	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$251, DW_AT_name("XAR6")
	.dwattr $C$DW$251, DW_AT_location[DW_OP_reg17]

$C$DW$252	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$252, DW_AT_name("AR7")
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg18]

$C$DW$253	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$253, DW_AT_name("XAR7")
	.dwattr $C$DW$253, DW_AT_location[DW_OP_reg19]

$C$DW$254	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$254, DW_AT_name("R0HL")
	.dwattr $C$DW$254, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$255	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$255, DW_AT_name("R0H")
	.dwattr $C$DW$255, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$256	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$256, DW_AT_name("R1HL")
	.dwattr $C$DW$256, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$257	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$257, DW_AT_name("R1H")
	.dwattr $C$DW$257, DW_AT_location[DW_OP_regx 0x30]

$C$DW$258	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$258, DW_AT_name("R2HL")
	.dwattr $C$DW$258, DW_AT_location[DW_OP_regx 0x33]

$C$DW$259	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$259, DW_AT_name("R2H")
	.dwattr $C$DW$259, DW_AT_location[DW_OP_regx 0x34]

$C$DW$260	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$260, DW_AT_name("R3HL")
	.dwattr $C$DW$260, DW_AT_location[DW_OP_regx 0x37]

$C$DW$261	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$261, DW_AT_name("R3H")
	.dwattr $C$DW$261, DW_AT_location[DW_OP_regx 0x38]

$C$DW$262	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$262, DW_AT_name("R4HL")
	.dwattr $C$DW$262, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$263	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$263, DW_AT_name("R4H")
	.dwattr $C$DW$263, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$264	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$264, DW_AT_name("R5HL")
	.dwattr $C$DW$264, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$265	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$265, DW_AT_name("R5H")
	.dwattr $C$DW$265, DW_AT_location[DW_OP_regx 0x40]

$C$DW$266	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$266, DW_AT_name("R6HL")
	.dwattr $C$DW$266, DW_AT_location[DW_OP_regx 0x43]

$C$DW$267	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$267, DW_AT_name("R6H")
	.dwattr $C$DW$267, DW_AT_location[DW_OP_regx 0x44]

$C$DW$268	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$268, DW_AT_name("R7HL")
	.dwattr $C$DW$268, DW_AT_location[DW_OP_regx 0x47]

$C$DW$269	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$269, DW_AT_name("R7H")
	.dwattr $C$DW$269, DW_AT_location[DW_OP_regx 0x48]

$C$DW$270	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$270, DW_AT_name("RBL")
	.dwattr $C$DW$270, DW_AT_location[DW_OP_regx 0x49]

$C$DW$271	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$271, DW_AT_name("RB")
	.dwattr $C$DW$271, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$272	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$272, DW_AT_name("STFL")
	.dwattr $C$DW$272, DW_AT_location[DW_OP_regx 0x27]

$C$DW$273	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$273, DW_AT_name("STF")
	.dwattr $C$DW$273, DW_AT_location[DW_OP_regx 0x28]

$C$DW$274	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$274, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$274, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

