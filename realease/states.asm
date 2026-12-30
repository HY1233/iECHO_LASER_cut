;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Fri Sep 05 08:52:07 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("proceedEMCY")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_proceedEMCY")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$42)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$111)

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("emergencyInit")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_emergencyInit")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$4


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("emergencyStop")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_emergencyStop")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("proceedNMTstateChange")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_proceedNMTstateChange")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$42)

$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$111)

	.dwendtag $C$DW$8


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("lifeGuardInit")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_lifeGuardInit")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$11


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("lifeGuardStop")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_lifeGuardStop")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$13


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("PDOInit")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_PDOInit")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$15


$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("PDOStop")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_PDOStop")
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$17


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("resetSDO")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_resetSDO")
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$19


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("proceedNODE_GUARD")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_proceedNODE_GUARD")
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$42)

$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$111)

	.dwendtag $C$DW$21


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("startSYNC")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_startSYNC")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$24


$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("stopSYNC")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_stopSYNC")
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external
$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$26


$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("proceedPDO")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_proceedPDO")
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$42)

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$111)

	.dwendtag $C$DW$28


$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("slaveSendBootUp")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_slaveSendBootUp")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external
$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$31


$C$DW$33	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$33, DW_AT_name("proceedSYNC")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_proceedSYNC")
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$33, DW_AT_declaration
	.dwattr $C$DW$33, DW_AT_external
$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$33


$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("proceedSDO")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_proceedSDO")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$35, DW_AT_declaration
	.dwattr $C$DW$35, DW_AT_external
$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$42)

$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$111)

	.dwendtag $C$DW$35


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("masterSendNMTstateChange")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_masterSendNMTstateChange")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
$C$DW$39	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$42)

$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$6)

$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$38

	.sect	".econst:_$P$T2$3"
	.clink
	.align	1
_$P$T2$3:
	.bits	0,16			; _$P$T2$3._csBoot_Up @ 0
	.bits	1,16			; _$P$T2$3._csSDO @ 16
	.bits	1,16			; _$P$T2$3._csEmergency @ 32
	.bits	1,16			; _$P$T2$3._csSYNC @ 48
	.bits	1,16			; _$P$T2$3._csLifeGuard @ 64
	.bits	1,16			; _$P$T2$3._csPDO @ 80
	.bits	0,16			; _$P$T2$3._csLSS @ 96

$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("$P$T2$3")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_$P$T2$3")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _$P$T2$3]

	.sect	".econst:_$P$T3$4"
	.clink
	.align	1
_$P$T3$4:
	.bits	0,16			; _$P$T3$4._csBoot_Up @ 0
	.bits	0,16			; _$P$T3$4._csSDO @ 16
	.bits	0,16			; _$P$T3$4._csEmergency @ 32
	.bits	0,16			; _$P$T3$4._csSYNC @ 48
	.bits	1,16			; _$P$T3$4._csLifeGuard @ 64
	.bits	0,16			; _$P$T3$4._csPDO @ 80
	.bits	1,16			; _$P$T3$4._csLSS @ 96

$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("$P$T3$4")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_$P$T3$4")
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _$P$T3$4]

	.sect	".econst:_$P$T0$1"
	.clink
	.align	1
_$P$T0$1:
	.bits	1,16			; _$P$T0$1._csBoot_Up @ 0
	.bits	0,16			; _$P$T0$1._csSDO @ 16
	.bits	0,16			; _$P$T0$1._csEmergency @ 32
	.bits	0,16			; _$P$T0$1._csSYNC @ 48
	.bits	0,16			; _$P$T0$1._csLifeGuard @ 64
	.bits	0,16			; _$P$T0$1._csPDO @ 80
	.bits	0,16			; _$P$T0$1._csLSS @ 96

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("$P$T0$1")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_$P$T0$1")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$44, DW_AT_location[DW_OP_addr _$P$T0$1]

	.sect	".econst:_$P$T1$2"
	.clink
	.align	1
_$P$T1$2:
	.bits	0,16			; _$P$T1$2._csBoot_Up @ 0
	.bits	1,16			; _$P$T1$2._csSDO @ 16
	.bits	1,16			; _$P$T1$2._csEmergency @ 32
	.bits	1,16			; _$P$T1$2._csSYNC @ 48
	.bits	1,16			; _$P$T1$2._csLifeGuard @ 64
	.bits	0,16			; _$P$T1$2._csPDO @ 80
	.bits	1,16			; _$P$T1$2._csLSS @ 96

$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("$P$T1$2")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_$P$T1$2")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$45, DW_AT_location[DW_OP_addr _$P$T1$2]

	.sect	".econst:_$P$T5$6"
	.clink
	.align	2
_$P$T5$6:
	.bits	384,32			; _$P$T5$6[0] @ 0
	.bits	640,32			; _$P$T5$6[1] @ 32
	.bits	896,32			; _$P$T5$6[2] @ 64
	.bits	1152,32			; _$P$T5$6[3] @ 96

$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("$P$T5$6")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_$P$T5$6")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$136)
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _$P$T5$6]

	.sect	".econst:_$P$T4$5"
	.clink
	.align	2
_$P$T4$5:
	.bits	512,32			; _$P$T4$5[0] @ 0
	.bits	768,32			; _$P$T4$5[1] @ 32
	.bits	1024,32			; _$P$T4$5[2] @ 64
	.bits	1280,32			; _$P$T4$5[3] @ 96

$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("$P$T4$5")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_$P$T4$5")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$136)
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _$P$T4$5]

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/states.if F:/iECHO_LASER_cut/realease/states.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\018522 
	.sect	".text"
	.clink
	.global	_getState

$C$DW$48	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$48, DW_AT_name("getState")
	.dwattr $C$DW$48, DW_AT_low_pc(_getState)
	.dwattr $C$DW$48, DW_AT_high_pc(0x00)
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_getState")
	.dwattr $C$DW$48, DW_AT_external
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$48, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$48, DW_AT_TI_begin_line(0x36)
	.dwattr $C$DW$48, DW_AT_TI_begin_column(0x0d)
	.dwattr $C$DW$48, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 55,column 1,is_stmt,address _getState,isa 0

	.dwfde $C$DW$CIE, _getState
$C$DW$49	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$49, DW_AT_name("d")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$49, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
;  54 | e_nodeState getState(CO_Data* d)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getState                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getState:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _d
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("d")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$50, DW_AT_location[DW_OP_reg0]

        MOVL      ACC,XAR4              ; [CPU_] |55| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 56,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  56 | return d->nodeState;                                                   
;----------------------------------------------------------------------
        ADD       ACC,#2741 << 1        ; [CPU_] |56| 
        MOVL      XAR4,ACC              ; [CPU_] |56| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |56| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 57,column 1,is_stmt,isa 0
$C$DW$51	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$51, DW_AT_low_pc(0x00)
	.dwattr $C$DW$51, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$48, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$48, DW_AT_TI_end_line(0x39)
	.dwattr $C$DW$48, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$48

	.sect	".text"
	.clink
	.global	_canDispatch

$C$DW$52	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$52, DW_AT_name("canDispatch")
	.dwattr $C$DW$52, DW_AT_low_pc(_canDispatch)
	.dwattr $C$DW$52, DW_AT_high_pc(0x00)
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_canDispatch")
	.dwattr $C$DW$52, DW_AT_external
	.dwattr $C$DW$52, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$52, DW_AT_TI_begin_line(0x41)
	.dwattr $C$DW$52, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$52, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 66,column 1,is_stmt,address _canDispatch,isa 0

	.dwfde $C$DW$CIE, _canDispatch
$C$DW$53	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$53, DW_AT_name("d")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$53, DW_AT_location[DW_OP_reg12]

$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_name("m")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$54, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
;  65 | void canDispatch(CO_Data* d, Message *m)  /* Can ·Ö ·¢  ¹ý³Ì Êý¾Ý*/    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _canDispatch                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_canDispatch:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("d")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$55, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _m
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("m")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$56, DW_AT_location[DW_OP_reg14]

;* AH    assigned to _cob_id
$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("cob_id")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$57, DW_AT_location[DW_OP_reg1]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 67,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | UNS16 cob_id = UNS16_LE(m->cob_id); // ´óÐ¡¶Ë ±ä»»                     
;----------------------------------------------------------------------
        MOV       AH,*+XAR5[0]          ; [CPU_] |67| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 68,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
;  68 | switch(cob_id >> 7)                                                    
;  70 |        case SYNC:      //0x01,  bit7=1,nod=0, 0x80 Í¬²½±¨ÎÄ, can be a S
;     | YNC or a EMCY message */                                               
;  71 |                if(cob_id == 0x080)     /* Í¬²½ »ò½ô¼± ±¨ÎÄ ×¨ÓÐ Í¨µÀ */
;  73 |                        if(d->CurrentCommunicationState.csSYNC)         
;  74 |                                proceedSYNC(d); // // ¼ì²â ·¢ËÍ PDO,  ÊÕ
;     | µ½ SYNC , ¼ì²â  ·¢ËÍ Í¬²½ PDO                                          
;  75 |                } else          //0x8x, bit7=1, nod=1~127 ½Úµã½ô¼± ÊÂ¼þ
;     |   EMCY                                                                 
;  76 |                        if(d->CurrentCommunicationState.csEmergency) //
;     | ½Úµã½ô¼± ÊÂ¼þ                                                          
;  77 |                                proceedEMCY(d,m); // »Øµ÷º¯Êý ¿Õ,  ÐÞ¸Ä×
;     | ´Ì¬, µ÷ÓÃ ½ô¼± ´¦Àí º¯Êý                                               
;  78 |                break;                                                  
;  80 |        case PDO1tx: //0x03                                             
;  81 |        case PDO1rx: //0x04                                             
;  82 |        case PDO2tx: //0x05                                             
;  83 |        case PDO2rx: //0x06                                             
;  84 |        case PDO3tx: //0x07                                             
;  85 |        case PDO3rx: //0x08                                             
;  86 |        case PDO4tx: //0x09                                             
;  87 |        case PDO4rx: //0x0A                                             
;  88 |                if (d->CurrentCommunicationState.csPDO)                 
;  89 |                        proceedPDO(d,m); //   ÊÕµ½ PDO  ,  ½« Êý¾Ý Ìî³äµ
;     | ½ CanOpen ÖÐ,Ô¶³Ì PDO ÔÝÊ±²»Ö§³Ö                                       
;  90 |                break;                                                  
;  91 |        case SDOtx: //0x0B SDO Ò»¶ÔÒ»Ó¦´ð , ×¨ÓÐ Í¨µÀ                   
;  92 |        case SDOrx: //0x0C                                              
;  93 |                if (d->CurrentCommunicationState.csSDO)                 
;  94 |                        proceedSDO(d,m); // SDO  Êý¾Ý , Ìî³äµ½ CanOpen Ö
;     | Ð                                                                      
;  95 |                break;                                                  
;  96 |        case NODE_GUARD: // ÐÄÌø   0x0E ½Úµã Æô¶¯,  ÊØ»¤ , .  0x700     
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |68| 
        LSR       AL,7                  ; [CPU_] |68| 
        CMPB      AL,#10                ; [CPU_] |68| 
        B         $C$L1,GT              ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
        CMPB      AL,#3                 ; [CPU_] |68| 
        B         $C$L3,GEQ             ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
        CMPB      AL,#0                 ; [CPU_] |68| 
        B         $C$L6,EQ              ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
        CMPB      AL,#1                 ; [CPU_] |68| 
        B         $C$L4,EQ              ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
        B         $C$L7,UNC             ; [CPU_] |68| 
        ; branch occurs ; [] |68| 
$C$L1:    
        MOV       AH,AL                 ; [CPU_] |68| 
        ADDB      AH,#-11               ; [CPU_] |68| 
        CMPB      AH,#1                 ; [CPU_] |68| 
        B         $C$L2,LOS             ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
        CMPB      AL,#14                ; [CPU_] |68| 
        B         $C$L7,NEQ             ; [CPU_] |68| 
        ; branchcc occurs ; [] |68| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 97,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
;  97 | if (d->CurrentCommunicationState.csLifeGuard) // ½ÓÊÕ, É¾³ý ³¬Ê±, Ö´ÐÐ
;     | ³¬Ê± »Øµ÷º¯Êý,  ²»Ö§³Ö Ô¶ ³Ì                                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |97| 
        ADD       ACC,#5487 << 0        ; [CPU_] |97| 
        MOVL      XAR6,ACC              ; [CPU_] |97| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |97| 
        B         $C$L7,EQ              ; [CPU_] |97| 
        ; branchcc occurs ; [] |97| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 98,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  98 | proceedNODE_GUARD(d,m);  //´¦Àí ½ÓÊÕ ÐÄÌø, ÊÜ csLifeGuard Ó°Ïì , ( Ö÷»ú
;     |  ÎªÔ¶³Ì, ²»Ö§³Ö,) Ö» Ë¢ÐÂ Á¬½Ó±êÖ¾                                     
;  99 | break;                                                                 
; 100 | case NMT: // ×¨ÓÐÍ¨µÀ  0x00,  nMt, cana ²»ÐèÒª´Ó µÄ NMT ÏìÓ¦           
;----------------------------------------------------------------------
$C$DW$58	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$58, DW_AT_low_pc(0x00)
	.dwattr $C$DW$58, DW_AT_name("_proceedNODE_GUARD")
	.dwattr $C$DW$58, DW_AT_TI_call

        LCR       #_proceedNODE_GUARD   ; [CPU_] |98| 
        ; call occurs [#_proceedNODE_GUARD] ; [] |98| 
        B         $C$L7,UNC             ; [CPU_] |98| 
        ; branch occurs ; [] |98| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 93,column 4,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |93| 
        ADD       ACC,#1371 << 2        ; [CPU_] |93| 
        MOVL      XAR6,ACC              ; [CPU_] |93| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |93| 
        B         $C$L7,EQ              ; [CPU_] |93| 
        ; branchcc occurs ; [] |93| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 94,column 5,is_stmt,isa 0
$C$DW$59	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$59, DW_AT_low_pc(0x00)
	.dwattr $C$DW$59, DW_AT_name("_proceedSDO")
	.dwattr $C$DW$59, DW_AT_TI_call

        LCR       #_proceedSDO          ; [CPU_] |94| 
        ; call occurs [#_proceedSDO] ; [] |94| 
        B         $C$L7,UNC             ; [CPU_] |94| 
        ; branch occurs ; [] |94| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 88,column 4,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |88| 
        ADD       ACC,#343 << 4         ; [CPU_] |88| 
        MOVL      XAR6,ACC              ; [CPU_] |88| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |88| 
        B         $C$L7,EQ              ; [CPU_] |88| 
        ; branchcc occurs ; [] |88| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 89,column 5,is_stmt,isa 0
$C$DW$60	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$60, DW_AT_low_pc(0x00)
	.dwattr $C$DW$60, DW_AT_name("_proceedPDO")
	.dwattr $C$DW$60, DW_AT_TI_call

        LCR       #_proceedPDO          ; [CPU_] |89| 
        ; call occurs [#_proceedPDO] ; [] |89| 
        B         $C$L7,UNC             ; [CPU_] |89| 
        ; branch occurs ; [] |89| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 71,column 4,is_stmt,isa 0
        CMPB      AH,#128               ; [CPU_] |71| 
        B         $C$L5,EQ              ; [CPU_] |71| 
        ; branchcc occurs ; [] |71| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 76,column 5,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |76| 
        ADD       ACC,#5485 << 0        ; [CPU_] |76| 
        MOVL      XAR6,ACC              ; [CPU_] |76| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |76| 
        B         $C$L7,EQ              ; [CPU_] |76| 
        ; branchcc occurs ; [] |76| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 77,column 6,is_stmt,isa 0
$C$DW$61	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$61, DW_AT_low_pc(0x00)
	.dwattr $C$DW$61, DW_AT_name("_proceedEMCY")
	.dwattr $C$DW$61, DW_AT_TI_call

        LCR       #_proceedEMCY         ; [CPU_] |77| 
        ; call occurs [#_proceedEMCY] ; [] |77| 
        B         $C$L7,UNC             ; [CPU_] |77| 
        ; branch occurs ; [] |77| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 73,column 5,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |73| 
        ADD       ACC,#2743 << 1        ; [CPU_] |73| 
        MOVL      XAR5,ACC              ; [CPU_] |73| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |73| 
        B         $C$L7,EQ              ; [CPU_] |73| 
        ; branchcc occurs ; [] |73| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 74,column 6,is_stmt,isa 0
$C$DW$62	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$62, DW_AT_low_pc(0x00)
	.dwattr $C$DW$62, DW_AT_name("_proceedSYNC")
	.dwattr $C$DW$62, DW_AT_TI_call

        LCR       #_proceedSYNC         ; [CPU_] |74| 
        ; call occurs [#_proceedSYNC] ; [] |74| 
        B         $C$L7,UNC             ; [CPU_] |74| 
        ; branch occurs ; [] |74| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 101,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 101 | if (*(d->iam_a_slave)) // ±ØÐë ´Ó»ú ²ÅÐÐ                               
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |101| 
        MOVL      XAR6,*+XAR4[AR0]      ; [CPU_] |101| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |101| 
        B         $C$L7,EQ              ; [CPU_] |101| 
        ; branchcc occurs ; [] |101| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 103,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 103 | proceedNMTstateChange(d,m); // ´Ó»ú ÐÞ¸Ä×´Ì¬, slave ½ÓÊÕ  NMT ÏìÓ¦     
; 105 | break;                                                                 
; 106 | #ifdef CO_ENABLE_LSS                                                   
; 107 | case LSS: // ×Ô¶¯ ½Úµã ·Ö, ×¨ÓÐ Í¨µÀ ,                                 
; 108 | if (!d->CurrentCommunicationState.csLSS)break;                         
; 109 | if ((*(d->iam_a_slave)) && cob_id==MLSS_ADRESS)                        
; 111 | proceedLSS_Slave(d,m);                                                 
; 113 | else if(!(*(d->iam_a_slave)) && cob_id==SLSS_ADRESS)                   
; 115 | proceedLSS_Master(d,m);                                                
; 117 | break;                                                                 
; 118 | #endif                                                                 
;----------------------------------------------------------------------
$C$DW$63	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$63, DW_AT_low_pc(0x00)
	.dwattr $C$DW$63, DW_AT_name("_proceedNMTstateChange")
	.dwattr $C$DW$63, DW_AT_TI_call

        LCR       #_proceedNMTstateChange ; [CPU_] |103| 
        ; call occurs [#_proceedNMTstateChange] ; [] |103| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 120,column 1,is_stmt,isa 0
$C$DW$64	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$64, DW_AT_low_pc(0x00)
	.dwattr $C$DW$64, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$52, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$52, DW_AT_TI_end_line(0x78)
	.dwattr $C$DW$52, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$52

	.sect	".text"
	.clink
	.global	_switchCommunicationState

$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("switchCommunicationState")
	.dwattr $C$DW$65, DW_AT_low_pc(_switchCommunicationState)
	.dwattr $C$DW$65, DW_AT_high_pc(0x00)
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_switchCommunicationState")
	.dwattr $C$DW$65, DW_AT_external
	.dwattr $C$DW$65, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$65, DW_AT_TI_begin_line(0x8d)
	.dwattr $C$DW$65, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$65, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 142,column 1,is_stmt,address _switchCommunicationState,isa 0

	.dwfde $C$DW$CIE, _switchCommunicationState
$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_name("d")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$66, DW_AT_location[DW_OP_reg12]

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_name("newCommunicationState")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_newCommunicationState")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$67, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 141 | void switchCommunicationState(CO_Data* d, s_state_communication *newCom
;     | municationState) /* PDOIni, csBoot_Up »á´«ËÍ Can message */            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _switchCommunicationState     FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_switchCommunicationState:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _d
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("d")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$68, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _newCommunicationState
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("newCommunicationState")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_newCommunicationState")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 143 | #ifdef CO_ENABLE_LSS                                                   
; 145 | StartOrStop(csLSS,      startLSS(d),    stopLSS(d)) /* ³õÊ¼ startLss ÎÞ
;     |  can message ·¢ËÍ,Èô csLSS==1, startLSS, ·ñÔò stopLSS,²¢ d->CurrentComm
;     | unicationState.csLSS=0*/                                               
; 146 | #endif                                                                 
;----------------------------------------------------------------------
        MOVL      XAR1,XAR5             ; [CPU_] |142| 
        MOVL      XAR2,XAR4             ; [CPU_] |142| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | StartOrStop(csSDO,      None,           resetSDO(d)) /* ¸´Î» SDO, ÎÞ ca
;     | n message ·¢ËÍ */                                                      
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[1]          ; [CPU_] |147| 
        B         $C$L8,EQ              ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
        MOVL      ACC,XAR2              ; [CPU_] |147| 
        ADD       ACC,#1371 << 2        ; [CPU_] |147| 
        MOVL      XAR4,ACC              ; [CPU_] |147| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |147| 
        B         $C$L9,EQ              ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
$C$L8:    
        MOV       AL,*+XAR1[1]          ; [CPU_] |147| 
        B         $C$L10,NEQ            ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
        MOVL      ACC,XAR2              ; [CPU_] |147| 
        ADD       ACC,#1371 << 2        ; [CPU_] |147| 
        MOVL      XAR4,ACC              ; [CPU_] |147| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |147| 
        CMPB      AL,#1                 ; [CPU_] |147| 
        B         $C$L10,NEQ            ; [CPU_] |147| 
        ; branchcc occurs ; [] |147| 
        MOVL      ACC,XAR2              ; [CPU_] |147| 
        ADD       ACC,#1371 << 2        ; [CPU_] |147| 
        MOVL      XAR4,ACC              ; [CPU_] |147| 
        MOV       *+XAR4[0],#0          ; [CPU_] |147| 
        MOVL      XAR4,XAR2             ; [CPU_] |147| 
$C$DW$70	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$70, DW_AT_low_pc(0x00)
	.dwattr $C$DW$70, DW_AT_name("_resetSDO")
	.dwattr $C$DW$70, DW_AT_TI_call

        LCR       #_resetSDO            ; [CPU_] |147| 
        ; call occurs [#_resetSDO] ; [] |147| 
        B         $C$L10,UNC            ; [CPU_] |147| 
        ; branch occurs ; [] |147| 
$C$L9:    
        MOVL      ACC,XAR2              ; [CPU_] |147| 
        ADD       ACC,#1371 << 2        ; [CPU_] |147| 
        MOVL      XAR4,ACC              ; [CPU_] |147| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |147| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | StartOrStop(csSYNC,     startSYNC(d),           stopSYNC(d)) /* ·¢ËÍ Í¬
;     | ²½ÐÅºÅ , Èô csSYNC==1, startSYNC, ·ñÔò stopSYNC,²¢ d->CurrentCommunicat
;     | ionState.csSYNC=0*/                                                    
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[3]          ; [CPU_] |148| 
        B         $C$L11,EQ             ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
        MOVL      ACC,XAR2              ; [CPU_] |148| 
        ADD       ACC,#2743 << 1        ; [CPU_] |148| 
        MOVL      XAR4,ACC              ; [CPU_] |148| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |148| 
        B         $C$L12,EQ             ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
$C$L11:    
        MOV       AL,*+XAR1[3]          ; [CPU_] |148| 
        B         $C$L13,NEQ            ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
        MOVL      ACC,XAR2              ; [CPU_] |148| 
        ADD       ACC,#2743 << 1        ; [CPU_] |148| 
        MOVL      XAR4,ACC              ; [CPU_] |148| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |148| 
        CMPB      AL,#1                 ; [CPU_] |148| 
        B         $C$L13,NEQ            ; [CPU_] |148| 
        ; branchcc occurs ; [] |148| 
        MOVL      ACC,XAR2              ; [CPU_] |148| 
        ADD       ACC,#2743 << 1        ; [CPU_] |148| 
        MOVL      XAR4,ACC              ; [CPU_] |148| 
        MOV       *+XAR4[0],#0          ; [CPU_] |148| 
        MOVL      XAR4,XAR2             ; [CPU_] |148| 
$C$DW$71	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$71, DW_AT_low_pc(0x00)
	.dwattr $C$DW$71, DW_AT_name("_stopSYNC")
	.dwattr $C$DW$71, DW_AT_TI_call

        LCR       #_stopSYNC            ; [CPU_] |148| 
        ; call occurs [#_stopSYNC] ; [] |148| 
        B         $C$L13,UNC            ; [CPU_] |148| 
        ; branch occurs ; [] |148| 
$C$L12:    
        MOVL      ACC,XAR2              ; [CPU_] |148| 
        ADD       ACC,#2743 << 1        ; [CPU_] |148| 
        MOVL      XAR4,ACC              ; [CPU_] |148| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |148| 
        MOVL      XAR4,XAR2             ; [CPU_] |148| 
$C$DW$72	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$72, DW_AT_low_pc(0x00)
	.dwattr $C$DW$72, DW_AT_name("_startSYNC")
	.dwattr $C$DW$72, DW_AT_TI_call

        LCR       #_startSYNC           ; [CPU_] |148| 
        ; call occurs [#_startSYNC] ; [] |148| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | StartOrStop(csLifeGuard,        lifeGuardInit(d),       lifeGuardStop(d
;     | )) /* ³¬Ê± »Øµ÷, ÅäÖÃ ·¢ËÍ ÐÄÌø  */                                    
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[4]          ; [CPU_] |149| 
        B         $C$L14,EQ             ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
        MOVL      ACC,XAR2              ; [CPU_] |149| 
        ADD       ACC,#5487 << 0        ; [CPU_] |149| 
        MOVL      XAR4,ACC              ; [CPU_] |149| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |149| 
        B         $C$L15,EQ             ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
$C$L14:    
        MOV       AL,*+XAR1[4]          ; [CPU_] |149| 
        B         $C$L16,NEQ            ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
        MOVL      ACC,XAR2              ; [CPU_] |149| 
        ADD       ACC,#5487 << 0        ; [CPU_] |149| 
        MOVL      XAR4,ACC              ; [CPU_] |149| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |149| 
        CMPB      AL,#1                 ; [CPU_] |149| 
        B         $C$L16,NEQ            ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
        MOVL      ACC,XAR2              ; [CPU_] |149| 
        ADD       ACC,#5487 << 0        ; [CPU_] |149| 
        MOVL      XAR4,ACC              ; [CPU_] |149| 
        MOV       *+XAR4[0],#0          ; [CPU_] |149| 
        MOVL      XAR4,XAR2             ; [CPU_] |149| 
$C$DW$73	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$73, DW_AT_low_pc(0x00)
	.dwattr $C$DW$73, DW_AT_name("_lifeGuardStop")
	.dwattr $C$DW$73, DW_AT_TI_call

        LCR       #_lifeGuardStop       ; [CPU_] |149| 
        ; call occurs [#_lifeGuardStop] ; [] |149| 
        B         $C$L16,UNC            ; [CPU_] |149| 
        ; branch occurs ; [] |149| 
$C$L15:    
        MOVL      ACC,XAR2              ; [CPU_] |149| 
        ADD       ACC,#5487 << 0        ; [CPU_] |149| 
        MOVL      XAR4,ACC              ; [CPU_] |149| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |149| 
        MOVL      XAR4,XAR2             ; [CPU_] |149| 
$C$DW$74	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$74, DW_AT_low_pc(0x00)
	.dwattr $C$DW$74, DW_AT_name("_lifeGuardInit")
	.dwattr $C$DW$74, DW_AT_TI_call

        LCR       #_lifeGuardInit       ; [CPU_] |149| 
        ; call occurs [#_lifeGuardInit] ; [] |149| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 150,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | StartOrStop(csEmergency,        emergencyInit(d),       emergencyStop(d
;     | )) /*  setODentry-1003 »Øµ÷, Æô¶¯ ±¨¾¯ ¼ÇÂ¼,  */                       
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[2]          ; [CPU_] |150| 
        B         $C$L17,EQ             ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
        MOVL      ACC,XAR2              ; [CPU_] |150| 
        ADD       ACC,#5485 << 0        ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |150| 
        B         $C$L18,EQ             ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
$C$L17:    
        MOV       AL,*+XAR1[2]          ; [CPU_] |150| 
        B         $C$L19,NEQ            ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
        MOVL      ACC,XAR2              ; [CPU_] |150| 
        ADD       ACC,#5485 << 0        ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |150| 
        CMPB      AL,#1                 ; [CPU_] |150| 
        B         $C$L19,NEQ            ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
        MOVL      ACC,XAR2              ; [CPU_] |150| 
        ADD       ACC,#5485 << 0        ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        MOV       *+XAR4[0],#0          ; [CPU_] |150| 
        MOVL      XAR4,XAR2             ; [CPU_] |150| 
$C$DW$75	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$75, DW_AT_low_pc(0x00)
	.dwattr $C$DW$75, DW_AT_name("_emergencyStop")
	.dwattr $C$DW$75, DW_AT_TI_call

        LCR       #_emergencyStop       ; [CPU_] |150| 
        ; call occurs [#_emergencyStop] ; [] |150| 
        B         $C$L19,UNC            ; [CPU_] |150| 
        ; branch occurs ; [] |150| 
$C$L18:    
        MOVL      ACC,XAR2              ; [CPU_] |150| 
        ADD       ACC,#5485 << 0        ; [CPU_] |150| 
        MOVL      XAR4,ACC              ; [CPU_] |150| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |150| 
        MOVL      XAR4,XAR2             ; [CPU_] |150| 
$C$DW$76	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$76, DW_AT_low_pc(0x00)
	.dwattr $C$DW$76, DW_AT_name("_emergencyInit")
	.dwattr $C$DW$76, DW_AT_TI_call

        LCR       #_emergencyInit       ; [CPU_] |150| 
        ; call occurs [#_emergencyInit] ; [] |150| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | StartOrStop(csPDO,      PDOInit(d),     PDOStop(d)) /* csPDO 0->1: PDOI
;     | nit ´«ËÍ PDO, 1-->0: PDOStop ÎÞ´«ËÍ, */                                
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[5]          ; [CPU_] |151| 
        B         $C$L20,EQ             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
        MOVL      ACC,XAR2              ; [CPU_] |151| 
        ADD       ACC,#343 << 4         ; [CPU_] |151| 
        MOVL      XAR4,ACC              ; [CPU_] |151| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |151| 
        B         $C$L21,EQ             ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
$C$L20:    
        MOV       AL,*+XAR1[5]          ; [CPU_] |151| 
        B         $C$L22,NEQ            ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
        MOVL      ACC,XAR2              ; [CPU_] |151| 
        ADD       ACC,#343 << 4         ; [CPU_] |151| 
        MOVL      XAR4,ACC              ; [CPU_] |151| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |151| 
        CMPB      AL,#1                 ; [CPU_] |151| 
        B         $C$L22,NEQ            ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
        MOVL      ACC,XAR2              ; [CPU_] |151| 
        ADD       ACC,#343 << 4         ; [CPU_] |151| 
        MOVL      XAR4,ACC              ; [CPU_] |151| 
        MOV       *+XAR4[0],#0          ; [CPU_] |151| 
        MOVL      XAR4,XAR2             ; [CPU_] |151| 
$C$DW$77	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$77, DW_AT_low_pc(0x00)
	.dwattr $C$DW$77, DW_AT_name("_PDOStop")
	.dwattr $C$DW$77, DW_AT_TI_call

        LCR       #_PDOStop             ; [CPU_] |151| 
        ; call occurs [#_PDOStop] ; [] |151| 
        B         $C$L22,UNC            ; [CPU_] |151| 
        ; branch occurs ; [] |151| 
$C$L21:    
        MOVL      ACC,XAR2              ; [CPU_] |151| 
        ADD       ACC,#343 << 4         ; [CPU_] |151| 
        MOVL      XAR4,ACC              ; [CPU_] |151| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |151| 
        MOVL      XAR4,XAR2             ; [CPU_] |151| 
$C$DW$78	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$78, DW_AT_low_pc(0x00)
	.dwattr $C$DW$78, DW_AT_name("_PDOInit")
	.dwattr $C$DW$78, DW_AT_TI_call

        LCR       #_PDOInit             ; [CPU_] |151| 
        ; call occurs [#_PDOInit] ; [] |151| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | StartOrStop(csBoot_Up,  None,   slaveSendBootUp(d))/*// csBoot_Up ÓÉ 1
;     | ±ä 0 Ôò·¢ËÍ µÚÒ»¸ö ÐÄÌø slaveSendBootUp  */                            
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[0]          ; [CPU_] |152| 
        B         $C$L23,EQ             ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
        MOVL      ACC,XAR2              ; [CPU_] |152| 
        ADD       ACC,#5483 << 0        ; [CPU_] |152| 
        MOVL      XAR4,ACC              ; [CPU_] |152| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |152| 
        B         $C$L24,EQ             ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
$C$L23:    
        MOV       AL,*+XAR1[0]          ; [CPU_] |152| 
        B         $C$L25,NEQ            ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
        MOVL      ACC,XAR2              ; [CPU_] |152| 
        ADD       ACC,#5483 << 0        ; [CPU_] |152| 
        MOVL      XAR4,ACC              ; [CPU_] |152| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |152| 
        CMPB      AL,#1                 ; [CPU_] |152| 
        B         $C$L25,NEQ            ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
        MOVL      ACC,XAR2              ; [CPU_] |152| 
        ADD       ACC,#5483 << 0        ; [CPU_] |152| 
        MOVL      XAR4,ACC              ; [CPU_] |152| 
        MOV       *+XAR4[0],#0          ; [CPU_] |152| 
        MOVL      XAR4,XAR2             ; [CPU_] |152| 
$C$DW$79	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$79, DW_AT_low_pc(0x00)
	.dwattr $C$DW$79, DW_AT_name("_slaveSendBootUp")
	.dwattr $C$DW$79, DW_AT_TI_call

        LCR       #_slaveSendBootUp     ; [CPU_] |152| 
        ; call occurs [#_slaveSendBootUp] ; [] |152| 
        B         $C$L25,UNC            ; [CPU_] |152| 
        ; branch occurs ; [] |152| 
$C$L24:    
        MOVL      ACC,XAR2              ; [CPU_] |152| 
        ADD       ACC,#5483 << 0        ; [CPU_] |152| 
        MOVL      XAR4,ACC              ; [CPU_] |152| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |152| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 153,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$80	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$80, DW_AT_low_pc(0x00)
	.dwattr $C$DW$80, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$65, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$65, DW_AT_TI_end_line(0x99)
	.dwattr $C$DW$65, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$65

	.sect	".text"
	.clink
	.global	_setState

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("setState")
	.dwattr $C$DW$81, DW_AT_low_pc(_setState)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_setState")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0xa3)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 164,column 1,is_stmt,address _setState,isa 0

	.dwfde $C$DW$CIE, _setState
$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("d")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

$C$DW$83	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$83, DW_AT_name("newState")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_newState")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 163 | UNS8 setState(CO_Data* d, e_nodeState newState)  //csPDO,csSDO,csBoot_U
;     | P,csSYNC ÔÚ switchCommunicationStateÉèÖÃ                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _setState                     FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  7 Auto,  2 SOE     *
;***************************************************************

_setState:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR2   assigned to _d
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("d")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _newState
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("newState")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_newState")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 165 | if(newState != d->nodeState){                                          
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |164| 
        MOVZ      AR6,AL                ; [CPU_] |164| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 166,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | switch( newState ){                                                    
; 167 |         case Initialisation: // ³õÊ¼»¯×´Ì¬ , ÓÐcsBoot_Up can message ·¢
;     | ËÍ                                                                     
; 169 |                 s_state_communication newCommunicationState = {1, 0, 0,
;     |  0, 0, 0, 0}; // Ö» Æô¶¯ csBoot_Up                                     
; 170 |                 d->nodeState = Initialisation;                         
; 171 |                 switchCommunicationState(d, &newCommunicationState); //
;     |  ¸ù¾Ý newCommunicationState ¿ªÆô  ¹Ø±Õ ×Ó¹¦ÄÜ                          
; 174 |                 (*d->initialisation)(d);        // ¿Õº¯Êý, ¾ø¶Ô²»µ÷ÓÃ S
;     | etState  , ÏÖÎª¿Õº¯Êý                                                  
; 182 |         case Pre_operational: // (ÅäÖÃ×´Ì¬) Ô¤Æô¶¯ ×´Ì¬ , ÎÞ can messag
;     | e ·¢ËÍ                                                                 
; 185 |                 s_state_communication newCommunicationState = {0, 1, 1,
;     |  1, 1, 0, 1}; // ¹Ø csBoot_Up,csPDO                                    
; 186 |                 d->nodeState = Pre_operational;                        
; 187 |                 switchCommunicationState(d, &newCommunicationState); //
;     |  csBoot_Up ÓÉ 1 ±ä 0 Ôò·¢ËÍ µÚÒ»¸ö ÐÄÌø                                
; 188 | (*d->preOperational)(d); // ÈôÊÇ Ö÷»ú Ôò ·¢ËÍ ¸´Î» Ó¦ÓÃ²ãÖ¸Áî          
; 190 |         break;                                                         
; 192 |         case Operational: // ²Ù×÷×´Ì¬ , ÓÐ PDO can message ·¢ËÍ        
; 193 |         if(d->nodeState == Initialisation)                             
; 194 |                 return 0xFF; // ³õÊ¼ ²»ÄÜ ÉèÎª ²Ù×÷×´Ì¬                
; 196 |                 // ½øÈë ²Ù×÷×´Ì¬ , Íê³É²Ù×÷Ê± »á»Øµ÷ EnterOperationalSt
;     | ate  Æô¶¯ËùÓÐ ´Ó½Úµã                                                   
; 198 |                 s_state_communication newCommunicationState = {0, 1, 1,
;     |  1, 1, 1, 0}; // ¹Ø csBoot_Up,cs_LSS                                   
; 199 |                 d->nodeState = Operational;                            
; 200 |                 newState = Operational;                                
; 201 |                 switchCommunicationState(d, &newCommunicationState);   
; 202 |                 (*d->operational)(d); // Ê¹ÓÃËùÓÐ ´Ó»ú ½øÈë ²Ù×÷×´Ì¬   
; 204 |         break;                                                         
; 206 |         case Stopped: //Í£Ö¹×´Ì¬, ÎÞ can message ·¢ËÍ                  
; 207 |         if(d->nodeState == Initialisation) return 0xFF;                
; 209 |                 s_state_communication newCommunicationState = {0, 0, 0,
;     |  0, 1, 0, 1}; // ¿ª csLifeGuard,csLSS                                  
; 210 |                 d->nodeState = Stopped;                                
; 211 |                 newState = Stopped;                                    
; 212 |                 switchCommunicationState(d, &newCommunicationState);   
; 213 |                 (*d->stopped)(d); // ¿Õº¯Êý                            
; 215 |         break;                                                         
; 216 |         default:                                                       
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |166| 
        ADD       ACC,#2741 << 1        ; [CPU_] |166| 
        MOVL      XAR4,ACC              ; [CPU_] |166| 
        MOVZ      AR7,AR6               ; [CPU_] |166| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |166| 
        CMPL      ACC,XAR7              ; [CPU_] |166| 
        B         $C$L32,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
        MOV       AL,AR6                ; [CPU_] |166| 
        B         $C$L30,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
        CMPB      AL,#4                 ; [CPU_] |166| 
        B         $C$L28,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
        CMPB      AL,#5                 ; [CPU_] |166| 
        B         $C$L26,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
        CMPB      AL,#127               ; [CPU_] |166| 
        B         $C$L31,EQ             ; [CPU_] |166| 
        ; branchcc occurs ; [] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 217,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 217 | return 0xFF;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |217| 
        B         $C$L33,UNC            ; [CPU_] |217| 
        ; branch occurs ; [] |217| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 193,column 4,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |193| 
        ADD       ACC,#2741 << 1        ; [CPU_] |193| 
        MOVL      XAR4,ACC              ; [CPU_] |193| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |193| 
        B         $C$L27,NEQ            ; [CPU_] |193| 
        ; branchcc occurs ; [] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 194,column 5,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |194| 
        B         $C$L33,UNC            ; [CPU_] |194| 
        ; branch occurs ; [] |194| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 198,column 27,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |198| 
        SUBB      XAR4,#7               ; [CPU_U] |198| 
        MOVZ      AR4,AR4               ; [CPU_] |198| 
        MOVL      XAR7,#_$P$T2$3        ; [CPU_U] |198| 
        RPT       #6
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |198| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 199,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |199| 
        ADD       ACC,#2741 << 1        ; [CPU_] |199| 
        MOVL      XAR4,ACC              ; [CPU_] |199| 
        MOVB      *+XAR4[0],#5,UNC      ; [CPU_] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 201,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |201| 
        SUBB      XAR5,#7               ; [CPU_U] |201| 
        MOVL      XAR4,XAR2             ; [CPU_] |201| 
        MOVZ      AR5,AR5               ; [CPU_] |201| 
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_name("_switchCommunicationState")
	.dwattr $C$DW$86, DW_AT_TI_call

        LCR       #_switchCommunicationState ; [CPU_] |201| 
        ; call occurs [#_switchCommunicationState] ; [] |201| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 202,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |202| 
        ADD       ACC,#2747 << 1        ; [CPU_] |202| 
        MOVL      XAR4,ACC              ; [CPU_] |202| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |202| 
        MOVL      XAR4,XAR2             ; [CPU_] |202| 
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_TI_call
	.dwattr $C$DW$87, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |202| 
        ; call occurs [XAR7] ; [] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 204,column 4,is_stmt,isa 0
        B         $C$L32,UNC            ; [CPU_] |204| 
        ; branch occurs ; [] |204| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 207,column 4,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |207| 
        ADD       ACC,#2741 << 1        ; [CPU_] |207| 
        MOVL      XAR4,ACC              ; [CPU_] |207| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |207| 
        B         $C$L29,NEQ            ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 207,column 39,is_stmt,isa 0
        MOVB      AL,#255               ; [CPU_] |207| 
        B         $C$L33,UNC            ; [CPU_] |207| 
        ; branch occurs ; [] |207| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 209,column 27,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |209| 
        SUBB      XAR4,#7               ; [CPU_U] |209| 
        MOVZ      AR4,AR4               ; [CPU_] |209| 
        MOVL      XAR7,#_$P$T3$4        ; [CPU_U] |209| 
        RPT       #6
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |209| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 210,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |210| 
        ADD       ACC,#2741 << 1        ; [CPU_] |210| 
        MOVL      XAR4,ACC              ; [CPU_] |210| 
        MOVB      *+XAR4[0],#4,UNC      ; [CPU_] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 212,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |212| 
        SUBB      XAR5,#7               ; [CPU_U] |212| 
        MOVL      XAR4,XAR2             ; [CPU_] |212| 
        MOVZ      AR5,AR5               ; [CPU_] |212| 
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_name("_switchCommunicationState")
	.dwattr $C$DW$88, DW_AT_TI_call

        LCR       #_switchCommunicationState ; [CPU_] |212| 
        ; call occurs [#_switchCommunicationState] ; [] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 213,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |213| 
        ADD       ACC,#687 << 3         ; [CPU_] |213| 
        MOVL      XAR4,ACC              ; [CPU_] |213| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |213| 
        MOVL      XAR4,XAR2             ; [CPU_] |213| 
$C$DW$89	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$89, DW_AT_low_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_call
	.dwattr $C$DW$89, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |213| 
        ; call occurs [XAR7] ; [] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 215,column 4,is_stmt,isa 0
        B         $C$L32,UNC            ; [CPU_] |215| 
        ; branch occurs ; [] |215| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 169,column 27,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |169| 
        SUBB      XAR4,#7               ; [CPU_U] |169| 
        MOVZ      AR4,AR4               ; [CPU_] |169| 
        MOVL      XAR7,#_$P$T0$1        ; [CPU_U] |169| 
        RPT       #6
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |169| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 170,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |170| 
        ADD       ACC,#2741 << 1        ; [CPU_] |170| 
        MOVL      XAR4,ACC              ; [CPU_] |170| 
        MOV       *+XAR4[0],#0          ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 171,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |171| 
        SUBB      XAR5,#7               ; [CPU_U] |171| 
        MOVL      XAR4,XAR2             ; [CPU_] |171| 
        MOVZ      AR5,AR5               ; [CPU_] |171| 
$C$DW$90	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$90, DW_AT_low_pc(0x00)
	.dwattr $C$DW$90, DW_AT_name("_switchCommunicationState")
	.dwattr $C$DW$90, DW_AT_TI_call

        LCR       #_switchCommunicationState ; [CPU_] |171| 
        ; call occurs [#_switchCommunicationState] ; [] |171| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 174,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |174| 
        ADD       ACC,#2745 << 1        ; [CPU_] |174| 
        MOVL      XAR4,ACC              ; [CPU_] |174| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |174| 
        MOVL      XAR4,XAR2             ; [CPU_] |174| 
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_call
	.dwattr $C$DW$91, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |174| 
        ; call occurs [XAR7] ; [] |174| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 185,column 27,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |185| 
        SUBB      XAR4,#7               ; [CPU_U] |185| 
        MOVZ      AR4,AR4               ; [CPU_] |185| 
        MOVL      XAR7,#_$P$T1$2        ; [CPU_U] |185| 
        RPT       #6
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 186,column 5,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |186| 
        ADD       ACC,#2741 << 1        ; [CPU_] |186| 
        MOVL      XAR4,ACC              ; [CPU_] |186| 
        MOVB      *+XAR4[0],#127,UNC    ; [CPU_] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 187,column 5,is_stmt,isa 0
        MOVZ      AR5,SP                ; [CPU_] |187| 
        SUBB      XAR5,#7               ; [CPU_U] |187| 
        MOVL      XAR4,XAR2             ; [CPU_] |187| 
        MOVZ      AR5,AR5               ; [CPU_] |187| 
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_name("_switchCommunicationState")
	.dwattr $C$DW$92, DW_AT_TI_call

        LCR       #_switchCommunicationState ; [CPU_] |187| 
        ; call occurs [#_switchCommunicationState] ; [] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 188,column 17,is_stmt,isa 0
        MOVL      ACC,XAR2              ; [CPU_] |188| 
        ADD       ACC,#1373 << 2        ; [CPU_] |188| 
        MOVL      XAR4,ACC              ; [CPU_] |188| 
        MOVL      XAR7,*+XAR4[0]        ; [CPU_] |188| 
        MOVL      XAR4,XAR2             ; [CPU_] |188| 
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_TI_call
	.dwattr $C$DW$93, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |188| 
        ; call occurs [XAR7] ; [] |188| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 224,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | return d->nodeState;                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] |224| 
        ADD       ACC,#2741 << 1        ; [CPU_] |224| 
        MOVL      XAR4,ACC              ; [CPU_] |224| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |224| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 225,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0xe1)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

	.sect	".text"
	.clink
	.global	_getNodeId

$C$DW$95	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$95, DW_AT_name("getNodeId")
	.dwattr $C$DW$95, DW_AT_low_pc(_getNodeId)
	.dwattr $C$DW$95, DW_AT_high_pc(0x00)
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_getNodeId")
	.dwattr $C$DW$95, DW_AT_external
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$95, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$95, DW_AT_TI_begin_line(0xea)
	.dwattr $C$DW$95, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$95, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 235,column 1,is_stmt,address _getNodeId,isa 0

	.dwfde $C$DW$CIE, _getNodeId
$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("d")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 234 | UNS8 getNodeId(CO_Data* d) // È¡ ±¾Éè±¸ ID                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _getNodeId                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_getNodeId:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("d")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 236,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | return *d->bDeviceNodeId;                                              
;----------------------------------------------------------------------
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |236| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 237,column 1,is_stmt,isa 0
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$95, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$95, DW_AT_TI_end_line(0xed)
	.dwattr $C$DW$95, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$95

	.sect	".text"
	.clink
	.global	_setNodeId

$C$DW$99	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$99, DW_AT_name("setNodeId")
	.dwattr $C$DW$99, DW_AT_low_pc(_setNodeId)
	.dwattr $C$DW$99, DW_AT_high_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_setNodeId")
	.dwattr $C$DW$99, DW_AT_external
	.dwattr $C$DW$99, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$99, DW_AT_TI_begin_line(0xf5)
	.dwattr $C$DW$99, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$99, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 246,column 1,is_stmt,address _setNodeId,isa 0

	.dwfde $C$DW$CIE, _setNodeId
$C$DW$100	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$100, DW_AT_name("d")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg12]

$C$DW$101	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$101, DW_AT_name("nodeId")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 245 | void setNodeId(CO_Data* d, UNS8 nodeId) // ÎÞ LSS , ²»»áÉèÖÃ nodeID,  É
;     | èÖÃ ±¾»ú ID                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _setNodeId                    FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_setNodeId:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR4   assigned to _d
$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("d")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg12]

;* T     assigned to _nodeId
$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("nodeId")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_nodeId")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg22]

;* AR7   assigned to _offset
$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("offset")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg18]

;* PH    assigned to _i
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("i")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _offset
$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("offset")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg2]

;* AR0   assigned to _lastIndex
$C$DW$107	.dwtag  DW_TAG_variable
	.dwattr $C$DW$107, DW_AT_name("lastIndex")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg4]

;* PH    assigned to _i
$C$DW$108	.dwtag  DW_TAG_variable
	.dwattr $C$DW$108, DW_AT_name("i")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _offset
$C$DW$109	.dwtag  DW_TAG_variable
	.dwattr $C$DW$109, DW_AT_name("offset")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg2]

;* AR0   assigned to _lastIndex
$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("lastIndex")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$110, DW_AT_location[DW_OP_reg4]

        MOV       T,AL                  ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 247,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | UNS16 offset = d->firstIndex->SDO_SVR; // SDO_SVR(15), Æ«ÒÆ Á¿         
; 249 | #ifdef CO_ENABLE_LSS  // Èô ÔÊÐí LSS, --- Î´ÔÊÐí ,                     
; 250 | d->lss_transfer.nodeID=nodeId;                                         
; 251 | if(nodeId==0xFF){ /* 0xFF ID */                                        
; 252 |       *d->bDeviceNodeId = nodeId; // ÉèÖÃ nodeID                       
; 253 |       return;                                                          
; 255 | else                                                                   
; 256 | #endif                                                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |247| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |247| 
        MOVZ      AR7,*+XAR5[0]         ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 257,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | if(!(nodeId>0 && nodeId<=127)){ /* ID ²»ºÏÒªÇó */                      
; 258 |         MSG_WAR(0x2D01, "Invalid NodeID",nodeId);                      
; 259 |         return;                                                        
; 262 | // SDO ID ÉèÖÃ,ÏÈÑéÖ¤ÊÇ ±¾»ú , µÄ SRV Óë CLT µÄ ID ÉèÖÃ: ÏÈÑéÖ¤ÊÇ ±¾»ú
;     | ÉèÖÃ »ò bDeviceNodeId==0xFF ÎÞÌõ¼þ ÉèÖÃ                                
;----------------------------------------------------------------------
        MOV       AH,T                  ; [CPU_] |257| 
        ADDB      AH,#-1                ; [CPU_] |257| 
        CMPB      AH,#127               ; [CPU_] |257| 
        B         $C$L50,HIS            ; [CPU_] |257| 
        ; branchcc occurs ; [] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 263,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | if(offset){ /* ×ÖµäµÄ ID==bDeviceNodeId Îª±¾»ú ID ÉèÖÃ, »ò bDeviceNodeI
;     | d=0xFF, ÎÞÌõ¼þ Éè ID   */                                              
;----------------------------------------------------------------------
        MOV       AH,AR7                ; [CPU_] 
        B         $C$L37,EQ             ; [CPU_] |263| 
        ; branchcc occurs ; [] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 265,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == 0x600 + *d->bDe
;     | viceNodeId)||(*d->bDeviceNodeId==0xFF)){                               
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        CLRC      SXM                   ; [CPU_] 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |265| 
        MOV       ACC,AL << 2           ; [CPU_] |265| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |265| 
        MOVL      XAR5,ACC              ; [CPU_] |265| 
        MOVZ      AR6,*+XAR6[0]         ; [CPU_] |265| 
        MOVB      ACC,#10               ; [CPU_] |265| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |265| 
        MOVL      XAR5,ACC              ; [CPU_] |265| 
        ADD       AR6,#1536             ; [CPU_] |265| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |265| 
        MOVU      ACC,AR6               ; [CPU_] |265| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |265| 
        B         $C$L34,EQ             ; [CPU_] |265| 
        ; branchcc occurs ; [] |265| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |265| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |265| 
        CMPB      AH,#255               ; [CPU_] |265| 
        B         $C$L35,NEQ            ; [CPU_] |265| 
        ; branchcc occurs ; [] |265| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 267,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | *(UNS32*)d->objdict[offset].pSubindex[1].pObject = 0x600 + nodeId;     
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        MOV       ACC,AL << 2           ; [CPU_] |267| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |267| 
        MOVL      XAR5,ACC              ; [CPU_] |267| 
        MOVB      ACC,#10               ; [CPU_] |267| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |267| 
        MOVL      XAR5,ACC              ; [CPU_] |267| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |267| 
        MOV       AH,#1536              ; [CPU_] |267| 
        ADD       AH,T                  ; [CPU_] |267| 
        MOVU      ACC,AH                ; [CPU_] |267| 
        MOVL      *+XAR5[0],ACC         ; [CPU_] |267| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 270,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | if((*(UNS32*)d->objdict[offset].pSubindex[2].pObject == 0x580 + *d->bDe
;     | viceNodeId)||(*d->bDeviceNodeId==0xFF)){                               
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        MOVL      XAR6,*+XAR4[0]        ; [CPU_] |270| 
        MOV       ACC,AL << 2           ; [CPU_] |270| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |270| 
        MOVL      XAR5,ACC              ; [CPU_] |270| 
        MOVZ      AR6,*+XAR6[0]         ; [CPU_] |270| 
        MOVB      ACC,#16               ; [CPU_] |270| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |270| 
        MOVL      XAR5,ACC              ; [CPU_] |270| 
        ADD       AR6,#1408             ; [CPU_] |270| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |270| 
        MOVU      ACC,AR6               ; [CPU_] |270| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |270| 
        B         $C$L36,EQ             ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |270| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |270| 
        CMPB      AH,#255               ; [CPU_] |270| 
        B         $C$L37,NEQ            ; [CPU_] |270| 
        ; branchcc occurs ; [] |270| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 272,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | *(UNS32*)d->objdict[offset].pSubindex[2].pObject = 0x580 + nodeId;     
; 284 | // RPDO ID ÉèÖÃ,ÏÈÑéÖ¤ÊÇ ±¾»ú                                          
;----------------------------------------------------------------------
        MOV       ACC,AR7 << 2          ; [CPU_] |272| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |272| 
        MOVL      XAR5,ACC              ; [CPU_] |272| 
        MOVB      ACC,#16               ; [CPU_] |272| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |272| 
        MOVL      XAR5,ACC              ; [CPU_] |272| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |272| 
        MOV       AH,#1408              ; [CPU_] |272| 
        ADD       AH,T                  ; [CPU_] |272| 
        MOVU      ACC,AH                ; [CPU_] |272| 
        MOVL      *+XAR5[0],ACC         ; [CPU_] |272| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 286,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 286 | UNS8 i = 0;                                                            
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |286| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 287,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | UNS16 offset = d->firstIndex->PDO_RCV;                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |287| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |287| 
        MOV       PL,*+XAR5[2]          ; [CPU_] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 288,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | UNS16 lastIndex = d->lastIndex->PDO_RCV;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |288| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |288| 
        MOVZ      AR0,*+XAR5[2]         ; [CPU_] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 289,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | UNS32 cobID[] = {0x200, 0x300, 0x400, 0x500};                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |289| 
        SUBB      XAR5,#8               ; [CPU_U] |289| 
        MOVZ      AR5,AR5               ; [CPU_] |289| 
        MOVL      XAR7,#_$P$T4$5        ; [CPU_U] |289| 
        RPT       #7
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 290,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 290 | if( offset ){ // PDO SVR ³õÊ¼»¯ ,200,300,400,500                       
;----------------------------------------------------------------------
        MOV       AH,PL                 ; [CPU_] 
        B         $C$L42,EQ             ; [CPU_] |290| 
        ; branchcc occurs ; [] |290| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 291,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | while( (offset <= lastIndex) && (i < 4)) {                             
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        B         $C$L41,UNC            ; [CPU_] |291| 
        ; branch occurs ; [] |291| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 292,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == cobID[i] + *d->
;     | bDeviceNodeId)||(*d->bDeviceNodeId==0xFF)) // nodid == 0xFF ÔòÐèÖØÉè   
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |292| 
        SUBB      XAR5,#8               ; [CPU_U] |292| 
        MOVZ      AR6,AR5               ; [CPU_] |292| 
        MOVZ      AR7,PL                ; [CPU_] |292| 
        MOV       AL,PH                 ; [CPU_] 
        MOV       ACC,AL << 1           ; [CPU_] |292| 
        ADDL      XAR6,ACC              ; [CPU_] |292| 
        MOV       ACC,AR7 << 2          ; [CPU_] |292| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |292| 
        MOVL      XAR5,ACC              ; [CPU_] |292| 
        MOVB      ACC,#10               ; [CPU_] |292| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |292| 
        MOVL      XAR5,ACC              ; [CPU_] |292| 
        MOVL      XAR7,*+XAR5[0]        ; [CPU_] |292| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |292| 
        MOVL      ACC,*+XAR7[0]         ; [CPU_] |292| 
        MOVZ      AR7,*+XAR5[0]         ; [CPU_] |292| 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |292| 
        CMPL      ACC,XAR7              ; [CPU_] |292| 
        B         $C$L39,EQ             ; [CPU_] |292| 
        ; branchcc occurs ; [] |292| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |292| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |292| 
        CMPB      AH,#255               ; [CPU_] |292| 
        B         $C$L40,NEQ            ; [CPU_] |292| 
        ; branchcc occurs ; [] |292| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 293,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | *(UNS32*)d->objdict[offset].pSubindex[1].pObject = cobID[i] + nodeId; /
;     | / ÉèÖÃ nod_id                                                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |293| 
        SUBB      XAR5,#8               ; [CPU_U] |293| 
        MOVZ      AR5,AR5               ; [CPU_] |293| 
        MOV       AL,PH                 ; [CPU_] 
        MOVZ      AR7,T                 ; [CPU_] |293| 
        MOV       ACC,AL << 1           ; [CPU_] |293| 
        ADDL      XAR5,ACC              ; [CPU_] |293| 
        MOVZ      AR6,PL                ; [CPU_] |293| 
        MOVL      ACC,XAR7              ; [CPU_] |293| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |293| 
        MOVL      XAR7,ACC              ; [CPU_] |293| 
        MOV       ACC,AR6 << 2          ; [CPU_] |293| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |293| 
        MOVL      XAR5,ACC              ; [CPU_] |293| 
        MOVB      ACC,#10               ; [CPU_] |293| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |293| 
        MOVL      XAR5,ACC              ; [CPU_] |293| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |293| 
        MOVL      *+XAR5[0],XAR7        ; [CPU_] |293| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 294,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | i ++;                                                                  
;----------------------------------------------------------------------
        MOV       AL,PH                 ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |294| 
        MOV       PH,AL                 ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 295,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | offset ++;                                                             
; 299 | // TPDO ID ÉèÖÃ ,ÏÈÑéÖ¤ÊÇ ±¾»ú                                         
; 302 | UNS8 i = 0;                                                            
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |295| 
        MOV       PL,AL                 ; [CPU_] |295| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 291,column 14,is_stmt,isa 0
        MOV       AH,AR0                ; [CPU_] 
        CMP       AH,PL                 ; [CPU_] |291| 
        B         $C$L42,LO             ; [CPU_] |291| 
        ; branchcc occurs ; [] |291| 
        MOV       AH,PH                 ; [CPU_] 
        CMPB      AH,#4                 ; [CPU_] |291| 
        B         $C$L38,LO             ; [CPU_] |291| 
        ; branchcc occurs ; [] |291| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 303,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 303 | UNS16 offset = d->firstIndex->PDO_TRS;                                 
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |303| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |303| 
        MOV       PL,*+XAR5[4]          ; [CPU_] |303| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 304,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 304 | UNS16 lastIndex = d->lastIndex->PDO_TRS;                               
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |304| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |304| 
        MOVZ      AR0,*+XAR5[4]         ; [CPU_] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 305,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | UNS32 cobID[] = {0x180, 0x280, 0x380, 0x480};                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |305| 
        SUBB      XAR5,#8               ; [CPU_U] |305| 
        MOVZ      AR5,AR5               ; [CPU_] |305| 
        MOVL      XAR7,#_$P$T5$6        ; [CPU_U] |305| 
        RPT       #7
||     PREAD     *XAR5++,*XAR7         ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 306,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 306 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |306| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 307,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | if( offset ) while ((offset <= lastIndex) && (i < 4)) {                
;----------------------------------------------------------------------
        MOV       AH,PL                 ; [CPU_] 
        B         $C$L47,EQ             ; [CPU_] |307| 
        ; branchcc occurs ; [] |307| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 307,column 18,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        B         $C$L46,UNC            ; [CPU_] |307| 
        ; branch occurs ; [] |307| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 308,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 308 | if((*(UNS32*)d->objdict[offset].pSubindex[1].pObject == cobID[i] + *d->
;     | bDeviceNodeId)||(*d->bDeviceNodeId==0xFF))                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |308| 
        SUBB      XAR5,#8               ; [CPU_U] |308| 
        MOVZ      AR6,AR5               ; [CPU_] |308| 
        MOVZ      AR7,PL                ; [CPU_] |308| 
        MOV       AL,PH                 ; [CPU_] 
        MOV       ACC,AL << 1           ; [CPU_] |308| 
        ADDL      XAR6,ACC              ; [CPU_] |308| 
        MOV       ACC,AR7 << 2          ; [CPU_] |308| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |308| 
        MOVL      XAR5,ACC              ; [CPU_] |308| 
        MOVB      ACC,#10               ; [CPU_] |308| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |308| 
        MOVL      XAR5,ACC              ; [CPU_] |308| 
        MOVL      XAR7,*+XAR5[0]        ; [CPU_] |308| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |308| 
        MOVL      ACC,*+XAR7[0]         ; [CPU_] |308| 
        MOVZ      AR7,*+XAR5[0]         ; [CPU_] |308| 
        SUBL      ACC,*+XAR6[0]         ; [CPU_] |308| 
        CMPL      ACC,XAR7              ; [CPU_] |308| 
        B         $C$L44,EQ             ; [CPU_] |308| 
        ; branchcc occurs ; [] |308| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |308| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |308| 
        CMPB      AH,#255               ; [CPU_] |308| 
        B         $C$L45,NEQ            ; [CPU_] |308| 
        ; branchcc occurs ; [] |308| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 309,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | *(UNS32*)d->objdict[offset].pSubindex[1].pObject = cobID[i] + nodeId;  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |309| 
        SUBB      XAR5,#8               ; [CPU_U] |309| 
        MOVZ      AR5,AR5               ; [CPU_] |309| 
        MOV       AL,PH                 ; [CPU_] 
        MOVZ      AR7,T                 ; [CPU_] |309| 
        MOV       ACC,AL << 1           ; [CPU_] |309| 
        ADDL      XAR5,ACC              ; [CPU_] |309| 
        MOVZ      AR6,PL                ; [CPU_] |309| 
        MOVL      ACC,XAR7              ; [CPU_] |309| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |309| 
        MOVL      XAR7,ACC              ; [CPU_] |309| 
        MOV       ACC,AR6 << 2          ; [CPU_] |309| 
        ADDL      ACC,*+XAR4[2]         ; [CPU_] |309| 
        MOVL      XAR5,ACC              ; [CPU_] |309| 
        MOVB      ACC,#10               ; [CPU_] |309| 
        ADDL      ACC,*+XAR5[0]         ; [CPU_] |309| 
        MOVL      XAR5,ACC              ; [CPU_] |309| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |309| 
        MOVL      *+XAR5[0],XAR7        ; [CPU_] |309| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 310,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 310 | i ++;                                                                  
;----------------------------------------------------------------------
        MOV       AL,PH                 ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |310| 
        MOV       PH,AL                 ; [CPU_] |310| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 311,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 311 | offset ++;                                                             
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        ADDB      AL,#1                 ; [CPU_] |311| 
        MOV       PL,AL                 ; [CPU_] |311| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 307,column 25,is_stmt,isa 0
        MOV       AH,AR0                ; [CPU_] 
        CMP       AH,PL                 ; [CPU_] |307| 
        B         $C$L47,LO             ; [CPU_] |307| 
        ; branchcc occurs ; [] |307| 
        MOV       AH,PH                 ; [CPU_] 
        CMPB      AH,#4                 ; [CPU_] |307| 
        B         $C$L43,LO             ; [CPU_] |307| 
        ; branchcc occurs ; [] |307| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 316,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | if((*d->error_cobid == *d->bDeviceNodeId + 0x80)||(*d->bDeviceNodeId==0
;     | xFF))                                                                  
;----------------------------------------------------------------------
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |316| 
        MOVB      AH,#128               ; [CPU_] |316| 
        ADD       AH,*+XAR5[0]          ; [CPU_] |316| 
        MOVZ      AR6,AH                ; [CPU_] |316| 
        MOVL      ACC,XAR4              ; [CPU_] |316| 
        ADD       ACC,#2973 << 1        ; [CPU_] |316| 
        MOVL      XAR5,ACC              ; [CPU_] |316| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |316| 
        MOVL      ACC,XAR6              ; [CPU_] |316| 
        CMPL      ACC,*+XAR5[0]         ; [CPU_] |316| 
        B         $C$L48,EQ             ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |316| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |316| 
        CMPB      AH,#255               ; [CPU_] |316| 
        B         $C$L49,NEQ            ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 317,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | *d->error_cobid = nodeId + 0x80;                                       
;----------------------------------------------------------------------
        MOVB      AH,#128               ; [CPU_] |317| 
        ADD       AH,T                  ; [CPU_] |317| 
        MOVZ      AR6,AH                ; [CPU_] |317| 
        MOVL      ACC,XAR4              ; [CPU_] |317| 
        ADD       ACC,#2973 << 1        ; [CPU_] |317| 
        MOVL      XAR5,ACC              ; [CPU_] |317| 
        MOVL      XAR5,*+XAR5[0]        ; [CPU_] |317| 
        MOVL      *+XAR5[0],XAR6        ; [CPU_] |317| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 320,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | *d->bDeviceNodeId = nodeId; // ×îºóÉè¶¨ nodeId                         
;----------------------------------------------------------------------
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |320| 
        MOV       *+XAR4[0],T           ; [CPU_] |320| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 321,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$99, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$99, DW_AT_TI_end_line(0x141)
	.dwattr $C$DW$99, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$99

	.sect	".text"
	.clink
	.global	__initialisation

$C$DW$112	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$112, DW_AT_name("_initialisation")
	.dwattr $C$DW$112, DW_AT_low_pc(__initialisation)
	.dwattr $C$DW$112, DW_AT_high_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("__initialisation")
	.dwattr $C$DW$112, DW_AT_external
	.dwattr $C$DW$112, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$112, DW_AT_TI_begin_line(0x143)
	.dwattr $C$DW$112, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$112, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 323,column 33,is_stmt,address __initialisation,isa 0

	.dwfde $C$DW$CIE, __initialisation
$C$DW$113	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$113, DW_AT_name("d")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_reg12]


;***************************************************************
;* FNAME: __initialisation              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__initialisation:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 323,column 34,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | void _initialisation(CO_Data* d){} /* ¼´ initialisation, ¿Õº¯Êý   */   
;----------------------------------------------------------------------
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$112, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$112, DW_AT_TI_end_line(0x143)
	.dwattr $C$DW$112, DW_AT_TI_end_column(0x22)
	.dwendentry
	.dwendtag $C$DW$112

	.sect	".text"
	.clink
	.global	__preOperational

$C$DW$115	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$115, DW_AT_name("_preOperational")
	.dwattr $C$DW$115, DW_AT_low_pc(__preOperational)
	.dwattr $C$DW$115, DW_AT_high_pc(0x00)
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("__preOperational")
	.dwattr $C$DW$115, DW_AT_external
	.dwattr $C$DW$115, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$115, DW_AT_TI_begin_line(0x144)
	.dwattr $C$DW$115, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$115, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 324,column 33,is_stmt,address __preOperational,isa 0

	.dwfde $C$DW$CIE, __preOperational
$C$DW$116	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$116, DW_AT_name("d")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg12]


;***************************************************************
;* FNAME: __preOperational              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__preOperational:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _d
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("d")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 324 | void _preOperational(CO_Data* d){ /* ¼´ preOperational, Ô¤Æô¶¯º¯Êý */  
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 325,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | if (!(*(d->iam_a_slave))) //Ö÷ »ú ²Å·¢ ¸´Î» ËùÓÐ node, Ôò·¢ËÍ masterSen
;     | dNMTstateChange ¸Ä±ä×´Ì¬                                               
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |325| 
        MOVL      XAR5,*+XAR4[AR0]      ; [CPU_] |325| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |325| 
        B         $C$L51,NEQ            ; [CPU_] |325| 
        ; branchcc occurs ; [] |325| 
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 328,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | masterSendNMTstateChange (d, 0, NMT_Reset_Node); // Ö÷»ú²Å·¢ËÍ,  ¸´Î»Ó¦
;     | ÓÃ²ã, NMT_Reset_Node = 0x81,                                           
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |328| 
        MOVB      AH,#129               ; [CPU_] |328| 
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_masterSendNMTstateChange")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_masterSendNMTstateChange ; [CPU_] |328| 
        ; call occurs [#_masterSendNMTstateChange] ; [] |328| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 332,column 1,is_stmt,isa 0
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$115, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$115, DW_AT_TI_end_line(0x14c)
	.dwattr $C$DW$115, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$115

	.sect	".text"
	.clink
	.global	__operational

$C$DW$120	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$120, DW_AT_name("_operational")
	.dwattr $C$DW$120, DW_AT_low_pc(__operational)
	.dwattr $C$DW$120, DW_AT_high_pc(0x00)
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("__operational")
	.dwattr $C$DW$120, DW_AT_external
	.dwattr $C$DW$120, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$120, DW_AT_TI_begin_line(0x14d)
	.dwattr $C$DW$120, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$120, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 333,column 30,is_stmt,address __operational,isa 0

	.dwfde $C$DW$CIE, __operational
$C$DW$121	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$121, DW_AT_name("d")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg12]


;***************************************************************
;* FNAME: __operational                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__operational:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 333,column 31,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | void _operational(CO_Data* d){} /* operational º¯Êý, ±» EnterOperationa
;     | lState È¡´ú */                                                         
;----------------------------------------------------------------------
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$120, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$120, DW_AT_TI_end_line(0x14d)
	.dwattr $C$DW$120, DW_AT_TI_end_column(0x1f)
	.dwendentry
	.dwendtag $C$DW$120

	.sect	".text"
	.clink
	.global	__stopped

$C$DW$123	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$123, DW_AT_name("_stopped")
	.dwattr $C$DW$123, DW_AT_low_pc(__stopped)
	.dwattr $C$DW$123, DW_AT_high_pc(0x00)
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("__stopped")
	.dwattr $C$DW$123, DW_AT_external
	.dwattr $C$DW$123, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$123, DW_AT_TI_begin_line(0x14e)
	.dwattr $C$DW$123, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$123, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 334,column 26,is_stmt,address __stopped,isa 0

	.dwfde $C$DW$CIE, __stopped
$C$DW$124	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$124, DW_AT_name("d")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_d")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg12]


;***************************************************************
;* FNAME: __stopped                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__stopped:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/CanOPen/states.c",line 334,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 334 | void _stopped(CO_Data* d){} /* stopped º¯Êý */                         
;----------------------------------------------------------------------
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$123, DW_AT_TI_end_file("F:/iECHO_LASER_cut/CanOPen/states.c")
	.dwattr $C$DW$123, DW_AT_TI_end_line(0x14e)
	.dwattr $C$DW$123, DW_AT_TI_end_column(0x1b)
	.dwendentry
	.dwendtag $C$DW$123

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_proceedEMCY
	.global	_emergencyInit
	.global	_emergencyStop
	.global	_proceedNMTstateChange
	.global	_lifeGuardInit
	.global	_lifeGuardStop
	.global	_PDOInit
	.global	_PDOStop
	.global	_resetSDO
	.global	_proceedNODE_GUARD
	.global	_startSYNC
	.global	_stopSYNC
	.global	_proceedPDO
	.global	_slaveSendBootUp
	.global	_proceedSYNC
	.global	_proceedSDO
	.global	_masterSendNMTstateChange

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$103	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$126	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$126, DW_AT_name("RXSTEP_INIT")
	.dwattr $C$DW$126, DW_AT_const_value(0x00)

$C$DW$127	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$127, DW_AT_name("RXSTEP_STARTED")
	.dwattr $C$DW$127, DW_AT_const_value(0x01)

$C$DW$128	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$128, DW_AT_name("RXSTEP_END")
	.dwattr $C$DW$128, DW_AT_const_value(0x02)

	.dwendtag $C$DW$T$103

$C$DW$T$104	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$104, DW_AT_name("rxStep_t")
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)


$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x0b)
$C$DW$129	.dwtag  DW_TAG_member
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$129, DW_AT_name("cob_id")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_cob_id")
	.dwattr $C$DW$129, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$129, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$130	.dwtag  DW_TAG_member
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$130, DW_AT_name("rtr")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_rtr")
	.dwattr $C$DW$130, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$130, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$131	.dwtag  DW_TAG_member
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$131, DW_AT_name("len")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$131, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$131, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$132	.dwtag  DW_TAG_member
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$132, DW_AT_name("data")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$132, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$132, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$100	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$100, DW_AT_name("Message")
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$100, DW_AT_language(DW_LANG_C)

$C$DW$T$111	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$T$111, DW_AT_address_class(0x20)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x07)
$C$DW$133	.dwtag  DW_TAG_member
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$133, DW_AT_name("csBoot_Up")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_csBoot_Up")
	.dwattr $C$DW$133, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$133, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$134	.dwtag  DW_TAG_member
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$134, DW_AT_name("csSDO")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_csSDO")
	.dwattr $C$DW$134, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$134, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$135	.dwtag  DW_TAG_member
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$135, DW_AT_name("csEmergency")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_csEmergency")
	.dwattr $C$DW$135, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$135, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$136	.dwtag  DW_TAG_member
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$136, DW_AT_name("csSYNC")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_csSYNC")
	.dwattr $C$DW$136, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$136, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$137	.dwtag  DW_TAG_member
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$137, DW_AT_name("csLifeGuard")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_csLifeGuard")
	.dwattr $C$DW$137, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$137, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$138	.dwtag  DW_TAG_member
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$138, DW_AT_name("csPDO")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_csPDO")
	.dwattr $C$DW$138, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$138, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$139	.dwtag  DW_TAG_member
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$139, DW_AT_name("csLSS")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_csLSS")
	.dwattr $C$DW$139, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$139, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$59	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$59, DW_AT_name("s_state_communication")
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)

$C$DW$T$115	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$115, DW_AT_address_class(0x20)

$C$DW$140	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$59)

$C$DW$T$116	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$140)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x03)
$C$DW$141	.dwtag  DW_TAG_member
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$141, DW_AT_name("errCode")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_errCode")
	.dwattr $C$DW$141, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$141, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$142	.dwtag  DW_TAG_member
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$142, DW_AT_name("errRegMask")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_errRegMask")
	.dwattr $C$DW$142, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$142, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$143	.dwtag  DW_TAG_member
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$143, DW_AT_name("active")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_active")
	.dwattr $C$DW$143, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$143, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$94	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$94, DW_AT_name("s_errors")
	.dwattr $C$DW$T$94, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$94, DW_AT_language(DW_LANG_C)


$C$DW$T$95	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x18)
$C$DW$144	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$144, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$95


$C$DW$T$24	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$24, DW_AT_name("U3_0")
	.dwattr $C$DW$T$24, DW_AT_declaration
	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("U3_0")
	.dwattr $C$DW$T$25, DW_AT_declaration
	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("S3_1")
	.dwattr $C$DW$T$26, DW_AT_declaration
	.dwendtag $C$DW$T$26


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("S3_1")
	.dwattr $C$DW$T$28, DW_AT_declaration
	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("S3_3")
	.dwattr $C$DW$T$29, DW_AT_declaration
	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("S3_3")
	.dwattr $C$DW$T$30, DW_AT_declaration
	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("S3_5")
	.dwattr $C$DW$T$31, DW_AT_declaration
	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_name("S3_7")
	.dwattr $C$DW$T$32, DW_AT_declaration
	.dwendtag $C$DW$T$32

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$43	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)
$C$DW$145	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$42)

$C$DW$146	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$T$43

$C$DW$T$44	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$T$44, DW_AT_address_class(0x20)


$C$DW$T$60	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)
$C$DW$147	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$42)

	.dwendtag $C$DW$T$60

$C$DW$T$61	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$61, DW_AT_address_class(0x20)

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("initialisation_t")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$64, DW_AT_name("operational_t")
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$64, DW_AT_language(DW_LANG_C)

$C$DW$T$75	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$75, DW_AT_name("post_TPDO_t")
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$75, DW_AT_language(DW_LANG_C)

$C$DW$T$74	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$74, DW_AT_name("post_sync_t")
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$74, DW_AT_language(DW_LANG_C)

$C$DW$T$63	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$63, DW_AT_name("preOperational_t")
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)

$C$DW$T$65	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$65, DW_AT_name("stopped_t")
	.dwattr $C$DW$T$65, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$65, DW_AT_language(DW_LANG_C)


$C$DW$T$68	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
$C$DW$148	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$42)

$C$DW$149	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$68

$C$DW$T$69	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$69, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$69, DW_AT_address_class(0x20)

$C$DW$T$105	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$105, DW_AT_name("SDOCallback_t")
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$105, DW_AT_language(DW_LANG_C)

$C$DW$T$70	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$70, DW_AT_name("heartbeatError_t")
	.dwattr $C$DW$T$70, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$70, DW_AT_language(DW_LANG_C)

$C$DW$T$73	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$73, DW_AT_name("nodeguardError_t")
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$73, DW_AT_language(DW_LANG_C)

$C$DW$T$76	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$76, DW_AT_name("post_SlaveBootup_t")
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$76, DW_AT_language(DW_LANG_C)


$C$DW$T$77	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)
$C$DW$150	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$42)

$C$DW$151	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$6)

$C$DW$152	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$58)

	.dwendtag $C$DW$T$77

$C$DW$T$78	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$T$78, DW_AT_address_class(0x20)

$C$DW$T$79	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$79, DW_AT_name("post_SlaveStateChange_t")
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$79, DW_AT_language(DW_LANG_C)


$C$DW$T$89	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)
$C$DW$153	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$42)

$C$DW$154	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$11)

$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$89

$C$DW$T$90	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$T$90, DW_AT_address_class(0x20)

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("storeODSubIndex_t")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)


$C$DW$T$96	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$96, DW_AT_language(DW_LANG_C)
$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$42)

$C$DW$157	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$6)

$C$DW$158	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$11)

$C$DW$159	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$96

$C$DW$T$97	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$97, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$T$97, DW_AT_address_class(0x20)

$C$DW$T$98	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$98, DW_AT_name("post_emcy_t")
	.dwattr $C$DW$T$98, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$T$98, DW_AT_language(DW_LANG_C)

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
$C$DW$160	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$160, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$19

$C$DW$T$34	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$34, DW_AT_address_class(0x20)

$C$DW$161	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$6)

$C$DW$T$50	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$161)

$C$DW$T$51	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$T$51, DW_AT_address_class(0x20)


$C$DW$T$72	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x80)
$C$DW$162	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$162, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$72


$C$DW$T$102	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$102, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x200)
$C$DW$163	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$163, DW_AT_upper_bound(0x1ff)

	.dwendtag $C$DW$T$102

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

$C$DW$T$40	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$40, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$40, DW_AT_address_class(0x20)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$80	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$80, DW_AT_name("CAN_PORT")
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)

$C$DW$164	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$11)

$C$DW$T$48	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$48, DW_AT_type(*$C$DW$164)

$C$DW$T$49	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_address_class(0x20)

$C$DW$T$67	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$67, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)


$C$DW$T$27	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x08)
$C$DW$165	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$165, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$27


$C$DW$T$52	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)
$C$DW$166	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$6)

$C$DW$167	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$52

$C$DW$T$53	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_address_class(0x20)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("valueRangeTest_t")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$66	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$66, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$66, DW_AT_address_class(0x20)


$C$DW$T$81	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$81, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$81, DW_AT_language(DW_LANG_C)
$C$DW$168	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$42)

$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$37)

$C$DW$170	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$6)

	.dwendtag $C$DW$T$81

$C$DW$T$82	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$T$82, DW_AT_address_class(0x20)

$C$DW$T$83	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$83, DW_AT_name("ODCallback_t")
	.dwattr $C$DW$T$83, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$83, DW_AT_language(DW_LANG_C)

$C$DW$T$84	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_address_class(0x20)

$C$DW$T$85	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$T$85, DW_AT_address_class(0x20)

$C$DW$171	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$13)

$C$DW$T$135	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$135, DW_AT_type(*$C$DW$171)


$C$DW$T$136	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$136, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$T$136, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$136, DW_AT_byte_size(0x08)
$C$DW$172	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$172, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$136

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


$C$DW$T$92	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$92, DW_AT_name("enum_errorState")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x01)
$C$DW$173	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$173, DW_AT_name("Error_free")
	.dwattr $C$DW$173, DW_AT_const_value(0x00)

$C$DW$174	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$174, DW_AT_name("Error_occurred")
	.dwattr $C$DW$174, DW_AT_const_value(0x01)

	.dwendtag $C$DW$T$92

$C$DW$T$93	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$93, DW_AT_name("e_errorState")
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)


$C$DW$T$57	.dwtag  DW_TAG_enumeration_type
	.dwattr $C$DW$T$57, DW_AT_name("enum_nodeState")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x01)
$C$DW$175	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$175, DW_AT_name("Initialisation")
	.dwattr $C$DW$175, DW_AT_const_value(0x00)

$C$DW$176	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$176, DW_AT_name("Disconnected")
	.dwattr $C$DW$176, DW_AT_const_value(0x01)

$C$DW$177	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$177, DW_AT_name("Connecting")
	.dwattr $C$DW$177, DW_AT_const_value(0x02)

$C$DW$178	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$178, DW_AT_name("Preparing")
	.dwattr $C$DW$178, DW_AT_const_value(0x02)

$C$DW$179	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$179, DW_AT_name("Stopped")
	.dwattr $C$DW$179, DW_AT_const_value(0x04)

$C$DW$180	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$180, DW_AT_name("Operational")
	.dwattr $C$DW$180, DW_AT_const_value(0x05)

$C$DW$181	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$181, DW_AT_name("Pre_operational")
	.dwattr $C$DW$181, DW_AT_const_value(0x7f)

$C$DW$182	.dwtag  DW_TAG_enumerator
	.dwattr $C$DW$182, DW_AT_name("Unknown_state")
	.dwattr $C$DW$182, DW_AT_const_value(0x0f)

	.dwendtag $C$DW$T$57

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("e_nodeState")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)


$C$DW$T$71	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x80)
$C$DW$183	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$183, DW_AT_upper_bound(0x7f)

	.dwendtag $C$DW$T$71


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("s_quick_index")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x06)
$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$184, DW_AT_name("SDO_SVR")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_SDO_SVR")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$185, DW_AT_name("SDO_CLT")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_SDO_CLT")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$186, DW_AT_name("PDO_RCV")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_PDO_RCV")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$187, DW_AT_name("PDO_RCV_MAP")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_PDO_RCV_MAP")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$188, DW_AT_name("PDO_TRS")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_PDO_TRS")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$189, DW_AT_name("PDO_TRS_MAP")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_PDO_TRS_MAP")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33

$C$DW$T$45	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$45, DW_AT_name("quick_index")
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)

$C$DW$190	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$45)

$C$DW$T$46	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$190)

$C$DW$T$47	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_address_class(0x20)


$C$DW$T$99	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$99, DW_AT_name("struct_CO_Data")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x1756)
$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$191, DW_AT_name("bDeviceNodeId")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_bDeviceNodeId")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$192, DW_AT_name("objdict")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_objdict")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$193, DW_AT_name("PDO_status")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_PDO_status")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$194, DW_AT_name("RxPDO_EventTimers")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_RxPDO_EventTimers")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$195, DW_AT_name("RxPDO_EventTimers_Handler")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_RxPDO_EventTimers_Handler")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$196, DW_AT_name("sendTimer")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_sendTimer")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$197, DW_AT_name("firstIndex")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_firstIndex")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$198, DW_AT_name("lastIndex")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_lastIndex")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$199, DW_AT_name("ObjdictSize")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_ObjdictSize")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$200, DW_AT_name("iam_a_slave")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_iam_a_slave")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$201, DW_AT_name("valueRangeTest")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_valueRangeTest")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$202, DW_AT_name("transfers")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_transfers")
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$203, DW_AT_name("nodeState")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_nodeState")
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x156a]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$204, DW_AT_name("CurrentCommunicationState")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_CurrentCommunicationState")
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x156b]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$205, DW_AT_name("initialisation")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_initialisation")
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x1572]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$206, DW_AT_name("preOperational")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_preOperational")
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x1574]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$207, DW_AT_name("operational")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_operational")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x1576]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$208, DW_AT_name("stopped")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_stopped")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x1578]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$209, DW_AT_name("NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_NMT_Slave_Node_Reset_Callback")
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x157a]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$210, DW_AT_name("NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_NMT_Slave_Communications_Reset_Callback")
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x157c]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$211, DW_AT_name("ConsumerHeartbeatCount")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_ConsumerHeartbeatCount")
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x157e]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$212, DW_AT_name("ConsumerHeartbeatEntries")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_ConsumerHeartbeatEntries")
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x1580]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$213, DW_AT_name("ConsumerHeartBeatTimers")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_ConsumerHeartBeatTimers")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x1582]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$214, DW_AT_name("ProducerHeartBeatTime")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_ProducerHeartBeatTime")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x1584]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$215, DW_AT_name("ProducerHeartBeatTimer")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_ProducerHeartBeatTimer")
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x1586]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$216, DW_AT_name("heartbeatError")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_heartbeatError")
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x1588]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$217, DW_AT_name("NMTable")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_NMTable")
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x158a]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$218, DW_AT_name("NMTNodeIniStep")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_NMTNodeIniStep")
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x160a]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$219, DW_AT_name("GuardTimeTimer")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_GuardTimeTimer")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x168a]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$220, DW_AT_name("LifeTimeTimer")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_LifeTimeTimer")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x168b]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$221, DW_AT_name("nodeguardError")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_nodeguardError")
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x168c]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$222, DW_AT_name("GuardTime")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_GuardTime")
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x168e]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$223, DW_AT_name("LifeTimeFactor")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_LifeTimeFactor")
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x1690]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$224, DW_AT_name("nodeGuardStatus")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_nodeGuardStatus")
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x1692]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$225, DW_AT_name("syncTimer")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_syncTimer")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x1712]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$226, DW_AT_name("COB_ID_Sync")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_COB_ID_Sync")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x1714]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$227, DW_AT_name("Sync_Cycle_Period")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_Sync_Cycle_Period")
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x1716]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$228, DW_AT_name("post_sync")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_post_sync")
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x1718]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$229, DW_AT_name("post_TPDO")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_post_TPDO")
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x171a]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$230, DW_AT_name("post_SlaveBootup")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_post_SlaveBootup")
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x171c]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$231, DW_AT_name("post_SlaveStateChange")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_post_SlaveStateChange")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x171e]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$232, DW_AT_name("toggle")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x1720]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$233, DW_AT_name("canHandle")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_canHandle")
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x1721]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$234, DW_AT_name("scanIndexOD")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_scanIndexOD")
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x1722]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$235, DW_AT_name("storeODSubIndex")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_storeODSubIndex")
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x1724]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$236, DW_AT_name("dcf_odentry")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_dcf_odentry")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x1726]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$237, DW_AT_name("dcf_cursor")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_dcf_cursor")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x1728]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$238, DW_AT_name("dcf_entries_count")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_dcf_entries_count")
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x172a]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$239, DW_AT_name("dcf_status")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_dcf_status")
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x172c]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$240, DW_AT_name("dcf_size")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_dcf_size")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x172e]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$241, DW_AT_name("dcf_data")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_dcf_data")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x1730]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$242, DW_AT_name("error_state")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_error_state")
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x1732]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$243, DW_AT_name("error_history_size")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_error_history_size")
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x1733]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$244, DW_AT_name("error_number")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_error_number")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x1734]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$245, DW_AT_name("error_first_element")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_error_first_element")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x1736]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$246, DW_AT_name("error_register")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_error_register")
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x1738]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$247, DW_AT_name("error_cobid")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_error_cobid")
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x173a]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$248, DW_AT_name("error_data")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_error_data")
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x173c]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$249, DW_AT_name("post_emcy")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_post_emcy")
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x1754]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99

$C$DW$T$41	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$41, DW_AT_name("CO_Data")
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$T$41, DW_AT_language(DW_LANG_C)

$C$DW$T$42	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$42, DW_AT_address_class(0x20)


$C$DW$T$101	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$101, DW_AT_name("struct_s_PDO_status")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x0e)
$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$250, DW_AT_name("transmit_type_parameter")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_transmit_type_parameter")
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$251, DW_AT_name("event_timer")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_event_timer")
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$252, DW_AT_name("inhibit_timer")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_inhibit_timer")
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$253, DW_AT_name("last_message")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_last_message")
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101

$C$DW$T$38	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$38, DW_AT_name("s_PDO_status")
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$T$38, DW_AT_language(DW_LANG_C)

$C$DW$T$39	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$T$39, DW_AT_address_class(0x20)


$C$DW$T$106	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$106, DW_AT_name("struct_s_transfer")
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x222)
$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$254, DW_AT_name("CliServNbr")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_CliServNbr")
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$255, DW_AT_name("whoami")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_whoami")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$256, DW_AT_name("state")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_state")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$257, DW_AT_name("toggle")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_toggle")
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$258, DW_AT_name("abortCode")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_abortCode")
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$259, DW_AT_name("index")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$260, DW_AT_name("subIndex")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_subIndex")
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$261, DW_AT_name("count")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_count")
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$262, DW_AT_name("offset")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_offset")
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$263, DW_AT_name("data")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$264, DW_AT_name("peerCRCsupport")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_peerCRCsupport")
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x20c]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$265, DW_AT_name("blksize")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_blksize")
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x20d]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$266, DW_AT_name("ackseq")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_ackseq")
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x20e]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$267, DW_AT_name("objsize")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_objsize")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x210]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$268, DW_AT_name("lastblockoffset")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_lastblockoffset")
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x212]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$269, DW_AT_name("seqno")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_seqno")
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x213]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$270, DW_AT_name("endfield")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_endfield")
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x214]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$271, DW_AT_name("rxstep")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_rxstep")
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x215]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$272, DW_AT_name("tmpData")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_tmpData")
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x216]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$273, DW_AT_name("dataType")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_dataType")
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x21e]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$274, DW_AT_name("timer")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_timer")
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x21f]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$275, DW_AT_name("Callback")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_Callback")
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x220]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$106

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("s_transfer")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)


$C$DW$T$56	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x1554)
$C$DW$276	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$276, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$56


$C$DW$T$109	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$109, DW_AT_name("td_indextable")
	.dwattr $C$DW$T$109, DW_AT_byte_size(0x04)
$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$277, DW_AT_name("pSubindex")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_pSubindex")
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$278, DW_AT_name("bSubCount")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_bSubCount")
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$279, DW_AT_name("index")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_index")
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$109

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("indextable")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)

$C$DW$280	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$35)

$C$DW$T$36	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$280)

$C$DW$T$37	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$37, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$T$37, DW_AT_address_class(0x20)


$C$DW$T$86	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$86, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$86, DW_AT_language(DW_LANG_C)
$C$DW$281	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$11)

$C$DW$282	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$66)

$C$DW$283	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$85)

	.dwendtag $C$DW$T$86

$C$DW$T$87	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$87, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$T$87, DW_AT_address_class(0x20)

$C$DW$T$88	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$88, DW_AT_name("scanIndexOD_t")
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_language(DW_LANG_C)


$C$DW$T$110	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$110, DW_AT_name("td_subindex")
	.dwattr $C$DW$T$110, DW_AT_byte_size(0x06)
$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$284, DW_AT_name("bAccessType")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_bAccessType")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$285, DW_AT_name("bDataType")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_bDataType")
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$286, DW_AT_name("size")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_size")
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$287, DW_AT_name("pObject")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_pObject")
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$110

$C$DW$T$107	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$107, DW_AT_name("subindex")
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)

$C$DW$T$108	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$T$108, DW_AT_address_class(0x20)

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

$C$DW$288	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$288, DW_AT_name("AL")
	.dwattr $C$DW$288, DW_AT_location[DW_OP_reg0]

$C$DW$289	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$289, DW_AT_name("AH")
	.dwattr $C$DW$289, DW_AT_location[DW_OP_reg1]

$C$DW$290	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$290, DW_AT_name("PL")
	.dwattr $C$DW$290, DW_AT_location[DW_OP_reg2]

$C$DW$291	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$291, DW_AT_name("PH")
	.dwattr $C$DW$291, DW_AT_location[DW_OP_reg3]

$C$DW$292	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$292, DW_AT_name("SP")
	.dwattr $C$DW$292, DW_AT_location[DW_OP_reg20]

$C$DW$293	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$293, DW_AT_name("XT")
	.dwattr $C$DW$293, DW_AT_location[DW_OP_reg21]

$C$DW$294	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$294, DW_AT_name("T")
	.dwattr $C$DW$294, DW_AT_location[DW_OP_reg22]

$C$DW$295	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$295, DW_AT_name("ST0")
	.dwattr $C$DW$295, DW_AT_location[DW_OP_reg23]

$C$DW$296	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$296, DW_AT_name("ST1")
	.dwattr $C$DW$296, DW_AT_location[DW_OP_reg24]

$C$DW$297	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$297, DW_AT_name("PC")
	.dwattr $C$DW$297, DW_AT_location[DW_OP_reg25]

$C$DW$298	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$298, DW_AT_name("RPC")
	.dwattr $C$DW$298, DW_AT_location[DW_OP_reg26]

$C$DW$299	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$299, DW_AT_name("FP")
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg28]

$C$DW$300	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$300, DW_AT_name("DP")
	.dwattr $C$DW$300, DW_AT_location[DW_OP_reg29]

$C$DW$301	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$301, DW_AT_name("SXM")
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg30]

$C$DW$302	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$302, DW_AT_name("PM")
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg31]

$C$DW$303	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$303, DW_AT_name("OVM")
	.dwattr $C$DW$303, DW_AT_location[DW_OP_regx 0x20]

$C$DW$304	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$304, DW_AT_name("PAGE0")
	.dwattr $C$DW$304, DW_AT_location[DW_OP_regx 0x21]

$C$DW$305	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$305, DW_AT_name("AMODE")
	.dwattr $C$DW$305, DW_AT_location[DW_OP_regx 0x22]

$C$DW$306	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$306, DW_AT_name("INTM")
	.dwattr $C$DW$306, DW_AT_location[DW_OP_regx 0x23]

$C$DW$307	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$307, DW_AT_name("IFR")
	.dwattr $C$DW$307, DW_AT_location[DW_OP_regx 0x24]

$C$DW$308	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$308, DW_AT_name("IER")
	.dwattr $C$DW$308, DW_AT_location[DW_OP_regx 0x25]

$C$DW$309	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$309, DW_AT_name("V")
	.dwattr $C$DW$309, DW_AT_location[DW_OP_regx 0x26]

$C$DW$310	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$310, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$310, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$311	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$311, DW_AT_name("VOL")
	.dwattr $C$DW$311, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$312	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$312, DW_AT_name("AR0")
	.dwattr $C$DW$312, DW_AT_location[DW_OP_reg4]

$C$DW$313	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$313, DW_AT_name("XAR0")
	.dwattr $C$DW$313, DW_AT_location[DW_OP_reg5]

$C$DW$314	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$314, DW_AT_name("AR1")
	.dwattr $C$DW$314, DW_AT_location[DW_OP_reg6]

$C$DW$315	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$315, DW_AT_name("XAR1")
	.dwattr $C$DW$315, DW_AT_location[DW_OP_reg7]

$C$DW$316	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$316, DW_AT_name("AR2")
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg8]

$C$DW$317	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$317, DW_AT_name("XAR2")
	.dwattr $C$DW$317, DW_AT_location[DW_OP_reg9]

$C$DW$318	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$318, DW_AT_name("AR3")
	.dwattr $C$DW$318, DW_AT_location[DW_OP_reg10]

$C$DW$319	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$319, DW_AT_name("XAR3")
	.dwattr $C$DW$319, DW_AT_location[DW_OP_reg11]

$C$DW$320	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$320, DW_AT_name("AR4")
	.dwattr $C$DW$320, DW_AT_location[DW_OP_reg12]

$C$DW$321	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$321, DW_AT_name("XAR4")
	.dwattr $C$DW$321, DW_AT_location[DW_OP_reg13]

$C$DW$322	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$322, DW_AT_name("AR5")
	.dwattr $C$DW$322, DW_AT_location[DW_OP_reg14]

$C$DW$323	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$323, DW_AT_name("XAR5")
	.dwattr $C$DW$323, DW_AT_location[DW_OP_reg15]

$C$DW$324	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$324, DW_AT_name("AR6")
	.dwattr $C$DW$324, DW_AT_location[DW_OP_reg16]

$C$DW$325	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$325, DW_AT_name("XAR6")
	.dwattr $C$DW$325, DW_AT_location[DW_OP_reg17]

$C$DW$326	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$326, DW_AT_name("AR7")
	.dwattr $C$DW$326, DW_AT_location[DW_OP_reg18]

$C$DW$327	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$327, DW_AT_name("XAR7")
	.dwattr $C$DW$327, DW_AT_location[DW_OP_reg19]

$C$DW$328	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$328, DW_AT_name("R0HL")
	.dwattr $C$DW$328, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$329	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$329, DW_AT_name("R0H")
	.dwattr $C$DW$329, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$330	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$330, DW_AT_name("R1HL")
	.dwattr $C$DW$330, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$331	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$331, DW_AT_name("R1H")
	.dwattr $C$DW$331, DW_AT_location[DW_OP_regx 0x30]

$C$DW$332	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$332, DW_AT_name("R2HL")
	.dwattr $C$DW$332, DW_AT_location[DW_OP_regx 0x33]

$C$DW$333	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$333, DW_AT_name("R2H")
	.dwattr $C$DW$333, DW_AT_location[DW_OP_regx 0x34]

$C$DW$334	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$334, DW_AT_name("R3HL")
	.dwattr $C$DW$334, DW_AT_location[DW_OP_regx 0x37]

$C$DW$335	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$335, DW_AT_name("R3H")
	.dwattr $C$DW$335, DW_AT_location[DW_OP_regx 0x38]

$C$DW$336	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$336, DW_AT_name("R4HL")
	.dwattr $C$DW$336, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$337	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$337, DW_AT_name("R4H")
	.dwattr $C$DW$337, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$338	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$338, DW_AT_name("R5HL")
	.dwattr $C$DW$338, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$339	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$339, DW_AT_name("R5H")
	.dwattr $C$DW$339, DW_AT_location[DW_OP_regx 0x40]

$C$DW$340	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$340, DW_AT_name("R6HL")
	.dwattr $C$DW$340, DW_AT_location[DW_OP_regx 0x43]

$C$DW$341	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$341, DW_AT_name("R6H")
	.dwattr $C$DW$341, DW_AT_location[DW_OP_regx 0x44]

$C$DW$342	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$342, DW_AT_name("R7HL")
	.dwattr $C$DW$342, DW_AT_location[DW_OP_regx 0x47]

$C$DW$343	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$343, DW_AT_name("R7H")
	.dwattr $C$DW$343, DW_AT_location[DW_OP_regx 0x48]

$C$DW$344	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$344, DW_AT_name("RBL")
	.dwattr $C$DW$344, DW_AT_location[DW_OP_regx 0x49]

$C$DW$345	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$345, DW_AT_name("RB")
	.dwattr $C$DW$345, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$346	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$346, DW_AT_name("STFL")
	.dwattr $C$DW$346, DW_AT_location[DW_OP_regx 0x27]

$C$DW$347	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$347, DW_AT_name("STF")
	.dwattr $C$DW$347, DW_AT_location[DW_OP_regx 0x28]

$C$DW$348	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$348, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$348, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

