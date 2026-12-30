;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("sendPDOevent")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_sendPDOevent")
	.dwattr $C$DW$1, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$63)

	.dwendtag $C$DW$1

	.global	_lastXCoor
_lastXCoor:	.usect	".ebss",2,1,1
$C$DW$3	.dwtag  DW_TAG_variable
	.dwattr $C$DW$3, DW_AT_name("lastXCoor")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_lastXCoor")
	.dwattr $C$DW$3, DW_AT_location[DW_OP_addr _lastXCoor]
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$3, DW_AT_external

	.global	_lastYCoor
_lastYCoor:	.usect	".ebss",2,1,1
$C$DW$4	.dwtag  DW_TAG_variable
	.dwattr $C$DW$4, DW_AT_name("lastYCoor")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_lastYCoor")
	.dwattr $C$DW$4, DW_AT_location[DW_OP_addr _lastYCoor]
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$4, DW_AT_external

$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("Precision")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_Precision")
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external

$C$DW$6	.dwtag  DW_TAG_variable
	.dwattr $C$DW$6, DW_AT_name("YCoor")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_YCoor")
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external

$C$DW$7	.dwtag  DW_TAG_variable
	.dwattr $C$DW$7, DW_AT_name("XCoor")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_XCoor")
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("MotionVarBlock")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_MotionVarBlock")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external

$C$DW$9	.dwtag  DW_TAG_variable
	.dwattr $C$DW$9, DW_AT_name("CanaObjDict_Data")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CanaObjDict_Data")
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/SlaveConfig.if F:/iECHO_LASER_cut/realease/SlaveConfig.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\075882 
	.sect	".text"
	.clink
	.global	_XYChange_handler

$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("XYChange_handler")
	.dwattr $C$DW$10, DW_AT_low_pc(_XYChange_handler)
	.dwattr $C$DW$10, DW_AT_high_pc(0x00)
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_XYChange_handler")
	.dwattr $C$DW$10, DW_AT_external
	.dwattr $C$DW$10, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c")
	.dwattr $C$DW$10, DW_AT_TI_begin_line(0x21)
	.dwattr $C$DW$10, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$10, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 34,column 1,is_stmt,address _XYChange_handler,isa 0

	.dwfde $C$DW$CIE, _XYChange_handler
;----------------------------------------------------------------------
;  33 | void XYChange_handler(void) // XY 座标 改变后 向 CAN 设备 发送         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _XYChange_handler             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_XYChange_handler:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _transmission
$C$DW$11	.dwtag  DW_TAG_variable
	.dwattr $C$DW$11, DW_AT_name("transmission")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_transmission")
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$11, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _d
$C$DW$12	.dwtag  DW_TAG_variable
	.dwattr $C$DW$12, DW_AT_name("d")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$12, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 35,column 30,is_stmt,isa 0
;----------------------------------------------------------------------
;  35 | unsigned char transmission = 0;                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |35| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 36,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
;  36 | CO_Data* d = &CanaObjDict_Data;                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#_CanaObjDict_Data ; [CPU_U] |36| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 38,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  38 | if (lastXCoor != Absx_val ||                                           
;  39 |         lastYCoor != Absy )                                            
;----------------------------------------------------------------------
        MOVW      DP,#_MotionVarBlock+68 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+68 ; [CPU_] |38| 
        MOVW      DP,#_lastXCoor        ; [CPU_U] 
        CMPL      ACC,@_lastXCoor       ; [CPU_] |38| 
        B         $C$L1,NEQ             ; [CPU_] |38| 
        ; branchcc occurs ; [] |38| 
        MOVW      DP,#_MotionVarBlock+70 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+70 ; [CPU_] |38| 
        MOVW      DP,#_lastYCoor        ; [CPU_U] 
        CMPL      ACC,@_lastYCoor       ; [CPU_] |38| 
        B         $C$L2,EQ              ; [CPU_] |38| 
        ; branchcc occurs ; [] |38| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 41,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
;  41 | transmission = 1;                                                      
;  43 | // update object dict                                                  
;----------------------------------------------------------------------
        MOVB      XAR6,#1               ; [CPU_] |41| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 44,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
;  44 | if (transmission)                                                      
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L3,EQ              ; [CPU_] |44| 
        ; branchcc occurs ; [] |44| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 46,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  46 | XCoor = lastXCoor = Absx_val;                                          
;----------------------------------------------------------------------
        MOVW      DP,#_MotionVarBlock+68 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+68 ; [CPU_] |46| 
        MOVW      DP,#_lastXCoor        ; [CPU_U] 
        MOVL      @_lastXCoor,ACC       ; [CPU_] |46| 
        MOVW      DP,#_XCoor            ; [CPU_U] 
        MOVL      @_XCoor,ACC           ; [CPU_] |46| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 47,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  47 | YCoor = lastYCoor = Absy;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_MotionVarBlock+70 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+70 ; [CPU_] |47| 
        MOVW      DP,#_lastYCoor        ; [CPU_U] 
        MOVL      @_lastYCoor,ACC       ; [CPU_] |47| 
        MOVW      DP,#_YCoor            ; [CPU_U] 
        MOVL      @_YCoor,ACC           ; [CPU_] |47| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 48,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  48 | XCoor = (F32)XCoor * Precision * 100.0; // pps-->0.01mm                
;----------------------------------------------------------------------
        MOVW      DP,#_XCoor            ; [CPU_U] 
        I32TOF32  R0H,@_XCoor           ; [CPU_] |48| 
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R1H,@_Precision       ; [CPU_] |48| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |48| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R0H,#17096        ; [CPU_] |48| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |48| 
        MOVW      DP,#_XCoor            ; [CPU_U] 
        MOV32     @_XCoor,R0H           ; [CPU_] |48| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 49,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  49 | YCoor = (F32)YCoor * Precision * 100.0; // pps->mm                     
;----------------------------------------------------------------------
        MOVW      DP,#_YCoor            ; [CPU_U] 
        I32TOF32  R0H,@_YCoor           ; [CPU_] |49| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |49| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R0H,#17096        ; [CPU_] |49| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |49| 
        NOP       ; [CPU_] 
        MOV32     @_YCoor,R0H           ; [CPU_] |49| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 51,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
;  51 | d->PDO_status[0].last_message.cob_id = 0;                              
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[4]        ; [CPU_] |51| 
        MOV       *+XAR5[3],#0          ; [CPU_] |51| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 52,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
;  52 | sendPDOevent(d);                                                       
;----------------------------------------------------------------------
$C$DW$13	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$13, DW_AT_low_pc(0x00)
	.dwattr $C$DW$13, DW_AT_name("_sendPDOevent")
	.dwattr $C$DW$13, DW_AT_TI_call

        LCR       #_sendPDOevent        ; [CPU_] |52| 
        ; call occurs [#_sendPDOevent] ; [] |52| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c",line 54,column 1,is_stmt,isa 0
$C$DW$14	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$14, DW_AT_low_pc(0x00)
	.dwattr $C$DW$14, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$10, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/SlaveConfig.c")
	.dwattr $C$DW$10, DW_AT_TI_end_line(0x36)
	.dwattr $C$DW$10, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$10

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_sendPDOevent
	.global	_Precision
	.global	_YCoor
	.global	_XCoor
	.global	_MotionVarBlock
	.global	_CanaObjDict_Data

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$124	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$124, DW_AT_byte_size(0x01)
$C$DW$15	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$15, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$15, DW_AT_const_value(0x00)

$C$DW$16	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$16, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$16, DW_AT_const_value(0x01)

$C$DW$17	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$17, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$17, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$124

$C$DW$T$125	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$125, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$125, DW_AT_type(*$C$DW$T$124)
	.dwattr $C$DW$T$125, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$18	.dwtag  DW_TAG_member
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$18, DW_AT_name("cob_id")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$18, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$18, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$19	.dwtag  DW_TAG_member
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$19, DW_AT_name("rtr")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$19, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$19, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$20	.dwtag  DW_TAG_member
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$20, DW_AT_name("len")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$20, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$20, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$21	.dwtag  DW_TAG_member
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$21, DW_AT_name("data")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$21, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$21, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$121	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$121, DW_AT_name("Message")
	.dwattr $C$DW$T$121, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$121, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$22	.dwtag  DW_TAG_member
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$22, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$22, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$22, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$23	.dwtag  DW_TAG_member
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$23, DW_AT_name("csSDO")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$23, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$23, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$24	.dwtag  DW_TAG_member
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$24, DW_AT_name("csEmergency")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$24, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$24, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$25	.dwtag  DW_TAG_member
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$25, DW_AT_name("csSYNC")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$25, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$25, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$26	.dwtag  DW_TAG_member
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$26, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$26, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$26, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$27	.dwtag  DW_TAG_member
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$27, DW_AT_name("csPDO")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$27, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$27, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$28	.dwtag  DW_TAG_member
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$28, DW_AT_name("csLSS")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$28, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$28, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$80	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$80, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$29	.dwtag  DW_TAG_member
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$29, DW_AT_name("errCode")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$29, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$29, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$30	.dwtag  DW_TAG_member
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$30, DW_AT_name("errRegMask")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$30, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$30, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$31	.dwtag  DW_TAG_member
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$31, DW_AT_name("active")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$31, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$31, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$115	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$115, DW_AT_name("s_errors")
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)


$C$DW$T$116	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$T$116, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$116, DW_AT_byte_size(0x18)
$C$DW$32	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$32, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$116


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("CutPressure_var")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x04)
$C$DW$33	.dwtag  DW_TAG_member
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$33, DW_AT_name("cmd")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$33, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$33, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$34	.dwtag  DW_TAG_member
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$34, DW_AT_name("pen3pressure")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_pen3pressure")
	.dwattr $C$DW$34, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$34, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$35	.dwtag  DW_TAG_member
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$35, DW_AT_name("pen2pressure")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_pen2pressure")
	.dwattr $C$DW$35, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$35, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$36	.dwtag  DW_TAG_member
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$36, DW_AT_name("pen1pressure")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_pen1pressure")
	.dwattr $C$DW$36, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$36, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("FPGAIOCtrl_BIT")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$37	.dwtag  DW_TAG_member
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$37, DW_AT_name("pen1")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_pen1")
	.dwattr $C$DW$37, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$37, DW_AT_bit_size(0x01)
	.dwattr $C$DW$37, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$37, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$38	.dwtag  DW_TAG_member
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$38, DW_AT_name("pen2")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_pen2")
	.dwattr $C$DW$38, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$38, DW_AT_bit_size(0x01)
	.dwattr $C$DW$38, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$38, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$39	.dwtag  DW_TAG_member
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$39, DW_AT_name("pen3")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_pen3")
	.dwattr $C$DW$39, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$39, DW_AT_bit_size(0x01)
	.dwattr $C$DW$39, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$39, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$40	.dwtag  DW_TAG_member
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$40, DW_AT_name("pen4")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_pen4")
	.dwattr $C$DW$40, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$40, DW_AT_bit_size(0x01)
	.dwattr $C$DW$40, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$40, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$41	.dwtag  DW_TAG_member
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$41, DW_AT_name("rsvd1")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$41, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$41, DW_AT_bit_size(0x04)
	.dwattr $C$DW$41, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$41, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$42	.dwtag  DW_TAG_member
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$42, DW_AT_name("rsvd2")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$42, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$42, DW_AT_bit_size(0x08)
	.dwattr $C$DW$42, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$42, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("FPGAIOCtrl_var")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$43	.dwtag  DW_TAG_member
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$43, DW_AT_name("all")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$43, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$43, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$44	.dwtag  DW_TAG_member
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$44, DW_AT_name("bit")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$44, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$44, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("FPGAIOsCtrl_var")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x05)
$C$DW$45	.dwtag  DW_TAG_member
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$45, DW_AT_name("cmd")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$45, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$45, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$46	.dwtag  DW_TAG_member
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$46, DW_AT_name("motr12ctrl")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_motr12ctrl")
	.dwattr $C$DW$46, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$46, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$47	.dwtag  DW_TAG_member
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$47, DW_AT_name("motr34ctrl")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_motr34ctrl")
	.dwattr $C$DW$47, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$47, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$48	.dwtag  DW_TAG_member
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$48, DW_AT_name("motr56ctrl")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_motr56ctrl")
	.dwattr $C$DW$48, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$48, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$49	.dwtag  DW_TAG_member
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$49, DW_AT_name("pen1234ctrl")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_pen1234ctrl")
	.dwattr $C$DW$49, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$49, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("FpgaConfig1_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$50	.dwtag  DW_TAG_member
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$50, DW_AT_name("pen1outmode")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_pen1outmode")
	.dwattr $C$DW$50, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$50, DW_AT_bit_size(0x01)
	.dwattr $C$DW$50, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$50, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$51	.dwtag  DW_TAG_member
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$51, DW_AT_name("pen2outmode")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_pen2outmode")
	.dwattr $C$DW$51, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$51, DW_AT_bit_size(0x01)
	.dwattr $C$DW$51, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$51, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$52	.dwtag  DW_TAG_member
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$52, DW_AT_name("pen3outmode")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_pen3outmode")
	.dwattr $C$DW$52, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$52, DW_AT_bit_size(0x01)
	.dwattr $C$DW$52, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$52, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$53	.dwtag  DW_TAG_member
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$53, DW_AT_name("pen4outmode")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_pen4outmode")
	.dwattr $C$DW$53, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$53, DW_AT_bit_size(0x01)
	.dwattr $C$DW$53, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$53, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$54	.dwtag  DW_TAG_member
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$54, DW_AT_name("rsvd")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$54, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$54, DW_AT_bit_size(0x04)
	.dwattr $C$DW$54, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$54, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$55	.dwtag  DW_TAG_member
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$55, DW_AT_name("Enconder1Upcount")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_Enconder1Upcount")
	.dwattr $C$DW$55, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$55, DW_AT_bit_size(0x01)
	.dwattr $C$DW$55, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$55, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$56	.dwtag  DW_TAG_member
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$56, DW_AT_name("Enconder2Upcount")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_Enconder2Upcount")
	.dwattr $C$DW$56, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$56, DW_AT_bit_size(0x01)
	.dwattr $C$DW$56, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$56, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$57	.dwtag  DW_TAG_member
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$57, DW_AT_name("Enconder3Upcount")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_Enconder3Upcount")
	.dwattr $C$DW$57, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$57, DW_AT_bit_size(0x01)
	.dwattr $C$DW$57, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$57, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$58	.dwtag  DW_TAG_member
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$58, DW_AT_name("Enconder4Upcount")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_Enconder4Upcount")
	.dwattr $C$DW$58, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$58, DW_AT_bit_size(0x01)
	.dwattr $C$DW$58, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$58, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$59	.dwtag  DW_TAG_member
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$59, DW_AT_name("Enconder5Upcount")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_Enconder5Upcount")
	.dwattr $C$DW$59, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$59, DW_AT_bit_size(0x01)
	.dwattr $C$DW$59, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$59, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$60	.dwtag  DW_TAG_member
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$60, DW_AT_name("Enconder6Upcount")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_Enconder6Upcount")
	.dwattr $C$DW$60, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$60, DW_AT_bit_size(0x01)
	.dwattr $C$DW$60, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$60, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$61	.dwtag  DW_TAG_member
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$61, DW_AT_name("xtupulse")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_xtupulse")
	.dwattr $C$DW$61, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$61, DW_AT_bit_size(0x01)
	.dwattr $C$DW$61, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$61, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$62	.dwtag  DW_TAG_member
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$62, DW_AT_name("xtudir")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_xtudir")
	.dwattr $C$DW$62, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$62, DW_AT_bit_size(0x01)
	.dwattr $C$DW$62, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$62, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("FpgaConfig1_var")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$63	.dwtag  DW_TAG_member
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$63, DW_AT_name("all")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$63, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$63, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$64	.dwtag  DW_TAG_member
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$64, DW_AT_name("bit")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$64, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$64, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("FpgaConfig2_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$65	.dwtag  DW_TAG_member
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$65, DW_AT_name("rsvd1")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$65, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$65, DW_AT_bit_size(0x08)
	.dwattr $C$DW$65, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$65, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$66	.dwtag  DW_TAG_member
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$66, DW_AT_name("rsvd2")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$66, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$66, DW_AT_bit_size(0x02)
	.dwattr $C$DW$66, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$66, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$67	.dwtag  DW_TAG_member
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$67, DW_AT_name("Motor6Mode")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_Motor6Mode")
	.dwattr $C$DW$67, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$67, DW_AT_bit_size(0x01)
	.dwattr $C$DW$67, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$67, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$68	.dwtag  DW_TAG_member
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$68, DW_AT_name("Motor5Mode")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_Motor5Mode")
	.dwattr $C$DW$68, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$68, DW_AT_bit_size(0x01)
	.dwattr $C$DW$68, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$68, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$69	.dwtag  DW_TAG_member
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$69, DW_AT_name("Motor4Mode")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_Motor4Mode")
	.dwattr $C$DW$69, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$69, DW_AT_bit_size(0x01)
	.dwattr $C$DW$69, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$69, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$70	.dwtag  DW_TAG_member
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$70, DW_AT_name("Motor3Mode")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_Motor3Mode")
	.dwattr $C$DW$70, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$70, DW_AT_bit_size(0x01)
	.dwattr $C$DW$70, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$70, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$71	.dwtag  DW_TAG_member
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$71, DW_AT_name("Motor2Mode")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_Motor2Mode")
	.dwattr $C$DW$71, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$71, DW_AT_bit_size(0x01)
	.dwattr $C$DW$71, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$71, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$72	.dwtag  DW_TAG_member
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$72, DW_AT_name("Motor1Mode")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_Motor1Mode")
	.dwattr $C$DW$72, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$72, DW_AT_bit_size(0x01)
	.dwattr $C$DW$72, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$72, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("FpgaConfig2_var")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$73	.dwtag  DW_TAG_member
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$73, DW_AT_name("all")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$73, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$73, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$74	.dwtag  DW_TAG_member
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$74, DW_AT_name("bit")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$74, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$74, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("Motionstartcmd_BIT")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$75	.dwtag  DW_TAG_member
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$75, DW_AT_name("XYZstart")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_XYZstart")
	.dwattr $C$DW$75, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$75, DW_AT_bit_size(0x01)
	.dwattr $C$DW$75, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$75, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$76	.dwtag  DW_TAG_member
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$76, DW_AT_name("rev1")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_rev1")
	.dwattr $C$DW$76, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$76, DW_AT_bit_size(0x01)
	.dwattr $C$DW$76, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$76, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$77	.dwtag  DW_TAG_member
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$77, DW_AT_name("UVWstart")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_UVWstart")
	.dwattr $C$DW$77, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$77, DW_AT_bit_size(0x01)
	.dwattr $C$DW$77, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$77, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$78	.dwtag  DW_TAG_member
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$78, DW_AT_name("JKLMstart")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_JKLMstart")
	.dwattr $C$DW$78, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$78, DW_AT_bit_size(0x01)
	.dwattr $C$DW$78, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$78, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$79	.dwtag  DW_TAG_member
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$79, DW_AT_name("ReStartSacc")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_ReStartSacc")
	.dwattr $C$DW$79, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$79, DW_AT_bit_size(0x01)
	.dwattr $C$DW$79, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$79, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$80	.dwtag  DW_TAG_member
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$80, DW_AT_name("SelSacc")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_SelSacc")
	.dwattr $C$DW$80, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$80, DW_AT_bit_size(0x01)
	.dwattr $C$DW$80, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$80, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$81	.dwtag  DW_TAG_member
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$81, DW_AT_name("plstrig_en")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$81, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$81, DW_AT_bit_size(0x01)
	.dwattr $C$DW$81, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$81, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$82	.dwtag  DW_TAG_member
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$82, DW_AT_name("acctrig_en")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_acctrig_en")
	.dwattr $C$DW$82, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$82, DW_AT_bit_size(0x01)
	.dwattr $C$DW$82, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$82, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$83	.dwtag  DW_TAG_member
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$83, DW_AT_name("rsvd")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$83, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$83, DW_AT_bit_size(0x08)
	.dwattr $C$DW$83, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$83, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("Motionstartcmd_var")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$84	.dwtag  DW_TAG_member
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$84, DW_AT_name("all")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$84, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$84, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$85	.dwtag  DW_TAG_member
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$85, DW_AT_name("bit")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$85, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$85, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$44	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$44, DW_AT_name("Motionvar_block")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x6a)
$C$DW$86	.dwtag  DW_TAG_member
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$86, DW_AT_name("cmd")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$86, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$86, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$87	.dwtag  DW_TAG_member
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$87, DW_AT_name("maxvel")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_maxvel")
	.dwattr $C$DW$87, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$87, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$88	.dwtag  DW_TAG_member
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$88, DW_AT_name("revervel")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_revervel")
	.dwattr $C$DW$88, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$88, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$89	.dwtag  DW_TAG_member
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$89, DW_AT_name("arcx0")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_arcx0")
	.dwattr $C$DW$89, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$89, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$90	.dwtag  DW_TAG_member
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$90, DW_AT_name("arcy0")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_arcy0")
	.dwattr $C$DW$90, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$90, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$91	.dwtag  DW_TAG_member
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$91, DW_AT_name("arcxe")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_arcxe")
	.dwattr $C$DW$91, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$91, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$92	.dwtag  DW_TAG_member
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$92, DW_AT_name("arcye")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_arcye")
	.dwattr $C$DW$92, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$92, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$93	.dwtag  DW_TAG_member
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$93, DW_AT_name("dtx")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_dtx")
	.dwattr $C$DW$93, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$93, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$94	.dwtag  DW_TAG_member
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$94, DW_AT_name("dty")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_dty")
	.dwattr $C$DW$94, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$94, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$95	.dwtag  DW_TAG_member
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$95, DW_AT_name("dtz")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_dtz")
	.dwattr $C$DW$95, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$95, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$96	.dwtag  DW_TAG_member
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$96, DW_AT_name("arcs")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$96, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$96, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$97	.dwtag  DW_TAG_member
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$97, DW_AT_name("dtU")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_dtU")
	.dwattr $C$DW$97, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$97, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$98	.dwtag  DW_TAG_member
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$98, DW_AT_name("dtV")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_dtV")
	.dwattr $C$DW$98, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$98, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$99	.dwtag  DW_TAG_member
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$99, DW_AT_name("dtW")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_dtW")
	.dwattr $C$DW$99, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$99, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$100	.dwtag  DW_TAG_member
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$100, DW_AT_name("saccfirstPx")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_saccfirstPx")
	.dwattr $C$DW$100, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$100, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$101	.dwtag  DW_TAG_member
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$101, DW_AT_name("saccfirstPy")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_saccfirstPy")
	.dwattr $C$DW$101, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$101, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$102	.dwtag  DW_TAG_member
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$102, DW_AT_name("sacc_f")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_sacc_f")
	.dwattr $C$DW$102, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$102, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$103	.dwtag  DW_TAG_member
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$103, DW_AT_name("maxacc")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_maxacc")
	.dwattr $C$DW$103, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$103, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$104	.dwtag  DW_TAG_member
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$104, DW_AT_name("acc")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$104, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$104, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$105	.dwtag  DW_TAG_member
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$105, DW_AT_name("vv0")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_vv0")
	.dwattr $C$DW$105, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$105, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$106	.dwtag  DW_TAG_member
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$106, DW_AT_name("arc_r")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_arc_r")
	.dwattr $C$DW$106, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$106, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$107	.dwtag  DW_TAG_member
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$107, DW_AT_name("plstrig_en")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$107, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$107, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$108	.dwtag  DW_TAG_member
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$108, DW_AT_name("dtXYZLen")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_dtXYZLen")
	.dwattr $C$DW$108, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$108, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$109	.dwtag  DW_TAG_member
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$109, DW_AT_name("bbixy")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_bbixy")
	.dwattr $C$DW$109, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$109, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$110	.dwtag  DW_TAG_member
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$110, DW_AT_name("bbixy_b")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_bbixy_b")
	.dwattr $C$DW$110, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$110, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$111	.dwtag  DW_TAG_member
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$111, DW_AT_name("PathCutVel")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_PathCutVel")
	.dwattr $C$DW$111, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$111, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$112	.dwtag  DW_TAG_member
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$112, DW_AT_name("LASER_PWR")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_LASER_PWR")
	.dwattr $C$DW$112, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$112, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$113	.dwtag  DW_TAG_member
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$113, DW_AT_name("CutterPressures")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_CutterPressures")
	.dwattr $C$DW$113, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$113, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$114	.dwtag  DW_TAG_member
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$114, DW_AT_name("Pen4AndFPGAConfig")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_Pen4AndFPGAConfig")
	.dwattr $C$DW$114, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$114, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$115	.dwtag  DW_TAG_member
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$115, DW_AT_name("FPGAIOsCtrl")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_FPGAIOsCtrl")
	.dwattr $C$DW$115, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$115, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$116	.dwtag  DW_TAG_member
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$116, DW_AT_name("InterpolateCtr")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_InterpolateCtr")
	.dwattr $C$DW$116, DW_AT_data_member_location[DW_OP_plus_uconst 0x43]
	.dwattr $C$DW$116, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$117	.dwtag  DW_TAG_member
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$117, DW_AT_name("AbsX")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_AbsX")
	.dwattr $C$DW$117, DW_AT_data_member_location[DW_OP_plus_uconst 0x44]
	.dwattr $C$DW$117, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$118	.dwtag  DW_TAG_member
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$118, DW_AT_name("AbsY")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_AbsY")
	.dwattr $C$DW$118, DW_AT_data_member_location[DW_OP_plus_uconst 0x46]
	.dwattr $C$DW$118, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$119	.dwtag  DW_TAG_member
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$119, DW_AT_name("AbsZ")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_AbsZ")
	.dwattr $C$DW$119, DW_AT_data_member_location[DW_OP_plus_uconst 0x48]
	.dwattr $C$DW$119, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$120	.dwtag  DW_TAG_member
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$120, DW_AT_name("AbsU")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_AbsU")
	.dwattr $C$DW$120, DW_AT_data_member_location[DW_OP_plus_uconst 0x4a]
	.dwattr $C$DW$120, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$121	.dwtag  DW_TAG_member
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$121, DW_AT_name("AbsV")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_AbsV")
	.dwattr $C$DW$121, DW_AT_data_member_location[DW_OP_plus_uconst 0x4c]
	.dwattr $C$DW$121, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$122	.dwtag  DW_TAG_member
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$122, DW_AT_name("AbsW")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_AbsW")
	.dwattr $C$DW$122, DW_AT_data_member_location[DW_OP_plus_uconst 0x4e]
	.dwattr $C$DW$122, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$123	.dwtag  DW_TAG_member
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$123, DW_AT_name("MachineLen")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$123, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$123, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$124	.dwtag  DW_TAG_member
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$124, DW_AT_name("MachineWide")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$124, DW_AT_data_member_location[DW_OP_plus_uconst 0x52]
	.dwattr $C$DW$124, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$125	.dwtag  DW_TAG_member
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$125, DW_AT_name("MachineHigh")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_MachineHigh")
	.dwattr $C$DW$125, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$125, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$126	.dwtag  DW_TAG_member
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$126, DW_AT_name("SpNum")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$126, DW_AT_data_member_location[DW_OP_plus_uconst 0x56]
	.dwattr $C$DW$126, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$127	.dwtag  DW_TAG_member
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$127, DW_AT_name("Vel")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_Vel")
	.dwattr $C$DW$127, DW_AT_data_member_location[DW_OP_plus_uconst 0x58]
	.dwattr $C$DW$127, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$128	.dwtag  DW_TAG_member
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$128, DW_AT_name("bSelLine")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_bSelLine")
	.dwattr $C$DW$128, DW_AT_data_member_location[DW_OP_plus_uconst 0x5a]
	.dwattr $C$DW$128, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$129, DW_AT_name("EmgRev")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_EmgRev")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x5b]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$130, DW_AT_name("Dirrev")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_Dirrev")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x5c]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$131, DW_AT_name("DirX")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_DirX")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x5d]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$132, DW_AT_name("DirY")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_DirY")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x5e]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$133, DW_AT_name("DirZ")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_DirZ")
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x5f]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$134, DW_AT_name("DirU")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_DirU")
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$135, DW_AT_name("DirV")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_DirV")
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x61]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$136, DW_AT_name("DirW")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_DirW")
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x62]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$137, DW_AT_name("Sxy")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_Sxy")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x63]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$138, DW_AT_name("BacklashY")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_BacklashY")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x64]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$139, DW_AT_name("BacklashZ")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_BacklashZ")
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x65]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$140	.dwtag  DW_TAG_member
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$140, DW_AT_name("BacklashU")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_BacklashU")
	.dwattr $C$DW$140, DW_AT_data_member_location[DW_OP_plus_uconst 0x66]
	.dwattr $C$DW$140, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$141, DW_AT_name("BacklashV")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_BacklashV")
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x67]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$142, DW_AT_name("BacklashW")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_BacklashW")
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x68]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$143, DW_AT_name("bSuppress")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_bSuppress")
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x69]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44

$C$DW$144	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$44)

$C$DW$T$132	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$144)


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("Motor12Ctr_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x01)
$C$DW$145	.dwtag  DW_TAG_member
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$145, DW_AT_name("RES1")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_RES1")
	.dwattr $C$DW$145, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$145, DW_AT_bit_size(0x01)
	.dwattr $C$DW$145, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$145, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$146	.dwtag  DW_TAG_member
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$146, DW_AT_name("TL1")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_TL1")
	.dwattr $C$DW$146, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$146, DW_AT_bit_size(0x01)
	.dwattr $C$DW$146, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$146, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$147	.dwtag  DW_TAG_member
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$147, DW_AT_name("CLR1")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_CLR1")
	.dwattr $C$DW$147, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$147, DW_AT_bit_size(0x01)
	.dwattr $C$DW$147, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$147, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$148	.dwtag  DW_TAG_member
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$148, DW_AT_name("SVON1")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_SVON1")
	.dwattr $C$DW$148, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$148, DW_AT_bit_size(0x01)
	.dwattr $C$DW$148, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$148, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$149	.dwtag  DW_TAG_member
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$149, DW_AT_name("RES2")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_RES2")
	.dwattr $C$DW$149, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$149, DW_AT_bit_size(0x01)
	.dwattr $C$DW$149, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$149, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$150	.dwtag  DW_TAG_member
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$150, DW_AT_name("TL2")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_TL2")
	.dwattr $C$DW$150, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$150, DW_AT_bit_size(0x01)
	.dwattr $C$DW$150, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$150, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$151	.dwtag  DW_TAG_member
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$151, DW_AT_name("CLR2")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_CLR2")
	.dwattr $C$DW$151, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$151, DW_AT_bit_size(0x01)
	.dwattr $C$DW$151, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$151, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$152	.dwtag  DW_TAG_member
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$152, DW_AT_name("SVON2")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_SVON2")
	.dwattr $C$DW$152, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$152, DW_AT_bit_size(0x01)
	.dwattr $C$DW$152, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$152, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$153	.dwtag  DW_TAG_member
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$153, DW_AT_name("Reserved")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$153, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$153, DW_AT_bit_size(0x08)
	.dwattr $C$DW$153, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$153, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("Motor12Ctr_var")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x01)
$C$DW$154	.dwtag  DW_TAG_member
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$154, DW_AT_name("all")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$154, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$154, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$155	.dwtag  DW_TAG_member
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$155, DW_AT_name("bit")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$155, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$155, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("Motor34Ctr_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x01)
$C$DW$156	.dwtag  DW_TAG_member
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$156, DW_AT_name("RES3")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_RES3")
	.dwattr $C$DW$156, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$156, DW_AT_bit_size(0x01)
	.dwattr $C$DW$156, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$156, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$157	.dwtag  DW_TAG_member
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$157, DW_AT_name("TL3")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_TL3")
	.dwattr $C$DW$157, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$157, DW_AT_bit_size(0x01)
	.dwattr $C$DW$157, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$157, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$158	.dwtag  DW_TAG_member
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$158, DW_AT_name("CLR3")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_CLR3")
	.dwattr $C$DW$158, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$158, DW_AT_bit_size(0x01)
	.dwattr $C$DW$158, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$158, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$159	.dwtag  DW_TAG_member
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$159, DW_AT_name("SVON3")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_SVON3")
	.dwattr $C$DW$159, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$159, DW_AT_bit_size(0x01)
	.dwattr $C$DW$159, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$159, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$160	.dwtag  DW_TAG_member
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$160, DW_AT_name("RES4")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_RES4")
	.dwattr $C$DW$160, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$160, DW_AT_bit_size(0x01)
	.dwattr $C$DW$160, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$160, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$161	.dwtag  DW_TAG_member
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$161, DW_AT_name("TL4")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_TL4")
	.dwattr $C$DW$161, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$161, DW_AT_bit_size(0x01)
	.dwattr $C$DW$161, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$161, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$162	.dwtag  DW_TAG_member
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$162, DW_AT_name("CLR4")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_CLR4")
	.dwattr $C$DW$162, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$162, DW_AT_bit_size(0x01)
	.dwattr $C$DW$162, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$162, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$163	.dwtag  DW_TAG_member
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$163, DW_AT_name("SVON4")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_SVON4")
	.dwattr $C$DW$163, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$163, DW_AT_bit_size(0x01)
	.dwattr $C$DW$163, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$163, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$164	.dwtag  DW_TAG_member
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$164, DW_AT_name("Reserved")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$164, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$164, DW_AT_bit_size(0x08)
	.dwattr $C$DW$164, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$164, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("Motor34Ctr_var")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x01)
$C$DW$165	.dwtag  DW_TAG_member
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$165, DW_AT_name("all")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$165, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$165, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$166	.dwtag  DW_TAG_member
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$166, DW_AT_name("bit")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$166, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$166, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("Motor56Ctr_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x01)
$C$DW$167	.dwtag  DW_TAG_member
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$167, DW_AT_name("RES5")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_RES5")
	.dwattr $C$DW$167, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$167, DW_AT_bit_size(0x01)
	.dwattr $C$DW$167, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$167, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$168	.dwtag  DW_TAG_member
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$168, DW_AT_name("TL5")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_TL5")
	.dwattr $C$DW$168, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$168, DW_AT_bit_size(0x01)
	.dwattr $C$DW$168, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$168, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$169	.dwtag  DW_TAG_member
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$169, DW_AT_name("CLR5")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_CLR5")
	.dwattr $C$DW$169, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$169, DW_AT_bit_size(0x01)
	.dwattr $C$DW$169, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$169, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$170	.dwtag  DW_TAG_member
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$170, DW_AT_name("SVON5")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_SVON5")
	.dwattr $C$DW$170, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$170, DW_AT_bit_size(0x01)
	.dwattr $C$DW$170, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$170, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$171	.dwtag  DW_TAG_member
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$171, DW_AT_name("RES6")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_RES6")
	.dwattr $C$DW$171, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$171, DW_AT_bit_size(0x01)
	.dwattr $C$DW$171, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$171, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$172	.dwtag  DW_TAG_member
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$172, DW_AT_name("TL6")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_TL6")
	.dwattr $C$DW$172, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$172, DW_AT_bit_size(0x01)
	.dwattr $C$DW$172, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$172, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$173	.dwtag  DW_TAG_member
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$173, DW_AT_name("CLR6")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_CLR6")
	.dwattr $C$DW$173, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$173, DW_AT_bit_size(0x01)
	.dwattr $C$DW$173, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$173, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$174	.dwtag  DW_TAG_member
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$174, DW_AT_name("SVON6")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_SVON6")
	.dwattr $C$DW$174, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$174, DW_AT_bit_size(0x01)
	.dwattr $C$DW$174, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$174, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$175	.dwtag  DW_TAG_member
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$175, DW_AT_name("Reserved")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$175, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$175, DW_AT_bit_size(0x08)
	.dwattr $C$DW$175, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$175, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("Motor56Ctr_var")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x01)
$C$DW$176	.dwtag  DW_TAG_member
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$176, DW_AT_name("all")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$176, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$176, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$177	.dwtag  DW_TAG_member
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$177, DW_AT_name("bit")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$177, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$177, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("Pen4AndConfig_var")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x04)
$C$DW$178	.dwtag  DW_TAG_member
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$178, DW_AT_name("cmd")
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$178, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$178, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$179	.dwtag  DW_TAG_member
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$179, DW_AT_name("pen4pressure")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_pen4pressure")
	.dwattr $C$DW$179, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$179, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$180	.dwtag  DW_TAG_member
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$180, DW_AT_name("FpgaConfig1")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_FpgaConfig1")
	.dwattr $C$DW$180, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$180, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$181	.dwtag  DW_TAG_member
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$181, DW_AT_name("FpgaConfig2")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_FpgaConfig2")
	.dwattr $C$DW$181, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$181, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("PenPressure_BITS")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x01)
$C$DW$182	.dwtag  DW_TAG_member
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$182, DW_AT_name("HLevelTime")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$182, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$182, DW_AT_bit_size(0x07)
	.dwattr $C$DW$182, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$182, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$183, DW_AT_name("FaillingPressure")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_FaillingPressure")
	.dwattr $C$DW$183, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$183, DW_AT_bit_size(0x04)
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$184, DW_AT_name("NormalPressure")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$184, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$184, DW_AT_bit_size(0x05)
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$53, DW_AT_name("PenPressure_var")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x01)
$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$185, DW_AT_name("all")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$186, DW_AT_name("bit")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$64	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)
$C$DW$187	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$63)

$C$DW$188	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$64

$C$DW$T$65	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$T$65, DW_AT_address_class(0x20)


$C$DW$T$81	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$81, DW_AT_language(DW_LANG_C)
$C$DW$189	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$63)

	.dwendtag $C$DW$T$81

$C$DW$T$82	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$T$82, DW_AT_address_class(0x20)

$C$DW$T$83	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$83, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$83, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$83, DW_AT_language(DW_LANG_C)

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("operational_t")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)

$C$DW$T$96	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$96, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$96, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$96, DW_AT_language(DW_LANG_C)

$C$DW$T$95	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$95, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)

$C$DW$T$86	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$86, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)


$C$DW$T$89	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)
$C$DW$190	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$63)

$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$89

$C$DW$T$90	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$T$90, DW_AT_address_class(0x20)

$C$DW$T$126	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$126, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$126, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$126, DW_AT_language(DW_LANG_C)

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)

$C$DW$T$94	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$94, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$94, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$94, DW_AT_language(DW_LANG_C)

$C$DW$T$97	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$97, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$97, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$97, DW_AT_language(DW_LANG_C)


$C$DW$T$98	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$98, DW_AT_language(DW_LANG_C)
$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$63)

$C$DW$193	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$6)

$C$DW$194	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$79)

	.dwendtag $C$DW$T$98

$C$DW$T$99	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$99, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$T$99, DW_AT_address_class(0x20)

$C$DW$T$100	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$100, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$100, DW_AT_language(DW_LANG_C)


$C$DW$T$110	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$110, DW_AT_language(DW_LANG_C)
$C$DW$195	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$63)

$C$DW$196	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$11)

$C$DW$197	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$110

$C$DW$T$111	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$111, DW_AT_address_class(0x20)

$C$DW$T$112	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$112, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$T$112, DW_AT_language(DW_LANG_C)


$C$DW$T$117	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$117, DW_AT_language(DW_LANG_C)
$C$DW$198	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$63)

$C$DW$199	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$6)

$C$DW$200	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$11)

$C$DW$201	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$117

$C$DW$T$118	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$T$117)
	.dwattr $C$DW$T$118, DW_AT_address_class(0x20)

$C$DW$T$119	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$119, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$T$119, DW_AT_language(DW_LANG_C)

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

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("Uint_8")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)


$C$DW$T$19	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x08)
$C$DW$202	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$202, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$55	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$55, DW_AT_address_class(0x20)

$C$DW$203	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$6)

$C$DW$T$71	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$203)

$C$DW$T$72	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$T$72, DW_AT_address_class(0x20)


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x80)
$C$DW$204	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$204, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$93


$C$DW$T$123	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$123, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$123, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$123, DW_AT_byte_size(0x200)
$C$DW$205	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$205, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$123

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$43	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$43, DW_AT_name("I16")
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$61	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$61, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$101	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$101, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$101, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$101, DW_AT_language(DW_LANG_C)

$C$DW$T$40	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$40, DW_AT_name("U16")
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$40, DW_AT_language(DW_LANG_C)

$C$DW$T$24	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$24, DW_AT_name("Uint_16")
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)

$C$DW$206	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$11)

$C$DW$T$69	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$206)

$C$DW$T$70	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$70, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$70, DW_AT_address_class(0x20)

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$42	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$42, DW_AT_name("u16")
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$42, DW_AT_language(DW_LANG_C)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$41	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$41, DW_AT_name("I32")
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$41, DW_AT_language(DW_LANG_C)

$C$DW$T$38	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$38, DW_AT_name("int_32")
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$38, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$37	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$37, DW_AT_name("U32")
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$37, DW_AT_language(DW_LANG_C)

$C$DW$T$36	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$36, DW_AT_name("Uint_32")
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)


$C$DW$T$73	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$73, DW_AT_language(DW_LANG_C)
$C$DW$207	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$6)

$C$DW$208	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$73

$C$DW$T$74	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$T$74, DW_AT_address_class(0x20)

$C$DW$T$75	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$75, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$T$75, DW_AT_language(DW_LANG_C)

$C$DW$T$87	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$87, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$87, DW_AT_address_class(0x20)


$C$DW$T$102	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$102, DW_AT_language(DW_LANG_C)
$C$DW$209	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$63)

$C$DW$210	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$58)

$C$DW$211	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$102

$C$DW$T$103	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$103, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$T$103, DW_AT_address_class(0x20)

$C$DW$T$104	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$104, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)

$C$DW$T$105	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$T$105, DW_AT_address_class(0x20)

$C$DW$T$106	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$106, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$T$106, DW_AT_address_class(0x20)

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

$C$DW$T$39	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$39, DW_AT_name("F32")
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$39, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)


$C$DW$T$113	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$113, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$113, DW_AT_byte_size(0x01)
$C$DW$212	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$212, DW_AT_name("Error_free")
	.dwattr $C$DW$212, DW_AT_const_value(0x00)

$C$DW$213	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$213, DW_AT_name("Error_occurred")
	.dwattr $C$DW$213, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$113

$C$DW$T$114	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$114, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)


$C$DW$T$78	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$78, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x01)
$C$DW$214	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$214, DW_AT_name("Initialisation")
	.dwattr $C$DW$214, DW_AT_const_value(0x00)

$C$DW$215	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$215, DW_AT_name("Disconnected")
	.dwattr $C$DW$215, DW_AT_const_value(0x01)

$C$DW$216	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$216, DW_AT_name("Connecting")
	.dwattr $C$DW$216, DW_AT_const_value(0x02)

$C$DW$217	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$217, DW_AT_name("Preparing")
	.dwattr $C$DW$217, DW_AT_const_value(0x02)

$C$DW$218	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$218, DW_AT_name("Stopped")
	.dwattr $C$DW$218, DW_AT_const_value(0x04)

$C$DW$219	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$219, DW_AT_name("Operational")
	.dwattr $C$DW$219, DW_AT_const_value(0x05)

$C$DW$220	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$220, DW_AT_name("Pre_operational")
	.dwattr $C$DW$220, DW_AT_const_value(0x7f)

$C$DW$221	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$221, DW_AT_name("Unknown_state")
	.dwattr $C$DW$221, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$78

$C$DW$T$79	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$79, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$79, DW_AT_language(DW_LANG_C)


$C$DW$T$92	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$92, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$T$92, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x80)
$C$DW$222	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$222, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$92


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x06)
$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$223, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$224, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$225, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$226, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$227, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$228, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54

$C$DW$T$66	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$66, DW_AT_name("quick_index")
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$66, DW_AT_language(DW_LANG_C)

$C$DW$229	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$66)

$C$DW$T$67	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$229)

$C$DW$T$68	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$T$68, DW_AT_address_class(0x20)


$C$DW$T$120	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$120, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$120, DW_AT_byte_size(0x1756)
$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$230, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$231, DW_AT_name("objdict")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$232, DW_AT_name("PDO_status")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$233, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$234, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$235, DW_AT_name("sendTimer")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$236, DW_AT_name("firstIndex")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$237, DW_AT_name("lastIndex")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$238, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$239, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$240, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$241, DW_AT_name("transfers")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$242, DW_AT_name("nodeState")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$243, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$244, DW_AT_name("initialisation")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$245, DW_AT_name("preOperational")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$246, DW_AT_name("operational")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$247, DW_AT_name("stopped")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$248, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$249, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$250, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$251, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$252, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$253, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$254, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$255, DW_AT_name("heartbeatError")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$256, DW_AT_name("NMTable")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$257, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$258, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$259, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$260, DW_AT_name("nodeguardError")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$261, DW_AT_name("GuardTime")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$262, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$263, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$264, DW_AT_name("syncTimer")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$265, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$266, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$267, DW_AT_name("post_sync")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$268, DW_AT_name("post_TPDO")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$269, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$270, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$271, DW_AT_name("toggle")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$272, DW_AT_name("canHandle")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$273, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$274, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$275, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$276	.dwtag  DW_TAG_member
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$276, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$276, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$276, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$277, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$278, DW_AT_name("dcf_status")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$279, DW_AT_name("dcf_size")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$280	.dwtag  DW_TAG_member
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$280, DW_AT_name("dcf_data")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$280, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$280, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$281, DW_AT_name("error_state")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$282, DW_AT_name("error_history_size")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$283, DW_AT_name("error_number")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$284, DW_AT_name("error_first_element")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$285, DW_AT_name("error_register")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$286, DW_AT_name("error_cobid")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$287, DW_AT_name("error_data")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$288, DW_AT_name("post_emcy")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$120

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)

$C$DW$T$63	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$T$63, DW_AT_address_class(0x20)


$C$DW$T$122	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$122, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$122, DW_AT_byte_size(0x0e)
$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$289, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$290, DW_AT_name("event_timer")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$291, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$292, DW_AT_name("last_message")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$122

$C$DW$T$59	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$59, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)


$C$DW$T$127	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$127, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$127, DW_AT_byte_size(0x222)
$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$293, DW_AT_name("CliServNbr")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$294, DW_AT_name("whoami")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$295, DW_AT_name("state")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$296, DW_AT_name("toggle")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$297, DW_AT_name("abortCode")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$298, DW_AT_name("index")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$299, DW_AT_name("subIndex")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$300, DW_AT_name("count")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$301, DW_AT_name("offset")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$302, DW_AT_name("data")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$303, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$304, DW_AT_name("blksize")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$305, DW_AT_name("ackseq")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$306, DW_AT_name("objsize")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$307, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$308, DW_AT_name("seqno")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$309, DW_AT_name("endfield")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$125)
	.dwattr $C$DW$310, DW_AT_name("rxstep")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$311, DW_AT_name("tmpData")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$312, DW_AT_name("dataType")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$313, DW_AT_name("timer")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$126)
	.dwattr $C$DW$314, DW_AT_name("Callback")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$127

$C$DW$T$76	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$76, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$76, DW_AT_language(DW_LANG_C)


$C$DW$T$77	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x1554)
$C$DW$315	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$315, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$77


$C$DW$T$130	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$130, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$130, DW_AT_byte_size(0x04)
$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$316, DW_AT_name("pSubindex")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$317, DW_AT_name("bSubCount")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$318, DW_AT_name("index")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$130

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("indextable")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$130)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

$C$DW$319	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$56)

$C$DW$T$57	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$319)

$C$DW$T$58	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$T$58, DW_AT_address_class(0x20)


$C$DW$T$107	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)
$C$DW$320	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$11)

$C$DW$321	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$87)

$C$DW$322	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$106)

	.dwendtag $C$DW$T$107

$C$DW$T$108	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$T$108, DW_AT_address_class(0x20)

$C$DW$T$109	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$109, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$T$109, DW_AT_language(DW_LANG_C)


$C$DW$T$131	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$131, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$131, DW_AT_byte_size(0x06)
$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$323, DW_AT_name("bAccessType")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$324, DW_AT_name("bDataType")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$325, DW_AT_name("size")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$326, DW_AT_name("pObject")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$131

$C$DW$T$128	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$128, DW_AT_name("subindex")
	.dwattr $C$DW$T$128, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$T$128, DW_AT_language(DW_LANG_C)

$C$DW$T$129	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$129, DW_AT_type(*$C$DW$T$128)
	.dwattr $C$DW$T$129, DW_AT_address_class(0x20)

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

$C$DW$327	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$327, DW_AT_name("AL")
	.dwattr $C$DW$327, DW_AT_location[DW_OP_reg0]

$C$DW$328	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$328, DW_AT_name("AH")
	.dwattr $C$DW$328, DW_AT_location[DW_OP_reg1]

$C$DW$329	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$329, DW_AT_name("PL")
	.dwattr $C$DW$329, DW_AT_location[DW_OP_reg2]

$C$DW$330	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$330, DW_AT_name("PH")
	.dwattr $C$DW$330, DW_AT_location[DW_OP_reg3]

$C$DW$331	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$331, DW_AT_name("SP")
	.dwattr $C$DW$331, DW_AT_location[DW_OP_reg20]

$C$DW$332	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$332, DW_AT_name("XT")
	.dwattr $C$DW$332, DW_AT_location[DW_OP_reg21]

$C$DW$333	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$333, DW_AT_name("T")
	.dwattr $C$DW$333, DW_AT_location[DW_OP_reg22]

$C$DW$334	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$334, DW_AT_name("ST0")
	.dwattr $C$DW$334, DW_AT_location[DW_OP_reg23]

$C$DW$335	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$335, DW_AT_name("ST1")
	.dwattr $C$DW$335, DW_AT_location[DW_OP_reg24]

$C$DW$336	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$336, DW_AT_name("PC")
	.dwattr $C$DW$336, DW_AT_location[DW_OP_reg25]

$C$DW$337	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$337, DW_AT_name("RPC")
	.dwattr $C$DW$337, DW_AT_location[DW_OP_reg26]

$C$DW$338	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$338, DW_AT_name("FP")
	.dwattr $C$DW$338, DW_AT_location[DW_OP_reg28]

$C$DW$339	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$339, DW_AT_name("DP")
	.dwattr $C$DW$339, DW_AT_location[DW_OP_reg29]

$C$DW$340	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$340, DW_AT_name("SXM")
	.dwattr $C$DW$340, DW_AT_location[DW_OP_reg30]

$C$DW$341	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$341, DW_AT_name("PM")
	.dwattr $C$DW$341, DW_AT_location[DW_OP_reg31]

$C$DW$342	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$342, DW_AT_name("OVM")
	.dwattr $C$DW$342, DW_AT_location[DW_OP_regx 0x20]

$C$DW$343	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$343, DW_AT_name("PAGE0")
	.dwattr $C$DW$343, DW_AT_location[DW_OP_regx 0x21]

$C$DW$344	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$344, DW_AT_name("AMODE")
	.dwattr $C$DW$344, DW_AT_location[DW_OP_regx 0x22]

$C$DW$345	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$345, DW_AT_name("INTM")
	.dwattr $C$DW$345, DW_AT_location[DW_OP_regx 0x23]

$C$DW$346	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$346, DW_AT_name("IFR")
	.dwattr $C$DW$346, DW_AT_location[DW_OP_regx 0x24]

$C$DW$347	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$347, DW_AT_name("IER")
	.dwattr $C$DW$347, DW_AT_location[DW_OP_regx 0x25]

$C$DW$348	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$348, DW_AT_name("V")
	.dwattr $C$DW$348, DW_AT_location[DW_OP_regx 0x26]

$C$DW$349	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$349, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$349, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$350	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$350, DW_AT_name("VOL")
	.dwattr $C$DW$350, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$351	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$351, DW_AT_name("AR0")
	.dwattr $C$DW$351, DW_AT_location[DW_OP_reg4]

$C$DW$352	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$352, DW_AT_name("XAR0")
	.dwattr $C$DW$352, DW_AT_location[DW_OP_reg5]

$C$DW$353	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$353, DW_AT_name("AR1")
	.dwattr $C$DW$353, DW_AT_location[DW_OP_reg6]

$C$DW$354	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$354, DW_AT_name("XAR1")
	.dwattr $C$DW$354, DW_AT_location[DW_OP_reg7]

$C$DW$355	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$355, DW_AT_name("AR2")
	.dwattr $C$DW$355, DW_AT_location[DW_OP_reg8]

$C$DW$356	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$356, DW_AT_name("XAR2")
	.dwattr $C$DW$356, DW_AT_location[DW_OP_reg9]

$C$DW$357	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$357, DW_AT_name("AR3")
	.dwattr $C$DW$357, DW_AT_location[DW_OP_reg10]

$C$DW$358	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$358, DW_AT_name("XAR3")
	.dwattr $C$DW$358, DW_AT_location[DW_OP_reg11]

$C$DW$359	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$359, DW_AT_name("AR4")
	.dwattr $C$DW$359, DW_AT_location[DW_OP_reg12]

$C$DW$360	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$360, DW_AT_name("XAR4")
	.dwattr $C$DW$360, DW_AT_location[DW_OP_reg13]

$C$DW$361	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$361, DW_AT_name("AR5")
	.dwattr $C$DW$361, DW_AT_location[DW_OP_reg14]

$C$DW$362	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$362, DW_AT_name("XAR5")
	.dwattr $C$DW$362, DW_AT_location[DW_OP_reg15]

$C$DW$363	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$363, DW_AT_name("AR6")
	.dwattr $C$DW$363, DW_AT_location[DW_OP_reg16]

$C$DW$364	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$364, DW_AT_name("XAR6")
	.dwattr $C$DW$364, DW_AT_location[DW_OP_reg17]

$C$DW$365	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$365, DW_AT_name("AR7")
	.dwattr $C$DW$365, DW_AT_location[DW_OP_reg18]

$C$DW$366	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$366, DW_AT_name("XAR7")
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg19]

$C$DW$367	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$367, DW_AT_name("R0HL")
	.dwattr $C$DW$367, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$368	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$368, DW_AT_name("R0H")
	.dwattr $C$DW$368, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$369	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$369, DW_AT_name("R1HL")
	.dwattr $C$DW$369, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$370	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$370, DW_AT_name("R1H")
	.dwattr $C$DW$370, DW_AT_location[DW_OP_regx 0x30]

$C$DW$371	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$371, DW_AT_name("R2HL")
	.dwattr $C$DW$371, DW_AT_location[DW_OP_regx 0x33]

$C$DW$372	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$372, DW_AT_name("R2H")
	.dwattr $C$DW$372, DW_AT_location[DW_OP_regx 0x34]

$C$DW$373	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$373, DW_AT_name("R3HL")
	.dwattr $C$DW$373, DW_AT_location[DW_OP_regx 0x37]

$C$DW$374	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$374, DW_AT_name("R3H")
	.dwattr $C$DW$374, DW_AT_location[DW_OP_regx 0x38]

$C$DW$375	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$375, DW_AT_name("R4HL")
	.dwattr $C$DW$375, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$376	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$376, DW_AT_name("R4H")
	.dwattr $C$DW$376, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$377	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$377, DW_AT_name("R5HL")
	.dwattr $C$DW$377, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$378	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$378, DW_AT_name("R5H")
	.dwattr $C$DW$378, DW_AT_location[DW_OP_regx 0x40]

$C$DW$379	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$379, DW_AT_name("R6HL")
	.dwattr $C$DW$379, DW_AT_location[DW_OP_regx 0x43]

$C$DW$380	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$380, DW_AT_name("R6H")
	.dwattr $C$DW$380, DW_AT_location[DW_OP_regx 0x44]

$C$DW$381	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$381, DW_AT_name("R7HL")
	.dwattr $C$DW$381, DW_AT_location[DW_OP_regx 0x47]

$C$DW$382	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$382, DW_AT_name("R7H")
	.dwattr $C$DW$382, DW_AT_location[DW_OP_regx 0x48]

$C$DW$383	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$383, DW_AT_name("RBL")
	.dwattr $C$DW$383, DW_AT_location[DW_OP_regx 0x49]

$C$DW$384	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$384, DW_AT_name("RB")
	.dwattr $C$DW$384, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$385	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$385, DW_AT_name("STFL")
	.dwattr $C$DW$385, DW_AT_location[DW_OP_regx 0x27]

$C$DW$386	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$386, DW_AT_name("STF")
	.dwattr $C$DW$386, DW_AT_location[DW_OP_regx 0x28]

$C$DW$387	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$387, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$387, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

