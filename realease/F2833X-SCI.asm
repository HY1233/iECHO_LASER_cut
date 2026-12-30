;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ScibWritePtr+0,32
	.bits	0,16			; _ScibWritePtr @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ScibSendPtr+0,32
	.bits	0,16			; _ScibSendPtr @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_SccPanneltimer+0,32
	.bits	-1,16			; _SccPanneltimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Glk_pvac+0,32
	.bits	192,16			; _Glk_pvac @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_nvac_set+0,32
	.bits	0,16			; _nvac_set @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Glk_limits+0,32
	.bits	0,16			; _Glk_limits @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ReadScibTimer+0,32
	.bits	0,16			; _ReadScibTimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ScicTxBuf_L+0,32
	.bits	0,16			; _ScicTxBuf_L @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_XiQiTime+0,32
	.bits	0,16			; _XiQiTime @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Head1No+0,32
	.bits	0,16			; _Head1No @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_End1No+0,32
	.bits	0,16			; _End1No @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_SCICRevFrameTimer+0,32
	.bits	-1,16			; _SCICRevFrameTimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bShowInfo+0,32
	.bits	0,16			; _bShowInfo @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bEnableScic+0,32
	.bits	0,16			; _bEnableScic @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_sciccnt+0,32
	.bits	0,16			; _sciccnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ScibReceivePtr+0,32
	.bits	0,16			; _ScibReceivePtr @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bUPBlade3+0,32
	.bits	0,16			; _bUPBlade3 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ScicTxReadPtr+0,32
	.bits	0,16			; _ScicTxReadPtr @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bManualPad+0,32
	.bits	0,16			; _bManualPad @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bXiQitrue+0,32
	.bits	0,16			; _bXiQitrue @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Glk_states+0,32
	.bits	0,16			; _Glk_states @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bCls+0,32
	.bits	0,16			; _bCls @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Glk_nvac+0,32
	.bits	0,16			; _Glk_nvac @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_SciReceiveDataDeal+0,32
	.bits	_xManualPannelFSM,32		; _SciReceiveDataDeal @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_SCIA_FREQ+0,32
	.bits	921600,32			; _SCIA_FREQ @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$100)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("OSprintf")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_OSprintf")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
$C$DW$4	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$4, DW_AT_type(*$C$DW$T$93)

$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$3


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("ShowMessageInterrupt")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_ShowMessageInterrupt")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$103)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("CommandDeal")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_CommandDeal")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
	.dwendtag $C$DW$8


$C$DW$9	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$9, DW_AT_name("ErrorMessage")
	.dwattr $C$DW$9, DW_AT_TI_symbol_name("_ErrorMessage")
	.dwattr $C$DW$9, DW_AT_declaration
	.dwattr $C$DW$9, DW_AT_external
$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$93)

	.dwendtag $C$DW$9


$C$DW$11	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$11, DW_AT_name("OSIntExit")
	.dwattr $C$DW$11, DW_AT_TI_symbol_name("_OSIntExit")
	.dwattr $C$DW$11, DW_AT_declaration
	.dwattr $C$DW$11, DW_AT_external
	.dwendtag $C$DW$11


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("ssprintf")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_ssprintf")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$93)

$C$DW$14	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$12


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("OSIntEnter")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_OSIntEnter")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
	.dwendtag $C$DW$15


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("SendDatasToSCIA_2_interrupt")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_SendDatasToSCIA_2_interrupt")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)

$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$10)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$103)

	.dwendtag $C$DW$16


$C$DW$21	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$21, DW_AT_name("SccDataScan")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_SccDataScan")
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external
	.dwendtag $C$DW$21


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$80)

	.dwendtag $C$DW$22


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$84)

	.dwendtag $C$DW$24

	.global	_ScibWritePtr
_ScibWritePtr:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("ScibWritePtr")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_ScibWritePtr")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _ScibWritePtr]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$26, DW_AT_external

	.global	_ScibSendPtr
_ScibSendPtr:	.usect	".ebss",1,1,0
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("ScibSendPtr")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_ScibSendPtr")
	.dwattr $C$DW$27, DW_AT_location[DW_OP_addr _ScibSendPtr]
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$27, DW_AT_external

	.global	_SccPanneltimer
_SccPanneltimer:	.usect	".ebss",1,1,0
$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("SccPanneltimer")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_SccPanneltimer")
	.dwattr $C$DW$28, DW_AT_location[DW_OP_addr _SccPanneltimer]
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$28, DW_AT_external

	.global	_SciaWritePtr
_SciaWritePtr:	.usect	".ebss",1,1,0
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("SciaWritePtr")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_SciaWritePtr")
	.dwattr $C$DW$29, DW_AT_location[DW_OP_addr _SciaWritePtr]
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_external

	.global	_DSPnvac_set
_DSPnvac_set:	.usect	".ebss",1,1,0
$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("DSPnvac_set")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_DSPnvac_set")
	.dwattr $C$DW$30, DW_AT_location[DW_OP_addr _DSPnvac_set]
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$30, DW_AT_external

	.global	_SciaSendPtr
_SciaSendPtr:	.usect	".ebss",1,1,0
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("SciaSendPtr")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_SciaSendPtr")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_addr _SciaSendPtr]
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_external

	.global	_Glk_nvac_bak
_Glk_nvac_bak:	.usect	".ebss",1,1,0
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("Glk_nvac_bak")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_Glk_nvac_bak")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_addr _Glk_nvac_bak]
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$32, DW_AT_external

	.global	_Glk_states_bak
_Glk_states_bak:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("Glk_states_bak")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_Glk_states_bak")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _Glk_states_bak]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$33, DW_AT_external

	.global	_Glk_preKey
_Glk_preKey:	.usect	".ebss",1,1,0
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("Glk_preKey")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_Glk_preKey")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_addr _Glk_preKey]
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$34, DW_AT_external

	.global	_Glk_pvac
_Glk_pvac:	.usect	".ebss",1,1,0
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("Glk_pvac")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_Glk_pvac")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_addr _Glk_pvac]
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$35, DW_AT_external

	.global	_Glk_manbiteKey
_Glk_manbiteKey:	.usect	".ebss",1,1,0
$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("Glk_manbiteKey")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_Glk_manbiteKey")
	.dwattr $C$DW$36, DW_AT_location[DW_OP_addr _Glk_manbiteKey]
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$36, DW_AT_external

	.global	_Glk_preKey_bak
_Glk_preKey_bak:	.usect	".ebss",1,1,0
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("Glk_preKey_bak")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_Glk_preKey_bak")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_addr _Glk_preKey_bak]
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$37, DW_AT_external

	.global	_nvac_set
_nvac_set:	.usect	".ebss",1,1,0
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("nvac_set")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_nvac_set")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_addr _nvac_set]
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$38, DW_AT_external

	.global	_Glk_manbiteKey_bak
_Glk_manbiteKey_bak:	.usect	".ebss",1,1,0
$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("Glk_manbiteKey_bak")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_Glk_manbiteKey_bak")
	.dwattr $C$DW$39, DW_AT_location[DW_OP_addr _Glk_manbiteKey_bak]
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$39, DW_AT_external

	.global	_Glk_limits_bak
_Glk_limits_bak:	.usect	".ebss",1,1,0
$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("Glk_limits_bak")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_Glk_limits_bak")
	.dwattr $C$DW$40, DW_AT_location[DW_OP_addr _Glk_limits_bak]
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$40, DW_AT_external

	.global	_Glk_pvac_bak
_Glk_pvac_bak:	.usect	".ebss",1,1,0
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("Glk_pvac_bak")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_Glk_pvac_bak")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_addr _Glk_pvac_bak]
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$41, DW_AT_external

	.global	_Glk_limits
_Glk_limits:	.usect	".ebss",1,1,0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("Glk_limits")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_Glk_limits")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _Glk_limits]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$42, DW_AT_external

	.global	_ReadScibTimer
_ReadScibTimer:	.usect	".ebss",1,1,0
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("ReadScibTimer")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_ReadScibTimer")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _ReadScibTimer]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$43, DW_AT_external

	.global	_ScicTxBuf_L
_ScicTxBuf_L:	.usect	".ebss",1,1,0
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("ScicTxBuf_L")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_ScicTxBuf_L")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_addr _ScicTxBuf_L]
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$44, DW_AT_external

	.global	_MainErrorIndex
_MainErrorIndex:	.usect	".ebss",1,1,0
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("MainErrorIndex")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_MainErrorIndex")
	.dwattr $C$DW$45, DW_AT_location[DW_OP_addr _MainErrorIndex]
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$45, DW_AT_external

	.global	_InteErrorIndex
_InteErrorIndex:	.usect	".ebss",1,1,0
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("InteErrorIndex")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_InteErrorIndex")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _InteErrorIndex]
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$46, DW_AT_external

	.global	_XiQiTime
_XiQiTime:	.usect	".ebss",1,1,0
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("XiQiTime")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_XiQiTime")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _XiQiTime]
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$47, DW_AT_external

$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("bFilehigh")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_bFilehigh")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external

$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("bFilehigh_read")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_bFilehigh_read")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external

	.global	_Head1No
_Head1No:	.usect	".ebss",1,1,0
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("Head1No")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_Head1No")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_addr _Head1No]
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$50, DW_AT_external

	.global	_End1No
_End1No:	.usect	".ebss",1,1,0
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("End1No")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_End1No")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_addr _End1No]
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$51, DW_AT_external

	.global	_SCICRevFrameTimer
_SCICRevFrameTimer:	.usect	".ebss",1,1,0
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("SCICRevFrameTimer")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_SCICRevFrameTimer")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _SCICRevFrameTimer]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$52, DW_AT_external

	.global	_bShowInfo
_bShowInfo:	.usect	".ebss",1,1,0
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("bShowInfo")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_bShowInfo")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _bShowInfo]
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$53, DW_AT_external

	.global	_bEnableScic
_bEnableScic:	.usect	".ebss",1,1,0
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("bEnableScic")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_bEnableScic")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_addr _bEnableScic]
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$54, DW_AT_external

	.global	_sciccnt
_sciccnt:	.usect	".ebss",1,1,0
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("sciccnt")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_sciccnt")
	.dwattr $C$DW$55, DW_AT_location[DW_OP_addr _sciccnt]
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_external

	.global	_ScibReceivePtr
_ScibReceivePtr:	.usect	".ebss",1,1,0
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("ScibReceivePtr")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_ScibReceivePtr")
	.dwattr $C$DW$56, DW_AT_location[DW_OP_addr _ScibReceivePtr]
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_external

	.global	_bUPBlade3
_bUPBlade3:	.usect	".ebss",1,1,0
$C$DW$57	.dwtag  DW_TAG_variable
	.dwattr $C$DW$57, DW_AT_name("bUPBlade3")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_bUPBlade3")
	.dwattr $C$DW$57, DW_AT_location[DW_OP_addr _bUPBlade3]
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$57, DW_AT_external

	.global	_ScicTxReadPtr
_ScicTxReadPtr:	.usect	".ebss",1,1,0
$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("ScicTxReadPtr")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_ScicTxReadPtr")
	.dwattr $C$DW$58, DW_AT_location[DW_OP_addr _ScicTxReadPtr]
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$58, DW_AT_external

	.global	_bManualPad
_bManualPad:	.usect	".ebss",1,1,0
$C$DW$59	.dwtag  DW_TAG_variable
	.dwattr $C$DW$59, DW_AT_name("bManualPad")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_bManualPad")
	.dwattr $C$DW$59, DW_AT_location[DW_OP_addr _bManualPad]
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_external

	.global	_bXiQitrue
_bXiQitrue:	.usect	".ebss",1,1,0
$C$DW$60	.dwtag  DW_TAG_variable
	.dwattr $C$DW$60, DW_AT_name("bXiQitrue")
	.dwattr $C$DW$60, DW_AT_TI_symbol_name("_bXiQitrue")
	.dwattr $C$DW$60, DW_AT_location[DW_OP_addr _bXiQitrue]
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$60, DW_AT_external


$C$DW$61	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$61, DW_AT_name("xMBRTUReceiveFSM")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_xMBRTUReceiveFSM")
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$61, DW_AT_declaration
	.dwattr $C$DW$61, DW_AT_external
	.dwendtag $C$DW$61


$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("MSetAlarm")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_MSetAlarm")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external
$C$DW$63	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$89)

$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$118)

$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$118)

$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$90)

	.dwendtag $C$DW$62


$C$DW$67	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$67, DW_AT_name("xMBRTUTransmitFSM")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_xMBRTUTransmitFSM")
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$67, DW_AT_declaration
	.dwattr $C$DW$67, DW_AT_external
	.dwendtag $C$DW$67


$C$DW$68	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$68, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$68, DW_AT_declaration
	.dwattr $C$DW$68, DW_AT_external
	.dwendtag $C$DW$68


$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("MDelAlarm")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_MDelAlarm")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$69, DW_AT_declaration
	.dwattr $C$DW$69, DW_AT_external
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$123)

$C$DW$71	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$89)

	.dwendtag $C$DW$69


$C$DW$72	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$72, DW_AT_name("HPGLFull")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_HPGLFull")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$72, DW_AT_declaration
	.dwattr $C$DW$72, DW_AT_external
	.dwendtag $C$DW$72


$C$DW$73	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$73, DW_AT_name("MoveQUEDataP")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_MoveQUEDataP")
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$73, DW_AT_declaration
	.dwattr $C$DW$73, DW_AT_external
$C$DW$74	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$134)

$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$132)

	.dwendtag $C$DW$73


$C$DW$76	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$76, DW_AT_name("sprintf")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_sprintf")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external
$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$103)

$C$DW$78	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$93)

$C$DW$79	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$76

$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("bHPGLFULL")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_bHPGLFULL")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$80, DW_AT_declaration
	.dwattr $C$DW$80, DW_AT_external

	.global	_Glk_ki_Timer
_Glk_ki_Timer:	.usect	".ebss",1,1,0
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("Glk_ki_Timer")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_Glk_ki_Timer")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_addr _Glk_ki_Timer]
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$81, DW_AT_external

$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("GetCharTimer")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_GetCharTimer")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$82, DW_AT_declaration
	.dwattr $C$DW$82, DW_AT_external

$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("bThereSensor")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_bThereSensor")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$83, DW_AT_declaration
	.dwattr $C$DW$83, DW_AT_external

	.global	_Glk_states
_Glk_states:	.usect	".ebss",1,1,0
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("Glk_states")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_Glk_states")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_addr _Glk_states]
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$84, DW_AT_external

	.global	_bCls
_bCls:	.usect	".ebss",1,1,0
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("bCls")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_bCls")
	.dwattr $C$DW$85, DW_AT_location[DW_OP_addr _bCls]
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$85, DW_AT_external

	.global	_bShowKiad
_bShowKiad:	.usect	".ebss",1,1,0
$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("bShowKiad")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_bShowKiad")
	.dwattr $C$DW$86, DW_AT_location[DW_OP_addr _bShowKiad]
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$86, DW_AT_external

	.global	_Glk_nvac
_Glk_nvac:	.usect	".ebss",1,1,0
$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("Glk_nvac")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_Glk_nvac")
	.dwattr $C$DW$87, DW_AT_location[DW_OP_addr _Glk_nvac]
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$87, DW_AT_external

	.global	_PT3Timer
_PT3Timer:	.usect	".ebss",1,1,0
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("PT3Timer")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_PT3Timer")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_addr _PT3Timer]
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$88, DW_AT_external

	.global	_FuMoTimer
_FuMoTimer:	.usect	".ebss",1,1,0
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("FuMoTimer")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_FuMoTimer")
	.dwattr $C$DW$89, DW_AT_location[DW_OP_addr _FuMoTimer]
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$89, DW_AT_external

$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("elapsed_time")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_elapsed_time")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$90, DW_AT_declaration
	.dwattr $C$DW$90, DW_AT_external

	.global	_SccPanneltimer_callback
_SccPanneltimer_callback:	.usect	".ebss",2,1,1
$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("SccPanneltimer_callback")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_SccPanneltimer_callback")
	.dwattr $C$DW$91, DW_AT_location[DW_OP_addr _SccPanneltimer_callback]
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$91, DW_AT_external

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("FileBytes_All")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_FileBytes_All")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$149)
	.dwattr $C$DW$92, DW_AT_declaration
	.dwattr $C$DW$92, DW_AT_external

$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("last_PRD_val")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_last_PRD_val")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$93, DW_AT_declaration
	.dwattr $C$DW$93, DW_AT_external


$C$DW$94	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$94, DW_AT_name("memcpy")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$94, DW_AT_declaration
	.dwattr $C$DW$94, DW_AT_external
$C$DW$95	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$3)

$C$DW$96	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$77)

$C$DW$97	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$78)

	.dwendtag $C$DW$94

	.global	_SciReceiveDataDeal
_SciReceiveDataDeal:	.usect	".ebss",2,1,1
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("SciReceiveDataDeal")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_SciReceiveDataDeal")
	.dwattr $C$DW$98, DW_AT_location[DW_OP_addr _SciReceiveDataDeal]
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$159)
	.dwattr $C$DW$98, DW_AT_external

	.global	_SCIA_FREQ
_SCIA_FREQ:	.usect	".ebss",2,1,1
$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("SCIA_FREQ")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_SCIA_FREQ")
	.dwattr $C$DW$99, DW_AT_location[DW_OP_addr _SCIA_FREQ]
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$149)
	.dwattr $C$DW$99, DW_AT_external

	.global	_DataHead
_DataHead:	.usect	".ebss",2,1,1
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("DataHead")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_DataHead")
	.dwattr $C$DW$100, DW_AT_location[DW_OP_addr _DataHead]
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$100, DW_AT_external

$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("Sem_Flg")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_Sem_Flg")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$151)
	.dwattr $C$DW$101, DW_AT_declaration
	.dwattr $C$DW$101, DW_AT_external


$C$DW$102	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$102, DW_AT_name("KoryDataFillToXram_2")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_KoryDataFillToXram_2")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$171)
	.dwattr $C$DW$102, DW_AT_declaration
	.dwattr $C$DW$102, DW_AT_external
	.dwendtag $C$DW$102


$C$DW$103	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$103, DW_AT_name("FtoINT")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_FtoINT")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$154)
	.dwattr $C$DW$103, DW_AT_declaration
	.dwattr $C$DW$103, DW_AT_external
$C$DW$104	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$154)

	.dwendtag $C$DW$103


$C$DW$105	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$105, DW_AT_name("OSFlagPost")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_OSFlagPost")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$105, DW_AT_declaration
	.dwattr $C$DW$105, DW_AT_external
$C$DW$106	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$151)

$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$55)

$C$DW$108	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$53)

$C$DW$109	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$117)

	.dwendtag $C$DW$105

	.global	_DataEnd
_DataEnd:	.usect	".ebss",2,1,1
$C$DW$110	.dwtag  DW_TAG_variable
	.dwattr $C$DW$110, DW_AT_name("DataEnd")
	.dwattr $C$DW$110, DW_AT_TI_symbol_name("_DataEnd")
	.dwattr $C$DW$110, DW_AT_location[DW_OP_addr _DataEnd]
	.dwattr $C$DW$110, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$110, DW_AT_external

$C$DW$111	.dwtag  DW_TAG_variable
	.dwattr $C$DW$111, DW_AT_name("SciaRx_NotFile_cmd")
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_SciaRx_NotFile_cmd")
	.dwattr $C$DW$111, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$111, DW_AT_declaration
	.dwattr $C$DW$111, DW_AT_external

$C$DW$112	.dwtag  DW_TAG_variable
	.dwattr $C$DW$112, DW_AT_name("ScibRegs")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_ScibRegs")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$112, DW_AT_declaration
	.dwattr $C$DW$112, DW_AT_external

$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("ScicRegs")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_ScicRegs")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$113, DW_AT_declaration
	.dwattr $C$DW$113, DW_AT_external

$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("SciaRegs")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_SciaRegs")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$114, DW_AT_declaration
	.dwattr $C$DW$114, DW_AT_external

$C$DW$115	.dwtag  DW_TAG_variable
	.dwattr $C$DW$115, DW_AT_name("SciaRx_interrupt")
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_SciaRx_interrupt")
	.dwattr $C$DW$115, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$115, DW_AT_declaration
	.dwattr $C$DW$115, DW_AT_external

$C$DW$116	.dwtag  DW_TAG_variable
	.dwattr $C$DW$116, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$116, DW_AT_declaration
	.dwattr $C$DW$116, DW_AT_external

	.global	_ScibRxDispBuf
_ScibRxDispBuf:	.usect	"ScibRxBuffer",74,1,0
$C$DW$117	.dwtag  DW_TAG_variable
	.dwattr $C$DW$117, DW_AT_name("ScibRxDispBuf")
	.dwattr $C$DW$117, DW_AT_TI_symbol_name("_ScibRxDispBuf")
	.dwattr $C$DW$117, DW_AT_location[DW_OP_addr _ScibRxDispBuf]
	.dwattr $C$DW$117, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$117, DW_AT_external

	.global	_ScibRxBuf
_ScibRxBuf:	.usect	"ScibRxBuffer",74,1,0
$C$DW$118	.dwtag  DW_TAG_variable
	.dwattr $C$DW$118, DW_AT_name("ScibRxBuf")
	.dwattr $C$DW$118, DW_AT_TI_symbol_name("_ScibRxBuf")
	.dwattr $C$DW$118, DW_AT_location[DW_OP_addr _ScibRxBuf]
	.dwattr $C$DW$118, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$118, DW_AT_external

	.global	_ScicRxBuf
_ScicRxBuf:	.usect	"ScicBuffer",310,1,0
$C$DW$119	.dwtag  DW_TAG_variable
	.dwattr $C$DW$119, DW_AT_name("ScicRxBuf")
	.dwattr $C$DW$119, DW_AT_TI_symbol_name("_ScicRxBuf")
	.dwattr $C$DW$119, DW_AT_location[DW_OP_addr _ScicRxBuf]
	.dwattr $C$DW$119, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$119, DW_AT_external

	.global	_ScicTxBuf
_ScicTxBuf:	.usect	"ScicBuffer",310,1,0
$C$DW$120	.dwtag  DW_TAG_variable
	.dwattr $C$DW$120, DW_AT_name("ScicTxBuf")
	.dwattr $C$DW$120, DW_AT_TI_symbol_name("_ScicTxBuf")
	.dwattr $C$DW$120, DW_AT_location[DW_OP_addr _ScicTxBuf]
	.dwattr $C$DW$120, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$120, DW_AT_external

	.global	_SciaTxMainBuf
_SciaTxMainBuf:	.usect	"SciaBuffer",310,1,0
$C$DW$121	.dwtag  DW_TAG_variable
	.dwattr $C$DW$121, DW_AT_name("SciaTxMainBuf")
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_SciaTxMainBuf")
	.dwattr $C$DW$121, DW_AT_location[DW_OP_addr _SciaTxMainBuf]
	.dwattr $C$DW$121, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$121, DW_AT_external

	.global	_SciaTxBuf
_SciaTxBuf:	.usect	"SciaBuffer",410,1,0
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("SciaTxBuf")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_SciaTxBuf")
	.dwattr $C$DW$122, DW_AT_location[DW_OP_addr _SciaTxBuf]
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$160)
	.dwattr $C$DW$122, DW_AT_external

	.global	_ScibTxBuf
_ScibTxBuf:	.usect	"ScibTxBuffer",458,1,0
$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("ScibTxBuf")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_ScibTxBuf")
	.dwattr $C$DW$123, DW_AT_location[DW_OP_addr _ScibTxBuf]
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$162)
	.dwattr $C$DW$123, DW_AT_external

	.global	_PlotFileBuf
_PlotFileBuf:	.usect	"HpglFile",65536,1,0
$C$DW$124	.dwtag  DW_TAG_variable
	.dwattr $C$DW$124, DW_AT_name("PlotFileBuf")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_PlotFileBuf")
	.dwattr $C$DW$124, DW_AT_location[DW_OP_addr _PlotFileBuf]
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$124, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\301362 
	.sect	".text"
	.clink
	.global	_iniErrorBuffer

$C$DW$125	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$125, DW_AT_name("iniErrorBuffer")
	.dwattr $C$DW$125, DW_AT_low_pc(_iniErrorBuffer)
	.dwattr $C$DW$125, DW_AT_high_pc(0x00)
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_iniErrorBuffer")
	.dwattr $C$DW$125, DW_AT_external
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$125, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$125, DW_AT_TI_begin_line(0xe3)
	.dwattr $C$DW$125, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$125, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 228,column 1,is_stmt,address _iniErrorBuffer,isa 0

	.dwfde $C$DW$CIE, _iniErrorBuffer
;----------------------------------------------------------------------
; 227 | int iniErrorBuffer(void)                                               
; 229 | //int i;                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _iniErrorBuffer               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_iniErrorBuffer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 230,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 230 | MainErrorIndex=0;                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_MainErrorIndex   ; [CPU_U] 
        MOV       @_MainErrorIndex,#0   ; [CPU_] |230| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 231,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | InteErrorIndex=0;                                                      
; 232 | //for(i=0;i<0x400;i++) MainErrorBuffer[i] = 0;  // Çå 0                
;----------------------------------------------------------------------
        MOV       @_InteErrorIndex,#0   ; [CPU_] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 233,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 234,column 1,is_stmt,isa 0
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$125, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$125, DW_AT_TI_end_line(0xea)
	.dwattr $C$DW$125, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$125

	.sect	".text"
	.clink
	.global	_IniFileSpace

$C$DW$127	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$127, DW_AT_name("IniFileSpace")
	.dwattr $C$DW$127, DW_AT_low_pc(_IniFileSpace)
	.dwattr $C$DW$127, DW_AT_high_pc(0x00)
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_IniFileSpace")
	.dwattr $C$DW$127, DW_AT_external
	.dwattr $C$DW$127, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$127, DW_AT_TI_begin_line(0xf4)
	.dwattr $C$DW$127, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$127, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 245,column 1,is_stmt,address _IniFileSpace,isa 0

	.dwfde $C$DW$CIE, _IniFileSpace
;----------------------------------------------------------------------
; 244 | void IniFileSpace(void)                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniFileSpace                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IniFileSpace:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | DataHead                = PlotFileBuf;  //ÎÄ¼þ¿Õ¼ä,file's contents main
;     |  space                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_PlotFileBuf    ; [CPU_U] |246| 
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      @_DataHead,XAR4       ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | DataEnd                 = PlotFileBuf;                                 
;----------------------------------------------------------------------
        MOVL      @_DataEnd,XAR4        ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | bFilehigh               = 0;                                           
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh        ; [CPU_U] 
        MOV       @_bFilehigh,#0        ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | bFilehigh_read  = 0;                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh_read   ; [CPU_U] 
        MOV       @_bFilehigh_read,#0   ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 250,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | FileBytes_All   = 0L;                                                  
; 251 | //      zip_cc  = zip_cc_last = 0;                                     
; 252 | //      zip_bit = zip_bit_last = 7; // ÒÑÓÃbit Öµ                      
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |250| 
        MOVW      DP,#_FileBytes_All    ; [CPU_U] 
        MOVL      @_FileBytes_All,ACC   ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 253,column 1,is_stmt,isa 0
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$127, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$127, DW_AT_TI_end_line(0xfd)
	.dwattr $C$DW$127, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$127

	.sect	".text"
	.clink
	.global	_ResumFileSpace

$C$DW$129	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$129, DW_AT_name("ResumFileSpace")
	.dwattr $C$DW$129, DW_AT_low_pc(_ResumFileSpace)
	.dwattr $C$DW$129, DW_AT_high_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_ResumFileSpace")
	.dwattr $C$DW$129, DW_AT_external
	.dwattr $C$DW$129, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$129, DW_AT_TI_begin_line(0x100)
	.dwattr $C$DW$129, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$129, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 257,column 1,is_stmt,address _ResumFileSpace,isa 0

	.dwfde $C$DW$CIE, _ResumFileSpace
;----------------------------------------------------------------------
; 256 | void ResumFileSpace(void)                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ResumFileSpace               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ResumFileSpace:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("cpu_sr")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | DisableInterrupt;                                                      
; 260 | //if(repeatcutable)                                                    
; 261 | //{                                                                    
;----------------------------------------------------------------------
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |259| 
        ; call occurs [#_CPU_SR_Save] ; [] |259| 
        MOV       *-SP[1],AL            ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 262,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | DataHead = PlotFileBuf;  //ÎÄ¼þ¿Õ¼ä,file's contents main space         
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      XAR4,#_PlotFileBuf    ; [CPU_U] |262| 
        MOVL      @_DataHead,XAR4       ; [CPU_] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 263,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | bFilehigh = 0;                                                         
; 264 | //}                                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh        ; [CPU_U] 
        MOV       @_bFilehigh,#0        ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |265| 
        ; call occurs [#_CPU_SR_Restore] ; [] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 267,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$129, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$129, DW_AT_TI_end_line(0x10b)
	.dwattr $C$DW$129, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$129

	.sect	".text"
	.clink
	.global	_SetSem_Flg

$C$DW$134	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$134, DW_AT_name("SetSem_Flg")
	.dwattr $C$DW$134, DW_AT_low_pc(_SetSem_Flg)
	.dwattr $C$DW$134, DW_AT_high_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_SetSem_Flg")
	.dwattr $C$DW$134, DW_AT_external
	.dwattr $C$DW$134, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$134, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$134, DW_AT_TI_begin_line(0x10e)
	.dwattr $C$DW$134, DW_AT_TI_begin_column(0x07)
	.dwattr $C$DW$134, DW_AT_TI_max_frame_size(-24)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 271,column 1,is_stmt,address _SetSem_Flg,isa 0

	.dwfde $C$DW$CIE, _SetSem_Flg
$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_name("flagbit")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_flagbit")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 270 | INT8U SetSem_Flg(U32 flagbit)   // ÉèÖÃ Set_Flg ±êÖ¾Î»                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetSem_Flg                   FR SIZE:  22           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            4 Parameter, 18 Auto,  0 SOE     *
;***************************************************************

_SetSem_Flg:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#22                ; [CPU_U] 
	.dwcfi	cfa_offset, -24
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("flagbit")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_flagbit")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_breg20 -6]

$C$DW$137	.dwtag  DW_TAG_variable
	.dwattr $C$DW$137, DW_AT_name("os_err")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_os_err")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_breg20 -7]

$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("str")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_str")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -22]

;----------------------------------------------------------------------
; 272 | INT8U os_err;                                                          
; 273 | char str[15];                                                          
;----------------------------------------------------------------------
        MOVL      *-SP[6],ACC           ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | OSFlagPost( Sem_Flg, (OS_FLAGS)flagbit, OS_FLAG_SET,  &os_err ); //    
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |274| 
        MOVW      DP,#_Sem_Flg          ; [CPU_U] 
        MOVB      *-SP[1],#1,UNC        ; [CPU_] |274| 
        MOVL      XAR4,@_Sem_Flg        ; [CPU_] |274| 
        SUBB      XAR5,#7               ; [CPU_U] |274| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |274| 
        MOVZ      AR5,AR5               ; [CPU_] |274| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("_OSFlagPost")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #_OSFlagPost          ; [CPU_] |274| 
        ; call occurs [#_OSFlagPost] ; [] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | if(os_err != OS_ERR_NONE){                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |275| 
        B         $C$L1,EQ              ; [CPU_] |275| 
        ; branchcc occurs ; [] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 276,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | sprintf(str,"0x%hX",flagbit);                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |276| 
        MOVL      XAR5,#$C$FSL1         ; [CPU_U] |276| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |276| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |276| 
        SUBB      XAR4,#22              ; [CPU_U] |276| 
        MOVL      *-SP[4],ACC           ; [CPU_] |276| 
        MOVZ      AR4,AR4               ; [CPU_] |276| 
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_name("_sprintf")
	.dwattr $C$DW$140, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |276| 
        ; call occurs [#_sprintf] ; [] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 277,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | OSprintf(str,os_err);   // ÏÔÊ¾³ö´íÂë                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |277| 
        MOV       AL,*-SP[7]            ; [CPU_] |277| 
        SUBB      XAR4,#22              ; [CPU_U] |277| 
        MOVZ      AR4,AR4               ; [CPU_] |277| 
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_name("_OSprintf")
	.dwattr $C$DW$141, DW_AT_TI_call

        LCR       #_OSprintf            ; [CPU_] |277| 
        ; call occurs [#_OSprintf] ; [] |277| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | return os_err;                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 280,column 1,is_stmt,isa 0
        SUBB      SP,#22                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$134, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$134, DW_AT_TI_end_line(0x118)
	.dwattr $C$DW$134, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$134

	.sect	".text"
	.clink
	.global	_sciram_ini

$C$DW$143	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$143, DW_AT_name("sciram_ini")
	.dwattr $C$DW$143, DW_AT_low_pc(_sciram_ini)
	.dwattr $C$DW$143, DW_AT_high_pc(0x00)
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_sciram_ini")
	.dwattr $C$DW$143, DW_AT_external
	.dwattr $C$DW$143, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$143, DW_AT_TI_begin_line(0x11d)
	.dwattr $C$DW$143, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$143, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 286,column 1,is_stmt,address _sciram_ini,isa 0

	.dwfde $C$DW$CIE, _sciram_ini
;----------------------------------------------------------------------
; 285 | void sciram_ini(void)  // ÉÏµç³õÊ¼»¯ , ¿ªÖÐ¶ÏÇ°                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sciram_ini                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_sciram_ini:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 287,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 287 | IniFileSpace();         //ÎÄ¼þ¿Õ¼ä³õÊ¼»¯                               
;----------------------------------------------------------------------
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_IniFileSpace")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_IniFileSpace        ; [CPU_] |287| 
        ; call occurs [#_IniFileSpace] ; [] |287| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 289,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 289 | ScicRxBuf[0] = 0;                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRxBuf        ; [CPU_U] 
        MOV       @_ScicRxBuf,#0        ; [CPU_] |289| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 291,column 1,is_stmt,isa 0
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$143, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$143, DW_AT_TI_end_line(0x123)
	.dwattr $C$DW$143, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$143

	.sect	".text"
	.clink
	.global	_SCIBBeCanDMA2

$C$DW$146	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$146, DW_AT_name("SCIBBeCanDMA2")
	.dwattr $C$DW$146, DW_AT_low_pc(_SCIBBeCanDMA2)
	.dwattr $C$DW$146, DW_AT_high_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_SCIBBeCanDMA2")
	.dwattr $C$DW$146, DW_AT_external
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$146, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$146, DW_AT_TI_begin_line(0x14a)
	.dwattr $C$DW$146, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$146, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 331,column 1,is_stmt,address _SCIBBeCanDMA2,isa 0

	.dwfde $C$DW$CIE, _SCIBBeCanDMA2
$C$DW$147	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$147, DW_AT_name("len")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 330 | int SCIBBeCanDMA2(int len)      // ±ØÐë ¹ØÖÐ¶Ï µ÷ÓÃ   ÄÜ·ñÊ¹ÓÃ DMA2 , Ð
;     | ´ ÏÔÊ¾»º´æ FillDataToBuff SCIBTXBUFSIZE ScibTxBuf                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SCIBBeCanDMA2                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SCIBBeCanDMA2:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("len")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_breg20 -1]

$C$DW$149	.dwtag  DW_TAG_variable
	.dwattr $C$DW$149, DW_AT_name("remlen")
	.dwattr $C$DW$149, DW_AT_TI_symbol_name("_remlen")
	.dwattr $C$DW$149, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$149, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 332 | //CPU_SR_ALLOC();                                                      
; 333 | int remlen;                                                            
; 335 | //DisableInterrupt;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |331| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | if(ScibWritePtr == ScibSendPtr) {                                      
;----------------------------------------------------------------------
        MOVW      DP,#_ScibSendPtr      ; [CPU_U] 
        MOV       AL,@_ScibSendPtr      ; [CPU_] |336| 
        CMP       AL,@_ScibWritePtr     ; [CPU_] |336| 
        B         $C$L2,NEQ             ; [CPU_] |336| 
        ; branchcc occurs ; [] |336| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 337,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | ScibWritePtr = ScibSendPtr = 0; // ±ãÓÚ DMA                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |337| 
        MOV       @_ScibSendPtr,AL      ; [CPU_] |337| 
        MOV       @_ScibWritePtr,AL     ; [CPU_] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 338,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 338 | remlen = SCIBTXBUFSIZE-1;       // È«³¤                                
;----------------------------------------------------------------------
        MOV       *-SP[2],#447          ; [CPU_] |338| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 339,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 340 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        B         $C$L4,UNC             ; [CPU_] |339| 
        ; branch occurs ; [] |339| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 341,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 341 | else if(ScibWritePtr > ScibSendPtr) // ScibWritePtr --> SCIBTXBUFSIZE  
;----------------------------------------------------------------------
        CMP       AL,@_ScibWritePtr     ; [CPU_] |341| 
        B         $C$L3,GEQ             ; [CPU_] |341| 
        ; branchcc occurs ; [] |341| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 343,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 343 | remlen = SCIBTXBUFSIZE - ScibWritePtr;                                 
;----------------------------------------------------------------------
        MOV       AL,#448               ; [CPU_] |343| 
        SUB       AL,@_ScibWritePtr     ; [CPU_] |343| 
        MOV       *-SP[2],AL            ; [CPU_] |343| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 344,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 344 | }else{ //ScibWritePtr Ð¡ --> ScibSendPtr                               
;----------------------------------------------------------------------
        B         $C$L4,UNC             ; [CPU_] |344| 
        ; branch occurs ; [] |344| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 345,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | remlen = ScibSendPtr - ScibWritePtr - 1;                               
;----------------------------------------------------------------------
        SUB       AL,@_ScibWritePtr     ; [CPU_] |345| 
        ADDB      AL,#-1                ; [CPU_] |345| 
        MOV       *-SP[2],AL            ; [CPU_] |345| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 347,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | if(remlen > len )       return 1; // ¿ÉÒÔ DMA                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |347| 
        CMP       AL,*-SP[2]            ; [CPU_] |347| 
        B         $C$L5,GEQ             ; [CPU_] |347| 
        ; branchcc occurs ; [] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 347,column 21,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |347| 
        B         $C$L6,UNC             ; [CPU_] |347| 
        ; branch occurs ; [] |347| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 348,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | else                            return 0; // ²½Ëã                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |348| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 349,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$146, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$146, DW_AT_TI_end_line(0x15d)
	.dwattr $C$DW$146, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$146

	.sect	".text"
	.clink
	.global	_SCIABeCanDMA2

$C$DW$151	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$151, DW_AT_name("SCIABeCanDMA2")
	.dwattr $C$DW$151, DW_AT_low_pc(_SCIABeCanDMA2)
	.dwattr $C$DW$151, DW_AT_high_pc(0x00)
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_SCIABeCanDMA2")
	.dwattr $C$DW$151, DW_AT_external
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$151, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$151, DW_AT_TI_begin_line(0x15f)
	.dwattr $C$DW$151, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$151, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 352,column 1,is_stmt,address _SCIABeCanDMA2,isa 0

	.dwfde $C$DW$CIE, _SCIABeCanDMA2
$C$DW$152	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$152, DW_AT_name("len")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 351 | int SCIABeCanDMA2(int len)      // ±ØÐë ¹ØÖÐ¶Ï µ÷ÓÃ   ÄÜ·ñÊ¹ÓÃ DMA2 , Ð
;     | ´ ÏÔÊ¾»º´æ                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SCIABeCanDMA2                FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_SCIABeCanDMA2:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("len")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_breg20 -1]

$C$DW$154	.dwtag  DW_TAG_variable
	.dwattr $C$DW$154, DW_AT_name("remlen")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_remlen")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 353 | //CPU_SR_ALLOC();                                                      
; 354 | int remlen;                                                            
; 356 | //DisableInterrupt;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 357,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 357 | if(SciaWritePtr == SciaSendPtr) {                                      
;----------------------------------------------------------------------
        MOVW      DP,#_SciaSendPtr      ; [CPU_U] 
        MOV       AL,@_SciaSendPtr      ; [CPU_] |357| 
        CMP       AL,@_SciaWritePtr     ; [CPU_] |357| 
        B         $C$L7,NEQ             ; [CPU_] |357| 
        ; branchcc occurs ; [] |357| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 358,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 358 | SciaWritePtr = SciaSendPtr = 0; // ±ãÓÚ DMA                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |358| 
        MOV       @_SciaSendPtr,AL      ; [CPU_] |358| 
        MOV       @_SciaWritePtr,AL     ; [CPU_] |358| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 359,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 359 | remlen = SCISENDBUFSIZE-1;      // È«³¤                                
;----------------------------------------------------------------------
        MOV       *-SP[2],#399          ; [CPU_] |359| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 361 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        B         $C$L9,UNC             ; [CPU_] |360| 
        ; branch occurs ; [] |360| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 362,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 362 | else if(SciaWritePtr > SciaSendPtr) // SciaWritePtr --> SCISENDBUFSIZE 
;----------------------------------------------------------------------
        CMP       AL,@_SciaWritePtr     ; [CPU_] |362| 
        B         $C$L8,GEQ             ; [CPU_] |362| 
        ; branchcc occurs ; [] |362| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 364,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 364 | remlen = SCISENDBUFSIZE - SciaWritePtr;                                
;----------------------------------------------------------------------
        MOV       AL,#400               ; [CPU_] |364| 
        SUB       AL,@_SciaWritePtr     ; [CPU_] |364| 
        MOV       *-SP[2],AL            ; [CPU_] |364| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 365,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 365 | }else{ //SciaWritePtr Ð¡ --> SciaSendPtr                               
;----------------------------------------------------------------------
        B         $C$L9,UNC             ; [CPU_] |365| 
        ; branch occurs ; [] |365| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 366,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 366 | remlen = SciaSendPtr - SciaWritePtr - 1;                               
;----------------------------------------------------------------------
        SUB       AL,@_SciaWritePtr     ; [CPU_] |366| 
        ADDB      AL,#-1                ; [CPU_] |366| 
        MOV       *-SP[2],AL            ; [CPU_] |366| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 368,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | if(remlen > len )       return 1; // ¿ÉÒÔ DMA                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |368| 
        CMP       AL,*-SP[2]            ; [CPU_] |368| 
        B         $C$L10,GEQ            ; [CPU_] |368| 
        ; branchcc occurs ; [] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 368,column 21,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |368| 
        B         $C$L11,UNC            ; [CPU_] |368| 
        ; branch occurs ; [] |368| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 369,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | else                            return 0; // ²½Ëã                      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |369| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 370,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$151, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$151, DW_AT_TI_end_line(0x172)
	.dwattr $C$DW$151, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$151

	.sect	".text"
	.clink
	.global	_scia_fifo_init

$C$DW$156	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$156, DW_AT_name("scia_fifo_init")
	.dwattr $C$DW$156, DW_AT_low_pc(_scia_fifo_init)
	.dwattr $C$DW$156, DW_AT_high_pc(0x00)
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_scia_fifo_init")
	.dwattr $C$DW$156, DW_AT_external
	.dwattr $C$DW$156, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$156, DW_AT_TI_begin_line(0x178)
	.dwattr $C$DW$156, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$156, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 377,column 1,is_stmt,address _scia_fifo_init,isa 0

	.dwfde $C$DW$CIE, _scia_fifo_init
;----------------------------------------------------------------------
; 376 | void scia_fifo_init()                                                  
; 378 | //F32 SCIA_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIA_FREQ*8))-1);      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scia_fifo_init               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_scia_fifo_init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 379,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | SciaRegs.SCICCR.all =0x0007;   // 1 stop bit,  No loopback             
; 380 |                                // No parity,8 char bits,               
; 381 |                                // async mode, idle-line protocol       
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs         ; [CPU_U] 
        MOVB      @_SciaRegs,#7,UNC     ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 382,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | SciaRegs.SCICTL1.all =0x0003;  // enable TX, RX, internal SCICLK,      
; 383 |                                // Disable RX ERR, SLEEP, TXWAKE        
;----------------------------------------------------------------------
        MOVB      @_SciaRegs+1,#3,UNC   ; [CPU_] |382| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 384,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | SciaRegs.SCICTL1.bit.RXERRINTENA = 1;        //Enable Rx ERR interrupt;
;----------------------------------------------------------------------
        OR        @_SciaRegs+1,#0x0040  ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 386,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | SciaRegs.SCICTL2.bit.TXINTENA =0;                                      
;----------------------------------------------------------------------
        AND       @_SciaRegs+4,#0xfffe  ; [CPU_] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 387,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | SciaRegs.SCICTL2.bit.RXBKINTENA =1;                                    
;----------------------------------------------------------------------
        OR        @_SciaRegs+4,#0x0002  ; [CPU_] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 388,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 388 | SciaRegs.SCIHBAUD = 0x0000;                                            
;----------------------------------------------------------------------
        MOV       @_SciaRegs+2,#0       ; [CPU_] |388| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 389,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 389 | SciaRegs.SCILBAUD = SCIA_PRD;                                          
; 390 | //SciaRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back                
;----------------------------------------------------------------------
        MOVW      DP,#_SCIA_FREQ        ; [CPU_U] 
        I32TOF32  R0H,@_SCIA_FREQ       ; [CPU_] |389| 
        NOP       ; [CPU_] 
        MPYF32    R1H,R0H,#16640        ; [CPU_] |389| 
        MOVIZ     R0H,#19471            ; [CPU_] |389| 
        MOVXI     R0H,#3352             ; [CPU_] |389| 
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |389| 
        ; call occurs [#FS$$DIV] ; [] |389| 
        ADDF32    R0H,R0H,#49024        ; [CPU_] |389| 
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_name("_FtoINT")
	.dwattr $C$DW$158, DW_AT_TI_call

        LCR       #_FtoINT              ; [CPU_] |389| 
        ; call occurs [#_FtoINT] ; [] |389| 
        F32TOUI16 R0H,R0H               ; [CPU_] |389| 
        NOP       ; [CPU_] 
        MOVW      DP,#_SciaRegs+3       ; [CPU_U] 
        MOV32     ACC,R0H               ; [CPU_] |389| 
        MOV       @_SciaRegs+3,AL       ; [CPU_] |389| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 391,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 391 | SciaRegs.SCIFFTX.bit.SCIRST = 0;     //clear txfifo                    
;----------------------------------------------------------------------
        AND       @_SciaRegs+10,#0x7fff ; [CPU_] |391| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 392,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 392 | SciaRegs.SCIFFTX.all=0xC024;         //once 4bytes for tx int          
;----------------------------------------------------------------------
        MOV       @_SciaRegs+10,#49188  ; [CPU_] |392| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 393,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 393 | SciaRegs.SCIFFRX.all=0x002c;         //12bytes interrupt. 12*10us=120us
;     |  Ò»´ÎÖÐ¶Ï¡£ 1ms receive 10 bytes then rx int;                          
;----------------------------------------------------------------------
        MOVB      @_SciaRegs+11,#44,UNC ; [CPU_] |393| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 394,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 394 | SciaRegs.SCIFFCT.all=0x0008;         // ÑÓ³Ù 8                         
; 398 | //SciaRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset       
;----------------------------------------------------------------------
        MOVB      @_SciaRegs+12,#8,UNC  ; [CPU_] |394| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 399,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 399 | SciaRegs.SCICTL1.bit.SWRESET = 1;    //Enable scia                     
;----------------------------------------------------------------------
        OR        @_SciaRegs+1,#0x0020  ; [CPU_] |399| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 400,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 400 | SciaRegs.SCIFFTX.bit.TXFIFOXRESET=1;                                   
;----------------------------------------------------------------------
        OR        @_SciaRegs+10,#0x2000 ; [CPU_] |400| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 401,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 401 | SciaRegs.SCIFFRX.bit.RXFIFORESET=1;                                    
;----------------------------------------------------------------------
        OR        @_SciaRegs+11,#0x2000 ; [CPU_] |401| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 402,column 1,is_stmt,isa 0
$C$DW$159	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$159, DW_AT_low_pc(0x00)
	.dwattr $C$DW$159, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$156, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$156, DW_AT_TI_end_line(0x192)
	.dwattr $C$DW$156, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$156

	.sect	"RamFuncs:retain"
	.retain
	.retainrefs
	.global	_sciaTxFifoIsr

$C$DW$160	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$160, DW_AT_name("sciaTxFifoIsr")
	.dwattr $C$DW$160, DW_AT_low_pc(_sciaTxFifoIsr)
	.dwattr $C$DW$160, DW_AT_high_pc(0x00)
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_sciaTxFifoIsr")
	.dwattr $C$DW$160, DW_AT_external
	.dwattr $C$DW$160, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$160, DW_AT_TI_begin_line(0x195)
	.dwattr $C$DW$160, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$160, DW_AT_TI_interrupt
	.dwattr $C$DW$160, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 406,column 1,is_stmt,address _sciaTxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _sciaTxFifoIsr
;----------------------------------------------------------------------
; 405 | interrupt void sciaTxFifoIsr(void)// interrupt                         
; 407 | Uint16 i;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sciaTxFifoIsr                FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto, 24 SOE     *
;***************************************************************

_sciaTxFifoIsr:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -28
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("i")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | OSIntEnter();                                                          
;----------------------------------------------------------------------
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |409| 
        ; call occurs [#_OSIntEnter] ; [] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX               
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |410| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |410| 
        ; call occurs [#_BSP_IntEn] ; [] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 411,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | if(SciaSendPtr != SciaWritePtr )                                       
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,@_SciaWritePtr     ; [CPU_] |411| 
        CMP       AL,@_SciaSendPtr      ; [CPU_] |411| 
        B         $C$L15,EQ             ; [CPU_] |411| 
        ; branchcc occurs ; [] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 413,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | for (i = 16 - SciaRegs.SCIFFTX.bit.TXFFST; (i > 0) && (SciaSendPtr != S
;     | ciaWritePtr); i --)                                                    
; 414 |         {//                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+10      ; [CPU_U] 
        MOVB      AH,#16                ; [CPU_] |413| 
        AND       AL,@_SciaRegs+10,#0x1f00 ; [CPU_] |413| 
        LSR       AL,8                  ; [CPU_] |413| 
        SUB       AH,AL                 ; [CPU_] |413| 
        MOV       *-SP[1],AH            ; [CPU_] |413| 
        MOVL      XAR4,#_SciaTxBuf      ; [CPU_U] |415| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L14,UNC            ; [CPU_] |413| 
        ; branch occurs ; [] |413| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 415,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 415 | SciaRegs.SCITXBUF =SciaTxBuf[SciaSendPtr++];                           
;----------------------------------------------------------------------
        MOVZ      AR6,@_SciaSendPtr     ; [CPU_] |415| 
        MOVL      ACC,XAR4              ; [CPU_] |415| 
        ADD       ACC,AR6               ; [CPU_] |415| 
        MOVL      XAR7,ACC              ; [CPU_] |415| 
        INC       @_SciaSendPtr         ; [CPU_] |415| 
        MOVW      DP,#_SciaRegs+9       ; [CPU_U] 
        MOV       AL,*XAR7              ; [CPU_] |415| 
        MOV       @_SciaRegs+9,AL       ; [CPU_] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 416,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | if(SciaSendPtr >= SCISENDBUFSIZE ) SciaSendPtr=0;                      
;----------------------------------------------------------------------
        MOVW      DP,#_SciaSendPtr      ; [CPU_U] 
        CMP       @_SciaSendPtr,#400    ; [CPU_] |416| 
        B         $C$L13,LT             ; [CPU_] |416| 
        ; branchcc occurs ; [] |416| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 416,column 39,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | //transfer completely then close seriala                               
;----------------------------------------------------------------------
        MOV       @_SciaSendPtr,#0      ; [CPU_] |416| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 413,column 91,is_stmt,isa 0
        DEC       *-SP[1]               ; [CPU_] |413| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 413,column 49,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |413| 
        B         $C$L15,EQ             ; [CPU_] |413| 
        ; branchcc occurs ; [] |413| 
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,@_SciaWritePtr     ; [CPU_] |413| 
        CMP       AL,@_SciaSendPtr      ; [CPU_] |413| 
        B         $C$L12,NEQ            ; [CPU_] |413| 
        ; branchcc occurs ; [] |413| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 421,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | SciaRegs.SCIFFTX.bit.TXFFINTCLR=1;      // Clear SCI Interrupt flag    
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+10      ; [CPU_U] 
        OR        @_SciaRegs+10,#0x0040 ; [CPU_] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 422,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | if(SciaSendPtr == SciaWritePtr)  //transfer completely then close Txa  
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,@_SciaWritePtr     ; [CPU_] |422| 
        CMP       AL,@_SciaSendPtr      ; [CPU_] |422| 
        B         $C$L16,NEQ            ; [CPU_] |422| 
        ; branchcc occurs ; [] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 424,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 424 | SciaRegs.SCIFFTX.bit.TXFFIENA = 0;      // Disable                     
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+10      ; [CPU_U] 
        AND       @_SciaRegs+10,#0xffdf ; [CPU_] |424| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 427,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 427 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9; //0x100;       // Issue PIE ack
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |427| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 428,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 428 | OSIntExit();                                                           
;----------------------------------------------------------------------
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |428| 
        ; call occurs [#_OSIntExit] ; [] |428| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 429,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -26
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
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$160, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$160, DW_AT_TI_end_line(0x1ad)
	.dwattr $C$DW$160, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$160

	.sect	".text"
	.clink
	.global	_ReadSicaToIntBuff

$C$DW$166	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$166, DW_AT_name("ReadSicaToIntBuff")
	.dwattr $C$DW$166, DW_AT_low_pc(_ReadSicaToIntBuff)
	.dwattr $C$DW$166, DW_AT_high_pc(0x00)
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_ReadSicaToIntBuff")
	.dwattr $C$DW$166, DW_AT_external
	.dwattr $C$DW$166, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$166, DW_AT_TI_begin_line(0x1c1)
	.dwattr $C$DW$166, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$166, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 450,column 1,is_stmt,address _ReadSicaToIntBuff,isa 0

	.dwfde $C$DW$CIE, _ReadSicaToIntBuff
;----------------------------------------------------------------------
; 449 | void ReadSicaToIntBuff() // Only use in interrupt. Ö»ÄÜÖÐ¶Ïµ÷ÓÃ. ·ñÔò³ö
;     | ´í.   »á ¼¤»î Ïß³Ì SciaAndKeyRep_thread µ÷ÓÃ ScaCmdRepandGetKey¡£È¡ sic
;     | a Êý¾Ý µ½ SciaRx_interrupt ÖÐ, ²¢Ó¦´ð PC                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadSicaToIntBuff            FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_ReadSicaToIntBuff:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("len")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_breg20 -3]

$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("opera")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_opera")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_breg20 -4]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 451,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 451 | int len = SciaRegs.SCIFFRX.bit.RXFFST;                                 
; 452 | int opera;                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+11      ; [CPU_U] 
        AND       AL,@_SciaRegs+11,#0x1f00 ; [CPU_] |451| 
        LSR       AL,8                  ; [CPU_] |451| 
        MOV       *-SP[3],AL            ; [CPU_] |451| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 454,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | if(len)                                                                
;----------------------------------------------------------------------
        B         $C$L23,EQ             ; [CPU_] |454| 
        ; branchcc occurs ; [] |454| 

$C$DW$169	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$169, DW_AT_low_pc(0x00)
	.dwattr $C$DW$169, DW_AT_high_pc(0x00)
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("pReceive")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_pReceive")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$171)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_breg20 -6]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 456,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 456 | bufferqueue * pReceive = KoryDataFillToXram_2();        //·µ»Ø 0 ±íÊ¾ Î
;     | ´ÕÒµ½Î²   ¡£ È¡Êý¾Ýµ½ SciaRx_interrupt ÖÐ // in interrupt£¬            
;----------------------------------------------------------------------
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_KoryDataFillToXram_2")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_KoryDataFillToXram_2 ; [CPU_] |456| 
        ; call occurs [#_KoryDataFillToXram_2] ; [] |456| 
        MOVL      *-SP[6],XAR4          ; [CPU_] |456| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 457,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 457 | if(pReceive != (bufferqueue *)0)  //ÒÑ½ÓÊÕµ½Î²£¬±íÊ¾ÓÐÒ»Ö¡Êý¾ÝÔò´¦Àí   
; 459 |         int oldpend,len;                                               
; 461 |         //---- ÒÆÖ¸Õë ------                                           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[6]           ; [CPU_] |457| 
        B         $C$L22,EQ             ; [CPU_] |457| 
        ; branchcc occurs ; [] |457| 

$C$DW$172	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_high_pc(0x00)
$C$DW$173	.dwtag  DW_TAG_variable
	.dwattr $C$DW$173, DW_AT_name("oldpend")
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_oldpend")
	.dwattr $C$DW$173, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$173, DW_AT_location[DW_OP_breg20 -7]

$C$DW$174	.dwtag  DW_TAG_variable
	.dwattr $C$DW$174, DW_AT_name("len")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_breg20 -8]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 462,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | pReceive->pExtraStr = (unsigned char *)1;       //      ÓÐÊý¾Ý         
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |462| 
        MOVL      *+XAR4[6],ACC         ; [CPU_] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 463,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | if(!MoveQUEDataP(&SciaRx_interrupt,&oldpend)) // ÒÆ¶¯Ö¸Õë ±£´æ ,»»ÁíÒ»×
;     | é´æÖü ,                                                                
; 464 | {       // »» »º´æ SciaRx_NotFile_cmd ´¦Àí ½ÓÊÕµÄÊý¾Ý                  
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |463| 
        MOVL      XAR4,#_SciaRx_interrupt ; [CPU_U] |463| 
        SUBB      XAR5,#7               ; [CPU_U] |463| 
        MOVZ      AR5,AR5               ; [CPU_] |463| 
$C$DW$175	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$175, DW_AT_low_pc(0x00)
	.dwattr $C$DW$175, DW_AT_name("_MoveQUEDataP")
	.dwattr $C$DW$175, DW_AT_TI_call

        LCR       #_MoveQUEDataP        ; [CPU_] |463| 
        ; call occurs [#_MoveQUEDataP] ; [] |463| 
        CMPB      AL,#0                 ; [CPU_] |463| 
        B         $C$L20,NEQ            ; [CPU_] |463| 
        ; branchcc occurs ; [] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 465,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 465 | pReceive->pExtraStr = (unsigned char *)0;       // ±¾²¿Êý¾Ý ²»ÄÜÓÃ     
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |465| 
        MOVB      ACC,#0                ; [CPU_] |465| 
        MOVL      *+XAR4[6],ACC         ; [CPU_] |465| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 466,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | len = SciaRx_NotFile_cmd.Data_l = pReceive->Data_l;                    
; 467 | // 4 ÖÖ Êý¾Ý ×÷·Ï µÄÌõ¼þ£¬  ExtrÎÞÎ»ÖÃ£¬ zip³õÊ¼»¯£¬ zipFrame ½âÂë ÔòÊý
;     | ¾Ý×÷·Ï                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |466| 
        MOVW      DP,#_SciaRx_NotFile_cmd+3 ; [CPU_U] 
        MOV       AL,*+XAR4[3]          ; [CPU_] |466| 
        MOV       *-SP[8],AL            ; [CPU_] |466| 
        MOV       @_SciaRx_NotFile_cmd+3,AL ; [CPU_] |466| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 468,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 468 | if( len > 250 ||                                                       
; 469 |         (SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0) || /* Êý¾Ý
;     |  Ì«³¤ »ò ÉÏ´ÎÎ´´¦Àí Ôò ×÷·Ï*/                                          
; 470 |         (pReceive->cmd == RECEIVER_INIT) || /* ZIP ÎÄ¼þ³õÊ¼»¯*/        
; 471 |         (pReceive->cmd == RECV_FILE))                                  
; 472 | //if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0)               
; 473 | {// Ì«¿ì, ¶ªÆú £¬Êý¾Ý±» ·ÏÆú                                           
;----------------------------------------------------------------------
        CMPB      AL,#250               ; [CPU_] |468| 
        B         $C$L17,GT             ; [CPU_] |468| 
        ; branchcc occurs ; [] |468| 
        MOVL      ACC,@_SciaRx_NotFile_cmd+6 ; [CPU_] |468| 
        B         $C$L17,NEQ            ; [CPU_] |468| 
        ; branchcc occurs ; [] |468| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |468| 
        CMPB      AL,#2                 ; [CPU_] |468| 
        B         $C$L17,EQ             ; [CPU_] |468| 
        ; branchcc occurs ; [] |468| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |468| 
        CMPB      AL,#3                 ; [CPU_] |468| 
        B         $C$L19,NEQ            ; [CPU_] |468| 
        ; branchcc occurs ; [] |468| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 474,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 474 | if(SciaRx_NotFile_cmd.pExtraStr != (unsigned char *)0)  SetSem_Flg(0x04
;     | 00);     //  »á ¼¤»î Ïß³Ì                                              
;----------------------------------------------------------------------
        MOVL      ACC,@_SciaRx_NotFile_cmd+6 ; [CPU_] |474| 
        B         $C$L18,EQ             ; [CPU_] |474| 
        ; branchcc occurs ; [] |474| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 474,column 62,is_stmt,isa 0
        MOVL      XAR4,#1024            ; [CPU_U] |474| 
        MOVL      ACC,XAR4              ; [CPU_] |474| 
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |474| 
        ; call occurs [#_SetSem_Flg] ; [] |474| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 475,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | opera = pReceive->opera;        // GetOperaInProtocolBuf_interrupt(pRec
;     | eive);                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |475| 
        MOV       AL,*+XAR4[1]          ; [CPU_] |475| 
        MOV       *-SP[4],AL            ; [CPU_] |475| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 476,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 476 | SendDatasToSCIA_2_interrupt(RECEIVE_NAK,opera,0,(char *)pReceive->RecBu
;     | f); //Ïò PC ·¢ËÍ ¸Ã Ö¡±» ¾Ü¾ø                                          
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |476| 
        ADDL      ACC,*-SP[6]           ; [CPU_] |476| 
        MOVL      XAR4,ACC              ; [CPU_] |476| 
        MOVB      XAR5,#0               ; [CPU_] |476| 
        MOVB      AL,#11                ; [CPU_] |476| 
        MOV       AH,*-SP[4]            ; [CPU_] |476| 
        MOVL      XAR4,*+XAR4[0]        ; [CPU_] |476| 
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_SendDatasToSCIA_2_interrupt")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_SendDatasToSCIA_2_interrupt ; [CPU_] |476| 
        ; call occurs [#_SendDatasToSCIA_2_interrupt] ; [] |476| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 477,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 477 | ssprintf(" REV_Ignor ");                                               
; 478 | //ESTOP0;                                                              
; 479 | //SetSem_Flg(0x0400);   //  »á ¼¤»î Ïß³Ì SciaAndKeyRep_thread , ´¦ÀíÉÏ´
;     | ÎÊý¾Ý                                                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |477| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |477| 
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_ssprintf")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_ssprintf            ; [CPU_] |477| 
        ; call occurs [#_ssprintf] ; [] |477| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 480,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 480 | return;                                                                
; 482 | // ×ªÒÆ ½ÓÊÕµÄÊý¾Ý£¬²»¿ÉÄÜÊÇ RECV_FILE,RECEIVE_INIT Á½Ö¸Áî             
;----------------------------------------------------------------------
        B         $C$L23,UNC            ; [CPU_] |480| 
        ; branch occurs ; [] |480| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 483,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 483 | memcpy(SciaRx_NotFile_cmd.RecBuf,pReceive->RecBuf,len );        // ×ªÒÆ
;     | Êý¾Ý                                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |483| 
        ADDL      ACC,*-SP[6]           ; [CPU_] |483| 
        MOVL      XAR4,ACC              ; [CPU_] |483| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR5,*+XAR4[0]        ; [CPU_] |483| 
        MOVL      XAR4,@_SciaRx_NotFile_cmd+8 ; [CPU_] |483| 
        MOV       ACC,*-SP[8]           ; [CPU_] |483| 
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_memcpy")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |483| 
        ; call occurs [#_memcpy] ; [] |483| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 484,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 484 | SciaRx_NotFile_cmd.cmd = pReceive->cmd;                                
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[6]          ; [CPU_] |484| 
        MOVW      DP,#_SciaRx_NotFile_cmd ; [CPU_U] 
        MOV       AL,*XAR7              ; [CPU_] |484| 
        MOV       @_SciaRx_NotFile_cmd,AL ; [CPU_] |484| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 485,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 485 | SciaRx_NotFile_cmd.len = pReceive->len;                                
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[6]          ; [CPU_] |485| 
        MOV       AL,*+XAR4[2]          ; [CPU_] |485| 
        MOV       @_SciaRx_NotFile_cmd+2,AL ; [CPU_] |485| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 486,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 486 | SciaRx_NotFile_cmd.opera = pReceive->opera;                            
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[1]          ; [CPU_] |486| 
        MOV       @_SciaRx_NotFile_cmd+1,AL ; [CPU_] |486| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 487,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 487 | SciaRx_NotFile_cmd.pExtraStr = (unsigned char *)1;      // = pReceive->
;     | Data_l;                                                                
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |487| 
        MOVL      @_SciaRx_NotFile_cmd+6,ACC ; [CPU_] |487| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 488,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 488 | SetSem_Flg(0x0400);     //  »á ¼¤»î Ïß³Ì SciaAndKeyRep_thread µ÷ÓÃ ScaC
;     | mdRepandGetKey¡£ Sem_Flg 0x0400  OSFlagPost( Sem_Flg, (OS_FLAGS)0x0400,
;     |  OS_FLAG_SET,  &os_err ); //                                           
;----------------------------------------------------------------------
        MOVL      XAR4,#1024            ; [CPU_U] |488| 
        MOVL      ACC,XAR4              ; [CPU_] |488| 
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |488| 
        ; call occurs [#_SetSem_Flg] ; [] |488| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 490,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 490 | }else{                                                                 
; 491 | //----- ÉèÖÃ ÓÐÊý¾Ý  ±êÖ¾ ----SciaRx_NotFile_cmd---------              
;----------------------------------------------------------------------
        B         $C$L21,UNC            ; [CPU_] |490| 
        ; branch occurs ; [] |490| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 492,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 492 | SetSem_Flg(0x0400);     //  »á ¼¤»î Ïß³Ì SciaAndKeyRep_thread µ÷ÓÃ ScaC
;     | mdRepandGetKey¡£ Sem_Flg 0x0400  OSFlagPost( Sem_Flg, (OS_FLAGS)0x0400,
;     |  OS_FLAG_SET,  &os_err ); //                                           
;----------------------------------------------------------------------
        MOVL      XAR4,#1024            ; [CPU_U] |492| 
        MOVL      ACC,XAR4              ; [CPU_] |492| 
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$181, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |492| 
        ; call occurs [#_SetSem_Flg] ; [] |492| 
$C$L21:    
	.dwendtag $C$DW$172

$C$L22:    
	.dwendtag $C$DW$169

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 496,column 1,is_stmt,isa 0
$C$L23:    
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$166, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$166, DW_AT_TI_end_line(0x1f0)
	.dwattr $C$DW$166, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$166

	.sect	"RamFuncs:retain"
	.retain
	.retainrefs
	.global	_sciaRxFifoIsr

$C$DW$183	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$183, DW_AT_name("sciaRxFifoIsr")
	.dwattr $C$DW$183, DW_AT_low_pc(_sciaRxFifoIsr)
	.dwattr $C$DW$183, DW_AT_high_pc(0x00)
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_sciaRxFifoIsr")
	.dwattr $C$DW$183, DW_AT_external
	.dwattr $C$DW$183, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$183, DW_AT_TI_begin_line(0x1f6)
	.dwattr $C$DW$183, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$183, DW_AT_TI_interrupt
	.dwattr $C$DW$183, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 503,column 1,is_stmt,address _sciaRxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _sciaRxFifoIsr
;----------------------------------------------------------------------
; 502 | interrupt void sciaRxFifoIsr(void)                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _sciaRxFifoIsr                FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_sciaRxFifoIsr:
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
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | OSIntEnter();                                                          
;----------------------------------------------------------------------
$C$DW$184	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$184, DW_AT_low_pc(0x00)
	.dwattr $C$DW$184, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$184, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |505| 
        ; call occurs [#_OSIntEnter] ; [] |505| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 506,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX               
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |506| 
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |506| 
        ; call occurs [#_BSP_IntEn] ; [] |506| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 508,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 508 | if(SciaRegs.SCIRXST.bit.RXERROR)  //if scia error ,do clear scia       
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+5       ; [CPU_U] 
        TBIT      @_SciaRegs+5,#7       ; [CPU_] |508| 
        B         $C$L24,NTC            ; [CPU_] |508| 
        ; branchcc occurs ; [] |508| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 510,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 510 | SciaReset(0);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |510| 
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_name("_SciaReset")
	.dwattr $C$DW$186, DW_AT_TI_call

        LCR       #_SciaReset           ; [CPU_] |510| 
        ; call occurs [#_SciaReset] ; [] |510| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 511,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 511 | SciaReset(1);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |511| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_SciaReset")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_SciaReset           ; [CPU_] |511| 
        ; call occurs [#_SciaReset] ; [] |511| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 514,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | ReadSicaToIntBuff();    // È¡ sica Êý¾Ý µ½ SciaRx_interrupt ÖÐ, ²¢Ó¦´ð
;     | PC                                                                     
;----------------------------------------------------------------------
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_ReadSicaToIntBuff")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_ReadSicaToIntBuff   ; [CPU_] |514| 
        ; call occurs [#_ReadSicaToIntBuff] ; [] |514| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 516,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | SciaRegs.SCIFFRX.bit.RXFFOVRCLR = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+11      ; [CPU_U] 
        OR        @_SciaRegs+11,#0x4000 ; [CPU_] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 517,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 517 | SciaRegs.SCIFFRX.bit.RXFFINTCLR = 1;                                   
;----------------------------------------------------------------------
        OR        @_SciaRegs+11,#0x0040 ; [CPU_] |517| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 519,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9; //0x100;       // Issue PIE ack
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |519| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 520,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 520 | OSIntExit();                                                           
;----------------------------------------------------------------------
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |520| 
        ; call occurs [#_OSIntExit] ; [] |520| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 521,column 1,is_stmt,isa 0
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
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$183, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$183, DW_AT_TI_end_line(0x209)
	.dwattr $C$DW$183, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$183

	.sect	".text"
	.clink
	.global	_scib_fifo_init

$C$DW$191	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$191, DW_AT_name("scib_fifo_init")
	.dwattr $C$DW$191, DW_AT_low_pc(_scib_fifo_init)
	.dwattr $C$DW$191, DW_AT_high_pc(0x00)
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_scib_fifo_init")
	.dwattr $C$DW$191, DW_AT_external
	.dwattr $C$DW$191, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$191, DW_AT_TI_begin_line(0x20e)
	.dwattr $C$DW$191, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$191, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 527,column 1,is_stmt,address _scib_fifo_init,isa 0

	.dwfde $C$DW$CIE, _scib_fifo_init
;----------------------------------------------------------------------
; 526 | void scib_fifo_init()                                                  
; 528 | //F32 SCIB_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIB_FREQ*8))-1);      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scib_fifo_init               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_scib_fifo_init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 529,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | ScibRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback            
; 530 |                                 // No parity,8 char bits,              
; 531 |                                 // async mode, idle-line protocol      
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs         ; [CPU_U] 
        MOVB      @_ScibRegs,#7,UNC     ; [CPU_] |529| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 532,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 532 | ScibRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,     
; 533 |                                 // Disable RX ERR interrupt, SLEEP, TXW
;     | AKE                                                                    
;----------------------------------------------------------------------
        MOVB      @_ScibRegs+1,#3,UNC   ; [CPU_] |532| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 534,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 534 | ScibRegs.SCICTL1.bit.RXERRINTENA = 1;        //Enable Rx ERR interrupt;
;----------------------------------------------------------------------
        OR        @_ScibRegs+1,#0x0040  ; [CPU_] |534| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 536,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 536 | ScibRegs.SCICTL2.bit.TXINTENA =0;                                      
;----------------------------------------------------------------------
        AND       @_ScibRegs+4,#0xfffe  ; [CPU_] |536| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 537,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 537 | ScibRegs.SCICTL2.bit.RXBKINTENA =1;                                    
;----------------------------------------------------------------------
        OR        @_ScibRegs+4,#0x0002  ; [CPU_] |537| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 538,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 538 | ScibRegs.SCIHBAUD    =0x0000;                                          
;----------------------------------------------------------------------
        MOV       @_ScibRegs+2,#0       ; [CPU_] |538| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 539,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 539 | ScibRegs.SCILBAUD    =SCIB_PRD;                                        
; 540 | //ScibRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back                
;----------------------------------------------------------------------
        MOVB      @_ScibRegs+3,#39,UNC  ; [CPU_] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 541,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | ScibRegs.SCIFFTX.bit.SCIRST = 0;     //clear txfifo                    
;----------------------------------------------------------------------
        AND       @_ScibRegs+10,#0x7fff ; [CPU_] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 543,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | ScibRegs.SCIFFTX.all=0xC028;  //once 8bytes for tx int, TXFFINT enable 
;----------------------------------------------------------------------
        MOV       @_ScibRegs+10,#49192  ; [CPU_] |543| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 544,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 544 | ScibRegs.SCIFFRX.all=0x002a;  //1ms 10bytes, receive 10 bytes then rx i
;     | nt;                                                                    
;----------------------------------------------------------------------
        MOVB      @_ScibRegs+11,#42,UNC ; [CPU_] |544| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 545,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 545 | ScibRegs.SCIFFCT.all=0x0000;                                           
; 548 | //ScibRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset       
;----------------------------------------------------------------------
        MOV       @_ScibRegs+12,#0      ; [CPU_] |545| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 549,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 549 | ScibRegs.SCICTL1.bit.SWRESET = 1;    //enable scib                     
;----------------------------------------------------------------------
        OR        @_ScibRegs+1,#0x0020  ; [CPU_] |549| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 550,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 550 | ScibRegs.SCIFFTX.bit.TXFIFOXRESET=1;                                   
;----------------------------------------------------------------------
        OR        @_ScibRegs+10,#0x2000 ; [CPU_] |550| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 551,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 551 | ScibRegs.SCIFFRX.bit.RXFIFORESET=1;                                    
;----------------------------------------------------------------------
        OR        @_ScibRegs+11,#0x2000 ; [CPU_] |551| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 554,column 1,is_stmt,isa 0
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$191, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$191, DW_AT_TI_end_line(0x22a)
	.dwattr $C$DW$191, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$191

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_scibTxFifoIsr

$C$DW$193	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$193, DW_AT_name("scibTxFifoIsr")
	.dwattr $C$DW$193, DW_AT_low_pc(_scibTxFifoIsr)
	.dwattr $C$DW$193, DW_AT_high_pc(0x00)
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_scibTxFifoIsr")
	.dwattr $C$DW$193, DW_AT_external
	.dwattr $C$DW$193, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$193, DW_AT_TI_begin_line(0x22d)
	.dwattr $C$DW$193, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$193, DW_AT_TI_interrupt
	.dwattr $C$DW$193, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 558,column 1,is_stmt,address _scibTxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _scibTxFifoIsr
;----------------------------------------------------------------------
; 557 | interrupt void scibTxFifoIsr(void)//                                   
; 559 | Uint16 i;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scibTxFifoIsr                FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto, 24 SOE     *
;***************************************************************

_scibTxFifoIsr:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -28
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("i")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 561,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 561 | OSIntEnter();                                                          
;----------------------------------------------------------------------
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$195, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |561| 
        ; call occurs [#_OSIntEnter] ; [] |561| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 562,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 562 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX               
; 563 | //--------send str-------------                                        
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |562| 
$C$DW$196	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$196, DW_AT_low_pc(0x00)
	.dwattr $C$DW$196, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$196, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |562| 
        ; call occurs [#_BSP_IntEn] ; [] |562| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 564,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 564 | if(ScibSendPtr != ScibWritePtr )                                       
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOV       AL,@_ScibWritePtr     ; [CPU_] |564| 
        CMP       AL,@_ScibSendPtr      ; [CPU_] |564| 
        B         $C$L28,EQ             ; [CPU_] |564| 
        ; branchcc occurs ; [] |564| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 566,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 566 | for (i = 16 - ScibRegs.SCIFFTX.bit.TXFFST; (i > 0) && (ScibSendPtr != S
;     | cibWritePtr); i --)                                                    
; 567 |         {//                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        MOVB      AH,#16                ; [CPU_] |566| 
        AND       AL,@_ScibRegs+10,#0x1f00 ; [CPU_] |566| 
        LSR       AL,8                  ; [CPU_] |566| 
        SUB       AH,AL                 ; [CPU_] |566| 
        MOV       *-SP[1],AH            ; [CPU_] |566| 
        MOVL      XAR4,#_ScibTxBuf      ; [CPU_U] |568| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L27,UNC            ; [CPU_] |566| 
        ; branch occurs ; [] |566| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 568,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | ScibRegs.SCITXBUF =ScibTxBuf[ScibSendPtr++];                           
;----------------------------------------------------------------------
        MOVZ      AR6,@_ScibSendPtr     ; [CPU_] |568| 
        MOVL      ACC,XAR4              ; [CPU_] |568| 
        ADD       ACC,AR6               ; [CPU_] |568| 
        MOVL      XAR7,ACC              ; [CPU_] |568| 
        INC       @_ScibSendPtr         ; [CPU_] |568| 
        MOVW      DP,#_ScibRegs+9       ; [CPU_U] 
        MOV       AL,*XAR7              ; [CPU_] |568| 
        MOV       @_ScibRegs+9,AL       ; [CPU_] |568| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 569,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | if(ScibSendPtr >= SCIBTXBUFSIZE) ScibSendPtr = 0;                      
;----------------------------------------------------------------------
        MOVW      DP,#_ScibSendPtr      ; [CPU_U] 
        CMP       @_ScibSendPtr,#448    ; [CPU_] |569| 
        B         $C$L26,LT             ; [CPU_] |569| 
        ; branchcc occurs ; [] |569| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 569,column 37,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | //-------continue send str deal------------                            
;----------------------------------------------------------------------
        MOV       @_ScibSendPtr,#0      ; [CPU_] |569| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 566,column 91,is_stmt,isa 0
        DEC       *-SP[1]               ; [CPU_] |566| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 566,column 49,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |566| 
        B         $C$L28,EQ             ; [CPU_] |566| 
        ; branchcc occurs ; [] |566| 
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOV       AL,@_ScibWritePtr     ; [CPU_] |566| 
        CMP       AL,@_ScibSendPtr      ; [CPU_] |566| 
        B         $C$L25,NEQ            ; [CPU_] |566| 
        ; branchcc occurs ; [] |566| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | ScibRegs.SCIFFTX.bit.TXFFINTCLR=1;      // Clear SCI Interrupt flag    
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        OR        @_ScibRegs+10,#0x0040 ; [CPU_] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 575,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | if(ScibSendPtr == ScibWritePtr )        //close interrupt              
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOV       AL,@_ScibWritePtr     ; [CPU_] |575| 
        CMP       AL,@_ScibSendPtr      ; [CPU_] |575| 
        B         $C$L29,NEQ            ; [CPU_] |575| 
        ; branchcc occurs ; [] |575| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 577,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | ScibRegs.SCIFFTX.bit.TXFFIENA = 0;     //disable                       
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        AND       @_ScibRegs+10,#0xffdf ; [CPU_] |577| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 580,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9; // 0x100;       // Issue PIE ac
;     | k                                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 581,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 581 | OSIntExit();                                                           
;----------------------------------------------------------------------
$C$DW$197	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$197, DW_AT_low_pc(0x00)
	.dwattr $C$DW$197, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$197, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |581| 
        ; call occurs [#_OSIntExit] ; [] |581| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 582,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -26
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
$C$DW$198	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$198, DW_AT_low_pc(0x00)
	.dwattr $C$DW$198, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$193, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$193, DW_AT_TI_end_line(0x246)
	.dwattr $C$DW$193, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$193

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_scibRxFifoIsr

$C$DW$199	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$199, DW_AT_name("scibRxFifoIsr")
	.dwattr $C$DW$199, DW_AT_low_pc(_scibRxFifoIsr)
	.dwattr $C$DW$199, DW_AT_high_pc(0x00)
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_scibRxFifoIsr")
	.dwattr $C$DW$199, DW_AT_external
	.dwattr $C$DW$199, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$199, DW_AT_TI_begin_line(0x249)
	.dwattr $C$DW$199, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$199, DW_AT_TI_interrupt
	.dwattr $C$DW$199, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 586,column 1,is_stmt,address _scibRxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _scibRxFifoIsr
;----------------------------------------------------------------------
; 585 | interrupt void scibRxFifoIsr(void)                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scibRxFifoIsr                FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_scibRxFifoIsr:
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
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 587,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | OSIntEnter();                                                          
;----------------------------------------------------------------------
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |587| 
        ; call occurs [#_OSIntEnter] ; [] |587| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 588,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 588 | BSP_IntEn(BSP_INT_ID_INT9);  // IER9 , SCIA,SCIB---TX,RX               
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |588| 
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |588| 
        ; call occurs [#_BSP_IntEn] ; [] |588| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | ReadScibTimer = 2; // 10ms È¡Î²Êý                                      
;----------------------------------------------------------------------
        MOVW      DP,#_ReadScibTimer    ; [CPU_U] 
        MOVB      @_ReadScibTimer,#2,UNC ; [CPU_] |589| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 590,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 590 | ReadFlush_scib();   //È¡Êý                                             
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_ReadFlush_scib")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_ReadFlush_scib      ; [CPU_] |590| 
        ; call occurs [#_ReadFlush_scib] ; [] |590| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 592,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 592 | if(ScibRegs.SCIRXST.bit.RXERROR)        //if error clear error         
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+5       ; [CPU_U] 
        TBIT      @_ScibRegs+5,#7       ; [CPU_] |592| 
        B         $C$L30,NTC            ; [CPU_] |592| 
        ; branchcc occurs ; [] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 594,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 594 | ScibReset(0);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |594| 
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_name("_ScibReset")
	.dwattr $C$DW$203, DW_AT_TI_call

        LCR       #_ScibReset           ; [CPU_] |594| 
        ; call occurs [#_ScibReset] ; [] |594| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 595,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 595 | ScibReset(1);                                                          
; 599 | //SCIBRXOUT:                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |595| 
$C$DW$204	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$204, DW_AT_low_pc(0x00)
	.dwattr $C$DW$204, DW_AT_name("_ScibReset")
	.dwattr $C$DW$204, DW_AT_TI_call

        LCR       #_ScibReset           ; [CPU_] |595| 
        ; call occurs [#_ScibReset] ; [] |595| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 600,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 600 | ScibRegs.SCIFFRX.bit.RXFFOVRCLR = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+11      ; [CPU_U] 
        OR        @_ScibRegs+11,#0x4000 ; [CPU_] |600| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 601,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 601 | ScibRegs.SCIFFRX.bit.RXFFINTCLR = 1;                                   
;----------------------------------------------------------------------
        OR        @_ScibRegs+11,#0x0040 ; [CPU_] |601| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 603,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 603 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP9; //0x100;                       
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#256  ; [CPU_] |603| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 604,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | OSIntExit();                                                           
;----------------------------------------------------------------------
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |604| 
        ; call occurs [#_OSIntExit] ; [] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 605,column 1,is_stmt,isa 0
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
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$199, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$199, DW_AT_TI_end_line(0x25d)
	.dwattr $C$DW$199, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$199

	.sect	".text"
	.clink
	.global	_scic_fifo_init

$C$DW$207	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$207, DW_AT_name("scic_fifo_init")
	.dwattr $C$DW$207, DW_AT_low_pc(_scic_fifo_init)
	.dwattr $C$DW$207, DW_AT_high_pc(0x00)
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_scic_fifo_init")
	.dwattr $C$DW$207, DW_AT_external
	.dwattr $C$DW$207, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$207, DW_AT_TI_begin_line(0x261)
	.dwattr $C$DW$207, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$207, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 610,column 1,is_stmt,address _scic_fifo_init,isa 0

	.dwfde $C$DW$CIE, _scic_fifo_init
;----------------------------------------------------------------------
; 609 | void scic_fifo_init()                                                  
; 611 | //F32 SCIC_PRD = FtoINT(((F32)LSPCLK_FREQ/((F32)SCIC_FREQ*8))-1);      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scic_fifo_init               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_scic_fifo_init:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 612,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 612 | ScicRegs.SCICCR.all =0x0007;    // 1 stop bit,  No loopback            
; 613 |                                 // No parity,8 char bits,              
; 614 |                                 // async mode, idle-line protocol      
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs         ; [CPU_U] 
        MOVB      @_ScicRegs,#7,UNC     ; [CPU_] |612| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 615,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 615 | ScicRegs.SCICCR.bit.STOPBITS = 1; // 2 stop bit;                       
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0080    ; [CPU_] |615| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 616,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | ScicRegs.SCICCR.bit.PARITY = 1;              //even parity Å¼Ð£Ñé      
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0040    ; [CPU_] |616| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 617,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 617 | ScicRegs.SCICCR.bit.PARITYENA = 1;                                     
;----------------------------------------------------------------------
        OR        @_ScicRegs,#0x0020    ; [CPU_] |617| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 619,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 619 | ScicRegs.SCICTL1.all =0x0003;   // enable TX, RX, internal SCICLK,     
; 620 |                                 // Disable RX ERR interrupt, SLEEP, TXW
;     | AKE                                                                    
;----------------------------------------------------------------------
        MOVB      @_ScicRegs+1,#3,UNC   ; [CPU_] |619| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 621,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 621 | ScicRegs.SCICTL1.bit.RXERRINTENA = 1;        //Enable Rx ERR interrupt;
;----------------------------------------------------------------------
        OR        @_ScicRegs+1,#0x0040  ; [CPU_] |621| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 623,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 623 | ScicRegs.SCICTL2.bit.TXINTENA =0;                                      
;----------------------------------------------------------------------
        AND       @_ScicRegs+4,#0xfffe  ; [CPU_] |623| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 624,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | ScicRegs.SCICTL2.bit.RXBKINTENA =1;                                    
;----------------------------------------------------------------------
        OR        @_ScicRegs+4,#0x0002  ; [CPU_] |624| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 625,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 625 | ScicRegs.SCIHBAUD    =0x0000;                                          
;----------------------------------------------------------------------
        MOV       @_ScicRegs+2,#0       ; [CPU_] |625| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 626,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | ScicRegs.SCILBAUD    =SCIC_PRD;                                        
; 627 | //ScicRegs.SCICCR.bit.LOOPBKENA =1; // Enable loop back                
;----------------------------------------------------------------------
        MOVB      @_ScicRegs+3,#39,UNC  ; [CPU_] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 628,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | ScicRegs.SCIFFTX.bit.SCIRST = 0;     //clear txfifo                    
;----------------------------------------------------------------------
        AND       @_ScicRegs+10,#0x7fff ; [CPU_] |628| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 629,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | ScicRegs.SCIFFTX.all=0xC028;  //TXFFINT enable                         
;----------------------------------------------------------------------
        MOV       @_ScicRegs+10,#49192  ; [CPU_] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 630,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | ScicRegs.SCIFFTX.bit.TXFFIENA = 0;   // ÏÈ½û Ö¹ TXFFINT                
;----------------------------------------------------------------------
        AND       @_ScicRegs+10,#0xffdf ; [CPU_] |630| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 631,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | ScicRegs.SCIFFRX.all=0x002a;  //1ms 4 ×Ö·û, 0x002a = receive 10 bytes  
;----------------------------------------------------------------------
        MOVB      @_ScicRegs+11,#42,UNC ; [CPU_] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 632,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | ScicRegs.SCIFFCT.all=0x0000;                                           
; 635 | //ScicRegs.SCICTL1.all =0x0023;     // Relinquish SCI from Reset       
;----------------------------------------------------------------------
        MOV       @_ScicRegs+12,#0      ; [CPU_] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 636,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | ScicRegs.SCICTL1.bit.SWRESET = 1;    //enable scib                     
;----------------------------------------------------------------------
        OR        @_ScicRegs+1,#0x0020  ; [CPU_] |636| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 637,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | ScicRegs.SCIFFTX.bit.TXFIFOXRESET=1;                                   
;----------------------------------------------------------------------
        OR        @_ScicRegs+10,#0x2000 ; [CPU_] |637| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 638,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 638 | ScicRegs.SCIFFRX.bit.RXFIFORESET=1;                                    
;----------------------------------------------------------------------
        OR        @_ScicRegs+11,#0x2000 ; [CPU_] |638| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 639,column 1,is_stmt,isa 0
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$207, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$207, DW_AT_TI_end_line(0x27f)
	.dwattr $C$DW$207, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$207

	.sect	"RamFuncs:retain"
	.retain
	.retainrefs
	.global	_scicTxFifoIsr

$C$DW$209	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$209, DW_AT_name("scicTxFifoIsr")
	.dwattr $C$DW$209, DW_AT_low_pc(_scicTxFifoIsr)
	.dwattr $C$DW$209, DW_AT_high_pc(0x00)
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_scicTxFifoIsr")
	.dwattr $C$DW$209, DW_AT_external
	.dwattr $C$DW$209, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$209, DW_AT_TI_begin_line(0x284)
	.dwattr $C$DW$209, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$209, DW_AT_TI_interrupt
	.dwattr $C$DW$209, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 645,column 1,is_stmt,address _scicTxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _scicTxFifoIsr
;----------------------------------------------------------------------
; 644 | interrupt void scicTxFifoIsr(void)//                                   
; 646 | Uint16 i;                                                              
; 647 |     int len;                                                           
; 649 | //CPU_CRITICAL_ENTER();// ÖÐ¶ÏÒÑ¹Ø, ²»ÐèÒªÔÙ¹Ø                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scicTxFifoIsr                FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto, 24 SOE     *
;***************************************************************

_scicTxFifoIsr:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -28
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
$C$DW$210	.dwtag  DW_TAG_variable
	.dwattr $C$DW$210, DW_AT_name("i")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$210, DW_AT_location[DW_OP_breg20 -1]

$C$DW$211	.dwtag  DW_TAG_variable
	.dwattr $C$DW$211, DW_AT_name("len")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$211, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 650,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 650 | OSIntEnter();                                       /* ÖÐ¶Ï ¶Ì  ¼ÆÊý */
; 651 | //CPU_CRITICAL_EXIT();                                                 
;----------------------------------------------------------------------
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |650| 
        ; call occurs [#_OSIntEnter] ; [] |650| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 652,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 652 | BSP_IntEn(BSP_INT_ID_INT8);  // IER8 ,SCIC---TX,RX                     
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |652| 
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$213, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |652| 
        ; call occurs [#_BSP_IntEn] ; [] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 653,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 653 | len=ScicRegs.SCIFFTX.bit.TXFFST;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+10      ; [CPU_U] 
        AND       AL,@_ScicRegs+10,#0x1f00 ; [CPU_] |653| 
        LSR       AL,8                  ; [CPU_] |653| 
        MOV       *-SP[2],AL            ; [CPU_] |653| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 655,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | if(ScicTxBuf_L != ScicTxReadPtr)                                       
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        MOV       AL,@_ScicTxReadPtr    ; [CPU_] |655| 
        CMP       AL,@_ScicTxBuf_L      ; [CPU_] |655| 
        B         $C$L34,EQ             ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 657,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 657 | for (i = 15 - len; (i > 0) && (ScicTxBuf_L != ScicTxReadPtr); i --)    
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |657| 
        SUB       AL,*-SP[2]            ; [CPU_] |657| 
        MOV       *-SP[1],AL            ; [CPU_] |657| 
        MOVL      XAR4,#_ScicTxBuf      ; [CPU_U] |659| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L33,UNC            ; [CPU_] |657| 
        ; branch occurs ; [] |657| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 659,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | ScicRegs.SCITXBUF =ScicTxBuf[ScicTxReadPtr ++];                        
;----------------------------------------------------------------------
        MOVZ      AR6,@_ScicTxReadPtr   ; [CPU_] |659| 
        MOVL      ACC,XAR4              ; [CPU_] |659| 
        ADD       ACC,AR6               ; [CPU_] |659| 
        MOVL      XAR7,ACC              ; [CPU_] |659| 
        INC       @_ScicTxReadPtr       ; [CPU_] |659| 
        MOVW      DP,#_ScicRegs+9       ; [CPU_U] 
        MOV       AL,*XAR7              ; [CPU_] |659| 
        MOV       @_ScicRegs+9,AL       ; [CPU_] |659| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 660,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 660 | if(ScicTxReadPtr >=SCICTXBUFSIZE) ScicTxReadPtr = 0;                   
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        CMP       @_ScicTxReadPtr,#300  ; [CPU_] |660| 
        B         $C$L32,LT             ; [CPU_] |660| 
        ; branchcc occurs ; [] |660| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 660,column 38,is_stmt,isa 0
;----------------------------------------------------------------------
; 663 | //-------continue send str deal------------                            
;----------------------------------------------------------------------
        MOV       @_ScicTxReadPtr,#0    ; [CPU_] |660| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 657,column 66,is_stmt,isa 0
        DEC       *-SP[1]               ; [CPU_] |657| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 657,column 23,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |657| 
        B         $C$L34,EQ             ; [CPU_] |657| 
        ; branchcc occurs ; [] |657| 
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        MOV       AL,@_ScicTxReadPtr    ; [CPU_] |657| 
        CMP       AL,@_ScicTxBuf_L      ; [CPU_] |657| 
        B         $C$L31,NEQ            ; [CPU_] |657| 
        ; branchcc occurs ; [] |657| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 665,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | ScicRegs.SCIFFTX.bit.TXFFINTCLR=1;      // Clear SCI Interrupt flag    
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+10      ; [CPU_U] 
        OR        @_ScicRegs+10,#0x0040 ; [CPU_] |665| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 666,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 666 | if(ScicTxBuf_L == ScicTxReadPtr)        //Íê³É                         
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        MOV       AL,@_ScicTxReadPtr    ; [CPU_] |666| 
        CMP       AL,@_ScicTxBuf_L      ; [CPU_] |666| 
        B         $C$L35,NEQ            ; [CPU_] |666| 
        ; branchcc occurs ; [] |666| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 668,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 668 | ScicRegs.SCIFFTX.bit.TXFFIENA = 0;  //½ûÖ¹TXCÖÐ¶Ï                      
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+10      ; [CPU_U] 
        AND       @_ScicRegs+10,#0xffdf ; [CPU_] |668| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 669,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 669 | xMBRTUTransmitFSM();  // µ÷ÓÃ ·¢ËÍÍê³É ºó´¦Àíº¯Êý,  ¸ù¾Ý ×´Ì¬  ÉèÖÃ ·¢Ë
;     | ÍÍê³É±êÖ¾, ÎÞ¶¨Ê±                                                      
;----------------------------------------------------------------------
$C$DW$214	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$214, DW_AT_low_pc(0x00)
	.dwattr $C$DW$214, DW_AT_name("_xMBRTUTransmitFSM")
	.dwattr $C$DW$214, DW_AT_TI_call

        LCR       #_xMBRTUTransmitFSM   ; [CPU_] |669| 
        ; call occurs [#_xMBRTUTransmitFSM] ; [] |669| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 672,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 672 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP8; //bit.ACK8 = 1;  //1;      // I
;     | ssue PIE ACK                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#128,UNC ; [CPU_] |672| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 674,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 674 | OSIntExit();        // ¿ªÆô ÈÎÎñÇÐ»»                                   
;----------------------------------------------------------------------
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |674| 
        ; call occurs [#_OSIntExit] ; [] |674| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 676,column 2,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -26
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
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$209, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$209, DW_AT_TI_end_line(0x2a4)
	.dwattr $C$DW$209, DW_AT_TI_end_column(0x02)
	.dwendentry
	.dwendtag $C$DW$209

	.sect	"RamFuncs:retain"
	.retain
	.retainrefs
	.global	_scicRxFifoIsr

$C$DW$217	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$217, DW_AT_name("scicRxFifoIsr")
	.dwattr $C$DW$217, DW_AT_low_pc(_scicRxFifoIsr)
	.dwattr $C$DW$217, DW_AT_high_pc(0x00)
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_scicRxFifoIsr")
	.dwattr $C$DW$217, DW_AT_external
	.dwattr $C$DW$217, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$217, DW_AT_TI_begin_line(0x2aa)
	.dwattr $C$DW$217, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$217, DW_AT_TI_interrupt
	.dwattr $C$DW$217, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 683,column 1,is_stmt,address _scicRxFifoIsr,isa 0

	.dwfde $C$DW$CIE, _scicRxFifoIsr
;----------------------------------------------------------------------
; 682 | interrupt void scicRxFifoIsr(void)//                                   
; 684 | // ÖÐ¶ÏÒÑ¹Ø, ²»ÐèÒªÔÙ¹Ø                                                
; 685 | //CPU_CRITICAL_ENTER();                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _scicRxFifoIsr                FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_scicRxFifoIsr:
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
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 686,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 686 | OSIntEnter();                                       /* ÖÐ¶Ï ¶Ì  ¼ÆÊý */
; 687 | //CPU_CRITICAL_EXIT();                                                 
;----------------------------------------------------------------------
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |686| 
        ; call occurs [#_OSIntEnter] ; [] |686| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 688,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 688 | BSP_IntEn(BSP_INT_ID_INT8);  // IER8 ,SCIC---TX,RX                     
;----------------------------------------------------------------------
        MOVB      AL,#8                 ; [CPU_] |688| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |688| 
        ; call occurs [#_BSP_IntEn] ; [] |688| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 690,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | ReadFlush_scic();       // ²»ÐèÒª ÉèÖÃ ´¦Àí±êÖ¾, ÔÚ ¶¨Ê±Æ÷ÖÐ Éè ±êÖ¾
;     |  // ÓÐÊý È¡Êý  10ms ·Ö¸ô                                               
;----------------------------------------------------------------------
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_ReadFlush_scic")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_ReadFlush_scic      ; [CPU_] |690| 
        ; call occurs [#_ReadFlush_scic] ; [] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 692,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 692 | ScicRegs.SCIFFRX.bit.RXFFOVRCLR = 1;                                   
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+11      ; [CPU_U] 
        OR        @_ScicRegs+11,#0x4000 ; [CPU_] |692| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 693,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 693 | ScicRegs.SCIFFRX.bit.RXFFINTCLR = 1;                                   
;----------------------------------------------------------------------
        OR        @_ScicRegs+11,#0x0040 ; [CPU_] |693| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 695,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 695 | if(ScicRegs.SCIRXST.bit.RXERROR)  //if scic error ,do clear scic       
;----------------------------------------------------------------------
        TBIT      @_ScicRegs+5,#7       ; [CPU_] |695| 
        B         $C$L36,NTC            ; [CPU_] |695| 
        ; branchcc occurs ; [] |695| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 697,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 697 | ScicReset(0);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |697| 
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_ScicReset")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_ScicReset           ; [CPU_] |697| 
        ; call occurs [#_ScicReset] ; [] |697| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 698,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 698 | ScicReset(1);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |698| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_ScicReset")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_ScicReset           ; [CPU_] |698| 
        ; call occurs [#_ScicReset] ; [] |698| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 701,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 701 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP8; // bit.ACK9 = 1;               
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#128,UNC ; [CPU_] |701| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 703,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 703 | OSIntExit();    // ¿ªÆô ÈÎÎñÇÐ»»                                       
;----------------------------------------------------------------------
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |703| 
        ; call occurs [#_OSIntExit] ; [] |703| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 705,column 1,is_stmt,isa 0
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
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$217, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$217, DW_AT_TI_end_line(0x2c1)
	.dwattr $C$DW$217, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$217

	.sect	".text"
	.clink
	.global	_ScicReset

$C$DW$225	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$225, DW_AT_name("ScicReset")
	.dwattr $C$DW$225, DW_AT_low_pc(_ScicReset)
	.dwattr $C$DW$225, DW_AT_high_pc(0x00)
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_ScicReset")
	.dwattr $C$DW$225, DW_AT_external
	.dwattr $C$DW$225, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$225, DW_AT_TI_begin_line(0x2c6)
	.dwattr $C$DW$225, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$225, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 711,column 1,is_stmt,address _ScicReset,isa 0

	.dwfde $C$DW$CIE, _ScicReset
$C$DW$226	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$226, DW_AT_name("x")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$226, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 710 | void ScicReset(int x)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ScicReset                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ScicReset:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$227	.dwtag  DW_TAG_variable
	.dwattr $C$DW$227, DW_AT_name("x")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$227, DW_AT_location[DW_OP_breg20 -1]

        MOV       *-SP[1],AL            ; [CPU_] |711| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 712,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 712 | if(x) ScicRegs.SCICTL1.bit.SWRESET = 1;                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |712| 
        B         $C$L37,EQ             ; [CPU_] |712| 
        ; branchcc occurs ; [] |712| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 712,column 8,is_stmt,isa 0
        MOVW      DP,#_ScicRegs+1       ; [CPU_U] 
        OR        @_ScicRegs+1,#0x0020  ; [CPU_] |712| 
        B         $C$L38,UNC            ; [CPU_] |712| 
        ; branch occurs ; [] |712| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 713,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 713 | else  ScicRegs.SCICTL1.bit.SWRESET = 0;                                
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+1       ; [CPU_U] 
        AND       @_ScicRegs+1,#0xffdf  ; [CPU_] |713| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 714,column 1,is_stmt,isa 0
$C$L38:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$225, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$225, DW_AT_TI_end_line(0x2ca)
	.dwattr $C$DW$225, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$225

	.sect	".text"
	.clink
	.global	_SciaReset

$C$DW$229	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$229, DW_AT_name("SciaReset")
	.dwattr $C$DW$229, DW_AT_low_pc(_SciaReset)
	.dwattr $C$DW$229, DW_AT_high_pc(0x00)
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_SciaReset")
	.dwattr $C$DW$229, DW_AT_external
	.dwattr $C$DW$229, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$229, DW_AT_TI_begin_line(0x2cb)
	.dwattr $C$DW$229, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$229, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 716,column 1,is_stmt,address _SciaReset,isa 0

	.dwfde $C$DW$CIE, _SciaReset
$C$DW$230	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$230, DW_AT_name("x")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$230, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 715 | void SciaReset(int x)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SciaReset                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_SciaReset:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$231	.dwtag  DW_TAG_variable
	.dwattr $C$DW$231, DW_AT_name("x")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$231, DW_AT_location[DW_OP_breg20 -1]

        MOV       *-SP[1],AL            ; [CPU_] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 717,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 717 | if(x) SciaRegs.SCICTL1.bit.SWRESET = 1;                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |717| 
        B         $C$L39,EQ             ; [CPU_] |717| 
        ; branchcc occurs ; [] |717| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 717,column 8,is_stmt,isa 0
        MOVW      DP,#_SciaRegs+1       ; [CPU_U] 
        OR        @_SciaRegs+1,#0x0020  ; [CPU_] |717| 
        B         $C$L40,UNC            ; [CPU_] |717| 
        ; branch occurs ; [] |717| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 718,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 718 | else  SciaRegs.SCICTL1.bit.SWRESET = 0;                                
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+1       ; [CPU_U] 
        AND       @_SciaRegs+1,#0xffdf  ; [CPU_] |718| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 719,column 1,is_stmt,isa 0
$C$L40:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$229, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$229, DW_AT_TI_end_line(0x2cf)
	.dwattr $C$DW$229, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$229

	.sect	".text"
	.clink
	.global	_ScibReset

$C$DW$233	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$233, DW_AT_name("ScibReset")
	.dwattr $C$DW$233, DW_AT_low_pc(_ScibReset)
	.dwattr $C$DW$233, DW_AT_high_pc(0x00)
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_ScibReset")
	.dwattr $C$DW$233, DW_AT_external
	.dwattr $C$DW$233, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$233, DW_AT_TI_begin_line(0x2d0)
	.dwattr $C$DW$233, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$233, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 721,column 1,is_stmt,address _ScibReset,isa 0

	.dwfde $C$DW$CIE, _ScibReset
$C$DW$234	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$234, DW_AT_name("x")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$234, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 720 | void ScibReset(int x)                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ScibReset                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_ScibReset:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$235	.dwtag  DW_TAG_variable
	.dwattr $C$DW$235, DW_AT_name("x")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_x")
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$235, DW_AT_location[DW_OP_breg20 -1]

        MOV       *-SP[1],AL            ; [CPU_] |721| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 722,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 722 | if(x) ScibRegs.SCICTL1.bit.SWRESET = 1;                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |722| 
        B         $C$L41,EQ             ; [CPU_] |722| 
        ; branchcc occurs ; [] |722| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 722,column 8,is_stmt,isa 0
        MOVW      DP,#_ScibRegs+1       ; [CPU_U] 
        OR        @_ScibRegs+1,#0x0020  ; [CPU_] |722| 
        B         $C$L42,UNC            ; [CPU_] |722| 
        ; branch occurs ; [] |722| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 723,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 723 | else  ScibRegs.SCICTL1.bit.SWRESET = 0;                                
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+1       ; [CPU_U] 
        AND       @_ScibRegs+1,#0xffdf  ; [CPU_] |723| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 724,column 1,is_stmt,isa 0
$C$L42:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$233, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$233, DW_AT_TI_end_line(0x2d4)
	.dwattr $C$DW$233, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$233

	.sect	".text"
	.clink
	.global	_ScibSendDataInInterrupt

$C$DW$237	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$237, DW_AT_name("ScibSendDataInInterrupt")
	.dwattr $C$DW$237, DW_AT_low_pc(_ScibSendDataInInterrupt)
	.dwattr $C$DW$237, DW_AT_high_pc(0x00)
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$237, DW_AT_external
	.dwattr $C$DW$237, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$237, DW_AT_TI_begin_line(0x2d9)
	.dwattr $C$DW$237, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$237, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 730,column 1,is_stmt,address _ScibSendDataInInterrupt,isa 0

	.dwfde $C$DW$CIE, _ScibSendDataInInterrupt
$C$DW$238	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$238, DW_AT_name("data")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$238, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 729 | void ScibSendDataInInterrupt(const char *data)  //Only use in interrupt
;     |   Ò»´Î×î¶à ´« 30 ×Ö½Ú                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ScibSendDataInInterrupt      FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  0 SOE     *
;***************************************************************

_ScibSendDataInInterrupt:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$239	.dwtag  DW_TAG_variable
	.dwattr $C$DW$239, DW_AT_name("data")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$239, DW_AT_location[DW_OP_breg20 -2]

$C$DW$240	.dwtag  DW_TAG_variable
	.dwattr $C$DW$240, DW_AT_name("i")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$240, DW_AT_location[DW_OP_breg20 -3]

;----------------------------------------------------------------------
; 731 | int i;                                                                 
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |730| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 732,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 732 | if(*data == 0) return;  //no datas                                     
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |732| 
        B         $C$L45,EQ             ; [CPU_] |732| 
        ; branchcc occurs ; [] |732| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 732,column 17,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 733,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 733 | for(i=0; i< 40; i++)    // Ã¿´Î×î¶à 40 ×Ö·û                            
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 733,column 11,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |733| 
        CMPB      AL,#40                ; [CPU_] |733| 
        B         $C$L44,GEQ            ; [CPU_] |733| 
        ; branchcc occurs ; [] |733| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 735,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 735 | if(*data == 0)  break;                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |735| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |735| 
        B         $C$L44,EQ             ; [CPU_] |735| 
        ; branchcc occurs ; [] |735| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 735,column 18,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 736,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 736 | InsertCharToScibTxBuf(*data);   // ËÍÈë·¢ËÍÇø                          
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |736| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_InsertCharToScibTxBuf ; [CPU_] |736| 
        ; call occurs [#_InsertCharToScibTxBuf] ; [] |736| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 737,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 737 | data++;                                                                
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |737| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |737| 
        MOVL      *-SP[2],ACC           ; [CPU_] |737| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 733,column 18,is_stmt,isa 0
        INC       *-SP[3]               ; [CPU_] |733| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 733,column 11,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |733| 
        CMPB      AL,#40                ; [CPU_] |733| 
        B         $C$L43,LT             ; [CPU_] |733| 
        ; branchcc occurs ; [] |733| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 739,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 739 | if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0)                                 
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        TBIT      @_ScibRegs+10,#5      ; [CPU_] |739| 
        B         $C$L45,TC             ; [CPU_] |739| 
        ; branchcc occurs ; [] |739| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 740,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 740 | ScibRegs.SCIFFTX.bit.TXFFIENA = 1;      // enable // ¿ªÆô·¢ËÍÖÐ¶Ï      
;----------------------------------------------------------------------
        OR        @_ScibRegs+10,#0x0020 ; [CPU_] |740| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 742,column 1,is_stmt,isa 0
$C$L45:    
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$237, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$237, DW_AT_TI_end_line(0x2e6)
	.dwattr $C$DW$237, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$237

	.sect	"RamFuncs"
	.clink
	.global	_ReadFlush_scib

$C$DW$243	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$243, DW_AT_name("ReadFlush_scib")
	.dwattr $C$DW$243, DW_AT_low_pc(_ReadFlush_scib)
	.dwattr $C$DW$243, DW_AT_high_pc(0x00)
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_ReadFlush_scib")
	.dwattr $C$DW$243, DW_AT_external
	.dwattr $C$DW$243, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$243, DW_AT_TI_begin_line(0x2eb)
	.dwattr $C$DW$243, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$243, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 748,column 1,is_stmt,address _ReadFlush_scib,isa 0

	.dwfde $C$DW$CIE, _ReadFlush_scib
;----------------------------------------------------------------------
; 747 | void ReadFlush_scib(void) //  SCIB ¼à¿Ø¿Ú,  use in interrupt           
; 749 | int leng;                                                              
; 750 | char cc;                                                               
; 751 | //int len;                                                             
; 752 | int bSend;                                                             
; 755 | //---------------------------------                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadFlush_scib               FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  0 SOE     *
;***************************************************************

_ReadFlush_scib:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$244	.dwtag  DW_TAG_variable
	.dwattr $C$DW$244, DW_AT_name("leng")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_leng")
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$244, DW_AT_location[DW_OP_breg20 -1]

$C$DW$245	.dwtag  DW_TAG_variable
	.dwattr $C$DW$245, DW_AT_name("cc")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$245, DW_AT_location[DW_OP_breg20 -2]

$C$DW$246	.dwtag  DW_TAG_variable
	.dwattr $C$DW$246, DW_AT_name("bSend")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_bSend")
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$246, DW_AT_location[DW_OP_breg20 -3]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 756,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 756 | if(ScibRegs.SCIRXST.bit.RXERROR)        //if error clear error         
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+5       ; [CPU_U] 
        TBIT      @_ScibRegs+5,#7       ; [CPU_] |756| 
        B         $C$L46,NTC            ; [CPU_] |756| 
        ; branchcc occurs ; [] |756| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 758,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 758 | ScibReset(0);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |758| 
$C$DW$247	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$247, DW_AT_low_pc(0x00)
	.dwattr $C$DW$247, DW_AT_name("_ScibReset")
	.dwattr $C$DW$247, DW_AT_TI_call

        LCR       #_ScibReset           ; [CPU_] |758| 
        ; call occurs [#_ScibReset] ; [] |758| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 759,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 759 | ScibReset(1);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |759| 
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_name("_ScibReset")
	.dwattr $C$DW$248, DW_AT_TI_call

        LCR       #_ScibReset           ; [CPU_] |759| 
        ; call occurs [#_ScibReset] ; [] |759| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 761,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 761 | leng =   ScibRegs.SCIFFRX.bit.RXFFST;                                  
;----------------------------------------------------------------------
        AND       AL,@_ScibRegs+11,#0x1f00 ; [CPU_] |761| 
        LSR       AL,8                  ; [CPU_] |761| 
        MOV       *-SP[1],AL            ; [CPU_] |761| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 762,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 762 | if(0 == leng)   return;                                                
;----------------------------------------------------------------------
        B         $C$L54,EQ             ; [CPU_] |762| 
        ; branchcc occurs ; [] |762| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 762,column 16,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 763,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 763 | if(leng)        bSend = 1;                                             
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |763| 
        B         $C$L47,EQ             ; [CPU_] |763| 
        ; branchcc occurs ; [] |763| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 763,column 11,is_stmt,isa 0
        MOVB      *-SP[3],#1,UNC        ; [CPU_] |763| 
        B         $C$L48,UNC            ; [CPU_] |763| 
        ; branch occurs ; [] |763| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 764,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 764 | else            bSend = 0;                                             
; 765 | // ------È¡ »º ´æ Çø space = leng --------                             
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |764| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 766,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 766 | while(leng)                                                            
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |766| 
        B         $C$L53,EQ             ; [CPU_] |766| 
        ; branchcc occurs ; [] |766| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 768,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 768 | leng--;                                                                
; 769 | //--- »»   ---------------                                             
;----------------------------------------------------------------------
        DEC       *-SP[1]               ; [CPU_] |768| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 770,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 770 | cc = ScibRxBuf[ScibReceivePtr] = ScibRegs.SCIRXBUF.all;                
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+7       ; [CPU_U] 
        MOVL      XAR4,#_ScibRxBuf      ; [CPU_U] |770| 
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR6,@_ScibRegs+7      ; [CPU_] |770| 
        MOVL      ACC,XAR4              ; [CPU_] |770| 
        MOVW      DP,#_ScibReceivePtr   ; [CPU_U] 
        ADD       ACC,@_ScibReceivePtr  ; [CPU_] |770| 
        MOVL      XAR4,ACC              ; [CPU_] |770| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |770| 
        MOV       *-SP[2],AR6           ; [CPU_] |770| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 771,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 771 | InsertCharToScibTxBuf(cc);      // return cc ÌîÈë·¢ËÍÇø, ÈôÂúÔò¸²¸ÇÒÔÇ°
;     | µÄ, ±£Ö¤½»»¥²»Ô½½ç,                                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |771| 
$C$DW$249	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$249, DW_AT_low_pc(0x00)
	.dwattr $C$DW$249, DW_AT_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$249, DW_AT_TI_call

        LCR       #_InsertCharToScibTxBuf ; [CPU_] |771| 
        ; call occurs [#_InsertCharToScibTxBuf] ; [] |771| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 772,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 772 | ScibReceivePtr++; // ½ÓÊÕÖ¸Õë                                          
;----------------------------------------------------------------------
        MOVW      DP,#_ScibReceivePtr   ; [CPU_U] 
        INC       @_ScibReceivePtr      ; [CPU_] |772| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 773,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 773 | if(ScibReceivePtr >=SCIBRXBUFSIZE) ScibReceivePtr--;  //±£Ö¤½»»¥²»Ô½½ç 
;----------------------------------------------------------------------
        MOV       AL,@_ScibReceivePtr   ; [CPU_] |773| 
        CMPB      AL,#64                ; [CPU_] |773| 
        B         $C$L50,LT             ; [CPU_] |773| 
        ; branchcc occurs ; [] |773| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 773,column 38,is_stmt,isa 0
;----------------------------------------------------------------------
; 775 | //-----½»»¥Ê½ÃüÁî´¦Àí--------------                                    
;----------------------------------------------------------------------
        DEC       @_ScibReceivePtr      ; [CPU_] |773| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 776,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 776 | if(cc == 0x0d)  //»Ø³µ                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |776| 
        CMPB      AL,#13                ; [CPU_] |776| 
        B         $C$L51,NEQ            ; [CPU_] |776| 
        ; branchcc occurs ; [] |776| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 778,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 778 | CommandDeal();                                                         
;----------------------------------------------------------------------
$C$DW$250	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$250, DW_AT_low_pc(0x00)
	.dwattr $C$DW$250, DW_AT_name("_CommandDeal")
	.dwattr $C$DW$250, DW_AT_TI_call

        LCR       #_CommandDeal         ; [CPU_] |778| 
        ; call occurs [#_CommandDeal] ; [] |778| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 779,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 779 | InsertCharToScibTxBuf(0x0a);    //change row, return cc ÌîÈë·¢ËÍÇø, ÈôÂ
;     | úÔò¸²¸ÇÒÔÇ°µÄ, ±£Ö¤½»»¥²»Ô½½ç,                                         
;----------------------------------------------------------------------
        MOVB      AL,#10                ; [CPU_] |779| 
$C$DW$251	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$251, DW_AT_low_pc(0x00)
	.dwattr $C$DW$251, DW_AT_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$251, DW_AT_TI_call

        LCR       #_InsertCharToScibTxBuf ; [CPU_] |779| 
        ; call occurs [#_InsertCharToScibTxBuf] ; [] |779| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 780,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 780 | ScibReceivePtr = 0;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ScibReceivePtr   ; [CPU_U] 
        MOV       @_ScibReceivePtr,#0   ; [CPU_] |780| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 781,column 3,is_stmt,isa 0
        B         $C$L52,UNC            ; [CPU_] |781| 
        ; branch occurs ; [] |781| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 782,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 782 | else if(cc == 0x08)     //break ÍË¸ñ                                   
;----------------------------------------------------------------------
        CMPB      AL,#8                 ; [CPU_] |782| 
        B         $C$L52,NEQ            ; [CPU_] |782| 
        ; branchcc occurs ; [] |782| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 784,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 784 | InsertCharToScibTxBuf(' ');     //delete  ÌîÈë·¢ËÍÇø, ÈôÂúÔò¸²¸ÇÒÔÇ°µÄ,
;     |  ±£Ö¤½»»¥²»Ô½½ç,                                                       
;----------------------------------------------------------------------
        MOVB      AL,#32                ; [CPU_] |784| 
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$252, DW_AT_TI_call

        LCR       #_InsertCharToScibTxBuf ; [CPU_] |784| 
        ; call occurs [#_InsertCharToScibTxBuf] ; [] |784| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 785,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 785 | InsertCharToScibTxBuf(cc);      // ÌîÈë·¢ËÍÇø, ÈôÂúÔò¸²¸ÇÒÔÇ°µÄ, ±£Ö¤½»
;     | »¥²»Ô½½ç,                                                              
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |785| 
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_InsertCharToScibTxBuf ; [CPU_] |785| 
        ; call occurs [#_InsertCharToScibTxBuf] ; [] |785| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 786,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 786 | ScibReceivePtr -= 2;                                                   
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |786| 
        MOVW      DP,#_ScibReceivePtr   ; [CPU_U] 
        SUB       @_ScibReceivePtr,AL   ; [CPU_] |786| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 787,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 787 | if(ScibReceivePtr < 0) ScibReceivePtr = 0;                             
;----------------------------------------------------------------------
        MOV       AL,@_ScibReceivePtr   ; [CPU_] |787| 
        B         $C$L52,GEQ            ; [CPU_] |787| 
        ; branchcc occurs ; [] |787| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 787,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 790 | //--------------- ÖÐ¶Ï ¹Ø±Õ Ôò ¿ª ÖÐ¶Ï ·¢ËÍ -------------              
;----------------------------------------------------------------------
        MOV       @_ScibReceivePtr,#0   ; [CPU_] |787| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 766,column 5,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |766| 
        B         $C$L49,NEQ            ; [CPU_] |766| 
        ; branchcc occurs ; [] |766| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 791,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 791 | if(bSend)                                                              
; 792 | {   // ¿ªÆô·¢ËÍÖÐ¶Ï                                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |791| 
        B         $C$L54,EQ             ; [CPU_] |791| 
        ; branchcc occurs ; [] |791| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 793,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 793 | if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0)                                 
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        TBIT      @_ScibRegs+10,#5      ; [CPU_] |793| 
        B         $C$L54,TC             ; [CPU_] |793| 
        ; branchcc occurs ; [] |793| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 794,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 794 | ScibRegs.SCIFFTX.bit.TXFFIENA = 1;      // enable // ¿ªÆô·¢ËÍÖÐ¶Ï      
;----------------------------------------------------------------------
        OR        @_ScibRegs+10,#0x0020 ; [CPU_] |794| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 796,column 1,is_stmt,isa 0
$C$L54:    
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$243, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$243, DW_AT_TI_end_line(0x31c)
	.dwattr $C$DW$243, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$243

	.sect	".text"
	.clink
	.global	_IsRxcBuff

$C$DW$255	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$255, DW_AT_name("IsRxcBuff")
	.dwattr $C$DW$255, DW_AT_low_pc(_IsRxcBuff)
	.dwattr $C$DW$255, DW_AT_high_pc(0x00)
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_IsRxcBuff")
	.dwattr $C$DW$255, DW_AT_external
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$255, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$255, DW_AT_TI_begin_line(0x31d)
	.dwattr $C$DW$255, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$255, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 798,column 1,is_stmt,address _IsRxcBuff,isa 0

	.dwfde $C$DW$CIE, _IsRxcBuff
;----------------------------------------------------------------------
; 797 | int IsRxcBuff() // use in interrupt                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsRxcBuff                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsRxcBuff:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 800,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 800 | if((End1No-Head1No) != 0)                                              
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       AL,@_End1No           ; [CPU_] |800| 
        SUB       AL,@_Head1No          ; [CPU_] |800| 
        B         $C$L55,EQ             ; [CPU_] |800| 
        ; branchcc occurs ; [] |800| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 801,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 801 | return 1;       // ÓÐÊý                                                
; 802 | else                                                                   
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |801| 
        B         $C$L56,UNC            ; [CPU_] |801| 
        ; branch occurs ; [] |801| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 803,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 803 | return 0;       // ÎÞÊý                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |803| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 804,column 1,is_stmt,isa 0
$C$DW$256	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$256, DW_AT_low_pc(0x00)
	.dwattr $C$DW$256, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$255, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$255, DW_AT_TI_end_line(0x324)
	.dwattr $C$DW$255, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$255

	.sect	".text"
	.clink
	.global	_GetRxcLen

$C$DW$257	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$257, DW_AT_name("GetRxcLen")
	.dwattr $C$DW$257, DW_AT_low_pc(_GetRxcLen)
	.dwattr $C$DW$257, DW_AT_high_pc(0x00)
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_GetRxcLen")
	.dwattr $C$DW$257, DW_AT_external
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$257, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$257, DW_AT_TI_begin_line(0x325)
	.dwattr $C$DW$257, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$257, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 806,column 1,is_stmt,address _GetRxcLen,isa 0

	.dwfde $C$DW$CIE, _GetRxcLen
;----------------------------------------------------------------------
; 805 | int GetRxcLen() // È¡ rxc ³¤¶È                                         
; 807 | int len;                                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetRxcLen                    FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetRxcLen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$258	.dwtag  DW_TAG_variable
	.dwattr $C$DW$258, DW_AT_name("len")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_breg20 -1]

$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("cpu_sr")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 808,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 808 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |808| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 809,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 809 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |809| 
        ; call occurs [#_CPU_SR_Save] ; [] |809| 
        MOV       *-SP[2],AL            ; [CPU_] |809| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 810,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 810 | len=End1No-Head1No;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       AL,@_End1No           ; [CPU_] |810| 
        SUB       AL,@_Head1No          ; [CPU_] |810| 
        MOV       *-SP[1],AL            ; [CPU_] |810| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 811,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 811 | if(len<0) len+= SCICRXBUFSIZE;                                         
;----------------------------------------------------------------------
        B         $C$L57,GEQ            ; [CPU_] |811| 
        ; branchcc occurs ; [] |811| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 811,column 12,is_stmt,isa 0
        ADD       *-SP[1],#300          ; [CPU_] |811| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 812,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 812 | len = SCICRXBUFSIZE-len;         // 300                                
;----------------------------------------------------------------------
        MOV       AL,#300               ; [CPU_] |812| 
        SUBR      *-SP[1],AL            ; [CPU_] |812| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 813,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 813 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |813| 
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$261, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |813| 
        ; call occurs [#_CPU_SR_Restore] ; [] |813| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 814,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 814 | return len;                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |814| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 815,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$257, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$257, DW_AT_TI_end_line(0x32f)
	.dwattr $C$DW$257, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$257

	.sect	".text"
	.clink
	.global	_IniScicComMode

$C$DW$263	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$263, DW_AT_name("IniScicComMode")
	.dwattr $C$DW$263, DW_AT_low_pc(_IniScicComMode)
	.dwattr $C$DW$263, DW_AT_high_pc(0x00)
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_IniScicComMode")
	.dwattr $C$DW$263, DW_AT_external
	.dwattr $C$DW$263, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$263, DW_AT_TI_begin_line(0x336)
	.dwattr $C$DW$263, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$263, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 823,column 1,is_stmt,address _IniScicComMode,isa 0

	.dwfde $C$DW$CIE, _IniScicComMode
$C$DW$264	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$264, DW_AT_name("b485Mode")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_b485Mode")
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$264, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 822 | void IniScicComMode(int b485Mode)                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniScicComMode               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_IniScicComMode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$265	.dwtag  DW_TAG_variable
	.dwattr $C$DW$265, DW_AT_name("b485Mode")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_b485Mode")
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$265, DW_AT_location[DW_OP_breg20 -1]

        MOV       *-SP[1],AL            ; [CPU_] |823| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 824,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 824 | if(b485Mode)    SciReceiveDataDeal = xMBRTUReceiveFSM; // 485 ·½Ê½     
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |824| 
        B         $C$L58,EQ             ; [CPU_] |824| 
        ; branchcc occurs ; [] |824| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 824,column 15,is_stmt,isa 0
        MOVL      XAR4,#_xMBRTUReceiveFSM ; [CPU_U] |824| 
        MOVW      DP,#_SciReceiveDataDeal ; [CPU_U] 
        MOVL      @_SciReceiveDataDeal,XAR4 ; [CPU_] |824| 
        B         $C$L59,UNC            ; [CPU_] |824| 
        ; branch occurs ; [] |824| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 825,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 825 | else                    SciReceiveDataDeal = xManualPannelFSM; // 232 ·
;     | ½Ê½                                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_xManualPannelFSM ; [CPU_U] |825| 
        MOVW      DP,#_SciReceiveDataDeal ; [CPU_U] 
        MOVL      @_SciReceiveDataDeal,XAR4 ; [CPU_] |825| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 826,column 1,is_stmt,isa 0
$C$L59:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$263, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$263, DW_AT_TI_end_line(0x33a)
	.dwattr $C$DW$263, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$263

	.sect	"RamFuncs"
	.clink
	.global	_ReadFlush_scic

$C$DW$267	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$267, DW_AT_name("ReadFlush_scic")
	.dwattr $C$DW$267, DW_AT_low_pc(_ReadFlush_scic)
	.dwattr $C$DW$267, DW_AT_high_pc(0x00)
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_ReadFlush_scic")
	.dwattr $C$DW$267, DW_AT_external
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$267, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$267, DW_AT_TI_begin_line(0x33c)
	.dwattr $C$DW$267, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$267, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 829,column 1,is_stmt,address _ReadFlush_scic,isa 0

	.dwfde $C$DW$CIE, _ReadFlush_scic
;----------------------------------------------------------------------
; 828 | int ReadFlush_scic(void)  //in interrupt                               
; 830 | Uint16 i;                                                              
; 831 |     int leng;                                                          
; 832 |     int len;                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadFlush_scic               FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  3 Auto,  0 SOE     *
;***************************************************************

_ReadFlush_scic:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$268	.dwtag  DW_TAG_variable
	.dwattr $C$DW$268, DW_AT_name("i")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$268, DW_AT_location[DW_OP_breg20 -1]

$C$DW$269	.dwtag  DW_TAG_variable
	.dwattr $C$DW$269, DW_AT_name("leng")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_leng")
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$269, DW_AT_location[DW_OP_breg20 -2]

$C$DW$270	.dwtag  DW_TAG_variable
	.dwattr $C$DW$270, DW_AT_name("len")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$270, DW_AT_location[DW_OP_breg20 -3]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 834,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 834 | leng=ScicRegs.SCIFFRX.bit.RXFFST;                                      
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+11      ; [CPU_U] 
        AND       AL,@_ScicRegs+11,#0x1f00 ; [CPU_] |834| 
        LSR       AL,8                  ; [CPU_] |834| 
        MOV       *-SP[2],AL            ; [CPU_] |834| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 835,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 835 | if(0 == leng)   {                                                      
; 836 |         //if(Head1No != End1No)  SciReceiveDataDeal(0); // ÂíÉÏÖ´ÐÐ    
;----------------------------------------------------------------------
        B         $C$L60,NEQ            ; [CPU_] |835| 
        ; branchcc occurs ; [] |835| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 837,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 837 | return 0;                                                              
; 839 | // È¡ »º ´æ  Ê£ Óà ³¤ ¶È                                               
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |837| 
        B         $C$L74,UNC            ; [CPU_] |837| 
        ; branch occurs ; [] |837| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 840,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 840 | len=End1No-Head1No;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOV       AL,@_End1No           ; [CPU_] |840| 
        SUB       AL,@_Head1No          ; [CPU_] |840| 
        MOV       *-SP[3],AL            ; [CPU_] |840| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 841,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 841 | if(len<0) len+= SCICRXBUFSIZE;                                         
;----------------------------------------------------------------------
        B         $C$L61,GEQ            ; [CPU_] |841| 
        ; branchcc occurs ; [] |841| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 841,column 12,is_stmt,isa 0
        ADD       *-SP[3],#300          ; [CPU_] |841| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 842,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 842 | len = SCICRXBUFSIZE-len;         // 300                                
;----------------------------------------------------------------------
        MOV       AL,#300               ; [CPU_] |842| 
        SUBR      *-SP[3],AL            ; [CPU_] |842| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 843,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 843 | if(len>0) len--;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |843| 
        B         $C$L62,LEQ            ; [CPU_] |843| 
        ; branchcc occurs ; [] |843| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 843,column 12,is_stmt,isa 0
        DEC       *-SP[3]               ; [CPU_] |843| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 844,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 844 | if(leng>len)    len = leng - len;       // len Îª·Å²»ÏÂµÄ×Ö·ûÊý        
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |844| 
        CMP       AL,*-SP[2]            ; [CPU_] |844| 
        B         $C$L63,GEQ            ; [CPU_] |844| 
        ; branchcc occurs ; [] |844| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 844,column 18,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |844| 
        SUBR      *-SP[3],AL            ; [CPU_] |844| 
        B         $C$L64,UNC            ; [CPU_] |844| 
        ; branch occurs ; [] |844| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 845,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 845 | else                    len = 0;                                       
; 846 | //                                                                     
; 847 | // È¡ Òª È¡ µÄ ×Ö ·û ²å Èë ¶Ó ÁÐ                                       
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |845| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 848,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 848 | for(i=0;i<(leng-len);i++) // ·Å ÏÂµÄ×Ö·û                               
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |848| 
        SETC      SXM                   ; [CPU_] 
        B         $C$L67,UNC            ; [CPU_] |848| 
        ; branch occurs ; [] |848| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 850,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 850 | ScicRxBuf[End1No]=ScicRegs.SCIRXBUF.all&0x00ff; //                     
;----------------------------------------------------------------------
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |850| 
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOVL      ACC,XAR4              ; [CPU_] |850| 
        ADD       ACC,@_End1No          ; [CPU_] |850| 
        MOVL      XAR4,ACC              ; [CPU_] |850| 
        MOVW      DP,#_ScicRegs+7       ; [CPU_U] 
        MOVB      AL.LSB,@_ScicRegs+7   ; [CPU_] |850| 
        MOV       *+XAR4[0],AL          ; [CPU_] |850| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 851,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 851 | EndAdd1;  //usRcvBufferPos                                             
; 853 | // È¡ ·Å ²» ÏÂ µÄ ×Ö ·û, ¸² ¸Ç ÒÔ Ç° Êý ¾Ý                             
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        INC       @_End1No              ; [CPU_] |851| 
        CMP       @_End1No,#300         ; [CPU_] |851| 
        B         $C$L66,LT             ; [CPU_] |851| 
        ; branchcc occurs ; [] |851| 
        MOV       @_End1No,#0           ; [CPU_] |851| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 848,column 23,is_stmt,isa 0
        INC       *-SP[1]               ; [CPU_] |848| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 848,column 10,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |848| 
        SUB       AL,*-SP[3]            ; [CPU_] |848| 
        CMP       AL,*-SP[1]            ; [CPU_] |848| 
        B         $C$L65,HI             ; [CPU_] |848| 
        ; branchcc occurs ; [] |848| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 854,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 854 | for(i=0; i<len;i++)                                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |854| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 854,column 11,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |854| 
        CMP       AL,*-SP[1]            ; [CPU_] |854| 
        B         $C$L71,LOS            ; [CPU_] |854| 
        ; branchcc occurs ; [] |854| 
        SETC      SXM                   ; [CPU_] 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 856,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 856 | ScicRxBuf[End1No]=ScicRegs.SCIRXBUF.all&0x00ff;                        
;----------------------------------------------------------------------
        MOVL      XAR4,#_ScicRxBuf      ; [CPU_U] |856| 
        MOVW      DP,#_End1No           ; [CPU_U] 
        MOVL      ACC,XAR4              ; [CPU_] |856| 
        ADD       ACC,@_End1No          ; [CPU_] |856| 
        MOVL      XAR4,ACC              ; [CPU_] |856| 
        MOVW      DP,#_ScicRegs+7       ; [CPU_U] 
        MOVB      AL.LSB,@_ScicRegs+7   ; [CPU_] |856| 
        MOV       *+XAR4[0],AL          ; [CPU_] |856| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 857,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 857 | EndAdd1; //usRcvBufferPos                                              
;----------------------------------------------------------------------
        MOVW      DP,#_End1No           ; [CPU_U] 
        INC       @_End1No              ; [CPU_] |857| 
        CMP       @_End1No,#300         ; [CPU_] |857| 
        B         $C$L69,LT             ; [CPU_] |857| 
        ; branchcc occurs ; [] |857| 
        MOV       @_End1No,#0           ; [CPU_] |857| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 858,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 858 | HeadAdd1;                                                              
; 860 | //--------- check if enable ---------                                  
;----------------------------------------------------------------------
        INC       @_Head1No             ; [CPU_] |858| 
        CMP       @_Head1No,#300        ; [CPU_] |858| 
        B         $C$L70,LT             ; [CPU_] |858| 
        ; branchcc occurs ; [] |858| 
        MOV       @_Head1No,#0          ; [CPU_] |858| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 854,column 17,is_stmt,isa 0
        INC       *-SP[1]               ; [CPU_] |854| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 854,column 11,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |854| 
        CMP       AL,*-SP[1]            ; [CPU_] |854| 
        B         $C$L68,HI             ; [CPU_] |854| 
        ; branchcc occurs ; [] |854| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 861,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 861 | if(ScicRegs.SCIRXST.bit.RXERROR)  //if scic error ,do clear scic       
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+5       ; [CPU_U] 
        TBIT      @_ScicRegs+5,#7       ; [CPU_] |861| 
        B         $C$L72,NTC            ; [CPU_] |861| 
        ; branchcc occurs ; [] |861| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 863,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 863 | ScicReset(0);                                                          
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |863| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_ScicReset")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_ScicReset           ; [CPU_] |863| 
        ; call occurs [#_ScicReset] ; [] |863| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 864,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 864 | ScicReset(1);                                                          
; 866 | //-----------ÊÇ·ñ¿ªÆô¼ì²â , Î´¿ªÆô ½ÓÊÕ Ôò Êý¾Ý ¶ªÊ§ ------------------
;     | ------                                                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |864| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_ScicReset")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_ScicReset           ; [CPU_] |864| 
        ; call occurs [#_ScicReset] ; [] |864| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 867,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 867 | if(!bEnableScic)                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_bEnableScic      ; [CPU_U] 
        MOV       AL,@_bEnableScic      ; [CPU_] |867| 
        B         $C$L73,NEQ            ; [CPU_] |867| 
        ; branchcc occurs ; [] |867| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 868,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 868 | {  End1No = 0; Head1No = 0;  }                                         
;----------------------------------------------------------------------
        MOV       @_End1No,#0           ; [CPU_] |868| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 868,column 17,is_stmt,isa 0
;----------------------------------------------------------------------
; 870 | //------------¹¦ÄÜ ÏìÓ¦ ------------------                             
;----------------------------------------------------------------------
        MOV       @_Head1No,#0          ; [CPU_] |868| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 871,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 871 | SciReceiveDataDeal();   // Êý¾Ý´¦Àí ¸ù¾Ý IS485COMMOD ·Ö±ðÑ¡  xMBRTURece
;     | iveFSM »¹ÊÇ xManualPannelFSM                                           
; 872 | //xMBRTUReceiveFSM(); // 485 ÓÃ ¸ù¾Ý ×´Ì¬ ÉèÖÃ 10ms ¶¨Ê±Æ÷, ²¢»Øµ÷ º¯Êý
; 873 | //xManualPannelFSM(); // 232   ÓÃ µ÷ÓÃ ½ÓÊÕ´¦Àí º¯Êý , 6ms ºóÓÉ ¶¨Ê±Æ÷µ
;     | ÷ÓÃ                                                                    
;----------------------------------------------------------------------
        MOVL      XAR7,@_SciReceiveDataDeal ; [CPU_] |871| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_TI_call
	.dwattr $C$DW$273, DW_AT_TI_indirect

        LCR       *XAR7                 ; [CPU_] |871| 
        ; call occurs [XAR7] ; [] |871| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 875,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 875 | return leng;                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |875| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 876,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$267, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$267, DW_AT_TI_end_line(0x36c)
	.dwattr $C$DW$267, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$267

	.sect	".text"
	.clink
	.global	_WritePortSCIA_A

$C$DW$275	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$275, DW_AT_name("WritePortSCIA_A")
	.dwattr $C$DW$275, DW_AT_low_pc(_WritePortSCIA_A)
	.dwattr $C$DW$275, DW_AT_high_pc(0x00)
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_WritePortSCIA_A")
	.dwattr $C$DW$275, DW_AT_external
	.dwattr $C$DW$275, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$275, DW_AT_TI_begin_line(0x370)
	.dwattr $C$DW$275, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$275, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 881,column 1,is_stmt,address _WritePortSCIA_A,isa 0

	.dwfde $C$DW$CIE, _WritePortSCIA_A
$C$DW$276	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$276, DW_AT_name("data")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$276, DW_AT_location[DW_OP_reg12]

$C$DW$277	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$277, DW_AT_name("lenx")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$277, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 880 | void WritePortSCIA_A(char *data,int lenx) // Use in main               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePortSCIA_A              FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_WritePortSCIA_A:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$278	.dwtag  DW_TAG_variable
	.dwattr $C$DW$278, DW_AT_name("data")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$278, DW_AT_location[DW_OP_breg20 -2]

$C$DW$279	.dwtag  DW_TAG_variable
	.dwattr $C$DW$279, DW_AT_name("lenx")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$279, DW_AT_location[DW_OP_breg20 -3]

$C$DW$280	.dwtag  DW_TAG_variable
	.dwattr $C$DW$280, DW_AT_name("len")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$280, DW_AT_location[DW_OP_breg20 -4]

$C$DW$281	.dwtag  DW_TAG_variable
	.dwattr $C$DW$281, DW_AT_name("i")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$281, DW_AT_location[DW_OP_breg20 -5]

$C$DW$282	.dwtag  DW_TAG_variable
	.dwattr $C$DW$282, DW_AT_name("cc")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$282, DW_AT_location[DW_OP_breg20 -6]

;----------------------------------------------------------------------
; 882 | int len;                                                               
; 883 | int i;                                                                 
; 884 | char cc;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |881| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 886,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 886 | if(*data == 0) return;  //no datas                                     
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |886| 
        B         $C$L82,EQ             ; [CPU_] |886| 
        ; branchcc occurs ; [] |886| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 886,column 17,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 888,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 888 | len = SciaWritePtr - SciaSendPtr;                                      
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,@_SciaWritePtr     ; [CPU_] |888| 
        SUB       AL,@_SciaSendPtr      ; [CPU_] |888| 
        MOV       *-SP[4],AL            ; [CPU_] |888| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 889,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 889 | if(len < 0)  len += SCISENDBUFSIZE;                                    
;----------------------------------------------------------------------
        B         $C$L75,GEQ            ; [CPU_] |889| 
        ; branchcc occurs ; [] |889| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 889,column 15,is_stmt,isa 0
        ADD       *-SP[4],#400          ; [CPU_] |889| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 890,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 890 | len = SCISENDBUFSIZE - len;                                            
;----------------------------------------------------------------------
        MOV       AL,#400               ; [CPU_] |890| 
        SUBR      *-SP[4],AL            ; [CPU_] |890| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 891,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 891 | len--;                                                                 
;----------------------------------------------------------------------
        DEC       *-SP[4]               ; [CPU_] |891| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 893,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 893 | if(len > lenx) len = lenx;                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |893| 
        CMP       AL,*-SP[4]            ; [CPU_] |893| 
        B         $C$L76,GEQ            ; [CPU_] |893| 
        ; branchcc occurs ; [] |893| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 893,column 17,is_stmt,isa 0
        MOV       *-SP[4],AL            ; [CPU_] |893| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 895,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 895 | if(SCIABeCanDMA2(len))// DMA                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |895| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("_SCIABeCanDMA2")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #_SCIABeCanDMA2       ; [CPU_] |895| 
        ; call occurs [#_SCIABeCanDMA2] ; [] |895| 
        CMPB      AL,#0                 ; [CPU_] |895| 
        B         $C$L77,EQ             ; [CPU_] |895| 
        ; branchcc occurs ; [] |895| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 896,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 896 | { memcpy(&SciaTxBuf[SciaWritePtr],data,len);  SciaWritePtr += len; } //
;     |  FillDataToBuff(data,&SciaTxBuf[SciaWritePtr],len);                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_SciaTxBuf      ; [CPU_U] |896| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |896| 
        MOVL      XAR5,*-SP[2]          ; [CPU_] |896| 
        ADD       ACC,@_SciaWritePtr    ; [CPU_] |896| 
        MOVL      XAR4,ACC              ; [CPU_] |896| 
        MOV       ACC,*-SP[4]           ; [CPU_] |896| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("_memcpy")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |896| 
        ; call occurs [#_memcpy] ; [] |896| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 896,column 48,is_stmt,isa 0
;----------------------------------------------------------------------
; 897 | else // ²½Ëã                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,*-SP[4]            ; [CPU_] |896| 
        ADD       @_SciaWritePtr,AL     ; [CPU_] |896| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 896,column 69,is_stmt,isa 0
        B         $C$L80,UNC            ; [CPU_] |896| 
        ; branch occurs ; [] |896| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 899,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 899 | for(i=0; i<len; i++)  // Ð¡ ÓÚ lenx Ôò ÏÂ ´Î ·¢ ËÍ                     
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |899| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 899,column 12,is_stmt,isa 0
        MOV       AL,*-SP[4]            ; [CPU_] |899| 
        CMP       AL,*-SP[5]            ; [CPU_] |899| 
        B         $C$L80,LEQ            ; [CPU_] |899| 
        ; branchcc occurs ; [] |899| 
        SETC      SXM                   ; [CPU_] 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 901,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 901 | cc = *data;                                                            
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[2]          ; [CPU_] |901| 
        MOV       AL,*XAR7              ; [CPU_] |901| 
        MOV       *-SP[6],AL            ; [CPU_] |901| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 902,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 902 | SciaTxBuf[SciaWritePtr++] = cc; //transfer                             
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOVZ      AR7,@_SciaWritePtr    ; [CPU_] |902| 
        MOVL      XAR4,#_SciaTxBuf      ; [CPU_U] |902| 
        MOVB      AL,#1                 ; [CPU_] |902| 
        ADD       AL,AR7                ; [CPU_] |902| 
        MOV       @_SciaWritePtr,AL     ; [CPU_] |902| 
        MOVL      ACC,XAR4              ; [CPU_] |902| 
        ADD       ACC,AR7               ; [CPU_] |902| 
        MOVL      XAR4,ACC              ; [CPU_] |902| 
        MOV       PL,*-SP[6]            ; [CPU_] |902| 
        MOV       *+XAR4[0],P           ; [CPU_] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 903,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 903 | if(SciaWritePtr >= SCISENDBUFSIZE) SciaWritePtr = 0;                   
;----------------------------------------------------------------------
        CMP       @_SciaWritePtr,#400   ; [CPU_] |903| 
        B         $C$L79,LT             ; [CPU_] |903| 
        ; branchcc occurs ; [] |903| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 903,column 39,is_stmt,isa 0
        MOV       @_SciaWritePtr,#0     ; [CPU_] |903| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 904,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 904 | data++;                                                                
; 907 | //---- ¸²¸Ç , Ã»±Ø Òª -----                                            
; 908 | //lenx -= len;                                                         
; 909 | //for(i=0;i<lenx;i++) //                                               
; 910 | //{                                                                    
; 911 | //      cc = *data;                                                    
; 912 | //      SciaTxBuf[SciaWritePtr++] = cc; //transfer                     
; 913 | //      if(SciaWritePtr >= SCISENDBUFSIZE) SciaWritePtr = 0;           
; 914 | //      SciaSendPtr++;                                                 
; 915 | //      if(SciaSendPtr >= SCISENDBUFSIZE) SciaSendPtr = 0;             
; 916 | //      data++;                                                        
; 917 | //}                                                                    
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |904| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |904| 
        MOVL      *-SP[2],ACC           ; [CPU_] |904| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 899,column 19,is_stmt,isa 0
        INC       *-SP[5]               ; [CPU_] |899| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 899,column 12,is_stmt,isa 0
        MOV       AL,*-SP[4]            ; [CPU_] |899| 
        CMP       AL,*-SP[5]            ; [CPU_] |899| 
        B         $C$L78,GT             ; [CPU_] |899| 
        ; branchcc occurs ; [] |899| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 918,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 918 | if(SciaRegs.SCIFFTX.bit.TXFFIENA == 0) SciaRegs.SCIFFTX.bit.TXFFIENA =
;     | 1;       // enable                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+10      ; [CPU_U] 
        TBIT      @_SciaRegs+10,#5      ; [CPU_] |918| 
        B         $C$L81,TC             ; [CPU_] |918| 
        ; branchcc occurs ; [] |918| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 918,column 41,is_stmt,isa 0
        OR        @_SciaRegs+10,#0x0020 ; [CPU_] |918| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 919,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 919 | if(PieCtrlRegs.PIEIER9.bit.INTx2 ==0) PieCtrlRegs.PIEIER9.bit.INTx2 = 1
;     | ;     // PIE Group 9, INT2                                             
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+18   ; [CPU_U] 
        TBIT      @_PieCtrlRegs+18,#1   ; [CPU_] |919| 
        B         $C$L82,TC             ; [CPU_] |919| 
        ; branchcc occurs ; [] |919| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 919,column 43,is_stmt,isa 0
        OR        @_PieCtrlRegs+18,#0x0002 ; [CPU_] |919| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 920,column 1,is_stmt,isa 0
$C$L82:    
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$275, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$275, DW_AT_TI_end_line(0x398)
	.dwattr $C$DW$275, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$275

	.sect	".text"
	.clink
	.global	_WritePortSCIA

$C$DW$286	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$286, DW_AT_name("WritePortSCIA")
	.dwattr $C$DW$286, DW_AT_low_pc(_WritePortSCIA)
	.dwattr $C$DW$286, DW_AT_high_pc(0x00)
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_WritePortSCIA")
	.dwattr $C$DW$286, DW_AT_external
	.dwattr $C$DW$286, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$286, DW_AT_TI_begin_line(0x3a1)
	.dwattr $C$DW$286, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$286, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 930,column 1,is_stmt,address _WritePortSCIA,isa 0

	.dwfde $C$DW$CIE, _WritePortSCIA
$C$DW$287	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$287, DW_AT_name("data")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$287, DW_AT_location[DW_OP_reg12]

$C$DW$288	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$288, DW_AT_name("lenx")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$288, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 929 | void WritePortSCIA(char *data,int lenx) // Use in main                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePortSCIA                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  6 Auto,  0 SOE     *
;***************************************************************

_WritePortSCIA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$289	.dwtag  DW_TAG_variable
	.dwattr $C$DW$289, DW_AT_name("data")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$289, DW_AT_location[DW_OP_breg20 -2]

$C$DW$290	.dwtag  DW_TAG_variable
	.dwattr $C$DW$290, DW_AT_name("lenx")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$290, DW_AT_location[DW_OP_breg20 -3]

$C$DW$291	.dwtag  DW_TAG_variable
	.dwattr $C$DW$291, DW_AT_name("len")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$291, DW_AT_location[DW_OP_breg20 -4]

$C$DW$292	.dwtag  DW_TAG_variable
	.dwattr $C$DW$292, DW_AT_name("cpu_sr")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$292, DW_AT_location[DW_OP_breg20 -5]

$C$DW$293	.dwtag  DW_TAG_variable
	.dwattr $C$DW$293, DW_AT_name("finish")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_finish")
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$293, DW_AT_location[DW_OP_breg20 -6]

;----------------------------------------------------------------------
; 931 | int len;                                                               
; 932 | //int i;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |930| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |930| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 933,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 933 | CPU_SR_ALLOC();                                                        
; 934 | int finish;                                                            
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |933| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 937,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 937 | if(*data == 0) return;  //no datas                                     
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |937| 
        B         $C$L89,EQ             ; [CPU_] |937| 
        ; branchcc occurs ; [] |937| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 937,column 17,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 938,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 938 | if(lenx > SCISENDBUFSIZE)       return; // Ò»Ö¡ Ì«´ó, ·¢²»³ö           
;----------------------------------------------------------------------
        CMP       *-SP[3],#400          ; [CPU_] |938| 
        B         $C$L89,GT             ; [CPU_] |938| 
        ; branchcc occurs ; [] |938| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 938,column 28,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 940,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 940 | finish = 0;                                                            
; 941 | do                                                                     
;----------------------------------------------------------------------
        MOV       *-SP[6],#0            ; [CPU_] |940| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 943,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 943 | DisableInterrupt;       //disable interrupt                            
;----------------------------------------------------------------------
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |943| 
        ; call occurs [#_CPU_SR_Save] ; [] |943| 
        MOV       *-SP[5],AL            ; [CPU_] |943| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 944,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 944 | len = SciaWritePtr - SciaSendPtr;                                      
;----------------------------------------------------------------------
        MOVW      DP,#_SciaWritePtr     ; [CPU_U] 
        MOV       AL,@_SciaWritePtr     ; [CPU_] |944| 
        SUB       AL,@_SciaSendPtr      ; [CPU_] |944| 
        MOV       *-SP[4],AL            ; [CPU_] |944| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 945,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 945 | if(len < 0)  len += SCISENDBUFSIZE;                                    
;----------------------------------------------------------------------
        B         $C$L84,GEQ            ; [CPU_] |945| 
        ; branchcc occurs ; [] |945| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 945,column 16,is_stmt,isa 0
        ADD       *-SP[4],#400          ; [CPU_] |945| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 946,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 946 | len = SCISENDBUFSIZE - len;                                            
;----------------------------------------------------------------------
        MOV       AL,#400               ; [CPU_] |946| 
        SUBR      *-SP[4],AL            ; [CPU_] |946| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 947,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 947 | len--;                                                                 
;----------------------------------------------------------------------
        DEC       *-SP[4]               ; [CPU_] |947| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 948,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 948 | if(len > lenx)                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |948| 
        CMP       AL,*-SP[4]            ; [CPU_] |948| 
        B         $C$L85,GEQ            ; [CPU_] |948| 
        ; branchcc occurs ; [] |948| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 950,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 950 | WritePortSCIA_A(data,lenx);     // ¹»Ôò·¢ËÍ                            
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |950| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_WritePortSCIA_A")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_WritePortSCIA_A     ; [CPU_] |950| 
        ; call occurs [#_WritePortSCIA_A] ; [] |950| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 951,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 951 | finish = 1; // Éè ÍË ³ö ±ê Ö¾                                          
;----------------------------------------------------------------------
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |951| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 953,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 953 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |953| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |953| 
        ; call occurs [#_CPU_SR_Restore] ; [] |953| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 956,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 956 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |956| 
        ; call occurs [#_CPU_SR_Save] ; [] |956| 
        MOV       *-SP[5],AL            ; [CPU_] |956| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 957,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 957 | if(SciaRegs.SCIFFTX.bit.TXFFIENA == 0) SciaRegs.SCIFFTX.bit.TXFFIENA =
;     | 1;       // enable                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SciaRegs+10      ; [CPU_U] 
        TBIT      @_SciaRegs+10,#5      ; [CPU_] |957| 
        B         $C$L86,TC             ; [CPU_] |957| 
        ; branchcc occurs ; [] |957| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 957,column 42,is_stmt,isa 0
        OR        @_SciaRegs+10,#0x0020 ; [CPU_] |957| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 958,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 958 | if(PieCtrlRegs.PIEIER9.bit.INTx2 ==0) PieCtrlRegs.PIEIER9.bit.INTx2 = 1
;     | ;     // PIE Group 9, INT2                                             
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+18   ; [CPU_U] 
        TBIT      @_PieCtrlRegs+18,#1   ; [CPU_] |958| 
        B         $C$L87,TC             ; [CPU_] |958| 
        ; branchcc occurs ; [] |958| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 958,column 44,is_stmt,isa 0
        OR        @_PieCtrlRegs+18,#0x0002 ; [CPU_] |958| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 959,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 959 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$298, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |959| 
        ; call occurs [#_CPU_SR_Restore] ; [] |959| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 961,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 961 | if(finish == 0)         US_DELAY(500);  //DELAY 500US                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |961| 
        B         $C$L88,NEQ            ; [CPU_] |961| 
        ; branchcc occurs ; [] |961| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 961,column 20,is_stmt,isa 0
        MOVL      XAR4,#14997           ; [CPU_U] |961| 
        MOVL      ACC,XAR4              ; [CPU_] |961| 
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$299, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |961| 
        ; call occurs [#_DSP28x_usDelay] ; [] |961| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 963,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 963 | } while(finish == 0);                                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |963| 
        B         $C$L83,EQ             ; [CPU_] |963| 
        ; branchcc occurs ; [] |963| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 964,column 1,is_stmt,isa 0
$C$L89:    
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$300	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$300, DW_AT_low_pc(0x00)
	.dwattr $C$DW$300, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$286, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$286, DW_AT_TI_end_line(0x3c4)
	.dwattr $C$DW$286, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$286

	.sect	"RamFuncs"
	.clink
	.global	_InsertCharToScibTxBuf

$C$DW$301	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$301, DW_AT_name("InsertCharToScibTxBuf")
	.dwattr $C$DW$301, DW_AT_low_pc(_InsertCharToScibTxBuf)
	.dwattr $C$DW$301, DW_AT_high_pc(0x00)
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_InsertCharToScibTxBuf")
	.dwattr $C$DW$301, DW_AT_external
	.dwattr $C$DW$301, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$301, DW_AT_TI_begin_line(0x3c8)
	.dwattr $C$DW$301, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$301, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 969,column 1,is_stmt,address _InsertCharToScibTxBuf,isa 0

	.dwfde $C$DW$CIE, _InsertCharToScibTxBuf
$C$DW$302	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$302, DW_AT_name("cc")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 968 | void InsertCharToScibTxBuf(char cc)  // use in interrupt, ¸²¸ÇÒÔÇ°µÄ   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertCharToScibTxBuf        FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_InsertCharToScibTxBuf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$303	.dwtag  DW_TAG_variable
	.dwattr $C$DW$303, DW_AT_name("cc")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$303, DW_AT_location[DW_OP_breg20 -1]

        MOV       *-SP[1],AL            ; [CPU_] |969| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 970,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 970 | ScibTxBuf[ScibWritePtr++] = cc; //transfer                             
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOVZ      AR7,@_ScibWritePtr    ; [CPU_] |970| 
        MOVB      AL,#1                 ; [CPU_] |970| 
        MOVL      XAR4,#_ScibTxBuf      ; [CPU_U] |970| 
        SETC      SXM                   ; [CPU_] 
        ADD       AL,AR7                ; [CPU_] |970| 
        MOV       @_ScibWritePtr,AL     ; [CPU_] |970| 
        MOVL      ACC,XAR4              ; [CPU_] |970| 
        ADD       ACC,AR7               ; [CPU_] |970| 
        MOVL      XAR4,ACC              ; [CPU_] |970| 
        MOV       PL,*-SP[1]            ; [CPU_] |970| 
        MOV       *+XAR4[0],P           ; [CPU_] |970| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 971,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 971 | if(ScibWritePtr == ScibSendPtr) // ÒÑ¼ÓºóÏàµÈ ±íÊ¾ ÎÞ¿Õ¼ä, ¸²¸ÇÒÔÇ°µÄ  
;----------------------------------------------------------------------
        MOV       AL,@_ScibSendPtr      ; [CPU_] |971| 
        CMP       AL,@_ScibWritePtr     ; [CPU_] |971| 
        B         $C$L91,NEQ            ; [CPU_] |971| 
        ; branchcc occurs ; [] |971| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 973,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 973 | ScibSendPtr++;                                                         
;----------------------------------------------------------------------
        INC       @_ScibSendPtr         ; [CPU_] |973| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 974,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 974 | if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;                    
;----------------------------------------------------------------------
        CMP       @_ScibWritePtr,#448   ; [CPU_] |974| 
        B         $C$L90,LT             ; [CPU_] |974| 
        ; branchcc occurs ; [] |974| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 974,column 37,is_stmt,isa 0
        MOV       @_ScibWritePtr,#0     ; [CPU_] |974| 
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 975,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 975 | if(ScibSendPtr >= SCIBTXBUFSIZE)  ScibSendPtr = 0;                     
;----------------------------------------------------------------------
        CMP       @_ScibSendPtr,#448    ; [CPU_] |975| 
        B         $C$L92,LT             ; [CPU_] |975| 
        ; branchcc occurs ; [] |975| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 975,column 37,is_stmt,isa 0
        MOV       @_ScibSendPtr,#0      ; [CPU_] |975| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 976,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 977 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L92,UNC            ; [CPU_] |976| 
        ; branch occurs ; [] |976| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 979,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 979 | if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;                    
;----------------------------------------------------------------------
        CMP       @_ScibWritePtr,#448   ; [CPU_] |979| 
        B         $C$L92,LT             ; [CPU_] |979| 
        ; branchcc occurs ; [] |979| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 979,column 37,is_stmt,isa 0
        MOV       @_ScibWritePtr,#0     ; [CPU_] |979| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 981,column 1,is_stmt,isa 0
$C$L92:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$301, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$301, DW_AT_TI_end_line(0x3d5)
	.dwattr $C$DW$301, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$301

	.sect	".text"
	.clink
	.global	_GetDisplayBufflen

$C$DW$305	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$305, DW_AT_name("GetDisplayBufflen")
	.dwattr $C$DW$305, DW_AT_low_pc(_GetDisplayBufflen)
	.dwattr $C$DW$305, DW_AT_high_pc(0x00)
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_GetDisplayBufflen")
	.dwattr $C$DW$305, DW_AT_external
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$305, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$305, DW_AT_TI_begin_line(0x3d7)
	.dwattr $C$DW$305, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$305, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 984,column 1,is_stmt,address _GetDisplayBufflen,isa 0

	.dwfde $C$DW$CIE, _GetDisplayBufflen
;----------------------------------------------------------------------
; 983 | int GetDisplayBufflen()                                                
; 985 | int len;                                                               
; 986 | //CPU_SR_ALLOC();                                                      
; 988 | //DisableInterrupt;  // ¹ØÖÐ¶Ï                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetDisplayBufflen            FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_GetDisplayBufflen:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$306	.dwtag  DW_TAG_variable
	.dwattr $C$DW$306, DW_AT_name("len")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$306, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 989,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 989 | len = ScibWritePtr - ScibSendPtr;  //  »·ÐÎ¶ÓÁÐ³¤¶È ,                  
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOV       AL,@_ScibWritePtr     ; [CPU_] |989| 
        SUB       AL,@_ScibSendPtr      ; [CPU_] |989| 
        MOV       *-SP[1],AL            ; [CPU_] |989| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 990,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 990 | if(len < 0)  len += SCIBTXBUFSIZE;  // »·ÐÎ¶ÓÁÐ³¤¶È                    
;----------------------------------------------------------------------
        B         $C$L93,GEQ            ; [CPU_] |990| 
        ; branchcc occurs ; [] |990| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 990,column 15,is_stmt,isa 0
        ADD       *-SP[1],#448          ; [CPU_] |990| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 991,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 991 | len = SCIBTXBUFSIZE - len; // ¼ÆËãÊ£Óà¿Õ¼ä                             
; 992 | //EnableInterrupt;                                                     
;----------------------------------------------------------------------
        MOV       AL,#448               ; [CPU_] |991| 
        SUBR      *-SP[1],AL            ; [CPU_] |991| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 993,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 993 | return len;                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |993| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 994,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$305, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$305, DW_AT_TI_end_line(0x3e2)
	.dwattr $C$DW$305, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$305

	.sect	".text"
	.clink
	.global	_InsertToScibTxBuf

$C$DW$308	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$308, DW_AT_name("InsertToScibTxBuf")
	.dwattr $C$DW$308, DW_AT_low_pc(_InsertToScibTxBuf)
	.dwattr $C$DW$308, DW_AT_high_pc(0x00)
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_InsertToScibTxBuf")
	.dwattr $C$DW$308, DW_AT_external
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$308, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$308, DW_AT_TI_begin_line(0x3e5)
	.dwattr $C$DW$308, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$308, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 998,column 1,is_stmt,address _InsertToScibTxBuf,isa 0

	.dwfde $C$DW$CIE, _InsertToScibTxBuf
$C$DW$309	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$309, DW_AT_name("data")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$309, DW_AT_location[DW_OP_reg12]

$C$DW$310	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$310, DW_AT_name("lenx")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$310, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 997 | int InsertToScibTxBuf(char *data,int lenx) // use in main, ¹Ø±ÕÖÐ¶Ï    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InsertToScibTxBuf            FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  7 Auto,  0 SOE     *
;***************************************************************

_InsertToScibTxBuf:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$311	.dwtag  DW_TAG_variable
	.dwattr $C$DW$311, DW_AT_name("data")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$311, DW_AT_location[DW_OP_breg20 -2]

$C$DW$312	.dwtag  DW_TAG_variable
	.dwattr $C$DW$312, DW_AT_name("lenx")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$312, DW_AT_location[DW_OP_breg20 -3]

$C$DW$313	.dwtag  DW_TAG_variable
	.dwattr $C$DW$313, DW_AT_name("len")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$313, DW_AT_location[DW_OP_breg20 -4]

$C$DW$314	.dwtag  DW_TAG_variable
	.dwattr $C$DW$314, DW_AT_name("i")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$314, DW_AT_location[DW_OP_breg20 -5]

$C$DW$315	.dwtag  DW_TAG_variable
	.dwattr $C$DW$315, DW_AT_name("cc")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_breg20 -6]

$C$DW$316	.dwtag  DW_TAG_variable
	.dwattr $C$DW$316, DW_AT_name("cpu_sr")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_breg20 -7]

;----------------------------------------------------------------------
; 999 | int len;                                                               
; 1000 | int i;                                                                 
; 1001 | char cc;                                                               
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |998| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |998| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1003,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1003 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1005,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1005 | DisableInterrupt;  // ¹ØÖÐ¶Ï                                           
;----------------------------------------------------------------------
$C$DW$317	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$317, DW_AT_low_pc(0x00)
	.dwattr $C$DW$317, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$317, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1005| 
        ; call occurs [#_CPU_SR_Save] ; [] |1005| 
        MOV       *-SP[7],AL            ; [CPU_] |1005| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1006,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1006 | len = GetDisplayBufflen();                                             
;----------------------------------------------------------------------
$C$DW$318	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$318, DW_AT_low_pc(0x00)
	.dwattr $C$DW$318, DW_AT_name("_GetDisplayBufflen")
	.dwattr $C$DW$318, DW_AT_TI_call

        LCR       #_GetDisplayBufflen   ; [CPU_] |1006| 
        ; call occurs [#_GetDisplayBufflen] ; [] |1006| 
        MOV       *-SP[4],AL            ; [CPU_] |1006| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1007,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1007 | if(len < 1)             len = 0; // ¼ÆËãÊ£Óà¿Õ¼ä                       
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1007| 
        B         $C$L94,GT             ; [CPU_] |1007| 
        ; branchcc occurs ; [] |1007| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1007,column 15,is_stmt,isa 0
        MOV       *-SP[4],#0            ; [CPU_] |1007| 
        B         $C$L95,UNC            ; [CPU_] |1007| 
        ; branch occurs ; [] |1007| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1008,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1008 | else                    len -= 1; // ¼ÆËãÊ£Óà¿Õ¼ä                      
;----------------------------------------------------------------------
        DEC       *-SP[4]               ; [CPU_] |1008| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1009,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1009 | if(lenx > len)  lenx = len; //Ê£Óà¿Õ¼ä²»¹»Ôò°´ Ê£Óà¿Õ¼äÁ¿              
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1009| 
        CMP       AL,*-SP[3]            ; [CPU_] |1009| 
        B         $C$L96,GEQ            ; [CPU_] |1009| 
        ; branchcc occurs ; [] |1009| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1009,column 18,is_stmt,isa 0
        MOV       *-SP[3],AL            ; [CPU_] |1009| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1011,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1011 | if(SCIBBeCanDMA2(lenx)) // DMA                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1011| 
$C$DW$319	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$319, DW_AT_low_pc(0x00)
	.dwattr $C$DW$319, DW_AT_name("_SCIBBeCanDMA2")
	.dwattr $C$DW$319, DW_AT_TI_call

        LCR       #_SCIBBeCanDMA2       ; [CPU_] |1011| 
        ; call occurs [#_SCIBBeCanDMA2] ; [] |1011| 
        CMPB      AL,#0                 ; [CPU_] |1011| 
        B         $C$L97,EQ             ; [CPU_] |1011| 
        ; branchcc occurs ; [] |1011| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1012,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1012 | { memcpy(&ScibTxBuf[ScibWritePtr],data,lenx); ScibWritePtr += lenx; }//
;     | FillDataToBuff(data,&ScibTxBuf[ScibWritePtr],lenx);                    
;----------------------------------------------------------------------
        MOVL      XAR4,#_ScibTxBuf      ; [CPU_U] |1012| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |1012| 
        MOVL      XAR5,*-SP[2]          ; [CPU_] |1012| 
        ADD       ACC,@_ScibWritePtr    ; [CPU_] |1012| 
        MOVL      XAR4,ACC              ; [CPU_] |1012| 
        MOV       ACC,*-SP[3]           ; [CPU_] |1012| 
$C$DW$320	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$320, DW_AT_low_pc(0x00)
	.dwattr $C$DW$320, DW_AT_name("_memcpy")
	.dwattr $C$DW$320, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |1012| 
        ; call occurs [#_memcpy] ; [] |1012| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1012,column 48,is_stmt,isa 0
;----------------------------------------------------------------------
; 1013 | else // ²½Ëã                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOV       AL,*-SP[3]            ; [CPU_] |1012| 
        ADD       @_ScibWritePtr,AL     ; [CPU_] |1012| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1012,column 70,is_stmt,isa 0
        B         $C$L100,UNC           ; [CPU_] |1012| 
        ; branch occurs ; [] |1012| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1015,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1015 | for(i=0; i<lenx; i++) // ·¢ËÍ                                          
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |1015| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1015,column 12,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1015| 
        CMP       AL,*-SP[5]            ; [CPU_] |1015| 
        B         $C$L100,LEQ           ; [CPU_] |1015| 
        ; branchcc occurs ; [] |1015| 
        SETC      SXM                   ; [CPU_] 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1017,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1017 | cc = *data;                                                            
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[2]          ; [CPU_] |1017| 
        MOV       AL,*XAR7              ; [CPU_] |1017| 
        MOV       *-SP[6],AL            ; [CPU_] |1017| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1018,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1018 | ScibTxBuf[ScibWritePtr++] = cc; //transfer                             
;----------------------------------------------------------------------
        MOVW      DP,#_ScibWritePtr     ; [CPU_U] 
        MOVZ      AR7,@_ScibWritePtr    ; [CPU_] |1018| 
        MOVL      XAR4,#_ScibTxBuf      ; [CPU_U] |1018| 
        MOVB      AL,#1                 ; [CPU_] |1018| 
        ADD       AL,AR7                ; [CPU_] |1018| 
        MOV       @_ScibWritePtr,AL     ; [CPU_] |1018| 
        MOVL      ACC,XAR4              ; [CPU_] |1018| 
        ADD       ACC,AR7               ; [CPU_] |1018| 
        MOVL      XAR4,ACC              ; [CPU_] |1018| 
        MOV       PL,*-SP[6]            ; [CPU_] |1018| 
        MOV       *+XAR4[0],P           ; [CPU_] |1018| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1019,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1019 | if(ScibWritePtr >= SCIBTXBUFSIZE) ScibWritePtr = 0;                    
;----------------------------------------------------------------------
        CMP       @_ScibWritePtr,#448   ; [CPU_] |1019| 
        B         $C$L99,LT             ; [CPU_] |1019| 
        ; branchcc occurs ; [] |1019| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1019,column 38,is_stmt,isa 0
        MOV       @_ScibWritePtr,#0     ; [CPU_] |1019| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1020,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1020 | data++;                                                                
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |1020| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1020| 
        MOVL      *-SP[2],ACC           ; [CPU_] |1020| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1015,column 20,is_stmt,isa 0
        INC       *-SP[5]               ; [CPU_] |1015| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1015,column 12,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1015| 
        CMP       AL,*-SP[5]            ; [CPU_] |1015| 
        B         $C$L98,GT             ; [CPU_] |1015| 
        ; branchcc occurs ; [] |1015| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1023,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1023 | EnableInterrupt;  // ¿ªÖÐ¶Ï                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1023| 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$321, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1023| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1023| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1026,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1026 | return lenx;                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1026| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1028,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$322	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$308, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$308, DW_AT_TI_end_line(0x404)
	.dwattr $C$DW$308, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$308

	.sect	".text"
	.clink
	.global	_WritePortSCIB

$C$DW$323	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$323, DW_AT_name("WritePortSCIB")
	.dwattr $C$DW$323, DW_AT_low_pc(_WritePortSCIB)
	.dwattr $C$DW$323, DW_AT_high_pc(0x00)
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_WritePortSCIB")
	.dwattr $C$DW$323, DW_AT_external
	.dwattr $C$DW$323, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$323, DW_AT_TI_begin_line(0x409)
	.dwattr $C$DW$323, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$323, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1034,column 1,is_stmt,address _WritePortSCIB,isa 0

	.dwfde $C$DW$CIE, _WritePortSCIB
$C$DW$324	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$324, DW_AT_name("data")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$324, DW_AT_location[DW_OP_reg12]

$C$DW$325	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$325, DW_AT_name("lenx")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$325, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1033 | void WritePortSCIB(char *data,int lenx) // use in main                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePortSCIB                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  7 Auto,  0 SOE     *
;***************************************************************

_WritePortSCIB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$326	.dwtag  DW_TAG_variable
	.dwattr $C$DW$326, DW_AT_name("data")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$326, DW_AT_location[DW_OP_breg20 -2]

$C$DW$327	.dwtag  DW_TAG_variable
	.dwattr $C$DW$327, DW_AT_name("lenx")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$327, DW_AT_location[DW_OP_breg20 -3]

$C$DW$328	.dwtag  DW_TAG_variable
	.dwattr $C$DW$328, DW_AT_name("len")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$328, DW_AT_location[DW_OP_breg20 -4]

$C$DW$329	.dwtag  DW_TAG_variable
	.dwattr $C$DW$329, DW_AT_name("finish")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_finish")
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$329, DW_AT_location[DW_OP_breg20 -5]

$C$DW$330	.dwtag  DW_TAG_variable
	.dwattr $C$DW$330, DW_AT_name("cpu_sr")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$330, DW_AT_location[DW_OP_breg20 -6]

$C$DW$331	.dwtag  DW_TAG_variable
	.dwattr $C$DW$331, DW_AT_name("cnt")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$145)
	.dwattr $C$DW$331, DW_AT_location[DW_OP_breg20 -7]

;----------------------------------------------------------------------
; 1035 | int len;                                                               
; 1036 | int finish;                                                            
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |1034| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1034| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1037,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1037 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[6],#0            ; [CPU_] |1037| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1038,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 1038 | volatile int cnt = 0;                                                  
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1038| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1040,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1040 | if(lenx <= 0) return;   //no datas                                     
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1040| 
        B         $C$L106,LEQ           ; [CPU_] |1040| 
        ; branchcc occurs ; [] |1040| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1040,column 16,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1041,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1041 | finish = 0;                                                            
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |1041| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1042,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1042 | len = InsertToScibTxBuf(data,lenx);     // Ïò·¢ËÍÌîÊý                  
; 1043 | do                                                                     
;----------------------------------------------------------------------
$C$DW$332	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$332, DW_AT_low_pc(0x00)
	.dwattr $C$DW$332, DW_AT_name("_InsertToScibTxBuf")
	.dwattr $C$DW$332, DW_AT_TI_call

        LCR       #_InsertToScibTxBuf   ; [CPU_] |1042| 
        ; call occurs [#_InsertToScibTxBuf] ; [] |1042| 
        MOV       *-SP[4],AL            ; [CPU_] |1042| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1045,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1045 | lenx -= len;                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1045| 
        SUB       *-SP[3],AL            ; [CPU_] |1045| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1046,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1046 | if(lenx == 0)                                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1046| 
        B         $C$L102,NEQ           ; [CPU_] |1046| 
        ; branchcc occurs ; [] |1046| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1048,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1048 | finish = 1;                                                            
;----------------------------------------------------------------------
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |1048| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1049,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1049 | len = 1;                                                               
;----------------------------------------------------------------------
        MOVB      *-SP[4],#1,UNC        ; [CPU_] |1049| 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1051,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1051 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$333	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$333, DW_AT_low_pc(0x00)
	.dwattr $C$DW$333, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$333, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1051| 
        ; call occurs [#_CPU_SR_Save] ; [] |1051| 
        MOV       *-SP[6],AL            ; [CPU_] |1051| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1052,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1052 | if(ScibRegs.SCIFFTX.bit.TXFFIENA == 0)                                 
;----------------------------------------------------------------------
        MOVW      DP,#_ScibRegs+10      ; [CPU_U] 
        TBIT      @_ScibRegs+10,#5      ; [CPU_] |1052| 
        B         $C$L103,TC            ; [CPU_] |1052| 
        ; branchcc occurs ; [] |1052| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1053,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1053 | ScibRegs.SCIFFTX.bit.TXFFIENA = 1;      // enable                      
;----------------------------------------------------------------------
        OR        @_ScibRegs+10,#0x0020 ; [CPU_] |1053| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1054,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1054 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$334	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$334, DW_AT_low_pc(0x00)
	.dwattr $C$DW$334, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$334, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1054| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1054| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1056,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1056 | if(finish == 0)                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1056| 
        B         $C$L105,NEQ           ; [CPU_] |1056| 
        ; branchcc occurs ; [] |1056| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1058,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1058 | US_DELAY(400);  //DELAY 500US                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#11997           ; [CPU_U] |1058| 
        MOVL      ACC,XAR4              ; [CPU_] |1058| 
$C$DW$335	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$335, DW_AT_low_pc(0x00)
	.dwattr $C$DW$335, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$335, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1058| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1058| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1059,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1059 | len = InsertToScibTxBuf(data,lenx);     // Ïò·¢ËÍÌîÊý                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1059| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1059| 
$C$DW$336	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$336, DW_AT_low_pc(0x00)
	.dwattr $C$DW$336, DW_AT_name("_InsertToScibTxBuf")
	.dwattr $C$DW$336, DW_AT_TI_call

        LCR       #_InsertToScibTxBuf   ; [CPU_] |1059| 
        ; call occurs [#_InsertToScibTxBuf] ; [] |1059| 
        MOV       *-SP[4],AL            ; [CPU_] |1059| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1060,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1060 | if(len == 0 )                                                          
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1060| 
        B         $C$L104,NEQ           ; [CPU_] |1060| 
        ; branchcc occurs ; [] |1060| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1062,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1062 | cnt++;                                                                 
;----------------------------------------------------------------------
        INC       *-SP[7]               ; [CPU_] |1062| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1063,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1063 | if( cnt >= 2){  // Á¬Ðø 1ms ÎÞ Ôò ÍË³ö                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1063| 
        CMPB      AL,#2                 ; [CPU_] |1063| 
        B         $C$L105,LT            ; [CPU_] |1063| 
        ; branchcc occurs ; [] |1063| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1064,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1064 | finish = 1;             // ÏÔÊ¾ ËÀ                                     
;----------------------------------------------------------------------
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |1064| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1066,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1066 | }else {                                                                
;----------------------------------------------------------------------
        B         $C$L105,UNC           ; [CPU_] |1066| 
        ; branch occurs ; [] |1066| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1067,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1067 | cnt = 0;}                                                              
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1067| 
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1070,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1070 | }while(finish == 0);                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1070| 
        B         $C$L101,EQ            ; [CPU_] |1070| 
        ; branchcc occurs ; [] |1070| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1071,column 1,is_stmt,isa 0
$C$L106:    
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$323, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$323, DW_AT_TI_end_line(0x42f)
	.dwattr $C$DW$323, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$323

	.sect	".text"
	.clink
	.global	_WritePortSCIC

$C$DW$338	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$338, DW_AT_name("WritePortSCIC")
	.dwattr $C$DW$338, DW_AT_low_pc(_WritePortSCIC)
	.dwattr $C$DW$338, DW_AT_high_pc(0x00)
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_WritePortSCIC")
	.dwattr $C$DW$338, DW_AT_external
	.dwattr $C$DW$338, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$338, DW_AT_TI_begin_line(0x434)
	.dwattr $C$DW$338, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$338, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1077,column 1,is_stmt,address _WritePortSCIC,isa 0

	.dwfde $C$DW$CIE, _WritePortSCIC
$C$DW$339	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$339, DW_AT_name("data")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$339, DW_AT_location[DW_OP_reg12]

$C$DW$340	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$340, DW_AT_name("lenx")
	.dwattr $C$DW$340, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$340, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1076 | void WritePortSCIC(char *data,int lenx)  // use in main                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WritePortSCIC                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_WritePortSCIC:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$341	.dwtag  DW_TAG_variable
	.dwattr $C$DW$341, DW_AT_name("data")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$341, DW_AT_location[DW_OP_breg20 -2]

$C$DW$342	.dwtag  DW_TAG_variable
	.dwattr $C$DW$342, DW_AT_name("lenx")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$342, DW_AT_location[DW_OP_breg20 -3]

$C$DW$343	.dwtag  DW_TAG_variable
	.dwattr $C$DW$343, DW_AT_name("len")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$343, DW_AT_location[DW_OP_breg20 -4]

$C$DW$344	.dwtag  DW_TAG_variable
	.dwattr $C$DW$344, DW_AT_name("i")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$344, DW_AT_location[DW_OP_breg20 -5]

$C$DW$345	.dwtag  DW_TAG_variable
	.dwattr $C$DW$345, DW_AT_name("cc")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$345, DW_AT_location[DW_OP_breg20 -6]

$C$DW$346	.dwtag  DW_TAG_variable
	.dwattr $C$DW$346, DW_AT_name("finish")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_finish")
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$346, DW_AT_location[DW_OP_breg20 -7]

$C$DW$347	.dwtag  DW_TAG_variable
	.dwattr $C$DW$347, DW_AT_name("cpu_sr")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$347, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1078 | int len;        //length;                                              
; 1079 | int i;                                                                 
; 1080 | char cc;                                                               
; 1081 | int finish;                                                            
;----------------------------------------------------------------------
        MOV       *-SP[3],AL            ; [CPU_] |1077| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1077| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1082,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1082 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |1082| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1084,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1084 | if(!bEnableScic)        return; // Î´¿ªÊ¼                              
;----------------------------------------------------------------------
        MOVW      DP,#_bEnableScic      ; [CPU_U] 
        MOV       AL,@_bEnableScic      ; [CPU_] |1084| 
        B         $C$L119,EQ            ; [CPU_] |1084| 
        ; branchcc occurs ; [] |1084| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1084,column 19,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1085,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1085 | if(lenx >500) lenx = 500;       // ³¬ 500 ÔòÍË³ö                       
;----------------------------------------------------------------------
        CMP       *-SP[3],#500          ; [CPU_] |1085| 
        B         $C$L107,LEQ           ; [CPU_] |1085| 
        ; branchcc occurs ; [] |1085| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1085,column 16,is_stmt,isa 0
        MOV       *-SP[3],#500          ; [CPU_] |1085| 
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1086,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1086 | if(lenx <= 0) return;   //no datas                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1086| 
        B         $C$L119,LEQ           ; [CPU_] |1086| 
        ; branchcc occurs ; [] |1086| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1086,column 16,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1088,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1088 | finish = 0;                                                            
; 1089 | do                                                                     
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1088| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1091,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1091 | DisableInterrupt;       //disable interrupt                            
; 1092 | //get buffer space length                                              
;----------------------------------------------------------------------
$C$DW$348	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$348, DW_AT_low_pc(0x00)
	.dwattr $C$DW$348, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$348, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1091| 
        ; call occurs [#_CPU_SR_Save] ; [] |1091| 
        MOV       *-SP[8],AL            ; [CPU_] |1091| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1093,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1093 | if(ScicTxBuf_L == ScicTxReadPtr) ScicTxBuf_L = ScicTxReadPtr =0;       
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        MOV       AL,@_ScicTxReadPtr    ; [CPU_] |1093| 
        CMP       AL,@_ScicTxBuf_L      ; [CPU_] |1093| 
        B         $C$L109,NEQ           ; [CPU_] |1093| 
        ; branchcc occurs ; [] |1093| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1093,column 36,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1093| 
        MOV       @_ScicTxReadPtr,AL    ; [CPU_] |1093| 
        MOV       @_ScicTxBuf_L,AL      ; [CPU_] |1093| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1094,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1094 | len = ScicTxBuf_L - ScicTxReadPtr;                                     
;----------------------------------------------------------------------
        MOV       AL,@_ScicTxBuf_L      ; [CPU_] |1094| 
        SUB       AL,@_ScicTxReadPtr    ; [CPU_] |1094| 
        MOV       *-SP[4],AL            ; [CPU_] |1094| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1095,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1095 | if(len < 0)  len += SCICTXBUFSIZE;                                     
;----------------------------------------------------------------------
        B         $C$L110,GEQ           ; [CPU_] |1095| 
        ; branchcc occurs ; [] |1095| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1095,column 16,is_stmt,isa 0
        ADD       *-SP[4],#300          ; [CPU_] |1095| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1096,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1096 | len = SCICTXBUFSIZE - len;                                             
;----------------------------------------------------------------------
        MOV       AL,#300               ; [CPU_] |1096| 
        SUBR      *-SP[4],AL            ; [CPU_] |1096| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1097,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1097 | len--;                                                                 
; 1098 | //---- Ð´ Èë ÖÐ ¶Ï ·¢ ËÍ »º ´æ ------                                  
;----------------------------------------------------------------------
        DEC       *-SP[4]               ; [CPU_] |1097| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1099,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1099 | if(len > lenx) len = lenx;                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1099| 
        CMP       AL,*-SP[4]            ; [CPU_] |1099| 
        B         $C$L111,GEQ           ; [CPU_] |1099| 
        ; branchcc occurs ; [] |1099| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1099,column 18,is_stmt,isa 0
        MOV       *-SP[4],AL            ; [CPU_] |1099| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1100,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1100 | if(ScicTxBuf_L == ScicTxReadPtr) // ÎÞÊý¾Ý                             
;----------------------------------------------------------------------
        MOV       AL,@_ScicTxReadPtr    ; [CPU_] |1100| 
        CMP       AL,@_ScicTxBuf_L      ; [CPU_] |1100| 
        B         $C$L112,NEQ           ; [CPU_] |1100| 
        ; branchcc occurs ; [] |1100| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1102,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1102 | memcpy(ScicTxBuf,data,len);     //¸´ÖÆÊý¾Ý , ¼Ó¿ìËÙ¶È                  
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR5,*-SP[2]          ; [CPU_] |1102| 
        MOVL      XAR4,#_ScicTxBuf      ; [CPU_U] |1102| 
        MOV       ACC,*-SP[4]           ; [CPU_] |1102| 
$C$DW$349	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$349, DW_AT_low_pc(0x00)
	.dwattr $C$DW$349, DW_AT_name("_memcpy")
	.dwattr $C$DW$349, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |1102| 
        ; call occurs [#_memcpy] ; [] |1102| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1103,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1103 | ScicTxBuf_L += len;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxBuf_L      ; [CPU_U] 
        MOV       AL,*-SP[4]            ; [CPU_] |1103| 
        ADD       @_ScicTxBuf_L,AL      ; [CPU_] |1103| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1104,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1104 | data += len;                                                           
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,*-SP[4]           ; [CPU_] |1104| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1104| 
        MOVL      *-SP[2],ACC           ; [CPU_] |1104| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1105,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1105 | }else{                                                                 
;----------------------------------------------------------------------
        B         $C$L115,UNC           ; [CPU_] |1105| 
        ; branch occurs ; [] |1105| 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1106,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1106 | for(i=0; i<len; i++)                                                   
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |1106| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1106,column 13,is_stmt,isa 0
        MOV       AL,*-SP[4]            ; [CPU_] |1106| 
        CMP       AL,*-SP[5]            ; [CPU_] |1106| 
        B         $C$L115,LEQ           ; [CPU_] |1106| 
        ; branchcc occurs ; [] |1106| 
        SETC      SXM                   ; [CPU_] 
$C$L113:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1108,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1108 | cc = *data;                                                            
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[2]          ; [CPU_] |1108| 
        MOV       AL,*XAR7              ; [CPU_] |1108| 
        MOV       *-SP[6],AL            ; [CPU_] |1108| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1109,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1109 | ScicTxBuf[ScicTxBuf_L++] = cc; //transfer                              
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxBuf_L      ; [CPU_U] 
        MOVZ      AR7,@_ScicTxBuf_L     ; [CPU_] |1109| 
        MOVL      XAR4,#_ScicTxBuf      ; [CPU_U] |1109| 
        MOVB      AL,#1                 ; [CPU_] |1109| 
        ADD       AL,AR7                ; [CPU_] |1109| 
        MOV       @_ScicTxBuf_L,AL      ; [CPU_] |1109| 
        MOVL      ACC,XAR4              ; [CPU_] |1109| 
        ADD       ACC,AR7               ; [CPU_] |1109| 
        MOVL      XAR4,ACC              ; [CPU_] |1109| 
        MOV       PL,*-SP[6]            ; [CPU_] |1109| 
        MOV       *+XAR4[0],P           ; [CPU_] |1109| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1110,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1110 | if(ScicTxBuf_L >= SCICTXBUFSIZE) ScicTxBuf_L = 0;                      
;----------------------------------------------------------------------
        CMP       @_ScicTxBuf_L,#300    ; [CPU_] |1110| 
        B         $C$L114,LT            ; [CPU_] |1110| 
        ; branchcc occurs ; [] |1110| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1110,column 38,is_stmt,isa 0
        MOV       @_ScicTxBuf_L,#0      ; [CPU_] |1110| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1111,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1111 | data++;                                                                
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |1111| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1111| 
        MOVL      *-SP[2],ACC           ; [CPU_] |1111| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1106,column 20,is_stmt,isa 0
        INC       *-SP[5]               ; [CPU_] |1106| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1106,column 13,is_stmt,isa 0
        MOV       AL,*-SP[4]            ; [CPU_] |1106| 
        CMP       AL,*-SP[5]            ; [CPU_] |1106| 
        B         $C$L113,GT            ; [CPU_] |1106| 
        ; branchcc occurs ; [] |1106| 
$C$L115:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1114,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1114 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[8]            ; [CPU_] |1114| 
$C$DW$350	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$350, DW_AT_low_pc(0x00)
	.dwattr $C$DW$350, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$350, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1114| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1114| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1116,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1116 | lenx -= len;                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1116| 
        SUB       *-SP[3],AL            ; [CPU_] |1116| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1117,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1117 | if(lenx == 0)                                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1117| 
        B         $C$L116,NEQ           ; [CPU_] |1117| 
        ; branchcc occurs ; [] |1117| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1119,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1119 | finish = 1;                                                            
;----------------------------------------------------------------------
        MOVB      *-SP[7],#1,UNC        ; [CPU_] |1119| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1120,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1120 | len = 1;                                                               
;----------------------------------------------------------------------
        MOVB      *-SP[4],#1,UNC        ; [CPU_] |1120| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1122,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1122 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$351, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1122| 
        ; call occurs [#_CPU_SR_Save] ; [] |1122| 
        MOV       *-SP[8],AL            ; [CPU_] |1122| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1123,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1123 | if(ScicRegs.SCIFFTX.bit.TXFFIENA == 0) ScicRegs.SCIFFTX.bit.TXFFIENA =
;     | 1;       // enable                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_ScicRegs+10      ; [CPU_U] 
        TBIT      @_ScicRegs+10,#5      ; [CPU_] |1123| 
        B         $C$L117,TC            ; [CPU_] |1123| 
        ; branchcc occurs ; [] |1123| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1123,column 42,is_stmt,isa 0
        OR        @_ScicRegs+10,#0x0020 ; [CPU_] |1123| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1124,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1124 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$352	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$352, DW_AT_low_pc(0x00)
	.dwattr $C$DW$352, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$352, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1124| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1124| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1126,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1126 | if(finish == 0)         US_DELAY(1000); //DELAY 2ms                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1126| 
        B         $C$L118,NEQ           ; [CPU_] |1126| 
        ; branchcc occurs ; [] |1126| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1126,column 20,is_stmt,isa 0
        MOVL      XAR4,#29996           ; [CPU_U] |1126| 
        MOVL      ACC,XAR4              ; [CPU_] |1126| 
$C$DW$353	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$353, DW_AT_low_pc(0x00)
	.dwattr $C$DW$353, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$353, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1126| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1126| 
$C$L118:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1128,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1128 | }while(finish == 0);                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1128| 
        B         $C$L108,EQ            ; [CPU_] |1128| 
        ; branchcc occurs ; [] |1128| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1129,column 1,is_stmt,isa 0
$C$L119:    
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$354	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$354, DW_AT_low_pc(0x00)
	.dwattr $C$DW$354, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$338, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$338, DW_AT_TI_end_line(0x469)
	.dwattr $C$DW$338, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$338

	.sect	".text"
	.clink
	.global	_EnableScicRxTx

$C$DW$355	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$355, DW_AT_name("EnableScicRxTx")
	.dwattr $C$DW$355, DW_AT_low_pc(_EnableScicRxTx)
	.dwattr $C$DW$355, DW_AT_high_pc(0x00)
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_EnableScicRxTx")
	.dwattr $C$DW$355, DW_AT_external
	.dwattr $C$DW$355, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$355, DW_AT_TI_begin_line(0x46b)
	.dwattr $C$DW$355, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$355, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1132,column 1,is_stmt,address _EnableScicRxTx,isa 0

	.dwfde $C$DW$CIE, _EnableScicRxTx
;----------------------------------------------------------------------
; 1131 | void EnableScicRxTx()                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EnableScicRxTx               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_EnableScicRxTx:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$356	.dwtag  DW_TAG_variable
	.dwattr $C$DW$356, DW_AT_name("cpu_sr")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$356, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1133,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1133 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |1133| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1134 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$357, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1134| 
        ; call occurs [#_CPU_SR_Save] ; [] |1134| 
        MOV       *-SP[1],AL            ; [CPU_] |1134| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1135 | End1No = Head1No = 0; // ½ÓÊÕ Çå 0                                     
;----------------------------------------------------------------------
        MOVW      DP,#_Head1No          ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |1135| 
        MOV       @_Head1No,AL          ; [CPU_] |1135| 
        MOV       @_End1No,AL           ; [CPU_] |1135| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1136,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1136 | ScicTxBuf_L = ScicTxReadPtr = 0; // ·¢ËÍÇå 0                           
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1136| 
        MOV       @_ScicTxReadPtr,AL    ; [CPU_] |1136| 
        MOV       @_ScicTxBuf_L,AL      ; [CPU_] |1136| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1137,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1137 | bEnableScic = 1;        // ÔÊÐí                                        
;----------------------------------------------------------------------
        MOVB      @_bEnableScic,#1,UNC  ; [CPU_] |1137| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1138,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1138 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |1138| 
$C$DW$358	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$358, DW_AT_low_pc(0x00)
	.dwattr $C$DW$358, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$358, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1138| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1138| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1140,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$359	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$359, DW_AT_low_pc(0x00)
	.dwattr $C$DW$359, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$355, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$355, DW_AT_TI_end_line(0x474)
	.dwattr $C$DW$355, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$355

	.sect	".text"
	.clink
	.global	_DisableScicRxTx

$C$DW$360	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$360, DW_AT_name("DisableScicRxTx")
	.dwattr $C$DW$360, DW_AT_low_pc(_DisableScicRxTx)
	.dwattr $C$DW$360, DW_AT_high_pc(0x00)
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_DisableScicRxTx")
	.dwattr $C$DW$360, DW_AT_external
	.dwattr $C$DW$360, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$360, DW_AT_TI_begin_line(0x476)
	.dwattr $C$DW$360, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$360, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1143,column 1,is_stmt,address _DisableScicRxTx,isa 0

	.dwfde $C$DW$CIE, _DisableScicRxTx
;----------------------------------------------------------------------
; 1142 | void DisableScicRxTx()                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DisableScicRxTx              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_DisableScicRxTx:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$361	.dwtag  DW_TAG_variable
	.dwattr $C$DW$361, DW_AT_name("cpu_sr")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$361, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1144 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |1144| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1145,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1145 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$362	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$362, DW_AT_low_pc(0x00)
	.dwattr $C$DW$362, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$362, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1145| 
        ; call occurs [#_CPU_SR_Save] ; [] |1145| 
        MOV       *-SP[1],AL            ; [CPU_] |1145| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1146,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1146 | End1No = Head1No = 0; // ½ÓÊÕ Çå 0                                     
;----------------------------------------------------------------------
        MOVW      DP,#_Head1No          ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |1146| 
        MOV       @_Head1No,AL          ; [CPU_] |1146| 
        MOV       @_End1No,AL           ; [CPU_] |1146| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1147,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1147 | ScicTxBuf_L = ScicTxReadPtr = 0; // ·¢ËÍÇå 0                           
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1147| 
        MOV       @_ScicTxReadPtr,AL    ; [CPU_] |1147| 
        MOV       @_ScicTxBuf_L,AL      ; [CPU_] |1147| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1148,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1148 | bEnableScic = 0;        // ÔÊÐí                                        
;----------------------------------------------------------------------
        MOV       @_bEnableScic,#0      ; [CPU_] |1148| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1149 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |1149| 
$C$DW$363	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$363, DW_AT_low_pc(0x00)
	.dwattr $C$DW$363, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$363, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1149| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1149| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1150,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$364	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$364, DW_AT_low_pc(0x00)
	.dwattr $C$DW$364, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$360, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$360, DW_AT_TI_end_line(0x47e)
	.dwattr $C$DW$360, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$360

	.sect	".text"
	.clink
	.global	_eMBWritePortSCIC

$C$DW$365	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$365, DW_AT_name("eMBWritePortSCIC")
	.dwattr $C$DW$365, DW_AT_low_pc(_eMBWritePortSCIC)
	.dwattr $C$DW$365, DW_AT_high_pc(0x00)
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_eMBWritePortSCIC")
	.dwattr $C$DW$365, DW_AT_external
	.dwattr $C$DW$365, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$365, DW_AT_TI_begin_line(0x481)
	.dwattr $C$DW$365, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$365, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1154,column 1,is_stmt,address _eMBWritePortSCIC,isa 0

	.dwfde $C$DW$CIE, _eMBWritePortSCIC
$C$DW$366	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$366, DW_AT_name("data")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$366, DW_AT_location[DW_OP_reg12]

$C$DW$367	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$367, DW_AT_name("lenx")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$367, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1153 | void eMBWritePortSCIC(char *data,int lenx) // 485 ·½Ê½ Ð´ scic         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _eMBWritePortSCIC             FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_eMBWritePortSCIC:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$368	.dwtag  DW_TAG_variable
	.dwattr $C$DW$368, DW_AT_name("data")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$368, DW_AT_location[DW_OP_breg20 -2]

$C$DW$369	.dwtag  DW_TAG_variable
	.dwattr $C$DW$369, DW_AT_name("lenx")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_lenx")
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$369, DW_AT_location[DW_OP_breg20 -3]

$C$DW$370	.dwtag  DW_TAG_variable
	.dwattr $C$DW$370, DW_AT_name("cpu_sr")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$370, DW_AT_location[DW_OP_breg20 -4]

        MOV       *-SP[3],AL            ; [CPU_] |1154| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1154| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1155,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1155 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |1155| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1156,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1156 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$371	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$371, DW_AT_low_pc(0x00)
	.dwattr $C$DW$371, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$371, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1156| 
        ; call occurs [#_CPU_SR_Save] ; [] |1156| 
        MOV       *-SP[4],AL            ; [CPU_] |1156| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1157 | ScicTxBuf_L = ScicTxReadPtr = 0;                                       
;----------------------------------------------------------------------
        MOVW      DP,#_ScicTxReadPtr    ; [CPU_U] 
        MOVB      AL,#0                 ; [CPU_] |1157| 
        MOV       @_ScicTxReadPtr,AL    ; [CPU_] |1157| 
        MOV       @_ScicTxBuf_L,AL      ; [CPU_] |1157| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1158,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1158 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1158| 
$C$DW$372	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$372, DW_AT_low_pc(0x00)
	.dwattr $C$DW$372, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$372, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1158| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1158| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1159,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1159 | WritePortSCIC(data,lenx); //                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1159| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1159| 
$C$DW$373	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$373, DW_AT_low_pc(0x00)
	.dwattr $C$DW$373, DW_AT_name("_WritePortSCIC")
	.dwattr $C$DW$373, DW_AT_TI_call

        LCR       #_WritePortSCIC       ; [CPU_] |1159| 
        ; call occurs [#_WritePortSCIC] ; [] |1159| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1160,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$374	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$374, DW_AT_low_pc(0x00)
	.dwattr $C$DW$374, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$365, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$365, DW_AT_TI_end_line(0x488)
	.dwattr $C$DW$365, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$365

	.sect	".text"
	.clink
	.global	_SciaTimeoverChk

$C$DW$375	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$375, DW_AT_name("SciaTimeoverChk")
	.dwattr $C$DW$375, DW_AT_low_pc(_SciaTimeoverChk)
	.dwattr $C$DW$375, DW_AT_high_pc(0x00)
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_SciaTimeoverChk")
	.dwattr $C$DW$375, DW_AT_external
	.dwattr $C$DW$375, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$375, DW_AT_TI_begin_line(0x48d)
	.dwattr $C$DW$375, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$375, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1166,column 1,is_stmt,address _SciaTimeoverChk,isa 0

	.dwfde $C$DW$CIE, _SciaTimeoverChk
;----------------------------------------------------------------------
; 1165 | void SciaTimeoverChk(void)                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SciaTimeoverChk              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SciaTimeoverChk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1168,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1168 | if(bHPGLFULL)   HPGLFull();  // Çå ³ý   50ms/ ´Î ÒÑ Âú Ôò ¼ì ²â  Ö± µ½
;     | bHPGLFULL = 0                                                          
;----------------------------------------------------------------------
        MOVW      DP,#_bHPGLFULL        ; [CPU_U] 
        MOV       AL,@_bHPGLFULL        ; [CPU_] |1168| 
        B         $C$L120,EQ            ; [CPU_] |1168| 
        ; branchcc occurs ; [] |1168| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1168,column 16,is_stmt,isa 0
$C$DW$376	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$376, DW_AT_low_pc(0x00)
	.dwattr $C$DW$376, DW_AT_name("_HPGLFull")
	.dwattr $C$DW$376, DW_AT_TI_call

        LCR       #_HPGLFull            ; [CPU_] |1168| 
        ; call occurs [#_HPGLFull] ; [] |1168| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1170 | ReadSicaToIntBuff();    // È¡ sica Êý¾Ý µ½ SciaRx_interrupt ÖÐ, ²¢Ó¦´ð
;     | PC                                                                     
;----------------------------------------------------------------------
$C$DW$377	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$377, DW_AT_low_pc(0x00)
	.dwattr $C$DW$377, DW_AT_name("_ReadSicaToIntBuff")
	.dwattr $C$DW$377, DW_AT_TI_call

        LCR       #_ReadSicaToIntBuff   ; [CPU_] |1170| 
        ; call occurs [#_ReadSicaToIntBuff] ; [] |1170| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1171,column 1,is_stmt,isa 0
$C$DW$378	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$378, DW_AT_low_pc(0x00)
	.dwattr $C$DW$378, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$375, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$375, DW_AT_TI_end_line(0x493)
	.dwattr $C$DW$375, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$375

	.sect	".text"
	.clink
	.global	_IniPT3Timer

$C$DW$379	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$379, DW_AT_name("IniPT3Timer")
	.dwattr $C$DW$379, DW_AT_low_pc(_IniPT3Timer)
	.dwattr $C$DW$379, DW_AT_high_pc(0x00)
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_IniPT3Timer")
	.dwattr $C$DW$379, DW_AT_external
	.dwattr $C$DW$379, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$379, DW_AT_TI_begin_line(0x497)
	.dwattr $C$DW$379, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$379, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1176,column 1,is_stmt,address _IniPT3Timer,isa 0

	.dwfde $C$DW$CIE, _IniPT3Timer
$C$DW$380	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$380, DW_AT_name("val")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$380, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1175 | void IniPT3Timer(int val)  // ³õÊ¼»¯ PT3Timer µÄ                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniPT3Timer                  FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_IniPT3Timer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$381	.dwtag  DW_TAG_variable
	.dwattr $C$DW$381, DW_AT_name("val")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_val")
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$381, DW_AT_location[DW_OP_breg20 -1]

$C$DW$382	.dwtag  DW_TAG_variable
	.dwattr $C$DW$382, DW_AT_name("cpu_sr")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$382, DW_AT_location[DW_OP_breg20 -2]

        MOV       *-SP[1],AL            ; [CPU_] |1176| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1177,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1177 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[2],#0            ; [CPU_] |1177| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1178,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1178 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$383	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$383, DW_AT_low_pc(0x00)
	.dwattr $C$DW$383, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$383, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1178| 
        ; call occurs [#_CPU_SR_Save] ; [] |1178| 
        MOV       *-SP[2],AL            ; [CPU_] |1178| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1179,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1179 | PT3Timer = val;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_PT3Timer         ; [CPU_U] 
        MOV       AL,*-SP[1]            ; [CPU_] |1179| 
        MOV       @_PT3Timer,AL         ; [CPU_] |1179| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1180 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |1180| 
$C$DW$384	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$384, DW_AT_low_pc(0x00)
	.dwattr $C$DW$384, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$384, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1180| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1180| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1181,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$385	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$385, DW_AT_low_pc(0x00)
	.dwattr $C$DW$385, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$379, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$379, DW_AT_TI_end_line(0x49d)
	.dwattr $C$DW$379, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$379

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_cpu_timer1_isr

$C$DW$386	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$386, DW_AT_name("cpu_timer1_isr")
	.dwattr $C$DW$386, DW_AT_low_pc(_cpu_timer1_isr)
	.dwattr $C$DW$386, DW_AT_high_pc(0x00)
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_cpu_timer1_isr")
	.dwattr $C$DW$386, DW_AT_external
	.dwattr $C$DW$386, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$386, DW_AT_TI_begin_line(0x4b1)
	.dwattr $C$DW$386, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$386, DW_AT_TI_interrupt
	.dwattr $C$DW$386, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1202,column 1,is_stmt,address _cpu_timer1_isr,isa 0

	.dwfde $C$DW$CIE, _cpu_timer1_isr
;----------------------------------------------------------------------
; 1201 | interrupt void cpu_timer1_isr(void) // ¶¨Ê±·Ö·¢ Ê±ÖÓ, ·Ç 10ms.  XINT13
;     | timer1,  _10ms Line, ¶¨Ê±·Ö·¢ÓÃ                                        
; 1203 | CPU_INT08U err;                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _cpu_timer1_isr               FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto, 24 SOE     *
;***************************************************************

_cpu_timer1_isr:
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
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -28
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
$C$DW$387	.dwtag  DW_TAG_variable
	.dwattr $C$DW$387, DW_AT_name("err")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_err")
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$387, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1207,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1207 | OSIntEnter();                                       /* ÖÐ¶Ï Ç¶Ì× ¼ÆÊý *
;     | /                                                                      
;----------------------------------------------------------------------
$C$DW$388	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$388, DW_AT_low_pc(0x00)
	.dwattr $C$DW$388, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$388, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |1207| 
        ; call occurs [#_OSIntEnter] ; [] |1207| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1208,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1208 | BSP_IntEn(BSP_INT_ID_INT13);    // timer1 ÏÈ ¿ªÆô ¶¨Ê± ÖÐ¶Ï            
;----------------------------------------------------------------------
        MOVB      AL,#13                ; [CPU_] |1208| 
$C$DW$389	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$389, DW_AT_low_pc(0x00)
	.dwattr $C$DW$389, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$389, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |1208| 
        ; call occurs [#_BSP_IntEn] ; [] |1208| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1210 | elapsed_time = 0L;                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_elapsed_time     ; [CPU_U] 
        MOVB      ACC,#0                ; [CPU_] |1210| 
        MOVL      @_elapsed_time,ACC    ; [CPU_] |1210| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1211,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1211 | last_PRD_val = 0xFFFFFFFF;                                             
; 1212 | //------ Ê±¼äµ½ ´¥·¢ ---------------------                             
; 1213 | //err = OSSemPost( AppTaskObjSem); // T1 ¶¨Ê± ´¥ ·¢                    
;----------------------------------------------------------------------
        MOVW      DP,#_last_PRD_val     ; [CPU_U] 
        SUBB      ACC,#1                ; [CPU_] |1211| 
        MOVL      @_last_PRD_val,ACC    ; [CPU_] |1211| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1214,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1214 | err = SetSem_Flg(0x0100);       //Sem_Flg 0x0100  OSFlagPost( Sem_Flg,
;     | (OS_FLAGS)0x0100, OS_FLAG_SET,  &err ); // ´¥ ·¢ T1 ¶¨Ê± ·Ö·¢          
;----------------------------------------------------------------------
        MOVL      XAR4,#256             ; [CPU_U] |1214| 
        MOVL      ACC,XAR4              ; [CPU_] |1214| 
$C$DW$390	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$390, DW_AT_low_pc(0x00)
	.dwattr $C$DW$390, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$390, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |1214| 
        ; call occurs [#_SetSem_Flg] ; [] |1214| 
        MOV       *-SP[1],AL            ; [CPU_] |1214| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1215,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1215 | if(err != OS_ERR_NONE){                                                
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |1215| 
        B         $C$L121,EQ            ; [CPU_] |1215| 
        ; branchcc occurs ; [] |1215| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1216,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1216 | ErrorMessage("\n FLG_ER:");  // Ó¦¼±·¢ ËÍ, ÎÞÍêÕûÐÔ ÏÞÖ¹               
; 1217 | //ErrorMessage(ps);  // Ó¦¼±·¢ ËÍ, ÎÞÍêÕûÐÔ ÏÞÖ¹                       
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |1216| 
$C$DW$391	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$391, DW_AT_low_pc(0x00)
	.dwattr $C$DW$391, DW_AT_name("_ErrorMessage")
	.dwattr $C$DW$391, DW_AT_TI_call

        LCR       #_ErrorMessage        ; [CPU_] |1216| 
        ; call occurs [#_ErrorMessage] ; [] |1216| 
$C$L121:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1221,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1221 | OSIntExit();    // ¿ªÆô ÈÎÎñÇÐ»»                                       
;----------------------------------------------------------------------
$C$DW$392	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$392, DW_AT_low_pc(0x00)
	.dwattr $C$DW$392, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$392, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |1221| 
        ; call occurs [#_OSIntExit] ; [] |1221| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1223,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -26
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
$C$DW$393	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$393, DW_AT_low_pc(0x00)
	.dwattr $C$DW$393, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$386, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$386, DW_AT_TI_end_line(0x4c7)
	.dwattr $C$DW$386, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$386

	.sect	".text"
	.clink
	.global	__10msInterruptEvent

$C$DW$394	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$394, DW_AT_name("_10msInterruptEvent")
	.dwattr $C$DW$394, DW_AT_low_pc(__10msInterruptEvent)
	.dwattr $C$DW$394, DW_AT_high_pc(0x00)
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("__10msInterruptEvent")
	.dwattr $C$DW$394, DW_AT_external
	.dwattr $C$DW$394, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$394, DW_AT_TI_begin_line(0x4cc)
	.dwattr $C$DW$394, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$394, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1229,column 1,is_stmt,address __10msInterruptEvent,isa 0

	.dwfde $C$DW$CIE, __10msInterruptEvent
;----------------------------------------------------------------------
; 1228 | void _10msInterruptEvent(void) //_10ms É¨Ãè ÊÂ¼þÏìÓ¦                   
; 1231 | //-------- Read rem data form fifo scib---30ms---                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: __10msInterruptEvent          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

__10msInterruptEvent:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1232,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1232 | if(ReadScibTimer)       ReadScibTimer--;                               
;----------------------------------------------------------------------
        MOVW      DP,#_ReadScibTimer    ; [CPU_U] 
        MOV       AL,@_ReadScibTimer    ; [CPU_] |1232| 
        B         $C$L122,EQ            ; [CPU_] |1232| 
        ; branchcc occurs ; [] |1232| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1232,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1233 | else                                                                   
;----------------------------------------------------------------------
        DEC       @_ReadScibTimer       ; [CPU_] |1232| 
        B         $C$L123,UNC           ; [CPU_] |1232| 
        ; branch occurs ; [] |1232| 
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1235,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1235 | ReadScibTimer = 2;      // 20ms                                        
;----------------------------------------------------------------------
        MOVB      @_ReadScibTimer,#2,UNC ; [CPU_] |1235| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1236,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1236 | ReadFlush_scib();       //scib data remain                             
; 1239 | //-----Get char time over check -------------------                    
;----------------------------------------------------------------------
$C$DW$395	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$395, DW_AT_low_pc(0x00)
	.dwattr $C$DW$395, DW_AT_name("_ReadFlush_scib")
	.dwattr $C$DW$395, DW_AT_TI_call

        LCR       #_ReadFlush_scib      ; [CPU_] |1236| 
        ; call occurs [#_ReadFlush_scib] ; [] |1236| 
$C$L123:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1240,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1240 | if(GetCharTimer > 0) GetCharTimer--;  //hpgl½âÂëÊ±ÎÞÊý¾ÝÊ±¼ä           
;----------------------------------------------------------------------
        MOVW      DP,#_GetCharTimer     ; [CPU_U] 
        MOV       AL,@_GetCharTimer     ; [CPU_] |1240| 
        B         $C$L124,LEQ           ; [CPU_] |1240| 
        ; branchcc occurs ; [] |1240| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1240,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1242 | //---- LCD show coordinate-----------                                  
;----------------------------------------------------------------------
        DEC       @_GetCharTimer        ; [CPU_] |1240| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1243,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1243 | FuMoTimer++;  // ¸² Ä¤ ¼Æ Ê±  ,10ms                                    
;----------------------------------------------------------------------
        MOVW      DP,#_FuMoTimer        ; [CPU_U] 
        INC       @_FuMoTimer           ; [CPU_] |1243| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1244,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1244 | PT3Timer++;             // PT3 ¼Æ Ê±,  10ms                            
; 1245 | //      IoPenUpDwon_interrupt(); // ÖÐ¶Ï IO µ÷ÓÃ                       
; 1247 | //------ µ¶ÖÇ ÄÜ ADC ÉÏÉý¿É ÏÂ½µ ¼ÆËã, 10ms Ò»´Î  -------              
; 1248 | //ADC_Aki_UpDown_Cal();  // ¼ÆËã        dtAdc_Aki_10ms £¬ last_Aki_10ms
; 1251 | //------- µ¶ ÖÇ ÄÜ ¶Ï Ïß 100ms------------                             
;----------------------------------------------------------------------
        INC       @_PT3Timer            ; [CPU_] |1244| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1252 | if(Glk_ki_Timer > 0) Glk_ki_Timer--;                                   
;----------------------------------------------------------------------
        MOV       AL,@_Glk_ki_Timer     ; [CPU_] |1252| 
        B         $C$L125,LEQ           ; [CPU_] |1252| 
        ; branchcc occurs ; [] |1252| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1252,column 23,is_stmt,isa 0
        DEC       @_Glk_ki_Timer        ; [CPU_] |1252| 
$C$L125:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1253 | if(Glk_ki_Timer == 1)                                                  
;----------------------------------------------------------------------
        MOV       AL,@_Glk_ki_Timer     ; [CPU_] |1253| 
        CMPB      AL,#1                 ; [CPU_] |1253| 
        B         $C$L126,NEQ           ; [CPU_] |1253| 
        ; branchcc occurs ; [] |1253| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1255,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1255 | if(bThereSensor)        ShowMessageInterrupt("   Ki BREAK ");  // ÓÐ FZ
;     |  °å                                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_bThereSensor     ; [CPU_U] 
        MOV       AL,@_bThereSensor     ; [CPU_] |1255| 
        B         $C$L126,EQ            ; [CPU_] |1255| 
        ; branchcc occurs ; [] |1255| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1255,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1259 | //-------¹ØÎüÆø----------------------                                  
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL4         ; [CPU_U] |1255| 
$C$DW$396	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$396, DW_AT_low_pc(0x00)
	.dwattr $C$DW$396, DW_AT_name("_ShowMessageInterrupt")
	.dwattr $C$DW$396, DW_AT_TI_call

        LCR       #_ShowMessageInterrupt ; [CPU_] |1255| 
        ; call occurs [#_ShowMessageInterrupt] ; [] |1255| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1260 | if(!bXiQitrue)                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_bXiQitrue        ; [CPU_U] 
        MOV       AL,@_bXiQitrue        ; [CPU_] |1260| 
        B         $C$L128,NEQ           ; [CPU_] |1260| 
        ; branchcc occurs ; [] |1260| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1262,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1262 | if(XiQiTime > 0) XiQiTime--;                                           
;----------------------------------------------------------------------
        MOV       AL,@_XiQiTime         ; [CPU_] |1262| 
        B         $C$L127,LEQ           ; [CPU_] |1262| 
        ; branchcc occurs ; [] |1262| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1262,column 20,is_stmt,isa 0
        DEC       @_XiQiTime            ; [CPU_] |1262| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1263,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1263 | if(XiQiTime == 1) bUPBlade3 = 1;        //¹ØÎüÆøÌ§µ¶3,                 
;----------------------------------------------------------------------
        MOV       AL,@_XiQiTime         ; [CPU_] |1263| 
        CMPB      AL,#1                 ; [CPU_] |1263| 
        B         $C$L128,NEQ           ; [CPU_] |1263| 
        ; branchcc occurs ; [] |1263| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1263,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 1267 | //--------- Ë«ºáÁº »¥³âÐÅºÅ ¼ì²âÓÃ --------                            
; 1268 | //MutexSignal_SelfCheck(); // »¥³âÐÅºÅ ¿ª»ú×Ô¼ì                        
;----------------------------------------------------------------------
        MOVB      @_bUPBlade3,#1,UNC    ; [CPU_] |1263| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1270,column 1,is_stmt,isa 0
$C$L128:    
$C$DW$397	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$397, DW_AT_low_pc(0x00)
	.dwattr $C$DW$397, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$394, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$394, DW_AT_TI_end_line(0x4f6)
	.dwattr $C$DW$394, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$394

	.sect	".text"
	.clink
	.global	_xManualPannelFSM

$C$DW$398	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$398, DW_AT_name("xManualPannelFSM")
	.dwattr $C$DW$398, DW_AT_low_pc(_xManualPannelFSM)
	.dwattr $C$DW$398, DW_AT_high_pc(0x00)
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_xManualPannelFSM")
	.dwattr $C$DW$398, DW_AT_external
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$398, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$398, DW_AT_TI_begin_line(0x4f9)
	.dwattr $C$DW$398, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$398, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1274,column 1,is_stmt,address _xManualPannelFSM,isa 0

	.dwfde $C$DW$CIE, _xManualPannelFSM
;----------------------------------------------------------------------
; 1273 | BOOL xManualPannelFSM(void) // ÊÖ²ÙÆ÷ ½ÓÊÕ Êý¾Ý ÏìÓ¦                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xManualPannelFSM             FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_xManualPannelFSM:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1275 | SccPanneltimer = MDelAlarm(SccPanneltimer,SccPanneltimer_callback);    
;----------------------------------------------------------------------
        MOVW      DP,#_SccPanneltimer   ; [CPU_U] 
        MOV       AL,@_SccPanneltimer   ; [CPU_] |1275| 
        MOVL      XAR4,@_SccPanneltimer_callback ; [CPU_] |1275| 
$C$DW$399	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$399, DW_AT_low_pc(0x00)
	.dwattr $C$DW$399, DW_AT_name("_MDelAlarm")
	.dwattr $C$DW$399, DW_AT_TI_call

        LCR       #_MDelAlarm           ; [CPU_] |1275| 
        ; call occurs [#_MDelAlarm] ; [] |1275| 
        MOVW      DP,#_SccPanneltimer   ; [CPU_U] 
        MOV       @_SccPanneltimer,AL   ; [CPU_] |1275| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1276 | SccPanneltimer = MSetAlarm(SccDataScan,7,0,&SccPanneltimer_callback);
;     |  // 7ms ¶¨Ê±                                                           
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1276| 
        MOVL      XAR4,#_SccDataScan    ; [CPU_U] |1276| 
        MOVL      XAR5,#_SccPanneltimer_callback ; [CPU_U] |1276| 
        MOVL      *-SP[2],ACC           ; [CPU_] |1276| 
        MOVB      ACC,#7                ; [CPU_] |1276| 
$C$DW$400	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$400, DW_AT_low_pc(0x00)
	.dwattr $C$DW$400, DW_AT_name("_MSetAlarm")
	.dwattr $C$DW$400, DW_AT_TI_call

        LCR       #_MSetAlarm           ; [CPU_] |1276| 
        ; call occurs [#_MSetAlarm] ; [] |1276| 
        MOVW      DP,#_SccPanneltimer   ; [CPU_U] 
        MOV       @_SccPanneltimer,AL   ; [CPU_] |1276| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1277 | return  TRUE;                                                          
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1277| 
	.dwpsn	file "F:/iECHO_LASER_cut/F2833X-SCI.c",line 1278,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$401	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$401, DW_AT_low_pc(0x00)
	.dwattr $C$DW$401, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$398, DW_AT_TI_end_file("F:/iECHO_LASER_cut/F2833X-SCI.c")
	.dwattr $C$DW$398, DW_AT_TI_end_line(0x4fe)
	.dwattr $C$DW$398, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$398

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	"0x%hX",0
	.align	2
$C$FSL2:	.string	" REV_Ignor ",0
	.align	2
$C$FSL3:	.string	10," FLG_ER:",0
	.align	2
$C$FSL4:	.string	"   Ki BREAK ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_BSP_IntEn
	.global	_OSprintf
	.global	_ShowMessageInterrupt
	.global	_CommandDeal
	.global	_ErrorMessage
	.global	_OSIntExit
	.global	_ssprintf
	.global	_OSIntEnter
	.global	_SendDatasToSCIA_2_interrupt
	.global	_SccDataScan
	.global	_DSP28x_usDelay
	.global	_CPU_SR_Restore
	.global	_bFilehigh
	.global	_bFilehigh_read
	.global	_xMBRTUReceiveFSM
	.global	_MSetAlarm
	.global	_xMBRTUTransmitFSM
	.global	_CPU_SR_Save
	.global	_MDelAlarm
	.global	_HPGLFull
	.global	_MoveQUEDataP
	.global	_sprintf
	.global	_bHPGLFULL
	.global	_GetCharTimer
	.global	_bThereSensor
	.global	_elapsed_time
	.global	_FileBytes_All
	.global	_last_PRD_val
	.global	_Sem_Flg
	.global	_KoryDataFillToXram_2
	.global	_FtoINT
	.global	_OSFlagPost
	.global	_SciaRx_NotFile_cmd
	.global	_ScibRegs
	.global	_ScicRegs
	.global	_SciaRegs
	.global	_SciaRx_interrupt
	.global	_PieCtrlRegs
	.global	FS$$DIV
	.global	_memcpy

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x01)
$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$402, DW_AT_name("ACK1")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$402, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$402, DW_AT_bit_size(0x01)
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$403, DW_AT_name("ACK2")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$403, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$403, DW_AT_bit_size(0x01)
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$404, DW_AT_name("ACK3")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$404, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$404, DW_AT_bit_size(0x01)
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$405, DW_AT_name("ACK4")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$405, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$405, DW_AT_bit_size(0x01)
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$406, DW_AT_name("ACK5")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$406, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$406, DW_AT_bit_size(0x01)
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$407, DW_AT_name("ACK6")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$407, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$407, DW_AT_bit_size(0x01)
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$408, DW_AT_name("ACK7")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$408, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$408, DW_AT_bit_size(0x01)
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$409, DW_AT_name("ACK8")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$409, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$409, DW_AT_bit_size(0x01)
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$410, DW_AT_name("ACK9")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$410, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$410, DW_AT_bit_size(0x01)
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$411, DW_AT_name("ACK10")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$411, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$411, DW_AT_bit_size(0x01)
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$412, DW_AT_name("ACK11")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$412, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$412, DW_AT_bit_size(0x01)
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$413, DW_AT_name("ACK12")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$413, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$413, DW_AT_bit_size(0x01)
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$414, DW_AT_name("rsvd")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$414, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$414, DW_AT_bit_size(0x04)
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20


$C$DW$T$21	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$21, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x01)
$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$415, DW_AT_name("all")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$416, DW_AT_name("bit")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$417, DW_AT_name("ENPIE")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$418, DW_AT_name("PIEVECT")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$418, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$419, DW_AT_name("all")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$420, DW_AT_name("bit")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$421, DW_AT_name("INTx1")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$421, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$421, DW_AT_bit_size(0x01)
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$422, DW_AT_name("INTx2")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$422, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$422, DW_AT_bit_size(0x01)
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$423, DW_AT_name("INTx3")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$424, DW_AT_name("INTx4")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$425, DW_AT_name("INTx5")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$426, DW_AT_name("INTx6")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$426, DW_AT_bit_size(0x01)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$427, DW_AT_name("INTx7")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$427, DW_AT_bit_size(0x01)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$428, DW_AT_name("INTx8")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$428, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$428, DW_AT_bit_size(0x01)
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$429, DW_AT_name("rsvd")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$429, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$429, DW_AT_bit_size(0x08)
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$430, DW_AT_name("all")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$431, DW_AT_name("bit")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$432, DW_AT_name("INTx1")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$432, DW_AT_bit_size(0x01)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$433, DW_AT_name("INTx2")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$433, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$433, DW_AT_bit_size(0x01)
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$434, DW_AT_name("INTx3")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$434, DW_AT_bit_size(0x01)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$435, DW_AT_name("INTx4")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$435, DW_AT_bit_size(0x01)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$436, DW_AT_name("INTx5")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$436, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$436, DW_AT_bit_size(0x01)
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$437, DW_AT_name("INTx6")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$437, DW_AT_bit_size(0x01)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$438, DW_AT_name("INTx7")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$438, DW_AT_bit_size(0x01)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$439, DW_AT_name("INTx8")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$439, DW_AT_bit_size(0x01)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$440, DW_AT_name("rsvd")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$440, DW_AT_bit_size(0x08)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$441, DW_AT_name("all")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$442, DW_AT_name("bit")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x1a)
$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$443, DW_AT_name("PIECTRL")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$444, DW_AT_name("PIEACK")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$445, DW_AT_name("PIEIER1")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$446, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$447, DW_AT_name("PIEIER2")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$448, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$449, DW_AT_name("PIEIER3")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$450, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$451, DW_AT_name("PIEIER4")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$452, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$453, DW_AT_name("PIEIER5")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$454, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$455, DW_AT_name("PIEIER6")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$456, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$457, DW_AT_name("PIEIER7")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$458, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$459, DW_AT_name("PIEIER8")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$460, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$461, DW_AT_name("PIEIER9")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$462, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$463, DW_AT_name("PIEIER10")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$464, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$465, DW_AT_name("PIEIER11")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$466, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$467, DW_AT_name("PIEIER12")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$468, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28

$C$DW$469	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$28)

$C$DW$T$60	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$469)


$C$DW$T$29	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$29, DW_AT_name("SCICCR_BITS")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$470, DW_AT_name("SCICHAR")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_SCICHAR")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$470, DW_AT_bit_size(0x03)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$471, DW_AT_name("ADDRIDLE_MODE")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_ADDRIDLE_MODE")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$471, DW_AT_bit_size(0x01)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$472, DW_AT_name("LOOPBKENA")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_LOOPBKENA")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$473, DW_AT_name("PARITYENA")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_PARITYENA")
	.dwattr $C$DW$473, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$473, DW_AT_bit_size(0x01)
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$474, DW_AT_name("PARITY")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_PARITY")
	.dwattr $C$DW$474, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$474, DW_AT_bit_size(0x01)
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$475, DW_AT_name("STOPBITS")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_STOPBITS")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$476, DW_AT_name("rsvd1")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$476, DW_AT_bit_size(0x08)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$30, DW_AT_name("SCICCR_REG")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$477, DW_AT_name("all")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$478, DW_AT_name("bit")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("SCICTL1_BITS")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$479, DW_AT_name("RXENA")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_RXENA")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$480, DW_AT_name("TXENA")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_TXENA")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$480, DW_AT_bit_size(0x01)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$481, DW_AT_name("SLEEP")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_SLEEP")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$481, DW_AT_bit_size(0x01)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$482, DW_AT_name("TXWAKE")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_TXWAKE")
	.dwattr $C$DW$482, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$482, DW_AT_bit_size(0x01)
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$483, DW_AT_name("rsvd")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$483, DW_AT_bit_size(0x01)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$484, DW_AT_name("SWRESET")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_SWRESET")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$484, DW_AT_bit_size(0x01)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$485, DW_AT_name("RXERRINTENA")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_RXERRINTENA")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$485, DW_AT_bit_size(0x01)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$486, DW_AT_name("rsvd1")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$486, DW_AT_bit_size(0x09)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$32, DW_AT_name("SCICTL1_REG")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$487, DW_AT_name("all")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$488, DW_AT_name("bit")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$33, DW_AT_name("SCICTL2_BITS")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$489, DW_AT_name("TXINTENA")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_TXINTENA")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$490, DW_AT_name("RXBKINTENA")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_RXBKINTENA")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$491, DW_AT_name("rsvd")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$491, DW_AT_bit_size(0x04)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$492, DW_AT_name("TXEMPTY")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_TXEMPTY")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$493, DW_AT_name("TXRDY")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_TXRDY")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$494, DW_AT_name("rsvd1")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$494, DW_AT_bit_size(0x08)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$34, DW_AT_name("SCICTL2_REG")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x01)
$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$495, DW_AT_name("all")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$496, DW_AT_name("bit")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("SCIFFCT_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$497, DW_AT_name("FFTXDLY")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_FFTXDLY")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$497, DW_AT_bit_size(0x08)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$498, DW_AT_name("rsvd")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$498, DW_AT_bit_size(0x05)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$499, DW_AT_name("CDC")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_CDC")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$500, DW_AT_name("ABDCLR")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_ABDCLR")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$501, DW_AT_name("ABD")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_ABD")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$501, DW_AT_bit_size(0x01)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("SCIFFCT_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$502, DW_AT_name("all")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$503, DW_AT_name("bit")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("SCIFFRX_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$504, DW_AT_name("RXFFIL")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_RXFFIL")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$504, DW_AT_bit_size(0x05)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$505, DW_AT_name("RXFFIENA")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_RXFFIENA")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$506, DW_AT_name("RXFFINTCLR")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_RXFFINTCLR")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$507, DW_AT_name("RXFFINT")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_RXFFINT")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$508, DW_AT_name("RXFFST")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_RXFFST")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$508, DW_AT_bit_size(0x05)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$509, DW_AT_name("RXFIFORESET")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_RXFIFORESET")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$510, DW_AT_name("RXFFOVRCLR")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_RXFFOVRCLR")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$511, DW_AT_name("RXFFOVF")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_RXFFOVF")
	.dwattr $C$DW$511, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$511, DW_AT_bit_size(0x01)
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("SCIFFRX_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$512, DW_AT_name("all")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$513, DW_AT_name("bit")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("SCIFFTX_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$514, DW_AT_name("TXFFIL")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_TXFFIL")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$514, DW_AT_bit_size(0x05)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$515, DW_AT_name("TXFFIENA")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_TXFFIENA")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$516, DW_AT_name("TXFFINTCLR")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_TXFFINTCLR")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$517, DW_AT_name("TXFFINT")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_TXFFINT")
	.dwattr $C$DW$517, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$517, DW_AT_bit_size(0x01)
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$518, DW_AT_name("TXFFST")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_TXFFST")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$518, DW_AT_bit_size(0x05)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$519, DW_AT_name("TXFIFOXRESET")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_TXFIFOXRESET")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$520, DW_AT_name("SCIFFENA")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_SCIFFENA")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$521, DW_AT_name("SCIRST")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_SCIRST")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("SCIFFTX_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$522, DW_AT_name("all")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$523, DW_AT_name("bit")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("SCIPRI_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$524, DW_AT_name("rsvd")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$524, DW_AT_bit_size(0x03)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$525, DW_AT_name("FREE")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$526, DW_AT_name("SOFT")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$527, DW_AT_name("rsvd1")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$527, DW_AT_bit_size(0x03)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("SCIPRI_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$528, DW_AT_name("all")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$529, DW_AT_name("bit")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("SCIRXBUF_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$530, DW_AT_name("RXDT")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_RXDT")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$530, DW_AT_bit_size(0x08)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$531, DW_AT_name("rsvd")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$531, DW_AT_bit_size(0x06)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$532, DW_AT_name("SCIFFPE")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_SCIFFPE")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$533, DW_AT_name("SCIFFFE")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_SCIFFFE")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("SCIRXBUF_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$534, DW_AT_name("all")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$535, DW_AT_name("bit")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("SCIRXST_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x01)
$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$536, DW_AT_name("rsvd")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$537, DW_AT_name("RXWAKE")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_RXWAKE")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$538, DW_AT_name("PE")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_PE")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$539, DW_AT_name("OE")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_OE")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$540, DW_AT_name("FE")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_FE")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$541, DW_AT_name("BRKDT")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_BRKDT")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$541, DW_AT_bit_size(0x01)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$542, DW_AT_name("RXRDY")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_RXRDY")
	.dwattr $C$DW$542, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$542, DW_AT_bit_size(0x01)
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$543, DW_AT_name("RXERROR")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_RXERROR")
	.dwattr $C$DW$543, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$543, DW_AT_bit_size(0x01)
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("SCIRXST_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x01)
$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$544, DW_AT_name("all")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$545, DW_AT_name("bit")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("SCI_REGS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x10)
$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$546, DW_AT_name("SCICCR")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_SCICCR")
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$547, DW_AT_name("SCICTL1")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_SCICTL1")
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$548, DW_AT_name("SCIHBAUD")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_SCIHBAUD")
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$549, DW_AT_name("SCILBAUD")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_SCILBAUD")
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$550, DW_AT_name("SCICTL2")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_SCICTL2")
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$551, DW_AT_name("SCIRXST")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_SCIRXST")
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$552, DW_AT_name("SCIRXEMU")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_SCIRXEMU")
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$553, DW_AT_name("SCIRXBUF")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_SCIRXBUF")
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$554, DW_AT_name("rsvd1")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$555, DW_AT_name("SCITXBUF")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_SCITXBUF")
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$556, DW_AT_name("SCIFFTX")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_SCIFFTX")
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$557, DW_AT_name("SCIFFRX")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_SCIFFRX")
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$558, DW_AT_name("SCIFFCT")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_SCIFFCT")
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$559, DW_AT_name("rsvd2")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$560, DW_AT_name("rsvd3")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$561, DW_AT_name("SCIPRI")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_SCIPRI")
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47

$C$DW$562	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$47)

$C$DW$T$75	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$75, DW_AT_type(*$C$DW$562)

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$563	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$2)

$C$DW$T$76	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$76, DW_AT_type(*$C$DW$563)

$C$DW$T$77	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$77, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$T$77, DW_AT_address_class(0x20)


$C$DW$T$87	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$87, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$87

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)

$C$DW$T$89	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$89, DW_AT_name("timeCallback_x")
	.dwattr $C$DW$T$89, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$T$89, DW_AT_language(DW_LANG_C)

$C$DW$T$90	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$90, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$T$90, DW_AT_address_class(0x20)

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

$C$DW$T$116	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$116, DW_AT_name("CPU_INT08U")
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$116, DW_AT_language(DW_LANG_C)

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("INT8U")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$117	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$117, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$117, DW_AT_address_class(0x20)

$C$DW$T$48	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$48, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$48, DW_AT_address_class(0x20)


$C$DW$T$121	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$121, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$121, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$121, DW_AT_byte_size(0x10000)
$C$DW$564	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$564, DW_AT_upper_bound(0xffff)

	.dwendtag $C$DW$T$121


$C$DW$T$122	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$122, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$122, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$122, DW_AT_byte_size(0x136)
$C$DW$565	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$565, DW_AT_upper_bound(0x135)

	.dwendtag $C$DW$T$122

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$123	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$123, DW_AT_name("I16")
	.dwattr $C$DW$T$123, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$123, DW_AT_language(DW_LANG_C)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$83	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$83, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$83, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$83, DW_AT_language(DW_LANG_C)

$C$DW$T$100	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$100, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$100, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$100, DW_AT_language(DW_LANG_C)

$C$DW$T$84	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$84, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$84, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$T$84, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$132	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$132, DW_AT_address_class(0x20)

$C$DW$566	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$10)

$C$DW$T$145	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$145, DW_AT_type(*$C$DW$566)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$146	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$146, DW_AT_name("U16")
	.dwattr $C$DW$T$146, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$146, DW_AT_language(DW_LANG_C)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("Uint16")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$149	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$149, DW_AT_name("I32")
	.dwattr $C$DW$T$149, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$149, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("INT32U")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("OS_FLAGS")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

$C$DW$T$118	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$118, DW_AT_name("U32")
	.dwattr $C$DW$T$118, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$118, DW_AT_language(DW_LANG_C)

$C$DW$T$80	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$80, DW_AT_name("Uint32")
	.dwattr $C$DW$T$80, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$80, DW_AT_language(DW_LANG_C)

$C$DW$T$78	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$78, DW_AT_name("size_t")
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$78, DW_AT_language(DW_LANG_C)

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

$C$DW$T$154	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$154, DW_AT_name("F32")
	.dwattr $C$DW$T$154, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$154, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

$C$DW$T$157	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$157, DW_AT_name("BOOL")
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$157, DW_AT_language(DW_LANG_C)


$C$DW$T$158	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$158, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$T$158, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$158

$C$DW$T$159	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$159, DW_AT_type(*$C$DW$T$158)
	.dwattr $C$DW$T$159, DW_AT_address_class(0x20)

$C$DW$567	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$5)

$C$DW$T$92	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$92, DW_AT_type(*$C$DW$567)

$C$DW$T$93	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$93, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$T$93, DW_AT_address_class(0x20)

$C$DW$T$103	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$103, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$103, DW_AT_address_class(0x20)


$C$DW$T$160	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$160, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$160, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$160, DW_AT_byte_size(0x19a)
$C$DW$568	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$568, DW_AT_upper_bound(0x199)

	.dwendtag $C$DW$T$160


$C$DW$T$161	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$161, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$161, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$161, DW_AT_byte_size(0x136)
$C$DW$569	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$569, DW_AT_upper_bound(0x135)

	.dwendtag $C$DW$T$161


$C$DW$T$162	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$162, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$162, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$162, DW_AT_byte_size(0x1ca)
$C$DW$570	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$570, DW_AT_upper_bound(0x1c9)

	.dwendtag $C$DW$T$162


$C$DW$T$163	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$163, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$163, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$163, DW_AT_byte_size(0x4a)
$C$DW$571	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$571, DW_AT_upper_bound(0x49)

	.dwendtag $C$DW$T$163


$C$DW$T$164	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$164, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$164, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$164, DW_AT_byte_size(0x0f)
$C$DW$572	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$572, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$164


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("_bufferqueue")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x0a)
$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$573, DW_AT_name("cmd")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$574, DW_AT_name("opera")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_opera")
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$575, DW_AT_name("len")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$576, DW_AT_name("Data_l")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_Data_l")
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$577, DW_AT_name("bExpand")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_bExpand")
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$578, DW_AT_name("pExtraStr")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_pExtraStr")
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$579, DW_AT_name("RecBuf")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_RecBuf")
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49

$C$DW$T$50	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$50, DW_AT_name("bufferqueue")
	.dwattr $C$DW$T$50, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$T$50, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x14)
$C$DW$580	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$580, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$51

$C$DW$T$171	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$171, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$T$171, DW_AT_address_class(0x20)


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("_receivebufferqueue")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x16)
$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$581, DW_AT_name("pHead")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_pHead")
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$582, DW_AT_name("pEnd")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_pEnd")
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$583, DW_AT_name("receiveBuf")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_receiveBuf")
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52

$C$DW$T$133	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$133, DW_AT_name("receivebufferqueue")
	.dwattr $C$DW$T$133, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$T$133, DW_AT_language(DW_LANG_C)

$C$DW$T$134	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$134, DW_AT_type(*$C$DW$T$133)
	.dwattr $C$DW$T$134, DW_AT_address_class(0x20)


$C$DW$T$56	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$56, DW_AT_name("os_flag_grp")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x06)
$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$584, DW_AT_name("OSFlagType")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_OSFlagType")
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$585, DW_AT_name("OSFlagWaitList")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_OSFlagWaitList")
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$586, DW_AT_name("OSFlagFlags")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_OSFlagFlags")
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56

$C$DW$T$150	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$150, DW_AT_name("OS_FLAG_GRP")
	.dwattr $C$DW$T$150, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$T$150, DW_AT_language(DW_LANG_C)

$C$DW$T$151	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$151, DW_AT_type(*$C$DW$T$150)
	.dwattr $C$DW$T$151, DW_AT_address_class(0x20)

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

$C$DW$587	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$587, DW_AT_name("AL")
	.dwattr $C$DW$587, DW_AT_location[DW_OP_reg0]

$C$DW$588	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$588, DW_AT_name("AH")
	.dwattr $C$DW$588, DW_AT_location[DW_OP_reg1]

$C$DW$589	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$589, DW_AT_name("PL")
	.dwattr $C$DW$589, DW_AT_location[DW_OP_reg2]

$C$DW$590	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$590, DW_AT_name("PH")
	.dwattr $C$DW$590, DW_AT_location[DW_OP_reg3]

$C$DW$591	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$591, DW_AT_name("SP")
	.dwattr $C$DW$591, DW_AT_location[DW_OP_reg20]

$C$DW$592	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$592, DW_AT_name("XT")
	.dwattr $C$DW$592, DW_AT_location[DW_OP_reg21]

$C$DW$593	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$593, DW_AT_name("T")
	.dwattr $C$DW$593, DW_AT_location[DW_OP_reg22]

$C$DW$594	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$594, DW_AT_name("ST0")
	.dwattr $C$DW$594, DW_AT_location[DW_OP_reg23]

$C$DW$595	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$595, DW_AT_name("ST1")
	.dwattr $C$DW$595, DW_AT_location[DW_OP_reg24]

$C$DW$596	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$596, DW_AT_name("PC")
	.dwattr $C$DW$596, DW_AT_location[DW_OP_reg25]

$C$DW$597	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$597, DW_AT_name("RPC")
	.dwattr $C$DW$597, DW_AT_location[DW_OP_reg26]

$C$DW$598	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$598, DW_AT_name("FP")
	.dwattr $C$DW$598, DW_AT_location[DW_OP_reg28]

$C$DW$599	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$599, DW_AT_name("DP")
	.dwattr $C$DW$599, DW_AT_location[DW_OP_reg29]

$C$DW$600	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$600, DW_AT_name("SXM")
	.dwattr $C$DW$600, DW_AT_location[DW_OP_reg30]

$C$DW$601	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$601, DW_AT_name("PM")
	.dwattr $C$DW$601, DW_AT_location[DW_OP_reg31]

$C$DW$602	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$602, DW_AT_name("OVM")
	.dwattr $C$DW$602, DW_AT_location[DW_OP_regx 0x20]

$C$DW$603	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$603, DW_AT_name("PAGE0")
	.dwattr $C$DW$603, DW_AT_location[DW_OP_regx 0x21]

$C$DW$604	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$604, DW_AT_name("AMODE")
	.dwattr $C$DW$604, DW_AT_location[DW_OP_regx 0x22]

$C$DW$605	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$605, DW_AT_name("INTM")
	.dwattr $C$DW$605, DW_AT_location[DW_OP_regx 0x23]

$C$DW$606	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$606, DW_AT_name("IFR")
	.dwattr $C$DW$606, DW_AT_location[DW_OP_regx 0x24]

$C$DW$607	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$607, DW_AT_name("IER")
	.dwattr $C$DW$607, DW_AT_location[DW_OP_regx 0x25]

$C$DW$608	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$608, DW_AT_name("V")
	.dwattr $C$DW$608, DW_AT_location[DW_OP_regx 0x26]

$C$DW$609	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$609, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$609, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$610	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$610, DW_AT_name("VOL")
	.dwattr $C$DW$610, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$611	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$611, DW_AT_name("AR0")
	.dwattr $C$DW$611, DW_AT_location[DW_OP_reg4]

$C$DW$612	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$612, DW_AT_name("XAR0")
	.dwattr $C$DW$612, DW_AT_location[DW_OP_reg5]

$C$DW$613	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$613, DW_AT_name("AR1")
	.dwattr $C$DW$613, DW_AT_location[DW_OP_reg6]

$C$DW$614	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$614, DW_AT_name("XAR1")
	.dwattr $C$DW$614, DW_AT_location[DW_OP_reg7]

$C$DW$615	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$615, DW_AT_name("AR2")
	.dwattr $C$DW$615, DW_AT_location[DW_OP_reg8]

$C$DW$616	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$616, DW_AT_name("XAR2")
	.dwattr $C$DW$616, DW_AT_location[DW_OP_reg9]

$C$DW$617	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$617, DW_AT_name("AR3")
	.dwattr $C$DW$617, DW_AT_location[DW_OP_reg10]

$C$DW$618	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$618, DW_AT_name("XAR3")
	.dwattr $C$DW$618, DW_AT_location[DW_OP_reg11]

$C$DW$619	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$619, DW_AT_name("AR4")
	.dwattr $C$DW$619, DW_AT_location[DW_OP_reg12]

$C$DW$620	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$620, DW_AT_name("XAR4")
	.dwattr $C$DW$620, DW_AT_location[DW_OP_reg13]

$C$DW$621	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$621, DW_AT_name("AR5")
	.dwattr $C$DW$621, DW_AT_location[DW_OP_reg14]

$C$DW$622	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$622, DW_AT_name("XAR5")
	.dwattr $C$DW$622, DW_AT_location[DW_OP_reg15]

$C$DW$623	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$623, DW_AT_name("AR6")
	.dwattr $C$DW$623, DW_AT_location[DW_OP_reg16]

$C$DW$624	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$624, DW_AT_name("XAR6")
	.dwattr $C$DW$624, DW_AT_location[DW_OP_reg17]

$C$DW$625	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$625, DW_AT_name("AR7")
	.dwattr $C$DW$625, DW_AT_location[DW_OP_reg18]

$C$DW$626	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$626, DW_AT_name("XAR7")
	.dwattr $C$DW$626, DW_AT_location[DW_OP_reg19]

$C$DW$627	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$627, DW_AT_name("R0HL")
	.dwattr $C$DW$627, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$628	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$628, DW_AT_name("R0H")
	.dwattr $C$DW$628, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$629	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$629, DW_AT_name("R1HL")
	.dwattr $C$DW$629, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$630	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$630, DW_AT_name("R1H")
	.dwattr $C$DW$630, DW_AT_location[DW_OP_regx 0x30]

$C$DW$631	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$631, DW_AT_name("R2HL")
	.dwattr $C$DW$631, DW_AT_location[DW_OP_regx 0x33]

$C$DW$632	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$632, DW_AT_name("R2H")
	.dwattr $C$DW$632, DW_AT_location[DW_OP_regx 0x34]

$C$DW$633	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$633, DW_AT_name("R3HL")
	.dwattr $C$DW$633, DW_AT_location[DW_OP_regx 0x37]

$C$DW$634	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$634, DW_AT_name("R3H")
	.dwattr $C$DW$634, DW_AT_location[DW_OP_regx 0x38]

$C$DW$635	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$635, DW_AT_name("R4HL")
	.dwattr $C$DW$635, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$636	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$636, DW_AT_name("R4H")
	.dwattr $C$DW$636, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$637	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$637, DW_AT_name("R5HL")
	.dwattr $C$DW$637, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$638	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$638, DW_AT_name("R5H")
	.dwattr $C$DW$638, DW_AT_location[DW_OP_regx 0x40]

$C$DW$639	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$639, DW_AT_name("R6HL")
	.dwattr $C$DW$639, DW_AT_location[DW_OP_regx 0x43]

$C$DW$640	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$640, DW_AT_name("R6H")
	.dwattr $C$DW$640, DW_AT_location[DW_OP_regx 0x44]

$C$DW$641	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$641, DW_AT_name("R7HL")
	.dwattr $C$DW$641, DW_AT_location[DW_OP_regx 0x47]

$C$DW$642	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$642, DW_AT_name("R7H")
	.dwattr $C$DW$642, DW_AT_location[DW_OP_regx 0x48]

$C$DW$643	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$643, DW_AT_name("RBL")
	.dwattr $C$DW$643, DW_AT_location[DW_OP_regx 0x49]

$C$DW$644	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$644, DW_AT_name("RB")
	.dwattr $C$DW$644, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$645	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$645, DW_AT_name("STFL")
	.dwattr $C$DW$645, DW_AT_location[DW_OP_regx 0x27]

$C$DW$646	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$646, DW_AT_name("STF")
	.dwattr $C$DW$646, DW_AT_location[DW_OP_regx 0x28]

$C$DW$647	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$647, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$647, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

