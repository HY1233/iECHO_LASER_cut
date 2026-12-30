;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ssprintf")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$25)

$C$DW$3	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("printf")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$25)

	.dwendtag $C$DW$4


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$20)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("ScibSendDataInInterrupt")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$25)

	.dwendtag $C$DW$8


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
	.dwendtag $C$DW$10

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/uCOS_Display.if F:/iECHO_LASER_cut/realease/uCOS_Display.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\318202 
	.sect	".text"
	.clink
	.global	_Get_OSErrorStr

$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("Get_OSErrorStr")
	.dwattr $C$DW$11, DW_AT_low_pc(_Get_OSErrorStr)
	.dwattr $C$DW$11, DW_AT_high_pc(0x00)
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_Get_OSErrorStr")
	.dwattr $C$DW$11, DW_AT_external
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$11, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$11, DW_AT_TI_begin_line(0x1a)
	.dwattr $C$DW$11, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$11, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 27,column 1,is_stmt,address _Get_OSErrorStr,isa 0

	.dwfde $C$DW$CIE, _Get_OSErrorStr
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_name("errno")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_errno")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$12, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
;  26 | const char* Get_OSErrorStr(int errno)   // È¡ errno ¶ÔÓ¦ÂëµÄ ×Ö·û´®    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Get_OSErrorStr               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Get_OSErrorStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 28,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  28 | switch(errno)                                                          
;----------------------------------------------------------------------
        CMPB      AL,#50                ; [CPU_] |28| 
        B         $C$L2,GT              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#50                ; [CPU_] |28| 
        B         $C$L11,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#31                ; [CPU_] |28| 
        B         $C$L1,GT              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#31                ; [CPU_] |28| 
        B         $C$L7,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#10                ; [CPU_] |28| 
        B         $C$L4,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#20                ; [CPU_] |28| 
        B         $C$L5,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#30                ; [CPU_] |28| 
        B         $C$L6,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        B         $C$L19,UNC            ; [CPU_] |28| 
        ; branch occurs ; [] |28| 
$C$L1:    
        CMPB      AL,#40                ; [CPU_] |28| 
        B         $C$L8,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#41                ; [CPU_] |28| 
        B         $C$L9,EQ              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#42                ; [CPU_] |28| 
        B         $C$L10,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        B         $C$L19,UNC            ; [CPU_] |28| 
        ; branch occurs ; [] |28| 
$C$L2:    
        CMPB      AL,#112               ; [CPU_] |28| 
        B         $C$L3,GT              ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#112               ; [CPU_] |28| 
        B         $C$L15,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#51                ; [CPU_] |28| 
        B         $C$L12,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#110               ; [CPU_] |28| 
        B         $C$L13,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#111               ; [CPU_] |28| 
        B         $C$L14,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        B         $C$L19,UNC            ; [CPU_] |28| 
        ; branch occurs ; [] |28| 
$C$L3:    
        CMPB      AL,#113               ; [CPU_] |28| 
        B         $C$L16,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#114               ; [CPU_] |28| 
        B         $C$L17,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        CMPB      AL,#115               ; [CPU_] |28| 
        B         $C$L18,EQ             ; [CPU_] |28| 
        ; branchcc occurs ; [] |28| 
        B         $C$L19,UNC            ; [CPU_] |28| 
        ; branch occurs ; [] |28| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 52,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  52 | case OS_ERR_TIMEOUT                : return "OS_ERR_TIMEOUT        " ; 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |52| 
        B         $C$L20,UNC            ; [CPU_] |52| 
        ; branch occurs ; [] |52| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 53,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  53 | case OS_ERR_MBOX_FULL              : return "OS_ERR_MBOX_FULL        "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |53| 
        B         $C$L20,UNC            ; [CPU_] |53| 
        ; branch occurs ; [] |53| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 55,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  55 | case OS_ERR_Q_FULL                 : return "OS_ERR_Q_FULL           "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |55| 
        B         $C$L20,UNC            ; [CPU_] |55| 
        ; branch occurs ; [] |55| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 56,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  56 | case OS_ERR_Q_EMPTY                : return "OS_ERR_Q_EMPTY          "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |56| 
        B         $C$L20,UNC            ; [CPU_] |56| 
        ; branch occurs ; [] |56| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 58,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  58 | case OS_ERR_PRIO_EXIST             : return "OS_ERR_PRIO_EXIST       "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |58| 
        B         $C$L20,UNC            ; [CPU_] |58| 
        ; branch occurs ; [] |58| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 59,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | case OS_ERR_PRIO                   : return "OS_ERR_PRIO             "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL6         ; [CPU_U] |59| 
        B         $C$L20,UNC            ; [CPU_] |59| 
        ; branch occurs ; [] |59| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 60,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | case OS_ERR_PRIO_INVALID           : return "OS_ERR_PRIO_INVALID     "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL7         ; [CPU_U] |60| 
        B         $C$L20,UNC            ; [CPU_] |60| 
        ; branch occurs ; [] |60| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 62,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  62 | case OS_ERR_SCHED_LOCKED           : return "OS_ERR_SCHED_LOCKED     "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL8         ; [CPU_U] |62| 
        B         $C$L20,UNC            ; [CPU_] |62| 
        ; branch occurs ; [] |62| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 63,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | case OS_ERR_SEM_OVF                : return "OS_ERR_SEM_OVF          "
;     | ;                                                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |63| 
        B         $C$L20,UNC            ; [CPU_] |63| 
        ; branch occurs ; [] |63| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 100,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 100 | case OS_ERR_FLAG_INVALID_PGRP      : return "OS_ERR_FLAG_INVALID_PGRP "
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |100| 
        B         $C$L20,UNC            ; [CPU_] |100| 
        ; branch occurs ; [] |100| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 101,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | case OS_ERR_FLAG_WAIT_TYPE         : return "OS_ERR_FLAG_WAIT_TYPE    "
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL11        ; [CPU_U] |101| 
        B         $C$L20,UNC            ; [CPU_] |101| 
        ; branch occurs ; [] |101| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 102,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 102 | case OS_ERR_FLAG_NOT_RDY           : return "OS_ERR_FLAG_NOT_RDY      "
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL12        ; [CPU_U] |102| 
        B         $C$L20,UNC            ; [CPU_] |102| 
        ; branch occurs ; [] |102| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 103,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 103 | case OS_ERR_FLAG_INVALID_OPT       : return "OS_ERR_FLAG_INVALID_OPT  "
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |103| 
        B         $C$L20,UNC            ; [CPU_] |103| 
        ; branch occurs ; [] |103| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 104,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 104 | case OS_ERR_FLAG_GRP_DEPLETED      : return "OS_ERR_FLAG_GRP_DEPLETED "
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL14        ; [CPU_U] |104| 
        B         $C$L20,UNC            ; [CPU_] |104| 
        ; branch occurs ; [] |104| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 105,column 40,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | case OS_ERR_FLAG_NAME_TOO_LONG     : return "OS_ERR_FLAG_NAME_TOO_LONG"
;     |  ;                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL15        ; [CPU_U] |105| 
        B         $C$L20,UNC            ; [CPU_] |105| 
        ; branch occurs ; [] |105| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 131,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 131 | default: return "OS_ERR_UN_KNOWN ";                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL16        ; [CPU_U] |131| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 133,column 1,is_stmt,isa 0
$C$DW$13	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$13, DW_AT_low_pc(0x00)
	.dwattr $C$DW$13, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$11, DW_AT_TI_end_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$11, DW_AT_TI_end_line(0x85)
	.dwattr $C$DW$11, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$11

	.sect	".text"
	.clink
	.global	_OS_Err_Display

$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("OS_Err_Display")
	.dwattr $C$DW$14, DW_AT_low_pc(_OS_Err_Display)
	.dwattr $C$DW$14, DW_AT_high_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_OS_Err_Display")
	.dwattr $C$DW$14, DW_AT_external
	.dwattr $C$DW$14, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$14, DW_AT_TI_begin_line(0x87)
	.dwattr $C$DW$14, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$14, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 136,column 1,is_stmt,address _OS_Err_Display,isa 0

	.dwfde $C$DW$CIE, _OS_Err_Display
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_name("os_err")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$15, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 135 | void OS_Err_Display(int os_err)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OS_Err_Display               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_OS_Err_Display:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 137,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 137 | const char *pStr = Get_OSErrorStr(os_err);                             
;----------------------------------------------------------------------
$C$DW$16	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$16, DW_AT_low_pc(0x00)
	.dwattr $C$DW$16, DW_AT_name("_Get_OSErrorStr")
	.dwattr $C$DW$16, DW_AT_TI_call

        LCR       #_Get_OSErrorStr      ; [CPU_] |137| 
        ; call occurs [#_Get_OSErrorStr] ; [] |137| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 138 | printf(pStr);                                                          
;----------------------------------------------------------------------
$C$DW$17	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$17, DW_AT_low_pc(0x00)
	.dwattr $C$DW$17, DW_AT_name("_printf")
	.dwattr $C$DW$17, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |138| 
        ; call occurs [#_printf] ; [] |138| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 139,column 1,is_stmt,isa 0
$C$DW$18	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$18, DW_AT_low_pc(0x00)
	.dwattr $C$DW$18, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$14, DW_AT_TI_end_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$14, DW_AT_TI_end_line(0x8b)
	.dwattr $C$DW$14, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$14

	.sect	".text"
	.clink
	.global	_OSprintf

$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("OSprintf")
	.dwattr $C$DW$19, DW_AT_low_pc(_OSprintf)
	.dwattr $C$DW$19, DW_AT_high_pc(0x00)
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_OSprintf")
	.dwattr $C$DW$19, DW_AT_external
	.dwattr $C$DW$19, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$19, DW_AT_TI_begin_line(0x8d)
	.dwattr $C$DW$19, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$19, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 142,column 1,is_stmt,address _OSprintf,isa 0

	.dwfde $C$DW$CIE, _OSprintf
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_name("str")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$20, DW_AT_location[DW_OP_reg12]

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_name("os_err")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$21, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 141 | void OSprintf(const char *str,int os_err  )     // Âë×Ö·û´®            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _OSprintf                     FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_OSprintf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR6   assigned to _str
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("str")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$22, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _pStr
$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("pStr")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$23, DW_AT_location[DW_OP_reg12]

        MOVL      XAR6,XAR4             ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 143,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 143 | const char *pStr = Get_OSErrorStr(os_err);                             
;----------------------------------------------------------------------
$C$DW$24	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$24, DW_AT_low_pc(0x00)
	.dwattr $C$DW$24, DW_AT_name("_Get_OSErrorStr")
	.dwattr $C$DW$24, DW_AT_TI_call

        LCR       #_Get_OSErrorStr      ; [CPU_] |143| 
        ; call occurs [#_Get_OSErrorStr] ; [] |143| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 144 | ESTOP0;                                                                
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 145,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 145 | ssprintf("%s%s",str,pStr);                                             
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL17        ; [CPU_U] |145| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |145| 
        SPM       #0                    ; [CPU_] 
        MOVL      *-SP[4],XAR6          ; [CPU_] |145| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |145| 
$C$DW$25	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$25, DW_AT_low_pc(0x00)
	.dwattr $C$DW$25, DW_AT_name("_ssprintf")
	.dwattr $C$DW$25, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |145| 
        ; call occurs [#_ssprintf] ; [] |145| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 146,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$26	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$26, DW_AT_low_pc(0x00)
	.dwattr $C$DW$26, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$19, DW_AT_TI_end_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$19, DW_AT_TI_end_line(0x92)
	.dwattr $C$DW$19, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$19

	.sect	".text"
	.clink
	.global	_ErrorMessage

$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("ErrorMessage")
	.dwattr $C$DW$27, DW_AT_low_pc(_ErrorMessage)
	.dwattr $C$DW$27, DW_AT_high_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_ErrorMessage")
	.dwattr $C$DW$27, DW_AT_external
	.dwattr $C$DW$27, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$27, DW_AT_TI_begin_line(0x94)
	.dwattr $C$DW$27, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$27, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 149,column 1,is_stmt,address _ErrorMessage,isa 0

	.dwfde $C$DW$CIE, _ErrorMessage
$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_name("str")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$28, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 148 | void ErrorMessage(const char *str)      //ÖÐ¶ÏÖÐÊ¹ÓÃ, ½öÏÞÄÚ´æÒç³öÊ±Ê¹Ó
;     | Ã, ½ûÖ¹ÆäËüº¯Êýµ÷ÓÃ,  Ê¹ÓÃ, ÎÞÍêÕûÐÔ ÏÞÖ¹, ÏÔÊ¾³ö´í , ×î¶à 25 ×Ö·û     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ErrorMessage                 FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_ErrorMessage:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _str
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("str")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$29, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _cpu_sr
$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("cpu_sr")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 150 | //      int i=0;                                                       
; 151 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$31, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |152| 
        ; call occurs [#_CPU_SR_Save] ; [] |152| 
        MOVZ      AR1,AL                ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | ScibSendDataInInterrupt(str);                                          
;----------------------------------------------------------------------
        MOVL      XAR4,XAR2             ; [CPU_] |153| 
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$32, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |153| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |154| 
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$33, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |154| 
        ; call occurs [#_CPU_SR_Restore] ; [] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/uCOS_Display.c",line 155,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$34	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$34, DW_AT_low_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$27, DW_AT_TI_end_file("F:/iECHO_LASER_cut/uCOS_Display.c")
	.dwattr $C$DW$27, DW_AT_TI_end_line(0x9b)
	.dwattr $C$DW$27, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$27

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	"OS_ERR_TIMEOUT        ",0
	.align	2
$C$FSL2:	.string	"OS_ERR_MBOX_FULL        ",0
	.align	2
$C$FSL3:	.string	"OS_ERR_Q_FULL           ",0
	.align	2
$C$FSL4:	.string	"OS_ERR_Q_EMPTY          ",0
	.align	2
$C$FSL5:	.string	"OS_ERR_PRIO_EXIST       ",0
	.align	2
$C$FSL6:	.string	"OS_ERR_PRIO             ",0
	.align	2
$C$FSL7:	.string	"OS_ERR_PRIO_INVALID     ",0
	.align	2
$C$FSL8:	.string	"OS_ERR_SCHED_LOCKED     ",0
	.align	2
$C$FSL9:	.string	"OS_ERR_SEM_OVF          ",0
	.align	2
$C$FSL10:	.string	"OS_ERR_FLAG_INVALID_PGRP ",0
	.align	2
$C$FSL11:	.string	"OS_ERR_FLAG_WAIT_TYPE    ",0
	.align	2
$C$FSL12:	.string	"OS_ERR_FLAG_NOT_RDY      ",0
	.align	2
$C$FSL13:	.string	"OS_ERR_FLAG_INVALID_OPT  ",0
	.align	2
$C$FSL14:	.string	"OS_ERR_FLAG_GRP_DEPLETED ",0
	.align	2
$C$FSL15:	.string	"OS_ERR_FLAG_NAME_TOO_LONG",0
	.align	2
$C$FSL16:	.string	"OS_ERR_UN_KNOWN ",0
	.align	2
$C$FSL17:	.string	"%s%s",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ssprintf
	.global	_printf
	.global	_CPU_SR_Restore
	.global	_ScibSendDataInInterrupt
	.global	_CPU_SR_Save

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************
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

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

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

$C$DW$35	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$5)

$C$DW$T$24	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$35)

$C$DW$T$25	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_address_class(0x20)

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

$C$DW$36	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$36, DW_AT_name("AL")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_reg0]

$C$DW$37	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$37, DW_AT_name("AH")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_reg1]

$C$DW$38	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$38, DW_AT_name("PL")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_reg2]

$C$DW$39	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$39, DW_AT_name("PH")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_reg3]

$C$DW$40	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$40, DW_AT_name("SP")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_reg20]

$C$DW$41	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$41, DW_AT_name("XT")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_reg21]

$C$DW$42	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$42, DW_AT_name("T")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_reg22]

$C$DW$43	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$43, DW_AT_name("ST0")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_reg23]

$C$DW$44	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$44, DW_AT_name("ST1")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_reg24]

$C$DW$45	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$45, DW_AT_name("PC")
	.dwattr $C$DW$45, DW_AT_location[DW_OP_reg25]

$C$DW$46	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$46, DW_AT_name("RPC")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg26]

$C$DW$47	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$47, DW_AT_name("FP")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_reg28]

$C$DW$48	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$48, DW_AT_name("DP")
	.dwattr $C$DW$48, DW_AT_location[DW_OP_reg29]

$C$DW$49	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$49, DW_AT_name("SXM")
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg30]

$C$DW$50	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$50, DW_AT_name("PM")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg31]

$C$DW$51	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$51, DW_AT_name("OVM")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_regx 0x20]

$C$DW$52	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$52, DW_AT_name("PAGE0")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_regx 0x21]

$C$DW$53	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$53, DW_AT_name("AMODE")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_regx 0x22]

$C$DW$54	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$54, DW_AT_name("INTM")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_regx 0x23]

$C$DW$55	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$55, DW_AT_name("IFR")
	.dwattr $C$DW$55, DW_AT_location[DW_OP_regx 0x24]

$C$DW$56	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$56, DW_AT_name("IER")
	.dwattr $C$DW$56, DW_AT_location[DW_OP_regx 0x25]

$C$DW$57	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$57, DW_AT_name("V")
	.dwattr $C$DW$57, DW_AT_location[DW_OP_regx 0x26]

$C$DW$58	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$58, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$58, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$59	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$59, DW_AT_name("VOL")
	.dwattr $C$DW$59, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$60	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$60, DW_AT_name("AR0")
	.dwattr $C$DW$60, DW_AT_location[DW_OP_reg4]

$C$DW$61	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$61, DW_AT_name("XAR0")
	.dwattr $C$DW$61, DW_AT_location[DW_OP_reg5]

$C$DW$62	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$62, DW_AT_name("AR1")
	.dwattr $C$DW$62, DW_AT_location[DW_OP_reg6]

$C$DW$63	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$63, DW_AT_name("XAR1")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_reg7]

$C$DW$64	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$64, DW_AT_name("AR2")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_reg8]

$C$DW$65	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$65, DW_AT_name("XAR2")
	.dwattr $C$DW$65, DW_AT_location[DW_OP_reg9]

$C$DW$66	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$66, DW_AT_name("AR3")
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg10]

$C$DW$67	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$67, DW_AT_name("XAR3")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg11]

$C$DW$68	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$68, DW_AT_name("AR4")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg12]

$C$DW$69	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$69, DW_AT_name("XAR4")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg13]

$C$DW$70	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$70, DW_AT_name("AR5")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_reg14]

$C$DW$71	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$71, DW_AT_name("XAR5")
	.dwattr $C$DW$71, DW_AT_location[DW_OP_reg15]

$C$DW$72	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$72, DW_AT_name("AR6")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_reg16]

$C$DW$73	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$73, DW_AT_name("XAR6")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_reg17]

$C$DW$74	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$74, DW_AT_name("AR7")
	.dwattr $C$DW$74, DW_AT_location[DW_OP_reg18]

$C$DW$75	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$75, DW_AT_name("XAR7")
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg19]

$C$DW$76	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$76, DW_AT_name("R0HL")
	.dwattr $C$DW$76, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$77	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$77, DW_AT_name("R0H")
	.dwattr $C$DW$77, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$78	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$78, DW_AT_name("R1HL")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$79	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$79, DW_AT_name("R1H")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_regx 0x30]

$C$DW$80	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$80, DW_AT_name("R2HL")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_regx 0x33]

$C$DW$81	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$81, DW_AT_name("R2H")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_regx 0x34]

$C$DW$82	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$82, DW_AT_name("R3HL")
	.dwattr $C$DW$82, DW_AT_location[DW_OP_regx 0x37]

$C$DW$83	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$83, DW_AT_name("R3H")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_regx 0x38]

$C$DW$84	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$84, DW_AT_name("R4HL")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$85	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$85, DW_AT_name("R4H")
	.dwattr $C$DW$85, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$86	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$86, DW_AT_name("R5HL")
	.dwattr $C$DW$86, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$87	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$87, DW_AT_name("R5H")
	.dwattr $C$DW$87, DW_AT_location[DW_OP_regx 0x40]

$C$DW$88	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$88, DW_AT_name("R6HL")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_regx 0x43]

$C$DW$89	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$89, DW_AT_name("R6H")
	.dwattr $C$DW$89, DW_AT_location[DW_OP_regx 0x44]

$C$DW$90	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$90, DW_AT_name("R7HL")
	.dwattr $C$DW$90, DW_AT_location[DW_OP_regx 0x47]

$C$DW$91	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$91, DW_AT_name("R7H")
	.dwattr $C$DW$91, DW_AT_location[DW_OP_regx 0x48]

$C$DW$92	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$92, DW_AT_name("RBL")
	.dwattr $C$DW$92, DW_AT_location[DW_OP_regx 0x49]

$C$DW$93	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$93, DW_AT_name("RB")
	.dwattr $C$DW$93, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$94	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$94, DW_AT_name("STFL")
	.dwattr $C$DW$94, DW_AT_location[DW_OP_regx 0x27]

$C$DW$95	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$95, DW_AT_name("STF")
	.dwattr $C$DW$95, DW_AT_location[DW_OP_regx 0x28]

$C$DW$96	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$96, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

