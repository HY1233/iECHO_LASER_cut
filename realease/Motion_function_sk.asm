;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bNeedPhotoChk+0,32
	.bits	0,16			; _bNeedPhotoChk @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_MReceiveHandler+0,32
	.bits	-1,16			; _MReceiveHandler @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bMR_end+0,32
	.bits	1,16			; _bMR_end @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bIr+0,32
	.bits	0,16			; _bIr @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bFastStop+0,32
	.bits	0,16			; _bFastStop @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_BrokeValue+0,32
	.xfloat	$strtod("0x0p+0")		; _BrokeValue @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("SendDatasToSCIA_2")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$10)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$10)

$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$10)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$176)

	.dwendtag $C$DW$1


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("ShowDspMessage")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_ShowDspMessage")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$172)

	.dwendtag $C$DW$6

$C$DW$8	.dwtag  DW_TAG_variable
	.dwattr $C$DW$8, DW_AT_name("ctrbit")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_ctrbit")
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$222)
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("ShowErrorMessage")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ShowErrorMessage")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$169)

	.dwendtag $C$DW$11


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("WriteDspIO")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_WriteDspIO")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
	.dwendtag $C$DW$13


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$158)

	.dwendtag $C$DW$14


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("DELAY_US")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$16


$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("OnOffVibration")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_OnOffVibration")
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external
$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$10)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$161)

	.dwendtag $C$DW$18

	.global	_bNeedPhotoChk
_bNeedPhotoChk:	.usect	".ebss",1,1,0
$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("bNeedPhotoChk")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_bNeedPhotoChk")
	.dwattr $C$DW$22, DW_AT_location[DW_OP_addr _bNeedPhotoChk]
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$22, DW_AT_external


$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("SendPLCTransStop")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_SendPLCTransStop")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external
	.dwendtag $C$DW$23

	.global	_MReceiveHandler
_MReceiveHandler:	.usect	".ebss",1,1,0
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("MReceiveHandler")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_MReceiveHandler")
	.dwattr $C$DW$24, DW_AT_location[DW_OP_addr _MReceiveHandler]
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$24, DW_AT_external

	.global	_bMR_end
_bMR_end:	.usect	".ebss",1,1,0
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("bMR_end")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_bMR_end")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_addr _bMR_end]
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_external


$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("IsReachVacPress")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_IsReachVacPress")
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external
$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$79)

$C$DW$28	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$26


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("SendPLCTransPause")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_SendPLCTransPause")
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
	.dwendtag $C$DW$29


$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("LBJ_Pause_start")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_LBJ_Pause_start")
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external
	.dwendtag $C$DW$30

$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("bNoReadFpga")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_bNoReadFpga")
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external

	.global	_HightLock
_HightLock:	.usect	".ebss",1,1,0
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("HightLock")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_HightLock")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_addr _HightLock]
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$32, DW_AT_external

	.global	_HeadGroupValue
_HeadGroupValue:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("HeadGroupValue")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_HeadGroupValue")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _HeadGroupValue]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$185)
	.dwattr $C$DW$33, DW_AT_external

$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("bTakeaway")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_bTakeaway")
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$34, DW_AT_declaration
	.dwattr $C$DW$34, DW_AT_external

	.global	_bppos
_bppos:	.usect	".ebss",1,1,0
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("bppos")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_bppos")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_addr _bppos]
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$35, DW_AT_external

	.global	_HoleCount
_HoleCount:	.usect	".ebss",1,1,0
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("HoleCount")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_HoleCount")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_addr _HoleCount]
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$36, DW_AT_external

$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("bThereHead")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_bThereHead")
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external

	.global	_Zready
_Zready:	.usect	".ebss",1,1,0
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("Zready")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_Zready")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_addr _Zready]
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$38, DW_AT_external

	.global	_bIr
_bIr:	.usect	".ebss",1,1,0
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("bIr")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_bIr")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_addr _bIr]
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$39, DW_AT_external

	.global	_bBarrier
_bBarrier:	.usect	".ebss",1,1,0
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("bBarrier")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_bBarrier")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_addr _bBarrier]
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$40, DW_AT_external

$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("dspstatus")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_dspstatus")
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external

	.global	_lastZols
_lastZols:	.usect	".ebss",1,1,0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("lastZols")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_lastZols")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _lastZols]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$42, DW_AT_external

	.global	_bFastStop
_bFastStop:	.usect	".ebss",1,1,0
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("bFastStop")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_bFastStop")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _bFastStop]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$43, DW_AT_external


$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("SetFpgaDelay")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_SetFpgaDelay")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$44, DW_AT_declaration
	.dwattr $C$DW$44, DW_AT_external
$C$DW$45	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$16)

	.dwendtag $C$DW$44


$C$DW$46	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$46, DW_AT_name("WaitToCancel_Pause")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_WaitToCancel_Pause")
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$46, DW_AT_declaration
	.dwattr $C$DW$46, DW_AT_external
$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$161)

$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$12)

	.dwendtag $C$DW$46


$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("abs")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_abs")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external
$C$DW$50	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$49


$C$DW$51	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$51, DW_AT_name("SetMotorCtrl")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_SetMotorCtrl")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$51, DW_AT_declaration
	.dwattr $C$DW$51, DW_AT_external
$C$DW$52	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)

$C$DW$53	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$10)

$C$DW$54	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)

$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)

$C$DW$56	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$51


$C$DW$57	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$57, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$57, DW_AT_declaration
	.dwattr $C$DW$57, DW_AT_external
	.dwendtag $C$DW$57


$C$DW$58	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$58, DW_AT_name("WritePLCTransLen_Vel")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_WritePLCTransLen_Vel")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external
$C$DW$59	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$79)

$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$79)

	.dwendtag $C$DW$58


$C$DW$61	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$61, DW_AT_name("SendPLCRevTransStart")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_SendPLCRevTransStart")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external
	.dwendtag $C$DW$61


$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("GetPLCStatus")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_GetPLCStatus")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external
$C$DW$63	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$210)

	.dwendtag $C$DW$62


$C$DW$64	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$64, DW_AT_name("SendPLCTransStart")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_SendPLCTransStart")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$64, DW_AT_declaration
	.dwattr $C$DW$64, DW_AT_external
	.dwendtag $C$DW$64


$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("WaitToPuseAndCancelKey")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_WaitToPuseAndCancelKey")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$65, DW_AT_declaration
	.dwattr $C$DW$65, DW_AT_external
$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$10)

$C$DW$67	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$161)

	.dwendtag $C$DW$65


$C$DW$68	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$68, DW_AT_name("Getufactor")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_Getufactor")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$68, DW_AT_declaration
	.dwattr $C$DW$68, DW_AT_external
	.dwendtag $C$DW$68


$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("CombinData")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_CombinData")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$69, DW_AT_declaration
	.dwattr $C$DW$69, DW_AT_external
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$205)

$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$69


$C$DW$72	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$72, DW_AT_name("FtoINT")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_FtoINT")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$72, DW_AT_declaration
	.dwattr $C$DW$72, DW_AT_external
$C$DW$73	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$78)

	.dwendtag $C$DW$72


$C$DW$74	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$74, DW_AT_name("fabs")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_fabs")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$74, DW_AT_declaration
	.dwattr $C$DW$74, DW_AT_external
$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$74

	.global	_MReceiveHandler_callback
_MReceiveHandler_callback:	.usect	".ebss",2,1,1
$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("MReceiveHandler_callback")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_MReceiveHandler_callback")
	.dwattr $C$DW$76, DW_AT_location[DW_OP_addr _MReceiveHandler_callback]
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$168)
	.dwattr $C$DW$76, DW_AT_external

$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("STARTVEL")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_STARTVEL")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$77, DW_AT_declaration
	.dwattr $C$DW$77, DW_AT_external

$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("Precision")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_Precision")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$78, DW_AT_declaration
	.dwattr $C$DW$78, DW_AT_external

	.global	_BrokeValue
_BrokeValue:	.usect	".ebss",2,1,1
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("BrokeValue")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_BrokeValue")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_addr _BrokeValue]
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$79, DW_AT_external

	.global	_bakChkPointX
_bakChkPointX:	.usect	".ebss",2,1,1
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("bakChkPointX")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_bakChkPointX")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_addr _bakChkPointX]
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$80, DW_AT_external

	.global	_ChkPointY
_ChkPointY:	.usect	".ebss",2,1,1
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("ChkPointY")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_ChkPointY")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_addr _ChkPointY]
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$81, DW_AT_external

	.global	_bakChkPointY
_bakChkPointY:	.usect	".ebss",2,1,1
$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("bakChkPointY")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_bakChkPointY")
	.dwattr $C$DW$82, DW_AT_location[DW_OP_addr _bakChkPointY]
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$82, DW_AT_external

	.global	_ChkPointX
_ChkPointX:	.usect	".ebss",2,1,1
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("ChkPointX")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_ChkPointX")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_addr _ChkPointX]
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$83, DW_AT_external

$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("bPsdsp")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_bPsdsp")
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$224)
	.dwattr $C$DW$84, DW_AT_declaration
	.dwattr $C$DW$84, DW_AT_external

$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("GpioIntRegs")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_GpioIntRegs")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$85, DW_AT_declaration
	.dwattr $C$DW$85, DW_AT_external

$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("DspIOBlock")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_DspIOBlock")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$86, DW_AT_declaration
	.dwattr $C$DW$86, DW_AT_external

$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$151)
	.dwattr $C$DW$87, DW_AT_declaration
	.dwattr $C$DW$87, DW_AT_external

	.global	_HolePosition
_HolePosition:	.usect	".ebss",30,1,1
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("HolePosition")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_HolePosition")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_addr _HolePosition]
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$236)
	.dwattr $C$DW$88, DW_AT_external

$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("GpioDataRegs")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_GpioDataRegs")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$140)
	.dwattr $C$DW$89, DW_AT_declaration
	.dwattr $C$DW$89, DW_AT_external

$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("FpgaDataBlock")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_FpgaDataBlock")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$90, DW_AT_declaration
	.dwattr $C$DW$90, DW_AT_external

$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("GpioCtrlRegs")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_GpioCtrlRegs")
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$139)
	.dwattr $C$DW$91, DW_AT_declaration
	.dwattr $C$DW$91, DW_AT_external

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("SpecialPara")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_SpecialPara")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$156)
	.dwattr $C$DW$92, DW_AT_declaration
	.dwattr $C$DW$92, DW_AT_external

$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("HeadParaBlock")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_HeadParaBlock")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$254)
	.dwattr $C$DW$93, DW_AT_declaration
	.dwattr $C$DW$93, DW_AT_external

$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("MotionVarBlock")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_MotionVarBlock")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$142)
	.dwattr $C$DW$94, DW_AT_declaration
	.dwattr $C$DW$94, DW_AT_external

$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("m_Para")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_m_Para")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$154)
	.dwattr $C$DW$95, DW_AT_declaration
	.dwattr $C$DW$95, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/Motion_function_sk.if F:/iECHO_LASER_cut/realease/Motion_function_sk.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\068482 
	.sect	".text"
	.clink
	.global	_SetFinish

$C$DW$96	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$96, DW_AT_name("SetFinish")
	.dwattr $C$DW$96, DW_AT_low_pc(_SetFinish)
	.dwattr $C$DW$96, DW_AT_high_pc(0x00)
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_SetFinish")
	.dwattr $C$DW$96, DW_AT_external
	.dwattr $C$DW$96, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$96, DW_AT_TI_begin_line(0xeb)
	.dwattr $C$DW$96, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$96, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 236,column 1,is_stmt,address _SetFinish,isa 0

	.dwfde $C$DW$CIE, _SetFinish
$C$DW$97	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$97, DW_AT_name("bFinish")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_bFinish")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 235 | void SetFinish(int bFinish)                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetFinish                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetFinish:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bFinish
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("bFinish")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_bFinish")
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$98, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 237 | if(bLowFinish)   // 低电平表示完成                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 239,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 239 | if(bFinish) bFinish = 0;                                               
; 240 | else            bFinish = 1;                                           
; 242 | else                                                                   
; 244 | if(bFinish) bFinish = 1;                                               
; 245 | else            bFinish = 0;                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#19              ; [CPU_] |239| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |239| 
        MOV       AH,*+XAR4[AR0]        ; [CPU_] |239| 
        B         $C$L2,EQ              ; [CPU_] |239| 
        ; branchcc occurs ; [] |239| 
        MOVB      AH,#0                 ; [CPU_] |239| 
        CMPB      AL,#0                 ; [CPU_] |239| 
        B         $C$L1,NEQ             ; [CPU_] |239| 
        ; branchcc occurs ; [] |239| 
        MOVB      AH,#1                 ; [CPU_] |239| 
$C$L1:    
        MOV       AL,AH                 ; [CPU_] |239| 
        B         $C$L4,UNC             ; [CPU_] |239| 
        ; branch occurs ; [] |239| 
$C$L2:    
        MOVB      AH,#0                 ; [CPU_] |239| 
        CMPB      AL,#0                 ; [CPU_] |239| 
        B         $C$L3,EQ              ; [CPU_] |239| 
        ; branchcc occurs ; [] |239| 
        MOVB      AH,#1                 ; [CPU_] |239| 
$C$L3:    
        MOV       AL,AH                 ; [CPU_] |239| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | DspIOBlock.X014 = bFinish;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+9     ; [CPU_U] 
        MOV       @_DspIOBlock+9,AL     ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | WriteDspIO(); //写入                                                 
;----------------------------------------------------------------------
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |248| 
        ; call occurs [#_WriteDspIO] ; [] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 249,column 1,is_stmt,isa 0
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$96, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$96, DW_AT_TI_end_line(0xf9)
	.dwattr $C$DW$96, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$96

	.sect	".text"
	.clink
	.global	_FanCuiOn

$C$DW$101	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$101, DW_AT_name("FanCuiOn")
	.dwattr $C$DW$101, DW_AT_low_pc(_FanCuiOn)
	.dwattr $C$DW$101, DW_AT_high_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_FanCuiOn")
	.dwattr $C$DW$101, DW_AT_external
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$101, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$101, DW_AT_TI_begin_line(0xfd)
	.dwattr $C$DW$101, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$101, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 254,column 1,is_stmt,address _FanCuiOn,isa 0

	.dwfde $C$DW$CIE, _FanCuiOn
$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_name("bOn")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_bOn")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 253 | int FanCuiOn(bool bOn) //1---反吹off,0---开                         
; 256 | //DspIOBlock.X007 = bOn;        //1---反吹off,0---禁止             
; 257 | //WriteDspIO(); //写入                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FanCuiOn                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FanCuiOn:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 259,column 1,is_stmt,isa 0
$C$DW$103	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$103, DW_AT_low_pc(0x00)
	.dwattr $C$DW$103, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$101, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$101, DW_AT_TI_end_line(0x103)
	.dwattr $C$DW$101, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$101

	.sect	".text"
	.clink
	.global	_GetEncoderFactor

$C$DW$104	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$104, DW_AT_name("GetEncoderFactor")
	.dwattr $C$DW$104, DW_AT_low_pc(_GetEncoderFactor)
	.dwattr $C$DW$104, DW_AT_high_pc(0x00)
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_GetEncoderFactor")
	.dwattr $C$DW$104, DW_AT_external
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$104, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$104, DW_AT_TI_begin_line(0x108)
	.dwattr $C$DW$104, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$104, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 265,column 1,is_stmt,address _GetEncoderFactor,isa 0

	.dwfde $C$DW$CIE, _GetEncoderFactor
$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_name("bHigh")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_bHigh")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 264 | F32 GetEncoderFactor(int bHigh) // 复位 只能采用 选择值, 不�
;     | �使用 CurrentSocketNo                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetEncoderFactor             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetEncoderFactor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bHigh
$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("bHigh")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_bHigh")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$106, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 266,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | if(bHigh)       return HeadParaBlock[HeadGroupValue].HPtoEncoder;  // �
;     | ��定为 1.0 ,Maxon为 -0.15                                           
; 267 | else            return HeadParaBlock[HeadGroupValue].RPtoEncoder;
;     |  // Maxon = 2.0 其它为 1.0                                          
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |266| 
        B         $C$L5,EQ              ; [CPU_] |266| 
        ; branchcc occurs ; [] |266| 
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_HeadGroupValue   ; [CPU_U] 
        MOVL      XAR4,#_HeadParaBlock  ; [CPU_U] |266| 
        MOV       ACC,@_HeadGroupValue << 4 ; [CPU_] |266| 
        ADDL      XAR4,ACC              ; [CPU_] |266| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |266| 
        B         $C$L6,UNC             ; [CPU_] |266| 
        ; branch occurs ; [] |266| 
$C$L5:    
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_HeadGroupValue   ; [CPU_U] 
        MOVL      XAR4,#_HeadParaBlock+2 ; [CPU_U] |266| 
        MOV       ACC,@_HeadGroupValue << 4 ; [CPU_] |266| 
        ADDL      XAR4,ACC              ; [CPU_] |266| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |266| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 268,column 1,is_stmt,isa 0
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$104, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$104, DW_AT_TI_end_line(0x10c)
	.dwattr $C$DW$104, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$104

	.sect	".text"
	.clink
	.global	_IsThereHead

$C$DW$108	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$108, DW_AT_name("IsThereHead")
	.dwattr $C$DW$108, DW_AT_low_pc(_IsThereHead)
	.dwattr $C$DW$108, DW_AT_high_pc(0x00)
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_IsThereHead")
	.dwattr $C$DW$108, DW_AT_external
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$108, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$108, DW_AT_TI_begin_line(0x13b)
	.dwattr $C$DW$108, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$108, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 316,column 1,is_stmt,address _IsThereHead,isa 0

	.dwfde $C$DW$CIE, _IsThereHead
;----------------------------------------------------------------------
; 315 | bool IsThereHead(void)                                                 
; 317 | int x;                                                                 
; 318 | if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (Machin
;     | eModel == GLK_MACHINE)/* || MachineModel == EK_MACHINE */|| bDisableHea
;     | dCheck)                                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsThereHead                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsThereHead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _x
$C$DW$109	.dwtag  DW_TAG_variable
	.dwattr $C$DW$109, DW_AT_name("x")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 319,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 319 | x = TRUE;                                                              
; 320 | else                                                                   
; 321 | x = bThereHead; //FALSE;        //XIN8;                                
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |319| 
        CMPB      AL,#11                ; [CPU_] |319| 
        B         $C$L7,EQ              ; [CPU_] |319| 
        ; branchcc occurs ; [] |319| 
        CMPB      AL,#12                ; [CPU_] |319| 
        B         $C$L7,EQ              ; [CPU_] |319| 
        ; branchcc occurs ; [] |319| 
        CMPB      AL,#13                ; [CPU_] |319| 
        B         $C$L7,EQ              ; [CPU_] |319| 
        ; branchcc occurs ; [] |319| 
        MOVB      XAR0,#18              ; [CPU_] |319| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |319| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |319| 
        B         $C$L8,EQ              ; [CPU_] |319| 
        ; branchcc occurs ; [] |319| 
$C$L7:    
        MOVB      AL,#1                 ; [CPU_] |319| 
        B         $C$L9,UNC             ; [CPU_] |319| 
        ; branch occurs ; [] |319| 
$C$L8:    
        MOVW      DP,#_bThereHead       ; [CPU_U] 
        MOV       AL,@_bThereHead       ; [CPU_] |319| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 322,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 322 | return x;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 324,column 1,is_stmt,isa 0
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$108, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$108, DW_AT_TI_end_line(0x144)
	.dwattr $C$DW$108, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$108

	.sect	".text"
	.clink
	.global	_IsThereHeadA

$C$DW$111	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$111, DW_AT_name("IsThereHeadA")
	.dwattr $C$DW$111, DW_AT_low_pc(_IsThereHeadA)
	.dwattr $C$DW$111, DW_AT_high_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_IsThereHeadA")
	.dwattr $C$DW$111, DW_AT_external
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$111, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$111, DW_AT_TI_begin_line(0x146)
	.dwattr $C$DW$111, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$111, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 327,column 1,is_stmt,address _IsThereHeadA,isa 0

	.dwfde $C$DW$CIE, _IsThereHeadA
;----------------------------------------------------------------------
; 326 | bool IsThereHeadA(void)                                                
; 328 | int x;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsThereHeadA                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsThereHeadA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 329,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | if(MachineModel == SC_MACHINE || MachineModel == SC_TMACHINE || (Machin
;     | eModel == GLK_MACHINE) /*|| MachineModel == EK_MACHINE*/ || bDisableHea
;     | dCheck)                                                                
; 330 |         x = TRUE;                                                      
; 331 | else                                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_SpecialPara      ; [CPU_U] 
        MOV       AL,@_SpecialPara      ; [CPU_] |329| 
        CMPB      AL,#11                ; [CPU_] |329| 
        B         $C$L10,EQ             ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
        CMPB      AL,#12                ; [CPU_] |329| 
        B         $C$L10,EQ             ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
        CMPB      AL,#13                ; [CPU_] |329| 
        B         $C$L10,EQ             ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
        MOVB      XAR0,#18              ; [CPU_] |329| 
        MOVL      XAR4,#_ctrbit         ; [CPU_U] |329| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |329| 
        B         $C$L10,NEQ            ; [CPU_] |329| 
        ; branchcc occurs ; [] |329| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 332,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 332 | x = XIN8;       //FALSE;        //XIN8;                                
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x0080 ; [CPU_] |332| 
        LSR       AL,7                  ; [CPU_] |332| 
        B         $C$L11,UNC            ; [CPU_] |332| 
        ; branch occurs ; [] |332| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 330,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |330| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 333,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | return x;                                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 335,column 1,is_stmt,isa 0
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$111, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$111, DW_AT_TI_end_line(0x14f)
	.dwattr $C$DW$111, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$111

	.sect	".text"
	.clink
	.global	_IsSocketLipUp

$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("IsSocketLipUp")
	.dwattr $C$DW$113, DW_AT_low_pc(_IsSocketLipUp)
	.dwattr $C$DW$113, DW_AT_high_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_IsSocketLipUp")
	.dwattr $C$DW$113, DW_AT_external
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$113, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$113, DW_AT_TI_begin_line(0x155)
	.dwattr $C$DW$113, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$113, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 342,column 1,is_stmt,address _IsSocketLipUp,isa 0

	.dwfde $C$DW$CIE, _IsSocketLipUp
;----------------------------------------------------------------------
; 341 | bool IsSocketLipUp(void) // 盖子升                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsSocketLipUp                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsSocketLipUp:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 343,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | return !bPsdsp[0];      //1--->压住, 表示到位放好 , 0---松开,
;     |  表示 换刀盖 关闭                                               
;----------------------------------------------------------------------
        MOVW      DP,#_bPsdsp           ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |343| 
        MOV       AH,@_bPsdsp           ; [CPU_] |343| 
        CMPB      AH,#0                 ; [CPU_] |343| 
        B         $C$L12,NEQ            ; [CPU_] |343| 
        ; branchcc occurs ; [] |343| 
        MOVB      AL,#1                 ; [CPU_] |343| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 344,column 1,is_stmt,isa 0
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$113, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$113, DW_AT_TI_end_line(0x158)
	.dwattr $C$DW$113, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$113

	.sect	".text"
	.clink
	.global	_IsSocketBodyUp

$C$DW$115	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$115, DW_AT_name("IsSocketBodyUp")
	.dwattr $C$DW$115, DW_AT_low_pc(_IsSocketBodyUp)
	.dwattr $C$DW$115, DW_AT_high_pc(0x00)
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_IsSocketBodyUp")
	.dwattr $C$DW$115, DW_AT_external
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$115, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$115, DW_AT_TI_begin_line(0x159)
	.dwattr $C$DW$115, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$115, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 346,column 1,is_stmt,address _IsSocketBodyUp,isa 0

	.dwfde $C$DW$CIE, _IsSocketBodyUp
;----------------------------------------------------------------------
; 345 | bool IsSocketBodyUp(void)       // 刀槽 升起                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsSocketBodyUp               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsSocketBodyUp:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 347,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | return bTakeaway;       //1--->压住, 表示到位放好 , 0---松开,
;     |  表示 换刀槽  关闭                                              
; 348 | //return bPsdsp[0];     //1--->压住, 表示到位放好 , 0---松开,
;     |  表示 换刀槽 关闭                                               
;----------------------------------------------------------------------
        MOVW      DP,#_bTakeaway        ; [CPU_U] 
        MOV       AL,@_bTakeaway        ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 349,column 1,is_stmt,isa 0
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$115, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$115, DW_AT_TI_end_line(0x15d)
	.dwattr $C$DW$115, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$115

	.sect	".text"
	.clink
	.global	_SK_IsReady

$C$DW$117	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$117, DW_AT_name("SK_IsReady")
	.dwattr $C$DW$117, DW_AT_low_pc(_SK_IsReady)
	.dwattr $C$DW$117, DW_AT_high_pc(0x00)
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_SK_IsReady")
	.dwattr $C$DW$117, DW_AT_external
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$117, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$117, DW_AT_TI_begin_line(0x163)
	.dwattr $C$DW$117, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$117, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 356,column 1,is_stmt,address _SK_IsReady,isa 0

	.dwfde $C$DW$CIE, _SK_IsReady
;----------------------------------------------------------------------
; 355 | bool SK_IsReady(void)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SK_IsReady                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SK_IsReady:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 357,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 357 | if(!ReadyX)     return 0;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+20 ; [CPU_U] 
        TBIT      @_FpgaDataBlock+20,#6 ; [CPU_] |357| 
        B         $C$L13,TC             ; [CPU_] |357| 
        ; branchcc occurs ; [] |357| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 357,column 14,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |357| 
        B         $C$L16,UNC            ; [CPU_] |357| 
        ; branch occurs ; [] |357| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 358,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | if(!ReadyY)     return 0;                                              
;----------------------------------------------------------------------
        TBIT      @_FpgaDataBlock+20,#15 ; [CPU_] |358| 
        B         $C$L14,TC             ; [CPU_] |358| 
        ; branchcc occurs ; [] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 358,column 14,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |358| 
        B         $C$L16,UNC            ; [CPU_] |358| 
        ; branch occurs ; [] |358| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 359,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | if(!ReadyZ)     return 0;                                              
; 360 | if(!ReadyU)     return 0;                                              
;----------------------------------------------------------------------
        TBIT      @_FpgaDataBlock+21,#7 ; [CPU_] |359| 
        B         $C$L15,NTC            ; [CPU_] |359| 
        ; branchcc occurs ; [] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 361,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | return 1;                                                              
;----------------------------------------------------------------------
        AND       AL,@_FpgaDataBlock+21,#0x0001 ; [CPU_] |361| 
        B         $C$L16,UNC            ; [CPU_] |361| 
        ; branch occurs ; [] |361| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 359,column 14,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |359| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 362,column 1,is_stmt,isa 0
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$117, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$117, DW_AT_TI_end_line(0x16a)
	.dwattr $C$DW$117, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$117

	.sect	".text"
	.clink
	.global	_initializeHsensor

$C$DW$119	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$119, DW_AT_name("initializeHsensor")
	.dwattr $C$DW$119, DW_AT_low_pc(_initializeHsensor)
	.dwattr $C$DW$119, DW_AT_high_pc(0x00)
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_initializeHsensor")
	.dwattr $C$DW$119, DW_AT_external
	.dwattr $C$DW$119, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$119, DW_AT_TI_begin_line(0x16d)
	.dwattr $C$DW$119, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$119, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 366,column 1,is_stmt,address _initializeHsensor,isa 0

	.dwfde $C$DW$CIE, _initializeHsensor
;----------------------------------------------------------------------
; 365 | void initializeHsensor(void)                                           
; 367 | //For SK Hight Chk generate in4 interrupt                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _initializeHsensor            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_initializeHsensor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 369,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | GpioCtrlRegs.GPAMUX1.bit.GPIO3 = 0;  //Set as GPIO function            
;----------------------------------------------------------------------
        MOVW      DP,#_GpioCtrlRegs+6   ; [CPU_U] 
        AND       @_GpioCtrlRegs+6,#0xff3f ; [CPU_] |369| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 370,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | GpioCtrlRegs.GPADIR.bit.GPIO3 = 0;        //GPIO3 Inputs               
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+10,#0xfff7 ; [CPU_] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 371,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | GpioCtrlRegs.GPAPUD.bit.GPIO3 = 0;   // Enable pull-up on GPIO3        
;----------------------------------------------------------------------
        AND       @_GpioCtrlRegs+12,#0xfff7 ; [CPU_] |371| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 373,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | GpioIntRegs.GPIOXINT2SEL.bit.GPIOSEL = 0x03;    // 对刀高度   选GP
;     | IO3为XINT2                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_GpioIntRegs+1    ; [CPU_U] 
        AND       AL,@_GpioIntRegs+1,#0xffe0 ; [CPU_] |373| 
        ORB       AL,#0x03              ; [CPU_] |373| 
        MOV       @_GpioIntRegs+1,AL    ; [CPU_] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 375,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | EDIS;                                                                  
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 376,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$119, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$119, DW_AT_TI_end_line(0x178)
	.dwattr $C$DW$119, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$119

	.sect	".text"
	.clink
	.global	_SK_LockMotor

$C$DW$121	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$121, DW_AT_name("SK_LockMotor")
	.dwattr $C$DW$121, DW_AT_low_pc(_SK_LockMotor)
	.dwattr $C$DW$121, DW_AT_high_pc(0x00)
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_SK_LockMotor")
	.dwattr $C$DW$121, DW_AT_external
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$121, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$121, DW_AT_TI_begin_line(0x17e)
	.dwattr $C$DW$121, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$121, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 383,column 1,is_stmt,address _SK_LockMotor,isa 0

	.dwfde $C$DW$CIE, _SK_LockMotor
;----------------------------------------------------------------------
; 382 | I16 SK_LockMotor(void)                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SK_LockMotor                 FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            1 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_SK_LockMotor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _MotorStatus
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("MotorStatus")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_MotorStatus")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 384,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | I16 MotorStatus = 0;                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | SetFpgaDelay(200000); //200ms                                          
;----------------------------------------------------------------------
        MOVIZ     R0H,#18499            ; [CPU_] |385| 
        MOVXI     R0H,#20480            ; [CPU_] |385| 
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_name("_SetFpgaDelay")
	.dwattr $C$DW$123, DW_AT_TI_call

        LCR       #_SetFpgaDelay        ; [CPU_] |385| 
        ; call occurs [#_SetFpgaDelay] ; [] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | SetMotorCtrl(ALLMOTOR,0,0,0,0); //关所有电机                      
;----------------------------------------------------------------------
        MOVB      AL,#10                ; [CPU_] |386| 
        MOVB      XAR4,#0               ; [CPU_] |386| 
        MOVB      XAR5,#0               ; [CPU_] |386| 
        MOVB      AH,#0                 ; [CPU_] |386| 
        MOV       *-SP[1],#0            ; [CPU_] |386| 
$C$DW$124	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$124, DW_AT_low_pc(0x00)
	.dwattr $C$DW$124, DW_AT_name("_SetMotorCtrl")
	.dwattr $C$DW$124, DW_AT_TI_call

        LCR       #_SetMotorCtrl        ; [CPU_] |386| 
        ; call occurs [#_SetMotorCtrl] ; [] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | DELAY_US(10000);        //10ms                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#10000           ; [CPU_U] |387| 
        MOVL      ACC,XAR4              ; [CPU_] |387| 
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |387| 
        ; call occurs [#_DELAY_US] ; [] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 388,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | SetFpgaDelay(200000); //200ms                                          
;----------------------------------------------------------------------
        MOVIZ     R0H,#18499            ; [CPU_] |388| 
        MOVXI     R0H,#20480            ; [CPU_] |388| 
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_name("_SetFpgaDelay")
	.dwattr $C$DW$126, DW_AT_TI_call

        LCR       #_SetFpgaDelay        ; [CPU_] |388| 
        ; call occurs [#_SetFpgaDelay] ; [] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 389,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 389 | SetMotorCtrl(ALLMOTOR,1,0,0,0); //开所有电机                      
;----------------------------------------------------------------------
        MOVB      AL,#10                ; [CPU_] |389| 
        MOVB      XAR4,#0               ; [CPU_] |389| 
        MOVB      XAR5,#0               ; [CPU_] |389| 
        MOVB      AH,#1                 ; [CPU_] |389| 
        MOV       *-SP[1],#0            ; [CPU_] |389| 
$C$DW$127	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$127, DW_AT_low_pc(0x00)
	.dwattr $C$DW$127, DW_AT_name("_SetMotorCtrl")
	.dwattr $C$DW$127, DW_AT_TI_call

        LCR       #_SetMotorCtrl        ; [CPU_] |389| 
        ; call occurs [#_SetMotorCtrl] ; [] |389| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 390,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 390 | DELAY_US(10000);        //10ms                                         
;----------------------------------------------------------------------
        MOVL      XAR4,#10000           ; [CPU_U] |390| 
        MOVL      ACC,XAR4              ; [CPU_] |390| 
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$128, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |390| 
        ; call occurs [#_DELAY_US] ; [] |390| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 391,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | if(ReadyX)      MotorStatus |= 0x01;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+20 ; [CPU_U] 
        TBIT      @_FpgaDataBlock+20,#6 ; [CPU_] |391| 
        B         $C$L17,NTC            ; [CPU_] |391| 
        ; branchcc occurs ; [] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 391,column 13,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        ORB       AL,#0x01              ; [CPU_] |391| 
        MOVZ      AR1,AL                ; [CPU_] |391| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 392,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | if(ReadyY)      MotorStatus |= 0x02;                                   
;----------------------------------------------------------------------
        TBIT      @_FpgaDataBlock+20,#15 ; [CPU_] |392| 
        B         $C$L18,NTC            ; [CPU_] |392| 
        ; branchcc occurs ; [] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 392,column 13,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        ORB       AL,#0x02              ; [CPU_] |392| 
        MOVZ      AR1,AL                ; [CPU_] |392| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 393,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | if(ReadyZ)      MotorStatus |= 0x04;                                   
;----------------------------------------------------------------------
        TBIT      @_FpgaDataBlock+21,#7 ; [CPU_] |393| 
        B         $C$L19,NTC            ; [CPU_] |393| 
        ; branchcc occurs ; [] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 393,column 13,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        ORB       AL,#0x04              ; [CPU_] |393| 
        MOVZ      AR1,AL                ; [CPU_] |393| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 394,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | if(ReadyU)      MotorStatus |= 0x08;                                   
;----------------------------------------------------------------------
        TBIT      @_FpgaDataBlock+21,#0 ; [CPU_] |394| 
        B         $C$L20,NTC            ; [CPU_] |394| 
        ; branchcc occurs ; [] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 394,column 13,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        ORB       AL,#0x08              ; [CPU_] |394| 
        MOVZ      AR1,AL                ; [CPU_] |394| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 395,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 395 | return MotorStatus;                                                    
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 396,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$129	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$129, DW_AT_low_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$121, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$121, DW_AT_TI_end_line(0x18c)
	.dwattr $C$DW$121, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$121

	.sect	".text"
	.clink
	.global	_m4_ta_UpDow

$C$DW$130	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$130, DW_AT_name("m4_ta_UpDow")
	.dwattr $C$DW$130, DW_AT_low_pc(_m4_ta_UpDow)
	.dwattr $C$DW$130, DW_AT_high_pc(0x00)
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_m4_ta_UpDow")
	.dwattr $C$DW$130, DW_AT_external
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$130, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$130, DW_AT_TI_begin_line(0x2c9)
	.dwattr $C$DW$130, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$130, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 714,column 1,is_stmt,address _m4_ta_UpDow,isa 0

	.dwfde $C$DW$CIE, _m4_ta_UpDow
$C$DW$131	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$131, DW_AT_name("v0")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_v0")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$132	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$132, DW_AT_name("vend")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_vend")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$133	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$133, DW_AT_name("absx")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_absx")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg0]

$C$DW$134	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$134, DW_AT_name("absy")
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_absy")
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$134, DW_AT_location[DW_OP_breg20 -4]

$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_name("absz")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_absz")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_breg20 -6]

$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("absu")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_absu")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_breg20 -8]

$C$DW$137	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$137, DW_AT_name("vel")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$187)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_regx 0x33]

$C$DW$138	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$138, DW_AT_name("acc")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$187)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_regx 0x37]

$C$DW$139	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$139, DW_AT_name("bPause")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_bPause")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_reg12]

$C$DW$140	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$140, DW_AT_name("bnAcc")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_bnAcc")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 713 | I16     m4_ta_UpDow(F32 v0,F32 vend,I32 absx,I32 absy,I32 absz,I32 absu
;     | ,f32 vel,f32 acc,bool bPause,int bnAcc) // ta 绝对座标             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _m4_ta_UpDow                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_m4_ta_UpDow:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 715,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |715| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 716,column 1,is_stmt,isa 0
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$130, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$130, DW_AT_TI_end_line(0x2cc)
	.dwattr $C$DW$130, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$130

	.sect	".text"
	.clink
	.global	_StartHightChk

$C$DW$142	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$142, DW_AT_name("StartHightChk")
	.dwattr $C$DW$142, DW_AT_low_pc(_StartHightChk)
	.dwattr $C$DW$142, DW_AT_high_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_StartHightChk")
	.dwattr $C$DW$142, DW_AT_external
	.dwattr $C$DW$142, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$142, DW_AT_TI_begin_line(0x2e2)
	.dwattr $C$DW$142, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$142, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 739,column 1,is_stmt,address _StartHightChk,isa 0

	.dwfde $C$DW$CIE, _StartHightChk
;----------------------------------------------------------------------
; 738 | void StartHightChk(void)                                               
; 740 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartHightChk                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartHightChk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 741,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 741 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$143, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |741| 
        ; call occurs [#_CPU_SR_Save] ; [] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 742,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 742 | HightLock = 0;                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_HightLock        ; [CPU_U] 
        MOV       @_HightLock,#0        ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 744,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 744 | PieCtrlRegs.PIEIER1.bit.INTx5 = 1;          //open HSensorchk          
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+2    ; [CPU_U] 
        OR        @_PieCtrlRegs+2,#0x0010 ; [CPU_] |744| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 745,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 745 | bNoReadFpga = 1;                // disable read FPGA                   
;----------------------------------------------------------------------
        MOVW      DP,#_bNoReadFpga      ; [CPU_U] 
        MOVB      @_bNoReadFpga,#1,UNC  ; [CPU_] |745| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 747,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 747 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |747| 
        ; call occurs [#_CPU_SR_Restore] ; [] |747| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 748,column 1,is_stmt,isa 0
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$142, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$142, DW_AT_TI_end_line(0x2ec)
	.dwattr $C$DW$142, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$142

	.sect	".text"
	.clink
	.global	_ClearHightLock

$C$DW$146	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$146, DW_AT_name("ClearHightLock")
	.dwattr $C$DW$146, DW_AT_low_pc(_ClearHightLock)
	.dwattr $C$DW$146, DW_AT_high_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_ClearHightLock")
	.dwattr $C$DW$146, DW_AT_external
	.dwattr $C$DW$146, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$146, DW_AT_TI_begin_line(0x2ed)
	.dwattr $C$DW$146, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$146, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 750,column 1,is_stmt,address _ClearHightLock,isa 0

	.dwfde $C$DW$CIE, _ClearHightLock
;----------------------------------------------------------------------
; 749 | void ClearHightLock(void)                                              
; 751 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearHightLock               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearHightLock:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 752,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 752 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |752| 
        ; call occurs [#_CPU_SR_Save] ; [] |752| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 753,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 753 | HightLock = 0;                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_HightLock        ; [CPU_U] 
        MOV       @_HightLock,#0        ; [CPU_] |753| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 754,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 754 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |754| 
        ; call occurs [#_CPU_SR_Restore] ; [] |754| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 755,column 1,is_stmt,isa 0
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$146, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$146, DW_AT_TI_end_line(0x2f3)
	.dwattr $C$DW$146, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$146

	.sect	".text"
	.clink
	.global	_StopHightChk

$C$DW$150	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$150, DW_AT_name("StopHightChk")
	.dwattr $C$DW$150, DW_AT_low_pc(_StopHightChk)
	.dwattr $C$DW$150, DW_AT_high_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_StopHightChk")
	.dwattr $C$DW$150, DW_AT_external
	.dwattr $C$DW$150, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$150, DW_AT_TI_begin_line(0x2f6)
	.dwattr $C$DW$150, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$150, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 759,column 1,is_stmt,address _StopHightChk,isa 0

	.dwfde $C$DW$CIE, _StopHightChk
;----------------------------------------------------------------------
; 758 | void StopHightChk(void)                                                
; 760 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StopHightChk                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StopHightChk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 761,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 761 | DisableInterrupt;                                                      
; 762 | //      bHighStart = 0;                                                
;----------------------------------------------------------------------
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |761| 
        ; call occurs [#_CPU_SR_Save] ; [] |761| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 763,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 763 | PieCtrlRegs.PIEIER1.bit.INTx5 = 0;          //close Hsensorchk         
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+2    ; [CPU_U] 
        AND       @_PieCtrlRegs+2,#0xffef ; [CPU_] |763| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 764,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 764 | bNoReadFpga = 0;                // enable read FPGA                    
; 765 | //PieCtrlRegs.PIEIER1.bit.INTx7 = 1;      //open timer0 interrupt      
;----------------------------------------------------------------------
        MOVW      DP,#_bNoReadFpga      ; [CPU_U] 
        MOV       @_bNoReadFpga,#0      ; [CPU_] |764| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 766,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 766 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |766| 
        ; call occurs [#_CPU_SR_Restore] ; [] |766| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 767,column 1,is_stmt,isa 0
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$150, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$150, DW_AT_TI_end_line(0x2ff)
	.dwattr $C$DW$150, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$150

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_HSensorChk_isr

$C$DW$154	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$154, DW_AT_name("HSensorChk_isr")
	.dwattr $C$DW$154, DW_AT_low_pc(_HSensorChk_isr)
	.dwattr $C$DW$154, DW_AT_high_pc(0x00)
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_HSensorChk_isr")
	.dwattr $C$DW$154, DW_AT_external
	.dwattr $C$DW$154, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$154, DW_AT_TI_begin_line(0x305)
	.dwattr $C$DW$154, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$154, DW_AT_TI_interrupt
	.dwattr $C$DW$154, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 774,column 1,is_stmt,address _HSensorChk_isr,isa 0

	.dwfde $C$DW$CIE, _HSensorChk_isr
;----------------------------------------------------------------------
; 773 | interrupt void HSensorChk_isr(void)  // XINT2                          
; 775 | //OSIntEnter();                                                        
; 776 | //volatile int i;                                                      
; 777 | //if(bHighStart)                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HSensorChk_isr               FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_HSensorChk_isr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ASP       ; [CPU_] 
        PUSH      RB                    ; [CPU_] 
	.dwcfi	save_reg_to_mem, 73, 2
	.dwcfi	save_reg_to_mem, 74, 3
	.dwcfi	cfa_offset, -4
        PUSH      AR1H:AR0H             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 5, 4
	.dwcfi	save_reg_to_mem, 7, 5
	.dwcfi	cfa_offset, -6
        MOVL      *SP++,XT              ; [CPU_] 
	.dwcfi	save_reg_to_mem, 21, 6
	.dwcfi	save_reg_to_mem, 22, 7
	.dwcfi	cfa_offset, -8
        MOVL      *SP++,XAR4            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 12, 8
	.dwcfi	save_reg_to_mem, 13, 9
	.dwcfi	cfa_offset, -10
        MOVL      *SP++,XAR5            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 14, 10
	.dwcfi	save_reg_to_mem, 15, 11
	.dwcfi	cfa_offset, -12
        MOVL      *SP++,XAR6            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 16, 12
	.dwcfi	save_reg_to_mem, 17, 13
	.dwcfi	cfa_offset, -14
        MOVL      *SP++,XAR7            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 18, 14
	.dwcfi	save_reg_to_mem, 19, 15
	.dwcfi	cfa_offset, -16
        MOV32     *SP++,STF             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 39, 16
	.dwcfi	save_reg_to_mem, 40, 17
	.dwcfi	cfa_offset, -18
        MOV32     *SP++,R0H             ; [CPU_] 
        MOV32     *SP++,R1H             ; [CPU_] 
        MOV32     *SP++,R2H             ; [CPU_] 
        MOV32     *SP++,R3H             ; [CPU_] 
        SETFLG    RNDF32=1, RNDF64=1    ; [CPU_] 
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 778,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 778 | BSP_IntEn(BSP_INT_ID_INT1);                                            
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |778| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |778| 
        ; call occurs [#_BSP_IntEn] ; [] |778| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 779,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 779 | HightLock = 1;                                                         
; 782 | //HSensorChk_endloop:                                                  
; 783 | // Acknowledge this interrupt to get more from group 1                 
;----------------------------------------------------------------------
        MOVW      DP,#_HightLock        ; [CPU_U] 
        MOVB      @_HightLock,#1,UNC    ; [CPU_] |779| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 784,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 784 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP1; // PIEACK_GROUP12;      // PIEA
;     | CK_GROUP1;                                                             
; 785 | //OSIntExit();                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#1,UNC ; [CPU_] |784| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 786,column 1,is_stmt,isa 0
        MOV32     R3H,*--SP             ; [CPU_] 
        MOV32     R2H,*--SP             ; [CPU_] 
        MOV32     R1H,*--SP             ; [CPU_] 
        MOV32     R0H,*--SP             ; [CPU_] 
        MOV32     STF,*--SP             ; [CPU_] 
	.dwcfi	cfa_offset, -16
	.dwcfi	restore_reg, 39
	.dwcfi	restore_reg, 40
        MOVL      XAR7,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -14
	.dwcfi	restore_reg, 18
        MOVL      XAR6,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -12
	.dwcfi	restore_reg, 16
        MOVL      XAR5,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -10
	.dwcfi	restore_reg, 14
        MOVL      XAR4,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -8
	.dwcfi	restore_reg, 12
        MOVL      XT,*--SP              ; [CPU_] 
	.dwcfi	cfa_offset, -6
	.dwcfi	restore_reg, 22
	.dwcfi	restore_reg, 21
        POP       AR1H:AR0H             ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 5
	.dwcfi	restore_reg, 7
        POP       RB                    ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 73
	.dwcfi	restore_reg, 74
        NASP      ; [CPU_] 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$154, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$154, DW_AT_TI_end_line(0x312)
	.dwattr $C$DW$154, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$154

	.sect	".text"
	.clink
	.global	_PhotoElecttricChk

$C$DW$157	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$157, DW_AT_name("PhotoElecttricChk")
	.dwattr $C$DW$157, DW_AT_low_pc(_PhotoElecttricChk)
	.dwattr $C$DW$157, DW_AT_high_pc(0x00)
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_PhotoElecttricChk")
	.dwattr $C$DW$157, DW_AT_external
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$157, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$157, DW_AT_TI_begin_line(0x32b)
	.dwattr $C$DW$157, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$157, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 812,column 1,is_stmt,address _PhotoElecttricChk,isa 0

	.dwfde $C$DW$CIE, _PhotoElecttricChk
;----------------------------------------------------------------------
; 811 | int PhotoElecttricChk(void)     // 光电检测                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PhotoElecttricChk            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PhotoElecttricChk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 813,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 813 | if(dspstatus == DSPIDLE)                                               
;----------------------------------------------------------------------
        MOVW      DP,#_dspstatus        ; [CPU_U] 
        MOV       AL,@_dspstatus        ; [CPU_] |813| 
        CMPB      AL,#22                ; [CPU_] |813| 
        B         $C$L21,NEQ            ; [CPU_] |813| 
        ; branchcc occurs ; [] |813| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 815,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 815 | StartHightChk();        // 开始检测                                
; 816 | //DELAY_US(10000);      // 10sm                                        
; 817 | //StartHightChk();      // 开始检测                                
;----------------------------------------------------------------------
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_StartHightChk")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_StartHightChk       ; [CPU_] |815| 
        ; call occurs [#_StartHightChk] ; [] |815| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 818,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 818 | bNeedPhotoChk = 1;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_bNeedPhotoChk    ; [CPU_U] 
        MOVB      @_bNeedPhotoChk,#1,UNC ; [CPU_] |818| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 820,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 820 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |820| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 821,column 1,is_stmt,isa 0
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$157, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$157, DW_AT_TI_end_line(0x335)
	.dwattr $C$DW$157, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$157

	.sect	".text"
	.clink
	.global	_PhotoElecttricChk_Clr

$C$DW$160	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$160, DW_AT_name("PhotoElecttricChk_Clr")
	.dwattr $C$DW$160, DW_AT_low_pc(_PhotoElecttricChk_Clr)
	.dwattr $C$DW$160, DW_AT_high_pc(0x00)
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_PhotoElecttricChk_Clr")
	.dwattr $C$DW$160, DW_AT_external
	.dwattr $C$DW$160, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$160, DW_AT_TI_begin_line(0x337)
	.dwattr $C$DW$160, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$160, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 824,column 1,is_stmt,address _PhotoElecttricChk_Clr,isa 0

	.dwfde $C$DW$CIE, _PhotoElecttricChk_Clr
;----------------------------------------------------------------------
; 823 | void PhotoElecttricChk_Clr(void)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PhotoElecttricChk_Clr        FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PhotoElecttricChk_Clr:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 825,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 825 | if(dspstatus == DSPIDLE)                                               
;----------------------------------------------------------------------
        MOVW      DP,#_dspstatus        ; [CPU_U] 
        MOV       AL,@_dspstatus        ; [CPU_] |825| 
        CMPB      AL,#22                ; [CPU_] |825| 
        B         $C$L22,NEQ            ; [CPU_] |825| 
        ; branchcc occurs ; [] |825| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 827,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 827 | StopHightChk();                                                        
;----------------------------------------------------------------------
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_name("_StopHightChk")
	.dwattr $C$DW$161, DW_AT_TI_call

        LCR       #_StopHightChk        ; [CPU_] |827| 
        ; call occurs [#_StopHightChk] ; [] |827| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 828,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 828 | bNeedPhotoChk = 0;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_bNeedPhotoChk    ; [CPU_U] 
        MOV       @_bNeedPhotoChk,#0    ; [CPU_] |828| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 830,column 1,is_stmt,isa 0
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$160, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$160, DW_AT_TI_end_line(0x33e)
	.dwattr $C$DW$160, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$160

	.sect	".text"
	.clink
	.global	_U8toInt16

$C$DW$163	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$163, DW_AT_name("U8toInt16")
	.dwattr $C$DW$163, DW_AT_low_pc(_U8toInt16)
	.dwattr $C$DW$163, DW_AT_high_pc(0x00)
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_U8toInt16")
	.dwattr $C$DW$163, DW_AT_external
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$163, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$163, DW_AT_TI_begin_line(0x348)
	.dwattr $C$DW$163, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$163, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 841,column 1,is_stmt,address _U8toInt16,isa 0

	.dwfde $C$DW$CIE, _U8toInt16
$C$DW$164	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$164, DW_AT_name("xx")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_xx")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 840 | int     U8toInt16(U16 xx)  // 符号位扩展                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _U8toInt16                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_U8toInt16:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _xx
$C$DW$165	.dwtag  DW_TAG_variable
	.dwattr $C$DW$165, DW_AT_name("xx")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_xx")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _hibyte
$C$DW$166	.dwtag  DW_TAG_variable
	.dwattr $C$DW$166, DW_AT_name("hibyte")
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_hibyte")
	.dwattr $C$DW$166, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$166, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 842 | int highcomp,hibyte;                                                   
; 844 | highcomp = (xx & 0x0080);                                              
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 845,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 845 | if(highcomp)  hibyte = 0xFF00;                                         
; 846 | else              hibyte = 0x0000;                                     
;----------------------------------------------------------------------
        TBIT      AL,#7                 ; [CPU_] |845| 
        B         $C$L23,NTC            ; [CPU_] |845| 
        ; branchcc occurs ; [] |845| 
        MOV       AH,#-256              ; [CPU_] |845| 
        B         $C$L24,UNC            ; [CPU_] |845| 
        ; branch occurs ; [] |845| 
$C$L23:    
        MOVB      AH,#0                 ; [CPU_] |845| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 847,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 847 | highcomp = (hibyte | (xx & 0x0FF));                                    
;----------------------------------------------------------------------
        ANDB      AL,#255               ; [CPU_] |847| 
        OR        AL,AH                 ; [CPU_] |847| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 848,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 848 | return highcomp;                                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 849,column 1,is_stmt,isa 0
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$163, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$163, DW_AT_TI_end_line(0x351)
	.dwattr $C$DW$163, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$163

	.sect	".text"
	.clink
	.global	_GetDuidaoDeeps

$C$DW$168	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$168, DW_AT_name("GetDuidaoDeeps")
	.dwattr $C$DW$168, DW_AT_low_pc(_GetDuidaoDeeps)
	.dwattr $C$DW$168, DW_AT_high_pc(0x00)
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_GetDuidaoDeeps")
	.dwattr $C$DW$168, DW_AT_external
	.dwattr $C$DW$168, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$168, DW_AT_TI_begin_line(0x353)
	.dwattr $C$DW$168, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$168, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 852,column 1,is_stmt,address _GetDuidaoDeeps,isa 0

	.dwfde $C$DW$CIE, _GetDuidaoDeeps
$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_name("milltype")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_milltype")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg0]

$C$DW$170	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$170, DW_AT_name("PrincipalDeep")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_PrincipalDeep")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg12]

$C$DW$171	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$171, DW_AT_name("MaoshuaDeep")
	.dwattr $C$DW$171, DW_AT_TI_symbol_name("_MaoshuaDeep")
	.dwattr $C$DW$171, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$171, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 851 | void GetDuidaoDeeps(int milltype,F32 *PrincipalDeep,F32 *MaoshuaDeep)
;     |  // unit: 0.01mm                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetDuidaoDeeps               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetDuidaoDeeps:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _PrincipalDeep
$C$DW$172	.dwtag  DW_TAG_variable
	.dwattr $C$DW$172, DW_AT_name("PrincipalDeep")
	.dwattr $C$DW$172, DW_AT_TI_symbol_name("_PrincipalDeep")
	.dwattr $C$DW$172, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$172, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _MaoshuaDeep
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("MaoshuaDeep")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_MaoshuaDeep")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 853,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 853 | switch(milltype)                                                       
; 855 |         case 4: // 120 铣刀 头 , 2mm,10mm                           
; 856 |                 *PrincipalDeep  = 6000.0;       // 对刀 深度       
; 857 |                 *MaoshuaDeep    = 9200.0;                              
; 858 |                 break;                                                 
; 859 |         case 0: // 1kw 铣刀 2mm,2mm 导程                           
; 860 |                 *PrincipalDeep  = 2600.0;       // 对刀 深度       
; 861 |                 *MaoshuaDeep    = 4000.0;       //38.0;                
; 862 |                 break;                                                 
; 863 |         case 2: // 1.8kw,10mm,10mm 导 程                             
; 864 |                 *PrincipalDeep  = 3200.0;       // 对刀 深度       
; 865 |                 *MaoshuaDeep    = 4500.0;       // 毛 刷             
; 866 |                 break;                                                 
; 867 |         default://1: 3.6kw 铣刀 10mm,10mm                            
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |853| 
        B         $C$L27,EQ             ; [CPU_] |853| 
        ; branchcc occurs ; [] |853| 
        CMPB      AL,#2                 ; [CPU_] |853| 
        B         $C$L26,EQ             ; [CPU_] |853| 
        ; branchcc occurs ; [] |853| 
        CMPB      AL,#4                 ; [CPU_] |853| 
        B         $C$L25,EQ             ; [CPU_] |853| 
        ; branchcc occurs ; [] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 868,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 868 | *PrincipalDeep  = 3200.0;       // 对刀 深度                       
;----------------------------------------------------------------------
        MOVIZ     R0H,#17736            ; [CPU_] |868| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |868| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 869,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 869 | *MaoshuaDeep    = 7600.0;       //                                     
;----------------------------------------------------------------------
        MOVIZ     R0H,#17901            ; [CPU_] |869| 
        MOVXI     R0H,#32768            ; [CPU_] |869| 
        MOV32     *+XAR5[0],R0H         ; [CPU_] |869| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 870,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 870 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L28,UNC            ; [CPU_] |870| 
        ; branch occurs ; [] |870| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 856,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17851            ; [CPU_] |856| 
        MOVXI     R0H,#32768            ; [CPU_] |856| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |856| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 857,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17935            ; [CPU_] |857| 
        MOVXI     R0H,#49152            ; [CPU_] |857| 
        MOV32     *+XAR5[0],R0H         ; [CPU_] |857| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 858,column 4,is_stmt,isa 0
        B         $C$L28,UNC            ; [CPU_] |858| 
        ; branch occurs ; [] |858| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 864,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17736            ; [CPU_] |864| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |864| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 865,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17804            ; [CPU_] |865| 
        MOVXI     R0H,#40960            ; [CPU_] |865| 
        MOV32     *+XAR5[0],R0H         ; [CPU_] |865| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 866,column 4,is_stmt,isa 0
        B         $C$L28,UNC            ; [CPU_] |866| 
        ; branch occurs ; [] |866| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 860,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17698            ; [CPU_] |860| 
        MOVXI     R0H,#32768            ; [CPU_] |860| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |860| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 861,column 4,is_stmt,isa 0
        MOVIZ     R0H,#17786            ; [CPU_] |861| 
        MOV32     *+XAR5[0],R0H         ; [CPU_] |861| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 872,column 1,is_stmt,isa 0
$C$DW$174	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$174, DW_AT_low_pc(0x00)
	.dwattr $C$DW$174, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$168, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$168, DW_AT_TI_end_line(0x368)
	.dwattr $C$DW$168, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$168

	.sect	".text"
	.clink
	.global	_Adjust_preDown

$C$DW$175	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$175, DW_AT_name("Adjust_preDown")
	.dwattr $C$DW$175, DW_AT_low_pc(_Adjust_preDown)
	.dwattr $C$DW$175, DW_AT_high_pc(0x00)
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_Adjust_preDown")
	.dwattr $C$DW$175, DW_AT_external
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$175, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$175, DW_AT_TI_begin_line(0x36d)
	.dwattr $C$DW$175, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$175, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 878,column 1,is_stmt,address _Adjust_preDown,isa 0

	.dwfde $C$DW$CIE, _Adjust_preDown
;----------------------------------------------------------------------
; 877 | int Adjust_preDown() // 自动对刀 高度预下落                   
; 879 | int nRet;                                                              
; 880 | F32 tmp         = 3000.0;         // 30mm pps                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Adjust_preDown               FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_Adjust_preDown:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOV32     *SP++,R4H             ; [CPU_] 
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
;* R1HL  assigned to _tmp
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("tmp")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_regx 0x2f]

;* R4HL  assigned to _highpps
$C$DW$177	.dwtag  DW_TAG_variable
	.dwattr $C$DW$177, DW_AT_name("highpps")
	.dwattr $C$DW$177, DW_AT_TI_symbol_name("_highpps")
	.dwattr $C$DW$177, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$177, DW_AT_location[DW_OP_regx 0x3b]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 881,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 881 | F32 highpps = FtoINT(tmp *Ufactor);     // 43-16=29mm                  
;----------------------------------------------------------------------
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_Getufactor")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_Getufactor          ; [CPU_] |881| 
        ; call occurs [#_Getufactor] ; [] |881| 
        MOVIZ     R1H,#17723            ; [CPU_] |881| 
        MOVXI     R1H,#32768            ; [CPU_] |881| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |881| 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_FtoINT")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |881| 
        ; call occurs [#_FtoINT] ; [] |881| 
        MOV32     R4H,R0H               ; [CPU_] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 882,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 882 | F32 vel         = 10000.0*Ufactor;      // 6cm/s                       
; 883 | F32 acc         = 100000.0;     // 加速度, 1M/ss                    
;----------------------------------------------------------------------
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_Getufactor")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_Getufactor          ; [CPU_] |882| 
        ; call occurs [#_Getufactor] ; [] |882| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 884,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 884 | nRet = m4_ta_UpDow(STARTVEL,STARTVEL,Absx,Absy,Absz,highpps,vel,acc,NOP
;     | AUSE,SETACC);    //Adjust_preDown //到位                             
;----------------------------------------------------------------------
        MOVW      DP,#_MotionVarBlock+70 ; [CPU_U] 
        MOVL      XAR6,@_MotionVarBlock+70 ; [CPU_] |884| 
        F32TOI32  R0H,R4H               ; [CPU_] |884| 
        MOVL      ACC,@_MotionVarBlock+72 ; [CPU_] |884| 
        MOVL      *-SP[2],XAR6          ; [CPU_] |884| 
        MOVL      *-SP[4],ACC           ; [CPU_] |884| 
        MOVL      ACC,@_MotionVarBlock+68 ; [CPU_] |884| 
        MOV32     *-SP[6],R0H           ; [CPU_] |884| 
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_name("_m4_ta_UpDow")
	.dwattr $C$DW$181, DW_AT_TI_call

        LCR       #_m4_ta_UpDow         ; [CPU_] |884| 
        ; call occurs [#_m4_ta_UpDow] ; [] |884| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 885,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 885 | return nRet;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 886,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOV32     R4H,*--SP             ; [CPU_] 
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$175, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$175, DW_AT_TI_end_line(0x376)
	.dwattr $C$DW$175, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$175

	.sect	".text"
	.clink
	.global	_GetCurrentToolDeep2Comp

$C$DW$183	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$183, DW_AT_name("GetCurrentToolDeep2Comp")
	.dwattr $C$DW$183, DW_AT_low_pc(_GetCurrentToolDeep2Comp)
	.dwattr $C$DW$183, DW_AT_high_pc(0x00)
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_GetCurrentToolDeep2Comp")
	.dwattr $C$DW$183, DW_AT_external
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$183, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$183, DW_AT_TI_begin_line(0x378)
	.dwattr $C$DW$183, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$183, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 889,column 1,is_stmt,address _GetCurrentToolDeep2Comp,isa 0

	.dwfde $C$DW$CIE, _GetCurrentToolDeep2Comp
;----------------------------------------------------------------------
; 888 | F32 GetCurrentToolDeep2Comp(void)       //取当前 刀具 对应的 �
;     | �度2 值.  unit:0.01mm 取 固定 高度补偿值                     
; 890 | int BladeIndex;                                                        
; 891 | F32 deep2;                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCurrentToolDeep2Comp      FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetCurrentToolDeep2Comp:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* T     assigned to _BladeIndex
$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("BladeIndex")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_reg22]

;* R0HL  assigned to _deep2
$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("deep2")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_deep2")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_regx 0x2b]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 892,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 892 | if(CurrentSubIndex != 1) CurrentSubIndex = 0;  //CurrentSocketNo       
;----------------------------------------------------------------------
        MOVW      DP,#_m_Para+946       ; [CPU_U] 
        MOV       AL,@_m_Para+946       ; [CPU_] |892| 
        CMPB      AL,#1                 ; [CPU_] |892| 
        B         $C$L29,EQ             ; [CPU_] |892| 
        ; branchcc occurs ; [] |892| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 892,column 27,is_stmt,isa 0
        MOV       @_m_Para+946,#0       ; [CPU_] |892| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 893,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 893 | BladeIndex = m_Para.DesignPara.Socket_Info[HeadGroupValue].BladeIndex[C
;     | urrentSubIndex];                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_HeadGroupValue   ; [CPU_U] 
        MOVL      XAR4,#_m_Para+54      ; [CPU_U] |893| 
        MOV       T,@_HeadGroupValue    ; [CPU_] |893| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |893| 
        MOVW      DP,#_m_Para+946       ; [CPU_U] 
        MPYB      P,T,#12               ; [CPU_] |893| 
        ADDL      ACC,P                 ; [CPU_] |893| 
        ADD       ACC,@_m_Para+946      ; [CPU_] |893| 
        MOVL      XAR4,ACC              ; [CPU_] |893| 
        MOVB      XAR0,#8               ; [CPU_] |893| 
        MOV       T,*+XAR4[AR0]         ; [CPU_] |893| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 894,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 894 | deep2 = m_Para.DesignPara.Blade_Info[BladeIndex].downDeep2;     //units
;     | : 0.01mm  落刀深度补偿 2                                         
;----------------------------------------------------------------------
        MPYB      ACC,T,#44             ; [CPU_] |894| 
        MOVL      XAR4,#_m_Para+140     ; [CPU_U] |894| 
        ADDL      XAR4,ACC              ; [CPU_] |894| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |894| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 895,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 895 | if( deep2 > 200.0)      deep2 = 200.0; // 限止 范围 +-2mm          
;----------------------------------------------------------------------
        B         $C$L30,UNC            ; [CPU_] |895| 
        ; branch occurs ; [] |895| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 895,column 21,is_stmt,isa 0
        MINF32    R0H,#17224            ; [CPU_] |895| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 896,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 896 | if( deep2 < -200.0)     deep2 = -200.0;                                
;----------------------------------------------------------------------
        MAXF32    R0H,#49992            ; [CPU_] |896| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 897,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 897 | return deep2;                                                          
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 898,column 1,is_stmt,isa 0
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$183, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$183, DW_AT_TI_end_line(0x382)
	.dwattr $C$DW$183, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$183

	.sect	".text"
	.clink
	.global	_SK_ZQuickReset

$C$DW$187	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$187, DW_AT_name("SK_ZQuickReset")
	.dwattr $C$DW$187, DW_AT_low_pc(_SK_ZQuickReset)
	.dwattr $C$DW$187, DW_AT_high_pc(0x00)
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_SK_ZQuickReset")
	.dwattr $C$DW$187, DW_AT_external
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$187, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$187, DW_AT_TI_begin_line(0x3ac)
	.dwattr $C$DW$187, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$187, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 941,column 1,is_stmt,address _SK_ZQuickReset,isa 0

	.dwfde $C$DW$CIE, _SK_ZQuickReset
$C$DW$188	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$188, DW_AT_name("pPos1")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_pPos1")
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$188, DW_AT_location[DW_OP_reg12]

$C$DW$189	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$189, DW_AT_name("pPos2")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_pPos2")
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$189, DW_AT_location[DW_OP_reg14]

$C$DW$190	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$190, DW_AT_name("bPos")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_bPos")
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$190, DW_AT_location[DW_OP_reg0]

$C$DW$191	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$191, DW_AT_name("MaxVel")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_MaxVel")
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$191, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$192	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$192, DW_AT_name("plastpx")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_plastpx")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$181)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 940 | I16  SK_ZQuickReset(F32 *pPos1, F32 *pPos2,bool bPos, F32 MaxVel,F32 *p
;     | lastpx )                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SK_ZQuickReset               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SK_ZQuickReset:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 942,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 942 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |942| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 943,column 1,is_stmt,isa 0
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$187, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$187, DW_AT_TI_end_line(0x3af)
	.dwattr $C$DW$187, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$187

	.sect	".text"
	.clink
	.global	_SetNoFpgaRead

$C$DW$194	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$194, DW_AT_name("SetNoFpgaRead")
	.dwattr $C$DW$194, DW_AT_low_pc(_SetNoFpgaRead)
	.dwattr $C$DW$194, DW_AT_high_pc(0x00)
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_SetNoFpgaRead")
	.dwattr $C$DW$194, DW_AT_external
	.dwattr $C$DW$194, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$194, DW_AT_TI_begin_line(0x3b6)
	.dwattr $C$DW$194, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$194, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 951,column 1,is_stmt,address _SetNoFpgaRead,isa 0

	.dwfde $C$DW$CIE, _SetNoFpgaRead
;----------------------------------------------------------------------
; 950 | void SetNoFpgaRead(void)                                               
; 952 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetNoFpgaRead                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetNoFpgaRead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 953,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 953 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |953| 
        ; call occurs [#_CPU_SR_Save] ; [] |953| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 954,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 954 | bNoReadFpga = 1;                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_bNoReadFpga      ; [CPU_U] 
        MOVB      @_bNoReadFpga,#1,UNC  ; [CPU_] |954| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 955,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 955 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$196, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |955| 
        ; call occurs [#_CPU_SR_Restore] ; [] |955| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 956,column 1,is_stmt,isa 0
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$194, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$194, DW_AT_TI_end_line(0x3bc)
	.dwattr $C$DW$194, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$194

	.sect	".text"
	.clink
	.global	_ClearNoFpgaRead

$C$DW$198	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$198, DW_AT_name("ClearNoFpgaRead")
	.dwattr $C$DW$198, DW_AT_low_pc(_ClearNoFpgaRead)
	.dwattr $C$DW$198, DW_AT_high_pc(0x00)
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_ClearNoFpgaRead")
	.dwattr $C$DW$198, DW_AT_external
	.dwattr $C$DW$198, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$198, DW_AT_TI_begin_line(0x3be)
	.dwattr $C$DW$198, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$198, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 959,column 1,is_stmt,address _ClearNoFpgaRead,isa 0

	.dwfde $C$DW$CIE, _ClearNoFpgaRead
;----------------------------------------------------------------------
; 958 | void ClearNoFpgaRead(void)                                             
; 960 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearNoFpgaRead              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearNoFpgaRead:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 961,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 961 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |961| 
        ; call occurs [#_CPU_SR_Save] ; [] |961| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 962,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 962 | bNoReadFpga = 0;                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_bNoReadFpga      ; [CPU_U] 
        MOV       @_bNoReadFpga,#0      ; [CPU_] |962| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 963,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 963 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |963| 
        ; call occurs [#_CPU_SR_Restore] ; [] |963| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 964,column 1,is_stmt,isa 0
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$198, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$198, DW_AT_TI_end_line(0x3c4)
	.dwattr $C$DW$198, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$198

	.sect	".text"
	.clink
	.global	_CombinDataInt

$C$DW$202	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$202, DW_AT_name("CombinDataInt")
	.dwattr $C$DW$202, DW_AT_low_pc(_CombinDataInt)
	.dwattr $C$DW$202, DW_AT_high_pc(0x00)
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_CombinDataInt")
	.dwattr $C$DW$202, DW_AT_external
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$202, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$202, DW_AT_TI_begin_line(0x3da)
	.dwattr $C$DW$202, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$202, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 987,column 1,is_stmt,address _CombinDataInt,isa 0

	.dwfde $C$DW$CIE, _CombinDataInt
$C$DW$203	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$203, DW_AT_name("pPara")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_pPara")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$205)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 986 | int CombinDataInt(U16 *pPara) // 自定义 的 绝对值 负数格式  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CombinDataInt                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CombinDataInt:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _tmp
$C$DW$204	.dwtag  DW_TAG_variable
	.dwattr $C$DW$204, DW_AT_name("tmp")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$204, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 988,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 988 | int tmp = CombinData(pPara,2); // 返回 无符号数                  
; 989 | if(tmp < 0) // 自定义 的 绝对值 负数格式                    
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |988| 
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_CombinData")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_CombinData          ; [CPU_] |988| 
        ; call occurs [#_CombinData] ; [] |988| 
        CMPB      AL,#0                 ; [CPU_] |988| 
        B         $C$L31,GEQ            ; [CPU_] |988| 
        ; branchcc occurs ; [] |988| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 991,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 991 | tmp &= 0x7fff;  // 去掉符号                                        
; 992 | tmp = -tmp;                                                            
;----------------------------------------------------------------------
        AND       AL,AL,#0x7fff         ; [CPU_] |991| 
        NEG       AL                    ; [CPU_] |991| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 994,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 994 | return tmp;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 995,column 1,is_stmt,isa 0
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$202, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$202, DW_AT_TI_end_line(0x3e3)
	.dwattr $C$DW$202, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$202

	.sect	".text"
	.clink
	.global	_CombinData24

$C$DW$207	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$207, DW_AT_name("CombinData24")
	.dwattr $C$DW$207, DW_AT_low_pc(_CombinData24)
	.dwattr $C$DW$207, DW_AT_high_pc(0x00)
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_CombinData24")
	.dwattr $C$DW$207, DW_AT_external
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$207, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$207, DW_AT_TI_begin_line(0x3e5)
	.dwattr $C$DW$207, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$207, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 998,column 1,is_stmt,address _CombinData24,isa 0

	.dwfde $C$DW$CIE, _CombinData24
$C$DW$208	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$208, DW_AT_name("pPara")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_pPara")
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$205)
	.dwattr $C$DW$208, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 997 | I32 CombinData24(U16 *pPara) // 自定义 的 绝对值 负数格式   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CombinData24                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CombinData24:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR6   assigned to _tmp
$C$DW$209	.dwtag  DW_TAG_variable
	.dwattr $C$DW$209, DW_AT_name("tmp")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$209, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 999 | //I32 xdata = 0;                                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1000,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1000 | I32 tmp = CombinData(pPara,3); // 返回 无符号数                  
; 1001 | if((tmp >= 0x00800000) || tmp < 0L)     // 自定义 的 绝对值 负�
;     | ��格式                                                               
;----------------------------------------------------------------------
        MOVB      AL,#3                 ; [CPU_] |1000| 
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_CombinData")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_CombinData          ; [CPU_] |1000| 
        ; call occurs [#_CombinData] ; [] |1000| 
        MOVL      XAR6,ACC              ; [CPU_] |1000| 
        MOV       AL,#0                 ; [CPU_] |1000| 
        MOV       AH,#128               ; [CPU_] |1000| 
        CMPL      ACC,XAR6              ; [CPU_] |1000| 
        B         $C$L32,LEQ            ; [CPU_] |1000| 
        ; branchcc occurs ; [] |1000| 
        MOVL      ACC,XAR6              ; [CPU_] 
        B         $C$L33,GEQ            ; [CPU_] |1000| 
        ; branchcc occurs ; [] |1000| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1003,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1003 | tmp &= 0x7fffff;        //24 位 去 掉 最高位                     
; 1004 | tmp = -tmp;                                                            
;----------------------------------------------------------------------
        MOVL      ACC,XAR6              ; [CPU_] 
        ANDB      AH,#127               ; [CPU_] |1003| 
        NEG       ACC                   ; [CPU_] |1003| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1006,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1006 | return tmp;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1007,column 1,is_stmt,isa 0
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$207, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$207, DW_AT_TI_end_line(0x3ef)
	.dwattr $C$DW$207, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$207

	.sect	".text"
	.clink
	.global	_GetPLCAlarm_FromVal

$C$DW$212	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$212, DW_AT_name("GetPLCAlarm_FromVal")
	.dwattr $C$DW$212, DW_AT_low_pc(_GetPLCAlarm_FromVal)
	.dwattr $C$DW$212, DW_AT_high_pc(0x00)
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_GetPLCAlarm_FromVal")
	.dwattr $C$DW$212, DW_AT_external
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$212, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$212, DW_AT_TI_begin_line(0x4d9)
	.dwattr $C$DW$212, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$212, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1242,column 1,is_stmt,address _GetPLCAlarm_FromVal,isa 0

	.dwfde $C$DW$CIE, _GetPLCAlarm_FromVal
$C$DW$213	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$213, DW_AT_name("val")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1241 | int GetPLCAlarm_FromVal(long val) // 从 PLC 返回 值 取 警报值  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetPLCAlarm_FromVal          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetPLCAlarm_FromVal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _alarmx
$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("alarmx")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_alarmx")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1243 | int alarmx;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1244,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1244 | alarmx = val & 0x001F;                                                 
; 1245 | if(alarmx){ // 有错误                                               
;----------------------------------------------------------------------
        ANDB      AL,#0x1f              ; [CPU_] |1244| 
        B         $C$L38,EQ             ; [CPU_] |1244| 
        ; branchcc occurs ; [] |1244| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1246,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1246 | if(alarmx & 0x01)               return ALMOREMEGENCY; //// bit0 PLC 急
;     | 停 0x0D, EMGALM=0x4A;                                                 
;----------------------------------------------------------------------
        TBIT      AL,#0                 ; [CPU_] |1246| 
        B         $C$L34,NTC            ; [CPU_] |1246| 
        ; branchcc occurs ; [] |1246| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1246,column 22,is_stmt,isa 0
        MOVB      AL,#13                ; [CPU_] |1246| 
        B         $C$L39,UNC            ; [CPU_] |1246| 
        ; branch occurs ; [] |1246| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1247,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1247 | else if(alarmx & 0x02)  return LESSMATERIALALARM; //    0xC8    // 无�
;     | ��告警                                                               
;----------------------------------------------------------------------
        TBIT      AL,#1                 ; [CPU_] |1247| 
        B         $C$L35,NTC            ; [CPU_] |1247| 
        ; branchcc occurs ; [] |1247| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1247,column 26,is_stmt,isa 0
        MOVB      AL,#200               ; [CPU_] |1247| 
        B         $C$L39,UNC            ; [CPU_] |1247| 
        ; branch occurs ; [] |1247| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1248,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1248 | else if(alarmx & 0x08)  return RAISPLATFORMALARM; //    0xC6    // 升�
;     | ��台电机告警                                                      
;----------------------------------------------------------------------
        TBIT      AL,#3                 ; [CPU_] |1248| 
        B         $C$L36,NTC            ; [CPU_] |1248| 
        ; branchcc occurs ; [] |1248| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1248,column 26,is_stmt,isa 0
        MOVB      AL,#198               ; [CPU_] |1248| 
        B         $C$L39,UNC            ; [CPU_] |1248| 
        ; branch occurs ; [] |1248| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1249,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1249 | else if(alarmx & 0x04)  return MATERIALTOOHIGH; //              0xC7
;     |  // 物料过高告警                                                 
;----------------------------------------------------------------------
        TBIT      AL,#2                 ; [CPU_] |1249| 
        B         $C$L37,NTC            ; [CPU_] |1249| 
        ; branchcc occurs ; [] |1249| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1249,column 26,is_stmt,isa 0
        MOVB      AL,#199               ; [CPU_] |1249| 
        B         $C$L39,UNC            ; [CPU_] |1249| 
        ; branch occurs ; [] |1249| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1250,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1250 | else if(alarmx & 0x10)  return WAITPLCRDY; //PLC 未 就 绪           
;----------------------------------------------------------------------
        TBIT      AL,#4                 ; [CPU_] |1250| 
        B         $C$L38,NTC            ; [CPU_] |1250| 
        ; branchcc occurs ; [] |1250| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1250,column 26,is_stmt,isa 0
        MOVB      AL,#201               ; [CPU_] |1250| 
        B         $C$L39,UNC            ; [CPU_] |1250| 
        ; branch occurs ; [] |1250| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1252 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1252| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1254,column 1,is_stmt,isa 0
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$212, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$212, DW_AT_TI_end_line(0x4e6)
	.dwattr $C$DW$212, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$212

	.sect	".text"
	.clink
	.global	_GetPLCAlarm

$C$DW$216	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$216, DW_AT_name("GetPLCAlarm")
	.dwattr $C$DW$216, DW_AT_low_pc(_GetPLCAlarm)
	.dwattr $C$DW$216, DW_AT_high_pc(0x00)
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_GetPLCAlarm")
	.dwattr $C$DW$216, DW_AT_external
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$216, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$216, DW_AT_TI_begin_line(0x4e8)
	.dwattr $C$DW$216, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$216, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1257,column 1,is_stmt,address _GetPLCAlarm,isa 0

	.dwfde $C$DW$CIE, _GetPLCAlarm
;----------------------------------------------------------------------
; 1256 | int GetPLCAlarm()       // 取 PLC 报警信号                        
; 1258 | int nRet;                                                              
; 1259 | long val;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetPLCAlarm                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetPLCAlarm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AL    assigned to _nRet
$C$DW$217	.dwtag  DW_TAG_variable
	.dwattr $C$DW$217, DW_AT_name("nRet")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_reg0]

$C$DW$218	.dwtag  DW_TAG_variable
	.dwattr $C$DW$218, DW_AT_name("val")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$218, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1260 | nRet = GetPLCStatus(&val);                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1260| 
        SUBB      XAR4,#2               ; [CPU_U] |1260| 
        MOVZ      AR4,AR4               ; [CPU_] |1260| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_GetPLCStatus")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_GetPLCStatus        ; [CPU_] |1260| 
        ; call occurs [#_GetPLCStatus] ; [] |1260| 
        CMPB      AL,#0                 ; [CPU_] |1260| 
        B         $C$L40,NEQ            ; [CPU_] |1260| 
        ; branchcc occurs ; [] |1260| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1261,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 1261 | if(nRet != SUCCEED) return nRet;                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1262 | nRet = GetPLCAlarm_FromVal(val); // 从 PLC 返回 值 取 警报值   
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] |1262| 
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_GetPLCAlarm_FromVal")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_GetPLCAlarm_FromVal ; [CPU_] |1262| 
        ; call occurs [#_GetPLCAlarm_FromVal] ; [] |1262| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1263 | return nRet;                                                           
;----------------------------------------------------------------------
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1264,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$216, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$216, DW_AT_TI_end_line(0x4f0)
	.dwattr $C$DW$216, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$216

	.sect	".text"
	.clink
	.global	_preTransMaterial

$C$DW$222	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$222, DW_AT_name("preTransMaterial")
	.dwattr $C$DW$222, DW_AT_low_pc(_preTransMaterial)
	.dwattr $C$DW$222, DW_AT_high_pc(0x00)
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_preTransMaterial")
	.dwattr $C$DW$222, DW_AT_external
	.dwattr $C$DW$222, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$222, DW_AT_TI_begin_line(0x4f3)
	.dwattr $C$DW$222, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$222, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1268,column 1,is_stmt,address _preTransMaterial,isa 0

	.dwfde $C$DW$CIE, _preTransMaterial
;----------------------------------------------------------------------
; 1267 | void preTransMaterial() // PK2 送料 预处理                        
; 1269 | int nRet;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _preTransMaterial             FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_preTransMaterial:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("nRet")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1270 | OnOffVibration(DRTBLADE,PENOFF,&nRet);                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1270| 
        MOVB      AL,#12                ; [CPU_] |1270| 
        MOVB      AH,#0                 ; [CPU_] |1270| 
        SUBB      XAR4,#1               ; [CPU_U] |1270| 
        MOVZ      AR4,AR4               ; [CPU_] |1270| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_OnOffVibration")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_OnOffVibration      ; [CPU_] |1270| 
        ; call occurs [#_OnOffVibration] ; [] |1270| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1271,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1271 | OnOffVibration(EOTBLADE,PENOFF,&nRet);                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1271| 
        MOVB      AL,#3                 ; [CPU_] |1271| 
        MOVB      AH,#0                 ; [CPU_] |1271| 
        SUBB      XAR4,#1               ; [CPU_U] |1271| 
        MOVZ      AR4,AR4               ; [CPU_] |1271| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_OnOffVibration")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_OnOffVibration      ; [CPU_] |1271| 
        ; call occurs [#_OnOffVibration] ; [] |1271| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1272,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1272 | OnOffVibration(POTBLADE,PENOFF,&nRet);                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1272| 
        MOVB      AL,#8                 ; [CPU_] |1272| 
        MOVB      AH,#0                 ; [CPU_] |1272| 
        SUBB      XAR4,#1               ; [CPU_U] |1272| 
        MOVZ      AR4,AR4               ; [CPU_] |1272| 
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_OnOffVibration")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_OnOffVibration      ; [CPU_] |1272| 
        ; call occurs [#_OnOffVibration] ; [] |1272| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1273,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1273 | OnOffVibration(MILLING,PENOFF,&nRet);                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1273| 
        MOVB      AL,#15                ; [CPU_] |1273| 
        MOVB      AH,#0                 ; [CPU_] |1273| 
        SUBB      XAR4,#1               ; [CPU_U] |1273| 
        MOVZ      AR4,AR4               ; [CPU_] |1273| 
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_name("_OnOffVibration")
	.dwattr $C$DW$227, DW_AT_TI_call

        LCR       #_OnOffVibration      ; [CPU_] |1273| 
        ; call occurs [#_OnOffVibration] ; [] |1273| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1274 | ShowDspMessage("Feeding ");                                            
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |1274| 
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_ShowDspMessage")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_ShowDspMessage      ; [CPU_] |1274| 
        ; call occurs [#_ShowDspMessage] ; [] |1274| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1275 | SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIAL,0,0);     //通知主机
;     | TRANSMATERIAL                                                          
; 1276 | //DELAY_US(10000);      //10ms                                         
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1275| 
        MOVB      AH,#65                ; [CPU_] |1275| 
        MOVB      XAR5,#0               ; [CPU_] |1275| 
        MOVB      XAR4,#0               ; [CPU_] |1275| 
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_SendDatasToSCIA_2   ; [CPU_] |1275| 
        ; call occurs [#_SendDatasToSCIA_2] ; [] |1275| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1277,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$222, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$222, DW_AT_TI_end_line(0x4fd)
	.dwattr $C$DW$222, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$222

	.sect	".text"
	.clink
	.global	_GetPLCIOStatus

$C$DW$231	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$231, DW_AT_name("GetPLCIOStatus")
	.dwattr $C$DW$231, DW_AT_low_pc(_GetPLCIOStatus)
	.dwattr $C$DW$231, DW_AT_high_pc(0x00)
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_GetPLCIOStatus")
	.dwattr $C$DW$231, DW_AT_external
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$231, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$231, DW_AT_TI_begin_line(0x4ff)
	.dwattr $C$DW$231, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$231, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1280,column 1,is_stmt,address _GetPLCIOStatus,isa 0

	.dwfde $C$DW$CIE, _GetPLCIOStatus
$C$DW$232	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$232, DW_AT_name("val")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$232, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1279 | int GetPLCIOStatus(long val)                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetPLCIOStatus               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetPLCIOStatus:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1281,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1281 | int pstatus = (val & 0xFF00)>>8;                                       
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        SFR       ACC,8                 ; [CPU_] |1281| 
        ANDB      AL,#0xff              ; [CPU_] |1281| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1282,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1282 | return pstatus;                                                        
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1283,column 1,is_stmt,isa 0
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$231, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$231, DW_AT_TI_end_line(0x503)
	.dwattr $C$DW$231, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$231

	.sect	".text"
	.clink
	.global	_GetLBJ_Finish

$C$DW$234	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$234, DW_AT_name("GetLBJ_Finish")
	.dwattr $C$DW$234, DW_AT_low_pc(_GetLBJ_Finish)
	.dwattr $C$DW$234, DW_AT_high_pc(0x00)
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_GetLBJ_Finish")
	.dwattr $C$DW$234, DW_AT_external
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$234, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$234, DW_AT_TI_begin_line(0x505)
	.dwattr $C$DW$234, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$234, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1286,column 1,is_stmt,address _GetLBJ_Finish,isa 0

	.dwfde $C$DW$CIE, _GetLBJ_Finish
$C$DW$235	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$235, DW_AT_name("bFinish")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_bFinish")
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$235, DW_AT_location[DW_OP_reg12]

$C$DW$236	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$236, DW_AT_name("bAlarm")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_bAlarm")
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$236, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 1285 | int GetLBJ_Finish( int *bFinish,int *bAlarm)  // PLC 报警 则 bAlarm
;     | 返回 报警值                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetLBJ_Finish                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  4 SOE     *
;***************************************************************

_GetLBJ_Finish:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR2   assigned to _bFinish
$C$DW$237	.dwtag  DW_TAG_variable
	.dwattr $C$DW$237, DW_AT_name("bFinish")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_bFinish")
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$237, DW_AT_location[DW_OP_reg8]

;* AR1   assigned to _bAlarm
$C$DW$238	.dwtag  DW_TAG_variable
	.dwattr $C$DW$238, DW_AT_name("bAlarm")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_bAlarm")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg6]

$C$DW$239	.dwtag  DW_TAG_variable
	.dwattr $C$DW$239, DW_AT_name("val")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_breg20 -2]

;* AR6   assigned to _nRet
$C$DW$240	.dwtag  DW_TAG_variable
	.dwattr $C$DW$240, DW_AT_name("nRet")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$240, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 1287 | long val;                                                              
; 1288 | int statusx;                                                           
; 1289 | int nRet;                                                              
; 1290 | // bit0: 就绪                                                        
; 1291 | // bit1: 送料完成                                                  
; 1292 | // bit2: 平台复位完成信号                                      
; 1293 | // bit3: 平台气缸抬起完成信号                                
; 1294 | // bit4: 平台暂停状态                                            
;----------------------------------------------------------------------
        MOVL      XAR1,XAR5             ; [CPU_] |1286| 
        MOVL      XAR2,XAR4             ; [CPU_] |1286| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1295,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1295 | *bAlarm = SUCCEED;                                                     
;----------------------------------------------------------------------
        MOV       *+XAR1[0],#0          ; [CPU_] |1295| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1296,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1296 | nRet = GetPLCStatus(&val);                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1296| 
        SUBB      XAR4,#2               ; [CPU_U] |1296| 
        MOVZ      AR4,AR4               ; [CPU_] |1296| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_GetPLCStatus")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_GetPLCStatus        ; [CPU_] |1296| 
        ; call occurs [#_GetPLCStatus] ; [] |1296| 
        CMPB      AL,#0                 ; [CPU_] |1296| 
        B         $C$L41,NEQ            ; [CPU_] |1296| 
        ; branchcc occurs ; [] |1296| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1297,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 1297 | if(nRet != SUCCEED) return nRet;                                       
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1298,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1298 | nRet = GetPLCAlarm_FromVal(val); // 从 PLC 返回 值 取 警报值   
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] |1298| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("_GetPLCAlarm_FromVal")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #_GetPLCAlarm_FromVal ; [CPU_] |1298| 
        ; call occurs [#_GetPLCAlarm_FromVal] ; [] |1298| 
        MOVZ      AR6,AL                ; [CPU_] |1298| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1299,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1299 | *bAlarm = nRet;                                                        
;----------------------------------------------------------------------
        MOV       *+XAR1[0],AR6         ; [CPU_] |1299| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1300 | if(nRet != SUCCEED) return nRet;                                       
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1300| 
        B         $C$L41,NEQ            ; [CPU_] |1300| 
        ; branchcc occurs ; [] |1300| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1300,column 22,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1301,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1301 | statusx = GetPLCIOStatus(val);  // 从 val 中取 状态 值           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] |1301| 
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("_GetPLCIOStatus")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #_GetPLCIOStatus      ; [CPU_] |1301| 
        ; call occurs [#_GetPLCIOStatus] ; [] |1301| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1302,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1302 | *bFinish = (statusx & 0x02); // 送料 完成                          
;----------------------------------------------------------------------
        ANDB      AL,#2                 ; [CPU_] |1302| 
        MOV       *+XAR2[0],AL          ; [CPU_] |1302| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1303,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1303 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1304,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$234, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$234, DW_AT_TI_end_line(0x518)
	.dwattr $C$DW$234, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$234

	.sect	".text"
	.clink
	.global	_LBJ_TransMaterial

$C$DW$245	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$245, DW_AT_name("LBJ_TransMaterial")
	.dwattr $C$DW$245, DW_AT_low_pc(_LBJ_TransMaterial)
	.dwattr $C$DW$245, DW_AT_high_pc(0x00)
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_LBJ_TransMaterial")
	.dwattr $C$DW$245, DW_AT_external
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$245, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$245, DW_AT_TI_begin_line(0x51f)
	.dwattr $C$DW$245, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$245, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1312,column 1,is_stmt,address _LBJ_TransMaterial,isa 0

	.dwfde $C$DW$CIE, _LBJ_TransMaterial
$C$DW$246	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$246, DW_AT_name("AbsXpps")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_AbsXpps")
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$246, DW_AT_location[DW_OP_reg0]

$C$DW$247	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$247, DW_AT_name("distancepps")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_distancepps")
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$247, DW_AT_location[DW_OP_breg20 -20]

$C$DW$248	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$248, DW_AT_name("Maxvel")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_Maxvel")
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$248, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$249	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$249, DW_AT_name("tms")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$249, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$250	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$250, DW_AT_name("bPN")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_bPN")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_reg12]

$C$DW$251	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$251, DW_AT_name("PnWaitTime")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_PnWaitTime")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_regx 0x33]

;----------------------------------------------------------------------
; 1311 | int LBJ_TransMaterial(I32 AbsXpps, I32 distancepps,F32 Maxvel,F32 tms,i
;     | nt bPN,F32 PnWaitTime) // 接布 机   送料                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LBJ_TransMaterial            FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  2 Auto, 12 SOE     *
;***************************************************************

_LBJ_TransMaterial:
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
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -18
;* AR2   assigned to _distancepps
$C$DW$252	.dwtag  DW_TAG_variable
	.dwattr $C$DW$252, DW_AT_name("distancepps")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_distancepps")
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$252, DW_AT_location[DW_OP_reg8]

;* R5HL  assigned to _Maxvel
$C$DW$253	.dwtag  DW_TAG_variable
	.dwattr $C$DW$253, DW_AT_name("Maxvel")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_Maxvel")
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$253, DW_AT_location[DW_OP_regx 0x3f]

;* R4HL  assigned to _tms
$C$DW$254	.dwtag  DW_TAG_variable
	.dwattr $C$DW$254, DW_AT_name("tms")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$254, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$255	.dwtag  DW_TAG_variable
	.dwattr $C$DW$255, DW_AT_name("retIO")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_retIO")
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$255, DW_AT_location[DW_OP_breg20 -3]

;* AR1   assigned to _nRet
$C$DW$256	.dwtag  DW_TAG_variable
	.dwattr $C$DW$256, DW_AT_name("nRet")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$256, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _bPause
$C$DW$257	.dwtag  DW_TAG_variable
	.dwattr $C$DW$257, DW_AT_name("bPause")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_bPause")
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$257, DW_AT_location[DW_OP_reg10]

;* R6HL  assigned to _distance
$C$DW$258	.dwtag  DW_TAG_variable
	.dwattr $C$DW$258, DW_AT_name("distance")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_distance")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_regx 0x43]

;* AR1   assigned to _Len_mm
$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("Len_mm")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_Len_mm")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_reg6]

$C$DW$260	.dwtag  DW_TAG_variable
	.dwattr $C$DW$260, DW_AT_name("balarm")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_balarm")
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$260, DW_AT_location[DW_OP_breg20 -4]

;* AR2   assigned to _cnt
$C$DW$261	.dwtag  DW_TAG_variable
	.dwattr $C$DW$261, DW_AT_name("cnt")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$261, DW_AT_location[DW_OP_reg8]

;* AR6   assigned to _nTranslateAddlen
$C$DW$262	.dwtag  DW_TAG_variable
	.dwattr $C$DW$262, DW_AT_name("nTranslateAddlen")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_nTranslateAddlen")
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$262, DW_AT_location[DW_OP_reg16]

;* R2HL  assigned to _compps
$C$DW$263	.dwtag  DW_TAG_variable
	.dwattr $C$DW$263, DW_AT_name("compps")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_compps")
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$263, DW_AT_location[DW_OP_regx 0x33]

;----------------------------------------------------------------------
; 1314 | int retIO ;                                                            
; 1315 | int nRet,bPause;                                                       
; 1316 | F32 distance;                                                          
; 1317 | U16 Len_mm,Vel_mms;                                                    
; 1318 | int balarm,cnt;                                                        
; 1321 | //-----------送料预处理----------------                           
;----------------------------------------------------------------------
        MOV32     R4H,R1H               ; [CPU_] |1312| 
        MOV32     R5H,R0H               ; [CPU_] |1312| 
        MOVL      XAR2,*-SP[20]         ; [CPU_] |1312| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1322,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1322 | preTransMaterial(); // 送料预处理                                 
;----------------------------------------------------------------------
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("_preTransMaterial")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #_preTransMaterial    ; [CPU_] |1322| 
        ; call occurs [#_preTransMaterial] ; [] |1322| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1323,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1323 | if(distancepps == 0L) return SUCCEED;                                  
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] 
        B         $C$L42,NEQ            ; [CPU_] |1323| 
        ; branchcc occurs ; [] |1323| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1323,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 1325 | //--------送料台检测 ------------------                           
; 1326 | STATESchkloop:                                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1323| 
        B         $C$L66,UNC            ; [CPU_] |1323| 
        ; branch occurs ; [] |1323| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1327,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1327 | nRet = GetPLCAlarm();  // PLC 未就绪 ， 急停， PLC 电机出错 
; 1328 | if(nRet != SUCCEED)     {                                              
; 1329 |         if(nRet == WAITPLCRDY) {// 等待                              
; 1330 |                 nRet = WaitToPuseAndCancelKey(WAITPLCRDY,0);     // 送
;     | 料 等待 报警  , 闪 红灯                                        
; 1331 |                 if(nRet != CANCEL) goto STATESchkloop;                 
; 1333 |         return nRet;    // 送料出错                                
; 1335 | //------ 为送料准备 --------------                                
;----------------------------------------------------------------------
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_name("_GetPLCAlarm")
	.dwattr $C$DW$265, DW_AT_TI_call

        LCR       #_GetPLCAlarm         ; [CPU_] |1327| 
        ; call occurs [#_GetPLCAlarm] ; [] |1327| 
        CMPB      AL,#0                 ; [CPU_] |1327| 
        B         $C$L64,NEQ            ; [CPU_] |1327| 
        ; branchcc occurs ; [] |1327| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1336 | DspIOBlock.X017= 0;     //抬气缸 压 料                            
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+12    ; [CPU_U] 
        MOV       @_DspIOBlock+12,#0    ; [CPU_] |1336| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1337,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1337 | DspIOBlock.X007= 1;     // -开 反 吹 -- 反 吹 --                  
;----------------------------------------------------------------------
        MOVB      @_DspIOBlock+2,#1,UNC ; [CPU_] |1337| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1338,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1338 | if(distancepps > 0L) DspIOBlock.X021= 0;        // 正方向 , 走料�
;     | �助电                                                                
;----------------------------------------------------------------------
        MOVL      ACC,XAR2              ; [CPU_] 
        B         $C$L43,GT             ; [CPU_] |1338| 
        ; branchcc occurs ; [] |1338| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1339,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1339 | else                             DspIOBlock.X021= 1;    // 反方向   
;----------------------------------------------------------------------
        MOVB      @_DspIOBlock+16,#1,UNC ; [CPU_] |1339| 
        B         $C$L44,UNC            ; [CPU_] |1339| 
        ; branch occurs ; [] |1339| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1338,column 23,is_stmt,isa 0
        MOV       @_DspIOBlock+16,#0    ; [CPU_] |1338| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1340 | WriteDspIO();                                                          
;----------------------------------------------------------------------
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |1340| 
        ; call occurs [#_WriteDspIO] ; [] |1340| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1341 | DELAY_US(50000);        //50ms                                         
; 1343 | //-------------开 气 泵  ------------------------                   
; 1344 | //PumpControl(TRUE);    //                                             
; 1346 | //------------ 送 料长 度 与速度 ----------                     
;----------------------------------------------------------------------
        MOVL      XAR4,#50000           ; [CPU_U] |1341| 
        MOVL      ACC,XAR4              ; [CPU_] |1341| 
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$267, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |1341| 
        ; call occurs [#_DELAY_US] ; [] |1341| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1347,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1347 | distance = distancepps;                                                
; 1348 | //---加 nTranslateAddlen // units: 0.05mm----                         
; 1350 |         int     nTranslateAddlen;                                      
; 1351 |         U16 *xPara = &m_Para.ExpandPara[68];  // 送料补偿  , 送料
;     | 补偿                                                                 
; 1352 |         float compps;                                                  
;----------------------------------------------------------------------
        MOV32     R0H,XAR2              ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R6H,R0H               ; [CPU_] |1347| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1353,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1353 | nTranslateAddlen = CombinDataInt(xPara); //ExpandPara[68] 自定义 的
;     |  绝对值 负数格式                                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1353| 
        ADDB      XAR4,#68              ; [CPU_] |1353| 
$C$DW$268	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$268, DW_AT_low_pc(0x00)
	.dwattr $C$DW$268, DW_AT_name("_CombinDataInt")
	.dwattr $C$DW$268, DW_AT_TI_call

        LCR       #_CombinDataInt       ; [CPU_] |1353| 
        ; call occurs [#_CombinDataInt] ; [] |1353| 
        MOVZ      AR6,AL                ; [CPU_] |1353| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1354,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1354 | if(abs(nTranslateAddlen) > 1000)        // 1cm , 限最大范围 1cm   
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |1354| 
        ABS       ACC                   ; [CPU_] |1354| 
        CMP       AL,#1000              ; [CPU_] |1354| 
        B         $C$L46,LEQ            ; [CPU_] |1354| 
        ; branchcc occurs ; [] |1354| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1356,column 29,is_stmt,isa 0
;----------------------------------------------------------------------
; 1356 | if(nTranslateAddlen > 0) nTranslateAddlen = 1000; // 1cm               
; 1357 | else                                     nTranslateAddlen = -1000;     
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        B         $C$L45,LEQ            ; [CPU_] |1356| 
        ; branchcc occurs ; [] |1356| 
        MOVL      XAR6,#1000            ; [CPU_] |1356| 
        B         $C$L46,UNC            ; [CPU_] |1356| 
        ; branch occurs ; [] |1356| 
$C$L45:    
        MOVL      XAR6,#-1000           ; [CPU_] |1356| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1359,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1359 | compps = (float)nTranslateAddlen * 0.01;        // 化为 units:0.01mm
;     | -->1mm                                                                 
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |1359| 
        MOV32     R0H,ACC               ; [CPU_] |1359| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVIZ     R1H,#15395            ; [CPU_] |1359| 
        I32TOF32  R0H,R0H               ; [CPU_] |1359| 
        MOVXI     R1H,#55050            ; [CPU_] |1359| 
        MPYF32    R2H,R1H,R0H           ; [CPU_] |1359| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1360,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1360 | compps = FtoINT(compps/Precision);                                     
;----------------------------------------------------------------------
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R1H,@_Precision       ; [CPU_] |1360| 
        MOV32     R0H,R2H               ; [CPU_] |1360| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1360| 
        ; call occurs [#FS$$DIV] ; [] |1360| 
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_name("_FtoINT")
	.dwattr $C$DW$270, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |1360| 
        ; call occurs [#_FtoINT] ; [] |1360| 
        MOV32     R2H,R0H               ; [CPU_] |1360| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1361,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1361 | if(distance > 0)        distance += compps;             // 正 向 送
;     | 料                                                                    
;----------------------------------------------------------------------
        CMPF32    R6H,#0                ; [CPU_] |1361| 
        MOVST0    ZF, NF                ; [CPU_] |1361| 
        B         $C$L47,GT             ; [CPU_] |1361| 
        ; branchcc occurs ; [] |1361| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1362,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1362 | else                            distance -= compps;                    
; 1364 | //------------设置 送料 长度 速度----------------------        
;----------------------------------------------------------------------
        SUBF32    R6H,R6H,R2H           ; [CPU_] |1362| 
        B         $C$L48,UNC            ; [CPU_] |1362| 
        ; branch occurs ; [] |1362| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1361,column 20,is_stmt,isa 0
        ADDF32    R6H,R6H,R2H           ; [CPU_] |1361| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1365,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1365 | Len_mm  = fabs(FtoINT(distance * Precision));   // unit: mm            
;----------------------------------------------------------------------
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R0H,@_Precision       ; [CPU_] |1365| 
        MPYF32    R0H,R0H,R6H           ; [CPU_] |1365| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_FtoINT")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |1365| 
        ; call occurs [#_FtoINT] ; [] |1365| 
        ABSF32    R0H,R0H               ; [CPU_] |1365| 
        F32TOUI16 R0H,R0H               ; [CPU_] |1365| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     XAR1,R0H              ; [CPU_] |1365| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1366 | Vel_mms = fabs(FtoINT(Maxvel * Precision));     //unit: mm/s           
;----------------------------------------------------------------------
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R0H,@_Precision       ; [CPU_] |1366| 
        MPYF32    R0H,R0H,R5H           ; [CPU_] |1366| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_FtoINT")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |1366| 
        ; call occurs [#_FtoINT] ; [] |1366| 
        ABSF32    R0H,R0H               ; [CPU_] |1366| 
        F32TOUI16 R0H,R0H               ; [CPU_] |1366| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R0H               ; [CPU_] |1366| 
        MOV       AH,AL                 ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1367,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1367 | nRet = WritePLCTransLen_Vel(Len_mm,Vel_mms);                           
; 1368 | if(nRet != SUCCEED)     goto FinishOut_loop;    // 同步未成功 则�
;     | ��错                                                                  
; 1371 | //------ 启动 送料 --------------                                  
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |1367| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_WritePLCTransLen_Vel")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_WritePLCTransLen_Vel ; [CPU_] |1367| 
        ; call occurs [#_WritePLCTransLen_Vel] ; [] |1367| 
        MOVZ      AR1,AL                ; [CPU_] |1367| 
        CMPB      AL,#0                 ; [CPU_] |1367| 
        B         $C$L59,NEQ            ; [CPU_] |1367| 
        ; branchcc occurs ; [] |1367| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1372,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 1372 | if(distance > 0)        nRet = SendPLCTransStart();             // 正
;     | 向  送料开始                                                      
; 1373 | else                            nRet = SendPLCRevTransStart();
;     |  // 反 向  送料开始                                              
;----------------------------------------------------------------------
        CMPF32    R6H,#0                ; [CPU_] |1372| 
        MOVST0    ZF, NF                ; [CPU_] |1372| 
        B         $C$L49,LEQ            ; [CPU_] |1372| 
        ; branchcc occurs ; [] |1372| 
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_SendPLCTransStart")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_SendPLCTransStart   ; [CPU_] |1372| 
        ; call occurs [#_SendPLCTransStart] ; [] |1372| 
        MOVZ      AR1,AL                ; [CPU_] |1372| 
        B         $C$L50,UNC            ; [CPU_] |1372| 
        ; branch occurs ; [] |1372| 
$C$L49:    
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_SendPLCRevTransStart")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_SendPLCRevTransStart ; [CPU_] |1372| 
        ; call occurs [#_SendPLCRevTransStart] ; [] |1372| 
        MOVZ      AR1,AL                ; [CPU_] |1372| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1374,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 1374 | if(nRet != SUCCEED)     goto FinishOut_loop;    // 同步未成功 则�
;     | ��错                                                                  
; 1376 | //------ 等 待 完成 ------------                                   
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1374| 
        B         $C$L59,NEQ            ; [CPU_] |1374| 
        ; branchcc occurs ; [] |1374| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1377,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1377 | retIO = 0;      // 防止 退出                                       
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |1377| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1378,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1378 | bPause = 0;                                                            
; 1379 | do{                                                                    
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |1378| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1380,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1380 | nRet = WaitToCancel_Pause(&retIO,200L); // 等待 stop,pause,cancle 键
;     |  200ms                                                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1380| 
        MOVB      ACC,#200              ; [CPU_] |1380| 
        SUBB      XAR4,#3               ; [CPU_U] |1380| 
        MOVZ      AR4,AR4               ; [CPU_] |1380| 
$C$DW$276	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$276, DW_AT_low_pc(0x00)
	.dwattr $C$DW$276, DW_AT_name("_WaitToCancel_Pause")
	.dwattr $C$DW$276, DW_AT_TI_call

        LCR       #_WaitToCancel_Pause  ; [CPU_] |1380| 
        ; call occurs [#_WaitToCancel_Pause] ; [] |1380| 
        MOVZ      AR1,AL                ; [CPU_] |1380| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1381,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1381 | switch(nRet)                                                           
; 1383 |         case TIMEOVERFLOW: // �                                   
; 1384 |                 break;                                                 
; 1385 |         case CANCEL:    // 取消                                      
; 1386 |                 SendPLCTransStop();     // 取消                      
; 1387 |                 goto FinishOut_loop; // 出口                         
; 1388 |         case PAUSE:                                                    
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |1381| 
        B         $C$L52,EQ             ; [CPU_] |1381| 
        ; branchcc occurs ; [] |1381| 
        CMPB      AL,#3                 ; [CPU_] |1381| 
        B         $C$L58,EQ             ; [CPU_] |1381| 
        ; branchcc occurs ; [] |1381| 
        B         $C$L54,UNC            ; [CPU_] |1381| 
        ; branch occurs ; [] |1381| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1389,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1389 | if(!bPause)     { SendPLCTransPause();  bPause = 1; }   // 暂停      
;----------------------------------------------------------------------
        MOV       AL,AR3                ; [CPU_] 
        B         $C$L53,NEQ            ; [CPU_] |1389| 
        ; branchcc occurs ; [] |1389| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1389,column 19,is_stmt,isa 0
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_SendPLCTransPause")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_SendPLCTransPause   ; [CPU_] |1389| 
        ; call occurs [#_SendPLCTransPause] ; [] |1389| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1389,column 40,is_stmt,isa 0
        MOVB      XAR3,#1               ; [CPU_] |1389| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1389,column 52,is_stmt,isa 0
        B         $C$L54,UNC            ; [CPU_] |1389| 
        ; branch occurs ; [] |1389| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1390,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1390 | else            { LBJ_Pause_start();    bPause = 0; } // 继续        
;----------------------------------------------------------------------
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_name("_LBJ_Pause_start")
	.dwattr $C$DW$278, DW_AT_TI_call

        LCR       #_LBJ_Pause_start     ; [CPU_] |1390| 
        ; call occurs [#_LBJ_Pause_start] ; [] |1390| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1390,column 32,is_stmt,isa 0
;----------------------------------------------------------------------
; 1391 | break;                                                                 
; 1392 | default:                                                               
; 1393 | break;                                                                 
;----------------------------------------------------------------------
        MOVB      XAR3,#0               ; [CPU_] |1390| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1395,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1395 | if(nRet == SUCCEED) break;      // 正常 退出                       
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L59,EQ             ; [CPU_] |1395| 
        ; branchcc occurs ; [] |1395| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1396,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1396 | nRet = GetLBJ_Finish(&retIO,&balarm);  // 读 送 料  完成 信号   
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1396| 
        MOVZ      AR5,SP                ; [CPU_] |1396| 
        SUBB      XAR4,#3               ; [CPU_U] |1396| 
        SUBB      XAR5,#4               ; [CPU_U] |1396| 
        MOVZ      AR4,AR4               ; [CPU_] |1396| 
        MOVZ      AR5,AR5               ; [CPU_] |1396| 
$C$DW$279	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$279, DW_AT_low_pc(0x00)
	.dwattr $C$DW$279, DW_AT_name("_GetLBJ_Finish")
	.dwattr $C$DW$279, DW_AT_TI_call

        LCR       #_GetLBJ_Finish       ; [CPU_] |1396| 
        ; call occurs [#_GetLBJ_Finish] ; [] |1396| 
        MOVZ      AR1,AL                ; [CPU_] |1396| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1397,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1397 | if(balarm != SUCCEED) { nRet = balarm; break; } // 报警 退出       
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1397| 
        B         $C$L57,NEQ            ; [CPU_] |1397| 
        ; branchcc occurs ; [] |1397| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1398,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1398 | if(nRet != SUCCEED) cnt++;                                             
; 1399 | else                            cnt = 0;                               
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L55,EQ             ; [CPU_] |1398| 
        ; branchcc occurs ; [] |1398| 
        ADDB      XAR2,#1               ; [CPU_] |1398| 
        B         $C$L56,UNC            ; [CPU_] |1398| 
        ; branch occurs ; [] |1398| 
$C$L55:    
        MOVB      XAR2,#0               ; [CPU_] |1398| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1400,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 1400 | if(cnt >= 10)   break;  // 连续 10 次 （2s) 读 PLC 出错 则退�
;     | �                                                                      
; 1401 | }while(1);                                                             
; 1402 | //------ 完成 后, 关反吹 及 等待 收尾 工作 ---------      
; 1403 | FinishOut_loop:                                                        
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMPB      AL,#10                ; [CPU_] |1400| 
        B         $C$L51,LT             ; [CPU_] |1400| 
        ; branchcc occurs ; [] |1400| 
        B         $C$L59,UNC            ; [CPU_] |1400| 
        ; branch occurs ; [] |1400| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1397,column 27,is_stmt,isa 0
        MOVZ      AR1,*-SP[4]           ; [CPU_] |1397| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1397,column 42,is_stmt,isa 0
        B         $C$L59,UNC            ; [CPU_] |1397| 
        ; branch occurs ; [] |1397| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1386,column 5,is_stmt,isa 0
$C$DW$280	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$280, DW_AT_low_pc(0x00)
	.dwattr $C$DW$280, DW_AT_name("_SendPLCTransStop")
	.dwattr $C$DW$280, DW_AT_TI_call

        LCR       #_SendPLCTransStop    ; [CPU_] |1386| 
        ; call occurs [#_SendPLCTransStop] ; [] |1386| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1404,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1404 | DspIOBlock.X007 = 0; // 禁 止 反 吹  , 变为 吸气               
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+2     ; [CPU_U] 
        MOV       @_DspIOBlock+2,#0     ; [CPU_] |1404| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1405,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1405 | WriteDspIO();                                                          
;----------------------------------------------------------------------
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |1405| 
        ; call occurs [#_WriteDspIO] ; [] |1405| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1406,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 1406 | if(tms < 100.0) tms = 100.0;    //只少 100ms                         
;----------------------------------------------------------------------
        MAXF32    R4H,#17096            ; [CPU_] |1406| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1407 | DELAY_US((long)(1000.0*tms));   //(3000000); //3S                      
; 1409 | //----显示返回值---------------------                             
;----------------------------------------------------------------------
        MPYF32    R0H,R4H,#17530        ; [CPU_] |1407| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |1407| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R0H               ; [CPU_] |1407| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |1407| 
        ; call occurs [#_DELAY_US] ; [] |1407| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1410 | if(nRet == SUCCEED)                                                    
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L60,NEQ            ; [CPU_] |1410| 
        ; branchcc occurs ; [] |1410| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1411,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1411 | SendDatasToSCIA_2(SHOW_CONTENT1,TRANSMATERIALFINISH,0,0); // 通知主�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1411| 
        MOVB      XAR5,#0               ; [CPU_] |1411| 
        MOVB      XAR4,#0               ; [CPU_] |1411| 
        MOVB      AH,#66                ; [CPU_] |1411| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_SendDatasToSCIA_2")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_SendDatasToSCIA_2   ; [CPU_] |1411| 
        ; call occurs [#_SendDatasToSCIA_2] ; [] |1411| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1412,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1412 | if(nRet == SUCCEED)                                                    
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L62,NEQ            ; [CPU_] |1412| 
        ; branchcc occurs ; [] |1412| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1414,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1414 | if(dspstatus == DSPCUTTING)     ShowDspMessage("Cutting" );            
;----------------------------------------------------------------------
        MOVW      DP,#_dspstatus        ; [CPU_U] 
        MOV       AL,@_dspstatus        ; [CPU_] |1414| 
        CMPB      AL,#25                ; [CPU_] |1414| 
        B         $C$L61,EQ             ; [CPU_] |1414| 
        ; branchcc occurs ; [] |1414| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1415,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1415 | else                                            ShowDspMessage("Feeding
;     |  finished" );                                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |1415| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_ShowDspMessage")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_ShowDspMessage      ; [CPU_] |1415| 
        ; call occurs [#_ShowDspMessage] ; [] |1415| 
        B         $C$L63,UNC            ; [CPU_] |1415| 
        ; branch occurs ; [] |1415| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1414,column 31,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |1414| 
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_name("_ShowDspMessage")
	.dwattr $C$DW$285, DW_AT_TI_call

        LCR       #_ShowDspMessage      ; [CPU_] |1414| 
        ; call occurs [#_ShowDspMessage] ; [] |1414| 
        B         $C$L63,UNC            ; [CPU_] |1414| 
        ; branch occurs ; [] |1414| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1417,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1417 | else                                                    ShowDspMessage(
;     | "Feeding cancel" );                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |1417| 
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_name("_ShowDspMessage")
	.dwattr $C$DW$286, DW_AT_TI_call

        LCR       #_ShowDspMessage      ; [CPU_] |1417| 
        ; call occurs [#_ShowDspMessage] ; [] |1417| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1419,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1419 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L66,UNC            ; [CPU_] |1419| 
        ; branch occurs ; [] |1419| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1329,column 3,is_stmt,isa 0
        CMPB      AL,#201               ; [CPU_] |1329| 
        B         $C$L65,NEQ            ; [CPU_] |1329| 
        ; branchcc occurs ; [] |1329| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1330,column 4,is_stmt,isa 0
        MOVB      AL,#201               ; [CPU_] |1330| 
        MOVB      XAR4,#0               ; [CPU_] |1330| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("_WaitToPuseAndCancelKey")
	.dwattr $C$DW$287, DW_AT_TI_call

        LCR       #_WaitToPuseAndCancelKey ; [CPU_] |1330| 
        ; call occurs [#_WaitToPuseAndCancelKey] ; [] |1330| 
        CMPB      AL,#3                 ; [CPU_] |1330| 
        B         $C$L42,NEQ            ; [CPU_] |1330| 
        ; branchcc occurs ; [] |1330| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1333,column 3,is_stmt,isa 0
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1420,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -14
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
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$245, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$245, DW_AT_TI_end_line(0x58c)
	.dwattr $C$DW$245, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$245

	.sect	".text"
	.clink
	.global	_GetParkPos_01mm

$C$DW$289	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$289, DW_AT_name("GetParkPos_01mm")
	.dwattr $C$DW$289, DW_AT_low_pc(_GetParkPos_01mm)
	.dwattr $C$DW$289, DW_AT_high_pc(0x00)
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_GetParkPos_01mm")
	.dwattr $C$DW$289, DW_AT_external
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$289, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$289, DW_AT_TI_begin_line(0x5bc)
	.dwattr $C$DW$289, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$289, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1469,column 1,is_stmt,address _GetParkPos_01mm,isa 0

	.dwfde $C$DW$CIE, _GetParkPos_01mm
;----------------------------------------------------------------------
; 1468 | F32 GetParkPos_01mm()   // 取停靠点位置 , 未设置时则设置 8
;     | 00mm                                                                   
; 1470 | float x;                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetParkPos_01mm              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetParkPos_01mm:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* R0HL  assigned to _x
$C$DW$290	.dwtag  DW_TAG_variable
	.dwattr $C$DW$290, DW_AT_name("x")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$290, DW_AT_location[DW_OP_regx 0x2b]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1471,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1471 | x = CombinDataInt(&m_Para.ExpandPara[209]); // unit:0.1mm              
; 1472 | x *= 10;        // 0.1mm-->0.01mm;                                     
;----------------------------------------------------------------------
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1471| 
        MOVL      ACC,XAR4              ; [CPU_] |1471| 
        ADDB      ACC,#209              ; [CPU_] |1471| 
        MOVL      XAR4,ACC              ; [CPU_] |1471| 
$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("_CombinDataInt")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #_CombinDataInt       ; [CPU_] |1471| 
        ; call occurs [#_CombinDataInt] ; [] |1471| 
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,AL                ; [CPU_] |1471| 
        MOV32     R0H,ACC               ; [CPU_] |1471| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        I32TOF32  R0H,R0H               ; [CPU_] |1471| 
        NOP       ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1473,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1473 | return x;                                                              
;----------------------------------------------------------------------
        MPYF32    R0H,R0H,#16672        ; [CPU_] |1473| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1474,column 1,is_stmt,isa 0
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$289, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$289, DW_AT_TI_end_line(0x5c2)
	.dwattr $C$DW$289, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$289

	.sect	".text"
	.clink
	.global	_NegPressureAlarm_WiatOnce

$C$DW$293	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$293, DW_AT_name("NegPressureAlarm_WiatOnce")
	.dwattr $C$DW$293, DW_AT_low_pc(_NegPressureAlarm_WiatOnce)
	.dwattr $C$DW$293, DW_AT_high_pc(0x00)
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_NegPressureAlarm_WiatOnce")
	.dwattr $C$DW$293, DW_AT_external
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$293, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$293, DW_AT_TI_begin_line(0x69a)
	.dwattr $C$DW$293, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$293, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1691,column 1,is_stmt,address _NegPressureAlarm_WiatOnce,isa 0

	.dwfde $C$DW$CIE, _NegPressureAlarm_WiatOnce
;----------------------------------------------------------------------
; 1690 | int NegPressureAlarm_WiatOnce(void)     //  负 压 太 高, 则 报 �
;     | � 并 等 取 消 或 暂 停 键,  循 环 一次                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _NegPressureAlarm_WiatOnce    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_NegPressureAlarm_WiatOnce:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1692,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1692 | if(!IsReachVacPress(m_Para.ExpandPara[71],1) && !IsReachVacPress(80,1))
;     |          // 未 下 降 到 保 持  空 压 10;                       
; 1694 |         ShowErrorMessage(PRESSURETOOHIGH);      //保 存 负 压 太 �
;     | �� 状 态 ,显 示 出 错 信 息   to LCD                           
; 1695 |         WaitToPuseAndCancelKey(PRESSURETOOHIGH,0);      // 保 存 负
;     | 压 太 大 状 态 ,等 待 暂 停 键 可 取 消 键               
; 1696 |         return    1;    // 气 压 太 高                             
;----------------------------------------------------------------------
        MOVB      XAR0,#71              ; [CPU_] |1692| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1692| 
        MOVB      AH,#1                 ; [CPU_] |1692| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1692| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_IsReachVacPress")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_IsReachVacPress     ; [CPU_] |1692| 
        ; call occurs [#_IsReachVacPress] ; [] |1692| 
        CMPB      AL,#0                 ; [CPU_] |1692| 
        B         $C$L67,NEQ            ; [CPU_] |1692| 
        ; branchcc occurs ; [] |1692| 
        MOVB      AL,#80                ; [CPU_] |1692| 
        MOVB      AH,#1                 ; [CPU_] |1692| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_IsReachVacPress")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_IsReachVacPress     ; [CPU_] |1692| 
        ; call occurs [#_IsReachVacPress] ; [] |1692| 
        CMPB      AL,#0                 ; [CPU_] |1692| 
        B         $C$L68,EQ             ; [CPU_] |1692| 
        ; branchcc occurs ; [] |1692| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1698,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1698 | else    return 0;  // 负 气 压 正 常                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1698| 
        B         $C$L69,UNC            ; [CPU_] |1698| 
        ; branch occurs ; [] |1698| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1694,column 3,is_stmt,isa 0
        MOVB      AL,#145               ; [CPU_] |1694| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_ShowErrorMessage")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_ShowErrorMessage    ; [CPU_] |1694| 
        ; call occurs [#_ShowErrorMessage] ; [] |1694| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1695,column 3,is_stmt,isa 0
        MOVB      AL,#145               ; [CPU_] |1695| 
        MOVB      XAR4,#0               ; [CPU_] |1695| 
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("_WaitToPuseAndCancelKey")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #_WaitToPuseAndCancelKey ; [CPU_] |1695| 
        ; call occurs [#_WaitToPuseAndCancelKey] ; [] |1695| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1696,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |1696| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1699,column 1,is_stmt,isa 0
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$293, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$293, DW_AT_TI_end_line(0x6a3)
	.dwattr $C$DW$293, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$293

	.sect	".text"
	.clink
	.global	_NegPressureAlarm_WiatDown

$C$DW$299	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$299, DW_AT_name("NegPressureAlarm_WiatDown")
	.dwattr $C$DW$299, DW_AT_low_pc(_NegPressureAlarm_WiatDown)
	.dwattr $C$DW$299, DW_AT_high_pc(0x00)
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_NegPressureAlarm_WiatDown")
	.dwattr $C$DW$299, DW_AT_external
	.dwattr $C$DW$299, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$299, DW_AT_TI_begin_line(0x6a5)
	.dwattr $C$DW$299, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$299, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1702,column 1,is_stmt,address _NegPressureAlarm_WiatDown,isa 0

	.dwfde $C$DW$CIE, _NegPressureAlarm_WiatDown
;----------------------------------------------------------------------
; 1701 | void NegPressureAlarm_WiatDown(void)    // 负 压 太 高, 则 报 �
;     |  并 等 取 消 或 暂 停 键, 死 循 环                       
; 1703 | int nRet = 1;                                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _NegPressureAlarm_WiatDown    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_NegPressureAlarm_WiatDown:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _nRet
$C$DW$300	.dwtag  DW_TAG_variable
	.dwattr $C$DW$300, DW_AT_name("nRet")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$300, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1704,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1704 | while(nRet)     // 死 循 环                                         
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1704| 
        B         $C$L71,EQ             ; [CPU_] |1704| 
        ; branchcc occurs ; [] |1704| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1706,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1706 | nRet = NegPressureAlarm_WiatOnce();     //  负 压 太 高, 则 报 �
;     | � 并 等 取 消 或 暂 停 键,  循 环 一次                  
;----------------------------------------------------------------------
$C$DW$301	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$301, DW_AT_low_pc(0x00)
	.dwattr $C$DW$301, DW_AT_name("_NegPressureAlarm_WiatOnce")
	.dwattr $C$DW$301, DW_AT_TI_call

        LCR       #_NegPressureAlarm_WiatOnce ; [CPU_] |1706| 
        ; call occurs [#_NegPressureAlarm_WiatOnce] ; [] |1706| 
        MOVZ      AR1,AL                ; [CPU_] |1706| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1707,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1707 | DELAY_US(10000);        // 10ms                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#10000           ; [CPU_U] |1707| 
        MOVL      ACC,XAR4              ; [CPU_] |1707| 
$C$DW$302	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$302, DW_AT_low_pc(0x00)
	.dwattr $C$DW$302, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$302, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |1707| 
        ; call occurs [#_DELAY_US] ; [] |1707| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1704,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L70,NEQ            ; [CPU_] |1704| 
        ; branchcc occurs ; [] |1704| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1709,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$299, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$299, DW_AT_TI_end_line(0x6ad)
	.dwattr $C$DW$299, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$299

	.sect	".text"
	.clink
	.global	_TransMaterial_Motor_A

$C$DW$304	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$304, DW_AT_name("TransMaterial_Motor_A")
	.dwattr $C$DW$304, DW_AT_low_pc(_TransMaterial_Motor_A)
	.dwattr $C$DW$304, DW_AT_high_pc(0x00)
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_TransMaterial_Motor_A")
	.dwattr $C$DW$304, DW_AT_external
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$304, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$304, DW_AT_TI_begin_line(0x6b3)
	.dwattr $C$DW$304, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$304, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1716,column 1,is_stmt,address _TransMaterial_Motor_A,isa 0

	.dwfde $C$DW$CIE, _TransMaterial_Motor_A
$C$DW$305	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$305, DW_AT_name("AbsX")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_AbsX")
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$305, DW_AT_location[DW_OP_reg0]

$C$DW$306	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$306, DW_AT_name("distance")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_distance")
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$306, DW_AT_location[DW_OP_breg20 -4]

$C$DW$307	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$307, DW_AT_name("Maxvel")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_Maxvel")
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$307, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$308	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$308, DW_AT_name("tms")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$308, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$309	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$309, DW_AT_name("nCmd")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_nCmd")
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1715 | bool TransMaterial_Motor_A(I32 AbsX, I32 distance,F32 Maxvel,F32 tms,in
;     | t nCmd)  // distance--》长度，unit:pps 窗 ,  电 机 主 动 送 �
;     | ��                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _TransMaterial_Motor_A        FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_TransMaterial_Motor_A:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1717,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1717 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1717| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 1718,column 1,is_stmt,isa 0
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$304, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$304, DW_AT_TI_end_line(0x6b6)
	.dwattr $C$DW$304, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$304

	.sect	".text"
	.clink
	.global	_TransMaterial_Motor

$C$DW$311	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$311, DW_AT_name("TransMaterial_Motor")
	.dwattr $C$DW$311, DW_AT_low_pc(_TransMaterial_Motor)
	.dwattr $C$DW$311, DW_AT_high_pc(0x00)
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_TransMaterial_Motor")
	.dwattr $C$DW$311, DW_AT_external
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$311, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$311, DW_AT_TI_begin_line(0x7e4)
	.dwattr $C$DW$311, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$311, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 2021,column 1,is_stmt,address _TransMaterial_Motor,isa 0

	.dwfde $C$DW$CIE, _TransMaterial_Motor
$C$DW$312	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$312, DW_AT_name("AbsX")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_AbsX")
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$312, DW_AT_location[DW_OP_reg0]

$C$DW$313	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$313, DW_AT_name("distance")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_distance")
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$313, DW_AT_location[DW_OP_breg20 -6]

$C$DW$314	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$314, DW_AT_name("Maxvel")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_Maxvel")
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$314, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$315	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$315, DW_AT_name("tms")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$316	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$316, DW_AT_name("nCmd")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_nCmd")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 2020 | bool TransMaterial_Motor(I32 AbsX, I32 distance,F32 Maxvel,F32 tms,int
;     | nCmd)  // GLK 专用. 过 窗 ,  电 机 主 动 送 料               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _TransMaterial_Motor          FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_TransMaterial_Motor:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AL    assigned to _distance
$C$DW$317	.dwtag  DW_TAG_variable
	.dwattr $C$DW$317, DW_AT_name("distance")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_distance")
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$317, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 2022 | int nRet;                                                              
; 2023 | //SetClrOut(2,1);       // 土� 开始                               
; 2024 | //SetClrOut(3,1); // 收料 开始                                     
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |2021| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 2025,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2025 | nRet = TransMaterial_Motor_A(AbsX,distance,Maxvel,tms,nCmd);           
; 2026 | //SetClrOut(2,0);       // 送料 结束                               
; 2027 | //SetClrOut(3,0); // 收料 结束                                     
; 2028 | //SetClrOut(5,1);       // 机器 准备 好                           
;----------------------------------------------------------------------
        MOVL      *-SP[2],ACC           ; [CPU_] |2025| 
$C$DW$318	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$318, DW_AT_low_pc(0x00)
	.dwattr $C$DW$318, DW_AT_name("_TransMaterial_Motor_A")
	.dwattr $C$DW$318, DW_AT_TI_call

        LCR       #_TransMaterial_Motor_A ; [CPU_] |2025| 
        ; call occurs [#_TransMaterial_Motor_A] ; [] |2025| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 2029,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 2029 | return nRet;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_function_sk.c",line 2030,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$319	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$319, DW_AT_low_pc(0x00)
	.dwattr $C$DW$319, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$311, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_function_sk.c")
	.dwattr $C$DW$311, DW_AT_TI_end_line(0x7ee)
	.dwattr $C$DW$311, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$311

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	"Feeding ",0
	.align	2
$C$FSL2:	.string	"Feeding finished",0
	.align	2
$C$FSL3:	.string	"Cutting",0
	.align	2
$C$FSL4:	.string	"Feeding cancel",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_SendDatasToSCIA_2
	.global	_ShowDspMessage
	.global	_ctrbit
	.global	_ShowErrorMessage
	.global	_BSP_IntEn
	.global	_WriteDspIO
	.global	_CPU_SR_Restore
	.global	_DELAY_US
	.global	_OnOffVibration
	.global	_SendPLCTransStop
	.global	_IsReachVacPress
	.global	_SendPLCTransPause
	.global	_LBJ_Pause_start
	.global	_bNoReadFpga
	.global	_bTakeaway
	.global	_bThereHead
	.global	_dspstatus
	.global	_SetFpgaDelay
	.global	_WaitToCancel_Pause
	.global	_SetMotorCtrl
	.global	_CPU_SR_Save
	.global	_WritePLCTransLen_Vel
	.global	_SendPLCRevTransStart
	.global	_GetPLCStatus
	.global	_SendPLCTransStart
	.global	_WaitToPuseAndCancelKey
	.global	_Getufactor
	.global	_CombinData
	.global	_FtoINT
	.global	_STARTVEL
	.global	_Precision
	.global	_bPsdsp
	.global	_GpioIntRegs
	.global	_DspIOBlock
	.global	_PieCtrlRegs
	.global	_GpioDataRegs
	.global	_FpgaDataBlock
	.global	_GpioCtrlRegs
	.global	_SpecialPara
	.global	_HeadParaBlock
	.global	_MotionVarBlock
	.global	_m_Para
	.global	FS$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$19, DW_AT_name("ConfigAndIOdata_var")
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x09)
$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$320, DW_AT_name("MotorInput")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_MotorInput")
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$321, DW_AT_name("EmgFinishflags")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_EmgFinishflags")
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$322, DW_AT_name("EncoderConfigX2U")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_EncoderConfigX2U")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$323, DW_AT_name("Motor12Ctr")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_Motor12Ctr")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$324, DW_AT_name("Motor34Ctr")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_Motor34Ctr")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$325, DW_AT_name("Motor56Ctr")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_Motor56Ctr")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$326, DW_AT_name("FpgaIOStatus")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_FpgaIOStatus")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$19


$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("CutPressure_var")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x04)
$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$327, DW_AT_name("cmd")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$328, DW_AT_name("pen3pressure")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_pen3pressure")
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$329, DW_AT_name("pen2pressure")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_pen2pressure")
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$330, DW_AT_name("pen1pressure")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_pen1pressure")
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("DSPIOstatus_var")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x14)
$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$331, DW_AT_name("X005")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_X005")
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$332, DW_AT_name("X006")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_X006")
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$333, DW_AT_name("X007")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_X007")
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$334, DW_AT_name("X008")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_X008")
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$335, DW_AT_name("X009")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_X009")
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$336, DW_AT_name("X010")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_X010")
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$337, DW_AT_name("X011")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_X011")
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$338, DW_AT_name("X012")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_X012")
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$339, DW_AT_name("X013")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_X013")
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$340, DW_AT_name("X014")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_X014")
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$341, DW_AT_name("X015")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_X015")
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$342, DW_AT_name("X016")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_X016")
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$343, DW_AT_name("X017")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_X017")
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$344, DW_AT_name("X018")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_X018")
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$345, DW_AT_name("X019")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_X019")
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$346, DW_AT_name("X020")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_X020")
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$347, DW_AT_name("X021")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_X021")
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$348, DW_AT_name("X022")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_X022")
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$349, DW_AT_name("X023")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_X023")
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$350, DW_AT_name("X024")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_X024")
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$351	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$22)

$C$DW$T$131	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$131, DW_AT_type(*$C$DW$351)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("EmgFlagFinish_BITS")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$352, DW_AT_name("Unused_la1")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_Unused_la1")
	.dwattr $C$DW$352, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$352, DW_AT_bit_size(0x01)
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$353, DW_AT_name("Unused_lb1")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_Unused_lb1")
	.dwattr $C$DW$353, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$353, DW_AT_bit_size(0x01)
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$354, DW_AT_name("LaserRangeOver")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_LaserRangeOver")
	.dwattr $C$DW$354, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$354, DW_AT_bit_size(0x01)
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$355, DW_AT_name("ols10")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_ols10")
	.dwattr $C$DW$355, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$355, DW_AT_bit_size(0x01)
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$356, DW_AT_name("ols9")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_ols9")
	.dwattr $C$DW$356, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$356, DW_AT_bit_size(0x01)
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$357, DW_AT_name("ols8")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_ols8")
	.dwattr $C$DW$357, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$357, DW_AT_bit_size(0x01)
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$358, DW_AT_name("ols7")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_ols7")
	.dwattr $C$DW$358, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$358, DW_AT_bit_size(0x01)
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$359, DW_AT_name("Emg")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$359, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$359, DW_AT_bit_size(0x01)
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$360, DW_AT_name("reserved")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_reserved")
	.dwattr $C$DW$360, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$360, DW_AT_bit_size(0x08)
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$24, DW_AT_name("EmgFlagFinish_var")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$361, DW_AT_name("all")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$362, DW_AT_name("bit")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("EnCodeData_var")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x0c)
$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$363, DW_AT_name("Encode1Value")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_Encode1Value")
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$364, DW_AT_name("Encode2Value")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_Encode2Value")
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$365, DW_AT_name("Encode3Value")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_Encode3Value")
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$366, DW_AT_name("Encode4Value")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_Encode4Value")
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$367, DW_AT_name("Encode5Value")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_Encode5Value")
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$368, DW_AT_name("Encode6Value")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_Encode6Value")
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("EnCodeRoll_var")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x06)
$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$369, DW_AT_name("Encode6Roll")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_Encode6Roll")
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$370, DW_AT_name("Encode5Roll")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_Encode5Roll")
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$371, DW_AT_name("Encode4Roll")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_Encode4Roll")
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$372, DW_AT_name("Encode3Roll")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_Encode3Roll")
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$373, DW_AT_name("Encode2Roll")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_Encode2Roll")
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$374, DW_AT_name("Encode1Roll")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_Encode1Roll")
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("EncoderConfigX2U_BITS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$375, DW_AT_name("X2Udir")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_X2Udir")
	.dwattr $C$DW$375, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$375, DW_AT_bit_size(0x01)
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$376, DW_AT_name("X2Upulse")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_X2Upulse")
	.dwattr $C$DW$376, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$376, DW_AT_bit_size(0x01)
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$377, DW_AT_name("Upcount6")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_Upcount6")
	.dwattr $C$DW$377, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$377, DW_AT_bit_size(0x01)
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$378, DW_AT_name("Upcount5")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_Upcount5")
	.dwattr $C$DW$378, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$378, DW_AT_bit_size(0x01)
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$379, DW_AT_name("Upcount4")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_Upcount4")
	.dwattr $C$DW$379, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$379, DW_AT_bit_size(0x01)
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$380, DW_AT_name("Upcount3")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_Upcount3")
	.dwattr $C$DW$380, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$380, DW_AT_bit_size(0x01)
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$381, DW_AT_name("Upcount2")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_Upcount2")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$381, DW_AT_bit_size(0x01)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$382, DW_AT_name("Upcount1")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_Upcount1")
	.dwattr $C$DW$382, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$382, DW_AT_bit_size(0x01)
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$383, DW_AT_name("Reserved")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$383, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$383, DW_AT_bit_size(0x08)
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$29, DW_AT_name("EncoderConfigX2U_var")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$384, DW_AT_name("all")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$385, DW_AT_name("bit")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("FPGADATA_var")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x24)
$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$386, DW_AT_name("Value")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_Value")
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$387, DW_AT_name("Roll")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_Roll")
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$388, DW_AT_name("FpgaError")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_FpgaError")
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$389, DW_AT_name("Version")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_Version")
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$390, DW_AT_name("ConfigandIO")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_ConfigandIO")
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$391, DW_AT_name("bValid")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_bValid")
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$392, DW_AT_name("ErrX")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_ErrX")
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$393, DW_AT_name("ErrY")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_ErrY")
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$394, DW_AT_name("ErrZ")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_ErrZ")
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$395, DW_AT_name("ErrU")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_ErrU")
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0x21]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$396, DW_AT_name("ErrV")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_ErrV")
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$397, DW_AT_name("ErrW")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_ErrW")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0x23]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30

$C$DW$398	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$30)

$C$DW$T$132	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$398)


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("FPGAIOCtrl_BIT")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$399, DW_AT_name("pen1")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_pen1")
	.dwattr $C$DW$399, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$399, DW_AT_bit_size(0x01)
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$400, DW_AT_name("pen2")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_pen2")
	.dwattr $C$DW$400, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$400, DW_AT_bit_size(0x01)
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$401, DW_AT_name("pen3")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_pen3")
	.dwattr $C$DW$401, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$401, DW_AT_bit_size(0x01)
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$402, DW_AT_name("pen4")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_pen4")
	.dwattr $C$DW$402, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$402, DW_AT_bit_size(0x01)
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$403, DW_AT_name("rsvd1")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$403, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$403, DW_AT_bit_size(0x04)
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$404, DW_AT_name("rsvd2")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$404, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$404, DW_AT_bit_size(0x08)
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("FPGAIOCtrl_var")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$405, DW_AT_name("all")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$406, DW_AT_name("bit")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("FPGAIOsCtrl_var")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x05)
$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$407, DW_AT_name("cmd")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$408, DW_AT_name("motr12ctrl")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_motr12ctrl")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$409, DW_AT_name("motr34ctrl")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_motr34ctrl")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$410, DW_AT_name("motr56ctrl")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_motr56ctrl")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$411, DW_AT_name("pen1234ctrl")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_pen1234ctrl")
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("FpgaConfig1_BITS")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$412, DW_AT_name("pen1outmode")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_pen1outmode")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$413, DW_AT_name("pen2outmode")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_pen2outmode")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$414, DW_AT_name("pen3outmode")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_pen3outmode")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$414, DW_AT_bit_size(0x01)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$415, DW_AT_name("pen4outmode")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_pen4outmode")
	.dwattr $C$DW$415, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$415, DW_AT_bit_size(0x01)
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$416, DW_AT_name("rsvd")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$416, DW_AT_bit_size(0x04)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$417, DW_AT_name("Enconder1Upcount")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_Enconder1Upcount")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$418, DW_AT_name("Enconder2Upcount")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_Enconder2Upcount")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$419, DW_AT_name("Enconder3Upcount")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_Enconder3Upcount")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$420, DW_AT_name("Enconder4Upcount")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_Enconder4Upcount")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$420, DW_AT_bit_size(0x01)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$421, DW_AT_name("Enconder5Upcount")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_Enconder5Upcount")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$421, DW_AT_bit_size(0x01)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$422, DW_AT_name("Enconder6Upcount")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_Enconder6Upcount")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$422, DW_AT_bit_size(0x01)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$423, DW_AT_name("xtupulse")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_xtupulse")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$424, DW_AT_name("xtudir")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_xtudir")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$35, DW_AT_name("FpgaConfig1_var")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$425, DW_AT_name("all")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$426, DW_AT_name("bit")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$36, DW_AT_name("FpgaConfig2_BITS")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$427, DW_AT_name("rsvd1")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$427, DW_AT_bit_size(0x08)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$428, DW_AT_name("rsvd2")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$428, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$428, DW_AT_bit_size(0x02)
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$429, DW_AT_name("Motor6Mode")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_Motor6Mode")
	.dwattr $C$DW$429, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$429, DW_AT_bit_size(0x01)
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$430, DW_AT_name("Motor5Mode")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_Motor5Mode")
	.dwattr $C$DW$430, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$430, DW_AT_bit_size(0x01)
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$431, DW_AT_name("Motor4Mode")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_Motor4Mode")
	.dwattr $C$DW$431, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$431, DW_AT_bit_size(0x01)
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$432, DW_AT_name("Motor3Mode")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_Motor3Mode")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$432, DW_AT_bit_size(0x01)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$433, DW_AT_name("Motor2Mode")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_Motor2Mode")
	.dwattr $C$DW$433, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$433, DW_AT_bit_size(0x01)
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$434, DW_AT_name("Motor1Mode")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_Motor1Mode")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$434, DW_AT_bit_size(0x01)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$37, DW_AT_name("FpgaConfig2_var")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$435, DW_AT_name("all")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$436, DW_AT_name("bit")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$38, DW_AT_name("FpgaError_BITS")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$437, DW_AT_name("sacc_sel")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_sacc_sel")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$437, DW_AT_bit_size(0x01)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$438, DW_AT_name("WaitStart")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_WaitStart")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$438, DW_AT_bit_size(0x01)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$439, DW_AT_name("Linear_overflow")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_Linear_overflow")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$439, DW_AT_bit_size(0x01)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$440, DW_AT_name("Sacc_overflow")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_Sacc_overflow")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$440, DW_AT_bit_size(0x01)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$441, DW_AT_name("Sacc_ero")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_Sacc_ero")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$441, DW_AT_bit_size(0x01)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$442, DW_AT_name("Pulse_ero")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_Pulse_ero")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$442, DW_AT_bit_size(0x01)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$443, DW_AT_name("Dir_ero")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_Dir_ero")
	.dwattr $C$DW$443, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$443, DW_AT_bit_size(0x01)
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$444, DW_AT_name("Emg")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$444, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$444, DW_AT_bit_size(0x01)
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$445, DW_AT_name("Reserved")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$445, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$445, DW_AT_bit_size(0x08)
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$39, DW_AT_name("FpgaError_var")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$446, DW_AT_name("all")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$447, DW_AT_name("bit")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$40, DW_AT_name("FpgaIOstatus_BITS")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$448, DW_AT_name("Aki_bit0")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_Aki_bit0")
	.dwattr $C$DW$448, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$448, DW_AT_bit_size(0x01)
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$449, DW_AT_name("Aki_bit1")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_Aki_bit1")
	.dwattr $C$DW$449, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$449, DW_AT_bit_size(0x01)
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$450, DW_AT_name("Cutter2Nopwm")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_Cutter2Nopwm")
	.dwattr $C$DW$450, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$450, DW_AT_bit_size(0x01)
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$451, DW_AT_name("Cutter1Nopwm")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_Cutter1Nopwm")
	.dwattr $C$DW$451, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$451, DW_AT_bit_size(0x01)
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$452, DW_AT_name("Cutter4OutPut")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_Cutter4OutPut")
	.dwattr $C$DW$452, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$452, DW_AT_bit_size(0x01)
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$453, DW_AT_name("Cutter3OutPut")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_Cutter3OutPut")
	.dwattr $C$DW$453, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$453, DW_AT_bit_size(0x01)
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$454, DW_AT_name("Cutter2OutPut")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_Cutter2OutPut")
	.dwattr $C$DW$454, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$454, DW_AT_bit_size(0x01)
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$455, DW_AT_name("Cutter1OutPut")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_Cutter1OutPut")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$455, DW_AT_bit_size(0x01)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$456, DW_AT_name("Reserved")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$456, DW_AT_bit_size(0x08)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$41, DW_AT_name("FpgaIOstatus_var")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$457, DW_AT_name("all")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$458, DW_AT_name("bit")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("GPA1_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x02)
$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$459, DW_AT_name("GPIO0")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$459, DW_AT_bit_size(0x02)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$460, DW_AT_name("GPIO1")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$460, DW_AT_bit_size(0x02)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$461, DW_AT_name("GPIO2")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$461, DW_AT_bit_size(0x02)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$462, DW_AT_name("GPIO3")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$462, DW_AT_bit_size(0x02)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$463, DW_AT_name("GPIO4")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$463, DW_AT_bit_size(0x02)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$464, DW_AT_name("GPIO5")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$464, DW_AT_bit_size(0x02)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$465, DW_AT_name("GPIO6")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$465, DW_AT_bit_size(0x02)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$466, DW_AT_name("GPIO7")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$466, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$466, DW_AT_bit_size(0x02)
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$467, DW_AT_name("GPIO8")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$467, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$467, DW_AT_bit_size(0x02)
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$468, DW_AT_name("GPIO9")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$468, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$468, DW_AT_bit_size(0x02)
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$469, DW_AT_name("GPIO10")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$469, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$469, DW_AT_bit_size(0x02)
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$470, DW_AT_name("GPIO11")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$470, DW_AT_bit_size(0x02)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$471, DW_AT_name("GPIO12")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$471, DW_AT_bit_size(0x02)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$472, DW_AT_name("GPIO13")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$472, DW_AT_bit_size(0x02)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$473, DW_AT_name("GPIO14")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$473, DW_AT_bit_size(0x02)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$474, DW_AT_name("GPIO15")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$474, DW_AT_bit_size(0x02)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$45	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$45, DW_AT_name("GPA1_REG")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x02)
$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$475, DW_AT_name("all")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$476, DW_AT_name("bit")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$46, DW_AT_name("GPA2_BITS")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x02)
$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$477, DW_AT_name("GPIO16")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$477, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$477, DW_AT_bit_size(0x02)
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$478, DW_AT_name("GPIO17")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$478, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$478, DW_AT_bit_size(0x02)
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$479, DW_AT_name("GPIO18")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$479, DW_AT_bit_size(0x02)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$480, DW_AT_name("GPIO19")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$480, DW_AT_bit_size(0x02)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$481, DW_AT_name("GPIO20")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$481, DW_AT_bit_size(0x02)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$482, DW_AT_name("GPIO21")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$482, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$482, DW_AT_bit_size(0x02)
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$483, DW_AT_name("GPIO22")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$483, DW_AT_bit_size(0x02)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$484, DW_AT_name("GPIO23")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$484, DW_AT_bit_size(0x02)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$485, DW_AT_name("GPIO24")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$485, DW_AT_bit_size(0x02)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$486, DW_AT_name("GPIO25")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$486, DW_AT_bit_size(0x02)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$487, DW_AT_name("GPIO26")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$487, DW_AT_bit_size(0x02)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$488, DW_AT_name("GPIO27")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$488, DW_AT_bit_size(0x02)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$489, DW_AT_name("GPIO28")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$489, DW_AT_bit_size(0x02)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$490, DW_AT_name("GPIO29")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$490, DW_AT_bit_size(0x02)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$491, DW_AT_name("GPIO30")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$491, DW_AT_bit_size(0x02)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$492, DW_AT_name("GPIO31")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$492, DW_AT_bit_size(0x02)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$47, DW_AT_name("GPA2_REG")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$493, DW_AT_name("all")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$494, DW_AT_name("bit")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("GPACTRL_BITS")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x02)
$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$495, DW_AT_name("QUALPRD0")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_QUALPRD0")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$495, DW_AT_bit_size(0x08)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$496, DW_AT_name("QUALPRD1")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_QUALPRD1")
	.dwattr $C$DW$496, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$496, DW_AT_bit_size(0x08)
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$497, DW_AT_name("QUALPRD2")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_QUALPRD2")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$497, DW_AT_bit_size(0x08)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$498, DW_AT_name("QUALPRD3")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_QUALPRD3")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$498, DW_AT_bit_size(0x08)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$49, DW_AT_name("GPACTRL_REG")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x02)
$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$499, DW_AT_name("all")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$500, DW_AT_name("bit")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$50, DW_AT_name("GPADAT_BITS")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x02)
$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$501, DW_AT_name("GPIO0")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$502, DW_AT_name("GPIO1")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$503, DW_AT_name("GPIO2")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$504, DW_AT_name("GPIO3")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$505, DW_AT_name("GPIO4")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$506, DW_AT_name("GPIO5")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$507, DW_AT_name("GPIO6")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$508, DW_AT_name("GPIO7")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$508, DW_AT_bit_size(0x01)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$509, DW_AT_name("GPIO8")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$510, DW_AT_name("GPIO9")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$511, DW_AT_name("GPIO10")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$511, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$511, DW_AT_bit_size(0x01)
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$512, DW_AT_name("GPIO11")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$512, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$512, DW_AT_bit_size(0x01)
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$513, DW_AT_name("GPIO12")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$513, DW_AT_bit_size(0x01)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$514, DW_AT_name("GPIO13")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$515, DW_AT_name("GPIO14")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$516, DW_AT_name("GPIO15")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$517, DW_AT_name("GPIO16")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$517, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$517, DW_AT_bit_size(0x01)
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$518, DW_AT_name("GPIO17")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$518, DW_AT_bit_size(0x01)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$519, DW_AT_name("GPIO18")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$520, DW_AT_name("GPIO19")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$521, DW_AT_name("GPIO20")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$522, DW_AT_name("GPIO21")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$523, DW_AT_name("GPIO22")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$523, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$523, DW_AT_bit_size(0x01)
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$524, DW_AT_name("GPIO23")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$524, DW_AT_bit_size(0x01)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$525, DW_AT_name("GPIO24")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$526, DW_AT_name("GPIO25")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$527, DW_AT_name("GPIO26")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$527, DW_AT_bit_size(0x01)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$528, DW_AT_name("GPIO27")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$528, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$528, DW_AT_bit_size(0x01)
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$529, DW_AT_name("GPIO28")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$530, DW_AT_name("GPIO29")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$530, DW_AT_bit_size(0x01)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$531, DW_AT_name("GPIO30")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$531, DW_AT_bit_size(0x01)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$532, DW_AT_name("GPIO31")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$51, DW_AT_name("GPADAT_REG")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x02)
$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$533, DW_AT_name("all")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$534, DW_AT_name("bit")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("GPB1_BITS")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x02)
$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$535, DW_AT_name("GPIO32")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$535, DW_AT_bit_size(0x02)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$536, DW_AT_name("GPIO33")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$536, DW_AT_bit_size(0x02)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$537, DW_AT_name("GPIO34")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$537, DW_AT_bit_size(0x02)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$538, DW_AT_name("GPIO35")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$538, DW_AT_bit_size(0x02)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$539, DW_AT_name("GPIO36")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$539, DW_AT_bit_size(0x02)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$540, DW_AT_name("GPIO37")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$540, DW_AT_bit_size(0x02)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$541, DW_AT_name("GPIO38")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$541, DW_AT_bit_size(0x02)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$542, DW_AT_name("GPIO39")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$542, DW_AT_bit_size(0x02)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$543, DW_AT_name("GPIO40")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$543, DW_AT_bit_size(0x02)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$544, DW_AT_name("GPIO41")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$544, DW_AT_bit_size(0x02)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$545, DW_AT_name("GPIO42")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$545, DW_AT_bit_size(0x02)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$546, DW_AT_name("GPIO43")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$546, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$546, DW_AT_bit_size(0x02)
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$547, DW_AT_name("GPIO44")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$547, DW_AT_bit_size(0x02)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$548, DW_AT_name("GPIO45")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$548, DW_AT_bit_size(0x02)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$549, DW_AT_name("GPIO46")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$549, DW_AT_bit_size(0x02)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$550, DW_AT_name("GPIO47")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$550, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$550, DW_AT_bit_size(0x02)
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$53, DW_AT_name("GPB1_REG")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x02)
$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$551, DW_AT_name("all")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$552, DW_AT_name("bit")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("GPB2_BITS")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x02)
$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$553, DW_AT_name("GPIO48")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$553, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$553, DW_AT_bit_size(0x02)
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$554, DW_AT_name("GPIO49")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$554, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$554, DW_AT_bit_size(0x02)
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$555, DW_AT_name("GPIO50")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$555, DW_AT_bit_size(0x02)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$556, DW_AT_name("GPIO51")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$556, DW_AT_bit_size(0x02)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$557, DW_AT_name("GPIO52")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$557, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$557, DW_AT_bit_size(0x02)
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$558, DW_AT_name("GPIO53")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$558, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$558, DW_AT_bit_size(0x02)
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$559, DW_AT_name("GPIO54")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$559, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$559, DW_AT_bit_size(0x02)
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$560, DW_AT_name("GPIO55")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$560, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$560, DW_AT_bit_size(0x02)
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$561, DW_AT_name("GPIO56")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$561, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$561, DW_AT_bit_size(0x02)
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$562, DW_AT_name("GPIO57")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$562, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$562, DW_AT_bit_size(0x02)
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$563, DW_AT_name("GPIO58")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$563, DW_AT_bit_size(0x02)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$564, DW_AT_name("GPIO59")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$564, DW_AT_bit_size(0x02)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$565, DW_AT_name("GPIO60")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$565, DW_AT_bit_size(0x02)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$566, DW_AT_name("GPIO61")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$566, DW_AT_bit_size(0x02)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$567, DW_AT_name("GPIO62")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$567, DW_AT_bit_size(0x02)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$568, DW_AT_name("GPIO63")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$568, DW_AT_bit_size(0x02)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$55	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$55, DW_AT_name("GPB2_REG")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x02)
$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$569, DW_AT_name("all")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$570, DW_AT_name("bit")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55


$C$DW$T$56	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$56, DW_AT_name("GPBCTRL_BITS")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x02)
$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$571, DW_AT_name("QUALPRD0")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_QUALPRD0")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$571, DW_AT_bit_size(0x08)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$572, DW_AT_name("QUALPRD1")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_QUALPRD1")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$572, DW_AT_bit_size(0x08)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$573, DW_AT_name("QUALPRD2")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_QUALPRD2")
	.dwattr $C$DW$573, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$573, DW_AT_bit_size(0x08)
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$574, DW_AT_name("QUALPRD3")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_QUALPRD3")
	.dwattr $C$DW$574, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$574, DW_AT_bit_size(0x08)
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$57	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$57, DW_AT_name("GPBCTRL_REG")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x02)
$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$575, DW_AT_name("all")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$576, DW_AT_name("bit")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$58, DW_AT_name("GPBDAT_BITS")
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x02)
$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$577, DW_AT_name("GPIO32")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$577, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$577, DW_AT_bit_size(0x01)
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$578, DW_AT_name("GPIO33")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$578, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$578, DW_AT_bit_size(0x01)
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$579, DW_AT_name("GPIO34")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$579, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$579, DW_AT_bit_size(0x01)
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$580, DW_AT_name("GPIO35")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$580, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$580, DW_AT_bit_size(0x01)
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$581, DW_AT_name("GPIO36")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$581, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$581, DW_AT_bit_size(0x01)
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$582, DW_AT_name("GPIO37")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$582, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$582, DW_AT_bit_size(0x01)
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$583, DW_AT_name("GPIO38")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$583, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$583, DW_AT_bit_size(0x01)
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$584, DW_AT_name("GPIO39")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$584, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$584, DW_AT_bit_size(0x01)
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$585, DW_AT_name("GPIO40")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$585, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$585, DW_AT_bit_size(0x01)
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$586, DW_AT_name("GPIO41")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$586, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$586, DW_AT_bit_size(0x01)
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$587, DW_AT_name("GPIO42")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$587, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$587, DW_AT_bit_size(0x01)
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$588, DW_AT_name("GPIO43")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$588, DW_AT_bit_size(0x01)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$589, DW_AT_name("GPIO44")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$589, DW_AT_bit_size(0x01)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$590, DW_AT_name("GPIO45")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$590, DW_AT_bit_size(0x01)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$591, DW_AT_name("GPIO46")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$591, DW_AT_bit_size(0x01)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$592, DW_AT_name("GPIO47")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$592, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$592, DW_AT_bit_size(0x01)
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$593, DW_AT_name("GPIO48")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$593, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$593, DW_AT_bit_size(0x01)
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$594, DW_AT_name("GPIO49")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$594, DW_AT_bit_size(0x01)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$595, DW_AT_name("GPIO50")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$595, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$595, DW_AT_bit_size(0x01)
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$596, DW_AT_name("GPIO51")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$596, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$596, DW_AT_bit_size(0x01)
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$597, DW_AT_name("GPIO52")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$597, DW_AT_bit_size(0x01)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$598, DW_AT_name("GPIO53")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$598, DW_AT_bit_size(0x01)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$599, DW_AT_name("GPIO54")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$599, DW_AT_bit_size(0x01)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$600, DW_AT_name("GPIO55")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$600, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$600, DW_AT_bit_size(0x01)
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$601, DW_AT_name("GPIO56")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$601, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$601, DW_AT_bit_size(0x01)
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$602, DW_AT_name("GPIO57")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$603, DW_AT_name("GPIO58")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$604, DW_AT_name("GPIO59")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$605, DW_AT_name("GPIO60")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$606, DW_AT_name("GPIO61")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$607, DW_AT_name("GPIO62")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$607, DW_AT_bit_size(0x01)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$608, DW_AT_name("GPIO63")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$608, DW_AT_bit_size(0x01)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$59, DW_AT_name("GPBDAT_REG")
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x02)
$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$609, DW_AT_name("all")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$610, DW_AT_name("bit")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$60, DW_AT_name("GPC1_BITS")
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x02)
$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$611, DW_AT_name("GPIO64")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$611, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$611, DW_AT_bit_size(0x02)
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$612, DW_AT_name("GPIO65")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$612, DW_AT_bit_size(0x02)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$613, DW_AT_name("GPIO66")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$613, DW_AT_bit_size(0x02)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$614, DW_AT_name("GPIO67")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$614, DW_AT_bit_size(0x02)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$615, DW_AT_name("GPIO68")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$615, DW_AT_bit_size(0x02)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$616, DW_AT_name("GPIO69")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$616, DW_AT_bit_size(0x02)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$617, DW_AT_name("GPIO70")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$617, DW_AT_bit_size(0x02)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$618, DW_AT_name("GPIO71")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$618, DW_AT_bit_size(0x02)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$619, DW_AT_name("GPIO72")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$619, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$619, DW_AT_bit_size(0x02)
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$620, DW_AT_name("GPIO73")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$620, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$620, DW_AT_bit_size(0x02)
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$621, DW_AT_name("GPIO74")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$621, DW_AT_bit_size(0x02)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$622, DW_AT_name("GPIO75")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$622, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$622, DW_AT_bit_size(0x02)
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$623, DW_AT_name("GPIO76")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$623, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$623, DW_AT_bit_size(0x02)
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$624, DW_AT_name("GPIO77")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$624, DW_AT_bit_size(0x02)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$625, DW_AT_name("GPIO78")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$625, DW_AT_bit_size(0x02)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$626, DW_AT_name("GPIO79")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$626, DW_AT_bit_size(0x02)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$60


$C$DW$T$61	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$61, DW_AT_name("GPC1_REG")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x02)
$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$627, DW_AT_name("all")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$628, DW_AT_name("bit")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61


$C$DW$T$62	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$62, DW_AT_name("GPC2_BITS")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x02)
$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$629, DW_AT_name("GPIO80")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$629, DW_AT_bit_size(0x02)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$630, DW_AT_name("GPIO81")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$630, DW_AT_bit_size(0x02)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$631, DW_AT_name("GPIO82")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$631, DW_AT_bit_size(0x02)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$632, DW_AT_name("GPIO83")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$632, DW_AT_bit_size(0x02)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$633, DW_AT_name("GPIO84")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$633, DW_AT_bit_size(0x02)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$634, DW_AT_name("GPIO85")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$634, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$634, DW_AT_bit_size(0x02)
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$635, DW_AT_name("GPIO86")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$635, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$635, DW_AT_bit_size(0x02)
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$636, DW_AT_name("GPIO87")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$636, DW_AT_bit_size(0x02)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$637, DW_AT_name("rsvd")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$637, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$637, DW_AT_bit_size(0x10)
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62


$C$DW$T$63	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$63, DW_AT_name("GPC2_REG")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x02)
$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$638, DW_AT_name("all")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$639, DW_AT_name("bit")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$64, DW_AT_name("GPCDAT_BITS")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x02)
$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$640, DW_AT_name("GPIO64")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$640, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$640, DW_AT_bit_size(0x01)
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$641, DW_AT_name("GPIO65")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$641, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$641, DW_AT_bit_size(0x01)
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$642, DW_AT_name("GPIO66")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$642, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$642, DW_AT_bit_size(0x01)
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$643, DW_AT_name("GPIO67")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$643, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$643, DW_AT_bit_size(0x01)
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$644, DW_AT_name("GPIO68")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$644, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$644, DW_AT_bit_size(0x01)
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$645, DW_AT_name("GPIO69")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$645, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$645, DW_AT_bit_size(0x01)
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$646, DW_AT_name("GPIO70")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$646, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$646, DW_AT_bit_size(0x01)
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$647, DW_AT_name("GPIO71")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$647, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$647, DW_AT_bit_size(0x01)
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$648, DW_AT_name("GPIO72")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$648, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$648, DW_AT_bit_size(0x01)
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$649, DW_AT_name("GPIO73")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$649, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$649, DW_AT_bit_size(0x01)
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$650, DW_AT_name("GPIO74")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$651, DW_AT_name("GPIO75")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$651, DW_AT_bit_size(0x01)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$652, DW_AT_name("GPIO76")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$652, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$652, DW_AT_bit_size(0x01)
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$653, DW_AT_name("GPIO77")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$653, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$653, DW_AT_bit_size(0x01)
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$654, DW_AT_name("GPIO78")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$655, DW_AT_name("GPIO79")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$656, DW_AT_name("GPIO80")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$657, DW_AT_name("GPIO81")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$658, DW_AT_name("GPIO82")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$659, DW_AT_name("GPIO83")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$660, DW_AT_name("GPIO84")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$661, DW_AT_name("GPIO85")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$662, DW_AT_name("GPIO86")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$663, DW_AT_name("GPIO87")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$663, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$663, DW_AT_bit_size(0x01)
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$664, DW_AT_name("rsvd1")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$664, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$664, DW_AT_bit_size(0x08)
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$65	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$65, DW_AT_name("GPCDAT_REG")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x02)
$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$665, DW_AT_name("all")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$666, DW_AT_name("bit")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$66, DW_AT_name("GPIOXINT_BITS")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x01)
$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$667, DW_AT_name("GPIOSEL")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_GPIOSEL")
	.dwattr $C$DW$667, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$667, DW_AT_bit_size(0x05)
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$668, DW_AT_name("rsvd1")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$668, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$67, DW_AT_name("GPIOXINT_REG")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x01)
$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$669, DW_AT_name("all")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$670, DW_AT_name("bit")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("GPIO_CTRL_REGS")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x2e)
$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$671, DW_AT_name("GPACTRL")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_GPACTRL")
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$672, DW_AT_name("GPAQSEL1")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_GPAQSEL1")
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$673, DW_AT_name("GPAQSEL2")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_GPAQSEL2")
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$674, DW_AT_name("GPAMUX1")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_GPAMUX1")
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$675, DW_AT_name("GPAMUX2")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_GPAMUX2")
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$676, DW_AT_name("GPADIR")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_GPADIR")
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$677, DW_AT_name("GPAPUD")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_GPAPUD")
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$678, DW_AT_name("rsvd1")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$679, DW_AT_name("GPBCTRL")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_GPBCTRL")
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$680, DW_AT_name("GPBQSEL1")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_GPBQSEL1")
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$681, DW_AT_name("GPBQSEL2")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_GPBQSEL2")
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$682, DW_AT_name("GPBMUX1")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_GPBMUX1")
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$683, DW_AT_name("GPBMUX2")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_GPBMUX2")
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$684, DW_AT_name("GPBDIR")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_GPBDIR")
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$685, DW_AT_name("GPBPUD")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_GPBPUD")
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$686, DW_AT_name("rsvd2")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$687, DW_AT_name("GPCMUX1")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_GPCMUX1")
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$688, DW_AT_name("GPCMUX2")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_GPCMUX2")
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$689, DW_AT_name("GPCDIR")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_GPCDIR")
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$690, DW_AT_name("GPCPUD")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_GPCPUD")
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69

$C$DW$691	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$69)

$C$DW$T$139	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$139, DW_AT_type(*$C$DW$691)


$C$DW$T$70	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$70, DW_AT_name("GPIO_DATA_REGS")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x20)
$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$692, DW_AT_name("GPADAT")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_GPADAT")
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$693, DW_AT_name("GPASET")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_GPASET")
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$694, DW_AT_name("GPACLEAR")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_GPACLEAR")
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$695, DW_AT_name("GPATOGGLE")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_GPATOGGLE")
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$696, DW_AT_name("GPBDAT")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_GPBDAT")
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$697, DW_AT_name("GPBSET")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_GPBSET")
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$698, DW_AT_name("GPBCLEAR")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_GPBCLEAR")
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$699, DW_AT_name("GPBTOGGLE")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_GPBTOGGLE")
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$700, DW_AT_name("GPCDAT")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_GPCDAT")
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$701, DW_AT_name("GPCSET")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_GPCSET")
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$702, DW_AT_name("GPCCLEAR")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_GPCCLEAR")
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$703, DW_AT_name("GPCTOGGLE")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_GPCTOGGLE")
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$704, DW_AT_name("rsvd1")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70

$C$DW$705	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$70)

$C$DW$T$140	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$140, DW_AT_type(*$C$DW$705)


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("GPIO_INT_REGS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x0a)
$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$706, DW_AT_name("GPIOXINT1SEL")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_GPIOXINT1SEL")
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$707, DW_AT_name("GPIOXINT2SEL")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_GPIOXINT2SEL")
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$708, DW_AT_name("GPIOXNMISEL")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_GPIOXNMISEL")
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$709, DW_AT_name("GPIOXINT3SEL")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_GPIOXINT3SEL")
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$710, DW_AT_name("GPIOXINT4SEL")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_GPIOXINT4SEL")
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$711, DW_AT_name("GPIOXINT5SEL")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_GPIOXINT5SEL")
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$712, DW_AT_name("GPIOXINT6SEL")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_GPIOXINT6SEL")
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$713, DW_AT_name("GPIOXINT7SEL")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_GPIOXINT7SEL")
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$714, DW_AT_name("GPIOLPMSEL")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_GPIOLPMSEL")
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71

$C$DW$715	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$71)

$C$DW$T$141	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$715)


$C$DW$T$72	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$72, DW_AT_name("Motionstartcmd_BIT")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x01)
$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$716, DW_AT_name("XYZstart")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_XYZstart")
	.dwattr $C$DW$716, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$716, DW_AT_bit_size(0x01)
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$717, DW_AT_name("rev1")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_rev1")
	.dwattr $C$DW$717, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$717, DW_AT_bit_size(0x01)
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$718, DW_AT_name("UVWstart")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_UVWstart")
	.dwattr $C$DW$718, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$718, DW_AT_bit_size(0x01)
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$719, DW_AT_name("JKLMstart")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_JKLMstart")
	.dwattr $C$DW$719, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$719, DW_AT_bit_size(0x01)
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$720, DW_AT_name("ReStartSacc")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_ReStartSacc")
	.dwattr $C$DW$720, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$720, DW_AT_bit_size(0x01)
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$721, DW_AT_name("SelSacc")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_SelSacc")
	.dwattr $C$DW$721, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$721, DW_AT_bit_size(0x01)
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$722	.dwtag  DW_TAG_member
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$722, DW_AT_name("plstrig_en")
	.dwattr $C$DW$722, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$722, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$722, DW_AT_bit_size(0x01)
	.dwattr $C$DW$722, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$722, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$723, DW_AT_name("acctrig_en")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_acctrig_en")
	.dwattr $C$DW$723, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$723, DW_AT_bit_size(0x01)
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$724	.dwtag  DW_TAG_member
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$724, DW_AT_name("rsvd")
	.dwattr $C$DW$724, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$724, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$724, DW_AT_bit_size(0x08)
	.dwattr $C$DW$724, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$724, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$73, DW_AT_name("Motionstartcmd_var")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x01)
$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$725, DW_AT_name("all")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$726, DW_AT_name("bit")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$82	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$82, DW_AT_name("Motionvar_block")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x6a)
$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$727, DW_AT_name("cmd")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$728, DW_AT_name("maxvel")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_maxvel")
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$729, DW_AT_name("revervel")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_revervel")
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$730	.dwtag  DW_TAG_member
	.dwattr $C$DW$730, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$730, DW_AT_name("arcx0")
	.dwattr $C$DW$730, DW_AT_TI_symbol_name("_arcx0")
	.dwattr $C$DW$730, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$730, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$731, DW_AT_name("arcy0")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_arcy0")
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$732, DW_AT_name("arcxe")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_arcxe")
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$733, DW_AT_name("arcye")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_arcye")
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$734, DW_AT_name("dtx")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_dtx")
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$735, DW_AT_name("dty")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_dty")
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$736, DW_AT_name("dtz")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_dtz")
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$737, DW_AT_name("arcs")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$738, DW_AT_name("dtU")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_dtU")
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$739, DW_AT_name("dtV")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_dtV")
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$740, DW_AT_name("dtW")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_dtW")
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$741, DW_AT_name("saccfirstPx")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_saccfirstPx")
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$742, DW_AT_name("saccfirstPy")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_saccfirstPy")
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$743, DW_AT_name("sacc_f")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_sacc_f")
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$744, DW_AT_name("maxacc")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_maxacc")
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$745, DW_AT_name("acc")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$746, DW_AT_name("vv0")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_vv0")
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$747, DW_AT_name("arc_r")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_arc_r")
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$748, DW_AT_name("plstrig_en")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$749, DW_AT_name("dtXYZLen")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_dtXYZLen")
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$750, DW_AT_name("bbixy")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_bbixy")
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$751, DW_AT_name("bbixy_b")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_bbixy_b")
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$752, DW_AT_name("PathCutVel")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_PathCutVel")
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$753, DW_AT_name("LASER_PWR")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_LASER_PWR")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$754, DW_AT_name("CutterPressures")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_CutterPressures")
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$755, DW_AT_name("Pen4AndFPGAConfig")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_Pen4AndFPGAConfig")
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$756, DW_AT_name("FPGAIOsCtrl")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_FPGAIOsCtrl")
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$757, DW_AT_name("InterpolateCtr")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_InterpolateCtr")
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x43]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$758, DW_AT_name("AbsX")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_AbsX")
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x44]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$759, DW_AT_name("AbsY")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_AbsY")
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x46]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$760, DW_AT_name("AbsZ")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_AbsZ")
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x48]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$761, DW_AT_name("AbsU")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_AbsU")
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x4a]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$762, DW_AT_name("AbsV")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_AbsV")
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x4c]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$763, DW_AT_name("AbsW")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_AbsW")
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x4e]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$764, DW_AT_name("MachineLen")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$765, DW_AT_name("MachineWide")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x52]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$766, DW_AT_name("MachineHigh")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_MachineHigh")
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$767, DW_AT_name("SpNum")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x56]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$768, DW_AT_name("Vel")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_Vel")
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x58]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$769, DW_AT_name("bSelLine")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_bSelLine")
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x5a]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$770, DW_AT_name("EmgRev")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_EmgRev")
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x5b]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$771, DW_AT_name("Dirrev")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_Dirrev")
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x5c]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$772, DW_AT_name("DirX")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_DirX")
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x5d]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$773, DW_AT_name("DirY")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_DirY")
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x5e]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$774, DW_AT_name("DirZ")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_DirZ")
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x5f]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$775, DW_AT_name("DirU")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_DirU")
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$776, DW_AT_name("DirV")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_DirV")
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x61]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$777, DW_AT_name("DirW")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_DirW")
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x62]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$778, DW_AT_name("Sxy")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_Sxy")
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x63]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$779, DW_AT_name("BacklashY")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_BacklashY")
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x64]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$780, DW_AT_name("BacklashZ")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_BacklashZ")
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x65]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$781, DW_AT_name("BacklashU")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_BacklashU")
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x66]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$782, DW_AT_name("BacklashV")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_BacklashV")
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x67]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$783, DW_AT_name("BacklashW")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_BacklashW")
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x68]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$784, DW_AT_name("bSuppress")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_bSuppress")
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x69]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82

$C$DW$785	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$82)

$C$DW$T$142	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$142, DW_AT_type(*$C$DW$785)


$C$DW$T$83	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$83, DW_AT_name("Motor12Ctr_BITS")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$786, DW_AT_name("RES1")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_RES1")
	.dwattr $C$DW$786, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$786, DW_AT_bit_size(0x01)
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$787, DW_AT_name("TL1")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_TL1")
	.dwattr $C$DW$787, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$787, DW_AT_bit_size(0x01)
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$788, DW_AT_name("CLR1")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_CLR1")
	.dwattr $C$DW$788, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$788, DW_AT_bit_size(0x01)
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$789, DW_AT_name("SVON1")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_SVON1")
	.dwattr $C$DW$789, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$789, DW_AT_bit_size(0x01)
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$790, DW_AT_name("RES2")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_RES2")
	.dwattr $C$DW$790, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$790, DW_AT_bit_size(0x01)
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$791, DW_AT_name("TL2")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_TL2")
	.dwattr $C$DW$791, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$791, DW_AT_bit_size(0x01)
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$792, DW_AT_name("CLR2")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_CLR2")
	.dwattr $C$DW$792, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$792, DW_AT_bit_size(0x01)
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$793, DW_AT_name("SVON2")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_SVON2")
	.dwattr $C$DW$793, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$793, DW_AT_bit_size(0x01)
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$794, DW_AT_name("Reserved")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$794, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$794, DW_AT_bit_size(0x08)
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$84, DW_AT_name("Motor12Ctr_var")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x01)
$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$795, DW_AT_name("all")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$796, DW_AT_name("bit")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$85, DW_AT_name("Motor12Input_BITS")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x01)
$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$797, DW_AT_name("ALM1")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_ALM1")
	.dwattr $C$DW$797, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$797, DW_AT_bit_size(0x01)
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$798, DW_AT_name("PELS1")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_PELS1")
	.dwattr $C$DW$798, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$798, DW_AT_bit_size(0x01)
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$799, DW_AT_name("NELS1")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_NELS1")
	.dwattr $C$DW$799, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$799, DW_AT_bit_size(0x01)
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$800, DW_AT_name("OLS1")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_OLS1")
	.dwattr $C$DW$800, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$800, DW_AT_bit_size(0x01)
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$801, DW_AT_name("OLS2")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_OLS2")
	.dwattr $C$DW$801, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$801, DW_AT_bit_size(0x01)
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$802, DW_AT_name("PSDSP1")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_PSDSP1")
	.dwattr $C$DW$802, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$802, DW_AT_bit_size(0x01)
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$803, DW_AT_name("RD1")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_RD1")
	.dwattr $C$DW$803, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$803, DW_AT_bit_size(0x01)
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$804, DW_AT_name("INP1")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_INP1")
	.dwattr $C$DW$804, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$804, DW_AT_bit_size(0x01)
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$805, DW_AT_name("INP2")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_INP2")
	.dwattr $C$DW$805, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$805, DW_AT_bit_size(0x01)
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$806, DW_AT_name("NSDSP1")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_NSDSP1")
	.dwattr $C$DW$806, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$806, DW_AT_bit_size(0x01)
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$807, DW_AT_name("NELS2")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_NELS2")
	.dwattr $C$DW$807, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$807, DW_AT_bit_size(0x01)
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$808, DW_AT_name("PELS2")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_PELS2")
	.dwattr $C$DW$808, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$808, DW_AT_bit_size(0x01)
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$809, DW_AT_name("PSDSP2")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_PSDSP2")
	.dwattr $C$DW$809, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$809, DW_AT_bit_size(0x01)
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$810, DW_AT_name("NSDSP2")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_NSDSP2")
	.dwattr $C$DW$810, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$810, DW_AT_bit_size(0x01)
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$811, DW_AT_name("ALM2")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_ALM2")
	.dwattr $C$DW$811, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$811, DW_AT_bit_size(0x01)
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$812, DW_AT_name("RD2")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_RD2")
	.dwattr $C$DW$812, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$812, DW_AT_bit_size(0x01)
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$86, DW_AT_name("Motor12input_var")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x01)
$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$813, DW_AT_name("all")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$814, DW_AT_name("bit")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86


$C$DW$T$87	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$87, DW_AT_name("Motor34Ctr_BITS")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x01)
$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$815, DW_AT_name("RES3")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_RES3")
	.dwattr $C$DW$815, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$815, DW_AT_bit_size(0x01)
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$816, DW_AT_name("TL3")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_TL3")
	.dwattr $C$DW$816, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$816, DW_AT_bit_size(0x01)
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$817, DW_AT_name("CLR3")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_CLR3")
	.dwattr $C$DW$817, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$817, DW_AT_bit_size(0x01)
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$818, DW_AT_name("SVON3")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_SVON3")
	.dwattr $C$DW$818, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$818, DW_AT_bit_size(0x01)
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$819, DW_AT_name("RES4")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_RES4")
	.dwattr $C$DW$819, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$819, DW_AT_bit_size(0x01)
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$820, DW_AT_name("TL4")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_TL4")
	.dwattr $C$DW$820, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$820, DW_AT_bit_size(0x01)
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$821, DW_AT_name("CLR4")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_CLR4")
	.dwattr $C$DW$821, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$821, DW_AT_bit_size(0x01)
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$822, DW_AT_name("SVON4")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_SVON4")
	.dwattr $C$DW$822, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$822, DW_AT_bit_size(0x01)
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$823, DW_AT_name("Reserved")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$823, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$823, DW_AT_bit_size(0x08)
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$88, DW_AT_name("Motor34Ctr_var")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x01)
$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$824, DW_AT_name("all")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$825, DW_AT_name("bit")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$89, DW_AT_name("Motor34Input_BITS")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x01)
$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$826, DW_AT_name("RD4")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_RD4")
	.dwattr $C$DW$826, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$826, DW_AT_bit_size(0x01)
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$827, DW_AT_name("OLS3")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_OLS3")
	.dwattr $C$DW$827, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$827, DW_AT_bit_size(0x01)
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$828	.dwtag  DW_TAG_member
	.dwattr $C$DW$828, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$828, DW_AT_name("PSDSP3")
	.dwattr $C$DW$828, DW_AT_TI_symbol_name("_PSDSP3")
	.dwattr $C$DW$828, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$828, DW_AT_bit_size(0x01)
	.dwattr $C$DW$828, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$828, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$829, DW_AT_name("PELS3")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_PELS3")
	.dwattr $C$DW$829, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$829, DW_AT_bit_size(0x01)
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$830, DW_AT_name("NSDSP3")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_NSDSP3")
	.dwattr $C$DW$830, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$830, DW_AT_bit_size(0x01)
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$831, DW_AT_name("NELS3")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_NELS3")
	.dwattr $C$DW$831, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$831, DW_AT_bit_size(0x01)
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$832	.dwtag  DW_TAG_member
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$832, DW_AT_name("INP3")
	.dwattr $C$DW$832, DW_AT_TI_symbol_name("_INP3")
	.dwattr $C$DW$832, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$832, DW_AT_bit_size(0x01)
	.dwattr $C$DW$832, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$832, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$833	.dwtag  DW_TAG_member
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$833, DW_AT_name("RD3")
	.dwattr $C$DW$833, DW_AT_TI_symbol_name("_RD3")
	.dwattr $C$DW$833, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$833, DW_AT_bit_size(0x01)
	.dwattr $C$DW$833, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$833, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$834	.dwtag  DW_TAG_member
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$834, DW_AT_name("ALM4")
	.dwattr $C$DW$834, DW_AT_TI_symbol_name("_ALM4")
	.dwattr $C$DW$834, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$834, DW_AT_bit_size(0x01)
	.dwattr $C$DW$834, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$834, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$835	.dwtag  DW_TAG_member
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$835, DW_AT_name("OLS4")
	.dwattr $C$DW$835, DW_AT_TI_symbol_name("_OLS4")
	.dwattr $C$DW$835, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$835, DW_AT_bit_size(0x01)
	.dwattr $C$DW$835, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$835, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$836, DW_AT_name("PELS4")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_PELS4")
	.dwattr $C$DW$836, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$836, DW_AT_bit_size(0x01)
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$837, DW_AT_name("NELS4")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_NELS4")
	.dwattr $C$DW$837, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$837, DW_AT_bit_size(0x01)
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$838, DW_AT_name("NSDSP4")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_NSDSP4")
	.dwattr $C$DW$838, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$838, DW_AT_bit_size(0x01)
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$839, DW_AT_name("PSDSP4")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_PSDSP4")
	.dwattr $C$DW$839, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$839, DW_AT_bit_size(0x01)
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$840	.dwtag  DW_TAG_member
	.dwattr $C$DW$840, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$840, DW_AT_name("INP4")
	.dwattr $C$DW$840, DW_AT_TI_symbol_name("_INP4")
	.dwattr $C$DW$840, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$840, DW_AT_bit_size(0x01)
	.dwattr $C$DW$840, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$840, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$841	.dwtag  DW_TAG_member
	.dwattr $C$DW$841, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$841, DW_AT_name("ALM3")
	.dwattr $C$DW$841, DW_AT_TI_symbol_name("_ALM3")
	.dwattr $C$DW$841, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$841, DW_AT_bit_size(0x01)
	.dwattr $C$DW$841, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$841, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$90, DW_AT_name("Motor34input_var")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x01)
$C$DW$842	.dwtag  DW_TAG_member
	.dwattr $C$DW$842, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$842, DW_AT_name("all")
	.dwattr $C$DW$842, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$842, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$842, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$843	.dwtag  DW_TAG_member
	.dwattr $C$DW$843, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$843, DW_AT_name("bit")
	.dwattr $C$DW$843, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$843, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$843, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$91, DW_AT_name("Motor56Ctr_BITS")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x01)
$C$DW$844	.dwtag  DW_TAG_member
	.dwattr $C$DW$844, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$844, DW_AT_name("RES5")
	.dwattr $C$DW$844, DW_AT_TI_symbol_name("_RES5")
	.dwattr $C$DW$844, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$844, DW_AT_bit_size(0x01)
	.dwattr $C$DW$844, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$844, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$845	.dwtag  DW_TAG_member
	.dwattr $C$DW$845, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$845, DW_AT_name("TL5")
	.dwattr $C$DW$845, DW_AT_TI_symbol_name("_TL5")
	.dwattr $C$DW$845, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$845, DW_AT_bit_size(0x01)
	.dwattr $C$DW$845, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$845, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$846	.dwtag  DW_TAG_member
	.dwattr $C$DW$846, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$846, DW_AT_name("CLR5")
	.dwattr $C$DW$846, DW_AT_TI_symbol_name("_CLR5")
	.dwattr $C$DW$846, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$846, DW_AT_bit_size(0x01)
	.dwattr $C$DW$846, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$846, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$847	.dwtag  DW_TAG_member
	.dwattr $C$DW$847, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$847, DW_AT_name("SVON5")
	.dwattr $C$DW$847, DW_AT_TI_symbol_name("_SVON5")
	.dwattr $C$DW$847, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$847, DW_AT_bit_size(0x01)
	.dwattr $C$DW$847, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$847, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$848	.dwtag  DW_TAG_member
	.dwattr $C$DW$848, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$848, DW_AT_name("RES6")
	.dwattr $C$DW$848, DW_AT_TI_symbol_name("_RES6")
	.dwattr $C$DW$848, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$848, DW_AT_bit_size(0x01)
	.dwattr $C$DW$848, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$848, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$849	.dwtag  DW_TAG_member
	.dwattr $C$DW$849, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$849, DW_AT_name("TL6")
	.dwattr $C$DW$849, DW_AT_TI_symbol_name("_TL6")
	.dwattr $C$DW$849, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$849, DW_AT_bit_size(0x01)
	.dwattr $C$DW$849, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$849, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$850	.dwtag  DW_TAG_member
	.dwattr $C$DW$850, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$850, DW_AT_name("CLR6")
	.dwattr $C$DW$850, DW_AT_TI_symbol_name("_CLR6")
	.dwattr $C$DW$850, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$850, DW_AT_bit_size(0x01)
	.dwattr $C$DW$850, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$850, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$851	.dwtag  DW_TAG_member
	.dwattr $C$DW$851, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$851, DW_AT_name("SVON6")
	.dwattr $C$DW$851, DW_AT_TI_symbol_name("_SVON6")
	.dwattr $C$DW$851, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$851, DW_AT_bit_size(0x01)
	.dwattr $C$DW$851, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$851, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$852	.dwtag  DW_TAG_member
	.dwattr $C$DW$852, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$852, DW_AT_name("Reserved")
	.dwattr $C$DW$852, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$852, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$852, DW_AT_bit_size(0x08)
	.dwattr $C$DW$852, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$852, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$92, DW_AT_name("Motor56Ctr_var")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x01)
$C$DW$853	.dwtag  DW_TAG_member
	.dwattr $C$DW$853, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$853, DW_AT_name("all")
	.dwattr $C$DW$853, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$853, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$853, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$854	.dwtag  DW_TAG_member
	.dwattr $C$DW$854, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$854, DW_AT_name("bit")
	.dwattr $C$DW$854, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$854, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$854, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$93, DW_AT_name("Motor56Input_BITS")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x01)
$C$DW$855	.dwtag  DW_TAG_member
	.dwattr $C$DW$855, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$855, DW_AT_name("ALM5")
	.dwattr $C$DW$855, DW_AT_TI_symbol_name("_ALM5")
	.dwattr $C$DW$855, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$855, DW_AT_bit_size(0x01)
	.dwattr $C$DW$855, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$855, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$856	.dwtag  DW_TAG_member
	.dwattr $C$DW$856, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$856, DW_AT_name("OLS5")
	.dwattr $C$DW$856, DW_AT_TI_symbol_name("_OLS5")
	.dwattr $C$DW$856, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$856, DW_AT_bit_size(0x01)
	.dwattr $C$DW$856, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$856, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$857	.dwtag  DW_TAG_member
	.dwattr $C$DW$857, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$857, DW_AT_name("NELS5")
	.dwattr $C$DW$857, DW_AT_TI_symbol_name("_NELS5")
	.dwattr $C$DW$857, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$857, DW_AT_bit_size(0x01)
	.dwattr $C$DW$857, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$857, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$858	.dwtag  DW_TAG_member
	.dwattr $C$DW$858, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$858, DW_AT_name("PELS5")
	.dwattr $C$DW$858, DW_AT_TI_symbol_name("_PELS5")
	.dwattr $C$DW$858, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$858, DW_AT_bit_size(0x01)
	.dwattr $C$DW$858, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$858, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$859	.dwtag  DW_TAG_member
	.dwattr $C$DW$859, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$859, DW_AT_name("NSDSP5")
	.dwattr $C$DW$859, DW_AT_TI_symbol_name("_NSDSP5")
	.dwattr $C$DW$859, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$859, DW_AT_bit_size(0x01)
	.dwattr $C$DW$859, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$859, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$860	.dwtag  DW_TAG_member
	.dwattr $C$DW$860, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$860, DW_AT_name("PSDSP5")
	.dwattr $C$DW$860, DW_AT_TI_symbol_name("_PSDSP5")
	.dwattr $C$DW$860, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$860, DW_AT_bit_size(0x01)
	.dwattr $C$DW$860, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$860, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$861	.dwtag  DW_TAG_member
	.dwattr $C$DW$861, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$861, DW_AT_name("INP5")
	.dwattr $C$DW$861, DW_AT_TI_symbol_name("_INP5")
	.dwattr $C$DW$861, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$861, DW_AT_bit_size(0x01)
	.dwattr $C$DW$861, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$861, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$862	.dwtag  DW_TAG_member
	.dwattr $C$DW$862, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$862, DW_AT_name("RD5")
	.dwattr $C$DW$862, DW_AT_TI_symbol_name("_RD5")
	.dwattr $C$DW$862, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$862, DW_AT_bit_size(0x01)
	.dwattr $C$DW$862, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$862, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$863	.dwtag  DW_TAG_member
	.dwattr $C$DW$863, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$863, DW_AT_name("ALM6")
	.dwattr $C$DW$863, DW_AT_TI_symbol_name("_ALM6")
	.dwattr $C$DW$863, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$863, DW_AT_bit_size(0x01)
	.dwattr $C$DW$863, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$863, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$864	.dwtag  DW_TAG_member
	.dwattr $C$DW$864, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$864, DW_AT_name("OLS6")
	.dwattr $C$DW$864, DW_AT_TI_symbol_name("_OLS6")
	.dwattr $C$DW$864, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$864, DW_AT_bit_size(0x01)
	.dwattr $C$DW$864, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$864, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$865	.dwtag  DW_TAG_member
	.dwattr $C$DW$865, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$865, DW_AT_name("NELS6")
	.dwattr $C$DW$865, DW_AT_TI_symbol_name("_NELS6")
	.dwattr $C$DW$865, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$865, DW_AT_bit_size(0x01)
	.dwattr $C$DW$865, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$865, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$866	.dwtag  DW_TAG_member
	.dwattr $C$DW$866, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$866, DW_AT_name("PELS6")
	.dwattr $C$DW$866, DW_AT_TI_symbol_name("_PELS6")
	.dwattr $C$DW$866, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$866, DW_AT_bit_size(0x01)
	.dwattr $C$DW$866, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$866, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$867	.dwtag  DW_TAG_member
	.dwattr $C$DW$867, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$867, DW_AT_name("NSDSP6")
	.dwattr $C$DW$867, DW_AT_TI_symbol_name("_NSDSP6")
	.dwattr $C$DW$867, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$867, DW_AT_bit_size(0x01)
	.dwattr $C$DW$867, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$867, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$868	.dwtag  DW_TAG_member
	.dwattr $C$DW$868, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$868, DW_AT_name("PSDSP6")
	.dwattr $C$DW$868, DW_AT_TI_symbol_name("_PSDSP6")
	.dwattr $C$DW$868, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$868, DW_AT_bit_size(0x01)
	.dwattr $C$DW$868, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$868, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$869	.dwtag  DW_TAG_member
	.dwattr $C$DW$869, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$869, DW_AT_name("INP6")
	.dwattr $C$DW$869, DW_AT_TI_symbol_name("_INP6")
	.dwattr $C$DW$869, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$869, DW_AT_bit_size(0x01)
	.dwattr $C$DW$869, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$869, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$870	.dwtag  DW_TAG_member
	.dwattr $C$DW$870, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$870, DW_AT_name("RD6")
	.dwattr $C$DW$870, DW_AT_TI_symbol_name("_RD6")
	.dwattr $C$DW$870, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$870, DW_AT_bit_size(0x01)
	.dwattr $C$DW$870, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$870, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$94, DW_AT_name("Motor56input_var")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$871	.dwtag  DW_TAG_member
	.dwattr $C$DW$871, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$871, DW_AT_name("all")
	.dwattr $C$DW$871, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$871, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$871, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$872	.dwtag  DW_TAG_member
	.dwattr $C$DW$872, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$872, DW_AT_name("bit")
	.dwattr $C$DW$872, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$872, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$872, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$95, DW_AT_name("MotorInput_var")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x03)
$C$DW$873	.dwtag  DW_TAG_member
	.dwattr $C$DW$873, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$873, DW_AT_name("Motor12")
	.dwattr $C$DW$873, DW_AT_TI_symbol_name("_Motor12")
	.dwattr $C$DW$873, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$873, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$874	.dwtag  DW_TAG_member
	.dwattr $C$DW$874, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$874, DW_AT_name("Motor34")
	.dwattr $C$DW$874, DW_AT_TI_symbol_name("_Motor34")
	.dwattr $C$DW$874, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$874, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$875	.dwtag  DW_TAG_member
	.dwattr $C$DW$875, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$875, DW_AT_name("Motor56")
	.dwattr $C$DW$875, DW_AT_TI_symbol_name("_Motor56")
	.dwattr $C$DW$875, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$875, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95


$C$DW$T$96	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$96, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x01)
$C$DW$876	.dwtag  DW_TAG_member
	.dwattr $C$DW$876, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$876, DW_AT_name("ACK1")
	.dwattr $C$DW$876, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$876, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$876, DW_AT_bit_size(0x01)
	.dwattr $C$DW$876, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$876, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$877	.dwtag  DW_TAG_member
	.dwattr $C$DW$877, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$877, DW_AT_name("ACK2")
	.dwattr $C$DW$877, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$877, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$877, DW_AT_bit_size(0x01)
	.dwattr $C$DW$877, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$877, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$878	.dwtag  DW_TAG_member
	.dwattr $C$DW$878, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$878, DW_AT_name("ACK3")
	.dwattr $C$DW$878, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$878, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$878, DW_AT_bit_size(0x01)
	.dwattr $C$DW$878, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$878, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$879	.dwtag  DW_TAG_member
	.dwattr $C$DW$879, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$879, DW_AT_name("ACK4")
	.dwattr $C$DW$879, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$879, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$879, DW_AT_bit_size(0x01)
	.dwattr $C$DW$879, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$879, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$880	.dwtag  DW_TAG_member
	.dwattr $C$DW$880, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$880, DW_AT_name("ACK5")
	.dwattr $C$DW$880, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$880, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$880, DW_AT_bit_size(0x01)
	.dwattr $C$DW$880, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$880, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$881	.dwtag  DW_TAG_member
	.dwattr $C$DW$881, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$881, DW_AT_name("ACK6")
	.dwattr $C$DW$881, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$881, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$881, DW_AT_bit_size(0x01)
	.dwattr $C$DW$881, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$881, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$882	.dwtag  DW_TAG_member
	.dwattr $C$DW$882, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$882, DW_AT_name("ACK7")
	.dwattr $C$DW$882, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$882, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$882, DW_AT_bit_size(0x01)
	.dwattr $C$DW$882, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$882, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$883	.dwtag  DW_TAG_member
	.dwattr $C$DW$883, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$883, DW_AT_name("ACK8")
	.dwattr $C$DW$883, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$883, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$883, DW_AT_bit_size(0x01)
	.dwattr $C$DW$883, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$883, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$884	.dwtag  DW_TAG_member
	.dwattr $C$DW$884, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$884, DW_AT_name("ACK9")
	.dwattr $C$DW$884, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$884, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$884, DW_AT_bit_size(0x01)
	.dwattr $C$DW$884, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$884, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$885	.dwtag  DW_TAG_member
	.dwattr $C$DW$885, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$885, DW_AT_name("ACK10")
	.dwattr $C$DW$885, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$885, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$885, DW_AT_bit_size(0x01)
	.dwattr $C$DW$885, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$885, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$886	.dwtag  DW_TAG_member
	.dwattr $C$DW$886, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$886, DW_AT_name("ACK11")
	.dwattr $C$DW$886, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$886, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$886, DW_AT_bit_size(0x01)
	.dwattr $C$DW$886, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$886, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$887	.dwtag  DW_TAG_member
	.dwattr $C$DW$887, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$887, DW_AT_name("ACK12")
	.dwattr $C$DW$887, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$887, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$887, DW_AT_bit_size(0x01)
	.dwattr $C$DW$887, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$887, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$888	.dwtag  DW_TAG_member
	.dwattr $C$DW$888, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$888, DW_AT_name("rsvd")
	.dwattr $C$DW$888, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$888, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$888, DW_AT_bit_size(0x04)
	.dwattr $C$DW$888, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$888, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96


$C$DW$T$97	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$97, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x01)
$C$DW$889	.dwtag  DW_TAG_member
	.dwattr $C$DW$889, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$889, DW_AT_name("all")
	.dwattr $C$DW$889, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$889, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$889, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$890	.dwtag  DW_TAG_member
	.dwattr $C$DW$890, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$890, DW_AT_name("bit")
	.dwattr $C$DW$890, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$890, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$890, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97


$C$DW$T$98	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$98, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x01)
$C$DW$891	.dwtag  DW_TAG_member
	.dwattr $C$DW$891, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$891, DW_AT_name("ENPIE")
	.dwattr $C$DW$891, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$891, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$891, DW_AT_bit_size(0x01)
	.dwattr $C$DW$891, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$891, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$892	.dwtag  DW_TAG_member
	.dwattr $C$DW$892, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$892, DW_AT_name("PIEVECT")
	.dwattr $C$DW$892, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$892, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$892, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$892, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$892, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98


$C$DW$T$99	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$99, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x01)
$C$DW$893	.dwtag  DW_TAG_member
	.dwattr $C$DW$893, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$893, DW_AT_name("all")
	.dwattr $C$DW$893, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$893, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$893, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$894	.dwtag  DW_TAG_member
	.dwattr $C$DW$894, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$894, DW_AT_name("bit")
	.dwattr $C$DW$894, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$894, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$894, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x01)
$C$DW$895	.dwtag  DW_TAG_member
	.dwattr $C$DW$895, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$895, DW_AT_name("INTx1")
	.dwattr $C$DW$895, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$895, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$895, DW_AT_bit_size(0x01)
	.dwattr $C$DW$895, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$895, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$896	.dwtag  DW_TAG_member
	.dwattr $C$DW$896, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$896, DW_AT_name("INTx2")
	.dwattr $C$DW$896, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$896, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$896, DW_AT_bit_size(0x01)
	.dwattr $C$DW$896, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$896, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$897	.dwtag  DW_TAG_member
	.dwattr $C$DW$897, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$897, DW_AT_name("INTx3")
	.dwattr $C$DW$897, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$897, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$897, DW_AT_bit_size(0x01)
	.dwattr $C$DW$897, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$897, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$898	.dwtag  DW_TAG_member
	.dwattr $C$DW$898, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$898, DW_AT_name("INTx4")
	.dwattr $C$DW$898, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$898, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$898, DW_AT_bit_size(0x01)
	.dwattr $C$DW$898, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$898, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$899	.dwtag  DW_TAG_member
	.dwattr $C$DW$899, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$899, DW_AT_name("INTx5")
	.dwattr $C$DW$899, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$899, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$899, DW_AT_bit_size(0x01)
	.dwattr $C$DW$899, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$899, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$900	.dwtag  DW_TAG_member
	.dwattr $C$DW$900, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$900, DW_AT_name("INTx6")
	.dwattr $C$DW$900, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$900, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$900, DW_AT_bit_size(0x01)
	.dwattr $C$DW$900, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$900, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$901	.dwtag  DW_TAG_member
	.dwattr $C$DW$901, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$901, DW_AT_name("INTx7")
	.dwattr $C$DW$901, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$901, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$901, DW_AT_bit_size(0x01)
	.dwattr $C$DW$901, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$901, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$902	.dwtag  DW_TAG_member
	.dwattr $C$DW$902, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$902, DW_AT_name("INTx8")
	.dwattr $C$DW$902, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$902, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$902, DW_AT_bit_size(0x01)
	.dwattr $C$DW$902, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$902, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$903	.dwtag  DW_TAG_member
	.dwattr $C$DW$903, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$903, DW_AT_name("rsvd")
	.dwattr $C$DW$903, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$903, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$903, DW_AT_bit_size(0x08)
	.dwattr $C$DW$903, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$903, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$101, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x01)
$C$DW$904	.dwtag  DW_TAG_member
	.dwattr $C$DW$904, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$904, DW_AT_name("all")
	.dwattr $C$DW$904, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$904, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$904, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$905	.dwtag  DW_TAG_member
	.dwattr $C$DW$905, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$905, DW_AT_name("bit")
	.dwattr $C$DW$905, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$905, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$905, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x01)
$C$DW$906	.dwtag  DW_TAG_member
	.dwattr $C$DW$906, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$906, DW_AT_name("INTx1")
	.dwattr $C$DW$906, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$906, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$906, DW_AT_bit_size(0x01)
	.dwattr $C$DW$906, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$906, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$907	.dwtag  DW_TAG_member
	.dwattr $C$DW$907, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$907, DW_AT_name("INTx2")
	.dwattr $C$DW$907, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$907, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$907, DW_AT_bit_size(0x01)
	.dwattr $C$DW$907, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$907, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$908	.dwtag  DW_TAG_member
	.dwattr $C$DW$908, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$908, DW_AT_name("INTx3")
	.dwattr $C$DW$908, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$908, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$908, DW_AT_bit_size(0x01)
	.dwattr $C$DW$908, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$908, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$909	.dwtag  DW_TAG_member
	.dwattr $C$DW$909, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$909, DW_AT_name("INTx4")
	.dwattr $C$DW$909, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$909, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$909, DW_AT_bit_size(0x01)
	.dwattr $C$DW$909, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$909, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$910	.dwtag  DW_TAG_member
	.dwattr $C$DW$910, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$910, DW_AT_name("INTx5")
	.dwattr $C$DW$910, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$910, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$910, DW_AT_bit_size(0x01)
	.dwattr $C$DW$910, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$910, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$911	.dwtag  DW_TAG_member
	.dwattr $C$DW$911, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$911, DW_AT_name("INTx6")
	.dwattr $C$DW$911, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$911, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$911, DW_AT_bit_size(0x01)
	.dwattr $C$DW$911, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$911, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$912	.dwtag  DW_TAG_member
	.dwattr $C$DW$912, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$912, DW_AT_name("INTx7")
	.dwattr $C$DW$912, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$912, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$912, DW_AT_bit_size(0x01)
	.dwattr $C$DW$912, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$912, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$913	.dwtag  DW_TAG_member
	.dwattr $C$DW$913, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$913, DW_AT_name("INTx8")
	.dwattr $C$DW$913, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$913, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$913, DW_AT_bit_size(0x01)
	.dwattr $C$DW$913, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$913, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$914	.dwtag  DW_TAG_member
	.dwattr $C$DW$914, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$914, DW_AT_name("rsvd")
	.dwattr $C$DW$914, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$914, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$914, DW_AT_bit_size(0x08)
	.dwattr $C$DW$914, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$914, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102


$C$DW$T$103	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$103, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$915	.dwtag  DW_TAG_member
	.dwattr $C$DW$915, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$915, DW_AT_name("all")
	.dwattr $C$DW$915, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$915, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$915, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$916	.dwtag  DW_TAG_member
	.dwattr $C$DW$916, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$916, DW_AT_name("bit")
	.dwattr $C$DW$916, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$916, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$916, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103


$C$DW$T$104	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$104, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$104, DW_AT_byte_size(0x1a)
$C$DW$917	.dwtag  DW_TAG_member
	.dwattr $C$DW$917, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$917, DW_AT_name("PIECTRL")
	.dwattr $C$DW$917, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$917, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$917, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$918	.dwtag  DW_TAG_member
	.dwattr $C$DW$918, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$918, DW_AT_name("PIEACK")
	.dwattr $C$DW$918, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$918, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$918, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$919	.dwtag  DW_TAG_member
	.dwattr $C$DW$919, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$919, DW_AT_name("PIEIER1")
	.dwattr $C$DW$919, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$919, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$919, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$920	.dwtag  DW_TAG_member
	.dwattr $C$DW$920, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$920, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$920, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$920, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$920, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$921	.dwtag  DW_TAG_member
	.dwattr $C$DW$921, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$921, DW_AT_name("PIEIER2")
	.dwattr $C$DW$921, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$921, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$921, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$922	.dwtag  DW_TAG_member
	.dwattr $C$DW$922, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$922, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$922, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$922, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$922, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$923	.dwtag  DW_TAG_member
	.dwattr $C$DW$923, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$923, DW_AT_name("PIEIER3")
	.dwattr $C$DW$923, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$923, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$923, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$924	.dwtag  DW_TAG_member
	.dwattr $C$DW$924, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$924, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$924, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$924, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$924, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$925	.dwtag  DW_TAG_member
	.dwattr $C$DW$925, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$925, DW_AT_name("PIEIER4")
	.dwattr $C$DW$925, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$925, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$925, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$926	.dwtag  DW_TAG_member
	.dwattr $C$DW$926, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$926, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$926, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$926, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$926, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$927	.dwtag  DW_TAG_member
	.dwattr $C$DW$927, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$927, DW_AT_name("PIEIER5")
	.dwattr $C$DW$927, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$927, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$927, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$928	.dwtag  DW_TAG_member
	.dwattr $C$DW$928, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$928, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$928, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$928, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$928, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$929	.dwtag  DW_TAG_member
	.dwattr $C$DW$929, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$929, DW_AT_name("PIEIER6")
	.dwattr $C$DW$929, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$929, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$929, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$930	.dwtag  DW_TAG_member
	.dwattr $C$DW$930, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$930, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$930, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$930, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$930, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$931	.dwtag  DW_TAG_member
	.dwattr $C$DW$931, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$931, DW_AT_name("PIEIER7")
	.dwattr $C$DW$931, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$931, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$931, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$932	.dwtag  DW_TAG_member
	.dwattr $C$DW$932, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$932, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$932, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$932, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$932, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$933	.dwtag  DW_TAG_member
	.dwattr $C$DW$933, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$933, DW_AT_name("PIEIER8")
	.dwattr $C$DW$933, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$933, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$933, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$934	.dwtag  DW_TAG_member
	.dwattr $C$DW$934, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$934, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$934, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$934, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$934, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$935	.dwtag  DW_TAG_member
	.dwattr $C$DW$935, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$935, DW_AT_name("PIEIER9")
	.dwattr $C$DW$935, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$935, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$935, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$936	.dwtag  DW_TAG_member
	.dwattr $C$DW$936, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$936, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$936, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$936, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$936, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$937	.dwtag  DW_TAG_member
	.dwattr $C$DW$937, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$937, DW_AT_name("PIEIER10")
	.dwattr $C$DW$937, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$937, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$937, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$938	.dwtag  DW_TAG_member
	.dwattr $C$DW$938, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$938, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$938, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$938, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$938, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$939	.dwtag  DW_TAG_member
	.dwattr $C$DW$939, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$939, DW_AT_name("PIEIER11")
	.dwattr $C$DW$939, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$939, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$939, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$940	.dwtag  DW_TAG_member
	.dwattr $C$DW$940, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$940, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$940, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$940, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$940, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$941	.dwtag  DW_TAG_member
	.dwattr $C$DW$941, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$941, DW_AT_name("PIEIER12")
	.dwattr $C$DW$941, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$941, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$941, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$942	.dwtag  DW_TAG_member
	.dwattr $C$DW$942, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$942, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$942, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$942, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$942, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$104

$C$DW$943	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$943, DW_AT_type(*$C$DW$T$104)

$C$DW$T$151	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$151, DW_AT_type(*$C$DW$943)


$C$DW$T$105	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$105, DW_AT_name("Pen4AndConfig_var")
	.dwattr $C$DW$T$105, DW_AT_byte_size(0x04)
$C$DW$944	.dwtag  DW_TAG_member
	.dwattr $C$DW$944, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$944, DW_AT_name("cmd")
	.dwattr $C$DW$944, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$944, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$944, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$945	.dwtag  DW_TAG_member
	.dwattr $C$DW$945, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$945, DW_AT_name("pen4pressure")
	.dwattr $C$DW$945, DW_AT_TI_symbol_name("_pen4pressure")
	.dwattr $C$DW$945, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$945, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$946	.dwtag  DW_TAG_member
	.dwattr $C$DW$946, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$946, DW_AT_name("FpgaConfig1")
	.dwattr $C$DW$946, DW_AT_TI_symbol_name("_FpgaConfig1")
	.dwattr $C$DW$946, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$946, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$947	.dwtag  DW_TAG_member
	.dwattr $C$DW$947, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$947, DW_AT_name("FpgaConfig2")
	.dwattr $C$DW$947, DW_AT_TI_symbol_name("_FpgaConfig2")
	.dwattr $C$DW$947, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$947, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$105


$C$DW$T$106	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$106, DW_AT_name("PenPressure_BITS")
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x01)
$C$DW$948	.dwtag  DW_TAG_member
	.dwattr $C$DW$948, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$948, DW_AT_name("HLevelTime")
	.dwattr $C$DW$948, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$948, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$948, DW_AT_bit_size(0x07)
	.dwattr $C$DW$948, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$948, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$949	.dwtag  DW_TAG_member
	.dwattr $C$DW$949, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$949, DW_AT_name("FaillingPressure")
	.dwattr $C$DW$949, DW_AT_TI_symbol_name("_FaillingPressure")
	.dwattr $C$DW$949, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$949, DW_AT_bit_size(0x04)
	.dwattr $C$DW$949, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$949, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$950	.dwtag  DW_TAG_member
	.dwattr $C$DW$950, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$950, DW_AT_name("NormalPressure")
	.dwattr $C$DW$950, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$950, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$950, DW_AT_bit_size(0x05)
	.dwattr $C$DW$950, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$950, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$106


$C$DW$T$107	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$107, DW_AT_name("PenPressure_var")
	.dwattr $C$DW$T$107, DW_AT_byte_size(0x01)
$C$DW$951	.dwtag  DW_TAG_member
	.dwattr $C$DW$951, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$951, DW_AT_name("all")
	.dwattr $C$DW$951, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$951, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$951, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$952	.dwtag  DW_TAG_member
	.dwattr $C$DW$952, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$952, DW_AT_name("bit")
	.dwattr $C$DW$952, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$952, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$952, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$107


$C$DW$T$108	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$108, DW_AT_name("_Blade_Info_")
	.dwattr $C$DW$T$108, DW_AT_byte_size(0x2c)
$C$DW$953	.dwtag  DW_TAG_member
	.dwattr $C$DW$953, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$953, DW_AT_name("SP_number")
	.dwattr $C$DW$953, DW_AT_TI_symbol_name("_SP_number")
	.dwattr $C$DW$953, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$953, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$954	.dwtag  DW_TAG_member
	.dwattr $C$DW$954, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$954, DW_AT_name("downDeep2")
	.dwattr $C$DW$954, DW_AT_TI_symbol_name("_downDeep2")
	.dwattr $C$DW$954, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$954, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$955	.dwtag  DW_TAG_member
	.dwattr $C$DW$955, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$955, DW_AT_name("BladeAngle")
	.dwattr $C$DW$955, DW_AT_TI_symbol_name("_BladeAngle")
	.dwattr $C$DW$955, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$955, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$956	.dwtag  DW_TAG_member
	.dwattr $C$DW$956, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$956, DW_AT_name("DownSet")
	.dwattr $C$DW$956, DW_AT_TI_symbol_name("_DownSet")
	.dwattr $C$DW$956, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$956, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$957	.dwtag  DW_TAG_member
	.dwattr $C$DW$957, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$957, DW_AT_name("UpSet")
	.dwattr $C$DW$957, DW_AT_TI_symbol_name("_UpSet")
	.dwattr $C$DW$957, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$957, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$958	.dwtag  DW_TAG_member
	.dwattr $C$DW$958, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$958, DW_AT_name("UpAngle")
	.dwattr $C$DW$958, DW_AT_TI_symbol_name("_UpAngle")
	.dwattr $C$DW$958, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$958, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$959	.dwtag  DW_TAG_member
	.dwattr $C$DW$959, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$959, DW_AT_name("CenterOffset")
	.dwattr $C$DW$959, DW_AT_TI_symbol_name("_CenterOffset")
	.dwattr $C$DW$959, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$959, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$960	.dwtag  DW_TAG_member
	.dwattr $C$DW$960, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$960, DW_AT_name("BladeNum")
	.dwattr $C$DW$960, DW_AT_TI_symbol_name("_BladeNum")
	.dwattr $C$DW$960, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$960, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$961	.dwtag  DW_TAG_member
	.dwattr $C$DW$961, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$961, DW_AT_name("vel")
	.dwattr $C$DW$961, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$961, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$961, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$962	.dwtag  DW_TAG_member
	.dwattr $C$DW$962, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$962, DW_AT_name("PenDown_vel")
	.dwattr $C$DW$962, DW_AT_TI_symbol_name("_PenDown_vel")
	.dwattr $C$DW$962, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$962, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$963	.dwtag  DW_TAG_member
	.dwattr $C$DW$963, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$963, DW_AT_name("PenUp_vel")
	.dwattr $C$DW$963, DW_AT_TI_symbol_name("_PenUp_vel")
	.dwattr $C$DW$963, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$963, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$964	.dwtag  DW_TAG_member
	.dwattr $C$DW$964, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$964, DW_AT_name("MotionAcc")
	.dwattr $C$DW$964, DW_AT_TI_symbol_name("_MotionAcc")
	.dwattr $C$DW$964, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$964, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$965	.dwtag  DW_TAG_member
	.dwattr $C$DW$965, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$965, DW_AT_name("PenDownAcc")
	.dwattr $C$DW$965, DW_AT_TI_symbol_name("_PenDownAcc")
	.dwattr $C$DW$965, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$965, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$966	.dwtag  DW_TAG_member
	.dwattr $C$DW$966, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$966, DW_AT_name("PenDownDepth")
	.dwattr $C$DW$966, DW_AT_TI_symbol_name("_PenDownDepth")
	.dwattr $C$DW$966, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$966, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$967	.dwtag  DW_TAG_member
	.dwattr $C$DW$967, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$967, DW_AT_name("BeforeDownTime")
	.dwattr $C$DW$967, DW_AT_TI_symbol_name("_BeforeDownTime")
	.dwattr $C$DW$967, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$967, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$968	.dwtag  DW_TAG_member
	.dwattr $C$DW$968, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$968, DW_AT_name("BeforeUpTime")
	.dwattr $C$DW$968, DW_AT_TI_symbol_name("_BeforeUpTime")
	.dwattr $C$DW$968, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$968, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$969	.dwtag  DW_TAG_member
	.dwattr $C$DW$969, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$969, DW_AT_name("AfterDownTime")
	.dwattr $C$DW$969, DW_AT_TI_symbol_name("_AfterDownTime")
	.dwattr $C$DW$969, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$969, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$970	.dwtag  DW_TAG_member
	.dwattr $C$DW$970, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$970, DW_AT_name("AfterUpTime")
	.dwattr $C$DW$970, DW_AT_TI_symbol_name("_AfterUpTime")
	.dwattr $C$DW$970, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$970, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$971	.dwtag  DW_TAG_member
	.dwattr $C$DW$971, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$971, DW_AT_name("bDir")
	.dwattr $C$DW$971, DW_AT_TI_symbol_name("_bDir")
	.dwattr $C$DW$971, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$971, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$972	.dwtag  DW_TAG_member
	.dwattr $C$DW$972, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$972, DW_AT_name("Pre_cut")
	.dwattr $C$DW$972, DW_AT_TI_symbol_name("_Pre_cut")
	.dwattr $C$DW$972, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$972, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$973	.dwtag  DW_TAG_member
	.dwattr $C$DW$973, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$973, DW_AT_name("Post_cut")
	.dwattr $C$DW$973, DW_AT_TI_symbol_name("_Post_cut")
	.dwattr $C$DW$973, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$973, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$974	.dwtag  DW_TAG_member
	.dwattr $C$DW$974, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$974, DW_AT_name("ChangeAnglePPs")
	.dwattr $C$DW$974, DW_AT_TI_symbol_name("_ChangeAnglePPs")
	.dwattr $C$DW$974, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$974, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$108

$C$DW$T$119	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$119, DW_AT_name("Blade_Info_")
	.dwattr $C$DW$T$119, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$T$119, DW_AT_language(DW_LANG_C)


$C$DW$T$120	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$120, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$T$120, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$120, DW_AT_byte_size(0x1e4)
$C$DW$975	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$975, DW_AT_upper_bound(0x0a)

	.dwendtag $C$DW$T$120


$C$DW$T$110	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$110, DW_AT_name("_Blade_Socket_Info_")
	.dwattr $C$DW$T$110, DW_AT_byte_size(0x0c)
$C$DW$976	.dwtag  DW_TAG_member
	.dwattr $C$DW$976, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$976, DW_AT_name("BladeSocketOffsetX")
	.dwattr $C$DW$976, DW_AT_TI_symbol_name("_BladeSocketOffsetX")
	.dwattr $C$DW$976, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$976, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$977	.dwtag  DW_TAG_member
	.dwattr $C$DW$977, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$977, DW_AT_name("BladeSocketOffsetY")
	.dwattr $C$DW$977, DW_AT_TI_symbol_name("_BladeSocketOffsetY")
	.dwattr $C$DW$977, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$977, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$978	.dwtag  DW_TAG_member
	.dwattr $C$DW$978, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$978, DW_AT_name("BladeSocketAngle")
	.dwattr $C$DW$978, DW_AT_TI_symbol_name("_BladeSocketAngle")
	.dwattr $C$DW$978, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$978, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$979	.dwtag  DW_TAG_member
	.dwattr $C$DW$979, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$979, DW_AT_name("Revised")
	.dwattr $C$DW$979, DW_AT_TI_symbol_name("_Revised")
	.dwattr $C$DW$979, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$979, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$980	.dwtag  DW_TAG_member
	.dwattr $C$DW$980, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$980, DW_AT_name("BladeIndex")
	.dwattr $C$DW$980, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$980, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$980, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$981	.dwtag  DW_TAG_member
	.dwattr $C$DW$981, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$981, DW_AT_name("CtrModel")
	.dwattr $C$DW$981, DW_AT_TI_symbol_name("_CtrModel")
	.dwattr $C$DW$981, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$981, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$982	.dwtag  DW_TAG_member
	.dwattr $C$DW$982, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$982, DW_AT_name("SocketbDir")
	.dwattr $C$DW$982, DW_AT_TI_symbol_name("_SocketbDir")
	.dwattr $C$DW$982, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$982, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$110

$C$DW$T$117	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$117, DW_AT_name("Blade_Socket_Info_")
	.dwattr $C$DW$T$117, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$117, DW_AT_language(DW_LANG_C)


$C$DW$T$118	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$T$117)
	.dwattr $C$DW$T$118, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$118, DW_AT_byte_size(0x54)
$C$DW$983	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$983, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$118


$C$DW$T$116	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$116, DW_AT_name("_CutterParaInfo")
	.dwattr $C$DW$T$116, DW_AT_byte_size(0x3b8)
$C$DW$984	.dwtag  DW_TAG_member
	.dwattr $C$DW$984, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$984, DW_AT_name("MachinePara")
	.dwattr $C$DW$984, DW_AT_TI_symbol_name("_MachinePara")
	.dwattr $C$DW$984, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$984, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$985	.dwtag  DW_TAG_member
	.dwattr $C$DW$985, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$985, DW_AT_name("MotionPara")
	.dwattr $C$DW$985, DW_AT_TI_symbol_name("_MotionPara")
	.dwattr $C$DW$985, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$985, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$986	.dwtag  DW_TAG_member
	.dwattr $C$DW$986, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$986, DW_AT_name("DesignPara")
	.dwattr $C$DW$986, DW_AT_TI_symbol_name("_DesignPara")
	.dwattr $C$DW$986, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$986, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$987	.dwtag  DW_TAG_member
	.dwattr $C$DW$987, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$987, DW_AT_name("bSacc")
	.dwattr $C$DW$987, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$987, DW_AT_data_member_location[DW_OP_plus_uconst 0x27c]
	.dwattr $C$DW$987, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$988	.dwtag  DW_TAG_member
	.dwattr $C$DW$988, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$988, DW_AT_name("BladeCNT")
	.dwattr $C$DW$988, DW_AT_TI_symbol_name("_BladeCNT")
	.dwattr $C$DW$988, DW_AT_data_member_location[DW_OP_plus_uconst 0x27d]
	.dwattr $C$DW$988, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$989	.dwtag  DW_TAG_member
	.dwattr $C$DW$989, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$989, DW_AT_name("MaterialDepth")
	.dwattr $C$DW$989, DW_AT_TI_symbol_name("_MaterialDepth")
	.dwattr $C$DW$989, DW_AT_data_member_location[DW_OP_plus_uconst 0x27e]
	.dwattr $C$DW$989, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$990	.dwtag  DW_TAG_member
	.dwattr $C$DW$990, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$990, DW_AT_name("JianShuBianjie")
	.dwattr $C$DW$990, DW_AT_TI_symbol_name("_JianShuBianjie")
	.dwattr $C$DW$990, DW_AT_data_member_location[DW_OP_plus_uconst 0x280]
	.dwattr $C$DW$990, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$991	.dwtag  DW_TAG_member
	.dwattr $C$DW$991, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$991, DW_AT_name("GaoDu")
	.dwattr $C$DW$991, DW_AT_TI_symbol_name("_GaoDu")
	.dwattr $C$DW$991, DW_AT_data_member_location[DW_OP_plus_uconst 0x282]
	.dwattr $C$DW$991, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$992	.dwtag  DW_TAG_member
	.dwattr $C$DW$992, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$992, DW_AT_name("CurrentSpNum")
	.dwattr $C$DW$992, DW_AT_TI_symbol_name("_CurrentSpNum")
	.dwattr $C$DW$992, DW_AT_data_member_location[DW_OP_plus_uconst 0x284]
	.dwattr $C$DW$992, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$993	.dwtag  DW_TAG_member
	.dwattr $C$DW$993, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$993, DW_AT_name("CurrentSocket")
	.dwattr $C$DW$993, DW_AT_TI_symbol_name("_CurrentSocket")
	.dwattr $C$DW$993, DW_AT_data_member_location[DW_OP_plus_uconst 0x285]
	.dwattr $C$DW$993, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$994	.dwtag  DW_TAG_member
	.dwattr $C$DW$994, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$994, DW_AT_name("CurrentBladeIndex")
	.dwattr $C$DW$994, DW_AT_TI_symbol_name("_CurrentBladeIndex")
	.dwattr $C$DW$994, DW_AT_data_member_location[DW_OP_plus_uconst 0x286]
	.dwattr $C$DW$994, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$995	.dwtag  DW_TAG_member
	.dwattr $C$DW$995, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$995, DW_AT_name("CurrentBladeNum")
	.dwattr $C$DW$995, DW_AT_TI_symbol_name("_CurrentBladeNum")
	.dwattr $C$DW$995, DW_AT_data_member_location[DW_OP_plus_uconst 0x287]
	.dwattr $C$DW$995, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$996	.dwtag  DW_TAG_member
	.dwattr $C$DW$996, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$996, DW_AT_name("CurrentGrade")
	.dwattr $C$DW$996, DW_AT_TI_symbol_name("_CurrentGrade")
	.dwattr $C$DW$996, DW_AT_data_member_location[DW_OP_plus_uconst 0x288]
	.dwattr $C$DW$996, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$997	.dwtag  DW_TAG_member
	.dwattr $C$DW$997, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$997, DW_AT_name("bFindXYhome")
	.dwattr $C$DW$997, DW_AT_TI_symbol_name("_bFindXYhome")
	.dwattr $C$DW$997, DW_AT_data_member_location[DW_OP_plus_uconst 0x289]
	.dwattr $C$DW$997, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$998	.dwtag  DW_TAG_member
	.dwattr $C$DW$998, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$998, DW_AT_name("bFindZhome")
	.dwattr $C$DW$998, DW_AT_TI_symbol_name("_bFindZhome")
	.dwattr $C$DW$998, DW_AT_data_member_location[DW_OP_plus_uconst 0x28a]
	.dwattr $C$DW$998, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$999	.dwtag  DW_TAG_member
	.dwattr $C$DW$999, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$999, DW_AT_name("bFindUhome")
	.dwattr $C$DW$999, DW_AT_TI_symbol_name("_bFindUhome")
	.dwattr $C$DW$999, DW_AT_data_member_location[DW_OP_plus_uconst 0x28b]
	.dwattr $C$DW$999, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1000	.dwtag  DW_TAG_member
	.dwattr $C$DW$1000, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1000, DW_AT_name("Machine_model")
	.dwattr $C$DW$1000, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$1000, DW_AT_data_member_location[DW_OP_plus_uconst 0x28c]
	.dwattr $C$DW$1000, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1001	.dwtag  DW_TAG_member
	.dwattr $C$DW$1001, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1001, DW_AT_name("BaseZfactor")
	.dwattr $C$DW$1001, DW_AT_TI_symbol_name("_BaseZfactor")
	.dwattr $C$DW$1001, DW_AT_data_member_location[DW_OP_plus_uconst 0x28e]
	.dwattr $C$DW$1001, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1002	.dwtag  DW_TAG_member
	.dwattr $C$DW$1002, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$1002, DW_AT_name("ArcAgle")
	.dwattr $C$DW$1002, DW_AT_TI_symbol_name("_ArcAgle")
	.dwattr $C$DW$1002, DW_AT_data_member_location[DW_OP_plus_uconst 0x290]
	.dwattr $C$DW$1002, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1003	.dwtag  DW_TAG_member
	.dwattr $C$DW$1003, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$1003, DW_AT_name("FileMaxX")
	.dwattr $C$DW$1003, DW_AT_TI_symbol_name("_FileMaxX")
	.dwattr $C$DW$1003, DW_AT_data_member_location[DW_OP_plus_uconst 0x292]
	.dwattr $C$DW$1003, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1004	.dwtag  DW_TAG_member
	.dwattr $C$DW$1004, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$1004, DW_AT_name("FileMaxY")
	.dwattr $C$DW$1004, DW_AT_TI_symbol_name("_FileMaxY")
	.dwattr $C$DW$1004, DW_AT_data_member_location[DW_OP_plus_uconst 0x294]
	.dwattr $C$DW$1004, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1005	.dwtag  DW_TAG_member
	.dwattr $C$DW$1005, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$1005, DW_AT_name("FileMinX")
	.dwattr $C$DW$1005, DW_AT_TI_symbol_name("_FileMinX")
	.dwattr $C$DW$1005, DW_AT_data_member_location[DW_OP_plus_uconst 0x296]
	.dwattr $C$DW$1005, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1006	.dwtag  DW_TAG_member
	.dwattr $C$DW$1006, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$1006, DW_AT_name("FileMinY")
	.dwattr $C$DW$1006, DW_AT_TI_symbol_name("_FileMinY")
	.dwattr $C$DW$1006, DW_AT_data_member_location[DW_OP_plus_uconst 0x298]
	.dwattr $C$DW$1006, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1007	.dwtag  DW_TAG_member
	.dwattr $C$DW$1007, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$1007, DW_AT_name("ExpandPara")
	.dwattr $C$DW$1007, DW_AT_TI_symbol_name("_ExpandPara")
	.dwattr $C$DW$1007, DW_AT_data_member_location[DW_OP_plus_uconst 0x29a]
	.dwattr $C$DW$1007, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1008	.dwtag  DW_TAG_member
	.dwattr $C$DW$1008, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1008, DW_AT_name("SubPenIndex")
	.dwattr $C$DW$1008, DW_AT_TI_symbol_name("_SubPenIndex")
	.dwattr $C$DW$1008, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b2]
	.dwattr $C$DW$1008, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1009	.dwtag  DW_TAG_member
	.dwattr $C$DW$1009, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$1009, DW_AT_name("maxPenDownDepth")
	.dwattr $C$DW$1009, DW_AT_TI_symbol_name("_maxPenDownDepth")
	.dwattr $C$DW$1009, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b3]
	.dwattr $C$DW$1009, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$116

$C$DW$T$154	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$154, DW_AT_name("CutterParaInfo")
	.dwattr $C$DW$T$154, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$T$154, DW_AT_language(DW_LANG_C)


$C$DW$T$121	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$121, DW_AT_name("_DesignPara")
	.dwattr $C$DW$T$121, DW_AT_byte_size(0x246)
$C$DW$1010	.dwtag  DW_TAG_member
	.dwattr $C$DW$1010, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$1010, DW_AT_name("Socket_Info")
	.dwattr $C$DW$1010, DW_AT_TI_symbol_name("_Socket_Info")
	.dwattr $C$DW$1010, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1010, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1011	.dwtag  DW_TAG_member
	.dwattr $C$DW$1011, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$1011, DW_AT_name("Blade_Info")
	.dwattr $C$DW$1011, DW_AT_TI_symbol_name("_Blade_Info")
	.dwattr $C$DW$1011, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$1011, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1012	.dwtag  DW_TAG_member
	.dwattr $C$DW$1012, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1012, DW_AT_name("PlotLen")
	.dwattr $C$DW$1012, DW_AT_TI_symbol_name("_PlotLen")
	.dwattr $C$DW$1012, DW_AT_data_member_location[DW_OP_plus_uconst 0x238]
	.dwattr $C$DW$1012, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1013	.dwtag  DW_TAG_member
	.dwattr $C$DW$1013, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1013, DW_AT_name("PlotWide")
	.dwattr $C$DW$1013, DW_AT_TI_symbol_name("_PlotWide")
	.dwattr $C$DW$1013, DW_AT_data_member_location[DW_OP_plus_uconst 0x23a]
	.dwattr $C$DW$1013, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1014	.dwtag  DW_TAG_member
	.dwattr $C$DW$1014, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1014, DW_AT_name("OrgOffsetX")
	.dwattr $C$DW$1014, DW_AT_TI_symbol_name("_OrgOffsetX")
	.dwattr $C$DW$1014, DW_AT_data_member_location[DW_OP_plus_uconst 0x23c]
	.dwattr $C$DW$1014, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1015	.dwtag  DW_TAG_member
	.dwattr $C$DW$1015, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1015, DW_AT_name("OrgOffsetY")
	.dwattr $C$DW$1015, DW_AT_TI_symbol_name("_OrgOffsetY")
	.dwattr $C$DW$1015, DW_AT_data_member_location[DW_OP_plus_uconst 0x23e]
	.dwattr $C$DW$1015, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1016	.dwtag  DW_TAG_member
	.dwattr $C$DW$1016, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1016, DW_AT_name("CameraHigh")
	.dwattr $C$DW$1016, DW_AT_TI_symbol_name("_CameraHigh")
	.dwattr $C$DW$1016, DW_AT_data_member_location[DW_OP_plus_uconst 0x240]
	.dwattr $C$DW$1016, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1017	.dwtag  DW_TAG_member
	.dwattr $C$DW$1017, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1017, DW_AT_name("FlatUpDownSet")
	.dwattr $C$DW$1017, DW_AT_TI_symbol_name("_FlatUpDownSet")
	.dwattr $C$DW$1017, DW_AT_data_member_location[DW_OP_plus_uconst 0x242]
	.dwattr $C$DW$1017, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1018	.dwtag  DW_TAG_member
	.dwattr $C$DW$1018, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1018, DW_AT_name("bENVMODE")
	.dwattr $C$DW$1018, DW_AT_TI_symbol_name("_bENVMODE")
	.dwattr $C$DW$1018, DW_AT_data_member_location[DW_OP_plus_uconst 0x244]
	.dwattr $C$DW$1018, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$121

$C$DW$T$113	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$113, DW_AT_name("DESIGNPARA")
	.dwattr $C$DW$T$113, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$T$113, DW_AT_language(DW_LANG_C)


$C$DW$T$122	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$122, DW_AT_name("_MachinePara")
	.dwattr $C$DW$T$122, DW_AT_byte_size(0x12)
$C$DW$1019	.dwtag  DW_TAG_member
	.dwattr $C$DW$1019, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1019, DW_AT_name("Mach_Org_X")
	.dwattr $C$DW$1019, DW_AT_TI_symbol_name("_Mach_Org_X")
	.dwattr $C$DW$1019, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1019, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1020	.dwtag  DW_TAG_member
	.dwattr $C$DW$1020, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1020, DW_AT_name("Mach_Org_Y")
	.dwattr $C$DW$1020, DW_AT_TI_symbol_name("_Mach_Org_Y")
	.dwattr $C$DW$1020, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1020, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1021	.dwtag  DW_TAG_member
	.dwattr $C$DW$1021, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1021, DW_AT_name("XYfactor")
	.dwattr $C$DW$1021, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$1021, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1021, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1022	.dwtag  DW_TAG_member
	.dwattr $C$DW$1022, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1022, DW_AT_name("Xfactor")
	.dwattr $C$DW$1022, DW_AT_TI_symbol_name("_Xfactor")
	.dwattr $C$DW$1022, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1022, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1023	.dwtag  DW_TAG_member
	.dwattr $C$DW$1023, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1023, DW_AT_name("Yfactor")
	.dwattr $C$DW$1023, DW_AT_TI_symbol_name("_Yfactor")
	.dwattr $C$DW$1023, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1023, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1024	.dwtag  DW_TAG_member
	.dwattr $C$DW$1024, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1024, DW_AT_name("MachineLen")
	.dwattr $C$DW$1024, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$1024, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1024, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1025	.dwtag  DW_TAG_member
	.dwattr $C$DW$1025, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$1025, DW_AT_name("MachineWide")
	.dwattr $C$DW$1025, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$1025, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1025, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1026	.dwtag  DW_TAG_member
	.dwattr $C$DW$1026, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1026, DW_AT_name("verticalerror")
	.dwattr $C$DW$1026, DW_AT_TI_symbol_name("_verticalerror")
	.dwattr $C$DW$1026, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1026, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1027	.dwtag  DW_TAG_member
	.dwattr $C$DW$1027, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1027, DW_AT_name("PPT3OffsetX")
	.dwattr $C$DW$1027, DW_AT_TI_symbol_name("_PPT3OffsetX")
	.dwattr $C$DW$1027, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$1027, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1028	.dwtag  DW_TAG_member
	.dwattr $C$DW$1028, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1028, DW_AT_name("PPT3OffsetY")
	.dwattr $C$DW$1028, DW_AT_TI_symbol_name("_PPT3OffsetY")
	.dwattr $C$DW$1028, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1028, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$122

$C$DW$T$111	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$111, DW_AT_name("MACHINEPARA")
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$T$111, DW_AT_language(DW_LANG_C)


$C$DW$T$123	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$123, DW_AT_name("_MotionPara")
	.dwattr $C$DW$T$123, DW_AT_byte_size(0x24)
$C$DW$1029	.dwtag  DW_TAG_member
	.dwattr $C$DW$1029, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1029, DW_AT_name("MaxLineVel")
	.dwattr $C$DW$1029, DW_AT_TI_symbol_name("_MaxLineVel")
	.dwattr $C$DW$1029, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1029, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1030	.dwtag  DW_TAG_member
	.dwattr $C$DW$1030, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1030, DW_AT_name("TransLen")
	.dwattr $C$DW$1030, DW_AT_TI_symbol_name("_TransLen")
	.dwattr $C$DW$1030, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1030, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1031	.dwtag  DW_TAG_member
	.dwattr $C$DW$1031, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1031, DW_AT_name("TransVel")
	.dwattr $C$DW$1031, DW_AT_TI_symbol_name("_TransVel")
	.dwattr $C$DW$1031, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1031, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1032	.dwtag  DW_TAG_member
	.dwattr $C$DW$1032, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1032, DW_AT_name("TransT")
	.dwattr $C$DW$1032, DW_AT_TI_symbol_name("_TransT")
	.dwattr $C$DW$1032, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1032, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1033	.dwtag  DW_TAG_member
	.dwattr $C$DW$1033, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1033, DW_AT_name("MinLineVel")
	.dwattr $C$DW$1033, DW_AT_TI_symbol_name("_MinLineVel")
	.dwattr $C$DW$1033, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1033, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1034	.dwtag  DW_TAG_member
	.dwattr $C$DW$1034, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1034, DW_AT_name("RotateVel")
	.dwattr $C$DW$1034, DW_AT_TI_symbol_name("_RotateVel")
	.dwattr $C$DW$1034, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1034, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1035	.dwtag  DW_TAG_member
	.dwattr $C$DW$1035, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1035, DW_AT_name("Cutting_Vel")
	.dwattr $C$DW$1035, DW_AT_TI_symbol_name("_Cutting_Vel")
	.dwattr $C$DW$1035, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1035, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1036	.dwtag  DW_TAG_member
	.dwattr $C$DW$1036, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1036, DW_AT_name("UnCutting_Vel")
	.dwattr $C$DW$1036, DW_AT_TI_symbol_name("_UnCutting_Vel")
	.dwattr $C$DW$1036, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1036, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1037	.dwtag  DW_TAG_member
	.dwattr $C$DW$1037, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1037, DW_AT_name("Start_Vel")
	.dwattr $C$DW$1037, DW_AT_TI_symbol_name("_Start_Vel")
	.dwattr $C$DW$1037, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$1037, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1038	.dwtag  DW_TAG_member
	.dwattr $C$DW$1038, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1038, DW_AT_name("End_Vel")
	.dwattr $C$DW$1038, DW_AT_TI_symbol_name("_End_Vel")
	.dwattr $C$DW$1038, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$1038, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1039	.dwtag  DW_TAG_member
	.dwattr $C$DW$1039, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1039, DW_AT_name("Cutting_acc")
	.dwattr $C$DW$1039, DW_AT_TI_symbol_name("_Cutting_acc")
	.dwattr $C$DW$1039, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$1039, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1040	.dwtag  DW_TAG_member
	.dwattr $C$DW$1040, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1040, DW_AT_name("Empting_acc")
	.dwattr $C$DW$1040, DW_AT_TI_symbol_name("_Empting_acc")
	.dwattr $C$DW$1040, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$1040, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1041	.dwtag  DW_TAG_member
	.dwattr $C$DW$1041, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1041, DW_AT_name("racc")
	.dwattr $C$DW$1041, DW_AT_TI_symbol_name("_racc")
	.dwattr $C$DW$1041, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$1041, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1042	.dwtag  DW_TAG_member
	.dwattr $C$DW$1042, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1042, DW_AT_name("racc1")
	.dwattr $C$DW$1042, DW_AT_TI_symbol_name("_racc1")
	.dwattr $C$DW$1042, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$1042, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1043	.dwtag  DW_TAG_member
	.dwattr $C$DW$1043, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1043, DW_AT_name("MaxLineAcc")
	.dwattr $C$DW$1043, DW_AT_TI_symbol_name("_MaxLineAcc")
	.dwattr $C$DW$1043, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$1043, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1044	.dwtag  DW_TAG_member
	.dwattr $C$DW$1044, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1044, DW_AT_name("MaxabsAcc")
	.dwattr $C$DW$1044, DW_AT_TI_symbol_name("_MaxabsAcc")
	.dwattr $C$DW$1044, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$1044, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1045	.dwtag  DW_TAG_member
	.dwattr $C$DW$1045, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1045, DW_AT_name("MaxRotateAcc")
	.dwattr $C$DW$1045, DW_AT_TI_symbol_name("_MaxRotateAcc")
	.dwattr $C$DW$1045, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$1045, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1046	.dwtag  DW_TAG_member
	.dwattr $C$DW$1046, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1046, DW_AT_name("ResetAcc")
	.dwattr $C$DW$1046, DW_AT_TI_symbol_name("_ResetAcc")
	.dwattr $C$DW$1046, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$1046, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$123

$C$DW$T$112	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$112, DW_AT_name("MOTIONPARA")
	.dwattr $C$DW$T$112, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$T$112, DW_AT_language(DW_LANG_C)


$C$DW$T$128	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$128, DW_AT_name("_SpecialPara")
	.dwattr $C$DW$T$128, DW_AT_byte_size(0x3a)
$C$DW$1047	.dwtag  DW_TAG_member
	.dwattr $C$DW$1047, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1047, DW_AT_name("Machine_model")
	.dwattr $C$DW$1047, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$1047, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1047, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1048	.dwtag  DW_TAG_member
	.dwattr $C$DW$1048, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1048, DW_AT_name("Head_model")
	.dwattr $C$DW$1048, DW_AT_TI_symbol_name("_Head_model")
	.dwattr $C$DW$1048, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1048, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1049	.dwtag  DW_TAG_member
	.dwattr $C$DW$1049, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1049, DW_AT_name("unusebyte")
	.dwattr $C$DW$1049, DW_AT_TI_symbol_name("_unusebyte")
	.dwattr $C$DW$1049, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1049, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1050	.dwtag  DW_TAG_member
	.dwattr $C$DW$1050, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1050, DW_AT_name("MachineMaxWidth")
	.dwattr $C$DW$1050, DW_AT_TI_symbol_name("_MachineMaxWidth")
	.dwattr $C$DW$1050, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1050, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1051	.dwtag  DW_TAG_member
	.dwattr $C$DW$1051, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1051, DW_AT_name("MachineMaxLongth")
	.dwattr $C$DW$1051, DW_AT_TI_symbol_name("_MachineMaxLongth")
	.dwattr $C$DW$1051, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1051, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1052	.dwtag  DW_TAG_member
	.dwattr $C$DW$1052, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1052, DW_AT_name("FunControlWord")
	.dwattr $C$DW$1052, DW_AT_TI_symbol_name("_FunControlWord")
	.dwattr $C$DW$1052, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1052, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1053	.dwtag  DW_TAG_member
	.dwattr $C$DW$1053, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1053, DW_AT_name("FunControlWord1")
	.dwattr $C$DW$1053, DW_AT_TI_symbol_name("_FunControlWord1")
	.dwattr $C$DW$1053, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$1053, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1054	.dwtag  DW_TAG_member
	.dwattr $C$DW$1054, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1054, DW_AT_name("FunControlWord2")
	.dwattr $C$DW$1054, DW_AT_TI_symbol_name("_FunControlWord2")
	.dwattr $C$DW$1054, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1054, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1055	.dwtag  DW_TAG_member
	.dwattr $C$DW$1055, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1055, DW_AT_name("XYfactor")
	.dwattr $C$DW$1055, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$1055, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1055, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1056	.dwtag  DW_TAG_member
	.dwattr $C$DW$1056, DW_AT_type(*$C$DW$T$125)
	.dwattr $C$DW$1056, DW_AT_name("version")
	.dwattr $C$DW$1056, DW_AT_TI_symbol_name("_version")
	.dwattr $C$DW$1056, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1056, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1057	.dwtag  DW_TAG_member
	.dwattr $C$DW$1057, DW_AT_type(*$C$DW$T$126)
	.dwattr $C$DW$1057, DW_AT_name("MachineName")
	.dwattr $C$DW$1057, DW_AT_TI_symbol_name("_MachineName")
	.dwattr $C$DW$1057, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$1057, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1058	.dwtag  DW_TAG_member
	.dwattr $C$DW$1058, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1058, DW_AT_name("funcword1")
	.dwattr $C$DW$1058, DW_AT_TI_symbol_name("_funcword1")
	.dwattr $C$DW$1058, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$1058, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1059	.dwtag  DW_TAG_member
	.dwattr $C$DW$1059, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1059, DW_AT_name("funcword2")
	.dwattr $C$DW$1059, DW_AT_TI_symbol_name("_funcword2")
	.dwattr $C$DW$1059, DW_AT_data_member_location[DW_OP_plus_uconst 0x2f]
	.dwattr $C$DW$1059, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1060	.dwtag  DW_TAG_member
	.dwattr $C$DW$1060, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1060, DW_AT_name("funcword3")
	.dwattr $C$DW$1060, DW_AT_TI_symbol_name("_funcword3")
	.dwattr $C$DW$1060, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$1060, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1061	.dwtag  DW_TAG_member
	.dwattr $C$DW$1061, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$1061, DW_AT_name("socketmodel")
	.dwattr $C$DW$1061, DW_AT_TI_symbol_name("_socketmodel")
	.dwattr $C$DW$1061, DW_AT_data_member_location[DW_OP_plus_uconst 0x31]
	.dwattr $C$DW$1061, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1062	.dwtag  DW_TAG_member
	.dwattr $C$DW$1062, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$1062, DW_AT_name("MachineHeadCnt")
	.dwattr $C$DW$1062, DW_AT_TI_symbol_name("_MachineHeadCnt")
	.dwattr $C$DW$1062, DW_AT_data_member_location[DW_OP_plus_uconst 0x38]
	.dwattr $C$DW$1062, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$128

$C$DW$T$156	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$156, DW_AT_name("SPECIALPARA")
	.dwattr $C$DW$T$156, DW_AT_type(*$C$DW$T$128)
	.dwattr $C$DW$T$156, DW_AT_language(DW_LANG_C)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")


$C$DW$T$166	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$166, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$166

$C$DW$T$167	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$167, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$T$167, DW_AT_address_class(0x20)

$C$DW$T$168	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$168, DW_AT_name("timeCallback_x")
	.dwattr $C$DW$T$168, DW_AT_type(*$C$DW$T$167)
	.dwattr $C$DW$T$168, DW_AT_language(DW_LANG_C)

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

$C$DW$T$74	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$74, DW_AT_name("Uint_8")
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$74, DW_AT_language(DW_LANG_C)

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$81	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$81, DW_AT_name("I16")
	.dwattr $C$DW$T$81, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$81, DW_AT_language(DW_LANG_C)

$C$DW$1063	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1063, DW_AT_type(*$C$DW$T$81)

$C$DW$T$185	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$185, DW_AT_type(*$C$DW$1063)


$C$DW$T$115	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$115, DW_AT_byte_size(0x04)
$C$DW$1064	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1064, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$115

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$157	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$157, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$157, DW_AT_language(DW_LANG_C)

$C$DW$T$169	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$169, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$169, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$T$169, DW_AT_language(DW_LANG_C)

$C$DW$T$158	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$158, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$158, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$T$158, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)


$C$DW$T$109	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$109, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$109, DW_AT_byte_size(0x02)
$C$DW$1065	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1065, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$109


$C$DW$T$127	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$127, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$127, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$127, DW_AT_byte_size(0x07)
$C$DW$1066	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1066, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$127

$C$DW$T$161	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$161, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$161, DW_AT_address_class(0x20)


$C$DW$T$222	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$222, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$222, DW_AT_language(DW_LANG_C)
$C$DW$1067	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$222

$C$DW$1068	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1068, DW_AT_type(*$C$DW$T$10)

$C$DW$T$223	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$223, DW_AT_type(*$C$DW$1068)


$C$DW$T$224	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$224, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$224, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$224, DW_AT_byte_size(0x04)
$C$DW$1069	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1069, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$224

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$79	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$79, DW_AT_name("U16")
	.dwattr $C$DW$T$79, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$79, DW_AT_language(DW_LANG_C)

$C$DW$T$205	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$205, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$T$205, DW_AT_address_class(0x20)

$C$DW$T$42	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$42, DW_AT_name("Uint16")
	.dwattr $C$DW$T$42, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$42, DW_AT_language(DW_LANG_C)


$C$DW$T$68	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$T$68, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x08)
$C$DW$1070	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1070, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$68

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("Uint_16")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$114	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$114, DW_AT_byte_size(0x118)
$C$DW$1071	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1071, DW_AT_upper_bound(0x117)

	.dwendtag $C$DW$T$114

$C$DW$T$80	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$80, DW_AT_name("u16")
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("I32")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)

$C$DW$T$210	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$210, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$210, DW_AT_address_class(0x20)

$C$DW$1072	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1072, DW_AT_type(*$C$DW$T$12)

$C$DW$T$235	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$235, DW_AT_type(*$C$DW$1072)


$C$DW$T$236	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$236, DW_AT_type(*$C$DW$T$235)
	.dwattr $C$DW$T$236, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$236, DW_AT_byte_size(0x1e)
$C$DW$1073	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1073, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$236

$C$DW$T$77	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$77, DW_AT_name("int_32")
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$77, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$76	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$76, DW_AT_name("U32")
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$76, DW_AT_language(DW_LANG_C)

$C$DW$T$44	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$44, DW_AT_name("Uint32")
	.dwattr $C$DW$T$44, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$44, DW_AT_language(DW_LANG_C)

$C$DW$T$75	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$75, DW_AT_name("Uint_32")
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$75, DW_AT_language(DW_LANG_C)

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

$C$DW$T$78	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$78, DW_AT_name("F32")
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$78, DW_AT_language(DW_LANG_C)

$C$DW$T$181	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$181, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$T$181, DW_AT_address_class(0x20)

$C$DW$T$187	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$187, DW_AT_name("f32")
	.dwattr $C$DW$T$187, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$187, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)


$C$DW$T$125	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$125, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$125, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$125, DW_AT_byte_size(0x0f)
$C$DW$1074	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1074, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$125


$C$DW$T$126	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$126, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$126, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$126, DW_AT_byte_size(0x11)
$C$DW$1075	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1075, DW_AT_upper_bound(0x10)

	.dwendtag $C$DW$T$126

$C$DW$T$172	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$172, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$172, DW_AT_address_class(0x20)

$C$DW$1076	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$1076, DW_AT_type(*$C$DW$T$5)

$C$DW$T$175	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$175, DW_AT_type(*$C$DW$1076)

$C$DW$T$176	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$176, DW_AT_type(*$C$DW$T$175)
	.dwattr $C$DW$T$176, DW_AT_address_class(0x20)


$C$DW$T$129	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$129, DW_AT_name("_headparablock")
	.dwattr $C$DW$T$129, DW_AT_byte_size(0x10)
$C$DW$1077	.dwtag  DW_TAG_member
	.dwattr $C$DW$1077, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1077, DW_AT_name("HPtoEncoder")
	.dwattr $C$DW$1077, DW_AT_TI_symbol_name("_HPtoEncoder")
	.dwattr $C$DW$1077, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1077, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1078	.dwtag  DW_TAG_member
	.dwattr $C$DW$1078, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1078, DW_AT_name("RPtoEncoder")
	.dwattr $C$DW$1078, DW_AT_TI_symbol_name("_RPtoEncoder")
	.dwattr $C$DW$1078, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1078, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1079	.dwtag  DW_TAG_member
	.dwattr $C$DW$1079, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1079, DW_AT_name("ufactor")
	.dwattr $C$DW$1079, DW_AT_TI_symbol_name("_ufactor")
	.dwattr $C$DW$1079, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1079, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1080	.dwtag  DW_TAG_member
	.dwattr $C$DW$1080, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1080, DW_AT_name("zfactor")
	.dwattr $C$DW$1080, DW_AT_TI_symbol_name("_zfactor")
	.dwattr $C$DW$1080, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1080, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1081	.dwtag  DW_TAG_member
	.dwattr $C$DW$1081, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1081, DW_AT_name("ZRotate")
	.dwattr $C$DW$1081, DW_AT_TI_symbol_name("_ZRotate")
	.dwattr $C$DW$1081, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1081, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1082	.dwtag  DW_TAG_member
	.dwattr $C$DW$1082, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1082, DW_AT_name("HighVel")
	.dwattr $C$DW$1082, DW_AT_TI_symbol_name("_HighVel")
	.dwattr $C$DW$1082, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$1082, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1083	.dwtag  DW_TAG_member
	.dwattr $C$DW$1083, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1083, DW_AT_name("zRotateVel")
	.dwattr $C$DW$1083, DW_AT_TI_symbol_name("_zRotateVel")
	.dwattr $C$DW$1083, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$1083, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1084	.dwtag  DW_TAG_member
	.dwattr $C$DW$1084, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1084, DW_AT_name("MaxHighAcc")
	.dwattr $C$DW$1084, DW_AT_TI_symbol_name("_MaxHighAcc")
	.dwattr $C$DW$1084, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$1084, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$129

$C$DW$T$253	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$253, DW_AT_name("_HeadPara")
	.dwattr $C$DW$T$253, DW_AT_type(*$C$DW$T$129)
	.dwattr $C$DW$T$253, DW_AT_language(DW_LANG_C)


$C$DW$T$254	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$254, DW_AT_type(*$C$DW$T$253)
	.dwattr $C$DW$T$254, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$254, DW_AT_byte_size(0x40)
$C$DW$1085	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$1085, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$254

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

$C$DW$1086	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1086, DW_AT_name("AL")
	.dwattr $C$DW$1086, DW_AT_location[DW_OP_reg0]

$C$DW$1087	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1087, DW_AT_name("AH")
	.dwattr $C$DW$1087, DW_AT_location[DW_OP_reg1]

$C$DW$1088	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1088, DW_AT_name("PL")
	.dwattr $C$DW$1088, DW_AT_location[DW_OP_reg2]

$C$DW$1089	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1089, DW_AT_name("PH")
	.dwattr $C$DW$1089, DW_AT_location[DW_OP_reg3]

$C$DW$1090	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1090, DW_AT_name("SP")
	.dwattr $C$DW$1090, DW_AT_location[DW_OP_reg20]

$C$DW$1091	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1091, DW_AT_name("XT")
	.dwattr $C$DW$1091, DW_AT_location[DW_OP_reg21]

$C$DW$1092	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1092, DW_AT_name("T")
	.dwattr $C$DW$1092, DW_AT_location[DW_OP_reg22]

$C$DW$1093	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1093, DW_AT_name("ST0")
	.dwattr $C$DW$1093, DW_AT_location[DW_OP_reg23]

$C$DW$1094	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1094, DW_AT_name("ST1")
	.dwattr $C$DW$1094, DW_AT_location[DW_OP_reg24]

$C$DW$1095	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1095, DW_AT_name("PC")
	.dwattr $C$DW$1095, DW_AT_location[DW_OP_reg25]

$C$DW$1096	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1096, DW_AT_name("RPC")
	.dwattr $C$DW$1096, DW_AT_location[DW_OP_reg26]

$C$DW$1097	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1097, DW_AT_name("FP")
	.dwattr $C$DW$1097, DW_AT_location[DW_OP_reg28]

$C$DW$1098	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1098, DW_AT_name("DP")
	.dwattr $C$DW$1098, DW_AT_location[DW_OP_reg29]

$C$DW$1099	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1099, DW_AT_name("SXM")
	.dwattr $C$DW$1099, DW_AT_location[DW_OP_reg30]

$C$DW$1100	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1100, DW_AT_name("PM")
	.dwattr $C$DW$1100, DW_AT_location[DW_OP_reg31]

$C$DW$1101	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1101, DW_AT_name("OVM")
	.dwattr $C$DW$1101, DW_AT_location[DW_OP_regx 0x20]

$C$DW$1102	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1102, DW_AT_name("PAGE0")
	.dwattr $C$DW$1102, DW_AT_location[DW_OP_regx 0x21]

$C$DW$1103	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1103, DW_AT_name("AMODE")
	.dwattr $C$DW$1103, DW_AT_location[DW_OP_regx 0x22]

$C$DW$1104	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1104, DW_AT_name("INTM")
	.dwattr $C$DW$1104, DW_AT_location[DW_OP_regx 0x23]

$C$DW$1105	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1105, DW_AT_name("IFR")
	.dwattr $C$DW$1105, DW_AT_location[DW_OP_regx 0x24]

$C$DW$1106	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1106, DW_AT_name("IER")
	.dwattr $C$DW$1106, DW_AT_location[DW_OP_regx 0x25]

$C$DW$1107	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1107, DW_AT_name("V")
	.dwattr $C$DW$1107, DW_AT_location[DW_OP_regx 0x26]

$C$DW$1108	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1108, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$1108, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$1109	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1109, DW_AT_name("VOL")
	.dwattr $C$DW$1109, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$1110	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1110, DW_AT_name("AR0")
	.dwattr $C$DW$1110, DW_AT_location[DW_OP_reg4]

$C$DW$1111	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1111, DW_AT_name("XAR0")
	.dwattr $C$DW$1111, DW_AT_location[DW_OP_reg5]

$C$DW$1112	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1112, DW_AT_name("AR1")
	.dwattr $C$DW$1112, DW_AT_location[DW_OP_reg6]

$C$DW$1113	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1113, DW_AT_name("XAR1")
	.dwattr $C$DW$1113, DW_AT_location[DW_OP_reg7]

$C$DW$1114	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1114, DW_AT_name("AR2")
	.dwattr $C$DW$1114, DW_AT_location[DW_OP_reg8]

$C$DW$1115	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1115, DW_AT_name("XAR2")
	.dwattr $C$DW$1115, DW_AT_location[DW_OP_reg9]

$C$DW$1116	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1116, DW_AT_name("AR3")
	.dwattr $C$DW$1116, DW_AT_location[DW_OP_reg10]

$C$DW$1117	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1117, DW_AT_name("XAR3")
	.dwattr $C$DW$1117, DW_AT_location[DW_OP_reg11]

$C$DW$1118	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1118, DW_AT_name("AR4")
	.dwattr $C$DW$1118, DW_AT_location[DW_OP_reg12]

$C$DW$1119	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1119, DW_AT_name("XAR4")
	.dwattr $C$DW$1119, DW_AT_location[DW_OP_reg13]

$C$DW$1120	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1120, DW_AT_name("AR5")
	.dwattr $C$DW$1120, DW_AT_location[DW_OP_reg14]

$C$DW$1121	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1121, DW_AT_name("XAR5")
	.dwattr $C$DW$1121, DW_AT_location[DW_OP_reg15]

$C$DW$1122	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1122, DW_AT_name("AR6")
	.dwattr $C$DW$1122, DW_AT_location[DW_OP_reg16]

$C$DW$1123	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1123, DW_AT_name("XAR6")
	.dwattr $C$DW$1123, DW_AT_location[DW_OP_reg17]

$C$DW$1124	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1124, DW_AT_name("AR7")
	.dwattr $C$DW$1124, DW_AT_location[DW_OP_reg18]

$C$DW$1125	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1125, DW_AT_name("XAR7")
	.dwattr $C$DW$1125, DW_AT_location[DW_OP_reg19]

$C$DW$1126	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1126, DW_AT_name("R0HL")
	.dwattr $C$DW$1126, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$1127	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1127, DW_AT_name("R0H")
	.dwattr $C$DW$1127, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$1128	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1128, DW_AT_name("R1HL")
	.dwattr $C$DW$1128, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$1129	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1129, DW_AT_name("R1H")
	.dwattr $C$DW$1129, DW_AT_location[DW_OP_regx 0x30]

$C$DW$1130	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1130, DW_AT_name("R2HL")
	.dwattr $C$DW$1130, DW_AT_location[DW_OP_regx 0x33]

$C$DW$1131	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1131, DW_AT_name("R2H")
	.dwattr $C$DW$1131, DW_AT_location[DW_OP_regx 0x34]

$C$DW$1132	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1132, DW_AT_name("R3HL")
	.dwattr $C$DW$1132, DW_AT_location[DW_OP_regx 0x37]

$C$DW$1133	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1133, DW_AT_name("R3H")
	.dwattr $C$DW$1133, DW_AT_location[DW_OP_regx 0x38]

$C$DW$1134	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1134, DW_AT_name("R4HL")
	.dwattr $C$DW$1134, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$1135	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1135, DW_AT_name("R4H")
	.dwattr $C$DW$1135, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$1136	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1136, DW_AT_name("R5HL")
	.dwattr $C$DW$1136, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$1137	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1137, DW_AT_name("R5H")
	.dwattr $C$DW$1137, DW_AT_location[DW_OP_regx 0x40]

$C$DW$1138	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1138, DW_AT_name("R6HL")
	.dwattr $C$DW$1138, DW_AT_location[DW_OP_regx 0x43]

$C$DW$1139	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1139, DW_AT_name("R6H")
	.dwattr $C$DW$1139, DW_AT_location[DW_OP_regx 0x44]

$C$DW$1140	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1140, DW_AT_name("R7HL")
	.dwattr $C$DW$1140, DW_AT_location[DW_OP_regx 0x47]

$C$DW$1141	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1141, DW_AT_name("R7H")
	.dwattr $C$DW$1141, DW_AT_location[DW_OP_regx 0x48]

$C$DW$1142	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1142, DW_AT_name("RBL")
	.dwattr $C$DW$1142, DW_AT_location[DW_OP_regx 0x49]

$C$DW$1143	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1143, DW_AT_name("RB")
	.dwattr $C$DW$1143, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$1144	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1144, DW_AT_name("STFL")
	.dwattr $C$DW$1144, DW_AT_location[DW_OP_regx 0x27]

$C$DW$1145	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1145, DW_AT_name("STF")
	.dwattr $C$DW$1145, DW_AT_location[DW_OP_regx 0x28]

$C$DW$1146	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1146, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$1146, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

