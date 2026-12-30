;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:45 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_lastMBError+0,32
	.bits	0,16			; _lastMBError @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_xFuncHandlers+0,32
	.bits	0,32			; _xFuncHandlers._pxHandler @ 0
	.bits	_CmdDataAddr,32		; _xFuncHandlers._pcmdAddr @ 32
$C$IR_1:	.set	4


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ErrorMessage")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ErrorMessage")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$60)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("ssprintf")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$60)

$C$DW$5	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$3


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$55)

	.dwendtag $C$DW$6

_lastMBError:	.usect	".ebss",1,1,0
$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("lastMBError")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_lastMBError")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$8, DW_AT_location[DW_OP_addr _lastMBError]

_ucMBAddress:	.usect	".ebss",1,1,0
$C$DW$9	.dwtag  DW_TAG_variable
	.dwattr $C$DW$9, DW_AT_name("ucMBAddress")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ucMBAddress")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$9, DW_AT_location[DW_OP_addr _ucMBAddress]


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("eMBRTUReceive")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_eMBRTUReceive")
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$29)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$41)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$10


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("eMBRTUInit")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_eMBRTUInit")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$27)

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$27)

$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$36)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$38)

	.dwendtag $C$DW$14


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("OSSemPost")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_OSSemPost")
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$68)

	.dwendtag $C$DW$19


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
	.dwendtag $C$DW$21


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("Get_OSErrorStr")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_Get_OSErrorStr")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$22

$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("_485RevSem")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("__485RevSem")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external

	.global	_xFuncHandlers
_xFuncHandlers:	.usect	".ebss",4,1,1
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("xFuncHandlers")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_xFuncHandlers")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_addr _xFuncHandlers]
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$25, DW_AT_external

$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("CmdDataAddr")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_CmdDataAddr")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\522842 
	.sect	".text"
	.clink
	.global	_GetLastErr

$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("GetLastErr")
	.dwattr $C$DW$27, DW_AT_low_pc(_GetLastErr)
	.dwattr $C$DW$27, DW_AT_high_pc(0x00)
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_GetLastErr")
	.dwattr $C$DW$27, DW_AT_external
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$27, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$27, DW_AT_TI_begin_line(0x85)
	.dwattr $C$DW$27, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$27, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 134,column 1,is_stmt,address _GetLastErr,isa 0

	.dwfde $C$DW$CIE, _GetLastErr
;----------------------------------------------------------------------
; 133 | eMBErrorCode GetLastErr()                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetLastErr                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetLastErr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | return lastMBError;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_lastMBError      ; [CPU_U] 
        MOV       AL,@_lastMBError      ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 136,column 1,is_stmt,isa 0
$C$DW$28	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$28, DW_AT_low_pc(0x00)
	.dwattr $C$DW$28, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$27, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$27, DW_AT_TI_end_line(0x88)
	.dwattr $C$DW$27, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$27

	.sect	".text"
	.clink
	.global	_ClrLastErr

$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("ClrLastErr")
	.dwattr $C$DW$29, DW_AT_low_pc(_ClrLastErr)
	.dwattr $C$DW$29, DW_AT_high_pc(0x00)
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_ClrLastErr")
	.dwattr $C$DW$29, DW_AT_external
	.dwattr $C$DW$29, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$29, DW_AT_TI_begin_line(0x89)
	.dwattr $C$DW$29, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$29, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 138,column 1,is_stmt,address _ClrLastErr,isa 0

	.dwfde $C$DW$CIE, _ClrLastErr
;----------------------------------------------------------------------
; 137 | void ClrLastErr()                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClrLastErr                   FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ClrLastErr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("cpu_sr")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$30, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 139 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |139| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 140,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 140 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$31	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$31, DW_AT_low_pc(0x00)
	.dwattr $C$DW$31, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$31, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |140| 
        ; call occurs [#_CPU_SR_Save] ; [] |140| 
        MOV       *-SP[1],AL            ; [CPU_] |140| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 141,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 141 | lastMBError = MB_ENOERR; // ±£´æ³ö´íÂë                                 
;----------------------------------------------------------------------
        MOVW      DP,#_lastMBError      ; [CPU_U] 
        MOV       @_lastMBError,#0      ; [CPU_] |141| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 142,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 142 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$32	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$32, DW_AT_low_pc(0x00)
	.dwattr $C$DW$32, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$32, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |142| 
        ; call occurs [#_CPU_SR_Restore] ; [] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 143,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$33	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$33, DW_AT_low_pc(0x00)
	.dwattr $C$DW$33, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$29, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$29, DW_AT_TI_end_line(0x8f)
	.dwattr $C$DW$29, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$29

	.sect	".text"
	.clink
	.global	_xMBFetch4BytesData

$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("xMBFetch4BytesData")
	.dwattr $C$DW$34, DW_AT_low_pc(_xMBFetch4BytesData)
	.dwattr $C$DW$34, DW_AT_high_pc(0x00)
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_xMBFetch4BytesData")
	.dwattr $C$DW$34, DW_AT_external
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$34, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$34, DW_AT_TI_begin_line(0x92)
	.dwattr $C$DW$34, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$34, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 147,column 1,is_stmt,address _xMBFetch4BytesData,isa 0

	.dwfde $C$DW$CIE, _xMBFetch4BytesData
$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_name("pRecData")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_pRecData")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$35, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 146 | eMBErrorCode xMBFetch4BytesData(CmdAddr *pRecData) // È¡ 4 ×Ö½Ú µÄ»Øµ÷º
;     | ¯Êý .  È¡Êý¾Ý                                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBFetch4BytesData           FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_xMBFetch4BytesData:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("pRecData")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_pRecData")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$36, DW_AT_location[DW_OP_breg20 -2]

$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("errorCode")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$37, DW_AT_location[DW_OP_breg20 -3]

$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("RecLen")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_RecLen")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$38, DW_AT_location[DW_OP_breg20 -4]

$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("pstr")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$39, DW_AT_location[DW_OP_breg20 -6]

        MOVL      *-SP[2],XAR4          ; [CPU_] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 148,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | eMBErrorCode errorCode = MB_ENOERR;                                    
; 150 | UCHAR RecLen;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 151,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | UCHAR *pstr = pRecData->RevDataAddr;                                   
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[6]         ; [CPU_] |151| 
        MOVL      *-SP[6],ACC           ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | RecLen = pstr[1];       // È¡Êý¾Ý³¤¶È                                  
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |153| 
        MOV       AL,*+XAR4[1]          ; [CPU_] |153| 
        MOV       *-SP[4],AL            ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | if( RecLen > 4)                                                        
;----------------------------------------------------------------------
        CMPB      AL,#4                 ; [CPU_] |154| 
        B         $C$L1,LOS             ; [CPU_] |154| 
        ; branchcc occurs ; [] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 155,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | errorCode = MB_DATA_TOOLONG ;                                          
; 156 | else // È¡Êý                                                           
;----------------------------------------------------------------------
        MOVB      *-SP[3],#4,UNC        ; [CPU_] |155| 
        B         $C$L3,UNC             ; [CPU_] |155| 
        ; branch occurs ; [] |155| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 158,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | if(RecLen <= 2)                                                        
; 160 |         USHORT val;                                                    
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |158| 
        B         $C$L2,HI              ; [CPU_] |158| 
        ; branchcc occurs ; [] |158| 

$C$DW$40	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$40, DW_AT_low_pc(0x00)
	.dwattr $C$DW$40, DW_AT_high_pc(0x00)
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("val")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$41, DW_AT_location[DW_OP_breg20 -7]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 161,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 161 | val = pstr[2];                                                         
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[2]          ; [CPU_] |161| 
        MOV       *-SP[7],AL            ; [CPU_] |161| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 162,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | val <<= 8;                                                             
;----------------------------------------------------------------------
        MOV       ACC,*-SP[7] << #8     ; [CPU_] |162| 
        MOV       *-SP[7],AL            ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 163,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | val |= pstr[3];                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[3]          ; [CPU_] |163| 
        OR        *-SP[7],AL            ; [CPU_] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 164,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 164 | pRecData->value = val;                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |164| 
        MOVU      ACC,*-SP[7]           ; [CPU_] |164| 
        MOVL      *+XAR4[4],ACC         ; [CPU_] |164| 
	.dwendtag $C$DW$40

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 165,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | else                                                                   
; 168 |         long val;                                                      
; 169 |         //---¸ß 8 Î» ----                                              
;----------------------------------------------------------------------
        B         $C$L3,UNC             ; [CPU_] |165| 
        ; branch occurs ; [] |165| 
$C$L2:    

$C$DW$42	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$42, DW_AT_low_pc(0x00)
	.dwattr $C$DW$42, DW_AT_high_pc(0x00)
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("val")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_breg20 -8]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 170,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | val = pstr[4]; // ¸ß 8 Î»                                              
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR4[4]         ; [CPU_] |170| 
        MOVL      *-SP[8],ACC           ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 171,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 171 | val <<= 8;                                                             
;----------------------------------------------------------------------
        LSL       ACC,8                 ; [CPU_] |171| 
        MOVL      *-SP[8],ACC           ; [CPU_] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 172,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 172 | val |= pstr[5];                                                        
; 173 | //--- µÍ 8 Î»                                                          
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR4[5]         ; [CPU_] |172| 
        OR        *-SP[8],AL            ; [CPU_] |172| 
        OR        *-SP[7],AH            ; [CPU_] |172| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 174,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 174 | val <<= 8;                                                             
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] |174| 
        LSL       ACC,8                 ; [CPU_] |174| 
        MOVL      *-SP[8],ACC           ; [CPU_] |174| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 175,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | val |= pstr[2];                                                        
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR4[2]         ; [CPU_] |175| 
        OR        *-SP[8],AL            ; [CPU_] |175| 
        OR        *-SP[7],AH            ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 176,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 176 | val <<= 8;                                                             
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] |176| 
        LSL       ACC,8                 ; [CPU_] |176| 
        MOVL      *-SP[8],ACC           ; [CPU_] |176| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 177,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 177 | val |= pstr[3];                                                        
;----------------------------------------------------------------------
        MOVU      ACC,*+XAR4[3]         ; [CPU_] |177| 
        OR        *-SP[8],AL            ; [CPU_] |177| 
        OR        *-SP[7],AH            ; [CPU_] |177| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 178,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | pRecData->value = val;                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |178| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |178| 
        MOVL      *+XAR4[4],ACC         ; [CPU_] |178| 
	.dwendtag $C$DW$42

$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 181,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 182,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$44	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$44, DW_AT_low_pc(0x00)
	.dwattr $C$DW$44, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$34, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$34, DW_AT_TI_end_line(0xb6)
	.dwattr $C$DW$34, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$34

	.sect	".text"
	.clink
	.global	_xMBFetchCHARtoINT

$C$DW$45	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$45, DW_AT_name("xMBFetchCHARtoINT")
	.dwattr $C$DW$45, DW_AT_low_pc(_xMBFetchCHARtoINT)
	.dwattr $C$DW$45, DW_AT_high_pc(0x00)
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_xMBFetchCHARtoINT")
	.dwattr $C$DW$45, DW_AT_external
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$45, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$45, DW_AT_TI_begin_line(0xbc)
	.dwattr $C$DW$45, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$45, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 189,column 1,is_stmt,address _xMBFetchCHARtoINT,isa 0

	.dwfde $C$DW$CIE, _xMBFetchCHARtoINT
$C$DW$46	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$46, DW_AT_name("pRecData")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_pRecData")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 188 | eMBErrorCode xMBFetchCHARtoINT(CmdAddr *pRecData) // È¡ 4 ×Ö½Ú µÄ»Øµ÷º¯
;     | Êý .  È¡Êý¾Ý                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBFetchCHARtoINT            FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  0 SOE     *
;***************************************************************

_xMBFetchCHARtoINT:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("pRecData")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_pRecData")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_breg20 -2]

$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("errorCode")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$48, DW_AT_location[DW_OP_breg20 -3]

        MOVL      *-SP[2],XAR4          ; [CPU_] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 190,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | eMBErrorCode errorCode = MB_ENOERR;                                    
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 192,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |192| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 193,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$49	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$49, DW_AT_low_pc(0x00)
	.dwattr $C$DW$49, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$45, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$45, DW_AT_TI_end_line(0xc1)
	.dwattr $C$DW$45, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$45

	.sect	".text"
	.clink
	.global	_xMBRcvData_Save

$C$DW$50	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$50, DW_AT_name("xMBRcvData_Save")
	.dwattr $C$DW$50, DW_AT_low_pc(_xMBRcvData_Save)
	.dwattr $C$DW$50, DW_AT_high_pc(0x00)
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_xMBRcvData_Save")
	.dwattr $C$DW$50, DW_AT_external
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$50, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$50, DW_AT_TI_begin_line(0xe2)
	.dwattr $C$DW$50, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$50, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 227,column 1,is_stmt,address _xMBRcvData_Save,isa 0

	.dwfde $C$DW$CIE, _xMBRcvData_Save
$C$DW$51	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$51, DW_AT_name("pucFrame")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$51, DW_AT_location[DW_OP_reg12]

$C$DW$52	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$52, DW_AT_name("pfun")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_pfun")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$52, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 226 | eMBErrorCode xMBRcvData_Save( UCHAR * pucFrame, xMBFunctionHandler *pfu
;     | n ) // ½ÓÊÕÊý¾Ý´¦Àí                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xMBRcvData_Save              FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_xMBRcvData_Save:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("pucFrame")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_pucFrame")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_breg20 -2]

$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("pfun")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_pfun")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_breg20 -4]

$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("errorCode")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_errorCode")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_breg20 -5]

$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("Rcvcmd")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_Rcvcmd")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_breg20 -6]

        MOVL      *-SP[4],XAR5          ; [CPU_] |227| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |227| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 228,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | eMBErrorCode errorCode = MB_ENOERR;                                    
; 230 | UCHAR    Rcvcmd;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |228| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 233,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | pfun->pcmdAddr->RevDataAddr = pucFrame;     //  ±£´æ×Ö·û ´®Ê×µØÖ·¡£  ±£
;     | ´æ½ÓÊÕµØÖ·, Îª´¦Àí²»ÁËµÄÊý¾Ý ½»ÉÏ²ã³ÌÐò´¦Àí                            
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |233| 
        MOVL      XAR4,*+XAR4[2]        ; [CPU_] |233| 
        MOVL      ACC,*-SP[2]           ; [CPU_] |233| 
        MOVL      *+XAR4[6],ACC         ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 234 | Rcvcmd = pfun->pcmdAddr->RevDataAddr[0];                               
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |234| 
        MOVL      XAR4,*+XAR4[2]        ; [CPU_] |234| 
        MOVL      XAR7,*+XAR4[6]        ; [CPU_] |234| 
        MOV       AL,*XAR7              ; [CPU_] |234| 
        MOV       *-SP[6],AL            ; [CPU_] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 235,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 235 | if(Rcvcmd != pfun->pcmdAddr->cmd)       // ÃüÁîÂë²»Í¬ ±íÊ¾ ³ö´í        
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |235| 
        MOVL      XAR4,*+XAR4[2]        ; [CPU_] |235| 
        MOVZ      AR6,*-SP[6]           ; [CPU_] |235| 
        MOVU      ACC,*+XAR4[1]         ; [CPU_] |235| 
        CMPL      ACC,XAR6              ; [CPU_] |235| 
        B         $C$L4,EQ              ; [CPU_] |235| 
        ; branchcc occurs ; [] |235| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 237,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | errorCode = MB_CMD_DEFFERENT;// Êý¾Ý±»¾Ü¾ø »ò Êý¾ÝµØÖ·³ö´í             
;----------------------------------------------------------------------
        MOVB      *-SP[5],#3,UNC        ; [CPU_] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 238,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 239 | else // ÏàÍ¬ ÔòÈ¡ Êý¾Ý , µ÷ÓÃ »Øµ÷º¯Êý                                 
;----------------------------------------------------------------------
        B         $C$L5,UNC             ; [CPU_] |238| 
        ; branch occurs ; [] |238| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 241,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | if(pfun->pxHandler)  //ÓÐ´¦Àíº¯Êý¡£                                    
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |241| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |241| 
        B         $C$L5,EQ              ; [CPU_] |241| 
        ; branchcc occurs ; [] |241| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 243,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | errorCode = (pfun->pxHandler)(pfun->pcmdAddr);  //µ÷ÓÃ´¦Àí º¯Êý , ½« pc
;     | mdAddr ×ö²ÎÊý                                                          
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[4]          ; [CPU_] |243| 
        MOVL      XAR4,*+XAR4[2]        ; [CPU_] |243| 
        MOVL      XAR7,*+XAR5[0]        ; [CPU_] |243| 
$C$DW$57	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$57, DW_AT_low_pc(0x00)
	.dwattr $C$DW$57, DW_AT_TI_call
	.dwattr $C$DW$57, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |243| 
        ; call occurs [XAR7] ; [] |243| 
        MOV       *-SP[5],AL            ; [CPU_] |243| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | return errorCode;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 247,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$50, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$50, DW_AT_TI_end_line(0xf7)
	.dwattr $C$DW$50, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$50

	.sect	".text"
	.clink
	.global	_MBusRevData_main

$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("MBusRevData_main")
	.dwattr $C$DW$59, DW_AT_low_pc(_MBusRevData_main)
	.dwattr $C$DW$59, DW_AT_high_pc(0x00)
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_MBusRevData_main")
	.dwattr $C$DW$59, DW_AT_external
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$59, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$59, DW_AT_TI_begin_line(0xfa)
	.dwattr $C$DW$59, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$59, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 251,column 1,is_stmt,address _MBusRevData_main,isa 0

	.dwfde $C$DW$CIE, _MBusRevData_main
;----------------------------------------------------------------------
; 250 | eMBErrorCode MBusRevData_main( void ) // Ö÷Éè±¸ Modbus Êý¾Ý½ÓÊÕ        
; 252 | UCHAR   *ucMBFrame;                                                    
; 253 | UCHAR    ucRcvAddress;                                                 
; 254 | USHORT   usLength;                                                     
; 255 |     //int i;                                                           
; 256 |     INT8U   err;                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MBusRevData_main             FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_MBusRevData_main:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("ucMBFrame")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_ucMBFrame")
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$60, DW_AT_location[DW_OP_breg20 -4]

$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("ucRcvAddress")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_ucRcvAddress")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$61, DW_AT_location[DW_OP_breg20 -5]

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("usLength")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_usLength")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$62, DW_AT_location[DW_OP_breg20 -6]

$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("err")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_err")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$63, DW_AT_location[DW_OP_breg20 -7]

$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("eStatus")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_eStatus")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$64, DW_AT_location[DW_OP_breg20 -8]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 257,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | eMBErrorCode    eStatus = MB_ENOERR;                                   
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 260,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | eStatus = eMBRTUReceive( &ucRcvAddress, &ucMBFrame, &usLength ); // »áÑ
;     | éÖ¤CRC. È¡ Éè±¸µØÖ·ucRcvAddress, Êý¾ÝµØÖ·ucMBFrame  ¼°  ³¤¶È           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |260| 
        MOVZ      AR5,SP                ; [CPU_] |260| 
        SUBB      XAR4,#6               ; [CPU_U] |260| 
        MOVU      ACC,AR4               ; [CPU_] |260| 
        MOVZ      AR4,SP                ; [CPU_] |260| 
        SUBB      XAR5,#4               ; [CPU_U] |260| 
        MOVZ      AR5,AR5               ; [CPU_] |260| 
        SUBB      XAR4,#5               ; [CPU_U] |260| 
        MOVL      *-SP[2],ACC           ; [CPU_] |260| 
        MOVZ      AR4,AR4               ; [CPU_] |260| 
$C$DW$65	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$65, DW_AT_low_pc(0x00)
	.dwattr $C$DW$65, DW_AT_name("_eMBRTUReceive")
	.dwattr $C$DW$65, DW_AT_TI_call

        LCR       #_eMBRTUReceive       ; [CPU_] |260| 
        ; call occurs [#_eMBRTUReceive] ; [] |260| 
        MOV       *-SP[8],AL            ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 261,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | if( eStatus == MB_ENOERR ) // ÎÞ´í                                     
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |261| 
        B         $C$L8,NEQ             ; [CPU_] |261| 
        ; branchcc occurs ; [] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 263,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | if(ucRcvAddress == xFuncHandlers.pcmdAddr->SlaveMBAddr) // Éè±¸µØÖ·ÏàµÈ
;----------------------------------------------------------------------
        MOVW      DP,#_xFuncHandlers+2  ; [CPU_U] 
        MOVL      XAR4,@_xFuncHandlers+2 ; [CPU_] |263| 
        MOVZ      AR6,*-SP[5]           ; [CPU_] |263| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |263| 
        CMPL      ACC,XAR6              ; [CPU_] |263| 
        B         $C$L6,NEQ             ; [CPU_] |263| 
        ; branchcc occurs ; [] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 264,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | eStatus = xMBRcvData_Save(ucMBFrame,&xFuncHandlers); //±£´æ Êý¾Ý µ½ xFu
;     | ncHandlers ÖÐ¡£ xFuncHandlers È«¾ÖÊý¾Ý¿é                               
; 265 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |264| 
        MOVL      XAR5,#_xFuncHandlers  ; [CPU_U] |264| 
$C$DW$66	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$66, DW_AT_low_pc(0x00)
	.dwattr $C$DW$66, DW_AT_name("_xMBRcvData_Save")
	.dwattr $C$DW$66, DW_AT_TI_call

        LCR       #_xMBRcvData_Save     ; [CPU_] |264| 
        ; call occurs [#_xMBRcvData_Save] ; [] |264| 
        MOV       *-SP[8],AL            ; [CPU_] |264| 
        B         $C$L7,UNC             ; [CPU_] |264| 
        ; branch occurs ; [] |264| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 266,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | eStatus = MB_ADDRESS_DEFFERENT; // Éè±¸µØÖ· ²»Í¬ ³ö´í                  
; 268 | //----- ËÍ³öÊý¾Ý ½ÓÊÕÏûÏ¢ ----------                                   
;----------------------------------------------------------------------
        MOVB      *-SP[8],#2,UNC        ; [CPU_] |266| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 269,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | err = OSSemPost(_485RevSem);  // ×î¶àµÈ´ý 160ms. ÒÑÊÕµ½Êý¾Ý£¬ÉèÖÃ ÊÂ¼þ 
;----------------------------------------------------------------------
        MOVW      DP,#__485RevSem       ; [CPU_U] 
        MOVL      XAR4,@__485RevSem     ; [CPU_] |269| 
$C$DW$67	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$67, DW_AT_low_pc(0x00)
	.dwattr $C$DW$67, DW_AT_name("_OSSemPost")
	.dwattr $C$DW$67, DW_AT_TI_call

        LCR       #_OSSemPost           ; [CPU_] |269| 
        ; call occurs [#_OSSemPost] ; [] |269| 
        MOV       *-SP[7],AL            ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 270,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | if(err != OS_ERR_NONE){                                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |270| 
        B         $C$L8,EQ              ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 

$C$DW$68	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$68, DW_AT_low_pc(0x00)
	.dwattr $C$DW$68, DW_AT_high_pc(0x00)
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("ps")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_ps")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 271,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | const char *ps = Get_OSErrorStr(err);                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |271| 
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_name("_Get_OSErrorStr")
	.dwattr $C$DW$70, DW_AT_TI_call

        LCR       #_Get_OSErrorStr      ; [CPU_] |271| 
        ; call occurs [#_Get_OSErrorStr] ; [] |271| 
        MOVL      *-SP[10],XAR4         ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 272,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | ErrorMessage("\n FLG_ER:");  // Ó¦¼±·¢ ËÍ, ÎÞÍêÕûÐÔ ÏÞÖ¹               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |272| 
$C$DW$71	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$71, DW_AT_low_pc(0x00)
	.dwattr $C$DW$71, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$71, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |272| 
        ; call occurs [#_ErrorMessage] ; [] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 273,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | ErrorMessage(ps);  // Ó¦¼±·¢ ËÍ, ÎÞÍêÕûÐÔ ÏÞÖ¹                         
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[10]         ; [CPU_] |273| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |273| 
        ; call occurs [#_ErrorMessage] ; [] |273| 
	.dwendtag $C$DW$68

$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | lastMBError = eStatus; // ±£´æ³ö´íÂë                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[8]            ; [CPU_] |277| 
        MOVW      DP,#_lastMBError      ; [CPU_U] 
        MOV       @_lastMBError,AL      ; [CPU_] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | return eStatus;                                                        
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 279,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$59, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$59, DW_AT_TI_end_line(0x117)
	.dwattr $C$DW$59, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$59

	.sect	".text"
	.clink
	.global	_MBerrShow

$C$DW$74	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$74, DW_AT_name("MBerrShow")
	.dwattr $C$DW$74, DW_AT_low_pc(_MBerrShow)
	.dwattr $C$DW$74, DW_AT_high_pc(0x00)
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_MBerrShow")
	.dwattr $C$DW$74, DW_AT_external
	.dwattr $C$DW$74, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$74, DW_AT_TI_begin_line(0x119)
	.dwattr $C$DW$74, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$74, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 282,column 1,is_stmt,address _MBerrShow,isa 0

	.dwfde $C$DW$CIE, _MBerrShow
$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_name("ps")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_ps")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$75, DW_AT_location[DW_OP_reg12]

$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_name("errCode")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$76, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 281 | void MBerrShow(const char *ps,eMBErrorCode errCode) // ÏÔÊ¾ Modbus ³ö´í
;     | ÐÅÏ¢                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MBerrShow                    FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_MBerrShow:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -14
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("ps")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_ps")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$77, DW_AT_location[DW_OP_breg20 -8]

$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("errCode")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_breg20 -9]

        MOV       *-SP[9],AL            ; [CPU_] |282| 
        MOVL      *-SP[8],XAR4          ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | if(MB_ENOERR != errCode) // ÓÐ´íÎó                                     
; 285 |         const char *pstr;                                              
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |283| 
        B         $C$L27,EQ             ; [CPU_] |283| 
        ; branchcc occurs ; [] |283| 

$C$DW$79	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_high_pc(0x00)
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("pstr")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_breg20 -12]

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 286,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | switch(errCode)                                                        
; 288 |     //MB_ENOREG,                  /*!< illegal register address. */    
; 289 |     case MB_EPORTERR:                /*!< porting layer error. */      
;----------------------------------------------------------------------
        B         $C$L25,UNC            ; [CPU_] |286| 
        ; branch occurs ; [] |286| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 290,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 290 | pstr = "M_PORTERR ";                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |290| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |290| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 291,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | break;                                                                 
; 292 | case MB_ENORES:                  /*!< insufficient resources. */       
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |291| 
        ; branch occurs ; [] |291| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 293,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | pstr = "M_NORES ";                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |293| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 294,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | break;                                                                 
; 295 | case MB_EIO:                     /*!< I/O error. */                    
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |294| 
        ; branch occurs ; [] |294| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 296,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | pstr = " M_IO ";                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |296| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 297,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | break;                                                                 
; 298 | case MB_EILLSTATE:               /*!< protocol stack in illegal state.
;     | */                                                                     
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |297| 
        ; branch occurs ; [] |297| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 299,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 299 | pstr = " M_ILLSTA ";  // Î´¿ªÊ¼                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |299| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |299| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 300,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | break;                                                                 
; 301 | case MB_ETIMEDOUT:                /*!< timeout error occurred. */      
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |300| 
        ; branch occurs ; [] |300| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 302,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 302 | pstr = " M_TIMEOUT ";                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL6         ; [CPU_U] |302| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |302| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 303,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | break;                                                                 
; 304 | case MB_ILLEGAL_FUNCTION:    // ÎÞ¹¦ÄÜºÅ                               
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |303| 
        ; branch occurs ; [] |303| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 305,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | pstr = " M_NOFUNNO ";                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL7         ; [CPU_U] |305| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 306,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | break;                                                                 
; 307 | case MB_ADDRESS_DEFFERENT: // Éè±¸µØÖ· ²»Í¬ ³ö´í                       
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |306| 
        ; branch occurs ; [] |306| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 308,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | pstr = " MCADR_ERR ";                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL8         ; [CPU_U] |308| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |308| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 309,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | break;                                                                 
; 310 | case MB_CMD_DEFFERENT: // Êý¾Ý µØÖ·³ö´í. ÃüÁî ²»Í¬ ³ö´í                
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |309| 
        ; branch occurs ; [] |309| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 311,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | pstr = " MDADR_ERR ";                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |311| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |311| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 312,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 312 | break;                                                                 
; 313 | case MB_DATA_TOOLONG:                                                  
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |312| 
        ; branch occurs ; [] |312| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 314,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 314 | pstr = " MDTOOLONG_ERR "; // Êý¾ÝÌ«³¤                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |314| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 315,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 315 | break;                                                                 
; 316 | case MB_DATA_TOOSHORT:                                                 
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |315| 
        ; branch occurs ; [] |315| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 317,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | pstr = " MDTOOSHORT_ERR "; // Êý¾ÝÌ«³¤                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL11        ; [CPU_U] |317| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |317| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 318,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 318 | break;                                                                 
; 319 | case MB_WRITE_ERR:              // Ð´Êý²» ³É¹¦                         
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |318| 
        ; branch occurs ; [] |318| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 320,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | pstr = " MWRITE_ERR "; // Êý¾ÝÌ«³¤                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL12        ; [CPU_U] |320| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |320| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 321,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 321 | break;                                                                 
; 322 | case MB_READTIMEOUT:    // ¶Á 485 ³¬Ê±                                 
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |321| 
        ; branch occurs ; [] |321| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 323,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | pstr = " MREADTIMEOUT_ERR "; // Êý¾ÝÌ«³¤                               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |323| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 324,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 324 | break;                                                                 
; 325 | case MB_WAITERR:                // ÉèÖÃ µÈ´ý ±êÖ¾Ê±³ö´í                
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |324| 
        ; branch occurs ; [] |324| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 326,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 326 | pstr = " MWAITERR_ERR "; // Êý¾ÝÌ«³¤                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL14        ; [CPU_U] |326| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |326| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 327,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 327 | break;                                                                 
; 328 | case MB_MOTORNOERR:             // motor no ÐòºÅ´íÎó, Ê¹ÓÃÁË ²» ´æÔÚ µÄ
;     |  »úºÅ , ²ÎÊý³ö´í                                                       
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |327| 
        ; branch occurs ; [] |327| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 329,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | pstr = " MMOTORNOERR_ERR "; // Êý¾ÝÌ«³¤                                
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL15        ; [CPU_U] |329| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |329| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 330,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | break;                                                                 
; 331 | case MB_EINVAL:                  /*!< illegal argument. */             
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |330| 
        ; branch occurs ; [] |330| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 332,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 332 | pstr = "M_INVAL ";                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL16        ; [CPU_U] |332| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |332| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 333,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | break;                                                                 
; 334 | default:                                                               
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |333| 
        ; branch occurs ; [] |333| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 335,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | pstr = "UNKNOW_ERR";                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL17        ; [CPU_U] |335| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 336,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L26,UNC            ; [CPU_] |336| 
        ; branch occurs ; [] |336| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 286,column 3,is_stmt,isa 0
        MOV       AH,*-SP[9]            ; [CPU_] |286| 
        ADDB      AL,#-1                ; [CPU_] |286| 
        CMPB      AL,#15                ; [CPU_] |286| 
        B         $C$L24,HI             ; [CPU_] |286| 
        ; branchcc occurs ; [] |286| 
        MOV       AL,AH                 ; [CPU_] |286| 
        ADDB      AL,#-1                ; [CPU_] |286| 
        MOV       ACC,AL << #1          ; [CPU_] |286| 
        MOVZ      AR6,AL                ; [CPU_] |286| 
        MOVL      XAR7,#$C$SW1          ; [CPU_U] |286| 
        MOVL      ACC,XAR7              ; [CPU_] |286| 
        ADDU      ACC,AR6               ; [CPU_] |286| 
        MOVL      XAR7,ACC              ; [CPU_] |286| 
        MOVL      XAR7,*XAR7            ; [CPU_] |286| 
        LB        *XAR7                 ; [CPU_] |286| 
        ; branch occurs ; [] |286| 
	.sect	".switch:_MBerrShow"
	.clink
$C$SW1:	.long	$C$L14	; 1
	.long	$C$L15	; 2
	.long	$C$L16	; 3
	.long	$C$L17	; 4
	.long	$C$L18	; 5
	.long	$C$L19	; 6
	.long	$C$L24	; 0
	.long	$C$L23	; 8
	.long	$C$L9	; 9
	.long	$C$L10	; 10
	.long	$C$L11	; 11
	.long	$C$L12	; 12
	.long	$C$L13	; 13
	.long	$C$L20	; 14
	.long	$C$L21	; 15
	.long	$C$L22	; 16
	.sect	".text"
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 338,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 338 | ssprintf("%s,%s",ps,pstr); // ÏÔÊ¾                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL18        ; [CPU_U] |338| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |338| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |338| 
        MOVL      *-SP[4],ACC           ; [CPU_] |338| 
        MOVL      ACC,*-SP[12]          ; [CPU_] |338| 
        MOVL      *-SP[6],ACC           ; [CPU_] |338| 
$C$DW$81	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$81, DW_AT_low_pc(0x00)
	.dwattr $C$DW$81, DW_AT_name("_ssprintf")
	.dwattr $C$DW$81, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |338| 
        ; call occurs [#_ssprintf] ; [] |338| 
	.dwendtag $C$DW$79

	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 340,column 1,is_stmt,isa 0
$C$L27:    
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$82	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$82, DW_AT_low_pc(0x00)
	.dwattr $C$DW$82, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$74, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$74, DW_AT_TI_end_line(0x154)
	.dwattr $C$DW$74, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$74

	.sect	".text"
	.clink
	.global	_eMBInit

$C$DW$83	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$83, DW_AT_name("eMBInit")
	.dwattr $C$DW$83, DW_AT_low_pc(_eMBInit)
	.dwattr $C$DW$83, DW_AT_high_pc(0x00)
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_eMBInit")
	.dwattr $C$DW$83, DW_AT_external
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$83, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$83, DW_AT_TI_begin_line(0x158)
	.dwattr $C$DW$83, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$83, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 345,column 1,is_stmt,address _eMBInit,isa 0

	.dwfde $C$DW$CIE, _eMBInit
$C$DW$84	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$84, DW_AT_name("eMode")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_eMode")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg12]

$C$DW$85	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$85, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg14]

$C$DW$86	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$86, DW_AT_name("ucPort")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_ucPort")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_breg20 -11]

$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$87, DW_AT_location[DW_OP_reg0]

$C$DW$88	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$88, DW_AT_name("eParity")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_eParity")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$88, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 344 | eMBErrorCode   eMBInit( eMBMode eMode, UCHAR ucSlaveAddress, UCHAR ucPo
;     | rt, ULONG ulBaudRate, eMBParity eParity )                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBInit                      FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_eMBInit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("eMode")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_eMode")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$89, DW_AT_location[DW_OP_breg20 -2]

$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("ucSlaveAddress")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_ucSlaveAddress")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_breg20 -3]

$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("ulBaudRate")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_ulBaudRate")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$91, DW_AT_location[DW_OP_breg20 -6]

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("eStatus")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_eStatus")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_breg20 -7]

        MOV       *-SP[3],AR5           ; [CPU_] |345| 
        MOV       *-SP[2],AR4           ; [CPU_] |345| 
        MOVL      *-SP[6],ACC           ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 346,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | eMBErrorCode    eStatus = MB_ENOERR;                                   
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 349,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | if( ( ucSlaveAddress == MB_ADDRESS_BROADCAST ) ||                      
; 350 |     ( ucSlaveAddress < MB_ADDRESS_MIN ) || ( ucSlaveAddress > MB_ADDRES
;     | S_MAX ) )                                                              
; 352 |     //eStatus = MB_EINVAL; // ·Ç·¨¶Î                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |349| 
        CMPB      AL,#255               ; [CPU_] |349| 
        B         $C$L28,EQ             ; [CPU_] |349| 
        ; branchcc occurs ; [] |349| 
        CMPB      AL,#0                 ; [CPU_] |349| 
        B         $C$L28,EQ             ; [CPU_] |349| 
        ; branchcc occurs ; [] |349| 
        CMPB      AL,#247               ; [CPU_] |349| 
        B         $C$L29,LOS            ; [CPU_] |349| 
        ; branchcc occurs ; [] |349| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 353,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | ucSlaveAddress = MB_ADDRESS_MIN;                                       
;----------------------------------------------------------------------
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |353| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 358,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | ucMBAddress = ucSlaveAddress; // ÉèÖÃµØÖ·                              
; 359 | //---- ÉèÖÃ ´¦Àíº¯Êý  µØÖ·                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |358| 
        MOVW      DP,#_ucMBAddress      ; [CPU_U] 
        MOV       @_ucMBAddress,AL      ; [CPU_] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 360,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 360 | switch ( eMode )                                                       
; 362 | #if MB_RTU_ENABLED > 0                                                 
; 363 | case MB_RTU:                                                           
; 364 |     //peMBFrameSendCur = eMBRTUSend; // ·¢ËÍÊý¾Ý £¬×î¶àµÈ 160ms ½ÓÊÕ»ØÓ
;     | ¦¡£ ¹¦ÄÜ: ±£´æÊý¾Ý£¬ ²¢ÉèÖÃ ·¢ËÍÊÂ¼þ                                   
; 365 |     //peMBFrameReceiveCur = eMBRTUReceive; // ¹¦ÄÜ: ½ÓÊÕ, ÓÉÂÖÑ¯ Ó¦´ð µ
;     | ÷ÓÃ                                                                    
; 366 |     //pxMBFrameCBByteReceived = xMBRTUReceiveFSM; // // sci ½ÓÊÕÖÐ¶Ïµ÷Ó
;     | Ã                                                                      
; 367 |     //pxMBFrameCBTransmitterEmpty = xMBRTUTransmitFSM; // ·¢ËÍ Ö±µ½Íê³É
; 368 |     //pxMBPortCBDataDeal = xMBRTURevDataDeal; // ±» ½ÓÊÕ ³¬Ê±ÖÐ¶Ï µ÷ÓÃ
;     | . ¹¦ÄÜ: ÉèÖÃ ¾ÍÐ÷¡¢½ÓÊÕÍê³É ÊÂ¼þ, ²¢¹Ø¶¨Ê±Æ÷. Éè ½ÓÊÕ¿ÕÏÐ ×´Ì¬.        
;----------------------------------------------------------------------
        B         $C$L32,UNC            ; [CPU_] |360| 
        ; branch occurs ; [] |360| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 370,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | eStatus = eMBRTUInit( ucMBAddress, ucPort, ulBaudRate, eParity );      
;----------------------------------------------------------------------
        MOV       AL,*-SP[12]           ; [CPU_] |370| 
        MOV       *-SP[1],AL            ; [CPU_] |370| 
        MOVZ      AR4,@_ucMBAddress     ; [CPU_] |370| 
        MOVZ      AR5,*-SP[11]          ; [CPU_] |370| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |370| 
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_name("_eMBRTUInit")
	.dwattr $C$DW$93, DW_AT_TI_call

        LCR       #_eMBRTUInit          ; [CPU_] |370| 
        ; call occurs [#_eMBRTUInit] ; [] |370| 
        MOV       *-SP[7],AL            ; [CPU_] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 371,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | break;                                                                 
; 372 | #endif                                                                 
; 373 | #if MB_ASCII_ENABLED > 0                                               
; 374 | //        case MB_ASCII:                                               
; 375 | //            peMBFrameSendCur = eMBASCIISend;   //·¢ËÍÊý¾Ý £¬×î¶àµÈ 16
;     | 0ms ½ÓÊÕ»ØÓ¦¡£                                                         
; 376 | //            peMBFrameReceiveCur = eMBASCIIReceive;                   
; 377 | //            pxMBFrameCBByteReceived = xMBASCIIReceiveFSM;            
; 378 | //            pxMBFrameCBTransmitterEmpty = xMBASCIITransmitFSM;       
; 379 | //            pxMBPortCBDataDeal = xMBASCIITimerT1SExpired;            
; 380 | //                                                                     
; 381 | //            eStatus = eMBASCIIInit( ucMBAddress, ucPort, ulBaudRate,
;     | eParity );                                                             
; 382 | //            break;                                                   
; 383 | #endif                                                                 
; 384 | default:                                                               
;----------------------------------------------------------------------
        B         $C$L33,UNC            ; [CPU_] |371| 
        ; branch occurs ; [] |371| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 385,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | eStatus = MB_EINVAL; // ·Ç·¨ÊýÂë                                       
;----------------------------------------------------------------------
        MOVB      *-SP[7],#8,UNC        ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 386,column 9,is_stmt,isa 0
        B         $C$L33,UNC            ; [CPU_] |386| 
        ; branch occurs ; [] |386| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 360,column 9,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |360| 
        B         $C$L30,EQ             ; [CPU_] |360| 
        ; branchcc occurs ; [] |360| 
        B         $C$L31,UNC            ; [CPU_] |360| 
        ; branch occurs ; [] |360| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 389,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 389 | return eStatus;                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |389| 
	.dwpsn	file "F:/iECHO_LASER_cut/modbus/mb.c",line 390,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$83, DW_AT_TI_end_file("F:/iECHO_LASER_cut/modbus/mb.c")
	.dwattr $C$DW$83, DW_AT_TI_end_line(0x186)
	.dwattr $C$DW$83, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$83

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	10," FLG_ER:",0
	.align	2
$C$FSL2:	.string	"M_PORTERR ",0
	.align	2
$C$FSL3:	.string	"M_NORES ",0
	.align	2
$C$FSL4:	.string	" M_IO ",0
	.align	2
$C$FSL5:	.string	" M_ILLSTA ",0
	.align	2
$C$FSL6:	.string	" M_TIMEOUT ",0
	.align	2
$C$FSL7:	.string	" M_NOFUNNO ",0
	.align	2
$C$FSL8:	.string	" MCADR_ERR ",0
	.align	2
$C$FSL9:	.string	" MDADR_ERR ",0
	.align	2
$C$FSL10:	.string	" MDTOOLONG_ERR ",0
	.align	2
$C$FSL11:	.string	" MDTOOSHORT_ERR ",0
	.align	2
$C$FSL12:	.string	" MWRITE_ERR ",0
	.align	2
$C$FSL13:	.string	" MREADTIMEOUT_ERR ",0
	.align	2
$C$FSL14:	.string	" MWAITERR_ERR ",0
	.align	2
$C$FSL15:	.string	" MMOTORNOERR_ERR ",0
	.align	2
$C$FSL16:	.string	"M_INVAL ",0
	.align	2
$C$FSL17:	.string	"UNKNOW_ERR",0
	.align	2
$C$FSL18:	.string	"%s,%s",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ErrorMessage
	.global	_ssprintf
	.global	_CPU_SR_Restore
	.global	_eMBRTUReceive
	.global	_eMBRTUInit
	.global	_OSSemPost
	.global	_CPU_SR_Save
	.global	_Get_OSErrorStr
	.global	__485RevSem
	.global	_CmdDataAddr

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x01)
$C$DW$95	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$95, DW_AT_name("MB_ENOERR")
	.dwattr $C$DW$95, DW_AT_const_value(0x00)

$C$DW$96	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$96, DW_AT_name("MB_ILLEGAL_FUNCTION")
	.dwattr $C$DW$96, DW_AT_const_value(0x01)

$C$DW$97	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$97, DW_AT_name("MB_ADDRESS_DEFFERENT")
	.dwattr $C$DW$97, DW_AT_const_value(0x02)

$C$DW$98	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$98, DW_AT_name("MB_CMD_DEFFERENT")
	.dwattr $C$DW$98, DW_AT_const_value(0x03)

$C$DW$99	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$99, DW_AT_name("MB_DATA_TOOLONG")
	.dwattr $C$DW$99, DW_AT_const_value(0x04)

$C$DW$100	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$100, DW_AT_name("MB_DATA_TOOSHORT")
	.dwattr $C$DW$100, DW_AT_const_value(0x05)

$C$DW$101	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$101, DW_AT_name("MB_WRITE_ERR")
	.dwattr $C$DW$101, DW_AT_const_value(0x06)

$C$DW$102	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$102, DW_AT_name("MB_ENOREG")
	.dwattr $C$DW$102, DW_AT_const_value(0x07)

$C$DW$103	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$103, DW_AT_name("MB_EINVAL")
	.dwattr $C$DW$103, DW_AT_const_value(0x08)

$C$DW$104	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$104, DW_AT_name("MB_EPORTERR")
	.dwattr $C$DW$104, DW_AT_const_value(0x09)

$C$DW$105	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$105, DW_AT_name("MB_ENORES")
	.dwattr $C$DW$105, DW_AT_const_value(0x0a)

$C$DW$106	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$106, DW_AT_name("MB_EIO")
	.dwattr $C$DW$106, DW_AT_const_value(0x0b)

$C$DW$107	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$107, DW_AT_name("MB_EILLSTATE")
	.dwattr $C$DW$107, DW_AT_const_value(0x0c)

$C$DW$108	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$108, DW_AT_name("MB_ETIMEDOUT")
	.dwattr $C$DW$108, DW_AT_const_value(0x0d)

$C$DW$109	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$109, DW_AT_name("MB_READTIMEOUT")
	.dwattr $C$DW$109, DW_AT_const_value(0x0e)

$C$DW$110	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$110, DW_AT_name("MB_WAITERR")
	.dwattr $C$DW$110, DW_AT_const_value(0x0f)

$C$DW$111	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$111, DW_AT_name("MB_MOTORNOERR")
	.dwattr $C$DW$111, DW_AT_const_value(0x10)

	.dwendtag $C$DW$T$19

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("eMBErrorCode")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$23, DW_AT_language(DW_LANG_C)
$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$22)

	.dwendtag $C$DW$T$23

$C$DW$T$24	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$24, DW_AT_address_class(0x20)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("pxMBFunctionHandler")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$37	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$113	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$113, DW_AT_name("MB_PAR_NONE")
	.dwattr $C$DW$113, DW_AT_const_value(0x00)

$C$DW$114	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$114, DW_AT_name("MB_PAR_ODD")
	.dwattr $C$DW$114, DW_AT_const_value(0x01)

$C$DW$115	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$115, DW_AT_name("MB_PAR_EVEN")
	.dwattr $C$DW$115, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$37

$C$DW$T$38	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$38, DW_AT_name("eMBParity")
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$38, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x01)
$C$DW$116	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$116, DW_AT_name("MB_RTU")
	.dwattr $C$DW$116, DW_AT_const_value(0x00)

$C$DW$117	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$117, DW_AT_name("MB_ASCII")
	.dwattr $C$DW$117, DW_AT_const_value(0x01)

$C$DW$118	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$118, DW_AT_name("MB_TCP")
	.dwattr $C$DW$118, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$51

$C$DW$T$52	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$52, DW_AT_name("eMBMode")
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x04)
$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$119, DW_AT_name("pxHandler")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_pxHandler")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$120, DW_AT_name("pcmdAddr")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_pcmdAddr")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("xMBFunctionHandler")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)

$C$DW$T$47	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_address_class(0x20)


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("_CMDCODE_")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x08)
$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$121, DW_AT_name("SlaveMBAddr")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_SlaveMBAddr")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$122, DW_AT_name("cmd")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$123, DW_AT_name("dataAddr")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_dataAddr")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$124, DW_AT_name("value")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$125, DW_AT_name("RevDataAddr")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_RevDataAddr")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("CmdAddr")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)

$C$DW$T$22	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_address_class(0x20)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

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

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("INT8U")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)

$C$DW$T$33	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$33, DW_AT_name("OS_PRIO")
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)


$C$DW$T$34	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x02)
$C$DW$126	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$126, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$34

$C$DW$T$27	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$27, DW_AT_name("UCHAR")
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)

$C$DW$T$29	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$29, DW_AT_address_class(0x20)

$C$DW$T$41	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$41, DW_AT_address_class(0x20)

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

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

$C$DW$T$32	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$32, DW_AT_name("INT16U")
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$32, DW_AT_language(DW_LANG_C)

$C$DW$T$28	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$28, DW_AT_name("USHORT")
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)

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

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("ULONG")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)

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

$C$DW$127	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$5)

$C$DW$T$59	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$127)

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("os_event")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x08)
$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$128, DW_AT_name("OSEventType")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_OSEventType")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$129, DW_AT_name("OSEventPtr")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_OSEventPtr")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$130, DW_AT_name("OSEventCnt")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_OSEventCnt")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$131, DW_AT_name("OSEventGrp")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_OSEventGrp")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$132, DW_AT_name("OSEventTbl")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_OSEventTbl")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35

$C$DW$T$67	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$67, DW_AT_name("OS_EVENT")
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)

$C$DW$T$68	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$T$68, DW_AT_address_class(0x20)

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

$C$DW$133	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$133, DW_AT_name("AL")
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg0]

$C$DW$134	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$134, DW_AT_name("AH")
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg1]

$C$DW$135	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$135, DW_AT_name("PL")
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg2]

$C$DW$136	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$136, DW_AT_name("PH")
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg3]

$C$DW$137	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$137, DW_AT_name("SP")
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg20]

$C$DW$138	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$138, DW_AT_name("XT")
	.dwattr $C$DW$138, DW_AT_location[DW_OP_reg21]

$C$DW$139	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$139, DW_AT_name("T")
	.dwattr $C$DW$139, DW_AT_location[DW_OP_reg22]

$C$DW$140	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$140, DW_AT_name("ST0")
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg23]

$C$DW$141	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$141, DW_AT_name("ST1")
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg24]

$C$DW$142	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$142, DW_AT_name("PC")
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg25]

$C$DW$143	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$143, DW_AT_name("RPC")
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg26]

$C$DW$144	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$144, DW_AT_name("FP")
	.dwattr $C$DW$144, DW_AT_location[DW_OP_reg28]

$C$DW$145	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$145, DW_AT_name("DP")
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg29]

$C$DW$146	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$146, DW_AT_name("SXM")
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg30]

$C$DW$147	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$147, DW_AT_name("PM")
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg31]

$C$DW$148	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$148, DW_AT_name("OVM")
	.dwattr $C$DW$148, DW_AT_location[DW_OP_regx 0x20]

$C$DW$149	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$149, DW_AT_name("PAGE0")
	.dwattr $C$DW$149, DW_AT_location[DW_OP_regx 0x21]

$C$DW$150	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$150, DW_AT_name("AMODE")
	.dwattr $C$DW$150, DW_AT_location[DW_OP_regx 0x22]

$C$DW$151	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$151, DW_AT_name("INTM")
	.dwattr $C$DW$151, DW_AT_location[DW_OP_regx 0x23]

$C$DW$152	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$152, DW_AT_name("IFR")
	.dwattr $C$DW$152, DW_AT_location[DW_OP_regx 0x24]

$C$DW$153	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$153, DW_AT_name("IER")
	.dwattr $C$DW$153, DW_AT_location[DW_OP_regx 0x25]

$C$DW$154	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$154, DW_AT_name("V")
	.dwattr $C$DW$154, DW_AT_location[DW_OP_regx 0x26]

$C$DW$155	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$155, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$155, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$156	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$156, DW_AT_name("VOL")
	.dwattr $C$DW$156, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$157	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$157, DW_AT_name("AR0")
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg4]

$C$DW$158	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$158, DW_AT_name("XAR0")
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg5]

$C$DW$159	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$159, DW_AT_name("AR1")
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg6]

$C$DW$160	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$160, DW_AT_name("XAR1")
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg7]

$C$DW$161	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$161, DW_AT_name("AR2")
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg8]

$C$DW$162	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$162, DW_AT_name("XAR2")
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg9]

$C$DW$163	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$163, DW_AT_name("AR3")
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg10]

$C$DW$164	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$164, DW_AT_name("XAR3")
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg11]

$C$DW$165	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$165, DW_AT_name("AR4")
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg12]

$C$DW$166	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$166, DW_AT_name("XAR4")
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg13]

$C$DW$167	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$167, DW_AT_name("AR5")
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg14]

$C$DW$168	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$168, DW_AT_name("XAR5")
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg15]

$C$DW$169	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$169, DW_AT_name("AR6")
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg16]

$C$DW$170	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$170, DW_AT_name("XAR6")
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg17]

$C$DW$171	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$171, DW_AT_name("AR7")
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg18]

$C$DW$172	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$172, DW_AT_name("XAR7")
	.dwattr $C$DW$172, DW_AT_location[DW_OP_reg19]

$C$DW$173	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$173, DW_AT_name("R0HL")
	.dwattr $C$DW$173, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$174	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$174, DW_AT_name("R0H")
	.dwattr $C$DW$174, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$175	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$175, DW_AT_name("R1HL")
	.dwattr $C$DW$175, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$176	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$176, DW_AT_name("R1H")
	.dwattr $C$DW$176, DW_AT_location[DW_OP_regx 0x30]

$C$DW$177	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$177, DW_AT_name("R2HL")
	.dwattr $C$DW$177, DW_AT_location[DW_OP_regx 0x33]

$C$DW$178	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$178, DW_AT_name("R2H")
	.dwattr $C$DW$178, DW_AT_location[DW_OP_regx 0x34]

$C$DW$179	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$179, DW_AT_name("R3HL")
	.dwattr $C$DW$179, DW_AT_location[DW_OP_regx 0x37]

$C$DW$180	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$180, DW_AT_name("R3H")
	.dwattr $C$DW$180, DW_AT_location[DW_OP_regx 0x38]

$C$DW$181	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$181, DW_AT_name("R4HL")
	.dwattr $C$DW$181, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$182	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$182, DW_AT_name("R4H")
	.dwattr $C$DW$182, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$183	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$183, DW_AT_name("R5HL")
	.dwattr $C$DW$183, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$184	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$184, DW_AT_name("R5H")
	.dwattr $C$DW$184, DW_AT_location[DW_OP_regx 0x40]

$C$DW$185	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$185, DW_AT_name("R6HL")
	.dwattr $C$DW$185, DW_AT_location[DW_OP_regx 0x43]

$C$DW$186	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$186, DW_AT_name("R6H")
	.dwattr $C$DW$186, DW_AT_location[DW_OP_regx 0x44]

$C$DW$187	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$187, DW_AT_name("R7HL")
	.dwattr $C$DW$187, DW_AT_location[DW_OP_regx 0x47]

$C$DW$188	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$188, DW_AT_name("R7H")
	.dwattr $C$DW$188, DW_AT_location[DW_OP_regx 0x48]

$C$DW$189	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$189, DW_AT_name("RBL")
	.dwattr $C$DW$189, DW_AT_location[DW_OP_regx 0x49]

$C$DW$190	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$190, DW_AT_name("RB")
	.dwattr $C$DW$190, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$191	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$191, DW_AT_name("STFL")
	.dwattr $C$DW$191, DW_AT_location[DW_OP_regx 0x27]

$C$DW$192	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$192, DW_AT_name("STF")
	.dwattr $C$DW$192, DW_AT_location[DW_OP_regx 0x28]

$C$DW$193	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$193, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

