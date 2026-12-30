;***************************************************************
;* TMS320C2000 C/C++ Codegen                   PC v15.12.1.LTS *
;* Date/Time created: Thu Dec 04 19:32:44 2025                 *
;***************************************************************
	.compiler_opts --abi=coffabi --diag_wrap=off --float_support=fpu32 --hll_source=on --mem_model:code=flat --mem_model:data=large --object_format=coff --silicon_version=28 --symdebug:dwarf --symdebug:dwarf_version=3 
FP	.set	XAR2

$C$DW$CU	.dwtag  DW_TAG_compile_unit
	.dwattr $C$DW$CU, DW_AT_name("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$CU, DW_AT_producer("TI TMS320C2000 C/C++ Codegen PC v15.12.1.LTS Copyright (c) 1996-2015 Texas Instruments Incorporated")
	.dwattr $C$DW$CU, DW_AT_TI_version(0x01)
	.dwattr $C$DW$CU, DW_AT_comp_dir("F:\iECHO_LASER_cut\iMotionCode\realease")
;**************************************************************
;* CINIT RECORDS                                              *
;**************************************************************
	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_adccnt+0,32
	.bits	0,16			; _adccnt @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_BaseAkiCal_cnt2+0,32
	.bits	0,16			; _BaseAkiCal_cnt2 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bAdcPreInd+0,32
	.bits	0,16			; _bAdcPreInd @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_AKI_len+0,32
	.bits	0,16			; _AKI_len @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_Base_Aki+0,32
	.bits	0,16			; _Base_Aki @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_BaseAkiCal_cnt1+0,32
	.bits	0,16			; _BaseAkiCal_cnt1 @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bAKISet+0,32
	.bits	0,16			; _bAKISet @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_dtAdc_Aki_10ms+0,32
	.bits	0,16			; _dtAdc_Aki_10ms @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_ADC_Time+0,32
	.bits	0,16			; _ADC_Time @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_dtAdc_org+0,32
	.bits	0,16			; _dtAdc_org @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_lastZcomSum+0,32
	.bits	0,16			; _lastZcomSum @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bCalBase_Aki+0,32
	.bits	1,16			; _bCalBase_Aki @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bFastBase+0,32
	.bits	0,16			; _bFastBase @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_last_Aki_10ms+0,32
	.bits	0,16			; _last_Aki_10ms @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bIntelligenceBad+0,32
	.bits	0,16			; _bIntelligenceBad @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_bDisplayADc+0,32
	.bits	0,16			; _bDisplayADc @ 0

	.sect	".cinit"
	.align	1
	.field  	-1,16
	.field  	_AKI_times+0,32
	.bits	4,16			; _AKI_times @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_lastAKI_len+0,32
	.bits	0,32			; _lastAKI_len @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_PenDown_AKIDistance+0,32
	.bits	0,32			; _PenDown_AKIDistance @ 0

	.sect	".cinit"
	.align	1
	.field  	-2,16
	.field  	_AKI_Move_Speed+0,32
	.bits	1000,32			; _AKI_Move_Speed @ 0


$C$DW$1	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$1, DW_AT_name("BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_TI_symbol_name("_BSP_IntEn")
	.dwattr $C$DW$1, DW_AT_declaration
	.dwattr $C$DW$1, DW_AT_external
$C$DW$2	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$2, DW_AT_type(*$C$DW$T$191)

	.dwendtag $C$DW$1


$C$DW$3	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$3, DW_AT_name("SendCoorToScia_KAI")
	.dwattr $C$DW$3, DW_AT_TI_symbol_name("_SendCoorToScia_KAI")
	.dwattr $C$DW$3, DW_AT_declaration
	.dwattr $C$DW$3, DW_AT_external
	.dwendtag $C$DW$3


$C$DW$4	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$4, DW_AT_name("ADCcalibrationDriverUpdate")
	.dwattr $C$DW$4, DW_AT_TI_symbol_name("_ADCcalibrationDriverUpdate")
	.dwattr $C$DW$4, DW_AT_declaration
	.dwattr $C$DW$4, DW_AT_external
$C$DW$5	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$5, DW_AT_type(*$C$DW$T$128)

	.dwendtag $C$DW$4


$C$DW$6	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$6, DW_AT_name("DMACH1ModeConfig")
	.dwattr $C$DW$6, DW_AT_TI_symbol_name("_DMACH1ModeConfig")
	.dwattr $C$DW$6, DW_AT_declaration
	.dwattr $C$DW$6, DW_AT_external
$C$DW$7	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$7, DW_AT_type(*$C$DW$T$21)

$C$DW$8	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$8, DW_AT_type(*$C$DW$T$21)

$C$DW$9	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$9, DW_AT_type(*$C$DW$T$21)

$C$DW$10	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$10, DW_AT_type(*$C$DW$T$21)

$C$DW$11	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$11, DW_AT_type(*$C$DW$T$21)

$C$DW$12	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$12, DW_AT_type(*$C$DW$T$21)

$C$DW$13	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$13, DW_AT_type(*$C$DW$T$21)

$C$DW$14	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$14, DW_AT_type(*$C$DW$T$21)

$C$DW$15	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$15, DW_AT_type(*$C$DW$T$21)

$C$DW$16	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$16, DW_AT_type(*$C$DW$T$21)

	.dwendtag $C$DW$6


$C$DW$17	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$17, DW_AT_name("DMACH1WrapConfig")
	.dwattr $C$DW$17, DW_AT_TI_symbol_name("_DMACH1WrapConfig")
	.dwattr $C$DW$17, DW_AT_declaration
	.dwattr $C$DW$17, DW_AT_external
$C$DW$18	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$18, DW_AT_type(*$C$DW$T$21)

$C$DW$19	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$19, DW_AT_type(*$C$DW$T$34)

$C$DW$20	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$20, DW_AT_type(*$C$DW$T$21)

$C$DW$21	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$21, DW_AT_type(*$C$DW$T$34)

	.dwendtag $C$DW$17


$C$DW$22	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$22, DW_AT_name("DSP28x_usDelay")
	.dwattr $C$DW$22, DW_AT_TI_symbol_name("_DSP28x_usDelay")
	.dwattr $C$DW$22, DW_AT_declaration
	.dwattr $C$DW$22, DW_AT_external
$C$DW$23	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$23, DW_AT_type(*$C$DW$T$55)

	.dwendtag $C$DW$22


$C$DW$24	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$24, DW_AT_name("DMACH1BurstConfig")
	.dwattr $C$DW$24, DW_AT_TI_symbol_name("_DMACH1BurstConfig")
	.dwattr $C$DW$24, DW_AT_declaration
	.dwattr $C$DW$24, DW_AT_external
$C$DW$25	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$25, DW_AT_type(*$C$DW$T$21)

$C$DW$26	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$26, DW_AT_type(*$C$DW$T$34)

$C$DW$27	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$27, DW_AT_type(*$C$DW$T$34)

	.dwendtag $C$DW$24


$C$DW$28	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$28, DW_AT_name("DMACH1AddrConfig")
	.dwattr $C$DW$28, DW_AT_TI_symbol_name("_DMACH1AddrConfig")
	.dwattr $C$DW$28, DW_AT_declaration
	.dwattr $C$DW$28, DW_AT_external
$C$DW$29	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$29, DW_AT_type(*$C$DW$T$166)

$C$DW$30	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$30, DW_AT_type(*$C$DW$T$166)

	.dwendtag $C$DW$28


$C$DW$31	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$31, DW_AT_name("StartDMACH1")
	.dwattr $C$DW$31, DW_AT_TI_symbol_name("_StartDMACH1")
	.dwattr $C$DW$31, DW_AT_declaration
	.dwattr $C$DW$31, DW_AT_external
	.dwendtag $C$DW$31


$C$DW$32	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$32, DW_AT_name("DMACH1TransferConfig")
	.dwattr $C$DW$32, DW_AT_TI_symbol_name("_DMACH1TransferConfig")
	.dwattr $C$DW$32, DW_AT_declaration
	.dwattr $C$DW$32, DW_AT_external
$C$DW$33	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$33, DW_AT_type(*$C$DW$T$21)

$C$DW$34	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$34, DW_AT_type(*$C$DW$T$34)

$C$DW$35	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$35, DW_AT_type(*$C$DW$T$34)

	.dwendtag $C$DW$32


$C$DW$36	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$36, DW_AT_name("CPU_SR_Restore")
	.dwattr $C$DW$36, DW_AT_TI_symbol_name("_CPU_SR_Restore")
	.dwattr $C$DW$36, DW_AT_declaration
	.dwattr $C$DW$36, DW_AT_external
$C$DW$37	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$37, DW_AT_type(*$C$DW$T$183)

	.dwendtag $C$DW$36


$C$DW$38	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$38, DW_AT_name("ADC_cal")
	.dwattr $C$DW$38, DW_AT_TI_symbol_name("_ADC_cal")
	.dwattr $C$DW$38, DW_AT_declaration
	.dwattr $C$DW$38, DW_AT_external
	.dwendtag $C$DW$38


$C$DW$39	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$39, DW_AT_name("printf")
	.dwattr $C$DW$39, DW_AT_TI_symbol_name("_printf")
	.dwattr $C$DW$39, DW_AT_declaration
	.dwattr $C$DW$39, DW_AT_external
$C$DW$40	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$40, DW_AT_type(*$C$DW$T$188)

	.dwendtag $C$DW$39

	.global	_adccnt
_adccnt:	.usect	".ebss",1,1,0
$C$DW$41	.dwtag  DW_TAG_variable
	.dwattr $C$DW$41, DW_AT_name("adccnt")
	.dwattr $C$DW$41, DW_AT_TI_symbol_name("_adccnt")
	.dwattr $C$DW$41, DW_AT_location[DW_OP_addr _adccnt]
	.dwattr $C$DW$41, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$41, DW_AT_external

	.global	_BaseAkiCal_cnt2
_BaseAkiCal_cnt2:	.usect	".ebss",1,1,0
$C$DW$42	.dwtag  DW_TAG_variable
	.dwattr $C$DW$42, DW_AT_name("BaseAkiCal_cnt2")
	.dwattr $C$DW$42, DW_AT_TI_symbol_name("_BaseAkiCal_cnt2")
	.dwattr $C$DW$42, DW_AT_location[DW_OP_addr _BaseAkiCal_cnt2]
	.dwattr $C$DW$42, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$42, DW_AT_external

	.global	_bAdcPreInd
_bAdcPreInd:	.usect	".ebss",1,1,0
$C$DW$43	.dwtag  DW_TAG_variable
	.dwattr $C$DW$43, DW_AT_name("bAdcPreInd")
	.dwattr $C$DW$43, DW_AT_TI_symbol_name("_bAdcPreInd")
	.dwattr $C$DW$43, DW_AT_location[DW_OP_addr _bAdcPreInd]
	.dwattr $C$DW$43, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$43, DW_AT_external

$C$DW$44	.dwtag  DW_TAG_variable
	.dwattr $C$DW$44, DW_AT_name("lastdtpls_10ms")
	.dwattr $C$DW$44, DW_AT_TI_symbol_name("_lastdtpls_10ms")
	.dwattr $C$DW$44, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$44, DW_AT_declaration
	.dwattr $C$DW$44, DW_AT_external

	.global	_AKI_len
_AKI_len:	.usect	".ebss",1,1,0
$C$DW$45	.dwtag  DW_TAG_variable
	.dwattr $C$DW$45, DW_AT_name("AKI_len")
	.dwattr $C$DW$45, DW_AT_TI_symbol_name("_AKI_len")
	.dwattr $C$DW$45, DW_AT_location[DW_OP_addr _AKI_len]
	.dwattr $C$DW$45, DW_AT_type(*$C$DW$T$218)
	.dwattr $C$DW$45, DW_AT_external

	.global	_Base_Aki
_Base_Aki:	.usect	".ebss",1,1,0
$C$DW$46	.dwtag  DW_TAG_variable
	.dwattr $C$DW$46, DW_AT_name("Base_Aki")
	.dwattr $C$DW$46, DW_AT_TI_symbol_name("_Base_Aki")
	.dwattr $C$DW$46, DW_AT_location[DW_OP_addr _Base_Aki]
	.dwattr $C$DW$46, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$46, DW_AT_external

	.global	_Aki_Base_bak
_Aki_Base_bak:	.usect	".ebss",1,1,0
$C$DW$47	.dwtag  DW_TAG_variable
	.dwattr $C$DW$47, DW_AT_name("Aki_Base_bak")
	.dwattr $C$DW$47, DW_AT_TI_symbol_name("_Aki_Base_bak")
	.dwattr $C$DW$47, DW_AT_location[DW_OP_addr _Aki_Base_bak]
	.dwattr $C$DW$47, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$47, DW_AT_external

	.global	_BaseAkiCal_cnt1
_BaseAkiCal_cnt1:	.usect	".ebss",1,1,0
$C$DW$48	.dwtag  DW_TAG_variable
	.dwattr $C$DW$48, DW_AT_name("BaseAkiCal_cnt1")
	.dwattr $C$DW$48, DW_AT_TI_symbol_name("_BaseAkiCal_cnt1")
	.dwattr $C$DW$48, DW_AT_location[DW_OP_addr _BaseAkiCal_cnt1]
	.dwattr $C$DW$48, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$48, DW_AT_external

	.global	_bAKISet
_bAKISet:	.usect	".ebss",1,1,0
$C$DW$49	.dwtag  DW_TAG_variable
	.dwattr $C$DW$49, DW_AT_name("bAKISet")
	.dwattr $C$DW$49, DW_AT_TI_symbol_name("_bAKISet")
	.dwattr $C$DW$49, DW_AT_location[DW_OP_addr _bAKISet]
	.dwattr $C$DW$49, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$49, DW_AT_external

	.global	_dtAdc_Aki_10ms
_dtAdc_Aki_10ms:	.usect	".ebss",1,1,0
$C$DW$50	.dwtag  DW_TAG_variable
	.dwattr $C$DW$50, DW_AT_name("dtAdc_Aki_10ms")
	.dwattr $C$DW$50, DW_AT_TI_symbol_name("_dtAdc_Aki_10ms")
	.dwattr $C$DW$50, DW_AT_location[DW_OP_addr _dtAdc_Aki_10ms]
	.dwattr $C$DW$50, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$50, DW_AT_external

	.global	_ADC_Time
_ADC_Time:	.usect	".ebss",1,1,0
$C$DW$51	.dwtag  DW_TAG_variable
	.dwattr $C$DW$51, DW_AT_name("ADC_Time")
	.dwattr $C$DW$51, DW_AT_TI_symbol_name("_ADC_Time")
	.dwattr $C$DW$51, DW_AT_location[DW_OP_addr _ADC_Time]
	.dwattr $C$DW$51, DW_AT_type(*$C$DW$T$218)
	.dwattr $C$DW$51, DW_AT_external

	.global	_dtAdc_org
_dtAdc_org:	.usect	".ebss",1,1,0
$C$DW$52	.dwtag  DW_TAG_variable
	.dwattr $C$DW$52, DW_AT_name("dtAdc_org")
	.dwattr $C$DW$52, DW_AT_TI_symbol_name("_dtAdc_org")
	.dwattr $C$DW$52, DW_AT_location[DW_OP_addr _dtAdc_org]
	.dwattr $C$DW$52, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$52, DW_AT_external

	.global	_lastZcomSum
_lastZcomSum:	.usect	".ebss",1,1,0
$C$DW$53	.dwtag  DW_TAG_variable
	.dwattr $C$DW$53, DW_AT_name("lastZcomSum")
	.dwattr $C$DW$53, DW_AT_TI_symbol_name("_lastZcomSum")
	.dwattr $C$DW$53, DW_AT_location[DW_OP_addr _lastZcomSum]
	.dwattr $C$DW$53, DW_AT_type(*$C$DW$T$199)
	.dwattr $C$DW$53, DW_AT_external

	.global	_bCalBase_Aki
_bCalBase_Aki:	.usect	".ebss",1,1,0
$C$DW$54	.dwtag  DW_TAG_variable
	.dwattr $C$DW$54, DW_AT_name("bCalBase_Aki")
	.dwattr $C$DW$54, DW_AT_TI_symbol_name("_bCalBase_Aki")
	.dwattr $C$DW$54, DW_AT_location[DW_OP_addr _bCalBase_Aki]
	.dwattr $C$DW$54, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$54, DW_AT_external

	.global	_bFastBase
_bFastBase:	.usect	".ebss",1,1,0
$C$DW$55	.dwtag  DW_TAG_variable
	.dwattr $C$DW$55, DW_AT_name("bFastBase")
	.dwattr $C$DW$55, DW_AT_TI_symbol_name("_bFastBase")
	.dwattr $C$DW$55, DW_AT_location[DW_OP_addr _bFastBase]
	.dwattr $C$DW$55, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$55, DW_AT_external

	.global	_last_Aki_10ms
_last_Aki_10ms:	.usect	".ebss",1,1,0
$C$DW$56	.dwtag  DW_TAG_variable
	.dwattr $C$DW$56, DW_AT_name("last_Aki_10ms")
	.dwattr $C$DW$56, DW_AT_TI_symbol_name("_last_Aki_10ms")
	.dwattr $C$DW$56, DW_AT_location[DW_OP_addr _last_Aki_10ms]
	.dwattr $C$DW$56, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$56, DW_AT_external


$C$DW$57	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$57, DW_AT_name("MSetAlarm")
	.dwattr $C$DW$57, DW_AT_TI_symbol_name("_MSetAlarm")
	.dwattr $C$DW$57, DW_AT_type(*$C$DW$T$199)
	.dwattr $C$DW$57, DW_AT_declaration
	.dwattr $C$DW$57, DW_AT_external
$C$DW$58	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$58, DW_AT_type(*$C$DW$T$178)

$C$DW$59	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$59, DW_AT_type(*$C$DW$T$200)

$C$DW$60	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$60, DW_AT_type(*$C$DW$T$200)

$C$DW$61	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$61, DW_AT_type(*$C$DW$T$179)

	.dwendtag $C$DW$57


$C$DW$62	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$62, DW_AT_name("CPU_SR_Save")
	.dwattr $C$DW$62, DW_AT_TI_symbol_name("_CPU_SR_Save")
	.dwattr $C$DW$62, DW_AT_type(*$C$DW$T$183)
	.dwattr $C$DW$62, DW_AT_declaration
	.dwattr $C$DW$62, DW_AT_external
	.dwendtag $C$DW$62


$C$DW$63	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$63, DW_AT_name("sprintf")
	.dwattr $C$DW$63, DW_AT_TI_symbol_name("_sprintf")
	.dwattr $C$DW$63, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$63, DW_AT_declaration
	.dwattr $C$DW$63, DW_AT_external
$C$DW$64	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$64, DW_AT_type(*$C$DW$T$204)

$C$DW$65	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$65, DW_AT_type(*$C$DW$T$188)

$C$DW$66	.dwtag  DW_TAG_unspecified_parameters

	.dwendtag $C$DW$63

	.global	_bIntelligenceBad
_bIntelligenceBad:	.usect	".ebss",1,1,0
$C$DW$67	.dwtag  DW_TAG_variable
	.dwattr $C$DW$67, DW_AT_name("bIntelligenceBad")
	.dwattr $C$DW$67, DW_AT_TI_symbol_name("_bIntelligenceBad")
	.dwattr $C$DW$67, DW_AT_location[DW_OP_addr _bIntelligenceBad]
	.dwattr $C$DW$67, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$67, DW_AT_external

	.global	_bDisplayADc
_bDisplayADc:	.usect	".ebss",1,1,0
$C$DW$68	.dwtag  DW_TAG_variable
	.dwattr $C$DW$68, DW_AT_name("bDisplayADc")
	.dwattr $C$DW$68, DW_AT_TI_symbol_name("_bDisplayADc")
	.dwattr $C$DW$68, DW_AT_location[DW_OP_addr _bDisplayADc]
	.dwattr $C$DW$68, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$68, DW_AT_external

	.global	_AKI_times
_AKI_times:	.usect	".ebss",1,1,0
$C$DW$69	.dwtag  DW_TAG_variable
	.dwattr $C$DW$69, DW_AT_name("AKI_times")
	.dwattr $C$DW$69, DW_AT_TI_symbol_name("_AKI_times")
	.dwattr $C$DW$69, DW_AT_location[DW_OP_addr _AKI_times]
	.dwattr $C$DW$69, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$69, DW_AT_external

$C$DW$70	.dwtag  DW_TAG_variable
	.dwattr $C$DW$70, DW_AT_name("bOscilloscope")
	.dwattr $C$DW$70, DW_AT_TI_symbol_name("_bOscilloscope")
	.dwattr $C$DW$70, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$70, DW_AT_declaration
	.dwattr $C$DW$70, DW_AT_external

$C$DW$71	.dwtag  DW_TAG_variable
	.dwattr $C$DW$71, DW_AT_name("lastAKI_AD")
	.dwattr $C$DW$71, DW_AT_TI_symbol_name("_lastAKI_AD")
	.dwattr $C$DW$71, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$71, DW_AT_declaration
	.dwattr $C$DW$71, DW_AT_external

	.global	_lastAKI_len
_lastAKI_len:	.usect	".ebss",2,1,1
$C$DW$72	.dwtag  DW_TAG_variable
	.dwattr $C$DW$72, DW_AT_name("lastAKI_len")
	.dwattr $C$DW$72, DW_AT_TI_symbol_name("_lastAKI_len")
	.dwattr $C$DW$72, DW_AT_location[DW_OP_addr _lastAKI_len]
	.dwattr $C$DW$72, DW_AT_type(*$C$DW$T$200)
	.dwattr $C$DW$72, DW_AT_external

	.global	_PenDown_AKIDistance
_PenDown_AKIDistance:	.usect	".ebss",2,1,1
$C$DW$73	.dwtag  DW_TAG_variable
	.dwattr $C$DW$73, DW_AT_name("PenDown_AKIDistance")
	.dwattr $C$DW$73, DW_AT_TI_symbol_name("_PenDown_AKIDistance")
	.dwattr $C$DW$73, DW_AT_location[DW_OP_addr _PenDown_AKIDistance]
	.dwattr $C$DW$73, DW_AT_type(*$C$DW$T$200)
	.dwattr $C$DW$73, DW_AT_external


$C$DW$74	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$74, DW_AT_name("memcpy")
	.dwattr $C$DW$74, DW_AT_TI_symbol_name("_memcpy")
	.dwattr $C$DW$74, DW_AT_type(*$C$DW$T$3)
	.dwattr $C$DW$74, DW_AT_declaration
	.dwattr $C$DW$74, DW_AT_external
$C$DW$75	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$75, DW_AT_type(*$C$DW$T$3)

$C$DW$76	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$76, DW_AT_type(*$C$DW$T$162)

$C$DW$77	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$77, DW_AT_type(*$C$DW$T$163)

	.dwendtag $C$DW$74

	.global	_AKI_Move_Speed
_AKI_Move_Speed:	.usect	".ebss",2,1,1
$C$DW$78	.dwtag  DW_TAG_variable
	.dwattr $C$DW$78, DW_AT_name("AKI_Move_Speed")
	.dwattr $C$DW$78, DW_AT_TI_symbol_name("_AKI_Move_Speed")
	.dwattr $C$DW$78, DW_AT_location[DW_OP_addr _AKI_Move_Speed]
	.dwattr $C$DW$78, DW_AT_type(*$C$DW$T$200)
	.dwattr $C$DW$78, DW_AT_external

	.global	_Aki_Cal_Base_bak1
_Aki_Cal_Base_bak1:	.usect	".ebss",10,1,0
$C$DW$79	.dwtag  DW_TAG_variable
	.dwattr $C$DW$79, DW_AT_name("Aki_Cal_Base_bak1")
	.dwattr $C$DW$79, DW_AT_TI_symbol_name("_Aki_Cal_Base_bak1")
	.dwattr $C$DW$79, DW_AT_location[DW_OP_addr _Aki_Cal_Base_bak1]
	.dwattr $C$DW$79, DW_AT_type(*$C$DW$T$211)
	.dwattr $C$DW$79, DW_AT_external

	.global	_AKI_disp_block
_AKI_disp_block:	.usect	".ebss",10,1,0
$C$DW$80	.dwtag  DW_TAG_variable
	.dwattr $C$DW$80, DW_AT_name("AKI_disp_block")
	.dwattr $C$DW$80, DW_AT_TI_symbol_name("_AKI_disp_block")
	.dwattr $C$DW$80, DW_AT_location[DW_OP_addr _AKI_disp_block]
	.dwattr $C$DW$80, DW_AT_type(*$C$DW$T$211)
	.dwattr $C$DW$80, DW_AT_external

	.global	_Aki_Cal_Base_bak2
_Aki_Cal_Base_bak2:	.usect	".ebss",10,1,0
$C$DW$81	.dwtag  DW_TAG_variable
	.dwattr $C$DW$81, DW_AT_name("Aki_Cal_Base_bak2")
	.dwattr $C$DW$81, DW_AT_TI_symbol_name("_Aki_Cal_Base_bak2")
	.dwattr $C$DW$81, DW_AT_location[DW_OP_addr _Aki_Cal_Base_bak2]
	.dwattr $C$DW$81, DW_AT_type(*$C$DW$T$211)
	.dwattr $C$DW$81, DW_AT_external

$C$DW$82	.dwtag  DW_TAG_variable
	.dwattr $C$DW$82, DW_AT_name("AdcMirror")
	.dwattr $C$DW$82, DW_AT_TI_symbol_name("_AdcMirror")
	.dwattr $C$DW$82, DW_AT_type(*$C$DW$T$144)
	.dwattr $C$DW$82, DW_AT_declaration
	.dwattr $C$DW$82, DW_AT_external

	.global	_DisplayAdcVal
_DisplayAdcVal:	.usect	".ebss",20,1,0
$C$DW$83	.dwtag  DW_TAG_variable
	.dwattr $C$DW$83, DW_AT_name("DisplayAdcVal")
	.dwattr $C$DW$83, DW_AT_TI_symbol_name("_DisplayAdcVal")
	.dwattr $C$DW$83, DW_AT_location[DW_OP_addr _DisplayAdcVal]
	.dwattr $C$DW$83, DW_AT_type(*$C$DW$T$210)
	.dwattr $C$DW$83, DW_AT_external

	.global	_AdcVal
_AdcVal:	.usect	".ebss",22,1,1
$C$DW$84	.dwtag  DW_TAG_variable
	.dwattr $C$DW$84, DW_AT_name("AdcVal")
	.dwattr $C$DW$84, DW_AT_TI_symbol_name("_AdcVal")
	.dwattr $C$DW$84, DW_AT_location[DW_OP_addr _AdcVal]
	.dwattr $C$DW$84, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$84, DW_AT_external

$C$DW$85	.dwtag  DW_TAG_variable
	.dwattr $C$DW$85, DW_AT_name("PieCtrlRegs")
	.dwattr $C$DW$85, DW_AT_TI_symbol_name("_PieCtrlRegs")
	.dwattr $C$DW$85, DW_AT_type(*$C$DW$T$156)
	.dwattr $C$DW$85, DW_AT_declaration
	.dwattr $C$DW$85, DW_AT_external

$C$DW$86	.dwtag  DW_TAG_variable
	.dwattr $C$DW$86, DW_AT_name("AdcRegs")
	.dwattr $C$DW$86, DW_AT_TI_symbol_name("_AdcRegs")
	.dwattr $C$DW$86, DW_AT_type(*$C$DW$T$143)
	.dwattr $C$DW$86, DW_AT_declaration
	.dwattr $C$DW$86, DW_AT_external

$C$DW$87	.dwtag  DW_TAG_variable
	.dwattr $C$DW$87, DW_AT_name("SysCtrlRegs")
	.dwattr $C$DW$87, DW_AT_TI_symbol_name("_SysCtrlRegs")
	.dwattr $C$DW$87, DW_AT_type(*$C$DW$T$157)
	.dwattr $C$DW$87, DW_AT_declaration
	.dwattr $C$DW$87, DW_AT_external

$C$DW$88	.dwtag  DW_TAG_variable
	.dwattr $C$DW$88, DW_AT_name("EPwm5Regs")
	.dwattr $C$DW$88, DW_AT_TI_symbol_name("_EPwm5Regs")
	.dwattr $C$DW$88, DW_AT_type(*$C$DW$T$150)
	.dwattr $C$DW$88, DW_AT_declaration
	.dwattr $C$DW$88, DW_AT_external

$C$DW$89	.dwtag  DW_TAG_variable
	.dwattr $C$DW$89, DW_AT_name("EPwm6Regs")
	.dwattr $C$DW$89, DW_AT_TI_symbol_name("_EPwm6Regs")
	.dwattr $C$DW$89, DW_AT_type(*$C$DW$T$150)
	.dwattr $C$DW$89, DW_AT_declaration
	.dwattr $C$DW$89, DW_AT_external

	.global	_AdcBlock
_AdcBlock:	.usect	"ADC_Block",80,1,0
$C$DW$90	.dwtag  DW_TAG_variable
	.dwattr $C$DW$90, DW_AT_name("AdcBlock")
	.dwattr $C$DW$90, DW_AT_TI_symbol_name("_AdcBlock")
	.dwattr $C$DW$90, DW_AT_location[DW_OP_addr _AdcBlock]
	.dwattr $C$DW$90, DW_AT_type(*$C$DW$T$220)
	.dwattr $C$DW$90, DW_AT_external

;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\opt2000.exe F:/iECHO_LASER_cut/realease/DSP2833x_Adc.if F:/iECHO_LASER_cut/realease/DSP2833x_Adc.opt 
;	C:\ti\ccsv6\tools\compiler\ti-cgt-c2000_15.12.1.LTS\bin\ac2000.exe -@C:\\Users\\mcuma\\AppData\\Local\\Temp\\532082 
	.sect	".text"
	.clink
	.global	_ADCcalibrationDriverInit

$C$DW$91	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$91, DW_AT_name("ADCcalibrationDriverInit")
	.dwattr $C$DW$91, DW_AT_low_pc(_ADCcalibrationDriverInit)
	.dwattr $C$DW$91, DW_AT_high_pc(0x00)
	.dwattr $C$DW$91, DW_AT_TI_symbol_name("_ADCcalibrationDriverInit")
	.dwattr $C$DW$91, DW_AT_external
	.dwattr $C$DW$91, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$91, DW_AT_TI_begin_line(0x33)
	.dwattr $C$DW$91, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$91, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 52,column 1,is_stmt,address _ADCcalibrationDriverInit,isa 0

	.dwfde $C$DW$CIE, _ADCcalibrationDriverInit
;----------------------------------------------------------------------
;  51 | void ADCcalibrationDriverInit()                                        
;  55 | ADC_CALIBRATION_DRIVER_VARS *v = &AdcVal;                              
;  56 | //---------------------------------------------------------------------
;     | -                                                                      
;  57 | // Initialize structure variables:                                     
;  58 | //                                                                     
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ADCcalibrationDriverInit     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ADCcalibrationDriverInit:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AR4   assigned to _v
$C$DW$92	.dwtag  DW_TAG_variable
	.dwattr $C$DW$92, DW_AT_name("v")
	.dwattr $C$DW$92, DW_AT_TI_symbol_name("_v")
	.dwattr $C$DW$92, DW_AT_type(*$C$DW$T$128)
	.dwattr $C$DW$92, DW_AT_location[DW_OP_reg12]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 59,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  59 | v->RefHighChAddr     = (void *)&ADC_REF_HI_CH;                         
;----------------------------------------------------------------------
        MOVL      XAR4,#_AdcVal         ; [CPU_U] |59| 
        MOVL      XAR5,#_AdcBlock+72    ; [CPU_U] |59| 
        MOVL      *+XAR4[0],XAR5        ; [CPU_] |59| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 60,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  60 | v->RefLowChAddr      = (void *)&ADC_REF_LOW_CH;                        
;----------------------------------------------------------------------
        MOVL      XAR5,#_AdcBlock+74    ; [CPU_U] |60| 
        MOVL      *+XAR4[2],XAR5        ; [CPU_] |60| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 61,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  61 | v->Ch0Addr           = (void *)&ADCA0CH0;                              
;----------------------------------------------------------------------
        MOVL      XAR5,#_AdcBlock+70    ; [CPU_U] |61| 
        MOVL      *+XAR4[4],XAR5        ; [CPU_] |61| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 62,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  62 | v->RefHighIdealCount = REF_HIGH_IDEAL_COUNT;                           
;----------------------------------------------------------------------
        MOVB      XAR0,#8               ; [CPU_] |62| 
        MOV       *+XAR4[AR0],#4095     ; [CPU_] |62| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 63,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  63 | v->RefLowIdealCount  = REF_LOW_IDEAL_COUNT;                            
;----------------------------------------------------------------------
        MOVB      XAR0,#9               ; [CPU_] |63| 
        MOV       *+XAR4[AR0],#2048     ; [CPU_] |63| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 64,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  64 | v->Avg_RefLowActualCount  = 0;                                         
;----------------------------------------------------------------------
        MOV       *+XAR4[7],#0          ; [CPU_] |64| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 65,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  65 | v->Avg_RefHighActualCount = 0;                                         
;----------------------------------------------------------------------
        MOV       *+XAR4[6],#0          ; [CPU_] |65| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 66,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  66 | v->CalGain   = 0;                                                      
;----------------------------------------------------------------------
        MOVB      XAR0,#10              ; [CPU_] |66| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |66| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 67,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  67 | v->CalOffset = 0;                                                      
;----------------------------------------------------------------------
        MOVB      XAR0,#11              ; [CPU_] |67| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |67| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 68,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  68 | v->ch0  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#12              ; [CPU_] |68| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |68| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 69,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  69 | v->ch1  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#13              ; [CPU_] |69| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |69| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 70,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  70 | v->ch2  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#14              ; [CPU_] |70| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |70| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 71,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  71 | v->ch3  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#15              ; [CPU_] |71| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |71| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 72,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  72 | v->ch4  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#16              ; [CPU_] |72| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |72| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 73,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  73 | v->ch5  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#17              ; [CPU_] |73| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |73| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 74,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  74 | v->ch6  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#18              ; [CPU_] |74| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |74| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 75,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  75 | v->ch7  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#19              ; [CPU_] |75| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |75| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 76,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  76 | v->ch8  = 0;                                                           
;----------------------------------------------------------------------
        MOVB      XAR0,#20              ; [CPU_] |76| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |76| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 77,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
;  77 | v->ch9  = 0;                                                           
;  78 | //    v->ch10 = 0;                                                     
;  79 | //    v->ch11 = 0;                                                     
;  80 | //    v->ch12 = 0;                                                     
;  81 | //    v->ch13 = 0;                                                     
;  82 | //    v->ch14 = 0;                                                     
;  83 | //    v->ch15 = 0;                                                     
;  85 | //---------------------------------------------------------------------
;     | -                                                                      
;  86 |     // Pre-initialize ADC reference values:                            
;  87 |     //                                                                 
;  88 |     //v->Avg_RefHighActualCount=*(v->RefHighChAddr);                   
;  89 |     //v->Avg_RefLowActualCount=*(v->RefLowChAddr);                     
;----------------------------------------------------------------------
        MOVB      XAR0,#21              ; [CPU_] |77| 
        MOV       *+XAR4[AR0],#0        ; [CPU_] |77| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 90,column 1,is_stmt,isa 0
$C$DW$93	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$93, DW_AT_low_pc(0x00)
	.dwattr $C$DW$93, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$91, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$91, DW_AT_TI_end_line(0x5a)
	.dwattr $C$DW$91, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$91

	.sect	".text"
	.clink
	.global	_InitAdc_iecho

$C$DW$94	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$94, DW_AT_name("InitAdc_iecho")
	.dwattr $C$DW$94, DW_AT_low_pc(_InitAdc_iecho)
	.dwattr $C$DW$94, DW_AT_high_pc(0x00)
	.dwattr $C$DW$94, DW_AT_TI_symbol_name("_InitAdc_iecho")
	.dwattr $C$DW$94, DW_AT_external
	.dwattr $C$DW$94, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$94, DW_AT_TI_begin_line(0x61)
	.dwattr $C$DW$94, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$94, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 98,column 1,is_stmt,address _InitAdc_iecho,isa 0

	.dwfde $C$DW$CIE, _InitAdc_iecho
;----------------------------------------------------------------------
;  97 | void InitAdc_iecho(void)                                               
;  99 | extern void DSP28x_usDelay(Uint32 Count);                              
; 102 | // *IMPORTANT*                                                         
; 103 |     // The ADC_cal function, which  copies the ADC calibration values f
;     | rom TI reserved                                                        
; 104 |     // OTP into the ADCREFSEL and ADCOFFTRIM registers, occurs automati
;     | cally in the                                                           
; 105 |     // Boot ROM. If the boot ROM code is bypassed during the debug proc
;     | ess, the                                                               
; 106 |     // following function MUST be called for the ADC to function accord
;     | ing                                                                    
; 107 |     // to specification. The clocks to the ADC MUST be enabled before c
;     | alling this                                                            
; 108 |     // function.                                                       
; 109 |     // See the device data manual and/or the ADC Reference             
; 110 |     // Manual for more information.                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _InitAdc_iecho                FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_InitAdc_iecho:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 112,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 112 | EALLOW;                                                                
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 113,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 113 | SysCtrlRegs.PCLKCR0.bit.ADCENCLK = 1;                                  
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+12   ; [CPU_U] 
        OR        @_SysCtrlRegs+12,#0x0008 ; [CPU_] |113| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 114,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 114 | ADC_cal();                                                             
;----------------------------------------------------------------------
        SPM       #0                    ; [CPU_] 
$C$DW$95	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$95, DW_AT_low_pc(0x00)
	.dwattr $C$DW$95, DW_AT_name("_ADC_cal")
	.dwattr $C$DW$95, DW_AT_TI_call

        LCR       #_ADC_cal             ; [CPU_] |114| 
        ; call occurs [#_ADC_cal] ; [] |114| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 115,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 115 | EDIS;                                                                  
; 118 | // To powerup the ADC the ADCENCLK bit should be set first to enable   
; 119 | // clocks, followed by powering up the bandgap, reference circuitry, an
;     | d ADC core.                                                            
; 120 | // Before the first conversion is performed a 5ms delay must be observe
;     | d                                                                      
; 121 | // after power up to give all analog circuits time to power up and sett
;     | le                                                                     
; 123 | // Please note that for the delay function below to operate correctly t
;     | he                                                                     
; 124 | // CPU_RATE define statement in the DSP2833x_Examples.h file must      
; 125 | // contain the correct CPU clock period in nanoseconds.                
; 126 | // HSPCLK = 75Mhz                                                      
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 127,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 127 | AdcRegs.ADCTRL3.all = 0x00E0;  // 内部上电, 内部电源, 单路采
;     | 样, Power up bandgap/reference/ADC circuits                           
; 128 |     // bit 15-8      0's:    reserved                                  
; 129 |     // bit 7-6       11:     ADCBGRFDN, reference power, 00=off, 11=on 
; 130 |     // bit 5         1:      ADCPWDN, main ADC power, 0=off, 1=on      
; 131 |     // bit 4-1       0000:   ADCCLKPS, clock prescaler, 0 表示 FCLK=
;     | HSPCLK/(ADCTRL1[7] + 1)                                                
; 132 |     // bit 0         0:      SMODE_SEL, 0=sequential sampling, 1=simult
;     | aneous sampling                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_AdcRegs+24       ; [CPU_U] 
        MOVB      @_AdcRegs+24,#224,UNC ; [CPU_] |127| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 134,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 134 | US_DELAY(ADC_usDELAY);         // Delay before converting ADC channels 
;----------------------------------------------------------------------
        MOVL      XAR4,#149990          ; [CPU_U] |134| 
        SPM       #0                    ; [CPU_] 
        MOVL      ACC,XAR4              ; [CPU_] |134| 
$C$DW$96	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$96, DW_AT_low_pc(0x00)
	.dwattr $C$DW$96, DW_AT_name("_DSP28x_usDelay")
	.dwattr $C$DW$96, DW_AT_TI_call

        LCR       #_DSP28x_usDelay      ; [CPU_] |134| 
        ; call occurs [#_DSP28x_usDelay] ; [] |134| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 135,column 1,is_stmt,isa 0
$C$DW$97	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$97, DW_AT_low_pc(0x00)
	.dwattr $C$DW$97, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$94, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$94, DW_AT_TI_end_line(0x87)
	.dwattr $C$DW$94, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$94

	.sect	".text"
	.clink
	.global	_HRPWM_Config

$C$DW$98	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$98, DW_AT_name("HRPWM_Config")
	.dwattr $C$DW$98, DW_AT_low_pc(_HRPWM_Config)
	.dwattr $C$DW$98, DW_AT_high_pc(0x00)
	.dwattr $C$DW$98, DW_AT_TI_symbol_name("_HRPWM_Config")
	.dwattr $C$DW$98, DW_AT_external
	.dwattr $C$DW$98, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$98, DW_AT_TI_begin_line(0xdb)
	.dwattr $C$DW$98, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$98, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 220,column 1,is_stmt,address _HRPWM_Config,isa 0

	.dwfde $C$DW$CIE, _HRPWM_Config
;----------------------------------------------------------------------
; 219 | void HRPWM_Config()     //InitEPwm  //f =  150M/preciod  测试时使�
;     | � 10K/16 = 625Hz                                                       
; 221 | //---------------------------------------------------------------------
; 222 | //--- Must disable the clock to the ePWM modules if you                
; 223 | //--- want all ePWM modules synchronized.                              
; 224 | //---------------------------------------------------------------------
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _HRPWM_Config                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_HRPWM_Config:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 225,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 225 | EALLOW; //asm(" EALLOW");
;     |  // Enable EALLOW protected register access                            
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 226,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 226 | SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 0;                                 
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+12   ; [CPU_U] 
        AND       @_SysCtrlRegs+12,#0xfffb ; [CPU_] |226| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 227,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 227 | EDIS;   //asm(" EDIS");                                                
; 228 |                                 // Disable EALLOW protected register ac
;     | cess                                                                   
; 229 | //----- EPwm5 ----150K PWM 振动刀 速度 ---------------            
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 230,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 230 | EPwm5Regs.TBCTL.bit.PRDLD               = TB_IMMEDIATE;         // set
;     | Immediate load                                                         
;----------------------------------------------------------------------
        MOVW      DP,#_EPwm5Regs        ; [CPU_U] 
        OR        @_EPwm5Regs,#0x0008   ; [CPU_] |230| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 231,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 231 | EPwm5Regs.TBPRD                                 = PWM_EOT_PERIOD;
;     |          // 150kHz,  period-1;                               // PWM fre
;     | quency = 1 / period                                                    
;----------------------------------------------------------------------
        MOV       @_EPwm5Regs+5,#9999   ; [CPU_] |231| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 232,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 232 | EPwm5Regs.CMPB                                  = 100;  //period / 2;
;     |                      // set duty 50% initially                         
;----------------------------------------------------------------------
        MOVB      @_EPwm5Regs+10,#100,UNC ; [CPU_] |232| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 233,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 233 | EPwm5Regs.TBPHS.all = 0;                                               
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |233| 
        MOVL      @_EPwm5Regs+2,ACC     ; [CPU_] |233| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 234,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 234 | EPwm5Regs.TBCTR = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_EPwm5Regs+4,#0      ; [CPU_] |234| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 236,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 236 | EPwm5Regs.TBCTL.bit.CTRMODE             = TB_COUNT_UP;                 
;----------------------------------------------------------------------
        AND       @_EPwm5Regs,#0xfffc   ; [CPU_] |236| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 237,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 237 | EPwm5Regs.TBCTL.bit.PHSEN                       = TB_DISABLE;
;     |          //                                                            
;----------------------------------------------------------------------
        AND       @_EPwm5Regs,#0xfffb   ; [CPU_] |237| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 238,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 238 | EPwm5Regs.TBCTL.bit.SYNCOSEL            = TB_SYNC_DISABLE;             
;----------------------------------------------------------------------
        OR        @_EPwm5Regs,#0x0030   ; [CPU_] |238| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 239,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 239 | EPwm5Regs.TBCTL.bit.HSPCLKDIV           = TB_DIV1;                     
;----------------------------------------------------------------------
        AND       @_EPwm5Regs,#0xfc7f   ; [CPU_] |239| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 240,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 240 | EPwm5Regs.TBCTL.bit.CLKDIV                      = TB_DIV1;
;     |          // 分 频                                                    
;----------------------------------------------------------------------
        AND       @_EPwm5Regs,#0xe3ff   ; [CPU_] |240| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 242,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 242 | EPwm5Regs.CMPCTL.bit.LOADBMODE          = CC_CTR_ZERO;                 
;----------------------------------------------------------------------
        AND       @_EPwm5Regs+7,#0xfff3 ; [CPU_] |242| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 243,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 243 | EPwm5Regs.CMPCTL.bit.SHDWBMODE          = CC_SHADOW;                   
;----------------------------------------------------------------------
        AND       @_EPwm5Regs+7,#0xffbf ; [CPU_] |243| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 245,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 245 | EPwm5Regs.AQCTLB.bit.ZRO                        = AQ_CLEAR;     //AQ_SE
;     | T;                                                                     
;----------------------------------------------------------------------
        AND       AL,@_EPwm5Regs+12,#0xfffc ; [CPU_] |245| 
        ORB       AL,#0x01              ; [CPU_] |245| 
        MOV       @_EPwm5Regs+12,AL     ; [CPU_] |245| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 246,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 246 | EPwm5Regs.AQCTLB.bit.CBU                        = AQ_SET;       //AQ_CL
;     | EAR;                                                                   
; 249 | //----- EPwm6 ----10kHz  ADC 用-----XIN12 测试验证 频率 值 CN1-
;     | 92----------                                                           
;----------------------------------------------------------------------
        AND       AL,@_EPwm5Regs+12,#0xfcff ; [CPU_] |246| 
        OR        AL,#0x0200            ; [CPU_] |246| 
        MOV       @_EPwm5Regs+12,AL     ; [CPU_] |246| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 250,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 250 | EPwm6Regs.TBCTL.bit.PRDLD       = TB_IMMEDIATE;         // set Immediat
;     | e load                                                                 
;----------------------------------------------------------------------
        MOVW      DP,#_EPwm6Regs        ; [CPU_U] 
        OR        @_EPwm6Regs,#0x0008   ; [CPU_] |250| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 251,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 251 | EPwm6Regs.TBPRD                         = ADC_SAMPLE_PERIOD;
;     |  //15000= 10kHz, Setup period (one off so DMA transfer will be obvious)
;----------------------------------------------------------------------
        MOV       @_EPwm6Regs+5,#29999  ; [CPU_] |251| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 252,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 252 | EPwm6Regs.CMPB                          =  ADC_SAMPLE_PERIOD/3;
;     |  //period / 3;                       // set duty 50% initially         
;----------------------------------------------------------------------
        MOV       @_EPwm6Regs+10,#9999  ; [CPU_] |252| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 253,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 253 | EPwm6Regs.TBPHS.all             = 0;                                   
;----------------------------------------------------------------------
        MOVB      ACC,#0                ; [CPU_] |253| 
        MOVL      @_EPwm6Regs+2,ACC     ; [CPU_] |253| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 254,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 254 | EPwm6Regs.TBCTR                         = 0;                           
;----------------------------------------------------------------------
        MOV       @_EPwm6Regs+4,#0      ; [CPU_] |254| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 255,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 255 | EPwm6Regs.TBCTL.bit.CTRMODE     = TB_COUNT_UP;                         
;----------------------------------------------------------------------
        AND       @_EPwm6Regs,#0xfffc   ; [CPU_] |255| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 256,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 256 | EPwm6Regs.TBCTL.bit.PHSEN               = TB_DISABLE;
;     |  //                                                                    
;----------------------------------------------------------------------
        AND       @_EPwm6Regs,#0xfffb   ; [CPU_] |256| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 257,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 257 | EPwm6Regs.TBCTL.bit.SYNCOSEL    = TB_SYNC_DISABLE;                     
;----------------------------------------------------------------------
        OR        @_EPwm6Regs,#0x0030   ; [CPU_] |257| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 258,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 258 | EPwm6Regs.TBCTL.bit.HSPCLKDIV   = TB_DIV1;                      // 分�
;     | �� 1                                                                   
;----------------------------------------------------------------------
        AND       @_EPwm6Regs,#0xfc7f   ; [CPU_] |258| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 259,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 259 | EPwm6Regs.TBCTL.bit.CLKDIV              = TB_DIV1;
;     |  // 分 频 1                                                          
;----------------------------------------------------------------------
        AND       @_EPwm6Regs,#0xe3ff   ; [CPU_] |259| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 260,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 260 | EPwm6Regs.CMPCTL.bit.LOADBMODE  = CC_CTR_ZERO;                         
;----------------------------------------------------------------------
        AND       @_EPwm6Regs+7,#0xfff3 ; [CPU_] |260| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 261,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 261 | EPwm6Regs.CMPCTL.bit.SHDWBMODE  = CC_SHADOW;                           
;----------------------------------------------------------------------
        AND       @_EPwm6Regs+7,#0xffbf ; [CPU_] |261| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 262,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 262 | EPwm6Regs.AQCTLB.bit.ZRO                = AQ_CLEAR;     //AQ_SET;  // P
;     | WM toggle high/low                                                     
;----------------------------------------------------------------------
        AND       AL,@_EPwm6Regs+12,#0xfffc ; [CPU_] |262| 
        ORB       AL,#0x01              ; [CPU_] |262| 
        MOV       @_EPwm6Regs+12,AL     ; [CPU_] |262| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 263,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 263 | EPwm6Regs.AQCTLB.bit.CBU                = AQ_SET;       //AQ_CLEAR;    
; 266 | //--------SOCA , 允许 产生 10kHz SOCA ADC 转换脉冲 ----------- 
;----------------------------------------------------------------------
        AND       AL,@_EPwm6Regs+12,#0xfcff ; [CPU_] |263| 
        OR        AL,#0x0200            ; [CPU_] |263| 
        MOV       @_EPwm6Regs+12,AL     ; [CPU_] |263| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 267,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 267 | EPwm6Regs.ETPS.all = 0x0100;                    // 1 个周期 启动 A
;     | DC, Configure SOCA  , 100us                                            
; 268 | // bit 15-14     00:     EPWMxSOCB, read-only                          
; 269 | // bit 13-12     00:     SOCBPRD, don't care                           
; 270 | // bit 11-10     00:     EPWMxSOCA, read-only                          
; 271 | // bit 9-8       01:     SOCAPRD, 01 = generate SOCA on first event    
; 272 | // bit 7-4       0000:   reserved                                      
; 273 | // bit 3-2       00:     INTCNT, don't care                            
; 274 | // bit 1-0       00:     INTPRD, don't care                            
; 276 | //--------- 未启动 SOCA to ADC ----------                           
;----------------------------------------------------------------------
        MOV       @_EPwm6Regs+26,#256   ; [CPU_] |267| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 277,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 277 | EPwm6Regs.ETSEL.all = 0x0000;                   // Enable SOCA to ADC 0
;     | x0A00                                                                  
; 278 | // bit 15        0:      SOCBEN, 0 = disable SOCB                      
; 279 | // bit 14-12     000:    SOCBSEL, don't care                           
; 280 | // bit 11        1:      SOCAEN, 1 = enable SOCA                       
; 281 | // bit 10-8      010:    SOCASEL, 010 = SOCA on PRD event              
; 282 | // bit 7-4       0000:   reserved                                      
; 283 | // bit 3         0:      INTEN, 0 = disable interrupt                  
; 284 | // bit 2-0       000:    INTSEL, don't care                            
; 286 | //---------------------------------------------------------------------
; 287 | //--- Enable the clocks to the ePWM module.                            
; 288 | //--- Note: this should be done after all ePWM modules are configured  
; 289 | //--- to ensure synchronization between the ePWM modules.              
; 290 | //---------------------------------------------------------------------
;----------------------------------------------------------------------
        MOV       @_EPwm6Regs+25,#0     ; [CPU_] |277| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 291,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 291 | EALLOW; // asm(" EALLOW");
;     |          // Enable EALLOW protected register access                    
;----------------------------------------------------------------------
 EALLOW
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 292,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 292 | SysCtrlRegs.PCLKCR0.bit.TBCLKSYNC = 1;  // HSPCLK to ePWM modules enabl
;     | ed                                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_SysCtrlRegs+12   ; [CPU_U] 
        OR        @_SysCtrlRegs+12,#0x0004 ; [CPU_] |292| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 293,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 293 | EDIS;   //asm(" EDIS");
;     |  // Disable EALLOW protected register access                           
;----------------------------------------------------------------------
 EDIS
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 294,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$99	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$99, DW_AT_low_pc(0x00)
	.dwattr $C$DW$99, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$98, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$98, DW_AT_TI_end_line(0x126)
	.dwattr $C$DW$98, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$98

	.sect	".text"
	.clink
	.global	_StartAdc

$C$DW$100	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$100, DW_AT_name("StartAdc")
	.dwattr $C$DW$100, DW_AT_low_pc(_StartAdc)
	.dwattr $C$DW$100, DW_AT_high_pc(0x00)
	.dwattr $C$DW$100, DW_AT_TI_symbol_name("_StartAdc")
	.dwattr $C$DW$100, DW_AT_external
	.dwattr $C$DW$100, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$100, DW_AT_TI_begin_line(0x128)
	.dwattr $C$DW$100, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$100, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 297,column 1,is_stmt,address _StartAdc,isa 0

	.dwfde $C$DW$CIE, _StartAdc
;----------------------------------------------------------------------
; 296 | void StartAdc()  // 以 pwm 启动 ADC , 5K                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartAdc                     FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_StartAdc:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 298,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 298 | EPwm6Regs.ETSEL.all = 0x0A00;                   // Enable SOCA to ADC,
;     | 以 PRD 为周期                                                      
; 299 | // bit 15        0:      SOCBEN, 0 = disable SOCB                      
; 300 | // bit 14-12     000:    SOCBSEL, don't care                           
; 301 | // bit 11        1:      SOCAEN, 1 = enable SOCA                       
; 302 | // bit 10-8      010:    SOCASEL, 010 = SOCA on PRD event              
; 303 | // bit 7-4       0000:   reserved                                      
; 304 | // bit 3         0:      INTEN, 0 = disable interrupt                  
; 305 | // bit 2-0       000:    INTSEL, don't care                            
;----------------------------------------------------------------------
        MOVW      DP,#_EPwm6Regs+25     ; [CPU_U] 
        MOV       @_EPwm6Regs+25,#2560  ; [CPU_] |298| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 307,column 1,is_stmt,isa 0
$C$DW$101	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$101, DW_AT_low_pc(0x00)
	.dwattr $C$DW$101, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$100, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$100, DW_AT_TI_end_line(0x133)
	.dwattr $C$DW$100, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$100

	.sect	".text"
	.clink
	.global	_DMACH1Config_ADC

$C$DW$102	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$102, DW_AT_name("DMACH1Config_ADC")
	.dwattr $C$DW$102, DW_AT_low_pc(_DMACH1Config_ADC)
	.dwattr $C$DW$102, DW_AT_high_pc(0x00)
	.dwattr $C$DW$102, DW_AT_TI_symbol_name("_DMACH1Config_ADC")
	.dwattr $C$DW$102, DW_AT_external
	.dwattr $C$DW$102, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$102, DW_AT_TI_begin_line(0x136)
	.dwattr $C$DW$102, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$102, DW_AT_TI_max_frame_size(-8)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 311,column 1,is_stmt,address _DMACH1Config_ADC,isa 0

	.dwfde $C$DW$CIE, _DMACH1Config_ADC
;----------------------------------------------------------------------
; 310 | void DMACH1Config_ADC(void)  // 配置 DMA1 为 ADC 值传送 , 每次
;     | 传送 8 个 16bit                                                     
; 312 | volatile Uint16 *DMADest;                                              
; 313 | volatile Uint16 *DMASource;                                            
; 314 | int i;                                                                 
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _DMACH1Config_ADC             FR SIZE:   6           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            6 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_DMACH1Config_ADC:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -8
;* AR4   assigned to _DMADest
$C$DW$103	.dwtag  DW_TAG_variable
	.dwattr $C$DW$103, DW_AT_name("DMADest")
	.dwattr $C$DW$103, DW_AT_TI_symbol_name("_DMADest")
	.dwattr $C$DW$103, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$103, DW_AT_location[DW_OP_reg12]

;* AR5   assigned to _DMASource
$C$DW$104	.dwtag  DW_TAG_variable
	.dwattr $C$DW$104, DW_AT_name("DMASource")
	.dwattr $C$DW$104, DW_AT_TI_symbol_name("_DMASource")
	.dwattr $C$DW$104, DW_AT_type(*$C$DW$T$166)
	.dwattr $C$DW$104, DW_AT_location[DW_OP_reg14]

;* AR5   assigned to _i
$C$DW$105	.dwtag  DW_TAG_variable
	.dwattr $C$DW$105, DW_AT_name("i")
	.dwattr $C$DW$105, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$105, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$105, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 316,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 316 | for(i=0;i<ADC_BUF_LEN;i++) // ADC 缓冲内存清0                     
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |316| 
        MOV       AL,AR5                ; [CPU_] |316| 
        CMPB      AL,#80                ; [CPU_] |316| 
        B         $C$L2,GEQ             ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
        SETC      SXM                   ; [CPU_] 
$C$L1:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 317,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 317 | AdcBlock[i] = 0;                                                       
; 319 | // Configure DMA Channel                                               
; 320 | DMADest   = &AdcBlock[0];              //Point DMA destination to the b
;     | eginning of the array                                                  
; 321 | DMASource = &AdcMirror.ADCRESULT0;    //Point DMA source to ADC result
;     | register base                                                          
;----------------------------------------------------------------------
        MOVL      XAR4,#_AdcBlock       ; [CPU_U] |317| 
        MOVL      ACC,XAR4              ; [CPU_] |317| 
        ADD       ACC,AR5               ; [CPU_] |317| 
        MOVL      XAR4,ACC              ; [CPU_] |317| 
        MOV       *+XAR4[0],#0          ; [CPU_] |317| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 316,column 24,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |316| 
        MOV       AL,AR5                ; [CPU_] |316| 
        CMPB      AL,#80                ; [CPU_] |316| 
        B         $C$L1,LT              ; [CPU_] |316| 
        ; branchcc occurs ; [] |316| 
$C$L2:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 322,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 322 | DMACH1AddrConfig(DMADest,DMASource);                                   
;----------------------------------------------------------------------
        MOVL      XAR4,#_AdcBlock       ; [CPU_U] |322| 
        MOVL      XAR5,#_AdcMirror      ; [CPU_U] |322| 
$C$DW$106	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$106, DW_AT_low_pc(0x00)
	.dwattr $C$DW$106, DW_AT_name("_DMACH1AddrConfig")
	.dwattr $C$DW$106, DW_AT_TI_call

        LCR       #_DMACH1AddrConfig    ; [CPU_] |322| 
        ; call occurs [#_DMACH1AddrConfig] ; [] |322| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 323,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 323 | DMACH1BurstConfig(9,1,1); // burst 是 10 个(0~9) 16bit,每个 burst
;     | srcaddr+=1, desaddr+=1, 一个 burst 一个 触发                     
;----------------------------------------------------------------------
        MOVB      AL,#9                 ; [CPU_] |323| 
        MOVB      XAR4,#1               ; [CPU_] |323| 
        MOVB      AH,#1                 ; [CPU_] |323| 
$C$DW$107	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$107, DW_AT_low_pc(0x00)
	.dwattr $C$DW$107, DW_AT_name("_DMACH1BurstConfig")
	.dwattr $C$DW$107, DW_AT_TI_call

        LCR       #_DMACH1BurstConfig   ; [CPU_] |323| 
        ; call occurs [#_DMACH1BurstConfig] ; [] |323| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 324,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 324 | DMACH1TransferConfig(5,1,1); // 6 个 burst 产生中断 , 每次 srcad
;     | dr+=1  desaddr+=1, local_DINTCH1_ISR                                   
;----------------------------------------------------------------------
        MOVB      AL,#5                 ; [CPU_] |324| 
        MOVB      XAR4,#1               ; [CPU_] |324| 
        MOVB      AH,#1                 ; [CPU_] |324| 
$C$DW$108	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$108, DW_AT_low_pc(0x00)
	.dwattr $C$DW$108, DW_AT_name("_DMACH1TransferConfig")
	.dwattr $C$DW$108, DW_AT_TI_call

        LCR       #_DMACH1TransferConfig ; [CPU_] |324| 
        ; call occurs [#_DMACH1TransferConfig] ; [] |324| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 325,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 325 | DMACH1WrapConfig(0,0,5,0);  //  每 1 burst ,srcaddr_beg 源  地址回
;     | 启始点.                                                             
; 326 |                                                         //  每 6 burst
;     |  ,desaddr_beg 目标地址回启始点.                                
; 327 | // 采用 DMA_SEQ1INT 触发, 允许中断, 非单脉冲, 连续, 禁�
;     | �同步,源同步,禁止溢出中断, 16 位数,尾 CPU 中断, CPU 中
;     | 断允许 .                                                            
; 328 | // 非: 一个脉冲只传送 burst的字节数, 下一次需另一次�
;     | ��发, 表 示 每个 burst 需要 一次 触发动作                 
; 329 | // 单脉冲: 一个脉冲   传送 burst * Transfer 的字节数      
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |325| 
        MOVB      XAR4,#5               ; [CPU_] |325| 
        MOVB      XAR5,#0               ; [CPU_] |325| 
        MOVB      AH,#0                 ; [CPU_] |325| 
$C$DW$109	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$109, DW_AT_low_pc(0x00)
	.dwattr $C$DW$109, DW_AT_name("_DMACH1WrapConfig")
	.dwattr $C$DW$109, DW_AT_TI_call

        LCR       #_DMACH1WrapConfig    ; [CPU_] |325| 
        ; call occurs [#_DMACH1WrapConfig] ; [] |325| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 330,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 330 | DMACH1ModeConfig(DMA_SEQ1INT,PERINT_ENABLE,ONESHOT_DISABLE,CONT_ENABLE,
;     | SYNC_DISABLE,SYNC_SRC,OVRFLOW_DISABLE,SIXTEEN_BIT,CHINT_END,CHINT_ENABL
;     | E);                                                                    
; 331 | // 以下 用于 验证 AD 采样 频率 , DMACH1Transfer tsize 次后�
;     | ��断                                                                  
; 332 | //PieCtrlRegs.PIEIER7.bit.INTx1 = 1;       //  不需要 中断  For te
;     | st       //  Enable DMA CH1 interrupt in PIE                           
; 334 | //---- start DMA -----------                                           
;----------------------------------------------------------------------
        MOV       *-SP[1],#0            ; [CPU_] |330| 
        MOV       *-SP[2],#0            ; [CPU_] |330| 
        MOVB      AL,#1                 ; [CPU_] |330| 
        MOVB      XAR4,#0               ; [CPU_] |330| 
        MOVB      XAR5,#1               ; [CPU_] |330| 
        MOVB      AH,#1                 ; [CPU_] |330| 
        MOV       *-SP[3],#0            ; [CPU_] |330| 
        MOV       *-SP[4],#0            ; [CPU_] |330| 
        MOVB      *-SP[5],#1,UNC        ; [CPU_] |330| 
        MOVB      *-SP[6],#1,UNC        ; [CPU_] |330| 
$C$DW$110	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$110, DW_AT_low_pc(0x00)
	.dwattr $C$DW$110, DW_AT_name("_DMACH1ModeConfig")
	.dwattr $C$DW$110, DW_AT_TI_call

        LCR       #_DMACH1ModeConfig    ; [CPU_] |330| 
        ; call occurs [#_DMACH1ModeConfig] ; [] |330| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 335,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 335 | StartDMACH1();          // 启动 DMA                                  
;----------------------------------------------------------------------
$C$DW$111	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$111, DW_AT_low_pc(0x00)
	.dwattr $C$DW$111, DW_AT_name("_StartDMACH1")
	.dwattr $C$DW$111, DW_AT_TI_call

        LCR       #_StartDMACH1         ; [CPU_] |335| 
        ; call occurs [#_StartDMACH1] ; [] |335| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 337,column 1,is_stmt,isa 0
        SUBB      SP,#6                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$112	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$112, DW_AT_low_pc(0x00)
	.dwattr $C$DW$112, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$102, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$102, DW_AT_TI_end_line(0x151)
	.dwattr $C$DW$102, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$102

	.sect	".text"
	.clink
	.global	_ConfigAdc

$C$DW$113	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$113, DW_AT_name("ConfigAdc")
	.dwattr $C$DW$113, DW_AT_low_pc(_ConfigAdc)
	.dwattr $C$DW$113, DW_AT_high_pc(0x00)
	.dwattr $C$DW$113, DW_AT_TI_symbol_name("_ConfigAdc")
	.dwattr $C$DW$113, DW_AT_external
	.dwattr $C$DW$113, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$113, DW_AT_TI_begin_line(0x154)
	.dwattr $C$DW$113, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$113, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 341,column 1,is_stmt,address _ConfigAdc,isa 0

	.dwfde $C$DW$CIE, _ConfigAdc
;----------------------------------------------------------------------
; 340 | void ConfigAdc(void)  // 配置 AD 采样                              
; 342 | //--- Select the ADC reference------                                   
; 343 | //AdcRegs.ADCREFSEL.bit.REF_SEL = 0;    // 0=internal, 1=external, 上�
;     | ��时 为 0 , 不需要设置                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ConfigAdc                    FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_ConfigAdc:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 345,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 345 | AdcRegs.ADCMAXCONV.all = 0x0007;             //              // 一次
;     | 8 路 , 共 16 个                                                     
;----------------------------------------------------------------------
        MOVW      DP,#_AdcRegs+2        ; [CPU_U] 
        MOVB      @_AdcRegs+2,#7,UNC    ; [CPU_] |345| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 346,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 346 | AdcRegs.ADCCHSELSEQ1.bit.CONV00 = 0;                 // ADCINA0/B0     
;----------------------------------------------------------------------
        AND       @_AdcRegs+3,#0xfff0   ; [CPU_] |346| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 347,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 347 | AdcRegs.ADCCHSELSEQ1.bit.CONV01 = 1;                 // ADCINA1/B1     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+3,#0xff0f ; [CPU_] |347| 
        ORB       AL,#0x10              ; [CPU_] |347| 
        MOV       @_AdcRegs+3,AL        ; [CPU_] |347| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 348,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 348 | AdcRegs.ADCCHSELSEQ1.bit.CONV02 = 2;                 // ADCINA2/B2     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+3,#0xf0ff ; [CPU_] |348| 
        OR        AL,#0x0200            ; [CPU_] |348| 
        MOV       @_AdcRegs+3,AL        ; [CPU_] |348| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 349,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 349 | AdcRegs.ADCCHSELSEQ1.bit.CONV03 = 3;                 // ADCINA3/B3     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+3,#0x0fff ; [CPU_] |349| 
        OR        AL,#0x3000            ; [CPU_] |349| 
        MOV       @_AdcRegs+3,AL        ; [CPU_] |349| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 350,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 350 | AdcRegs.ADCCHSELSEQ2.bit.CONV04 = 4;                 // ADCINA4/B4     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+4,#0xfff0 ; [CPU_] |350| 
        ORB       AL,#0x04              ; [CPU_] |350| 
        MOV       @_AdcRegs+4,AL        ; [CPU_] |350| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 351,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 351 | AdcRegs.ADCCHSELSEQ2.bit.CONV05 = 5;                 // ADCINA5/B5     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+4,#0xff0f ; [CPU_] |351| 
        ORB       AL,#0x50              ; [CPU_] |351| 
        MOV       @_AdcRegs+4,AL        ; [CPU_] |351| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 352,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 352 | AdcRegs.ADCCHSELSEQ2.bit.CONV06 = 6;                 // ADCINA6/B6     
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+4,#0xf0ff ; [CPU_] |352| 
        OR        AL,#0x0600            ; [CPU_] |352| 
        MOV       @_AdcRegs+4,AL        ; [CPU_] |352| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 353,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 353 | AdcRegs.ADCCHSELSEQ2.bit.CONV07 = 7;                 // ADCINA7/B7     
; 354 | // 由于是 双路 采样, 级联方式, 所以 SEQ3,SEQ4 不需要   
; 355 | //AdcRegs.ADCCHSELSEQ3.bit.CONV08 = 0;                       // ADCINA0
;     | /B0                                                                    
; 356 | //AdcRegs.ADCCHSELSEQ3.bit.CONV09 = 1;                       // ADCINA1
;     | /B1                                                                    
; 357 | //AdcRegs.ADCCHSELSEQ3.bit.CONV10 = 2;                       // ADCINA2
;     | /B2                                                                    
; 358 | //AdcRegs.ADCCHSELSEQ3.bit.CONV11 = 3;                       // ADCINA3
;     | /B3                                                                    
; 359 | //AdcRegs.ADCCHSELSEQ4.bit.CONV12 = 0;                       // ADCINA0
;     | /B0                                                                    
; 360 | //AdcRegs.ADCCHSELSEQ4.bit.CONV13 = 1;                       // ADCINA1
;     | /B1                                                                    
; 361 | //AdcRegs.ADCCHSELSEQ4.bit.CONV14 = 2;                       // ADCINA2
;     | /B2                                                                    
; 362 | //AdcRegs.ADCCHSELSEQ4.bit.CONV15 = 3;                       // ADCINA3
;     | /B3                                                                    
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+4,#0x0fff ; [CPU_] |353| 
        OR        AL,#0x7000            ; [CPU_] |353| 
        MOV       @_AdcRegs+4,AL        ; [CPU_] |353| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 364,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 364 | AdcRegs.ADCTRL2.bit.EPWM_SOCA_SEQ1 = 1;              // Enable ADC to a
;     | ccept ePWM_SOCA trigger                                                
;----------------------------------------------------------------------
        OR        @_AdcRegs+1,#0x0100   ; [CPU_] |364| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 367,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 367 | AdcRegs.ADCTRL3.bit.ADCCLKPS = 1;  // 采样频率: ADCLK = HSPCLK/(2*(
;     | ADCTRL1.CPS + 1))  =75/2(1+1) = 18.75Mhz                               
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs+24,#0xffe1 ; [CPU_] |367| 
        ORB       AL,#0x02              ; [CPU_] |367| 
        MOV       @_AdcRegs+24,AL       ; [CPU_] |367| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 368,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 368 | AdcRegs.ADCTRL1.bit.CPS = 1;        // CPS =ADCTRL1[7],  FCLK= HSPCLK/(
;     | ADCTRL1[7] + 1)                                                        
;----------------------------------------------------------------------
        OR        @_AdcRegs,#0x0080     ; [CPU_] |368| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 369,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 369 | AdcRegs.ADCTRL1.bit.ACQ_PS = 10;     // 每次采样的时间宽度 10 
;----------------------------------------------------------------------
        AND       AL,@_AdcRegs,#0xf0ff  ; [CPU_] |369| 
        OR        AL,#0x0a00            ; [CPU_] |369| 
        MOV       @_AdcRegs,AL          ; [CPU_] |369| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 370,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 370 | AdcRegs.ADCTRL3.bit.SMODE_SEL = 1;   // 同 时 采样                 
;----------------------------------------------------------------------
        OR        @_AdcRegs+24,#0x0001  ; [CPU_] |370| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 371,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 371 | AdcRegs.ADCTRL1.bit.SEQ_CASC = 1;    // SMODE_SEL=1 同时采样, 级�
;     | �   0 Non-Cascaded Mode                                                
;----------------------------------------------------------------------
        OR        @_AdcRegs,#0x0010     ; [CPU_] |371| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 372,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 372 | AdcRegs.ADCTRL1.bit.CONT_RUN = 0;     // 连续 Setup continuous run   
;----------------------------------------------------------------------
        AND       @_AdcRegs,#0xffbf     ; [CPU_] |372| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 373,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 373 | AdcRegs.ADCTRL1.bit.SEQ_OVRD = 0;     // 需复位, Disable Sequencer o
;     | verride feature, 每次 转换都从 首开始                         
;----------------------------------------------------------------------
        AND       @_AdcRegs,#0xffdf     ; [CPU_] |373| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 376,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 376 | AdcRegs.ADCTRL2.bit.RST_SEQ1 = 1;            // 是否 影响设置    
;----------------------------------------------------------------------
        OR        @_AdcRegs+1,#0x4000   ; [CPU_] |376| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 377,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 377 | AdcRegs.ADCST.bit.INT_SEQ1_CLR = 1;          // Clear interrupt flag   
;----------------------------------------------------------------------
        OR        @_AdcRegs+25,#0x0010  ; [CPU_] |377| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 378,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 378 | AdcRegs.ADCTRL2.bit.INT_ENA_SEQ1 = 1;        // Enable SEQ1 interrupt  
;----------------------------------------------------------------------
        OR        @_AdcRegs+1,#0x0800   ; [CPU_] |378| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 380,column 1,is_stmt,isa 0
$C$DW$114	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$114, DW_AT_low_pc(0x00)
	.dwattr $C$DW$114, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$113, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$113, DW_AT_TI_end_line(0x17c)
	.dwattr $C$DW$113, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$113

	.sect	".text"
	.clink
	.global	_PWMandADC_Config

$C$DW$115	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$115, DW_AT_name("PWMandADC_Config")
	.dwattr $C$DW$115, DW_AT_low_pc(_PWMandADC_Config)
	.dwattr $C$DW$115, DW_AT_high_pc(0x00)
	.dwattr $C$DW$115, DW_AT_TI_symbol_name("_PWMandADC_Config")
	.dwattr $C$DW$115, DW_AT_external
	.dwattr $C$DW$115, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$115, DW_AT_TI_begin_line(0x17e)
	.dwattr $C$DW$115, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$115, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 383,column 1,is_stmt,address _PWMandADC_Config,isa 0

	.dwfde $C$DW$CIE, _PWMandADC_Config
;----------------------------------------------------------------------
; 382 | void PWMandADC_Config() // 配置 GLK_PWM, ADC, DMA1 for Adc           
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _PWMandADC_Config             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_PWMandADC_Config:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 384,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 384 | HRPWM_Config();         // 配置 GLK_PWM=150K, pwm6=10k for SOC, 未�
;     | �动                                                                   
;----------------------------------------------------------------------
$C$DW$116	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$116, DW_AT_low_pc(0x00)
	.dwattr $C$DW$116, DW_AT_name("_HRPWM_Config")
	.dwattr $C$DW$116, DW_AT_TI_call

        LCR       #_HRPWM_Config        ; [CPU_] |384| 
        ; call occurs [#_HRPWM_Config] ; [] |384| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 385,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 385 | DMACH1Config_ADC();     // 配置 DMA1 为 ADC 值传送 并启动, 每
;     | 次 传送 8 个 16bit                                                 
;----------------------------------------------------------------------
$C$DW$117	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$117, DW_AT_low_pc(0x00)
	.dwattr $C$DW$117, DW_AT_name("_DMACH1Config_ADC")
	.dwattr $C$DW$117, DW_AT_TI_call

        LCR       #_DMACH1Config_ADC    ; [CPU_] |385| 
        ; call occurs [#_DMACH1Config_ADC] ; [] |385| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 386,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 386 | ConfigAdc();            // 配置 ADC , 接收 EPWM_SOCA_SEQ1 的触发
;     |  方式 , 采样频 率,                                               
;----------------------------------------------------------------------
$C$DW$118	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$118, DW_AT_low_pc(0x00)
	.dwattr $C$DW$118, DW_AT_name("_ConfigAdc")
	.dwattr $C$DW$118, DW_AT_TI_call

        LCR       #_ConfigAdc           ; [CPU_] |386| 
        ; call occurs [#_ConfigAdc] ; [] |386| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 387,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 387 | StartAdc();                     // 启动 ADC                          
;----------------------------------------------------------------------
$C$DW$119	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$119, DW_AT_low_pc(0x00)
	.dwattr $C$DW$119, DW_AT_name("_StartAdc")
	.dwattr $C$DW$119, DW_AT_TI_call

        LCR       #_StartAdc            ; [CPU_] |387| 
        ; call occurs [#_StartAdc] ; [] |387| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 388,column 1,is_stmt,isa 0
$C$DW$120	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$120, DW_AT_low_pc(0x00)
	.dwattr $C$DW$120, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$115, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$115, DW_AT_TI_end_line(0x184)
	.dwattr $C$DW$115, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$115

	.sect	".text"
	.clink
	.global	_ADC_calculate

$C$DW$121	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$121, DW_AT_name("ADC_calculate")
	.dwattr $C$DW$121, DW_AT_low_pc(_ADC_calculate)
	.dwattr $C$DW$121, DW_AT_high_pc(0x00)
	.dwattr $C$DW$121, DW_AT_TI_symbol_name("_ADC_calculate")
	.dwattr $C$DW$121, DW_AT_external
	.dwattr $C$DW$121, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$121, DW_AT_TI_begin_line(0x18c)
	.dwattr $C$DW$121, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$121, DW_AT_TI_max_frame_size(-6)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 397,column 1,is_stmt,address _ADC_calculate,isa 0

	.dwfde $C$DW$CIE, _ADC_calculate
;----------------------------------------------------------------------
; 396 | void ADC_calculate()  // Only in  interrupt                            
; 398 | int i;                                                                 
; 399 | volatile U16 *pAdc,*px,*lastpAdc;                                      
; 400 | volatile U16 maxval,minval,Adcsum,thisval;                             
; 401 | F32 tmp;                                                               
; 402 | // A0,A1,A2,A3,A4. A0=ki, A1,A2为 校正,A3,A4 为板的 版本号    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _ADC_calculate                FR SIZE:   4           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  4 Auto,  0 SOE     *
;***************************************************************

_ADC_calculate:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -6
;* AL    assigned to $O$S1
;* AL    assigned to $O$S2
;* AL    assigned to $O$S3
;* AL    assigned to $O$S4
;* AL    assigned to $O$S5
;* AL    assigned to $O$S6
;* AL    assigned to $O$S7
;* AL    assigned to $O$S8
;* AL    assigned to $O$S9
;* AL    assigned to $O$S10
;* AR5   assigned to _i
$C$DW$122	.dwtag  DW_TAG_variable
	.dwattr $C$DW$122, DW_AT_name("i")
	.dwattr $C$DW$122, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$122, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$122, DW_AT_location[DW_OP_reg14]

;* AR6   assigned to _pAdc
$C$DW$123	.dwtag  DW_TAG_variable
	.dwattr $C$DW$123, DW_AT_name("pAdc")
	.dwattr $C$DW$123, DW_AT_TI_symbol_name("_pAdc")
	.dwattr $C$DW$123, DW_AT_type(*$C$DW$T$221)
	.dwattr $C$DW$123, DW_AT_location[DW_OP_reg16]

;* AR4   assigned to _px
$C$DW$124	.dwtag  DW_TAG_variable
	.dwattr $C$DW$124, DW_AT_name("px")
	.dwattr $C$DW$124, DW_AT_TI_symbol_name("_px")
	.dwattr $C$DW$124, DW_AT_type(*$C$DW$T$221)
	.dwattr $C$DW$124, DW_AT_location[DW_OP_reg12]

;* AR7   assigned to _lastpAdc
$C$DW$125	.dwtag  DW_TAG_variable
	.dwattr $C$DW$125, DW_AT_name("lastpAdc")
	.dwattr $C$DW$125, DW_AT_TI_symbol_name("_lastpAdc")
	.dwattr $C$DW$125, DW_AT_type(*$C$DW$T$221)
	.dwattr $C$DW$125, DW_AT_location[DW_OP_reg18]

;* R3HL  assigned to _tmp
$C$DW$126	.dwtag  DW_TAG_variable
	.dwattr $C$DW$126, DW_AT_name("tmp")
	.dwattr $C$DW$126, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$126, DW_AT_type(*$C$DW$T$229)
	.dwattr $C$DW$126, DW_AT_location[DW_OP_regx 0x37]

$C$DW$127	.dwtag  DW_TAG_variable
	.dwattr $C$DW$127, DW_AT_name("maxval")
	.dwattr $C$DW$127, DW_AT_TI_symbol_name("_maxval")
	.dwattr $C$DW$127, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$127, DW_AT_location[DW_OP_breg20 -1]

$C$DW$128	.dwtag  DW_TAG_variable
	.dwattr $C$DW$128, DW_AT_name("minval")
	.dwattr $C$DW$128, DW_AT_TI_symbol_name("_minval")
	.dwattr $C$DW$128, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$128, DW_AT_location[DW_OP_breg20 -2]

$C$DW$129	.dwtag  DW_TAG_variable
	.dwattr $C$DW$129, DW_AT_name("Adcsum")
	.dwattr $C$DW$129, DW_AT_TI_symbol_name("_Adcsum")
	.dwattr $C$DW$129, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$129, DW_AT_location[DW_OP_breg20 -3]

$C$DW$130	.dwtag  DW_TAG_variable
	.dwattr $C$DW$130, DW_AT_name("thisval")
	.dwattr $C$DW$130, DW_AT_TI_symbol_name("_thisval")
	.dwattr $C$DW$130, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$130, DW_AT_location[DW_OP_breg20 -4]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 404,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 404 | memcpy((void *)&LASTADCVAL,(const void *)&ADCA0CH0,10); // 写入 上�
;     | � 值                                                                  
;----------------------------------------------------------------------
        MOVL      XAR5,#_AdcBlock+70    ; [CPU_U] |404| 
        MOVB      ACC,#10               ; [CPU_] |404| 
        MOVL      XAR4,#_AdcBlock+60    ; [CPU_U] |404| 
$C$DW$131	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$131, DW_AT_low_pc(0x00)
	.dwattr $C$DW$131, DW_AT_name("_memcpy")
	.dwattr $C$DW$131, DW_AT_TI_call

        LCR       #_memcpy              ; [CPU_] |404| 
        ; call occurs [#_memcpy] ; [] |404| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 405,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 405 | lastpAdc = &LASTADCVAL;                                                
;----------------------------------------------------------------------
        MOVL      XAR7,#_AdcBlock+60    ; [CPU_U] |405| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 406,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 406 | pAdc = &ADCA0CH0;                                                      
;----------------------------------------------------------------------
        MOVL      XAR6,#_AdcBlock+70    ; [CPU_U] |406| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 407,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 407 | for(i=0;i<10;i++)                                                      
; 408 | {       // 1,3,5,7,9---为 B-ADC -----                                 
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |407| 
        MOV       AL,AR5                ; [CPU_] |407| 
        CMPB      AL,#10                ; [CPU_] |407| 
        B         $C$L26,GEQ            ; [CPU_] |407| 
        ; branchcc occurs ; [] |407| 
        SETC      SXM                   ; [CPU_] 
$C$L3:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 410,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 410 | px = &AdcBlock[i];                                                     
; 411 | //-------index 1 ---单：-A---双：B-----                            
;----------------------------------------------------------------------
        MOVL      XAR4,#_AdcBlock       ; [CPU_U] |410| 
        MOVL      ACC,XAR4              ; [CPU_] |410| 
        ADD       ACC,AR5               ; [CPU_] |410| 
        MOVL      XAR4,ACC              ; [CPU_] |410| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 412,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 412 | maxval = *px;   //AdcBlock[rowx]; // 取首 ADC                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |412| 
        MOV       *-SP[1],AL            ; [CPU_] |412| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 413,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 413 | minval = *px;   //AdcBlock[rowx]; // 取首 ADC                        
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |413| 
        MOV       *-SP[2],AL            ; [CPU_] |413| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 414,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 414 | Adcsum = *px;   px += 10; //AdcBlock[rowx++]; // point to rowx+1       
; 415 | //------index 2 ------------                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |414| 
        MOV       *-SP[3],AL            ; [CPU_] |414| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 416,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 416 | maxval = max(maxval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        ADDB      XAR4,#10              ; [CPU_] |416| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |416| 
        CMP       AL,*-SP[1]            ; [CPU_] |416| 
        B         $C$L4,LO              ; [CPU_] |416| 
        ; branchcc occurs ; [] |416| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |416| 
        B         $C$L5,UNC             ; [CPU_] |416| 
        ; branch occurs ; [] |416| 
$C$L4:    
        MOV       AL,*-SP[1]            ; [CPU_] |416| 
$C$L5:    
        MOV       *-SP[1],AL            ; [CPU_] |416| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 417,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 417 | minval = min(minval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |417| 
        CMP       AL,*-SP[2]            ; [CPU_] |417| 
        B         $C$L6,HI              ; [CPU_] |417| 
        ; branchcc occurs ; [] |417| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |417| 
        B         $C$L7,UNC             ; [CPU_] |417| 
        ; branch occurs ; [] |417| 
$C$L6:    
        MOV       AL,*-SP[2]            ; [CPU_] |417| 
$C$L7:    
        MOV       *-SP[2],AL            ; [CPU_] |417| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 418,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 418 | Adcsum += *px;  px += 10;       //AdcBlock[rowx++];                    
; 419 | //------index 3 ------------                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |418| 
        ADD       *-SP[3],AL            ; [CPU_] |418| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 420,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 420 | maxval = max(maxval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        ADDB      XAR4,#10              ; [CPU_] |420| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |420| 
        CMP       AL,*-SP[1]            ; [CPU_] |420| 
        B         $C$L8,LO              ; [CPU_] |420| 
        ; branchcc occurs ; [] |420| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |420| 
        B         $C$L9,UNC             ; [CPU_] |420| 
        ; branch occurs ; [] |420| 
$C$L8:    
        MOV       AL,*-SP[1]            ; [CPU_] |420| 
$C$L9:    
        MOV       *-SP[1],AL            ; [CPU_] |420| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 421,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 421 | minval = min(minval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |421| 
        CMP       AL,*-SP[2]            ; [CPU_] |421| 
        B         $C$L10,HI             ; [CPU_] |421| 
        ; branchcc occurs ; [] |421| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |421| 
        B         $C$L11,UNC            ; [CPU_] |421| 
        ; branch occurs ; [] |421| 
$C$L10:    
        MOV       AL,*-SP[2]            ; [CPU_] |421| 
$C$L11:    
        MOV       *-SP[2],AL            ; [CPU_] |421| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 422,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 422 | Adcsum += *px;  px += 10;       //AdcBlock[rowx++];                    
; 423 | //------index 4 ------------                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |422| 
        ADD       *-SP[3],AL            ; [CPU_] |422| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 424,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 424 | maxval = max(maxval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        ADDB      XAR4,#10              ; [CPU_] |424| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |424| 
        CMP       AL,*-SP[1]            ; [CPU_] |424| 
        B         $C$L12,LO             ; [CPU_] |424| 
        ; branchcc occurs ; [] |424| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |424| 
        B         $C$L13,UNC            ; [CPU_] |424| 
        ; branch occurs ; [] |424| 
$C$L12:    
        MOV       AL,*-SP[1]            ; [CPU_] |424| 
$C$L13:    
        MOV       *-SP[1],AL            ; [CPU_] |424| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 425,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 425 | minval = min(minval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |425| 
        CMP       AL,*-SP[2]            ; [CPU_] |425| 
        B         $C$L14,HI             ; [CPU_] |425| 
        ; branchcc occurs ; [] |425| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |425| 
        B         $C$L15,UNC            ; [CPU_] |425| 
        ; branch occurs ; [] |425| 
$C$L14:    
        MOV       AL,*-SP[2]            ; [CPU_] |425| 
$C$L15:    
        MOV       *-SP[2],AL            ; [CPU_] |425| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 426,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 426 | Adcsum += *px;  px += 10;       //AdcBlock[rowx++];                    
; 427 | //------index 5 ------------                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |426| 
        ADD       *-SP[3],AL            ; [CPU_] |426| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 428,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 428 | maxval = max(maxval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        ADDB      XAR4,#10              ; [CPU_] |428| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |428| 
        CMP       AL,*-SP[1]            ; [CPU_] |428| 
        B         $C$L16,LO             ; [CPU_] |428| 
        ; branchcc occurs ; [] |428| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |428| 
        B         $C$L17,UNC            ; [CPU_] |428| 
        ; branch occurs ; [] |428| 
$C$L16:    
        MOV       AL,*-SP[1]            ; [CPU_] |428| 
$C$L17:    
        MOV       *-SP[1],AL            ; [CPU_] |428| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 429,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 429 | minval = min(minval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |429| 
        CMP       AL,*-SP[2]            ; [CPU_] |429| 
        B         $C$L18,HI             ; [CPU_] |429| 
        ; branchcc occurs ; [] |429| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |429| 
        B         $C$L19,UNC            ; [CPU_] |429| 
        ; branch occurs ; [] |429| 
$C$L18:    
        MOV       AL,*-SP[2]            ; [CPU_] |429| 
$C$L19:    
        MOV       *-SP[2],AL            ; [CPU_] |429| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 430,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 430 | Adcsum += *px;  px += 10;       //AdcBlock[rowx++];                    
; 431 | //------index 6 ------------                                           
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |430| 
        ADD       *-SP[3],AL            ; [CPU_] |430| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 432,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 432 | maxval = max(maxval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        ADDB      XAR4,#10              ; [CPU_] |432| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |432| 
        CMP       AL,*-SP[1]            ; [CPU_] |432| 
        B         $C$L20,LO             ; [CPU_] |432| 
        ; branchcc occurs ; [] |432| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |432| 
        B         $C$L21,UNC            ; [CPU_] |432| 
        ; branch occurs ; [] |432| 
$C$L20:    
        MOV       AL,*-SP[1]            ; [CPU_] |432| 
$C$L21:    
        MOV       *-SP[1],AL            ; [CPU_] |432| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 433,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 433 | minval = min(minval,*px); //AdcBlock[rowx]                             
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |433| 
        CMP       AL,*-SP[2]            ; [CPU_] |433| 
        B         $C$L22,HI             ; [CPU_] |433| 
        ; branchcc occurs ; [] |433| 
        MOV       AL,*+XAR4[0]          ; [CPU_] |433| 
        B         $C$L23,UNC            ; [CPU_] |433| 
        ; branch occurs ; [] |433| 
$C$L22:    
        MOV       AL,*-SP[2]            ; [CPU_] |433| 
$C$L23:    
        MOV       *-SP[2],AL            ; [CPU_] |433| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 434,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 434 | Adcsum += *px;  px += 10;       //AdcBlock[rowx++];                    
; 436 | //----- calculate val -----------                                      
;----------------------------------------------------------------------
        MOV       AL,*+XAR4[0]          ; [CPU_] |434| 
        ADD       *-SP[3],AL            ; [CPU_] |434| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 437,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 437 | Adcsum -= maxval;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[1]            ; [CPU_] |437| 
        SUB       *-SP[3],AL            ; [CPU_] |437| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 438,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 438 | Adcsum -= minval;                                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[2]            ; [CPU_] |438| 
        SUB       *-SP[3],AL            ; [CPU_] |438| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 439,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 439 | if(bAdcPreInd && (pAdc !=&ADC_REF_HI_CH) && (pAdc != &ADC_REF_LOW_CH) )
;     | { // 已初始始 lastpAdc, 需 (last * 23 + this)/24                  
; 440 |         //ESTOP0;                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_bAdcPreInd       ; [CPU_U] 
        MOV       AL,@_bAdcPreInd       ; [CPU_] |439| 
        B         $C$L24,EQ             ; [CPU_] |439| 
        ; branchcc occurs ; [] |439| 
        MOVL      XAR4,#_AdcBlock+72    ; [CPU_U] |439| 
        MOVL      ACC,XAR4              ; [CPU_] |439| 
        CMPL      ACC,XAR6              ; [CPU_] |439| 
        B         $C$L24,EQ             ; [CPU_] |439| 
        ; branchcc occurs ; [] |439| 
        MOVL      XAR4,#_AdcBlock+74    ; [CPU_U] |439| 
        MOVL      ACC,XAR4              ; [CPU_] |439| 
        CMPL      ACC,XAR6              ; [CPU_] |439| 
        B         $C$L24,EQ             ; [CPU_] |439| 
        ; branchcc occurs ; [] |439| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 441,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 441 | thisval = (Adcsum>>2);  // 本次 this AD值, A0  Adcsum/4.0           
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |441| 
        LSR       AL,2                  ; [CPU_] |441| 
        MOV       *-SP[4],AL            ; [CPU_] |441| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 442,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 442 | tmp = *lastpAdc;                                                       
; 443 | tmp *= 1;                                                              
;----------------------------------------------------------------------
        UI16TOF32 R3H,*+XAR7[0]         ; [CPU_] |442| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 444,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 444 | tmp += thisval;                                                        
;----------------------------------------------------------------------
        UI16TOF32 R2H,*-SP[4]           ; [CPU_] |444| 
        NOP       ; [CPU_] 
        ADDF32    R3H,R3H,R2H           ; [CPU_] |444| 
        NOP       ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 445,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 445 | tmp /= 2;                                                              
; 446 | tmp += 0.5;//4舍5入                                                  
;----------------------------------------------------------------------
        MPYF32    R0H,R3H,#16128        ; [CPU_] |445| 
        NOP       ; [CPU_] 
        ADDF32    R3H,R0H,#16128        ; [CPU_] |445| 
        NOP       ; [CPU_] 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 447,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 447 | *pAdc = tmp;    // 取整                                              
;----------------------------------------------------------------------
        F32TOUI16 R0H,R3H               ; [CPU_] |447| 
        NOP       ; [CPU_] 
        NOP       ; [CPU_] 
        MOV32     ACC,R0H               ; [CPU_] |447| 
        MOV       *+XAR6[0],AL          ; [CPU_] |447| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 448,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 448 | }else{  //首次 值                                                   
;----------------------------------------------------------------------
        B         $C$L25,UNC            ; [CPU_] |448| 
        ; branch occurs ; [] |448| 
$C$L24:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 449,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 449 | Adcsum += 2;    //4舍5入                                             
;----------------------------------------------------------------------
        ADD       *-SP[3],#2            ; [CPU_] |449| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 450,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 450 | *pAdc = (Adcsum>>2);  // 除以 4                                      
;----------------------------------------------------------------------
        MOV       AL,*-SP[3]            ; [CPU_] |450| 
        LSR       AL,2                  ; [CPU_] |450| 
        MOV       *+XAR6[0],AL          ; [CPU_] |450| 
$C$L25:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 452,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 452 | pAdc++; lastpAdc++;                                                    
;----------------------------------------------------------------------
        ADDB      XAR6,#1               ; [CPU_] |452| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 452,column 11,is_stmt,isa 0
;----------------------------------------------------------------------
; 454 | //--------------初始化 参考电压ADC， 只需初始化一次-----
;     | -------------------------------                                        
; 455 |     // Pre-initialize ADC reference values:                            
;----------------------------------------------------------------------
        ADDB      XAR7,#1               ; [CPU_] |452| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 407,column 15,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |407| 
        MOV       AL,AR5                ; [CPU_] |407| 
        CMPB      AL,#10                ; [CPU_] |407| 
        B         $C$L3,LT              ; [CPU_] |407| 
        ; branchcc occurs ; [] |407| 
$C$L26:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 456,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 456 | if(!bAdcPreInd){  // ADCcalibrationDriverUpdate 需用到， 初始后�
;     | ��以减少误差                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_bAdcPreInd       ; [CPU_U] 
        MOV       AL,@_bAdcPreInd       ; [CPU_] |456| 
        B         $C$L27,NEQ            ; [CPU_] |456| 
        ; branchcc occurs ; [] |456| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 457,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 457 | AdcVal.Avg_RefHighActualCount=*(AdcVal.RefHighChAddr);                 
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal           ; [CPU_U] 
        MOVL      XAR7,@_AdcVal         ; [CPU_] |457| 
        MOV       AL,*XAR7              ; [CPU_] |457| 
        MOV       @_AdcVal+6,AL         ; [CPU_] |457| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 458,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 458 | AdcVal.Avg_RefLowActualCount=*(AdcVal.RefLowChAddr);                   
; 461 | //--------- 校正 ADC 值 ---------------------                       
;----------------------------------------------------------------------
        MOVL      XAR7,@_AdcVal+2       ; [CPU_] |458| 
        MOV       AL,*XAR7              ; [CPU_] |458| 
        MOV       @_AdcVal+7,AL         ; [CPU_] |458| 
$C$L27:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 462,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 462 | ADCcalibrationDriverUpdate(&AdcVal); //Only in  interrupt              
;----------------------------------------------------------------------
        MOVL      XAR4,#_AdcVal         ; [CPU_U] |462| 
$C$DW$132	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$132, DW_AT_low_pc(0x00)
	.dwattr $C$DW$132, DW_AT_name("_ADCcalibrationDriverUpdate")
	.dwattr $C$DW$132, DW_AT_TI_call

        LCR       #_ADCcalibrationDriverUpdate ; [CPU_] |462| 
        ; call occurs [#_ADCcalibrationDriverUpdate] ; [] |462| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 463,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 463 | if(AdcVal.ch0 > 0x7FFF ) AdcVal.ch0 = 0;  //KAI. #define ADCA0CH0 AdcBl
;     | ock[70]                          // ada0  KAI                          
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        CMP       @_AdcVal+12,#32767    ; [CPU_] |463| 
        B         $C$L28,LOS            ; [CPU_] |463| 
        ; branchcc occurs ; [] |463| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 463,column 27,is_stmt,isa 0
        MOV       @_AdcVal+12,#0        ; [CPU_] |463| 
$C$L28:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 464,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 464 | if(AdcVal.ch1 > 0x7FFF ) AdcVal.ch1 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+13,#32767    ; [CPU_] |464| 
        B         $C$L29,LOS            ; [CPU_] |464| 
        ; branchcc occurs ; [] |464| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 464,column 27,is_stmt,isa 0
        MOV       @_AdcVal+13,#0        ; [CPU_] |464| 
$C$L29:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 465,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 465 | if(AdcVal.ch2 > 0x7FFF ) AdcVal.ch2 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+14,#32767    ; [CPU_] |465| 
        B         $C$L30,LOS            ; [CPU_] |465| 
        ; branchcc occurs ; [] |465| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 465,column 27,is_stmt,isa 0
        MOV       @_AdcVal+14,#0        ; [CPU_] |465| 
$C$L30:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 466,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 466 | if(AdcVal.ch3 > 0x7FFF ) AdcVal.ch3 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+15,#32767    ; [CPU_] |466| 
        B         $C$L31,LOS            ; [CPU_] |466| 
        ; branchcc occurs ; [] |466| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 466,column 27,is_stmt,isa 0
        MOV       @_AdcVal+15,#0        ; [CPU_] |466| 
$C$L31:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 467,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 467 | if(AdcVal.ch4 > 0x7FFF ) AdcVal.ch4 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+16,#32767    ; [CPU_] |467| 
        B         $C$L32,LOS            ; [CPU_] |467| 
        ; branchcc occurs ; [] |467| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 467,column 27,is_stmt,isa 0
        MOV       @_AdcVal+16,#0        ; [CPU_] |467| 
$C$L32:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 468,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 468 | if(AdcVal.ch5 > 0x7FFF ) AdcVal.ch5 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+17,#32767    ; [CPU_] |468| 
        B         $C$L33,LOS            ; [CPU_] |468| 
        ; branchcc occurs ; [] |468| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 468,column 27,is_stmt,isa 0
        MOV       @_AdcVal+17,#0        ; [CPU_] |468| 
$C$L33:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 469,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 469 | if(AdcVal.ch6 > 0x7FFF ) AdcVal.ch6 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+18,#32767    ; [CPU_] |469| 
        B         $C$L34,LOS            ; [CPU_] |469| 
        ; branchcc occurs ; [] |469| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 469,column 27,is_stmt,isa 0
        MOV       @_AdcVal+18,#0        ; [CPU_] |469| 
$C$L34:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 470,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 470 | if(AdcVal.ch7 > 0x7FFF ) AdcVal.ch7 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+19,#32767    ; [CPU_] |470| 
        B         $C$L35,LOS            ; [CPU_] |470| 
        ; branchcc occurs ; [] |470| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 470,column 27,is_stmt,isa 0
        MOV       @_AdcVal+19,#0        ; [CPU_] |470| 
$C$L35:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 471,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 471 | if(AdcVal.ch8 > 0x7FFF ) AdcVal.ch8 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+20,#32767    ; [CPU_] |471| 
        B         $C$L36,LOS            ; [CPU_] |471| 
        ; branchcc occurs ; [] |471| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 471,column 27,is_stmt,isa 0
        MOV       @_AdcVal+20,#0        ; [CPU_] |471| 
$C$L36:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 472,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 472 | if(AdcVal.ch9 > 0x7FFF ) AdcVal.ch9 = 0;                               
;----------------------------------------------------------------------
        CMP       @_AdcVal+21,#32767    ; [CPU_] |472| 
        B         $C$L37,LOS            ; [CPU_] |472| 
        ; branchcc occurs ; [] |472| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 472,column 27,is_stmt,isa 0
;----------------------------------------------------------------------
; 473 | //---------                                                            
;----------------------------------------------------------------------
        MOV       @_AdcVal+21,#0        ; [CPU_] |472| 
$C$L37:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 474,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 474 | if(!bAdcPreInd){  // 计算 Base_Aki用                                
;----------------------------------------------------------------------
        MOVW      DP,#_bAdcPreInd       ; [CPU_U] 
        MOV       AL,@_bAdcPreInd       ; [CPU_] |474| 
        B         $C$L38,NEQ            ; [CPU_] |474| 
        ; branchcc occurs ; [] |474| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 475,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 475 | bAdcPreInd = 1;                                                        
; 476 | //Max_Aki = AdcVal.ch0;                                                
; 477 | //Min_Aki = AdcVal.ch0;                                                
; 479 | //else{                                                                
; 480 | //      Max_Aki =  max(Max_Aki,AdcVal.ch0);                            
; 481 | //      Min_Aki =  min(Min_Aki,AdcVal.ch0);                            
; 482 | //}                                                                    
;----------------------------------------------------------------------
        MOVB      @_bAdcPreInd,#1,UNC   ; [CPU_] |475| 
$C$L38:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 483,column 1,is_stmt,isa 0
        SUBB      SP,#4                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$133	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$133, DW_AT_low_pc(0x00)
	.dwattr $C$DW$133, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$121, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$121, DW_AT_TI_end_line(0x1e3)
	.dwattr $C$DW$121, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$121

	.sect	".text"
	.clink
	.global	_StartAkiBaseChk

$C$DW$134	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$134, DW_AT_name("StartAkiBaseChk")
	.dwattr $C$DW$134, DW_AT_low_pc(_StartAkiBaseChk)
	.dwattr $C$DW$134, DW_AT_high_pc(0x00)
	.dwattr $C$DW$134, DW_AT_TI_symbol_name("_StartAkiBaseChk")
	.dwattr $C$DW$134, DW_AT_external
	.dwattr $C$DW$134, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$134, DW_AT_TI_begin_line(0x1ef)
	.dwattr $C$DW$134, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$134, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 496,column 1,is_stmt,address _StartAkiBaseChk,isa 0

	.dwfde $C$DW$CIE, _StartAkiBaseChk
$C$DW$135	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$135, DW_AT_name("bFast")
	.dwattr $C$DW$135, DW_AT_TI_symbol_name("_bFast")
	.dwattr $C$DW$135, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$135, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 495 | void StartAkiBaseChk(int bFast) //启动基准计算  times 一个 1 �
;     | �示 200ms, 最大 10                                                  
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _StartAkiBaseChk              FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  2 SOE     *
;***************************************************************

_StartAkiBaseChk:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        MOVL      *SP++,XAR1            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 7, 2
	.dwcfi	cfa_offset, -4
;* AR1   assigned to _bFast
$C$DW$136	.dwtag  DW_TAG_variable
	.dwattr $C$DW$136, DW_AT_name("bFast")
	.dwattr $C$DW$136, DW_AT_TI_symbol_name("_bFast")
	.dwattr $C$DW$136, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$136, DW_AT_location[DW_OP_reg6]

;----------------------------------------------------------------------
; 497 | CPU_SR_ALLOC();                                                        
;----------------------------------------------------------------------
        MOVZ      AR1,AL                ; [CPU_] |496| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 499,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 499 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$137	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$137, DW_AT_low_pc(0x00)
	.dwattr $C$DW$137, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$137, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |499| 
        ; call occurs [#_CPU_SR_Save] ; [] |499| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 501,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 501 | Base_Aki        = AdcVal.ch0;                                          
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AH,@_AdcVal+12        ; [CPU_] |501| 
        MOVW      DP,#_Base_Aki         ; [CPU_U] 
        MOV       @_Base_Aki,AH         ; [CPU_] |501| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 502,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 502 | last_Aki_10ms =  AdcVal.ch0;                                           
;----------------------------------------------------------------------
        MOV       @_last_Aki_10ms,AH    ; [CPU_] |502| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 503,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 503 | ADC_Time = 0;                                                          
;----------------------------------------------------------------------
        MOV       @_ADC_Time,#0         ; [CPU_] |503| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 504,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 504 | dtAdc_Aki_10ms = 0;                                                    
;----------------------------------------------------------------------
        MOV       @_dtAdc_Aki_10ms,#0   ; [CPU_] |504| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 505,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 505 | lastZcomSum = 0;                                                       
;----------------------------------------------------------------------
        MOV       @_lastZcomSum,#0      ; [CPU_] |505| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 506,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 506 | lastdtpls_10ms = 0;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_lastdtpls_10ms   ; [CPU_U] 
        MOV       @_lastdtpls_10ms,#0   ; [CPU_] |506| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 507,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 507 | bAKISet = 0;                                                           
;----------------------------------------------------------------------
        MOVW      DP,#_bAKISet          ; [CPU_U] 
        MOV       @_bAKISet,#0          ; [CPU_] |507| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 508,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 508 | BaseAkiCal_cnt1 = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_BaseAkiCal_cnt1,#0  ; [CPU_] |508| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 509,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 509 | BaseAkiCal_cnt2 = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_BaseAkiCal_cnt2,#0  ; [CPU_] |509| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 510,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 510 | bCalBase_Aki = 1;       // 启动基准计算                          
;----------------------------------------------------------------------
        MOVB      @_bCalBase_Aki,#1,UNC ; [CPU_] |510| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 511,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 511 | bFastBase = bFast;      // 慢速 2s 平均                            
;----------------------------------------------------------------------
        MOV       @_bFastBase,AR1       ; [CPU_] |511| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 513,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 513 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$138	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$138, DW_AT_low_pc(0x00)
	.dwattr $C$DW$138, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$138, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |513| 
        ; call occurs [#_CPU_SR_Restore] ; [] |513| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 514,column 1,is_stmt,isa 0
        MOVL      XAR1,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -2
	.dwcfi	restore_reg, 7
$C$DW$139	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$139, DW_AT_low_pc(0x00)
	.dwattr $C$DW$139, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$134, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$134, DW_AT_TI_end_line(0x202)
	.dwattr $C$DW$134, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$134

	.sect	".text"
	.clink
	.global	_GetdtAki_val

$C$DW$140	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$140, DW_AT_name("GetdtAki_val")
	.dwattr $C$DW$140, DW_AT_low_pc(_GetdtAki_val)
	.dwattr $C$DW$140, DW_AT_high_pc(0x00)
	.dwattr $C$DW$140, DW_AT_TI_symbol_name("_GetdtAki_val")
	.dwattr $C$DW$140, DW_AT_external
	.dwattr $C$DW$140, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$140, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$140, DW_AT_TI_begin_line(0x227)
	.dwattr $C$DW$140, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$140, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 552,column 1,is_stmt,address _GetdtAki_val,isa 0

	.dwfde $C$DW$CIE, _GetdtAki_val
;----------------------------------------------------------------------
; 551 | int GetdtAki_val()                                                     
; 553 | int dtval;                                                             
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetdtAki_val                 FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetdtAki_val:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 555,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 555 | dtval = AdcVal.ch0 - Base_Aki;                                         
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AL,@_AdcVal+12        ; [CPU_] |555| 
        MOVW      DP,#_Base_Aki         ; [CPU_U] 
        SUB       AL,@_Base_Aki         ; [CPU_] |555| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 556,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 556 | return dtval;                                                          
;----------------------------------------------------------------------
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 557,column 1,is_stmt,isa 0
$C$DW$141	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$141, DW_AT_low_pc(0x00)
	.dwattr $C$DW$141, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$140, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$140, DW_AT_TI_end_line(0x22d)
	.dwattr $C$DW$140, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$140

	.sect	".text"
	.clink
	.global	_GetAki_val

$C$DW$142	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$142, DW_AT_name("GetAki_val")
	.dwattr $C$DW$142, DW_AT_low_pc(_GetAki_val)
	.dwattr $C$DW$142, DW_AT_high_pc(0x00)
	.dwattr $C$DW$142, DW_AT_TI_symbol_name("_GetAki_val")
	.dwattr $C$DW$142, DW_AT_external
	.dwattr $C$DW$142, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$142, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$142, DW_AT_TI_begin_line(0x22f)
	.dwattr $C$DW$142, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$142, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 560,column 1,is_stmt,address _GetAki_val,isa 0

	.dwfde $C$DW$CIE, _GetAki_val
;----------------------------------------------------------------------
; 559 | int GetAki_val()                                                       
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _GetAki_val                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_GetAki_val:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 561,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 561 | return AdcVal.ch0 ;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AL,@_AdcVal+12        ; [CPU_] |561| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 562,column 1,is_stmt,isa 0
$C$DW$143	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$143, DW_AT_low_pc(0x00)
	.dwattr $C$DW$143, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$142, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$142, DW_AT_TI_end_line(0x232)
	.dwattr $C$DW$142, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$142

	.sect	".text"
	.clink
	.global	_SetBase_Aki_Direct

$C$DW$144	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$144, DW_AT_name("SetBase_Aki_Direct")
	.dwattr $C$DW$144, DW_AT_low_pc(_SetBase_Aki_Direct)
	.dwattr $C$DW$144, DW_AT_high_pc(0x00)
	.dwattr $C$DW$144, DW_AT_TI_symbol_name("_SetBase_Aki_Direct")
	.dwattr $C$DW$144, DW_AT_external
	.dwattr $C$DW$144, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$144, DW_AT_TI_begin_line(0x234)
	.dwattr $C$DW$144, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$144, DW_AT_TI_max_frame_size(-26)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 565,column 1,is_stmt,address _SetBase_Aki_Direct,isa 0

	.dwfde $C$DW$CIE, _SetBase_Aki_Direct
;----------------------------------------------------------------------
; 564 | void SetBase_Aki_Direct()                                              
; 566 | CPU_SR_ALLOC();                                                        
; 567 | char strx[20];                                                         
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _SetBase_Aki_Direct           FR SIZE:  24           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            3 Parameter, 20 Auto,  0 SOE     *
;***************************************************************

_SetBase_Aki_Direct:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -26
$C$DW$145	.dwtag  DW_TAG_variable
	.dwattr $C$DW$145, DW_AT_name("strx")
	.dwattr $C$DW$145, DW_AT_TI_symbol_name("_strx")
	.dwattr $C$DW$145, DW_AT_type(*$C$DW$T$230)
	.dwattr $C$DW$145, DW_AT_location[DW_OP_breg20 -23]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 568,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 568 | DisableInterrupt;                                                      
;----------------------------------------------------------------------
$C$DW$146	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$146, DW_AT_low_pc(0x00)
	.dwattr $C$DW$146, DW_AT_name("_CPU_SR_Save")
	.dwattr $C$DW$146, DW_AT_TI_call

        LCR       #_CPU_SR_Save         ; [CPU_] |568| 
        ; call occurs [#_CPU_SR_Save] ; [] |568| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 569,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 569 | Base_Aki = AdcVal.ch0 ; // (Max_Aki +  Min_Aki)/2.0;                   
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AH,@_AdcVal+12        ; [CPU_] |569| 
        MOVW      DP,#_Base_Aki         ; [CPU_U] 
        MOV       @_Base_Aki,AH         ; [CPU_] |569| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 570,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 570 | last_Aki_10ms =  AdcVal.ch0;                                           
;----------------------------------------------------------------------
        MOV       @_last_Aki_10ms,AH    ; [CPU_] |570| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 571,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 571 | lastZcomSum = 0;                                                       
;----------------------------------------------------------------------
        MOV       @_lastZcomSum,#0      ; [CPU_] |571| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 572,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 572 | lastdtpls_10ms = 0;                                                    
;----------------------------------------------------------------------
        MOVW      DP,#_lastdtpls_10ms   ; [CPU_U] 
        MOV       @_lastdtpls_10ms,#0   ; [CPU_] |572| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 573,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 573 | ADC_Time = 0;                                                          
;----------------------------------------------------------------------
        MOVW      DP,#_ADC_Time         ; [CPU_U] 
        MOV       @_ADC_Time,#0         ; [CPU_] |573| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 574,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 574 | dtAdc_Aki_10ms = 0;                                                    
;----------------------------------------------------------------------
        MOV       @_dtAdc_Aki_10ms,#0   ; [CPU_] |574| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 575,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 575 | bAKISet = 0;                                                           
;----------------------------------------------------------------------
        MOV       @_bAKISet,#0          ; [CPU_] |575| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 576,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 576 | lastAKI_AD = 0;                                                        
;----------------------------------------------------------------------
        MOVW      DP,#_lastAKI_AD       ; [CPU_U] 
        MOV       @_lastAKI_AD,#0       ; [CPU_] |576| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 577,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 577 | EnableInterrupt;                                                       
;----------------------------------------------------------------------
$C$DW$147	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$147, DW_AT_low_pc(0x00)
	.dwattr $C$DW$147, DW_AT_name("_CPU_SR_Restore")
	.dwattr $C$DW$147, DW_AT_TI_call

        LCR       #_CPU_SR_Restore      ; [CPU_] |577| 
        ; call occurs [#_CPU_SR_Restore] ; [] |577| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 578,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 578 | sprintf(strx," Base_Aki:%hd, ",Base_Aki);                              
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |578| 
        MOVW      DP,#_Base_Aki         ; [CPU_U] 
        MOVL      XAR5,#$C$FSL1         ; [CPU_U] |578| 
        MOV       AL,@_Base_Aki         ; [CPU_] |578| 
        SUBB      XAR4,#23              ; [CPU_U] |578| 
        MOVL      *-SP[2],XAR5          ; [CPU_] |578| 
        MOVZ      AR4,AR4               ; [CPU_] |578| 
        MOV       *-SP[3],AL            ; [CPU_] |578| 
$C$DW$148	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$148, DW_AT_low_pc(0x00)
	.dwattr $C$DW$148, DW_AT_name("_sprintf")
	.dwattr $C$DW$148, DW_AT_TI_call

        LCR       #_sprintf             ; [CPU_] |578| 
        ; call occurs [#_sprintf] ; [] |578| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 579,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 579 | printf(strx);                                                          
;----------------------------------------------------------------------
        MOVZ      AR4,SP                ; [CPU_] |579| 
        SUBB      XAR4,#23              ; [CPU_U] |579| 
        MOVZ      AR4,AR4               ; [CPU_] |579| 
$C$DW$149	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$149, DW_AT_low_pc(0x00)
	.dwattr $C$DW$149, DW_AT_name("_printf")
	.dwattr $C$DW$149, DW_AT_TI_call

        LCR       #_printf              ; [CPU_] |579| 
        ; call occurs [#_printf] ; [] |579| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 582,column 1,is_stmt,isa 0
        SUBB      SP,#24                ; [CPU_U] 
	.dwcfi	cfa_offset, -2
$C$DW$150	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$150, DW_AT_low_pc(0x00)
	.dwattr $C$DW$150, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$144, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$144, DW_AT_TI_end_line(0x246)
	.dwattr $C$DW$144, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$144

	.sect	".text"
	.clink
	.global	_AKI_Data_Display

$C$DW$151	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$151, DW_AT_name("AKI_Data_Display")
	.dwattr $C$DW$151, DW_AT_low_pc(_AKI_Data_Display)
	.dwattr $C$DW$151, DW_AT_high_pc(0x00)
	.dwattr $C$DW$151, DW_AT_TI_symbol_name("_AKI_Data_Display")
	.dwattr $C$DW$151, DW_AT_external
	.dwattr $C$DW$151, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$151, DW_AT_TI_begin_line(0x24b)
	.dwattr $C$DW$151, DW_AT_TI_begin_column(0x06)
	.dwattr $C$DW$151, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 588,column 1,is_stmt,address _AKI_Data_Display,isa 0

	.dwfde $C$DW$CIE, _AKI_Data_Display
;----------------------------------------------------------------------
; 587 | void AKI_Data_Display( void )                                          
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _AKI_Data_Display             FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_AKI_Data_Display:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 589,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 589 | SendCoorToScia_KAI();                                                  
;----------------------------------------------------------------------
$C$DW$152	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$152, DW_AT_low_pc(0x00)
	.dwattr $C$DW$152, DW_AT_name("_SendCoorToScia_KAI")
	.dwattr $C$DW$152, DW_AT_TI_call

        LCR       #_SendCoorToScia_KAI  ; [CPU_] |589| 
        ; call occurs [#_SendCoorToScia_KAI] ; [] |589| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 590,column 1,is_stmt,isa 0
$C$DW$153	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$153, DW_AT_low_pc(0x00)
	.dwattr $C$DW$153, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$151, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$151, DW_AT_TI_end_line(0x24e)
	.dwattr $C$DW$151, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$151

	.sect	".text"
	.clink
	.global	_CalAverage

$C$DW$154	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$154, DW_AT_name("CalAverage")
	.dwattr $C$DW$154, DW_AT_low_pc(_CalAverage)
	.dwattr $C$DW$154, DW_AT_high_pc(0x00)
	.dwattr $C$DW$154, DW_AT_TI_symbol_name("_CalAverage")
	.dwattr $C$DW$154, DW_AT_external
	.dwattr $C$DW$154, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$154, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$154, DW_AT_TI_begin_line(0x251)
	.dwattr $C$DW$154, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$154, DW_AT_TI_max_frame_size(-4)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 594,column 1,is_stmt,address _CalAverage,isa 0

	.dwfde $C$DW$CIE, _CalAverage
$C$DW$155	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$155, DW_AT_name("pData")
	.dwattr $C$DW$155, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$155, DW_AT_type(*$C$DW$T$203)
	.dwattr $C$DW$155, DW_AT_location[DW_OP_reg12]

$C$DW$156	.dwtag  DW_TAG_formal_parameter
	.dwattr $C$DW$156, DW_AT_name("cnt")
	.dwattr $C$DW$156, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$156, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$156, DW_AT_location[DW_OP_reg0]

;----------------------------------------------------------------------
; 593 | int CalAverage(int *pData,int cnt)         // 计算 平均值 cnt <=2
;     | 则出错                                                              
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _CalAverage                   FR SIZE:   2           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_CalAverage:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -4
;* AR4   assigned to _pData
$C$DW$157	.dwtag  DW_TAG_variable
	.dwattr $C$DW$157, DW_AT_name("pData")
	.dwattr $C$DW$157, DW_AT_TI_symbol_name("_pData")
	.dwattr $C$DW$157, DW_AT_type(*$C$DW$T$203)
	.dwattr $C$DW$157, DW_AT_location[DW_OP_reg12]

;* PH    assigned to _cnt
$C$DW$158	.dwtag  DW_TAG_variable
	.dwattr $C$DW$158, DW_AT_name("cnt")
	.dwattr $C$DW$158, DW_AT_TI_symbol_name("_cnt")
	.dwattr $C$DW$158, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$158, DW_AT_location[DW_OP_reg3]

;* AR0   assigned to _tmp
$C$DW$159	.dwtag  DW_TAG_variable
	.dwattr $C$DW$159, DW_AT_name("tmp")
	.dwattr $C$DW$159, DW_AT_TI_symbol_name("_tmp")
	.dwattr $C$DW$159, DW_AT_type(*$C$DW$T$227)
	.dwattr $C$DW$159, DW_AT_location[DW_OP_reg4]

;* AL    assigned to _nRet
$C$DW$160	.dwtag  DW_TAG_variable
	.dwattr $C$DW$160, DW_AT_name("nRet")
	.dwattr $C$DW$160, DW_AT_TI_symbol_name("_nRet")
	.dwattr $C$DW$160, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$160, DW_AT_location[DW_OP_reg0]

;* PL    assigned to _maxval
$C$DW$161	.dwtag  DW_TAG_variable
	.dwattr $C$DW$161, DW_AT_name("maxval")
	.dwattr $C$DW$161, DW_AT_TI_symbol_name("_maxval")
	.dwattr $C$DW$161, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$161, DW_AT_location[DW_OP_reg2]

;* AR7   assigned to _minval
$C$DW$162	.dwtag  DW_TAG_variable
	.dwattr $C$DW$162, DW_AT_name("minval")
	.dwattr $C$DW$162, DW_AT_TI_symbol_name("_minval")
	.dwattr $C$DW$162, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$162, DW_AT_location[DW_OP_reg18]

;* AR6   assigned to _i
$C$DW$163	.dwtag  DW_TAG_variable
	.dwattr $C$DW$163, DW_AT_name("i")
	.dwattr $C$DW$163, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$163, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$163, DW_AT_location[DW_OP_reg16]

;----------------------------------------------------------------------
; 595 | I32 tmp;                                                               
; 596 | int nRet;                                                              
; 597 | int maxval,minval;                                                     
; 598 | int i;                                                                 
;----------------------------------------------------------------------
        MOV       PH,AL                 ; [CPU_] |594| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 600,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 600 | if(cnt <= 2)    { ESTOP0; return pData[0];}                            
;----------------------------------------------------------------------
        CMPB      AL,#2                 ; [CPU_] |600| 
        B         $C$L39,GT             ; [CPU_] |600| 
        ; branchcc occurs ; [] |600| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 600,column 18,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 600,column 26,is_stmt,isa 0
        MOV       AL,*+XAR4[0]          ; [CPU_] |600| 
        B         $C$L42,UNC            ; [CPU_] |600| 
        ; branch occurs ; [] |600| 
$C$L39:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 601,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 601 | tmp = maxval = minval = pData[0];                                      
;----------------------------------------------------------------------
        MOVZ      AR7,*+XAR4[0]         ; [CPU_] |601| 
        SETC      SXM                   ; [CPU_] 
        MOV       PL,AR7                ; [CPU_] |601| 
        MOV       AL,PL                 ; [CPU_] |601| 
        MOV       ACC,AL                ; [CPU_] |601| 
        MOVL      XAR0,ACC              ; [CPU_] |601| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 602,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 602 | for(i=1;i<cnt;i++){                                                    
;----------------------------------------------------------------------
        MOVB      XAR6,#1               ; [CPU_] |602| 
        MOV       AL,PH                 ; [CPU_] |602| 
        CMP       AL,AR6                ; [CPU_] |602| 
        B         $C$L41,LEQ            ; [CPU_] |602| 
        ; branchcc occurs ; [] |602| 
        SETC      SXM                   ; [CPU_] 
$C$L40:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 603,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 603 | maxval = max(maxval,pData[i]);                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |603| 
        ADD       ACC,AR6               ; [CPU_] |603| 
        MOVL      XAR5,ACC              ; [CPU_] |603| 
        MOV       AL,PL                 ; [CPU_] |603| 
        MAX       AL,*+XAR5[0]          ; [CPU_] |603| 
        MOV       PL,AL                 ; [CPU_] |603| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 604,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 604 | minval = min(minval,pData[i]);                                         
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |604| 
        ADD       ACC,AR6               ; [CPU_] |604| 
        MOVL      XAR5,ACC              ; [CPU_] |604| 
        MOV       AL,AR7                ; [CPU_] |604| 
        MIN       AL,*+XAR5[0]          ; [CPU_] |604| 
        MOVZ      AR7,AL                ; [CPU_] |604| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 605,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 605 | tmp += pData[i];                                                       
;----------------------------------------------------------------------
        MOVL      ACC,XAR4              ; [CPU_] |605| 
        ADD       ACC,AR6               ; [CPU_] |605| 
        MOVL      XAR5,ACC              ; [CPU_] |605| 
        MOVL      ACC,XAR0              ; [CPU_] |605| 
        ADD       ACC,*+XAR5[0]         ; [CPU_] |605| 
        MOVL      XAR0,ACC              ; [CPU_] |605| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 602,column 10,is_stmt,isa 0
        ADDB      XAR6,#1               ; [CPU_] |602| 
        MOV       AL,PH                 ; [CPU_] |602| 
        CMP       AL,AR6                ; [CPU_] |602| 
        B         $C$L40,GT             ; [CPU_] |602| 
        ; branchcc occurs ; [] |602| 
$C$L41:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 607,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 607 | tmp -= maxval;                                                         
; 608 | tmp -= minval;                                                         
; 609 | tmp /= (cnt-2);                                                        
;----------------------------------------------------------------------
        ADDB      AL,#-2                ; [CPU_] |607| 
        MOV       ACC,AL                ; [CPU_] |607| 
        MOVL      *-SP[2],ACC           ; [CPU_] |607| 
        MOV       AL,PL                 ; [CPU_] |607| 
        MOV       ACC,AL                ; [CPU_] |607| 
        SUBL      XAR0,ACC              ; [CPU_] |607| 
        MOV       AL,AR7                ; [CPU_] |607| 
        MOV       ACC,AL                ; [CPU_] |607| 
        SUBL      XAR0,ACC              ; [CPU_] |607| 
        MOVL      ACC,XAR0              ; [CPU_] |607| 
$C$DW$164	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$164, DW_AT_low_pc(0x00)
	.dwattr $C$DW$164, DW_AT_name("L$$DIV")
	.dwattr $C$DW$164, DW_AT_TI_call

        FFC       XAR7,#L$$DIV          ; [CPU_] |607| 
        ; call occurs [#L$$DIV] ; [] |607| 
        MOVL      XAR0,ACC              ; [CPU_] |607| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 610,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 610 | nRet = tmp;                                                            
;----------------------------------------------------------------------
        MOV       AL,AR0                ; [CPU_] |610| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 611,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 611 | return nRet;                                                           
;----------------------------------------------------------------------
$C$L42:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 612,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -2
        SPM       #0                    ; [CPU_] 
$C$DW$165	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$165, DW_AT_low_pc(0x00)
	.dwattr $C$DW$165, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$154, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$154, DW_AT_TI_end_line(0x264)
	.dwattr $C$DW$154, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$154

	.sect	".text:retain"
	.retain
	.retainrefs
	.global	_local_DINTCH1_ISR

$C$DW$166	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$166, DW_AT_name("local_DINTCH1_ISR")
	.dwattr $C$DW$166, DW_AT_low_pc(_local_DINTCH1_ISR)
	.dwattr $C$DW$166, DW_AT_high_pc(0x00)
	.dwattr $C$DW$166, DW_AT_TI_symbol_name("_local_DINTCH1_ISR")
	.dwattr $C$DW$166, DW_AT_external
	.dwattr $C$DW$166, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$166, DW_AT_TI_begin_line(0x26b)
	.dwattr $C$DW$166, DW_AT_TI_begin_column(0x10)
	.dwattr $C$DW$166, DW_AT_TI_interrupt
	.dwattr $C$DW$166, DW_AT_TI_max_frame_size(-30)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 620,column 1,is_stmt,address _local_DINTCH1_ISR,isa 0

	.dwfde $C$DW$CIE, _local_DINTCH1_ISR
;----------------------------------------------------------------------
; 619 | interrupt void local_DINTCH1_ISR(void)     // 1.19ms/次。  Calculate
;     | ADC value, DMA Channel 1                                               
; 621 | // XIN12 以 685/2Hz 变化 , 现已未用                             
; 622 |      //int timex;                                                      
; 623 |      //int maxval,minval;                                              
; 624 |      int cnt1,cnt2;                                                    
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _local_DINTCH1_ISR            FR SIZE:  28           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            2 Parameter,  0 Auto, 26 SOE     *
;***************************************************************

_local_DINTCH1_ISR:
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
        MOVL      *SP++,XAR2            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 8, 8
	.dwcfi	save_reg_to_mem, 9, 9
	.dwcfi	cfa_offset, -10
        MOVL      *SP++,XAR4            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 12, 10
	.dwcfi	save_reg_to_mem, 13, 11
	.dwcfi	cfa_offset, -12
        MOVL      *SP++,XAR5            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 14, 12
	.dwcfi	save_reg_to_mem, 15, 13
	.dwcfi	cfa_offset, -14
        MOVL      *SP++,XAR6            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 16, 14
	.dwcfi	save_reg_to_mem, 17, 15
	.dwcfi	cfa_offset, -16
        MOVL      *SP++,XAR7            ; [CPU_] 
	.dwcfi	save_reg_to_mem, 18, 16
	.dwcfi	save_reg_to_mem, 19, 17
	.dwcfi	cfa_offset, -18
        MOV32     *SP++,STF             ; [CPU_] 
	.dwcfi	save_reg_to_mem, 39, 18
	.dwcfi	save_reg_to_mem, 40, 19
	.dwcfi	cfa_offset, -20
        MOV32     *SP++,R0H             ; [CPU_] 
        MOV32     *SP++,R1H             ; [CPU_] 
        MOV32     *SP++,R2H             ; [CPU_] 
        MOV32     *SP++,R3H             ; [CPU_] 
        SETFLG    RNDF32=1, RNDF64=1    ; [CPU_] 
        ADDB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -30
        SPM       0                     ; [CPU_] 
        CLRC      PAGE0,OVM             ; [CPU_] 
        CLRC      AMODE                 ; [CPU_] 
;* AR2   assigned to _cnt1
$C$DW$167	.dwtag  DW_TAG_variable
	.dwattr $C$DW$167, DW_AT_name("cnt1")
	.dwattr $C$DW$167, DW_AT_TI_symbol_name("_cnt1")
	.dwattr $C$DW$167, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$167, DW_AT_location[DW_OP_reg8]

;* T     assigned to _cnt2
$C$DW$168	.dwtag  DW_TAG_variable
	.dwattr $C$DW$168, DW_AT_name("cnt2")
	.dwattr $C$DW$168, DW_AT_TI_symbol_name("_cnt2")
	.dwattr $C$DW$168, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$168, DW_AT_location[DW_OP_reg22]

;* AR5   assigned to _i
$C$DW$169	.dwtag  DW_TAG_variable
	.dwattr $C$DW$169, DW_AT_name("i")
	.dwattr $C$DW$169, DW_AT_TI_symbol_name("_i")
	.dwattr $C$DW$169, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$169, DW_AT_location[DW_OP_reg14]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 626,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 626 | BSP_IntEn(BSP_INT_ID_INT7);                                            
; 628 | //------- AD 计算 --------------                                     
;----------------------------------------------------------------------
        MOVB      AL,#7                 ; [CPU_] |626| 
$C$DW$170	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$170, DW_AT_low_pc(0x00)
	.dwattr $C$DW$170, DW_AT_name("_BSP_IntEn")
	.dwattr $C$DW$170, DW_AT_TI_call

        LCR       #_BSP_IntEn           ; [CPU_] |626| 
        ; call occurs [#_BSP_IntEn] ; [] |626| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 629,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 629 | ADC_calculate();     //计算值                                       
; 631 |      //------AKI ADC 数据显示 用 --MSetAlarm------                
;----------------------------------------------------------------------
$C$DW$171	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$171, DW_AT_low_pc(0x00)
	.dwattr $C$DW$171, DW_AT_name("_ADC_calculate")
	.dwattr $C$DW$171, DW_AT_TI_call

        LCR       #_ADC_calculate       ; [CPU_] |629| 
        ; call occurs [#_ADC_calculate] ; [] |629| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 632,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 632 | DisplayAdcVal[adccnt] = AdcVal.ch0 ; // AKI 显示用                  
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        SETC      SXM                   ; [CPU_] 
        MOVL      XAR4,#_DisplayAdcVal  ; [CPU_U] |632| 
        MOVZ      AR6,@_AdcVal+12       ; [CPU_] |632| 
        MOVW      DP,#_adccnt           ; [CPU_U] 
        MOVL      ACC,XAR4              ; [CPU_] |632| 
        ADD       ACC,@_adccnt          ; [CPU_] |632| 
        MOVL      XAR4,ACC              ; [CPU_] |632| 
        MOV       *+XAR4[0],AR6         ; [CPU_] |632| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 633,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 633 | adccnt++;                                                              
;----------------------------------------------------------------------
        INC       @_adccnt              ; [CPU_] |633| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 634,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 634 | if(adccnt%20 == 0)   {                                                 
; 635 |         int i= 0;                                                      
;----------------------------------------------------------------------
        MOVB      AH,#20                ; [CPU_] |634| 
        MOV       AL,@_adccnt           ; [CPU_] |634| 
$C$DW$172	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$172, DW_AT_low_pc(0x00)
	.dwattr $C$DW$172, DW_AT_name("I$$MOD")
	.dwattr $C$DW$172, DW_AT_TI_call

        FFC       XAR7,#I$$MOD          ; [CPU_] |634| 
        ; call occurs [#I$$MOD] ; [] |634| 
        CMPB      AL,#0                 ; [CPU_] |634| 
        B         $C$L49,NEQ            ; [CPU_] |634| 
        ; branchcc occurs ; [] |634| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 636,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 636 | adccnt = 0;                                                            
;----------------------------------------------------------------------
        MOV       @_adccnt,#0           ; [CPU_] |636| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 637,column 13,is_stmt,isa 0
;----------------------------------------------------------------------
; 637 | for(i=0;i<10;i++){  // 转移数据                                    
;----------------------------------------------------------------------
        MOVB      XAR5,#0               ; [CPU_] |637| 
        MOV       AL,AR5                ; [CPU_] |637| 
        CMPB      AL,#10                ; [CPU_] |637| 
        B         $C$L44,GEQ            ; [CPU_] |637| 
        ; branchcc occurs ; [] |637| 
        SETC      SXM                   ; [CPU_] 
$C$L43:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 638,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 638 | AKI_disp_block[i] = DisplayAdcVal[i*2];                                
; 640 | //-------- 计算 2s 平均 值 ------------                           
; 641 | if(bFastBase) { // 快速                                              
;----------------------------------------------------------------------
        MOVL      XAR4,#_DisplayAdcVal  ; [CPU_U] |638| 
        MOVL      ACC,XAR4              ; [CPU_] |638| 
        MOVL      XAR4,#_AKI_disp_block ; [CPU_U] |638| 
        ADD       ACC,AR5 << #1         ; [CPU_] |638| 
        MOVL      XAR7,ACC              ; [CPU_] |638| 
        MOVL      ACC,XAR4              ; [CPU_] |638| 
        ADD       ACC,AR5               ; [CPU_] |638| 
        MOVL      XAR4,ACC              ; [CPU_] |638| 
        MOV       AL,*XAR7              ; [CPU_] |638| 
        MOV       *+XAR4[0],AL          ; [CPU_] |638| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 637,column 18,is_stmt,isa 0
        ADDB      XAR5,#1               ; [CPU_] |637| 
        MOV       AL,AR5                ; [CPU_] |637| 
        CMPB      AL,#10                ; [CPU_] |637| 
        B         $C$L43,LT             ; [CPU_] |637| 
        ; branchcc occurs ; [] |637| 
$C$L44:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 642,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 642 | cnt1 = cnt2 = 3;                                                       
; 643 | }else{       // 慢速                                                 
; 644 | cnt1 = cnt2 = 10;                                                      
;----------------------------------------------------------------------
        MOVW      DP,#_bFastBase        ; [CPU_U] 
        MOV       AL,@_bFastBase        ; [CPU_] |642| 
        B         $C$L45,EQ             ; [CPU_] |642| 
        ; branchcc occurs ; [] |642| 
        MOV       T,#3                  ; [CPU_] |642| 
        MOVZ      AR2,T                 ; [CPU_] |642| 
        B         $C$L46,UNC            ; [CPU_] |642| 
        ; branch occurs ; [] |642| 
$C$L45:    
        MOV       T,#10                 ; [CPU_] |642| 
        MOVZ      AR2,T                 ; [CPU_] |642| 
$C$L46:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 646,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 646 | Aki_Cal_Base_bak1[BaseAkiCal_cnt1++] = CalAverage(AKI_disp_block,10); /
;     | / 计算 22ms 的平均值                                             
;----------------------------------------------------------------------
        MOVB      AL,#10                ; [CPU_] |646| 
        MOVL      XAR4,#_AKI_disp_block ; [CPU_U] |646| 
$C$DW$173	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$173, DW_AT_low_pc(0x00)
	.dwattr $C$DW$173, DW_AT_name("_CalAverage")
	.dwattr $C$DW$173, DW_AT_TI_call

        LCR       #_CalAverage          ; [CPU_] |646| 
        ; call occurs [#_CalAverage] ; [] |646| 
        MOVW      DP,#_BaseAkiCal_cnt1  ; [CPU_U] 
        MOVB      AH,#1                 ; [CPU_] |646| 
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR7,AL                ; [CPU_] |646| 
        MOV       PL,@_BaseAkiCal_cnt1  ; [CPU_] |646| 
        MOVL      XAR4,#_Aki_Cal_Base_bak1 ; [CPU_U] |646| 
        ADD       AH,PL                 ; [CPU_] |646| 
        MOV       @_BaseAkiCal_cnt1,AH  ; [CPU_] |646| 
        MOVL      ACC,XAR4              ; [CPU_] |646| 
        ADD       ACC,PL                ; [CPU_] |646| 
        MOVL      XAR4,ACC              ; [CPU_] |646| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |646| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 647,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 647 | if(BaseAkiCal_cnt1 >= cnt1) { // 200ms 平均值                       
;----------------------------------------------------------------------
        MOV       AL,AR2                ; [CPU_] 
        CMP       AL,@_BaseAkiCal_cnt1  ; [CPU_] |647| 
        B         $C$L47,GT             ; [CPU_] |647| 
        ; branchcc occurs ; [] |647| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 648,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 648 | BaseAkiCal_cnt1 = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_BaseAkiCal_cnt1,#0  ; [CPU_] |648| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 649,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 649 | Aki_Cal_Base_bak2[BaseAkiCal_cnt2++] = CalAverage(Aki_Cal_Base_bak1,cnt
;     | 1); // 计算 22ms 的平均值                                        
;----------------------------------------------------------------------
        MOVL      XAR4,#_Aki_Cal_Base_bak1 ; [CPU_U] |649| 
$C$DW$174	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$174, DW_AT_low_pc(0x00)
	.dwattr $C$DW$174, DW_AT_name("_CalAverage")
	.dwattr $C$DW$174, DW_AT_TI_call

        LCR       #_CalAverage          ; [CPU_] |649| 
        ; call occurs [#_CalAverage] ; [] |649| 
        MOVW      DP,#_BaseAkiCal_cnt2  ; [CPU_U] 
        MOVB      AH,#1                 ; [CPU_] |649| 
        SETC      SXM                   ; [CPU_] 
        MOVZ      AR7,AL                ; [CPU_] |649| 
        MOV       PL,@_BaseAkiCal_cnt2  ; [CPU_] |649| 
        MOVL      XAR4,#_Aki_Cal_Base_bak2 ; [CPU_U] |649| 
        ADD       AH,PL                 ; [CPU_] |649| 
        MOV       @_BaseAkiCal_cnt2,AH  ; [CPU_] |649| 
        MOVL      ACC,XAR4              ; [CPU_] |649| 
        ADD       ACC,PL                ; [CPU_] |649| 
        MOVL      XAR4,ACC              ; [CPU_] |649| 
        MOV       *+XAR4[0],AR7         ; [CPU_] |649| 
$C$L47:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 651,column 5,is_stmt,isa 0
;----------------------------------------------------------------------
; 651 | if(BaseAkiCal_cnt2 >= cnt2) { // 2000ms 平均值 //BaseAkiCal_cnt = 0;
;     |  // Aki_Cal_Base                                                       
;----------------------------------------------------------------------
        MOV       AL,T                  ; [CPU_] 
        CMP       AL,@_BaseAkiCal_cnt2  ; [CPU_] |651| 
        B         $C$L48,GT             ; [CPU_] |651| 
        ; branchcc occurs ; [] |651| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 652,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 652 | BaseAkiCal_cnt2 = 0;                                                   
;----------------------------------------------------------------------
        MOV       @_BaseAkiCal_cnt2,#0  ; [CPU_] |652| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 653,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 653 | Aki_Base_bak = CalAverage(Aki_Cal_Base_bak2,cnt2); // 计算 22ms 的�
;     | �均值                                                                
;----------------------------------------------------------------------
        MOVL      XAR4,#_Aki_Cal_Base_bak2 ; [CPU_U] |653| 
$C$DW$175	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$175, DW_AT_low_pc(0x00)
	.dwattr $C$DW$175, DW_AT_name("_CalAverage")
	.dwattr $C$DW$175, DW_AT_TI_call

        LCR       #_CalAverage          ; [CPU_] |653| 
        ; call occurs [#_CalAverage] ; [] |653| 
        MOVW      DP,#_Aki_Base_bak     ; [CPU_U] 
        MOV       @_Aki_Base_bak,AL     ; [CPU_] |653| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 654,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 654 | bFastBase = 0;       // 清除 快速度 基准                        
;----------------------------------------------------------------------
        MOV       @_bFastBase,#0        ; [CPU_] |654| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 655,column 6,is_stmt,isa 0
;----------------------------------------------------------------------
; 655 | if(bCalBase_Aki)     //取 基准 值 5ms*100 = 500ms = 1s , 统计 1s
;     | 内 计算的 次数， ADC为 1.19ms/次 ， 所以 adccnt 应为 833~
;     | 835  才对                                                            
;----------------------------------------------------------------------
        MOV       AL,@_bCalBase_Aki     ; [CPU_] |655| 
        B         $C$L48,EQ             ; [CPU_] |655| 
        ; branchcc occurs ; [] |655| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 657,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 657 | bCalBase_Aki = 0;                                                      
;----------------------------------------------------------------------
        MOV       @_bCalBase_Aki,#0     ; [CPU_] |657| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 658,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 658 | Base_Aki = Aki_Base_bak;     // (Max_Aki +  Min_Aki)/2.0;              
;----------------------------------------------------------------------
        MOV       AL,@_Aki_Base_bak     ; [CPU_] |658| 
        MOV       @_Base_Aki,AL         ; [CPU_] |658| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 659,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 659 | last_Aki_10ms =  AdcVal.ch0;                                           
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AL,@_AdcVal+12        ; [CPU_] |659| 
        MOVW      DP,#_last_Aki_10ms    ; [CPU_U] 
        MOV       @_last_Aki_10ms,AL    ; [CPU_] |659| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 660,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 660 | ADC_Time = 0;                                                          
;----------------------------------------------------------------------
        MOV       @_ADC_Time,#0         ; [CPU_] |660| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 661,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 661 | dtAdc_Aki_10ms = 0;                                                    
;----------------------------------------------------------------------
        MOV       @_dtAdc_Aki_10ms,#0   ; [CPU_] |661| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 662,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 662 | bAKISet = 0;                                                           
;----------------------------------------------------------------------
        MOV       @_bAKISet,#0          ; [CPU_] |662| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 663,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 663 | lastZcomSum = 0;                                                       
;----------------------------------------------------------------------
        MOV       @_lastZcomSum,#0      ; [CPU_] |663| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 664,column 8,is_stmt,isa 0
;----------------------------------------------------------------------
; 664 | lastdtpls_10ms = 0;                                                    
; 668 | //--------------------- 显示 ---------------                         
;----------------------------------------------------------------------
        MOVW      DP,#_lastdtpls_10ms   ; [CPU_U] 
        MOV       @_lastdtpls_10ms,#0   ; [CPU_] |664| 
$C$L48:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 669,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 669 | if(bOscilloscope == OSCILLOSCOPE)     MSetAlarm(AKI_Data_Display,0,0,0)
;     | ;      // 退出后马上响应 AKI_Data_Display。 定时             
;----------------------------------------------------------------------
        MOVW      DP,#_bOscilloscope    ; [CPU_U] 
        MOV       AL,@_bOscilloscope    ; [CPU_] |669| 
        CMPB      AL,#1                 ; [CPU_] |669| 
        B         $C$L49,NEQ            ; [CPU_] |669| 
        ; branchcc occurs ; [] |669| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 669,column 38,is_stmt,isa 0
        MOVB      ACC,#0                ; [CPU_] |669| 
        MOVL      XAR4,#_AKI_Data_Display ; [CPU_U] |669| 
        MOVB      XAR5,#0               ; [CPU_] |669| 
        MOVL      *-SP[2],ACC           ; [CPU_] |669| 
$C$DW$176	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$176, DW_AT_low_pc(0x00)
	.dwattr $C$DW$176, DW_AT_name("_MSetAlarm")
	.dwattr $C$DW$176, DW_AT_TI_call

        LCR       #_MSetAlarm           ; [CPU_] |669| 
        ; call occurs [#_MSetAlarm] ; [] |669| 
$C$L49:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 673,column 4,is_stmt,isa 0
;----------------------------------------------------------------------
; 673 | PieCtrlRegs.PIEACK.all = PIEACK_GROUP7;                                
; 674 |      // 需检测 SYNCERR, 是否失步                                
;----------------------------------------------------------------------
        MOVW      DP,#_PieCtrlRegs+1    ; [CPU_U] 
        MOVB      @_PieCtrlRegs+1,#64,UNC ; [CPU_] |673| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 675,column 1,is_stmt,isa 0
        SUBB      SP,#2                 ; [CPU_U] 
	.dwcfi	cfa_offset, -28
        MOV32     R3H,*--SP             ; [CPU_] 
        MOV32     R2H,*--SP             ; [CPU_] 
        MOV32     R1H,*--SP             ; [CPU_] 
        MOV32     R0H,*--SP             ; [CPU_] 
        MOV32     STF,*--SP             ; [CPU_] 
	.dwcfi	cfa_offset, -18
	.dwcfi	restore_reg, 39
	.dwcfi	restore_reg, 40
        MOVL      XAR7,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -16
	.dwcfi	restore_reg, 18
        MOVL      XAR6,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -14
	.dwcfi	restore_reg, 16
        MOVL      XAR5,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -12
	.dwcfi	restore_reg, 14
        MOVL      XAR4,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -10
	.dwcfi	restore_reg, 12
        MOVL      XAR2,*--SP            ; [CPU_] 
	.dwcfi	cfa_offset, -8
	.dwcfi	restore_reg, 8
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
$C$DW$177	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$177, DW_AT_low_pc(0x00)
	.dwattr $C$DW$177, DW_AT_TI_return

        IRET      ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$166, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$166, DW_AT_TI_end_line(0x2a3)
	.dwattr $C$DW$166, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$166

	.sect	".text"
	.clink
	.global	_IsAkiError

$C$DW$178	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$178, DW_AT_name("IsAkiError")
	.dwattr $C$DW$178, DW_AT_low_pc(_IsAkiError)
	.dwattr $C$DW$178, DW_AT_high_pc(0x00)
	.dwattr $C$DW$178, DW_AT_TI_symbol_name("_IsAkiError")
	.dwattr $C$DW$178, DW_AT_external
	.dwattr $C$DW$178, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$178, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$178, DW_AT_TI_begin_line(0x2a6)
	.dwattr $C$DW$178, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$178, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 679,column 1,is_stmt,address _IsAkiError,isa 0

	.dwfde $C$DW$CIE, _IsAkiError
;----------------------------------------------------------------------
; 678 | int IsAkiError()                                                       
; 680 | int ADCval;                                                            
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsAkiError                   FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsAkiError:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
;* AL    assigned to _ADCval
$C$DW$179	.dwtag  DW_TAG_variable
	.dwattr $C$DW$179, DW_AT_name("ADCval")
	.dwattr $C$DW$179, DW_AT_TI_symbol_name("_ADCval")
	.dwattr $C$DW$179, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$179, DW_AT_location[DW_OP_reg0]

	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 681,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 681 | if(bCalBase_Aki)        ADCval = AdcVal.ch0; //  return SUCCEED;       
;----------------------------------------------------------------------
        MOVW      DP,#_bCalBase_Aki     ; [CPU_U] 
        MOV       AL,@_bCalBase_Aki     ; [CPU_] |681| 
        B         $C$L50,NEQ            ; [CPU_] |681| 
        ; branchcc occurs ; [] |681| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 682,column 10,is_stmt,isa 0
;----------------------------------------------------------------------
; 682 | else                            ADCval = Base_Aki;                     
;----------------------------------------------------------------------
        MOV       AL,@_Base_Aki         ; [CPU_] |682| 
        B         $C$L51,UNC            ; [CPU_] |682| 
        ; branch occurs ; [] |682| 
$C$L50:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 681,column 19,is_stmt,isa 0
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        MOV       AL,@_AdcVal+12        ; [CPU_] |681| 
$C$L51:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 683,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 683 | if(ADCval < 500 || ADCval > 3200) {  bIntelligenceBad = 1;      return
;     | INTELLIGENCEBAD;}                                                      
;----------------------------------------------------------------------
        CMP       AL,#500               ; [CPU_] |683| 
        B         $C$L52,LT             ; [CPU_] |683| 
        ; branchcc occurs ; [] |683| 
        CMP       AL,#3200              ; [CPU_] |683| 
        B         $C$L53,LEQ            ; [CPU_] |683| 
        ; branchcc occurs ; [] |683| 
$C$L52:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 683,column 39,is_stmt,isa 0
        MOVW      DP,#_bIntelligenceBad ; [CPU_U] 
        MOVB      @_bIntelligenceBad,#1,UNC ; [CPU_] |683| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 683,column 61,is_stmt,isa 0
        MOVB      AL,#213               ; [CPU_] |683| 
        B         $C$L54,UNC            ; [CPU_] |683| 
        ; branch occurs ; [] |683| 
$C$L53:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 684,column 3,is_stmt,isa 0
;----------------------------------------------------------------------
; 684 | bIntelligenceBad = 0;                                                  
;----------------------------------------------------------------------
        MOVW      DP,#_bIntelligenceBad ; [CPU_U] 
        MOV       @_bIntelligenceBad,#0 ; [CPU_] |684| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 685,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 685 | return SUCCEED;                                                        
;----------------------------------------------------------------------
        MOVB      AL,#0                 ; [CPU_] |685| 
$C$L54:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 686,column 1,is_stmt,isa 0
$C$DW$180	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$180, DW_AT_low_pc(0x00)
	.dwattr $C$DW$180, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$178, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$178, DW_AT_TI_end_line(0x2ae)
	.dwattr $C$DW$178, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$178

	.sect	".text"
	.clink
	.global	_IsAkiSensorBad

$C$DW$181	.dwtag  DW_TAG_subprogram
	.dwattr $C$DW$181, DW_AT_name("IsAkiSensorBad")
	.dwattr $C$DW$181, DW_AT_low_pc(_IsAkiSensorBad)
	.dwattr $C$DW$181, DW_AT_high_pc(0x00)
	.dwattr $C$DW$181, DW_AT_TI_symbol_name("_IsAkiSensorBad")
	.dwattr $C$DW$181, DW_AT_external
	.dwattr $C$DW$181, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$181, DW_AT_TI_begin_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$181, DW_AT_TI_begin_line(0x2b0)
	.dwattr $C$DW$181, DW_AT_TI_begin_column(0x05)
	.dwattr $C$DW$181, DW_AT_TI_max_frame_size(-2)
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 689,column 1,is_stmt,address _IsAkiSensorBad,isa 0

	.dwfde $C$DW$CIE, _IsAkiSensorBad
;----------------------------------------------------------------------
; 688 | int IsAkiSensorBad()                                                   
;----------------------------------------------------------------------

;***************************************************************
;* FNAME: _IsAkiSensorBad               FR SIZE:   0           *
;*                                                             *
;* FUNCTION ENVIRONMENT                                        *
;*                                                             *
;* FUNCTION PROPERTIES                                         *
;*                            0 Parameter,  0 Auto,  0 SOE     *
;***************************************************************

_IsAkiSensorBad:
	.dwcfi	cfa_offset, -2
	.dwcfi	save_reg_to_mem, 26, 0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 690,column 2,is_stmt,isa 0
;----------------------------------------------------------------------
; 690 | if(AdcVal.ch0 > 3200  || AdcVal.ch0 < 500)  { ESTOP0;bIntelligenceBad =
;     |  1;      return INTELLIGENCEBAD;}                                      
;----------------------------------------------------------------------
        MOVW      DP,#_AdcVal+12        ; [CPU_U] 
        CMP       @_AdcVal+12,#3200     ; [CPU_] |690| 
        B         $C$L55,HI             ; [CPU_] |690| 
        ; branchcc occurs ; [] |690| 
        CMP       @_AdcVal+12,#500      ; [CPU_] |690| 
        B         $C$L56,HIS            ; [CPU_] |690| 
        ; branchcc occurs ; [] |690| 
$C$L55:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 690,column 48,is_stmt,isa 0
 ESTOP0
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 690,column 55,is_stmt,isa 0
        MOVW      DP,#_bIntelligenceBad ; [CPU_U] 
        MOVB      @_bIntelligenceBad,#1,UNC ; [CPU_] |690| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 690,column 77,is_stmt,isa 0
        MOVB      AL,#213               ; [CPU_] |690| 
        B         $C$L57,UNC            ; [CPU_] |690| 
        ; branch occurs ; [] |690| 
$C$L56:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 691,column 16,is_stmt,isa 0
;----------------------------------------------------------------------
; 691 | else                                                            { bInte
;     | lligenceBad = 0;}        return SUCCEED;                               
;----------------------------------------------------------------------
        MOVW      DP,#_bIntelligenceBad ; [CPU_U] 
        MOV       @_bIntelligenceBad,#0 ; [CPU_] |691| 
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 691,column 39,is_stmt,isa 0
        MOVB      AL,#0                 ; [CPU_] |691| 
$C$L57:    
	.dwpsn	file "F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c",line 692,column 1,is_stmt,isa 0
        SPM       #0                    ; [CPU_] 
$C$DW$182	.dwtag  DW_TAG_TI_branch
	.dwattr $C$DW$182, DW_AT_low_pc(0x00)
	.dwattr $C$DW$182, DW_AT_TI_return

        LRETR     ; [CPU_] 
        ; return occurs ; [] 
	.dwattr $C$DW$181, DW_AT_TI_end_file("F:/iECHO_LASER_cut/DSP2833x_common/source/DSP2833x_Adc.c")
	.dwattr $C$DW$181, DW_AT_TI_end_line(0x2b4)
	.dwattr $C$DW$181, DW_AT_TI_end_column(0x01)
	.dwendentry
	.dwendtag $C$DW$181

;***************************************************************
;* FAR STRINGS                                                 *
;***************************************************************
	.sect	".econst:.string"
	.align	2
$C$FSL1:	.string	" Base_Aki:%hd, ",0
;**************************************************************
;* UNDEFINED EXTERNAL REFERENCES                              *
;**************************************************************
	.global	_BSP_IntEn
	.global	_SendCoorToScia_KAI
	.global	_ADCcalibrationDriverUpdate
	.global	_DMACH1ModeConfig
	.global	_DMACH1WrapConfig
	.global	_DSP28x_usDelay
	.global	_DMACH1BurstConfig
	.global	_DMACH1AddrConfig
	.global	_StartDMACH1
	.global	_DMACH1TransferConfig
	.global	_CPU_SR_Restore
	.global	_ADC_cal
	.global	_printf
	.global	_lastdtpls_10ms
	.global	_MSetAlarm
	.global	_CPU_SR_Save
	.global	_sprintf
	.global	_bOscilloscope
	.global	_lastAKI_AD
	.global	_AdcMirror
	.global	_PieCtrlRegs
	.global	_AdcRegs
	.global	_SysCtrlRegs
	.global	_EPwm5Regs
	.global	_EPwm6Regs
	.global	_memcpy
	.global	L$$DIV
	.global	I$$MOD

;***************************************************************
;* TYPE INFORMATION                                            *
;***************************************************************

$C$DW$T$20	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$20, DW_AT_byte_size(0x16)
$C$DW$183	.dwtag  DW_TAG_member
	.dwattr $C$DW$183, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$183, DW_AT_name("RefHighChAddr")
	.dwattr $C$DW$183, DW_AT_TI_symbol_name("_RefHighChAddr")
	.dwattr $C$DW$183, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$183, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$184	.dwtag  DW_TAG_member
	.dwattr $C$DW$184, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$184, DW_AT_name("RefLowChAddr")
	.dwattr $C$DW$184, DW_AT_TI_symbol_name("_RefLowChAddr")
	.dwattr $C$DW$184, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$184, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$185	.dwtag  DW_TAG_member
	.dwattr $C$DW$185, DW_AT_type(*$C$DW$T$19)
	.dwattr $C$DW$185, DW_AT_name("Ch0Addr")
	.dwattr $C$DW$185, DW_AT_TI_symbol_name("_Ch0Addr")
	.dwattr $C$DW$185, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$185, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$186	.dwtag  DW_TAG_member
	.dwattr $C$DW$186, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$186, DW_AT_name("Avg_RefHighActualCount")
	.dwattr $C$DW$186, DW_AT_TI_symbol_name("_Avg_RefHighActualCount")
	.dwattr $C$DW$186, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$186, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$187	.dwtag  DW_TAG_member
	.dwattr $C$DW$187, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$187, DW_AT_name("Avg_RefLowActualCount")
	.dwattr $C$DW$187, DW_AT_TI_symbol_name("_Avg_RefLowActualCount")
	.dwattr $C$DW$187, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$187, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$188	.dwtag  DW_TAG_member
	.dwattr $C$DW$188, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$188, DW_AT_name("RefHighIdealCount")
	.dwattr $C$DW$188, DW_AT_TI_symbol_name("_RefHighIdealCount")
	.dwattr $C$DW$188, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$188, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$189	.dwtag  DW_TAG_member
	.dwattr $C$DW$189, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$189, DW_AT_name("RefLowIdealCount")
	.dwattr $C$DW$189, DW_AT_TI_symbol_name("_RefLowIdealCount")
	.dwattr $C$DW$189, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$189, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$190	.dwtag  DW_TAG_member
	.dwattr $C$DW$190, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$190, DW_AT_name("CalGain")
	.dwattr $C$DW$190, DW_AT_TI_symbol_name("_CalGain")
	.dwattr $C$DW$190, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$190, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$191	.dwtag  DW_TAG_member
	.dwattr $C$DW$191, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$191, DW_AT_name("CalOffset")
	.dwattr $C$DW$191, DW_AT_TI_symbol_name("_CalOffset")
	.dwattr $C$DW$191, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$191, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$192	.dwtag  DW_TAG_member
	.dwattr $C$DW$192, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$192, DW_AT_name("ch0")
	.dwattr $C$DW$192, DW_AT_TI_symbol_name("_ch0")
	.dwattr $C$DW$192, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$192, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$193	.dwtag  DW_TAG_member
	.dwattr $C$DW$193, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$193, DW_AT_name("ch1")
	.dwattr $C$DW$193, DW_AT_TI_symbol_name("_ch1")
	.dwattr $C$DW$193, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$193, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$194	.dwtag  DW_TAG_member
	.dwattr $C$DW$194, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$194, DW_AT_name("ch2")
	.dwattr $C$DW$194, DW_AT_TI_symbol_name("_ch2")
	.dwattr $C$DW$194, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$194, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$195	.dwtag  DW_TAG_member
	.dwattr $C$DW$195, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$195, DW_AT_name("ch3")
	.dwattr $C$DW$195, DW_AT_TI_symbol_name("_ch3")
	.dwattr $C$DW$195, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$195, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$196	.dwtag  DW_TAG_member
	.dwattr $C$DW$196, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$196, DW_AT_name("ch4")
	.dwattr $C$DW$196, DW_AT_TI_symbol_name("_ch4")
	.dwattr $C$DW$196, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$196, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$197	.dwtag  DW_TAG_member
	.dwattr $C$DW$197, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$197, DW_AT_name("ch5")
	.dwattr $C$DW$197, DW_AT_TI_symbol_name("_ch5")
	.dwattr $C$DW$197, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$197, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$198	.dwtag  DW_TAG_member
	.dwattr $C$DW$198, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$198, DW_AT_name("ch6")
	.dwattr $C$DW$198, DW_AT_TI_symbol_name("_ch6")
	.dwattr $C$DW$198, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$198, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$199	.dwtag  DW_TAG_member
	.dwattr $C$DW$199, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$199, DW_AT_name("ch7")
	.dwattr $C$DW$199, DW_AT_TI_symbol_name("_ch7")
	.dwattr $C$DW$199, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$199, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$200	.dwtag  DW_TAG_member
	.dwattr $C$DW$200, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$200, DW_AT_name("ch8")
	.dwattr $C$DW$200, DW_AT_TI_symbol_name("_ch8")
	.dwattr $C$DW$200, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$200, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$201	.dwtag  DW_TAG_member
	.dwattr $C$DW$201, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$201, DW_AT_name("ch9")
	.dwattr $C$DW$201, DW_AT_TI_symbol_name("_ch9")
	.dwattr $C$DW$201, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$201, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$20

$C$DW$T$127	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$127, DW_AT_name("ADC_CALIBRATION_DRIVER_VARS")
	.dwattr $C$DW$T$127, DW_AT_type(*$C$DW$T$20)
	.dwattr $C$DW$T$127, DW_AT_language(DW_LANG_C)

$C$DW$T$128	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$128, DW_AT_type(*$C$DW$T$127)
	.dwattr $C$DW$T$128, DW_AT_address_class(0x20)


$C$DW$T$22	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$22, DW_AT_name("ADCASEQSR_BITS")
	.dwattr $C$DW$T$22, DW_AT_byte_size(0x01)
$C$DW$202	.dwtag  DW_TAG_member
	.dwattr $C$DW$202, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$202, DW_AT_name("SEQ1_STATE")
	.dwattr $C$DW$202, DW_AT_TI_symbol_name("_SEQ1_STATE")
	.dwattr $C$DW$202, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$202, DW_AT_bit_size(0x04)
	.dwattr $C$DW$202, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$202, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$203	.dwtag  DW_TAG_member
	.dwattr $C$DW$203, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$203, DW_AT_name("SEQ2_STATE")
	.dwattr $C$DW$203, DW_AT_TI_symbol_name("_SEQ2_STATE")
	.dwattr $C$DW$203, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$203, DW_AT_bit_size(0x03)
	.dwattr $C$DW$203, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$203, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$204	.dwtag  DW_TAG_member
	.dwattr $C$DW$204, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$204, DW_AT_name("rsvd1")
	.dwattr $C$DW$204, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$204, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$204, DW_AT_bit_size(0x01)
	.dwattr $C$DW$204, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$204, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$205	.dwtag  DW_TAG_member
	.dwattr $C$DW$205, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$205, DW_AT_name("SEQ_CNTR")
	.dwattr $C$DW$205, DW_AT_TI_symbol_name("_SEQ_CNTR")
	.dwattr $C$DW$205, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$205, DW_AT_bit_size(0x04)
	.dwattr $C$DW$205, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$205, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$206	.dwtag  DW_TAG_member
	.dwattr $C$DW$206, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$206, DW_AT_name("rsvd2")
	.dwattr $C$DW$206, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$206, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$206, DW_AT_bit_size(0x04)
	.dwattr $C$DW$206, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$206, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$22


$C$DW$T$23	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$23, DW_AT_name("ADCASEQSR_REG")
	.dwattr $C$DW$T$23, DW_AT_byte_size(0x01)
$C$DW$207	.dwtag  DW_TAG_member
	.dwattr $C$DW$207, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$207, DW_AT_name("all")
	.dwattr $C$DW$207, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$207, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$207, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$208	.dwtag  DW_TAG_member
	.dwattr $C$DW$208, DW_AT_type(*$C$DW$T$22)
	.dwattr $C$DW$208, DW_AT_name("bit")
	.dwattr $C$DW$208, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$208, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$208, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$23


$C$DW$T$24	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$24, DW_AT_name("ADCCHSELSEQ1_BITS")
	.dwattr $C$DW$T$24, DW_AT_byte_size(0x01)
$C$DW$209	.dwtag  DW_TAG_member
	.dwattr $C$DW$209, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$209, DW_AT_name("CONV00")
	.dwattr $C$DW$209, DW_AT_TI_symbol_name("_CONV00")
	.dwattr $C$DW$209, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$209, DW_AT_bit_size(0x04)
	.dwattr $C$DW$209, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$209, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$210	.dwtag  DW_TAG_member
	.dwattr $C$DW$210, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$210, DW_AT_name("CONV01")
	.dwattr $C$DW$210, DW_AT_TI_symbol_name("_CONV01")
	.dwattr $C$DW$210, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$210, DW_AT_bit_size(0x04)
	.dwattr $C$DW$210, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$210, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$211	.dwtag  DW_TAG_member
	.dwattr $C$DW$211, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$211, DW_AT_name("CONV02")
	.dwattr $C$DW$211, DW_AT_TI_symbol_name("_CONV02")
	.dwattr $C$DW$211, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$211, DW_AT_bit_size(0x04)
	.dwattr $C$DW$211, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$211, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$212	.dwtag  DW_TAG_member
	.dwattr $C$DW$212, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$212, DW_AT_name("CONV03")
	.dwattr $C$DW$212, DW_AT_TI_symbol_name("_CONV03")
	.dwattr $C$DW$212, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$212, DW_AT_bit_size(0x04)
	.dwattr $C$DW$212, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$212, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$24


$C$DW$T$25	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$25, DW_AT_name("ADCCHSELSEQ1_REG")
	.dwattr $C$DW$T$25, DW_AT_byte_size(0x01)
$C$DW$213	.dwtag  DW_TAG_member
	.dwattr $C$DW$213, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$213, DW_AT_name("all")
	.dwattr $C$DW$213, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$213, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$213, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$214	.dwtag  DW_TAG_member
	.dwattr $C$DW$214, DW_AT_type(*$C$DW$T$24)
	.dwattr $C$DW$214, DW_AT_name("bit")
	.dwattr $C$DW$214, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$214, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$214, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$25


$C$DW$T$26	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$26, DW_AT_name("ADCCHSELSEQ2_BITS")
	.dwattr $C$DW$T$26, DW_AT_byte_size(0x01)
$C$DW$215	.dwtag  DW_TAG_member
	.dwattr $C$DW$215, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$215, DW_AT_name("CONV04")
	.dwattr $C$DW$215, DW_AT_TI_symbol_name("_CONV04")
	.dwattr $C$DW$215, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$215, DW_AT_bit_size(0x04)
	.dwattr $C$DW$215, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$215, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$216	.dwtag  DW_TAG_member
	.dwattr $C$DW$216, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$216, DW_AT_name("CONV05")
	.dwattr $C$DW$216, DW_AT_TI_symbol_name("_CONV05")
	.dwattr $C$DW$216, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$216, DW_AT_bit_size(0x04)
	.dwattr $C$DW$216, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$216, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$217	.dwtag  DW_TAG_member
	.dwattr $C$DW$217, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$217, DW_AT_name("CONV06")
	.dwattr $C$DW$217, DW_AT_TI_symbol_name("_CONV06")
	.dwattr $C$DW$217, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$217, DW_AT_bit_size(0x04)
	.dwattr $C$DW$217, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$217, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$218	.dwtag  DW_TAG_member
	.dwattr $C$DW$218, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$218, DW_AT_name("CONV07")
	.dwattr $C$DW$218, DW_AT_TI_symbol_name("_CONV07")
	.dwattr $C$DW$218, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$218, DW_AT_bit_size(0x04)
	.dwattr $C$DW$218, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$218, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$26


$C$DW$T$27	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$27, DW_AT_name("ADCCHSELSEQ2_REG")
	.dwattr $C$DW$T$27, DW_AT_byte_size(0x01)
$C$DW$219	.dwtag  DW_TAG_member
	.dwattr $C$DW$219, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$219, DW_AT_name("all")
	.dwattr $C$DW$219, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$219, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$219, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$220	.dwtag  DW_TAG_member
	.dwattr $C$DW$220, DW_AT_type(*$C$DW$T$26)
	.dwattr $C$DW$220, DW_AT_name("bit")
	.dwattr $C$DW$220, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$220, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$220, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$27


$C$DW$T$28	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$28, DW_AT_name("ADCCHSELSEQ3_BITS")
	.dwattr $C$DW$T$28, DW_AT_byte_size(0x01)
$C$DW$221	.dwtag  DW_TAG_member
	.dwattr $C$DW$221, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$221, DW_AT_name("CONV08")
	.dwattr $C$DW$221, DW_AT_TI_symbol_name("_CONV08")
	.dwattr $C$DW$221, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$221, DW_AT_bit_size(0x04)
	.dwattr $C$DW$221, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$221, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$222	.dwtag  DW_TAG_member
	.dwattr $C$DW$222, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$222, DW_AT_name("CONV09")
	.dwattr $C$DW$222, DW_AT_TI_symbol_name("_CONV09")
	.dwattr $C$DW$222, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$222, DW_AT_bit_size(0x04)
	.dwattr $C$DW$222, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$222, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$223	.dwtag  DW_TAG_member
	.dwattr $C$DW$223, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$223, DW_AT_name("CONV10")
	.dwattr $C$DW$223, DW_AT_TI_symbol_name("_CONV10")
	.dwattr $C$DW$223, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$223, DW_AT_bit_size(0x04)
	.dwattr $C$DW$223, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$223, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$224	.dwtag  DW_TAG_member
	.dwattr $C$DW$224, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$224, DW_AT_name("CONV11")
	.dwattr $C$DW$224, DW_AT_TI_symbol_name("_CONV11")
	.dwattr $C$DW$224, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$224, DW_AT_bit_size(0x04)
	.dwattr $C$DW$224, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$224, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$28


$C$DW$T$29	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$29, DW_AT_name("ADCCHSELSEQ3_REG")
	.dwattr $C$DW$T$29, DW_AT_byte_size(0x01)
$C$DW$225	.dwtag  DW_TAG_member
	.dwattr $C$DW$225, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$225, DW_AT_name("all")
	.dwattr $C$DW$225, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$225, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$225, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$226	.dwtag  DW_TAG_member
	.dwattr $C$DW$226, DW_AT_type(*$C$DW$T$28)
	.dwattr $C$DW$226, DW_AT_name("bit")
	.dwattr $C$DW$226, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$226, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$226, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$29


$C$DW$T$30	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$30, DW_AT_name("ADCCHSELSEQ4_BITS")
	.dwattr $C$DW$T$30, DW_AT_byte_size(0x01)
$C$DW$227	.dwtag  DW_TAG_member
	.dwattr $C$DW$227, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$227, DW_AT_name("CONV12")
	.dwattr $C$DW$227, DW_AT_TI_symbol_name("_CONV12")
	.dwattr $C$DW$227, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$227, DW_AT_bit_size(0x04)
	.dwattr $C$DW$227, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$227, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$228	.dwtag  DW_TAG_member
	.dwattr $C$DW$228, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$228, DW_AT_name("CONV13")
	.dwattr $C$DW$228, DW_AT_TI_symbol_name("_CONV13")
	.dwattr $C$DW$228, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$228, DW_AT_bit_size(0x04)
	.dwattr $C$DW$228, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$228, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$229	.dwtag  DW_TAG_member
	.dwattr $C$DW$229, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$229, DW_AT_name("CONV14")
	.dwattr $C$DW$229, DW_AT_TI_symbol_name("_CONV14")
	.dwattr $C$DW$229, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$229, DW_AT_bit_size(0x04)
	.dwattr $C$DW$229, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$229, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$230	.dwtag  DW_TAG_member
	.dwattr $C$DW$230, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$230, DW_AT_name("CONV15")
	.dwattr $C$DW$230, DW_AT_TI_symbol_name("_CONV15")
	.dwattr $C$DW$230, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$230, DW_AT_bit_size(0x04)
	.dwattr $C$DW$230, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$230, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$30


$C$DW$T$31	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$31, DW_AT_name("ADCCHSELSEQ4_REG")
	.dwattr $C$DW$T$31, DW_AT_byte_size(0x01)
$C$DW$231	.dwtag  DW_TAG_member
	.dwattr $C$DW$231, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$231, DW_AT_name("all")
	.dwattr $C$DW$231, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$231, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$231, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$232	.dwtag  DW_TAG_member
	.dwattr $C$DW$232, DW_AT_type(*$C$DW$T$30)
	.dwattr $C$DW$232, DW_AT_name("bit")
	.dwattr $C$DW$232, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$232, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$232, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$31


$C$DW$T$32	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$32, DW_AT_name("ADCMAXCONV_BITS")
	.dwattr $C$DW$T$32, DW_AT_byte_size(0x01)
$C$DW$233	.dwtag  DW_TAG_member
	.dwattr $C$DW$233, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$233, DW_AT_name("MAX_CONV1")
	.dwattr $C$DW$233, DW_AT_TI_symbol_name("_MAX_CONV1")
	.dwattr $C$DW$233, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$233, DW_AT_bit_size(0x04)
	.dwattr $C$DW$233, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$233, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$234	.dwtag  DW_TAG_member
	.dwattr $C$DW$234, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$234, DW_AT_name("MAX_CONV2")
	.dwattr $C$DW$234, DW_AT_TI_symbol_name("_MAX_CONV2")
	.dwattr $C$DW$234, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$234, DW_AT_bit_size(0x03)
	.dwattr $C$DW$234, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$234, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$235	.dwtag  DW_TAG_member
	.dwattr $C$DW$235, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$235, DW_AT_name("rsvd1")
	.dwattr $C$DW$235, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$235, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$235, DW_AT_bit_size(0x09)
	.dwattr $C$DW$235, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$235, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$32


$C$DW$T$33	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$33, DW_AT_name("ADCMAXCONV_REG")
	.dwattr $C$DW$T$33, DW_AT_byte_size(0x01)
$C$DW$236	.dwtag  DW_TAG_member
	.dwattr $C$DW$236, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$236, DW_AT_name("all")
	.dwattr $C$DW$236, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$236, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$236, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$237	.dwtag  DW_TAG_member
	.dwattr $C$DW$237, DW_AT_type(*$C$DW$T$32)
	.dwattr $C$DW$237, DW_AT_name("bit")
	.dwattr $C$DW$237, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$237, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$237, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$33


$C$DW$T$35	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$35, DW_AT_name("ADCOFFTRIM_BITS")
	.dwattr $C$DW$T$35, DW_AT_byte_size(0x01)
$C$DW$238	.dwtag  DW_TAG_member
	.dwattr $C$DW$238, DW_AT_type(*$C$DW$T$34)
	.dwattr $C$DW$238, DW_AT_name("OFFSET_TRIM")
	.dwattr $C$DW$238, DW_AT_TI_symbol_name("_OFFSET_TRIM")
	.dwattr $C$DW$238, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$238, DW_AT_bit_size(0x09)
	.dwattr $C$DW$238, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$238, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$239	.dwtag  DW_TAG_member
	.dwattr $C$DW$239, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$239, DW_AT_name("rsvd1")
	.dwattr $C$DW$239, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$239, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$239, DW_AT_bit_size(0x07)
	.dwattr $C$DW$239, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$239, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$35


$C$DW$T$36	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$36, DW_AT_name("ADCOFFTRIM_REG")
	.dwattr $C$DW$T$36, DW_AT_byte_size(0x01)
$C$DW$240	.dwtag  DW_TAG_member
	.dwattr $C$DW$240, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$240, DW_AT_name("all")
	.dwattr $C$DW$240, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$240, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$240, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$241	.dwtag  DW_TAG_member
	.dwattr $C$DW$241, DW_AT_type(*$C$DW$T$35)
	.dwattr $C$DW$241, DW_AT_name("bit")
	.dwattr $C$DW$241, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$241, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$241, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$36


$C$DW$T$37	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$37, DW_AT_name("ADCREFSEL_BITS")
	.dwattr $C$DW$T$37, DW_AT_byte_size(0x01)
$C$DW$242	.dwtag  DW_TAG_member
	.dwattr $C$DW$242, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$242, DW_AT_name("rsvd1")
	.dwattr $C$DW$242, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$242, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$242, DW_AT_bit_size(0x0e)
	.dwattr $C$DW$242, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$242, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$243	.dwtag  DW_TAG_member
	.dwattr $C$DW$243, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$243, DW_AT_name("REF_SEL")
	.dwattr $C$DW$243, DW_AT_TI_symbol_name("_REF_SEL")
	.dwattr $C$DW$243, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$243, DW_AT_bit_size(0x02)
	.dwattr $C$DW$243, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$243, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$37


$C$DW$T$38	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$38, DW_AT_name("ADCREFSEL_REG")
	.dwattr $C$DW$T$38, DW_AT_byte_size(0x01)
$C$DW$244	.dwtag  DW_TAG_member
	.dwattr $C$DW$244, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$244, DW_AT_name("all")
	.dwattr $C$DW$244, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$244, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$244, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$245	.dwtag  DW_TAG_member
	.dwattr $C$DW$245, DW_AT_type(*$C$DW$T$37)
	.dwattr $C$DW$245, DW_AT_name("bit")
	.dwattr $C$DW$245, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$245, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$245, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$38


$C$DW$T$39	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$39, DW_AT_name("ADCST_BITS")
	.dwattr $C$DW$T$39, DW_AT_byte_size(0x01)
$C$DW$246	.dwtag  DW_TAG_member
	.dwattr $C$DW$246, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$246, DW_AT_name("INT_SEQ1")
	.dwattr $C$DW$246, DW_AT_TI_symbol_name("_INT_SEQ1")
	.dwattr $C$DW$246, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$246, DW_AT_bit_size(0x01)
	.dwattr $C$DW$246, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$246, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$247	.dwtag  DW_TAG_member
	.dwattr $C$DW$247, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$247, DW_AT_name("INT_SEQ2")
	.dwattr $C$DW$247, DW_AT_TI_symbol_name("_INT_SEQ2")
	.dwattr $C$DW$247, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$247, DW_AT_bit_size(0x01)
	.dwattr $C$DW$247, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$247, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$248	.dwtag  DW_TAG_member
	.dwattr $C$DW$248, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$248, DW_AT_name("SEQ1_BSY")
	.dwattr $C$DW$248, DW_AT_TI_symbol_name("_SEQ1_BSY")
	.dwattr $C$DW$248, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$248, DW_AT_bit_size(0x01)
	.dwattr $C$DW$248, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$248, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$249	.dwtag  DW_TAG_member
	.dwattr $C$DW$249, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$249, DW_AT_name("SEQ2_BSY")
	.dwattr $C$DW$249, DW_AT_TI_symbol_name("_SEQ2_BSY")
	.dwattr $C$DW$249, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$249, DW_AT_bit_size(0x01)
	.dwattr $C$DW$249, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$249, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$250	.dwtag  DW_TAG_member
	.dwattr $C$DW$250, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$250, DW_AT_name("INT_SEQ1_CLR")
	.dwattr $C$DW$250, DW_AT_TI_symbol_name("_INT_SEQ1_CLR")
	.dwattr $C$DW$250, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$250, DW_AT_bit_size(0x01)
	.dwattr $C$DW$250, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$250, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$251	.dwtag  DW_TAG_member
	.dwattr $C$DW$251, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$251, DW_AT_name("INT_SEQ2_CLR")
	.dwattr $C$DW$251, DW_AT_TI_symbol_name("_INT_SEQ2_CLR")
	.dwattr $C$DW$251, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$251, DW_AT_bit_size(0x01)
	.dwattr $C$DW$251, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$251, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$252	.dwtag  DW_TAG_member
	.dwattr $C$DW$252, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$252, DW_AT_name("EOS_BUF1")
	.dwattr $C$DW$252, DW_AT_TI_symbol_name("_EOS_BUF1")
	.dwattr $C$DW$252, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$252, DW_AT_bit_size(0x01)
	.dwattr $C$DW$252, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$252, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$253	.dwtag  DW_TAG_member
	.dwattr $C$DW$253, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$253, DW_AT_name("EOS_BUF2")
	.dwattr $C$DW$253, DW_AT_TI_symbol_name("_EOS_BUF2")
	.dwattr $C$DW$253, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$253, DW_AT_bit_size(0x01)
	.dwattr $C$DW$253, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$253, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$254	.dwtag  DW_TAG_member
	.dwattr $C$DW$254, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$254, DW_AT_name("rsvd1")
	.dwattr $C$DW$254, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$254, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$254, DW_AT_bit_size(0x08)
	.dwattr $C$DW$254, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$254, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$39


$C$DW$T$40	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$40, DW_AT_name("ADCST_REG")
	.dwattr $C$DW$T$40, DW_AT_byte_size(0x01)
$C$DW$255	.dwtag  DW_TAG_member
	.dwattr $C$DW$255, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$255, DW_AT_name("all")
	.dwattr $C$DW$255, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$255, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$255, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$256	.dwtag  DW_TAG_member
	.dwattr $C$DW$256, DW_AT_type(*$C$DW$T$39)
	.dwattr $C$DW$256, DW_AT_name("bit")
	.dwattr $C$DW$256, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$256, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$256, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$40


$C$DW$T$41	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$41, DW_AT_name("ADCTRL1_BITS")
	.dwattr $C$DW$T$41, DW_AT_byte_size(0x01)
$C$DW$257	.dwtag  DW_TAG_member
	.dwattr $C$DW$257, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$257, DW_AT_name("rsvd1")
	.dwattr $C$DW$257, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$257, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$257, DW_AT_bit_size(0x04)
	.dwattr $C$DW$257, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$257, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$258	.dwtag  DW_TAG_member
	.dwattr $C$DW$258, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$258, DW_AT_name("SEQ_CASC")
	.dwattr $C$DW$258, DW_AT_TI_symbol_name("_SEQ_CASC")
	.dwattr $C$DW$258, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$258, DW_AT_bit_size(0x01)
	.dwattr $C$DW$258, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$258, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$259	.dwtag  DW_TAG_member
	.dwattr $C$DW$259, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$259, DW_AT_name("SEQ_OVRD")
	.dwattr $C$DW$259, DW_AT_TI_symbol_name("_SEQ_OVRD")
	.dwattr $C$DW$259, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$259, DW_AT_bit_size(0x01)
	.dwattr $C$DW$259, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$259, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$260	.dwtag  DW_TAG_member
	.dwattr $C$DW$260, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$260, DW_AT_name("CONT_RUN")
	.dwattr $C$DW$260, DW_AT_TI_symbol_name("_CONT_RUN")
	.dwattr $C$DW$260, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$260, DW_AT_bit_size(0x01)
	.dwattr $C$DW$260, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$260, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$261	.dwtag  DW_TAG_member
	.dwattr $C$DW$261, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$261, DW_AT_name("CPS")
	.dwattr $C$DW$261, DW_AT_TI_symbol_name("_CPS")
	.dwattr $C$DW$261, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$261, DW_AT_bit_size(0x01)
	.dwattr $C$DW$261, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$261, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$262	.dwtag  DW_TAG_member
	.dwattr $C$DW$262, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$262, DW_AT_name("ACQ_PS")
	.dwattr $C$DW$262, DW_AT_TI_symbol_name("_ACQ_PS")
	.dwattr $C$DW$262, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$262, DW_AT_bit_size(0x04)
	.dwattr $C$DW$262, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$262, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$263	.dwtag  DW_TAG_member
	.dwattr $C$DW$263, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$263, DW_AT_name("SUSMOD")
	.dwattr $C$DW$263, DW_AT_TI_symbol_name("_SUSMOD")
	.dwattr $C$DW$263, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$263, DW_AT_bit_size(0x02)
	.dwattr $C$DW$263, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$263, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$264	.dwtag  DW_TAG_member
	.dwattr $C$DW$264, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$264, DW_AT_name("RESET")
	.dwattr $C$DW$264, DW_AT_TI_symbol_name("_RESET")
	.dwattr $C$DW$264, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$264, DW_AT_bit_size(0x01)
	.dwattr $C$DW$264, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$264, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$265	.dwtag  DW_TAG_member
	.dwattr $C$DW$265, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$265, DW_AT_name("rsvd2")
	.dwattr $C$DW$265, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$265, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$265, DW_AT_bit_size(0x01)
	.dwattr $C$DW$265, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$265, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$41


$C$DW$T$42	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$42, DW_AT_name("ADCTRL1_REG")
	.dwattr $C$DW$T$42, DW_AT_byte_size(0x01)
$C$DW$266	.dwtag  DW_TAG_member
	.dwattr $C$DW$266, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$266, DW_AT_name("all")
	.dwattr $C$DW$266, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$266, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$266, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$267	.dwtag  DW_TAG_member
	.dwattr $C$DW$267, DW_AT_type(*$C$DW$T$41)
	.dwattr $C$DW$267, DW_AT_name("bit")
	.dwattr $C$DW$267, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$267, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$267, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$42


$C$DW$T$43	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$43, DW_AT_name("ADCTRL2_BITS")
	.dwattr $C$DW$T$43, DW_AT_byte_size(0x01)
$C$DW$268	.dwtag  DW_TAG_member
	.dwattr $C$DW$268, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$268, DW_AT_name("EPWM_SOCB_SEQ2")
	.dwattr $C$DW$268, DW_AT_TI_symbol_name("_EPWM_SOCB_SEQ2")
	.dwattr $C$DW$268, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$268, DW_AT_bit_size(0x01)
	.dwattr $C$DW$268, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$268, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$269	.dwtag  DW_TAG_member
	.dwattr $C$DW$269, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$269, DW_AT_name("rsvd1")
	.dwattr $C$DW$269, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$269, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$269, DW_AT_bit_size(0x01)
	.dwattr $C$DW$269, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$269, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$270	.dwtag  DW_TAG_member
	.dwattr $C$DW$270, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$270, DW_AT_name("INT_MOD_SEQ2")
	.dwattr $C$DW$270, DW_AT_TI_symbol_name("_INT_MOD_SEQ2")
	.dwattr $C$DW$270, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$270, DW_AT_bit_size(0x01)
	.dwattr $C$DW$270, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$270, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$271	.dwtag  DW_TAG_member
	.dwattr $C$DW$271, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$271, DW_AT_name("INT_ENA_SEQ2")
	.dwattr $C$DW$271, DW_AT_TI_symbol_name("_INT_ENA_SEQ2")
	.dwattr $C$DW$271, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$271, DW_AT_bit_size(0x01)
	.dwattr $C$DW$271, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$271, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$272	.dwtag  DW_TAG_member
	.dwattr $C$DW$272, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$272, DW_AT_name("rsvd2")
	.dwattr $C$DW$272, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$272, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$272, DW_AT_bit_size(0x01)
	.dwattr $C$DW$272, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$272, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$273	.dwtag  DW_TAG_member
	.dwattr $C$DW$273, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$273, DW_AT_name("SOC_SEQ2")
	.dwattr $C$DW$273, DW_AT_TI_symbol_name("_SOC_SEQ2")
	.dwattr $C$DW$273, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$273, DW_AT_bit_size(0x01)
	.dwattr $C$DW$273, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$273, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$274	.dwtag  DW_TAG_member
	.dwattr $C$DW$274, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$274, DW_AT_name("RST_SEQ2")
	.dwattr $C$DW$274, DW_AT_TI_symbol_name("_RST_SEQ2")
	.dwattr $C$DW$274, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$274, DW_AT_bit_size(0x01)
	.dwattr $C$DW$274, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$274, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$275	.dwtag  DW_TAG_member
	.dwattr $C$DW$275, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$275, DW_AT_name("EXT_SOC_SEQ1")
	.dwattr $C$DW$275, DW_AT_TI_symbol_name("_EXT_SOC_SEQ1")
	.dwattr $C$DW$275, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$275, DW_AT_bit_size(0x01)
	.dwattr $C$DW$275, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$275, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$276	.dwtag  DW_TAG_member
	.dwattr $C$DW$276, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$276, DW_AT_name("EPWM_SOCA_SEQ1")
	.dwattr $C$DW$276, DW_AT_TI_symbol_name("_EPWM_SOCA_SEQ1")
	.dwattr $C$DW$276, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$276, DW_AT_bit_size(0x01)
	.dwattr $C$DW$276, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$276, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$277	.dwtag  DW_TAG_member
	.dwattr $C$DW$277, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$277, DW_AT_name("rsvd3")
	.dwattr $C$DW$277, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$277, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$277, DW_AT_bit_size(0x01)
	.dwattr $C$DW$277, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$277, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$278	.dwtag  DW_TAG_member
	.dwattr $C$DW$278, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$278, DW_AT_name("INT_MOD_SEQ1")
	.dwattr $C$DW$278, DW_AT_TI_symbol_name("_INT_MOD_SEQ1")
	.dwattr $C$DW$278, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$278, DW_AT_bit_size(0x01)
	.dwattr $C$DW$278, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$278, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$279	.dwtag  DW_TAG_member
	.dwattr $C$DW$279, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$279, DW_AT_name("INT_ENA_SEQ1")
	.dwattr $C$DW$279, DW_AT_TI_symbol_name("_INT_ENA_SEQ1")
	.dwattr $C$DW$279, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$279, DW_AT_bit_size(0x01)
	.dwattr $C$DW$279, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$279, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$280	.dwtag  DW_TAG_member
	.dwattr $C$DW$280, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$280, DW_AT_name("rsvd4")
	.dwattr $C$DW$280, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$280, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$280, DW_AT_bit_size(0x01)
	.dwattr $C$DW$280, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$280, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$281	.dwtag  DW_TAG_member
	.dwattr $C$DW$281, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$281, DW_AT_name("SOC_SEQ1")
	.dwattr $C$DW$281, DW_AT_TI_symbol_name("_SOC_SEQ1")
	.dwattr $C$DW$281, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$281, DW_AT_bit_size(0x01)
	.dwattr $C$DW$281, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$281, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$282	.dwtag  DW_TAG_member
	.dwattr $C$DW$282, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$282, DW_AT_name("RST_SEQ1")
	.dwattr $C$DW$282, DW_AT_TI_symbol_name("_RST_SEQ1")
	.dwattr $C$DW$282, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$282, DW_AT_bit_size(0x01)
	.dwattr $C$DW$282, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$282, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$283	.dwtag  DW_TAG_member
	.dwattr $C$DW$283, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$283, DW_AT_name("EPWM_SOCB_SEQ")
	.dwattr $C$DW$283, DW_AT_TI_symbol_name("_EPWM_SOCB_SEQ")
	.dwattr $C$DW$283, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$283, DW_AT_bit_size(0x01)
	.dwattr $C$DW$283, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$283, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$43


$C$DW$T$44	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$44, DW_AT_name("ADCTRL2_REG")
	.dwattr $C$DW$T$44, DW_AT_byte_size(0x01)
$C$DW$284	.dwtag  DW_TAG_member
	.dwattr $C$DW$284, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$284, DW_AT_name("all")
	.dwattr $C$DW$284, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$284, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$284, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$285	.dwtag  DW_TAG_member
	.dwattr $C$DW$285, DW_AT_type(*$C$DW$T$43)
	.dwattr $C$DW$285, DW_AT_name("bit")
	.dwattr $C$DW$285, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$285, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$285, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$44


$C$DW$T$45	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$45, DW_AT_name("ADCTRL3_BITS")
	.dwattr $C$DW$T$45, DW_AT_byte_size(0x01)
$C$DW$286	.dwtag  DW_TAG_member
	.dwattr $C$DW$286, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$286, DW_AT_name("SMODE_SEL")
	.dwattr $C$DW$286, DW_AT_TI_symbol_name("_SMODE_SEL")
	.dwattr $C$DW$286, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$286, DW_AT_bit_size(0x01)
	.dwattr $C$DW$286, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$286, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$287	.dwtag  DW_TAG_member
	.dwattr $C$DW$287, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$287, DW_AT_name("ADCCLKPS")
	.dwattr $C$DW$287, DW_AT_TI_symbol_name("_ADCCLKPS")
	.dwattr $C$DW$287, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$287, DW_AT_bit_size(0x04)
	.dwattr $C$DW$287, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$287, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$288	.dwtag  DW_TAG_member
	.dwattr $C$DW$288, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$288, DW_AT_name("ADCPWDN")
	.dwattr $C$DW$288, DW_AT_TI_symbol_name("_ADCPWDN")
	.dwattr $C$DW$288, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$288, DW_AT_bit_size(0x01)
	.dwattr $C$DW$288, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$288, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$289	.dwtag  DW_TAG_member
	.dwattr $C$DW$289, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$289, DW_AT_name("ADCBGRFDN")
	.dwattr $C$DW$289, DW_AT_TI_symbol_name("_ADCBGRFDN")
	.dwattr $C$DW$289, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$289, DW_AT_bit_size(0x02)
	.dwattr $C$DW$289, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$289, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$290	.dwtag  DW_TAG_member
	.dwattr $C$DW$290, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$290, DW_AT_name("rsvd1")
	.dwattr $C$DW$290, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$290, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$290, DW_AT_bit_size(0x08)
	.dwattr $C$DW$290, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$290, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$45


$C$DW$T$46	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$46, DW_AT_name("ADCTRL3_REG")
	.dwattr $C$DW$T$46, DW_AT_byte_size(0x01)
$C$DW$291	.dwtag  DW_TAG_member
	.dwattr $C$DW$291, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$291, DW_AT_name("all")
	.dwattr $C$DW$291, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$291, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$291, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$292	.dwtag  DW_TAG_member
	.dwattr $C$DW$292, DW_AT_type(*$C$DW$T$45)
	.dwattr $C$DW$292, DW_AT_name("bit")
	.dwattr $C$DW$292, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$292, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$292, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$46


$C$DW$T$47	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$47, DW_AT_name("ADC_REGS")
	.dwattr $C$DW$T$47, DW_AT_byte_size(0x1e)
$C$DW$293	.dwtag  DW_TAG_member
	.dwattr $C$DW$293, DW_AT_type(*$C$DW$T$42)
	.dwattr $C$DW$293, DW_AT_name("ADCTRL1")
	.dwattr $C$DW$293, DW_AT_TI_symbol_name("_ADCTRL1")
	.dwattr $C$DW$293, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$293, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$294	.dwtag  DW_TAG_member
	.dwattr $C$DW$294, DW_AT_type(*$C$DW$T$44)
	.dwattr $C$DW$294, DW_AT_name("ADCTRL2")
	.dwattr $C$DW$294, DW_AT_TI_symbol_name("_ADCTRL2")
	.dwattr $C$DW$294, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$294, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$295	.dwtag  DW_TAG_member
	.dwattr $C$DW$295, DW_AT_type(*$C$DW$T$33)
	.dwattr $C$DW$295, DW_AT_name("ADCMAXCONV")
	.dwattr $C$DW$295, DW_AT_TI_symbol_name("_ADCMAXCONV")
	.dwattr $C$DW$295, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$295, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$296	.dwtag  DW_TAG_member
	.dwattr $C$DW$296, DW_AT_type(*$C$DW$T$25)
	.dwattr $C$DW$296, DW_AT_name("ADCCHSELSEQ1")
	.dwattr $C$DW$296, DW_AT_TI_symbol_name("_ADCCHSELSEQ1")
	.dwattr $C$DW$296, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$296, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$297	.dwtag  DW_TAG_member
	.dwattr $C$DW$297, DW_AT_type(*$C$DW$T$27)
	.dwattr $C$DW$297, DW_AT_name("ADCCHSELSEQ2")
	.dwattr $C$DW$297, DW_AT_TI_symbol_name("_ADCCHSELSEQ2")
	.dwattr $C$DW$297, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$297, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$298	.dwtag  DW_TAG_member
	.dwattr $C$DW$298, DW_AT_type(*$C$DW$T$29)
	.dwattr $C$DW$298, DW_AT_name("ADCCHSELSEQ3")
	.dwattr $C$DW$298, DW_AT_TI_symbol_name("_ADCCHSELSEQ3")
	.dwattr $C$DW$298, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$298, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$299	.dwtag  DW_TAG_member
	.dwattr $C$DW$299, DW_AT_type(*$C$DW$T$31)
	.dwattr $C$DW$299, DW_AT_name("ADCCHSELSEQ4")
	.dwattr $C$DW$299, DW_AT_TI_symbol_name("_ADCCHSELSEQ4")
	.dwattr $C$DW$299, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$299, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$300	.dwtag  DW_TAG_member
	.dwattr $C$DW$300, DW_AT_type(*$C$DW$T$23)
	.dwattr $C$DW$300, DW_AT_name("ADCASEQSR")
	.dwattr $C$DW$300, DW_AT_TI_symbol_name("_ADCASEQSR")
	.dwattr $C$DW$300, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$300, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$301	.dwtag  DW_TAG_member
	.dwattr $C$DW$301, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$301, DW_AT_name("ADCRESULT0")
	.dwattr $C$DW$301, DW_AT_TI_symbol_name("_ADCRESULT0")
	.dwattr $C$DW$301, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$301, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$302	.dwtag  DW_TAG_member
	.dwattr $C$DW$302, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$302, DW_AT_name("ADCRESULT1")
	.dwattr $C$DW$302, DW_AT_TI_symbol_name("_ADCRESULT1")
	.dwattr $C$DW$302, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$302, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$303	.dwtag  DW_TAG_member
	.dwattr $C$DW$303, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$303, DW_AT_name("ADCRESULT2")
	.dwattr $C$DW$303, DW_AT_TI_symbol_name("_ADCRESULT2")
	.dwattr $C$DW$303, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$303, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$304	.dwtag  DW_TAG_member
	.dwattr $C$DW$304, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$304, DW_AT_name("ADCRESULT3")
	.dwattr $C$DW$304, DW_AT_TI_symbol_name("_ADCRESULT3")
	.dwattr $C$DW$304, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$304, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$305	.dwtag  DW_TAG_member
	.dwattr $C$DW$305, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$305, DW_AT_name("ADCRESULT4")
	.dwattr $C$DW$305, DW_AT_TI_symbol_name("_ADCRESULT4")
	.dwattr $C$DW$305, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$305, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$306	.dwtag  DW_TAG_member
	.dwattr $C$DW$306, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$306, DW_AT_name("ADCRESULT5")
	.dwattr $C$DW$306, DW_AT_TI_symbol_name("_ADCRESULT5")
	.dwattr $C$DW$306, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$306, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$307	.dwtag  DW_TAG_member
	.dwattr $C$DW$307, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$307, DW_AT_name("ADCRESULT6")
	.dwattr $C$DW$307, DW_AT_TI_symbol_name("_ADCRESULT6")
	.dwattr $C$DW$307, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$307, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$308	.dwtag  DW_TAG_member
	.dwattr $C$DW$308, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$308, DW_AT_name("ADCRESULT7")
	.dwattr $C$DW$308, DW_AT_TI_symbol_name("_ADCRESULT7")
	.dwattr $C$DW$308, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$308, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$309	.dwtag  DW_TAG_member
	.dwattr $C$DW$309, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$309, DW_AT_name("ADCRESULT8")
	.dwattr $C$DW$309, DW_AT_TI_symbol_name("_ADCRESULT8")
	.dwattr $C$DW$309, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$309, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$310	.dwtag  DW_TAG_member
	.dwattr $C$DW$310, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$310, DW_AT_name("ADCRESULT9")
	.dwattr $C$DW$310, DW_AT_TI_symbol_name("_ADCRESULT9")
	.dwattr $C$DW$310, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$310, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$311	.dwtag  DW_TAG_member
	.dwattr $C$DW$311, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$311, DW_AT_name("ADCRESULT10")
	.dwattr $C$DW$311, DW_AT_TI_symbol_name("_ADCRESULT10")
	.dwattr $C$DW$311, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$311, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$312	.dwtag  DW_TAG_member
	.dwattr $C$DW$312, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$312, DW_AT_name("ADCRESULT11")
	.dwattr $C$DW$312, DW_AT_TI_symbol_name("_ADCRESULT11")
	.dwattr $C$DW$312, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$312, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$313	.dwtag  DW_TAG_member
	.dwattr $C$DW$313, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$313, DW_AT_name("ADCRESULT12")
	.dwattr $C$DW$313, DW_AT_TI_symbol_name("_ADCRESULT12")
	.dwattr $C$DW$313, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$313, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$314	.dwtag  DW_TAG_member
	.dwattr $C$DW$314, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$314, DW_AT_name("ADCRESULT13")
	.dwattr $C$DW$314, DW_AT_TI_symbol_name("_ADCRESULT13")
	.dwattr $C$DW$314, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$314, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$315	.dwtag  DW_TAG_member
	.dwattr $C$DW$315, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$315, DW_AT_name("ADCRESULT14")
	.dwattr $C$DW$315, DW_AT_TI_symbol_name("_ADCRESULT14")
	.dwattr $C$DW$315, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$315, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$316	.dwtag  DW_TAG_member
	.dwattr $C$DW$316, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$316, DW_AT_name("ADCRESULT15")
	.dwattr $C$DW$316, DW_AT_TI_symbol_name("_ADCRESULT15")
	.dwattr $C$DW$316, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$316, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$317	.dwtag  DW_TAG_member
	.dwattr $C$DW$317, DW_AT_type(*$C$DW$T$46)
	.dwattr $C$DW$317, DW_AT_name("ADCTRL3")
	.dwattr $C$DW$317, DW_AT_TI_symbol_name("_ADCTRL3")
	.dwattr $C$DW$317, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$317, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$318	.dwtag  DW_TAG_member
	.dwattr $C$DW$318, DW_AT_type(*$C$DW$T$40)
	.dwattr $C$DW$318, DW_AT_name("ADCST")
	.dwattr $C$DW$318, DW_AT_TI_symbol_name("_ADCST")
	.dwattr $C$DW$318, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$318, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$319	.dwtag  DW_TAG_member
	.dwattr $C$DW$319, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$319, DW_AT_name("rsvd1")
	.dwattr $C$DW$319, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$319, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$319, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$320	.dwtag  DW_TAG_member
	.dwattr $C$DW$320, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$320, DW_AT_name("rsvd2")
	.dwattr $C$DW$320, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$320, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$320, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$321	.dwtag  DW_TAG_member
	.dwattr $C$DW$321, DW_AT_type(*$C$DW$T$38)
	.dwattr $C$DW$321, DW_AT_name("ADCREFSEL")
	.dwattr $C$DW$321, DW_AT_TI_symbol_name("_ADCREFSEL")
	.dwattr $C$DW$321, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$321, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$322	.dwtag  DW_TAG_member
	.dwattr $C$DW$322, DW_AT_type(*$C$DW$T$36)
	.dwattr $C$DW$322, DW_AT_name("ADCOFFTRIM")
	.dwattr $C$DW$322, DW_AT_TI_symbol_name("_ADCOFFTRIM")
	.dwattr $C$DW$322, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$322, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$47

$C$DW$323	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$323, DW_AT_type(*$C$DW$T$47)

$C$DW$T$143	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$143, DW_AT_type(*$C$DW$323)


$C$DW$T$48	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$48, DW_AT_name("ADC_RESULT_MIRROR_REGS")
	.dwattr $C$DW$T$48, DW_AT_byte_size(0x10)
$C$DW$324	.dwtag  DW_TAG_member
	.dwattr $C$DW$324, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$324, DW_AT_name("ADCRESULT0")
	.dwattr $C$DW$324, DW_AT_TI_symbol_name("_ADCRESULT0")
	.dwattr $C$DW$324, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$324, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$325	.dwtag  DW_TAG_member
	.dwattr $C$DW$325, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$325, DW_AT_name("ADCRESULT1")
	.dwattr $C$DW$325, DW_AT_TI_symbol_name("_ADCRESULT1")
	.dwattr $C$DW$325, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$325, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$326	.dwtag  DW_TAG_member
	.dwattr $C$DW$326, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$326, DW_AT_name("ADCRESULT2")
	.dwattr $C$DW$326, DW_AT_TI_symbol_name("_ADCRESULT2")
	.dwattr $C$DW$326, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$326, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$327	.dwtag  DW_TAG_member
	.dwattr $C$DW$327, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$327, DW_AT_name("ADCRESULT3")
	.dwattr $C$DW$327, DW_AT_TI_symbol_name("_ADCRESULT3")
	.dwattr $C$DW$327, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$327, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$328	.dwtag  DW_TAG_member
	.dwattr $C$DW$328, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$328, DW_AT_name("ADCRESULT4")
	.dwattr $C$DW$328, DW_AT_TI_symbol_name("_ADCRESULT4")
	.dwattr $C$DW$328, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$328, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$329	.dwtag  DW_TAG_member
	.dwattr $C$DW$329, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$329, DW_AT_name("ADCRESULT5")
	.dwattr $C$DW$329, DW_AT_TI_symbol_name("_ADCRESULT5")
	.dwattr $C$DW$329, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$329, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$330	.dwtag  DW_TAG_member
	.dwattr $C$DW$330, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$330, DW_AT_name("ADCRESULT6")
	.dwattr $C$DW$330, DW_AT_TI_symbol_name("_ADCRESULT6")
	.dwattr $C$DW$330, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$330, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$331	.dwtag  DW_TAG_member
	.dwattr $C$DW$331, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$331, DW_AT_name("ADCRESULT7")
	.dwattr $C$DW$331, DW_AT_TI_symbol_name("_ADCRESULT7")
	.dwattr $C$DW$331, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$331, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$332	.dwtag  DW_TAG_member
	.dwattr $C$DW$332, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$332, DW_AT_name("ADCRESULT8")
	.dwattr $C$DW$332, DW_AT_TI_symbol_name("_ADCRESULT8")
	.dwattr $C$DW$332, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$332, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$333	.dwtag  DW_TAG_member
	.dwattr $C$DW$333, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$333, DW_AT_name("ADCRESULT9")
	.dwattr $C$DW$333, DW_AT_TI_symbol_name("_ADCRESULT9")
	.dwattr $C$DW$333, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$333, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$334	.dwtag  DW_TAG_member
	.dwattr $C$DW$334, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$334, DW_AT_name("ADCRESULT10")
	.dwattr $C$DW$334, DW_AT_TI_symbol_name("_ADCRESULT10")
	.dwattr $C$DW$334, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$334, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$335	.dwtag  DW_TAG_member
	.dwattr $C$DW$335, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$335, DW_AT_name("ADCRESULT11")
	.dwattr $C$DW$335, DW_AT_TI_symbol_name("_ADCRESULT11")
	.dwattr $C$DW$335, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$335, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$336	.dwtag  DW_TAG_member
	.dwattr $C$DW$336, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$336, DW_AT_name("ADCRESULT12")
	.dwattr $C$DW$336, DW_AT_TI_symbol_name("_ADCRESULT12")
	.dwattr $C$DW$336, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$336, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$337	.dwtag  DW_TAG_member
	.dwattr $C$DW$337, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$337, DW_AT_name("ADCRESULT13")
	.dwattr $C$DW$337, DW_AT_TI_symbol_name("_ADCRESULT13")
	.dwattr $C$DW$337, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$337, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$338	.dwtag  DW_TAG_member
	.dwattr $C$DW$338, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$338, DW_AT_name("ADCRESULT14")
	.dwattr $C$DW$338, DW_AT_TI_symbol_name("_ADCRESULT14")
	.dwattr $C$DW$338, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$338, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$339	.dwtag  DW_TAG_member
	.dwattr $C$DW$339, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$339, DW_AT_name("ADCRESULT15")
	.dwattr $C$DW$339, DW_AT_TI_symbol_name("_ADCRESULT15")
	.dwattr $C$DW$339, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$339, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$48

$C$DW$340	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$340, DW_AT_type(*$C$DW$T$48)

$C$DW$T$144	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$144, DW_AT_type(*$C$DW$340)


$C$DW$T$49	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$49, DW_AT_name("AQCSFRC_BITS")
	.dwattr $C$DW$T$49, DW_AT_byte_size(0x01)
$C$DW$341	.dwtag  DW_TAG_member
	.dwattr $C$DW$341, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$341, DW_AT_name("CSFA")
	.dwattr $C$DW$341, DW_AT_TI_symbol_name("_CSFA")
	.dwattr $C$DW$341, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$341, DW_AT_bit_size(0x02)
	.dwattr $C$DW$341, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$341, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$342	.dwtag  DW_TAG_member
	.dwattr $C$DW$342, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$342, DW_AT_name("CSFB")
	.dwattr $C$DW$342, DW_AT_TI_symbol_name("_CSFB")
	.dwattr $C$DW$342, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$342, DW_AT_bit_size(0x02)
	.dwattr $C$DW$342, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$342, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$343	.dwtag  DW_TAG_member
	.dwattr $C$DW$343, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$343, DW_AT_name("rsvd1")
	.dwattr $C$DW$343, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$343, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$343, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$343, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$343, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$49


$C$DW$T$50	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$50, DW_AT_name("AQCSFRC_REG")
	.dwattr $C$DW$T$50, DW_AT_byte_size(0x01)
$C$DW$344	.dwtag  DW_TAG_member
	.dwattr $C$DW$344, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$344, DW_AT_name("all")
	.dwattr $C$DW$344, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$344, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$344, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$345	.dwtag  DW_TAG_member
	.dwattr $C$DW$345, DW_AT_type(*$C$DW$T$49)
	.dwattr $C$DW$345, DW_AT_name("bit")
	.dwattr $C$DW$345, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$345, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$345, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$50


$C$DW$T$51	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$51, DW_AT_name("AQCTL_BITS")
	.dwattr $C$DW$T$51, DW_AT_byte_size(0x01)
$C$DW$346	.dwtag  DW_TAG_member
	.dwattr $C$DW$346, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$346, DW_AT_name("ZRO")
	.dwattr $C$DW$346, DW_AT_TI_symbol_name("_ZRO")
	.dwattr $C$DW$346, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$346, DW_AT_bit_size(0x02)
	.dwattr $C$DW$346, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$346, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$347	.dwtag  DW_TAG_member
	.dwattr $C$DW$347, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$347, DW_AT_name("PRD")
	.dwattr $C$DW$347, DW_AT_TI_symbol_name("_PRD")
	.dwattr $C$DW$347, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$347, DW_AT_bit_size(0x02)
	.dwattr $C$DW$347, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$347, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$348	.dwtag  DW_TAG_member
	.dwattr $C$DW$348, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$348, DW_AT_name("CAU")
	.dwattr $C$DW$348, DW_AT_TI_symbol_name("_CAU")
	.dwattr $C$DW$348, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$348, DW_AT_bit_size(0x02)
	.dwattr $C$DW$348, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$348, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$349	.dwtag  DW_TAG_member
	.dwattr $C$DW$349, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$349, DW_AT_name("CAD")
	.dwattr $C$DW$349, DW_AT_TI_symbol_name("_CAD")
	.dwattr $C$DW$349, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$349, DW_AT_bit_size(0x02)
	.dwattr $C$DW$349, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$349, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$350	.dwtag  DW_TAG_member
	.dwattr $C$DW$350, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$350, DW_AT_name("CBU")
	.dwattr $C$DW$350, DW_AT_TI_symbol_name("_CBU")
	.dwattr $C$DW$350, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$350, DW_AT_bit_size(0x02)
	.dwattr $C$DW$350, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$350, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$351	.dwtag  DW_TAG_member
	.dwattr $C$DW$351, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$351, DW_AT_name("CBD")
	.dwattr $C$DW$351, DW_AT_TI_symbol_name("_CBD")
	.dwattr $C$DW$351, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$351, DW_AT_bit_size(0x02)
	.dwattr $C$DW$351, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$351, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$352	.dwtag  DW_TAG_member
	.dwattr $C$DW$352, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$352, DW_AT_name("rsvd")
	.dwattr $C$DW$352, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$352, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$352, DW_AT_bit_size(0x04)
	.dwattr $C$DW$352, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$352, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$51


$C$DW$T$52	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$52, DW_AT_name("AQCTL_REG")
	.dwattr $C$DW$T$52, DW_AT_byte_size(0x01)
$C$DW$353	.dwtag  DW_TAG_member
	.dwattr $C$DW$353, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$353, DW_AT_name("all")
	.dwattr $C$DW$353, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$353, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$353, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$354	.dwtag  DW_TAG_member
	.dwattr $C$DW$354, DW_AT_type(*$C$DW$T$51)
	.dwattr $C$DW$354, DW_AT_name("bit")
	.dwattr $C$DW$354, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$354, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$354, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$52


$C$DW$T$53	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$53, DW_AT_name("AQSFRC_BITS")
	.dwattr $C$DW$T$53, DW_AT_byte_size(0x01)
$C$DW$355	.dwtag  DW_TAG_member
	.dwattr $C$DW$355, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$355, DW_AT_name("ACTSFA")
	.dwattr $C$DW$355, DW_AT_TI_symbol_name("_ACTSFA")
	.dwattr $C$DW$355, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$355, DW_AT_bit_size(0x02)
	.dwattr $C$DW$355, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$355, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$356	.dwtag  DW_TAG_member
	.dwattr $C$DW$356, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$356, DW_AT_name("OTSFA")
	.dwattr $C$DW$356, DW_AT_TI_symbol_name("_OTSFA")
	.dwattr $C$DW$356, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$356, DW_AT_bit_size(0x01)
	.dwattr $C$DW$356, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$356, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$357	.dwtag  DW_TAG_member
	.dwattr $C$DW$357, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$357, DW_AT_name("ACTSFB")
	.dwattr $C$DW$357, DW_AT_TI_symbol_name("_ACTSFB")
	.dwattr $C$DW$357, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$357, DW_AT_bit_size(0x02)
	.dwattr $C$DW$357, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$357, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$358	.dwtag  DW_TAG_member
	.dwattr $C$DW$358, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$358, DW_AT_name("OTSFB")
	.dwattr $C$DW$358, DW_AT_TI_symbol_name("_OTSFB")
	.dwattr $C$DW$358, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$358, DW_AT_bit_size(0x01)
	.dwattr $C$DW$358, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$358, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$359	.dwtag  DW_TAG_member
	.dwattr $C$DW$359, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$359, DW_AT_name("RLDCSF")
	.dwattr $C$DW$359, DW_AT_TI_symbol_name("_RLDCSF")
	.dwattr $C$DW$359, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$359, DW_AT_bit_size(0x02)
	.dwattr $C$DW$359, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$359, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$360	.dwtag  DW_TAG_member
	.dwattr $C$DW$360, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$360, DW_AT_name("rsvd1")
	.dwattr $C$DW$360, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$360, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$360, DW_AT_bit_size(0x08)
	.dwattr $C$DW$360, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$360, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$53


$C$DW$T$54	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$54, DW_AT_name("AQSFRC_REG")
	.dwattr $C$DW$T$54, DW_AT_byte_size(0x01)
$C$DW$361	.dwtag  DW_TAG_member
	.dwattr $C$DW$361, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$361, DW_AT_name("all")
	.dwattr $C$DW$361, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$361, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$361, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$362	.dwtag  DW_TAG_member
	.dwattr $C$DW$362, DW_AT_type(*$C$DW$T$53)
	.dwattr $C$DW$362, DW_AT_name("bit")
	.dwattr $C$DW$362, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$362, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$362, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$54


$C$DW$T$56	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$56, DW_AT_name("CMPA_HRPWM_GROUP")
	.dwattr $C$DW$T$56, DW_AT_byte_size(0x02)
$C$DW$363	.dwtag  DW_TAG_member
	.dwattr $C$DW$363, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$363, DW_AT_name("all")
	.dwattr $C$DW$363, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$363, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$363, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$364	.dwtag  DW_TAG_member
	.dwattr $C$DW$364, DW_AT_type(*$C$DW$T$57)
	.dwattr $C$DW$364, DW_AT_name("half")
	.dwattr $C$DW$364, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$364, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$364, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$56


$C$DW$T$57	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$57, DW_AT_name("CMPA_HRPWM_REG")
	.dwattr $C$DW$T$57, DW_AT_byte_size(0x02)
$C$DW$365	.dwtag  DW_TAG_member
	.dwattr $C$DW$365, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$365, DW_AT_name("CMPAHR")
	.dwattr $C$DW$365, DW_AT_TI_symbol_name("_CMPAHR")
	.dwattr $C$DW$365, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$365, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$366	.dwtag  DW_TAG_member
	.dwattr $C$DW$366, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$366, DW_AT_name("CMPA")
	.dwattr $C$DW$366, DW_AT_TI_symbol_name("_CMPA")
	.dwattr $C$DW$366, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$366, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$57


$C$DW$T$58	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$58, DW_AT_name("CMPCTL_BITS")
	.dwattr $C$DW$T$58, DW_AT_byte_size(0x01)
$C$DW$367	.dwtag  DW_TAG_member
	.dwattr $C$DW$367, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$367, DW_AT_name("LOADAMODE")
	.dwattr $C$DW$367, DW_AT_TI_symbol_name("_LOADAMODE")
	.dwattr $C$DW$367, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$367, DW_AT_bit_size(0x02)
	.dwattr $C$DW$367, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$367, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$368	.dwtag  DW_TAG_member
	.dwattr $C$DW$368, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$368, DW_AT_name("LOADBMODE")
	.dwattr $C$DW$368, DW_AT_TI_symbol_name("_LOADBMODE")
	.dwattr $C$DW$368, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$368, DW_AT_bit_size(0x02)
	.dwattr $C$DW$368, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$368, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$369	.dwtag  DW_TAG_member
	.dwattr $C$DW$369, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$369, DW_AT_name("SHDWAMODE")
	.dwattr $C$DW$369, DW_AT_TI_symbol_name("_SHDWAMODE")
	.dwattr $C$DW$369, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$369, DW_AT_bit_size(0x01)
	.dwattr $C$DW$369, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$369, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$370	.dwtag  DW_TAG_member
	.dwattr $C$DW$370, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$370, DW_AT_name("rsvd1")
	.dwattr $C$DW$370, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$370, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$370, DW_AT_bit_size(0x01)
	.dwattr $C$DW$370, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$370, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$371	.dwtag  DW_TAG_member
	.dwattr $C$DW$371, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$371, DW_AT_name("SHDWBMODE")
	.dwattr $C$DW$371, DW_AT_TI_symbol_name("_SHDWBMODE")
	.dwattr $C$DW$371, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$371, DW_AT_bit_size(0x01)
	.dwattr $C$DW$371, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$371, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$372	.dwtag  DW_TAG_member
	.dwattr $C$DW$372, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$372, DW_AT_name("rsvd2")
	.dwattr $C$DW$372, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$372, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$372, DW_AT_bit_size(0x01)
	.dwattr $C$DW$372, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$372, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$373	.dwtag  DW_TAG_member
	.dwattr $C$DW$373, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$373, DW_AT_name("SHDWAFULL")
	.dwattr $C$DW$373, DW_AT_TI_symbol_name("_SHDWAFULL")
	.dwattr $C$DW$373, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$373, DW_AT_bit_size(0x01)
	.dwattr $C$DW$373, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$373, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$374	.dwtag  DW_TAG_member
	.dwattr $C$DW$374, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$374, DW_AT_name("SHDWBFULL")
	.dwattr $C$DW$374, DW_AT_TI_symbol_name("_SHDWBFULL")
	.dwattr $C$DW$374, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$374, DW_AT_bit_size(0x01)
	.dwattr $C$DW$374, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$374, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$375	.dwtag  DW_TAG_member
	.dwattr $C$DW$375, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$375, DW_AT_name("rsvd3")
	.dwattr $C$DW$375, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$375, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$375, DW_AT_bit_size(0x06)
	.dwattr $C$DW$375, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$375, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$58


$C$DW$T$59	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$59, DW_AT_name("CMPCTL_REG")
	.dwattr $C$DW$T$59, DW_AT_byte_size(0x01)
$C$DW$376	.dwtag  DW_TAG_member
	.dwattr $C$DW$376, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$376, DW_AT_name("all")
	.dwattr $C$DW$376, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$376, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$376, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$377	.dwtag  DW_TAG_member
	.dwattr $C$DW$377, DW_AT_type(*$C$DW$T$58)
	.dwattr $C$DW$377, DW_AT_name("bit")
	.dwattr $C$DW$377, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$377, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$377, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$59


$C$DW$T$60	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$60, DW_AT_name("DBCTL_BITS")
	.dwattr $C$DW$T$60, DW_AT_byte_size(0x01)
$C$DW$378	.dwtag  DW_TAG_member
	.dwattr $C$DW$378, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$378, DW_AT_name("OUT_MODE")
	.dwattr $C$DW$378, DW_AT_TI_symbol_name("_OUT_MODE")
	.dwattr $C$DW$378, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$378, DW_AT_bit_size(0x02)
	.dwattr $C$DW$378, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$378, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$379	.dwtag  DW_TAG_member
	.dwattr $C$DW$379, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$379, DW_AT_name("POLSEL")
	.dwattr $C$DW$379, DW_AT_TI_symbol_name("_POLSEL")
	.dwattr $C$DW$379, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$379, DW_AT_bit_size(0x02)
	.dwattr $C$DW$379, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$379, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$380	.dwtag  DW_TAG_member
	.dwattr $C$DW$380, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$380, DW_AT_name("IN_MODE")
	.dwattr $C$DW$380, DW_AT_TI_symbol_name("_IN_MODE")
	.dwattr $C$DW$380, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$380, DW_AT_bit_size(0x02)
	.dwattr $C$DW$380, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$380, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$381	.dwtag  DW_TAG_member
	.dwattr $C$DW$381, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$381, DW_AT_name("rsvd1")
	.dwattr $C$DW$381, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$381, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$381, DW_AT_bit_size(0x0a)
	.dwattr $C$DW$381, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$381, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$60


$C$DW$T$61	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$61, DW_AT_name("DBCTL_REG")
	.dwattr $C$DW$T$61, DW_AT_byte_size(0x01)
$C$DW$382	.dwtag  DW_TAG_member
	.dwattr $C$DW$382, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$382, DW_AT_name("all")
	.dwattr $C$DW$382, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$382, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$382, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$383	.dwtag  DW_TAG_member
	.dwattr $C$DW$383, DW_AT_type(*$C$DW$T$60)
	.dwattr $C$DW$383, DW_AT_name("bit")
	.dwattr $C$DW$383, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$383, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$383, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$61


$C$DW$T$62	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$62, DW_AT_name("EPWM_REGS")
	.dwattr $C$DW$T$62, DW_AT_byte_size(0x22)
$C$DW$384	.dwtag  DW_TAG_member
	.dwattr $C$DW$384, DW_AT_type(*$C$DW$T$110)
	.dwattr $C$DW$384, DW_AT_name("TBCTL")
	.dwattr $C$DW$384, DW_AT_TI_symbol_name("_TBCTL")
	.dwattr $C$DW$384, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$384, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$385	.dwtag  DW_TAG_member
	.dwattr $C$DW$385, DW_AT_type(*$C$DW$T$114)
	.dwattr $C$DW$385, DW_AT_name("TBSTS")
	.dwattr $C$DW$385, DW_AT_TI_symbol_name("_TBSTS")
	.dwattr $C$DW$385, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$385, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$386	.dwtag  DW_TAG_member
	.dwattr $C$DW$386, DW_AT_type(*$C$DW$T$111)
	.dwattr $C$DW$386, DW_AT_name("TBPHS")
	.dwattr $C$DW$386, DW_AT_TI_symbol_name("_TBPHS")
	.dwattr $C$DW$386, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$386, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$387	.dwtag  DW_TAG_member
	.dwattr $C$DW$387, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$387, DW_AT_name("TBCTR")
	.dwattr $C$DW$387, DW_AT_TI_symbol_name("_TBCTR")
	.dwattr $C$DW$387, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$387, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$388	.dwtag  DW_TAG_member
	.dwattr $C$DW$388, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$388, DW_AT_name("TBPRD")
	.dwattr $C$DW$388, DW_AT_TI_symbol_name("_TBPRD")
	.dwattr $C$DW$388, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$388, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$389	.dwtag  DW_TAG_member
	.dwattr $C$DW$389, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$389, DW_AT_name("rsvd1")
	.dwattr $C$DW$389, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$389, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$389, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$390	.dwtag  DW_TAG_member
	.dwattr $C$DW$390, DW_AT_type(*$C$DW$T$59)
	.dwattr $C$DW$390, DW_AT_name("CMPCTL")
	.dwattr $C$DW$390, DW_AT_TI_symbol_name("_CMPCTL")
	.dwattr $C$DW$390, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$390, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$391	.dwtag  DW_TAG_member
	.dwattr $C$DW$391, DW_AT_type(*$C$DW$T$56)
	.dwattr $C$DW$391, DW_AT_name("CMPA")
	.dwattr $C$DW$391, DW_AT_TI_symbol_name("_CMPA")
	.dwattr $C$DW$391, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$391, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$392	.dwtag  DW_TAG_member
	.dwattr $C$DW$392, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$392, DW_AT_name("CMPB")
	.dwattr $C$DW$392, DW_AT_TI_symbol_name("_CMPB")
	.dwattr $C$DW$392, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$392, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$393	.dwtag  DW_TAG_member
	.dwattr $C$DW$393, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$393, DW_AT_name("AQCTLA")
	.dwattr $C$DW$393, DW_AT_TI_symbol_name("_AQCTLA")
	.dwattr $C$DW$393, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$393, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$394	.dwtag  DW_TAG_member
	.dwattr $C$DW$394, DW_AT_type(*$C$DW$T$52)
	.dwattr $C$DW$394, DW_AT_name("AQCTLB")
	.dwattr $C$DW$394, DW_AT_TI_symbol_name("_AQCTLB")
	.dwattr $C$DW$394, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$394, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$395	.dwtag  DW_TAG_member
	.dwattr $C$DW$395, DW_AT_type(*$C$DW$T$54)
	.dwattr $C$DW$395, DW_AT_name("AQSFRC")
	.dwattr $C$DW$395, DW_AT_TI_symbol_name("_AQSFRC")
	.dwattr $C$DW$395, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$395, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$396	.dwtag  DW_TAG_member
	.dwattr $C$DW$396, DW_AT_type(*$C$DW$T$50)
	.dwattr $C$DW$396, DW_AT_name("AQCSFRC")
	.dwattr $C$DW$396, DW_AT_TI_symbol_name("_AQCSFRC")
	.dwattr $C$DW$396, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$396, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$397	.dwtag  DW_TAG_member
	.dwattr $C$DW$397, DW_AT_type(*$C$DW$T$61)
	.dwattr $C$DW$397, DW_AT_name("DBCTL")
	.dwattr $C$DW$397, DW_AT_TI_symbol_name("_DBCTL")
	.dwattr $C$DW$397, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$397, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$398	.dwtag  DW_TAG_member
	.dwattr $C$DW$398, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$398, DW_AT_name("DBRED")
	.dwattr $C$DW$398, DW_AT_TI_symbol_name("_DBRED")
	.dwattr $C$DW$398, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$398, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$399	.dwtag  DW_TAG_member
	.dwattr $C$DW$399, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$399, DW_AT_name("DBFED")
	.dwattr $C$DW$399, DW_AT_TI_symbol_name("_DBFED")
	.dwattr $C$DW$399, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$399, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$400	.dwtag  DW_TAG_member
	.dwattr $C$DW$400, DW_AT_type(*$C$DW$T$126)
	.dwattr $C$DW$400, DW_AT_name("TZSEL")
	.dwattr $C$DW$400, DW_AT_TI_symbol_name("_TZSEL")
	.dwattr $C$DW$400, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$400, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$401	.dwtag  DW_TAG_member
	.dwattr $C$DW$401, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$401, DW_AT_name("rsvd2")
	.dwattr $C$DW$401, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$401, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$401, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$402	.dwtag  DW_TAG_member
	.dwattr $C$DW$402, DW_AT_type(*$C$DW$T$118)
	.dwattr $C$DW$402, DW_AT_name("TZCTL")
	.dwattr $C$DW$402, DW_AT_TI_symbol_name("_TZCTL")
	.dwattr $C$DW$402, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$402, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$403	.dwtag  DW_TAG_member
	.dwattr $C$DW$403, DW_AT_type(*$C$DW$T$120)
	.dwattr $C$DW$403, DW_AT_name("TZEINT")
	.dwattr $C$DW$403, DW_AT_TI_symbol_name("_TZEINT")
	.dwattr $C$DW$403, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$403, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$404	.dwtag  DW_TAG_member
	.dwattr $C$DW$404, DW_AT_type(*$C$DW$T$122)
	.dwattr $C$DW$404, DW_AT_name("TZFLG")
	.dwattr $C$DW$404, DW_AT_TI_symbol_name("_TZFLG")
	.dwattr $C$DW$404, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$404, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$405	.dwtag  DW_TAG_member
	.dwattr $C$DW$405, DW_AT_type(*$C$DW$T$116)
	.dwattr $C$DW$405, DW_AT_name("TZCLR")
	.dwattr $C$DW$405, DW_AT_TI_symbol_name("_TZCLR")
	.dwattr $C$DW$405, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$405, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$406	.dwtag  DW_TAG_member
	.dwattr $C$DW$406, DW_AT_type(*$C$DW$T$124)
	.dwattr $C$DW$406, DW_AT_name("TZFRC")
	.dwattr $C$DW$406, DW_AT_TI_symbol_name("_TZFRC")
	.dwattr $C$DW$406, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$406, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$407	.dwtag  DW_TAG_member
	.dwattr $C$DW$407, DW_AT_type(*$C$DW$T$72)
	.dwattr $C$DW$407, DW_AT_name("ETSEL")
	.dwattr $C$DW$407, DW_AT_TI_symbol_name("_ETSEL")
	.dwattr $C$DW$407, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$407, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$408	.dwtag  DW_TAG_member
	.dwattr $C$DW$408, DW_AT_type(*$C$DW$T$70)
	.dwattr $C$DW$408, DW_AT_name("ETPS")
	.dwattr $C$DW$408, DW_AT_TI_symbol_name("_ETPS")
	.dwattr $C$DW$408, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$408, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$409	.dwtag  DW_TAG_member
	.dwattr $C$DW$409, DW_AT_type(*$C$DW$T$66)
	.dwattr $C$DW$409, DW_AT_name("ETFLG")
	.dwattr $C$DW$409, DW_AT_TI_symbol_name("_ETFLG")
	.dwattr $C$DW$409, DW_AT_data_member_location[DW_OP_plus_uconst 0x1b]
	.dwattr $C$DW$409, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$410	.dwtag  DW_TAG_member
	.dwattr $C$DW$410, DW_AT_type(*$C$DW$T$64)
	.dwattr $C$DW$410, DW_AT_name("ETCLR")
	.dwattr $C$DW$410, DW_AT_TI_symbol_name("_ETCLR")
	.dwattr $C$DW$410, DW_AT_data_member_location[DW_OP_plus_uconst 0x1c]
	.dwattr $C$DW$410, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$411	.dwtag  DW_TAG_member
	.dwattr $C$DW$411, DW_AT_type(*$C$DW$T$68)
	.dwattr $C$DW$411, DW_AT_name("ETFRC")
	.dwattr $C$DW$411, DW_AT_TI_symbol_name("_ETFRC")
	.dwattr $C$DW$411, DW_AT_data_member_location[DW_OP_plus_uconst 0x1d]
	.dwattr $C$DW$411, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$412	.dwtag  DW_TAG_member
	.dwattr $C$DW$412, DW_AT_type(*$C$DW$T$84)
	.dwattr $C$DW$412, DW_AT_name("PCCTL")
	.dwattr $C$DW$412, DW_AT_TI_symbol_name("_PCCTL")
	.dwattr $C$DW$412, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$412, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$413	.dwtag  DW_TAG_member
	.dwattr $C$DW$413, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$413, DW_AT_name("rsvd3")
	.dwattr $C$DW$413, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$413, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$413, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$414	.dwtag  DW_TAG_member
	.dwattr $C$DW$414, DW_AT_type(*$C$DW$T$76)
	.dwattr $C$DW$414, DW_AT_name("HRCNFG")
	.dwattr $C$DW$414, DW_AT_TI_symbol_name("_HRCNFG")
	.dwattr $C$DW$414, DW_AT_data_member_location[DW_OP_plus_uconst 0x20]
	.dwattr $C$DW$414, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$62

$C$DW$415	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$415, DW_AT_type(*$C$DW$T$62)

$C$DW$T$150	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$150, DW_AT_type(*$C$DW$415)


$C$DW$T$63	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$63, DW_AT_name("ETCLR_BITS")
	.dwattr $C$DW$T$63, DW_AT_byte_size(0x01)
$C$DW$416	.dwtag  DW_TAG_member
	.dwattr $C$DW$416, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$416, DW_AT_name("INT")
	.dwattr $C$DW$416, DW_AT_TI_symbol_name("_INT")
	.dwattr $C$DW$416, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$416, DW_AT_bit_size(0x01)
	.dwattr $C$DW$416, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$416, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$417	.dwtag  DW_TAG_member
	.dwattr $C$DW$417, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$417, DW_AT_name("rsvd1")
	.dwattr $C$DW$417, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$417, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$417, DW_AT_bit_size(0x01)
	.dwattr $C$DW$417, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$417, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$418	.dwtag  DW_TAG_member
	.dwattr $C$DW$418, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$418, DW_AT_name("SOCA")
	.dwattr $C$DW$418, DW_AT_TI_symbol_name("_SOCA")
	.dwattr $C$DW$418, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$418, DW_AT_bit_size(0x01)
	.dwattr $C$DW$418, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$418, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$419	.dwtag  DW_TAG_member
	.dwattr $C$DW$419, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$419, DW_AT_name("SOCB")
	.dwattr $C$DW$419, DW_AT_TI_symbol_name("_SOCB")
	.dwattr $C$DW$419, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$419, DW_AT_bit_size(0x01)
	.dwattr $C$DW$419, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$419, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$420	.dwtag  DW_TAG_member
	.dwattr $C$DW$420, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$420, DW_AT_name("rsvd2")
	.dwattr $C$DW$420, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$420, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$420, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$420, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$420, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$63


$C$DW$T$64	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$64, DW_AT_name("ETCLR_REG")
	.dwattr $C$DW$T$64, DW_AT_byte_size(0x01)
$C$DW$421	.dwtag  DW_TAG_member
	.dwattr $C$DW$421, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$421, DW_AT_name("all")
	.dwattr $C$DW$421, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$421, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$421, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$422	.dwtag  DW_TAG_member
	.dwattr $C$DW$422, DW_AT_type(*$C$DW$T$63)
	.dwattr $C$DW$422, DW_AT_name("bit")
	.dwattr $C$DW$422, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$422, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$422, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$64


$C$DW$T$65	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$65, DW_AT_name("ETFLG_BITS")
	.dwattr $C$DW$T$65, DW_AT_byte_size(0x01)
$C$DW$423	.dwtag  DW_TAG_member
	.dwattr $C$DW$423, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$423, DW_AT_name("INT")
	.dwattr $C$DW$423, DW_AT_TI_symbol_name("_INT")
	.dwattr $C$DW$423, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$423, DW_AT_bit_size(0x01)
	.dwattr $C$DW$423, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$423, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$424	.dwtag  DW_TAG_member
	.dwattr $C$DW$424, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$424, DW_AT_name("rsvd1")
	.dwattr $C$DW$424, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$424, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$424, DW_AT_bit_size(0x01)
	.dwattr $C$DW$424, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$424, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$425	.dwtag  DW_TAG_member
	.dwattr $C$DW$425, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$425, DW_AT_name("SOCA")
	.dwattr $C$DW$425, DW_AT_TI_symbol_name("_SOCA")
	.dwattr $C$DW$425, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$425, DW_AT_bit_size(0x01)
	.dwattr $C$DW$425, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$425, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$426	.dwtag  DW_TAG_member
	.dwattr $C$DW$426, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$426, DW_AT_name("SOCB")
	.dwattr $C$DW$426, DW_AT_TI_symbol_name("_SOCB")
	.dwattr $C$DW$426, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$426, DW_AT_bit_size(0x01)
	.dwattr $C$DW$426, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$426, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$427	.dwtag  DW_TAG_member
	.dwattr $C$DW$427, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$427, DW_AT_name("rsvd2")
	.dwattr $C$DW$427, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$427, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$427, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$427, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$427, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$65


$C$DW$T$66	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$66, DW_AT_name("ETFLG_REG")
	.dwattr $C$DW$T$66, DW_AT_byte_size(0x01)
$C$DW$428	.dwtag  DW_TAG_member
	.dwattr $C$DW$428, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$428, DW_AT_name("all")
	.dwattr $C$DW$428, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$428, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$428, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$429	.dwtag  DW_TAG_member
	.dwattr $C$DW$429, DW_AT_type(*$C$DW$T$65)
	.dwattr $C$DW$429, DW_AT_name("bit")
	.dwattr $C$DW$429, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$429, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$429, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$66


$C$DW$T$67	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$67, DW_AT_name("ETFRC_BITS")
	.dwattr $C$DW$T$67, DW_AT_byte_size(0x01)
$C$DW$430	.dwtag  DW_TAG_member
	.dwattr $C$DW$430, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$430, DW_AT_name("INT")
	.dwattr $C$DW$430, DW_AT_TI_symbol_name("_INT")
	.dwattr $C$DW$430, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$430, DW_AT_bit_size(0x01)
	.dwattr $C$DW$430, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$430, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$431	.dwtag  DW_TAG_member
	.dwattr $C$DW$431, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$431, DW_AT_name("rsvd1")
	.dwattr $C$DW$431, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$431, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$431, DW_AT_bit_size(0x01)
	.dwattr $C$DW$431, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$431, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$432	.dwtag  DW_TAG_member
	.dwattr $C$DW$432, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$432, DW_AT_name("SOCA")
	.dwattr $C$DW$432, DW_AT_TI_symbol_name("_SOCA")
	.dwattr $C$DW$432, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$432, DW_AT_bit_size(0x01)
	.dwattr $C$DW$432, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$432, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$433	.dwtag  DW_TAG_member
	.dwattr $C$DW$433, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$433, DW_AT_name("SOCB")
	.dwattr $C$DW$433, DW_AT_TI_symbol_name("_SOCB")
	.dwattr $C$DW$433, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$433, DW_AT_bit_size(0x01)
	.dwattr $C$DW$433, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$433, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$434	.dwtag  DW_TAG_member
	.dwattr $C$DW$434, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$434, DW_AT_name("rsvd2")
	.dwattr $C$DW$434, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$434, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$434, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$434, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$434, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$67


$C$DW$T$68	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$68, DW_AT_name("ETFRC_REG")
	.dwattr $C$DW$T$68, DW_AT_byte_size(0x01)
$C$DW$435	.dwtag  DW_TAG_member
	.dwattr $C$DW$435, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$435, DW_AT_name("all")
	.dwattr $C$DW$435, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$435, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$435, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$436	.dwtag  DW_TAG_member
	.dwattr $C$DW$436, DW_AT_type(*$C$DW$T$67)
	.dwattr $C$DW$436, DW_AT_name("bit")
	.dwattr $C$DW$436, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$436, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$436, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$68


$C$DW$T$69	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$69, DW_AT_name("ETPS_BITS")
	.dwattr $C$DW$T$69, DW_AT_byte_size(0x01)
$C$DW$437	.dwtag  DW_TAG_member
	.dwattr $C$DW$437, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$437, DW_AT_name("INTPRD")
	.dwattr $C$DW$437, DW_AT_TI_symbol_name("_INTPRD")
	.dwattr $C$DW$437, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$437, DW_AT_bit_size(0x02)
	.dwattr $C$DW$437, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$437, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$438	.dwtag  DW_TAG_member
	.dwattr $C$DW$438, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$438, DW_AT_name("INTCNT")
	.dwattr $C$DW$438, DW_AT_TI_symbol_name("_INTCNT")
	.dwattr $C$DW$438, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$438, DW_AT_bit_size(0x02)
	.dwattr $C$DW$438, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$438, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$439	.dwtag  DW_TAG_member
	.dwattr $C$DW$439, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$439, DW_AT_name("rsvd1")
	.dwattr $C$DW$439, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$439, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$439, DW_AT_bit_size(0x04)
	.dwattr $C$DW$439, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$439, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$440	.dwtag  DW_TAG_member
	.dwattr $C$DW$440, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$440, DW_AT_name("SOCAPRD")
	.dwattr $C$DW$440, DW_AT_TI_symbol_name("_SOCAPRD")
	.dwattr $C$DW$440, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$440, DW_AT_bit_size(0x02)
	.dwattr $C$DW$440, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$440, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$441	.dwtag  DW_TAG_member
	.dwattr $C$DW$441, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$441, DW_AT_name("SOCACNT")
	.dwattr $C$DW$441, DW_AT_TI_symbol_name("_SOCACNT")
	.dwattr $C$DW$441, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$441, DW_AT_bit_size(0x02)
	.dwattr $C$DW$441, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$441, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$442	.dwtag  DW_TAG_member
	.dwattr $C$DW$442, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$442, DW_AT_name("SOCBPRD")
	.dwattr $C$DW$442, DW_AT_TI_symbol_name("_SOCBPRD")
	.dwattr $C$DW$442, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$442, DW_AT_bit_size(0x02)
	.dwattr $C$DW$442, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$442, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$443	.dwtag  DW_TAG_member
	.dwattr $C$DW$443, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$443, DW_AT_name("SOCBCNT")
	.dwattr $C$DW$443, DW_AT_TI_symbol_name("_SOCBCNT")
	.dwattr $C$DW$443, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$443, DW_AT_bit_size(0x02)
	.dwattr $C$DW$443, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$443, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$69


$C$DW$T$70	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$70, DW_AT_name("ETPS_REG")
	.dwattr $C$DW$T$70, DW_AT_byte_size(0x01)
$C$DW$444	.dwtag  DW_TAG_member
	.dwattr $C$DW$444, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$444, DW_AT_name("all")
	.dwattr $C$DW$444, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$444, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$444, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$445	.dwtag  DW_TAG_member
	.dwattr $C$DW$445, DW_AT_type(*$C$DW$T$69)
	.dwattr $C$DW$445, DW_AT_name("bit")
	.dwattr $C$DW$445, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$445, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$445, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$70


$C$DW$T$71	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$71, DW_AT_name("ETSEL_BITS")
	.dwattr $C$DW$T$71, DW_AT_byte_size(0x01)
$C$DW$446	.dwtag  DW_TAG_member
	.dwattr $C$DW$446, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$446, DW_AT_name("INTSEL")
	.dwattr $C$DW$446, DW_AT_TI_symbol_name("_INTSEL")
	.dwattr $C$DW$446, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$446, DW_AT_bit_size(0x03)
	.dwattr $C$DW$446, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$446, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$447	.dwtag  DW_TAG_member
	.dwattr $C$DW$447, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$447, DW_AT_name("INTEN")
	.dwattr $C$DW$447, DW_AT_TI_symbol_name("_INTEN")
	.dwattr $C$DW$447, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$447, DW_AT_bit_size(0x01)
	.dwattr $C$DW$447, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$447, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$448	.dwtag  DW_TAG_member
	.dwattr $C$DW$448, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$448, DW_AT_name("rsvd1")
	.dwattr $C$DW$448, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$448, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$448, DW_AT_bit_size(0x04)
	.dwattr $C$DW$448, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$448, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$449	.dwtag  DW_TAG_member
	.dwattr $C$DW$449, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$449, DW_AT_name("SOCASEL")
	.dwattr $C$DW$449, DW_AT_TI_symbol_name("_SOCASEL")
	.dwattr $C$DW$449, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$449, DW_AT_bit_size(0x03)
	.dwattr $C$DW$449, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$449, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$450	.dwtag  DW_TAG_member
	.dwattr $C$DW$450, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$450, DW_AT_name("SOCAEN")
	.dwattr $C$DW$450, DW_AT_TI_symbol_name("_SOCAEN")
	.dwattr $C$DW$450, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$450, DW_AT_bit_size(0x01)
	.dwattr $C$DW$450, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$450, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$451	.dwtag  DW_TAG_member
	.dwattr $C$DW$451, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$451, DW_AT_name("SOCBSEL")
	.dwattr $C$DW$451, DW_AT_TI_symbol_name("_SOCBSEL")
	.dwattr $C$DW$451, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$451, DW_AT_bit_size(0x03)
	.dwattr $C$DW$451, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$451, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$452	.dwtag  DW_TAG_member
	.dwattr $C$DW$452, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$452, DW_AT_name("SOCBEN")
	.dwattr $C$DW$452, DW_AT_TI_symbol_name("_SOCBEN")
	.dwattr $C$DW$452, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$452, DW_AT_bit_size(0x01)
	.dwattr $C$DW$452, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$452, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$71


$C$DW$T$72	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$72, DW_AT_name("ETSEL_REG")
	.dwattr $C$DW$T$72, DW_AT_byte_size(0x01)
$C$DW$453	.dwtag  DW_TAG_member
	.dwattr $C$DW$453, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$453, DW_AT_name("all")
	.dwattr $C$DW$453, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$453, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$453, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$454	.dwtag  DW_TAG_member
	.dwattr $C$DW$454, DW_AT_type(*$C$DW$T$71)
	.dwattr $C$DW$454, DW_AT_name("bit")
	.dwattr $C$DW$454, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$454, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$454, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$72


$C$DW$T$73	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$73, DW_AT_name("HISPCP_BITS")
	.dwattr $C$DW$T$73, DW_AT_byte_size(0x01)
$C$DW$455	.dwtag  DW_TAG_member
	.dwattr $C$DW$455, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$455, DW_AT_name("HSPCLK")
	.dwattr $C$DW$455, DW_AT_TI_symbol_name("_HSPCLK")
	.dwattr $C$DW$455, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$455, DW_AT_bit_size(0x03)
	.dwattr $C$DW$455, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$455, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$456	.dwtag  DW_TAG_member
	.dwattr $C$DW$456, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$456, DW_AT_name("rsvd1")
	.dwattr $C$DW$456, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$456, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$456, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$456, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$456, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$73


$C$DW$T$74	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$74, DW_AT_name("HISPCP_REG")
	.dwattr $C$DW$T$74, DW_AT_byte_size(0x01)
$C$DW$457	.dwtag  DW_TAG_member
	.dwattr $C$DW$457, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$457, DW_AT_name("all")
	.dwattr $C$DW$457, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$457, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$457, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$458	.dwtag  DW_TAG_member
	.dwattr $C$DW$458, DW_AT_type(*$C$DW$T$73)
	.dwattr $C$DW$458, DW_AT_name("bit")
	.dwattr $C$DW$458, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$458, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$458, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$74


$C$DW$T$75	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$75, DW_AT_name("HRCNFG_BITS")
	.dwattr $C$DW$T$75, DW_AT_byte_size(0x01)
$C$DW$459	.dwtag  DW_TAG_member
	.dwattr $C$DW$459, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$459, DW_AT_name("EDGMODE")
	.dwattr $C$DW$459, DW_AT_TI_symbol_name("_EDGMODE")
	.dwattr $C$DW$459, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$459, DW_AT_bit_size(0x02)
	.dwattr $C$DW$459, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$459, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$460	.dwtag  DW_TAG_member
	.dwattr $C$DW$460, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$460, DW_AT_name("CTLMODE")
	.dwattr $C$DW$460, DW_AT_TI_symbol_name("_CTLMODE")
	.dwattr $C$DW$460, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$460, DW_AT_bit_size(0x01)
	.dwattr $C$DW$460, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$460, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$461	.dwtag  DW_TAG_member
	.dwattr $C$DW$461, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$461, DW_AT_name("HRLOAD")
	.dwattr $C$DW$461, DW_AT_TI_symbol_name("_HRLOAD")
	.dwattr $C$DW$461, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$461, DW_AT_bit_size(0x01)
	.dwattr $C$DW$461, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$461, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$462	.dwtag  DW_TAG_member
	.dwattr $C$DW$462, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$462, DW_AT_name("rsvd1")
	.dwattr $C$DW$462, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$462, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$462, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$462, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$462, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$75


$C$DW$T$76	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$76, DW_AT_name("HRCNFG_REG")
	.dwattr $C$DW$T$76, DW_AT_byte_size(0x01)
$C$DW$463	.dwtag  DW_TAG_member
	.dwattr $C$DW$463, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$463, DW_AT_name("all")
	.dwattr $C$DW$463, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$463, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$463, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$464	.dwtag  DW_TAG_member
	.dwattr $C$DW$464, DW_AT_type(*$C$DW$T$75)
	.dwattr $C$DW$464, DW_AT_name("bit")
	.dwattr $C$DW$464, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$464, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$464, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$76


$C$DW$T$77	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$77, DW_AT_name("LOSPCP_BITS")
	.dwattr $C$DW$T$77, DW_AT_byte_size(0x01)
$C$DW$465	.dwtag  DW_TAG_member
	.dwattr $C$DW$465, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$465, DW_AT_name("LSPCLK")
	.dwattr $C$DW$465, DW_AT_TI_symbol_name("_LSPCLK")
	.dwattr $C$DW$465, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$465, DW_AT_bit_size(0x03)
	.dwattr $C$DW$465, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$465, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$466	.dwtag  DW_TAG_member
	.dwattr $C$DW$466, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$466, DW_AT_name("rsvd1")
	.dwattr $C$DW$466, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$466, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$466, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$466, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$466, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$77


$C$DW$T$78	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$78, DW_AT_name("LOSPCP_REG")
	.dwattr $C$DW$T$78, DW_AT_byte_size(0x01)
$C$DW$467	.dwtag  DW_TAG_member
	.dwattr $C$DW$467, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$467, DW_AT_name("all")
	.dwattr $C$DW$467, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$467, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$467, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$468	.dwtag  DW_TAG_member
	.dwattr $C$DW$468, DW_AT_type(*$C$DW$T$77)
	.dwattr $C$DW$468, DW_AT_name("bit")
	.dwattr $C$DW$468, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$468, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$468, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$78


$C$DW$T$79	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$79, DW_AT_name("LPMCR0_BITS")
	.dwattr $C$DW$T$79, DW_AT_byte_size(0x01)
$C$DW$469	.dwtag  DW_TAG_member
	.dwattr $C$DW$469, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$469, DW_AT_name("LPM")
	.dwattr $C$DW$469, DW_AT_TI_symbol_name("_LPM")
	.dwattr $C$DW$469, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$469, DW_AT_bit_size(0x02)
	.dwattr $C$DW$469, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$469, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$470	.dwtag  DW_TAG_member
	.dwattr $C$DW$470, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$470, DW_AT_name("QUALSTDBY")
	.dwattr $C$DW$470, DW_AT_TI_symbol_name("_QUALSTDBY")
	.dwattr $C$DW$470, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$470, DW_AT_bit_size(0x06)
	.dwattr $C$DW$470, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$470, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$471	.dwtag  DW_TAG_member
	.dwattr $C$DW$471, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$471, DW_AT_name("rsvd1")
	.dwattr $C$DW$471, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$471, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$471, DW_AT_bit_size(0x07)
	.dwattr $C$DW$471, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$471, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$472	.dwtag  DW_TAG_member
	.dwattr $C$DW$472, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$472, DW_AT_name("WDINTE")
	.dwattr $C$DW$472, DW_AT_TI_symbol_name("_WDINTE")
	.dwattr $C$DW$472, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$472, DW_AT_bit_size(0x01)
	.dwattr $C$DW$472, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$472, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$79


$C$DW$T$80	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$80, DW_AT_name("LPMCR0_REG")
	.dwattr $C$DW$T$80, DW_AT_byte_size(0x01)
$C$DW$473	.dwtag  DW_TAG_member
	.dwattr $C$DW$473, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$473, DW_AT_name("all")
	.dwattr $C$DW$473, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$473, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$473, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$474	.dwtag  DW_TAG_member
	.dwattr $C$DW$474, DW_AT_type(*$C$DW$T$79)
	.dwattr $C$DW$474, DW_AT_name("bit")
	.dwattr $C$DW$474, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$474, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$474, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$80


$C$DW$T$81	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$81, DW_AT_name("MAPCNF_BITS")
	.dwattr $C$DW$T$81, DW_AT_byte_size(0x01)
$C$DW$475	.dwtag  DW_TAG_member
	.dwattr $C$DW$475, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$475, DW_AT_name("MAPEPWM")
	.dwattr $C$DW$475, DW_AT_TI_symbol_name("_MAPEPWM")
	.dwattr $C$DW$475, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$475, DW_AT_bit_size(0x01)
	.dwattr $C$DW$475, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$475, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$476	.dwtag  DW_TAG_member
	.dwattr $C$DW$476, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$476, DW_AT_name("rsvd1")
	.dwattr $C$DW$476, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$476, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$476, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$476, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$476, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$81


$C$DW$T$82	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$82, DW_AT_name("MAPCNF_REG")
	.dwattr $C$DW$T$82, DW_AT_byte_size(0x01)
$C$DW$477	.dwtag  DW_TAG_member
	.dwattr $C$DW$477, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$477, DW_AT_name("all")
	.dwattr $C$DW$477, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$477, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$477, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$478	.dwtag  DW_TAG_member
	.dwattr $C$DW$478, DW_AT_type(*$C$DW$T$81)
	.dwattr $C$DW$478, DW_AT_name("bit")
	.dwattr $C$DW$478, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$478, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$478, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$82


$C$DW$T$83	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$83, DW_AT_name("PCCTL_BITS")
	.dwattr $C$DW$T$83, DW_AT_byte_size(0x01)
$C$DW$479	.dwtag  DW_TAG_member
	.dwattr $C$DW$479, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$479, DW_AT_name("CHPEN")
	.dwattr $C$DW$479, DW_AT_TI_symbol_name("_CHPEN")
	.dwattr $C$DW$479, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$479, DW_AT_bit_size(0x01)
	.dwattr $C$DW$479, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$479, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$480	.dwtag  DW_TAG_member
	.dwattr $C$DW$480, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$480, DW_AT_name("OSHTWTH")
	.dwattr $C$DW$480, DW_AT_TI_symbol_name("_OSHTWTH")
	.dwattr $C$DW$480, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$480, DW_AT_bit_size(0x04)
	.dwattr $C$DW$480, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$480, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$481	.dwtag  DW_TAG_member
	.dwattr $C$DW$481, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$481, DW_AT_name("CHPFREQ")
	.dwattr $C$DW$481, DW_AT_TI_symbol_name("_CHPFREQ")
	.dwattr $C$DW$481, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$481, DW_AT_bit_size(0x03)
	.dwattr $C$DW$481, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$481, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$482	.dwtag  DW_TAG_member
	.dwattr $C$DW$482, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$482, DW_AT_name("CHPDUTY")
	.dwattr $C$DW$482, DW_AT_TI_symbol_name("_CHPDUTY")
	.dwattr $C$DW$482, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$482, DW_AT_bit_size(0x03)
	.dwattr $C$DW$482, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$482, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$483	.dwtag  DW_TAG_member
	.dwattr $C$DW$483, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$483, DW_AT_name("rsvd1")
	.dwattr $C$DW$483, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$483, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$483, DW_AT_bit_size(0x05)
	.dwattr $C$DW$483, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$483, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$83


$C$DW$T$84	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$84, DW_AT_name("PCCTL_REG")
	.dwattr $C$DW$T$84, DW_AT_byte_size(0x01)
$C$DW$484	.dwtag  DW_TAG_member
	.dwattr $C$DW$484, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$484, DW_AT_name("all")
	.dwattr $C$DW$484, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$484, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$484, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$485	.dwtag  DW_TAG_member
	.dwattr $C$DW$485, DW_AT_type(*$C$DW$T$83)
	.dwattr $C$DW$485, DW_AT_name("bit")
	.dwattr $C$DW$485, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$485, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$485, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$84


$C$DW$T$85	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$85, DW_AT_name("PCLKCR0_BITS")
	.dwattr $C$DW$T$85, DW_AT_byte_size(0x01)
$C$DW$486	.dwtag  DW_TAG_member
	.dwattr $C$DW$486, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$486, DW_AT_name("rsvd1")
	.dwattr $C$DW$486, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$486, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$486, DW_AT_bit_size(0x02)
	.dwattr $C$DW$486, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$486, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$487	.dwtag  DW_TAG_member
	.dwattr $C$DW$487, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$487, DW_AT_name("TBCLKSYNC")
	.dwattr $C$DW$487, DW_AT_TI_symbol_name("_TBCLKSYNC")
	.dwattr $C$DW$487, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$487, DW_AT_bit_size(0x01)
	.dwattr $C$DW$487, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$487, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$488	.dwtag  DW_TAG_member
	.dwattr $C$DW$488, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$488, DW_AT_name("ADCENCLK")
	.dwattr $C$DW$488, DW_AT_TI_symbol_name("_ADCENCLK")
	.dwattr $C$DW$488, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$488, DW_AT_bit_size(0x01)
	.dwattr $C$DW$488, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$488, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$489	.dwtag  DW_TAG_member
	.dwattr $C$DW$489, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$489, DW_AT_name("I2CAENCLK")
	.dwattr $C$DW$489, DW_AT_TI_symbol_name("_I2CAENCLK")
	.dwattr $C$DW$489, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$489, DW_AT_bit_size(0x01)
	.dwattr $C$DW$489, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$489, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$490	.dwtag  DW_TAG_member
	.dwattr $C$DW$490, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$490, DW_AT_name("SCICENCLK")
	.dwattr $C$DW$490, DW_AT_TI_symbol_name("_SCICENCLK")
	.dwattr $C$DW$490, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$490, DW_AT_bit_size(0x01)
	.dwattr $C$DW$490, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$490, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$491	.dwtag  DW_TAG_member
	.dwattr $C$DW$491, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$491, DW_AT_name("rsvd2")
	.dwattr $C$DW$491, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$491, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$491, DW_AT_bit_size(0x02)
	.dwattr $C$DW$491, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$491, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$492	.dwtag  DW_TAG_member
	.dwattr $C$DW$492, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$492, DW_AT_name("SPIAENCLK")
	.dwattr $C$DW$492, DW_AT_TI_symbol_name("_SPIAENCLK")
	.dwattr $C$DW$492, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$492, DW_AT_bit_size(0x01)
	.dwattr $C$DW$492, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$492, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$493	.dwtag  DW_TAG_member
	.dwattr $C$DW$493, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$493, DW_AT_name("rsvd3")
	.dwattr $C$DW$493, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$493, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$493, DW_AT_bit_size(0x01)
	.dwattr $C$DW$493, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$493, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$494	.dwtag  DW_TAG_member
	.dwattr $C$DW$494, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$494, DW_AT_name("SCIAENCLK")
	.dwattr $C$DW$494, DW_AT_TI_symbol_name("_SCIAENCLK")
	.dwattr $C$DW$494, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$494, DW_AT_bit_size(0x01)
	.dwattr $C$DW$494, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$494, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$495	.dwtag  DW_TAG_member
	.dwattr $C$DW$495, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$495, DW_AT_name("SCIBENCLK")
	.dwattr $C$DW$495, DW_AT_TI_symbol_name("_SCIBENCLK")
	.dwattr $C$DW$495, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$495, DW_AT_bit_size(0x01)
	.dwattr $C$DW$495, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$495, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$496	.dwtag  DW_TAG_member
	.dwattr $C$DW$496, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$496, DW_AT_name("MCBSPAENCLK")
	.dwattr $C$DW$496, DW_AT_TI_symbol_name("_MCBSPAENCLK")
	.dwattr $C$DW$496, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$496, DW_AT_bit_size(0x01)
	.dwattr $C$DW$496, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$496, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$497	.dwtag  DW_TAG_member
	.dwattr $C$DW$497, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$497, DW_AT_name("MCBSPBENCLK")
	.dwattr $C$DW$497, DW_AT_TI_symbol_name("_MCBSPBENCLK")
	.dwattr $C$DW$497, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$497, DW_AT_bit_size(0x01)
	.dwattr $C$DW$497, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$497, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$498	.dwtag  DW_TAG_member
	.dwattr $C$DW$498, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$498, DW_AT_name("ECANAENCLK")
	.dwattr $C$DW$498, DW_AT_TI_symbol_name("_ECANAENCLK")
	.dwattr $C$DW$498, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$498, DW_AT_bit_size(0x01)
	.dwattr $C$DW$498, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$498, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$499	.dwtag  DW_TAG_member
	.dwattr $C$DW$499, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$499, DW_AT_name("ECANBENCLK")
	.dwattr $C$DW$499, DW_AT_TI_symbol_name("_ECANBENCLK")
	.dwattr $C$DW$499, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$499, DW_AT_bit_size(0x01)
	.dwattr $C$DW$499, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$499, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$85


$C$DW$T$86	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$86, DW_AT_name("PCLKCR0_REG")
	.dwattr $C$DW$T$86, DW_AT_byte_size(0x01)
$C$DW$500	.dwtag  DW_TAG_member
	.dwattr $C$DW$500, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$500, DW_AT_name("all")
	.dwattr $C$DW$500, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$500, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$500, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$501	.dwtag  DW_TAG_member
	.dwattr $C$DW$501, DW_AT_type(*$C$DW$T$85)
	.dwattr $C$DW$501, DW_AT_name("bit")
	.dwattr $C$DW$501, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$501, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$501, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$86


$C$DW$T$87	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$87, DW_AT_name("PCLKCR1_BITS")
	.dwattr $C$DW$T$87, DW_AT_byte_size(0x01)
$C$DW$502	.dwtag  DW_TAG_member
	.dwattr $C$DW$502, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$502, DW_AT_name("EPWM1ENCLK")
	.dwattr $C$DW$502, DW_AT_TI_symbol_name("_EPWM1ENCLK")
	.dwattr $C$DW$502, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$502, DW_AT_bit_size(0x01)
	.dwattr $C$DW$502, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$502, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$503	.dwtag  DW_TAG_member
	.dwattr $C$DW$503, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$503, DW_AT_name("EPWM2ENCLK")
	.dwattr $C$DW$503, DW_AT_TI_symbol_name("_EPWM2ENCLK")
	.dwattr $C$DW$503, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$503, DW_AT_bit_size(0x01)
	.dwattr $C$DW$503, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$503, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$504	.dwtag  DW_TAG_member
	.dwattr $C$DW$504, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$504, DW_AT_name("EPWM3ENCLK")
	.dwattr $C$DW$504, DW_AT_TI_symbol_name("_EPWM3ENCLK")
	.dwattr $C$DW$504, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$504, DW_AT_bit_size(0x01)
	.dwattr $C$DW$504, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$504, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$505	.dwtag  DW_TAG_member
	.dwattr $C$DW$505, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$505, DW_AT_name("EPWM4ENCLK")
	.dwattr $C$DW$505, DW_AT_TI_symbol_name("_EPWM4ENCLK")
	.dwattr $C$DW$505, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$505, DW_AT_bit_size(0x01)
	.dwattr $C$DW$505, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$505, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$506	.dwtag  DW_TAG_member
	.dwattr $C$DW$506, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$506, DW_AT_name("EPWM5ENCLK")
	.dwattr $C$DW$506, DW_AT_TI_symbol_name("_EPWM5ENCLK")
	.dwattr $C$DW$506, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$506, DW_AT_bit_size(0x01)
	.dwattr $C$DW$506, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$506, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$507	.dwtag  DW_TAG_member
	.dwattr $C$DW$507, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$507, DW_AT_name("EPWM6ENCLK")
	.dwattr $C$DW$507, DW_AT_TI_symbol_name("_EPWM6ENCLK")
	.dwattr $C$DW$507, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$507, DW_AT_bit_size(0x01)
	.dwattr $C$DW$507, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$507, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$508	.dwtag  DW_TAG_member
	.dwattr $C$DW$508, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$508, DW_AT_name("rsvd1")
	.dwattr $C$DW$508, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$508, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$508, DW_AT_bit_size(0x02)
	.dwattr $C$DW$508, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$508, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$509	.dwtag  DW_TAG_member
	.dwattr $C$DW$509, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$509, DW_AT_name("ECAP1ENCLK")
	.dwattr $C$DW$509, DW_AT_TI_symbol_name("_ECAP1ENCLK")
	.dwattr $C$DW$509, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$509, DW_AT_bit_size(0x01)
	.dwattr $C$DW$509, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$509, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$510	.dwtag  DW_TAG_member
	.dwattr $C$DW$510, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$510, DW_AT_name("ECAP2ENCLK")
	.dwattr $C$DW$510, DW_AT_TI_symbol_name("_ECAP2ENCLK")
	.dwattr $C$DW$510, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$510, DW_AT_bit_size(0x01)
	.dwattr $C$DW$510, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$510, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$511	.dwtag  DW_TAG_member
	.dwattr $C$DW$511, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$511, DW_AT_name("ECAP3ENCLK")
	.dwattr $C$DW$511, DW_AT_TI_symbol_name("_ECAP3ENCLK")
	.dwattr $C$DW$511, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$511, DW_AT_bit_size(0x01)
	.dwattr $C$DW$511, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$511, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$512	.dwtag  DW_TAG_member
	.dwattr $C$DW$512, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$512, DW_AT_name("ECAP4ENCLK")
	.dwattr $C$DW$512, DW_AT_TI_symbol_name("_ECAP4ENCLK")
	.dwattr $C$DW$512, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$512, DW_AT_bit_size(0x01)
	.dwattr $C$DW$512, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$512, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$513	.dwtag  DW_TAG_member
	.dwattr $C$DW$513, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$513, DW_AT_name("ECAP5ENCLK")
	.dwattr $C$DW$513, DW_AT_TI_symbol_name("_ECAP5ENCLK")
	.dwattr $C$DW$513, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$513, DW_AT_bit_size(0x01)
	.dwattr $C$DW$513, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$513, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$514	.dwtag  DW_TAG_member
	.dwattr $C$DW$514, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$514, DW_AT_name("ECAP6ENCLK")
	.dwattr $C$DW$514, DW_AT_TI_symbol_name("_ECAP6ENCLK")
	.dwattr $C$DW$514, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$514, DW_AT_bit_size(0x01)
	.dwattr $C$DW$514, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$514, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$515	.dwtag  DW_TAG_member
	.dwattr $C$DW$515, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$515, DW_AT_name("EQEP1ENCLK")
	.dwattr $C$DW$515, DW_AT_TI_symbol_name("_EQEP1ENCLK")
	.dwattr $C$DW$515, DW_AT_bit_offset(0x01)
	.dwattr $C$DW$515, DW_AT_bit_size(0x01)
	.dwattr $C$DW$515, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$515, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$516	.dwtag  DW_TAG_member
	.dwattr $C$DW$516, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$516, DW_AT_name("EQEP2ENCLK")
	.dwattr $C$DW$516, DW_AT_TI_symbol_name("_EQEP2ENCLK")
	.dwattr $C$DW$516, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$516, DW_AT_bit_size(0x01)
	.dwattr $C$DW$516, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$516, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$87


$C$DW$T$88	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$88, DW_AT_name("PCLKCR1_REG")
	.dwattr $C$DW$T$88, DW_AT_byte_size(0x01)
$C$DW$517	.dwtag  DW_TAG_member
	.dwattr $C$DW$517, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$517, DW_AT_name("all")
	.dwattr $C$DW$517, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$517, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$517, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$518	.dwtag  DW_TAG_member
	.dwattr $C$DW$518, DW_AT_type(*$C$DW$T$87)
	.dwattr $C$DW$518, DW_AT_name("bit")
	.dwattr $C$DW$518, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$518, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$518, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$88


$C$DW$T$89	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$89, DW_AT_name("PCLKCR3_BITS")
	.dwattr $C$DW$T$89, DW_AT_byte_size(0x01)
$C$DW$519	.dwtag  DW_TAG_member
	.dwattr $C$DW$519, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$519, DW_AT_name("rsvd1")
	.dwattr $C$DW$519, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$519, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$519, DW_AT_bit_size(0x08)
	.dwattr $C$DW$519, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$519, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$520	.dwtag  DW_TAG_member
	.dwattr $C$DW$520, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$520, DW_AT_name("CPUTIMER0ENCLK")
	.dwattr $C$DW$520, DW_AT_TI_symbol_name("_CPUTIMER0ENCLK")
	.dwattr $C$DW$520, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$520, DW_AT_bit_size(0x01)
	.dwattr $C$DW$520, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$520, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$521	.dwtag  DW_TAG_member
	.dwattr $C$DW$521, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$521, DW_AT_name("CPUTIMER1ENCLK")
	.dwattr $C$DW$521, DW_AT_TI_symbol_name("_CPUTIMER1ENCLK")
	.dwattr $C$DW$521, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$521, DW_AT_bit_size(0x01)
	.dwattr $C$DW$521, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$521, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$522	.dwtag  DW_TAG_member
	.dwattr $C$DW$522, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$522, DW_AT_name("CPUTIMER2ENCLK")
	.dwattr $C$DW$522, DW_AT_TI_symbol_name("_CPUTIMER2ENCLK")
	.dwattr $C$DW$522, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$522, DW_AT_bit_size(0x01)
	.dwattr $C$DW$522, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$522, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$523	.dwtag  DW_TAG_member
	.dwattr $C$DW$523, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$523, DW_AT_name("DMAENCLK")
	.dwattr $C$DW$523, DW_AT_TI_symbol_name("_DMAENCLK")
	.dwattr $C$DW$523, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$523, DW_AT_bit_size(0x01)
	.dwattr $C$DW$523, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$523, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$524	.dwtag  DW_TAG_member
	.dwattr $C$DW$524, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$524, DW_AT_name("XINTFENCLK")
	.dwattr $C$DW$524, DW_AT_TI_symbol_name("_XINTFENCLK")
	.dwattr $C$DW$524, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$524, DW_AT_bit_size(0x01)
	.dwattr $C$DW$524, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$524, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$525	.dwtag  DW_TAG_member
	.dwattr $C$DW$525, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$525, DW_AT_name("GPIOINENCLK")
	.dwattr $C$DW$525, DW_AT_TI_symbol_name("_GPIOINENCLK")
	.dwattr $C$DW$525, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$525, DW_AT_bit_size(0x01)
	.dwattr $C$DW$525, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$525, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$526	.dwtag  DW_TAG_member
	.dwattr $C$DW$526, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$526, DW_AT_name("rsvd2")
	.dwattr $C$DW$526, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$526, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$526, DW_AT_bit_size(0x02)
	.dwattr $C$DW$526, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$526, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$89


$C$DW$T$90	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$90, DW_AT_name("PCLKCR3_REG")
	.dwattr $C$DW$T$90, DW_AT_byte_size(0x01)
$C$DW$527	.dwtag  DW_TAG_member
	.dwattr $C$DW$527, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$527, DW_AT_name("all")
	.dwattr $C$DW$527, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$527, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$527, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$528	.dwtag  DW_TAG_member
	.dwattr $C$DW$528, DW_AT_type(*$C$DW$T$89)
	.dwattr $C$DW$528, DW_AT_name("bit")
	.dwattr $C$DW$528, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$528, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$528, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$90


$C$DW$T$91	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$91, DW_AT_name("PIEACK_BITS")
	.dwattr $C$DW$T$91, DW_AT_byte_size(0x01)
$C$DW$529	.dwtag  DW_TAG_member
	.dwattr $C$DW$529, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$529, DW_AT_name("ACK1")
	.dwattr $C$DW$529, DW_AT_TI_symbol_name("_ACK1")
	.dwattr $C$DW$529, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$529, DW_AT_bit_size(0x01)
	.dwattr $C$DW$529, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$529, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$530	.dwtag  DW_TAG_member
	.dwattr $C$DW$530, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$530, DW_AT_name("ACK2")
	.dwattr $C$DW$530, DW_AT_TI_symbol_name("_ACK2")
	.dwattr $C$DW$530, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$530, DW_AT_bit_size(0x01)
	.dwattr $C$DW$530, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$530, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$531	.dwtag  DW_TAG_member
	.dwattr $C$DW$531, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$531, DW_AT_name("ACK3")
	.dwattr $C$DW$531, DW_AT_TI_symbol_name("_ACK3")
	.dwattr $C$DW$531, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$531, DW_AT_bit_size(0x01)
	.dwattr $C$DW$531, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$531, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$532	.dwtag  DW_TAG_member
	.dwattr $C$DW$532, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$532, DW_AT_name("ACK4")
	.dwattr $C$DW$532, DW_AT_TI_symbol_name("_ACK4")
	.dwattr $C$DW$532, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$532, DW_AT_bit_size(0x01)
	.dwattr $C$DW$532, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$532, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$533	.dwtag  DW_TAG_member
	.dwattr $C$DW$533, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$533, DW_AT_name("ACK5")
	.dwattr $C$DW$533, DW_AT_TI_symbol_name("_ACK5")
	.dwattr $C$DW$533, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$533, DW_AT_bit_size(0x01)
	.dwattr $C$DW$533, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$533, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$534	.dwtag  DW_TAG_member
	.dwattr $C$DW$534, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$534, DW_AT_name("ACK6")
	.dwattr $C$DW$534, DW_AT_TI_symbol_name("_ACK6")
	.dwattr $C$DW$534, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$534, DW_AT_bit_size(0x01)
	.dwattr $C$DW$534, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$534, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$535	.dwtag  DW_TAG_member
	.dwattr $C$DW$535, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$535, DW_AT_name("ACK7")
	.dwattr $C$DW$535, DW_AT_TI_symbol_name("_ACK7")
	.dwattr $C$DW$535, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$535, DW_AT_bit_size(0x01)
	.dwattr $C$DW$535, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$535, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$536	.dwtag  DW_TAG_member
	.dwattr $C$DW$536, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$536, DW_AT_name("ACK8")
	.dwattr $C$DW$536, DW_AT_TI_symbol_name("_ACK8")
	.dwattr $C$DW$536, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$536, DW_AT_bit_size(0x01)
	.dwattr $C$DW$536, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$536, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$537	.dwtag  DW_TAG_member
	.dwattr $C$DW$537, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$537, DW_AT_name("ACK9")
	.dwattr $C$DW$537, DW_AT_TI_symbol_name("_ACK9")
	.dwattr $C$DW$537, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$537, DW_AT_bit_size(0x01)
	.dwattr $C$DW$537, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$537, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$538	.dwtag  DW_TAG_member
	.dwattr $C$DW$538, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$538, DW_AT_name("ACK10")
	.dwattr $C$DW$538, DW_AT_TI_symbol_name("_ACK10")
	.dwattr $C$DW$538, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$538, DW_AT_bit_size(0x01)
	.dwattr $C$DW$538, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$538, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$539	.dwtag  DW_TAG_member
	.dwattr $C$DW$539, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$539, DW_AT_name("ACK11")
	.dwattr $C$DW$539, DW_AT_TI_symbol_name("_ACK11")
	.dwattr $C$DW$539, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$539, DW_AT_bit_size(0x01)
	.dwattr $C$DW$539, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$539, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$540	.dwtag  DW_TAG_member
	.dwattr $C$DW$540, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$540, DW_AT_name("ACK12")
	.dwattr $C$DW$540, DW_AT_TI_symbol_name("_ACK12")
	.dwattr $C$DW$540, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$540, DW_AT_bit_size(0x01)
	.dwattr $C$DW$540, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$540, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$541	.dwtag  DW_TAG_member
	.dwattr $C$DW$541, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$541, DW_AT_name("rsvd")
	.dwattr $C$DW$541, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$541, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$541, DW_AT_bit_size(0x04)
	.dwattr $C$DW$541, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$541, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$91


$C$DW$T$92	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$92, DW_AT_name("PIEACK_REG")
	.dwattr $C$DW$T$92, DW_AT_byte_size(0x01)
$C$DW$542	.dwtag  DW_TAG_member
	.dwattr $C$DW$542, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$542, DW_AT_name("all")
	.dwattr $C$DW$542, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$542, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$542, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$543	.dwtag  DW_TAG_member
	.dwattr $C$DW$543, DW_AT_type(*$C$DW$T$91)
	.dwattr $C$DW$543, DW_AT_name("bit")
	.dwattr $C$DW$543, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$543, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$543, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$92


$C$DW$T$93	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$93, DW_AT_name("PIECTRL_BITS")
	.dwattr $C$DW$T$93, DW_AT_byte_size(0x01)
$C$DW$544	.dwtag  DW_TAG_member
	.dwattr $C$DW$544, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$544, DW_AT_name("ENPIE")
	.dwattr $C$DW$544, DW_AT_TI_symbol_name("_ENPIE")
	.dwattr $C$DW$544, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$544, DW_AT_bit_size(0x01)
	.dwattr $C$DW$544, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$544, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$545	.dwtag  DW_TAG_member
	.dwattr $C$DW$545, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$545, DW_AT_name("PIEVECT")
	.dwattr $C$DW$545, DW_AT_TI_symbol_name("_PIEVECT")
	.dwattr $C$DW$545, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$545, DW_AT_bit_size(0x0f)
	.dwattr $C$DW$545, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$545, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$93


$C$DW$T$94	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$94, DW_AT_name("PIECTRL_REG")
	.dwattr $C$DW$T$94, DW_AT_byte_size(0x01)
$C$DW$546	.dwtag  DW_TAG_member
	.dwattr $C$DW$546, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$546, DW_AT_name("all")
	.dwattr $C$DW$546, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$546, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$546, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$547	.dwtag  DW_TAG_member
	.dwattr $C$DW$547, DW_AT_type(*$C$DW$T$93)
	.dwattr $C$DW$547, DW_AT_name("bit")
	.dwattr $C$DW$547, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$547, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$547, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$94


$C$DW$T$95	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$95, DW_AT_name("PIEIER_BITS")
	.dwattr $C$DW$T$95, DW_AT_byte_size(0x01)
$C$DW$548	.dwtag  DW_TAG_member
	.dwattr $C$DW$548, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$548, DW_AT_name("INTx1")
	.dwattr $C$DW$548, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$548, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$548, DW_AT_bit_size(0x01)
	.dwattr $C$DW$548, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$548, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$549	.dwtag  DW_TAG_member
	.dwattr $C$DW$549, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$549, DW_AT_name("INTx2")
	.dwattr $C$DW$549, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$549, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$549, DW_AT_bit_size(0x01)
	.dwattr $C$DW$549, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$549, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$550	.dwtag  DW_TAG_member
	.dwattr $C$DW$550, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$550, DW_AT_name("INTx3")
	.dwattr $C$DW$550, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$550, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$550, DW_AT_bit_size(0x01)
	.dwattr $C$DW$550, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$550, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$551	.dwtag  DW_TAG_member
	.dwattr $C$DW$551, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$551, DW_AT_name("INTx4")
	.dwattr $C$DW$551, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$551, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$551, DW_AT_bit_size(0x01)
	.dwattr $C$DW$551, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$551, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$552	.dwtag  DW_TAG_member
	.dwattr $C$DW$552, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$552, DW_AT_name("INTx5")
	.dwattr $C$DW$552, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$552, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$552, DW_AT_bit_size(0x01)
	.dwattr $C$DW$552, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$552, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$553	.dwtag  DW_TAG_member
	.dwattr $C$DW$553, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$553, DW_AT_name("INTx6")
	.dwattr $C$DW$553, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$553, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$553, DW_AT_bit_size(0x01)
	.dwattr $C$DW$553, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$553, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$554	.dwtag  DW_TAG_member
	.dwattr $C$DW$554, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$554, DW_AT_name("INTx7")
	.dwattr $C$DW$554, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$554, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$554, DW_AT_bit_size(0x01)
	.dwattr $C$DW$554, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$554, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$555	.dwtag  DW_TAG_member
	.dwattr $C$DW$555, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$555, DW_AT_name("INTx8")
	.dwattr $C$DW$555, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$555, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$555, DW_AT_bit_size(0x01)
	.dwattr $C$DW$555, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$555, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$556	.dwtag  DW_TAG_member
	.dwattr $C$DW$556, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$556, DW_AT_name("rsvd")
	.dwattr $C$DW$556, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$556, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$556, DW_AT_bit_size(0x08)
	.dwattr $C$DW$556, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$556, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$95


$C$DW$T$96	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$96, DW_AT_name("PIEIER_REG")
	.dwattr $C$DW$T$96, DW_AT_byte_size(0x01)
$C$DW$557	.dwtag  DW_TAG_member
	.dwattr $C$DW$557, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$557, DW_AT_name("all")
	.dwattr $C$DW$557, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$557, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$557, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$558	.dwtag  DW_TAG_member
	.dwattr $C$DW$558, DW_AT_type(*$C$DW$T$95)
	.dwattr $C$DW$558, DW_AT_name("bit")
	.dwattr $C$DW$558, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$558, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$558, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$96


$C$DW$T$97	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$97, DW_AT_name("PIEIFR_BITS")
	.dwattr $C$DW$T$97, DW_AT_byte_size(0x01)
$C$DW$559	.dwtag  DW_TAG_member
	.dwattr $C$DW$559, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$559, DW_AT_name("INTx1")
	.dwattr $C$DW$559, DW_AT_TI_symbol_name("_INTx1")
	.dwattr $C$DW$559, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$559, DW_AT_bit_size(0x01)
	.dwattr $C$DW$559, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$559, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$560	.dwtag  DW_TAG_member
	.dwattr $C$DW$560, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$560, DW_AT_name("INTx2")
	.dwattr $C$DW$560, DW_AT_TI_symbol_name("_INTx2")
	.dwattr $C$DW$560, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$560, DW_AT_bit_size(0x01)
	.dwattr $C$DW$560, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$560, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$561	.dwtag  DW_TAG_member
	.dwattr $C$DW$561, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$561, DW_AT_name("INTx3")
	.dwattr $C$DW$561, DW_AT_TI_symbol_name("_INTx3")
	.dwattr $C$DW$561, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$561, DW_AT_bit_size(0x01)
	.dwattr $C$DW$561, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$561, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$562	.dwtag  DW_TAG_member
	.dwattr $C$DW$562, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$562, DW_AT_name("INTx4")
	.dwattr $C$DW$562, DW_AT_TI_symbol_name("_INTx4")
	.dwattr $C$DW$562, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$562, DW_AT_bit_size(0x01)
	.dwattr $C$DW$562, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$562, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$563	.dwtag  DW_TAG_member
	.dwattr $C$DW$563, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$563, DW_AT_name("INTx5")
	.dwattr $C$DW$563, DW_AT_TI_symbol_name("_INTx5")
	.dwattr $C$DW$563, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$563, DW_AT_bit_size(0x01)
	.dwattr $C$DW$563, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$563, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$564	.dwtag  DW_TAG_member
	.dwattr $C$DW$564, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$564, DW_AT_name("INTx6")
	.dwattr $C$DW$564, DW_AT_TI_symbol_name("_INTx6")
	.dwattr $C$DW$564, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$564, DW_AT_bit_size(0x01)
	.dwattr $C$DW$564, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$564, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$565	.dwtag  DW_TAG_member
	.dwattr $C$DW$565, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$565, DW_AT_name("INTx7")
	.dwattr $C$DW$565, DW_AT_TI_symbol_name("_INTx7")
	.dwattr $C$DW$565, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$565, DW_AT_bit_size(0x01)
	.dwattr $C$DW$565, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$565, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$566	.dwtag  DW_TAG_member
	.dwattr $C$DW$566, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$566, DW_AT_name("INTx8")
	.dwattr $C$DW$566, DW_AT_TI_symbol_name("_INTx8")
	.dwattr $C$DW$566, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$566, DW_AT_bit_size(0x01)
	.dwattr $C$DW$566, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$566, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$567	.dwtag  DW_TAG_member
	.dwattr $C$DW$567, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$567, DW_AT_name("rsvd")
	.dwattr $C$DW$567, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$567, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$567, DW_AT_bit_size(0x08)
	.dwattr $C$DW$567, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$567, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$97


$C$DW$T$98	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$98, DW_AT_name("PIEIFR_REG")
	.dwattr $C$DW$T$98, DW_AT_byte_size(0x01)
$C$DW$568	.dwtag  DW_TAG_member
	.dwattr $C$DW$568, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$568, DW_AT_name("all")
	.dwattr $C$DW$568, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$568, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$568, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$569	.dwtag  DW_TAG_member
	.dwattr $C$DW$569, DW_AT_type(*$C$DW$T$97)
	.dwattr $C$DW$569, DW_AT_name("bit")
	.dwattr $C$DW$569, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$569, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$569, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$98


$C$DW$T$99	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$99, DW_AT_name("PIE_CTRL_REGS")
	.dwattr $C$DW$T$99, DW_AT_byte_size(0x1a)
$C$DW$570	.dwtag  DW_TAG_member
	.dwattr $C$DW$570, DW_AT_type(*$C$DW$T$94)
	.dwattr $C$DW$570, DW_AT_name("PIECTRL")
	.dwattr $C$DW$570, DW_AT_TI_symbol_name("_PIECTRL")
	.dwattr $C$DW$570, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$570, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$571	.dwtag  DW_TAG_member
	.dwattr $C$DW$571, DW_AT_type(*$C$DW$T$92)
	.dwattr $C$DW$571, DW_AT_name("PIEACK")
	.dwattr $C$DW$571, DW_AT_TI_symbol_name("_PIEACK")
	.dwattr $C$DW$571, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$571, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$572	.dwtag  DW_TAG_member
	.dwattr $C$DW$572, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$572, DW_AT_name("PIEIER1")
	.dwattr $C$DW$572, DW_AT_TI_symbol_name("_PIEIER1")
	.dwattr $C$DW$572, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$572, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$573	.dwtag  DW_TAG_member
	.dwattr $C$DW$573, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$573, DW_AT_name("PIEIFR1")
	.dwattr $C$DW$573, DW_AT_TI_symbol_name("_PIEIFR1")
	.dwattr $C$DW$573, DW_AT_data_member_location[DW_OP_plus_uconst 0x3]
	.dwattr $C$DW$573, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$574	.dwtag  DW_TAG_member
	.dwattr $C$DW$574, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$574, DW_AT_name("PIEIER2")
	.dwattr $C$DW$574, DW_AT_TI_symbol_name("_PIEIER2")
	.dwattr $C$DW$574, DW_AT_data_member_location[DW_OP_plus_uconst 0x4]
	.dwattr $C$DW$574, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$575	.dwtag  DW_TAG_member
	.dwattr $C$DW$575, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$575, DW_AT_name("PIEIFR2")
	.dwattr $C$DW$575, DW_AT_TI_symbol_name("_PIEIFR2")
	.dwattr $C$DW$575, DW_AT_data_member_location[DW_OP_plus_uconst 0x5]
	.dwattr $C$DW$575, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$576	.dwtag  DW_TAG_member
	.dwattr $C$DW$576, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$576, DW_AT_name("PIEIER3")
	.dwattr $C$DW$576, DW_AT_TI_symbol_name("_PIEIER3")
	.dwattr $C$DW$576, DW_AT_data_member_location[DW_OP_plus_uconst 0x6]
	.dwattr $C$DW$576, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$577	.dwtag  DW_TAG_member
	.dwattr $C$DW$577, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$577, DW_AT_name("PIEIFR3")
	.dwattr $C$DW$577, DW_AT_TI_symbol_name("_PIEIFR3")
	.dwattr $C$DW$577, DW_AT_data_member_location[DW_OP_plus_uconst 0x7]
	.dwattr $C$DW$577, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$578	.dwtag  DW_TAG_member
	.dwattr $C$DW$578, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$578, DW_AT_name("PIEIER4")
	.dwattr $C$DW$578, DW_AT_TI_symbol_name("_PIEIER4")
	.dwattr $C$DW$578, DW_AT_data_member_location[DW_OP_plus_uconst 0x8]
	.dwattr $C$DW$578, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$579	.dwtag  DW_TAG_member
	.dwattr $C$DW$579, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$579, DW_AT_name("PIEIFR4")
	.dwattr $C$DW$579, DW_AT_TI_symbol_name("_PIEIFR4")
	.dwattr $C$DW$579, DW_AT_data_member_location[DW_OP_plus_uconst 0x9]
	.dwattr $C$DW$579, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$580	.dwtag  DW_TAG_member
	.dwattr $C$DW$580, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$580, DW_AT_name("PIEIER5")
	.dwattr $C$DW$580, DW_AT_TI_symbol_name("_PIEIER5")
	.dwattr $C$DW$580, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$580, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$581	.dwtag  DW_TAG_member
	.dwattr $C$DW$581, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$581, DW_AT_name("PIEIFR5")
	.dwattr $C$DW$581, DW_AT_TI_symbol_name("_PIEIFR5")
	.dwattr $C$DW$581, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$581, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$582	.dwtag  DW_TAG_member
	.dwattr $C$DW$582, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$582, DW_AT_name("PIEIER6")
	.dwattr $C$DW$582, DW_AT_TI_symbol_name("_PIEIER6")
	.dwattr $C$DW$582, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$582, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$583	.dwtag  DW_TAG_member
	.dwattr $C$DW$583, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$583, DW_AT_name("PIEIFR6")
	.dwattr $C$DW$583, DW_AT_TI_symbol_name("_PIEIFR6")
	.dwattr $C$DW$583, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$583, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$584	.dwtag  DW_TAG_member
	.dwattr $C$DW$584, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$584, DW_AT_name("PIEIER7")
	.dwattr $C$DW$584, DW_AT_TI_symbol_name("_PIEIER7")
	.dwattr $C$DW$584, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$584, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$585	.dwtag  DW_TAG_member
	.dwattr $C$DW$585, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$585, DW_AT_name("PIEIFR7")
	.dwattr $C$DW$585, DW_AT_TI_symbol_name("_PIEIFR7")
	.dwattr $C$DW$585, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$585, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$586	.dwtag  DW_TAG_member
	.dwattr $C$DW$586, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$586, DW_AT_name("PIEIER8")
	.dwattr $C$DW$586, DW_AT_TI_symbol_name("_PIEIER8")
	.dwattr $C$DW$586, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$586, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$587	.dwtag  DW_TAG_member
	.dwattr $C$DW$587, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$587, DW_AT_name("PIEIFR8")
	.dwattr $C$DW$587, DW_AT_TI_symbol_name("_PIEIFR8")
	.dwattr $C$DW$587, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$587, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$588	.dwtag  DW_TAG_member
	.dwattr $C$DW$588, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$588, DW_AT_name("PIEIER9")
	.dwattr $C$DW$588, DW_AT_TI_symbol_name("_PIEIER9")
	.dwattr $C$DW$588, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$588, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$589	.dwtag  DW_TAG_member
	.dwattr $C$DW$589, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$589, DW_AT_name("PIEIFR9")
	.dwattr $C$DW$589, DW_AT_TI_symbol_name("_PIEIFR9")
	.dwattr $C$DW$589, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$589, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$590	.dwtag  DW_TAG_member
	.dwattr $C$DW$590, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$590, DW_AT_name("PIEIER10")
	.dwattr $C$DW$590, DW_AT_TI_symbol_name("_PIEIER10")
	.dwattr $C$DW$590, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$590, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$591	.dwtag  DW_TAG_member
	.dwattr $C$DW$591, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$591, DW_AT_name("PIEIFR10")
	.dwattr $C$DW$591, DW_AT_TI_symbol_name("_PIEIFR10")
	.dwattr $C$DW$591, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$591, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$592	.dwtag  DW_TAG_member
	.dwattr $C$DW$592, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$592, DW_AT_name("PIEIER11")
	.dwattr $C$DW$592, DW_AT_TI_symbol_name("_PIEIER11")
	.dwattr $C$DW$592, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$592, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$593	.dwtag  DW_TAG_member
	.dwattr $C$DW$593, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$593, DW_AT_name("PIEIFR11")
	.dwattr $C$DW$593, DW_AT_TI_symbol_name("_PIEIFR11")
	.dwattr $C$DW$593, DW_AT_data_member_location[DW_OP_plus_uconst 0x17]
	.dwattr $C$DW$593, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$594	.dwtag  DW_TAG_member
	.dwattr $C$DW$594, DW_AT_type(*$C$DW$T$96)
	.dwattr $C$DW$594, DW_AT_name("PIEIER12")
	.dwattr $C$DW$594, DW_AT_TI_symbol_name("_PIEIER12")
	.dwattr $C$DW$594, DW_AT_data_member_location[DW_OP_plus_uconst 0x18]
	.dwattr $C$DW$594, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$595	.dwtag  DW_TAG_member
	.dwattr $C$DW$595, DW_AT_type(*$C$DW$T$98)
	.dwattr $C$DW$595, DW_AT_name("PIEIFR12")
	.dwattr $C$DW$595, DW_AT_TI_symbol_name("_PIEIFR12")
	.dwattr $C$DW$595, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$595, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$99

$C$DW$596	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$596, DW_AT_type(*$C$DW$T$99)

$C$DW$T$156	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$156, DW_AT_type(*$C$DW$596)


$C$DW$T$100	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$100, DW_AT_name("PLLCR_BITS")
	.dwattr $C$DW$T$100, DW_AT_byte_size(0x01)
$C$DW$597	.dwtag  DW_TAG_member
	.dwattr $C$DW$597, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$597, DW_AT_name("DIV")
	.dwattr $C$DW$597, DW_AT_TI_symbol_name("_DIV")
	.dwattr $C$DW$597, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$597, DW_AT_bit_size(0x04)
	.dwattr $C$DW$597, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$597, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$598	.dwtag  DW_TAG_member
	.dwattr $C$DW$598, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$598, DW_AT_name("rsvd1")
	.dwattr $C$DW$598, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$598, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$598, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$598, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$598, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$100


$C$DW$T$101	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$101, DW_AT_name("PLLCR_REG")
	.dwattr $C$DW$T$101, DW_AT_byte_size(0x01)
$C$DW$599	.dwtag  DW_TAG_member
	.dwattr $C$DW$599, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$599, DW_AT_name("all")
	.dwattr $C$DW$599, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$599, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$599, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$600	.dwtag  DW_TAG_member
	.dwattr $C$DW$600, DW_AT_type(*$C$DW$T$100)
	.dwattr $C$DW$600, DW_AT_name("bit")
	.dwattr $C$DW$600, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$600, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$600, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$101


$C$DW$T$102	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$102, DW_AT_name("PLLSTS_BITS")
	.dwattr $C$DW$T$102, DW_AT_byte_size(0x01)
$C$DW$601	.dwtag  DW_TAG_member
	.dwattr $C$DW$601, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$601, DW_AT_name("PLLLOCKS")
	.dwattr $C$DW$601, DW_AT_TI_symbol_name("_PLLLOCKS")
	.dwattr $C$DW$601, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$601, DW_AT_bit_size(0x01)
	.dwattr $C$DW$601, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$601, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$602	.dwtag  DW_TAG_member
	.dwattr $C$DW$602, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$602, DW_AT_name("rsvd1")
	.dwattr $C$DW$602, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$602, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$602, DW_AT_bit_size(0x01)
	.dwattr $C$DW$602, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$602, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$603	.dwtag  DW_TAG_member
	.dwattr $C$DW$603, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$603, DW_AT_name("PLLOFF")
	.dwattr $C$DW$603, DW_AT_TI_symbol_name("_PLLOFF")
	.dwattr $C$DW$603, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$603, DW_AT_bit_size(0x01)
	.dwattr $C$DW$603, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$603, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$604	.dwtag  DW_TAG_member
	.dwattr $C$DW$604, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$604, DW_AT_name("MCLKSTS")
	.dwattr $C$DW$604, DW_AT_TI_symbol_name("_MCLKSTS")
	.dwattr $C$DW$604, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$604, DW_AT_bit_size(0x01)
	.dwattr $C$DW$604, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$604, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$605	.dwtag  DW_TAG_member
	.dwattr $C$DW$605, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$605, DW_AT_name("MCLKCLR")
	.dwattr $C$DW$605, DW_AT_TI_symbol_name("_MCLKCLR")
	.dwattr $C$DW$605, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$605, DW_AT_bit_size(0x01)
	.dwattr $C$DW$605, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$605, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$606	.dwtag  DW_TAG_member
	.dwattr $C$DW$606, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$606, DW_AT_name("OSCOFF")
	.dwattr $C$DW$606, DW_AT_TI_symbol_name("_OSCOFF")
	.dwattr $C$DW$606, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$606, DW_AT_bit_size(0x01)
	.dwattr $C$DW$606, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$606, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$607	.dwtag  DW_TAG_member
	.dwattr $C$DW$607, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$607, DW_AT_name("MCLKOFF")
	.dwattr $C$DW$607, DW_AT_TI_symbol_name("_MCLKOFF")
	.dwattr $C$DW$607, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$607, DW_AT_bit_size(0x01)
	.dwattr $C$DW$607, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$607, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$608	.dwtag  DW_TAG_member
	.dwattr $C$DW$608, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$608, DW_AT_name("DIVSEL")
	.dwattr $C$DW$608, DW_AT_TI_symbol_name("_DIVSEL")
	.dwattr $C$DW$608, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$608, DW_AT_bit_size(0x02)
	.dwattr $C$DW$608, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$608, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$609	.dwtag  DW_TAG_member
	.dwattr $C$DW$609, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$609, DW_AT_name("rsvd2")
	.dwattr $C$DW$609, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$609, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$609, DW_AT_bit_size(0x07)
	.dwattr $C$DW$609, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$609, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$102


$C$DW$T$103	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$103, DW_AT_name("PLLSTS_REG")
	.dwattr $C$DW$T$103, DW_AT_byte_size(0x01)
$C$DW$610	.dwtag  DW_TAG_member
	.dwattr $C$DW$610, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$610, DW_AT_name("all")
	.dwattr $C$DW$610, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$610, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$610, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$611	.dwtag  DW_TAG_member
	.dwattr $C$DW$611, DW_AT_type(*$C$DW$T$102)
	.dwattr $C$DW$611, DW_AT_name("bit")
	.dwattr $C$DW$611, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$611, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$611, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$103


$C$DW$T$108	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$108, DW_AT_name("SYS_CTRL_REGS")
	.dwattr $C$DW$T$108, DW_AT_byte_size(0x20)
$C$DW$612	.dwtag  DW_TAG_member
	.dwattr $C$DW$612, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$612, DW_AT_name("rsvd1")
	.dwattr $C$DW$612, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$612, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$612, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$613	.dwtag  DW_TAG_member
	.dwattr $C$DW$613, DW_AT_type(*$C$DW$T$103)
	.dwattr $C$DW$613, DW_AT_name("PLLSTS")
	.dwattr $C$DW$613, DW_AT_TI_symbol_name("_PLLSTS")
	.dwattr $C$DW$613, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$613, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$614	.dwtag  DW_TAG_member
	.dwattr $C$DW$614, DW_AT_type(*$C$DW$T$104)
	.dwattr $C$DW$614, DW_AT_name("rsvd2")
	.dwattr $C$DW$614, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$614, DW_AT_data_member_location[DW_OP_plus_uconst 0x2]
	.dwattr $C$DW$614, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$615	.dwtag  DW_TAG_member
	.dwattr $C$DW$615, DW_AT_type(*$C$DW$T$74)
	.dwattr $C$DW$615, DW_AT_name("HISPCP")
	.dwattr $C$DW$615, DW_AT_TI_symbol_name("_HISPCP")
	.dwattr $C$DW$615, DW_AT_data_member_location[DW_OP_plus_uconst 0xa]
	.dwattr $C$DW$615, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$616	.dwtag  DW_TAG_member
	.dwattr $C$DW$616, DW_AT_type(*$C$DW$T$78)
	.dwattr $C$DW$616, DW_AT_name("LOSPCP")
	.dwattr $C$DW$616, DW_AT_TI_symbol_name("_LOSPCP")
	.dwattr $C$DW$616, DW_AT_data_member_location[DW_OP_plus_uconst 0xb]
	.dwattr $C$DW$616, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$617	.dwtag  DW_TAG_member
	.dwattr $C$DW$617, DW_AT_type(*$C$DW$T$86)
	.dwattr $C$DW$617, DW_AT_name("PCLKCR0")
	.dwattr $C$DW$617, DW_AT_TI_symbol_name("_PCLKCR0")
	.dwattr $C$DW$617, DW_AT_data_member_location[DW_OP_plus_uconst 0xc]
	.dwattr $C$DW$617, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$618	.dwtag  DW_TAG_member
	.dwattr $C$DW$618, DW_AT_type(*$C$DW$T$88)
	.dwattr $C$DW$618, DW_AT_name("PCLKCR1")
	.dwattr $C$DW$618, DW_AT_TI_symbol_name("_PCLKCR1")
	.dwattr $C$DW$618, DW_AT_data_member_location[DW_OP_plus_uconst 0xd]
	.dwattr $C$DW$618, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$619	.dwtag  DW_TAG_member
	.dwattr $C$DW$619, DW_AT_type(*$C$DW$T$80)
	.dwattr $C$DW$619, DW_AT_name("LPMCR0")
	.dwattr $C$DW$619, DW_AT_TI_symbol_name("_LPMCR0")
	.dwattr $C$DW$619, DW_AT_data_member_location[DW_OP_plus_uconst 0xe]
	.dwattr $C$DW$619, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$620	.dwtag  DW_TAG_member
	.dwattr $C$DW$620, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$620, DW_AT_name("rsvd3")
	.dwattr $C$DW$620, DW_AT_TI_symbol_name("_rsvd3")
	.dwattr $C$DW$620, DW_AT_data_member_location[DW_OP_plus_uconst 0xf]
	.dwattr $C$DW$620, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$621	.dwtag  DW_TAG_member
	.dwattr $C$DW$621, DW_AT_type(*$C$DW$T$90)
	.dwattr $C$DW$621, DW_AT_name("PCLKCR3")
	.dwattr $C$DW$621, DW_AT_TI_symbol_name("_PCLKCR3")
	.dwattr $C$DW$621, DW_AT_data_member_location[DW_OP_plus_uconst 0x10]
	.dwattr $C$DW$621, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$622	.dwtag  DW_TAG_member
	.dwattr $C$DW$622, DW_AT_type(*$C$DW$T$101)
	.dwattr $C$DW$622, DW_AT_name("PLLCR")
	.dwattr $C$DW$622, DW_AT_TI_symbol_name("_PLLCR")
	.dwattr $C$DW$622, DW_AT_data_member_location[DW_OP_plus_uconst 0x11]
	.dwattr $C$DW$622, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$623	.dwtag  DW_TAG_member
	.dwattr $C$DW$623, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$623, DW_AT_name("SCSR")
	.dwattr $C$DW$623, DW_AT_TI_symbol_name("_SCSR")
	.dwattr $C$DW$623, DW_AT_data_member_location[DW_OP_plus_uconst 0x12]
	.dwattr $C$DW$623, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$624	.dwtag  DW_TAG_member
	.dwattr $C$DW$624, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$624, DW_AT_name("WDCNTR")
	.dwattr $C$DW$624, DW_AT_TI_symbol_name("_WDCNTR")
	.dwattr $C$DW$624, DW_AT_data_member_location[DW_OP_plus_uconst 0x13]
	.dwattr $C$DW$624, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$625	.dwtag  DW_TAG_member
	.dwattr $C$DW$625, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$625, DW_AT_name("rsvd4")
	.dwattr $C$DW$625, DW_AT_TI_symbol_name("_rsvd4")
	.dwattr $C$DW$625, DW_AT_data_member_location[DW_OP_plus_uconst 0x14]
	.dwattr $C$DW$625, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$626	.dwtag  DW_TAG_member
	.dwattr $C$DW$626, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$626, DW_AT_name("WDKEY")
	.dwattr $C$DW$626, DW_AT_TI_symbol_name("_WDKEY")
	.dwattr $C$DW$626, DW_AT_data_member_location[DW_OP_plus_uconst 0x15]
	.dwattr $C$DW$626, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$627	.dwtag  DW_TAG_member
	.dwattr $C$DW$627, DW_AT_type(*$C$DW$T$105)
	.dwattr $C$DW$627, DW_AT_name("rsvd5")
	.dwattr $C$DW$627, DW_AT_TI_symbol_name("_rsvd5")
	.dwattr $C$DW$627, DW_AT_data_member_location[DW_OP_plus_uconst 0x16]
	.dwattr $C$DW$627, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$628	.dwtag  DW_TAG_member
	.dwattr $C$DW$628, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$628, DW_AT_name("WDCR")
	.dwattr $C$DW$628, DW_AT_TI_symbol_name("_WDCR")
	.dwattr $C$DW$628, DW_AT_data_member_location[DW_OP_plus_uconst 0x19]
	.dwattr $C$DW$628, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$629	.dwtag  DW_TAG_member
	.dwattr $C$DW$629, DW_AT_type(*$C$DW$T$106)
	.dwattr $C$DW$629, DW_AT_name("rsvd6")
	.dwattr $C$DW$629, DW_AT_TI_symbol_name("_rsvd6")
	.dwattr $C$DW$629, DW_AT_data_member_location[DW_OP_plus_uconst 0x1a]
	.dwattr $C$DW$629, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$630	.dwtag  DW_TAG_member
	.dwattr $C$DW$630, DW_AT_type(*$C$DW$T$82)
	.dwattr $C$DW$630, DW_AT_name("MAPCNF")
	.dwattr $C$DW$630, DW_AT_TI_symbol_name("_MAPCNF")
	.dwattr $C$DW$630, DW_AT_data_member_location[DW_OP_plus_uconst 0x1e]
	.dwattr $C$DW$630, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$631	.dwtag  DW_TAG_member
	.dwattr $C$DW$631, DW_AT_type(*$C$DW$T$107)
	.dwattr $C$DW$631, DW_AT_name("rsvd7")
	.dwattr $C$DW$631, DW_AT_TI_symbol_name("_rsvd7")
	.dwattr $C$DW$631, DW_AT_data_member_location[DW_OP_plus_uconst 0x1f]
	.dwattr $C$DW$631, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$108

$C$DW$632	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$632, DW_AT_type(*$C$DW$T$108)

$C$DW$T$157	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$157, DW_AT_type(*$C$DW$632)


$C$DW$T$109	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$109, DW_AT_name("TBCTL_BITS")
	.dwattr $C$DW$T$109, DW_AT_byte_size(0x01)
$C$DW$633	.dwtag  DW_TAG_member
	.dwattr $C$DW$633, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$633, DW_AT_name("CTRMODE")
	.dwattr $C$DW$633, DW_AT_TI_symbol_name("_CTRMODE")
	.dwattr $C$DW$633, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$633, DW_AT_bit_size(0x02)
	.dwattr $C$DW$633, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$633, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$634	.dwtag  DW_TAG_member
	.dwattr $C$DW$634, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$634, DW_AT_name("PHSEN")
	.dwattr $C$DW$634, DW_AT_TI_symbol_name("_PHSEN")
	.dwattr $C$DW$634, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$634, DW_AT_bit_size(0x01)
	.dwattr $C$DW$634, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$634, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$635	.dwtag  DW_TAG_member
	.dwattr $C$DW$635, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$635, DW_AT_name("PRDLD")
	.dwattr $C$DW$635, DW_AT_TI_symbol_name("_PRDLD")
	.dwattr $C$DW$635, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$635, DW_AT_bit_size(0x01)
	.dwattr $C$DW$635, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$635, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$636	.dwtag  DW_TAG_member
	.dwattr $C$DW$636, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$636, DW_AT_name("SYNCOSEL")
	.dwattr $C$DW$636, DW_AT_TI_symbol_name("_SYNCOSEL")
	.dwattr $C$DW$636, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$636, DW_AT_bit_size(0x02)
	.dwattr $C$DW$636, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$636, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$637	.dwtag  DW_TAG_member
	.dwattr $C$DW$637, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$637, DW_AT_name("SWFSYNC")
	.dwattr $C$DW$637, DW_AT_TI_symbol_name("_SWFSYNC")
	.dwattr $C$DW$637, DW_AT_bit_offset(0x09)
	.dwattr $C$DW$637, DW_AT_bit_size(0x01)
	.dwattr $C$DW$637, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$637, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$638	.dwtag  DW_TAG_member
	.dwattr $C$DW$638, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$638, DW_AT_name("HSPCLKDIV")
	.dwattr $C$DW$638, DW_AT_TI_symbol_name("_HSPCLKDIV")
	.dwattr $C$DW$638, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$638, DW_AT_bit_size(0x03)
	.dwattr $C$DW$638, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$638, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$639	.dwtag  DW_TAG_member
	.dwattr $C$DW$639, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$639, DW_AT_name("CLKDIV")
	.dwattr $C$DW$639, DW_AT_TI_symbol_name("_CLKDIV")
	.dwattr $C$DW$639, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$639, DW_AT_bit_size(0x03)
	.dwattr $C$DW$639, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$639, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$640	.dwtag  DW_TAG_member
	.dwattr $C$DW$640, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$640, DW_AT_name("PHSDIR")
	.dwattr $C$DW$640, DW_AT_TI_symbol_name("_PHSDIR")
	.dwattr $C$DW$640, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$640, DW_AT_bit_size(0x01)
	.dwattr $C$DW$640, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$640, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$641	.dwtag  DW_TAG_member
	.dwattr $C$DW$641, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$641, DW_AT_name("FREE_SOFT")
	.dwattr $C$DW$641, DW_AT_TI_symbol_name("_FREE_SOFT")
	.dwattr $C$DW$641, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$641, DW_AT_bit_size(0x02)
	.dwattr $C$DW$641, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$641, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$109


$C$DW$T$110	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$110, DW_AT_name("TBCTL_REG")
	.dwattr $C$DW$T$110, DW_AT_byte_size(0x01)
$C$DW$642	.dwtag  DW_TAG_member
	.dwattr $C$DW$642, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$642, DW_AT_name("all")
	.dwattr $C$DW$642, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$642, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$642, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$643	.dwtag  DW_TAG_member
	.dwattr $C$DW$643, DW_AT_type(*$C$DW$T$109)
	.dwattr $C$DW$643, DW_AT_name("bit")
	.dwattr $C$DW$643, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$643, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$643, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$110


$C$DW$T$111	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$111, DW_AT_name("TBPHS_HRPWM_GROUP")
	.dwattr $C$DW$T$111, DW_AT_byte_size(0x02)
$C$DW$644	.dwtag  DW_TAG_member
	.dwattr $C$DW$644, DW_AT_type(*$C$DW$T$55)
	.dwattr $C$DW$644, DW_AT_name("all")
	.dwattr $C$DW$644, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$644, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$644, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$645	.dwtag  DW_TAG_member
	.dwattr $C$DW$645, DW_AT_type(*$C$DW$T$112)
	.dwattr $C$DW$645, DW_AT_name("half")
	.dwattr $C$DW$645, DW_AT_TI_symbol_name("_half")
	.dwattr $C$DW$645, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$645, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$111


$C$DW$T$112	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$112, DW_AT_name("TBPHS_HRPWM_REG")
	.dwattr $C$DW$T$112, DW_AT_byte_size(0x02)
$C$DW$646	.dwtag  DW_TAG_member
	.dwattr $C$DW$646, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$646, DW_AT_name("TBPHSHR")
	.dwattr $C$DW$646, DW_AT_TI_symbol_name("_TBPHSHR")
	.dwattr $C$DW$646, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$646, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$647	.dwtag  DW_TAG_member
	.dwattr $C$DW$647, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$647, DW_AT_name("TBPHS")
	.dwattr $C$DW$647, DW_AT_TI_symbol_name("_TBPHS")
	.dwattr $C$DW$647, DW_AT_data_member_location[DW_OP_plus_uconst 0x1]
	.dwattr $C$DW$647, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$112


$C$DW$T$113	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$113, DW_AT_name("TBSTS_BITS")
	.dwattr $C$DW$T$113, DW_AT_byte_size(0x01)
$C$DW$648	.dwtag  DW_TAG_member
	.dwattr $C$DW$648, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$648, DW_AT_name("CTRDIR")
	.dwattr $C$DW$648, DW_AT_TI_symbol_name("_CTRDIR")
	.dwattr $C$DW$648, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$648, DW_AT_bit_size(0x01)
	.dwattr $C$DW$648, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$648, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$649	.dwtag  DW_TAG_member
	.dwattr $C$DW$649, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$649, DW_AT_name("SYNCI")
	.dwattr $C$DW$649, DW_AT_TI_symbol_name("_SYNCI")
	.dwattr $C$DW$649, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$649, DW_AT_bit_size(0x01)
	.dwattr $C$DW$649, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$649, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$650	.dwtag  DW_TAG_member
	.dwattr $C$DW$650, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$650, DW_AT_name("CTRMAX")
	.dwattr $C$DW$650, DW_AT_TI_symbol_name("_CTRMAX")
	.dwattr $C$DW$650, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$650, DW_AT_bit_size(0x01)
	.dwattr $C$DW$650, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$650, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$651	.dwtag  DW_TAG_member
	.dwattr $C$DW$651, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$651, DW_AT_name("rsvd1")
	.dwattr $C$DW$651, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$651, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$651, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$651, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$651, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$113


$C$DW$T$114	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$114, DW_AT_name("TBSTS_REG")
	.dwattr $C$DW$T$114, DW_AT_byte_size(0x01)
$C$DW$652	.dwtag  DW_TAG_member
	.dwattr $C$DW$652, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$652, DW_AT_name("all")
	.dwattr $C$DW$652, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$652, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$652, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$653	.dwtag  DW_TAG_member
	.dwattr $C$DW$653, DW_AT_type(*$C$DW$T$113)
	.dwattr $C$DW$653, DW_AT_name("bit")
	.dwattr $C$DW$653, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$653, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$653, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$114


$C$DW$T$115	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$115, DW_AT_name("TZCLR_BITS")
	.dwattr $C$DW$T$115, DW_AT_byte_size(0x01)
$C$DW$654	.dwtag  DW_TAG_member
	.dwattr $C$DW$654, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$654, DW_AT_name("INT")
	.dwattr $C$DW$654, DW_AT_TI_symbol_name("_INT")
	.dwattr $C$DW$654, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$654, DW_AT_bit_size(0x01)
	.dwattr $C$DW$654, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$654, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$655	.dwtag  DW_TAG_member
	.dwattr $C$DW$655, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$655, DW_AT_name("CBC")
	.dwattr $C$DW$655, DW_AT_TI_symbol_name("_CBC")
	.dwattr $C$DW$655, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$655, DW_AT_bit_size(0x01)
	.dwattr $C$DW$655, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$655, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$656	.dwtag  DW_TAG_member
	.dwattr $C$DW$656, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$656, DW_AT_name("OST")
	.dwattr $C$DW$656, DW_AT_TI_symbol_name("_OST")
	.dwattr $C$DW$656, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$656, DW_AT_bit_size(0x01)
	.dwattr $C$DW$656, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$656, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$657	.dwtag  DW_TAG_member
	.dwattr $C$DW$657, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$657, DW_AT_name("rsvd2")
	.dwattr $C$DW$657, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$657, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$657, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$657, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$657, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$115


$C$DW$T$116	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$116, DW_AT_name("TZCLR_REG")
	.dwattr $C$DW$T$116, DW_AT_byte_size(0x01)
$C$DW$658	.dwtag  DW_TAG_member
	.dwattr $C$DW$658, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$658, DW_AT_name("all")
	.dwattr $C$DW$658, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$658, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$658, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$659	.dwtag  DW_TAG_member
	.dwattr $C$DW$659, DW_AT_type(*$C$DW$T$115)
	.dwattr $C$DW$659, DW_AT_name("bit")
	.dwattr $C$DW$659, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$659, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$659, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$116


$C$DW$T$117	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$117, DW_AT_name("TZCTL_BITS")
	.dwattr $C$DW$T$117, DW_AT_byte_size(0x01)
$C$DW$660	.dwtag  DW_TAG_member
	.dwattr $C$DW$660, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$660, DW_AT_name("TZA")
	.dwattr $C$DW$660, DW_AT_TI_symbol_name("_TZA")
	.dwattr $C$DW$660, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$660, DW_AT_bit_size(0x02)
	.dwattr $C$DW$660, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$660, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$661	.dwtag  DW_TAG_member
	.dwattr $C$DW$661, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$661, DW_AT_name("TZB")
	.dwattr $C$DW$661, DW_AT_TI_symbol_name("_TZB")
	.dwattr $C$DW$661, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$661, DW_AT_bit_size(0x02)
	.dwattr $C$DW$661, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$661, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$662	.dwtag  DW_TAG_member
	.dwattr $C$DW$662, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$662, DW_AT_name("rsvd")
	.dwattr $C$DW$662, DW_AT_TI_symbol_name("_rsvd")
	.dwattr $C$DW$662, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$662, DW_AT_bit_size(0x0c)
	.dwattr $C$DW$662, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$662, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$117


$C$DW$T$118	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$118, DW_AT_name("TZCTL_REG")
	.dwattr $C$DW$T$118, DW_AT_byte_size(0x01)
$C$DW$663	.dwtag  DW_TAG_member
	.dwattr $C$DW$663, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$663, DW_AT_name("all")
	.dwattr $C$DW$663, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$663, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$663, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$664	.dwtag  DW_TAG_member
	.dwattr $C$DW$664, DW_AT_type(*$C$DW$T$117)
	.dwattr $C$DW$664, DW_AT_name("bit")
	.dwattr $C$DW$664, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$664, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$664, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$118


$C$DW$T$119	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$119, DW_AT_name("TZEINT_BITS")
	.dwattr $C$DW$T$119, DW_AT_byte_size(0x01)
$C$DW$665	.dwtag  DW_TAG_member
	.dwattr $C$DW$665, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$665, DW_AT_name("rsvd1")
	.dwattr $C$DW$665, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$665, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$665, DW_AT_bit_size(0x01)
	.dwattr $C$DW$665, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$665, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$666	.dwtag  DW_TAG_member
	.dwattr $C$DW$666, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$666, DW_AT_name("CBC")
	.dwattr $C$DW$666, DW_AT_TI_symbol_name("_CBC")
	.dwattr $C$DW$666, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$666, DW_AT_bit_size(0x01)
	.dwattr $C$DW$666, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$666, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$667	.dwtag  DW_TAG_member
	.dwattr $C$DW$667, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$667, DW_AT_name("OST")
	.dwattr $C$DW$667, DW_AT_TI_symbol_name("_OST")
	.dwattr $C$DW$667, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$667, DW_AT_bit_size(0x01)
	.dwattr $C$DW$667, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$667, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$668	.dwtag  DW_TAG_member
	.dwattr $C$DW$668, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$668, DW_AT_name("rsvd2")
	.dwattr $C$DW$668, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$668, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$668, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$668, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$668, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$119


$C$DW$T$120	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$120, DW_AT_name("TZEINT_REG")
	.dwattr $C$DW$T$120, DW_AT_byte_size(0x01)
$C$DW$669	.dwtag  DW_TAG_member
	.dwattr $C$DW$669, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$669, DW_AT_name("all")
	.dwattr $C$DW$669, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$669, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$669, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$670	.dwtag  DW_TAG_member
	.dwattr $C$DW$670, DW_AT_type(*$C$DW$T$119)
	.dwattr $C$DW$670, DW_AT_name("bit")
	.dwattr $C$DW$670, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$670, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$670, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$120


$C$DW$T$121	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$121, DW_AT_name("TZFLG_BITS")
	.dwattr $C$DW$T$121, DW_AT_byte_size(0x01)
$C$DW$671	.dwtag  DW_TAG_member
	.dwattr $C$DW$671, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$671, DW_AT_name("INT")
	.dwattr $C$DW$671, DW_AT_TI_symbol_name("_INT")
	.dwattr $C$DW$671, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$671, DW_AT_bit_size(0x01)
	.dwattr $C$DW$671, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$671, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$672	.dwtag  DW_TAG_member
	.dwattr $C$DW$672, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$672, DW_AT_name("CBC")
	.dwattr $C$DW$672, DW_AT_TI_symbol_name("_CBC")
	.dwattr $C$DW$672, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$672, DW_AT_bit_size(0x01)
	.dwattr $C$DW$672, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$672, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$673	.dwtag  DW_TAG_member
	.dwattr $C$DW$673, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$673, DW_AT_name("OST")
	.dwattr $C$DW$673, DW_AT_TI_symbol_name("_OST")
	.dwattr $C$DW$673, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$673, DW_AT_bit_size(0x01)
	.dwattr $C$DW$673, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$673, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$674	.dwtag  DW_TAG_member
	.dwattr $C$DW$674, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$674, DW_AT_name("rsvd2")
	.dwattr $C$DW$674, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$674, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$674, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$674, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$674, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$121


$C$DW$T$122	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$122, DW_AT_name("TZFLG_REG")
	.dwattr $C$DW$T$122, DW_AT_byte_size(0x01)
$C$DW$675	.dwtag  DW_TAG_member
	.dwattr $C$DW$675, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$675, DW_AT_name("all")
	.dwattr $C$DW$675, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$675, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$675, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$676	.dwtag  DW_TAG_member
	.dwattr $C$DW$676, DW_AT_type(*$C$DW$T$121)
	.dwattr $C$DW$676, DW_AT_name("bit")
	.dwattr $C$DW$676, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$676, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$676, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$122


$C$DW$T$123	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$123, DW_AT_name("TZFRC_BITS")
	.dwattr $C$DW$T$123, DW_AT_byte_size(0x01)
$C$DW$677	.dwtag  DW_TAG_member
	.dwattr $C$DW$677, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$677, DW_AT_name("rsvd1")
	.dwattr $C$DW$677, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$677, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$677, DW_AT_bit_size(0x01)
	.dwattr $C$DW$677, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$677, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$678	.dwtag  DW_TAG_member
	.dwattr $C$DW$678, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$678, DW_AT_name("CBC")
	.dwattr $C$DW$678, DW_AT_TI_symbol_name("_CBC")
	.dwattr $C$DW$678, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$678, DW_AT_bit_size(0x01)
	.dwattr $C$DW$678, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$678, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$679	.dwtag  DW_TAG_member
	.dwattr $C$DW$679, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$679, DW_AT_name("OST")
	.dwattr $C$DW$679, DW_AT_TI_symbol_name("_OST")
	.dwattr $C$DW$679, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$679, DW_AT_bit_size(0x01)
	.dwattr $C$DW$679, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$679, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$680	.dwtag  DW_TAG_member
	.dwattr $C$DW$680, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$680, DW_AT_name("rsvd2")
	.dwattr $C$DW$680, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$680, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$680, DW_AT_bit_size(0x0d)
	.dwattr $C$DW$680, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$680, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$123


$C$DW$T$124	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$124, DW_AT_name("TZFRC_REG")
	.dwattr $C$DW$T$124, DW_AT_byte_size(0x01)
$C$DW$681	.dwtag  DW_TAG_member
	.dwattr $C$DW$681, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$681, DW_AT_name("all")
	.dwattr $C$DW$681, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$681, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$681, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$682	.dwtag  DW_TAG_member
	.dwattr $C$DW$682, DW_AT_type(*$C$DW$T$123)
	.dwattr $C$DW$682, DW_AT_name("bit")
	.dwattr $C$DW$682, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$682, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$682, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$124


$C$DW$T$125	.dwtag  DW_TAG_structure_type
	.dwattr $C$DW$T$125, DW_AT_name("TZSEL_BITS")
	.dwattr $C$DW$T$125, DW_AT_byte_size(0x01)
$C$DW$683	.dwtag  DW_TAG_member
	.dwattr $C$DW$683, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$683, DW_AT_name("CBC1")
	.dwattr $C$DW$683, DW_AT_TI_symbol_name("_CBC1")
	.dwattr $C$DW$683, DW_AT_bit_offset(0x0f)
	.dwattr $C$DW$683, DW_AT_bit_size(0x01)
	.dwattr $C$DW$683, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$683, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$684	.dwtag  DW_TAG_member
	.dwattr $C$DW$684, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$684, DW_AT_name("CBC2")
	.dwattr $C$DW$684, DW_AT_TI_symbol_name("_CBC2")
	.dwattr $C$DW$684, DW_AT_bit_offset(0x0e)
	.dwattr $C$DW$684, DW_AT_bit_size(0x01)
	.dwattr $C$DW$684, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$684, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$685	.dwtag  DW_TAG_member
	.dwattr $C$DW$685, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$685, DW_AT_name("CBC3")
	.dwattr $C$DW$685, DW_AT_TI_symbol_name("_CBC3")
	.dwattr $C$DW$685, DW_AT_bit_offset(0x0d)
	.dwattr $C$DW$685, DW_AT_bit_size(0x01)
	.dwattr $C$DW$685, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$685, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$686	.dwtag  DW_TAG_member
	.dwattr $C$DW$686, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$686, DW_AT_name("CBC4")
	.dwattr $C$DW$686, DW_AT_TI_symbol_name("_CBC4")
	.dwattr $C$DW$686, DW_AT_bit_offset(0x0c)
	.dwattr $C$DW$686, DW_AT_bit_size(0x01)
	.dwattr $C$DW$686, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$686, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$687	.dwtag  DW_TAG_member
	.dwattr $C$DW$687, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$687, DW_AT_name("CBC5")
	.dwattr $C$DW$687, DW_AT_TI_symbol_name("_CBC5")
	.dwattr $C$DW$687, DW_AT_bit_offset(0x0b)
	.dwattr $C$DW$687, DW_AT_bit_size(0x01)
	.dwattr $C$DW$687, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$687, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$688	.dwtag  DW_TAG_member
	.dwattr $C$DW$688, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$688, DW_AT_name("CBC6")
	.dwattr $C$DW$688, DW_AT_TI_symbol_name("_CBC6")
	.dwattr $C$DW$688, DW_AT_bit_offset(0x0a)
	.dwattr $C$DW$688, DW_AT_bit_size(0x01)
	.dwattr $C$DW$688, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$688, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$689	.dwtag  DW_TAG_member
	.dwattr $C$DW$689, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$689, DW_AT_name("rsvd1")
	.dwattr $C$DW$689, DW_AT_TI_symbol_name("_rsvd1")
	.dwattr $C$DW$689, DW_AT_bit_offset(0x08)
	.dwattr $C$DW$689, DW_AT_bit_size(0x02)
	.dwattr $C$DW$689, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$689, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$690	.dwtag  DW_TAG_member
	.dwattr $C$DW$690, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$690, DW_AT_name("OSHT1")
	.dwattr $C$DW$690, DW_AT_TI_symbol_name("_OSHT1")
	.dwattr $C$DW$690, DW_AT_bit_offset(0x07)
	.dwattr $C$DW$690, DW_AT_bit_size(0x01)
	.dwattr $C$DW$690, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$690, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$691	.dwtag  DW_TAG_member
	.dwattr $C$DW$691, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$691, DW_AT_name("OSHT2")
	.dwattr $C$DW$691, DW_AT_TI_symbol_name("_OSHT2")
	.dwattr $C$DW$691, DW_AT_bit_offset(0x06)
	.dwattr $C$DW$691, DW_AT_bit_size(0x01)
	.dwattr $C$DW$691, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$691, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$692	.dwtag  DW_TAG_member
	.dwattr $C$DW$692, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$692, DW_AT_name("OSHT3")
	.dwattr $C$DW$692, DW_AT_TI_symbol_name("_OSHT3")
	.dwattr $C$DW$692, DW_AT_bit_offset(0x05)
	.dwattr $C$DW$692, DW_AT_bit_size(0x01)
	.dwattr $C$DW$692, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$692, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$693	.dwtag  DW_TAG_member
	.dwattr $C$DW$693, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$693, DW_AT_name("OSHT4")
	.dwattr $C$DW$693, DW_AT_TI_symbol_name("_OSHT4")
	.dwattr $C$DW$693, DW_AT_bit_offset(0x04)
	.dwattr $C$DW$693, DW_AT_bit_size(0x01)
	.dwattr $C$DW$693, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$693, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$694	.dwtag  DW_TAG_member
	.dwattr $C$DW$694, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$694, DW_AT_name("OSHT5")
	.dwattr $C$DW$694, DW_AT_TI_symbol_name("_OSHT5")
	.dwattr $C$DW$694, DW_AT_bit_offset(0x03)
	.dwattr $C$DW$694, DW_AT_bit_size(0x01)
	.dwattr $C$DW$694, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$694, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$695	.dwtag  DW_TAG_member
	.dwattr $C$DW$695, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$695, DW_AT_name("OSHT6")
	.dwattr $C$DW$695, DW_AT_TI_symbol_name("_OSHT6")
	.dwattr $C$DW$695, DW_AT_bit_offset(0x02)
	.dwattr $C$DW$695, DW_AT_bit_size(0x01)
	.dwattr $C$DW$695, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$695, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$696	.dwtag  DW_TAG_member
	.dwattr $C$DW$696, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$696, DW_AT_name("rsvd2")
	.dwattr $C$DW$696, DW_AT_TI_symbol_name("_rsvd2")
	.dwattr $C$DW$696, DW_AT_bit_offset(0x00)
	.dwattr $C$DW$696, DW_AT_bit_size(0x02)
	.dwattr $C$DW$696, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$696, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$125


$C$DW$T$126	.dwtag  DW_TAG_union_type
	.dwattr $C$DW$T$126, DW_AT_name("TZSEL_REG")
	.dwattr $C$DW$T$126, DW_AT_byte_size(0x01)
$C$DW$697	.dwtag  DW_TAG_member
	.dwattr $C$DW$697, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$697, DW_AT_name("all")
	.dwattr $C$DW$697, DW_AT_TI_symbol_name("_all")
	.dwattr $C$DW$697, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$697, DW_AT_accessibility(DW_ACCESS_public)

$C$DW$698	.dwtag  DW_TAG_member
	.dwattr $C$DW$698, DW_AT_type(*$C$DW$T$125)
	.dwattr $C$DW$698, DW_AT_name("bit")
	.dwattr $C$DW$698, DW_AT_TI_symbol_name("_bit")
	.dwattr $C$DW$698, DW_AT_data_member_location[DW_OP_plus_uconst 0x0]
	.dwattr $C$DW$698, DW_AT_accessibility(DW_ACCESS_public)

	.dwendtag $C$DW$T$126

$C$DW$T$2	.dwtag  DW_TAG_unspecified_type
	.dwattr $C$DW$T$2, DW_AT_name("void")

$C$DW$T$3	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$3, DW_AT_type(*$C$DW$T$2)
	.dwattr $C$DW$T$3, DW_AT_address_class(0x20)

$C$DW$699	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$699, DW_AT_type(*$C$DW$T$2)

$C$DW$T$161	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$161, DW_AT_type(*$C$DW$699)

$C$DW$T$162	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$162, DW_AT_type(*$C$DW$T$161)
	.dwattr $C$DW$T$162, DW_AT_address_class(0x20)


$C$DW$T$175	.dwtag  DW_TAG_subroutine_type
	.dwattr $C$DW$T$175, DW_AT_language(DW_LANG_C)
	.dwendtag $C$DW$T$175

$C$DW$T$176	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$176, DW_AT_type(*$C$DW$T$175)
	.dwattr $C$DW$T$176, DW_AT_address_class(0x20)

$C$DW$T$178	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$178, DW_AT_name("timeCallback_x")
	.dwattr $C$DW$T$178, DW_AT_type(*$C$DW$T$176)
	.dwattr $C$DW$T$178, DW_AT_language(DW_LANG_C)

$C$DW$T$179	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$179, DW_AT_type(*$C$DW$T$178)
	.dwattr $C$DW$T$179, DW_AT_address_class(0x20)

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

$C$DW$T$199	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$199, DW_AT_name("I16")
	.dwattr $C$DW$T$199, DW_AT_type(*$C$DW$T$8)
	.dwattr $C$DW$T$199, DW_AT_language(DW_LANG_C)

$C$DW$T$9	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$9, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$9, DW_AT_name("unsigned short")
	.dwattr $C$DW$T$9, DW_AT_byte_size(0x01)

$C$DW$T$182	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$182, DW_AT_name("CPU_INT16U")
	.dwattr $C$DW$T$182, DW_AT_type(*$C$DW$T$9)
	.dwattr $C$DW$T$182, DW_AT_language(DW_LANG_C)

$C$DW$T$191	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$191, DW_AT_name("CPU_DATA")
	.dwattr $C$DW$T$191, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$T$191, DW_AT_language(DW_LANG_C)

$C$DW$T$183	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$183, DW_AT_name("CPU_SR")
	.dwattr $C$DW$T$183, DW_AT_type(*$C$DW$T$182)
	.dwattr $C$DW$T$183, DW_AT_language(DW_LANG_C)

$C$DW$T$10	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$10, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$10, DW_AT_name("int")
	.dwattr $C$DW$T$10, DW_AT_byte_size(0x01)

$C$DW$T$203	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$203, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$203, DW_AT_address_class(0x20)


$C$DW$T$210	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$210, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$210, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$210, DW_AT_byte_size(0x14)
$C$DW$700	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$700, DW_AT_upper_bound(0x13)

	.dwendtag $C$DW$T$210


$C$DW$T$211	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$211, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$211, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$211, DW_AT_byte_size(0x0a)
$C$DW$701	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$701, DW_AT_upper_bound(0x09)

	.dwendtag $C$DW$T$211

$C$DW$T$34	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$34, DW_AT_name("int16")
	.dwattr $C$DW$T$34, DW_AT_type(*$C$DW$T$10)
	.dwattr $C$DW$T$34, DW_AT_language(DW_LANG_C)

$C$DW$T$11	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$11, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$11, DW_AT_name("unsigned int")
	.dwattr $C$DW$T$11, DW_AT_byte_size(0x01)

$C$DW$T$218	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$218, DW_AT_name("U16")
	.dwattr $C$DW$T$218, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$218, DW_AT_language(DW_LANG_C)

$C$DW$702	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$702, DW_AT_type(*$C$DW$T$218)

$C$DW$T$219	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$219, DW_AT_type(*$C$DW$702)


$C$DW$T$220	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$220, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$T$220, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$220, DW_AT_byte_size(0x50)
$C$DW$703	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$703, DW_AT_upper_bound(0x4f)

	.dwendtag $C$DW$T$220

$C$DW$T$221	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$221, DW_AT_type(*$C$DW$T$219)
	.dwattr $C$DW$T$221, DW_AT_address_class(0x20)

$C$DW$T$21	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$21, DW_AT_name("Uint16")
	.dwattr $C$DW$T$21, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$21, DW_AT_language(DW_LANG_C)

$C$DW$704	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$704, DW_AT_type(*$C$DW$T$21)

$C$DW$T$165	.dwtag  DW_TAG_volatile_type
	.dwattr $C$DW$T$165, DW_AT_type(*$C$DW$704)

$C$DW$T$166	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$166, DW_AT_type(*$C$DW$T$165)
	.dwattr $C$DW$T$166, DW_AT_address_class(0x20)


$C$DW$T$104	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$104, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$104, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$104, DW_AT_byte_size(0x08)
$C$DW$705	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$705, DW_AT_upper_bound(0x07)

	.dwendtag $C$DW$T$104


$C$DW$T$105	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$105, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$105, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$105, DW_AT_byte_size(0x03)
$C$DW$706	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$706, DW_AT_upper_bound(0x02)

	.dwendtag $C$DW$T$105


$C$DW$T$106	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$106, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$106, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$106, DW_AT_byte_size(0x04)
$C$DW$707	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$707, DW_AT_upper_bound(0x03)

	.dwendtag $C$DW$T$106


$C$DW$T$107	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$107, DW_AT_type(*$C$DW$T$21)
	.dwattr $C$DW$T$107, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$107, DW_AT_byte_size(0x01)
$C$DW$708	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$708, DW_AT_upper_bound(0x00)

	.dwendtag $C$DW$T$107

$C$DW$T$19	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$19, DW_AT_type(*$C$DW$T$11)
	.dwattr $C$DW$T$19, DW_AT_address_class(0x20)

$C$DW$T$12	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$12, DW_AT_encoding(DW_ATE_signed)
	.dwattr $C$DW$T$12, DW_AT_name("long")
	.dwattr $C$DW$T$12, DW_AT_byte_size(0x02)

$C$DW$T$227	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$227, DW_AT_name("I32")
	.dwattr $C$DW$T$227, DW_AT_type(*$C$DW$T$12)
	.dwattr $C$DW$T$227, DW_AT_language(DW_LANG_C)

$C$DW$T$13	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$13, DW_AT_encoding(DW_ATE_unsigned)
	.dwattr $C$DW$T$13, DW_AT_name("unsigned long")
	.dwattr $C$DW$T$13, DW_AT_byte_size(0x02)

$C$DW$T$200	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$200, DW_AT_name("U32")
	.dwattr $C$DW$T$200, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$200, DW_AT_language(DW_LANG_C)

$C$DW$T$55	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$55, DW_AT_name("Uint32")
	.dwattr $C$DW$T$55, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$55, DW_AT_language(DW_LANG_C)

$C$DW$T$163	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$163, DW_AT_name("size_t")
	.dwattr $C$DW$T$163, DW_AT_type(*$C$DW$T$13)
	.dwattr $C$DW$T$163, DW_AT_language(DW_LANG_C)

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

$C$DW$T$229	.dwtag  DW_TAG_typedef
	.dwattr $C$DW$T$229, DW_AT_name("F32")
	.dwattr $C$DW$T$229, DW_AT_type(*$C$DW$T$16)
	.dwattr $C$DW$T$229, DW_AT_language(DW_LANG_C)

$C$DW$T$17	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$17, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$17, DW_AT_name("double")
	.dwattr $C$DW$T$17, DW_AT_byte_size(0x02)

$C$DW$T$18	.dwtag  DW_TAG_base_type
	.dwattr $C$DW$T$18, DW_AT_encoding(DW_ATE_float)
	.dwattr $C$DW$T$18, DW_AT_name("long double")
	.dwattr $C$DW$T$18, DW_AT_byte_size(0x04)

$C$DW$709	.dwtag  DW_TAG_TI_far_type
	.dwattr $C$DW$709, DW_AT_type(*$C$DW$T$5)

$C$DW$T$187	.dwtag  DW_TAG_const_type
	.dwattr $C$DW$T$187, DW_AT_type(*$C$DW$709)

$C$DW$T$188	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$188, DW_AT_type(*$C$DW$T$187)
	.dwattr $C$DW$T$188, DW_AT_address_class(0x20)

$C$DW$T$204	.dwtag  DW_TAG_pointer_type
	.dwattr $C$DW$T$204, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$204, DW_AT_address_class(0x20)


$C$DW$T$230	.dwtag  DW_TAG_array_type
	.dwattr $C$DW$T$230, DW_AT_type(*$C$DW$T$5)
	.dwattr $C$DW$T$230, DW_AT_language(DW_LANG_C)
	.dwattr $C$DW$T$230, DW_AT_byte_size(0x14)
$C$DW$710	.dwtag  DW_TAG_subrange_type
	.dwattr $C$DW$710, DW_AT_upper_bound(0x13)

	.dwendtag $C$DW$T$230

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

$C$DW$711	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$711, DW_AT_name("AL")
	.dwattr $C$DW$711, DW_AT_location[DW_OP_reg0]

$C$DW$712	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$712, DW_AT_name("AH")
	.dwattr $C$DW$712, DW_AT_location[DW_OP_reg1]

$C$DW$713	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$713, DW_AT_name("PL")
	.dwattr $C$DW$713, DW_AT_location[DW_OP_reg2]

$C$DW$714	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$714, DW_AT_name("PH")
	.dwattr $C$DW$714, DW_AT_location[DW_OP_reg3]

$C$DW$715	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$715, DW_AT_name("SP")
	.dwattr $C$DW$715, DW_AT_location[DW_OP_reg20]

$C$DW$716	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$716, DW_AT_name("XT")
	.dwattr $C$DW$716, DW_AT_location[DW_OP_reg21]

$C$DW$717	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$717, DW_AT_name("T")
	.dwattr $C$DW$717, DW_AT_location[DW_OP_reg22]

$C$DW$718	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$718, DW_AT_name("ST0")
	.dwattr $C$DW$718, DW_AT_location[DW_OP_reg23]

$C$DW$719	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$719, DW_AT_name("ST1")
	.dwattr $C$DW$719, DW_AT_location[DW_OP_reg24]

$C$DW$720	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$720, DW_AT_name("PC")
	.dwattr $C$DW$720, DW_AT_location[DW_OP_reg25]

$C$DW$721	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$721, DW_AT_name("RPC")
	.dwattr $C$DW$721, DW_AT_location[DW_OP_reg26]

$C$DW$722	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$722, DW_AT_name("FP")
	.dwattr $C$DW$722, DW_AT_location[DW_OP_reg28]

$C$DW$723	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$723, DW_AT_name("DP")
	.dwattr $C$DW$723, DW_AT_location[DW_OP_reg29]

$C$DW$724	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$724, DW_AT_name("SXM")
	.dwattr $C$DW$724, DW_AT_location[DW_OP_reg30]

$C$DW$725	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$725, DW_AT_name("PM")
	.dwattr $C$DW$725, DW_AT_location[DW_OP_reg31]

$C$DW$726	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$726, DW_AT_name("OVM")
	.dwattr $C$DW$726, DW_AT_location[DW_OP_regx 0x20]

$C$DW$727	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$727, DW_AT_name("PAGE0")
	.dwattr $C$DW$727, DW_AT_location[DW_OP_regx 0x21]

$C$DW$728	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$728, DW_AT_name("AMODE")
	.dwattr $C$DW$728, DW_AT_location[DW_OP_regx 0x22]

$C$DW$729	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$729, DW_AT_name("INTM")
	.dwattr $C$DW$729, DW_AT_location[DW_OP_regx 0x23]

$C$DW$730	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$730, DW_AT_name("IFR")
	.dwattr $C$DW$730, DW_AT_location[DW_OP_regx 0x24]

$C$DW$731	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$731, DW_AT_name("IER")
	.dwattr $C$DW$731, DW_AT_location[DW_OP_regx 0x25]

$C$DW$732	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$732, DW_AT_name("V")
	.dwattr $C$DW$732, DW_AT_location[DW_OP_regx 0x26]

$C$DW$733	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$733, DW_AT_name("PSEUDOH")
	.dwattr $C$DW$733, DW_AT_location[DW_OP_regx 0x4c]

$C$DW$734	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$734, DW_AT_name("VOL")
	.dwattr $C$DW$734, DW_AT_location[DW_OP_regx 0x4d]

$C$DW$735	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$735, DW_AT_name("AR0")
	.dwattr $C$DW$735, DW_AT_location[DW_OP_reg4]

$C$DW$736	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$736, DW_AT_name("XAR0")
	.dwattr $C$DW$736, DW_AT_location[DW_OP_reg5]

$C$DW$737	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$737, DW_AT_name("AR1")
	.dwattr $C$DW$737, DW_AT_location[DW_OP_reg6]

$C$DW$738	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$738, DW_AT_name("XAR1")
	.dwattr $C$DW$738, DW_AT_location[DW_OP_reg7]

$C$DW$739	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$739, DW_AT_name("AR2")
	.dwattr $C$DW$739, DW_AT_location[DW_OP_reg8]

$C$DW$740	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$740, DW_AT_name("XAR2")
	.dwattr $C$DW$740, DW_AT_location[DW_OP_reg9]

$C$DW$741	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$741, DW_AT_name("AR3")
	.dwattr $C$DW$741, DW_AT_location[DW_OP_reg10]

$C$DW$742	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$742, DW_AT_name("XAR3")
	.dwattr $C$DW$742, DW_AT_location[DW_OP_reg11]

$C$DW$743	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$743, DW_AT_name("AR4")
	.dwattr $C$DW$743, DW_AT_location[DW_OP_reg12]

$C$DW$744	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$744, DW_AT_name("XAR4")
	.dwattr $C$DW$744, DW_AT_location[DW_OP_reg13]

$C$DW$745	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$745, DW_AT_name("AR5")
	.dwattr $C$DW$745, DW_AT_location[DW_OP_reg14]

$C$DW$746	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$746, DW_AT_name("XAR5")
	.dwattr $C$DW$746, DW_AT_location[DW_OP_reg15]

$C$DW$747	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$747, DW_AT_name("AR6")
	.dwattr $C$DW$747, DW_AT_location[DW_OP_reg16]

$C$DW$748	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$748, DW_AT_name("XAR6")
	.dwattr $C$DW$748, DW_AT_location[DW_OP_reg17]

$C$DW$749	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$749, DW_AT_name("AR7")
	.dwattr $C$DW$749, DW_AT_location[DW_OP_reg18]

$C$DW$750	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$750, DW_AT_name("XAR7")
	.dwattr $C$DW$750, DW_AT_location[DW_OP_reg19]

$C$DW$751	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$751, DW_AT_name("R0HL")
	.dwattr $C$DW$751, DW_AT_location[DW_OP_regx 0x2b]

$C$DW$752	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$752, DW_AT_name("R0H")
	.dwattr $C$DW$752, DW_AT_location[DW_OP_regx 0x2c]

$C$DW$753	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$753, DW_AT_name("R1HL")
	.dwattr $C$DW$753, DW_AT_location[DW_OP_regx 0x2f]

$C$DW$754	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$754, DW_AT_name("R1H")
	.dwattr $C$DW$754, DW_AT_location[DW_OP_regx 0x30]

$C$DW$755	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$755, DW_AT_name("R2HL")
	.dwattr $C$DW$755, DW_AT_location[DW_OP_regx 0x33]

$C$DW$756	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$756, DW_AT_name("R2H")
	.dwattr $C$DW$756, DW_AT_location[DW_OP_regx 0x34]

$C$DW$757	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$757, DW_AT_name("R3HL")
	.dwattr $C$DW$757, DW_AT_location[DW_OP_regx 0x37]

$C$DW$758	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$758, DW_AT_name("R3H")
	.dwattr $C$DW$758, DW_AT_location[DW_OP_regx 0x38]

$C$DW$759	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$759, DW_AT_name("R4HL")
	.dwattr $C$DW$759, DW_AT_location[DW_OP_regx 0x3b]

$C$DW$760	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$760, DW_AT_name("R4H")
	.dwattr $C$DW$760, DW_AT_location[DW_OP_regx 0x3c]

$C$DW$761	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$761, DW_AT_name("R5HL")
	.dwattr $C$DW$761, DW_AT_location[DW_OP_regx 0x3f]

$C$DW$762	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$762, DW_AT_name("R5H")
	.dwattr $C$DW$762, DW_AT_location[DW_OP_regx 0x40]

$C$DW$763	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$763, DW_AT_name("R6HL")
	.dwattr $C$DW$763, DW_AT_location[DW_OP_regx 0x43]

$C$DW$764	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$764, DW_AT_name("R6H")
	.dwattr $C$DW$764, DW_AT_location[DW_OP_regx 0x44]

$C$DW$765	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$765, DW_AT_name("R7HL")
	.dwattr $C$DW$765, DW_AT_location[DW_OP_regx 0x47]

$C$DW$766	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$766, DW_AT_name("R7H")
	.dwattr $C$DW$766, DW_AT_location[DW_OP_regx 0x48]

$C$DW$767	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$767, DW_AT_name("RBL")
	.dwattr $C$DW$767, DW_AT_location[DW_OP_regx 0x49]

$C$DW$768	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$768, DW_AT_name("RB")
	.dwattr $C$DW$768, DW_AT_location[DW_OP_regx 0x4a]

$C$DW$769	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$769, DW_AT_name("STFL")
	.dwattr $C$DW$769, DW_AT_location[DW_OP_regx 0x27]

$C$DW$770	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$770, DW_AT_name("STF")
	.dwattr $C$DW$770, DW_AT_location[DW_OP_regx 0x28]

$C$DW$771	.dwtag  DW_TAG_TI_assign_register
	.dwattr $C$DW$771, DW_AT_name("FPUHAZ")
	.dwattr $C$DW$771, DW_AT_location[DW_OP_reg27]

	.dwendtag $C$DW$CU

