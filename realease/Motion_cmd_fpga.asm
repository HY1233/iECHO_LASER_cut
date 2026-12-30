;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bSetSP2OUT3+0,32
	.bits	0,16			; _bSetSP2OUT3 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_BadFpgaRead+0,32
	.bits	0,16			; _BadFpgaRead @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_logicXYcnt+0,32
	.bits	0,16			; _logicXYcnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bReadFpga+0,32
	.bits	0,16			; _bReadFpga @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bCloseSP2OUT3+0,32
	.bits	0,16			; _bCloseSP2OUT3 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_PenUpDownTimer+0,32
	.bits	10,16			; _PenUpDownTimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_WFpgaCnt+0,32
	.bits	0,16			; _WFpgaCnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bFileCutting+0,32
	.bits	0,16			; _bFileCutting @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	__10msCnt+0,32
	.bits	0,16			; __10msCnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bNoReadFpga+0,32
	.bits	0,16			; _bNoReadFpga @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bLineWangZhen+0,32
	.bits	0,16			; _bLineWangZhen @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bSetFpga+0,32
	.bits	0,16			; _bSetFpga @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bRangeOver+0,32
	.bits	0,16			; _bRangeOver @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ix+0,32
	.bits	0,16			; _ix @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ij+0,32
	.bits	0,16			; _ij @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_FPGA_data1+0,32
	.bits	0,16			; _FPGA_data1 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_FPGA_data2+0,32
	.bits	0,16			; _FPGA_data2 @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_FPGA_Move_Speed+0,32
	.bits	1000,32			; _FPGA_Move_Speed @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_FlyEncoderVal+0,32
	.bits	0,32			; _FlyEncoderVal @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_PenDown_Distance+0,32
	.bits	0,32			; _PenDown_Distance @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_PreJiaReTime+0,32
	.bits	0,32			; _PreJiaReTime @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_MotionTime+0,32
	.xfloat	$strtod("0x0p+0")		; _MotionTime @ 0

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_1,16
	.field  	_FLAG_OLSx+0,32
	.bits	0,16			; _FLAG_OLSx[0] @ 0
	.bits	0,16			; _FLAG_OLSx[1] @ 16
	.bits	0,16			; _FLAG_OLSx[2] @ 32
$C$IR_1:	.set	3

	.sect	".cinit"
	.align	1
	.field  	-$C$IR_2,16
	.field  	_TestData+0,32
	.bits	255,16			; _TestData[0] @ 0
	.bits	255,16			; _TestData[1] @ 16
	.bits	255,16			; _TestData[2] @ 32
	.bits	255,16			; _TestData[3] @ 48
	.bits	255,16			; _TestData[4] @ 64
$C$IR_2:	.set	5


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("ClearAllMotorAlarm")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_ClearAllMotorAlarm")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
	.dwendtag $C$DW$1


$C$DW$2	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$2, DW_AT_name("SciaTimeoverChk")
	.dwattr $C$DW$2, DW_AT_TI_symbol_name("_SciaTimeoverChk")
	.dwattr $C$DW$2, DW_AT_declaration
	.dwattr $C$DW$2, DW_AT_external
	.dwendtag $C$DW$2


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("_10msInterruptEvent")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("__10msInterruptEvent")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
	.dwendtag $C$DW$3


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("OSIntExit")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_OSIntExit")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
	.dwendtag $C$DW$4


$C$DW$5	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$5, DW_AT_name("OSIntEnter")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_OSIntEnter")
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external
	.dwendtag $C$DW$5


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("ScibSendDataInInterrupt")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$164)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("printf")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$164)

	.dwendtag $C$DW$8


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$167)

	.dwendtag $C$DW$10


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$45)

	.dwendtag $C$DW$12


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$148)

	.dwendtag $C$DW$14


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("ClearCmd")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_ClearCmd")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
$C$DW$17	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$155)

	.dwendtag $C$DW$16


$C$DW$18	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$18, DW_AT_name("DELAY_US")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_DELAY_US")
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external
$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$13)

	.dwendtag $C$DW$18


$C$DW$20	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$20, DW_AT_name("RestorepHead")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_RestorepHead")
	.dwattr $C$DW$20, DW_AT_declaration
	.dwattr $C$DW$20, DW_AT_external
$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$155)

$C$DW$22	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$20


$C$DW$23	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$23, DW_AT_name("WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external
$C$DW$24	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$11)

	.dwendtag $C$DW$23


$C$DW$25	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$25, DW_AT_name("ShowMessageInterrupt")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_ShowMessageInterrupt")
	.dwattr $C$DW$25, DW_AT_declaration
	.dwattr $C$DW$25, DW_AT_external
$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$172)

	.dwendtag $C$DW$25

$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("ctrbit")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_ctrbit")
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$194)
	.dwattr $C$DW$27, DW_AT_declaration
	.dwattr $C$DW$27, DW_AT_external


$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("AlarmScan")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_AlarmScan")
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external
	.dwendtag $C$DW$28


$C$DW$29	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$29, DW_AT_name("ErrorChkSave")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_ErrorChkSave")
	.dwattr $C$DW$29, DW_AT_declaration
	.dwattr $C$DW$29, DW_AT_external
$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$29

	.global	_FpgaReadErrorCnt
_FpgaReadErrorCnt:	.usect	".ebss",1,1,0
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("FpgaReadErrorCnt")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_FpgaReadErrorCnt")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_addr _FpgaReadErrorCnt]
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_external

	.global	_bSetSP2OUT3
_bSetSP2OUT3:	.usect	".ebss",1,1,0
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("bSetSP2OUT3")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_bSetSP2OUT3")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_addr _bSetSP2OUT3]
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_external

	.global	_bFpgaFull
_bFpgaFull:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("bFpgaFull")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_bFpgaFull")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _bFpgaFull]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$195)
	.dwattr $C$DW$33, DW_AT_external

	.global	_BadFpgaWrite
_BadFpgaWrite:	.usect	".ebss",1,1,0
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("BadFpgaWrite")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_BadFpgaWrite")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_addr _BadFpgaWrite]
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$195)
	.dwattr $C$DW$34, DW_AT_external

	.global	_BadFpgaRead
_BadFpgaRead:	.usect	".ebss",1,1,0
$C$DW$35	.dwtag  DW_TAG_variable
	.dwattr $C$DW$35, DW_AT_name("BadFpgaRead")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_BadFpgaRead")
	.dwattr $C$DW$35, DW_AT_location[DW_OP_addr _BadFpgaRead]
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$195)
	.dwattr $C$DW$35, DW_AT_external

$C$DW$36	.dwtag  DW_TAG_variable
	.dwattr $C$DW$36, DW_AT_name("LaserVel")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_LaserVel")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external

	.global	_logicXYcnt
_logicXYcnt:	.usect	".ebss",1,1,0
$C$DW$37	.dwtag  DW_TAG_variable
	.dwattr $C$DW$37, DW_AT_name("logicXYcnt")
	.dwattr $C$DW$37, DW_AT_TI_symbol_name("_logicXYcnt")
	.dwattr $C$DW$37, DW_AT_location[DW_OP_addr _logicXYcnt]
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$37, DW_AT_external

	.global	_bReadFpga
_bReadFpga:	.usect	".ebss",1,1,0
$C$DW$38	.dwtag  DW_TAG_variable
	.dwattr $C$DW$38, DW_AT_name("bReadFpga")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_bReadFpga")
	.dwattr $C$DW$38, DW_AT_location[DW_OP_addr _bReadFpga]
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$38, DW_AT_external

$C$DW$39	.dwtag  DW_TAG_variable
	.dwattr $C$DW$39, DW_AT_name("Fpga_YCoor")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_Fpga_YCoor")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external

$C$DW$40	.dwtag  DW_TAG_variable
	.dwattr $C$DW$40, DW_AT_name("Fpga_XCoor")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_Fpga_XCoor")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external

	.global	_FpgaWriteErrorCnt
_FpgaWriteErrorCnt:	.usect	".ebss",1,1,0
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("FpgaWriteErrorCnt")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_FpgaWriteErrorCnt")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_addr _FpgaWriteErrorCnt]
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$41, DW_AT_external

	.global	_NoFpgaINTtime
_NoFpgaINTtime:	.usect	".ebss",1,1,0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("NoFpgaINTtime")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_NoFpgaINTtime")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _NoFpgaINTtime]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$195)
	.dwattr $C$DW$42, DW_AT_external

	.global	_bCloseSP2OUT3
_bCloseSP2OUT3:	.usect	".ebss",1,1,0
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("bCloseSP2OUT3")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_bCloseSP2OUT3")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _bCloseSP2OUT3]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$43, DW_AT_external

	.global	_PenUpDownTimer
_PenUpDownTimer:	.usect	".ebss",1,1,0
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("PenUpDownTimer")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_PenUpDownTimer")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_addr _PenUpDownTimer]
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$44, DW_AT_external

$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("CoorSendCnt")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_CoorSendCnt")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external

	.global	_WFpgaCnt
_WFpgaCnt:	.usect	".ebss",1,1,0
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("WFpgaCnt")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_WFpgaCnt")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _WFpgaCnt]
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$46, DW_AT_external

$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("bPenDown_100ms")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_bPenDown_100ms")
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$47, DW_AT_declaration
	.dwattr $C$DW$47, DW_AT_external

	.global	_bFileCutting
_bFileCutting:	.usect	".ebss",1,1,0
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("bFileCutting")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_bFileCutting")
	.dwattr $C$DW$48, DW_AT_location[DW_OP_addr _bFileCutting]
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_external

$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("LaserPwr")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_LaserPwr")
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$49, DW_AT_declaration
	.dwattr $C$DW$49, DW_AT_external

	.global	__10msCnt
__10msCnt:	.usect	".ebss",1,1,0
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("_10msCnt")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("__10msCnt")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_addr __10msCnt]
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$50, DW_AT_external

$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("bLaserOn")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_bLaserOn")
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$51, DW_AT_declaration
	.dwattr $C$DW$51, DW_AT_external

	.global	_bNoReadFpga
_bNoReadFpga:	.usect	".ebss",1,1,0
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("bNoReadFpga")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_bNoReadFpga")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _bNoReadFpga]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$52, DW_AT_external

	.global	_bLineWangZhen
_bLineWangZhen:	.usect	".ebss",1,1,0
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("bLineWangZhen")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_bLineWangZhen")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _bLineWangZhen]
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$53, DW_AT_external

	.global	_bSetFpga
_bSetFpga:	.usect	".ebss",1,1,0
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("bSetFpga")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_bSetFpga")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_addr _bSetFpga]
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$54, DW_AT_external

	.global	_EOTHighCheckTimer
_EOTHighCheckTimer:	.usect	".ebss",1,1,0
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("EOTHighCheckTimer")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_EOTHighCheckTimer")
	.dwattr $C$DW$55, DW_AT_location[DW_OP_addr _EOTHighCheckTimer]
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_external


$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("SetSem_Flg")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_SetSem_Flg")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$56, DW_AT_declaration
	.dwattr $C$DW$56, DW_AT_external
$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$58)

	.dwendtag $C$DW$56


$C$DW$58	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$58, DW_AT_name("SetWangZhenFlag")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_SetWangZhenFlag")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external
	.dwendtag $C$DW$58


$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("ReadOut")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_ReadOut")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$59, DW_AT_declaration
	.dwattr $C$DW$59, DW_AT_external
$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$155)

	.dwendtag $C$DW$59

	.global	_bRangeOver
_bRangeOver:	.usect	".ebss",1,1,0
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("bRangeOver")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_bRangeOver")
	.dwattr $C$DW$61, DW_AT_location[DW_OP_addr _bRangeOver]
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$61, DW_AT_external


$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external
	.dwendtag $C$DW$62


$C$DW$63	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$63, DW_AT_name("ReadFlush_scic")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_ReadFlush_scic")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$63, DW_AT_declaration
	.dwattr $C$DW$63, DW_AT_external
	.dwendtag $C$DW$63


$C$DW$64	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$64, DW_AT_name("GetQueueLength")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_GetQueueLength")
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$64, DW_AT_declaration
	.dwattr $C$DW$64, DW_AT_external
	.dwendtag $C$DW$64


$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("canRxHandler")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_canRxHandler")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$65, DW_AT_declaration
	.dwattr $C$DW$65, DW_AT_external
$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$65

	.global	_ix
_ix:	.usect	".ebss",1,1,0
$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("ix")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_ix")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_addr _ix]
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$67, DW_AT_external

	.global	_ij
_ij:	.usect	".ebss",1,1,0
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("ij")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_ij")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_addr _ij]
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$68, DW_AT_external

	.global	_FPGA_data1
_FPGA_data1:	.usect	".ebss",1,1,0
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("FPGA_data1")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_FPGA_data1")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_addr _FPGA_data1]
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$69, DW_AT_external

	.global	_FPGA_data2
_FPGA_data2:	.usect	".ebss",1,1,0
$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("FPGA_data2")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_FPGA_data2")
	.dwattr $C$DW$70, DW_AT_location[DW_OP_addr _FPGA_data2]
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$70, DW_AT_external

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("bSignWait")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_bSignWait")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external

$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("GalvoBoth")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_GalvoBoth")
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$72, DW_AT_declaration
	.dwattr $C$DW$72, DW_AT_external

	.global	_FPGA_Move_Speed
_FPGA_Move_Speed:	.usect	".ebss",2,1,1
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("FPGA_Move_Speed")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_FPGA_Move_Speed")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_addr _FPGA_Move_Speed]
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$73, DW_AT_external

	.global	_FlyEncoderVal
_FlyEncoderVal:	.usect	".ebss",2,1,1
$C$DW$74	.dwtag  DW_TAG_variable
	.dwattr $C$DW$74, DW_AT_name("FlyEncoderVal")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_FlyEncoderVal")
	.dwattr $C$DW$74, DW_AT_location[DW_OP_addr _FlyEncoderVal]
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$74, DW_AT_external

$C$DW$75	.dwtag  DW_TAG_variable
	.dwattr $C$DW$75, DW_AT_name("CutTimerCnt")
	.dwattr $C$DW$75, DW_AT_TI_symbol_name("_CutTimerCnt")
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$75, DW_AT_declaration
	.dwattr $C$DW$75, DW_AT_external

$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("GalvoW")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_GalvoW")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external

$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("GalvoX")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_GalvoX")
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$77, DW_AT_declaration
	.dwattr $C$DW$77, DW_AT_external

	.global	_Encoder4_last
_Encoder4_last:	.usect	".ebss",2,1,1
$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("Encoder4_last")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_Encoder4_last")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_addr _Encoder4_last]
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$78, DW_AT_external

	.global	_Encoder3_last
_Encoder3_last:	.usect	".ebss",2,1,1
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("Encoder3_last")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_Encoder3_last")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_addr _Encoder3_last]
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$79, DW_AT_external

	.global	_Encoder6_last
_Encoder6_last:	.usect	".ebss",2,1,1
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("Encoder6_last")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_Encoder6_last")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_addr _Encoder6_last]
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$80, DW_AT_external

	.global	_Encoder1_last
_Encoder1_last:	.usect	".ebss",2,1,1
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("Encoder1_last")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_Encoder1_last")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_addr _Encoder1_last]
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$81, DW_AT_external


$C$DW$82	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$82, DW_AT_name("GetpHead")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_GetpHead")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$155)
	.dwattr $C$DW$82, DW_AT_declaration
	.dwattr $C$DW$82, DW_AT_external
	.dwendtag $C$DW$82

	.global	_Encoder5_last
_Encoder5_last:	.usect	".ebss",2,1,1
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("Encoder5_last")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_Encoder5_last")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_addr _Encoder5_last]
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$83, DW_AT_external

	.global	_Encoder2_last
_Encoder2_last:	.usect	".ebss",2,1,1
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("Encoder2_last")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_Encoder2_last")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_addr _Encoder2_last]
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$232)
	.dwattr $C$DW$84, DW_AT_external

_MotionDistance_old:	.usect	".ebss",2,1,1
$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("MotionDistance_old")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_MotionDistance_old")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$239)
	.dwattr $C$DW$85, DW_AT_location[DW_OP_addr _MotionDistance_old]

_MotionTime_old:	.usect	".ebss",2,1,1
$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("MotionTime_old")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_MotionTime_old")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$239)
	.dwattr $C$DW$86, DW_AT_location[DW_OP_addr _MotionTime_old]

$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("MotionDistance")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_MotionDistance")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$87, DW_AT_declaration
	.dwattr $C$DW$87, DW_AT_external

	.global	_PenDown_Distance
_PenDown_Distance:	.usect	".ebss",2,1,1
$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("PenDown_Distance")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_PenDown_Distance")
	.dwattr $C$DW$88, DW_AT_location[DW_OP_addr _PenDown_Distance]
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$88, DW_AT_external

	.global	_PreJiaReTime
_PreJiaReTime:	.usect	".ebss",2,1,1
$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("PreJiaReTime")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_PreJiaReTime")
	.dwattr $C$DW$89, DW_AT_location[DW_OP_addr _PreJiaReTime]
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$89, DW_AT_external

	.global	_MotionTime
_MotionTime:	.usect	".ebss",2,1,1
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("MotionTime")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_MotionTime")
	.dwattr $C$DW$90, DW_AT_location[DW_OP_addr _MotionTime]
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$239)
	.dwattr $C$DW$90, DW_AT_external

	.global	_FLAG_OLSx
_FLAG_OLSx:	.usect	".ebss",3,1,0
$C$DW$91	.dwtag  DW_TAG_variable
	.dwattr $C$DW$91, DW_AT_name("FLAG_OLSx")
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_FLAG_OLSx")
	.dwattr $C$DW$91, DW_AT_location[DW_OP_addr _FLAG_OLSx]
	.dwattr $C$DW$91, DW_AT_type(*$C$DW$T$196)
	.dwattr $C$DW$91, DW_AT_external

	.sect	".econst:.string:_$P$T5$6"
	.clink
	.align	1
_$P$T5$6:
	.bits	68,16			; _$P$T5$6[0] @ 0
	.bits	87,16			; _$P$T5$6[1] @ 16
	.bits	101,16			; _$P$T5$6[2] @ 32
	.bits	114,16			; _$P$T5$6[3] @ 48
	.bits	114,16			; _$P$T5$6[4] @ 64
	.bits	32,16			; _$P$T5$6[5] @ 80
	.bits	0,16			; _$P$T5$6[6] @ 96
	.space	16

$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("$P$T5$6")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_$P$T5$6")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$241)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_addr _$P$T5$6]

	.sect	".econst:.string:_$P$T3$4"
	.clink
	.align	1
_$P$T3$4:
	.bits	82,16			; _$P$T3$4[0] @ 0
	.bits	101,16			; _$P$T3$4[1] @ 16
	.bits	114,16			; _$P$T3$4[2] @ 32
	.bits	114,16			; _$P$T3$4[3] @ 48
	.bits	32,16			; _$P$T3$4[4] @ 64
	.bits	0,16			; _$P$T3$4[5] @ 80
	.space	32

$C$DW$93	.dwtag  DW_TAG_variable
	.dwattr $C$DW$93, DW_AT_name("$P$T3$4")
	.dwattr $C$DW$93, DW_AT_TI_symbol_name("_$P$T3$4")
	.dwattr $C$DW$93, DW_AT_type(*$C$DW$T$241)
	.dwattr $C$DW$93, DW_AT_location[DW_OP_addr _$P$T3$4]

	.sect	".econst:.string:_$P$T2$3"
	.clink
	.align	1
_$P$T2$3:
	.bits	82,16			; _$P$T2$3[0] @ 0
	.bits	101,16			; _$P$T2$3[1] @ 16
	.bits	67,16			; _$P$T2$3[2] @ 32
	.bits	114,16			; _$P$T2$3[3] @ 48
	.bits	99,16			; _$P$T2$3[4] @ 64
	.bits	32,16			; _$P$T2$3[5] @ 80
	.bits	0,16			; _$P$T2$3[6] @ 96
	.space	16

$C$DW$94	.dwtag  DW_TAG_variable
	.dwattr $C$DW$94, DW_AT_name("$P$T2$3")
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_$P$T2$3")
	.dwattr $C$DW$94, DW_AT_type(*$C$DW$T$241)
	.dwattr $C$DW$94, DW_AT_location[DW_OP_addr _$P$T2$3]

	.sect	".econst:.string:_$P$T0$1"
	.clink
	.align	1
_$P$T0$1:
	.bits	83,16			; _$P$T0$1[0] @ 0
	.bits	121,16			; _$P$T0$1[1] @ 16
	.bits	110,16			; _$P$T0$1[2] @ 32
	.bits	70,16			; _$P$T0$1[3] @ 48
	.bits	112,16			; _$P$T0$1[4] @ 64
	.bits	87,16			; _$P$T0$1[5] @ 80
	.bits	114,16			; _$P$T0$1[6] @ 96
	.bits	32,16			; _$P$T0$1[7] @ 112
	.bits	0,16			; _$P$T0$1[8] @ 128

$C$DW$95	.dwtag  DW_TAG_variable
	.dwattr $C$DW$95, DW_AT_name("$P$T0$1")
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_$P$T0$1")
	.dwattr $C$DW$95, DW_AT_type(*$C$DW$T$240)
	.dwattr $C$DW$95, DW_AT_location[DW_OP_addr _$P$T0$1]

	.sect	".econst:.string:_$P$T1$2"
	.clink
	.align	1
_$P$T1$2:
	.bits	83,16			; _$P$T1$2[0] @ 0
	.bits	121,16			; _$P$T1$2[1] @ 16
	.bits	110,16			; _$P$T1$2[2] @ 32
	.bits	70,16			; _$P$T1$2[3] @ 48
	.bits	112,16			; _$P$T1$2[4] @ 64
	.bits	82,16			; _$P$T1$2[5] @ 80
	.bits	100,16			; _$P$T1$2[6] @ 96
	.bits	32,16			; _$P$T1$2[7] @ 112
	.bits	0,16			; _$P$T1$2[8] @ 128

$C$DW$96	.dwtag  DW_TAG_variable
	.dwattr $C$DW$96, DW_AT_name("$P$T1$2")
	.dwattr $C$DW$96, DW_AT_TI_symbol_name("_$P$T1$2")
	.dwattr $C$DW$96, DW_AT_type(*$C$DW$T$240)
	.dwattr $C$DW$96, DW_AT_location[DW_OP_addr _$P$T1$2]

	.sect	".econst:.string:_$P$T4$5"
	.clink
	.align	1
_$P$T4$5:
	.bits	73,16			; _$P$T4$5[0] @ 0
	.bits	110,16			; _$P$T4$5[1] @ 16
	.bits	105,16			; _$P$T4$5[2] @ 32
	.bits	70,16			; _$P$T4$5[3] @ 48
	.bits	112,16			; _$P$T4$5[4] @ 64
	.bits	103,16			; _$P$T4$5[5] @ 80
	.bits	97,16			; _$P$T4$5[6] @ 96
	.bits	69,16			; _$P$T4$5[7] @ 112
	.bits	114,16			; _$P$T4$5[8] @ 128
	.bits	114,16			; _$P$T4$5[9] @ 144
	.bits	32,16			; _$P$T4$5[10] @ 160
	.bits	0,16			; _$P$T4$5[11] @ 176

$C$DW$97	.dwtag  DW_TAG_variable
	.dwattr $C$DW$97, DW_AT_name("$P$T4$5")
	.dwattr $C$DW$97, DW_AT_TI_symbol_name("_$P$T4$5")
	.dwattr $C$DW$97, DW_AT_type(*$C$DW$T$242)
	.dwattr $C$DW$97, DW_AT_location[DW_OP_addr _$P$T4$5]

	.global	_TestData
_TestData:	.usect	".ebss",15,1,0
$C$DW$98	.dwtag  DW_TAG_variable
	.dwattr $C$DW$98, DW_AT_name("TestData")
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_TestData")
	.dwattr $C$DW$98, DW_AT_location[DW_OP_addr _TestData]
	.dwattr $C$DW$98, DW_AT_type(*$C$DW$T$213)
	.dwattr $C$DW$98, DW_AT_external

$C$DW$99	.dwtag  DW_TAG_variable
	.dwattr $C$DW$99, DW_AT_name("SpiaRegs")
	.dwattr $C$DW$99, DW_AT_TI_symbol_name("_SpiaRegs")
	.dwattr $C$DW$99, DW_AT_type(*$C$DW$T$146)
	.dwattr $C$DW$99, DW_AT_declaration
	.dwattr $C$DW$99, DW_AT_external

	.global	_DspIOBlock
_DspIOBlock:	.usect	".ebss",20,1,0
$C$DW$100	.dwtag  DW_TAG_variable
	.dwattr $C$DW$100, DW_AT_name("DspIOBlock")
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_DspIOBlock")
	.dwattr $C$DW$100, DW_AT_location[DW_OP_addr _DspIOBlock]
	.dwattr $C$DW$100, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$100, DW_AT_external

$C$DW$101	.dwtag  DW_TAG_variable
	.dwattr $C$DW$101, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$141)
	.dwattr $C$DW$101, DW_AT_declaration
	.dwattr $C$DW$101, DW_AT_external

$C$DW$102	.dwtag  DW_TAG_variable
	.dwattr $C$DW$102, DW_AT_name("GpioDataRegs")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_GpioDataRegs")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$131)
	.dwattr $C$DW$102, DW_AT_declaration
	.dwattr $C$DW$102, DW_AT_external

	.global	_FpgaDataBlock
_FpgaDataBlock:	.usect	".ebss",36,1,1
$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("FpgaDataBlock")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_FpgaDataBlock")
	.dwattr $C$DW$103, DW_AT_location[DW_OP_addr _FpgaDataBlock]
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$103, DW_AT_external

$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("MotionVarBlock")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_MotionVarBlock")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$132)
	.dwattr $C$DW$104, DW_AT_declaration
	.dwattr $C$DW$104, DW_AT_external

	.global	_TxBufferInInterrupt
_TxBufferInInterrupt:	.usect	".ebss",200,1,0
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("TxBufferInInterrupt")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_TxBufferInInterrupt")
	.dwattr $C$DW$105, DW_AT_location[DW_OP_addr _TxBufferInInterrupt]
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$243)
	.dwattr $C$DW$105, DW_AT_external

	.global	_CRC16Table
	.sect	"Table_data"
	.align	1
_CRC16Table:
	.bits	0,16			; _CRC16Table[0] @ 0
	.bits	4129,16			; _CRC16Table[1] @ 16
	.bits	8258,16			; _CRC16Table[2] @ 32
	.bits	12387,16			; _CRC16Table[3] @ 48
	.bits	16516,16			; _CRC16Table[4] @ 64
	.bits	20645,16			; _CRC16Table[5] @ 80
	.bits	24774,16			; _CRC16Table[6] @ 96
	.bits	28903,16			; _CRC16Table[7] @ 112
	.bits	33032,16			; _CRC16Table[8] @ 128
	.bits	37161,16			; _CRC16Table[9] @ 144
	.bits	41290,16			; _CRC16Table[10] @ 160
	.bits	45419,16			; _CRC16Table[11] @ 176
	.bits	49548,16			; _CRC16Table[12] @ 192
	.bits	53677,16			; _CRC16Table[13] @ 208
	.bits	57806,16			; _CRC16Table[14] @ 224
	.bits	61935,16			; _CRC16Table[15] @ 240
	.bits	4657,16			; _CRC16Table[16] @ 256
	.bits	528,16			; _CRC16Table[17] @ 272
	.bits	12915,16			; _CRC16Table[18] @ 288
	.bits	8786,16			; _CRC16Table[19] @ 304
	.bits	21173,16			; _CRC16Table[20] @ 320
	.bits	17044,16			; _CRC16Table[21] @ 336
	.bits	29431,16			; _CRC16Table[22] @ 352
	.bits	25302,16			; _CRC16Table[23] @ 368
	.bits	37689,16			; _CRC16Table[24] @ 384
	.bits	33560,16			; _CRC16Table[25] @ 400
	.bits	45947,16			; _CRC16Table[26] @ 416
	.bits	41818,16			; _CRC16Table[27] @ 432
	.bits	54205,16			; _CRC16Table[28] @ 448
	.bits	50076,16			; _CRC16Table[29] @ 464
	.bits	62463,16			; _CRC16Table[30] @ 480
	.bits	58334,16			; _CRC16Table[31] @ 496
	.bits	9314,16			; _CRC16Table[32] @ 512
	.bits	13379,16			; _CRC16Table[33] @ 528
	.bits	1056,16			; _CRC16Table[34] @ 544
	.bits	5121,16			; _CRC16Table[35] @ 560
	.bits	25830,16			; _CRC16Table[36] @ 576
	.bits	29895,16			; _CRC16Table[37] @ 592
	.bits	17572,16			; _CRC16Table[38] @ 608
	.bits	21637,16			; _CRC16Table[39] @ 624
	.bits	42346,16			; _CRC16Table[40] @ 640
	.bits	46411,16			; _CRC16Table[41] @ 656
	.bits	34088,16			; _CRC16Table[42] @ 672
	.bits	38153,16			; _CRC16Table[43] @ 688
	.bits	58862,16			; _CRC16Table[44] @ 704
	.bits	62927,16			; _CRC16Table[45] @ 720
	.bits	50604,16			; _CRC16Table[46] @ 736
	.bits	54669,16			; _CRC16Table[47] @ 752
	.bits	13907,16			; _CRC16Table[48] @ 768
	.bits	9842,16			; _CRC16Table[49] @ 784
	.bits	5649,16			; _CRC16Table[50] @ 800
	.bits	1584,16			; _CRC16Table[51] @ 816
	.bits	30423,16			; _CRC16Table[52] @ 832
	.bits	26358,16			; _CRC16Table[53] @ 848
	.bits	22165,16			; _CRC16Table[54] @ 864
	.bits	18100,16			; _CRC16Table[55] @ 880
	.bits	46939,16			; _CRC16Table[56] @ 896
	.bits	42874,16			; _CRC16Table[57] @ 912
	.bits	38681,16			; _CRC16Table[58] @ 928
	.bits	34616,16			; _CRC16Table[59] @ 944
	.bits	63455,16			; _CRC16Table[60] @ 960
	.bits	59390,16			; _CRC16Table[61] @ 976
	.bits	55197,16			; _CRC16Table[62] @ 992
	.bits	51132,16			; _CRC16Table[63] @ 1008
	.bits	18628,16			; _CRC16Table[64] @ 1024
	.bits	22757,16			; _CRC16Table[65] @ 1040
	.bits	26758,16			; _CRC16Table[66] @ 1056
	.bits	30887,16			; _CRC16Table[67] @ 1072
	.bits	2112,16			; _CRC16Table[68] @ 1088
	.bits	6241,16			; _CRC16Table[69] @ 1104
	.bits	10242,16			; _CRC16Table[70] @ 1120
	.bits	14371,16			; _CRC16Table[71] @ 1136
	.bits	51660,16			; _CRC16Table[72] @ 1152
	.bits	55789,16			; _CRC16Table[73] @ 1168
	.bits	59790,16			; _CRC16Table[74] @ 1184
	.bits	63919,16			; _CRC16Table[75] @ 1200
	.bits	35144,16			; _CRC16Table[76] @ 1216
	.bits	39273,16			; _CRC16Table[77] @ 1232
	.bits	43274,16			; _CRC16Table[78] @ 1248
	.bits	47403,16			; _CRC16Table[79] @ 1264
	.bits	23285,16			; _CRC16Table[80] @ 1280
	.bits	19156,16			; _CRC16Table[81] @ 1296
	.bits	31415,16			; _CRC16Table[82] @ 1312
	.bits	27286,16			; _CRC16Table[83] @ 1328
	.bits	6769,16			; _CRC16Table[84] @ 1344
	.bits	2640,16			; _CRC16Table[85] @ 1360
	.bits	14899,16			; _CRC16Table[86] @ 1376
	.bits	10770,16			; _CRC16Table[87] @ 1392
	.bits	56317,16			; _CRC16Table[88] @ 1408
	.bits	52188,16			; _CRC16Table[89] @ 1424
	.bits	64447,16			; _CRC16Table[90] @ 1440
	.bits	60318,16			; _CRC16Table[91] @ 1456
	.bits	39801,16			; _CRC16Table[92] @ 1472
	.bits	35672,16			; _CRC16Table[93] @ 1488
	.bits	47931,16			; _CRC16Table[94] @ 1504
	.bits	43802,16			; _CRC16Table[95] @ 1520
	.bits	27814,16			; _CRC16Table[96] @ 1536
	.bits	31879,16			; _CRC16Table[97] @ 1552
	.bits	19684,16			; _CRC16Table[98] @ 1568
	.bits	23749,16			; _CRC16Table[99] @ 1584
	.bits	11298,16			; _CRC16Table[100] @ 1600
	.bits	15363,16			; _CRC16Table[101] @ 1616
	.bits	3168,16			; _CRC16Table[102] @ 1632
	.bits	7233,16			; _CRC16Table[103] @ 1648
	.bits	60846,16			; _CRC16Table[104] @ 1664
	.bits	64911,16			; _CRC16Table[105] @ 1680
	.bits	52716,16			; _CRC16Table[106] @ 1696
	.bits	56781,16			; _CRC16Table[107] @ 1712
	.bits	44330,16			; _CRC16Table[108] @ 1728
	.bits	48395,16			; _CRC16Table[109] @ 1744
	.bits	36200,16			; _CRC16Table[110] @ 1760
	.bits	40265,16			; _CRC16Table[111] @ 1776
	.bits	32407,16			; _CRC16Table[112] @ 1792
	.bits	28342,16			; _CRC16Table[113] @ 1808
	.bits	24277,16			; _CRC16Table[114] @ 1824
	.bits	20212,16			; _CRC16Table[115] @ 1840
	.bits	15891,16			; _CRC16Table[116] @ 1856
	.bits	11826,16			; _CRC16Table[117] @ 1872
	.bits	7761,16			; _CRC16Table[118] @ 1888
	.bits	3696,16			; _CRC16Table[119] @ 1904
	.bits	65439,16			; _CRC16Table[120] @ 1920
	.bits	61374,16			; _CRC16Table[121] @ 1936
	.bits	57309,16			; _CRC16Table[122] @ 1952
	.bits	53244,16			; _CRC16Table[123] @ 1968
	.bits	48923,16			; _CRC16Table[124] @ 1984
	.bits	44858,16			; _CRC16Table[125] @ 2000
	.bits	40793,16			; _CRC16Table[126] @ 2016
	.bits	36728,16			; _CRC16Table[127] @ 2032
	.bits	37256,16			; _CRC16Table[128] @ 2048
	.bits	33193,16			; _CRC16Table[129] @ 2064
	.bits	45514,16			; _CRC16Table[130] @ 2080
	.bits	41451,16			; _CRC16Table[131] @ 2096
	.bits	53516,16			; _CRC16Table[132] @ 2112
	.bits	49453,16			; _CRC16Table[133] @ 2128
	.bits	61774,16			; _CRC16Table[134] @ 2144
	.bits	57711,16			; _CRC16Table[135] @ 2160
	.bits	4224,16			; _CRC16Table[136] @ 2176
	.bits	161,16			; _CRC16Table[137] @ 2192
	.bits	12482,16			; _CRC16Table[138] @ 2208
	.bits	8419,16			; _CRC16Table[139] @ 2224
	.bits	20484,16			; _CRC16Table[140] @ 2240
	.bits	16421,16			; _CRC16Table[141] @ 2256
	.bits	28742,16			; _CRC16Table[142] @ 2272
	.bits	24679,16			; _CRC16Table[143] @ 2288
	.bits	33721,16			; _CRC16Table[144] @ 2304
	.bits	37784,16			; _CRC16Table[145] @ 2320
	.bits	41979,16			; _CRC16Table[146] @ 2336
	.bits	46042,16			; _CRC16Table[147] @ 2352
	.bits	49981,16			; _CRC16Table[148] @ 2368
	.bits	54044,16			; _CRC16Table[149] @ 2384
	.bits	58239,16			; _CRC16Table[150] @ 2400
	.bits	62302,16			; _CRC16Table[151] @ 2416
	.bits	689,16			; _CRC16Table[152] @ 2432
	.bits	4752,16			; _CRC16Table[153] @ 2448
	.bits	8947,16			; _CRC16Table[154] @ 2464
	.bits	13010,16			; _CRC16Table[155] @ 2480
	.bits	16949,16			; _CRC16Table[156] @ 2496
	.bits	21012,16			; _CRC16Table[157] @ 2512
	.bits	25207,16			; _CRC16Table[158] @ 2528
	.bits	29270,16			; _CRC16Table[159] @ 2544
	.bits	46570,16			; _CRC16Table[160] @ 2560
	.bits	42443,16			; _CRC16Table[161] @ 2576
	.bits	38312,16			; _CRC16Table[162] @ 2592
	.bits	34185,16			; _CRC16Table[163] @ 2608
	.bits	62830,16			; _CRC16Table[164] @ 2624
	.bits	58703,16			; _CRC16Table[165] @ 2640
	.bits	54572,16			; _CRC16Table[166] @ 2656
	.bits	50445,16			; _CRC16Table[167] @ 2672
	.bits	13538,16			; _CRC16Table[168] @ 2688
	.bits	9411,16			; _CRC16Table[169] @ 2704
	.bits	5280,16			; _CRC16Table[170] @ 2720
	.bits	1153,16			; _CRC16Table[171] @ 2736
	.bits	29798,16			; _CRC16Table[172] @ 2752
	.bits	25671,16			; _CRC16Table[173] @ 2768
	.bits	21540,16			; _CRC16Table[174] @ 2784
	.bits	17413,16			; _CRC16Table[175] @ 2800
	.bits	42971,16			; _CRC16Table[176] @ 2816
	.bits	47098,16			; _CRC16Table[177] @ 2832
	.bits	34713,16			; _CRC16Table[178] @ 2848
	.bits	38840,16			; _CRC16Table[179] @ 2864
	.bits	59231,16			; _CRC16Table[180] @ 2880
	.bits	63358,16			; _CRC16Table[181] @ 2896
	.bits	50973,16			; _CRC16Table[182] @ 2912
	.bits	55100,16			; _CRC16Table[183] @ 2928
	.bits	9939,16			; _CRC16Table[184] @ 2944
	.bits	14066,16			; _CRC16Table[185] @ 2960
	.bits	1681,16			; _CRC16Table[186] @ 2976
	.bits	5808,16			; _CRC16Table[187] @ 2992
	.bits	26199,16			; _CRC16Table[188] @ 3008
	.bits	30326,16			; _CRC16Table[189] @ 3024
	.bits	17941,16			; _CRC16Table[190] @ 3040
	.bits	22068,16			; _CRC16Table[191] @ 3056
	.bits	55628,16			; _CRC16Table[192] @ 3072
	.bits	51565,16			; _CRC16Table[193] @ 3088
	.bits	63758,16			; _CRC16Table[194] @ 3104
	.bits	59695,16			; _CRC16Table[195] @ 3120
	.bits	39368,16			; _CRC16Table[196] @ 3136
	.bits	35305,16			; _CRC16Table[197] @ 3152
	.bits	47498,16			; _CRC16Table[198] @ 3168
	.bits	43435,16			; _CRC16Table[199] @ 3184
	.bits	22596,16			; _CRC16Table[200] @ 3200
	.bits	18533,16			; _CRC16Table[201] @ 3216
	.bits	30726,16			; _CRC16Table[202] @ 3232
	.bits	26663,16			; _CRC16Table[203] @ 3248
	.bits	6336,16			; _CRC16Table[204] @ 3264
	.bits	2273,16			; _CRC16Table[205] @ 3280
	.bits	14466,16			; _CRC16Table[206] @ 3296
	.bits	10403,16			; _CRC16Table[207] @ 3312
	.bits	52093,16			; _CRC16Table[208] @ 3328
	.bits	56156,16			; _CRC16Table[209] @ 3344
	.bits	60223,16			; _CRC16Table[210] @ 3360
	.bits	64286,16			; _CRC16Table[211] @ 3376
	.bits	35833,16			; _CRC16Table[212] @ 3392
	.bits	39896,16			; _CRC16Table[213] @ 3408
	.bits	43963,16			; _CRC16Table[214] @ 3424
	.bits	48026,16			; _CRC16Table[215] @ 3440
	.bits	19061,16			; _CRC16Table[216] @ 3456
	.bits	23124,16			; _CRC16Table[217] @ 3472
	.bits	27191,16			; _CRC16Table[218] @ 3488
	.bits	31254,16			; _CRC16Table[219] @ 3504
	.bits	2801,16			; _CRC16Table[220] @ 3520
	.bits	6864,16			; _CRC16Table[221] @ 3536
	.bits	10931,16			; _CRC16Table[222] @ 3552
	.bits	14994,16			; _CRC16Table[223] @ 3568
	.bits	64814,16			; _CRC16Table[224] @ 3584
	.bits	60687,16			; _CRC16Table[225] @ 3600
	.bits	56684,16			; _CRC16Table[226] @ 3616
	.bits	52557,16			; _CRC16Table[227] @ 3632
	.bits	48554,16			; _CRC16Table[228] @ 3648
	.bits	44427,16			; _CRC16Table[229] @ 3664
	.bits	40424,16			; _CRC16Table[230] @ 3680
	.bits	36297,16			; _CRC16Table[231] @ 3696
	.bits	31782,16			; _CRC16Table[232] @ 3712
	.bits	27655,16			; _CRC16Table[233] @ 3728
	.bits	23652,16			; _CRC16Table[234] @ 3744
	.bits	19525,16			; _CRC16Table[235] @ 3760
	.bits	15522,16			; _CRC16Table[236] @ 3776
	.bits	11395,16			; _CRC16Table[237] @ 3792
	.bits	7392,16			; _CRC16Table[238] @ 3808
	.bits	3265,16			; _CRC16Table[239] @ 3824
	.bits	61215,16			; _CRC16Table[240] @ 3840
	.bits	65342,16			; _CRC16Table[241] @ 3856
	.bits	53085,16			; _CRC16Table[242] @ 3872
	.bits	57212,16			; _CRC16Table[243] @ 3888
	.bits	44955,16			; _CRC16Table[244] @ 3904
	.bits	49082,16			; _CRC16Table[245] @ 3920
	.bits	36825,16			; _CRC16Table[246] @ 3936
	.bits	40952,16			; _CRC16Table[247] @ 3952
	.bits	28183,16			; _CRC16Table[248] @ 3968
	.bits	32310,16			; _CRC16Table[249] @ 3984
	.bits	20053,16			; _CRC16Table[250] @ 4000
	.bits	24180,16			; _CRC16Table[251] @ 4016
	.bits	11923,16			; _CRC16Table[252] @ 4032
	.bits	16050,16			; _CRC16Table[253] @ 4048
	.bits	3793,16			; _CRC16Table[254] @ 4064
	.bits	7920,16			; _CRC16Table[255] @ 4080

$C$DW$106	.dwtag  DW_TAG_variable
	.dwattr $C$DW$106, DW_AT_name("CRC16Table")
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_CRC16Table")
	.dwattr $C$DW$106, DW_AT_location[DW_OP_addr _CRC16Table]
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$221)
	.dwattr $C$DW$106, DW_AT_external

$C$DW$107	.dwtag  DW_TAG_variable
	.dwattr $C$DW$107, DW_AT_name("LogicDataXY")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_LogicDataXY")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$235)
	.dwattr $C$DW$107, DW_AT_declaration
	.dwattr $C$DW$107, DW_AT_external

$C$DW$108	.dwtag  DW_TAG_variable
	.dwattr $C$DW$108, DW_AT_name("LogicData")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_LogicData")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$198)
	.dwattr $C$DW$108, DW_AT_declaration
	.dwattr $C$DW$108, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/Motion_cmd_fpga.if F:/iECHO_LASER_cut/realease/Motion_cmd_fpga.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\286082 
	.sect	".text"
	.clink
	.global	_ReadDspIO

$C$DW$109	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$109, DW_AT_name("ReadDspIO")
	.dwattr $C$DW$109, DW_AT_low_pc(_ReadDspIO)
	.dwattr $C$DW$109, DW_AT_high_pc(0x00)
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_ReadDspIO")
	.dwattr $C$DW$109, DW_AT_external
	.dwattr $C$DW$109, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$109, DW_AT_TI_begin_line(0x67)
	.dwattr $C$DW$109, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$109, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 104,column 1,is_stmt,address _ReadDspIO,isa 0

	.dwfde $C$DW$CIE, _ReadDspIO
;----------------------------------------------------------------------
; 103 | void ReadDspIO(void)                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadDspIO                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ReadDspIO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 105 | DspIOBlock.X005 =XO5;   // µ¶ 4 , GLK Îª Ñ¹ÁÏÅÌ                        
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x1000 ; [CPU_] |105| 
        MOVW      DP,#_DspIOBlock       ; [CPU_U] 
        LSR       AL,12                 ; [CPU_] |105| 
        MOV       @_DspIOBlock,AL       ; [CPU_] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | DspIOBlock.X006 =XO6;  //ºì¹â                                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x2000 ; [CPU_] |106| 
        MOVW      DP,#_DspIOBlock+1     ; [CPU_U] 
        LSR       AL,13                 ; [CPU_] |106| 
        MOV       @_DspIOBlock+1,AL     ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | DspIOBlock.X007 =XO7;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x4000 ; [CPU_] |107| 
        MOVW      DP,#_DspIOBlock+2     ; [CPU_U] 
        LSR       AL,14                 ; [CPU_] |107| 
        MOV       @_DspIOBlock+2,AL     ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 108,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | DspIOBlock.X008 =XO8;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        AND       AL,@_GpioDataRegs,#0x8000 ; [CPU_] |108| 
        MOVW      DP,#_DspIOBlock+3     ; [CPU_U] 
        LSR       AL,15                 ; [CPU_] |108| 
        MOV       @_DspIOBlock+3,AL     ; [CPU_] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 109,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | DspIOBlock.X009 =XO9;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        MOV       AL,@_GpioDataRegs+1   ; [CPU_] |109| 
        MOVW      DP,#_DspIOBlock+4     ; [CPU_U] 
        ANDB      AL,#0x01              ; [CPU_] |109| 
        MOV       @_DspIOBlock+4,AL     ; [CPU_] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | DspIOBlock.X010 =XO10;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+1,#0x0002 ; [CPU_] |110| 
        MOVW      DP,#_DspIOBlock+5     ; [CPU_U] 
        LSR       AL,1                  ; [CPU_] |110| 
        MOV       @_DspIOBlock+5,AL     ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 111,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | DspIOBlock.X011 =XO11;  // CANRXA, ÒÔÇ° SPI_SSB , SPI_SSB=XO24 = XO12  
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+1,#0x0004 ; [CPU_] |111| 
        MOVW      DP,#_DspIOBlock+6     ; [CPU_U] 
        LSR       AL,2                  ; [CPU_] |111| 
        MOV       @_DspIOBlock+6,AL     ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | DspIOBlock.X012 =XO12;  // CANTXA, ÒÔÇ° MOTOR_SELECTOR  »úÍ·ÇÐ»» , XO23
;     |  = XO11                                                                
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+1,#0x0008 ; [CPU_] |112| 
        MOVW      DP,#_DspIOBlock+7     ; [CPU_U] 
        LSR       AL,3                  ; [CPU_] |112| 
        MOV       @_DspIOBlock+7,AL     ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 113,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | DspIOBlock.X013 =XO13;  // XO13 DSP ¾ÍÐ÷ÐÅºÅ                           
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+1,#0x0010 ; [CPU_] |113| 
        MOVW      DP,#_DspIOBlock+8     ; [CPU_U] 
        LSR       AL,4                  ; [CPU_] |113| 
        MOV       @_DspIOBlock+8,AL     ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 114,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | DspIOBlock.X014 =XO14;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+1   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+1,#0x0020 ; [CPU_] |114| 
        MOVW      DP,#_DspIOBlock+9     ; [CPU_U] 
        LSR       AL,5                  ; [CPU_] |114| 
        MOV       @_DspIOBlock+9,AL     ; [CPU_] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 115,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | DspIOBlock.X015 =XO15;  //EK V µç»úÓë X1 Á¬¶¯                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x0002 ; [CPU_] |115| 
        MOVW      DP,#_DspIOBlock+10    ; [CPU_U] 
        LSR       AL,1                  ; [CPU_] |115| 
        MOV       @_DspIOBlock+10,AL    ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 116,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | DspIOBlock.X016 =XO16;  //×ßÁÏ¸¨Öúµç»ú                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x0004 ; [CPU_] |116| 
        MOVW      DP,#_DspIOBlock+11    ; [CPU_U] 
        LSR       AL,2                  ; [CPU_] |116| 
        MOV       @_DspIOBlock+11,AL    ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 117,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | DspIOBlock.X017 =XO17;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x0008 ; [CPU_] |117| 
        MOVW      DP,#_DspIOBlock+12    ; [CPU_U] 
        LSR       AL,3                  ; [CPU_] |117| 
        MOV       @_DspIOBlock+12,AL    ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | DspIOBlock.X018 =XO18;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x0010 ; [CPU_] |118| 
        MOVW      DP,#_DspIOBlock+13    ; [CPU_U] 
        LSR       AL,4                  ; [CPU_] |118| 
        MOV       @_DspIOBlock+13,AL    ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 119,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | DspIOBlock.X019 =XO19;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x0020 ; [CPU_] |119| 
        MOVW      DP,#_DspIOBlock+14    ; [CPU_U] 
        LSR       AL,5                  ; [CPU_] |119| 
        MOV       @_DspIOBlock+14,AL    ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 120,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | DspIOBlock.X020 =XO20;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+9,#0x2000 ; [CPU_] |120| 
        MOVW      DP,#_DspIOBlock+15    ; [CPU_U] 
        LSR       AL,13                 ; [CPU_] |120| 
        MOV       @_DspIOBlock+15,AL    ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | DspIOBlock.X021 =XO21;  // GPIO34,  Ó°Ïì·ÂÕæ,                          
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+8   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+8,#0x0004 ; [CPU_] |121| 
        MOVW      DP,#_DspIOBlock+16    ; [CPU_U] 
        LSR       AL,2                  ; [CPU_] |121| 
        MOV       @_DspIOBlock+16,AL    ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 122,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | DspIOBlock.X022 =XO22;  // ÔÙ¸²Ä¤                                      
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        MOV       AL,@_GpioDataRegs+9   ; [CPU_] |122| 
        MOVW      DP,#_DspIOBlock+17    ; [CPU_U] 
        ANDB      AL,#0x01              ; [CPU_] |122| 
        MOV       @_DspIOBlock+17,AL    ; [CPU_] |122| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 123,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | DspIOBlock.X023 =XO23;  // new GPIO36 XO11 145                         
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+8   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+8,#0x0010 ; [CPU_] |123| 
        MOVW      DP,#_DspIOBlock+18    ; [CPU_U] 
        LSR       AL,4                  ; [CPU_] |123| 
        MOV       @_DspIOBlock+18,AL    ; [CPU_] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 124,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 124 | DspIOBlock.X024 =XO24;  // new GPIO35 XO12 148                         
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+8   ; [CPU_U] 
        AND       AL,@_GpioDataRegs+8,#0x0008 ; [CPU_] |124| 
        MOVW      DP,#_DspIOBlock+19    ; [CPU_U] 
        LSR       AL,3                  ; [CPU_] |124| 
        MOV       @_DspIOBlock+19,AL    ; [CPU_] |124| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 126,column 1,is_stmt,isa 0
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$109, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$109, DW_AT_TI_end_line(0x7e)
	.dwattr $C$DW$109, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$109

	.sect	".text"
	.clink
	.global	_WriteDspIO

$C$DW$111	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$111, DW_AT_name("WriteDspIO")
	.dwattr $C$DW$111, DW_AT_low_pc(_WriteDspIO)
	.dwattr $C$DW$111, DW_AT_high_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_WriteDspIO")
	.dwattr $C$DW$111, DW_AT_external
	.dwattr $C$DW$111, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$111, DW_AT_TI_begin_line(0x82)
	.dwattr $C$DW$111, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$111, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 131,column 1,is_stmt,address _WriteDspIO,isa 0

	.dwfde $C$DW$CIE, _WriteDspIO
;----------------------------------------------------------------------
; 130 | void WriteDspIO(void)                                                  
; 132 | U32 iodata,temp,setbitdata;                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _WriteDspIO                   FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_WriteDspIO:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$112	.dwtag  DW_TAG_variable
	.dwattr $C$DW$112, DW_AT_name("iodata")
	.dwattr $C$DW$112, DW_AT_TI_symbol_name("_iodata")
	.dwattr $C$DW$112, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$112, DW_AT_location[DW_OP_breg20 -2]

$C$DW$113	.dwtag  DW_TAG_variable
	.dwattr $C$DW$113, DW_AT_name("temp")
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$113, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$113, DW_AT_location[DW_OP_breg20 -4]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | iodata = GpioDataRegs.GPADAT.all;  // 0 -- 11 bits is input, bit12-->bi
;     | t21 Çå 0                                                               
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        MOVL      ACC,@_GpioDataRegs    ; [CPU_] |134| 
        MOVL      *-SP[2],ACC           ; [CPU_] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 135 | iodata &= 0xFFC00FFF;   //bit12~bit21 Çå0, ((u32)(~0x3FF)<<12);  //0,1,
;     | 2,3,4,5,6,7 is input;8=CANBTX,9=PWM,10=CANBRX,11=SDO,12->21 is output, 
;     | bit22,23=Txb,Rxb, 24,25,26,27 EEPROM, 28,29--dsp_Rxa,Txa,30,31--ADDr18,
;     | 17                                                                     
;----------------------------------------------------------------------
        AND       *-SP[2],#4095         ; [CPU_] |135| 
        MOV       AL,*-SP[1]            ; [CPU_] |135| 
        AND       AL,#65472             ; [CPU_] |135| 
        MOV       *-SP[1],AL            ; [CPU_] |135| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 136,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 136 | temp = 0;                                                              
; 137 |                                                  // (1L<<0)  ¶Ôµ¶Æ÷ is
;     | input                                                                  
; 138 |                                                  // (1L<<1)  Õñ¶¯µ¶¹ÊÕÏ
;     | ¼ì²â is input                                                          
; 139 |                                                  // (1L<<2)  ÕÏ°­Îï¼ì²â
;     | ¿Ú is input                                                            
; 140 |                                                  // (1L<<3)  ¹âÏË,×Ô¶¯²
;     | âÊÔÂäµ¶¸ß¶È (ÖÐ¶Ï·¨), BK3¶Ôµ¶Îª²éÑ¯·¨is input                          
; 141 |                                                  // (1L<<4)  ÔÝÍ£¼ü (Ò²
;     | ¿ÉÒÔÊÇ×Ô¶¯Éè±¸ÉÏµÄ¿ØÖÆÐÅºÅ ,Í£Ö¹ÐÅºÅ(¸ßµçÆ½Í£Ö¹) is input              
; 142 |                                                  // (1L<<5)  ×Ô¶¯ÇÐ¸îÆô
;     | ¶¯ÐÅºÅ (XKÊ¹ÓÃ), ±ØÐëÔÚ×Ô¶¯×´Ì¬ÏÂ²ÅÓÐÐ§ ,¸´Î»ºóÎªÊÖ¶¯×´Ì¬is input      
; 143 |                                                  // (1L<<6)  ¿ÉÖØ¶¨Òå¼ü
;     | Öµ,Ä¬ÈÏÑ¹ÁÏÆø¸×ÂäÏÂ is input                                           
; 144 |                                                  // (1L<<7)   »ú Í· ¼ì
;     | ²â                                                                     
; 145 |                                                  // (1L<<8)  CANTXB(P96
;     | _92) //bit25=0 Ê±SPI_SDO (GPIO8),¾É°åÓÃis input                        
; 146 |                                                  // (1L<<9)   GLK--Õñ¶¯
;     | µ¶ËÙ(PWM)Êä³ö¿Ú(P96_94) is input                                       
; 147 |                                                  // (1L<<10) CANRXB(P96
;     | _96)---P96_96ÒÔºóÐü¿Õ is input                                         
; 148 |                                                  // (1L<<11) SPI_SDO,V2
;     | .0Ö÷°åÎª¿Õ½Å, V2.1¼°ÒÔºóÎª P96_92½Å,ÒÔÇ°µÄ SP_SDOµÄ¹Ü½Å is input       
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |136| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |136| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | if(DspIOBlock.X005) temp |= (1L<<12);   //12 µ¶4 »ò ÎüÆø »ò Ñ¹ÁÏÅÌ     
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock       ; [CPU_U] 
        MOV       AH,@_DspIOBlock       ; [CPU_] |149| 
        B         $C$L1,EQ              ; [CPU_] |149| 
        ; branchcc occurs ; [] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 149,column 22,is_stmt,isa 0
        OR        *-SP[4],#4096         ; [CPU_] |149| 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 150,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 150 | if(DspIOBlock.X006) temp |= (1L<<13);   //13 ºì¹â                      
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+1     ; [CPU_] |150| 
        B         $C$L2,EQ              ; [CPU_] |150| 
        ; branchcc occurs ; [] |150| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 150,column 22,is_stmt,isa 0
        OR        *-SP[4],#8192         ; [CPU_] |150| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | if(DspIOBlock.X007) temp |= (1L<<14);   //14 ·´´µ                      
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+2     ; [CPU_] |151| 
        B         $C$L3,EQ              ; [CPU_] |151| 
        ; branchcc occurs ; [] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 151,column 22,is_stmt,isa 0
        OR        *-SP[4],#16384        ; [CPU_] |151| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | if(DspIOBlock.X008) temp |= (1L<<15);   //15----SPI_CLK                
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+3     ; [CPU_] |152| 
        B         $C$L4,EQ              ; [CPU_] |152| 
        ; branchcc occurs ; [] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 152,column 22,is_stmt,isa 0
        OR        *-SP[4],#32768        ; [CPU_] |152| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | if(DspIOBlock.X009) temp |= (1L<<16);   //16----SPI_SDA                
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+4     ; [CPU_] |153| 
        B         $C$L5,EQ              ; [CPU_] |153| 
        ; branchcc occurs ; [] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 153,column 22,is_stmt,isa 0
        OR        *-SP[3],#1            ; [CPU_] |153| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | if(DspIOBlock.X010) temp |= (1L<<17);   //17 Õñ¶¯µ¶¿ªÆô                
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+5     ; [CPU_] |154| 
        B         $C$L6,EQ              ; [CPU_] |154| 
        ; branchcc occurs ; [] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 154,column 22,is_stmt,isa 0
        OR        *-SP[3],#2            ; [CPU_] |154| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 155,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | if(DspIOBlock.X011) temp |= (1L<<18);   //18----CANRXA, old is SPI_SSB 
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+6     ; [CPU_] |155| 
        B         $C$L7,EQ              ; [CPU_] |155| 
        ; branchcc occurs ; [] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 155,column 22,is_stmt,isa 0
        OR        *-SP[3],#4            ; [CPU_] |155| 
$C$L7:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 156,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 156 | if(DspIOBlock.X012) temp |= (1L<<19);   //19----CANTXA, old is Head sel
;     | ect                                                                    
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+7     ; [CPU_] |156| 
        B         $C$L8,EQ              ; [CPU_] |156| 
        ; branchcc occurs ; [] |156| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 156,column 22,is_stmt,isa 0
        OR        *-SP[3],#8            ; [CPU_] |156| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | if(DspIOBlock.X013) temp |= (1L<<20);   //20 24vµçÔ´¿ØÖÆ               
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+8     ; [CPU_] |157| 
        B         $C$L9,EQ              ; [CPU_] |157| 
        ; branchcc occurs ; [] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 157,column 22,is_stmt,isa 0
        OR        *-SP[3],#16           ; [CPU_] |157| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 158,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 158 | if(DspIOBlock.X014) temp |= (1L<<21);   //21 ÇÐ¸îÍê³ÉÐÅºÅ              
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+9     ; [CPU_] |158| 
        B         $C$L10,EQ             ; [CPU_] |158| 
        ; branchcc occurs ; [] |158| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 158,column 22,is_stmt,isa 0
        OR        *-SP[3],#32           ; [CPU_] |158| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 159,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 159 | iodata |= temp;                                                        
;----------------------------------------------------------------------
        MOV       AH,*-SP[2]            ; [CPU_] 
        OR        AL,*-SP[3]            ; [CPU_] |159| 
        OR        AH,*-SP[4]            ; [CPU_] |159| 
        MOV       *-SP[2],AH            ; [CPU_] |159| 
        MOV       *-SP[1],AL            ; [CPU_] |159| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 160,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 160 | GpioDataRegs.GPADAT.all = iodata;                                      
; 162 | // bit32(0)--Green led, bit33(1) red led, bit34(2)--¸¨ÖúËÍÁÏ·½Ïò, bit35
;     | (3)---»» XO11, bit36(4)--»» XO12                                       
; 163 | // bit37--Xram CE,bit38--Xram WE,bit39~bit47: Xram ADDR16,0,1,2,3,4,5,7
; 164 | // bit48(16)×ßÁÏ Ã«Õ±ËÍÁÏ¾ÀÆ«; bit49(17)Îü³¾Æ÷(ÊÖ¶¯), Glk--->±ùÇ¹; bit5
;     | 0(18)---×ßÁÏ¸¨Öúµç»ú                                                   
; 165 | // bit51(19)---Ñ¹ÁÏµç´Å·§;     bit52(20)--Ö÷¶¯ÂÖµ¶,Æø¶¯Õñ¶¯ ,GLK×ê¿×Ðý×
;     | ª, bit53(21)---Æø±Ã¿ª ¹Ø                                               
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs     ; [CPU_U] 
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        MOVL      @_GpioDataRegs,ACC    ; [CPU_] |160| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 166,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | iodata = GpioDataRegs.GPBDAT.all;                                      
; 167 | // Éú³É Çå 0 Î»                                                        
; 168 | setbitdata =(1L<<02)|                                                  
; 169 |                         (1L<<03)|                                      
; 170 |                         (1L<<04)|                                      
; 171 |                         (1L<<16)|                                      
; 172 |                         (1L<<17)|                                      
; 173 |                         (1L<<18)|                                      
; 174 |                         (1L<<19)|                                      
; 175 |                         (1L<<20)|                                      
; 176 |                         (1L<<21)|                                      
; 177 |                         (1L<<29);                                      
; 178 | // Çå 0                                                                
;----------------------------------------------------------------------
        MOVL      ACC,@_GpioDataRegs+8  ; [CPU_] |166| 
        MOVL      *-SP[2],ACC           ; [CPU_] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 179,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 179 | temp = 0;                                                              
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |179| 
        MOVL      *-SP[4],XAR6          ; [CPU_] |179| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 180,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | iodata &= (~setbitdata); // Çå 0 ÐèÒªµÄÎ»                              
; 181 |                                                   //(1L<<00) 0-----Gree
;     | n led                                                                  
; 182 |                                                   //(1L<<01) 1-----red
;     | led                                                                    
;----------------------------------------------------------------------
        MOV       AL,#28                ; [CPU_] |180| 
        MOV       AH,#8255              ; [CPU_] |180| 
        NOT       ACC                   ; [CPU_] |180| 
        MOVL      P,ACC                 ; [CPU_] |180| 
        MOV       AL,*-SP[2]            ; [CPU_] |180| 
        AND       AL,PL                 ; [CPU_] |180| 
        MOV       *-SP[2],AL            ; [CPU_] |180| 
        MOV       AL,*-SP[1]            ; [CPU_] |180| 
        AND       AL,PH                 ; [CPU_] |180| 
        MOV       *-SP[1],AL            ; [CPU_] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 183,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 183 | if(DspIOBlock.X021) temp |= (1L<<02);  // ×ß ÁÏ ¸¨ Öú µç »ú            
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+16    ; [CPU_U] 
        MOV       AH,@_DspIOBlock+16    ; [CPU_] |183| 
        B         $C$L11,EQ             ; [CPU_] |183| 
        ; branchcc occurs ; [] |183| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 183,column 22,is_stmt,isa 0
        MOV       AH,*-SP[4]            ; [CPU_] 
        ORB       AH,#0x04              ; [CPU_] |183| 
        MOV       *-SP[4],AH            ; [CPU_] |183| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 184,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 184 | if(DspIOBlock.X024) temp |= (1L<<03);  // XO12 GPIO35  --OUT24, new Hea
;     | d select                                                               
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+19    ; [CPU_] |184| 
        B         $C$L12,EQ             ; [CPU_] |184| 
        ; branchcc occurs ; [] |184| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 184,column 22,is_stmt,isa 0
        MOV       AH,*-SP[4]            ; [CPU_] 
        ORB       AH,#0x08              ; [CPU_] |184| 
        MOV       *-SP[4],AH            ; [CPU_] |184| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 185,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 185 | if(DspIOBlock.X023) temp |= (1L<<04);  // X011 GPIO36  new SSB         
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+18    ; [CPU_] |185| 
        B         $C$L13,EQ             ; [CPU_] |185| 
        ; branchcc occurs ; [] |185| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 185,column 22,is_stmt,isa 0
        MOV       AH,*-SP[4]            ; [CPU_] 
        ORB       AH,#0x10              ; [CPU_] |185| 
        MOV       *-SP[4],AH            ; [CPU_] |185| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 186,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 186 | if(DspIOBlock.X022) temp |= (1L<<16);   //XO22 ×ßÁÏ Ã«Õ±ËÍÁÏ¾ÀÆ«¡£ SK,B
;     | K,TKÕñ¶¯µ¶½µËÙ£¬ GLK---ÔÙ¸²Ä¤                                          
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+17    ; [CPU_] |186| 
        B         $C$L14,EQ             ; [CPU_] |186| 
        ; branchcc occurs ; [] |186| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 186,column 22,is_stmt,isa 0
        OR        *-SP[3],#1            ; [CPU_] |186| 
$C$L14:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 187,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 187 | if(DspIOBlock.X015) temp |= (1L<<17);   //Îü³¾Æ÷(ÊÖ¶¯)  , Glk--->±ùÇ¹  
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+10    ; [CPU_] |187| 
        B         $C$L15,EQ             ; [CPU_] |187| 
        ; branchcc occurs ; [] |187| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 187,column 22,is_stmt,isa 0
        OR        *-SP[3],#2            ; [CPU_] |187| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 188,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 188 | if(DspIOBlock.X016) temp |= (1L<<18);   //×ßÁÏ¸¨Öúµç»ú                 
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+11    ; [CPU_] |188| 
        B         $C$L16,EQ             ; [CPU_] |188| 
        ; branchcc occurs ; [] |188| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 188,column 22,is_stmt,isa 0
        OR        *-SP[3],#4            ; [CPU_] |188| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 189,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 189 | if(DspIOBlock.X017) temp |= (1L<<19);   //Ñ¹ÁÏµç´Å·§                   
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+12    ; [CPU_] |189| 
        B         $C$L17,EQ             ; [CPU_] |189| 
        ; branchcc occurs ; [] |189| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 189,column 22,is_stmt,isa 0
        OR        *-SP[3],#8            ; [CPU_] |189| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | if(DspIOBlock.X018) temp |= (1L<<20);   //Ö÷¶¯ÂÖ×ªµ¶,Æø¶¯Õñ¶¯ ,GLK--×ê¿
;     | ×Æð¶¯                                                                  
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+13    ; [CPU_] |190| 
        B         $C$L18,EQ             ; [CPU_] |190| 
        ; branchcc occurs ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 190,column 22,is_stmt,isa 0
        OR        *-SP[3],#16           ; [CPU_] |190| 
$C$L18:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | if(DspIOBlock.X019) temp |= (1L<<21);   //Æø±Ã  0--->¿ªÆø±Ã  1--->¹ØÆø±
;     | Ã                                                                      
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+14    ; [CPU_] |191| 
        B         $C$L19,EQ             ; [CPU_] |191| 
        ; branchcc occurs ; [] |191| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 191,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | //  (1L<<22) GPIO54-----EEPROM  SI                                     
; 193 | //  (1L<<23) GPIO55-----EEPROM  SO                                     
; 194 | //  (1L<<24) GPIO56-----EEPROM  CLK                                    
; 195 | //  (1L<<25) GPIO57-----EEPROM  CS                                     
; 196 | //  (1L<<26) GPIO58-----FPGA->INTER ÖÐ¶Ï (ÊäÈë)                        
; 197 | //  (1L<<27) GPIO59-----FPGA->RESET                                    
; 198 | //  (1L<<28) GPIO60-----FPGA->CHK_ERROR                                
;----------------------------------------------------------------------
        OR        *-SP[3],#32           ; [CPU_] |191| 
$C$L19:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 199,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 199 | if(DspIOBlock.X020) temp |= (1L<<29);   //GPIO61 -- OUT20, MOTOR_SELECT
;     | OR2(4»úÍ·×¼±¸), ÒÔÇ°SKÎªºì¹â,SCÎ´ÓÃ, HEAD SELECT 2                     
;----------------------------------------------------------------------
        MOV       AH,@_DspIOBlock+15    ; [CPU_] |199| 
        B         $C$L20,EQ             ; [CPU_] |199| 
        ; branchcc occurs ; [] |199| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 199,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 200 | //  (1L<<30) GPIO62-----PC RXC                                         
; 201 | //  (1L<<31) GPIO63-----PC TXC                                         
;----------------------------------------------------------------------
        OR        *-SP[3],#8192         ; [CPU_] |199| 
$C$L20:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 202,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 202 | iodata |= temp;                                                        
;----------------------------------------------------------------------
        MOV       AH,*-SP[4]            ; [CPU_] 
        OR        *-SP[2],AH            ; [CPU_] |202| 
        MOV       AH,*-SP[3]            ; [CPU_] |202| 
        OR        *-SP[1],AH            ; [CPU_] |202| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 203,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 203 | GpioDataRegs.GPBDAT.all = iodata;                                      
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[2]           ; [CPU_] 
        MOVW      DP,#_GpioDataRegs+8   ; [CPU_U] 
        MOVL      @_GpioDataRegs+8,ACC  ; [CPU_] |203| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 205,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$111, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$111, DW_AT_TI_end_line(0xcd)
	.dwattr $C$DW$111, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$111

	.sect	".text"
	.clink
	.global	_SetTransmaterialVel

$C$DW$115	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$115, DW_AT_name("SetTransmaterialVel")
	.dwattr $C$DW$115, DW_AT_low_pc(_SetTransmaterialVel)
	.dwattr $C$DW$115, DW_AT_high_pc(0x00)
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_SetTransmaterialVel")
	.dwattr $C$DW$115, DW_AT_external
	.dwattr $C$DW$115, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$115, DW_AT_TI_begin_line(0xd0)
	.dwattr $C$DW$115, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$115, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 209,column 1,is_stmt,address _SetTransmaterialVel,isa 0

	.dwfde $C$DW$CIE, _SetTransmaterialVel
$C$DW$116	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$116, DW_AT_name("nClass")
	.dwattr $C$DW$116, DW_AT_TI_symbol_name("_nClass")
	.dwattr $C$DW$116, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$116, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 208 | void SetTransmaterialVel(int nClass)                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetTransmaterialVel          FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_SetTransmaterialVel:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | switch(nClass)                                                         
; 212 | case 0: // 1/4                                                         
; 213 |         printf(" DecVel4 ");                                           
; 214 |         DspIOBlock.X018 = 1;    // 1/4                                 
; 215 |         DspIOBlock.X022 = 0;    // 1/2                                 
; 216 |         WriteDspIO();                                                  
; 217 |         break;                                                         
; 218 | case 1: // 1/2                                                         
; 219 |         printf(" DecVel2 ");                                           
; 220 |         DspIOBlock.X018 = 0;    // 1/4                                 
; 221 |         DspIOBlock.X022 = 1;    // 1/2                                 
; 222 |         WriteDspIO();                                                  
; 223 |         break;                                                         
; 224 | default: // 1/1                                                        
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |210| 
        B         $C$L22,EQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
        CMPB      AL,#1                 ; [CPU_] |210| 
        B         $C$L21,EQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 225,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | printf(" NormVel ");                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#$C$FSL1         ; [CPU_U] |225| 
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_name("_printf")
	.dwattr $C$DW$117, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |225| 
        ; call occurs [#_printf] ; [] |225| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 226,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | DspIOBlock.X018 = 0;    // 1/4                                         
;----------------------------------------------------------------------
        MOVW      DP,#_DspIOBlock+13    ; [CPU_U] 
        MOV       @_DspIOBlock+13,#0    ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 227,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | DspIOBlock.X022 = 0;    // 1/2                                         
;----------------------------------------------------------------------
        MOV       @_DspIOBlock+17,#0    ; [CPU_] |227| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 228,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 228 | WriteDspIO();                                                          
;----------------------------------------------------------------------
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |228| 
        ; call occurs [#_WriteDspIO] ; [] |228| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 229,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 229 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L23,UNC            ; [CPU_] |229| 
        ; branch occurs ; [] |229| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 219,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL2         ; [CPU_U] |219| 
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_printf")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |219| 
        ; call occurs [#_printf] ; [] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 220,column 3,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+13    ; [CPU_U] 
        MOV       @_DspIOBlock+13,#0    ; [CPU_] |220| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 221,column 3,is_stmt,isa 0
        MOVB      @_DspIOBlock+17,#1,UNC ; [CPU_] |221| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 222,column 3,is_stmt,isa 0
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$120, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |222| 
        ; call occurs [#_WriteDspIO] ; [] |222| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 223,column 3,is_stmt,isa 0
        B         $C$L23,UNC            ; [CPU_] |223| 
        ; branch occurs ; [] |223| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 213,column 3,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL3         ; [CPU_U] |213| 
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_name("_printf")
	.dwattr $C$DW$121, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |213| 
        ; call occurs [#_printf] ; [] |213| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 214,column 3,is_stmt,isa 0
        MOVW      DP,#_DspIOBlock+13    ; [CPU_U] 
        MOVB      @_DspIOBlock+13,#1,UNC ; [CPU_] |214| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 215,column 3,is_stmt,isa 0
        MOV       @_DspIOBlock+17,#0    ; [CPU_] |215| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 216,column 3,is_stmt,isa 0
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_name("_WriteDspIO")
	.dwattr $C$DW$122, DW_AT_TI_call

        LCR       #_WriteDspIO          ; [CPU_] |216| 
        ; call occurs [#_WriteDspIO] ; [] |216| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 231,column 1,is_stmt,isa 0
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$115, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$115, DW_AT_TI_end_line(0xe7)
	.dwattr $C$DW$115, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$115

	.sect	".text"
	.clink
	.global	_InitFPGAData

$C$DW$124	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$124, DW_AT_name("InitFPGAData")
	.dwattr $C$DW$124, DW_AT_low_pc(_InitFPGAData)
	.dwattr $C$DW$124, DW_AT_high_pc(0x00)
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_InitFPGAData")
	.dwattr $C$DW$124, DW_AT_external
	.dwattr $C$DW$124, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$124, DW_AT_TI_begin_line(0xee)
	.dwattr $C$DW$124, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$124, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 239,column 1,is_stmt,address _InitFPGAData,isa 0

	.dwfde $C$DW$CIE, _InitFPGAData
;----------------------------------------------------------------------
; 238 | void InitFPGAData(void)                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitFPGAData                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitFPGAData:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 240,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 240 | ClearAllMotorAlarm(); //Çå±¨¾¯±êÖ¾                                     
; 241 | //ClearFpgaError();                                                    
;----------------------------------------------------------------------
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_ClearAllMotorAlarm")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_ClearAllMotorAlarm  ; [CPU_] |240| 
        ; call occurs [#_ClearAllMotorAlarm] ; [] |240| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 242,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | FpgaWriteErrorCnt = 0;                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaWriteErrorCnt ; [CPU_U] 
        MOV       @_FpgaWriteErrorCnt,#0 ; [CPU_] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 243,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | FpgaReadErrorCnt = 0;                                                  
;----------------------------------------------------------------------
        MOV       @_FpgaReadErrorCnt,#0 ; [CPU_] |243| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 244,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 244 | BadFpgaRead = 0;                                                       
;----------------------------------------------------------------------
        MOV       @_BadFpgaRead,#0      ; [CPU_] |244| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 245,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | BadFpgaWrite = 0;                                                      
; 246 | //      FpgaIni = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_BadFpgaWrite,#0     ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 247 | FpgaDataBlock.ConfigandIO.EmgFinishflags.all = 0;                      
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+23 ; [CPU_U] 
        MOV       @_FpgaDataBlock+23,#0 ; [CPU_] |247| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 248,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 248 | FpgaDataBlock.ConfigandIO.EncoderConfigX2U.all = 0;                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+24,#0 ; [CPU_] |248| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 249 | FpgaDataBlock.ConfigandIO.FpgaIOStatus.all = 0;                        
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+28,#0 ; [CPU_] |249| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 250,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | FpgaDataBlock.ConfigandIO.Motor12Ctr.all = 0;                          
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+25,#0 ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | FpgaDataBlock.ConfigandIO.Motor34Ctr.all = 0;                          
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+26,#0 ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | FpgaDataBlock.ConfigandIO.Motor56Ctr.all = 0;                          
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+27,#0 ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all = 0;                  
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+20,#0 ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 254,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all = 0;                  
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+21,#0 ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 255,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 255 | FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all = 0;                  
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+22,#0 ; [CPU_] |255| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 256,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | FpgaDataBlock.FpgaError.all = 0;                                       
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+18,#0 ; [CPU_] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 257,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | FpgaDataBlock.Roll.Encode1Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+17,#0 ; [CPU_] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | FpgaDataBlock.Roll.Encode2Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+16,#0 ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | FpgaDataBlock.Roll.Encode3Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+15,#0 ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | FpgaDataBlock.Roll.Encode4Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+14,#0 ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | FpgaDataBlock.Roll.Encode5Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+13,#0 ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | FpgaDataBlock.Roll.Encode6Roll = 0;                                    
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+12,#0 ; [CPU_] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | FpgaDataBlock.Value.Encode1Value = 0L;                                 
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |263| 
        MOVL      @_FpgaDataBlock,ACC   ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 264,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 264 | FpgaDataBlock.Value.Encode2Value = 0L;                                 
;----------------------------------------------------------------------
        MOVL      @_FpgaDataBlock+2,ACC ; [CPU_] |264| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 265 | FpgaDataBlock.Value.Encode3Value = 0L;                                 
;----------------------------------------------------------------------
        MOVL      @_FpgaDataBlock+4,ACC ; [CPU_] |265| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 266,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 266 | FpgaDataBlock.Value.Encode4Value = 0L;                                 
;----------------------------------------------------------------------
        MOVL      @_FpgaDataBlock+6,ACC ; [CPU_] |266| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 267,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | FpgaDataBlock.Value.Encode5Value = 0L;                                 
;----------------------------------------------------------------------
        MOVL      @_FpgaDataBlock+8,ACC ; [CPU_] |267| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 268,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 268 | FpgaDataBlock.Value.Encode6Value = 0L;                                 
;----------------------------------------------------------------------
        MOVL      @_FpgaDataBlock+10,ACC ; [CPU_] |268| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | FpgaDataBlock.Version = 0;                                             
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+19,#0 ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 270,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 270 | FpgaDataBlock.bValid = 0;                                              
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+29,#0 ; [CPU_] |270| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | Encoder1_last=Encoder2_last=Encoder3_last=0L;                          
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |271| 
        MOVB      XAR6,#0               ; [CPU_] |271| 
        MOVW      DP,#_Encoder3_last    ; [CPU_U] 
        MOVL      @_Encoder3_last,XAR7  ; [CPU_] |271| 
        MOVL      @_Encoder2_last,XAR6  ; [CPU_] |271| 
        MOVL      @_Encoder1_last,ACC   ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | Encoder4_last=Encoder5_last=Encoder6_last=0L;                          
;----------------------------------------------------------------------
        MOVL      @_Encoder6_last,XAR7  ; [CPU_] |272| 
        MOVL      @_Encoder5_last,XAR6  ; [CPU_] |272| 
        MOVL      @_Encoder4_last,ACC   ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | FpgaDataBlock.ErrX = 0;                                                
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+30 ; [CPU_U] 
        MOV       @_FpgaDataBlock+30,#0 ; [CPU_] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | FpgaDataBlock.ErrY = 0;                                                
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+31,#0 ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | FpgaDataBlock.ErrZ = 0;                                                
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+32,#0 ; [CPU_] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 276,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 276 | FpgaDataBlock.ErrU = 0;                                                
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+33,#0 ; [CPU_] |276| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | FpgaDataBlock.ErrV = 0;                                                
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+34,#0 ; [CPU_] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | FpgaDataBlock.ErrW = 0;                                                
;----------------------------------------------------------------------
        MOV       @_FpgaDataBlock+35,#0 ; [CPU_] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 279,column 1,is_stmt,isa 0
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$124, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$124, DW_AT_TI_end_line(0x117)
	.dwattr $C$DW$124, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$124

	.sect	"RamFuncs"
	.clink
	.global	_crc_byte

$C$DW$127	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$127, DW_AT_name("crc_byte")
	.dwattr $C$DW$127, DW_AT_low_pc(_crc_byte)
	.dwattr $C$DW$127, DW_AT_high_pc(0x00)
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_crc_byte")
	.dwattr $C$DW$127, DW_AT_external
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$127, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$127, DW_AT_TI_begin_line(0x147)
	.dwattr $C$DW$127, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$127, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 328,column 1,is_stmt,address _crc_byte,isa 0

	.dwfde $C$DW$CIE, _crc_byte
$C$DW$128	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$128, DW_AT_name("lastcrc")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_lastcrc")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_reg0]

$C$DW$129	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$129, DW_AT_name("datax")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_datax")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_reg1]

;----------------------------------------------------------------------
; 327 | unsigned int crc_byte(unsigned int lastcrc,unsigned char datax)        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _crc_byte                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_crc_byte:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR0   assigned to _datax
$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("datax")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_datax")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_reg4]

;* AL    assigned to _crc16
$C$DW$131	.dwtag  DW_TAG_variable
	.dwattr $C$DW$131, DW_AT_name("crc16")
	.dwattr $C$DW$131, DW_AT_TI_symbol_name("_crc16")
	.dwattr $C$DW$131, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$131, DW_AT_location[DW_OP_reg0]

;* AR6   assigned to _crcregister
$C$DW$132	.dwtag  DW_TAG_variable
	.dwattr $C$DW$132, DW_AT_name("crcregister")
	.dwattr $C$DW$132, DW_AT_TI_symbol_name("_crcregister")
	.dwattr $C$DW$132, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$132, DW_AT_location[DW_OP_reg16]

;* AH    assigned to _data
$C$DW$133	.dwtag  DW_TAG_variable
	.dwattr $C$DW$133, DW_AT_name("data")
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$133, DW_AT_location[DW_OP_reg1]

        MOVZ      AR0,AH                ; [CPU_] |328| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 329,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 329 | unsigned int  crc16 = lastcrc;                                         
; 330 | unsigned char crcregister;                                             
; 331 |     unsigned char data;                                                
; 332 |     //int i;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 334,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 334 | crcregister = (unsigned int)crc16 >> 8;  // ¸ß 8 Î»                    
;----------------------------------------------------------------------
        MOV       AH,AL                 ; [CPU_] |334| 
        LSR       AH,8                  ; [CPU_] |334| 
        MOVZ      AR6,AH                ; [CPU_] |334| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 335,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | crc16 *=256; //crc16 <<= 8;                                            
;----------------------------------------------------------------------
        LSL       AL,8                  ; [CPU_] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 336,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 336 | data = (unsigned char)(datax & 0x0ff);//1                              
;----------------------------------------------------------------------
        AND       AH,AR0,#0x00ff        ; [CPU_] |336| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 337,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 337 | crc16 ^= CRC16Table[(crcregister ^ data) & 0x00ff];                    
;----------------------------------------------------------------------
        MOVZ      AR0,AH                ; [CPU_] |337| 
        MOV       AH,AR6                ; [CPU_] |337| 
        XOR       AR0,AH                ; [CPU_] |337| 
        MOV       AH,AR0                ; [CPU_] |337| 
        ANDB      AH,#0xff              ; [CPU_] |337| 
        MOVZ      AR0,AH                ; [CPU_] |337| 
        MOVL      XAR4,#_CRC16Table     ; [CPU_U] |337| 
        XOR       AL,*+XAR4[AR0]        ; [CPU_] |337| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 339,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 339 | return crc16;                                                          
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 340,column 1,is_stmt,isa 0
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$127, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$127, DW_AT_TI_end_line(0x154)
	.dwattr $C$DW$127, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$127

	.sect	".text"
	.clink
	.global	_CRC16_calculata_q

$C$DW$135	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$135, DW_AT_name("CRC16_calculata_q")
	.dwattr $C$DW$135, DW_AT_low_pc(_CRC16_calculata_q)
	.dwattr $C$DW$135, DW_AT_high_pc(0x00)
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_CRC16_calculata_q")
	.dwattr $C$DW$135, DW_AT_external
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$135, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$135, DW_AT_TI_begin_line(0x15c)
	.dwattr $C$DW$135, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$135, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 349,column 1,is_stmt,address _CRC16_calculata_q,isa 0

	.dwfde $C$DW$CIE, _CRC16_calculata_q
$C$DW$136	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$136, DW_AT_name("pstr")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg12]

$C$DW$137	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$137, DW_AT_name("len")
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$137, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 348 | unsigned int CRC16_calculata_q(unsigned int *pstr,int len)             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CRC16_calculata_q            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CRC16_calculata_q:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* PL    assigned to _pstr
$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("pstr")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_pstr")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _len
$C$DW$139	.dwtag  DW_TAG_variable
	.dwattr $C$DW$139, DW_AT_name("len")
	.dwattr $C$DW$139, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$139, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$139, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _crc16
$C$DW$140	.dwtag  DW_TAG_variable
	.dwattr $C$DW$140, DW_AT_name("crc16")
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_crc16")
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$140, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _i
$C$DW$141	.dwtag  DW_TAG_variable
	.dwattr $C$DW$141, DW_AT_name("i")
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$141, DW_AT_location[DW_OP_reg14]

        MOVZ      AR7,AL                ; [CPU_] |349| 
        MOVL      P,XAR4                ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 350,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | unsigned int  crc16 = 0;                                               
; 351 | //unsigned char crcregister;                                           
; 352 |     //unsigned char data;                                              
; 353 |     int i;                                                             
; 354 |     //int len = 14;                                                    
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 356,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 356 | for(i=0;i<len;i++){                                                    
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |356| 
        MOV       AH,AR7                ; [CPU_] |356| 
        CMP       AH,AR5                ; [CPU_] |356| 
        B         $C$L25,LEQ            ; [CPU_] |356| 
        ; branchcc occurs ; [] |356| 
        SETC      SXM                   ; [CPU_] 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 357,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 357 | crc16 = crc_byte(crc16,pstr[i]);                                       
; 358 | //crcregister = (unsigned int)crc16 >> 8;  // ¸ß 8 Î»                  
; 359 | //crc16 *=256; //crc16 <<= 8;                                          
; 360 | //data = (unsigned char)((pstr[i]) & 0x0ff);//1                        
; 361 | //crc16 ^= CRC16Table[(crcregister ^ data) & 0x00ff];                  
;----------------------------------------------------------------------
        MOVL      ACC,P                 ; [CPU_] |357| 
        ADD       ACC,AR5               ; [CPU_] |357| 
        MOVL      XAR4,ACC              ; [CPU_] |357| 
        MOV       AL,AR6                ; [CPU_] |357| 
        MOV       AH,*+XAR4[0]          ; [CPU_] |357| 
$C$DW$142	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$142, DW_AT_low_pc(0x00)
	.dwattr $C$DW$142, DW_AT_name("_crc_byte")
	.dwattr $C$DW$142, DW_AT_TI_call

        LCR       #_crc_byte            ; [CPU_] |357| 
        ; call occurs [#_crc_byte] ; [] |357| 
        MOVZ      AR6,AL                ; [CPU_] |357| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 356,column 10,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |356| 
        MOV       AH,AR7                ; [CPU_] |356| 
        CMP       AH,AR5                ; [CPU_] |356| 
        B         $C$L24,GT             ; [CPU_] |356| 
        ; branchcc occurs ; [] |356| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 363,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 363 | return crc16;                                                          
;----------------------------------------------------------------------
        MOV       AL,AR6                ; [CPU_] |363| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 364,column 1,is_stmt,isa 0
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$135, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$135, DW_AT_TI_end_line(0x16c)
	.dwattr $C$DW$135, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$135

	.sect	"RamFuncs"
	.clink
	.global	_convert

$C$DW$144	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$144, DW_AT_name("convert")
	.dwattr $C$DW$144, DW_AT_low_pc(_convert)
	.dwattr $C$DW$144, DW_AT_high_pc(0x00)
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_convert")
	.dwattr $C$DW$144, DW_AT_external
	.dwattr $C$DW$144, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$144, DW_AT_TI_begin_line(0x171)
	.dwattr $C$DW$144, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$144, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 370,column 1,is_stmt,address _convert,isa 0

	.dwfde $C$DW$CIE, _convert
$C$DW$145	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$145, DW_AT_name("pSource")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$177)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_reg12]

$C$DW$146	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$146, DW_AT_name("pTarget")
	.dwattr $C$DW$146, DW_AT_TI_symbol_name("_pTarget")
	.dwattr $C$DW$146, DW_AT_type(*$C$DW$T$155)
	.dwattr $C$DW$146, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 369 | void convert(struct command_regs1* pSource,struct command_regs* pTarget
;     | )                                                                      
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _convert                      FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_convert:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pSource
$C$DW$147	.dwtag  DW_TAG_variable
	.dwattr $C$DW$147, DW_AT_name("pSource")
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_pSource")
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$177)
	.dwattr $C$DW$147, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _pTarget
$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("pTarget")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_pTarget")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$155)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 371,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | pTarget->data[0] = (((pSource->CmdorOther.all)<<8) & 0x0FF00 );        
;----------------------------------------------------------------------
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |371| 
        MOV       *+XAR5[0],AL          ; [CPU_] |371| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 372,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 372 | pTarget->data[1] = (((pSource->data1.all) >>8) & 0x0FF00); // 24       
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOVL      ACC,*+XAR4[2]         ; [CPU_] |372| 
        SFR       ACC,8                 ; [CPU_] |372| 
        AND       AL,#0xff00            ; [CPU_] |372| 
        MOV       *+XAR5[1],AL          ; [CPU_] |372| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 373,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | pTarget->data[2] = (((pSource->data1.all) ) & 0x0FF00);         // 16  
;----------------------------------------------------------------------
        AND       AL,*+XAR4[2],#0xff00  ; [CPU_] |373| 
        MOV       *+XAR5[2],AL          ; [CPU_] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 374,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 374 | pTarget->data[3] = (((pSource->data1.all) <<8) & 0x0FF00);      // 8   
;----------------------------------------------------------------------
        MOV       ACC,*+XAR4[2] << #8   ; [CPU_] |374| 
        MOV       *+XAR5[3],AL          ; [CPU_] |374| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 375,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 375 | pTarget->data[4] = (((pSource->data2.all) >>8) & 0x0FF00);             
;----------------------------------------------------------------------
        MOVL      ACC,*+XAR4[4]         ; [CPU_] |375| 
        SFR       ACC,8                 ; [CPU_] |375| 
        AND       AL,#0xff00            ; [CPU_] |375| 
        MOV       *+XAR5[4],AL          ; [CPU_] |375| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 376,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | pTarget->data[5] = (((pSource->data2.all) ) & 0x0FF00);                
;----------------------------------------------------------------------
        AND       AL,*+XAR4[4],#0xff00  ; [CPU_] |376| 
        MOV       *+XAR5[5],AL          ; [CPU_] |376| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 377,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 377 | pTarget->data[6] = (((pSource->data2.all) <<8) & 0x0FF00);             
;----------------------------------------------------------------------
        MOV       ACC,*+XAR4[4] << #8   ; [CPU_] |377| 
        MOV       *+XAR5[6],AL          ; [CPU_] |377| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 378,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 378 | pTarget->data[7] = pSource->savepps ;                                  
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[6]          ; [CPU_] |378| 
        MOV       *+XAR5[7],AL          ; [CPU_] |378| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 379,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 379 | pTarget->dt              = pSource->dt;                                
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |379| 
        MOVB      XAR1,#8               ; [CPU_] |379| 
        MOVL      ACC,*+XAR4[AR0]       ; [CPU_] |379| 
        MOVL      *+XAR5[AR1],ACC       ; [CPU_] |379| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 381,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 381 | pTarget->data[0] = ((pTarget->data[0] ) | ((pTarget->data[0])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[0]          ; [CPU_] |381| 
        LSR       AL,8                  ; [CPU_] |381| 
        OR        *+XAR5[0],AL          ; [CPU_] |381| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 382,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 382 | pTarget->data[1] = ((pTarget->data[1] ) | ((pTarget->data[1])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[1]          ; [CPU_] |382| 
        LSR       AL,8                  ; [CPU_] |382| 
        OR        *+XAR5[1],AL          ; [CPU_] |382| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 383,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 383 | pTarget->data[2] = ((pTarget->data[2] ) | ((pTarget->data[2])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[2]          ; [CPU_] |383| 
        LSR       AL,8                  ; [CPU_] |383| 
        OR        *+XAR5[2],AL          ; [CPU_] |383| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | pTarget->data[3] = ((pTarget->data[3] ) | ((pTarget->data[3])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[3]          ; [CPU_] |384| 
        LSR       AL,8                  ; [CPU_] |384| 
        OR        *+XAR5[3],AL          ; [CPU_] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | pTarget->data[4] = ((pTarget->data[4] ) | ((pTarget->data[4])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[4]          ; [CPU_] |385| 
        LSR       AL,8                  ; [CPU_] |385| 
        OR        *+XAR5[4],AL          ; [CPU_] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | pTarget->data[5] = ((pTarget->data[5] ) | ((pTarget->data[5])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[5]          ; [CPU_] |386| 
        LSR       AL,8                  ; [CPU_] |386| 
        OR        *+XAR5[5],AL          ; [CPU_] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | pTarget->data[6] = ((pTarget->data[6] ) | ((pTarget->data[6])>>8));
;     |                                                                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR5[6]          ; [CPU_] |387| 
        LSR       AL,8                  ; [CPU_] |387| 
        OR        *+XAR5[6],AL          ; [CPU_] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 389,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$144, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$144, DW_AT_TI_end_line(0x185)
	.dwattr $C$DW$144, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$144

	.sect	".text"
	.clink
	.global	_ReCalculateFpgaData_crc

$C$DW$150	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$150, DW_AT_name("ReCalculateFpgaData_crc")
	.dwattr $C$DW$150, DW_AT_low_pc(_ReCalculateFpgaData_crc)
	.dwattr $C$DW$150, DW_AT_high_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_symbol_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$150, DW_AT_external
	.dwattr $C$DW$150, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$150, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$150, DW_AT_TI_begin_line(0x18b)
	.dwattr $C$DW$150, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$150, DW_AT_TI_max_frame_size(-18)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 396,column 1,is_stmt,address _ReCalculateFpgaData_crc,isa 0

	.dwfde $C$DW$CIE, _ReCalculateFpgaData_crc
$C$DW$151	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$151, DW_AT_name("pcmd")
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_pcmd")
	.dwattr $C$DW$151, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$151, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 395 | unsigned int ReCalculateFpgaData_crc(struct FPGAData_var *pcmd)        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReCalculateFpgaData_crc      FR SIZE:  16           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 14 Auto,  2 SOE     *
;***************************************************************

_ReCalculateFpgaData_crc:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -18
;* AR1   assigned to _pcmd
$C$DW$152	.dwtag  DW_TAG_variable
	.dwattr $C$DW$152, DW_AT_name("pcmd")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_pcmd")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _crc16
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("crc16")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_crc16")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_reg0]

$C$DW$154	.dwtag  DW_TAG_variable
	.dwattr $C$DW$154, DW_AT_name("chd")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_chd")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$180)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_breg20 -14]

;----------------------------------------------------------------------
; 397 | //unsigned char     crcregister;                                       
; 398 |     unsigned char   chd[14];                                           
; 399 |     //unsigned char*        pcrc=chd;                                  
; 401 | unsigned int        crc16 = 0;                                         
; 403 |     //È¡Êý2us                                                          
; 404 |     //crc16 = 0;                                                       
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |396| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 405,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 405 | chd[0]  =(unsigned char) ((pcmd->Motioncmd1.data[0]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[0]          ; [CPU_] |405| 
        ANDB      AL,#0xff              ; [CPU_] |405| 
        MOV       *-SP[14],AL           ; [CPU_] |405| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | chd[1]  =(unsigned char) ((pcmd->Motioncmd1.data[1]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[1]          ; [CPU_] |406| 
        ANDB      AL,#0xff              ; [CPU_] |406| 
        MOV       *-SP[13],AL           ; [CPU_] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | chd[2]  =(unsigned char) ((pcmd->Motioncmd1.data[2]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[2]          ; [CPU_] |407| 
        ANDB      AL,#0xff              ; [CPU_] |407| 
        MOV       *-SP[12],AL           ; [CPU_] |407| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 408 | chd[3]  =(unsigned char) ((pcmd->Motioncmd1.data[3]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[3]          ; [CPU_] |408| 
        ANDB      AL,#0xff              ; [CPU_] |408| 
        MOV       *-SP[11],AL           ; [CPU_] |408| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 409 | chd[4]  =(unsigned char) ((pcmd->Motioncmd1.data[4]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[4]          ; [CPU_] |409| 
        ANDB      AL,#0xff              ; [CPU_] |409| 
        MOV       *-SP[10],AL           ; [CPU_] |409| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | chd[5]  =(unsigned char) ((pcmd->Motioncmd1.data[5]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[5]          ; [CPU_] |410| 
        ANDB      AL,#0xff              ; [CPU_] |410| 
        MOV       *-SP[9],AL            ; [CPU_] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 411,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 411 | chd[6]  =(unsigned char) ((pcmd->Motioncmd1.data[6]) & 0x00ff);        
;----------------------------------------------------------------------
        MOV       AL,*+XAR1[6]          ; [CPU_] |411| 
        ANDB      AL,#0xff              ; [CPU_] |411| 
        MOV       *-SP[8],AL            ; [CPU_] |411| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 413,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | chd[7]  =(unsigned char) ((pcmd->Motioncmd2.data[0]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#10              ; [CPU_] |413| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |413| 
        ANDB      AL,#0xff              ; [CPU_] |413| 
        MOV       *-SP[7],AL            ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 414,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | chd[8]  =(unsigned char) ((pcmd->Motioncmd2.data[1]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#11              ; [CPU_] |414| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |414| 
        ANDB      AL,#0xff              ; [CPU_] |414| 
        MOV       *-SP[6],AL            ; [CPU_] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 415,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 415 | chd[9]  =(unsigned char) ((pcmd->Motioncmd2.data[2]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |415| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |415| 
        ANDB      AL,#0xff              ; [CPU_] |415| 
        MOV       *-SP[5],AL            ; [CPU_] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 416,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | chd[10] =(unsigned char) ((pcmd->Motioncmd2.data[3]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#13              ; [CPU_] |416| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |416| 
        ANDB      AL,#0xff              ; [CPU_] |416| 
        MOV       *-SP[4],AL            ; [CPU_] |416| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 417,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | chd[11] =(unsigned char) ((pcmd->Motioncmd2.data[4]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |417| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |417| 
        ANDB      AL,#0xff              ; [CPU_] |417| 
        MOV       *-SP[3],AL            ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 418,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | chd[12] =(unsigned char) ((pcmd->Motioncmd2.data[5]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#15              ; [CPU_] |418| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |418| 
        ANDB      AL,#0xff              ; [CPU_] |418| 
        MOV       *-SP[2],AL            ; [CPU_] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 419,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | chd[13] =(unsigned char) ((pcmd->Motioncmd2.data[6]) & 0x00ff);        
;----------------------------------------------------------------------
        MOVB      XAR0,#16              ; [CPU_] |419| 
        MOV       AL,*+XAR1[AR0]        ; [CPU_] |419| 
        ANDB      AL,#0xff              ; [CPU_] |419| 
        MOV       *-SP[1],AL            ; [CPU_] |419| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 421,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | crc16 = CRC16_calculata_q((unsigned int *)&chd[0],14);                 
; 422 | ////1.                                                                 
; 423 | //crcregister = (unsigned int)crc16 >> 8;                              
; 424 | //crc16 *=256;     //<<= 8;                                            
; 425 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];  //1 ^ °´Î»Òì»
;     | ò                                                                      
; 426 | //crcregister = (unsigned int)crc16 >> 8;                              
; 427 | //crc16 *=256;     //<<= 8;                                            
; 428 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];  //2          
; 429 | //crcregister = (unsigned int)crc16 >> 8;                              
; 430 | //crc16 *=256;     //<<= 8;                                            
; 431 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//3            
; 432 | //crcregister = (unsigned int)crc16 >> 8;                              
; 433 | //crc16 *=256;     //<<= 8;                                            
; 434 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//4            
; 435 | //crcregister = (unsigned int)crc16 >> 8;                              
; 436 | //crc16 *=256;     //<<= 8;                                            
; 437 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//5            
; 438 | //crcregister = (unsigned int)crc16 >> 8;                              
; 439 | //crc16 *=256;     //<<= 8;                                            
; 440 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//6            
; 441 | //crcregister = (unsigned int)crc16 >> 8;                              
; 442 | //crc16 *=256;     //<<= 8;                                            
; 443 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//7            
; 444 | ////2.                                                                 
; 445 | //crcregister = (unsigned int)crc16 >> 8;                              
; 446 | //crc16 *=256;     //<<= 8;                                            
; 447 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//8            
; 448 | //crcregister = (unsigned int)crc16 >> 8;                              
; 449 | //crc16 *=256;     //<<= 8;                                            
; 450 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//9            
; 451 | //crcregister = (unsigned int)crc16 >> 8;                              
; 452 | //crc16 *=256;     //<<= 8;                                            
; 453 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//10           
; 454 | //crcregister = (unsigned int)crc16 >> 8;                              
; 455 | //crc16 *=256;     //<<= 8;                                            
; 456 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//11           
; 457 | //crcregister = (unsigned int)crc16 >> 8;                              
; 458 | //crc16 *=256;     //<<= 8;                                            
; 459 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//12           
; 460 | //crcregister = (unsigned int)crc16 >> 8;                              
; 461 | //crc16 *=256;     //<<= 8;                                            
; 462 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc++) & 0x00ff];//13           
; 463 | //crcregister = (unsigned int)crc16 >> 8;                              
; 464 | //crc16 *=256;     //<<= 8;                                            
; 465 | //crc16 ^= CRC16Table[(crcregister ^ *pcrc) & 0x00ff];//14             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |421| 
        MOVB      AL,#14                ; [CPU_] |421| 
        SUBB      XAR4,#14              ; [CPU_U] |421| 
        MOVZ      AR4,AR4               ; [CPU_] |421| 
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |421| 
        ; call occurs [#_CRC16_calculata_q] ; [] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 467,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 467 | pcmd->crc = crc16;                                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#20              ; [CPU_] |467| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 468,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 468 | return crc16;                                                          
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 469,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$150, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$150, DW_AT_TI_end_line(0x1d5)
	.dwattr $C$DW$150, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$150

	.sect	".text"
	.clink
	.global	_writezero

$C$DW$157	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$157, DW_AT_name("writezero")
	.dwattr $C$DW$157, DW_AT_low_pc(_writezero)
	.dwattr $C$DW$157, DW_AT_high_pc(0x00)
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_writezero")
	.dwattr $C$DW$157, DW_AT_external
	.dwattr $C$DW$157, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$157, DW_AT_TI_begin_line(0x1d8)
	.dwattr $C$DW$157, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$157, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 473,column 1,is_stmt,address _writezero,isa 0

	.dwfde $C$DW$CIE, _writezero
;----------------------------------------------------------------------
; 472 | void writezero(void)                                                   
; 474 | int i;                                                                 
; 475 | int data;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _writezero                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_writezero:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _i
$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("i")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg0]

;* AH    assigned to _data
$C$DW$159	.dwtag  DW_TAG_variable
	.dwattr $C$DW$159, DW_AT_name("data")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg1]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 476,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 476 | data = 0x0000;  //0x0FFFF;                                             
;----------------------------------------------------------------------
        MOVB      AH,#0                 ; [CPU_] |476| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 477,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 477 | for(i=0; i<16 ; i++) //·¢ËÍ 16 ¸ö FF                                   
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |477| 
        CMPB      AL,#16                ; [CPU_] |477| 
        B         $C$L27,GEQ            ; [CPU_] |477| 
        ; branchcc occurs ; [] |477| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 479,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 479 | while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú             
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |479| 
        B         $C$L26,NTC            ; [CPU_] |479| 
        ; branchcc occurs ; [] |479| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 480,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 480 | SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |480| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 481,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 481 | SpiaRegs.SPITXBUF = data;                               //·¢ËÍ         
;----------------------------------------------------------------------
        MOV       @_SpiaRegs+8,AH       ; [CPU_] |481| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 477,column 18,is_stmt,isa 0
        ADDB      AL,#1                 ; [CPU_] |477| 
        CMPB      AL,#16                ; [CPU_] |477| 
        B         $C$L26,LT             ; [CPU_] |477| 
        ; branchcc occurs ; [] |477| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 483,column 1,is_stmt,isa 0
$C$DW$160	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$160, DW_AT_low_pc(0x00)
	.dwattr $C$DW$160, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$157, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$157, DW_AT_TI_end_line(0x1e3)
	.dwattr $C$DW$157, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$157

	.sect	".text"
	.clink
	.global	_synfpga

$C$DW$161	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$161, DW_AT_name("synfpga")
	.dwattr $C$DW$161, DW_AT_low_pc(_synfpga)
	.dwattr $C$DW$161, DW_AT_high_pc(0x00)
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_synfpga")
	.dwattr $C$DW$161, DW_AT_external
	.dwattr $C$DW$161, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$161, DW_AT_TI_begin_line(0x1e9)
	.dwattr $C$DW$161, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$161, DW_AT_TI_max_frame_size(-20)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 490,column 1,is_stmt,address _synfpga,isa 0

	.dwfde $C$DW$CIE, _synfpga
$C$DW$162	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$162, DW_AT_name("bRead")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 489 | void synfpga(bool bRead)  //»¹²»ÄÜÖØÐÂÍ¬²½, ½ö½öÏÔÊ¾¶øÒÑ               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _synfpga                      FR SIZE:  18           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 18 Auto,  0 SOE     *
;***************************************************************

_synfpga:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#18                ; [CPU_U] 
	.dwcfi	cfa_offset, -20
;* AL    assigned to _bRead
$C$DW$163	.dwtag  DW_TAG_variable
	.dwattr $C$DW$163, DW_AT_name("bRead")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_bRead")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg0]

$C$DW$164	.dwtag  DW_TAG_variable
	.dwattr $C$DW$164, DW_AT_name("pc1")
	.dwattr $C$DW$164, DW_AT_TI_symbol_name("_pc1")
	.dwattr $C$DW$164, DW_AT_type(*$C$DW$T$240)
	.dwattr $C$DW$164, DW_AT_location[DW_OP_breg20 -9]

$C$DW$165	.dwtag  DW_TAG_variable
	.dwattr $C$DW$165, DW_AT_name("pc2")
	.dwattr $C$DW$165, DW_AT_TI_symbol_name("_pc2")
	.dwattr $C$DW$165, DW_AT_type(*$C$DW$T$240)
	.dwattr $C$DW$165, DW_AT_location[DW_OP_breg20 -18]

;----------------------------------------------------------------------
; 491 | const char *pc;                                                        
; 492 | //int data;                                                            
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 494,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 494 | const char pc1[9]="SynFpWr ";                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |494| 
        SUBB      XAR4,#9               ; [CPU_U] |494| 
        MOVZ      AR4,AR4               ; [CPU_] |494| 
        MOVL      XAR7,#_$P$T0$1        ; [CPU_U] |494| 
        RPT       #8
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |494| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 495,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 495 | const char pc2[9]="SynFpRd ";                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |495| 
        SUBB      XAR4,#18              ; [CPU_U] |495| 
        MOVZ      AR4,AR4               ; [CPU_] |495| 
        MOVL      XAR7,#_$P$T1$2        ; [CPU_U] |495| 
        RPT       #8
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |495| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 496,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 496 | if(bRead)       pc = pc2;                                              
; 497 | else            pc = pc1;                                              
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |496| 
        B         $C$L28,EQ             ; [CPU_] |496| 
        ; branchcc occurs ; [] |496| 
        MOVZ      AR4,SP                ; [CPU_] |496| 
        SUBB      XAR4,#18              ; [CPU_U] |496| 
        MOVZ      AR4,AR4               ; [CPU_] |496| 
        B         $C$L29,UNC            ; [CPU_] |496| 
        ; branch occurs ; [] |496| 
$C$L28:    
        MOVZ      AR4,SP                ; [CPU_] |496| 
        SUBB      XAR4,#9               ; [CPU_U] |496| 
        MOVZ      AR4,AR4               ; [CPU_] |496| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 498,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 498 | ScibSendDataInInterrupt(pc);  //ÏÔÊ¾                                   
; 500 | //Í¬²½                                                                 
; 501 | if(bEnFpgaSny)                                                         
; 503 |         //int i;                                                       
; 504 |         //for(i=0; i<16 ; i++)                                         
; 505 |         //{                                                            
; 506 |         //      while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 507 |         //      SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 508 |         //      SpiaRegs.SPITXBUF = 0xFFFF;
;     |  //·¢ËÍ                                                                
; 509 |         //}                                                            
;----------------------------------------------------------------------
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |498| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |498| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 512,column 1,is_stmt,isa 0
        SUBB      SP,#18                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$161, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$161, DW_AT_TI_end_line(0x200)
	.dwattr $C$DW$161, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$161

	.sect	".text"
	.clink
	.global	_FpgaWriteErrorAdd

$C$DW$168	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$168, DW_AT_name("FpgaWriteErrorAdd")
	.dwattr $C$DW$168, DW_AT_low_pc(_FpgaWriteErrorAdd)
	.dwattr $C$DW$168, DW_AT_high_pc(0x00)
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$168, DW_AT_external
	.dwattr $C$DW$168, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$168, DW_AT_TI_begin_line(0x202)
	.dwattr $C$DW$168, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$168, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 515,column 1,is_stmt,address _FpgaWriteErrorAdd,isa 0

	.dwfde $C$DW$CIE, _FpgaWriteErrorAdd
$C$DW$169	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$169, DW_AT_name("bAdd")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_bAdd")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 514 | void FpgaWriteErrorAdd(int bAdd)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FpgaWriteErrorAdd            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FpgaWriteErrorAdd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bAdd
$C$DW$170	.dwtag  DW_TAG_variable
	.dwattr $C$DW$170, DW_AT_name("bAdd")
	.dwattr $C$DW$170, DW_AT_TI_symbol_name("_bAdd")
	.dwattr $C$DW$170, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$170, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 516,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | if(bAdd)                                                               
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |516| 
        B         $C$L30,EQ             ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 518,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | FpgaWriteErrorCnt++;                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaWriteErrorCnt ; [CPU_U] 
        INC       @_FpgaWriteErrorCnt   ; [CPU_] |518| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 519,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | synfpga(FPGAWRITE);     //ÏÔÊ¾                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |519| 
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_synfpga")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_synfpga             ; [CPU_] |519| 
        ; call occurs [#_synfpga] ; [] |519| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 520,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 520 | if(FpgaWriteErrorCnt >= 10) BadFpgaWrite = 1;                          
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaWriteErrorCnt ; [CPU_U] 
        MOV       AL,@_FpgaWriteErrorCnt ; [CPU_] |520| 
        CMPB      AL,#10                ; [CPU_] |520| 
        B         $C$L31,LT             ; [CPU_] |520| 
        ; branchcc occurs ; [] |520| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 520,column 31,is_stmt,isa 0
        MOVB      @_BadFpgaWrite,#1,UNC ; [CPU_] |520| 
        B         $C$L31,UNC            ; [CPU_] |520| 
        ; branch occurs ; [] |520| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 522,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 522 | else     FpgaWriteErrorCnt = 0;                                        
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaWriteErrorCnt ; [CPU_U] 
        MOV       @_FpgaWriteErrorCnt,#0 ; [CPU_] |522| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 523,column 1,is_stmt,isa 0
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$168, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$168, DW_AT_TI_end_line(0x20b)
	.dwattr $C$DW$168, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$168

	.sect	".text"
	.clink
	.global	_FpgaReadErrorAdd

$C$DW$173	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$173, DW_AT_name("FpgaReadErrorAdd")
	.dwattr $C$DW$173, DW_AT_low_pc(_FpgaReadErrorAdd)
	.dwattr $C$DW$173, DW_AT_high_pc(0x00)
	.dwattr $C$DW$173, DW_AT_TI_symbol_name("_FpgaReadErrorAdd")
	.dwattr $C$DW$173, DW_AT_external
	.dwattr $C$DW$173, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$173, DW_AT_TI_begin_line(0x20c)
	.dwattr $C$DW$173, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$173, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 525,column 1,is_stmt,address _FpgaReadErrorAdd,isa 0

	.dwfde $C$DW$CIE, _FpgaReadErrorAdd
$C$DW$174	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$174, DW_AT_name("bAdd")
	.dwattr $C$DW$174, DW_AT_TI_symbol_name("_bAdd")
	.dwattr $C$DW$174, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$174, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 524 | void FpgaReadErrorAdd(int bAdd)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _FpgaReadErrorAdd             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_FpgaReadErrorAdd:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _bAdd
$C$DW$175	.dwtag  DW_TAG_variable
	.dwattr $C$DW$175, DW_AT_name("bAdd")
	.dwattr $C$DW$175, DW_AT_TI_symbol_name("_bAdd")
	.dwattr $C$DW$175, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$175, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 526,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 526 | if(bAdd)                                                               
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |526| 
        B         $C$L32,EQ             ; [CPU_] |526| 
        ; branchcc occurs ; [] |526| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 528,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 528 | FpgaReadErrorCnt++;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaReadErrorCnt ; [CPU_U] 
        INC       @_FpgaReadErrorCnt    ; [CPU_] |528| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 529,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | synfpga(FPGAREAD);      //ÏÔÊ¾                                         
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |529| 
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_synfpga")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_synfpga             ; [CPU_] |529| 
        ; call occurs [#_synfpga] ; [] |529| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 530,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | if(FpgaReadErrorCnt >= 200)                                            
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaReadErrorCnt ; [CPU_U] 
        MOV       AL,@_FpgaReadErrorCnt ; [CPU_] |530| 
        CMPB      AL,#200               ; [CPU_] |530| 
        B         $C$L33,LT             ; [CPU_] |530| 
        ; branchcc occurs ; [] |530| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 531,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 531 | BadFpgaRead = 1;                                                       
;----------------------------------------------------------------------
        MOVB      @_BadFpgaRead,#1,UNC  ; [CPU_] |531| 
        B         $C$L33,UNC            ; [CPU_] |531| 
        ; branch occurs ; [] |531| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 533,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 533 | else     FpgaReadErrorCnt = 0;                                         
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaReadErrorCnt ; [CPU_U] 
        MOV       @_FpgaReadErrorCnt,#0 ; [CPU_] |533| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 534,column 1,is_stmt,isa 0
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$173, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$173, DW_AT_TI_end_line(0x216)
	.dwattr $C$DW$173, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$173

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_xint3_isr

$C$DW$178	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$178, DW_AT_name("xint3_isr")
	.dwattr $C$DW$178, DW_AT_low_pc(_xint3_isr)
	.dwattr $C$DW$178, DW_AT_high_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_xint3_isr")
	.dwattr $C$DW$178, DW_AT_external
	.dwattr $C$DW$178, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$178, DW_AT_TI_begin_line(0x230)
	.dwattr $C$DW$178, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$178, DW_AT_TI_interrupt
	.dwattr $C$DW$178, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 561,column 1,is_stmt,address _xint3_isr,isa 0

	.dwfde $C$DW$CIE, _xint3_isr
;----------------------------------------------------------------------
; 560 | interrupt void xint3_isr(void)                                         
; 562 | //      unsigned int i,cnt,len;                                        
; 563 | //      unsigned int data[2];                                          
; 564 | //      struct FPGAData_var      fpgadata;                             
; 565 | //      //struct FPGAData_var * pcmd = &fpgadata;                      
; 566 | //      struct command_regs* p0;        // *p1;                        
; 567 | //      const char pl[8]="ReCrc ";                                     
; 568 | //      const char * pc;                                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _xint3_isr                    FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_xint3_isr:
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
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 570,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | OSIntEnter();                                                          
;----------------------------------------------------------------------
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$179, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |570| 
        ; call occurs [#_OSIntEnter] ; [] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | BSP_IntEn(BSP_INT_ID_INT12); // ¿ªÆô×éÖÐ¶Ï                             
; 573 | //----- ÉèÖÃ Ð´ FPGA ---------                                         
;----------------------------------------------------------------------
        MOVB      AL,#12                ; [CPU_] |571| 
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$180, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |571| 
        ; call occurs [#_BSP_IntEn] ; [] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | if(bSetFpga)                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_bSetFpga         ; [CPU_U] 
        MOV       AL,@_bSetFpga         ; [CPU_] |574| 
        B         $C$L34,EQ             ; [CPU_] |574| 
        ; branchcc occurs ; [] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 575,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | SetSem_Flg(0x4000);     // Ð´ FPGA                                     
; 577 | // Acknowledge this interrupt to get more from group 1                 
;----------------------------------------------------------------------
        MOVL      XAR4,#16384           ; [CPU_U] |575| 
        MOVL      ACC,XAR4              ; [CPU_] |575| 
$C$DW$181	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$181, DW_AT_low_pc(0x00)
	.dwattr $C$DW$181, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$181, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |575| 
        ; call occurs [#_SetSem_Flg] ; [] |575| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 578,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP12;                               
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOV       @_PieCtrlRegs+1,#2048 ; [CPU_] |578| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 579,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 579 | OSIntExit();                                                           
;----------------------------------------------------------------------
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$182, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |579| 
        ; call occurs [#_OSIntExit] ; [] |579| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 580,column 1,is_stmt,isa 0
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
$C$DW$183	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$183, DW_AT_low_pc(0x00)
	.dwattr $C$DW$183, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$178, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$178, DW_AT_TI_end_line(0x244)
	.dwattr $C$DW$178, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$178

	.sect	".text"
	.clink
	.global	_NeedWangZhenFlag

$C$DW$184	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$184, DW_AT_name("NeedWangZhenFlag")
	.dwattr $C$DW$184, DW_AT_low_pc(_NeedWangZhenFlag)
	.dwattr $C$DW$184, DW_AT_high_pc(0x00)
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_NeedWangZhenFlag")
	.dwattr $C$DW$184, DW_AT_external
	.dwattr $C$DW$184, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$184, DW_AT_TI_begin_line(0x250)
	.dwattr $C$DW$184, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$184, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 593,column 1,is_stmt,address _NeedWangZhenFlag,isa 0

	.dwfde $C$DW$CIE, _NeedWangZhenFlag
;----------------------------------------------------------------------
; 592 | void NeedWangZhenFlag() // ÇåÍêÕûÐÔ±êÖ¾                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _NeedWangZhenFlag             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_NeedWangZhenFlag:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 594,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 594 | SetWangZhenFlag(); // ÉèÖÃÐèÍêÕûÐÔ£¬ ÆäÊµÊÇ Çå³ýÍêÕû±êÖ¾               
;----------------------------------------------------------------------
$C$DW$185	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$185, DW_AT_low_pc(0x00)
	.dwattr $C$DW$185, DW_AT_name("_SetWangZhenFlag")
	.dwattr $C$DW$185, DW_AT_TI_call

        LCR       #_SetWangZhenFlag     ; [CPU_] |594| 
        ; call occurs [#_SetWangZhenFlag] ; [] |594| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 595,column 1,is_stmt,isa 0
$C$DW$186	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$186, DW_AT_low_pc(0x00)
	.dwattr $C$DW$186, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$184, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$184, DW_AT_TI_end_line(0x253)
	.dwattr $C$DW$184, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$184

	.sect	".text"
	.clink
	.global	_ClearWangZhenFlag

$C$DW$187	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$187, DW_AT_name("ClearWangZhenFlag")
	.dwattr $C$DW$187, DW_AT_low_pc(_ClearWangZhenFlag)
	.dwattr $C$DW$187, DW_AT_high_pc(0x00)
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_ClearWangZhenFlag")
	.dwattr $C$DW$187, DW_AT_external
	.dwattr $C$DW$187, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$187, DW_AT_TI_begin_line(0x255)
	.dwattr $C$DW$187, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$187, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 598,column 1,is_stmt,address _ClearWangZhenFlag,isa 0

	.dwfde $C$DW$CIE, _ClearWangZhenFlag
;----------------------------------------------------------------------
; 597 | void ClearWangZhenFlag() // Çå³ýÐèÒªÍêÕûÐÔ±êÖ¾                         
; 599 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearWangZhenFlag            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearWangZhenFlag:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 601,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 601 | if(bLineWangZhen) return;                                              
; 602 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVW      DP,#_bLineWangZhen    ; [CPU_U] 
        MOV       AL,@_bLineWangZhen    ; [CPU_] |601| 
        B         $C$L35,NEQ            ; [CPU_] |601| 
        ; branchcc occurs ; [] |601| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 603,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 603 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |603| 
        ; call occurs [#_CPU_SR_Save] ; [] |603| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 604,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | bLineWangZhen = 1; // 1 ±íÊ¾ÒÑÍêÕû £¬ ²»ÐèÒª ÍêÕûÐÔ                    
;----------------------------------------------------------------------
        MOVW      DP,#_bLineWangZhen    ; [CPU_U] 
        MOVB      @_bLineWangZhen,#1,UNC ; [CPU_] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 605,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 605 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |605| 
        ; call occurs [#_CPU_SR_Restore] ; [] |605| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 606,column 1,is_stmt,isa 0
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$187, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$187, DW_AT_TI_end_line(0x25e)
	.dwattr $C$DW$187, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$187

	.sect	".text"
	.clink
	.global	_EventWriteFpga

$C$DW$191	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$191, DW_AT_name("EventWriteFpga")
	.dwattr $C$DW$191, DW_AT_low_pc(_EventWriteFpga)
	.dwattr $C$DW$191, DW_AT_high_pc(0x00)
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_EventWriteFpga")
	.dwattr $C$DW$191, DW_AT_external
	.dwattr $C$DW$191, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$191, DW_AT_TI_begin_line(0x261)
	.dwattr $C$DW$191, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$191, DW_AT_TI_max_frame_size(-48)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 610,column 1,is_stmt,address _EventWriteFpga,isa 0

	.dwfde $C$DW$CIE, _EventWriteFpga
;----------------------------------------------------------------------
; 609 | void EventWriteFpga() // Ð´ FPGA                                       
; 611 | unsigned int i,cnt,len;                                                
; 612 | unsigned int data[2];                                                  
; 613 | struct FPGAData_var      fpgadata;                                     
; 614 | //struct FPGAData_var * pcmd = &fpgadata;                              
; 615 | struct command_regs* p0;        // *p1;                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EventWriteFpga               FR SIZE:  46           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 33 Auto, 10 SOE     *
;***************************************************************

_EventWriteFpga:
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
        ADDB      SP,#36                ; [CPU_U] 
	.dwcfi	cfa_offset, -48
;* AR0   assigned to _i
$C$DW$192	.dwtag  DW_TAG_variable
	.dwattr $C$DW$192, DW_AT_name("i")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$192, DW_AT_location[DW_OP_reg4]

;* AR1   assigned to _cnt
$C$DW$193	.dwtag  DW_TAG_variable
	.dwattr $C$DW$193, DW_AT_name("cnt")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$193, DW_AT_location[DW_OP_reg6]

;* AR3   assigned to _len
$C$DW$194	.dwtag  DW_TAG_variable
	.dwattr $C$DW$194, DW_AT_name("len")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$194, DW_AT_location[DW_OP_reg10]

;* AR2   assigned to _pc
$C$DW$195	.dwtag  DW_TAG_variable
	.dwattr $C$DW$195, DW_AT_name("pc")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$164)
	.dwattr $C$DW$195, DW_AT_location[DW_OP_reg8]

$C$DW$196	.dwtag  DW_TAG_variable
	.dwattr $C$DW$196, DW_AT_name("bRepeat")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_bRepeat")
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$196, DW_AT_location[DW_OP_breg20 -35]

$C$DW$197	.dwtag  DW_TAG_variable
	.dwattr $C$DW$197, DW_AT_name("data")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$226)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_breg20 -4]

$C$DW$198	.dwtag  DW_TAG_variable
	.dwattr $C$DW$198, DW_AT_name("fpgadata")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_fpgadata")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_breg20 -26]

$C$DW$199	.dwtag  DW_TAG_variable
	.dwattr $C$DW$199, DW_AT_name("pl")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_pl")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$241)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_breg20 -34]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 616,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | const char pl[8]="ReCrc ";                                             
; 617 | const char * pc;                                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |616| 
        SUBB      XAR4,#34              ; [CPU_U] |616| 
        MOVZ      AR4,AR4               ; [CPU_] |616| 
        MOVL      XAR7,#_$P$T2$3        ; [CPU_U] |616| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |616| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 618,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 618 | int bRepeat = 2;                                                       
; 619 | CPU_SR_ALLOC();                                                        
; 620 | I32 PenDown_Distance_old;                                              
; 623 | //###########################·¢ËÍÔË¶¯¿ØÖÆÃüÁî########################  
;----------------------------------------------------------------------
        MOV       *-SP[35],#2           ; [CPU_] |618| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 624,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$200	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$200, DW_AT_low_pc(0x00)
	.dwattr $C$DW$200, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$200, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |624| 
        ; call occurs [#_CPU_SR_Save] ; [] |624| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 625,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 625 | NoFpgaINTtime = 0;      //FPGAÖÐ¶Ï¿´ÃÅ¹·Çå0                            
;----------------------------------------------------------------------
        MOVW      DP,#_NoFpgaINTtime    ; [CPU_U] 
        MOV       @_NoFpgaINTtime,#0    ; [CPU_] |625| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 626,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | bFpgaFull = 0;  // ÓÃ ÓÚ ÎÞ ¶Ó ÁÐ Óë FPGA Í¬ ²½                        
;----------------------------------------------------------------------
        MOV       @_bFpgaFull,#0        ; [CPU_] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 627,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 627 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$201	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$201, DW_AT_low_pc(0x00)
	.dwattr $C$DW$201, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$201, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |627| 
        ; call occurs [#_CPU_SR_Restore] ; [] |627| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 628,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | if(!bLineWangZhen)  { // ÎÞÍêÕû±êÖ¾  ÔòÅÐ¶Ï                            
;----------------------------------------------------------------------
        MOVW      DP,#_bLineWangZhen    ; [CPU_U] 
        MOV       AL,@_bLineWangZhen    ; [CPU_] |628| 
        B         $C$L37,NEQ            ; [CPU_] |628| 
        ; branchcc occurs ; [] |628| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 629,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | if(GetQueueLength() <(Qsize-10) && MotionTime < 0.01 ) // 10ms         
;----------------------------------------------------------------------
$C$DW$202	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$202, DW_AT_low_pc(0x00)
	.dwattr $C$DW$202, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$202, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |629| 
        ; call occurs [#_GetQueueLength] ; [] |629| 
        CMP       AL,#390               ; [CPU_] |629| 
        B         $C$L36,GEQ            ; [CPU_] |629| 
        ; branchcc occurs ; [] |629| 
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVIZ     R0H,#15395            ; [CPU_] |629| 
        MOV32     R1H,@_MotionTime      ; [CPU_] |629| 
        MOVXI     R0H,#55050            ; [CPU_] |629| 
        CMPF32    R1H,R0H               ; [CPU_] |629| 
        MOVST0    ZF, NF                ; [CPU_] |629| 
        B         $C$L36,GEQ            ; [CPU_] |629| 
        ; branchcc occurs ; [] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 631,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | WFpgaCnt++;                                                            
; 632 | if(WFpgaCnt < 50)       goto   Xint_endloop;//Î´µ½ 9 ÔòÅÐ¶Ï £¬9 ´Î ºóÎÞ
;     | Ìõ¼þ ¶ÁÊý¾Ý                                                            
; 633 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        INC       @_WFpgaCnt            ; [CPU_] |631| 
        MOV       AL,@_WFpgaCnt         ; [CPU_] |631| 
        CMPB      AL,#50                ; [CPU_] |631| 
        B         $C$L119,LO            ; [CPU_] |631| 
        ; branchcc occurs ; [] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 634,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | bLineWangZhen = 1;                                                     
;----------------------------------------------------------------------
        MOVB      @_bLineWangZhen,#1,UNC ; [CPU_] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 635,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 635 | }else{                                                                 
; 636 |         //ESTOP0;                                                      
;----------------------------------------------------------------------
        B         $C$L37,UNC            ; [CPU_] |635| 
        ; branch occurs ; [] |635| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 637,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | bLineWangZhen = 1;                                                     
; 640 | //---------------------------                                          
;----------------------------------------------------------------------
        MOVW      DP,#_bLineWangZhen    ; [CPU_U] 
        MOVB      @_bLineWangZhen,#1,UNC ; [CPU_] |637| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 641,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 641 | WFpgaCnt = 0; //Çå0                                                    
;----------------------------------------------------------------------
        MOV       @_WFpgaCnt,#0         ; [CPU_] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 642,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 642 | if(BadFpgaWrite)        goto   Xint_endloop;            //ÒÑ³ö´íºÜ¶à´Î
;     | ×ª³ö¿Ú                                                                 
; 643 | //if(FpgaVersion >= 216)  bRepeat = 6; // Ò»´Î ×î¶à 5*6 = 30Ö¡£¬ Ò»Ö¡ 1
;     | 6bytes ,total = 480bytes                                               
;----------------------------------------------------------------------
        MOV       AL,@_BadFpgaWrite     ; [CPU_] |642| 
        B         $C$L119,NEQ           ; [CPU_] |642| 
        ; branchcc occurs ; [] |642| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 644,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 644 | pc = pl;                                                               
; 646 | REPEATLOOP:  // ¶à·¢ 2 ¸ö£¬ÓÉ bRepeat ±êÖ¾ ¶¨                          
; 647 | //-------------------È¡¶ÓÁÐÊý¾Ý1--------------------------             
; 648 | p0 =  GetpHead();                                                      
; 649 | len = GetQueueLength();                                                
; 651 | MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;     
; 652 | PenDown_Distance_old = PenDown_Distance;                               
; 653 | if(ReadOut(&(fpgadata.Motioncmd1)))                                    
; 655 |         if(!ReadOut(&(fpgadata.Motioncmd2)))                           
; 657 |                 ClearCmd(&(fpgadata.Motioncmd2)); //µÚ2ÃüÁî0           
; 660 | else  goto Xint_endloop;                //×ª³ö¿Ú                       
; 661 | //----------------·¢ËÍÃüÁîÊý¾Ý1 ,×ó¶Ô----------------------            
; 662 | for(i=0; i<7 ; i++)                                                    
; 664 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 665 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 666 |         SpiaRegs.SPITXBUF = pd1[i];                             //·¢ËÍ 
; 668 | for(i=0; i<7 ; i++)                                                    
; 670 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 671 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 672 |         SpiaRegs.SPITXBUF = pd2[i];                             //·¢ËÍ 
; 675 | data[0] = ReCalculateFpgaData_crc(&fpgadata);                          
; 676 | data[1] = (data[0]<<8);                                                
; 677 | for(i=0; i<2 ; i++)                                                    
; 679 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 680 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 681 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 683 | //---------·¢ËÍ³É¹¦È·ÈÏ1-----------------------------------            
; 684 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 685 | cnt = 0;                                                               
; 686 | do{                                                                    
; 687 |         if(IsSendSucced(1)) break;                                     
; 688 |         US_DELAY(2);    //ÑÓ³Ù1us                                      
; 689 |         if(IsSendSucced(1)) break;                                     
; 690 |         US_DELAY(2);                                                   
; 691 |         if(IsSendSucced(1)) break;                                     
; 692 |         cnt++;                                                         
; 693 |         if(cnt >= 3) break;                                            
; 694 |         // ÖØ ·¢                                                       
; 695 |         ScibSendDataInInterrupt(pc);                                   
; 696 |         data[0] = ReCalculateFpgaData_crc(&fpgadata);                  
; 697 |         data[1] = (data[0]<<8);                                        
; 698 |         WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 700 |         for(i=0; i<7 ; i++)                                            
; 702 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 703 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 704 |                 SpiaRegs.SPITXBUF = pd1[i];
;     |  //·¢ËÍ                                                                
; 706 |         for(i=0; i<7 ; i++)                                            
; 708 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //ÉÄÜËÀ
;     | »                                                                      
; 709 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 710 |                 SpiaRegs.SPITXBUF = pd2[i];
;     |  //·¢ËÍ                                                                
; 713 |         for(i=0; i<2 ; i++)                                            
; 715 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 716 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 717 |                 SpiaRegs.SPITXBUF = data[i];
;     |  //·¢ËÍ                                                                
; 720 |         while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜ
;     | ËÀ»ú                                                                   
; 722 | }while(1);                                                             
; 723 | if(cnt >=3)                                                            
; 725 |         pc = "Wer1 ";                                                  
; 726 |         ScibSendDataInInterrupt(pc);                                   
; 727 |         //ScibSendStrInInterrupt(pd1,pd2,data); //½«Êý¾ÝÃüÁî·¢ËÍÏÔÊ¾   
; 728 |         MotionTime = MotionTime_old;   MotionDistance = MotionDistance_
;     | old;                                                                   
; 729 |         PenDown_Distance = PenDown_Distance_old;                       
; 730 |         RestorepHead(p0,len);                   //»Ö¸´Êý¾ÝÖ¸Õë         
; 731 |         WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR1); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 732 |         FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 733 |         goto   Xint_endloop;            //×ª³ö¿Ú                       
; 735 | else    FpgaWriteErrorAdd(0);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 737 | //-----------------------È¡µÚ2¸öÊý¾Ý-------------------------          
; 738 | if(bLineWangZhen == 0) goto Xint_endloop;               //×ª           
; 739 | p0  = GetpHead();                                                      
; 740 | len = GetQueueLength();                                                
; 741 | MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;     
; 742 | PenDown_Distance_old = PenDown_Distance;                               
; 743 | if(ReadOut(&(fpgadata.Motioncmd1)))                                    
; 745 |         if(!ReadOut(&(fpgadata.Motioncmd2)))                           
; 747 |                 ClearCmd(&(fpgadata.Motioncmd2)); //µÚ2ÃüÁîÇå0         
; 750 | else   goto Xint_endloop;               //×ª                           
; 751 | //----------------·¢ÍÃüîÊý¾Ý2   ,×ó¶Ô----------------------            
; 752 | for(i=0; i<7 ; i++)                                                    
; 754 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 755 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 756 |         SpiaRegs.SPITXBUF = pd1[i];                             //·¢ËÍ 
; 758 | for(i=0; i<7 ; i++)                                                    
; 760 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 761 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 762 |         SpiaRegs.SPITXBUF = pd2[i];                             //·¢ËÍ 
; 765 | data[0] = ReCalculateFpgaData_crc(&fpgadata);                          
; 766 | data[1] = (data[0]<<8);                                                
; 767 | for(i=0; i<2 ; i++)                                                    
; 769 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 770 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 771 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 773 | //---------·¢ËÍ³É¹¦È·ÈÏ2-----------------------------------            
; 774 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 775 | cnt = 0;                                                               
; 776 | do{                                                                    
; 778 |         if(IsSendSucced(1)) break;                                     
; 779 |         US_DELAY(2);    //ÑÓ³Ù1us                                      
; 780 |         if(IsSendSucced(1)) break;                                     
; 781 |         US_DELAY(2);                                                   
; 782 |         if(IsSendSucced(1)) break;                                     
; 783 |         cnt++;                                                         
; 784 |         if(cnt >= 3) break;                                            
; 785 |         //ÖØ·¢                                                         
; 786 |         ScibSendDataInInterrupt(pc);                                   
; 787 |         data[0] = ReCalculateFpgaData_crc(&fpgadata);                  
; 788 |         data[1] = (data[0]<<8);                                        
; 789 |         WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 791 |         for(i=0; i<7 ; i++)                                            
; 793 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 794 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 795 |                 SpiaRegs.SPITXBUF = pd1[i];
;     |  //·¢ËÍ                                                                
; 797 |         for(i=0; i<7 ; i++)                                            
; 799 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 800 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 801 |                 SpiaRegs.SPITXBUF = pd2[i];
;     |  //·¢ËÍ                                                                
; 804 |         for(i=0; i<2 ; i++)                                            
; 806 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 807 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 808 |                 SpiaRegs.SPITXBUF = data[i];
;     |  //·¢ËÍ                                                                
; 811 |         while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜ
;     | ËÀ»ú                                                                   
; 813 | }while(1);                                                             
; 814 | if(cnt >=3)                                                            
; 816 |         pc = "Wer2 ";                                                  
; 817 |         ScibSendDataInInterrupt(pc);                                   
; 818 |         //ScibSendStrInInterrupt(pd1,pd2,data); //½«Êý¾ÝÃüÁî·¢ËÍÏÔÊ¾   
; 819 |         MotionTime = MotionTime_old;   MotionDistance = MotionDistance_
;     | old;                                                                   
; 820 |         PenDown_Distance = PenDown_Distance_old;                       
; 821 |         RestorepHead(p0,len);                   //»Ö¸´Êý¾ÝÖ¸Õë         
; 822 |         WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR2); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 823 |         FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 824 |         //synfpga();    // FPGA                                        
; 825 |         goto   Xint_endloop;            //×ª³ö¿Ú                       
; 827 | else    FpgaWriteErrorAdd(0);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 829 | //-----------------------È¡µÚ3¸öÊý¾Ý-------------------------          
; 830 | if(bLineWangZhen == 0) goto Xint_endloop;               //×ª           
; 831 | p0  = GetpHead();                                                      
; 832 | len = GetQueueLength();                                                
; 833 | MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;     
; 834 | PenDown_Distance_old = PenDown_Distance;                               
; 835 | if(ReadOut(&(fpgadata.Motioncmd1)))                                    
; 837 |         if(!ReadOut(&(fpgadata.Motioncmd2)))                           
; 839 |                 ClearCmd(&(fpgadata.Motioncmd2)); //µÚ2ÃüÁîÇå0         
; 842 | else   goto Xint_endloop;               //×ª³ö¿Ú                       
; 843 | //----------------·¢ËÍÃüÁîÊý¾Ý3 ,×ó¶Ô----------------------            
; 844 | for(i=0; i<7 ; i++)                                                    
; 846 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 847 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±ê         
; 848 |         SpiaRegs.SPITXBUF = pd1[i];                             //·¢ËÍ 
; 850 | for(i=0; i<7 ; i++)                                                    
; 852 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 853 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 854 |         SpiaRegs.SPITXBUF = pd2[i];                             //·¢ËÍ 
; 857 | data[0] = ReCalculateFpgaData_crc(&fpgadata);                          
; 858 | data[1] = (data[0]<<8);                                                
; 859 | for(i=0; i<2 ; i++)                                                    
; 861 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 862 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 863 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 865 | //---------·¢ËÍ³É¹¦È·ÈÏ3-----------------------------------            
; 866 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 867 | cnt = 0;                                                               
; 868 | do{                                                                    
; 870 |         if(IsSendSucced(1)) break;                                     
; 871 |         US_DELAY(2);    //ÑÓ³Ù1us                                      
; 872 |         if(IsSendSucced(1)) break;                                     
; 873 |         US_DELAY(2);                                                   
; 874 |         if(IsSendSucced(1)) break;                                     
; 875 |         cnt++;                                                         
; 876 |         if(cnt >= 3) break;                                            
; 877 |         //ÖØ·¢                                                         
; 878 |         ScibSendDataInInterrupt(pc);                                   
; 879 |         data[0] = ReCalculateFpgaData_crc(&fpgadata);                  
; 880 |         data[1] = (data[0]<<8);                                        
; 881 |         WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 883 |         for(i=0; i<7 ; i++)                                            
; 885 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 886 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 887 |                 SpiaRegs.SPITXBUF = pd1[i];
;     |  //·¢ËÍ                                                                
; 889 |         for(i=0; i<7 ; i++)                                            
; 891 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 892 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 893 |                 SpiaRegs.SPITXBUF = pd2[i];
;     |  //·¢ËÍ                                                                
; 896 |         for(i=0; i<2 ; i++)                                            
; 898 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 899 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 900 |                 SpiaRegs.SPITXBUF = data[i];
;     |  //·¢ËÍ                                                                
; 903 |         while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜ
;     | ËÀ»ú                                                                   
; 905 | }while(1);                                                             
; 906 | if(cnt >=3)                                                            
; 908 |         pc = "Wer3 ";                                                  
; 909 |         ScibSendDataInInterrupt(pc);                                   
; 910 |         //ScibSendStrInInterrupt(pd1,pd2,data); //½«Êý¾ÝÃüÁî·¢ËÍÏÔÊ¾   
; 911 |         MotionTime = MotionTime_old;   MotionDistance = MotionDistance_
;     | old;                                                                   
; 912 |         PenDown_Distance = PenDown_Distance_old;                       
; 913 |         RestorepHead(p0,len);                   //»Ö¸´ÊýÕë             
; 914 |         WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR3); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 915 |         FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 916 |         goto   Xint_endloop;            //×ª³ö¿Ú                       
; 918 | else            FpgaWriteErrorAdd(0);   //ÏÔÊ¾ ²¢ ¼Æ´Î                 
; 920 | //-----------------------È¡µÚ4¸öÊý¾Ý-------------------------          
; 921 | if(bLineWangZhen == 0) goto Xint_endloop;               //×ª           
; 922 | p0 = GetpHead();                                                       
; 923 | len = GetQueueLength();                                                
; 924 | MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;     
; 925 | PenDown_Distance_old = PenDown_Distance;                               
; 926 | if(ReadOut(&(fpgadata.Motioncmd1)))                                    
; 928 |         if(!ReadOut(&(fpgadata.Motioncmd2)))                           
; 930 |                 ClearCmd(&(fpgadata.Motioncmd2)); //µÚ2ÃüÁîÇå0         
; 933 | else   goto Xint_endloop;               //×ª³ö¿Ú                       
; 934 | //----------------·¢ËÍÃüÁîÊý¾Ý4 ,×ó¶Ô----------------------            
; 935 | for(i=0; i<7 ; i++)                                                    
; 937 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 938 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 939 |         SpiaRegs.SPITXBUF = pd1[i];                             //·¢ËÍ 
; 941 | for(i=0; i<7 ; i++)                                                    
; 943 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 944 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //å±êÖ         
; 945 |         SpiaRegs.SPITXBUF = pd2[i];                             //·¢ËÍ 
; 948 | data[0] = ReCalculateFpgaData_crc(&fpgadata);                          
; 949 | data[1] = (data[0]<<8);                                                
; 950 | for(i=0; i<2 ; i++)                                                    
; 952 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 953 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 954 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 956 | //---------·¢ËÍ³É¹¦È·ÈÏ4-----------------------------------            
; 957 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 958 | cnt = 0;                                                               
; 959 | do{                                                                    
; 961 |         if(IsSendSucced(1)) break;                                     
; 962 |         US_DELAY(2);    //ÑÓ³Ù1us                                      
; 963 |         if(IsSendSucced(1)) break;                                     
; 964 |         US_DELAY(2);                                                   
; 965 |         if(IsSendSucced(1)) break;                                     
; 966 |         cnt++;                                                         
; 967 |         if(cnt >= 3) break;                                            
; 968 |         //ÖØ·¢                                                         
; 969 |         ScibSendDataInInterrupt(pc);                                   
; 970 |         data[0] = ReCalculateFpgaData_crc(&fpgadata);                  
; 971 |         data[1] = (data[0]<<8);                                        
; 972 |         WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 973 |         for(i=0; i<7 ; i++)                                            
; 975 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 976 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 977 |                 SpiaRegs.SPITXBUF = pd1[i];
;     |  //·¢ËÍ                                                                
; 979 |         for(i=0; i<7 ; i++)                                            
; 981 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 982 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 983 |                 SpiaRegs.SPITXBUF = pd2[i];
;     |  //¢Ë                                                                  
; 986 |         for(i=0; i<2 ; i++)                                            
; 988 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 989 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 990 |                 SpiaRegs.SPITXBUF = data[i];
;     |  //·¢ËÍ                                                                
; 993 |         while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÜË
;     | À»                                                                     
; 995 | }while(1);                                                             
; 996 | if(cnt >=3)                                                            
; 998 |         pc = "Wer4 ";                                                  
; 999 |         ScibSendDataInInterrupt(pc);    //ÏÔÊ¾                         
; 1000 |         //ScibSendStrInInterrupt(pd1,pd2,data); //½«Êý¾ÝÃüÁî·¢ËÍÏÔÊ¾   
; 1001 |         MotionTime = MotionTime_old;   MotionDistance = MotionDistance_
;     | old;                                                                   
; 1002 |         PenDown_Distance = PenDown_Distance_old;                       
; 1003 |         RestorepHead(p0,len);                   //»Ö¸´Êý¾ÝÖ¸Õë         
; 1004 |         WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR4); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 1005 |         FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 1006 |         goto   Xint_endloop;            //×ª³ö¿Ú                       
; 1008 | else    FpgaWriteErrorAdd(0);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 1010 | //-----------------------È¡µÚ5¸öÊý¾Ý-------------------------          
; 1011 | if(bLineWangZhen == 0) goto Xint_endloop;               //×ª           
; 1012 | p0 = GetpHead();                                                       
; 1013 | len = GetQueueLength();                                                
; 1014 | MotionTime_old = MotionTime;  MotionDistance_old = MotionDistance;     
; 1015 | PenDown_Distance_old = PenDown_Distance;                               
; 1016 | if(ReadOut(&(fpgadata.Motioncmd1)))                                    
; 1018 |         if(!ReadOut(&(fpgadata.Motioncmd2)))                           
; 1020 |                 ClearCmd(&(fpgadata.Motioncmd2)); //µÚ2ÃüÁîÇå0         
; 1023 | else   goto Xint_endloop;               //×ª³ö¿Ú                       
; 1024 | //----------------·¢ËÍÃüÁîÊý¾Ý5 ,×ó¶Ô----------------------            
; 1025 | for(i=0; i<7 ; i++)                                                    
; 1027 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 1028 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 1029 |         SpiaRegs.SPITXBUF = pd1[i];                             //·¢ËÍ 
; 1031 | for(i=0; i<7 ; i++)                                                    
; 1033 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 1034 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //å±êÖ         
; 1035 |         SpiaRegs.SPITXBUF = pd2[i];                             //·¢ËÍ 
; 1038 | data[0] = ReCalculateFpgaData_crc(&fpgadata);                          
; 1039 | data[1] = (data[0]<<8);                                                
; 1040 | for(i=0; i<2 ; i++)                                                    
; 1042 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 1043 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 1044 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 1046 | //---------·¢ËÍ³É¹¦È·ÈÏ5-----------------------------------            
; 1047 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 1048 | cnt = 0;                                                               
; 1049 | do{                                                                    
; 1051 |         if(IsSendSucced(1)) break;                                     
; 1052 |         US_DELAY(2);    //ÑÓ³Ù1us                                      
; 1053 |         if(IsSendSucced(1)) break;                                     
; 1054 |         US_DELAY(2);                                                   
; 1055 |         if(IsSendSucced(1)) break;                                     
; 1056 |         cnt++;                                                         
; 1057 |         if(cnt >= 3) break;                                            
; 1058 |         //ÖØ·¢                                                         
; 1059 |         ScibSendDataInInterrupt(pc);                                   
; 1060 |         data[0] = ReCalculateFpgaData_crc(&fpgadata);                  
; 1061 |         data[1] = (data[0]<<8);                                        
; 1062 |         WriteErrorcodeBuftoBuf(INTERRUPTRECALCRC); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 1063 |         for(i=0; i<7 ; i++)                                            
; 1065 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 1066 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 1067 |                 SpiaRegs.SPITXBUF = pd1[i];
;     |  //·¢ËÍ                                                                
; 1069 |         for(i=0; i<7 ; i++)                                            
; 1071 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 1072 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 1073 |                 SpiaRegs.SPITXBUF = pd2[i];
;     |  //¢Ë                                                                  
; 1076 |         for(i=0; i<2 ; i++)                                            
; 1078 |                 while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜË
;     | À»ú                                                                    
; 1079 |                 SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ
;     | ¾                                                                      
; 1080 |                 SpiaRegs.SPITXBUF = data[i];
;     |  //·¢ËÍ                                                                
; 1083 |         while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÜË
;     | À»                                                                     
; 1085 | }while(1);                                                             
; 1086 | if(cnt >=3)                                                            
; 1088 |         pc = "Wer5 ";                                                  
; 1089 |         ScibSendDataInInterrupt(pc);    //ÏÔÊ¾                         
; 1090 |         MotionTime = MotionTime_old;   MotionDistance = MotionDistance_
;     | old;                                                                   
; 1091 |         PenDown_Distance = PenDown_Distance_old;                       
; 1092 |         RestorepHead(p0,len);                   //»Ö¸´Êý¾ÝÖ¸Õë         
; 1093 |         WriteErrorcodeBuftoBuf(INTERRUPTFPGAERR4); //WriteErrCodeA ¹ÊÕÏ
;     | Âë used in interrupt                                                   
; 1094 |         FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 1095 |         goto   Xint_endloop;            //×ª³ö¿Ú                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |644| 
        SUBB      XAR4,#34              ; [CPU_U] |644| 
        MOVZ      AR2,AR4               ; [CPU_] |644| 
        B         $C$L39,UNC            ; [CPU_] |644| 
        ; branch occurs ; [] |644| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1097,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1097 | else    FpgaWriteErrorAdd(0);   //ÏÔÊ¾ ²¢ ¼Æ´Î                         
; 1099 | //--------- 5 *3 Ö¡  Ò»Ö¡ 16bytes, total=5*3*16=240----------------    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1097| 
$C$DW$203	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$203, DW_AT_low_pc(0x00)
	.dwattr $C$DW$203, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$203, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1097| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1097| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1100,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1100 | if(bLineWangZhen == 0) goto Xint_endloop;               //×ª           
;----------------------------------------------------------------------
        MOV       AL,@_bLineWangZhen    ; [CPU_] |1100| 
        B         $C$L119,EQ            ; [CPU_] |1100| 
        ; branchcc occurs ; [] |1100| 
        MOV       AL,*-SP[35]           ; [CPU_] 
        B         $C$L119,EQ            ; [CPU_] |1100| 
        ; branchcc occurs ; [] |1100| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1101,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 1101 | if(bRepeat)     { bRepeat--; goto REPEATLOOP; }                        
; 1104 | //---------------------------------------------------------------------
;     | ----                                                                   
; 1105 | Xint_endloop:                                                          
; 1106 | i = 100;                                                               
;----------------------------------------------------------------------
        ADDB      AL,#-1                ; [CPU_] |1101| 
        MOV       *-SP[35],AL           ; [CPU_] |1101| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 648,column 2,is_stmt,isa 0
$C$DW$204	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$204, DW_AT_low_pc(0x00)
	.dwattr $C$DW$204, DW_AT_name("_GetpHead")
	.dwattr $C$DW$204, DW_AT_TI_call

        LCR       #_GetpHead            ; [CPU_] |648| 
        ; call occurs [#_GetpHead] ; [] |648| 
        MOV32     R4H,XAR4              ; [CPU_] |648| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 649,column 2,is_stmt,isa 0
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |649| 
        ; call occurs [#_GetQueueLength] ; [] |649| 
        MOVZ      AR3,AL                ; [CPU_] |649| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 651,column 2,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVL      ACC,@_MotionTime      ; [CPU_] |651| 
        MOVL      @_MotionTime_old,ACC  ; [CPU_] |651| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 651,column 32,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      ACC,@_MotionDistance  ; [CPU_] |651| 
        MOVW      DP,#_MotionDistance_old ; [CPU_U] 
        MOVL      @_MotionDistance_old,ACC ; [CPU_] |651| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 652,column 2,is_stmt,isa 0
        MOV32     R5H,@_PenDown_Distance ; [CPU_] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 653,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |653| 
        SUBB      XAR4,#26              ; [CPU_U] |653| 
        MOVZ      AR4,AR4               ; [CPU_] |653| 
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_name("_ReadOut")
	.dwattr $C$DW$206, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |653| 
        ; call occurs [#_ReadOut] ; [] |653| 
        CMPB      AL,#0                 ; [CPU_] |653| 
        B         $C$L119,EQ            ; [CPU_] |653| 
        ; branchcc occurs ; [] |653| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 655,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |655| 
        SUBB      XAR4,#16              ; [CPU_U] |655| 
        MOVZ      AR4,AR4               ; [CPU_] |655| 
$C$DW$207	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$207, DW_AT_low_pc(0x00)
	.dwattr $C$DW$207, DW_AT_name("_ReadOut")
	.dwattr $C$DW$207, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |655| 
        ; call occurs [#_ReadOut] ; [] |655| 
        CMPB      AL,#0                 ; [CPU_] |655| 
        B         $C$L40,NEQ            ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 657,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |657| 
        SUBB      XAR4,#16              ; [CPU_U] |657| 
        MOVZ      AR4,AR4               ; [CPU_] |657| 
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_name("_ClearCmd")
	.dwattr $C$DW$208, DW_AT_TI_call

        LCR       #_ClearCmd            ; [CPU_] |657| 
        ; call occurs [#_ClearCmd] ; [] |657| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 662,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |662| 
        MOV       AL,AR0                ; [CPU_] |662| 
        CMPB      AL,#7                 ; [CPU_] |662| 
        B         $C$L42,HIS            ; [CPU_] |662| 
        ; branchcc occurs ; [] |662| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 664,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |664| 
        B         $C$L41,NTC            ; [CPU_] |664| 
        ; branchcc occurs ; [] |664| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 665,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |665| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 666,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |666| 
        SUBB      XAR4,#26              ; [CPU_U] |666| 
        MOVZ      AR4,AR4               ; [CPU_] |666| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |666| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |666| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 662,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |662| 
        MOV       AL,AR0                ; [CPU_] |662| 
        CMPB      AL,#7                 ; [CPU_] |662| 
        B         $C$L41,LO             ; [CPU_] |662| 
        ; branchcc occurs ; [] |662| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 668,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |668| 
        MOV       AL,AR0                ; [CPU_] |668| 
        CMPB      AL,#7                 ; [CPU_] |668| 
        B         $C$L44,HIS            ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 670,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |670| 
        B         $C$L43,NTC            ; [CPU_] |670| 
        ; branchcc occurs ; [] |670| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 671,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |671| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 672,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |672| 
        SUBB      XAR4,#16              ; [CPU_U] |672| 
        MOVZ      AR4,AR4               ; [CPU_] |672| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |672| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |672| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 668,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |668| 
        MOV       AL,AR0                ; [CPU_] |668| 
        CMPB      AL,#7                 ; [CPU_] |668| 
        B         $C$L43,LO             ; [CPU_] |668| 
        ; branchcc occurs ; [] |668| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 675,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |675| 
        SUBB      XAR4,#26              ; [CPU_U] |675| 
        MOVZ      AR4,AR4               ; [CPU_] |675| 
$C$DW$209	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$209, DW_AT_low_pc(0x00)
	.dwattr $C$DW$209, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$209, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |675| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |675| 
        MOV       *-SP[4],AL            ; [CPU_] |675| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 676,column 2,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |676| 
        MOV       *-SP[3],AL            ; [CPU_] |676| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 677,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |677| 
        MOV       AL,AR0                ; [CPU_] |677| 
        CMPB      AL,#2                 ; [CPU_] |677| 
        B         $C$L46,HIS            ; [CPU_] |677| 
        ; branchcc occurs ; [] |677| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 679,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |679| 
        B         $C$L45,NTC            ; [CPU_] |679| 
        ; branchcc occurs ; [] |679| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 680,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |680| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 681,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |681| 
        SUBB      XAR4,#4               ; [CPU_U] |681| 
        MOVZ      AR4,AR4               ; [CPU_] |681| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |681| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |681| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 677,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |677| 
        MOV       AL,AR0                ; [CPU_] |677| 
        CMPB      AL,#2                 ; [CPU_] |677| 
        B         $C$L45,LO             ; [CPU_] |677| 
        ; branchcc occurs ; [] |677| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 684,column 2,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |684| 
        B         $C$L46,NEQ            ; [CPU_] |684| 
        ; branchcc occurs ; [] |684| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 685,column 2,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |685| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 687,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |687| 
        B         $C$L54,TC             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 688,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |688| 
$C$DW$210	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$210, DW_AT_low_pc(0x00)
	.dwattr $C$DW$210, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$210, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |688| 
        ; call occurs [#_DSP28x_usDelay] ; [] |688| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 689,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |689| 
        B         $C$L54,TC             ; [CPU_] |689| 
        ; branchcc occurs ; [] |689| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 690,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |690| 
$C$DW$211	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$211, DW_AT_low_pc(0x00)
	.dwattr $C$DW$211, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$211, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |690| 
        ; call occurs [#_DSP28x_usDelay] ; [] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 691,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |691| 
        B         $C$L54,TC             ; [CPU_] |691| 
        ; branchcc occurs ; [] |691| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 692,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |692| 
        MOV       AL,AR1                ; [CPU_] |692| 
        CMPB      AL,#3                 ; [CPU_] |692| 
        B         $C$L54,HIS            ; [CPU_] |692| 
        ; branchcc occurs ; [] |692| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 695,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |695| 
$C$DW$212	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$212, DW_AT_low_pc(0x00)
	.dwattr $C$DW$212, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$212, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |695| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |695| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 696,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |696| 
        SUBB      XAR4,#26              ; [CPU_U] |696| 
        MOVZ      AR4,AR4               ; [CPU_] |696| 
$C$DW$213	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$213, DW_AT_low_pc(0x00)
	.dwattr $C$DW$213, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$213, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |696| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |696| 
        MOV       *-SP[4],AL            ; [CPU_] |696| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 697,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |697| 
        MOV       *-SP[3],AL            ; [CPU_] |697| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 698,column 3,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |698| 
$C$DW$214	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$214, DW_AT_low_pc(0x00)
	.dwattr $C$DW$214, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$214, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |698| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |698| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 700,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |700| 
        MOV       AL,AR0                ; [CPU_] |700| 
        CMPB      AL,#7                 ; [CPU_] |700| 
        B         $C$L49,HIS            ; [CPU_] |700| 
        ; branchcc occurs ; [] |700| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 702,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |702| 
        B         $C$L48,NTC            ; [CPU_] |702| 
        ; branchcc occurs ; [] |702| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 703,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |703| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 704,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |704| 
        SUBB      XAR4,#26              ; [CPU_U] |704| 
        MOVZ      AR4,AR4               ; [CPU_] |704| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |704| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |704| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 700,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |700| 
        MOV       AL,AR0                ; [CPU_] |700| 
        CMPB      AL,#7                 ; [CPU_] |700| 
        B         $C$L48,LO             ; [CPU_] |700| 
        ; branchcc occurs ; [] |700| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 706,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |706| 
        MOV       AL,AR0                ; [CPU_] |706| 
        CMPB      AL,#7                 ; [CPU_] |706| 
        B         $C$L51,HIS            ; [CPU_] |706| 
        ; branchcc occurs ; [] |706| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 708,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |708| 
        B         $C$L50,NTC            ; [CPU_] |708| 
        ; branchcc occurs ; [] |708| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 709,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |709| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 710,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |710| 
        SUBB      XAR4,#16              ; [CPU_U] |710| 
        MOVZ      AR4,AR4               ; [CPU_] |710| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |710| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |710| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 706,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |706| 
        MOV       AL,AR0                ; [CPU_] |706| 
        CMPB      AL,#7                 ; [CPU_] |706| 
        B         $C$L50,LO             ; [CPU_] |706| 
        ; branchcc occurs ; [] |706| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 713,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |713| 
        MOV       AL,AR0                ; [CPU_] |713| 
        CMPB      AL,#2                 ; [CPU_] |713| 
        B         $C$L53,HIS            ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 715,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |715| 
        B         $C$L52,NTC            ; [CPU_] |715| 
        ; branchcc occurs ; [] |715| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 716,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |716| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 717,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |717| 
        SUBB      XAR4,#4               ; [CPU_U] |717| 
        MOVZ      AR4,AR4               ; [CPU_] |717| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |717| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |717| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 713,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |713| 
        MOV       AL,AR0                ; [CPU_] |713| 
        CMPB      AL,#2                 ; [CPU_] |713| 
        B         $C$L52,LO             ; [CPU_] |713| 
        ; branchcc occurs ; [] |713| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 722,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |722| 
        B         $C$L47,EQ             ; [CPU_] |722| 
        ; branchcc occurs ; [] |722| 
        B         $C$L53,UNC            ; [CPU_] |722| 
        ; branch occurs ; [] |722| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 723,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |723| 
        B         $C$L118,HIS           ; [CPU_] |723| 
        ; branchcc occurs ; [] |723| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 735,column 8,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |735| 
$C$DW$215	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$215, DW_AT_low_pc(0x00)
	.dwattr $C$DW$215, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$215, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |735| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |735| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 738,column 25,is_stmt,isa 0
        MOV       AL,@_bLineWangZhen    ; [CPU_] |738| 
        B         $C$L119,EQ            ; [CPU_] |738| 
        ; branchcc occurs ; [] |738| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 739,column 2,is_stmt,isa 0
$C$DW$216	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$216, DW_AT_low_pc(0x00)
	.dwattr $C$DW$216, DW_AT_name("_GetpHead")
	.dwattr $C$DW$216, DW_AT_TI_call

        LCR       #_GetpHead            ; [CPU_] |739| 
        ; call occurs [#_GetpHead] ; [] |739| 
        MOV32     R4H,XAR4              ; [CPU_] |739| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 740,column 2,is_stmt,isa 0
$C$DW$217	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$217, DW_AT_low_pc(0x00)
	.dwattr $C$DW$217, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$217, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |740| 
        ; call occurs [#_GetQueueLength] ; [] |740| 
        MOVZ      AR3,AL                ; [CPU_] |740| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 741,column 2,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVL      ACC,@_MotionTime      ; [CPU_] |741| 
        MOVL      @_MotionTime_old,ACC  ; [CPU_] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 741,column 32,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      ACC,@_MotionDistance  ; [CPU_] |741| 
        MOVW      DP,#_MotionDistance_old ; [CPU_U] 
        MOVL      @_MotionDistance_old,ACC ; [CPU_] |741| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 742,column 2,is_stmt,isa 0
        MOV32     R5H,@_PenDown_Distance ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 743,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |743| 
        SUBB      XAR4,#26              ; [CPU_U] |743| 
        MOVZ      AR4,AR4               ; [CPU_] |743| 
$C$DW$218	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$218, DW_AT_low_pc(0x00)
	.dwattr $C$DW$218, DW_AT_name("_ReadOut")
	.dwattr $C$DW$218, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |743| 
        ; call occurs [#_ReadOut] ; [] |743| 
        CMPB      AL,#0                 ; [CPU_] |743| 
        B         $C$L119,EQ            ; [CPU_] |743| 
        ; branchcc occurs ; [] |743| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 745,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |745| 
        SUBB      XAR4,#16              ; [CPU_U] |745| 
        MOVZ      AR4,AR4               ; [CPU_] |745| 
$C$DW$219	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$219, DW_AT_low_pc(0x00)
	.dwattr $C$DW$219, DW_AT_name("_ReadOut")
	.dwattr $C$DW$219, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |745| 
        ; call occurs [#_ReadOut] ; [] |745| 
        CMPB      AL,#0                 ; [CPU_] |745| 
        B         $C$L55,NEQ            ; [CPU_] |745| 
        ; branchcc occurs ; [] |745| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 747,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |747| 
        SUBB      XAR4,#16              ; [CPU_U] |747| 
        MOVZ      AR4,AR4               ; [CPU_] |747| 
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_ClearCmd")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_ClearCmd            ; [CPU_] |747| 
        ; call occurs [#_ClearCmd] ; [] |747| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 752,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |752| 
        MOV       AL,AR0                ; [CPU_] |752| 
        CMPB      AL,#7                 ; [CPU_] |752| 
        B         $C$L57,HIS            ; [CPU_] |752| 
        ; branchcc occurs ; [] |752| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 754,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |754| 
        B         $C$L56,NTC            ; [CPU_] |754| 
        ; branchcc occurs ; [] |754| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 755,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |755| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 756,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |756| 
        SUBB      XAR4,#26              ; [CPU_U] |756| 
        MOVZ      AR4,AR4               ; [CPU_] |756| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |756| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |756| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 752,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |752| 
        MOV       AL,AR0                ; [CPU_] |752| 
        CMPB      AL,#7                 ; [CPU_] |752| 
        B         $C$L56,LO             ; [CPU_] |752| 
        ; branchcc occurs ; [] |752| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 758,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |758| 
        MOV       AL,AR0                ; [CPU_] |758| 
        CMPB      AL,#7                 ; [CPU_] |758| 
        B         $C$L59,HIS            ; [CPU_] |758| 
        ; branchcc occurs ; [] |758| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 760,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |760| 
        B         $C$L58,NTC            ; [CPU_] |760| 
        ; branchcc occurs ; [] |760| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 761,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |761| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 762,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |762| 
        SUBB      XAR4,#16              ; [CPU_U] |762| 
        MOVZ      AR4,AR4               ; [CPU_] |762| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |762| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |762| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 758,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |758| 
        MOV       AL,AR0                ; [CPU_] |758| 
        CMPB      AL,#7                 ; [CPU_] |758| 
        B         $C$L58,LO             ; [CPU_] |758| 
        ; branchcc occurs ; [] |758| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 765,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |765| 
        SUBB      XAR4,#26              ; [CPU_U] |765| 
        MOVZ      AR4,AR4               ; [CPU_] |765| 
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |765| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |765| 
        MOV       *-SP[4],AL            ; [CPU_] |765| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 766,column 2,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |766| 
        MOV       *-SP[3],AL            ; [CPU_] |766| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 767,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |767| 
        MOV       AL,AR0                ; [CPU_] |767| 
        CMPB      AL,#2                 ; [CPU_] |767| 
        B         $C$L61,HIS            ; [CPU_] |767| 
        ; branchcc occurs ; [] |767| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 769,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |769| 
        B         $C$L60,NTC            ; [CPU_] |769| 
        ; branchcc occurs ; [] |769| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 770,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |770| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 771,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |771| 
        SUBB      XAR4,#4               ; [CPU_U] |771| 
        MOVZ      AR4,AR4               ; [CPU_] |771| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |771| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |771| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 767,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |767| 
        MOV       AL,AR0                ; [CPU_] |767| 
        CMPB      AL,#2                 ; [CPU_] |767| 
        B         $C$L60,LO             ; [CPU_] |767| 
        ; branchcc occurs ; [] |767| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 774,column 2,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |774| 
        B         $C$L61,NEQ            ; [CPU_] |774| 
        ; branchcc occurs ; [] |774| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 775,column 2,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |775| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 778,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |778| 
        B         $C$L69,TC             ; [CPU_] |778| 
        ; branchcc occurs ; [] |778| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 779,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |779| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |779| 
        ; call occurs [#_DSP28x_usDelay] ; [] |779| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 780,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |780| 
        B         $C$L69,TC             ; [CPU_] |780| 
        ; branchcc occurs ; [] |780| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 781,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |781| 
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |781| 
        ; call occurs [#_DSP28x_usDelay] ; [] |781| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 782,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |782| 
        B         $C$L69,TC             ; [CPU_] |782| 
        ; branchcc occurs ; [] |782| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 783,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |783| 
        MOV       AL,AR1                ; [CPU_] |783| 
        CMPB      AL,#3                 ; [CPU_] |783| 
        B         $C$L69,HIS            ; [CPU_] |783| 
        ; branchcc occurs ; [] |783| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 786,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |786| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |786| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |786| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 787,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |787| 
        SUBB      XAR4,#26              ; [CPU_U] |787| 
        MOVZ      AR4,AR4               ; [CPU_] |787| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |787| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |787| 
        MOV       *-SP[4],AL            ; [CPU_] |787| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 788,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |788| 
        MOV       *-SP[3],AL            ; [CPU_] |788| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 789,column 3,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |789| 
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |789| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |789| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 791,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |791| 
        MOV       AL,AR0                ; [CPU_] |791| 
        CMPB      AL,#7                 ; [CPU_] |791| 
        B         $C$L64,HIS            ; [CPU_] |791| 
        ; branchcc occurs ; [] |791| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 793,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |793| 
        B         $C$L63,NTC            ; [CPU_] |793| 
        ; branchcc occurs ; [] |793| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 794,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |794| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 795,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |795| 
        SUBB      XAR4,#26              ; [CPU_U] |795| 
        MOVZ      AR4,AR4               ; [CPU_] |795| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |795| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |795| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 791,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |791| 
        MOV       AL,AR0                ; [CPU_] |791| 
        CMPB      AL,#7                 ; [CPU_] |791| 
        B         $C$L63,LO             ; [CPU_] |791| 
        ; branchcc occurs ; [] |791| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 797,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |797| 
        MOV       AL,AR0                ; [CPU_] |797| 
        CMPB      AL,#7                 ; [CPU_] |797| 
        B         $C$L66,HIS            ; [CPU_] |797| 
        ; branchcc occurs ; [] |797| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 799,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |799| 
        B         $C$L65,NTC            ; [CPU_] |799| 
        ; branchcc occurs ; [] |799| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 800,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |800| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 801,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |801| 
        SUBB      XAR4,#16              ; [CPU_U] |801| 
        MOVZ      AR4,AR4               ; [CPU_] |801| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |801| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |801| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 797,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |797| 
        MOV       AL,AR0                ; [CPU_] |797| 
        CMPB      AL,#7                 ; [CPU_] |797| 
        B         $C$L65,LO             ; [CPU_] |797| 
        ; branchcc occurs ; [] |797| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 804,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |804| 
        MOV       AL,AR0                ; [CPU_] |804| 
        CMPB      AL,#2                 ; [CPU_] |804| 
        B         $C$L68,HIS            ; [CPU_] |804| 
        ; branchcc occurs ; [] |804| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 806,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |806| 
        B         $C$L67,NTC            ; [CPU_] |806| 
        ; branchcc occurs ; [] |806| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 807,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |807| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 808,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |808| 
        SUBB      XAR4,#4               ; [CPU_U] |808| 
        MOVZ      AR4,AR4               ; [CPU_] |808| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |808| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |808| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 804,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |804| 
        MOV       AL,AR0                ; [CPU_] |804| 
        CMPB      AL,#2                 ; [CPU_] |804| 
        B         $C$L67,LO             ; [CPU_] |804| 
        ; branchcc occurs ; [] |804| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 813,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |813| 
        B         $C$L62,EQ             ; [CPU_] |813| 
        ; branchcc occurs ; [] |813| 
        B         $C$L68,UNC            ; [CPU_] |813| 
        ; branch occurs ; [] |813| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 814,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |814| 
        B         $C$L117,HIS           ; [CPU_] |814| 
        ; branchcc occurs ; [] |814| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 827,column 8,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |827| 
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$227, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |827| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |827| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 830,column 25,is_stmt,isa 0
        MOV       AL,@_bLineWangZhen    ; [CPU_] |830| 
        B         $C$L119,EQ            ; [CPU_] |830| 
        ; branchcc occurs ; [] |830| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 831,column 2,is_stmt,isa 0
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_GetpHead")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_GetpHead            ; [CPU_] |831| 
        ; call occurs [#_GetpHead] ; [] |831| 
        MOV32     R4H,XAR4              ; [CPU_] |831| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 832,column 2,is_stmt,isa 0
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |832| 
        ; call occurs [#_GetQueueLength] ; [] |832| 
        MOVZ      AR3,AL                ; [CPU_] |832| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 833,column 2,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVL      ACC,@_MotionTime      ; [CPU_] |833| 
        MOVL      @_MotionTime_old,ACC  ; [CPU_] |833| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 833,column 32,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      ACC,@_MotionDistance  ; [CPU_] |833| 
        MOVW      DP,#_MotionDistance_old ; [CPU_U] 
        MOVL      @_MotionDistance_old,ACC ; [CPU_] |833| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 834,column 2,is_stmt,isa 0
        MOV32     R5H,@_PenDown_Distance ; [CPU_] |834| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 835,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |835| 
        SUBB      XAR4,#26              ; [CPU_U] |835| 
        MOVZ      AR4,AR4               ; [CPU_] |835| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_ReadOut")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |835| 
        ; call occurs [#_ReadOut] ; [] |835| 
        CMPB      AL,#0                 ; [CPU_] |835| 
        B         $C$L119,EQ            ; [CPU_] |835| 
        ; branchcc occurs ; [] |835| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 837,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |837| 
        SUBB      XAR4,#16              ; [CPU_U] |837| 
        MOVZ      AR4,AR4               ; [CPU_] |837| 
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_name("_ReadOut")
	.dwattr $C$DW$231, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |837| 
        ; call occurs [#_ReadOut] ; [] |837| 
        CMPB      AL,#0                 ; [CPU_] |837| 
        B         $C$L70,NEQ            ; [CPU_] |837| 
        ; branchcc occurs ; [] |837| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 839,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |839| 
        SUBB      XAR4,#16              ; [CPU_U] |839| 
        MOVZ      AR4,AR4               ; [CPU_] |839| 
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_name("_ClearCmd")
	.dwattr $C$DW$232, DW_AT_TI_call

        LCR       #_ClearCmd            ; [CPU_] |839| 
        ; call occurs [#_ClearCmd] ; [] |839| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 844,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |844| 
        MOV       AL,AR0                ; [CPU_] |844| 
        CMPB      AL,#7                 ; [CPU_] |844| 
        B         $C$L72,HIS            ; [CPU_] |844| 
        ; branchcc occurs ; [] |844| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 846,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |846| 
        B         $C$L71,NTC            ; [CPU_] |846| 
        ; branchcc occurs ; [] |846| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 847,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |847| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 848,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |848| 
        SUBB      XAR4,#26              ; [CPU_U] |848| 
        MOVZ      AR4,AR4               ; [CPU_] |848| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |848| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |848| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 844,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |844| 
        MOV       AL,AR0                ; [CPU_] |844| 
        CMPB      AL,#7                 ; [CPU_] |844| 
        B         $C$L71,LO             ; [CPU_] |844| 
        ; branchcc occurs ; [] |844| 
$C$L72:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 850,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |850| 
        MOV       AL,AR0                ; [CPU_] |850| 
        CMPB      AL,#7                 ; [CPU_] |850| 
        B         $C$L74,HIS            ; [CPU_] |850| 
        ; branchcc occurs ; [] |850| 
$C$L73:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 852,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |852| 
        B         $C$L73,NTC            ; [CPU_] |852| 
        ; branchcc occurs ; [] |852| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 853,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 854,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |854| 
        SUBB      XAR4,#16              ; [CPU_U] |854| 
        MOVZ      AR4,AR4               ; [CPU_] |854| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |854| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |854| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 850,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |850| 
        MOV       AL,AR0                ; [CPU_] |850| 
        CMPB      AL,#7                 ; [CPU_] |850| 
        B         $C$L73,LO             ; [CPU_] |850| 
        ; branchcc occurs ; [] |850| 
$C$L74:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 857,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |857| 
        SUBB      XAR4,#26              ; [CPU_U] |857| 
        MOVZ      AR4,AR4               ; [CPU_] |857| 
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$233, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |857| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |857| 
        MOV       *-SP[4],AL            ; [CPU_] |857| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 858,column 2,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |858| 
        MOV       *-SP[3],AL            ; [CPU_] |858| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 859,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |859| 
        MOV       AL,AR0                ; [CPU_] |859| 
        CMPB      AL,#2                 ; [CPU_] |859| 
        B         $C$L76,HIS            ; [CPU_] |859| 
        ; branchcc occurs ; [] |859| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 861,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |861| 
        B         $C$L75,NTC            ; [CPU_] |861| 
        ; branchcc occurs ; [] |861| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 862,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |862| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 863,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |863| 
        SUBB      XAR4,#4               ; [CPU_U] |863| 
        MOVZ      AR4,AR4               ; [CPU_] |863| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |863| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |863| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 859,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |859| 
        MOV       AL,AR0                ; [CPU_] |859| 
        CMPB      AL,#2                 ; [CPU_] |859| 
        B         $C$L75,LO             ; [CPU_] |859| 
        ; branchcc occurs ; [] |859| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 866,column 2,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |866| 
        B         $C$L76,NEQ            ; [CPU_] |866| 
        ; branchcc occurs ; [] |866| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 867,column 2,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |867| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 870,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |870| 
        B         $C$L84,TC             ; [CPU_] |870| 
        ; branchcc occurs ; [] |870| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 871,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |871| 
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$234, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |871| 
        ; call occurs [#_DSP28x_usDelay] ; [] |871| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 872,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |872| 
        B         $C$L84,TC             ; [CPU_] |872| 
        ; branchcc occurs ; [] |872| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 873,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |873| 
$C$DW$235	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$235, DW_AT_low_pc(0x00)
	.dwattr $C$DW$235, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$235, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |873| 
        ; call occurs [#_DSP28x_usDelay] ; [] |873| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 874,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |874| 
        B         $C$L84,TC             ; [CPU_] |874| 
        ; branchcc occurs ; [] |874| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 875,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |875| 
        MOV       AL,AR1                ; [CPU_] |875| 
        CMPB      AL,#3                 ; [CPU_] |875| 
        B         $C$L84,HIS            ; [CPU_] |875| 
        ; branchcc occurs ; [] |875| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 878,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |878| 
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$236, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |878| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |878| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 879,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |879| 
        SUBB      XAR4,#26              ; [CPU_U] |879| 
        MOVZ      AR4,AR4               ; [CPU_] |879| 
$C$DW$237	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$237, DW_AT_low_pc(0x00)
	.dwattr $C$DW$237, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$237, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |879| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |879| 
        MOV       *-SP[4],AL            ; [CPU_] |879| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 880,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |880| 
        MOV       *-SP[3],AL            ; [CPU_] |880| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 881,column 3,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |881| 
$C$DW$238	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$238, DW_AT_low_pc(0x00)
	.dwattr $C$DW$238, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$238, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |881| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 883,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |883| 
        MOV       AL,AR0                ; [CPU_] |883| 
        CMPB      AL,#7                 ; [CPU_] |883| 
        B         $C$L79,HIS            ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 885,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |885| 
        B         $C$L78,NTC            ; [CPU_] |885| 
        ; branchcc occurs ; [] |885| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 886,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |886| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 887,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |887| 
        SUBB      XAR4,#26              ; [CPU_U] |887| 
        MOVZ      AR4,AR4               ; [CPU_] |887| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |887| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |887| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 883,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |883| 
        MOV       AL,AR0                ; [CPU_] |883| 
        CMPB      AL,#7                 ; [CPU_] |883| 
        B         $C$L78,LO             ; [CPU_] |883| 
        ; branchcc occurs ; [] |883| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 889,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |889| 
        MOV       AL,AR0                ; [CPU_] |889| 
        CMPB      AL,#7                 ; [CPU_] |889| 
        B         $C$L81,HIS            ; [CPU_] |889| 
        ; branchcc occurs ; [] |889| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 891,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |891| 
        B         $C$L80,NTC            ; [CPU_] |891| 
        ; branchcc occurs ; [] |891| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 892,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |892| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 893,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |893| 
        SUBB      XAR4,#16              ; [CPU_U] |893| 
        MOVZ      AR4,AR4               ; [CPU_] |893| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |893| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |893| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 889,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |889| 
        MOV       AL,AR0                ; [CPU_] |889| 
        CMPB      AL,#7                 ; [CPU_] |889| 
        B         $C$L80,LO             ; [CPU_] |889| 
        ; branchcc occurs ; [] |889| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 896,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |896| 
        MOV       AL,AR0                ; [CPU_] |896| 
        CMPB      AL,#2                 ; [CPU_] |896| 
        B         $C$L83,HIS            ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 898,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |898| 
        B         $C$L82,NTC            ; [CPU_] |898| 
        ; branchcc occurs ; [] |898| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 899,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |899| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 900,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |900| 
        SUBB      XAR4,#4               ; [CPU_U] |900| 
        MOVZ      AR4,AR4               ; [CPU_] |900| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |900| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |900| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 896,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |896| 
        MOV       AL,AR0                ; [CPU_] |896| 
        CMPB      AL,#2                 ; [CPU_] |896| 
        B         $C$L82,LO             ; [CPU_] |896| 
        ; branchcc occurs ; [] |896| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 905,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |905| 
        B         $C$L77,EQ             ; [CPU_] |905| 
        ; branchcc occurs ; [] |905| 
        B         $C$L83,UNC            ; [CPU_] |905| 
        ; branch occurs ; [] |905| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 906,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |906| 
        B         $C$L116,HIS           ; [CPU_] |906| 
        ; branchcc occurs ; [] |906| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 918,column 9,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |918| 
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |918| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |918| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 921,column 25,is_stmt,isa 0
        MOV       AL,@_bLineWangZhen    ; [CPU_] |921| 
        B         $C$L119,EQ            ; [CPU_] |921| 
        ; branchcc occurs ; [] |921| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 922,column 2,is_stmt,isa 0
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_name("_GetpHead")
	.dwattr $C$DW$240, DW_AT_TI_call

        LCR       #_GetpHead            ; [CPU_] |922| 
        ; call occurs [#_GetpHead] ; [] |922| 
        MOV32     R4H,XAR4              ; [CPU_] |922| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 923,column 2,is_stmt,isa 0
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |923| 
        ; call occurs [#_GetQueueLength] ; [] |923| 
        MOVZ      AR3,AL                ; [CPU_] |923| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 924,column 2,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVL      ACC,@_MotionTime      ; [CPU_] |924| 
        MOVL      @_MotionTime_old,ACC  ; [CPU_] |924| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 924,column 32,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      ACC,@_MotionDistance  ; [CPU_] |924| 
        MOVW      DP,#_MotionDistance_old ; [CPU_U] 
        MOVL      @_MotionDistance_old,ACC ; [CPU_] |924| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 925,column 2,is_stmt,isa 0
        MOV32     R5H,@_PenDown_Distance ; [CPU_] |925| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 926,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |926| 
        SUBB      XAR4,#26              ; [CPU_U] |926| 
        MOVZ      AR4,AR4               ; [CPU_] |926| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("_ReadOut")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |926| 
        ; call occurs [#_ReadOut] ; [] |926| 
        CMPB      AL,#0                 ; [CPU_] |926| 
        B         $C$L119,EQ            ; [CPU_] |926| 
        ; branchcc occurs ; [] |926| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 928,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |928| 
        SUBB      XAR4,#16              ; [CPU_U] |928| 
        MOVZ      AR4,AR4               ; [CPU_] |928| 
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("_ReadOut")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |928| 
        ; call occurs [#_ReadOut] ; [] |928| 
        CMPB      AL,#0                 ; [CPU_] |928| 
        B         $C$L85,NEQ            ; [CPU_] |928| 
        ; branchcc occurs ; [] |928| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 930,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |930| 
        SUBB      XAR4,#16              ; [CPU_U] |930| 
        MOVZ      AR4,AR4               ; [CPU_] |930| 
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_name("_ClearCmd")
	.dwattr $C$DW$244, DW_AT_TI_call

        LCR       #_ClearCmd            ; [CPU_] |930| 
        ; call occurs [#_ClearCmd] ; [] |930| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 935,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |935| 
        MOV       AL,AR0                ; [CPU_] |935| 
        CMPB      AL,#7                 ; [CPU_] |935| 
        B         $C$L87,HIS            ; [CPU_] |935| 
        ; branchcc occurs ; [] |935| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 937,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |937| 
        B         $C$L86,NTC            ; [CPU_] |937| 
        ; branchcc occurs ; [] |937| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 938,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |938| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 939,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |939| 
        SUBB      XAR4,#26              ; [CPU_U] |939| 
        MOVZ      AR4,AR4               ; [CPU_] |939| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |939| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |939| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 935,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |935| 
        MOV       AL,AR0                ; [CPU_] |935| 
        CMPB      AL,#7                 ; [CPU_] |935| 
        B         $C$L86,LO             ; [CPU_] |935| 
        ; branchcc occurs ; [] |935| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 941,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |941| 
        MOV       AL,AR0                ; [CPU_] |941| 
        CMPB      AL,#7                 ; [CPU_] |941| 
        B         $C$L89,HIS            ; [CPU_] |941| 
        ; branchcc occurs ; [] |941| 
$C$L88:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 943,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |943| 
        B         $C$L88,NTC            ; [CPU_] |943| 
        ; branchcc occurs ; [] |943| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 944,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |944| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 945,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |945| 
        SUBB      XAR4,#16              ; [CPU_U] |945| 
        MOVZ      AR4,AR4               ; [CPU_] |945| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |945| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |945| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 941,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |941| 
        MOV       AL,AR0                ; [CPU_] |941| 
        CMPB      AL,#7                 ; [CPU_] |941| 
        B         $C$L88,LO             ; [CPU_] |941| 
        ; branchcc occurs ; [] |941| 
$C$L89:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 948,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |948| 
        SUBB      XAR4,#26              ; [CPU_U] |948| 
        MOVZ      AR4,AR4               ; [CPU_] |948| 
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |948| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |948| 
        MOV       *-SP[4],AL            ; [CPU_] |948| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 949,column 2,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |949| 
        MOV       *-SP[3],AL            ; [CPU_] |949| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 950,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |950| 
        MOV       AL,AR0                ; [CPU_] |950| 
        CMPB      AL,#2                 ; [CPU_] |950| 
        B         $C$L91,HIS            ; [CPU_] |950| 
        ; branchcc occurs ; [] |950| 
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 952,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |952| 
        B         $C$L90,NTC            ; [CPU_] |952| 
        ; branchcc occurs ; [] |952| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 953,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |953| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 954,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |954| 
        SUBB      XAR4,#4               ; [CPU_U] |954| 
        MOVZ      AR4,AR4               ; [CPU_] |954| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |954| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |954| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 950,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |950| 
        MOV       AL,AR0                ; [CPU_] |950| 
        CMPB      AL,#2                 ; [CPU_] |950| 
        B         $C$L90,LO             ; [CPU_] |950| 
        ; branchcc occurs ; [] |950| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 957,column 2,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |957| 
        B         $C$L91,NEQ            ; [CPU_] |957| 
        ; branchcc occurs ; [] |957| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 958,column 2,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |958| 
$C$L92:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 961,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |961| 
        B         $C$L99,TC             ; [CPU_] |961| 
        ; branchcc occurs ; [] |961| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 962,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |962| 
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$246, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |962| 
        ; call occurs [#_DSP28x_usDelay] ; [] |962| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 963,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |963| 
        B         $C$L99,TC             ; [CPU_] |963| 
        ; branchcc occurs ; [] |963| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 964,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |964| 
$C$DW$247	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$247, DW_AT_low_pc(0x00)
	.dwattr $C$DW$247, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$247, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |964| 
        ; call occurs [#_DSP28x_usDelay] ; [] |964| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 965,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |965| 
        B         $C$L99,TC             ; [CPU_] |965| 
        ; branchcc occurs ; [] |965| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 966,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |966| 
        MOV       AL,AR1                ; [CPU_] |966| 
        CMPB      AL,#3                 ; [CPU_] |966| 
        B         $C$L99,HIS            ; [CPU_] |966| 
        ; branchcc occurs ; [] |966| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 969,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |969| 
$C$DW$248	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$248, DW_AT_low_pc(0x00)
	.dwattr $C$DW$248, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$248, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |969| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |969| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 970,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |970| 
        SUBB      XAR4,#26              ; [CPU_U] |970| 
        MOVZ      AR4,AR4               ; [CPU_] |970| 
$C$DW$249	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$249, DW_AT_low_pc(0x00)
	.dwattr $C$DW$249, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$249, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |970| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |970| 
        MOV       *-SP[4],AL            ; [CPU_] |970| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 971,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |971| 
        MOV       *-SP[3],AL            ; [CPU_] |971| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 972,column 3,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |972| 
$C$DW$250	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$250, DW_AT_low_pc(0x00)
	.dwattr $C$DW$250, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$250, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |972| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |972| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 973,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |973| 
        MOV       AL,AR0                ; [CPU_] |973| 
        CMPB      AL,#7                 ; [CPU_] |973| 
        B         $C$L94,HIS            ; [CPU_] |973| 
        ; branchcc occurs ; [] |973| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 975,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |975| 
        B         $C$L93,NTC            ; [CPU_] |975| 
        ; branchcc occurs ; [] |975| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 976,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |976| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 977,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |977| 
        SUBB      XAR4,#26              ; [CPU_U] |977| 
        MOVZ      AR4,AR4               ; [CPU_] |977| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |977| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |977| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 973,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |973| 
        MOV       AL,AR0                ; [CPU_] |973| 
        CMPB      AL,#7                 ; [CPU_] |973| 
        B         $C$L93,LO             ; [CPU_] |973| 
        ; branchcc occurs ; [] |973| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 979,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |979| 
        MOV       AL,AR0                ; [CPU_] |979| 
        CMPB      AL,#7                 ; [CPU_] |979| 
        B         $C$L96,HIS            ; [CPU_] |979| 
        ; branchcc occurs ; [] |979| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 981,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |981| 
        B         $C$L95,NTC            ; [CPU_] |981| 
        ; branchcc occurs ; [] |981| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 982,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |982| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 983,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |983| 
        SUBB      XAR4,#16              ; [CPU_U] |983| 
        MOVZ      AR4,AR4               ; [CPU_] |983| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |983| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |983| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 979,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |979| 
        MOV       AL,AR0                ; [CPU_] |979| 
        CMPB      AL,#7                 ; [CPU_] |979| 
        B         $C$L95,LO             ; [CPU_] |979| 
        ; branchcc occurs ; [] |979| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 986,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |986| 
        MOV       AL,AR0                ; [CPU_] |986| 
        CMPB      AL,#2                 ; [CPU_] |986| 
        B         $C$L98,HIS            ; [CPU_] |986| 
        ; branchcc occurs ; [] |986| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 988,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |988| 
        B         $C$L97,NTC            ; [CPU_] |988| 
        ; branchcc occurs ; [] |988| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 989,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |989| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 990,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |990| 
        SUBB      XAR4,#4               ; [CPU_U] |990| 
        MOVZ      AR4,AR4               ; [CPU_] |990| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |990| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |990| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 986,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |986| 
        MOV       AL,AR0                ; [CPU_] |986| 
        CMPB      AL,#2                 ; [CPU_] |986| 
        B         $C$L97,LO             ; [CPU_] |986| 
        ; branchcc occurs ; [] |986| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 995,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |995| 
        B         $C$L92,EQ             ; [CPU_] |995| 
        ; branchcc occurs ; [] |995| 
        B         $C$L98,UNC            ; [CPU_] |995| 
        ; branch occurs ; [] |995| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 996,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |996| 
        B         $C$L115,HIS           ; [CPU_] |996| 
        ; branchcc occurs ; [] |996| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1008,column 8,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1008| 
$C$DW$251	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$251, DW_AT_low_pc(0x00)
	.dwattr $C$DW$251, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$251, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1008| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1008| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1011,column 25,is_stmt,isa 0
        MOV       AL,@_bLineWangZhen    ; [CPU_] |1011| 
        B         $C$L119,EQ            ; [CPU_] |1011| 
        ; branchcc occurs ; [] |1011| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1012,column 2,is_stmt,isa 0
$C$DW$252	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$252, DW_AT_low_pc(0x00)
	.dwattr $C$DW$252, DW_AT_name("_GetpHead")
	.dwattr $C$DW$252, DW_AT_TI_call

        LCR       #_GetpHead            ; [CPU_] |1012| 
        ; call occurs [#_GetpHead] ; [] |1012| 
        MOV32     R4H,XAR4              ; [CPU_] |1012| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1013,column 2,is_stmt,isa 0
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_GetQueueLength")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_GetQueueLength      ; [CPU_] |1013| 
        ; call occurs [#_GetQueueLength] ; [] |1013| 
        MOVZ      AR3,AL                ; [CPU_] |1013| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1014,column 2,is_stmt,isa 0
        MOVW      DP,#_MotionTime       ; [CPU_U] 
        MOVL      ACC,@_MotionTime      ; [CPU_] |1014| 
        MOVL      @_MotionTime_old,ACC  ; [CPU_] |1014| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1014,column 32,is_stmt,isa 0
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      ACC,@_MotionDistance  ; [CPU_] |1014| 
        MOVW      DP,#_MotionDistance_old ; [CPU_U] 
        MOVL      @_MotionDistance_old,ACC ; [CPU_] |1014| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1015,column 2,is_stmt,isa 0
        MOV32     R5H,@_PenDown_Distance ; [CPU_] |1015| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1016,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1016| 
        SUBB      XAR4,#26              ; [CPU_U] |1016| 
        MOVZ      AR4,AR4               ; [CPU_] |1016| 
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("_ReadOut")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |1016| 
        ; call occurs [#_ReadOut] ; [] |1016| 
        CMPB      AL,#0                 ; [CPU_] |1016| 
        B         $C$L119,EQ            ; [CPU_] |1016| 
        ; branchcc occurs ; [] |1016| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1018,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1018| 
        SUBB      XAR4,#16              ; [CPU_U] |1018| 
        MOVZ      AR4,AR4               ; [CPU_] |1018| 
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_name("_ReadOut")
	.dwattr $C$DW$255, DW_AT_TI_call

        LCR       #_ReadOut             ; [CPU_] |1018| 
        ; call occurs [#_ReadOut] ; [] |1018| 
        CMPB      AL,#0                 ; [CPU_] |1018| 
        B         $C$L100,NEQ           ; [CPU_] |1018| 
        ; branchcc occurs ; [] |1018| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1020,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1020| 
        SUBB      XAR4,#16              ; [CPU_U] |1020| 
        MOVZ      AR4,AR4               ; [CPU_] |1020| 
$C$DW$256	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$256, DW_AT_low_pc(0x00)
	.dwattr $C$DW$256, DW_AT_name("_ClearCmd")
	.dwattr $C$DW$256, DW_AT_TI_call

        LCR       #_ClearCmd            ; [CPU_] |1020| 
        ; call occurs [#_ClearCmd] ; [] |1020| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1025,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1025| 
        MOV       AL,AR0                ; [CPU_] |1025| 
        CMPB      AL,#7                 ; [CPU_] |1025| 
        B         $C$L102,HIS           ; [CPU_] |1025| 
        ; branchcc occurs ; [] |1025| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1027,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1027| 
        B         $C$L101,NTC           ; [CPU_] |1027| 
        ; branchcc occurs ; [] |1027| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1028,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1028| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1029,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1029| 
        SUBB      XAR4,#26              ; [CPU_U] |1029| 
        MOVZ      AR4,AR4               ; [CPU_] |1029| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1029| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1029| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1025,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1025| 
        MOV       AL,AR0                ; [CPU_] |1025| 
        CMPB      AL,#7                 ; [CPU_] |1025| 
        B         $C$L101,LO            ; [CPU_] |1025| 
        ; branchcc occurs ; [] |1025| 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1031,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1031| 
        MOV       AL,AR0                ; [CPU_] |1031| 
        CMPB      AL,#7                 ; [CPU_] |1031| 
        B         $C$L104,HIS           ; [CPU_] |1031| 
        ; branchcc occurs ; [] |1031| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1033,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1033| 
        B         $C$L103,NTC           ; [CPU_] |1033| 
        ; branchcc occurs ; [] |1033| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1034,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1034| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1035,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1035| 
        SUBB      XAR4,#16              ; [CPU_U] |1035| 
        MOVZ      AR4,AR4               ; [CPU_] |1035| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1035| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1035| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1031,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1031| 
        MOV       AL,AR0                ; [CPU_] |1031| 
        CMPB      AL,#7                 ; [CPU_] |1031| 
        B         $C$L103,LO            ; [CPU_] |1031| 
        ; branchcc occurs ; [] |1031| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1038,column 2,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1038| 
        SUBB      XAR4,#26              ; [CPU_U] |1038| 
        MOVZ      AR4,AR4               ; [CPU_] |1038| 
$C$DW$257	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$257, DW_AT_low_pc(0x00)
	.dwattr $C$DW$257, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$257, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |1038| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |1038| 
        MOV       *-SP[4],AL            ; [CPU_] |1038| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1039,column 2,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |1039| 
        MOV       *-SP[3],AL            ; [CPU_] |1039| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1040,column 11,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1040| 
        MOV       AL,AR0                ; [CPU_] |1040| 
        CMPB      AL,#2                 ; [CPU_] |1040| 
        B         $C$L106,HIS           ; [CPU_] |1040| 
        ; branchcc occurs ; [] |1040| 
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1042,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1042| 
        B         $C$L105,NTC           ; [CPU_] |1042| 
        ; branchcc occurs ; [] |1042| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1043,column 3,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1043| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1044,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1044| 
        SUBB      XAR4,#4               ; [CPU_U] |1044| 
        MOVZ      AR4,AR4               ; [CPU_] |1044| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1044| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1044| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1040,column 17,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1040| 
        MOV       AL,AR0                ; [CPU_] |1040| 
        CMPB      AL,#2                 ; [CPU_] |1040| 
        B         $C$L105,LO            ; [CPU_] |1040| 
        ; branchcc occurs ; [] |1040| 
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1047,column 2,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1047| 
        B         $C$L106,NEQ           ; [CPU_] |1047| 
        ; branchcc occurs ; [] |1047| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1048,column 2,is_stmt,isa 0
        MOVB      XAR1,#0               ; [CPU_] |1048| 
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1051,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1051| 
        B         $C$L114,TC            ; [CPU_] |1051| 
        ; branchcc occurs ; [] |1051| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1052,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |1052| 
$C$DW$258	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$258, DW_AT_low_pc(0x00)
	.dwattr $C$DW$258, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$258, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1052| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1052| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1053,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1053| 
        B         $C$L114,TC            ; [CPU_] |1053| 
        ; branchcc occurs ; [] |1053| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1054,column 3,is_stmt,isa 0
        MOVB      ACC,#58               ; [CPU_] |1054| 
$C$DW$259	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$259, DW_AT_low_pc(0x00)
	.dwattr $C$DW$259, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$259, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1054| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1054| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1055,column 23,is_stmt,isa 0
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1055| 
        B         $C$L114,TC            ; [CPU_] |1055| 
        ; branchcc occurs ; [] |1055| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1056,column 3,is_stmt,isa 0
        ADDB      XAR1,#1               ; [CPU_] |1056| 
        MOV       AL,AR1                ; [CPU_] |1056| 
        CMPB      AL,#3                 ; [CPU_] |1056| 
        B         $C$L114,HIS           ; [CPU_] |1056| 
        ; branchcc occurs ; [] |1056| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1059,column 3,is_stmt,isa 0
        MOVL      XAR4,XAR2             ; [CPU_] |1059| 
$C$DW$260	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$260, DW_AT_low_pc(0x00)
	.dwattr $C$DW$260, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$260, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1059| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1059| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1060,column 3,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1060| 
        SUBB      XAR4,#26              ; [CPU_U] |1060| 
        MOVZ      AR4,AR4               ; [CPU_] |1060| 
$C$DW$261	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$261, DW_AT_low_pc(0x00)
	.dwattr $C$DW$261, DW_AT_name("_ReCalculateFpgaData_crc")
	.dwattr $C$DW$261, DW_AT_TI_call

        LCR       #_ReCalculateFpgaData_crc ; [CPU_] |1060| 
        ; call occurs [#_ReCalculateFpgaData_crc] ; [] |1060| 
        MOV       *-SP[4],AL            ; [CPU_] |1060| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1061,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |1061| 
        MOV       *-SP[3],AL            ; [CPU_] |1061| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1062,column 3,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |1062| 
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$262, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1062| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1062| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1063,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1063| 
        MOV       AL,AR0                ; [CPU_] |1063| 
        CMPB      AL,#7                 ; [CPU_] |1063| 
        B         $C$L109,HIS           ; [CPU_] |1063| 
        ; branchcc occurs ; [] |1063| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1065,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1065| 
        B         $C$L108,NTC           ; [CPU_] |1065| 
        ; branchcc occurs ; [] |1065| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1066,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1066| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1067,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1067| 
        SUBB      XAR4,#26              ; [CPU_U] |1067| 
        MOVZ      AR4,AR4               ; [CPU_] |1067| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1067| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1067| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1063,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1063| 
        MOV       AL,AR0                ; [CPU_] |1063| 
        CMPB      AL,#7                 ; [CPU_] |1063| 
        B         $C$L108,LO            ; [CPU_] |1063| 
        ; branchcc occurs ; [] |1063| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1069,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1069| 
        MOV       AL,AR0                ; [CPU_] |1069| 
        CMPB      AL,#7                 ; [CPU_] |1069| 
        B         $C$L111,HIS           ; [CPU_] |1069| 
        ; branchcc occurs ; [] |1069| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1071,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1071| 
        B         $C$L110,NTC           ; [CPU_] |1071| 
        ; branchcc occurs ; [] |1071| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1072,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1072| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1073,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1073| 
        SUBB      XAR4,#16              ; [CPU_U] |1073| 
        MOVZ      AR4,AR4               ; [CPU_] |1073| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1073| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1073| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1069,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1069| 
        MOV       AL,AR0                ; [CPU_] |1069| 
        CMPB      AL,#7                 ; [CPU_] |1069| 
        B         $C$L110,LO            ; [CPU_] |1069| 
        ; branchcc occurs ; [] |1069| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1076,column 12,is_stmt,isa 0
        MOVB      XAR0,#0               ; [CPU_] |1076| 
        MOV       AL,AR0                ; [CPU_] |1076| 
        CMPB      AL,#2                 ; [CPU_] |1076| 
        B         $C$L113,HIS           ; [CPU_] |1076| 
        ; branchcc occurs ; [] |1076| 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1078,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1078| 
        B         $C$L112,NTC           ; [CPU_] |1078| 
        ; branchcc occurs ; [] |1078| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1079,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1079| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1080,column 4,is_stmt,isa 0
        MOVZ      AR4,SP                ; [CPU_] |1080| 
        SUBB      XAR4,#4               ; [CPU_U] |1080| 
        MOVZ      AR4,AR4               ; [CPU_] |1080| 
        MOV       AL,*+XAR4[AR0]        ; [CPU_] |1080| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1080| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1076,column 18,is_stmt,isa 0
        ADDB      XAR0,#1               ; [CPU_] |1076| 
        MOV       AL,AR0                ; [CPU_] |1076| 
        CMPB      AL,#2                 ; [CPU_] |1076| 
        B         $C$L112,LO            ; [CPU_] |1076| 
        ; branchcc occurs ; [] |1076| 
$C$L113:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1085,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1085| 
        B         $C$L107,EQ            ; [CPU_] |1085| 
        ; branchcc occurs ; [] |1085| 
        B         $C$L113,UNC           ; [CPU_] |1085| 
        ; branch occurs ; [] |1085| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1086,column 2,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |1086| 
        B         $C$L38,LO             ; [CPU_] |1086| 
        ; branchcc occurs ; [] |1086| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1089,column 3,is_stmt,isa 0
        MOVL      XAR2,#$C$FSL4         ; [CPU_U] |1089| 
        MOVL      XAR4,XAR2             ; [CPU_] |1089| 
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1089| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1089| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1090,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime_old   ; [CPU_U] 
        MOVL      ACC,@_MotionTime_old  ; [CPU_] |1090| 
        MOVL      @_MotionTime,ACC      ; [CPU_] |1090| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1090,column 34,is_stmt,isa 0
        MOVL      ACC,@_MotionDistance_old ; [CPU_] |1090| 
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      @_MotionDistance,ACC  ; [CPU_] |1090| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1091,column 3,is_stmt,isa 0
        MOVW      DP,#_PenDown_Distance ; [CPU_U] 
        MOV32     @_PenDown_Distance,R5H ; [CPU_] |1091| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1092,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1092| 
        MOV32     XAR4,R4H              ; [CPU_] |1092| 
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("_RestorepHead")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #_RestorepHead        ; [CPU_] |1092| 
        ; call occurs [#_RestorepHead] ; [] |1092| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1093,column 3,is_stmt,isa 0
        MOVB      AL,#26                ; [CPU_] |1093| 
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$265, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1093| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1093| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1094,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |1094| 
$C$DW$266	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$266, DW_AT_low_pc(0x00)
	.dwattr $C$DW$266, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$266, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1094| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1094| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1095,column 3,is_stmt,isa 0
        B         $C$L119,UNC           ; [CPU_] |1095| 
        ; branch occurs ; [] |1095| 
$C$L115:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 999,column 3,is_stmt,isa 0
        MOVL      XAR2,#$C$FSL5         ; [CPU_U] |999| 
        MOVL      XAR4,XAR2             ; [CPU_] |999| 
$C$DW$267	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$267, DW_AT_low_pc(0x00)
	.dwattr $C$DW$267, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$267, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |999| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |999| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1001,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime_old   ; [CPU_U] 
        MOVL      ACC,@_MotionTime_old  ; [CPU_] |1001| 
        MOVL      @_MotionTime,ACC      ; [CPU_] |1001| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1001,column 34,is_stmt,isa 0
        MOVL      ACC,@_MotionDistance_old ; [CPU_] |1001| 
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      @_MotionDistance,ACC  ; [CPU_] |1001| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1002,column 3,is_stmt,isa 0
        MOVW      DP,#_PenDown_Distance ; [CPU_U] 
        MOV32     @_PenDown_Distance,R5H ; [CPU_] |1002| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1003,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |1003| 
        MOV32     XAR4,R4H              ; [CPU_] |1003| 
$C$DW$268	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$268, DW_AT_low_pc(0x00)
	.dwattr $C$DW$268, DW_AT_name("_RestorepHead")
	.dwattr $C$DW$268, DW_AT_TI_call

        LCR       #_RestorepHead        ; [CPU_] |1003| 
        ; call occurs [#_RestorepHead] ; [] |1003| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1004,column 3,is_stmt,isa 0
        MOVB      AL,#26                ; [CPU_] |1004| 
$C$DW$269	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$269, DW_AT_low_pc(0x00)
	.dwattr $C$DW$269, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$269, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1004| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1004| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1005,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |1005| 
$C$DW$270	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$270, DW_AT_low_pc(0x00)
	.dwattr $C$DW$270, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$270, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1005| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1005| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1006,column 3,is_stmt,isa 0
        B         $C$L119,UNC           ; [CPU_] |1006| 
        ; branch occurs ; [] |1006| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 909,column 3,is_stmt,isa 0
        MOVL      XAR2,#$C$FSL6         ; [CPU_U] |909| 
        MOVL      XAR4,XAR2             ; [CPU_] |909| 
$C$DW$271	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$271, DW_AT_low_pc(0x00)
	.dwattr $C$DW$271, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$271, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |909| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |909| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 911,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime_old   ; [CPU_U] 
        MOVL      ACC,@_MotionTime_old  ; [CPU_] |911| 
        MOVL      @_MotionTime,ACC      ; [CPU_] |911| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 911,column 34,is_stmt,isa 0
        MOVL      ACC,@_MotionDistance_old ; [CPU_] |911| 
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      @_MotionDistance,ACC  ; [CPU_] |911| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 912,column 3,is_stmt,isa 0
        MOVW      DP,#_PenDown_Distance ; [CPU_U] 
        MOV32     @_PenDown_Distance,R5H ; [CPU_] |912| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 913,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |913| 
        MOV32     XAR4,R4H              ; [CPU_] |913| 
$C$DW$272	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$272, DW_AT_low_pc(0x00)
	.dwattr $C$DW$272, DW_AT_name("_RestorepHead")
	.dwattr $C$DW$272, DW_AT_TI_call

        LCR       #_RestorepHead        ; [CPU_] |913| 
        ; call occurs [#_RestorepHead] ; [] |913| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 914,column 3,is_stmt,isa 0
        MOVB      AL,#25                ; [CPU_] |914| 
$C$DW$273	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$273, DW_AT_low_pc(0x00)
	.dwattr $C$DW$273, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$273, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |914| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |914| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 915,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |915| 
$C$DW$274	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$274, DW_AT_low_pc(0x00)
	.dwattr $C$DW$274, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$274, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |915| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |915| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 916,column 3,is_stmt,isa 0
        B         $C$L119,UNC           ; [CPU_] |916| 
        ; branch occurs ; [] |916| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 817,column 3,is_stmt,isa 0
        MOVL      XAR2,#$C$FSL7         ; [CPU_U] |817| 
        MOVL      XAR4,XAR2             ; [CPU_] |817| 
$C$DW$275	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$275, DW_AT_low_pc(0x00)
	.dwattr $C$DW$275, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$275, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |817| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |817| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 819,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime_old   ; [CPU_U] 
        MOVL      ACC,@_MotionTime_old  ; [CPU_] |819| 
        MOVL      @_MotionTime,ACC      ; [CPU_] |819| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 819,column 34,is_stmt,isa 0
        MOVL      ACC,@_MotionDistance_old ; [CPU_] |819| 
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      @_MotionDistance,ACC  ; [CPU_] |819| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 820,column 3,is_stmt,isa 0
        MOVW      DP,#_PenDown_Distance ; [CPU_U] 
        MOV32     @_PenDown_Distance,R5H ; [CPU_] |820| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 821,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |821| 
        MOV32     XAR4,R4H              ; [CPU_] |821| 
$C$DW$276	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$276, DW_AT_low_pc(0x00)
	.dwattr $C$DW$276, DW_AT_name("_RestorepHead")
	.dwattr $C$DW$276, DW_AT_TI_call

        LCR       #_RestorepHead        ; [CPU_] |821| 
        ; call occurs [#_RestorepHead] ; [] |821| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 822,column 3,is_stmt,isa 0
        MOVB      AL,#24                ; [CPU_] |822| 
$C$DW$277	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$277, DW_AT_low_pc(0x00)
	.dwattr $C$DW$277, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$277, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |822| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |822| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 823,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |823| 
$C$DW$278	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$278, DW_AT_low_pc(0x00)
	.dwattr $C$DW$278, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$278, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |823| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |823| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 825,column 3,is_stmt,isa 0
        B         $C$L119,UNC           ; [CPU_] |825| 
        ; branch occurs ; [] |825| 
$C$L118:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 726,column 3,is_stmt,isa 0
        MOVL      XAR2,#$C$FSL8         ; [CPU_U] |726| 
        MOVL      XAR4,XAR2             ; [CPU_] |726| 
$C$DW$279	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$279, DW_AT_low_pc(0x00)
	.dwattr $C$DW$279, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$279, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |726| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |726| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 728,column 3,is_stmt,isa 0
        MOVW      DP,#_MotionTime_old   ; [CPU_U] 
        MOVL      ACC,@_MotionTime_old  ; [CPU_] |728| 
        MOVL      @_MotionTime,ACC      ; [CPU_] |728| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 728,column 34,is_stmt,isa 0
        MOVL      ACC,@_MotionDistance_old ; [CPU_] |728| 
        MOVW      DP,#_MotionDistance   ; [CPU_U] 
        MOVL      @_MotionDistance,ACC  ; [CPU_] |728| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 729,column 3,is_stmt,isa 0
        MOVW      DP,#_PenDown_Distance ; [CPU_U] 
        MOV32     @_PenDown_Distance,R5H ; [CPU_] |729| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 730,column 3,is_stmt,isa 0
        MOV       AL,AR3                ; [CPU_] |730| 
        MOV32     XAR4,R4H              ; [CPU_] |730| 
$C$DW$280	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$280, DW_AT_low_pc(0x00)
	.dwattr $C$DW$280, DW_AT_name("_RestorepHead")
	.dwattr $C$DW$280, DW_AT_TI_call

        LCR       #_RestorepHead        ; [CPU_] |730| 
        ; call occurs [#_RestorepHead] ; [] |730| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 731,column 3,is_stmt,isa 0
        MOVB      AL,#23                ; [CPU_] |731| 
$C$DW$281	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$281, DW_AT_low_pc(0x00)
	.dwattr $C$DW$281, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$281, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |731| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |731| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 732,column 3,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |732| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |732| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |732| 
$C$L119:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1108,column 1,is_stmt,isa 0
        SUBB      SP,#36                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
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
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$191, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$191, DW_AT_TI_end_line(0x454)
	.dwattr $C$DW$191, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$191

	.sect	".text"
	.clink
	.global	_DisableAkiTimer_Interrupt

$C$DW$284	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$284, DW_AT_name("DisableAkiTimer_Interrupt")
	.dwattr $C$DW$284, DW_AT_low_pc(_DisableAkiTimer_Interrupt)
	.dwattr $C$DW$284, DW_AT_high_pc(0x00)
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_DisableAkiTimer_Interrupt")
	.dwattr $C$DW$284, DW_AT_external
	.dwattr $C$DW$284, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$284, DW_AT_TI_begin_line(0x462)
	.dwattr $C$DW$284, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$284, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1123,column 1,is_stmt,address _DisableAkiTimer_Interrupt,isa 0

	.dwfde $C$DW$CIE, _DisableAkiTimer_Interrupt
$C$DW$285	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$285, DW_AT_name("tms")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$285, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1122 | void DisableAkiTimer_Interrupt(int tms)  // Only use in interrupt ÖÐ¶Ï
;     | »ò ¹Ø ÖÐ¶Ï µ÷ÓÃ¡£ Æô¶¯µ¶ÖÇÄÜ ¾²Ä¬ tms                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DisableAkiTimer_Interrupt    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DisableAkiTimer_Interrupt:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _dtick
$C$DW$286	.dwtag  DW_TAG_variable
	.dwattr $C$DW$286, DW_AT_name("dtick")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_dtick")
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$286, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1124,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1124 | int dtick = tms/5;      // unit: ms-->5ms                              
;----------------------------------------------------------------------
        MOVB      AH,#5                 ; [CPU_] |1124| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("I$$DIV")
	.dwattr $C$DW$287, DW_AT_TI_call

        FFC       XAR7,#I$$DIV          ; [CPU_] |1124| 
        ; call occurs [#I$$DIV] ; [] |1124| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1125,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1125 | PenUpDownTimer = dtick; // 50ms                                        
;----------------------------------------------------------------------
        MOVW      DP,#_PenUpDownTimer   ; [CPU_U] 
        MOV       @_PenUpDownTimer,AL   ; [CPU_] |1125| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1126,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1126 | bPenDown_100ms = 0;     // Æô¶¯ µ¶ÖÇÄÜ¾²Ä¬                             
;----------------------------------------------------------------------
        MOVW      DP,#_bPenDown_100ms   ; [CPU_U] 
        MOV       @_bPenDown_100ms,#0   ; [CPU_] |1126| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1127,column 1,is_stmt,isa 0
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$284, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$284, DW_AT_TI_end_line(0x467)
	.dwattr $C$DW$284, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$284

	.sect	".text"
	.clink
	.global	_StartPenUpDownTimer

$C$DW$289	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$289, DW_AT_name("StartPenUpDownTimer")
	.dwattr $C$DW$289, DW_AT_low_pc(_StartPenUpDownTimer)
	.dwattr $C$DW$289, DW_AT_high_pc(0x00)
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_StartPenUpDownTimer")
	.dwattr $C$DW$289, DW_AT_external
	.dwattr $C$DW$289, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$289, DW_AT_TI_begin_line(0x469)
	.dwattr $C$DW$289, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$289, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1130,column 1,is_stmt,address _StartPenUpDownTimer,isa 0

	.dwfde $C$DW$CIE, _StartPenUpDownTimer
$C$DW$290	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$290, DW_AT_name("tms")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$290, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 1129 | void StartPenUpDownTimer(int tms)  // Æô¶¯µ¶ÖÇÄÜ ¾²Ä¬ tms              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartPenUpDownTimer          FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_StartPenUpDownTimer:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _tms
$C$DW$291	.dwtag  DW_TAG_variable
	.dwattr $C$DW$291, DW_AT_name("tms")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_tms")
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$291, DW_AT_location[DW_OP_reg6]

;* PL    assigned to _cpu_sr
$C$DW$292	.dwtag  DW_TAG_variable
	.dwattr $C$DW$292, DW_AT_name("cpu_sr")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$292, DW_AT_location[DW_OP_reg2]

;----------------------------------------------------------------------
; 1131 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |1130| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1133,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1133 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$293	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$293, DW_AT_low_pc(0x00)
	.dwattr $C$DW$293, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$293, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1133| 
        ; call occurs [#_CPU_SR_Save] ; [] |1133| 
        MOV       PL,AL                 ; [CPU_] |1133| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1134,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1134 | DisableAkiTimer_Interrupt(tms);                                        
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |1134| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("_DisableAkiTimer_Interrupt")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #_DisableAkiTimer_Interrupt ; [CPU_] |1134| 
        ; call occurs [#_DisableAkiTimer_Interrupt] ; [] |1134| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1135,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1135 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,PL                 ; [CPU_] |1135| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1135| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1135| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1136,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$289, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$289, DW_AT_TI_end_line(0x470)
	.dwattr $C$DW$289, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$289

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_cpu_timer0_isr

$C$DW$297	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$297, DW_AT_name("cpu_timer0_isr")
	.dwattr $C$DW$297, DW_AT_low_pc(_cpu_timer0_isr)
	.dwattr $C$DW$297, DW_AT_high_pc(0x00)
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_cpu_timer0_isr")
	.dwattr $C$DW$297, DW_AT_external
	.dwattr $C$DW$297, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$297, DW_AT_TI_begin_line(0x4d5)
	.dwattr $C$DW$297, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$297, DW_AT_TI_interrupt
	.dwattr $C$DW$297, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1238,column 1,is_stmt,address _cpu_timer0_isr,isa 0

	.dwfde $C$DW$CIE, _cpu_timer0_isr
;----------------------------------------------------------------------
; 1237 | interrupt void cpu_timer0_isr(void)  // 5ms/timer ÓÐ flag ÉèÖÃ, ±ØÐë¼Ó
;     | OSIntEnter.  timer0  ¶Á FPGA Êý¾Ý _5ms Line                            
; 1240 | // ÖÐ¶ÏÒÑ¹Ø, ²»ÐèÒªÔÙ¹Ø                                                
; 1241 | //CPU_CRITICAL_ENTER();                                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _cpu_timer0_isr               FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto, 24 SOE     *
;***************************************************************

_cpu_timer0_isr:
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
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1242,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1242 | OSIntEnter();                                       /* ÖÐ¶Ï ¶Ì  ¼ÆÊý */
; 1243 | //CPU_CRITICAL_EXIT();                                                 
;----------------------------------------------------------------------
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_name("_OSIntEnter")
	.dwattr $C$DW$298, DW_AT_TI_call

        LCR       #_OSIntEnter          ; [CPU_] |1242| 
        ; call occurs [#_OSIntEnter] ; [] |1242| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1244,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1244 | BSP_IntEn(BSP_INT_ID_INT1);                                            
; 1246 | //----------Âäµ¶ ÔË¶¯ºó µ¹¼ÆÊ± £¬ÓÃÓÚ µ¶ÖÇÄÜ Âäµ¶ 100ms ÄÚ ¾²Ä¬ GetdtAk
;     | i_val -------------------                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1244| 
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$299, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |1244| 
        ; call occurs [#_BSP_IntEn] ; [] |1244| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1247,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1247 | if(PenUpDownTimer){                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_PenUpDownTimer   ; [CPU_U] 
        MOV       AL,@_PenUpDownTimer   ; [CPU_] |1247| 
        B         $C$L121,EQ            ; [CPU_] |1247| 
        ; branchcc occurs ; [] |1247| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1248,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1248 | if(PenUpDownTimer == 1) bPenDown_100ms = 1;                            
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |1248| 
        B         $C$L120,NEQ           ; [CPU_] |1248| 
        ; branchcc occurs ; [] |1248| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1248,column 27,is_stmt,isa 0
        MOVW      DP,#_bPenDown_100ms   ; [CPU_U] 
        MOVB      @_bPenDown_100ms,#1,UNC ; [CPU_] |1248| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1249,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1249 | PenUpDownTimer--;                                                      
; 1252 | //--------- ÇÐ¸îÊ±¼äÍ³¼Æ --------------                                
;----------------------------------------------------------------------
        MOVW      DP,#_PenUpDownTimer   ; [CPU_U] 
        DEC       @_PenUpDownTimer      ; [CPU_] |1249| 
$C$L121:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1253 | if(bFileCutting)        CutTimerCnt++;                                 
;----------------------------------------------------------------------
        MOV       AL,@_bFileCutting     ; [CPU_] |1253| 
        B         $C$L122,EQ            ; [CPU_] |1253| 
        ; branchcc occurs ; [] |1253| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1253,column 19,is_stmt,isa 0
;----------------------------------------------------------------------
; 1255 | //--------- CANA,CANB È¡ Êý¾Ý , ¿ÉÄÜÈÎÎñ ÇÐ»» , ·ÀÇÐ»» Ê¹ÓÃ OSIntEnter
;     | ----------                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#1                ; [CPU_] |1253| 
        MOVW      DP,#_CutTimerCnt      ; [CPU_U] 
        ADDL      @_CutTimerCnt,ACC     ; [CPU_] |1253| 
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1256,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1256 | canRxHandler(CANa);     // CANA È¡Êý¾Ý                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1256| 
$C$DW$300	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$300, DW_AT_low_pc(0x00)
	.dwattr $C$DW$300, DW_AT_name("_canRxHandler")
	.dwattr $C$DW$300, DW_AT_TI_call

        LCR       #_canRxHandler        ; [CPU_] |1256| 
        ; call occurs [#_canRxHandler] ; [] |1256| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1257,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1257 | canRxHandler(CANb);     // CANB È¡Êý¾Ý                                 
; 1259 | //---------scia ------Í¨ÐÅÊý¾Ý ------------                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1257| 
$C$DW$301	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$301, DW_AT_low_pc(0x00)
	.dwattr $C$DW$301, DW_AT_name("_canRxHandler")
	.dwattr $C$DW$301, DW_AT_TI_call

        LCR       #_canRxHandler        ; [CPU_] |1257| 
        ; call occurs [#_canRxHandler] ; [] |1257| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1260 | SciaTimeoverChk();  // 5ms/ ´Î                                         
; 1261 | //------ scic-- 5ms --------------------                               
;----------------------------------------------------------------------
$C$DW$302	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$302, DW_AT_low_pc(0x00)
	.dwattr $C$DW$302, DW_AT_name("_SciaTimeoverChk")
	.dwattr $C$DW$302, DW_AT_TI_call

        LCR       #_SciaTimeoverChk     ; [CPU_] |1260| 
        ; call occurs [#_SciaTimeoverChk] ; [] |1260| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1262 | ReadFlush_scic();                                                      
; 1263 | //------ µ¶ÖÇ ÄÜ ADC ÉÏÉý¿É ÏÂ½µ ¼ÆËã, 5ms Ò»´Î  -------               
; 1264 | //ADC_Aki_UpDown_Cal();  // ¼ÆËã        dtAdc_Aki_10ms £¬ last_Aki_10ms
;----------------------------------------------------------------------
$C$DW$303	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$303, DW_AT_low_pc(0x00)
	.dwattr $C$DW$303, DW_AT_name("_ReadFlush_scic")
	.dwattr $C$DW$303, DW_AT_TI_call

        LCR       #_ReadFlush_scic      ; [CPU_] |1262| 
        ; call occurs [#_ReadFlush_scic] ; [] |1262| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1265,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1265 | CoorSendCnt++;                                                         
; 1266 | //if(CoorSendCnt%20 == 0)       bPl = 1; // 100ms / ´Î                 
; 1268 | //------ 10ms ÏìÓ¦ÊÂ¼þ£¬ scib ¶Á È¡  ----------                        
;----------------------------------------------------------------------
        MOVW      DP,#_CoorSendCnt      ; [CPU_U] 
        INC       @_CoorSendCnt         ; [CPU_] |1265| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1269 | if(_10msCnt)  _10msCnt--;                                              
; 1270 | else                                                                   
;----------------------------------------------------------------------
        MOVW      DP,#__10msCnt         ; [CPU_U] 
        MOV       AL,@__10msCnt         ; [CPU_] |1269| 
        B         $C$L123,NEQ           ; [CPU_] |1269| 
        ; branchcc occurs ; [] |1269| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1272,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1272 | _10msCnt = 1;   // 10ms ÏìÓ¦Ò»´Î                                       
;----------------------------------------------------------------------
        MOVB      @__10msCnt,#1,UNC     ; [CPU_] |1272| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1273,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1273 | _10msInterruptEvent();                                                 
; 1276 | //-------- EOT ÄÜ¼ÆÊ±--------------                                    
;----------------------------------------------------------------------
$C$DW$304	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$304, DW_AT_low_pc(0x00)
	.dwattr $C$DW$304, DW_AT_name("__10msInterruptEvent")
	.dwattr $C$DW$304, DW_AT_TI_call

        LCR       #__10msInterruptEvent ; [CPU_] |1273| 
        ; call occurs [#__10msInterruptEvent] ; [] |1273| 
        B         $C$L124,UNC           ; [CPU_] |1273| 
        ; branch occurs ; [] |1273| 
$C$L123:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1269,column 16,is_stmt,isa 0
        DEC       @__10msCnt            ; [CPU_] |1269| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1277 | EOTHighCheckTimer++;                                                   
; 1279 | //----------×ê¿×¼ÓÈÈ -------------                                     
; 1280 | //JuanKongJiaReProce(); // ×ê¿×¼ÓÈÈ                                    
; 1282 | //----------FPGA ÖÐ ¶Ï ¿´ ÃÅ ¹· ------------------------               
;----------------------------------------------------------------------
        MOVW      DP,#_EOTHighCheckTimer ; [CPU_U] 
        INC       @_EOTHighCheckTimer   ; [CPU_] |1277| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1283 | if(NoFpgaINTtime < 2001)                NoFpgaINTtime++;  //ClrQueueFpg
;     | aCmd(); // Çå³ý ¶ÓÁÐÐÍÖ¸Áî Ê¹ÓÃ 0x8b£¬0x8a ÃüÁî                        
;----------------------------------------------------------------------
        CMP       @_NoFpgaINTtime,#2001 ; [CPU_] |1283| 
        B         $C$L125,GEQ           ; [CPU_] |1283| 
        ; branchcc occurs ; [] |1283| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1283,column 29,is_stmt,isa 0
        INC       @_NoFpgaINTtime       ; [CPU_] |1283| 
$C$L125:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1284,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1284 | if(NoFpgaINTtime == 100)                {WriteErrorcodeBuftoBuf(NOFPGAI
;     | NTERRUPT1S); /* ESTOP0;*/        ShowMessageInterrupt(" NOINT 0.5S "); 
;     | }//WriteErrCodeA 0.5s¹ÊÕÏÂë used in interrupt                          
;----------------------------------------------------------------------
        MOV       AL,@_NoFpgaINTtime    ; [CPU_] |1284| 
        CMPB      AL,#100               ; [CPU_] |1284| 
        B         $C$L127,EQ            ; [CPU_] |1284| 
        ; branchcc occurs ; [] |1284| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1285,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1285 | else if(NoFpgaINTtime == 200)   {WriteErrorcodeBuftoBuf(NOFPGAINTERRUPT
;     | 1S1); /* ESTOP0;*/        ShowMessageInterrupt(" NOINT 1.0S "); }//Writ
;     | eErrCodeA 1s                                                           
;----------------------------------------------------------------------
        MOV       AL,@_NoFpgaINTtime    ; [CPU_] |1285| 
        CMPB      AL,#200               ; [CPU_] |1285| 
        B         $C$L126,EQ            ; [CPU_] |1285| 
        ; branchcc occurs ; [] |1285| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1286,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1286 | else if(NoFpgaINTtime == 2000)  {WriteErrorcodeBuftoBuf(NOFPGAINTERRUPT
;     | 1S10); ESTOP0;    ShowMessageInterrupt(" NOINT 10S "); } //WriteErrCode
;     | A 10s                                                                  
;----------------------------------------------------------------------
        CMP       @_NoFpgaINTtime,#2000 ; [CPU_] |1286| 
        B         $C$L128,NEQ           ; [CPU_] |1286| 
        ; branchcc occurs ; [] |1286| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1286,column 35,is_stmt,isa 0
;----------------------------------------------------------------------
; 1289 | //------------------------×é¶ÁÊý¾ÝÃüÁî--------------------------       
;----------------------------------------------------------------------
        MOVB      AL,#29                ; [CPU_] |1286| 
$C$DW$305	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$305, DW_AT_low_pc(0x00)
	.dwattr $C$DW$305, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$305, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1286| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1286| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1286,column 80,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1286,column 89,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
        MOVL      XAR4,#$C$FSL9         ; [CPU_U] |1286| 
$C$DW$306	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$306, DW_AT_low_pc(0x00)
	.dwattr $C$DW$306, DW_AT_name("_ShowMessageInterrupt")
	.dwattr $C$DW$306, DW_AT_TI_call

        LCR       #_ShowMessageInterrupt ; [CPU_] |1286| 
        ; call occurs [#_ShowMessageInterrupt] ; [] |1286| 
        B         $C$L128,UNC           ; [CPU_] |1286| 
        ; branch occurs ; [] |1286| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1285,column 34,is_stmt,isa 0
        MOVB      AL,#28                ; [CPU_] |1285| 
$C$DW$307	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$307, DW_AT_low_pc(0x00)
	.dwattr $C$DW$307, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$307, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1285| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1285| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1285,column 92,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL10        ; [CPU_U] |1285| 
$C$DW$308	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$308, DW_AT_low_pc(0x00)
	.dwattr $C$DW$308, DW_AT_name("_ShowMessageInterrupt")
	.dwattr $C$DW$308, DW_AT_TI_call

        LCR       #_ShowMessageInterrupt ; [CPU_] |1285| 
        ; call occurs [#_ShowMessageInterrupt] ; [] |1285| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1285,column 130,is_stmt,isa 0
        B         $C$L128,UNC           ; [CPU_] |1285| 
        ; branch occurs ; [] |1285| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1284,column 30,is_stmt,isa 0
        MOVB      AL,#27                ; [CPU_] |1284| 
$C$DW$309	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$309, DW_AT_low_pc(0x00)
	.dwattr $C$DW$309, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$309, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1284| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1284| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1284,column 86,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL11        ; [CPU_U] |1284| 
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_name("_ShowMessageInterrupt")
	.dwattr $C$DW$310, DW_AT_TI_call

        LCR       #_ShowMessageInterrupt ; [CPU_] |1284| 
        ; call occurs [#_ShowMessageInterrupt] ; [] |1284| 
$C$L128:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1290,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1290 | if(bSetFpga && !BadFpgaWrite && !bNoReadFpga) // ¶ÁÊý ²¢É¨Ãè ¾¯±¨ÐÅºÅ  
;----------------------------------------------------------------------
        MOVW      DP,#_bSetFpga         ; [CPU_U] 
        MOV       AL,@_bSetFpga         ; [CPU_] |1290| 
        B         $C$L129,EQ            ; [CPU_] |1290| 
        ; branchcc occurs ; [] |1290| 
        MOV       AL,@_BadFpgaWrite     ; [CPU_] |1290| 
        B         $C$L129,NEQ           ; [CPU_] |1290| 
        ; branchcc occurs ; [] |1290| 
        MOV       AL,@_bNoReadFpga      ; [CPU_] |1290| 
        B         $C$L129,NEQ           ; [CPU_] |1290| 
        ; branchcc occurs ; [] |1290| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1291,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1291 | SetSem_Flg(0x2000); //  ÉèÖÃ ¶Á FPGA ÐÅºÅ. ÎÞ ±¨¾¯ ÐÅºÅ É¨Ãè.          
; 1292 | //  Ö» É¨Ãè ¾¯±¨ÐÅºÅ                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#8192            ; [CPU_U] |1291| 
        MOVL      ACC,XAR4              ; [CPU_] |1291| 
$C$DW$311	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$311, DW_AT_low_pc(0x00)
	.dwattr $C$DW$311, DW_AT_name("_SetSem_Flg")
	.dwattr $C$DW$311, DW_AT_TI_call

        LCR       #_SetSem_Flg          ; [CPU_] |1291| 
        ; call occurs [#_SetSem_Flg] ; [] |1291| 
$C$L129:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1293,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1293 | AlarmScan();  // 5ms  É¨Ãè ¾¯±¨ÐÅºÅ. µç»ú±¨¾¯ÐÅºÅ,RD CHECK---×¼±¸ÐÅºÅ,
;     | ÕÏ°­Îï ,-¶Ôµ¶Æ÷ÄÃ×ßÐÅºÅÉ¨Ãè                                            
; 1295 | //----------------------------------------                             
; 1296 | //Timer0int_endloop:                                                   
; 1297 | // ¼ì²âÁ½ÐÅºÅÊÇ·ñÄÜ·­×ª , Ë«ºáÁºÓÃ                                     
; 1298 | //MutexIn1_Selfcheck();  // Á½»¥³âÐÅºÅÏß ×Ô¼ì, Ë«ºáÁºÓÃ, Í³¼Æ MutexIn_1
;     |  ±ä»¯´ÎÊý                                                              
; 1299 | //ÇóÎó²îÖµ                                                             
;----------------------------------------------------------------------
$C$DW$312	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$312, DW_AT_low_pc(0x00)
	.dwattr $C$DW$312, DW_AT_name("_AlarmScan")
	.dwattr $C$DW$312, DW_AT_TI_call

        LCR       #_AlarmScan           ; [CPU_] |1293| 
        ; call occurs [#_AlarmScan] ; [] |1293| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1300,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1300 | if((FpgaDataBlock.bValid & 0x30) == 0x30)                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        MOV       AL,@_FpgaDataBlock+29 ; [CPU_] |1300| 
        ANDB      AL,#0x30              ; [CPU_] |1300| 
        CMPB      AL,#48                ; [CPU_] |1300| 
        B         $C$L130,NEQ           ; [CPU_] |1300| 
        ; branchcc occurs ; [] |1300| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1302,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1302 | Errx = Absx - (I32)Encoder1;                                           
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock  ; [CPU_] |1302| 
        MOVW      DP,#_MotionVarBlock+68 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+68 ; [CPU_] |1302| 
        MOVW      DP,#_FpgaDataBlock+30 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1302| 
        SUB       AL,AH                 ; [CPU_] |1302| 
        MOV       @_FpgaDataBlock+30,AL ; [CPU_] |1302| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1303,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1303 | Erry = Absy - (I32)Encoder2;                                           
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock+2 ; [CPU_] |1303| 
        MOVW      DP,#_MotionVarBlock+70 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+70 ; [CPU_] |1303| 
        MOVW      DP,#_FpgaDataBlock+31 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1303| 
        SUB       AL,AH                 ; [CPU_] |1303| 
        MOV       @_FpgaDataBlock+31,AL ; [CPU_] |1303| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1304,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1304 | Errz = Absz - (I32)Encoder3;                                           
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock+4 ; [CPU_] |1304| 
        MOVW      DP,#_MotionVarBlock+72 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+72 ; [CPU_] |1304| 
        MOVW      DP,#_FpgaDataBlock+32 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1304| 
        SUB       AL,AH                 ; [CPU_] |1304| 
        MOV       @_FpgaDataBlock+32,AL ; [CPU_] |1304| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1305,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1305 | Erru = Absu - (I32)Encoder4;                                           
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock+6 ; [CPU_] |1305| 
        MOVW      DP,#_MotionVarBlock+74 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+74 ; [CPU_] |1305| 
        MOVW      DP,#_FpgaDataBlock+33 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1305| 
        SUB       AL,AH                 ; [CPU_] |1305| 
        MOV       @_FpgaDataBlock+33,AL ; [CPU_] |1305| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1306,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1306 | Errv = Absv - (I32)Encoder5;                                           
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock+8 ; [CPU_] |1306| 
        MOVW      DP,#_MotionVarBlock+76 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+76 ; [CPU_] |1306| 
        MOVW      DP,#_FpgaDataBlock+34 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1306| 
        SUB       AL,AH                 ; [CPU_] |1306| 
        MOV       @_FpgaDataBlock+34,AL ; [CPU_] |1306| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1307,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1307 | Errw = Absw - (I32)Encoder6;                                           
; 1309 | //Timer0int_endloop1:                                                  
; 1310 | // Acknowledge this interrupt to receive more interrupts from group 1  
;----------------------------------------------------------------------
        MOVL      XAR6,@_FpgaDataBlock+10 ; [CPU_] |1307| 
        MOVW      DP,#_MotionVarBlock+78 ; [CPU_U] 
        MOVL      ACC,@_MotionVarBlock+78 ; [CPU_] |1307| 
        MOVW      DP,#_FpgaDataBlock+35 ; [CPU_U] 
        MOV       AH,AR6                ; [CPU_] |1307| 
        SUB       AL,AH                 ; [CPU_] |1307| 
        MOV       @_FpgaDataBlock+35,AL ; [CPU_] |1307| 
$C$L130:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1311,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1311 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP1;                                
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#1,UNC ; [CPU_] |1311| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1313,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1313 | OSIntExit();        // ¿ªÆô ÈÎÎñÇÐ»»                                   
;----------------------------------------------------------------------
$C$DW$313	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$313, DW_AT_low_pc(0x00)
	.dwattr $C$DW$313, DW_AT_name("_OSIntExit")
	.dwattr $C$DW$313, DW_AT_TI_call

        LCR       #_OSIntExit           ; [CPU_] |1313| 
        ; call occurs [#_OSIntExit] ; [] |1313| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1315,column 1,is_stmt,isa 0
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
$C$DW$314	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$314, DW_AT_low_pc(0x00)
	.dwattr $C$DW$314, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$297, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$297, DW_AT_TI_end_line(0x523)
	.dwattr $C$DW$297, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$297

	.sect	".text"
	.clink
	.global	_ReadFpga_A

$C$DW$315	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$315, DW_AT_name("ReadFpga_A")
	.dwattr $C$DW$315, DW_AT_low_pc(_ReadFpga_A)
	.dwattr $C$DW$315, DW_AT_high_pc(0x00)
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_ReadFpga_A")
	.dwattr $C$DW$315, DW_AT_external
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$315, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$315, DW_AT_TI_begin_line(0x535)
	.dwattr $C$DW$315, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$315, DW_AT_TI_max_frame_size(-28)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1334,column 1,is_stmt,address _ReadFpga_A,isa 0

	.dwfde $C$DW$CIE, _ReadFpga_A
;----------------------------------------------------------------------
; 1333 | int ReadFpga_A() // ·µ»Ø 1 ³É¹¦, 0 Ê§°Ü  »ò×î¸ßÓÅÏÈ¼¶µ÷ÓÃ ÖÐ¶ÏÖÐµ÷ÓÃ ,
;     | _5ms                                                                   
; 1335 | volatile unsigned int data[16];                                        
; 1336 | unsigned int crcdata;                                                  
; 1337 | int i;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadFpga_A                   FR SIZE:  26           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 24 Auto,  2 SOE     *
;***************************************************************

_ReadFpga_A:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -28
;* AR6   assigned to _crcdata
$C$DW$316	.dwtag  DW_TAG_variable
	.dwattr $C$DW$316, DW_AT_name("crcdata")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_crcdata")
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$316, DW_AT_location[DW_OP_reg16]

;* AR5   assigned to _i
$C$DW$317	.dwtag  DW_TAG_variable
	.dwattr $C$DW$317, DW_AT_name("i")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$317, DW_AT_location[DW_OP_reg14]

;* AR1   assigned to _bSucceed
$C$DW$318	.dwtag  DW_TAG_variable
	.dwattr $C$DW$318, DW_AT_name("bSucceed")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_bSucceed")
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$318, DW_AT_location[DW_OP_reg6]

$C$DW$319	.dwtag  DW_TAG_variable
	.dwattr $C$DW$319, DW_AT_name("data")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$224)
	.dwattr $C$DW$319, DW_AT_location[DW_OP_breg20 -16]

$C$DW$320	.dwtag  DW_TAG_variable
	.dwattr $C$DW$320, DW_AT_name("pc")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$245)
	.dwattr $C$DW$320, DW_AT_location[DW_OP_breg20 -24]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1338,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1338 | int bSucceed = 1;                                                      
; 1339 | //U16 tmp;                                                             
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |1338| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1340,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1340 | bReadFpga = 1;                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFpga        ; [CPU_U] 
        MOVB      @_bReadFpga,#1,UNC    ; [CPU_] |1340| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1341,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1341 | if((FpgaDataBlock.bValid & 0x30) == 0x30)                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        MOV       AL,@_FpgaDataBlock+29 ; [CPU_] |1341| 
        ANDB      AL,#0x30              ; [CPU_] |1341| 
        CMPB      AL,#48                ; [CPU_] |1341| 
        B         $C$L131,NEQ           ; [CPU_] |1341| 
        ; branchcc occurs ; [] |1341| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1343,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1343 | Encoder1_last = Encoder1;                                              
;----------------------------------------------------------------------
        MOVL      ACC,@_FpgaDataBlock   ; [CPU_] |1343| 
        MOVW      DP,#_Encoder1_last    ; [CPU_U] 
        MOVL      @_Encoder1_last,ACC   ; [CPU_] |1343| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1344,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1344 | Encoder2_last = Encoder2;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+2  ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+2 ; [CPU_] |1344| 
        MOVW      DP,#_Encoder2_last    ; [CPU_U] 
        MOVL      @_Encoder2_last,ACC   ; [CPU_] |1344| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1345,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1345 | Encoder3_last = Encoder3;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+4  ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+4 ; [CPU_] |1345| 
        MOVW      DP,#_Encoder3_last    ; [CPU_U] 
        MOVL      @_Encoder3_last,ACC   ; [CPU_] |1345| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1346,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1346 | Encoder4_last = Encoder4;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+6  ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+6 ; [CPU_] |1346| 
        MOVW      DP,#_Encoder4_last    ; [CPU_U] 
        MOVL      @_Encoder4_last,ACC   ; [CPU_] |1346| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1347,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1347 | Encoder5_last = Encoder5;                                              
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+8  ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+8 ; [CPU_] |1347| 
        MOVW      DP,#_Encoder5_last    ; [CPU_U] 
        MOVL      @_Encoder5_last,ACC   ; [CPU_] |1347| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1348,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1348 | Encoder6_last = Encoder6;                                              
; 1350 | //----------------------------------------------------------------     
; 1351 | //·¢ËÍÃüÁîÊý¾Ý                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+10 ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+10 ; [CPU_] |1348| 
        MOVW      DP,#_Encoder6_last    ; [CPU_U] 
        MOVL      @_Encoder6_last,ACC   ; [CPU_] |1348| 
$C$L131:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1352,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1352 | data[0] = 0x8900;       // (((pcmd->Motioncmd1.CmdorOther.all)<<8) & 0x
;     | 0FF00 );                                                               
;----------------------------------------------------------------------
        MOV       *-SP[16],#35072       ; [CPU_] |1352| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1353,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1353 | data[1] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[15],#0           ; [CPU_] |1353| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1354,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1354 | data[2] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[14],#0           ; [CPU_] |1354| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1355,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1355 | data[3] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[13],#0           ; [CPU_] |1355| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1356,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1356 | data[4] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[12],#0           ; [CPU_] |1356| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1357,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1357 | data[5] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |1357| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1358,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1358 | data[6] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[10],#0           ; [CPU_] |1358| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1359,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1359 | data[7] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[9],#0            ; [CPU_] |1359| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1360,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1360 | data[8] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |1360| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1361,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1361 | data[9] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1361| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1362,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1362 | data[10] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[6],#0            ; [CPU_] |1362| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1363,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1363 | data[11] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |1363| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1364,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1364 | data[12] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |1364| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1365,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1365 | data[13] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |1365| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1366,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1366 | data[14] = 0x0c700;     //crcÖµc774                                    
;----------------------------------------------------------------------
        MOV       *-SP[2],#50944        ; [CPU_] |1366| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1367,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1367 | data[15] = 0x7400;      //crcÖµ                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#29696        ; [CPU_] |1367| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1369,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1369 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1369| 
        MOV       AL,AR5                ; [CPU_] |1369| 
        CMPB      AL,#16                ; [CPU_] |1369| 
        B         $C$L133,GEQ           ; [CPU_] |1369| 
        ; branchcc occurs ; [] |1369| 
        SETC      SXM                   ; [CPU_] 
$C$L132:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1371,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1371 | while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú             
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1371| 
        B         $C$L132,NTC           ; [CPU_] |1371| 
        ; branchcc occurs ; [] |1371| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1372,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1372 | SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1372| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1373,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1373 | SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1373| 
        SUBB      XAR4,#16              ; [CPU_U] |1373| 
        MOVU      ACC,AR4               ; [CPU_] |1373| 
        ADD       ACC,AR5               ; [CPU_] |1373| 
        MOVL      XAR4,ACC              ; [CPU_] |1373| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1373| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1373| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1369,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1369| 
        MOV       AL,AR5                ; [CPU_] |1369| 
        CMPB      AL,#16                ; [CPU_] |1369| 
        B         $C$L132,LT            ; [CPU_] |1369| 
        ; branchcc occurs ; [] |1369| 
$C$L133:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1376,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1376 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          // µÈµ½·¢ËÍÍê³É  È¡Ê£Óà
;     | Êý,¿ÉÄÜËÀ»ú                                                            
; 1378 | //---------·¢ËÍ³É¹¦È·ÈÏ-------------------------------                 
; 1379 | do{                                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1376| 
        B         $C$L133,NEQ           ; [CPU_] |1376| 
        ; branchcc occurs ; [] |1376| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1380,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1380 | if(IsSendSucced(1)) break;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1380| 
        B         $C$L134,TC            ; [CPU_] |1380| 
        ; branchcc occurs ; [] |1380| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1381,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1381 | US_DELAY(3);    //ÑÓ³Ù                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1381| 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$321, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1381| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1381| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1382,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1382 | if(IsSendSucced(1)) break;                                             
; 1383 | //Ð´ 5 ³¡ 0 Êý¾Ý                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1382| 
        B         $C$L134,TC            ; [CPU_] |1382| 
        ; branchcc occurs ; [] |1382| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1384,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1384 | writezero();                                                           
;----------------------------------------------------------------------
$C$DW$322	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_name("_writezero")
	.dwattr $C$DW$322, DW_AT_TI_call

        LCR       #_writezero           ; [CPU_] |1384| 
        ; call occurs [#_writezero] ; [] |1384| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1385,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1385 | US_DELAY(3);    //ÑÓ                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1385| 
$C$DW$323	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$323, DW_AT_low_pc(0x00)
	.dwattr $C$DW$323, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$323, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1385| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1385| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1386,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1386 | writezero();                                                           
;----------------------------------------------------------------------
$C$DW$324	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$324, DW_AT_low_pc(0x00)
	.dwattr $C$DW$324, DW_AT_name("_writezero")
	.dwattr $C$DW$324, DW_AT_TI_call

        LCR       #_writezero           ; [CPU_] |1386| 
        ; call occurs [#_writezero] ; [] |1386| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1387,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1387 | US_DELAY(3);    //ÑÓ³Ù                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1387| 
$C$DW$325	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$325, DW_AT_low_pc(0x00)
	.dwattr $C$DW$325, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$325, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1387| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1387| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1388,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1388 | writezero();                                                           
;----------------------------------------------------------------------
$C$DW$326	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$326, DW_AT_low_pc(0x00)
	.dwattr $C$DW$326, DW_AT_name("_writezero")
	.dwattr $C$DW$326, DW_AT_TI_call

        LCR       #_writezero           ; [CPU_] |1388| 
        ; call occurs [#_writezero] ; [] |1388| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1389,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1389 | US_DELAY(3);    //                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1389| 
$C$DW$327	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$327, DW_AT_low_pc(0x00)
	.dwattr $C$DW$327, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$327, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1389| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1389| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1390,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1390 | writezero();                                                           
;----------------------------------------------------------------------
$C$DW$328	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$328, DW_AT_low_pc(0x00)
	.dwattr $C$DW$328, DW_AT_name("_writezero")
	.dwattr $C$DW$328, DW_AT_TI_call

        LCR       #_writezero           ; [CPU_] |1390| 
        ; call occurs [#_writezero] ; [] |1390| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1391,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1391 | US_DELAY(3);    //ÑÓ³Ù                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1391| 
$C$DW$329	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$329, DW_AT_low_pc(0x00)
	.dwattr $C$DW$329, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$329, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1391| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1391| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1392,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1392 | writezero();                                                           
;----------------------------------------------------------------------
$C$DW$330	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$330, DW_AT_low_pc(0x00)
	.dwattr $C$DW$330, DW_AT_name("_writezero")
	.dwattr $C$DW$330, DW_AT_TI_call

        LCR       #_writezero           ; [CPU_] |1392| 
        ; call occurs [#_writezero] ; [] |1392| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1393,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1393 | US_DELAY(3);    //ÑÓ³Ù                                                 
; 1394 | //WriteErrorcodeBuftoBuf(READCMDERR);   //WriteErrCodeA ¹ÊÕÏÂë used in
;     | interrupt                                                              
; 1395 | //FpgaWriteErrorAdd(1); //³ö´í¼Æ´Î                                     
; 1396 | break;                                                                 
; 1397 | //return 0;     // Ê§°Ü  goto   Timer0int_endloop;              //×ª³ö¿
;     | Ú                                                                      
; 1399 | }while(1);                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1393| 
$C$DW$331	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$331, DW_AT_low_pc(0x00)
	.dwattr $C$DW$331, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$331, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1393| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1393| 
$C$L134:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1400,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1400 | FpgaWriteErrorAdd(0);   //³ö´íÇå 0                                     
; 1402 | //################### ½ÓÊÕÊý¾Ý ########################################
;     | #####                                                                  
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1400| 
$C$DW$332	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$332, DW_AT_low_pc(0x00)
	.dwattr $C$DW$332, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$332, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1400| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1400| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1403,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1403 | SpiaRegs.SPIFFRX.bit.RXFIFORESET = 0;  //rxfifo Çå0                    
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       @_SpiaRegs+11,#0xdfff ; [CPU_] |1403| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1404,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1404 | SpiaRegs.SPIFFRX.bit.RXFFOVFCLR=1;  // Clear Overflow flag             
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x4000 ; [CPU_] |1404| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1405,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1405 | SpiaRegs.SPIFFRX.bit.RXFFINTCLR=1;      // Clear Interrupt flag        
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x0040 ; [CPU_] |1405| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1406 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1407,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1407 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1408,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1408 | SpiaRegs.SPIFFRX.bit.RXFIFORESET = 1;   //ÖØÐÂÔÊÐírxfifo               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x2000 ; [CPU_] |1408| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1409,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1409 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1410,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1410 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1411,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1411 | asm("  nop");                                                          
; 1413 | //µÚ1¡Êý¾                                                              
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1414,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1414 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1414| 
        MOV       AL,AR5                ; [CPU_] |1414| 
        CMPB      AL,#16                ; [CPU_] |1414| 
        B         $C$L136,GEQ           ; [CPU_] |1414| 
        ; branchcc occurs ; [] |1414| 
$C$L135:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1416,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1416 | SpiaRegs.SPITXBUF = 0;  //·¢ËÍÊý¾Ý,²úÉúspiclk                          
; 1419 | //È¡Êý                                                                 
;----------------------------------------------------------------------
        MOV       @_SpiaRegs+8,#0       ; [CPU_] |1416| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1414,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1414| 
        MOV       AL,AR5                ; [CPU_] |1414| 
        CMPB      AL,#16                ; [CPU_] |1414| 
        B         $C$L135,LT            ; [CPU_] |1414| 
        ; branchcc occurs ; [] |1414| 
$C$L136:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1420,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1420 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1420| 
        MOV       AL,AR5                ; [CPU_] |1420| 
        CMPB      AL,#16                ; [CPU_] |1420| 
        B         $C$L138,GEQ           ; [CPU_] |1420| 
        ; branchcc occurs ; [] |1420| 
        SETC      SXM                   ; [CPU_] 
$C$L137:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1422,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1422 | while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }                                
;----------------------------------------------------------------------
        AND       AL,@_SpiaRegs+11,#0x1f00 ; [CPU_] |1422| 
        B         $C$L137,EQ            ; [CPU_] |1422| 
        ; branchcc occurs ; [] |1422| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1423,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1423 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý                        
; 1426 | //µÚ2³¡Êý¾Ý                                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1423| 
        SUBB      XAR4,#16              ; [CPU_U] |1423| 
        MOVZ      AR4,AR4               ; [CPU_] |1423| 
        MOVL      ACC,XAR4              ; [CPU_] |1423| 
        ADD       ACC,AR5               ; [CPU_] |1423| 
        MOVL      XAR4,ACC              ; [CPU_] |1423| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1423| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1423| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1420,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1420| 
        MOV       AL,AR5                ; [CPU_] |1420| 
        CMPB      AL,#16                ; [CPU_] |1420| 
        B         $C$L137,LT            ; [CPU_] |1420| 
        ; branchcc occurs ; [] |1420| 
$C$L138:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1427,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1427 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1427| 
        MOV       AL,AR5                ; [CPU_] |1427| 
        CMPB      AL,#16                ; [CPU_] |1427| 
        B         $C$L140,GEQ           ; [CPU_] |1427| 
        ; branchcc occurs ; [] |1427| 
$C$L139:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1429,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1429 | SpiaRegs.SPITXBUF = 0;  //·¢ ,²úÉúspiclk                               
; 1432 | #warn " ²»ÐèÒª" AlarmScan1();                                          
; 1434 | //±£´æµÚ1³¡½ÓÊÕµÄÊý¾Ý                                                  
;----------------------------------------------------------------------
        MOV       @_SpiaRegs+8,#0       ; [CPU_] |1429| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1427,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1427| 
        MOV       AL,AR5                ; [CPU_] |1427| 
        CMPB      AL,#16                ; [CPU_] |1427| 
        B         $C$L139,LT            ; [CPU_] |1427| 
        ; branchcc occurs ; [] |1427| 
$C$L140:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1435,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1435 | crcdata = CRC16_calculata_q((unsigned int*)data,14); //¼ÆËãcrc         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1435| 
        MOVB      AL,#14                ; [CPU_] |1435| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#16              ; [CPU_U] |1435| 
        MOVZ      AR4,AR4               ; [CPU_] |1435| 
$C$DW$333	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$333, DW_AT_low_pc(0x00)
	.dwattr $C$DW$333, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$333, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |1435| 
        ; call occurs [#_CRC16_calculata_q] ; [] |1435| 
        MOVZ      AR6,AL                ; [CPU_] |1435| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1436,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1436 | if(crcdata == ((data[14]<<8) | data[15])) //crcÖµ¶ÔÔò±£´æÊý¾Ý          
;----------------------------------------------------------------------
        MOVZ      AR6,AR6               ; [CPU_] |1436| 
        MOV       ACC,*-SP[2] << #8     ; [CPU_] |1436| 
        OR        AL,*-SP[1]            ; [CPU_] |1436| 
        MOVU      ACC,AL                ; [CPU_] |1436| 
        CMPL      ACC,XAR6              ; [CPU_] |1436| 
        B         $C$L142,NEQ           ; [CPU_] |1436| 
        ; branchcc occurs ; [] |1436| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1438,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1438 | if(data[7] == 0x82)  // 0x81 , 0x82                                    
; 1440 |         //FpgaDataBlock.Value.Encode1Value = (((U32)(data[1] & 0x00ff)<
;     | <24) | ((U32)(data[2] & 0x00ff)<<16) | ((U32)(data[3] & 0x00ff)<<8) | (
;     | (data[4] & 0x00ff)));                                                  
; 1441 |         //FpgaDataBlock.Value.Encode2Value = (((U32)(data[5] & 0x00ff)<
;     | <24) | ((U32)(data[6] & 0x00ff)<<16) | ((U32)(data[8] & 0x00ff)<<8) | (
;     | (data[9] & 0x00ff)));                                                  
; 1442 |         //FpgaDataBlock.Value.Encode3Value = (((U32)(data[10] & 0x00ff)
;     | <<24) | ((U32)(data[11] & 0x00ff)<<16) | ((U32)(data[12] & 0x00ff)<<8) 
;     | | ((data[13] & 0x00ff)));                                              
; 1443 |         Fpga_XCoor = (((U32)(data[1] & 0x00ff)<<8) | ((U32)(data[2] & 0
;     | x00ff)));                                                              
; 1444 |         Fpga_YCoor = (((U32)(data[3] & 0x00ff)<<8) | ((U32)(data[4] & 0
;     | x00ff)));                                                              
; 1445 |         LaserPwr = (((U32)(data[5] & 0x00ff)<<8) | ((U32)(data[6] & 0x0
;     | 0ff)));                                                                
; 1446 |         FPGA_data1 = (((U32)(data[8] & 0x00ff)<<8) | ((U32)(data[9] & 0
;     | x00ff)));  //  CMD=0X0F PWM_FREQ ´«ÈëDSP µÄbit20~8µÄÖµ£¬¹âÏË¼¤¹âÆµÂÊÖµ 
;     |  ¿ÉÒÔ²âÊÔ£¬±ê¼ÇÊ¹ÓÃ ÓÃ                                                 
; 1447 |         FPGA_data2 = (((U32)(data[10] & 0x00ff)<<8) | ((U32)(data[11] &
;     |  0x00ff)));  //CMD=0X0A  ´«ÈëDSP µÄ linedtV ±ÈÀý                       
; 1448 |         // data[10],[11] ¹Ì¶¨Îª 0XFFFF, data[12] ¹Ì¶¨Îª 0XFFFF,        
; 1449 |         //bLaserOn = data[13]&0x0F;  //bit0--laseronoff,  data[13].bit7
;     | ~4 ¹Ì¶¨Îª 0xFF, bit3,2,1 Îª global finish,delaycmdfinish,tiggerfinish  
; 1450 |         bLaserOn = (((U32)(data[12] & 0x00ff)<<8) | ((U32)(data[13] & 0
;     | x00ff))); //bit15--laseron,bit14--finish,bit13--delayfinish,bit12-0: Ds
;     | Start/Dsend                                                            
; 1452 | FpgaDataBlock.bValid |= 0x10;                                          
; 1454 | else  //Ê§°Ü                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[9]            ; [CPU_] |1438| 
        CMPB      AL,#130               ; [CPU_] |1438| 
        B         $C$L141,EQ            ; [CPU_] |1438| 
        ; branchcc occurs ; [] |1438| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1456,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1456 | data[1] = 0xff;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[15],#255,UNC     ; [CPU_] |1456| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1457,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1457 | bSucceed = 0; // Ê§°Ü                                                  
; 1460 | else                                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1457| 
        B         $C$L143,UNC           ; [CPU_] |1457| 
        ; branch occurs ; [] |1457| 
$C$L141:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1443,column 4,is_stmt,isa 0
        MOV       AH,*-SP[15]           ; [CPU_] |1443| 
        MOVW      DP,#_Fpga_XCoor       ; [CPU_U] 
        MOV       AL,*-SP[14]           ; [CPU_] |1443| 
        MOVB      AL.MSB,AH             ; [CPU_] |1443| 
        MOV       @_Fpga_XCoor,AL       ; [CPU_] |1443| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1444,column 4,is_stmt,isa 0
        MOVW      DP,#_Fpga_YCoor       ; [CPU_U] 
        MOV       AH,*-SP[13]           ; [CPU_] |1444| 
        MOV       AL,*-SP[12]           ; [CPU_] |1444| 
        MOVB      AL.MSB,AH             ; [CPU_] |1444| 
        MOV       @_Fpga_YCoor,AL       ; [CPU_] |1444| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1445,column 4,is_stmt,isa 0
        MOVW      DP,#_LaserPwr         ; [CPU_U] 
        MOV       AH,*-SP[11]           ; [CPU_] |1445| 
        MOV       AL,*-SP[10]           ; [CPU_] |1445| 
        MOVB      AL.MSB,AH             ; [CPU_] |1445| 
        MOV       @_LaserPwr,AL         ; [CPU_] |1445| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1446,column 4,is_stmt,isa 0
        MOVW      DP,#_FPGA_data1       ; [CPU_U] 
        MOV       AH,*-SP[8]            ; [CPU_] |1446| 
        MOV       AL,*-SP[7]            ; [CPU_] |1446| 
        MOVB      AL.MSB,AH             ; [CPU_] |1446| 
        MOV       @_FPGA_data1,AL       ; [CPU_] |1446| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1447,column 4,is_stmt,isa 0
        MOV       AH,*-SP[6]            ; [CPU_] |1447| 
        MOV       AL,*-SP[5]            ; [CPU_] |1447| 
        MOVB      AL.MSB,AH             ; [CPU_] |1447| 
        MOV       @_FPGA_data2,AL       ; [CPU_] |1447| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1450,column 4,is_stmt,isa 0
        MOVW      DP,#_bLaserOn         ; [CPU_U] 
        MOV       AH,*-SP[4]            ; [CPU_] |1450| 
        MOV       AL,*-SP[3]            ; [CPU_] |1450| 
        MOVB      AL.MSB,AH             ; [CPU_] |1450| 
        MOV       @_bLaserOn,AL         ; [CPU_] |1450| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1452,column 3,is_stmt,isa 0
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        OR        @_FpgaDataBlock+29,#0x0010 ; [CPU_] |1452| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1453,column 3,is_stmt,isa 0
        B         $C$L143,UNC           ; [CPU_] |1453| 
        ; branch occurs ; [] |1453| 
$C$L142:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1462,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1462 | char pc[8]="Rerr ";                                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1462| 
        SUBB      XAR4,#24              ; [CPU_U] |1462| 
        MOVZ      AR4,AR4               ; [CPU_] |1462| 
        MOVL      XAR7,#_$P$T3$4        ; [CPU_U] |1462| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1462| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1463,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1463 | ScibSendDataInInterrupt(pc);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1463| 
        SUBB      XAR4,#24              ; [CPU_U] |1463| 
        MOVZ      AR4,AR4               ; [CPU_] |1463| 
$C$DW$334	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$334, DW_AT_low_pc(0x00)
	.dwattr $C$DW$334, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$334, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1463| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1463| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1464,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1464 | FpgaDataBlock.bValid &= 0x0EF;                                         
; 1466 | //È¡Êý                                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        AND       @_FpgaDataBlock+29,#0x00ef ; [CPU_] |1464| 
$C$L143:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1467,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1467 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1467| 
        MOV       AL,AR5                ; [CPU_] |1467| 
        CMPB      AL,#16                ; [CPU_] |1467| 
        B         $C$L145,GEQ           ; [CPU_] |1467| 
        ; branchcc occurs ; [] |1467| 
        SETC      SXM                   ; [CPU_] 
$C$L144:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1469,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1469 | while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }                                
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       AL,@_SpiaRegs+11,#0x1f00 ; [CPU_] |1469| 
        B         $C$L144,EQ            ; [CPU_] |1469| 
        ; branchcc occurs ; [] |1469| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1470,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1470 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý¾Ý                      
; 1473 | //µÚ3                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1470| 
        SUBB      XAR4,#16              ; [CPU_U] |1470| 
        MOVZ      AR4,AR4               ; [CPU_] |1470| 
        MOVL      ACC,XAR4              ; [CPU_] |1470| 
        ADD       ACC,AR5               ; [CPU_] |1470| 
        MOVL      XAR4,ACC              ; [CPU_] |1470| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1470| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1470| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1467,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1467| 
        MOV       AL,AR5                ; [CPU_] |1467| 
        CMPB      AL,#16                ; [CPU_] |1467| 
        B         $C$L144,LT            ; [CPU_] |1467| 
        ; branchcc occurs ; [] |1467| 
$C$L145:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1474,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1474 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1474| 
        MOV       AL,AR5                ; [CPU_] |1474| 
        CMPB      AL,#16                ; [CPU_] |1474| 
        B         $C$L147,GEQ           ; [CPU_] |1474| 
        ; branchcc occurs ; [] |1474| 
$C$L146:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1476,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1476 | SpiaRegs.SPITXBUF = 0;  //  ,²úÉúspiclk                                
; 1479 | #warn " ²»ÐèÒª" AlarmScan2();                                          
; 1481 | //£´ ³¡½ÓÊÕµÄ Êý¾Ý                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+8       ; [CPU_U] 
        MOV       @_SpiaRegs+8,#0       ; [CPU_] |1476| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1474,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1474| 
        MOV       AL,AR5                ; [CPU_] |1474| 
        CMPB      AL,#16                ; [CPU_] |1474| 
        B         $C$L146,LT            ; [CPU_] |1474| 
        ; branchcc occurs ; [] |1474| 
$C$L147:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1482,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1482 | crcdata = CRC16_calculata_q((unsigned int*)data,14); //¼ÆËãcrc         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1482| 
        MOVB      AL,#14                ; [CPU_] |1482| 
        SUBB      XAR4,#16              ; [CPU_U] |1482| 
        MOVZ      AR4,AR4               ; [CPU_] |1482| 
$C$DW$335	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$335, DW_AT_low_pc(0x00)
	.dwattr $C$DW$335, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$335, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |1482| 
        ; call occurs [#_CRC16_calculata_q] ; [] |1482| 
        MOVZ      AR6,AL                ; [CPU_] |1482| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1483,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1483 | if(crcdata == ((data[14]<<8) | data[15])) //crcÖµ¶ÔÔò±£´æÊý¾Ý          
;----------------------------------------------------------------------
        MOVZ      AR6,AR6               ; [CPU_] |1483| 
        MOV       ACC,*-SP[2] << #8     ; [CPU_] |1483| 
        OR        AL,*-SP[1]            ; [CPU_] |1483| 
        MOVU      ACC,AL                ; [CPU_] |1483| 
        CMPL      ACC,XAR6              ; [CPU_] |1483| 
        B         $C$L150,NEQ           ; [CPU_] |1483| 
        ; branchcc occurs ; [] |1483| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1485,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1485 | if(data[7] == 0x84)  // 0x83,0x84                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[9]            ; [CPU_] |1485| 
        CMPB      AL,#132               ; [CPU_] |1485| 
        B         $C$L149,NEQ           ; [CPU_] |1485| 
        ; branchcc occurs ; [] |1485| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1487,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1487 | FpgaDataBlock.FpgaError.all = (data[0] & 0x00ff); // ³ö´í Âë {emg,sigle
;     | accfinish,interpolationerr,saccerr,accfinish,xyz_finish,WaitStart,saccs
;     | el}                                                                    
; 1488 | // Encoder1                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[16]           ; [CPU_] |1487| 
        MOVW      DP,#_FpgaDataBlock+18 ; [CPU_U] 
        ANDB      AL,#0xff              ; [CPU_] |1487| 
        MOV       @_FpgaDataBlock+18,AL ; [CPU_] |1487| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1489,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1489 | FpgaDataBlock.Value.Encode4Value = (((U32)(data[1] & 0x00ff)<<24) | ((U
;     | 32)(data[2] & 0x00ff)<<16) | ((U32)(data[3] & 0x00ff)<<8) | ((data[4] &
;     |  0x00ff)));                                                            
; 1490 | // Encode2 Axisw ·ÉÐÐ Öá £¬ ËÍÁÏ Öá ±àÂëÆ÷                             
;----------------------------------------------------------------------
        CLRC      SXM                   ; [CPU_] 
        MOV       AL,*-SP[15]           ; [CPU_] |1489| 
        ANDB      AL,#0xff              ; [CPU_] |1489| 
        MOV       ACC,AL << 8           ; [CPU_] |1489| 
        MOVL      XAR7,ACC              ; [CPU_] |1489| 
        MOV       AL,*-SP[14]           ; [CPU_] |1489| 
        ANDB      AL,#0xff              ; [CPU_] |1489| 
        MOVZ      AR6,AL                ; [CPU_] |1489| 
        MOVL      ACC,XAR7              ; [CPU_] |1489| 
        OR        ACC,AR6               ; [CPU_] |1489| 
        LSL       ACC,8                 ; [CPU_] |1489| 
        MOVL      XAR7,ACC              ; [CPU_] |1489| 
        MOV       AL,*-SP[13]           ; [CPU_] |1489| 
        ANDB      AL,#0xff              ; [CPU_] |1489| 
        MOVZ      AR6,AL                ; [CPU_] |1489| 
        MOVL      ACC,XAR7              ; [CPU_] |1489| 
        OR        ACC,AR6               ; [CPU_] |1489| 
        LSL       ACC,8                 ; [CPU_] |1489| 
        MOVL      XAR7,ACC              ; [CPU_] |1489| 
        MOV       AL,*-SP[12]           ; [CPU_] |1489| 
        ANDB      AL,#0xff              ; [CPU_] |1489| 
        MOVZ      AR6,AL                ; [CPU_] |1489| 
        MOVL      ACC,XAR7              ; [CPU_] |1489| 
        OR        ACC,AR6               ; [CPU_] |1489| 
        MOVL      @_FpgaDataBlock+6,ACC ; [CPU_] |1489| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1491,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1491 | FpgaDataBlock.Value.Encode5Value = (((U32)(data[5] & 0x00ff)<<24) | ((U
;     | 32)(data[6] & 0x00ff)<<16) | ((U32)(data[8] & 0x00ff)<<8) | ((data[9] &
;     |  0x00ff)));                                                            
; 1492 | //if((data[6]&(1<<7))) {  FpgaDataBlock.Value.Encode5Value |= 0xFF00000
;     | 0;}                                                                    
; 1493 | // Encode3                                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |1491| 
        ANDB      AL,#0xff              ; [CPU_] |1491| 
        MOV       ACC,AL << 8           ; [CPU_] |1491| 
        MOVL      XAR7,ACC              ; [CPU_] |1491| 
        MOV       AL,*-SP[10]           ; [CPU_] |1491| 
        ANDB      AL,#0xff              ; [CPU_] |1491| 
        MOVZ      AR6,AL                ; [CPU_] |1491| 
        MOVL      ACC,XAR7              ; [CPU_] |1491| 
        OR        ACC,AR6               ; [CPU_] |1491| 
        LSL       ACC,8                 ; [CPU_] |1491| 
        MOVL      XAR7,ACC              ; [CPU_] |1491| 
        MOV       AL,*-SP[8]            ; [CPU_] |1491| 
        ANDB      AL,#0xff              ; [CPU_] |1491| 
        MOVZ      AR6,AL                ; [CPU_] |1491| 
        MOVL      ACC,XAR7              ; [CPU_] |1491| 
        OR        ACC,AR6               ; [CPU_] |1491| 
        LSL       ACC,8                 ; [CPU_] |1491| 
        MOVL      XAR7,ACC              ; [CPU_] |1491| 
        MOV       AL,*-SP[7]            ; [CPU_] |1491| 
        ANDB      AL,#0xff              ; [CPU_] |1491| 
        MOVZ      AR6,AL                ; [CPU_] |1491| 
        MOVL      ACC,XAR7              ; [CPU_] |1491| 
        OR        ACC,AR6               ; [CPU_] |1491| 
        MOVL      @_FpgaDataBlock+8,ACC ; [CPU_] |1491| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1494,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1494 | FpgaDataBlock.Value.Encode6Value = (((U32)(data[10] & 0x00ff)<<24) | ((
;     | U32)(data[11] & 0x00ff)<<16) | ((U32)(data[12] & 0x00ff)<<8) | ((data[1
;     | 3] & 0x00ff)));                                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |1494| 
        ANDB      AL,#0xff              ; [CPU_] |1494| 
        MOV       ACC,AL << 8           ; [CPU_] |1494| 
        MOVL      XAR7,ACC              ; [CPU_] |1494| 
        MOV       AL,*-SP[5]            ; [CPU_] |1494| 
        ANDB      AL,#0xff              ; [CPU_] |1494| 
        MOVZ      AR6,AL                ; [CPU_] |1494| 
        MOVL      ACC,XAR7              ; [CPU_] |1494| 
        OR        ACC,AR6               ; [CPU_] |1494| 
        LSL       ACC,8                 ; [CPU_] |1494| 
        MOVL      XAR7,ACC              ; [CPU_] |1494| 
        MOV       AL,*-SP[4]            ; [CPU_] |1494| 
        ANDB      AL,#0xff              ; [CPU_] |1494| 
        MOVZ      AR6,AL                ; [CPU_] |1494| 
        MOVL      ACC,XAR7              ; [CPU_] |1494| 
        OR        ACC,AR6               ; [CPU_] |1494| 
        LSL       ACC,8                 ; [CPU_] |1494| 
        MOVL      XAR7,ACC              ; [CPU_] |1494| 
        MOV       AL,*-SP[3]            ; [CPU_] |1494| 
        ANDB      AL,#0xff              ; [CPU_] |1494| 
        MOVZ      AR6,AL                ; [CPU_] |1494| 
        MOVL      ACC,XAR7              ; [CPU_] |1494| 
        OR        ACC,AR6               ; [CPU_] |1494| 
        MOVL      @_FpgaDataBlock+10,ACC ; [CPU_] |1494| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1498,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1498 | GalvoX          = FpgaDataBlock.Value.Encode4Value; // Xpls            
;----------------------------------------------------------------------
        MOVL      ACC,@_FpgaDataBlock+6 ; [CPU_] |1498| 
        MOVW      DP,#_GalvoX           ; [CPU_U] 
        MOVL      @_GalvoX,ACC          ; [CPU_] |1498| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1499,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1499 | GalvoBoth       = FpgaDataBlock.Value.Encode5Value; // Both            
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+8  ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+8 ; [CPU_] |1499| 
        MOVW      DP,#_GalvoBoth        ; [CPU_U] 
        MOVL      @_GalvoBoth,ACC       ; [CPU_] |1499| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1500,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1500 | GalvoW          = FpgaDataBlock.Value.Encode6Value; // wpls            
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+10 ; [CPU_U] 
        MOVL      ACC,@_FpgaDataBlock+10 ; [CPU_] |1500| 
        MOVW      DP,#_GalvoW           ; [CPU_U] 
        MOVL      @_GalvoW,ACC          ; [CPU_] |1500| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1502,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1502 | if(bSignWait && logicXYcnt <203) { //debug                             
; 1503 |         //LogicDataXY[0][logicXYcnt]    = Absx;                        
;----------------------------------------------------------------------
        MOVW      DP,#_bSignWait        ; [CPU_U] 
        MOV       AL,@_bSignWait        ; [CPU_] |1502| 
        B         $C$L148,EQ            ; [CPU_] |1502| 
        ; branchcc occurs ; [] |1502| 
        MOVW      DP,#_logicXYcnt       ; [CPU_U] 
        MOV       AL,@_logicXYcnt       ; [CPU_] |1502| 
        CMPB      AL,#203               ; [CPU_] |1502| 
        B         $C$L148,GEQ           ; [CPU_] |1502| 
        ; branchcc occurs ; [] |1502| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1504,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1504 | LogicDataXY[0][logicXYcnt]      = GalvoX; // Xpls                      
;----------------------------------------------------------------------
        SETC      SXM                   ; [CPU_] 
        MOV       ACC,@_logicXYcnt << 1 ; [CPU_] |1504| 
        MOVW      DP,#_GalvoX           ; [CPU_U] 
        MOVL      XAR6,@_GalvoX         ; [CPU_] |1504| 
        MOVL      XAR4,#_LogicDataXY    ; [CPU_U] |1504| 
        ADDL      XAR4,ACC              ; [CPU_] |1504| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1504| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1505,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1505 | LogicDataXY[1][logicXYcnt]      = GalvoW; // wpls                      
; 1506 | //if(logicXYcnt == 195) ESTOP0;                                        
;----------------------------------------------------------------------
        MOVW      DP,#_logicXYcnt       ; [CPU_U] 
        MOVL      XAR4,#_LogicDataXY+406 ; [CPU_U] |1505| 
        MOV       ACC,@_logicXYcnt << 1 ; [CPU_] |1505| 
        ADDL      XAR4,ACC              ; [CPU_] |1505| 
        MOVW      DP,#_GalvoW           ; [CPU_U] 
        MOVL      XAR6,@_GalvoW         ; [CPU_] |1505| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1505| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1507,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1507 | LogicDataXY[2][logicXYcnt] = GalvoBoth; // Both                        
; 1508 | if(logicXYcnt != 0) {                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_logicXYcnt       ; [CPU_U] 
        MOVL      XAR4,#_LogicDataXY+812 ; [CPU_U] |1507| 
        MOV       ACC,@_logicXYcnt << 1 ; [CPU_] |1507| 
        ADDL      XAR4,ACC              ; [CPU_] |1507| 
        MOVW      DP,#_GalvoBoth        ; [CPU_U] 
        MOVL      XAR6,@_GalvoBoth      ; [CPU_] |1507| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1507| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1511,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1511 | logicXYcnt++;                                                          
;----------------------------------------------------------------------
        MOVW      DP,#_logicXYcnt       ; [CPU_U] 
        INC       @_logicXYcnt          ; [CPU_] |1511| 
        MOV       AL,@_logicXYcnt       ; [CPU_] |1511| 
        CMPB      AL,#203               ; [CPU_] |1511| 
        B         $C$L148,NEQ           ; [CPU_] |1511| 
        ; branchcc occurs ; [] |1511| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1512,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1512 | if(logicXYcnt == 203) logicXYcnt = 202;                                
; 1514 | // data[5] == 0XFF, ÒòÎª ±àÂëÆ÷ËÍÀ´ 24Î»£¬ data[5] ¹Ì¶¨Îª 0xFF         
;----------------------------------------------------------------------
        MOVB      @_logicXYcnt,#202,UNC ; [CPU_] |1512| 
$C$L148:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1515,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1515 | FpgaDataBlock.bValid |= 0x20;                                          
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        OR        @_FpgaDataBlock+29,#0x0020 ; [CPU_] |1515| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1516,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1517 | else //Ê§°Ü                                                            
;----------------------------------------------------------------------
        B         $C$L151,UNC           ; [CPU_] |1516| 
        ; branch occurs ; [] |1516| 
$C$L149:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1519,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1519 | data[1] = 0xff;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[15],#255,UNC     ; [CPU_] |1519| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1520,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1520 | bSucceed = 0; // Ê§°Ü                                                  
; 1523 | else                                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1520| 
        B         $C$L151,UNC           ; [CPU_] |1520| 
        ; branch occurs ; [] |1520| 
$C$L150:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1524,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1524 | FpgaDataBlock.bValid &= 0x0DF;                                         
; 1526 | //È¡Êý                                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        AND       @_FpgaDataBlock+29,#0x00df ; [CPU_] |1524| 
$C$L151:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1527,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1527 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1527| 
        MOV       AL,AR5                ; [CPU_] |1527| 
        CMPB      AL,#16                ; [CPU_] |1527| 
        B         $C$L153,GEQ           ; [CPU_] |1527| 
        ; branchcc occurs ; [] |1527| 
        SETC      SXM                   ; [CPU_] 
$C$L152:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1529,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1529 | while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }                                
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       AL,@_SpiaRegs+11,#0x1f00 ; [CPU_] |1529| 
        B         $C$L152,EQ            ; [CPU_] |1529| 
        ; branchcc occurs ; [] |1529| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1530,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1530 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý¾Ý                      
; 1532 | //µÚ4³¡Êý¾Ý                                                            
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1530| 
        SUBB      XAR4,#16              ; [CPU_U] |1530| 
        MOVZ      AR4,AR4               ; [CPU_] |1530| 
        MOVL      ACC,XAR4              ; [CPU_] |1530| 
        ADD       ACC,AR5               ; [CPU_] |1530| 
        MOVL      XAR4,ACC              ; [CPU_] |1530| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1530| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1530| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1527,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1527| 
        MOV       AL,AR5                ; [CPU_] |1527| 
        CMPB      AL,#16                ; [CPU_] |1527| 
        B         $C$L152,LT            ; [CPU_] |1527| 
        ; branchcc occurs ; [] |1527| 
$C$L153:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1533,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1533 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1533| 
        MOV       AL,AR5                ; [CPU_] |1533| 
        CMPB      AL,#16                ; [CPU_] |1533| 
        B         $C$L155,GEQ           ; [CPU_] |1533| 
        ; branchcc occurs ; [] |1533| 
$C$L154:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1535,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1535 | SpiaRegs.SPITXBUF = 0;  //·¢ËÍÊý¾Ý,²úÉúspiclk                          
; 1538 | #warn " ²»ÐèÒª" AlarmScan3();                                          
; 1540 | //±£´æµÚ3³¡½ÓÊÕµÄÊý¾Ý                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+8       ; [CPU_U] 
        MOV       @_SpiaRegs+8,#0       ; [CPU_] |1535| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1533,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1533| 
        MOV       AL,AR5                ; [CPU_] |1533| 
        CMPB      AL,#16                ; [CPU_] |1533| 
        B         $C$L154,LT            ; [CPU_] |1533| 
        ; branchcc occurs ; [] |1533| 
$C$L155:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1541 | crcdata = CRC16_calculata_q((unsigned int*)data,14); //¼ÆËãcrc         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1541| 
        MOVB      AL,#14                ; [CPU_] |1541| 
        SUBB      XAR4,#16              ; [CPU_U] |1541| 
        MOVZ      AR4,AR4               ; [CPU_] |1541| 
$C$DW$336	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$336, DW_AT_low_pc(0x00)
	.dwattr $C$DW$336, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$336, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |1541| 
        ; call occurs [#_CRC16_calculata_q] ; [] |1541| 
        MOVZ      AR6,AL                ; [CPU_] |1541| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1543,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1543 | if(crcdata == ((data[14]<<8) | data[15])) //crcÖµ¶ÔÔò±£´æÊý¾Ý          
;----------------------------------------------------------------------
        MOVZ      AR6,AR6               ; [CPU_] |1543| 
        MOV       ACC,*-SP[2] << #8     ; [CPU_] |1543| 
        OR        AL,*-SP[1]            ; [CPU_] |1543| 
        MOVU      ACC,AL                ; [CPU_] |1543| 
        CMPL      ACC,XAR6              ; [CPU_] |1543| 
        B         $C$L157,NEQ           ; [CPU_] |1543| 
        ; branchcc occurs ; [] |1543| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1545,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1545 | if(data[0] == 0x85)  // 0x85,0x86                                      
; 1547 |         FPGA_Move_Speed = data[1];  // FPGA_Move_Speed Îª FPGA ÕýÔÚ½âÂë
;     | µÄÆð ËÙ¶È : units: pps                                                 
; 1548 |         FPGA_Move_Speed <<= 8;                                         
; 1549 |         FPGA_Move_Speed |= data[2];                                    
; 1550 |         FPGA_Move_Speed <<= 8;                                         
; 1551 |         FPGA_Move_Speed |= data[3];                                    
; 1552 |         LaserVel = (FPGA_Move_Speed>>5); // FPGA ËÙ¶È ËõÐ¡ 32 ±¶       
; 1554 | //      FPGA_data1 = data[4];   // VC1,   ¼´  Fpga_XCoor               
; 1555 | //      FPGA_data1 <<= 8;                                              
; 1556 | //      FPGA_data1 |= data[5];                                         
; 1557 |         //if(FPGA_Move_Speed >= 200000)  ESTOP0;  // DEBUG             
; 1558 | //FpgaDataBlock.Roll.Encode1Roll = ((data[1] << 8) & data[2]);         
; 1559 | //FpgaDataBlock.Roll.Encode2Roll = ((data[3] << 8) & data[4]);         
; 1560 | FpgaDataBlock.Roll.Encode3Roll = ((data[5] << 8) & data[6]);  // ËÍÁÏ ±
;     | àÂëÆ÷Öµ                                                                
; 1561 | FpgaDataBlock.Roll.Encode4Roll = ((data[8] << 8) & data[9]) ;          
; 1562 | FpgaDataBlock.Roll.Encode5Roll = ((data[10] << 8) & data[11]) ;        
; 1563 | FpgaDataBlock.Roll.Encode6Roll = ((data[12] << 8) & data[13]) ;        
; 1564 | FpgaDataBlock.bValid |= 0x40;                                          
; 1566 | else //Ê§°Ü                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[16]           ; [CPU_] |1545| 
        CMPB      AL,#133               ; [CPU_] |1545| 
        B         $C$L156,EQ            ; [CPU_] |1545| 
        ; branchcc occurs ; [] |1545| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1568,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1568 | data[1] = 0xff;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[15],#255,UNC     ; [CPU_] |1568| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1569,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1569 | bSucceed = 0; // Ê§°Ü                                                  
; 1572 | else                                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1569| 
        B         $C$L158,UNC           ; [CPU_] |1569| 
        ; branch occurs ; [] |1569| 
$C$L156:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1547,column 4,is_stmt,isa 0
        MOVU      ACC,*-SP[15]          ; [CPU_] |1547| 
        MOVW      DP,#_FPGA_Move_Speed  ; [CPU_U] 
        MOVL      @_FPGA_Move_Speed,ACC ; [CPU_] |1547| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1548,column 4,is_stmt,isa 0
        LSL       ACC,8                 ; [CPU_] |1548| 
        MOVL      @_FPGA_Move_Speed,ACC ; [CPU_] |1548| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1549,column 4,is_stmt,isa 0
        MOVU      ACC,*-SP[14]          ; [CPU_] |1549| 
        OR        @_FPGA_Move_Speed,AL  ; [CPU_] |1549| 
        OR        @_FPGA_Move_Speed+1,AH ; [CPU_] |1549| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1550,column 4,is_stmt,isa 0
        MOVL      ACC,@_FPGA_Move_Speed ; [CPU_] |1550| 
        LSL       ACC,8                 ; [CPU_] |1550| 
        MOVL      @_FPGA_Move_Speed,ACC ; [CPU_] |1550| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1551,column 4,is_stmt,isa 0
        MOVU      ACC,*-SP[13]          ; [CPU_] |1551| 
        OR        @_FPGA_Move_Speed,AL  ; [CPU_] |1551| 
        OR        @_FPGA_Move_Speed+1,AH ; [CPU_] |1551| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1552,column 4,is_stmt,isa 0
        CLRC      SXM                   ; [CPU_] 
        MOVL      ACC,@_FPGA_Move_Speed ; [CPU_] |1552| 
        SFR       ACC,5                 ; [CPU_] |1552| 
        MOVW      DP,#_LaserVel         ; [CPU_U] 
        MOV       @_LaserVel,AL         ; [CPU_] |1552| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1560,column 3,is_stmt,isa 0
        MOVW      DP,#_FpgaDataBlock+15 ; [CPU_U] 
        MOV       ACC,*-SP[11] << #8    ; [CPU_] |1560| 
        AND       AL,*-SP[10]           ; [CPU_] |1560| 
        MOV       @_FpgaDataBlock+15,AL ; [CPU_] |1560| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1561,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[8] << #8     ; [CPU_] |1561| 
        AND       AL,*-SP[7]            ; [CPU_] |1561| 
        MOV       @_FpgaDataBlock+14,AL ; [CPU_] |1561| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1562,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[6] << #8     ; [CPU_] |1562| 
        AND       AL,*-SP[5]            ; [CPU_] |1562| 
        MOV       @_FpgaDataBlock+13,AL ; [CPU_] |1562| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1563,column 3,is_stmt,isa 0
        MOV       ACC,*-SP[4] << #8     ; [CPU_] |1563| 
        AND       AL,*-SP[3]            ; [CPU_] |1563| 
        MOV       @_FpgaDataBlock+12,AL ; [CPU_] |1563| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1564,column 3,is_stmt,isa 0
        OR        @_FpgaDataBlock+29,#0x0040 ; [CPU_] |1564| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1565,column 3,is_stmt,isa 0
        B         $C$L158,UNC           ; [CPU_] |1565| 
        ; branch occurs ; [] |1565| 
$C$L157:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1573,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1573 | FpgaDataBlock.bValid &= 0x0BF;                                         
; 1575 | //È¡Êý                                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        AND       @_FpgaDataBlock+29,#0x00bf ; [CPU_] |1573| 
$C$L158:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1576,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1576 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |1576| 
        MOV       AL,AR5                ; [CPU_] |1576| 
        CMPB      AL,#16                ; [CPU_] |1576| 
        B         $C$L160,GEQ           ; [CPU_] |1576| 
        ; branchcc occurs ; [] |1576| 
        SETC      SXM                   ; [CPU_] 
$C$L159:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1578,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1578 | while(!SpiaRegs.SPIFFRX.bit.RXFFST) { }                                
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       AL,@_SpiaRegs+11,#0x1f00 ; [CPU_] |1578| 
        B         $C$L159,EQ            ; [CPU_] |1578| 
        ; branchcc occurs ; [] |1578| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1579,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1579 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý¾Ý                      
; 1581 | //±£´æµÚ4³¡½ÓÊÕµÄÊý¾Ý                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1579| 
        SUBB      XAR4,#16              ; [CPU_U] |1579| 
        MOVZ      AR4,AR4               ; [CPU_] |1579| 
        MOVL      ACC,XAR4              ; [CPU_] |1579| 
        ADD       ACC,AR5               ; [CPU_] |1579| 
        MOVL      XAR4,ACC              ; [CPU_] |1579| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1579| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1579| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1576,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |1576| 
        MOV       AL,AR5                ; [CPU_] |1576| 
        CMPB      AL,#16                ; [CPU_] |1576| 
        B         $C$L159,LT            ; [CPU_] |1576| 
        ; branchcc occurs ; [] |1576| 
$C$L160:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1582,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1582 | crcdata = CRC16_calculata_q((unsigned int*)data,14); //¼ÆËãcrc         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1582| 
        MOVB      AL,#14                ; [CPU_] |1582| 
        SUBB      XAR4,#16              ; [CPU_U] |1582| 
        MOVZ      AR4,AR4               ; [CPU_] |1582| 
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$337, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |1582| 
        ; call occurs [#_CRC16_calculata_q] ; [] |1582| 
        MOVZ      AR6,AL                ; [CPU_] |1582| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1583,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1583 | if(crcdata == ((data[14]<<8) | data[15])) //crcÖµ¶ÔÔò±£´æÊý¾Ý          
;----------------------------------------------------------------------
        MOVZ      AR6,AR6               ; [CPU_] |1583| 
        MOV       ACC,*-SP[2] << #8     ; [CPU_] |1583| 
        OR        AL,*-SP[1]            ; [CPU_] |1583| 
        MOVU      ACC,AL                ; [CPU_] |1583| 
        CMPL      ACC,XAR6              ; [CPU_] |1583| 
        B         $C$L163,NEQ           ; [CPU_] |1583| 
        ; branchcc occurs ; [] |1583| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1585,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1585 | if(data[0] == 0x87)  //87,88                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[16]           ; [CPU_] |1585| 
        CMPB      AL,#135               ; [CPU_] |1585| 
        B         $C$L162,NEQ           ; [CPU_] |1585| 
        ; branchcc occurs ; [] |1585| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1587,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1587 | int datax = Aki_disable;        // µ¶ÑÛ CoffsetAngle_syn;       //
;     |  FpgaDataBlock.ConfigandIO.FpgaIOStatus.bit.Aki_bit0                   
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+28 ; [CPU_U] 
        MOV       AL,@_FpgaDataBlock+28 ; [CPU_] |1587| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1588,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1588 | int datax2 = CoffsetAngle_syn;  // µ¶Æ«×ª                              
;----------------------------------------------------------------------
        MOV       AL,@_FpgaDataBlock+28 ; [CPU_] |1588| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1589,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1589 | FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all = data[1]; // (data[1]
;     |  & 0x00ff);                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[15]           ; [CPU_] |1589| 
        MOV       @_FpgaDataBlock+20,AL ; [CPU_] |1589| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1590,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1590 | FpgaDataBlock.ConfigandIO.MotorInput.Motor12.all |= (data[2]<<8); // (d
;     | ata[2] & 0x00ff);                                                      
;----------------------------------------------------------------------
        MOV       ACC,*-SP[14] << #8    ; [CPU_] |1590| 
        OR        @_FpgaDataBlock+20,AL ; [CPU_] |1590| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1591,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1591 | FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all = data[3]; // (data[3]
;     |  & 0x00ff);                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[13]           ; [CPU_] |1591| 
        MOV       @_FpgaDataBlock+21,AL ; [CPU_] |1591| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1592,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1592 | FpgaDataBlock.ConfigandIO.MotorInput.Motor34.all |= (data[4]<<8); // (d
;     | ata[4] & 0x00ff);                                                      
;----------------------------------------------------------------------
        MOV       ACC,*-SP[12] << #8    ; [CPU_] |1592| 
        OR        @_FpgaDataBlock+21,AL ; [CPU_] |1592| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1593,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1593 | FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all = data[5]; // (data[5]
;     |  & 0x00ff);                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |1593| 
        MOV       @_FpgaDataBlock+22,AL ; [CPU_] |1593| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1594,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1594 | FpgaDataBlock.ConfigandIO.MotorInput.Motor56.all |= (data[6]<<8); // (d
;     | ata[6] & 0x00ff);                                                      
;----------------------------------------------------------------------
        MOV       ACC,*-SP[10] << #8    ; [CPU_] |1594| 
        OR        @_FpgaDataBlock+22,AL ; [CPU_] |1594| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1596,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1596 | FpgaDataBlock.Version
;     |  = data[7]; // (data[7] & 0x00ff);                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[9]            ; [CPU_] |1596| 
        MOV       @_FpgaDataBlock+19,AL ; [CPU_] |1596| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1597,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1597 | FpgaDataBlock.ConfigandIO.EmgFinishflags.all    = data[8]; // {emg,dela
;     | yfinish,ols8,ols9,DistanceFinish,alarm,cmdfinish,siglefinish};         
; 1598 | //bLaserOn = (data[8]&0x7);  // Ö»ÓÐ bit0 ÊÇ bLaserOn, bit1,2Îª Ycoor µ
;     | Äbit1,2                                                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[8]            ; [CPU_] |1597| 
        MOV       @_FpgaDataBlock+23,AL ; [CPU_] |1597| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1600,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1600 | FpgaDataBlock.ConfigandIO.EncoderConfigX2U.all  = data[9]; // (data[9]
;     | & 0x00ff);                                                             
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1600| 
        MOV       @_FpgaDataBlock+24,AL ; [CPU_] |1600| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1601,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1601 | FpgaDataBlock.ConfigandIO.Motor12Ctr.all                = data[10]; //
;     | (data[10] & 0x00ff);                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[6]            ; [CPU_] |1601| 
        MOV       @_FpgaDataBlock+25,AL ; [CPU_] |1601| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1602,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1602 | FpgaDataBlock.ConfigandIO.Motor34Ctr.all                = data[11]; //
;     | (data[11] & 0x00ff);                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1602| 
        MOV       @_FpgaDataBlock+26,AL ; [CPU_] |1602| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1603,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1603 | FpgaDataBlock.ConfigandIO.Motor56Ctr.all                = data[12]; //
;     | (data[12] & 0x00ff);                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[4]            ; [CPU_] |1603| 
        MOV       @_FpgaDataBlock+27,AL ; [CPU_] |1603| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1604,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1604 | FpgaDataBlock.ConfigandIO.FpgaIOStatus.all              = data[13]; //
;     | bit0,1-- µ¶ÖÇÄÜÍ¬²½ÃüÁî·´À¡¡£bit2,3 --µ¶2,3 nopwm, bit4,5,6,7 ±íÊ¾ pen,
;     | blade1,2,3 µÄ¿ª¹Ø×´Ì¬                                                  
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1604| 
        MOV       @_FpgaDataBlock+28,AL ; [CPU_] |1604| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1606,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1606 | FpgaDataBlock.bValid |= 0x80;                                          
;----------------------------------------------------------------------
        OR        @_FpgaDataBlock+29,#0x0080 ; [CPU_] |1606| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1607,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1607 | FpgaReadErrorAdd(0);    //³ö´í¼Æ´Î Çå 0                                
; 1609 | //--- ±È½Ï ols7,ols8,ols9 ----------                                   
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1607| 
$C$DW$338	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$338, DW_AT_low_pc(0x00)
	.dwattr $C$DW$338, DW_AT_name("_FpgaReadErrorAdd")
	.dwattr $C$DW$338, DW_AT_TI_call

        LCR       #_FpgaReadErrorAdd    ; [CPU_] |1607| 
        ; call occurs [#_FpgaReadErrorAdd] ; [] |1607| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1610,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1610 | FLAG_OLSx[0] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols7 ; //
;     | µçÀëÐÅºÅ£¬¾ÍÐ÷ÐÅºÅ                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+23 ; [CPU_U] 
        AND       AL,@_FpgaDataBlock+23,#0x0040 ; [CPU_] |1610| 
        MOVW      DP,#_FLAG_OLSx        ; [CPU_U] 
        LSR       AL,6                  ; [CPU_] |1610| 
        MOV       @_FLAG_OLSx,AL        ; [CPU_] |1610| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1611,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1611 | FLAG_OLSx[1] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols8 ;
;     |  // ¸ßÑ¹±¨¾¯ÐÅºÅ                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+23 ; [CPU_U] 
        AND       AL,@_FpgaDataBlock+23,#0x0020 ; [CPU_] |1611| 
        MOVW      DP,#_FLAG_OLSx+1      ; [CPU_U] 
        LSR       AL,5                  ; [CPU_] |1611| 
        MOV       @_FLAG_OLSx+1,AL      ; [CPU_] |1611| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1612,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1612 | FLAG_OLSx[2] = FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.ols9 ;
;     |  // Ë®Àä±¨¾¯                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+23 ; [CPU_U] 
        AND       AL,@_FpgaDataBlock+23,#0x0010 ; [CPU_] |1612| 
        MOVW      DP,#_FLAG_OLSx+2      ; [CPU_U] 
        LSR       AL,4                  ; [CPU_] |1612| 
        MOV       @_FLAG_OLSx+2,AL      ; [CPU_] |1612| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1613,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1613 | if(FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.LaserRangeOver) { if(!b
;     | RangeOver) printf("\n Gen_Over ");        bRangeOver = 1;} // {emg,dela
;     | yfinish,ols8,ols9,DistanceFinish,alarm,cmdfinish,siglefinish}; Ö»ÉèÖÃ ²
;     | »Çå 0                                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+23 ; [CPU_U] 
        TBIT      @_FpgaDataBlock+23,#2 ; [CPU_] |1613| 
        B         $C$L164,NTC           ; [CPU_] |1613| 
        ; branchcc occurs ; [] |1613| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1613,column 70,is_stmt,isa 0
;----------------------------------------------------------------------
; 1614 | //FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Unused_la1              
; 1615 | //FpgaDataBlock.ConfigandIO.EmgFinishflags.bit.Unused_lb1              
; 1617 | else  // Ê§ °Ü                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_bRangeOver       ; [CPU_U] 
        MOV       AL,@_bRangeOver       ; [CPU_] |1613| 
        B         $C$L161,NEQ           ; [CPU_] |1613| 
        ; branchcc occurs ; [] |1613| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1613,column 86,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL12        ; [CPU_U] |1613| 
$C$DW$339	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$339, DW_AT_low_pc(0x00)
	.dwattr $C$DW$339, DW_AT_name("_printf")
	.dwattr $C$DW$339, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1613| 
        ; call occurs [#_printf] ; [] |1613| 
$C$L161:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1613,column 111,is_stmt,isa 0
        MOVW      DP,#_bRangeOver       ; [CPU_U] 
        MOVB      @_bRangeOver,#1,UNC   ; [CPU_] |1613| 
        B         $C$L164,UNC           ; [CPU_] |1613| 
        ; branch occurs ; [] |1613| 
$C$L162:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1619,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1619 | FpgaReadErrorAdd(1);    //³ö´í¼Æ´Î                                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1619| 
$C$DW$340	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$340, DW_AT_low_pc(0x00)
	.dwattr $C$DW$340, DW_AT_name("_FpgaReadErrorAdd")
	.dwattr $C$DW$340, DW_AT_TI_call

        LCR       #_FpgaReadErrorAdd    ; [CPU_] |1619| 
        ; call occurs [#_FpgaReadErrorAdd] ; [] |1619| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1620,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1620 | data[1] = 0xff;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[15],#255,UNC     ; [CPU_] |1620| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1621,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1621 | bSucceed = 0; // Ê§°Ü                                                  
; 1624 | else                                                                   
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1621| 
        B         $C$L164,UNC           ; [CPU_] |1621| 
        ; branch occurs ; [] |1621| 
$C$L163:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1626,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1626 | FpgaReadErrorAdd(1);    //³ö´í¼Æ´Î                                     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1626| 
$C$DW$341	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$341, DW_AT_low_pc(0x00)
	.dwattr $C$DW$341, DW_AT_name("_FpgaReadErrorAdd")
	.dwattr $C$DW$341, DW_AT_TI_call

        LCR       #_FpgaReadErrorAdd    ; [CPU_] |1626| 
        ; call occurs [#_FpgaReadErrorAdd] ; [] |1626| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1627,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1627 | WriteErrorcodeBuftoBuf(READCRCERR); //crc³ö WriteErrCodeA              
;----------------------------------------------------------------------
        MOVB      AL,#37                ; [CPU_] |1627| 
$C$DW$342	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$342, DW_AT_low_pc(0x00)
	.dwattr $C$DW$342, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$342, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1627| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1627| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1628,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1628 | FpgaDataBlock.bValid &= 0x07F;                                         
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+29 ; [CPU_U] 
        AND       @_FpgaDataBlock+29,#0x007f ; [CPU_] |1628| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1629,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1629 | bSucceed = 0; // Ê§°Ü                                                  
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1629| 
$C$L164:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1632,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1632 | if((Encoder5 & 0x800000) == 0x800000)   FlyEncoderVal = ((Encoder5 & 0x
;     | FFFFFF) | 0xFF000000);   // ·ÉÐÐ³¤¶È                                   
;----------------------------------------------------------------------
        MOVW      DP,#_FpgaDataBlock+9  ; [CPU_U] 
        TBIT      @_FpgaDataBlock+9,#7  ; [CPU_] |1632| 
        B         $C$L165,TC            ; [CPU_] |1632| 
        ; branchcc occurs ; [] |1632| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1633,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1633 | else
;     |  FlyEncoderVal = (Encoder5 & 0xFFFFFF);                                
;----------------------------------------------------------------------
        MOVL      ACC,@_FpgaDataBlock+8 ; [CPU_] |1633| 
        MOVW      DP,#_FlyEncoderVal    ; [CPU_U] 
        ANDB      AH,#255               ; [CPU_] |1633| 
        MOVL      @_FlyEncoderVal,ACC   ; [CPU_] |1633| 
        B         $C$L166,UNC           ; [CPU_] |1633| 
        ; branch occurs ; [] |1633| 
$C$L165:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1632,column 41,is_stmt,isa 0
        MOVL      ACC,@_FpgaDataBlock+8 ; [CPU_] |1632| 
        MOVW      DP,#_FlyEncoderVal    ; [CPU_U] 
        OR        AH,#65280             ; [CPU_] |1632| 
        MOVL      @_FlyEncoderVal,ACC   ; [CPU_] |1632| 
$C$L166:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1636,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1636 | return bSucceed;        // 1 ³É¹¦, 0 Ê§°Ü                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |1636| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1637,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$343	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$343, DW_AT_low_pc(0x00)
	.dwattr $C$DW$343, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$315, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$315, DW_AT_TI_end_line(0x665)
	.dwattr $C$DW$315, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$315

	.sect	".text"
	.clink
	.global	_EventReadFpga

$C$DW$344	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$344, DW_AT_name("EventReadFpga")
	.dwattr $C$DW$344, DW_AT_low_pc(_EventReadFpga)
	.dwattr $C$DW$344, DW_AT_high_pc(0x00)
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_EventReadFpga")
	.dwattr $C$DW$344, DW_AT_external
	.dwattr $C$DW$344, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$344, DW_AT_TI_begin_line(0x667)
	.dwattr $C$DW$344, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$344, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1640,column 1,is_stmt,address _EventReadFpga,isa 0

	.dwfde $C$DW$CIE, _EventReadFpga
;----------------------------------------------------------------------
; 1639 | void EventReadFpga() // »ò×î¸ßÓÅÏÈ¼¶µ÷ÓÃ ÖÐ¶ÏÖÐµ÷ÓÃ _5ms interrupt     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EventReadFpga                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_EventReadFpga:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1641,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1641 | if(bReadFpga) { ESTOP0; printf("\n FPGA_R_FATAL_ERR "); return;}// ³ö´í
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFpga        ; [CPU_U] 
        MOV       AL,@_bReadFpga        ; [CPU_] |1641| 
        B         $C$L167,NEQ           ; [CPU_] |1641| 
        ; branchcc occurs ; [] |1641| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1642,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1642 | ReadFpga_A();                                                          
;----------------------------------------------------------------------
$C$DW$345	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$345, DW_AT_low_pc(0x00)
	.dwattr $C$DW$345, DW_AT_name("_ReadFpga_A")
	.dwattr $C$DW$345, DW_AT_TI_call

        LCR       #_ReadFpga_A          ; [CPU_] |1642| 
        ; call occurs [#_ReadFpga_A] ; [] |1642| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1643,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1643 | bReadFpga = 0;                                                         
;----------------------------------------------------------------------
        MOV       @_bReadFpga,#0        ; [CPU_] |1643| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1644,column 1,is_stmt,isa 0
        B         $C$L168,UNC           ; [CPU_] |1644| 
        ; branch occurs ; [] |1644| 
$C$L167:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1641,column 18,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1641,column 26,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |1641| 
        SPM       #0                    ; [CPU_] 
$C$DW$346	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$346, DW_AT_low_pc(0x00)
	.dwattr $C$DW$346, DW_AT_name("_printf")
	.dwattr $C$DW$346, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1641| 
        ; call occurs [#_printf] ; [] |1641| 
$C$L168:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1644,column 1,is_stmt,isa 0
$C$DW$347	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$347, DW_AT_low_pc(0x00)
	.dwattr $C$DW$347, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$344, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$344, DW_AT_TI_end_line(0x66c)
	.dwattr $C$DW$344, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$344

	.sect	".text"
	.clink
	.global	_Readencoder_Direct

$C$DW$348	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$348, DW_AT_name("Readencoder_Direct")
	.dwattr $C$DW$348, DW_AT_low_pc(_Readencoder_Direct)
	.dwattr $C$DW$348, DW_AT_high_pc(0x00)
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_Readencoder_Direct")
	.dwattr $C$DW$348, DW_AT_external
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$348, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$348, DW_AT_TI_begin_line(0x66e)
	.dwattr $C$DW$348, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$348, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1647,column 1,is_stmt,address _Readencoder_Direct,isa 0

	.dwfde $C$DW$CIE, _Readencoder_Direct
;----------------------------------------------------------------------
; 1646 | bool Readencoder_Direct(void)                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Readencoder_Direct           FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_Readencoder_Direct:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _nRet
$C$DW$349	.dwtag  DW_TAG_variable
	.dwattr $C$DW$349, DW_AT_name("nRet")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$349, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _cpu_sr
$C$DW$350	.dwtag  DW_TAG_variable
	.dwattr $C$DW$350, DW_AT_name("cpu_sr")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$350, DW_AT_location[DW_OP_reg8]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1648,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1648 | int nRet = 0;                                                          
; 1649 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVB      XAR1,#0               ; [CPU_] |1648| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1651,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1651 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$351, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1651| 
        ; call occurs [#_CPU_SR_Save] ; [] |1651| 
        MOVZ      AR2,AL                ; [CPU_] |1651| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1653 | if(bReadFpga) { ESTOP0; printf("\n FPGA_R_FATAL_ERR "); EnableInterrupt
;     | ; DELAY_US(1000); return nRet; }//1MS ºó ·µ»Ø ³ö´í                     
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFpga        ; [CPU_U] 
        MOV       AL,@_bReadFpga        ; [CPU_] |1653| 
        B         $C$L169,EQ            ; [CPU_] |1653| 
        ; branchcc occurs ; [] |1653| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 18,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 26,is_stmt,isa 0
        MOVL      XAR4,#$C$FSL13        ; [CPU_U] |1653| 
        SPM       #0                    ; [CPU_] 
$C$DW$352	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$352, DW_AT_low_pc(0x00)
	.dwattr $C$DW$352, DW_AT_name("_printf")
	.dwattr $C$DW$352, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |1653| 
        ; call occurs [#_printf] ; [] |1653| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 58,is_stmt,isa 0
        MOV       AL,AR2                ; [CPU_] |1653| 
$C$DW$353	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$353, DW_AT_low_pc(0x00)
	.dwattr $C$DW$353, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$353, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1653| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1653| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 75,is_stmt,isa 0
        MOVL      XAR4,#1000            ; [CPU_U] |1653| 
        MOVL      ACC,XAR4              ; [CPU_] |1653| 
$C$DW$354	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$354, DW_AT_low_pc(0x00)
	.dwattr $C$DW$354, DW_AT_name("_DELAY_US")
	.dwattr $C$DW$354, DW_AT_TI_call

        LCR       #_DELAY_US            ; [CPU_] |1653| 
        ; call occurs [#_DELAY_US] ; [] |1653| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1653,column 91,is_stmt,isa 0
        B         $C$L170,UNC           ; [CPU_] |1653| 
        ; branch occurs ; [] |1653| 
$C$L169:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1654,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1654 | nRet = ReadFpga_A();                                                   
;----------------------------------------------------------------------
$C$DW$355	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$355, DW_AT_low_pc(0x00)
	.dwattr $C$DW$355, DW_AT_name("_ReadFpga_A")
	.dwattr $C$DW$355, DW_AT_TI_call

        LCR       #_ReadFpga_A          ; [CPU_] |1654| 
        ; call occurs [#_ReadFpga_A] ; [] |1654| 
        MOVZ      AR1,AL                ; [CPU_] |1654| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1655,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1655 | bReadFpga = 0;                                                         
;----------------------------------------------------------------------
        MOV       @_bReadFpga,#0        ; [CPU_] |1655| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1657,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1657 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |1657| 
$C$DW$356	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$356, DW_AT_low_pc(0x00)
	.dwattr $C$DW$356, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$356, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1657| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1657| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1658,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1658 | return nRet;    // 1 ³É¹¦, 0 Ê§°Ü                                      
;----------------------------------------------------------------------
$C$L170:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1659,column 1,is_stmt,isa 0
        MOV       AL,AR1                ; [CPU_] |1658| 
        MOVL      XAR2,*--SP            ; [CPU_] |1658| 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] |1658| 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$357	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$357, DW_AT_low_pc(0x00)
	.dwattr $C$DW$357, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$348, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$348, DW_AT_TI_end_line(0x67b)
	.dwattr $C$DW$348, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$348

	.sect	".text"
	.clink
	.global	_ReadFpga_LogicData

$C$DW$358	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$358, DW_AT_name("ReadFpga_LogicData")
	.dwattr $C$DW$358, DW_AT_low_pc(_ReadFpga_LogicData)
	.dwattr $C$DW$358, DW_AT_high_pc(0x00)
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_ReadFpga_LogicData")
	.dwattr $C$DW$358, DW_AT_external
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$358, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$358, DW_AT_TI_begin_line(0x680)
	.dwattr $C$DW$358, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$358, DW_AT_TI_max_frame_size(-22)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1665,column 1,is_stmt,address _ReadFpga_LogicData,isa 0

	.dwfde $C$DW$CIE, _ReadFpga_LogicData
;----------------------------------------------------------------------
; 1664 | int ReadFpga_LogicData() // ¶ÁÄÚÖÃÂß¼­·ÖÎöÒÇ Êý¾Ý                      
; 1666 | volatile unsigned int data[16];                                        
; 1667 | unsigned long timecnt = 0L;                                            
; 1668 | int i,datano,j;                                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ReadFpga_LogicData           FR SIZE:  20           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 16 Auto,  4 SOE     *
;***************************************************************

_ReadFpga_LogicData:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
        ADDB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -22
;* AR2   assigned to _timecnt
$C$DW$359	.dwtag  DW_TAG_variable
	.dwattr $C$DW$359, DW_AT_name("timecnt")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_timecnt")
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$359, DW_AT_location[DW_OP_reg8]

;* AR7   assigned to _i
$C$DW$360	.dwtag  DW_TAG_variable
	.dwattr $C$DW$360, DW_AT_name("i")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$360, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _datano
$C$DW$361	.dwtag  DW_TAG_variable
	.dwattr $C$DW$361, DW_AT_name("datano")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_datano")
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$361, DW_AT_location[DW_OP_reg16]

;* AR0   assigned to _j
$C$DW$362	.dwtag  DW_TAG_variable
	.dwattr $C$DW$362, DW_AT_name("j")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_j")
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$362, DW_AT_location[DW_OP_reg4]

;* AR1   assigned to _bSucceed
$C$DW$363	.dwtag  DW_TAG_variable
	.dwattr $C$DW$363, DW_AT_name("bSucceed")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_bSucceed")
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$363, DW_AT_location[DW_OP_reg6]

$C$DW$364	.dwtag  DW_TAG_variable
	.dwattr $C$DW$364, DW_AT_name("data")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$224)
	.dwattr $C$DW$364, DW_AT_location[DW_OP_breg20 -16]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1669,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1669 | int bSucceed = 1;                                                      
; 1670 | U16 tmp;                                                               
;----------------------------------------------------------------------
        MOVB      XAR1,#1               ; [CPU_] |1669| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1672,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1672 | bReadFpga = 1;                                                         
; 1674 | //----------------------------------------------------------------     
; 1675 | //·¢ËÍÃüÁîÊý¾Ý                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFpga        ; [CPU_U] 
        MOVB      @_bReadFpga,#1,UNC    ; [CPU_] |1672| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1676,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1676 | data[0] = 0x9C00;       //Read logicdata ;                             
;----------------------------------------------------------------------
        MOV       *-SP[16],#39936       ; [CPU_] |1676| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1677,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1677 | data[1] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[15],#0           ; [CPU_] |1677| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1678,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1678 | data[2] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[14],#0           ; [CPU_] |1678| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1679,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1679 | data[3] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[13],#0           ; [CPU_] |1679| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1680,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1680 | data[4] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[12],#0           ; [CPU_] |1680| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1681,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1681 | data[5] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |1681| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1682,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1682 | data[6] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[10],#0           ; [CPU_] |1682| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1683,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1683 | data[7] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[9],#0            ; [CPU_] |1683| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1684,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1684 | data[8] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |1684| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1685,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1685 | data[9] = 0;                                                           
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1685| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1686,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1686 | data[10] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[6],#0            ; [CPU_] |1686| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1687,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1687 | data[11] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[5],#0            ; [CPU_] |1687| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1688,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1688 | data[12] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[4],#0            ; [CPU_] |1688| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1689,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1689 | data[13] = 0;                                                          
;----------------------------------------------------------------------
        MOV       *-SP[3],#0            ; [CPU_] |1689| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1690,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1690 | data[14] = 0x8700;      //crcÖµ4787                                    
;----------------------------------------------------------------------
        MOV       *-SP[2],#34560        ; [CPU_] |1690| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1691,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1691 | data[15] = 0x4700;      //crcÖµ                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#18176        ; [CPU_] |1691| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1693,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1693 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |1693| 
        MOV       AL,AR7                ; [CPU_] |1693| 
        CMPB      AL,#16                ; [CPU_] |1693| 
        B         $C$L172,GEQ           ; [CPU_] |1693| 
        ; branchcc occurs ; [] |1693| 
        SETC      SXM                   ; [CPU_] 
$C$L171:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1695,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1695 | while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú             
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1695| 
        B         $C$L171,NTC           ; [CPU_] |1695| 
        ; branchcc occurs ; [] |1695| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1696,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1696 | SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1696| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1697,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1697 | SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1697| 
        SUBB      XAR4,#16              ; [CPU_U] |1697| 
        MOVU      ACC,AR4               ; [CPU_] |1697| 
        ADD       ACC,AR7               ; [CPU_] |1697| 
        MOVL      XAR4,ACC              ; [CPU_] |1697| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1697| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1697| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1693,column 18,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |1693| 
        MOV       AL,AR7                ; [CPU_] |1693| 
        CMPB      AL,#16                ; [CPU_] |1693| 
        B         $C$L171,LT            ; [CPU_] |1693| 
        ; branchcc occurs ; [] |1693| 
$C$L172:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1700,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1700 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          // µÈµ½·¢ËÍÍê³É  È¡Ê£Óà
;     | Êý,¿ÉÄÜËÀ»ú                                                            
; 1702 | //---------·¢ËÍ³É¹¦È·ÈÏ-------------------------------                 
; 1703 | do{                                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1700| 
        B         $C$L172,NEQ           ; [CPU_] |1700| 
        ; branchcc occurs ; [] |1700| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1704,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1704 | if(IsSendSucced(1)) break;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1704| 
        B         $C$L173,TC            ; [CPU_] |1704| 
        ; branchcc occurs ; [] |1704| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1705,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1705 | US_DELAY(3);    //ÑÓ³Ù                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1705| 
$C$DW$365	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$365, DW_AT_low_pc(0x00)
	.dwattr $C$DW$365, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$365, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1705| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1705| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1706,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1706 | if(IsSendSucced(1)) break;                                             
; 1707 | //Ð´ 5 ³¡ 0 Êý¾Ý                                                       
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1706| 
        B         $C$L173,TC            ; [CPU_] |1706| 
        ; branchcc occurs ; [] |1706| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1708,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1708 | ESTOP0;         // ³ö´í                                                
; 1709 | //FpgaWriteErrorAdd(1); //³ö´í¼Æ´Î                                     
; 1710 | break;                                                                 
; 1711 | }while(1);                                                             
; 1713 | //################### ½ÓÊÕÊý¾Ý ########################################
;     | #####                                                                  
;----------------------------------------------------------------------
 ESTOP0
$C$L173:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1714,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1714 | SpiaRegs.SPIFFRX.bit.RXFIFORESET = 0;  //rxfifo Çå0                    
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       @_SpiaRegs+11,#0xdfff ; [CPU_] |1714| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1715,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1715 | SpiaRegs.SPIFFRX.bit.RXFFOVFCLR=1;  // Clear Overflow flag             
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x4000 ; [CPU_] |1715| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1716,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1716 | SpiaRegs.SPIFFRX.bit.RXFFINTCLR=1;      // Clear Interrupt flag        
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x0040 ; [CPU_] |1716| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1717,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1717 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1718,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1718 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1719,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1719 | SpiaRegs.SPIFFRX.bit.RXFIFORESET = 1;   //ÖØÐÂÔÊÐírxfifo               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+11,#0x2000 ; [CPU_] |1719| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1720,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1720 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1721,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1721 | asm("  nop");                                                          
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1722,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1722 | asm("  nop");                                                          
; 1724 | //                                                                     
;----------------------------------------------------------------------
  nop
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1725,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1725 | datano = 0;                                                            
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |1725| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1726,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1726 | timecnt = 0;    //È¡Êý                                                 
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |1726| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1727,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1727 | j=0;                                                                   
; 1728 | do{                                                                    
;----------------------------------------------------------------------
        MOVB      XAR0,#0               ; [CPU_] |1727| 
        SETC      SXM                   ; [CPU_] 
        MOV       PH,#0                 ; [CPU_] |1736| 
$C$L174:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1729,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1729 | for(i=0; i<16 ; i++){   SpiaRegs.SPITXBUF = 0; } // 16 bytes  ·¢ËÍÊý¾Ý,
;     | ²úÉúspiclk                                                             
;----------------------------------------------------------------------
        MOVB      XAR7,#0               ; [CPU_] |1729| 
        MOV       AL,AR7                ; [CPU_] |1729| 
        CMPB      AL,#16                ; [CPU_] |1729| 
        B         $C$L176,GEQ           ; [CPU_] |1729| 
        ; branchcc occurs ; [] |1729| 
$C$L175:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1729,column 25,is_stmt,isa 0
        MOV       @_SpiaRegs+8,#0       ; [CPU_] |1729| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1729,column 19,is_stmt,isa 0
        ADDB      XAR7,#1               ; [CPU_] |1729| 
        MOV       AL,AR7                ; [CPU_] |1729| 
        CMPB      AL,#16                ; [CPU_] |1729| 
        B         $C$L175,LT            ; [CPU_] |1729| 
        ; branchcc occurs ; [] |1729| 
$C$L176:    
        MOVL      XAR4,#100000          ; [CPU_U] |1731| 
$C$L177:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1730,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1730 | while(SpiaRegs.SPIFFRX.bit.RXFFST != 16) {                             
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+11      ; [CPU_U] 
        AND       AL,@_SpiaRegs+11,#0x1f00 ; [CPU_] |1730| 
        LSR       AL,8                  ; [CPU_] |1730| 
        CMPB      AL,#16                ; [CPU_] |1730| 
        B         $C$L178,EQ            ; [CPU_] |1730| 
        ; branchcc occurs ; [] |1730| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1731,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1731 | timecnt++;                                                             
;----------------------------------------------------------------------
        ADDB      XAR2,#1               ; [CPU_] |1731| 
        MOVL      ACC,XAR4              ; [CPU_] |1731| 
        CMPL      ACC,XAR2              ; [CPU_] |1731| 
        B         $C$L177,HIS           ; [CPU_] |1731| 
        ; branchcc occurs ; [] |1731| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1732,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1732 | if(timecnt >100000L) { ESTOP0; break; }                                
; 1734 | i=0;                                                                   
;----------------------------------------------------------------------
 ESTOP0
$C$L178:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1735,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1735 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1735| 
        SUBB      XAR4,#16              ; [CPU_U] |1735| 
        MOVZ      AR4,AR4               ; [CPU_] |1735| 
        MOVB      XAR7,#0               ; [CPU_] |1735| 
        MOVL      ACC,XAR4              ; [CPU_] |1735| 
        ADD       ACC,AR7               ; [CPU_] |1735| 
        MOVL      XAR4,ACC              ; [CPU_] |1735| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1735| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1735| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1736,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1736 | if(datano != data[i])  ESTOP0;                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1736| 
        SUBB      XAR4,#16              ; [CPU_U] |1736| 
        MOVU      ACC,AR4               ; [CPU_] |1736| 
        ADD       ACC,AR7               ; [CPU_] |1736| 
        MOVL      XAR4,ACC              ; [CPU_] |1736| 
        MOV       PL,AR6                ; [CPU_] |1736| 
        MOVU      ACC,*+XAR4[0]         ; [CPU_] |1736| 
        CMPL      ACC,P                 ; [CPU_] |1736| 
        B         $C$L179,EQ            ; [CPU_] |1736| 
        ; branchcc occurs ; [] |1736| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1736,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1737 | i++; //1                                                               
;----------------------------------------------------------------------
 ESTOP0
$C$L179:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1738,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1738 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datax h                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1738| 
        SUBB      XAR4,#16              ; [CPU_U] |1738| 
        MOVZ      AR4,AR4               ; [CPU_] |1738| 
        ADDB      XAR7,#1               ; [CPU_] |1738| 
        MOVL      ACC,XAR4              ; [CPU_] |1738| 
        ADD       ACC,AR7               ; [CPU_] |1738| 
        MOVL      XAR4,ACC              ; [CPU_] |1738| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1738| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1738| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1739,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1739 | LogicData[0][j] = (data[i]<<8);                                        
; 1740 | i++; //2                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1739| 
        SUBB      XAR4,#16              ; [CPU_U] |1739| 
        MOVU      ACC,AR4               ; [CPU_] |1739| 
        ADD       ACC,AR7               ; [CPU_] |1739| 
        MOVL      XAR4,ACC              ; [CPU_] |1739| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1739| 
        MOV       PL,AL                 ; [CPU_] |1739| 
        MOVL      XAR4,#_LogicData      ; [CPU_U] |1739| 
        MOVL      ACC,XAR4              ; [CPU_] |1739| 
        ADD       ACC,AR0               ; [CPU_] |1739| 
        MOVL      XAR4,ACC              ; [CPU_] |1739| 
        SPM       #0                    ; [CPU_] 
        MOV       *+XAR4[0],P           ; [CPU_] |1739| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1741,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1741 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datax l                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1741| 
        SUBB      XAR4,#16              ; [CPU_U] |1741| 
        MOVZ      AR4,AR4               ; [CPU_] |1741| 
        ADDB      XAR7,#1               ; [CPU_] |1741| 
        MOVL      ACC,XAR4              ; [CPU_] |1741| 
        ADD       ACC,AR7               ; [CPU_] |1741| 
        MOVL      XAR4,ACC              ; [CPU_] |1741| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1741| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1741| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1742,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1742 | LogicData[0][j] |= (data[i]<<0);                                       
; 1743 | i++; //3                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1742| 
        MOVL      XAR5,#_LogicData      ; [CPU_U] |1742| 
        MOVL      ACC,XAR5              ; [CPU_] |1742| 
        SUBB      XAR4,#16              ; [CPU_U] |1742| 
        ADD       ACC,AR0               ; [CPU_] |1742| 
        MOVL      XAR5,ACC              ; [CPU_] |1742| 
        MOVU      ACC,AR4               ; [CPU_] |1742| 
        ADD       ACC,AR7               ; [CPU_] |1742| 
        MOVL      XAR4,ACC              ; [CPU_] |1742| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1742| 
        OR        *+XAR5[0],AL          ; [CPU_] |1742| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1744,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1744 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datay h                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1744| 
        SUBB      XAR4,#16              ; [CPU_U] |1744| 
        MOVZ      AR4,AR4               ; [CPU_] |1744| 
        ADDB      XAR7,#1               ; [CPU_] |1744| 
        MOVL      ACC,XAR4              ; [CPU_] |1744| 
        ADD       ACC,AR7               ; [CPU_] |1744| 
        MOVL      XAR4,ACC              ; [CPU_] |1744| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1744| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1744| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1745,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1745 | LogicData[1][j] = (data[i]<<8);                                        
; 1746 | i++; //4                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1745| 
        SUBB      XAR4,#16              ; [CPU_U] |1745| 
        MOVU      ACC,AR4               ; [CPU_] |1745| 
        ADD       ACC,AR7               ; [CPU_] |1745| 
        MOVL      XAR4,ACC              ; [CPU_] |1745| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1745| 
        MOV       PL,AL                 ; [CPU_] |1745| 
        MOVL      XAR4,#_LogicData+256  ; [CPU_U] |1745| 
        MOVL      ACC,XAR4              ; [CPU_] |1745| 
        ADD       ACC,AR0               ; [CPU_] |1745| 
        MOVL      XAR4,ACC              ; [CPU_] |1745| 
        MOV       *+XAR4[0],P           ; [CPU_] |1745| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1747,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1747 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datay l                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1747| 
        SUBB      XAR4,#16              ; [CPU_U] |1747| 
        MOVZ      AR4,AR4               ; [CPU_] |1747| 
        ADDB      XAR7,#1               ; [CPU_] |1747| 
        MOVL      ACC,XAR4              ; [CPU_] |1747| 
        ADD       ACC,AR7               ; [CPU_] |1747| 
        MOVL      XAR4,ACC              ; [CPU_] |1747| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1747| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1747| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1748,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1748 | LogicData[1][j] |= (data[i]<<0);                                       
; 1749 | i++; //5                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1748| 
        MOVL      XAR5,#_LogicData+256  ; [CPU_U] |1748| 
        SUBB      XAR4,#16              ; [CPU_U] |1748| 
        MOVL      ACC,XAR5              ; [CPU_] |1748| 
        ADD       ACC,AR0               ; [CPU_] |1748| 
        MOVL      XAR5,ACC              ; [CPU_] |1748| 
        MOVU      ACC,AR4               ; [CPU_] |1748| 
        ADD       ACC,AR7               ; [CPU_] |1748| 
        MOVL      XAR4,ACC              ; [CPU_] |1748| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1748| 
        OR        *+XAR5[0],AL          ; [CPU_] |1748| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1750,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1750 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý wpos l                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1750| 
        SUBB      XAR4,#16              ; [CPU_U] |1750| 
        MOVZ      AR4,AR4               ; [CPU_] |1750| 
        ADDB      XAR7,#1               ; [CPU_] |1750| 
        MOVL      ACC,XAR4              ; [CPU_] |1750| 
        ADD       ACC,AR7               ; [CPU_] |1750| 
        MOVL      XAR4,ACC              ; [CPU_] |1750| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1750| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1750| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1751,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1751 | LogicData[2][j] = (data[i]<<0);                                        
; 1752 | i++; //6                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1751| 
        SUBB      XAR4,#16              ; [CPU_U] |1751| 
        MOVU      ACC,AR4               ; [CPU_] |1751| 
        ADD       ACC,AR7               ; [CPU_] |1751| 
        MOVL      XAR4,ACC              ; [CPU_] |1751| 
        MOV       PL,*+XAR4[0]          ; [CPU_] |1751| 
        MOVL      XAR4,#_LogicData+512  ; [CPU_U] |1751| 
        MOVL      ACC,XAR4              ; [CPU_] |1751| 
        ADD       ACC,AR0               ; [CPU_] |1751| 
        MOVL      XAR4,ACC              ; [CPU_] |1751| 
        MOV       *+XAR4[0],P           ; [CPU_] |1751| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1753,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1753 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý comy l                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1753| 
        SUBB      XAR4,#16              ; [CPU_U] |1753| 
        MOVZ      AR4,AR4               ; [CPU_] |1753| 
        ADDB      XAR7,#1               ; [CPU_] |1753| 
        MOVL      ACC,XAR4              ; [CPU_] |1753| 
        ADD       ACC,AR7               ; [CPU_] |1753| 
        MOVL      XAR4,ACC              ; [CPU_] |1753| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1753| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1753| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1754,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1754 | LogicData[3][j] = (data[i]<<0);                                        
; 1755 | i++; //7                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1754| 
        SUBB      XAR4,#16              ; [CPU_U] |1754| 
        MOVU      ACC,AR4               ; [CPU_] |1754| 
        ADD       ACC,AR7               ; [CPU_] |1754| 
        MOVL      XAR4,ACC              ; [CPU_] |1754| 
        MOV       PL,*+XAR4[0]          ; [CPU_] |1754| 
        MOVL      XAR4,#_LogicData+768  ; [CPU_U] |1754| 
        MOVL      ACC,XAR4              ; [CPU_] |1754| 
        ADD       ACC,AR0               ; [CPU_] |1754| 
        MOVL      XAR4,ACC              ; [CPU_] |1754| 
        MOV       *+XAR4[0],P           ; [CPU_] |1754| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1756,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1756 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý wpos h8                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1756| 
        SUBB      XAR4,#16              ; [CPU_U] |1756| 
        MOVZ      AR4,AR4               ; [CPU_] |1756| 
        ADDB      XAR7,#1               ; [CPU_] |1756| 
        MOVL      ACC,XAR4              ; [CPU_] |1756| 
        ADD       ACC,AR7               ; [CPU_] |1756| 
        MOVL      XAR4,ACC              ; [CPU_] |1756| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1756| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1756| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1757,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1757 | LogicData[2][j] |= (((data[i]>>0)&0xFF)<<8);                           
; 1758 | i++;                                                                   
; 1759 | //-----------ycom h -------------------                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1757| 
        MOVL      XAR5,#_LogicData+512  ; [CPU_U] |1757| 
        SUBB      XAR4,#16              ; [CPU_U] |1757| 
        MOVL      ACC,XAR5              ; [CPU_] |1757| 
        ADD       ACC,AR0               ; [CPU_] |1757| 
        MOVL      XAR5,ACC              ; [CPU_] |1757| 
        MOVU      ACC,AR4               ; [CPU_] |1757| 
        ADD       ACC,AR7               ; [CPU_] |1757| 
        MOVL      XAR4,ACC              ; [CPU_] |1757| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1757| 
        OR        *+XAR5[0],AL          ; [CPU_] |1757| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1760,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1760 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1760| 
        SUBB      XAR4,#16              ; [CPU_U] |1760| 
        MOVZ      AR4,AR4               ; [CPU_] |1760| 
        ADDB      XAR7,#1               ; [CPU_] |1760| 
        MOVL      ACC,XAR4              ; [CPU_] |1760| 
        ADD       ACC,AR7               ; [CPU_] |1760| 
        MOVL      XAR4,ACC              ; [CPU_] |1760| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1760| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1760| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1761,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1761 | if(0x50 != (data[i]&0xF0))  ESTOP0;                                    
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1761| 
        SUBB      XAR4,#16              ; [CPU_U] |1761| 
        MOVU      ACC,AR4               ; [CPU_] |1761| 
        ADD       ACC,AR7               ; [CPU_] |1761| 
        MOVL      XAR4,ACC              ; [CPU_] |1761| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1761| 
        ANDB      AL,#0xf0              ; [CPU_] |1761| 
        CMPB      AL,#80                ; [CPU_] |1761| 
        B         $C$L180,EQ            ; [CPU_] |1761| 
        ; branchcc occurs ; [] |1761| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1761,column 31,is_stmt,isa 0
 ESTOP0
$C$L180:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1762,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1762 | LogicData[3][j] |= (((data[i]>>0)&0x0F)<<8);  //È¡Êý comy h4           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1762| 
        MOVL      XAR5,#_LogicData+768  ; [CPU_U] |1762| 
        MOVL      ACC,XAR5              ; [CPU_] |1762| 
        SUBB      XAR4,#16              ; [CPU_U] |1762| 
        ADD       ACC,AR0               ; [CPU_] |1762| 
        MOVL      XAR5,ACC              ; [CPU_] |1762| 
        MOVU      ACC,AR4               ; [CPU_] |1762| 
        ADD       ACC,AR7               ; [CPU_] |1762| 
        MOVL      XAR4,ACC              ; [CPU_] |1762| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1762| 
        AND       AL,AL,#0x0fff         ; [CPU_] |1762| 
        OR        *+XAR5[0],AL          ; [CPU_] |1762| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1763,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1763 | if((data[i]&(1<<3)))    LogicData[3][j] |= 0xF000;      //comy ·ûºÅÎ»À©
;     | Õ¹                                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1763| 
        SUBB      XAR4,#16              ; [CPU_U] |1763| 
        MOVU      ACC,AR4               ; [CPU_] |1763| 
        ADD       ACC,AR7               ; [CPU_] |1763| 
        MOVL      XAR4,ACC              ; [CPU_] |1763| 
        TBIT      *+XAR4[0],#3          ; [CPU_] |1763| 
        B         $C$L181,NTC           ; [CPU_] |1763| 
        ; branchcc occurs ; [] |1763| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1763,column 24,is_stmt,isa 0
;----------------------------------------------------------------------
; 1764 | //------ change frame --------                                         
; 1765 | j++;                                                                   
; 1766 | i++; //1                                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#_LogicData+768  ; [CPU_U] |1763| 
        MOVL      ACC,XAR4              ; [CPU_] |1763| 
        ADD       ACC,AR0               ; [CPU_] |1763| 
        MOVL      XAR4,ACC              ; [CPU_] |1763| 
        OR        *+XAR4[0],#0xf000     ; [CPU_] |1763| 
$C$L181:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1767,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1767 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datax h                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1767| 
        SUBB      XAR4,#16              ; [CPU_U] |1767| 
        MOVZ      AR4,AR4               ; [CPU_] |1767| 
        ADDB      XAR7,#1               ; [CPU_] |1767| 
        MOVL      ACC,XAR4              ; [CPU_] |1767| 
        ADD       ACC,AR7               ; [CPU_] |1767| 
        MOVL      XAR4,ACC              ; [CPU_] |1767| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1767| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1767| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1768,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1768 | LogicData[0][j] = (data[i]<<8);                                        
; 1769 | i++; //2                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1768| 
        SUBB      XAR4,#16              ; [CPU_U] |1768| 
        MOVU      ACC,AR4               ; [CPU_] |1768| 
        ADD       ACC,AR7               ; [CPU_] |1768| 
        MOVL      XAR4,ACC              ; [CPU_] |1768| 
        ADDB      XAR0,#1               ; [CPU_] |1768| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1768| 
        MOV       PL,AL                 ; [CPU_] |1768| 
        MOVL      XAR4,#_LogicData      ; [CPU_U] |1768| 
        MOVL      ACC,XAR4              ; [CPU_] |1768| 
        ADD       ACC,AR0               ; [CPU_] |1768| 
        MOVL      XAR4,ACC              ; [CPU_] |1768| 
        SPM       #0                    ; [CPU_] 
        MOV       *+XAR4[0],P           ; [CPU_] |1768| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1770,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1770 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datax l                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1770| 
        SUBB      XAR4,#16              ; [CPU_U] |1770| 
        MOVZ      AR4,AR4               ; [CPU_] |1770| 
        ADDB      XAR7,#1               ; [CPU_] |1770| 
        MOVL      ACC,XAR4              ; [CPU_] |1770| 
        ADD       ACC,AR7               ; [CPU_] |1770| 
        MOVL      XAR4,ACC              ; [CPU_] |1770| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1770| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1770| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1771,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1771 | LogicData[0][j] |= (data[i]<<0);                                       
; 1772 | i++; //3                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1771| 
        MOVL      XAR5,#_LogicData      ; [CPU_U] |1771| 
        MOVL      ACC,XAR5              ; [CPU_] |1771| 
        SUBB      XAR4,#16              ; [CPU_U] |1771| 
        ADD       ACC,AR0               ; [CPU_] |1771| 
        MOVL      XAR5,ACC              ; [CPU_] |1771| 
        MOVU      ACC,AR4               ; [CPU_] |1771| 
        ADD       ACC,AR7               ; [CPU_] |1771| 
        MOVL      XAR4,ACC              ; [CPU_] |1771| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1771| 
        OR        *+XAR5[0],AL          ; [CPU_] |1771| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1773,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1773 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datay h                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1773| 
        SUBB      XAR4,#16              ; [CPU_U] |1773| 
        MOVZ      AR4,AR4               ; [CPU_] |1773| 
        ADDB      XAR7,#1               ; [CPU_] |1773| 
        MOVL      ACC,XAR4              ; [CPU_] |1773| 
        ADD       ACC,AR7               ; [CPU_] |1773| 
        MOVL      XAR4,ACC              ; [CPU_] |1773| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1773| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1773| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1774,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1774 | LogicData[1][j] = (data[i]<<8);                                        
; 1775 | i++; //4                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1774| 
        SUBB      XAR4,#16              ; [CPU_U] |1774| 
        MOVU      ACC,AR4               ; [CPU_] |1774| 
        ADD       ACC,AR7               ; [CPU_] |1774| 
        MOVL      XAR4,ACC              ; [CPU_] |1774| 
        MOV       ACC,*+XAR4[0] << #8   ; [CPU_] |1774| 
        MOV       PL,AL                 ; [CPU_] |1774| 
        MOVL      XAR4,#_LogicData+256  ; [CPU_U] |1774| 
        MOVL      ACC,XAR4              ; [CPU_] |1774| 
        ADD       ACC,AR0               ; [CPU_] |1774| 
        MOVL      XAR4,ACC              ; [CPU_] |1774| 
        MOV       *+XAR4[0],P           ; [CPU_] |1774| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1776,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1776 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý datay l                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1776| 
        SUBB      XAR4,#16              ; [CPU_U] |1776| 
        MOVZ      AR4,AR4               ; [CPU_] |1776| 
        ADDB      XAR7,#1               ; [CPU_] |1776| 
        MOVL      ACC,XAR4              ; [CPU_] |1776| 
        ADD       ACC,AR7               ; [CPU_] |1776| 
        MOVL      XAR4,ACC              ; [CPU_] |1776| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1776| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1776| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1777,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1777 | LogicData[1][j] |= (data[i]<<0);                                       
; 1778 | i++; //5                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1777| 
        MOVL      XAR5,#_LogicData+256  ; [CPU_U] |1777| 
        SUBB      XAR4,#16              ; [CPU_U] |1777| 
        MOVL      ACC,XAR5              ; [CPU_] |1777| 
        ADD       ACC,AR0               ; [CPU_] |1777| 
        MOVL      XAR5,ACC              ; [CPU_] |1777| 
        MOVU      ACC,AR4               ; [CPU_] |1777| 
        ADD       ACC,AR7               ; [CPU_] |1777| 
        MOVL      XAR4,ACC              ; [CPU_] |1777| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |1777| 
        OR        *+XAR5[0],AL          ; [CPU_] |1777| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1779,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1779 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý wpos l                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1779| 
        SUBB      XAR4,#16              ; [CPU_U] |1779| 
        MOVZ      AR4,AR4               ; [CPU_] |1779| 
        ADDB      XAR7,#1               ; [CPU_] |1779| 
        MOVL      ACC,XAR4              ; [CPU_] |1779| 
        ADD       ACC,AR7               ; [CPU_] |1779| 
        MOVL      XAR4,ACC              ; [CPU_] |1779| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1779| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1779| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1780,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1780 | LogicData[2][j] = (data[i]<<0);                                        
; 1781 | i++; //6                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1780| 
        SUBB      XAR4,#16              ; [CPU_U] |1780| 
        MOVU      ACC,AR4               ; [CPU_] |1780| 
        ADD       ACC,AR7               ; [CPU_] |1780| 
        MOVL      XAR4,ACC              ; [CPU_] |1780| 
        MOV       PL,*+XAR4[0]          ; [CPU_] |1780| 
        MOVL      XAR4,#_LogicData+512  ; [CPU_U] |1780| 
        MOVL      ACC,XAR4              ; [CPU_] |1780| 
        ADD       ACC,AR0               ; [CPU_] |1780| 
        MOVL      XAR4,ACC              ; [CPU_] |1780| 
        MOV       *+XAR4[0],P           ; [CPU_] |1780| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1782,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1782 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý comy l (ÉÙ ¸ß 4 Î» £©  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1782| 
        SUBB      XAR4,#16              ; [CPU_U] |1782| 
        MOVZ      AR4,AR4               ; [CPU_] |1782| 
        ADDB      XAR7,#1               ; [CPU_] |1782| 
        MOVL      ACC,XAR4              ; [CPU_] |1782| 
        ADD       ACC,AR7               ; [CPU_] |1782| 
        MOVL      XAR4,ACC              ; [CPU_] |1782| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1782| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1782| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1783,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1783 | LogicData[3][j] = (data[i]<<0);                                        
; 1784 | i++; //7                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1783| 
        SUBB      XAR4,#16              ; [CPU_U] |1783| 
        MOVU      ACC,AR4               ; [CPU_] |1783| 
        ADD       ACC,AR7               ; [CPU_] |1783| 
        MOVL      XAR4,ACC              ; [CPU_] |1783| 
        MOV       PL,*+XAR4[0]          ; [CPU_] |1783| 
        MOVL      XAR4,#_LogicData+768  ; [CPU_U] |1783| 
        MOVL      ACC,XAR4              ; [CPU_] |1783| 
        ADD       ACC,AR0               ; [CPU_] |1783| 
        MOVL      XAR4,ACC              ; [CPU_] |1783| 
        MOV       *+XAR4[0],P           ; [CPU_] |1783| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1785,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1785 | data[i] = ((SpiaRegs.SPIRXBUF) & 0x0ff); //È¡Êý wpos h4                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1785| 
        SUBB      XAR4,#16              ; [CPU_U] |1785| 
        MOVZ      AR4,AR4               ; [CPU_] |1785| 
        ADDB      XAR7,#1               ; [CPU_] |1785| 
        MOVL      ACC,XAR4              ; [CPU_] |1785| 
        ADD       ACC,AR7               ; [CPU_] |1785| 
        MOVL      XAR4,ACC              ; [CPU_] |1785| 
        MOVB      AL.LSB,@_SpiaRegs+7   ; [CPU_] |1785| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1785| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1786,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1786 | LogicData[2][j] |= (((data[i]>>0)&0xFF)<<8);                           
; 1788 | //LogicData[2][j] |= (((data[i]>>4)&0x0F)<<8);                         
; 1789 | //LogicData[3][j] |= (((data[i]>>0)&0x0F)<<8);  //È¡Êý comy h4         
; 1790 | //if((data[i]&(1<<7)))  LogicData[2][j] |= 0xF000;      //comx ·ûºÅÎ»À©
;     | Õ¹                                                                     
; 1791 | //if((data[i]&(1<<3)))  LogicData[3][j] |= 0xF000;      //comy ·ûºÅÎ»À©
;     | Õ¹                                                                     
; 1793 | j++;                                                                   
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1786| 
        MOVL      XAR4,#_LogicData+512  ; [CPU_U] |1786| 
        SUBB      XAR5,#16              ; [CPU_U] |1786| 
        MOVL      ACC,XAR4              ; [CPU_] |1786| 
        ADD       ACC,AR0               ; [CPU_] |1786| 
        MOVL      XAR4,ACC              ; [CPU_] |1786| 
        MOVU      ACC,AR5               ; [CPU_] |1786| 
        ADD       ACC,AR7               ; [CPU_] |1786| 
        MOVL      XAR5,ACC              ; [CPU_] |1786| 
        MOV       ACC,*+XAR5[0] << #8   ; [CPU_] |1786| 
        OR        *+XAR4[0],AL          ; [CPU_] |1786| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1794,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1794 | datano++;                                                              
; 1795 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        ADDB      XAR6,#1               ; [CPU_] |1794| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1796,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1796 | }while(j<256);                                                         
;----------------------------------------------------------------------
        ADDB      XAR0,#1               ; [CPU_] |1796| 
        CMP       AR0,#256              ; [CPU_] |1796| 
        B         $C$L174,LT            ; [CPU_] |1796| 
        ; branchcc occurs ; [] |1796| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1798,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1798 | bReadFpga = 0;          //                                             
;----------------------------------------------------------------------
        MOVW      DP,#_bReadFpga        ; [CPU_U] 
        MOV       @_bReadFpga,#0        ; [CPU_] |1798| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1799,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1799 | ESTOP0;                                                                
;----------------------------------------------------------------------
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1800,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1800 | return bSucceed;        // 1 ³É¹¦, 0 Ê§°Ü                              
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] |1800| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1801,column 1,is_stmt,isa 0
        SUBB      SP,#16                ; [CPU_U] 
	.dwcfi	cfa_offset, -6
        SPM       #0                    ; [CPU_] 
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$366	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$366, DW_AT_low_pc(0x00)
	.dwattr $C$DW$366, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$358, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$358, DW_AT_TI_end_line(0x709)
	.dwattr $C$DW$358, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$358

	.sect	".text"
	.clink
	.global	_DirectionCommandB

$C$DW$367	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$367, DW_AT_name("DirectionCommandB")
	.dwattr $C$DW$367, DW_AT_low_pc(_DirectionCommandB)
	.dwattr $C$DW$367, DW_AT_high_pc(0x00)
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_DirectionCommandB")
	.dwattr $C$DW$367, DW_AT_external
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$367, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$367, DW_AT_TI_begin_line(0x70e)
	.dwattr $C$DW$367, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$367, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1807,column 1,is_stmt,address _DirectionCommandB,isa 0

	.dwfde $C$DW$CIE, _DirectionCommandB
$C$DW$368	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$368, DW_AT_name("data")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$368, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1806 | bool DirectionCommandB(unsigned int *data)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DirectionCommandB            FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  4 SOE     *
;***************************************************************

_DirectionCommandB:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 9, 4
	.dwcfi	cfa_offset, -6
;* AR1   assigned to _data
$C$DW$369	.dwtag  DW_TAG_variable
	.dwattr $C$DW$369, DW_AT_name("data")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$369, DW_AT_location[DW_OP_reg6]

;* AL    assigned to _crcdata
$C$DW$370	.dwtag  DW_TAG_variable
	.dwattr $C$DW$370, DW_AT_name("crcdata")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_crcdata")
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$370, DW_AT_location[DW_OP_reg0]

;* AR4   assigned to _i
$C$DW$371	.dwtag  DW_TAG_variable
	.dwattr $C$DW$371, DW_AT_name("i")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$371, DW_AT_location[DW_OP_reg12]

;* AR2   assigned to _cnt
$C$DW$372	.dwtag  DW_TAG_variable
	.dwattr $C$DW$372, DW_AT_name("cnt")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$372, DW_AT_location[DW_OP_reg8]

;----------------------------------------------------------------------
; 1809 | unsigned int crcdata;                                                  
; 1810 | int i;                                                                 
; 1811 | int cnt;                                                               
; 1813 | //·¢ËÍÃüÁîÊý¾Ý                                                         
;----------------------------------------------------------------------
        MOVL      XAR1,XAR4             ; [CPU_] |1807| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1814,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1814 | crcdata = CRC16_calculata_q(data,14); //¼ÆËãcrc                        
;----------------------------------------------------------------------
        MOVB      AL,#14                ; [CPU_] |1814| 
$C$DW$373	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$373, DW_AT_low_pc(0x00)
	.dwattr $C$DW$373, DW_AT_name("_CRC16_calculata_q")
	.dwattr $C$DW$373, DW_AT_TI_call

        LCR       #_CRC16_calculata_q   ; [CPU_] |1814| 
        ; call occurs [#_CRC16_calculata_q] ; [] |1814| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1815,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1815 | data[14] =((crcdata>>8) & 0x00ff);                                     
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |1815| 
        MOV       AH,AL                 ; [CPU_] |1815| 
        LSR       AH,8                  ; [CPU_] |1815| 
        MOV       *+XAR1[AR0],AH        ; [CPU_] |1815| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1816,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1816 | data[15] =(crcdata & 0x00ff);                                          
;----------------------------------------------------------------------
        MOVB      XAR0,#15              ; [CPU_] |1816| 
        ANDB      AL,#255               ; [CPU_] |1816| 
        MOV       *+XAR1[AR0],AL        ; [CPU_] |1816| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1817,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1817 | for(i= 0; i<16 ; i++)                                                  
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |1817| 
        MOV       AL,AR4                ; [CPU_] |1817| 
        CMPB      AL,#16                ; [CPU_] |1817| 
        B         $C$L183,GEQ           ; [CPU_] |1817| 
        ; branchcc occurs ; [] |1817| 
        SETC      SXM                   ; [CPU_] 
$C$L182:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1819,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1819 | data[i] = (data[i] <<8);                                               
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |1819| 
        ADD       ACC,AR4               ; [CPU_] |1819| 
        MOVL      XAR5,ACC              ; [CPU_] |1819| 
        MOV       ACC,*+XAR5[0] << #8   ; [CPU_] |1819| 
        MOV       *+XAR5[0],AL          ; [CPU_] |1819| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1817,column 19,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |1817| 
        MOV       AL,AR4                ; [CPU_] |1817| 
        CMPB      AL,#16                ; [CPU_] |1817| 
        B         $C$L182,LT            ; [CPU_] |1817| 
        ; branchcc occurs ; [] |1817| 
$C$L183:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1822,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1822 | for(i=0; i<16 ; i++)                                                   
;----------------------------------------------------------------------
        MOVB      XAR4,#0               ; [CPU_] |1822| 
        MOV       AL,AR4                ; [CPU_] |1822| 
        CMPB      AL,#16                ; [CPU_] |1822| 
        B         $C$L185,GEQ           ; [CPU_] |1822| 
        ; branchcc occurs ; [] |1822| 
        SETC      SXM                   ; [CPU_] 
$C$L184:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1824,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1824 | while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú             
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1824| 
        B         $C$L184,NTC           ; [CPU_] |1824| 
        ; branchcc occurs ; [] |1824| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1825,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1825 | SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾               
;----------------------------------------------------------------------
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1825| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1826,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1826 | SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ         
;----------------------------------------------------------------------
        MOVL      ACC,XAR1              ; [CPU_] |1826| 
        ADD       ACC,AR4               ; [CPU_] |1826| 
        MOVL      XAR7,ACC              ; [CPU_] |1826| 
        MOV       AL,*XAR7              ; [CPU_] |1826| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1826| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1822,column 18,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |1822| 
        MOV       AL,AR4                ; [CPU_] |1822| 
        CMPB      AL,#16                ; [CPU_] |1822| 
        B         $C$L184,LT            ; [CPU_] |1822| 
        ; branchcc occurs ; [] |1822| 
$C$L185:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1828,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1828 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 1829 | //---------·¢ËÍ³É¹¦È·ÈÏ-------------------------------                 
;----------------------------------------------------------------------
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1828| 
        B         $C$L185,NEQ           ; [CPU_] |1828| 
        ; branchcc occurs ; [] |1828| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1830,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1830 | cnt = 0;                                                               
; 1831 | do{                                                                    
;----------------------------------------------------------------------
        MOVB      XAR2,#0               ; [CPU_] |1830| 
$C$L186:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1832,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1832 | cnt++;                                                                 
;----------------------------------------------------------------------
        ADDB      XAR2,#1               ; [CPU_] |1832| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1833,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1833 | if(IsSendSucced(1)) break;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1833| 
        B         $C$L187,TC            ; [CPU_] |1833| 
        ; branchcc occurs ; [] |1833| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1834,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1834 | US_DELAY(3);    //ÑÓ³Ù1us                                              
;----------------------------------------------------------------------
        MOVB      ACC,#88               ; [CPU_] |1834| 
$C$DW$374	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$374, DW_AT_low_pc(0x00)
	.dwattr $C$DW$374, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$374, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |1834| 
        ; call occurs [#_DSP28x_usDelay] ; [] |1834| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1835,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1835 | if(IsSendSucced(1)) break;                                             
; 1836 | if(cnt >= 3) break;                                                    
; 1837 | for(i=0; i<16 ; i++)                                                   
; 1839 |         while(!SpiaRegs.SPIFFTX.bit.TXFFINT) {}         //¿ÉÄÜËÀ»ú     
; 1840 |         SpiaRegs.SPIFFTX.bit.TXFFINTCLR = 1;            //Çå±êÖ¾       
; 1841 |         SpiaRegs.SPITXBUF = data[i];                            //·¢ËÍ 
; 1843 | while(SpiaRegs.SPIFFTX.bit.TXFFST) { }          //È¡Ê£ÓàÊý,¿ÉÄÜËÀ»ú    
; 1845 | }while(1);                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_GpioDataRegs+9   ; [CPU_U] 
        TBIT      @_GpioDataRegs+9,#12  ; [CPU_] |1835| 
        B         $C$L187,TC            ; [CPU_] |1835| 
        ; branchcc occurs ; [] |1835| 
        MOV       AL,AR2                ; [CPU_] 
        CMPB      AL,#3                 ; [CPU_] |1835| 
        B         $C$L188,LT            ; [CPU_] |1835| 
        ; branchcc occurs ; [] |1835| 
$C$L187:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1847,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1847 | if(cnt >=3) return 0;           //·¢ËÍÊ§°Ü                             
; 1848 | else            return 1;                                              
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1847| 
        MOV       AH,AR2                ; [CPU_] |1847| 
        CMPB      AH,#3                 ; [CPU_] |1847| 
        B         $C$L191,GEQ           ; [CPU_] |1847| 
        ; branchcc occurs ; [] |1847| 
        MOVB      AL,#1                 ; [CPU_] |1847| 
        B         $C$L191,UNC           ; [CPU_] |1847| 
        ; branch occurs ; [] |1847| 
$C$L188:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1837,column 12,is_stmt,isa 0
        MOVB      XAR4,#0               ; [CPU_] |1837| 
        MOV       AL,AR4                ; [CPU_] |1837| 
        CMPB      AL,#16                ; [CPU_] |1837| 
        B         $C$L190,GEQ           ; [CPU_] |1837| 
        ; branchcc occurs ; [] |1837| 
        SETC      SXM                   ; [CPU_] 
$C$L189:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1839,column 10,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        TBIT      @_SpiaRegs+10,#7      ; [CPU_] |1839| 
        B         $C$L189,NTC           ; [CPU_] |1839| 
        ; branchcc occurs ; [] |1839| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1840,column 4,is_stmt,isa 0
        OR        @_SpiaRegs+10,#0x0040 ; [CPU_] |1840| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1841,column 4,is_stmt,isa 0
        MOVL      ACC,XAR1              ; [CPU_] |1841| 
        ADD       ACC,AR4               ; [CPU_] |1841| 
        MOVL      XAR7,ACC              ; [CPU_] |1841| 
        MOV       AL,*XAR7              ; [CPU_] |1841| 
        MOV       @_SpiaRegs+8,AL       ; [CPU_] |1841| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1837,column 19,is_stmt,isa 0
        ADDB      XAR4,#1               ; [CPU_] |1837| 
        MOV       AL,AR4                ; [CPU_] |1837| 
        CMPB      AL,#16                ; [CPU_] |1837| 
        B         $C$L189,LT            ; [CPU_] |1837| 
        ; branchcc occurs ; [] |1837| 
$C$L190:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1845,column 9,is_stmt,isa 0
        MOVW      DP,#_SpiaRegs+10      ; [CPU_U] 
        AND       AL,@_SpiaRegs+10,#0x1f00 ; [CPU_] |1845| 
        B         $C$L186,EQ            ; [CPU_] |1845| 
        ; branchcc occurs ; [] |1845| 
        B         $C$L190,UNC           ; [CPU_] |1845| 
        ; branch occurs ; [] |1845| 
$C$L191:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1850,column 1,is_stmt,isa 0
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -4
	.dwcfi	restore_reg, 9
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$375	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$375, DW_AT_low_pc(0x00)
	.dwattr $C$DW$375, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$367, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$367, DW_AT_TI_end_line(0x73a)
	.dwattr $C$DW$367, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$367

	.sect	".text"
	.clink
	.global	_DirectionCommandA

$C$DW$376	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$376, DW_AT_name("DirectionCommandA")
	.dwattr $C$DW$376, DW_AT_low_pc(_DirectionCommandA)
	.dwattr $C$DW$376, DW_AT_high_pc(0x00)
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_DirectionCommandA")
	.dwattr $C$DW$376, DW_AT_external
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$376, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$376, DW_AT_TI_begin_line(0x73c)
	.dwattr $C$DW$376, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$376, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1853,column 1,is_stmt,address _DirectionCommandA,isa 0

	.dwfde $C$DW$CIE, _DirectionCommandA
$C$DW$377	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$377, DW_AT_name("data")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$377, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1852 | bool DirectionCommandA(unsigned int *data)                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DirectionCommandA            FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 12 Auto,  2 SOE     *
;***************************************************************

_DirectionCommandA:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR1   assigned to _nRet
$C$DW$378	.dwtag  DW_TAG_variable
	.dwattr $C$DW$378, DW_AT_name("nRet")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$378, DW_AT_location[DW_OP_reg6]

$C$DW$379	.dwtag  DW_TAG_variable
	.dwattr $C$DW$379, DW_AT_name("pc")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$244)
	.dwattr $C$DW$379, DW_AT_location[DW_OP_breg20 -12]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1854,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1854 | int nRet = DirectionCommandB(data);                                    
; 1855 | if(!nRet)       // Ê§°Ü                                                
;----------------------------------------------------------------------
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_name("_DirectionCommandB")
	.dwattr $C$DW$380, DW_AT_TI_call

        LCR       #_DirectionCommandB   ; [CPU_] |1854| 
        ; call occurs [#_DirectionCommandB] ; [] |1854| 
        CMPB      AL,#0                 ; [CPU_] |1854| 
        MOVZ      AR1,AL                ; [CPU_] |1854| 
        B         $C$L192,NEQ           ; [CPU_] |1854| 
        ; branchcc occurs ; [] |1854| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1857,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1857 | char pc[12]="IniFpgaErr ";                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1857| 
        SUBB      XAR4,#12              ; [CPU_U] |1857| 
        MOVZ      AR4,AR4               ; [CPU_] |1857| 
        MOVL      XAR7,#_$P$T4$5        ; [CPU_U] |1857| 
        RPT       #11
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1857| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1858,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1858 | ScibSendDataInInterrupt(pc);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1858| 
        SUBB      XAR4,#12              ; [CPU_U] |1858| 
        MOVZ      AR4,AR4               ; [CPU_] |1858| 
$C$DW$381	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$381, DW_AT_low_pc(0x00)
	.dwattr $C$DW$381, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$381, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1858| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1858| 
$C$L192:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1860,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1860 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1861,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -4
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$382	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$382, DW_AT_low_pc(0x00)
	.dwattr $C$DW$382, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$376, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$376, DW_AT_TI_end_line(0x745)
	.dwattr $C$DW$376, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$376

	.sect	".text"
	.clink
	.global	_DirectionCommand

$C$DW$383	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$383, DW_AT_name("DirectionCommand")
	.dwattr $C$DW$383, DW_AT_low_pc(_DirectionCommand)
	.dwattr $C$DW$383, DW_AT_high_pc(0x00)
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_DirectionCommand")
	.dwattr $C$DW$383, DW_AT_external
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$383, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$383, DW_AT_TI_begin_line(0x748)
	.dwattr $C$DW$383, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$383, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1865,column 1,is_stmt,address _DirectionCommand,isa 0

	.dwfde $C$DW$CIE, _DirectionCommand
$C$DW$384	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$384, DW_AT_name("data")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$384, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1864 | bool DirectionCommand(unsigned int *data)                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DirectionCommand             FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  6 SOE     *
;***************************************************************

_DirectionCommand:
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
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -16
;* AR3   assigned to _data
$C$DW$385	.dwtag  DW_TAG_variable
	.dwattr $C$DW$385, DW_AT_name("data")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$191)
	.dwattr $C$DW$385, DW_AT_location[DW_OP_reg10]

;* AR1   assigned to _nRet
$C$DW$386	.dwtag  DW_TAG_variable
	.dwattr $C$DW$386, DW_AT_name("nRet")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$386, DW_AT_location[DW_OP_reg6]

;* AR2   assigned to _cpu_sr
$C$DW$387	.dwtag  DW_TAG_variable
	.dwattr $C$DW$387, DW_AT_name("cpu_sr")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$148)
	.dwattr $C$DW$387, DW_AT_location[DW_OP_reg8]

$C$DW$388	.dwtag  DW_TAG_variable
	.dwattr $C$DW$388, DW_AT_name("pc")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_pc")
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$245)
	.dwattr $C$DW$388, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1866 | int nRet;                                                              
; 1867 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVL      XAR3,XAR4             ; [CPU_] |1865| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1869,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1869 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$389	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$389, DW_AT_low_pc(0x00)
	.dwattr $C$DW$389, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$389, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |1869| 
        ; call occurs [#_CPU_SR_Save] ; [] |1869| 
        MOVZ      AR2,AL                ; [CPU_] |1869| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1870,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1870 | nRet = DirectionCommandB(data);                                        
;----------------------------------------------------------------------
        MOVL      XAR4,XAR3             ; [CPU_] |1870| 
$C$DW$390	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$390, DW_AT_low_pc(0x00)
	.dwattr $C$DW$390, DW_AT_name("_DirectionCommandB")
	.dwattr $C$DW$390, DW_AT_TI_call

        LCR       #_DirectionCommandB   ; [CPU_] |1870| 
        ; call occurs [#_DirectionCommandB] ; [] |1870| 
        MOVZ      AR1,AL                ; [CPU_] |1870| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1871,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1871 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] |1871| 
$C$DW$391	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$391, DW_AT_low_pc(0x00)
	.dwattr $C$DW$391, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$391, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |1871| 
        ; call occurs [#_CPU_SR_Restore] ; [] |1871| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1872,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1872 | if( !nRet )  // Ê§°Ü                                                   
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
        B         $C$L193,NEQ           ; [CPU_] |1872| 
        ; branchcc occurs ; [] |1872| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1874,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1874 | char pc[8]="DWerr ";                                                   
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1874| 
        SUBB      XAR4,#8               ; [CPU_U] |1874| 
        MOVZ      AR4,AR4               ; [CPU_] |1874| 
        MOVL      XAR7,#_$P$T5$6        ; [CPU_U] |1874| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1874| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1875,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1875 | ScibSendDataInInterrupt(pc);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1875| 
        SUBB      XAR4,#8               ; [CPU_U] |1875| 
        MOVZ      AR4,AR4               ; [CPU_] |1875| 
$C$DW$392	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$392, DW_AT_low_pc(0x00)
	.dwattr $C$DW$392, DW_AT_name("_ScibSendDataInInterrupt")
	.dwattr $C$DW$392, DW_AT_TI_call

        LCR       #_ScibSendDataInInterrupt ; [CPU_] |1875| 
        ; call occurs [#_ScibSendDataInInterrupt] ; [] |1875| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1876,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1876 | WriteErrorcodeBuftoBuf(DIRECTWRITFPGAERR); // ±£´æ³ö´í Âë WriteErrCodeA
;----------------------------------------------------------------------
        MOVB      AL,#19                ; [CPU_] |1876| 
$C$DW$393	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$393, DW_AT_low_pc(0x00)
	.dwattr $C$DW$393, DW_AT_name("_WriteErrorcodeBuftoBuf")
	.dwattr $C$DW$393, DW_AT_TI_call

        LCR       #_WriteErrorcodeBuftoBuf ; [CPU_] |1876| 
        ; call occurs [#_WriteErrorcodeBuftoBuf] ; [] |1876| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1877,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1877 | FpgaWriteErrorAdd(1);   //ÏÔÊ¾ ²¢ ¼Æ´Î                                 
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1877| 
$C$DW$394	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$394, DW_AT_low_pc(0x00)
	.dwattr $C$DW$394, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$394, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1877| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1877| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1878,column 2,is_stmt,isa 0
        B         $C$L194,UNC           ; [CPU_] |1878| 
        ; branch occurs ; [] |1878| 
$C$L193:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1879,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1879 | else  FpgaWriteErrorAdd(0);     //ÏÔÊ¾ ²¢ ¼Æ´Î                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1879| 
$C$DW$395	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$395, DW_AT_low_pc(0x00)
	.dwattr $C$DW$395, DW_AT_name("_FpgaWriteErrorAdd")
	.dwattr $C$DW$395, DW_AT_TI_call

        LCR       #_FpgaWriteErrorAdd   ; [CPU_] |1879| 
        ; call occurs [#_FpgaWriteErrorAdd] ; [] |1879| 
$C$L194:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1881,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1881 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1882,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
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
$C$DW$396	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$396, DW_AT_low_pc(0x00)
	.dwattr $C$DW$396, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$383, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$383, DW_AT_TI_end_line(0x75a)
	.dwattr $C$DW$383, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$383

	.sect	".text"
	.clink
	.global	_Readencoder_Direct_W

$C$DW$397	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$397, DW_AT_name("Readencoder_Direct_W")
	.dwattr $C$DW$397, DW_AT_low_pc(_Readencoder_Direct_W)
	.dwattr $C$DW$397, DW_AT_high_pc(0x00)
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_Readencoder_Direct_W")
	.dwattr $C$DW$397, DW_AT_external
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$397, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$397, DW_AT_TI_begin_line(0x760)
	.dwattr $C$DW$397, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$397, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1889,column 1,is_stmt,address _Readencoder_Direct_W,isa 0

	.dwfde $C$DW$CIE, _Readencoder_Direct_W
;----------------------------------------------------------------------
; 1888 | bool Readencoder_Direct_W(void) //·µ»Ø³É¹¦1,Ê§°Ü0                      
; 1890 | int nRet;                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Readencoder_Direct_W         FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_Readencoder_Direct_W:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _nRet
$C$DW$398	.dwtag  DW_TAG_variable
	.dwattr $C$DW$398, DW_AT_name("nRet")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$398, DW_AT_location[DW_OP_reg6]

	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1892,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1892 | nRet = Readencoder_Direct(); //³É¹¦1£¬£¬0---Ê§°Ü                       
; 1893 | if(nRet == 0)                                                          
;----------------------------------------------------------------------
$C$DW$399	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$399, DW_AT_low_pc(0x00)
	.dwattr $C$DW$399, DW_AT_name("_Readencoder_Direct")
	.dwattr $C$DW$399, DW_AT_TI_call

        LCR       #_Readencoder_Direct  ; [CPU_] |1892| 
        ; call occurs [#_Readencoder_Direct] ; [] |1892| 
        CMPB      AL,#0                 ; [CPU_] |1892| 
        MOVZ      AR1,AL                ; [CPU_] |1892| 
        B         $C$L195,NEQ           ; [CPU_] |1892| 
        ; branchcc occurs ; [] |1892| 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1895,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1895 | ErrorChkSave(READCMDERR); //Ö±½Ó¶ÁÊý³ö´í(crc²»¶Ô»ò¶ÁÃüÁîÐ´²»½ø)        
;----------------------------------------------------------------------
        MOVB      AL,#36                ; [CPU_] |1895| 
$C$DW$400	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$400, DW_AT_low_pc(0x00)
	.dwattr $C$DW$400, DW_AT_name("_ErrorChkSave")
	.dwattr $C$DW$400, DW_AT_TI_call

        LCR       #_ErrorChkSave        ; [CPU_] |1895| 
        ; call occurs [#_ErrorChkSave] ; [] |1895| 
$C$L195:    
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1897,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1897 | return nRet;                                                           
;----------------------------------------------------------------------
        MOV       AL,AR1                ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/Motion_cmd_fpga.c",line 1898,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$401	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$401, DW_AT_low_pc(0x00)
	.dwattr $C$DW$401, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$397, DW_AT_TI_end_file("F:/iECHO_LASER_cut/Motion_cmd_fpga.c")
	.dwattr $C$DW$397, DW_AT_TI_end_line(0x76a)
	.dwattr $C$DW$397, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$397

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" NormVel ",0
	.align	2
$C$FSL2:	.string	" DecVel2 ",0
	.align	2
$C$FSL3:	.string	" DecVel4 ",0
	.align	2
$C$FSL4:	.string	"Wer5 ",0
	.align	2
$C$FSL5:	.string	"Wer4 ",0
	.align	2
$C$FSL6:	.string	"Wer3 ",0
	.align	2
$C$FSL7:	.string	"Wer2 ",0
	.align	2
$C$FSL8:	.string	"Wer1 ",0
	.align	2
$C$FSL9:	.string	" NOINT 10S ",0
	.align	2
$C$FSL10:	.string	" NOINT 1.0S ",0
	.align	2
$C$FSL11:	.string	" NOINT 0.5S ",0
	.align	2
$C$FSL12:	.string	10," Gen_Over ",0
	.align	2
$C$FSL13:	.string	10," FPGA_R_FATAL_ERR ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_ClearAllMotorAlarm
	.global	_SciaTimeoverChk
	.global	__10msInterruptEvent
	.global	_OSIntExit
	.global	_OSIntEnter
	.global	_ScibSendDataInInterrupt
	.global	_printf
	.global	_BSP_IntEn
	.global	_DSP28x_usDelay
	.global	_CPU_SR_Restore
	.global	_ClearCmd
	.global	_DELAY_US
	.global	_RestorepHead
	.global	_WriteErrorcodeBuftoBuf
	.global	_ShowMessageInterrupt
	.global	_AlarmScan
	.global	_ErrorChkSave
	.global	_LaserVel
	.global	_Fpga_YCoor
	.global	_Fpga_XCoor
	.global	_CoorSendCnt
	.global	_bPenDown_100ms
	.global	_LaserPwr
	.global	_bLaserOn
	.global	_SetSem_Flg
	.global	_SetWangZhenFlag
	.global	_ReadOut
	.global	_CPU_SR_Save
	.global	_ReadFlush_scic
	.global	_GetQueueLength
	.global	_canRxHandler
	.global	_bSignWait
	.global	_GalvoBoth
	.global	_CutTimerCnt
	.global	_GalvoW
	.global	_GalvoX
	.global	_GetpHead
	.global	_MotionDistance
	.global	_SpiaRegs
	.global	_PieCtrlRegs
	.global	_GpioDataRegs
	.global	_MotionVarBlock
	.global	_LogicDataXY
	.global	_LogicData
	.global	I$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$19	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$19, DW_AT_name("ConfigAndIOdata_var")
	.dwattr $C$DW$T$19, DW_AT_byte_size(0x09)
$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$402, DW_AT_name("MotorInput")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_MotorInput")
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$403, DW_AT_name("EmgFinishflags")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_EmgFinishflags")
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$404, DW_AT_name("EncoderConfigX2U")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_EncoderConfigX2U")
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$405, DW_AT_name("Motor12Ctr")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_Motor12Ctr")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$406, DW_AT_name("Motor34Ctr")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_Motor34Ctr")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$407, DW_AT_name("Motor56Ctr")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_Motor56Ctr")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$408, DW_AT_name("FpgaIOStatus")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_FpgaIOStatus")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$19


$C$DW$T$21	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$21, DW_AT_name("CutPressure_var")
	.dwattr $C$DW$T$21, DW_AT_byte_size(0x04)
$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$409, DW_AT_name("cmd")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$410, DW_AT_name("pen3pressure")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_pen3pressure")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$411, DW_AT_name("pen2pressure")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_pen2pressure")
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$412, DW_AT_name("pen1pressure")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_pen1pressure")
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$21


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("DSPIOstatus_var")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x14)
$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$413, DW_AT_name("X005")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_X005")
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$414, DW_AT_name("X006")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_X006")
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$415, DW_AT_name("X007")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_X007")
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$416, DW_AT_name("X008")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_X008")
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$417, DW_AT_name("X009")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_X009")
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$418, DW_AT_name("X010")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_X010")
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$419, DW_AT_name("X011")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_X011")
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$420, DW_AT_name("X012")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_X012")
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$421, DW_AT_name("X013")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_X013")
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$422, DW_AT_name("X014")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_X014")
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$423, DW_AT_name("X015")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_X015")
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$424, DW_AT_name("X016")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_X016")
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$425, DW_AT_name("X017")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_X017")
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$426, DW_AT_name("X018")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_X018")
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$427, DW_AT_name("X019")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_X019")
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$428, DW_AT_name("X020")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_X020")
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$429, DW_AT_name("X021")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_X021")
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$430, DW_AT_name("X022")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_X022")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$431, DW_AT_name("X023")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_X023")
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$432, DW_AT_name("X024")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_X024")
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$433	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$22)

$C$DW$T$116	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$116, DW_AT_type(*$C$DW$433)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("EmgFlagFinish_BITS")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$434, DW_AT_name("Unused_la1")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_Unused_la1")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$434, DW_AT_bit_size(0x01)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$435, DW_AT_name("Unused_lb1")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_Unused_lb1")
	.dwattr $C$DW$435, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$435, DW_AT_bit_size(0x01)
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$436, DW_AT_name("LaserRangeOver")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_LaserRangeOver")
	.dwattr $C$DW$436, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$436, DW_AT_bit_size(0x01)
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$437, DW_AT_name("ols10")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_ols10")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$437, DW_AT_bit_size(0x01)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$438, DW_AT_name("ols9")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_ols9")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$438, DW_AT_bit_size(0x01)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$439, DW_AT_name("ols8")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_ols8")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$439, DW_AT_bit_size(0x01)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$440, DW_AT_name("ols7")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_ols7")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$440, DW_AT_bit_size(0x01)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$441, DW_AT_name("Emg")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$441, DW_AT_bit_size(0x01)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$442, DW_AT_name("reserved")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_reserved")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$442, DW_AT_bit_size(0x08)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$24, DW_AT_name("EmgFlagFinish_var")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$443, DW_AT_name("all")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$444, DW_AT_name("bit")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("EnCodeData_var")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x0c)
$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$445, DW_AT_name("Encode1Value")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_Encode1Value")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$446, DW_AT_name("Encode2Value")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_Encode2Value")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$447, DW_AT_name("Encode3Value")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_Encode3Value")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$448, DW_AT_name("Encode4Value")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_Encode4Value")
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$449, DW_AT_name("Encode5Value")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_Encode5Value")
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$450, DW_AT_name("Encode6Value")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_Encode6Value")
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$27, DW_AT_name("EnCodeRoll_var")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x06)
$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$451, DW_AT_name("Encode6Roll")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_Encode6Roll")
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$452, DW_AT_name("Encode5Roll")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_Encode5Roll")
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$453, DW_AT_name("Encode4Roll")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_Encode4Roll")
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$454, DW_AT_name("Encode3Roll")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_Encode3Roll")
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$455, DW_AT_name("Encode2Roll")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_Encode2Roll")
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$456, DW_AT_name("Encode1Roll")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_Encode1Roll")
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("EncoderConfigX2U_BITS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$457, DW_AT_name("X2Udir")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_X2Udir")
	.dwattr $C$DW$457, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$457, DW_AT_bit_size(0x01)
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$458, DW_AT_name("X2Upulse")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_X2Upulse")
	.dwattr $C$DW$458, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$458, DW_AT_bit_size(0x01)
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$459, DW_AT_name("Upcount6")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_Upcount6")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$459, DW_AT_bit_size(0x01)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$460, DW_AT_name("Upcount5")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_Upcount5")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$461, DW_AT_name("Upcount4")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_Upcount4")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$462, DW_AT_name("Upcount3")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_Upcount3")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$462, DW_AT_bit_size(0x01)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$463, DW_AT_name("Upcount2")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_Upcount2")
	.dwattr $C$DW$463, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$463, DW_AT_bit_size(0x01)
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$464, DW_AT_name("Upcount1")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_Upcount1")
	.dwattr $C$DW$464, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$464, DW_AT_bit_size(0x01)
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$465, DW_AT_name("Reserved")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$465, DW_AT_bit_size(0x08)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$29, DW_AT_name("EncoderConfigX2U_var")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$466, DW_AT_name("all")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$467, DW_AT_name("bit")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("FPGADATA_var")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x24)
$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$468, DW_AT_name("Value")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_Value")
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$469, DW_AT_name("Roll")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_Roll")
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$470, DW_AT_name("FpgaError")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_FpgaError")
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$471, DW_AT_name("Version")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_Version")
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$472, DW_AT_name("ConfigandIO")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_ConfigandIO")
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$473, DW_AT_name("bValid")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_bValid")
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$474, DW_AT_name("ErrX")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_ErrX")
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$475, DW_AT_name("ErrY")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_ErrY")
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$476, DW_AT_name("ErrZ")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_ErrZ")
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$477, DW_AT_name("ErrU")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_ErrU")
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x21]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$478, DW_AT_name("ErrV")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_ErrV")
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$479, DW_AT_name("ErrW")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_ErrW")
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x23]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30

$C$DW$480	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$30)

$C$DW$T$122	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$122, DW_AT_type(*$C$DW$480)


$C$DW$T$31	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$31, DW_AT_name("FPGAData_var")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x16)
$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$481, DW_AT_name("Motioncmd1")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_Motioncmd1")
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$482, DW_AT_name("Motioncmd2")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_Motioncmd2")
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$483, DW_AT_name("crc")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_crc")
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31

$C$DW$T$123	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$123, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$T$123, DW_AT_address_class(0x20)


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_name("FPGAIOCtrl_BIT")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$484, DW_AT_name("pen1")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_pen1")
	.dwattr $C$DW$484, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$484, DW_AT_bit_size(0x01)
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$485, DW_AT_name("pen2")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_pen2")
	.dwattr $C$DW$485, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$485, DW_AT_bit_size(0x01)
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$486, DW_AT_name("pen3")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_pen3")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$486, DW_AT_bit_size(0x01)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$487, DW_AT_name("pen4")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_pen4")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$487, DW_AT_bit_size(0x01)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$488, DW_AT_name("rsvd1")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$488, DW_AT_bit_size(0x04)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$489, DW_AT_name("rsvd2")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$489, DW_AT_bit_size(0x08)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$33, DW_AT_name("FPGAIOCtrl_var")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$490, DW_AT_name("all")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$491, DW_AT_name("bit")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$34	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$34, DW_AT_name("FPGAIOsCtrl_var")
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x05)
$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$492, DW_AT_name("cmd")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$493, DW_AT_name("motr12ctrl")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_motr12ctrl")
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$494, DW_AT_name("motr34ctrl")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_motr34ctrl")
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$495, DW_AT_name("motr56ctrl")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_motr56ctrl")
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$496, DW_AT_name("pen1234ctrl")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_pen1234ctrl")
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$34


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("FpgaConfig1_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$497, DW_AT_name("pen1outmode")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_pen1outmode")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$497, DW_AT_bit_size(0x01)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$498, DW_AT_name("pen2outmode")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_pen2outmode")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$499, DW_AT_name("pen3outmode")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_pen3outmode")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$500, DW_AT_name("pen4outmode")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_pen4outmode")
	.dwattr $C$DW$500, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$500, DW_AT_bit_size(0x01)
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$501, DW_AT_name("rsvd")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$501, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$501, DW_AT_bit_size(0x04)
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$502, DW_AT_name("Enconder1Upcount")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_Enconder1Upcount")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$503, DW_AT_name("Enconder2Upcount")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_Enconder2Upcount")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$504, DW_AT_name("Enconder3Upcount")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_Enconder3Upcount")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$505, DW_AT_name("Enconder4Upcount")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_Enconder4Upcount")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$506, DW_AT_name("Enconder5Upcount")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_Enconder5Upcount")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$507, DW_AT_name("Enconder6Upcount")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_Enconder6Upcount")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$508, DW_AT_name("xtupulse")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_xtupulse")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$508, DW_AT_bit_size(0x01)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$509, DW_AT_name("xtudir")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_xtudir")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("FpgaConfig1_var")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$510, DW_AT_name("all")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$511, DW_AT_name("bit")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("FpgaConfig2_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$512, DW_AT_name("rsvd1")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$512, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$512, DW_AT_bit_size(0x08)
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$513, DW_AT_name("rsvd2")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$513, DW_AT_bit_size(0x02)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$514, DW_AT_name("Motor6Mode")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_Motor6Mode")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$515, DW_AT_name("Motor5Mode")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_Motor5Mode")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$516, DW_AT_name("Motor4Mode")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_Motor4Mode")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$517, DW_AT_name("Motor3Mode")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_Motor3Mode")
	.dwattr $C$DW$517, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$517, DW_AT_bit_size(0x01)
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$518, DW_AT_name("Motor2Mode")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_Motor2Mode")
	.dwattr $C$DW$518, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$518, DW_AT_bit_size(0x01)
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$519, DW_AT_name("Motor1Mode")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_Motor1Mode")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$519, DW_AT_bit_size(0x01)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("FpgaConfig2_var")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$520, DW_AT_name("all")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$521, DW_AT_name("bit")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("FpgaError_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$522, DW_AT_name("sacc_sel")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_sacc_sel")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$523, DW_AT_name("WaitStart")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_WaitStart")
	.dwattr $C$DW$523, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$523, DW_AT_bit_size(0x01)
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$524, DW_AT_name("Linear_overflow")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_Linear_overflow")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$524, DW_AT_bit_size(0x01)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$525, DW_AT_name("Sacc_overflow")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_Sacc_overflow")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$526, DW_AT_name("Sacc_ero")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_Sacc_ero")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$526, DW_AT_bit_size(0x01)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$527, DW_AT_name("Pulse_ero")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_Pulse_ero")
	.dwattr $C$DW$527, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$527, DW_AT_bit_size(0x01)
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$528, DW_AT_name("Dir_ero")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_Dir_ero")
	.dwattr $C$DW$528, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$528, DW_AT_bit_size(0x01)
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$529, DW_AT_name("Emg")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_Emg")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$530, DW_AT_name("Reserved")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$530, DW_AT_bit_size(0x08)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("FpgaError_var")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$531, DW_AT_name("all")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$532, DW_AT_name("bit")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("FpgaIOstatus_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$533, DW_AT_name("Aki_bit0")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_Aki_bit0")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$534, DW_AT_name("Aki_bit1")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_Aki_bit1")
	.dwattr $C$DW$534, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$534, DW_AT_bit_size(0x01)
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$535, DW_AT_name("Cutter2Nopwm")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_Cutter2Nopwm")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$535, DW_AT_bit_size(0x01)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$536, DW_AT_name("Cutter1Nopwm")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_Cutter1Nopwm")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$537, DW_AT_name("Cutter4OutPut")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_Cutter4OutPut")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$538, DW_AT_name("Cutter3OutPut")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_Cutter3OutPut")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$539, DW_AT_name("Cutter2OutPut")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_Cutter2OutPut")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$540, DW_AT_name("Cutter1OutPut")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_Cutter1OutPut")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$541, DW_AT_name("Reserved")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$541, DW_AT_bit_size(0x08)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("FpgaIOstatus_var")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$542, DW_AT_name("all")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$543, DW_AT_name("bit")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$44	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$44, DW_AT_name("GPADAT_BITS")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x02)
$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$544, DW_AT_name("GPIO0")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_GPIO0")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$545, DW_AT_name("GPIO1")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_GPIO1")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$545, DW_AT_bit_size(0x01)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$546, DW_AT_name("GPIO2")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_GPIO2")
	.dwattr $C$DW$546, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$546, DW_AT_bit_size(0x01)
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$547, DW_AT_name("GPIO3")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_GPIO3")
	.dwattr $C$DW$547, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$547, DW_AT_bit_size(0x01)
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$548, DW_AT_name("GPIO4")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_GPIO4")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$549, DW_AT_name("GPIO5")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_GPIO5")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$549, DW_AT_bit_size(0x01)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$550, DW_AT_name("GPIO6")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_GPIO6")
	.dwattr $C$DW$550, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$550, DW_AT_bit_size(0x01)
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$551, DW_AT_name("GPIO7")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_GPIO7")
	.dwattr $C$DW$551, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$551, DW_AT_bit_size(0x01)
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$552, DW_AT_name("GPIO8")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_GPIO8")
	.dwattr $C$DW$552, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$552, DW_AT_bit_size(0x01)
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$553, DW_AT_name("GPIO9")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_GPIO9")
	.dwattr $C$DW$553, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$553, DW_AT_bit_size(0x01)
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$554, DW_AT_name("GPIO10")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_GPIO10")
	.dwattr $C$DW$554, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$554, DW_AT_bit_size(0x01)
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$555, DW_AT_name("GPIO11")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_GPIO11")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$555, DW_AT_bit_size(0x01)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$556, DW_AT_name("GPIO12")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_GPIO12")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$556, DW_AT_bit_size(0x01)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$557, DW_AT_name("GPIO13")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_GPIO13")
	.dwattr $C$DW$557, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$557, DW_AT_bit_size(0x01)
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$558, DW_AT_name("GPIO14")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_GPIO14")
	.dwattr $C$DW$558, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$558, DW_AT_bit_size(0x01)
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$559, DW_AT_name("GPIO15")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_GPIO15")
	.dwattr $C$DW$559, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$559, DW_AT_bit_size(0x01)
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$560, DW_AT_name("GPIO16")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_GPIO16")
	.dwattr $C$DW$560, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$560, DW_AT_bit_size(0x01)
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$561, DW_AT_name("GPIO17")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_GPIO17")
	.dwattr $C$DW$561, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$561, DW_AT_bit_size(0x01)
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$562, DW_AT_name("GPIO18")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_GPIO18")
	.dwattr $C$DW$562, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$562, DW_AT_bit_size(0x01)
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$563, DW_AT_name("GPIO19")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_GPIO19")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$563, DW_AT_bit_size(0x01)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$564, DW_AT_name("GPIO20")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_GPIO20")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$565, DW_AT_name("GPIO21")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_GPIO21")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$566, DW_AT_name("GPIO22")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_GPIO22")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$567, DW_AT_name("GPIO23")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_GPIO23")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$567, DW_AT_bit_size(0x01)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$568, DW_AT_name("GPIO24")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_GPIO24")
	.dwattr $C$DW$568, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$568, DW_AT_bit_size(0x01)
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$569, DW_AT_name("GPIO25")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_GPIO25")
	.dwattr $C$DW$569, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$569, DW_AT_bit_size(0x01)
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$570, DW_AT_name("GPIO26")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_GPIO26")
	.dwattr $C$DW$570, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$570, DW_AT_bit_size(0x01)
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$571, DW_AT_name("GPIO27")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_GPIO27")
	.dwattr $C$DW$571, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$571, DW_AT_bit_size(0x01)
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$572, DW_AT_name("GPIO28")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_GPIO28")
	.dwattr $C$DW$572, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$572, DW_AT_bit_size(0x01)
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$573, DW_AT_name("GPIO29")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_GPIO29")
	.dwattr $C$DW$573, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$573, DW_AT_bit_size(0x01)
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$574, DW_AT_name("GPIO30")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_GPIO30")
	.dwattr $C$DW$574, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$574, DW_AT_bit_size(0x01)
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$575, DW_AT_name("GPIO31")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_GPIO31")
	.dwattr $C$DW$575, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$575, DW_AT_bit_size(0x01)
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("GPADAT_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x02)
$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$576, DW_AT_name("all")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$577, DW_AT_name("bit")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("GPBDAT_BITS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x02)
$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$578, DW_AT_name("GPIO32")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_GPIO32")
	.dwattr $C$DW$578, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$578, DW_AT_bit_size(0x01)
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$579, DW_AT_name("GPIO33")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_GPIO33")
	.dwattr $C$DW$579, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$579, DW_AT_bit_size(0x01)
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$580, DW_AT_name("GPIO34")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_GPIO34")
	.dwattr $C$DW$580, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$580, DW_AT_bit_size(0x01)
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$581, DW_AT_name("GPIO35")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_GPIO35")
	.dwattr $C$DW$581, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$581, DW_AT_bit_size(0x01)
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$582, DW_AT_name("GPIO36")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_GPIO36")
	.dwattr $C$DW$582, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$582, DW_AT_bit_size(0x01)
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$583, DW_AT_name("GPIO37")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_GPIO37")
	.dwattr $C$DW$583, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$583, DW_AT_bit_size(0x01)
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$584, DW_AT_name("GPIO38")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_GPIO38")
	.dwattr $C$DW$584, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$584, DW_AT_bit_size(0x01)
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$585, DW_AT_name("GPIO39")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_GPIO39")
	.dwattr $C$DW$585, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$585, DW_AT_bit_size(0x01)
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$586, DW_AT_name("GPIO40")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_GPIO40")
	.dwattr $C$DW$586, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$586, DW_AT_bit_size(0x01)
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$587, DW_AT_name("GPIO41")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_GPIO41")
	.dwattr $C$DW$587, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$587, DW_AT_bit_size(0x01)
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$588, DW_AT_name("GPIO42")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_GPIO42")
	.dwattr $C$DW$588, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$588, DW_AT_bit_size(0x01)
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$589, DW_AT_name("GPIO43")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_GPIO43")
	.dwattr $C$DW$589, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$589, DW_AT_bit_size(0x01)
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$590, DW_AT_name("GPIO44")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_GPIO44")
	.dwattr $C$DW$590, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$590, DW_AT_bit_size(0x01)
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$591, DW_AT_name("GPIO45")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_GPIO45")
	.dwattr $C$DW$591, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$591, DW_AT_bit_size(0x01)
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$592, DW_AT_name("GPIO46")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_GPIO46")
	.dwattr $C$DW$592, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$592, DW_AT_bit_size(0x01)
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$593, DW_AT_name("GPIO47")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_GPIO47")
	.dwattr $C$DW$593, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$593, DW_AT_bit_size(0x01)
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$594, DW_AT_name("GPIO48")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_GPIO48")
	.dwattr $C$DW$594, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$594, DW_AT_bit_size(0x01)
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$595, DW_AT_name("GPIO49")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_GPIO49")
	.dwattr $C$DW$595, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$595, DW_AT_bit_size(0x01)
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$596	.dwtag  DW_TAG_member
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$596, DW_AT_name("GPIO50")
	.dwattr $C$DW$596, DW_AT_TI_symbol_name("_GPIO50")
	.dwattr $C$DW$596, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$596, DW_AT_bit_size(0x01)
	.dwattr $C$DW$596, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$596, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$597, DW_AT_name("GPIO51")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_GPIO51")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$597, DW_AT_bit_size(0x01)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$598, DW_AT_name("GPIO52")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_GPIO52")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$598, DW_AT_bit_size(0x01)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$599, DW_AT_name("GPIO53")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_GPIO53")
	.dwattr $C$DW$599, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$599, DW_AT_bit_size(0x01)
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$600, DW_AT_name("GPIO54")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_GPIO54")
	.dwattr $C$DW$600, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$600, DW_AT_bit_size(0x01)
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$601, DW_AT_name("GPIO55")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_GPIO55")
	.dwattr $C$DW$601, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$601, DW_AT_bit_size(0x01)
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$602, DW_AT_name("GPIO56")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_GPIO56")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$603, DW_AT_name("GPIO57")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_GPIO57")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$604, DW_AT_name("GPIO58")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_GPIO58")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$605, DW_AT_name("GPIO59")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_GPIO59")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$606, DW_AT_name("GPIO60")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_GPIO60")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$607, DW_AT_name("GPIO61")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_GPIO61")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$607, DW_AT_bit_size(0x01)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$608, DW_AT_name("GPIO62")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_GPIO62")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$608, DW_AT_bit_size(0x01)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$609, DW_AT_name("GPIO63")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_GPIO63")
	.dwattr $C$DW$609, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$609, DW_AT_bit_size(0x01)
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47


$C$DW$T$48	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$48, DW_AT_name("GPBDAT_REG")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x02)
$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$610, DW_AT_name("all")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$611, DW_AT_name("bit")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("GPCDAT_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x02)
$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$612, DW_AT_name("GPIO64")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_GPIO64")
	.dwattr $C$DW$612, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$612, DW_AT_bit_size(0x01)
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$613, DW_AT_name("GPIO65")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_GPIO65")
	.dwattr $C$DW$613, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$613, DW_AT_bit_size(0x01)
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$614, DW_AT_name("GPIO66")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_GPIO66")
	.dwattr $C$DW$614, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$614, DW_AT_bit_size(0x01)
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$615, DW_AT_name("GPIO67")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_GPIO67")
	.dwattr $C$DW$615, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$615, DW_AT_bit_size(0x01)
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$616, DW_AT_name("GPIO68")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_GPIO68")
	.dwattr $C$DW$616, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$616, DW_AT_bit_size(0x01)
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$617, DW_AT_name("GPIO69")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_GPIO69")
	.dwattr $C$DW$617, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$617, DW_AT_bit_size(0x01)
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$618, DW_AT_name("GPIO70")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_GPIO70")
	.dwattr $C$DW$618, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$618, DW_AT_bit_size(0x01)
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$619, DW_AT_name("GPIO71")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_GPIO71")
	.dwattr $C$DW$619, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$619, DW_AT_bit_size(0x01)
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$620, DW_AT_name("GPIO72")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_GPIO72")
	.dwattr $C$DW$620, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$620, DW_AT_bit_size(0x01)
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$621, DW_AT_name("GPIO73")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_GPIO73")
	.dwattr $C$DW$621, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$621, DW_AT_bit_size(0x01)
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$622, DW_AT_name("GPIO74")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_GPIO74")
	.dwattr $C$DW$622, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$622, DW_AT_bit_size(0x01)
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$623, DW_AT_name("GPIO75")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_GPIO75")
	.dwattr $C$DW$623, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$623, DW_AT_bit_size(0x01)
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$624, DW_AT_name("GPIO76")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_GPIO76")
	.dwattr $C$DW$624, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$624, DW_AT_bit_size(0x01)
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$625, DW_AT_name("GPIO77")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_GPIO77")
	.dwattr $C$DW$625, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$625, DW_AT_bit_size(0x01)
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$626, DW_AT_name("GPIO78")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_GPIO78")
	.dwattr $C$DW$626, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$626, DW_AT_bit_size(0x01)
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$627, DW_AT_name("GPIO79")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_GPIO79")
	.dwattr $C$DW$627, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$627, DW_AT_bit_size(0x01)
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$628, DW_AT_name("GPIO80")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_GPIO80")
	.dwattr $C$DW$628, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$628, DW_AT_bit_size(0x01)
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$629, DW_AT_name("GPIO81")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_GPIO81")
	.dwattr $C$DW$629, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$629, DW_AT_bit_size(0x01)
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$630, DW_AT_name("GPIO82")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_GPIO82")
	.dwattr $C$DW$630, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$630, DW_AT_bit_size(0x01)
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$631, DW_AT_name("GPIO83")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_GPIO83")
	.dwattr $C$DW$631, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$631, DW_AT_bit_size(0x01)
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$632	.dwtag  DW_TAG_member
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$632, DW_AT_name("GPIO84")
	.dwattr $C$DW$632, DW_AT_TI_symbol_name("_GPIO84")
	.dwattr $C$DW$632, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$632, DW_AT_bit_size(0x01)
	.dwattr $C$DW$632, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$632, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$633, DW_AT_name("GPIO85")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_GPIO85")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$633, DW_AT_bit_size(0x01)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$634, DW_AT_name("GPIO86")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_GPIO86")
	.dwattr $C$DW$634, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$634, DW_AT_bit_size(0x01)
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$635, DW_AT_name("GPIO87")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_GPIO87")
	.dwattr $C$DW$635, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$635, DW_AT_bit_size(0x01)
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$636, DW_AT_name("rsvd1")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$636, DW_AT_bit_size(0x08)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("GPCDAT_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x02)
$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$637, DW_AT_name("all")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$638, DW_AT_name("bit")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$52	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$52, DW_AT_name("GPIO_DATA_REGS")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x20)
$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$639, DW_AT_name("GPADAT")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_GPADAT")
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$640, DW_AT_name("GPASET")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_GPASET")
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$641, DW_AT_name("GPACLEAR")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_GPACLEAR")
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$642, DW_AT_name("GPATOGGLE")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_GPATOGGLE")
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$643, DW_AT_name("GPBDAT")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_GPBDAT")
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$644, DW_AT_name("GPBSET")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_GPBSET")
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$645, DW_AT_name("GPBCLEAR")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_GPBCLEAR")
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$646, DW_AT_name("GPBTOGGLE")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_GPBTOGGLE")
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$647, DW_AT_name("GPCDAT")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_GPCDAT")
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$648, DW_AT_name("GPCSET")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_GPCSET")
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$649, DW_AT_name("GPCCLEAR")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_GPCCLEAR")
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$650, DW_AT_name("GPCTOGGLE")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_GPCTOGGLE")
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$651, DW_AT_name("rsvd1")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52

$C$DW$652	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$52)

$C$DW$T$131	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$131, DW_AT_type(*$C$DW$652)


$C$DW$T$53	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$53, DW_AT_name("Highword_com")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x01)
$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$653, DW_AT_name("all")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$654, DW_AT_name("MotionStart")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_MotionStart")
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$54, DW_AT_name("Motionstartcmd_BIT")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x01)
$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$655, DW_AT_name("XYZstart")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_XYZstart")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$656, DW_AT_name("rev1")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_rev1")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$657, DW_AT_name("UVWstart")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_UVWstart")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$657, DW_AT_bit_size(0x01)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$658, DW_AT_name("JKLMstart")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_JKLMstart")
	.dwattr $C$DW$658, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$658, DW_AT_bit_size(0x01)
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$659, DW_AT_name("ReStartSacc")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_ReStartSacc")
	.dwattr $C$DW$659, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$659, DW_AT_bit_size(0x01)
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$660, DW_AT_name("SelSacc")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_SelSacc")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$660, DW_AT_bit_size(0x01)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$661, DW_AT_name("plstrig_en")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$661, DW_AT_bit_size(0x01)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$662, DW_AT_name("acctrig_en")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_acctrig_en")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$662, DW_AT_bit_size(0x01)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$663, DW_AT_name("rsvd")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$663, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$663, DW_AT_bit_size(0x08)
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$55	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$55, DW_AT_name("Motionstartcmd_var")
	.dwattr $C$DW$T$55, DW_AT_byte_size(0x01)
$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$664, DW_AT_name("all")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$665, DW_AT_name("bit")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$55


$C$DW$T$64	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$64, DW_AT_name("Motionvar_block")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x6a)
$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$666, DW_AT_name("cmd")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$667, DW_AT_name("maxvel")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_maxvel")
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$668, DW_AT_name("revervel")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_revervel")
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$669, DW_AT_name("arcx0")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_arcx0")
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$670, DW_AT_name("arcy0")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_arcy0")
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$671, DW_AT_name("arcxe")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_arcxe")
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$672, DW_AT_name("arcye")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_arcye")
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$673, DW_AT_name("dtx")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_dtx")
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$674, DW_AT_name("dty")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_dty")
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$675, DW_AT_name("dtz")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_dtz")
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$676, DW_AT_name("arcs")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$677, DW_AT_name("dtU")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_dtU")
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$678, DW_AT_name("dtV")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_dtV")
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$679, DW_AT_name("dtW")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_dtW")
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$680, DW_AT_name("saccfirstPx")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_saccfirstPx")
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$681, DW_AT_name("saccfirstPy")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_saccfirstPy")
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$682, DW_AT_name("sacc_f")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_sacc_f")
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$683, DW_AT_name("maxacc")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_maxacc")
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$684, DW_AT_name("acc")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$685, DW_AT_name("vv0")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_vv0")
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$686, DW_AT_name("arc_r")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_arc_r")
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$687, DW_AT_name("plstrig_en")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_plstrig_en")
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$688, DW_AT_name("dtXYZLen")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_dtXYZLen")
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x2c]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$689, DW_AT_name("bbixy")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_bbixy")
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x2e]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$690, DW_AT_name("bbixy_b")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_bbixy_b")
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x30]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$691, DW_AT_name("PathCutVel")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_PathCutVel")
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x32]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$692, DW_AT_name("LASER_PWR")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_LASER_PWR")
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x34]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$693, DW_AT_name("CutterPressures")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_CutterPressures")
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$694, DW_AT_name("Pen4AndFPGAConfig")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_Pen4AndFPGAConfig")
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x3a]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$695, DW_AT_name("FPGAIOsCtrl")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_FPGAIOsCtrl")
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x3e]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$696, DW_AT_name("InterpolateCtr")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_InterpolateCtr")
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x43]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$697, DW_AT_name("AbsX")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_AbsX")
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x44]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$698, DW_AT_name("AbsY")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_AbsY")
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x46]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$699	.dwtag  DW_TAG_member
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$699, DW_AT_name("AbsZ")
	.dwattr $C$DW$699, DW_AT_TI_symbol_name("_AbsZ")
	.dwattr $C$DW$699, DW_AT_data_member_location[DW_OP_plus_uconst 0x48]
	.dwattr $C$DW$699, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$700	.dwtag  DW_TAG_member
	.dwattr $C$DW$700, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$700, DW_AT_name("AbsU")
	.dwattr $C$DW$700, DW_AT_TI_symbol_name("_AbsU")
	.dwattr $C$DW$700, DW_AT_data_member_location[DW_OP_plus_uconst 0x4a]
	.dwattr $C$DW$700, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$701	.dwtag  DW_TAG_member
	.dwattr $C$DW$701, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$701, DW_AT_name("AbsV")
	.dwattr $C$DW$701, DW_AT_TI_symbol_name("_AbsV")
	.dwattr $C$DW$701, DW_AT_data_member_location[DW_OP_plus_uconst 0x4c]
	.dwattr $C$DW$701, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$702	.dwtag  DW_TAG_member
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$702, DW_AT_name("AbsW")
	.dwattr $C$DW$702, DW_AT_TI_symbol_name("_AbsW")
	.dwattr $C$DW$702, DW_AT_data_member_location[DW_OP_plus_uconst 0x4e]
	.dwattr $C$DW$702, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$703	.dwtag  DW_TAG_member
	.dwattr $C$DW$703, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$703, DW_AT_name("MachineLen")
	.dwattr $C$DW$703, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$703, DW_AT_data_member_location[DW_OP_plus_uconst 0x50]
	.dwattr $C$DW$703, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$704	.dwtag  DW_TAG_member
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$704, DW_AT_name("MachineWide")
	.dwattr $C$DW$704, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$704, DW_AT_data_member_location[DW_OP_plus_uconst 0x52]
	.dwattr $C$DW$704, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$705	.dwtag  DW_TAG_member
	.dwattr $C$DW$705, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$705, DW_AT_name("MachineHigh")
	.dwattr $C$DW$705, DW_AT_TI_symbol_name("_MachineHigh")
	.dwattr $C$DW$705, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$705, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$706	.dwtag  DW_TAG_member
	.dwattr $C$DW$706, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$706, DW_AT_name("SpNum")
	.dwattr $C$DW$706, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$706, DW_AT_data_member_location[DW_OP_plus_uconst 0x56]
	.dwattr $C$DW$706, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$707	.dwtag  DW_TAG_member
	.dwattr $C$DW$707, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$707, DW_AT_name("Vel")
	.dwattr $C$DW$707, DW_AT_TI_symbol_name("_Vel")
	.dwattr $C$DW$707, DW_AT_data_member_location[DW_OP_plus_uconst 0x58]
	.dwattr $C$DW$707, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$708	.dwtag  DW_TAG_member
	.dwattr $C$DW$708, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$708, DW_AT_name("bSelLine")
	.dwattr $C$DW$708, DW_AT_TI_symbol_name("_bSelLine")
	.dwattr $C$DW$708, DW_AT_data_member_location[DW_OP_plus_uconst 0x5a]
	.dwattr $C$DW$708, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$709	.dwtag  DW_TAG_member
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$709, DW_AT_name("EmgRev")
	.dwattr $C$DW$709, DW_AT_TI_symbol_name("_EmgRev")
	.dwattr $C$DW$709, DW_AT_data_member_location[DW_OP_plus_uconst 0x5b]
	.dwattr $C$DW$709, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$710	.dwtag  DW_TAG_member
	.dwattr $C$DW$710, DW_AT_type(*$C$DW$T$62)
	.dwattr $C$DW$710, DW_AT_name("Dirrev")
	.dwattr $C$DW$710, DW_AT_TI_symbol_name("_Dirrev")
	.dwattr $C$DW$710, DW_AT_data_member_location[DW_OP_plus_uconst 0x5c]
	.dwattr $C$DW$710, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$711	.dwtag  DW_TAG_member
	.dwattr $C$DW$711, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$711, DW_AT_name("DirX")
	.dwattr $C$DW$711, DW_AT_TI_symbol_name("_DirX")
	.dwattr $C$DW$711, DW_AT_data_member_location[DW_OP_plus_uconst 0x5d]
	.dwattr $C$DW$711, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$712	.dwtag  DW_TAG_member
	.dwattr $C$DW$712, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$712, DW_AT_name("DirY")
	.dwattr $C$DW$712, DW_AT_TI_symbol_name("_DirY")
	.dwattr $C$DW$712, DW_AT_data_member_location[DW_OP_plus_uconst 0x5e]
	.dwattr $C$DW$712, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$713	.dwtag  DW_TAG_member
	.dwattr $C$DW$713, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$713, DW_AT_name("DirZ")
	.dwattr $C$DW$713, DW_AT_TI_symbol_name("_DirZ")
	.dwattr $C$DW$713, DW_AT_data_member_location[DW_OP_plus_uconst 0x5f]
	.dwattr $C$DW$713, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$714	.dwtag  DW_TAG_member
	.dwattr $C$DW$714, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$714, DW_AT_name("DirU")
	.dwattr $C$DW$714, DW_AT_TI_symbol_name("_DirU")
	.dwattr $C$DW$714, DW_AT_data_member_location[DW_OP_plus_uconst 0x60]
	.dwattr $C$DW$714, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$715	.dwtag  DW_TAG_member
	.dwattr $C$DW$715, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$715, DW_AT_name("DirV")
	.dwattr $C$DW$715, DW_AT_TI_symbol_name("_DirV")
	.dwattr $C$DW$715, DW_AT_data_member_location[DW_OP_plus_uconst 0x61]
	.dwattr $C$DW$715, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$716	.dwtag  DW_TAG_member
	.dwattr $C$DW$716, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$716, DW_AT_name("DirW")
	.dwattr $C$DW$716, DW_AT_TI_symbol_name("_DirW")
	.dwattr $C$DW$716, DW_AT_data_member_location[DW_OP_plus_uconst 0x62]
	.dwattr $C$DW$716, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$717	.dwtag  DW_TAG_member
	.dwattr $C$DW$717, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$717, DW_AT_name("Sxy")
	.dwattr $C$DW$717, DW_AT_TI_symbol_name("_Sxy")
	.dwattr $C$DW$717, DW_AT_data_member_location[DW_OP_plus_uconst 0x63]
	.dwattr $C$DW$717, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$718	.dwtag  DW_TAG_member
	.dwattr $C$DW$718, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$718, DW_AT_name("BacklashY")
	.dwattr $C$DW$718, DW_AT_TI_symbol_name("_BacklashY")
	.dwattr $C$DW$718, DW_AT_data_member_location[DW_OP_plus_uconst 0x64]
	.dwattr $C$DW$718, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$719	.dwtag  DW_TAG_member
	.dwattr $C$DW$719, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$719, DW_AT_name("BacklashZ")
	.dwattr $C$DW$719, DW_AT_TI_symbol_name("_BacklashZ")
	.dwattr $C$DW$719, DW_AT_data_member_location[DW_OP_plus_uconst 0x65]
	.dwattr $C$DW$719, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$720	.dwtag  DW_TAG_member
	.dwattr $C$DW$720, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$720, DW_AT_name("BacklashU")
	.dwattr $C$DW$720, DW_AT_TI_symbol_name("_BacklashU")
	.dwattr $C$DW$720, DW_AT_data_member_location[DW_OP_plus_uconst 0x66]
	.dwattr $C$DW$720, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$721	.dwtag  DW_TAG_member
	.dwattr $C$DW$721, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$721, DW_AT_name("BacklashV")
	.dwattr $C$DW$721, DW_AT_TI_symbol_name("_BacklashV")
	.dwattr $C$DW$721, DW_AT_data_member_location[DW_OP_plus_uconst 0x67]
	.dwattr $C$DW$721, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$722	.dwtag  DW_TAG_member
	.dwattr $C$DW$722, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$722, DW_AT_name("BacklashW")
	.dwattr $C$DW$722, DW_AT_TI_symbol_name("_BacklashW")
	.dwattr $C$DW$722, DW_AT_data_member_location[DW_OP_plus_uconst 0x68]
	.dwattr $C$DW$722, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$723	.dwtag  DW_TAG_member
	.dwattr $C$DW$723, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$723, DW_AT_name("bSuppress")
	.dwattr $C$DW$723, DW_AT_TI_symbol_name("_bSuppress")
	.dwattr $C$DW$723, DW_AT_data_member_location[DW_OP_plus_uconst 0x69]
	.dwattr $C$DW$723, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64

$C$DW$724	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$724, DW_AT_type(*$C$DW$T$64)

$C$DW$T$132	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$132, DW_AT_type(*$C$DW$724)


$C$DW$T$65	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$65, DW_AT_name("Motor12Ctr_BITS")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x01)
$C$DW$725	.dwtag  DW_TAG_member
	.dwattr $C$DW$725, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$725, DW_AT_name("RES1")
	.dwattr $C$DW$725, DW_AT_TI_symbol_name("_RES1")
	.dwattr $C$DW$725, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$725, DW_AT_bit_size(0x01)
	.dwattr $C$DW$725, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$725, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$726	.dwtag  DW_TAG_member
	.dwattr $C$DW$726, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$726, DW_AT_name("TL1")
	.dwattr $C$DW$726, DW_AT_TI_symbol_name("_TL1")
	.dwattr $C$DW$726, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$726, DW_AT_bit_size(0x01)
	.dwattr $C$DW$726, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$726, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$727	.dwtag  DW_TAG_member
	.dwattr $C$DW$727, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$727, DW_AT_name("CLR1")
	.dwattr $C$DW$727, DW_AT_TI_symbol_name("_CLR1")
	.dwattr $C$DW$727, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$727, DW_AT_bit_size(0x01)
	.dwattr $C$DW$727, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$727, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$728	.dwtag  DW_TAG_member
	.dwattr $C$DW$728, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$728, DW_AT_name("SVON1")
	.dwattr $C$DW$728, DW_AT_TI_symbol_name("_SVON1")
	.dwattr $C$DW$728, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$728, DW_AT_bit_size(0x01)
	.dwattr $C$DW$728, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$728, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$729	.dwtag  DW_TAG_member
	.dwattr $C$DW$729, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$729, DW_AT_name("RES2")
	.dwattr $C$DW$729, DW_AT_TI_symbol_name("_RES2")
	.dwattr $C$DW$729, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$729, DW_AT_bit_size(0x01)
	.dwattr $C$DW$729, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$729, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$730	.dwtag  DW_TAG_member
	.dwattr $C$DW$730, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$730, DW_AT_name("TL2")
	.dwattr $C$DW$730, DW_AT_TI_symbol_name("_TL2")
	.dwattr $C$DW$730, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$730, DW_AT_bit_size(0x01)
	.dwattr $C$DW$730, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$730, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$731	.dwtag  DW_TAG_member
	.dwattr $C$DW$731, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$731, DW_AT_name("CLR2")
	.dwattr $C$DW$731, DW_AT_TI_symbol_name("_CLR2")
	.dwattr $C$DW$731, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$731, DW_AT_bit_size(0x01)
	.dwattr $C$DW$731, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$731, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$732	.dwtag  DW_TAG_member
	.dwattr $C$DW$732, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$732, DW_AT_name("SVON2")
	.dwattr $C$DW$732, DW_AT_TI_symbol_name("_SVON2")
	.dwattr $C$DW$732, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$732, DW_AT_bit_size(0x01)
	.dwattr $C$DW$732, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$732, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$733	.dwtag  DW_TAG_member
	.dwattr $C$DW$733, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$733, DW_AT_name("Reserved")
	.dwattr $C$DW$733, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$733, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$733, DW_AT_bit_size(0x08)
	.dwattr $C$DW$733, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$733, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$66, DW_AT_name("Motor12Ctr_var")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x01)
$C$DW$734	.dwtag  DW_TAG_member
	.dwattr $C$DW$734, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$734, DW_AT_name("all")
	.dwattr $C$DW$734, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$734, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$734, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$735	.dwtag  DW_TAG_member
	.dwattr $C$DW$735, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$735, DW_AT_name("bit")
	.dwattr $C$DW$735, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$735, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$735, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$67, DW_AT_name("Motor12Input_BITS")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x01)
$C$DW$736	.dwtag  DW_TAG_member
	.dwattr $C$DW$736, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$736, DW_AT_name("ALM1")
	.dwattr $C$DW$736, DW_AT_TI_symbol_name("_ALM1")
	.dwattr $C$DW$736, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$736, DW_AT_bit_size(0x01)
	.dwattr $C$DW$736, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$736, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$737	.dwtag  DW_TAG_member
	.dwattr $C$DW$737, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$737, DW_AT_name("PELS1")
	.dwattr $C$DW$737, DW_AT_TI_symbol_name("_PELS1")
	.dwattr $C$DW$737, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$737, DW_AT_bit_size(0x01)
	.dwattr $C$DW$737, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$737, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$738	.dwtag  DW_TAG_member
	.dwattr $C$DW$738, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$738, DW_AT_name("NELS1")
	.dwattr $C$DW$738, DW_AT_TI_symbol_name("_NELS1")
	.dwattr $C$DW$738, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$738, DW_AT_bit_size(0x01)
	.dwattr $C$DW$738, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$738, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$739	.dwtag  DW_TAG_member
	.dwattr $C$DW$739, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$739, DW_AT_name("OLS1")
	.dwattr $C$DW$739, DW_AT_TI_symbol_name("_OLS1")
	.dwattr $C$DW$739, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$739, DW_AT_bit_size(0x01)
	.dwattr $C$DW$739, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$739, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$740	.dwtag  DW_TAG_member
	.dwattr $C$DW$740, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$740, DW_AT_name("OLS2")
	.dwattr $C$DW$740, DW_AT_TI_symbol_name("_OLS2")
	.dwattr $C$DW$740, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$740, DW_AT_bit_size(0x01)
	.dwattr $C$DW$740, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$740, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$741	.dwtag  DW_TAG_member
	.dwattr $C$DW$741, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$741, DW_AT_name("PSDSP1")
	.dwattr $C$DW$741, DW_AT_TI_symbol_name("_PSDSP1")
	.dwattr $C$DW$741, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$741, DW_AT_bit_size(0x01)
	.dwattr $C$DW$741, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$741, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$742	.dwtag  DW_TAG_member
	.dwattr $C$DW$742, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$742, DW_AT_name("RD1")
	.dwattr $C$DW$742, DW_AT_TI_symbol_name("_RD1")
	.dwattr $C$DW$742, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$742, DW_AT_bit_size(0x01)
	.dwattr $C$DW$742, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$742, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$743	.dwtag  DW_TAG_member
	.dwattr $C$DW$743, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$743, DW_AT_name("INP1")
	.dwattr $C$DW$743, DW_AT_TI_symbol_name("_INP1")
	.dwattr $C$DW$743, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$743, DW_AT_bit_size(0x01)
	.dwattr $C$DW$743, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$743, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$744	.dwtag  DW_TAG_member
	.dwattr $C$DW$744, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$744, DW_AT_name("INP2")
	.dwattr $C$DW$744, DW_AT_TI_symbol_name("_INP2")
	.dwattr $C$DW$744, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$744, DW_AT_bit_size(0x01)
	.dwattr $C$DW$744, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$744, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$745	.dwtag  DW_TAG_member
	.dwattr $C$DW$745, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$745, DW_AT_name("NSDSP1")
	.dwattr $C$DW$745, DW_AT_TI_symbol_name("_NSDSP1")
	.dwattr $C$DW$745, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$745, DW_AT_bit_size(0x01)
	.dwattr $C$DW$745, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$745, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$746	.dwtag  DW_TAG_member
	.dwattr $C$DW$746, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$746, DW_AT_name("NELS2")
	.dwattr $C$DW$746, DW_AT_TI_symbol_name("_NELS2")
	.dwattr $C$DW$746, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$746, DW_AT_bit_size(0x01)
	.dwattr $C$DW$746, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$746, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$747	.dwtag  DW_TAG_member
	.dwattr $C$DW$747, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$747, DW_AT_name("PELS2")
	.dwattr $C$DW$747, DW_AT_TI_symbol_name("_PELS2")
	.dwattr $C$DW$747, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$747, DW_AT_bit_size(0x01)
	.dwattr $C$DW$747, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$747, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$748	.dwtag  DW_TAG_member
	.dwattr $C$DW$748, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$748, DW_AT_name("PSDSP2")
	.dwattr $C$DW$748, DW_AT_TI_symbol_name("_PSDSP2")
	.dwattr $C$DW$748, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$748, DW_AT_bit_size(0x01)
	.dwattr $C$DW$748, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$748, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$749	.dwtag  DW_TAG_member
	.dwattr $C$DW$749, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$749, DW_AT_name("NSDSP2")
	.dwattr $C$DW$749, DW_AT_TI_symbol_name("_NSDSP2")
	.dwattr $C$DW$749, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$749, DW_AT_bit_size(0x01)
	.dwattr $C$DW$749, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$749, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$750	.dwtag  DW_TAG_member
	.dwattr $C$DW$750, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$750, DW_AT_name("ALM2")
	.dwattr $C$DW$750, DW_AT_TI_symbol_name("_ALM2")
	.dwattr $C$DW$750, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$750, DW_AT_bit_size(0x01)
	.dwattr $C$DW$750, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$750, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$751	.dwtag  DW_TAG_member
	.dwattr $C$DW$751, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$751, DW_AT_name("RD2")
	.dwattr $C$DW$751, DW_AT_TI_symbol_name("_RD2")
	.dwattr $C$DW$751, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$751, DW_AT_bit_size(0x01)
	.dwattr $C$DW$751, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$751, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$68, DW_AT_name("Motor12input_var")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x01)
$C$DW$752	.dwtag  DW_TAG_member
	.dwattr $C$DW$752, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$752, DW_AT_name("all")
	.dwattr $C$DW$752, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$752, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$752, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$753	.dwtag  DW_TAG_member
	.dwattr $C$DW$753, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$753, DW_AT_name("bit")
	.dwattr $C$DW$753, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$753, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$753, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("Motor34Ctr_BITS")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x01)
$C$DW$754	.dwtag  DW_TAG_member
	.dwattr $C$DW$754, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$754, DW_AT_name("RES3")
	.dwattr $C$DW$754, DW_AT_TI_symbol_name("_RES3")
	.dwattr $C$DW$754, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$754, DW_AT_bit_size(0x01)
	.dwattr $C$DW$754, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$754, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$755	.dwtag  DW_TAG_member
	.dwattr $C$DW$755, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$755, DW_AT_name("TL3")
	.dwattr $C$DW$755, DW_AT_TI_symbol_name("_TL3")
	.dwattr $C$DW$755, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$755, DW_AT_bit_size(0x01)
	.dwattr $C$DW$755, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$755, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$756	.dwtag  DW_TAG_member
	.dwattr $C$DW$756, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$756, DW_AT_name("CLR3")
	.dwattr $C$DW$756, DW_AT_TI_symbol_name("_CLR3")
	.dwattr $C$DW$756, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$756, DW_AT_bit_size(0x01)
	.dwattr $C$DW$756, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$756, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$757	.dwtag  DW_TAG_member
	.dwattr $C$DW$757, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$757, DW_AT_name("SVON3")
	.dwattr $C$DW$757, DW_AT_TI_symbol_name("_SVON3")
	.dwattr $C$DW$757, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$757, DW_AT_bit_size(0x01)
	.dwattr $C$DW$757, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$757, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$758	.dwtag  DW_TAG_member
	.dwattr $C$DW$758, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$758, DW_AT_name("RES4")
	.dwattr $C$DW$758, DW_AT_TI_symbol_name("_RES4")
	.dwattr $C$DW$758, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$758, DW_AT_bit_size(0x01)
	.dwattr $C$DW$758, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$758, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$759	.dwtag  DW_TAG_member
	.dwattr $C$DW$759, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$759, DW_AT_name("TL4")
	.dwattr $C$DW$759, DW_AT_TI_symbol_name("_TL4")
	.dwattr $C$DW$759, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$759, DW_AT_bit_size(0x01)
	.dwattr $C$DW$759, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$759, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$760	.dwtag  DW_TAG_member
	.dwattr $C$DW$760, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$760, DW_AT_name("CLR4")
	.dwattr $C$DW$760, DW_AT_TI_symbol_name("_CLR4")
	.dwattr $C$DW$760, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$760, DW_AT_bit_size(0x01)
	.dwattr $C$DW$760, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$760, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$761	.dwtag  DW_TAG_member
	.dwattr $C$DW$761, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$761, DW_AT_name("SVON4")
	.dwattr $C$DW$761, DW_AT_TI_symbol_name("_SVON4")
	.dwattr $C$DW$761, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$761, DW_AT_bit_size(0x01)
	.dwattr $C$DW$761, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$761, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$762	.dwtag  DW_TAG_member
	.dwattr $C$DW$762, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$762, DW_AT_name("Reserved")
	.dwattr $C$DW$762, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$762, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$762, DW_AT_bit_size(0x08)
	.dwattr $C$DW$762, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$762, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69


$C$DW$T$70	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$70, DW_AT_name("Motor34Ctr_var")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x01)
$C$DW$763	.dwtag  DW_TAG_member
	.dwattr $C$DW$763, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$763, DW_AT_name("all")
	.dwattr $C$DW$763, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$763, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$763, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$764	.dwtag  DW_TAG_member
	.dwattr $C$DW$764, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$764, DW_AT_name("bit")
	.dwattr $C$DW$764, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$764, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$764, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("Motor34Input_BITS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x01)
$C$DW$765	.dwtag  DW_TAG_member
	.dwattr $C$DW$765, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$765, DW_AT_name("RD4")
	.dwattr $C$DW$765, DW_AT_TI_symbol_name("_RD4")
	.dwattr $C$DW$765, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$765, DW_AT_bit_size(0x01)
	.dwattr $C$DW$765, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$765, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$766	.dwtag  DW_TAG_member
	.dwattr $C$DW$766, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$766, DW_AT_name("OLS3")
	.dwattr $C$DW$766, DW_AT_TI_symbol_name("_OLS3")
	.dwattr $C$DW$766, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$766, DW_AT_bit_size(0x01)
	.dwattr $C$DW$766, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$766, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$767	.dwtag  DW_TAG_member
	.dwattr $C$DW$767, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$767, DW_AT_name("PSDSP3")
	.dwattr $C$DW$767, DW_AT_TI_symbol_name("_PSDSP3")
	.dwattr $C$DW$767, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$767, DW_AT_bit_size(0x01)
	.dwattr $C$DW$767, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$767, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$768	.dwtag  DW_TAG_member
	.dwattr $C$DW$768, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$768, DW_AT_name("PELS3")
	.dwattr $C$DW$768, DW_AT_TI_symbol_name("_PELS3")
	.dwattr $C$DW$768, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$768, DW_AT_bit_size(0x01)
	.dwattr $C$DW$768, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$768, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$769	.dwtag  DW_TAG_member
	.dwattr $C$DW$769, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$769, DW_AT_name("NSDSP3")
	.dwattr $C$DW$769, DW_AT_TI_symbol_name("_NSDSP3")
	.dwattr $C$DW$769, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$769, DW_AT_bit_size(0x01)
	.dwattr $C$DW$769, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$769, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$770	.dwtag  DW_TAG_member
	.dwattr $C$DW$770, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$770, DW_AT_name("NELS3")
	.dwattr $C$DW$770, DW_AT_TI_symbol_name("_NELS3")
	.dwattr $C$DW$770, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$770, DW_AT_bit_size(0x01)
	.dwattr $C$DW$770, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$770, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$771	.dwtag  DW_TAG_member
	.dwattr $C$DW$771, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$771, DW_AT_name("INP3")
	.dwattr $C$DW$771, DW_AT_TI_symbol_name("_INP3")
	.dwattr $C$DW$771, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$771, DW_AT_bit_size(0x01)
	.dwattr $C$DW$771, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$771, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$772	.dwtag  DW_TAG_member
	.dwattr $C$DW$772, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$772, DW_AT_name("RD3")
	.dwattr $C$DW$772, DW_AT_TI_symbol_name("_RD3")
	.dwattr $C$DW$772, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$772, DW_AT_bit_size(0x01)
	.dwattr $C$DW$772, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$772, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$773	.dwtag  DW_TAG_member
	.dwattr $C$DW$773, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$773, DW_AT_name("ALM4")
	.dwattr $C$DW$773, DW_AT_TI_symbol_name("_ALM4")
	.dwattr $C$DW$773, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$773, DW_AT_bit_size(0x01)
	.dwattr $C$DW$773, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$773, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$774	.dwtag  DW_TAG_member
	.dwattr $C$DW$774, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$774, DW_AT_name("OLS4")
	.dwattr $C$DW$774, DW_AT_TI_symbol_name("_OLS4")
	.dwattr $C$DW$774, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$774, DW_AT_bit_size(0x01)
	.dwattr $C$DW$774, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$774, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$775	.dwtag  DW_TAG_member
	.dwattr $C$DW$775, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$775, DW_AT_name("PELS4")
	.dwattr $C$DW$775, DW_AT_TI_symbol_name("_PELS4")
	.dwattr $C$DW$775, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$775, DW_AT_bit_size(0x01)
	.dwattr $C$DW$775, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$775, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$776	.dwtag  DW_TAG_member
	.dwattr $C$DW$776, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$776, DW_AT_name("NELS4")
	.dwattr $C$DW$776, DW_AT_TI_symbol_name("_NELS4")
	.dwattr $C$DW$776, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$776, DW_AT_bit_size(0x01)
	.dwattr $C$DW$776, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$776, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$777	.dwtag  DW_TAG_member
	.dwattr $C$DW$777, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$777, DW_AT_name("NSDSP4")
	.dwattr $C$DW$777, DW_AT_TI_symbol_name("_NSDSP4")
	.dwattr $C$DW$777, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$777, DW_AT_bit_size(0x01)
	.dwattr $C$DW$777, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$777, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$778	.dwtag  DW_TAG_member
	.dwattr $C$DW$778, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$778, DW_AT_name("PSDSP4")
	.dwattr $C$DW$778, DW_AT_TI_symbol_name("_PSDSP4")
	.dwattr $C$DW$778, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$778, DW_AT_bit_size(0x01)
	.dwattr $C$DW$778, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$778, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$779	.dwtag  DW_TAG_member
	.dwattr $C$DW$779, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$779, DW_AT_name("INP4")
	.dwattr $C$DW$779, DW_AT_TI_symbol_name("_INP4")
	.dwattr $C$DW$779, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$779, DW_AT_bit_size(0x01)
	.dwattr $C$DW$779, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$779, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$780	.dwtag  DW_TAG_member
	.dwattr $C$DW$780, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$780, DW_AT_name("ALM3")
	.dwattr $C$DW$780, DW_AT_TI_symbol_name("_ALM3")
	.dwattr $C$DW$780, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$780, DW_AT_bit_size(0x01)
	.dwattr $C$DW$780, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$780, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$72, DW_AT_name("Motor34input_var")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x01)
$C$DW$781	.dwtag  DW_TAG_member
	.dwattr $C$DW$781, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$781, DW_AT_name("all")
	.dwattr $C$DW$781, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$781, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$781, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$782	.dwtag  DW_TAG_member
	.dwattr $C$DW$782, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$782, DW_AT_name("bit")
	.dwattr $C$DW$782, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$782, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$782, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$73, DW_AT_name("Motor56Ctr_BITS")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x01)
$C$DW$783	.dwtag  DW_TAG_member
	.dwattr $C$DW$783, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$783, DW_AT_name("RES5")
	.dwattr $C$DW$783, DW_AT_TI_symbol_name("_RES5")
	.dwattr $C$DW$783, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$783, DW_AT_bit_size(0x01)
	.dwattr $C$DW$783, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$783, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$784	.dwtag  DW_TAG_member
	.dwattr $C$DW$784, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$784, DW_AT_name("TL5")
	.dwattr $C$DW$784, DW_AT_TI_symbol_name("_TL5")
	.dwattr $C$DW$784, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$784, DW_AT_bit_size(0x01)
	.dwattr $C$DW$784, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$784, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$785	.dwtag  DW_TAG_member
	.dwattr $C$DW$785, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$785, DW_AT_name("CLR5")
	.dwattr $C$DW$785, DW_AT_TI_symbol_name("_CLR5")
	.dwattr $C$DW$785, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$785, DW_AT_bit_size(0x01)
	.dwattr $C$DW$785, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$785, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$786	.dwtag  DW_TAG_member
	.dwattr $C$DW$786, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$786, DW_AT_name("SVON5")
	.dwattr $C$DW$786, DW_AT_TI_symbol_name("_SVON5")
	.dwattr $C$DW$786, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$786, DW_AT_bit_size(0x01)
	.dwattr $C$DW$786, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$786, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$787	.dwtag  DW_TAG_member
	.dwattr $C$DW$787, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$787, DW_AT_name("RES6")
	.dwattr $C$DW$787, DW_AT_TI_symbol_name("_RES6")
	.dwattr $C$DW$787, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$787, DW_AT_bit_size(0x01)
	.dwattr $C$DW$787, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$787, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$788	.dwtag  DW_TAG_member
	.dwattr $C$DW$788, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$788, DW_AT_name("TL6")
	.dwattr $C$DW$788, DW_AT_TI_symbol_name("_TL6")
	.dwattr $C$DW$788, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$788, DW_AT_bit_size(0x01)
	.dwattr $C$DW$788, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$788, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$789	.dwtag  DW_TAG_member
	.dwattr $C$DW$789, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$789, DW_AT_name("CLR6")
	.dwattr $C$DW$789, DW_AT_TI_symbol_name("_CLR6")
	.dwattr $C$DW$789, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$789, DW_AT_bit_size(0x01)
	.dwattr $C$DW$789, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$789, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$790	.dwtag  DW_TAG_member
	.dwattr $C$DW$790, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$790, DW_AT_name("SVON6")
	.dwattr $C$DW$790, DW_AT_TI_symbol_name("_SVON6")
	.dwattr $C$DW$790, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$790, DW_AT_bit_size(0x01)
	.dwattr $C$DW$790, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$790, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$791	.dwtag  DW_TAG_member
	.dwattr $C$DW$791, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$791, DW_AT_name("Reserved")
	.dwattr $C$DW$791, DW_AT_TI_symbol_name("_Reserved")
	.dwattr $C$DW$791, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$791, DW_AT_bit_size(0x08)
	.dwattr $C$DW$791, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$791, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$74, DW_AT_name("Motor56Ctr_var")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x01)
$C$DW$792	.dwtag  DW_TAG_member
	.dwattr $C$DW$792, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$792, DW_AT_name("all")
	.dwattr $C$DW$792, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$792, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$792, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$793	.dwtag  DW_TAG_member
	.dwattr $C$DW$793, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$793, DW_AT_name("bit")
	.dwattr $C$DW$793, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$793, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$793, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74


$C$DW$T$75	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$75, DW_AT_name("Motor56Input_BITS")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x01)
$C$DW$794	.dwtag  DW_TAG_member
	.dwattr $C$DW$794, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$794, DW_AT_name("ALM5")
	.dwattr $C$DW$794, DW_AT_TI_symbol_name("_ALM5")
	.dwattr $C$DW$794, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$794, DW_AT_bit_size(0x01)
	.dwattr $C$DW$794, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$794, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$795	.dwtag  DW_TAG_member
	.dwattr $C$DW$795, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$795, DW_AT_name("OLS5")
	.dwattr $C$DW$795, DW_AT_TI_symbol_name("_OLS5")
	.dwattr $C$DW$795, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$795, DW_AT_bit_size(0x01)
	.dwattr $C$DW$795, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$795, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$796	.dwtag  DW_TAG_member
	.dwattr $C$DW$796, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$796, DW_AT_name("NELS5")
	.dwattr $C$DW$796, DW_AT_TI_symbol_name("_NELS5")
	.dwattr $C$DW$796, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$796, DW_AT_bit_size(0x01)
	.dwattr $C$DW$796, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$796, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$797	.dwtag  DW_TAG_member
	.dwattr $C$DW$797, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$797, DW_AT_name("PELS5")
	.dwattr $C$DW$797, DW_AT_TI_symbol_name("_PELS5")
	.dwattr $C$DW$797, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$797, DW_AT_bit_size(0x01)
	.dwattr $C$DW$797, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$797, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$798	.dwtag  DW_TAG_member
	.dwattr $C$DW$798, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$798, DW_AT_name("NSDSP5")
	.dwattr $C$DW$798, DW_AT_TI_symbol_name("_NSDSP5")
	.dwattr $C$DW$798, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$798, DW_AT_bit_size(0x01)
	.dwattr $C$DW$798, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$798, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$799	.dwtag  DW_TAG_member
	.dwattr $C$DW$799, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$799, DW_AT_name("PSDSP5")
	.dwattr $C$DW$799, DW_AT_TI_symbol_name("_PSDSP5")
	.dwattr $C$DW$799, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$799, DW_AT_bit_size(0x01)
	.dwattr $C$DW$799, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$799, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$800	.dwtag  DW_TAG_member
	.dwattr $C$DW$800, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$800, DW_AT_name("INP5")
	.dwattr $C$DW$800, DW_AT_TI_symbol_name("_INP5")
	.dwattr $C$DW$800, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$800, DW_AT_bit_size(0x01)
	.dwattr $C$DW$800, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$800, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$801	.dwtag  DW_TAG_member
	.dwattr $C$DW$801, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$801, DW_AT_name("RD5")
	.dwattr $C$DW$801, DW_AT_TI_symbol_name("_RD5")
	.dwattr $C$DW$801, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$801, DW_AT_bit_size(0x01)
	.dwattr $C$DW$801, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$801, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$802	.dwtag  DW_TAG_member
	.dwattr $C$DW$802, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$802, DW_AT_name("ALM6")
	.dwattr $C$DW$802, DW_AT_TI_symbol_name("_ALM6")
	.dwattr $C$DW$802, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$802, DW_AT_bit_size(0x01)
	.dwattr $C$DW$802, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$802, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$803	.dwtag  DW_TAG_member
	.dwattr $C$DW$803, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$803, DW_AT_name("OLS6")
	.dwattr $C$DW$803, DW_AT_TI_symbol_name("_OLS6")
	.dwattr $C$DW$803, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$803, DW_AT_bit_size(0x01)
	.dwattr $C$DW$803, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$803, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$804	.dwtag  DW_TAG_member
	.dwattr $C$DW$804, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$804, DW_AT_name("NELS6")
	.dwattr $C$DW$804, DW_AT_TI_symbol_name("_NELS6")
	.dwattr $C$DW$804, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$804, DW_AT_bit_size(0x01)
	.dwattr $C$DW$804, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$804, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$805	.dwtag  DW_TAG_member
	.dwattr $C$DW$805, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$805, DW_AT_name("PELS6")
	.dwattr $C$DW$805, DW_AT_TI_symbol_name("_PELS6")
	.dwattr $C$DW$805, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$805, DW_AT_bit_size(0x01)
	.dwattr $C$DW$805, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$805, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$806	.dwtag  DW_TAG_member
	.dwattr $C$DW$806, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$806, DW_AT_name("NSDSP6")
	.dwattr $C$DW$806, DW_AT_TI_symbol_name("_NSDSP6")
	.dwattr $C$DW$806, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$806, DW_AT_bit_size(0x01)
	.dwattr $C$DW$806, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$806, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$807	.dwtag  DW_TAG_member
	.dwattr $C$DW$807, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$807, DW_AT_name("PSDSP6")
	.dwattr $C$DW$807, DW_AT_TI_symbol_name("_PSDSP6")
	.dwattr $C$DW$807, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$807, DW_AT_bit_size(0x01)
	.dwattr $C$DW$807, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$807, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$808	.dwtag  DW_TAG_member
	.dwattr $C$DW$808, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$808, DW_AT_name("INP6")
	.dwattr $C$DW$808, DW_AT_TI_symbol_name("_INP6")
	.dwattr $C$DW$808, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$808, DW_AT_bit_size(0x01)
	.dwattr $C$DW$808, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$808, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$809	.dwtag  DW_TAG_member
	.dwattr $C$DW$809, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$809, DW_AT_name("RD6")
	.dwattr $C$DW$809, DW_AT_TI_symbol_name("_RD6")
	.dwattr $C$DW$809, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$809, DW_AT_bit_size(0x01)
	.dwattr $C$DW$809, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$809, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75


$C$DW$T$76	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$76, DW_AT_name("Motor56input_var")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x01)
$C$DW$810	.dwtag  DW_TAG_member
	.dwattr $C$DW$810, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$810, DW_AT_name("all")
	.dwattr $C$DW$810, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$810, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$810, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$811	.dwtag  DW_TAG_member
	.dwattr $C$DW$811, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$811, DW_AT_name("bit")
	.dwattr $C$DW$811, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$811, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$811, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76


$C$DW$T$77	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$77, DW_AT_name("MotorInput_var")
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x03)
$C$DW$812	.dwtag  DW_TAG_member
	.dwattr $C$DW$812, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$812, DW_AT_name("Motor12")
	.dwattr $C$DW$812, DW_AT_TI_symbol_name("_Motor12")
	.dwattr $C$DW$812, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$812, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$813	.dwtag  DW_TAG_member
	.dwattr $C$DW$813, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$813, DW_AT_name("Motor34")
	.dwattr $C$DW$813, DW_AT_TI_symbol_name("_Motor34")
	.dwattr $C$DW$813, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$813, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$814	.dwtag  DW_TAG_member
	.dwattr $C$DW$814, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$814, DW_AT_name("Motor56")
	.dwattr $C$DW$814, DW_AT_TI_symbol_name("_Motor56")
	.dwattr $C$DW$814, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$814, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$77


$C$DW$T$78	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$78, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x01)
$C$DW$815	.dwtag  DW_TAG_member
	.dwattr $C$DW$815, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$815, DW_AT_name("ACK1")
	.dwattr $C$DW$815, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$815, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$815, DW_AT_bit_size(0x01)
	.dwattr $C$DW$815, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$815, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$816	.dwtag  DW_TAG_member
	.dwattr $C$DW$816, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$816, DW_AT_name("ACK2")
	.dwattr $C$DW$816, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$816, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$816, DW_AT_bit_size(0x01)
	.dwattr $C$DW$816, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$816, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$817	.dwtag  DW_TAG_member
	.dwattr $C$DW$817, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$817, DW_AT_name("ACK3")
	.dwattr $C$DW$817, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$817, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$817, DW_AT_bit_size(0x01)
	.dwattr $C$DW$817, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$817, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$818	.dwtag  DW_TAG_member
	.dwattr $C$DW$818, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$818, DW_AT_name("ACK4")
	.dwattr $C$DW$818, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$818, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$818, DW_AT_bit_size(0x01)
	.dwattr $C$DW$818, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$818, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$819	.dwtag  DW_TAG_member
	.dwattr $C$DW$819, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$819, DW_AT_name("ACK5")
	.dwattr $C$DW$819, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$819, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$819, DW_AT_bit_size(0x01)
	.dwattr $C$DW$819, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$819, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$820	.dwtag  DW_TAG_member
	.dwattr $C$DW$820, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$820, DW_AT_name("ACK6")
	.dwattr $C$DW$820, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$820, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$820, DW_AT_bit_size(0x01)
	.dwattr $C$DW$820, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$820, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$821	.dwtag  DW_TAG_member
	.dwattr $C$DW$821, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$821, DW_AT_name("ACK7")
	.dwattr $C$DW$821, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$821, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$821, DW_AT_bit_size(0x01)
	.dwattr $C$DW$821, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$821, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$822	.dwtag  DW_TAG_member
	.dwattr $C$DW$822, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$822, DW_AT_name("ACK8")
	.dwattr $C$DW$822, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$822, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$822, DW_AT_bit_size(0x01)
	.dwattr $C$DW$822, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$822, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$823	.dwtag  DW_TAG_member
	.dwattr $C$DW$823, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$823, DW_AT_name("ACK9")
	.dwattr $C$DW$823, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$823, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$823, DW_AT_bit_size(0x01)
	.dwattr $C$DW$823, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$823, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$824	.dwtag  DW_TAG_member
	.dwattr $C$DW$824, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$824, DW_AT_name("ACK10")
	.dwattr $C$DW$824, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$824, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$824, DW_AT_bit_size(0x01)
	.dwattr $C$DW$824, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$824, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$825	.dwtag  DW_TAG_member
	.dwattr $C$DW$825, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$825, DW_AT_name("ACK11")
	.dwattr $C$DW$825, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$825, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$825, DW_AT_bit_size(0x01)
	.dwattr $C$DW$825, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$825, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$826	.dwtag  DW_TAG_member
	.dwattr $C$DW$826, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$826, DW_AT_name("ACK12")
	.dwattr $C$DW$826, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$826, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$826, DW_AT_bit_size(0x01)
	.dwattr $C$DW$826, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$826, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$827	.dwtag  DW_TAG_member
	.dwattr $C$DW$827, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$827, DW_AT_name("rsvd")
	.dwattr $C$DW$827, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$827, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$827, DW_AT_bit_size(0x04)
	.dwattr $C$DW$827, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$827, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78


$C$DW$T$79	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$79, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$79, DW_AT_byte_size(0x01)
$C$DW$828	.dwtag  DW_TAG_member
	.dwattr $C$DW$828, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$828, DW_AT_name("all")
	.dwattr $C$DW$828, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$828, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$828, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$829	.dwtag  DW_TAG_member
	.dwattr $C$DW$829, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$829, DW_AT_name("bit")
	.dwattr $C$DW$829, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$829, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$829, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$79


$C$DW$T$80	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$80, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$80, DW_AT_byte_size(0x01)
$C$DW$830	.dwtag  DW_TAG_member
	.dwattr $C$DW$830, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$830, DW_AT_name("ENPIE")
	.dwattr $C$DW$830, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$830, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$830, DW_AT_bit_size(0x01)
	.dwattr $C$DW$830, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$830, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$831	.dwtag  DW_TAG_member
	.dwattr $C$DW$831, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$831, DW_AT_name("PIEVECT")
	.dwattr $C$DW$831, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$831, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$831, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$831, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$831, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$80


$C$DW$T$81	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$81, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$81, DW_AT_byte_size(0x01)
$C$DW$832	.dwtag  DW_TAG_member
	.dwattr $C$DW$832, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$832, DW_AT_name("all")
	.dwattr $C$DW$832, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$832, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$832, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$833	.dwtag  DW_TAG_member
	.dwattr $C$DW$833, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$833, DW_AT_name("bit")
	.dwattr $C$DW$833, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$833, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$833, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$81


$C$DW$T$82	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$82, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x01)
$C$DW$834	.dwtag  DW_TAG_member
	.dwattr $C$DW$834, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$834, DW_AT_name("INTx1")
	.dwattr $C$DW$834, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$834, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$834, DW_AT_bit_size(0x01)
	.dwattr $C$DW$834, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$834, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$835	.dwtag  DW_TAG_member
	.dwattr $C$DW$835, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$835, DW_AT_name("INTx2")
	.dwattr $C$DW$835, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$835, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$835, DW_AT_bit_size(0x01)
	.dwattr $C$DW$835, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$835, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$836	.dwtag  DW_TAG_member
	.dwattr $C$DW$836, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$836, DW_AT_name("INTx3")
	.dwattr $C$DW$836, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$836, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$836, DW_AT_bit_size(0x01)
	.dwattr $C$DW$836, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$836, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$837	.dwtag  DW_TAG_member
	.dwattr $C$DW$837, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$837, DW_AT_name("INTx4")
	.dwattr $C$DW$837, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$837, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$837, DW_AT_bit_size(0x01)
	.dwattr $C$DW$837, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$837, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$838	.dwtag  DW_TAG_member
	.dwattr $C$DW$838, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$838, DW_AT_name("INTx5")
	.dwattr $C$DW$838, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$838, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$838, DW_AT_bit_size(0x01)
	.dwattr $C$DW$838, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$838, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$839	.dwtag  DW_TAG_member
	.dwattr $C$DW$839, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$839, DW_AT_name("INTx6")
	.dwattr $C$DW$839, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$839, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$839, DW_AT_bit_size(0x01)
	.dwattr $C$DW$839, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$839, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$840	.dwtag  DW_TAG_member
	.dwattr $C$DW$840, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$840, DW_AT_name("INTx7")
	.dwattr $C$DW$840, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$840, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$840, DW_AT_bit_size(0x01)
	.dwattr $C$DW$840, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$840, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$841	.dwtag  DW_TAG_member
	.dwattr $C$DW$841, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$841, DW_AT_name("INTx8")
	.dwattr $C$DW$841, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$841, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$841, DW_AT_bit_size(0x01)
	.dwattr $C$DW$841, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$841, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$842	.dwtag  DW_TAG_member
	.dwattr $C$DW$842, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$842, DW_AT_name("rsvd")
	.dwattr $C$DW$842, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$842, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$842, DW_AT_bit_size(0x08)
	.dwattr $C$DW$842, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$842, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82


$C$DW$T$83	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$83, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$843	.dwtag  DW_TAG_member
	.dwattr $C$DW$843, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$843, DW_AT_name("all")
	.dwattr $C$DW$843, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$843, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$843, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$844	.dwtag  DW_TAG_member
	.dwattr $C$DW$844, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$844, DW_AT_name("bit")
	.dwattr $C$DW$844, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$844, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$844, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$84, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x01)
$C$DW$845	.dwtag  DW_TAG_member
	.dwattr $C$DW$845, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$845, DW_AT_name("INTx1")
	.dwattr $C$DW$845, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$845, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$845, DW_AT_bit_size(0x01)
	.dwattr $C$DW$845, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$845, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$846	.dwtag  DW_TAG_member
	.dwattr $C$DW$846, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$846, DW_AT_name("INTx2")
	.dwattr $C$DW$846, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$846, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$846, DW_AT_bit_size(0x01)
	.dwattr $C$DW$846, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$846, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$847	.dwtag  DW_TAG_member
	.dwattr $C$DW$847, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$847, DW_AT_name("INTx3")
	.dwattr $C$DW$847, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$847, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$847, DW_AT_bit_size(0x01)
	.dwattr $C$DW$847, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$847, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$848	.dwtag  DW_TAG_member
	.dwattr $C$DW$848, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$848, DW_AT_name("INTx4")
	.dwattr $C$DW$848, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$848, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$848, DW_AT_bit_size(0x01)
	.dwattr $C$DW$848, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$848, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$849	.dwtag  DW_TAG_member
	.dwattr $C$DW$849, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$849, DW_AT_name("INTx5")
	.dwattr $C$DW$849, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$849, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$849, DW_AT_bit_size(0x01)
	.dwattr $C$DW$849, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$849, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$850	.dwtag  DW_TAG_member
	.dwattr $C$DW$850, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$850, DW_AT_name("INTx6")
	.dwattr $C$DW$850, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$850, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$850, DW_AT_bit_size(0x01)
	.dwattr $C$DW$850, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$850, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$851	.dwtag  DW_TAG_member
	.dwattr $C$DW$851, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$851, DW_AT_name("INTx7")
	.dwattr $C$DW$851, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$851, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$851, DW_AT_bit_size(0x01)
	.dwattr $C$DW$851, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$851, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$852	.dwtag  DW_TAG_member
	.dwattr $C$DW$852, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$852, DW_AT_name("INTx8")
	.dwattr $C$DW$852, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$852, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$852, DW_AT_bit_size(0x01)
	.dwattr $C$DW$852, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$852, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$853	.dwtag  DW_TAG_member
	.dwattr $C$DW$853, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$853, DW_AT_name("rsvd")
	.dwattr $C$DW$853, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$853, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$853, DW_AT_bit_size(0x08)
	.dwattr $C$DW$853, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$853, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$85, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x01)
$C$DW$854	.dwtag  DW_TAG_member
	.dwattr $C$DW$854, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$854, DW_AT_name("all")
	.dwattr $C$DW$854, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$854, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$854, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$855	.dwtag  DW_TAG_member
	.dwattr $C$DW$855, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$855, DW_AT_name("bit")
	.dwattr $C$DW$855, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$855, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$855, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$86, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x1a)
$C$DW$856	.dwtag  DW_TAG_member
	.dwattr $C$DW$856, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$856, DW_AT_name("PIECTRL")
	.dwattr $C$DW$856, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$856, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$856, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$857	.dwtag  DW_TAG_member
	.dwattr $C$DW$857, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$857, DW_AT_name("PIEACK")
	.dwattr $C$DW$857, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$857, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$857, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$858	.dwtag  DW_TAG_member
	.dwattr $C$DW$858, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$858, DW_AT_name("PIEIER1")
	.dwattr $C$DW$858, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$858, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$858, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$859	.dwtag  DW_TAG_member
	.dwattr $C$DW$859, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$859, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$859, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$859, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$859, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$860	.dwtag  DW_TAG_member
	.dwattr $C$DW$860, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$860, DW_AT_name("PIEIER2")
	.dwattr $C$DW$860, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$860, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$860, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$861	.dwtag  DW_TAG_member
	.dwattr $C$DW$861, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$861, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$861, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$861, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$861, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$862	.dwtag  DW_TAG_member
	.dwattr $C$DW$862, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$862, DW_AT_name("PIEIER3")
	.dwattr $C$DW$862, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$862, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$862, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$863	.dwtag  DW_TAG_member
	.dwattr $C$DW$863, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$863, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$863, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$863, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$863, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$864	.dwtag  DW_TAG_member
	.dwattr $C$DW$864, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$864, DW_AT_name("PIEIER4")
	.dwattr $C$DW$864, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$864, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$864, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$865	.dwtag  DW_TAG_member
	.dwattr $C$DW$865, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$865, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$865, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$865, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$865, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$866	.dwtag  DW_TAG_member
	.dwattr $C$DW$866, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$866, DW_AT_name("PIEIER5")
	.dwattr $C$DW$866, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$866, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$866, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$867	.dwtag  DW_TAG_member
	.dwattr $C$DW$867, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$867, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$867, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$867, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$867, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$868	.dwtag  DW_TAG_member
	.dwattr $C$DW$868, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$868, DW_AT_name("PIEIER6")
	.dwattr $C$DW$868, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$868, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$868, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$869	.dwtag  DW_TAG_member
	.dwattr $C$DW$869, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$869, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$869, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$869, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$869, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$870	.dwtag  DW_TAG_member
	.dwattr $C$DW$870, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$870, DW_AT_name("PIEIER7")
	.dwattr $C$DW$870, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$870, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$870, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$871	.dwtag  DW_TAG_member
	.dwattr $C$DW$871, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$871, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$871, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$871, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$871, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$872	.dwtag  DW_TAG_member
	.dwattr $C$DW$872, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$872, DW_AT_name("PIEIER8")
	.dwattr $C$DW$872, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$872, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$872, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$873	.dwtag  DW_TAG_member
	.dwattr $C$DW$873, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$873, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$873, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$873, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$873, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$874	.dwtag  DW_TAG_member
	.dwattr $C$DW$874, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$874, DW_AT_name("PIEIER9")
	.dwattr $C$DW$874, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$874, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$874, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$875	.dwtag  DW_TAG_member
	.dwattr $C$DW$875, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$875, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$875, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$875, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$875, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$876	.dwtag  DW_TAG_member
	.dwattr $C$DW$876, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$876, DW_AT_name("PIEIER10")
	.dwattr $C$DW$876, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$876, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$876, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$877	.dwtag  DW_TAG_member
	.dwattr $C$DW$877, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$877, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$877, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$877, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$877, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$878	.dwtag  DW_TAG_member
	.dwattr $C$DW$878, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$878, DW_AT_name("PIEIER11")
	.dwattr $C$DW$878, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$878, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$878, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$879	.dwtag  DW_TAG_member
	.dwattr $C$DW$879, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$879, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$879, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$879, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$879, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$880	.dwtag  DW_TAG_member
	.dwattr $C$DW$880, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$880, DW_AT_name("PIEIER12")
	.dwattr $C$DW$880, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$880, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$880, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$881	.dwtag  DW_TAG_member
	.dwattr $C$DW$881, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$881, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$881, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$881, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$881, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86

$C$DW$882	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$882, DW_AT_type(*$C$DW$T$86)

$C$DW$T$141	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$141, DW_AT_type(*$C$DW$882)


$C$DW$T$87	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$87, DW_AT_name("Pen4AndConfig_var")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x04)
$C$DW$883	.dwtag  DW_TAG_member
	.dwattr $C$DW$883, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$883, DW_AT_name("cmd")
	.dwattr $C$DW$883, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$883, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$883, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$884	.dwtag  DW_TAG_member
	.dwattr $C$DW$884, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$884, DW_AT_name("pen4pressure")
	.dwattr $C$DW$884, DW_AT_TI_symbol_name("_pen4pressure")
	.dwattr $C$DW$884, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$884, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$885	.dwtag  DW_TAG_member
	.dwattr $C$DW$885, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$885, DW_AT_name("FpgaConfig1")
	.dwattr $C$DW$885, DW_AT_TI_symbol_name("_FpgaConfig1")
	.dwattr $C$DW$885, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$885, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$886	.dwtag  DW_TAG_member
	.dwattr $C$DW$886, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$886, DW_AT_name("FpgaConfig2")
	.dwattr $C$DW$886, DW_AT_TI_symbol_name("_FpgaConfig2")
	.dwattr $C$DW$886, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$886, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$88, DW_AT_name("PenPressure_BITS")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x01)
$C$DW$887	.dwtag  DW_TAG_member
	.dwattr $C$DW$887, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$887, DW_AT_name("HLevelTime")
	.dwattr $C$DW$887, DW_AT_TI_symbol_name("_HLevelTime")
	.dwattr $C$DW$887, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$887, DW_AT_bit_size(0x07)
	.dwattr $C$DW$887, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$887, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$888	.dwtag  DW_TAG_member
	.dwattr $C$DW$888, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$888, DW_AT_name("FaillingPressure")
	.dwattr $C$DW$888, DW_AT_TI_symbol_name("_FaillingPressure")
	.dwattr $C$DW$888, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$888, DW_AT_bit_size(0x04)
	.dwattr $C$DW$888, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$888, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$889	.dwtag  DW_TAG_member
	.dwattr $C$DW$889, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$889, DW_AT_name("NormalPressure")
	.dwattr $C$DW$889, DW_AT_TI_symbol_name("_NormalPressure")
	.dwattr $C$DW$889, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$889, DW_AT_bit_size(0x05)
	.dwattr $C$DW$889, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$889, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$89, DW_AT_name("PenPressure_var")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x01)
$C$DW$890	.dwtag  DW_TAG_member
	.dwattr $C$DW$890, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$890, DW_AT_name("all")
	.dwattr $C$DW$890, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$890, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$890, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$891	.dwtag  DW_TAG_member
	.dwattr $C$DW$891, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$891, DW_AT_name("bit")
	.dwattr $C$DW$891, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$891, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$891, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$90, DW_AT_name("SPICCR_BITS")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x01)
$C$DW$892	.dwtag  DW_TAG_member
	.dwattr $C$DW$892, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$892, DW_AT_name("SPICHAR")
	.dwattr $C$DW$892, DW_AT_TI_symbol_name("_SPICHAR")
	.dwattr $C$DW$892, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$892, DW_AT_bit_size(0x04)
	.dwattr $C$DW$892, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$892, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$893	.dwtag  DW_TAG_member
	.dwattr $C$DW$893, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$893, DW_AT_name("SPILBK")
	.dwattr $C$DW$893, DW_AT_TI_symbol_name("_SPILBK")
	.dwattr $C$DW$893, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$893, DW_AT_bit_size(0x01)
	.dwattr $C$DW$893, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$893, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$894	.dwtag  DW_TAG_member
	.dwattr $C$DW$894, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$894, DW_AT_name("rsvd1")
	.dwattr $C$DW$894, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$894, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$894, DW_AT_bit_size(0x01)
	.dwattr $C$DW$894, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$894, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$895	.dwtag  DW_TAG_member
	.dwattr $C$DW$895, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$895, DW_AT_name("CLKPOLARITY")
	.dwattr $C$DW$895, DW_AT_TI_symbol_name("_CLKPOLARITY")
	.dwattr $C$DW$895, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$895, DW_AT_bit_size(0x01)
	.dwattr $C$DW$895, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$895, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$896	.dwtag  DW_TAG_member
	.dwattr $C$DW$896, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$896, DW_AT_name("SPISWRESET")
	.dwattr $C$DW$896, DW_AT_TI_symbol_name("_SPISWRESET")
	.dwattr $C$DW$896, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$896, DW_AT_bit_size(0x01)
	.dwattr $C$DW$896, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$896, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$897	.dwtag  DW_TAG_member
	.dwattr $C$DW$897, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$897, DW_AT_name("rsvd2")
	.dwattr $C$DW$897, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$897, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$897, DW_AT_bit_size(0x08)
	.dwattr $C$DW$897, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$897, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$91, DW_AT_name("SPICCR_REG")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x01)
$C$DW$898	.dwtag  DW_TAG_member
	.dwattr $C$DW$898, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$898, DW_AT_name("all")
	.dwattr $C$DW$898, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$898, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$898, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$899	.dwtag  DW_TAG_member
	.dwattr $C$DW$899, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$899, DW_AT_name("bit")
	.dwattr $C$DW$899, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$899, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$899, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$92, DW_AT_name("SPICTL_BITS")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x01)
$C$DW$900	.dwtag  DW_TAG_member
	.dwattr $C$DW$900, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$900, DW_AT_name("SPIINTENA")
	.dwattr $C$DW$900, DW_AT_TI_symbol_name("_SPIINTENA")
	.dwattr $C$DW$900, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$900, DW_AT_bit_size(0x01)
	.dwattr $C$DW$900, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$900, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$901	.dwtag  DW_TAG_member
	.dwattr $C$DW$901, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$901, DW_AT_name("TALK")
	.dwattr $C$DW$901, DW_AT_TI_symbol_name("_TALK")
	.dwattr $C$DW$901, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$901, DW_AT_bit_size(0x01)
	.dwattr $C$DW$901, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$901, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$902	.dwtag  DW_TAG_member
	.dwattr $C$DW$902, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$902, DW_AT_name("MASTER_SLAVE")
	.dwattr $C$DW$902, DW_AT_TI_symbol_name("_MASTER_SLAVE")
	.dwattr $C$DW$902, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$902, DW_AT_bit_size(0x01)
	.dwattr $C$DW$902, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$902, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$903	.dwtag  DW_TAG_member
	.dwattr $C$DW$903, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$903, DW_AT_name("CLK_PHASE")
	.dwattr $C$DW$903, DW_AT_TI_symbol_name("_CLK_PHASE")
	.dwattr $C$DW$903, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$903, DW_AT_bit_size(0x01)
	.dwattr $C$DW$903, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$903, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$904	.dwtag  DW_TAG_member
	.dwattr $C$DW$904, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$904, DW_AT_name("OVERRUNINTENA")
	.dwattr $C$DW$904, DW_AT_TI_symbol_name("_OVERRUNINTENA")
	.dwattr $C$DW$904, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$904, DW_AT_bit_size(0x01)
	.dwattr $C$DW$904, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$904, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$905	.dwtag  DW_TAG_member
	.dwattr $C$DW$905, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$905, DW_AT_name("rsvd")
	.dwattr $C$DW$905, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$905, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$905, DW_AT_bit_size(0x0b)
	.dwattr $C$DW$905, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$905, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$93, DW_AT_name("SPICTL_REG")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x01)
$C$DW$906	.dwtag  DW_TAG_member
	.dwattr $C$DW$906, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$906, DW_AT_name("all")
	.dwattr $C$DW$906, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$906, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$906, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$907	.dwtag  DW_TAG_member
	.dwattr $C$DW$907, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$907, DW_AT_name("bit")
	.dwattr $C$DW$907, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$907, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$907, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$94, DW_AT_name("SPIFFCT_BITS")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$908	.dwtag  DW_TAG_member
	.dwattr $C$DW$908, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$908, DW_AT_name("TXDLY")
	.dwattr $C$DW$908, DW_AT_TI_symbol_name("_TXDLY")
	.dwattr $C$DW$908, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$908, DW_AT_bit_size(0x08)
	.dwattr $C$DW$908, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$908, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$909	.dwtag  DW_TAG_member
	.dwattr $C$DW$909, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$909, DW_AT_name("rsvd")
	.dwattr $C$DW$909, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$909, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$909, DW_AT_bit_size(0x08)
	.dwattr $C$DW$909, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$909, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$95, DW_AT_name("SPIFFCT_REG")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x01)
$C$DW$910	.dwtag  DW_TAG_member
	.dwattr $C$DW$910, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$910, DW_AT_name("all")
	.dwattr $C$DW$910, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$910, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$910, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$911	.dwtag  DW_TAG_member
	.dwattr $C$DW$911, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$911, DW_AT_name("bit")
	.dwattr $C$DW$911, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$911, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$911, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95


$C$DW$T$96	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$96, DW_AT_name("SPIFFRX_BITS")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x01)
$C$DW$912	.dwtag  DW_TAG_member
	.dwattr $C$DW$912, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$912, DW_AT_name("RXFFIL")
	.dwattr $C$DW$912, DW_AT_TI_symbol_name("_RXFFIL")
	.dwattr $C$DW$912, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$912, DW_AT_bit_size(0x05)
	.dwattr $C$DW$912, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$912, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$913	.dwtag  DW_TAG_member
	.dwattr $C$DW$913, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$913, DW_AT_name("RXFFIENA")
	.dwattr $C$DW$913, DW_AT_TI_symbol_name("_RXFFIENA")
	.dwattr $C$DW$913, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$913, DW_AT_bit_size(0x01)
	.dwattr $C$DW$913, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$913, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$914	.dwtag  DW_TAG_member
	.dwattr $C$DW$914, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$914, DW_AT_name("RXFFINTCLR")
	.dwattr $C$DW$914, DW_AT_TI_symbol_name("_RXFFINTCLR")
	.dwattr $C$DW$914, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$914, DW_AT_bit_size(0x01)
	.dwattr $C$DW$914, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$914, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$915	.dwtag  DW_TAG_member
	.dwattr $C$DW$915, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$915, DW_AT_name("RXFFINT")
	.dwattr $C$DW$915, DW_AT_TI_symbol_name("_RXFFINT")
	.dwattr $C$DW$915, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$915, DW_AT_bit_size(0x01)
	.dwattr $C$DW$915, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$915, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$916	.dwtag  DW_TAG_member
	.dwattr $C$DW$916, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$916, DW_AT_name("RXFFST")
	.dwattr $C$DW$916, DW_AT_TI_symbol_name("_RXFFST")
	.dwattr $C$DW$916, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$916, DW_AT_bit_size(0x05)
	.dwattr $C$DW$916, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$916, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$917	.dwtag  DW_TAG_member
	.dwattr $C$DW$917, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$917, DW_AT_name("RXFIFORESET")
	.dwattr $C$DW$917, DW_AT_TI_symbol_name("_RXFIFORESET")
	.dwattr $C$DW$917, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$917, DW_AT_bit_size(0x01)
	.dwattr $C$DW$917, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$917, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$918	.dwtag  DW_TAG_member
	.dwattr $C$DW$918, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$918, DW_AT_name("RXFFOVFCLR")
	.dwattr $C$DW$918, DW_AT_TI_symbol_name("_RXFFOVFCLR")
	.dwattr $C$DW$918, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$918, DW_AT_bit_size(0x01)
	.dwattr $C$DW$918, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$918, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$919	.dwtag  DW_TAG_member
	.dwattr $C$DW$919, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$919, DW_AT_name("RXFFOVF")
	.dwattr $C$DW$919, DW_AT_TI_symbol_name("_RXFFOVF")
	.dwattr $C$DW$919, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$919, DW_AT_bit_size(0x01)
	.dwattr $C$DW$919, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$919, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96


$C$DW$T$97	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$97, DW_AT_name("SPIFFRX_REG")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x01)
$C$DW$920	.dwtag  DW_TAG_member
	.dwattr $C$DW$920, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$920, DW_AT_name("all")
	.dwattr $C$DW$920, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$920, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$920, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$921	.dwtag  DW_TAG_member
	.dwattr $C$DW$921, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$921, DW_AT_name("bit")
	.dwattr $C$DW$921, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$921, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$921, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97


$C$DW$T$98	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$98, DW_AT_name("SPIFFTX_BITS")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x01)
$C$DW$922	.dwtag  DW_TAG_member
	.dwattr $C$DW$922, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$922, DW_AT_name("TXFFIL")
	.dwattr $C$DW$922, DW_AT_TI_symbol_name("_TXFFIL")
	.dwattr $C$DW$922, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$922, DW_AT_bit_size(0x05)
	.dwattr $C$DW$922, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$922, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$923	.dwtag  DW_TAG_member
	.dwattr $C$DW$923, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$923, DW_AT_name("TXFFIENA")
	.dwattr $C$DW$923, DW_AT_TI_symbol_name("_TXFFIENA")
	.dwattr $C$DW$923, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$923, DW_AT_bit_size(0x01)
	.dwattr $C$DW$923, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$923, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$924	.dwtag  DW_TAG_member
	.dwattr $C$DW$924, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$924, DW_AT_name("TXFFINTCLR")
	.dwattr $C$DW$924, DW_AT_TI_symbol_name("_TXFFINTCLR")
	.dwattr $C$DW$924, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$924, DW_AT_bit_size(0x01)
	.dwattr $C$DW$924, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$924, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$925	.dwtag  DW_TAG_member
	.dwattr $C$DW$925, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$925, DW_AT_name("TXFFINT")
	.dwattr $C$DW$925, DW_AT_TI_symbol_name("_TXFFINT")
	.dwattr $C$DW$925, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$925, DW_AT_bit_size(0x01)
	.dwattr $C$DW$925, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$925, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$926	.dwtag  DW_TAG_member
	.dwattr $C$DW$926, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$926, DW_AT_name("TXFFST")
	.dwattr $C$DW$926, DW_AT_TI_symbol_name("_TXFFST")
	.dwattr $C$DW$926, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$926, DW_AT_bit_size(0x05)
	.dwattr $C$DW$926, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$926, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$927	.dwtag  DW_TAG_member
	.dwattr $C$DW$927, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$927, DW_AT_name("TXFIFO")
	.dwattr $C$DW$927, DW_AT_TI_symbol_name("_TXFIFO")
	.dwattr $C$DW$927, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$927, DW_AT_bit_size(0x01)
	.dwattr $C$DW$927, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$927, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$928	.dwtag  DW_TAG_member
	.dwattr $C$DW$928, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$928, DW_AT_name("SPIFFENA")
	.dwattr $C$DW$928, DW_AT_TI_symbol_name("_SPIFFENA")
	.dwattr $C$DW$928, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$928, DW_AT_bit_size(0x01)
	.dwattr $C$DW$928, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$928, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$929	.dwtag  DW_TAG_member
	.dwattr $C$DW$929, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$929, DW_AT_name("SPIRST")
	.dwattr $C$DW$929, DW_AT_TI_symbol_name("_SPIRST")
	.dwattr $C$DW$929, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$929, DW_AT_bit_size(0x01)
	.dwattr $C$DW$929, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$929, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98


$C$DW$T$99	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$99, DW_AT_name("SPIFFTX_REG")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x01)
$C$DW$930	.dwtag  DW_TAG_member
	.dwattr $C$DW$930, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$930, DW_AT_name("all")
	.dwattr $C$DW$930, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$930, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$930, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$931	.dwtag  DW_TAG_member
	.dwattr $C$DW$931, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$931, DW_AT_name("bit")
	.dwattr $C$DW$931, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$931, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$931, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("SPIPRI_BITS")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x01)
$C$DW$932	.dwtag  DW_TAG_member
	.dwattr $C$DW$932, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$932, DW_AT_name("rsvd1")
	.dwattr $C$DW$932, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$932, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$932, DW_AT_bit_size(0x04)
	.dwattr $C$DW$932, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$932, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$933	.dwtag  DW_TAG_member
	.dwattr $C$DW$933, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$933, DW_AT_name("FREE")
	.dwattr $C$DW$933, DW_AT_TI_symbol_name("_FREE")
	.dwattr $C$DW$933, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$933, DW_AT_bit_size(0x01)
	.dwattr $C$DW$933, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$933, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$934	.dwtag  DW_TAG_member
	.dwattr $C$DW$934, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$934, DW_AT_name("SOFT")
	.dwattr $C$DW$934, DW_AT_TI_symbol_name("_SOFT")
	.dwattr $C$DW$934, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$934, DW_AT_bit_size(0x01)
	.dwattr $C$DW$934, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$934, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$935	.dwtag  DW_TAG_member
	.dwattr $C$DW$935, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$935, DW_AT_name("rsvd2")
	.dwattr $C$DW$935, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$935, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$935, DW_AT_bit_size(0x01)
	.dwattr $C$DW$935, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$935, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$936	.dwtag  DW_TAG_member
	.dwattr $C$DW$936, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$936, DW_AT_name("rsvd3")
	.dwattr $C$DW$936, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$936, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$936, DW_AT_bit_size(0x09)
	.dwattr $C$DW$936, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$936, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$101, DW_AT_name("SPIPRI_REG")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x01)
$C$DW$937	.dwtag  DW_TAG_member
	.dwattr $C$DW$937, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$937, DW_AT_name("all")
	.dwattr $C$DW$937, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$937, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$937, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$938	.dwtag  DW_TAG_member
	.dwattr $C$DW$938, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$938, DW_AT_name("bit")
	.dwattr $C$DW$938, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$938, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$938, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("SPISTS_BITS")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x01)
$C$DW$939	.dwtag  DW_TAG_member
	.dwattr $C$DW$939, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$939, DW_AT_name("rsvd1")
	.dwattr $C$DW$939, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$939, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$939, DW_AT_bit_size(0x05)
	.dwattr $C$DW$939, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$939, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$940	.dwtag  DW_TAG_member
	.dwattr $C$DW$940, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$940, DW_AT_name("BUFFULL_FLAG")
	.dwattr $C$DW$940, DW_AT_TI_symbol_name("_BUFFULL_FLAG")
	.dwattr $C$DW$940, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$940, DW_AT_bit_size(0x01)
	.dwattr $C$DW$940, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$940, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$941	.dwtag  DW_TAG_member
	.dwattr $C$DW$941, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$941, DW_AT_name("INT_FLAG")
	.dwattr $C$DW$941, DW_AT_TI_symbol_name("_INT_FLAG")
	.dwattr $C$DW$941, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$941, DW_AT_bit_size(0x01)
	.dwattr $C$DW$941, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$941, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$942	.dwtag  DW_TAG_member
	.dwattr $C$DW$942, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$942, DW_AT_name("OVERRUN_FLAG")
	.dwattr $C$DW$942, DW_AT_TI_symbol_name("_OVERRUN_FLAG")
	.dwattr $C$DW$942, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$942, DW_AT_bit_size(0x01)
	.dwattr $C$DW$942, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$942, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$943	.dwtag  DW_TAG_member
	.dwattr $C$DW$943, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$943, DW_AT_name("rsvd2")
	.dwattr $C$DW$943, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$943, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$943, DW_AT_bit_size(0x08)
	.dwattr $C$DW$943, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$943, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102


$C$DW$T$103	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$103, DW_AT_name("SPISTS_REG")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$944	.dwtag  DW_TAG_member
	.dwattr $C$DW$944, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$944, DW_AT_name("all")
	.dwattr $C$DW$944, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$944, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$944, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$945	.dwtag  DW_TAG_member
	.dwattr $C$DW$945, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$945, DW_AT_name("bit")
	.dwattr $C$DW$945, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$945, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$945, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103


$C$DW$T$105	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$105, DW_AT_name("SPI_REGS")
	.dwattr $C$DW$T$105, DW_AT_byte_size(0x10)
$C$DW$946	.dwtag  DW_TAG_member
	.dwattr $C$DW$946, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$946, DW_AT_name("SPICCR")
	.dwattr $C$DW$946, DW_AT_TI_symbol_name("_SPICCR")
	.dwattr $C$DW$946, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$946, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$947	.dwtag  DW_TAG_member
	.dwattr $C$DW$947, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$947, DW_AT_name("SPICTL")
	.dwattr $C$DW$947, DW_AT_TI_symbol_name("_SPICTL")
	.dwattr $C$DW$947, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$947, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$948	.dwtag  DW_TAG_member
	.dwattr $C$DW$948, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$948, DW_AT_name("SPISTS")
	.dwattr $C$DW$948, DW_AT_TI_symbol_name("_SPISTS")
	.dwattr $C$DW$948, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$948, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$949	.dwtag  DW_TAG_member
	.dwattr $C$DW$949, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$949, DW_AT_name("rsvd1")
	.dwattr $C$DW$949, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$949, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$949, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$950	.dwtag  DW_TAG_member
	.dwattr $C$DW$950, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$950, DW_AT_name("SPIBRR")
	.dwattr $C$DW$950, DW_AT_TI_symbol_name("_SPIBRR")
	.dwattr $C$DW$950, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$950, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$951	.dwtag  DW_TAG_member
	.dwattr $C$DW$951, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$951, DW_AT_name("rsvd2")
	.dwattr $C$DW$951, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$951, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$951, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$952	.dwtag  DW_TAG_member
	.dwattr $C$DW$952, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$952, DW_AT_name("SPIRXEMU")
	.dwattr $C$DW$952, DW_AT_TI_symbol_name("_SPIRXEMU")
	.dwattr $C$DW$952, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$952, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$953	.dwtag  DW_TAG_member
	.dwattr $C$DW$953, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$953, DW_AT_name("SPIRXBUF")
	.dwattr $C$DW$953, DW_AT_TI_symbol_name("_SPIRXBUF")
	.dwattr $C$DW$953, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$953, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$954	.dwtag  DW_TAG_member
	.dwattr $C$DW$954, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$954, DW_AT_name("SPITXBUF")
	.dwattr $C$DW$954, DW_AT_TI_symbol_name("_SPITXBUF")
	.dwattr $C$DW$954, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$954, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$955	.dwtag  DW_TAG_member
	.dwattr $C$DW$955, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$955, DW_AT_name("SPIDAT")
	.dwattr $C$DW$955, DW_AT_TI_symbol_name("_SPIDAT")
	.dwattr $C$DW$955, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$955, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$956	.dwtag  DW_TAG_member
	.dwattr $C$DW$956, DW_AT_type(*$C$DW$T$99)
	.dwattr $C$DW$956, DW_AT_name("SPIFFTX")
	.dwattr $C$DW$956, DW_AT_TI_symbol_name("_SPIFFTX")
	.dwattr $C$DW$956, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$956, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$957	.dwtag  DW_TAG_member
	.dwattr $C$DW$957, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$957, DW_AT_name("SPIFFRX")
	.dwattr $C$DW$957, DW_AT_TI_symbol_name("_SPIFFRX")
	.dwattr $C$DW$957, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$957, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$958	.dwtag  DW_TAG_member
	.dwattr $C$DW$958, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$958, DW_AT_name("SPIFFCT")
	.dwattr $C$DW$958, DW_AT_TI_symbol_name("_SPIFFCT")
	.dwattr $C$DW$958, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$958, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$959	.dwtag  DW_TAG_member
	.dwattr $C$DW$959, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$959, DW_AT_name("rsvd3")
	.dwattr $C$DW$959, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$959, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$959, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$960	.dwtag  DW_TAG_member
	.dwattr $C$DW$960, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$960, DW_AT_name("SPIPRI")
	.dwattr $C$DW$960, DW_AT_TI_symbol_name("_SPIPRI")
	.dwattr $C$DW$960, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$960, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$105

$C$DW$961	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$961, DW_AT_type(*$C$DW$T$105)

$C$DW$T$146	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$146, DW_AT_type(*$C$DW$961)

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

$C$DW$T$56	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$56, DW_AT_name("Uint_8")
	.dwattr $C$DW$T$56, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$56, DW_AT_language(DW_LANG_C)


$C$DW$T$180	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$180, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$180, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$180, DW_AT_byte_size(0x0e)
$C$DW$962	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$962, DW_AT_upper_bound(0x0d)

	.dwendtag $C$DW$T$180

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$63	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$63, DW_AT_name("I16")
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$147	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$147, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$147, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$147, DW_AT_language(DW_LANG_C)

$C$DW$T$167	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$167, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$167, DW_AT_type(*$C$DW$T$147)
	.dwattr $C$DW$T$167, DW_AT_language(DW_LANG_C)

$C$DW$T$148	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$148, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$148, DW_AT_type(*$C$DW$T$147)
	.dwattr $C$DW$T$148, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)


$C$DW$T$194	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$194, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$194, DW_AT_language(DW_LANG_C)
$C$DW$963	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$194

$C$DW$964	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$964, DW_AT_type(*$C$DW$T$10)

$C$DW$T$195	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$195, DW_AT_type(*$C$DW$964)


$C$DW$T$196	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$196, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$196, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$196, DW_AT_byte_size(0x03)
$C$DW$965	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$965, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$196


$C$DW$T$197	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$197, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$197, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$197, DW_AT_byte_size(0x100)
$C$DW$966	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$966, DW_AT_upper_bound(0xff)

	.dwendtag $C$DW$T$197


$C$DW$T$198	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$198, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$198, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$198, DW_AT_byte_size(0x600)
$C$DW$967	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$967, DW_AT_upper_bound(0x05)

$C$DW$968	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$968, DW_AT_upper_bound(0xff)

	.dwendtag $C$DW$T$198

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$61	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$61, DW_AT_name("U16")
	.dwattr $C$DW$T$61, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$61, DW_AT_language(DW_LANG_C)


$C$DW$T$213	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$213, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$T$213, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$213, DW_AT_byte_size(0x0f)
$C$DW$969	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$969, DW_AT_upper_bound(0x0e)

	.dwendtag $C$DW$T$213

$C$DW$T$43	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$43, DW_AT_name("Uint16")
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)


$C$DW$T$51	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$T$51, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x08)
$C$DW$970	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$970, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$51


$C$DW$T$104	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$104, DW_AT_byte_size(0x02)
$C$DW$971	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$971, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$104

$C$DW$T$20	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$20, DW_AT_name("Uint_16")
	.dwattr $C$DW$T$20, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$20, DW_AT_language(DW_LANG_C)


$C$DW$T$109	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$109, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$109, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$109, DW_AT_byte_size(0x08)
$C$DW$972	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$972, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$109

$C$DW$T$191	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$191, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$191, DW_AT_address_class(0x20)

$C$DW$973	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$973, DW_AT_type(*$C$DW$T$11)

$C$DW$T$220	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$220, DW_AT_type(*$C$DW$973)


$C$DW$T$221	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$221, DW_AT_type(*$C$DW$T$220)
	.dwattr $C$DW$T$221, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$221, DW_AT_byte_size(0x100)
$C$DW$974	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$974, DW_AT_upper_bound(0xff)

	.dwendtag $C$DW$T$221

$C$DW$975	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$975, DW_AT_type(*$C$DW$T$11)

$C$DW$T$223	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$223, DW_AT_type(*$C$DW$975)


$C$DW$T$224	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$224, DW_AT_type(*$C$DW$T$223)
	.dwattr $C$DW$T$224, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$224, DW_AT_byte_size(0x10)
$C$DW$976	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$976, DW_AT_upper_bound(0x0f)

	.dwendtag $C$DW$T$224


$C$DW$T$226	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$226, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$226, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$226, DW_AT_byte_size(0x02)
$C$DW$977	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$977, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$226

$C$DW$T$62	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$62, DW_AT_name("u16")
	.dwattr $C$DW$T$62, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$62, DW_AT_language(DW_LANG_C)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$25	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$25, DW_AT_name("I32")
	.dwattr $C$DW$T$25, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$25, DW_AT_language(DW_LANG_C)

$C$DW$978	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$978, DW_AT_type(*$C$DW$T$25)

$C$DW$T$232	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$232, DW_AT_type(*$C$DW$978)


$C$DW$T$234	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$234, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$234, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$234, DW_AT_byte_size(0x196)
$C$DW$979	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$979, DW_AT_upper_bound(0xca)

	.dwendtag $C$DW$T$234


$C$DW$T$235	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$235, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$235, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$235, DW_AT_byte_size(0x4c2)
$C$DW$980	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$980, DW_AT_upper_bound(0x02)

$C$DW$981	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$981, DW_AT_upper_bound(0xca)

	.dwendtag $C$DW$T$235

$C$DW$T$59	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$59, DW_AT_name("int_32")
	.dwattr $C$DW$T$59, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$59, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$58	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$58, DW_AT_name("U32")
	.dwattr $C$DW$T$58, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$58, DW_AT_language(DW_LANG_C)

$C$DW$T$45	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$45, DW_AT_name("Uint32")
	.dwattr $C$DW$T$45, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$45, DW_AT_language(DW_LANG_C)

$C$DW$T$57	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$57, DW_AT_name("Uint_32")
	.dwattr $C$DW$T$57, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$57, DW_AT_language(DW_LANG_C)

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

$C$DW$T$60	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$60, DW_AT_name("F32")
	.dwattr $C$DW$T$60, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$60, DW_AT_language(DW_LANG_C)

$C$DW$T$239	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$239, DW_AT_name("f32")
	.dwattr $C$DW$T$239, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$239, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

$C$DW$982	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$982, DW_AT_type(*$C$DW$T$5)

$C$DW$T$163	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$163, DW_AT_type(*$C$DW$982)

$C$DW$T$164	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$164, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$164, DW_AT_address_class(0x20)


$C$DW$T$240	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$240, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$240, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$240, DW_AT_byte_size(0x09)
$C$DW$983	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$983, DW_AT_upper_bound(0x08)

	.dwendtag $C$DW$T$240


$C$DW$T$241	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$241, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$241, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$241, DW_AT_byte_size(0x08)
$C$DW$984	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$984, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$241


$C$DW$T$242	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$242, DW_AT_type(*$C$DW$T$163)
	.dwattr $C$DW$T$242, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$242, DW_AT_byte_size(0x0c)
$C$DW$985	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$985, DW_AT_upper_bound(0x0b)

	.dwendtag $C$DW$T$242

$C$DW$T$172	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$172, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$172, DW_AT_address_class(0x20)


$C$DW$T$243	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$243, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$243, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$243, DW_AT_byte_size(0xc8)
$C$DW$986	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$986, DW_AT_upper_bound(0xc7)

	.dwendtag $C$DW$T$243


$C$DW$T$244	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$244, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$244, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$244, DW_AT_byte_size(0x0c)
$C$DW$987	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$987, DW_AT_upper_bound(0x0b)

	.dwendtag $C$DW$T$244


$C$DW$T$245	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$245, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$245, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$245, DW_AT_byte_size(0x08)
$C$DW$988	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$988, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$245


$C$DW$T$106	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$106, DW_AT_name("cmdMotionStart_bit")
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x01)
$C$DW$989	.dwtag  DW_TAG_member
	.dwattr $C$DW$989, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$989, DW_AT_name("XYZARCON")
	.dwattr $C$DW$989, DW_AT_TI_symbol_name("_XYZARCON")
	.dwattr $C$DW$989, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$989, DW_AT_bit_size(0x01)
	.dwattr $C$DW$989, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$989, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$990	.dwtag  DW_TAG_member
	.dwattr $C$DW$990, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$990, DW_AT_name("XYZLINEON")
	.dwattr $C$DW$990, DW_AT_TI_symbol_name("_XYZLINEON")
	.dwattr $C$DW$990, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$990, DW_AT_bit_size(0x01)
	.dwattr $C$DW$990, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$990, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$991	.dwtag  DW_TAG_member
	.dwattr $C$DW$991, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$991, DW_AT_name("UVWLINEON")
	.dwattr $C$DW$991, DW_AT_TI_symbol_name("_UVWLINEON")
	.dwattr $C$DW$991, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$991, DW_AT_bit_size(0x01)
	.dwattr $C$DW$991, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$991, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$992	.dwtag  DW_TAG_member
	.dwattr $C$DW$992, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$992, DW_AT_name("JKLMLINEON")
	.dwattr $C$DW$992, DW_AT_TI_symbol_name("_JKLMLINEON")
	.dwattr $C$DW$992, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$992, DW_AT_bit_size(0x01)
	.dwattr $C$DW$992, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$992, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$993	.dwtag  DW_TAG_member
	.dwattr $C$DW$993, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$993, DW_AT_name("RESTARTSACC")
	.dwattr $C$DW$993, DW_AT_TI_symbol_name("_RESTARTSACC")
	.dwattr $C$DW$993, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$993, DW_AT_bit_size(0x01)
	.dwattr $C$DW$993, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$993, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$994	.dwtag  DW_TAG_member
	.dwattr $C$DW$994, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$994, DW_AT_name("SELECTSACC")
	.dwattr $C$DW$994, DW_AT_TI_symbol_name("_SELECTSACC")
	.dwattr $C$DW$994, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$994, DW_AT_bit_size(0x01)
	.dwattr $C$DW$994, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$994, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$995	.dwtag  DW_TAG_member
	.dwattr $C$DW$995, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$995, DW_AT_name("ReloadVel")
	.dwattr $C$DW$995, DW_AT_TI_symbol_name("_ReloadVel")
	.dwattr $C$DW$995, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$995, DW_AT_bit_size(0x01)
	.dwattr $C$DW$995, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$995, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$996	.dwtag  DW_TAG_member
	.dwattr $C$DW$996, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$996, DW_AT_name("JKLMCLPOFF")
	.dwattr $C$DW$996, DW_AT_TI_symbol_name("_JKLMCLPOFF")
	.dwattr $C$DW$996, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$996, DW_AT_bit_size(0x01)
	.dwattr $C$DW$996, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$996, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$997	.dwtag  DW_TAG_member
	.dwattr $C$DW$997, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$997, DW_AT_name("rsvd")
	.dwattr $C$DW$997, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$997, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$997, DW_AT_bit_size(0x08)
	.dwattr $C$DW$997, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$997, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$106


$C$DW$T$107	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$107, DW_AT_name("cmdMotionStart_var")
	.dwattr $C$DW$T$107, DW_AT_byte_size(0x01)
$C$DW$998	.dwtag  DW_TAG_member
	.dwattr $C$DW$998, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$998, DW_AT_name("all")
	.dwattr $C$DW$998, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$998, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$998, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$999	.dwtag  DW_TAG_member
	.dwattr $C$DW$999, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$999, DW_AT_name("BIT")
	.dwattr $C$DW$999, DW_AT_TI_symbol_name("_BIT")
	.dwattr $C$DW$999, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$999, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$107


$C$DW$T$108	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$108, DW_AT_name("cmdreg_bit")
	.dwattr $C$DW$T$108, DW_AT_byte_size(0x01)
$C$DW$1000	.dwtag  DW_TAG_member
	.dwattr $C$DW$1000, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1000, DW_AT_name("value")
	.dwattr $C$DW$1000, DW_AT_TI_symbol_name("_value")
	.dwattr $C$DW$1000, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$1000, DW_AT_bit_size(0x07)
	.dwattr $C$DW$1000, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1000, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1001	.dwtag  DW_TAG_member
	.dwattr $C$DW$1001, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1001, DW_AT_name("cmd")
	.dwattr $C$DW$1001, DW_AT_TI_symbol_name("_cmd")
	.dwattr $C$DW$1001, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$1001, DW_AT_bit_size(0x01)
	.dwattr $C$DW$1001, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1001, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1002	.dwtag  DW_TAG_member
	.dwattr $C$DW$1002, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1002, DW_AT_name("reserved")
	.dwattr $C$DW$1002, DW_AT_TI_symbol_name("_reserved")
	.dwattr $C$DW$1002, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$1002, DW_AT_bit_size(0x08)
	.dwattr $C$DW$1002, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1002, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$108


$C$DW$T$110	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$110, DW_AT_name("command_regs")
	.dwattr $C$DW$T$110, DW_AT_byte_size(0x0a)
$C$DW$1003	.dwtag  DW_TAG_member
	.dwattr $C$DW$1003, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$1003, DW_AT_name("data")
	.dwattr $C$DW$1003, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$1003, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1003, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1004	.dwtag  DW_TAG_member
	.dwattr $C$DW$1004, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1004, DW_AT_name("dt")
	.dwattr $C$DW$1004, DW_AT_TI_symbol_name("_dt")
	.dwattr $C$DW$1004, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1004, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$110

$C$DW$T$155	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$155, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$T$155, DW_AT_address_class(0x20)


$C$DW$T$111	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$111, DW_AT_name("command_regs1")
	.dwattr $C$DW$T$111, DW_AT_byte_size(0x0a)
$C$DW$1005	.dwtag  DW_TAG_member
	.dwattr $C$DW$1005, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$1005, DW_AT_name("CmdorOther")
	.dwattr $C$DW$1005, DW_AT_TI_symbol_name("_CmdorOther")
	.dwattr $C$DW$1005, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1005, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1006	.dwtag  DW_TAG_member
	.dwattr $C$DW$1006, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$1006, DW_AT_name("data1")
	.dwattr $C$DW$1006, DW_AT_TI_symbol_name("_data1")
	.dwattr $C$DW$1006, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$1006, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1007	.dwtag  DW_TAG_member
	.dwattr $C$DW$1007, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$1007, DW_AT_name("data2")
	.dwattr $C$DW$1007, DW_AT_TI_symbol_name("_data2")
	.dwattr $C$DW$1007, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$1007, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1008	.dwtag  DW_TAG_member
	.dwattr $C$DW$1008, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1008, DW_AT_name("savepps")
	.dwattr $C$DW$1008, DW_AT_TI_symbol_name("_savepps")
	.dwattr $C$DW$1008, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$1008, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1009	.dwtag  DW_TAG_member
	.dwattr $C$DW$1009, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$1009, DW_AT_name("dt")
	.dwattr $C$DW$1009, DW_AT_TI_symbol_name("_dt")
	.dwattr $C$DW$1009, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$1009, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$111

$C$DW$T$177	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$177, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$T$177, DW_AT_address_class(0x20)


$C$DW$T$112	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$112, DW_AT_name("data32")
	.dwattr $C$DW$T$112, DW_AT_byte_size(0x02)
$C$DW$1010	.dwtag  DW_TAG_member
	.dwattr $C$DW$1010, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$1010, DW_AT_name("all")
	.dwattr $C$DW$1010, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1010, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1010, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1011	.dwtag  DW_TAG_member
	.dwattr $C$DW$1011, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$1011, DW_AT_name("bit")
	.dwattr $C$DW$1011, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1011, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1011, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$112


$C$DW$T$113	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$113, DW_AT_name("data32_BIT_B")
	.dwattr $C$DW$T$113, DW_AT_byte_size(0x02)
$C$DW$1012	.dwtag  DW_TAG_member
	.dwattr $C$DW$1012, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$1012, DW_AT_name("LOWWord")
	.dwattr $C$DW$1012, DW_AT_TI_symbol_name("_LOWWord")
	.dwattr $C$DW$1012, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1012, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1013	.dwtag  DW_TAG_member
	.dwattr $C$DW$1013, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$1013, DW_AT_name("HighWord")
	.dwattr $C$DW$1013, DW_AT_TI_symbol_name("_HighWord")
	.dwattr $C$DW$1013, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$1013, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$113


$C$DW$T$114	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$114, DW_AT_name("dataorcmd_var")
	.dwattr $C$DW$T$114, DW_AT_byte_size(0x01)
$C$DW$1014	.dwtag  DW_TAG_member
	.dwattr $C$DW$1014, DW_AT_type(*$C$DW$T$108)
	.dwattr $C$DW$1014, DW_AT_name("bit")
	.dwattr $C$DW$1014, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$1014, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1014, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1015	.dwtag  DW_TAG_member
	.dwattr $C$DW$1015, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1015, DW_AT_name("error_code")
	.dwattr $C$DW$1015, DW_AT_TI_symbol_name("_error_code")
	.dwattr $C$DW$1015, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1015, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1016	.dwtag  DW_TAG_member
	.dwattr $C$DW$1016, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1016, DW_AT_name("version")
	.dwattr $C$DW$1016, DW_AT_TI_symbol_name("_version")
	.dwattr $C$DW$1016, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1016, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$1017	.dwtag  DW_TAG_member
	.dwattr $C$DW$1017, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$1017, DW_AT_name("all")
	.dwattr $C$DW$1017, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$1017, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$1017, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$114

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

$C$DW$1018	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1018, DW_AT_name("AL")
	.dwattr $C$DW$1018, DW_AT_location[DW_OP_reg0]

$C$DW$1019	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1019, DW_AT_name("AH")
	.dwattr $C$DW$1019, DW_AT_location[DW_OP_reg1]

$C$DW$1020	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1020, DW_AT_name("PL")
	.dwattr $C$DW$1020, DW_AT_location[DW_OP_reg2]

$C$DW$1021	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1021, DW_AT_name("PH")
	.dwattr $C$DW$1021, DW_AT_location[DW_OP_reg3]

$C$DW$1022	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1022, DW_AT_name("SP")
	.dwattr $C$DW$1022, DW_AT_location[DW_OP_reg20]

$C$DW$1023	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1023, DW_AT_name("XT")
	.dwattr $C$DW$1023, DW_AT_location[DW_OP_reg21]

$C$DW$1024	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1024, DW_AT_name("T")
	.dwattr $C$DW$1024, DW_AT_location[DW_OP_reg22]

$C$DW$1025	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1025, DW_AT_name("ST0")
	.dwattr $C$DW$1025, DW_AT_location[DW_OP_reg23]

$C$DW$1026	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1026, DW_AT_name("ST1")
	.dwattr $C$DW$1026, DW_AT_location[DW_OP_reg24]

$C$DW$1027	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1027, DW_AT_name("PC")
	.dwattr $C$DW$1027, DW_AT_location[DW_OP_reg25]

$C$DW$1028	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1028, DW_AT_name("RPC")
	.dwattr $C$DW$1028, DW_AT_location[DW_OP_reg26]

$C$DW$1029	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1029, DW_AT_name("FP")
	.dwattr $C$DW$1029, DW_AT_location[DW_OP_reg28]

$C$DW$1030	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1030, DW_AT_name("DP")
	.dwattr $C$DW$1030, DW_AT_location[DW_OP_reg29]

$C$DW$1031	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1031, DW_AT_name("SXM")
	.dwattr $C$DW$1031, DW_AT_location[DW_OP_reg30]

$C$DW$1032	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1032, DW_AT_name("PM")
	.dwattr $C$DW$1032, DW_AT_location[DW_OP_reg31]

$C$DW$1033	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1033, DW_AT_name("OVM")
	.dwattr $C$DW$1033, DW_AT_location[DW_OP_regx 0x20]

$C$DW$1034	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1034, DW_AT_name("PAGE0")
	.dwattr $C$DW$1034, DW_AT_location[DW_OP_regx 0x21]

$C$DW$1035	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1035, DW_AT_name("AMODE")
	.dwattr $C$DW$1035, DW_AT_location[DW_OP_regx 0x22]

$C$DW$1036	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1036, DW_AT_name("INTM")
	.dwattr $C$DW$1036, DW_AT_location[DW_OP_regx 0x23]

$C$DW$1037	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1037, DW_AT_name("IFR")
	.dwattr $C$DW$1037, DW_AT_location[DW_OP_regx 0x24]

$C$DW$1038	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1038, DW_AT_name("IER")
	.dwattr $C$DW$1038, DW_AT_location[DW_OP_regx 0x25]

$C$DW$1039	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1039, DW_AT_name("V")
	.dwattr $C$DW$1039, DW_AT_location[DW_OP_regx 0x26]

$C$DW$1040	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1040, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$1040, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$1041	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1041, DW_AT_name("VOL")
	.dwattr $C$DW$1041, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$1042	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1042, DW_AT_name("AR0")
	.dwattr $C$DW$1042, DW_AT_location[DW_OP_reg4]

$C$DW$1043	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1043, DW_AT_name("XAR0")
	.dwattr $C$DW$1043, DW_AT_location[DW_OP_reg5]

$C$DW$1044	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1044, DW_AT_name("AR1")
	.dwattr $C$DW$1044, DW_AT_location[DW_OP_reg6]

$C$DW$1045	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1045, DW_AT_name("XAR1")
	.dwattr $C$DW$1045, DW_AT_location[DW_OP_reg7]

$C$DW$1046	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1046, DW_AT_name("AR2")
	.dwattr $C$DW$1046, DW_AT_location[DW_OP_reg8]

$C$DW$1047	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1047, DW_AT_name("XAR2")
	.dwattr $C$DW$1047, DW_AT_location[DW_OP_reg9]

$C$DW$1048	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1048, DW_AT_name("AR3")
	.dwattr $C$DW$1048, DW_AT_location[DW_OP_reg10]

$C$DW$1049	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1049, DW_AT_name("XAR3")
	.dwattr $C$DW$1049, DW_AT_location[DW_OP_reg11]

$C$DW$1050	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1050, DW_AT_name("AR4")
	.dwattr $C$DW$1050, DW_AT_location[DW_OP_reg12]

$C$DW$1051	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1051, DW_AT_name("XAR4")
	.dwattr $C$DW$1051, DW_AT_location[DW_OP_reg13]

$C$DW$1052	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1052, DW_AT_name("AR5")
	.dwattr $C$DW$1052, DW_AT_location[DW_OP_reg14]

$C$DW$1053	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1053, DW_AT_name("XAR5")
	.dwattr $C$DW$1053, DW_AT_location[DW_OP_reg15]

$C$DW$1054	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1054, DW_AT_name("AR6")
	.dwattr $C$DW$1054, DW_AT_location[DW_OP_reg16]

$C$DW$1055	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1055, DW_AT_name("XAR6")
	.dwattr $C$DW$1055, DW_AT_location[DW_OP_reg17]

$C$DW$1056	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1056, DW_AT_name("AR7")
	.dwattr $C$DW$1056, DW_AT_location[DW_OP_reg18]

$C$DW$1057	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1057, DW_AT_name("XAR7")
	.dwattr $C$DW$1057, DW_AT_location[DW_OP_reg19]

$C$DW$1058	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1058, DW_AT_name("R0HL")
	.dwattr $C$DW$1058, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$1059	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1059, DW_AT_name("R0H")
	.dwattr $C$DW$1059, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$1060	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1060, DW_AT_name("R1HL")
	.dwattr $C$DW$1060, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$1061	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1061, DW_AT_name("R1H")
	.dwattr $C$DW$1061, DW_AT_location[DW_OP_regx 0x30]

$C$DW$1062	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1062, DW_AT_name("R2HL")
	.dwattr $C$DW$1062, DW_AT_location[DW_OP_regx 0x33]

$C$DW$1063	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1063, DW_AT_name("R2H")
	.dwattr $C$DW$1063, DW_AT_location[DW_OP_regx 0x34]

$C$DW$1064	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1064, DW_AT_name("R3HL")
	.dwattr $C$DW$1064, DW_AT_location[DW_OP_regx 0x37]

$C$DW$1065	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1065, DW_AT_name("R3H")
	.dwattr $C$DW$1065, DW_AT_location[DW_OP_regx 0x38]

$C$DW$1066	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1066, DW_AT_name("R4HL")
	.dwattr $C$DW$1066, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$1067	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1067, DW_AT_name("R4H")
	.dwattr $C$DW$1067, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$1068	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1068, DW_AT_name("R5HL")
	.dwattr $C$DW$1068, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$1069	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1069, DW_AT_name("R5H")
	.dwattr $C$DW$1069, DW_AT_location[DW_OP_regx 0x40]

$C$DW$1070	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1070, DW_AT_name("R6HL")
	.dwattr $C$DW$1070, DW_AT_location[DW_OP_regx 0x43]

$C$DW$1071	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1071, DW_AT_name("R6H")
	.dwattr $C$DW$1071, DW_AT_location[DW_OP_regx 0x44]

$C$DW$1072	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1072, DW_AT_name("R7HL")
	.dwattr $C$DW$1072, DW_AT_location[DW_OP_regx 0x47]

$C$DW$1073	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1073, DW_AT_name("R7H")
	.dwattr $C$DW$1073, DW_AT_location[DW_OP_regx 0x48]

$C$DW$1074	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1074, DW_AT_name("RBL")
	.dwattr $C$DW$1074, DW_AT_location[DW_OP_regx 0x49]

$C$DW$1075	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1075, DW_AT_name("RB")
	.dwattr $C$DW$1075, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$1076	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1076, DW_AT_name("STFL")
	.dwattr $C$DW$1076, DW_AT_location[DW_OP_regx 0x27]

$C$DW$1077	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1077, DW_AT_name("STF")
	.dwattr $C$DW$1077, DW_AT_location[DW_OP_regx 0x28]

$C$DW$1078	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$1078, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$1078, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

