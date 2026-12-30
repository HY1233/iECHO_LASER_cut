;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("../app.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bUpdate_Enable+0,32
	.bits	0,16			; _bUpdate_Enable @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnSpiErrRead+0,32
	.bits	0,16			; _bEnSpiErrRead @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_keypara+0,32
	.bits	90,16			; _keypara @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_canopendata+0,32
	.bits	90,16			; _canopendata @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Sem_Flg+0,32
	.bits	0,32			; _Sem_Flg @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("EventWriteFpga")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_EventWriteFpga")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("ResetToBootLoad")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_ResetToBootLoad")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
	.dwendtag $C$DW$2


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("CutterMainApp")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_CutterMainApp")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$3


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("App_CanOPenRep")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_App_CanOPenRep")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
$C$DW$6	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$6, DW_AT_type(*$C$DW$T$25)

	.dwendtag $C$DW$5


$C$DW$7	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$7, DW_AT_name("DebugTrap")
	.dwattr $C$DW$7, DW_AT_TI_symbol_name("_DebugTrap")
	.dwattr $C$DW$7, DW_AT_declaration
	.dwattr $C$DW$7, DW_AT_external
$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$10)

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$7


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("HpglEncode_TSK")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_HpglEncode_TSK")
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$10


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("EventReadFpga")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_EventReadFpga")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
	.dwendtag $C$DW$12


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("ScaCmdRepandGetKey")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_ScaCmdRepandGetKey")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
	.dwendtag $C$DW$13


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("PathMotionEnCode")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_PathMotionEnCode")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$14


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("display_scib")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_display_scib")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
	.dwendtag $C$DW$16


$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("WriteErrorcodeBuftoEEropm")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_WriteErrorcodeBuftoEEropm")
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external
	.dwendtag $C$DW$17


$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("OffsetOrginSave_Write")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_OffsetOrginSave_Write")
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external
	.dwendtag $C$DW$18


$C$DW$19	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$19, DW_AT_name("ParaWriteWithEEprom")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_ParaWriteWithEEprom")
	.dwattr $C$DW$19, DW_AT_declaration
	.dwattr $C$DW$19, DW_AT_external
	.dwendtag $C$DW$19


$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("ExternalDataBufToEEprom")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_ExternalDataBufToEEprom")
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external
	.dwendtag $C$DW$20


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("ReadAllMotorErrorCode")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_ReadAllMotorErrorCode")
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$21


$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("WriteNvaPressure")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_WriteNvaPressure")
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external
	.dwendtag $C$DW$23


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("TSK_yield_TSK_RUN")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_TSK_yield_TSK_RUN")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
	.dwendtag $C$DW$24


$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("OSStatInit")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_OSStatInit")
	.dwattr $C$DW$25, DW_AT_declaration
	.dwattr $C$DW$25, DW_AT_external
	.dwendtag $C$DW$25


$C$DW$26	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$26, DW_AT_name("OSStart")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_OSStart")
	.dwattr $C$DW$26, DW_AT_declaration
	.dwattr $C$DW$26, DW_AT_external
	.dwendtag $C$DW$26


$C$DW$27	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$27, DW_AT_name("BSP_Init")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_BSP_Init")
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external
	.dwendtag $C$DW$27


$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$53)

	.dwendtag $C$DW$28


$C$DW$30	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$30, DW_AT_name("BSP_Tick_Init")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_BSP_Tick_Init")
	.dwattr $C$DW$30, DW_AT_declaration
	.dwattr $C$DW$30, DW_AT_external
	.dwendtag $C$DW$30


$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("OSTaskNameSet")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_OSTaskNameSet")
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external
$C$DW$32	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$19)

$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$35)

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$35)

	.dwendtag $C$DW$31


$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("OS_CPU_SR_Restore")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_OS_CPU_SR_Restore")
	.dwattr $C$DW$35, DW_AT_declaration
	.dwattr $C$DW$35, DW_AT_external
$C$DW$36	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$41)

	.dwendtag $C$DW$35


$C$DW$37	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$37, DW_AT_name("OSSchedLock")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_OSSchedLock")
	.dwattr $C$DW$37, DW_AT_declaration
	.dwattr $C$DW$37, DW_AT_external
	.dwendtag $C$DW$37


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("OSInit")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_OSInit")
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("OSSchedUnlock")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_OSSchedUnlock")
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
	.dwendtag $C$DW$39


$C$DW$40	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$40, DW_AT_name("PIE_Interrupt_Start")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_PIE_Interrupt_Start")
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external
	.dwendtag $C$DW$40


$C$DW$41	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$41, DW_AT_name("ssprintf")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$41, DW_AT_declaration
	.dwattr $C$DW$41, DW_AT_external
$C$DW$42	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$60)

$C$DW$43	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$41


$C$DW$44	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$44, DW_AT_name("MtimeDispatch")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_MtimeDispatch")
	.dwattr $C$DW$44, DW_AT_declaration
	.dwattr $C$DW$44, DW_AT_external
	.dwendtag $C$DW$44


$C$DW$45	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$45, DW_AT_name("CalculateStkUsed")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_CalculateStkUsed")
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external
	.dwendtag $C$DW$45


$C$DW$46	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$46, DW_AT_name("OSprintf")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_OSprintf")
	.dwattr $C$DW$46, DW_AT_declaration
	.dwattr $C$DW$46, DW_AT_external
$C$DW$47	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$60)

$C$DW$48	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$46


$C$DW$49	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$49, DW_AT_name("KeyResponse")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_KeyResponse")
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external
	.dwendtag $C$DW$49


$C$DW$50	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$50, DW_AT_name("KoryComm_ini")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_KoryComm_ini")
	.dwattr $C$DW$50, DW_AT_declaration
	.dwattr $C$DW$50, DW_AT_external
	.dwendtag $C$DW$50

$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("bNeedSavePara")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_bNeedSavePara")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$51, DW_AT_declaration
	.dwattr $C$DW$51, DW_AT_external

$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("bCanOpenStart")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_bCanOpenStart")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$52, DW_AT_declaration
	.dwattr $C$DW$52, DW_AT_external

$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("bSetFpga")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_bSetFpga")
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$53, DW_AT_declaration
	.dwattr $C$DW$53, DW_AT_external

$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("bStackDisp")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_bStackDisp")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$54, DW_AT_declaration
	.dwattr $C$DW$54, DW_AT_external


$C$DW$55	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$55, DW_AT_name("OS_CPU_SR_Save")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_OS_CPU_SR_Save")
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$55, DW_AT_declaration
	.dwattr $C$DW$55, DW_AT_external
	.dwendtag $C$DW$55


$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("DspKeyRep")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_DspKeyRep")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_declaration
	.dwattr $C$DW$56, DW_AT_external
	.dwendtag $C$DW$56

$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("OSCPUUsage")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_OSCPUUsage")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$57, DW_AT_declaration
	.dwattr $C$DW$57, DW_AT_external

$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("bSpecialParaWrite")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_bSpecialParaWrite")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external

$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("dspstatus")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_dspstatus")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_declaration
	.dwattr $C$DW$59, DW_AT_external

	.global	_bUpdate_Enable
_bUpdate_Enable:	.usect	".ebss",1,1,0
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("bUpdate_Enable")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_bUpdate_Enable")
	.dwattr $C$DW$60, DW_AT_location[DW_OP_addr _bUpdate_Enable]
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_external

$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("bThereAssistantThread")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_bThereAssistantThread")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("MotorsFlags")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_MotorsFlags")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external

	.global	_bEnSpiErrRead
_bEnSpiErrRead:	.usect	".ebss",1,1,0
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("bEnSpiErrRead")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_bEnSpiErrRead")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_addr _bEnSpiErrRead]
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$63, DW_AT_external

$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("UserReadBit")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_UserReadBit")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$64, DW_AT_declaration
	.dwattr $C$DW$64, DW_AT_external

$C$DW$65	.dwtag  DW_TAG_variable
	.dwattr $C$DW$65, DW_AT_name("bErrSave")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_bErrSave")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$65, DW_AT_declaration
	.dwattr $C$DW$65, DW_AT_external

	.global	_keypara
_keypara:	.usect	".ebss",1,1,0
$C$DW$66	.dwtag  DW_TAG_variable
	.dwattr $C$DW$66, DW_AT_name("keypara")
	.dwattr $C$DW$66, DW_AT_TI_symbol_name("_keypara")
	.dwattr $C$DW$66, DW_AT_location[DW_OP_addr _keypara]
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$66, DW_AT_external

$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("bShowInfo")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_bShowInfo")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$67, DW_AT_declaration
	.dwattr $C$DW$67, DW_AT_external

$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("bStackshow")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_bStackshow")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$68, DW_AT_declaration
	.dwattr $C$DW$68, DW_AT_external

	.global	_canopendata
_canopendata:	.usect	".ebss",1,1,0
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("canopendata")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_canopendata")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_addr _canopendata]
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$69, DW_AT_external

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("CBoardErrorCode")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_CBoardErrorCode")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$70, DW_AT_declaration
	.dwattr $C$DW$70, DW_AT_external


$C$DW$71	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$71, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external
	.dwendtag $C$DW$71


$C$DW$72	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$72, DW_AT_name("GetCBoardData_tsk")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_GetCBoardData_tsk")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$72, DW_AT_declaration
	.dwattr $C$DW$72, DW_AT_external
$C$DW$73	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$10)

$C$DW$74	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$104)

	.dwendtag $C$DW$72


$C$DW$75	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$75, DW_AT_name("UncodeZipfile_Frame_Thread")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_UncodeZipfile_Frame_Thread")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$75, DW_AT_declaration
	.dwattr $C$DW$75, DW_AT_external
	.dwendtag $C$DW$75


$C$DW$76	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$76, DW_AT_name("OSTaskResume")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_OSTaskResume")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external
$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$19)

	.dwendtag $C$DW$76


$C$DW$78	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$78, DW_AT_name("MSetAlarm")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_MSetAlarm")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$78, DW_AT_declaration
	.dwattr $C$DW$78, DW_AT_external
$C$DW$79	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$50)

$C$DW$80	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$82)

$C$DW$81	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$82)

$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$51)

	.dwendtag $C$DW$78


$C$DW$83	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$83, DW_AT_name("OSTaskSuspend")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_OSTaskSuspend")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$83, DW_AT_declaration
	.dwattr $C$DW$83, DW_AT_external
$C$DW$84	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$19)

	.dwendtag $C$DW$83


$C$DW$85	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$85, DW_AT_name("ReadFpga_LogicData")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_ReadFpga_LogicData")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$85, DW_AT_declaration
	.dwattr $C$DW$85, DW_AT_external
	.dwendtag $C$DW$85


$C$DW$86	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$86, DW_AT_name("OSTaskCreateExt")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_OSTaskCreateExt")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$86, DW_AT_declaration
	.dwattr $C$DW$86, DW_AT_external
$C$DW$87	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$45)

$C$DW$88	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$3)

$C$DW$89	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$29)

$C$DW$90	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$19)

$C$DW$91	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$20)

$C$DW$92	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$29)

$C$DW$93	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$24)

$C$DW$94	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$3)

$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$20)

	.dwendtag $C$DW$86

	.global	_CBoard_Box
_CBoard_Box:	.usect	".ebss",2,1,1
$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("CBoard_Box")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_CBoard_Box")
	.dwattr $C$DW$96, DW_AT_location[DW_OP_addr _CBoard_Box]
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$96, DW_AT_external

	.global	_PCCmdBox
_PCCmdBox:	.usect	".ebss",2,1,1
$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("PCCmdBox")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_PCCmdBox")
	.dwattr $C$DW$97, DW_AT_location[DW_OP_addr _PCCmdBox]
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$97, DW_AT_external

	.global	__485RevSem
__485RevSem:	.usect	".ebss",2,1,1
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("_485RevSem")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("__485RevSem")
	.dwattr $C$DW$98, DW_AT_location[DW_OP_addr __485RevSem]
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$98, DW_AT_external

	.global	_Sem_Flg
_Sem_Flg:	.usect	".ebss",2,1,1
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("Sem_Flg")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_Sem_Flg")
	.dwattr $C$DW$99, DW_AT_location[DW_OP_addr _Sem_Flg]
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$99, DW_AT_external

	.global	_CcomFinishSem
_CcomFinishSem:	.usect	".ebss",2,1,1
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("CcomFinishSem")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_CcomFinishSem")
	.dwattr $C$DW$100, DW_AT_location[DW_OP_addr _CcomFinishSem]
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$100, DW_AT_external


$C$DW$101	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$101, DW_AT_name("OSSemCreate")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_OSSemCreate")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$101, DW_AT_declaration
	.dwattr $C$DW$101, DW_AT_external
$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$20)

	.dwendtag $C$DW$101


$C$DW$103	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$103, DW_AT_name("OSFlagCreate")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_OSFlagCreate")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$103, DW_AT_declaration
	.dwattr $C$DW$103, DW_AT_external
$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$25)

$C$DW$105	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$35)

	.dwendtag $C$DW$103

$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("OSIdleCtrMax")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_OSIdleCtrMax")
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$106, DW_AT_declaration
	.dwattr $C$DW$106, DW_AT_external


$C$DW$107	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$107, DW_AT_name("OSMboxCreate")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_OSMboxCreate")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$107, DW_AT_declaration
	.dwattr $C$DW$107, DW_AT_external
$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$107


$C$DW$109	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$109, DW_AT_name("OSMboxPend")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_OSMboxPend")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$109, DW_AT_declaration
	.dwattr $C$DW$109, DW_AT_external
$C$DW$110	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$32)

$C$DW$111	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$24)

$C$DW$112	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$35)

	.dwendtag $C$DW$109


$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("OSFlagPend")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_OSFlagPend")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$113, DW_AT_declaration
	.dwattr $C$DW$113, DW_AT_external
$C$DW$114	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$108)

$C$DW$115	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$25)

$C$DW$116	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$19)

$C$DW$117	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$24)

$C$DW$118	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$35)

	.dwendtag $C$DW$113

	.global	_AppTaskObjSem
_AppTaskObjSem:	.usect	".ebss",2,1,1
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("AppTaskObjSem")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_AppTaskObjSem")
	.dwattr $C$DW$119, DW_AT_location[DW_OP_addr _AppTaskObjSem]
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$119, DW_AT_external


$C$DW$120	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$120, DW_AT_name("ramchk")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_ramchk")
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$120, DW_AT_declaration
	.dwattr $C$DW$120, DW_AT_external
	.dwendtag $C$DW$120

$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("OSTCBPrioTbl")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_OSTCBPrioTbl")
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$121, DW_AT_declaration
	.dwattr $C$DW$121, DW_AT_external

	.global	_Start_WRFPGAStack
_Start_WRFPGAStack:	.usect	"OS_Stack",768,1,0
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("Start_WRFPGAStack")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_Start_WRFPGAStack")
	.dwattr $C$DW$122, DW_AT_location[DW_OP_addr _Start_WRFPGAStack]
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$122, DW_AT_external

	.global	_SCIAScnKeyrepStack
_SCIAScnKeyrepStack:	.usect	"OS_Stack",868,1,0
$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("SCIAScnKeyrepStack")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_SCIAScnKeyrepStack")
	.dwattr $C$DW$123, DW_AT_location[DW_OP_addr _SCIAScnKeyrepStack]
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$123, DW_AT_external

	.global	_WR485Stack
_WR485Stack:	.usect	"OS_Stack",868,1,0
$C$DW$124	.dwtag  DW_TAG_variable
	.dwattr $C$DW$124, DW_AT_name("WR485Stack")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_WR485Stack")
	.dwattr $C$DW$124, DW_AT_location[DW_OP_addr _WR485Stack]
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$124, DW_AT_external

	.global	_ScibStrToScibOutStack
_ScibStrToScibOutStack:	.usect	"OS_Stack",900,1,0
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("ScibStrToScibOutStack")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_ScibStrToScibOutStack")
	.dwattr $C$DW$125, DW_AT_location[DW_OP_addr _ScibStrToScibOutStack]
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$125, DW_AT_external

	.global	_HpglEncodeStack
_HpglEncodeStack:	.usect	"OS_Stack",1024,1,0
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("HpglEncodeStack")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_HpglEncodeStack")
	.dwattr $C$DW$126, DW_AT_location[DW_OP_addr _HpglEncodeStack]
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$126, DW_AT_external

	.global	_TimeDispatchStack
_TimeDispatchStack:	.usect	"OS_Stack",1024,1,0
$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("TimeDispatchStack")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_TimeDispatchStack")
	.dwattr $C$DW$127, DW_AT_location[DW_OP_addr _TimeDispatchStack]
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$127, DW_AT_external

	.global	_ReadSPIStack
_ReadSPIStack:	.usect	"OS_Stack",1024,1,0
$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("ReadSPIStack")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_ReadSPIStack")
	.dwattr $C$DW$128, DW_AT_location[DW_OP_addr _ReadSPIStack]
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$128, DW_AT_external

	.global	_CanOPenStack
_CanOPenStack:	.usect	"OS_Stack",1536,1,0
$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("CanOPenStack")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_CanOPenStack")
	.dwattr $C$DW$129, DW_AT_location[DW_OP_addr _CanOPenStack]
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$129, DW_AT_external

	.global	_MainAppStack
_MainAppStack:	.usect	"OS_Stack",2248,1,0
$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("MainAppStack")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_MainAppStack")
	.dwattr $C$DW$130, DW_AT_location[DW_OP_addr _MainAppStack]
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$130, DW_AT_external

	.global	_PathMotionStack
_PathMotionStack:	.usect	"OS_Stack",2304,1,0
$C$DW$131	.dwtag  DW_TAG_variable
	.dwattr $C$DW$131, DW_AT_name("PathMotionStack")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_PathMotionStack")
	.dwattr $C$DW$131, DW_AT_location[DW_OP_addr _PathMotionStack]
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$131, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\514322 
	.sect	".text"
	.clink
	.global	_main

$C$DW$132	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$132, DW_AT_name("main")
	.dwattr $C$DW$132, DW_AT_low_pc(_main)
	.dwattr $C$DW$132, DW_AT_high_pc(0x00)
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_main")
	.dwattr $C$DW$132, DW_AT_external
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$132, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$132, DW_AT_TI_begin_line(0xc6)
	.dwattr $C$DW$132, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$132, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 199,column 1,is_stmt,address _main,isa 0

	.dwfde $C$DW$CIE, _main
;----------------------------------------------------------------------
; 198 | int  main (void)                                                       
; 200 | CPU_INT08U os_err;             /* Initialize the CPU and Board.
;     |                */                                                      
; 203 | //CPU_Init();               /* Ê†πÊçÆ cpu_cfg.h,cpu_core.cÂÆö‰πâ, CPU_I
;     | nit  */                                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _main                         FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_main:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$133	.dwtag  DW_TAG_variable
	.dwattr $C$DW$133, DW_AT_name("os_err")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "../app.c",line 204,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 204 | BSP_Init();         /*  PIE, 1~128   BSP_IntHandlerDummy, INT14--TIMER2
;     | , RTOSINT-->CPU_RTOS , Êó∂Èíü 150Mhz,LED  */                           
;----------------------------------------------------------------------
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_name("_BSP_Init")
	.dwattr $C$DW$134, DW_AT_TI_call

        LCR       #_BSP_Init            ; [CPU_] |204| 
        ; call occurs [#_BSP_Init] ; [] |204| 
	.dwpsn	file "../app.c",line 206,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 206 | ramchk();  // Õ®π˝ºÏ≤‚ ramcheck  «∑ÒŒ™¿¥≈–∂œ  « ∑Ò ram ≥ˆ¥Ì            
; 207 | //------------ RAM ºÏ≤‚ ±ª·«Â≥˝ £¨ –Ë÷ÿ–¬≥ı ºªØ --------------------   
;----------------------------------------------------------------------
$C$DW$135	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$135, DW_AT_low_pc(0x00)
	.dwattr $C$DW$135, DW_AT_name("_ramchk")
	.dwattr $C$DW$135, DW_AT_TI_call

        LCR       #_ramchk              ; [CPU_] |206| 
        ; call occurs [#_ramchk] ; [] |206| 
	.dwpsn	file "../app.c",line 208,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 208 | KoryComm_ini();                 // ±‰¡ø≥ı ºªØ, ø™÷–∂œ«∞ π”√            
;----------------------------------------------------------------------
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_name("_KoryComm_ini")
	.dwattr $C$DW$136, DW_AT_TI_call

        LCR       #_KoryComm_ini        ; [CPU_] |208| 
        ; call occurs [#_KoryComm_ini] ; [] |208| 
	.dwpsn	file "../app.c",line 210,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | OSInit();           /*   OS_TaskStat, OS_TaskIdle ßã uC/OS ßã OSRdyTbl[
;     | ],OSTCBTbl[],OSTCBProTbl[],OSEventTbl[],OSFlagTbl[],OSMemTbl[],OSQTbl[]
;     | £¨ OS_TaskIdle,OS_TaskStat ‰ªªÂä°*/                                    
;----------------------------------------------------------------------
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_name("_OSInit")
	.dwattr $C$DW$137, DW_AT_TI_call

        LCR       #_OSInit              ; [CPU_] |210| 
        ; call occurs [#_OSInit] ; [] |210| 
	.dwpsn	file "../app.c",line 214,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 214 | OSTaskCreateExt(AppStart_WrFpga,      /*  Create the Start task.   */  
; 215 |                  (void    *)0,
;     |                                                        /* ‰ªªÂä°ÂèÇÊï∞ 
;     | ÊåáÈíà */                                                              
; 216 |                  (CPU_STK *)&Start_WRFPGAStack[0],
;     |                                /*  Â†ÜÊ†à ‰ΩçÁΩÆ */                    
; 217 |                  (INT8U    )START_WFPGA_PRIO,
;     |                                /* APP_CFG_TASK_START_PRIO‰ºòÂÖàÁ∫ 2 , Â
;     | Ö∂ÂÆûÂç†Áî® OSTCBPrioTbl[2]*/                                          
; 218 |                  (INT16U   )START_WFPGA_PRIO,
;     |                                /* APP_CFG_TASK_START_PRIO ‰ªªÂä°Â∫èÂè∑ 
;     | 2*/                                                                    
; 219 |                  (CPU_STK *)&Start_WRFPGAStack[START_WRFPGA_SIZE - 1u],
;     |        /* Ê†àÂ∫ïÊåáÈíà 127 */                                          
; 220 |                  (INT32U   )START_WRFPGA_SIZE,
;     |                                /* Â†ÜÊ†àÂ∞∫ÂØ∏ 128*/                   
; 221 |                  (void    *)0,
;     |                                                        /* Ø‰ TCB */    
; 222 |                  (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR)
;     | );     /* OPTION */                                                    
; 223 | //      //-------  -----------------                                   
;----------------------------------------------------------------------
        MOVL      XAR5,#_Start_WRFPGAStack ; [CPU_U] |214| 
        MOVL      XAR4,#_Start_WRFPGAStack+767 ; [CPU_U] |214| 
        MOVB      ACC,#0                ; [CPU_] |214| 
        MOVL      XAR6,#768             ; [CPU_U] |214| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |214| 
        MOVB      *-SP[3],#2,UNC        ; [CPU_] |214| 
        MOVB      XAR5,#0               ; [CPU_] |214| 
        MOVB      *-SP[4],#2,UNC        ; [CPU_] |214| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |214| 
        MOVL      XAR4,#_AppStart_WrFpga ; [CPU_U] |214| 
        MOVL      *-SP[8],ACC           ; [CPU_] |214| 
        MOVL      ACC,XAR6              ; [CPU_] |214| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |214| 
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$138, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |214| 
        ; call occurs [#_OSTaskCreateExt] ; [] |214| 
	.dwpsn	file "../app.c",line 224,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 224 | OSTaskNameSet(START_WFPGA_PRIO, (INT8U *)(void *)"FGA", &os_err);  //AP
;     | P_CFG_TASK_START_PRIO : 5                                              
; 227 | //--------------------------------------    /* Start multitasking (i.e.
;     |  give control to uC/OS-II).  */                                        
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |224| 
        MOVB      AL,#2                 ; [CPU_] |224| 
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |224| 
        SUBB      XAR5,#10              ; [CPU_U] |224| 
        MOVZ      AR5,AR5               ; [CPU_] |224| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |224| 
        ; call occurs [#_OSTaskNameSet] ; [] |224| 
	.dwpsn	file "../app.c",line 228,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | OSStart();                                                             
;----------------------------------------------------------------------
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_OSStart")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_OSStart             ; [CPU_] |228| 
        ; call occurs [#_OSStart] ; [] |228| 
	.dwpsn	file "../app.c",line 232,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 232 | while (DEF_TRUE) {                                                     
; 233 |         ;                                                              
;----------------------------------------------------------------------
$C$L1:    
        B         $C$L1,UNC             ; [CPU_] |232| 
        ; branch occurs ; [] |232| 
	.dwattr $C$DW$132, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$132, DW_AT_TI_end_line(0xeb)
	.dwattr $C$DW$132, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$132

	.sect	".text"
	.clink

$C$DW$141	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$141, DW_AT_name("AppStart_WrFpga")
	.dwattr $C$DW$141, DW_AT_low_pc(_AppStart_WrFpga)
	.dwattr $C$DW$141, DW_AT_high_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_AppStart_WrFpga")
	.dwattr $C$DW$141, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$141, DW_AT_TI_begin_line(0x12d)
	.dwattr $C$DW$141, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$141, DW_AT_TI_max_frame_size(-20)
	.dwpsn	file "../app.c",line 302,column 1,is_stmt,address _AppStart_WrFpga,isa 0

	.dwfde $C$DW$CIE, _AppStart_WrFpga
$C$DW$142	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$142, DW_AT_name("p_arg")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_p_arg")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 301 | static  void  AppStart_WrFpga (void *p_arg)  /* ‘À–– ±, »ŒŒÒ «–ªª “—ø™ 
;     | º,”≈œ»º∂2, ≈‰÷√ OS_TICKS_PER_SEC/s tick,Ω®¡¢–≈∫≈¡ø AppTaskObjSem,App_Ta
;     | skPing  »ŒŒÒ,∑¢ AppTaskObjSem –≈∫≈  */                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _AppStart_WrFpga              FR SIZE:  18           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_AppStart_WrFpga:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#18                ; [CPU_U] 
	.dwcfi	cfa_offset, -20
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("p_arg")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_p_arg")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_breg20 -12]

$C$DW$144	.dwtag  DW_TAG_variable
	.dwattr $C$DW$144, DW_AT_name("os_err")
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$144, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$144, DW_AT_location[DW_OP_breg20 -13]

$C$DW$145	.dwtag  DW_TAG_variable
	.dwattr $C$DW$145, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_breg20 -16]

$C$DW$146	.dwtag  DW_TAG_variable
	.dwattr $C$DW$146, DW_AT_name("dlytime")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_dlytime")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_breg20 -17]

;----------------------------------------------------------------------
; 303 | CPU_INT08U os_err;                                                     
; 304 | OS_FLAGS Flags_rdy;                                                    
; 305 | int dlytime ;                                                          
;----------------------------------------------------------------------
        MOVL      *-SP[12],XAR4         ; [CPU_] |302| 
	.dwpsn	file "../app.c",line 307,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 307 | (void)&p_arg;                                                          
; 310 | //-----Ω®ƒ⁄¥Ê∑÷«¯±Ì  ------1,2-------------------                      
; 311 |   //pMem150  =                       OSMemCreate((void *)&SystemMem150[
;     | 0],4,150,&os_err); // 4 øÈ                                             
; 312 |   //pMem30   =                       OSMemCreate((void *)SystemMem30,10
;     | ,30,&os_err);  //10 øÈ                                                 
; 313 |      //OSMemNameSet(pMem30, (INT8U *)(void *)"Mem30", &os_err);   // √˚
;     |  5 Œª                                                                  
; 315 |  //------ ∂”¡– ---◊Ó∂‡ 5------3,3---------                             
; 316 |   //Key_Q  =                 OSQCreate(&Key_Group[0],5);    // 5 º¸÷µ  
; 318 |      //--------ÈÇÆÁÆ± ------5,6,7,8-------------                       
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 319,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 319 | PCCmdBox        =       OSMboxCreate((void *)0);//                     
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |319| 
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_OSMboxCreate")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_OSMboxCreate        ; [CPU_] |319| 
        ; call occurs [#_OSMboxCreate] ; [] |319| 
        MOVW      DP,#_PCCmdBox         ; [CPU_U] 
        MOVL      @_PCCmdBox,XAR4       ; [CPU_] |319| 
	.dwpsn	file "../app.c",line 320,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 320 | CBoard_Box      =       OSMboxCreate((void *)0); // C ÆÁÆ±             
; 322 | //------  --4,10,11,12,13,14,15,16,17,18--------------                 
; 323 | //      FpgaMutex =                     OSMutexCreate(4,&os_err); /* FP
;     | GA ÂÜôÊï∞ ‰øùËØÅ MotionTime, MotionDistance ÂÆåÊï¥ */                  
; 324 | // 5 Á∫ß‰∏∫ FpgaDealApp()  // 5                                        
; 325 | //FpgaDataMutex  =      OSMutexCreate(12,&os_err); /*   FpgaDataBlock
;     |   */                                                                   
; 327 | //------ –≈∫≈ ¡ø --------15,16,17,18,19,20,21 ---------                
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |320| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_OSMboxCreate")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_OSMboxCreate        ; [CPU_] |320| 
        ; call occurs [#_OSMboxCreate] ; [] |320| 
        MOVW      DP,#_CBoard_Box       ; [CPU_U] 
        MOVL      @_CBoard_Box,XAR4     ; [CPU_] |320| 
	.dwpsn	file "../app.c",line 328,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 328 | _485RevSem          =       OSSemCreate(0); /*   ßã=0,  eeprom     */  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |328| 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_OSSemCreate")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_OSSemCreate         ; [CPU_] |328| 
        ; call occurs [#_OSSemCreate] ; [] |328| 
        MOVW      DP,#__485RevSem       ; [CPU_U] 
        MOVL      @__485RevSem,XAR4     ; [CPU_] |328| 
	.dwpsn	file "../app.c",line 329,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | AppTaskObjSem   =       OSSemCreate(0); /* ßã=0, AppTaskObjSem,    */  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |329| 
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_name("_OSSemCreate")
	.dwattr $C$DW$150, DW_AT_TI_call

        LCR       #_OSSemCreate         ; [CPU_] |329| 
        ; call occurs [#_OSSemCreate] ; [] |329| 
        MOVW      DP,#_AppTaskObjSem    ; [CPU_U] 
        MOVL      @_AppTaskObjSem,XAR4  ; [CPU_] |329| 
	.dwpsn	file "../app.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | CcomFinishSem   =       OSSemCreate(0); //                             
; 332 | //--------- ¬º˛ ◊È ±Í÷æ -----------------                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |330| 
$C$DW$151	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$151, DW_AT_low_pc(0x00)
	.dwattr $C$DW$151, DW_AT_name("_OSSemCreate")
	.dwattr $C$DW$151, DW_AT_TI_call

        LCR       #_OSSemCreate         ; [CPU_] |330| 
        ; call occurs [#_OSSemCreate] ; [] |330| 
        MOVW      DP,#_CcomFinishSem    ; [CPU_U] 
        MOVL      @_CcomFinishSem,XAR4  ; [CPU_] |330| 
	.dwpsn	file "../app.c",line 333,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 333 | Sem_Flg     = OSFlagCreate(0, &os_err);  // SCIA,SCIB,SCIC ≠Â= 0;      
; 334 | //Sem_Flg_1         = OSFlagCreate(0, &os_err);  //                    
; 337 | //--------“‘…œ –Ë‘⁄ ø™÷–∂œ«∞ ≥ı ºªØ ---------------------------
;     |                                                         /* Start the Ti
;     | cker.                                    */                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |333| 
        MOVB      ACC,#0                ; [CPU_] |333| 
        SUBB      XAR4,#13              ; [CPU_U] |333| 
        MOVZ      AR4,AR4               ; [CPU_] |333| 
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_OSFlagCreate")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_OSFlagCreate        ; [CPU_] |333| 
        ; call occurs [#_OSFlagCreate] ; [] |333| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVL      @_Sem_Flg,XAR4        ; [CPU_] |333| 
	.dwpsn	file "../app.c",line 338,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 338 | BSP_Tick_Init(); /*  tick/s  OS_TICKS_PER_SEC, ‚íñÔøΩ timer2 ‰∏≠Êñ≠ INT
;     | 14-->BSP_OS_TIMER2_TickHandler */                                      
; 339 |     //----------------------------------------------                   
;----------------------------------------------------------------------
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_name("_BSP_Tick_Init")
	.dwattr $C$DW$153, DW_AT_TI_call

        LCR       #_BSP_Tick_Init       ; [CPU_] |338| 
        ; call occurs [#_BSP_Tick_Init] ; [] |338| 
	.dwpsn	file "../app.c",line 340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | PIE_Interrupt_Start();  //                                             
; 342 | //----------------- «–∏Ó÷˜≥Ã–Ú   º∂, Ω‚¬Î -------------------------    
;----------------------------------------------------------------------
$C$DW$154	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$154, DW_AT_low_pc(0x00)
	.dwattr $C$DW$154, DW_AT_name("_PIE_Interrupt_Start")
	.dwattr $C$DW$154, DW_AT_TI_call

        LCR       #_PIE_Interrupt_Start ; [CPU_] |340| 
        ; call occurs [#_PIE_Interrupt_Start] ; [] |340| 
	.dwpsn	file "../app.c",line 343,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | OSTaskCreateExt(CutterMainApp,
;     |                                                  /* ≤‚ ‘ ”√ */         
; 344 |                                 (void    *)0,
;     |                                                                  /* ≤Œ 
;     | ˝ */                                                                   
; 345 |                                 (CPU_STK *)&MainAppStack[0],
;     |                                                  /* ∂—’ª */            
; 346 |                                 (INT8U    )MAINAPPPRIO,
;     |                                                          /* ”≈œ»º∂  */ 
; 347 |                                 (INT16U   )MAINAPPPRIO,
;     |                                                          /* »ŒŒÒ  */   
; 348 |                                 (CPU_STK *)&MainAppStack[MainApp_SIZE-1
;     | ],                                       /*  ’ªµ◊÷∏’Î */               
; 349 |                                 (INT32U   )MainApp_SIZE,
;     |                                                          /* ∂—’ª≥ﬂ¥Á */
; 350 |                                 (void    *)0,
;     |                                                                  /* ”√ª
;     | ßÃ·π©µƒƒ⁄¥ÊŒª÷√, ø…±£¥Ê TCB */                                         
; 351 |                                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TA
;     | SK_OPT_STK_CLR));        /* ∂—’ª ≤‚ ‘ ”√ */                            
; 352 | //-------√¸ √˚-----------------                                        
;----------------------------------------------------------------------
        MOVL      XAR5,#_MainAppStack   ; [CPU_U] |343| 
        MOVL      XAR4,#_MainAppStack+2247 ; [CPU_U] |343| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |343| 
        MOVB      ACC,#0                ; [CPU_] |343| 
        MOVB      *-SP[3],#13,UNC       ; [CPU_] |343| 
        MOVL      XAR6,#2248            ; [CPU_U] |343| 
        MOVB      *-SP[4],#13,UNC       ; [CPU_] |343| 
        MOVB      XAR5,#0               ; [CPU_] |343| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |343| 
        MOVL      *-SP[8],ACC           ; [CPU_] |343| 
        MOVL      XAR4,#_CutterMainApp  ; [CPU_U] |343| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |343| 
        MOVL      ACC,XAR6              ; [CPU_] |343| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |343| 
        ; call occurs [#_OSTaskCreateExt] ; [] |343| 
	.dwpsn	file "../app.c",line 353,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | OSTaskNameSet(MAINAPPPRIO, (INT8U *)(void *)"Main", &os_err);  //      
; 355 | //------------------∂¡»° À≈∑˛µÁª˙ ≥ˆ¥Ì¬Î ----8 Œ™º¸…®√Ë CreateTimeDispa
;     | tch------------------                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |353| 
        MOVB      AL,#13                ; [CPU_] |353| 
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |353| 
        SUBB      XAR5,#13              ; [CPU_U] |353| 
        MOVZ      AR5,AR5               ; [CPU_] |353| 
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |353| 
        ; call occurs [#_OSTaskNameSet] ; [] |353| 
	.dwpsn	file "../app.c",line 356,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | OSTaskCreateExt(WR485Bus ,  /* ”≈œ»º∂  , µ»¥˝ AppTaskObjSem –≈∫≈¡ø */  
; 357 |                 (void    *)0,  /* »ŒŒÒ≤Œ ˝ ÷∏’Î */                     
; 358 |                 (CPU_STK *)&WR485Stack[0],          /* »ŒŒÒ ∂—’ª Œª÷√ *
;     | /                                                                      
; 359 |                 (INT8U    )WR485BUSPRIO, /* ”≈œ»º∂  */                 
; 360 |                 (INT16U   )WR485BUSPRIO,                               
; 361 |                 (CPU_STK *)&WR485Stack[WR485_TSK_SIZE - 1u],        /*
;     | ’ªµ◊÷∏’Î 512  */                                                       
; 362 |                 (INT32U   )WR485_TSK_SIZE,
;     |              /* ∂—’ª≥ﬂ¥Á 512 */                                        
; 363 |                 (void    *)0,
;     |                                                      /* ”√ªßÃ·π©µƒƒ⁄¥ÊŒ
;     | ª÷√, ø…±£¥Ê TCB */                                                     
; 364 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 365 |     //------- √¸¡Ó-----------------                                    
;----------------------------------------------------------------------
        MOVL      XAR5,#_WR485Stack     ; [CPU_U] |356| 
        MOVL      XAR4,#_WR485Stack+867 ; [CPU_U] |356| 
        MOVB      ACC,#0                ; [CPU_] |356| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |356| 
        MOVL      XAR6,#868             ; [CPU_U] |356| 
        MOVB      *-SP[3],#6,UNC        ; [CPU_] |356| 
        MOVB      *-SP[4],#6,UNC        ; [CPU_] |356| 
        MOVB      XAR5,#0               ; [CPU_] |356| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |356| 
        MOVL      XAR4,#_WR485Bus       ; [CPU_U] |356| 
        MOVL      *-SP[8],ACC           ; [CPU_] |356| 
        MOVL      ACC,XAR6              ; [CPU_] |356| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |356| 
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |356| 
        ; call occurs [#_OSTaskCreateExt] ; [] |356| 
	.dwpsn	file "../app.c",line 366,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | OSTaskNameSet(WR485BUSPRIO, (INT8U *)(void *)"Mb", &os_err);  //       
; 369 |     //------------ ∆Ù∂Ø »ŒŒÒ ºÏ≤‚ ”Î ∂—’ªºÏ≤‚ -------------------------
;     | ------                                                                 
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |366| 
        MOVB      AL,#6                 ; [CPU_] |366| 
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |366| 
        SUBB      XAR5,#13              ; [CPU_U] |366| 
        MOVZ      AR5,AR5               ; [CPU_] |366| 
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |366| 
        ; call occurs [#_OSTaskNameSet] ; [] |366| 
	.dwpsn	file "../app.c",line 371,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | OSStatInit(); // ËøôÊúâ 2ms ÈòªÂ°û .  ÂêØÂä® state -                   
; 374 | //---- ready for calculate stack used size  -----------------          
;----------------------------------------------------------------------
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_name("_OSStatInit")
	.dwattr $C$DW$159, DW_AT_TI_call

        LCR       #_OSStatInit          ; [CPU_] |371| 
        ; call occurs [#_OSStatInit] ; [] |371| 
	.dwpsn	file "../app.c",line 375,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | OSIdleCtrMax /= 100;        // 1ms Ê¨°Êï∞ ;            /* Set initial C
;     | PU usage as 0%                        */                               
;----------------------------------------------------------------------
        MOVB      ACC,#100              ; [CPU_] |375| 
        MOVL      XAR6,ACC              ; [CPU_] |375| 
        MOVW      DP,#_OSIdleCtrMax     ; [CPU_U] 
        MOVL      P,@_OSIdleCtrMax      ; [CPU_] |375| 
        MOVB      ACC,#0                ; [CPU_] |375| 
        RPT       #31
||     SUBCUL    ACC,XAR6              ; [CPU_] |375| 
        MOVL      @_OSIdleCtrMax,P      ; [CPU_] |375| 
	.dwpsn	file "../app.c",line 376,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | MSetAlarm(CalculateStkUsed,5,100,0); // 0.1s/ stack size               
; 378 | //------------- π“∆ ◊‘º∫ -AppStart_WrFpga-------------------          
;----------------------------------------------------------------------
        MOVB      ACC,#100              ; [CPU_] |376| 
        MOVL      XAR4,#_CalculateStkUsed ; [CPU_U] |376| 
        MOVB      XAR5,#0               ; [CPU_] |376| 
        MOVL      *-SP[2],ACC           ; [CPU_] |376| 
        MOVB      ACC,#5                ; [CPU_] |376| 
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_name("_MSetAlarm")
	.dwattr $C$DW$160, DW_AT_TI_call

        LCR       #_MSetAlarm           ; [CPU_] |376| 
        ; call occurs [#_MSetAlarm] ; [] |376| 
	.dwpsn	file "../app.c",line 379,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | os_err = OSTaskSuspend(OS_PRIO_SELF); // π“∆ ◊‘º∫ , wake up by  Cutter
;     | MainApp ªΩ–—                                                           
;----------------------------------------------------------------------
        MOVB      AL,#255               ; [CPU_] |379| 
$C$DW$161	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$161, DW_AT_low_pc(0x00)
	.dwattr $C$DW$161, DW_AT_name("_OSTaskSuspend")
	.dwattr $C$DW$161, DW_AT_TI_call

        LCR       #_OSTaskSuspend       ; [CPU_] |379| 
        ; call occurs [#_OSTaskSuspend] ; [] |379| 
        MOV       *-SP[13],AL           ; [CPU_] |379| 
	.dwpsn	file "../app.c",line 380,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 380 | if(os_err != OS_ERR_NONE)       //                                     
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |380| 
        B         $C$L2,EQ              ; [CPU_] |380| 
        ; branchcc occurs ; [] |380| 
	.dwpsn	file "../app.c",line 381,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | OSprintf("\nSupFPGA:",os_err);                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |381| 
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |381| 
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_OSprintf")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |381| 
        ; call occurs [#_OSprintf] ; [] |381| 
$C$L2:    
	.dwpsn	file "../app.c",line 382,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | bSetFpga = 1;                                                          
;----------------------------------------------------------------------
        MOVW      DP,#_bSetFpga         ; [CPU_U] 
        MOVB      @_bSetFpga,#1,UNC     ; [CPU_] |382| 
	.dwpsn	file "../app.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | dlytime = 2000; // 4s                                                  
; 384 | //------- ∂¡–¥ FPGA -----------------                                  
;----------------------------------------------------------------------
        MOV       *-SP[17],#2000        ; [CPU_] |383| 
	.dwpsn	file "../app.c",line 385,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | while (DEF_TRUE) {  //–¥ FPGA ÷∏¡Ó                                     
;----------------------------------------------------------------------
$C$L3:    
	.dwpsn	file "../app.c",line 387,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)((1L<<13)|(1L<<14)|(1L<<20))
;     | ,    /*bit20 rdlog, 0x76000 0x2000, 0x4000,0x10000,0x20000,0x40000 */  
; 388 |                                             OS_FLAG_WAIT_SET_ANY       
; 389 |                                                     | OS_FLAG_CONSUME, 
; 390 |                                             dlytime,  &os_err
;     |                      /* 100ms */                                       
; 391 |                                );                                      
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR5,SP                ; [CPU_] |387| 
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |387| 
        MOV       ACC,*-SP[17]          ; [CPU_] |387| 
        MOVL      XAR4,#1073152         ; [CPU_U] |387| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        SUBB      XAR5,#13              ; [CPU_U] |387| 
        MOVL      *-SP[4],ACC           ; [CPU_] |387| 
        MOVZ      AR5,AR5               ; [CPU_] |387| 
        MOVL      ACC,XAR4              ; [CPU_] |387| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |387| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |387| 
        ; call occurs [#_OSFlagPend] ; [] |387| 
        MOVL      *-SP[16],ACC          ; [CPU_] |387| 
	.dwpsn	file "../app.c",line 392,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | dlytime = 50;   // 0.1s  , 100ms                                       
;----------------------------------------------------------------------
        MOVB      *-SP[17],#50,UNC      ; [CPU_] |392| 
	.dwpsn	file "../app.c",line 393,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | if(os_err != OS_ERR_NONE  ) //  os_err != OS_ERR_TIMEOUT               
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |393| 
        B         $C$L4,EQ              ; [CPU_] |393| 
        ; branchcc occurs ; [] |393| 
	.dwpsn	file "../app.c",line 394,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | OSprintf("\nRd_FPGA:",os_err); //                                      
; 395 | else                                                                   
; 397 | //--- write FPGA ----------                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |394| 
        MOVL      XAR4,#$C$FSL5         ; [CPU_U] |394| 
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_OSprintf")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |394| 
        ; call occurs [#_OSprintf] ; [] |394| 
        B         $C$L3,UNC             ; [CPU_] |394| 
        ; branch occurs ; [] |394| 
$C$L4:    
	.dwpsn	file "../app.c",line 398,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 398 | if(Flags_rdy&(1L<<14)) // FPGA  –¥  0x4000                             
;----------------------------------------------------------------------
        TBIT      *-SP[16],#14          ; [CPU_] |398| 
        B         $C$L5,NTC             ; [CPU_] |398| 
        ; branchcc occurs ; [] |398| 
	.dwpsn	file "../app.c",line 400,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | EventWriteFpga(); // FPGA  –¥                                          
; 401 | //EventWriteFpga(); // FPGA  –¥                                        
; 403 | //-- read FPGA  --------                                               
;----------------------------------------------------------------------
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_EventWriteFpga")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_EventWriteFpga      ; [CPU_] |400| 
        ; call occurs [#_EventWriteFpga] ; [] |400| 
$C$L5:    
	.dwpsn	file "../app.c",line 404,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 404 | if(Flags_rdy&(1L<<13)) //  FPGA ∂¡0x2000                               
;----------------------------------------------------------------------
        TBIT      *-SP[16],#13          ; [CPU_] |404| 
        B         $C$L6,NTC             ; [CPU_] |404| 
        ; branchcc occurs ; [] |404| 
	.dwpsn	file "../app.c",line 406,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | EventReadFpga(); //  FPGA ∂¡                                           
;----------------------------------------------------------------------
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_EventReadFpga")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_EventReadFpga       ; [CPU_] |406| 
        ; call occurs [#_EventReadFpga] ; [] |406| 
$C$L6:    
	.dwpsn	file "../app.c",line 409,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | if(Flags_rdy&(1L<<20)) //  FPGA ∂¡ logic data                          
;----------------------------------------------------------------------
        TBIT      *-SP[15],#4           ; [CPU_] |409| 
        B         $C$L3,NTC             ; [CPU_] |409| 
        ; branchcc occurs ; [] |409| 
	.dwpsn	file "../app.c",line 411,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | ReadFpga_LogicData(); // ∂¡ƒ⁄÷√¬ﬂº≠∑÷Œˆ“«  ˝æ›                         
; 412 | //ESTOP0;                                                              
;----------------------------------------------------------------------
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_name("_ReadFpga_LogicData")
	.dwattr $C$DW$167, DW_AT_TI_call

        LCR       #_ReadFpga_LogicData  ; [CPU_] |411| 
        ; call occurs [#_ReadFpga_LogicData] ; [] |411| 
	.dwpsn	file "../app.c",line 385,column 12,is_stmt,isa 0
        B         $C$L3,UNC             ; [CPU_] |385| 
        ; branch occurs ; [] |385| 
	.dwattr $C$DW$141, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$141, DW_AT_TI_end_line(0x1a0)
	.dwattr $C$DW$141, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$141

	.sect	".text"
	.clink
	.global	_CreateCanOpenTsk

$C$DW$168	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$168, DW_AT_name("CreateCanOpenTsk")
	.dwattr $C$DW$168, DW_AT_low_pc(_CreateCanOpenTsk)
	.dwattr $C$DW$168, DW_AT_high_pc(0x00)
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_CreateCanOpenTsk")
	.dwattr $C$DW$168, DW_AT_external
	.dwattr $C$DW$168, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$168, DW_AT_TI_begin_line(0x1a7)
	.dwattr $C$DW$168, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$168, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 424,column 1,is_stmt,address _CreateCanOpenTsk,isa 0

	.dwfde $C$DW$CIE, _CreateCanOpenTsk
;----------------------------------------------------------------------
; 423 | void CreateCanOpenTsk(void)  // Ω® CAN OPEN Õ®–≈œﬂ≥Ã                   
; 425 | CPU_INT08U os_err;                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreateCanOpenTsk             FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CreateCanOpenTsk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("os_err")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "../app.c",line 427,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 427 | OSSchedLock(); //                                                      
; 428 | //-------------CanOpen -------------CanOPenStack[CANOPEN_SIZE]------   
;----------------------------------------------------------------------
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_OSSchedLock")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_OSSchedLock         ; [CPU_] |427| 
        ; call occurs [#_OSSchedLock] ; [] |427| 
	.dwpsn	file "../app.c",line 429,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 429 | OSTaskCreateExt(CanOpen_TSK,                                           
; 430 |                                 (void    *)&canopendata,
;     |                     /* ≤Œ ˝ */                                         
; 431 |                                 (CPU_STK *)&CanOPenStack[0],
;     |                     /* ∂—’ª */                                         
; 432 |                                 (INT8U    )CANOPENPRIO,
;     |                     /* ”≈œ»º∂  */                                      
; 433 |                                 (INT16U   )CANOPENPRIO,
;     |                     /* ID */                                           
; 434 |                                 (CPU_STK *)&CanOPenStack[CANOPEN_SIZE-1
;     | ],                  /*  ’ªµ◊÷∏’Î */                                    
; 435 |                                 (INT32U   )CANOPEN_SIZE,
;     |                     /* ∂—’ª≥ﬂ¥Á */                                     
; 436 |                                 (void    *)0,
;     |                     /* ”√ªßÃ·π©µƒƒ⁄¥ÊŒª÷√, ø…±£¥Ê TCB */               
; 437 |                                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TA
;     | SK_OPT_STK_CLR));   /* ∂—’ª ≤‚ ‘ ”√ */                                 
; 438 | //------- √¸√˚  -------------CreateTimeDispatch------                  
;----------------------------------------------------------------------
        MOVL      XAR5,#_CanOPenStack   ; [CPU_U] |429| 
        MOVL      XAR4,#_CanOPenStack+1535 ; [CPU_U] |429| 
        MOVB      ACC,#0                ; [CPU_] |429| 
        MOVL      XAR6,#1536            ; [CPU_U] |429| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |429| 
        MOVB      *-SP[3],#4,UNC        ; [CPU_] |429| 
        MOVB      *-SP[4],#4,UNC        ; [CPU_] |429| 
        MOVL      XAR5,#_canopendata    ; [CPU_U] |429| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |429| 
        MOVL      XAR4,#_CanOpen_TSK    ; [CPU_U] |429| 
        MOVL      *-SP[8],ACC           ; [CPU_] |429| 
        MOVL      ACC,XAR6              ; [CPU_] |429| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |429| 
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |429| 
        ; call occurs [#_OSTaskCreateExt] ; [] |429| 
	.dwpsn	file "../app.c",line 439,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 439 | OSTaskNameSet(CANOPENPRIO, (INT8U *)(void *)"CAN", &os_err);   //      
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |439| 
        MOVB      AL,#4                 ; [CPU_] |439| 
        MOVL      XAR4,#$C$FSL6         ; [CPU_U] |439| 
        SUBB      XAR5,#10              ; [CPU_U] |439| 
        MOVZ      AR5,AR5               ; [CPU_] |439| 
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$172, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |439| 
        ; call occurs [#_OSTaskNameSet] ; [] |439| 
	.dwpsn	file "../app.c",line 440,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 440 | OSSchedUnlock();                                                       
;----------------------------------------------------------------------
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_name("_OSSchedUnlock")
	.dwattr $C$DW$173, DW_AT_TI_call

        LCR       #_OSSchedUnlock       ; [CPU_] |440| 
        ; call occurs [#_OSSchedUnlock] ; [] |440| 
	.dwpsn	file "../app.c",line 441,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$174	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$174, DW_AT_low_pc(0x00)
	.dwattr $C$DW$174, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$168, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$168, DW_AT_TI_end_line(0x1b9)
	.dwattr $C$DW$168, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$168

	.sect	".text"
	.clink
	.global	_CreateTimeDispatch

$C$DW$175	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$175, DW_AT_name("CreateTimeDispatch")
	.dwattr $C$DW$175, DW_AT_low_pc(_CreateTimeDispatch)
	.dwattr $C$DW$175, DW_AT_high_pc(0x00)
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_CreateTimeDispatch")
	.dwattr $C$DW$175, DW_AT_external
	.dwattr $C$DW$175, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$175, DW_AT_TI_begin_line(0x1bc)
	.dwattr $C$DW$175, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$175, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 445,column 1,is_stmt,address _CreateTimeDispatch,isa 0

	.dwfde $C$DW$CIE, _CreateTimeDispatch
;----------------------------------------------------------------------
; 444 | void CreateTimeDispatch(void )  // ∆Ù∂Ø  ∑÷ ±∑÷∑¢≥Ã–Ú, º¸…®√Ë ”Î œÏ”¶≥Ã
;     | –Ú œﬂ≥Ã                                                                
; 446 | CPU_INT08U os_err;                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreateTimeDispatch           FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CreateTimeDispatch:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$176	.dwtag  DW_TAG_variable
	.dwattr $C$DW$176, DW_AT_name("os_err")
	.dwattr $C$DW$176, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$176, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$176, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "../app.c",line 448,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | OSSchedLock(); // ∏äÂàáÊç¢                                             
; 449 | //------------------------------                                       
;----------------------------------------------------------------------
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_OSSchedLock")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_OSSchedLock         ; [CPU_] |448| 
        ; call occurs [#_OSSchedLock] ; [] |448| 
	.dwpsn	file "../app.c",line 450,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | OSTaskCreateExt(TimeDispatch_TSK,
;     |     /*  ∑÷ ±∑÷∑¢≥Ã–Ú, º¸…®√Ë ”Î œÏ”¶≥Ã–Ú  */                           
; 451 |                                 (void    *)&keypara,
;     |                     /* ≤Œ ˝ */                                         
; 452 |                                 (CPU_STK *)&TimeDispatchStack[0],
;     |                     /* ∂—’ª */                                         
; 453 |                                 (INT8U    )KSCN_TIMEDISPATCH_PRIO,
;     |                     /* ”≈œ»º∂  */                                      
; 454 |                                 (INT16U   )KSCN_TIMEDISPATCH_PRIO,
;     |                     /* ID */                                           
; 455 |                                 (CPU_STK *)&TimeDispatchStack[TIMEDISPA
;     | TCH_SIZE-1],        /*  ’ªµ◊÷∏’Î */                                    
; 456 |                                 (INT32U   )TIMEDISPATCH_SIZE,
;     |                     /* ∂—’ª≥ﬂ¥Á */                                     
; 457 |                                 (void    *)0,
;     |                     /* ”√ªßÃ·π©µƒƒ⁄¥ÊŒª÷√, ø…±£¥Ê TCB */               
; 458 |                                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TA
;     | SK_OPT_STK_CLR));   /* ∂—’ª ≤‚ ‘ ”√ */                                 
; 459 | //------- -------------CreateTimeDispatch------                        
;----------------------------------------------------------------------
        MOVL      XAR5,#_TimeDispatchStack ; [CPU_U] |450| 
        MOVL      XAR4,#_TimeDispatchStack+1023 ; [CPU_U] |450| 
        MOVB      ACC,#0                ; [CPU_] |450| 
        MOVL      XAR6,#1024            ; [CPU_U] |450| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |450| 
        MOVB      *-SP[3],#8,UNC        ; [CPU_] |450| 
        MOVB      *-SP[4],#8,UNC        ; [CPU_] |450| 
        MOVL      XAR5,#_keypara        ; [CPU_U] |450| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |450| 
        MOVL      XAR4,#_TimeDispatch_TSK ; [CPU_U] |450| 
        MOVL      *-SP[8],ACC           ; [CPU_] |450| 
        MOVL      ACC,XAR6              ; [CPU_] |450| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |450| 
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |450| 
        ; call occurs [#_OSTaskCreateExt] ; [] |450| 
	.dwpsn	file "../app.c",line 460,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 460 | OSTaskNameSet(KSCN_TIMEDISPATCH_PRIO, (INT8U *)(void *)"Tim", &os_err);
;     |    //                                                                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |460| 
        MOVB      AL,#8                 ; [CPU_] |460| 
        MOVL      XAR4,#$C$FSL7         ; [CPU_U] |460| 
        SUBB      XAR5,#10              ; [CPU_U] |460| 
        MOVZ      AR5,AR5               ; [CPU_] |460| 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |460| 
        ; call occurs [#_OSTaskNameSet] ; [] |460| 
	.dwpsn	file "../app.c",line 461,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | OSSchedUnlock();                                                       
;----------------------------------------------------------------------
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_OSSchedUnlock")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_OSSchedUnlock       ; [CPU_] |461| 
        ; call occurs [#_OSSchedUnlock] ; [] |461| 
	.dwpsn	file "../app.c",line 462,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$175, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$175, DW_AT_TI_end_line(0x1ce)
	.dwattr $C$DW$175, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$175

	.sect	".text"
	.clink
	.global	_CreateHpglEncode

$C$DW$182	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$182, DW_AT_name("CreateHpglEncode")
	.dwattr $C$DW$182, DW_AT_low_pc(_CreateHpglEncode)
	.dwattr $C$DW$182, DW_AT_high_pc(0x00)
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_CreateHpglEncode")
	.dwattr $C$DW$182, DW_AT_external
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$182, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$182, DW_AT_TI_begin_line(0x1d1)
	.dwattr $C$DW$182, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$182, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "../app.c",line 466,column 1,is_stmt,address _CreateHpglEncode,isa 0

	.dwfde $C$DW$CIE, _CreateHpglEncode
$C$DW$183	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$183, DW_AT_name("pData")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 465 | CPU_INT08U CreateHpglEncode(void *pData)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreateHpglEncode             FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_CreateHpglEncode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("pData")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_breg20 -12]

$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("os_err")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_breg20 -13]

;----------------------------------------------------------------------
; 467 | CPU_INT08U os_err;                                                     
;----------------------------------------------------------------------
        MOVL      *-SP[12],XAR4         ; [CPU_] |466| 
	.dwpsn	file "../app.c",line 469,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 469 | OSSchedLock();
;     |                                                                  // ≤ª«
;     | –ªª                                                                    
;----------------------------------------------------------------------
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_OSSchedLock")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_OSSchedLock         ; [CPU_] |469| 
        ; call occurs [#_OSSchedLock] ; [] |469| 
	.dwpsn	file "../app.c",line 470,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 470 | OSTaskCreateExt(HpglEncode_TSK ,
;     |                                              /* ”≈œ»º∂ 10 , µ»¥˝ AppTas
;     | kObjSem –≈∫≈¡ø */                                                      
; 471 |                 (void    *)pData,
;     |                                              /*&cutFile_ret »ŒŒÒ≤Œ ˝ ÷∏
;     | ’Î */                                                                  
; 472 |                 (CPU_STK *)&HpglEncodeStack[0],
;     |                                      /* »ŒŒÒ ∂—’ª Œª÷√ */              
; 473 |                 (INT8U    )HPGLENCODEPRIO,
;     |                                      /* ”≈œ»º∂ 10 */                   
; 474 |                 (INT16U   )HPGLENCODEPRIO,                             
; 475 |                 (CPU_STK *)&HpglEncodeStack[HpglEncode_SIZE - 1u],
;     |              /* ’ªµ◊÷∏’Î 1024  */                                      
; 476 |                 (INT32U   )HpglEncode_SIZE,
;     |                                      /* ∂—’ª≥ﬂ¥Á 1024*/                
; 477 |                 (void    *)0,
;     |                                                      /* ”√ªßÃ·π©µƒƒ⁄¥ÊŒ
;     | ª÷√, ø…±£¥Ê TCB */                                                     
; 478 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 479 |     //------- √¸√˚ -----------------                                   
;----------------------------------------------------------------------
        MOVL      XAR5,#_HpglEncodeStack ; [CPU_U] |470| 
        MOVL      XAR4,#_HpglEncodeStack+1023 ; [CPU_U] |470| 
        MOVB      ACC,#0                ; [CPU_] |470| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |470| 
        MOVB      *-SP[3],#11,UNC       ; [CPU_] |470| 
        MOVL      XAR5,#1024            ; [CPU_U] |470| 
        MOVB      *-SP[4],#11,UNC       ; [CPU_] |470| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |470| 
        MOVL      XAR4,#_HpglEncode_TSK ; [CPU_U] |470| 
        MOVL      *-SP[8],ACC           ; [CPU_] |470| 
        MOVL      ACC,XAR5              ; [CPU_] |470| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |470| 
        MOVL      XAR5,*-SP[12]         ; [CPU_] |470| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |470| 
        ; call occurs [#_OSTaskCreateExt] ; [] |470| 
	.dwpsn	file "../app.c",line 480,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 480 | OSTaskNameSet(HPGLENCODEPRIO, (INT8U *)(void *)"Hpg", &os_err);  //    
; 481 |     //-------- π“∆ HPGLENCODEPRIO œﬂ≥Ã ----------                     
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |480| 
        MOVB      AL,#11                ; [CPU_] |480| 
        MOVL      XAR4,#$C$FSL8         ; [CPU_U] |480| 
        SUBB      XAR5,#13              ; [CPU_U] |480| 
        MOVZ      AR5,AR5               ; [CPU_] |480| 
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |480| 
        ; call occurs [#_OSTaskNameSet] ; [] |480| 
	.dwpsn	file "../app.c",line 482,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 482 | if(os_err == OS_ERR_NONE) //                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |482| 
        B         $C$L7,NEQ             ; [CPU_] |482| 
        ; branchcc occurs ; [] |482| 
	.dwpsn	file "../app.c",line 484,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 484 | os_err = OSTaskSuspend(HPGLENCODEPRIO); // ÊåÇËµ∑                      
;----------------------------------------------------------------------
        MOVB      AL,#11                ; [CPU_] |484| 
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_OSTaskSuspend")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_OSTaskSuspend       ; [CPU_] |484| 
        ; call occurs [#_OSTaskSuspend] ; [] |484| 
        MOV       *-SP[13],AL           ; [CPU_] |484| 
	.dwpsn	file "../app.c",line 485,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 485 | if(os_err != OS_ERR_NONE)       // ÊòæÁ§∫                              
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |485| 
        B         $C$L7,EQ              ; [CPU_] |485| 
        ; branchcc occurs ; [] |485| 
	.dwpsn	file "../app.c",line 486,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 486 | OSprintf("\nSupHpgl:",os_err);                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |486| 
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |486| 
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_name("_OSprintf")
	.dwattr $C$DW$190, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |486| 
        ; call occurs [#_OSprintf] ; [] |486| 
$C$L7:    
	.dwpsn	file "../app.c",line 488,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 488 | OSSchedUnlock();                                                       
;----------------------------------------------------------------------
$C$DW$191	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$191, DW_AT_low_pc(0x00)
	.dwattr $C$DW$191, DW_AT_name("_OSSchedUnlock")
	.dwattr $C$DW$191, DW_AT_TI_call

        LCR       #_OSSchedUnlock       ; [CPU_] |488| 
        ; call occurs [#_OSSchedUnlock] ; [] |488| 
	.dwpsn	file "../app.c",line 489,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 489 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |489| 
	.dwpsn	file "../app.c",line 490,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$182, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$182, DW_AT_TI_end_line(0x1ea)
	.dwattr $C$DW$182, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$182

	.sect	".text"
	.clink
	.global	_CreatePathMove

$C$DW$193	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$193, DW_AT_name("CreatePathMove")
	.dwattr $C$DW$193, DW_AT_low_pc(_CreatePathMove)
	.dwattr $C$DW$193, DW_AT_high_pc(0x00)
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_CreatePathMove")
	.dwattr $C$DW$193, DW_AT_external
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$193, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$193, DW_AT_TI_begin_line(0x1ec)
	.dwattr $C$DW$193, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$193, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "../app.c",line 493,column 1,is_stmt,address _CreatePathMove,isa 0

	.dwfde $C$DW$CIE, _CreatePathMove
$C$DW$194	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$194, DW_AT_name("pData")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg12]

$C$DW$195	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$195, DW_AT_name("prioNo")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_prioNo")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 492 | CPU_INT08U CreatePathMove(void *pData,INT8U prioNo) // LINMOVEPRIO     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreatePathMove               FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_CreatePathMove:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("pData")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_breg20 -12]

$C$DW$197	.dwtag  DW_TAG_variable
	.dwattr $C$DW$197, DW_AT_name("prioNo")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_prioNo")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_breg20 -13]

$C$DW$198	.dwtag  DW_TAG_variable
	.dwattr $C$DW$198, DW_AT_name("os_err")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 494 | CPU_INT08U os_err;                                                     
;----------------------------------------------------------------------
        MOV       *-SP[13],AL           ; [CPU_] |493| 
        MOVL      *-SP[12],XAR4         ; [CPU_] |493| 
	.dwpsn	file "../app.c",line 496,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 496 | OSSchedLock();  // ‰∏çÂ                                                
; 497 | //-----------HPGL ËøêÂä® -- ‰∏∫Ëß£Á†ÅÊèêÈÄüÁî® ------------------------
;     | ----                                                                   
;----------------------------------------------------------------------
$C$DW$199	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$199, DW_AT_low_pc(0x00)
	.dwattr $C$DW$199, DW_AT_name("_OSSchedLock")
	.dwattr $C$DW$199, DW_AT_TI_call

        LCR       #_OSSchedLock         ; [CPU_] |496| 
        ; call occurs [#_OSSchedLock] ; [] |496| 
	.dwpsn	file "../app.c",line 498,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | OSTaskCreateExt(PathMotionEnCode ,  /* ‰ºòÂÖà 10 , Á≠âÂæÖ AppTaskObjSem
;     |  ‰ø°Âè∑Èá */                                                           
; 499 |                 (void    *)pData,  /* ‰ªªÂä°ÂèÇÊï∞ ÊåáÈíà */
;     |                                                                        
; 500 |                 (CPU_STK *)&PathMotionStack[0],             /* ‰ªªÂä° Â
;     | †ÜÊ†à ‰ΩçÁΩÆ */                                                        
; 501 |                 (INT8U    )prioNo,                  /*PATHMOTIONPRIO ‰º
;     | òÂÖàÁ∫ 10 */                                                           
; 502 |                 (INT16U   )prioNo,                  //PATHMOTIONPRIO   
; 503 |                 (CPU_STK *)&PathMotionStack[PATH_TSK_SIZE - 1u],    /*
;     | Ê†àÂ∫ïÊåáÈíà 1024  */                                                  
; 504 |                 (INT32U   )PATH_TSK_SIZE,
;     |              /* Â†ÜÊ†àÂ∞∫ÂØ∏ 1024*/                                    
; 505 |                 (void    *)0,
;     |                                                      /* Áî®Êà∑Êèê‰æõÁöÑ
;     | ÂÜÖÂ≠ò‰Ωç, ÂèØ‰ TCB */                                                 
; 506 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 507 |     //-------√¸√˚ -----------------                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_PathMotionStack ; [CPU_U] |498| 
        MOVL      XAR5,#2304            ; [CPU_U] |498| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |498| 
        MOVB      XAR6,#0               ; [CPU_] |498| 
        MOV       AL,*-SP[13]           ; [CPU_] |498| 
        MOVL      XAR4,#_PathMotionStack+2303 ; [CPU_U] |498| 
        MOV       *-SP[3],AL            ; [CPU_] |498| 
        MOV       AL,*-SP[13]           ; [CPU_] |498| 
        MOV       *-SP[4],AL            ; [CPU_] |498| 
        MOVL      ACC,XAR5              ; [CPU_] |498| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |498| 
        MOVL      XAR4,#_PathMotionEnCode ; [CPU_U] |498| 
        MOVL      *-SP[8],XAR6          ; [CPU_] |498| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |498| 
        MOVL      XAR5,*-SP[12]         ; [CPU_] |498| 
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |498| 
        ; call occurs [#_OSTaskCreateExt] ; [] |498| 
	.dwpsn	file "../app.c",line 508,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 508 | OSTaskNameSet(prioNo, (INT8U *)(void *)"Path", &os_err);  //           
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |508| 
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |508| 
        MOV       AL,*-SP[13]           ; [CPU_] |508| 
        SUBB      XAR5,#14              ; [CPU_U] |508| 
        MOVZ      AR5,AR5               ; [CPU_] |508| 
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |508| 
        ; call occurs [#_OSTaskNameSet] ; [] |508| 
	.dwpsn	file "../app.c",line 509,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | OSSchedUnlock();                                                       
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_OSSchedUnlock")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_OSSchedUnlock       ; [CPU_] |509| 
        ; call occurs [#_OSSchedUnlock] ; [] |509| 
	.dwpsn	file "../app.c",line 510,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 510 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[14]           ; [CPU_] |510| 
	.dwpsn	file "../app.c",line 511,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$193, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$193, DW_AT_TI_end_line(0x1ff)
	.dwattr $C$DW$193, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$193

	.sect	".text"
	.clink
	.global	_CreateKeyScan

$C$DW$204	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$204, DW_AT_name("CreateKeyScan")
	.dwattr $C$DW$204, DW_AT_low_pc(_CreateKeyScan)
	.dwattr $C$DW$204, DW_AT_high_pc(0x00)
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_CreateKeyScan")
	.dwattr $C$DW$204, DW_AT_external
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$204, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$204, DW_AT_TI_begin_line(0x201)
	.dwattr $C$DW$204, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$204, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "../app.c",line 514,column 1,is_stmt,address _CreateKeyScan,isa 0

	.dwfde $C$DW$CIE, _CreateKeyScan
$C$DW$205	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$205, DW_AT_name("pData")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$205, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 513 | CPU_INT08U CreateKeyScan(void *pData)                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreateKeyScan                FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_CreateKeyScan:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
$C$DW$206	.dwtag  DW_TAG_variable
	.dwattr $C$DW$206, DW_AT_name("pData")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$206, DW_AT_location[DW_OP_breg20 -12]

$C$DW$207	.dwtag  DW_TAG_variable
	.dwattr $C$DW$207, DW_AT_name("os_err")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$207, DW_AT_location[DW_OP_breg20 -13]

;----------------------------------------------------------------------
; 515 | CPU_INT08U os_err;                                                     
; 517 | //-----------------------------------                                  
;----------------------------------------------------------------------
        MOVL      *-SP[12],XAR4         ; [CPU_] |514| 
	.dwpsn	file "../app.c",line 518,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | OSTaskCreateExt(SciaAndKeyRep_thread ,                                 
; 519 |                 (void    *)0,                                          
; 520 |                 (CPU_STK *)&SCIAScnKeyrepStack[0],          /* ‰ªªÂä° Â
;     | †ÜÊ†à ‰ΩçÁΩÆ */                                                        
; 521 |                 (INT8U    )SCIAANDKEYREPPRIO,  /* ‰ºòÂÖà  */           
; 522 |                 (INT16U   )SCIAANDKEYREPPRIO,                          
; 523 |                 (CPU_STK *)&SCIAScnKeyrepStack[SCIA_KEYREP_SIZE - 1u],
;     |      /* Ê†àÂ∫ïÊåáÈíà 512  */                                           
; 524 |                 (INT32U   )SCIA_KEYREP_SIZE,
;     |                      /* Â†ÜÊ†àÂ∞∫ÂØ∏ 512 */                            
; 525 |                 (void    *)0,
;     |                                                      /* Áî®Êà∑Êèê‰æõ TC
;     | B */                                                                   
; 526 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 527 |     //----------------------                                           
;----------------------------------------------------------------------
        MOVL      XAR5,#_SCIAScnKeyrepStack ; [CPU_U] |518| 
        MOVB      ACC,#0                ; [CPU_] |518| 
        MOVL      XAR4,#_SCIAScnKeyrepStack+867 ; [CPU_U] |518| 
        MOVL      XAR6,#868             ; [CPU_U] |518| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |518| 
        MOVB      *-SP[3],#7,UNC        ; [CPU_] |518| 
        MOVB      XAR5,#0               ; [CPU_] |518| 
        MOVB      *-SP[4],#7,UNC        ; [CPU_] |518| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |518| 
        MOVL      XAR4,#_SciaAndKeyRep_thread ; [CPU_U] |518| 
        MOVL      *-SP[8],ACC           ; [CPU_] |518| 
        MOVL      ACC,XAR6              ; [CPU_] |518| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |518| 
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |518| 
        ; call occurs [#_OSTaskCreateExt] ; [] |518| 
	.dwpsn	file "../app.c",line 528,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 528 | OSTaskNameSet(SCIAANDKEYREPPRIO, (INT8U *)(void *)"Key", &os_err);  // 
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |528| 
        MOVB      AL,#7                 ; [CPU_] |528| 
        MOVL      XAR4,#$C$FSL11        ; [CPU_U] |528| 
        SUBB      XAR5,#13              ; [CPU_U] |528| 
        MOVZ      AR5,AR5               ; [CPU_] |528| 
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |528| 
        ; call occurs [#_OSTaskNameSet] ; [] |528| 
	.dwpsn	file "../app.c",line 529,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |529| 
	.dwpsn	file "../app.c",line 530,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$204, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$204, DW_AT_TI_end_line(0x212)
	.dwattr $C$DW$204, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$204

	.sect	".text"
	.clink
	.global	_WakeUpWrFpga

$C$DW$211	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$211, DW_AT_name("WakeUpWrFpga")
	.dwattr $C$DW$211, DW_AT_low_pc(_WakeUpWrFpga)
	.dwattr $C$DW$211, DW_AT_high_pc(0x00)
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_WakeUpWrFpga")
	.dwattr $C$DW$211, DW_AT_external
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$211, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$211, DW_AT_TI_begin_line(0x215)
	.dwattr $C$DW$211, DW_AT_TI_begin_column(0x0c)
	.dwattr $C$DW$211, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../app.c",line 534,column 1,is_stmt,address _WakeUpWrFpga,isa 0

	.dwfde $C$DW$CIE, _WakeUpWrFpga
;----------------------------------------------------------------------
; 533 | CPU_INT08U WakeUpWrFpga()                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WakeUpWrFpga                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_WakeUpWrFpga:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$212	.dwtag  DW_TAG_variable
	.dwattr $C$DW$212, DW_AT_name("os_err")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$212, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "../app.c",line 535,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 535 | INT8U os_err = OSTaskResume(START_WFPGA_PRIO); //START_WFPGA_PRIO  FPGA
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |535| 
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_name("_OSTaskResume")
	.dwattr $C$DW$213, DW_AT_TI_call

        LCR       #_OSTaskResume        ; [CPU_] |535| 
        ; call occurs [#_OSTaskResume] ; [] |535| 
        MOV       *-SP[1],AL            ; [CPU_] |535| 
	.dwpsn	file "../app.c",line 536,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 536 | if(os_err != OS_ERR_NONE )                                             
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |536| 
        B         $C$L8,EQ              ; [CPU_] |536| 
        ; branchcc occurs ; [] |536| 
	.dwpsn	file "../app.c",line 538,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 538 | OSprintf("\nResumFpga:",os_err);                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |538| 
        MOVL      XAR4,#$C$FSL12        ; [CPU_U] |538| 
$C$DW$214	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$214, DW_AT_low_pc(0x00)
	.dwattr $C$DW$214, DW_AT_name("_OSprintf")
	.dwattr $C$DW$214, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |538| 
        ; call occurs [#_OSprintf] ; [] |538| 
	.dwpsn	file "../app.c",line 539,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | DebugTrap(FUNCCALLERROR,0); //                                         
;----------------------------------------------------------------------
        MOVB      AL,#38                ; [CPU_] |539| 
        MOVB      AH,#0                 ; [CPU_] |539| 
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_DebugTrap")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_DebugTrap           ; [CPU_] |539| 
        ; call occurs [#_DebugTrap] ; [] |539| 
$C$L8:    
	.dwpsn	file "../app.c",line 541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |541| 
	.dwpsn	file "../app.c",line 542,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$211, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$211, DW_AT_TI_end_line(0x21e)
	.dwattr $C$DW$211, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$211

	.sect	".text"
	.clink
	.global	_ScibStrToScibOut_Tsk

$C$DW$217	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$217, DW_AT_name("ScibStrToScibOut_Tsk")
	.dwattr $C$DW$217, DW_AT_low_pc(_ScibStrToScibOut_Tsk)
	.dwattr $C$DW$217, DW_AT_high_pc(0x00)
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_ScibStrToScibOut_Tsk")
	.dwattr $C$DW$217, DW_AT_external
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$217, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$217, DW_AT_TI_begin_line(0x220)
	.dwattr $C$DW$217, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$217, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 545,column 1,is_stmt,address _ScibStrToScibOut_Tsk,isa 0

	.dwfde $C$DW$CIE, _ScibStrToScibOut_Tsk
;----------------------------------------------------------------------
; 544 | int ScibStrToScibOut_Tsk() // sicb cmd disp                            
; 546 | CPU_INT08U os_err;                                                     
; 548 | //-----------------------------------                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ScibStrToScibOut_Tsk         FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ScibStrToScibOut_Tsk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$218	.dwtag  DW_TAG_variable
	.dwattr $C$DW$218, DW_AT_name("os_err")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$218, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "../app.c",line 549,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 549 | OSTaskCreateExt(ScibStrToScibOut ,                                     
; 550 |                 (void    *)0,                                          
; 551 |                 (CPU_STK *)&ScibStrToScibOutStack[0],                  
; 552 |                 (INT8U    )SCIBDISPPRIO,                               
; 553 |                 (INT16U   )SCIBDISPPRIO,                               
; 554 |                 (CPU_STK *)&ScibStrToScibOutStack[SCIBInavtive_SIZE - 1
;     | u],                                                                    
; 555 |                 (INT32U   )SCIBInavtive_SIZE,                          
; 556 |                 (void    *)0,
;     |                                                      /* Ø‰ TCB */      
; 557 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 558 |     //------- √¸√˚ -----------------                                   
;----------------------------------------------------------------------
        MOVL      XAR5,#_ScibStrToScibOutStack ; [CPU_U] |549| 
        MOVL      XAR4,#_ScibStrToScibOutStack+899 ; [CPU_U] |549| 
        MOVB      ACC,#0                ; [CPU_] |549| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |549| 
        MOVL      XAR6,#900             ; [CPU_U] |549| 
        MOVB      *-SP[3],#12,UNC       ; [CPU_] |549| 
        MOVB      *-SP[4],#12,UNC       ; [CPU_] |549| 
        MOVB      XAR5,#0               ; [CPU_] |549| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |549| 
        MOVL      XAR4,#_ScibStrToScibOut ; [CPU_U] |549| 
        MOVL      *-SP[8],ACC           ; [CPU_] |549| 
        MOVL      ACC,XAR6              ; [CPU_] |549| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |549| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |549| 
        ; call occurs [#_OSTaskCreateExt] ; [] |549| 
	.dwpsn	file "../app.c",line 559,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 559 | OSTaskNameSet(SCIBDISPPRIO, (INT8U *)(void *)"SCb", &os_err);  //      
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |559| 
        MOVB      AL,#12                ; [CPU_] |559| 
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |559| 
        SUBB      XAR5,#10              ; [CPU_U] |559| 
        MOVZ      AR5,AR5               ; [CPU_] |559| 
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |559| 
        ; call occurs [#_OSTaskNameSet] ; [] |559| 
	.dwpsn	file "../app.c",line 560,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 560 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[10]           ; [CPU_] |560| 
	.dwpsn	file "../app.c",line 561,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$217, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$217, DW_AT_TI_end_line(0x231)
	.dwattr $C$DW$217, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$217

	.sect	".text"
	.clink
	.global	_CreateSPICBoard_Tsk

$C$DW$222	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$222, DW_AT_name("CreateSPICBoard_Tsk")
	.dwattr $C$DW$222, DW_AT_low_pc(_CreateSPICBoard_Tsk)
	.dwattr $C$DW$222, DW_AT_high_pc(0x00)
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_CreateSPICBoard_Tsk")
	.dwattr $C$DW$222, DW_AT_external
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$222, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$222, DW_AT_TI_begin_line(0x233)
	.dwattr $C$DW$222, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$222, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 564,column 1,is_stmt,address _CreateSPICBoard_Tsk,isa 0

	.dwfde $C$DW$CIE, _CreateSPICBoard_Tsk
;----------------------------------------------------------------------
; 563 | int CreateSPICBoard_Tsk() //  C_Board                                  
; 565 | CPU_INT08U os_err;                                                     
; 567 | //-----------------------------------                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CreateSPICBoard_Tsk          FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            9 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CreateSPICBoard_Tsk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$223	.dwtag  DW_TAG_variable
	.dwattr $C$DW$223, DW_AT_name("os_err")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$223, DW_AT_location[DW_OP_breg20 -10]

	.dwpsn	file "../app.c",line 568,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | bThereAssistantThread = 1; // …Ë÷√ ∏®÷˙œﬂ≥Ã¥Ê‘⁄±Í÷æ                    
;----------------------------------------------------------------------
        MOVW      DP,#_bThereAssistantThread ; [CPU_U] 
        MOVB      @_bThereAssistantThread,#1,UNC ; [CPU_] |568| 
	.dwpsn	file "../app.c",line 569,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | OSTaskCreateExt(WR_CBoard ,                                            
; 570 |                 (void    *)0,                                          
; 571 |                 (CPU_STK *)&ReadSPIStack[0],                /*  */     
; 572 |                 (INT8U    )READCBOARDPRIO,                             
; 573 |                 (INT16U   )READCBOARDPRIO,                             
; 574 |                 (CPU_STK *)&ReadSPIStack[SPI_READ_SIZE - 1u],       /*
;     | 512  */                                                                
; 575 |                 (INT32U   )SPI_READ_SIZE,
;     |              /* Ø∏ 512 */                                              
; 576 |                 (void    *)0,
;     |                                                      /*  TCB */        
; 577 |                 (INT16U   )(OS_TASK_OPT_STK_CHK | OS_TASK_OPT_STK_CLR))
;     | ;    /* OPTION */                                                      
; 578 |     //------- ----------------                                         
;----------------------------------------------------------------------
        MOVL      XAR5,#_ReadSPIStack   ; [CPU_U] |569| 
        MOVL      XAR4,#_ReadSPIStack+1023 ; [CPU_U] |569| 
        MOVB      ACC,#0                ; [CPU_] |569| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |569| 
        MOVL      XAR6,#1024            ; [CPU_U] |569| 
        MOVB      *-SP[3],#10,UNC       ; [CPU_] |569| 
        MOVB      *-SP[4],#10,UNC       ; [CPU_] |569| 
        MOVB      XAR5,#0               ; [CPU_] |569| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |569| 
        MOVL      XAR4,#_WR_CBoard      ; [CPU_U] |569| 
        MOVL      *-SP[8],ACC           ; [CPU_] |569| 
        MOVL      ACC,XAR6              ; [CPU_] |569| 
        MOVB      *-SP[9],#3,UNC        ; [CPU_] |569| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_OSTaskCreateExt")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_OSTaskCreateExt     ; [CPU_] |569| 
        ; call occurs [#_OSTaskCreateExt] ; [] |569| 
	.dwpsn	file "../app.c",line 579,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 579 | OSTaskNameSet(READCBOARDPRIO, (INT8U *)(void *)"CBo", &os_err);  //    
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |579| 
        MOVB      AL,#10                ; [CPU_] |579| 
        MOVL      XAR4,#$C$FSL14        ; [CPU_U] |579| 
        SUBB      XAR5,#10              ; [CPU_U] |579| 
        MOVZ      AR5,AR5               ; [CPU_] |579| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_OSTaskNameSet")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_OSTaskNameSet       ; [CPU_] |579| 
        ; call occurs [#_OSTaskNameSet] ; [] |579| 
	.dwpsn	file "../app.c",line 580,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[10]           ; [CPU_] |580| 
	.dwpsn	file "../app.c",line 581,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$222, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$222, DW_AT_TI_end_line(0x245)
	.dwattr $C$DW$222, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$222

	.sect	".text"
	.clink
	.global	_ShowStack

$C$DW$227	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$227, DW_AT_name("ShowStack")
	.dwattr $C$DW$227, DW_AT_low_pc(_ShowStack)
	.dwattr $C$DW$227, DW_AT_high_pc(0x00)
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_ShowStack")
	.dwattr $C$DW$227, DW_AT_external
	.dwattr $C$DW$227, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$227, DW_AT_TI_begin_line(0x249)
	.dwattr $C$DW$227, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$227, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "../app.c",line 586,column 1,is_stmt,address _ShowStack,isa 0

	.dwfde $C$DW$CIE, _ShowStack
;----------------------------------------------------------------------
; 585 | void ShowStack(void) //                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ShowStack                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ShowStack:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$228	.dwtag  DW_TAG_variable
	.dwattr $C$DW$228, DW_AT_name("cpu_sr")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$228, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "../app.c",line 587,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |587| 
	.dwpsn	file "../app.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | if(bStackDisp){                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_bStackDisp       ; [CPU_U] 
        MOV       AL,@_bStackDisp       ; [CPU_] |589| 
        B         $C$L9,EQ              ; [CPU_] |589| 
        ; branchcc occurs ; [] |589| 
	.dwpsn	file "../app.c",line 590,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 590 | DisplayTaskStack ();                                                   
;----------------------------------------------------------------------
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_DisplayTaskStack")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_DisplayTaskStack    ; [CPU_] |590| 
        ; call occurs [#_DisplayTaskStack] ; [] |590| 
	.dwpsn	file "../app.c",line 591,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 591 | OS_ENTER_CRITICAL();                                                   
;----------------------------------------------------------------------
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_OS_CPU_SR_Save")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_OS_CPU_SR_Save      ; [CPU_] |591| 
        ; call occurs [#_OS_CPU_SR_Save] ; [] |591| 
        MOV       *-SP[1],AL            ; [CPU_] |591| 
	.dwpsn	file "../app.c",line 593,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | OSCPUUsage = 0; //  0                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_OSCPUUsage       ; [CPU_U] 
        MOV       @_OSCPUUsage,#0       ; [CPU_] |593| 
	.dwpsn	file "../app.c",line 594,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 594 | OS_EXIT_CRITICAL();                                                    
;----------------------------------------------------------------------
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_name("_OS_CPU_SR_Restore")
	.dwattr $C$DW$231, DW_AT_TI_call

        LCR       #_OS_CPU_SR_Restore   ; [CPU_] |594| 
        ; call occurs [#_OS_CPU_SR_Restore] ; [] |594| 
	.dwpsn	file "../app.c",line 596,column 1,is_stmt,isa 0
$C$L9:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$227, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$227, DW_AT_TI_end_line(0x254)
	.dwattr $C$DW$227, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$227

	.sect	".text"
	.clink
	.global	_DisplayTaskStack

$C$DW$233	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$233, DW_AT_name("DisplayTaskStack")
	.dwattr $C$DW$233, DW_AT_low_pc(_DisplayTaskStack)
	.dwattr $C$DW$233, DW_AT_high_pc(0x00)
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_DisplayTaskStack")
	.dwattr $C$DW$233, DW_AT_external
	.dwattr $C$DW$233, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$233, DW_AT_TI_begin_line(0x25f)
	.dwattr $C$DW$233, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$233, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "../app.c",line 608,column 1,is_stmt,address _DisplayTaskStack,isa 0

	.dwfde $C$DW$CIE, _DisplayTaskStack
;----------------------------------------------------------------------
; 607 | void  DisplayTaskStack (void) // // MiscellaneApp                      
; 609 | OS_TCB      *ptcb;                                                     
; 610 | INT8U        prio;                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DisplayTaskStack             FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_DisplayTaskStack:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
$C$DW$234	.dwtag  DW_TAG_variable
	.dwattr $C$DW$234, DW_AT_name("ptcb")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_ptcb")
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$234, DW_AT_location[DW_OP_breg20 -8]

$C$DW$235	.dwtag  DW_TAG_variable
	.dwattr $C$DW$235, DW_AT_name("prio")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_prio")
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$235, DW_AT_location[DW_OP_breg20 -9]

$C$DW$236	.dwtag  DW_TAG_variable
	.dwattr $C$DW$236, DW_AT_name("i")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$236, DW_AT_location[DW_OP_breg20 -10]

$C$DW$237	.dwtag  DW_TAG_variable
	.dwattr $C$DW$237, DW_AT_name("cpu_sr")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$237, DW_AT_location[DW_OP_breg20 -11]

	.dwpsn	file "../app.c",line 611,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | int             i = 0;                                                 
;----------------------------------------------------------------------
        MOV       *-SP[10],#0           ; [CPU_] |611| 
	.dwpsn	file "../app.c",line 612,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 612 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |612| 
	.dwpsn	file "../app.c",line 615,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 615 | for (prio = 0u; prio <= OS_TASK_IDLE_PRIO; prio++) {                   
;----------------------------------------------------------------------
        MOV       *-SP[9],#0            ; [CPU_] |615| 
	.dwpsn	file "../app.c",line 615,column 21,is_stmt,isa 0
        MOV       AL,*-SP[9]            ; [CPU_] |615| 
        CMPB      AL,#15                ; [CPU_] |615| 
        B         $C$L14,HI             ; [CPU_] |615| 
        ; branchcc occurs ; [] |615| 
$C$L10:    
	.dwpsn	file "../app.c",line 616,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | ptcb = OSTCBPrioTbl[prio];                                             
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOVL      XAR4,#_OSTCBPrioTbl   ; [CPU_U] |616| 
        MOV       ACC,*-SP[9] << 1      ; [CPU_] |616| 
        ADDL      XAR4,ACC              ; [CPU_] |616| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |616| 
        MOVL      *-SP[8],ACC           ; [CPU_] |616| 
	.dwpsn	file "../app.c",line 617,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 617 | if (ptcb != (OS_TCB *)0) {                               /* Make sure t
;     | ask 'ptcb' is ...   */                                                 
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] |617| 
        B         $C$L13,EQ             ; [CPU_] |617| 
        ; branchcc occurs ; [] |617| 
	.dwpsn	file "../app.c",line 618,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 618 | if (ptcb != OS_TCB_RESERVED) {                       /* ... still valid
;     | .               */                                                     
; 619 |                     //if(pStr)      // ÊúâÂÜÖÂ≠ ÊòæÁ§∫                 
; 620 |                     //{                                                
; 621 |                             long FreeStk;                              
; 622 |                             //long used;                               
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |618| 
        CMPL      ACC,*-SP[8]           ; [CPU_] |618| 
        B         $C$L13,EQ             ; [CPU_] |618| 
        ; branchcc occurs ; [] |618| 

$C$DW$238	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$238, DW_AT_low_pc(0x00)
	.dwattr $C$DW$238, DW_AT_high_pc(0x00)
$C$DW$239	.dwtag  DW_TAG_variable
	.dwattr $C$DW$239, DW_AT_name("FreeStk")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_FreeStk")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_breg20 -14]

	.dwpsn	file "../app.c",line 623,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 623 | CPU_CRITICAL_ENTER();                                                  
;----------------------------------------------------------------------
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$240, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |623| 
        ; call occurs [#_CPU_SR_Save] ; [] |623| 
        MOV       *-SP[11],AL           ; [CPU_] |623| 
	.dwpsn	file "../app.c",line 624,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | FreeStk = ptcb->OSTCBStkSize-ptcb->OSTCBStkUsed;                       
; 625 | //used = ptcb->OSTCBStkUsed;                                           
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[8]          ; [CPU_] |624| 
        MOVB      ACC,#40               ; [CPU_] |624| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |624| 
        MOVL      XAR4,ACC              ; [CPU_] |624| 
        MOVL      ACC,*+XAR5[6]         ; [CPU_] |624| 
        SUBL      ACC,*+XAR4[0]         ; [CPU_] |624| 
        MOVL      *-SP[14],ACC          ; [CPU_] |624| 
	.dwpsn	file "../app.c",line 626,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | CPU_CRITICAL_EXIT();                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |626| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |626| 
        ; call occurs [#_CPU_SR_Restore] ; [] |626| 
	.dwpsn	file "../app.c",line 628,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | if(++i %9 == 1)                                                        
;----------------------------------------------------------------------
        INC       *-SP[10]              ; [CPU_] |628| 
        MOVB      AH,#9                 ; [CPU_] |628| 
        MOV       AL,*-SP[10]           ; [CPU_] |628| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("I$$MOD")
	.dwattr $C$DW$242, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |628| 
        ; call occurs [#I$$MOD] ; [] |628| 
        CMPB      AL,#1                 ; [CPU_] |628| 
        B         $C$L11,NEQ            ; [CPU_] |628| 
        ; branchcc occurs ; [] |628| 
	.dwpsn	file "../app.c",line 629,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | ssprintf("\n%s%-5ld",(char *)ptcb->OSTCBTaskName,FreeStk);             
; 630 | else                                                                   
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL15        ; [CPU_U] |629| 
        MOVB      ACC,#42               ; [CPU_] |629| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |629| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |629| 
        MOVL      XAR4,ACC              ; [CPU_] |629| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |629| 
        MOVL      *-SP[4],ACC           ; [CPU_] |629| 
        MOVL      ACC,*-SP[14]          ; [CPU_] |629| 
        MOVL      *-SP[6],ACC           ; [CPU_] |629| 
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("_ssprintf")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |629| 
        ; call occurs [#_ssprintf] ; [] |629| 
        B         $C$L12,UNC            ; [CPU_] |629| 
        ; branch occurs ; [] |629| 
$C$L11:    
	.dwpsn	file "../app.c",line 631,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | ssprintf("%s%-5ld",(char *)ptcb->OSTCBTaskName,FreeStk);               
; 632 | //}                                                                    
;----------------------------------------------------------------------
        MOVL      XAR5,#$C$FSL16        ; [CPU_U] |631| 
        MOVB      ACC,#42               ; [CPU_] |631| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |631| 
        ADDL      ACC,*-SP[8]           ; [CPU_] |631| 
        MOVL      XAR4,ACC              ; [CPU_] |631| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |631| 
        MOVL      *-SP[4],ACC           ; [CPU_] |631| 
        MOVL      ACC,*-SP[14]          ; [CPU_] |631| 
        MOVL      *-SP[6],ACC           ; [CPU_] |631| 
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_name("_ssprintf")
	.dwattr $C$DW$244, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |631| 
        ; call occurs [#_ssprintf] ; [] |631| 
$C$L12:    
	.dwendtag $C$DW$238

$C$L13:    
	.dwpsn	file "../app.c",line 615,column 48,is_stmt,isa 0
        INC       *-SP[9]               ; [CPU_] |615| 
	.dwpsn	file "../app.c",line 615,column 21,is_stmt,isa 0
        MOV       AL,*-SP[9]            ; [CPU_] |615| 
        CMPB      AL,#15                ; [CPU_] |615| 
        B         $C$L10,LOS            ; [CPU_] |615| 
        ; branchcc occurs ; [] |615| 
$C$L14:    
	.dwpsn	file "../app.c",line 637,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | ssprintf(" P:%-5d",OSCPUUsage);                                        
;----------------------------------------------------------------------
        MOVW      DP,#_OSCPUUsage       ; [CPU_U] 
        MOVL      XAR4,#$C$FSL17        ; [CPU_U] |637| 
        MOV       AL,@_OSCPUUsage       ; [CPU_] |637| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |637| 
        MOV       *-SP[3],AL            ; [CPU_] |637| 
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_ssprintf")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |637| 
        ; call occurs [#_ssprintf] ; [] |637| 
	.dwpsn	file "../app.c",line 639,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$233, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$233, DW_AT_TI_end_line(0x27f)
	.dwattr $C$DW$233, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$233

	.sect	".text"
	.clink
	.global	_CanOpen_TSK

$C$DW$247	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$247, DW_AT_name("CanOpen_TSK")
	.dwattr $C$DW$247, DW_AT_low_pc(_CanOpen_TSK)
	.dwattr $C$DW$247, DW_AT_high_pc(0x00)
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_CanOpen_TSK")
	.dwattr $C$DW$247, DW_AT_external
	.dwattr $C$DW$247, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$247, DW_AT_TI_begin_line(0x281)
	.dwattr $C$DW$247, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$247, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 642,column 1,is_stmt,address _CanOpen_TSK,isa 0

	.dwfde $C$DW$CIE, _CanOpen_TSK
$C$DW$248	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$248, DW_AT_name("pdata")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 641 | void CanOpen_TSK(void *pdata) // canopen                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CanOpen_TSK                  FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_CanOpen_TSK:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$249	.dwtag  DW_TAG_variable
	.dwattr $C$DW$249, DW_AT_name("pdata")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$249, DW_AT_location[DW_OP_breg20 -6]

$C$DW$250	.dwtag  DW_TAG_variable
	.dwattr $C$DW$250, DW_AT_name("os_err")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_breg20 -7]

$C$DW$251	.dwtag  DW_TAG_variable
	.dwattr $C$DW$251, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 643 | INT8U os_err;                                                          
; 644 | OS_FLAGS Flags_rdy;                                                    
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR4          ; [CPU_] |642| 
	.dwpsn	file "../app.c",line 646,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | while(1)                                                               
;----------------------------------------------------------------------
$C$L15:    
	.dwpsn	file "../app.c",line 648,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 648 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x00FF,  /* 0,1,2,3 ,8*/    
; 649 |                                             OS_FLAG_WAIT_SET_ANY
;     |      /* »Œ“‚Œª */                                                      
; 650 |                                                     | OS_FLAG_CONSUME,
;     |              /* «Â≥˝÷∏∂® ¬º˛±Í÷æŒª */                                  
; 651 |                                             0,  &os_err
;     |                      /* Œﬁœﬁ µ»¥˝£¨ªÚ  ’µΩ–≈∫≈  */                     
; 652 |                                );                                      
;----------------------------------------------------------------------
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVZ      AR5,SP                ; [CPU_] |648| 
        MOVB      XAR6,#0               ; [CPU_] |648| 
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |648| 
        MOVB      ACC,#255              ; [CPU_] |648| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |648| 
        SUBB      XAR5,#7               ; [CPU_U] |648| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |648| 
        MOVZ      AR5,AR5               ; [CPU_] |648| 
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$252, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |648| 
        ; call occurs [#_OSFlagPend] ; [] |648| 
        MOVL      *-SP[10],ACC          ; [CPU_] |648| 
	.dwpsn	file "../app.c",line 653,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 653 | if(os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NONE ) // ÈùûË∂ÖÊó     
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |653| 
        CMPB      AL,#10                ; [CPU_] |653| 
        B         $C$L16,EQ             ; [CPU_] |653| 
        ; branchcc occurs ; [] |653| 
        CMPB      AL,#0                 ; [CPU_] |653| 
        B         $C$L16,EQ             ; [CPU_] |653| 
        ; branchcc occurs ; [] |653| 
	.dwpsn	file "../app.c",line 654,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 654 | OSprintf("\nCanOpen:",os_err); // ÊòæÁ§∫Âá∫È                           
; 656 | //----- canopen œÏ”¶ ----------                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |654| 
        MOVL      XAR4,#$C$FSL18        ; [CPU_U] |654| 
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_OSprintf")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |654| 
        ; call occurs [#_OSprintf] ; [] |654| 
$C$L16:    
	.dwpsn	file "../app.c",line 657,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 657 | if(bCanOpenStart && (Flags_rdy)) // 0x00FF Sem_Flg                     
;----------------------------------------------------------------------
        MOVW      DP,#_bCanOpenStart    ; [CPU_U] 
        MOV       AL,@_bCanOpenStart    ; [CPU_] |657| 
        B         $C$L15,EQ             ; [CPU_] |657| 
        ; branchcc occurs ; [] |657| 
        MOVL      ACC,*-SP[10]          ; [CPU_] |657| 
        B         $C$L15,EQ             ; [CPU_] |657| 
        ; branchcc occurs ; [] |657| 
	.dwpsn	file "../app.c",line 658,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 658 | App_CanOPenRep(Flags_rdy);      // canopen  , 8ms                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[10]          ; [CPU_] |658| 
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("_App_CanOPenRep")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #_App_CanOPenRep      ; [CPU_] |658| 
        ; call occurs [#_App_CanOPenRep] ; [] |658| 
	.dwpsn	file "../app.c",line 646,column 8,is_stmt,isa 0
        B         $C$L15,UNC            ; [CPU_] |646| 
        ; branch occurs ; [] |646| 
	.dwattr $C$DW$247, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$247, DW_AT_TI_end_line(0x295)
	.dwattr $C$DW$247, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$247

	.sect	".text"
	.clink
	.global	_TimeDispatch_TSK

$C$DW$255	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$255, DW_AT_name("TimeDispatch_TSK")
	.dwattr $C$DW$255, DW_AT_low_pc(_TimeDispatch_TSK)
	.dwattr $C$DW$255, DW_AT_high_pc(0x00)
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_TimeDispatch_TSK")
	.dwattr $C$DW$255, DW_AT_external
	.dwattr $C$DW$255, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$255, DW_AT_TI_begin_line(0x297)
	.dwattr $C$DW$255, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$255, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 664,column 1,is_stmt,address _TimeDispatch_TSK,isa 0

	.dwfde $C$DW$CIE, _TimeDispatch_TSK
$C$DW$256	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$256, DW_AT_name("pdata")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$256, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 663 | void TimeDispatch_TSK(void *pdata) //∑÷ ±∑÷∑¢≥Ã–Ú IniSetAlarm , MSetAla
;     | rm , º¸…®√Ë ”Î œÏ”¶≥Ã–Ú                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _TimeDispatch_TSK             FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_TimeDispatch_TSK:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$257	.dwtag  DW_TAG_variable
	.dwattr $C$DW$257, DW_AT_name("pdata")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$257, DW_AT_location[DW_OP_breg20 -6]

$C$DW$258	.dwtag  DW_TAG_variable
	.dwattr $C$DW$258, DW_AT_name("os_err")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_breg20 -7]

$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 665 | INT8U os_err;                                                          
; 666 | OS_FLAGS Flags_rdy;                                                    
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR4          ; [CPU_] |664| 
	.dwpsn	file "../app.c",line 668,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 668 | while (1) {                                                            
;----------------------------------------------------------------------
$C$L17:    
	.dwpsn	file "../app.c",line 669,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 669 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x0100,    /* 0,1,2,3 ,8*/  
; 670 |                                             OS_FLAG_WAIT_SET_ANY
;     |    /* »Œ“‚Œª */                                                        
; 671 |                                                     | OS_FLAG_CONSUME,
;     |            /* «Â≥˝÷∏∂® ¬º˛±Í÷æŒª */                                    
; 672 |                                             1500,  &os_err
;     |            /* 3s  µ»¥˝£¨ªÚ  ’µΩ–≈∫≈  */                                
; 673 |                                );                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#256             ; [CPU_U] |669| 
        MOVZ      AR5,SP                ; [CPU_] |669| 
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |669| 
        MOVL      ACC,XAR4              ; [CPU_] |669| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVL      XAR4,#1500            ; [CPU_U] |669| 
        SUBB      XAR5,#7               ; [CPU_U] |669| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |669| 
        MOVZ      AR5,AR5               ; [CPU_] |669| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |669| 
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |669| 
        ; call occurs [#_OSFlagPend] ; [] |669| 
        MOVL      *-SP[10],ACC          ; [CPU_] |669| 
	.dwpsn	file "../app.c",line 675,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 675 | if(os_err != OS_ERR_NONE )// ∑«≥¨ ±                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |675| 
        B         $C$L18,EQ             ; [CPU_] |675| 
        ; branchcc occurs ; [] |675| 
	.dwpsn	file "../app.c",line 676,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 676 | OSprintf("\nMtime:",os_err); // œ‘ æ≥ˆ¥Ì¬Î                             
; 677 | else                                                                   
; 679 | //----- ∂® ± ∑÷∑¢  œÏ”¶ , ∑« 10ms ----------                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |676| 
        MOVL      XAR4,#$C$FSL19        ; [CPU_U] |676| 
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_name("_OSprintf")
	.dwattr $C$DW$261, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |676| 
        ; call occurs [#_OSprintf] ; [] |676| 
        B         $C$L17,UNC            ; [CPU_] |676| 
        ; branch occurs ; [] |676| 
$C$L18:    
	.dwpsn	file "../app.c",line 680,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 680 | if(Flags_rdy&0x0100) // Sem_Flg 0x0100                                 
;----------------------------------------------------------------------
        TBIT      *-SP[10],#8           ; [CPU_] |680| 
        B         $C$L17,NTC            ; [CPU_] |680| 
        ; branchcc occurs ; [] |680| 
	.dwpsn	file "../app.c",line 681,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 681 | MtimeDispatch();        //  ∂® ± ∑÷∑¢ , ∫¨ º¸…®√Ë ”Î º¸œÏ”¶            
;----------------------------------------------------------------------
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_name("_MtimeDispatch")
	.dwattr $C$DW$262, DW_AT_TI_call

        LCR       #_MtimeDispatch       ; [CPU_] |681| 
        ; call occurs [#_MtimeDispatch] ; [] |681| 
	.dwpsn	file "../app.c",line 668,column 12,is_stmt,isa 0
        B         $C$L17,UNC            ; [CPU_] |668| 
        ; branch occurs ; [] |668| 
	.dwattr $C$DW$255, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$255, DW_AT_TI_end_line(0x2ad)
	.dwattr $C$DW$255, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$255

	.sect	".text"
	.clink
	.global	_WR485Bus

$C$DW$263	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$263, DW_AT_name("WR485Bus")
	.dwattr $C$DW$263, DW_AT_low_pc(_WR485Bus)
	.dwattr $C$DW$263, DW_AT_high_pc(0x00)
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_WR485Bus")
	.dwattr $C$DW$263, DW_AT_external
	.dwattr $C$DW$263, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$263, DW_AT_TI_begin_line(0x2b6)
	.dwattr $C$DW$263, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$263, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 695,column 1,is_stmt,address _WR485Bus,isa 0

	.dwfde $C$DW$CIE, _WR485Bus
$C$DW$264	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$264, DW_AT_name("pdata")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$264, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 694 | void WR485Bus(void *pdata) // C ø⁄ 485 Õ®–≈                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WR485Bus                     FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_WR485Bus:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$265	.dwtag  DW_TAG_variable
	.dwattr $C$DW$265, DW_AT_name("pdata")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$265, DW_AT_location[DW_OP_breg20 -6]

$C$DW$266	.dwtag  DW_TAG_variable
	.dwattr $C$DW$266, DW_AT_name("os_err")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$266, DW_AT_location[DW_OP_breg20 -7]

$C$DW$267	.dwtag  DW_TAG_variable
	.dwattr $C$DW$267, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$267, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 696 | INT8U os_err;                                                          
; 697 | OS_FLAGS Flags_rdy;                                                    
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR4          ; [CPU_] |695| 
	.dwpsn	file "../app.c",line 699,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 699 | while (1) {                                                            
;----------------------------------------------------------------------
$C$L19:    
	.dwpsn	file "../app.c",line 700,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 700 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)(0x81A00 | (1L<<26 | 1L<<21
;     | | 1L<<22 | 1L<< 23 | 1L << 24 | 1L << 25 )),         /*0x80200 0x200,0x
;     | 400*/                                                                  
; 701 |                                             OS_FLAG_WAIT_SET_ANY
;     |      /*  */                                                            
; 702 |                                                     | OS_FLAG_CONSUME,
;     |              /*  */                                                    
; 703 |                                             500,  &os_err
;     |              /* 1s  µ»¥˝ */                                            
; 704 |                                );                                      
;----------------------------------------------------------------------
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |700| 
        MOVL      XAR4,#500             ; [CPU_U] |700| 
        MOVZ      AR5,SP                ; [CPU_] |700| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOV       AL,#6656              ; [CPU_] |700| 
        MOV       AH,#2024              ; [CPU_] |700| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |700| 
        SUBB      XAR5,#7               ; [CPU_U] |700| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |700| 
        MOVZ      AR5,AR5               ; [CPU_] |700| 
$C$DW$268	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$268, DW_AT_low_pc(0x00)
	.dwattr $C$DW$268, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$268, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |700| 
        ; call occurs [#_OSFlagPend] ; [] |700| 
        MOVL      *-SP[10],ACC          ; [CPU_] |700| 
	.dwpsn	file "../app.c",line 706,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 706 | if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) //              
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |706| 
        B         $C$L20,EQ             ; [CPU_] |706| 
        ; branchcc occurs ; [] |706| 
        CMPB      AL,#10                ; [CPU_] |706| 
        B         $C$L20,EQ             ; [CPU_] |706| 
        ; branchcc occurs ; [] |706| 
	.dwpsn	file "../app.c",line 707,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 707 | OSprintf("\nWr485:",os_err); //                                        
; 708 | else                                                                   
; 710 | //----- SCIC 485  ----------                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |707| 
        MOVL      XAR4,#$C$FSL20        ; [CPU_U] |707| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("_OSprintf")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |707| 
        ; call occurs [#_OSprintf] ; [] |707| 
        B         $C$L19,UNC            ; [CPU_] |707| 
        ; branch occurs ; [] |707| 
$C$L20:    
	.dwpsn	file "../app.c",line 711,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 711 | if(Flags_rdy&0x0200 || (os_err != OS_ERR_TIMEOUT && os_err != OS_ERR_NO
;     | NE) ) // 485 ªÚ  æØ±®°£ ≥¨ ±≤ªœÏ”¶ Sem_Flg 0x0200 ,  MotorsFlags       
;----------------------------------------------------------------------
        TBIT      *-SP[10],#9           ; [CPU_] |711| 
        B         $C$L21,TC             ; [CPU_] |711| 
        ; branchcc occurs ; [] |711| 
        CMPB      AL,#10                ; [CPU_] |711| 
        B         $C$L23,EQ             ; [CPU_] |711| 
        ; branchcc occurs ; [] |711| 
        CMPB      AL,#0                 ; [CPU_] |711| 
        B         $C$L23,EQ             ; [CPU_] |711| 
        ; branchcc occurs ; [] |711| 
$C$L21:    
	.dwpsn	file "../app.c",line 713,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 713 | if(Flags_rdy&0x0200) // Sem_Flg 0x0200,  MotorsFlags                   
;----------------------------------------------------------------------
        TBIT      *-SP[10],#9           ; [CPU_] |713| 
        B         $C$L22,NTC            ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
	.dwpsn	file "../app.c",line 714,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 714 | {       ReadAllMotorErrorCode(UserReadBit);     }//                    
;----------------------------------------------------------------------
        MOVW      DP,#_UserReadBit      ; [CPU_U] 
        MOV       AL,@_UserReadBit      ; [CPU_] |714| 
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_name("_ReadAllMotorErrorCode")
	.dwattr $C$DW$270, DW_AT_TI_call

        LCR       #_ReadAllMotorErrorCode ; [CPU_] |714| 
        ; call occurs [#_ReadAllMotorErrorCode] ; [] |714| 
	.dwpsn	file "../app.c",line 714,column 43,is_stmt,isa 0
        B         $C$L23,UNC            ; [CPU_] |714| 
        ; branch occurs ; [] |714| 
$C$L22:    
	.dwpsn	file "../app.c",line 715,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | else if(dspstatus == DSPALARM && MotorsFlags)  //  0.5s                
;----------------------------------------------------------------------
        MOVW      DP,#_dspstatus        ; [CPU_U] 
        MOV       AL,@_dspstatus        ; [CPU_] |715| 
        CMPB      AL,#24                ; [CPU_] |715| 
        B         $C$L23,NEQ            ; [CPU_] |715| 
        ; branchcc occurs ; [] |715| 
        MOVW      DP,#_MotorsFlags      ; [CPU_U] 
        MOV       AL,@_MotorsFlags      ; [CPU_] |715| 
        B         $C$L23,EQ             ; [CPU_] |715| 
        ; branchcc occurs ; [] |715| 
	.dwpsn	file "../app.c",line 716,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 716 | {       ReadAllMotorErrorCode(MotorsFlags);     }//   MotorsFlags      
;----------------------------------------------------------------------
        MOV       AL,@_MotorsFlags      ; [CPU_] |716| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_ReadAllMotorErrorCode")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_ReadAllMotorErrorCode ; [CPU_] |716| 
        ; call occurs [#_ReadAllMotorErrorCode] ; [] |716| 
$C$L23:    
	.dwpsn	file "../app.c",line 718,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 718 | if(Flags_rdy&0x80000) // œÚCø⁄FZ1∞Â–¥—π¡¶                              
;----------------------------------------------------------------------
        TBIT      *-SP[9],#3            ; [CPU_] |718| 
        B         $C$L24,NTC            ; [CPU_] |718| 
        ; branchcc occurs ; [] |718| 
	.dwpsn	file "../app.c",line 720,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 720 | WriteNvaPressure(); //œÚCø⁄FZ1∞Â–¥—π¡¶                                 
; 722 | //---- Scia,scic ÆÂ-------SCIA,SCIC º¸÷µ œÏ”¶ ---------                
;----------------------------------------------------------------------
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_WriteNvaPressure")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_WriteNvaPressure    ; [CPU_] |720| 
        ; call occurs [#_WriteNvaPressure] ; [] |720| 
$C$L24:    
	.dwpsn	file "../app.c",line 723,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 723 | if(Flags_rdy&0x0800) //  Sem_Flg 0x0800                                
;----------------------------------------------------------------------
        TBIT      *-SP[10],#11          ; [CPU_] |723| 
        B         $C$L25,NTC            ; [CPU_] |723| 
        ; branchcc occurs ; [] |723| 
	.dwpsn	file "../app.c",line 725,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 725 | KeyResponse();  //SCIA,SCIC º¸÷µ œÏ”¶                                  
; 727 | //--dsp io  XIN6Key,dspkey,Transkey, DSP º¸œÏ”¶ --------               
;----------------------------------------------------------------------
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_KeyResponse")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_KeyResponse         ; [CPU_] |725| 
        ; call occurs [#_KeyResponse] ; [] |725| 
$C$L25:    
	.dwpsn	file "../app.c",line 728,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 728 | if(Flags_rdy&0x1000) // dsp ÆÂ Sem_Flg 0x1000                          
;----------------------------------------------------------------------
        TBIT      *-SP[10],#12          ; [CPU_] |728| 
        B         $C$L26,NTC            ; [CPU_] |728| 
        ; branchcc occurs ; [] |728| 
	.dwpsn	file "../app.c",line 730,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 730 | DspKeyRep();    // dsp IO  dsp IO                                      
; 732 | //------- π¶ƒ‹¿©’π----”… SetSem_Flg …Ë÷√------------------             
;----------------------------------------------------------------------
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_DspKeyRep")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_DspKeyRep           ; [CPU_] |730| 
        ; call occurs [#_DspKeyRep] ; [] |730| 
$C$L26:    
	.dwpsn	file "../app.c",line 733,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 733 | if(Flags_rdy&(1L<<26)){                                                
;----------------------------------------------------------------------
        TBIT      *-SP[9],#10           ; [CPU_] |733| 
        B         $C$L27,NTC            ; [CPU_] |733| 
        ; branchcc occurs ; [] |733| 
	.dwpsn	file "../app.c",line 734,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 734 | UncodeZipfile_Frame_Thread();   // Ω‚—π“ª÷° ˝æ›                        
;----------------------------------------------------------------------
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_UncodeZipfile_Frame_Thread")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_UncodeZipfile_Frame_Thread ; [CPU_] |734| 
        ; call occurs [#_UncodeZipfile_Frame_Thread] ; [] |734| 
$C$L27:    
	.dwpsn	file "../app.c",line 736,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | if(Flags_rdy&(1L<<21)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 739,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | if(Flags_rdy&(1L<<22)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 742,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 742 | if(Flags_rdy&(1L<<23)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 745,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 745 | if(Flags_rdy&(1L<<24)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 748,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 748 | if(Flags_rdy&(1L<<25)){                                                
;----------------------------------------------------------------------
        TBIT      *-SP[9],#9            ; [CPU_] |748| 
        B         $C$L19,NTC            ; [CPU_] |748| 
        ; branchcc occurs ; [] |748| 
	.dwpsn	file "../app.c",line 699,column 12,is_stmt,isa 0
        B         $C$L19,UNC            ; [CPU_] |699| 
        ; branch occurs ; [] |699| 
	.dwattr $C$DW$263, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$263, DW_AT_TI_end_line(0x2f1)
	.dwattr $C$DW$263, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$263

	.sect	".text"
	.clink

$C$DW$276	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$276, DW_AT_name("SciaAndKeyRep_thread")
	.dwattr $C$DW$276, DW_AT_low_pc(_SciaAndKeyRep_thread)
	.dwattr $C$DW$276, DW_AT_high_pc(0x00)
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_SciaAndKeyRep_thread")
	.dwattr $C$DW$276, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$276, DW_AT_TI_begin_line(0x2f4)
	.dwattr $C$DW$276, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$276, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 757,column 1,is_stmt,address _SciaAndKeyRep_thread,isa 0

	.dwfde $C$DW$CIE, _SciaAndKeyRep_thread
$C$DW$277	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$277, DW_AT_name("pdata")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 756 | void SciaAndKeyRep_thread(void *pdata) // º¸…®√Ë œﬂ≥Ã                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SciaAndKeyRep_thread         FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_SciaAndKeyRep_thread:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$278	.dwtag  DW_TAG_variable
	.dwattr $C$DW$278, DW_AT_name("pdata")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$278, DW_AT_location[DW_OP_breg20 -6]

$C$DW$279	.dwtag  DW_TAG_variable
	.dwattr $C$DW$279, DW_AT_name("os_err")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$279, DW_AT_location[DW_OP_breg20 -7]

$C$DW$280	.dwtag  DW_TAG_variable
	.dwattr $C$DW$280, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$280, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 758 | INT8U os_err;                                                          
; 759 | OS_FLAGS Flags_rdy;                                                    
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR4          ; [CPU_] |757| 
	.dwpsn	file "../app.c",line 761,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 761 | while (1) {                                                            
;----------------------------------------------------------------------
$C$L28:    
	.dwpsn	file "../app.c",line 762,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 762 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)0x400,   /* 0x400,0x800*/   
; 763 |                                             OS_FLAG_WAIT_SET_ANY       
; 764 |                                                     | OS_FLAG_CONSUME,
;     |              /*  */                                                    
; 765 |                                             1000,  &os_err
;     |              /* 2s  ≥¨ ±“Á≥ˆ  */                                       
; 766 |                                );                                      
;----------------------------------------------------------------------
        MOVL      XAR4,#1024            ; [CPU_U] |762| 
        MOVZ      AR5,SP                ; [CPU_] |762| 
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |762| 
        MOVL      ACC,XAR4              ; [CPU_] |762| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVL      XAR4,#1000            ; [CPU_U] |762| 
        SUBB      XAR5,#7               ; [CPU_U] |762| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |762| 
        MOVZ      AR5,AR5               ; [CPU_] |762| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |762| 
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |762| 
        ; call occurs [#_OSFlagPend] ; [] |762| 
        MOVL      *-SP[10],ACC          ; [CPU_] |762| 
	.dwpsn	file "../app.c",line 768,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 768 | if(bUpdate_Enable) { bUpdate_Enable = 0; ResetToBootLoad();}           
;----------------------------------------------------------------------
        MOVW      DP,#_bUpdate_Enable   ; [CPU_U] 
        MOV       AL,@_bUpdate_Enable   ; [CPU_] |768| 
        B         $C$L29,EQ             ; [CPU_] |768| 
        ; branchcc occurs ; [] |768| 
	.dwpsn	file "../app.c",line 768,column 27,is_stmt,isa 0
        MOV       @_bUpdate_Enable,#0   ; [CPU_] |768| 
	.dwpsn	file "../app.c",line 768,column 47,is_stmt,isa 0
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("_ResetToBootLoad")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #_ResetToBootLoad     ; [CPU_] |768| 
        ; call occurs [#_ResetToBootLoad] ; [] |768| 
$C$L29:    
	.dwpsn	file "../app.c",line 769,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 769 | if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) //              
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |769| 
        B         $C$L30,EQ             ; [CPU_] |769| 
        ; branchcc occurs ; [] |769| 
        CMPB      AL,#10                ; [CPU_] |769| 
        B         $C$L30,EQ             ; [CPU_] |769| 
        ; branchcc occurs ; [] |769| 
	.dwpsn	file "../app.c",line 770,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 770 | OSprintf("\nScia_Key:",os_err); // ∑«≥¨ ± ≥ˆ¥Ì                         
; 771 | else                                                                   
; 773 | //----- SCIA   ----- ˝æ›∂¡»° ”ÎœÏ”¶   -----                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |770| 
        MOVL      XAR4,#$C$FSL21        ; [CPU_U] |770| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_OSprintf")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |770| 
        ; call occurs [#_OSprintf] ; [] |770| 
        B         $C$L28,UNC            ; [CPU_] |770| 
        ; branch occurs ; [] |770| 
$C$L30:    
	.dwpsn	file "../app.c",line 774,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 774 | if(Flags_rdy&0x0400) // Sem_Flg 0x0400 , SCIA £¨                       
;----------------------------------------------------------------------
        TBIT      *-SP[10],#10          ; [CPU_] |774| 
        B         $C$L28,NTC            ; [CPU_] |774| 
        ; branchcc occurs ; [] |774| 
	.dwpsn	file "../app.c",line 776,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 776 | ScaCmdRepandGetKey();   //  ˝æ›¥¶¿Ì°£”…  ReadSicaToIntBuff º§ªÓ °£     
;----------------------------------------------------------------------
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_ScaCmdRepandGetKey")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_ScaCmdRepandGetKey  ; [CPU_] |776| 
        ; call occurs [#_ScaCmdRepandGetKey] ; [] |776| 
	.dwpsn	file "../app.c",line 761,column 12,is_stmt,isa 0
        B         $C$L28,UNC            ; [CPU_] |761| 
        ; branch occurs ; [] |761| 
	.dwattr $C$DW$276, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$276, DW_AT_TI_end_line(0x30d)
	.dwattr $C$DW$276, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$276

	.sect	".text"
	.clink
	.global	_WR_CBoard

$C$DW$285	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$285, DW_AT_name("WR_CBoard")
	.dwattr $C$DW$285, DW_AT_low_pc(_WR_CBoard)
	.dwattr $C$DW$285, DW_AT_high_pc(0x00)
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_WR_CBoard")
	.dwattr $C$DW$285, DW_AT_external
	.dwattr $C$DW$285, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$285, DW_AT_TI_begin_line(0x319)
	.dwattr $C$DW$285, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$285, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "../app.c",line 794,column 1,is_stmt,address _WR_CBoard,isa 0

	.dwfde $C$DW$CIE, _WR_CBoard
$C$DW$286	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$286, DW_AT_name("pdatax")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_pdatax")
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$286, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 793 | void WR_CBoard(void *pdatax) //   SPI C Board    CcomFinishSem , PCCmdB
;     | ox , Õ¨ ±  ◊ˆ “ª–© Õ¨≤Ω  µ ±»ŒŒÒ                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WR_CBoard                    FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 12 Auto,  0 SOE     *
;***************************************************************

_WR_CBoard:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -14
$C$DW$287	.dwtag  DW_TAG_variable
	.dwattr $C$DW$287, DW_AT_name("pdatax")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_pdatax")
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$287, DW_AT_location[DW_OP_breg20 -2]

$C$DW$288	.dwtag  DW_TAG_variable
	.dwattr $C$DW$288, DW_AT_name("os_err")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$288, DW_AT_location[DW_OP_breg20 -3]

$C$DW$289	.dwtag  DW_TAG_variable
	.dwattr $C$DW$289, DW_AT_name("MSGdata")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_MSGdata")
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$289, DW_AT_location[DW_OP_breg20 -6]

$C$DW$290	.dwtag  DW_TAG_variable
	.dwattr $C$DW$290, DW_AT_name("data")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$290, DW_AT_location[DW_OP_breg20 -7]

$C$DW$291	.dwtag  DW_TAG_variable
	.dwattr $C$DW$291, DW_AT_name("pData")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$291, DW_AT_location[DW_OP_breg20 -10]

$C$DW$292	.dwtag  DW_TAG_variable
	.dwattr $C$DW$292, DW_AT_name("Funno")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_Funno")
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$292, DW_AT_location[DW_OP_breg20 -11]

$C$DW$293	.dwtag  DW_TAG_variable
	.dwattr $C$DW$293, DW_AT_name("dlyT")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_dlyT")
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$293, DW_AT_location[DW_OP_breg20 -12]

;----------------------------------------------------------------------
; 795 | INT8U os_err;                                                          
; 796 | U32 MSGdata;                                                           
; 797 | UINT data;                                                             
; 798 | int nRet,cmd;                                                          
; 799 | void *pData;                                                           
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |794| 
	.dwpsn	file "../app.c",line 800,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 800 | INT8U Funno = 0;        // π¶ƒ‹∫≈                                      
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |800| 
	.dwpsn	file "../app.c",line 801,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 801 | int dlyT = 2000;        // 4s                                          
; 803 | //------- C  SPI -----------------                                     
;----------------------------------------------------------------------
        MOV       *-SP[12],#2000        ; [CPU_] |801| 
	.dwpsn	file "../app.c",line 804,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 804 | while (1) {  //                                                        
;----------------------------------------------------------------------
$C$L31:    
	.dwpsn	file "../app.c",line 806,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 806 | pData = OSMboxPend(CBoard_Box,dlyT,&os_err);  // 100ms  …®√Ë“ª¥Œ OSMbox
;     | Post                                                                   
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR5,SP                ; [CPU_] |806| 
        MOVW      DP,#_CBoard_Box       ; [CPU_U] 
        MOV       ACC,*-SP[12]          ; [CPU_] |806| 
        MOVL      XAR4,@_CBoard_Box     ; [CPU_] |806| 
        SUBB      XAR5,#3               ; [CPU_U] |806| 
        MOVZ      AR5,AR5               ; [CPU_] |806| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_OSMboxPend")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_OSMboxPend          ; [CPU_] |806| 
        ; call occurs [#_OSMboxPend] ; [] |806| 
        MOVL      *-SP[10],XAR4         ; [CPU_] |806| 
	.dwpsn	file "../app.c",line 807,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 807 | dlyT = 100;     // 200ms                                               
;----------------------------------------------------------------------
        MOVB      *-SP[12],#100,UNC     ; [CPU_] |807| 
	.dwpsn	file "../app.c",line 809,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 809 | if(os_err != OS_ERR_NONE && os_err != OS_ERR_TIMEOUT ) // ∑« ≥¨ ±      
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |809| 
        B         $C$L32,EQ             ; [CPU_] |809| 
        ; branchcc occurs ; [] |809| 
        CMPB      AL,#10                ; [CPU_] |809| 
        B         $C$L32,EQ             ; [CPU_] |809| 
        ; branchcc occurs ; [] |809| 
	.dwpsn	file "../app.c",line 811,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 811 | OSprintf("\nWr_CBoard:",os_err);                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |811| 
        MOVL      XAR4,#$C$FSL22        ; [CPU_U] |811| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_OSprintf")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |811| 
        ; call occurs [#_OSprintf] ; [] |811| 
	.dwpsn	file "../app.c",line 812,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 813 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L31,UNC            ; [CPU_] |812| 
        ; branch occurs ; [] |812| 
$C$L32:    
	.dwpsn	file "../app.c",line 815,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 815 | MSGdata = (U32)pData;                                                  
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[10]          ; [CPU_] |815| 
        MOVL      *-SP[6],ACC           ; [CPU_] |815| 
	.dwpsn	file "../app.c",line 817,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 817 | if(os_err == OS_ERR_TIMEOUT) //  ∂® ± “Á≥ˆ                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |817| 
        CMPB      AL,#10                ; [CPU_] |817| 
        B         $C$L33,NEQ            ; [CPU_] |817| 
        ; branchcc occurs ; [] |817| 
	.dwpsn	file "../app.c",line 819,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 819 | if(bEnSpiErrRead)                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_bEnSpiErrRead    ; [CPU_U] 
        MOV       AL,@_bEnSpiErrRead    ; [CPU_] |819| 
        B         $C$L31,EQ             ; [CPU_] |819| 
        ; branchcc occurs ; [] |819| 
	.dwpsn	file "../app.c",line 821,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 821 | if(GetCBoardData_tsk(GETCBOARDERRMARK,&data))   CBoardErrorCode = data;
;     |  //                                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |821| 
        MOVB      AL,#17                ; [CPU_] |821| 
        SUBB      XAR4,#7               ; [CPU_U] |821| 
        MOVZ      AR4,AR4               ; [CPU_] |821| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_GetCBoardData_tsk")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_GetCBoardData_tsk   ; [CPU_] |821| 
        ; call occurs [#_GetCBoardData_tsk] ; [] |821| 
        CMPB      AL,#0                 ; [CPU_] |821| 
        B         $C$L31,EQ             ; [CPU_] |821| 
        ; branchcc occurs ; [] |821| 
	.dwpsn	file "../app.c",line 821,column 53,is_stmt,isa 0
        MOV       AL,*-SP[7]            ; [CPU_] |821| 
        MOVW      DP,#_CBoardErrorCode  ; [CPU_U] 
        MOV       @_CBoardErrorCode,AL  ; [CPU_] |821| 
	.dwpsn	file "../app.c",line 823,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 823 | }else{ //∑« ∂® ± “Á≥ˆ                                                  
;----------------------------------------------------------------------
        B         $C$L31,UNC            ; [CPU_] |823| 
        ; branch occurs ; [] |823| 
$C$L33:    
	.dwpsn	file "../app.c",line 825,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 825 | Funno   = ((MSGdata>>24)&0x0FF);        // »° ◊Ó∏ﬂ 8 Œª                
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |825| 
        MOV       T,#24                 ; [CPU_] |825| 
        LSRL      ACC,T                 ; [CPU_] |825| 
        ANDB      AL,#0xff              ; [CPU_] |825| 
        MOV       *-SP[11],AL           ; [CPU_] |825| 
	.dwpsn	file "../app.c",line 826,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 826 | data    = (MSGdata & 0x0FFFF);  //                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |826| 
        MOV       *-SP[7],AL            ; [CPU_] |826| 
	.dwpsn	file "../app.c",line 827,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 827 | switch(Funno)                                                          
; 829 | //---  Cboard TSK ----------                                           
; 830 | case 0: // C ∞Â –≈œ¢¥¶¿Ì, ∂¡C∞Â ˝æ›                                    
; 832 | //                                      if(!bNoCBoard) //  ”– C ∞Â  ±µƒ
;     | ¥¶¿Ì                                                                   
; 833 | //                                      {                              
; 834 | //                                              cmd     = ((MSGdata>>16
;     | ) & 0x0FF);      // cmd                                                
; 835 | //                                              nRet    = CBoardMoveSen
;     | d_A_tsk(cmd,&data); // ∑¢ÀÕ                                            
; 836 | //                                              //------ -----------   
; 837 | //                                              MSGdata = nRet; //     
; 838 | //                                              MSGdata <<= 8;         
; 839 | //                                              MSGdata |= cmd; //     
; 840 | //                                              MSGdata <<= 16;        
; 841 | //                                              MSGdata |= data  ; // Â
;     | è™Âèñ 8                                                                
; 842 | //                                              CBoardData = MSGdata;
;     |  // ªÿ¥´                                                               
; 843 | //                                      }                              
; 844 |         break;                                                         
; 846 | //--------Fz1 ∞Â  ±ﬂ◊ﬂ±ﬂ≤√ πÿ  ’¡œ π¶ƒ‹ ----------------               
; 847 | case 1: //                                                             
; 848 |         //ESTOP0;                                                      
; 849 |         //StoporOnFZ1motor_BianZhouBianChai(data);      // πÿ±’ /ø™∆Ù  
;     | ’¡œ GLSC                                                               
; 850 |         break;                                                         
; 852 | //------ ÷¥–– TSK_yield_TSK -----------                                
; 853 | case 2: // ÷¥––                                                        
; 854 |         //ESTOP0;                                                      
;----------------------------------------------------------------------
        B         $C$L35,UNC            ; [CPU_] |827| 
        ; branch occurs ; [] |827| 
$C$L34:    
	.dwpsn	file "../app.c",line 855,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 855 | TSK_yield_TSK_RUN();// ≤Œ ˝±£¥Ê, πÿŒ¸∆¯ 2 π¶ƒ‹.                        
;----------------------------------------------------------------------
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("_TSK_yield_TSK_RUN")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #_TSK_yield_TSK_RUN   ; [CPU_] |855| 
        ; call occurs [#_TSK_yield_TSK_RUN] ; [] |855| 
	.dwpsn	file "../app.c",line 856,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 856 | break;                                                                 
; 857 | //------ ∆‰À¸»ŒŒÒ --------------------------------                     
; 858 | default:                                                               
; 859 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L31,UNC            ; [CPU_] |856| 
        ; branch occurs ; [] |856| 
$C$L35:    
	.dwpsn	file "../app.c",line 827,column 5,is_stmt,isa 0
        MOV       AL,*-SP[11]           ; [CPU_] |827| 
        B         $C$L31,EQ             ; [CPU_] |827| 
        ; branchcc occurs ; [] |827| 
        CMPB      AL,#1                 ; [CPU_] |827| 
        B         $C$L31,EQ             ; [CPU_] |827| 
        ; branchcc occurs ; [] |827| 
        CMPB      AL,#2                 ; [CPU_] |827| 
        B         $C$L34,EQ             ; [CPU_] |827| 
        ; branchcc occurs ; [] |827| 
        B         $C$L31,UNC            ; [CPU_] |827| 
        ; branch occurs ; [] |827| 
	.dwattr $C$DW$285, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$285, DW_AT_TI_end_line(0x363)
	.dwattr $C$DW$285, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$285

	.sect	".text"
	.clink
	.global	_ScibStrToScibOut

$C$DW$298	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$298, DW_AT_name("ScibStrToScibOut")
	.dwattr $C$DW$298, DW_AT_low_pc(_ScibStrToScibOut)
	.dwattr $C$DW$298, DW_AT_high_pc(0x00)
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_ScibStrToScibOut")
	.dwattr $C$DW$298, DW_AT_external
	.dwattr $C$DW$298, DW_AT_TI_begin_file("../app.c")
	.dwattr $C$DW$298, DW_AT_TI_begin_line(0x36f)
	.dwattr $C$DW$298, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$298, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "../app.c",line 880,column 1,is_stmt,address _ScibStrToScibOut,isa 0

	.dwfde $C$DW$CIE, _ScibStrToScibOut
$C$DW$299	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$299, DW_AT_name("pdata")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$299, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 879 | void ScibStrToScibOut(void *pdata)  // 1°£º‡øÿø⁄√¸¡Óœ‘ æ°£2°£∂—’ª÷µœ‘ æ
;     | £¨3°£≤Œ ˝–¥»Î°£  »Àª˙ª•∂Ø –≈œ¢ , …Ë÷√ ªÚ ∂¡»°                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ScibStrToScibOut             FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_ScibStrToScibOut:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$300	.dwtag  DW_TAG_variable
	.dwattr $C$DW$300, DW_AT_name("pdata")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_pdata")
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$300, DW_AT_location[DW_OP_breg20 -6]

$C$DW$301	.dwtag  DW_TAG_variable
	.dwattr $C$DW$301, DW_AT_name("os_err")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$301, DW_AT_location[DW_OP_breg20 -7]

$C$DW$302	.dwtag  DW_TAG_variable
	.dwattr $C$DW$302, DW_AT_name("Flags_rdy")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_Flags_rdy")
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$302, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 882 | CPU_INT08U os_err;                                                     
; 883 | OS_FLAGS Flags_rdy;                                                    
; 884 | //int dlytime =0;                                                      
;----------------------------------------------------------------------
        MOVL      *-SP[6],XAR4          ; [CPU_] |880| 
	.dwpsn	file "../app.c",line 886,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 886 | while (1)                                                              
;----------------------------------------------------------------------
$C$L36:    
	.dwpsn	file "../app.c",line 888,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 888 | Flags_rdy = OSFlagPend( Sem_Flg, (OS_FLAGS)(0x8000 |(1L<<26 |1L<<27 | 1
;     | L<<28 | 1L<<29 | 1L<< 30 | 1L << 31)) ,      /* 0x8000 */              
; 889 |                                             OS_FLAG_WAIT_SET_ANY       
; 890 |                                                     | OS_FLAG_CONSUME, 
; 891 |                                             50,  &os_err
;     |              /* 100ms */                                               
; 892 |                                );                                      
; 893 |     //dlytime = 0;  // 0.1s  , 100ms                                   
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVZ      AR5,SP                ; [CPU_] |888| 
        MOVB      XAR6,#50              ; [CPU_] |888| 
        MOVB      *-SP[1],#131,UNC      ; [CPU_] |888| 
        MOV       ACC,#-2047 << 15      ; [CPU_] |888| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |888| 
        SUBB      XAR5,#7               ; [CPU_U] |888| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |888| 
        MOVZ      AR5,AR5               ; [CPU_] |888| 
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_name("_OSFlagPend")
	.dwattr $C$DW$303, DW_AT_TI_call

        LCR       #_OSFlagPend          ; [CPU_] |888| 
        ; call occurs [#_OSFlagPend] ; [] |888| 
        MOVL      *-SP[10],ACC          ; [CPU_] |888| 
	.dwpsn	file "../app.c",line 894,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 894 | if(os_err != OS_ERR_NONE  &&  os_err != OS_ERR_TIMEOUT)                
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |894| 
        B         $C$L37,EQ             ; [CPU_] |894| 
        ; branchcc occurs ; [] |894| 
        CMPB      AL,#10                ; [CPU_] |894| 
        B         $C$L37,EQ             ; [CPU_] |894| 
        ; branchcc occurs ; [] |894| 
	.dwpsn	file "../app.c",line 895,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 895 | OSprintf("\nSCIB_:",os_err); //                                        
; 896 | else                                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |895| 
        MOVL      XAR4,#$C$FSL23        ; [CPU_U] |895| 
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_name("_OSprintf")
	.dwattr $C$DW$304, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |895| 
        ; call occurs [#_OSprintf] ; [] |895| 
        B         $C$L36,UNC            ; [CPU_] |895| 
        ; branch occurs ; [] |895| 
$C$L37:    
	.dwpsn	file "../app.c",line 898,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 898 | if(Flags_rdy& 0x8000){                                                 
;----------------------------------------------------------------------
        TBIT      *-SP[10],#15          ; [CPU_] |898| 
        B         $C$L41,NTC            ; [CPU_] |898| 
        ; branchcc occurs ; [] |898| 
	.dwpsn	file "../app.c",line 899,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 899 | if(bShowInfo)                                           display_scib();
;     |   // ”… bShowInfo øÿ÷∆ œ‘ æ  …Ë÷√ bStackshow ±Í÷æ°£  ‹ bShowInfo ”∞œÏ œ
;     | ‘ æ, Interactive Ωª ª• œÏ ”¶ µƒ œ‘  æ£¨                                
;----------------------------------------------------------------------
        MOVW      DP,#_bShowInfo        ; [CPU_U] 
        MOV       AL,@_bShowInfo        ; [CPU_] |899| 
        B         $C$L38,EQ             ; [CPU_] |899| 
        ; branchcc occurs ; [] |899| 
	.dwpsn	file "../app.c",line 899,column 25,is_stmt,isa 0
$C$DW$305	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$305, DW_AT_low_pc(0x00)
	.dwattr $C$DW$305, DW_AT_name("_display_scib")
	.dwattr $C$DW$305, DW_AT_TI_call

        LCR       #_display_scib        ; [CPU_] |899| 
        ; call occurs [#_display_scib] ; [] |899| 
$C$L38:    
	.dwpsn	file "../app.c",line 900,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 900 | if(bStackshow) { bStackshow = 0;        DisplayTaskStack (); }//œ‘ æ ∂—
;     | ’ª//                                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_bStackshow       ; [CPU_U] 
        MOV       AL,@_bStackshow       ; [CPU_] |900| 
        B         $C$L39,EQ             ; [CPU_] |900| 
        ; branchcc occurs ; [] |900| 
	.dwpsn	file "../app.c",line 900,column 22,is_stmt,isa 0
        MOV       @_bStackshow,#0       ; [CPU_] |900| 
	.dwpsn	file "../app.c",line 900,column 38,is_stmt,isa 0
$C$DW$306	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$306, DW_AT_low_pc(0x00)
	.dwattr $C$DW$306, DW_AT_name("_DisplayTaskStack")
	.dwattr $C$DW$306, DW_AT_TI_call

        LCR       #_DisplayTaskStack    ; [CPU_] |900| 
        ; call occurs [#_DisplayTaskStack] ; [] |900| 
$C$L39:    
	.dwpsn	file "../app.c",line 901,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 901 | if(bSpecialParaWrite || bErrSave || bNeedSavePara) ParaWriteWithEEprom(
;     | );  // –¥≤Œ ˝°£   ‹ bSpecialParaWrite£¨ bNeedSavePara-£¨dspstatus  ”∞œÏ
;----------------------------------------------------------------------
        MOVW      DP,#_bSpecialParaWrite ; [CPU_U] 
        MOV       AL,@_bSpecialParaWrite ; [CPU_] |901| 
        B         $C$L40,NEQ            ; [CPU_] |901| 
        ; branchcc occurs ; [] |901| 
        MOVW      DP,#_bErrSave         ; [CPU_U] 
        MOV       AL,@_bErrSave         ; [CPU_] |901| 
        B         $C$L40,NEQ            ; [CPU_] |901| 
        ; branchcc occurs ; [] |901| 
        MOVW      DP,#_bNeedSavePara    ; [CPU_U] 
        MOV       AL,@_bNeedSavePara    ; [CPU_] |901| 
        B         $C$L41,EQ             ; [CPU_] |901| 
        ; branchcc occurs ; [] |901| 
$C$L40:    
	.dwpsn	file "../app.c",line 901,column 56,is_stmt,isa 0
;----------------------------------------------------------------------
; 903 | //------- π¶ƒ‹¿©’π----”… SetSem_Flg …Ë÷√  Sem_Flg …Ë÷√-----------------
;     | -                                                                      
;----------------------------------------------------------------------
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_name("_ParaWriteWithEEprom")
	.dwattr $C$DW$307, DW_AT_TI_call

        LCR       #_ParaWriteWithEEprom ; [CPU_] |901| 
        ; call occurs [#_ParaWriteWithEEprom] ; [] |901| 
$C$L41:    
	.dwpsn	file "../app.c",line 904,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 904 | if(Flags_rdy&(1L<<26)){ // –¥ External ≤Œ ˝                            
;----------------------------------------------------------------------
        TBIT      *-SP[9],#10           ; [CPU_] |904| 
        B         $C$L42,NTC            ; [CPU_] |904| 
        ; branchcc occurs ; [] |904| 
	.dwpsn	file "../app.c",line 905,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 905 | ExternalDataBufToEEprom();                                             
;----------------------------------------------------------------------
$C$DW$308	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$308, DW_AT_low_pc(0x00)
	.dwattr $C$DW$308, DW_AT_name("_ExternalDataBufToEEprom")
	.dwattr $C$DW$308, DW_AT_TI_call

        LCR       #_ExternalDataBufToEEprom ; [CPU_] |905| 
        ; call occurs [#_ExternalDataBufToEEprom] ; [] |905| 
$C$L42:    
	.dwpsn	file "../app.c",line 907,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 907 | if(Flags_rdy&(1L<<27)){ // –¥ª∫¥Ê÷–µƒ≥ˆ¥Ì¬Î                            
;----------------------------------------------------------------------
        TBIT      *-SP[9],#11           ; [CPU_] |907| 
        B         $C$L43,NTC            ; [CPU_] |907| 
        ; branchcc occurs ; [] |907| 
	.dwpsn	file "../app.c",line 908,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 908 | WriteErrorcodeBuftoEEropm();    // –¥ª∫¥Ê÷–µƒ≥ˆ¥Ì¬Î                    
;----------------------------------------------------------------------
$C$DW$309	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$309, DW_AT_low_pc(0x00)
	.dwattr $C$DW$309, DW_AT_name("_WriteErrorcodeBuftoEEropm")
	.dwattr $C$DW$309, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoEEropm ; [CPU_] |908| 
        ; call occurs [#_WriteErrorcodeBuftoEEropm] ; [] |908| 
$C$L43:    
	.dwpsn	file "../app.c",line 910,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 910 | if(Flags_rdy&(1L<<28)){ // –¥œ‡∂‘‘≠µ„                                  
;----------------------------------------------------------------------
        TBIT      *-SP[9],#12           ; [CPU_] |910| 
        B         $C$L44,NTC            ; [CPU_] |910| 
        ; branchcc occurs ; [] |910| 
	.dwpsn	file "../app.c",line 911,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 911 | OffsetOrginSave_Write(); // ±£¥Êœ‡∂‘‘≠µ„  π”√                          
;----------------------------------------------------------------------
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_name("_OffsetOrginSave_Write")
	.dwattr $C$DW$310, DW_AT_TI_call

        LCR       #_OffsetOrginSave_Write ; [CPU_] |911| 
        ; call occurs [#_OffsetOrginSave_Write] ; [] |911| 
$C$L44:    
	.dwpsn	file "../app.c",line 914,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 914 | if(bNeedSavePara) { ParaWriteWithEEprom(); bNeedSavePara = 0; } // –¥≤Œ
;     |  ˝°£≤π¬©                                                               
;----------------------------------------------------------------------
        MOVW      DP,#_bNeedSavePara    ; [CPU_U] 
        MOV       AL,@_bNeedSavePara    ; [CPU_] |914| 
        B         $C$L45,EQ             ; [CPU_] |914| 
        ; branchcc occurs ; [] |914| 
	.dwpsn	file "../app.c",line 914,column 24,is_stmt,isa 0
$C$DW$311	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$311, DW_AT_low_pc(0x00)
	.dwattr $C$DW$311, DW_AT_name("_ParaWriteWithEEprom")
	.dwattr $C$DW$311, DW_AT_TI_call

        LCR       #_ParaWriteWithEEprom ; [CPU_] |914| 
        ; call occurs [#_ParaWriteWithEEprom] ; [] |914| 
	.dwpsn	file "../app.c",line 914,column 47,is_stmt,isa 0
        MOVW      DP,#_bNeedSavePara    ; [CPU_U] 
        MOV       @_bNeedSavePara,#0    ; [CPU_] |914| 
$C$L45:    
	.dwpsn	file "../app.c",line 916,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 916 | if(Flags_rdy&(1L<<29)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 919,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 919 | if(Flags_rdy&(1L<<30)){                                                
;----------------------------------------------------------------------
	.dwpsn	file "../app.c",line 922,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 922 | if(Flags_rdy&(0x80000000)){                                            
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[10]          ; [CPU_] |922| 
        AND       ACC,#32768 << 16      ; [CPU_] |922| 
        B         $C$L36,EQ             ; [CPU_] |922| 
        ; branchcc occurs ; [] |922| 
	.dwpsn	file "../app.c",line 886,column 9,is_stmt,isa 0
        B         $C$L36,UNC            ; [CPU_] |886| 
        ; branch occurs ; [] |886| 
	.dwattr $C$DW$298, DW_AT_TI_end_file("../app.c")
	.dwattr $C$DW$298, DW_AT_TI_end_line(0x3a0)
	.dwattr $C$DW$298, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$298

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	"FGA",0
	.align	2
$C$FSL2:	.string	"Main",0
	.align	2
$C$FSL3:	.string	"Mb",0
	.align	2
$C$FSL4:	.string	10,"SupFPGA:",0
	.align	2
$C$FSL5:	.string	10,"Rd_FPGA:",0
	.align	2
$C$FSL6:	.string	"CAN",0
	.align	2
$C$FSL7:	.string	"Tim",0
	.align	2
$C$FSL8:	.string	"Hpg",0
	.align	2
$C$FSL9:	.string	10,"SupHpgl:",0
	.align	2
$C$FSL10:	.string	"Path",0
	.align	2
$C$FSL11:	.string	"Key",0
	.align	2
$C$FSL12:	.string	10,"ResumFpga:",0
	.align	2
$C$FSL13:	.string	"SCb",0
	.align	2
$C$FSL14:	.string	"CBo",0
	.align	2
$C$FSL15:	.string	10,"%s%-5ld",0
	.align	2
$C$FSL16:	.string	"%s%-5ld",0
	.align	2
$C$FSL17:	.string	" P:%-5d",0
	.align	2
$C$FSL18:	.string	10,"CanOpen:",0
	.align	2
$C$FSL19:	.string	10,"Mtime:",0
	.align	2
$C$FSL20:	.string	10,"Wr485:",0
	.align	2
$C$FSL21:	.string	10,"Scia_Key:",0
	.align	2
$C$FSL22:	.string	10,"Wr_CBoard:",0
	.align	2
$C$FSL23:	.string	10,"SCIB_:",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_EventWriteFpga
	.global	_ResetToBootLoad
	.global	_CutterMainApp
	.global	_App_CanOPenRep
	.global	_DebugTrap
	.global	_HpglEncode_TSK
	.global	_EventReadFpga
	.global	_ScaCmdRepandGetKey
	.global	_PathMotionEnCode
	.global	_display_scib
	.global	_WriteErrorcodeBuftoEEropm
	.global	_OffsetOrginSave_Write
	.global	_ParaWriteWithEEprom
	.global	_ExternalDataBufToEEprom
	.global	_ReadAllMotorErrorCode
	.global	_WriteNvaPressure
	.global	_TSK_yield_TSK_RUN
	.global	_OSStatInit
	.global	_OSStart
	.global	_BSP_Init
	.global	_CPU_SR_Restore
	.global	_BSP_Tick_Init
	.global	_OSTaskNameSet
	.global	_OS_CPU_SR_Restore
	.global	_OSSchedLock
	.global	_OSInit
	.global	_OSSchedUnlock
	.global	_PIE_Interrupt_Start
	.global	_ssprintf
	.global	_MtimeDispatch
	.global	_CalculateStkUsed
	.global	_OSprintf
	.global	_KeyResponse
	.global	_KoryComm_ini
	.global	_bNeedSavePara
	.global	_bCanOpenStart
	.global	_bSetFpga
	.global	_bStackDisp
	.global	_OS_CPU_SR_Save
	.global	_DspKeyRep
	.global	_OSCPUUsage
	.global	_bSpecialParaWrite
	.global	_dspstatus
	.global	_bThereAssistantThread
	.global	_MotorsFlags
	.global	_UserReadBit
	.global	_bErrSave
	.global	_bShowInfo
	.global	_bStackshow
	.global	_CBoardErrorCode
	.global	_CPU_SR_Save
	.global	_GetCBoardData_tsk
	.global	_UncodeZipfile_Frame_Thread
	.global	_OSTaskResume
	.global	_MSetAlarm
	.global	_OSTaskSuspend
	.global	_ReadFpga_LogicData
	.global	_OSTaskCreateExt
	.global	_OSSemCreate
	.global	_OSFlagCreate
	.global	_OSIdleCtrMax
	.global	_OSMboxCreate
	.global	_OSMboxPend
	.global	_OSFlagPend
	.global	_ramchk
	.global	_OSTCBPrioTbl
	.global	I$$MOD

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************
$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)


$C$DW$T$44	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$44, DW_AT_language(DW_LANG_C)
$C$DW$312	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$3)

	.dwendtag $C$DW$T$44

$C$DW$T$45	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$45, DW_AT_address_class(0x20)


$C$DW$T$48	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$48, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$48

$C$DW$T$49	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$T$49, DW_AT_address_class(0x20)

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("timeCallback_x")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)

$C$DW$T$51	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$T$51, DW_AT_address_class(0x20)

$C$DW$T$4	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$4, DW_AT_encoding(DW_ATE_boolean)
	.dwattr $C$DW$T$4, DW_AT_name("bool")
	.dwattr $C$DW$T$4, DW_AT_byte_size(0x01)

$C$DW$T$5	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$5, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$5, DW_AT_name("signed char")
	.dwattr $C$DW$T$5, DW_AT_byte_size(0x01)

$C$DW$T$71	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$71, DW_AT_name("INT8S")
	.dwattr $C$DW$T$71, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$71, DW_AT_language(DW_LANG_C)

$C$DW$T$6	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$6, DW_AT_encoding(DW_ATE_unsigned_char)
	.dwattr $C$DW$T$6, DW_AT_name("unsigned char")
	.dwattr $C$DW$T$6, DW_AT_byte_size(0x01)

$C$DW$T$72	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$72, DW_AT_name("CPU_INT08U")
	.dwattr $C$DW$T$72, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$72, DW_AT_language(DW_LANG_C)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("INT8U")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("OS_PRIO")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)


$C$DW$T$22	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$22, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$22, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x02)
$C$DW$313	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$313, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$22

$C$DW$T$35	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$35, DW_AT_address_class(0x20)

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

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$52	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$52, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("INT16U")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)

$C$DW$T$41	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$41, DW_AT_name("OS_CPU_SR")
	.dwattr $C$DW$T$41, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$41, DW_AT_language(DW_LANG_C)

$C$DW$T$28	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$28, DW_AT_name("OS_STK")
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)

$C$DW$T$29	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$29, DW_AT_address_class(0x20)


$C$DW$T$89	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x300)
$C$DW$314	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$314, DW_AT_upper_bound(0x2ff)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$90, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x8c8)
$C$DW$315	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$315, DW_AT_upper_bound(0x8c7)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$91, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$91, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x900)
$C$DW$316	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$316, DW_AT_upper_bound(0x8ff)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$92, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$92, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x400)
$C$DW$317	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$317, DW_AT_upper_bound(0x3ff)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$93, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x364)
$C$DW$318	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$318, DW_AT_upper_bound(0x363)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$94, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$94, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x600)
$C$DW$319	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$319, DW_AT_upper_bound(0x5ff)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$T$95, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x384)
$C$DW$320	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$320, DW_AT_upper_bound(0x383)

	.dwendtag $C$DW$T$95

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$101	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$101, DW_AT_name("U16")
	.dwattr $C$DW$T$101, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$101, DW_AT_language(DW_LANG_C)

$C$DW$T$102	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$102, DW_AT_name("UINT")
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$102, DW_AT_language(DW_LANG_C)

$C$DW$T$104	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$104, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$24	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$24, DW_AT_name("INT32U")
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("OS_FLAGS")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)


$C$DW$T$36	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x02)
$C$DW$321	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$321, DW_AT_upper_bound(0x00)

	.dwendtag $C$DW$T$36

$C$DW$T$82	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$82, DW_AT_name("U32")
	.dwattr $C$DW$T$82, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$82, DW_AT_language(DW_LANG_C)

$C$DW$T$111	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$111, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$111, DW_AT_address_class(0x20)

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

$C$DW$322	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$5)

$C$DW$T$59	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$322)

$C$DW$T$60	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$T$60, DW_AT_address_class(0x20)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("os_event")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x08)
$C$DW$323	.dwtag  DW_TAG_member
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$323, DW_AT_name("OSEventType")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_OSEventType")
	.dwattr $C$DW$323, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$323, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$324, DW_AT_name("OSEventPtr")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_OSEventPtr")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$325, DW_AT_name("OSEventCnt")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_OSEventCnt")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$326, DW_AT_name("OSEventGrp")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_OSEventGrp")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$327, DW_AT_name("OSEventTbl")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_OSEventTbl")
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$31	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$31, DW_AT_name("OS_EVENT")
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)

$C$DW$T$32	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$32, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$T$32, DW_AT_address_class(0x20)


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("os_flag_grp")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x06)
$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$328, DW_AT_name("OSFlagType")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_OSFlagType")
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$329, DW_AT_name("OSFlagWaitList")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_OSFlagWaitList")
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$330, DW_AT_name("OSFlagFlags")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_OSFlagFlags")
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26

$C$DW$T$107	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$107, DW_AT_name("OS_FLAG_GRP")
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)

$C$DW$T$108	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$108, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$T$108, DW_AT_address_class(0x20)


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("os_flag_node")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x0c)
$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$331, DW_AT_name("OSFlagNodeNext")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_OSFlagNodeNext")
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$332, DW_AT_name("OSFlagNodePrev")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_OSFlagNodePrev")
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$333, DW_AT_name("OSFlagNodeTCB")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_OSFlagNodeTCB")
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$334, DW_AT_name("OSFlagNodeFlagGrp")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_OSFlagNodeFlagGrp")
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$335, DW_AT_name("OSFlagNodeFlags")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_OSFlagNodeFlags")
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$336, DW_AT_name("OSFlagNodeWaitType")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_OSFlagNodeWaitType")
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27

$C$DW$T$33	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$33, DW_AT_name("OS_FLAG_NODE")
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)

$C$DW$T$34	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$34, DW_AT_address_class(0x20)


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("os_tcb")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x2e)
$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$337, DW_AT_name("OSTCBStkPtr")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_OSTCBStkPtr")
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$338, DW_AT_name("OSTCBExtPtr")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_OSTCBExtPtr")
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$339, DW_AT_name("OSTCBStkBottom")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_OSTCBStkBottom")
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$340	.dwtag  DW_TAG_member
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$340, DW_AT_name("OSTCBStkSize")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_OSTCBStkSize")
	.dwattr $C$DW$340, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$340, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$341, DW_AT_name("OSTCBOpt")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_OSTCBOpt")
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$342, DW_AT_name("OSTCBId")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_OSTCBId")
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$343, DW_AT_name("OSTCBNext")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_OSTCBNext")
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$344, DW_AT_name("OSTCBPrev")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_OSTCBPrev")
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$345, DW_AT_name("OSTCBEventPtr")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_OSTCBEventPtr")
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$346, DW_AT_name("OSTCBMsg")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_OSTCBMsg")
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$347, DW_AT_name("OSTCBFlagNode")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_OSTCBFlagNode")
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$348, DW_AT_name("OSTCBFlagsRdy")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_OSTCBFlagsRdy")
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$349, DW_AT_name("OSTCBDly")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_OSTCBDly")
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$350, DW_AT_name("OSTCBStat")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_OSTCBStat")
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$351, DW_AT_name("OSTCBStatPend")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_OSTCBStatPend")
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$352, DW_AT_name("OSTCBPrio")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_OSTCBPrio")
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$353, DW_AT_name("OSTCBX")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_OSTCBX")
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$354, DW_AT_name("OSTCBY")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_OSTCBY")
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$355, DW_AT_name("OSTCBBitX")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_OSTCBBitX")
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$356, DW_AT_name("OSTCBBitY")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_OSTCBBitY")
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$357, DW_AT_name("OSTCBDelReq")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_OSTCBDelReq")
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$358, DW_AT_name("OSTCBCtxSwCtr")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_OSTCBCtxSwCtr")
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$359, DW_AT_name("OSTCBCyclesTot")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_OSTCBCyclesTot")
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$360, DW_AT_name("OSTCBCyclesStart")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_OSTCBCyclesStart")
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$361, DW_AT_name("OSTCBStkBase")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_OSTCBStkBase")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$362, DW_AT_name("OSTCBStkUsed")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_OSTCBStkUsed")
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$363, DW_AT_name("OSTCBTaskName")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_OSTCBTaskName")
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$364, DW_AT_name("OSTCBRegTbl")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_OSTCBRegTbl")
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37

$C$DW$T$131	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$131, DW_AT_name("OS_TCB")
	.dwattr $C$DW$T$131, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$131, DW_AT_language(DW_LANG_C)

$C$DW$T$132	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$T$132, DW_AT_address_class(0x20)


$C$DW$T$133	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$133, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$T$133, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$133, DW_AT_byte_size(0x20)
$C$DW$365	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$365, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$133

$C$DW$T$30	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$30, DW_AT_address_class(0x20)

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

$C$DW$366	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$366, DW_AT_name("AL")
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg0]

$C$DW$367	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$367, DW_AT_name("AH")
	.dwattr $C$DW$367, DW_AT_location[DW_OP_reg1]

$C$DW$368	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$368, DW_AT_name("PL")
	.dwattr $C$DW$368, DW_AT_location[DW_OP_reg2]

$C$DW$369	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$369, DW_AT_name("PH")
	.dwattr $C$DW$369, DW_AT_location[DW_OP_reg3]

$C$DW$370	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$370, DW_AT_name("SP")
	.dwattr $C$DW$370, DW_AT_location[DW_OP_reg20]

$C$DW$371	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$371, DW_AT_name("XT")
	.dwattr $C$DW$371, DW_AT_location[DW_OP_reg21]

$C$DW$372	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$372, DW_AT_name("T")
	.dwattr $C$DW$372, DW_AT_location[DW_OP_reg22]

$C$DW$373	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$373, DW_AT_name("ST0")
	.dwattr $C$DW$373, DW_AT_location[DW_OP_reg23]

$C$DW$374	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$374, DW_AT_name("ST1")
	.dwattr $C$DW$374, DW_AT_location[DW_OP_reg24]

$C$DW$375	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$375, DW_AT_name("PC")
	.dwattr $C$DW$375, DW_AT_location[DW_OP_reg25]

$C$DW$376	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$376, DW_AT_name("RPC")
	.dwattr $C$DW$376, DW_AT_location[DW_OP_reg26]

$C$DW$377	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$377, DW_AT_name("FP")
	.dwattr $C$DW$377, DW_AT_location[DW_OP_reg28]

$C$DW$378	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$378, DW_AT_name("DP")
	.dwattr $C$DW$378, DW_AT_location[DW_OP_reg29]

$C$DW$379	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$379, DW_AT_name("SXM")
	.dwattr $C$DW$379, DW_AT_location[DW_OP_reg30]

$C$DW$380	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$380, DW_AT_name("PM")
	.dwattr $C$DW$380, DW_AT_location[DW_OP_reg31]

$C$DW$381	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$381, DW_AT_name("OVM")
	.dwattr $C$DW$381, DW_AT_location[DW_OP_regx 0x20]

$C$DW$382	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$382, DW_AT_name("PAGE0")
	.dwattr $C$DW$382, DW_AT_location[DW_OP_regx 0x21]

$C$DW$383	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$383, DW_AT_name("AMODE")
	.dwattr $C$DW$383, DW_AT_location[DW_OP_regx 0x22]

$C$DW$384	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$384, DW_AT_name("INTM")
	.dwattr $C$DW$384, DW_AT_location[DW_OP_regx 0x23]

$C$DW$385	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$385, DW_AT_name("IFR")
	.dwattr $C$DW$385, DW_AT_location[DW_OP_regx 0x24]

$C$DW$386	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$386, DW_AT_name("IER")
	.dwattr $C$DW$386, DW_AT_location[DW_OP_regx 0x25]

$C$DW$387	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$387, DW_AT_name("V")
	.dwattr $C$DW$387, DW_AT_location[DW_OP_regx 0x26]

$C$DW$388	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$388, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$388, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$389	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$389, DW_AT_name("VOL")
	.dwattr $C$DW$389, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$390	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$390, DW_AT_name("AR0")
	.dwattr $C$DW$390, DW_AT_location[DW_OP_reg4]

$C$DW$391	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$391, DW_AT_name("XAR0")
	.dwattr $C$DW$391, DW_AT_location[DW_OP_reg5]

$C$DW$392	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$392, DW_AT_name("AR1")
	.dwattr $C$DW$392, DW_AT_location[DW_OP_reg6]

$C$DW$393	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$393, DW_AT_name("XAR1")
	.dwattr $C$DW$393, DW_AT_location[DW_OP_reg7]

$C$DW$394	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$394, DW_AT_name("AR2")
	.dwattr $C$DW$394, DW_AT_location[DW_OP_reg8]

$C$DW$395	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$395, DW_AT_name("XAR2")
	.dwattr $C$DW$395, DW_AT_location[DW_OP_reg9]

$C$DW$396	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$396, DW_AT_name("AR3")
	.dwattr $C$DW$396, DW_AT_location[DW_OP_reg10]

$C$DW$397	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$397, DW_AT_name("XAR3")
	.dwattr $C$DW$397, DW_AT_location[DW_OP_reg11]

$C$DW$398	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$398, DW_AT_name("AR4")
	.dwattr $C$DW$398, DW_AT_location[DW_OP_reg12]

$C$DW$399	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$399, DW_AT_name("XAR4")
	.dwattr $C$DW$399, DW_AT_location[DW_OP_reg13]

$C$DW$400	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$400, DW_AT_name("AR5")
	.dwattr $C$DW$400, DW_AT_location[DW_OP_reg14]

$C$DW$401	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$401, DW_AT_name("XAR5")
	.dwattr $C$DW$401, DW_AT_location[DW_OP_reg15]

$C$DW$402	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$402, DW_AT_name("AR6")
	.dwattr $C$DW$402, DW_AT_location[DW_OP_reg16]

$C$DW$403	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$403, DW_AT_name("XAR6")
	.dwattr $C$DW$403, DW_AT_location[DW_OP_reg17]

$C$DW$404	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$404, DW_AT_name("AR7")
	.dwattr $C$DW$404, DW_AT_location[DW_OP_reg18]

$C$DW$405	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$405, DW_AT_name("XAR7")
	.dwattr $C$DW$405, DW_AT_location[DW_OP_reg19]

$C$DW$406	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$406, DW_AT_name("R0HL")
	.dwattr $C$DW$406, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$407	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$407, DW_AT_name("R0H")
	.dwattr $C$DW$407, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$408	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$408, DW_AT_name("R1HL")
	.dwattr $C$DW$408, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$409	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$409, DW_AT_name("R1H")
	.dwattr $C$DW$409, DW_AT_location[DW_OP_regx 0x30]

$C$DW$410	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$410, DW_AT_name("R2HL")
	.dwattr $C$DW$410, DW_AT_location[DW_OP_regx 0x33]

$C$DW$411	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$411, DW_AT_name("R2H")
	.dwattr $C$DW$411, DW_AT_location[DW_OP_regx 0x34]

$C$DW$412	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$412, DW_AT_name("R3HL")
	.dwattr $C$DW$412, DW_AT_location[DW_OP_regx 0x37]

$C$DW$413	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$413, DW_AT_name("R3H")
	.dwattr $C$DW$413, DW_AT_location[DW_OP_regx 0x38]

$C$DW$414	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$414, DW_AT_name("R4HL")
	.dwattr $C$DW$414, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$415	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$415, DW_AT_name("R4H")
	.dwattr $C$DW$415, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$416	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$416, DW_AT_name("R5HL")
	.dwattr $C$DW$416, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$417	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$417, DW_AT_name("R5H")
	.dwattr $C$DW$417, DW_AT_location[DW_OP_regx 0x40]

$C$DW$418	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$418, DW_AT_name("R6HL")
	.dwattr $C$DW$418, DW_AT_location[DW_OP_regx 0x43]

$C$DW$419	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$419, DW_AT_name("R6H")
	.dwattr $C$DW$419, DW_AT_location[DW_OP_regx 0x44]

$C$DW$420	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$420, DW_AT_name("R7HL")
	.dwattr $C$DW$420, DW_AT_location[DW_OP_regx 0x47]

$C$DW$421	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$421, DW_AT_name("R7H")
	.dwattr $C$DW$421, DW_AT_location[DW_OP_regx 0x48]

$C$DW$422	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$422, DW_AT_name("RBL")
	.dwattr $C$DW$422, DW_AT_location[DW_OP_regx 0x49]

$C$DW$423	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$423, DW_AT_name("RB")
	.dwattr $C$DW$423, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$424	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$424, DW_AT_name("STFL")
	.dwattr $C$DW$424, DW_AT_location[DW_OP_regx 0x27]

$C$DW$425	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$425, DW_AT_name("STF")
	.dwattr $C$DW$425, DW_AT_location[DW_OP_regx 0x28]

$C$DW$426	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$426, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$426, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

