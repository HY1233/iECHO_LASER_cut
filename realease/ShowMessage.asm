;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")

;**************************************************************
;* FUNCTION SYNONYMS                                          *
;**************************************************************
	.global	_printf2C
_printf2C	.set _printf2B
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bStackshow+0,32
	.bits	0,16			; _bStackshow @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_pDisplaycontents+0,32
	.bits	0,16			; _pDisplaycontents @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_TabChinese+0,32
	.bits	_ChineseTab,32		; _TabChinese @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_temp_table+0,32
	.bits	$C$FSL1,32		; _temp_table @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("WritePortSCIB")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_WritePortSCIB")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$98)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("ssprintf")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$95)

$C$DW$6	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$4


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("ShowMessageA")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_ShowMessageA")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$98)

	.dwendtag $C$DW$7


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$91)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("ScibSendDataInInterrupt")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$95)

	.dwendtag $C$DW$11

$C$DW$13	.dwtag  DW_TAG_variable
	.dwattr $C$DW$13, DW_AT_name("ctrbit")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_ctrbit")
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$171)
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external

$C$DW$14	.dwtag  DW_TAG_variable
	.dwattr $C$DW$14, DW_AT_name("bManualPannel")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_bManualPannel")
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external

$C$DW$15	.dwtag  DW_TAG_variable
	.dwattr $C$DW$15, DW_AT_name("ErrPageNo")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_ErrPageNo")
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external

	.global	_bStackshow
_bStackshow:	.usect	".ebss",1,1,0
$C$DW$16	.dwtag  DW_TAG_variable
	.dwattr $C$DW$16, DW_AT_name("bStackshow")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_bStackshow")
	.dwattr $C$DW$16, DW_AT_location[DW_OP_addr _bStackshow]
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$16, DW_AT_external


$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("SendStringToC")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_SendStringToC")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$109)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$17


$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external
	.dwendtag $C$DW$20

$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("bAREAWIND")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_bAREAWIND")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external

$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("bReadFirstErrCode")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_bReadFirstErrCode")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external

$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("bModeSet")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_bModeSet")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external

$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("bShowInfo")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_bShowInfo")
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external

$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("bModeRead")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_bModeRead")
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_declaration
	.dwattr $C$DW$25, DW_AT_external

$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("bCls")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_bCls")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external

$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("bManualNamed")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_bManualNamed")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external

$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("bManual")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_bManual")
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external

$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("bReadErrCode")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_bReadErrCode")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external

$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("bDspread")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_bDspread")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external

$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("AlarmStatus")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_AlarmStatus")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external

$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("dspstatus")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_dspstatus")
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$172)
	.dwattr $C$DW$32, DW_AT_declaration
	.dwattr $C$DW$32, DW_AT_external

	.global	_pDisplaycontents
_pDisplaycontents:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("pDisplaycontents")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_pDisplaycontents")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _pDisplaycontents]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$33, DW_AT_external


$C$DW$34	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$34, DW_AT_name("SetSvon")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_SetSvon")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$34, DW_AT_declaration
	.dwattr $C$DW$34, DW_AT_external
$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$10)

$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$34


$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("GetCurrentErrPageNo")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_GetCurrentErrPageNo")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external
	.dwendtag $C$DW$37


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("GetErrorLength")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_GetErrorLength")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("ShowPauseCase")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_ShowPauseCase")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
	.dwendtag $C$DW$39


$C$DW$40	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$40, DW_AT_name("ReadFirstErrCode")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_ReadFirstErrCode")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external
	.dwendtag $C$DW$40


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("ReadLastErrCode")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_ReadLastErrCode")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
	.dwendtag $C$DW$41


$C$DW$42	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$42, DW_AT_name("sprintf")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_sprintf")
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$42, DW_AT_declaration
	.dwattr $C$DW$42, DW_AT_external
$C$DW$43	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$98)

$C$DW$44	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$95)

$C$DW$45	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$42


$C$DW$46	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$46, DW_AT_name("GetGLKMachineModel")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_GetGLKMachineModel")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$46, DW_AT_declaration
	.dwattr $C$DW$46, DW_AT_external
	.dwendtag $C$DW$46

	.global	_lastAbsx
_lastAbsx:	.usect	".ebss",2,1,1
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("lastAbsx")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_lastAbsx")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _lastAbsx]
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$47, DW_AT_external

	.global	_lastAbsy
_lastAbsy:	.usect	".ebss",2,1,1
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("lastAbsy")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_lastAbsy")
	.dwattr $C$DW$48, DW_AT_location[DW_OP_addr _lastAbsy]
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$48, DW_AT_external


$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("IntConvertToStr")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_IntConvertToStr")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external
$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$11)

	.dwendtag $C$DW$49

$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("Precision")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_Precision")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$51, DW_AT_declaration
	.dwattr $C$DW$51, DW_AT_external

	.global	_TabChinese
_TabChinese:	.usect	".ebss",2,1,1
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("TabChinese")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_TabChinese")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _TabChinese]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$52, DW_AT_external


$C$DW$53	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$53, DW_AT_name("labs")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_labs")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$53, DW_AT_declaration
	.dwattr $C$DW$53, DW_AT_external
$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$12)

	.dwendtag $C$DW$53


$C$DW$55	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$55, DW_AT_name("memcpy")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$55, DW_AT_declaration
	.dwattr $C$DW$55, DW_AT_external
$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$3)

$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$88)

$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$55

	.global	_temp_table
_temp_table:	.usect	".ebss",2,1,1
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("temp_table")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_temp_table")
	.dwattr $C$DW$59, DW_AT_location[DW_OP_addr _temp_table]
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$59, DW_AT_external

	.global	_TabChineseTo
_TabChineseTo:	.usect	".ebss",2,1,1
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("TabChineseTo")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_TabChineseTo")
	.dwattr $C$DW$60, DW_AT_location[DW_OP_addr _TabChineseTo]
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$138)
	.dwattr $C$DW$60, DW_AT_external

	.global	_LastKeyValue_show
_LastKeyValue_show:	.usect	".ebss",4,1,0
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("LastKeyValue_show")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_LastKeyValue_show")
	.dwattr $C$DW$61, DW_AT_location[DW_OP_addr _LastKeyValue_show]
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$61, DW_AT_external

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("ramcheck")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_ramcheck")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$229)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external

_str$2:	.usect	".ebss",7,1,0
	.global	_DispTable
	.sect	"OPT_DATA1"
	.align	1
_DispTable:
	.bits	17,16			; _DispTable[0] @ 0
	.bits	18,16			; _DispTable[1] @ 16
	.bits	19,16			; _DispTable[2] @ 32
	.bits	20,16			; _DispTable[3] @ 48
	.bits	25,16			; _DispTable[4] @ 64
	.bits	26,16			; _DispTable[5] @ 80
	.bits	27,16			; _DispTable[6] @ 96
	.bits	28,16			; _DispTable[7] @ 112

$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("DispTable")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_DispTable")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_addr _DispTable]
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$130)
	.dwattr $C$DW$63, DW_AT_external

$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("VersionNum")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_VersionNum")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$231)
	.dwattr $C$DW$64, DW_AT_declaration
	.dwattr $C$DW$64, DW_AT_external

	.global	_temp_str7
	.sect	"OPT_DATA1"
	.align	1
_temp_str7:
	.bits	32,16			; _temp_str7[0] @ 0
	.bits	32,16			; _temp_str7[1] @ 16
	.bits	2,16			; _temp_str7[2] @ 32
	.bits	3,16			; _temp_str7[3] @ 48
	.bits	4,16			; _temp_str7[4] @ 64
	.bits	201,16			; _temp_str7[5] @ 80
	.bits	167,16			; _temp_str7[6] @ 96
	.bits	7,16			; _temp_str7[7] @ 112
	.bits	8,16			; _temp_str7[8] @ 128
	.bits	9,16			; _temp_str7[9] @ 144
	.bits	10,16			; _temp_str7[10] @ 160

$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("temp_str7")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_temp_str7")
	.dwattr $C$DW$65, DW_AT_location[DW_OP_addr _temp_str7]
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$65, DW_AT_external

	.global	_IniramStr
	.sect	"OPT_DATA1"
	.align	1
_IniramStr:
	.bits	73,16			; _IniramStr[0] @ 0
	.bits	110,16			; _IniramStr[1] @ 16
	.bits	105,16			; _IniramStr[2] @ 32
	.bits	116,16			; _IniramStr[3] @ 48
	.bits	105,16			; _IniramStr[4] @ 64
	.bits	97,16			; _IniramStr[5] @ 80
	.bits	108,16			; _IniramStr[6] @ 96
	.bits	105,16			; _IniramStr[7] @ 112
	.bits	122,16			; _IniramStr[8] @ 128
	.bits	101,16			; _IniramStr[9] @ 144
	.bits	32,16			; _IniramStr[10] @ 160
	.bits	88,16			; _IniramStr[11] @ 176
	.bits	82,16			; _IniramStr[12] @ 192
	.bits	65,16			; _IniramStr[13] @ 208
	.bits	77,16			; _IniramStr[14] @ 224
	.bits	0,16			; _IniramStr[15] @ 240
	.bits	0,16			; _IniramStr[16] @ 256

$C$DW$66	.dwtag  DW_TAG_variable
	.dwattr $C$DW$66, DW_AT_name("IniramStr")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_IniramStr")
	.dwattr $C$DW$66, DW_AT_location[DW_OP_addr _IniramStr]
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$234)
	.dwattr $C$DW$66, DW_AT_external

	.global	_InieepromStr
	.sect	"OPT_DATA1"
	.align	1
_InieepromStr:
	.bits	73,16			; _InieepromStr[0] @ 0
	.bits	110,16			; _InieepromStr[1] @ 16
	.bits	105,16			; _InieepromStr[2] @ 32
	.bits	116,16			; _InieepromStr[3] @ 48
	.bits	105,16			; _InieepromStr[4] @ 64
	.bits	97,16			; _InieepromStr[5] @ 80
	.bits	108,16			; _InieepromStr[6] @ 96
	.bits	105,16			; _InieepromStr[7] @ 112
	.bits	122,16			; _InieepromStr[8] @ 128
	.bits	101,16			; _InieepromStr[9] @ 144
	.bits	32,16			; _InieepromStr[10] @ 160
	.bits	69,16			; _InieepromStr[11] @ 176
	.bits	69,16			; _InieepromStr[12] @ 192
	.bits	80,16			; _InieepromStr[13] @ 208
	.bits	82,16			; _InieepromStr[14] @ 224
	.bits	79,16			; _InieepromStr[15] @ 240
	.bits	77,16			; _InieepromStr[16] @ 256
	.bits	0,16			; _InieepromStr[17] @ 272
	.bits	0,16			; _InieepromStr[18] @ 288

$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("InieepromStr")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_InieepromStr")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_addr _InieepromStr]
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$67, DW_AT_external

	.global	_IniSysStr
	.sect	"OPT_DATA1"
	.align	1
_IniSysStr:
	.bits	73,16			; _IniSysStr[0] @ 0
	.bits	110,16			; _IniSysStr[1] @ 16
	.bits	105,16			; _IniSysStr[2] @ 32
	.bits	116,16			; _IniSysStr[3] @ 48
	.bits	105,16			; _IniSysStr[4] @ 64
	.bits	97,16			; _IniSysStr[5] @ 80
	.bits	108,16			; _IniSysStr[6] @ 96
	.bits	105,16			; _IniSysStr[7] @ 112
	.bits	122,16			; _IniSysStr[8] @ 128
	.bits	101,16			; _IniSysStr[9] @ 144
	.bits	32,16			; _IniSysStr[10] @ 160
	.bits	115,16			; _IniSysStr[11] @ 176
	.bits	121,16			; _IniSysStr[12] @ 192
	.bits	115,16			; _IniSysStr[13] @ 208
	.bits	116,16			; _IniSysStr[14] @ 224
	.bits	101,16			; _IniSysStr[15] @ 240
	.bits	109,16			; _IniSysStr[16] @ 256
	.bits	32,16			; _IniSysStr[17] @ 272
	.bits	80,16			; _IniSysStr[18] @ 288
	.bits	97,16			; _IniSysStr[19] @ 304
	.bits	114,16			; _IniSysStr[20] @ 320
	.bits	97,16			; _IniSysStr[21] @ 336
	.bits	109,16			; _IniSysStr[22] @ 352
	.bits	101,16			; _IniSysStr[23] @ 368
	.bits	116,16			; _IniSysStr[24] @ 384
	.bits	101,16			; _IniSysStr[25] @ 400
	.bits	114,16			; _IniSysStr[26] @ 416
	.bits	115,16			; _IniSysStr[27] @ 432
	.bits	0,16			; _IniSysStr[28] @ 448
	.bits	0,16			; _IniSysStr[29] @ 464

$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("IniSysStr")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_IniSysStr")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_addr _IniSysStr]
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$233)
	.dwattr $C$DW$68, DW_AT_external

	.sect	".econst:.string:_$P$T0$1"
	.clink
	.align	1
_$P$T0$1:
	.bits	105,16			; _$P$T0$1[0] @ 0
	.bits	69,16			; _$P$T0$1[1] @ 16
	.bits	67,16			; _$P$T0$1[2] @ 32
	.bits	72,16			; _$P$T0$1[3] @ 48
	.bits	79,16			; _$P$T0$1[4] @ 64
	.bits	32,16			; _$P$T0$1[5] @ 80
	.bits	32,16			; _$P$T0$1[6] @ 96
	.bits	32,16			; _$P$T0$1[7] @ 112
	.bits	32,16			; _$P$T0$1[8] @ 128
	.bits	32,16			; _$P$T0$1[9] @ 144
	.bits	32,16			; _$P$T0$1[10] @ 160
	.bits	99,16			; _$P$T0$1[11] @ 176
	.bits	117,16			; _$P$T0$1[12] @ 192
	.bits	116,16			; _$P$T0$1[13] @ 208
	.bits	116,16			; _$P$T0$1[14] @ 224
	.bits	101,16			; _$P$T0$1[15] @ 240
	.bits	114,16			; _$P$T0$1[16] @ 256
	.bits	0,16			; _$P$T0$1[17] @ 272
	.space	224

$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("$P$T0$1")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_$P$T0$1")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$235)
	.dwattr $C$DW$69, DW_AT_location[DW_OP_addr _$P$T0$1]

	.global	_ChineseTab
	.sect	"OPT_DATA1"
	.align	1
_ChineseTab:
	.bits	32,16			; _ChineseTab[0] @ 0
	.bits	32,16			; _ChineseTab[1] @ 16
	.bits	32,16			; _ChineseTab[2] @ 32
	.bits	32,16			; _ChineseTab[3] @ 48
	.bits	-23,16			; _ChineseTab[4] @ 64
	.bits	-85,16			; _ChineseTab[5] @ 80
	.bits	-104,16			; _ChineseTab[6] @ 96
	.bits	-23,16			; _ChineseTab[7] @ 112
	.bits	-128,16			; _ChineseTab[8] @ 128
	.bits	-97,16			; _ChineseTab[9] @ 144
	.bits	-24,16			; _ChineseTab[10] @ 160
	.bits	-121,16			; _ChineseTab[11] @ 176
	.bits	-86,16			; _ChineseTab[12] @ 192
	.bits	32,16			; _ChineseTab[13] @ 208
	.bits	32,16			; _ChineseTab[14] @ 224
	.bits	32,16			; _ChineseTab[15] @ 240
	.bits	32,16			; _ChineseTab[16] @ 256
	.bits	-24,16			; _ChineseTab[17] @ 272
	.bits	-93,16			; _ChineseTab[18] @ 288
	.bits	-127,16			; _ChineseTab[19] @ 304
	.bits	-27,16			; _ChineseTab[20] @ 320
	.bits	-119,16			; _ChineseTab[21] @ 336
	.bits	-78,16			; _ChineseTab[22] @ 352
	.bits	-26,16			; _ChineseTab[23] @ 368
	.bits	-100,16			; _ChineseTab[24] @ 384
	.bits	-70,16			; _ChineseTab[25] @ 400
	.bits	32,16			; _ChineseTab[26] @ 416
	.bits	32,16			; _ChineseTab[27] @ 432
	.bits	-24,16			; _ChineseTab[28] @ 448
	.bits	-82,16			; _ChineseTab[29] @ 464
	.bits	-66,16			; _ChineseTab[30] @ 480
	.bits	-27,16			; _ChineseTab[31] @ 496
	.bits	-92,16			; _ChineseTab[32] @ 512
	.bits	-121,16			; _ChineseTab[33] @ 528
	.bits	32,16			; _ChineseTab[34] @ 544
	.bits	0,16			; _ChineseTab[35] @ 560

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("ChineseTab")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_ChineseTab")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_addr _ChineseTab]
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$70, DW_AT_external

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("FpgaDataBlock")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_FpgaDataBlock")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external

	.global	_Displaycontents
_Displaycontents:	.usect	".ebss",54,1,0
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("Displaycontents")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_Displaycontents")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_addr _Displaycontents]
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$239)
	.dwattr $C$DW$72, DW_AT_external

$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("SpecialPara")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_SpecialPara")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$73, DW_AT_declaration
	.dwattr $C$DW$73, DW_AT_external

	.global	_Tab_Screen
	.sect	"OPT_DATA1"
	.align	1
_Tab_Screen:
	.bits	0,16			; _Tab_Screen[0] @ 0
	.bits	1,16			; _Tab_Screen[1] @ 16
	.bits	2,16			; _Tab_Screen[2] @ 32
	.bits	3,16			; _Tab_Screen[3] @ 48
	.bits	4,16			; _Tab_Screen[4] @ 64
	.bits	5,16			; _Tab_Screen[5] @ 80
	.bits	6,16			; _Tab_Screen[6] @ 96
	.bits	7,16			; _Tab_Screen[7] @ 112
	.bits	8,16			; _Tab_Screen[8] @ 128
	.bits	9,16			; _Tab_Screen[9] @ 144
	.bits	10,16			; _Tab_Screen[10] @ 160
	.bits	11,16			; _Tab_Screen[11] @ 176
	.bits	12,16			; _Tab_Screen[12] @ 192
	.bits	13,16			; _Tab_Screen[13] @ 208
	.bits	14,16			; _Tab_Screen[14] @ 224
	.bits	15,16			; _Tab_Screen[15] @ 240
	.bits	16,16			; _Tab_Screen[16] @ 256
	.bits	17,16			; _Tab_Screen[17] @ 272
	.bits	18,16			; _Tab_Screen[18] @ 288
	.bits	19,16			; _Tab_Screen[19] @ 304
	.bits	20,16			; _Tab_Screen[20] @ 320
	.bits	21,16			; _Tab_Screen[21] @ 336
	.bits	22,16			; _Tab_Screen[22] @ 352
	.bits	23,16			; _Tab_Screen[23] @ 368
	.bits	24,16			; _Tab_Screen[24] @ 384
	.bits	25,16			; _Tab_Screen[25] @ 400
	.bits	26,16			; _Tab_Screen[26] @ 416
	.bits	27,16			; _Tab_Screen[27] @ 432
	.bits	28,16			; _Tab_Screen[28] @ 448
	.bits	29,16			; _Tab_Screen[29] @ 464
	.bits	30,16			; _Tab_Screen[30] @ 480
	.bits	31,16			; _Tab_Screen[31] @ 496
	.bits	128,16			; _Tab_Screen[32] @ 512
	.bits	129,16			; _Tab_Screen[33] @ 528
	.bits	130,16			; _Tab_Screen[34] @ 544
	.bits	131,16			; _Tab_Screen[35] @ 560
	.bits	132,16			; _Tab_Screen[36] @ 576
	.bits	133,16			; _Tab_Screen[37] @ 592
	.bits	134,16			; _Tab_Screen[38] @ 608
	.bits	135,16			; _Tab_Screen[39] @ 624
	.bits	136,16			; _Tab_Screen[40] @ 640
	.bits	137,16			; _Tab_Screen[41] @ 656
	.bits	138,16			; _Tab_Screen[42] @ 672
	.bits	139,16			; _Tab_Screen[43] @ 688
	.bits	140,16			; _Tab_Screen[44] @ 704
	.bits	141,16			; _Tab_Screen[45] @ 720
	.bits	142,16			; _Tab_Screen[46] @ 736
	.bits	143,16			; _Tab_Screen[47] @ 752
	.bits	144,16			; _Tab_Screen[48] @ 768
	.bits	145,16			; _Tab_Screen[49] @ 784
	.bits	146,16			; _Tab_Screen[50] @ 800
	.bits	147,16			; _Tab_Screen[51] @ 816
	.bits	148,16			; _Tab_Screen[52] @ 832
	.bits	149,16			; _Tab_Screen[53] @ 848
	.bits	150,16			; _Tab_Screen[54] @ 864
	.bits	151,16			; _Tab_Screen[55] @ 880
	.bits	152,16			; _Tab_Screen[56] @ 896
	.bits	153,16			; _Tab_Screen[57] @ 912
	.bits	154,16			; _Tab_Screen[58] @ 928
	.bits	155,16			; _Tab_Screen[59] @ 944
	.bits	156,16			; _Tab_Screen[60] @ 960
	.bits	157,16			; _Tab_Screen[61] @ 976
	.bits	158,16			; _Tab_Screen[62] @ 992
	.bits	159,16			; _Tab_Screen[63] @ 1008
	.bits	160,16			; _Tab_Screen[64] @ 1024
	.bits	161,16			; _Tab_Screen[65] @ 1040
	.bits	162,16			; _Tab_Screen[66] @ 1056
	.bits	163,16			; _Tab_Screen[67] @ 1072
	.bits	164,16			; _Tab_Screen[68] @ 1088
	.bits	165,16			; _Tab_Screen[69] @ 1104
	.bits	166,16			; _Tab_Screen[70] @ 1120
	.bits	167,16			; _Tab_Screen[71] @ 1136
	.bits	168,16			; _Tab_Screen[72] @ 1152
	.bits	169,16			; _Tab_Screen[73] @ 1168
	.bits	170,16			; _Tab_Screen[74] @ 1184
	.bits	171,16			; _Tab_Screen[75] @ 1200
	.bits	172,16			; _Tab_Screen[76] @ 1216
	.bits	173,16			; _Tab_Screen[77] @ 1232
	.bits	174,16			; _Tab_Screen[78] @ 1248
	.bits	175,16			; _Tab_Screen[79] @ 1264
	.bits	176,16			; _Tab_Screen[80] @ 1280
	.bits	177,16			; _Tab_Screen[81] @ 1296
	.bits	178,16			; _Tab_Screen[82] @ 1312
	.bits	179,16			; _Tab_Screen[83] @ 1328
	.bits	180,16			; _Tab_Screen[84] @ 1344
	.bits	181,16			; _Tab_Screen[85] @ 1360
	.bits	182,16			; _Tab_Screen[86] @ 1376
	.bits	183,16			; _Tab_Screen[87] @ 1392
	.bits	184,16			; _Tab_Screen[88] @ 1408
	.bits	185,16			; _Tab_Screen[89] @ 1424
	.bits	186,16			; _Tab_Screen[90] @ 1440
	.bits	187,16			; _Tab_Screen[91] @ 1456
	.bits	188,16			; _Tab_Screen[92] @ 1472
	.bits	189,16			; _Tab_Screen[93] @ 1488
	.bits	190,16			; _Tab_Screen[94] @ 1504
	.bits	191,16			; _Tab_Screen[95] @ 1520
	.bits	192,16			; _Tab_Screen[96] @ 1536
	.bits	193,16			; _Tab_Screen[97] @ 1552
	.bits	194,16			; _Tab_Screen[98] @ 1568
	.bits	195,16			; _Tab_Screen[99] @ 1584
	.bits	196,16			; _Tab_Screen[100] @ 1600
	.bits	197,16			; _Tab_Screen[101] @ 1616
	.bits	198,16			; _Tab_Screen[102] @ 1632
	.bits	199,16			; _Tab_Screen[103] @ 1648
	.bits	200,16			; _Tab_Screen[104] @ 1664
	.bits	201,16			; _Tab_Screen[105] @ 1680
	.bits	202,16			; _Tab_Screen[106] @ 1696
	.bits	203,16			; _Tab_Screen[107] @ 1712
	.bits	204,16			; _Tab_Screen[108] @ 1728
	.bits	205,16			; _Tab_Screen[109] @ 1744
	.bits	206,16			; _Tab_Screen[110] @ 1760
	.bits	207,16			; _Tab_Screen[111] @ 1776
	.bits	208,16			; _Tab_Screen[112] @ 1792
	.bits	209,16			; _Tab_Screen[113] @ 1808
	.bits	210,16			; _Tab_Screen[114] @ 1824
	.bits	211,16			; _Tab_Screen[115] @ 1840
	.bits	212,16			; _Tab_Screen[116] @ 1856
	.bits	213,16			; _Tab_Screen[117] @ 1872
	.bits	214,16			; _Tab_Screen[118] @ 1888
	.bits	215,16			; _Tab_Screen[119] @ 1904
	.bits	216,16			; _Tab_Screen[120] @ 1920
	.bits	217,16			; _Tab_Screen[121] @ 1936
	.bits	218,16			; _Tab_Screen[122] @ 1952
	.bits	219,16			; _Tab_Screen[123] @ 1968
	.bits	220,16			; _Tab_Screen[124] @ 1984
	.bits	221,16			; _Tab_Screen[125] @ 2000
	.bits	222,16			; _Tab_Screen[126] @ 2016
	.bits	223,16			; _Tab_Screen[127] @ 2032
	.bits	224,16			; _Tab_Screen[128] @ 2048
	.bits	225,16			; _Tab_Screen[129] @ 2064
	.bits	226,16			; _Tab_Screen[130] @ 2080
	.bits	227,16			; _Tab_Screen[131] @ 2096
	.bits	228,16			; _Tab_Screen[132] @ 2112
	.bits	229,16			; _Tab_Screen[133] @ 2128
	.bits	230,16			; _Tab_Screen[134] @ 2144
	.bits	231,16			; _Tab_Screen[135] @ 2160
	.bits	232,16			; _Tab_Screen[136] @ 2176
	.bits	233,16			; _Tab_Screen[137] @ 2192
	.bits	234,16			; _Tab_Screen[138] @ 2208
	.bits	235,16			; _Tab_Screen[139] @ 2224
	.bits	236,16			; _Tab_Screen[140] @ 2240
	.bits	237,16			; _Tab_Screen[141] @ 2256
	.bits	238,16			; _Tab_Screen[142] @ 2272
	.bits	239,16			; _Tab_Screen[143] @ 2288
	.bits	240,16			; _Tab_Screen[144] @ 2304
	.bits	241,16			; _Tab_Screen[145] @ 2320
	.bits	242,16			; _Tab_Screen[146] @ 2336
	.bits	243,16			; _Tab_Screen[147] @ 2352
	.bits	244,16			; _Tab_Screen[148] @ 2368
	.bits	245,16			; _Tab_Screen[149] @ 2384
	.bits	246,16			; _Tab_Screen[150] @ 2400
	.bits	247,16			; _Tab_Screen[151] @ 2416
	.bits	248,16			; _Tab_Screen[152] @ 2432
	.bits	249,16			; _Tab_Screen[153] @ 2448
	.bits	250,16			; _Tab_Screen[154] @ 2464
	.bits	251,16			; _Tab_Screen[155] @ 2480
	.bits	252,16			; _Tab_Screen[156] @ 2496
	.bits	253,16			; _Tab_Screen[157] @ 2512
	.bits	254,16			; _Tab_Screen[158] @ 2528
	.bits	255,16			; _Tab_Screen[159] @ 2544

$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("Tab_Screen")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_Tab_Screen")
	.dwattr $C$DW$74, DW_AT_location[DW_OP_addr _Tab_Screen]
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$134)
	.dwattr $C$DW$74, DW_AT_external

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("m_Para")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_m_Para")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$75, DW_AT_declaration
	.dwattr $C$DW$75, DW_AT_external

$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("CutterValue_fix")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_CutterValue_fix")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/ShowMessage.if F:/iECHO_LASER_cut/realease/ShowMessage.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\485602 
	.sect	".text"
	.clink
	.global	_LCDStrDisplay

$C$DW$77	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$77, DW_AT_name("LCDStrDisplay")
	.dwattr $C$DW$77, DW_AT_low_pc(_LCDStrDisplay)
	.dwattr $C$DW$77, DW_AT_high_pc(0x00)
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_LCDStrDisplay")
	.dwattr $C$DW$77, DW_AT_external
	.dwattr $C$DW$77, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$77, DW_AT_TI_begin_line(0x8e)
	.dwattr $C$DW$77, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$77, DW_AT_TI_max_frame_size(-88)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 143,column 1,is_stmt,address _LCDStrDisplay,isa 0

	.dwfde $C$DW$CIE, _LCDStrDisplay
$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_name("str")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$78, DW_AT_location[DW_OP_reg12]

$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_name("LineNo")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_LineNo")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$79, DW_AT_location[DW_OP_reg0]

$C$DW$80	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$80, DW_AT_name("bShadow")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_bShadow")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$80, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 142 | void LCDStrDisplay(char* str,int LineNo,BOOL bShadow)                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LCDStrDisplay                FR SIZE:  86           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 82 Auto,  4 SOE     *
;***************************************************************

_LCDStrDisplay:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#82                ; [CPU_U] 
	.dwcfi	cfa_offset, -88
;* AR3   assigned to _LineNo
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("LineNo")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_LineNo")
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$81, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _bShadow
$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("bShadow")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_bShadow")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg6]

$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("tempstr")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_tempstr")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$135)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_breg20 -41]

$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("temp_str1")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_temp_str1")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$217)
	.dwattr $C$DW$84, DW_AT_location[DW_OP_breg20 -82]

;----------------------------------------------------------------------
; 144 | #define LCDTXBUFSIZE 40  // 不能 小于 24 , 否则出错            
; 145 | unsigned char tempstr[LCDTXBUFSIZE+1];          // 最多 40 字符    
; 146 | unsigned int  temp_str1[LCDTXBUFSIZE+1];                //显示缓存 
;----------------------------------------------------------------------
        MOVZ      AR3,AL                ; [CPU_] |143| 
        MOVZ      AR1,AH                ; [CPU_] |143| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 147 | ChangeCharToUnicode(str,temp_str1);      // 将非ASCii转为 16bits �
;     | �示 , 并放入 tempstr1 中                                          
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |147| 
        SUBB      XAR5,#82              ; [CPU_U] |147| 
        MOVZ      AR5,AR5               ; [CPU_] |147| 
$C$DW$85	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$85, DW_AT_low_pc(0x00)
	.dwattr $C$DW$85, DW_AT_name("_ChangeCharToUnicode")
	.dwattr $C$DW$85, DW_AT_TI_call

        LCR       #_ChangeCharToUnicode ; [CPU_] |147| 
        ; call occurs [#_ChangeCharToUnicode] ; [] |147| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 148 | StringChangeToScreen(temp_str1,tempstr);        //中对齐  将 16bits
;     |  值转为 LCD 8bits 内码 , 并放在 tempstr 中                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |148| 
        MOVZ      AR5,SP                ; [CPU_] |148| 
        SUBB      XAR4,#82              ; [CPU_U] |148| 
        SUBB      XAR5,#41              ; [CPU_U] |148| 
        MOVZ      AR4,AR4               ; [CPU_] |148| 
        MOVZ      AR5,AR5               ; [CPU_] |148| 
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_name("_StringChangeToScreen")
	.dwattr $C$DW$86, DW_AT_TI_call

        LCR       #_StringChangeToScreen ; [CPU_] |148| 
        ; call occurs [#_StringChangeToScreen] ; [] |148| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | LCDLineDisplay(LineNo,bShadow,tempstr);                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |149| 
        MOV       AL,AR3                ; [CPU_] |149| 
        MOV       AH,AR1                ; [CPU_] |149| 
        SUBB      XAR4,#41              ; [CPU_U] |149| 
        MOVZ      AR4,AR4               ; [CPU_] |149| 
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_name("_LCDLineDisplay")
	.dwattr $C$DW$87, DW_AT_TI_call

        LCR       #_LCDLineDisplay      ; [CPU_] |149| 
        ; call occurs [#_LCDLineDisplay] ; [] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 150,column 1,is_stmt,isa 0
        SUBB      SP,#82                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$77, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$77, DW_AT_TI_end_line(0x96)
	.dwattr $C$DW$77, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$77

	.sect	".text"
	.clink
	.global	_CLS

$C$DW$89	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$89, DW_AT_name("CLS")
	.dwattr $C$DW$89, DW_AT_low_pc(_CLS)
	.dwattr $C$DW$89, DW_AT_high_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_CLS")
	.dwattr $C$DW$89, DW_AT_external
	.dwattr $C$DW$89, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$89, DW_AT_TI_begin_line(0x9b)
	.dwattr $C$DW$89, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$89, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 156,column 1,is_stmt,address _CLS,isa 0

	.dwfde $C$DW$CIE, _CLS
;----------------------------------------------------------------------
; 155 | void CLS()                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CLS                          FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CLS:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("cc")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 157,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | unsigned char cc=0x16;                                                 
;----------------------------------------------------------------------
        MOVB      *-SP[1],#22,UNC       ; [CPU_] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 158,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | SendStringToC(&cc,1);   // 有完整保护                             
; 160 | //SendCommandToPannel(0x16,&cc,1);      //LCD 显示, 发送命令 , �
;     | �保证数据完整性                                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |158| 
        MOVB      AL,#1                 ; [CPU_] |158| 
        SUBB      XAR4,#1               ; [CPU_U] |158| 
        MOVZ      AR4,AR4               ; [CPU_] |158| 
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_name("_SendStringToC")
	.dwattr $C$DW$91, DW_AT_TI_call

        LCR       #_SendStringToC       ; [CPU_] |158| 
        ; call occurs [#_SendStringToC] ; [] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 162,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$89, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$89, DW_AT_TI_end_line(0xa2)
	.dwattr $C$DW$89, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$89

	.sect	".text"
	.clink
	.global	_LCDLineDisplay

$C$DW$93	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$93, DW_AT_name("LCDLineDisplay")
	.dwattr $C$DW$93, DW_AT_low_pc(_LCDLineDisplay)
	.dwattr $C$DW$93, DW_AT_high_pc(0x00)
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_LCDLineDisplay")
	.dwattr $C$DW$93, DW_AT_external
	.dwattr $C$DW$93, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$93, DW_AT_TI_begin_line(0xa9)
	.dwattr $C$DW$93, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$93, DW_AT_TI_max_frame_size(-136)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 170,column 1,is_stmt,address _LCDLineDisplay,isa 0

	.dwfde $C$DW$CIE, _LCDLineDisplay
$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_name("LineNo")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_LineNo")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_reg0]

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_name("bShadow")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_bShadow")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_reg1]

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_name("pStr")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 169 | void LCDLineDisplay(int LineNo,BOOL bShadow,unsigned char *pStr) // 向
;     | C口送显示数                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LCDLineDisplay               FR SIZE: 134           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 130 Auto,  4 SOE     *
;***************************************************************

_LCDLineDisplay:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        MOVZ      AR2,SP                ; [CPU_] 
        SUBB      FP,#6                 ; [CPU_U] 
        ADD       SP,#130               ; [CPU_] 
	.dwcfi	cfa_offset, -136
;* AL    assigned to _LineNo
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("LineNo")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_LineNo")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _bShadow
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("bShadow")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_bShadow")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg1]

;* AR4   assigned to _tabno
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("tabno")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_tabno")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$99, DW_AT_location[DW_OP_reg12]

;* AL    assigned to _DispCommand
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("DispCommand")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_DispCommand")
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$100, DW_AT_location[DW_OP_reg0]

;* AR1   assigned to _num
$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("num")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_num")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$101, DW_AT_location[DW_OP_reg6]

$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("str")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$136)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_breg20 -130]

;----------------------------------------------------------------------
; 172 | int tabno;                                                             
; 173 | unsigned char DispCommand;                                             
; 174 | int num=0;                                                             
; 176 | unsigned char str[SCICRXMAINBUFSIZE+10];                               
; 179 | //--------根据行取相应命令---向C口送显示数-------------sc
;     | -------                                                                
;----------------------------------------------------------------------
        MOVL      XAR5,XAR4             ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | if(LineNo<=0)   LineNo=1;                                              
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |180| 
        B         $C$L1,LEQ             ; [CPU_] |180| 
        ; branchcc occurs ; [] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 181,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 181 | else if(LineNo>4)       LineNo=4;                                      
;----------------------------------------------------------------------
        CMPB      AL,#4                 ; [CPU_] |181| 
        B         $C$L2,LEQ             ; [CPU_] |181| 
        ; branchcc occurs ; [] |181| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 181,column 20,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |181| 
        B         $C$L2,UNC             ; [CPU_] |181| 
        ; branch occurs ; [] |181| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 180,column 16,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |180| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 182,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 182 | tabno=LineNo-1;                                                        
;----------------------------------------------------------------------
        ADDB      AL,#-1                ; [CPU_] |182| 
        MOVZ      AR4,AL                ; [CPU_] |182| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | if(bShadow!=0)     tabno+=4;                                           
;----------------------------------------------------------------------
        CMPB      AH,#0                 ; [CPU_] |183| 
        B         $C$L3,EQ              ; [CPU_] |183| 
        ; branchcc occurs ; [] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 183,column 21,is_stmt,isa 0
        ADDB      XAR4,#4               ; [CPU_] |183| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | DispCommand=DispTable[tabno]; //取命令                              
; 186 | //------ 合成 LCD 命令 ---------                                   
;----------------------------------------------------------------------
        MOVL      XAR6,#_DispTable      ; [CPU_U] |184| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR6              ; [CPU_] |184| 
        ADD       ACC,AR4               ; [CPU_] |184| 
        MOVL      XAR4,ACC              ; [CPU_] |184| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 187,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | str[0]=DispCommand;                                                    
; 188 | num = 24;                                                              
;----------------------------------------------------------------------
        MOV       *+FP[6],AL            ; [CPU_] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 189,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | memcpy(&str[1],pStr,num); // main                                      
; 190 | num++;                                                                 
; 192 | //------- 发送 --------------                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |189| 
        ADD       AR4,#-129             ; [CPU_] |189| 
        MOVB      XAR1,#24              ; [CPU_] |189| 
        MOV       ACC,AR1               ; [CPU_] |189| 
        MOVZ      AR4,AR4               ; [CPU_] |189| 
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_name("_memcpy")
	.dwattr $C$DW$103, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |189| 
        ; call occurs [#_memcpy] ; [] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 193,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | SendStringToC(str,num); // 有完整保护                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |193| 
        ADD       AR4,#-130             ; [CPU_] |193| 
        ADDB      XAR1,#1               ; [CPU_] |193| 
        MOV       AL,AR1                ; [CPU_] |193| 
        MOVZ      AR4,AR4               ; [CPU_] |193| 
$C$DW$104	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$104, DW_AT_low_pc(0x00)
	.dwattr $C$DW$104, DW_AT_name("_SendStringToC")
	.dwattr $C$DW$104, DW_AT_TI_call

        LCR       #_SendStringToC       ; [CPU_] |193| 
        ; call occurs [#_SendStringToC] ; [] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 196,column 1,is_stmt,isa 0
        ADD       SP,#-130              ; [CPU_] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$93, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$93, DW_AT_TI_end_line(0xc4)
	.dwattr $C$DW$93, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$93

	.sect	".text"
	.clink
	.global	_ShowMessageTip

$C$DW$106	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$106, DW_AT_name("ShowMessageTip")
	.dwattr $C$DW$106, DW_AT_low_pc(_ShowMessageTip)
	.dwattr $C$DW$106, DW_AT_high_pc(0x00)
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_ShowMessageTip")
	.dwattr $C$DW$106, DW_AT_external
	.dwattr $C$DW$106, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$106, DW_AT_TI_begin_line(0xc8)
	.dwattr $C$DW$106, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$106, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 201,column 1,is_stmt,address _ShowMessageTip,isa 0

	.dwfde $C$DW$CIE, _ShowMessageTip
$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("message")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_message")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg12]

$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_name("low")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_low")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 200 | void ShowMessageTip( char * message,int low)                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowMessageTip               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ShowMessageTip:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 202,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | if(!bManualPannel)  // 485 通信                                      
; 204 |         return; // 485 通信 则返回                                
; 206 | //------ 手操器 LCD 显示 ------------                             
;----------------------------------------------------------------------
        MOVW      DP,#_bManualPannel    ; [CPU_U] 
        MOV       AH,@_bManualPannel    ; [CPU_] |202| 
        B         $C$L7,EQ              ; [CPU_] |202| 
        ; branchcc occurs ; [] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 207,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 207 | switch(low)                                                            
; 209 | case SECONDSHOW:                                                       
; 210 |         LCDStrDisplay( (char*)message,ROW2,NOSHADOW);   //正在复位 
; 211 |         break;                                                         
; 212 | case THIRDSHOW:                                                        
; 213 |         LCDStrDisplay( (char*)message,ROW3,NOSHADOW);                  
; 214 |         break;                                                         
; 215 | case FOURTHSHOW:                                                       
; 216 |         LCDStrDisplay( (char*)message,ROW4,NOSHADOW);                  
; 217 |         break;                                                         
; 218 | default: //3                                                           
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |207| 
        B         $C$L6,EQ              ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
        CMPB      AL,#3                 ; [CPU_] |207| 
        B         $C$L5,EQ              ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
        CMPB      AL,#4                 ; [CPU_] |207| 
        B         $C$L4,EQ              ; [CPU_] |207| 
        ; branchcc occurs ; [] |207| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 219,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | LCDStrDisplay( (char*)message,ROW3,NOSHADOW);                          
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |219| 
        MOVB      AH,#0                 ; [CPU_] |219| 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_LCDStrDisplay")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_LCDStrDisplay       ; [CPU_] |219| 
        ; call occurs [#_LCDStrDisplay] ; [] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 220,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L7,UNC             ; [CPU_] |220| 
        ; branch occurs ; [] |220| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 216,column 3,is_stmt,isa 0
        MOVB      AL,#4                 ; [CPU_] |216| 
        MOVB      AH,#0                 ; [CPU_] |216| 
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_name("_LCDStrDisplay")
	.dwattr $C$DW$110, DW_AT_TI_call

        LCR       #_LCDStrDisplay       ; [CPU_] |216| 
        ; call occurs [#_LCDStrDisplay] ; [] |216| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 217,column 3,is_stmt,isa 0
        B         $C$L7,UNC             ; [CPU_] |217| 
        ; branch occurs ; [] |217| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 213,column 3,is_stmt,isa 0
        MOVB      AL,#3                 ; [CPU_] |213| 
        MOVB      AH,#0                 ; [CPU_] |213| 
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_name("_LCDStrDisplay")
	.dwattr $C$DW$111, DW_AT_TI_call

        LCR       #_LCDStrDisplay       ; [CPU_] |213| 
        ; call occurs [#_LCDStrDisplay] ; [] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 214,column 3,is_stmt,isa 0
        B         $C$L7,UNC             ; [CPU_] |214| 
        ; branch occurs ; [] |214| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 210,column 3,is_stmt,isa 0
        MOVB      AL,#2                 ; [CPU_] |210| 
        MOVB      AH,#0                 ; [CPU_] |210| 
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_name("_LCDStrDisplay")
	.dwattr $C$DW$112, DW_AT_TI_call

        LCR       #_LCDStrDisplay       ; [CPU_] |210| 
        ; call occurs [#_LCDStrDisplay] ; [] |210| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 223,column 1,is_stmt,isa 0
$C$DW$113	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$113, DW_AT_low_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$106, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$106, DW_AT_TI_end_line(0xdf)
	.dwattr $C$DW$106, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$106

	.sect	".text"
	.clink
	.global	_StringChangeToScreen

$C$DW$114	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$114, DW_AT_name("StringChangeToScreen")
	.dwattr $C$DW$114, DW_AT_low_pc(_StringChangeToScreen)
	.dwattr $C$DW$114, DW_AT_high_pc(0x00)
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_StringChangeToScreen")
	.dwattr $C$DW$114, DW_AT_external
	.dwattr $C$DW$114, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$114, DW_AT_TI_begin_line(0xe2)
	.dwattr $C$DW$114, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$114, DW_AT_TI_max_frame_size(-34)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 227,column 1,is_stmt,address _StringChangeToScreen,isa 0

	.dwfde $C$DW$CIE, _StringChangeToScreen
$C$DW$115	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$115, DW_AT_name("message")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_message")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$115, DW_AT_location[DW_OP_reg12]

$C$DW$116	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$116, DW_AT_name("pTargStr")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_pTargStr")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 226 | void StringChangeToScreen(unsigned int *message,unsigned char *pTargStr
;     | ) // 转到 temp_SCIC 中                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StringChangeToScreen         FR SIZE:  32           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 24 Auto,  8 SOE     *
;***************************************************************

_StringChangeToScreen:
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
        ADDB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -34
;* AR1   assigned to _pTargStr
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("pTargStr")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_pTargStr")
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$117, DW_AT_location[DW_OP_reg6]

;* AR4   assigned to _start
$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("start")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_start")
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$118, DW_AT_location[DW_OP_reg12]

;* AR2   assigned to _i
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("i")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$119, DW_AT_location[DW_OP_reg8]

;* AR3   assigned to _totalleng
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("totalleng")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_totalleng")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$120, DW_AT_location[DW_OP_reg10]

;* AR6   assigned to _leng
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("leng")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_leng")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$121, DW_AT_location[DW_OP_reg16]

$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("strx")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$240)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_breg20 -24]

;----------------------------------------------------------------------
; 228 | int start,i,totalleng,leng; //一行12个汉字，24个字符          
; 229 | //unsigned char temp;                                                  
; 230 | char strx[24];                                                         
;----------------------------------------------------------------------
        MOV32     R4H,XAR4              ; [CPU_] |227| 
        MOVL      XAR1,XAR5             ; [CPU_] |227| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 233,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | for(i=0;i<24;i++) pTargStr[i]=0x20;  // temp _SCIC 清 0               
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |233| 
        MOV       AL,AR2                ; [CPU_] |233| 
        CMPB      AL,#24                ; [CPU_] |233| 
        B         $C$L9,GEQ             ; [CPU_] |233| 
        ; branchcc occurs ; [] |233| 
        SETC      SXM                   ; [CPU_] 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 233,column 20,is_stmt,isa 0
        MOVL      ACC,XAR1              ; [CPU_] |233| 
        ADD       ACC,AR2               ; [CPU_] |233| 
        MOVL      XAR4,ACC              ; [CPU_] |233| 
        MOVB      *+XAR4[0],#32,UNC     ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 233,column 15,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |233| 
        MOV       AL,AR2                ; [CPU_] |233| 
        CMPB      AL,#24                ; [CPU_] |233| 
        B         $C$L8,LT              ; [CPU_] |233| 
        ; branchcc occurs ; [] |233| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 234 | totalleng = 0;                                                         
; 235 | //------------------scic,scib-------------------------                 
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 236,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | for (i=0;i<24;i++)  // 先取 24 位                                   
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |236| 
        MOV       AL,AR2                ; [CPU_] |236| 
        CMPB      AL,#24                ; [CPU_] |236| 
        B         $C$L13,GEQ            ; [CPU_] |236| 
        ; branchcc occurs ; [] |236| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 238,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | if (0 == (message[i] & 0x0FF00)) //高位为0则 直接送入, 非 汉
;     | 字                                                                    
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |238| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR2               ; [CPU_] |238| 
        MOVL      XAR4,ACC              ; [CPU_] |238| 
        AND       AL,*+XAR4[0],#0xff00  ; [CPU_] |238| 
        B         $C$L11,NEQ            ; [CPU_] |238| 
        ; branchcc occurs ; [] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 240,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 240 | strx[i] = message[i];                                                  
;----------------------------------------------------------------------
        MOV32     XAR7,R4H              ; [CPU_] |240| 
        MOVZ      AR4,SP                ; [CPU_] |240| 
        MOVL      ACC,XAR7              ; [CPU_] |240| 
        SUBB      XAR4,#24              ; [CPU_U] |240| 
        ADD       ACC,AR2               ; [CPU_] |240| 
        MOVL      XAR7,ACC              ; [CPU_] |240| 
        MOVU      ACC,AR4               ; [CPU_] |240| 
        ADD       ACC,AR2               ; [CPU_] |240| 
        MOVL      XAR4,ACC              ; [CPU_] |240| 
        MOV       AL,*XAR7              ; [CPU_] |240| 
        MOV       *+XAR4[0],AL          ; [CPU_] |240| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 241,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 241 | totalleng++;                                                           
;----------------------------------------------------------------------
        ADDB      XAR3,#1               ; [CPU_] |241| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 242,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | else      // 双字节 , 转换为单字节                            
;----------------------------------------------------------------------
        B         $C$L12,UNC            ; [CPU_] |242| 
        ; branch occurs ; [] |242| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 245,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | strx[i] = ChangeToScreen(message[i]); // 汉 字 码 表 转 换       
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |245| 
        ADD       ACC,AR2               ; [CPU_] |245| 
        MOVL      XAR4,ACC              ; [CPU_] |245| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |245| 
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_ChangeToScreen")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_ChangeToScreen      ; [CPU_] |245| 
        ; call occurs [#_ChangeToScreen] ; [] |245| 
        MOVZ      AR4,SP                ; [CPU_] |245| 
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR6,AL                ; [CPU_] |245| 
        SUBB      XAR4,#24              ; [CPU_U] |245| 
        MOVU      ACC,AR4               ; [CPU_] |245| 
        ADD       ACC,AR2               ; [CPU_] |245| 
        MOVL      XAR4,ACC              ; [CPU_] |245| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 246,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | totalleng+=2;                                                          
;----------------------------------------------------------------------
        ADDB      XAR3,#2               ; [CPU_] |246| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 249,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | if( message[i] == 0 )  break;// 0结尾符  退出                     
; 250 | if(totalleng >=24)  break;                                             
; 253 | //------------------for scic- 中间对齐 -----------------------     
;----------------------------------------------------------------------
        MOV32     ACC,R4H               ; [CPU_] |249| 
        ADD       ACC,AR2               ; [CPU_] |249| 
        MOVL      XAR4,ACC              ; [CPU_] |249| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |249| 
        B         $C$L13,EQ             ; [CPU_] |249| 
        ; branchcc occurs ; [] |249| 
        MOV       AL,AR3                ; [CPU_] 
        CMPB      AL,#24                ; [CPU_] |249| 
        B         $C$L13,GEQ            ; [CPU_] |249| 
        ; branchcc occurs ; [] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 236,column 16,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |236| 
        MOV       AL,AR2                ; [CPU_] |236| 
        CMPB      AL,#24                ; [CPU_] |236| 
        B         $C$L10,LT             ; [CPU_] |236| 
        ; branchcc occurs ; [] |236| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 254,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | leng=i;  //双字节数                                                
; 255 | if(!DisplayModel) //中间 对齐 24 字符                            
; 257 |         start=(24-totalleng)/2;         //totalleng为字节总数     
; 259 | else                                                                   
;----------------------------------------------------------------------
        MOVZ      AR6,AR2               ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 261,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | if(totalleng >= 16) start = 0;                                         
; 262 | else    start=(16-totalleng)/2;         //totalleng为字节总数     
;----------------------------------------------------------------------
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |261| 
        MOV       AL,*+XAR4[2]          ; [CPU_] |261| 
        B         $C$L16,EQ             ; [CPU_] |261| 
        ; branchcc occurs ; [] |261| 
        MOV       AL,AR3                ; [CPU_] 
        CMPB      AL,#16                ; [CPU_] |261| 
        B         $C$L14,LT             ; [CPU_] |261| 
        ; branchcc occurs ; [] |261| 
        MOVB      AL,#0                 ; [CPU_] |261| 
        B         $C$L15,UNC            ; [CPU_] |261| 
        ; branch occurs ; [] |261| 
$C$L14:    
        MOVB      AL,#16                ; [CPU_] |261| 
        SUB       AL,AR3                ; [CPU_] |261| 
        MOV       AH,AL                 ; [CPU_] |261| 
        LSR       AL,15                 ; [CPU_] |261| 
        ADD       AL,AH                 ; [CPU_] |261| 
        ASR       AL,1                  ; [CPU_] |261| 
$C$L15:    
        MOVZ      AR4,AL                ; [CPU_] |261| 
        B         $C$L17,UNC            ; [CPU_] |261| 
        ; branch occurs ; [] |261| 
$C$L16:    
        MOVB      AL,#24                ; [CPU_] |261| 
        SUB       AL,AR3                ; [CPU_] |261| 
        MOV       AH,AL                 ; [CPU_] |261| 
        LSR       AL,15                 ; [CPU_] |261| 
        ADD       AL,AH                 ; [CPU_] |261| 
        ASR       AL,1                  ; [CPU_] |261| 
        MOVZ      AR4,AL                ; [CPU_] |261| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 264,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | if ((start%2)!=0) start--;  //定start为偶数,定起始号           
;----------------------------------------------------------------------
        TBIT      AR4,#0                ; [CPU_] |264| 
        B         $C$L18,NTC            ; [CPU_] |264| 
        ; branchcc occurs ; [] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 264,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | //------- 转移 --------------                                        
;----------------------------------------------------------------------
        SUBB      XAR4,#1               ; [CPU_U] |264| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 266,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | for (i=0;i<leng;i++)// 最 多 24 字 符                              
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |266| 
        MOV       AL,AR6                ; [CPU_] |266| 
        CMP       AL,AR2                ; [CPU_] |266| 
        B         $C$L20,LEQ            ; [CPU_] |266| 
        ; branchcc occurs ; [] |266| 
        SETC      SXM                   ; [CPU_] 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 268,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | if(LCDTXBUFSIZE > (i+start))                                           
;----------------------------------------------------------------------
        MOV       AL,AR4                ; [CPU_] |268| 
        ADD       AL,AR2                ; [CPU_] |268| 
        CMPB      AL,#40                ; [CPU_] |268| 
        B         $C$L20,GEQ            ; [CPU_] |268| 
        ; branchcc occurs ; [] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 270,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | pTargStr[i+start] = strx[i];                                           
; 272 | else break;                                                            
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |270| 
        SUBB      XAR5,#24              ; [CPU_U] |270| 
        MOVZ      AR7,AR5               ; [CPU_] |270| 
        MOV       PL,AR4                ; [CPU_] |270| 
        MOVL      ACC,XAR7              ; [CPU_] |270| 
        ADD       ACC,AR2               ; [CPU_] |270| 
        MOVL      XAR7,ACC              ; [CPU_] |270| 
        MOV       AL,AR2                ; [CPU_] |270| 
        ADD       PL,AL                 ; [CPU_] |270| 
        MOVL      ACC,XAR1              ; [CPU_] |270| 
        ADD       ACC,PL                ; [CPU_] |270| 
        MOVL      XAR5,ACC              ; [CPU_] |270| 
        MOV       AL,*XAR7              ; [CPU_] |270| 
        MOV       *+XAR5[0],AL          ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 266,column 11,is_stmt,isa 0
        ADDB      XAR2,#1               ; [CPU_] |266| 
        MOV       AL,AR6                ; [CPU_] |266| 
        CMP       AL,AR2                ; [CPU_] |266| 
        B         $C$L19,GT             ; [CPU_] |266| 
        ; branchcc occurs ; [] |266| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | pTargStr[LCDTXBUFSIZE] = 0;     // 字符尾                           
;----------------------------------------------------------------------
        MOVB      XAR0,#40              ; [CPU_] |274| 
        MOV       *+XAR1[AR0],#0        ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 275,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -10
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
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$114, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$114, DW_AT_TI_end_line(0x113)
	.dwattr $C$DW$114, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$114

	.sect	".text"
	.clink
	.global	_ChangeCharToUnicode

$C$DW$125	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$125, DW_AT_name("ChangeCharToUnicode")
	.dwattr $C$DW$125, DW_AT_low_pc(_ChangeCharToUnicode)
	.dwattr $C$DW$125, DW_AT_high_pc(0x00)
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_ChangeCharToUnicode")
	.dwattr $C$DW$125, DW_AT_external
	.dwattr $C$DW$125, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$125, DW_AT_TI_begin_line(0x116)
	.dwattr $C$DW$125, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$125, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 279,column 1,is_stmt,address _ChangeCharToUnicode,isa 0

	.dwfde $C$DW$CIE, _ChangeCharToUnicode
$C$DW$126	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$126, DW_AT_name("source")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_source")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_reg12]

$C$DW$127	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$127, DW_AT_name("dest")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_dest")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 278 | void ChangeCharToUnicode(char * source,unsigned int * dest)  //LCD , SC
;     | IC  最多 200 bytes                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ChangeCharToUnicode          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ChangeCharToUnicode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR7   assigned to _i
$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("i")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg18]

;* PH    assigned to _j
$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("j")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg3]

;* PL    assigned to _temp1
$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("temp1")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_temp1")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg2]

;* AR0   assigned to _temp2
$C$DW$131	.dwtag  DW_TAG_variable
	.dwattr $C$DW$131, DW_AT_name("temp2")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_temp2")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg4]

;----------------------------------------------------------------------
; 281 | int i,j;                                                               
; 282 | unsigned int temp1,temp2;                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 284,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 284 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOV       PH,#0                 ; [CPU_] |284| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 285,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 285 | for(i=0 ; i < LCDTXBUFSIZE; i++ )  // 40 字符                        
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |285| 
        MOV       AL,AR7                ; [CPU_] |285| 
        CMPB      AL,#40                ; [CPU_] |285| 
        B         $C$L24,GEQ            ; [CPU_] |285| 
        ; branchcc occurs ; [] |285| 
        SETC      SXM                   ; [CPU_] 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 287,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | if(source[i] == 0) break;  // 尾则退出                             
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |287| 
        ADD       ACC,AR7               ; [CPU_] |287| 
        MOVL      XAR6,ACC              ; [CPU_] |287| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |287| 
        B         $C$L24,EQ             ; [CPU_] |287| 
        ; branchcc occurs ; [] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 288,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 288 | temp1=(unsigned int)source[i]&0x00ff;                                  
; 289 | if(temp1 <31 || temp1 > 127)  //中文 // 化为双字节              
; 291 |       temp2=(unsigned int)source[i+1]&0x00ff;                          
; 292 |       dest[j++] = (int)((temp2<<8) | temp1);  // 16 位                
; 293 |       i++;  // 需 2 位                                               
; 295 | else  // 单字节                                                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |288| 
        ADD       ACC,AR7               ; [CPU_] |288| 
        MOVL      XAR6,ACC              ; [CPU_] |288| 
        AND       AL,*+XAR6[0],#0x00ff  ; [CPU_] |288| 
        MOV       PL,AL                 ; [CPU_] |288| 
        CMPB      AL,#31                ; [CPU_] |288| 
        B         $C$L22,LO             ; [CPU_] |288| 
        ; branchcc occurs ; [] |288| 
        CMPB      AL,#127               ; [CPU_] |288| 
        B         $C$L22,HI             ; [CPU_] |288| 
        ; branchcc occurs ; [] |288| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 297,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 297 | dest[j++] = temp1;                                                     
;----------------------------------------------------------------------
        MOVZ      AR0,PH                ; [CPU_] |297| 
        MOV       PH,#1                 ; [CPU_] |297| 
        MOV       AL,PH                 ; [CPU_] |297| 
        ADD       AL,AR0                ; [CPU_] |297| 
        MOV       PH,AL                 ; [CPU_] |297| 
        MOVL      ACC,XAR5              ; [CPU_] |297| 
        ADD       ACC,AR0               ; [CPU_] |297| 
        MOVL      XAR6,ACC              ; [CPU_] |297| 
        MOV       *+XAR6[0],P           ; [CPU_] |297| 
        B         $C$L23,UNC            ; [CPU_] |297| 
        ; branch occurs ; [] |297| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 291,column 3,is_stmt,isa 0
        MOVB      XAR6,#1               ; [CPU_] |291| 
        MOV       AL,AR7                ; [CPU_] |291| 
        ADD       AR6,AL                ; [CPU_] |291| 
        MOVL      ACC,XAR4              ; [CPU_] |291| 
        ADD       ACC,AR6               ; [CPU_] |291| 
        MOVL      XAR6,ACC              ; [CPU_] |291| 
        AND       AL,*+XAR6[0],#0x00ff  ; [CPU_] |291| 
        MOVZ      AR0,AL                ; [CPU_] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 292,column 3,is_stmt,isa 0
        MOV       T,PH                  ; [CPU_] |292| 
        MOV       PH,#1                 ; [CPU_] |292| 
        MOV       AL,PH                 ; [CPU_] |292| 
        ADD       AL,T                  ; [CPU_] |292| 
        MOV       PH,AL                 ; [CPU_] |292| 
        MOVL      ACC,XAR5              ; [CPU_] |292| 
        ADD       ACC,T                 ; [CPU_] |292| 
        MOVL      XAR6,ACC              ; [CPU_] |292| 
        MOV       ACC,AR0 << #8         ; [CPU_] |292| 
        OR        AL,PL                 ; [CPU_] |292| 
        MOV       *+XAR6[0],AL          ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 293,column 3,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |293| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 285,column 30,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |285| 
        MOV       AL,AR7                ; [CPU_] |285| 
        CMPB      AL,#40                ; [CPU_] |285| 
        B         $C$L21,LT             ; [CPU_] |285| 
        ; branchcc occurs ; [] |285| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 300 | dest[j++]=0;                                                           
;----------------------------------------------------------------------
        MOVL      ACC,XAR5              ; [CPU_] |300| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,PH                ; [CPU_] |300| 
        MOVL      XAR4,ACC              ; [CPU_] |300| 
        MOV       *+XAR4[0],#0          ; [CPU_] |300| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 301,column 1,is_stmt,isa 0
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$125, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$125, DW_AT_TI_end_line(0x12d)
	.dwattr $C$DW$125, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$125

	.sect	".text"
	.clink
	.global	_ChangeToScreen

$C$DW$133	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$133, DW_AT_name("ChangeToScreen")
	.dwattr $C$DW$133, DW_AT_low_pc(_ChangeToScreen)
	.dwattr $C$DW$133, DW_AT_high_pc(0x00)
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_ChangeToScreen")
	.dwattr $C$DW$133, DW_AT_external
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$133, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$133, DW_AT_TI_begin_line(0x12f)
	.dwattr $C$DW$133, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$133, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 304,column 1,is_stmt,address _ChangeToScreen,isa 0

	.dwfde $C$DW$CIE, _ChangeToScreen
$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_name("t")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_t")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 303 | unsigned char ChangeToScreen(int t)  // 只汉字使用 , 速度可慢 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ChangeToScreen               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ChangeToScreen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _t
$C$DW$135	.dwtag  DW_TAG_variable
	.dwattr $C$DW$135, DW_AT_name("t")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_t")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg2]

;* PH    assigned to _ScreenText
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("ScreenText")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_ScreenText")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg3]

;* AR6   assigned to _i
$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("i")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg16]

;* AR7   assigned to _temp
$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("temp")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_reg18]

;* AR4   assigned to _j
$C$DW$139	.dwtag  DW_TAG_variable
	.dwattr $C$DW$139, DW_AT_name("j")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_reg12]

        MOV       PL,AL                 ; [CPU_] |304| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 305,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 305 | unsigned char ScreenText = ' ' ;                                       
;----------------------------------------------------------------------
        MOV       PH,#32                ; [CPU_] |305| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 307,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | int i=0,temp,j=0;                                                      
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |307| 
        MOVZ      AR4,AR6               ; [CPU_] |307| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 309,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 309 | while (TabChinese[i]!=0)  // 没找到则显示空格                  
; 311 |         if(i > 26) break;                                              
; 312 |         // 从 TabChinese 中 16 bits 值                              
; 313 |         temp=(unsigned int)TabChinese[i+1];                            
; 314 |     temp=(temp<<8)&0x0ff00;                                            
; 315 |         temp=temp|((unsigned int)TabChinese[i]&0x00ff);
;     |                                                                        
; 316 |              //--------- 比 较 --------                              
; 317 |         if(temp==t) //找到则 化为 8 位码 ,  t为 16 位         
; 319 |               ScreenText = Tab_Screen[j]; // 化为 8 位码           
; 320 |               break;                                                   
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        B         $C$L26,UNC            ; [CPU_] |309| 
        ; branch occurs ; [] |309| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 323,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | i+=2; j++;                                                             
;----------------------------------------------------------------------
        ADDB      XAR6,#2               ; [CPU_] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 323,column 11,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |323| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 309,column 11,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOVW      DP,#_TabChinese       ; [CPU_U] 
        MOV       ACC,AL                ; [CPU_] |309| 
        ADDL      ACC,@_TabChinese      ; [CPU_] |309| 
        MOVL      XAR5,ACC              ; [CPU_] |309| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |309| 
        B         $C$L27,EQ             ; [CPU_] |309| 
        ; branchcc occurs ; [] |309| 
        MOV       AH,AR6                ; [CPU_] 
        CMPB      AH,#26                ; [CPU_] |309| 
        B         $C$L27,GT             ; [CPU_] |309| 
        ; branchcc occurs ; [] |309| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 313,column 5,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |313| 
        ADD       AL,AR6                ; [CPU_] |313| 
        MOV       ACC,AL                ; [CPU_] |313| 
        ADDL      ACC,@_TabChinese      ; [CPU_] |313| 
        MOVL      XAR5,ACC              ; [CPU_] |313| 
        MOVZ      AR7,*+XAR5[0]         ; [CPU_] |313| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 314,column 8,is_stmt,isa 0
        MOV       AH,AR7                ; [CPU_] 
        LSL       AH,8                  ; [CPU_] |314| 
        MOVZ      AR7,AH                ; [CPU_] |314| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 315,column 5,is_stmt,isa 0
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |315| 
        ADDL      ACC,@_TabChinese      ; [CPU_] |315| 
        MOVL      XAR5,ACC              ; [CPU_] |315| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |315| 
        ANDB      AH,#0xff              ; [CPU_] |315| 
        OR        AR7,AH                ; [CPU_] |315| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 317,column 5,is_stmt,isa 0
        MOV       AH,PL                 ; [CPU_] 
        CMP       AH,AR7                ; [CPU_] |317| 
        B         $C$L25,NEQ            ; [CPU_] |317| 
        ; branchcc occurs ; [] |317| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 319,column 4,is_stmt,isa 0
        MOVL      XAR5,#_Tab_Screen     ; [CPU_U] |319| 
        MOVL      ACC,XAR5              ; [CPU_] |319| 
        ADD       ACC,AR4               ; [CPU_] |319| 
        MOVL      XAR4,ACC              ; [CPU_] |319| 
        MOV       PH,*+XAR4[0]          ; [CPU_] |319| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 326,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 326 | return ScreenText;                                                     
;----------------------------------------------------------------------
        MOV       AL,PH                 ; [CPU_] |326| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 328,column 1,is_stmt,isa 0
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$133, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$133, DW_AT_TI_end_line(0x148)
	.dwattr $C$DW$133, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$133

	.sect	".text"
	.clink
	.global	_showMachineName

$C$DW$141	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$141, DW_AT_name("showMachineName")
	.dwattr $C$DW$141, DW_AT_low_pc(_showMachineName)
	.dwattr $C$DW$141, DW_AT_high_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_showMachineName")
	.dwattr $C$DW$141, DW_AT_external
	.dwattr $C$DW$141, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$141, DW_AT_TI_begin_line(0x149)
	.dwattr $C$DW$141, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$141, DW_AT_TI_max_frame_size(-36)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 330,column 1,is_stmt,address _showMachineName,isa 0

	.dwfde $C$DW$CIE, _showMachineName
;----------------------------------------------------------------------
; 329 | void showMachineName()                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _showMachineName              FR SIZE:  34           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 32 Auto,  2 SOE     *
;***************************************************************

_showMachineName:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#32                ; [CPU_U] 
	.dwcfi	cfa_offset, -36
;* AL    assigned to _nRet
$C$DW$142	.dwtag  DW_TAG_variable
	.dwattr $C$DW$142, DW_AT_name("nRet")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg0]

;* AR1   assigned to _pstr
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("pstr")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_reg6]

$C$DW$144	.dwtag  DW_TAG_variable
	.dwattr $C$DW$144, DW_AT_name("dispstr")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_dispstr")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$241)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_breg20 -32]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 331,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 331 | char dispstr[32] = "iECHO      cutter";                                
; 332 | char *str;                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |331| 
        SUBB      XAR4,#32              ; [CPU_U] |331| 
        MOVZ      AR4,AR4               ; [CPU_] |331| 
        MOVL      XAR7,#_$P$T0$1        ; [CPU_U] |331| 
        RPT       #31
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 333,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | if(bAREAWIND) return;  //气域控制则返回                         
;----------------------------------------------------------------------
        MOVW      DP,#_bAREAWIND        ; [CPU_U] 
        MOV       AL,@_bAREAWIND        ; [CPU_] |333| 
        B         $C$L39,NEQ            ; [CPU_] |333| 
        ; branchcc occurs ; [] |333| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 335,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | if(bDisplayManualName)  //按自定义名称显示                     
; 337 |         SpecialPara.MachineName[16] = 0;                               
; 338 |         str = SpecialPara.MachineName;                                 
; 340 | else    //按机器型号显示                                        
; 342 |         int nRet;                                                      
;----------------------------------------------------------------------
        MOVB      XAR0,#17              ; [CPU_] |335| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |335| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |335| 
        B         $C$L37,NEQ            ; [CPU_] |335| 
        ; branchcc occurs ; [] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 343,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | char *pstr = &dispstr[6];                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |343| 
        SUBB      XAR4,#26              ; [CPU_U] |343| 
        MOVZ      AR1,AR4               ; [CPU_] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 344,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | if(MachineModel == SK_MACHINE)           {pstr[0]='S';pstr[1]='K';
;     |                          }               //{temp_TabChinese="iEcho SK C
;     | utter";}//"柯瑞自动化有限公司";                               
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |344| 
        CMPB      AL,#22                ; [CPU_] |344| 
        B         $C$L35,EQ             ; [CPU_] |344| 
        ; branchcc occurs ; [] |344| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 345,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | else if(MachineModel == SC_MACHINE)  {pstr[0]='S';pstr[1]='C';
;     |                  }               //{temp_TabChinese="iEcho SC Cutter";}
;     | //"柯瑞自动化有限公司";                                       
;----------------------------------------------------------------------
        CMPB      AL,#11                ; [CPU_] |345| 
        B         $C$L34,EQ             ; [CPU_] |345| 
        ; branchcc occurs ; [] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 346,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | else if(MachineModel == BK_MACHINE)  {pstr[0]='B';pstr[1]='K';
;     |                  }               //{temp_TabChinese="iEcho BK Cutter";}
;----------------------------------------------------------------------
        CMPB      AL,#33                ; [CPU_] |346| 
        B         $C$L33,EQ             ; [CPU_] |346| 
        ; branchcc occurs ; [] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 347,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | else if(MachineModel == PK2_MACHINE) {pstr[0]='P';pstr[1]='K';
;     |                  }               //{temp_TabChinese="iEcho PK2 Cutter";
;     | }                                                                      
;----------------------------------------------------------------------
        CMPB      AL,#38                ; [CPU_] |347| 
        B         $C$L32,EQ             ; [CPU_] |347| 
        ; branchcc occurs ; [] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 348,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | else if(MachineModel == BKM_MACHINE) {pstr[0]='B';pstr[1]='K'; pstr[2]=
;     | 'M'; }           //{temp_TabChinese="iEcho BKM Cutter";}               
;----------------------------------------------------------------------
        CMPB      AL,#36                ; [CPU_] |348| 
        B         $C$L31,EQ             ; [CPU_] |348| 
        ; branchcc occurs ; [] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 349,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | else if(MachineModel == TK_MACHINE)  {pstr[0]='T';pstr[1]='K';
;     |                  }               //{temp_TabChinese="iEcho TK Cutter";}
;----------------------------------------------------------------------
        CMPB      AL,#34                ; [CPU_] |349| 
        B         $C$L30,EQ             ; [CPU_] |349| 
        ; branchcc occurs ; [] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 350,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | else if(MachineModel == GLK_MACHINE) {pstr[0]='G';pstr[1]='L'; pstr[2]=
;     | 'K';             //{temp_TabChinese="iEcho GLK Cutter"; }              
;----------------------------------------------------------------------
        CMPB      AL,#13                ; [CPU_] |350| 
        B         $C$L29,NEQ            ; [CPU_] |350| 
        ; branchcc occurs ; [] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 350,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#71,UNC     ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 350,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#76,UNC     ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 350,column 66,is_stmt,isa 0
        MOVB      *+XAR1[2],#75,UNC     ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 351,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | nRet = GetGLKMachineModel();                                           
; 352 |                         if(nRet == 3)           {pstr[2]='S';  pstr[3]=
;     | 'C'; }                                  //{temp_TabChinese="iEcho GLSC 
;     | Cutter"; }                                                             
;----------------------------------------------------------------------
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_GetGLKMachineModel")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_GetGLKMachineModel  ; [CPU_] |351| 
        ; call occurs [#_GetGLKMachineModel] ; [] |351| 
        CMPB      AL,#3                 ; [CPU_] |351| 
        B         $C$L28,EQ             ; [CPU_] |351| 
        ; branchcc occurs ; [] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 353,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | else if(nRet == 2)  {pstr[2]='S';  pstr[3]='A'; }
;     |                 //{temp_TabChinese="iEcho GLSA Cutter"; }              
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |353| 
        B         $C$L36,NEQ            ; [CPU_] |353| 
        ; branchcc occurs ; [] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 353,column 34,is_stmt,isa 0
        MOVB      *+XAR1[2],#83,UNC     ; [CPU_] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 353,column 48,is_stmt,isa 0
        MOVB      *+XAR1[3],#65,UNC     ; [CPU_] |353| 
        B         $C$L36,UNC            ; [CPU_] |353| 
        ; branch occurs ; [] |353| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 352,column 30,is_stmt,isa 0
        MOVB      *+XAR1[2],#83,UNC     ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 352,column 44,is_stmt,isa 0
        MOVB      *+XAR1[3],#67,UNC     ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 352,column 57,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |352| 
        ; branch occurs ; [] |352| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 355,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 355 | else                                                             {pstr[
;     | 0]='S';pstr[1]='C'; pstr[2]='T'; }               //{temp_TabChinese="iE
;     | cho SCT Cutter";}                                                      
;----------------------------------------------------------------------
        MOVB      *+XAR1[0],#83,UNC     ; [CPU_] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 355,column 32,is_stmt,isa 0
        MOVB      *+XAR1[1],#67,UNC     ; [CPU_] |355| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 355,column 45,is_stmt,isa 0
        MOVB      *+XAR1[2],#84,UNC     ; [CPU_] |355| 
        B         $C$L36,UNC            ; [CPU_] |355| 
        ; branch occurs ; [] |355| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 349,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#84,UNC     ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 349,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#75,UNC     ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 349,column 70,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |349| 
        ; branch occurs ; [] |349| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 348,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#66,UNC     ; [CPU_] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 348,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#75,UNC     ; [CPU_] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 348,column 66,is_stmt,isa 0
        MOVB      *+XAR1[2],#77,UNC     ; [CPU_] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 348,column 79,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |348| 
        ; branch occurs ; [] |348| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 347,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#80,UNC     ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 347,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#75,UNC     ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 347,column 70,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |347| 
        ; branch occurs ; [] |347| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 346,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#66,UNC     ; [CPU_] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 346,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#75,UNC     ; [CPU_] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 346,column 70,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |346| 
        ; branch occurs ; [] |346| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 345,column 41,is_stmt,isa 0
        MOVB      *+XAR1[0],#83,UNC     ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 345,column 53,is_stmt,isa 0
        MOVB      *+XAR1[1],#67,UNC     ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 345,column 70,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |345| 
        ; branch occurs ; [] |345| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 344,column 38,is_stmt,isa 0
        MOVB      *+XAR1[0],#83,UNC     ; [CPU_] |344| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 344,column 50,is_stmt,isa 0
        MOVB      *+XAR1[1],#75,UNC     ; [CPU_] |344| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 356,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | str = dispstr;                                                         
; 358 | //temp_TabChinese = dispstr;                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |356| 
        SUBB      XAR4,#32              ; [CPU_U] |356| 
        MOVZ      AR4,AR4               ; [CPU_] |356| 
        B         $C$L38,UNC            ; [CPU_] |356| 
        ; branch occurs ; [] |356| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 337,column 3,is_stmt,isa 0
        MOVB      XAR0,#16              ; [CPU_] |337| 
        MOVL      XAR4,#_SpecialPara+29 ; [CPU_U] |337| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 338,column 3,is_stmt,isa 0
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 359,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | ShowMessageTip(str,SECONDSHOW);                                        
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |359| 
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_ShowMessageTip")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_ShowMessageTip      ; [CPU_] |359| 
        ; call occurs [#_ShowMessageTip] ; [] |359| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 360,column 1,is_stmt,isa 0
        SUBB      SP,#32                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$141, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$141, DW_AT_TI_end_line(0x168)
	.dwattr $C$DW$141, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$141

	.sect	".text"
	.clink
	.global	_InsertFloatToStr

$C$DW$148	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$148, DW_AT_name("InsertFloatToStr")
	.dwattr $C$DW$148, DW_AT_low_pc(_InsertFloatToStr)
	.dwattr $C$DW$148, DW_AT_high_pc(0x00)
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_InsertFloatToStr")
	.dwattr $C$DW$148, DW_AT_external
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$148, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$148, DW_AT_TI_begin_line(0x16b)
	.dwattr $C$DW$148, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$148, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 364,column 1,is_stmt,address _InsertFloatToStr,isa 0

	.dwfde $C$DW$CIE, _InsertFloatToStr
$C$DW$149	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$149, DW_AT_name("pc")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_reg12]

$C$DW$150	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$150, DW_AT_name("data")
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$150, DW_AT_location[DW_OP_regx 0x2b]

;----------------------------------------------------------------------
; 363 | int InsertFloatToStr(char *pc,float data)                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertFloatToStr             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InsertFloatToStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 365,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | int len = sprintf(pc,"%-5.4f",data);                                   
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL2         ; [CPU_U] |365| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |365| 
        MOV32     *-SP[4],R0H           ; [CPU_] |365| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_sprintf")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |365| 
        ; call occurs [#_sprintf] ; [] |365| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | return len;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 367,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$148, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$148, DW_AT_TI_end_line(0x16f)
	.dwattr $C$DW$148, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$148

	.sect	".text"
	.clink
	.global	_InsertDataToStr

$C$DW$153	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$153, DW_AT_name("InsertDataToStr")
	.dwattr $C$DW$153, DW_AT_low_pc(_InsertDataToStr)
	.dwattr $C$DW$153, DW_AT_high_pc(0x00)
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_InsertDataToStr")
	.dwattr $C$DW$153, DW_AT_external
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$153, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$153, DW_AT_TI_begin_line(0x172)
	.dwattr $C$DW$153, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$153, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 371,column 1,is_stmt,address _InsertDataToStr,isa 0

	.dwfde $C$DW$CIE, _InsertDataToStr
$C$DW$154	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$154, DW_AT_name("pc")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_reg12]

$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_name("data")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg0]

$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_name("format")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_format")
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 370 | int InsertDataToStr(char *pc,unsigned int data,int format)  // 最多 7
;     |  位                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertDataToStr              FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_InsertDataToStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* AR2   assigned to _pc
$C$DW$157	.dwtag  DW_TAG_variable
	.dwattr $C$DW$157, DW_AT_name("pc")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg8]

;* AL    assigned to _data
$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("data")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _format
$C$DW$159	.dwtag  DW_TAG_variable
	.dwattr $C$DW$159, DW_AT_name("format")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_format")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg1]

;* AR6   assigned to _i
$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("i")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _j
$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("j")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 372 | int i,j;                                                               
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |371| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 373,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | if(format == DECFORMAT)                                                
; 375 |         j = sprintf(pc,"%d",data);                                     
; 377 | else  //HEX , 只取 2 位数 ---4 位                                 
;----------------------------------------------------------------------
        CMPB      AH,#10                ; [CPU_] |373| 
        B         $C$L41,EQ             ; [CPU_] |373| 
        ; branchcc occurs ; [] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 379,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 380,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 380 | temp_table = IntConvertToStr(data);                                    
;----------------------------------------------------------------------
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_IntConvertToStr")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_IntConvertToStr     ; [CPU_] |380| 
        ; call occurs [#_IntConvertToStr] ; [] |380| 
        MOVW      DP,#_temp_table       ; [CPU_U] 
        MOVL      @_temp_table,XAR4     ; [CPU_] |380| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 381,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | for(i=0;i<4;i++)                                                       
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |381| 
        MOV       AL,AR6                ; [CPU_] |381| 
        CMPB      AL,#4                 ; [CPU_] |381| 
        B         $C$L42,GEQ            ; [CPU_] |381| 
        ; branchcc occurs ; [] |381| 
        SETC      SXM                   ; [CPU_] 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 383,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | if(temp_table[i] == 0) break;                                          
;----------------------------------------------------------------------
        MOV       ACC,AL                ; [CPU_] |383| 
        ADDL      ACC,@_temp_table      ; [CPU_] |383| 
        MOVL      XAR4,ACC              ; [CPU_] |383| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |383| 
        B         $C$L42,EQ             ; [CPU_] |383| 
        ; branchcc occurs ; [] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 384,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | pc[j++] = temp_table[i];                                               
;----------------------------------------------------------------------
        MOVZ      AR7,AR1               ; [CPU_] |384| 
        MOVB      AL,#1                 ; [CPU_] |384| 
        ADD       AL,AR7                ; [CPU_] |384| 
        MOVZ      AR1,AL                ; [CPU_] |384| 
        MOVL      ACC,XAR2              ; [CPU_] |384| 
        ADD       ACC,AR7               ; [CPU_] |384| 
        MOVL      XAR4,ACC              ; [CPU_] |384| 
        MOV       AL,AR6                ; [CPU_] |384| 
        MOV       ACC,AL                ; [CPU_] |384| 
        ADDL      ACC,@_temp_table      ; [CPU_] |384| 
        MOVL      XAR7,ACC              ; [CPU_] |384| 
        MOV       AL,*XAR7              ; [CPU_] |384| 
        MOV       *+XAR4[0],AL          ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 381,column 15,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |381| 
        MOV       AL,AR6                ; [CPU_] |381| 
        CMPB      AL,#4                 ; [CPU_] |381| 
        B         $C$L40,LT             ; [CPU_] |381| 
        ; branchcc occurs ; [] |381| 
        B         $C$L42,UNC            ; [CPU_] |381| 
        ; branch occurs ; [] |381| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 375,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |375| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |375| 
        MOV       *-SP[3],AL            ; [CPU_] |375| 
        MOVL      XAR4,XAR2             ; [CPU_] |375| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_sprintf")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |375| 
        ; call occurs [#_sprintf] ; [] |375| 
        MOVZ      AR1,AL                ; [CPU_] |375| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 388,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | return j;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 389,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$153, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$153, DW_AT_TI_end_line(0x185)
	.dwattr $C$DW$153, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$153

	.sect	".text"
	.clink
	.global	_InsertErrCodeToStr

$C$DW$165	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$165, DW_AT_name("InsertErrCodeToStr")
	.dwattr $C$DW$165, DW_AT_low_pc(_InsertErrCodeToStr)
	.dwattr $C$DW$165, DW_AT_high_pc(0x00)
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_InsertErrCodeToStr")
	.dwattr $C$DW$165, DW_AT_external
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$165, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$165, DW_AT_TI_begin_line(0x187)
	.dwattr $C$DW$165, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$165, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 392,column 1,is_stmt,address _InsertErrCodeToStr,isa 0

	.dwfde $C$DW$CIE, _InsertErrCodeToStr
$C$DW$166	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$166, DW_AT_name("pc")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg12]

$C$DW$167	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$167, DW_AT_name("errcode")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_errcode")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 391 | int InsertErrCodeToStr(unsigned int *pc,unsigned int errcode)  //  2 �
;     | �, 无逗号                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertErrCodeToStr           FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_InsertErrCodeToStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR2   assigned to _pc
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("pc")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _i
$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("i")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _j
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("j")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 393 | int i;                                                                 
;----------------------------------------------------------------------
        MOVL      XAR2,XAR4             ; [CPU_] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 394,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | int j = 0;                                                             
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 395,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 395 | temp_table = IntConvertToStr(errcode);                                 
;----------------------------------------------------------------------
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_IntConvertToStr")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_IntConvertToStr     ; [CPU_] |395| 
        ; call occurs [#_IntConvertToStr] ; [] |395| 
        MOVW      DP,#_temp_table       ; [CPU_U] 
        MOVL      @_temp_table,XAR4     ; [CPU_] |395| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 396,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 396 | for(i=0;i<2;i++)                                                       
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |396| 
        MOV       AL,AR6                ; [CPU_] |396| 
        CMPB      AL,#2                 ; [CPU_] |396| 
        B         $C$L44,GEQ            ; [CPU_] |396| 
        ; branchcc occurs ; [] |396| 
        SETC      SXM                   ; [CPU_] 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 398,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | pc[j++] = temp_table[i+2];                                             
;----------------------------------------------------------------------
        MOV       PL,AR1                ; [CPU_] |398| 
        MOVB      AL,#1                 ; [CPU_] |398| 
        ADD       AL,PL                 ; [CPU_] |398| 
        MOVZ      AR1,AL                ; [CPU_] |398| 
        MOVL      ACC,XAR2              ; [CPU_] |398| 
        ADD       ACC,PL                ; [CPU_] |398| 
        MOVL      XAR4,ACC              ; [CPU_] |398| 
        MOVB      AL,#2                 ; [CPU_] |398| 
        ADD       AL,AR6                ; [CPU_] |398| 
        MOV       ACC,AL                ; [CPU_] |398| 
        ADDL      ACC,@_temp_table      ; [CPU_] |398| 
        MOVL      XAR7,ACC              ; [CPU_] |398| 
        MOV       AL,*XAR7              ; [CPU_] |398| 
        MOV       *+XAR4[0],AL          ; [CPU_] |398| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 396,column 14,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |396| 
        MOV       AL,AR6                ; [CPU_] |396| 
        CMPB      AL,#2                 ; [CPU_] |396| 
        B         $C$L43,LT             ; [CPU_] |396| 
        ; branchcc occurs ; [] |396| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 400,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | return j;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |400| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 401,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$165, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$165, DW_AT_TI_end_line(0x191)
	.dwattr $C$DW$165, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$165

	.sect	".text"
	.clink
	.global	_GetMachineModel_str

$C$DW$173	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$173, DW_AT_name("GetMachineModel_str")
	.dwattr $C$DW$173, DW_AT_low_pc(_GetMachineModel_str)
	.dwattr $C$DW$173, DW_AT_high_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_GetMachineModel_str")
	.dwattr $C$DW$173, DW_AT_external
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$173, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$173, DW_AT_TI_begin_line(0x196)
	.dwattr $C$DW$173, DW_AT_TI_begin_column(0x08)
	.dwattr $C$DW$173, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 407,column 1,is_stmt,address _GetMachineModel_str,isa 0

	.dwfde $C$DW$CIE, _GetMachineModel_str
$C$DW$174	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$174, DW_AT_name("Machine_model")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 406 | char * GetMachineModel_str(int Machine_model)  // 必须为 6 字符, �
;     | ��则出错                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetMachineModel_str          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetMachineModel_str:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _p
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("p")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg12]

;* AL    assigned to _ret
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("ret")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_ret")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 408 | char *p;                                                               
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | switch(Machine_model)                                                  
; 411 |         case SC_MACHINE:                                               
; 412 |                 p = "  SC  ";                                          
; 413 |                 break;                                                 
; 414 |         case SK_MACHINE:                                               
; 415 |                 p = "  SK  ";                                          
; 416 |                 break;                                                 
; 417 |         case BK_MACHINE:                                               
; 418 |                 p = "  BK  ";                                          
; 419 |                 break;                                                 
; 420 |         case PK2_MACHINE:                                              
; 421 |                 p = "  PK2 ";                                          
; 422 |                 break;                                                 
; 423 |         case BKM_MACHINE:                                              
; 424 |                 p = "  BKM ";                                          
; 425 |                 break;                                                 
; 426 |         case TK_MACHINE:                                               
; 427 |                 p = "  TK  ";                                          
; 428 |                 break;                                                 
; 429 |         case GLK_MACHINE:                                              
;----------------------------------------------------------------------
        CMPB      AL,#33                ; [CPU_] |409| 
        B         $C$L45,GT             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#33                ; [CPU_] |409| 
        B         $C$L53,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#11                ; [CPU_] |409| 
        B         $C$L56,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#12                ; [CPU_] |409| 
        B         $C$L55,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#13                ; [CPU_] |409| 
        B         $C$L46,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#22                ; [CPU_] |409| 
        B         $C$L54,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        B         $C$L49,UNC            ; [CPU_] |409| 
        ; branch occurs ; [] |409| 
$C$L45:    
        CMPB      AL,#34                ; [CPU_] |409| 
        B         $C$L52,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#36                ; [CPU_] |409| 
        B         $C$L51,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        CMPB      AL,#38                ; [CPU_] |409| 
        B         $C$L50,EQ             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
        B         $C$L49,UNC            ; [CPU_] |409| 
        ; branch occurs ; [] |409| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 430,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 430 | {       int ret = GetGLKMachineModel();                                
; 431 |         if(ret == 3)            p = " GLSC ";                          
;----------------------------------------------------------------------
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_GetGLKMachineModel")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_GetGLKMachineModel  ; [CPU_] |430| 
        ; call occurs [#_GetGLKMachineModel] ; [] |430| 
        CMPB      AL,#3                 ; [CPU_] |430| 
        B         $C$L48,EQ             ; [CPU_] |430| 
        ; branchcc occurs ; [] |430| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 432,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 432 | else if(ret == 2)       p = " GLSA ";                                  
; 433 | else                            p = " GLK  ";                          
; 435 | break;                                                                 
; 436 | case SC_TMACHINE:                                                      
; 437 | p = " SCT  ";                                                          
; 438 | break;                                                                 
; 439 | //      case EK_MACHINE:                                               
; 440 | //              p = " EK  ";                                           
; 441 | //              break;                                                 
; 442 | //              case MANUALMODEL_MACHINE:                              
; 443 | //                      p = SpecialPara.MachineName;                   
; 444 | //                      break;                                         
; 445 | default:                                                               
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |432| 
        B         $C$L47,NEQ            ; [CPU_] |432| 
        ; branchcc occurs ; [] |432| 
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |432| 
        B         $C$L57,UNC            ; [CPU_] |432| 
        ; branch occurs ; [] |432| 
$C$L47:    
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |432| 
        B         $C$L57,UNC            ; [CPU_] |432| 
        ; branch occurs ; [] |432| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 431,column 18,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL6         ; [CPU_U] |431| 
        B         $C$L57,UNC            ; [CPU_] |431| 
        ; branch occurs ; [] |431| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 446,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 446 | p = "UNKNOW";                                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL7         ; [CPU_U] |446| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 447,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L57,UNC            ; [CPU_] |447| 
        ; branch occurs ; [] |447| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 421,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL8         ; [CPU_U] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 422,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |422| 
        ; branch occurs ; [] |422| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 424,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |424| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 425,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |425| 
        ; branch occurs ; [] |425| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 427,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |427| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 428,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |428| 
        ; branch occurs ; [] |428| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 418,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL11        ; [CPU_U] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 419,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |419| 
        ; branch occurs ; [] |419| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 415,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL12        ; [CPU_U] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 416,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |416| 
        ; branch occurs ; [] |416| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 437,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |437| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 438,column 4,is_stmt,isa 0
        B         $C$L57,UNC            ; [CPU_] |438| 
        ; branch occurs ; [] |438| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 412,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL14        ; [CPU_U] |412| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 449,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | return p;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 450,column 1,is_stmt,isa 0
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$173, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$173, DW_AT_TI_end_line(0x1c2)
	.dwattr $C$DW$173, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$173

	.sect	".text"
	.clink
	.global	_GetMachineStatus_str

$C$DW$179	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$179, DW_AT_name("GetMachineStatus_str")
	.dwattr $C$DW$179, DW_AT_low_pc(_GetMachineStatus_str)
	.dwattr $C$DW$179, DW_AT_high_pc(0x00)
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_GetMachineStatus_str")
	.dwattr $C$DW$179, DW_AT_external
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$179, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$179, DW_AT_TI_begin_line(0x1ca)
	.dwattr $C$DW$179, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$179, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 459,column 1,is_stmt,address _GetMachineStatus_str,isa 0

	.dwfde $C$DW$CIE, _GetMachineStatus_str
$C$DW$180	.dwtag  DW_TAG_variable
	.dwattr $C$DW$180, DW_AT_name("str")
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_str$2")
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$242)
	.dwattr $C$DW$180, DW_AT_location[DW_OP_addr _str$2]

$C$DW$181	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$181, DW_AT_name("status")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_status")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 458 | const char * GetMachineStatus_str(int status)                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetMachineStatus_str         FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetMachineStatus_str:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR6   assigned to _status
$C$DW$182	.dwtag  DW_TAG_variable
	.dwattr $C$DW$182, DW_AT_name("status")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_status")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _p
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("p")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 460 | const char *p;                                                         
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |459| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 461,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | switch(status)                                                         
; 463 |         case DSPPOWERUP                 :                              
; 464 |                 p = "Power Up\0";                                      
; 465 |                 break;                                                 
; 466 |         case STARTFPGA                  :                              
; 467 |                 p = "Start FPGA\0";                                    
; 468 |                 break;                                                 
; 469 |         case INIEEPROM                  :                              
; 470 |                 p = InieepromStr;       //"Initialize EEPROM\0";       
; 471 |                 break;                                                 
; 472 |         case INIXRAM                    :                              
; 473 |                 p = IniramStr;  //"Initialize XRAM\0";                 
; 474 |                 break;                                                 
; 475 |         case INISYSPARA                 :                              
; 476 |                 p = IniSysStr;  //"Initialize system Parameters\0";    
; 477 |                 break;                                                 
; 478 |         case DSPFINDHOME                :                              
; 479 |                 p = "Find Home\0";                                     
; 480 |                 break;                                                 
; 481 |         case DSPIDLE                    :                              
; 482 |                 p = "DSP IDLE";                                        
; 483 |                 break;                                                 
; 484 |         //case DSPPAUSE                 :                              
; 485 |         //      p = "DSP PAUSE";                                       
; 486 |         //      break;                                                 
; 487 |         case DSPALARM                   :                              
; 488 |                 p = "DSP ALARM";                                       
; 489 |                 break;                                                 
; 490 |         case DSPCUTTING                 :                              
; 491 |                 p = "CUTTING";                                         
; 492 |                 break;                                                 
; 493 |         case DSPMANUALMOVE              :                              
; 494 |                 p = "MANUAL MOVE";                                     
; 495 |                 break;                                                 
; 496 |         case DSPTRANSMATERIAL   :                                      
; 497 |                 p = "Trans material";                                  
; 498 |                 break;                                                 
; 499 |         case DSPPREVIEW                 :                              
; 500 |                 p = "Preview";                                         
; 501 |                 break;                                                 
; 502 |         case AUTOSWEEPBLADE:    // 自动换刀                        
; 503 |                 p = "Auto sweep blade";                                
; 504 |                 break;                                                 
; 505 |         case DSPOTHERMOVE:                                             
; 506 |                 p = "Other move";                                      
; 507 |         case AUTOADJUSTHIGH:                                           
; 508 |                 p= "Auto adjust deep";                                 
; 509 |         default:                                                       
; 511 |                 static char str[7];                                    
; 512 |                 //GetByteStr_Dec(str,status); //取8bit字符          
;----------------------------------------------------------------------
        CMPB      AL,#8                 ; [CPU_] |461| 
        B         $C$L71,EQ             ; [CPU_] |461| 
        ; branchcc occurs ; [] |461| 
        MOV       AH,AL                 ; [CPU_] |461| 
        ADDB      AH,#-16               ; [CPU_] |461| 
        CMPB      AH,#12                ; [CPU_] |461| 
        B         $C$L58,HI             ; [CPU_] |461| 
        ; branchcc occurs ; [] |461| 
        ADDB      AL,#-16               ; [CPU_] |461| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR7,#$C$SW1          ; [CPU_U] |461| 
        MOV       ACC,AL << #1          ; [CPU_] |461| 
        MOV       ACC,AL                ; [CPU_] |461| 
        ADDL      XAR7,ACC              ; [CPU_] |461| 
        MOVL      XAR7,*XAR7            ; [CPU_] |461| 
        LB        *XAR7                 ; [CPU_] |461| 
        ; branch occurs ; [] |461| 
	.sect	".switch:_GetMachineStatus_str"
	.clink
$C$SW1:	.long	$C$L70	; 16
	.long	$C$L69	; 17
	.long	$C$L68	; 18
	.long	$C$L67	; 19
	.long	$C$L66	; 20
	.long	$C$L65	; 21
	.long	$C$L64	; 22
	.long	$C$L58	; 0
	.long	$C$L63	; 24
	.long	$C$L62	; 25
	.long	$C$L61	; 26
	.long	$C$L60	; 27
	.long	$C$L59	; 28
	.sect	".text"
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 513,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | sprintf(str,"%-5hd",status);                                           
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL15        ; [CPU_U] |513| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |513| 
        MOV       *-SP[3],AR6           ; [CPU_] |513| 
        MOVL      XAR4,#_str$2          ; [CPU_U] |513| 
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_sprintf")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |513| 
        ; call occurs [#_sprintf] ; [] |513| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 514,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | p = str;                                                               
; 516 | //      p = "UNKNOW";                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#_str$2          ; [CPU_U] |514| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 517,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 517 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L72,UNC            ; [CPU_] |517| 
        ; branch occurs ; [] |517| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 500,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL16        ; [CPU_U] |500| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 501,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |501| 
        ; branch occurs ; [] |501| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 497,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL17        ; [CPU_U] |497| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 498,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |498| 
        ; branch occurs ; [] |498| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 494,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL18        ; [CPU_U] |494| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 495,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |495| 
        ; branch occurs ; [] |495| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 491,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL19        ; [CPU_U] |491| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 492,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |492| 
        ; branch occurs ; [] |492| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 488,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL20        ; [CPU_U] |488| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 489,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |489| 
        ; branch occurs ; [] |489| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 482,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL21        ; [CPU_U] |482| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 483,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |483| 
        ; branch occurs ; [] |483| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 479,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL22        ; [CPU_U] |479| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 480,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |480| 
        ; branch occurs ; [] |480| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 476,column 4,is_stmt,isa 0
        MOVL      XAR4,#_IniSysStr      ; [CPU_U] |476| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 477,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |477| 
        ; branch occurs ; [] |477| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 473,column 4,is_stmt,isa 0
        MOVL      XAR4,#_IniramStr      ; [CPU_U] |473| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 474,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |474| 
        ; branch occurs ; [] |474| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 470,column 4,is_stmt,isa 0
        MOVL      XAR4,#_InieepromStr   ; [CPU_U] |470| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 471,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |471| 
        ; branch occurs ; [] |471| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 467,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL23        ; [CPU_U] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 468,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |468| 
        ; branch occurs ; [] |468| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 464,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL24        ; [CPU_U] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 465,column 4,is_stmt,isa 0
        B         $C$L72,UNC            ; [CPU_] |465| 
        ; branch occurs ; [] |465| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 503,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL25        ; [CPU_U] |503| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 519,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | return p;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 520,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$179, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$179, DW_AT_TI_end_line(0x208)
	.dwattr $C$DW$179, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$179

	.sect	".text"
	.clink
	.global	_GetManualMachineNameLength

$C$DW$186	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$186, DW_AT_name("GetManualMachineNameLength")
	.dwattr $C$DW$186, DW_AT_low_pc(_GetManualMachineNameLength)
	.dwattr $C$DW$186, DW_AT_high_pc(0x00)
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_GetManualMachineNameLength")
	.dwattr $C$DW$186, DW_AT_external
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$186, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$186, DW_AT_TI_begin_line(0x20b)
	.dwattr $C$DW$186, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$186, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 524,column 1,is_stmt,address _GetManualMachineNameLength,isa 0

	.dwfde $C$DW$CIE, _GetManualMachineNameLength
;----------------------------------------------------------------------
; 523 | int GetManualMachineNameLength(void)                                   
; 525 | int i;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetManualMachineNameLength   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetManualMachineNameLength:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _i
$C$DW$187	.dwtag  DW_TAG_variable
	.dwattr $C$DW$187, DW_AT_name("i")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$187, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 526,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 526 | for(i=0;i<17;i++)                                                      
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |526| 
        MOV       AL,AR4                ; [CPU_] |526| 
        CMPB      AL,#17                ; [CPU_] |526| 
        B         $C$L74,GEQ            ; [CPU_] |526| 
        ; branchcc occurs ; [] |526| 
        SETC      SXM                   ; [CPU_] 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 528,column 39,is_stmt,isa 0
;----------------------------------------------------------------------
; 528 | if(SpecialPara.MachineName[i] == 0) break;                             
;----------------------------------------------------------------------
        MOVL      XAR5,#_SpecialPara+29 ; [CPU_U] |528| 
        MOVL      ACC,XAR5              ; [CPU_] |528| 
        ADD       ACC,AR4               ; [CPU_] |528| 
        MOVL      XAR5,ACC              ; [CPU_] |528| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |528| 
        B         $C$L74,EQ             ; [CPU_] |528| 
        ; branchcc occurs ; [] |528| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 526,column 15,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |526| 
        MOV       AL,AR4                ; [CPU_] |526| 
        CMPB      AL,#17                ; [CPU_] |526| 
        B         $C$L73,LT             ; [CPU_] |526| 
        ; branchcc occurs ; [] |526| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 530,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR4                ; [CPU_] |530| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 531,column 1,is_stmt,isa 0
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$186, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$186, DW_AT_TI_end_line(0x213)
	.dwattr $C$DW$186, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$186

	.sect	".text"
	.clink
	.global	_InsertScibBufStr

$C$DW$189	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$189, DW_AT_name("InsertScibBufStr")
	.dwattr $C$DW$189, DW_AT_low_pc(_InsertScibBufStr)
	.dwattr $C$DW$189, DW_AT_high_pc(0x00)
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_InsertScibBufStr")
	.dwattr $C$DW$189, DW_AT_external
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$189, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$189, DW_AT_TI_begin_line(0x215)
	.dwattr $C$DW$189, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$189, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 534,column 1,is_stmt,address _InsertScibBufStr,isa 0

	.dwfde $C$DW$CIE, _InsertScibBufStr
$C$DW$190	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$190, DW_AT_name("pSource")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$190, DW_AT_location[DW_OP_reg12]

$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_name("pTargetStr")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_pTargetStr")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_reg14]

$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_name("pStartAddress")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_pStartAddress")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_breg20 -8]

$C$DW$193	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$193, DW_AT_name("len")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 533 | int InsertScibBufStr(char *pSource,char * pTargetStr,char *pStartAddres
;     | s,unsigned int len) // 向 SCIB buf 送数                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertScibBufStr             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_InsertScibBufStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR5   assigned to _pSource
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("pSource")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg14]

;* AR4   assigned to _pTargetStr
$C$DW$195	.dwtag  DW_TAG_variable
	.dwattr $C$DW$195, DW_AT_name("pTargetStr")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_pTargetStr")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg12]

;* AR6   assigned to _pStartAddress
$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("pStartAddress")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_pStartAddress")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_reg16]

;* AR2   assigned to _len
$C$DW$197	.dwtag  DW_TAG_variable
	.dwattr $C$DW$197, DW_AT_name("len")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _llen
$C$DW$198	.dwtag  DW_TAG_variable
	.dwattr $C$DW$198, DW_AT_name("llen")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_llen")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _Len
$C$DW$199	.dwtag  DW_TAG_variable
	.dwattr $C$DW$199, DW_AT_name("Len")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_Len")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 535 | //int i=0;                                                             
; 536 | int llen = 0;                                                          
;----------------------------------------------------------------------
        MOVL      XAR7,XAR4             ; [CPU_] |534| 
        MOVL      XAR6,*-SP[8]          ; [CPU_] |534| 
        MOVL      XAR4,XAR5             ; [CPU_] |534| 
        MOVZ      AR2,AL                ; [CPU_] |534| 
        MOVL      XAR5,XAR7             ; [CPU_] |534| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 537,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 537 | int Len = pTargetStr - pStartAddress;  //                              
;----------------------------------------------------------------------
        MOV       AH,AR6                ; [CPU_] |537| 
        MOV       AL,AR4                ; [CPU_] |537| 
        SUB       AL,AH                 ; [CPU_] |537| 
        B         $C$L75,GEQ            ; [CPU_] |537| 
        ; branchcc occurs ; [] |537| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 538,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 538 | if(Len < 0) Len = 0;  // 已有长度                                  
; 539 | //剩余长度                                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |538| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 540,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 540 | llen = SCIBTXMAINBUFSIZE - Len;                                        
;----------------------------------------------------------------------
        MOVB      XAR1,#180             ; [CPU_] |540| 
        SUB       AR1,AL                ; [CPU_] |540| 
        MOV       AL,AR1                ; [CPU_] |540| 
        B         $C$L76,GT             ; [CPU_] |540| 
        ; branchcc occurs ; [] |540| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 541,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | if(llen <= 0) return 0; // 返回 0                                    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |541| 
        B         $C$L78,UNC            ; [CPU_] |541| 
        ; branch occurs ; [] |541| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 542,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | if(llen > len)  // 够空间                                           
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMP       AL,AR1                ; [CPU_] |542| 
        B         $C$L77,HIS            ; [CPU_] |542| 
        ; branchcc occurs ; [] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 544,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | memcpy(pTargetStr,pSource,len); //main 拷贝                          
;----------------------------------------------------------------------
        MOVU      ACC,AR2               ; [CPU_] |544| 
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_memcpy")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |544| 
        ; call occurs [#_memcpy] ; [] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 545,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | return len;                                                            
; 547 | else  // 不够空间                                                  
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        B         $C$L78,UNC            ; [CPU_] |545| 
        ; branch occurs ; [] |545| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 549,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 549 | memcpy(pTargetStr,pSource,llen);// main // 拷贝                      
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |549| 
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_memcpy")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |549| 
        ; call occurs [#_memcpy] ; [] |549| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 550,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 550 | return llen;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 552,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$189, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$189, DW_AT_TI_end_line(0x228)
	.dwattr $C$DW$189, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$189

	.sect	".text"
	.clink
	.global	_ShowMachineMessageToScib

$C$DW$203	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$203, DW_AT_name("ShowMachineMessageToScib")
	.dwattr $C$DW$203, DW_AT_low_pc(_ShowMachineMessageToScib)
	.dwattr $C$DW$203, DW_AT_high_pc(0x00)
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_ShowMachineMessageToScib")
	.dwattr $C$DW$203, DW_AT_external
	.dwattr $C$DW$203, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$203, DW_AT_TI_begin_line(0x22a)
	.dwattr $C$DW$203, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$203, DW_AT_TI_max_frame_size(-204)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 555,column 1,is_stmt,address _ShowMachineMessageToScib,isa 0

	.dwfde $C$DW$CIE, _ShowMachineMessageToScib
;----------------------------------------------------------------------
; 554 | void ShowMachineMessageToScib()                                        
; 557 | char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200                          
; 558 | char *temp_table,*pStr,*pStr1;                                         
; 562 | pStr = temp_SCIB;       //OSMemGet(pMem150,&os_err);                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowMachineMessageToScib     FR SIZE: 202           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            8 Parameter, 190 Auto,  4 SOE     *
;***************************************************************

_ShowMachineMessageToScib:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR3            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 11, 4
	.dwcfi	cfa_offset, -6
        ADD       SP,#198               ; [CPU_] 
	.dwcfi	cfa_offset, -204
;* AR4   assigned to _temp_table
$C$DW$204	.dwtag  DW_TAG_variable
	.dwattr $C$DW$204, DW_AT_name("temp_table")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_temp_table")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg12]

;* AR1   assigned to _pStr
$C$DW$205	.dwtag  DW_TAG_variable
	.dwattr $C$DW$205, DW_AT_name("pStr")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _pStr1
$C$DW$206	.dwtag  DW_TAG_variable
	.dwattr $C$DW$206, DW_AT_name("pStr1")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_pStr1")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_reg10]

$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("temp_SCIB")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_temp_SCIB")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$245)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_breg20 -198]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 563,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 563 | pStr1 = pStr;   // 保存                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |563| 
        ADD       AR4,#-198             ; [CPU_] |563| 
        MOVZ      AR1,AR4               ; [CPU_] |563| 
        MOVL      XAR3,XAR1             ; [CPU_] |563| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 564,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 564 | pStr++ ;        // 跳过长度                                        
;----------------------------------------------------------------------
        ADDB      XAR1,#1               ; [CPU_] |564| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 565,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 565 | *pStr++ = 150;  //  正确                                             
; 569 | // 机器名称                                                        
;----------------------------------------------------------------------
        MOVB      *XAR1++,#150,UNC      ; [CPU_] |565| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 570,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | temp_table = GetMachineModel_str(SpecialPara.Machine_model);           
; 571 | //---机器名称 ---- 机器长度 --- 机器宽度 -----             
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |570| 
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_GetMachineModel_str")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_GetMachineModel_str ; [CPU_] |570| 
        ; call occurs [#_GetMachineModel_str] ; [] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 572,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | pStr += sprintf(pStr,"Machine:%s,Longth:%-2.1f,Width:%-2.1f\n",temp_tab
;     | le,SpecialPara.MachineMaxLongth,SpecialPara.MachineMaxWidth);          
; 573 | //---机头型号 --------                                             
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara+6    ; [CPU_U] 
        MOVL      XAR5,#$C$FSL26        ; [CPU_U] |572| 
        MOVL      XAR6,@_SpecialPara+6  ; [CPU_] |572| 
        MOVL      ACC,@_SpecialPara+4   ; [CPU_] |572| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |572| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |572| 
        MOVL      XAR4,XAR1             ; [CPU_] |572| 
        MOVL      *-SP[6],XAR6          ; [CPU_] |572| 
        MOVL      *-SP[8],ACC           ; [CPU_] |572| 
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_sprintf")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |572| 
        ; call occurs [#_sprintf] ; [] |572| 
        MOVZ      AR6,AL                ; [CPU_] |572| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |572| 
        ADD       ACC,AR6               ; [CPU_] |572| 
        MOVL      XAR1,ACC              ; [CPU_] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | pStr += sprintf(pStr,"Head:%hu\n",SpecialPara.Head_model);             
; 575 | //---机器控制字,机器控制字1,机器控制字2 --              
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara+1    ; [CPU_U] 
        MOVL      XAR4,#$C$FSL27        ; [CPU_U] |574| 
        MOV       AL,@_SpecialPara+1    ; [CPU_] |574| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |574| 
        MOV       *-SP[3],AL            ; [CPU_] |574| 
        MOVL      XAR4,XAR1             ; [CPU_] |574| 
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_sprintf")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |574| 
        ; call occurs [#_sprintf] ; [] |574| 
        MOVZ      AR6,AL                ; [CPU_] |574| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |574| 
        ADD       ACC,AR6               ; [CPU_] |574| 
        MOVL      XAR1,ACC              ; [CPU_] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 576,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | pStr += sprintf(pStr,"FunCtrl:0x%hX,0x%hX,0x%hX\n",SpecialPara.FunContr
;     | olWord,SpecialPara.FunControlWord1,SpecialPara.FunControlWord2);       
; 577 | // DSP 机器版, Fpga  版本号                                      
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara+8    ; [CPU_U] 
        MOVL      XAR4,#$C$FSL28        ; [CPU_U] |576| 
        MOVZ      AR6,@_SpecialPara+8   ; [CPU_] |576| 
        MOV       AH,@_SpecialPara+9    ; [CPU_] |576| 
        MOV       AL,@_SpecialPara+10   ; [CPU_] |576| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |576| 
        MOV       *-SP[3],AR6           ; [CPU_] |576| 
        MOVL      XAR4,XAR1             ; [CPU_] |576| 
        MOV       *-SP[4],AH            ; [CPU_] |576| 
        MOV       *-SP[5],AL            ; [CPU_] |576| 
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_name("_sprintf")
	.dwattr $C$DW$211, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |576| 
        ; call occurs [#_sprintf] ; [] |576| 
        MOVZ      AR6,AL                ; [CPU_] |576| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |576| 
        ADD       ACC,AR6               ; [CPU_] |576| 
        MOVL      XAR1,ACC              ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 578,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | pStr += sprintf(pStr,"DSPver:%s,   FPGA:%hu\n",VersionNum,FpgaDataBlock
;     | .Version); // 序号, 版本号                                        
; 579 | //------ 输出 -------------------                                    
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+19 ; [CPU_U] 
        MOVL      XAR5,#$C$FSL29        ; [CPU_U] |578| 
        MOVL      XAR4,#_VersionNum     ; [CPU_U] |578| 
        MOV       AL,@_FpgaDataBlock+19 ; [CPU_] |578| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |578| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |578| 
        MOV       *-SP[5],AL            ; [CPU_] |578| 
        MOVL      XAR4,XAR1             ; [CPU_] |578| 
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_sprintf")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |578| 
        ; call occurs [#_sprintf] ; [] |578| 
        MOVZ      AR6,AL                ; [CPU_] |578| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |578| 
        ADD       ACC,AR6               ; [CPU_] |578| 
        MOVL      XAR1,ACC              ; [CPU_] |578| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 580,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | *pStr = '\0'; *pStr1 = pStr - pStr1-2;  // 尾与长度                
;----------------------------------------------------------------------
        MOV       *+XAR1[0],#0          ; [CPU_] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 580,column 16,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] |580| 
        SUB       AL,AR3                ; [CPU_] |580| 
        ADDB      AL,#-2                ; [CPU_] |580| 
        MOV       *+XAR3[0],AL          ; [CPU_] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 581,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 581 | WritePortSCIB(pStr1+2,*pStr1); // 显示                               
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |581| 
        MOV       AL,*+XAR3[0]          ; [CPU_] |581| 
        ADDB      XAR4,#2               ; [CPU_] |581| 
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$213, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |581| 
        ; call occurs [#_WritePortSCIB] ; [] |581| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 583,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 583 | pStr = pStr1+2; // 下一段                                           
; 584 | //------扩展 机器控制字 扩展 机器控制字1 扩展 机器控
;     | 制字2,结束符 ---------                                            
;----------------------------------------------------------------------
        MOVL      XAR1,XAR3             ; [CPU_] |583| 
        ADDB      XAR1,#2               ; [CPU_] |583| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 585,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 585 | pStr += sprintf(pStr,"Fun1~3:0x%hX,0x%hX,0x%hX\n",SpecialPara.funcword1
;     | ,SpecialPara.funcword2,SpecialPara.funcword3);                         
; 586 | //-- 机器人工命名 , 机器 序号 ----                           
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara+46   ; [CPU_U] 
        MOVL      XAR4,#$C$FSL30        ; [CPU_U] |585| 
        MOVZ      AR6,@_SpecialPara+46  ; [CPU_] |585| 
        MOV       AH,@_SpecialPara+47   ; [CPU_] |585| 
        MOV       AL,@_SpecialPara+48   ; [CPU_] |585| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |585| 
        MOV       *-SP[3],AR6           ; [CPU_] |585| 
        MOVL      XAR4,XAR1             ; [CPU_] |585| 
        MOV       *-SP[4],AH            ; [CPU_] |585| 
        MOV       *-SP[5],AL            ; [CPU_] |585| 
$C$DW$214	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$214, DW_AT_low_pc(0x00)
	.dwattr $C$DW$214, DW_AT_name("_sprintf")
	.dwattr $C$DW$214, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |585| 
        ; call occurs [#_sprintf] ; [] |585| 
        MOVZ      AR6,AL                ; [CPU_] |585| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |585| 
        ADD       ACC,AR6               ; [CPU_] |585| 
        MOVL      XAR1,ACC              ; [CPU_] |585| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 587,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | SpecialPara.MachineName[16] = 0;        //  人 命 名 尾            
;----------------------------------------------------------------------
        MOVB      XAR0,#16              ; [CPU_] |587| 
        MOVL      XAR4,#_SpecialPara+29 ; [CPU_U] |587| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |587| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 588,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 588 | SpecialPara.version[14] = '\0'; // 序号 尾                          
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |588| 
        MOVL      XAR4,#_SpecialPara+14 ; [CPU_U] |588| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |588| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | pStr += sprintf(pStr,"Named:%s,serial=%s,\n",SpecialPara.MachineName,Sp
;     | ecialPara.version);                                                    
; 591 | //------ 输出 -------------------                                    
;----------------------------------------------------------------------
        MOVL      XAR5,#_SpecialPara+29 ; [CPU_U] |589| 
        MOVL      XAR6,#$C$FSL31        ; [CPU_U] |589| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |589| 
        MOVL      *-SP[4],XAR5          ; [CPU_] |589| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |589| 
        MOVL      XAR4,XAR1             ; [CPU_] |589| 
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_sprintf")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |589| 
        ; call occurs [#_sprintf] ; [] |589| 
        MOVZ      AR6,AL                ; [CPU_] |589| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |589| 
        ADD       ACC,AR6               ; [CPU_] |589| 
        MOVL      XAR1,ACC              ; [CPU_] |589| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 592,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 592 | *pStr = '\0'; *pStr1 = pStr - pStr1-2;  // 尾与长度                
;----------------------------------------------------------------------
        MOV       *+XAR1[0],#0          ; [CPU_] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 592,column 16,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] |592| 
        SUB       AL,AR3                ; [CPU_] |592| 
        ADDB      AL,#-2                ; [CPU_] |592| 
        MOV       *+XAR3[0],AL          ; [CPU_] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 593,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | WritePortSCIB(pStr1+2,*pStr1); // 显示                               
;----------------------------------------------------------------------
        MOV       AL,*+XAR3[0]          ; [CPU_] |593| 
        ADDB      XAR3,#2               ; [CPU_] |593| 
        MOVL      XAR4,XAR3             ; [CPU_] |593| 
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$216, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |593| 
        ; call occurs [#_WritePortSCIB] ; [] |593| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 595,column 1,is_stmt,isa 0
        ADD       SP,#-198              ; [CPU_] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 11
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$217	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$217, DW_AT_low_pc(0x00)
	.dwattr $C$DW$217, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$203, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$203, DW_AT_TI_end_line(0x253)
	.dwattr $C$DW$203, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$203

	.sect	".text"
	.clink
	.global	_display_scib

$C$DW$218	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$218, DW_AT_name("display_scib")
	.dwattr $C$DW$218, DW_AT_low_pc(_display_scib)
	.dwattr $C$DW$218, DW_AT_high_pc(0x00)
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_display_scib")
	.dwattr $C$DW$218, DW_AT_external
	.dwattr $C$DW$218, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$218, DW_AT_TI_begin_line(0x258)
	.dwattr $C$DW$218, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$218, DW_AT_TI_max_frame_size(-220)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 601,column 1,is_stmt,address _display_scib,isa 0

	.dwfde $C$DW$CIE, _display_scib
;----------------------------------------------------------------------
; 600 | void display_scib()                                                    
; 603 | CPU_SR_ALLOC();                                                        
; 604 | char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200                          
; 605 | char *temp_table,*pStr;                                                
; 606 | char tmpstr[15];                                                       
; 608 | int i,j;                                                               
; 609 | int len,bSet ;                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _display_scib                 FR SIZE: 218           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 209 Auto,  6 SOE     *
;***************************************************************

_display_scib:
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
        MOVZ      AR2,SP                ; [CPU_] 
        SUBB      FP,#8                 ; [CPU_U] 
        ADD       SP,#212               ; [CPU_] 
	.dwcfi	cfa_offset, -220
;* AR3   assigned to _temp_table
$C$DW$219	.dwtag  DW_TAG_variable
	.dwattr $C$DW$219, DW_AT_name("temp_table")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_temp_table")
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$219, DW_AT_location[DW_OP_reg10]

$C$DW$220	.dwtag  DW_TAG_variable
	.dwattr $C$DW$220, DW_AT_name("pStr")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$220, DW_AT_location[DW_OP_breg20 -212]

;* AR1   assigned to _i
$C$DW$221	.dwtag  DW_TAG_variable
	.dwattr $C$DW$221, DW_AT_name("i")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$221, DW_AT_location[DW_OP_reg6]

$C$DW$222	.dwtag  DW_TAG_variable
	.dwattr $C$DW$222, DW_AT_name("bSet")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_bSet")
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$222, DW_AT_location[DW_OP_breg20 -209]

;* AL    assigned to _cc
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("cc")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_reg0]

;* AL    assigned to _pageno
$C$DW$224	.dwtag  DW_TAG_variable
	.dwattr $C$DW$224, DW_AT_name("pageno")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_pageno")
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$224, DW_AT_location[DW_OP_reg0]

$C$DW$225	.dwtag  DW_TAG_variable
	.dwattr $C$DW$225, DW_AT_name("len")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$225, DW_AT_location[DW_OP_breg20 -209]

$C$DW$226	.dwtag  DW_TAG_variable
	.dwattr $C$DW$226, DW_AT_name("temp_SCIB")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_temp_SCIB")
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$245)
	.dwattr $C$DW$226, DW_AT_location[DW_OP_breg20 -193]

$C$DW$227	.dwtag  DW_TAG_variable
	.dwattr $C$DW$227, DW_AT_name("tmpstr")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_tmpstr")
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$227, DW_AT_location[DW_OP_breg20 -208]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 611,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | bSet = bModeSet;                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_bModeSet         ; [CPU_U] 
        MOV       AL,@_bModeSet         ; [CPU_] |611| 
        MOVL      XAR0,#11              ; [CPU_] |611| 
        MOV       *+FP[AR0],AL          ; [CPU_] |611| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 612,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 612 | if(!bShowInfo) return;  //不需显示则返回                        
;----------------------------------------------------------------------
        MOVW      DP,#_bShowInfo        ; [CPU_U] 
        MOV       AL,@_bShowInfo        ; [CPU_] |612| 
        B         $C$L91,EQ             ; [CPU_] |612| 
        ; branchcc occurs ; [] |612| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 613,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 613 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |613| 
        ; call occurs [#_CPU_SR_Save] ; [] |613| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 614,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 614 | bShowInfo = 0;                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_bShowInfo        ; [CPU_U] 
        MOV       @_bShowInfo,#0        ; [CPU_] |614| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 615,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 615 | bModeSet = 0;                                                          
;----------------------------------------------------------------------
        MOVW      DP,#_bModeSet         ; [CPU_U] 
        MOV       @_bModeSet,#0         ; [CPU_] |615| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 616,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |616| 
        ; call occurs [#_CPU_SR_Restore] ; [] |616| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 617,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 617 | pStr = temp_SCIB;                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |617| 
        ADD       AR4,#-193             ; [CPU_] |617| 
        MOVL      XAR0,#8               ; [CPU_] |617| 
        MOVU      ACC,AR4               ; [CPU_] |617| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |617| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 618,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 618 | if(bCls)                                                               
; 620 |         DisableInterrupt;                                              
; 621 |         bCls = 0;                                                      
; 622 |         EnableInterrupt;                                               
; 623 |         CLS();                                                         
; 625 | else                                                                   
; 627 |         temp_table = "T_SUCCEED! "; //"传送成功!"; //对中        
;----------------------------------------------------------------------
        MOVW      DP,#_bCls             ; [CPU_U] 
        MOV       AL,@_bCls             ; [CPU_] |618| 
        B         $C$L90,NEQ            ; [CPU_] |618| 
        ; branchcc occurs ; [] |618| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 628,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_
;     | table 的字符, 有边界检测                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |628| 
        ADD       AR4,#-193             ; [CPU_] |628| 
        MOVL      XAR3,#$C$FSL32        ; [CPU_U] |628| 
        MOVL      XAR0,#8               ; [CPU_] |628| 
        MOVU      ACC,AR4               ; [CPU_] |628| 
        MOVL      *-SP[2],ACC           ; [CPU_] |628| 
        MOVL      XAR4,XAR3             ; [CPU_] |628| 
        MOVB      AL,#10                ; [CPU_] |628| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |628| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |628| 
        ; call occurs [#_InsertScibBufStr] ; [] |628| 
        MOVL      XAR0,#8               ; [CPU_] |628| 
        MOVZ      AR6,AL                ; [CPU_] |628| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |628| 
        MOVL      XAR0,#8               ; [CPU_] |628| 
        ADD       ACC,AR6               ; [CPU_] |628| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |628| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 629,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 630,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | tmpstr[i++] = 0x0d;  // 回车                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |630| 
        ADD       AR4,#-208             ; [CPU_] |630| 
        MOVB      AL,#1                 ; [CPU_] |630| 
        ADD       AL,AR1                ; [CPU_] |630| 
        MOVZ      AR6,AL                ; [CPU_] |630| 
        MOVU      ACC,AR4               ; [CPU_] |630| 
        ADD       ACC,AR1               ; [CPU_] |630| 
        MOVL      XAR4,ACC              ; [CPU_] |630| 
        MOVZ      AR1,AR6               ; [CPU_] |630| 
        MOVB      *+XAR4[0],#13,UNC     ; [CPU_] |630| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 631,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | tmpstr[i++] = 0x0a;                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |631| 
        ADD       AR4,#-208             ; [CPU_] |631| 
        MOVB      AL,#1                 ; [CPU_] |631| 
        ADD       AL,AR1                ; [CPU_] |631| 
        MOVZ      AR6,AL                ; [CPU_] |631| 
        MOVU      ACC,AR4               ; [CPU_] |631| 
        ADD       ACC,AR1               ; [CPU_] |631| 
        MOVL      XAR4,ACC              ; [CPU_] |631| 
        MOVZ      AR1,AR6               ; [CPU_] |631| 
        MOVB      *+XAR4[0],#10,UNC     ; [CPU_] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 632,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保 temp_table �
;     | �字符, 有边界检测                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |632| 
        ADD       AR4,#-193             ; [CPU_] |632| 
        MOVU      ACC,AR4               ; [CPU_] |632| 
        MOVZ      AR4,SP                ; [CPU_] |632| 
        ADD       AR4,#-208             ; [CPU_] |632| 
        MOVL      XAR0,#8               ; [CPU_] |632| 
        MOVL      *-SP[2],ACC           ; [CPU_] |632| 
        MOVZ      AR4,AR4               ; [CPU_] |632| 
        MOV       AL,AR1                ; [CPU_] |632| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |632| 
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$231, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |632| 
        ; call occurs [#_InsertScibBufStr] ; [] |632| 
        MOVL      XAR0,#8               ; [CPU_] |632| 
        MOVZ      AR6,AL                ; [CPU_] |632| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |632| 
        MOVL      XAR0,#8               ; [CPU_] |632| 
        ADD       ACC,AR6               ; [CPU_] |632| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 634,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | if(bSet)  //命令设定标志 , 显示重启生效                    
; 636 |         if(bManualNamed)                                               
; 638 |                 temp_table="Name:"; //对中                           
; 639 |                 pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,5);
;     | // 保存 temp_table 的字符, 有边界检测                        
; 641 |                 len = GetManualMachineNameLength();                    
; 642 |                 temp_table = SpecialPara.MachineName;                  
; 643 |                 bManualNamed = 0;                                      
; 644 |                 pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,len)
;     | ; // 保存 temp_table 的字符, 有边界检测                      
; 646 |         temp_table = ",REPWR.";                                        
; 647 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保�
;     | �� temp_table 的字符, 有边界检测                               
; 648 |         i = 0;                                                         
; 649 |         tmpstr[i++] = 0x0d;  // 回车                                 
; 650 |         tmpstr[i++] = 0x0a;                                            
; 651 |         tmpstr[i++] = 0;                                               
; 652 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 te
;     | mp_table 的字符, 有边界检测                                    
; 654 |         WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); // 显示 传�
;     | ��成功!  ",重启生效."                                            
; 655 |         ShowMachineMessageToScib();     //显示  // 机器名称// 机
;     | 器长度// 机器宽度//---机头型号//---机器控制字//--机器
;     | 版本号 // 机器 序号//Fpga  版本号                            
; 656 |         return;                                                        
;----------------------------------------------------------------------
        MOVL      XAR0,#11              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        B         $C$L88,NEQ            ; [CPU_] |634| 
        ; branchcc occurs ; [] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 658,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 658 | else if(bModeRead)      //读                                          
; 660 |         bModeRead = 0;                                                 
; 661 |         ShowMachineMessageToScib();     //显示  // 机器名称// 机
;     | 器长度// 机器宽度//---机头型号//---机器控制字//--机器
;     | 版本号 // 机器 序号//Fpga  版本号                            
; 662 |         return;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_bModeRead        ; [CPU_U] 
        MOV       AL,@_bModeRead        ; [CPU_] |658| 
        B         $C$L87,NEQ            ; [CPU_] |658| 
        ; branchcc occurs ; [] |658| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 664,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 664 | else if(bDspread)       //读dsp 状态                                
; 666 |         int cc;                                                        
; 667 |         bDspread = 0;                                                  
; 668 |         bStackshow = 1; //显示 堆栈//       DisplayTaskStack ();   
; 669 |         temp_table="bManual:"; //                                      
; 670 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,8); // 保�
;     | � temp_table 的字符, 有边界检测                                
; 671 |         // 手动标志                                                
; 672 |         cc = bManual; //手动标志                                   
; 673 |         i = InsertDataToStr(tmpstr,(unsigned int)cc,DECFORMAT); //手�
;     | �标志                                                                
; 674 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 te
;     | mp_table 的字符, 有边界检测                                    
; 676 |         temp_table=", Status:"; //                                     
; 677 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,9); // 保�
;     | � temp_table 的字符, 有边界检测                                
; 678 |         //----------dsp 状态------------                             
; 679 |         temp_table = (char *)GetMachineStatus_str(dspstatus);          
; 680 |         for(i=0;i<30;i++)                                              
; 682 |                 if(temp_table[i] == 0) break;                          
; 683 |                 pStr += InsertScibBufStr(&temp_table[i],pStr,temp_SCIB,
;     | 1); // 保存 temp_table 的字符, 有边界检测                    
; 685 |         //----------精度-----------------                            
; 686 |         temp_table=",Precision="; //精度                             
; 687 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,11); // 保�
;     | �� temp_table 的字符, 有边界检测                               
; 688 |         i = InsertFloatToStr(tmpstr,Precision); //精度               
; 689 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 te
;     | mp_table 的字符, 有边界检测                                    
; 690 |         //--------步长因子---------------                          
; 691 |         temp_table=",Filefactor="; //步长因子                      
; 692 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,12); // 保�
;     | �� temp_table 的字符, 有边界检测                               
; 693 |         i = InsertFloatToStr(tmpstr,Filefactor); //步长因子        
; 694 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 696 |         //--------相对原点-------------                            
; 697 |         temp_table=",Offset_ORG:"; // 相对原点X                    
; 698 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保�
;     | �� temp_table 的字符, 有边界检测                               
; 699 |         i = InsertFloatToStr(tmpstr,OffsetX); //相对原点X          
; 700 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 701 |         pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," �
;     | ��字符, 有边界检测                                              
; 702 |         i = InsertFloatToStr(tmpstr,OffsetY); ////相对原点Y        
; 703 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 704 |         //------- funcword1, funcword2, funcword3---                   
; 705 |         temp_table = ",funcword1,2,3= ";                               
; 706 |         pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,15); // 保�
;     | �� temp_table 的字符, 有边界检测                               
; 707 |         i = InsertDataToStr(tmpstr,SpecialPara.funcword1,HEXFORMAT); //
;     |  HEX 码                                                               
; 708 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 709 |         pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," �
;     | ��字符, 有边界检测                                              
; 710 |         i = InsertDataToStr(tmpstr,SpecialPara.funcword2,HEXFORMAT); //
;     |  HEX 码                                                               
; 711 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 712 |         pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," �
;     | ��字符, 有边界检测                                              
; 713 |         i = InsertDataToStr(tmpstr,SpecialPara.funcword3,HEXFORMAT); //
;     |  HEX 码                                                               
; 714 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存  �
;     | ��字符, 有边界检测                                              
; 715 |         //-----------------------------------                          
; 716 |         i = 0;                                                         
; 717 |         tmpstr[i++] = 0x0d;  // 回车                                 
; 718 |         tmpstr[i++] = 0x0a;                                            
; 719 |         pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 te
;     | mp_table 的字符, 有边界检测                                    
;----------------------------------------------------------------------
        MOVW      DP,#_bDspread         ; [CPU_U] 
        MOV       AL,@_bDspread         ; [CPU_] |664| 
        B         $C$L83,NEQ            ; [CPU_] |664| 
        ; branchcc occurs ; [] |664| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 721,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 721 | else if(bReadErrCode || bReadFirstErrCode)      //read last error 读�
;     | �错码 或 读最近的出错码                                      
; 723 |         int cc,pageno,len;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFirstErrCode ; [CPU_U] 
        MOV       AL,@_bReadFirstErrCode ; [CPU_] |721| 
        MOVW      DP,#_bReadErrCode     ; [CPU_U] 
        OR        AL,@_bReadErrCode     ; [CPU_] |721| 
        B         $C$L86,EQ             ; [CPU_] |721| 
        ; branchcc occurs ; [] |721| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 724,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 724 | bReadErrCode = 0;                                                      
;----------------------------------------------------------------------
        MOV       @_bReadErrCode,#0     ; [CPU_] |724| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 725,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 725 | if(bReadFirstErrCode)   cc = ReadFirstErrCode(); // 需从 头读      
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFirstErrCode ; [CPU_U] 
        MOV       AL,@_bReadFirstErrCode ; [CPU_] |725| 
        B         $C$L79,EQ             ; [CPU_] |725| 
        ; branchcc occurs ; [] |725| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 725,column 28,is_stmt,isa 0
;----------------------------------------------------------------------
; 726 | temp_table="Total Err:"; //                                            
;----------------------------------------------------------------------
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_name("_ReadFirstErrCode")
	.dwattr $C$DW$232, DW_AT_TI_call

        LCR       #_ReadFirstErrCode    ; [CPU_] |725| 
        ; call occurs [#_ReadFirstErrCode] ; [] |725| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 727,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 727 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,10); // 保存 temp_
;     | table 的字符, 有边界检测                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |727| 
        ADD       AR4,#-193             ; [CPU_] |727| 
        MOVL      XAR3,#$C$FSL33        ; [CPU_U] |727| 
        MOVL      XAR0,#8               ; [CPU_] |727| 
        MOVU      ACC,AR4               ; [CPU_] |727| 
        MOVL      *-SP[2],ACC           ; [CPU_] |727| 
        MOVL      XAR4,XAR3             ; [CPU_] |727| 
        MOVB      AL,#10                ; [CPU_] |727| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |727| 
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$233, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |727| 
        ; call occurs [#_InsertScibBufStr] ; [] |727| 
        MOVL      XAR0,#8               ; [CPU_] |727| 
        MOVZ      AR6,AL                ; [CPU_] |727| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |727| 
        MOVL      XAR0,#8               ; [CPU_] |727| 
        ADD       ACC,AR6               ; [CPU_] |727| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |727| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 728,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 728 | len = GetErrorLength()/3;                                              
;----------------------------------------------------------------------
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_name("_GetErrorLength")
	.dwattr $C$DW$234, DW_AT_TI_call

        LCR       #_GetErrorLength      ; [CPU_] |728| 
        ; call occurs [#_GetErrorLength] ; [] |728| 
        MOVB      AH,#3                 ; [CPU_] |728| 
$C$DW$235	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$235, DW_AT_low_pc(0x00)
	.dwattr $C$DW$235, DW_AT_name("U$$DIV")
	.dwattr $C$DW$235, DW_AT_TI_call

        FFC       XAR7,#U$$DIV          ; [CPU_] |728| 
        ; call occurs [#U$$DIV] ; [] |728| 
        MOVL      XAR0,#11              ; [CPU_] |728| 
        MOV       *+FP[AR0],AL          ; [CPU_] |728| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 729,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 729 | i = InsertDataToStr(tmpstr,(unsigned int)len,DECFORMAT); //长度      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |729| 
        ADD       AR4,#-208             ; [CPU_] |729| 
        MOVB      AH,#10                ; [CPU_] |729| 
        MOVZ      AR4,AR4               ; [CPU_] |729| 
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$236, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |729| 
        ; call occurs [#_InsertDataToStr] ; [] |729| 
        MOVZ      AR1,AL                ; [CPU_] |729| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 730,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 730 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table
;     |  的字符, 有边界检测                                            
; 731 | temp_table=", Page"; //                                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |730| 
        ADD       AR4,#-193             ; [CPU_] |730| 
        MOVU      ACC,AR4               ; [CPU_] |730| 
        MOVZ      AR4,SP                ; [CPU_] |730| 
        MOVL      XAR0,#8               ; [CPU_] |730| 
        ADD       AR4,#-208             ; [CPU_] |730| 
        MOVL      *-SP[2],ACC           ; [CPU_] |730| 
        MOV       AL,AR1                ; [CPU_] |730| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |730| 
        MOVZ      AR4,AR4               ; [CPU_] |730| 
$C$DW$237	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$237, DW_AT_low_pc(0x00)
	.dwattr $C$DW$237, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$237, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |730| 
        ; call occurs [#_InsertScibBufStr] ; [] |730| 
        MOVL      XAR0,#8               ; [CPU_] |730| 
        MOVZ      AR6,AL                ; [CPU_] |730| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |730| 
        MOVL      XAR0,#8               ; [CPU_] |730| 
        ADD       ACC,AR6               ; [CPU_] |730| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |730| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 732,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 732 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,6); // 保存 temp_t
;     | able 的字符, 有边界检测                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |732| 
        ADD       AR4,#-193             ; [CPU_] |732| 
        MOVL      XAR3,#$C$FSL34        ; [CPU_U] |732| 
        MOVL      XAR0,#8               ; [CPU_] |732| 
        MOVU      ACC,AR4               ; [CPU_] |732| 
        MOVL      *-SP[2],ACC           ; [CPU_] |732| 
        MOVL      XAR4,XAR3             ; [CPU_] |732| 
        MOVB      AL,#6                 ; [CPU_] |732| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |732| 
$C$DW$238	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$238, DW_AT_low_pc(0x00)
	.dwattr $C$DW$238, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$238, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |732| 
        ; call occurs [#_InsertScibBufStr] ; [] |732| 
        MOVL      XAR0,#8               ; [CPU_] |732| 
        MOVZ      AR6,AL                ; [CPU_] |732| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |732| 
        MOVL      XAR0,#8               ; [CPU_] |732| 
        ADD       ACC,AR6               ; [CPU_] |732| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |732| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 733,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 733 | pageno = GetCurrentErrPageNo(); // 取页码                           
;----------------------------------------------------------------------
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("_GetCurrentErrPageNo")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #_GetCurrentErrPageNo ; [CPU_] |733| 
        ; call occurs [#_GetCurrentErrPageNo] ; [] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 734,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 734 | pStr += sprintf(pStr,"%-5hd",pageno);                                  
; 735 | //pStr += GetByteStr_Dec(pStr,pageno);  pStr--; // 去掉空格        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL15        ; [CPU_U] |734| 
        MOVL      XAR0,#8               ; [CPU_] |734| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |734| 
        MOV       *-SP[3],AL            ; [CPU_] |734| 
        MOVL      XAR4,*+FP[AR0]        ; [CPU_] |734| 
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_name("_sprintf")
	.dwattr $C$DW$240, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |734| 
        ; call occurs [#_sprintf] ; [] |734| 
        MOVL      XAR0,#8               ; [CPU_] |734| 
        MOVZ      AR6,AL                ; [CPU_] |734| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |734| 
        MOVL      XAR0,#8               ; [CPU_] |734| 
        ADD       ACC,AR6               ; [CPU_] |734| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |734| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 736,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | if(len > 10) len = 10;                                                 
;----------------------------------------------------------------------
        MOVL      XAR0,#11              ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        CMPB      AL,#10                ; [CPU_] |736| 
        B         $C$L80,LEQ            ; [CPU_] |736| 
        ; branchcc occurs ; [] |736| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 736,column 18,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |736| 
        MOVL      XAR0,#11              ; [CPU_] |736| 
        MOV       *+FP[AR0],AL          ; [CPU_] |736| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 737,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | for(i= 0; i< len; i++)                                                 
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |737| 
        CMP       AL,AR1                ; [CPU_] |737| 
        B         $C$L82,LEQ            ; [CPU_] |737| 
        ; branchcc occurs ; [] |737| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 739,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | pStr += InsertScibBufStr(",",pStr,temp_SCIB,1); // 保存 "," 的字符
;     | , 有边界检测                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |739| 
        ADD       AR4,#-193             ; [CPU_] |739| 
        MOVL      XAR0,#8               ; [CPU_] |739| 
        MOVU      ACC,AR4               ; [CPU_] |739| 
        MOVL      *-SP[2],ACC           ; [CPU_] |739| 
        MOVL      XAR4,#$C$FSL35        ; [CPU_U] |739| 
        MOVB      AL,#1                 ; [CPU_] |739| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |739| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |739| 
        ; call occurs [#_InsertScibBufStr] ; [] |739| 
        MOVL      XAR0,#8               ; [CPU_] |739| 
        MOVZ      AR6,AL                ; [CPU_] |739| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |739| 
        MOVL      XAR0,#8               ; [CPU_] |739| 
        ADD       ACC,AR6               ; [CPU_] |739| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |739| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 740,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 740 | cc = ReadLastErrCode(); // 状态码                                   
;----------------------------------------------------------------------
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("_ReadLastErrCode")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #_ReadLastErrCode     ; [CPU_] |740| 
        ; call occurs [#_ReadLastErrCode] ; [] |740| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 741,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 741 | j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |741| 
        ADD       AR4,#-208             ; [CPU_] |741| 
        MOVB      AH,#16                ; [CPU_] |741| 
        MOVZ      AR4,AR4               ; [CPU_] |741| 
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |741| 
        ; call occurs [#_InsertDataToStr] ; [] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 742,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 742 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table
;     |  的字符, 有边界检测                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |742| 
        ADD       AR4,#-193             ; [CPU_] |742| 
        MOVZ      AR6,AR4               ; [CPU_] |742| 
        MOVZ      AR4,SP                ; [CPU_] |742| 
        ADD       AR4,#-208             ; [CPU_] |742| 
        MOVL      XAR0,#8               ; [CPU_] |742| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |742| 
        MOVZ      AR4,AR4               ; [CPU_] |742| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |742| 
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$244, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |742| 
        ; call occurs [#_InsertScibBufStr] ; [] |742| 
        MOVL      XAR0,#8               ; [CPU_] |742| 
        MOVZ      AR6,AL                ; [CPU_] |742| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |742| 
        MOVL      XAR0,#8               ; [CPU_] |742| 
        ADD       ACC,AR6               ; [CPU_] |742| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 743,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 743 | cc = ReadLastErrCode(); // 功能码                                   
;----------------------------------------------------------------------
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_ReadLastErrCode")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_ReadLastErrCode     ; [CPU_] |743| 
        ; call occurs [#_ReadLastErrCode] ; [] |743| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 744,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 744 | j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |744| 
        ADD       AR4,#-208             ; [CPU_] |744| 
        MOVB      AH,#16                ; [CPU_] |744| 
        MOVZ      AR4,AR4               ; [CPU_] |744| 
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$246, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |744| 
        ; call occurs [#_InsertDataToStr] ; [] |744| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 745,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 745 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table
;     |  的字符, 有边界检测                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |745| 
        ADD       AR4,#-193             ; [CPU_] |745| 
        MOVZ      AR6,AR4               ; [CPU_] |745| 
        MOVZ      AR4,SP                ; [CPU_] |745| 
        ADD       AR4,#-208             ; [CPU_] |745| 
        MOVL      XAR0,#8               ; [CPU_] |745| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |745| 
        MOVZ      AR4,AR4               ; [CPU_] |745| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |745| 
$C$DW$247	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$247, DW_AT_low_pc(0x00)
	.dwattr $C$DW$247, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$247, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |745| 
        ; call occurs [#_InsertScibBufStr] ; [] |745| 
        MOVL      XAR0,#8               ; [CPU_] |745| 
        MOVZ      AR6,AL                ; [CPU_] |745| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |745| 
        MOVL      XAR0,#8               ; [CPU_] |745| 
        ADD       ACC,AR6               ; [CPU_] |745| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |745| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 746,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 746 | cc = ReadLastErrCode(); // 出错码                                   
;----------------------------------------------------------------------
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_name("_ReadLastErrCode")
	.dwattr $C$DW$248, DW_AT_TI_call

        LCR       #_ReadLastErrCode     ; [CPU_] |746| 
        ; call occurs [#_ReadLastErrCode] ; [] |746| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 747,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 747 | j = InsertDataToStr(tmpstr,(unsigned int)cc,HEXFORMAT); //码          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |747| 
        ADD       AR4,#-208             ; [CPU_] |747| 
        MOVB      AH,#16                ; [CPU_] |747| 
        MOVZ      AR4,AR4               ; [CPU_] |747| 
$C$DW$249	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$249, DW_AT_low_pc(0x00)
	.dwattr $C$DW$249, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$249, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |747| 
        ; call occurs [#_InsertDataToStr] ; [] |747| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 748,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 748 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,j); // 保存 temp_table
;     |  的字符, 有边界检测                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |748| 
        ADD       AR4,#-193             ; [CPU_] |748| 
        MOVZ      AR6,AR4               ; [CPU_] |748| 
        MOVZ      AR4,SP                ; [CPU_] |748| 
        ADD       AR4,#-208             ; [CPU_] |748| 
        MOVL      XAR0,#8               ; [CPU_] |748| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |748| 
        MOVZ      AR4,AR4               ; [CPU_] |748| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |748| 
$C$DW$250	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$250, DW_AT_low_pc(0x00)
	.dwattr $C$DW$250, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$250, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |748| 
        ; call occurs [#_InsertScibBufStr] ; [] |748| 
        MOVL      XAR0,#8               ; [CPU_] |748| 
        MOVZ      AR6,AL                ; [CPU_] |748| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |748| 
        MOVL      XAR0,#8               ; [CPU_] |748| 
        ADD       ACC,AR6               ; [CPU_] |748| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |748| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 737,column 15,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |737| 
        MOVL      XAR0,#11              ; [CPU_] |737| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |737| 
        CMP       AL,AR1                ; [CPU_] |737| 
        B         $C$L81,GT             ; [CPU_] |737| 
        ; branchcc occurs ; [] |737| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 750,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 750 | ErrPageNo++; i = 0;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ErrPageNo        ; [CPU_U] 
        INC       @_ErrPageNo           ; [CPU_] |750| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 750,column 18,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |750| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 751,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 751 | tmpstr[i++] = 0x0d;  // 回车                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |751| 
        ADD       AR4,#-208             ; [CPU_] |751| 
        MOVB      AL,#1                 ; [CPU_] |751| 
        ADD       AL,AR1                ; [CPU_] |751| 
        MOVZ      AR6,AL                ; [CPU_] |751| 
        MOVU      ACC,AR4               ; [CPU_] |751| 
        ADD       ACC,AR1               ; [CPU_] |751| 
        MOVL      XAR4,ACC              ; [CPU_] |751| 
        MOVZ      AR1,AR6               ; [CPU_] |751| 
        MOVB      *+XAR4[0],#13,UNC     ; [CPU_] |751| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 752,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 752 | tmpstr[i++] = 0x0a;                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |752| 
        ADD       AR4,#-208             ; [CPU_] |752| 
        MOVB      AL,#1                 ; [CPU_] |752| 
        ADD       AL,AR1                ; [CPU_] |752| 
        MOVZ      AR6,AL                ; [CPU_] |752| 
        MOVU      ACC,AR4               ; [CPU_] |752| 
        ADD       ACC,AR1               ; [CPU_] |752| 
        MOVL      XAR4,ACC              ; [CPU_] |752| 
        MOVZ      AR1,AR6               ; [CPU_] |752| 
        MOVB      *+XAR4[0],#10,UNC     ; [CPU_] |752| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 753,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 753 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table
;     |  的字符, 有边界检测                                            
; 755 | //                      else if(bFPGAShow)      //读FPGA 数据       
; 756 | //                      {                                              
; 757 | //                              long cc;                               
; 758 | //                              bFPGAShow = 0;                         
; 759 | //                              temp_table="Encoder:"; //              
; 760 | //                              pStr += InsertScibBufStr(temp_table,pSt
;     | r,temp_SCIB,8); // 保存 temp_table 的字符, 有边界检测        
; 761 | //                              cc = FpgaDataBlock.Value.Encode1Value.a
;     | ll;                                                                    
; 762 | //                              i = GetLongStr(cc,tmpstr);             
; 763 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 764 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 765 | //                              cc = FpgaDataBlock.Value.Encode2Value.a
;     | ll;                                                                    
; 766 | //                              i = GetLongStr(cc,tmpstr);             
; 767 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 768 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 769 | //                              cc = FpgaDataBlock.Value.Encode3Value.a
;     | ll;                                                                    
; 770 | //                              i = GetLongStr(cc,tmpstr);             
; 771 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 772 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 773 | //                              cc = FpgaDataBlock.Value.Encode4Value.a
;     | ll;                                                                    
; 774 | //                              i = GetLongStr(cc,tmpstr);             
; 775 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 776 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 777 | //                              cc = FpgaDataBlock.Value.Encode5Value.a
;     | ll;                                                                    
; 778 | //                              i = GetLongStr(cc,tmpstr);             
; 779 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 780 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 781 | //                              cc = FpgaDataBlock.Value.Encode6Value.a
;     | ll;                                                                    
; 782 | //                              i = GetLongStr(cc,tmpstr);             
; 783 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 tmpstr 的字符, 有边界检测                
; 784 | //                              pStr += InsertScibBufStr(",",pStr,temp_
;     | SCIB,1); // 保存 "," 的字符, 有边界检测                      
; 785 | //                              i = 0;                                 
; 786 | //                              tmpstr[i++] = 0x0d;  // 回车         
; 787 | //                              tmpstr[i++] = 0x0a;                    
; 788 | //                              pStr += InsertScibBufStr(tmpstr,pStr,te
;     | mp_SCIB,i); // 保存 temp_table 的字符, 有边界检测            
; 789 | //                      }                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |753| 
        ADD       AR4,#-193             ; [CPU_] |753| 
        MOVU      ACC,AR4               ; [CPU_] |753| 
        MOVZ      AR4,SP                ; [CPU_] |753| 
        MOVL      XAR0,#8               ; [CPU_] |753| 
        ADD       AR4,#-208             ; [CPU_] |753| 
        MOVL      *-SP[2],ACC           ; [CPU_] |753| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |753| 
        MOV       AL,AR1                ; [CPU_] |753| 
        MOVZ      AR4,AR4               ; [CPU_] |753| 
$C$DW$251	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$251, DW_AT_low_pc(0x00)
	.dwattr $C$DW$251, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$251, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |753| 
        ; call occurs [#_InsertScibBufStr] ; [] |753| 
        MOVL      XAR0,#8               ; [CPU_] |753| 
        MOVZ      AR6,AL                ; [CPU_] |753| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |753| 
        MOVL      XAR0,#8               ; [CPU_] |753| 
        ADD       ACC,AR6               ; [CPU_] |753| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |753| 
        B         $C$L86,UNC            ; [CPU_] |753| 
        ; branch occurs ; [] |753| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 667,column 5,is_stmt,isa 0
        MOV       @_bDspread,#0         ; [CPU_] |667| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 668,column 5,is_stmt,isa 0
        MOVW      DP,#_bStackshow       ; [CPU_U] 
        MOVB      @_bStackshow,#1,UNC   ; [CPU_] |668| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 670,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |670| 
        ADD       AR4,#-193             ; [CPU_] |670| 
        MOVL      XAR3,#$C$FSL36        ; [CPU_U] |670| 
        MOVL      XAR0,#8               ; [CPU_] |670| 
        MOVU      ACC,AR4               ; [CPU_] |670| 
        MOVL      *-SP[2],ACC           ; [CPU_] |670| 
        MOVL      XAR4,XAR3             ; [CPU_] |670| 
        MOVB      AL,#8                 ; [CPU_] |670| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |670| 
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$252, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |670| 
        ; call occurs [#_InsertScibBufStr] ; [] |670| 
        MOVL      XAR0,#8               ; [CPU_] |670| 
        MOVZ      AR6,AL                ; [CPU_] |670| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |670| 
        MOVL      XAR0,#8               ; [CPU_] |670| 
        ADD       ACC,AR6               ; [CPU_] |670| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |670| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 672,column 5,is_stmt,isa 0
        MOVW      DP,#_bManual          ; [CPU_U] 
        MOV       AL,@_bManual          ; [CPU_] |672| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 673,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |673| 
        ADD       AR4,#-208             ; [CPU_] |673| 
        MOVB      AH,#10                ; [CPU_] |673| 
        MOVZ      AR4,AR4               ; [CPU_] |673| 
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |673| 
        ; call occurs [#_InsertDataToStr] ; [] |673| 
        MOVZ      AR1,AL                ; [CPU_] |673| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 674,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |674| 
        ADD       AR4,#-193             ; [CPU_] |674| 
        MOVU      ACC,AR4               ; [CPU_] |674| 
        MOVZ      AR4,SP                ; [CPU_] |674| 
        MOVL      XAR0,#8               ; [CPU_] |674| 
        ADD       AR4,#-208             ; [CPU_] |674| 
        MOVL      *-SP[2],ACC           ; [CPU_] |674| 
        MOV       AL,AR1                ; [CPU_] |674| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |674| 
        MOVZ      AR4,AR4               ; [CPU_] |674| 
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |674| 
        ; call occurs [#_InsertScibBufStr] ; [] |674| 
        MOVL      XAR0,#8               ; [CPU_] |674| 
        MOVZ      AR6,AL                ; [CPU_] |674| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |674| 
        MOVL      XAR0,#8               ; [CPU_] |674| 
        ADD       ACC,AR6               ; [CPU_] |674| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |674| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 677,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |677| 
        ADD       AR4,#-193             ; [CPU_] |677| 
        MOVL      XAR3,#$C$FSL37        ; [CPU_U] |677| 
        MOVL      XAR0,#8               ; [CPU_] |677| 
        MOVU      ACC,AR4               ; [CPU_] |677| 
        MOVL      *-SP[2],ACC           ; [CPU_] |677| 
        MOVL      XAR4,XAR3             ; [CPU_] |677| 
        MOVB      AL,#9                 ; [CPU_] |677| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |677| 
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$255, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |677| 
        ; call occurs [#_InsertScibBufStr] ; [] |677| 
        MOVL      XAR0,#8               ; [CPU_] |677| 
        MOVZ      AR6,AL                ; [CPU_] |677| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |677| 
        MOVL      XAR0,#8               ; [CPU_] |677| 
        ADD       ACC,AR6               ; [CPU_] |677| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |677| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 679,column 5,is_stmt,isa 0
        MOVW      DP,#_dspstatus        ; [CPU_U] 
        MOV       AL,@_dspstatus        ; [CPU_] |679| 
$C$DW$256	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$256, DW_AT_low_pc(0x00)
	.dwattr $C$DW$256, DW_AT_name("_GetMachineStatus_str")
	.dwattr $C$DW$256, DW_AT_TI_call

        LCR       #_GetMachineStatus_str ; [CPU_] |679| 
        ; call occurs [#_GetMachineStatus_str] ; [] |679| 
        MOVL      XAR3,XAR4             ; [CPU_] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 680,column 13,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |680| 
        MOV       AL,AR1                ; [CPU_] |680| 
        CMPB      AL,#30                ; [CPU_] |680| 
        B         $C$L85,GEQ            ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 682,column 29,is_stmt,isa 0
        MOVL      ACC,XAR3              ; [CPU_] |682| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR1               ; [CPU_] |682| 
        MOVL      XAR4,ACC              ; [CPU_] |682| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |682| 
        B         $C$L85,EQ             ; [CPU_] |682| 
        ; branchcc occurs ; [] |682| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 683,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |683| 
        ADD       AR4,#-193             ; [CPU_] |683| 
        MOVL      ACC,XAR3              ; [CPU_] |683| 
        MOVZ      AR6,AR4               ; [CPU_] |683| 
        ADD       ACC,AR1               ; [CPU_] |683| 
        MOVL      XAR0,#8               ; [CPU_] |683| 
        MOVL      XAR4,ACC              ; [CPU_] |683| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |683| 
        MOVB      AL,#1                 ; [CPU_] |683| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |683| 
$C$DW$257	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$257, DW_AT_low_pc(0x00)
	.dwattr $C$DW$257, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$257, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |683| 
        ; call occurs [#_InsertScibBufStr] ; [] |683| 
        MOVL      XAR0,#8               ; [CPU_] |683| 
        MOVZ      AR6,AL                ; [CPU_] |683| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |683| 
        MOVL      XAR0,#8               ; [CPU_] |683| 
        ADD       ACC,AR6               ; [CPU_] |683| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |683| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 680,column 18,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |680| 
        MOV       AL,AR1                ; [CPU_] |680| 
        CMPB      AL,#30                ; [CPU_] |680| 
        B         $C$L84,LT             ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 687,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |687| 
        ADD       AR4,#-193             ; [CPU_] |687| 
        MOVL      XAR3,#$C$FSL38        ; [CPU_U] |687| 
        MOVL      XAR0,#8               ; [CPU_] |687| 
        MOVU      ACC,AR4               ; [CPU_] |687| 
        MOVL      *-SP[2],ACC           ; [CPU_] |687| 
        MOVL      XAR4,XAR3             ; [CPU_] |687| 
        MOVB      AL,#11                ; [CPU_] |687| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |687| 
$C$DW$258	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$258, DW_AT_low_pc(0x00)
	.dwattr $C$DW$258, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$258, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |687| 
        ; call occurs [#_InsertScibBufStr] ; [] |687| 
        MOVL      XAR0,#8               ; [CPU_] |687| 
        MOVZ      AR6,AL                ; [CPU_] |687| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |687| 
        MOVL      XAR0,#8               ; [CPU_] |687| 
        ADD       ACC,AR6               ; [CPU_] |687| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |687| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 688,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |688| 
        ADD       AR4,#-208             ; [CPU_] |688| 
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R0H,@_Precision       ; [CPU_] |688| 
        MOVZ      AR4,AR4               ; [CPU_] |688| 
$C$DW$259	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$259, DW_AT_low_pc(0x00)
	.dwattr $C$DW$259, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$259, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |688| 
        ; call occurs [#_InsertFloatToStr] ; [] |688| 
        MOVZ      AR1,AL                ; [CPU_] |688| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 689,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |689| 
        ADD       AR4,#-193             ; [CPU_] |689| 
        MOVU      ACC,AR4               ; [CPU_] |689| 
        MOVZ      AR4,SP                ; [CPU_] |689| 
        MOVL      XAR0,#8               ; [CPU_] |689| 
        ADD       AR4,#-208             ; [CPU_] |689| 
        MOVL      *-SP[2],ACC           ; [CPU_] |689| 
        MOV       AL,AR1                ; [CPU_] |689| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |689| 
        MOVZ      AR4,AR4               ; [CPU_] |689| 
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |689| 
        ; call occurs [#_InsertScibBufStr] ; [] |689| 
        MOVL      XAR0,#8               ; [CPU_] |689| 
        MOVZ      AR6,AL                ; [CPU_] |689| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |689| 
        MOVL      XAR0,#8               ; [CPU_] |689| 
        ADD       ACC,AR6               ; [CPU_] |689| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |689| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 692,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |692| 
        ADD       AR4,#-193             ; [CPU_] |692| 
        MOVL      XAR3,#$C$FSL39        ; [CPU_U] |692| 
        MOVL      XAR0,#8               ; [CPU_] |692| 
        MOVU      ACC,AR4               ; [CPU_] |692| 
        MOVL      *-SP[2],ACC           ; [CPU_] |692| 
        MOVL      XAR4,XAR3             ; [CPU_] |692| 
        MOVB      AL,#12                ; [CPU_] |692| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |692| 
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$261, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |692| 
        ; call occurs [#_InsertScibBufStr] ; [] |692| 
        MOVL      XAR0,#8               ; [CPU_] |692| 
        MOVZ      AR6,AL                ; [CPU_] |692| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |692| 
        MOVL      XAR0,#8               ; [CPU_] |692| 
        ADD       ACC,AR6               ; [CPU_] |692| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |692| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 693,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |693| 
        ADD       AR4,#-208             ; [CPU_] |693| 
        MOVW      DP,#_m_Para+4         ; [CPU_U] 
        MOV32     R0H,@_m_Para+4        ; [CPU_] |693| 
        MOVZ      AR4,AR4               ; [CPU_] |693| 
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$262, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |693| 
        ; call occurs [#_InsertFloatToStr] ; [] |693| 
        MOVZ      AR1,AL                ; [CPU_] |693| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 694,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |694| 
        ADD       AR4,#-193             ; [CPU_] |694| 
        MOVU      ACC,AR4               ; [CPU_] |694| 
        MOVZ      AR4,SP                ; [CPU_] |694| 
        MOVL      XAR0,#8               ; [CPU_] |694| 
        ADD       AR4,#-208             ; [CPU_] |694| 
        MOVL      *-SP[2],ACC           ; [CPU_] |694| 
        MOV       AL,AR1                ; [CPU_] |694| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |694| 
        MOVZ      AR4,AR4               ; [CPU_] |694| 
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |694| 
        ; call occurs [#_InsertScibBufStr] ; [] |694| 
        MOVL      XAR0,#8               ; [CPU_] |694| 
        MOVZ      AR6,AL                ; [CPU_] |694| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |694| 
        MOVL      XAR0,#8               ; [CPU_] |694| 
        ADD       ACC,AR6               ; [CPU_] |694| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |694| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 698,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |698| 
        ADD       AR4,#-193             ; [CPU_] |698| 
        MOVL      XAR3,#$C$FSL40        ; [CPU_U] |698| 
        MOVU      ACC,AR4               ; [CPU_] |698| 
        MOVL      XAR4,XAR3             ; [CPU_] |698| 
        MOVL      *-SP[2],ACC           ; [CPU_] |698| 
        MOVL      XAR0,#8               ; [CPU_] 
        MOVB      AL,#10                ; [CPU_] |698| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] 
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |698| 
        ; call occurs [#_InsertScibBufStr] ; [] |698| 
        MOVL      XAR0,#8               ; [CPU_] |698| 
        MOVZ      AR6,AL                ; [CPU_] |698| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |698| 
        MOVL      XAR0,#8               ; [CPU_] |698| 
        ADD       ACC,AR6               ; [CPU_] |698| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |698| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 699,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |699| 
        ADD       AR4,#-208             ; [CPU_] |699| 
        MOVW      DP,#_m_Para+626       ; [CPU_U] 
        I32TOF32  R0H,@_m_Para+626      ; [CPU_] |699| 
        MOVZ      AR4,AR4               ; [CPU_] |699| 
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$265, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |699| 
        ; call occurs [#_InsertFloatToStr] ; [] |699| 
        MOVZ      AR1,AL                ; [CPU_] |699| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 700,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |700| 
        ADD       AR4,#-193             ; [CPU_] |700| 
        MOVU      ACC,AR4               ; [CPU_] |700| 
        MOVZ      AR4,SP                ; [CPU_] |700| 
        MOVL      XAR0,#8               ; [CPU_] |700| 
        ADD       AR4,#-208             ; [CPU_] |700| 
        MOVL      *-SP[2],ACC           ; [CPU_] |700| 
        MOV       AL,AR1                ; [CPU_] |700| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |700| 
        MOVZ      AR4,AR4               ; [CPU_] |700| 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |700| 
        ; call occurs [#_InsertScibBufStr] ; [] |700| 
        MOVL      XAR0,#8               ; [CPU_] |700| 
        MOVZ      AR6,AL                ; [CPU_] |700| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |700| 
        MOVL      XAR0,#8               ; [CPU_] |700| 
        ADD       ACC,AR6               ; [CPU_] |700| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |700| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 701,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |701| 
        ADD       AR4,#-193             ; [CPU_] |701| 
        MOVL      XAR0,#8               ; [CPU_] |701| 
        MOVU      ACC,AR4               ; [CPU_] |701| 
        MOVL      *-SP[2],ACC           ; [CPU_] |701| 
        MOVL      XAR4,#$C$FSL35        ; [CPU_U] |701| 
        MOVB      AL,#1                 ; [CPU_] |701| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |701| 
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$267, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |701| 
        ; call occurs [#_InsertScibBufStr] ; [] |701| 
        MOVL      XAR0,#8               ; [CPU_] |701| 
        MOVZ      AR6,AL                ; [CPU_] |701| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |701| 
        MOVL      XAR0,#8               ; [CPU_] |701| 
        ADD       ACC,AR6               ; [CPU_] |701| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |701| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 702,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |702| 
        ADD       AR4,#-208             ; [CPU_] |702| 
        MOVW      DP,#_m_Para+628       ; [CPU_U] 
        I32TOF32  R0H,@_m_Para+628      ; [CPU_] |702| 
        MOVZ      AR4,AR4               ; [CPU_] |702| 
$C$DW$268	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$268, DW_AT_low_pc(0x00)
	.dwattr $C$DW$268, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$268, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |702| 
        ; call occurs [#_InsertFloatToStr] ; [] |702| 
        MOVZ      AR1,AL                ; [CPU_] |702| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 703,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |703| 
        ADD       AR4,#-193             ; [CPU_] |703| 
        MOVU      ACC,AR4               ; [CPU_] |703| 
        MOVZ      AR4,SP                ; [CPU_] |703| 
        MOVL      XAR0,#8               ; [CPU_] |703| 
        ADD       AR4,#-208             ; [CPU_] |703| 
        MOVL      *-SP[2],ACC           ; [CPU_] |703| 
        MOV       AL,AR1                ; [CPU_] |703| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |703| 
        MOVZ      AR4,AR4               ; [CPU_] |703| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |703| 
        ; call occurs [#_InsertScibBufStr] ; [] |703| 
        MOVL      XAR0,#8               ; [CPU_] |703| 
        MOVZ      AR6,AL                ; [CPU_] |703| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |703| 
        MOVL      XAR0,#8               ; [CPU_] |703| 
        ADD       ACC,AR6               ; [CPU_] |703| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |703| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 706,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |706| 
        ADD       AR4,#-193             ; [CPU_] |706| 
        MOVL      XAR3,#$C$FSL41        ; [CPU_U] |706| 
        MOVL      XAR0,#8               ; [CPU_] |706| 
        MOVU      ACC,AR4               ; [CPU_] |706| 
        MOVL      *-SP[2],ACC           ; [CPU_] |706| 
        MOVL      XAR4,XAR3             ; [CPU_] |706| 
        MOVB      AL,#15                ; [CPU_] |706| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |706| 
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$270, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |706| 
        ; call occurs [#_InsertScibBufStr] ; [] |706| 
        MOVL      XAR0,#8               ; [CPU_] |706| 
        MOVZ      AR6,AL                ; [CPU_] |706| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |706| 
        MOVL      XAR0,#8               ; [CPU_] |706| 
        ADD       ACC,AR6               ; [CPU_] |706| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |706| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 707,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |707| 
        ADD       AR4,#-208             ; [CPU_] |707| 
        MOVW      DP,#_SpecialPara+46   ; [CPU_U] 
        MOVB      AH,#16                ; [CPU_] |707| 
        MOV       AL,@_SpecialPara+46   ; [CPU_] |707| 
        MOVZ      AR4,AR4               ; [CPU_] |707| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |707| 
        ; call occurs [#_InsertDataToStr] ; [] |707| 
        MOVZ      AR1,AL                ; [CPU_] |707| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 708,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |708| 
        ADD       AR4,#-193             ; [CPU_] |708| 
        MOVU      ACC,AR4               ; [CPU_] |708| 
        MOVZ      AR4,SP                ; [CPU_] |708| 
        ADD       AR4,#-208             ; [CPU_] |708| 
        MOVL      *-SP[2],ACC           ; [CPU_] |708| 
        MOVL      XAR0,#8               ; [CPU_] 
        MOVZ      AR4,AR4               ; [CPU_] |708| 
        MOV       AL,AR1                ; [CPU_] |708| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |708| 
        ; call occurs [#_InsertScibBufStr] ; [] |708| 
        MOVL      XAR0,#8               ; [CPU_] |708| 
        MOVZ      AR6,AL                ; [CPU_] |708| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |708| 
        MOVL      XAR0,#8               ; [CPU_] |708| 
        ADD       ACC,AR6               ; [CPU_] |708| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |708| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 709,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |709| 
        ADD       AR4,#-193             ; [CPU_] |709| 
        MOVL      XAR0,#8               ; [CPU_] |709| 
        MOVU      ACC,AR4               ; [CPU_] |709| 
        MOVL      *-SP[2],ACC           ; [CPU_] |709| 
        MOVL      XAR4,#$C$FSL35        ; [CPU_U] |709| 
        MOVB      AL,#1                 ; [CPU_] |709| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |709| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |709| 
        ; call occurs [#_InsertScibBufStr] ; [] |709| 
        MOVL      XAR0,#8               ; [CPU_] |709| 
        MOVZ      AR6,AL                ; [CPU_] |709| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |709| 
        MOVL      XAR0,#8               ; [CPU_] |709| 
        ADD       ACC,AR6               ; [CPU_] |709| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |709| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 710,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |710| 
        ADD       AR4,#-208             ; [CPU_] |710| 
        MOVW      DP,#_SpecialPara+47   ; [CPU_U] 
        MOVB      AH,#16                ; [CPU_] |710| 
        MOV       AL,@_SpecialPara+47   ; [CPU_] |710| 
        MOVZ      AR4,AR4               ; [CPU_] |710| 
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |710| 
        ; call occurs [#_InsertDataToStr] ; [] |710| 
        MOVZ      AR1,AL                ; [CPU_] |710| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 711,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |711| 
        ADD       AR4,#-193             ; [CPU_] |711| 
        MOVU      ACC,AR4               ; [CPU_] |711| 
        MOVZ      AR4,SP                ; [CPU_] |711| 
        MOVL      XAR0,#8               ; [CPU_] |711| 
        ADD       AR4,#-208             ; [CPU_] |711| 
        MOVL      *-SP[2],ACC           ; [CPU_] |711| 
        MOV       AL,AR1                ; [CPU_] |711| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |711| 
        MOVZ      AR4,AR4               ; [CPU_] |711| 
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |711| 
        ; call occurs [#_InsertScibBufStr] ; [] |711| 
        MOVL      XAR0,#8               ; [CPU_] |711| 
        MOVZ      AR6,AL                ; [CPU_] |711| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |711| 
        MOVL      XAR0,#8               ; [CPU_] |711| 
        ADD       ACC,AR6               ; [CPU_] |711| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |711| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 712,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |712| 
        ADD       AR4,#-193             ; [CPU_] |712| 
        MOVL      XAR0,#8               ; [CPU_] |712| 
        MOVU      ACC,AR4               ; [CPU_] |712| 
        MOVL      *-SP[2],ACC           ; [CPU_] |712| 
        MOVL      XAR4,#$C$FSL35        ; [CPU_U] |712| 
        MOVB      AL,#1                 ; [CPU_] |712| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |712| 
$C$DW$276	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$276, DW_AT_low_pc(0x00)
	.dwattr $C$DW$276, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$276, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |712| 
        ; call occurs [#_InsertScibBufStr] ; [] |712| 
        MOVL      XAR0,#8               ; [CPU_] |712| 
        MOVZ      AR6,AL                ; [CPU_] |712| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |712| 
        MOVL      XAR0,#8               ; [CPU_] |712| 
        ADD       ACC,AR6               ; [CPU_] |712| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |712| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 713,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |713| 
        ADD       AR4,#-208             ; [CPU_] |713| 
        MOVW      DP,#_SpecialPara+48   ; [CPU_U] 
        MOVB      AH,#16                ; [CPU_] |713| 
        MOV       AL,@_SpecialPara+48   ; [CPU_] |713| 
        MOVZ      AR4,AR4               ; [CPU_] |713| 
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_InsertDataToStr")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_InsertDataToStr     ; [CPU_] |713| 
        ; call occurs [#_InsertDataToStr] ; [] |713| 
        MOVZ      AR1,AL                ; [CPU_] |713| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 714,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |714| 
        ADD       AR4,#-193             ; [CPU_] |714| 
        MOVU      ACC,AR4               ; [CPU_] |714| 
        MOVZ      AR4,SP                ; [CPU_] |714| 
        MOVL      XAR0,#8               ; [CPU_] |714| 
        ADD       AR4,#-208             ; [CPU_] |714| 
        MOVL      *-SP[2],ACC           ; [CPU_] |714| 
        MOV       AL,AR1                ; [CPU_] |714| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |714| 
        MOVZ      AR4,AR4               ; [CPU_] |714| 
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$278, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |714| 
        ; call occurs [#_InsertScibBufStr] ; [] |714| 
        MOVL      XAR0,#8               ; [CPU_] |714| 
        MOVZ      AR6,AL                ; [CPU_] |714| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |714| 
        MOVL      XAR0,#8               ; [CPU_] |714| 
        ADD       ACC,AR6               ; [CPU_] |714| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |714| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 716,column 5,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 717,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |717| 
        ADD       AR4,#-208             ; [CPU_] |717| 
        MOVB      AL,#1                 ; [CPU_] |717| 
        ADD       AL,AR1                ; [CPU_] |717| 
        MOVZ      AR6,AL                ; [CPU_] |717| 
        MOVU      ACC,AR4               ; [CPU_] |717| 
        ADD       ACC,AR1               ; [CPU_] |717| 
        MOVL      XAR4,ACC              ; [CPU_] |717| 
        MOVZ      AR1,AR6               ; [CPU_] |717| 
        MOVB      *+XAR4[0],#13,UNC     ; [CPU_] |717| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 718,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |718| 
        ADD       AR4,#-208             ; [CPU_] |718| 
        MOVB      AL,#1                 ; [CPU_] |718| 
        ADD       AL,AR1                ; [CPU_] |718| 
        MOVZ      AR6,AL                ; [CPU_] |718| 
        MOVU      ACC,AR4               ; [CPU_] |718| 
        ADD       ACC,AR1               ; [CPU_] |718| 
        MOVL      XAR4,ACC              ; [CPU_] |718| 
        MOVZ      AR1,AR6               ; [CPU_] |718| 
        MOVB      *+XAR4[0],#10,UNC     ; [CPU_] |718| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 719,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |719| 
        ADD       AR4,#-193             ; [CPU_] |719| 
        MOVU      ACC,AR4               ; [CPU_] |719| 
        MOVZ      AR4,SP                ; [CPU_] |719| 
        ADD       AR4,#-208             ; [CPU_] |719| 
        MOVL      XAR0,#8               ; [CPU_] |719| 
        MOVL      *-SP[2],ACC           ; [CPU_] |719| 
        MOVZ      AR4,AR4               ; [CPU_] |719| 
        MOV       AL,AR1                ; [CPU_] |719| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |719| 
$C$DW$279	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$279, DW_AT_low_pc(0x00)
	.dwattr $C$DW$279, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$279, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |719| 
        ; call occurs [#_InsertScibBufStr] ; [] |719| 
        MOVL      XAR0,#8               ; [CPU_] |719| 
        MOVZ      AR6,AL                ; [CPU_] |719| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |719| 
        MOVL      XAR0,#8               ; [CPU_] |719| 
        ADD       ACC,AR6               ; [CPU_] |719| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |719| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 790,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 790 | pStr[pStr-temp_SCIB] = 0;                                              
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |790| 
        ADD       AR5,#-193             ; [CPU_] |790| 
        MOVL      XAR0,#8               ; [CPU_] |790| 
        MOVL      XAR4,*+FP[AR0]        ; [CPU_] |790| 
        MOVU      ACC,AR5               ; [CPU_] |790| 
        SUBL      XAR4,ACC              ; [CPU_] |790| 
        MOVL      XAR0,#8               ; [CPU_] |790| 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |790| 
        ADDL      XAR4,ACC              ; [CPU_] |790| 
        MOV       *+XAR4[0],#0          ; [CPU_] |790| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 791,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 791 | WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); //交互显示        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |791| 
        ADD       AR4,#-193             ; [CPU_] |791| 
        MOVL      XAR0,#8               ; [CPU_] |791| 
        MOV       AL,*+FP[AR0]          ; [CPU_] |791| 
        SUB       AL,AR4                ; [CPU_] |791| 
        MOVZ      AR4,SP                ; [CPU_] |791| 
        ADD       AR4,#-193             ; [CPU_] |791| 
        MOVZ      AR4,AR4               ; [CPU_] |791| 
$C$DW$280	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$280, DW_AT_low_pc(0x00)
	.dwattr $C$DW$280, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$280, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |791| 
        ; call occurs [#_WritePortSCIB] ; [] |791| 
        B         $C$L91,UNC            ; [CPU_] |791| 
        ; branch occurs ; [] |791| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 660,column 5,is_stmt,isa 0
        MOV       @_bModeRead,#0        ; [CPU_] |660| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 661,column 5,is_stmt,isa 0
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_ShowMachineMessageToScib")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_ShowMachineMessageToScib ; [CPU_] |661| 
        ; call occurs [#_ShowMachineMessageToScib] ; [] |661| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 662,column 5,is_stmt,isa 0
        B         $C$L91,UNC            ; [CPU_] |662| 
        ; branch occurs ; [] |662| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 636,column 5,is_stmt,isa 0
        MOVW      DP,#_bManualNamed     ; [CPU_U] 
        MOV       AL,@_bManualNamed     ; [CPU_] |636| 
        B         $C$L89,EQ             ; [CPU_] |636| 
        ; branchcc occurs ; [] |636| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 639,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |639| 
        ADD       AR4,#-193             ; [CPU_] |639| 
        MOVL      XAR3,#$C$FSL42        ; [CPU_U] |639| 
        MOVL      XAR0,#8               ; [CPU_] |639| 
        MOVU      ACC,AR4               ; [CPU_] |639| 
        MOVL      *-SP[2],ACC           ; [CPU_] |639| 
        MOVL      XAR4,XAR3             ; [CPU_] |639| 
        MOVB      AL,#5                 ; [CPU_] |639| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |639| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |639| 
        ; call occurs [#_InsertScibBufStr] ; [] |639| 
        MOVL      XAR0,#8               ; [CPU_] |639| 
        MOVZ      AR6,AL                ; [CPU_] |639| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |639| 
        MOVL      XAR0,#8               ; [CPU_] |639| 
        ADD       ACC,AR6               ; [CPU_] |639| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |639| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 641,column 6,is_stmt,isa 0
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_GetManualMachineNameLength")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_GetManualMachineNameLength ; [CPU_] |641| 
        ; call occurs [#_GetManualMachineNameLength] ; [] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 643,column 6,is_stmt,isa 0
        MOVW      DP,#_bManualNamed     ; [CPU_U] 
        MOV       @_bManualNamed,#0     ; [CPU_] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 644,column 6,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |644| 
        ADD       AR4,#-193             ; [CPU_] |644| 
        MOVZ      AR6,AR4               ; [CPU_] |644| 
        MOVL      XAR3,#_SpecialPara+29 ; [CPU_U] |644| 
        MOVL      XAR0,#8               ; [CPU_] |644| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |644| 
        MOVL      XAR4,XAR3             ; [CPU_] |644| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |644| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |644| 
        ; call occurs [#_InsertScibBufStr] ; [] |644| 
        MOVL      XAR0,#8               ; [CPU_] |644| 
        MOVZ      AR6,AL                ; [CPU_] |644| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |644| 
        MOVL      XAR0,#8               ; [CPU_] |644| 
        ADD       ACC,AR6               ; [CPU_] |644| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |644| 
$C$L89:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 647,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |647| 
        ADD       AR4,#-193             ; [CPU_] |647| 
        MOVL      XAR3,#$C$FSL43        ; [CPU_U] |647| 
        MOVL      XAR0,#8               ; [CPU_] |647| 
        MOVU      ACC,AR4               ; [CPU_] |647| 
        MOVL      *-SP[2],ACC           ; [CPU_] |647| 
        MOVL      XAR4,XAR3             ; [CPU_] |647| 
        MOVB      AL,#10                ; [CPU_] |647| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |647| 
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$285, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |647| 
        ; call occurs [#_InsertScibBufStr] ; [] |647| 
        MOVL      XAR0,#8               ; [CPU_] |647| 
        MOVZ      AR6,AL                ; [CPU_] |647| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |647| 
        MOVL      XAR0,#8               ; [CPU_] |647| 
        ADD       ACC,AR6               ; [CPU_] |647| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 648,column 5,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |648| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 649,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |649| 
        ADD       AR4,#-208             ; [CPU_] |649| 
        MOVB      AL,#1                 ; [CPU_] |649| 
        ADD       AL,AR1                ; [CPU_] |649| 
        MOVZ      AR6,AL                ; [CPU_] |649| 
        MOVU      ACC,AR4               ; [CPU_] |649| 
        ADD       ACC,AR1               ; [CPU_] |649| 
        MOVL      XAR4,ACC              ; [CPU_] |649| 
        MOVZ      AR1,AR6               ; [CPU_] |649| 
        MOVB      *+XAR4[0],#13,UNC     ; [CPU_] |649| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 650,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |650| 
        ADD       AR4,#-208             ; [CPU_] |650| 
        MOVB      AL,#1                 ; [CPU_] |650| 
        ADD       AL,AR1                ; [CPU_] |650| 
        MOVZ      AR6,AL                ; [CPU_] |650| 
        MOVU      ACC,AR4               ; [CPU_] |650| 
        ADD       ACC,AR1               ; [CPU_] |650| 
        MOVL      XAR4,ACC              ; [CPU_] |650| 
        MOVZ      AR1,AR6               ; [CPU_] |650| 
        MOVB      *+XAR4[0],#10,UNC     ; [CPU_] |650| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 651,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |651| 
        ADD       AR4,#-208             ; [CPU_] |651| 
        MOVB      AL,#1                 ; [CPU_] |651| 
        ADD       AL,AR1                ; [CPU_] |651| 
        MOVZ      AR6,AL                ; [CPU_] |651| 
        MOVU      ACC,AR4               ; [CPU_] |651| 
        ADD       ACC,AR1               ; [CPU_] |651| 
        MOVL      XAR4,ACC              ; [CPU_] |651| 
        MOVZ      AR1,AR6               ; [CPU_] |651| 
        MOV       *+XAR4[0],#0          ; [CPU_] |651| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 652,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |652| 
        ADD       AR4,#-193             ; [CPU_] |652| 
        MOVU      ACC,AR4               ; [CPU_] |652| 
        MOVZ      AR4,SP                ; [CPU_] |652| 
        ADD       AR4,#-208             ; [CPU_] |652| 
        MOVL      XAR0,#8               ; [CPU_] |652| 
        MOVL      *-SP[2],ACC           ; [CPU_] |652| 
        MOVZ      AR4,AR4               ; [CPU_] |652| 
        MOV       AL,AR1                ; [CPU_] |652| 
        MOVL      XAR5,*+FP[AR0]        ; [CPU_] |652| 
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$286, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |652| 
        ; call occurs [#_InsertScibBufStr] ; [] |652| 
        MOVL      XAR0,#8               ; [CPU_] |652| 
        MOVZ      AR6,AL                ; [CPU_] |652| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,*+FP[AR0]         ; [CPU_] |652| 
        MOVL      XAR0,#8               ; [CPU_] |652| 
        ADD       ACC,AR6               ; [CPU_] |652| 
        MOVL      *+FP[AR0],ACC         ; [CPU_] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 654,column 5,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |654| 
        ADD       AR4,#-193             ; [CPU_] |654| 
        MOVL      XAR0,#8               ; [CPU_] 
        MOV       AL,*+FP[AR0]          ; [CPU_] 
        SUB       AL,AR4                ; [CPU_] |654| 
        MOVZ      AR4,SP                ; [CPU_] |654| 
        ADD       AR4,#-193             ; [CPU_] |654| 
        MOVZ      AR4,AR4               ; [CPU_] |654| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$287, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |654| 
        ; call occurs [#_WritePortSCIB] ; [] |654| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 655,column 5,is_stmt,isa 0
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_name("_ShowMachineMessageToScib")
	.dwattr $C$DW$288, DW_AT_TI_call

        LCR       #_ShowMachineMessageToScib ; [CPU_] |655| 
        ; call occurs [#_ShowMachineMessageToScib] ; [] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 656,column 5,is_stmt,isa 0
        B         $C$L91,UNC            ; [CPU_] |656| 
        ; branch occurs ; [] |656| 
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 620,column 4,is_stmt,isa 0
$C$DW$289	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$289, DW_AT_low_pc(0x00)
	.dwattr $C$DW$289, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$289, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |620| 
        ; call occurs [#_CPU_SR_Save] ; [] |620| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 621,column 4,is_stmt,isa 0
        MOVW      DP,#_bCls             ; [CPU_U] 
        MOV       @_bCls,#0             ; [CPU_] |621| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 622,column 4,is_stmt,isa 0
$C$DW$290	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$290, DW_AT_low_pc(0x00)
	.dwattr $C$DW$290, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$290, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |622| 
        ; call occurs [#_CPU_SR_Restore] ; [] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 623,column 4,is_stmt,isa 0
$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("_CLS")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #_CLS                 ; [CPU_] |623| 
        ; call occurs [#_CLS] ; [] |623| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 794,column 1,is_stmt,isa 0
        ADD       SP,#-212              ; [CPU_] 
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
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$218, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$218, DW_AT_TI_end_line(0x31a)
	.dwattr $C$DW$218, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$218

	.sect	".text"
	.clink
	.global	_ShowPrecision

$C$DW$293	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$293, DW_AT_name("ShowPrecision")
	.dwattr $C$DW$293, DW_AT_low_pc(_ShowPrecision)
	.dwattr $C$DW$293, DW_AT_high_pc(0x00)
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_ShowPrecision")
	.dwattr $C$DW$293, DW_AT_external
	.dwattr $C$DW$293, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$293, DW_AT_TI_begin_line(0x31e)
	.dwattr $C$DW$293, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$293, DW_AT_TI_max_frame_size(-212)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 799,column 1,is_stmt,address _ShowPrecision,isa 0

	.dwfde $C$DW$CIE, _ShowPrecision
;----------------------------------------------------------------------
; 798 | void ShowPrecision(void)                                               
; 800 | char temp_SCIB[SCIBTXMAINBUFSIZE+10];  // 200                          
; 801 | char *temp_table,*pStr;                                                
; 802 | char tmpstr[15];                                                       
; 804 | int i;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowPrecision                FR SIZE: 210           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 205 Auto,  2 SOE     *
;***************************************************************

_ShowPrecision:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADD       SP,#208               ; [CPU_] 
	.dwcfi	cfa_offset, -212
;* AR4   assigned to _temp_table
$C$DW$294	.dwtag  DW_TAG_variable
	.dwattr $C$DW$294, DW_AT_name("temp_table")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_temp_table")
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$294, DW_AT_location[DW_OP_reg12]

;* AR1   assigned to _pStr
$C$DW$295	.dwtag  DW_TAG_variable
	.dwattr $C$DW$295, DW_AT_name("pStr")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_pStr")
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$295, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _i
$C$DW$296	.dwtag  DW_TAG_variable
	.dwattr $C$DW$296, DW_AT_name("i")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$296, DW_AT_location[DW_OP_reg0]

$C$DW$297	.dwtag  DW_TAG_variable
	.dwattr $C$DW$297, DW_AT_name("temp_SCIB")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_temp_SCIB")
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$245)
	.dwattr $C$DW$297, DW_AT_location[DW_OP_breg20 -192]

$C$DW$298	.dwtag  DW_TAG_variable
	.dwattr $C$DW$298, DW_AT_name("tmpstr")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_tmpstr")
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$298, DW_AT_location[DW_OP_breg20 -207]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 806,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 806 | pStr = temp_SCIB;                                                      
; 807 | temp_table="wantlen="; //预定长度                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |806| 
        ADD       AR4,#-192             ; [CPU_] |806| 
        MOVZ      AR1,AR4               ; [CPU_] |806| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 808,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 808 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,8); // 保存 temp_t
;     | able 的字符, 有边界检测                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |808| 
        ADD       AR4,#-192             ; [CPU_] |808| 
        MOVU      ACC,AR4               ; [CPU_] |808| 
        MOVL      XAR5,XAR1             ; [CPU_] |808| 
        MOVL      XAR4,#$C$FSL44        ; [CPU_U] |808| 
        MOVL      *-SP[2],ACC           ; [CPU_] |808| 
        MOVB      AL,#8                 ; [CPU_] |808| 
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$299, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |808| 
        ; call occurs [#_InsertScibBufStr] ; [] |808| 
        MOVZ      AR6,AL                ; [CPU_] |808| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |808| 
        ADD       ACC,AR6               ; [CPU_] |808| 
        MOVL      XAR1,ACC              ; [CPU_] |808| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 809,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 809 | i = InsertFloatToStr(tmpstr,CutterValue_fix.XY_Factor.xvalue.range.floa
;     | ttype); //预定长度                                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |809| 
        ADD       AR4,#-207             ; [CPU_] |809| 
        MOVW      DP,#_CutterValue_fix+44 ; [CPU_U] 
        MOV32     R0H,@_CutterValue_fix+44 ; [CPU_] |809| 
        MOVZ      AR4,AR4               ; [CPU_] |809| 
$C$DW$300	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$300, DW_AT_low_pc(0x00)
	.dwattr $C$DW$300, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$300, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |809| 
        ; call occurs [#_InsertFloatToStr] ; [] |809| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 810,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 810 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的
;     | 字符, 有边界检测                                                
; 811 | temp_table=",reallen="; //实测长度                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |810| 
        ADD       AR4,#-192             ; [CPU_] |810| 
        MOVZ      AR6,AR4               ; [CPU_] |810| 
        MOVZ      AR4,SP                ; [CPU_] |810| 
        ADD       AR4,#-207             ; [CPU_] |810| 
        MOVL      XAR5,XAR1             ; [CPU_] |810| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |810| 
        MOVZ      AR4,AR4               ; [CPU_] |810| 
$C$DW$301	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$301, DW_AT_low_pc(0x00)
	.dwattr $C$DW$301, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$301, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |810| 
        ; call occurs [#_InsertScibBufStr] ; [] |810| 
        MOVZ      AR6,AL                ; [CPU_] |810| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |810| 
        ADD       ACC,AR6               ; [CPU_] |810| 
        MOVL      XAR1,ACC              ; [CPU_] |810| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 812,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 812 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,9); // 保存 temp_t
;     | able 的字符, 有边界检测                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |812| 
        ADD       AR4,#-192             ; [CPU_] |812| 
        MOVL      XAR5,XAR1             ; [CPU_] |812| 
        MOVU      ACC,AR4               ; [CPU_] |812| 
        MOVL      *-SP[2],ACC           ; [CPU_] |812| 
        MOVL      XAR4,#$C$FSL45        ; [CPU_U] |812| 
        MOVB      AL,#9                 ; [CPU_] |812| 
$C$DW$302	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$302, DW_AT_low_pc(0x00)
	.dwattr $C$DW$302, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$302, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |812| 
        ; call occurs [#_InsertScibBufStr] ; [] |812| 
        MOVZ      AR6,AL                ; [CPU_] |812| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |812| 
        ADD       ACC,AR6               ; [CPU_] |812| 
        MOVL      XAR1,ACC              ; [CPU_] |812| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 813,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 813 | i = InsertFloatToStr(tmpstr,CutterValue_fix.XY_Factor.xvalue.paravalue.
;     | floattype); //挡獬                                                   
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |813| 
        ADD       AR4,#-207             ; [CPU_] |813| 
        MOVW      DP,#_CutterValue_fix+42 ; [CPU_U] 
        MOV32     R0H,@_CutterValue_fix+42 ; [CPU_] |813| 
        MOVZ      AR4,AR4               ; [CPU_] |813| 
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$303, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |813| 
        ; call occurs [#_InsertFloatToStr] ; [] |813| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 814,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 814 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的
;     | 字符, 有边界检测                                                
; 815 | temp_table=",Precision="; //精度                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |814| 
        ADD       AR4,#-192             ; [CPU_] |814| 
        MOVZ      AR6,AR4               ; [CPU_] |814| 
        MOVZ      AR4,SP                ; [CPU_] |814| 
        ADD       AR4,#-207             ; [CPU_] |814| 
        MOVL      XAR5,XAR1             ; [CPU_] |814| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |814| 
        MOVZ      AR4,AR4               ; [CPU_] |814| 
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$304, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |814| 
        ; call occurs [#_InsertScibBufStr] ; [] |814| 
        MOVZ      AR6,AL                ; [CPU_] |814| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |814| 
        ADD       ACC,AR6               ; [CPU_] |814| 
        MOVL      XAR1,ACC              ; [CPU_] |814| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 816,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 816 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,11); // 保存 temp_
;     | table 的字符, 有边界检测                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |816| 
        ADD       AR4,#-192             ; [CPU_] |816| 
        MOVU      ACC,AR4               ; [CPU_] |816| 
        MOVL      XAR4,#$C$FSL38        ; [CPU_U] |816| 
        MOVL      *-SP[2],ACC           ; [CPU_] |816| 
        MOVL      XAR5,XAR1             ; [CPU_] 
        MOVB      AL,#11                ; [CPU_] |816| 
$C$DW$305	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$305, DW_AT_low_pc(0x00)
	.dwattr $C$DW$305, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$305, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |816| 
        ; call occurs [#_InsertScibBufStr] ; [] |816| 
        MOVZ      AR6,AL                ; [CPU_] |816| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |816| 
        ADD       ACC,AR6               ; [CPU_] |816| 
        MOVL      XAR1,ACC              ; [CPU_] |816| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 817,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 817 | i = InsertFloatToStr(tmpstr,Precision); //精度                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |817| 
        ADD       AR4,#-207             ; [CPU_] |817| 
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R0H,@_Precision       ; [CPU_] |817| 
        MOVZ      AR4,AR4               ; [CPU_] |817| 
$C$DW$306	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$306, DW_AT_low_pc(0x00)
	.dwattr $C$DW$306, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$306, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |817| 
        ; call occurs [#_InsertFloatToStr] ; [] |817| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 818,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 818 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的
;     | 字符, 有边界检测                                                
; 819 | temp_table=",Filefactor="; //步长因子                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |818| 
        ADD       AR4,#-192             ; [CPU_] |818| 
        MOVZ      AR6,AR4               ; [CPU_] |818| 
        MOVZ      AR4,SP                ; [CPU_] |818| 
        ADD       AR4,#-207             ; [CPU_] |818| 
        MOVL      XAR5,XAR1             ; [CPU_] |818| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |818| 
        MOVZ      AR4,AR4               ; [CPU_] |818| 
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$307, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |818| 
        ; call occurs [#_InsertScibBufStr] ; [] |818| 
        MOVZ      AR6,AL                ; [CPU_] |818| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |818| 
        ADD       ACC,AR6               ; [CPU_] |818| 
        MOVL      XAR1,ACC              ; [CPU_] |818| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 820,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 820 | pStr += InsertScibBufStr(temp_table,pStr,temp_SCIB,12); // 保存 temp_
;     | table 的字符, 有边界检测                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |820| 
        ADD       AR4,#-192             ; [CPU_] |820| 
        MOVU      ACC,AR4               ; [CPU_] |820| 
        MOVL      XAR5,XAR1             ; [CPU_] |820| 
        MOVL      *-SP[2],ACC           ; [CPU_] |820| 
        MOVL      XAR4,#$C$FSL39        ; [CPU_U] |820| 
        MOVB      AL,#12                ; [CPU_] |820| 
$C$DW$308	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$308, DW_AT_low_pc(0x00)
	.dwattr $C$DW$308, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$308, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |820| 
        ; call occurs [#_InsertScibBufStr] ; [] |820| 
        MOVZ      AR6,AL                ; [CPU_] |820| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |820| 
        ADD       ACC,AR6               ; [CPU_] |820| 
        MOVL      XAR1,ACC              ; [CPU_] |820| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 821,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 821 | i = InsertFloatToStr(tmpstr,Filefactor); //步长因子                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |821| 
        ADD       AR4,#-207             ; [CPU_] |821| 
        MOVW      DP,#_m_Para+4         ; [CPU_U] 
        MOV32     R0H,@_m_Para+4        ; [CPU_] |821| 
        MOVZ      AR4,AR4               ; [CPU_] |821| 
$C$DW$309	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$309, DW_AT_low_pc(0x00)
	.dwattr $C$DW$309, DW_AT_name("_InsertFloatToStr")
	.dwattr $C$DW$309, DW_AT_TI_call

        LCR       #_InsertFloatToStr    ; [CPU_] |821| 
        ; call occurs [#_InsertFloatToStr] ; [] |821| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 822,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 822 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 tmpstr 的
;     | 字, 有边缂觳�                                                   
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |822| 
        ADD       AR4,#-192             ; [CPU_] |822| 
        MOVZ      AR6,AR4               ; [CPU_] |822| 
        MOVZ      AR4,SP                ; [CPU_] |822| 
        ADD       AR4,#-207             ; [CPU_] |822| 
        MOVL      XAR5,XAR1             ; [CPU_] |822| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |822| 
        MOVZ      AR4,AR4               ; [CPU_] |822| 
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$310, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |822| 
        ; call occurs [#_InsertScibBufStr] ; [] |822| 
        MOVZ      AR6,AL                ; [CPU_] |822| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |822| 
        ADD       ACC,AR6               ; [CPU_] |822| 
        MOVL      XAR1,ACC              ; [CPU_] |822| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 824,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 824 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |824| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 825,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 825 | tmpstr[i++] = 0x0d;  // 回车                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |825| 
        ADD       AR4,#-207             ; [CPU_] |825| 
        MOVZ      AR7,AL                ; [CPU_] |825| 
        MOVZ      AR4,AR4               ; [CPU_] |825| 
        MOVB      AL,#1                 ; [CPU_] |825| 
        ADD       AL,AR7                ; [CPU_] |825| 
        MOVZ      AR6,AL                ; [CPU_] |825| 
        MOVL      ACC,XAR4              ; [CPU_] |825| 
        ADD       ACC,AR7               ; [CPU_] |825| 
        MOVL      XAR4,ACC              ; [CPU_] |825| 
        MOV       AL,AR6                ; [CPU_] |825| 
        MOVB      *+XAR4[0],#13,UNC     ; [CPU_] |825| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 826,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 826 | tmpstr[i++] = 0x0a;                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |826| 
        ADD       AR4,#-207             ; [CPU_] |826| 
        MOVZ      AR7,AL                ; [CPU_] |826| 
        MOVZ      AR4,AR4               ; [CPU_] |826| 
        MOVB      AL,#1                 ; [CPU_] |826| 
        ADD       AL,AR7                ; [CPU_] |826| 
        MOVZ      AR6,AL                ; [CPU_] |826| 
        MOVL      ACC,XAR4              ; [CPU_] |826| 
        ADD       ACC,AR7               ; [CPU_] |826| 
        MOVL      XAR4,ACC              ; [CPU_] |826| 
        MOV       AL,AR6                ; [CPU_] |826| 
        MOVB      *+XAR4[0],#10,UNC     ; [CPU_] |826| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 827,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 827 | tmpstr[i++] = 0;                                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |827| 
        ADD       AR4,#-207             ; [CPU_] |827| 
        MOVZ      AR7,AL                ; [CPU_] |827| 
        MOVZ      AR4,AR4               ; [CPU_] |827| 
        MOVB      AL,#1                 ; [CPU_] |827| 
        ADD       AL,AR7                ; [CPU_] |827| 
        MOVZ      AR6,AL                ; [CPU_] |827| 
        MOVL      ACC,XAR4              ; [CPU_] |827| 
        ADD       ACC,AR7               ; [CPU_] |827| 
        MOVL      XAR4,ACC              ; [CPU_] |827| 
        MOV       AL,AR6                ; [CPU_] |827| 
        MOV       *+XAR4[0],#0          ; [CPU_] |827| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 828,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 828 | pStr += InsertScibBufStr(tmpstr,pStr,temp_SCIB,i); // 保存 temp_table
;     |  的字符, 有边界检测                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |828| 
        ADD       AR4,#-192             ; [CPU_] |828| 
        MOVZ      AR6,AR4               ; [CPU_] |828| 
        MOVZ      AR4,SP                ; [CPU_] |828| 
        ADD       AR4,#-207             ; [CPU_] |828| 
        MOVL      XAR5,XAR1             ; [CPU_] |828| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |828| 
        MOVZ      AR4,AR4               ; [CPU_] |828| 
$C$DW$311	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$311, DW_AT_low_pc(0x00)
	.dwattr $C$DW$311, DW_AT_name("_InsertScibBufStr")
	.dwattr $C$DW$311, DW_AT_TI_call

        LCR       #_InsertScibBufStr    ; [CPU_] |828| 
        ; call occurs [#_InsertScibBufStr] ; [] |828| 
        MOVZ      AR6,AL                ; [CPU_] |828| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR1              ; [CPU_] |828| 
        ADD       ACC,AR6               ; [CPU_] |828| 
        MOVL      XAR1,ACC              ; [CPU_] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 829,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 829 | WritePortSCIB((char *)temp_SCIB,pStr-temp_SCIB); //交互显示        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |829| 
        ADD       AR4,#-192             ; [CPU_] |829| 
        MOV       AL,AR1                ; [CPU_] 
        SUB       AL,AR4                ; [CPU_] |829| 
        MOVZ      AR4,SP                ; [CPU_] |829| 
        ADD       AR4,#-192             ; [CPU_] |829| 
        MOVZ      AR4,AR4               ; [CPU_] |829| 
$C$DW$312	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$312, DW_AT_low_pc(0x00)
	.dwattr $C$DW$312, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$312, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |829| 
        ; call occurs [#_WritePortSCIB] ; [] |829| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 830,column 1,is_stmt,isa 0
        ADD       SP,#-208              ; [CPU_] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$313	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$313, DW_AT_low_pc(0x00)
	.dwattr $C$DW$313, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$293, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$293, DW_AT_TI_end_line(0x33e)
	.dwattr $C$DW$293, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$293

	.sect	".text"
	.clink
	.global	_ShowKeyToSCIB

$C$DW$314	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$314, DW_AT_name("ShowKeyToSCIB")
	.dwattr $C$DW$314, DW_AT_low_pc(_ShowKeyToSCIB)
	.dwattr $C$DW$314, DW_AT_high_pc(0x00)
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_ShowKeyToSCIB")
	.dwattr $C$DW$314, DW_AT_external
	.dwattr $C$DW$314, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$314, DW_AT_TI_begin_line(0x342)
	.dwattr $C$DW$314, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$314, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 835,column 1,is_stmt,address _ShowKeyToSCIB,isa 0

	.dwfde $C$DW$CIE, _ShowKeyToSCIB
$C$DW$315	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$315, DW_AT_name("pKey")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_pKey")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_reg12]

$C$DW$316	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$316, DW_AT_name("Port")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_Port")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 834 | void ShowKeyToSCIB(ELEMENT* pKey,int Port)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowKeyToSCIB                FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_ShowKeyToSCIB:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -12
;* AR2   assigned to _pKey
$C$DW$317	.dwtag  DW_TAG_variable
	.dwattr $C$DW$317, DW_AT_name("pKey")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_pKey")
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$317, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _Port
$C$DW$318	.dwtag  DW_TAG_variable
	.dwattr $C$DW$318, DW_AT_name("Port")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_Port")
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$318, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _sp
$C$DW$319	.dwtag  DW_TAG_variable
	.dwattr $C$DW$319, DW_AT_name("sp")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_sp")
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$319, DW_AT_location[DW_OP_reg12]

;* AR3   assigned to _bKeyShow
$C$DW$320	.dwtag  DW_TAG_variable
	.dwattr $C$DW$320, DW_AT_name("bKeyShow")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_bKeyShow")
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$320, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _bHandleShow
$C$DW$321	.dwtag  DW_TAG_variable
	.dwattr $C$DW$321, DW_AT_name("bHandleShow")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_bHandleShow")
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$321, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 836 | char* sp;                                                              
; 837 | bool bKeyShow,bHandleShow;                                             
; 838 | //char str[2];                                                         
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |835| 
        MOVL      XAR2,XAR4             ; [CPU_] |835| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 839,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 839 | bKeyShow = 0;                                                          
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |839| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 840,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 840 | bHandleShow = 0;                                                       
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |840| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 841,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 841 | if(LastKeyValue_show.keyvalue != pKey->keyvalue)                       
;----------------------------------------------------------------------
        MOVW      DP,#_LastKeyValue_show+1 ; [CPU_U] 
        MOV       AH,*+XAR2[1]          ; [CPU_] |841| 
        CMP       AH,@_LastKeyValue_show+1 ; [CPU_] |841| 
        B         $C$L92,EQ             ; [CPU_] |841| 
        ; branchcc occurs ; [] |841| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 843,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 843 | LastKeyValue_show.keyvalue = pKey->keyvalue;                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR2[1]          ; [CPU_] |843| 
        MOV       @_LastKeyValue_show+1,AL ; [CPU_] |843| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 844,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 844 | bKeyShow = 1;                                                          
;----------------------------------------------------------------------
        MOVB      XAR3,#1               ; [CPU_] |844| 
$C$L92:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 846,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 846 | if(labs(LastKeyValue_show.handlex - pKey->handlex)>15 ) //x手柄      
;----------------------------------------------------------------------
        MOV       AL,@_LastKeyValue_show+2 ; [CPU_] |846| 
        SETC      SXM                   ; [CPU_] 
        MOVB      XAR7,#16              ; [CPU_] |846| 
        SUB       AL,*+XAR2[2]          ; [CPU_] |846| 
        MOV       ACC,AL                ; [CPU_] |846| 
        ABS       ACC                   ; [CPU_] |846| 
        CMPL      ACC,XAR7              ; [CPU_] |846| 
        B         $C$L93,LT             ; [CPU_] |846| 
        ; branchcc occurs ; [] |846| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 848,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 848 | LastKeyValue_show.handlex = pKey->handlex;                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR2[2]          ; [CPU_] |848| 
        MOV       @_LastKeyValue_show+2,AL ; [CPU_] |848| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 849,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 849 | bHandleShow = 1;                                                       
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |849| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 851,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 851 | if(labs(LastKeyValue_show.handley - pKey->handley)>15 ) //Y手柄      
;----------------------------------------------------------------------
        MOV       AL,@_LastKeyValue_show+3 ; [CPU_] |851| 
        SUB       AL,*+XAR2[3]          ; [CPU_] |851| 
        MOV       ACC,AL                ; [CPU_] |851| 
        ABS       ACC                   ; [CPU_] |851| 
        CMPL      ACC,XAR7              ; [CPU_] |851| 
        B         $C$L94,LT             ; [CPU_] |851| 
        ; branchcc occurs ; [] |851| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 853,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 853 | LastKeyValue_show.handley = pKey->handley;                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR2[3]          ; [CPU_] |853| 
        MOV       @_LastKeyValue_show+3,AL ; [CPU_] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 854,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 854 | bHandleShow = 1;                                                       
; 856 | //-------------------display-----used in SCIB----------------------    
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |854| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 857,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 857 | if(bKeyShow || bHandleShow)                                            
;----------------------------------------------------------------------
        MOV       AH,AR1                ; [CPU_] 
        OR        AH,AR3                ; [CPU_] |857| 
        B         $C$L100,EQ            ; [CPU_] |857| 
        ; branchcc occurs ; [] |857| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 859,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 859 | if(Port == SERIAL_C)            sp = "C:";                             
; 860 | else if(Port == SERIAL_A)       sp = "A:";                             
; 861 | else                                            sp = "B:";             
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        CMPB      AL,#1                 ; [CPU_] |859| 
        B         $C$L95,NEQ            ; [CPU_] |859| 
        ; branchcc occurs ; [] |859| 
        MOVL      XAR4,#$C$FSL46        ; [CPU_U] |859| 
        B         $C$L97,UNC            ; [CPU_] |859| 
        ; branch occurs ; [] |859| 
$C$L95:    
        CMPB      AL,#3                 ; [CPU_] |859| 
        B         $C$L96,NEQ            ; [CPU_] |859| 
        ; branchcc occurs ; [] |859| 
        MOVL      XAR4,#$C$FSL47        ; [CPU_U] |859| 
        B         $C$L97,UNC            ; [CPU_] |859| 
        ; branch occurs ; [] |859| 
$C$L96:    
        MOVL      XAR4,#$C$FSL48        ; [CPU_U] |859| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 862,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 862 | WritePortSCIB(sp,2); //交互显示                                    
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |862| 
$C$DW$322	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_name("_WritePortSCIB")
	.dwattr $C$DW$322, DW_AT_TI_call

        LCR       #_WritePortSCIB       ; [CPU_] |862| 
        ; call occurs [#_WritePortSCIB] ; [] |862| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 863,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 863 | if(bKeyShow)                                                           
; 865 |         ssprintf("key:%hX",pKey->keyvalue);                            
; 867 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] 
        B         $C$L98,NEQ            ; [CPU_] |863| 
        ; branchcc occurs ; [] |863| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 869,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 869 | ssprintf("key:    ");                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL49        ; [CPU_U] |869| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |869| 
$C$DW$323	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$323, DW_AT_low_pc(0x00)
	.dwattr $C$DW$323, DW_AT_name("_ssprintf")
	.dwattr $C$DW$323, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |869| 
        ; call occurs [#_ssprintf] ; [] |869| 
        B         $C$L99,UNC            ; [CPU_] |869| 
        ; branch occurs ; [] |869| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 865,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL50        ; [CPU_U] |865| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |865| 
        MOV       AL,*+XAR2[1]          ; [CPU_] |865| 
        MOV       *-SP[3],AL            ; [CPU_] |865| 
$C$DW$324	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$324, DW_AT_low_pc(0x00)
	.dwattr $C$DW$324, DW_AT_name("_ssprintf")
	.dwattr $C$DW$324, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |865| 
        ; call occurs [#_ssprintf] ; [] |865| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 871,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 871 | if(bHandleShow)                                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L100,EQ            ; [CPU_] |871| 
        ; branchcc occurs ; [] |871| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 873,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 873 | ssprintf(";x=%hX,y=%hX",pKey->handlex,pKey->handley);                  
; 876 | //-------------换行-----------------                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL51        ; [CPU_U] |873| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |873| 
        MOV       AL,*+XAR2[2]          ; [CPU_] |873| 
        MOV       *-SP[3],AL            ; [CPU_] |873| 
        MOV       AL,*+XAR2[3]          ; [CPU_] |873| 
        MOV       *-SP[4],AL            ; [CPU_] |873| 
$C$DW$325	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$325, DW_AT_low_pc(0x00)
	.dwattr $C$DW$325, DW_AT_name("_ssprintf")
	.dwattr $C$DW$325, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |873| 
        ; call occurs [#_ssprintf] ; [] |873| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 877,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 877 | if(bKeyShow || bHandleShow)                                            
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        OR        AL,AR3                ; [CPU_] |877| 
        B         $C$L101,EQ            ; [CPU_] |877| 
        ; branchcc occurs ; [] |877| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 879,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 879 | ssprintf("\n");                                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL52        ; [CPU_U] |879| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |879| 
$C$DW$326	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$326, DW_AT_low_pc(0x00)
	.dwattr $C$DW$326, DW_AT_name("_ssprintf")
	.dwattr $C$DW$326, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |879| 
        ; call occurs [#_ssprintf] ; [] |879| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 883,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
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
$C$DW$327	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$327, DW_AT_low_pc(0x00)
	.dwattr $C$DW$327, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$314, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$314, DW_AT_TI_end_line(0x373)
	.dwattr $C$DW$314, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$314

	.sect	".text"
	.clink
	.global	_errorshow_SCIC

$C$DW$328	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$328, DW_AT_name("errorshow_SCIC")
	.dwattr $C$DW$328, DW_AT_low_pc(_errorshow_SCIC)
	.dwattr $C$DW$328, DW_AT_high_pc(0x00)
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_errorshow_SCIC")
	.dwattr $C$DW$328, DW_AT_external
	.dwattr $C$DW$328, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$328, DW_AT_TI_begin_line(0x376)
	.dwattr $C$DW$328, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$328, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 887,column 1,is_stmt,address _errorshow_SCIC,isa 0

	.dwfde $C$DW$CIE, _errorshow_SCIC
$C$DW$329	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$329, DW_AT_name("stx")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_stx")
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$329, DW_AT_location[DW_OP_reg12]

$C$DW$330	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$330, DW_AT_name("no")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$330, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 886 | void errorshow_SCIC(char* stx,unsigned int no) // 原始调用         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _errorshow_SCIC               FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 28 Auto,  2 SOE     *
;***************************************************************

_errorshow_SCIC:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#28                ; [CPU_U] 
	.dwcfi	cfa_offset, -32
;* AR6   assigned to _no
$C$DW$331	.dwtag  DW_TAG_variable
	.dwattr $C$DW$331, DW_AT_name("no")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$331, DW_AT_location[DW_OP_reg16]

;* AR1   assigned to _i
$C$DW$332	.dwtag  DW_TAG_variable
	.dwattr $C$DW$332, DW_AT_name("i")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$332, DW_AT_location[DW_OP_reg6]

;* AR7   assigned to _sp
$C$DW$333	.dwtag  DW_TAG_variable
	.dwattr $C$DW$333, DW_AT_name("sp")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_sp")
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$333, DW_AT_location[DW_OP_reg18]

$C$DW$334	.dwtag  DW_TAG_variable
	.dwattr $C$DW$334, DW_AT_name("str")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$246)
	.dwattr $C$DW$334, DW_AT_location[DW_OP_breg20 -28]

;----------------------------------------------------------------------
; 888 | int i;                                                                 
; 889 | char str[28];                                                          
; 890 | char *sp;                                                              
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |887| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 892,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 892 | if(!bManualPannel)  // 485 通信                                      
; 894 |         return; // 485 通信 则返回                                
;----------------------------------------------------------------------
        MOVW      DP,#_bManualPannel    ; [CPU_U] 
        MOV       AH,@_bManualPannel    ; [CPU_] |892| 
        B         $C$L104,EQ            ; [CPU_] |892| 
        ; branchcc occurs ; [] |892| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 896,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 896 | for(i=0;i<20;i++)                                                      
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |896| 
        MOV       AH,AR1                ; [CPU_] |896| 
        CMPB      AH,#20                ; [CPU_] |896| 
        B         $C$L103,GEQ           ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
        SETC      SXM                   ; [CPU_] 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 898,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 898 | str[i] = stx[i];                                                       
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |898| 
        MOVL      ACC,XAR4              ; [CPU_] |898| 
        ADD       ACC,AR1               ; [CPU_] |898| 
        SUBB      XAR5,#28              ; [CPU_U] |898| 
        MOVL      XAR7,ACC              ; [CPU_] |898| 
        MOVU      ACC,AR5               ; [CPU_] |898| 
        ADD       ACC,AR1               ; [CPU_] |898| 
        MOVL      XAR5,ACC              ; [CPU_] |898| 
        MOV       AH,*XAR7              ; [CPU_] |898| 
        MOV       *+XAR5[0],AH          ; [CPU_] |898| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 899,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 899 | if(str[i] == 0) break;                                                 
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |899| 
        SUBB      XAR5,#28              ; [CPU_U] |899| 
        MOVU      ACC,AR5               ; [CPU_] |899| 
        ADD       ACC,AR1               ; [CPU_] |899| 
        MOVL      XAR5,ACC              ; [CPU_] |899| 
        MOV       AH,*+XAR5[0]          ; [CPU_] |899| 
        B         $C$L103,EQ            ; [CPU_] |899| 
        ; branchcc occurs ; [] |899| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 896,column 15,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |896| 
        MOV       AH,AR1                ; [CPU_] |896| 
        CMPB      AH,#20                ; [CPU_] |896| 
        B         $C$L102,LT            ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 901,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 901 | sp = IntConvertToStr(no);                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |901| 
$C$DW$335	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$335, DW_AT_low_pc(0x00)
	.dwattr $C$DW$335, DW_AT_name("_IntConvertToStr")
	.dwattr $C$DW$335, DW_AT_TI_call

        LCR       #_IntConvertToStr     ; [CPU_] |901| 
        ; call occurs [#_IntConvertToStr] ; [] |901| 
        MOVL      XAR7,XAR4             ; [CPU_] |901| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 902,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 902 | str[i++] = sp[0];                                                      
;----------------------------------------------------------------------
        MOVZ      AR6,AR1               ; [CPU_] |902| 
        MOVZ      AR4,SP                ; [CPU_] |902| 
        MOVB      AL,#1                 ; [CPU_] |902| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR6                ; [CPU_] |902| 
        SUBB      XAR4,#28              ; [CPU_U] |902| 
        MOVZ      AR1,AL                ; [CPU_] |902| 
        MOVU      ACC,AR4               ; [CPU_] |902| 
        ADD       ACC,AR6               ; [CPU_] |902| 
        MOVL      XAR4,ACC              ; [CPU_] |902| 
        MOV       AL,*XAR7              ; [CPU_] |902| 
        MOV       *+XAR4[0],AL          ; [CPU_] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 903,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 903 | str[i++] = sp[1];                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |903| 
        MOVB      AL,#1                 ; [CPU_] |903| 
        ADD       AL,AR1                ; [CPU_] |903| 
        SUBB      XAR4,#28              ; [CPU_U] |903| 
        MOVZ      AR6,AL                ; [CPU_] |903| 
        MOVU      ACC,AR4               ; [CPU_] |903| 
        ADD       ACC,AR1               ; [CPU_] |903| 
        MOVL      XAR4,ACC              ; [CPU_] |903| 
        MOV       PL,*+XAR7[1]          ; [CPU_] |903| 
        MOVZ      AR1,AR6               ; [CPU_] |903| 
        MOV       *+XAR4[0],P           ; [CPU_] |903| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 904,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 904 | str[i++] = sp[2];                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |904| 
        MOVB      AL,#1                 ; [CPU_] |904| 
        ADD       AL,AR1                ; [CPU_] |904| 
        SUBB      XAR4,#28              ; [CPU_U] |904| 
        MOVZ      AR6,AL                ; [CPU_] |904| 
        MOVU      ACC,AR4               ; [CPU_] |904| 
        ADD       ACC,AR1               ; [CPU_] |904| 
        MOVL      XAR4,ACC              ; [CPU_] |904| 
        MOV       PL,*+XAR7[2]          ; [CPU_] |904| 
        MOVZ      AR1,AR6               ; [CPU_] |904| 
        MOV       *+XAR4[0],P           ; [CPU_] |904| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 905,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 905 | str[i++] = sp[3];                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |905| 
        MOVB      AL,#1                 ; [CPU_] |905| 
        ADD       AL,AR1                ; [CPU_] |905| 
        SUBB      XAR4,#28              ; [CPU_U] |905| 
        MOVZ      AR6,AL                ; [CPU_] |905| 
        MOVZ      AR7,*+XAR7[3]         ; [CPU_] |905| 
        MOVU      ACC,AR4               ; [CPU_] |905| 
        ADD       ACC,AR1               ; [CPU_] |905| 
        MOVL      XAR4,ACC              ; [CPU_] |905| 
        MOVZ      AR1,AR6               ; [CPU_] |905| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |905| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 906,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 906 | str[i] = 0;                                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |906| 
        SUBB      XAR4,#28              ; [CPU_U] |906| 
        MOVU      ACC,AR4               ; [CPU_] |906| 
        ADD       ACC,AR1               ; [CPU_] |906| 
        MOVL      XAR4,ACC              ; [CPU_] |906| 
        MOV       *+XAR4[0],#0          ; [CPU_] |906| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 907,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 907 | LCDStrDisplay(str,ROW3,NOSHADOW);       //                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |907| 
        MOVB      AL,#3                 ; [CPU_] |907| 
        MOVB      AH,#0                 ; [CPU_] |907| 
        SUBB      XAR4,#28              ; [CPU_U] |907| 
        MOVZ      AR4,AR4               ; [CPU_] |907| 
$C$DW$336	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$336, DW_AT_low_pc(0x00)
	.dwattr $C$DW$336, DW_AT_name("_LCDStrDisplay")
	.dwattr $C$DW$336, DW_AT_TI_call

        LCR       #_LCDStrDisplay       ; [CPU_] |907| 
        ; call occurs [#_LCDStrDisplay] ; [] |907| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 909,column 1,is_stmt,isa 0
        SUBB      SP,#28                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$328, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$328, DW_AT_TI_end_line(0x38d)
	.dwattr $C$DW$328, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$328

	.sect	".text"
	.clink
	.global	_errorshow_SCIB

$C$DW$338	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$338, DW_AT_name("errorshow_SCIB")
	.dwattr $C$DW$338, DW_AT_low_pc(_errorshow_SCIB)
	.dwattr $C$DW$338, DW_AT_high_pc(0x00)
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_errorshow_SCIB")
	.dwattr $C$DW$338, DW_AT_external
	.dwattr $C$DW$338, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$338, DW_AT_TI_begin_line(0x38f)
	.dwattr $C$DW$338, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$338, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 912,column 1,is_stmt,address _errorshow_SCIB,isa 0

	.dwfde $C$DW$CIE, _errorshow_SCIB
$C$DW$339	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$339, DW_AT_name("sp")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_sp")
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$339, DW_AT_location[DW_OP_reg12]

$C$DW$340	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$340, DW_AT_name("no")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$340, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 911 | void errorshow_SCIB(char* sp,unsigned int no)                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _errorshow_SCIB               FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            5 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_errorshow_SCIB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _sp
$C$DW$341	.dwtag  DW_TAG_variable
	.dwattr $C$DW$341, DW_AT_name("sp")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_sp")
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$341, DW_AT_location[DW_OP_reg12]

;* AL    assigned to _no
$C$DW$342	.dwtag  DW_TAG_variable
	.dwattr $C$DW$342, DW_AT_name("no")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$342, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 914,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 914 | ssprintf("%s%hX\n",sp,no);                                             
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL53        ; [CPU_U] |914| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |914| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |914| 
        MOV       *-SP[5],AL            ; [CPU_] |914| 
$C$DW$343	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$343, DW_AT_low_pc(0x00)
	.dwattr $C$DW$343, DW_AT_name("_ssprintf")
	.dwattr $C$DW$343, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |914| 
        ; call occurs [#_ssprintf] ; [] |914| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 915,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$344	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$344, DW_AT_low_pc(0x00)
	.dwattr $C$DW$344, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$338, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$338, DW_AT_TI_end_line(0x393)
	.dwattr $C$DW$338, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$338

	.sect	".text"
	.clink
	.global	_printf

$C$DW$345	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$345, DW_AT_name("printf")
	.dwattr $C$DW$345, DW_AT_low_pc(_printf)
	.dwattr $C$DW$345, DW_AT_high_pc(0x00)
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$345, DW_AT_external
	.dwattr $C$DW$345, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$345, DW_AT_TI_begin_line(0x398)
	.dwattr $C$DW$345, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$345, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 921,column 1,is_stmt,address _printf,isa 0

	.dwfde $C$DW$CIE, _printf
$C$DW$346	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$346, DW_AT_name("str")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$346, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 920 | void printf(const char * str)// printf Line 向监视口显示信息,1�
;     | ��最多100字符                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _printf                       FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_printf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _str
$C$DW$347	.dwtag  DW_TAG_variable
	.dwattr $C$DW$347, DW_AT_name("str")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$347, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 922,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 922 | ssprintf(str);                                                         
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |922| 
$C$DW$348	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$348, DW_AT_low_pc(0x00)
	.dwattr $C$DW$348, DW_AT_name("_ssprintf")
	.dwattr $C$DW$348, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |922| 
        ; call occurs [#_ssprintf] ; [] |922| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 923,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$349	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$349, DW_AT_low_pc(0x00)
	.dwattr $C$DW$349, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$345, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$345, DW_AT_TI_end_line(0x39b)
	.dwattr $C$DW$345, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$345

	.sect	".text"
	.clink
	.global	_GetByteStr

$C$DW$350	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$350, DW_AT_name("GetByteStr")
	.dwattr $C$DW$350, DW_AT_low_pc(_GetByteStr)
	.dwattr $C$DW$350, DW_AT_high_pc(0x00)
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_GetByteStr")
	.dwattr $C$DW$350, DW_AT_external
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$350, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$350, DW_AT_TI_begin_line(0x39d)
	.dwattr $C$DW$350, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$350, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 926,column 1,is_stmt,address _GetByteStr,isa 0

	.dwfde $C$DW$CIE, _GetByteStr
$C$DW$351	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$351, DW_AT_name("str")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$351, DW_AT_location[DW_OP_reg12]

$C$DW$352	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$352, DW_AT_name("value")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$352, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 925 | int GetByteStr(char *str,U16 value) // Hex                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetByteStr                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetByteStr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _value
$C$DW$353	.dwtag  DW_TAG_variable
	.dwattr $C$DW$353, DW_AT_name("value")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$353, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _i
$C$DW$354	.dwtag  DW_TAG_variable
	.dwattr $C$DW$354, DW_AT_name("i")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$354, DW_AT_location[DW_OP_reg16]

;* PL    assigned to _hv
$C$DW$355	.dwtag  DW_TAG_variable
	.dwattr $C$DW$355, DW_AT_name("hv")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_hv")
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$355, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _lv
$C$DW$356	.dwtag  DW_TAG_variable
	.dwattr $C$DW$356, DW_AT_name("lv")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_lv")
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$356, DW_AT_location[DW_OP_reg18]

;----------------------------------------------------------------------
; 927 | int i;                                                                 
; 928 | int hv,lv;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 931,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 931 | i = 0;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |931| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 932,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 932 | hv = ((value >> 4)&0x0F);                                              
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |932| 
        LSR       AH,4                  ; [CPU_] |932| 
        ANDB      AH,#0x0f              ; [CPU_] |932| 
        MOV       PL,AH                 ; [CPU_] |932| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 933,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 933 | lv = (value & 0x0F);                                                   
;----------------------------------------------------------------------
        ANDB      AL,#15                ; [CPU_] |933| 
        MOVZ      AR7,AL                ; [CPU_] |933| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 934,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 934 | if(hv > 9)      hv += '7';                                             
; 935 | else            hv += '0';                                             
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] 
        CMPB      AL,#10                ; [CPU_] |934| 
        B         $C$L105,LT            ; [CPU_] |934| 
        ; branchcc occurs ; [] |934| 
        ADDB      AL,#55                ; [CPU_] |934| 
        MOV       PL,AL                 ; [CPU_] |934| 
        B         $C$L106,UNC           ; [CPU_] |934| 
        ; branch occurs ; [] |934| 
$C$L105:    
        ADDB      AL,#48                ; [CPU_] |934| 
        MOV       PL,AL                 ; [CPU_] |934| 
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 936,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 936 | if(lv > 9)      lv += '7';                                             
; 937 | else            lv += '0';                                             
;----------------------------------------------------------------------
        MOV       AL,AR7                ; [CPU_] 
        CMPB      AL,#10                ; [CPU_] |936| 
        B         $C$L107,LT            ; [CPU_] |936| 
        ; branchcc occurs ; [] |936| 
        ADDB      XAR7,#55              ; [CPU_] |936| 
        B         $C$L108,UNC           ; [CPU_] |936| 
        ; branch occurs ; [] |936| 
$C$L107:    
        ADDB      XAR7,#48              ; [CPU_] |936| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 938,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 938 | str[i++] = hv;                                                         
;----------------------------------------------------------------------
        MOV       PH,AR6                ; [CPU_] |938| 
        MOVB      AL,#1                 ; [CPU_] |938| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,PH                 ; [CPU_] |938| 
        MOVZ      AR6,AL                ; [CPU_] |938| 
        MOVL      ACC,XAR4              ; [CPU_] |938| 
        ADD       ACC,PH                ; [CPU_] |938| 
        MOVL      XAR5,ACC              ; [CPU_] |938| 
        MOV       *+XAR5[0],P           ; [CPU_] |938| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 939,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 939 | str[i++] = lv;                                                         
; 940 | //str[i++] = ' ';                                                      
;----------------------------------------------------------------------
        MOV       PL,#1                 ; [CPU_] |939| 
        MOV       AL,PL                 ; [CPU_] |939| 
        ADD       AL,AR6                ; [CPU_] |939| 
        MOV       PL,AL                 ; [CPU_] |939| 
        MOVL      ACC,XAR4              ; [CPU_] |939| 
        ADD       ACC,AR6               ; [CPU_] |939| 
        MOVL      XAR5,ACC              ; [CPU_] |939| 
        MOVZ      AR6,PL                ; [CPU_] |939| 
        MOV       *+XAR5[0],AR7         ; [CPU_] |939| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 941,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 941 | str[i] = 0;                                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |941| 
        ADD       ACC,AR6               ; [CPU_] |941| 
        MOVL      XAR4,ACC              ; [CPU_] |941| 
        MOV       *+XAR4[0],#0          ; [CPU_] |941| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 942,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 942 | return i;                                                              
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |942| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 943,column 1,is_stmt,isa 0
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$350, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$350, DW_AT_TI_end_line(0x3af)
	.dwattr $C$DW$350, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$350

	.sect	".text"
	.clink
	.global	_GetBytesToStr

$C$DW$358	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$358, DW_AT_name("GetBytesToStr")
	.dwattr $C$DW$358, DW_AT_low_pc(_GetBytesToStr)
	.dwattr $C$DW$358, DW_AT_high_pc(0x00)
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_GetBytesToStr")
	.dwattr $C$DW$358, DW_AT_external
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$358, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$358, DW_AT_TI_begin_line(0x3b3)
	.dwattr $C$DW$358, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$358, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 948,column 1,is_stmt,address _GetBytesToStr,isa 0

	.dwfde $C$DW$CIE, _GetBytesToStr
$C$DW$359	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$359, DW_AT_name("target_str")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_target_str")
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$359, DW_AT_location[DW_OP_reg12]

$C$DW$360	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$360, DW_AT_name("pValue")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_pValue")
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$360, DW_AT_location[DW_OP_reg14]

$C$DW$361	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$361, DW_AT_name("cnt")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$361, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 947 | int GetBytesToStr(char * target_str , U16 *pValue,int cnt) //将一数�
;     | ��转换成以","分隔的字符串                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetBytesToStr                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_GetBytesToStr:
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
;* AR3   assigned to _target_str
$C$DW$362	.dwtag  DW_TAG_variable
	.dwattr $C$DW$362, DW_AT_name("target_str")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_target_str")
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$362, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _pValue
$C$DW$363	.dwtag  DW_TAG_variable
	.dwattr $C$DW$363, DW_AT_name("pValue")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_pValue")
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$363, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _cnt
$C$DW$364	.dwtag  DW_TAG_variable
	.dwattr $C$DW$364, DW_AT_name("cnt")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$364, DW_AT_location[DW_OP_reg8]

;* AR0   assigned to _i
$C$DW$365	.dwtag  DW_TAG_variable
	.dwattr $C$DW$365, DW_AT_name("i")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$365, DW_AT_location[DW_OP_reg4]

;* T     assigned to _j
$C$DW$366	.dwtag  DW_TAG_variable
	.dwattr $C$DW$366, DW_AT_name("j")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg22]

;----------------------------------------------------------------------
; 949 | int i,j;                                                               
;----------------------------------------------------------------------
        MOVZ      AR2,AL                ; [CPU_] |948| 
        MOVL      XAR1,XAR5             ; [CPU_] |948| 
        MOVL      XAR3,XAR4             ; [CPU_] |948| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 950,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 950 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |950| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 951,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 951 | for(i=0;i<cnt;i++)                                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |951| 
        CMP       AL,AR0                ; [CPU_] |951| 
        B         $C$L110,LEQ           ; [CPU_] |951| 
        ; branchcc occurs ; [] |951| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 953,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 953 | j += GetByteStr( &target_str[j] , pValue[i]); //pvalue[i] 转为 字符
;     |  Hex                                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |953| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,T                 ; [CPU_] |953| 
        MOVL      XAR4,ACC              ; [CPU_] |953| 
        MOVL      ACC,XAR1              ; [CPU_] |953| 
        ADD       ACC,AR0               ; [CPU_] |953| 
        MOVL      XAR5,ACC              ; [CPU_] |953| 
        MOV       AL,*+XAR5[0]          ; [CPU_] |953| 
$C$DW$367	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$367, DW_AT_low_pc(0x00)
	.dwattr $C$DW$367, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$367, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |953| 
        ; call occurs [#_GetByteStr] ; [] |953| 
        ADD       T,AL                  ; [CPU_] |953| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 954,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 954 | target_str[j++] = ',' ;                                                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |954| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,T                  ; [CPU_] |954| 
        MOVZ      AR6,AL                ; [CPU_] |954| 
        MOVL      ACC,XAR3              ; [CPU_] |954| 
        ADD       ACC,T                 ; [CPU_] |954| 
        MOVL      XAR4,ACC              ; [CPU_] |954| 
        MOV       T,AR6                 ; [CPU_] |954| 
        MOVB      *+XAR4[0],#44,UNC     ; [CPU_] |954| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 951,column 10,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |951| 
        MOV       AL,AR2                ; [CPU_] |951| 
        CMP       AL,AR0                ; [CPU_] |951| 
        B         $C$L109,GT            ; [CPU_] |951| 
        ; branchcc occurs ; [] |951| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 956,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 956 | return j;                                                              
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] |956| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 957,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$368	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$368, DW_AT_low_pc(0x00)
	.dwattr $C$DW$368, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$358, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$358, DW_AT_TI_end_line(0x3bd)
	.dwattr $C$DW$358, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$358

	.sect	".text"
	.clink
	.global	_GetWordsToStr

$C$DW$369	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$369, DW_AT_name("GetWordsToStr")
	.dwattr $C$DW$369, DW_AT_low_pc(_GetWordsToStr)
	.dwattr $C$DW$369, DW_AT_high_pc(0x00)
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_GetWordsToStr")
	.dwattr $C$DW$369, DW_AT_external
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$369, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$369, DW_AT_TI_begin_line(0x3be)
	.dwattr $C$DW$369, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$369, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 959,column 1,is_stmt,address _GetWordsToStr,isa 0

	.dwfde $C$DW$CIE, _GetWordsToStr
$C$DW$370	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$370, DW_AT_name("target_str")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_target_str")
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$370, DW_AT_location[DW_OP_reg12]

$C$DW$371	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$371, DW_AT_name("pValue")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_pValue")
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$371, DW_AT_location[DW_OP_reg14]

$C$DW$372	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$372, DW_AT_name("cnt")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$372, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 958 | int GetWordsToStr(char * target_str , U16 *pValue,int cnt) //将一数�
;     | ��转换成以","分隔的字符串                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetWordsToStr                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  6 SOE     *
;***************************************************************

_GetWordsToStr:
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
;* AR3   assigned to _target_str
$C$DW$373	.dwtag  DW_TAG_variable
	.dwattr $C$DW$373, DW_AT_name("target_str")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_target_str")
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$373, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _pValue
$C$DW$374	.dwtag  DW_TAG_variable
	.dwattr $C$DW$374, DW_AT_name("pValue")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_pValue")
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$374, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _cnt
$C$DW$375	.dwtag  DW_TAG_variable
	.dwattr $C$DW$375, DW_AT_name("cnt")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$375, DW_AT_location[DW_OP_reg8]

;* AR0   assigned to _i
$C$DW$376	.dwtag  DW_TAG_variable
	.dwattr $C$DW$376, DW_AT_name("i")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$376, DW_AT_location[DW_OP_reg4]

;* T     assigned to _j
$C$DW$377	.dwtag  DW_TAG_variable
	.dwattr $C$DW$377, DW_AT_name("j")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$377, DW_AT_location[DW_OP_reg22]

;* AR6   assigned to _data
$C$DW$378	.dwtag  DW_TAG_variable
	.dwattr $C$DW$378, DW_AT_name("data")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$378, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 960 | int i,j;                                                               
; 961 | int data;                                                              
;----------------------------------------------------------------------
        MOVZ      AR2,AL                ; [CPU_] |959| 
        MOVL      XAR1,XAR5             ; [CPU_] |959| 
        MOVL      XAR3,XAR4             ; [CPU_] |959| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 962,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 962 | j = 0;                                                                 
;----------------------------------------------------------------------
        MOV       T,#0                  ; [CPU_] |962| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 963,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 963 | for(i=0;i<cnt;i++)                                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |963| 
        CMP       AL,AR0                ; [CPU_] |963| 
        B         $C$L112,LEQ           ; [CPU_] |963| 
        ; branchcc occurs ; [] |963| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 965,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 965 | data = ((pValue[i] >> 8) & 0x0FF);      // Hi byte                     
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |965| 
        SETC      SXM                   ; [CPU_] 
        ADD       ACC,AR0               ; [CPU_] |965| 
        MOVL      XAR4,ACC              ; [CPU_] |965| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |965| 
        LSR       AL,8                  ; [CPU_] |965| 
        MOVZ      AR6,AL                ; [CPU_] |965| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 966,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 966 | j += GetByteStr( &target_str[j] , data); //pvalue[i] 转为 字符 Hex 
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |966| 
        ADD       ACC,T                 ; [CPU_] |966| 
        MOVL      XAR4,ACC              ; [CPU_] |966| 
        MOV       AL,AR6                ; [CPU_] |966| 
$C$DW$379	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$379, DW_AT_low_pc(0x00)
	.dwattr $C$DW$379, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$379, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |966| 
        ; call occurs [#_GetByteStr] ; [] |966| 
        ADD       T,AL                  ; [CPU_] |966| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 967,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 967 | target_str[j++] = ',' ;                                                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |967| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,T                  ; [CPU_] |967| 
        MOVZ      AR6,AL                ; [CPU_] |967| 
        MOVL      ACC,XAR3              ; [CPU_] |967| 
        ADD       ACC,T                 ; [CPU_] |967| 
        MOVL      XAR4,ACC              ; [CPU_] |967| 
        MOV       T,AR6                 ; [CPU_] |967| 
        MOVB      *+XAR4[0],#44,UNC     ; [CPU_] |967| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 968,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 968 | data = (pValue[i]  & 0x0FF);    // Lo byte                             
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |968| 
        ADD       ACC,AR0               ; [CPU_] |968| 
        MOVL      XAR4,ACC              ; [CPU_] |968| 
        AND       AL,*+XAR4[0],#0x00ff  ; [CPU_] |968| 
        MOVZ      AR6,AL                ; [CPU_] |968| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 969,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 969 | j += GetByteStr( &target_str[j] , data); //pvalue[i] 转为 字符 Hex 
;----------------------------------------------------------------------
        MOVL      ACC,XAR3              ; [CPU_] |969| 
        ADD       ACC,T                 ; [CPU_] |969| 
        MOVL      XAR4,ACC              ; [CPU_] |969| 
        MOV       AL,AR6                ; [CPU_] |969| 
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$380, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |969| 
        ; call occurs [#_GetByteStr] ; [] |969| 
        ADD       T,AL                  ; [CPU_] |969| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 970,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 970 | target_str[j++] = ',' ;                                                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |970| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,T                  ; [CPU_] |970| 
        MOVZ      AR6,AL                ; [CPU_] |970| 
        MOVL      ACC,XAR3              ; [CPU_] |970| 
        ADD       ACC,T                 ; [CPU_] |970| 
        MOVL      XAR4,ACC              ; [CPU_] |970| 
        MOV       T,AR6                 ; [CPU_] |970| 
        MOVB      *+XAR4[0],#44,UNC     ; [CPU_] |970| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 963,column 10,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |963| 
        MOV       AL,AR2                ; [CPU_] |963| 
        CMP       AL,AR0                ; [CPU_] |963| 
        B         $C$L111,GT            ; [CPU_] |963| 
        ; branchcc occurs ; [] |963| 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 972,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 972 | return j;                                                              
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] |972| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 973,column 1,is_stmt,isa 0
        MOVL      XAR3,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 11
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$381	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$381, DW_AT_low_pc(0x00)
	.dwattr $C$DW$381, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$369, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$369, DW_AT_TI_end_line(0x3cd)
	.dwattr $C$DW$369, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$369

	.sect	".text"
	.clink
	.global	_GetInt16Str

$C$DW$382	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$382, DW_AT_name("GetInt16Str")
	.dwattr $C$DW$382, DW_AT_low_pc(_GetInt16Str)
	.dwattr $C$DW$382, DW_AT_high_pc(0x00)
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_GetInt16Str")
	.dwattr $C$DW$382, DW_AT_external
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$382, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$382, DW_AT_TI_begin_line(0x3d0)
	.dwattr $C$DW$382, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$382, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 977,column 1,is_stmt,address _GetInt16Str,isa 0

	.dwfde $C$DW$CIE, _GetInt16Str
$C$DW$383	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$383, DW_AT_name("str")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$383, DW_AT_location[DW_OP_reg12]

$C$DW$384	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$384, DW_AT_name("value")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$384, DW_AT_location[DW_OP_reg0]

$C$DW$385	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$385, DW_AT_name("format")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_format")
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$385, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 976 | int GetInt16Str(char *str,I16 value,int format)                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetInt16Str                  FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetInt16Str:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* XT    assigned to _str
$C$DW$386	.dwtag  DW_TAG_variable
	.dwattr $C$DW$386, DW_AT_name("str")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$386, DW_AT_location[DW_OP_reg21]

;* AR0   assigned to _value
$C$DW$387	.dwtag  DW_TAG_variable
	.dwattr $C$DW$387, DW_AT_name("value")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$387, DW_AT_location[DW_OP_reg4]

;* AH    assigned to _format
$C$DW$388	.dwtag  DW_TAG_variable
	.dwattr $C$DW$388, DW_AT_name("format")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_format")
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$388, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 978 | int j = 0;                                                             
;----------------------------------------------------------------------
        MOVZ      AR0,AL                ; [CPU_] |977| 
        MOVL      XT,XAR4               ; [CPU_] |977| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 979,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 979 | U16 tmp1 = ((value >> 8) & 0x0FF);                                     
;----------------------------------------------------------------------
        ASR       AL,8                  ; [CPU_] |979| 
        ANDB      AL,#0xff              ; [CPU_] |979| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 980,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 980 | if(format == DECFORMAT)                                                
; 982 |         j = sprintf(str,"%d",value);                                   
; 984 | else  // HEXFORMAT                                                     
;----------------------------------------------------------------------
        CMPB      AH,#10                ; [CPU_] |980| 
        B         $C$L113,EQ            ; [CPU_] |980| 
        ; branchcc occurs ; [] |980| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 986,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 986 | GetByteStr(str,tmp1); // Hex 取8bit字符                             
;----------------------------------------------------------------------
$C$DW$389	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$389, DW_AT_low_pc(0x00)
	.dwattr $C$DW$389, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$389, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |986| 
        ; call occurs [#_GetByteStr] ; [] |986| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 987,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 987 | GetByteStr(&str[2],value); // Hex 取8bit字符                        
;----------------------------------------------------------------------
        MOVL      XAR4,XT               ; [CPU_] |987| 
        MOV       AL,AR0                ; [CPU_] |987| 
        ADDB      XAR4,#2               ; [CPU_] |987| 
$C$DW$390	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$390, DW_AT_low_pc(0x00)
	.dwattr $C$DW$390, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$390, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |987| 
        ; call occurs [#_GetByteStr] ; [] |987| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 988,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 988 | j = 4;                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |988| 
        B         $C$L114,UNC           ; [CPU_] |988| 
        ; branch occurs ; [] |988| 
$C$L113:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 982,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |982| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |982| 
        MOV       *-SP[3],AR0           ; [CPU_] |982| 
        MOVL      XAR4,XT               ; [CPU_] |982| 
$C$DW$391	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$391, DW_AT_low_pc(0x00)
	.dwattr $C$DW$391, DW_AT_name("_sprintf")
	.dwattr $C$DW$391, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |982| 
        ; call occurs [#_sprintf] ; [] |982| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 990,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 990 | return j;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 991,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$392	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$392, DW_AT_low_pc(0x00)
	.dwattr $C$DW$392, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$382, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$382, DW_AT_TI_end_line(0x3df)
	.dwattr $C$DW$382, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$382

	.sect	".text"
	.clink
	.global	_printfB_Dec

$C$DW$393	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$393, DW_AT_name("printfB_Dec")
	.dwattr $C$DW$393, DW_AT_low_pc(_printfB_Dec)
	.dwattr $C$DW$393, DW_AT_high_pc(0x00)
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_printfB_Dec")
	.dwattr $C$DW$393, DW_AT_external
	.dwattr $C$DW$393, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$393, DW_AT_TI_begin_line(0x3e1)
	.dwattr $C$DW$393, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$393, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 994,column 1,is_stmt,address _printfB_Dec,isa 0

	.dwfde $C$DW$CIE, _printfB_Dec
$C$DW$394	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$394, DW_AT_name("value")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$394, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 993 | void printfB_Dec(I16 value)                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _printfB_Dec                  FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_printfB_Dec:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AL    assigned to _value
$C$DW$395	.dwtag  DW_TAG_variable
	.dwattr $C$DW$395, DW_AT_name("value")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$395, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 995,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 995 | ssprintf("%-5hd",value);                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL15        ; [CPU_U] |995| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |995| 
        MOV       *-SP[3],AL            ; [CPU_] |995| 
$C$DW$396	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$396, DW_AT_low_pc(0x00)
	.dwattr $C$DW$396, DW_AT_name("_ssprintf")
	.dwattr $C$DW$396, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |995| 
        ; call occurs [#_ssprintf] ; [] |995| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 996,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$397	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$397, DW_AT_low_pc(0x00)
	.dwattr $C$DW$397, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$393, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$393, DW_AT_TI_end_line(0x3e4)
	.dwattr $C$DW$393, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$393

	.sect	".text"
	.clink
	.global	_printfB

$C$DW$398	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$398, DW_AT_name("printfB")
	.dwattr $C$DW$398, DW_AT_low_pc(_printfB)
	.dwattr $C$DW$398, DW_AT_high_pc(0x00)
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_printfB")
	.dwattr $C$DW$398, DW_AT_external
	.dwattr $C$DW$398, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$398, DW_AT_TI_begin_line(0x3e6)
	.dwattr $C$DW$398, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$398, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 999,column 1,is_stmt,address _printfB,isa 0

	.dwfde $C$DW$CIE, _printfB
$C$DW$399	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$399, DW_AT_name("value")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$399, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 998 | void printfB(I16 value)  //1 byte 字符 Hex                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _printfB                      FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_printfB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$400	.dwtag  DW_TAG_variable
	.dwattr $C$DW$400, DW_AT_name("str")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$244)
	.dwattr $C$DW$400, DW_AT_location[DW_OP_breg20 -6]

;----------------------------------------------------------------------
; 1000 | char str[6];                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1001,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1001 | GetByteStr(str,value); //Hex 取8bit字符                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1001| 
        SUBB      XAR4,#6               ; [CPU_U] |1001| 
        MOVZ      AR4,AR4               ; [CPU_] |1001| 
$C$DW$401	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$401, DW_AT_low_pc(0x00)
	.dwattr $C$DW$401, DW_AT_name("_GetByteStr")
	.dwattr $C$DW$401, DW_AT_TI_call

        LCR       #_GetByteStr          ; [CPU_] |1001| 
        ; call occurs [#_GetByteStr] ; [] |1001| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1003,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1003 | printf(str);                                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1003| 
        SUBB      XAR4,#6               ; [CPU_U] |1003| 
        MOVZ      AR4,AR4               ; [CPU_] |1003| 
$C$DW$402	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$402, DW_AT_low_pc(0x00)
	.dwattr $C$DW$402, DW_AT_name("_printf")
	.dwattr $C$DW$402, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1003| 
        ; call occurs [#_printf] ; [] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1004,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$403	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$403, DW_AT_low_pc(0x00)
	.dwattr $C$DW$403, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$398, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$398, DW_AT_TI_end_line(0x3ec)
	.dwattr $C$DW$398, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$398

	.sect	".text"
	.clink
	.global	_printf2B

$C$DW$404	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$404, DW_AT_name("printf2B")
	.dwattr $C$DW$404, DW_AT_low_pc(_printf2B)
	.dwattr $C$DW$404, DW_AT_high_pc(0x00)
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_printf2B")
	.dwattr $C$DW$404, DW_AT_external
	.dwattr $C$DW$404, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$404, DW_AT_TI_begin_line(0x3ee)
	.dwattr $C$DW$404, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$404, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1007,column 1,is_stmt,address _printf2B,isa 0

	.dwfde $C$DW$CIE, _printf2B
$C$DW$405	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$405, DW_AT_name("value")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$405, DW_AT_location[DW_OP_reg0]

$C$DW$406	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$406, DW_AT_name("format")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_format")
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$406, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 1006 | void printf2B(I16 value,int format) //2 bytes                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _printf2B                     FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  9 Auto,  0 SOE     *
;***************************************************************

_printf2B:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$407	.dwtag  DW_TAG_variable
	.dwattr $C$DW$407, DW_AT_name("str")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$243)
	.dwattr $C$DW$407, DW_AT_location[DW_OP_breg20 -9]

;----------------------------------------------------------------------
; 1008 | char str[9];                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1009,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1009 | GetInt16Str(str,value,format);                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1009| 
        SUBB      XAR4,#9               ; [CPU_U] |1009| 
        MOVZ      AR4,AR4               ; [CPU_] |1009| 
$C$DW$408	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$408, DW_AT_low_pc(0x00)
	.dwattr $C$DW$408, DW_AT_name("_GetInt16Str")
	.dwattr $C$DW$408, DW_AT_TI_call

        LCR       #_GetInt16Str         ; [CPU_] |1009| 
        ; call occurs [#_GetInt16Str] ; [] |1009| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1010,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1010 | printf(str);                                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1010| 
        SUBB      XAR4,#9               ; [CPU_U] |1010| 
        MOVZ      AR4,AR4               ; [CPU_] |1010| 
$C$DW$409	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$409, DW_AT_low_pc(0x00)
	.dwattr $C$DW$409, DW_AT_name("_printf")
	.dwattr $C$DW$409, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1010| 
        ; call occurs [#_printf] ; [] |1010| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1011,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$410	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$410, DW_AT_low_pc(0x00)
	.dwattr $C$DW$410, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$404, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$404, DW_AT_TI_end_line(0x3f3)
	.dwattr $C$DW$404, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$404

	.sect	".text"
	.clink
	.global	_ShowMessageInterrupt

$C$DW$411	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$411, DW_AT_name("ShowMessageInterrupt")
	.dwattr $C$DW$411, DW_AT_low_pc(_ShowMessageInterrupt)
	.dwattr $C$DW$411, DW_AT_high_pc(0x00)
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_ShowMessageInterrupt")
	.dwattr $C$DW$411, DW_AT_external
	.dwattr $C$DW$411, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$411, DW_AT_TI_begin_line(0x3fb)
	.dwattr $C$DW$411, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$411, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1020,column 1,is_stmt,address _ShowMessageInterrupt,isa 0

	.dwfde $C$DW$CIE, _ShowMessageInterrupt
$C$DW$412	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$412, DW_AT_name("str")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$412, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1019 | void ShowMessageInterrupt(char * str)   //cnt<15 在中断中显示信�
;     | ��,                                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowMessageInterrupt         FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ShowMessageInterrupt:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1021,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1021 | ScibSendDataInInterrupt(str);                                          
;----------------------------------------------------------------------
$C$DW$413	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$413, DW_AT_low_pc(0x00)
	.dwattr $C$DW$413, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$413, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1021| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1021| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1022,column 1,is_stmt,isa 0
$C$DW$414	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$414, DW_AT_low_pc(0x00)
	.dwattr $C$DW$414, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$411, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$411, DW_AT_TI_end_line(0x3fe)
	.dwattr $C$DW$411, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$411

	.sect	".text"
	.clink
	.global	_ShowError

$C$DW$415	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$415, DW_AT_name("ShowError")
	.dwattr $C$DW$415, DW_AT_low_pc(_ShowError)
	.dwattr $C$DW$415, DW_AT_high_pc(0x00)
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_ShowError")
	.dwattr $C$DW$415, DW_AT_external
	.dwattr $C$DW$415, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$415, DW_AT_TI_begin_line(0x401)
	.dwattr $C$DW$415, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$415, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1026,column 1,is_stmt,address _ShowError,isa 0

	.dwfde $C$DW$CIE, _ShowError
$C$DW$416	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$416, DW_AT_name("Sort")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_Sort")
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$416, DW_AT_location[DW_OP_reg0]

$C$DW$417	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$417, DW_AT_name("no")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$417, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 1025 | void ShowError(unsigned int Sort,unsigned int no)                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowError                    FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            8 Parameter,  2 Auto, 14 SOE     *
;***************************************************************

_ShowError:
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
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -26
;* AR2   assigned to _Sort
$C$DW$418	.dwtag  DW_TAG_variable
	.dwattr $C$DW$418, DW_AT_name("Sort")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_Sort")
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$418, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _no
$C$DW$419	.dwtag  DW_TAG_variable
	.dwattr $C$DW$419, DW_AT_name("no")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_no")
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$419, DW_AT_location[DW_OP_reg6]

$C$DW$420	.dwtag  DW_TAG_variable
	.dwattr $C$DW$420, DW_AT_name("DwrtError")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_DwrtError")
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$420, DW_AT_location[DW_OP_breg20 -10]

;* AR4   assigned to _DwrtExit
$C$DW$421	.dwtag  DW_TAG_variable
	.dwattr $C$DW$421, DW_AT_name("DwrtExit")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_DwrtExit")
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$421, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _Qtimetoolong
$C$DW$422	.dwtag  DW_TAG_variable
	.dwattr $C$DW$422, DW_AT_name("Qtimetoolong")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_Qtimetoolong")
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$422, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _QwrtError
$C$DW$423	.dwtag  DW_TAG_variable
	.dwattr $C$DW$423, DW_AT_name("QwrtError")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_QwrtError")
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$423, DW_AT_location[DW_OP_reg12]

;* AR4   assigned to _QwrtExit
$C$DW$424	.dwtag  DW_TAG_variable
	.dwattr $C$DW$424, DW_AT_name("QwrtExit")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_QwrtExit")
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$424, DW_AT_location[DW_OP_reg12]

;* AR3   assigned to _EepromIni_Flase
$C$DW$425	.dwtag  DW_TAG_variable
	.dwattr $C$DW$425, DW_AT_name("EepromIni_Flase")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_EepromIni_Flase")
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$425, DW_AT_location[DW_OP_reg10]

;* AR4   assigned to _RamErr
$C$DW$426	.dwtag  DW_TAG_variable
	.dwattr $C$DW$426, DW_AT_name("RamErr")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_RamErr")
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$426, DW_AT_location[DW_OP_reg12]

        MOVZ      AR1,AH                ; [CPU_] |1026| 
        MOVZ      AR2,AL                ; [CPU_] |1026| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1027,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 1027 | char* DwrtError = "FPA DWRT ERR,No:";                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL54        ; [CPU_U] |1027| 
        MOVL      *-SP[10],XAR4         ; [CPU_] |1027| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1028,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 1028 | char* DwrtExit =  "FPA DWRT EXIT,NO:";                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL55        ; [CPU_U] |1028| 
        MOV32     R7H,XAR4              ; [CPU_] |1028| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1029,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 1029 | char* Qtimetoolong = "QUEUE TIME TOO LONG,TIMEs(ms):";                 
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL56        ; [CPU_U] |1029| 
        MOV32     R6H,XAR4              ; [CPU_] |1029| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1030,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 1030 | char* QwrtError = "FPA QWRT ERR,No:";                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL57        ; [CPU_U] |1030| 
        MOV32     R5H,XAR4              ; [CPU_] |1030| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1031,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 1031 | char* QwrtExit = "FPA QWRT EXIT,No:";                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL58        ; [CPU_U] |1031| 
        MOV32     R4H,XAR4              ; [CPU_] |1031| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1032,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 1032 | char* EepromIni_Flase = "EEPROM INI FLASE,No:";                        
;----------------------------------------------------------------------
        MOVL      XAR3,#$C$FSL59        ; [CPU_U] |1032| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1033,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1033 | char* RamErr = "Ram Err:";                                             
; 1034 | //char temp[2];                                                        
; 1036 | //口                                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL60        ; [CPU_U] |1033| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1039,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1039 | switch(Sort)   // LCD 口, SCIC                                        
; 1041 |         case FPGA_DIRECT_ERROR:                                        
; 1042 |                 errorshow_SCIC(DwrtError,no);                          
; 1043 |                 break;                                                 
; 1044 |         case FPGA_DIRECT_EXIT:                                         
; 1045 |                 errorshow_SCIC(DwrtExit,no);                           
; 1046 |                 break;                                                 
; 1047 |         case QUEUETIMEOVER:                                            
; 1048 |                 errorshow_SCIC(Qtimetoolong,no);                       
; 1049 |                 break;                                                 
; 1050 |         case WRTQUEUE_ERROR:                                           
; 1051 |                 errorshow_SCIC(QwrtError,no);                          
; 1052 |                 break;                                                 
; 1053 |         case WRTQUEUE_EXIT:                                            
; 1054 |                 errorshow_SCIC(QwrtExit,no);                           
; 1055 |                 break;                                                 
; 1056 |         case EEPROM_INI_ERROR:                                         
; 1057 |                 errorshow_SCIC(EepromIni_Flase,no);                    
; 1058 |                 break;                                                 
; 1059 |         case RAM_CHK_ERROR:  // LCD                                    
;----------------------------------------------------------------------
        CMPB      AL,#4                 ; [CPU_] |1039| 
        B         $C$L115,GT            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#4                 ; [CPU_] |1039| 
        B         $C$L118,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#1                 ; [CPU_] |1039| 
        B         $C$L121,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#2                 ; [CPU_] |1039| 
        B         $C$L120,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#3                 ; [CPU_] |1039| 
        B         $C$L119,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        B         $C$L122,UNC           ; [CPU_] |1039| 
        ; branch occurs ; [] |1039| 
$C$L115:    
        CMPB      AL,#5                 ; [CPU_] |1039| 
        B         $C$L117,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#6                 ; [CPU_] |1039| 
        B         $C$L116,EQ            ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
        CMPB      AL,#7                 ; [CPU_] |1039| 
        B         $C$L122,NEQ           ; [CPU_] |1039| 
        ; branchcc occurs ; [] |1039| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1061,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1061 | errorshow_SCIC(RamErr,XRAMERROR);  // 内存出错码                  
; 1062 | default:                                                               
; 1063 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1061| 
$C$DW$427	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$427, DW_AT_low_pc(0x00)
	.dwattr $C$DW$427, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$427, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1061| 
        ; call occurs [#_errorshow_SCIC] ; [] |1061| 
        B         $C$L122,UNC           ; [CPU_] |1061| 
        ; branch occurs ; [] |1061| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1057,column 4,is_stmt,isa 0
        MOVL      XAR4,XAR3             ; [CPU_] |1057| 
        MOV       AL,AR1                ; [CPU_] |1057| 
$C$DW$428	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$428, DW_AT_low_pc(0x00)
	.dwattr $C$DW$428, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$428, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1057| 
        ; call occurs [#_errorshow_SCIC] ; [] |1057| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1058,column 4,is_stmt,isa 0
        B         $C$L122,UNC           ; [CPU_] |1058| 
        ; branch occurs ; [] |1058| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1045,column 4,is_stmt,isa 0
        MOV32     XAR4,R7H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1045| 
$C$DW$429	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$429, DW_AT_low_pc(0x00)
	.dwattr $C$DW$429, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$429, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1045| 
        ; call occurs [#_errorshow_SCIC] ; [] |1045| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1046,column 4,is_stmt,isa 0
        B         $C$L122,UNC           ; [CPU_] |1046| 
        ; branch occurs ; [] |1046| 
$C$L118:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1054,column 4,is_stmt,isa 0
        MOV32     XAR4,R4H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1054| 
$C$DW$430	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$430, DW_AT_low_pc(0x00)
	.dwattr $C$DW$430, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$430, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1054| 
        ; call occurs [#_errorshow_SCIC] ; [] |1054| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1055,column 4,is_stmt,isa 0
        B         $C$L122,UNC           ; [CPU_] |1055| 
        ; branch occurs ; [] |1055| 
$C$L119:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1051,column 4,is_stmt,isa 0
        MOV32     XAR4,R5H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1051| 
$C$DW$431	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$431, DW_AT_low_pc(0x00)
	.dwattr $C$DW$431, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$431, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1051| 
        ; call occurs [#_errorshow_SCIC] ; [] |1051| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1052,column 4,is_stmt,isa 0
        B         $C$L122,UNC           ; [CPU_] |1052| 
        ; branch occurs ; [] |1052| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1048,column 4,is_stmt,isa 0
        MOV32     XAR4,R6H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1048| 
$C$DW$432	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$432, DW_AT_low_pc(0x00)
	.dwattr $C$DW$432, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$432, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1048| 
        ; call occurs [#_errorshow_SCIC] ; [] |1048| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1049,column 4,is_stmt,isa 0
        B         $C$L122,UNC           ; [CPU_] |1049| 
        ; branch occurs ; [] |1049| 
$C$L121:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1042,column 4,is_stmt,isa 0
        MOVL      XAR4,*-SP[10]         ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1042| 
$C$DW$433	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$433, DW_AT_low_pc(0x00)
	.dwattr $C$DW$433, DW_AT_name("_errorshow_SCIC")
	.dwattr $C$DW$433, DW_AT_TI_call

        LCR       #_errorshow_SCIC      ; [CPU_] |1042| 
        ; call occurs [#_errorshow_SCIC] ; [] |1042| 
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1066,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1066 | switch(Sort)                                                           
; 1068 |         case FPGA_DIRECT_ERROR:                                        
; 1069 |                 errorshow_SCIB(DwrtError,no);                          
; 1070 |                 break;                                                 
; 1071 |         case FPGA_DIRECT_EXIT:                                         
; 1072 |                 errorshow_SCIB(DwrtExit,no);                           
; 1073 |                 break;                                                 
; 1074 |         case QUEUETIMEOVER:                                            
; 1075 |                 errorshow_SCIB(Qtimetoolong,no);                       
; 1076 |                 break;                                                 
; 1077 |         case WRTQUEUE_ERROR:                                           
; 1078 |                 errorshow_SCIB(QwrtError,no);                          
; 1079 |                 break;                                                 
; 1080 |         case WRTQUEUE_EXIT:                                            
; 1081 |                 errorshow_SCIB(QwrtExit,no);                           
; 1082 |                 break;                                                 
; 1083 |         case EEPROM_INI_ERROR:                                         
; 1084 |                 errorshow_SCIB(EepromIni_Flase,no);                    
; 1085 |                 break;                                                 
; 1086 |         case RAM_CHK_ERROR:  // PC 机 显示 ram 出错 信息        
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |1066| 
        CMPB      AL,#4                 ; [CPU_] |1066| 
        B         $C$L123,GT            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#4                 ; [CPU_] |1066| 
        B         $C$L126,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#1                 ; [CPU_] |1066| 
        B         $C$L129,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#2                 ; [CPU_] |1066| 
        B         $C$L128,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#3                 ; [CPU_] |1066| 
        B         $C$L127,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        B         $C$L130,UNC           ; [CPU_] |1066| 
        ; branch occurs ; [] |1066| 
$C$L123:    
        CMPB      AL,#5                 ; [CPU_] |1066| 
        B         $C$L125,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#6                 ; [CPU_] |1066| 
        B         $C$L124,EQ            ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
        CMPB      AL,#7                 ; [CPU_] |1066| 
        B         $C$L130,NEQ           ; [CPU_] |1066| 
        ; branchcc occurs ; [] |1066| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1087,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1087 | ssprintf("Ram Err:%-ld,%-ld,no:%-ld",ramcheck[0],ramcheck[1],ramcheck[2
;     | ]);                                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ramcheck         ; [CPU_U] 
        MOVL      XAR4,#$C$FSL61        ; [CPU_U] |1087| 
        MOVL      XAR7,@_ramcheck       ; [CPU_] |1087| 
        MOVL      XAR6,@_ramcheck+2     ; [CPU_] |1087| 
        MOVL      ACC,@_ramcheck+4      ; [CPU_] |1087| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1087| 
        MOVL      *-SP[4],XAR7          ; [CPU_] |1087| 
        MOVL      *-SP[6],XAR6          ; [CPU_] |1087| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1087| 
$C$DW$434	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$434, DW_AT_low_pc(0x00)
	.dwattr $C$DW$434, DW_AT_name("_ssprintf")
	.dwattr $C$DW$434, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1087| 
        ; call occurs [#_ssprintf] ; [] |1087| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1088,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1088 | break;                                                                 
; 1089 | default:                                                               
; 1090 | break;                                                                 
; 1092 | //#endif                                                               
;----------------------------------------------------------------------
        B         $C$L130,UNC           ; [CPU_] |1088| 
        ; branch occurs ; [] |1088| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1084,column 4,is_stmt,isa 0
        MOVL      XAR4,XAR3             ; [CPU_] |1084| 
        MOV       AL,AR1                ; [CPU_] |1084| 
$C$DW$435	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$435, DW_AT_low_pc(0x00)
	.dwattr $C$DW$435, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$435, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1084| 
        ; call occurs [#_errorshow_SCIB] ; [] |1084| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1085,column 4,is_stmt,isa 0
        B         $C$L130,UNC           ; [CPU_] |1085| 
        ; branch occurs ; [] |1085| 
$C$L125:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1072,column 4,is_stmt,isa 0
        MOV32     XAR4,R7H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1072| 
$C$DW$436	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$436, DW_AT_low_pc(0x00)
	.dwattr $C$DW$436, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$436, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1072| 
        ; call occurs [#_errorshow_SCIB] ; [] |1072| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1073,column 4,is_stmt,isa 0
        B         $C$L130,UNC           ; [CPU_] |1073| 
        ; branch occurs ; [] |1073| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1081,column 4,is_stmt,isa 0
        MOV32     XAR4,R4H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1081| 
$C$DW$437	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$437, DW_AT_low_pc(0x00)
	.dwattr $C$DW$437, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$437, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1081| 
        ; call occurs [#_errorshow_SCIB] ; [] |1081| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1082,column 4,is_stmt,isa 0
        B         $C$L130,UNC           ; [CPU_] |1082| 
        ; branch occurs ; [] |1082| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1078,column 4,is_stmt,isa 0
        MOV32     XAR4,R5H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1078| 
$C$DW$438	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$438, DW_AT_low_pc(0x00)
	.dwattr $C$DW$438, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$438, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1078| 
        ; call occurs [#_errorshow_SCIB] ; [] |1078| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1079,column 4,is_stmt,isa 0
        B         $C$L130,UNC           ; [CPU_] |1079| 
        ; branch occurs ; [] |1079| 
$C$L128:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1075,column 4,is_stmt,isa 0
        MOV32     XAR4,R6H              ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1075| 
$C$DW$439	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$439, DW_AT_low_pc(0x00)
	.dwattr $C$DW$439, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$439, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1075| 
        ; call occurs [#_errorshow_SCIB] ; [] |1075| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1076,column 4,is_stmt,isa 0
        B         $C$L130,UNC           ; [CPU_] |1076| 
        ; branch occurs ; [] |1076| 
$C$L129:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1069,column 4,is_stmt,isa 0
        MOVL      XAR4,*-SP[10]         ; [CPU_] 
        MOV       AL,AR1                ; [CPU_] |1069| 
$C$DW$440	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$440, DW_AT_low_pc(0x00)
	.dwattr $C$DW$440, DW_AT_name("_errorshow_SCIB")
	.dwattr $C$DW$440, DW_AT_TI_call

        LCR       #_errorshow_SCIB      ; [CPU_] |1069| 
        ; call occurs [#_errorshow_SCIB] ; [] |1069| 
$C$L130:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1093,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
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
$C$DW$441	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$441, DW_AT_low_pc(0x00)
	.dwattr $C$DW$441, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$415, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$415, DW_AT_TI_end_line(0x445)
	.dwattr $C$DW$415, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$415

	.sect	".text"
	.clink
	.global	_ErrorHandler

$C$DW$442	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$442, DW_AT_name("ErrorHandler")
	.dwattr $C$DW$442, DW_AT_low_pc(_ErrorHandler)
	.dwattr $C$DW$442, DW_AT_high_pc(0x00)
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_ErrorHandler")
	.dwattr $C$DW$442, DW_AT_external
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$442, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$442, DW_AT_TI_begin_line(0x449)
	.dwattr $C$DW$442, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$442, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1098,column 1,is_stmt,address _ErrorHandler,isa 0

	.dwfde $C$DW$CIE, _ErrorHandler
$C$DW$443	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$443, DW_AT_name("nRet")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$443, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1097 | BOOL ErrorHandler(int nRet)  // 只显示 8 位                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ErrorHandler                 FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 30 Auto,  0 SOE     *
;***************************************************************

_ErrorHandler:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#30                ; [CPU_U] 
	.dwcfi	cfa_offset, -32
;* AR5   assigned to _i
$C$DW$444	.dwtag  DW_TAG_variable
	.dwattr $C$DW$444, DW_AT_name("i")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$444, DW_AT_location[DW_OP_reg14]

;* AR0   assigned to _j
$C$DW$445	.dwtag  DW_TAG_variable
	.dwattr $C$DW$445, DW_AT_name("j")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$445, DW_AT_location[DW_OP_reg4]

;* AR6   assigned to _pstr
$C$DW$446	.dwtag  DW_TAG_variable
	.dwattr $C$DW$446, DW_AT_name("pstr")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$446, DW_AT_location[DW_OP_reg16]

$C$DW$447	.dwtag  DW_TAG_variable
	.dwattr $C$DW$447, DW_AT_name("tmp")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$247)
	.dwattr $C$DW$447, DW_AT_location[DW_OP_breg20 -30]

;----------------------------------------------------------------------
; 1099 | char * ErrCode;                                                        
; 1100 | char tmp[30];                                                          
; 1101 | int i,j;                                                               
; 1102 | char *pstr;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1104,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1104 | ErrCode=IntConvertToStr(nRet);                                         
;----------------------------------------------------------------------
$C$DW$448	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$448, DW_AT_low_pc(0x00)
	.dwattr $C$DW$448, DW_AT_name("_IntConvertToStr")
	.dwattr $C$DW$448, DW_AT_TI_call

        LCR       #_IntConvertToStr     ; [CPU_] |1104| 
        ; call occurs [#_IntConvertToStr] ; [] |1104| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1105 | pstr ="Err-- ";                                                        
;----------------------------------------------------------------------
        MOVL      XAR6,#$C$FSL62        ; [CPU_U] |1105| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1106 | i=0;                                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1106| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1107 | while(pstr[i]!=0)                                                      
; 1109 |         tmp[i]=pstr[i];                                                
; 1110 |         i++;                                                           
; 1113 | for(j=0;ErrCode[j]!='\0';j++)                                          
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        B         $C$L133,UNC           ; [CPU_] |1107| 
        ; branch occurs ; [] |1107| 
$C$L131:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1115,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1115 | tmp[i++]=ErrCode[j];                                                   
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |1115| 
        MOVZ      AR6,SP                ; [CPU_] |1115| 
        MOV       PL,AR5                ; [CPU_] |1115| 
        ADD       ACC,AR0               ; [CPU_] |1115| 
        MOVL      XAR7,ACC              ; [CPU_] |1115| 
        SUBB      XAR6,#30              ; [CPU_U] |1115| 
        MOVB      AL,#1                 ; [CPU_] |1115| 
        ADD       AL,PL                 ; [CPU_] |1115| 
        MOVZ      AR5,AL                ; [CPU_] |1115| 
        MOVU      ACC,AR6               ; [CPU_] |1115| 
        ADD       ACC,PL                ; [CPU_] |1115| 
        MOVL      XAR6,ACC              ; [CPU_] |1115| 
        MOV       AL,*XAR7              ; [CPU_] |1115| 
        MOV       *+XAR6[0],AL          ; [CPU_] |1115| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1113,column 27,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1113| 
        B         $C$L134,UNC           ; [CPU_] |1113| 
        ; branch occurs ; [] |1113| 
$C$L132:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1109,column 3,is_stmt,isa 0
        MOVZ      AR0,SP                ; [CPU_] |1109| 
        MOVL      ACC,XAR6              ; [CPU_] |1109| 
        ADD       ACC,AR5               ; [CPU_] |1109| 
        SUBB      XAR0,#30              ; [CPU_U] |1109| 
        MOVL      XAR7,ACC              ; [CPU_] |1109| 
        MOVU      ACC,AR0               ; [CPU_] |1109| 
        ADD       ACC,AR5               ; [CPU_] |1109| 
        MOVL      XAR0,ACC              ; [CPU_] |1109| 
        MOV       AL,*XAR7              ; [CPU_] |1109| 
        MOV       *+XAR0[0],AL          ; [CPU_] |1109| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1110,column 3,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1110| 
$C$L133:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1107,column 8,is_stmt,isa 0
        MOVL      ACC,XAR6              ; [CPU_] |1107| 
        ADD       ACC,AR5               ; [CPU_] |1107| 
        MOVL      XAR7,ACC              ; [CPU_] |1107| 
        MOV       AL,*+XAR7[0]          ; [CPU_] |1107| 
        B         $C$L132,NEQ           ; [CPU_] |1107| 
        ; branchcc occurs ; [] |1107| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1113,column 6,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1113| 
        SETC      SXM                   ; [CPU_] 
$C$L134:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1113,column 10,is_stmt,isa 0
        MOVL      ACC,XAR4              ; [CPU_] |1113| 
        ADD       ACC,AR0               ; [CPU_] |1113| 
        MOVL      XAR6,ACC              ; [CPU_] |1113| 
        MOV       AL,*+XAR6[0]          ; [CPU_] |1113| 
        B         $C$L131,NEQ           ; [CPU_] |1113| 
        ; branchcc occurs ; [] |1113| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1118 | tmp[i]=0;                                                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1118| 
        SUBB      XAR4,#30              ; [CPU_U] |1118| 
        MOVU      ACC,AR4               ; [CPU_] |1118| 
        ADD       ACC,AR5               ; [CPU_] |1118| 
        MOVL      XAR4,ACC              ; [CPU_] |1118| 
        MOV       *+XAR4[0],#0          ; [CPU_] |1118| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1120,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1120 | ShowMessageTip(tmp,THIRDSHOW);  // 3 行                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1120| 
        MOVB      AL,#3                 ; [CPU_] |1120| 
        SUBB      XAR4,#30              ; [CPU_U] |1120| 
        MOVZ      AR4,AR4               ; [CPU_] |1120| 
$C$DW$449	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$449, DW_AT_low_pc(0x00)
	.dwattr $C$DW$449, DW_AT_name("_ShowMessageTip")
	.dwattr $C$DW$449, DW_AT_TI_call

        LCR       #_ShowMessageTip      ; [CPU_] |1120| 
        ; call occurs [#_ShowMessageTip] ; [] |1120| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1123,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1123 | return  TRUE;                                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1123| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1124,column 1,is_stmt,isa 0
        SUBB      SP,#30                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$450	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$450, DW_AT_low_pc(0x00)
	.dwattr $C$DW$450, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$442, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$442, DW_AT_TI_end_line(0x464)
	.dwattr $C$DW$442, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$442

	.sect	".text"
	.clink
	.global	_ShowMessage

$C$DW$451	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$451, DW_AT_name("ShowMessage")
	.dwattr $C$DW$451, DW_AT_low_pc(_ShowMessage)
	.dwattr $C$DW$451, DW_AT_high_pc(0x00)
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_ShowMessage")
	.dwattr $C$DW$451, DW_AT_external
	.dwattr $C$DW$451, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$451, DW_AT_TI_begin_line(0x468)
	.dwattr $C$DW$451, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$451, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1129,column 1,is_stmt,address _ShowMessage,isa 0

	.dwfde $C$DW$CIE, _ShowMessage
$C$DW$452	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$452, DW_AT_name("str")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$452, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1128 | void ShowMessage(unsigned char *str) // 3                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowMessage                  FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_ShowMessage:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR2   assigned to _str
$C$DW$453	.dwtag  DW_TAG_variable
	.dwattr $C$DW$453, DW_AT_name("str")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$453, DW_AT_location[DW_OP_reg8]

        MOVL      XAR2,XAR4             ; [CPU_] |1129| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1130,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1130 | ssprintf(" %s ",str);                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL63        ; [CPU_U] |1130| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1130| 
        MOVL      *-SP[4],XAR2          ; [CPU_] |1130| 
$C$DW$454	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$454, DW_AT_low_pc(0x00)
	.dwattr $C$DW$454, DW_AT_name("_ssprintf")
	.dwattr $C$DW$454, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |1130| 
        ; call occurs [#_ssprintf] ; [] |1130| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1131,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1131 | ShowMessageTip((char *)str,THIRDSHOW);      //3 向手操器显示     
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |1131| 
        MOVL      XAR4,XAR2             ; [CPU_] |1131| 
$C$DW$455	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$455, DW_AT_low_pc(0x00)
	.dwattr $C$DW$455, DW_AT_name("_ShowMessageTip")
	.dwattr $C$DW$455, DW_AT_TI_call

        LCR       #_ShowMessageTip      ; [CPU_] |1131| 
        ; call occurs [#_ShowMessageTip] ; [] |1131| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1132,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 9
$C$DW$456	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$456, DW_AT_low_pc(0x00)
	.dwattr $C$DW$456, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$451, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$451, DW_AT_TI_end_line(0x46c)
	.dwattr $C$DW$451, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$451

	.sect	".text"
	.clink
	.global	_ShowBarrierStopMessage

$C$DW$457	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$457, DW_AT_name("ShowBarrierStopMessage")
	.dwattr $C$DW$457, DW_AT_low_pc(_ShowBarrierStopMessage)
	.dwattr $C$DW$457, DW_AT_high_pc(0x00)
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_ShowBarrierStopMessage")
	.dwattr $C$DW$457, DW_AT_external
	.dwattr $C$DW$457, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$457, DW_AT_TI_begin_line(0x495)
	.dwattr $C$DW$457, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$457, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1174,column 1,is_stmt,address _ShowBarrierStopMessage,isa 0

	.dwfde $C$DW$CIE, _ShowBarrierStopMessage
;----------------------------------------------------------------------
; 1173 | void ShowBarrierStopMessage(void)                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowBarrierStopMessage       FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ShowBarrierStopMessage:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1175 | if((MachineModel == SC_MACHINE) || (MachineModel == SC_TMACHINE) || (Ma
;     | chineModel == GLK_MACHINE))                                            
; 1176 |                 ShowMessageA("Knocked stop"); //撞停                 
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |1175| 
        CMPB      AL,#11                ; [CPU_] |1175| 
        B         $C$L135,EQ            ; [CPU_] |1175| 
        ; branchcc occurs ; [] |1175| 
        CMPB      AL,#12                ; [CPU_] |1175| 
        B         $C$L135,EQ            ; [CPU_] |1175| 
        ; branchcc occurs ; [] |1175| 
        CMPB      AL,#13                ; [CPU_] |1175| 
        B         $C$L135,EQ            ; [CPU_] |1175| 
        ; branchcc occurs ; [] |1175| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1177,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1177 | else    ShowMessageA("Barrier stop"); //有障碍物                   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL64        ; [CPU_U] |1177| 
$C$DW$458	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$458, DW_AT_low_pc(0x00)
	.dwattr $C$DW$458, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$458, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1177| 
        ; call occurs [#_ShowMessageA] ; [] |1177| 
        B         $C$L136,UNC           ; [CPU_] |1177| 
        ; branch occurs ; [] |1177| 
$C$L135:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1176,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL65        ; [CPU_U] |1176| 
$C$DW$459	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$459, DW_AT_low_pc(0x00)
	.dwattr $C$DW$459, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$459, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1176| 
        ; call occurs [#_ShowMessageA] ; [] |1176| 
$C$L136:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1178,column 1,is_stmt,isa 0
$C$DW$460	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$460, DW_AT_low_pc(0x00)
	.dwattr $C$DW$460, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$457, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$457, DW_AT_TI_end_line(0x49a)
	.dwattr $C$DW$457, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$457

	.sect	".text"
	.clink
	.global	_ShowErrorMessage

$C$DW$461	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$461, DW_AT_name("ShowErrorMessage")
	.dwattr $C$DW$461, DW_AT_low_pc(_ShowErrorMessage)
	.dwattr $C$DW$461, DW_AT_high_pc(0x00)
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_ShowErrorMessage")
	.dwattr $C$DW$461, DW_AT_external
	.dwattr $C$DW$461, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$461, DW_AT_TI_begin_line(0x4a2)
	.dwattr $C$DW$461, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$461, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1187,column 1,is_stmt,address _ShowErrorMessage,isa 0

	.dwfde $C$DW$CIE, _ShowErrorMessage
$C$DW$462	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$462, DW_AT_name("ErrorCode")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_ErrorCode")
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$462, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1186 | void ShowErrorMessage(int ErrorCode) //显示出错信息              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowErrorMessage             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ShowErrorMessage:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _ErrorCode
$C$DW$463	.dwtag  DW_TAG_variable
	.dwattr $C$DW$463, DW_AT_name("ErrorCode")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_ErrorCode")
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$463, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 1188 | //char str[3];                                                         
;----------------------------------------------------------------------
        MOVZ      AR6,AL                ; [CPU_] |1187| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1189,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1189 | switch(ErrorCode)       //根据返回值显示                        
; 1191 |         case SUCCEED:   //无警报 ,直通                            
; 1192 |                  //ShowMessageA("DSP in alarm!"); //dsp 状态 出错  
; 1193 |                  break;                                                
; 1194 |         case PAUSE:             //不可能出错                      
; 1195 |         case CANCEL:                                                   
; 1196 |                 AlarmStatus = ShowPauseCase();  //显示暂停原因   
; 1197 |                 if(AlarmStatus == SUCCEED) AlarmStatus = PAUSE;        
; 1198 |                 break;                                                 
; 1199 |         case QUEUEOVER: //队列溢出                                 
; 1200 |                 SetSvon(ALLMOTOR,0);    //断开所有电机           
; 1201 |                 ShowMessageA("Queue over flow");        //             
; 1202 |                 break;                                                 
; 1203 |         //--GLK  EOT 刀方向不正确 -----------                    
; 1204 |         case EOTBREAKSTOP:                                             
; 1205 |                 ShowMessageA("Pleas Rerotate"); //                     
; 1206 |                 break;                                                 
; 1207 |         //--GLK  钻 孔 1  不 正 确 -----------                    
; 1208 |         case DRILL1ALARMBREAK:                                         
; 1209 |                 ShowMessageA("Drill1 error!");  //                     
; 1210 |                 break;                                                 
; 1211 |         //--GLK  钻 孔 2 不 -----------                          
; 1212 |         case DRILL2ALARMBREAK:                                         
; 1213 |                 ShowMessageA("Drill2 error!");  //                     
; 1214 |                 break;                                                 
; 1216 |         //----------请将刀0设为EOT振动刀---------              
; 1217 |         case BLADE0MUSTBEEOT:                                          
; 1218 |                 ShowMessageA("Knife1 is EOT "); //                     
; 1219 |                 break;                                                 
; 1220 | //--------------请重新上电--------------------                    
; 1221 |         case PLEASRESETPOWER:                                          
; 1222 |                 ShowMessageA("Pleas reset power");      //             
; 1223 |                 break;                                                 
; 1224 | //---------------只保存状态, 不需要显示-----自动切割后�
;     | �显示 --------------                                                 
; 1225 |         case DSPRANGEOVER:        //超范围 , 允许从头切割     
; 1226 |                 ShowMessageA("Range Over");                            
; 1227 |                 break;                                                 
; 1228 |         case CRASH_ERR:                                                
; 1229 |                 ShowMessageA("Crash alarm!");                          
; 1230 |                 break;                                                 
; 1232 |         case HIGHRESETERROR:    //high can't reset                     
; 1233 |                 ShowMessageA("high reset error!");                     
; 1234 |                 break;                                                 
; 1235 |         case ROTATERESETERROR:  //Rotate reset error!                  
; 1236 |                 ShowMessageA("Rotate reset err!");                     
; 1237 |                 break;                                                 
; 1238 |         case NEEDREPEATCUTTING: //需初始化,重新切割 先按 canc
;     | el 清除错误                                                        
; 1239 |                 ShowMessageA("Press CANCEL clr! ");                    
; 1240 |                 break;                                                 
; 1241 |         case NEEDREPEATSENDFILE:        //数据已破坏需要重�
;     | �文件                                                                
; 1242 |                 ShowMessageA("Need send file!");                       
; 1243 |                 break;                                                 
; 1244 |         case DSPBARRIER:                                               
; 1245 |                 ShowBarrierStopMessage(); //有障碍物               
; 1246 |                 //ShowMessageA("Barrier stop!");        //有障碍物 
; 1247 |                 break;                                                 
; 1248 | //---------Fpga 读写报警----------------------                     
; 1249 |         case READCRCERR                 :  //读数CRC出错           
; 1250 |                 ShowMessageA(" CRC error!");    //                     
; 1251 |                 break;                                                 
; 1252 |         case INTERRUPTFPGAERR1  :       //Fpga 不能写               
; 1253 |                 ShowMessageA("Fpga Write error!");      //             
; 1254 |                 break;                                                 
; 1255 | //-------电机报警--------------------------------------            
; 1256 |         //case ALMOREMEGENCY:   //报警  (分电机与极限 )        
; 1257 |         //      //设 4电机 的复位标志                          
; 1258 |         //      ShowMessageA(" DSP alarm " );                          
; 1259 |         //      break;                                                 
; 1260 |         case MOTOR1ALM:                                                
; 1261 |                 if(MachineModel == SC_MACHINE || MachineModel == SC_TMA
;     | CHINE || (MachineModel == GLK_MACHINE))                                
; 1262 |                         ShowMessageA("X1 axis alarm!"); //             
; 1263 |                 else                                                   
; 1264 |                         ShowMessageA("X axis alarm!");  //             
; 1265 |                 break;                                                 
; 1266 |         case MOTOR2ALM:                                                
; 1267 |                 ShowMessageA("Y axis alarm!");  //                     
; 1268 |                 break;                                                 
; 1269 |         case LIMITALM1:                                                
; 1270 |                 ShowMessageA("L limit alarm!"); //                     
; 1271 |                 break;                                                 
; 1272 |         case LIMITALM2:                                                
; 1273 |                 ShowMessageA("Y limit alarm!"); //                     
; 1274 |                 break;                                                 
; 1275 |         case EMGALM:                                                   
; 1276 |                 SetSvon(ALLMOTOR,0);    //                             
; 1277 |                 ShowMessageA("EMG alarm!");     //                     
; 1278 |                 break;                                                 
; 1279 |         case    MOTOR3ALM:              //旋转警报                 
; 1280 |                 ShowMessageA("Rotate axis alarm!");     //
;     |                                                                        
; 1281 |                 break;                                                 
; 1282 |         case    MOTOR4ALM:              //高度警报                 
; 1283 |                 if(MachineModel == SC_MACHINE || MachineModel == SC_TMA
;     | CHINE || (MachineModel == GLK_MACHINE))                                
; 1284 |                         ShowMessageA("X2 axis alarm!"); //             
; 1285 |                 else                                                   
; 1286 |                         ShowMessageA("High axis alarm!");       //
;     |                                                                        
; 1287 |                 break;                                                 
; 1288 |         case    MOTOR5ALM:              //EK X2 电机报警 , 台达 B
;     | KL2 旋转                                                             
; 1289 |                 //if(MachineModel == EK_MACHINE)        //EK X2        
; 1290 |                 //      ShowMessageA("X2 axis alarm!"); //             
; 1291 |                 //else                                                 
; 1292 |                 if(SpecialPara.Head_model == DELTAMOTOR2)              
; 1293 |                         ShowMessageA("Rota2 axis alarm!");      //
;     |                                                                        
; 1294 |                 else                                                   
; 1295 |                         ShowMessageA("V axis alarm!");  //             
; 1296 |                 break;                                                 
; 1297 |         case   MOTOR6ALM:       //                                     
; 1298 |                 if(SpecialPara.Head_model == DELTAMOTOR2)              
; 1299 |                         ShowMessageA("High2 axis alarm!");      //
;     |                                                                        
; 1300 |                 else                                                   
; 1301 |                         ShowMessageA("W axis alarm!");  //             
; 1302 |                 break;                                                 
; 1303 | //--------C board alarm----------------------                          
; 1304 |         case  CBAOARCOMMERROR:   //c board 气域通信故障          
; 1305 |                 ShowMessageA("CPCB comm alarm!");       //
;     |                                                                        
; 1307 |                 break;                                                 
; 1308 |         case  COMMSEND10ERROR:   //10 times is bad, c board 其它故�
;     | �,可能命令错,或 mcu程序不对或 没铣刀                     
; 1309 |                 ShowMessageA("Com 10 times err!");      //
;     |                                                                        
; 1310 |                 break;                                                 
; 1311 |         case  MILLINGERROR:                //铣刀出错              
; 1312 |                 ShowMessageA("Milling alarm!"); //
;     |                                                                        
; 1313 |                 break;                                                 
; 1314 |         //case  WINDINGAREAERROR:       //气域电机坏或电位器�
;     | �,或继电器跳开                                                   
; 1315 |         //      ShowMessageA("C Motor DWQ err");        //             
; 1316 |         //      break;                                                 
; 1317 |         //case QIYUMOTORERROR:  // 气 域 电 机 故 障             
; 1318 |         //      ShowMessageA("C Motor error");  //                     
; 1319 |         //      break;                                                 
; 1320 |         //case QIYUMOTORDIRERR:                                        
; 1321 |         //      ShowMessageA("QiYu Dir err");   //  气 域 电 机 方
;     |  向 反                                                               
; 1322 |         //      break;                                                 
; 1323 |         case MILLCANTSTART:                                            
; 1324 |                 ShowMessageA("Mill can't start");       //
;     |                                                                        
; 1325 |                 break;                                                 
; 1326 |         case MILLCANTSTOP:                                             
; 1327 |                 ShowMessageA("Mill can't stop");        //
;     |                                                                        
; 1328 |                 break;                                                 
; 1330 |         case  CBOARDOTHERERROR: //C 板 查询状态                   
; 1332 | //                      U16 CPCBErrorCode;                             
; 1333 | //                      int nRet;                                      
; 1334 | //                      nRet = GetCBoardErrMark(GETCBOARDERRMARK,&CPCBE
;     | rrorCode);       //取 出错 码                                      
; 1335 | //                      if(nRet != SUCCEED)             ShowMessageA("C
;     | PCB err!");      //      显示 C 板出错码                         
; 1336 | //                      else    ShowMessageB("CPCB err:",CBoardMark);
;     |  //      显示 C 板出错码                                         
; 1337 |                 break;                                                 
; 1339 |         case NOMILLINGFUNCTION:                                        
; 1340 |                 ShowMessageA("There's no milling");                    
; 1341 |                 break;  //无铣刀                                    
; 1342 |         //case  QIFAERROR:                      //气阀错误         
; 1343 |         //      ErrorHandler(ErrorCode);        //显示出错号      
; 1344 |         //      //ShowMessageA("C PCB alarm!"); //                     
; 1345 |         //      break;                                                 
; 1346 | //----------- 刀 智 能 报 警 -----------------------              
; 1347 |         case  MANUALPADBREAK:   //  手 操 器 断 线                
; 1348 |                 ShowMessageA("Manual pad break");                      
; 1349 |                 break;                                                 
; 1350 |         //case  GLKKIZEROERROR: // 刀 智 能 传 感 零 点 出 错
;     | , 请 将 零 点 调 到 95~160 之 间                               
; 1351 |         //      ShowMessageA("Ki sensor error");                       
; 1352 |         //      break;                                                 
; 1353 |         case  MANUALPADVERERROR:        //  手 操 器 版 本 不 对
;     | , 请 换 成 多 裁 的 手 操 器 版 本                          
; 1354 |                 ShowMessageA("Pad version error");                     
; 1355 |                 break;                                                 
; 1356 |         case PANNELCOMBREAK: // 面 板 操 控 器 传 输 中 断, �
;     | � 智 能, 气 压 检 测 无 � 进 行 , 请 检 测 � 信 线   
; 1357 |                 ShowMessageA("Sensor com break");                      
; 1358 |                 break;                                                 
; 1359 |         case PRESSURETOOHIGH:   //              0x91    // 负 气 压
;     | 太 高, 不 能 送 料                                               
; 1360 |                 ShowMessageA("Neg Pressure too high");                 
; 1361 |                 break;                                                 
; 1362 |         //case INISYSTEMTOBOOT:                                        
; 1363 |         //      ShowMessageA("INI,Please reboot");      // 系 统 初
;     | 始 化 , 请 重 开 机                                              
; 1364 |         //      break;                                                 
; 1365 |         //---------GLK 显 示 ----------                              
; 1366 |         case GLKFUNSET_ERR:             // 多 裁 功 能 设 置 不
;     | 成 功                                                                
; 1367 |                 ShowMessageA("FUNC set error");                        
; 1368 |                 break;                                                 
; 1369 |         case PRESSSTARTKEY:             //  请 按 下 GLK " 使 能 "
;     |  键 , 其 它 : 请 按 " 确 定 " 键                               
;----------------------------------------------------------------------
        CMPB      AL,#73                ; [CPU_] |1189| 
        B         $C$L140,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#73                ; [CPU_] |1189| 
        B         $C$L190,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#50                ; [CPU_] |1189| 
        B         $C$L138,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#50                ; [CPU_] |1189| 
        B         $C$L197,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#3                 ; [CPU_] |1189| 
        B         $C$L137,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#3                 ; [CPU_] |1189| 
        B         $C$L156,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#0                 ; [CPU_] |1189| 
        B         $C$L202,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#1                 ; [CPU_] |1189| 
        B         $C$L156,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#2                 ; [CPU_] |1189| 
        B         $C$L201,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L137:    
        CMPB      AL,#23                ; [CPU_] |1189| 
        B         $C$L200,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#37                ; [CPU_] |1189| 
        B         $C$L199,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#45                ; [CPU_] |1189| 
        B         $C$L198,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L138:    
        CMPB      AL,#68                ; [CPU_] |1189| 
        B         $C$L139,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#68                ; [CPU_] |1189| 
        B         $C$L193,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#51                ; [CPU_] |1189| 
        B         $C$L196,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#63                ; [CPU_] |1189| 
        B         $C$L195,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#64                ; [CPU_] |1189| 
        B         $C$L194,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L139:    
        CMPB      AL,#70                ; [CPU_] |1189| 
        B         $C$L154,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#71                ; [CPU_] |1189| 
        B         $C$L192,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#72                ; [CPU_] |1189| 
        B         $C$L191,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L140:    
        CMPB      AL,#88                ; [CPU_] |1189| 
        B         $C$L142,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#88                ; [CPU_] |1189| 
        B         $C$L184,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#81                ; [CPU_] |1189| 
        B         $C$L141,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#81                ; [CPU_] |1189| 
        B         $C$L187,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#74                ; [CPU_] |1189| 
        B         $C$L189,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#75                ; [CPU_] |1189| 
        B         $C$L188,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#76                ; [CPU_] |1189| 
        B         $C$L152,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L141:    
        CMPB      AL,#82                ; [CPU_] |1189| 
        B         $C$L186,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#83                ; [CPU_] |1189| 
        B         $C$L185,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#85                ; [CPU_] |1189| 
        B         $C$L202,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L142:    
        CMPB      AL,#151               ; [CPU_] |1189| 
        B         $C$L143,GT            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#139               ; [CPU_] |1189| 
        B         $C$L145,GEQ           ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#89                ; [CPU_] |1189| 
        B         $C$L183,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#97                ; [CPU_] |1189| 
        B         $C$L182,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        MOV       AH,AL                 ; [CPU_] |1189| 
        ADDB      AH,#-112              ; [CPU_] |1189| 
        CMPB      AH,#16                ; [CPU_] |1189| 
        B         $C$L144,LOS           ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L143:    
        CMPB      AL,#157               ; [CPU_] |1189| 
        B         $C$L159,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        CMPB      AL,#167               ; [CPU_] |1189| 
        B         $C$L158,EQ            ; [CPU_] |1189| 
        ; branchcc occurs ; [] |1189| 
        B         $C$L157,UNC           ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
$C$L144:    
        ADDB      AL,#-112              ; [CPU_] |1189| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR7,#$C$SW4          ; [CPU_U] |1189| 
        MOV       ACC,AL << #1          ; [CPU_] |1189| 
        MOV       ACC,AL                ; [CPU_] |1189| 
        ADDL      XAR7,ACC              ; [CPU_] |1189| 
        MOVL      XAR7,*XAR7            ; [CPU_] |1189| 
        LB        *XAR7                 ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
	.sect	".switch:_ShowErrorMessage"
	.clink
$C$SW4:	.long	$C$L150	; 112
	.long	$C$L148	; 113
	.long	$C$L157	; 0
	.long	$C$L157	; 0
	.long	$C$L181	; 116
	.long	$C$L180	; 117
	.long	$C$L157	; 0
	.long	$C$L179	; 119
	.long	$C$L157	; 0
	.long	$C$L178	; 121
	.long	$C$L177	; 122
	.long	$C$L176	; 123
	.long	$C$L146	; 124
	.long	$C$L175	; 125
	.long	$C$L174	; 126
	.long	$C$L173	; 127
	.long	$C$L172	; 128
	.sect	".text"
$C$L145:    
        SUB       AL,#139               ; [CPU_] |1189| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR7,#$C$SW5          ; [CPU_U] |1189| 
        MOV       ACC,AL << #1          ; [CPU_] |1189| 
        MOV       ACC,AL                ; [CPU_] |1189| 
        ADDL      XAR7,ACC              ; [CPU_] |1189| 
        MOVL      XAR7,*XAR7            ; [CPU_] |1189| 
        LB        *XAR7                 ; [CPU_] |1189| 
        ; branch occurs ; [] |1189| 
	.sect	".switch:_ShowErrorMessage"
	.clink
$C$SW5:	.long	$C$L171	; 139
	.long	$C$L170	; 140
	.long	$C$L169	; 141
	.long	$C$L168	; 142
	.long	$C$L167	; 143
	.long	$C$L157	; 0
	.long	$C$L166	; 145
	.long	$C$L165	; 146
	.long	$C$L164	; 147
	.long	$C$L163	; 148
	.long	$C$L162	; 149
	.long	$C$L161	; 150
	.long	$C$L160	; 151
	.sect	".text"
$C$L146:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1370,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1370 | if(MachineModel == GLK_MACHINE) ShowMessageA("Press ENABLE key");      
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |1370| 
        CMPB      AL,#13                ; [CPU_] |1370| 
        B         $C$L147,EQ            ; [CPU_] |1370| 
        ; branchcc occurs ; [] |1370| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1371,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1371 | else    ShowMessageA("press ENTER key");                               
; 1372 | break;                                                                 
; 1373 | case VACPRESSERROR:             // 气 压 太 低                     
; 1374 | ShowMessageA("Pressure error!");                                       
; 1375 | break;                                                                 
; 1376 | case PANNELHAVEERROR:   // 操 作 面 板 警 报  标 志 指 示 有
;     |  错 误 存 在                                                       
; 1377 | ShowMessageA("Pannel is EMG !");                                       
; 1378 | break;                                                                 
; 1379 | case PENUNREACHDOWNPOS:                                                
; 1380 | ShowMessageA("Pen0 down unreach");                                     
; 1381 | break;                                                                 
; 1382 | case PENUNREACHUPPOS:                                                  
; 1383 | ShowMessageA("Pen0 up unreach");                                       
; 1384 | break;                                                                 
; 1385 | case PENUNREACHDOWNPOS1:                                               
; 1386 | ShowMessageA("Pen1 down unreach");                                     
; 1387 | break;                                                                 
; 1388 | case PENUNREACHUPPOS1:                                                 
; 1389 | ShowMessageA("Pen1 up unreach");                                       
; 1390 | break;                                                                 
; 1391 | case PENUNREACHDOWNPOS2:                                               
; 1392 | ShowMessageA("Pen2 down unreach");                                     
; 1393 | break;                                                                 
; 1394 | case PENUNREACHUPPOS2:                                                 
; 1395 | ShowMessageA("Pen2 up unreach");                                       
; 1396 | break;                                                                 
; 1397 | case PENUNREACHDOWNPOS3:                                               
; 1398 | ShowMessageA("Pen3 down unreach");                                     
; 1399 | break;                                                                 
; 1400 | case PENUNREACHUPPOS3:                                                 
; 1401 | ShowMessageA("Pen3 up unreach");                                       
; 1402 | break;                                                                 
; 1404 | //----------- 兼 容 错 误 ---------------------------              
; 1405 | case UNKNOWF_AA:        //不能识别弧指令                        
; 1406 | ShowMessageA("Unknow F_AA!");   //                                     
; 1407 | break;                                                                 
; 1408 | case UNKNOWF_CI:        // 不 能 识 别 圆 指 令                 
; 1409 | ShowMessageA("Unknow F_CI!");   //                                     
; 1410 | break;                                                                 
; 1411 | case MOTIONEXCEPTION:                                                  
; 1412 | ShowMessageA("Pause in Manual!");       //      手动按了暂停键  
; 1413 | break;                                                                 
; 1414 | //--------- 双横梁 -------------                                    
; 1415 | //              case CZONETOOSMALL:                                    
; 1416 | //                      printfMutexInfo();      // 显示 pcAZone,ioAZo
;     | ne,CZone, PlotLength                                                   
; 1417 | //                      ShowMessageA("CZone<5cm ");     // C 区太小,
;     |  小于 5cm                                                            
; 1418 | //                      break;                                         
; 1419 | //              case AZONETOOSMALL:  //9E                              
; 1420 | //                      printfMutexInfo();      // 显示 pcAZone,ioAZo
;     | ne,CZone, PlotLength                                                   
; 1421 | //                      ShowMessageA("AZone<15cm + E144!");     // 独�
;     | ��区太小, 小于 10cm                                               
; 1422 | //                      break;                                         
; 1423 | //              case AandCLargeLENGTH: // 9F 双横梁 的 A+C 区 大�
;     | �� 整机长度                                                        
; 1424 | //                      printfMutexInfo();      // 显示 pcAZone,ioAZo
;     | ne,CZone, PlotLength                                                   
; 1425 | //                      ShowMessageA("A+C > length!");  // 独立区太
;     | 小, 小于 10cm                                                       
; 1426 | //                      break;                                         
; 1427 | //              case DUALMACHINESYNERR: // A0 详细信息在产生时�
;     | ��显示 // (断 线 或 短路 ) 双横梁 同步未成功            
; 1428 | //                      ShowMessageA("Mutex SYN fail!");               
; 1429 | //                      break;                                         
; 1430 | //              case MUTEXSINGLEERR:    // A1 互 斥 线 本 身 断 �
;     | �� 或 短路                                                          
; 1431 | //                      ShowMessageA("Mutex break or short");          
; 1432 | //                      break;                                         
; 1433 | //              case MUTEXOTHERMACHINE:          // A2 另一台机器�
;     | ��交汇区                                                            
; 1434 | //                      ShowMessageA("Other be in C!");                
; 1435 | //                      break;                                         
; 1436 | //              case MUTEXSYNBREAKORSHORT:      //A3  同步线断开 ,
;     |  请先连接好 .                                                     
; 1437 | //                      printf("\n:Err--A3,bMutexActive=0, Mutex break
;     | or short, ");                                                          
; 1438 | //              //      if(!bMutexActive)       printf("or short! bMute
;     | xActive=0!");                                                          
; 1439 | //              //      else                            printf("bMutexA
;     | ctive=1");                                                             
; 1440 | //              //      ShowMessageA("MutiSYN Bread or Short!");
;     |  //                                                                    
; 1441 | //                      break;                                         
; 1442 | //              case MUTEXERRORTOLARGE: //A4  DSP 与 PC 的交汇区�
;     | �一致 .                                                              
; 1443 | //                      printfMutexInfo();      // 显示 pcAZone,ioAZo
;     | ne,CZone, PlotLength                                                   
; 1444 | //                      ShowMessageA("Mutex area error!");      //     
; 1445 | //                      break;                                         
; 1446 | //              case DOUBLEBEAMLENERR:  // 双横梁的 机器长度 le
;     | nX 与 数据 长度 不一致, 非同一机器数据    .             
; 1447 | //                      ShowMessageA("Max lenX error!");        //     
; 1448 | //                      break;                                         
; 1449 | //              case PHOTOELECTBAD: // 对刀光电损坏              
; 1450 | //                      ShowMessageA("Photoelectric bad!");     //     
; 1451 | //                      break;                                         
; 1454 | //------------其它报警状态---------------------------------------
;     | ---                                                                    
; 1455 | default:                                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL66        ; [CPU_U] |1371| 
$C$DW$464	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$464, DW_AT_low_pc(0x00)
	.dwattr $C$DW$464, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$464, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1371| 
        ; call occurs [#_ShowMessageA] ; [] |1371| 
        B         $C$L202,UNC           ; [CPU_] |1371| 
        ; branch occurs ; [] |1371| 
$C$L147:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1370,column 36,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL67        ; [CPU_U] |1370| 
$C$DW$465	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$465, DW_AT_low_pc(0x00)
	.dwattr $C$DW$465, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$465, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1370| 
        ; call occurs [#_ShowMessageA] ; [] |1370| 
        B         $C$L202,UNC           ; [CPU_] |1370| 
        ; branch occurs ; [] |1370| 
$C$L148:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1298,column 4,is_stmt,isa 0
        MOVW      DP,#_SpecialPara+1    ; [CPU_U] 
        MOV       AL,@_SpecialPara+1    ; [CPU_] |1298| 
        CMPB      AL,#32                ; [CPU_] |1298| 
        B         $C$L149,EQ            ; [CPU_] |1298| 
        ; branchcc occurs ; [] |1298| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1301,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL68        ; [CPU_U] |1301| 
$C$DW$466	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$466, DW_AT_low_pc(0x00)
	.dwattr $C$DW$466, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$466, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1301| 
        ; call occurs [#_ShowMessageA] ; [] |1301| 
        B         $C$L202,UNC           ; [CPU_] |1301| 
        ; branch occurs ; [] |1301| 
$C$L149:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1299,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL69        ; [CPU_U] |1299| 
$C$DW$467	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$467, DW_AT_low_pc(0x00)
	.dwattr $C$DW$467, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$467, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1299| 
        ; call occurs [#_ShowMessageA] ; [] |1299| 
        B         $C$L202,UNC           ; [CPU_] |1299| 
        ; branch occurs ; [] |1299| 
$C$L150:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1292,column 4,is_stmt,isa 0
        MOVW      DP,#_SpecialPara+1    ; [CPU_U] 
        MOV       AL,@_SpecialPara+1    ; [CPU_] |1292| 
        CMPB      AL,#32                ; [CPU_] |1292| 
        B         $C$L151,EQ            ; [CPU_] |1292| 
        ; branchcc occurs ; [] |1292| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1295,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL70        ; [CPU_U] |1295| 
$C$DW$468	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$468, DW_AT_low_pc(0x00)
	.dwattr $C$DW$468, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$468, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1295| 
        ; call occurs [#_ShowMessageA] ; [] |1295| 
        B         $C$L202,UNC           ; [CPU_] |1295| 
        ; branch occurs ; [] |1295| 
$C$L151:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1293,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL71        ; [CPU_U] |1293| 
$C$DW$469	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$469, DW_AT_low_pc(0x00)
	.dwattr $C$DW$469, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$469, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1293| 
        ; call occurs [#_ShowMessageA] ; [] |1293| 
        B         $C$L202,UNC           ; [CPU_] |1293| 
        ; branch occurs ; [] |1293| 
$C$L152:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1283,column 4,is_stmt,isa 0
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |1283| 
        CMPB      AL,#11                ; [CPU_] |1283| 
        B         $C$L153,EQ            ; [CPU_] |1283| 
        ; branchcc occurs ; [] |1283| 
        CMPB      AL,#12                ; [CPU_] |1283| 
        B         $C$L153,EQ            ; [CPU_] |1283| 
        ; branchcc occurs ; [] |1283| 
        CMPB      AL,#13                ; [CPU_] |1283| 
        B         $C$L153,EQ            ; [CPU_] |1283| 
        ; branchcc occurs ; [] |1283| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1286,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL72        ; [CPU_U] |1286| 
$C$DW$470	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$470, DW_AT_low_pc(0x00)
	.dwattr $C$DW$470, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$470, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1286| 
        ; call occurs [#_ShowMessageA] ; [] |1286| 
        B         $C$L202,UNC           ; [CPU_] |1286| 
        ; branch occurs ; [] |1286| 
$C$L153:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1284,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL73        ; [CPU_U] |1284| 
$C$DW$471	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$471, DW_AT_low_pc(0x00)
	.dwattr $C$DW$471, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$471, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1284| 
        ; call occurs [#_ShowMessageA] ; [] |1284| 
        B         $C$L202,UNC           ; [CPU_] |1284| 
        ; branch occurs ; [] |1284| 
$C$L154:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1261,column 4,is_stmt,isa 0
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |1261| 
        CMPB      AL,#11                ; [CPU_] |1261| 
        B         $C$L155,EQ            ; [CPU_] |1261| 
        ; branchcc occurs ; [] |1261| 
        CMPB      AL,#12                ; [CPU_] |1261| 
        B         $C$L155,EQ            ; [CPU_] |1261| 
        ; branchcc occurs ; [] |1261| 
        CMPB      AL,#13                ; [CPU_] |1261| 
        B         $C$L155,EQ            ; [CPU_] |1261| 
        ; branchcc occurs ; [] |1261| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1264,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL74        ; [CPU_U] |1264| 
$C$DW$472	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$472, DW_AT_low_pc(0x00)
	.dwattr $C$DW$472, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$472, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1264| 
        ; call occurs [#_ShowMessageA] ; [] |1264| 
        B         $C$L202,UNC           ; [CPU_] |1264| 
        ; branch occurs ; [] |1264| 
$C$L155:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1262,column 5,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL75        ; [CPU_U] |1262| 
$C$DW$473	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$473, DW_AT_low_pc(0x00)
	.dwattr $C$DW$473, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$473, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1262| 
        ; call occurs [#_ShowMessageA] ; [] |1262| 
        B         $C$L202,UNC           ; [CPU_] |1262| 
        ; branch occurs ; [] |1262| 
$C$L156:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1196,column 4,is_stmt,isa 0
$C$DW$474	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$474, DW_AT_low_pc(0x00)
	.dwattr $C$DW$474, DW_AT_name("_ShowPauseCase")
	.dwattr $C$DW$474, DW_AT_TI_call

        LCR       #_ShowPauseCase       ; [CPU_] |1196| 
        ; call occurs [#_ShowPauseCase] ; [] |1196| 
        MOVW      DP,#_AlarmStatus      ; [CPU_U] 
        CMPB      AL,#0                 ; [CPU_] |1196| 
        MOV       @_AlarmStatus,AL      ; [CPU_] |1196| 
        B         $C$L202,NEQ           ; [CPU_] |1196| 
        ; branchcc occurs ; [] |1196| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1197,column 31,is_stmt,isa 0
        MOVB      @_AlarmStatus,#1,UNC  ; [CPU_] |1197| 
        B         $C$L202,UNC           ; [CPU_] |1197| 
        ; branch occurs ; [] |1197| 
$C$L157:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1456,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1456 | ErrorHandler(ErrorCode);        //显示出错号                      
; 1457 | //ShowMessageA("Unknow error!");        //有障碍物                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |1456| 
$C$DW$475	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$475, DW_AT_low_pc(0x00)
	.dwattr $C$DW$475, DW_AT_name("_ErrorHandler")
	.dwattr $C$DW$475, DW_AT_TI_call

        LCR       #_ErrorHandler        ; [CPU_] |1456| 
        ; call occurs [#_ErrorHandler] ; [] |1456| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1458,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1458 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L202,UNC           ; [CPU_] |1458| 
        ; branch occurs ; [] |1458| 
$C$L158:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1229,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL76        ; [CPU_U] |1229| 
$C$DW$476	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$476, DW_AT_low_pc(0x00)
	.dwattr $C$DW$476, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$476, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1229| 
        ; call occurs [#_ShowMessageA] ; [] |1229| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1230,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1230| 
        ; branch occurs ; [] |1230| 
$C$L159:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1412,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL77        ; [CPU_U] |1412| 
$C$DW$477	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$477, DW_AT_low_pc(0x00)
	.dwattr $C$DW$477, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$477, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1412| 
        ; call occurs [#_ShowMessageA] ; [] |1412| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1413,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1413| 
        ; branch occurs ; [] |1413| 
$C$L160:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1401,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL78        ; [CPU_U] |1401| 
$C$DW$478	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$478, DW_AT_low_pc(0x00)
	.dwattr $C$DW$478, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$478, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1401| 
        ; call occurs [#_ShowMessageA] ; [] |1401| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1402,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1402| 
        ; branch occurs ; [] |1402| 
$C$L161:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1398,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL79        ; [CPU_U] |1398| 
$C$DW$479	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$479, DW_AT_low_pc(0x00)
	.dwattr $C$DW$479, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$479, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1398| 
        ; call occurs [#_ShowMessageA] ; [] |1398| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1399,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1399| 
        ; branch occurs ; [] |1399| 
$C$L162:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1395,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL80        ; [CPU_U] |1395| 
$C$DW$480	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$480, DW_AT_low_pc(0x00)
	.dwattr $C$DW$480, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$480, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1395| 
        ; call occurs [#_ShowMessageA] ; [] |1395| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1396,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1396| 
        ; branch occurs ; [] |1396| 
$C$L163:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1392,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL81        ; [CPU_U] |1392| 
$C$DW$481	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$481, DW_AT_low_pc(0x00)
	.dwattr $C$DW$481, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$481, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1392| 
        ; call occurs [#_ShowMessageA] ; [] |1392| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1393,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1393| 
        ; branch occurs ; [] |1393| 
$C$L164:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1389,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL82        ; [CPU_U] |1389| 
$C$DW$482	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$482, DW_AT_low_pc(0x00)
	.dwattr $C$DW$482, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$482, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1389| 
        ; call occurs [#_ShowMessageA] ; [] |1389| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1390,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1390| 
        ; branch occurs ; [] |1390| 
$C$L165:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1386,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL83        ; [CPU_U] |1386| 
$C$DW$483	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$483, DW_AT_low_pc(0x00)
	.dwattr $C$DW$483, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$483, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1386| 
        ; call occurs [#_ShowMessageA] ; [] |1386| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1387,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1387| 
        ; branch occurs ; [] |1387| 
$C$L166:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1360,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL84        ; [CPU_U] |1360| 
$C$DW$484	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$484, DW_AT_low_pc(0x00)
	.dwattr $C$DW$484, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$484, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1360| 
        ; call occurs [#_ShowMessageA] ; [] |1360| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1361,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1361| 
        ; branch occurs ; [] |1361| 
$C$L167:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1213,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL85        ; [CPU_U] |1213| 
$C$DW$485	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$485, DW_AT_low_pc(0x00)
	.dwattr $C$DW$485, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$485, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1213| 
        ; call occurs [#_ShowMessageA] ; [] |1213| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1214,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1214| 
        ; branch occurs ; [] |1214| 
$C$L168:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1209,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL86        ; [CPU_U] |1209| 
$C$DW$486	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$486, DW_AT_low_pc(0x00)
	.dwattr $C$DW$486, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$486, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1209| 
        ; call occurs [#_ShowMessageA] ; [] |1209| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1210,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1210| 
        ; branch occurs ; [] |1210| 
$C$L169:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1205,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL87        ; [CPU_U] |1205| 
$C$DW$487	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$487, DW_AT_low_pc(0x00)
	.dwattr $C$DW$487, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$487, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1205| 
        ; call occurs [#_ShowMessageA] ; [] |1205| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1206,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1206| 
        ; branch occurs ; [] |1206| 
$C$L170:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1218,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL88        ; [CPU_U] |1218| 
$C$DW$488	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$488, DW_AT_low_pc(0x00)
	.dwattr $C$DW$488, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$488, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1218| 
        ; call occurs [#_ShowMessageA] ; [] |1218| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1219,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1219| 
        ; branch occurs ; [] |1219| 
$C$L171:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1222,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL89        ; [CPU_U] |1222| 
$C$DW$489	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$489, DW_AT_low_pc(0x00)
	.dwattr $C$DW$489, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$489, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1222| 
        ; call occurs [#_ShowMessageA] ; [] |1222| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1223,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1223| 
        ; branch occurs ; [] |1223| 
$C$L172:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1383,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL90        ; [CPU_U] |1383| 
$C$DW$490	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$490, DW_AT_low_pc(0x00)
	.dwattr $C$DW$490, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$490, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1383| 
        ; call occurs [#_ShowMessageA] ; [] |1383| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1384,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1384| 
        ; branch occurs ; [] |1384| 
$C$L173:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1380,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL91        ; [CPU_U] |1380| 
$C$DW$491	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$491, DW_AT_low_pc(0x00)
	.dwattr $C$DW$491, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$491, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1380| 
        ; call occurs [#_ShowMessageA] ; [] |1380| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1381,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1381| 
        ; branch occurs ; [] |1381| 
$C$L174:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1377,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL92        ; [CPU_U] |1377| 
$C$DW$492	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$492, DW_AT_low_pc(0x00)
	.dwattr $C$DW$492, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$492, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1377| 
        ; call occurs [#_ShowMessageA] ; [] |1377| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1378,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1378| 
        ; branch occurs ; [] |1378| 
$C$L175:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1374,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL93        ; [CPU_U] |1374| 
$C$DW$493	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$493, DW_AT_low_pc(0x00)
	.dwattr $C$DW$493, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$493, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1374| 
        ; call occurs [#_ShowMessageA] ; [] |1374| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1375,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1375| 
        ; branch occurs ; [] |1375| 
$C$L176:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1367,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL94        ; [CPU_U] |1367| 
$C$DW$494	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$494, DW_AT_low_pc(0x00)
	.dwattr $C$DW$494, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$494, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1367| 
        ; call occurs [#_ShowMessageA] ; [] |1367| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1368,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1368| 
        ; branch occurs ; [] |1368| 
$C$L177:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1357,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL95        ; [CPU_U] |1357| 
$C$DW$495	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$495, DW_AT_low_pc(0x00)
	.dwattr $C$DW$495, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$495, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1357| 
        ; call occurs [#_ShowMessageA] ; [] |1357| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1358,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1358| 
        ; branch occurs ; [] |1358| 
$C$L178:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1354,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL96        ; [CPU_U] |1354| 
$C$DW$496	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$496, DW_AT_low_pc(0x00)
	.dwattr $C$DW$496, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$496, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1354| 
        ; call occurs [#_ShowMessageA] ; [] |1354| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1355,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1355| 
        ; branch occurs ; [] |1355| 
$C$L179:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1348,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL97        ; [CPU_U] |1348| 
$C$DW$497	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$497, DW_AT_low_pc(0x00)
	.dwattr $C$DW$497, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$497, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1348| 
        ; call occurs [#_ShowMessageA] ; [] |1348| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1349,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1349| 
        ; branch occurs ; [] |1349| 
$C$L180:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1327,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL98        ; [CPU_U] |1327| 
$C$DW$498	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$498, DW_AT_low_pc(0x00)
	.dwattr $C$DW$498, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$498, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1327| 
        ; call occurs [#_ShowMessageA] ; [] |1327| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1328,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1328| 
        ; branch occurs ; [] |1328| 
$C$L181:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1324,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL99        ; [CPU_U] |1324| 
$C$DW$499	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$499, DW_AT_low_pc(0x00)
	.dwattr $C$DW$499, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$499, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1324| 
        ; call occurs [#_ShowMessageA] ; [] |1324| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1325,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1325| 
        ; branch occurs ; [] |1325| 
$C$L182:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1340,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL100       ; [CPU_U] |1340| 
$C$DW$500	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$500, DW_AT_low_pc(0x00)
	.dwattr $C$DW$500, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$500, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1340| 
        ; call occurs [#_ShowMessageA] ; [] |1340| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1341,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1341| 
        ; branch occurs ; [] |1341| 
$C$L183:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1409,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL101       ; [CPU_U] |1409| 
$C$DW$501	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$501, DW_AT_low_pc(0x00)
	.dwattr $C$DW$501, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$501, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1409| 
        ; call occurs [#_ShowMessageA] ; [] |1409| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1410,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1410| 
        ; branch occurs ; [] |1410| 
$C$L184:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1406,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL102       ; [CPU_U] |1406| 
$C$DW$502	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$502, DW_AT_low_pc(0x00)
	.dwattr $C$DW$502, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$502, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1406| 
        ; call occurs [#_ShowMessageA] ; [] |1406| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1407,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1407| 
        ; branch occurs ; [] |1407| 
$C$L185:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1312,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL103       ; [CPU_U] |1312| 
$C$DW$503	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$503, DW_AT_low_pc(0x00)
	.dwattr $C$DW$503, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$503, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1312| 
        ; call occurs [#_ShowMessageA] ; [] |1312| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1313,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1313| 
        ; branch occurs ; [] |1313| 
$C$L186:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1309,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL104       ; [CPU_U] |1309| 
$C$DW$504	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$504, DW_AT_low_pc(0x00)
	.dwattr $C$DW$504, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$504, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1309| 
        ; call occurs [#_ShowMessageA] ; [] |1309| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1310,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1310| 
        ; branch occurs ; [] |1310| 
$C$L187:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1305,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL105       ; [CPU_U] |1305| 
$C$DW$505	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$505, DW_AT_low_pc(0x00)
	.dwattr $C$DW$505, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$505, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1305| 
        ; call occurs [#_ShowMessageA] ; [] |1305| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1307,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1307| 
        ; branch occurs ; [] |1307| 
$C$L188:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1280,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL106       ; [CPU_U] |1280| 
$C$DW$506	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$506, DW_AT_low_pc(0x00)
	.dwattr $C$DW$506, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$506, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1280| 
        ; call occurs [#_ShowMessageA] ; [] |1280| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1281,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1281| 
        ; branch occurs ; [] |1281| 
$C$L189:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1276,column 4,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |1276| 
        MOVB      AH,#0                 ; [CPU_] |1276| 
$C$DW$507	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$507, DW_AT_low_pc(0x00)
	.dwattr $C$DW$507, DW_AT_name("_SetSvon")
	.dwattr $C$DW$507, DW_AT_TI_call

        LCR       #_SetSvon             ; [CPU_] |1276| 
        ; call occurs [#_SetSvon] ; [] |1276| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1277,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL107       ; [CPU_U] |1277| 
$C$DW$508	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$508, DW_AT_low_pc(0x00)
	.dwattr $C$DW$508, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$508, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1277| 
        ; call occurs [#_ShowMessageA] ; [] |1277| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1278,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1278| 
        ; branch occurs ; [] |1278| 
$C$L190:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1273,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL108       ; [CPU_U] |1273| 
$C$DW$509	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$509, DW_AT_low_pc(0x00)
	.dwattr $C$DW$509, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$509, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1273| 
        ; call occurs [#_ShowMessageA] ; [] |1273| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1274,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1274| 
        ; branch occurs ; [] |1274| 
$C$L191:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1270,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL109       ; [CPU_U] |1270| 
$C$DW$510	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$510, DW_AT_low_pc(0x00)
	.dwattr $C$DW$510, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$510, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1270| 
        ; call occurs [#_ShowMessageA] ; [] |1270| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1271,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1271| 
        ; branch occurs ; [] |1271| 
$C$L192:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1267,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL110       ; [CPU_U] |1267| 
$C$DW$511	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$511, DW_AT_low_pc(0x00)
	.dwattr $C$DW$511, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$511, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1267| 
        ; call occurs [#_ShowMessageA] ; [] |1267| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1268,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1268| 
        ; branch occurs ; [] |1268| 
$C$L193:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1245,column 4,is_stmt,isa 0
$C$DW$512	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$512, DW_AT_low_pc(0x00)
	.dwattr $C$DW$512, DW_AT_name("_ShowBarrierStopMessage")
	.dwattr $C$DW$512, DW_AT_TI_call

        LCR       #_ShowBarrierStopMessage ; [CPU_] |1245| 
        ; call occurs [#_ShowBarrierStopMessage] ; [] |1245| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1247,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1247| 
        ; branch occurs ; [] |1247| 
$C$L194:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1242,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL111       ; [CPU_U] |1242| 
$C$DW$513	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$513, DW_AT_low_pc(0x00)
	.dwattr $C$DW$513, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$513, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1242| 
        ; call occurs [#_ShowMessageA] ; [] |1242| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1243,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1243| 
        ; branch occurs ; [] |1243| 
$C$L195:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1239,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL112       ; [CPU_U] |1239| 
$C$DW$514	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$514, DW_AT_low_pc(0x00)
	.dwattr $C$DW$514, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$514, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1239| 
        ; call occurs [#_ShowMessageA] ; [] |1239| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1240,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1240| 
        ; branch occurs ; [] |1240| 
$C$L196:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1236,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL113       ; [CPU_U] |1236| 
$C$DW$515	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$515, DW_AT_low_pc(0x00)
	.dwattr $C$DW$515, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$515, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1236| 
        ; call occurs [#_ShowMessageA] ; [] |1236| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1237,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1237| 
        ; branch occurs ; [] |1237| 
$C$L197:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1233,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL114       ; [CPU_U] |1233| 
$C$DW$516	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$516, DW_AT_low_pc(0x00)
	.dwattr $C$DW$516, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$516, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1233| 
        ; call occurs [#_ShowMessageA] ; [] |1233| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1234,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1234| 
        ; branch occurs ; [] |1234| 
$C$L198:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1226,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL115       ; [CPU_U] |1226| 
$C$DW$517	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$517, DW_AT_low_pc(0x00)
	.dwattr $C$DW$517, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$517, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1226| 
        ; call occurs [#_ShowMessageA] ; [] |1226| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1227,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1227| 
        ; branch occurs ; [] |1227| 
$C$L199:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1250,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL116       ; [CPU_U] |1250| 
$C$DW$518	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$518, DW_AT_low_pc(0x00)
	.dwattr $C$DW$518, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$518, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1250| 
        ; call occurs [#_ShowMessageA] ; [] |1250| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1251,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1251| 
        ; branch occurs ; [] |1251| 
$C$L200:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1253,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL117       ; [CPU_U] |1253| 
$C$DW$519	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$519, DW_AT_low_pc(0x00)
	.dwattr $C$DW$519, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$519, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1253| 
        ; call occurs [#_ShowMessageA] ; [] |1253| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1254,column 4,is_stmt,isa 0
        B         $C$L202,UNC           ; [CPU_] |1254| 
        ; branch occurs ; [] |1254| 
$C$L201:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1200,column 4,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |1200| 
        MOVB      AH,#0                 ; [CPU_] |1200| 
$C$DW$520	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$520, DW_AT_low_pc(0x00)
	.dwattr $C$DW$520, DW_AT_name("_SetSvon")
	.dwattr $C$DW$520, DW_AT_TI_call

        LCR       #_SetSvon             ; [CPU_] |1200| 
        ; call occurs [#_SetSvon] ; [] |1200| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1201,column 4,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL118       ; [CPU_U] |1201| 
$C$DW$521	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$521, DW_AT_low_pc(0x00)
	.dwattr $C$DW$521, DW_AT_name("_ShowMessageA")
	.dwattr $C$DW$521, DW_AT_TI_call

        LCR       #_ShowMessageA        ; [CPU_] |1201| 
        ; call occurs [#_ShowMessageA] ; [] |1201| 
$C$L202:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1461,column 1,is_stmt,isa 0
$C$DW$522	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$522, DW_AT_low_pc(0x00)
	.dwattr $C$DW$522, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$461, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$461, DW_AT_TI_end_line(0x5b5)
	.dwattr $C$DW$461, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$461

	.sect	".text"
	.clink
	.global	_GetBitValues

$C$DW$523	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$523, DW_AT_name("GetBitValues")
	.dwattr $C$DW$523, DW_AT_low_pc(_GetBitValues)
	.dwattr $C$DW$523, DW_AT_high_pc(0x00)
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_GetBitValues")
	.dwattr $C$DW$523, DW_AT_external
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$523, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$523, DW_AT_TI_begin_line(0x5b7)
	.dwattr $C$DW$523, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$523, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1464,column 1,is_stmt,address _GetBitValues,isa 0

	.dwfde $C$DW$CIE, _GetBitValues
$C$DW$524	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$524, DW_AT_name("ucWord")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_ucWord")
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$524, DW_AT_location[DW_OP_reg12]

$C$DW$525	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$525, DW_AT_name("bitno")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$525, DW_AT_location[DW_OP_reg0]

$C$DW$526	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$526, DW_AT_name("cnt")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$526, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 1463 | U16 GetBitValues(U32 *ucWord,int bitno,int cnt) // 0<=bitno< 31, 1<= cn
;     | t <8                                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetBitValues                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetBitValues:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _ucWord
$C$DW$527	.dwtag  DW_TAG_variable
	.dwattr $C$DW$527, DW_AT_name("ucWord")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_ucWord")
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$527, DW_AT_location[DW_OP_reg12]

;* T     assigned to _bitno
$C$DW$528	.dwtag  DW_TAG_variable
	.dwattr $C$DW$528, DW_AT_name("bitno")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_bitno")
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$528, DW_AT_location[DW_OP_reg22]

;* AH    assigned to _cnt
$C$DW$529	.dwtag  DW_TAG_variable
	.dwattr $C$DW$529, DW_AT_name("cnt")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$529, DW_AT_location[DW_OP_reg1]

;* AL    assigned to _xi
$C$DW$530	.dwtag  DW_TAG_variable
	.dwattr $C$DW$530, DW_AT_name("xi")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_xi")
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$530, DW_AT_location[DW_OP_reg0]

;* AL    assigned to _value
$C$DW$531	.dwtag  DW_TAG_variable
	.dwattr $C$DW$531, DW_AT_name("value")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$531, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _maskval
$C$DW$532	.dwtag  DW_TAG_variable
	.dwattr $C$DW$532, DW_AT_name("maskval")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_maskval")
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$532, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 1465 | U16 xi;                                                                
; 1466 | U32 value;                                                             
; 1467 | U32 maskval;                                                           
;----------------------------------------------------------------------
        MOV       T,AL                  ; [CPU_] |1464| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1468,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1468 | switch(cnt)     // 浣嶆暟                                           
; 1470 |         //case 0:       maskval = 0; break;                            
; 1471 |         case 1: maskval = 1; break;                                    
; 1472 |         case 2: maskval = 3; break;                                    
; 1473 |         case 3: maskval = 7; break;                                    
; 1474 |         case 4: maskval = 0x0F; break;                                 
; 1475 |         case 5: maskval = 0x1F; break;                                 
; 1476 |         case 6: maskval = 0x3F; break;                                 
; 1477 |         case 7: maskval = 0x7F; break;                                 
; 1478 |         case 8: maskval = 0xFF; break;                                 
;----------------------------------------------------------------------
        MOV       AL,AH                 ; [CPU_] |1468| 
        CMPB      AL,#5                 ; [CPU_] |1468| 
        B         $C$L203,GT            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#5                 ; [CPU_] |1468| 
        B         $C$L208,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#1                 ; [CPU_] |1468| 
        B         $C$L212,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#2                 ; [CPU_] |1468| 
        B         $C$L211,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#3                 ; [CPU_] |1468| 
        B         $C$L210,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#4                 ; [CPU_] |1468| 
        B         $C$L209,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        B         $C$L204,UNC           ; [CPU_] |1468| 
        ; branch occurs ; [] |1468| 
$C$L203:    
        CMPB      AL,#6                 ; [CPU_] |1468| 
        B         $C$L207,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#7                 ; [CPU_] |1468| 
        B         $C$L206,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
        CMPB      AL,#8                 ; [CPU_] |1468| 
        B         $C$L205,EQ            ; [CPU_] |1468| 
        ; branchcc occurs ; [] |1468| 
$C$L204:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1479,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1479 | default: maskval = 0x0F; break;                                        
;----------------------------------------------------------------------
        MOVB      XAR6,#15              ; [CPU_] |1479| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1479,column 28,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1479| 
        ; branch occurs ; [] |1479| 
$C$L205:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1478,column 11,is_stmt,isa 0
        MOVB      XAR6,#255             ; [CPU_] |1478| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1478,column 27,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1478| 
        ; branch occurs ; [] |1478| 
$C$L206:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1477,column 11,is_stmt,isa 0
        MOVB      XAR6,#127             ; [CPU_] |1477| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1477,column 27,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1477| 
        ; branch occurs ; [] |1477| 
$C$L207:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1476,column 11,is_stmt,isa 0
        MOVB      XAR6,#63              ; [CPU_] |1476| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1476,column 27,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1476| 
        ; branch occurs ; [] |1476| 
$C$L208:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1475,column 11,is_stmt,isa 0
        MOVB      XAR6,#31              ; [CPU_] |1475| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1475,column 27,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1475| 
        ; branch occurs ; [] |1475| 
$C$L209:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1474,column 11,is_stmt,isa 0
        MOVB      XAR6,#15              ; [CPU_] |1474| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1474,column 27,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1474| 
        ; branch occurs ; [] |1474| 
$C$L210:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1473,column 11,is_stmt,isa 0
        MOVB      XAR6,#7               ; [CPU_] |1473| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1473,column 24,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1473| 
        ; branch occurs ; [] |1473| 
$C$L211:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1472,column 11,is_stmt,isa 0
        MOVB      XAR6,#3               ; [CPU_] |1472| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1472,column 24,is_stmt,isa 0
        B         $C$L213,UNC           ; [CPU_] |1472| 
        ; branch occurs ; [] |1472| 
$C$L212:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1471,column 11,is_stmt,isa 0
        MOVB      XAR6,#1               ; [CPU_] |1471| 
$C$L213:    
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1481,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1481 | value = *ucWord;                                                       
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1481| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1482,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1482 | xi = (value>>bitno) & maskval; // 取值                               
;----------------------------------------------------------------------
        LSRL      ACC,T                 ; [CPU_] |1482| 
        MOV       AH,AR6                ; [CPU_] |1482| 
        AND       AH,AL                 ; [CPU_] |1482| 
        MOV       AL,AH                 ; [CPU_] |1482| 
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1483,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1483 | return xi;                                                             
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/ShowMessage.c",line 1484,column 1,is_stmt,isa 0
$C$DW$533	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$533, DW_AT_low_pc(0x00)
	.dwattr $C$DW$533, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$523, DW_AT_TI_end_file("F:/iECHO_LASER_cut/ShowMessage.c")
	.dwattr $C$DW$523, DW_AT_TI_end_line(0x5cc)
	.dwattr $C$DW$523, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$523

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" T",0
	.align	2
$C$FSL2:	.string	"%-5.4f",0
	.align	2
$C$FSL3:	.string	"%d",0
	.align	2
$C$FSL4:	.string	" GLSA ",0
	.align	2
$C$FSL5:	.string	" GLK  ",0
	.align	2
$C$FSL6:	.string	" GLSC ",0
	.align	2
$C$FSL7:	.string	"UNKNOW",0
	.align	2
$C$FSL8:	.string	"  PK2 ",0
	.align	2
$C$FSL9:	.string	"  BKM ",0
	.align	2
$C$FSL10:	.string	"  TK  ",0
	.align	2
$C$FSL11:	.string	"  BK  ",0
	.align	2
$C$FSL12:	.string	"  SK  ",0
	.align	2
$C$FSL13:	.string	" SCT  ",0
	.align	2
$C$FSL14:	.string	"  SC  ",0
	.align	2
$C$FSL15:	.string	"%-5hd",0
	.align	2
$C$FSL16:	.string	"Preview",0
	.align	2
$C$FSL17:	.string	"Trans material",0
	.align	2
$C$FSL18:	.string	"MANUAL MOVE",0
	.align	2
$C$FSL19:	.string	"CUTTING",0
	.align	2
$C$FSL20:	.string	"DSP ALARM",0
	.align	2
$C$FSL21:	.string	"DSP IDLE",0
	.align	2
$C$FSL22:	.string	"Find Home",0,0
	.align	2
$C$FSL23:	.string	"Start FPGA",0,0
	.align	2
$C$FSL24:	.string	"Power Up",0,0
	.align	2
$C$FSL25:	.string	"Auto sweep blade",0
	.align	2
$C$FSL26:	.string	"Machine:%s,Longth:%-2.1f,Width:%-2.1f",10,0
	.align	2
$C$FSL27:	.string	"Head:%hu",10,0
	.align	2
$C$FSL28:	.string	"FunCtrl:0x%hX,0x%hX,0x%hX",10,0
	.align	2
$C$FSL29:	.string	"DSPver:%s,   FPGA:%hu",10,0
	.align	2
$C$FSL30:	.string	"Fun1~3:0x%hX,0x%hX,0x%hX",10,0
	.align	2
$C$FSL31:	.string	"Named:%s,serial=%s,",10,0
	.align	2
$C$FSL32:	.string	"T_SUCCEED! ",0
	.align	2
$C$FSL33:	.string	"Total Err:",0
	.align	2
$C$FSL34:	.string	", Page",0
	.align	2
$C$FSL35:	.string	",",0
	.align	2
$C$FSL36:	.string	"bManual:",0
	.align	2
$C$FSL37:	.string	", Status:",0
	.align	2
$C$FSL38:	.string	",Precision=",0
	.align	2
$C$FSL39:	.string	",Filefactor=",0
	.align	2
$C$FSL40:	.string	",Offset_ORG:",0
	.align	2
$C$FSL41:	.string	",funcword1,2,3= ",0
	.align	2
$C$FSL42:	.string	"Name:",0
	.align	2
$C$FSL43:	.string	",REPWR.",0
	.align	2
$C$FSL44:	.string	"wantlen=",0
	.align	2
$C$FSL45:	.string	",reallen=",0
	.align	2
$C$FSL46:	.string	"C:",0
	.align	2
$C$FSL47:	.string	"A:",0
	.align	2
$C$FSL48:	.string	"B:",0
	.align	2
$C$FSL49:	.string	"key:    ",0
	.align	2
$C$FSL50:	.string	"key:%hX",0
	.align	2
$C$FSL51:	.string	";x=%hX,y=%hX",0
	.align	2
$C$FSL52:	.string	10,0
	.align	2
$C$FSL53:	.string	"%s%hX",10,0
	.align	2
$C$FSL54:	.string	"FPA DWRT ERR,No:",0
	.align	2
$C$FSL55:	.string	"FPA DWRT EXIT,NO:",0
	.align	2
$C$FSL56:	.string	"QUEUE TIME TOO LONG,TIMEs(ms):",0
	.align	2
$C$FSL57:	.string	"FPA QWRT ERR,No:",0
	.align	2
$C$FSL58:	.string	"FPA QWRT EXIT,No:",0
	.align	2
$C$FSL59:	.string	"EEPROM INI FLASE,No:",0
	.align	2
$C$FSL60:	.string	"Ram Err:",0
	.align	2
$C$FSL61:	.string	"Ram Err:%-ld,%-ld,no:%-ld",0
	.align	2
$C$FSL62:	.string	"Err-- ",0
	.align	2
$C$FSL63:	.string	" %s ",0
	.align	2
$C$FSL64:	.string	"Barrier stop",0
	.align	2
$C$FSL65:	.string	"Knocked stop",0
	.align	2
$C$FSL66:	.string	"press ENTER key",0
	.align	2
$C$FSL67:	.string	"Press ENABLE key",0
	.align	2
$C$FSL68:	.string	"W axis alarm!",0
	.align	2
$C$FSL69:	.string	"High2 axis alarm!",0
	.align	2
$C$FSL70:	.string	"V axis alarm!",0
	.align	2
$C$FSL71:	.string	"Rota2 axis alarm!",0
	.align	2
$C$FSL72:	.string	"High axis alarm!",0
	.align	2
$C$FSL73:	.string	"X2 axis alarm!",0
	.align	2
$C$FSL74:	.string	"X axis alarm!",0
	.align	2
$C$FSL75:	.string	"X1 axis alarm!",0
	.align	2
$C$FSL76:	.string	"Crash alarm!",0
	.align	2
$C$FSL77:	.string	"Pause in Manual!",0
	.align	2
$C$FSL78:	.string	"Pen3 up unreach",0
	.align	2
$C$FSL79:	.string	"Pen3 down unreach",0
	.align	2
$C$FSL80:	.string	"Pen2 up unreach",0
	.align	2
$C$FSL81:	.string	"Pen2 down unreach",0
	.align	2
$C$FSL82:	.string	"Pen1 up unreach",0
	.align	2
$C$FSL83:	.string	"Pen1 down unreach",0
	.align	2
$C$FSL84:	.string	"Neg Pressure too high",0
	.align	2
$C$FSL85:	.string	"Drill2 error!",0
	.align	2
$C$FSL86:	.string	"Drill1 error!",0
	.align	2
$C$FSL87:	.string	"Pleas Rerotate",0
	.align	2
$C$FSL88:	.string	"Knife1 is EOT ",0
	.align	2
$C$FSL89:	.string	"Pleas reset power",0
	.align	2
$C$FSL90:	.string	"Pen0 up unreach",0
	.align	2
$C$FSL91:	.string	"Pen0 down unreach",0
	.align	2
$C$FSL92:	.string	"Pannel is EMG !",0
	.align	2
$C$FSL93:	.string	"Pressure error!",0
	.align	2
$C$FSL94:	.string	"FUNC set error",0
	.align	2
$C$FSL95:	.string	"Sensor com break",0
	.align	2
$C$FSL96:	.string	"Pad version error",0
	.align	2
$C$FSL97:	.string	"Manual pad break",0
	.align	2
$C$FSL98:	.string	"Mill can't stop",0
	.align	2
$C$FSL99:	.string	"Mill can't start",0
	.align	2
$C$FSL100:	.string	"There's no milling",0
	.align	2
$C$FSL101:	.string	"Unknow F_CI!",0
	.align	2
$C$FSL102:	.string	"Unknow F_AA!",0
	.align	2
$C$FSL103:	.string	"Milling alarm!",0
	.align	2
$C$FSL104:	.string	"Com 10 times err!",0
	.align	2
$C$FSL105:	.string	"CPCB comm alarm!",0
	.align	2
$C$FSL106:	.string	"Rotate axis alarm!",0
	.align	2
$C$FSL107:	.string	"EMG alarm!",0
	.align	2
$C$FSL108:	.string	"Y limit alarm!",0
	.align	2
$C$FSL109:	.string	"L limit alarm!",0
	.align	2
$C$FSL110:	.string	"Y axis alarm!",0
	.align	2
$C$FSL111:	.string	"Need send file!",0
	.align	2
$C$FSL112:	.string	"Press CANCEL clr! ",0
	.align	2
$C$FSL113:	.string	"Rotate reset err!",0
	.align	2
$C$FSL114:	.string	"high reset error!",0
	.align	2
$C$FSL115:	.string	"Range Over",0
	.align	2
$C$FSL116:	.string	" CRC error!",0
	.align	2
$C$FSL117:	.string	"Fpga Write error!",0
	.align	2
$C$FSL118:	.string	"Queue over flow",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_WritePortSCIB
	.global	_ssprintf
	.global	_ShowMessageA
	.global	_CPU_SR_Restore
	.global	_ScibSendDataInInterrupt
	.global	_ctrbit
	.global	_bManualPannel
	.global	_ErrPageNo
	.global	_SendStringToC
	.global	_CPU_SR_Save
	.global	_bAREAWIND
	.global	_bReadFirstErrCode
	.global	_bModeSet
	.global	_bShowInfo
	.global	_bModeRead
	.global	_bCls
	.global	_bManualNamed
	.global	_bManual
	.global	_bReadErrCode
	.global	_bDspread
	.global	_AlarmStatus
	.global	_dspstatus
	.global	_SetSvon
	.global	_GetCurrentErrPageNo
	.global	_GetErrorLength
	.global	_ShowPauseCase
	.global	_ReadFirstErrCode
	.global	_ReadLastErrCode
	.global	_sprintf
	.global	_GetGLKMachineModel
	.global	_IntConvertToStr
	.global	_Precision
	.global	_ramcheck
	.global	_VersionNum
	.global	_FpgaDataBlock
	.global	_SpecialPara
	.global	_m_Para
	.global	_CutterValue_fix
	.global	_memcpy
	.global	U$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$19, DW_AT_name("ConfigAndIOdata_var")
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x09)
$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$534, DW_AT_name("MotorInput")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_MotorInput")
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$535, DW_AT_name("EmgFinishflags")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_EmgFinishflags")
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$536, DW_AT_name("EncoderConfigX2U")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_EncoderConfigX2U")
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$537, DW_AT_name("Motor12Ctr")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_Motor12Ctr")
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$538, DW_AT_name("Motor34Ctr")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_Motor34Ctr")
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$539, DW_AT_name("Motor56Ctr")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_Motor56Ctr")
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$540, DW_AT_name("FpgaIOStatus")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_FpgaIOStatus")
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$19


$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("EmgFlagFinish_BITS")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$541, DW_AT_name("Unused_la1")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_Unused_la1")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$541, DW_AT_bit_size(0x01)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$542, DW_AT_name("Unused_lb1")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_Unused_lb1")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$542, DW_AT_bit_size(0x01)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$543, DW_AT_name("LaserRangeOver")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_LaserRangeOver")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$543, DW_AT_bit_size(0x01)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$544, DW_AT_name("ols10")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_ols10")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$545, DW_AT_name("ols9")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_ols9")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$545, DW_AT_bit_size(0x01)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$546, DW_AT_name("ols8")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_ols8")
	.dwattr $C$DW$546, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$546, DW_AT_bit_size(0x01)
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$547, DW_AT_name("ols7")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_ols7")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$547, DW_AT_bit_size(0x01)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$548, DW_AT_name("Emg")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$549, DW_AT_name("reserved")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_reserved")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$549, DW_AT_bit_size(0x08)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$22, DW_AT_name("EmgFlagFinish_var")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$550, DW_AT_name("all")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$551, DW_AT_name("bit")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("EnCodeData_var")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x0c)
$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$552, DW_AT_name("Encode1Value")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_Encode1Value")
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$553, DW_AT_name("Encode2Value")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_Encode2Value")
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$554, DW_AT_name("Encode3Value")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_Encode3Value")
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$555, DW_AT_name("Encode4Value")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_Encode4Value")
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$556, DW_AT_name("Encode5Value")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_Encode5Value")
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$557, DW_AT_name("Encode6Value")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_Encode6Value")
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("EnCodeRoll_var")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x06)
$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$558, DW_AT_name("Encode6Roll")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_Encode6Roll")
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$559, DW_AT_name("Encode5Roll")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_Encode5Roll")
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$560, DW_AT_name("Encode4Roll")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_Encode4Roll")
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$561, DW_AT_name("Encode3Roll")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_Encode3Roll")
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$562, DW_AT_name("Encode2Roll")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_Encode2Roll")
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$563, DW_AT_name("Encode1Roll")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_Encode1Roll")
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("EncoderConfigX2U_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$564, DW_AT_name("X2Udir")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_X2Udir")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$565, DW_AT_name("X2Upulse")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_X2Upulse")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$566, DW_AT_name("Upcount6")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_Upcount6")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$567, DW_AT_name("Upcount5")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_Upcount5")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$567, DW_AT_bit_size(0x01)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$568, DW_AT_name("Upcount4")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_Upcount4")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$568, DW_AT_bit_size(0x01)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$569, DW_AT_name("Upcount3")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_Upcount3")
	.dwattr $C$DW$569, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$569, DW_AT_bit_size(0x01)
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$570, DW_AT_name("Upcount2")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_Upcount2")
	.dwattr $C$DW$570, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$570, DW_AT_bit_size(0x01)
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$571, DW_AT_name("Upcount1")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_Upcount1")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$571, DW_AT_bit_size(0x01)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$572, DW_AT_name("Reserved")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$572, DW_AT_bit_size(0x08)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("EncoderConfigX2U_var")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$573, DW_AT_name("all")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$574, DW_AT_name("bit")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("FPGADATA_var")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x24)
$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$575, DW_AT_name("Value")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_Value")
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$576, DW_AT_name("Roll")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_Roll")
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$577, DW_AT_name("FpgaError")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_FpgaError")
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$578, DW_AT_name("Version")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_Version")
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$579, DW_AT_name("ConfigandIO")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_ConfigandIO")
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$580, DW_AT_name("bValid")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_bValid")
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$581, DW_AT_name("ErrX")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_ErrX")
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$582, DW_AT_name("ErrY")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_ErrY")
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$583, DW_AT_name("ErrZ")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_ErrZ")
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$584, DW_AT_name("ErrU")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_ErrU")
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x21]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$585, DW_AT_name("ErrV")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_ErrV")
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$586, DW_AT_name("ErrW")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_ErrW")
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x23]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$587	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$28)

$C$DW$T$79	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$587)


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("FpgaError_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$588, DW_AT_name("sacc_sel")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_sacc_sel")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$588, DW_AT_bit_size(0x01)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$589, DW_AT_name("WaitStart")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_WaitStart")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$589, DW_AT_bit_size(0x01)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$590, DW_AT_name("Linear_overflow")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_Linear_overflow")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$590, DW_AT_bit_size(0x01)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$591, DW_AT_name("Sacc_overflow")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_Sacc_overflow")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$591, DW_AT_bit_size(0x01)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$592, DW_AT_name("Sacc_ero")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_Sacc_ero")
	.dwattr $C$DW$592, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$592, DW_AT_bit_size(0x01)
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$593, DW_AT_name("Pulse_ero")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_Pulse_ero")
	.dwattr $C$DW$593, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$593, DW_AT_bit_size(0x01)
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$594, DW_AT_name("Dir_ero")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_Dir_ero")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$594, DW_AT_bit_size(0x01)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$595, DW_AT_name("Emg")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$595, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$595, DW_AT_bit_size(0x01)
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$596, DW_AT_name("Reserved")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$596, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$596, DW_AT_bit_size(0x08)
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("FpgaError_var")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$597, DW_AT_name("all")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$598, DW_AT_name("bit")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("FpgaIOstatus_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$599, DW_AT_name("Aki_bit0")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_Aki_bit0")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$599, DW_AT_bit_size(0x01)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$600, DW_AT_name("Aki_bit1")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_Aki_bit1")
	.dwattr $C$DW$600, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$600, DW_AT_bit_size(0x01)
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$601, DW_AT_name("Cutter2Nopwm")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_Cutter2Nopwm")
	.dwattr $C$DW$601, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$601, DW_AT_bit_size(0x01)
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$602, DW_AT_name("Cutter1Nopwm")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_Cutter1Nopwm")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$603, DW_AT_name("Cutter4OutPut")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_Cutter4OutPut")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$604, DW_AT_name("Cutter3OutPut")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_Cutter3OutPut")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$605, DW_AT_name("Cutter2OutPut")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_Cutter2OutPut")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$606, DW_AT_name("Cutter1OutPut")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_Cutter1OutPut")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$607, DW_AT_name("Reserved")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$607, DW_AT_bit_size(0x08)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("FpgaIOstatus_var")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$608, DW_AT_name("all")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$609, DW_AT_name("bit")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("Motor12Ctr_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$610, DW_AT_name("RES1")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_RES1")
	.dwattr $C$DW$610, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$610, DW_AT_bit_size(0x01)
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$611, DW_AT_name("TL1")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_TL1")
	.dwattr $C$DW$611, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$611, DW_AT_bit_size(0x01)
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$612, DW_AT_name("CLR1")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_CLR1")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$612, DW_AT_bit_size(0x01)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$613, DW_AT_name("SVON1")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_SVON1")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$613, DW_AT_bit_size(0x01)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$614, DW_AT_name("RES2")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_RES2")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$614, DW_AT_bit_size(0x01)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$615, DW_AT_name("TL2")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_TL2")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$615, DW_AT_bit_size(0x01)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$616, DW_AT_name("CLR2")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_CLR2")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$616, DW_AT_bit_size(0x01)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$617, DW_AT_name("SVON2")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_SVON2")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$617, DW_AT_bit_size(0x01)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$618, DW_AT_name("Reserved")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$618, DW_AT_bit_size(0x08)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("Motor12Ctr_var")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$619, DW_AT_name("all")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$620, DW_AT_name("bit")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("Motor12Input_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$621, DW_AT_name("ALM1")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_ALM1")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$621, DW_AT_bit_size(0x01)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$622, DW_AT_name("PELS1")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_PELS1")
	.dwattr $C$DW$622, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$622, DW_AT_bit_size(0x01)
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$623, DW_AT_name("NELS1")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_NELS1")
	.dwattr $C$DW$623, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$623, DW_AT_bit_size(0x01)
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$624, DW_AT_name("OLS1")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_OLS1")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$624, DW_AT_bit_size(0x01)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$625, DW_AT_name("OLS2")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_OLS2")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$625, DW_AT_bit_size(0x01)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$626, DW_AT_name("PSDSP1")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_PSDSP1")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$626, DW_AT_bit_size(0x01)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$627, DW_AT_name("RD1")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_RD1")
	.dwattr $C$DW$627, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$627, DW_AT_bit_size(0x01)
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$628, DW_AT_name("INP1")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_INP1")
	.dwattr $C$DW$628, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$628, DW_AT_bit_size(0x01)
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$629, DW_AT_name("INP2")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_INP2")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$629, DW_AT_bit_size(0x01)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$630, DW_AT_name("NSDSP1")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_NSDSP1")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$630, DW_AT_bit_size(0x01)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$631, DW_AT_name("NELS2")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_NELS2")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$631, DW_AT_bit_size(0x01)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$632, DW_AT_name("PELS2")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_PELS2")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$632, DW_AT_bit_size(0x01)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$633, DW_AT_name("PSDSP2")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_PSDSP2")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$633, DW_AT_bit_size(0x01)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$634, DW_AT_name("NSDSP2")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_NSDSP2")
	.dwattr $C$DW$634, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$634, DW_AT_bit_size(0x01)
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$635, DW_AT_name("ALM2")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_ALM2")
	.dwattr $C$DW$635, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$635, DW_AT_bit_size(0x01)
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$636, DW_AT_name("RD2")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_RD2")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$636, DW_AT_bit_size(0x01)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("Motor12input_var")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$637, DW_AT_name("all")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$638, DW_AT_name("bit")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("Motor34Ctr_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$639, DW_AT_name("RES3")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_RES3")
	.dwattr $C$DW$639, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$639, DW_AT_bit_size(0x01)
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$640, DW_AT_name("TL3")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_TL3")
	.dwattr $C$DW$640, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$640, DW_AT_bit_size(0x01)
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$641, DW_AT_name("CLR3")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_CLR3")
	.dwattr $C$DW$641, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$641, DW_AT_bit_size(0x01)
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$642, DW_AT_name("SVON3")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_SVON3")
	.dwattr $C$DW$642, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$642, DW_AT_bit_size(0x01)
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$643, DW_AT_name("RES4")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_RES4")
	.dwattr $C$DW$643, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$643, DW_AT_bit_size(0x01)
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$644, DW_AT_name("TL4")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_TL4")
	.dwattr $C$DW$644, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$644, DW_AT_bit_size(0x01)
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$645, DW_AT_name("CLR4")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_CLR4")
	.dwattr $C$DW$645, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$645, DW_AT_bit_size(0x01)
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$646, DW_AT_name("SVON4")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_SVON4")
	.dwattr $C$DW$646, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$646, DW_AT_bit_size(0x01)
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$647, DW_AT_name("Reserved")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$647, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$647, DW_AT_bit_size(0x08)
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("Motor34Ctr_var")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$648, DW_AT_name("all")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$649, DW_AT_name("bit")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("Motor34Input_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$650, DW_AT_name("RD4")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_RD4")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$651, DW_AT_name("OLS3")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_OLS3")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$651, DW_AT_bit_size(0x01)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$652, DW_AT_name("PSDSP3")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_PSDSP3")
	.dwattr $C$DW$652, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$652, DW_AT_bit_size(0x01)
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$653, DW_AT_name("PELS3")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_PELS3")
	.dwattr $C$DW$653, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$653, DW_AT_bit_size(0x01)
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$654, DW_AT_name("NSDSP3")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_NSDSP3")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$655, DW_AT_name("NELS3")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_NELS3")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$656, DW_AT_name("INP3")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_INP3")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$657, DW_AT_name("RD3")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_RD3")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$658, DW_AT_name("ALM4")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_ALM4")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$659, DW_AT_name("OLS4")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_OLS4")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$660, DW_AT_name("PELS4")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_PELS4")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$661, DW_AT_name("NELS4")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_NELS4")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$662, DW_AT_name("NSDSP4")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_NSDSP4")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$663, DW_AT_name("PSDSP4")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_PSDSP4")
	.dwattr $C$DW$663, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$663, DW_AT_bit_size(0x01)
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$664, DW_AT_name("INP4")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_INP4")
	.dwattr $C$DW$664, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$664, DW_AT_bit_size(0x01)
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$665, DW_AT_name("ALM3")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_ALM3")
	.dwattr $C$DW$665, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$665, DW_AT_bit_size(0x01)
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("Motor34input_var")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$666, DW_AT_name("all")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$667, DW_AT_name("bit")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("Motor56Ctr_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$668, DW_AT_name("RES5")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_RES5")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$668, DW_AT_bit_size(0x01)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$669, DW_AT_name("TL5")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_TL5")
	.dwattr $C$DW$669, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$669, DW_AT_bit_size(0x01)
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$670, DW_AT_name("CLR5")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_CLR5")
	.dwattr $C$DW$670, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$670, DW_AT_bit_size(0x01)
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$671, DW_AT_name("SVON5")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_SVON5")
	.dwattr $C$DW$671, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$671, DW_AT_bit_size(0x01)
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$672, DW_AT_name("RES6")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_RES6")
	.dwattr $C$DW$672, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$672, DW_AT_bit_size(0x01)
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$673, DW_AT_name("TL6")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_TL6")
	.dwattr $C$DW$673, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$673, DW_AT_bit_size(0x01)
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$674, DW_AT_name("CLR6")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_CLR6")
	.dwattr $C$DW$674, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$674, DW_AT_bit_size(0x01)
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$675, DW_AT_name("SVON6")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_SVON6")
	.dwattr $C$DW$675, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$675, DW_AT_bit_size(0x01)
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$676, DW_AT_name("Reserved")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$676, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$676, DW_AT_bit_size(0x08)
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("Motor56Ctr_var")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$677, DW_AT_name("all")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$678, DW_AT_name("bit")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("Motor56Input_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$679, DW_AT_name("ALM5")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_ALM5")
	.dwattr $C$DW$679, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$679, DW_AT_bit_size(0x01)
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$680, DW_AT_name("OLS5")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_OLS5")
	.dwattr $C$DW$680, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$680, DW_AT_bit_size(0x01)
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$681, DW_AT_name("NELS5")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_NELS5")
	.dwattr $C$DW$681, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$681, DW_AT_bit_size(0x01)
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$682, DW_AT_name("PELS5")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_PELS5")
	.dwattr $C$DW$682, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$682, DW_AT_bit_size(0x01)
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$683, DW_AT_name("NSDSP5")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_NSDSP5")
	.dwattr $C$DW$683, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$683, DW_AT_bit_size(0x01)
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$684, DW_AT_name("PSDSP5")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_PSDSP5")
	.dwattr $C$DW$684, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$684, DW_AT_bit_size(0x01)
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$685, DW_AT_name("INP5")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_INP5")
	.dwattr $C$DW$685, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$685, DW_AT_bit_size(0x01)
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$686, DW_AT_name("RD5")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_RD5")
	.dwattr $C$DW$686, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$686, DW_AT_bit_size(0x01)
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$687, DW_AT_name("ALM6")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_ALM6")
	.dwattr $C$DW$687, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$687, DW_AT_bit_size(0x01)
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$688, DW_AT_name("OLS6")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_OLS6")
	.dwattr $C$DW$688, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$688, DW_AT_bit_size(0x01)
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$689, DW_AT_name("NELS6")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_NELS6")
	.dwattr $C$DW$689, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$689, DW_AT_bit_size(0x01)
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$690, DW_AT_name("PELS6")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_PELS6")
	.dwattr $C$DW$690, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$690, DW_AT_bit_size(0x01)
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$691, DW_AT_name("NSDSP6")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_NSDSP6")
	.dwattr $C$DW$691, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$691, DW_AT_bit_size(0x01)
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$692, DW_AT_name("PSDSP6")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_PSDSP6")
	.dwattr $C$DW$692, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$692, DW_AT_bit_size(0x01)
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$693, DW_AT_name("INP6")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_INP6")
	.dwattr $C$DW$693, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$693, DW_AT_bit_size(0x01)
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$694, DW_AT_name("RD6")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_RD6")
	.dwattr $C$DW$694, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$694, DW_AT_bit_size(0x01)
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("Motor56input_var")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$695, DW_AT_name("all")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$696, DW_AT_name("bit")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("MotorInput_var")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x03)
$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$697, DW_AT_name("Motor12")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_Motor12")
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$698, DW_AT_name("Motor34")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_Motor34")
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$699, DW_AT_name("Motor56")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_Motor56")
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$46, DW_AT_name("_Blade_Info_")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x2c)
$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$700, DW_AT_name("SP_number")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_SP_number")
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$701, DW_AT_name("downDeep2")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_downDeep2")
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$702, DW_AT_name("BladeAngle")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_BladeAngle")
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$703, DW_AT_name("DownSet")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_DownSet")
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$704, DW_AT_name("UpSet")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_UpSet")
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$705, DW_AT_name("UpAngle")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_UpAngle")
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$706, DW_AT_name("CenterOffset")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_CenterOffset")
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$707, DW_AT_name("BladeNum")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_BladeNum")
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$708, DW_AT_name("vel")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$709, DW_AT_name("PenDown_vel")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_PenDown_vel")
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$710, DW_AT_name("PenUp_vel")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_PenUp_vel")
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$711, DW_AT_name("MotionAcc")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_MotionAcc")
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$712, DW_AT_name("PenDownAcc")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_PenDownAcc")
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$713, DW_AT_name("PenDownDepth")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_PenDownDepth")
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$714, DW_AT_name("BeforeDownTime")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_BeforeDownTime")
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$715, DW_AT_name("BeforeUpTime")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_BeforeUpTime")
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$716, DW_AT_name("AfterDownTime")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_AfterDownTime")
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$717, DW_AT_name("AfterUpTime")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_AfterUpTime")
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$718, DW_AT_name("bDir")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_bDir")
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$719, DW_AT_name("Pre_cut")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_Pre_cut")
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$720, DW_AT_name("Post_cut")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_Post_cut")
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$721, DW_AT_name("ChangeAnglePPs")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_ChangeAnglePPs")
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46

$C$DW$T$60	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$60, DW_AT_name("Blade_Info_")
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)


$C$DW$T$61	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$T$61, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x1e4)
$C$DW$722	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$722, DW_AT_upper_bound(0x0a)

	.dwendtag $C$DW$T$61


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("_Blade_Socket_Info_")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x0c)
$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$723, DW_AT_name("BladeSocketOffsetX")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_BladeSocketOffsetX")
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$724	.dwtag  DW_TAG_member
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$724, DW_AT_name("BladeSocketOffsetY")
	.dwattr $C$DW$724, DW_AT_TI_symbol_name("_BladeSocketOffsetY")
	.dwattr $C$DW$724, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$724, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$725, DW_AT_name("BladeSocketAngle")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_BladeSocketAngle")
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$726, DW_AT_name("Revised")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_Revised")
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$727, DW_AT_name("BladeIndex")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$728, DW_AT_name("CtrModel")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_CtrModel")
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$729, DW_AT_name("SocketbDir")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_SocketbDir")
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("Blade_Socket_Info_")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)


$C$DW$T$59	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x54)
$C$DW$730	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$730, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$59


$C$DW$T$55	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$55, DW_AT_name("_CutterParaInfo")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x3b8)
$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$731, DW_AT_name("MachinePara")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_MachinePara")
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$732, DW_AT_name("MotionPara")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_MotionPara")
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$733, DW_AT_name("DesignPara")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_DesignPara")
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$734, DW_AT_name("bSacc")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0x27c]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$735, DW_AT_name("BladeCNT")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_BladeCNT")
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x27d]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$736, DW_AT_name("MaterialDepth")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_MaterialDepth")
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x27e]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$737, DW_AT_name("JianShuBianjie")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_JianShuBianjie")
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x280]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$738, DW_AT_name("GaoDu")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_GaoDu")
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x282]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$739, DW_AT_name("CurrentSpNum")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_CurrentSpNum")
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x284]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$740, DW_AT_name("CurrentSocket")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_CurrentSocket")
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x285]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$741, DW_AT_name("CurrentBladeIndex")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_CurrentBladeIndex")
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x286]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$742, DW_AT_name("CurrentBladeNum")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_CurrentBladeNum")
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x287]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$743, DW_AT_name("CurrentGrade")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_CurrentGrade")
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x288]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$744, DW_AT_name("bFindXYhome")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_bFindXYhome")
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x289]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$745, DW_AT_name("bFindZhome")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_bFindZhome")
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x28a]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$746, DW_AT_name("bFindUhome")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_bFindUhome")
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x28b]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$747, DW_AT_name("Machine_model")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x28c]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$748, DW_AT_name("BaseZfactor")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_BaseZfactor")
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x28e]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$749, DW_AT_name("ArcAgle")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_ArcAgle")
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x290]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$750, DW_AT_name("FileMaxX")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_FileMaxX")
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x292]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$751, DW_AT_name("FileMaxY")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_FileMaxY")
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x294]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$752, DW_AT_name("FileMinX")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_FileMinX")
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x296]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$753, DW_AT_name("FileMinY")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_FileMinY")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x298]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$754, DW_AT_name("ExpandPara")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_ExpandPara")
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x29a]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$755, DW_AT_name("SubPenIndex")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_SubPenIndex")
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b2]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$756, DW_AT_name("maxPenDownDepth")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_maxPenDownDepth")
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b3]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55

$C$DW$T$80	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$80, DW_AT_name("CutterParaInfo")
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)


$C$DW$T$64	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$64, DW_AT_name("_CutterParaInfo_")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x3da)
$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$757, DW_AT_name("TransVel")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_TransVel")
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$758, DW_AT_name("TransLen")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_TransLen")
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$759, DW_AT_name("TransT")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_TransT")
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$760, DW_AT_name("MinLineVel")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_MinLineVel")
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$761, DW_AT_name("Cutting_Vel")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_Cutting_Vel")
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$762, DW_AT_name("UnCutting_Vel")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_UnCutting_Vel")
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$763, DW_AT_name("Start_Vel")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_Start_Vel")
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$764, DW_AT_name("End_Vel")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_End_Vel")
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$765, DW_AT_name("Cutting_acc")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_Cutting_acc")
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$766, DW_AT_name("RotateVel")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_RotateVel")
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$767, DW_AT_name("Empting_acc")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_Empting_acc")
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$768, DW_AT_name("racc")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_racc")
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$769, DW_AT_name("racc1")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_racc1")
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$770, DW_AT_name("ArcAgle")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_ArcAgle")
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$771, DW_AT_name("MaterialDepth")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_MaterialDepth")
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$772, DW_AT_name("JianShuBianjie")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_JianShuBianjie")
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$773, DW_AT_name("GaoDu")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_GaoDu")
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$774, DW_AT_name("Mach_Org")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_Mach_Org")
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$775, DW_AT_name("XY_Factor")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_XY_Factor")
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$776, DW_AT_name("verticalerror")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_verticalerror")
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$777, DW_AT_name("vert_duijiao_L_W")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_vert_duijiao_L_W")
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$778, DW_AT_name("MachineLen")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$779, DW_AT_name("MachineWidth")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_MachineWidth")
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x42]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$780, DW_AT_name("Zrotates")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_Zrotates")
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x46]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$781, DW_AT_name("FlatUpDownSet")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_FlatUpDownSet")
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x4a]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$782, DW_AT_name("Blade_number")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_Blade_number")
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x4e]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$783, DW_AT_name("SocketCNT")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_SocketCNT")
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x4f]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$784, DW_AT_name("Socket_Info")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_Socket_Info")
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$785, DW_AT_name("Blade_Info")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_Blade_Info")
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0xa4]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$786, DW_AT_name("PenNo")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_PenNo")
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x288]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$787, DW_AT_name("PenOffsetXY")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_PenOffsetXY")
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x28c]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$788, DW_AT_name("PenDownT")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_PenDownT")
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x294]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$789, DW_AT_name("RedLightOffsetXY")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_RedLightOffsetXY")
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x298]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$790, DW_AT_name("CameraOffsetXY")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_CameraOffsetXY")
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$791, DW_AT_name("CameraHigh")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_CameraHigh")
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a8]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$792, DW_AT_name("bENVMODE")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_bENVMODE")
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x2b0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$793, DW_AT_name("penpressure")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_penpressure")
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x2b1]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$794, DW_AT_name("ExpandPara")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_ExpandPara")
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c1]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64

$C$DW$T$81	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$81, DW_AT_name("BCutterParaInfo")
	.dwattr $C$DW$T$81, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$T$81, DW_AT_language(DW_LANG_C)


$C$DW$T$65	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$65, DW_AT_name("_DesignPara")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x246)
$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$795, DW_AT_name("Socket_Info")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_Socket_Info")
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$796, DW_AT_name("Blade_Info")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_Blade_Info")
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$797, DW_AT_name("PlotLen")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_PlotLen")
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x238]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$798, DW_AT_name("PlotWide")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_PlotWide")
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x23a]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$799, DW_AT_name("OrgOffsetX")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_OrgOffsetX")
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x23c]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$800, DW_AT_name("OrgOffsetY")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_OrgOffsetY")
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x23e]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$801, DW_AT_name("CameraHigh")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_CameraHigh")
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x240]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$802, DW_AT_name("FlatUpDownSet")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_FlatUpDownSet")
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x242]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$803, DW_AT_name("bENVMODE")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_bENVMODE")
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x244]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65

$C$DW$T$51	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$51, DW_AT_name("DESIGNPARA")
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)


$C$DW$T$66	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$66, DW_AT_name("_ELEMENTObj")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x04)
$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$804, DW_AT_name("bType")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_bType")
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$805, DW_AT_name("keyvalue")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_keyvalue")
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$806, DW_AT_name("handlex")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_handlex")
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$807, DW_AT_name("handley")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_handley")
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66

$C$DW$T$82	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$82, DW_AT_name("ELEMENT")
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$T$82, DW_AT_language(DW_LANG_C)

$C$DW$T$83	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$83, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$T$83, DW_AT_address_class(0x20)


$C$DW$T$67	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$67, DW_AT_name("_MachinePara")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x12)
$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$808, DW_AT_name("Mach_Org_X")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_Mach_Org_X")
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$809, DW_AT_name("Mach_Org_Y")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_Mach_Org_Y")
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$810, DW_AT_name("XYfactor")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$811, DW_AT_name("Xfactor")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_Xfactor")
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$812, DW_AT_name("Yfactor")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_Yfactor")
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$813, DW_AT_name("MachineLen")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$814, DW_AT_name("MachineWide")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$815, DW_AT_name("verticalerror")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_verticalerror")
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$816, DW_AT_name("PPT3OffsetX")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_PPT3OffsetX")
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$817, DW_AT_name("PPT3OffsetY")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_PPT3OffsetY")
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("MACHINEPARA")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)


$C$DW$T$68	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$68, DW_AT_name("_MotionPara")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x24)
$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$818, DW_AT_name("MaxLineVel")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_MaxLineVel")
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$819, DW_AT_name("TransLen")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_TransLen")
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$820, DW_AT_name("TransVel")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_TransVel")
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$821, DW_AT_name("TransT")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_TransT")
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$822, DW_AT_name("MinLineVel")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_MinLineVel")
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$823, DW_AT_name("RotateVel")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_RotateVel")
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$824, DW_AT_name("Cutting_Vel")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_Cutting_Vel")
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$825, DW_AT_name("UnCutting_Vel")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_UnCutting_Vel")
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$826, DW_AT_name("Start_Vel")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_Start_Vel")
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$827, DW_AT_name("End_Vel")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_End_Vel")
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$828	.dwtag  DW_TAG_member
	.dwattr $C$DW$828, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$828, DW_AT_name("Cutting_acc")
	.dwattr $C$DW$828, DW_AT_TI_symbol_name("_Cutting_acc")
	.dwattr $C$DW$828, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$828, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$829, DW_AT_name("Empting_acc")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_Empting_acc")
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$830, DW_AT_name("racc")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_racc")
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$831, DW_AT_name("racc1")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_racc1")
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$832	.dwtag  DW_TAG_member
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$832, DW_AT_name("MaxLineAcc")
	.dwattr $C$DW$832, DW_AT_TI_symbol_name("_MaxLineAcc")
	.dwattr $C$DW$832, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$832, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$833	.dwtag  DW_TAG_member
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$833, DW_AT_name("MaxabsAcc")
	.dwattr $C$DW$833, DW_AT_TI_symbol_name("_MaxabsAcc")
	.dwattr $C$DW$833, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$833, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$834	.dwtag  DW_TAG_member
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$834, DW_AT_name("MaxRotateAcc")
	.dwattr $C$DW$834, DW_AT_TI_symbol_name("_MaxRotateAcc")
	.dwattr $C$DW$834, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$834, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$835	.dwtag  DW_TAG_member
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$835, DW_AT_name("ResetAcc")
	.dwattr $C$DW$835, DW_AT_TI_symbol_name("_ResetAcc")
	.dwattr $C$DW$835, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$835, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("MOTIONPARA")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("_PenPressureCtr_")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x04)
$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$836, DW_AT_name("bPWM")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_bPWM")
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$837, DW_AT_name("HLevelTime")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$838, DW_AT_name("FaillingPressure")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_FaillingPressure")
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$839, DW_AT_name("NormalPressure")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("Penpressure")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)


$C$DW$T$63	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x10)
$C$DW$840	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$840, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$63


$C$DW$T$74	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$74, DW_AT_name("_SpecialPara")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x3a)
$C$DW$841	.dwtag  DW_TAG_member
	.dwattr $C$DW$841, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$841, DW_AT_name("Machine_model")
	.dwattr $C$DW$841, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$841, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$841, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$842	.dwtag  DW_TAG_member
	.dwattr $C$DW$842, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$842, DW_AT_name("Head_model")
	.dwattr $C$DW$842, DW_AT_TI_symbol_name("_Head_model")
	.dwattr $C$DW$842, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$842, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$843	.dwtag  DW_TAG_member
	.dwattr $C$DW$843, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$843, DW_AT_name("unusebyte")
	.dwattr $C$DW$843, DW_AT_TI_symbol_name("_unusebyte")
	.dwattr $C$DW$843, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$843, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$844	.dwtag  DW_TAG_member
	.dwattr $C$DW$844, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$844, DW_AT_name("MachineMaxWidth")
	.dwattr $C$DW$844, DW_AT_TI_symbol_name("_MachineMaxWidth")
	.dwattr $C$DW$844, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$844, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$845	.dwtag  DW_TAG_member
	.dwattr $C$DW$845, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$845, DW_AT_name("MachineMaxLongth")
	.dwattr $C$DW$845, DW_AT_TI_symbol_name("_MachineMaxLongth")
	.dwattr $C$DW$845, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$845, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$846	.dwtag  DW_TAG_member
	.dwattr $C$DW$846, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$846, DW_AT_name("FunControlWord")
	.dwattr $C$DW$846, DW_AT_TI_symbol_name("_FunControlWord")
	.dwattr $C$DW$846, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$846, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$847	.dwtag  DW_TAG_member
	.dwattr $C$DW$847, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$847, DW_AT_name("FunControlWord1")
	.dwattr $C$DW$847, DW_AT_TI_symbol_name("_FunControlWord1")
	.dwattr $C$DW$847, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$847, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$848	.dwtag  DW_TAG_member
	.dwattr $C$DW$848, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$848, DW_AT_name("FunControlWord2")
	.dwattr $C$DW$848, DW_AT_TI_symbol_name("_FunControlWord2")
	.dwattr $C$DW$848, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$848, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$849	.dwtag  DW_TAG_member
	.dwattr $C$DW$849, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$849, DW_AT_name("XYfactor")
	.dwattr $C$DW$849, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$849, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$849, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$850	.dwtag  DW_TAG_member
	.dwattr $C$DW$850, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$850, DW_AT_name("version")
	.dwattr $C$DW$850, DW_AT_TI_symbol_name("_version")
	.dwattr $C$DW$850, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$850, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$851	.dwtag  DW_TAG_member
	.dwattr $C$DW$851, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$851, DW_AT_name("MachineName")
	.dwattr $C$DW$851, DW_AT_TI_symbol_name("_MachineName")
	.dwattr $C$DW$851, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$851, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$852	.dwtag  DW_TAG_member
	.dwattr $C$DW$852, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$852, DW_AT_name("funcword1")
	.dwattr $C$DW$852, DW_AT_TI_symbol_name("_funcword1")
	.dwattr $C$DW$852, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$852, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$853	.dwtag  DW_TAG_member
	.dwattr $C$DW$853, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$853, DW_AT_name("funcword2")
	.dwattr $C$DW$853, DW_AT_TI_symbol_name("_funcword2")
	.dwattr $C$DW$853, DW_AT_data_member_location[DW_OP_plus_uconst 0x2f]
	.dwattr $C$DW$853, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$854	.dwtag  DW_TAG_member
	.dwattr $C$DW$854, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$854, DW_AT_name("funcword3")
	.dwattr $C$DW$854, DW_AT_TI_symbol_name("_funcword3")
	.dwattr $C$DW$854, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$854, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$855	.dwtag  DW_TAG_member
	.dwattr $C$DW$855, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$855, DW_AT_name("socketmodel")
	.dwattr $C$DW$855, DW_AT_TI_symbol_name("_socketmodel")
	.dwattr $C$DW$855, DW_AT_data_member_location[DW_OP_plus_uconst 0x31]
	.dwattr $C$DW$855, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$856	.dwtag  DW_TAG_member
	.dwattr $C$DW$856, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$856, DW_AT_name("MachineHeadCnt")
	.dwattr $C$DW$856, DW_AT_TI_symbol_name("_MachineHeadCnt")
	.dwattr $C$DW$856, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$856, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74

$C$DW$T$85	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$85, DW_AT_name("SPECIALPARA")
	.dwattr $C$DW$T$85, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$T$85, DW_AT_language(DW_LANG_C)


$C$DW$T$75	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$75, DW_AT_name("_XY_Para")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x08)
$C$DW$857	.dwtag  DW_TAG_member
	.dwattr $C$DW$857, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$857, DW_AT_name("xvalue")
	.dwattr $C$DW$857, DW_AT_TI_symbol_name("_xvalue")
	.dwattr $C$DW$857, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$857, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$858	.dwtag  DW_TAG_member
	.dwattr $C$DW$858, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$858, DW_AT_name("yvalue")
	.dwattr $C$DW$858, DW_AT_TI_symbol_name("_yvalue")
	.dwattr $C$DW$858, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$858, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("XY_Para")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$859	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$859, DW_AT_type(*$C$DW$T$2)

$C$DW$T$87	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$87, DW_AT_type(*$C$DW$859)

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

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

$C$DW$T$109	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$109, DW_AT_address_class(0x20)

$C$DW$860	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$860, DW_AT_type(*$C$DW$T$6)

$C$DW$T$129	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$129, DW_AT_type(*$C$DW$860)


$C$DW$T$130	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$130, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$130, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$130, DW_AT_byte_size(0x08)
$C$DW$861	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$861, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$130


$C$DW$T$131	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$131, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$131, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$131, DW_AT_byte_size(0x0b)
$C$DW$862	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$862, DW_AT_upper_bound(0x0a)

	.dwendtag $C$DW$T$131


$C$DW$T$132	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$132, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$132, DW_AT_byte_size(0x24)
$C$DW$863	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$863, DW_AT_upper_bound(0x23)

	.dwendtag $C$DW$T$132

$C$DW$T$133	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$133, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$133, DW_AT_address_class(0x20)


$C$DW$T$134	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$134, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$134, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$134, DW_AT_byte_size(0xa0)
$C$DW$864	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$864, DW_AT_upper_bound(0x9f)

	.dwendtag $C$DW$T$134


$C$DW$T$135	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$135, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$135, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$135, DW_AT_byte_size(0x29)
$C$DW$865	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$865, DW_AT_upper_bound(0x28)

	.dwendtag $C$DW$T$135


$C$DW$T$136	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$136, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$136, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$136, DW_AT_byte_size(0x82)
$C$DW$866	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$866, DW_AT_upper_bound(0x81)

	.dwendtag $C$DW$T$136

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$52	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$52, DW_AT_name("I16")
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)


$C$DW$T$54	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x04)
$C$DW$867	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$867, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$54

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$90	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$90, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$90, DW_AT_language(DW_LANG_C)

$C$DW$T$91	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$91, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)


$C$DW$T$47	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$47, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$868	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$868, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$47


$C$DW$T$73	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$73, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x07)
$C$DW$869	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$869, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$73

$C$DW$T$138	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$138, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$138, DW_AT_address_class(0x20)


$C$DW$T$171	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$171, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$171, DW_AT_language(DW_LANG_C)
$C$DW$870	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$171

$C$DW$871	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$871, DW_AT_type(*$C$DW$T$10)

$C$DW$T$172	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$172, DW_AT_type(*$C$DW$871)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$162	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$162, DW_AT_name("U16")
	.dwattr $C$DW$T$162, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$162, DW_AT_language(DW_LANG_C)

$C$DW$T$165	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$165, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$T$165, DW_AT_address_class(0x20)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("Uint_16")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$53	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x118)
$C$DW$872	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$872, DW_AT_upper_bound(0x117)

	.dwendtag $C$DW$T$53

$C$DW$T$112	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$112, DW_AT_address_class(0x20)


$C$DW$T$217	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$217, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$217, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$217, DW_AT_byte_size(0x29)
$C$DW$873	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$873, DW_AT_upper_bound(0x28)

	.dwendtag $C$DW$T$217

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$23	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$23, DW_AT_name("I32")
	.dwattr $C$DW$T$23, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$23, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$212	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$212, DW_AT_name("U32")
	.dwattr $C$DW$T$212, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$212, DW_AT_language(DW_LANG_C)

$C$DW$T$213	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$213, DW_AT_type(*$C$DW$T$212)
	.dwattr $C$DW$T$213, DW_AT_address_class(0x20)


$C$DW$T$229	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$229, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$229, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$229, DW_AT_byte_size(0x06)
$C$DW$874	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$874, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$229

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


$C$DW$T$71	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x0f)
$C$DW$875	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$875, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x11)
$C$DW$876	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$876, DW_AT_upper_bound(0x10)

	.dwendtag $C$DW$T$72

$C$DW$877	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$877, DW_AT_type(*$C$DW$T$5)

$C$DW$T$94	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$94, DW_AT_type(*$C$DW$877)

$C$DW$T$95	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$95, DW_AT_address_class(0x20)


$C$DW$T$231	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$231, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$231, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$231, DW_AT_byte_size(0x0a)
$C$DW$878	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$878, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$231


$C$DW$T$232	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$232, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$232, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$232, DW_AT_byte_size(0x13)
$C$DW$879	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$879, DW_AT_upper_bound(0x12)

	.dwendtag $C$DW$T$232


$C$DW$T$233	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$233, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$233, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$233, DW_AT_byte_size(0x1e)
$C$DW$880	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$880, DW_AT_upper_bound(0x1d)

	.dwendtag $C$DW$T$233


$C$DW$T$234	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$234, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$234, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$234, DW_AT_byte_size(0x11)
$C$DW$881	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$881, DW_AT_upper_bound(0x10)

	.dwendtag $C$DW$T$234


$C$DW$T$235	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$235, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$T$235, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$235, DW_AT_byte_size(0x20)
$C$DW$882	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$882, DW_AT_upper_bound(0x1f)

	.dwendtag $C$DW$T$235

$C$DW$T$98	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$98, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$98, DW_AT_address_class(0x20)


$C$DW$T$238	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$238, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$238, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$238, DW_AT_byte_size(0x12)
$C$DW$883	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$883, DW_AT_upper_bound(0x11)

	.dwendtag $C$DW$T$238


$C$DW$T$239	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$239, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$239, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$239, DW_AT_byte_size(0x36)
$C$DW$884	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$884, DW_AT_upper_bound(0x02)

$C$DW$885	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$885, DW_AT_upper_bound(0x11)

	.dwendtag $C$DW$T$239


$C$DW$T$240	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$240, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$240, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$240, DW_AT_byte_size(0x18)
$C$DW$886	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$886, DW_AT_upper_bound(0x17)

	.dwendtag $C$DW$T$240


$C$DW$T$241	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$241, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$241, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$241, DW_AT_byte_size(0x20)
$C$DW$887	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$887, DW_AT_upper_bound(0x1f)

	.dwendtag $C$DW$T$241


$C$DW$T$242	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$242, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$242, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$242, DW_AT_byte_size(0x07)
$C$DW$888	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$888, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$242


$C$DW$T$243	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$243, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$243, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$243, DW_AT_byte_size(0x09)
$C$DW$889	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$889, DW_AT_upper_bound(0x08)

	.dwendtag $C$DW$T$243


$C$DW$T$244	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$244, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$244, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$244, DW_AT_byte_size(0x06)
$C$DW$890	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$890, DW_AT_upper_bound(0x05)

	.dwendtag $C$DW$T$244


$C$DW$T$245	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$245, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$245, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$245, DW_AT_byte_size(0xbe)
$C$DW$891	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$891, DW_AT_upper_bound(0xbd)

	.dwendtag $C$DW$T$245


$C$DW$T$246	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$246, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$246, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$246, DW_AT_byte_size(0x1c)
$C$DW$892	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$892, DW_AT_upper_bound(0x1b)

	.dwendtag $C$DW$T$246


$C$DW$T$247	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$247, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$247, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$247, DW_AT_byte_size(0x1e)
$C$DW$893	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$893, DW_AT_upper_bound(0x1d)

	.dwendtag $C$DW$T$247


$C$DW$T$76	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$76, DW_AT_name("_data_type")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x02)
$C$DW$894	.dwtag  DW_TAG_member
	.dwattr $C$DW$894, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$894, DW_AT_name("floattype")
	.dwattr $C$DW$894, DW_AT_TI_symbol_name("_floattype")
	.dwattr $C$DW$894, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$894, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$895	.dwtag  DW_TAG_member
	.dwattr $C$DW$895, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$895, DW_AT_name("inttype")
	.dwattr $C$DW$895, DW_AT_TI_symbol_name("_inttype")
	.dwattr $C$DW$895, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$895, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$896	.dwtag  DW_TAG_member
	.dwattr $C$DW$896, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$896, DW_AT_name("longtype")
	.dwattr $C$DW$896, DW_AT_TI_symbol_name("_longtype")
	.dwattr $C$DW$896, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$896, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76

$C$DW$T$77	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$77, DW_AT_name("datatype")
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)


$C$DW$T$78	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$78, DW_AT_name("_value")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x04)
$C$DW$897	.dwtag  DW_TAG_member
	.dwattr $C$DW$897, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$897, DW_AT_name("paravalue")
	.dwattr $C$DW$897, DW_AT_TI_symbol_name("_paravalue")
	.dwattr $C$DW$897, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$897, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$898	.dwtag  DW_TAG_member
	.dwattr $C$DW$898, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$898, DW_AT_name("range")
	.dwattr $C$DW$898, DW_AT_TI_symbol_name("_range")
	.dwattr $C$DW$898, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$898, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78

$C$DW$T$57	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$57, DW_AT_name("ParaValue")
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$57, DW_AT_language(DW_LANG_C)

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

$C$DW$899	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$899, DW_AT_name("AL")
	.dwattr $C$DW$899, DW_AT_location[DW_OP_reg0]

$C$DW$900	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$900, DW_AT_name("AH")
	.dwattr $C$DW$900, DW_AT_location[DW_OP_reg1]

$C$DW$901	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$901, DW_AT_name("PL")
	.dwattr $C$DW$901, DW_AT_location[DW_OP_reg2]

$C$DW$902	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$902, DW_AT_name("PH")
	.dwattr $C$DW$902, DW_AT_location[DW_OP_reg3]

$C$DW$903	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$903, DW_AT_name("SP")
	.dwattr $C$DW$903, DW_AT_location[DW_OP_reg20]

$C$DW$904	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$904, DW_AT_name("XT")
	.dwattr $C$DW$904, DW_AT_location[DW_OP_reg21]

$C$DW$905	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$905, DW_AT_name("T")
	.dwattr $C$DW$905, DW_AT_location[DW_OP_reg22]

$C$DW$906	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$906, DW_AT_name("ST0")
	.dwattr $C$DW$906, DW_AT_location[DW_OP_reg23]

$C$DW$907	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$907, DW_AT_name("ST1")
	.dwattr $C$DW$907, DW_AT_location[DW_OP_reg24]

$C$DW$908	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$908, DW_AT_name("PC")
	.dwattr $C$DW$908, DW_AT_location[DW_OP_reg25]

$C$DW$909	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$909, DW_AT_name("RPC")
	.dwattr $C$DW$909, DW_AT_location[DW_OP_reg26]

$C$DW$910	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$910, DW_AT_name("FP")
	.dwattr $C$DW$910, DW_AT_location[DW_OP_reg28]

$C$DW$911	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$911, DW_AT_name("DP")
	.dwattr $C$DW$911, DW_AT_location[DW_OP_reg29]

$C$DW$912	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$912, DW_AT_name("SXM")
	.dwattr $C$DW$912, DW_AT_location[DW_OP_reg30]

$C$DW$913	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$913, DW_AT_name("PM")
	.dwattr $C$DW$913, DW_AT_location[DW_OP_reg31]

$C$DW$914	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$914, DW_AT_name("OVM")
	.dwattr $C$DW$914, DW_AT_location[DW_OP_regx 0x20]

$C$DW$915	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$915, DW_AT_name("PAGE0")
	.dwattr $C$DW$915, DW_AT_location[DW_OP_regx 0x21]

$C$DW$916	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$916, DW_AT_name("AMODE")
	.dwattr $C$DW$916, DW_AT_location[DW_OP_regx 0x22]

$C$DW$917	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$917, DW_AT_name("INTM")
	.dwattr $C$DW$917, DW_AT_location[DW_OP_regx 0x23]

$C$DW$918	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$918, DW_AT_name("IFR")
	.dwattr $C$DW$918, DW_AT_location[DW_OP_regx 0x24]

$C$DW$919	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$919, DW_AT_name("IER")
	.dwattr $C$DW$919, DW_AT_location[DW_OP_regx 0x25]

$C$DW$920	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$920, DW_AT_name("V")
	.dwattr $C$DW$920, DW_AT_location[DW_OP_regx 0x26]

$C$DW$921	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$921, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$921, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$922	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$922, DW_AT_name("VOL")
	.dwattr $C$DW$922, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$923	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$923, DW_AT_name("AR0")
	.dwattr $C$DW$923, DW_AT_location[DW_OP_reg4]

$C$DW$924	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$924, DW_AT_name("XAR0")
	.dwattr $C$DW$924, DW_AT_location[DW_OP_reg5]

$C$DW$925	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$925, DW_AT_name("AR1")
	.dwattr $C$DW$925, DW_AT_location[DW_OP_reg6]

$C$DW$926	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$926, DW_AT_name("XAR1")
	.dwattr $C$DW$926, DW_AT_location[DW_OP_reg7]

$C$DW$927	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$927, DW_AT_name("AR2")
	.dwattr $C$DW$927, DW_AT_location[DW_OP_reg8]

$C$DW$928	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$928, DW_AT_name("XAR2")
	.dwattr $C$DW$928, DW_AT_location[DW_OP_reg9]

$C$DW$929	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$929, DW_AT_name("AR3")
	.dwattr $C$DW$929, DW_AT_location[DW_OP_reg10]

$C$DW$930	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$930, DW_AT_name("XAR3")
	.dwattr $C$DW$930, DW_AT_location[DW_OP_reg11]

$C$DW$931	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$931, DW_AT_name("AR4")
	.dwattr $C$DW$931, DW_AT_location[DW_OP_reg12]

$C$DW$932	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$932, DW_AT_name("XAR4")
	.dwattr $C$DW$932, DW_AT_location[DW_OP_reg13]

$C$DW$933	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$933, DW_AT_name("AR5")
	.dwattr $C$DW$933, DW_AT_location[DW_OP_reg14]

$C$DW$934	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$934, DW_AT_name("XAR5")
	.dwattr $C$DW$934, DW_AT_location[DW_OP_reg15]

$C$DW$935	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$935, DW_AT_name("AR6")
	.dwattr $C$DW$935, DW_AT_location[DW_OP_reg16]

$C$DW$936	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$936, DW_AT_name("XAR6")
	.dwattr $C$DW$936, DW_AT_location[DW_OP_reg17]

$C$DW$937	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$937, DW_AT_name("AR7")
	.dwattr $C$DW$937, DW_AT_location[DW_OP_reg18]

$C$DW$938	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$938, DW_AT_name("XAR7")
	.dwattr $C$DW$938, DW_AT_location[DW_OP_reg19]

$C$DW$939	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$939, DW_AT_name("R0HL")
	.dwattr $C$DW$939, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$940	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$940, DW_AT_name("R0H")
	.dwattr $C$DW$940, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$941	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$941, DW_AT_name("R1HL")
	.dwattr $C$DW$941, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$942	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$942, DW_AT_name("R1H")
	.dwattr $C$DW$942, DW_AT_location[DW_OP_regx 0x30]

$C$DW$943	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$943, DW_AT_name("R2HL")
	.dwattr $C$DW$943, DW_AT_location[DW_OP_regx 0x33]

$C$DW$944	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$944, DW_AT_name("R2H")
	.dwattr $C$DW$944, DW_AT_location[DW_OP_regx 0x34]

$C$DW$945	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$945, DW_AT_name("R3HL")
	.dwattr $C$DW$945, DW_AT_location[DW_OP_regx 0x37]

$C$DW$946	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$946, DW_AT_name("R3H")
	.dwattr $C$DW$946, DW_AT_location[DW_OP_regx 0x38]

$C$DW$947	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$947, DW_AT_name("R4HL")
	.dwattr $C$DW$947, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$948	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$948, DW_AT_name("R4H")
	.dwattr $C$DW$948, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$949	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$949, DW_AT_name("R5HL")
	.dwattr $C$DW$949, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$950	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$950, DW_AT_name("R5H")
	.dwattr $C$DW$950, DW_AT_location[DW_OP_regx 0x40]

$C$DW$951	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$951, DW_AT_name("R6HL")
	.dwattr $C$DW$951, DW_AT_location[DW_OP_regx 0x43]

$C$DW$952	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$952, DW_AT_name("R6H")
	.dwattr $C$DW$952, DW_AT_location[DW_OP_regx 0x44]

$C$DW$953	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$953, DW_AT_name("R7HL")
	.dwattr $C$DW$953, DW_AT_location[DW_OP_regx 0x47]

$C$DW$954	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$954, DW_AT_name("R7H")
	.dwattr $C$DW$954, DW_AT_location[DW_OP_regx 0x48]

$C$DW$955	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$955, DW_AT_name("RBL")
	.dwattr $C$DW$955, DW_AT_location[DW_OP_regx 0x49]

$C$DW$956	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$956, DW_AT_name("RB")
	.dwattr $C$DW$956, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$957	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$957, DW_AT_name("STFL")
	.dwattr $C$DW$957, DW_AT_location[DW_OP_regx 0x27]

$C$DW$958	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$958, DW_AT_name("STF")
	.dwattr $C$DW$958, DW_AT_location[DW_OP_regx 0x28]

$C$DW$959	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$959, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$959, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

