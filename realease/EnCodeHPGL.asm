;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:43 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_GetCharTimer+0,32
	.bits	0,16			; _GetCharTimer @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bCharscan+0,32
	.bits	0,16			; _bCharscan @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_NumDispps+0,32
	.bits	100,16			; _NumDispps @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_SerNum+0,32
	.bits	0,16			; _SerNum @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_NumCnt+0,32
	.bits	5,16			; _NumCnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_MinDistance+0,32
	.bits	4,16			; _MinDistance @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_LastCommand+0,32
	.bits	0,16			; _LastCommand @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_LastCharater+0,32
	.bits	0,16			; _LastCharater @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_m_bComma+0,32
	.bits	0,16			; _m_bComma @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_TableDirect+0,32
	.xfloat	$strtod("0x0p+0")		; _TableDirect @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_YScalingDen+0,32
	.bits	40,32			; _YScalingDen @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_HpglUnit+0,32
	.xfloat	$strtod("0x1.99999ap-6")		; _HpglUnit @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_charscanf+0,32
	.xfloat	$strtod("0x1p+0")		; _charscanf @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_HpglCircleCtrWord+0,32
	.bits	0,32			; _HpglCircleCtrWord @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_TableOffsetx+0,32
	.bits	0,32			; _TableOffsetx @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_TableOffsety+0,32
	.bits	0,32			; _TableOffsety @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Hpgl_PLX+0,32
	.bits	0,32			; _Hpgl_PLX @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_XScalingNum+0,32
	.bits	40,32			; _XScalingNum @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_YScalingNum+0,32
	.bits	40,32			; _YScalingNum @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_XScalingDen+0,32
	.bits	40,32			; _XScalingDen @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_Hpgl_PLY+0,32
	.bits	0,32			; _Hpgl_PLY @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("intDataToExpand")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_intDataToExpand")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$64)

$C$DW$3	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$3, DW_AT_type(*$C$DW$T$63)

	.dwendtag $C$DW$1


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("ClrAllMotionCode")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_ClrAllMotionCode")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
	.dwendtag $C$DW$4

$C$DW$5	.dwtag  DW_TAG_variable
	.dwattr $C$DW$5, DW_AT_name("bAutoHigh")
	.dwattr $C$DW$5, DW_AT_TI_symbol_name("_bAutoHigh")
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$5, DW_AT_declaration
	.dwattr $C$DW$5, DW_AT_external


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("SetTransmaterialVel")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_SetTransmaterialVel")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$10)

	.dwendtag $C$DW$6


$C$DW$8	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$8, DW_AT_name("Curve_pQ_ini")
	.dwattr $C$DW$8, DW_AT_TI_symbol_name("_Curve_pQ_ini")
	.dwattr $C$DW$8, DW_AT_declaration
	.dwattr $C$DW$8, DW_AT_external
$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$52)

	.dwendtag $C$DW$8


$C$DW$10	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$10, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$10, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$10, DW_AT_declaration
	.dwattr $C$DW$10, DW_AT_external
$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$54)

	.dwendtag $C$DW$10


$C$DW$12	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$12, DW_AT_name("DelHpglEncode")
	.dwattr $C$DW$12, DW_AT_TI_symbol_name("_DelHpglEncode")
	.dwattr $C$DW$12, DW_AT_declaration
	.dwattr $C$DW$12, DW_AT_external
	.dwendtag $C$DW$12


$C$DW$13	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$13, DW_AT_name("ClearLastCutFile")
	.dwattr $C$DW$13, DW_AT_TI_symbol_name("_ClearLastCutFile")
	.dwattr $C$DW$13, DW_AT_declaration
	.dwattr $C$DW$13, DW_AT_external
	.dwendtag $C$DW$13


$C$DW$14	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$14, DW_AT_name("IniFileSpace")
	.dwattr $C$DW$14, DW_AT_TI_symbol_name("_IniFileSpace")
	.dwattr $C$DW$14, DW_AT_declaration
	.dwattr $C$DW$14, DW_AT_external
	.dwendtag $C$DW$14


$C$DW$15	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$15, DW_AT_name("ClearPausePointA")
	.dwattr $C$DW$15, DW_AT_TI_symbol_name("_ClearPausePointA")
	.dwattr $C$DW$15, DW_AT_declaration
	.dwattr $C$DW$15, DW_AT_external
	.dwendtag $C$DW$15


$C$DW$16	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$16, DW_AT_name("ClrAllPausline")
	.dwattr $C$DW$16, DW_AT_TI_symbol_name("_ClrAllPausline")
	.dwattr $C$DW$16, DW_AT_declaration
	.dwattr $C$DW$16, DW_AT_external
	.dwendtag $C$DW$16

$C$DW$17	.dwtag  DW_TAG_variable
	.dwattr $C$DW$17, DW_AT_name("bScanx")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_bScanx")
	.dwattr $C$DW$17, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external

$C$DW$18	.dwtag  DW_TAG_variable
	.dwattr $C$DW$18, DW_AT_name("endcc")
	.dwattr $C$DW$18, DW_AT_TI_symbol_name("_endcc")
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$18, DW_AT_declaration
	.dwattr $C$DW$18, DW_AT_external

	.global	_ChgUnitEnable
_ChgUnitEnable:	.usect	".ebss",1,1,0
$C$DW$19	.dwtag  DW_TAG_variable
	.dwattr $C$DW$19, DW_AT_name("ChgUnitEnable")
	.dwattr $C$DW$19, DW_AT_TI_symbol_name("_ChgUnitEnable")
	.dwattr $C$DW$19, DW_AT_location[DW_OP_addr _ChgUnitEnable]
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$19, DW_AT_external

	.global	_bLastFileFinished
_bLastFileFinished:	.usect	".ebss",1,1,0
$C$DW$20	.dwtag  DW_TAG_variable
	.dwattr $C$DW$20, DW_AT_name("bLastFileFinished")
	.dwattr $C$DW$20, DW_AT_TI_symbol_name("_bLastFileFinished")
	.dwattr $C$DW$20, DW_AT_location[DW_OP_addr _bLastFileFinished]
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$20, DW_AT_external

$C$DW$21	.dwtag  DW_TAG_variable
	.dwattr $C$DW$21, DW_AT_name("bFilehigh")
	.dwattr $C$DW$21, DW_AT_TI_symbol_name("_bFilehigh")
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$21, DW_AT_declaration
	.dwattr $C$DW$21, DW_AT_external

$C$DW$22	.dwtag  DW_TAG_variable
	.dwattr $C$DW$22, DW_AT_name("bFileCut")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_bFileCut")
	.dwattr $C$DW$22, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external

$C$DW$23	.dwtag  DW_TAG_variable
	.dwattr $C$DW$23, DW_AT_name("bZipFileReceive")
	.dwattr $C$DW$23, DW_AT_TI_symbol_name("_bZipFileReceive")
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$23, DW_AT_declaration
	.dwattr $C$DW$23, DW_AT_external

	.global	_GetCharTimer
_GetCharTimer:	.usect	".ebss",1,1,0
$C$DW$24	.dwtag  DW_TAG_variable
	.dwattr $C$DW$24, DW_AT_name("GetCharTimer")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_GetCharTimer")
	.dwattr $C$DW$24, DW_AT_location[DW_OP_addr _GetCharTimer]
	.dwattr $C$DW$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$24, DW_AT_external

	.global	_bCharscan
_bCharscan:	.usect	".ebss",1,1,0
$C$DW$25	.dwtag  DW_TAG_variable
	.dwattr $C$DW$25, DW_AT_name("bCharscan")
	.dwattr $C$DW$25, DW_AT_TI_symbol_name("_bCharscan")
	.dwattr $C$DW$25, DW_AT_location[DW_OP_addr _bCharscan]
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$25, DW_AT_external

	.global	_NumDispps
_NumDispps:	.usect	".ebss",1,1,0
$C$DW$26	.dwtag  DW_TAG_variable
	.dwattr $C$DW$26, DW_AT_name("NumDispps")
	.dwattr $C$DW$26, DW_AT_TI_symbol_name("_NumDispps")
	.dwattr $C$DW$26, DW_AT_location[DW_OP_addr _NumDispps]
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$26, DW_AT_external

	.global	_SerNum
_SerNum:	.usect	".ebss",1,1,0
$C$DW$27	.dwtag  DW_TAG_variable
	.dwattr $C$DW$27, DW_AT_name("SerNum")
	.dwattr $C$DW$27, DW_AT_TI_symbol_name("_SerNum")
	.dwattr $C$DW$27, DW_AT_location[DW_OP_addr _SerNum]
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$27, DW_AT_external

	.global	_NumCnt
_NumCnt:	.usect	".ebss",1,1,0
$C$DW$28	.dwtag  DW_TAG_variable
	.dwattr $C$DW$28, DW_AT_name("NumCnt")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_NumCnt")
	.dwattr $C$DW$28, DW_AT_location[DW_OP_addr _NumCnt]
	.dwattr $C$DW$28, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$28, DW_AT_external

	.global	_bNeedCutData
_bNeedCutData:	.usect	".ebss",1,1,0
$C$DW$29	.dwtag  DW_TAG_variable
	.dwattr $C$DW$29, DW_AT_name("bNeedCutData")
	.dwattr $C$DW$29, DW_AT_TI_symbol_name("_bNeedCutData")
	.dwattr $C$DW$29, DW_AT_location[DW_OP_addr _bNeedCutData]
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$29, DW_AT_external

	.global	_PageNo
_PageNo:	.usect	".ebss",1,1,0
$C$DW$30	.dwtag  DW_TAG_variable
	.dwattr $C$DW$30, DW_AT_name("PageNo")
	.dwattr $C$DW$30, DW_AT_TI_symbol_name("_PageNo")
	.dwattr $C$DW$30, DW_AT_location[DW_OP_addr _PageNo]
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$30, DW_AT_external

	.global	_MinDistance
_MinDistance:	.usect	".ebss",1,1,0
$C$DW$31	.dwtag  DW_TAG_variable
	.dwattr $C$DW$31, DW_AT_name("MinDistance")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_MinDistance")
	.dwattr $C$DW$31, DW_AT_location[DW_OP_addr _MinDistance]
	.dwattr $C$DW$31, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$31, DW_AT_external

	.global	_LastCommand
_LastCommand:	.usect	".ebss",1,1,0
$C$DW$32	.dwtag  DW_TAG_variable
	.dwattr $C$DW$32, DW_AT_name("LastCommand")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_LastCommand")
	.dwattr $C$DW$32, DW_AT_location[DW_OP_addr _LastCommand]
	.dwattr $C$DW$32, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$32, DW_AT_external

	.global	_LastCharater
_LastCharater:	.usect	".ebss",1,1,0
$C$DW$33	.dwtag  DW_TAG_variable
	.dwattr $C$DW$33, DW_AT_name("LastCharater")
	.dwattr $C$DW$33, DW_AT_TI_symbol_name("_LastCharater")
	.dwattr $C$DW$33, DW_AT_location[DW_OP_addr _LastCharater]
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$33, DW_AT_external

	.global	_m_bComma
_m_bComma:	.usect	".ebss",1,1,0
$C$DW$34	.dwtag  DW_TAG_variable
	.dwattr $C$DW$34, DW_AT_name("m_bComma")
	.dwattr $C$DW$34, DW_AT_TI_symbol_name("_m_bComma")
	.dwattr $C$DW$34, DW_AT_location[DW_OP_addr _m_bComma]
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$34, DW_AT_external


$C$DW$35	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$35, DW_AT_name("IsNextF_PD")
	.dwattr $C$DW$35, DW_AT_TI_symbol_name("_IsNextF_PD")
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$35, DW_AT_declaration
	.dwattr $C$DW$35, DW_AT_external
	.dwendtag $C$DW$35


$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("GetCharFromBuff")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_GetCharFromBuff")
	.dwattr $C$DW$36, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external
$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$78)

	.dwendtag $C$DW$36


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("IsNextF_PH")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_IsNextF_PH")
	.dwattr $C$DW$38, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$39, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
	.dwendtag $C$DW$39


$C$DW$40	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$40, DW_AT_name("GetCharFromBuff_Q")
	.dwattr $C$DW$40, DW_AT_TI_symbol_name("_GetCharFromBuff_Q")
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$40, DW_AT_declaration
	.dwattr $C$DW$40, DW_AT_external
$C$DW$41	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$78)

	.dwendtag $C$DW$40

	.global	_TableDirect
_TableDirect:	.usect	".ebss",2,1,1
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("TableDirect")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_TableDirect")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _TableDirect]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$42, DW_AT_external

	.global	_YScalingDen
_YScalingDen:	.usect	".ebss",2,1,1
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("YScalingDen")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_YScalingDen")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _YScalingDen]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$43, DW_AT_external

	.global	_HpglUnit
_HpglUnit:	.usect	".ebss",2,1,1
$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("HpglUnit")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_HpglUnit")
	.dwattr $C$DW$44, DW_AT_location[DW_OP_addr _HpglUnit]
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$44, DW_AT_external

$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("PL_Y")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_PL_Y")
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$45, DW_AT_declaration
	.dwattr $C$DW$45, DW_AT_external

	.global	_charscanf
_charscanf:	.usect	".ebss",2,1,1
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("charscanf")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_charscanf")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _charscanf]
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$46, DW_AT_external

	.global	_HpglCircleCtrWord
_HpglCircleCtrWord:	.usect	".ebss",2,1,1
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("HpglCircleCtrWord")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_HpglCircleCtrWord")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _HpglCircleCtrWord]
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$47, DW_AT_external

$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("PL_X")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_PL_X")
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$48, DW_AT_declaration
	.dwattr $C$DW$48, DW_AT_external

	.global	_TableOffsetx
_TableOffsetx:	.usect	".ebss",2,1,1
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("TableOffsetx")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_TableOffsetx")
	.dwattr $C$DW$49, DW_AT_location[DW_OP_addr _TableOffsetx]
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$49, DW_AT_external

	.global	_TableOffsety
_TableOffsety:	.usect	".ebss",2,1,1
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("TableOffsety")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_TableOffsety")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_addr _TableOffsety]
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$50, DW_AT_external

	.global	_Hpgl_PLX
_Hpgl_PLX:	.usect	".ebss",2,1,1
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("Hpgl_PLX")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_Hpgl_PLX")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_addr _Hpgl_PLX]
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$51, DW_AT_external


$C$DW$52	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$52, DW_AT_name("labs")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_labs")
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$52, DW_AT_declaration
	.dwattr $C$DW$52, DW_AT_external
$C$DW$53	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$12)

	.dwendtag $C$DW$52


$C$DW$54	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$54, DW_AT_name("cos")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_cos")
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$54, DW_AT_declaration
	.dwattr $C$DW$54, DW_AT_external
$C$DW$55	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$54


$C$DW$56	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$56, DW_AT_name("fabs")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_fabs")
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$56, DW_AT_declaration
	.dwattr $C$DW$56, DW_AT_external
$C$DW$57	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$56

$C$DW$58	.dwtag  DW_TAG_variable
	.dwattr $C$DW$58, DW_AT_name("DataHead")
	.dwattr $C$DW$58, DW_AT_TI_symbol_name("_DataHead")
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$58, DW_AT_declaration
	.dwattr $C$DW$58, DW_AT_external


$C$DW$59	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$59, DW_AT_name("sin")
	.dwattr $C$DW$59, DW_AT_TI_symbol_name("_sin")
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$59, DW_AT_declaration
	.dwattr $C$DW$59, DW_AT_external
$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$59

	.global	_XScalingNum
_XScalingNum:	.usect	".ebss",2,1,1
$C$DW$61	.dwtag  DW_TAG_variable
	.dwattr $C$DW$61, DW_AT_name("XScalingNum")
	.dwattr $C$DW$61, DW_AT_TI_symbol_name("_XScalingNum")
	.dwattr $C$DW$61, DW_AT_location[DW_OP_addr _XScalingNum]
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$61, DW_AT_external

$C$DW$62	.dwtag  DW_TAG_variable
	.dwattr $C$DW$62, DW_AT_name("Precision")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_Precision")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external

	.global	_YScalingNum
_YScalingNum:	.usect	".ebss",2,1,1
$C$DW$63	.dwtag  DW_TAG_variable
	.dwattr $C$DW$63, DW_AT_name("YScalingNum")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_YScalingNum")
	.dwattr $C$DW$63, DW_AT_location[DW_OP_addr _YScalingNum]
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$63, DW_AT_external

	.global	_XScalingDen
_XScalingDen:	.usect	".ebss",2,1,1
$C$DW$64	.dwtag  DW_TAG_variable
	.dwattr $C$DW$64, DW_AT_name("XScalingDen")
	.dwattr $C$DW$64, DW_AT_TI_symbol_name("_XScalingDen")
	.dwattr $C$DW$64, DW_AT_location[DW_OP_addr _XScalingDen]
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$64, DW_AT_external


$C$DW$65	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$65, DW_AT_name("tan")
	.dwattr $C$DW$65, DW_AT_TI_symbol_name("_tan")
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$65, DW_AT_declaration
	.dwattr $C$DW$65, DW_AT_external
$C$DW$66	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$66, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$65

	.global	_Hpgl_PLY
_Hpgl_PLY:	.usect	".ebss",2,1,1
$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("Hpgl_PLY")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_Hpgl_PLY")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_addr _Hpgl_PLY]
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$67, DW_AT_external


$C$DW$68	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$68, DW_AT_name("GetFileRemLen")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_GetFileRemLen")
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$68, DW_AT_declaration
	.dwattr $C$DW$68, DW_AT_external
	.dwendtag $C$DW$68


$C$DW$69	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$69, DW_AT_name("sqrt")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_sqrt")
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$17)
	.dwattr $C$DW$69, DW_AT_declaration
	.dwattr $C$DW$69, DW_AT_external
$C$DW$70	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$17)

	.dwendtag $C$DW$69


$C$DW$71	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$71, DW_AT_name("GetLineDirection")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_GetLineDirection")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external
$C$DW$72	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$115)

$C$DW$73	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$115)

$C$DW$74	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$115)

$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$115)

	.dwendtag $C$DW$71

$C$DW$76	.dwtag  DW_TAG_variable
	.dwattr $C$DW$76, DW_AT_name("Curve_pQ_v")
	.dwattr $C$DW$76, DW_AT_TI_symbol_name("_Curve_pQ_v")
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$76, DW_AT_declaration
	.dwattr $C$DW$76, DW_AT_external

	.global	_F_PFPos
_F_PFPos:	.usect	".ebss",42,1,1
$C$DW$77	.dwtag  DW_TAG_variable
	.dwattr $C$DW$77, DW_AT_name("F_PFPos")
	.dwattr $C$DW$77, DW_AT_TI_symbol_name("_F_PFPos")
	.dwattr $C$DW$77, DW_AT_location[DW_OP_addr _F_PFPos]
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$77, DW_AT_external

$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("Hpglpos1")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_Hpglpos1")
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$78, DW_AT_declaration
	.dwattr $C$DW$78, DW_AT_external

$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("Hpglpos")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_Hpglpos")
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$79, DW_AT_declaration
	.dwattr $C$DW$79, DW_AT_external

$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("m_Para")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_m_Para")
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$48)
	.dwattr $C$DW$80, DW_AT_declaration
	.dwattr $C$DW$80, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\211082 
	.sect	".text"
	.clink
	.global	_ClrHpglPos_A

$C$DW$81	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$81, DW_AT_name("ClrHpglPos_A")
	.dwattr $C$DW$81, DW_AT_low_pc(_ClrHpglPos_A)
	.dwattr $C$DW$81, DW_AT_high_pc(0x00)
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_ClrHpglPos_A")
	.dwattr $C$DW$81, DW_AT_external
	.dwattr $C$DW$81, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$81, DW_AT_TI_begin_line(0x68)
	.dwattr $C$DW$81, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$81, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 105,column 1,is_stmt,address _ClrHpglPos_A,isa 0

	.dwfde $C$DW$CIE, _ClrHpglPos_A
$C$DW$82	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$82, DW_AT_name("LinePos")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_LinePos")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$82, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 104 | void ClrHpglPos_A(HpglLine *LinePos)                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClrHpglPos_A                 FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_ClrHpglPos_A:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("LinePos")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_LinePos")
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$83, DW_AT_location[DW_OP_breg20 -2]

        MOVL      *-SP[2],XAR4          ; [CPU_] |105| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 106,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 106 | (*LinePos).nCommandID = F_PU;    //F_START;             //重置开始�
;     | ��志                                                                  
;----------------------------------------------------------------------
        MOVB      *+XAR4[0],#7,UNC      ; [CPU_] |106| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 107 | (*LinePos).Pos.LyPos=0;                 //重置座标                 
;----------------------------------------------------------------------
        MOVB      XAR6,#0               ; [CPU_] |107| 
        MOVB      ACC,#10               ; [CPU_] |107| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |107| 
        MOVL      XAR4,ACC              ; [CPU_] |107| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |107| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 108,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 108 | (*LinePos).Pos.LxPos=0;                                                
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |108| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |108| 
        MOVL      XAR4,ACC              ; [CPU_] |108| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |108| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 109,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 109 | (*LinePos).SpNum=0;                                                    
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |109| 
        MOV       *+XAR4[1],#0          ; [CPU_] |109| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 110 | (*LinePos).lastPos = (*LinePos).Pos;                                   
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |110| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |110| 
        MOVL      XAR7,ACC              ; [CPU_] |110| 
        MOVB      ACC,#4                ; [CPU_] |110| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |110| 
        MOVL      XAR4,ACC              ; [CPU_] |110| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |110| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 111,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 111 | (*LinePos).centerx = 0.0;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |111| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |111| 
        MOVL      XAR4,ACC              ; [CPU_] |111| 
        ZERO      R0H                   ; [CPU_] |111| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |111| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 112,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | (*LinePos).centery = 0.0;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |112| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |112| 
        MOVL      XAR4,ACC              ; [CPU_] |112| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |112| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 113,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | (*LinePos).TuDu = 0;                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |113| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |113| 
        MOVL      XAR4,ACC              ; [CPU_] |113| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 114,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | (*LinePos).Arcangle0 = 0.0;                                            
;----------------------------------------------------------------------
        MOVB      ACC,#30               ; [CPU_] |114| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |114| 
        MOVL      XAR4,ACC              ; [CPU_] |114| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 115,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | (*LinePos).arcs = 0.0;                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#28               ; [CPU_] |115| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |115| 
        MOVL      XAR4,ACC              ; [CPU_] |115| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |115| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 116,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 116 | (*LinePos).angle0 = 0.0;                                               
;----------------------------------------------------------------------
        MOVB      ACC,#12               ; [CPU_] |116| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |116| 
        MOVL      XAR4,ACC              ; [CPU_] |116| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |116| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 117,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 117 | (*LinePos).anglet = 0.0;                                               
;----------------------------------------------------------------------
        MOVB      ACC,#14               ; [CPU_] |117| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |117| 
        MOVL      XAR4,ACC              ; [CPU_] |117| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |117| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 118 | (*LinePos).angle = 0.0;                                                
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |118| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |118| 
        MOVL      XAR4,ACC              ; [CPU_] |118| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |118| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 119,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 119 | (*LinePos).Pointvel = 0.0;  //终点速度,计算速度前的值为len 
;----------------------------------------------------------------------
        MOVB      ACC,#32               ; [CPU_] |119| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |119| 
        MOVL      XAR4,ACC              ; [CPU_] |119| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |119| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 120,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 120 | (*LinePos).r = 0.0;                                                    
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |120| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |120| 
        MOVL      XAR4,ACC              ; [CPU_] |120| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |120| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 121 | (*LinePos).vel = 0.0;                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#34               ; [CPU_] |121| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |121| 
        MOVL      XAR4,ACC              ; [CPU_] |121| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |121| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 122,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 122 | (*LinePos).laserPwr = 0;                                               
;----------------------------------------------------------------------
        MOVB      ACC,#39               ; [CPU_] |122| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |122| 
        MOVL      XAR4,ACC              ; [CPU_] |122| 
        MOV       *+XAR4[0],#0          ; [CPU_] |122| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 123,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 123 | (*LinePos).bSacc = 0;                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#38               ; [CPU_] |123| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |123| 
        MOVL      XAR4,ACC              ; [CPU_] |123| 
        MOV       *+XAR4[0],#0          ; [CPU_] |123| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 124,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$84	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$84, DW_AT_low_pc(0x00)
	.dwattr $C$DW$84, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$81, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$81, DW_AT_TI_end_line(0x7c)
	.dwattr $C$DW$81, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$81

	.sect	".text"
	.clink
	.global	_ClrHpglPos

$C$DW$85	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$85, DW_AT_name("ClrHpglPos")
	.dwattr $C$DW$85, DW_AT_low_pc(_ClrHpglPos)
	.dwattr $C$DW$85, DW_AT_high_pc(0x00)
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_ClrHpglPos")
	.dwattr $C$DW$85, DW_AT_external
	.dwattr $C$DW$85, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$85, DW_AT_TI_begin_line(0x7d)
	.dwattr $C$DW$85, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$85, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 126,column 1,is_stmt,address _ClrHpglPos,isa 0

	.dwfde $C$DW$CIE, _ClrHpglPos
;----------------------------------------------------------------------
; 125 | void ClrHpglPos(void) //初始化解码文件起始线                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClrHpglPos                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClrHpglPos:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 127,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | ClrHpglPos_A(&Hpglpos);                                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_Hpglpos        ; [CPU_U] |127| 
$C$DW$86	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$86, DW_AT_low_pc(0x00)
	.dwattr $C$DW$86, DW_AT_name("_ClrHpglPos_A")
	.dwattr $C$DW$86, DW_AT_TI_call

        LCR       #_ClrHpglPos_A        ; [CPU_] |127| 
        ; call occurs [#_ClrHpglPos_A] ; [] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 128,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 128 | ClrHpglPos_A(&Hpglpos1);                                               
;----------------------------------------------------------------------
        MOVL      XAR4,#_Hpglpos1       ; [CPU_U] |128| 
$C$DW$87	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$87, DW_AT_low_pc(0x00)
	.dwattr $C$DW$87, DW_AT_name("_ClrHpglPos_A")
	.dwattr $C$DW$87, DW_AT_TI_call

        LCR       #_ClrHpglPos_A        ; [CPU_] |128| 
        ; call occurs [#_ClrHpglPos_A] ; [] |128| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 129,column 1,is_stmt,isa 0
$C$DW$88	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$88, DW_AT_low_pc(0x00)
	.dwattr $C$DW$88, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$85, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$85, DW_AT_TI_end_line(0x81)
	.dwattr $C$DW$85, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$85

	.sect	".text"
	.clink
	.global	_HpglPowerUpIni

$C$DW$89	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$89, DW_AT_name("HpglPowerUpIni")
	.dwattr $C$DW$89, DW_AT_low_pc(_HpglPowerUpIni)
	.dwattr $C$DW$89, DW_AT_high_pc(0x00)
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_HpglPowerUpIni")
	.dwattr $C$DW$89, DW_AT_external
	.dwattr $C$DW$89, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$89, DW_AT_TI_begin_line(0x92)
	.dwattr $C$DW$89, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$89, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 147,column 1,is_stmt,address _HpglPowerUpIni,isa 0

	.dwfde $C$DW$CIE, _HpglPowerUpIni
;----------------------------------------------------------------------
; 146 | void HpglPowerUpIni(void) // 上电初始                              
; 148 | int i;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HpglPowerUpIni               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_HpglPowerUpIni:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("i")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$90, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 149 | IniFileSpace();         //文件空间初始化                        
; 150 | //--------初始化hpgl文件单位--------------------                
;----------------------------------------------------------------------
$C$DW$91	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$91, DW_AT_low_pc(0x00)
	.dwattr $C$DW$91, DW_AT_name("_IniFileSpace")
	.dwattr $C$DW$91, DW_AT_TI_call

        LCR       #_IniFileSpace        ; [CPU_] |149| 
        ; call occurs [#_IniFileSpace] ; [] |149| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 151,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 151 | XScalingNum = 40l;  //分子                                           
;----------------------------------------------------------------------
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        MOVB      ACC,#40               ; [CPU_] |151| 
        MOVL      @_XScalingNum,ACC     ; [CPU_] |151| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 152,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 152 | YScalingNum = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingNum,ACC     ; [CPU_] |152| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 153,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 153 | XScalingDen = 40l;  //分母                                           
;----------------------------------------------------------------------
        MOVL      @_XScalingDen,ACC     ; [CPU_] |153| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 154,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 154 | YScalingDen = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingDen,ACC     ; [CPU_] |154| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 155,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 155 | HpglUnit = DEFAULTFILEPRECISION;        //文件精度 0.025           
; 156 | //Precision   = MACHINEPRECISION;  //机器精度 0.01,在Filefactor未
;     | 知时才使用,一个大概值                                        
;----------------------------------------------------------------------
        MOVIZ     R0H,#15564            ; [CPU_] |155| 
        MOVXI     R0H,#52429            ; [CPU_] |155| 
        MOV32     @_HpglUnit,R0H        ; [CPU_] |155| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 157,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 157 | MinDistance = CalculateMinDistance(); //必须初始化HpglUnit Precisi
;     | on后用                                                               
; 158 | //nfactor = 3.0;        // 3个 文件精度 0.075mm                   
; 159 | //Filed2mm = 80;        // 80 个 0.025, 即 2mm                       
; 160 | //ESTOP0;                                                              
; 161 | //------------------------------------------------                     
;----------------------------------------------------------------------
$C$DW$92	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$92, DW_AT_low_pc(0x00)
	.dwattr $C$DW$92, DW_AT_name("_CalculateMinDistance")
	.dwattr $C$DW$92, DW_AT_TI_call

        LCR       #_CalculateMinDistance ; [CPU_] |157| 
        ; call occurs [#_CalculateMinDistance] ; [] |157| 
        MOVW      DP,#_MinDistance      ; [CPU_U] 
        MOV       @_MinDistance,AL      ; [CPU_] |157| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 162,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 162 | GetCharTimer = 0;  //hpgl解码时无数据时间                      
;----------------------------------------------------------------------
        MOV       @_GetCharTimer,#0     ; [CPU_] |162| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 163,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 163 | Curve_pQ_ini(&Curve_pQ_v); //上电初始化解码队列               
; 164 | //-----字符号-----解码用--------                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_Curve_pQ_v     ; [CPU_U] |163| 
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_name("_Curve_pQ_ini")
	.dwattr $C$DW$93, DW_AT_TI_call

        LCR       #_Curve_pQ_ini        ; [CPU_] |163| 
        ; call occurs [#_Curve_pQ_ini] ; [] |163| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 165,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 165 | LastCharater=0;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_LastCharater     ; [CPU_U] 
        MOV       @_LastCharater,#0     ; [CPU_] |165| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 166,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 166 | LastCommand=F_PU;                                                      
;----------------------------------------------------------------------
        MOVB      @_LastCommand,#7,UNC  ; [CPU_] |166| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 167,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 167 | m_bComma=0;              //逗号标志                                
; 168 | //------------------------                                             
; 169 | //bPulseUnit = 0;               //初始为hpgl单位                  
;----------------------------------------------------------------------
        MOV       @_m_bComma,#0         ; [CPU_] |167| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 170,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 170 | ChgUnitEnable = 1;                                                     
; 171 | //      repeatcutable=0;                                               
; 172 | //曲线运动清0                                                     
; 173 | //HpglVarBlock.DefaultHpglPara.Dt = ';';                               
; 174 | //HpglVarBlock.CurrentHpglPara = HpglVarBlock.DefaultHpglPara;         
;----------------------------------------------------------------------
        MOVB      @_ChgUnitEnable,#1,UNC ; [CPU_] |170| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 175,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 175 | bNeedCutData = TRUE;    //设需发送文件 标志                    
; 177 | //-------- 自动 对刀 功能 ---------                              
;----------------------------------------------------------------------
        MOVB      @_bNeedCutData,#1,UNC ; [CPU_] |175| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 178,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 178 | for(i=0;i<12;i++)                                                      
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 178,column 10,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |178| 
        CMPB      AL,#12                ; [CPU_] |178| 
        B         $C$L2,GEQ             ; [CPU_] |178| 
        ; branchcc occurs ; [] |178| 
        SETC      SXM                   ; [CPU_] 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 180,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 180 | bAutoHigh[i] = 1;       // 需对刀                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_bAutoHigh      ; [CPU_U] |180| 
        MOVL      ACC,XAR4              ; [CPU_] |180| 
        ADD       ACC,*-SP[1]           ; [CPU_] |180| 
        MOVL      XAR4,ACC              ; [CPU_] |180| 
        MOVB      *+XAR4[0],#1,UNC      ; [CPU_] |180| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 178,column 15,is_stmt,isa 0
        INC       *-SP[1]               ; [CPU_] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 178,column 10,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |178| 
        CMPB      AL,#12                ; [CPU_] |178| 
        B         $C$L1,LT              ; [CPU_] |178| 
        ; branchcc occurs ; [] |178| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 183,column 1,is_stmt,isa 0
$C$L2:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$94	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$94, DW_AT_low_pc(0x00)
	.dwattr $C$DW$94, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$89, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$89, DW_AT_TI_end_line(0xb7)
	.dwattr $C$DW$89, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$89

	.sect	".text"
	.clink
	.global	_IniHpglEncode

$C$DW$95	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$95, DW_AT_name("IniHpglEncode")
	.dwattr $C$DW$95, DW_AT_low_pc(_IniHpglEncode)
	.dwattr $C$DW$95, DW_AT_high_pc(0x00)
	.dwattr $C$DW$95, DW_AT_TI_symbol_name("_IniHpglEncode")
	.dwattr $C$DW$95, DW_AT_external
	.dwattr $C$DW$95, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$95, DW_AT_TI_begin_line(0xbb)
	.dwattr $C$DW$95, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$95, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 188,column 1,is_stmt,address _IniHpglEncode,isa 0

	.dwfde $C$DW$CIE, _IniHpglEncode
;----------------------------------------------------------------------
; 187 | void IniHpglEncode(void)        //初始化解码及暂停数据       
; 189 | //----added by wuyj 2012.6.14------                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniHpglEncode                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IniHpglEncode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 190,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 190 | IniHpglPara(); //(&HpglVarBlock);               //初始化所有速度
;     | 指令及加速度指令                                               
;----------------------------------------------------------------------
$C$DW$96	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$96, DW_AT_low_pc(0x00)
	.dwattr $C$DW$96, DW_AT_name("_IniHpglPara")
	.dwattr $C$DW$96, DW_AT_TI_call

        LCR       #_IniHpglPara         ; [CPU_] |190| 
        ; call occurs [#_IniHpglPara] ; [] |190| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 191,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 191 | ClrHpglPos();                                   //初始化解码文件
;     | 起始线                                                              
;----------------------------------------------------------------------
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_name("_ClrHpglPos")
	.dwattr $C$DW$97, DW_AT_TI_call

        LCR       #_ClrHpglPos          ; [CPU_] |191| 
        ; call occurs [#_ClrHpglPos] ; [] |191| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 192,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 192 | ClrAllPausline();               // 接收文件 时 清所有暂停数�
;     | ��                                                                     
;----------------------------------------------------------------------
$C$DW$98	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$98, DW_AT_low_pc(0x00)
	.dwattr $C$DW$98, DW_AT_name("_ClrAllPausline")
	.dwattr $C$DW$98, DW_AT_TI_call

        LCR       #_ClrAllPausline      ; [CPU_] |192| 
        ; call occurs [#_ClrAllPausline] ; [] |192| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 193,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 193 | ClrAllMotionCode();                                                    
; 194 | //Curve_pQ_ini(&Curve_pQ_v); //2016.3.26 初 始 化 解 码 队 列   
;----------------------------------------------------------------------
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_name("_ClrAllMotionCode")
	.dwattr $C$DW$99, DW_AT_TI_call

        LCR       #_ClrAllMotionCode    ; [CPU_] |193| 
        ; call occurs [#_ClrAllMotionCode] ; [] |193| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 195,column 1,is_stmt,isa 0
$C$DW$100	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$100, DW_AT_low_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$95, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$95, DW_AT_TI_end_line(0xc3)
	.dwattr $C$DW$95, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$95

	.sect	".text"
	.clink
	.global	_GetZoffsetAngle

$C$DW$101	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$101, DW_AT_name("GetZoffsetAngle")
	.dwattr $C$DW$101, DW_AT_low_pc(_GetZoffsetAngle)
	.dwattr $C$DW$101, DW_AT_high_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_symbol_name("_GetZoffsetAngle")
	.dwattr $C$DW$101, DW_AT_external
	.dwattr $C$DW$101, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$101, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$101, DW_AT_TI_begin_line(0xcf)
	.dwattr $C$DW$101, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$101, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 208,column 1,is_stmt,address _GetZoffsetAngle,isa 0

	.dwfde $C$DW$CIE, _GetZoffsetAngle
$C$DW$102	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$102, DW_AT_name("zvalue")
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_zvalue")
	.dwattr $C$DW$102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$102, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 207 | int GetZoffsetAngle(int zvalue) // 取 方向偏转值                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetZoffsetAngle              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetZoffsetAngle:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("zvalue")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_zvalue")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_breg20 -1]

$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("data")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 209 | int data;                                                              
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |208| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 210,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 210 | if(zvalue == 0)  { ESTOP0; return 0; }  // 无标志位 ，表示 出�
;     | �                                                                      
;----------------------------------------------------------------------
        CMPB      AL,#0                 ; [CPU_] |210| 
        B         $C$L3,NEQ             ; [CPU_] |210| 
        ; branchcc occurs ; [] |210| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 210,column 21,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 210,column 29,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |210| 
        B         $C$L4,UNC             ; [CPU_] |210| 
        ; branch occurs ; [] |210| 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 211,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 211 | data = (zvalue & ~JIANSHUBIANJIEFLAG); //清减速边界标志         
;----------------------------------------------------------------------
        AND       AL,*-SP[1],#0xefff    ; [CPU_] |211| 
        MOV       *-SP[2],AL            ; [CPU_] |211| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 212,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 212 | data = data - MAXZOFFSETANGLE;                                         
;----------------------------------------------------------------------
        SUB       *-SP[2],#1000         ; [CPU_] |212| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 213,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 213 | return data;                                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |213| 
$C$L4:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 214,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
        SPM       #0                    ; [CPU_] 
$C$DW$105	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$105, DW_AT_low_pc(0x00)
	.dwattr $C$DW$105, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$101, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$101, DW_AT_TI_end_line(0xd6)
	.dwattr $C$DW$101, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$101

	.sect	".text"
	.clink
	.global	_GetJianShuBianJieFlag

$C$DW$106	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$106, DW_AT_name("GetJianShuBianJieFlag")
	.dwattr $C$DW$106, DW_AT_low_pc(_GetJianShuBianJieFlag)
	.dwattr $C$DW$106, DW_AT_high_pc(0x00)
	.dwattr $C$DW$106, DW_AT_TI_symbol_name("_GetJianShuBianJieFlag")
	.dwattr $C$DW$106, DW_AT_external
	.dwattr $C$DW$106, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$106, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$106, DW_AT_TI_begin_line(0xd8)
	.dwattr $C$DW$106, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$106, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 217,column 1,is_stmt,address _GetJianShuBianJieFlag,isa 0

	.dwfde $C$DW$CIE, _GetJianShuBianJieFlag
$C$DW$107	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$107, DW_AT_name("zvalue")
	.dwattr $C$DW$107, DW_AT_TI_symbol_name("_zvalue")
	.dwattr $C$DW$107, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$107, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 216 | int GetJianShuBianJieFlag(int zvalue)   // 取 方向偏转值         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetJianShuBianJieFlag        FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetJianShuBianJieFlag:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$108	.dwtag  DW_TAG_variable
	.dwattr $C$DW$108, DW_AT_name("zvalue")
	.dwattr $C$DW$108, DW_AT_TI_symbol_name("_zvalue")
	.dwattr $C$DW$108, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$108, DW_AT_location[DW_OP_breg20 -1]

$C$DW$109	.dwtag  DW_TAG_variable
	.dwattr $C$DW$109, DW_AT_name("data")
	.dwattr $C$DW$109, DW_AT_TI_symbol_name("_data")
	.dwattr $C$DW$109, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$109, DW_AT_location[DW_OP_breg20 -2]

;----------------------------------------------------------------------
; 218 | int data;                                                              
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |217| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 219,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 219 | data = (zvalue & JIANSHUBIANJIEFLAG); //取速边界标志             
;----------------------------------------------------------------------
        AND       AL,*-SP[1],#0x1000    ; [CPU_] |219| 
        MOV       *-SP[2],AL            ; [CPU_] |219| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 220,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 220 | if(data)        return 1; // 有减速标志                           
;----------------------------------------------------------------------
        B         $C$L5,EQ              ; [CPU_] |220| 
        ; branchcc occurs ; [] |220| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 220,column 11,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |220| 
        B         $C$L6,UNC             ; [CPU_] |220| 
        ; branch occurs ; [] |220| 
$C$L5:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 221,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 221 | else            return 0;       // 无减速标志                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |221| 
$C$L6:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 222,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$106, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$106, DW_AT_TI_end_line(0xde)
	.dwattr $C$DW$106, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$106

	.sect	".text"
	.clink
	.global	_ClearHpglPara

$C$DW$111	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$111, DW_AT_name("ClearHpglPara")
	.dwattr $C$DW$111, DW_AT_low_pc(_ClearHpglPara)
	.dwattr $C$DW$111, DW_AT_high_pc(0x00)
	.dwattr $C$DW$111, DW_AT_TI_symbol_name("_ClearHpglPara")
	.dwattr $C$DW$111, DW_AT_external
	.dwattr $C$DW$111, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$111, DW_AT_TI_begin_line(0xe4)
	.dwattr $C$DW$111, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$111, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 229,column 1,is_stmt,address _ClearHpglPara,isa 0

	.dwfde $C$DW$CIE, _ClearHpglPara
;----------------------------------------------------------------------
; 228 | void ClearHpglPara(void)                                               
; 230 | //int i,j;                                                             
; 231 | //------- 刀具 临时 参数 --------                                
; 232 | //memset(&HpglPara[0][0], 0, (14*HPGLBLADECNT)*sizeof(HPGLPARA)); // Hp
;     | glPara 清 0                                                           
; 233 | //memset(&HpglPara_B[0][0], 0, (4*(HPGLPARACNT_B+1))*sizeof(HPGLPARA_B)
;     | ); // HpglPara 清 0                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ClearHpglPara                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ClearHpglPara:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 251,column 1,is_stmt,isa 0
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$111, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$111, DW_AT_TI_end_line(0xfb)
	.dwattr $C$DW$111, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$111

	.sect	".text"
	.clink
	.global	_NewHpglFileRec_ini

$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("NewHpglFileRec_ini")
	.dwattr $C$DW$113, DW_AT_low_pc(_NewHpglFileRec_ini)
	.dwattr $C$DW$113, DW_AT_high_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_NewHpglFileRec_ini")
	.dwattr $C$DW$113, DW_AT_external
	.dwattr $C$DW$113, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$113, DW_AT_TI_begin_line(0x100)
	.dwattr $C$DW$113, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$113, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 257,column 1,is_stmt,address _NewHpglFileRec_ini,isa 0

	.dwfde $C$DW$CIE, _NewHpglFileRec_ini
;----------------------------------------------------------------------
; 256 | void NewHpglFileRec_ini(void)  // use in main program                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _NewHpglFileRec_ini           FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_NewHpglFileRec_ini:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$114	.dwtag  DW_TAG_variable
	.dwattr $C$DW$114, DW_AT_name("cpu_sr")
	.dwattr $C$DW$114, DW_AT_TI_symbol_name("_cpu_sr")
	.dwattr $C$DW$114, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$114, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$115	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$115, DW_AT_low_pc(0x00)
	.dwattr $C$DW$115, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$115, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |260| 
        ; call occurs [#_CPU_SR_Save] ; [] |260| 
        MOV       *-SP[1],AL            ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | IniFileSpace();         //文件空间初始化 , 有问题            
;----------------------------------------------------------------------
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_name("_IniFileSpace")
	.dwattr $C$DW$116, DW_AT_TI_call

        LCR       #_IniFileSpace        ; [CPU_] |261| 
        ; call occurs [#_IniFileSpace] ; [] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | Hpgl_IN_Deal();         //初始化hpgl文件单位                    
;----------------------------------------------------------------------
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_name("_Hpgl_IN_Deal")
	.dwattr $C$DW$117, DW_AT_TI_call

        LCR       #_Hpgl_IN_Deal        ; [CPU_] |262| 
        ; call occurs [#_Hpgl_IN_Deal] ; [] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | GetCharTimer = 0;       //hpgl解码时无数据时间                 
; 264 | //Curve_pQ_ini(&Curve_pQ_v);                                           
; 266 | //HPGL_Initialize(); // HpglEncode_TSK 切割 完成 bLastFileFinished
;     | = 1                                                                    
; 267 | //ResumFileSpace();      //恢复数据区                             
;----------------------------------------------------------------------
        MOVW      DP,#_GetCharTimer     ; [CPU_U] 
        MOV       @_GetCharTimer,#0     ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 269,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 269 | ChgUnitEnable = 1;                                                     
; 270 | //      repeatcutable=1;                                               
;----------------------------------------------------------------------
        MOVB      @_ChgUnitEnable,#1,UNC ; [CPU_] |269| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 271,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 271 | PageNo = 0;                                                            
;----------------------------------------------------------------------
        MOV       @_PageNo,#0           ; [CPU_] |271| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 272,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 272 | bNeedCutData = FALSE;   //清需发送文件                           
;----------------------------------------------------------------------
        MOV       @_bNeedCutData,#0     ; [CPU_] |272| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 273,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 273 | PL_X = 0l;                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |273| 
        MOVW      DP,#_PL_X             ; [CPU_U] 
        MOVL      @_PL_X,ACC            ; [CPU_] |273| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 274,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 274 | PL_Y = 0l;                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_PL_Y             ; [CPU_U] 
        MOVL      @_PL_Y,ACC            ; [CPU_] |274| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 275,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 275 | ClearHpglPara();        //HpglPara[5][20];                             
; 277 | //----added by wuyj 2012.6.14------                                    
;----------------------------------------------------------------------
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_ClearHpglPara")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_ClearHpglPara       ; [CPU_] |275| 
        ; call occurs [#_ClearHpglPara] ; [] |275| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 278,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 278 | DelHpglEncode();        // 删除解码线程                          
;----------------------------------------------------------------------
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_DelHpglEncode")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_DelHpglEncode       ; [CPU_] |278| 
        ; call occurs [#_DelHpglEncode] ; [] |278| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 279,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 279 | IniHpglEncode();        //初始化解码及暂停数据               
;----------------------------------------------------------------------
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_name("_IniHpglEncode")
	.dwattr $C$DW$120, DW_AT_TI_call

        LCR       #_IniHpglEncode       ; [CPU_] |279| 
        ; call occurs [#_IniHpglEncode] ; [] |279| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 280,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 280 | ClearLastCutFile(bLastFileFinished);    //发新文件时 需要  bLast
;     | FileFinished = 1; //无条件上次切割完成                        
;----------------------------------------------------------------------
        MOVW      DP,#_bLastFileFinished ; [CPU_U] 
        MOV       AL,@_bLastFileFinished ; [CPU_] |280| 
$C$DW$121	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$121, DW_AT_low_pc(0x00)
	.dwattr $C$DW$121, DW_AT_name("_ClearLastCutFile")
	.dwattr $C$DW$121, DW_AT_TI_call

        LCR       #_ClearLastCutFile    ; [CPU_] |280| 
        ; call occurs [#_ClearLastCutFile] ; [] |280| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 281,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 281 | bFileCut = 1;   // 允许切割 // NEEDREPEATSENDFILE                  
;----------------------------------------------------------------------
        MOVW      DP,#_bFileCut         ; [CPU_U] 
        MOVB      @_bFileCut,#1,UNC     ; [CPU_] |281| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 282,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 282 | bZipFileReceive = 0;    // 清 zip 解码                              
;----------------------------------------------------------------------
        MOVW      DP,#_bZipFileReceive  ; [CPU_U] 
        MOV       @_bZipFileReceive,#0  ; [CPU_] |282| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 283,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 283 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |283| 
$C$DW$122	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$122, DW_AT_low_pc(0x00)
	.dwattr $C$DW$122, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$122, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |283| 
        ; call occurs [#_CPU_SR_Restore] ; [] |283| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 285,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$123	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$123, DW_AT_low_pc(0x00)
	.dwattr $C$DW$123, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$113, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$113, DW_AT_TI_end_line(0x11d)
	.dwattr $C$DW$113, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$113

	.sect	".text"
	.clink
	.global	_IniHpglUnit_IN

$C$DW$124	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$124, DW_AT_name("IniHpglUnit_IN")
	.dwattr $C$DW$124, DW_AT_low_pc(_IniHpglUnit_IN)
	.dwattr $C$DW$124, DW_AT_high_pc(0x00)
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_IniHpglUnit_IN")
	.dwattr $C$DW$124, DW_AT_external
	.dwattr $C$DW$124, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$124, DW_AT_TI_begin_line(0x121)
	.dwattr $C$DW$124, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$124, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 290,column 1,is_stmt,address _IniHpglUnit_IN,isa 0

	.dwfde $C$DW$CIE, _IniHpglUnit_IN
;----------------------------------------------------------------------
; 289 | void IniHpglUnit_IN(void)       //Hpgl 文件IN指令用               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniHpglUnit_IN               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IniHpglUnit_IN:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | XScalingNum = 40l;  //分子                                           
;----------------------------------------------------------------------
        MOVB      ACC,#40               ; [CPU_] |291| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        MOVL      @_XScalingNum,ACC     ; [CPU_] |291| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 292,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | YScalingNum = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingNum,ACC     ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 293,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | XScalingDen = 40l;  //分母                                           
;----------------------------------------------------------------------
        MOVL      @_XScalingDen,ACC     ; [CPU_] |293| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 294,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 294 | YScalingDen = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingDen,ACC     ; [CPU_] |294| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 295,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 295 | HpglUnit = DEFAULTFILEPRECISION;        //文件精度 0.025           
;----------------------------------------------------------------------
        MOVIZ     R0H,#15564            ; [CPU_] |295| 
        MOVXI     R0H,#52429            ; [CPU_] |295| 
        MOV32     @_HpglUnit,R0H        ; [CPU_] |295| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 296,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 296 | MinDistance = CalculateMinDistance(); //必须初始化HpglUnit Precisi
;     | on后用                                                               
;----------------------------------------------------------------------
$C$DW$125	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$125, DW_AT_low_pc(0x00)
	.dwattr $C$DW$125, DW_AT_name("_CalculateMinDistance")
	.dwattr $C$DW$125, DW_AT_TI_call

        LCR       #_CalculateMinDistance ; [CPU_] |296| 
        ; call occurs [#_CalculateMinDistance] ; [] |296| 
        MOVW      DP,#_MinDistance      ; [CPU_U] 
        MOV       @_MinDistance,AL      ; [CPU_] |296| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 298,column 1,is_stmt,isa 0
$C$DW$126	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$126, DW_AT_low_pc(0x00)
	.dwattr $C$DW$126, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$124, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$124, DW_AT_TI_end_line(0x12a)
	.dwattr $C$DW$124, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$124

	.sect	".text"
	.clink
	.global	_IniHpglPara

$C$DW$127	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$127, DW_AT_name("IniHpglPara")
	.dwattr $C$DW$127, DW_AT_low_pc(_IniHpglPara)
	.dwattr $C$DW$127, DW_AT_high_pc(0x00)
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_IniHpglPara")
	.dwattr $C$DW$127, DW_AT_external
	.dwattr $C$DW$127, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$127, DW_AT_TI_begin_line(0x19b)
	.dwattr $C$DW$127, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$127, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 412,column 1,is_stmt,address _IniHpglPara,isa 0

	.dwfde $C$DW$CIE, _IniHpglPara
;----------------------------------------------------------------------
; 411 | void IniHpglPara() // 初始为默认值。  FileHpglData* pHpgl //初�
;     | ��化解码参数的速度及加速度                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IniHpglPara                  FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IniHpglPara:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 413,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | XScalingNum = 40l;                                                     
;----------------------------------------------------------------------
        MOVB      ACC,#40               ; [CPU_] |413| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        MOVL      @_XScalingNum,ACC     ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 414,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | XScalingDen = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_XScalingDen,ACC     ; [CPU_] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 415,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 415 | YScalingNum = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingNum,ACC     ; [CPU_] |415| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 416,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | YScalingDen = 40l;                                                     
;----------------------------------------------------------------------
        MOVL      @_YScalingDen,ACC     ; [CPU_] |416| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 417,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | MinDistance = 4;                                                       
;----------------------------------------------------------------------
        MOVB      @_MinDistance,#4,UNC  ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 418,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | HpglUnit       = DEFAULTFILEPRECISION;                                 
;----------------------------------------------------------------------
        MOVIZ     R0H,#15564            ; [CPU_] |418| 
        MOVXI     R0H,#52429            ; [CPU_] |418| 
        MOV32     @_HpglUnit,R0H        ; [CPU_] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 419,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 419 | LastCharater = 0;                                                      
;----------------------------------------------------------------------
        MOV       @_LastCharater,#0     ; [CPU_] |419| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 420,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | LastCommand = 0;                                                       
;----------------------------------------------------------------------
        MOV       @_LastCommand,#0      ; [CPU_] |420| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 421,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | m_bComma = 0;                                                          
;----------------------------------------------------------------------
        MOV       @_m_bComma,#0         ; [CPU_] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 422,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | HpglCircleCtrWord = 0;                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |422| 
        MOVL      @_HpglCircleCtrWord,ACC ; [CPU_] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 423,column 1,is_stmt,isa 0
$C$DW$128	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$128, DW_AT_low_pc(0x00)
	.dwattr $C$DW$128, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$127, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$127, DW_AT_TI_end_line(0x1a7)
	.dwattr $C$DW$127, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$127

	.sect	".text"
	.clink
	.global	_Hpgl_IN_Deal

$C$DW$129	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$129, DW_AT_name("Hpgl_IN_Deal")
	.dwattr $C$DW$129, DW_AT_low_pc(_Hpgl_IN_Deal)
	.dwattr $C$DW$129, DW_AT_high_pc(0x00)
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_Hpgl_IN_Deal")
	.dwattr $C$DW$129, DW_AT_external
	.dwattr $C$DW$129, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$129, DW_AT_TI_begin_line(0x1ac)
	.dwattr $C$DW$129, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$129, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 429,column 1,is_stmt,address _Hpgl_IN_Deal,isa 0

	.dwfde $C$DW$CIE, _Hpgl_IN_Deal
;----------------------------------------------------------------------
; 428 | void Hpgl_IN_Deal(void)                                                
; 430 | //HpglVarBlock.CurrentHpglPara = HpglVarBlock.DefaultHpglPara; //参数
;     | 还原                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _Hpgl_IN_Deal                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_Hpgl_IN_Deal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 431,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 431 | IniHpglUnit_IN();       //初始化单位(hpgl的vel,acc不需要重新
;     | 初始化)                                                             
;----------------------------------------------------------------------
$C$DW$130	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$130, DW_AT_low_pc(0x00)
	.dwattr $C$DW$130, DW_AT_name("_IniHpglUnit_IN")
	.dwattr $C$DW$130, DW_AT_TI_call

        LCR       #_IniHpglUnit_IN      ; [CPU_] |431| 
        ; call occurs [#_IniHpglUnit_IN] ; [] |431| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 432,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 432 | IniHpglPara(); //(&HpglVarBlock);       //初始化所有速度指令�
;     | �加速度指令                                                       
;----------------------------------------------------------------------
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_IniHpglPara")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_IniHpglPara         ; [CPU_] |432| 
        ; call occurs [#_IniHpglPara] ; [] |432| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 433,column 1,is_stmt,isa 0
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$129, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$129, DW_AT_TI_end_line(0x1b1)
	.dwattr $C$DW$129, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$129

	.sect	".text"
	.clink
	.global	_HPGL_Initialize

$C$DW$133	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$133, DW_AT_name("HPGL_Initialize")
	.dwattr $C$DW$133, DW_AT_low_pc(_HPGL_Initialize)
	.dwattr $C$DW$133, DW_AT_high_pc(0x00)
	.dwattr $C$DW$133, DW_AT_TI_symbol_name("_HPGL_Initialize")
	.dwattr $C$DW$133, DW_AT_external
	.dwattr $C$DW$133, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$133, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$133, DW_AT_TI_begin_line(0x1c6)
	.dwattr $C$DW$133, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$133, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 455,column 1,is_stmt,address _HPGL_Initialize,isa 0

	.dwfde $C$DW$CIE, _HPGL_Initialize
;----------------------------------------------------------------------
; 454 | BOOL HPGL_Initialize(void)  // 文件 解码初始化                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HPGL_Initialize              FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_HPGL_Initialize:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 456,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 456 | LastCharater=0;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_LastCharater     ; [CPU_U] 
        MOV       @_LastCharater,#0     ; [CPU_] |456| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 457,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 457 | LastCommand=F_PU;                                                      
;----------------------------------------------------------------------
        MOVB      @_LastCommand,#7,UNC  ; [CPU_] |457| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 458,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | m_bComma=0;              //逗号标志                                
;----------------------------------------------------------------------
        MOV       @_m_bComma,#0         ; [CPU_] |458| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 460,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 460 | ClrHpglPos(); // 清   Hpglpos1 , Hpglpos,抬刀                       
;----------------------------------------------------------------------
$C$DW$134	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$134, DW_AT_low_pc(0x00)
	.dwattr $C$DW$134, DW_AT_name("_ClrHpglPos")
	.dwattr $C$DW$134, DW_AT_TI_call

        LCR       #_ClrHpglPos          ; [CPU_] |460| 
        ; call occurs [#_ClrHpglPos] ; [] |460| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 461,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 461 | ClearPausePointA();                                     //无暂停单�
;     | ��数据                                                               
;----------------------------------------------------------------------
$C$DW$135	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$135, DW_AT_low_pc(0x00)
	.dwattr $C$DW$135, DW_AT_name("_ClearPausePointA")
	.dwattr $C$DW$135, DW_AT_TI_call

        LCR       #_ClearPausePointA    ; [CPU_] |461| 
        ; call occurs [#_ClearPausePointA] ; [] |461| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | PageNo = 0;             //分页清0                                   
; 464 | //-----------------------                                              
;----------------------------------------------------------------------
        MOVW      DP,#_PageNo           ; [CPU_U] 
        MOV       @_PageNo,#0           ; [CPU_] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 465,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 465 | return 1;                                                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |465| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 466,column 1,is_stmt,isa 0
$C$DW$136	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$136, DW_AT_low_pc(0x00)
	.dwattr $C$DW$136, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$133, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$133, DW_AT_TI_end_line(0x1d2)
	.dwattr $C$DW$133, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$133

	.sect	".text"
	.clink
	.global	_CalculateMinDistance

$C$DW$137	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$137, DW_AT_name("CalculateMinDistance")
	.dwattr $C$DW$137, DW_AT_low_pc(_CalculateMinDistance)
	.dwattr $C$DW$137, DW_AT_high_pc(0x00)
	.dwattr $C$DW$137, DW_AT_TI_symbol_name("_CalculateMinDistance")
	.dwattr $C$DW$137, DW_AT_external
	.dwattr $C$DW$137, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$137, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$137, DW_AT_TI_begin_line(0x1d8)
	.dwattr $C$DW$137, DW_AT_TI_begin_column(0x0f)
	.dwattr $C$DW$137, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 473,column 1,is_stmt,address _CalculateMinDistance,isa 0

	.dwfde $C$DW$CIE, _CalculateMinDistance
;----------------------------------------------------------------------
; 472 | unsigned int  CalculateMinDistance(void)                               
; 474 | unsigned int temp;                                                     
; 475 | //      if(bPulseUnit) temp = MINDISTANCEDATA;                         
; 476 | //      else                                                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CalculateMinDistance         FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  1 Auto,  0 SOE     *
;***************************************************************

_CalculateMinDistance:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$138	.dwtag  DW_TAG_variable
	.dwattr $C$DW$138, DW_AT_name("temp")
	.dwattr $C$DW$138, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$138, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$138, DW_AT_location[DW_OP_breg20 -1]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 478,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 478 | temp = (unsigned int)(Precision/HpglUnit * 4.0);  //atleast 4 pulses   
;----------------------------------------------------------------------
        MOVW      DP,#_Precision        ; [CPU_U] 
        MOV32     R0H,@_Precision       ; [CPU_] |478| 
        MOVW      DP,#_HpglUnit         ; [CPU_U] 
        MOV32     R1H,@_HpglUnit        ; [CPU_] |478| 
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$139, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |478| 
        ; call occurs [#FS$$DIV] ; [] |478| 
        MPYF32    R0H,R0H,#16512        ; [CPU_] |478| 
        NOP       ; [CPU_] 
        F32TOUI16 R0H,R0H               ; [CPU_] |478| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R0H               ; [CPU_] |478| 
        MOV       *-SP[1],AL            ; [CPU_] |478| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 479,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 479 | temp = (temp < MINDISTANCEDATA) ? MINDISTANCEDATA : temp;              
;----------------------------------------------------------------------
        CMPB      AL,#4                 ; [CPU_] |479| 
        B         $C$L7,HIS             ; [CPU_] |479| 
        ; branchcc occurs ; [] |479| 
        MOVB      AL,#4                 ; [CPU_] |479| 
$C$L7:    
        MOV       *-SP[1],AL            ; [CPU_] |479| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 481,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 481 | return temp;                                                           
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 482,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$140	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$140, DW_AT_low_pc(0x00)
	.dwattr $C$DW$140, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$137, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$137, DW_AT_TI_end_line(0x1e2)
	.dwattr $C$DW$137, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$137

	.sect	".text"
	.clink
	.global	_GetChar

$C$DW$141	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$141, DW_AT_name("GetChar")
	.dwattr $C$DW$141, DW_AT_low_pc(_GetChar)
	.dwattr $C$DW$141, DW_AT_high_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_symbol_name("_GetChar")
	.dwattr $C$DW$141, DW_AT_external
	.dwattr $C$DW$141, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$141, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$141, DW_AT_TI_begin_line(0x1fd)
	.dwattr $C$DW$141, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$141, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 510,column 1,is_stmt,address _GetChar,isa 0

	.dwfde $C$DW$CIE, _GetChar
$C$DW$142	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$142, DW_AT_name("cc")
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$142, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 509 | BOOL GetChar(char *cc)  // 只要 endcc 未发完, 标志一定正确  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetChar                      FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetChar:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$143	.dwtag  DW_TAG_variable
	.dwattr $C$DW$143, DW_AT_name("cc")
	.dwattr $C$DW$143, DW_AT_TI_symbol_name("_cc")
	.dwattr $C$DW$143, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$143, DW_AT_location[DW_OP_breg20 -2]

        MOVL      *-SP[2],XAR4          ; [CPU_] |510| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 511,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 511 | if( GetCharFromBuff_Q((unsigned char *)cc)!= FILECHAR) // 快速取数
;     | ,                                                                      
;----------------------------------------------------------------------
$C$DW$144	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$144, DW_AT_low_pc(0x00)
	.dwattr $C$DW$144, DW_AT_name("_GetCharFromBuff_Q")
	.dwattr $C$DW$144, DW_AT_TI_call

        LCR       #_GetCharFromBuff_Q   ; [CPU_] |511| 
        ; call occurs [#_GetCharFromBuff_Q] ; [] |511| 
        CMPB      AL,#48                ; [CPU_] |511| 
        B         $C$L8,EQ              ; [CPU_] |511| 
        ; branchcc occurs ; [] |511| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 513,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | if( GetCharFromBuff((unsigned char *)cc)!= FILECHAR) // 先 等待 再
;     | 取数                                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |513| 
$C$DW$145	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$145, DW_AT_low_pc(0x00)
	.dwattr $C$DW$145, DW_AT_name("_GetCharFromBuff")
	.dwattr $C$DW$145, DW_AT_TI_call

        LCR       #_GetCharFromBuff     ; [CPU_] |513| 
        ; call occurs [#_GetCharFromBuff] ; [] |513| 
        CMPB      AL,#48                ; [CPU_] |513| 
        B         $C$L8,EQ              ; [CPU_] |513| 
        ; branchcc occurs ; [] |513| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 514,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 514 | return FALSE;  // //数据取完终止取数 , 返回失败            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |514| 
        B         $C$L10,UNC            ; [CPU_] |514| 
        ; branch occurs ; [] |514| 
$C$L8:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 516,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 516 | if(*cc==ENDCODE)                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |516| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |516| 
        CMPB      AL,#30                ; [CPU_] |516| 
        B         $C$L9,NEQ             ; [CPU_] |516| 
        ; branchcc occurs ; [] |516| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 518,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 518 | endcc = 0;              // 非 文件 未发完 , 清未发完标志   
;----------------------------------------------------------------------
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOV       @_endcc,#0            ; [CPU_] |518| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 519,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 519 | return FALSE;  //终止符终止取数, 文件结束,  返回失败    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |519| 
        B         $C$L10,UNC            ; [CPU_] |519| 
        ; branch occurs ; [] |519| 
$C$L9:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 521,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 521 | LastCharater=*cc;                                                      
;----------------------------------------------------------------------
        MOVL      XAR7,*-SP[2]          ; [CPU_] |521| 
        MOVW      DP,#_LastCharater     ; [CPU_U] 
        MOV       AL,*XAR7              ; [CPU_] |521| 
        MOV       @_LastCharater,AL     ; [CPU_] |521| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 522,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 522 | return TRUE;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |522| 
$C$L10:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 523,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$141, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$141, DW_AT_TI_end_line(0x20b)
	.dwattr $C$DW$141, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$141

	.sect	".text"
	.clink
	.global	_GetFileSizeClass

$C$DW$147	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$147, DW_AT_name("GetFileSizeClass")
	.dwattr $C$DW$147, DW_AT_low_pc(_GetFileSizeClass)
	.dwattr $C$DW$147, DW_AT_high_pc(0x00)
	.dwattr $C$DW$147, DW_AT_TI_symbol_name("_GetFileSizeClass")
	.dwattr $C$DW$147, DW_AT_external
	.dwattr $C$DW$147, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$147, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$147, DW_AT_TI_begin_line(0x20e)
	.dwattr $C$DW$147, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$147, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 527,column 1,is_stmt,address _GetFileSizeClass,isa 0

	.dwfde $C$DW$CIE, _GetFileSizeClass
;----------------------------------------------------------------------
; 526 | int GetFileSizeClass()                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetFileSizeClass             FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_GetFileSizeClass:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$148	.dwtag  DW_TAG_variable
	.dwattr $C$DW$148, DW_AT_name("len")
	.dwattr $C$DW$148, DW_AT_TI_symbol_name("_len")
	.dwattr $C$DW$148, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$148, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 528,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 528 | long len = GetFileRemLen();                                            
;----------------------------------------------------------------------
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_GetFileRemLen")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_GetFileRemLen       ; [CPU_] |528| 
        ; call occurs [#_GetFileRemLen] ; [] |528| 
        MOVL      *-SP[2],ACC           ; [CPU_] |528| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 529,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 529 | if(len <= 15)                   return 1;                              
;----------------------------------------------------------------------
        MOVB      ACC,#15               ; [CPU_] |529| 
        CMPL      ACC,*-SP[2]           ; [CPU_] |529| 
        B         $C$L11,LT             ; [CPU_] |529| 
        ; branchcc occurs ; [] |529| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 529,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 530 | //else if(len < 15)             return 1;                              
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |529| 
        B         $C$L12,UNC            ; [CPU_] |529| 
        ; branch occurs ; [] |529| 
$C$L11:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 531,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 531 | else                                    return 2;                      
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |531| 
$C$L12:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 534,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$147, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$147, DW_AT_TI_end_line(0x216)
	.dwattr $C$DW$147, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$147

	.sect	".text"
	.clink
	.global	_TransJianShuSet

$C$DW$151	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$151, DW_AT_name("TransJianShuSet")
	.dwattr $C$DW$151, DW_AT_low_pc(_TransJianShuSet)
	.dwattr $C$DW$151, DW_AT_high_pc(0x00)
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_TransJianShuSet")
	.dwattr $C$DW$151, DW_AT_external
	.dwattr $C$DW$151, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$151, DW_AT_TI_begin_line(0x21a)
	.dwattr $C$DW$151, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$151, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 539,column 1,is_stmt,address _TransJianShuSet,isa 0

	.dwfde $C$DW$CIE, _TransJianShuSet
$C$DW$152	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$152, DW_AT_name("VelClass")
	.dwattr $C$DW$152, DW_AT_TI_symbol_name("_VelClass")
	.dwattr $C$DW$152, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$152, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 538 | void TransJianShuSet(int VelClass) // 送料 减速调整              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _TransJianShuSet              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_TransJianShuSet:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$153	.dwtag  DW_TAG_variable
	.dwattr $C$DW$153, DW_AT_name("VelClass")
	.dwattr $C$DW$153, DW_AT_TI_symbol_name("_VelClass")
	.dwattr $C$DW$153, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$153, DW_AT_location[DW_OP_breg20 -1]

$C$DW$154	.dwtag  DW_TAG_variable
	.dwattr $C$DW$154, DW_AT_name("nClass")
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_nClass")
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$154, DW_AT_location[DW_OP_breg20 -2]

        MOV       *-SP[1],AL            ; [CPU_] |539| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 540,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 540 | int nClass = VelClass;                                                 
;----------------------------------------------------------------------
        MOV       *-SP[2],AL            ; [CPU_] |540| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 541,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 541 | if(VelClass <= 2) { // 0 表示 1/4， 1 表示 1/2  ， 2 表示 正�
;     | �, 3,4,5其它值 表示 由文件 长短 设定                       
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |541| 
        B         $C$L13,GT             ; [CPU_] |541| 
        ; branchcc occurs ; [] |541| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 542,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 542 | SetTransmaterialVel(nClass);                                           
;----------------------------------------------------------------------
$C$DW$155	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$155, DW_AT_low_pc(0x00)
	.dwattr $C$DW$155, DW_AT_name("_SetTransmaterialVel")
	.dwattr $C$DW$155, DW_AT_TI_call

        LCR       #_SetTransmaterialVel ; [CPU_] |542| 
        ; call occurs [#_SetTransmaterialVel] ; [] |542| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 543,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 543 | }else {                                                                
; 544 |         //if( KorymodemStart == 1) // 还 在 接 收                  
;----------------------------------------------------------------------
        B         $C$L14,UNC            ; [CPU_] |543| 
        ; branch occurs ; [] |543| 
$C$L13:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 546,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 546 | nClass = GetFileSizeClass(); // 只返回 1，2。  0 表示 空， 1 �
;     | ��示少  ， 2 表示 有                                             
;----------------------------------------------------------------------
$C$DW$156	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$156, DW_AT_low_pc(0x00)
	.dwattr $C$DW$156, DW_AT_name("_GetFileSizeClass")
	.dwattr $C$DW$156, DW_AT_TI_call

        LCR       #_GetFileSizeClass    ; [CPU_] |546| 
        ; call occurs [#_GetFileSizeClass] ; [] |546| 
        MOV       *-SP[2],AL            ; [CPU_] |546| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 547,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 547 | SetTransmaterialVel(nClass);                                           
;----------------------------------------------------------------------
$C$DW$157	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$157, DW_AT_low_pc(0x00)
	.dwattr $C$DW$157, DW_AT_name("_SetTransmaterialVel")
	.dwattr $C$DW$157, DW_AT_TI_call

        LCR       #_SetTransmaterialVel ; [CPU_] |547| 
        ; call occurs [#_SetTransmaterialVel] ; [] |547| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 550,column 1,is_stmt,isa 0
$C$L14:    
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$158	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$158, DW_AT_low_pc(0x00)
	.dwattr $C$DW$158, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$151, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$151, DW_AT_TI_end_line(0x226)
	.dwattr $C$DW$151, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$151

	.sect	".text"
	.clink
	.global	_MC_ReadCommand

$C$DW$159	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$159, DW_AT_name("MC_ReadCommand")
	.dwattr $C$DW$159, DW_AT_low_pc(_MC_ReadCommand)
	.dwattr $C$DW$159, DW_AT_high_pc(0x00)
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_MC_ReadCommand")
	.dwattr $C$DW$159, DW_AT_external
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$159, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$159, DW_AT_TI_begin_line(0x22a)
	.dwattr $C$DW$159, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$159, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 555,column 1,is_stmt,address _MC_ReadCommand,isa 0

	.dwfde $C$DW$CIE, _MC_ReadCommand
;----------------------------------------------------------------------
; 554 | unsigned int MC_ReadCommand()                                          
; 556 | char    aCode;                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_ReadCommand               FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  2 Auto,  0 SOE     *
;***************************************************************

_MC_ReadCommand:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("aCode")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_aCode")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_breg20 -1]

$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("bOk")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_bOk")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_breg20 -2]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 557,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 557 | BOOL    bOk=TRUE;                                                      
;----------------------------------------------------------------------
        MOVB      *-SP[2],#1,UNC        ; [CPU_] |557| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 559,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 559 | switch(LastCharater)                                                   
; 561 |    case 'A':  // AA                                                    
; 562 |    case 'C':  // CI                                                    
; 563 |    case 'P':  // PU,PD,PH,PW,PY,PR                                     
; 564 |    case 'S':  // SCA,SCX,SCY                                           
; 565 |    case 'M':  // MK                                                    
; 566 |    case 'V':  // VS,VR                                                 
; 567 |    case 'J':  // JM                                                    
; 568 |    case 'K':  // KT                                                    
; 569 |    case 'L':  // LS,LF,LM                                              
; 570 |    case 'W':  // WD,WF                                                 
; 571 |    case 'I':  // IP，IN                                               
; 572 |    case 'T':  // TS                                                    
;----------------------------------------------------------------------
        B         $C$L17,UNC            ; [CPU_] |559| 
        ; branch occurs ; [] |559| 
$C$L15:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 573,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | aCode=LastCharater;                                                    
;----------------------------------------------------------------------
        MOV       *-SP[1],AL            ; [CPU_] |573| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 574,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | break;                                                                 
; 575 | default:                                                               
;----------------------------------------------------------------------
        B         $C$L21,UNC            ; [CPU_] |574| 
        ; branch occurs ; [] |574| 
$C$L16:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 576,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | bOk=GetChar(&aCode);                    //读一个数据              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |576| 
        SUBB      XAR4,#1               ; [CPU_U] |576| 
        MOVZ      AR4,AR4               ; [CPU_] |576| 
$C$DW$162	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$162, DW_AT_low_pc(0x00)
	.dwattr $C$DW$162, DW_AT_name("_GetChar")
	.dwattr $C$DW$162, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |576| 
        ; call occurs [#_GetChar] ; [] |576| 
        MOV       *-SP[2],AL            ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 577,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L21,UNC            ; [CPU_] |577| 
        ; branch occurs ; [] |577| 
$C$L17:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 559,column 2,is_stmt,isa 0
        MOVW      DP,#_LastCharater     ; [CPU_U] 
        MOV       AL,@_LastCharater     ; [CPU_] |559| 
        CMPB      AL,#77                ; [CPU_] |559| 
        B         $C$L19,GT             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#77                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#74                ; [CPU_] |559| 
        B         $C$L18,GT             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#74                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#65                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#67                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#73                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        B         $C$L16,UNC            ; [CPU_] |559| 
        ; branch occurs ; [] |559| 
$C$L18:    
        CMPB      AL,#75                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#76                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        B         $C$L16,UNC            ; [CPU_] |559| 
        ; branch occurs ; [] |559| 
$C$L19:    
        CMPB      AL,#84                ; [CPU_] |559| 
        B         $C$L20,GT             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#84                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#80                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#83                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        B         $C$L16,UNC            ; [CPU_] |559| 
        ; branch occurs ; [] |559| 
$C$L20:    
        CMPB      AL,#86                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        CMPB      AL,#87                ; [CPU_] |559| 
        B         $C$L15,EQ             ; [CPU_] |559| 
        ; branchcc occurs ; [] |559| 
        B         $C$L16,UNC            ; [CPU_] |559| 
        ; branch occurs ; [] |559| 
$C$L21:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 580,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 580 | if(!bOk)        return ENDCODE;                         //结束       
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |580| 
        B         $C$L71,NEQ            ; [CPU_] |580| 
        ; branchcc occurs ; [] |580| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 580,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 582 | while(1)                                                               
; 584 |         switch(aCode)                                                  
; 586 |         case 'A':                                                      
;----------------------------------------------------------------------
        MOVB      AL,#30                ; [CPU_] |580| 
        B         $C$L76,UNC            ; [CPU_] |580| 
        ; branch occurs ; [] |580| 
$C$L22:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 587,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 587 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |587| 
        SUBB      XAR4,#1               ; [CPU_U] |587| 
        MOVZ      AR4,AR4               ; [CPU_] |587| 
$C$DW$163	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$163, DW_AT_low_pc(0x00)
	.dwattr $C$DW$163, DW_AT_name("_GetChar")
	.dwattr $C$DW$163, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |587| 
        ; call occurs [#_GetChar] ; [] |587| 
        CMPB      AL,#0                 ; [CPU_] |587| 
        B         $C$L23,NEQ            ; [CPU_] |587| 
        ; branchcc occurs ; [] |587| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 587,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |587| 
        B         $C$L76,UNC            ; [CPU_] |587| 
        ; branch occurs ; [] |587| 
$C$L23:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 588,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 588 | if(aCode=='A')                  return F_AA;            // 弧         
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |588| 
        CMPB      AL,#65                ; [CPU_] |588| 
        B         $C$L75,NEQ            ; [CPU_] |588| 
        ; branchcc occurs ; [] |588| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 588,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | break;                                                                 
; 590 | case 'C':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#4                 ; [CPU_] |588| 
        B         $C$L76,UNC            ; [CPU_] |588| 
        ; branch occurs ; [] |588| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 591,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 591 | if(!GetChar(&aCode))    return ENDCODE;                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |591| 
        SUBB      XAR4,#1               ; [CPU_U] |591| 
        MOVZ      AR4,AR4               ; [CPU_] |591| 
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("_GetChar")
	.dwattr $C$DW$164, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |591| 
        ; call occurs [#_GetChar] ; [] |591| 
        CMPB      AL,#0                 ; [CPU_] |591| 
        B         $C$L25,NEQ            ; [CPU_] |591| 
        ; branchcc occurs ; [] |591| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 591,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |591| 
        B         $C$L76,UNC            ; [CPU_] |591| 
        ; branch occurs ; [] |591| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 592,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 592 | if(aCode == 'I')                return F_CI;            // 圆         
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |592| 
        CMPB      AL,#73                ; [CPU_] |592| 
        B         $C$L75,NEQ            ; [CPU_] |592| 
        ; branchcc occurs ; [] |592| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 592,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 593 | break;                                                                 
; 594 | case 'P': // PU,PD,PH,PW,PY,PR                                         
;----------------------------------------------------------------------
        MOVB      AL,#6                 ; [CPU_] |592| 
        B         $C$L76,UNC            ; [CPU_] |592| 
        ; branch occurs ; [] |592| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 595,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 595 | if(!GetChar(&aCode))    return ENDCODE;         //读一个�      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |595| 
        SUBB      XAR4,#1               ; [CPU_U] |595| 
        MOVZ      AR4,AR4               ; [CPU_] |595| 
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_name("_GetChar")
	.dwattr $C$DW$165, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |595| 
        ; call occurs [#_GetChar] ; [] |595| 
        CMPB      AL,#0                 ; [CPU_] |595| 
        B         $C$L27,NEQ            ; [CPU_] |595| 
        ; branchcc occurs ; [] |595| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 595,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |595| 
        B         $C$L76,UNC            ; [CPU_] |595| 
        ; branch occurs ; [] |595| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 596,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 596 | if(aCode=='U')                  return F_PU;    // 空走到，（跳�
;     | �）                                                                   
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |596| 
        CMPB      AL,#85                ; [CPU_] |596| 
        B         $C$L28,NEQ            ; [CPU_] |596| 
        ; branchcc occurs ; [] |596| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 596,column 21,is_stmt,isa 0
        MOVB      AL,#7                 ; [CPU_] |596| 
        B         $C$L76,UNC            ; [CPU_] |596| 
        ; branch occurs ; [] |596| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 597,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 597 | else if(aCode=='D')             return F_PD;    // 标刻 到          
;----------------------------------------------------------------------
        CMPB      AL,#68                ; [CPU_] |597| 
        B         $C$L29,NEQ            ; [CPU_] |597| 
        ; branchcc occurs ; [] |597| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 597,column 25,is_stmt,isa 0
        MOVB      AL,#9                 ; [CPU_] |597| 
        B         $C$L76,UNC            ; [CPU_] |597| 
        ; branch occurs ; [] |597| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 598,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 598 | else if(aCode=='H')             return F_PH;    // 行扫描功率 陈�
;     | ��                                                                     
;----------------------------------------------------------------------
        CMPB      AL,#72                ; [CPU_] |598| 
        B         $C$L30,NEQ            ; [CPU_] |598| 
        ; branchcc occurs ; [] |598| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 598,column 25,is_stmt,isa 0
        MOVB      AL,#10                ; [CPU_] |598| 
        B         $C$L76,UNC            ; [CPU_] |598| 
        ; branch occurs ; [] |598| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 599,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 599 | else if(aCode=='W')     return F_PW;    // 激光功率/频率 设定  
;----------------------------------------------------------------------
        CMPB      AL,#87                ; [CPU_] |599| 
        B         $C$L31,NEQ            ; [CPU_] |599| 
        ; branchcc occurs ; [] |599| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 599,column 28,is_stmt,isa 0
        MOVB      AL,#11                ; [CPU_] |599| 
        B         $C$L76,UNC            ; [CPU_] |599| 
        ; branch occurs ; [] |599| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 600,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 600 | else if(aCode=='Y')             return F_PY;    // 转角延迟        
;----------------------------------------------------------------------
        CMPB      AL,#89                ; [CPU_] |600| 
        B         $C$L32,NEQ            ; [CPU_] |600| 
        ; branchcc occurs ; [] |600| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 600,column 25,is_stmt,isa 0
        MOVB      AL,#12                ; [CPU_] |600| 
        B         $C$L76,UNC            ; [CPU_] |600| 
        ; branch occurs ; [] |600| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 601,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 601 | else if(aCode=='R')             return F_PR;    // 功率梯度        
;----------------------------------------------------------------------
        CMPB      AL,#82                ; [CPU_] |601| 
        B         $C$L33,NEQ            ; [CPU_] |601| 
        ; branchcc occurs ; [] |601| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 601,column 25,is_stmt,isa 0
        MOVB      AL,#13                ; [CPU_] |601| 
        B         $C$L76,UNC            ; [CPU_] |601| 
        ; branch occurs ; [] |601| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 602,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 602 | else if(aCode=='S')             return F_PS;                           
;----------------------------------------------------------------------
        CMPB      AL,#83                ; [CPU_] |602| 
        B         $C$L34,NEQ            ; [CPU_] |602| 
        ; branchcc occurs ; [] |602| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 602,column 25,is_stmt,isa 0
        MOVB      AL,#38                ; [CPU_] |602| 
        B         $C$L76,UNC            ; [CPU_] |602| 
        ; branch occurs ; [] |602| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 603,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 603 | else if(aCode=='O')             return F_PO;                           
;----------------------------------------------------------------------
        CMPB      AL,#79                ; [CPU_] |603| 
        B         $C$L35,NEQ            ; [CPU_] |603| 
        ; branchcc occurs ; [] |603| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 603,column 25,is_stmt,isa 0
        MOVB      AL,#39                ; [CPU_] |603| 
        B         $C$L76,UNC            ; [CPU_] |603| 
        ; branch occurs ; [] |603| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 604,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | else if(aCode=='L')             return F_PL;                           
;----------------------------------------------------------------------
        CMPB      AL,#76                ; [CPU_] |604| 
        B         $C$L75,NEQ            ; [CPU_] |604| 
        ; branchcc occurs ; [] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 604,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 605 | break;                                                                 
; 606 | case 'S':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#53                ; [CPU_] |604| 
        B         $C$L76,UNC            ; [CPU_] |604| 
        ; branch occurs ; [] |604| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 607,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 607 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |607| 
        SUBB      XAR4,#1               ; [CPU_U] |607| 
        MOVZ      AR4,AR4               ; [CPU_] |607| 
$C$DW$166	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$166, DW_AT_low_pc(0x00)
	.dwattr $C$DW$166, DW_AT_name("_GetChar")
	.dwattr $C$DW$166, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |607| 
        ; call occurs [#_GetChar] ; [] |607| 
        CMPB      AL,#0                 ; [CPU_] |607| 
        B         $C$L37,NEQ            ; [CPU_] |607| 
        ; branchcc occurs ; [] |607| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 607,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |607| 
        B         $C$L76,UNC            ; [CPU_] |607| 
        ; branch occurs ; [] |607| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 608,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 608 | if(aCode == 'C')                {                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |608| 
        CMPB      AL,#67                ; [CPU_] |608| 
        B         $C$L75,NEQ            ; [CPU_] |608| 
        ; branchcc occurs ; [] |608| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 609,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 609 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |609| 
        SUBB      XAR4,#1               ; [CPU_U] |609| 
        MOVZ      AR4,AR4               ; [CPU_] |609| 
$C$DW$167	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$167, DW_AT_low_pc(0x00)
	.dwattr $C$DW$167, DW_AT_name("_GetChar")
	.dwattr $C$DW$167, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |609| 
        ; call occurs [#_GetChar] ; [] |609| 
        CMPB      AL,#0                 ; [CPU_] |609| 
        B         $C$L38,NEQ            ; [CPU_] |609| 
        ; branchcc occurs ; [] |609| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 609,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |609| 
        B         $C$L76,UNC            ; [CPU_] |609| 
        ; branch occurs ; [] |609| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 610,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 610 | if(aCode == 'A')        return F_SCA;           // 单位设定        
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |610| 
        CMPB      AL,#65                ; [CPU_] |610| 
        B         $C$L39,NEQ            ; [CPU_] |610| 
        ; branchcc occurs ; [] |610| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 610,column 22,is_stmt,isa 0
        MOVB      AL,#14                ; [CPU_] |610| 
        B         $C$L76,UNC            ; [CPU_] |610| 
        ; branch occurs ; [] |610| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 611,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | else if(aCode == 'X')   return F_SCX;   // X 行扫描（自动设激�
;     | �为扫描模式）                                                    
;----------------------------------------------------------------------
        CMPB      AL,#88                ; [CPU_] |611| 
        B         $C$L40,NEQ            ; [CPU_] |611| 
        ; branchcc occurs ; [] |611| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 611,column 27,is_stmt,isa 0
        MOVB      AL,#17                ; [CPU_] |611| 
        B         $C$L76,UNC            ; [CPU_] |611| 
        ; branch occurs ; [] |611| 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 612,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 612 | else if(aCode == 'Y')   return F_SCY;   // Y 列扫描（自动设激�
;     | �为扫描模式）                                                    
;----------------------------------------------------------------------
        CMPB      AL,#89                ; [CPU_] |612| 
        B         $C$L75,NEQ            ; [CPU_] |612| 
        ; branchcc occurs ; [] |612| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 612,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 614 | break;                                                                 
; 615 | case 'M': // MK                                                        
;----------------------------------------------------------------------
        MOVB      AL,#18                ; [CPU_] |612| 
        B         $C$L76,UNC            ; [CPU_] |612| 
        ; branch occurs ; [] |612| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 616,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 616 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |616| 
        SUBB      XAR4,#1               ; [CPU_U] |616| 
        MOVZ      AR4,AR4               ; [CPU_] |616| 
$C$DW$168	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$168, DW_AT_low_pc(0x00)
	.dwattr $C$DW$168, DW_AT_name("_GetChar")
	.dwattr $C$DW$168, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |616| 
        ; call occurs [#_GetChar] ; [] |616| 
        CMPB      AL,#0                 ; [CPU_] |616| 
        B         $C$L42,NEQ            ; [CPU_] |616| 
        ; branchcc occurs ; [] |616| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 616,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |616| 
        B         $C$L76,UNC            ; [CPU_] |616| 
        ; branch occurs ; [] |616| 
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 617,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 617 | if(aCode=='K')                  return F_MK;            // 标刻延迟
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |617| 
        CMPB      AL,#75                ; [CPU_] |617| 
        B         $C$L75,NEQ            ; [CPU_] |617| 
        ; branchcc occurs ; [] |617| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 617,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 618 | break;                                                                 
; 619 | case 'V':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#19                ; [CPU_] |617| 
        B         $C$L76,UNC            ; [CPU_] |617| 
        ; branch occurs ; [] |617| 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 620,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 620 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |620| 
        SUBB      XAR4,#1               ; [CPU_U] |620| 
        MOVZ      AR4,AR4               ; [CPU_] |620| 
$C$DW$169	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$169, DW_AT_low_pc(0x00)
	.dwattr $C$DW$169, DW_AT_name("_GetChar")
	.dwattr $C$DW$169, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |620| 
        ; call occurs [#_GetChar] ; [] |620| 
        CMPB      AL,#0                 ; [CPU_] |620| 
        B         $C$L44,NEQ            ; [CPU_] |620| 
        ; branchcc occurs ; [] |620| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 620,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |620| 
        B         $C$L76,UNC            ; [CPU_] |620| 
        ; branch occurs ; [] |620| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 621,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 621 | if(aCode=='S')  {                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |621| 
        CMPB      AL,#83                ; [CPU_] |621| 
        B         $C$L48,NEQ            ; [CPU_] |621| 
        ; branchcc occurs ; [] |621| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 622,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 622 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |622| 
        SUBB      XAR4,#1               ; [CPU_U] |622| 
        MOVZ      AR4,AR4               ; [CPU_] |622| 
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_GetChar")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |622| 
        ; call occurs [#_GetChar] ; [] |622| 
        CMPB      AL,#0                 ; [CPU_] |622| 
        B         $C$L45,NEQ            ; [CPU_] |622| 
        ; branchcc occurs ; [] |622| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 622,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |622| 
        B         $C$L76,UNC            ; [CPU_] |622| 
        ; branch occurs ; [] |622| 
$C$L45:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 623,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 623 | if(aCode=='A')                  return F_VSA;                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |623| 
        CMPB      AL,#65                ; [CPU_] |623| 
        B         $C$L46,NEQ            ; [CPU_] |623| 
        ; branchcc occurs ; [] |623| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 623,column 22,is_stmt,isa 0
        MOVB      AL,#20                ; [CPU_] |623| 
        B         $C$L76,UNC            ; [CPU_] |623| 
        ; branch occurs ; [] |623| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 624,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 624 | if(aCode=='B')                  return F_VSB;                          
;----------------------------------------------------------------------
        CMPB      AL,#66                ; [CPU_] |624| 
        B         $C$L47,NEQ            ; [CPU_] |624| 
        ; branchcc occurs ; [] |624| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 624,column 22,is_stmt,isa 0
        MOVB      AL,#21                ; [CPU_] |624| 
        B         $C$L76,UNC            ; [CPU_] |624| 
        ; branch occurs ; [] |624| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 625,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 625 | if(aCode=='C')                  return F_VSC;                          
;----------------------------------------------------------------------
        CMPB      AL,#67                ; [CPU_] |625| 
        B         $C$L75,NEQ            ; [CPU_] |625| 
        ; branchcc occurs ; [] |625| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 625,column 22,is_stmt,isa 0
        MOVB      AL,#50                ; [CPU_] |625| 
        B         $C$L76,UNC            ; [CPU_] |625| 
        ; branch occurs ; [] |625| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 627,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 627 | else if(aCode=='R')                     return F_VR;                   
;----------------------------------------------------------------------
        CMPB      AL,#82                ; [CPU_] |627| 
        B         $C$L75,NEQ            ; [CPU_] |627| 
        ; branchcc occurs ; [] |627| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 627,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 628 | break;                                                                 
; 629 | case 'J':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#22                ; [CPU_] |627| 
        B         $C$L76,UNC            ; [CPU_] |627| 
        ; branch occurs ; [] |627| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 630,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 630 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |630| 
        SUBB      XAR4,#1               ; [CPU_U] |630| 
        MOVZ      AR4,AR4               ; [CPU_] |630| 
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_GetChar")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |630| 
        ; call occurs [#_GetChar] ; [] |630| 
        CMPB      AL,#0                 ; [CPU_] |630| 
        B         $C$L50,NEQ            ; [CPU_] |630| 
        ; branchcc occurs ; [] |630| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 630,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |630| 
        B         $C$L76,UNC            ; [CPU_] |630| 
        ; branch occurs ; [] |630| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 631,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 631 | if(aCode=='M')                  return F_JM;                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |631| 
        CMPB      AL,#77                ; [CPU_] |631| 
        B         $C$L75,NEQ            ; [CPU_] |631| 
        ; branchcc occurs ; [] |631| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 631,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | break;                                                                 
; 633 | case 'K':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#23                ; [CPU_] |631| 
        B         $C$L76,UNC            ; [CPU_] |631| 
        ; branch occurs ; [] |631| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 634,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |634| 
        SUBB      XAR4,#1               ; [CPU_U] |634| 
        MOVZ      AR4,AR4               ; [CPU_] |634| 
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_name("_GetChar")
	.dwattr $C$DW$172, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |634| 
        ; call occurs [#_GetChar] ; [] |634| 
        CMPB      AL,#0                 ; [CPU_] |634| 
        B         $C$L52,NEQ            ; [CPU_] |634| 
        ; branchcc occurs ; [] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 634,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |634| 
        B         $C$L76,UNC            ; [CPU_] |634| 
        ; branch occurs ; [] |634| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 635,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 635 | if(aCode=='T')                  return F_KT;                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |635| 
        CMPB      AL,#84                ; [CPU_] |635| 
        B         $C$L75,NEQ            ; [CPU_] |635| 
        ; branchcc occurs ; [] |635| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 635,column 21,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | break;                                                                 
; 637 | case 'L':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#24                ; [CPU_] |635| 
        B         $C$L76,UNC            ; [CPU_] |635| 
        ; branch occurs ; [] |635| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 638,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 638 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |638| 
        SUBB      XAR4,#1               ; [CPU_U] |638| 
        MOVZ      AR4,AR4               ; [CPU_] |638| 
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_name("_GetChar")
	.dwattr $C$DW$173, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |638| 
        ; call occurs [#_GetChar] ; [] |638| 
        CMPB      AL,#0                 ; [CPU_] |638| 
        B         $C$L54,NEQ            ; [CPU_] |638| 
        ; branchcc occurs ; [] |638| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 638,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |638| 
        B         $C$L76,UNC            ; [CPU_] |638| 
        ; branch occurs ; [] |638| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 639,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 639 | if(aCode=='S')                  return F_LS;            // 开激光并
;     | 延迟                                                                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |639| 
        CMPB      AL,#83                ; [CPU_] |639| 
        B         $C$L55,NEQ            ; [CPU_] |639| 
        ; branchcc occurs ; [] |639| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 639,column 21,is_stmt,isa 0
        MOVB      AL,#25                ; [CPU_] |639| 
        B         $C$L76,UNC            ; [CPU_] |639| 
        ; branch occurs ; [] |639| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 640,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 640 | else if(aCode=='F')             return F_LF;    // 关激光并延迟  
;----------------------------------------------------------------------
        CMPB      AL,#70                ; [CPU_] |640| 
        B         $C$L56,NEQ            ; [CPU_] |640| 
        ; branchcc occurs ; [] |640| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 640,column 25,is_stmt,isa 0
        MOVB      AL,#26                ; [CPU_] |640| 
        B         $C$L76,UNC            ; [CPU_] |640| 
        ; branch occurs ; [] |640| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 641,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 641 | else if(aCode=='M')             return F_LM;    // 激光模式设定  
;----------------------------------------------------------------------
        CMPB      AL,#77                ; [CPU_] |641| 
        B         $C$L57,NEQ            ; [CPU_] |641| 
        ; branchcc occurs ; [] |641| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 641,column 25,is_stmt,isa 0
        MOVB      AL,#27                ; [CPU_] |641| 
        B         $C$L76,UNC            ; [CPU_] |641| 
        ; branch occurs ; [] |641| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 642,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 642 | else if(aCode=='I')             return F_LI;    // 激光条件出光  
;----------------------------------------------------------------------
        CMPB      AL,#73                ; [CPU_] |642| 
        B         $C$L58,NEQ            ; [CPU_] |642| 
        ; branchcc occurs ; [] |642| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 642,column 25,is_stmt,isa 0
        MOVB      AL,#51                ; [CPU_] |642| 
        B         $C$L76,UNC            ; [CPU_] |642| 
        ; branch occurs ; [] |642| 
$C$L58:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 643,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 643 | else if(aCode=='G')             return F_LG;    // 启动逻辑分析�
;     | �，数据捕捉                                                       
;----------------------------------------------------------------------
        CMPB      AL,#71                ; [CPU_] |643| 
        B         $C$L75,NEQ            ; [CPU_] |643| 
        ; branchcc occurs ; [] |643| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 643,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 644 | break;                                                                 
; 645 | case 'W':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#52                ; [CPU_] |643| 
        B         $C$L76,UNC            ; [CPU_] |643| 
        ; branch occurs ; [] |643| 
$C$L59:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 646,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | if(!GetChar(&aCode))    return ENDCODE;                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |646| 
        SUBB      XAR4,#1               ; [CPU_U] |646| 
        MOVZ      AR4,AR4               ; [CPU_] |646| 
$C$DW$174	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$174, DW_AT_low_pc(0x00)
	.dwattr $C$DW$174, DW_AT_name("_GetChar")
	.dwattr $C$DW$174, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |646| 
        ; call occurs [#_GetChar] ; [] |646| 
        CMPB      AL,#0                 ; [CPU_] |646| 
        B         $C$L60,NEQ            ; [CPU_] |646| 
        ; branchcc occurs ; [] |646| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 646,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |646| 
        B         $C$L76,UNC            ; [CPU_] |646| 
        ; branch occurs ; [] |646| 
$C$L60:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 647,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | if(aCode == 'D')                return F_WD;    // 设置等待长度  
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |647| 
        CMPB      AL,#68                ; [CPU_] |647| 
        B         $C$L61,NEQ            ; [CPU_] |647| 
        ; branchcc occurs ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 647,column 22,is_stmt,isa 0
        MOVB      AL,#28                ; [CPU_] |647| 
        B         $C$L76,UNC            ; [CPU_] |647| 
        ; branch occurs ; [] |647| 
$C$L61:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 648,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 648 | else if(aCode == 'F')   return F_WF;    // 等待触发条件成立    
;----------------------------------------------------------------------
        CMPB      AL,#70                ; [CPU_] |648| 
        B         $C$L62,NEQ            ; [CPU_] |648| 
        ; branchcc occurs ; [] |648| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 648,column 26,is_stmt,isa 0
        MOVB      AL,#29                ; [CPU_] |648| 
        B         $C$L76,UNC            ; [CPU_] |648| 
        ; branch occurs ; [] |648| 
$C$L62:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 649,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 649 | else if(aCode == 'H')   return F_WH;    // 等待触发条件成立    
;----------------------------------------------------------------------
        CMPB      AL,#72                ; [CPU_] |649| 
        B         $C$L63,NEQ            ; [CPU_] |649| 
        ; branchcc occurs ; [] |649| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 649,column 26,is_stmt,isa 0
        MOVB      AL,#37                ; [CPU_] |649| 
        B         $C$L76,UNC            ; [CPU_] |649| 
        ; branch occurs ; [] |649| 
$C$L63:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 650,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 650 | else if(aCode=='S')     {                                              
;----------------------------------------------------------------------
        CMPB      AL,#83                ; [CPU_] |650| 
        B         $C$L75,NEQ            ; [CPU_] |650| 
        ; branchcc occurs ; [] |650| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 651,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 651 | if(!GetChar(&aCode))    return ENDCODE;         //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |651| 
        SUBB      XAR4,#1               ; [CPU_U] |651| 
        MOVZ      AR4,AR4               ; [CPU_] |651| 
$C$DW$175	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$175, DW_AT_low_pc(0x00)
	.dwattr $C$DW$175, DW_AT_name("_GetChar")
	.dwattr $C$DW$175, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |651| 
        ; call occurs [#_GetChar] ; [] |651| 
        CMPB      AL,#0                 ; [CPU_] |651| 
        B         $C$L64,NEQ            ; [CPU_] |651| 
        ; branchcc occurs ; [] |651| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 651,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |651| 
        B         $C$L76,UNC            ; [CPU_] |651| 
        ; branch occurs ; [] |651| 
$C$L64:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 652,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 652 | if(aCode=='F')                  return F_WSF;                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |652| 
        CMPB      AL,#70                ; [CPU_] |652| 
        B         $C$L65,NEQ            ; [CPU_] |652| 
        ; branchcc occurs ; [] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 652,column 22,is_stmt,isa 0
        MOVB      AL,#41                ; [CPU_] |652| 
        B         $C$L76,UNC            ; [CPU_] |652| 
        ; branch occurs ; [] |652| 
$C$L65:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 653,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 653 | if(aCode=='H')                  return F_WSH;                          
;----------------------------------------------------------------------
        CMPB      AL,#72                ; [CPU_] |653| 
        B         $C$L75,NEQ            ; [CPU_] |653| 
        ; branchcc occurs ; [] |653| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 653,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 656 | break;                                                                 
; 657 | case 'I':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#42                ; [CPU_] |653| 
        B         $C$L76,UNC            ; [CPU_] |653| 
        ; branch occurs ; [] |653| 
$C$L66:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 658,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 658 | if(!GetChar(&aCode))    return ENDCODE;                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |658| 
        SUBB      XAR4,#1               ; [CPU_U] |658| 
        MOVZ      AR4,AR4               ; [CPU_] |658| 
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_GetChar")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |658| 
        ; call occurs [#_GetChar] ; [] |658| 
        CMPB      AL,#0                 ; [CPU_] |658| 
        B         $C$L67,NEQ            ; [CPU_] |658| 
        ; branchcc occurs ; [] |658| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 658,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |658| 
        B         $C$L76,UNC            ; [CPU_] |658| 
        ; branch occurs ; [] |658| 
$C$L67:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 659,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | if(aCode == 'P')                return F_IP;                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |659| 
        CMPB      AL,#80                ; [CPU_] |659| 
        B         $C$L68,NEQ            ; [CPU_] |659| 
        ; branchcc occurs ; [] |659| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 659,column 22,is_stmt,isa 0
        MOVB      AL,#49                ; [CPU_] |659| 
        B         $C$L76,UNC            ; [CPU_] |659| 
        ; branch occurs ; [] |659| 
$C$L68:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 660,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 660 | else if(aCode == 'N')   return F_IN;                                   
;----------------------------------------------------------------------
        CMPB      AL,#78                ; [CPU_] |660| 
        B         $C$L75,NEQ            ; [CPU_] |660| 
        ; branchcc occurs ; [] |660| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 660,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 661 | break;                                                                 
; 662 | case 'T':                                                              
;----------------------------------------------------------------------
        MOVB      AL,#35                ; [CPU_] |660| 
        B         $C$L76,UNC            ; [CPU_] |660| 
        ; branch occurs ; [] |660| 
$C$L69:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 663,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 663 | if(!GetChar(&aCode))    return ENDCODE;                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |663| 
        SUBB      XAR4,#1               ; [CPU_U] |663| 
        MOVZ      AR4,AR4               ; [CPU_] |663| 
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_name("_GetChar")
	.dwattr $C$DW$177, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |663| 
        ; call occurs [#_GetChar] ; [] |663| 
        CMPB      AL,#0                 ; [CPU_] |663| 
        B         $C$L70,NEQ            ; [CPU_] |663| 
        ; branchcc occurs ; [] |663| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 663,column 26,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |663| 
        B         $C$L76,UNC            ; [CPU_] |663| 
        ; branch occurs ; [] |663| 
$C$L70:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 664,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 664 | if(aCode == 'S')                return F_TS;                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |664| 
        CMPB      AL,#83                ; [CPU_] |664| 
        B         $C$L75,NEQ            ; [CPU_] |664| 
        ; branchcc occurs ; [] |664| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 664,column 22,is_stmt,isa 0
;----------------------------------------------------------------------
; 665 | break;                                                                 
; 667 | default:                                                               
; 668 |         break;                                                         
;----------------------------------------------------------------------
        MOVB      AL,#40                ; [CPU_] |664| 
        B         $C$L76,UNC            ; [CPU_] |664| 
        ; branch occurs ; [] |664| 
$C$L71:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 584,column 3,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |584| 
        CMPB      AL,#77                ; [CPU_] |584| 
        B         $C$L73,GT             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#77                ; [CPU_] |584| 
        B         $C$L41,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#74                ; [CPU_] |584| 
        B         $C$L72,GT             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#74                ; [CPU_] |584| 
        B         $C$L49,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#65                ; [CPU_] |584| 
        B         $C$L22,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#67                ; [CPU_] |584| 
        B         $C$L24,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#73                ; [CPU_] |584| 
        B         $C$L66,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        B         $C$L75,UNC            ; [CPU_] |584| 
        ; branch occurs ; [] |584| 
$C$L72:    
        CMPB      AL,#75                ; [CPU_] |584| 
        B         $C$L51,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#76                ; [CPU_] |584| 
        B         $C$L53,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        B         $C$L75,UNC            ; [CPU_] |584| 
        ; branch occurs ; [] |584| 
$C$L73:    
        CMPB      AL,#84                ; [CPU_] |584| 
        B         $C$L74,GT             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#84                ; [CPU_] |584| 
        B         $C$L69,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#80                ; [CPU_] |584| 
        B         $C$L26,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#83                ; [CPU_] |584| 
        B         $C$L36,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        B         $C$L75,UNC            ; [CPU_] |584| 
        ; branch occurs ; [] |584| 
$C$L74:    
        CMPB      AL,#86                ; [CPU_] |584| 
        B         $C$L43,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
        CMPB      AL,#87                ; [CPU_] |584| 
        B         $C$L59,EQ             ; [CPU_] |584| 
        ; branchcc occurs ; [] |584| 
$C$L75:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 671,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 671 | if(!GetChar(&aCode))            return ENDCODE;         //读一� 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |671| 
        SUBB      XAR4,#1               ; [CPU_U] |671| 
        MOVZ      AR4,AR4               ; [CPU_] |671| 
$C$DW$178	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$178, DW_AT_low_pc(0x00)
	.dwattr $C$DW$178, DW_AT_name("_GetChar")
	.dwattr $C$DW$178, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |671| 
        ; call occurs [#_GetChar] ; [] |671| 
        CMPB      AL,#0                 ; [CPU_] |671| 
        B         $C$L71,NEQ            ; [CPU_] |671| 
        ; branchcc occurs ; [] |671| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 671,column 25,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |671| 
        B         $C$L76,UNC            ; [CPU_] |671| 
        ; branch occurs ; [] |671| 
$C$L76:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 674,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$179	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$179, DW_AT_low_pc(0x00)
	.dwattr $C$DW$179, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$159, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$159, DW_AT_TI_end_line(0x2a2)
	.dwattr $C$DW$159, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$159

	.sect	".text"
	.clink
	.global	_GetCmdData

$C$DW$180	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$180, DW_AT_name("GetCmdData")
	.dwattr $C$DW$180, DW_AT_low_pc(_GetCmdData)
	.dwattr $C$DW$180, DW_AT_high_pc(0x00)
	.dwattr $C$DW$180, DW_AT_TI_symbol_name("_GetCmdData")
	.dwattr $C$DW$180, DW_AT_external
	.dwattr $C$DW$180, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$180, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$180, DW_AT_TI_begin_line(0x2a7)
	.dwattr $C$DW$180, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$180, DW_AT_TI_max_frame_size(-16)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 680,column 1,is_stmt,address _GetCmdData,isa 0

	.dwfde $C$DW$CIE, _GetCmdData
$C$DW$181	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$181, DW_AT_name("nCommandID")
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$181, DW_AT_location[DW_OP_reg0]

$C$DW$182	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$182, DW_AT_name("pos")
	.dwattr $C$DW$182, DW_AT_TI_symbol_name("_pos")
	.dwattr $C$DW$182, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$182, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 679 | BOOL GetCmdData(int nCommandID,Cutter4DPos *pos) //Cutter4DPos *pos //
;     | 读座标 GetPosData                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCmdData                   FR SIZE:  14           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 14 Auto,  0 SOE     *
;***************************************************************

_GetCmdData:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -16
$C$DW$183	.dwtag  DW_TAG_variable
	.dwattr $C$DW$183, DW_AT_name("nCommandID")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$183, DW_AT_location[DW_OP_breg20 -1]

$C$DW$184	.dwtag  DW_TAG_variable
	.dwattr $C$DW$184, DW_AT_name("pos")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_pos")
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$184, DW_AT_location[DW_OP_breg20 -4]

$C$DW$185	.dwtag  DW_TAG_variable
	.dwattr $C$DW$185, DW_AT_name("nRet")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$185, DW_AT_location[DW_OP_breg20 -5]

$C$DW$186	.dwtag  DW_TAG_variable
	.dwattr $C$DW$186, DW_AT_name("mpos")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_mpos")
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$186, DW_AT_location[DW_OP_breg20 -14]

        MOV       *-SP[1],AL            ; [CPU_] |680| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |680| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 681,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 681 | BOOL nRet=F_SUCCESS;                                                   
; 682 | Cutter4DPos mpos;                                                      
;----------------------------------------------------------------------
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |681| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 685,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 685 | LastCommand = nCommandID;       //保存命令                         
;----------------------------------------------------------------------
        MOVW      DP,#_LastCommand      ; [CPU_U] 
        MOV       @_LastCommand,AL      ; [CPU_] |685| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 687,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 687 | switch(nCommandID)                                                     
; 689 | case F_AA:                                                             
;----------------------------------------------------------------------
        B         $C$L87,UNC            ; [CPU_] |687| 
        ; branch occurs ; [] |687| 
$C$L77:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 690,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | nRet=GetCoordinate(3,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |690| 
        MOVB      AL,#3                 ; [CPU_] |690| 
        SUBB      XAR4,#14              ; [CPU_U] |690| 
        MOVZ      AR4,AR4               ; [CPU_] |690| 
$C$DW$187	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$187, DW_AT_low_pc(0x00)
	.dwattr $C$DW$187, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$187, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |690| 
        ; call occurs [#_GetCoordinate] ; [] |690| 
        MOV       *-SP[5],AL            ; [CPU_] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 691,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 691 | break;                                                                 
; 692 | case F_PS:                                                             
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |691| 
        ; branch occurs ; [] |691| 
$C$L78:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 693,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 693 | nRet=GetCoordinate(3,&mpos); //                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |693| 
        MOVB      AL,#3                 ; [CPU_] |693| 
        SUBB      XAR4,#14              ; [CPU_U] |693| 
        MOVZ      AR4,AR4               ; [CPU_] |693| 
$C$DW$188	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$188, DW_AT_low_pc(0x00)
	.dwattr $C$DW$188, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$188, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |693| 
        ; call occurs [#_GetCoordinate] ; [] |693| 
        MOV       *-SP[5],AL            ; [CPU_] |693| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 694,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 694 | break;                                                                 
; 695 | case F_PU:                                                             
; 696 | case F_PD:                                                             
; 697 | case F_PH: // 相对位置、功率                                    
; 698 | case F_PW: // 功率、频率                                          
; 699 | case F_WD: //触发长度值 2                                         
; 700 | case F_WSH: //文件循环 终止点，等待触发                    
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |694| 
        ; branch occurs ; [] |694| 
$C$L79:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 701,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 701 | nRet=GetCoordinate(2,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |701| 
        MOVB      AL,#2                 ; [CPU_] |701| 
        SUBB      XAR4,#14              ; [CPU_U] |701| 
        MOVZ      AR4,AR4               ; [CPU_] |701| 
$C$DW$189	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$189, DW_AT_low_pc(0x00)
	.dwattr $C$DW$189, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$189, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |701| 
        ; call occurs [#_GetCoordinate] ; [] |701| 
        MOV       *-SP[5],AL            ; [CPU_] |701| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 702,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 702 | break;                                                                 
; 704 | case F_PL:      // 样 片 序 号                                     
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |702| 
        ; branch occurs ; [] |702| 
$C$L80:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 705,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 705 | nRet=GetCoordinate(2,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |705| 
        MOVB      AL,#2                 ; [CPU_] |705| 
        SUBB      XAR4,#14              ; [CPU_U] |705| 
        MOVZ      AR4,AR4               ; [CPU_] |705| 
$C$DW$190	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$190, DW_AT_low_pc(0x00)
	.dwattr $C$DW$190, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$190, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |705| 
        ; call occurs [#_GetCoordinate] ; [] |705| 
        MOV       *-SP[5],AL            ; [CPU_] |705| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 706,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 706 | break;                                                                 
; 708 | case F_PY: // 转角延迟时间                                       
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |706| 
        ; branch occurs ; [] |706| 
$C$L81:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 709,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 709 | nRet=GetCoordinate(1,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |709| 
        MOVB      AL,#1                 ; [CPU_] |709| 
        SUBB      XAR4,#14              ; [CPU_U] |709| 
        MOVZ      AR4,AR4               ; [CPU_] |709| 
$C$DW$191	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$191, DW_AT_low_pc(0x00)
	.dwattr $C$DW$191, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$191, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |709| 
        ; call occurs [#_GetCoordinate] ; [] |709| 
        MOV       *-SP[5],AL            ; [CPU_] |709| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 710,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 710 | break;                                                                 
; 711 | case F_PR:      //功率梯度，4 字                                 
; 712 | case F_VR:      //速度梯度，4                                     
; 713 | case F_CI: // 4                                                        
; 714 | case F_PO: // 打标基线                                             
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |710| 
        ; branch occurs ; [] |710| 
$C$L82:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 715,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 715 | nRet=GetCoordinate(4,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |715| 
        MOVB      AL,#4                 ; [CPU_] |715| 
        SUBB      XAR4,#14              ; [CPU_U] |715| 
        MOVZ      AR4,AR4               ; [CPU_] |715| 
$C$DW$192	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$192, DW_AT_low_pc(0x00)
	.dwattr $C$DW$192, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$192, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |715| 
        ; call occurs [#_GetCoordinate] ; [] |715| 
        MOV       *-SP[5],AL            ; [CPU_] |715| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 716,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 716 | break;                                                                 
; 717 | case F_SCX:     // 扫描终点坐标 1                                
; 718 | case F_SCY: // 1                                                       
; 719 | case F_MK: //标刻延迟 1                                            
; 720 | case F_VSA: //最大速度设置 1                                     
; 721 | case F_VSB: //限速行千分比                                       
; 722 | case F_VSC: //空走速度                                             
; 723 | case F_JM: //跳转延迟 1                                            
; 724 | case F_KT: //保持时间 1                                            
; 725 | case F_LS: //激光出光延迟 1                                      
; 726 | case F_LF: //激光关光延迟 1                                      
; 727 | case F_LI: // 激光条件出光延迟 1                               
; 728 | case F_LM: //激光模式设定 1                                      
; 729 | case F_LG: //// 启动内置逻辑分析仪, 进行数据捕捉        
; 730 | case F_WSF: // 文件循环 起始点                                  
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |716| 
        ; branch occurs ; [] |716| 
$C$L83:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 731,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 731 | nRet=GetCoordinate(1,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |731| 
        MOVB      AL,#1                 ; [CPU_] |731| 
        SUBB      XAR4,#14              ; [CPU_U] |731| 
        MOVZ      AR4,AR4               ; [CPU_] |731| 
$C$DW$193	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$193, DW_AT_low_pc(0x00)
	.dwattr $C$DW$193, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$193, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |731| 
        ; call occurs [#_GetCoordinate] ; [] |731| 
        MOV       *-SP[5],AL            ; [CPU_] |731| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 732,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 732 | break;                                                                 
; 734 | case F_TS: // 时间打标码                                          
; 735 | case F_WF: // 等待触发，无数据                                 
; 736 | case F_WH: // 等待硬件触发，无数据                           
; 737 | case F_IN:                                                             
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |732| 
        ; branch occurs ; [] |732| 
$C$L84:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 738,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 738 | return nRet;  // 直接返回                                          
; 740 | case F_IP:  //单位设置，4                                         
; 741 | case F_SCA:     //单位设置，4                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |738| 
        B         $C$L91,UNC            ; [CPU_] |738| 
        ; branch occurs ; [] |738| 
$C$L85:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 742,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 742 | nRet=GetCoordinate(4,&mpos);                                           
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |742| 
        MOVB      AL,#4                 ; [CPU_] |742| 
        SUBB      XAR4,#14              ; [CPU_U] |742| 
        MOVZ      AR4,AR4               ; [CPU_] |742| 
$C$DW$194	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$194, DW_AT_low_pc(0x00)
	.dwattr $C$DW$194, DW_AT_name("_GetCoordinate")
	.dwattr $C$DW$194, DW_AT_TI_call

        LCR       #_GetCoordinate       ; [CPU_] |742| 
        ; call occurs [#_GetCoordinate] ; [] |742| 
        MOV       *-SP[5],AL            ; [CPU_] |742| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 743,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 743 | break;                                                                 
; 745 | default:                                                               
;----------------------------------------------------------------------
        B         $C$L90,UNC            ; [CPU_] |743| 
        ; branch occurs ; [] |743| 
$C$L86:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 747,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 747 | return F_NEWCOMMAND;    //新命令，不认识                        
;----------------------------------------------------------------------
        MOVB      AL,#34                ; [CPU_] |747| 
        B         $C$L91,UNC            ; [CPU_] |747| 
        ; branch occurs ; [] |747| 
$C$L87:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 687,column 2,is_stmt,isa 0
        CMPB      AL,#51                ; [CPU_] |687| 
        B         $C$L88,GT             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        CMPB      AL,#51                ; [CPU_] |687| 
        B         $C$L83,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        MOV       AH,AL                 ; [CPU_] |687| 
        ADDB      AH,#-4                ; [CPU_] |687| 
        CMPB      AH,#38                ; [CPU_] |687| 
        B         $C$L89,LOS            ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        CMPB      AL,#49                ; [CPU_] |687| 
        B         $C$L85,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        CMPB      AL,#50                ; [CPU_] |687| 
        B         $C$L83,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        B         $C$L86,UNC            ; [CPU_] |687| 
        ; branch occurs ; [] |687| 
$C$L88:    
        CMPB      AL,#52                ; [CPU_] |687| 
        B         $C$L83,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        CMPB      AL,#53                ; [CPU_] |687| 
        B         $C$L80,EQ             ; [CPU_] |687| 
        ; branchcc occurs ; [] |687| 
        B         $C$L86,UNC            ; [CPU_] |687| 
        ; branch occurs ; [] |687| 
$C$L89:    
        ADDB      AL,#-4                ; [CPU_] |687| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR7,#$C$SW1          ; [CPU_U] |687| 
        MOV       ACC,AL << #1          ; [CPU_] |687| 
        MOV       ACC,AL                ; [CPU_] |687| 
        ADDL      XAR7,ACC              ; [CPU_] |687| 
        MOVL      XAR7,*XAR7            ; [CPU_] |687| 
        LB        *XAR7                 ; [CPU_] |687| 
        ; branch occurs ; [] |687| 
	.sect	".switch:_GetCmdData"
	.clink
$C$SW1:	.long	$C$L77	; 4
	.long	$C$L86	; 0
	.long	$C$L82	; 6
	.long	$C$L79	; 7
	.long	$C$L86	; 0
	.long	$C$L79	; 9
	.long	$C$L79	; 10
	.long	$C$L79	; 11
	.long	$C$L81	; 12
	.long	$C$L82	; 13
	.long	$C$L85	; 14
	.long	$C$L86	; 0
	.long	$C$L86	; 0
	.long	$C$L83	; 17
	.long	$C$L83	; 18
	.long	$C$L83	; 19
	.long	$C$L83	; 20
	.long	$C$L83	; 21
	.long	$C$L82	; 22
	.long	$C$L83	; 23
	.long	$C$L83	; 24
	.long	$C$L83	; 25
	.long	$C$L83	; 26
	.long	$C$L83	; 27
	.long	$C$L79	; 28
	.long	$C$L84	; 29
	.long	$C$L86	; 0
	.long	$C$L86	; 0
	.long	$C$L86	; 0
	.long	$C$L86	; 0
	.long	$C$L86	; 0
	.long	$C$L84	; 35
	.long	$C$L86	; 0
	.long	$C$L84	; 37
	.long	$C$L78	; 38
	.long	$C$L82	; 39
	.long	$C$L84	; 40
	.long	$C$L83	; 41
	.long	$C$L79	; 42
	.sect	".text"
$C$L90:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 749,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 749 | *pos = mpos;                                                           
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |749| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |749| 
        SUBB      XAR5,#14              ; [CPU_U] |749| 
        MOVZ      AR7,AR5               ; [CPU_] |749| 
        RPT       #7
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |749| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 750,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 750 | return nRet;    //F_SUCCESS;                                           
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |750| 
$C$L91:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 751,column 1,is_stmt,isa 0
        SUBB      SP,#14                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$195	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$195, DW_AT_low_pc(0x00)
	.dwattr $C$DW$195, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$180, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$180, DW_AT_TI_end_line(0x2ef)
	.dwattr $C$DW$180, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$180

	.sect	".text"
	.clink
	.global	_GetCircleEndPoint

$C$DW$196	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$196, DW_AT_name("GetCircleEndPoint")
	.dwattr $C$DW$196, DW_AT_low_pc(_GetCircleEndPoint)
	.dwattr $C$DW$196, DW_AT_high_pc(0x00)
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_GetCircleEndPoint")
	.dwattr $C$DW$196, DW_AT_external
	.dwattr $C$DW$196, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$196, DW_AT_TI_begin_line(0x2f2)
	.dwattr $C$DW$196, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$196, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 755,column 1,is_stmt,address _GetCircleEndPoint,isa 0

	.dwfde $C$DW$CIE, _GetCircleEndPoint
$C$DW$197	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$197, DW_AT_name("pline")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_pline")
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$197, DW_AT_location[DW_OP_reg12]

$C$DW$198	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$198, DW_AT_name("rx")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_rx")
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$198, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$199	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$199, DW_AT_name("angle0")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_angle0")
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$199, DW_AT_location[DW_OP_regx 0x2f]

;----------------------------------------------------------------------
; 754 | void    GetCircleEndPoint(pHpglLine pline,float rx,float angle0)
;     |  //计算起刀位置,起点角度为0.0度(CIRCLEANGLE0)              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCircleEndPoint            FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_GetCircleEndPoint:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$200	.dwtag  DW_TAG_variable
	.dwattr $C$DW$200, DW_AT_name("pline")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_pline")
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$200, DW_AT_location[DW_OP_breg20 -2]

$C$DW$201	.dwtag  DW_TAG_variable
	.dwattr $C$DW$201, DW_AT_name("rx")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_rx")
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$201, DW_AT_location[DW_OP_breg20 -4]

$C$DW$202	.dwtag  DW_TAG_variable
	.dwattr $C$DW$202, DW_AT_name("angle0")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_angle0")
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$202, DW_AT_location[DW_OP_breg20 -6]

$C$DW$203	.dwtag  DW_TAG_variable
	.dwattr $C$DW$203, DW_AT_name("r")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_r")
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$203, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 756 | float r;                                                               
;----------------------------------------------------------------------
        MOV32     *-SP[6],R1H           ; [CPU_] |755| 
        MOV32     *-SP[4],R0H           ; [CPU_] |755| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |755| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 757,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 757 | r = fabs(rx);                                                          
;----------------------------------------------------------------------
        ABSF32    R0H,R0H               ; [CPU_] |757| 
        MOV32     *-SP[8],R0H           ; [CPU_] |757| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 758,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 758 | pline->Pos.LxPos = pline->centerx + r*cos(angle0);      //设终点,起
;     | 点角度为0.0度                                                     
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[6]           ; [CPU_] |758| 
$C$DW$204	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$204, DW_AT_low_pc(0x00)
	.dwattr $C$DW$204, DW_AT_name("_cos")
	.dwattr $C$DW$204, DW_AT_TI_call

        LCR       #_cos                 ; [CPU_] |758| 
        ; call occurs [#_cos] ; [] |758| 
        MOVB      ACC,#20               ; [CPU_] |758| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |758| 
        MOVL      XAR4,ACC              ; [CPU_] |758| 
        MOV32     R1H,*-SP[8]           ; [CPU_] |758| 
        MPYF32    R0H,R0H,R1H           ; [CPU_] |758| 
        MOVB      ACC,#8                ; [CPU_] |758| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |758| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |758| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |758| 
        F32TOI32  R0H,R0H               ; [CPU_] |758| 
        MOVL      XAR4,ACC              ; [CPU_] |758| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |758| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 759,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 759 | pline->Pos.LyPos = pline->centery + r*sin(angle0);                     
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[6]           ; [CPU_] |759| 
$C$DW$205	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$205, DW_AT_low_pc(0x00)
	.dwattr $C$DW$205, DW_AT_name("_sin")
	.dwattr $C$DW$205, DW_AT_TI_call

        LCR       #_sin                 ; [CPU_] |759| 
        ; call occurs [#_sin] ; [] |759| 
        MOVB      ACC,#22               ; [CPU_] |759| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |759| 
        MOVL      XAR4,ACC              ; [CPU_] |759| 
        MOV32     R1H,*-SP[8]           ; [CPU_] |759| 
        MPYF32    R0H,R0H,R1H           ; [CPU_] |759| 
        MOVB      ACC,#10               ; [CPU_] |759| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |759| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |759| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |759| 
        F32TOI32  R0H,R0H               ; [CPU_] |759| 
        MOVL      XAR4,ACC              ; [CPU_] |759| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |759| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 760,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$206	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$206, DW_AT_low_pc(0x00)
	.dwattr $C$DW$206, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$196, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$196, DW_AT_TI_end_line(0x2f8)
	.dwattr $C$DW$196, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$196

	.sect	".text"
	.clink
	.global	_CircleCtrWordDeal

$C$DW$207	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$207, DW_AT_name("CircleCtrWordDeal")
	.dwattr $C$DW$207, DW_AT_low_pc(_CircleCtrWordDeal)
	.dwattr $C$DW$207, DW_AT_high_pc(0x00)
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_CircleCtrWordDeal")
	.dwattr $C$DW$207, DW_AT_external
	.dwattr $C$DW$207, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$207, DW_AT_TI_begin_line(0x2fa)
	.dwattr $C$DW$207, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$207, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 763,column 1,is_stmt,address _CircleCtrWordDeal,isa 0

	.dwfde $C$DW$CIE, _CircleCtrWordDeal
;----------------------------------------------------------------------
; 762 | void CircleCtrWordDeal(void)  // nRuDao                                
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CircleCtrWordDeal            FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CircleCtrWordDeal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 764,column 1,is_stmt,isa 0
$C$DW$208	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$208, DW_AT_low_pc(0x00)
	.dwattr $C$DW$208, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$207, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$207, DW_AT_TI_end_line(0x2fc)
	.dwattr $C$DW$207, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$207

	.sect	".text"
	.clink
	.global	_GetHpglLine

$C$DW$209	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$209, DW_AT_name("GetHpglLine")
	.dwattr $C$DW$209, DW_AT_low_pc(_GetHpglLine)
	.dwattr $C$DW$209, DW_AT_high_pc(0x00)
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_GetHpglLine")
	.dwattr $C$DW$209, DW_AT_external
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$209, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$209, DW_AT_TI_begin_line(0x31b)
	.dwattr $C$DW$209, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$209, DW_AT_TI_max_frame_size(-64)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 796,column 1,is_stmt,address _GetHpglLine,isa 0

	.dwfde $C$DW$CIE, _GetHpglLine
$C$DW$210	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$210, DW_AT_name("hpos")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_hpos")
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$210, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 795 | unsigned int GetHpglLine(HpglLine *hpos)                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetHpglLine                  FR SIZE:  62           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 61 Auto,  0 SOE     *
;***************************************************************

_GetHpglLine:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#62                ; [CPU_U] 
	.dwcfi	cfa_offset, -64
$C$DW$211	.dwtag  DW_TAG_variable
	.dwattr $C$DW$211, DW_AT_name("hpos")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_hpos")
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$211, DW_AT_location[DW_OP_breg20 -2]

$C$DW$212	.dwtag  DW_TAG_variable
	.dwattr $C$DW$212, DW_AT_name("aRet")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_aRet")
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$212, DW_AT_location[DW_OP_breg20 -3]

$C$DW$213	.dwtag  DW_TAG_variable
	.dwattr $C$DW$213, DW_AT_name("nRet")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$213, DW_AT_location[DW_OP_breg20 -4]

$C$DW$214	.dwtag  DW_TAG_variable
	.dwattr $C$DW$214, DW_AT_name("oldpos")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_oldpos")
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$214, DW_AT_location[DW_OP_breg20 -46]

$C$DW$215	.dwtag  DW_TAG_variable
	.dwattr $C$DW$215, DW_AT_name("x1")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_x1")
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$215, DW_AT_location[DW_OP_breg20 -48]

$C$DW$216	.dwtag  DW_TAG_variable
	.dwattr $C$DW$216, DW_AT_name("y1")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_y1")
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$216, DW_AT_location[DW_OP_breg20 -50]

$C$DW$217	.dwtag  DW_TAG_variable
	.dwattr $C$DW$217, DW_AT_name("temp")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$217, DW_AT_location[DW_OP_breg20 -58]

$C$DW$218	.dwtag  DW_TAG_variable
	.dwattr $C$DW$218, DW_AT_name("dataaddr")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_dataaddr")
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$218, DW_AT_location[DW_OP_breg20 -60]

$C$DW$219	.dwtag  DW_TAG_variable
	.dwattr $C$DW$219, DW_AT_name("bFilehigh_bak")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_bFilehigh_bak")
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$219, DW_AT_location[DW_OP_breg20 -61]

;----------------------------------------------------------------------
; 797 | unsigned int aRet;                                                     
; 798 | int nRet;                                                              
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |796| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 799,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 799 | HpglLine oldpos = *hpos;                                               
; 800 | I32 x1,y1;                                                             
; 801 | Cutter4DPos temp;                                                      
; 802 | unsigned char * dataaddr;                                              
; 803 | int bFilehigh_bak;                                                     
; 807 | //---- 保存 DataHead , HpglVarBlock 为中断恢复用 ------------  
; 808 | //      hpos->Hpgl_Zcom = HPGLCoffsetAnglet;    // 合并 zcom. 取 HPG
;     | L 设定的 方向偏转值                                            
; 809 | //HpglVarBlock_bak = HpglVarBlock;                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |799| 
        MOVL      XAR7,*-SP[2]          ; [CPU_] |799| 
        SUBB      XAR4,#46              ; [CPU_U] |799| 
        MOVZ      AR4,AR4               ; [CPU_] |799| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |799| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 810,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 810 | dataaddr = DataHead;                                                   
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,@_DataHead        ; [CPU_] |810| 
        MOVL      *-SP[60],ACC          ; [CPU_] |810| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 811,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 811 | bFilehigh_bak = bFilehigh;                                             
; 813 | //--------------------------------------                               
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh        ; [CPU_U] 
        MOV       AL,@_bFilehigh        ; [CPU_] |811| 
        MOV       *-SP[61],AL           ; [CPU_] |811| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 814,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 814 | if(!m_bComma)           aRet = MC_ReadCommand();        //非逗号结�
;     | ��,可读: PU,PD,PA,PG等命令                                        
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       AL,@_m_bComma         ; [CPU_] |814| 
        B         $C$L92,NEQ            ; [CPU_] |814| 
        ; branchcc occurs ; [] |814| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 814,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 815 | else                                                                   
;----------------------------------------------------------------------
$C$DW$220	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$220, DW_AT_low_pc(0x00)
	.dwattr $C$DW$220, DW_AT_name("_MC_ReadCommand")
	.dwattr $C$DW$220, DW_AT_TI_call

        LCR       #_MC_ReadCommand      ; [CPU_] |814| 
        ; call occurs [#_MC_ReadCommand] ; [] |814| 
        MOV       *-SP[3],AL            ; [CPU_] |814| 
        B         $C$L93,UNC            ; [CPU_] |814| 
        ; branch occurs ; [] |814| 
$C$L92:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 817,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 817 | aRet=LastCommand;                                                      
; 820 | //---------------------normal--instruct--------------------------------
;     | ------                                                                 
; 821 | //hpos->du = 0 ;                                                       
; 822 | //hpos->dv = 0 ;                                                       
;----------------------------------------------------------------------
        MOV       AL,@_LastCommand      ; [CPU_] |817| 
        MOV       *-SP[3],AL            ; [CPU_] |817| 
$C$L93:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 823,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 823 | hpos->nCommandID = aRet;                                               
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |823| 
        MOV       AL,*-SP[3]            ; [CPU_] |823| 
        MOV       *+XAR4[0],AL          ; [CPU_] |823| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 824,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 824 | switch(aRet)  //GetCmdData                                             
; 826 | case F_PS:                                                             
;----------------------------------------------------------------------
        B         $C$L114,UNC           ; [CPU_] |824| 
        ; branch occurs ; [] |824| 
$C$L94:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 827,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 827 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |827| 
        MOV       AL,*-SP[3]            ; [CPU_] |827| 
        SUBB      XAR4,#58              ; [CPU_U] |827| 
        MOVZ      AR4,AR4               ; [CPU_] |827| 
$C$DW$221	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$221, DW_AT_low_pc(0x00)
	.dwattr $C$DW$221, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$221, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |827| 
        ; call occurs [#_GetCmdData] ; [] |827| 
        CMPB      AL,#1                 ; [CPU_] |827| 
        MOV       *-SP[4],AL            ; [CPU_] |827| 
        B         $C$L120,NEQ           ; [CPU_] |827| 
        ; branchcc occurs ; [] |827| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 828,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 828 | if(!bCharscan)  { SerNum = temp.X; bCharscan = 1; }// 标号内容     
;----------------------------------------------------------------------
        MOVW      DP,#_bCharscan        ; [CPU_U] 
        MOV       AL,@_bCharscan        ; [CPU_] |828| 
        B         $C$L95,NEQ            ; [CPU_] |828| 
        ; branchcc occurs ; [] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 828,column 21,is_stmt,isa 0
        MOV       AL,*-SP[58]           ; [CPU_] |828| 
        MOV       @_SerNum,AL           ; [CPU_] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 828,column 38,is_stmt,isa 0
        MOVB      @_bCharscan,#1,UNC    ; [CPU_] |828| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 828,column 53,is_stmt,isa 0
        B         $C$L96,UNC            ; [CPU_] |828| 
        ; branch occurs ; [] |828| 
$C$L95:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 829,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 829 | else                    { SerNum++;  }                                 
;----------------------------------------------------------------------
        INC       @_SerNum              ; [CPU_] |829| 
$C$L96:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 830,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 830 | NumDispps       = temp.Y*Filefactor; // 间距                         
;----------------------------------------------------------------------
        MOVW      DP,#_m_Para+4         ; [CPU_U] 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |830| 
        MOV32     R1H,@_m_Para+4        ; [CPU_] |830| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |830| 
        NOP       ; [CPU_] 
        F32TOUI16 R0H,R0H               ; [CPU_] |830| 
        NOP       ; [CPU_] 
        MOVW      DP,#_NumDispps        ; [CPU_U] 
        MOV32     ACC,R0H               ; [CPU_] |830| 
        MOV       @_NumDispps,AL        ; [CPU_] |830| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 831,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 831 | NumCnt          = temp.Z;       // 每打标的字符值               
;----------------------------------------------------------------------
        MOV       AL,*-SP[54]           ; [CPU_] |831| 
        MOV       @_NumCnt,AL           ; [CPU_] |831| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 832,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 832 | hpos->centerx   = temp.X;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |832| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |832| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |832| 
        MOVL      XAR4,ACC              ; [CPU_] |832| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |832| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 833,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 833 | hpos->centery   = temp.Y;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |833| 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |833| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |833| 
        MOVL      XAR4,ACC              ; [CPU_] |833| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |833| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 834,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 834 | hpos->TuDu              = temp.Z;                                      
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[54]         ; [CPU_] |834| 
        MOVB      ACC,#18               ; [CPU_] |834| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |834| 
        MOVL      XAR4,ACC              ; [CPU_] |834| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |834| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 835,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 835 | return F_SINGLECOMMAND; // 转打标                                   
; 837 | break;                                                                 
; 838 | case F_PO:  // 标签位置及方向                                   
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |835| 
        B         $C$L121,UNC           ; [CPU_] |835| 
        ; branch occurs ; [] |835| 
$C$L97:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 839,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 839 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |839| 
        MOV       AL,*-SP[3]            ; [CPU_] |839| 
        SUBB      XAR4,#58              ; [CPU_U] |839| 
        MOVZ      AR4,AR4               ; [CPU_] |839| 
$C$DW$222	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$222, DW_AT_low_pc(0x00)
	.dwattr $C$DW$222, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$222, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |839| 
        ; call occurs [#_GetCmdData] ; [] |839| 
        CMPB      AL,#1                 ; [CPU_] |839| 
        MOV       *-SP[4],AL            ; [CPU_] |839| 
        B         $C$L120,NEQ           ; [CPU_] |839| 
        ; branchcc occurs ; [] |839| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 840,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 840 | TableOffsetx = temp.X * Filefactor; // 标签位置， 文件单位换�
;     | ��为 pps                                                              
;----------------------------------------------------------------------
        MOVW      DP,#_m_Para+4         ; [CPU_U] 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |840| 
        MOV32     R1H,@_m_Para+4        ; [CPU_] |840| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |840| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |840| 
        MOVW      DP,#_TableOffsetx     ; [CPU_U] 
        MOV32     @_TableOffsetx,R0H    ; [CPU_] |840| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 841,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 841 | TableOffsety = temp.Y * Filefactor; // 标签位置， 文件单位换�
;     | ��为 pps                                                              
;----------------------------------------------------------------------
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |841| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |841| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |841| 
        NOP       ; [CPU_] 
        MOV32     @_TableOffsety,R0H    ; [CPU_] |841| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 842,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 842 | TableDirect = GetLineDirection(temp.X,temp.Y,temp.Z,temp.U);           
;----------------------------------------------------------------------
        I32TOF32  R2H,*-SP[54]          ; [CPU_] |842| 
        I32TOF32  R3H,*-SP[52]          ; [CPU_] |842| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |842| 
        I32TOF32  R1H,*-SP[56]          ; [CPU_] |842| 
$C$DW$223	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$223, DW_AT_low_pc(0x00)
	.dwattr $C$DW$223, DW_AT_name("_GetLineDirection")
	.dwattr $C$DW$223, DW_AT_TI_call

        LCR       #_GetLineDirection    ; [CPU_] |842| 
        ; call occurs [#_GetLineDirection] ; [] |842| 
        MOVW      DP,#_TableDirect      ; [CPU_U] 
        MOV32     @_TableDirect,R0H     ; [CPU_] |842| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 844,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 844 | break;                                                                 
; 845 | case F_TS:                                                             
; 846 | break;                                                                 
; 847 | //-------- 后面必须跟随坐标 ， 否则 忽略 -------------    
; 848 | case F_PH:      // 扫描点功率值， x--位置、y--功率         
; 849 | case F_PD: // 线 条 2                                                
; 850 | case F_PU:  // pu 跳转 2                                             
;----------------------------------------------------------------------
        B         $C$L120,UNC           ; [CPU_] |844| 
        ; branch occurs ; [] |844| 
$C$L98:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 851,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 851 | hpos->lastPos = hpos->Pos; //终点改为起点                        
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |851| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |851| 
        MOVL      XAR7,ACC              ; [CPU_] |851| 
        MOVB      ACC,#4                ; [CPU_] |851| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |851| 
        MOVL      XAR4,ACC              ; [CPU_] |851| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |851| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 852,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 852 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {       //取座标点 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |852| 
        MOV       AL,*-SP[3]            ; [CPU_] |852| 
        SUBB      XAR4,#58              ; [CPU_U] |852| 
        MOVZ      AR4,AR4               ; [CPU_] |852| 
$C$DW$224	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$224, DW_AT_low_pc(0x00)
	.dwattr $C$DW$224, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$224, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |852| 
        ; call occurs [#_GetCmdData] ; [] |852| 
        MOV       *-SP[4],AL            ; [CPU_] |852| 
        CMPB      AL,#1                 ; [CPU_] |852| 
        B         $C$L120,NEQ           ; [CPU_] |852| 
        ; branchcc occurs ; [] |852| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 853,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 853 | if(aRet == F_PH) {                                                     
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |853| 
        CMPB      AL,#10                ; [CPU_] |853| 
        B         $C$L99,NEQ            ; [CPU_] |853| 
        ; branchcc occurs ; [] |853| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 854,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 854 | hpos->centerx   = temp.X;  // 座标                                   
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |854| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |854| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |854| 
        MOVL      XAR4,ACC              ; [CPU_] |854| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |854| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 855,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 855 | hpos->centery   = temp.Y;  // 功率                                   
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |855| 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |855| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |855| 
        MOVL      XAR4,ACC              ; [CPU_] |855| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |855| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 856,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 856 | }else{                                                                 
;----------------------------------------------------------------------
        B         $C$L100,UNC           ; [CPU_] |856| 
        ; branch occurs ; [] |856| 
$C$L99:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 857,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 857 | hpos->Pos.LxPos = temp.X;                                              
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[58]         ; [CPU_] |857| 
        MOVB      ACC,#8                ; [CPU_] |857| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |857| 
        MOVL      XAR4,ACC              ; [CPU_] |857| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |857| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 858,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 858 | hpos->Pos.LyPos = temp.Y;                                              
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[56]         ; [CPU_] |858| 
        MOVB      ACC,#10               ; [CPU_] |858| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |858| 
        MOVL      XAR4,ACC              ; [CPU_] |858| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |858| 
$C$L100:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 860,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 860 | return F_MUTIPLCOMMAND;         //返回带座标命令                
; 862 | break;                                                                 
; 864 | case F_AA: //圆弧                                                    
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |860| 
        B         $C$L121,UNC           ; [CPU_] |860| 
        ; branch occurs ; [] |860| 
$C$L101:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 865,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 865 | hpos->lastPos = hpos->Pos; //终点改为起点                        
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |865| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |865| 
        MOVL      XAR7,ACC              ; [CPU_] |865| 
        MOVB      ACC,#4                ; [CPU_] |865| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |865| 
        MOVL      XAR4,ACC              ; [CPU_] |865| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |865| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 866,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 866 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {       //取座标点 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |866| 
        MOV       AL,*-SP[3]            ; [CPU_] |866| 
        SUBB      XAR4,#58              ; [CPU_U] |866| 
        MOVZ      AR4,AR4               ; [CPU_] |866| 
$C$DW$225	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$225, DW_AT_low_pc(0x00)
	.dwattr $C$DW$225, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$225, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |866| 
        ; call occurs [#_GetCmdData] ; [] |866| 
        MOV       *-SP[4],AL            ; [CPU_] |866| 
        CMPB      AL,#1                 ; [CPU_] |866| 
        B         $C$L120,NEQ           ; [CPU_] |866| 
        ; branchcc occurs ; [] |866| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 867,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 867 | hpos->Pos.LxPos = temp.X;                                              
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[58]         ; [CPU_] |867| 
        MOVB      ACC,#8                ; [CPU_] |867| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |867| 
        MOVL      XAR4,ACC              ; [CPU_] |867| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |867| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 868,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 868 | hpos->Pos.LyPos = temp.Y;                                              
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[56]         ; [CPU_] |868| 
        MOVB      ACC,#10               ; [CPU_] |868| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |868| 
        MOVL      XAR4,ACC              ; [CPU_] |868| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |868| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 869,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 869 | hpos->TuDu              = temp.Z;  //取突度                         
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[54]         ; [CPU_] |869| 
        MOVB      ACC,#18               ; [CPU_] |869| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |869| 
        MOVL      XAR4,ACC              ; [CPU_] |869| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |869| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 870,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 870 | hpos->r                 = hpos->TuDu; //半径                         
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |870| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |870| 
        MOVL      XAR4,ACC              ; [CPU_] |870| 
        MOVB      ACC,#24               ; [CPU_] |870| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |870| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |870| 
        MOVL      XAR4,ACC              ; [CPU_] |870| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |870| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 871,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 871 | return F_MUTIPLCOMMAND;         //返回带座标命令                
; 873 | break;                                                                 
; 875 | //----------------取圆数据-------------------                      
; 876 | case F_CI:      //圆,圆起点角不可变, 固定 0.0度             
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |871| 
        B         $C$L121,UNC           ; [CPU_] |871| 
        ; branch occurs ; [] |871| 
$C$L102:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 877,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 877 | hpos->lastPos = hpos->Pos; // 圆心                                   
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |877| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |877| 
        MOVL      XAR7,ACC              ; [CPU_] |877| 
        MOVB      ACC,#4                ; [CPU_] |877| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |877| 
        MOVL      XAR4,ACC              ; [CPU_] |877| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |877| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 878,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 878 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {       //取座标点 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |878| 
        MOV       AL,*-SP[3]            ; [CPU_] |878| 
        SUBB      XAR4,#58              ; [CPU_U] |878| 
        MOVZ      AR4,AR4               ; [CPU_] |878| 
$C$DW$226	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$226, DW_AT_low_pc(0x00)
	.dwattr $C$DW$226, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$226, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |878| 
        ; call occurs [#_GetCmdData] ; [] |878| 
        MOV       *-SP[4],AL            ; [CPU_] |878| 
        CMPB      AL,#1                 ; [CPU_] |878| 
        B         $C$L103,NEQ           ; [CPU_] |878| 
        ; branchcc occurs ; [] |878| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 879,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 879 | hpos->centerx   = temp.X;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |879| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |879| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |879| 
        MOVL      XAR4,ACC              ; [CPU_] |879| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |879| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 880,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 880 | hpos->centery   = temp.Y;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |880| 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |880| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |880| 
        MOVL      XAR4,ACC              ; [CPU_] |880| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |880| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 881,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 881 | hpos->TuDu              = temp.Z;  //取突度                         
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[54]         ; [CPU_] |881| 
        MOVB      ACC,#18               ; [CPU_] |881| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |881| 
        MOVL      XAR4,ACC              ; [CPU_] |881| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |881| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 882,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 882 | HpglCircleCtrWord = temp.U;     // 圆 控 制 字，暂时无用 （�
;     | �作用）                                                             
;----------------------------------------------------------------------
        MOVW      DP,#_HpglCircleCtrWord ; [CPU_U] 
        MOVL      ACC,*-SP[52]          ; [CPU_] |882| 
        MOVL      @_HpglCircleCtrWord,ACC ; [CPU_] |882| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 883,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 883 | hpos->r = hpos->TuDu; //半径                                         
; 884 | // 计算 pos 位置                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |883| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |883| 
        MOVL      XAR4,ACC              ; [CPU_] |883| 
        MOVB      ACC,#24               ; [CPU_] |883| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |883| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |883| 
        MOVL      XAR4,ACC              ; [CPU_] |883| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |883| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 885,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 885 | hpos->angle0 = 0.0;  hpos->anglet = 0.0; // 初始化 角度值        
;----------------------------------------------------------------------
        MOVB      ACC,#12               ; [CPU_] |885| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |885| 
        MOVL      XAR4,ACC              ; [CPU_] |885| 
        ZERO      R0H                   ; [CPU_] |885| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |885| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 885,column 25,is_stmt,isa 0
        MOVB      ACC,#14               ; [CPU_] |885| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |885| 
        MOVL      XAR4,ACC              ; [CPU_] |885| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |885| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 886,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 886 | GetCircleEndPoint(hpos,fabs(hpos->r),CIRCLEANGLE0);     //pos 起点与
;     | 终点 计算起刀位置,起点角度为0.0度(CIRCLEANGLE0)          
; 887 | //------计算到其它变量中----------------                       
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |886| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |886| 
        MOVL      XAR4,ACC              ; [CPU_] |886| 
        MOVIZ     R1H,#15948            ; [CPU_] |886| 
        MOVXI     R1H,#52429            ; [CPU_] |886| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |886| 
        ABSF32    R0H,R0H               ; [CPU_] |886| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |886| 
$C$DW$227	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$227, DW_AT_low_pc(0x00)
	.dwattr $C$DW$227, DW_AT_name("_GetCircleEndPoint")
	.dwattr $C$DW$227, DW_AT_TI_call

        LCR       #_GetCircleEndPoint   ; [CPU_] |886| 
        ; call occurs [#_GetCircleEndPoint] ; [] |886| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 888,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 888 | CircleCtrWordDeal();    // 暂时无用 。  处 理 圆 控 制 字   
;----------------------------------------------------------------------
$C$DW$228	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$228, DW_AT_low_pc(0x00)
	.dwattr $C$DW$228, DW_AT_name("_CircleCtrWordDeal")
	.dwattr $C$DW$228, DW_AT_TI_call

        LCR       #_CircleCtrWordDeal   ; [CPU_] |888| 
        ; call occurs [#_CircleCtrWordDeal] ; [] |888| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 889,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 889 | return F_MUTIPLCOMMAND;         //返回带座标命令                
; 892 | case F_IN:      //初始 (由调用程序处理)                       
; 893 | case F_WF: // 等待触发，无数据                                 
; 894 | case F_WH: // 等待硬件触发，无数据                           
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |889| 
        B         $C$L121,UNC           ; [CPU_] |889| 
        ; branch occurs ; [] |889| 
$C$L103:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 895,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 895 | return     F_SINGLECOMMAND;             //不带座标命令           
; 897 | case F_PL:// 序 号 , 只 向 PC 传 送, 不 解 析 ----------------
;     | -----                                                                  
; 898 | //------ added by wuyj 2015.5.12 ---                                   
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |895| 
        B         $C$L121,UNC           ; [CPU_] |895| 
        ; branch occurs ; [] |895| 
$C$L104:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 899,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 899 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {               //取�
;     | �                                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |899| 
        MOV       AL,*-SP[3]            ; [CPU_] |899| 
        SUBB      XAR4,#58              ; [CPU_U] |899| 
        MOVZ      AR4,AR4               ; [CPU_] |899| 
$C$DW$229	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$229, DW_AT_low_pc(0x00)
	.dwattr $C$DW$229, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$229, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |899| 
        ; call occurs [#_GetCmdData] ; [] |899| 
        CMPB      AL,#1                 ; [CPU_] |899| 
        MOV       *-SP[4],AL            ; [CPU_] |899| 
        B         $C$L105,NEQ           ; [CPU_] |899| 
        ; branchcc occurs ; [] |899| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 900,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 900 | hpos->centerx = temp.X ;                                               
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |900| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |900| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |900| 
        MOVL      XAR4,ACC              ; [CPU_] |900| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |900| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 901,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 901 | hpos->centery = (temp.Y & 0x0FFFFFFF);                                 
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[56]          ; [CPU_] |901| 
        AND       AH,#4095              ; [CPU_] |901| 
        MOV32     R0H,ACC               ; [CPU_] |901| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVB      ACC,#22               ; [CPU_] |901| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |901| 
        I32TOF32  R0H,R0H               ; [CPU_] |901| 
        MOVL      XAR4,ACC              ; [CPU_] |901| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |901| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 902,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 902 | hpos->bSacc = ((temp.X >> 28)  & 0x0F);                                
;----------------------------------------------------------------------
        MOV       T,#28                 ; [CPU_] |902| 
        MOVL      ACC,*-SP[58]          ; [CPU_] |902| 
        ASRL      ACC,T                 ; [CPU_] |902| 
        ANDB      AL,#0x0f              ; [CPU_] |902| 
        MOVZ      AR6,AL                ; [CPU_] |902| 
        MOVB      ACC,#38               ; [CPU_] |902| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |902| 
        MOVL      XAR4,ACC              ; [CPU_] |902| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |902| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 903,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 903 | Hpgl_PLX = temp.X;      // 保 存 座 标                             
;----------------------------------------------------------------------
        MOVW      DP,#_Hpgl_PLX         ; [CPU_U] 
        MOVL      ACC,*-SP[58]          ; [CPU_] |903| 
        MOVL      @_Hpgl_PLX,ACC        ; [CPU_] |903| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 904,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 904 | Hpgl_PLY = temp.Y;                                                     
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[56]          ; [CPU_] |904| 
        MOVL      @_Hpgl_PLY,ACC        ; [CPU_] |904| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 905,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 905 | return     F_SINGLECOMMAND;             //不带座标命令           
; 907 | case F_PW: // 功率、频率 2                                        
; 908 | case F_PY: // 转角延迟时间 1                                     
; 909 | case F_SCX:     // 扫描终点坐标 1                                
; 910 | case F_SCY: // 1                                                       
; 911 | case F_MK: //标刻延迟 1                                            
; 912 | case F_VSA: //最大速度设置 1                                     
; 913 | case F_VSB: //限速行千分比                                       
; 914 | case F_VSC: //空走速度                                             
; 915 | case F_JM: //跳转延迟 1                                            
; 916 | case F_KT: //保持时间 1                                            
; 917 | case F_LS: //激光出光延迟 1                                      
; 918 | case F_LF: //激光关光延迟 1                                      
; 919 | case F_LI: // 激光条件出光延迟 1                               
; 920 | case F_LM: //激光模式设定 1                                      
; 921 | case F_WD: //触发长度值 2                                         
; 922 | case F_LG: // 启动内置逻辑分析仪, 进行数据捕捉          
; 923 | case F_WSF: // 文件循环 起始点， 带循环次数               
; 924 | case F_WSH: // 文件循环终止点，有触发方式及距离长度 �
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |905| 
        B         $C$L121,UNC           ; [CPU_] |905| 
        ; branch occurs ; [] |905| 
$C$L105:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 925,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 925 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |925| 
        MOV       AL,*-SP[3]            ; [CPU_] |925| 
        SUBB      XAR4,#58              ; [CPU_U] |925| 
        MOVZ      AR4,AR4               ; [CPU_] |925| 
$C$DW$230	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$230, DW_AT_low_pc(0x00)
	.dwattr $C$DW$230, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$230, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |925| 
        ; call occurs [#_GetCmdData] ; [] |925| 
        CMPB      AL,#1                 ; [CPU_] |925| 
        MOV       *-SP[4],AL            ; [CPU_] |925| 
        B         $C$L120,NEQ           ; [CPU_] |925| 
        ; branchcc occurs ; [] |925| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 926,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 926 | hpos->centerx   = temp.X;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |926| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |926| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |926| 
        MOVL      XAR4,ACC              ; [CPU_] |926| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |926| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 927,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 927 | hpos->centery   = temp.Y;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |927| 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |927| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |927| 
        MOVL      XAR4,ACC              ; [CPU_] |927| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |927| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 928,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 928 | return F_SINGLECOMMAND; // 不带坐标点                             
; 930 | break;                                                                 
; 931 | case F_PR:      //功率梯度，4 字                                 
; 932 | case F_VR:      //速度梯度，4                                     
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |928| 
        B         $C$L121,UNC           ; [CPU_] |928| 
        ; branch occurs ; [] |928| 
$C$L106:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 933,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 933 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
; 934 |         //ESTOP0;                                                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |933| 
        MOV       AL,*-SP[3]            ; [CPU_] |933| 
        SUBB      XAR4,#58              ; [CPU_U] |933| 
        MOVZ      AR4,AR4               ; [CPU_] |933| 
$C$DW$231	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$231, DW_AT_low_pc(0x00)
	.dwattr $C$DW$231, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$231, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |933| 
        ; call occurs [#_GetCmdData] ; [] |933| 
        CMPB      AL,#1                 ; [CPU_] |933| 
        MOV       *-SP[4],AL            ; [CPU_] |933| 
        B         $C$L120,NEQ           ; [CPU_] |933| 
        ; branchcc occurs ; [] |933| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 935,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 935 | hpos->centerx   = temp.X;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#20               ; [CPU_] |935| 
        I32TOF32  R0H,*-SP[58]          ; [CPU_] |935| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |935| 
        MOVL      XAR4,ACC              ; [CPU_] |935| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |935| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 936,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 936 | hpos->centery   = temp.Y;                                              
;----------------------------------------------------------------------
        MOVB      ACC,#22               ; [CPU_] |936| 
        I32TOF32  R0H,*-SP[56]          ; [CPU_] |936| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |936| 
        MOVL      XAR4,ACC              ; [CPU_] |936| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |936| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 937,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 937 | hpos->TuDu              = temp.Z;                                      
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[54]         ; [CPU_] |937| 
        MOVB      ACC,#18               ; [CPU_] |937| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |937| 
        MOVL      XAR4,ACC              ; [CPU_] |937| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |937| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 938,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 938 | hpos->r                 = temp.U;                                      
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |938| 
        I32TOF32  R0H,*-SP[52]          ; [CPU_] |938| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |938| 
        MOVL      XAR4,ACC              ; [CPU_] |938| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |938| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 939,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 939 | return F_SINGLECOMMAND; // 不带坐标点                             
; 941 | break;                                                                 
; 942 | //-----------------scale size---------------------------------------   
; 943 | case F_SCA:     //分母                                               
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |939| 
        B         $C$L121,UNC           ; [CPU_] |939| 
        ; branch occurs ; [] |939| 
$C$L107:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 944,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 944 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
; 945 |         //x unit                                                       
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |944| 
        MOV       AL,*-SP[3]            ; [CPU_] |944| 
        SUBB      XAR4,#58              ; [CPU_U] |944| 
        MOVZ      AR4,AR4               ; [CPU_] |944| 
$C$DW$232	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$232, DW_AT_low_pc(0x00)
	.dwattr $C$DW$232, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$232, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |944| 
        ; call occurs [#_GetCmdData] ; [] |944| 
        CMPB      AL,#1                 ; [CPU_] |944| 
        MOV       *-SP[4],AL            ; [CPU_] |944| 
        B         $C$L120,NEQ           ; [CPU_] |944| 
        ; branchcc occurs ; [] |944| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 946,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 946 | x1 = labs(temp.X - temp.Y);//重新计算终点                        
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[58]          ; [CPU_] |946| 
        SUBL      ACC,*-SP[56]          ; [CPU_] |946| 
        ABS       ACC                   ; [CPU_] |946| 
        MOVL      *-SP[48],ACC          ; [CPU_] |946| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 947,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 947 | if(x1 !=0){ // 换成新单位                                         
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[48]          ; [CPU_] |947| 
        B         $C$L108,EQ            ; [CPU_] |947| 
        ; branchcc occurs ; [] |947| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 948,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 948 | hpos->lastPos.LxPos = (I32)( (float)hpos->lastPos.LxPos/(float)x1 *(flo
;     | at)XScalingDen);                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |948| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |948| 
        I32TOF32  R0H,*+XAR4[4]         ; [CPU_] |948| 
$C$DW$233	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$233, DW_AT_low_pc(0x00)
	.dwattr $C$DW$233, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$233, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |948| 
        ; call occurs [#FS$$DIV] ; [] |948| 
        MOVW      DP,#_XScalingDen      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |948| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |948| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |948| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |948| 
        MOV32     *+XAR4[4],R0H         ; [CPU_] |948| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 949,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 949 | hpos->lastPos.LyPos = (I32)( (float)hpos->lastPos.LyPos/(float)x1 *(flo
;     | at)XScalingDen);                                                       
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |949| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |949| 
        I32TOF32  R0H,*+XAR4[6]         ; [CPU_] |949| 
$C$DW$234	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$234, DW_AT_low_pc(0x00)
	.dwattr $C$DW$234, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$234, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |949| 
        ; call occurs [#FS$$DIV] ; [] |949| 
        MOVW      DP,#_XScalingDen      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |949| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |949| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |949| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |949| 
        MOV32     *+XAR4[6],R0H         ; [CPU_] |949| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 950,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 950 | hpos->Pos.LxPos = (I32)( (float)hpos->Pos.LxPos/(float)x1 *(float)XScal
;     | ingDen);                                                               
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |950| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |950| 
        MOVL      XAR4,ACC              ; [CPU_] |950| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |950| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |950| 
$C$DW$235	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$235, DW_AT_low_pc(0x00)
	.dwattr $C$DW$235, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$235, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |950| 
        ; call occurs [#FS$$DIV] ; [] |950| 
        MOVW      DP,#_XScalingDen      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |950| 
        MOVB      ACC,#8                ; [CPU_] |950| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |950| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |950| 
        F32TOI32  R0H,R0H               ; [CPU_] |950| 
        MOVL      XAR4,ACC              ; [CPU_] |950| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |950| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 951,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 951 | hpos->Pos.LyPos = (I32)( (float)hpos->Pos.LyPos/(float)x1 *(float)XScal
;     | ingDen);                                                               
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |951| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |951| 
        MOVL      XAR4,ACC              ; [CPU_] |951| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |951| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |951| 
$C$DW$236	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$236, DW_AT_low_pc(0x00)
	.dwattr $C$DW$236, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$236, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |951| 
        ; call occurs [#FS$$DIV] ; [] |951| 
        MOVW      DP,#_XScalingDen      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |951| 
        MOVB      ACC,#10               ; [CPU_] |951| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |951| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |951| 
        F32TOI32  R0H,R0H               ; [CPU_] |951| 
        MOVL      XAR4,ACC              ; [CPU_] |951| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |951| 
$C$L108:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 953,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 953 | XScalingDen = x1; // 使用新单位                                   
; 954 | //y unit (不使用）                                                 
; 955 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[48]          ; [CPU_] |953| 
        MOVW      DP,#_XScalingDen      ; [CPU_U] 
        MOVL      @_XScalingDen,ACC     ; [CPU_] |953| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 956,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 956 | YScalingDen = labs(temp.Z - temp.U);  //calculate new unit             
; 957 | // 计算 新单位                                                    
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[54]          ; [CPU_] |956| 
        SUBL      ACC,*-SP[52]          ; [CPU_] |956| 
        ABS       ACC                   ; [CPU_] |956| 
        MOVL      @_YScalingDen,ACC     ; [CPU_] |956| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 958,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 958 | HpglUnit = (float)XScalingNum/(float)XScalingDen*DEFAULTFILEPRECISION;
;     |  //mm DEFAULTFILEPRECISION= 0.025                                      
; 960 | //CalculateHpglUnit();  //re calculate x,y unit;                       
;----------------------------------------------------------------------
        I32TOF32  R0H,@_XScalingNum     ; [CPU_] |958| 
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |958| 
$C$DW$237	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$237, DW_AT_low_pc(0x00)
	.dwattr $C$DW$237, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$237, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |958| 
        ; call occurs [#FS$$DIV] ; [] |958| 
        MOVIZ     R1H,#15564            ; [CPU_] |958| 
        MOVXI     R1H,#52429            ; [CPU_] |958| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |958| 
        MOVW      DP,#_HpglUnit         ; [CPU_U] 
        MOV32     @_HpglUnit,R0H        ; [CPU_] |958| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 961,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 961 | return     F_SINGLECOMMAND;             //不带座标命令    //需�
;     | �层程序处理完已有的点                                        
; 964 | //if(nRet == F_FAILURE) return ENDCODE;                                
; 965 | //else                          return F_UNKNOW;                       
; 966 | break;                                                                 
; 968 | //--------------------IP-----------------------------------------------
;     | -                                                                      
; 969 | case F_IP:                      //分子                               
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |961| 
        B         $C$L121,UNC           ; [CPU_] |961| 
        ; branch occurs ; [] |961| 
$C$L109:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 970,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 970 | if((nRet = GetCmdData(aRet,&temp))== F_SUCCESS) {                      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |970| 
        MOV       AL,*-SP[3]            ; [CPU_] |970| 
        SUBB      XAR4,#58              ; [CPU_U] |970| 
        MOVZ      AR4,AR4               ; [CPU_] |970| 
$C$DW$238	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$238, DW_AT_low_pc(0x00)
	.dwattr $C$DW$238, DW_AT_name("_GetCmdData")
	.dwattr $C$DW$238, DW_AT_TI_call

        LCR       #_GetCmdData          ; [CPU_] |970| 
        ; call occurs [#_GetCmdData] ; [] |970| 
        CMPB      AL,#1                 ; [CPU_] |970| 
        MOV       *-SP[4],AL            ; [CPU_] |970| 
        B         $C$L120,NEQ           ; [CPU_] |970| 
        ; branchcc occurs ; [] |970| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 972,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 972 | x1 = temp.X;                                                           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[58]          ; [CPU_] |972| 
        MOVL      *-SP[48],ACC          ; [CPU_] |972| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 973,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 973 | y1 = temp.Y;                                                           
; 974 | //y unit                                                               
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[56]          ; [CPU_] |973| 
        MOVL      *-SP[50],ACC          ; [CPU_] |973| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 975,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 975 | x1 = labs(temp.Z - x1); //重新计算终点                           
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[54]          ; [CPU_] |975| 
        SUBL      ACC,*-SP[48]          ; [CPU_] |975| 
        ABS       ACC                   ; [CPU_] |975| 
        MOVL      *-SP[48],ACC          ; [CPU_] |975| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 976,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 976 | if(x1 !=0){                                                            
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[48]          ; [CPU_] |976| 
        B         $C$L110,EQ            ; [CPU_] |976| 
        ; branchcc occurs ; [] |976| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 977,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 977 | hpos->lastPos.LxPos = (I32)( (float)hpos->lastPos.LxPos/(float)XScaling
;     | Num * (float)x1 );                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |977| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingNum     ; [CPU_] |977| 
        I32TOF32  R0H,*+XAR4[4]         ; [CPU_] |977| 
$C$DW$239	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$239, DW_AT_low_pc(0x00)
	.dwattr $C$DW$239, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$239, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |977| 
        ; call occurs [#FS$$DIV] ; [] |977| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |977| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |977| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |977| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |977| 
        MOV32     *+XAR4[4],R0H         ; [CPU_] |977| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 978,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 978 | hpos->lastPos.LyPos = (I32)( (float)hpos->lastPos.LyPos/(float)XScaling
;     | Num * (float)x1 );                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |978| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingNum     ; [CPU_] |978| 
        I32TOF32  R0H,*+XAR4[6]         ; [CPU_] |978| 
$C$DW$240	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$240, DW_AT_low_pc(0x00)
	.dwattr $C$DW$240, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$240, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |978| 
        ; call occurs [#FS$$DIV] ; [] |978| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |978| 
        NOP       ; [CPU_] 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |978| 
        NOP       ; [CPU_] 
        F32TOI32  R0H,R0H               ; [CPU_] |978| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |978| 
        MOV32     *+XAR4[6],R0H         ; [CPU_] |978| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 979,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 979 | hpos->Pos.LxPos = (I32)( (float)hpos->Pos.LxPos/(float)XScalingNum * (f
;     | loat)x1 );                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |979| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |979| 
        MOVL      XAR4,ACC              ; [CPU_] |979| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingNum     ; [CPU_] |979| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |979| 
$C$DW$241	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$241, DW_AT_low_pc(0x00)
	.dwattr $C$DW$241, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$241, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |979| 
        ; call occurs [#FS$$DIV] ; [] |979| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |979| 
        MOVB      ACC,#8                ; [CPU_] |979| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |979| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |979| 
        F32TOI32  R0H,R0H               ; [CPU_] |979| 
        MOVL      XAR4,ACC              ; [CPU_] |979| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |979| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 980,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 980 | hpos->Pos.LyPos = (I32)( (float)hpos->Pos.LyPos/(float)XScalingNum * (f
;     | loat)x1 );                                                             
; 983 | //calculate new unit                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |980| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |980| 
        MOVL      XAR4,ACC              ; [CPU_] |980| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        I32TOF32  R1H,@_XScalingNum     ; [CPU_] |980| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |980| 
$C$DW$242	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$242, DW_AT_low_pc(0x00)
	.dwattr $C$DW$242, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$242, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |980| 
        ; call occurs [#FS$$DIV] ; [] |980| 
        I32TOF32  R1H,*-SP[48]          ; [CPU_] |980| 
        MOVB      ACC,#10               ; [CPU_] |980| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |980| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |980| 
        F32TOI32  R0H,R0H               ; [CPU_] |980| 
        MOVL      XAR4,ACC              ; [CPU_] |980| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |980| 
$C$L110:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 984,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 984 | XScalingNum = x1;       //labs(oldpos.Pos.LxPos - x1);                 
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[48]          ; [CPU_] |984| 
        MOVW      DP,#_XScalingNum      ; [CPU_U] 
        MOVL      @_XScalingNum,ACC     ; [CPU_] |984| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 985,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 985 | YScalingNum = labs(temp.U - y1);                                       
; 986 | // 计算 新单位                                                    
; 987 | //ESTOP0;                                                              
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[52]          ; [CPU_] |985| 
        SUBL      ACC,*-SP[50]          ; [CPU_] |985| 
        ABS       ACC                   ; [CPU_] |985| 
        MOVL      @_YScalingNum,ACC     ; [CPU_] |985| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 988,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 988 | HpglUnit = (float)XScalingNum/(float)XScalingDen*DEFAULTFILEPRECISION;
;     |  //mm DEFAULTFILEPRECISION= 0.025                                      
;----------------------------------------------------------------------
        I32TOF32  R1H,@_XScalingDen     ; [CPU_] |988| 
        I32TOF32  R0H,@_XScalingNum     ; [CPU_] |988| 
$C$DW$243	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$243, DW_AT_low_pc(0x00)
	.dwattr $C$DW$243, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$243, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |988| 
        ; call occurs [#FS$$DIV] ; [] |988| 
        MOVIZ     R1H,#15564            ; [CPU_] |988| 
        MOVXI     R1H,#52429            ; [CPU_] |988| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |988| 
        MOVW      DP,#_HpglUnit         ; [CPU_U] 
        MOV32     @_HpglUnit,R0H        ; [CPU_] |988| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 989,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 989 | return     F_SINGLECOMMAND;             //不带座标命令//需上层
;     | 程序处理完已有的点                                            
; 992 | break;                                                                 
; 993 | //if(nRet == F_FAILURE) return ENDCODE;                                
; 994 | //else                          return F_UNKNOW;                       
; 996 | //---------------------file end check----------------------------------
;     | -                                                                      
; 997 | case ENDCODE:                                                          
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |989| 
        B         $C$L121,UNC           ; [CPU_] |989| 
        ; branch occurs ; [] |989| 
$C$L111:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 998,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 998 | if(endcc == FILEEMPTY)  // 文件中断 , 恢复现场                 
;----------------------------------------------------------------------
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOV       AL,@_endcc            ; [CPU_] |998| 
        CMPB      AL,#31                ; [CPU_] |998| 
        B         $C$L112,NEQ           ; [CPU_] |998| 
        ; branchcc occurs ; [] |998| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1000,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1000 | IniHpglPara(); // 恢复默认值 //HpglVarBlock = HpglVarBlock_bak;   
;----------------------------------------------------------------------
$C$DW$244	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$244, DW_AT_low_pc(0x00)
	.dwattr $C$DW$244, DW_AT_name("_IniHpglPara")
	.dwattr $C$DW$244, DW_AT_TI_call

        LCR       #_IniHpglPara         ; [CPU_] |1000| 
        ; call occurs [#_IniHpglPara] ; [] |1000| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1001,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1001 | DataHead =      dataaddr ;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,*-SP[60]          ; [CPU_] |1001| 
        MOVL      @_DataHead,ACC        ; [CPU_] |1001| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1002,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1002 | bFilehigh = bFilehigh_bak;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh        ; [CPU_U] 
        MOV       AL,*-SP[61]           ; [CPU_] |1002| 
        MOV       @_bFilehigh,AL        ; [CPU_] |1002| 
$C$L112:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1004,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1004 | return          ENDCODE;        //不认识字符或                   
; 1005 | default:                                                               
;----------------------------------------------------------------------
        MOVB      AL,#30                ; [CPU_] |1004| 
        B         $C$L121,UNC           ; [CPU_] |1004| 
        ; branch occurs ; [] |1004| 
$C$L113:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1006,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1006 | return          F_UNKNOW; //不需上层程序处理                   
; 1009 | //nRetloop:  // 恢复 , 失败 则返回 ENDCODE                      
; 1010 | switch(nRet)                                                           
; 1012 | case F_SUCCESS:                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1006| 
        B         $C$L121,UNC           ; [CPU_] |1006| 
        ; branch occurs ; [] |1006| 
$C$L114:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 824,column 2,is_stmt,isa 0
        MOV       AH,*-SP[3]            ; [CPU_] |824| 
        MOV       AL,AH                 ; [CPU_] |824| 
        ADDB      AL,#-4                ; [CPU_] |824| 
        CMPB      AL,#49                ; [CPU_] |824| 
        B         $C$L113,HI            ; [CPU_] |824| 
        ; branchcc occurs ; [] |824| 
        MOV       AL,AH                 ; [CPU_] |824| 
        ADDB      AL,#-4                ; [CPU_] |824| 
        MOV       ACC,AL << #1          ; [CPU_] |824| 
        MOVZ      AR6,AL                ; [CPU_] |824| 
        MOVL      XAR7,#$C$SW3          ; [CPU_U] |824| 
        MOVL      ACC,XAR7              ; [CPU_] |824| 
        ADDU      ACC,AR6               ; [CPU_] |824| 
        MOVL      XAR7,ACC              ; [CPU_] |824| 
        MOVL      XAR7,*XAR7            ; [CPU_] |824| 
        LB        *XAR7                 ; [CPU_] |824| 
        ; branch occurs ; [] |824| 
	.sect	".switch:_GetHpglLine"
	.clink
$C$SW3:	.long	$C$L101	; 4
	.long	$C$L113	; 0
	.long	$C$L102	; 6
	.long	$C$L98	; 7
	.long	$C$L113	; 0
	.long	$C$L98	; 9
	.long	$C$L98	; 10
	.long	$C$L105	; 11
	.long	$C$L105	; 12
	.long	$C$L106	; 13
	.long	$C$L107	; 14
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L105	; 17
	.long	$C$L105	; 18
	.long	$C$L105	; 19
	.long	$C$L105	; 20
	.long	$C$L105	; 21
	.long	$C$L106	; 22
	.long	$C$L105	; 23
	.long	$C$L105	; 24
	.long	$C$L105	; 25
	.long	$C$L105	; 26
	.long	$C$L105	; 27
	.long	$C$L105	; 28
	.long	$C$L103	; 29
	.long	$C$L111	; 30
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L103	; 35
	.long	$C$L113	; 0
	.long	$C$L103	; 37
	.long	$C$L94	; 38
	.long	$C$L97	; 39
	.long	$C$L120	; 40
	.long	$C$L105	; 41
	.long	$C$L105	; 42
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L113	; 0
	.long	$C$L109	; 49
	.long	$C$L105	; 50
	.long	$C$L105	; 51
	.long	$C$L105	; 52
	.long	$C$L104	; 53
	.sect	".text"
$C$L115:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1013,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1013 | return F_MUTIPLCOMMAND;                                                
; 1014 | case F_FAILURE:                         //file`s end                   
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1013| 
        B         $C$L121,UNC           ; [CPU_] |1013| 
        ; branch occurs ; [] |1013| 
$C$L116:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1015,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1015 | if(endcc == FILEEMPTY)  // 文件中断 , 恢复现场                 
;----------------------------------------------------------------------
        MOVW      DP,#_endcc            ; [CPU_U] 
        MOV       AL,@_endcc            ; [CPU_] |1015| 
        CMPB      AL,#31                ; [CPU_] |1015| 
        B         $C$L117,NEQ           ; [CPU_] |1015| 
        ; branchcc occurs ; [] |1015| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1017,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1017 | IniHpglPara(); // 恢复默认值HpglVarBlock = HpglVarBlock_bak;      
;----------------------------------------------------------------------
$C$DW$245	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$245, DW_AT_low_pc(0x00)
	.dwattr $C$DW$245, DW_AT_name("_IniHpglPara")
	.dwattr $C$DW$245, DW_AT_TI_call

        LCR       #_IniHpglPara         ; [CPU_] |1017| 
        ; call occurs [#_IniHpglPara] ; [] |1017| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1018,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1018 | DataHead =      dataaddr ;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_DataHead         ; [CPU_U] 
        MOVL      ACC,*-SP[60]          ; [CPU_] |1018| 
        MOVL      @_DataHead,ACC        ; [CPU_] |1018| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1019,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1019 | bFilehigh = bFilehigh_bak;                                             
;----------------------------------------------------------------------
        MOVW      DP,#_bFilehigh        ; [CPU_U] 
        MOV       AL,*-SP[61]           ; [CPU_] |1019| 
        MOV       @_bFilehigh,AL        ; [CPU_] |1019| 
$C$L117:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1021,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1021 | return ENDCODE;                                                        
; 1022 | case F_FORMATERR:  //当PU;PD;时会返回F_FORMATERR                  
;----------------------------------------------------------------------
        MOVB      AL,#30                ; [CPU_] |1021| 
        B         $C$L121,UNC           ; [CPU_] |1021| 
        ; branch occurs ; [] |1021| 
$C$L118:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1023,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1023 | *hpos = oldpos; //还原                                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1023| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1023| 
        SUBB      XAR5,#46              ; [CPU_U] |1023| 
        MOVZ      AR7,AR5               ; [CPU_] |1023| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1023| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1024,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1024 | return F_UNKNOW;  //不需上层程序处理                           
; 1025 | default:  //F_NOCOOR,F_NEWCOMMAND无座标或其它                    
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1024| 
        B         $C$L121,UNC           ; [CPU_] |1024| 
        ; branch occurs ; [] |1024| 
$C$L119:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1026,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1026 | *hpos = oldpos; //还原                                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1026| 
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1026| 
        SUBB      XAR5,#46              ; [CPU_U] |1026| 
        MOVZ      AR7,AR5               ; [CPU_] |1026| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1026| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1027,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1027 | return F_UNKNOW;                                                       
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1027| 
        B         $C$L121,UNC           ; [CPU_] |1027| 
        ; branch occurs ; [] |1027| 
$C$L120:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1010,column 2,is_stmt,isa 0
        MOV       AL,*-SP[4]            ; [CPU_] |1010| 
        B         $C$L116,EQ            ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
        CMPB      AL,#1                 ; [CPU_] |1010| 
        B         $C$L115,EQ            ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
        CMPB      AL,#32                ; [CPU_] |1010| 
        B         $C$L118,EQ            ; [CPU_] |1010| 
        ; branchcc occurs ; [] |1010| 
        B         $C$L119,UNC           ; [CPU_] |1010| 
        ; branch occurs ; [] |1010| 
$C$L121:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1029,column 1,is_stmt,isa 0
        SUBB      SP,#62                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$246	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$246, DW_AT_low_pc(0x00)
	.dwattr $C$DW$246, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$209, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$209, DW_AT_TI_end_line(0x405)
	.dwattr $C$DW$209, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$209

	.sect	".text"
	.clink
	.global	_LinePreDeal

$C$DW$247	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$247, DW_AT_name("LinePreDeal")
	.dwattr $C$DW$247, DW_AT_low_pc(_LinePreDeal)
	.dwattr $C$DW$247, DW_AT_high_pc(0x00)
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_LinePreDeal")
	.dwattr $C$DW$247, DW_AT_external
	.dwattr $C$DW$247, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$247, DW_AT_TI_begin_line(0x409)
	.dwattr $C$DW$247, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$247, DW_AT_TI_max_frame_size(-12)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1034,column 1,is_stmt,address _LinePreDeal,isa 0

	.dwfde $C$DW$CIE, _LinePreDeal
$C$DW$248	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$248, DW_AT_name("pPos")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_pPos")
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$248, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1033 | void LinePreDeal(HpglLine *pPos)                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _LinePreDeal                  FR SIZE:  10           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_LinePreDeal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -12
$C$DW$249	.dwtag  DW_TAG_variable
	.dwattr $C$DW$249, DW_AT_name("pPos")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_pPos")
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$249, DW_AT_location[DW_OP_breg20 -4]

$C$DW$250	.dwtag  DW_TAG_variable
	.dwattr $C$DW$250, DW_AT_name("s")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_s")
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$250, DW_AT_location[DW_OP_breg20 -6]

$C$DW$251	.dwtag  DW_TAG_variable
	.dwattr $C$DW$251, DW_AT_name("temp1")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_temp1")
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$251, DW_AT_location[DW_OP_breg20 -8]

$C$DW$252	.dwtag  DW_TAG_variable
	.dwattr $C$DW$252, DW_AT_name("temp2")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_temp2")
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$252, DW_AT_location[DW_OP_breg20 -10]

;----------------------------------------------------------------------
; 1035 | float s;                                                               
; 1036 | long temp1,temp2;                                                      
; 1037 | //float sina1,cosa1;                                                   
;----------------------------------------------------------------------
        MOVL      *-SP[4],XAR4          ; [CPU_] |1034| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1039,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1039 | temp1=pPos->Pos.LxPos - pPos->lastPos.LxPos;                           
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |1039| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1039| 
        MOVL      XAR4,ACC              ; [CPU_] |1039| 
        MOVL      XAR5,*-SP[4]          ; [CPU_] |1039| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1039| 
        SUBL      ACC,*+XAR5[4]         ; [CPU_] |1039| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1039| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1040,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1040 | temp2=pPos->Pos.LyPos - pPos->lastPos.LyPos;                           
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1040| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1040| 
        MOVL      XAR4,ACC              ; [CPU_] |1040| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1040| 
        SUBL      ACC,*+XAR5[6]         ; [CPU_] |1040| 
        MOVL      *-SP[10],ACC          ; [CPU_] |1040| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1041,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1041 | s=(float)temp1*(float)temp1+(float)temp2*(float)temp2;                 
;----------------------------------------------------------------------
        I32TOF32  R0H,*-SP[8]           ; [CPU_] |1041| 
        I32TOF32  R1H,*-SP[8]           ; [CPU_] |1041| 
        I32TOF32  R2H,*-SP[10]          ; [CPU_] |1041| 
        I32TOF32  R3H,*-SP[10]          ; [CPU_] |1041| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1041| 
        MPYF32    R1H,R3H,R2H           ; [CPU_] |1041| 
        NOP       ; [CPU_] 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |1041| 
        NOP       ; [CPU_] 
        MOV32     *-SP[6],R0H           ; [CPU_] |1041| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1042,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1042 | s=(float)sqrt(s);                                                      
;----------------------------------------------------------------------
$C$DW$253	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$253, DW_AT_low_pc(0x00)
	.dwattr $C$DW$253, DW_AT_name("_sqrt")
	.dwattr $C$DW$253, DW_AT_TI_call

        LCR       #_sqrt                ; [CPU_] |1042| 
        ; call occurs [#_sqrt] ; [] |1042| 
        MOV32     *-SP[6],R0H           ; [CPU_] |1042| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1043,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1043 | if(s < 4.0) ESTOP0;     //sina1=temp2/s; cosa1=temp1/s;                
;----------------------------------------------------------------------
        CMPF32    R0H,#16512            ; [CPU_] |1043| 
        MOVST0    ZF, NF                ; [CPU_] |1043| 
        B         $C$L122,GEQ           ; [CPU_] |1043| 
        ; branchcc occurs ; [] |1043| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1043,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1044 | //pPos->m = sina1;  //保存方向                                     
; 1045 | //pPos->n = cosa1;                                                     
;----------------------------------------------------------------------
 ESTOP0
$C$L122:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1046,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1046 | pPos->angle = 0.0;      //圆心角                                    
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1046| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1046| 
        MOVL      XAR4,ACC              ; [CPU_] |1046| 
        ZERO      R0H                   ; [CPU_] |1046| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1046| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1047,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1047 | pPos->arcs = s;         //save len                                     
;----------------------------------------------------------------------
        MOVL      XAR6,*-SP[6]          ; [CPU_] |1047| 
        MOVB      ACC,#28               ; [CPU_] |1047| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1047| 
        MOVL      XAR4,ACC              ; [CPU_] |1047| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1047| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1048,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1048 | pPos->Pointvel = s/2.0;                                                
;----------------------------------------------------------------------
        MOVIZ     R1H,#16384            ; [CPU_] |1048| 
        SPM       #0                    ; [CPU_] 
        MOV32     R0H,*-SP[6]           ; [CPU_] |1048| 
$C$DW$254	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$254, DW_AT_low_pc(0x00)
	.dwattr $C$DW$254, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$254, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1048| 
        ; call occurs [#FS$$DIV] ; [] |1048| 
        MOVB      ACC,#32               ; [CPU_] |1048| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1048| 
        MOVL      XAR4,ACC              ; [CPU_] |1048| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1048| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1049,column 1,is_stmt,isa 0
        SUBB      SP,#10                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$255	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$255, DW_AT_low_pc(0x00)
	.dwattr $C$DW$255, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$247, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$247, DW_AT_TI_end_line(0x419)
	.dwattr $C$DW$247, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$247

	.sect	".text"
	.clink
	.global	_MutiCaPreDeal

$C$DW$256	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$256, DW_AT_name("MutiCaPreDeal")
	.dwattr $C$DW$256, DW_AT_low_pc(_MutiCaPreDeal)
	.dwattr $C$DW$256, DW_AT_high_pc(0x00)
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_MutiCaPreDeal")
	.dwattr $C$DW$256, DW_AT_external
	.dwattr $C$DW$256, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$256, DW_AT_TI_begin_line(0x41b)
	.dwattr $C$DW$256, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$256, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1052,column 1,is_stmt,address _MutiCaPreDeal,isa 0

	.dwfde $C$DW$CIE, _MutiCaPreDeal
$C$DW$257	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$257, DW_AT_name("pPos")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_pPos")
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$257, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1051 | void MutiCaPreDeal(HpglLine *pPos) // 计算 r, arcs, 转移 pos-->cent
;     | er, pos=lastpos; 多段 弧圆 预处理                               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MutiCaPreDeal                FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  8 Auto,  0 SOE     *
;***************************************************************

_MutiCaPreDeal:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$258	.dwtag  DW_TAG_variable
	.dwattr $C$DW$258, DW_AT_name("pPos")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_pPos")
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$258, DW_AT_location[DW_OP_breg20 -2]

$C$DW$259	.dwtag  DW_TAG_variable
	.dwattr $C$DW$259, DW_AT_name("s")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_s")
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$259, DW_AT_location[DW_OP_breg20 -4]

$C$DW$260	.dwtag  DW_TAG_variable
	.dwattr $C$DW$260, DW_AT_name("temp1")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_temp1")
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$260, DW_AT_location[DW_OP_breg20 -6]

$C$DW$261	.dwtag  DW_TAG_variable
	.dwattr $C$DW$261, DW_AT_name("temp2")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_temp2")
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$261, DW_AT_location[DW_OP_breg20 -8]

;----------------------------------------------------------------------
; 1053 | float s;                                                               
; 1054 | long temp1,temp2;                                                      
; 1055 | //float sina1,cosa1;                                                   
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |1052| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1057,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1057 | temp1=pPos->Pos.LxPos - pPos->lastPos.LxPos;                           
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |1057| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1057| 
        MOVL      XAR4,ACC              ; [CPU_] |1057| 
        MOVL      XAR5,*-SP[2]          ; [CPU_] |1057| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1057| 
        SUBL      ACC,*+XAR5[4]         ; [CPU_] |1057| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1057| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1058,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1058 | temp2=pPos->Pos.LyPos - pPos->lastPos.LyPos;                           
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1058| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1058| 
        MOVL      XAR4,ACC              ; [CPU_] |1058| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1058| 
        SUBL      ACC,*+XAR5[6]         ; [CPU_] |1058| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1058| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1059,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1059 | s=(float)temp1*(float)temp1+(float)temp2*(float)temp2;                 
;----------------------------------------------------------------------
        I32TOF32  R0H,*-SP[6]           ; [CPU_] |1059| 
        I32TOF32  R1H,*-SP[6]           ; [CPU_] |1059| 
        I32TOF32  R2H,*-SP[8]           ; [CPU_] |1059| 
        I32TOF32  R3H,*-SP[8]           ; [CPU_] |1059| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1059| 
        MPYF32    R1H,R3H,R2H           ; [CPU_] |1059| 
        NOP       ; [CPU_] 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |1059| 
        NOP       ; [CPU_] 
        MOV32     *-SP[4],R0H           ; [CPU_] |1059| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1060,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1060 | s=(float)sqrt(s);                                                      
; 1062 | //--- 圆半径 -----------                                            
;----------------------------------------------------------------------
$C$DW$262	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$262, DW_AT_low_pc(0x00)
	.dwattr $C$DW$262, DW_AT_name("_sqrt")
	.dwattr $C$DW$262, DW_AT_TI_call

        LCR       #_sqrt                ; [CPU_] |1060| 
        ; call occurs [#_sqrt] ; [] |1060| 
        MOV32     *-SP[4],R0H           ; [CPU_] |1060| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1063,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1063 | pPos->r = s/2.0;   // 半径                                           
;----------------------------------------------------------------------
        MOVIZ     R1H,#16384            ; [CPU_] |1063| 
$C$DW$263	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$263, DW_AT_low_pc(0x00)
	.dwattr $C$DW$263, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$263, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1063| 
        ; call occurs [#FS$$DIV] ; [] |1063| 
        MOVB      ACC,#24               ; [CPU_] |1063| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1063| 
        MOVL      XAR4,ACC              ; [CPU_] |1063| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1063| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1064,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1064 | pPos->angle = 2.0*PI;   //圆心角                                    
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1064| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1064| 
        MOVL      XAR4,ACC              ; [CPU_] |1064| 
        MOVIZ     R0H,#16585            ; [CPU_] |1064| 
        MOVXI     R0H,#4059             ; [CPU_] |1064| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1064| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1065,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1065 | pPos->arcs = pPos->angle * pPos->r;             // 圆 周长          
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1065| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1065| 
        MOVL      XAR4,ACC              ; [CPU_] |1065| 
        MOVB      ACC,#24               ; [CPU_] |1065| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1065| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1065| 
        MOVL      XAR4,ACC              ; [CPU_] |1065| 
        MOVB      ACC,#28               ; [CPU_] |1065| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |1065| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1065| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1065| 
        MOVL      XAR4,ACC              ; [CPU_] |1065| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1065| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1066,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1066 | pPos->Pointvel = s/2.0; //计算后---终点速度;计算前---弦长/2
;     |  ,或s/2,when pw is delaytimes after penup                             
; 1067 | //------ 转移 终点 到 圆心 --------------                       
;----------------------------------------------------------------------
        MOVIZ     R1H,#16384            ; [CPU_] |1066| 
        MOV32     R0H,*-SP[4]           ; [CPU_] |1066| 
$C$DW$264	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$264, DW_AT_low_pc(0x00)
	.dwattr $C$DW$264, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$264, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1066| 
        ; call occurs [#FS$$DIV] ; [] |1066| 
        MOVB      ACC,#32               ; [CPU_] |1066| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1066| 
        MOVL      XAR4,ACC              ; [CPU_] |1066| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1066| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1068,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1068 | pPos->centerx = pPos->Pos.LxPos;                                       
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |1068| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1068| 
        MOVL      XAR4,ACC              ; [CPU_] |1068| 
        MOVB      ACC,#20               ; [CPU_] |1068| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1068| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |1068| 
        MOVL      XAR4,ACC              ; [CPU_] |1068| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1068| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1069,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1069 | pPos->centery = pPos->Pos.LyPos;                                       
; 1070 | //------ 恢复 终点 与 起点 相等 ---------                     
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1069| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1069| 
        MOVL      XAR4,ACC              ; [CPU_] |1069| 
        MOVB      ACC,#22               ; [CPU_] |1069| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1069| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |1069| 
        MOVL      XAR4,ACC              ; [CPU_] |1069| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1069| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1071,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1071 | pPos->Pos.LxPos = pPos->lastPos.LxPos;                                 
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[2]          ; [CPU_] |1071| 
        MOVB      ACC,#8                ; [CPU_] |1071| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1071| 
        MOVL      XAR4,ACC              ; [CPU_] |1071| 
        MOVL      XAR6,*+XAR5[4]        ; [CPU_] |1071| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1071| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1072,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1072 | pPos->Pos.LyPos = pPos->lastPos.LyPos;                                 
; 1073 | //----- 保存 angle , 运动 方向 ------                            
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[2]          ; [CPU_] |1072| 
        MOVB      ACC,#10               ; [CPU_] |1072| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1072| 
        MOVL      XAR4,ACC              ; [CPU_] |1072| 
        MOVL      XAR6,*+XAR5[6]        ; [CPU_] |1072| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1072| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1074,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1074 | if(pPos->TuDu <= 0)             // 圆心角 反向                    
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |1074| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1074| 
        MOVL      XAR4,ACC              ; [CPU_] |1074| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1074| 
        B         $C$L123,GT            ; [CPU_] |1074| 
        ; branchcc occurs ; [] |1074| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1075,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1075 | pPos->angle = - pPos->angle;                                           
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1075| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1075| 
        MOVL      XAR4,ACC              ; [CPU_] |1075| 
        MOVB      ACC,#26               ; [CPU_] |1075| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1075| 
        ADDL      ACC,*-SP[2]           ; [CPU_] |1075| 
        MOVL      XAR4,ACC              ; [CPU_] |1075| 
        NEGF32    R0H,R0H               ; [CPU_] |1075| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1075| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1076,column 1,is_stmt,isa 0
$C$L123:    
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$265	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$265, DW_AT_low_pc(0x00)
	.dwattr $C$DW$265, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$256, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$256, DW_AT_TI_end_line(0x434)
	.dwattr $C$DW$256, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$256

	.sect	".text"
	.clink
	.global	_ARCCUT2DPOSEQU

$C$DW$266	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$266, DW_AT_name("ARCCUT2DPOSEQU")
	.dwattr $C$DW$266, DW_AT_low_pc(_ARCCUT2DPOSEQU)
	.dwattr $C$DW$266, DW_AT_high_pc(0x00)
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_ARCCUT2DPOSEQU")
	.dwattr $C$DW$266, DW_AT_external
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$266, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$266, DW_AT_TI_begin_line(0x43a)
	.dwattr $C$DW$266, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$266, DW_AT_TI_max_frame_size(-32)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1083,column 1,is_stmt,address _ARCCUT2DPOSEQU,isa 0

	.dwfde $C$DW$CIE, _ARCCUT2DPOSEQU
$C$DW$267	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$267, DW_AT_name("pPos1")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_pPos1")
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$267, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1082 | int ARCCUT2DPOSEQU(HpglLine *pPos1)                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ARCCUT2DPOSEQU               FR SIZE:  30           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 28 Auto,  0 SOE     *
;***************************************************************

_ARCCUT2DPOSEQU:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#30                ; [CPU_U] 
	.dwcfi	cfa_offset, -32
$C$DW$268	.dwtag  DW_TAG_variable
	.dwattr $C$DW$268, DW_AT_name("pPos1")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_pPos1")
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$268, DW_AT_location[DW_OP_breg20 -4]

$C$DW$269	.dwtag  DW_TAG_variable
	.dwattr $C$DW$269, DW_AT_name("m")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_m")
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$269, DW_AT_location[DW_OP_breg20 -6]

$C$DW$270	.dwtag  DW_TAG_variable
	.dwattr $C$DW$270, DW_AT_name("n")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_n")
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$270, DW_AT_location[DW_OP_breg20 -8]

$C$DW$271	.dwtag  DW_TAG_variable
	.dwattr $C$DW$271, DW_AT_name("pp")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_pp")
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$271, DW_AT_location[DW_OP_breg20 -10]

$C$DW$272	.dwtag  DW_TAG_variable
	.dwattr $C$DW$272, DW_AT_name("qq")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_qq")
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$272, DW_AT_location[DW_OP_breg20 -12]

$C$DW$273	.dwtag  DW_TAG_variable
	.dwattr $C$DW$273, DW_AT_name("p")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_p")
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$273, DW_AT_location[DW_OP_breg20 -14]

$C$DW$274	.dwtag  DW_TAG_variable
	.dwattr $C$DW$274, DW_AT_name("q")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_q")
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$274, DW_AT_location[DW_OP_breg20 -16]

$C$DW$275	.dwtag  DW_TAG_variable
	.dwattr $C$DW$275, DW_AT_name("lenlen")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_lenlen")
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$275, DW_AT_location[DW_OP_breg20 -18]

$C$DW$276	.dwtag  DW_TAG_variable
	.dwattr $C$DW$276, DW_AT_name("temp")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_temp")
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$276, DW_AT_location[DW_OP_breg20 -20]

$C$DW$277	.dwtag  DW_TAG_variable
	.dwattr $C$DW$277, DW_AT_name("temp1")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_temp1")
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$277, DW_AT_location[DW_OP_breg20 -22]

$C$DW$278	.dwtag  DW_TAG_variable
	.dwattr $C$DW$278, DW_AT_name("u")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_u")
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$278, DW_AT_location[DW_OP_breg20 -24]

$C$DW$279	.dwtag  DW_TAG_variable
	.dwattr $C$DW$279, DW_AT_name("absu")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_absu")
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$279, DW_AT_location[DW_OP_breg20 -26]

$C$DW$280	.dwtag  DW_TAG_variable
	.dwattr $C$DW$280, DW_AT_name("bu")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_bu")
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$280, DW_AT_location[DW_OP_breg20 -28]

$C$DW$281	.dwtag  DW_TAG_variable
	.dwattr $C$DW$281, DW_AT_name("tanb")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_tanb")
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$281, DW_AT_location[DW_OP_breg20 -30]

;----------------------------------------------------------------------
; 1084 | float m,n,pp,qq,p,q;            //m,n,p,q means see 《求圆心.doc》
; 1085 | float lenlen;                                                          
; 1086 | float temp,temp1;                                                      
; 1087 | float u,absu;                                                          
; 1088 | float bu;                                                              
; 1089 | float tanb;                                                            
; 1090 | //---------------------------------------------                        
;----------------------------------------------------------------------
        MOVL      *-SP[4],XAR4          ; [CPU_] |1083| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1091,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1091 | if(PCUTLINECHK(pPos1,1))  return SAMEPOINT;   //两点相同           
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1091| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1091| 
        MOVL      XAR4,ACC              ; [CPU_] |1091| 
        MOVL      XAR5,*-SP[4]          ; [CPU_] |1091| 
        MOVB      XAR6,#1               ; [CPU_] |1091| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1091| 
        SUBL      ACC,*+XAR5[6]         ; [CPU_] |1091| 
        ABS       ACC                   ; [CPU_] |1091| 
        CMPL      ACC,XAR6              ; [CPU_] |1091| 
        B         $C$L124,GT            ; [CPU_] |1091| 
        ; branchcc occurs ; [] |1091| 
        MOVB      ACC,#8                ; [CPU_] |1091| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1091| 
        MOVL      XAR4,ACC              ; [CPU_] |1091| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1091| 
        SUBL      ACC,*+XAR5[4]         ; [CPU_] |1091| 
        ABS       ACC                   ; [CPU_] |1091| 
        CMPL      ACC,XAR6              ; [CPU_] |1091| 
        B         $C$L124,GT            ; [CPU_] |1091| 
        ; branchcc occurs ; [] |1091| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1091,column 28,is_stmt,isa 0
;----------------------------------------------------------------------
; 1093 | //弦长/2                                                             
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1091| 
        B         $C$L136,UNC           ; [CPU_] |1091| 
        ; branch occurs ; [] |1091| 
$C$L124:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1094,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1094 | m  = (float)(pPos1->Pos.LxPos + pPos1->lastPos.LxPos)/2.0;             
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |1094| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1094| 
        MOVL      XAR4,ACC              ; [CPU_] |1094| 
        MOVL      ACC,*+XAR5[4]         ; [CPU_] |1094| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |1094| 
        MOV32     R0H,ACC               ; [CPU_] |1094| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVIZ     R1H,#16384            ; [CPU_] |1094| 
        I32TOF32  R0H,R0H               ; [CPU_] |1094| 
$C$DW$282	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$282, DW_AT_low_pc(0x00)
	.dwattr $C$DW$282, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$282, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1094| 
        ; call occurs [#FS$$DIV] ; [] |1094| 
        MOV32     *-SP[6],R0H           ; [CPU_] |1094| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1095,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1095 | n  = (float)(pPos1->Pos.LyPos + pPos1->lastPos.LyPos)/2.0;             
;----------------------------------------------------------------------
        MOVL      XAR5,*-SP[4]          ; [CPU_] |1095| 
        MOVB      ACC,#10               ; [CPU_] |1095| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1095| 
        MOVL      XAR4,ACC              ; [CPU_] |1095| 
        MOVL      ACC,*+XAR5[6]         ; [CPU_] |1095| 
        ADDL      ACC,*+XAR4[0]         ; [CPU_] |1095| 
        MOV32     R0H,ACC               ; [CPU_] |1095| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVIZ     R1H,#16384            ; [CPU_] |1095| 
        I32TOF32  R0H,R0H               ; [CPU_] |1095| 
$C$DW$283	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$283, DW_AT_low_pc(0x00)
	.dwattr $C$DW$283, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$283, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1095| 
        ; call occurs [#FS$$DIV] ; [] |1095| 
        MOV32     *-SP[8],R0H           ; [CPU_] |1095| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1096,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1096 | p = (pPos1->Pos.LxPos - pPos1->lastPos.LxPos)/2.0;                     
;----------------------------------------------------------------------
        MOVB      ACC,#8                ; [CPU_] |1096| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1096| 
        MOVL      XAR4,ACC              ; [CPU_] |1096| 
        MOVL      XAR5,*-SP[4]          ; [CPU_] |1096| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1096| 
        SUBL      ACC,*+XAR5[4]         ; [CPU_] |1096| 
        MOV32     R0H,ACC               ; [CPU_] |1096| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVIZ     R1H,#16384            ; [CPU_] |1096| 
        I32TOF32  R0H,R0H               ; [CPU_] |1096| 
$C$DW$284	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$284, DW_AT_low_pc(0x00)
	.dwattr $C$DW$284, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$284, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1096| 
        ; call occurs [#FS$$DIV] ; [] |1096| 
        MOV32     *-SP[14],R0H          ; [CPU_] |1096| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1097,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1097 | q = (pPos1->Pos.LyPos - pPos1->lastPos.LyPos)/2.0;                     
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1097| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1097| 
        MOVL      XAR4,ACC              ; [CPU_] |1097| 
        MOVL      XAR5,*-SP[4]          ; [CPU_] |1097| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1097| 
        SUBL      ACC,*+XAR5[6]         ; [CPU_] |1097| 
        MOV32     R0H,ACC               ; [CPU_] |1097| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOVIZ     R1H,#16384            ; [CPU_] |1097| 
        I32TOF32  R0H,R0H               ; [CPU_] |1097| 
$C$DW$285	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$285, DW_AT_low_pc(0x00)
	.dwattr $C$DW$285, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$285, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1097| 
        ; call occurs [#FS$$DIV] ; [] |1097| 
        MOV32     *-SP[16],R0H          ; [CPU_] |1097| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1098,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1098 | pp = p*p;                                                              
;----------------------------------------------------------------------
        MOV32     R1H,*-SP[14]          ; [CPU_] |1098| 
        MOV32     R0H,*-SP[14]          ; [CPU_] |1098| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1098| 
        NOP       ; [CPU_] 
        MOV32     *-SP[10],R0H          ; [CPU_] |1098| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1099,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1099 | qq = q*q;                                                              
;----------------------------------------------------------------------
        MOV32     R1H,*-SP[16]          ; [CPU_] |1099| 
        MOV32     R0H,*-SP[16]          ; [CPU_] |1099| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1099| 
        NOP       ; [CPU_] 
        MOV32     *-SP[12],R0H          ; [CPU_] |1099| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1100,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1100 | lenlen = pp + qq; //len平方                                          
;----------------------------------------------------------------------
        MOV32     R1H,*-SP[12]          ; [CPU_] |1100| 
        MOV32     R0H,*-SP[10]          ; [CPU_] |1100| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |1100| 
        NOP       ; [CPU_] 
        MOV32     *-SP[18],R0H          ; [CPU_] |1100| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1101,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1101 | pPos1->Pointvel = sqrt(lenlen);  //弦长/2                            
; 1103 | //圆心角                                                            
;----------------------------------------------------------------------
$C$DW$286	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$286, DW_AT_low_pc(0x00)
	.dwattr $C$DW$286, DW_AT_name("_sqrt")
	.dwattr $C$DW$286, DW_AT_TI_call

        LCR       #_sqrt                ; [CPU_] |1101| 
        ; call occurs [#_sqrt] ; [] |1101| 
        MOVB      ACC,#32               ; [CPU_] |1101| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1101| 
        MOVL      XAR4,ACC              ; [CPU_] |1101| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1101| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1104,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1104 | u = pPos1->TuDu; //(0~2PI)*100000.0                                    
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |1104| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1104| 
        MOVL      XAR4,ACC              ; [CPU_] |1104| 
        I32TOF32  R0H,*+XAR4[0]         ; [CPU_] |1104| 
        NOP       ; [CPU_] 
        MOV32     *-SP[24],R0H          ; [CPU_] |1104| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1105,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1105 | absu = fabs(u)/100000.0;                                               
;----------------------------------------------------------------------
        MOVIZ     R1H,#18371            ; [CPU_] |1105| 
        MOVXI     R1H,#20480            ; [CPU_] |1105| 
        ABSF32    R0H,R0H               ; [CPU_] |1105| 
$C$DW$287	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$287, DW_AT_low_pc(0x00)
	.dwattr $C$DW$287, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$287, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1105| 
        ; call occurs [#FS$$DIV] ; [] |1105| 
        MOV32     *-SP[26],R0H          ; [CPU_] |1105| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1106,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1106 | while(absu > (2.0*PI)) absu -= 2.0*PI;  //Tudu<2PI,保证不超范围<2
;     | PI                                                                     
;----------------------------------------------------------------------
        MOVIZ     R0H,#16585            ; [CPU_] |1106| 
        MOV32     R1H,*-SP[26]          ; [CPU_] |1106| 
        MOVXI     R0H,#4059             ; [CPU_] |1106| 
        CMPF32    R1H,R0H               ; [CPU_] |1106| 
        MOVST0    ZF, NF                ; [CPU_] |1106| 
        B         $C$L126,LEQ           ; [CPU_] |1106| 
        ; branchcc occurs ; [] |1106| 
$C$L125:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1106,column 25,is_stmt,isa 0
        MOVIZ     R0H,#16585            ; [CPU_] |1106| 
        MOVXI     R0H,#4059             ; [CPU_] |1106| 
        SUBF32    R0H,R1H,R0H           ; [CPU_] |1106| 
        NOP       ; [CPU_] 
        MOV32     *-SP[26],R0H          ; [CPU_] |1106| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1106,column 8,is_stmt,isa 0
        MOV32     R1H,*-SP[26]          ; [CPU_] |1106| 
        MOVIZ     R0H,#16585            ; [CPU_] |1106| 
        MOVXI     R0H,#4059             ; [CPU_] |1106| 
        CMPF32    R1H,R0H               ; [CPU_] |1106| 
        MOVST0    ZF, NF                ; [CPU_] |1106| 
        B         $C$L125,GT            ; [CPU_] |1106| 
        ; branchcc occurs ; [] |1106| 
$C$L126:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1107,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1107 | if(u > 0.0)     pPos1->angle = absu;                                   
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[24]          ; [CPU_] |1107| 
        CMPF32    R0H,#0                ; [CPU_] |1107| 
        MOVST0    ZF, NF                ; [CPU_] |1107| 
        B         $C$L127,LEQ           ; [CPU_] |1107| 
        ; branchcc occurs ; [] |1107| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1107,column 15,is_stmt,isa 0
        MOVL      XAR6,*-SP[26]         ; [CPU_] |1107| 
        MOVB      ACC,#26               ; [CPU_] |1107| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1107| 
        MOVL      XAR4,ACC              ; [CPU_] |1107| 
        MOVL      *+XAR4[0],XAR6        ; [CPU_] |1107| 
        B         $C$L128,UNC           ; [CPU_] |1107| 
        ; branch occurs ; [] |1107| 
$C$L127:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1108,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1108 | else                    pPos1->angle = -absu;                          
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1108| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1108| 
        MOVL      XAR4,ACC              ; [CPU_] |1108| 
        MOV32     R0H,*-SP[26]          ; [CPU_] |1108| 
        NEGF32    R0H,R0H               ; [CPU_] |1108| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1108| 
$C$L128:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1110,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1110 | if(labs(pPos1->TuDu) < 100L) // 0.057 度 , 1度 55.5pps , 0.057*55.5=3
;     | .15pps                                                                 
;----------------------------------------------------------------------
        MOVB      ACC,#18               ; [CPU_] |1110| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1110| 
        MOVL      XAR4,ACC              ; [CPU_] |1110| 
        MOVB      XAR6,#100             ; [CPU_] |1110| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1110| 
        ABS       ACC                   ; [CPU_] |1110| 
        CMPL      ACC,XAR6              ; [CPU_] |1110| 
        B         $C$L129,GEQ           ; [CPU_] |1110| 
        ; branchcc occurs ; [] |1110| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1112,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1112 | pPos1->angle = 0.0;     //圆心角为0表示直线                    
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1112| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1112| 
        MOVL      XAR4,ACC              ; [CPU_] |1112| 
        ZERO      R0H                   ; [CPU_] |1112| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1112| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1113,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1113 | pPos1->arcs = pPos1->Pointvel*2.0;                                     
;----------------------------------------------------------------------
        MOVB      ACC,#32               ; [CPU_] |1113| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1113| 
        MOVL      XAR4,ACC              ; [CPU_] |1113| 
        MOVB      ACC,#28               ; [CPU_] |1113| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1113| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1113| 
        MPYF32    R0H,R0H,#16384        ; [CPU_] |1113| 
        MOVL      XAR4,ACC              ; [CPU_] |1113| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1113| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1114,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1114 | return ISLINEPOINT;     //返回直线点                              
; 1116 | //                                                                     
; 1117 | //get r, 半径                                                        
;----------------------------------------------------------------------
        MOVB      AL,#2                 ; [CPU_] |1114| 
        B         $C$L136,UNC           ; [CPU_] |1114| 
        ; branch occurs ; [] |1114| 
$C$L129:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1118,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1118 | bu = pPos1->angle/2.0;  // bu = angle/2.0                              
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1118| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1118| 
        MOVL      XAR4,ACC              ; [CPU_] |1118| 
        MOVIZ     R1H,#16384            ; [CPU_] |1118| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1118| 
$C$DW$288	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$288, DW_AT_low_pc(0x00)
	.dwattr $C$DW$288, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$288, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1118| 
        ; call occurs [#FS$$DIV] ; [] |1118| 
        MOV32     *-SP[28],R0H          ; [CPU_] |1118| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1119,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1119 | pPos1->r = fabs((pPos1->Pointvel)/sin(bu)); //借用了Pointvel内存  
; 1120 | //--------判断1---太大---不需要处理---------------            
;----------------------------------------------------------------------
$C$DW$289	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$289, DW_AT_low_pc(0x00)
	.dwattr $C$DW$289, DW_AT_name("_sin")
	.dwattr $C$DW$289, DW_AT_TI_call

        LCR       #_sin                 ; [CPU_] |1119| 
        ; call occurs [#_sin] ; [] |1119| 
        MOVB      ACC,#32               ; [CPU_] |1119| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1119| 
        MOVL      XAR4,ACC              ; [CPU_] |1119| 
        MOV32     R1H,R0H               ; [CPU_] |1119| 
        MOVL      ACC,*+XAR4[0]         ; [CPU_] |1119| 
        MOV32     R0H,ACC               ; [CPU_] |1119| 
$C$DW$290	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$290, DW_AT_low_pc(0x00)
	.dwattr $C$DW$290, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$290, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1119| 
        ; call occurs [#FS$$DIV] ; [] |1119| 
        MOVB      ACC,#24               ; [CPU_] |1119| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1119| 
        MOVL      XAR4,ACC              ; [CPU_] |1119| 
        ABSF32    R0H,R0H               ; [CPU_] |1119| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1119| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1121,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1121 | if(pPos1->r > MAXARC_R) pPos1->r = MAXARC_R;    //2^31                 
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |1121| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1121| 
        MOVL      XAR4,ACC              ; [CPU_] |1121| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1121| 
        CMPF32    R0H,#20224            ; [CPU_] |1121| 
        MOVST0    ZF, NF                ; [CPU_] |1121| 
        B         $C$L130,LEQ           ; [CPU_] |1121| 
        ; branchcc occurs ; [] |1121| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1121,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1123 | //--------判断2---太小------------------                           
; 1124 | // r,arc <MinDistance 则取消该圆弧                               
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |1121| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1121| 
        MOVL      XAR4,ACC              ; [CPU_] |1121| 
        MOVIZ     R0H,#20224            ; [CPU_] |1121| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1121| 
$C$L130:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1125,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1125 | if(pPos1->r < 5.0 )     return SAMEPOINT;       //R 太小返回是�
;     | ��一点                                                               
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |1125| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1125| 
        MOVL      XAR4,ACC              ; [CPU_] |1125| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1125| 
        CMPF32    R0H,#16544            ; [CPU_] |1125| 
        MOVST0    ZF, NF                ; [CPU_] |1125| 
        B         $C$L131,GEQ           ; [CPU_] |1125| 
        ; branchcc occurs ; [] |1125| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1125,column 23,is_stmt,isa 0
        MOVB      AL,#1                 ; [CPU_] |1125| 
        B         $C$L136,UNC           ; [CPU_] |1125| 
        ; branch occurs ; [] |1125| 
$C$L131:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1126,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1126 | pPos1->arcs = fabs(pPos1->angle) * pPos1->r;                           
;----------------------------------------------------------------------
        MOVB      ACC,#26               ; [CPU_] |1126| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1126| 
        MOVL      XAR4,ACC              ; [CPU_] |1126| 
        MOVB      ACC,#24               ; [CPU_] |1126| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1126| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1126| 
        MOVL      XAR4,ACC              ; [CPU_] |1126| 
        ABSF32    R0H,R0H               ; [CPU_] |1126| 
        MOVB      ACC,#28               ; [CPU_] |1126| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |1126| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1126| 
        MPYF32    R0H,R1H,R0H           ; [CPU_] |1126| 
        MOVL      XAR4,ACC              ; [CPU_] |1126| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1126| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1127,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1127 | if(pPos1->arcs < 5.0)   return SAMEPOINT;       //arcs太小,返回同�
;     | ��点                                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#28               ; [CPU_] |1127| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1127| 
        MOVL      XAR4,ACC              ; [CPU_] |1127| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1127| 
        CMPF32    R0H,#16544            ; [CPU_] |1127| 
        MOVST0    ZF, NF                ; [CPU_] |1127| 
        B         $C$L132,GEQ           ; [CPU_] |1127| 
        ; branchcc occurs ; [] |1127| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1127,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1129 | //----Get circle center point 圆心---------------                    
; 1130 | //计算方法见《求圆心.doc》len*len= p*p+q*q; r*r/(len*len) = 1
;     | /(sinb*sinb)                                                           
; 1131 | //temp = ctg(a)                                                        
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1127| 
        B         $C$L136,UNC           ; [CPU_] |1127| 
        ; branch occurs ; [] |1127| 
$C$L132:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1132,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1132 | if((pPos1->r) > MAXARC_R)       //计算bu = 0或 PI 情况.圆心角�
;     | �小                                                                   
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |1132| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1132| 
        MOVL      XAR4,ACC              ; [CPU_] |1132| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1132| 
        CMPF32    R0H,#20224            ; [CPU_] |1132| 
        MOVST0    ZF, NF                ; [CPU_] |1132| 
        B         $C$L134,LEQ           ; [CPU_] |1132| 
        ; branchcc occurs ; [] |1132| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1134,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1134 | temp = (pPos1->r)*(pPos1->r)/lenlen -1.0;                              
;----------------------------------------------------------------------
        MOVB      ACC,#24               ; [CPU_] |1134| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1134| 
        MOVL      XAR4,ACC              ; [CPU_] |1134| 
        MOVB      ACC,#24               ; [CPU_] |1134| 
        MOV32     R0H,*+XAR4[0]         ; [CPU_] |1134| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1134| 
        MOVL      XAR4,ACC              ; [CPU_] |1134| 
        MOV32     R1H,*+XAR4[0]         ; [CPU_] |1134| 

        MOV32     R1H,*-SP[18]          ; [CPU_] |1134| 
||      MPYF32    R0H,R1H,R0H           ; [CPU_] |1134| 

$C$DW$291	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$291, DW_AT_low_pc(0x00)
	.dwattr $C$DW$291, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$291, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1134| 
        ; call occurs [#FS$$DIV] ; [] |1134| 
        ADDF32    R0H,R0H,#49024        ; [CPU_] |1134| 
        NOP       ; [CPU_] 
        MOV32     *-SP[20],R0H          ; [CPU_] |1134| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1135,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1135 | temp = sqrt(temp);                                                     
;----------------------------------------------------------------------
$C$DW$292	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$292, DW_AT_low_pc(0x00)
	.dwattr $C$DW$292, DW_AT_name("_sqrt")
	.dwattr $C$DW$292, DW_AT_TI_call

        LCR       #_sqrt                ; [CPU_] |1135| 
        ; call occurs [#_sqrt] ; [] |1135| 
        MOV32     *-SP[20],R0H          ; [CPU_] |1135| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1136,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1136 | temp1 = tan(bu);                                                       
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1136| 
$C$DW$293	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$293, DW_AT_low_pc(0x00)
	.dwattr $C$DW$293, DW_AT_name("_tan")
	.dwattr $C$DW$293, DW_AT_TI_call

        LCR       #_tan                 ; [CPU_] |1136| 
        ; call occurs [#_tan] ; [] |1136| 
        MOV32     *-SP[22],R0H          ; [CPU_] |1136| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1137,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1137 | if(temp1>0)     tanb = 1.0/temp;  //根据 tan 定正负               
;----------------------------------------------------------------------
        CMPF32    R0H,#0                ; [CPU_] |1137| 
        MOVST0    ZF, NF                ; [CPU_] |1137| 
        B         $C$L133,LEQ           ; [CPU_] |1137| 
        ; branchcc occurs ; [] |1137| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1137,column 15,is_stmt,isa 0
        MOVIZ     R0H,#16256            ; [CPU_] |1137| 
        MOV32     R1H,*-SP[20]          ; [CPU_] |1137| 
$C$DW$294	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$294, DW_AT_low_pc(0x00)
	.dwattr $C$DW$294, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$294, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1137| 
        ; call occurs [#FS$$DIV] ; [] |1137| 
        MOV32     *-SP[30],R0H          ; [CPU_] |1137| 
        B         $C$L135,UNC           ; [CPU_] |1137| 
        ; branch occurs ; [] |1137| 
$C$L133:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1138,column 9,is_stmt,isa 0
;----------------------------------------------------------------------
; 1138 | else            tanb = -1.0/temp;                                      
;----------------------------------------------------------------------
        MOVIZ     R0H,#49024            ; [CPU_] |1138| 
        MOV32     R1H,*-SP[20]          ; [CPU_] |1138| 
$C$DW$295	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$295, DW_AT_low_pc(0x00)
	.dwattr $C$DW$295, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$295, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1138| 
        ; call occurs [#FS$$DIV] ; [] |1138| 
        MOV32     *-SP[30],R0H          ; [CPU_] |1138| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1139,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1140 | else                                                                   
;----------------------------------------------------------------------
        B         $C$L135,UNC           ; [CPU_] |1139| 
        ; branch occurs ; [] |1139| 
$C$L134:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1142,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1142 | tanb = tan(bu);  //bu ==0或 PI 有问题,当bu= +-PI/2.0时无问题,
;     | bu = angle/2.0                                                         
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1142| 
$C$DW$296	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$296, DW_AT_low_pc(0x00)
	.dwattr $C$DW$296, DW_AT_name("_tan")
	.dwattr $C$DW$296, DW_AT_TI_call

        LCR       #_tan                 ; [CPU_] |1142| 
        ; call occurs [#_tan] ; [] |1142| 
        MOV32     *-SP[30],R0H          ; [CPU_] |1142| 
$C$L135:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1144,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1144 | pPos1->centerx = m - q/tanb; //圆心                                  
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[16]          ; [CPU_] |1144| 
        MOV32     R1H,*-SP[30]          ; [CPU_] |1144| 
$C$DW$297	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$297, DW_AT_low_pc(0x00)
	.dwattr $C$DW$297, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$297, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1144| 
        ; call occurs [#FS$$DIV] ; [] |1144| 
        MOVB      ACC,#20               ; [CPU_] |1144| 
        MOV32     R1H,*-SP[6]           ; [CPU_] |1144| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1144| 
        SUBF32    R0H,R1H,R0H           ; [CPU_] |1144| 
        MOVL      XAR4,ACC              ; [CPU_] |1144| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1144| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1145,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1145 | pPos1->centery = n + p/tanb;                                           
;----------------------------------------------------------------------
        MOV32     R1H,*-SP[30]          ; [CPU_] |1145| 
        MOV32     R0H,*-SP[14]          ; [CPU_] |1145| 
$C$DW$298	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$298, DW_AT_low_pc(0x00)
	.dwattr $C$DW$298, DW_AT_name("FS$$DIV")
	.dwattr $C$DW$298, DW_AT_TI_call

        LCR       #FS$$DIV              ; [CPU_] |1145| 
        ; call occurs [#FS$$DIV] ; [] |1145| 
        MOVB      ACC,#22               ; [CPU_] |1145| 
        MOV32     R1H,*-SP[8]           ; [CPU_] |1145| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1145| 
        ADDF32    R0H,R0H,R1H           ; [CPU_] |1145| 
        MOVL      XAR4,ACC              ; [CPU_] |1145| 
        MOV32     *+XAR4[0],R0H         ; [CPU_] |1145| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1149,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1149 | return DEFERENTPOINT;  //0                                             
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1149| 
$C$L136:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1150,column 1,is_stmt,isa 0
        SUBB      SP,#30                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$299	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$299, DW_AT_low_pc(0x00)
	.dwattr $C$DW$299, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$266, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$266, DW_AT_TI_end_line(0x47e)
	.dwattr $C$DW$266, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$266

	.sect	".text"
	.clink
	.global	_SetValueToPara

$C$DW$300	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$300, DW_AT_name("SetValueToPara")
	.dwattr $C$DW$300, DW_AT_low_pc(_SetValueToPara)
	.dwattr $C$DW$300, DW_AT_high_pc(0x00)
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_SetValueToPara")
	.dwattr $C$DW$300, DW_AT_external
	.dwattr $C$DW$300, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$300, DW_AT_TI_begin_line(0x4da)
	.dwattr $C$DW$300, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$300, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1243,column 1,is_stmt,address _SetValueToPara,isa 0

	.dwfde $C$DW$CIE, _SetValueToPara
$C$DW$301	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$301, DW_AT_name("funno")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_funno")
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$301, DW_AT_location[DW_OP_reg0]

$C$DW$302	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$302, DW_AT_name("parano")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_parano")
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$302, DW_AT_location[DW_OP_reg1]

$C$DW$303	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$303, DW_AT_name("valx")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$303, DW_AT_location[DW_OP_reg12]

$C$DW$304	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$304, DW_AT_name("bOld")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_bOld")
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$304, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 1242 | void    SetValueToPara(int funno,int parano,U16 valx,int bOld)  //  还
;     | 原, valx 为 参数 规定的 单位, 无 单位 变换               
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetValueToPara               FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_SetValueToPara:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
$C$DW$305	.dwtag  DW_TAG_variable
	.dwattr $C$DW$305, DW_AT_name("funno")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_funno")
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$305, DW_AT_location[DW_OP_breg20 -1]

$C$DW$306	.dwtag  DW_TAG_variable
	.dwattr $C$DW$306, DW_AT_name("parano")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_parano")
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$306, DW_AT_location[DW_OP_breg20 -2]

$C$DW$307	.dwtag  DW_TAG_variable
	.dwattr $C$DW$307, DW_AT_name("valx")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_valx")
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$307, DW_AT_location[DW_OP_breg20 -3]

$C$DW$308	.dwtag  DW_TAG_variable
	.dwattr $C$DW$308, DW_AT_name("bOld")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_bOld")
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$308, DW_AT_location[DW_OP_breg20 -4]

;----------------------------------------------------------------------
; 1244 | //U16 val;                                                             
;----------------------------------------------------------------------
        MOV       *-SP[4],AR5           ; [CPU_] |1243| 
        MOV       *-SP[3],AR4           ; [CPU_] |1243| 
        MOV       *-SP[2],AH            ; [CPU_] |1243| 
        MOV       *-SP[1],AL            ; [CPU_] |1243| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1245,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1245 | if(parano<0)                                    parano = 0;            
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |1245| 
        B         $C$L137,GEQ           ; [CPU_] |1245| 
        ; branchcc occurs ; [] |1245| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1245,column 19,is_stmt,isa 0
        MOV       *-SP[2],#0            ; [CPU_] |1245| 
        B         $C$L146,UNC           ; [CPU_] |1245| 
        ; branch occurs ; [] |1245| 
$C$L137:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1246,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1246 | else if(parano>3)                               parano = 3;
;     |          // 刀座 个数                                              
;----------------------------------------------------------------------
        CMPB      AL,#3                 ; [CPU_] |1246| 
        B         $C$L146,LEQ           ; [CPU_] |1246| 
        ; branchcc occurs ; [] |1246| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1246,column 23,is_stmt,isa 0
;----------------------------------------------------------------------
; 1248 | //if(!bOld)     valx = HpgUnitToParaUnit(funno,parano,valx);    // 单�
;     | ��变换 不需要  bOld =0; 使用 新参数,  非原参数, 需 单�
;     | �变换                                                                
;----------------------------------------------------------------------
        MOVB      *-SP[2],#3,UNC        ; [CPU_] |1246| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1249,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1249 | switch(funno)                                                          
; 1251 |         case 14:  // 铣刀旋转速度 还原 0                       
;----------------------------------------------------------------------
        B         $C$L146,UNC           ; [CPU_] |1249| 
        ; branch occurs ; [] |1249| 
$C$L138:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1252,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1252 | if(parano == 0) // 1000rpm //还原,  参数号,  ExpandPara[4,5]      
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |1252| 
        B         $C$L139,NEQ           ; [CPU_] |1252| 
        ; branchcc occurs ; [] |1252| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1254,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1254 | valx *= 1000;   // unit: 1000rmp -->rmp                                
;----------------------------------------------------------------------
        MOV       T,#1000               ; [CPU_] |1254| 
        MPY       ACC,T,*-SP[3]         ; [CPU_] |1254| 
        MOV       *-SP[3],AL            ; [CPU_] |1254| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1255,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1255 | intDataToExpand(&m_Para.ExpandPara[4],valx); // rmp/分 ExpandPara[4,5]
;     |  扩展到 原参数                                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_m_Para+670     ; [CPU_U] |1255| 
$C$DW$309	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$309, DW_AT_low_pc(0x00)
	.dwattr $C$DW$309, DW_AT_name("_intDataToExpand")
	.dwattr $C$DW$309, DW_AT_TI_call

        LCR       #_intDataToExpand     ; [CPU_] |1255| 
        ; call occurs [#_intDataToExpand] ; [] |1255| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1256,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1257 | else // 还原, 1000rpm --> 1000rpm                                    
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1256| 
        ; branch occurs ; [] |1256| 
$C$L139:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1259,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1259 | m_Para.ExpandPara[77+parano] = valx;    // 1000rmp-->1000rmp 还原  Ex
;     | pandPara[78],[79],[80]                                                 
;----------------------------------------------------------------------
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1259| 
        MOVZ      AR5,*-SP[2]           ; [CPU_] |1259| 
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR6,*-SP[3]           ; [CPU_] |1259| 
        MOVL      ACC,XAR4              ; [CPU_] |1259| 
        ADDB      XAR5,#77              ; [CPU_] |1259| 
        ADD       ACC,AR5               ; [CPU_] |1259| 
        MOVL      XAR4,ACC              ; [CPU_] |1259| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1259| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1261,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1261 | break;                                                                 
; 1262 | case 15: // 1, 200rpm , 还原  EOT,DRT,PRT,SRPT1速度 , PRT,SPRT,EOT
;     | 刀具号相同                                                        
; 1264 | switch(parano)                                                         
; 1266 |         case 0:         // PRT,SPRT, EOT [191] 刀速度               
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1261| 
        ; branch occurs ; [] |1261| 
$C$L140:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1267,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1267 | m_Para.ExpandPara[191] = valx;  // 10rmp-->UnitChangeAnglePPs:200rmp   
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1267| 
        MOVW      DP,#_m_Para+857       ; [CPU_U] 
        MOV       @_m_Para+857,AL       ; [CPU_] |1267| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1268,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1268 | break;                                                                 
; 1269 | case 1:                                                                
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1268| 
        ; branch occurs ; [] |1268| 
$C$L141:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1270,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1270 | m_Para.ExpandPara[196] = valx; //DRT, 速度 ExapandPara[196], unit:200
;     | rmp                                                                    
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1270| 
        MOVW      DP,#_m_Para+862       ; [CPU_U] 
        MOV       @_m_Para+862,AL       ; [CPU_] |1270| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1271,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1271 | break;                                                                 
; 1272 | case 2:                                                                
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1271| 
        ; branch occurs ; [] |1271| 
$C$L142:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1273,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1273 | m_Para.ExpandPara[122] = valx;  // unit: 圈/s  200rmp                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1273| 
        MOVW      DP,#_m_Para+788       ; [CPU_U] 
        MOV       @_m_Para+788,AL       ; [CPU_] |1273| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1274,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1274 | break;                                                                 
; 1275 | case 3:                                                                
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1274| 
        ; branch occurs ; [] |1274| 
$C$L143:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1276,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1276 | m_Para.ExpandPara[47] = valx; // GLK EOT , unit:11.7rmp                
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1276| 
        MOVW      DP,#_m_Para+713       ; [CPU_U] 
        MOV       @_m_Para+713,AL       ; [CPU_] |1276| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1277,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1277 | break;                                                                 
; 1278 | default:                                                               
; 1279 | break;                                                                 
; 1281 | break;                                                                 
; 1283 | case 16:// 2,  unit:0.05mm      //  刀座 对刀 高度 补偿        
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1277| 
        ; branch occurs ; [] |1277| 
$C$L144:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1264,column 4,is_stmt,isa 0
        MOV       AL,*-SP[2]            ; [CPU_] |1264| 
        B         $C$L140,EQ            ; [CPU_] |1264| 
        ; branchcc occurs ; [] |1264| 
        CMPB      AL,#1                 ; [CPU_] |1264| 
        B         $C$L141,EQ            ; [CPU_] |1264| 
        ; branchcc occurs ; [] |1264| 
        CMPB      AL,#2                 ; [CPU_] |1264| 
        B         $C$L142,EQ            ; [CPU_] |1264| 
        ; branchcc occurs ; [] |1264| 
        CMPB      AL,#3                 ; [CPU_] |1264| 
        B         $C$L143,EQ            ; [CPU_] |1264| 
        ; branchcc occurs ; [] |1264| 
        B         $C$L147,UNC           ; [CPU_] |1264| 
        ; branch occurs ; [] |1264| 
$C$L145:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1284,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1284 | m_Para.ExpandPara[192+parano] = valx;   // unit:0.05mm                 
;----------------------------------------------------------------------
        MOVB      AL,#192               ; [CPU_] |1284| 
        MOVL      XAR4,#_m_Para+666     ; [CPU_U] |1284| 
        ADD       AL,*-SP[2]            ; [CPU_] |1284| 
        MOVZ      AR7,AL                ; [CPU_] |1284| 
        MOVZ      AR6,*-SP[3]           ; [CPU_] |1284| 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |1284| 
        ADD       ACC,AR7               ; [CPU_] |1284| 
        MOVL      XAR4,ACC              ; [CPU_] |1284| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |1284| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1285,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1285 | break;                                                                 
; 1286 | default:                                                               
; 1287 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L147,UNC           ; [CPU_] |1285| 
        ; branch occurs ; [] |1285| 
$C$L146:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1249,column 2,is_stmt,isa 0
        MOV       AL,*-SP[1]            ; [CPU_] |1249| 
        CMPB      AL,#14                ; [CPU_] |1249| 
        B         $C$L138,EQ            ; [CPU_] |1249| 
        ; branchcc occurs ; [] |1249| 
        CMPB      AL,#15                ; [CPU_] |1249| 
        B         $C$L144,EQ            ; [CPU_] |1249| 
        ; branchcc occurs ; [] |1249| 
        CMPB      AL,#16                ; [CPU_] |1249| 
        B         $C$L145,EQ            ; [CPU_] |1249| 
        ; branchcc occurs ; [] |1249| 
        B         $C$L147,UNC           ; [CPU_] |1249| 
        ; branch occurs ; [] |1249| 
$C$L147:    
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$310	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$310, DW_AT_low_pc(0x00)
	.dwattr $C$DW$310, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$300, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$300, DW_AT_TI_end_line(0x509)
	.dwattr $C$DW$300, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$300

	.sect	".text"
	.clink
	.global	_EnCodeHPGL_MC_ReadHPGL

$C$DW$311	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$311, DW_AT_name("EnCodeHPGL_MC_ReadHPGL")
	.dwattr $C$DW$311, DW_AT_low_pc(_EnCodeHPGL_MC_ReadHPGL)
	.dwattr $C$DW$311, DW_AT_high_pc(0x00)
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_EnCodeHPGL_MC_ReadHPGL")
	.dwattr $C$DW$311, DW_AT_external
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$311, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$311, DW_AT_TI_begin_line(0x5b0)
	.dwattr $C$DW$311, DW_AT_TI_begin_column(0x0e)
	.dwattr $C$DW$311, DW_AT_TI_max_frame_size(-52)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1457,column 1,is_stmt,address _EnCodeHPGL_MC_ReadHPGL,isa 0

	.dwfde $C$DW$CIE, _EnCodeHPGL_MC_ReadHPGL
$C$DW$312	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$312, DW_AT_name("lPos")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_lPos")
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$312, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1456 | unsigned int EnCodeHPGL_MC_ReadHPGL(HpglLine *lPos)                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EnCodeHPGL_MC_ReadHPGL       FR SIZE:  50           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter, 48 Auto,  0 SOE     *
;***************************************************************

_EnCodeHPGL_MC_ReadHPGL:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#50                ; [CPU_U] 
	.dwcfi	cfa_offset, -52
$C$DW$313	.dwtag  DW_TAG_variable
	.dwattr $C$DW$313, DW_AT_name("lPos")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_lPos")
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$313, DW_AT_location[DW_OP_breg20 -4]

$C$DW$314	.dwtag  DW_TAG_variable
	.dwattr $C$DW$314, DW_AT_name("aRet")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_aRet")
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$314, DW_AT_location[DW_OP_breg20 -5]

$C$DW$315	.dwtag  DW_TAG_variable
	.dwattr $C$DW$315, DW_AT_name("LinePos1")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_LinePos1")
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$315, DW_AT_location[DW_OP_breg20 -48]

;----------------------------------------------------------------------
; 1458 | unsigned int aRet;                                                     
; 1459 | //int bPF = 0;                                                         
;----------------------------------------------------------------------
        MOVL      *-SP[4],XAR4          ; [CPU_] |1457| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1461,column 20,is_stmt,isa 0
;----------------------------------------------------------------------
; 1461 | HpglLine LinePos1 = *lPos;                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1461| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1461| 
        SUBB      XAR4,#48              ; [CPU_U] |1461| 
        MOVZ      AR4,AR4               ; [CPU_] |1461| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1461| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1462 | LinePos1.angle = 0;     // 圆心角清0                               
;----------------------------------------------------------------------
        ZERO      R0H                   ; [CPU_] |1462| 
        MOV32     *-SP[22],R0H          ; [CPU_] |1462| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1463 | LinePos1.funpara = 0; // 功能清 0                                   
; 1465 | do{                                                                    
; 1466 | //--------取文件指令------------------------                      
;----------------------------------------------------------------------
        MOV       *-SP[8],#0            ; [CPU_] |1463| 
$C$L148:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1467,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1467 | if(LinePos1.nCommandID==ENDCODE)        return ENDCODE; //已结束则�
;     | ��接返回                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[48]           ; [CPU_] |1467| 
        CMPB      AL,#30                ; [CPU_] |1467| 
        B         $C$L149,NEQ           ; [CPU_] |1467| 
        ; branchcc occurs ; [] |1467| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1467,column 36,is_stmt,isa 0
        MOVB      AL,#30                ; [CPU_] |1467| 
        B         $C$L179,UNC           ; [CPU_] |1467| 
        ; branch occurs ; [] |1467| 
$C$L149:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1468,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1468 | aRet=GetHpglLine(&LinePos1);            // 取命令与座标          
; 1471 | //--------过滤----长度 值 ----------------------------------------
;     | -------------                                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1468| 
        SUBB      XAR4,#48              ; [CPU_U] |1468| 
        MOVZ      AR4,AR4               ; [CPU_] |1468| 
$C$DW$316	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$316, DW_AT_low_pc(0x00)
	.dwattr $C$DW$316, DW_AT_name("_GetHpglLine")
	.dwattr $C$DW$316, DW_AT_TI_call

        LCR       #_GetHpglLine         ; [CPU_] |1468| 
        ; call occurs [#_GetHpglLine] ; [] |1468| 
        MOV       *-SP[5],AL            ; [CPU_] |1468| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1472,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1472 | switch(aRet)                                                           
; 1474 | case ENDCODE:   //文件尾                                            
;----------------------------------------------------------------------
        B         $C$L178,UNC           ; [CPU_] |1472| 
        ; branch occurs ; [] |1472| 
$C$L150:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1475,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1475 | lPos->nCommandID = LinePos1.nCommandID; //只保存命令,不计算座�
;     | ��                                                                     
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1475| 
        MOV       AL,*-SP[48]           ; [CPU_] |1475| 
        MOV       *+XAR4[0],AL          ; [CPU_] |1475| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1476,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1476 | return ENDCODE; // 是 结 尾 则 直 接 返 回                     
; 1478 | //-----------------------带座标命令-------------------------------
;     | -                                                                      
; 1479 | case F_MUTIPLCOMMAND: //带座标命令                                
; 1480 | case F_SINGLECOMMAND: //不带座标命令                             
; 1481 | switch(LinePos1.nCommandID)  //pa命令炎猵u或pd命令           
; 1483 | case F_PU:  // 跳转                                                  
;----------------------------------------------------------------------
        MOVB      AL,#30                ; [CPU_] |1476| 
        B         $C$L179,UNC           ; [CPU_] |1476| 
        ; branch occurs ; [] |1476| 
$C$L151:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1484,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1484 | ChgUnitEnable = 0;      //禁止改变单位                           
;----------------------------------------------------------------------
        MOVW      DP,#_ChgUnitEnable    ; [CPU_U] 
        MOV       @_ChgUnitEnable,#0    ; [CPU_] |1484| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1485,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1485 | if(CUT2DPOSEQU(LinePos1,0))     {  break;       } //同一点,则忽略
;     | 。 不重新调  ,使用上次的                                     
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[38]          ; [CPU_] |1485| 
        SUBL      ACC,*-SP[42]          ; [CPU_] |1485| 
        ABS       ACC                   ; [CPU_] |1485| 
        B         $C$L152,GT            ; [CPU_] |1485| 
        ; branchcc occurs ; [] |1485| 
        MOVL      ACC,*-SP[40]          ; [CPU_] |1485| 
        SUBL      ACC,*-SP[44]          ; [CPU_] |1485| 
        ABS       ACC                   ; [CPU_] |1485| 
        B         $C$L152,GT            ; [CPU_] |1485| 
        ; branchcc occurs ; [] |1485| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1485,column 36,is_stmt,isa 0
        B         $C$L148,UNC           ; [CPU_] |1485| 
        ; branch occurs ; [] |1485| 
$C$L152:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1486,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1486 | else {  LinePreDeal(&LinePos1); }//预处理(计算长度)             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1486| 
        SUBB      XAR4,#48              ; [CPU_U] |1486| 
        MOVZ      AR4,AR4               ; [CPU_] |1486| 
$C$DW$317	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$317, DW_AT_low_pc(0x00)
	.dwattr $C$DW$317, DW_AT_name("_LinePreDeal")
	.dwattr $C$DW$317, DW_AT_TI_call

        LCR       #_LinePreDeal         ; [CPU_] |1486| 
        ; call occurs [#_LinePreDeal] ; [] |1486| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1487,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1487 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1487| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1487| 
        SUBB      XAR5,#48              ; [CPU_U] |1487| 
        MOVZ      AR7,AR5               ; [CPU_] |1487| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1487| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1488,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1488 | return F_MUTIPLCOMMAND;                                                
; 1490 | case F_CI: //圆                                                       
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1488| 
        B         $C$L179,UNC           ; [CPU_] |1488| 
        ; branch occurs ; [] |1488| 
$C$L153:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1491,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1491 | ChgUnitEnable = 0;    //禁止改变单位                             
;----------------------------------------------------------------------
        MOVW      DP,#_ChgUnitEnable    ; [CPU_U] 
        MOV       @_ChgUnitEnable,#0    ; [CPU_] |1491| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1492,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1492 | if(fabs(LinePos1.r) <= MinDistance) {                                  
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[24]          ; [CPU_] |1492| 
        I16TOF32  R1H,@_MinDistance     ; [CPU_] |1492| 
        ABSF32    R0H,R0H               ; [CPU_] |1492| 
        CMPF32    R0H,R1H               ; [CPU_] |1492| 
        MOVST0    ZF, NF                ; [CPU_] |1492| 
        B         $C$L154,GT            ; [CPU_] |1492| 
        ; branchcc occurs ; [] |1492| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1493,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1493 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1493| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1493| 
        SUBB      XAR4,#48              ; [CPU_U] |1493| 
        MOVZ      AR4,AR4               ; [CPU_] |1493| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1493| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1494,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1494 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1494| 
        ; branch occurs ; [] |1494| 
$C$L154:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1496,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1496 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1496| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1496| 
        SUBB      XAR5,#48              ; [CPU_U] |1496| 
        MOVZ      AR7,AR5               ; [CPU_] |1496| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1496| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1497,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1497 | return F_MUTIPLCOMMAND;                                                
; 1499 | case F_AA:      //圆弧                                               
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1497| 
        B         $C$L179,UNC           ; [CPU_] |1497| 
        ; branch occurs ; [] |1497| 
$C$L155:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1500,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1500 | ChgUnitEnable = 0;    //禁止改变单位                             
;----------------------------------------------------------------------
        MOVW      DP,#_ChgUnitEnable    ; [CPU_U] 
        MOV       @_ChgUnitEnable,#0    ; [CPU_] |1500| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1501,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1501 | aRet = ARCCUT2DPOSEQU(&LinePos1);  //圆弧处理 , 将 TUDU 转换为
;     | angle                                                                  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1501| 
        SUBB      XAR4,#48              ; [CPU_U] |1501| 
        MOVZ      AR4,AR4               ; [CPU_] |1501| 
$C$DW$318	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$318, DW_AT_low_pc(0x00)
	.dwattr $C$DW$318, DW_AT_name("_ARCCUT2DPOSEQU")
	.dwattr $C$DW$318, DW_AT_TI_call

        LCR       #_ARCCUT2DPOSEQU      ; [CPU_] |1501| 
        ; call occurs [#_ARCCUT2DPOSEQU] ; [] |1501| 
        MOV       *-SP[5],AL            ; [CPU_] |1501| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1502,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1502 | switch(aRet)                                                           
; 1504 |         case ISLINEPOINT:                       //是线段            
;----------------------------------------------------------------------
        B         $C$L159,UNC           ; [CPU_] |1502| 
        ; branch occurs ; [] |1502| 
$C$L156:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1505,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1505 | LinePos1.nCommandID = F_PD;     //修改 类型                        
;----------------------------------------------------------------------
        MOVB      *-SP[48],#9,UNC       ; [CPU_] |1505| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1506,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1506 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1506| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1506| 
        SUBB      XAR5,#48              ; [CPU_U] |1506| 
        MOVZ      AR7,AR5               ; [CPU_] |1506| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1506| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1507,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1507 | return F_MUTIPLCOMMAND;                                                
; 1508 | case DEFERENTPOINT:             //圆弧段 defferentpoint             
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1507| 
        B         $C$L179,UNC           ; [CPU_] |1507| 
        ; branch occurs ; [] |1507| 
$C$L157:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1509,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1509 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1509| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1509| 
        SUBB      XAR5,#48              ; [CPU_U] |1509| 
        MOVZ      AR7,AR5               ; [CPU_] |1509| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1509| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1510,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1510 | return F_MUTIPLCOMMAND;                                                
; 1511 | case SAMEPOINT: // 同一点                                           
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1510| 
        B         $C$L179,UNC           ; [CPU_] |1510| 
        ; branch occurs ; [] |1510| 
$C$L158:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1512,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1512 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1512| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1512| 
        SUBB      XAR4,#48              ; [CPU_U] |1512| 
        MOVZ      AR4,AR4               ; [CPU_] |1512| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1512| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1513,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1513 | break;                                                                 
; 1514 | default:                //不存在                                    
; 1515 | break;                                                                 
; 1517 | break;                                                                 
; 1519 | case F_PH: // 恢复座标 、 x--位置、y--功率                   
; 1520 | //----------- 修改 为 新座标 ---------------                     
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1513| 
        ; branch occurs ; [] |1513| 
$C$L159:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1502,column 5,is_stmt,isa 0
        CMPB      AL,#0                 ; [CPU_] |1502| 
        B         $C$L157,EQ            ; [CPU_] |1502| 
        ; branchcc occurs ; [] |1502| 
        CMPB      AL,#1                 ; [CPU_] |1502| 
        B         $C$L158,EQ            ; [CPU_] |1502| 
        ; branchcc occurs ; [] |1502| 
        CMPB      AL,#2                 ; [CPU_] |1502| 
        B         $C$L156,EQ            ; [CPU_] |1502| 
        ; branchcc occurs ; [] |1502| 
        B         $C$L148,UNC           ; [CPU_] |1502| 
        ; branch occurs ; [] |1502| 
$C$L160:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1521,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1521 | LinePos1.laserPwr = LinePos1.centery;  // Y --- 功率                 
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[26]          ; [CPU_] |1521| 
        F32TOI16  R0H,R0H               ; [CPU_] |1521| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R0H               ; [CPU_] |1521| 
        MOV       *-SP[9],AL            ; [CPU_] |1521| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1522,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1522 | if(bScanx) {  // x 不变                                              
;----------------------------------------------------------------------
        MOVW      DP,#_bScanx           ; [CPU_U] 
        MOV       AL,@_bScanx           ; [CPU_] |1522| 
        B         $C$L161,EQ            ; [CPU_] |1522| 
        ; branchcc occurs ; [] |1522| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1523,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1523 | LinePos1.Pos.LyPos = LinePos1.centerx; // 位置                       
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1523| 
        F32TOI32  R0H,R0H               ; [CPU_] |1523| 
        NOP       ; [CPU_] 
        MOV32     *-SP[38],R0H          ; [CPU_] |1523| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1524,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1524 | }else { // y 不变                                                    
;----------------------------------------------------------------------
        B         $C$L162,UNC           ; [CPU_] |1524| 
        ; branch occurs ; [] |1524| 
$C$L161:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1525,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1525 | LinePos1.Pos.LxPos = LinePos1.centerx; // 位置                       
; 1527 | // ;break; 绝对 不能有                                            
; 1528 | case F_PD:                                                             
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1525| 
        F32TOI32  R0H,R0H               ; [CPU_] |1525| 
        NOP       ; [CPU_] 
        MOV32     *-SP[40],R0H          ; [CPU_] |1525| 
$C$L162:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1529,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1529 | ChgUnitEnable = 0;      //禁止改变单位                           
;----------------------------------------------------------------------
        MOVW      DP,#_ChgUnitEnable    ; [CPU_U] 
        MOV       @_ChgUnitEnable,#0    ; [CPU_] |1529| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1530,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1530 | if(CUT2DPOSEQU(LinePos1,0))     {  break;       } //同一点,则忽略
;     | 。 不重新调  ,使用上次的                                     
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[38]          ; [CPU_] |1530| 
        SUBL      ACC,*-SP[42]          ; [CPU_] |1530| 
        ABS       ACC                   ; [CPU_] |1530| 
        B         $C$L163,GT            ; [CPU_] |1530| 
        ; branchcc occurs ; [] |1530| 
        MOVL      ACC,*-SP[40]          ; [CPU_] |1530| 
        SUBL      ACC,*-SP[44]          ; [CPU_] |1530| 
        ABS       ACC                   ; [CPU_] |1530| 
        B         $C$L163,GT            ; [CPU_] |1530| 
        ; branchcc occurs ; [] |1530| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1530,column 36,is_stmt,isa 0
        B         $C$L148,UNC           ; [CPU_] |1530| 
        ; branch occurs ; [] |1530| 
$C$L163:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1531,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 1531 | else {  LinePreDeal(&LinePos1); }//预处理(计算长度)             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1531| 
        SUBB      XAR4,#48              ; [CPU_U] |1531| 
        MOVZ      AR4,AR4               ; [CPU_] |1531| 
$C$DW$319	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$319, DW_AT_low_pc(0x00)
	.dwattr $C$DW$319, DW_AT_name("_LinePreDeal")
	.dwattr $C$DW$319, DW_AT_TI_call

        LCR       #_LinePreDeal         ; [CPU_] |1531| 
        ; call occurs [#_LinePreDeal] ; [] |1531| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1533,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1533 | if(CUT2DPOSEQU(LinePos1,MinDistance)) //range 座标相同,范围 ,需�
;     | ��复座标                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_MinDistance      ; [CPU_U] 
        MOVL      ACC,*-SP[38]          ; [CPU_] |1533| 
        MOVX      TL,@_MinDistance      ; [CPU_] |1533| 
        SUBL      ACC,*-SP[42]          ; [CPU_] |1533| 
        ABS       ACC                   ; [CPU_] |1533| 
        CMPL      ACC,XT                ; [CPU_] |1533| 
        B         $C$L167,GT            ; [CPU_] |1533| 
        ; branchcc occurs ; [] |1533| 
        MOVL      ACC,*-SP[40]          ; [CPU_] |1533| 
        MOVX      TL,@_MinDistance      ; [CPU_] |1533| 
        SUBL      ACC,*-SP[44]          ; [CPU_] |1533| 
        ABS       ACC                   ; [CPU_] |1533| 
        CMPL      ACC,XT                ; [CPU_] |1533| 
        B         $C$L167,GT            ; [CPU_] |1533| 
        ; branchcc occurs ; [] |1533| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1535,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1535 | if(LinePos1.nCommandID == F_PH) { // ph                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[48]           ; [CPU_] |1535| 
        CMPB      AL,#10                ; [CPU_] |1535| 
        B         $C$L165,NEQ           ; [CPU_] |1535| 
        ; branchcc occurs ; [] |1535| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1536,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1536 | if(m_bComma || IsNextF_PH() ) // 还有线点 ，太近则忽略 该点
;----------------------------------------------------------------------
        MOV       AL,@_m_bComma         ; [CPU_] |1536| 
        B         $C$L164,NEQ           ; [CPU_] |1536| 
        ; branchcc occurs ; [] |1536| 
$C$DW$320	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$320, DW_AT_low_pc(0x00)
	.dwattr $C$DW$320, DW_AT_name("_IsNextF_PH")
	.dwattr $C$DW$320, DW_AT_TI_call

        LCR       #_IsNextF_PH          ; [CPU_] |1536| 
        ; call occurs [#_IsNextF_PH] ; [] |1536| 
        CMPB      AL,#0                 ; [CPU_] |1536| 
        B         $C$L167,EQ            ; [CPU_] |1536| 
        ; branchcc occurs ; [] |1536| 
$C$L164:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1538,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1538 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1538| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1538| 
        SUBB      XAR4,#48              ; [CPU_U] |1538| 
        MOVZ      AR4,AR4               ; [CPU_] |1538| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1538| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1539,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1539 | break;                                                                 
; 1541 | }else{ // pd                                                           
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1539| 
        ; branch occurs ; [] |1539| 
$C$L165:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1542,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1542 | if(m_bComma || IsNextF_PD() ) // 还有线点 ，太近则忽略 该点
;----------------------------------------------------------------------
        MOV       AL,@_m_bComma         ; [CPU_] |1542| 
        B         $C$L166,NEQ           ; [CPU_] |1542| 
        ; branchcc occurs ; [] |1542| 
$C$DW$321	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$321, DW_AT_low_pc(0x00)
	.dwattr $C$DW$321, DW_AT_name("_IsNextF_PD")
	.dwattr $C$DW$321, DW_AT_TI_call

        LCR       #_IsNextF_PD          ; [CPU_] |1542| 
        ; call occurs [#_IsNextF_PD] ; [] |1542| 
        CMPB      AL,#0                 ; [CPU_] |1542| 
        B         $C$L167,EQ            ; [CPU_] |1542| 
        ; branchcc occurs ; [] |1542| 
$C$L166:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1544,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1544 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1544| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1544| 
        SUBB      XAR4,#48              ; [CPU_U] |1544| 
        MOVZ      AR4,AR4               ; [CPU_] |1544| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1544| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1545,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1545 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1545| 
        ; branch occurs ; [] |1545| 
$C$L167:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1549,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1549 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1549| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1549| 
        SUBB      XAR5,#48              ; [CPU_U] |1549| 
        MOVZ      AR7,AR5               ; [CPU_] |1549| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1549| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1550,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1550 | return F_MUTIPLCOMMAND;                                                
; 1552 | case F_SCA:             //改变单位,精度                          
; 1553 | case F_IP:                                                             
;----------------------------------------------------------------------
        MOVB      AL,#16                ; [CPU_] |1550| 
        B         $C$L179,UNC           ; [CPU_] |1550| 
        ; branch occurs ; [] |1550| 
$C$L168:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1554,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1554 | *lPos = LinePos1;                       //需要送出--但单位已改
;     | 变,只能用命令                                                    
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1554| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1554| 
        SUBB      XAR5,#48              ; [CPU_U] |1554| 
        MOVZ      AR7,AR5               ; [CPU_] |1554| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1554| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1555,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1555 | return F_SINGLECOMMAND;                                                
; 1557 | case F_PL: // 样 片 序 号 , 只 传 递不 解 析              
; 1559 | //                              Hpgl_PLX = LinePos1.centerx;    //前�
;     | �已 保 存 座 标                                                   
; 1560 | //                              Hpgl_PLY = LinePos1.centery;           
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1555| 
        B         $C$L179,UNC           ; [CPU_] |1555| 
        ; branch occurs ; [] |1555| 
$C$L169:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1561,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1561 | LinePos1.Pos = (*lPos).Pos;     //  恢复座标 , 不恢复会出错  
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1561| 
        MOVB      ACC,#8                ; [CPU_] |1561| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1561| 
        MOVL      XAR7,ACC              ; [CPU_] |1561| 
        SUBB      XAR4,#40              ; [CPU_U] |1561| 
        MOVZ      AR4,AR4               ; [CPU_] |1561| 
        RPT       #3
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1561| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1562,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1562 | *lPos=LinePos1;                 // 送 出                             
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1562| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1562| 
        SUBB      XAR5,#48              ; [CPU_U] |1562| 
        MOVZ      AR7,AR5               ; [CPU_] |1562| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1562| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1563,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1563 | return F_SINGLECOMMAND; // PC 同步 等待 指令                     
; 1566 | case F_IN: //参数初始化(由调用程序计算相应的Filefactor  
; 1567 | //直接取用                                                         
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1563| 
        B         $C$L179,UNC           ; [CPU_] |1563| 
        ; branch occurs ; [] |1563| 
$C$L170:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1568,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1568 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1568| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1568| 
        SUBB      XAR5,#48              ; [CPU_U] |1568| 
        MOVZ      AR7,AR5               ; [CPU_] |1568| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1568| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1569,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1569 | return F_SINGLECOMMAND;                                                
; 1570 | case F_LG: // 启动内置逻辑分析仪, 进行数据捕捉          
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1569| 
        B         $C$L179,UNC           ; [CPU_] |1569| 
        ; branch occurs ; [] |1569| 
$C$L171:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1571,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1571 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1571| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1571| 
        SUBB      XAR5,#48              ; [CPU_U] |1571| 
        MOVZ      AR7,AR5               ; [CPU_] |1571| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1571| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1572,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1572 | return F_SINGLECOMMAND; //                                             
; 1573 | case F_LI: // 激光条件出光延迟                                 
; 1575 | //if(IsNextF_PD())  // 下一指令 是 PD 则转换为 线条属性，
;     |  运动时开光                                                       
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1572| 
        B         $C$L179,UNC           ; [CPU_] |1572| 
        ; branch occurs ; [] |1572| 
$C$L172:    

$C$DW$322	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$322, DW_AT_low_pc(0x00)
	.dwattr $C$DW$322, DW_AT_high_pc(0x00)
$C$DW$323	.dwtag  DW_TAG_variable
	.dwattr $C$DW$323, DW_AT_name("fun")
	.dwattr $C$DW$323, DW_AT_TI_symbol_name("_fun")
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$323, DW_AT_location[DW_OP_breg20 -50]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1577,column 14,is_stmt,isa 0
;----------------------------------------------------------------------
; 1577 | U32 fun = LinePos1.centerx; // 功能                                  
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1577| 
        F32TOUI32 R0H,R0H               ; [CPU_] |1577| 
        NOP       ; [CPU_] 
        MOV32     *-SP[50],R0H          ; [CPU_] |1577| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1578,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1578 | fun /= 10; // units: us-->10us                                         
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1578| 
        MOVL      XAR6,ACC              ; [CPU_] |1578| 
        MOVL      P,*-SP[50]            ; [CPU_] |1578| 
        MOVB      ACC,#0                ; [CPU_] |1578| 
        RPT       #31
||     SUBCUL    ACC,XAR6              ; [CPU_] |1578| 
        MOVL      *-SP[50],P            ; [CPU_] |1578| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1579,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1579 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错，centerx,center
;     | y 还原                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1579| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1579| 
        SUBB      XAR4,#48              ; [CPU_U] |1579| 
        MOVZ      AR4,AR4               ; [CPU_] |1579| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1579| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1580,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1580 | LinePos1.funpara = ((fun&0x1FFF) | (1L<<13)); // bit15,14,13 功能码�
;     | ��1---出光 延迟， bit12~0 值。                                  
;----------------------------------------------------------------------
        AND       AL,*-SP[50],#0x1fff   ; [CPU_] |1580| 
        OR        AL,#0x2000            ; [CPU_] |1580| 
        MOV       *-SP[8],AL            ; [CPU_] |1580| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1581,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1581 | break;                                                                 
; 1584 | case F_LF: //激光关光延迟 1                                      
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1581| 
        ; branch occurs ; [] |1581| 
	.dwendtag $C$DW$322

$C$L173:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1586,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1586 | if(LinePos1.nCommandID == F_LF) { // 关激光                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[48]           ; [CPU_] |1586| 
        CMPB      AL,#26                ; [CPU_] |1586| 
        B         $C$L174,NEQ           ; [CPU_] |1586| 
        ; branchcc occurs ; [] |1586| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1587,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 1587 | if(IsNextF_PD())  // 下一指令 是 PD 则转换为 线条属性， �
;     | ��动时关光                                                         
;----------------------------------------------------------------------
$C$DW$324	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$324, DW_AT_low_pc(0x00)
	.dwattr $C$DW$324, DW_AT_name("_IsNextF_PD")
	.dwattr $C$DW$324, DW_AT_TI_call

        LCR       #_IsNextF_PD          ; [CPU_] |1587| 
        ; call occurs [#_IsNextF_PD] ; [] |1587| 
        CMPB      AL,#0                 ; [CPU_] |1587| 
        B         $C$L174,EQ            ; [CPU_] |1587| 
        ; branchcc occurs ; [] |1587| 

$C$DW$325	.dwtag  DW_TAG_lexical_block
	.dwattr $C$DW$325, DW_AT_low_pc(0x00)
	.dwattr $C$DW$325, DW_AT_high_pc(0x00)
$C$DW$326	.dwtag  DW_TAG_variable
	.dwattr $C$DW$326, DW_AT_name("fun")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_fun")
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$326, DW_AT_location[DW_OP_breg20 -50]

	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1589,column 15,is_stmt,isa 0
;----------------------------------------------------------------------
; 1589 | U32 fun = LinePos1.centerx; // 功能                                  
;----------------------------------------------------------------------
        MOV32     R0H,*-SP[28]          ; [CPU_] |1589| 
        F32TOUI32 R0H,R0H               ; [CPU_] |1589| 
        NOP       ; [CPU_] 
        MOV32     *-SP[50],R0H          ; [CPU_] |1589| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1590,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1590 | fun /= 10; // units: us-->10us                                         
;----------------------------------------------------------------------
        MOVB      ACC,#10               ; [CPU_] |1590| 
        MOVL      XAR6,ACC              ; [CPU_] |1590| 
        MOVL      P,*-SP[50]            ; [CPU_] |1590| 
        MOVB      ACC,#0                ; [CPU_] |1590| 
        RPT       #31
||     SUBCUL    ACC,XAR6              ; [CPU_] |1590| 
        MOVL      *-SP[50],P            ; [CPU_] |1590| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1591,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1591 | LinePos1 = *lPos;  //恢复座标 , 不恢复会出错，centerx,center
;     | y 还原                                                               
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1591| 
        MOVL      XAR7,*-SP[4]          ; [CPU_] |1591| 
        SUBB      XAR4,#48              ; [CPU_U] |1591| 
        MOVZ      AR4,AR4               ; [CPU_] |1591| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1591| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1592,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1592 | LinePos1.funpara = ((fun&0x1FFF) | (2L<<13)); // bit15,14,13 功能码�
;     | ��2---关光 延迟， bit12~0 值。                                  
;----------------------------------------------------------------------
        AND       AL,*-SP[50],#0x1fff   ; [CPU_] |1592| 
        OR        AL,#0x4000            ; [CPU_] |1592| 
        MOV       *-SP[8],AL            ; [CPU_] |1592| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1593,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1593 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L148,UNC           ; [CPU_] |1593| 
        ; branch occurs ; [] |1593| 
	.dwendtag $C$DW$325

$C$L174:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1597,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1597 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1597| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1597| 
        SUBB      XAR5,#48              ; [CPU_U] |1597| 
        MOVZ      AR7,AR5               ; [CPU_] |1597| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1597| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1598,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1598 | return F_SINGLECOMMAND;                                                
; 1600 | case F_PO: break;       //前面已处理                              
; 1601 | case F_TS: break;                                                      
; 1602 | case F_PS:      // 打标签, 在全局变量中，不需要再送     
; 1603 |         // *lPos=LinePos1;                      //送出               
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1598| 
        B         $C$L179,UNC           ; [CPU_] |1598| 
        ; branch occurs ; [] |1598| 
$C$L175:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1604,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1604 | return F_SINGLECOMMAND; //                                             
; 1605 | case F_WF: // 等待触发，无数据                                 
; 1606 | case F_WH: // 等待硬件触发，无数据                           
; 1607 | case F_PW: // 功率、频率 2                                        
; 1608 | case F_PY: // 转角延迟时间 1                                     
; 1609 | case F_SCX:     // 扫描终点坐标 1                                
; 1610 | case F_SCY: // 1                                                       
; 1611 | case F_MK: //标刻延迟 1                                            
; 1612 | case F_VSA: //最大速度设置 1                                     
; 1613 | case F_VSB: //限速行千分比                                       
; 1614 | case F_VSC: //空走速度                                             
; 1615 | case F_JM: //跳转延迟 1                                            
; 1616 | case F_KT: //保持时间 1                                            
; 1617 | case F_LS: //激光出光延迟 1                                      
; 1618 | case F_LM: //激光模式设定 1                                      
; 1619 | case F_WD: //触发长度值 2                                         
; 1620 | case F_PR:      //功率梯度，4 字                                 
; 1621 | case F_VR:      //速度梯度，4                                     
; 1622 | case F_WSF: // 文件循环 起始点， 带循环次数               
; 1623 | case F_WSH: // 文件循环终止点，有触发方式及距离长度 �
;     | ��                                                                     
; 1624 | case ENDCODE:                                                          
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1604| 
        B         $C$L179,UNC           ; [CPU_] |1604| 
        ; branch occurs ; [] |1604| 
$C$L176:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1625,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1625 | *lPos=LinePos1;                 //送出                               
;----------------------------------------------------------------------
        MOVZ      AR5,SP                ; [CPU_] |1625| 
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1625| 
        SUBB      XAR5,#48              ; [CPU_U] |1625| 
        MOVZ      AR7,AR5               ; [CPU_] |1625| 
        RPT       #41
||     PREAD     *XAR4++,*XAR7         ; [CPU_] |1625| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1626,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 1626 | return F_SINGLECOMMAND;                                                
; 1628 | default:                                                               
; 1629 | break;                                                                 
; 1631 | break;                                                                 
; 1632 | //-----------其它----------------------------------------            
; 1633 | case F_UNKNOW:  //UNKNOW 命令及FORMATERR                            
; 1634 | break;                                                                 
; 1635 | default:                //UNKNOW 命令                                
; 1636 | break;                                                                 
; 1639 | }while(1);                                                             
;----------------------------------------------------------------------
        MOVB      AL,#15                ; [CPU_] |1626| 
        B         $C$L179,UNC           ; [CPU_] |1626| 
        ; branch occurs ; [] |1626| 
$C$L177:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1481,column 4,is_stmt,isa 0
        MOV       AH,*-SP[48]           ; [CPU_] |1481| 
        MOV       AL,AH                 ; [CPU_] |1481| 
        ADDB      AL,#-4                ; [CPU_] |1481| 
        CMPB      AL,#49                ; [CPU_] |1481| 
        B         $C$L148,HI            ; [CPU_] |1481| 
        ; branchcc occurs ; [] |1481| 
        MOV       AL,AH                 ; [CPU_] |1481| 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR7,#$C$SW5          ; [CPU_U] |1481| 
        ADDB      AL,#-4                ; [CPU_] |1481| 
        MOV       ACC,AL << #1          ; [CPU_] |1481| 
        MOV       ACC,AL                ; [CPU_] |1481| 
        ADDL      XAR7,ACC              ; [CPU_] |1481| 
        MOVL      XAR7,*XAR7            ; [CPU_] |1481| 
        LB        *XAR7                 ; [CPU_] |1481| 
        ; branch occurs ; [] |1481| 
	.sect	".switch:_EnCodeHPGL_MC_ReadHPGL"
	.clink
$C$SW5:	.long	$C$L155	; 4
	.long	$C$L148	; 0
	.long	$C$L153	; 6
	.long	$C$L151	; 7
	.long	$C$L148	; 0
	.long	$C$L162	; 9
	.long	$C$L160	; 10
	.long	$C$L176	; 11
	.long	$C$L176	; 12
	.long	$C$L176	; 13
	.long	$C$L168	; 14
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L176	; 17
	.long	$C$L176	; 18
	.long	$C$L176	; 19
	.long	$C$L176	; 20
	.long	$C$L176	; 21
	.long	$C$L176	; 22
	.long	$C$L176	; 23
	.long	$C$L176	; 24
	.long	$C$L176	; 25
	.long	$C$L173	; 26
	.long	$C$L176	; 27
	.long	$C$L176	; 28
	.long	$C$L176	; 29
	.long	$C$L176	; 30
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L170	; 35
	.long	$C$L148	; 0
	.long	$C$L176	; 37
	.long	$C$L175	; 38
	.long	$C$L148	; 39
	.long	$C$L148	; 40
	.long	$C$L176	; 41
	.long	$C$L176	; 42
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L148	; 0
	.long	$C$L168	; 49
	.long	$C$L176	; 50
	.long	$C$L172	; 51
	.long	$C$L171	; 52
	.long	$C$L169	; 53
	.sect	".text"
$C$L178:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1472,column 3,is_stmt,isa 0
        CMPB      AL,#0                 ; [CPU_] |1472| 
        B         $C$L148,EQ            ; [CPU_] |1472| 
        ; branchcc occurs ; [] |1472| 
        CMPB      AL,#15                ; [CPU_] |1472| 
        B         $C$L177,EQ            ; [CPU_] |1472| 
        ; branchcc occurs ; [] |1472| 
        CMPB      AL,#16                ; [CPU_] |1472| 
        B         $C$L177,EQ            ; [CPU_] |1472| 
        ; branchcc occurs ; [] |1472| 
        CMPB      AL,#30                ; [CPU_] |1472| 
        B         $C$L150,EQ            ; [CPU_] |1472| 
        ; branchcc occurs ; [] |1472| 
        B         $C$L148,UNC           ; [CPU_] |1472| 
        ; branch occurs ; [] |1472| 
$C$L179:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1640,column 1,is_stmt,isa 0
        SUBB      SP,#50                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$327	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$327, DW_AT_low_pc(0x00)
	.dwattr $C$DW$327, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$311, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$311, DW_AT_TI_end_line(0x668)
	.dwattr $C$DW$311, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$311

	.sect	".text"
	.clink
	.global	_GetCoordinate_Double

$C$DW$328	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$328, DW_AT_name("GetCoordinate_Double")
	.dwattr $C$DW$328, DW_AT_low_pc(_GetCoordinate_Double)
	.dwattr $C$DW$328, DW_AT_high_pc(0x00)
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_GetCoordinate_Double")
	.dwattr $C$DW$328, DW_AT_external
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$328, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$328, DW_AT_TI_begin_line(0x670)
	.dwattr $C$DW$328, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$328, DW_AT_TI_max_frame_size(-14)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1649,column 1,is_stmt,address _GetCoordinate_Double,isa 0

	.dwfde $C$DW$CIE, _GetCoordinate_Double
$C$DW$329	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$329, DW_AT_name("plx")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_plx")
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$329, DW_AT_location[DW_OP_reg12]

$C$DW$330	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$330, DW_AT_name("ply")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_ply")
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$330, DW_AT_location[DW_OP_reg14]

;----------------------------------------------------------------------
; 1648 | BOOL GetCoordinate_Double(I32 *plx,I32 *ply)                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCoordinate_Double         FR SIZE:  12           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter, 11 Auto,  0 SOE     *
;***************************************************************

_GetCoordinate_Double:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -14
$C$DW$331	.dwtag  DW_TAG_variable
	.dwattr $C$DW$331, DW_AT_name("plx")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_plx")
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$331, DW_AT_location[DW_OP_breg20 -2]

$C$DW$332	.dwtag  DW_TAG_variable
	.dwattr $C$DW$332, DW_AT_name("ply")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_ply")
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$332, DW_AT_location[DW_OP_breg20 -4]

$C$DW$333	.dwtag  DW_TAG_variable
	.dwattr $C$DW$333, DW_AT_name("cCode")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_cCode")
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$333, DW_AT_location[DW_OP_breg20 -5]

$C$DW$334	.dwtag  DW_TAG_variable
	.dwattr $C$DW$334, DW_AT_name("lX")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_lX")
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$334, DW_AT_location[DW_OP_breg20 -8]

$C$DW$335	.dwtag  DW_TAG_variable
	.dwattr $C$DW$335, DW_AT_name("lY")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_lY")
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$335, DW_AT_location[DW_OP_breg20 -10]

$C$DW$336	.dwtag  DW_TAG_variable
	.dwattr $C$DW$336, DW_AT_name("bPositive")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_bPositive")
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$336, DW_AT_location[DW_OP_breg20 -11]

;----------------------------------------------------------------------
; 1650 | char cCode;                                                            
; 1651 | I32 lX,lY;                                                             
; 1652 | BOOL bPositive;                                                        
;----------------------------------------------------------------------
        MOVL      *-SP[4],XAR5          ; [CPU_] |1649| 
        MOVL      *-SP[2],XAR4          ; [CPU_] |1649| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1654,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1654 | m_bComma=0;                             //清逗号结尾标志        
; 1655 | //LastCommand=CommandID;        //保存命令                         
; 1656 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1654| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1657,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1657 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个                                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1657| 
        SUBB      XAR4,#5               ; [CPU_U] |1657| 
        MOVZ      AR4,AR4               ; [CPU_] |1657| 
$C$DW$337	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$337, DW_AT_low_pc(0x00)
	.dwattr $C$DW$337, DW_AT_name("_GetChar")
	.dwattr $C$DW$337, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1657| 
        ; call occurs [#_GetChar] ; [] |1657| 
        CMPB      AL,#0                 ; [CPU_] |1657| 
        B         $C$L181,NEQ           ; [CPU_] |1657| 
        ; branchcc occurs ; [] |1657| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1657,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1658 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1657| 
        B         $C$L215,UNC           ; [CPU_] |1657| 
        ; branch occurs ; [] |1657| 
$C$L180:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1660,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1660 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1660| 
        SUBB      XAR4,#5               ; [CPU_U] |1660| 
        MOVZ      AR4,AR4               ; [CPU_] |1660| 
$C$DW$338	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$338, DW_AT_low_pc(0x00)
	.dwattr $C$DW$338, DW_AT_name("_GetChar")
	.dwattr $C$DW$338, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1660| 
        ; call occurs [#_GetChar] ; [] |1660| 
        CMPB      AL,#0                 ; [CPU_] |1660| 
        B         $C$L181,NEQ           ; [CPU_] |1660| 
        ; branchcc occurs ; [] |1660| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1660,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1662 | //读符号                                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1660| 
        B         $C$L215,UNC           ; [CPU_] |1660| 
        ; branch occurs ; [] |1660| 
$C$L181:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1658,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1658| 
        CMPB      AL,#32                ; [CPU_] |1658| 
        B         $C$L180,EQ            ; [CPU_] |1658| 
        ; branchcc occurs ; [] |1658| 
        CMPB      AL,#13                ; [CPU_] |1658| 
        B         $C$L180,EQ            ; [CPU_] |1658| 
        ; branchcc occurs ; [] |1658| 
        CMPB      AL,#10                ; [CPU_] |1658| 
        B         $C$L180,EQ            ; [CPU_] |1658| 
        ; branchcc occurs ; [] |1658| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1663,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1663 | if((cCode==';'))  //分号则返回无座标                           
;----------------------------------------------------------------------
        CMPB      AL,#59                ; [CPU_] |1663| 
        B         $C$L182,NEQ           ; [CPU_] |1663| 
        ; branchcc occurs ; [] |1663| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1665,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1665 | return F_NOCOOR;        //return no coordinate //F_FORMATERR;          
; 1667 | //读符号值                                                         
;----------------------------------------------------------------------
        MOVB      AL,#33                ; [CPU_] |1665| 
        B         $C$L215,UNC           ; [CPU_] |1665| 
        ; branch occurs ; [] |1665| 
$C$L182:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1668,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1668 | bPositive=TRUE;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[11],#1,UNC       ; [CPU_] |1668| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1669,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1669 | if(cCode=='-')                                                         
;----------------------------------------------------------------------
        CMPB      AL,#45                ; [CPU_] |1669| 
        B         $C$L183,NEQ           ; [CPU_] |1669| 
        ; branchcc occurs ; [] |1669| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1671,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1671 | bPositive=false;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |1671| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1672,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1672 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1672| 
        SUBB      XAR4,#5               ; [CPU_U] |1672| 
        MOVZ      AR4,AR4               ; [CPU_] |1672| 
$C$DW$339	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$339, DW_AT_low_pc(0x00)
	.dwattr $C$DW$339, DW_AT_name("_GetChar")
	.dwattr $C$DW$339, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1672| 
        ; call occurs [#_GetChar] ; [] |1672| 
        CMPB      AL,#0                 ; [CPU_] |1672| 
        B         $C$L186,NEQ           ; [CPU_] |1672| 
        ; branchcc occurs ; [] |1672| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1672,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1672| 
        B         $C$L215,UNC           ; [CPU_] |1672| 
        ; branch occurs ; [] |1672| 
$C$L183:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1674,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1674 | else if(cCode=='+')                                                    
;----------------------------------------------------------------------
        CMPB      AL,#43                ; [CPU_] |1674| 
        B         $C$L184,NEQ           ; [CPU_] |1674| 
        ; branchcc occurs ; [] |1674| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1676,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1676 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1676| 
        SUBB      XAR4,#5               ; [CPU_U] |1676| 
        MOVZ      AR4,AR4               ; [CPU_] |1676| 
$C$DW$340	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$340, DW_AT_low_pc(0x00)
	.dwattr $C$DW$340, DW_AT_name("_GetChar")
	.dwattr $C$DW$340, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1676| 
        ; call occurs [#_GetChar] ; [] |1676| 
        CMPB      AL,#0                 ; [CPU_] |1676| 
        B         $C$L186,NEQ           ; [CPU_] |1676| 
        ; branchcc occurs ; [] |1676| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1676,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1676| 
        B         $C$L215,UNC           ; [CPU_] |1676| 
        ; branch occurs ; [] |1676| 
$C$L184:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1678,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1678 | else if(!((cCode<='9')&&(cCode>='0')))  //非数据                    
;----------------------------------------------------------------------
        CMPB      AL,#57                ; [CPU_] |1678| 
        B         $C$L185,GT            ; [CPU_] |1678| 
        ; branchcc occurs ; [] |1678| 
        CMPB      AL,#48                ; [CPU_] |1678| 
        B         $C$L186,GEQ           ; [CPU_] |1678| 
        ; branchcc occurs ; [] |1678| 
$C$L185:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1680,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1680 | return F_FORMATERR;  //返回格式错误                              
;----------------------------------------------------------------------
        MOVB      AL,#32                ; [CPU_] |1680| 
        B         $C$L215,UNC           ; [CPU_] |1680| 
        ; branch occurs ; [] |1680| 
$C$L186:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1683,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1683 | lX=0;                                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1683| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1683| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1684,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1684 | while(1)                                                               
;----------------------------------------------------------------------
$C$L187:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1686,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1686 | if((cCode<='9')&&(cCode>='0'))                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1686| 
        CMPB      AL,#57                ; [CPU_] |1686| 
        B         $C$L188,GT            ; [CPU_] |1686| 
        ; branchcc occurs ; [] |1686| 
        CMPB      AL,#48                ; [CPU_] |1686| 
        B         $C$L188,LT            ; [CPU_] |1686| 
        ; branchcc occurs ; [] |1686| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1688,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1688 | lX=lX*10+cCode-'0';                                                    
;----------------------------------------------------------------------
        MOVL      P,*-SP[8]             ; [CPU_] |1688| 
        SPM       #1                    ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] |1688| 
        LSL       ACC,3                 ; [CPU_] |1688| 
        ADDL      ACC,P << PM           ; [CPU_] |1688| 
        ADD       ACC,*-SP[5]           ; [CPU_] |1688| 
        SUBB      ACC,#48               ; [CPU_] |1688| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1688| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1689,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1689 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1689| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#5               ; [CPU_U] |1689| 
        MOVZ      AR4,AR4               ; [CPU_] |1689| 
$C$DW$341	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$341, DW_AT_low_pc(0x00)
	.dwattr $C$DW$341, DW_AT_name("_GetChar")
	.dwattr $C$DW$341, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1689| 
        ; call occurs [#_GetChar] ; [] |1689| 
        CMPB      AL,#0                 ; [CPU_] |1689| 
        B         $C$L187,NEQ           ; [CPU_] |1689| 
        ; branchcc occurs ; [] |1689| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1689,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1689| 
        B         $C$L215,UNC           ; [CPU_] |1689| 
        ; branch occurs ; [] |1689| 
$C$L188:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1691,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1691 | else if((cCode==0x0a)||(cCode==0x0d))                                  
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |1691| 
        B         $C$L189,EQ            ; [CPU_] |1691| 
        ; branchcc occurs ; [] |1691| 
        CMPB      AL,#13                ; [CPU_] |1691| 
        B         $C$L191,NEQ           ; [CPU_] |1691| 
        ; branchcc occurs ; [] |1691| 
$C$L189:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1693,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1693 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1693| 
        SUBB      XAR4,#5               ; [CPU_U] |1693| 
        MOVZ      AR4,AR4               ; [CPU_] |1693| 
$C$DW$342	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$342, DW_AT_low_pc(0x00)
	.dwattr $C$DW$342, DW_AT_name("_GetChar")
	.dwattr $C$DW$342, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1693| 
        ; call occurs [#_GetChar] ; [] |1693| 
        CMPB      AL,#0                 ; [CPU_] |1693| 
        B         $C$L187,NEQ           ; [CPU_] |1693| 
        ; branchcc occurs ; [] |1693| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1693,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1695 | else                                                                   
; 1697 |         break;                                                         
; 1700 | //忽略空格                                                         
; 1701 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1693| 
        B         $C$L215,UNC           ; [CPU_] |1693| 
        ; branch occurs ; [] |1693| 
$C$L190:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1703,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1703 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1703| 
        SUBB      XAR4,#5               ; [CPU_U] |1703| 
        MOVZ      AR4,AR4               ; [CPU_] |1703| 
$C$DW$343	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$343, DW_AT_low_pc(0x00)
	.dwattr $C$DW$343, DW_AT_name("_GetChar")
	.dwattr $C$DW$343, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1703| 
        ; call occurs [#_GetChar] ; [] |1703| 
        CMPB      AL,#0                 ; [CPU_] |1703| 
        B         $C$L191,NEQ           ; [CPU_] |1703| 
        ; branchcc occurs ; [] |1703| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1703,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1705 | //忽孕∈�                                                         
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1703| 
        B         $C$L215,UNC           ; [CPU_] |1703| 
        ; branch occurs ; [] |1703| 
$C$L191:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1701,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1701| 
        CMPB      AL,#32                ; [CPU_] |1701| 
        B         $C$L190,EQ            ; [CPU_] |1701| 
        ; branchcc occurs ; [] |1701| 
        CMPB      AL,#13                ; [CPU_] |1701| 
        B         $C$L190,EQ            ; [CPU_] |1701| 
        ; branchcc occurs ; [] |1701| 
        CMPB      AL,#10                ; [CPU_] |1701| 
        B         $C$L190,EQ            ; [CPU_] |1701| 
        ; branchcc occurs ; [] |1701| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1706,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1706 | if(cCode=='.')                                                         
; 1708 |         do{                                                            
;----------------------------------------------------------------------
        CMPB      AL,#46                ; [CPU_] |1706| 
        B         $C$L195,NEQ           ; [CPU_] |1706| 
        ; branchcc occurs ; [] |1706| 
$C$L192:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1709,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1709 | if(!GetChar(&cCode))                    return F_FAILURE;       //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1709| 
        SUBB      XAR4,#5               ; [CPU_U] |1709| 
        MOVZ      AR4,AR4               ; [CPU_] |1709| 
$C$DW$344	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$344, DW_AT_low_pc(0x00)
	.dwattr $C$DW$344, DW_AT_name("_GetChar")
	.dwattr $C$DW$344, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1709| 
        ; call occurs [#_GetChar] ; [] |1709| 
        CMPB      AL,#0                 ; [CPU_] |1709| 
        B         $C$L193,NEQ           ; [CPU_] |1709| 
        ; branchcc occurs ; [] |1709| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1709,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1709| 
        B         $C$L215,UNC           ; [CPU_] |1709| 
        ; branch occurs ; [] |1709| 
$C$L193:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1710,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1710 | }while((cCode<='9')&&(cCode>='0'));                                    
; 1712 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1710| 
        CMPB      AL,#57                ; [CPU_] |1710| 
        B         $C$L195,GT            ; [CPU_] |1710| 
        ; branchcc occurs ; [] |1710| 
        CMPB      AL,#48                ; [CPU_] |1710| 
        B         $C$L192,GEQ           ; [CPU_] |1710| 
        ; branchcc occurs ; [] |1710| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1713,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1713 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        B         $C$L195,UNC           ; [CPU_] |1713| 
        ; branch occurs ; [] |1713| 
$C$L194:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1715,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1715 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1715| 
        SUBB      XAR4,#5               ; [CPU_U] |1715| 
        MOVZ      AR4,AR4               ; [CPU_] |1715| 
$C$DW$345	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$345, DW_AT_low_pc(0x00)
	.dwattr $C$DW$345, DW_AT_name("_GetChar")
	.dwattr $C$DW$345, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1715| 
        ; call occurs [#_GetChar] ; [] |1715| 
        CMPB      AL,#0                 ; [CPU_] |1715| 
        B         $C$L195,NEQ           ; [CPU_] |1715| 
        ; branchcc occurs ; [] |1715| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1715,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1717 | //读分隔符’，‘                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1715| 
        B         $C$L215,UNC           ; [CPU_] |1715| 
        ; branch occurs ; [] |1715| 
$C$L195:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1713,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1713| 
        CMPB      AL,#32                ; [CPU_] |1713| 
        B         $C$L194,EQ            ; [CPU_] |1713| 
        ; branchcc occurs ; [] |1713| 
        CMPB      AL,#13                ; [CPU_] |1713| 
        B         $C$L194,EQ            ; [CPU_] |1713| 
        ; branchcc occurs ; [] |1713| 
        CMPB      AL,#10                ; [CPU_] |1713| 
        B         $C$L194,EQ            ; [CPU_] |1713| 
        ; branchcc occurs ; [] |1713| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1718,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1718 | if(cCode!=',')          return F_NOCOOR;                        //retur
;     | n no coordinate //       return F_FORMATERR;  //format error           
;----------------------------------------------------------------------
        CMPB      AL,#44                ; [CPU_] |1718| 
        B         $C$L196,EQ            ; [CPU_] |1718| 
        ; branchcc occurs ; [] |1718| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1718,column 18,is_stmt,isa 0
        MOVB      AL,#33                ; [CPU_] |1718| 
        B         $C$L215,UNC           ; [CPU_] |1718| 
        ; branch occurs ; [] |1718| 
$C$L196:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1720,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1720 | if(!bPositive)          lX=-lX;         //加入负号                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |1720| 
        B         $C$L197,NEQ           ; [CPU_] |1720| 
        ; branchcc occurs ; [] |1720| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1720,column 18,is_stmt,isa 0
;----------------------------------------------------------------------
; 1722 | //////////////////////                                                 
; 1723 | //读Y坐标    BEGIN HERE                                             
; 1724 | //////////////////////                                                 
; 1725 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOVL      ACC,*-SP[8]           ; [CPU_] |1720| 
        NEG       ACC                   ; [CPU_] |1720| 
        MOVL      *-SP[8],ACC           ; [CPU_] |1720| 
$C$L197:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1726,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1726 | if(!GetChar(&cCode))                            return F_FAILURE;
;     |          //读一个数据                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1726| 
        SUBB      XAR4,#5               ; [CPU_U] |1726| 
        MOVZ      AR4,AR4               ; [CPU_] |1726| 
$C$DW$346	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$346, DW_AT_low_pc(0x00)
	.dwattr $C$DW$346, DW_AT_name("_GetChar")
	.dwattr $C$DW$346, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1726| 
        ; call occurs [#_GetChar] ; [] |1726| 
        CMPB      AL,#0                 ; [CPU_] |1726| 
        B         $C$L199,NEQ           ; [CPU_] |1726| 
        ; branchcc occurs ; [] |1726| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1726,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1727 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1726| 
        B         $C$L215,UNC           ; [CPU_] |1726| 
        ; branch occurs ; [] |1726| 
$C$L198:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1729,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1729 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1729| 
        SUBB      XAR4,#5               ; [CPU_U] |1729| 
        MOVZ      AR4,AR4               ; [CPU_] |1729| 
$C$DW$347	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$347, DW_AT_low_pc(0x00)
	.dwattr $C$DW$347, DW_AT_name("_GetChar")
	.dwattr $C$DW$347, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1729| 
        ; call occurs [#_GetChar] ; [] |1729| 
        CMPB      AL,#0                 ; [CPU_] |1729| 
        B         $C$L199,NEQ           ; [CPU_] |1729| 
        ; branchcc occurs ; [] |1729| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1729,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1731 | //读符号                                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1729| 
        B         $C$L215,UNC           ; [CPU_] |1729| 
        ; branch occurs ; [] |1729| 
$C$L199:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1727,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1727| 
        CMPB      AL,#32                ; [CPU_] |1727| 
        B         $C$L198,EQ            ; [CPU_] |1727| 
        ; branchcc occurs ; [] |1727| 
        CMPB      AL,#13                ; [CPU_] |1727| 
        B         $C$L198,EQ            ; [CPU_] |1727| 
        ; branchcc occurs ; [] |1727| 
        CMPB      AL,#10                ; [CPU_] |1727| 
        B         $C$L198,EQ            ; [CPU_] |1727| 
        ; branchcc occurs ; [] |1727| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1732,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1732 | bPositive=TRUE;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[11],#1,UNC       ; [CPU_] |1732| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1733,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1733 | if(cCode=='-')                                                         
;----------------------------------------------------------------------
        CMPB      AL,#45                ; [CPU_] |1733| 
        B         $C$L200,NEQ           ; [CPU_] |1733| 
        ; branchcc occurs ; [] |1733| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1735,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1735 | bPositive=FALSE;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[11],#0           ; [CPU_] |1735| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1736,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1736 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1736| 
        SUBB      XAR4,#5               ; [CPU_U] |1736| 
        MOVZ      AR4,AR4               ; [CPU_] |1736| 
$C$DW$348	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$348, DW_AT_low_pc(0x00)
	.dwattr $C$DW$348, DW_AT_name("_GetChar")
	.dwattr $C$DW$348, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1736| 
        ; call occurs [#_GetChar] ; [] |1736| 
        CMPB      AL,#0                 ; [CPU_] |1736| 
        B         $C$L201,NEQ           ; [CPU_] |1736| 
        ; branchcc occurs ; [] |1736| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1736,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1736| 
        B         $C$L215,UNC           ; [CPU_] |1736| 
        ; branch occurs ; [] |1736| 
$C$L200:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1738,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1738 | else if(cCode=='+')                                                    
;----------------------------------------------------------------------
        CMPB      AL,#43                ; [CPU_] |1738| 
        B         $C$L201,NEQ           ; [CPU_] |1738| 
        ; branchcc occurs ; [] |1738| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1740,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1740 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数�                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1740| 
        SUBB      XAR4,#5               ; [CPU_U] |1740| 
        MOVZ      AR4,AR4               ; [CPU_] |1740| 
$C$DW$349	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$349, DW_AT_low_pc(0x00)
	.dwattr $C$DW$349, DW_AT_name("_GetChar")
	.dwattr $C$DW$349, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1740| 
        ; call occurs [#_GetChar] ; [] |1740| 
        CMPB      AL,#0                 ; [CPU_] |1740| 
        B         $C$L201,NEQ           ; [CPU_] |1740| 
        ; branchcc occurs ; [] |1740| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1740,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1742 | //读Y坐标值                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1740| 
        B         $C$L215,UNC           ; [CPU_] |1740| 
        ; branch occurs ; [] |1740| 
$C$L201:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1743,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1743 | lY=0;                                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1743| 
        MOVL      *-SP[10],ACC          ; [CPU_] |1743| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1744,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1744 | while(1)                                                               
;----------------------------------------------------------------------
$C$L202:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1746,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1746 | if((cCode<='9')&&(cCode>='0'))                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1746| 
        CMPB      AL,#57                ; [CPU_] |1746| 
        B         $C$L203,GT            ; [CPU_] |1746| 
        ; branchcc occurs ; [] |1746| 
        CMPB      AL,#48                ; [CPU_] |1746| 
        B         $C$L203,LT            ; [CPU_] |1746| 
        ; branchcc occurs ; [] |1746| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1748,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1748 | lY=lY*10+cCode-'0';                                                    
;----------------------------------------------------------------------
        MOVL      P,*-SP[10]            ; [CPU_] |1748| 
        SPM       #1                    ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] |1748| 
        LSL       ACC,3                 ; [CPU_] |1748| 
        ADDL      ACC,P << PM           ; [CPU_] |1748| 
        ADD       ACC,*-SP[5]           ; [CPU_] |1748| 
        SUBB      ACC,#48               ; [CPU_] |1748| 
        MOVL      *-SP[10],ACC          ; [CPU_] |1748| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1749,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1749 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1749| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#5               ; [CPU_U] |1749| 
        MOVZ      AR4,AR4               ; [CPU_] |1749| 
$C$DW$350	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$350, DW_AT_low_pc(0x00)
	.dwattr $C$DW$350, DW_AT_name("_GetChar")
	.dwattr $C$DW$350, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1749| 
        ; call occurs [#_GetChar] ; [] |1749| 
        CMPB      AL,#0                 ; [CPU_] |1749| 
        B         $C$L202,NEQ           ; [CPU_] |1749| 
        ; branchcc occurs ; [] |1749| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1749,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1749| 
        B         $C$L215,UNC           ; [CPU_] |1749| 
        ; branch occurs ; [] |1749| 
$C$L203:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1751,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1751 | else if((cCode==0x0a)||(cCode==0x0d))                                  
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |1751| 
        B         $C$L204,EQ            ; [CPU_] |1751| 
        ; branchcc occurs ; [] |1751| 
        CMPB      AL,#13                ; [CPU_] |1751| 
        B         $C$L206,NEQ           ; [CPU_] |1751| 
        ; branchcc occurs ; [] |1751| 
$C$L204:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1753,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1753 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1753| 
        SUBB      XAR4,#5               ; [CPU_U] |1753| 
        MOVZ      AR4,AR4               ; [CPU_] |1753| 
$C$DW$351	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$351, DW_AT_low_pc(0x00)
	.dwattr $C$DW$351, DW_AT_name("_GetChar")
	.dwattr $C$DW$351, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1753| 
        ; call occurs [#_GetChar] ; [] |1753| 
        CMPB      AL,#0                 ; [CPU_] |1753| 
        B         $C$L202,NEQ           ; [CPU_] |1753| 
        ; branchcc occurs ; [] |1753| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1753,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1755 | else                                                                   
; 1757 |         break;                                                         
; 1760 | //忽略空格                                                         
; 1761 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1753| 
        B         $C$L215,UNC           ; [CPU_] |1753| 
        ; branch occurs ; [] |1753| 
$C$L205:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1763,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1763 | if(!GetChar(&cCode))            break;          //读一个数据 ,未�
;     | ��成功则返回结束符                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1763| 
        SUBB      XAR4,#5               ; [CPU_U] |1763| 
        MOVZ      AR4,AR4               ; [CPU_] |1763| 
$C$DW$352	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$352, DW_AT_low_pc(0x00)
	.dwattr $C$DW$352, DW_AT_name("_GetChar")
	.dwattr $C$DW$352, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1763| 
        ; call occurs [#_GetChar] ; [] |1763| 
        CMPB      AL,#0                 ; [CPU_] |1763| 
        B         $C$L207,EQ            ; [CPU_] |1763| 
        ; branchcc occurs ; [] |1763| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1763,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1765 | //忽略小数                                                         
;----------------------------------------------------------------------
$C$L206:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1761,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1761| 
        CMPB      AL,#32                ; [CPU_] |1761| 
        B         $C$L205,EQ            ; [CPU_] |1761| 
        ; branchcc occurs ; [] |1761| 
        CMPB      AL,#13                ; [CPU_] |1761| 
        B         $C$L205,EQ            ; [CPU_] |1761| 
        ; branchcc occurs ; [] |1761| 
        CMPB      AL,#10                ; [CPU_] |1761| 
        B         $C$L205,EQ            ; [CPU_] |1761| 
        ; branchcc occurs ; [] |1761| 
$C$L207:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1766,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1766 | if(cCode=='.')                                                         
; 1768 |         do{                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1766| 
        CMPB      AL,#46                ; [CPU_] |1766| 
        B         $C$L210,NEQ           ; [CPU_] |1766| 
        ; branchcc occurs ; [] |1766| 
$C$L208:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1769,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1769 | if(!GetChar(&cCode))            break;          //读一个数         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1769| 
        SUBB      XAR4,#5               ; [CPU_U] |1769| 
        MOVZ      AR4,AR4               ; [CPU_] |1769| 
$C$DW$353	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$353, DW_AT_low_pc(0x00)
	.dwattr $C$DW$353, DW_AT_name("_GetChar")
	.dwattr $C$DW$353, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1769| 
        ; call occurs [#_GetChar] ; [] |1769| 
        CMPB      AL,#0                 ; [CPU_] |1769| 
        B         $C$L210,EQ            ; [CPU_] |1769| 
        ; branchcc occurs ; [] |1769| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1769,column 26,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1770,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1770 | }while((cCode<='9')&&(cCode>='0'));                                    
; 1772 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1770| 
        CMPB      AL,#57                ; [CPU_] |1770| 
        B         $C$L210,GT            ; [CPU_] |1770| 
        ; branchcc occurs ; [] |1770| 
        CMPB      AL,#48                ; [CPU_] |1770| 
        B         $C$L208,GEQ           ; [CPU_] |1770| 
        ; branchcc occurs ; [] |1770| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1773,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1773 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        B         $C$L210,UNC           ; [CPU_] |1773| 
        ; branch occurs ; [] |1773| 
$C$L209:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1775,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1775 | if(!GetChar(&cCode))            break;          //读一个数据 ,未�
;     | ��成功则返回结束符                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1775| 
        SUBB      XAR4,#5               ; [CPU_U] |1775| 
        MOVZ      AR4,AR4               ; [CPU_] |1775| 
$C$DW$354	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$354, DW_AT_low_pc(0x00)
	.dwattr $C$DW$354, DW_AT_name("_GetChar")
	.dwattr $C$DW$354, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1775| 
        ; call occurs [#_GetChar] ; [] |1775| 
        CMPB      AL,#0                 ; [CPU_] |1775| 
        B         $C$L211,EQ            ; [CPU_] |1775| 
        ; branchcc occurs ; [] |1775| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1775,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1778 | //读分隔符';'与逗号为下次准备(可以连读                 
; 1779 | //if((cCode!=';')&&(cCode!=0x0a)&&(cCode!=0x0d))                       
; 1780 | //{                                                                    
;----------------------------------------------------------------------
$C$L210:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1773,column 8,is_stmt,isa 0
        MOV       AL,*-SP[5]            ; [CPU_] |1773| 
        CMPB      AL,#32                ; [CPU_] |1773| 
        B         $C$L209,EQ            ; [CPU_] |1773| 
        ; branchcc occurs ; [] |1773| 
        CMPB      AL,#13                ; [CPU_] |1773| 
        B         $C$L209,EQ            ; [CPU_] |1773| 
        ; branchcc occurs ; [] |1773| 
        CMPB      AL,#10                ; [CPU_] |1773| 
        B         $C$L209,EQ            ; [CPU_] |1773| 
        ; branchcc occurs ; [] |1773| 
$C$L211:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1781,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1781 | if(cCode==',')    m_bComma=1;                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[5]            ; [CPU_] |1781| 
        CMPB      AL,#44                ; [CPU_] |1781| 
        B         $C$L212,NEQ           ; [CPU_] |1781| 
        ; branchcc occurs ; [] |1781| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1781,column 22,is_stmt,isa 0
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOVB      @_m_bComma,#1,UNC     ; [CPU_] |1781| 
        B         $C$L213,UNC           ; [CPU_] |1781| 
        ; branch occurs ; [] |1781| 
$C$L212:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1782,column 12,is_stmt,isa 0
;----------------------------------------------------------------------
; 1782 | else                          m_bComma=0;                              
; 1783 | //}                                                                    
; 1784 | //else                          m_bComma=0;                            
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1782| 
$C$L213:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1786,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1786 | if(!bPositive)          lY=-lY;                                        
;----------------------------------------------------------------------
        MOV       AL,*-SP[11]           ; [CPU_] |1786| 
        B         $C$L214,NEQ           ; [CPU_] |1786| 
        ; branchcc occurs ; [] |1786| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1786,column 18,is_stmt,isa 0
        MOVL      ACC,*-SP[10]          ; [CPU_] |1786| 
        NEG       ACC                   ; [CPU_] |1786| 
        MOVL      *-SP[10],ACC          ; [CPU_] |1786| 
$C$L214:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1788,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1788 | *plx = lX;                                                             
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1788| 
        MOVL      ACC,*-SP[8]           ; [CPU_] |1788| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |1788| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1789,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1789 | *ply = lY;                                                             
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[4]          ; [CPU_] |1789| 
        MOVL      ACC,*-SP[10]          ; [CPU_] |1789| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |1789| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1790,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1790 | return                  F_SUCCESS;                      // 返 回     
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1790| 
$C$L215:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1791,column 1,is_stmt,isa 0
        SUBB      SP,#12                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$355	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$355, DW_AT_low_pc(0x00)
	.dwattr $C$DW$355, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$328, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$328, DW_AT_TI_end_line(0x6ff)
	.dwattr $C$DW$328, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$328

	.sect	".text"
	.clink
	.global	_GetCoordinate_single

$C$DW$356	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$356, DW_AT_name("GetCoordinate_single")
	.dwattr $C$DW$356, DW_AT_low_pc(_GetCoordinate_single)
	.dwattr $C$DW$356, DW_AT_high_pc(0x00)
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_GetCoordinate_single")
	.dwattr $C$DW$356, DW_AT_external
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$356, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$356, DW_AT_TI_begin_line(0x702)
	.dwattr $C$DW$356, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$356, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1795,column 1,is_stmt,address _GetCoordinate_single,isa 0

	.dwfde $C$DW$CIE, _GetCoordinate_single
$C$DW$357	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$357, DW_AT_name("px")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$357, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1794 | BOOL GetCoordinate_single(long *px) // MC_HPGL_SingleData(long *px)    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCoordinate_single         FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  7 Auto,  0 SOE     *
;***************************************************************

_GetCoordinate_single:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$358	.dwtag  DW_TAG_variable
	.dwattr $C$DW$358, DW_AT_name("px")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$358, DW_AT_location[DW_OP_breg20 -2]

$C$DW$359	.dwtag  DW_TAG_variable
	.dwattr $C$DW$359, DW_AT_name("cCode")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_cCode")
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$359, DW_AT_location[DW_OP_breg20 -3]

$C$DW$360	.dwtag  DW_TAG_variable
	.dwattr $C$DW$360, DW_AT_name("lvalue")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_lvalue")
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$360, DW_AT_location[DW_OP_breg20 -6]

$C$DW$361	.dwtag  DW_TAG_variable
	.dwattr $C$DW$361, DW_AT_name("bPositive")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_bPositive")
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$361, DW_AT_location[DW_OP_breg20 -7]

;----------------------------------------------------------------------
; 1796 | char cCode;                                                            
; 1797 | I32 lvalue;                                                            
; 1798 | BOOL bPositive;                                                        
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |1795| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1800,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1800 | m_bComma=0;                                                            
; 1801 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1800| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1802,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1802 | if(!GetChar(&cCode))                            return F_FAILURE;
;     |          //读                                                         
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1802| 
        SUBB      XAR4,#3               ; [CPU_U] |1802| 
        MOVZ      AR4,AR4               ; [CPU_] |1802| 
$C$DW$362	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$362, DW_AT_low_pc(0x00)
	.dwattr $C$DW$362, DW_AT_name("_GetChar")
	.dwattr $C$DW$362, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1802| 
        ; call occurs [#_GetChar] ; [] |1802| 
        CMPB      AL,#0                 ; [CPU_] |1802| 
        B         $C$L217,NEQ           ; [CPU_] |1802| 
        ; branchcc occurs ; [] |1802| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1802,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1803 | //忽略崭�                                                         
; 1804 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1802| 
        B         $C$L232,UNC           ; [CPU_] |1802| 
        ; branch occurs ; [] |1802| 
$C$L216:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1806,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1806 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据 ,未取成功则返回结束符                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1806| 
        SUBB      XAR4,#3               ; [CPU_U] |1806| 
        MOVZ      AR4,AR4               ; [CPU_] |1806| 
$C$DW$363	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$363, DW_AT_low_pc(0x00)
	.dwattr $C$DW$363, DW_AT_name("_GetChar")
	.dwattr $C$DW$363, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1806| 
        ; call occurs [#_GetChar] ; [] |1806| 
        CMPB      AL,#0                 ; [CPU_] |1806| 
        B         $C$L217,NEQ           ; [CPU_] |1806| 
        ; branchcc occurs ; [] |1806| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1806,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1808 | //读符号                                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1806| 
        B         $C$L232,UNC           ; [CPU_] |1806| 
        ; branch occurs ; [] |1806| 
$C$L217:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1804,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1804| 
        CMPB      AL,#32                ; [CPU_] |1804| 
        B         $C$L216,EQ            ; [CPU_] |1804| 
        ; branchcc occurs ; [] |1804| 
        CMPB      AL,#13                ; [CPU_] |1804| 
        B         $C$L216,EQ            ; [CPU_] |1804| 
        ; branchcc occurs ; [] |1804| 
        CMPB      AL,#10                ; [CPU_] |1804| 
        B         $C$L216,EQ            ; [CPU_] |1804| 
        ; branchcc occurs ; [] |1804| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1809,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1809 | if((cCode==';') )  //分号 则祷匚拮�                         
;----------------------------------------------------------------------
        CMPB      AL,#59                ; [CPU_] |1809| 
        B         $C$L218,NEQ           ; [CPU_] |1809| 
        ; branchcc occurs ; [] |1809| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1811,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1811 | return F_NOCOOR;        //return no coordinate //F_FORMATERR;          
;----------------------------------------------------------------------
        MOVB      AL,#33                ; [CPU_] |1811| 
        B         $C$L232,UNC           ; [CPU_] |1811| 
        ; branch occurs ; [] |1811| 
$C$L218:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1813,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1813 | bPositive=TRUE;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[7],#1,UNC        ; [CPU_] |1813| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1814,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1814 | if(cCode=='-')                                                         
;----------------------------------------------------------------------
        CMPB      AL,#45                ; [CPU_] |1814| 
        B         $C$L219,NEQ           ; [CPU_] |1814| 
        ; branchcc occurs ; [] |1814| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1816,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1816 | bPositive=FALSE;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1816| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1817,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1817 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数                                                        
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1817| 
        SUBB      XAR4,#3               ; [CPU_U] |1817| 
        MOVZ      AR4,AR4               ; [CPU_] |1817| 
$C$DW$364	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$364, DW_AT_low_pc(0x00)
	.dwattr $C$DW$364, DW_AT_name("_GetChar")
	.dwattr $C$DW$364, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1817| 
        ; call occurs [#_GetChar] ; [] |1817| 
        CMPB      AL,#0                 ; [CPU_] |1817| 
        B         $C$L220,NEQ           ; [CPU_] |1817| 
        ; branchcc occurs ; [] |1817| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1817,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1817| 
        B         $C$L232,UNC           ; [CPU_] |1817| 
        ; branch occurs ; [] |1817| 
$C$L219:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1819,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1819 | else if(cCode=='+')                                                    
;----------------------------------------------------------------------
        CMPB      AL,#43                ; [CPU_] |1819| 
        B         $C$L220,NEQ           ; [CPU_] |1819| 
        ; branchcc occurs ; [] |1819| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1821,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1821 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个�                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1821| 
        SUBB      XAR4,#3               ; [CPU_U] |1821| 
        MOVZ      AR4,AR4               ; [CPU_] |1821| 
$C$DW$365	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$365, DW_AT_low_pc(0x00)
	.dwattr $C$DW$365, DW_AT_name("_GetChar")
	.dwattr $C$DW$365, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1821| 
        ; call occurs [#_GetChar] ; [] |1821| 
        CMPB      AL,#0                 ; [CPU_] |1821| 
        B         $C$L220,NEQ           ; [CPU_] |1821| 
        ; branchcc occurs ; [] |1821| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1821,column 26,is_stmt,isa 0
;----------------------------------------------------------------------
; 1823 | //取数                                                               
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1821| 
        B         $C$L232,UNC           ; [CPU_] |1821| 
        ; branch occurs ; [] |1821| 
$C$L220:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1824,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1824 | lvalue=0;                                                              
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1824| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1824| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1825,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1825 | while(1)                                                               
;----------------------------------------------------------------------
$C$L221:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1827,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1827 | if((cCode<='9')&&(cCode>='0'))                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1827| 
        CMPB      AL,#57                ; [CPU_] |1827| 
        B         $C$L222,GT            ; [CPU_] |1827| 
        ; branchcc occurs ; [] |1827| 
        CMPB      AL,#48                ; [CPU_] |1827| 
        B         $C$L222,LT            ; [CPU_] |1827| 
        ; branchcc occurs ; [] |1827| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1829,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1829 | lvalue=lvalue*10+cCode-'0';                                            
;----------------------------------------------------------------------
        MOVL      P,*-SP[6]             ; [CPU_] |1829| 
        SPM       #1                    ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] |1829| 
        LSL       ACC,3                 ; [CPU_] |1829| 
        ADDL      ACC,P << PM           ; [CPU_] |1829| 
        ADD       ACC,*-SP[3]           ; [CPU_] |1829| 
        SUBB      ACC,#48               ; [CPU_] |1829| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1829| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1830,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1830 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1830| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#3               ; [CPU_U] |1830| 
        MOVZ      AR4,AR4               ; [CPU_] |1830| 
$C$DW$366	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$366, DW_AT_low_pc(0x00)
	.dwattr $C$DW$366, DW_AT_name("_GetChar")
	.dwattr $C$DW$366, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1830| 
        ; call occurs [#_GetChar] ; [] |1830| 
        CMPB      AL,#0                 ; [CPU_] |1830| 
        B         $C$L221,NEQ           ; [CPU_] |1830| 
        ; branchcc occurs ; [] |1830| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1830,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1830| 
        B         $C$L232,UNC           ; [CPU_] |1830| 
        ; branch occurs ; [] |1830| 
$C$L222:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1832,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1832 | else if((cCode==0x0a)||(cCode==0x0d))   // 忽略回车,换行         
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |1832| 
        B         $C$L223,EQ            ; [CPU_] |1832| 
        ; branchcc occurs ; [] |1832| 
        CMPB      AL,#13                ; [CPU_] |1832| 
        B         $C$L225,NEQ           ; [CPU_] |1832| 
        ; branchcc occurs ; [] |1832| 
$C$L223:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1834,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1834 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1834| 
        SUBB      XAR4,#3               ; [CPU_U] |1834| 
        MOVZ      AR4,AR4               ; [CPU_] |1834| 
$C$DW$367	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$367, DW_AT_low_pc(0x00)
	.dwattr $C$DW$367, DW_AT_name("_GetChar")
	.dwattr $C$DW$367, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1834| 
        ; call occurs [#_GetChar] ; [] |1834| 
        CMPB      AL,#0                 ; [CPU_] |1834| 
        B         $C$L221,NEQ           ; [CPU_] |1834| 
        ; branchcc occurs ; [] |1834| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1834,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1836 | else    // 其它 值 则直接 退出 循环                          
; 1838 |         break;                                                         
; 1841 | //忽略空格                                                         
; 1842 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略 空�
;     | � 回车,换行                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1834| 
        B         $C$L232,UNC           ; [CPU_] |1834| 
        ; branch occurs ; [] |1834| 
$C$L224:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1844,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1844 | if(!GetChar(&cCode))            break;          //读一个数据 ,未�
;     | ��成功则返回结束符                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1844| 
        SUBB      XAR4,#3               ; [CPU_U] |1844| 
        MOVZ      AR4,AR4               ; [CPU_] |1844| 
$C$DW$368	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$368, DW_AT_low_pc(0x00)
	.dwattr $C$DW$368, DW_AT_name("_GetChar")
	.dwattr $C$DW$368, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1844| 
        ; call occurs [#_GetChar] ; [] |1844| 
        CMPB      AL,#0                 ; [CPU_] |1844| 
        B         $C$L226,EQ            ; [CPU_] |1844| 
        ; branchcc occurs ; [] |1844| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1844,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1846 | //忽略小数                                                         
;----------------------------------------------------------------------
$C$L225:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1842,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1842| 
        CMPB      AL,#32                ; [CPU_] |1842| 
        B         $C$L224,EQ            ; [CPU_] |1842| 
        ; branchcc occurs ; [] |1842| 
        CMPB      AL,#13                ; [CPU_] |1842| 
        B         $C$L224,EQ            ; [CPU_] |1842| 
        ; branchcc occurs ; [] |1842| 
        CMPB      AL,#10                ; [CPU_] |1842| 
        B         $C$L224,EQ            ; [CPU_] |1842| 
        ; branchcc occurs ; [] |1842| 
$C$L226:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1847,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1847 | if(cCode=='.')                                                         
; 1849 |         do{                                                            
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1847| 
        CMPB      AL,#46                ; [CPU_] |1847| 
        B         $C$L229,NEQ           ; [CPU_] |1847| 
        ; branchcc occurs ; [] |1847| 
$C$L227:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1850,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1850 | if(!GetChar(&cCode))            break;          //读一个数据      
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1850| 
        SUBB      XAR4,#3               ; [CPU_U] |1850| 
        MOVZ      AR4,AR4               ; [CPU_] |1850| 
$C$DW$369	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$369, DW_AT_low_pc(0x00)
	.dwattr $C$DW$369, DW_AT_name("_GetChar")
	.dwattr $C$DW$369, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1850| 
        ; call occurs [#_GetChar] ; [] |1850| 
        CMPB      AL,#0                 ; [CPU_] |1850| 
        B         $C$L229,EQ            ; [CPU_] |1850| 
        ; branchcc occurs ; [] |1850| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1850,column 26,is_stmt,isa 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1851,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1851 | }while((cCode<='9')&&(cCode>='0'));                                    
; 1854 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1851| 
        CMPB      AL,#57                ; [CPU_] |1851| 
        B         $C$L229,GT            ; [CPU_] |1851| 
        ; branchcc occurs ; [] |1851| 
        CMPB      AL,#48                ; [CPU_] |1851| 
        B         $C$L227,GEQ           ; [CPU_] |1851| 
        ; branchcc occurs ; [] |1851| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1855,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1855 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        B         $C$L229,UNC           ; [CPU_] |1855| 
        ; branch occurs ; [] |1855| 
$C$L228:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1857,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1857 | if(!GetChar(&cCode))            break;          //读一个数据 ,未�
;     | ��成功则返回结束符                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1857| 
        SUBB      XAR4,#3               ; [CPU_U] |1857| 
        MOVZ      AR4,AR4               ; [CPU_] |1857| 
$C$DW$370	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$370, DW_AT_low_pc(0x00)
	.dwattr $C$DW$370, DW_AT_name("_GetChar")
	.dwattr $C$DW$370, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1857| 
        ; call occurs [#_GetChar] ; [] |1857| 
        CMPB      AL,#0                 ; [CPU_] |1857| 
        B         $C$L230,EQ            ; [CPU_] |1857| 
        ; branchcc occurs ; [] |1857| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1857,column 25,is_stmt,isa 0
$C$L229:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1855,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1855| 
        CMPB      AL,#32                ; [CPU_] |1855| 
        B         $C$L228,EQ            ; [CPU_] |1855| 
        ; branchcc occurs ; [] |1855| 
        CMPB      AL,#13                ; [CPU_] |1855| 
        B         $C$L228,EQ            ; [CPU_] |1855| 
        ; branchcc occurs ; [] |1855| 
        CMPB      AL,#10                ; [CPU_] |1855| 
        B         $C$L228,EQ            ; [CPU_] |1855| 
        ; branchcc occurs ; [] |1855| 
$C$L230:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1860,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1860 | if(!bPositive)          lvalue=-lvalue;                                
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1860| 
        B         $C$L231,NEQ           ; [CPU_] |1860| 
        ; branchcc occurs ; [] |1860| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1860,column 18,is_stmt,isa 0
        MOVL      ACC,*-SP[6]           ; [CPU_] |1860| 
        NEG       ACC                   ; [CPU_] |1860| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1860| 
$C$L231:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1862,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1862 | m_bComma=0;                                                            
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1862| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1863,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1863 | *px = lvalue;                                                          
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1863| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |1863| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |1863| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1865,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1865 | return F_SUCCESS;                                                      
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1865| 
$C$L232:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1866,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$371	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$371, DW_AT_low_pc(0x00)
	.dwattr $C$DW$371, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$356, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$356, DW_AT_TI_end_line(0x74a)
	.dwattr $C$DW$356, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$356

	.sect	".text"
	.clink
	.global	_GetCoordinate

$C$DW$372	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$372, DW_AT_name("GetCoordinate")
	.dwattr $C$DW$372, DW_AT_low_pc(_GetCoordinate)
	.dwattr $C$DW$372, DW_AT_high_pc(0x00)
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_GetCoordinate")
	.dwattr $C$DW$372, DW_AT_external
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$372, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$372, DW_AT_TI_begin_line(0x74c)
	.dwattr $C$DW$372, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$372, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1869,column 1,is_stmt,address _GetCoordinate,isa 0

	.dwfde $C$DW$CIE, _GetCoordinate
$C$DW$373	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$373, DW_AT_name("cnt")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$373, DW_AT_location[DW_OP_reg0]

$C$DW$374	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$374, DW_AT_name("pos")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_pos")
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$374, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1868 | int GetCoordinate(int cnt,Cutter4DPos *pos )                           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetCoordinate                FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  5 Auto,  0 SOE     *
;***************************************************************

_GetCoordinate:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
$C$DW$375	.dwtag  DW_TAG_variable
	.dwattr $C$DW$375, DW_AT_name("cnt")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$375, DW_AT_location[DW_OP_breg20 -1]

$C$DW$376	.dwtag  DW_TAG_variable
	.dwattr $C$DW$376, DW_AT_name("pos")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_pos")
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$47)
	.dwattr $C$DW$376, DW_AT_location[DW_OP_breg20 -4]

$C$DW$377	.dwtag  DW_TAG_variable
	.dwattr $C$DW$377, DW_AT_name("nRet")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$377, DW_AT_location[DW_OP_breg20 -5]

        MOV       *-SP[1],AL            ; [CPU_] |1869| 
        MOVL      *-SP[4],XAR4          ; [CPU_] |1869| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1870,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1870 | int nRet = F_SUCCESS;                                                  
; 1871 | //I32 *px = (I32 *)pos;                                                
;----------------------------------------------------------------------
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |1870| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1873,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1873 | switch(cnt)                                                            
;----------------------------------------------------------------------
        B         $C$L238,UNC           ; [CPU_] |1873| 
        ; branch occurs ; [] |1873| 
$C$L233:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1875,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1875 | case 0: return F_SUCCESS;                                              
; 1876 | case 1:                                                                
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1875| 
        B         $C$L241,UNC           ; [CPU_] |1875| 
        ; branch occurs ; [] |1875| 
$C$L234:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1877,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1877 | nRet = GetCoordinate_single(&pos->X);                                  
;----------------------------------------------------------------------
$C$DW$378	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$378, DW_AT_low_pc(0x00)
	.dwattr $C$DW$378, DW_AT_name("_GetCoordinate_single")
	.dwattr $C$DW$378, DW_AT_TI_call

        LCR       #_GetCoordinate_single ; [CPU_] |1877| 
        ; call occurs [#_GetCoordinate_single] ; [] |1877| 
        MOV       *-SP[5],AL            ; [CPU_] |1877| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1878,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1878 | break;                                                                 
; 1879 | case 2:                                                                
;----------------------------------------------------------------------
        B         $C$L240,UNC           ; [CPU_] |1878| 
        ; branch occurs ; [] |1878| 
$C$L235:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1880,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1880 | nRet = GetCoordinate_Double(&pos->X,&pos->Y);                          
;----------------------------------------------------------------------
        MOVB      ACC,#2                ; [CPU_] |1880| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1880| 
        MOVL      XAR5,ACC              ; [CPU_] |1880| 
$C$DW$379	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$379, DW_AT_low_pc(0x00)
	.dwattr $C$DW$379, DW_AT_name("_GetCoordinate_Double")
	.dwattr $C$DW$379, DW_AT_TI_call

        LCR       #_GetCoordinate_Double ; [CPU_] |1880| 
        ; call occurs [#_GetCoordinate_Double] ; [] |1880| 
        MOV       *-SP[5],AL            ; [CPU_] |1880| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1881,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1881 | break;                                                                 
; 1882 | case 3:                                                                
;----------------------------------------------------------------------
        B         $C$L240,UNC           ; [CPU_] |1881| 
        ; branch occurs ; [] |1881| 
$C$L236:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1883,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1883 | nRet = GetCoordinate_Double(&pos->X,&pos->Y);                          
;----------------------------------------------------------------------
        MOVB      ACC,#2                ; [CPU_] |1883| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1883| 
        MOVL      XAR5,ACC              ; [CPU_] |1883| 
$C$DW$380	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$380, DW_AT_low_pc(0x00)
	.dwattr $C$DW$380, DW_AT_name("_GetCoordinate_Double")
	.dwattr $C$DW$380, DW_AT_TI_call

        LCR       #_GetCoordinate_Double ; [CPU_] |1883| 
        ; call occurs [#_GetCoordinate_Double] ; [] |1883| 
        MOV       *-SP[5],AL            ; [CPU_] |1883| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1884,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1884 | if(nRet == F_SUCCESS)   nRet = GetCoordinate_single(&pos->Z);          
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |1884| 
        B         $C$L240,NEQ           ; [CPU_] |1884| 
        ; branchcc occurs ; [] |1884| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1884,column 26,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |1884| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1884| 
        MOVL      XAR4,ACC              ; [CPU_] |1884| 
$C$DW$381	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$381, DW_AT_low_pc(0x00)
	.dwattr $C$DW$381, DW_AT_name("_GetCoordinate_single")
	.dwattr $C$DW$381, DW_AT_TI_call

        LCR       #_GetCoordinate_single ; [CPU_] |1884| 
        ; call occurs [#_GetCoordinate_single] ; [] |1884| 
        MOV       *-SP[5],AL            ; [CPU_] |1884| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1885,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1885 | break;                                                                 
; 1886 | case 4:                                                                
; 1887 | default:                                                               
;----------------------------------------------------------------------
        B         $C$L240,UNC           ; [CPU_] |1885| 
        ; branch occurs ; [] |1885| 
$C$L237:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1888,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1888 | nRet = GetCoordinate_Double(&pos->X,&pos->Y);                          
;----------------------------------------------------------------------
        MOVB      ACC,#2                ; [CPU_] |1888| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1888| 
        MOVL      XAR5,ACC              ; [CPU_] |1888| 
$C$DW$382	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$382, DW_AT_low_pc(0x00)
	.dwattr $C$DW$382, DW_AT_name("_GetCoordinate_Double")
	.dwattr $C$DW$382, DW_AT_TI_call

        LCR       #_GetCoordinate_Double ; [CPU_] |1888| 
        ; call occurs [#_GetCoordinate_Double] ; [] |1888| 
        MOV       *-SP[5],AL            ; [CPU_] |1888| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1889,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1889 | if(nRet == F_SUCCESS)   nRet = GetCoordinate_Double(&pos->Z,&pos->U);  
;----------------------------------------------------------------------
        CMPB      AL,#1                 ; [CPU_] |1889| 
        B         $C$L240,NEQ           ; [CPU_] |1889| 
        ; branchcc occurs ; [] |1889| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1889,column 26,is_stmt,isa 0
        MOVB      ACC,#4                ; [CPU_] |1889| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1889| 
        MOVL      XAR4,ACC              ; [CPU_] |1889| 
        MOVB      ACC,#6                ; [CPU_] |1889| 
        ADDL      ACC,*-SP[4]           ; [CPU_] |1889| 
        MOVL      XAR5,ACC              ; [CPU_] |1889| 
$C$DW$383	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$383, DW_AT_low_pc(0x00)
	.dwattr $C$DW$383, DW_AT_name("_GetCoordinate_Double")
	.dwattr $C$DW$383, DW_AT_TI_call

        LCR       #_GetCoordinate_Double ; [CPU_] |1889| 
        ; call occurs [#_GetCoordinate_Double] ; [] |1889| 
        MOV       *-SP[5],AL            ; [CPU_] |1889| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1890,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1890 | break;                                                                 
;----------------------------------------------------------------------
        B         $C$L240,UNC           ; [CPU_] |1890| 
        ; branch occurs ; [] |1890| 
$C$L238:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1873,column 2,is_stmt,isa 0
        CMPB      AL,#2                 ; [CPU_] |1873| 
        B         $C$L239,GT            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        CMPB      AL,#2                 ; [CPU_] |1873| 
        B         $C$L235,EQ            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        CMPB      AL,#0                 ; [CPU_] |1873| 
        B         $C$L233,EQ            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        CMPB      AL,#1                 ; [CPU_] |1873| 
        B         $C$L234,EQ            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        B         $C$L237,UNC           ; [CPU_] |1873| 
        ; branch occurs ; [] |1873| 
$C$L239:    
        CMPB      AL,#3                 ; [CPU_] |1873| 
        B         $C$L236,EQ            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        CMPB      AL,#4                 ; [CPU_] |1873| 
        B         $C$L237,EQ            ; [CPU_] |1873| 
        ; branchcc occurs ; [] |1873| 
        B         $C$L237,UNC           ; [CPU_] |1873| 
        ; branch occurs ; [] |1873| 
$C$L240:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1892,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1892 | return nRet;                                                           
;----------------------------------------------------------------------
$C$L241:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1893,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$384	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$384, DW_AT_low_pc(0x00)
	.dwattr $C$DW$384, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$372, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$372, DW_AT_TI_end_line(0x765)
	.dwattr $C$DW$372, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$372

	.sect	".text"
	.clink
	.global	_MC_HPGL_Arc_TuDu

$C$DW$385	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$385, DW_AT_name("MC_HPGL_Arc_TuDu")
	.dwattr $C$DW$385, DW_AT_low_pc(_MC_HPGL_Arc_TuDu)
	.dwattr $C$DW$385, DW_AT_high_pc(0x00)
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_MC_HPGL_Arc_TuDu")
	.dwattr $C$DW$385, DW_AT_external
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$385, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$385, DW_AT_TI_begin_line(0x76b)
	.dwattr $C$DW$385, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$385, DW_AT_TI_max_frame_size(-10)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1900,column 1,is_stmt,address _MC_HPGL_Arc_TuDu,isa 0

	.dwfde $C$DW$CIE, _MC_HPGL_Arc_TuDu
$C$DW$386	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$386, DW_AT_name("TuDu")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_TuDu")
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$386, DW_AT_location[DW_OP_reg12]

;----------------------------------------------------------------------
; 1899 | int MC_HPGL_Arc_TuDu(I32 *TuDu)                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _MC_HPGL_Arc_TuDu             FR SIZE:   8           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  7 Auto,  0 SOE     *
;***************************************************************

_MC_HPGL_Arc_TuDu:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -10
$C$DW$387	.dwtag  DW_TAG_variable
	.dwattr $C$DW$387, DW_AT_name("TuDu")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_TuDu")
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$387, DW_AT_location[DW_OP_breg20 -2]

$C$DW$388	.dwtag  DW_TAG_variable
	.dwattr $C$DW$388, DW_AT_name("cCode")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_cCode")
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$388, DW_AT_location[DW_OP_breg20 -3]

$C$DW$389	.dwtag  DW_TAG_variable
	.dwattr $C$DW$389, DW_AT_name("lX")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_lX")
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$389, DW_AT_location[DW_OP_breg20 -6]

$C$DW$390	.dwtag  DW_TAG_variable
	.dwattr $C$DW$390, DW_AT_name("bPositive")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_bPositive")
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$390, DW_AT_location[DW_OP_breg20 -7]

;----------------------------------------------------------------------
; 1901 | char cCode;                                                            
; 1902 | I32 lX;                                                                
; 1903 | BOOL bPositive;                                                        
;----------------------------------------------------------------------
        MOVL      *-SP[2],XAR4          ; [CPU_] |1900| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1905,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1905 | *TuDu = 0;                                                             
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1905| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |1905| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1906,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1906 | m_bComma=0;                             //清逗号结尾标志        
; 1907 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1906| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1908,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1908 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1908| 
        SUBB      XAR4,#3               ; [CPU_U] |1908| 
        MOVZ      AR4,AR4               ; [CPU_] |1908| 
$C$DW$391	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$391, DW_AT_low_pc(0x00)
	.dwattr $C$DW$391, DW_AT_name("_GetChar")
	.dwattr $C$DW$391, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1908| 
        ; call occurs [#_GetChar] ; [] |1908| 
        CMPB      AL,#0                 ; [CPU_] |1908| 
        B         $C$L243,NEQ           ; [CPU_] |1908| 
        ; branchcc occurs ; [] |1908| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1908,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1909 | //忽略空格                                                         
; 1910 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1908| 
        B         $C$L259,UNC           ; [CPU_] |1908| 
        ; branch occurs ; [] |1908| 
$C$L242:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1912,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1912 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据 ,未取成功则返回结束符                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1912| 
        SUBB      XAR4,#3               ; [CPU_U] |1912| 
        MOVZ      AR4,AR4               ; [CPU_] |1912| 
$C$DW$392	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$392, DW_AT_low_pc(0x00)
	.dwattr $C$DW$392, DW_AT_name("_GetChar")
	.dwattr $C$DW$392, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1912| 
        ; call occurs [#_GetChar] ; [] |1912| 
        CMPB      AL,#0                 ; [CPU_] |1912| 
        B         $C$L243,NEQ           ; [CPU_] |1912| 
        ; branchcc occurs ; [] |1912| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1912,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1914 | //读符号                                                            
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1912| 
        B         $C$L259,UNC           ; [CPU_] |1912| 
        ; branch occurs ; [] |1912| 
$C$L243:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1910,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1910| 
        CMPB      AL,#32                ; [CPU_] |1910| 
        B         $C$L242,EQ            ; [CPU_] |1910| 
        ; branchcc occurs ; [] |1910| 
        CMPB      AL,#13                ; [CPU_] |1910| 
        B         $C$L242,EQ            ; [CPU_] |1910| 
        ; branchcc occurs ; [] |1910| 
        CMPB      AL,#10                ; [CPU_] |1910| 
        B         $C$L242,EQ            ; [CPU_] |1910| 
        ; branchcc occurs ; [] |1910| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1915,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1915 | if((cCode==';'))                                                       
;----------------------------------------------------------------------
        CMPB      AL,#59                ; [CPU_] |1915| 
        B         $C$L244,NEQ           ; [CPU_] |1915| 
        ; branchcc occurs ; [] |1915| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1917,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1917 | return TRUE;            //遇到PU；则修改上次值并返回       
; 1919 | //读符号值                                                         
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1917| 
        B         $C$L259,UNC           ; [CPU_] |1917| 
        ; branch occurs ; [] |1917| 
$C$L244:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1920,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1920 | bPositive=TRUE;                                                        
;----------------------------------------------------------------------
        MOVB      *-SP[7],#1,UNC        ; [CPU_] |1920| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1921,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1921 | if(cCode=='-')                                                         
;----------------------------------------------------------------------
        CMPB      AL,#45                ; [CPU_] |1921| 
        B         $C$L245,NEQ           ; [CPU_] |1921| 
        ; branchcc occurs ; [] |1921| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1923,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1923 | bPositive=false;                                                       
;----------------------------------------------------------------------
        MOV       *-SP[7],#0            ; [CPU_] |1923| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1924,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1924 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //烈桓鍪�                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1924| 
        SUBB      XAR4,#3               ; [CPU_U] |1924| 
        MOVZ      AR4,AR4               ; [CPU_] |1924| 
$C$DW$393	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$393, DW_AT_low_pc(0x00)
	.dwattr $C$DW$393, DW_AT_name("_GetChar")
	.dwattr $C$DW$393, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1924| 
        ; call occurs [#_GetChar] ; [] |1924| 
        CMPB      AL,#0                 ; [CPU_] |1924| 
        B         $C$L246,NEQ           ; [CPU_] |1924| 
        ; branchcc occurs ; [] |1924| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1924,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1924| 
        B         $C$L259,UNC           ; [CPU_] |1924| 
        ; branch occurs ; [] |1924| 
$C$L245:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1926,column 7,is_stmt,isa 0
;----------------------------------------------------------------------
; 1926 | else if(cCode=='+')                                                    
;----------------------------------------------------------------------
        CMPB      AL,#43                ; [CPU_] |1926| 
        B         $C$L246,NEQ           ; [CPU_] |1926| 
        ; branchcc occurs ; [] |1926| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1928,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1928 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读                                                                 
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1928| 
        SUBB      XAR4,#3               ; [CPU_U] |1928| 
        MOVZ      AR4,AR4               ; [CPU_] |1928| 
$C$DW$394	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$394, DW_AT_low_pc(0x00)
	.dwattr $C$DW$394, DW_AT_name("_GetChar")
	.dwattr $C$DW$394, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1928| 
        ; call occurs [#_GetChar] ; [] |1928| 
        CMPB      AL,#0                 ; [CPU_] |1928| 
        B         $C$L246,NEQ           ; [CPU_] |1928| 
        ; branchcc occurs ; [] |1928| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1928,column 26,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1928| 
        B         $C$L259,UNC           ; [CPU_] |1928| 
        ; branch occurs ; [] |1928| 
$C$L246:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1931,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1931 | lX=0;                                                                  
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |1931| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1931| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1932,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1932 | while(1)                                                               
;----------------------------------------------------------------------
$C$L247:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1934,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1934 | if((cCode<='9')&&(cCode>='0'))                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1934| 
        CMPB      AL,#57                ; [CPU_] |1934| 
        B         $C$L248,GT            ; [CPU_] |1934| 
        ; branchcc occurs ; [] |1934| 
        CMPB      AL,#48                ; [CPU_] |1934| 
        B         $C$L248,LT            ; [CPU_] |1934| 
        ; branchcc occurs ; [] |1934| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1936,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1936 | lX=lX*10+cCode-'0';                                                    
;----------------------------------------------------------------------
        MOVL      P,*-SP[6]             ; [CPU_] |1936| 
        SPM       #1                    ; [CPU_] 
        SETC      SXM                   ; [CPU_] 
        MOVL      ACC,P                 ; [CPU_] |1936| 
        LSL       ACC,3                 ; [CPU_] |1936| 
        ADDL      ACC,P << PM           ; [CPU_] |1936| 
        ADD       ACC,*-SP[3]           ; [CPU_] |1936| 
        SUBB      ACC,#48               ; [CPU_] |1936| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1936| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1937,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1937 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1937| 
        SPM       #0                    ; [CPU_] 
        SUBB      XAR4,#3               ; [CPU_U] |1937| 
        MOVZ      AR4,AR4               ; [CPU_] |1937| 
$C$DW$395	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$395, DW_AT_low_pc(0x00)
	.dwattr $C$DW$395, DW_AT_name("_GetChar")
	.dwattr $C$DW$395, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1937| 
        ; call occurs [#_GetChar] ; [] |1937| 
        CMPB      AL,#0                 ; [CPU_] |1937| 
        B         $C$L247,NEQ           ; [CPU_] |1937| 
        ; branchcc occurs ; [] |1937| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1937,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1937| 
        B         $C$L259,UNC           ; [CPU_] |1937| 
        ; branch occurs ; [] |1937| 
$C$L248:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1939,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 1939 | else if((cCode==0x0a)||(cCode==0x0d))                                  
;----------------------------------------------------------------------
        CMPB      AL,#10                ; [CPU_] |1939| 
        B         $C$L249,EQ            ; [CPU_] |1939| 
        ; branchcc occurs ; [] |1939| 
        CMPB      AL,#13                ; [CPU_] |1939| 
        B         $C$L251,NEQ           ; [CPU_] |1939| 
        ; branchcc occurs ; [] |1939| 
$C$L249:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1941,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1941 | if(!GetChar(&cCode))                    return F_FAILURE;
;     |  //读一个数据                                                     
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1941| 
        SUBB      XAR4,#3               ; [CPU_U] |1941| 
        MOVZ      AR4,AR4               ; [CPU_] |1941| 
$C$DW$396	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$396, DW_AT_low_pc(0x00)
	.dwattr $C$DW$396, DW_AT_name("_GetChar")
	.dwattr $C$DW$396, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1941| 
        ; call occurs [#_GetChar] ; [] |1941| 
        CMPB      AL,#0                 ; [CPU_] |1941| 
        B         $C$L247,NEQ           ; [CPU_] |1941| 
        ; branchcc occurs ; [] |1941| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1941,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 1943 | else                                                                   
; 1945 |         break;                                                         
; 1948 | //忽略空格                                                         
; 1949 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //忽略回车
;     | ,换行                                                                
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1941| 
        B         $C$L259,UNC           ; [CPU_] |1941| 
        ; branch occurs ; [] |1941| 
$C$L250:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1951,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1951 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据 ,未取成功则返回结束符                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1951| 
        SUBB      XAR4,#3               ; [CPU_U] |1951| 
        MOVZ      AR4,AR4               ; [CPU_] |1951| 
$C$DW$397	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$397, DW_AT_low_pc(0x00)
	.dwattr $C$DW$397, DW_AT_name("_GetChar")
	.dwattr $C$DW$397, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1951| 
        ; call occurs [#_GetChar] ; [] |1951| 
        CMPB      AL,#0                 ; [CPU_] |1951| 
        B         $C$L251,NEQ           ; [CPU_] |1951| 
        ; branchcc occurs ; [] |1951| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1951,column 25,is_stmt,isa 0
;----------------------------------------------------------------------
; 1953 | //忽略小 数点                                                     
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |1951| 
        B         $C$L259,UNC           ; [CPU_] |1951| 
        ; branch occurs ; [] |1951| 
$C$L251:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1949,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1949| 
        CMPB      AL,#32                ; [CPU_] |1949| 
        B         $C$L250,EQ            ; [CPU_] |1949| 
        ; branchcc occurs ; [] |1949| 
        CMPB      AL,#13                ; [CPU_] |1949| 
        B         $C$L250,EQ            ; [CPU_] |1949| 
        ; branchcc occurs ; [] |1949| 
        CMPB      AL,#10                ; [CPU_] |1949| 
        B         $C$L250,EQ            ; [CPU_] |1949| 
        ; branchcc occurs ; [] |1949| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1954,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1954 | if(cCode=='.')                                                         
; 1956 |         do{                                                            
;----------------------------------------------------------------------
        CMPB      AL,#46                ; [CPU_] |1954| 
        B         $C$L255,NEQ           ; [CPU_] |1954| 
        ; branchcc occurs ; [] |1954| 
$C$L252:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1957,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 1957 | if(!GetChar(&cCode))                    return F_FAILURE;       //读�
;     | �个数据                                                             
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1957| 
        SUBB      XAR4,#3               ; [CPU_U] |1957| 
        MOVZ      AR4,AR4               ; [CPU_] |1957| 
$C$DW$398	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$398, DW_AT_low_pc(0x00)
	.dwattr $C$DW$398, DW_AT_name("_GetChar")
	.dwattr $C$DW$398, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1957| 
        ; call occurs [#_GetChar] ; [] |1957| 
        CMPB      AL,#0                 ; [CPU_] |1957| 
        B         $C$L253,NEQ           ; [CPU_] |1957| 
        ; branchcc occurs ; [] |1957| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1957,column 27,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1957| 
        B         $C$L259,UNC           ; [CPU_] |1957| 
        ; branch occurs ; [] |1957| 
$C$L253:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1958,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 1958 | }while((cCode<='9')&&(cCode>='0'));                                    
; 1960 | //忽略空格                                                         
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1958| 
        CMPB      AL,#57                ; [CPU_] |1958| 
        B         $C$L255,GT            ; [CPU_] |1958| 
        ; branchcc occurs ; [] |1958| 
        CMPB      AL,#48                ; [CPU_] |1958| 
        B         $C$L252,GEQ           ; [CPU_] |1958| 
        ; branchcc occurs ; [] |1958| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1961,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1961 | while(cCode==' ' || cCode ==0x0d || cCode == 0x0a)       //雎曰爻�
;     | ,换行                                                                
;----------------------------------------------------------------------
        B         $C$L255,UNC           ; [CPU_] |1961| 
        ; branch occurs ; [] |1961| 
$C$L254:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1963,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 1963 | if(!GetChar(&cCode))            return F_FAILURE;               //读�
;     | �个数据 ,未取成功祷亟崾�                                
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |1963| 
        SUBB      XAR4,#3               ; [CPU_U] |1963| 
        MOVZ      AR4,AR4               ; [CPU_] |1963| 
$C$DW$399	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$399, DW_AT_low_pc(0x00)
	.dwattr $C$DW$399, DW_AT_name("_GetChar")
	.dwattr $C$DW$399, DW_AT_TI_call

        LCR       #_GetChar             ; [CPU_] |1963| 
        ; call occurs [#_GetChar] ; [] |1963| 
        CMPB      AL,#0                 ; [CPU_] |1963| 
        B         $C$L255,NEQ           ; [CPU_] |1963| 
        ; branchcc occurs ; [] |1963| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1963,column 25,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |1963| 
        B         $C$L259,UNC           ; [CPU_] |1963| 
        ; branch occurs ; [] |1963| 
$C$L255:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1961,column 8,is_stmt,isa 0
        MOV       AL,*-SP[3]            ; [CPU_] |1961| 
        CMPB      AL,#32                ; [CPU_] |1961| 
        B         $C$L254,EQ            ; [CPU_] |1961| 
        ; branchcc occurs ; [] |1961| 
        CMPB      AL,#13                ; [CPU_] |1961| 
        B         $C$L254,EQ            ; [CPU_] |1961| 
        ; branchcc occurs ; [] |1961| 
        CMPB      AL,#10                ; [CPU_] |1961| 
        B         $C$L254,EQ            ; [CPU_] |1961| 
        ; branchcc occurs ; [] |1961| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1966,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1966 | if(!bPositive)          lX=-lX;         //加入负号                 
;----------------------------------------------------------------------
        MOV       AL,*-SP[7]            ; [CPU_] |1966| 
        B         $C$L256,NEQ           ; [CPU_] |1966| 
        ; branchcc occurs ; [] |1966| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1966,column 18,is_stmt,isa 0
        MOVL      ACC,*-SP[6]           ; [CPU_] |1966| 
        NEG       ACC                   ; [CPU_] |1966| 
        MOVL      *-SP[6],ACC           ; [CPU_] |1966| 
$C$L256:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1968,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1968 | *TuDu = lX;                                                            
; 1969 | //读分隔符';'与逗号为下次准备(可以连读                 
;----------------------------------------------------------------------
        MOVL      XAR4,*-SP[2]          ; [CPU_] |1968| 
        MOVL      ACC,*-SP[6]           ; [CPU_] |1968| 
        MOVL      *+XAR4[0],ACC         ; [CPU_] |1968| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1970,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1970 | if(cCode==',')    m_bComma=1;                                          
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |1970| 
        CMPB      AL,#44                ; [CPU_] |1970| 
        B         $C$L257,NEQ           ; [CPU_] |1970| 
        ; branchcc occurs ; [] |1970| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1970,column 20,is_stmt,isa 0
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOVB      @_m_bComma,#1,UNC     ; [CPU_] |1970| 
        B         $C$L258,UNC           ; [CPU_] |1970| 
        ; branch occurs ; [] |1970| 
$C$L257:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1971,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 1971 | else                      m_bComma=0;                                  
;----------------------------------------------------------------------
        MOVW      DP,#_m_bComma         ; [CPU_U] 
        MOV       @_m_bComma,#0         ; [CPU_] |1971| 
$C$L258:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1973,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1973 | return TRUE;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1973| 
$C$L259:    
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1975,column 1,is_stmt,isa 0
        SUBB      SP,#8                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$400	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$400, DW_AT_low_pc(0x00)
	.dwattr $C$DW$400, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$385, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$385, DW_AT_TI_end_line(0x7b7)
	.dwattr $C$DW$385, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$385

	.sect	".text"
	.clink
	.global	_EndEnCode

$C$DW$401	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$401, DW_AT_name("EndEnCode")
	.dwattr $C$DW$401, DW_AT_low_pc(_EndEnCode)
	.dwattr $C$DW$401, DW_AT_high_pc(0x00)
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_EndEnCode")
	.dwattr $C$DW$401, DW_AT_external
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$401, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$401, DW_AT_TI_begin_line(0x7bb)
	.dwattr $C$DW$401, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$401, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1980,column 1,is_stmt,address _EndEnCode,isa 0

	.dwfde $C$DW$CIE, _EndEnCode
;----------------------------------------------------------------------
; 1979 | BOOL EndEnCode()                                                       
; 1981 | //      m_pStrEnd=m_pStrHead=0;                                        
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _EndEnCode                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_EndEnCode:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1982,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1982 | LastCharater=0;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_LastCharater     ; [CPU_U] 
        MOV       @_LastCharater,#0     ; [CPU_] |1982| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1983,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1983 | LastCommand=F_PU;                                                      
;----------------------------------------------------------------------
        MOVB      @_LastCommand,#7,UNC  ; [CPU_] |1983| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1984,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1984 | m_bComma=0;              //逗号标志                                
;----------------------------------------------------------------------
        MOV       @_m_bComma,#0         ; [CPU_] |1984| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1985,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 1985 | return TRUE;                                                           
;----------------------------------------------------------------------
        MOVB      AL,#1                 ; [CPU_] |1985| 
	.dwpsn	file "F:/iECHO_LASER_cut/EnCodeHPGL.c",line 1986,column 1,is_stmt,isa 0
$C$DW$402	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$402, DW_AT_low_pc(0x00)
	.dwattr $C$DW$402, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$401, DW_AT_TI_end_file("F:/iECHO_LASER_cut/EnCodeHPGL.c")
	.dwattr $C$DW$401, DW_AT_TI_end_line(0x7c2)
	.dwattr $C$DW$401, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$401

;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_intDataToExpand
	.global	_ClrAllMotionCode
	.global	_bAutoHigh
	.global	_SetTransmaterialVel
	.global	_Curve_pQ_ini
	.global	_CPU_SR_Restore
	.global	_DelHpglEncode
	.global	_ClearLastCutFile
	.global	_IniFileSpace
	.global	_ClearPausePointA
	.global	_ClrAllPausline
	.global	_bScanx
	.global	_endcc
	.global	_bFilehigh
	.global	_bFileCut
	.global	_bZipFileReceive
	.global	_IsNextF_PD
	.global	_GetCharFromBuff
	.global	_IsNextF_PH
	.global	_CPU_SR_Save
	.global	_GetCharFromBuff_Q
	.global	_PL_Y
	.global	_PL_X
	.global	_cos
	.global	_DataHead
	.global	_sin
	.global	_Precision
	.global	_tan
	.global	_GetFileRemLen
	.global	_sqrt
	.global	_GetLineDirection
	.global	_Curve_pQ_v
	.global	_Hpglpos1
	.global	_Hpglpos
	.global	_m_Para
	.global	FS$$DIV

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_name("AxisCodePos4")
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x08)
$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$403, DW_AT_name("X")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_X")
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$404, DW_AT_name("Y")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_Y")
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$405, DW_AT_name("Z")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_Z")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$406, DW_AT_name("U")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_U")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$46	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$46, DW_AT_name("Cutter4DPos")
	.dwattr $C$DW$T$46, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$46, DW_AT_language(DW_LANG_C)

$C$DW$T$47	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$47, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$T$47, DW_AT_address_class(0x20)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("KoryCutter2DPos")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x04)
$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$407, DW_AT_name("LxPos")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_LxPos")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$408, DW_AT_name("LyPos")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_LyPos")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22

$C$DW$T$43	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$43, DW_AT_name("Cutter2DPos")
	.dwattr $C$DW$T$43, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$T$43, DW_AT_language(DW_LANG_C)


$C$DW$T$23	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$23, DW_AT_name("_Blade_Info_")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x2c)
$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$409, DW_AT_name("SP_number")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_SP_number")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$410, DW_AT_name("downDeep2")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_downDeep2")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$411, DW_AT_name("BladeAngle")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_BladeAngle")
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$412, DW_AT_name("DownSet")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_DownSet")
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$413, DW_AT_name("UpSet")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_UpSet")
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$414, DW_AT_name("UpAngle")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_UpAngle")
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$415	.dwtag  DW_TAG_member
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$415, DW_AT_name("CenterOffset")
	.dwattr $C$DW$415, DW_AT_TI_symbol_name("_CenterOffset")
	.dwattr $C$DW$415, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$415, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$416, DW_AT_name("BladeNum")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_BladeNum")
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$417, DW_AT_name("vel")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$418, DW_AT_name("PenDown_vel")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_PenDown_vel")
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$419, DW_AT_name("PenUp_vel")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_PenUp_vel")
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$420, DW_AT_name("MotionAcc")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_MotionAcc")
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$421, DW_AT_name("PenDownAcc")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_PenDownAcc")
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$422, DW_AT_name("PenDownDepth")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_PenDownDepth")
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$423, DW_AT_name("BeforeDownTime")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_BeforeDownTime")
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$424, DW_AT_name("BeforeUpTime")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_BeforeUpTime")
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$425, DW_AT_name("AfterDownTime")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_AfterDownTime")
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$426, DW_AT_name("AfterUpTime")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_AfterUpTime")
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$427, DW_AT_name("bDir")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_bDir")
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$428, DW_AT_name("Pre_cut")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_Pre_cut")
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$429, DW_AT_name("Post_cut")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_Post_cut")
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$430, DW_AT_name("ChangeAnglePPs")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_ChangeAnglePPs")
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x2a]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23

$C$DW$T$35	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$35, DW_AT_name("Blade_Info_")
	.dwattr $C$DW$T$35, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$T$35, DW_AT_language(DW_LANG_C)


$C$DW$T$36	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$36, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$T$36, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x1e4)
$C$DW$431	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$431, DW_AT_upper_bound(0x0a)

	.dwendtag $C$DW$T$36


$C$DW$T$25	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$25, DW_AT_name("_Blade_Socket_Info_")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x0c)
$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$432, DW_AT_name("BladeSocketOffsetX")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_BladeSocketOffsetX")
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$433, DW_AT_name("BladeSocketOffsetY")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_BladeSocketOffsetY")
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$434, DW_AT_name("BladeSocketAngle")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_BladeSocketAngle")
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$435, DW_AT_name("Revised")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_Revised")
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$436, DW_AT_name("BladeIndex")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$437, DW_AT_name("CtrModel")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_CtrModel")
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$438, DW_AT_name("SocketbDir")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_SocketbDir")
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25

$C$DW$T$33	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$33, DW_AT_name("Blade_Socket_Info_")
	.dwattr $C$DW$T$33, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$T$33, DW_AT_language(DW_LANG_C)


$C$DW$T$34	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$34, DW_AT_byte_size(0x54)
$C$DW$439	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$439, DW_AT_upper_bound(0x06)

	.dwendtag $C$DW$T$34


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_name("_CutterParaInfo")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x3b8)
$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$440, DW_AT_name("MachinePara")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_MachinePara")
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$441, DW_AT_name("MotionPara")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_MotionPara")
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$442, DW_AT_name("DesignPara")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_DesignPara")
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x36]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$443, DW_AT_name("bSacc")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x27c]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$444, DW_AT_name("BladeCNT")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_BladeCNT")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x27d]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$445, DW_AT_name("MaterialDepth")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_MaterialDepth")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x27e]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$446, DW_AT_name("JianShuBianjie")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_JianShuBianjie")
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x280]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$447, DW_AT_name("GaoDu")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_GaoDu")
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x282]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$448, DW_AT_name("CurrentSpNum")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_CurrentSpNum")
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x284]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$449, DW_AT_name("CurrentSocket")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_CurrentSocket")
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x285]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$450, DW_AT_name("CurrentBladeIndex")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_CurrentBladeIndex")
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x286]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$451, DW_AT_name("CurrentBladeNum")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_CurrentBladeNum")
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x287]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$452, DW_AT_name("CurrentGrade")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_CurrentGrade")
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x288]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$453, DW_AT_name("bFindXYhome")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_bFindXYhome")
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x289]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$454, DW_AT_name("bFindZhome")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_bFindZhome")
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x28a]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$455, DW_AT_name("bFindUhome")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_bFindUhome")
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x28b]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$456, DW_AT_name("Machine_model")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_Machine_model")
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x28c]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$457, DW_AT_name("BaseZfactor")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_BaseZfactor")
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x28e]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$458, DW_AT_name("ArcAgle")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_ArcAgle")
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x290]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$459, DW_AT_name("FileMaxX")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_FileMaxX")
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x292]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$460, DW_AT_name("FileMaxY")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_FileMaxY")
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x294]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$461, DW_AT_name("FileMinX")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_FileMinX")
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x296]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$462, DW_AT_name("FileMinY")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_FileMinY")
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x298]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$463, DW_AT_name("ExpandPara")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_ExpandPara")
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x29a]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$464, DW_AT_name("SubPenIndex")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_SubPenIndex")
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b2]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$465, DW_AT_name("maxPenDownDepth")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_maxPenDownDepth")
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x3b3]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32

$C$DW$T$48	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$48, DW_AT_name("CutterParaInfo")
	.dwattr $C$DW$T$48, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$T$48, DW_AT_language(DW_LANG_C)


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("_DesignPara")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x246)
$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$466, DW_AT_name("Socket_Info")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_Socket_Info")
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$467, DW_AT_name("Blade_Info")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_Blade_Info")
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x54]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$468, DW_AT_name("PlotLen")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_PlotLen")
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x238]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$469, DW_AT_name("PlotWide")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_PlotWide")
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x23a]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$470, DW_AT_name("OrgOffsetX")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_OrgOffsetX")
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x23c]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$471, DW_AT_name("OrgOffsetY")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_OrgOffsetY")
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x23e]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$472, DW_AT_name("CameraHigh")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_CameraHigh")
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x240]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$473, DW_AT_name("FlatUpDownSet")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_FlatUpDownSet")
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x242]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$474, DW_AT_name("bENVMODE")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_bENVMODE")
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x244]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37

$C$DW$T$28	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$28, DW_AT_name("DESIGNPARA")
	.dwattr $C$DW$T$28, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$T$28, DW_AT_language(DW_LANG_C)


$C$DW$T$40	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$40, DW_AT_name("_HPGLLINECURVE")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x0a)
$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$475, DW_AT_name("m_pPos")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_m_pPos")
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$476, DW_AT_name("m_nMaxElements")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_m_nMaxElements")
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$477, DW_AT_name("m_pEnd")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_m_pEnd")
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$478, DW_AT_name("m_pHead")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_m_pHead")
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$479, DW_AT_name("Hpglvel")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_Hpglvel")
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$480, DW_AT_name("Hpglacc")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_Hpglacc")
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$481, DW_AT_name("m_pElements")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_m_pElements")
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40

$C$DW$T$49	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$49, DW_AT_name("HPGLLINECURVE")
	.dwattr $C$DW$T$49, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$T$49, DW_AT_language(DW_LANG_C)

$C$DW$T$51	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$51, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$T$51, DW_AT_address_class(0x20)

$C$DW$T$52	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$52, DW_AT_name("PHPGLLINECURVE")
	.dwattr $C$DW$T$52, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$T$52, DW_AT_language(DW_LANG_C)


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("_MachinePara")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x12)
$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$482, DW_AT_name("Mach_Org_X")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_Mach_Org_X")
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$483, DW_AT_name("Mach_Org_Y")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_Mach_Org_Y")
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$484, DW_AT_name("XYfactor")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_XYfactor")
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$485, DW_AT_name("Xfactor")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_Xfactor")
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$486, DW_AT_name("Yfactor")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_Yfactor")
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$487, DW_AT_name("MachineLen")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_MachineLen")
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$488, DW_AT_name("MachineWide")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_MachineWide")
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$489, DW_AT_name("verticalerror")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_verticalerror")
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$490, DW_AT_name("PPT3OffsetX")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_PPT3OffsetX")
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$491, DW_AT_name("PPT3OffsetY")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_PPT3OffsetY")
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41

$C$DW$T$26	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$26, DW_AT_name("MACHINEPARA")
	.dwattr $C$DW$T$26, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$T$26, DW_AT_language(DW_LANG_C)


$C$DW$T$42	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$42, DW_AT_name("_MotionPara")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x24)
$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$492, DW_AT_name("MaxLineVel")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_MaxLineVel")
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$493, DW_AT_name("TransLen")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_TransLen")
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$494, DW_AT_name("TransVel")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_TransVel")
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$495, DW_AT_name("TransT")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_TransT")
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$496, DW_AT_name("MinLineVel")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_MinLineVel")
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$497, DW_AT_name("RotateVel")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_RotateVel")
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$498, DW_AT_name("Cutting_Vel")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_Cutting_Vel")
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$499, DW_AT_name("UnCutting_Vel")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_UnCutting_Vel")
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$500, DW_AT_name("Start_Vel")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_Start_Vel")
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$501, DW_AT_name("End_Vel")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_End_Vel")
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$502, DW_AT_name("Cutting_acc")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_Cutting_acc")
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$503, DW_AT_name("Empting_acc")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_Empting_acc")
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$504, DW_AT_name("racc")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_racc")
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$505, DW_AT_name("racc1")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_racc1")
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$506, DW_AT_name("MaxLineAcc")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_MaxLineAcc")
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$507, DW_AT_name("MaxabsAcc")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_MaxabsAcc")
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$508, DW_AT_name("MaxRotateAcc")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_MaxRotateAcc")
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$509, DW_AT_name("ResetAcc")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_ResetAcc")
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42

$C$DW$T$27	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$27, DW_AT_name("MOTIONPARA")
	.dwattr $C$DW$T$27, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$T$27, DW_AT_language(DW_LANG_C)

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

$C$DW$T$78	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$78, DW_AT_type(*$C$DW$T$6)
	.dwattr $C$DW$T$78, DW_AT_address_class(0x20)

$C$DW$T$7	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$7, DW_AT_encoding(DW_ATE_signed_char)
	.dwattr $C$DW$T$7, DW_AT_name("wchar_t")
	.dwattr $C$DW$T$7, DW_AT_byte_size(0x01)

$C$DW$T$8	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$8, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$8, DW_AT_name("short")
	.dwattr $C$DW$T$8, DW_AT_byte_size(0x01)

$C$DW$T$29	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$29, DW_AT_name("I16")
	.dwattr $C$DW$T$29, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$29, DW_AT_language(DW_LANG_C)


$C$DW$T$31	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$31, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$T$31, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x04)
$C$DW$510	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$510, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$31

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$53	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$53, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$53, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$53, DW_AT_language(DW_LANG_C)

$C$DW$T$54	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$54, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$54, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$T$54, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)


$C$DW$T$24	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$24, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$24, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x02)
$C$DW$511	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$511, DW_AT_upper_bound(0x01)

	.dwendtag $C$DW$T$24


$C$DW$T$102	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$102, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$102, DW_AT_language(DW_LANG_C)
$C$DW$512	.dwtag  DW_TAG_subrange_type

	.dwendtag $C$DW$T$102

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$63	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$63, DW_AT_name("U16")
	.dwattr $C$DW$T$63, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$63, DW_AT_language(DW_LANG_C)

$C$DW$T$64	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$64, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$T$64, DW_AT_address_class(0x20)


$C$DW$T$30	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$30, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$30, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x118)
$C$DW$513	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$513, DW_AT_upper_bound(0x117)

	.dwendtag $C$DW$T$30

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$19	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$19, DW_AT_name("I32")
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$19, DW_AT_language(DW_LANG_C)

$C$DW$T$95	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$95, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$T$95, DW_AT_address_class(0x20)

$C$DW$T$98	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$98, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$98, DW_AT_address_class(0x20)

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("i32")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$114	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$114, DW_AT_name("U32")
	.dwattr $C$DW$T$114, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$114, DW_AT_language(DW_LANG_C)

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

$C$DW$T$115	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$115, DW_AT_name("F32")
	.dwattr $C$DW$T$115, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$115, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

$C$DW$T$88	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$88, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$88, DW_AT_address_class(0x20)


$C$DW$T$44	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$44, DW_AT_name("kHpglLine")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x2a)
$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$514, DW_AT_name("nCommandID")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$515, DW_AT_name("SpNum")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$516, DW_AT_name("PenSocket")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_PenSocket")
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$517, DW_AT_name("BladeIndex")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_BladeIndex")
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$518, DW_AT_name("lastPos")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_lastPos")
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$519, DW_AT_name("Pos")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_Pos")
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$520, DW_AT_name("angle0")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_angle0")
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$521, DW_AT_name("anglet")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_anglet")
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$522, DW_AT_name("dtangle")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_dtangle")
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$523, DW_AT_name("TuDu")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_TuDu")
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$524, DW_AT_name("centerx")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_centerx")
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$525, DW_AT_name("centery")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_centery")
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$526, DW_AT_name("r")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_r")
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$527, DW_AT_name("angle")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_angle")
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$528, DW_AT_name("arcs")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$529, DW_AT_name("Arcangle0")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_Arcangle0")
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$530, DW_AT_name("Pointvel")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_Pointvel")
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$531, DW_AT_name("vel")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_vel")
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x22]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$532, DW_AT_name("acc")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_acc")
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x24]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$533, DW_AT_name("bSacc")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_bSacc")
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x26]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$534, DW_AT_name("laserPwr")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_laserPwr")
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x27]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$535, DW_AT_name("funpara")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_funpara")
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x28]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44

$C$DW$T$67	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$67, DW_AT_name("HpglLine")
	.dwattr $C$DW$T$67, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$67, DW_AT_language(DW_LANG_C)

$C$DW$T$68	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$68, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$T$68, DW_AT_address_class(0x20)

$C$DW$T$73	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$73, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$T$73, DW_AT_address_class(0x20)

$C$DW$T$74	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$74, DW_AT_name("pHpglLine")
	.dwattr $C$DW$T$74, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$T$74, DW_AT_language(DW_LANG_C)


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("short_kHpglLine")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x12)
$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$536, DW_AT_name("nCommandID")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_nCommandID")
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$537, DW_AT_name("SpNum")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_SpNum")
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$538, DW_AT_name("Pos")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_Pos")
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$539, DW_AT_name("anglet")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_anglet")
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$540, DW_AT_name("hpglvel")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_hpglvel")
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$541, DW_AT_name("r")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_r")
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$542, DW_AT_name("angle")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_angle")
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$543, DW_AT_name("arcs")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_arcs")
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$544, DW_AT_name("laserPwr")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_laserPwr")
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$545, DW_AT_name("Fun_V")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_Fun_V")
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45

$C$DW$T$38	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$38, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$T$38, DW_AT_address_class(0x20)

$C$DW$T$39	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$39, DW_AT_name("psHpglLine")
	.dwattr $C$DW$T$39, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$T$39, DW_AT_language(DW_LANG_C)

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

$C$DW$546	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$546, DW_AT_name("AL")
	.dwattr $C$DW$546, DW_AT_location[DW_OP_reg0]

$C$DW$547	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$547, DW_AT_name("AH")
	.dwattr $C$DW$547, DW_AT_location[DW_OP_reg1]

$C$DW$548	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$548, DW_AT_name("PL")
	.dwattr $C$DW$548, DW_AT_location[DW_OP_reg2]

$C$DW$549	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$549, DW_AT_name("PH")
	.dwattr $C$DW$549, DW_AT_location[DW_OP_reg3]

$C$DW$550	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$550, DW_AT_name("SP")
	.dwattr $C$DW$550, DW_AT_location[DW_OP_reg20]

$C$DW$551	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$551, DW_AT_name("XT")
	.dwattr $C$DW$551, DW_AT_location[DW_OP_reg21]

$C$DW$552	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$552, DW_AT_name("T")
	.dwattr $C$DW$552, DW_AT_location[DW_OP_reg22]

$C$DW$553	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$553, DW_AT_name("ST0")
	.dwattr $C$DW$553, DW_AT_location[DW_OP_reg23]

$C$DW$554	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$554, DW_AT_name("ST1")
	.dwattr $C$DW$554, DW_AT_location[DW_OP_reg24]

$C$DW$555	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$555, DW_AT_name("PC")
	.dwattr $C$DW$555, DW_AT_location[DW_OP_reg25]

$C$DW$556	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$556, DW_AT_name("RPC")
	.dwattr $C$DW$556, DW_AT_location[DW_OP_reg26]

$C$DW$557	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$557, DW_AT_name("FP")
	.dwattr $C$DW$557, DW_AT_location[DW_OP_reg28]

$C$DW$558	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$558, DW_AT_name("DP")
	.dwattr $C$DW$558, DW_AT_location[DW_OP_reg29]

$C$DW$559	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$559, DW_AT_name("SXM")
	.dwattr $C$DW$559, DW_AT_location[DW_OP_reg30]

$C$DW$560	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$560, DW_AT_name("PM")
	.dwattr $C$DW$560, DW_AT_location[DW_OP_reg31]

$C$DW$561	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$561, DW_AT_name("OVM")
	.dwattr $C$DW$561, DW_AT_location[DW_OP_regx 0x20]

$C$DW$562	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$562, DW_AT_name("PAGE0")
	.dwattr $C$DW$562, DW_AT_location[DW_OP_regx 0x21]

$C$DW$563	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$563, DW_AT_name("AMODE")
	.dwattr $C$DW$563, DW_AT_location[DW_OP_regx 0x22]

$C$DW$564	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$564, DW_AT_name("INTM")
	.dwattr $C$DW$564, DW_AT_location[DW_OP_regx 0x23]

$C$DW$565	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$565, DW_AT_name("IFR")
	.dwattr $C$DW$565, DW_AT_location[DW_OP_regx 0x24]

$C$DW$566	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$566, DW_AT_name("IER")
	.dwattr $C$DW$566, DW_AT_location[DW_OP_regx 0x25]

$C$DW$567	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$567, DW_AT_name("V")
	.dwattr $C$DW$567, DW_AT_location[DW_OP_regx 0x26]

$C$DW$568	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$568, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$568, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$569	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$569, DW_AT_name("VOL")
	.dwattr $C$DW$569, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$570	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$570, DW_AT_name("AR0")
	.dwattr $C$DW$570, DW_AT_location[DW_OP_reg4]

$C$DW$571	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$571, DW_AT_name("XAR0")
	.dwattr $C$DW$571, DW_AT_location[DW_OP_reg5]

$C$DW$572	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$572, DW_AT_name("AR1")
	.dwattr $C$DW$572, DW_AT_location[DW_OP_reg6]

$C$DW$573	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$573, DW_AT_name("XAR1")
	.dwattr $C$DW$573, DW_AT_location[DW_OP_reg7]

$C$DW$574	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$574, DW_AT_name("AR2")
	.dwattr $C$DW$574, DW_AT_location[DW_OP_reg8]

$C$DW$575	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$575, DW_AT_name("XAR2")
	.dwattr $C$DW$575, DW_AT_location[DW_OP_reg9]

$C$DW$576	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$576, DW_AT_name("AR3")
	.dwattr $C$DW$576, DW_AT_location[DW_OP_reg10]

$C$DW$577	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$577, DW_AT_name("XAR3")
	.dwattr $C$DW$577, DW_AT_location[DW_OP_reg11]

$C$DW$578	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$578, DW_AT_name("AR4")
	.dwattr $C$DW$578, DW_AT_location[DW_OP_reg12]

$C$DW$579	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$579, DW_AT_name("XAR4")
	.dwattr $C$DW$579, DW_AT_location[DW_OP_reg13]

$C$DW$580	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$580, DW_AT_name("AR5")
	.dwattr $C$DW$580, DW_AT_location[DW_OP_reg14]

$C$DW$581	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$581, DW_AT_name("XAR5")
	.dwattr $C$DW$581, DW_AT_location[DW_OP_reg15]

$C$DW$582	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$582, DW_AT_name("AR6")
	.dwattr $C$DW$582, DW_AT_location[DW_OP_reg16]

$C$DW$583	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$583, DW_AT_name("XAR6")
	.dwattr $C$DW$583, DW_AT_location[DW_OP_reg17]

$C$DW$584	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$584, DW_AT_name("AR7")
	.dwattr $C$DW$584, DW_AT_location[DW_OP_reg18]

$C$DW$585	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$585, DW_AT_name("XAR7")
	.dwattr $C$DW$585, DW_AT_location[DW_OP_reg19]

$C$DW$586	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$586, DW_AT_name("R0HL")
	.dwattr $C$DW$586, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$587	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$587, DW_AT_name("R0H")
	.dwattr $C$DW$587, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$588	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$588, DW_AT_name("R1HL")
	.dwattr $C$DW$588, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$589	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$589, DW_AT_name("R1H")
	.dwattr $C$DW$589, DW_AT_location[DW_OP_regx 0x30]

$C$DW$590	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$590, DW_AT_name("R2HL")
	.dwattr $C$DW$590, DW_AT_location[DW_OP_regx 0x33]

$C$DW$591	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$591, DW_AT_name("R2H")
	.dwattr $C$DW$591, DW_AT_location[DW_OP_regx 0x34]

$C$DW$592	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$592, DW_AT_name("R3HL")
	.dwattr $C$DW$592, DW_AT_location[DW_OP_regx 0x37]

$C$DW$593	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$593, DW_AT_name("R3H")
	.dwattr $C$DW$593, DW_AT_location[DW_OP_regx 0x38]

$C$DW$594	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$594, DW_AT_name("R4HL")
	.dwattr $C$DW$594, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$595	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$595, DW_AT_name("R4H")
	.dwattr $C$DW$595, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$596	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$596, DW_AT_name("R5HL")
	.dwattr $C$DW$596, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$597	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$597, DW_AT_name("R5H")
	.dwattr $C$DW$597, DW_AT_location[DW_OP_regx 0x40]

$C$DW$598	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$598, DW_AT_name("R6HL")
	.dwattr $C$DW$598, DW_AT_location[DW_OP_regx 0x43]

$C$DW$599	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$599, DW_AT_name("R6H")
	.dwattr $C$DW$599, DW_AT_location[DW_OP_regx 0x44]

$C$DW$600	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$600, DW_AT_name("R7HL")
	.dwattr $C$DW$600, DW_AT_location[DW_OP_regx 0x47]

$C$DW$601	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$601, DW_AT_name("R7H")
	.dwattr $C$DW$601, DW_AT_location[DW_OP_regx 0x48]

$C$DW$602	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$602, DW_AT_name("RBL")
	.dwattr $C$DW$602, DW_AT_location[DW_OP_regx 0x49]

$C$DW$603	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$603, DW_AT_name("RB")
	.dwattr $C$DW$603, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$604	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$604, DW_AT_name("STFL")
	.dwattr $C$DW$604, DW_AT_location[DW_OP_regx 0x27]

$C$DW$605	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$605, DW_AT_name("STF")
	.dwattr $C$DW$605, DW_AT_location[DW_OP_regx 0x28]

$C$DW$606	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$606, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$606, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

